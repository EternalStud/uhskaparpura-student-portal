-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Sanskrit (पीयूषम् भाग-2) — Part 1 (Ch 1–8)
-- Subject ID: bseb-10-sil-san (BSEB Code 105)
-- Covers: मङ्गलम्, पाटलिपुत्रवैभवम्, अलसकथा, संस्कृतसाहित्ये लेखिकाः, भारतमहिमा,
--         भारतीयसंस्काराः, नीतिश्लोकाः, कर्मवीरकथा (8 Chapters, 8 Lesson Plans, 128 Questions)
-- Deterministic UUID Namespace: 10000008-0001..0008-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-san-ch1', 'bseb-10-sil-san', 1, 'Mangalam (Invocation — Five Sacred Upanishadic Mantras)', 'मङ्गलम् (उपनिषद् के पाँच पावन मन्त्र)', 'Five timeless Vedic and Upanishadic mantras from Isha, Katha, Mundaka, and Shvetashvatara Upanishads revealing the golden veil of truth, the subtle-yet-vast Atman, the eternal victory of Satyam Eva Jayate, and the union of rivers with the ocean.', 'ईशावास्य, कठ, मुण्डक एवं श्वेताश्वतर उपनिषद् से संकलित पाँच पावन मन्त्र, जो सत्य के स्वर्ण आवरण, अणु से सूक्ष्म आत्मा के स्वरूप, "सत्यमेव जयते" के शाश्वत सिद्धांत और नदियों के समुद्र में विलय द्वारा मोक्ष का दर्शन कराते हैं।', 7, 18, true),
  ('bseb-10-san-ch2', 'bseb-10-sil-san', 2, 'Pataliputra Vaibhavam (The Glory of Ancient & Modern Patna)', 'पाटलिपुत्रवैभवम् (पाटलिपुत्र का प्राचीन एवं आधुनिक वैभव)', 'A proud historical Sanskrit essay celebrating Patna (Pataliputra) — from Patali-grama and Buddha’s prophecy to Chandragupta Maurya, Ashoka, Megasthenes, Damodargupta’s Kuttanimatam, Rajashekhara’s Kavyamimansa, Kaumudi Mahotsava, Sikh heritage, and modern Patna landmarks.', 'बिहार की राजधानी पाटलिपुत्र (पटना) के गौरवशाली 2,500 वर्षों के इतिहास का प्रामाणिक संस्कृत निबंध — बुद्ध की भविष्यवाणी, चन्द्रगुप्त मौर्य, अशोक, मेगस्थनीज, दामोदरगुप्त (कुट्टनीमतम्), राजशेखर (काव्यमीमांसा), कौमुदीमहोत्सव, गुरु गोविन्द सिंह तथा आधुनिक दर्शनीय स्थल।', 8, 20, true),
  ('bseb-10-san-ch3', 'bseb-10-sil-san', 3, 'Alasakatha (The Tale of the Four Lazy Men — Vidyapati)', 'अलसकथा (विद्यापति कृत "पुरुषपरीक्षा" की व्यंग्यात्मक कथा)', 'Mithila poet Vidyapati’s witty didactic tale from Purushapariksha: generous Minister Vireshvara feeds the needy, greedy impostors exploit the shelter, officials set the Alasa-shala ablaze as a test, revealing the four truly lazy men and their famous dialogues.', 'महाकवि विद्यापति के प्रसिद्ध ग्रन्थ "पुरुषपरीक्षा" से संकलित व्यंग्यात्मक कथा — मिथिला के दयालु मंत्री वीरेश्वर द्वारा निर्धनों व आलसियों को दान, धूर्तों (कृत्रिम आलसियों) का प्रवेश, अलसशाला में आग लगाकर परीक्षा और चारों वास्तविक आलसियों के अमर संवाद।', 6, 16, true),
  ('bseb-10-san-ch4', 'bseb-10-sil-san', 4, 'Sanskrit Sahitye Lekhikah (Women Scholars in Sanskrit Literature)', 'संस्कृतसाहित्ये लेखिकाः (संस्कृत साहित्य में महिला लेखिकाएँ)', 'An inspiring historical survey honoring women philosophers and poetesses across three ages of Sanskrit — Vedic Rishikas (Gargi, Maitreyi, Apala), classical laureates (Vijyanka — "Sarvashukla Saraswati", Gangadevi, Tirumalamba), and modern pioneer Pandita Kshamarava.', 'वैदिक युग से लेकर आधुनिक काल तक संस्कृत साहित्य को समृद्ध करने वाली विदुषियों का गौरवशाली परिचय — मैत्रेयी, गार्गी, 24 वैदिक ऋषिकाएँ, विजयाङ्का (सर्वशुक्ला सरस्वती), गङ्गादेवी (मधुराविजयम्), तिरुमलाम्बा तथा आधुनिक विदुषी पण्डिता क्षमाराव।', 6, 17, true),
  ('bseb-10-san-ch5', 'bseb-10-sil-san', 5, 'Bharatamahima (Glory of India — Puranic & Modern Sanskrit Verses)', 'भारतमहिमा (विष्णु-भागवत पुराण एवं आधुनिक देशभक्ति पद्य)', 'Five inspiring verses singing India’s natural beauty, sacred geography, unity in diversity, and spiritual fortune — pairing two Puranic classics (Vishnu & Bhagavata Puranas, where even the gods sing songs of Bharata) with three modern patriotic Sanskrit stanzas.', 'विष्णु पुराण और भागवत पुराण के दो पौराणिक श्लोकों तथा तीन आधुनिक देशभक्ति पद्यों के माध्यम से भारतवर्ष की दिव्य महिमा, देवताओं द्वारा भारत-गान, प्रकृति की रमणीयता, अनेकता में एकता और राष्ट्रभक्ति का सस्वर चित्रण।', 6, 16, true),
  ('bseb-10-san-ch6', 'bseb-10-sil-san', 6, 'Bharatiya Sanskarah (The Sixteen Sacred Hindu Samskaras)', 'भारतीयसंस्काराः (षोडश संस्कार — जीवन के पावन सोपान)', 'A rich cultural essay explaining the 16 Samskaras (षोडश संस्कार) that refine human personality across 5 life stages: 3 pre-birth (Garbhadhana, Pumsavana, Simantonnayana), 6 childhood, 5 educational (Akshararambha to Samavartana), 1 marriage/Grihastha (8 rituals), and 1 post-death (Antyeshti).', 'भारतीय संस्कृति की अद्वितीय पहचान "षोडश (16) संस्कारों" का प्रमाणिक वर्णन — जन्मपूर्व (3), शैशव (6), शिक्षा (5), विवाह/गृहस्थ (1 — वाग्दान, कन्यादान, सप्तपदी आदि) तथा मरणोत्तर अन्त्येष्टि (1) — जीवन को परिष्कृत करने वाले सभी संस्कारों की संपूर्ण तालिका।', 7, 20, true),
  ('bseb-10-san-ch7', 'bseb-10-sil-san', 7, 'Nitishlokah (Verses of Wisdom — Viduraniti, Mahabharata)', 'नीतिश्लोकाः (महात्मा विदुर की "विदुरनीति" — महाभारत उद्योगपर्व)', 'Ten luminous ethical verses spoken by wise Minister Vidura to anxious King Dhritarashtra in the Mahabharata’s Udyogaparva — defining the true scholar (Pandita), the fool (Mudhacheta), the 3 gates to hell, 6 obstacles to prosperity, 4 protections, and honouring women as pillars of home fortune.', 'महाभारत के उद्योगपर्व (विदुरनीति) में धृतराष्ट्र और महात्मा विदुर के संवाद के 10 जीवनोपयोगी नीति-श्लोक — सच्चे पण्डित के लक्षण, मूढ़चेता (नराधम) की पहचान, नरक के 3 द्वार, उन्नति में बाधक 6 दोष, सत्य-योग-मृजा-वृत्त से रक्षा तथा घर की श्री (लक्ष्मी) स्त्रियों का सम्मान।', 7, 20, true),
  ('bseb-10-san-ch8', 'bseb-10-sil-san', 8, 'Karmavirakatha (The Triumph of Diligence — Rampravesh Ram of Bhikhantola)', 'कर्मवीरकथा (बिहार के भीखनटोला का कर्मवीर रामप्रवेश राम)', 'An inspiring modern Bihar story of Rampravesh Ram, a poor Dalit boy born in a crumbling hut in remote Bhikhantola village who rose through an empathetic teacher’s mentorship, self-study, scholarships, and college tuition jobs to top the Central Public Service (UPSC) examination.', 'बिहार के दुर्गम प्रान्त "भीखनटोला" गाँव की टूटी झोपड़ी में जन्मे निर्धन दलित बालक "रामप्रवेश राम" की प्रेरणादायी संघर्ष-गाथा — एक नवीन-दृष्टि शिक्षक के मार्गदर्शन, स्वाध्याय, छात्रवृत्ति व अदम्य परिश्रम से स्नातक में प्रथम स्थान तथा केन्द्रीय लोक सेवा परीक्षा में उच्चतम सफलता तक की यात्रा।', 6, 16, true)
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
-- CHAPTER 1: BSEB-10-SAN-CH1 — Mangalam (Invocation — Five Sacred Upanishadic Mantras)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: मङ्गलम् (पाँच उपनिषद् मन्त्र)",
  "title_en": "30-Second Mindmap: Mangalam (Five Upanishad Mantras)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san1-root",
    "label_hi": "मङ्गलम् (Mangalam)",
    "label_en": "Mangalam — Invocation",
    "subtitle_hi": "पीयूषम्-2, पाठ 1 · संकलनकर्ता: महर्षि वेदव्यास (उपनिषद्)",
    "subtitle_en": "Piyusham-2, Ch 1 · Compiled from Principal Upanishads"
  },
  "branches": [
    {
      "id": "san1-b1",
      "label_hi": "1. परिचय एवं दार्शनिक भाव",
      "label_en": "1. Introduction & Upanishadic Core",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san1-b1a",
          "label_hi": "उपनिषद् = वैदिक वाङ्मय के अंतिम भाग (गुरु के समीप बैठकर प्राप्त ज्ञान)",
          "label_en": "Upanishads = final essence of Vedic literature on Purusha/Brahman"
        },
        {
          "id": "san1-b1b",
          "label_hi": "संकलन: कुल 5 मन्त्र (4 अलग-अलग उपनिषदों से)",
          "label_en": "Collection: 5 sacred mantras drawn from 4 Upanishads"
        }
      ]
    },
    {
      "id": "san1-b2",
      "label_hi": "2. मन्त्र 1–2 (सत्य व आत्मा)",
      "label_en": "2. Mantras 1–2 (Truth & Self)",
      "color": "#059669",
      "children": [
        {
          "id": "san1-b2a",
          "label_hi": "ईशावास्य: \"हिरण्मयेन पात्रेण सत्यस्यापिहितं मुखम्\"",
          "label_en": "Ishavasya: Golden vessel covers the face of Truth"
        },
        {
          "id": "san1-b2b",
          "label_hi": "कठोपनिषद्: \"अणोरणीयान् महतो महीयान्\" — जन्तु की हृदयरूपी गुहा में स्थित आत्मा",
          "label_en": "Katha: Atman is smaller than the atom, greater than the great, in the heart cavity"
        }
      ]
    },
    {
      "id": "san1-b3",
      "label_hi": "3. मन्त्र 3–5 (विजय, एकता व मोक्ष)",
      "label_en": "3. Mantras 3–5 (Victory & Liberation)",
      "color": "#D97706",
      "children": [
        {
          "id": "san1-b3a",
          "label_hi": "मुण्डकोपनिषद् 1: \"सत्यमेव जयते नानृतम्\" — देवलोक का मार्ग (देवयानः)",
          "label_en": "Mundaka 1: Truth alone triumphs (national motto of India)"
        },
        {
          "id": "san1-b3b",
          "label_hi": "मुण्डकोपनिषद् 2: \"यथा नद्यः स्यन्दमानाः समुद्रे\" — नाम-रूप त्यागकर ब्रह्म में लीन",
          "label_en": "Mundaka 2: As rivers merge in the ocean shedding name and form, the wise attain Purusha"
        },
        {
          "id": "san1-b3c",
          "label_hi": "श्वेताश्वतर: \"वेदाहमेतं पुरुषं महान्तम्\" — मृत्यु को पार करने का एकमात्र मार्ग",
          "label_en": "Shvetashvatara: Knowing the luminous Purusha is the sole path beyond death"
        }
      ]
    },
    {
      "id": "san1-b4",
      "label_hi": "4. बोर्ड संधि व परीक्षा सूत्र",
      "label_en": "4. Board Sandhi & Exam Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san1-b4a",
          "label_hi": "सत्यस्यापिहितम् = सत्यस्य + अपिहितम् (दीर्घ स्वर संधि)",
          "label_en": "Satyasyapihitam = Satyasya + Apihitam (Dirgha Sandhi)"
        },
        {
          "id": "san1-b4b",
          "label_hi": "नानृतम् = न + अनृतम् | तमसोऽपहरेत् / विद्वान्नामुरूपात्",
          "label_en": "Nanritam = Na + Anritam (Truth vs Falsehood)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san1-sec1",
    "order": 1,
    "heading_hi": "1. मङ्गलम् पाठ का सार एवं चारों उपनिषदों का मानचित्र",
    "heading_en": "1. Why \"Mangalam\" Opens the Book & Map of the 4 Upanishads",
    "analogy_hi": "जैसे बिहार में कोई भी शुभ कार्य, परीक्षा या यात्रा शुरू करने से पहले हम ईश्वर और सत्य का स्मरण करते हैं, वैसे ही **पीयूषम् भाग-2** का आरम्भ पांच उपनिषद्-मन्त्रों से होता है। **\"उपनिषद्\"** का अर्थ है — *गुरु के पास निष्ठापूर्वक बैठकर प्राप्त किया जाने वाला जीवन का सर्वोच्च सत्य*। ये मन्त्र पूछते हैं: संसार में असली विजय किसकी होती है और हमारे भीतर छिपा वह परम तत्त्व क्या है?",
    "analogy_en": "Just as every auspicious journey in Bihar begins with an invocation to truth and light, **Piyusham Part-2** opens with **Mangalam** — 5 sacred Upanishadic mantras exploring what hides truth, where the soul dwells, and how human life transcends narrow ego.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाँचों मन्त्र और उनके मूल उपनिषद् (100% गारंटीड बोर्ड तालिका)",
      "title_en": "All 5 Mantras & Their Exact Upanishadic Sources (Board Master Table)",
      "headers_hi": [
        "क्रम",
        "मूल उपनिषद्",
        "प्रथम चरण (श्लोकारम्भ)",
        "केन्द्रीय दर्शन"
      ],
      "headers_en": [
        "No.",
        "Source Upanishad",
        "Opening Phrase",
        "Core Teaching"
      ],
      "rows": [
        {
          "cells_hi": [
            "मन्त्र 1",
            "ईशावास्योपनिषद्",
            "हिरण्मयेन पात्रेण सत्यस्यापिहितं मुखम्",
            "स्वर्णमय आवरण हटाकर सत्य के दर्शन की प्रार्थना"
          ],
          "cells_en": [
            "Mantra 1",
            "Ishavasya Upanishad",
            "Hiranmayena patrena...",
            "Prayer to lift the golden veil hiding Truth"
          ]
        },
        {
          "cells_hi": [
            "मन्त्र 2",
            "कठोपनिषद्",
            "अणोरणीयान् महतो महीयान्",
            "जन्तु के हृदयरूपी गुहा में स्थित सूक्ष्म व महान् आत्मा"
          ],
          "cells_en": [
            "Mantra 2",
            "Katha Upanishad",
            "Anoraniyan mahato mahiyan",
            "Atman finer than an atom, greater than the greatest"
          ]
        },
        {
          "cells_hi": [
            "मन्त्र 3",
            "मुण्डकोपनिषद्",
            "सत्यमेव जयते नानृतम्",
            "सत्य की ही विजय होती है, असत्य (झूठ) की नहीं"
          ],
          "cells_en": [
            "Mantra 3",
            "Mundaka Upanishad",
            "Satyam eva jayate nanritam",
            "Truth alone triumphs (Devayana path)"
          ]
        },
        {
          "cells_hi": [
            "मन्त्र 4",
            "मुण्डकोपनिषद्",
            "यथा नद्यः स्यन्दमानाः समुद्रे",
            "नाम-रूप त्यागकर नदियों का समुद्र में मिलन = मोक्ष"
          ],
          "cells_en": [
            "Mantra 4",
            "Mundaka Upanishad",
            "Yatha nadyah syandamanah...",
            "As rivers drop names to merge in sea, wise merge in Brahman"
          ]
        },
        {
          "cells_hi": [
            "मन्त्र 5",
            "श्वेताश्वतरोपनिषद्",
            "वेदाहमेतं पुरुषं महान्तम्",
            "अंधकार से परे आदित्यवर्ण परम पुरुष का साक्षात्कार"
          ],
          "cells_en": [
            "Mantra 5",
            "Shvetashvatara Upanishad",
            "Vedahametam purusham mahantam",
            "Knowing the radiant Supreme Being conquers death"
          ]
        }
      ]
    },
    "concept_md_hi": "### उपनिषद् का दार्शनिक परिचय\n- **उप + नि + षद्** = गुरु के समीप बैठकर अज्ञान का नाश करने वाली ब्रह्मविद्या।\n- वैदिक वाङ्मय के अंतिम भाग को **वेदान्त** या **उपनिषद्** कहते हैं। इसके रचयिता मुख्य रूप से **महर्षि वेदव्यास** माने जाते हैं।\n- इस पाठ में **4 उपनिषदों** से कुल **5 मन्त्र** संकलित हैं (मुण्डकोपनिषद् से दो मन्त्र हैं — मन्त्र 3 और मन्त्र 4)।\n- ये मन्त्र **पद्यात्मक (श्लोक रूप में)** हैं।",
    "concept_md_en": "### Key Facts on the Upanishads\n- **Upanishad** literally means sacred wisdom gained by sitting close to a realized teacher.\n- They form the concluding philosophy of Vedic literature (**Vedanta**), illuminating **Paramapurusha / Paramatma**.\n- **Mangalam** contains **5 verses** from **4 Upanishads** (Mundaka contributes two mantras: #3 and #4).",
    "exam_tip_hi": "बिहार बोर्ड का बार-बार पूछा जाने वाला प्रश्न: **\"हिरण्मयेन पात्रेण...\"** किस उपनिषद् से है? → **ईशावास्योपनिषद्**, तथा **\"अणोरणीयान्...\"** → **कठोपनिषद्**!",
    "exam_tip_en": "High-frequency MCQ pair: **\"Hiranmayena patrena...\"** -> **Ishavasya Upanishad**; **\"Anoraniyan...\"** -> **Katha Upanishad**.",
    "glossary_terms": [
      {
        "term_hi": "हिरण्मयेन पात्रेण (हि-रण्-म-ये-न पा-त्रे-ण)",
        "term_en": "Hiranmayena patrena",
        "pronunciation_hi": "हिरण्मयेन पात्रेण",
        "definition_hi": "सोने जैसे चमकते हुए (ज्योतिर्मय) ढक्कन या आवरण से।",
        "definition_en": "By a golden, dazzling vessel/lid (symbolic of worldly glamour)."
      },
      {
        "term_hi": "अपिहितम् (अ-पि-हि-तम्)",
        "term_en": "Apihitam",
        "pronunciation_hi": "अपिहितम्",
        "definition_hi": "ढका हुआ (covered / concealed)।",
        "definition_en": "Covered, veiled, or hidden from ordinary sight."
      }
    ],
    "quick_check": {
      "q_hi": "मङ्गलम् पाठ में कुल कितने मन्त्र संकलित हैं और वे किस रूप में हैं?",
      "q_en": "How many mantras are compiled in Mangalam and in what literary form?",
      "answer_hi": "कुल **5 मन्त्र** हैं, जो **पद्यात्मक (श्लोक)** रूप में 4 उपनिषदों से लिए गए हैं।",
      "answer_en": "Total **5 mantras** in **verse (Padya)** form taken from 4 Upanishads."
    }
  },
  {
    "id": "san1-sec2",
    "order": 2,
    "heading_hi": "2. मन्त्र 1 व 2: सस्वर पाठ, पदच्छेद, अन्वय और भावार्थ",
    "heading_en": "2. Mantras 1 & 2: Original Sanskrit, Word-Split (Padachhed), Anvaya & Meaning",
    "analogy_hi": "सोचिए सूरज की तेज़ चमक से आँखें चौंधिया जाती हैं और असली चेहरा छिप जाता है! पहले मन्त्र में ऋषि सूर्यदेव (**पूषन्**) से कहते हैं — *\"हे प्रभु! चमक-दमक (मोह-माया) का यह सुनहरा ढक्कन हटा दें ताकि सत्य के प्यासे हमें सत्य का दर्शन हो।\"* दूसरे मन्त्र में ऋषि बताते हैं कि वह सत्य-स्वरूप आत्मा हमारे **हृदय की गुफा** में बसता है।",
    "analogy_en": "Like intense golden glare hiding a subtle object behind light, Mantra 1 prays to **Pushan (the Sun-Lord)** to unveil Truth. Mantra 2 reveals that the supreme Self dwells secretly inside the **cave of every living heart**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मन्त्र 1 व 2 का पदच्छेद और व्याकरण विश्लेषण",
      "title_en": "Word-Split (Padachhed) & Philosophical Flow of Mantras 1–2",
      "direction": "LR",
      "steps": [
        {
          "id": "m1-a",
          "label_hi": "सत्यस्यापिहितं मुखम्",
          "label_en": "Satyasyapihitam mukham",
          "detail_hi": "सत्यस्य + अपिहितम् (दीर्घ संधि) = सत्य का मुख ढका है",
          "detail_en": "Satyasya + apihitam = Face of Truth is covered",
          "accent": "amber"
        },
        {
          "id": "m1-b",
          "label_hi": "हे पूषन्! अपावृणु",
          "label_en": "Pushan! Apavrinu",
          "detail_hi": "हे सूर्य (पूषन्)! उस स्वर्ण आवरण को हटा दें",
          "detail_en": "O Nourisher/Sun! Uncover it for the seeker of Truth",
          "accent": "indigo"
        },
        {
          "id": "m2-a",
          "label_hi": "अणोरणीयान् महतो महीयान्",
          "label_en": "Anoraniyan mahato mahiyan",
          "detail_hi": "अणु से सूक्ष्म, महान् से भी महान् (आत्मा)",
          "detail_en": "Finer than the atom, larger than the cosmos",
          "accent": "emerald"
        },
        {
          "id": "m2-b",
          "label_hi": "जन्तोर्निहितो गुहायाम्",
          "label_en": "Jantornihito guhayam",
          "detail_hi": "जन्तु की हृदयरूपी गुफा में स्थित (अक्रतु देखता है)",
          "detail_en": "Lodged in the heart-cave; seen only when desire fades",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "m1-a",
          "to": "m1-b",
          "label_hi": "प्रार्थना",
          "label_en": "Prayer"
        },
        {
          "from": "m1-b",
          "to": "m2-a",
          "label_hi": "सत्य स्वरूप",
          "label_en": "Realization"
        },
        {
          "from": "m2-a",
          "to": "m2-b",
          "label_hi": "निवास स्थान",
          "label_en": "Abode"
        }
      ]
    },
    "concept_md_hi": "### मन्त्र 1 (ईशावास्योपनिषद्)\n> **हिरण्मयेन पात्रेण सत्यस्यापिहितं मुखम्।**\n> **तत्त्वं पूषन्नपावृणु सत्यधर्माय दृष्टये।।**\n- **पदच्छेद:** हिरण्मयेन पात्रेण **सत्यस्य + अपिहितम्** मुखम्। तत् + **त्वम् + पूषन् + अपावृणु** सत्य-धर्माय दृष्टये।\n- **अन्वय:** (हे) पूषन्! हिरण्मयेन पात्रेण सत्यस्य मुखम् अपिहितम् (अस्ति), सत्यधर्माय दृष्टये तत् त्वम् अपावृणु।\n- **भावार्थ:** हे सूर्यदेव (परमेश्वर)! सत्य का मुख सोने जैसे चमकीले (भौतिक मोह-माया रूपी) पात्र से ढका हुआ है। सत्य धर्म का पालन करने वाले मुझ साधक को दर्शन देने के लिए उस आवरण को हटा दें।\n\n### मन्त्र 2 (कठोपनिषद्)\n> **अणोरणीयान् महतो महीयान् आत्मस्य जन्तोर्निहितो गुहायाम्।**\n> **तमक्रतुः पश्यति वीतशोको धातुप्रसादान्महिमानमात्मनः।।**\n- **पदच्छेद:** **अणोः + अणीयान्** **महतः + महीयान्**, आत्मा अस्य **जन्तोः + निहितः** गुहायाम्। **तम् + अक्रतुः** पश्यति **वीतशोकः** **धातुः + प्रसादात्** महिमानम् आत्मनः।\n- **भावार्थ:** प्राणी की हृदयरूपी गुफा में विद्यमान यह आत्मा **अणु से भी छोटा** और **महान् से भी बड़ा** है। सांसारिक कामनाओं से मुक्त (**अक्रतुः**) और शोकरहित विद्वान् व्यक्ति ही ईश्वर की कृपा से इस आत्मा की महिमा को देख पाता है।",
    "concept_md_en": "### Mantra 1 (Ishavasya Upanishad)\n> *Hiranmayena patrena satyasyapihitam mukham. Tattvam pushannapavrinu satyadharmaya drishtaye.*\n- **Meaning:** The face of Truth is concealed by a golden vessel. O Sustainer (Pushan), remove that dazzling veil so that one devoted to Truth may behold it.\n\n### Mantra 2 (Katha Upanishad)\n> *Anoraniyan mahato mahiyan atmasya jantornihito guhayam.*\n- **Meaning:** Hidden in the heart-cavity of every creature dwells the Self — subtler than an atom and vaster than the vastest. Free from desire and grief, the calm seeker beholds its glory through divine grace.",
    "exam_tip_hi": "कठोपनिषद् के अनुसार **नदियों** की नहीं बल्कि **प्राणी की हृदयरूपी गुफा (जन्तोः गुहायाम्)** में आत्मा स्थित है — **वीतशोकः** (शोकरहित) और **अक्रतुः** (कामनारहित) ही इसे देखते हैं!",
    "exam_tip_en": "In Mantra 2, Atman resides in **Jantoh guhayam** (heart-cave of living beings), perceived by one who is **Akratuh** (desireless) and **Vitashokah** (sorrow-free).",
    "glossary_terms": [
      {
        "term_hi": "पूषन् (पू-षन्)",
        "term_en": "Pushan",
        "pronunciation_hi": "पूषन्",
        "definition_hi": "सूर्यदेव / जगत के पोषक परमात्मा (सम्बोधन)।",
        "definition_en": "The Nourisher; Vedic epithet for the Sun / Supreme Light."
      },
      {
        "term_hi": "अक्रतुः (अ-क्र-तुः)",
        "term_en": "Akratuh",
        "pronunciation_hi": "अक्रतुः",
        "definition_hi": "कामनाओं या स्वार्थपूर्ण इच्छाओं से रहित व्यक्ति।",
        "definition_en": "Free from selfish desires and cravings."
      }
    ],
    "quick_check": {
      "q_hi": "सत्य का मुख किस पात्र से ढका हुआ है और उसे हटाने की प्रार्थना किससे की गई है?",
      "q_en": "What covers the face of Truth, and who is prayed to uncover it?",
      "answer_hi": "सत्य का मुख **हिरण्मयेन (स्वर्णमय) पात्र** से ढका है और **पूषन् (सूर्यदेव/परमात्मा)** से उसे हटाने की प्रार्थना की गई है।",
      "answer_en": "It is covered by a **golden vessel (Hiranmayena patrena)**, and **Pushan (the Sun)** is prayed to uncover it."
    }
  },
  {
    "id": "san1-sec3",
    "order": 3,
    "heading_hi": "3. मन्त्र 3, 4 व 5: \"सत्यमेव जयते\", नदी-समुद्र उपमा एवं मोक्ष-दर्शन",
    "heading_en": "3. Mantras 3, 4 & 5: Truth Triumphs, Rivers-to-Ocean Metaphor & Conquering Death",
    "analogy_hi": "गंगा, गंडक और कोसी जैसी कितनी ही नदियाँ अलग-अलग नाम से बिहार में बहती हैं, पर जब वे **समुद्र** में मिल जाती हैं, तो उनका अलग नाम और रूप खत्म होकर वे विशाल समुद्र बन जाती हैं! **मुण्डकोपनिषद्** का चौथा मन्त्र यही समझाता है: जब ज्ञानी व्यक्ति *\"मैं\" और \"मेरा\"* (नाम-रूप) छोड़ देता है, तो वह परमात्मा में एक हो जाता है।",
    "analogy_en": "Think of Bihar rivers — Ganga, Gandak, Kosi — flowing with distinct names until they merge into the ocean, losing separate names and forms. Mundaka Upanishad uses this exact image to explain liberation (**Moksha**).",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मुण्डकोपनिषद् मन्त्र 4 का दृश्य आरेख: नदियों का समुद्र में विलय (नाम-रूप विहाय)",
      "title_en": "Visual Metaphor of Mantra 4: Rivers Merging into the Ocean (Dropping Name & Form)",
      "caption_hi": "जैसे बहती नदियाँ अपने नाम-रूप त्यागकर समुद्र में लीन होती हैं, वैसे ही विद्वान् परमात्मा को प्राप्त करते हैं।",
      "caption_en": "Just as flowing rivers shed distinct names and forms in the sea, the wise unite with the Supreme.",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 220,
          "height": 55,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 44,
          "text_hi": "प्रथम नदी (भिन्न नाम)",
          "text_en": "River 1 (Own Name)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 130,
          "y": 62,
          "text_hi": "सीमित रूप व धारा",
          "text_en": "Distinct Form & Flow",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 92,
          "width": 220,
          "height": 55,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 116,
          "text_hi": "द्वितीय नदी (भिन्न नाम)",
          "text_en": "River 2 (Own Name)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 130,
          "y": 134,
          "text_hi": "अहंकार = नाम व रूप",
          "text_en": "Nama & Rupa (Ego)",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 164,
          "width": 220,
          "height": 55,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 188,
          "text_hi": "साधक / विद्वान् पुरुष",
          "text_en": "Wise Seeker (Vidvan)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 130,
          "y": 206,
          "text_hi": "नाम-रूपात् विमुक्तः",
          "text_en": "Freed from Name & Form",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 245,
          "y1": 48,
          "x2": 375,
          "y2": 105,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 245,
          "y1": 120,
          "x2": 375,
          "y2": 120,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 245,
          "y1": 192,
          "x2": 375,
          "y2": 135,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 310,
          "y": 74,
          "text_hi": "विहाय",
          "text_en": "Shedding",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "ellipse",
          "cx": 500,
          "cy": 120,
          "rx": 115,
          "ry": 85,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 500,
          "y": 108,
          "text_hi": "समुद्र / परात्पर पुरुष",
          "text_en": "Ocean / Supreme Purusha",
          "fill": "#065F46",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 500,
          "y": 132,
          "text_hi": "अस्तं गच्छन्ति (विलय)",
          "text_en": "Complete Union (Moksha)",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 500,
          "y": 154,
          "text_hi": "दिव्य प्रकाश और अमरता",
          "text_en": "Eternal Light Beyond Death",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### मन्त्र 3 (मुण्डकोपनिषद् — भारत का राष्ट्रीय आदर्श वाक्य)\n> **सत्यमेव जयते नानृतम् सत्येन पन्था विततो देवयानः।**\n> **येनाक्रमन्त्यृषयो ह्याप्तकामा यत्र तत् सत्यस्य परमं निधानम्।।**\n- **पदच्छेद:** **सत्यम् + एव** जयते **न + अनृतम्**। सत्येन पन्था विततः देवयानः। येन **आक्रमन्ति + ऋषयः** **हि + आप्तकामाः** यत्र तत् सत्यस्य परमं निधानम्।\n- **भावार्थ:** **सत्य की ही जीत होती है, झूठ (असत्य) की नहीं।** सत्य से ही **देवलोक का मार्ग (देवयानः)** विस्तृत होता है, जिस पर चलकर पूर्णकामना (आप्तकामाः) ऋषिगण सत्य के परम खज़ाने (मोक्ष) को प्राप्त करते हैं।\n\n### मन्त्र 4 (मुण्डकोपनिषद् — नदी और समुद्र)\n> **यथा नद्यः स्यन्दमानाः समुद्रेऽस्तं गच्छन्ति नामरूपे विहाय।**\n> **तथा विद्वान्नामरूपाद्विमुक्तः परात्परं पुरुषमुपैति दिव्यम्।।**\n- **पदच्छेद:** यथा नद्यः स्यन्दमानाः **समुद्रे + अस्तम्** गच्छन्ति नाम-रूपे विहाय। तथा **विद्वान् + नाम-रूपात् + विमुक्तः** परात्परं पुरुषम् उपैति दिव्यम्।\n- **भावार्थ:** जिस प्रकार बहती हुई नदियाँ अपने **नाम और रूप को छोड़कर** समुद्र में लीन हो जाती हैं, उसी प्रकार विद्वान् पुरुष अपने नाम-रूप (अहंकार) से मुक्त होकर **सर्वश्रेष्ठ दिव्य परमात्मा** को प्राप्त कर लेता है।\n\n### मन्त्र 5 (श्वेताश्वतरोपनिषद् — मृत्यु पर विजय)\n> **वेदाहमेतं पुरुषं महान्तम् आदित्यवर्णं तमसः परस्तात्।**\n> **तमेव विदित्वाति मृत्युमेति नान्यः पन्था विद्यतेऽयनाय।।**\n- **पदच्छेद:** **वेद + अहम् + एतम्** पुरुषं महान्तम् आदित्य-वर्णम् तमसः परस्तात्। **तम् + एव** **विदित्वा + अति** मृत्युम् एति **न + अन्यः** पन्था **विद्यते + अयनाय**।\n- **भावार्थ:** मैं अज्ञानरूपी अंधकार से परे सूर्य के समान प्रकाशमान इस महान् परम पुरुष को जानता हूँ। उन्हीं को जानकर साधक **मृत्यु को पार (मृत्यु पर विजय)** कर जाता है; इसके अतिरिक्त मुक्ति का कोई दूसरा मार्ग नहीं है।",
    "concept_md_en": "### Mantras 3, 4 & 5 Summary\n- **Mantra 3 (Mundaka):** *Satyam eva jayate nanritam* — Truth alone wins, never falsehood. Truth expands the divine path (*Devayana*) by which desireless sages reach the supreme treasure of Truth.\n- **Mantra 4 (Mundaka):** Just as flowing rivers abandon name and form to merge into the ocean, the wise person freed from ego/name-form attains the transcendent Divine Being.\n- **Mantra 5 (Shvetashvatara):** *Vedahametam purusham mahantam...* — Knowing the sun-radiant Supreme Purusha beyond darkness alone carries one beyond death; there is no other path.",
    "exam_tip_hi": "**नान्यः पन्था विद्यतेऽयनाय** — यहाँ **अयनाय** का अर्थ \"मोक्ष/गमन के लिए\" है; यह श्वेताश्वतरोपनिषद् का अंतिम श्लोक है!",
    "exam_tip_en": "Note: **Ayanaya** means \"for liberation / the ultimate path\" in Mantra 5 (Shvetashvatara Upanishad).",
    "glossary_terms": [
      {
        "term_hi": "नानृतम् (ना-नृ-तम्)",
        "term_en": "Nanritam",
        "pronunciation_hi": "न + अनृतम् (झूठ नहीं)",
        "definition_hi": "न + अनृतम् = असत्य या झूठ नहीं (जीतता)।",
        "definition_en": "Na + Anritam = not falsehood/untruth."
      },
      {
        "term_hi": "स्यन्दमानाः (स्य-न्द-मा-नाः)",
        "term_en": "Syandamanah",
        "pronunciation_hi": "स्यन्दमानाः",
        "definition_hi": "निरंतर बहती हुई (नदियाँ)।",
        "definition_en": "Flowing steadily (describing rivers)."
      },
      {
        "term_hi": "विहाय (वि-हा-य)",
        "term_en": "Vihaya",
        "pronunciation_hi": "विहाय",
        "definition_hi": "छोड़कर / त्यागकर (वि + हा + ल्यप् प्रत्यय)।",
        "definition_en": "Abandoning / giving up (vi + ha + lyap suffix)."
      }
    ],
    "quick_check": {
      "q_hi": "नदियाँ क्या छोड़कर समुद्र में मिल जाती हैं?",
      "q_en": "What do rivers leave behind when they merge into the ocean?",
      "answer_hi": "अपने **नाम और रूप (नामरूपे विहाय)** को छोड़कर समुद्र में अस्त हो जाती हैं।",
      "answer_en": "Their distinct **name and form (nama-rupe vihaya)**."
    }
  },
  {
    "id": "san1-sec4",
    "order": 4,
    "heading_hi": "4. परीक्षा-उपयोगी व्याकरण (संधि, समास, प्रत्यय) एवं 2-अंकीय हिंदी उत्तर",
    "heading_en": "4. Board Vyakarana Breakdown (Sandhi, Pratyaya) & 2-Mark Hindi Answer Frames",
    "analogy_hi": "संस्कृत की 100-अंकीय बोर्ड परीक्षा में आधे से ज़्यादा प्रश्न व्याकरण से आते हैं! अगर आप पाठ के श्लोकों के ही शब्दों का **संधि-विच्छेद** और **प्रत्यय** साथ-साथ सीख लें, तो आपकी **साहित्य और व्याकरण** दोनों की तैयारी एक साथ 100% हो जाएगी।",
    "analogy_en": "Half of the BSEB Class 10 Sanskrit paper tests grammar! Mastering Sandhi and suffixes directly from the chapter mantras boosts both your textbook and grammar scores.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मङ्गलम् पाठ के प्रमुख संधि-विच्छेद, प्रत्यय एवं विभक्ति",
      "title_en": "High-Yield Sandhi, Pratyaya & Vibhakti from Mangalam",
      "headers_hi": [
        "संयुक्त पद",
        "संधि-विच्छेद / प्रत्यय",
        "संधि / व्याकरण प्रकार"
      ],
      "headers_en": [
        "Word",
        "Split / Root",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "सत्यस्यापिहितम्",
            "सत्यस्य + अपिहितम्",
            "दीर्घ स्वर संधि (अ + अ = आ)"
          ],
          "cells_en": [
            "Satyasyapihitam",
            "Satyasya + apihitam",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "अणोरणीयान्",
            "अणोः + अणीयान्",
            "विसर्ग संधि (उत्व-पूर्वरूप)"
          ],
          "cells_en": [
            "Anoraniyan",
            "Anoh + aniyan",
            "Visarga Sandhi"
          ]
        },
        {
          "cells_hi": [
            "नानृतम्",
            "न + अनृतम्",
            "दीर्घ स्वर संधि + नञ् तत्पुरुष समास"
          ],
          "cells_en": [
            "Nanritam",
            "Na + anritam",
            "Dirgha Sandhi + Nan-Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "समुद्रेऽस्तम्",
            "समुद्रे + अस्तम्",
            "पूर्वरूप स्वर संधि (ए + अ = एऽ)"
          ],
          "cells_en": [
            "Samudre-stam",
            "Samudre + astam",
            "Purvarupa Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "विहाय / विदित्वा",
            "वि+हा+ल्यप् / विद्+क्त्वा",
            "ल्यप् व क्त्वा प्रत्यय (\"कर\" अर्थ में)"
          ],
          "cells_en": [
            "Vihaya / Viditva",
            "vi+ha+lyap / vid+ktva",
            "Absolutive Participles"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के 2-अंकीय हिंदी उत्तर कैसे लिखें? (2 सटीक मॉडल उत्तर)\n1. **प्रश्न: आत्मा का स्वरूप कैसा है और वह कहाँ रहती है?**\n   - **उत्तर:** कठोपनिषद् के अनुसार आत्मा **अणु से भी सूक्ष्म** और **महान् से भी महान्** है। यह प्रत्येक प्राणी के **हृदयरूपी गुफा** में विद्यमान है। इसे केवल कामनारहित और शोकरहित विद्वान् ही ईश्वरीय कृपा से देख सकते हैं।\n2. **प्रश्न: विद्वान् पुरुष ब्रह्म को किस प्रकार प्राप्त करते हैं?**\n   - **उत्तर:** मुण्डकोपनिषद् के अनुसार जिस प्रकार बहती हुई नदियाँ अपने **नाम और रूप को त्यागकर** समुद्र में विलीन हो जाती हैं, उसी प्रकार विद्वान् पुरुष अपने **नाम और रूप (अहंकार) से विमुक्त होकर** परम दिव्य पुरुष (ब्रह्म) को प्राप्त करते हैं।",
    "concept_md_en": "### How to Write Full-Marks 2M Hindi Answers (BSEB Pattern)\n- Always remember: In BSEB Class 10 Sanskrit, **all 2-mark textbook short questions are answered in clean Hindi!**\n- Quote **1 short key Sanskrit phrase** in parentheses (like *अणोरणीयान् महतो महीयान्* or *नामरूपे विहाय*) and cite the **Upanishad name** to impress the examiner for instant full 2/2 marks.",
    "exam_tip_hi": "संधि ट्रिक: **जन्तोर्निहितो** = जन्तोः + निहितः (विसर्ग का रेफ़ **र्** हुआ है), और **वेदाहमेतं** = वेद + अहम् + एतम्!",
    "exam_tip_en": "Grammar key: **Jantornihitah** = Jantoh + nihitah (Visarga becomes R); **Vedahametam** = Veda + aham + etam.",
    "glossary_terms": [
      {
        "term_hi": "वीतशोकः (वी-त-शो-कः)",
        "term_en": "Vitashokah",
        "pronunciation_hi": "वीतशोकः",
        "definition_hi": "जिसका सारा शोक और दुःख दूर हो चुका हो।",
        "definition_en": "One completely freed from grief and sorrow."
      },
      {
        "term_hi": "आप्तकामाः (आ-प्त-का-माः)",
        "term_en": "Aptakamah",
        "pronunciation_hi": "आप्तकामाः",
        "definition_hi": "जिनकी समस्त इच्छाएँ पूर्ण हो चुकी हों (मोक्षाभिलाषी ऋषि)।",
        "definition_en": "Self-fulfilled sages whose desires are fully realized."
      }
    ],
    "quick_check": {
      "q_hi": "\"सत्यस्यापिहितम्\" का सही संधि-विच्छेद क्या है?",
      "q_en": "What is the correct Sandhi split of \"Satyasyapihitam\"?",
      "answer_hi": "**सत्यस्य + अपिहितम्** (दीर्घ स्वर संधि)।",
      "answer_en": "**Satyasya + apihitam** (Dirgha Svara Sandhi)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ परिचय",
      "fact_hi": "मङ्गलम् पाठ में कुल 5 मन्त्र हैं (4 उपनिषदों से संकलित, पद्यात्मक)।",
      "fact_en": "5 verse mantras from 4 Upanishads."
    },
    {
      "tag": "मन्त्र 1 स्रोत",
      "fact_hi": "हिरण्मयेन पात्रेण... → ईशावास्योपनिषद् (सत्य का मुख सोने के पात्र से ढका है)।",
      "fact_en": "Hiranmayena patrena -> Ishavasya Upanishad."
    },
    {
      "tag": "मन्त्र 2 स्रोत",
      "fact_hi": "अणोरणीयान् महतो महीयान्... → कठोपनिषद् (हृदय की गुफा में आत्मा)।",
      "fact_en": "Anoraniyan mahato mahiyan -> Katha Upanishad."
    },
    {
      "tag": "मन्त्र 3 स्रोत",
      "fact_hi": "सत्यमेव जयते नानृतम्... → मुण्डकोपनिषद् (देवलोक का मार्ग = सत्य)।",
      "fact_en": "Satyam eva jayate -> Mundaka Upanishad."
    },
    {
      "tag": "मन्त्र 4 स्रोत",
      "fact_hi": "यथा नद्यः स्यन्दमानाः... → मुण्डकोपनिषद् (नाम-रूप छोड़कर समुद्र में लीन)।",
      "fact_en": "Yatha nadyah syandamanah -> Mundaka Upanishad."
    },
    {
      "tag": "मन्त्र 5 स्रोत",
      "fact_hi": "वेदाहमेतं पुरुषं महान्तम्... → श्वेताश्वतरोपनिषद् (आदित्यवर्ण पुरुष)।",
      "fact_en": "Vedahametam purusham -> Shvetashvatara Upanishad."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सभी पाँचों मन्त्रों का स्रोत केवल \"मुण्डकोपनिषद्\" समझ लेना।",
      "mistake_en": "Assuming all 5 mantras come from Mundaka Upanishad.",
      "fix_hi": "मुण्डक से केवल 2 मन्त्र हैं (सत्यमेव जयते व यथा नद्यः); पहला ईशावास्य, दूसरा कठ, पाँचवाँ श्वेताश्वतर है!",
      "fix_en": "Keep distinct: #1 Ishavasya, #2 Katha, #3 & #4 Mundaka, #5 Shvetashvatara!"
    },
    {
      "mistake_hi": "\"आत्मा किसकी गुफा में है?\" उत्तर में आकाश या पर्वत लिखना।",
      "mistake_en": "Confusing the abode of Atman.",
      "fix_hi": "स्पष्ट लिखें: **प्राणी की हृदयरूपी गुफा (जन्तोः गुहायाम्)** में आत्मा निहित है।",
      "fix_en": "Write accurately: hidden in the heart-cavity of living creatures (Jantoh guhayam)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "आत्मा का स्वरूप (कठोपनिषद्) एवं मंगलम के स्रोत",
      "topic_en": "Nature of Atman & Upanishad Sources",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "नदी और विद्वान् की उपमा (मोक्ष दर्शन)",
      "topic_en": "Rivers & Wise Seeker Comparison",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch1',
  2,
  'छात्र मङ्गलम् पाठ के पाँचों उपनिषद्-मन्त्रों का शुद्ध सस्वर वाचन, पदच्छेद, हिंदी भावार्थ और प्रमुख संधि-विच्छेद कर सकेंगे।',
  'Students will recite all 5 mantras with accurate Visarga/Halant pronunciation, break compound words, and explain their Upanishadic essence.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सस्वर श्लोक वाचन, संधि-विच्छेद और मन्त्र 1–3 शिक्षण",
    "phase_en": "Choral Chanting, Sandhi-Split & Mantras 1–3",
    "teacher_action_hi": "शिक्षक सर्वप्रथम सभी पाँचों मन्त्रों का स्पष्ट विसर्ग व हलन्त सहित आदर्श सस्वर वाचन करें और छात्रों से समवेत दोहरवाएँ। ब्लैकबोर्ड पर \"सत्यस्य+अपिहितम्\", \"न+अनृतम्\", \"अणोः+अणीयान्\" तोड़कर समझाएँ और ईशावास्य-कठ-मुण्डक तालिका बनाएँ।",
    "teacher_action_en": "Model expressive Sanskrit recitation focusing on Visarga and Halant pauses. Break Sandhi clusters on the board and map the Upanishad sources.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"अणोरणीयान् महतो महीयान् कः अस्ति?\" (आत्मा) और \"कस्य विजयः भवति?\" (सत्यस्य)।",
    "student_check_en": "Check recall: What is finer than the atom? (Atman) What alone triumphs? (Truth)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मन्त्र 4–5 नदी-समुद्र उपमा, 5-मिनट मौखिक अभ्यास व बोर्ड उत्तर लेखन",
    "phase_en": "Mantras 4–5 River Analogy, Oral Check & 2-Mark Hindi Answers",
    "teacher_action_hi": "ब्लैकबोर्ड पर गंगा नदी और समुद्र का चित्र बनाकर \"नामरूपे विहाय\" समझाएँ। फिर कक्षा में 4 समूह बनाकर मन्त्र-स्रोत मिलान खेल कराएँ और अंत में 2-अंकीय हिंदी प्रश्न-उत्तर लिखने का अभ्यास कराएँ।",
    "teacher_action_en": "Sketch rivers flowing into the ocean to explain ego-dissolution. Run a 4-group mantra-source matching drill and practice 2M Hindi board answers.",
    "student_check_hi": "प्रत्येक छात्र से एक संस्कृत शब्द (जैसे नानृतम्, अपिहितम्) का संधि-विच्छेद कॉपी पर कराएँ।",
    "student_check_en": "Have each student split one Sandhi word from the chapter cleanly in their notebook."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मङ्गलम् सूत्र-कोष्ठक",
    "heading_en": "Blackboard Mangalam Reference Box",
    "points_hi": [
      "कुल मन्त्र = 5 | स्रोत = 4 उपनिषद् (ईशावास्य 1, कठ 1, मुण्डक 2, श्वेताश्वतर 1)",
      "हिरण्मयेन पात्रेण = सत्य का मुख ढका है (ईशावास्य)",
      "अणोरणीयान् = अणु से सूक्ष्म आत्मा (जन्तोः गुहायाम् — कठ)",
      "सत्यमेव जयते = देवलोक का मार्ग (मुण्डक) | नद्यः समुद्रे = नामरूपे विहाय (मुण्डक)"
    ],
    "points_en": [
      "Total Mantras = 5 | Sources = 4 Upanishads",
      "Golden vessel conceals Truth -> Ishavasya",
      "Atman smaller than atom in heart-cave -> Katha",
      "Truth wins & rivers merge dropping name-form -> Mundaka"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "श्लोकांश पहचानो — उपनिषद् बताओ (5-मिनट मौखिक खेल)",
    "title_en": "Spot the Mantra, Name the Upanishad (5-Min Oral Relay)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड पर लिखे 4 उपनिषदों के नाम",
    "materials_en": "Chalkboard listing the 4 Upanishad names",
    "steps_hi": "शिक्षक श्लोक का केवल पहला शब्द बोलें (\"हिरण्मयेन...\", \"वेदाहमेतं...\", \"यथा नद्यः...\") और छात्र पंक्तिवार उपनिषद् का नाम व हिंदी अर्थ बताएँ।",
    "steps_en": "Teacher calls out the first words of any mantra; students identify the Upanishad and summarize its meaning in 1 sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मङ्गलम् के पाँचों मन्त्रों के प्रथम चरण और उनके उपनिषद् का नाम 2 बार सुंदर अक्षरों में लिखें।",
    "task_en": "Write all 5 mantra openings and their Upanishad sources twice."
  },
  {
    "level": "BOARD",
    "task_hi": "सत्यस्यापिहितम्, अणोरणीयान्, नानृतम् और समुद्रेऽस्तम् का संधि-विच्छेद लिखें तथा 2-अंकीय दो प्रश्न हल करें।",
    "task_en": "Split the 4 chapter Sandhi terms and answer 2 BSEB short questions in Hindi."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"सत्यमेव जयते\" भारत का राष्ट्रीय आदर्श वाक्य क्यों है और नदियों की उपमा हमें क्या सिखाती है? 5 वाक्यों में लिखें।",
    "task_en": "Reflect in 5 sentences on why \"Satyam Eva Jayate\" is India’s motto and what the river metaphor teaches."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र विसर्ग \"ः\" (जैसे अणोः, नद्यः, अक्रतुः) का उच्चारण और लेखन में लोप कर देते हैं।",
    "misconception_en": "Students drop the Visarga (ः) during reading and writing.",
    "correction_hi": "स्पष्ट अभ्यास कराएँ: विसर्ग का हल्का \"ह्\" जैसा उच्चारण और पुल्लिंग एकवचन/बहुवचन में इसकी अनिवार्यता समझाएँ।",
    "correction_en": "Drill light breath aspiration on Visarga and check every masculine nominative ending."
  },
  {
    "misconception_hi": "छात्र \"अणोरणीयान्\" में अणु को बड़ा और आत्मा को छोटा मानकर भ्रमित होते हैं।",
    "misconception_en": "Students confuse whether Atman is only small or both small and great.",
    "correction_hi": "दोनों विशेषण समझाएँ: आत्मा सूक्ष्म से सूक्ष्म (अणोरणीयान्) और महान् से भी महान् (महतो महीयान्) दोनों है!",
    "correction_en": "Clarify both paradoxes: Atman is simultaneously subtler than an atom and greater than the great."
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
    '10000008-0001-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'मन्त्र एवं उपनिषद् स्रोत', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मङ्गलम् पाठ के पाँचों मन्त्र किस उपनिषद् से हैं?',
    'Which Upanishads are the 5 mantras of Mangalam taken from?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"हिरण्मयेन पात्रेण\", \"अणोरणीयान्\", \"सत्यमेव जयते\", \"यथा नद्यः\", \"वेदाहमेतं\" — किन उपनिषदों से हैं?",
  "front_en": "Match the 5 mantras of Mangalam to their source Upanishads.",
  "back_hi": "1. हिरण्मयेन पात्रेण → ईशावास्य · 2. अणोरणीयान् → कठ · 3 व 4. सत्यमेव जयते व यथा नद्यः → मुण्डक · 5. वेदाहमेतं → श्वेताश्वतर।",
  "back_en": "1. Ishavasya · 2. Katha · 3 & 4. Mundaka · 5. Shvetashvatara Upanishad.",
  "pronunciation_hi": "ई-शा-वा-स्य · क-ठ · मु-ण्ड-क · श्वे-ता-श्व-त-र",
  "mnemonic_hi": "ट्रिक याद करें: ई-क-मु-मु-श्वे (ईशावास्य, कठ, मुण्डक, मुण्डक, श्वेताश्वतर)!",
  "mnemonic_en": "Remember the 5-letter chain: I - K - M - M - S!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'संधि-विच्छेद अभ्यास', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'सत्यस्यापिहितम्, नानृतम् और विहाय का अर्थ व व्याकरण क्या है?',
    'What is the grammar and meaning of Satyasyapihitam, Nanritam, and Vihaya?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सत्यस्यापिहितम् · नानृतम् · विहाय — संधि/प्रत्यय और हिंदी अर्थ बताएँ।",
  "front_en": "Give the breakdown and meaning of Satyasyapihitam, Nanritam, and Vihaya.",
  "back_hi": "सत्यस्य + अपिहितम् (सत्य का ढका हुआ) · न + अनृतम् (झूठ नहीं) · वि + हा + ल्यप् (छोड़कर)।",
  "back_en": "Satyasya + apihitam (truth veiled) · Na + anritam (not untruth) · Vi + ha + lyap (leaving behind).",
  "pronunciation_hi": "स-त्य-स्या-पि-हि-तम् · ना-नृ-तम् · वि-हा-य",
  "mnemonic_hi": "शब्द के आरम्भ में \"वि\" और अंत में \"य\" हो तो प्रायः ल्यप् प्रत्यय होता है (विहाय = छोड़कर)!",
  "mnemonic_en": "Prefix vi- + suffix -ya signals Lyap absolutive (\"having left behind\")."
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'मन्त्र व मूल ग्रंथ मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के मन्त्र-अंश को स्तंभ B के सही उपनिषद्/अर्थ से मिलाएँ:',
    'Match each mantra phrase in Column A with its exact Upanishad/meaning in Column B:',
    NULL, NULL,
    'प्रथम चरण देखकर चारों उपनिषदों से मिलाएँ।', 'Match the opening words with the exact Upanishad or concept.',
    'हिरण्मयेन पात्रेण = ईशावास्य, अणोरणीयान् = कठ, सत्यमेव जयते = मुण्डक, वेदाहमेतं = श्वेताश्वतर।', 'Ishavasya, Katha, Mundaka, and Shvetashvatara match the 4 respective verses.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match the Mangalam verses to their sources",
  "pairs": [
    {
      "id": "s1-m1",
      "left_hi": "हिरण्मयेन पात्रेण",
      "left_en": "Hiranmayena patrena",
      "right_hi": "ईशावास्योपनिषद् (स्वर्ण आवरण)",
      "right_en": "Ishavasya Upanishad"
    },
    {
      "id": "s1-m2",
      "left_hi": "अणोरणीयान् महतो महीयान्",
      "left_en": "Anoraniyan mahato mahiyan",
      "right_hi": "कठोपनिषद् (हृदय की गुफा में आत्मा)",
      "right_en": "Katha Upanishad"
    },
    {
      "id": "s1-m3",
      "left_hi": "सत्यमेव जयते नानृतम्",
      "left_en": "Satyam eva jayate nanritam",
      "right_hi": "मुण्डकोपनिषद् (सत्य की विजय)",
      "right_en": "Mundaka Upanishad"
    },
    {
      "id": "s1-m4",
      "left_hi": "वेदाहमेतं पुरुषं महान्तम्",
      "left_en": "Vedahametam purusham",
      "right_hi": "श्वेताश्वतरोपनिषद् (मृत्यु से पार)",
      "right_en": "Shvetashvatara Upanishad"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'श्लोक निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही उपनिषद्-सूक्ति सजाएँ: "सत्य की ही जीत होती है, असत्य की नहीं।"',
    'Arrange the Sanskrit motto: "Truth alone triumphs, not falsehood."',
    NULL, NULL,
    '"सत्यम्" के बाद निश्चयार्थक अव्यय "एव" और क्रिया "जयते" रखें।', 'Follow "सत्यम्" with "एव", then verb "जयते", then "न अनृतम्".',
    'सही सूक्ति: "सत्यम् एव जयते न अनृतम्" (संधि रूप: सत्यमेव जयते नानृतम्)।', 'Correct quote: "सत्यम् एव जयते न अनृतम्" (Mundaka Upanishad).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सत्य की ही विजय होती है, असत्य (झूठ) की नहीं।",
  "prompt_en": "Assemble the famous Mundaka Upanishad truth motto",
  "grammar_formula": "कर्ता (सत्यम्) + अव्यय (एव) + क्रिया (जयते) + निषेध (न अनृतम्)",
  "tokens": [
    "सत्यम्",
    "एव",
    "जयते",
    "न",
    "अनृतम्"
  ],
  "distractors": [
    "पराजयते",
    "असत्यम्"
  ],
  "correct_sentence": "सत्यम् एव जयते न अनृतम्",
  "pronunciation_hi": "स-त्य-मे-व ज-य-ते ना-नृ-तम्"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'श्लोक निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही संस्कृत वाक्य बनाएँ: "नदियाँ नाम और रूप त्यागकर समुद्र में विलीन हो जाती हैं।"',
    'Build the Sanskrit sentence from Mantra 4 about rivers merging in the ocean:',
    NULL, NULL,
    'पहले "यथा नद्यः" (जैसे नदियाँ), फिर "नामरूपे विहाय", अंत में "समुद्रे अस्तं गच्छन्ति"।', 'Start with "यथा नद्यः", then "नामरूपे विहाय", ending with "समुद्रे अस्तं गच्छन्ति".',
    'मुण्डकोपनिषद् का मूल क्रम: "यथा नद्यः नामरूपे विहाय समुद्रे अस्तं गच्छन्ति"।', 'Correct sequence: "यथा नद्यः नामरूपे विहाय समुद्रे अस्तं गच्छन्ति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जैसे नदियाँ नाम और रूप छोड़कर समुद्र में अस्त हो जाती हैं।",
  "prompt_en": "Assemble the Mantra 4 river-to-ocean Sanskrit sentence",
  "grammar_formula": "अव्यय + कर्ता (नद्यः) + कर्म-ल्यप् (नामरूपे विहाय) + अधिकरण-क्रिया",
  "tokens": [
    "यथा",
    "नद्यः",
    "नामरूपे",
    "विहाय",
    "समुद्रे",
    "अस्तं",
    "गच्छन्ति"
  ],
  "distractors": [
    "पर्वते",
    "गच्छति"
  ],
  "correct_sentence": "यथा नद्यः नामरूपे विहाय समुद्रे अस्तं गच्छन्ति",
  "pronunciation_hi": "य-था न-द्यः ना-म-रू-पे वि-हा-य स-मु-द्रे अ-स्तं ग-च्छ-न्ति"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'संदर्भ प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड उत्तर-पुस्तिका जाँच में छात्र को 2-अंकीय प्रश्न का सर्वोत्तम उत्तर चुनें:',
    'Pick the highest-scoring BSEB 2-mark answer framing for "Who attains the Supreme Purusha?":',
    NULL, NULL,
    'सटीक स्रोत (मुण्डकोपनिषद्) और मुख्य उपमा (नदियाँ + नाम-रूप त्याग) ढूँढें।', 'Look for the exact Upanishad citation and the river/name-form metaphor.',
    'मुण्डकोपनिषद् की नदी-समुद्र उपमा और "नामरूपे विहाय" का सटीक हिंदी स्पष्टीकरण पूरे 2/2 अंक दिलाता है।', 'Citing Mundaka Upanishad and the river metaphor earns a full 2/2 in Bihar Board.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बिहार बोर्ड उत्तर-लेखन जाँच: \"महान्तं पुरुषं कः उपैति?\"",
  "scene_title_en": "BSEB Answer Evaluation: \"How do the wise attain the Supreme Being?\"",
  "prompt_hi": "कक्षा 10 परीक्षा में नीचे दिए गए उत्तरों में से कौन-सा उत्तर पूरे 2/2 अंक प्राप्त करेगा?",
  "prompt_en": "Select the answer that strictly meets the BSEB marking rubric:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मुण्डकोपनिषद् के अनुसार जैसे नदियाँ नाम-रूप त्यागकर समुद्र में लीन होती हैं, वैसे ही विद्वान् नाम-रूप से मुक्त होकर दिव्य पुरुष को पाते हैं।",
      "label_en": "Per Mundaka Upanishad, just as rivers drop name and form in the sea, the wise shed ego to attain the Divine Being."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कठोपनिषद् के अनुसार केवल धनवान और बलवान व्यक्ति ही तपस्या से नदियों को पार कर ईश्वर को पाते हैं।",
      "label_en": "Per Katha Upanishad, only rich and strong people reach God."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "ईशावास्योपनिषद् में कहा गया है कि सोने का पात्र पहनने से विद्वान् संसार में प्रसिद्ध हो जाता है।",
      "label_en": "Ishavasya says wearing a golden vessel brings fame."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "नदियाँ समुद्र में न जाकर पहाड़ों में रुक जाती हैं, इसलिए विद्वानों को भी एकांत में रुकना चाहिए।",
      "label_en": "Rivers stop in mountains without reaching the ocean."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'मङ्गलम् स्रोत MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'मङ्गलम् पाठ कहाँ से संकलित है?',
    'From where is the chapter "Mangalam" compiled?',
    $json$[{"key":"A","text_hi":"वेद से","text_en":"From Vedas"},{"key":"B","text_hi":"उपनिषद् से","text_en":"From Upanishads"},{"key":"C","text_hi":"पुराण से","text_en":"From Puranas"},{"key":"D","text_hi":"रामायण से","text_en":"From Ramayana"}]$json$::jsonb, 'B',
    'वैदिक वाङ्मय का अंतिम दार्शनिक भाग।', 'The philosophical concluding portion of Vedic literature.',
    'मङ्गलम् पाठ के सभी 5 मन्त्र ईशावास्य, कठ, मुण्डक एवं श्वेताश्वतर उपनिषद् से संकलित हैं।', 'All 5 mantras of Mangalam come from the principal Upanishads.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'ईशावास्योपनिषद् MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सत्य का मुख किस पात्र से ढका हुआ है?',
    'By what kind of vessel is the face of Truth covered?',
    $json$[{"key":"A","text_hi":"हिरण्मय (सोने के) पात्र से","text_en":"By a golden vessel (Hiranmaya)"},{"key":"B","text_hi":"मृण्मय (मिट्टी के) पात्र से","text_en":"By a clay vessel"},{"key":"C","text_hi":"रजतमय (चाँदी के) पात्र से","text_en":"By a silver vessel"},{"key":"D","text_hi":"ताम्रमय (ताँबे के) पात्र से","text_en":"By a copper vessel"}]$json$::jsonb, 'A',
    'श्लोक का पहला शब्द — "हिरण्मयेन पात्रेण..."।', 'Recall the opening Sanskrit phrase: "Hiranmayena patrena...".',
    'ईशावास्योपनिषद् के प्रथम मन्त्र के अनुसार सत्य का मुख हिरण्मय (स्वर्णमय) पात्र से ढका है।', 'Truth is veiled by a dazzling golden vessel (Hiranmayena patrena).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'कठोपनिषद् MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्राणी के हृदयरूपी गुफा में कौन विद्यमान है?',
    'Who dwells inside the heart-cavity of every living being?',
    $json$[{"key":"A","text_hi":"शरीर","text_en":"Body"},{"key":"B","text_hi":"धन","text_en":"Wealth"},{"key":"C","text_hi":"आत्मा","text_en":"Atman (Self)"},{"key":"D","text_hi":"इन्द्रिय","text_en":"Sense organs"}]$json$::jsonb, 'C',
    'जो अणु से भी छोटा और महान् से भी बड़ा है।', 'Smaller than an atom, greater than the greatest.',
    'कठोपनिषद् में कहा गया है: "अणोरणीयान् महतो महीयान् आत्मस्य जन्तोर्निहितो गुहायाम्" — आत्मा हृदयरूपी गुहा में स्थित है।', 'The Self (Atman) dwells in the heart-cave of living beings.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'मुण्डकोपनिषद् MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'नदियाँ क्या छोड़कर समुद्र में मिल जाती हैं?',
    'What do rivers abandon before merging into the ocean?',
    $json$[{"key":"A","text_hi":"जल और वायु","text_en":"Water and air"},{"key":"B","text_hi":"किनारा और बालू","text_en":"Banks and sand"},{"key":"C","text_hi":"पर्वत और वृक्ष","text_en":"Mountains and trees"},{"key":"D","text_hi":"नाम और रूप","text_en":"Name and form"}]$json$::jsonb, 'D',
    '"नामरूपे विहाय" पद का अर्थ सोचें।', 'Translate the Sanskrit phrase "nama-rupe vihaya".',
    '"यथा नद्यः स्यन्दमानाः समुद्रेऽस्तं गच्छन्ति नामरूपे विहाय" — नदियाँ अपने नाम और रूप छोड़कर समुद्र में मिल जाती हैं।', 'Rivers leave behind their distinct name and form (nama-rupe vihaya).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'मन्त्र 3 देवयान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'देवलोक का मार्ग (देवयानः पन्थाः) किससे विस्तृत होता है?',
    'By what is the divine path (Devayana) opened and expanded?',
    $json$[{"key":"A","text_hi":"असत्य से","text_en":"Falsehood"},{"key":"B","text_hi":"सत्य से","text_en":"Truth"},{"key":"C","text_hi":"लोभ से","text_en":"Greed"},{"key":"D","text_hi":"अहंकार से","text_en":"Ego"}]$json$::jsonb, 'B',
    '"सत्येन पन्था विततो देवयानः"।', 'Recall "Satyena pantha vitato devayanah".',
    'मुण्डकोपनिषद् के अनुसार सत्य के द्वारा ही देवलोक का मार्ग (देवयानः) प्रशस्त होता है।', 'By Truth (Satyena) alone the path of the gods expands.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'व्याकरण संधि MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"नान्यः पन्था विद्यतेऽयनाय" — यह मन्त्र किस उपनिषद् से उद्धृत है?',
    'From which Upanishad is "Nanyah pantha vidyate-yanaya" taken?',
    $json$[{"key":"A","text_hi":"श्वेताश्वतरोपनिषद्","text_en":"Shvetashvatara Upanishad"},{"key":"B","text_hi":"ईशावास्योपनिषद्","text_en":"Ishavasya Upanishad"},{"key":"C","text_hi":"कठोपनिषद्","text_en":"Katha Upanishad"},{"key":"D","text_hi":"केनोपनिषद्","text_en":"Kena Upanishad"}]$json$::jsonb, 'A',
    'पाठ का पाँचवाँ (अंतिम) मन्त्र याद करें।', 'Recall the fifth and final mantra of Mangalam.',
    '"वेदाहमेतं पुरुषं महान्तम्..." और इसकी दूसरी पंक्ति "नान्यः पन्था विद्यतेऽयनाय" श्वेताश्वतरोपनिषद् से हैं।', 'The concluding mantra belongs to the Shvetashvatara Upanishad.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'Exam Pool: सत्यमेव जयते', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"सत्यमेव जयते" किस उपनिषद् का मूल मन्त्र है?',
    '"Satyam Eva Jayate" is the core mantra of which Upanishad?',
    $json$[{"key":"A","text_hi":"ईशावास्योपनिषद्","text_en":"Ishavasya Upanishad"},{"key":"B","text_hi":"बृहदारण्यकोपनिषद्","text_en":"Brihadaranyaka Upanishad"},{"key":"C","text_hi":"श्वेताश्वतरोपनिषद्","text_en":"Shvetashvatara Upanishad"},{"key":"D","text_hi":"मुण्डकोपनिषद्","text_en":"Mundaka Upanishad"}]$json$::jsonb, 'D',
    'मुण्डक से लिए गए दो मन्त्रों में पहला यही है।', 'This is the first of the two Mundaka mantras.',
    '"सत्यमेव जयते नानृतम्" मुण्डकोपनिषद् का प्रसिद्ध मन्त्र है, जो भारत का राष्ट्रीय आदर्श वाक्य भी है।', 'Satyam Eva Jayate comes from the Mundaka Upanishad.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'Exam Pool: अणोरणीयान्', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"सत्यस्यापिहितम्" पद का शुद्ध संधि-विच्छेद कौन-सा है?',
    'Choose the exact Sandhi split of "Satyasyapihitam":',
    $json$[{"key":"A","text_hi":"सत्य + स्यपिहितम्","text_en":"Satya + syapihitam"},{"key":"B","text_hi":"सत्यस्या + पिहितम्","text_en":"Satyasyaa + pihitam"},{"key":"C","text_hi":"सत्यस्य + अपिहितम्","text_en":"Satyasya + apihitam"},{"key":"D","text_hi":"सत्यस् + अपिहितम्","text_en":"Satyas + apihitam"}]$json$::jsonb, 'C',
    '"सत्य का" (षष्ठी एकवचन) + "ढका हुआ" (अपिहितम्)।', 'Genitive singular "सत्यस्य" + past participle "अपिहितम्".',
    'सत्यस्य + अपिहितम् में अ + अ = आ (दीर्घ स्वर संधि) होकर "सत्यस्यापिहितम्" बनता है।', 'Satyasya + apihitam combines via Dirgha Svara Sandhi into Satyasyapihitam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'नदी और विद्वान् में क्या समानता है? (मङ्गलम् पाठ के आधार पर हिंदी में लिखें)',
    'What similarity is drawn between rivers and the wise scholar in Mangalam?',
    NULL, NULL,
    'मुण्डकोपनिषद् के चौथे मन्त्र ("यथा नद्यः...") की उपमा लिखें।', 'Use the river-to-ocean analogy from Mantra 4 (Mundaka Upanishad).',
    NULL, NULL,
    'मुण्डकोपनिषद् के अनुसार जिस प्रकार निरंतर बहती हुई **नदियाँ अपने नाम और रूप को त्यागकर** समुद्र में विलीन हो जाती हैं, उसी प्रकार **विद्वान् पुरुष** भी अपने **नाम-रूप (अहंकार) से मुक्त होकर** परात्पर दिव्य पुरुष (परमात्मा) में लीन हो जाते हैं। दोनों में "निज पहचान त्यागकर परम लक्ष्य में एकाकार होने" की समानता है।', 'According to the Mundaka Upanishad, just as flowing **rivers give up their individual name and form** and merge into the ocean, **wise scholars** shed egoistic name and form to unite with the Supreme Divine Purusha.',
    $json$[{"cue_hi":"मुण्डकोपनिषद्: यथा नद्यः समुद्रे अस्तं गच्छन्ति","cue_en":"Mundaka Upanishad river metaphor"},{"cue_hi":"दोनों नाम और रूप (नामरूपे विहाय) त्यागते हैं","cue_en":"Both shed name and form to merge"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नदियों का नाम-रूप त्यागकर समुद्र में विलय लिखने पर","criterion_en":"Mentions rivers dropping name & form in ocean"},{"step_no":2,"marks":1,"criterion_hi":"विद्वान् का ब्रह्म/परम पुरुष में विलय स्पष्ट करने पर","criterion_en":"Connects to the wise attaining Supreme Purusha"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0001-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch1', 'दीर्घ / सप्रसंग व्याख्या (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"मङ्गलम्" पाठ के आधार पर सत्य, आत्मा और मोक्ष के उपनिषद् संदेश का सविस्तार वर्णन करें।',
    'Summarize the central philosophy of Truth, Atman, and Liberation (Moksha) presented in Mangalam.',
    NULL, NULL,
    'चारों उपनिषदों (ईशावास्य, कठ, मुण्डक, श्वेताश्वतर) के मुख्य श्लोक भाव लिखें।', 'Cover all 4 Upanishads cleanly in structured points.',
    NULL, NULL,
    '**"मङ्गलम्"** पाठ में चार उपनिषदों के पाँच मन्त्रों द्वारा जीवन के परम सत्य और मोक्ष का मार्ग दर्शाया गया है:

1. **सत्य का आवरण (ईशावास्योपनिषद्):** सत्य का मुख सोने जैसे चमकीले मोह-माया के पात्र से ढका है। साधक सूर्यदेव से इस आवरण को हटाने की प्रार्थना करता है।
2. **आत्मा का स्वरूप (कठोपनिषद्):** आत्मा अणु से भी सूक्ष्म और महान् से भी महान् है, जो प्राणी की हृदयरूपी गुफा में निहित है। इसे कामनारहित (अक्रतुः) और शोकरहित पुरुष ही देख सकता है।
3. **सत्य की विजय (मुण्डकोपनिषद्):** *"सत्यमेव जयते नानृतम्"* — संसार में सदैव सत्य की जीत होती है, असत्य की नहीं। सत्य ही देवलोक का मार्ग प्रशस्त करता है।
4. **मोक्ष और मृत्योत्तर विजय (मुण्डक व श्वेताश्वतर):** जैसे नदियाँ नाम-रूप छोड़कर समुद्र में मिलती हैं, वैसे ही विद्वान् अहंकार त्यागकर दिव्य पुरुष को पाते हैं और सूर्य-सदृश परमात्मा को जानकर मृत्यु से पार पा जाते हैं।', '**"Mangalam"** distills the spiritual philosophy of 4 principal Upanishads:

1. **Unveiling Truth (Ishavasya):** Golden worldly allure conceals Truth; seekers pray to Pushan to remove the veil.
2. **Nature of Atman (Katha):** Atman dwells in every creature''s heart-cavity — finer than the atom yet greater than the greatest — realized only when desire and sorrow cease.
3. **Victory of Truth (Mundaka):** *"Satyam eva jayate"* — Truth alone conquers and clears the divine path.
4. **Union & Immortality (Mundaka & Shvetashvatara):** Shedding ego just as rivers drop name and form in the sea, the wise realize the radiant Purusha and transcend death.',
    $json$[{"cue_hi":"ईशावास्य: स्वर्ण पात्र व सत्य दर्शन","cue_en":"Ishavasya: Golden vessel"},{"cue_hi":"कठ: अणोरणीयान् हृदय-गुहा में आत्मा","cue_en":"Katha: Subtle Atman in heart"},{"cue_hi":"मुण्डक: सत्यमेव जयते + नद्यः समुद्रे","cue_en":"Mundaka: Truth & rivers"},{"cue_hi":"श्वेताश्वतर: आदित्यवर्ण पुरुष से मृत्यु विजय","cue_en":"Shvetashvatara: Beyond death"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पाठ परिचय व उपनिषदों का उल्लेख","criterion_en":"Introduces Mangalam and 4 Upanishads"},{"step_no":2,"marks":1.5,"criterion_hi":"ईशावास्य (सत्य का मुख) व कठोपनिषद् (आत्मा का निवास)","criterion_en":"Explains golden veil and Atman in heart-cave"},{"step_no":3,"marks":1.5,"criterion_hi":"मुण्डक के दोनों श्लोक (सत्यमेव जयते व नदी उपमा)","criterion_en":"Explains Satyam Eva Jayate and river simile"},{"step_no":4,"marks":1,"criterion_hi":"श्वेताश्वतर (मृत्यु पर विजय) व निष्कर्ष","criterion_en":"Concludes with Shvetashvatara mantra"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-SAN-CH2 — Pataliputra Vaibhavam (The Glory of Ancient & Modern Patna)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पाटलिपुत्रवैभवम्",
  "title_en": "30-Second Mindmap: Pataliputra Vaibhavam",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san2-root",
    "label_hi": "पाटलिपुत्रवैभवम्",
    "label_en": "Glory of Pataliputra (Patna)",
    "subtitle_hi": "पीयूषम्-2, पाठ 2 · विधा: निबन्ध (2,500+ वर्ष इतिहास)",
    "subtitle_en": "Piyusham-2, Ch 2 · 2,500+ Years of Bihar Heritage"
  },
  "branches": [
    {
      "id": "san2-b1",
      "label_hi": "1. प्राचीन नाम व साहित्यिक प्रमाण",
      "label_en": "1. Ancient Names & Literary Quotes",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san2-b1a",
          "label_hi": "अन्य नाम: पाटलिग्राम, पुष्पपुरम्, कुसुमपुरम्, अज़ीमाबाद (मध्यकाल), पटना (पतन शब्द से)",
          "label_en": "Names: Pataligrama, Pushpapura, Kusumapura, Patna (from Pattanam)"
        },
        {
          "id": "san2-b1b",
          "label_hi": "दामोदरगुप्त (कुट्टनीमतम्): \"सरस्वतीकुलगृहं महानगरं... पुरन्दरस्थानम्\"",
          "label_en": "Damodargupta: \"Home of Goddess Saraswati, grander than Indra’s abode\""
        }
      ]
    },
    {
      "id": "san2-b2",
      "label_hi": "2. बुद्ध, मौर्य व गुप्त काल",
      "label_en": "2. Buddha, Maurya & Gupta Era",
      "color": "#059669",
      "children": [
        {
          "id": "san2-b2a",
          "label_hi": "भगवान बुद्ध की भविष्यवाणी: महानगर होगा, पर कलह-अग्निदाह-जलपूर से भय रहेगा",
          "label_en": "Buddha foresaw a great city threatened by feud, fire, and flood"
        },
        {
          "id": "san2-b2b",
          "label_hi": "चन्द्रगुप्त मौर्य (मेगस्थनीज वर्णन), अशोक (समृद्धि), गुप्तकाल (कौमुदीमहोत्सव — शरत्काल)",
          "label_en": "Mauryan defense, Ashoka’s splendour, Gupta Kaumudi festival in autumn"
        }
      ]
    },
    {
      "id": "san2-b3",
      "label_hi": "3. राजशेखर व विश्वविख्यात विद्वान्",
      "label_en": "3. Rajashekhara & Great Scholars",
      "color": "#D97706",
      "children": [
        {
          "id": "san2-b3a",
          "label_hi": "राजशेखर (काव्यमीमांसा): पाणिनि, पिङ्गल, व्याडि, वररुचि, पतञ्जलि ने यहीं ख्याति पाई",
          "label_en": "Panini, Pingala, Vyadi, Vararuchi, Patanjali were examined here"
        },
        {
          "id": "san2-b3b",
          "label_hi": "विदेशी यात्री: मेगस्थनीज (यूनान), फाह्यान, ह्वेनसांग, इत्सिंग",
          "label_en": "Foreign visitors: Megasthenes, Fa-Hien, Xuanzang (Hiuen Tsang), I-Tsing"
        }
      ]
    },
    {
      "id": "san2-b4",
      "label_hi": "4. सिख धर्म व आधुनिक पटना",
      "label_en": "4. Sikh Heritage & Modern Sites",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san2-b4a",
          "label_hi": "दशम गुरु गोविन्द सिंह जी का जन्मस्थान (गुरुद्वारा) + नगरपालन देवी: पटनदेवी",
          "label_en": "Birthplace of 10th Guru Gobind Singh Ji + City Goddess Patan Devi"
        },
        {
          "id": "san2-b4b",
          "label_hi": "आधुनिक स्थल: संग्रहालय, उच्च न्यायालय, सचिवालय, गोलघर, तारामण्डल, गान्धीसेतु",
          "label_en": "Patna Museum, High Court, Golghar, Planetarium, Mahatma Gandhi Setu"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san2-sec1",
    "order": 1,
    "heading_hi": "1. बिहार का गौरव: पाटलिपुत्र का नामकरण और दो अमर संस्कृत श्लोक",
    "heading_en": "1. Naming of Pataliputra & Two Immortal Sanskrit Verses",
    "analogy_hi": "जब भी आप पटना जंक्शन से बाहर निकलते हैं या गंगा किनारे गांधी सेतु देखते हैं, क्या आप जानते हैं कि आप उस धरती पर खड़े हैं जिसे हज़ार साल पहले कवि **दामोदरगुप्त** ने **धरती का तिलक** और **माँ सरस्वती का कुलगृह** कहा था? आज का **पटना** नाम संस्कृत के **\"पत्तनम्\"** (बंदरगाह) शब्द से निकला है, और नगर की रक्षा करने वाली देवी **पटनदेवी** आज भी पूजी जाती हैं!",
    "analogy_en": "Patna sits on 2,500+ years of living Sanskrit heritage! Poet **Damodargupta** hailed it as the \"forehead-ornament of the earth\" (*Mahitalatilakam*) and \"ancestral home of Goddess Saraswati\" (*Sarasvatikulagriham*). Modern \"Patna\" derives from **Pattanam** (river-port).",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "पाटलिपुत्र (पटना) का 2,500 वर्षीय गौरवशाली कालक्रम",
      "title_en": "2,500-Year Historical Timeline of Pataliputra",
      "events": [
        {
          "year": "बुद्ध काल",
          "title_hi": "पाटलिग्राम और बुद्ध की भविष्यवाणी",
          "title_en": "Pataligrama & Buddha’s Prophecy",
          "detail_hi": "गंगा तट पर स्थित ग्राम; बुद्ध ने कहा — यह नगर महानगर बनेगा, पर कलह, आग और बाढ़ का भय सदैव रहेगा।",
          "detail_en": "Buddha visited repeatedly and prophesied greatness alongside threats of feud, fire, and flood.",
          "highlight": true
        },
        {
          "year": "मौर्य काल",
          "title_hi": "चन्द्रगुप्त मौर्य एवं सम्राट् अशोक",
          "title_en": "Chandragupta Maurya & Ashoka",
          "detail_hi": "मेगस्थनीज (यूनानी राजदूत) ने रक्षा-व्यवस्था को अति उत्कृष्ट लिखा; अशोक के समय वैभव शिखर पर था।",
          "detail_en": "Greek envoy Megasthenes praised its defense; under Ashoka its splendour peaked.",
          "highlight": true
        },
        {
          "year": "गुप्त काल",
          "title_hi": "कौमुदीमहोत्सव (शरत्काल)",
          "title_en": "Kaumudi Mahotsava (Gupta Era)",
          "detail_hi": "शरद् ऋतु में अत्यंत आनंदमयी उत्सव मनाया जाता था जैसे आज दुर्गापूजा में उत्साह दिखता है।",
          "detail_en": "Grand autumn celebration comparable to today’s Durga Puja festivities."
        },
        {
          "year": "मध्य एवं आधुनिक",
          "title_hi": "गुरु गोविन्द सिंह जन्मस्थान और आधुनिक पटना",
          "title_en": "Guru Gobind Singh Ji & Modern Patna",
          "detail_hi": "सिखों के 10वें गुरु की जन्मस्थली, पटनदेवी, गोलघर, संग्रहालय व महासेतु गान्धीसेतु।",
          "detail_en": "Takht Sri Harmandir Ji, Patan Devi, Golghar, Museum, Gandhi Setu."
        }
      ]
    },
    "concept_md_hi": "### श्लोक 1: दामोदरगुप्त विरचित \"कुट्टनीमतम्\" से\n> **अस्ति महीतलतिलकं सरस्वतीकुलगृहं महानगरम्।**\n> **नाम्ना पाटलिपुत्रं परिभूतपुरन्दरस्थानम्।।**\n- **पदच्छेद:** अस्ति **महीतल-तिलकम्** **सरस्वती-कुलगृहम्** महानगरम्। नाम्ना पाटलिपुत्रम् **परिभूत-पुरन्दर-स्थानम्**।\n- **शब्दार्थ:** महीतलतिलकम् = पृथ्वी का तिलक (सिरमौर), सरस्वतीकुलगृहम् = विद्या का मंदिर, परिभूतपुरन्दरस्थानम् = देवराज इन्द्र के स्वर्ग (अमरावती) को भी मात देने वाला।\n- **भावार्थ:** दामोदरगुप्त कहते हैं कि गंगा के किनारे बसा **पाटलिपुत्र** नामक महानगर पृथ्वी का तिलक, विद्या की देवी सरस्वती का निवास-गृह तथा इन्द्रलोक को भी लज्जित करने वाला है।\n\n### श्लोक 2: राजशेखर कृत \"काव्यमीमांसा\" से\n> **अत्रोपवर्षवर्षाविह पाणिनिपिङ्गलाविह व्याडिः।**\n> **वररुचिपतञ्जली इह परीक्षिताः ख्यातिमुपजग्मुः।।**\n- **पदच्छेद:** **अत्र + उपवर्ष-वर्षौ + इह** **पाणिनि-पिङ्गलौ + इह** व्याडिः। **वररुचि-पतञ्जली** इह परीक्षिताः **ख्यातिम् + उपजग्मुः**।\n- **भावार्थ:** राजशेखर लिखते हैं कि पाटलिपुत्र में ही **उपवर्ष, वर्ष, पाणिनि (व्याकरण), पिङ्गल (छन्द), व्याडि, वररुचि तथा पतञ्जलि (योग व महाभाष्य)** ने परीक्षा में उत्तीर्ण होकर विश्वभर में यश प्राप्त किया!",
    "concept_md_en": "### Two Classical Verses Every Matric Student Must Know\n1. **Damodargupta (*Kuttanimatam*):** Calls Pataliputra *Mahitalatilakam* (jewel of the earth), *Sarasvatikulagriham* (seat of learning), surpassing even Indra’s heaven (*Purandarasthana*).\n2. **Rajashekhara (*Kavyamimamsa*):** Records that masters like **Upavarsha, Varsha, Panini, Pingala, Vyadi, Vararuchi, and Patanjali** proved their brilliance here and won immortal fame.",
    "exam_tip_hi": "दो ग्रन्थ-लेखक जोड़े 100% याद रखें: **कुट्टनीमतम्** → **दामोदरगुप्त**; **काव्यमीमांसा** → **राजशेखर**!",
    "exam_tip_en": "Locked PYQ pairs: *Kuttanimatam* = **Damodargupta**; *Kavyamimamsa* = **Rajashekhara**.",
    "glossary_terms": [
      {
        "term_hi": "पुरन्दरस्थानम् (पु-र-न्द-र-स्था-नम्)",
        "term_en": "Purandarasthanam",
        "pronunciation_hi": "पुरन्दरस्थानम्",
        "definition_hi": "इन्द्र का निवास-स्थान (स्वर्ग / अमरावती)।",
        "definition_en": "Indra’s celestial capital; Purandara = Lord Indra."
      },
      {
        "term_hi": "विपुलम् (वि-पु-लम्)",
        "term_en": "Vipulam",
        "pronunciation_hi": "विपुलम्",
        "definition_hi": "अत्यंत विशाल / बहुत बड़ा।",
        "definition_en": "Vast, immense, extensive."
      }
    ],
    "quick_check": {
      "q_hi": "\"कुट्टनीमतम्\" और \"काव्यमीमांसा\" के रचनाकार कौन-कौन हैं?",
      "q_en": "Who authored \"Kuttanimatam\" and \"Kavyamimamsa\"?",
      "answer_hi": "**कुट्टनीमतम्** के कवि **दामोदरगुप्त** और **काव्यमीमांसा** के रचनाकार **राजशेखर** हैं।",
      "answer_en": "**Damodargupta** wrote *Kuttanimatam*; **Rajashekhara** wrote *Kavyamimamsa*."
    }
  },
  {
    "id": "san2-sec2",
    "order": 2,
    "heading_hi": "2. भगवान बुद्ध की तीन भविष्यवाणियाँ एवं पाटलिपुत्र के प्राचीन नाम",
    "heading_en": "2. Lord Buddha’s Three Warnings & Evolution of the Name Patna",
    "analogy_hi": "क्या आप जानते हैं कि पटना के पुराने इलाके को आज भी **\"पटना सिटी\"** और **कुम्हरार** क्यों कहा जाता है? कुम्हरार में मौर्य सम्राटों के महल के स्तम्भ निकले हैं, और पटना का पुराना नाम **कुसुमपुर/पुष्पपुर** यहाँ गुलाब (पाटल) के फूलों की भरपूर खेती के कारण पड़ा था!",
    "analogy_en": "Today’s Kumhrar still holds Mauryan pillars, and the older names **Pushpapura / Kusumapura** celebrate the abundant **Patali** (trumpet/rose) flowers once cultivated around the ancient city.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पाटलिपुत्र नामों का ऐतिहासिक रूपांतरण",
      "title_en": "How Pataligrama Became Modern Patna",
      "direction": "LR",
      "steps": [
        {
          "id": "pt-1",
          "label_hi": "1. पाटलिग्राम",
          "label_en": "1. Pataligrama",
          "detail_hi": "बुद्ध काल में गंगा तट का ग्राम",
          "detail_en": "Village on Ganga bank in Buddha’s time",
          "accent": "slate"
        },
        {
          "id": "pt-2",
          "label_hi": "2. पुष्पपुर / कुसुमपुर",
          "label_en": "2. Pushpapura / Kusumapura",
          "detail_hi": "पाटल पुष्पों की अधिकता के कारण",
          "detail_en": "Due to abundant Patali flower cultivation",
          "accent": "amber"
        },
        {
          "id": "pt-3",
          "label_hi": "3. पाटलिपुत्रम्",
          "label_en": "3. Pataliputram",
          "detail_hi": "पाटलपुष्प की पुत्तलिका रचना से प्रचलित",
          "detail_en": "Imperial Mauryan/Gupta capital name",
          "accent": "indigo"
        },
        {
          "id": "pt-4",
          "label_hi": "4. पतन → पटना",
          "label_en": "4. Pattanam -> Patna",
          "detail_hi": "\"पतन\" (नगर/बंदरगाह) शब्द से आधुनिक पटना",
          "detail_en": "Modern Patna derived from \"Pattanam\"",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "pt-1",
          "to": "pt-2",
          "label_hi": "पुष्प समृद्धि",
          "label_en": "Blossoming"
        },
        {
          "from": "pt-2",
          "to": "pt-3",
          "label_hi": "महानगर",
          "label_en": "Capital"
        },
        {
          "from": "pt-3",
          "to": "pt-4",
          "label_hi": "मध्य/आधुनिक",
          "label_en": "Modern era"
        }
      ]
    },
    "concept_md_hi": "### मूल संस्कृत गद्यांश एवं हिंदी अर्थ (अति महत्त्वपूर्ण)\n- **बुद्ध-वचन:** *\"यदायं ग्रामो महानगरं भविष्यति, किन्तु कलहस्य अग्निदाहस्य जलपूरस्य च भयात् सर्वदाक्रान्तं भविष्यति।\"* — भगवान बुद्ध ने कहा था कि यह **पाटलिग्राम** भविष्य में महान नगर बनेगा, परन्तु **आपसी झगड़े (कलह), आगजनी (अग्निदाह) और बाढ़ (जलपूर)** के भय से सदैव आक्रान्त रहेगा।\n- **मेगस्थनीज का विवरण:** यूनानी राजदूत **मेगस्थनीज** ने अपने संस्मरण (इण्डिका) में लिखा कि **चन्द्रगुप्त मौर्य** के समय इस नगर की शोभा और **रक्षा-व्यवस्था (शोभा रक्षाव्यवस्था च)** अति उत्कृष्ट थी।\n- **अशोक काल:** प्रियदर्शी अशोक के समय यह नगर और अधिक समृद्ध (*सुतराम् समृद्धम्*) था।",
    "concept_md_en": "### Key Historical Facts from the Prose\n- **Buddha’s Three Threats:** *Kalaha* (internal strife), *Agnidaha* (fire), and *Jalapura* (flooding from the Ganga).\n- **Megasthenes:** Greek ambassador under Chandragupta Maurya praised the city’s exceptional beauty and defense system.\n- **Ashoka:** Under Emperor Ashoka (*Priyadarshi*), Pataliputra attained even greater prosperity.",
    "exam_tip_hi": "बोर्ड परीक्षा में बार-बार आता है: भगवान बुद्ध ने किस ग्राम को महानगर बनने की भविष्यवाणी की? → **पाटलिग्राम** (और कौन-से 3 भय बताए? → **कलह, अग्निदाह, जलपूर**)!",
    "exam_tip_en": "Remember all 3 threats prophesied by Buddha: **Kalaha (feud), Agnidaha (fire), Jalapura (flood)**.",
    "glossary_terms": [
      {
        "term_hi": "जलपूरः (ज-ल-पू-रः)",
        "term_en": "Jalapurah",
        "pronunciation_hi": "जलपूरः",
        "definition_hi": "बाढ़ (नदी के जल का उफान)।",
        "definition_en": "Flood / overflow of river water."
      },
      {
        "term_hi": "रक्षाव्यवस्था (र-क्षा-व्य-व-स्था)",
        "term_en": "Rakshavyavastha",
        "pronunciation_hi": "रक्षाव्यवस्था",
        "definition_hi": "सुरक्षा एवं सैन्य प्रशासनिक प्रबंध।",
        "definition_en": "Defense and security system."
      }
    ],
    "quick_check": {
      "q_hi": "यूनान का कौन-सा राजदूत चन्द्रगुप्त मौर्य के समय पाटलिपुत्र आया था?",
      "q_en": "Which Greek ambassador visited Pataliputra during Chandragupta Maurya’s reign?",
      "answer_hi": "**मेगस्थनीज (Megasthenes)** — यूनानी राजदूत।",
      "answer_en": "**Megasthenes** (Greek ambassador)."
    }
  },
  {
    "id": "san2-sec3",
    "order": 3,
    "heading_hi": "3. कौमुदीमहोत्सव, मध्यकालीन शिथिलता, सिख धर्म और दर्शनीय पटना",
    "heading_en": "3. Kaumudi Mahotsava, Sikh Guru Gobind Singh Ji & Modern Attractions",
    "analogy_hi": "आज बिहार में जैसे **दुर्गापूजा** पर हर गली में मेला, रोशनी और उत्साह होता है, बिल्कुल वैसे ही गुप्त वंश के शासन में **शरद् ऋतु** में यहाँ **कौमुदीमहोत्सव** धूमधाम से मनाया जाता था! और आज **पटना साहिब** में सिख भाइयों के दसवें गुरु **श्री गुरु गोविन्द सिंह जी** की पावन जन्मस्थली पूरे विश्व को आकर्षित करती है।",
    "analogy_en": "The textbook itself compares the ancient **Kaumudi Mahotsava** in autumn under the Guptas to today’s joyful **Durga Puja** celebrations across Bihar, alongside Patna’s global Sikh pilgrimage at Harmandir Sahib.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्राचीन पाटलिपुत्र बनाम आधुनिक पटना के प्रमुख स्तम्भ",
      "title_en": "Ancient Pataliputra vs Modern Patna — Complete Board Comparison",
      "headers_hi": [
        "पहलू",
        "प्राचीन गौरव",
        "आधुनिक / मध्यकाल"
      ],
      "headers_en": [
        "Aspect",
        "Ancient Glory",
        "Medieval & Modern"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमुख उत्सव",
            "कौमुदीमहोत्सव (गुप्तकाल, शरद् ऋतु)",
            "दुर्गापूजा आदि (उसी के समान उत्साह)"
          ],
          "cells_en": [
            "Festival",
            "Kaumudi Mahotsava (Gupta, Autumn)",
            "Durga Puja (same spirit)"
          ]
        },
        {
          "cells_hi": [
            "धार्मिक स्थल",
            "नगर की पालिका देवी — पटनदेवी",
            "गुरुद्वारा (10वें गुरु गोविन्द सिंह जी जन्मस्थल)"
          ],
          "cells_en": [
            "Sacred Sites",
            "Patan Devi (City Guardian)",
            "Gurudwara of 10th Guru Gobind Singh Ji"
          ]
        },
        {
          "cells_hi": [
            "शिक्षा / शास्त्र",
            "पाणिनि, पिङ्गल, व्याडि, पतञ्जलि की परीक्षा",
            "संग्रहालय, तारामण्डल, उच्च न्यायालय, जैविक उद्यान"
          ],
          "cells_en": [
            "Learning & Landmarks",
            "Exam center of Panini, Patanjali",
            "Museum, Planetarium, High Court, Zoo"
          ]
        },
        {
          "cells_hi": [
            "सेतु व संरचना",
            "गंगा तटीय दुर्ग (पाटलिग्राम)",
            "गान्धीसेतु (एशिया का प्रमुख सेतु), गोलघर, मौर्यावशेष"
          ],
          "cells_en": [
            "Engineering",
            "Ancient river fortification",
            "Mahatma Gandhi Setu, Golghar, Mauryan ruins"
          ]
        }
      ]
    },
    "concept_md_hi": "### मध्यकाल से आधुनिक युग तक\n- **मुद्राराक्षस व पुराण:** प्राचीन संस्कृत ग्रन्थों और *मुद्राराक्षस* में पाटलिपुत्र का पुराना नाम **पुष्पपुर** या **कुसुमपुर** मिलता है।\n- **मध्यकाल में अवनति:** मध्यकाल में पाटलिपुत्र लगभग एक हजार वर्षों तक जीर्णता (पिछड़ेपन) को प्राप्त रहा। **मुगल शासनकाल** में इसका पुनः उद्धार हुआ और **आङ्ग्लशासनकाल (अंग्रेज़ी काल)** में इसका भरपूर विकास हुआ।\n- **पटनदेवी व गुरुद्वारा:** नगर की रक्षा करने वाली देवी **पटनदेवी** हैं। सिख सम्प्रदाय के दसवें गुरु **गुरु गोविन्द सिंह जी** का जन्मस्थान **गुरुद्वारा** नाम से प्रसिद्ध है, जहाँ देश-विदेश से श्रद्धालु दर्शन करने आते हैं।\n- **प्रमुख दर्शनीय स्थल:** **संग्रहालय (Museum), उच्च न्यायालय, सचिवालय, गोलघर, तारामण्डल (Planetarium), जैविक उद्यान (Zoo), मौर्यकालीन अवशेष, महावीर मन्दिर** तथा गंगा नदी के ऊपर बना एशिया प्रसिद्ध **महात्मा गान्धी सेतु**।",
    "concept_md_en": "### Evolution from Medieval Era to Today\n- Ancient texts including *Mudrarakshasa* confirm the names **Pushpapura** and **Kusumapura**.\n- After stagnation in the early medieval period, the city revived under **Mughal** and **British rule**, emerging as modern Patna.\n- Key attractions listed in Sanskrit: *Sangrahalaya, Uchcha Nyayalaya, Sachivalaya, Golagriham, Taramandalam, Jaivikodyanam, Mauryakalikavasheshah, Mahavir Mandiram*, *Patandevi*, and *Guru Gobind Singh Ji's Gurudwara*.",
    "exam_tip_hi": "**कौमुदीमहोत्सव** किस वंश के समय और किस ऋतु में होता था? → **गुप्तवंश शासनकाल** में **शरत्काल (शरद् ऋतु)** में! (अति-प्रचलित PYQ)",
    "exam_tip_en": "Exact double-trap MCQ: **Kaumudi Mahotsava** was celebrated under the **Gupta dynasty** in **Sharad Ritu (autumn)**!",
    "glossary_terms": [
      {
        "term_hi": "प्रभूतम् (प्र-भू-तम्)",
        "term_en": "Prabhutam",
        "pronunciation_hi": "प्रभूतम्",
        "definition_hi": "अत्यधिक / बहुत अधिक मात्रा में।",
        "definition_en": "Abundant, enormous."
      },
      {
        "term_hi": "जीर्णताम् (जी-र्ण-ताम्)",
        "term_en": "Jirnatam",
        "pronunciation_hi": "जीर्णताम्",
        "definition_hi": "पुरानेपन या दुर्दशा/अवनति की स्थिति को।",
        "definition_en": "State of decay or decline."
      }
    ],
    "quick_check": {
      "q_hi": "सिखों के कौन-से गुरु का जन्म पाटलिपुत्र (पटना) में हुआ था?",
      "q_en": "Which Sikh Guru was born in Pataliputra (Patna)?",
      "answer_hi": "सिखों के **दसवें गुरु — श्री गुरु गोविन्द सिंह जी**।",
      "answer_en": "The **10th Sikh Guru — Guru Gobind Singh Ji**."
    }
  },
  {
    "id": "san2-sec4",
    "order": 4,
    "heading_hi": "4. पाठगत संधि-समास एवं बिहार बोर्ड 2-अंकीय व अनुच्छेद तैयारी",
    "heading_en": "4. Grammar Highlights & Dual Prep for 2M Answers + 7M Essay (\"पाटलिपुत्रम्\")",
    "analogy_hi": "एक मज़ेदार बात जानिए: इस एक पाठ को मन से पढ़ने पर आपकी **दोहरी जीत** होती है — पहले तो इस अध्याय से 6–8 अंक आते हैं, और दूसरा बोर्ड के **7-अंकीय अनुच्छेद-लेखन** में *\"पाटलिपुत्रम्\"* या *\"अस्माकं बिहारराज्यम्\"* अक्सर आता है — जहाँ आप इन्हीं वाक्यों का उपयोग कर सकते हैं!",
    "analogy_en": "Smart Board strategy: Sentences you master in **Pataliputra Vaibhavam** double up directly for your **7-mark Sanskrit Paragraph Writing** on *Pataliputram*!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाटलिपुत्रवैभवम् के प्रमुख संधि-विच्छेद व समास",
      "title_en": "Important Sandhi & Samasa from Chapter 2",
      "headers_hi": [
        "संयुक्त पद",
        "संधि / समास विग्रह",
        "व्याकरण नाम"
      ],
      "headers_en": [
        "Compound",
        "Split / Dissolve",
        "Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "पञ्चाधिकद्विसहस्रवर्ष",
            "पञ्च + अधिक + द्विसहस्रवर्ष",
            "दीर्घ स्वर संधि (2,500+ वर्ष)"
          ],
          "cells_en": [
            "Panchadhika...",
            "Pancha + adhika...",
            "Dirgha Sandhi (2,500 yrs)"
          ]
        },
        {
          "cells_hi": [
            "अत्रोपवर्षवर्षौ",
            "अत्र + उपवर्षवर्षौ",
            "गुण स्वर संधि (अ + उ = ओ)"
          ],
          "cells_en": [
            "Atropavarsha...",
            "Atra + upavarsha...",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "नगरेऽस्मिन्",
            "नगरे + अस्मिन्",
            "पूर्वरूप स्वर संधि (ए + अ = एऽ)"
          ],
          "cells_en": [
            "Nagare-smin",
            "Nagare + asmin",
            "Purvarupa Sandhi"
          ]
        },
        {
          "cells_hi": [
            "पाटलिपुत्रवैभवम्",
            "पाटलिपुत्रस्य वैभवम्",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Pataliputra Vaibhavam",
            "Pataliputrasya vaibhavam",
            "Shashthi Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाटलिपुत्रम् पर 7 स्वर्ण संस्कृत वाक्य (अनुच्छेद-लेखन के लिए भी उपयोगी)\n1. **पाटलिपुत्रं बिहारराज्यस्य राजधानी वर्तते।** (पटना बिहार राज्य की राजधानी है।)\n2. **एतत् नगरं गङ्गायाः तटे स्थितम् अस्ति।** (यह नगर गंगा के तट पर स्थित है।)\n3. **अस्य प्राचीनं नाम पुष्पपुरं कुसुमपुरं वा आसीत्।** (इसका पुराना नाम पुष्पपुर या कुसुमपुर था।)\n4. **भगवान् बुद्धः अत्र बहुकृत्वः समागतः।** (भगवान बुद्ध यहाँ अनेक बार पधारे।)\n5. **अत्र सरस्वतीकुलगृहं विद्वानः ख्यातिं प्राप्नुवन्।** (इस विद्या-केंद्र में विद्वानों ने यश पाया।)\n6. **अत्र पटनदेवी मन्दिरं गुरुद्वारा च दर्शनीयम् अस्ति।** (यहाँ पटनदेवी मंदिर व गुरुद्वारा दर्शनीय हैं।)\n7. **गोलगृहं तारामण्डलं गान्धीसेतुश्च अस्य वैभवं वर्धयन्ति।** (गोलघर, तारामंडल और गांधी सेतु इसका वैभव बढ़ाते हैं।)",
    "concept_md_en": "### 7 Golden Sanskrit Sentences (Chapter + 7M Essay Ready)\n- Memorizing these 7 short lines prepares you for both chapter questions AND the 7-mark *Pataliputram* essay in Section B of the board exam.",
    "exam_tip_hi": "संस्कृत में \"गंगा के किनारे\" के लिए **गङ्गायाः तटे** (षष्ठी + सप्तमी) लिखें, \"गंगा में\" नहीं!",
    "exam_tip_en": "Use **Gangayah tate** (genitive + locative) for \"on the bank of the Ganga\".",
    "glossary_terms": [
      {
        "term_hi": "बहुकृत्वः (ब-हु-कृ-त्वः)",
        "term_en": "Bahukritvah",
        "pronunciation_hi": "बहुकृत्वः",
        "definition_hi": "अनेक बार (many times)।",
        "definition_en": "Many times / repeatedly."
      },
      {
        "term_hi": "सुतराम् (सु-त-राम्)",
        "term_en": "Sutaram",
        "pronunciation_hi": "सुतराम्",
        "definition_hi": "अत्यन्त / भलीभाँति (अशोक के समय नगर सुतराम् समृद्ध था)।",
        "definition_en": "Exceedingly, vastly."
      }
    ],
    "quick_check": {
      "q_hi": "प्राचीन संस्कृत ग्रन्थों और \"मुद्राराक्षस\" नाटक में पाटलिपुत्र का क्या नाम मिलता है?",
      "q_en": "What earlier names of Pataliputra appear in ancient texts and Mudrarakshasa?",
      "answer_hi": "**पुष्पपुरम्** या **कुसुमपुरम्**।",
      "answer_en": "**Pushpapuram** or **Kusumapuram**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "इतिहास अवधि",
      "fact_hi": "पाटलिपुत्र का इतिहास लगभग 2,500 वर्ष प्राचीन है।",
      "fact_en": "About 2,500 years of continuous history."
    },
    {
      "tag": "काव्य सन्दर्भ",
      "fact_hi": "दामोदरगुप्त → कुट्टनीमतम् (सरस्वतीकुलगृहम्) | राजशेखर → काव्यमीमांसा।",
      "fact_en": "Damodargupta (Kuttanimatam) | Rajashekhara (Kavyamimamsa)."
    },
    {
      "tag": "बुद्ध की चेतावनी",
      "fact_hi": "पाटलिग्राम महानगर बनेगा, पर कलह, अग्निदाह व जलपूर (बाढ़) से सदा भय रहेगा।",
      "fact_en": "Great city threatened by feud, fire, and flood."
    },
    {
      "tag": "कौमुदीमहोत्सव",
      "fact_hi": "गुप्तवंश शासनकाल में शरत्काल (शरद् ऋतु) में मनाया जाता था।",
      "fact_en": "Celebrated in autumn during Gupta rule."
    },
    {
      "tag": "सिख व देवी स्थल",
      "fact_hi": "गुरु गोविन्द सिंह जी (10वें गुरु) का जन्मस्थल + नगरपालन देवी पटनदेवी।",
      "fact_en": "Birthplace of 10th Guru Gobind Singh Ji & Patan Devi."
    },
    {
      "tag": "प्राचीन नाम",
      "fact_hi": "पाटलिग्राम, पुष्पपुरम्, कुसुमपुरम्; \"पतन\" शब्द से आधुनिक \"पटना\"।",
      "fact_en": "Pushpapura, Kusumapura; \"Patna\" from \"Pattanam\"."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "कौमुदीमहोत्सव को \"मौर्यकाल\" या \"वसंत ऋतु\" से जोड़ देना।",
      "mistake_en": "Assigning Kaumudi Mahotsava to Mauryan rule or spring.",
      "fix_hi": "सटीक याद रखें: **गुप्तवंश शासनकाल** + **शरत्काल (शरद् ऋतु)** — बिल्कुल आधुनिक दुर्गापूजा जैसा!",
      "fix_en": "Correct pair: **Gupta period** + **Sharad Ritu (autumn)**."
    },
    {
      "mistake_hi": "दामोदरगुप्त और राजशेखर के ग्रन्थों को आपस में बदल देना।",
      "mistake_en": "Swapping Kuttanimatam and Kavyamimamsa.",
      "fix_hi": "दामोदरगुप्त = **कुट्टनीमतम्** (\"अस्ति महीतलतिलकं...\"); राजशेखर = **काव्यमीमांसा** (\"अत्रोपवर्ष...\")!",
      "fix_en": "Damodargupta -> Kuttanimatam; Rajashekhara -> Kavyamimamsa."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भगवान बुद्ध की पाटलिग्राम के संबंध में भविष्यवाणी",
      "topic_en": "Buddha’s Prophecy About Pataligrama",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "दामोदरगुप्त, राजशेखर व पाटलिपुत्र के प्रमुख दर्शनीय स्थल",
      "topic_en": "Classical Citations & Modern Landmarks",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch2',
  2,
  'छात्र पाटलिपुत्र के प्राचीन नाम, दामोदरगुप्त व राजशेखर के श्लोक, मौर्य-गुप्त वैभव तथा आधुनिक स्थलों का हिंदी व सरल संस्कृत में वर्णन कर सकेंगे।',
  'Students will trace Patna’s 2,500-year evolution, cite classical Sanskrit verses, and frame 7 Sanskrit sentences for board essays.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बिहार गौरव परिचय, बुद्ध-भविष्यवाणी और दोनों संस्कृत श्लोक",
    "phase_en": "Patna Pride Intro, Buddha’s Prophecy & 2 Sanskrit Verses",
    "teacher_action_hi": "छात्रों से पूछकर बोर्ड पर पटना के प्रसिद्ध स्थान लिखें (गोलघर, गांधी सेतु, गुरुद्वारा)। फिर पाठ के माध्यम से इन्हें 2,500 वर्ष पुराने पाटलिग्राम से जोड़ें। दामोदरगुप्त व राजशेखर के श्लोकों का सस्वर वाचन कराकर \"महीतलतिलकम्\", \"सरस्वतीकुलगृहम्\" व पाणिनि-पतञ्जलि के नाम समझाएँ।",
    "teacher_action_en": "Start with familiar Patna landmarks students know, then link them to 2,500 years of history. Chime Damodargupta & Rajashekhara verses and highlight key scholars.",
    "student_check_hi": "पूछें: \"पाटलिपुत्र का नाम पुष्पपुर क्यों पड़ा?\" और \"बुद्ध ने कौन-से 3 भय बताए थे?\"",
    "student_check_en": "Check: Why Pushpapura? Name the 3 threats Buddha warned of."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "कौमुदीमहोत्सव तुलना, संधि-विच्छेद और \"पाटलिपुत्रम्\" 7-वाक्य लेखन",
    "phase_en": "Kaumudi Festival, Sandhi Breakdown & 7-Sentence Essay Lab",
    "teacher_action_hi": "गुप्तकाल के कौमुदीमहोत्सव की तुलना आधुनिक दुर्गापूजा से करें। बोर्ड पर अत्रोपवर्षवर्षौ = अत्र + उपवर्षवर्षौ (गुण संधि) हल कराएँ और अंत में छात्रों से \"पाटलिपुत्रम्\" पर 7 छोटे संस्कृत वाक्य कॉपी में लिखवाएँ।",
    "teacher_action_en": "Compare Kaumudi festival with Durga Puja, solve chapter Sandhi splits, and guide students to draft 7 simple Sanskrit sentences on Pataliputram.",
    "student_check_hi": "दो छात्रों से अपने लिखे 2-2 शुद्ध संस्कृत वाक्य बोर्ड पर पढ़वाएँ।",
    "student_check_en": "Have students read aloud 2 Sanskrit sentences each from their notebooks."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड पाटलिपुत्रवैभवम् सारांश",
    "heading_en": "Blackboard Chapter 2 Summary",
    "points_hi": [
      "इतिहास: 2,500 वर्ष | प्राचीन नाम: पाटलिग्राम, पुष्पपुर, कुसुमपुर | आधुनिक नाम स्रोत: पतन (पत्तनम्)",
      "दामोदरगुप्त → कुट्टनीमतम् | राजशेखर → काव्यमीमांसा | विदेशी: मेगस्थनीज, फाह्यान, ह्वेनसांग",
      "बुद्ध के 3 भय: कलह, अग्निदाह, जलपूर | कौमुदीमहोत्सव = गुप्तकाल (शरत्काल)",
      "प्रमुख स्थल: पटनदेवी, गुरु गोविन्द सिंह गुरुद्वारा, गोलघर, तारामण्डल, महात्मा गान्धी सेतु"
    ],
    "points_en": [
      "2,500 yrs | Pushpapura/Kusumapura | Modern Patna from Pattanam",
      "Damodargupta -> Kuttanimatam | Rajashekhara -> Kavyamimamsa",
      "Buddha: feud, fire, flood | Kaumudi: Gupta dynasty, autumn"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "पाटलिपुत्र समय-यात्रा संवाद (मौखिक जोड़ी खेल)",
    "title_en": "Pataliputra Time-Travel Pair Activity",
    "materials_hi": "चार कालखण्ड की चिट: बुद्धकाल, मौर्यकाल, गुप्तकाल, आधुनिक पटना",
    "materials_en": "4 era slips: Buddha, Maurya, Gupta, Modern Patna",
    "steps_hi": "प्रत्येक जोड़ी एक कालखण्ड की चिट उठाए और बताए कि उस समय पाटलिपुत्र में कौन आया या क्या प्रसिद्ध था।",
    "steps_en": "Student pairs pick one era slip and present 2 key historical facts from that age."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पाटलिपुत्र के 4 प्राचीन नाम और 5 आधुनिक दर्शनीय स्थलों की सूची संस्कृत में लिखें।",
    "task_en": "List 4 ancient names and 5 modern landmarks of Patna in Sanskrit."
  },
  {
    "level": "BOARD",
    "task_hi": "भगवान बुद्ध की भविष्यवाणी और राजशेखर के श्लोक में आए पाँच विद्वानों के नाम लिखें।",
    "task_en": "Write Buddha’s prophecy and the scholars named by Rajashekhara."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पाठ के आधार पर \"पाटलिपुत्रम्\" विषय पर 7 सरल संस्कृत वाक्यों का अनुच्छेद लिखें।",
    "task_en": "Write a 7-sentence Sanskrit paragraph on \"Pataliputram\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र कौमुदीमहोत्सव को मौर्यकाल या भगवान बुद्ध के काल का मान लेते हैं।",
    "misconception_en": "Students assign Kaumudi Mahotsava to Mauryan times.",
    "correction_hi": "पाठ की पंक्ति दिखाएँ: \"गुप्तवंशशासनकाले अस्मिन् नगरे कौमुदीमहोत्सवः अतीव प्रचलितः\"।",
    "correction_en": "Point to the exact Sanskrit line specifying Gupta dynasty and Sharad Ritu."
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
    '10000008-0002-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'प्रमुख ग्रन्थ व कवि', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'कुट्टनीमतम् और काव्यमीमांसा के रचयिता कौन हैं?',
    'Who are the authors of Kuttanimatam and Kavyamimamsa?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाटलिपुत्र के प्रसंग में वर्णित दो ग्रन्थ: \"कुट्टनीमतम्\" और \"काव्यमीमांसा\" — रचयिता बताइए।",
  "front_en": "Name the authors of Kuttanimatam and Kavyamimamsa.",
  "back_hi": "कुट्टनीमतम् = कवि दामोदरगुप्त (\"सरस्वतीकुलगृहम्...\") · काव्यमीमांसा = राजशेखर (पाणिनि-पतञ्जलि उल्लेख)।",
  "back_en": "Kuttanimatam = Damodargupta · Kavyamimamsa = Rajashekhara.",
  "pronunciation_hi": "कु-ट्ट-नी-म-तम् (दा-मो-द-र-गु-प्त) · का-व्य-मी-मां-सा (रा-ज-शे-ख-र)",
  "mnemonic_hi": "ट्रिक: दामोदर → कुट्टनीमतम्; राजशेखर → काव्यमीमांसा (रा-का)!",
  "mnemonic_en": "Hook: Damo-Kuttani; Raja-Kavyamimamsa!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'प्राचीन नाम व व्युत्पत्ति', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    '"पटना" शब्द किस शब्द से बना है और नगर की पालिका देवी कौन हैं?',
    'From which word is "Patna" derived, and who is the city’s guardian deity?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आधुनिक \"पटना\" नाम किस शब्द से निकला है? नगर की रक्षा करने वाली देवी कौन हैं?",
  "front_en": "Give the etymology of \"Patna\" and name the city deity.",
  "back_hi": "मध्यकाल में \"पतन\" (पत्तनम् = बंदरगाह/नगर) शब्द से \"पटना\" नाम प्रसिद्ध हुआ; नगर की पालिका देवी \"पटनदेवी\" हैं।",
  "back_en": "Derived from \"Pattanam\" (port city); the city’s guardian deity is Patan Devi.",
  "pronunciation_hi": "प-त्त-नम् → प-ट-ना · प-ट-न-दे-वी",
  "mnemonic_hi": "पत्तन (बंदरगाह) → पतन → पटना → पटनदेवी!",
  "mnemonic_en": "Pattanam -> Patna -> Patan Devi!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'ऐतिहासिक मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से सुमेलित करें:',
    'Match Column A with the correct historical detail in Column B:',
    NULL, NULL,
    'राजा, यात्री, उत्सव और कवि के नाम सही जोड़ें।', 'Pair ruler, ambassador, festival, and scholar correctly.',
    'मेगस्थनीज = चन्द्रगुप्त मौर्य का समय, कौमुदीमहोत्सव = गुप्तकाल, दामोदरगुप्त = कुट्टनीमतम्, गोविन्द सिंह जी = दसवें सिख गुरु।', 'All 4 historical associations match the textbook directly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match the historical facts of Pataliputra",
  "pairs": [
    {
      "id": "s2-m1",
      "left_hi": "मेगस्थनीज",
      "left_en": "Megasthenes",
      "right_hi": "चन्द्रगुप्त मौर्य के समय यूनानी राजदूत",
      "right_en": "Greek ambassador under Chandragupta Maurya"
    },
    {
      "id": "s2-m2",
      "left_hi": "कौमुदीमहोत्सवः",
      "left_en": "Kaumudi Mahotsava",
      "right_hi": "गुप्तवंश शासनकाल का शरद् उत्सव",
      "right_en": "Autumn festival of the Gupta era"
    },
    {
      "id": "s2-m3",
      "left_hi": "दामोदरगुप्तः",
      "left_en": "Damodargupta",
      "right_hi": "कुट्टनीमतम् काव्य के रचयिता",
      "right_en": "Author of Kuttanimatam"
    },
    {
      "id": "s2-m4",
      "left_hi": "गुरु गोविन्द सिंहः",
      "left_en": "Guru Gobind Singh Ji",
      "right_hi": "सिख सम्प्रदाय के दसवें गुरु (जन्मस्थान पटना)",
      "right_en": "10th Sikh Guru born in Patna"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'संस्कृत अनुवाद-वाक्य 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'संस्कृत वाक्य बनाएँ: "पाटलिपुत्र बिहार की राजधानी है।"',
    'Build the Sanskrit sentence: "Pataliputra is the capital of Bihar."',
    NULL, NULL,
    '"बिहारराज्यस्य" (षष्ठी विभक्ति — का/की) के बाद "राजधानी" और अंत में "वर्तते/अस्ति" लगाएँ।', 'Place "बिहारराज्यस्य" before "राजधानी" and end with "वर्तते".',
    'शुद्ध वाक्य: "पाटलिपुत्रं बिहारराज्यस्य राजधानी वर्तते"।', 'Correct Sanskrit sentence: "पाटलिपुत्रं बिहारराज्यस्य राजधानी वर्तते".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पाटलिपुत्र बिहार राज्य की राजधानी है।",
  "prompt_en": "Build the opening Sanskrit fact from Chapter 2",
  "grammar_formula": "कर्ता (पाटलिपुत्रम्) + षष्ठी (बिहारराज्यस्य) + पूरक (राजधानी) + क्रिया (वर्तते)",
  "tokens": [
    "पाटलिपुत्रं",
    "बिहारराज्यस्य",
    "राजधानी",
    "वर्तते"
  ],
  "distractors": [
    "बिहारराज्ये",
    "वर्तन्ते"
  ],
  "correct_sentence": "पाटलिपुत्रं बिहारराज्यस्य राजधानी वर्तते",
  "pronunciation_hi": "पा-ट-लि-पु-त्रं बि-हा-र-रा-ज्य-स्य रा-ज-धा-नी व-र्त-ते"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'संस्कृत श्लोकांश 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "यह नगर गंगा नदी के तट पर बसा है।"',
    'Arrange the Sanskrit sentence: "This city is situated on the bank of the Ganga."',
    NULL, NULL,
    'कर्ता "इदं नगरं" से आरम्भ करें और अधिकरण "गङ्गायाः तटे" रखें।', 'Start with "इदं नगरं", then "गङ्गायाः तटे स्थितम् अस्ति".',
    'सही क्रम: "इदं नगरं गङ्गायाः तटे स्थितम् अस्ति"।', 'Correct sequence: "इदं नगरं गङ्गायाः तटे स्थितम् अस्ति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "यह नगर गंगा नदी के तट पर स्थित है।",
  "prompt_en": "Build the Ganga-bank Sanskrit sentence for Bihar Board essays",
  "grammar_formula": "कर्ता (इदं नगरम्) + षष्ठी (गङ्गायाः) + सप्तमी (तटे) + कृदन्त + अस्ति",
  "tokens": [
    "इदं",
    "नगरं",
    "गङ्गायाः",
    "तटे",
    "स्थितम्",
    "अस्ति"
  ],
  "distractors": [
    "गङ्गाम्",
    "सन्ति"
  ],
  "correct_sentence": "इदं नगरं गङ्गायाः तटे स्थितम् अस्ति",
  "pronunciation_hi": "इ-दं न-ग-रं ग-ङ्गा-याः त-टे स्थि-तम् अ-स्ति"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'ऐतिहासिक प्रसंग चयन', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'नीचे दिए गए कथनों में से राजशेखर के "काव्यमीमांसा" का सही सारांश पहचानें:',
    'Identify the accurate historical statement from Rajashekhara’s Kavyamimamsa:',
    NULL, NULL,
    'पाणिनि, पिङ्गल, व्याडि, वररुचि और पतञ्जलि से जुड़ा प्रसंग चुनें।', 'Look for the scholars who gained fame after examination in Pataliputra.',
    'राजशेखर की काव्यमीमांसा बताती है कि पाणिनि, पिङ्गल, व्याडि, वररुचि व पतञ्जलि ने पाटलिपुत्र में परीक्षित होकर ख्याति पाई।', 'Kavyamimamsa credits Pataliputra as the scholarly proving ground of Panini through Patanjali.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "साहित्यिक साक्ष्य जाँच: राजशेखर कृत \"काव्यमीमांसा\"",
  "scene_title_en": "Literary Verification: Rajashekhara’s Kavyamimamsa",
  "prompt_hi": "बोर्ड परीक्षा में \"पाटलिपुत्र की विद्वत्ता\" सिद्ध करने हेतु कौन-सा तथ्य लिखना सर्वोत्तम है?",
  "prompt_en": "Choose the exact fact recorded by Rajashekhara about Pataliputra:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "काव्यमीमांसा में वर्णित है कि पाटलिपुत्र समुद्रतट पर स्थित था और यहाँ केवल व्यापार होता था।",
      "label_en": "Pataliputra sat by the ocean solely as a trading port."
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "यहाँ उपवर्ष, वर्ष, पाणिनि, पिङ्गल, व्याडि, वररुचि व पतञ्जलि ने परीक्षित होकर विश्वभर में यश प्राप्त किया।",
      "label_en": "Upavarsha, Varsha, Panini, Pingala, Vyadi, Vararuchi, and Patanjali won fame after scholarly examination here."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "यहाँ केवल गुप्त काल में बाहरी आक्रमणकारियों के भय से कोई विद्यालय नहीं खुल सका।",
      "label_en": "No schools existed during the Gupta period."
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "दामोदरगुप्त ने इसे इन्द्रलोक से हीन तथा अज्ञानियों का नगर कहा था।",
      "label_en": "Damodargupta called it inferior to heaven."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'कवि व ग्रन्थ MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"कुट्टनीमतम्" काव्य के कवि कौन हैं?',
    'Who is the poet of the Sanskrit work "Kuttanimatam"?',
    $json$[{"key":"A","text_hi":"दामोदरगुप्त","text_en":"Damodargupta"},{"key":"B","text_hi":"राजशेखर","text_en":"Rajashekhara"},{"key":"C","text_hi":"विशाखदत्त","text_en":"Vishakhadatta"},{"key":"D","text_hi":"कालिदास","text_en":"Kalidasa"}]$json$::jsonb, 'A',
    'जिन्होंने पाटलिपुत्र को "सरस्वतीकुलगृहम्" कहा।', 'The poet who called Pataliputra "Sarasvatikulagriham".',
    'कवि दामोदरगुप्त ने अपने काव्य "कुट्टनीमतम्" में पाटलिपुत्र को धरती का तिलक और सरस्वतीकुलगृह कहा है।', 'Damodargupta authored Kuttanimatam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'बुद्ध काल MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'भगवान बुद्ध के समय पाटलिपुत्र किस नाम से प्रसिद्ध ग्राम था?',
    'Under what village name was Patna known during Lord Buddha’s lifetime?',
    $json$[{"key":"A","text_hi":"कुसुमग्राम","text_en":"Kusumagrama"},{"key":"B","text_hi":"पाटलिग्राम","text_en":"Pataligrama"},{"key":"C","text_hi":"पुष्पग्राम","text_en":"Pushpagrama"},{"key":"D","text_hi":"मगधग्राम","text_en":"Magadhagrama"}]$json$::jsonb, 'B',
    '"गङ्गायास्तीरे बुद्धकाले पाटलिग्रामः स्थित आसीत्"।', 'Remember the exact word ending in "-grama" with "Patali-".',
    'प्राचीन संस्कृत ग्रन्थों के अनुसार बुद्धकाल में गंगा के किनारे "पाटलिग्राम" स्थित था।', 'In Buddha’s time, it was the village Pataligrama on the Ganga.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'गुप्तकाल उत्सव MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'पाटलिपुत्र में "कौमुदीमहोत्सव" किस ऋतु में मनाया जाता था?',
    'In which season was "Kaumudi Mahotsava" celebrated in Pataliputra?',
    $json$[{"key":"A","text_hi":"वसन्त ऋतु में","text_en":"In Vasant (Spring)"},{"key":"B","text_hi":"ग्रीष्म ऋतु में","text_en":"In Grishma (Summer)"},{"key":"C","text_hi":"शरद् ऋतु में","text_en":"In Sharad (Autumn)"},{"key":"D","text_hi":"वर्षा ऋतु में","text_en":"In Varsha (Monsoon)"}]$json$::jsonb, 'C',
    'जब आज बिहार में दुर्गापूजा मनाई जाती है।', 'Same season as Durga Puja!',
    'गुप्तवंश के शासनकाल में **शरत्काल (शरद् ऋतु)** में कौमुदीमहोत्सव बड़े उत्साह से मनाया जाता था।', 'Kaumudi Mahotsava took place during Sharad Ritu (autumn).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'मौर्य रक्षा-व्यवस्था MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'किसके समय पाटलिपुत्र की शोभा और रक्षा-व्यवस्था अति उत्कृष्ट थी?',
    'During whose reign were Pataliputra’s beauty and defense system exceptionally grand?',
    $json$[{"key":"A","text_hi":"अशोक के समय","text_en":"During Ashoka’s reign"},{"key":"B","text_hi":"समुद्रगुप्त के समय","text_en":"During Samudragupta’s reign"},{"key":"C","text_hi":"हर्षवर्धन के समय","text_en":"During Harshavardhana’s reign"},{"key":"D","text_hi":"चन्द्रगुप्त मौर्य के समय","text_en":"During Chandragupta Maurya’s reign"}]$json$::jsonb, 'D',
    'यूनानी राजदूत मेगस्थनीज ने इनके दरबार का वर्णन किया।', 'Greek ambassador Megasthenes wrote about this ruler’s capital.',
    'यूनानी राजदूत मेगस्थनीज के अनुसार **चन्द्रगुप्त मौर्य** के समय पाटलिपुत्र की शोभा और रक्षाव्यवस्था अति उत्कृष्ट थी।', 'Megasthenes documented its beauty and defense under Chandragupta Maurya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'सिख व स्थानीय धरोहर MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'सिख सम्प्रदाय के दसवें गुरु का जन्म किस नगर में हुआ था?',
    'In which city was the 10th Guru of the Sikh community born?',
    $json$[{"key":"A","text_hi":"अमृतसर","text_en":"Amritsar"},{"key":"B","text_hi":"पटना (पाटलिपुत्र)","text_en":"Patna (Pataliputra)"},{"key":"C","text_hi":"आनन्दपुर","text_en":"Anandpur"},{"key":"D","text_hi":"वाराणसी","text_en":"Varanasi"}]$json$::jsonb, 'B',
    'जहाँ प्रसिद्ध तख्त श्री हरिमन्दिर साहिब गुरुद्वारा है।', 'Site of the famous Patna Sahib Gurudwara.',
    'सिख सम्प्रदाय के दसवें गुरु श्री गुरु गोविन्द सिंह जी का जन्मस्थान पटना (पाटलिपुत्र) नगर में है।', 'Guru Gobind Singh Ji was born in Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'संधि व शब्द-विचार MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"पुरन्दर" शब्द का अर्थ मङ्गलम्/पाटलिपुत्रवैभवम् प्रसंग में क्या है?',
    'In Damodargupta’s verse "Paribhuta-purandara-sthanam", what does "Purandara" mean?',
    $json$[{"key":"A","text_hi":"इन्द्र","text_en":"Indra (King of gods)"},{"key":"B","text_hi":"वरुण","text_en":"Varuna"},{"key":"C","text_hi":"कुबेर","text_en":"Kubera"},{"key":"D","text_hi":"शिव","text_en":"Shiva"}]$json$::jsonb, 'A',
    'जिनका स्थान (अमरावती/स्वर्ग) पाटलिपुत्र के वैभव के आगे फीका पड़ गया।', 'Ruler of heaven whose abode is surpassed by Pataliputra.',
    '"पुरन्दर" देवराज इन्द्र का पर्यायवाची है; पाटलिपुत्र इन्द्र के स्थान (स्वर्ग) को भी मात देने वाला कहा गया है।', 'Purandara is an epithet for Lord Indra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'Exam Pool: काव्यादर्श/काव्यमीमांसा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    '"काव्यमीमांसा" नामक ग्रन्थ किसने लिखा है?',
    'Who composed the treatise "Kavyamimamsa"?',
    $json$[{"key":"A","text_hi":"दामोदरगुप्त","text_en":"Damodargupta"},{"key":"B","text_hi":"पाणिनि","text_en":"Panini"},{"key":"C","text_hi":"राजशेखर","text_en":"Rajashekhara"},{"key":"D","text_hi":"पतञ्जलि","text_en":"Patanjali"}]$json$::jsonb, 'C',
    'जिन्होंने उपवर्ष, पाणिनि, पिङ्गल, व्याडि, वररुचि और पतञ्जलि का श्लोक लिखा।', 'He listed the famous grammarians examined in Pataliputra.',
    'राजशेखर ने "काव्यमीमांसा" में पाटलिपुत्र की प्राचीन विद्वत्-परम्परा का वर्णन किया है।', 'Rajashekhara authored Kavyamimamsa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'Exam Pool: पटना नाम व्युत्पत्ति', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"पटना" नगर की पालिका देवी कौन हैं?',
    'Who is revered as the guardian goddess of Patna city?',
    $json$[{"key":"A","text_hi":"शीतला देवी","text_en":"Sheetala Devi"},{"key":"B","text_hi":"काली देवी","text_en":"Kali Devi"},{"key":"C","text_hi":"विन्ध्यवासिनी देवी","text_en":"Vindhyavasini Devi"},{"key":"D","text_hi":"पटनदेवी","text_en":"Patan Devi"}]$json$::jsonb, 'D',
    'नगर के ही नाम से जुड़ा पावन मन्दिर — "अद्यापि पटनदेवीति पूज्यते"।', 'The textbook specifically states she is still worshipped under the city’s name.',
    'पाटलिपुत्रवैभवम् पाठ के अनुसार नगर की पालिका देवी **पटनदेवी** आज भी पूजी जाती हैं।', 'Patan Devi is worshipped as the guardian deity of Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'भगवान बुद्ध ने पाटलिग्राम के संबंध में क्या भविष्यवाणी की थी?',
    'What prophecy did Lord Buddha make regarding Pataligrama?',
    NULL, NULL,
    'महानगर बनने के साथ-साथ आने वाले तीन संकटों का नाम लिखें।', 'Mention its rise into a great city and the 3 perennial dangers.',
    NULL, NULL,
    'भगवान बुद्ध प्राचीन काल में अनेक बार पाटलिग्राम आए थे। उन्होंने इस गाँव को देखकर भविष्यवाणी की थी कि **यह गाँव भविष्य में एक महान् नगर बनेगा, किन्तु यह नगर सदैव आपसी कलह, अग्निदाह (आगजनी) और जलपूर (बाढ़) के भय से आक्रान्त रहेगा।**', 'Visiting Pataligrama many times, Lord Buddha prophesied that **this village would grow into a great metropolis, yet would constantly remain threatened by internal strife (kalaha), fire (agnidaha), and flood (jalapura).**',
    $json$[{"cue_hi":"महानगर बनेगा (महानगरं भविष्यति)","cue_en":"Will become a metropolis"},{"cue_hi":"तीन भय: कलह, अग्निदाह, जलपूर","cue_en":"3 threats: feud, fire, flood"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पाटलिग्राम के भविष्य में महानगर बनने की बात लिखने पर","criterion_en":"States Pataligrama becoming a great city"},{"step_no":2,"marks":1,"criterion_hi":"तीनों संकट (कलह, अग्निदाह, जलपूर/बाढ़) लिखने पर","criterion_en":"Names kalaha, agnidaha, and jalapura"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0002-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch2', 'दीर्घ / सप्रसंग वर्णन (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'पाटलिपुत्रवैभवम् पाठ के आधार पर पटना के प्राचीन शिक्षा, उत्सव व आधुनिक गौरव का वर्णन करें।',
    'Describe the scholarly heritage, festivals, and modern landmarks of Patna based on Pataliputra Vaibhavam.',
    NULL, NULL,
    'नामकरण, राजशेखर-दामोदरगुप्त, मौर्य-गुप्त उत्सव, पटनदेवी-गुरुद्वारा और आधुनिक स्थल लिखें।', 'Cover etymology, classical poets, Maurya/Gupta glory, sacred sites, and modern landmarks.',
    NULL, NULL,
    '**"पाटलिपुत्रवैभवम्"** पाठ बिहार की राजधानी पटना के ढाई हजार वर्षों के वैभव को दर्शाता है:

1. **प्राचीन नाम व बुद्ध की भविष्यवाणी:** बुद्धकाल में इसका नाम *पाटलिग्राम* था; पुष्पों की अधिकता से *पुष्पपुर/कुसुमपुर* और मध्यकाल में *पतन* शब्द से *पटना* कहलाया।
2. **विद्वत्ता व काव्य-प्रशंसा:** दामोदरगुप्त (*कुट्टनीमतम्*) ने इसे *सरस्वतीकुलगृहम्* कहा। राजशेखर (*काव्यमीमांसा*) के अनुसार पाणिनि, पिङ्गल, व्याडि, वररुचि और पतञ्जलि ने यहीं ख्याति पाई।
3. **मौर्य एवं गुप्त वैभव:** मेगस्थनीज ने चन्द्रगुप्त मौर्य की रक्षा-व्यवस्था की प्रशंसा की। गुप्तकाल में शरत्काल में *कौमुदीमहोत्सव* मनाया जाता था।
4. **धार्मिक एवं आधुनिक पटना:** यहाँ नगर देवी **पटनदेवी** तथा सिखों के दसवें गुरु **गुरु गोविन्द सिंह जी** की जन्मस्थली गुरुद्वारा है। आधुनिक आकर्षणों में **संग्रहालय, उच्च न्यायालय, गोलघर, तारामण्डल, जैविक उद्यान व महात्मा गान्धी सेतु** प्रमुख हैं।', '**"Pataliputra Vaibhavam"** showcases 2,500 years of Patna’s heritage:

1. **Origins:** Once *Pataligrama* (where Buddha foresaw a great city amid feud, fire, flood), later *Pushpapura/Kusumapura*, and *Patna* from *Pattanam*.
2. **Scholarship:** Damodargupta called it the abode of Saraswati; Rajashekhara notes Panini, Pingala, Vyadi, Vararuchi, and Patanjali gained renown here.
3. **Dynasties:** Megasthenes praised Mauryan defense; Ashoka expanded prosperity; Gupta rulers celebrated *Kaumudi Mahotsava* each autumn.
4. **Sacred & Modern:** Revered for Patan Devi, Guru Gobind Singh Ji’s birthplace Gurudwara, Museum, High Court, Golghar, Planetarium, Zoo, and Mahatma Gandhi Setu.',
    $json$[{"cue_hi":"पाटलिग्राम → पुष्पपुर → पटना","cue_en":"Etymology & Buddha prophecy"},{"cue_hi":"दामोदरगुप्त (कुट्टनीमतम्) + राजशेखर (काव्यमीमांसा)","cue_en":"Literary citations & scholars"},{"cue_hi":"मेगस्थनीज, अशोक, गुप्त कौमुदीमहोत्सव","cue_en":"Maurya & Gupta splendour"},{"cue_hi":"पटनदेवी, गुरुद्वारा, गोलघर, गान्धीसेतु","cue_en":"Religious & modern Patna"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्राचीन नाम व बुद्ध की भविष्यवाणी","criterion_en":"Origins and Buddha prophecy"},{"step_no":2,"marks":1.5,"criterion_hi":"दामोदरगुप्त, राजशेखर व प्रमुख संस्कृत विद्वान्","criterion_en":"Literary sources and scholars"},{"step_no":3,"marks":1.5,"criterion_hi":"मौर्यकाल, अशोक व गुप्तकालीन कौमुदीमहोत्सव","criterion_en":"Mauryan & Gupta period highlights"},{"step_no":4,"marks":1,"criterion_hi":"पटनदेवी, गुरु गोविन्द सिंह गुरुद्वारा व आधुनिक स्थल","criterion_en":"Religious & modern landmarks"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-SAN-CH3 — Alasakatha (The Tale of the Four Lazy Men — Vidyapati)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: अलसकथा (विद्यापति)",
  "title_en": "30-Second Mindmap: Alasakatha (Vidyapati)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san3-root",
    "label_hi": "अलसकथा (कथा)",
    "label_en": "Alasakatha — Tale of Sloth",
    "subtitle_hi": "पीयूषम्-2, पाठ 3 · लेखक: विद्यापति (ग्रन्थ: पुरुषपरीक्षा)",
    "subtitle_en": "Piyusham-2, Ch 3 · Author: Vidyapati (Purushapariksha)"
  },
  "branches": [
    {
      "id": "san3-b1",
      "label_hi": "1. लेखक, ग्रन्थ एवं मुख्य पात्र",
      "label_en": "1. Author, Source & Key Lead",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san3-b1a",
          "label_hi": "रचयिता: मैथिल कवि विद्यापति | मूल ग्रन्थ: पुरुषपरीक्षा",
          "label_en": "Maithil poet Vidyapati | Source book: Purushapariksha"
        },
        {
          "id": "san3-b1b",
          "label_hi": "मुख्य पात्र: मिथिला के दानशील एवं कारुणिक मंत्री \"वीरेश्वर\"",
          "label_en": "Mithila’s compassionate and charitable minister Vireshvara"
        }
      ]
    },
    {
      "id": "san3-b2",
      "label_hi": "2. समस्या: धूर्तों का प्रवेश",
      "label_en": "2. The Crisis: Fake Impostors",
      "color": "#D97706",
      "children": [
        {
          "id": "san3-b2a",
          "label_hi": "\"सजातीनां सुखं दृष्ट्वा के न धावन्ति जन्तवः\" — मुफ़्त भोजन देख धूर्त आलसी बन गए",
          "label_en": "Seeing free meals, impostors faked laziness to exploit the shelter"
        },
        {
          "id": "san3-b2b",
          "label_hi": "असली आलसी बनाम कृत्रिम (धूर्त) आलसी पहचानने हेतु अलसशाला में आग लगाई गई",
          "label_en": "Officers set the sleeping shelter on fire to expose the fakers"
        }
      ]
    },
    {
      "id": "san3-b3",
      "label_hi": "3. चारों वास्तविक आलसियों के संवाद",
      "label_en": "3. Dialogues of the 4 True Lazy Men",
      "color": "#059669",
      "children": [
        {
          "id": "san3-b3a",
          "label_hi": "1ला: \"अहो कथमयं कोलाहलः\" | 2रा: \"तर्क्यते यदस्मिन् गृहेऽग्निर्लग्नोऽस्ति\"",
          "label_en": "1st: \"What noise!\" | 2nd: \"Seems fire caught this house\""
        },
        {
          "id": "san3-b3b",
          "label_hi": "3रा: \"कोऽपि धार्मिको नास्ति य आर्द्रवासोभिः प्रावृणोति\" | 4था: \"अये वाचाल! कति वचनानि...\"",
          "label_en": "3rd: \"No pious man to cover us?\" | 4th: \"Blabbermouth! Why don’t you stay quiet?\""
        }
      ]
    },
    {
      "id": "san3-b4",
      "label_hi": "4. मुख्य नीति-श्लोक एवं परिणाम",
      "label_en": "4. Moral Verse & Rescue",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san3-b4a",
          "label_hi": "रक्षा सूत्र: स्त्रियों की गति पति, बालकों की गति जननी, आलसियों की गति कारुणिक (दयालु)",
          "label_en": "Husband protects wife, mother protects child, compassionate alone protects the lazy"
        },
        {
          "id": "san3-b4b",
          "label_hi": "चारों के केश पकड़कर (चत्वारः पुरुषाः केशेषु गृहीत्वा) बाहर निकाला गया",
          "label_en": "Guards dragged all 4 out by their hair to save their lives"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san3-sec1",
    "order": 1,
    "heading_hi": "1. मिथिला के विद्यापति, मंत्री वीरेश्वर और \"कृत्रिम आलसी\" की समस्या",
    "heading_en": "1. Vidyapati of Mithila, Minister Vireshvara & The Fake-Lazy Problem",
    "analogy_hi": "आज भी यदि किसी स्थान पर मुफ़्त भोजन और वस्त्र मिलने लगें, तो ज़रूरतमंदों के साथ-साथ बहुत से कामचोर और **बनावटी लोग (धूर्त)** भी लाइन में लग जाते हैं! बिहार के महान कवि **विद्यापति** ने अपनी पुस्तक **पुरुषपरीक्षा** में मिथिला के मंत्री **वीरेश्वर** की इसी समस्या पर एक बेहद मज़ेदार कहानी लिखी — जिसे पढ़कर हँसी भी आती है और आलस्य के बुरे नतीजे भी समझ में आते हैं।",
    "analogy_en": "Whenever free food is distributed, able-bodied freeloaders often crowd out the truly helpless! Bihar’s beloved poet **Vidyapati** turned this timeless human weakness into a hilarious yet sharp moral story in **Purushapariksha**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अलसकथा की संपूर्ण कथा-शृङ्खला",
      "title_en": "Complete Story Flowchart of Alasakatha",
      "direction": "TB",
      "steps": [
        {
          "id": "al-1",
          "label_hi": "1. मंत्री वीरेश्वर का दान",
          "label_en": "1. Vireshvara’s Charity",
          "detail_hi": "मिथिला के मंत्री वीरेश्वर प्रतिदिन निर्धनों व आलसियों को इच्छाभर अन्न-वस्त्र देते थे।",
          "detail_en": "Minister in Mithila daily gave unlimited food and clothes to the helpless.",
          "accent": "indigo"
        },
        {
          "id": "al-2",
          "label_hi": "2. धूर्तों (कृत्रिम आलसियों) का प्रवेश",
          "label_en": "2. Entry of Cunning Impostors",
          "detail_hi": "बिना मेहनत भोजन देख बड़ी तोंद वाले अनेक धूर्त आलसी बनकर भोजन करने लगे।",
          "detail_en": "Seeing free meals, lazy-acting frauds entered and caused huge expense.",
          "accent": "amber"
        },
        {
          "id": "al-3",
          "label_hi": "3. अलसशाला में अग्नि-परीक्षा",
          "label_en": "3. Fire Test at the Shelter",
          "detail_hi": "योग्य नियोगी पुरुषों ने सोए हुए आलसियों के घर में आग लगा दी; सभी धूर्त भाग गए।",
          "detail_en": "Officials lit the house at night; every faker immediately fled.",
          "accent": "slate"
        },
        {
          "id": "al-4",
          "label_hi": "4. केवल 4 वास्तविक आलसी बचे",
          "label_en": "4. Only 4 Genuine Lazy Men Remained",
          "detail_hi": "चारों ने आग में भी उठने की बजाय केवल बातें कीं; अंततः केश पकड़कर बचाए गए!",
          "detail_en": "Too lazy even to flee fire, they argued in bed until dragged out by hair!",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "al-1",
          "to": "al-2",
          "label_hi": "अपव्यय बढ़ा",
          "label_en": "Abuse of charity"
        },
        {
          "from": "al-2",
          "to": "al-3",
          "label_hi": "परामर्श",
          "label_en": "Officials plan test"
        },
        {
          "from": "al-3",
          "to": "al-4",
          "label_hi": "सच सामने आया",
          "label_en": "Truth revealed"
        }
      ]
    },
    "concept_md_hi": "### दो महत्त्वपूर्ण संस्कृत श्लोक (भावार्थ व व्याकरण)\n1. **श्लोक 1 (मनुष्य का प्रथम शत्रु — आलस्य):**\n> **निर्गतः खलु दुर्बुद्धेः... सजातीनां सुखं दृष्ट्वा के न धावन्ति जन्तवः।।**\n- **प्रथम श्लोक — आलस्य से जठराग्नि शांत न होना:** *\"निर्गतः खलु... जठरस्यापि वह्निना न किमपि क्षमते कर्तुम्\"* — आलसी व्यक्ति स्वयं अपनी भूख की आग (पेट भरने) के लिए भी कोई परिश्रम नहीं करता (वह **आलस्य को ही सबसे बड़ा शत्रु** मानता है)।\n\n2. **श्लोक 2 (धूर्तों के प्रवेश पर व्यंग्य):**\n> **स्थितिः सौकर्यमूला हि सर्वेषामपि संहते।**\n> **सजातीनां सुखं दृष्ट्वा के न धावन्ति जन्तवः।।**\n- **भावार्थ:** सुविधाजनक जीवन सबको प्यारा होता है। अपनी ही जाति (मनुष्यों) का सुख देखकर कौन प्राणी उस ओर नहीं दौड़ता? अर्थात् मुफ़्त भोजन देखकर सब धूर्त दौड़ आए!",
    "concept_md_en": "### Key Verses from the Opening\n- **Vidyapati** characterizes laziness as a disease where a person will not even lift a hand to feed his own stomach.\n- **Satire (*Sajatinam sukham drishtva*):** Comfort attracts everyone; seeing free luxury, impostors disguised themselves as lazy to eat without working.",
    "exam_tip_hi": "ध्यान रखें: अलसकथा किसकी रचना है? → **विद्यापति** (यह *पुरुषपरीक्षा* का अंश है, न कि हितोपदेश का)! और मंत्री वीरेश्वर कहाँ के थे? → **मिथिला** के!",
    "exam_tip_en": "Exact MCQ anchors: Author = **Vidyapati**, Book = **Purushapariksha**, Region = **Mithila**, Minister = **Vireshvara**.",
    "glossary_terms": [
      {
        "term_hi": "कारुणिकः (का-रु-णि-कः)",
        "term_en": "Karunikah",
        "pronunciation_hi": "कारुणिकः",
        "definition_hi": "दयालु (दया से भरा हुआ, जैसे वीरेश्वर)।",
        "definition_en": "Compassionate / kind-hearted."
      },
      {
        "term_hi": "तुन्दपरिमृजाः (तु-न्द-प-रि-मृ-जाः)",
        "term_en": "Tundaparimrijah",
        "pronunciation_hi": "तुन्दपरिमृजाः",
        "definition_hi": "बिना काम किए बड़ा पेट बढ़ाने वाले (धूर्त लोग)।",
        "definition_en": "Big-bellied freeloaders feeding without effort."
      }
    ],
    "quick_check": {
      "q_hi": "मिथिला के मंत्री वीरेश्वर का स्वभाव कैसा था?",
      "q_en": "What was the nature of Minister Vireshvara of Mithila?",
      "answer_hi": "वे स्वभाव से **दानशील (दानी)** और **कारुणिक (दयालु)** थे।",
      "answer_en": "He was **charitable (Danashila)** and **compassionate (Karunika)**."
    }
  },
  {
    "id": "san3-sec2",
    "order": 2,
    "heading_hi": "2. अलसशाला में अग्निकाण्ड एवं चारों आलसियों के वास्तविक संवाद (क्रम सहित)",
    "heading_en": "2. The Fire Test & Exact Sequence of the 4 Lazy Men’s Dialogues",
    "analogy_hi": "जरा कल्पना कीजिए: घर में चारों तरफ आग की लपटें उठ रही हैं, धुआँ भर गया है, सब भाग गए — पर चार महा-आलसी बिस्तर पर वस्त्र ओढ़े लेटे-लेटे आपस में ज्ञान बाँट रहे हैं! बिहार बोर्ड में **हर साल** पूछा जाता है कि **पहले, दूसरे, तीसरे और चौथे आलसी ने क्रमशः क्या कहा?** नीचे का क्रम पक्का कर लें!",
    "analogy_en": "Imagine flames licking the roof while 4 extreme slackers refuse to get out of bed and merely comment on the noise! BSEB repeatedly asks what the **1st, 2nd, 3rd, and 4th man** each spoke in exact order.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "चारों वास्तविक आलसियों के संस्कृत संवाद (क्रम कभी न बदलें!)",
      "title_en": "Exact Order of Dialogues of the Four Lazy Men (BSEB Guaranteed)",
      "headers_hi": [
        "क्रम",
        "संस्कृत संवाद",
        "हिंदी अर्थ व मनोदशा"
      ],
      "headers_en": [
        "Order",
        "Original Sanskrit Line",
        "Meaning & Attitude"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रथम आलसी",
            "\"अहो कथमयं कोलाहलः?\"",
            "अरे! यह शोरगुल कैसा हो रहा है? (कपड़े से मुँह ढककर बोला)"
          ],
          "cells_en": [
            "1st Man",
            "\"Aho kathamayam kolahalah?\"",
            "Oh, what is all this commotion about? (face covered)"
          ]
        },
        {
          "cells_hi": [
            "द्वितीय आलसी",
            "\"तर्क्यते यदस्मिन् गृहेऽग्निर्लग्नोऽस्ति।\"",
            "लगता है कि इस घर में आग लग गई है।"
          ],
          "cells_en": [
            "2nd Man",
            "\"Tarkyate yadasmin grihe-gnirlagno-sti\"",
            "I suspect this house has caught fire."
          ]
        },
        {
          "cells_hi": [
            "तृतीय आलसी",
            "\"कोऽपि तथा धार्मिको नास्ति य इदानीं जलाद्रैर्वासोभिः अस्मान् प्रावृणोति?\"",
            "कोई ऐसा धर्मात्मा नहीं जो भीगे कपड़े से हमें ढक दे?"
          ],
          "cells_en": [
            "3rd Man",
            "\"Kopi dharmiko nasti...\"",
            "Is there no pious man to cover us with wet blankets?"
          ]
        },
        {
          "cells_hi": [
            "चतुर्थ आलसी",
            "\"अये वाचाल! कति वचनानि वक्तुं शक्नुथ? तूष्णीं कथं न तिष्ठथ?\"",
            "अरे बातूनी! कितना बक-बक करते हो? चुप क्यों नहीं रहते!"
          ],
          "cells_en": [
            "4th Man",
            "\"Aye vachala! Kati vachanani...\"",
            "Oh chatterbox! Why can you not stay quiet?"
          ]
        }
      ]
    },
    "concept_md_hi": "### आग लगाने और बचाने का प्रसंग (पूरी सच्चाई)\n- जब धूर्त आलसी अत्यधिक अन्न खाने लगे, तब अलसशाला के **नियोगी पुरुषों (कर्मचारियों)** ने परामर्श किया कि बुद्धि के द्वारा परीक्षा ली जाए।\n- रात्रि में जब सब सोए हुए थे, तब **अलसशाला में आग लगा दी गई**।\n- गृहलग्नप्रवृद्धमग्निं दृष्ट्वा **सर्वे धूर्ताः पलायिताः** (आग को बढ़ते देख सारे नकली आलसी/धूर्त भाग निकले, फिर थोड़े आलसी भी भाग गए)।\n- केवल **चार पुरुष** वहीं सोए रहे और परस्पर संवाद करने लगे।\n- जब आग की लपटें उनके ऊपर गिरने वाली थीं, तब भयभीत नियोगी पुरुषों ने दया कर **चारों के केश (बाल) पकड़कर** उन्हें बाहर खींचकर बचाया!",
    "concept_md_en": "### How the Test Unfolded\n- Seeing excessive expenditure on impostors, the shelter’s **officials (*Niyogipurushah*)** decided to test who was genuinely helpless.\n- They set fire to the *Alasashala* while everyone slept. All cunning fakes (*dhurtah*) fled immediately, leaving only **4 real lazy men** exchanging witty excuses until guards dragged them out by their **hair (*kesheshu grihitva*)**.",
    "exam_tip_hi": "याद करने का कोड: **1 = कोलाहल, 2 = आग लगी, 3 = धर्मात्मा (भीगा कपड़ा), 4 = अरे वाचाल चुप रह!**",
    "exam_tip_en": "Quick sequence key: **1st = Noise -> 2nd = Fire -> 3rd = Wet blanket -> 4th = Shut up, chatterbox!**",
    "glossary_terms": [
      {
        "term_hi": "प्रावृणोति (प्रा-वृ-णो-ति)",
        "term_en": "Pravrinoti",
        "pronunciation_hi": "प्रावृणोति",
        "definition_hi": "ढकता है / उढ़ाता है।",
        "definition_en": "Covers / wraps around."
      },
      {
        "term_hi": "वाचालः (वा-चा-लः)",
        "term_en": "Vachalah",
        "pronunciation_hi": "वाचालः",
        "definition_hi": "बहुत अधिक बोलने वाला / बातूनी।",
        "definition_en": "Talkative person / chatterbox."
      },
      {
        "term_hi": "तूष्णीम् (तू-ष्णी-म्)",
        "term_en": "Tushnim",
        "pronunciation_hi": "तूष्णीम्",
        "definition_hi": "चुपचाप / मौन (अव्यय)।",
        "definition_en": "Silently, quietly."
      }
    ],
    "quick_check": {
      "q_hi": "आग लगने पर चार आलसियों को किस प्रकार बाहर निकाला गया?",
      "q_en": "How were the 4 lazy men rescued from the burning shelter?",
      "answer_hi": "नियोगी पुरुषों ने **उन चारों के केश (बाल) पकड़कर (केशेषु गृहीत्वा)** बाहर निकाला।",
      "answer_en": "Officials pulled them out by **grabbing their hair (kesheshu grihitva)**."
    }
  },
  {
    "id": "san3-sec3",
    "order": 3,
    "heading_hi": "3. निष्कर्ष श्लोक (कारुणिक का महत्व) एवं जीवन की सीख",
    "heading_en": "3. Concluding Ethical Verse & Real-Life Moral of Alasakatha",
    "analogy_hi": "विद्यापति की कहानी हँसाती ज़रूर है, पर इसका अंतिम श्लोक दिल को छू जाता है: *\"जैसे संकट में पत्नी का रक्षक पति होता है और अबोध शिशु की रक्षक माँ होती है, वैसे ही असहाय आलसी व्यक्ति का रक्षक इस दुनिया में किसी **दयालु (कारुणिक)** मनुष्य के सिवा कोई नहीं होता!\"* पर छात्र के रूप में हमारे लिए शिक्षा यह है कि हमें आलस्य छोड़कर परिश्रमी बनना चाहिए।",
    "analogy_en": "Vidyapati closes with a famous verse on social compassion alongside a personal warning for youth: never let laziness destroy your own potential.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अंतिम श्लोक के अनुसार किसकी गति (रक्षक) कौन है?",
      "title_en": "Protectors Listed in Vidyapati’s Concluding Verse",
      "headers_hi": [
        "संकटग्रस्त वर्ग",
        "रक्षक / गति (संस्कृत पद)",
        "अर्थ"
      ],
      "headers_en": [
        "Group",
        "Guardian / Refuge",
        "Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्त्रीणाम् (स्त्रियों की)",
            "पतिरेव गतिः (पतिः + एव)",
            "पति ही गति / सहारा है"
          ],
          "cells_en": [
            "Women (Strinam)",
            "Patireva gatih",
            "Husband / partner"
          ]
        },
        {
          "cells_hi": [
            "बालानाम् (बालकों की)",
            "जननी गतिः",
            "माँ ही सहारा है"
          ],
          "cells_en": [
            "Children (Balanam)",
            "Janani gatih",
            "Mother"
          ]
        },
        {
          "cells_hi": [
            "अलसानाम् (आलसियों की)",
            "कारुणिकं विना काचित् न",
            "संसार में दयालु व्यक्ति के बिना कोई नहीं"
          ],
          "cells_en": [
            "Helpless/Lazy (Alasanam)",
            "Karunikam vina nasti",
            "Only a compassionate soul"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ का निष्कर्ष श्लोक\n> **पतिरेव गतिः स्त्रीणां बालानां जननी गतिः।**\n> **नालसानां गतिः काचिल्लोके कारुणिकं विना।।**\n- **पदच्छेद:** **पतिः + एव** गतिः स्त्रीणां बालानां जननी गतिः। **न + अलसानाम्** गतिः **काचित् + लोके** कारुणिकं विना।\n- **भावार्थ:** स्त्रियों की गति (रक्षक) पति है, बच्चों की रक्षक माँ होती है, किन्तु इस संसार में आलसियों की गति किसी **कारुणिक (दयालु)** व्यक्ति के बिना कोई नहीं होती।\n- इसके पश्चात् मंत्री वीरेश्वर ने उन चारों आलसियों को पहले से भी अधिक वस्तुएँ दिलवाईं — **ततोऽधिकतरं वस्तु मन्त्री दापयामास**!",
    "concept_md_en": "### Concluding Verse\n- *Patireva gatih strinam balanam janani gatih. Nalasanam gatih kachilloke karunikam vina.* — Afterward, seeing their genuine helplessness, Minister Vireshvara ordered even more provisions for the four men.",
    "exam_tip_hi": "सबसे ज्यादा पूछा जाने वाला श्लोक-रिक्त-स्थान: **बालानां ____ गतिः?** → **जननी** (माता), **स्त्रीणां ____ गतिः?** → **पतिः**, **अलसानां गतिः ____?** → **कारुणिकः**!",
    "exam_tip_en": "Triple MCQ lock: Women -> **Patih**, Children -> **Janani**, Helpless/Lazy -> **Karunikah**!",
    "glossary_terms": [
      {
        "term_hi": "पलायिताः (प-ला-यि-ताः)",
        "term_en": "Palayitah",
        "pronunciation_hi": "पलायिताः",
        "definition_hi": "भाग गए (सभी धूर्त आग देखकर भाग गए)।",
        "definition_en": "Fled / ran away."
      },
      {
        "term_hi": "दापयामास (दा-प-या-मा-स)",
        "term_en": "Dapayamasa",
        "pronunciation_hi": "दापयामास",
        "definition_hi": "दिलवाया (लिट् लकार, प्रेरणार्थक क्रिया)।",
        "definition_en": "Caused to be given / provided."
      }
    ],
    "quick_check": {
      "q_hi": "संसार में बच्चों का रक्षक (गति) कौन होती है?",
      "q_en": "Who is the guardian/refuge of children according to the verse?",
      "answer_hi": "**जननी (माता)** — *बालानां जननी गतिः*।",
      "answer_en": "**Janani (Mother)** — *Balanam janani gatih*."
    }
  },
  {
    "id": "san3-sec4",
    "order": 4,
    "heading_hi": "4. अलसकथा संधि-विच्छेद, प्रत्यय और 2-अंकीय बोर्ड उत्तर",
    "heading_en": "4. Key Sandhi/Grammar & 2-Mark Board Answer Mastery",
    "analogy_hi": "परीक्षा में \"कृत्रिम आलसी कैसे पहचाने गए?\" या \"आलसियों को आग से कैसे बचाया गया?\" — इन प्रश्नों का उत्तर 3–4 सटीक वाक्यों में लिखना सीखें ताकि हर प्रश्न पर 2 में से 2 अंक मिलें!",
    "analogy_en": "Crisp 3-sentence Hindi answers covering *why fire was set*, *who fled*, and *how the 4 were pulled out* guarantee full marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अलसकथा के प्रमुख संधि, समास एवं शब्द-रूप",
      "title_en": "Important Grammar Items from Alasakatha",
      "headers_hi": [
        "पद",
        "विच्छेद / विग्रह",
        "व्याकरण नाम"
      ],
      "headers_en": [
        "Word",
        "Split / Analysis",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "पतिरेव",
            "पतिः + एव",
            "विसर्ग संधि (रत्व संधि — ः का र्)"
          ],
          "cells_en": [
            "Patireva",
            "Patih + eva",
            "Visarga Ratva Sandhi"
          ]
        },
        {
          "cells_hi": [
            "नालसानाम्",
            "न + अलसानाम्",
            "दीर्घ स्वर संधि + नञ् समास"
          ],
          "cells_en": [
            "Nalasanam",
            "Na + alasanam",
            "Dirgha Sandhi"
          ]
        },
        {
          "cells_hi": [
            "काचिल्लोके",
            "काचित् + लोके",
            "तोरलि (परसवर्ण) व्यंजन संधि"
          ],
          "cells_en": [
            "Kachilloke",
            "Kachit + loke",
            "Torli Vyanjana Sandhi"
          ]
        },
        {
          "cells_hi": [
            "ततोऽधिकतरम्",
            "ततः + अधिकतरम्",
            "विसर्ग + पूर्वरूप संधि"
          ],
          "cells_en": [
            "Tato-dhikataram",
            "Tatah + adhikataram",
            "Visarga + Purvarupa"
          ]
        },
        {
          "cells_hi": [
            "गृहीत्वा / पलायितः",
            "ग्रह्+क्त्वा / परा+अय्+क्त",
            "क्त्वा व क्त प्रत्यय"
          ],
          "cells_en": [
            "Grihitva / Palayitah",
            "grah+ktva / pra+ay+kta",
            "Ktva & Kta suffixes"
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय मॉडल उत्तर (BSEB PYQ)\n- **प्रश्न: अलसशाला में आग क्यों लगाई गई थी?**\n  - **उत्तर:** मिथिला के मंत्री वीरेश्वर की अलसशाला में मुफ़्त भोजन व वस्त्र का लोभ देख अनेक **धूर्त (बनावटी आलसी)** भी आकर खाने लगे थे, जिससे राजकोष का अपव्यय बढ़ गया। अतः **असली और नकली आलसियों की परीक्षा लेने** के लिए नियोगी पुरुषों ने रात्रि में अलसशाला में आग लगा दी। आग लगते ही सारे धूर्त भाग गए और केवल **4 असली आलसी** सोए रह गए।",
    "concept_md_en": "### 2-Mark Model Answer Highlights\n- State clearly: Cunning freeloaders (*kritrima alasa / dhurtah*) caused excessive expense -> officials lit the house at night as a test -> impostors fled -> 4 genuine lazy men stayed back.",
    "exam_tip_hi": "सावधानी: **आग मंत्री वीरेश्वर ने नहीं, बल्कि अलसशाला के नियोगी पुरुषों (कर्मचारियों) ने आपसी परामर्श से लगाई थी!** यह बहुत प्रसिद्ध MCQ फँसाव है!",
    "exam_tip_en": "Common exam trap: The fire was NOT lit by Vireshvara personally — it was lit by **Niyogipurushah** (shelter officials)!",
    "glossary_terms": [
      {
        "term_hi": "अलसशाला (अ-ल-स-शा-ला)",
        "term_en": "Alasashala",
        "pronunciation_hi": "अलसशाला",
        "definition_hi": "आलसियों के रहने व भोजन का भवन।",
        "definition_en": "Shelter home built for the helpless/lazy."
      },
      {
        "term_hi": "नियोगिपुरुषाः (नि-यो-गि-पु-रु-षाः)",
        "term_en": "Niyogipurushah",
        "pronunciation_hi": "नियोगिपुरुषाः",
        "definition_hi": "अलसशाला के देखरेख करने वाले कर्मचारी/अधिकारी।",
        "definition_en": "Appointed shelter officials/administrators."
      }
    ],
    "quick_check": {
      "q_hi": "अलसशाला में आग किसने लगाई थी — वीरेश्वर ने या नियोगी पुरुषों ने?",
      "q_en": "Who set fire to the Alasashala — Vireshvara or the officials (Niyogipurushas)?",
      "answer_hi": "अलसशाला के **नियोगी पुरुषों (अधिकारियों)** ने परामर्श कर आग लगाई थी।",
      "answer_en": "The **shelter officials (Niyogipurushas)** set the fire after consulting one another."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "लेखक व ग्रन्थ",
      "fact_hi": "मैथिल कवि विद्यापति कृत \"पुरुषपरीक्षा\" (कथात्मक ग्रन्थ) से संकलित।",
      "fact_en": "By Vidyapati, from Purushapariksha."
    },
    {
      "tag": "प्रमुख पात्र",
      "fact_hi": "मिथिला का मंत्री वीरेश्वर (स्वभाव: दानशील और कारुणिक)।",
      "fact_en": "Minister Vireshvara of Mithila (charitable & compassionate)."
    },
    {
      "tag": "मुख्य शिक्षा",
      "fact_hi": "आलस्य को सबसे बड़ा शत्रु (रिपु) माना गया है।",
      "fact_en": "Laziness is portrayed as a man’s worst enemy."
    },
    {
      "tag": "परीक्षा घटना",
      "fact_hi": "नियोगी पुरुषों ने अलसशाला में आग लगाई → सभी धूर्त भागे → 4 असली आलसी बचे।",
      "fact_en": "Officials lit fire -> impostors fled -> 4 real lazy men stayed."
    },
    {
      "tag": "चार संवाद क्रम",
      "fact_hi": "1. कोलाहल → 2. आग लगी → 3. कोई धर्मात्मा कपड़ा डाले → 4. अरे वाचाल चुप रह!",
      "fact_en": "1. Noise -> 2. Fire -> 3. Wet cloth -> 4. Stay quiet!"
    },
    {
      "tag": "बचाव तरीका",
      "fact_hi": "चारों के केश पकड़कर (केशेषु गृहीत्वा) बाहर खींचा गया।",
      "fact_en": "Dragged out by their hair to safety."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "यह लिख देना कि \"मंत्री वीरेश्वर ने गुस्से में आग लगाई\"।",
      "mistake_en": "Writing that Minister Vireshvara personally set the fire.",
      "fix_hi": "सही तथ्य: **नियोगी पुरुषों** ने आलसियों की परीक्षा हेतु आग लगाई; वीरेश्वर ने तो बाद में उन्हें और दान दिलवाया!",
      "fix_en": "Officials (*Niyogipurushah*) lit the fire to test them; Vireshvara rewarded the 4 afterward."
    },
    {
      "mistake_hi": "तीसरे और चौथे आलसी का संवाद उलटा-सीधा लिख देना।",
      "mistake_en": "Mixing up the 3rd and 4th lazy men’s statements.",
      "fix_hi": "तीसरे ने **\"धर्मात्मा (भीगा कपड़ा)\"** कहा; चौथे ने **\"अरे वाचाल चुप क्यों नहीं रहते\"** कहा!",
      "fix_en": "3rd wished for a wet cloth; 4th told the others to stop talking!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अलसशाला में आग लगाने का कारण व चारों आलसियों के संवाद",
      "topic_en": "Reason for Fire Test & Four Dialogues",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "विद्यापति, पुरुषपरीक्षा और आलसी की रक्षा कौन करता है",
      "topic_en": "Vidyapati, Purushapariksha & Compassion",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch3',
  2,
  'छात्र अलसकथा का नाट्य-मंचन कर आलस्य की हानि, चारों आलसियों के क्रमबद्ध संवाद और विद्यापति की नीति-शिक्षा बता सकेंगे।',
  'Students will dramatize the 4 lazy men’s dialogues, analyze Vidyapati’s satire, and write crisp BSEB 2-mark answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कथा-प्रस्तुति, वीरेश्वर परिचय और \"सजातीनां सुखं दृष्ट्वा\" व्याख्या",
    "phase_en": "Storytelling Intro, Vireshvara & Satirical Verse",
    "teacher_action_hi": "बच्चों से पूछें: \"अगर स्कूल में बिना परीक्षा सबको इनाम मिलने लगे तो क्या होगा?\" इसी उदाहरण से धूर्त आलसियों का प्रवेश समझाएँ। विद्यापति व पुरुषपरीक्षा बोर्ड पर लिखें और पतिरेव-बालानां श्लोक का लयबद्ध पाठ कराएँ।",
    "teacher_action_en": "Engage students with a relatable example of unearned rewards, introduce Vidyapati & Purushapariksha, and recite the concluding ethical shloka.",
    "student_check_hi": "पूछें: \"बच्चों की गति कौन होती है?\" और \"कृत्रिम आलस क्यों दिखाया गया?\"",
    "student_check_en": "Ask: Who protects children? Why did impostors fake laziness?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "4-छात्र अभिनय गतिविधि (संवाद क्रम) और 2-अंकीय लेखन",
    "phase_en": "4-Student Role-Play (Dialogue Order) & Board Writing",
    "teacher_action_hi": "कक्षा के 4 छात्रों (विशेषकर संकोची छात्रों) को 1, 2, 3, 4 आलसी बनाकर उनके संस्कृत/हिंदी संवाद क्रम से बुलवाएँ। पूरी कक्षा ताली बजाकर क्रम याद करे। अंत में \"आग क्यों लगी?\" प्रश्न पर 3-वाक्य हिंदी उत्तर लिखवाएँ।",
    "teacher_action_en": "Have 4 shy students enact the 4 lazy men speaking in exact sequence while the class recalls the order. Conclude with a 2-mark written practice.",
    "student_check_hi": "अचानक किसी छात्र से पूछें: \"तीसरे आलसी ने क्या कहा था?\"",
    "student_check_en": "Cold-call: \"What did the 3rd lazy man say?\""
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड अलसकथा सार",
    "heading_en": "Blackboard Alasakatha Summary",
    "points_hi": [
      "लेखक: विद्यापति | ग्रन्थ: पुरुषपरीक्षा | स्थान: मिथिला | मंत्री: वीरेश्वर (दानशील व कारुणिक)",
      "आग किसने लगाई: नियोगी पुरुषों ने (धूर्तों की पहचान हेतु)",
      "4 संवाद क्रम: (1) कोलाहल -> (2) घर में आग -> (3) कोई धर्मात्मा भीगा कपड़ा -> (4) अरे वाचाल चुप रह",
      "श्लोक सूत्र: स्त्रीणां गतिः पतिः | बालानां गतिः जननी | अलसानां गतिः कारुणिकः"
    ],
    "points_en": [
      "Vidyapati | Purushapariksha | Minister Vireshvara of Mithila",
      "Fire test by Niyogipurushas -> fakes fled -> 4 genuine stayed",
      "Sequence: Noise -> Fire -> Wet blanket -> Be quiet"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "अलसशाला नाटिका (5-मिनट कक्षा अभिनय)",
    "title_en": "5-Minute Alasashala Role-Play",
    "materials_hi": "केवल 4 डेस्क या दरी और 1–4 की संख्या कार्ड",
    "materials_en": "4 benches and numbered slips 1–4",
    "steps_hi": "4 छात्र क्रमशः 1 से 4 तक के आलसियों का संवाद अभिनय सहित बोलें; एक छात्र नियोगी पुरुष बनकर प्रश्न पूछे।",
    "steps_en": "4 students enact the 4 characters in turn while 1 student plays the questioning official."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चारों आलसियों के संस्कृत संवाद और उनके हिंदी अर्थ क्रम से कॉपी में लिखें।",
    "task_en": "Copy all 4 lazy men’s dialogues in order with Hindi meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "\"अलसशाला में आग क्यों लगाई गई?\" और \"आलसियों की रक्षा कौन करता है?\" दोनों के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark Hindi answers on why the fire was set and who protects the helpless."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"आलस्य मनुष्य का सबसे बड़ा शत्रु है\" — इस विषय पर विद्यापति की कथा से उदाहरण देते हुए 6 वाक्य लिखें।",
    "task_en": "Write 6 sentences explaining why laziness is humanity’s greatest enemy using this tale."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि धूर्त आलसी भी आग में रुक गए थे।",
    "misconception_en": "Students think the impostors also stayed in the fire.",
    "correction_hi": "स्पष्ट बताएँ: आग की लपटें देख **सभी धूर्त पहले ही भाग निकले (सर्वे धूर्ताः पलायिताः)**; केवल 4 सच्चे आलसी रुके।",
    "correction_en": "Clarify: Every impostor fled at the first sign of flames; only the 4 real slackers remained."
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
    '10000008-0003-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'लेखक व ग्रन्थ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'अलसकथा के लेखक, मूल ग्रन्थ और मंत्री का नाम बताइए।',
    'Name the author, source book, and minister in Alasakatha.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"अलसकथा\" किसने लिखी, किस पुस्तक से ली गई है, और मिथिला के मंत्री कौन थे?",
  "front_en": "Who wrote Alasakatha, from which book, and who is the Mithila minister?",
  "back_hi": "रचयिता: मैथिल कवि विद्यापति · मूल ग्रन्थ: पुरुषपरीक्षा · मिथिला के मंत्री: वीरेश्वर (दानशील व कारुणिक)।",
  "back_en": "Author: Vidyapati · Book: Purushapariksha · Minister: Vireshvara of Mithila.",
  "pronunciation_hi": "वि-द्या-प-ति · पु-रु-ष-प-री-क्षा · वी-रे-श्व-र",
  "mnemonic_hi": "वि-पु-वी: विद्यापति → पुरुषपरीक्षा → वीरेश्वर!",
  "mnemonic_en": "Hook: Vidyapati -> Purushapariksha -> Vireshvara!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'नीति श्लोक शब्दावली', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'कारुणिकः, वाचालः और तूष्णीम् का अर्थ क्या है?',
    'What do Karunikah, Vachalah, and Tushnim mean?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"कारुणिकः\", \"वाचालः\" और \"तूष्णीम्\" पदों का हिंदी व अंग्रेज़ी अर्थ बताइए।",
  "front_en": "Define Karunikah, Vachalah, and Tushnim.",
  "back_hi": "कारुणिकः = दयालु (रक्षक) · वाचालः = बहुत बोलने वाला (बातूनी) · तूष्णीम् = चुपचाप / मौन।",
  "back_en": "Karunikah = compassionate · Vachalah = talkative · Tushnim = silently.",
  "pronunciation_hi": "का-रु-णि-कः · वा-चा-लः · तू-ष्णी-म्",
  "mnemonic_hi": "चौथा आलसी तीसरे से बोला: \"अये वाचाल! तूष्णीं कथं न तिष्ठथ?\" (अरे बातूनी, चुप क्यों नहीं रहते)!",
  "mnemonic_en": "The 4th lazy man shouted both words: \"Vachala! Why aren’t you tushnim (quiet)?\""
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'संवाद एवं रक्षक मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'प्रत्येक आलसी/वर्ग को उसके सही कथन या रक्षक से मिलाएँ:',
    'Match each speaker/group with its exact statement or guardian:',
    NULL, NULL,
    'कोलाहल, आग, भीगा कपड़ा और वाचाल क्रम मिलाएँ।', 'Match 1st, 2nd, 3rd, and 4th man accurately.',
    '1ला = कोलाहल, 2रा = आग लगी, 3रा = धार्मिक जो भीगे वस्त्र से ढके, 4था = अरे वाचाल चुप रह!', 'Exact order matches Vidyapati’s text 1-2-3-4.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "चारों आलसियों के कथन मिलाएँ",
  "instruction_en": "Match the 4 lazy men to their dialogues",
  "pairs": [
    {
      "id": "s3-m1",
      "left_hi": "प्रथमः पुरुषः (1ला)",
      "left_en": "1st Lazy Man",
      "right_hi": "अहो कथमयं कोलाहलः? (यह शोर कैसा?)",
      "right_en": "What is this noise?"
    },
    {
      "id": "s3-m2",
      "left_hi": "द्वितीयः पुरुषः (2रा)",
      "left_en": "2nd Lazy Man",
      "right_hi": "तर्क्यते गृहेऽग्निर्लग्नोऽस्ति (लगता है आग लगी)",
      "right_en": "I think the house is on fire"
    },
    {
      "id": "s3-m3",
      "left_hi": "तृतीयः पुरुषः (3रा)",
      "left_en": "3rd Lazy Man",
      "right_hi": "कोई धर्मात्मा भीगे वस्त्र से ढक दे",
      "right_en": "No pious soul to bring wet cloth?"
    },
    {
      "id": "s3-m4",
      "left_hi": "चतुर्थः पुरुषः (4था)",
      "left_en": "4th Lazy Man",
      "right_hi": "अये वाचाल! तूष्णीं कथं न तिष्ठथ?",
      "right_en": "O chatterbox, why not stay quiet?"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'श्लोक निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'प्रसिद्ध श्लोकांश बनाएँ: "स्त्रियों की गति पति है और बच्चों की गति माता होती है।"',
    'Build the Sanskrit maxim: "A woman’s refuge is her husband and a child’s refuge is its mother."',
    NULL, NULL,
    'पहले "पतिः एव गतिः स्त्रीणां", फिर "बालानां जननी गतिः" जोड़ें।', 'Start with "पतिः एव गतिः स्त्रीणां" followed by "बालानां जननी गतिः".',
    'मूल पद्य: "पतिः एव गतिः स्त्रीणां बालानां जननी गतिः" (संधि रूप: पतिरेव)।', 'Exact line: "पतिः एव गतिः स्त्रीणां बालानां जननी गतिः".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "स्त्रियों की गति (रक्षक) पति है और बालकों की गति जननी (माँ) है।",
  "prompt_en": "Assemble the first half of Vidyapati’s closing ethical verse",
  "grammar_formula": "कर्ता (पतिः एव) + गतिः + षष्ठी (स्त्रीणाम्) | षष्ठी (बालानाम्) + जननी + गतिः",
  "tokens": [
    "पतिः",
    "एव",
    "गतिः",
    "स्त्रीणां",
    "बालानां",
    "जननी",
    "गतिः"
  ],
  "distractors": [
    "पिता",
    "शत्रुः"
  ],
  "correct_sentence": "पतिः एव गतिः स्त्रीणां बालानां जननी गतिः",
  "pronunciation_hi": "प-ति-रे-व ग-तिः स्त्री-णां बा-ला-नां ज-न-नी ग-तिः"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'कथा वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही संस्कृत वाक्य सजाएँ: "आलसी अपनी भूख की आग से भी कोई काम करने में समर्थ नहीं होता।"',
    'Assemble the Sanskrit sentence about मंत्री वीरेश्वर: "In Mithila lived a minister named Vireshvara."',
    NULL, NULL,
    '"आसीत् मिथिलायां" से शुरू कर मंत्री का नाम और स्वभाव क्रमशः रखें।', 'Place "आसीत् मिथिलायां वीरेश्वरो नाम मन्त्री" in exact textbook order.',
    'अलसकथा की प्रसिद्ध आरम्भिक पंक्ति: "आसीत् मिथिलायां वीरेश्वरो नाम मन्त्री"।', 'Opening line of the story: "आसीत् मिथिलायां वीरेश्वरो नाम मन्त्री".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मिथिला में वीरेश्वर नामक मंत्री थे।",
  "prompt_en": "Arrange the opening Sanskrit sentence introducing Minister Vireshvara",
  "grammar_formula": "क्रिया (आसीत्) + सप्तमी (मिथिलायाम्) + नाम-अव्यय + कर्ता (मन्त्री)",
  "tokens": [
    "आसीत्",
    "मिथिलायां",
    "वीरेश्वरो",
    "नाम",
    "मन्त्री"
  ],
  "distractors": [
    "मगधे",
    "राजा"
  ],
  "correct_sentence": "आसीत् मिथिलायां वीरेश्वरो नाम मन्त्री",
  "pronunciation_hi": "आ-सी-त् मि-थि-ला-यां वी-रे-श्व-रो ना-म म-न्त्री"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'कथा-परीक्षा परिस्थिति', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'अलसशाला के नियोगी पुरुषों की जगह यदि आप होते, तो धूर्तों को निकालने के लिए पाठ में अपनाई गई सही युक्ति क्या थी?',
    'Which exact intelligence test did the shelter officials apply to separate fake lazy men from genuine ones?',
    NULL, NULL,
    'नियोगी पुरुषों ने रात्रि में सोए हुए आलसियों की परीक्षा कैसे ली?', 'Recall what the officials did while everyone was asleep at night.',
    'जब सभी आलसी सो रहे थे, तब नियोगी पुरुषों ने अलसशाला में आग लगा दी — जिससे सारे नकली/धूर्त आलसी भाग निकले।', 'Setting fire to the shelter while they slept instantly exposed every impostor.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "अलसशाला में न्यायिक परीक्षा: धूर्तों बनाम वास्तविक आलसियों की पहचान",
  "scene_title_en": "Shelter Officials’ Dilemma: Separating Impostors from Genuine Slackers",
  "prompt_hi": "अलसशाला के खर्च को अनावश्यक बढ़ने से रोकने के लिए नियोगी पुरुषों ने क्या कदम उठाया?",
  "prompt_en": "Select the exact test performed by the Niyogipurushas in Alasakatha:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "ListOrdered",
      "label_hi": "सभी आलसियों से कठिन व्याकरण की लिखित परीक्षा ली और फेल होने पर निकाल दिया।",
      "label_en": "Gave everyone a written grammar test."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "भोजन पूरी तरह बंद करके अलसशाला पर स्थायी ताला लगा दिया।",
      "label_en": "Shut down food and locked the shelter permanently."
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "रात्रि में सोए आलसियों के घर (अलसशाला) में आग लगाकर वास्तविक आलसियों की परीक्षा ली।",
      "label_en": "Lit the shelter at night while everyone slept; all impostors fled while the 4 true lazy men remained."
    },
    {
      "id": "c4",
      "icon": "Type",
      "label_hi": "मंत्री वीरेश्वर से कहकर राज्य से बाहर जाने का आदेश जारी करवाया।",
      "label_en": "Ordered banishment from Mithila."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'कथा व लेखक MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"अलसकथा" पाठ के रचयिता कौन हैं?',
    'Who is the author of "Alasakatha"?',
    $json$[{"key":"A","text_hi":"कालिदास","text_en":"Kalidasa"},{"key":"B","text_hi":"विष्णु शर्मा","text_en":"Vishnu Sharma"},{"key":"C","text_hi":"नारायण पण्डित","text_en":"Narayana Pandita"},{"key":"D","text_hi":"विद्यापति","text_en":"Vidyapati"}]$json$::jsonb, 'D',
    'मिथिला के सुप्रसिद्ध कवि जिन्होंने "पुरुषपरीक्षा" की रचना की।', 'The celebrated poet of Mithila who wrote Purushapariksha.',
    'अलसकथा लोकप्रिय मैथिल कवि **विद्यापति** द्वारा रचित "पुरुषपरीक्षा" नामक कथाग्रन्थ से संकलित है।', 'Vidyapati authored Alasakatha inside his Purushapariksha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'मूल ग्रन्थ MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'वीरेश्वर नाम के मंत्री कहाँ रहते थे?',
    'Where did Minister Vireshvara serve?',
    $json$[{"key":"A","text_hi":"मगध में","text_en":"In Magadha"},{"key":"B","text_hi":"पाटलिपुत्र में","text_en":"In Pataliputra"},{"key":"C","text_hi":"मिथिला में","text_en":"In Mithila"},{"key":"D","text_hi":"अयोध्या में","text_en":"In Ayodhya"}]$json$::jsonb, 'C',
    '"आसीत् मिथिलायां वीरेश्वरो नाम मन्त्री"।', 'Recall the opening phrase naming Vireshvara’s region.',
    'वीरेश्वर **मिथिला** के दानशील और दयालु मंत्री थे।', 'Vireshvara was a minister in Mithila.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'आलसियों की संख्या MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'अलसशाला में आग लगने पर भी कितने वास्तविक आलसी नहीं भागे?',
    'How many genuine lazy men stayed inside even after the shelter caught fire?',
    $json$[{"key":"A","text_hi":"दो","text_en":"Two"},{"key":"B","text_hi":"चार","text_en":"Four"},{"key":"C","text_hi":"छह","text_en":"Six"},{"key":"D","text_hi":"आठ","text_en":"Eight"}]$json$::jsonb, 'B',
    '"चत्वारः पुरुषाः तत्रैव सुप्ताः परस्परमालपन्ति"।', '"Chatvarah purushah..." in the text.',
    'सभी धूर्तों के भाग जाने के बाद केवल **चार (चत्वारः)** वास्तविक आलसी वहीं सोए रहे।', 'Only four (Chatvarah) truly lazy men remained inside.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'संवाद क्रम MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"कोऽपि तथा धार्मिको नास्ति य इदानीं जलाद्रैर्वासोभिः अस्मान् प्रावृणोति" — यह किस आलसी का कथन है?',
    'Which lazy man asked for a pious person to cover them with wet blankets?',
    $json$[{"key":"A","text_hi":"तीसरे आलसी का","text_en":"The third lazy man"},{"key":"B","text_hi":"पहले आलसी का","text_en":"The first lazy man"},{"key":"C","text_hi":"दूसरे आलसी का","text_en":"The second lazy man"},{"key":"D","text_hi":"चौथे आलसी का","text_en":"The fourth lazy man"}]$json$::jsonb, 'A',
    'पहले ने शोर पूछा, दूसरे ने आग का अनुमान लगाया, और इसके बाद...', 'Right after the 1st asked about noise and the 2nd guessed it was fire...',
    'तीसरे आलसी ने कहा कि क्या कोई धर्मात्मा नहीं जो हमें भीगे कपड़ों से ढक दे।', 'This was spoken by the third lazy man.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'रक्षक श्लोक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'इस संसार में आलसियों की रक्षा (गति) किसके बिना संभव नहीं है?',
    'Without whom do helpless/lazy people have no protector in this world?',
    $json$[{"key":"A","text_hi":"धनवान के बिना","text_en":"Without a rich man"},{"key":"B","text_hi":"बलवान के बिना","text_en":"Without a strong man"},{"key":"C","text_hi":"विद्वान् के बिना","text_en":"Without a scholar"},{"key":"D","text_hi":"कारुणिक (दयालु) के बिना","text_en":"Without a compassionate person (Karunika)"}]$json$::jsonb, 'D',
    '"नालसानां गतिः काचिल्लोके _____ विना" में रिक्त पद।', 'Fill the final line: "...loke _____ vina".',
    'श्लोक के अनुसार आलसियों की गति किसी **कारुणिक (दयालु)** व्यक्ति के बिना नहीं होती।', 'Without a compassionate soul (Karunikam vina), they have no refuge.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'कथा-अन्त MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'नियोगी पुरुषों ने चारों आलसियों को जलते घर से किस प्रकार बाहर निकाला?',
    'How did the officials rescue the 4 lazy men from the burning house?',
    $json$[{"key":"A","text_hi":"हाथ पकड़कर","text_en":"By holding their hands"},{"key":"B","text_hi":"पैर पकड़कर","text_en":"By grabbing their feet"},{"key":"C","text_hi":"केश (बाल) पकड़कर","text_en":"By grabbing their hair (Kesheshu grihitva)"},{"key":"D","text_hi":"चारपाई उठाकर","text_en":"By lifting their cots"}]$json$::jsonb, 'C',
    '"चत्वारोऽप्यालसास्तथैव परस्परमालपन्तो नियोगिपुरुषैः वह्निना सममेवोपरि पतिष्यतीति भयात् _____ गृहीत्वा बहिःकृताः"।', 'Recall the exact Sanskrit locative phrase "_____ grihitva bahihkritah".',
    'आग उनके ऊपर गिर न जाए, इस भय से नियोगी पुरुषों ने चारों के **केश पकड़कर (केशेषु गृहीत्वा)** उन्हें बाहर निकाला।', 'They dragged all four out by grabbing their hair (Kesheshu grihitva).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'Exam Pool: मूल ग्रन्थ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'अलसकथा पाठ किस प्रसिद्ध ग्रन्थ से संकलित है?',
    'From which book is the chapter "Alasakatha" compiled?',
    $json$[{"key":"A","text_hi":"पुरुषपरीक्षा","text_en":"Purushapariksha"},{"key":"B","text_hi":"हितोपदेश","text_en":"Hitopadesha"},{"key":"C","text_hi":"पञ्चतन्त्र","text_en":"Panchatantra"},{"key":"D","text_hi":"नीतिशतक","text_en":"Nitishataka"}]$json$::jsonb, 'A',
    'विद्यापति रचित सरल संस्कृत कथाग्रन्थ।', 'Vidyapati’s moral story collection.',
    'अलसकथा मैथिल कवि विद्यापति रचित **"पुरुषपरीक्षा"** नामक ग्रन्थ का अंश है।', 'Alasakatha is an extract from Vidyapati’s Purushapariksha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'Exam Pool: चौथा आलसी', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"अये वाचाल! कति वचनानि वक्तुं शक्नुथ? तूष्णीं कथं न तिष्ठथ?" — यह वाक्य किसका है?',
    'Who scolded the others calling them chatterboxes ("Aye vachala...")?',
    $json$[{"key":"A","text_hi":"प्रथम आलसी का","text_en":"1st lazy man"},{"key":"B","text_hi":"चतुर्थ आलसी का","text_en":"4th lazy man"},{"key":"C","text_hi":"मंत्री वीरेश्वर का","text_en":"Minister Vireshvara"},{"key":"D","text_hi":"धूर्त पुरुष का","text_en":"An impostor"}]$json$::jsonb, 'B',
    'अंतिम (चौथे) आलसी ने तीनों की बातचीत से तंग आकर कहा।', 'Spoken by the last of the 4 men annoyed by their chatter.',
    'चौथे आलसी ने पहले तीन आलसियों की बातचीत पर झल्लाकर कहा — "अरे वाचाल! चुप क्यों नहीं रहते?"', 'This humorous reprimand came from the 4th lazy man.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अलसशाला में आग लगने के बाद क्या हुआ? (चारों आलसियों के प्रसंग सहित लिखें)',
    'What happened after the Alasashala was set on fire?',
    NULL, NULL,
    'धूर्तों के भागने और 4 असली आलसियों के केश पकड़कर निकाले जाने का वर्णन करें।', 'Mention impostors fleeing, 4 lazy men talking, and guards pulling them out by hair.',
    NULL, NULL,
    'अलसशाला में आग लगते ही **सारे धूर्त (बनावटी आलसी) अपनी जान बचाकर भाग गए**, किन्तु **चार वास्तविक आलसी** वहीं बिस्तर पर लेटे रहे और आपस में *"शोर कैसा है, आग लगी है, कोई भीगे कपड़े डाल दे, अरे बातूनी चुप रह"* जैसा संवाद करते रहे। अंत में आग से बचाने के लिए नियोगी पुरुषों ने उन **चारों के केश पकड़कर उन्हें बाहर निकाला।**', 'As soon as the fire spread, **all cunning impostors fled**, while **4 genuine lazy men** stayed in bed exchanging comical remarks about the noise and flames until compassionate shelter guards **pulled them out by their hair**.',
    $json$[{"cue_hi":"सभी धूर्त भाग निकले (सर्वे धूर्ताः पलायिताः)","cue_en":"All impostors fled"},{"cue_hi":"4 आलसी संवाद करते रहे; केश पकड़कर निकाले गए","cue_en":"4 talked; dragged out by hair"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आग से धूर्तों के पलायन व 4 आलसियों के रुकने का उल्लेख","criterion_en":"Mentions impostors fleeing and 4 staying"},{"step_no":2,"marks":1,"criterion_hi":"चारों के संवाद व केश पकड़कर बचाने का वर्णन","criterion_en":"Notes dialogues and hair-pull rescue"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0003-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch3', 'दीर्घ / कथा-सारांश (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2022',
    'विद्यापति रचित "अलसकथा" का सारांश लिखते हुए इस पाठ की नीति-शिक्षा स्पष्ट करें।',
    'Summarize Vidyapati’s "Alasakatha" and explain its moral teaching.',
    NULL, NULL,
    'वीरेश्वर, धूर्त प्रवेश, अग्निकाण्ड, 4 संवाद, केश-बचाव और पतिरेव-कारुणिक श्लोक शामिल करें।', 'Include Vireshvara, impostors, fire test, 4 men, rescue, and closing verse.',
    NULL, NULL,
    '**"अलसकथा"** मैथिल कवि **विद्यापति** के ग्रन्थ **पुरुषपरीक्षा** से ली गई एक व्यंग्यात्मक नीति-कथा है:

1. **वीरेश्वर का दान:** मिथिला के दानशील एवं कारुणिक मंत्री **वीरेश्वर** प्रतिदिन निर्धनों व आलसियों को इच्छाभर अन्न-वस्त्र देते थे।
2. **धूर्तों का प्रवेश:** मुफ़्त भोजन का सुख देखकर अनेक बनावटी आलसी (धूर्त) भी अलसशाला में खाने लगे, जिससे खर्च अत्यधिक बढ़ गया।
3. **अग्नि-परीक्षा व 4 आलसी:** वास्तविक आलसियों की परीक्षा लेने के लिए नियोगी पुरुषों ने रात्रि में अलसशाला में आग लगा दी। सारे धूर्त भाग गए, केवल **चार आलसी** लेटे-लेटे आपस में कोलाहल, आग, भीगे कपड़े और वाचालता की बातें करते रहे।
4. **बचाव व संदेश:** अंततः कर्मचारियों ने चारों के केश पकड़कर बाहर निकाला। कथा सिखाती है कि *संसार में आलसी की रक्षा दयालु के बिना नहीं होती*, किन्तु आलस्य एक भयंकर दोष है जिसे त्यागकर परिश्रमी बनना चाहिए।', '**"Alasakatha"** by Vidyapati (*Purushapariksha*) satirizes laziness and exposes hypocrisy:

1. **Charity:** Mithila’s kind Minister Vireshvara fed the poor and helpless daily.
2. **Fraud:** Greedy impostors posed as lazy to enjoy free meals.
3. **Fire Test:** Shelter officials set fire at night; all fakers ran away, while 4 true slackers calmly debated the noise and flames in bed.
4. **Moral:** Guards dragged them out by their hair. While the helpless rely on compassionate souls (*Karunika*), laziness itself is a destructive enemy that students must overcome through hard work.',
    $json$[{"cue_hi":"विद्यापति · पुरुषपरीक्षा · मंत्री वीरेश्वर (मिथिला)","cue_en":"Author, book & Vireshvara"},{"cue_hi":"धूर्तों का प्रवेश व नियोगी पुरुषों की अग्नि-परीक्षा","cue_en":"Impostors & fire test"},{"cue_hi":"4 आलसियों के संवाद व केश पकड़कर बचाव","cue_en":"4 dialogues & hair rescue"},{"cue_hi":"कारुणिक का महत्व व आलस्य-त्याग शिक्षा","cue_en":"Moral on compassion & effort"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि (विद्यापति), ग्रन्थ (पुरुषपरीक्षा) व मंत्री वीरेश्वर का परिचय","criterion_en":"Introduces author, book & Vireshvara"},{"step_no":2,"marks":1.5,"criterion_hi":"धूर्तों के लोभ व अलसशाला में आग लगाने की घटना","criterion_en":"Impostors entry and fire test"},{"step_no":3,"marks":1.5,"criterion_hi":"चारों आलसियों के संवाद व केश पकड़कर बाहर निकाले जाने का वर्णन","criterion_en":"4 dialogues & rescue details"},{"step_no":4,"marks":1,"criterion_hi":"अंतिम श्लोक भाव व व्यावहारिक नीति-शिक्षा","criterion_en":"Closing verse and moral takeaway"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-10-SAN-CH4 — Sanskrit Sahitye Lekhikah (Women Scholars in Sanskrit Literature)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संस्कृतसाहित्ये लेखिकाः",
  "title_en": "30-Second Mindmap: Women Writers in Sanskrit",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san4-root",
    "label_hi": "संस्कृतसाहित्ये लेखिकाः",
    "label_en": "Women Writers of Sanskrit",
    "subtitle_hi": "पीयूषम्-2, पाठ 4 · रूपक: ज्ञान-रथ के दो चक्र (पुरुष व नारी)",
    "subtitle_en": "Piyusham-2, Ch 4 · Both Men & Women Drive the Chariot of Literature"
  },
  "branches": [
    {
      "id": "san4-b1",
      "label_hi": "1. वैदिक काल की ऋषिकाएँ",
      "label_en": "1. Vedic Age Rishikas",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san4-b1a",
          "label_hi": "ऋग्वेद: 24 ऋषिकाएँ | अथर्ववेद: 5 ऋषिकाएँ (यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी)",
          "label_en": "Rigveda: 24 Rishikas | Atharvaveda: 5 (Yami, Apala, Urvashi, Indrani, Vagambhrini)"
        },
        {
          "id": "san4-b1b",
          "label_hi": "बृहदारण्यकोपनिषद्: याज्ञवल्क्य की पत्नी \"मैत्रेयी\" (आत्मतत्त्व शिक्षा); जनक सभा में \"गार्गी\" (शास्त्रार्थकुशला)",
          "label_en": "Maitreyi (taught Atmatattva by Yajnavalkya) & Gargi (at King Janaka’s court)"
        }
      ]
    },
    {
      "id": "san4-b2",
      "label_hi": "2. लौकिक संस्कृत (प्रथम कल्प: विजयाङ्का)",
      "label_en": "2. Classical Age: Vijyanka",
      "color": "#059669",
      "children": [
        {
          "id": "san4-b2a",
          "label_hi": "लौकिक संस्कृत में प्रायः 40 कवयित्रियों के 150 पद्य प्राप्त हैं",
          "label_en": "Around 150 verses of 40 poetesses survive in classical Sanskrit"
        },
        {
          "id": "san4-b2b",
          "label_hi": "विजयाङ्का (श्यामवर्ण): दण्डी ने उन्हें \"सर्वशुक्ला सरस्वती\" कहा! (चालुक्य रानी विजयभट्टारिका भी)",
          "label_en": "Vijyanka (dark-complexioned) hailed by Dandi as \"Sarvashukla Saraswati\""
        }
      ]
    },
    {
      "id": "san4-b3",
      "label_hi": "3. दक्षिण भारतीय व मध्यकालीन कवयित्रियाँ",
      "label_en": "3. South Indian Poetesses",
      "color": "#D97706",
      "children": [
        {
          "id": "san4-b3a",
          "label_hi": "गङ्गादेवी (14वीं शती, कम्पणराय की रानी) → महाकाव्य: \"मधुराविजयम्\"",
          "label_en": "Gangadevi (14th c., Kampana’s queen) wrote \"Madhuravijayam\""
        },
        {
          "id": "san4-b3b",
          "label_hi": "तिरुमलाम्बा (16वीं शती, अच्युतराय की रानी) → चम्पूकाव्य: \"वरदाम्बिकापरिणय\"",
          "label_en": "Tirumalamba (16th c., Achyutaraya’s queen) wrote \"Varadambikaparinaya\""
        }
      ]
    },
    {
      "id": "san4-b4",
      "label_hi": "4. आधुनिक काल की विदुषियाँ",
      "label_en": "4. Modern Women Authors",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san4-b4a",
          "label_hi": "पण्डिता क्षमाराव (1890–1953): शङ्करचरितम्, सत्याग्रहगीता, मीरालहरी, कथामुक्तावली, ग्रामज्योतिः",
          "label_en": "Pandita Kshamarava (1890–1953): Shankaracharitam, Satyagrahagita, Gramajyoti"
        },
        {
          "id": "san4-b4b",
          "label_hi": "वर्तमान काल: पुष्पा दीक्षित, वनमाला भवालकर, मिथिलेश कुमारी मिश्र आदि",
          "label_en": "Contemporary: Pushpa Dikshit, Vanamala Bhavalkar, Mithilesh Kumari Mishra"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san4-sec1",
    "order": 1,
    "heading_hi": "1. समाज रूपी गाड़ी के दो पहिए और वैदिक काल की 24 + 5 ऋषिकाएँ",
    "heading_en": "1. Two Wheels of Society’s Chariot & Vedic Women Philosophers",
    "analogy_hi": "क्या कोई बैलगाड़ी या साइकिल एक पहिए पर चल सकती है? नहीं! ठीक उसी तरह **संस्कृत साहित्य** और **समाज रूपी यान (गाड़ी)** को आगे बढ़ाने में पुरुषों के साथ-साथ स्त्रियों का भी बराबर योगदान रहा है। हजारों साल पहले **वेदों** के मन्त्र केवल ऋषियों ने नहीं, बल्कि **ऋषिकाओं** (मन्त्रदर्शिका महिलाओं) ने भी देखे और रचे थे!",
    "analogy_en": "Just as a chariot cannot run on one wheel, Sanskrit’s majestic journey rests equally on men and women. Centuries ago, Vedic hymns were composed not just by Rishis, but also by **Rishikas**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "वैदिक काल से आधुनिक युग तक संस्कृत विदुषियों की गौरव-यात्रा",
      "title_en": "Three Eras of Women Scholars in Sanskrit Literature",
      "events": [
        {
          "year": "वैदिक काल",
          "title_hi": "24 (ऋग्वेद) + 5 (अथर्ववेद) ऋषिकाएँ · मैत्रेयी · गार्गी",
          "title_en": "Vedic Rishikas, Maitreyi & Gargi",
          "detail_hi": "यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी; याज्ञवल्क्य-पत्नी मैत्रेयी व जनक सभा की गार्गी।",
          "detail_en": "24 in Rigveda, 5 in Atharvaveda; Maitreyi learned Atmatattva; Gargi shone in Janaka’s court.",
          "highlight": true
        },
        {
          "year": "8वीं–16वीं शती",
          "title_hi": "विजयाङ्का, गङ्गादेवी एवं तिरुमलाम्बा",
          "title_en": "Vijyanka, Gangadevi & Tirumalamba",
          "detail_hi": "विजयाङ्का (प्रथम कल्प), गङ्गादेवी (मधुराविजयम्), तिरुमलाम्बा (वरदाम्बिकापरिणय)।",
          "detail_en": "Vijyanka (\"Sarvashukla Saraswati\"), Gangadevi (Madhuravijayam), Tirumalamba (Champu Kavya).",
          "highlight": true
        },
        {
          "year": "1890–1953",
          "title_hi": "पण्डिता क्षमाराव (आधुनिक युग की प्रमुख लेखिका)",
          "title_en": "Pandita Kshamarava (Modern Era)",
          "detail_hi": "पिता शङ्कर पाण्डुरङ्ग पण्डित पर \"शङ्करचरितम्\" व गांधीजी से प्रभावित \"सत्याग्रहगीता\" रची।",
          "detail_en": "Wrote Shankaracharitam, Satyagrahagita (Gandhian), Miralabari, Gramajyoti."
        }
      ]
    },
    "concept_md_hi": "### वैदिक युग के प्रमुख तथ्य (पक्के ऑब्जेक्टिव प्रश्न)\n- **ऋग्वेद** में **चतुर्विंशतिः (24)** तथा **अथर्ववेद** में **पञ्च (5)** ऋषिकाओं का उल्लेख है।\n- **अथर्ववेद की 5 ऋषिकाएँ:** **यमी, अपाला, उर्वशी, इन्द्राणी** और **वागाम्भृणी**।\n- **बृहदारण्यकोपनिषद्:** महर्षि **याज्ञवल्क्य** की पत्नी **मैत्रेयी** दार्शनिक रूचि वाली (दार्शनिकरुचिमती) थीं, जिन्हें याज्ञवल्क्य ने **आत्मतत्त्व** की शिक्षा दी थी।\n- **जनक की सभा:** मिथिला के राजा जनक की सभा में **शास्त्रार्थकुशला गार्गी वाचकनवी** विराजमान रहती थीं।\n- **महाभारत** में भी जीवनपर्यन्त वेदान्त-अनुशीलन करने वाली **सुलभा** का वर्णन मिलता है।",
    "concept_md_en": "### Vedic Period Highlights\n- **Rigveda** lists **24** Rishikas; **Atharvaveda** lists **5** (*Yami, Apala, Urvashi, Indrani, Vagambhrini*).\n- **Brihadaranyaka Upanishad:** Yajnavalkya taught *Atmatattva* to his philosophically inclined wife **Maitreyi**.\n- **King Janaka’s Court (Mithila):** **Gargi Vachaknavi** stood renowned in scriptural debate; **Sulabha** appears in the Mahabharata.",
    "exam_tip_hi": "संख्या कभी न भूलें: **ऋग्वेद = 24 (चतुर्विंशतिः)** · **अथर्ववेद = 5 (पञ्च)** · **लौकिक कवयित्रियाँ = 40 (चत्वारिंशत्), पद्य = 150 (सार्धशतम्)**!",
    "exam_tip_en": "Exact numbers: **Rigveda = 24**, **Atharvaveda = 5**, **Classical poetesses = 40 (150 verses)**.",
    "glossary_terms": [
      {
        "term_hi": "चतुर्विंशतिः (च-तु-र्विं-श-तिः)",
        "term_en": "Chaturvimshatih",
        "pronunciation_hi": "चतुर्विंशतिः",
        "definition_hi": "चौबीस (24) — ऋग्वेद की ऋषिकाओं की संख्या।",
        "definition_en": "Twenty-four (24)."
      },
      {
        "term_hi": "शास्त्रार्थकुशला (शा-स्त्रा-र्थ-कु-श-ला)",
        "term_en": "Shastrarthakushala",
        "pronunciation_hi": "शास्त्रार्थकुशला",
        "definition_hi": "शास्त्रों के तर्क-वितर्क में निपुण (गार्गी)।",
        "definition_en": "Skilled in philosophical/scriptural debate."
      }
    ],
    "quick_check": {
      "q_hi": "याज्ञवल्क्य ने अपनी पत्नी मैत्रेयी को किस विषय की शिक्षा दी थी?",
      "q_en": "What subject did Yajnavalkya teach his wife Maitreyi?",
      "answer_hi": "**आत्मतत्त्व (Atmatattva)** की शिक्षा दी थी।",
      "answer_en": "He taught her **Atmatattva** (knowledge of the Self)."
    }
  },
  {
    "id": "san4-sec2",
    "order": 2,
    "heading_hi": "2. लौकिक संस्कृत: \"सर्वशुक्ला सरस्वती\" विजयाङ्का का अमर श्लोक एवं दक्षिण की विदुषियाँ",
    "heading_en": "2. Vijyanka (\"Sarvashukla Saraswati\") & South Indian Sanskrit Poetesses",
    "analogy_hi": "समाज में अक्सर गोरे रंग को सुंदर और ज्ञान का प्रतीक मान लिया जाता है, लेकिन संस्कृत के प्रसिद्ध आचार्य **दण्डी** ने जब साँवले रंग वाली कवयित्री **विजयाङ्का** की अद्भुत कविताएँ पढ़ीं, तो वे बोल उठे — *\"लोग बेकार ही सरस्वती को केवल श्वेत (गोरी) कहते हैं; नीले कमल जैसी श्यामवर्ण विजयाङ्का तो स्वयं सर्वशुक्ला सरस्वती हैं!\"*",
    "analogy_en": "When dark-complexioned poetess **Vijyanka** composed stunning Sanskrit verse, the great critic **Dandi** declared she was *Sarvashukla Saraswati* — showing genius knows zero color bias.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "लौकिक एवं आधुनिक संस्कृत लेखिकाएँ व उनकी अमर कृतियाँ (100% बोर्ड चार्ट)",
      "title_en": "Classical & Modern Women Authors & Their Masterworks",
      "headers_hi": [
        "लेखिका / कवयित्री",
        "काल / राजा / परिचय",
        "प्रमुख रचना / उपाधि"
      ],
      "headers_en": [
        "Author",
        "Era / Patron / Identity",
        "Masterwork / Title"
      ],
      "rows": [
        {
          "cells_hi": [
            "विजयाङ्का (प्रथम कल्प)",
            "श्यामवर्ण · चालुक्य रानी विजयभट्टारिका रूप में मान्य",
            "\"सर्वशुक्ला सरस्वती\" (दण्डी द्वारा प्रशंसित)"
          ],
          "cells_en": [
            "Vijyanka",
            "Dark-hued; linked with Chalukya Queen Vijayabhattarika",
            "\"Sarvashukla Saraswati\" by Dandi"
          ]
        },
        {
          "cells_hi": [
            "गङ्गादेवी",
            "14वीं शती · कम्पणराय (विजयनगर) की रानी",
            "महाकाव्य: मधुराविजयम् (Madhuravijayam)"
          ],
          "cells_en": [
            "Gangadevi",
            "14th c., Queen of Kampanaraya",
            "Madhuravijayam (Epic)"
          ]
        },
        {
          "cells_hi": [
            "तिरुमलाम्बा",
            "16वीं शती · अच्युतराय की रानी",
            "चम्पूकाव्य: वरदाम्बिकापरिणय"
          ],
          "cells_en": [
            "Tirumalamba",
            "16th c., Queen of Achyutaraya",
            "Varadambikaparinaya (Champu)"
          ]
        },
        {
          "cells_hi": [
            "पण्डिता क्षमाराव",
            "आधुनिक काल (1890–1953) · पिता: शङ्कर पाण्डुरङ्ग",
            "शङ्करचरितम्, सत्याग्रहगीता, मीरालहरी, ग्रामज्योतिः"
          ],
          "cells_en": [
            "Pandita Kshamarava",
            "Modern (1890–1953)",
            "Shankaracharitam, Satyagrahagita, Gramajyoti"
          ]
        }
      ]
    },
    "concept_md_hi": "### विजयाङ्का-प्रशस्ति का प्रसिद्ध श्लोक\n> **नीलोत्पलदलश्यामां विजयाङ्कामजानता।**\n> **वृथैव दण्डिना प्रोक्ता सर्वशुक्ला सरस्वती।।**\n- **पदच्छेद:** **नीलोत्पल-दल-श्यामाम्** **विजयाङ्काम् + अजानता**। **वृथा + एव** दण्डिना प्रोक्ता **सर्व-शुक्ला** सरस्वती।\n- **अन्वय:** नीलोत्पलदलश्यामां विजयाङ्काम् अजानता दण्डिना सरस्वती वृथा एव सर्वशुक्ला प्रोक्ता।\n- **भावार्थ:** नीले कमल की पंखुड़ी के समान श्यामवर्ण वाली कवयित्री **विजयाङ्का** की काव्य-प्रतिभा को न जानते हुए ही आचार्य **दण्डी** ने सरस्वती को व्यर्थ ही \"पूरी तरह सफ़ेद (सर्वशुक्ला)\" कह दिया — अर्थात् विजयाङ्का स्वयं सरस्वती का स्वरूप हैं!\n\n### अन्य लौकिक कवयित्रियाँ\n- विजयाङ्का का समय **अष्टम शतक (8वीं सदी)** अनुमानित है और अनेक विद्वान् उन्हें चालुक्यवंशीय राजा चन्द्रादित्य की रानी **विजयभट्टारिका** ही मानते हैं।\n- इनके अतिरिक्त **शीला भट्टारिका, देवकुमारिका, रामभद्राम्बा** आदि दक्षिण भारतीय संस्कृत लेखिकाओं के पद्य अत्यन्त प्रसिद्ध हैं।",
    "concept_md_en": "### The Immortal Verse on Vijyanka\n- *Nilotpaladalashyamam Vijyankamajanata. Vrithaiva Dandina prokta sarvashukla Sarasvati.* — Knowing **Vijyanka** (hued like a blue lotus petal), Dandi praised her brilliance as **Sarvashukla Saraswati**.\n- Scholars often identify her with Queen **Vijayabhattarika** of Chalukya king Chandraditya (8th century CE).\n- Other famed South Indian Sanskrit poetesses include **Shila Bhattarika, Devakumarika, and Rambhadramba**.",
    "exam_tip_hi": "अति-प्रचलित PYQ: (1) **\"सर्वशुक्ला सरस्वती\"** किसने किसको कहा? → **दण्डी** ने **विजयाङ्का** को! (2) **\"मधुराविजयम्\"** किसकी रचना है? → **गङ्गादेवी**!",
    "exam_tip_en": "High-yield MCQs: **Dandi** called **Vijyanka** *Sarvashukla Saraswati*; **Gangadevi** wrote *Madhuravijayam*.",
    "glossary_terms": [
      {
        "term_hi": "नीलोत्पलदलश्यामा (नी-लो-त्प-ल-द-ल-श्या-मा)",
        "term_en": "Nilotpaladalashyama",
        "pronunciation_hi": "नीलोत्पलदलश्यामा",
        "definition_hi": "नीले कमल (नील + उत्पल) की पंखुड़ी जैसी श्यामवर्ण वाली (विजयाङ्का)।",
        "definition_en": "Dark-complexioned like a blue lotus petal."
      },
      {
        "term_hi": "चम्पूकाव्यम् (च-म्पू-का-व्य-म्)",
        "term_en": "Champu Kavyam",
        "pronunciation_hi": "चम्पूकाव्यम्",
        "definition_hi": "गद्य और पद्य दोनों के मिश्रण से बना संस्कृत काव्य (जैसे वरदाम्बिकापरिणय)।",
        "definition_en": "Literary composition blending prose and verse."
      }
    ],
    "quick_check": {
      "q_hi": "कम्पणराय की रानी कौन थीं और उन्होंने किस महाकाव्य की रचना की?",
      "q_en": "Who was Kampanaraya’s queen, and which epic did she compose?",
      "answer_hi": "**गङ्गादेवी** (14वीं शती), जिन्होंने अपने स्वामी के मधुरै विजय पर **\"मधुराविजयम्\"** महाकाव्य रचा।",
      "answer_en": "**Gangadevi** (14th century), who composed the epic **Madhuravijayam**."
    }
  },
  {
    "id": "san4-sec3",
    "order": 3,
    "heading_hi": "3. आधुनिक काल की सिरमौर: पण्डिता क्षमाराव एवं समकालीन कवयित्रियाँ",
    "heading_en": "3. Modern Giant Pandita Kshamarava & Contemporary Writers",
    "analogy_hi": "संस्कृत केवल प्राचीन काल की भाषा नहीं है — 20वीं सदी में जब महात्मा गांधी देश की आज़ादी के लिए **सत्याग्रह** कर रहे थे, तब **पण्डिता क्षमाराव** ने आधुनिक संस्कृत में **\"सत्याग्रहगीता\"** और **\"ग्रामज्योतिः\"** जैसे अद्भुत ग्रन्थ लिख दिए!",
    "analogy_en": "Sanskrit thrived right into India’s freedom movement: **Pandita Kshamarava** (1890–1953) turned Mahatma Gandhi’s nonviolent struggle into Sanskrit literature with **Satyagrahagita**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पण्डिता क्षमाराव (1890–1953) की प्रमुख आधुनिक संस्कृत कृतियाँ",
      "title_en": "Major Modern Sanskrit Works of Pandita Kshamarava",
      "direction": "LR",
      "steps": [
        {
          "id": "pk-1",
          "label_hi": "शङ्करचरितम्",
          "label_en": "Shankaracharitam",
          "detail_hi": "अपने पिता पण्डित शङ्कर पाण्डुरङ्ग का जीवन-चरित",
          "detail_en": "Biography of her father Pandita Shankara Panduranga",
          "accent": "indigo"
        },
        {
          "id": "pk-2",
          "label_hi": "सत्याग्रहगीता",
          "label_en": "Satyagrahagita",
          "detail_hi": "गांधी दर्शन (सत्याग्रह) से प्रभावित आधुनिक महाकाव्य",
          "detail_en": "Inspired by Mahatma Gandhi’s Satyagraha",
          "accent": "amber"
        },
        {
          "id": "pk-3",
          "label_hi": "मीरालहरी व कथामुक्तावली",
          "label_en": "Miralabari & Kathamuktavali",
          "detail_hi": "भक्ति काव्य एवं लघु-कथा संग्रह",
          "detail_en": "Devotional lyric & short story anthology",
          "accent": "emerald"
        },
        {
          "id": "pk-4",
          "label_hi": "ग्रामज्योतिः व विचित्रपरिषद्यात्रा",
          "label_en": "Gramajyoti & Vichitraparishadyatra",
          "detail_hi": "विविध गद्य-पद्य आधुनिक रचनाएँ",
          "detail_en": "Modern social and travel-inspired works",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "pk-1",
          "to": "pk-2",
          "label_hi": "गांधी प्रभाव",
          "label_en": "Gandhian era"
        },
        {
          "from": "pk-2",
          "to": "pk-3",
          "label_hi": "काव्य-कथा",
          "label_en": "Poetry & prose"
        },
        {
          "from": "pk-3",
          "to": "pk-4",
          "label_hi": "ग्रामोत्थान",
          "label_en": "Social vision"
        }
      ]
    },
    "concept_md_hi": "### आधुनिक काल एवं समकालीन लेखिकाएँ\n- **पण्डिता क्षमाराव (1890–1953 ई.):** आधुनिक संस्कृत साहित्य की सर्वाधिक प्रसिद्ध लेखिका हैं। इन्होंने अपने पिता **शङ्कर पाण्डुरङ्ग पण्डित** (महान विद्वान्) के जीवन पर **शङ्करचरितम्** लिखा।\n- **गांधी-दर्शन का प्रभाव:** गांधीजी के सत्याग्रह से प्रभावित होकर उन्होंने **सत्याग्रहगीता, मीरालहरी, कथामुक्तावली, विचित्रपरिषद्यात्रा** तथा **ग्रामज्योतिः** अनेक गद्य-पद्य ग्रन्थों की रचना की।\n- **वर्तमान समय में कार्यरत प्रमुख लेखिकाएँ:** **पुष्पा दीक्षित, वनमाला भवालकर, मिथिलेश कुमारी मिश्र** आदि निरंतर संस्कृत साहित्य-भण्डार को समृद्ध कर रही हैं।",
    "concept_md_en": "### Modern & Contemporary Sanskrit Women Authors\n- **Pandita Kshamarava (1890–1953):** Honored her scholar father with *Shankaracharitam* and composed Gandhian works (*Satyagrahagita*, *Miralabari*, *Kathamuktavali*, *Vichitraparishadyatra*, *Gramajyoti*).\n- **Contemporary Writers:** *Pushpa Dikshit, Vanamala Bhavalkar,* and *Mithilesh Kumari Mishra* actively enrich Sanskrit today.",
    "exam_tip_hi": "बोर्ड का खास प्रश्न: **गांधी दर्शन से प्रभावित** होकर किसने **\"सत्याग्रहगीता\"** लिखी? → **पण्डिता क्षमाराव**!",
    "exam_tip_en": "Topper MCQ: *Satyagrahagita* (inspired by Gandhi’s philosophy) was authored by **Pandita Kshamarava**.",
    "glossary_terms": [
      {
        "term_hi": "गार्गी वाचकनवी (गा-र्गी वा-च-क-न-वी)",
        "term_en": "Gargi Vachaknavi",
        "pronunciation_hi": "गार्गी वाचकनवी",
        "definition_hi": "राजा जनक की सभा में शास्त्रार्थ करने वाली प्रसिद्ध वैदिक विदुषी।",
        "definition_en": "Famous Vedic philosopher who debated at King Janaka’s court."
      },
      {
        "term_hi": "परिमितम् (प-रि-मि-तम्)",
        "term_en": "Parimitam",
        "pronunciation_hi": "परिमितम्",
        "definition_hi": "सीमित मात्रा में (कवयित्रियों की तुलना में समकालीन लेखन अब व्यापक है)।",
        "definition_en": "Measured / limited."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक संस्कृत लेखिकाओं में कौन सबसे अधिक प्रसिद्ध हैं और \"शङ्करचरितम्\" किसने लिखा?",
      "q_en": "Who is the most celebrated modern woman Sanskrit author and composer of Shankaracharitam?",
      "answer_hi": "**पण्डिता क्षमाराव (1890–1953)** — इन्होंने अपने पिता के जीवन पर \"शङ्करचरितम्\" लिखा।",
      "answer_en": "**Pandita Kshamarava (1890–1953)**."
    }
  },
  {
    "id": "san4-sec4",
    "order": 4,
    "heading_hi": "4. पाठगत संधि-समास व बिहार बोर्ड लेखन अभ्यास",
    "heading_en": "4. Key Sandhi, Samasa & BSEB Exam Answers",
    "analogy_hi": "इस अध्याय में बहुत सारे संयुक्त नाम हैं — जैसे **नीलोत्पलदलश्यामा**, **चन्द्रादित्यस्य**, **सार्धशतम्**। जब आप इन्हें तोड़कर पढ़ेंगे, तो एक बार में ही याद हो जाएँगे!",
    "analogy_en": "Breaking long Sanskrit compound names into smaller meaningful parts turns memorization into effortless logic.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संस्कृतसाहित्ये लेखिकाः के प्रमुख व्याकरण पद",
      "title_en": "Sandhi & Samasa from Chapter 4",
      "headers_hi": [
        "शब्द",
        "विच्छेद / विग्रह",
        "व्याकरण भेद"
      ],
      "headers_en": [
        "Term",
        "Breakdown",
        "Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "लेखिकाः",
            "लेखक + टाप् (इकादेश) + प्रथमा बहुवचन",
            "स्त्री प्रत्यय (लौकिक पाठ शीर्षक)"
          ],
          "cells_en": [
            "Lekhikah",
            "Lekhaka + Tap (ika)",
            "Feminine suffix plural"
          ]
        },
        {
          "cells_hi": [
            "सार्धशतम्",
            "स + अर्ध + शतम् (150)",
            "दीर्घ स्वर संधि (डेढ़ सौ पद्य)"
          ],
          "cells_en": [
            "Sardhashatam",
            "Sa + ardha + shatam",
            "Dirgha Sandhi (150)"
          ]
        },
        {
          "cells_hi": [
            "विजयाङ्कामजानता",
            "विजयाङ्काम् + अजानता",
            "संयोग (अजानता = न जानते हुए)"
          ],
          "cells_en": [
            "Vijyankamajanata",
            "Vijyankam + ajanata",
            "Word junction"
          ]
        },
        {
          "cells_hi": [
            "शङ्करचरितम्",
            "शङ्करस्य चरितम्",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Shankaracharitam",
            "Shankarasya charitam",
            "Shashthi Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुख्य बोर्ड टिप्पणियाँ\n- **दक्षिण भारतीय नाम कभी न उलझाएँ:**\n  1. **विजयाङ्का** ≈ विजयभट्टारिका (चन्द्रादित्य की रानी, 8वीं सदी)\n  2. **गङ्गादेवी** = कम्पणराय की रानी → *मधुराविजयम्*\n  3. **तिरुमलाम्बा** = अच्युतराय की रानी → *वरदाम्बिकापरिणय*\n- **सफलता सूत्र:** *\"समाजस्य यानं पुरुषैः नारीभिश्च चलति\"* — समाज की गाड़ी पुरुषों और नारियों दोनों के सहयोग से चलती है।",
    "concept_md_en": "### Never Confuse These 3 Royal Queens\n- **Vijayabhattarika** -> Chandraditya’s queen (linked with Vijyanka).\n- **Gangadevi** -> Kampanaraya’s queen (*Madhuravijayam*).\n- **Tirumalamba** -> Achyutaraya’s queen (*Varadambikaparinaya*).",
    "exam_tip_hi": "संस्कृत में **\"सरस्वतीकुलगृहम्\"** पाटलिपुत्र है (पाठ 2), और **\"सर्वशुक्ला सरस्वती\"** विजयाङ्का हैं (पाठ 4) — दोनों को अलग रखें!",
    "exam_tip_en": "Avoid confusion: *Sarasvatikulagriham* = Pataliputra (Ch 2); *Sarvashukla Saraswati* = Vijyanka (Ch 4)!",
    "glossary_terms": [
      {
        "term_hi": "विपुला (वि-पु-ला)",
        "term_en": "Vipula",
        "pronunciation_hi": "विपुला",
        "definition_hi": "विशाल / अत्यंत विस्तृत (विपुलं संस्कृतसाहित्यम्)।",
        "definition_en": "Vast / expansive."
      },
      {
        "term_hi": "ऋषिकाः (ऋ-षि-काः)",
        "term_en": "Rishikah",
        "pronunciation_hi": "ऋषिकाः",
        "definition_hi": "वेदमन्त्रों का दर्शन करने वाली स्त्रियाँ (महिला ऋषि)।",
        "definition_en": "Female Vedic seers / sages."
      }
    ],
    "quick_check": {
      "q_hi": "लौकिक संस्कृत साहित्य में लगभग कितनी कवयित्रियों के कितने पद्य मिलते हैं?",
      "q_en": "Roughly how many poetesses and verses are found in classical Sanskrit?",
      "answer_hi": "लगभग **40 (चत्वारिंशत्)** कवयित्रियों के **150 (सार्धशतम्)** पद्य स्फुट रूप से मिलते हैं।",
      "answer_en": "About **40** poetesses and **150** scattered verses."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "वैदिक संख्या",
      "fact_hi": "ऋग्वेद = 24 ऋषिकाएँ | अथर्ववेद = 5 ऋषिकाएँ (यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी)।",
      "fact_en": "Rigveda = 24; Atharvaveda = 5 Rishikas."
    },
    {
      "tag": "उपनिषद् व सभा",
      "fact_hi": "याज्ञवल्क्य की पत्नी मैत्रेयी (आत्मतत्त्व); जनक की सभा में शास्त्रार्थकुशला गार्गी।",
      "fact_en": "Maitreyi (Atmatattva); Gargi at Janaka’s court."
    },
    {
      "tag": "विजयाङ्का",
      "fact_hi": "प्रथम कल्प, नीलोत्पलदलश्यामा; दण्डी द्वारा \"सर्वशुक्ला सरस्वती\" (अष्टम शतक)।",
      "fact_en": "Vijyanka called Sarvashukla Saraswati by Dandi."
    },
    {
      "tag": "दक्षिण भारत",
      "fact_hi": "गङ्गादेवी (मधुराविजयम्) | तिरुमलाम्बा (वरदाम्बिकापरिणय चम्पूकाव्य)।",
      "fact_en": "Gangadevi (Madhuravijayam) | Tirumalamba (Varadambikaparinaya)."
    },
    {
      "tag": "आधुनिक विदुषी",
      "fact_hi": "पण्डिता क्षमाराव (1890–1953) — शङ्करचरितम्, सत्याग्रहगीता, मीरालहरी, ग्रामज्योतिः।",
      "fact_en": "Pandita Kshamarava: Shankaracharitam, Satyagrahagita."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"वरदाम्बिकापरिणय\" को गङ्गादेवी की रचना लिख देना।",
      "mistake_en": "Attributing Varadambikaparinaya to Gangadevi.",
      "fix_hi": "गङ्गादेवी = **मधुराविजयम्** (14वीं शती); तिरुमलाम्बा = **वरदाम्बिकापरिणय** (16वीं शती, चम्पूकाव्य)।",
      "fix_en": "Gangadevi -> Madhuravijayam; Tirumalamba -> Varadambikaparinaya."
    },
    {
      "mistake_hi": "अथर्ववेद में 24 और ऋग्वेद में 5 ऋषिकाएँ उलटा लिख देना।",
      "mistake_en": "Reversing 24 and 5 across Rigveda and Atharvaveda.",
      "fix_hi": "बड़ा वेद **ऋग्वेद = 24**; **अथर्ववेद = 5** ऋषिकाएँ!",
      "fix_en": "Rigveda = 24; Atharvaveda = 5."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "दण्डी ने विजयाङ्का को सर्वशुक्ला सरस्वती क्यों कहा",
      "topic_en": "Why Dandi Praised Vijyanka",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "वैदिक काल की ऋषिकाएँ एवं पण्डिता क्षमाराव का योगदान",
      "topic_en": "Vedic Rishikas & Pandita Kshamarava",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch4',
  2,
  'छात्र वैदिक, लौकिक और आधुनिक काल की प्रमुख संस्कृत लेखिकाओं एवं उनकी रचनाओं की कालक्रम सारणी बनाकर बोर्ड के उत्तर लिख सकेंगे।',
  'Students will classify Vedic, Classical, and Modern women Sanskrit authors with their key works and answer BSEB 2M/5M questions.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "दो पहियों का दृष्टांत, वैदिक ऋषिकाएँ और मैत्रेयी-गार्गी संवाद",
    "phase_en": "Chariot Wheel Analogy, Vedic Rishikas & Maitreyi-Gargi",
    "teacher_action_hi": "बोर्ड पर समाज रूपी रथ के दो पहिए (पुरुष व नारी) बनाकर पाठ आरम्भ करें। ऋग्वेद (24) और अथर्ववेद की 5 ऋषिकाओं के नाम उच्चारण सहित पढ़वाएँ। याज्ञवल्क्य-मैत्रेयी तथा जनक-गार्गी का प्रसंग रोचक ढंग से सुनाएँ।",
    "teacher_action_en": "Begin by drawing two wheels of a chariot (men and women). Drill the Vedic numbers (24 & 5) and narrate Maitreyi and Gargi’s philosophical legacy.",
    "student_check_hi": "पूछें: \"बृहदारण्यकोपनिषद् में मैत्रेयी को क्या शिक्षा मिली?\" (आत्मतत्त्व)।",
    "student_check_en": "Ask what Yajnavalkya taught Maitreyi (Atmatattva)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विजयाङ्का श्लोक वाचन, दक्षिण भारतीय व आधुनिक लेखिका सारणी",
    "phase_en": "Vijyanka Verse Chanting, Royal Poetesses & Modern Chart",
    "teacher_action_hi": "\"नीलोत्पलदलश्यामां विजयाङ्कामजानता...\" श्लोक का शुद्ध वाचन कर दण्डी का प्रशंसा-भाव समझाएँ। गङ्गादेवी, तिरुमलाम्बा और पण्डिता क्षमाराव की रचनाओं का मिलान-अभ्यास कराएँ।",
    "teacher_action_en": "Chant the Vijyanka verse and teach the comparison table of Gangadevi, Tirumalamba, and Pandita Kshamarava.",
    "student_check_hi": "कक्षा से 3-ग्रन्थ मिलान कराएँ: मधुराविजयम्, वरदाम्बिकापरिणय, सत्याग्रहगीता।",
    "student_check_en": "Have students match the 3 works to their exact authors."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड लेखिका व कृति सारणी",
    "heading_en": "Blackboard Women Authors Matrix",
    "points_hi": [
      "ऋग्वेद: 24 ऋषिकाएँ | अथर्ववेद: 5 (यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी)",
      "मैत्रेयी (याज्ञवल्क्य-पत्नी, आत्मतत्त्व) | गार्गी (जनक सभा, शास्त्रार्थकुशला)",
      "विजयाङ्का (8वीं सदी) = सर्वशुक्ला सरस्वती (दण्डी) | गङ्गादेवी = मधुराविजयम्",
      "तिरुमलाम्बा = वरदाम्बिकापरिणय | पण्डिता क्षमाराव (1890-1953) = शङ्करचरितम्, सत्याग्रहगीता"
    ],
    "points_en": [
      "Rigveda: 24 | Atharvaveda: 5 Rishikas",
      "Maitreyi (Atmatattva) | Gargi (Janaka court)",
      "Vijyanka -> Sarvashukla Saraswati | Gangadevi -> Madhuravijayam",
      "Tirumalamba -> Varadambikaparinaya | Kshamarava -> Satyagrahagita"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "तीन युगों के नाम-जोड़ खेल (वैदिक, लौकिक, आधुनिक)",
    "title_en": "Three Eras Rapid Author-Work Quiz",
    "materials_hi": "ब्लैकबोर्ड पर तीन कॉलम: वैदिक, लौकिक, आधुनिक",
    "materials_en": "Three era columns on the chalkboard",
    "steps_hi": "शिक्षक किसी विदुषी या पुस्तक का नाम बोलें और छात्राएँ/छात्र आगे आकर उसे सही युग के कॉलम में जोड़ें।",
    "steps_en": "Students place each author or book under the Vedic, Classical, or Modern column."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अथर्ववेद की 5 ऋषिकाओं और पण्डिता क्षमाराव की 4 रचनाओं के नाम संस्कृत में लिखें।",
    "task_en": "Write the 5 Atharvavedic Rishikas and 4 works of Pandita Kshamarava."
  },
  {
    "level": "BOARD",
    "task_hi": "\"संस्कृतसाहित्ये लेखिकाः\" पाठ में वर्णित 4 प्रमुख कवयित्रियों व उनकी रचनाओं का तालिकाबद्ध उत्तर लिखें।",
    "task_en": "Tabulate 4 prominent Sanskrit women authors and their works."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "प्राचीन काल से आज तक समाज व साहित्य में नारियों के योगदान पर 6 वाक्यों का विचार लिखें।",
    "task_en": "Write 6 thoughtful sentences on women’s role in literature from Vedic times to today."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि विजयाङ्का ने स्वयं \"नीलोत्पलदलश्यामां...\" श्लोक लिखा और दण्डी उनकी शिष्या थीं।",
    "misconception_en": "Students misunderstand who praised whom in the Vijyanka verse.",
    "correction_hi": "स्पष्ट बताएँ: आचार्य **दण्डी** ने सरस्वती को सर्वशुक्ला कहा था, जिसके सन्दर्भ में श्यामवर्ण कवयित्री **विजयाङ्का** को ही *सर्वशुक्ला सरस्वती* कहा गया।",
    "correction_en": "Clarify: Vijyanka’s poetic brilliance earned her Dandi’s title \"Sarvashukla Saraswati\" despite her dark complexion."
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
    '10000008-0004-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'वैदिक संख्याएँ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'ऋग्वेद व अथर्ववेद की ऋषिकाएँ और लौकिक कवयित्रियों की संख्या बताएँ।',
    'State the number of Rigvedic Rishikas, Atharvavedic Rishikas, and classical poetesses.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ऋग्वेद, अथर्ववेद और लौकिक संस्कृत साहित्य में महिलाओं की ठीक-ठीक संख्या क्या है?",
  "front_en": "Recall the exact numbers of female seers/poetesses in Rigveda, Atharvaveda & Classical Sanskrit.",
  "back_hi": "ऋग्वेद: 24 (चतुर्विंशतिः) · अथर्ववेद: 5 (यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी) · लौकिक संस्कृत: 40 कवयित्रियाँ (150 पद्य)।",
  "back_en": "Rigveda: 24 · Atharvaveda: 5 · Classical Sanskrit: 40 poetesses (150 verses).",
  "pronunciation_hi": "च-तु-र्विं-श-तिः (24) · प-ञ्च (5) · च-त्वा-रिं-श-त् (40)",
  "mnemonic_hi": "24 → 5 → 40 (150 पद्य)!",
  "mnemonic_en": "Anchor numbers: 24 -> 5 -> 40 (150 verses)!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'रचना और लेखिका', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'मधुराविजयम्, वरदाम्बिकापरिणय और सत्याग्रहगीता किसकी रचनाएँ हैं?',
    'Who wrote Madhuravijayam, Varadambikaparinaya, and Satyagrahagita?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "तीनों प्रमुख कृतियों के लेखिका-नाम बताएँ: मधुराविजयम् · वरदाम्बिकापरिणय · सत्याग्रहगीता।",
  "front_en": "Name the authors of Madhuravijayam, Varadambikaparinaya, and Satyagrahagita.",
  "back_hi": "मधुराविजयम् = गङ्गादेवी · वरदाम्बिकापरिणय = तिरुमलाम्बा · सत्याग्रहगीता = पण्डिता क्षमाराव।",
  "back_en": "Madhuravijayam = Gangadevi · Varadambikaparinaya = Tirumalamba · Satyagrahagita = Pandita Kshamarava.",
  "pronunciation_hi": "म-धु-रा-वि-ज-यम् · व-र-दा-म्बि-का-प-रि-ण-य · स-त्या-ग्र-ह-गी-ता",
  "mnemonic_hi": "गं-म (गङ्गादेवी-मधुरा), ति-व (तिरुमलाम्बा-वरदाम्बिका), क्ष-स (क्षमाराव-सत्याग्रह)!",
  "mnemonic_en": "Pairs: Ganga-Madhura, Tiruma-Varadambika, Kshama-Satyagraha!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'लेखिका व कृति मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की संस्कृत विदुषी को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each Sanskrit scholar in Column A with her correct distinction in Column B:',
    NULL, NULL,
    'गार्गी, मैत्रेयी, विजयाङ्का और क्षमाराव को पहचानें।', 'Connect Gargi, Maitreyi, Vijyanka, and Pandita Kshamarava.',
    'मैत्रेयी = आत्मतत्त्व (याज्ञवल्क्य-पत्नी), गार्गी = जनक सभा, विजयाङ्का = सर्वशुक्ला सरस्वती, क्षमाराव = आधुनिक (शङ्करचरितम्)।', 'All 4 match their classical/modern textbook credentials.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "विदुषियों का सही मिलान करें",
  "instruction_en": "Match the Sanskrit women scholars",
  "pairs": [
    {
      "id": "s4-m1",
      "left_hi": "मैत्रेयी",
      "left_en": "Maitreyi",
      "right_hi": "याज्ञवल्क्य से आत्मतत्त्व की शिक्षा प्राप्त की",
      "right_en": "Taught Atmatattva by Yajnavalkya"
    },
    {
      "id": "s4-m2",
      "left_hi": "गार्गी वाचकनवी",
      "left_en": "Gargi Vachaknavi",
      "right_hi": "राजा जनक की सभा में शास्त्रार्थकुशला",
      "right_en": "Renowned debater in King Janaka’s court"
    },
    {
      "id": "s4-m3",
      "left_hi": "विजयाङ्का",
      "left_en": "Vijyanka",
      "right_hi": "दण्डी द्वारा \"सर्वशुक्ला सरस्वती\" उपाधि",
      "right_en": "Titled Sarvashukla Saraswati by Dandi"
    },
    {
      "id": "s4-m4",
      "left_hi": "पण्डिता क्षमाराव",
      "left_en": "Pandita Kshamarava",
      "right_hi": "आधुनिक लेखिका (शङ्करचरितम् व सत्याग्रहगीता)",
      "right_en": "Modern author of Satyagrahagita"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'संस्कृत वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'सही संस्कृत वाक्य बनाएँ: "समाज की गाड़ी पुरुषों और स्त्रियों से चलती है।"',
    'Assemble the opening maxim: "The chariot of society moves with both men and women."',
    NULL, NULL,
    '"समाजस्य यानं" के बाद "पुरुषैः नारीभिश्च" और अंत में "चलति" रखें।', 'Follow "समाजस्य यानं" with "पुरुषैः नारीभिश्च चलति".',
    'पाठ का मूल सूत्र: "समाजस्य यानं पुरुषैः नारीभिश्च चलति"।', 'Exact textbook sentence: "समाजस्य यानं पुरुषैः नारीभिश्च चलति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समाज रूपी गाड़ी पुरुषों और स्त्रियों दोनों से चलती है।",
  "prompt_en": "Build the opening metaphor from Chapter 4",
  "grammar_formula": "षष्ठी (समाजस्य) + कर्ता (यानम्) + तृतीया (पुरुषैः नारीभिश्च) + क्रिया (चलति)",
  "tokens": [
    "समाजस्य",
    "यानं",
    "पुरुषैः",
    "नारीभिश्च",
    "चलति"
  ],
  "distractors": [
    "पुरुषाः",
    "चलन्ति"
  ],
  "correct_sentence": "समाजस्य यानं पुरुषैः नारीभिश्च चलति",
  "pronunciation_hi": "स-मा-ज-स्य या-नं पु-रु-षैः ना-री-भि-श्च च-ल-ति"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'संस्कृत श्लोकांश 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'संस्कृत वाक्य सजाएँ: "राजा जनक की सभा में शास्त्रार्थकुशल गार्गी रहती थीं।"',
    'Arrange the Sanskrit line about Gargi at King Janaka’s assembly:',
    NULL, NULL,
    '"जनकस्य सभायां" (सप्तमी) के साथ "शास्त्रार्थकुशला गार्गी वाचकनवी तिष्ठति स्म"।', 'Place "जनकस्य सभायां शास्त्रार्थकुशला गार्गी वाचकनवी तिष्ठति स्म".',
    'सही वाक्य: "जनकस्य सभायां शास्त्रार्थकुशला गार्गी वाचकनवी तिष्ठति स्म"।', 'Exact line: "जनकस्य सभायां शास्त्रार्थकुशला गार्गी वाचकनवी तिष्ठति स्म".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "राजा जनक की सभा में शास्त्रार्थकुशल गार्गी वाचकनवी रहती थीं।",
  "prompt_en": "Build the classical line honoring Gargi at King Janaka’s court",
  "grammar_formula": "षष्ठी (जनकस्य) + सप्तमी (सभायाम्) + विशेषण + कर्ता + भूतकाल (तिष्ठति स्म)",
  "tokens": [
    "जनकस्य",
    "सभायां",
    "शास्त्रार्थकुशला",
    "गार्गी",
    "वाचकनवी",
    "तिष्ठति",
    "स्म"
  ],
  "distractors": [
    "गृहे",
    "गच्छति"
  ],
  "correct_sentence": "जनकस्य सभायां शास्त्रार्थकुशला गार्गी वाचकनवी तिष्ठति स्म",
  "pronunciation_hi": "ज-न-क-स्य स-भा-यां शा-स्त्रा-र्थ-कु-श-ला गा-र्गी वा-च-क-न-वी ति-ष्ठ-ति स्म"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'कालक्रम पहचान लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'आधुनिक संस्कृत लेखिका "पण्डिता क्षमाराव" से जुड़ा पूर्णतः सत्य परिचय विकल्प चुनें:',
    'Choose the 100% accurate scholarly profile of Pandita Kshamarava:',
    NULL, NULL,
    'उनके जीवनकाल (1890–1953), पिता और गांधी-दर्शन से प्रभावित रचना को देखें।', 'Verify her lifespan, father’s biography, and Satyagraha-inspired work.',
    'पण्डिता क्षमाराव (1890–1953) ने पिता पर शङ्करचरितम् तथा गांधीजी से प्रभावित होकर सत्याग्रहगीता, मीरालहरी, कथामुक्तावली व ग्रामज्योतिः लिखे।', 'Pandita Kshamarava (1890–1953) authored Shankaracharitam and Satyagrahagita.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "लेखिका प्रोफ़ाइल जाँच: आधुनिक काल की पण्डिता क्षमाराव",
  "scene_title_en": "Author Profile Audit: Pandita Kshamarava",
  "prompt_hi": "पण्डिता क्षमाराव (1890–1953) के विषय में कौन-सा विवरण पूर्णतः शुद्ध है?",
  "prompt_en": "Select the completely accurate biography of Pandita Kshamarava:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "वे 14वीं सदी में विजयनगर के राजा कम्पणराय की रानी थीं और मधुराविजयम् लिखी।",
      "label_en": "She was 14th-century queen of Kampanaraya and wrote Madhuravijayam."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "वे चालुक्य राजा चन्द्रादित्य की पत्नी थीं जिन्हें दण्डी ने सर्वशुक्ला सरस्वती कहा।",
      "label_en": "She was Chandraditya’s Chalukya queen praised by Dandi."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "वे वैदिक काल की ऋषिका थीं जिन्होंने अथर्ववेद के 5 मन्त्रों का दर्शन किया।",
      "label_en": "She was a Vedic Rishika in Atharvaveda."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "उन्होंने अपने पिता पर \"शङ्करचरितम्\" तथा गांधीजी से प्रभावित होकर \"सत्याग्रहगीता\", \"मीरालहरी\" और \"ग्रामज्योतिः\" रचे।",
      "label_en": "She authored Shankaracharitam on her father, plus Satyagrahagita, Miralabari, and Gramajyoti."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'विजयाङ्का उपाधि MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'आचार्य दण्डी ने "सर्वशुक्ला सरस्वती" किसे कहा है?',
    'Whom did Acharya Dandi call "Sarvashukla Saraswati"?',
    $json$[{"key":"A","text_hi":"मैत्रेयी को","text_en":"Maitreyi"},{"key":"B","text_hi":"गार्गी को","text_en":"Gargi"},{"key":"C","text_hi":"विजयाङ्का को","text_en":"Vijyanka"},{"key":"D","text_hi":"गङ्गादेवी को","text_en":"Gangadevi"}]$json$::jsonb, 'C',
    'श्यामवर्ण होते हुए भी अद्भुत काव्य-प्रतिभा की धनी प्रथम कल्प कवयित्री।', 'The dark-complexioned poetess of Nilotpaladalashyamam fame.',
    'श्यामवर्ण की होने पर भी अद्वितीय काव्य-प्रतिभा के कारण दण्डी ने विजयाङ्का को "सर्वशुक्ला सरस्वती" कहा।', 'Dandi hailed Vijyanka as Sarvashukla Saraswati.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'वैदिक संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'अथर्ववेद में कितनी ऋषिकाओं का उल्लेख मिलता है?',
    'How many Rishikas are mentioned in the Atharvaveda?',
    $json$[{"key":"A","text_hi":"5 (पञ्च)","text_en":"5 (Pancha)"},{"key":"B","text_hi":"24 (चतुर्विंशतिः)","text_en":"24"},{"key":"C","text_hi":"10","text_en":"10"},{"key":"D","text_hi":"40","text_en":"40"}]$json$::jsonb, 'A',
    'यमी, अपाला, उर्वशी, इन्द्राणी और वागाम्भृणी — गिनिए!', 'Count Yami, Apala, Urvashi, Indrani, Vagambhrini.',
    'अथर्ववेद में पञ्च (5) तथा ऋग्वेद में चतुर्विंशतिः (24) ऋषिकाओं का उल्लेख है।', 'Atharvaveda lists 5 Rishikas (while Rigveda lists 24).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'जनक सभा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'राजा जनक की सभा में शास्त्रार्थ में निपुण कौन विदुषी रहती थीं?',
    'Which woman scholar skilled in philosophical debate adorned King Janaka’s court?',
    $json$[{"key":"A","text_hi":"मैत्रेयी","text_en":"Maitreyi"},{"key":"B","text_hi":"गार्गी","text_en":"Gargi"},{"key":"C","text_hi":"सुलभा","text_en":"Sulabha"},{"key":"D","text_hi":"अपाला","text_en":"Apala"}]$json$::jsonb, 'B',
    '"जनकस्य सभायां शास्त्रार्थकुशला _____ वाचकनवी तिष्ठति स्म"।', 'Fill her name before "Vachaknavi".',
    'जनक की सभा में शास्त्रार्थकुशला गार्गी वाचकनवी विराजमान रहती थीं।', 'Gargi Vachaknavi was famed in King Janaka’s assembly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'महाकाव्य रचना MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"मधुराविजयम्" महाकाव्य की रचना किसने की?',
    'Who composed the Sanskrit epic "Madhuravijayam"?',
    $json$[{"key":"A","text_hi":"तिरुमलाम्बा","text_en":"Tirumalamba"},{"key":"B","text_hi":"विजयाङ्का","text_en":"Vijyanka"},{"key":"C","text_hi":"गङ्गादेवी","text_en":"Gangadevi"},{"key":"D","text_hi":"पुष्पा दीक्षित","text_en":"Pushpa Dikshit"}]$json$::jsonb, 'C',
    '14वीं सदी में कम्पणराय की रानी, जिन्होंने अपने स्वामी के मधुरै विजय पर महाकाव्य लिखा।', '14th-century queen of Kampanaraya.',
    'कम्पणराय की रानी गङ्गादेवी ने अपने पति की मधुरै विजय पर "मधुराविजयम्" महाकाव्य रचा।', 'Gangadevi authored the epic Madhuravijayam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'आधुनिक लेखिका MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'गांधीजी के सत्याग्रह दर्शन से प्रभावित होकर "सत्याग्रहगीता" किसने लिखी?',
    'Who composed "Satyagrahagita" inspired by Mahatma Gandhi’s philosophy?',
    $json$[{"key":"A","text_hi":"मिथिलेश कुमारी मिश्र","text_en":"Mithilesh Kumari Mishra"},{"key":"B","text_hi":"वनमाला भवालकर","text_en":"Vanamala Bhavalkar"},{"key":"C","text_hi":"गङ्गादेवी","text_en":"Gangadevi"},{"key":"D","text_hi":"पण्डिता क्षमाराव","text_en":"Pandita Kshamarava"}]$json$::jsonb, 'D',
    'शङ्करचरितम्, मीरालहरी व ग्रामज्योतिः की सुप्रसिद्ध लेखिका।', 'The modern scholar (1890–1953) who also wrote Shankaracharitam.',
    'आधुनिक काल की विदुषी पण्डिता क्षमाराव ने गांधी दर्शन से प्रभावित होकर सत्याग्रहगीता की रचना की।', 'Pandita Kshamarava authored Satyagrahagita.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'चम्पूकाव्य MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'अच्युतराय की रानी तिरुमलाम्बा ने किस प्रौढ़ चम्पूकाव्य की रचना की?',
    'Which mature Champu Kavya was authored by King Achyutaraya’s queen Tirumalamba?',
    $json$[{"key":"A","text_hi":"वरदाम्बिकापरिणय","text_en":"Varadambikaparinaya"},{"key":"B","text_hi":"मधुराविजयम्","text_en":"Madhuravijayam"},{"key":"C","text_hi":"शङ्करचरितम्","text_en":"Shankaracharitam"},{"key":"D","text_hi":"मीरा लहरी","text_en":"Miralabari"}]$json$::jsonb, 'A',
    '16वीं शती का गद्य-पद्य मिश्रित काव्य।', 'A 16th-century Sanskrit Champu blending ornate prose and verse.',
    'अच्युतराय की रानी तिरुमलाम्बा ने 16वीं शताब्दी में "वरदाम्बिकापरिणय" नामक चम्पूकाव्य लिखा।', 'Tirumalamba composed Varadambikaparinaya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'Exam Pool: याज्ञवल्क्य-मैत्रेयी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'याज्ञवल्क्य ने अपनी पत्नी मैत्रेयी को किसकी शिक्षा दी थी?',
    'What philosophy did Sage Yajnavalkya teach his wife Maitreyi?',
    $json$[{"key":"A","text_hi":"राजनीति की","text_en":"Politics"},{"key":"B","text_hi":"आत्मतत्त्व की","text_en":"Atmatattva (Knowledge of the Self)"},{"key":"C","text_hi":"अर्थशास्त्र की","text_en":"Economics"},{"key":"D","text_hi":"आयुर्वेद की","text_en":"Ayurveda"}]$json$::jsonb, 'B',
    'बृहदारण्यकोपनिषद् में वर्णित परम आध्यात्मिक तत्त्व।', 'Recorded in the Brihadaranyaka Upanishad.',
    'बृहदारण्यकोपनिषद् में याज्ञवल्क्य की दार्शनिक पत्नी मैत्रेयी को **आत्मतत्त्व** की शिक्षा देने का वर्णन है।', 'Yajnavalkya taught Maitreyi the supreme truth of Atmatattva.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'Exam Pool: लौकिक कवयित्रियाँ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'लौकिक संस्कृत साहित्य में लगभग कितनी कवयित्रियों के पद्य स्पष्ट रूप से प्राप्त हैं?',
    'Approximately how many poetesses have verses recorded in Classical (Laukika) Sanskrit?',
    $json$[{"key":"A","text_hi":"5","text_en":"5"},{"key":"B","text_hi":"24","text_en":"24"},{"key":"C","text_hi":"150","text_en":"150"},{"key":"D","text_hi":"40 (चत्वारिंशत्)","text_en":"40"}]$json$::jsonb, 'D',
    '"प्रायेण चत्वारिंशत् कवयित्रीणां सार्धशतं पद्यानि..." — कवयित्रियाँ 40 और पद्य 150!', 'Careful: 150 is the count of verses, not poetesses!',
    'लौकिक संस्कृत में लगभग **40 कवयित्रियों** के लगभग 150 पद्य प्राप्त होते हैं।', 'Around 40 poetesses (and 150 verses) are preserved.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'आचार्य दण्डी ने विजयाङ्का को "सर्वशुक्ला सरस्वती" क्यों कहा है? (हिंदी में लिखें)',
    'Why did Acharya Dandi praise Vijyanka as "Sarvashukla Saraswati"?',
    NULL, NULL,
    'उनके नीलकमल समान श्याम वर्ण और अद्वितीय काव्य-प्रतिभा का उल्लेख करें।', 'Contrast her dark complexion with the traditional pure-white symbol of Saraswati.',
    NULL, NULL,
    'प्रथम कल्पा कवयित्री **विजयाङ्का** का वर्ण नीले कमल की पंखुड़ी जैसा श्याम (*नीलोत्पलदलश्यामा*) था, परन्तु उनकी **काव्य-प्रतिभा और विद्वत्ता अद्वितीय** थी। इसी कारण आचार्य दण्डी ने परंपरागत रूप से सरस्वती को केवल श्वेत वर्ण बताने वालों का खंडन करते हुए विजयाङ्का को स्वयं **"सर्वशुक्ला सरस्वती"** कहकर सम्मानित किया।', 'Although poetess **Vijyanka** had a dark complexion like a blue lotus petal, her Sanskrit poetry shone with unmatched brilliance. Praising her genius, critic **Dandi** rejected the cliché that Saraswati is purely white and hailed Vijyanka as **Sarvashukla Saraswati**.',
    $json$[{"cue_hi":"श्यामवर्ण: नीलोत्पलदलश्यामा विजयाङ्का","cue_en":"Blue-lotus dark complexion"},{"cue_hi":"अद्भुत काव्य प्रतिभा के कारण दण्डी ने उपाधि दी","cue_en":"Brilliant poetry earned Dandi’s praise"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विजयाङ्का के श्यामवर्ण (नीलोत्पलदलश्यामा) का उल्लेख","criterion_en":"Mentions dark complexion"},{"step_no":2,"marks":1,"criterion_hi":"काव्य प्रतिभा के आधार पर दण्डी के सम्मान का वर्णन","criterion_en":"Explains Dandi’s tribute to her literary genius"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0004-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch4', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'वैदिक काल से आधुनिक युग तक संस्कृत साहित्य में महिलाओं के योगदान का सविस्तार वर्णन करें।',
    'Trace the contribution of women writers to Sanskrit literature from Vedic times to the modern era.',
    NULL, NULL,
    'वैदिक ऋषिकाएँ (24, 5), मैत्रेयी-गार्गी, विजयाङ्का-गङ्गादेवी-तिरुमलाम्बा और पण्डिता क्षमाराव लिखें।', 'Organize chronologically across Vedic, Classical, and Modern ages.',
    NULL, NULL,
    'संस्कृत साहित्य के संवर्धन में पुरुषों के साथ स्त्रियों का भी ऐतिहासिक योगदान रहा है:

1. **वैदिक युग:** ऋग्वेद में **24** तथा अथर्ववेद में **5** ऋषिकाओं (यमी, अपाला, उर्वशी, इन्द्राणी, वागाम्भृणी) ने मन्त्रदर्शन किया। बृहदारण्यकोपनिषद् में **मैत्रेयी** ने याज्ञवल्क्य से आत्मतत्त्व की शिक्षा पाई तथा जनक की सभा में **गार्गी वाचकनवी** शास्त्रार्थ में निपुण थीं।
2. **लौकिक एवं मध्यकाल:** लगभग 40 कवयित्रियों के 150 पद्य प्रसिद्ध हैं। इनमें **विजयाङ्का** (सर्वशुक्ला सरस्वती, 8वीं सदी), कम्पणराय की रानी **गङ्गादेवी** (*मधुराविजयम्*, 14वीं सदी) तथा अच्युतराय की रानी **तिरुमलाम्बा** (*वरदाम्बिकापरिणय* चम्पूकाव्य, 16वीं सदी) प्रमुख हैं।
3. **आधुनिक काल:** **पण्डिता क्षमाराव (1890–1953)** ने *शङ्करचरितम्, सत्याग्रहगीता, मीरालहरी, कथामुक्तावली* व *ग्रामज्योतिः* रचकर तथा वर्तमान में पुष्पा दीक्षित, वनमाला भवालकर आदि ने संस्कृत की गौरवशाली परम्परा को जीवित रखा है।', 'Women scholars have enriched Sanskrit across every historical epoch:

1. **Vedic Era:** 24 Rishikas in the Rigveda and 5 in the Atharvaveda; Maitreyi mastered Atmatattva from Yajnavalkya; Gargi excelled at King Janaka’s court.
2. **Classical & Medieval Era:** Around 40 poetesses including Vijyanka (praised by Dandi as *Sarvashukla Saraswati*), Gangadevi (*Madhuravijayam*), and Tirumalamba (*Varadambikaparinaya* Champu).
3. **Modern Era:** Pandita Kshamarava (1890–1953) authored *Shankaracharitam*, Gandhian *Satyagrahagita*, and *Gramajyoti*, continued today by Pushpa Dikshit and others.',
    $json$[{"cue_hi":"वैदिक: 24 (ऋग्वेद), 5 (अथर्ववेद), मैत्रेयी, गार्गी","cue_en":"Vedic: 24, 5, Maitreyi, Gargi"},{"cue_hi":"लौकिक: विजयाङ्का (सर्वशुक्ला सरस्वती)","cue_en":"Vijyanka & 40 poetesses"},{"cue_hi":"मध्यकाल: गङ्गादेवी (मधुराविजयम्), तिरुमलाम्बा","cue_en":"Gangadevi & Tirumalamba"},{"cue_hi":"आधुनिक: पण्डिता क्षमाराव (सत्याग्रहगीता)","cue_en":"Pandita Kshamarava & modern"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"वैदिक युग की ऋषिकाओं, मैत्रेयी व गार्गी का विवरण","criterion_en":"Covers Vedic Rishikas, Maitreyi, and Gargi"},{"step_no":2,"marks":1.5,"criterion_hi":"लौकिक काल की विजयाङ्का, गङ्गादेवी व तिरुमलाम्बा व कृतियाँ","criterion_en":"Covers Vijyanka, Gangadevi, Tirumalamba"},{"step_no":3,"marks":1,"criterion_hi":"पण्डिता क्षमाराव व समकालीन लेखिकाओं का उल्लेख","criterion_en":"Includes Kshamarava and contemporary writers"},{"step_no":4,"marks":1,"criterion_hi":"सुव्यवस्थित निष्कर्ष व शुद्ध प्रस्तुति","criterion_en":"Clear structure and accurate terminology"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-SAN-CH5 — Bharatamahima (Glory of India — Puranic & Modern Sanskrit Verses)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारतमहिमा",
  "title_en": "30-Second Mindmap: Glory of India (Bharatamahima)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san5-root",
    "label_hi": "भारतमहिमा (5 पद्य)",
    "label_en": "Bharatamahima — 5 Verses",
    "subtitle_hi": "पीयूषम्-2, पाठ 5 · 2 पौराणिक (विष्णु, भागवत) + 3 आधुनिक पद्य",
    "subtitle_en": "Piyusham-2, Ch 5 · 2 Puranic + 3 Modern Stanzas"
  },
  "branches": [
    {
      "id": "san5-b1",
      "label_hi": "1. पद्य 1 (विष्णु पुराण)",
      "label_en": "1. Verse 1 (Vishnu Purana)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san5-b1a",
          "label_hi": "\"गायन्ति देवाः किल गीतकानि धन्यास्तु ते भारतभूमिभागे\"",
          "label_en": "Even the gods sing praising those born on Bharata’s soil"
        },
        {
          "id": "san5-b1b",
          "label_hi": "भारतभूमि स्वर्ग और मोक्ष (अपवर्ग) देने का मार्ग है (स्वर्गापवर्गास्पदमार्गभूते)",
          "label_en": "Bharata is the gateway to both heaven and final liberation (Moksha)"
        }
      ]
    },
    {
      "id": "san5-b2",
      "label_hi": "2. पद्य 2 (भागवत पुराण)",
      "label_en": "2. Verse 2 (Bhagavata Purana)",
      "color": "#059669",
      "children": [
        {
          "id": "san5-b2a",
          "label_hi": "\"अहो अमीषां किमकारि शोभनं... येषां इदं जन्म भारताजिरे मुकुन्दसेवौपयिकं\"",
          "label_en": "What noble deeds they performed to earn birth here fit for Hari-seva!"
        },
        {
          "id": "san5-b2b",
          "label_hi": "स्वयं श्रीहरि (मुकुन्द) भी भारत में जन्म लेने को तरसते (स्पृहा) हैं!",
          "label_en": "Even Lord Mukunda (Hari) delights in birth in Bharata’s courtyard"
        }
      ]
    },
    {
      "id": "san5-b3",
      "label_hi": "3. पद्य 3–5 (आधुनिक पद्य)",
      "label_en": "3. Verses 3–5 (Modern Patriotism)",
      "color": "#D97706",
      "children": [
        {
          "id": "san5-b3a",
          "label_hi": "पद्य 3: \"इयं निर्मला वत्सला मातृभूमिः\" — जाति-धर्म के भेद बिना एकता में निवास",
          "label_en": "Pure, affectionate Motherland uniting diverse faiths & castes without enmity"
        },
        {
          "id": "san5-b3b",
          "label_hi": "पद्य 4: सागर, पर्वत, झरनों, वनों व भव्य नदियों से सेवित विशाल धरा",
          "label_en": "Served by oceans, mountains, waterfalls, forests, and sacred rivers"
        },
        {
          "id": "san5-b3c",
          "label_hi": "पद्य 5: \"जगद्गौरवं भारतं शोभनीयम्\" — सबकी देशभक्ति (परा देशभक्तिः) आदर्शनीय हो",
          "label_en": "Bharata is the pride of the world; may supreme patriotism inspire all"
        }
      ]
    },
    {
      "id": "san5-b4",
      "label_hi": "4. प्रमुख संधि व शब्दार्थ",
      "label_en": "4. Key Sandhi & Meanings",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san5-b4a",
          "label_hi": "धन्यास्तु = धन्याः + तु | स्वर्गापवर्ग = स्वर्ग + अपवर्ग (दीर्घ संधि)",
          "label_en": "Dhanyastu = Dhanyah + tu | Svargapavarga = Svarga + apavarga"
        },
        {
          "id": "san5-b4b",
          "label_hi": "जगद्गौरवम् = जगत् + गौरवम् (जश्त्व व्यंजन संधि)",
          "label_en": "Jagadgauravam = Jagat + gauravam (Jashtva Sandhi)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san5-sec1",
    "order": 1,
    "heading_hi": "1. पौराणिक पद्य (विष्णु पुराण व भागवत पुराण): जब देवता भी भारत का गुणगान करें!",
    "heading_en": "1. The Two Puranic Verses: When Even the Gods Sing of Bharata",
    "analogy_hi": "हम अक्सर विदेशों की चमक देखकर चकित होते हैं, लेकिन प्राचीन **विष्णु पुराण** और **भागवत पुराण** में लिखा है कि **स्वर्ग में बैठे देवता भी भारत की धरती पर जन्म लेने के लिए तरसते हैं!** क्योंकि स्वर्ग में केवल पिछले पुण्यों का फल भोगा जाता है, पर नया पुण्य और **मोक्ष (अपवर्ग)** कमाने की कर्मभूमि तो केवल हमारा भारतवर्ष है!",
    "analogy_en": "Unlike heaven where one merely consumes past merit, ancient Puranas celebrate **Bharata-bhumi** as the supreme *Karma-bhumi* — so noble that even celestial gods long for human birth on Indian soil!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतमहिमा के सभी 5 श्लोक: स्रोत एवं मुख्य भाव (बोर्ड तालिका)",
      "title_en": "All 5 Verses of Bharatamahima — Source & Core Message",
      "headers_hi": [
        "पद्य क्रम",
        "स्रोत / वर्ग",
        "प्रमुख संस्कृत चरण",
        "संदेश"
      ],
      "headers_en": [
        "Verse",
        "Source",
        "Key Sanskrit Phrase",
        "Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "श्लोक 1",
            "विष्णु पुराण (पौराणिक)",
            "गायन्ति देवाः किल गीतकानि...",
            "देवता गीत गाते हैं; भारत स्वर्ग व मोक्ष का मार्ग है"
          ],
          "cells_en": [
            "Verse 1",
            "Vishnu Purana",
            "Gayanti devah kila gitakani...",
            "Gods sing praise; India leads to heaven & Moksha"
          ]
        },
        {
          "cells_hi": [
            "श्लोक 2",
            "भागवत पुराण (पौराणिक)",
            "अहो अमीषां किमकारि शोभनम्...",
            "मुकुन्द (हरि) सेवा के योग्य जन्म पर स्वयं ईश्वर भी प्रसन्न"
          ],
          "cells_en": [
            "Verse 2",
            "Bhagavata Purana",
            "Aho amisham kimakari...",
            "Birth in India is envied even by deities for Hari-seva"
          ]
        },
        {
          "cells_hi": [
            "श्लोक 3",
            "आधुनिक पद्य 1",
            "इयं निर्मला वत्सला मातृभूमिः...",
            "विभिन्न जाति-धर्म वाले एक होकर निर्मल मातृभूमि में बसते हैं"
          ],
          "cells_en": [
            "Verse 3",
            "Modern 1",
            "Iyam nirmala vatsala matribhumih...",
            "Unity across faiths and communities in harmony"
          ]
        },
        {
          "cells_hi": [
            "श्लोक 4",
            "आधुनिक पद्य 2",
            "विशालास्मदीया धरा भारतीया...",
            "सागर, पर्वत, वन, झरने व नदियों से शोभित विशाल धरती"
          ],
          "cells_en": [
            "Verse 4",
            "Modern 2",
            "Vishalasmadiya dhara bharatiya...",
            "Blessed with oceans, mountains, rivers & forests"
          ]
        },
        {
          "cells_hi": [
            "श्लोक 5",
            "आधुनिक पद्य 3",
            "जगद्गौरवं भारतं शोभनीयम्...",
            "विश्व-गौरव भारत की रक्षा में सबकी श्रेष्ठ देशभक्ति"
          ],
          "cells_en": [
            "Verse 5",
            "Modern 3",
            "Jagadgauravam bharatam...",
            "Supreme patriotism for the world’s pride Bharata"
          ]
        }
      ]
    },
    "concept_md_hi": "### श्लोक 1 (विष्णु पुराण — सस्वर वाचन, पदच्छेद व भावार्थ)\n> **गायन्ति देवाः किल गीतकानि धन्यास्तु ते भारतभूमिभागे।**\n> **स्वर्गापवर्गास्पदमार्गभूते भवन्ति भूयः पुरुषाः सुरत्वात्।।**\n- **पदच्छेद:** गायन्ति देवाः किल गीतकानि **धन्याः + तु** ते भारत-भूमि-भागे। **स्वर्ग + अपवर्ग + आस्पद-मार्ग-भूते** भवन्ति भूयः पुरुषाः सुरत्वात्।\n- **भावार्थ:** देवतागण निश्चय ही गीत गाते हुए कहते हैं कि वे मनुष्य धन्य हैं जो स्वर्ग और मोक्ष (अपवर्ग) प्रदान करने के मार्ग रूप इस भारतभूमि पर देवत्व (स्वर्ग सुख) समाप्त होने पर पुनः जन्म लेते हैं।\n\n### श्लोक 2 (भागवत पुराण)\n> **अहो अमीषां किमकारि शोभनं प्रसन्न एषां स्विदुत स्वयं हरिः।**\n> **यैर्जन्म लब्धं नृषु भारताजिरे मुकुन्दसेवौपयिकं स्पृहा हि नः।।**\n- **पदच्छेद:** अहो अमीषां **किम् + अकारि** शोभनम्, प्रसन्नः एषां **स्वित् + उत** स्वयं हरिः। **यैः + जन्म** लब्धं नृषु **भारत + अजिरे** **मुकुन्द-सेवा + औपयिकम्** स्पृहा हि नः।\n- **भावार्थ:** देवगण आश्चर्य से कहते हैं — *\"अहो! इन लोगों के द्वारा ऐसा क्या शुभ कर्म किया गया अथवा स्वयं श्रीहरि इन पर प्रसन्न हुए हैं, जिनको भारतभूमि के आँगन में श्रीहरि (मुकुन्द) की सेवा के योग्य यह मानव जन्म मिला है! इसकी तो हमें भी प्रबल इच्छा (स्पृहा) रहती है!\"*",
    "concept_md_en": "### Puranic Verses Decoded\n- **Verse 1 (Vishnu Purana):** Gods sing (*Gayanti devah*) that mortals born on India’s sacred earth — gateway (*margabhuta*) to both heaven (*Svarga*) and liberation (*Apavarga*) — are truly blessed (*dhanyah*).\n- **Verse 2 (Bhagavata Purana):** Deities marvel (*Aho amisham*): What pious karma did these people perform, or did Lord Hari himself smile upon them, that they obtained human birth in the courtyard of Bharata (*Bharat-ajire*), fit to serve Mukunda?",
    "exam_tip_hi": "पक्का बिहार बोर्ड ट्रिक: **\"गायन्ति देवाः किल गीतकानि...\"** किस पुराण से है? → **विष्णु पुराण**! **\"अहो अमीषां किमकारि शोभनम्...\"** → **भागवत पुराण**!",
    "exam_tip_en": "Memorize exact Puranic pairing: *Gayanti devah* -> **Vishnu Purana**; *Aho amisham* -> **Bhagavata Purana**.",
    "glossary_terms": [
      {
        "term_hi": "अपवर्गः (अ-प-व-र्गः)",
        "term_en": "Apavargah",
        "pronunciation_hi": "अपवर्गः",
        "definition_hi": "मोक्ष / परम मुक्ति (स्वर्ग + अपवर्ग)।",
        "definition_en": "Moksha / final spiritual liberation."
      },
      {
        "term_hi": "स्पृहा (स्पृ-हा)",
        "term_en": "Spriha",
        "pronunciation_hi": "स्पृहा",
        "definition_hi": "प्रबल इच्छा / अभिलाषा (देवताओं को भी भारत-जन्म की स्पृहा है)।",
        "definition_en": "Keen longing / heartfelt desire."
      },
      {
        "term_hi": "अजिरम् (अ-जि-रम्)",
        "term_en": "Ajiram",
        "pronunciation_hi": "अजिरम्",
        "definition_hi": "आँगन (भारताजिरे = भारत के आँगन में)।",
        "definition_en": "Courtyard."
      }
    ],
    "quick_check": {
      "q_hi": "कौन गीत गाते हैं और भारतभूमि किसकी प्राप्ति का मार्ग है?",
      "q_en": "Who sings songs praising India, and what two goals does Indian soil lead to?",
      "answer_hi": "**देवता (देवाः)** गीत गाते हैं; भारतभूमि **स्वर्ग और अपवर्ग (मोक्ष)** की प्राप्ति का मार्ग है।",
      "answer_en": "The **gods (Devah)** sing; Bharata leads to **heaven (Svarga) and liberation (Apavarga/Moksha)**."
    }
  },
  {
    "id": "san5-sec2",
    "order": 2,
    "heading_hi": "2. तीन आधुनिक पद्य: अनेकता में एकता, प्राकृतिक वैभव और राष्ट्रभक्ति",
    "heading_en": "2. Modern Verses (3–5): Unity in Diversity, Nature & Supreme Patriotism",
    "analogy_hi": "सोचिए हमारा देश कैसा है — उत्तर में बर्फीला हिमालय, दक्षिण में विशाल महासागर, बीच में गंगा-गंडक जैसी पावन नदियाँ, और अलग-अलग भाषा-धर्म-जाति के करोड़ों लोग फिर भी एक परिवार की तरह रहते हैं! अंतिम तीनों आधुनिक पद्य भारत की इसी सुंदरता और **देशभक्ति (परा देशभक्तिः)** का सजीव वर्णन करते हैं।",
    "analogy_en": "Framed by the Himalayas and oceans, nourished by great rivers, and home to diverse religions living together — Verses 3 to 5 turn India’s unity and geography into uplifting patriotic poetry.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "भारतवर्ष की विशेषताएँ (आधुनिक पद्य 3, 4 और 5 का सार)",
      "title_en": "Three Pillars of Modern Bharata (Verses 3–5)",
      "direction": "LR",
      "steps": [
        {
          "id": "bh-1",
          "label_hi": "1. निर्मल व वात्सल्यमयी माँ",
          "label_en": "1. Loving Motherland",
          "detail_hi": "निर्मला वत्सला मातृभूमि — विविध धर्म-जाति में एकता का भाव",
          "detail_en": "Pure, caring land uniting diverse faiths & castes",
          "accent": "indigo"
        },
        {
          "id": "bh-2",
          "label_hi": "2. विशाल प्राकृतिक संपदा",
          "label_en": "2. Natural Grandeur",
          "detail_hi": "सागरों (सागरैः), पर्वतों, झरनों (निर्झरैः) और बहती नदियों से सेवित",
          "detail_en": "Served by seas, forests, mountains, waterfalls & rivers",
          "accent": "emerald"
        },
        {
          "id": "bh-3",
          "label_hi": "3. विश्वगौरव व आदर्श देशभक्ति",
          "label_en": "3. World Pride & Duty",
          "detail_hi": "जगद्गौरवं भारतम् — सबकी देशभक्ति सदा श्रेष्ठ व अनुकरणीय हो",
          "detail_en": "Pride of the world; inspiring noble patriotism in all",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "bh-1",
          "to": "bh-2",
          "label_hi": "भूगोल",
          "label_en": "Geography"
        },
        {
          "from": "bh-2",
          "to": "bh-3",
          "label_hi": "कर्तव्य",
          "label_en": "Civic Ideal"
        }
      ]
    },
    "concept_md_hi": "### आधुनिक पद्य 3, 4 और 5 का सस्वर भावार्थ\n- **पद्य 3 (*इयं निर्मला वत्सला मातृभूमिः...*):** हमारी यह भारतभूमि अत्यंत **निर्मल (पवित्र)** और **वत्सला (ममतामयी)** है, जो संसार भर में प्रसिद्ध है। यहाँ विभिन्न जाति और धर्मों के लोग आपसी भेदभाव भूलकर **एकता के भाव (एकत्वभावं वहन्तः)** से निवास करते हैं।\n- **पद्य 4 (*विशालास्मदीया धरा भारतीया...*):** हमारी यह भारतीय धरती अत्यंत विशाल, सदा रमणीय और कल्याणकारी है। यह सागरों, पर्वतों, झरनों, सुन्दर वनों तथा बहती हुई **शुभ नदियों (वहन्तीभिरिषा शुभा चापगाभिः)** द्वारा निरंतर सेवित है।\n- **पद्य 5 (*जगद्गौरवं भारतं शोभनीयम्...*):** संपूर्ण विश्व का गौरव यह शोभनीय भारत हमारे द्वारा सदा पूजनीय है। यहाँ के सभी निवासियों में श्रेष्ठ, आकर्षक और दूसरों के लिए अनुकरणीय (**सदैवास्माभिरेतत् तथा पूजनीयम्, भवेद्देशभक्तिः समेषां जनानाम् परादर्षरूपा सदावर्जनीया**) देशभक्ति की भावना होनी चाहिए।",
    "concept_md_en": "### Essence of Verses 3–5\n- **Verse 3:** Our pure (*nirmala*), affectionate (*vatsala*) motherland is world-renowned; people of diverse castes and faiths dwell here in unity (*ekatvabhava*).\n- **Verse 4:** Vast and auspicious, India is graced by seas, forests, mountains, waterfalls (*nirjharaih*), and pure flowing rivers (*apagabhih*).\n- **Verse 5:** World-pride Bharata deserves our constant reverence, and supreme, exemplary patriotism (*deshabhaktih*) should shine in every citizen.",
    "exam_tip_hi": "श्लोक 3 के दो प्रमुख विशेषण हमेशा पूछे जाते हैं: भारत की मातृभूमि कैसी है? → **निर्मला** (स्वच्छ/पवित्र) और **वत्सला** (ममतामयी)!",
    "exam_tip_en": "Key adjectives from Verse 3: **Nirmala** (pure) and **Vatsala** (affectionate/caring).",
    "glossary_terms": [
      {
        "term_hi": "वत्सला (व-त्स-ला)",
        "term_en": "Vatsala",
        "pronunciation_hi": "वत्सला",
        "definition_hi": "संतान से प्रेम करने वाली / ममतामयी (मातृभूमि)।",
        "definition_en": "Loving, nurturing like a mother."
      },
      {
        "term_hi": "आपगाभिः (आ-प-गा-भिः)",
        "term_en": "Apagabhih",
        "pronunciation_hi": "आपगाभिः",
        "definition_hi": "नदियों के द्वारा (\"आपगा\" = नदी, तृतीया बहुवचन)।",
        "definition_en": "By rivers (apaga = river)."
      }
    ],
    "quick_check": {
      "q_hi": "विभिन्न धर्मों और जातियों के लोग भारत में किस भाव से रहते हैं?",
      "q_en": "In what spirit do people of diverse castes and religions live together in India?",
      "answer_hi": "आपसी भेदभाव भुलाकर **एकता के भाव (एकत्वभावम्)** से रहते हैं।",
      "answer_en": "In a spirit of **oneness and unity (Ekatvabhavam)**."
    }
  },
  {
    "id": "san5-sec3",
    "order": 3,
    "heading_hi": "3. भारतमहिमा के प्रमुख संधि-विच्छेद, प्रत्यय एवं विभक्ति-निरीक्षण",
    "heading_en": "3. Sandhi, Samasa & Word-Formation Inside Bharatamahima",
    "analogy_hi": "भारतमहिमा के श्लोकों में विसर्ग संधि और व्यंजन संधि के कई शानदार बोर्ड प्रश्न छिपे हैं — जैसे **धन्यास्तु**, **यैर्जन्म**, **जगद्गौरवम्**, **विशालास्मदीया**। एक बार इन्हें तोड़ना सीख लिया तो व्याकरण के 3–4 अंक पक्के समझिए!",
    "analogy_en": "Master the chapter’s Sandhi splits like *Dhanyastu*, *Jagadgauravam*, and *Vishalasmadiya* to score double in both literature and grammar MCQs.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतमहिमा पाठ के प्रमुख संधि-विच्छेद व व्याकरण नियम",
      "title_en": "Key Sandhi & Grammar Rules from Chapter 5",
      "headers_hi": [
        "संयुक्त पद",
        "संधि-विच्छेद",
        "संधि का नाम / नियम"
      ],
      "headers_en": [
        "Word",
        "Split",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "धन्यास्तु",
            "धन्याः + तु",
            "सत्व विसर्ग संधि (ः का स्)"
          ],
          "cells_en": [
            "Dhanyastu",
            "Dhanyah + tu",
            "Visarga Satva Sandhi"
          ]
        },
        {
          "cells_hi": [
            "स्वर्गापवर्ग",
            "स्वर्ग + अपवर्ग",
            "दीर्घ स्वर संधि (अ + अ = आ)"
          ],
          "cells_en": [
            "Svargapavarga",
            "Svarga + apavarga",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "यैर्जन्म",
            "यैः + जन्म",
            "रत्व विसर्ग संधि (ः का र्)"
          ],
          "cells_en": [
            "Yairjanma",
            "Yaih + janma",
            "Visarga Ratva Sandhi"
          ]
        },
        {
          "cells_hi": [
            "भारताजिरे",
            "भारत + अजिरे",
            "दीर्घ स्वर संधि + सप्तमी एकवचन"
          ],
          "cells_en": [
            "Bharat-ajire",
            "Bharata + ajire",
            "Dirgha Sandhi + Locative"
          ]
        },
        {
          "cells_hi": [
            "जगद्गौरवम्",
            "जगत् + गौरवम्",
            "जश्त्व व्यंजन संधि (त् का द्)"
          ],
          "cells_en": [
            "Jagadgauravam",
            "Jagat + gauravam",
            "Jashtva Consonant Sandhi"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ की मुख्य प्रकृति-प्रत्यय टिप्पणियाँ\n- **सेविता** = सेव् + क्त + टाप् (सेवा की हुई)\n- **शोभनीयम् / पूजनीयम् / रक्षणीयम् / आकर्षणीया** = धातु + **अनीयर्** प्रत्यय (\"चाहिए / योग्य\" अर्थ में — जैसे पूजनीयम् = पूजने योग्य!)\n- **धन्याः, देवाः, पुरुषाः** = अकारान्त पुल्लिंग प्रथमा बहुवचन।",
    "concept_md_en": "### High-Yield Pratyaya Pattern\n- Notice the cluster of **Aniyar** suffixes in Verse 5 (*Shobhaniyam, Pujaniyam, Akarshaniya, Avarjaniya*) — all meaning \"worthy of / ought to be\"!",
    "exam_tip_hi": "**पूजनीयम्** और **शोभनीयम्** के अंत में **\"अनीयम् / अनीया\"** दिखे तो तुरंत **अनीयर् प्रत्यय** पहचानें!",
    "exam_tip_en": "Recognize the ending **-aniya / -aniyam** in words like *Pujaniyam* as **Aniyar Pratyaya**!",
    "glossary_terms": [
      {
        "term_hi": "पुरुषाः सुरत्वात् (पु-रु-षाः सु-र-त्वा-त्)",
        "term_en": "Purushah suratvat",
        "pronunciation_hi": "सुरत्वात्",
        "definition_hi": "देवत्व (स्वर्ग) से / देवता की अवस्था से (पञ्चमी विभक्ति)।",
        "definition_en": "From divine/celestial status (ablative)."
      },
      {
        "term_hi": "विभिन्नजातिधर्मप्रभेदैः",
        "term_en": "Vibhinna-jati-dharma...",
        "pronunciation_hi": "विभिन्नजातिधर्मप्रभेदैः",
        "definition_hi": "अलग-अलग जाति व धर्म के भेदभावों से रहित होकर।",
        "definition_en": "Despite varied castes and faiths."
      }
    ],
    "quick_check": {
      "q_hi": "\"जगद्गौरवम्\" शब्द का सही संधि-विच्छेद क्या है?",
      "q_en": "What is the correct Sandhi split of \"Jagadgauravam\"?",
      "answer_hi": "**जगत् + गौरवम्** (त् का द् — जश्त्व व्यंजन संधि)।",
      "answer_en": "**Jagat + gauravam** (Jashtva consonant sandhi)."
    }
  },
  {
    "id": "san5-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड 2-अंकीय व 7-वाक्य संस्कृत अनुच्छेद (\"अस्माकं भारतवर्षम्\")",
    "heading_en": "4. BSEB 2-Mark Hindi Answers & 7-Sentence Essay on \"India\"",
    "analogy_hi": "यदि बोर्ड की परीक्षा में \"भारतमहिमा पाठ से हमें क्या संदेश मिलता है?\" आए या अनुच्छेद-लेखन में \"भारतवर्षम् / अस्माकं देशः\" आ जाए — दोनों का जवाब इसी एक अनुभाग से पूरी तरह तैयार हो जाता है!",
    "analogy_en": "Prepare once and score twice: master the 2-mark chapter summary alongside 7 crisp Sanskrit lines on our country.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतमहिमा पाठ के सटीक 2-अंकीय हिंदी उत्तर बिंदु",
      "title_en": "2-Mark Question-Answer Framework for Chapter 5",
      "headers_hi": [
        "प्रमुख बोर्ड प्रश्न",
        "मुख्य 2 उत्तर-बिंदु"
      ],
      "headers_en": [
        "Board Question",
        "2 Key Scoring Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "देवता लोग किस देश का गुणगान करते हैं और क्यों?",
            "1. भारतवर्ष का। 2. क्योंकि यह स्वर्ग व मोक्ष का मार्ग है और हरि-सेवा के योग्य कर्मभूमि है।"
          ],
          "cells_en": [
            "Which country do gods praise & why?",
            "1. Bharata. 2. Gateway to heaven/Moksha and ideal for serving Hari."
          ]
        },
        {
          "cells_hi": [
            "भारतमहिमा पाठ से हमें क्या शिक्षा मिलती है?",
            "1. मातृभूमि से निस्वार्थ प्रेम व देशभक्ति। 2. जाति-धर्म के भेद से ऊपर उठकर एकता।"
          ],
          "cells_en": [
            "What message does Bharatamahima give?",
            "1. Patriotic devotion. 2. Unity beyond caste and religious barriers."
          ]
        }
      ]
    },
    "concept_md_hi": "### \"अस्माकं देशः भारतवर्षम्\" पर 7 आसान संस्कृत वाक्य (7 अंक)\n1. **अस्माकं देशः भारतवर्षम् अस्ति।** (हमारा देश भारतवर्ष है।)\n2. **इयं निर्मला वत्सला च मातृभूमिः वर्तते।** (यह पवित्र और ममतामयी मातृभूमि है।)\n3. **अस्य उत्तरस्यां दिशि हिमालयः पर्वतः स्थितः।** (इसके उत्तर में हिमालय पर्वत स्थित है।)\n4. **अत्र गङ्गा-यमुना-सरस्वती प्रभृतयः नद्यः वहन्ति।** (यहाँ गंगा-यमुना आदि नदियाँ बहती हैं।)\n5. **विविधधर्मावलम्बिनः जनाः अत्र एकत्वभावेन वसन्ति।** (यहाँ विविध धर्मों के लोग एकता से रहते हैं।)\n6. **देवाः अपि अस्य भूमिभागे जन्म लब्धुम् इच्छन्ति।** (देवता भी इस भूमि पर जन्म लेना चाहते हैं।)\n7. **अतः अस्माकं देशभक्तिः सदा आदर्शा भवेत्।** (अतः हमारी देशभक्ति सदा आदर्श होनी चाहिए।)",
    "concept_md_en": "### Bonus 7-Sentence Essay Template\n- These 7 clean Sanskrit lines earn 7/7 on *Asmakam Deshah / Bharatavarsham* in Section B.",
    "exam_tip_hi": "ध्यान रखें: भारतमहिमा पाठ में कुल **5 पद्य** हैं — पहले **2 पौराणिक** (विष्णु पुराण व भागवत पुराण) और अंतिम **3 आधुनिक**!",
    "exam_tip_en": "Count lock: Total verses = **5** (**2 Puranic** + **3 Modern**).",
    "glossary_terms": [
      {
        "term_hi": "एकत्वभावः (ए-क-त्व-भा-वः)",
        "term_en": "Ekatvabhavah",
        "pronunciation_hi": "एकत्वभावः",
        "definition_hi": "एकता की भावना / राष्ट्रीय अखंडता।",
        "definition_en": "Spirit of unity and brotherhood."
      },
      {
        "term_hi": "निर्झरैः (नि-र्झ-रैः)",
        "term_en": "Nirjharaih",
        "pronunciation_hi": "निर्झरैः",
        "definition_hi": "झरनों के द्वारा (पहाड़ी झरने)।",
        "definition_en": "By mountain waterfalls."
      }
    ],
    "quick_check": {
      "q_hi": "भारतमहिमा पाठ में कुल कितने पौराणिक और कितने आधुनिक पद्य संकलित हैं?",
      "q_en": "How many Puranic and how many modern verses are included in Bharatamahima?",
      "answer_hi": "कुल 5 पद्य हैं — **2 पौराणिक** (विष्णु पुराण व भागवत पुराण) तथा **3 आधुनिक पद्य**।",
      "answer_en": "**2 Puranic** verses (Vishnu & Bhagavata Puranas) and **3 Modern** verses (5 total)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पद्य संरचना",
      "fact_hi": "कुल 5 पद्य = 2 पौराणिक (विष्णु व भागवत पुराण) + 3 आधुनिक पद्य।",
      "fact_en": "5 verses = 2 Puranic + 3 Modern."
    },
    {
      "tag": "प्रथम पद्य",
      "fact_hi": "विष्णु पुराण: \"गायन्ति देवाः किल गीतकानि...\" (स्वर्ग व अपवर्ग का मार्ग)।",
      "fact_en": "Vishnu Purana: Gods sing of Bharata."
    },
    {
      "tag": "द्वितीय पद्य",
      "fact_hi": "भागवत पुराण: \"अहो अमीषां किमकारि शोभनं...\" (मुकुन्द सेवा हेतु जन्म की स्पृहा)।",
      "fact_en": "Bhagavata Purana: Birth for Hari-seva."
    },
    {
      "tag": "मातृभूमि गुण",
      "fact_hi": "भारत की धरती को \"निर्मला\" और \"वत्सला\" तथा सागर-पर्वत-वन-नदी सेवित कहा गया है।",
      "fact_en": "Described as Nirmala & Vatsala, served by seas & rivers."
    },
    {
      "tag": "राष्ट्रीय संदेश",
      "fact_hi": "विभिन्न धर्म-जाति के लोग \"एकत्वभाव\" से रहते हैं; \"देशभक्ति\" आदर्श होनी चाहिए।",
      "fact_en": "Unity in diversity & exemplary patriotism."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "विष्णु पुराण और भागवत पुराण के श्लोकों को आपस में बदल देना।",
      "mistake_en": "Swapping the Vishnu Purana and Bhagavata Purana verses.",
      "fix_hi": "पद्य 1 **\"गायन्ति देवाः...\" = विष्णु पुराण**; पद्य 2 **\"अहो अमीषां... मुकुन्दसेवौपयिकम्\" = भागवत पुराण**।",
      "fix_en": "Verse 1 (Gayanti devah) = Vishnu Purana; Verse 2 (Aho amisham) = Bhagavata Purana."
    },
    {
      "mistake_hi": "\"अपवर्ग\" का अर्थ \"स्वर्ग\" ही समझ लेना।",
      "mistake_en": "Confusing Apavarga with Svarga.",
      "fix_hi": "स्वर्ग = देव लोक का सुख; **अपवर्ग = मोक्ष (परम मुक्ति)**!",
      "fix_en": "Svarga = heaven; **Apavarga = Moksha (liberation)**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "देवता किसका गुणगान करते हैं व विष्णु-भागवत पुराण श्लोक",
      "topic_en": "Gods Praising India & Puranic Sources",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भारतमहिमा के अनुसार भारत की प्राकृतिक व सांस्कृतिक विशेषताएँ",
      "topic_en": "Natural & Cultural Features of Bharata",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch5',
  2,
  'छात्र भारतमहिमा के पाँचों पद्यों का लयबद्ध सस्वर पाठ कर पुराण-स्रोत, शब्दार्थ और राष्ट्रभक्ति का संदेश लिख सकेंगे।',
  'Students will chant all 5 verses with rhythm, identify Puranic vs modern stanzas, and draft 7-sentence country essays.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सस्वर श्लोक गान तथा विष्णु-भागवत पुराण के दो पद्य",
    "phase_en": "Chorus Recitation & the 2 Puranic Verses",
    "teacher_action_hi": "\"गायन्ति देवाः किल गीतकानि\" का लयबद्ध सस्वर पाठ कराएँ। समझाएँ कि देवता क्यों भारत में जन्म चाहते हैं (कर्मभूमि व मुकुन्द-सेवा)। स्वर्गापवर्ग और अहो अमीषां का पदच्छेद बोर्ड पर तोड़ें।",
    "teacher_action_en": "Lead rhythmic chanting of Verse 1 & 2, explaining why deities value earthly Karma-bhumi in India, and split key Sandhi terms on board.",
    "student_check_hi": "पूछें: \"अपवर्ग का क्या अर्थ है?\" और \"पहला व दूसरा पद्य किन पुराणों से हैं?\"",
    "student_check_en": "Ask the meaning of Apavarga and the exact Puranic sources of Verses 1–2."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आधुनिक पद्य 3–5, विविधता में एकता और अनुच्छेद लेखन",
    "phase_en": "Modern Verses 3–5, Unity in Diversity & 7-Line Paragraph",
    "teacher_action_hi": "भारत के मानचित्र से हिमालय, सागर व नदियों को दिखाते हुए पद्य 4 की व्याख्या करें। संकोची छात्रों से \"अस्माकं देशः\" के 7 वाक्य जोर से पढ़वाएँ।",
    "teacher_action_en": "Connect Verse 4’s natural geography to a sketch map of India, and practice reading the 7-sentence Sanskrit paragraph aloud.",
    "student_check_hi": "प्रत्येक छात्र से एक संस्कृत वाक्य (\"अस्माकं देशः भारतवर्षम् अस्ति\") शुद्ध बोलवाएँ।",
    "student_check_en": "Have each student speak one clean Sanskrit sentence praising India."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड भारतमहिमा सारांश",
    "heading_en": "Blackboard Chapter 5 Key Box",
    "points_hi": [
      "कुल पद्य = 5 (2 पौराणिक + 3 आधुनिक)",
      "पद्य 1 (विष्णु पुराण): गायन्ति देवाः... → स्वर्ग + अपवर्ग (मोक्ष) का मार्ग",
      "पद्य 2 (भागवत पुराण): अहो अमीषां... → श्रीहरि (मुकुन्द) की सेवा हेतु जन्म की स्पृहा",
      "पद्य 3–5: निर्मला वत्सला मातृभूमि | एकत्वभाव | सागर-पर्वत-वन-नदी | आदर्श देशभक्ति"
    ],
    "points_en": [
      "5 Verses: 2 Puranic + 3 Modern",
      "Vishnu Purana: Gods sing | Bhagavata: Born to serve Mukunda",
      "Modern: Nirmala, Vatsala, Ekatvabhava, Natural riches, Deshabhakti"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "भारत-वर्णन शब्द-श्रृंखला (5-मिनट वर्ग खेल)",
    "title_en": "Bharata Adjectives Relay Game",
    "materials_hi": "चॉक व डस्टर",
    "materials_en": "Chalkboard only",
    "steps_hi": "हर पंक्ति के छात्र भारत की एक विशेषता या नदी/पर्वत का संस्कृत शब्द बोलें (\"निर्मला\", \"वत्सला\", \"हिमालयः\", \"गङ्गा\", \"एकत्वम्\", \"देशभक्तिः\")।",
    "steps_en": "Teams take turns naming authentic Sanskrit words from Chapter 5 describing India."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"गायन्ति देवाः...\" श्लोक को सुंदर अक्षरों में लिखकर उसका हिंदी भावार्थ लिखें।",
    "task_en": "Copy the \"Gayanti devah...\" shloka neatly with its Hindi meaning."
  },
  {
    "level": "BOARD",
    "task_hi": "धन्यास्तु, स्वर्गापवर्ग, यैर्जन्म और जगद्गौरवम् का संधि-विच्छेद करें तथा देवता भारत की प्रशंसा क्यों करते हैं — लिखें।",
    "task_en": "Split the 4 Sandhi words and explain why gods sing of Bharata."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"अस्माकं देशः भारतवर्षम्\" विषय पर 7 शुद्ध संस्कृत वाक्यों का अनुच्छेद तैयार करें।",
    "task_en": "Compose a clean 7-sentence Sanskrit paragraph on \"Asmakam Deshah\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सभी 5 पद्यों को किसी एक ही पुराण (या एक आधुनिक कवि) की रचना मान लेते हैं।",
    "misconception_en": "Students think all 5 verses share one single source.",
    "correction_hi": "स्पष्ट बताएँ: पहले **दो पद्य क्रमशः विष्णु पुराण व भागवत पुराण** से हैं, और शेष **तीन पद्य आधुनिक** संकलन हैं।",
    "correction_en": "Distinguish clearly: Verses 1–2 are from Vishnu & Bhagavata Puranas; Verses 3–5 are modern."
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
    '10000008-0005-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'पौराणिक स्रोत', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'भारतमहिमा पाठ के प्रथम और द्वितीय श्लोक किन पुराणों से लिए गए हैं?',
    'Which Puranas are the first and second verses of Bharatamahima taken from?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "श्लोक 1 (\"गायन्ति देवाः...\") और श्लोक 2 (\"अहो अमीषां...\") के मूल पुराण बताएँ।",
  "front_en": "Name the Puranas of Verses 1 and 2 in Bharatamahima.",
  "back_hi": "श्लोक 1 = विष्णु पुराण · श्लोक 2 = भागवत पुराण (दोनों पौराणिक पद्य; शेष 3 आधुनिक पद्य हैं)।",
  "back_en": "Verse 1 = Vishnu Purana · Verse 2 = Bhagavata Purana (plus 3 modern verses).",
  "pronunciation_hi": "वि-ष्णु पु-रा-ण · भा-ग-व-त पु-रा-ण",
  "mnemonic_hi": "ट्रिक याद रखें: वि-भा (1 विष्णु, 2 भागवत — भारत-महिमा)!",
  "mnemonic_en": "Initial hook: Vi-Bha (1st Vishnu, 2nd Bhagavata)!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'कठिन शब्दार्थ व संधि', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'अपवर्गः, वत्सला और स्पृहा शब्दों का सही अर्थ क्या है?',
    'What are the meanings of Apavargah, Vatsala, and Spriha?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अपवर्गः · वत्सला · स्पृहा — इन तीन मुख्य शब्दों का अर्थ बताइए।",
  "front_en": "Define Apavargah, Vatsala, and Spriha.",
  "back_hi": "अपवर्गः = मोक्ष (मुक्ति) · वत्सला = ममतामयी / स्नेहमयी · स्पृहा = प्रबल इच्छा या अभिलाषा।",
  "back_en": "Apavargah = Liberation (Moksha) · Vatsala = Affectionate motherly · Spriha = Keen longing.",
  "pronunciation_hi": "अ-प-व-र्गः · व-त्स-ला · स्पृ-हा",
  "mnemonic_hi": "स्वर्गापवर्ग = स्वर्ग और मोक्ष; निर्मला वत्सला मातृभूमि = पवित्र ममतामयी माँ!",
  "mnemonic_en": "Pair them with lines: Svarga + Apavarga; Nirmala + Vatsala Matribhumi!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'श्लोक-अर्थ मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के संस्कृत पद को स्तंभ B के सही अर्थ/स्रोत से मिलाएँ:',
    'Match each Sanskrit expression in Column A with its right source/meaning in Column B:',
    NULL, NULL,
    'पुराण नाम, अनीयर् व शब्दार्थ सही जोड़ें।', 'Pair Purana source, river synonym, and sandhi properly.',
    'गायन्ति देवाः = विष्णु पुराण, अहो अमीषाम् = भागवत पुराण, आपगाभिः = नदियों से, जगत् + गौरवम् = जगद्गौरवम्।', 'All 4 matches reflect Chapter 5 directly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match the Bharatamahima phrases",
  "pairs": [
    {
      "id": "s5-m1",
      "left_hi": "गायन्ति देवाः किल गीतकानि",
      "left_en": "Gayanti devah kila gitakani",
      "right_hi": "विष्णु पुराण (प्रथम पद्य)",
      "right_en": "Vishnu Purana (Verse 1)"
    },
    {
      "id": "s5-m2",
      "left_hi": "अहो अमीषां किमकारि शोभनम्",
      "left_en": "Aho amisham kimakari",
      "right_hi": "भागवत पुराण (द्वितीय पद्य)",
      "right_en": "Bhagavata Purana (Verse 2)"
    },
    {
      "id": "s5-m3",
      "left_hi": "शुभाभिः आपगाभिः सेविता",
      "left_en": "Shubhabhih apagabhih",
      "right_hi": "पवित्र नदियों के द्वारा सेवित",
      "right_en": "Served by auspicious rivers"
    },
    {
      "id": "s5-m4",
      "left_hi": "जगत् + गौरवम्",
      "left_en": "Jagat + gauravam",
      "right_hi": "जगद्गौरवम् (जश्त्व संधि)",
      "right_en": "Jagadgauravam (world-pride)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'पद्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही श्लोकांश सजाएँ: "देवता लोग निश्चय ही गीत गाते हैं।"',
    'Arrange the famous opening verse words: "Deities surely sing songs..."',
    NULL, NULL,
    'क्रिया "गायन्ति", कर्ता "देवाः", अव्यय "किल" और कर्म "गीतकानि" क्रम से रखें।', 'Follow "गायन्ति देवाः किल गीतकानि" in verse meter.',
    'विष्णु पुराण का प्रथम चरण: "गायन्ति देवाः किल गीतकानि"।', 'Opening line: "गायन्ति देवाः किल गीतकानि".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "देवतागण निश्चय ही गीत गाते हैं (भारतभूमि की महिमा में)।",
  "prompt_en": "Assemble the opening Sanskrit line of Bharatamahima",
  "grammar_formula": "क्रिया (गायन्ति) + कर्ता बहुवचन (देवाः) + निश्चयाव्यय (किल) + कर्म (गीतकानि)",
  "tokens": [
    "गायन्ति",
    "देवाः",
    "किल",
    "गीतकानि"
  ],
  "distractors": [
    "गायति",
    "नराः"
  ],
  "correct_sentence": "गायन्ति देवाः किल गीतकानि",
  "pronunciation_hi": "गा-य-न्ति दे-वाः कि-ल गी-त-का-नि"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'अनुच्छेद वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'संस्कृत अनुच्छेद वाक्य बनाएँ: "यह भारतभूमि निर्मल और ममतामयी है।"',
    'Build the textbook sentence: "This Motherland India is pure and affectionate."',
    NULL, NULL,
    'स्त्रीलिंग सर्वनाम "इयं" से शुरू करें और "निर्मला वत्सला मातृभूमिः" जोड़ें।', 'Order: "इयं निर्मला वत्सला मातृभूमिः प्रसिद्धा सदा भारती वर्षमेतत्" starter phrase.',
    'श्लोक 3 का आरम्भ: "इयं निर्मला वत्सला मातृभूमिः"।', 'Verse 3 opening: "इयं निर्मला वत्सला मातृभूमिः".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "यह पवित्र और ममतामयी भारत मातृभूमि है।",
  "prompt_en": "Arrange the opening words of Verse 3 praising the Motherland",
  "grammar_formula": "सर्वनाम स्त्री. (इयम्) + विशेषण 1 (निर्मला) + विशेषण 2 (वत्सला) + संज्ञा (मातृभूमिः)",
  "tokens": [
    "इयं",
    "निर्मला",
    "वत्सला",
    "मातृभूमिः"
  ],
  "distractors": [
    "अयं",
    "नराः"
  ],
  "correct_sentence": "इयं निर्मला वत्सला मातृभूमिः",
  "pronunciation_hi": "इ-यं नि-र्म-ला व-त्स-ला मा-तृ-भू-मिः"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'भावार्थ चयन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'विष्णु पुराण के प्रथम श्लोक ("गायन्ति देवाः...") का शुद्ध और पूर्ण भावार्थ पहचानें:',
    'Select the accurate meaning of the Vishnu Purana opening verse of Bharatamahima:',
    NULL, NULL,
    '"स्वर्गापवर्गास्पदमार्गभूते" और "सुरत्वात्" शब्दों के अर्थ पर ध्यान दें।', 'Look for Svarga, Apavarga (Moksha), and gods singing about rebirth in Bharata.',
    'देवता गीत गाकर कहते हैं कि जो मनुष्य देवत्व (स्वर्ग सुख) से पुनः स्वर्ग व मोक्ष के मार्ग रूप भारतभूमि पर जन्म लेते हैं, वे धन्य हैं।', 'Deities praise humans fortunate enough to take birth on India’s path to heaven and Moksha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "श्लोक भावार्थ परीक्षण: \"स्वर्गापवर्गास्पदमार्गभूते...\"",
  "scene_title_en": "Verse Interpretation Check: Vishnu Purana Shloka 1",
  "prompt_hi": "नीचे दिए गए 4 भावार्थों में से कौन-सा भावार्थ बोर्ड परीक्षा के लिए सर्वाधिक सटीक है?",
  "prompt_en": "Pick the fully accurate translation of the opening Vishnu Purana stanza:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Sparkles",
      "label_hi": "देवता गीत गाते हैं कि वे मनुष्य धन्य हैं जो स्वर्ग और मोक्ष (अपवर्ग) देने वाली इस भारतभूमि पर जन्म लेते हैं।",
      "label_en": "Gods sing that humans born on Bharata’s soil — gateway to heaven and liberation — are truly blessed."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "देवता कहते हैं कि भारत में जन्म लेने वाले लोगों को कभी स्वर्ग नहीं मिलता।",
      "label_en": "Deities claim Indians cannot attain heaven."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "केवल समुद्र पार रहने वाले लोग ही देवता के गीत सुन सकते हैं।",
      "label_en": "Only people across the oceans hear divine songs."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "भारत में किसी नदी या पर्वत का वर्णन पुराणों में नहीं किया गया है।",
      "label_en": "Puranas never describe India’s sacred geography."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'पद्य संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'भारतमहिमा पाठ में कुल कितने पद्य (श्लोक) संकलित हैं?',
    'How many verses in total are compiled in the chapter "Bharatamahima"?',
    $json$[{"key":"A","text_hi":"तीन","text_en":"Three"},{"key":"B","text_hi":"पाँच","text_en":"Five"},{"key":"C","text_hi":"सात","text_en":"Seven"},{"key":"D","text_hi":"दस","text_en":"Ten"}]$json$::jsonb, 'B',
    '2 पौराणिक + 3 आधुनिक पद्य जोड़ें।', 'Add 2 Puranic + 3 Modern stanzas.',
    'भारतमहिमा पाठ में कुल **पाँच (5)** पद्य संकलित हैं (2 पौराणिक तथा 3 आधुनिक)।', 'Total 5 verses (2 Puranic + 3 Modern).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'प्रथम पद्य स्रोत MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"गायन्ति देवाः किल गीतकानि..." श्लोक किस पुराण से उद्धृत है?',
    'From which Purana is "Gayanti devah kila gitakani..." taken?',
    $json$[{"key":"A","text_hi":"मत्स्य पुराण से","text_en":"Matsya Purana"},{"key":"B","text_hi":"भागवत पुराण से","text_en":"Bhagavata Purana"},{"key":"C","text_hi":"गरुड़ पुराण से","text_en":"Garuda Purana"},{"key":"D","text_hi":"विष्णु पुराण से","text_en":"Vishnu Purana"}]$json$::jsonb, 'D',
    'यह पाठ का पहला पद्य है।', 'Recall the source of the very first stanza.',
    'भारतमहिमा पाठ का प्रथम पद्य **विष्णु पुराण** से उद्धृत है।', 'Verse 1 is quoted from the Vishnu Purana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'द्वितीय पद्य स्रोत MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'किसकी महिमा सर्वत्र गाई जाती है?',
    'Whose glory is sung everywhere by gods and humans alike?',
    $json$[{"key":"A","text_hi":"श्रीलंका की","text_en":"Sri Lanka"},{"key":"B","text_hi":"नेपाल की","text_en":"Nepal"},{"key":"C","text_hi":"भारत की","text_en":"India (Bharata)"},{"key":"D","text_hi":"पाकिस्तान की","text_en":"Pakistan"}]$json$::jsonb, 'C',
    '"इयं निर्मला वत्सला मातृभूमिः प्रसिद्धा सदा भारती वर्षमेतत्"।', 'Look at the chapter title itself!',
    'भारतवर्ष की महिमा सर्वत्र गाई जाती है — देवता भी इसका गुणगान करते हैं।', 'The glory of Bharata (India) is sung everywhere.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'मातृभूमि विशेषण MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'भारतभूमि किससे सेवित है?',
    'By what natural features is the land of Bharata served according to Verse 4?',
    $json$[{"key":"A","text_hi":"सागर, पर्वत, निर्झर और नदियों से","text_en":"Oceans, mountains, waterfalls, and rivers"},{"key":"B","text_hi":"केवल मरुस्थल से","text_en":"Only deserts"},{"key":"C","text_hi":"केवल बर्फ से","text_en":"Only ice"},{"key":"D","text_hi":"केवल मैदानों से","text_en":"Only plains"}]$json$::jsonb, 'A',
    '"सागरैः रम्यरूपा वनैः पर्वतैर्निर्झरैर्भव्यभूतिः वहन्तीभिरिषा शुभा चापगाभिः"।', 'Count all four: sagaraih, vanaih/parvataih, nirjharaih, apagabhih.',
    'भारत की भूमि सागर, पर्वत, वन, झरनों (निर्झर) और शुभ नदियों (आपगा) से सेवित है।', 'It is graced by oceans, mountains, forests, waterfalls, and rivers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'सामाजिक एकता MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'विभिन्न धर्म और जाति के लोग भारत में किस भाव का वहन करते हुए निवास करते हैं?',
    'Bearing what spirit do people of various castes and religions live in India?',
    $json$[{"key":"A","text_hi":"वैरभाव का","text_en":"Enmity"},{"key":"B","text_hi":"एकत्वभाव (एकता) का","text_en":"Unity / Oneness (Ekatvabhava)"},{"key":"C","text_hi":"कलह का","text_en":"Strife"},{"key":"D","text_hi":"भय का","text_en":"Fear"}]$json$::jsonb, 'B',
    '"विभिन्नजातिधर्मप्रभेदैः _____ वहन्तो वसन्ति"।', 'Recall "_____ vahanto vasanti" in Verse 3.',
    'यहाँ विविध धर्म-जाति के लोग **एकत्वभाव (एकता का भाव)** वहन करते हुए निवास करते हैं।', 'They live together carrying the spirit of unity (ekatvabhava).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'व्याकरण संधि MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"भवेद्देशभक्तिः" / "जगद्गौरवम्" में कौन-सी संधि प्रयुक्त हुई है?',
    'Which Sandhi operates in "Jagadgauravam" (जगत् + गौरवम्)?',
    $json$[{"key":"A","text_hi":"दीर्घ स्वर संधि","text_en":"Dirgha Svara Sandhi"},{"key":"B","text_hi":"वृद्धि स्वर संधि","text_en":"Vriddhi Svara Sandhi"},{"key":"C","text_hi":"विसर्ग संधि","text_en":"Visarga Sandhi"},{"key":"D","text_hi":"व्यंजन संधि (जश्त्व)","text_en":"Consonant (Jashtva) Sandhi"}]$json$::jsonb, 'D',
    'प्रथम वर्ण "त्" अपने ही वर्ग के तृतीय वर्ण "द्" में बदला है!', 'First consonant "त" changes to third consonant "द" before "ग"!',
    'जगत् + गौरवम् में झलां जशोऽन्ते सूत्र से त् का द् होकर "जगद्गौरवम्" बना — यह जश्त्व व्यंजन संधि है।', 'त -> द before voiced ग is Jashtva Consonant Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'Exam Pool: भागवत पुराण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    '"अहो अमीषां किमकारि शोभनं..." पद्य किस पुराण से संकलित है?',
    'From which Purana is "Aho amisham kimakari shobhanam..." quoted?',
    $json$[{"key":"A","text_hi":"भागवत पुराण","text_en":"Bhagavata Purana"},{"key":"B","text_hi":"विष्णु पुराण","text_en":"Vishnu Purana"},{"key":"C","text_hi":"स्कन्द पुराण","text_en":"Skanda Purana"},{"key":"D","text_hi":"वामन पुराण","text_en":"Vamana Purana"}]$json$::jsonb, 'A',
    'भारतमहिमा पाठ का दूसरा पद्य जिसमें मुकुन्द-सेवा का उल्लेख है।', 'The second stanza mentioning Mukunda-seva.',
    '"अहो अमीषां..." पद्य **भागवत पुराण** से उद्धृत है।', 'Verse 2 comes from the Bhagavata Purana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'Exam Pool: देशभक्ति लक्ष्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'भारतमहिमा पाठ के अंतिम पद्य के अनुसार सभी लोगों की देशभक्ति कैसी होनी चाहिए?',
    'According to Verse 5, what kind of patriotism should all citizens possess?',
    $json$[{"key":"A","text_hi":"स्वार्थपूर्ण","text_en":"Selfish"},{"key":"B","text_hi":"सीमित","text_en":"Limited"},{"key":"C","text_hi":"आदर्श व आकर्षक (परादर्शरूपा)","text_en":"Exemplary and inspiring (Paradarsharupa)"},{"key":"D","text_hi":"निष्क्रिय","text_en":"Passive"}]$json$::jsonb, 'C',
    '"भवेद्देशभक्तिः समेषां जनानां परादर्शरूपा सदावर्जनीया"।', 'Translate "paradarsharupa sada avarjaniya".',
    'सभी जनों की देशभक्ति दूसरों के लिए **आदर्श (परादर्शरूपा)** और सर्वदा प्रशंसनीय होनी चाहिए।', 'Citizens’ patriotism should be an inspiring ideal (Paradarsharupa).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'देवता लोग भारत देश का गुणगान क्यों करते हैं? (पौराणिक श्लोकों के आधार पर लिखें)',
    'Why do even the gods sing the praise of Bharata (India)?',
    NULL, NULL,
    'स्वर्ग-मोक्ष (अपवर्ग) मार्ग और श्रीहरि (मुकुन्द) की सेवा का अवसर लिखें।', 'Mention path to Svarga/Moksha and birth fit for serving Lord Hari.',
    NULL, NULL,
    'विष्णु पुराण और भागवत पुराण के अनुसार देवता लोग भारतवर्ष का गुणगान इसलिए करते हैं क्योंकि **भारत की भूमि स्वर्ग और अपवर्ग (मोक्ष) प्रदान करने का मार्ग** है। इस पावन धरा पर जन्म लेने वाले मनुष्य **श्रीहरि (मुकुन्द) की सेवा करने तथा सत्कर्म द्वारा मोक्ष पाने के योग्य** बन जाते हैं, इसलिए स्वयं देवता भी यहाँ जन्म लेने की इच्छा (स्पृहा) रखते हैं।', 'According to the Vishnu and Bhagavata Puranas, gods praise India because **Bharata-bhumi is the direct gateway to both heaven (Svarga) and final liberation (Apavarga/Moksha)**. Human birth here offers the blessed privilege of serving Lord Mukunda, which even deities desire.',
    $json$[{"cue_hi":"स्वर्ग और मोक्ष (अपवर्ग) का मार्ग","cue_en":"Gateway to Svarga & Moksha"},{"cue_hi":"मुकुन्द (हरि) सेवा के योग्य जन्म की स्पृहा","cue_en":"Fit for Hari-seva"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्वर्ग व मोक्ष का मार्ग होने का उल्लेख (विष्णु पुराण)","criterion_en":"States India as path to heaven and Moksha"},{"step_no":2,"marks":1,"criterion_hi":"श्रीहरि-सेवा व देवताओं की जन्म-इच्छा लिखने पर","criterion_en":"Mentions Hari-seva & gods’ longing"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0005-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch5', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2022',
    '"भारतमहिमा" पाठ के पाँचों पद्यों का मुख्य संदेश लिखते हुए भारत की प्राकृतिक एवं सांस्कृतिक विशेषताओं का वर्णन करें।',
    'Summarize all 5 verses of Bharatamahima and describe India’s natural and cultural greatness.',
    NULL, NULL,
    '2 पौराणिक श्लोक, निर्मला-वत्सला एकता, सागर-पर्वत-नदी और आदर्श देशभक्ति स्पष्ट करें।', 'Cover Puranic glory, cultural unity, geography, and patriotism.',
    NULL, NULL,
    '**"भारतमहिमा"** पाठ में दो पौराणिक एवं तीन आधुनिक पद्यों द्वारा भारत की दिव्य महिमा गाई गई है:

1. **पौराणिक गौरव (विष्णु व भागवत पुराण):** देवता गीत गाते हैं कि वे मनुष्य धन्य हैं जो स्वर्ग और मोक्ष के मार्ग इस भारतभूमि पर जन्म लेते हैं। श्रीहरि की सेवा के योग्य इस जन्म के लिए स्वयं देवगण भी तरसते हैं।
2. **सांस्कृतिक एकता:** यह *निर्मला* और *वत्सला* मातृभूमि है, जहाँ विविध धर्म, जाति और भाषाओं के लोग भेदभाव भुलाकर **एकत्वभाव** से रहते हैं।
3. **प्राकृतिक वैभव:** हमारी विशाल धरा सागरों, पर्वतों, सुन्दर वनों, झरनों और बहती नदियों से सदैव सेवित है।
4. **आदर्श देशभक्ति:** विश्व के गौरव इस भारतवर्ष की रक्षा व सेवा हेतु प्रत्येक नागरिक में **सर्वोत्कृष्ट, अनुकरणीय देशभक्ति** होनी चाहिए।', '**"Bharatamahima"** celebrates India through 2 Puranic and 3 modern verses:

1. **Puranic Blessings:** Gods declare human birth on Indian soil blessed because it leads to heaven, Moksha, and the service of Lord Hari.
2. **Unity in Diversity:** Our pure (*Nirmala*) and loving (*Vatsala*) Motherland unites diverse castes and faiths in harmony (*Ekatvabhava*).
3. **Natural Splendour:** Oceans, mountains, forests, waterfalls, and pure rivers adorn India.
4. **Patriotic Duty:** Every citizen should uphold exemplary, selfless patriotism for India, the pride of the world.',
    $json$[{"cue_hi":"विष्णु पुराण: गायन्ति देवाः (स्वर्ग व मोक्ष)","cue_en":"Vishnu Purana: Gods sing"},{"cue_hi":"भागवत पुराण: मुकुन्द सेवा जन्म","cue_en":"Bhagavata: Hari-seva"},{"cue_hi":"निर्मला वत्सला एकता + सागर-पर्वत-नदियाँ","cue_en":"Unity & rich geography"},{"cue_hi":"जगद्गौरव भारत व आदर्श देशभक्ति","cue_en":"Exemplary patriotism"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"दोनों पौराणिक श्लोकों का अर्थ व स्रोत","criterion_en":"Explains both Puranic verses & sources"},{"step_no":2,"marks":1.5,"criterion_hi":"विविधता में एकता (निर्मला, वत्सला, एकत्वभाव)","criterion_en":"Describes cultural unity"},{"step_no":3,"marks":1,"criterion_hi":"प्राकृतिक शोभा (सागर, पर्वत, वन, झरने, नदियाँ)","criterion_en":"Mentions geography"},{"step_no":4,"marks":1,"criterion_hi":"विश्वगौरव व आदर्श देशभक्ति निष्कर्ष","criterion_en":"Concludes with patriotism ideal"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-SAN-CH6 — Bharatiya Sanskarah (The Sixteen Sacred Hindu Samskaras)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारतीयसंस्काराः (षोडश = 16)",
  "title_en": "30-Second Mindmap: The 16 Bharatiya Samskaras",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san6-root",
    "label_hi": "भारतीयसंस्काराः (16)",
    "label_en": "16 Samskaras (5 Stages)",
    "subtitle_hi": "पीयूषम्-2, पाठ 6 · अर्थ: परिमार्जन (दोष दूर करना व गुण जोड़ना)",
    "subtitle_en": "Piyusham-2, Ch 6 · Meaning: Purification & Personality Refinement"
  },
  "branches": [
    {
      "id": "san6-b1",
      "label_hi": "1. जन्मपूर्व (3) व शैशव (6)",
      "label_en": "1. Pre-Birth (3) & Childhood (6)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san6-b1a",
          "label_hi": "जन्मपूर्व (3): गर्भाधान, पुंसवन, सीमन्तोन्नयन",
          "label_en": "Pre-Birth (3): Garbhadhana, Pumsavana, Simantonnayana"
        },
        {
          "id": "san6-b1b",
          "label_hi": "शैशव (6): जातकर्म, नामकरण, निष्क्रमण, अन्नप्राशन, चूड़ाकर्म, कर्णवेध",
          "label_en": "Childhood (6): Jatakarma, Namakarana, Nishkramana, Annaprashana, Chudakarma, Karnavedha"
        }
      ]
    },
    {
      "id": "san6-b2",
      "label_hi": "2. शैक्षणिक संस्कार (5)",
      "label_en": "2. Education Samskaras (5)",
      "color": "#059669",
      "children": [
        {
          "id": "san6-b2a",
          "label_hi": "1. अक्षरारम्भ (अक्षर-अंक लिखना) · 2. उपनयन (गुरु द्वारा शिष्य को घर ले जाना)",
          "label_en": "Akshararambha (writing), Upanayana (sacred initiation by Guru)"
        },
        {
          "id": "san6-b2b",
          "label_hi": "3. वेदारम्भ · 4. केशान्त (गोदान मुख्य कर्म) · 5. समावर्तन (गृहस्थ प्रवेश की आज्ञा)",
          "label_en": "Vedarambha, Keshanta (Godana), Samavartana (graduation)"
        }
      ]
    },
    {
      "id": "san6-b3",
      "label_hi": "3. विवाह (1) व मरणोत्तर (1)",
      "label_en": "3. Marriage (1) & Post-Death (1)",
      "color": "#D97706",
      "children": [
        {
          "id": "san6-b3a",
          "label_hi": "विवाह = गृहस्थ जीवन का पवित्र प्रवेश (प्रमुख विधि: सप्तपदी, कन्यादान, सिन्दूरदान, लाजाहोम)",
          "label_en": "Vivaha: Kanyadana, Panigrahana, Lajahoma, Saptapadi, Sinduradana"
        },
        {
          "id": "san6-b3b",
          "label_hi": "मरणोत्तर = अन्त्येष्टि संस्कार (1 — मृत्यु के उपरांत अन्तिम संस्कार)",
          "label_en": "Post-Death: Antyeshti Samskara (1)"
        }
      ]
    },
    {
      "id": "san6-b4",
      "label_hi": "4. गणित जाँच (3+6+5+1+1 = 16)",
      "label_en": "4. Total Check (3+6+5+1+1 = 16)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san6-b4a",
          "label_hi": "वेद-गुरु व बड़ों के आशीर्वाद से \"संस्कार\" गुणों का आधान व दोषों का परिमार्जन करते हैं",
          "label_en": "Root concept: Samskaras cultivate virtues and remove flaws"
        },
        {
          "id": "san6-b4b",
          "label_hi": "पक्का बोर्ड सूत्र: 3 + 6 + 5 + 1 + 1 = 16 संस्कार (5 मुख्य वर्ग)",
          "label_en": "Formula: 3 + 6 + 5 + 1 + 1 = 16 Samskaras across 5 categories"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san6-sec1",
    "order": 1,
    "heading_hi": "1. संस्कार क्या है? जीवन के 5 वर्गों में 16 संस्कारों का संपूर्ण मानचित्र",
    "heading_en": "1. Meaning of \"Samskara\" & Visual Map of All 16 Across 5 Life Stages",
    "analogy_hi": "बिहार के हर घर में बच्चे के जन्म से पहले **सधौर (सीमन्तोन्नयन)**, छठी के बाद **नामकरण**, पहली बार खीर खिलाने का **अन्नप्राशन**, फिर **मुण्डन (चूड़ाकर्म)**, **जनेऊ (उपनयन)**, और **विवाह में मण्डप-कन्यादान-सिन्दूरदान** आज भी होता है! **संस्कार** का अर्थ ही है — जैसे कच्चे सोने को तपाकर शुद्ध गहना बनाया जाता है, वैसे ही जन्म से मृत्यु तक मनुष्य के **गुणों का विकास और दोषों की शुद्धि** करना!",
    "analogy_en": "Bihar families live these traditions every day — *Annaprashana*, *Chudakarma (Mundan)*, *Upanayana*, and *Vivaha* (*Kanyadana, Saptapadi, Sinduradana*). Just as gold is refined by fire, the **16 Samskaras** refine human character from before birth until after death!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "षोडश संस्कार (16) = 5 जीवन-अवस्थाओं का गणितीय आरेख (3 + 6 + 5 + 1 + 1)",
      "title_en": "Visual Architecture of the 16 Samskaras Across 5 Life Stages",
      "caption_hi": "जन्म से पहले (3) → बचपन (6) → विद्याध्ययन (5) → गृहस्थ विवाह (1) → मरणोत्तर अन्त्येष्टि (1) = कुल 16 संस्कार।",
      "caption_en": "3 Pre-birth + 6 Childhood + 5 Education + 1 Marriage + 1 Post-death = 16 Samskaras.",
      "viewBox": "0 0 650 230",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 24,
          "width": 112,
          "height": 150,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 71,
          "y": 50,
          "text_hi": "1. जन्मपूर्व",
          "text_en": "1. Pre-Birth",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 71,
          "y": 78,
          "text_hi": "संख्या: 3",
          "text_en": "Count: 3",
          "fill": "#D97706",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 71,
          "y": 105,
          "text_hi": "गर्भाधान",
          "text_en": "Garbhadhana",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 71,
          "y": 125,
          "text_hi": "पुंसवन",
          "text_en": "Pumsavana",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 71,
          "y": 145,
          "text_hi": "सीमन्तोन्नयन",
          "text_en": "Simantonnayana",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 142,
          "y": 24,
          "width": 118,
          "height": 150,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 201,
          "y": 50,
          "text_hi": "2. शैशव",
          "text_en": "2. Childhood",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 201,
          "y": 78,
          "text_hi": "संख्या: 6",
          "text_en": "Count: 6",
          "fill": "#D97706",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 201,
          "y": 103,
          "text_hi": "जातकर्म, नामकरण",
          "text_en": "Jata, Nama",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 201,
          "y": 123,
          "text_hi": "निष्क्रमण, अन्नप्राशन",
          "text_en": "Nishkrama, Anna",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 201,
          "y": 143,
          "text_hi": "चूड़ाकर्म, कर्णवेध",
          "text_en": "Chuda, Karna",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 275,
          "y": 24,
          "width": 124,
          "height": 150,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 337,
          "y": 50,
          "text_hi": "3. शिक्षा",
          "text_en": "3. Education",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 337,
          "y": 78,
          "text_hi": "संख्या: 5",
          "text_en": "Count: 5",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 337,
          "y": 103,
          "text_hi": "अक्षरारम्भ, उपनयन",
          "text_en": "Akshara, Upanayan",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 337,
          "y": 123,
          "text_hi": "वेदारम्भ, केशान्त",
          "text_en": "Veda, Keshanta",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 337,
          "y": 143,
          "text_hi": "समावर्तन",
          "text_en": "Samavartana",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 414,
          "y": 24,
          "width": 112,
          "height": 150,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 470,
          "y": 50,
          "text_hi": "4. गृहस्थ",
          "text_en": "4. Marriage",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 470,
          "y": 78,
          "text_hi": "संख्या: 1",
          "text_en": "Count: 1",
          "fill": "#D97706",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 470,
          "y": 105,
          "text_hi": "विवाह संस्कार",
          "text_en": "Vivaha",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 470,
          "y": 125,
          "text_hi": "कन्यादान, सप्तपदी",
          "text_en": "Kanyadan, Saptapadi",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 470,
          "y": 145,
          "text_hi": "सिन्दूरदान आदि",
          "text_en": "Sinduradana",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 541,
          "y": 24,
          "width": 96,
          "height": 150,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 589,
          "y": 50,
          "text_hi": "5. मरणोत्तर",
          "text_en": "5. Final",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 589,
          "y": 78,
          "text_hi": "संख्या: 1",
          "text_en": "Count: 1",
          "fill": "#D97706",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 589,
          "y": 115,
          "text_hi": "अन्त्येष्टि",
          "text_en": "Antyeshti",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 589,
          "y": 138,
          "text_hi": "अंतिम संस्कार",
          "text_en": "Funeral rite",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 325,
          "y": 206,
          "text_hi": "कुल षोडश संस्कार = 3 + 6 + 5 + 1 + 1 = 16",
          "text_en": "Total 16 Samskaras = 3 + 6 + 5 + 1 + 1",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### \"संस्कार\" का मौलिक अर्थ और उद्देश्य\n- भारतीय संस्कृति की सबसे बड़ी विशेषता यह है कि जीवन में समय-समय पर **संस्कार** अनुष्ठित होते हैं।\n- **संस्कार का अर्थ:** **परिमार्जन** (दोषों को दूर करना) और **गुणाधान** (नए सद्गुणों को जोड़ना) — जिससे मानव का व्यक्तित्व (व्यक्तित्वरचना) निखरता है।\n- प्राचीन ऋषियों का मानना था कि संस्कारों से जीवन **पवित्र (पावनम्)** होता है, वेदमन्त्रों का पाठ, बड़ों का आशीर्वाद, हवन व परिवार-समाज का मिलन होता है।",
    "concept_md_en": "### Why Samskaras Matter in Indian Culture\n- Sanskrit literature often describes India through its living Samskaras, which perform **dosha-apanayana** (removing flaws) and **gunadhana** (cultivating virtues) throughout life.",
    "exam_tip_hi": "सारा संख्या-गणित याद रखें: **जन्मपूर्व = 3**, **शैशव = 6**, **शिक्षा = 5**, **विवाह = 1**, **मरणोत्तर = 1**, कुल = **16 (षोडश)**!",
    "exam_tip_en": "Exact 5-stage formula: **Pre-birth 3 + Childhood 6 + Education 5 + Marriage 1 + Death 1 = 16**.",
    "glossary_terms": [
      {
        "term_hi": "षोडश (षो-ड-श)",
        "term_en": "Shodasha",
        "pronunciation_hi": "षोडश",
        "definition_hi": "सोलह (16) — भारतीय संस्कारों की कुल संख्या।",
        "definition_en": "Sixteen (16)."
      },
      {
        "term_hi": "परिमार्जनम् (प-रि-मा-र्ज-नम्)",
        "term_en": "Parimarjanam",
        "pronunciation_hi": "परिमार्जनम्",
        "definition_hi": "दोषों को साफ कर शुद्ध बनाना (संस्कार का मुख्य कार्य)।",
        "definition_en": "Refinement / cleansing of flaws."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय जीवन में कुल कितने संस्कार हैं और उन्हें कितने वर्गों में बाँटा गया है?",
      "q_en": "How many total Samskaras exist, divided into how many broad categories?",
      "answer_hi": "कुल **16 (षोडश)** संस्कार हैं, जिन्हें **5 मुख्य वर्गों** में बाँटा गया है।",
      "answer_en": "Total **16** Samskaras grouped into **5** categories."
    }
  },
  {
    "id": "san6-sec2",
    "order": 2,
    "heading_hi": "2. जन्मपूर्व (3) एवं शैशव (6) संस्कारों की विस्तृत जानकारी",
    "heading_en": "2. Deep Dive: Pre-Birth (3) & Childhood (6) Samskaras",
    "analogy_hi": "माता के गर्भ में शिशु आते ही उसकी रक्षा, अच्छी बुद्धि और माता की प्रसन्नता के लिए तीन **जन्मपूर्व संस्कार** किए जाते हैं। फिर जन्म होते ही घी-शहद चटाने से लेकर छठी/नामकरण, बाहर सूर्य-दर्शन और छह महीने पर पहली बार अन्न चखाने तक छह **शैशव संस्कार** मनाए जाते हैं!",
    "analogy_en": "Even before birth, parents nurture the unborn child with 3 pre-natal rites, followed after birth by 6 loving childhood milestones ending with ear-piercing (*Karnavedha*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रथम 9 संस्कार: जन्मपूर्व (3) एवं शैशव (6) — नाम व उद्देश्य",
      "title_en": "First 9 Samskaras (Pre-Birth & Childhood)",
      "headers_hi": [
        "वर्ग",
        "संस्कार नाम",
        "मुख्य उद्देश्य / अर्थ"
      ],
      "headers_en": [
        "Stage",
        "Samskara Name",
        "Core Purpose"
      ],
      "rows": [
        {
          "cells_hi": [
            "जन्मपूर्व 1–3",
            "गर्भाधान, पुंसवन, सीमन्तोन्नयन",
            "गर्भ रक्षा, गर्भस्थ शिशु में संस्कारारोपण व गर्भवती की प्रसन्नता"
          ],
          "cells_en": [
            "Pre-birth 1–3",
            "Garbhadhana, Pumsavana, Simantonnayana",
            "Protection, prenatal character, mother’s joy"
          ]
        },
        {
          "cells_hi": [
            "शैशव 1–2",
            "जातकर्म एवं नामकरण",
            "जन्म पर मंगल कार्य तथा शिशु का शुभ नाम रखना"
          ],
          "cells_en": [
            "Childhood 1–2",
            "Jatakarma & Namakarana",
            "Birth welcome & naming ceremony"
          ]
        },
        {
          "cells_hi": [
            "शैशव 3–4",
            "निष्क्रमण एवं अन्नप्राशन",
            "पहली बार घर से बाहर दर्शन व ठोस अन्न चखाना"
          ],
          "cells_en": [
            "Childhood 3–4",
            "Nishkramana & Annaprashana",
            "First outing & first solid grain meal"
          ]
        },
        {
          "cells_hi": [
            "शैशव 5–6",
            "चूड़ाकर्म एवं कर्णवेध",
            "मुण्डन (बाल कटवाना) तथा कान छिदवाना"
          ],
          "cells_en": [
            "Childhood 5–6",
            "Chudakarma & Karnavedha",
            "First tonsure (haircut) & ear piercing"
          ]
        }
      ]
    },
    "concept_md_hi": "### जन्मपूर्व और शैशव संस्कार (बोर्ड परीक्षा फोकस)\n1. **जन्मपूर्व संस्कार (3):** गर्भाधानम्, पुंसवनम्, सीमन्तोन्नयनम्।\n   - *उद्देश्य:* गर्भरक्षा, गर्भस्थे संस्कारारोपणम् (गर्भ में ही सद्गुण डालना), गर्भवती महिला की प्रसन्नता बनाए रखना।\n2. **शैशव संस्कार (6):** जातकर्म, नामकरणम्, निष्क्रमणम्, अन्नप्राशनम्, चूड़ाकर्म, कर्णवेधश्च।\n   - *ध्यान दें:* \"चूड़ाकर्म\" को बिहार में आम बोलचाल में **मुण्डन** कहा जाता है, और \"सीमन्तोन्नयन\" को **सधौर** से जोड़कर समझा जा सकता है।",
    "concept_md_en": "### Pre-Birth (3) & Childhood (6) Details\n- Pre-birth rites aim at *garbha-raksha* (safety of the womb), implanting good values, and keeping the expectant mother cheerful.\n- Childhood rites celebrate welcome (*Jatakarma*), name (*Namakarana*), sun/moon viewing (*Nishkramana*), first grain (*Annaprashana*), tonsure (*Chudakarma*), and ear-piercing (*Karnavedha*).",
    "exam_tip_hi": "बोर्ड में पूछा जाता है: **\"अक्षरारम्भ\" कैसा संस्कार है?** सावधान! अक्षरारम्भ शैशव नहीं बल्कि **शिक्षा संस्कार (पहला)** है, जबकि **चूड़ाकर्म** व **कर्णवेध** शैशव हैं!",
    "exam_tip_en": "Classic trap: **Akshararambha** is an **Education** samskara (not Childhood), while **Chudakarma** & **Karnavedha** belong to **Childhood**!",
    "glossary_terms": [
      {
        "term_hi": "सीमन्तोन्नयनम् (सी-म-न्तो-न्न-य-नम्)",
        "term_en": "Simantonnayanam",
        "pronunciation_hi": "सीमन्तोन्नयनम्",
        "definition_hi": "जन्मपूर्व तीसरा संस्कार (गर्भवती की प्रसन्नता व गर्भ की पुष्टि हेतु)।",
        "definition_en": "3rd pre-birth rite for expectant mother’s wellbeing."
      },
      {
        "term_hi": "चूड़ाकर्म (चू-ड़ा-क-र्म)",
        "term_en": "Chudakarma",
        "pronunciation_hi": "चूड़ाकर्म",
        "definition_hi": "शैशव अवस्था में पहली बार शिशु के सिर के बाल उतरवाना (मुण्डन)।",
        "definition_en": "First ceremonial haircut / tonsure in childhood."
      }
    ],
    "quick_check": {
      "q_hi": "सप्तपदी, कर्णवेध और सीमन्तोन्नयन किस-किस वर्ग के संस्कार हैं?",
      "q_en": "Which categories do Saptapadi, Karnavedha, and Simantonnayana belong to?",
      "answer_hi": "सप्तपदी = **विवाह**, कर्णवेध = **शैशव**, सीमन्तोन्नयन = **जन्मपूर्व**।",
      "answer_en": "Saptapadi = Marriage; Karnavedha = Childhood; Simantonnayana = Pre-birth."
    }
  },
  {
    "id": "san6-sec3",
    "order": 3,
    "heading_hi": "3. शिक्षा संस्कार (5) — \"उपनयन\" से \"केशान्त (गोदान)\" व \"समावर्तन\" तक",
    "heading_en": "3. Education (5), Marriage Ceremonies & Post-Death Antyeshti",
    "analogy_hi": "प्राचीन भारत में गुरुकुल आज के हॉस्टल जैसा था — पर पहले दिन ही बच्चा गुरु के घर जाकर शिक्षा शुरू करता था जिसे **उपनयन** (*गुरु के समीप लाना*) कहते थे! पढ़ाई पूरी होने पर जब छात्र घर लौटता (जैसे आज दीक्षान्त समारोह / Convocation होता है), तो उसे **समावर्तन संस्कार** कहते थे — जहाँ गुरु उपदेश देते: *\"सत्यं वद, धर्मं चर!\"*",
    "analogy_en": "Think of **Upanayana** as school enrollment (bringing the pupil near the Guru) and **Samavartana** as graduation — when the Guru blesses the student with *\"Speak Truth, Walk Dharma\"* before returning to household life.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्राचीन शिक्षा संस्कारों के 5 पड़ाव (अक्षरारम्भ से समावर्तन)",
      "title_en": "The 5 Educational Samskaras (Guru-Shishya Journey)",
      "direction": "LR",
      "steps": [
        {
          "id": "ed-1",
          "label_hi": "1. अक्षरारम्भः",
          "label_en": "1. Akshararambha",
          "detail_hi": "अक्षर व अंक लिखना आरम्भ करना",
          "detail_en": "First learning of letters & numbers",
          "accent": "slate"
        },
        {
          "id": "ed-2",
          "label_hi": "2. उपनयनम्",
          "label_en": "2. Upanayana",
          "detail_hi": "गुरु द्वारा शिष्य को अपने घर (गुरुकुल) ले जाना (यज्ञोपवीत)",
          "detail_en": "Guru brings pupil near for sacred study",
          "accent": "indigo"
        },
        {
          "id": "ed-3",
          "label_hi": "3. वेदारम्भः",
          "label_en": "3. Vedarambha",
          "detail_hi": "गुरुगृह में वेद का अध्ययन शुरू करना",
          "detail_en": "Commencing Vedic study at Gurukula",
          "accent": "amber"
        },
        {
          "id": "ed-4",
          "label_hi": "4. केशान्त (गोदान)",
          "label_en": "4. Keshanta (Godana)",
          "detail_hi": "गुरुगृह में प्रथम क्षौरकर्म — मुख्य कर्म \"गोदान\" (गाय दान)",
          "detail_en": "First beard-shaving; chief act is gifting a cow (Godana)",
          "accent": "emerald"
        },
        {
          "id": "ed-5",
          "label_hi": "5. समावर्तनम्",
          "label_en": "5. Samavartana",
          "detail_hi": "पढ़ाई पूर्ण कर गृहस्थ जीवन में प्रवेश की आज्ञा",
          "detail_en": "Graduation blessing to enter Grihastha life",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "ed-1",
          "to": "ed-2",
          "label_hi": "गुरुकुल प्रवेश",
          "label_en": "Gurukula"
        },
        {
          "from": "ed-2",
          "to": "ed-3",
          "label_hi": "वेदाध्ययन",
          "label_en": "Vedas"
        },
        {
          "from": "ed-3",
          "to": "ed-4",
          "label_hi": "यौवन",
          "label_en": "Youth"
        },
        {
          "from": "ed-4",
          "to": "ed-5",
          "label_hi": "दीक्षान्त",
          "label_en": "Graduation"
        }
      ]
    },
    "concept_md_hi": "### शिक्षा के 5 व विवाह-मरणोत्तर के मुख्य परीक्षा बिंदु\n- **उपनयन का शाब्दिक अर्थ:** *गुरुणा शिष्यस्य स्वगृहे नयनम्* — गुरु के द्वारा शिष्य को अपने घर ले जाना।\n- **केशान्त संस्कार:** इसे **गोदान संस्कार** भी कहते हैं क्योंकि इसमें गाय का दान मुख्य कर्म होता था (*गोदानं मुख्यं कर्म*)।\n- **समावर्तन संस्कार:** गुरुगृह से गृहस्थ जीवन में प्रवेश (*गृहस्थजीवने प्रवेशः*) तथा गुरु के उपदेश (*सत्यं वद, धर्मं चर, स्वाध्यायान्मा प्रमदः*)।\n- **विवाह संस्कार (गृहस्थ जीवन):** इसमें अनेक मुख्य कर्मकाण्ड होते हैं — **वाग्दानम् (तिलक/बात पक्की), मण्डपनिर्माणम्, वधूगृहे वरपक्षस्य स्वागतम्, वरवध्वोः परस्परं निरीक्षणम्, कन्यादानम्, अग्निस्थापनम्, पाणिग्रहणम्, लाजाहोमः, सप्तपदी, सिन्दूरदानम्**।\n- **मरणोत्तर संस्कार:** जीवन का सोलहवाँ (अंतिम) संस्कार **अन्त्येष्टि संस्कार** है, जो मृत्यु के बाद किया जाता है।",
    "concept_md_en": "### Education, Marriage & Final Samskara Key Terms\n- **Upanayana:** Literally *leading the disciple near the teacher’s home* to follow disciplinary rules.\n- **Keshanta:** Known in literature as **Godana Samskara** because donating a cow was its primary act.\n- **Vivaha:** Marks sacred entry into *Grihastha* life through *Vagdana, Mandapanirmana, Kanyadana, Agnisthapana, Panigrahana, Lajahoma, Saptapadi,* and *Sinduradana*.\n- **Antyeshti:** The 16th and final Samskara performed after death.",
    "exam_tip_hi": "अति-प्रचलित PYQ ट्रिक: **(1) किस संस्कार को \"गोदान संस्कार\" भी कहते हैं?** → **केशान्त**! **(2) \"प्राचीन संस्कृत में शिष्य को क्या कहते थे?\"** → **ब्रह्मचारी**!",
    "exam_tip_en": "Two top MCQs: **Godana** = alternative name of **Keshanta**; Ancient pupil at Gurukula = **Brahmachari**.",
    "glossary_terms": [
      {
        "term_hi": "सप्तपदी (स-प्त-प-दी)",
        "term_en": "Saptapadi",
        "pronunciation_hi": "सप्तपदी",
        "definition_hi": "विवाह संस्कार में वर-वधू द्वारा अग्नि के समक्ष एक साथ सात फेरे/कदम चलना।",
        "definition_en": "Seven sacred steps taken together around the wedding fire."
      },
      {
        "term_hi": "अन्त्येष्टिः (अ-न्त्ये-ष्टिः)",
        "term_en": "Antyeshtih",
        "pronunciation_hi": "अन्त्येष्टिः",
        "definition_hi": "मृत्यु के पश्चात् किया जाने वाला अंतिम (16वाँ) संस्कार।",
        "definition_en": "Final post-death funeral samskara."
      }
    ],
    "quick_check": {
      "q_hi": "गृहस्थ जीवन में प्रवेश किस संस्कार के द्वारा होता है और अंतिम संस्कार का नाम क्या है?",
      "q_en": "Which samskara marks entry into Grihastha life, and what is the post-death samskara?",
      "answer_hi": "गृहस्थ प्रवेश = **विवाह संस्कार**; मरणोत्तर अंतिम संस्कार = **अन्त्येष्टि संस्कार**।",
      "answer_en": "Grihastha entry = **Vivaha**; Final samskara = **Antyeshti**."
    }
  },
  {
    "id": "san6-sec4",
    "order": 4,
    "heading_hi": "4. पाठगत संधि-समास व बिहार बोर्ड के 2-अंकीय / 5-अंकीय मॉडल उत्तर",
    "heading_en": "4. Sandhi/Samasa Notes & Exact 2M / 5M BSEB Answers",
    "analogy_hi": "\"संस्कार कितने हैं?\", \"शिक्षा संस्कार कौन-कौन से हैं?\", \"विवाह संस्कार के प्रमुख कर्मकाण्ड लिखें\" — ये तीन प्रश्न बिहार बोर्ड में बारी-बारी से हर साल पूछे जाते हैं। नीचे इन्हें सबसे साफ़ और यादगार रूप में सजाया गया है!",
    "analogy_en": "Questions on the count of samskaras, the 5 education rites, and Vivaha rituals rotate almost every single BSEB exam year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतीयसंस्काराः के प्रमुख संधि-विच्छेद व शब्द-विश्लेषण",
      "title_en": "Key Grammar Splits from Chapter 6",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विग्रह",
        "व्याकरण प्रकार"
      ],
      "headers_en": [
        "Word",
        "Breakdown",
        "Grammar Type"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रायेण",
            "प्राय + टा (तृतीया जैसा अव्यय)",
            "अव्यय (\"अधिकतर / प्रायः\")"
          ],
          "cells_en": [
            "Prayena",
            "Indeclinable",
            "Mostly / generally"
          ]
        },
        {
          "cells_hi": [
            "सीमन्तोन्नयनम्",
            "सीमन्त + उन्नयनम्",
            "गुण स्वर संधि (अ + उ = ओ)"
          ],
          "cells_en": [
            "Simantonnayanam",
            "Simanta + unnayanam",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "अक्षरारम्भः",
            "अक्षर + आरम्भः",
            "दीर्घ स्वर संधि (अ + आ = आ)"
          ],
          "cells_en": [
            "Akshararambhah",
            "Akshara + arambhah",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "अन्त्येष्टिः",
            "अन्त्य + इष्टिः",
            "गुण स्वर संधि (अ + इ = ए)"
          ],
          "cells_en": [
            "Antyeshtih",
            "Antya + ishtih",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "कन्यादानम्",
            "कन्यायाः दानम्",
            "षष्ठी तत्पुरुष समास"
          ],
          "cells_en": [
            "Kanyadanam",
            "Kanyayah danam",
            "Shashthi Tatpurusha"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुख्य परीक्षा टिप्पणियाँ\n- **अन्त्येष्टि** शब्द **अन्त्य + इष्टिः** (अंतिम यज्ञ) से बना है — यानी भारतीय दर्शन में मृत्यु के बाद का संस्कार भी एक पवित्र यज्ञ माना गया है!\n- **अक्षराङ्कलेखनम्** (अक्षर और अंक लिखना) किस संस्कार में बच्चा शुरू करता है? → **अक्षरारम्भ** में!",
    "concept_md_en": "### Etymology Insight\n- *Antyeshti* = *Antya + Ishti* (the final sacred offering). *Simantonnayana* = *Simanta + Unnayana* (Guna Sandhi).",
    "exam_tip_hi": "बोर्ड में **\"प्राचीन काल में शिष्य को क्या कहा जाता था?\"** का सटीक एक-शब्द उत्तर: **ब्रह्मचारी** (वेद पढ़ने व नियम पालन करने के कारण)!",
    "exam_tip_en": "Exact answer: In ancient Guru-grha, a student was called **Brahmachari**.",
    "glossary_terms": [
      {
        "term_hi": "लाजाहोमः (ला-जा-हो-मः)",
        "term_en": "Lajahomah",
        "pronunciation_hi": "लाजाहोमः",
        "definition_hi": "विवाह में धान के लावे से हवन करने की विधि।",
        "definition_en": "Offering parched rice into the sacred wedding fire."
      },
      {
        "term_hi": "पाणिग्रहणम् (पा-णि-ग्र-ह-णम्)",
        "term_en": "Panigrahanam",
        "pronunciation_hi": "पाणिग्रहणम्",
        "definition_hi": "विवाह में वर द्वारा वधू का हाथ थामना।",
        "definition_en": "Holding the bride’s hand in marriage."
      }
    ],
    "quick_check": {
      "q_hi": "केशान्त संस्कार का दूसरा प्रसिद्ध नाम क्या है और उसमें मुख्य कर्म क्या होता है?",
      "q_en": "What is another name for Keshanta Samskara, and what is its chief act?",
      "answer_hi": "इसे **गोदान संस्कार** भी कहते हैं; इसमें **गाय का दान (गोदान)** मुख्य कर्म होता है।",
      "answer_en": "It is also called **Godana Samskara**, whose main ritual is gifting a cow."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कुल संस्कार",
      "fact_hi": "भारतीय जीवन में कुल 16 (षोडश) संस्कार 5 मुख्य वर्गों में विभक्त हैं।",
      "fact_en": "16 total Samskaras in 5 categories."
    },
    {
      "tag": "वर्गीकरण सूत्र",
      "fact_hi": "जन्मपूर्व (3) + शैशव (6) + शिक्षा (5) + विवाह (1) + मरणोत्तर (1) = 16।",
      "fact_en": "Pre-birth 3 + Childhood 6 + Education 5 + Marriage 1 + Death 1."
    },
    {
      "tag": "प्रमुख संज्ञाएँ",
      "fact_hi": "केशान्त = गोदान संस्कार | शिष्य = ब्रह्मचारी | गुरुगृह प्रवेश = उपनयन।",
      "fact_en": "Keshanta = Godana | Pupil = Brahmachari."
    },
    {
      "tag": "विवाह विधि",
      "fact_hi": "वाग्दान, मण्डपनिर्माण, कन्यादान, अग्निस्थापन, पाणिग्रहण, लाजाहोम, सप्तपदी, सिन्दूरदान।",
      "fact_en": "Key wedding rites from Vagdana to Sinduradana."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"गोदान\" को शैशव का चूड़ाकर्म समझ लेना।",
      "mistake_en": "Mixing up Chudakarma (childhood) with Keshanta/Godana (education).",
      "fix_hi": "**चूड़ाकर्म (मुण्डन)** शैशव में है; **केशान्त (गोदान)** गुरुगृह में प्रथम क्षौरकर्म (शिक्षा संस्कार) है!",
      "fix_en": "Chudakarma = Childhood; Keshanta/Godana = Education!"
    },
    {
      "mistake_hi": "विवाह के अंतर्गत आने वाले कन्यादान-सप्तपदी को अलग-अलग संस्कार गिनकर संख्या 16 से अधिक समझ लेना।",
      "mistake_en": "Counting Kanyadana & Saptapadi as separate from the 16.",
      "fix_hi": "**विवाह** अपने आप में एक (15वाँ) संस्कार है; कन्यादान, पाणिग्रहण व सप्तपदी उसके अंदर के मुख्य विधान हैं!",
      "fix_en": "Vivaha is one Samskara (#15); Kanyadana and Saptapadi are sub-rituals within it."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "16 संस्कारों का वर्गीकरण व 5 शिक्षा संस्कारों के नाम",
      "topic_en": "Classification of 16 & 5 Education Samskaras",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "विवाह संस्कार के मुख्य विधान व केशान्त/गोदान",
      "topic_en": "Marriage Rituals & Keshanta/Godana",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch6',
  2,
  'छात्र 16 संस्कारों को 5 वर्गों में वर्गीकृत कर हर संस्कार का उद्देश्य व विवाह के मुख्य विधान बता सकेंगे।',
  'Students will classify all 16 Samskaras into 5 stages and describe education and marriage rites clearly.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "जीवन-अनुभव चर्चा तथा 3 + 6 + 5 + 1 + 1 सूत्र",
    "phase_en": "Family Traditions Hook & the 5-Stage Formula",
    "teacher_action_hi": "छात्रों से उनके घर में होने वाले छठी, मुण्डन, जनेऊ और विवाह के रिवाज पूछकर उन्हीं से पाठ को जोड़ें। ब्लैकबोर्ड पर 5 बक्सों में 16 नाम सुंदर तालिका में लिखवाएँ।",
    "teacher_action_en": "Connect real local Bihar family rituals (Mundan, Janeu, Vivaha) to the 16 Samskaras and map all 5 boxes on the board.",
    "student_check_hi": "पूछें: \"जन्म से पहले कितने संस्कार?\" (3) और \"शिक्षा के कितने?\" (5)।",
    "student_check_en": "Check counts: Pre-birth (3), Childhood (6), Education (5)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "शिक्षा-विवाह संस्कार, सन्धि व 2-अंकीय बोर्ड अभ्यास",
    "phase_en": "Education & Marriage Rites, Sandhi & 2M Writing",
    "teacher_action_hi": "उपनयन, केशान्त (गोदान) और समावर्तन का अर्थ स्पष्ट करें। विवाह के 8 प्रमुख विधान क्रम से बोलवाएँ और अंत में PYQ 2-अंकीय प्रश्न हल कराएँ।",
    "teacher_action_en": "Explain Upanayana, Keshanta (Godana), and Samavartana; sequence the wedding rituals and solve 2M PYQs.",
    "student_check_hi": "अन्त्येष्टि व सीमन्तोन्नयन का संधि-विच्छेद बोर्ड पर करवाएँ।",
    "student_check_en": "Have students split Antyeshti and Simantonnayana on the board."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड षोडश संस्कार चार्ट",
    "heading_en": "Blackboard 16 Samskaras Chart",
    "points_hi": [
      "कुल = 16 (षोडश) | 5 वर्ग = जन्मपूर्व (3) + शैशव (6) + शिक्षा (5) + विवाह (1) + मरणोत्तर (1)",
      "जन्मपूर्व (3): गर्भाधान, पुंसवन, सीमन्तोन्नयन | शैशव (6): जातकर्म, नामकरण, निष्क्रमण, अन्नप्राशन, चूड़ाकर्म, कर्णवेध",
      "शिक्षा (5): अक्षरारम्भ, उपनयन (गुरु द्वारा नयन), वेदारम्भ, केशान्त (गोदान), समावर्तन (गृहस्थ आज्ञा)",
      "विवाह: कन्यादान, पाणिग्रहण, सप्तपदी, सिन्दूरदान | मरणोत्तर (1): अन्त्येष्टि"
    ],
    "points_en": [
      "16 Samskaras = 3 + 6 + 5 + 1 + 1",
      "Pre-birth: Garbhadhana, Pumsavana, Simantonnayana",
      "Education: Akshararambha, Upanayana, Vedarambha, Keshanta (Godana), Samavartana",
      "Vivaha & Antyeshti complete the cycle"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "संस्कार वर्गीकरण गतिविधि (16 नाम, 5 कोने)",
    "title_en": "Sort the 16 Samskaras Into 5 Life Stages",
    "materials_hi": "16 संस्कारों के नाम वाली पर्चियाँ या बोर्ड सूची",
    "materials_en": "List of 16 names on chalkboard",
    "steps_hi": "शिक्षक कोई एक संस्कार बोलें (जैसे \"अन्नप्राशन\", \"उपनयन\", \"पुंसवन\", \"अन्त्येष्टि\") और छात्र तुरंत हाथ उठाकर उसका वर्ग (शैशव/शिक्षा/जन्मपूर्व/मरणोत्तर) बताएँ।",
    "steps_en": "Teacher names any Samskara; students rapidly identify its stage and main purpose."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सभी 16 संस्कारों के नाम 5 वर्गों में क्रमशः तालिका बनाकर लिखें।",
    "task_en": "Create a 5-category table listing all 16 Samskaras in order."
  },
  {
    "level": "BOARD",
    "task_hi": "\"शिक्षा संस्कार कितने और कौन-कौन हैं?\" तथा \"विवाह संस्कार के प्रमुख कर्मकाण्ड\" 2-2 अंकों में लिखें।",
    "task_en": "Write 2-mark Hindi answers on Education Samskaras and Wedding rituals."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "आपके क्षेत्र में मनाए जाने वाले मुण्डन, जनेऊ या विवाह की रस्में संस्कृत पाठ के किन संस्कारों से मिलती हैं? 5 वाक्यों में लिखें।",
    "task_en": "Compare local Bihar family customs with 5 Sanskrit terms from this lesson."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र उपनयन को शैशव संस्कार और चूड़ाकर्म को शिक्षा संस्कार मान बैठते हैं।",
    "misconception_en": "Students confuse Upanayana and Chudakarma stages.",
    "correction_hi": "चूड़ाकर्म (मुण्डन) बचपन (शैशव) का है; उपनयन जनेऊ-गुरुकुल प्रवेश (शिक्षा) का!",
    "correction_en": "Chudakarma (haircut) = Childhood; Upanayana (Guru enrollment) = Education!"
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
    '10000008-0006-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'संस्कार संख्या गणित', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'सभी 5 वर्गों में 16 संस्कारों का विभाजन कैसे है?',
    'How are all 16 Samskaras distributed across the 5 stages?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भारतीय संस्कारों की कुल संख्या और 5 वर्गों में उनकी गिनती बताएँ।",
  "front_en": "Give the total count and 5-stage breakdown of Bharatiya Samskaras.",
  "back_hi": "कुल = 16 (षोडश) · जन्मपूर्व = 3 · शैशव = 6 · शिक्षा = 5 · गृहस्थ (विवाह) = 1 · मरणोत्तर (अन्त्येष्टि) = 1।",
  "back_en": "Total = 16 · Pre-birth = 3 · Childhood = 6 · Education = 5 · Marriage = 1 · Post-death = 1.",
  "pronunciation_hi": "ज-न्म-पू-र्व (3) · शै-श-व (6) · शि-क्षा (5) · वि-वा-ह (1) · अ-न्त्ये-ष्टि (1)",
  "mnemonic_hi": "मोबाइल पिन याद रखें: 3 - 6 - 5 - 1 - 1 = 16!",
  "mnemonic_en": "Easy PIN code: 3 - 6 - 5 - 1 - 1 = 16!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'गोदान और उपनयन', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'उपनयन, केशान्त (गोदान) और समावर्तन का क्या अर्थ है?',
    'Define Upanayana, Keshanta (Godana), and Samavartana.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "उपनयन · केशान्त (गोदान) · समावर्तन — तीनों शिक्षा संस्कारों का अर्थ बताएँ।",
  "front_en": "Explain Upanayana, Keshanta (Godana), and Samavartana.",
  "back_hi": "उपनयन = गुरु द्वारा शिष्य को घर ले जाना · केशान्त = प्रथम क्षौरकर्म (मुख्य कर्म गोदान) · समावर्तन = पढ़ाई के बाद गृहस्थ जीवन में प्रवेश की आज्ञा।",
  "back_en": "Upanayana = Guru welcomes pupil · Keshanta/Godana = First shave & cow gift · Samavartana = Graduation to Grihastha.",
  "pronunciation_hi": "उ-प-न-य-न · के-शा-न्त (गो-दा-न) · स-मा-व-र्त-न",
  "mnemonic_hi": "प्रवेश (उपनयन) → गुरुकुल बीच में दाढ़ी-गोदान (केशान्त) → विदाई (समावर्तन)!",
  "mnemonic_en": "Entry (Upanayana) -> Mid-study shave (Keshanta/Godana) -> Graduation (Samavartana)!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'संस्कार व वर्ग मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के संस्कार को स्तंभ B के सही वर्ग से मिलाएँ:',
    'Match each Samskara in Column A with its right life-stage in Column B:',
    NULL, NULL,
    'सीमन्तोन्नयन, कर्णवेध, वेदारम्भ और अन्त्येष्टि के वर्ग देखें।', 'Match pre-birth, childhood, education, and final stages.',
    'सीमन्तोन्नयन = जन्मपूर्व, कर्णवेध = शैशव, वेदारम्भ = शिक्षा, अन्त्येष्टि = मरणोत्तर।', 'Each samskara matches its exact stage in Chapter 6.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "संस्कारों का सही वर्ग चुनें",
  "instruction_en": "Match Samskaras to their stages",
  "pairs": [
    {
      "id": "s6-m1",
      "left_hi": "पुंसवन / सीमन्तोन्नयन",
      "left_en": "Pumsavana / Simantonnayana",
      "right_hi": "जन्मपूर्व संस्कार (3)",
      "right_en": "Pre-birth Samskara (3)"
    },
    {
      "id": "s6-m2",
      "left_hi": "चूड़ाकर्म / कर्णवेध",
      "left_en": "Chudakarma / Karnavedha",
      "right_hi": "शैशव संस्कार (6)",
      "right_en": "Childhood Samskara (6)"
    },
    {
      "id": "s6-m3",
      "left_hi": "उपनयन / केशान्त",
      "left_en": "Upanayana / Keshanta",
      "right_hi": "शिक्षा संस्कार (5)",
      "right_en": "Education Samskara (5)"
    },
    {
      "id": "s6-m4",
      "left_hi": "अन्त्येष्टि संस्कार",
      "left_en": "Antyeshti",
      "right_hi": "मरणोत्तर संस्कार (1)",
      "right_en": "Post-death Samskara (1)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'संस्कृत वाक्य 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'संस्कृत वाक्य बनाएँ: "संस्कार मुख्य रूप से पाँच प्रकार के और सोलह होते हैं।"',
    'Assemble the core Chapter 6 fact: "Altogether there are sixteen Samskaras."',
    NULL, NULL,
    '"संस्काराः" (बहुवचन) के साथ संख्यावाचक "षोडश" और "सन्ति" जोड़ें।', 'Order: "भारतीयजीवने षोडश संस्काराः सन्ति".',
    'शुद्ध वाक्य: "भारतीयजीवने षोडश संस्काराः सन्ति"।', 'Exact sentence: "भारतीयजीवने षोडश संस्काराः सन्ति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भारतीय जीवन में सोलह (षोडश) संस्कार हैं।",
  "prompt_en": "Build this core Sanskrit sentence on the 16 Samskaras",
  "grammar_formula": "सप्तमी (भारतीयजीवने) + संख्या (षोडश) + कर्ता बहुवचन (संस्काराः) + क्रिया (सन्ति)",
  "tokens": [
    "भारतीयजीवने",
    "षोडश",
    "संस्काराः",
    "सन्ति"
  ],
  "distractors": [
    "पञ्च",
    "अस्ति"
  ],
  "correct_sentence": "भारतीयजीवने षोडश संस्काराः सन्ति",
  "pronunciation_hi": "भा-र-ती-य-जी-व-ने षो-ड-श सं-स्का-राः स-न्ति"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'संस्कृत वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही वाक्य सजाएँ: "मृत्यु के बाद अन्त्येष्टि संस्कार अनुष्ठित होता है।"',
    'Build the concluding Chapter 6 line: "After death, Antyeshti Samskara is performed."',
    NULL, NULL,
    '"मरणादनन्तरम्" (मृत्यु के बाद) से शुरू कर "अन्त्येष्टिसंस्कारः अनुष्ठीयते" रखें।', 'Start with "मरणादनन्तरम्" followed by "अन्त्येष्टिसंस्कारः अनुष्ठीयते".',
    'सही क्रम: "मरणादनन्तरम् अन्त्येष्टिसंस्कारः अनुष्ठीयते"।', 'Exact textbook sentence: "मरणादनन्तरम् अन्त्येष्टिसंस्कारः अनुष्ठीयते".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मृत्यु के पश्चात् अन्त्येष्टि संस्कार अनुष्ठित होता है।",
  "prompt_en": "Assemble the concluding line of Chapter 6",
  "grammar_formula": "काल-अव्यय (मरणादनन्तरम्) + कर्ता (अन्त्येष्टिसंस्कारः) + कर्मवाच्य क्रिया (अनुष्ठीयते)",
  "tokens": [
    "मरणादनन्तरम्",
    "अन्त्येष्टिसंस्कारः",
    "अनुष्ठीयते"
  ],
  "distractors": [
    "जन्मपूर्वम्",
    "विवाहसंस्कारः"
  ],
  "correct_sentence": "मरणादनन्तरम् अन्त्येष्टिसंस्कारः अनुष्ठीयते",
  "pronunciation_hi": "म-र-णा-द-न-न्त-रम् अ-न्त्ये-ष्टि-सं-स्का-रः अ-नु-ष्ठी-य-ते"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'संस्कार वर्गीकरण लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'नीचे दिए गए 4 समूहों में से वह समूह चुनें जिसमें केवल पाँचों "शिक्षा संस्कार" शुद्ध रूप से शामिल हों:',
    'Identify the option containing ONLY the 5 authentic Education Samskaras:',
    NULL, NULL,
    'अक्षरारम्भ से आरम्भ कर समावर्तन पर समाप्त होने वाली 5 की शृङ्खला देखें।', 'Start with Akshararambha and end with Samavartana.',
    'अक्षरारम्भ, उपनयन, वेदारम्भ, केशान्त (गोदान) और समावर्तन — ये 5 ही शिक्षा संस्कार हैं।', 'Akshararambha, Upanayana, Vedarambha, Keshanta, and Samavartana are the 5 education rites.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "षोडश संस्कार परीक्षण: 5 शिक्षा संस्कारों का शुद्ध समूह चुनें",
  "scene_title_en": "Identify the Exact Set of 5 Education Samskaras",
  "prompt_hi": "किस विकल्प में केवल 5 शुद्ध शिक्षा संस्कार दिए गए हैं?",
  "prompt_en": "Select the list containing strictly the 5 Education Samskaras:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "गर्भाधान, पुंसवन, सीमन्तोन्नयन, जातकर्म, नामकरण।",
      "label_en": "Garbhadhana, Pumsavana, Simantonnayana, Jatakarma, Namakarana."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "अक्षरारम्भ, उपनयन, वेदारम्भ, केशान्त (गोदान), समावर्तन।",
      "label_en": "Akshararambha, Upanayana, Vedarambha, Keshanta (Godana), Samavartana."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "जातकर्म, अन्नप्राशन, चूड़ाकर्म, सप्तपदी, अन्त्येष्टि।",
      "label_en": "Jatakarma, Annaprashana, Chudakarma, Saptapadi, Antyeshti."
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "कन्यादान, अग्निस्थापन, पाणिग्रहण, लाजाहोम, सिन्दूरदान।",
      "label_en": "Kanyadana, Agnisthapana, Panigrahana, Lajahoma, Sinduradana."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'कुल संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'भारतीय संस्कार कितने होते हैं?',
    'How many Bharatiya Samskaras are there in total?',
    $json$[{"key":"A","text_hi":"सोलह (षोडश)","text_en":"Sixteen (Shodasha)"},{"key":"B","text_hi":"दस","text_en":"Ten"},{"key":"C","text_hi":"बारह","text_en":"Twelve"},{"key":"D","text_hi":"चौबीस","text_en":"Twenty-four"}]$json$::jsonb, 'A',
    'पाठ में प्रसिद्ध शब्द "षोडश संस्काराः"।', 'Translate the Sanskrit word "Shodasha".',
    'भारतीय जीवन दर्शन में कुल **16 (षोडश)** संस्कार होते हैं।', 'There are 16 (Shodasha) Samskaras.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'जन्मपूर्व संख्या MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'जन्मपूर्व संस्कार कितने होते हैं?',
    'How many pre-birth (Janmapurva) Samskaras are there?',
    $json$[{"key":"A","text_hi":"पाँच","text_en":"Five"},{"key":"B","text_hi":"छह","text_en":"Six"},{"key":"C","text_hi":"तीन","text_en":"Three"},{"key":"D","text_hi":"एक","text_en":"One"}]$json$::jsonb, 'C',
    'गर्भाधान, पुंसवन और सीमन्तोन्नयन गिनें।', 'Count Garbhadhana, Pumsavana, and Simantonnayana.',
    'जन्मपूर्व संस्कार **तीन** (गर्भाधान, पुंसवन, सीमन्तोन्नयन) होते हैं।', 'There are 3 pre-birth Samskaras.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'शैशव संस्कार MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'इनमें से कौन-सा संस्कार शैशव अवस्था का नहीं है?',
    'Which among the following is NOT a childhood (Shaishava) Samskara?',
    $json$[{"key":"A","text_hi":"अन्नप्राशन","text_en":"Annaprashana"},{"key":"B","text_hi":"चूड़ाकर्म","text_en":"Chudakarma"},{"key":"C","text_hi":"कर्णवेध","text_en":"Karnavedha"},{"key":"D","text_hi":"अक्षरारम्भ","text_en":"Akshararambha"}]$json$::jsonb, 'D',
    'पढ़ने-लिखने की शुरुआत किस वर्ग में आती है?', 'Writing letters belongs to the Education stage, not Childhood.',
    'अक्षरारम्भ **शिक्षा संस्कार** के अंतर्गत आता है, जबकि अन्नप्राशन, चूड़ाकर्म और कर्णवेध शैशव संस्कार हैं।', 'Akshararambha belongs to Education Samskaras.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'गोदान संस्कार MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'किस संस्कार में "गोदान" मुख्य कर्म होने से उसे साहित्य ग्रन्थों में गोदान संस्कार भी कहा जाता है?',
    'Which Samskara is also termed "Godana Samskara" in Sanskrit texts because cow-gifting is its main rite?',
    $json$[{"key":"A","text_hi":"उपनयन","text_en":"Upanayana"},{"key":"B","text_hi":"केशान्त","text_en":"Keshanta"},{"key":"C","text_hi":"समावर्तन","text_en":"Samavartana"},{"key":"D","text_hi":"जातकर्म","text_en":"Jatakarma"}]$json$::jsonb, 'B',
    'गुरुगृह में शिष्य का प्रथम क्षौरकर्म (दाढ़ी-केश उतरवाना)।', 'The student’s first shave at the Gurukula.',
    'केशान्त संस्कार में गोदान मुख्य कर्म होता था, अतः इसे साहित्य में **गोदान संस्कार** भी कहते हैं।', 'Keshanta is widely called Godana Samskara.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'सप्तपदी व विवाह MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'सप्तपदी क्रिया किस संस्कार में सम्पन्न होती है?',
    'In which Samskara is the "Saptapadi" ceremony performed?',
    $json$[{"key":"A","text_hi":"उपनयन में","text_en":"Upanayana"},{"key":"B","text_hi":"निष्क्रमण में","text_en":"Nishkramana"},{"key":"C","text_hi":"अन्त्येष्टि में","text_en":"Antyeshti"},{"key":"D","text_hi":"विवाह में","text_en":"Vivaha (Marriage)"}]$json$::jsonb, 'D',
    'कन्यादान, पाणिग्रहण और सिन्दूरदान भी इसी संस्कार के अंग हैं।', 'Same rite where Kanyadana and Panigrahana take place.',
    'सप्तपदी क्रिया **विवाह संस्कार** का मुख्य कर्मकाण्ड है, जिससे गृहस्थ जीवन प्रारम्भ होता है।', 'Saptapadi is an essential ritual of Vivaha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'समावर्तन उद्देश्य MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'समावर्तन संस्कार का मुख्य उद्देश्य क्या होता था?',
    'What was the main purpose of the Samavartana Samskara?',
    $json$[{"key":"A","text_hi":"शिष्य को गुरुगृह से विदा कर गृहस्थ जीवन में प्रवेश कराना","text_en":"Allowing the graduating pupil to leave Gurukula and enter Grihastha life"},{"key":"B","text_hi":"गर्भ की रक्षा करना","text_en":"Protecting the womb"},{"key":"C","text_hi":"प्रथम बार अन्न चखाना","text_en":"Feeding first solid food"},{"key":"D","text_hi":"कान छिदवाना","text_en":"Piercing ears"}]$json$::jsonb, 'A',
    'गुरु उपदेश देकर छात्र को घर लौटने की आज्ञा देते थे।', 'Ancient Gurukula graduation ritual.',
    'समावर्तन संस्कार का उद्देश्य वेद-शिक्षा पूर्ण होने पर शिष्य को गुरुगृह से विदा कर गृहस्थ जीवन में प्रवेश कराना था।', 'Samavartana marked graduation from Gurukula into household life.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'Exam Pool: प्राचीन शिष्य', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'प्राचीन काल में शिष्य को क्या कहा जाता था?',
    'What was a student called during Gurukula studies in ancient India?',
    $json$[{"key":"A","text_hi":"अन्तेवासी केवल","text_en":"Only Antevasi"},{"key":"B","text_hi":"ब्रह्मचारी","text_en":"Brahmachari"},{"key":"C","text_hi":"गृहस्थ","text_en":"Grihastha"},{"key":"D","text_hi":"धूर्त","text_en":"Dhurta"}]$json$::jsonb, 'B',
    '"प्राचीनकाले शिष्यः _____ इति कथ्यते स्म"।', 'Complete the textbook quote on students observing Guru-rules.',
    'नियमों का पालन करते हुए वेदाध्ययन करने के कारण प्राचीन काल में शिष्य **ब्रह्मचारी** कहलाता था।', 'An ancient disciple studying under Guru discipline was called Brahmachari.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'Exam Pool: अन्त्येष्टि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'मृत्यु के पश्चात् कौन-सा संस्कार अनुष्ठित होता है?',
    'Which Samskara is performed after a person’s death?',
    $json$[{"key":"A","text_hi":"पुंसवन","text_en":"Pumsavana"},{"key":"B","text_hi":"वेदारम्भ","text_en":"Vedarambha"},{"key":"C","text_hi":"अन्त्येष्टि","text_en":"Antyeshti"},{"key":"D","text_hi":"जातकर्म","text_en":"Jatakarma"}]$json$::jsonb, 'C',
    '"अन्त्य + इष्टिः" = अंतिम (16वाँ) संस्कार।', 'The 16th and final ritual ("final offering").',
    'मृत्यु के उपरांत सोलहवाँ एवं अंतिम संस्कार **अन्त्येष्टि** कहलाता है।', 'Antyeshti is the final post-death Samskara.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'शिक्षा संस्कार कितने हैं और वे कौन-कौन से हैं? (हिंदी में लिखें)',
    'How many Education Samskaras are there, and what are their names?',
    NULL, NULL,
    'कुल 5 नाम लिखें और उनमें से किसी एक (जैसे उपनयन या केशान्त) का अर्थ स्पष्ट करें।', 'Name all 5 cleanly from Akshararambha through Samavartana.',
    NULL, NULL,
    'भारतीय संस्कारों के अंतर्गत **शिक्षा संस्कार कुल 5** हैं: **(1) अक्षरारम्भ** (अक्षर-अंक लिखना), **(2) उपनयन** (गुरु द्वारा शिष्य को घर लाना), **(3) वेदारम्भ** (वेदाध्ययन आरम्भ), **(4) केशान्त** (गोदान मुख्य कर्म वाला प्रथम क्षौरकर्म) और **(5) समावर्तन** (शिक्षा पूर्ण कर गृहस्थ जीवन में प्रवेश की आज्ञा)।', 'There are **5 Education Samskaras**: **(1) Akshararambha** (first letters & numbers), **(2) Upanayana** (initiation into Guru’s home), **(3) Vedarambha** (starting Vedic study), **(4) Keshanta / Godana** (first shave with cow gift), and **(5) Samavartana** (graduation into household life).',
    $json$[{"cue_hi":"कुल 5 शिक्षा संस्कार","cue_en":"5 Education rites"},{"cue_hi":"अक्षरारम्भ, उपनयन, वेदारम्भ, केशान्त, समावर्तन","cue_en":"All 5 exact names"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही संख्या (5) व प्रमुख नाम लिखने पर","criterion_en":"States count (5) and exact names"},{"step_no":2,"marks":1,"criterion_hi":"पाँचों का संक्षिप्त अर्थ/क्रम शुद्ध होने पर","criterion_en":"Explains sequence and key meanings"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0006-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch6', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2022',
    'संस्कार का अर्थ स्पष्ट करते हुए भारतीय जीवन में सोलह संस्कारों के सभी पाँच वर्गों का सविस्तार वर्णन करें।',
    'Explain the meaning of "Samskara" and describe all 5 categories of the 16 Samskaras.',
    NULL, NULL,
    'परिमार्जन-गुणाधान परिभाषा + 3 + 6 + 5 + 1 + 1 का नाम सहित पूर्ण विवरण लिखें।', 'Include purpose + every stage (3+6+5+1+1=16).',
    NULL, NULL,
    '**संस्कार का अर्थ:** संस्कार मानव के दोषों का परिमार्जन (शुद्धि) करते हैं तथा जीवन में सद्गुणों का आधान कर व्यक्तित्व का निर्माण करते हैं। ये कुल **16 (षोडश)** हैं जिन्हें **5 वर्गों** में बाँटा गया है:

1. **जन्मपूर्व संस्कार (3):** *गर्भाधान, पुंसवन, सीमन्तोन्नयन* — गर्भ रक्षा, संस्कारारोपण व माता की प्रसन्नता हेतु।
2. **शैशव संस्कार (6):** *जातकर्म, नामकरण, निष्क्रमण, अन्नप्राशन, चूड़ाकर्म, कर्णवेध* — शिशु के स्वागत, नाम, ठोस आहार व सुरक्षा हेतु।
3. **शिक्षा संस्कार (5):** *अक्षरारम्भ, उपनयन, वेदारम्भ, केशान्त (गोदान), समावर्तन* — विद्यार्जन और ब्रह्मचर्य से गृहस्थ प्रवेश तक।
4. **विवाह संस्कार (1):** गृहस्थ जीवन में प्रवेश का पवित्र संस्कार जिसमें वाग्दान, मण्डपनिर्माण, कन्यादान, अग्निस्थापन, पाणिग्रहण, लाजाहोम, सप्तपदी और सिन्दूरदान सम्पन्न होते हैं।
5. **मरणोत्तर संस्कार (1):** मृत्यु के बाद किया जाने वाला **अन्त्येष्टि संस्कार**, जो मानव जीवन के आध्यात्मिक चक्र को पूर्ण करता है।', '**Meaning:** Samskaras refine human character by removing defects and cultivating virtues. There are **16 Samskaras** across **5 life stages**:

1. **Pre-birth (3):** Garbhadhana, Pumsavana, Simantonnayana.
2. **Childhood (6):** Jatakarma, Namakarana, Nishkramana, Annaprashana, Chudakarma, Karnavedha.
3. **Education (5):** Akshararambha, Upanayana, Vedarambha, Keshanta (Godana), Samavartana.
4. **Marriage / Grihastha (1):** Vivaha, comprising Vagdana, Mandapanirmana, Kanyadana, Agnisthapana, Panigrahana, Lajahoma, Saptapadi, and Sinduradana.
5. **Post-death (1):** Antyeshti, concluding life’s sacred journey.',
    $json$[{"cue_hi":"अर्थ: परिमार्जन व गुणाधान","cue_en":"Refinement & virtue building"},{"cue_hi":"जन्मपूर्व (3) + शैशव (6)","cue_en":"3 Pre-birth + 6 Childhood"},{"cue_hi":"शिक्षा (5) + विवाह (1 — सप्तपदी आदि)","cue_en":"5 Education + Vivaha rites"},{"cue_hi":"मरणोत्तर (1 — अन्त्येष्टि)","cue_en":"1 Post-death Antyeshti"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"संस्कार का अर्थ व उद्देश्य लिखने पर","criterion_en":"Defines purpose of Samskaras"},{"step_no":2,"marks":1.5,"criterion_hi":"जन्मपूर्व (3) व शैशव (6) के पूरे नाम लिखने पर","criterion_en":"Lists 3 pre-birth & 6 childhood"},{"step_no":3,"marks":1.5,"criterion_hi":"शिक्षा (5) के नाम व अर्थ स्पष्ट करने पर","criterion_en":"Lists & explains 5 education rites"},{"step_no":4,"marks":1,"criterion_hi":"विवाह विधान (कन्यादान, सप्तपदी) व अन्त्येष्टि पर","criterion_en":"Explains Vivaha & Antyeshti"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-10-SAN-CH7 — Nitishlokah (Verses of Wisdom — Viduraniti, Mahabharata)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: नीतिश्लोकाः (विदुरनीति)",
  "title_en": "30-Second Mindmap: Nitishlokah (Viduraniti)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san7-root",
    "label_hi": "नीतिश्लोकाः (10 श्लोक)",
    "label_en": "Nitishlokah — 10 Verses",
    "subtitle_hi": "पीयूषम्-2, पाठ 7 · प्रवक्ता: महात्मा विदुर (महाभारत उद्योगपर्व)",
    "subtitle_en": "Piyusham-2, Ch 7 · Speaker: Vidura (Mahabharata Udyogaparva)"
  },
  "branches": [
    {
      "id": "san7-b1",
      "label_hi": "1. पण्डित बनाम मूढ़चेता (श्लोक 1–3)",
      "label_en": "1. True Scholar vs Fool (V. 1–3)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san7-b1a",
          "label_hi": "पण्डित: सर्दी-गर्मी-भय-क्रोध से न घबराए; तत्त्वज्ञ, कर्मज्ञ, उपायज्ञ (मनुष्याणां नरः पण्डितः)",
          "label_en": "Pandita: Undisturbed by heat/cold/fear; knows truth, skill & means"
        },
        {
          "id": "san7-b1b",
          "label_hi": "मूढ़चेता नराधम: बिना बुलाए आए (अनाहूतः), बिना पूछे बोले (अपृष्टः), अविश्वसनीय पर विश्वास करे!",
          "label_en": "Fool: Enters uninvited, speaks unasked, trusts the untrustworthy"
        }
      ]
    },
    {
      "id": "san7-b2",
      "label_hi": "2. धर्म, नरक व 6 दोष (श्लोक 4–6)",
      "label_en": "2. Dharma, 3 Gates & 6 Faults",
      "color": "#D97706",
      "children": [
        {
          "id": "san7-b2a",
          "label_hi": "धर्म श्रेष्ठ, क्षमा शान्ति, विद्या परम तृप्ति, अहिंसा सुख देने वाली (श्लोक 4)",
          "label_en": "Dharma is best, forgiveness peace, knowledge satisfaction, nonviolence joy"
        },
        {
          "id": "san7-b2b",
          "label_hi": "नरक के 3 द्वार: काम, क्रोध, लोभ | त्याज्य 6 दोष: निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता",
          "label_en": "3 Hell gates: Lust, Anger, Greed | 6 Faults to drop: Sleep, Drowsiness, Fear, Anger, Laziness, Procrastination"
        }
      ]
    },
    {
      "id": "san7-b3",
      "label_hi": "3. रक्षा सूत्र एवं प्रियवादी (श्लोक 7–8)",
      "label_en": "3. Protection Matrix & Truth Speakers",
      "color": "#059669",
      "children": [
        {
          "id": "san7-b3a",
          "label_hi": "सत्य से धर्म, अभ्यास (योग) से विद्या, स्वच्छता (मृजा) से रूप, उत्तम आचरण (वृत्त) से कुल की रक्षा!",
          "label_en": "Truth guards Dharma, Practice guards Knowledge, Cleanliness guards Beauty, Conduct guards Family"
        },
        {
          "id": "san7-b3b",
          "label_hi": "सुलभ: मीठा बोलने वाले (सततं प्रियवादिनः) | दुर्लभ: अप्रिय पर हितकारी (अप्रियस्य च पथ्यस्य) वक्ता व श्रोता",
          "label_en": "Easy: flatterers | Rare: speakers & listeners of unpleasant yet beneficial truth"
        }
      ]
    },
    {
      "id": "san7-b4",
      "label_hi": "4. नारी सम्मान व 4 नाशक गुण (श्लोक 9–10)",
      "label_en": "4. Honouring Women & Virtue Triumphs",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san7-b4a",
          "label_hi": "स्त्रियाँ घर की लक्ष्मी (गृहदीप्तयः) व महाभागा हैं — इसलिए वे विशेष रूप से रक्षणीय हैं",
          "label_en": "Women are lamps/fortunes of the home — deeply worthy of honor & protection"
        },
        {
          "id": "san7-b4b",
          "label_hi": "विनय अपयश (अकीर्ति) को, पराक्रम अनर्थ को, क्षमा क्रोध को, उत्तम आचार अलक्षण को नष्ट करता है",
          "label_en": "Humility destroys ill-fame, valour calamity, forgiveness anger, good conduct ill-signs"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san7-sec1",
    "order": 1,
    "heading_hi": "1. पण्डित कौन और मूढ़ कौन? + श्लोक 1–3 का पदच्छेद, अन्वय व भावार्थ",
    "heading_en": "1. Who is a True Pandita vs a Fool? (Verses 1–3 Decoded)",
    "analogy_hi": "आजकल किसी के पास बड़ी डिग्री हो तो लोग उसे पण्डित मान लेते हैं, लेकिन **महात्मा विदुर** ने हज़ारों वर्ष पहले धृतराष्ट्र से बिल्कुल साफ कह दिया: *\"पण्डित वह नहीं जो केवल किताबें रटे, बल्कि पण्डित वह है जो सुख-दुःख और डर में न घबराए!\"* और हाँ, आज भी कोई बिन बुलाए चला आए या बिना पूछे बड़-बड़ करने लगे तो समझ जाइए — विदुरजी ने उसे **मूढ़चेता नराधम** कहा है!",
    "analogy_en": "Long before modern personality tests, wise Minister **Vidura** gave Dhritarashtra razor-sharp criteria: a **Pandita** stays steady under pressure, whereas a **Mudhacheta (fool)** barges in uninvited and trusts the untrustworthy!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विदुरनीति के प्रमुख 4-तत्त्व और संख्या-सूत्र (100% बोर्ड स्कोरर)",
      "title_en": "Key Ethical Sets & Numbers in Nitishlokah",
      "headers_hi": [
        "विषय",
        "संख्या",
        "सटीक संस्कृत तत्व"
      ],
      "headers_en": [
        "Topic",
        "Count",
        "Exact Sanskrit Elements"
      ],
      "rows": [
        {
          "cells_hi": [
            "नरक के द्वार (आत्मनाशक)",
            "3 (त्रिविधम्)",
            "कामः (वासना), क्रोधः (गुस्सा), लोभः (लालच)"
          ],
          "cells_en": [
            "Gates to Hell (Ruin)",
            "3",
            "Kama (Lust), Krodha (Anger), Lobha (Greed)"
          ]
        },
        {
          "cells_hi": [
            "मूढ़चेता नराधम के लक्षण",
            "3",
            "अनाहूतः प्रविशति, अपृष्टो बहु भाषते, अविश्वस्ते विश्वसिति"
          ],
          "cells_en": [
            "Traits of a Fool",
            "3",
            "Enters uninvited, talks unasked, trusts unreliables"
          ]
        },
        {
          "cells_hi": [
            "भूति (उन्नति) चाहने वाले त्याज्य दोष",
            "6 (षड् दोषाः)",
            "निद्रा, तन्द्रा, भयं, क्रोधः, आलस्यं, दीर्घसूत्रता"
          ],
          "cells_en": [
            "Faults to Abandon for Success",
            "6",
            "Sleep, drowsiness, fear, anger, laziness, procrastination"
          ]
        },
        {
          "cells_hi": [
            "धर्म, विद्या, रूप, कुल रक्षा साधन",
            "4",
            "सत्येन (धर्म), योगेन (विद्या), मृजया (रूप), वृत्तेन (कुल)"
          ],
          "cells_en": [
            "4 Protectors",
            "4",
            "Satya (Dharma), Yoga/Practice (Vidya), Cleanliness (Beauty), Conduct (Family)"
          ]
        }
      ]
    },
    "concept_md_hi": "### श्लोक 1–3 (मूल संस्कृत, पदच्छेद एवं सरल अर्थ)\n- **श्लोक 1:** *यस्य कृत्यं न विघ्नन्ति शीतमुष्णं भयं रतिः। समृद्धिरसमृद्धिर्वा स वै पण्डित उच्यते।।*\n  - **पदच्छेद:** यस्य कृत्यम् न विघ्नन्ति **शीतम् + उष्णम्** भयम् रतिः। **समृद्धिः + असमृद्धिः + वा** सः वै पण्डितः उच्यते।\n  - **भावार्थ:** जिसके काम को सर्दी, गर्मी, भय, अनुराग (प्रेम), सम्पन्नता या विपन्नता बाधा नहीं डालते — वही सच्चा **पण्डित (ज्ञानी)** कहलाता है।\n- **श्लोक 2:** *तत्त्वज्ञः सर्वभूतानां योगज्ञः सर्वकर्मणाम्। उपायज्ञो मनुष्याणां नरः पण्डित उच्यते।।*\n  - **भावार्थ:** सभी जीवों के रहस्य को जानने वाला (**तत्त्वज्ञः**), सब कर्मों के कौशल को जानने वाला (**योगज्ञः**) और मनुष्यों में उपाय जानने वाला (**उपायज्ञः**) नर पण्डित कहा जाता है।\n- **श्लोक 3 (मूढ़चेता नराधम):** *अनाहूतः प्रविशति अपृष्टो बहु भाषते। अविश्वस्ते विश्वसिति मूढचेता नराधमः।।*\n  - **पदच्छेद:** **अनाहूतः** (बिना बुलाए) प्रविशति, **अपृष्टः** (बिना पूछे) बहु भाषते, **अविश्वस्ते** (अविश्वसनीय पर) विश्वसिति — सः मूढचेता नराधमः (मूर्ख हृदय वाला नीच व्यक्ति) है।",
    "concept_md_en": "### Verses 1–3 Summary\n- **True Pandita (V. 1–2):** One whose duty is never derailed by cold, heat, fear, attachment, wealth, or poverty; one who knows truth (*tattvajna*), skill in action (*yogajna*), and practical remedy (*upayajna*).\n- **Foolish Lowest Person (V. 3):** *Anahutah pravishati* (enters uninvited), *aprishto bahu bhashate* (blabbers unasked), and *avishvaste vishvasiti* (trusts the untrustworthy).",
    "exam_tip_hi": "श्लोक 3 से हर साल प्रश्न आता है: **\"बिना बुलाए कौन आता है?\"** या **\"मूर्ख हृदय वाले नीच व्यक्ति कौन हैं?\"** → उत्तर: **मूढचेता नराधमः**!",
    "exam_tip_en": "Key phrase from V. 3: **Anahutah pravishati** (uninvited guest) + **Aprishto bahu bhashate** = **Mudhacheta naradhamah**!",
    "glossary_terms": [
      {
        "term_hi": "अनाहूतः (अ-ना-हू-तः)",
        "term_en": "Anahutah",
        "pronunciation_hi": "अनाहूतः",
        "definition_hi": "बिना बुलाए हुए (न + आहूतः, नञ् तत्पुरुष)।",
        "definition_en": "Uninvited / not summoned."
      },
      {
        "term_hi": "अपृष्टः (अ-पृ-ष्टः)",
        "term_en": "Aprishtah",
        "pronunciation_hi": "अपृष्टः",
        "definition_hi": "बिना पूछे हुए (मूर्ख का लक्षण)।",
        "definition_en": "Unasked / without being questioned."
      }
    ],
    "quick_check": {
      "q_hi": "नीतिश्लोक के अनुसार नरक के तीन द्वार कौन-कौन से हैं?",
      "q_en": "What are the three gateways to hell according to Viduraniti?",
      "answer_hi": "**काम, क्रोध और लोभ** (*त्रिविधं नरकस्येदं द्वारं नाशनमात्मनः*)।",
      "answer_en": "**Kama (Lust), Krodha (Anger), and Lobha (Greed)**."
    }
  },
  {
    "id": "san7-sec2",
    "order": 2,
    "heading_hi": "2. नरक के 3 द्वार, उन्नति में बाधक 6 दोष और 4 रक्षा-सूत्र (श्लोक 4–7)",
    "heading_en": "2. Three Hell-Gates, Six Faults of Progress & Four Protections (V. 4–7)",
    "analogy_hi": "आप कक्षा 10 के छात्र हैं और परीक्षा में टॉप (**भूति / ऐश्वर्य / उन्नति**) पाना चाहते हैं! श्लोक 6 विद्यार्थियों के लिए गोल्डन टाइमटेबल है: विदुर कहते हैं यदि जीवन में तरक्की चाहते हो, तो **ये 6 दुश्मन आज ही छोड़ दो — ज़्यादा सोना (निद्रा), आलस भरी ऊँघ (तन्द्रा), डर (भय), गुस्सा (क्रोध), सुस्ती (आलस्य) और कल पर टालना (दीर्घसूत्रता)!**",
    "analogy_en": "Verse 6 reads like a personal coaching manual for Class 10 board toppers: anyone seeking true progress (*bhuti*) must give up **6 habits** — excessive sleep, drowsiness, fear, anger, laziness, and procrastination (*dirghasutrata*)!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "श्लोक 7: किस चीज़ की रक्षा किससे होती है? (अति-महत्वपूर्ण 4 जोड़े)",
      "title_en": "Verse 7 Protection Chart: What Guards Dharma, Vidya, Rupa & Kula?",
      "direction": "LR",
      "steps": [
        {
          "id": "n-1",
          "label_hi": "सत्येन → धर्मः",
          "label_en": "Truth -> Dharma",
          "detail_hi": "सत्य बोलने से धर्म की रक्षा होती है",
          "detail_en": "Truth protects Dharma",
          "accent": "indigo"
        },
        {
          "id": "n-2",
          "label_hi": "योगेन → विद्या",
          "label_en": "Practice -> Vidya",
          "detail_hi": "निरंतर अभ्यास (योग) से विद्या सुरक्षित रहती है",
          "detail_en": "Constant practice guards knowledge",
          "accent": "emerald"
        },
        {
          "id": "n-3",
          "label_hi": "मृजया → रूपम्",
          "label_en": "Cleanliness -> Beauty",
          "detail_hi": "उबटन/स्वच्छता (मृजा) से रूप की रक्षा होती है",
          "detail_en": "Cleanliness preserves form/beauty",
          "accent": "amber"
        },
        {
          "id": "n-4",
          "label_hi": "वृत्तेन → कुलम्",
          "label_en": "Character -> Family",
          "detail_hi": "सदाचार (अच्छे आचरण) से कुल की रक्षा होती है",
          "detail_en": "Good conduct protects family honour",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "n-1",
          "to": "n-2",
          "label_hi": "नैतिक",
          "label_en": "Ethics"
        },
        {
          "from": "n-2",
          "to": "n-3",
          "label_hi": "साधना",
          "label_en": "Discipline"
        },
        {
          "from": "n-3",
          "to": "n-4",
          "label_hi": "चरित्र",
          "label_en": "Conduct"
        }
      ]
    },
    "concept_md_hi": "### श्लोक 4–7 (सस्वर पाठ व अर्थ)\n- **श्लोक 4:** *एको धर्मः परं श्रेयः क्षमैका शान्तिरुत्तमा। विद्यैका परमा तृप्तिः अहिंसैका सुखावहा।।*\n  - **अर्थ:** केवल **धर्म** ही सबसे कल्याणकारी है, केवल **क्षमा** उत्तम शान्ति है, **विद्या** परम संतोष देने वाली है, और **अहिंसा** ही सच्चा सुख देने वाली है।\n- **श्लोक 5 (नरक के 3 द्वार):** *त्रिविधं नरकस्येदं द्वारं नाशनमात्मनः। कामः क्रोधस्तथा लोभस्तस्मादेतत्त्रयं त्यजेत्।।*\n  - **अर्थ:** **काम, क्रोध और लोभ** — ये आत्मा का नाश करने वाले नरक के तीन द्वार हैं, अतः इन तीनों को त्याग देना चाहिए।\n- **श्लोक 6 (त्याज्य 6 दोष):** *षड् दोषाः पुरुषेणेह हातव्या भूतिमिच्छता। निद्रा तन्द्रा भयं क्रोध आलस्यं दीर्घसूत्रता।।*\n  - **अर्थ:** इस लोक में उन्नति/ऐश्वर्य (**भूतिम्**) चाहने वाले पुरुष को **निद्रा (अधिक सोना), तन्द्रा (ऊँघना), भय, क्रोध, आलस्य और दीर्घसूत्रता (काम को कल पर टालना)** — ये 6 दोष छोड़ देने चाहिए।\n- **श्लोक 7 (रक्षा के 4 नियम):** *सत्येन रक्ष्यते धर्मो विद्या योगेन रक्ष्यते। मृजया रक्ष्यते रूपं कुलं वृत्तेन रक्ष्यते।।*\n  - **अर्थ:** **सत्य से धर्म**, **योग (निरंतर अभ्यास) से विद्या**, **मृजा (स्वच्छता/शृंगार) से रूप**, तथा **वृत्त (सदाचार/उत्तम आचरण) से कुल** की रक्षा होती है।",
    "concept_md_en": "### Key Verses 4–7 Decoded\n- **4 Supreme Qualities (V. 4):** Dharma = supreme good; Forgiveness = best peace; Knowledge = highest contentment; Ahimsa = brings true happiness.\n- **3 Doors of Hell (V. 5):** Lust (*Kama*), Anger (*Krodha*), and Greed (*Lobha*).\n- **6 Flaws to Abandon (V. 6):** *Nidra, Tandra, Bhaya, Krodha, Alasya, Dirghasutrata*.\n- **4 Protectors (V. 7):** *Satyena* -> Dharma, *Yogena* -> Vidya, *Mrijaya* -> Beauty, *Vrittena* -> Family lineage.",
    "exam_tip_hi": "बहुत बार पूछा गया MCQ: **(1) कुल की रक्षा किससे होती है?** → **वृत्तेन (आचरण से)**! **(2) विद्या की रक्षा किससे?** → **योगेन (अभ्यास से)**! **(3) रूप की रक्षा?** → **मृजया (स्वच्छता से)**!",
    "exam_tip_en": "Never mix these 4 protections: **Vidya <- Yoga** | **Dharma <- Satya** | **Rupa <- Mrija** | **Kula <- Vritta**!",
    "glossary_terms": [
      {
        "term_hi": "दीर्घसूत्रता (दी-र्घ-सू-त्र-ता)",
        "term_en": "Dirghasutrata",
        "pronunciation_hi": "दीर्घसूत्रता",
        "definition_hi": "काम को देर से करना या कल पर टालने की आदत।",
        "definition_en": "Procrastination / delaying tasks."
      },
      {
        "term_hi": "मृजया (मृ-ज-या)",
        "term_en": "Mrijaya",
        "pronunciation_hi": "मृजया",
        "definition_hi": "स्वच्छता / उबटन / साफ-सफाई से (\"मृजा\" तृतीया एकवचन)।",
        "definition_en": "Through cleanliness / careful grooming."
      },
      {
        "term_hi": "वृत्तेन (वृ-त्ते-न)",
        "term_en": "Vrittena",
        "pronunciation_hi": "वृत्तेन",
        "definition_hi": "उत्तम चरित्र या सदाचरण के द्वारा (न कि पैसे से)।",
        "definition_en": "By good moral conduct / character."
      }
    ],
    "quick_check": {
      "q_hi": "श्लोक 7 के अनुसार कुल और विद्या की रक्षा क्रमशः किससे होती है?",
      "q_en": "According to Verse 7, what protects family honor (Kula) and knowledge (Vidya)?",
      "answer_hi": "कुल की रक्षा **वृत्त (सदाचरण)** से और विद्या की रक्षा **योग (अभ्यास)** से होती है।",
      "answer_en": "Family honor is protected by **good conduct (Vrittena)** and knowledge by **steady practice (Yogena)**."
    }
  },
  {
    "id": "san7-sec3",
    "order": 3,
    "heading_hi": "3. सुलभ बनाम दुर्लभ सत्य, स्त्रियों का गौरव और 4 दोष-नाशक गुण (श्लोक 8–10)",
    "heading_en": "3. Rare Truth-Tellers, Honouring Women & Virtue Triumphs (V. 8–10)",
    "analogy_hi": "क्या आपके आस-पास ऐसे दोस्त हैं जो आपकी हर गलत बात में भी हाँ-में-हाँ मिलाएँ? विदुर जी कहते हैं — *मीठा बोलने वाले चापलूस (**सुलभाः**) तो हर जगह मिल जाते हैं, पर जो आपके भले के लिए कड़वा पर सच्चा रास्ता दिखाए (**अप्रियस्य च पथ्यस्य वक्ता श्रोता च दुर्लभः**), ऐसा सच्चा मित्र और श्रोता बहुत दुर्लभ होता है!*",
    "analogy_en": "Flatterers are everywhere (*Sulabhah*), says Vidura, but both a speaker and a listener of **unpleasant yet wholesome truth** (*apriyasya cha pathyasya*) are exceedingly rare (*durlabhah*)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "श्लोक 10: कौन-सा गुण किस बुराई को समाप्त (हन्ति) करता है?",
      "title_en": "Verse 10: Which Virtue Destroys Which Negativity?",
      "headers_hi": [
        "सद्गुण (संस्कृत पद)",
        "किसको नष्ट करता है (हन्ति)?",
        "सरल अर्थ"
      ],
      "headers_en": [
        "Virtue",
        "What It Destroys",
        "Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "विनयः (नम्रता)",
            "अकीर्तिम् (अपयश को)",
            "विनम्रता बदनामी/अपयश को मिटा देती है"
          ],
          "cells_en": [
            "Vinayah (Humility)",
            "Akirtim (Ill-fame)",
            "Humility overcomes disgrace"
          ]
        },
        {
          "cells_hi": [
            "पराक्रमः (साहस)",
            "अनर्थम् (संकट को)",
            "पुरुषार्थ व पराक्रम अनर्थ का नाश करता है"
          ],
          "cells_en": [
            "Parakramah (Valour)",
            "Anartham (Calamity)",
            "Courage overcomes misfortune"
          ]
        },
        {
          "cells_hi": [
            "क्षमा (माफ़ी)",
            "क्रोधम् (गुस्से को)",
            "क्षमाशीलता हमेशा क्रोध को शांत करती है"
          ],
          "cells_en": [
            "Kshama (Forgiveness)",
            "Krodham (Anger)",
            "Forgiveness conquers wrath"
          ]
        },
        {
          "cells_hi": [
            "आचारः (सदाचार)",
            "अलक्षणम् (कुरीति/बुरे लक्षण)",
            "सदाचार सभी बुरे लक्षणों को समाप्त करता है"
          ],
          "cells_en": [
            "Acharah (Good Conduct)",
            "Alakshanam (Bad signs)",
            "Virtuous behavior removes ill traits"
          ]
        }
      ]
    },
    "concept_md_hi": "### श्लोक 8, 9 एवं 10 (भावार्थ एवं परीक्षा तथ्य)\n- **श्लोक 8 (प्रियवादी बनाम पथ्यवादी):** *सुलभाः पुरुषा राजन् सततं प्रियवादिनः। अप्रियस्य च पथ्यस्य वक्ता श्रोता च दुर्लभः।।*\n  - **भावार्थ:** हे राजन् (धृतराष्ट्र)! सदा मीठा बोलने वाले पुरुष आसानी से मिल जाते हैं, किन्तु अप्रिय लगने वाले फिर भी कल्याणकारी (सच्चे) वचन बोलने वाला और उसे सुनने वाला दोनों ही दुर्लभ हैं।\n- **श्लोक 9 (नारी-गौरव):** *पूजनीया महाभागाः पुण्याश्च गृहदीप्तयः। स्त्रियः श्रियो गृहस्योक्तास्तस्माद्रक्ष्या विशेषतः।।*\n  - **भावार्थ:** स्त्रियाँ आदरणीय (पूजनीया), महाभाग्यशालिनी, पुण्यस्वरूपा, **घर की ज्योति (गृहदीप्तयः)** और **घर की लक्ष्मी (गृहस्य श्रियः)** कही गई हैं, इसलिए उनकी विशेष रूप से रक्षा व सम्मान किया जाना चाहिए।\n- **श्लोक 10 (आचार परमो धर्मः):** *आकृतिं (अकीर्तिं) विनयो हन्ति हन्त्यनर्थं पराक्रमः। हन्ति नित्यं क्षमा क्रोधमाचारो हन्त्यलक्षणम्।।*\n  - **भावार्थ:** विनय अपयश (अकीर्ति) को मारता है, पराक्रम अनर्थ को नष्ट करता है, क्षमा सदा क्रोध का नाश करती है और उत्तम आचार बुरे लक्षणों (अलक्षण) को समाप्त करता है।",
    "concept_md_en": "### Final Verses (8–10)\n- **Verse 8:** Sweet-talkers are easy to find; speakers and listeners of hard, beneficial truth (*pathyasya*) are rare.\n- **Verse 9:** Women are called *Grihadiptayah* (lamps of the home) and *Shriyah* (goddesses of domestic prosperity) — therefore specially worthy of reverence and protection.\n- **Verse 10:** *Vinaya* destroys disgrace, *Parakrama* calamity, *Kshama* anger, and *Achara* ill-omen/bad traits.",
    "exam_tip_hi": "बोर्ड में बहुत पूछा जाता है: **घर की लक्ष्मी (श्रियः)** और **गृहदीप्तयः** किन्हें कहा गया है? → **स्त्रियों (स्त्रियः)** को! और **विनयः किं हन्ति?** → **अकीर्तिम् (अपयश)**!",
    "exam_tip_en": "Twin board hits: *Grihadiptayah* = **Women (Striyah)**; *Vinaya* destroys **Akirti (ill-fame)**!",
    "glossary_terms": [
      {
        "term_hi": "गृहदीप्तयः (गृ-ह-दी-प्त-यः)",
        "term_en": "Grihadiptayah",
        "pronunciation_hi": "गृहदीप्तयः",
        "definition_hi": "घर को प्रकाशित करने वाली ज्योति (स्त्रियाँ)।",
        "definition_en": "Illuminating lamps of the household."
      },
      {
        "term_hi": "पथ्यस्य (प-थ्य-स्य)",
        "term_en": "Pathyasya",
        "pronunciation_hi": "पथ्यस्य",
        "definition_hi": "कल्याणकारी / हितकर (सच्चा उपदेश)।",
        "definition_en": "Wholesome, truly beneficial (advice)."
      }
    ],
    "quick_check": {
      "q_hi": "श्लोक 10 के अनुसार \"क्षमा\" और \"आचार\" क्रमशः किनको नष्ट करते हैं?",
      "q_en": "According to Verse 10, what do Forgiveness (Kshama) and Conduct (Achara) destroy?",
      "answer_hi": "क्षमा **क्रोध** को तथा आचार **अलक्षण (बुरे लक्षण)** को नष्ट करता है।",
      "answer_en": "**Kshama** destroys **anger (Krodha)**, and **Achara** destroys **bad traits (Alakshana)**."
    }
  },
  {
    "id": "san7-sec4",
    "order": 4,
    "heading_hi": "4. विदुरनीति व्याकरण, संधि-समास व बिहार बोर्ड के 2M / 5M उत्तर",
    "heading_en": "4. Viduraniti Grammar & Full-Mark BSEB Subjective Prep",
    "analogy_hi": "नीतिश्लोकाः के 10 में से कम-से-कम 2–3 MCQ और 1–2 लघु प्रश्न हर वर्ष बोर्ड पेपर में पक्के रहते हैं। खास बात यह है कि ये नीतियाँ जीवन भर मार्गदर्शन भी करती हैं!",
    "analogy_en": "Expect 3–5 marks straight from Nitishlokah every year — pairing textbook quotes with clean Hindi explanations secures effortless marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नीतिश्लोकाः के प्रमुख संधि, समास एवं धातु रूप",
      "title_en": "High-Yield Grammar from Nitishlokah",
      "headers_hi": [
        "पद",
        "विच्छेद / विग्रह",
        "व्याकरण तथ्य"
      ],
      "headers_en": [
        "Word",
        "Split / Dissolve",
        "Grammar Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "अनाहूतः / अपृष्टः / अनर्थः",
            "न आहूतः / न पृष्टः / न अर्थः",
            "नञ् तत्पुरुष समास (\"न\" अर्थ में)"
          ],
          "cells_en": [
            "Anahutah / Anarthah",
            "Na ahutah / Na arthah",
            "Nan-Tatpurusha Samasa"
          ]
        },
        {
          "cells_hi": [
            "नरकस्येदम्",
            "नरकस्य + इदम्",
            "गुण स्वर संधि (अ + इ = ए)"
          ],
          "cells_en": [
            "Narakasyedam",
            "Narakasya + idam",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "हन्त्यनर्थम्",
            "हन्ति + अनर्थम्",
            "यण् स्वर संधि (इ का य्)"
          ],
          "cells_en": [
            "Hantyanartham",
            "Hanti + anartham",
            "Yan Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "विद्यैका / अहिंसैका",
            "विद्या + एका / अहिंसा + एका",
            "वृद्धि स्वर संधि (आ + ए = ऐ)"
          ],
          "cells_en": [
            "Vidyaika / Ahimsaika",
            "Vidya + eka / Ahimsa + eka",
            "Vriddhi Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "रक्ष्यते / उच्यते",
            "रक्ष् / वच् + यक् + ते",
            "कर्मवाच्य लट् लकार प्रथम पु. एकवचन"
          ],
          "cells_en": [
            "Rakshyate / Uchyate",
            "Passive Present",
            "Karmavachya verbs"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड 2-अंकीय मॉडल उत्तर\n- **प्रश्न: नीतिश्लोकाः पाठ में मूढ़चेता नराधम किसे कहा गया है?**\n  - **उत्तर:** महात्मा विदुर के अनुसार जो व्यक्ति **बिना बुलाए अंदर प्रवेश करता है** (*अनाहूतः प्रविशति*), **बिना पूछे बहुत बोलता है** (*अपृष्टो बहु भाषते*), और **अविश्वसनीय व्यक्ति पर विश्वास करता है** (*अविश्वस्ते विश्वसिति*), वही मूढ़चेता नराधम (मूर्ख व नीच व्यक्ति) कहलाता है।",
    "concept_md_en": "### Subjective Tip\n- Always include the exact trio when answering on either *Mudhacheta* (3 signs), *Naraka* (3 gates), or *6 doshas* (*Nidra, Tandra, Bhaya, Krodha, Alasya, Dirghasutrata*).",
    "exam_tip_hi": "ध्यान दें: पाठ में **धृतराष्ट्र** प्रश्न पूछते हैं और **महात्मा विदुर** उत्तर देते हैं — यह अंश **महाभारत के उद्योगपर्व (विदुरनीति)** से संकलित है!",
    "exam_tip_en": "Interlocutors: Questioner = **King Dhritarashtra**, Speaker = **Mahatma Vidura**, Source = **Mahabharata Udyogaparva (Viduraniti)**.",
    "glossary_terms": [
      {
        "term_hi": "भूतिम् (भू-ति-म्)",
        "term_en": "Bhutim",
        "pronunciation_hi": "भूतिम्",
        "definition_hi": "उन्नति, कल्याण या ऐश्वर्य को (भूतिमिच्छता = उन्नति चाहने वाले द्वारा)।",
        "definition_en": "Prosperity, growth, wellbeing."
      },
      {
        "term_hi": "तत्त्वज्ञः (त-त्त्व-ज्ञः)",
        "term_en": "Tattvajnah",
        "pronunciation_hi": "तत्त्वज्ञः",
        "definition_hi": "सत्य या मूल रहस्य को जानने वाला।",
        "definition_en": "Knower of essential truth."
      }
    ],
    "quick_check": {
      "q_hi": "विदुरनीति किस ग्रन्थ का अंश है और यह किसके-किसके बीच का संवाद है?",
      "q_en": "Which epic contains Viduraniti, and between whom does the dialogue occur?",
      "answer_hi": "यह **महाभारत के उद्योगपर्व** का अंश है, तथा **धृतराष्ट्र और महात्मा विदुर** के बीच प्रश्नोत्तर रूप संवाद है।",
      "answer_en": "From **Mahabharata (Udyogaparva)**; dialogue between **Dhritarashtra and Vidura**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "ग्रन्थ व प्रवक्ता",
      "fact_hi": "स्रोत: महाभारत (उद्योगपर्व — विदुरनीति) | प्रवक्ता: महात्मा विदुर (धृतराष्ट्र के प्रति)।",
      "fact_en": "Mahabharata Udyogaparva (Viduraniti); Vidura to Dhritarashtra."
    },
    {
      "tag": "नरक के 3 द्वार",
      "fact_hi": "काम, क्रोध और लोभ — आत्मनाशक नरक के तीन द्वार हैं।",
      "fact_en": "Lust, Anger, Greed — 3 gates of ruin."
    },
    {
      "tag": "त्याज्य 6 दोष",
      "fact_hi": "निद्रा, तन्द्रा, भय, क्रोध, आलस्य और दीर्घसूत्रता।",
      "fact_en": "Sleep, drowsiness, fear, anger, laziness, procrastination."
    },
    {
      "tag": "4 रक्षा नियम",
      "fact_hi": "सत्य से धर्म, योग से विद्या, मृजा से रूप, वृत्त (आचरण) से कुल की रक्षा।",
      "fact_en": "Satya-Dharma, Yoga-Vidya, Mrija-Rupa, Vritta-Kula."
    },
    {
      "tag": "मूढ़चेता लक्षण",
      "fact_hi": "अनाहूत प्रविशति, अपृष्टो बहु भाषते, अविश्वस्ते विश्वसिति।",
      "fact_en": "Enters uninvited, speaks unasked, trusts unreliables."
    },
    {
      "tag": "स्त्रियों का गौरव",
      "fact_hi": "स्त्रियाँ \"गृहदीप्तयः\" व \"गृहस्य श्रियः\" हैं अतः विशेष रक्षणीय हैं।",
      "fact_en": "Women are lamps and fortunes of the household."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"योगेन रक्ष्यते विद्या\" और \"वृत्तेन रक्ष्यते कुलम्\" को उलटा कर देना।",
      "mistake_en": "Swapping Yoga (practice) and Vritta (conduct).",
      "fix_hi": "अभ्यास (**योगेन**) से **विद्या**; अच्छे आचरण (**वृत्तेन**) से **कुल (परिवार)** की रक्षा होती है!",
      "fix_en": "Practice (*Yogena*) guards Knowledge; Conduct (*Vrittena*) guards Family."
    },
    {
      "mistake_hi": "नीतिश्लोकाः का स्रोत \"रामायण\" या \"पञ्चतन्त्र\" लिख देना।",
      "mistake_en": "Writing Ramayana instead of Mahabharata for Nitishlokah.",
      "fix_hi": "विदुर **महाभारत** में थे (उद्योगपर्व) — अतः नीतिश्लोकाः का स्रोत **महाभारत** है!",
      "fix_en": "Vidura belongs to the **Mahabharata (Udyogaparva)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "उन्नति चाहने वाले द्वारा त्याज्य 6 दोष व नरक के 3 द्वार",
      "topic_en": "6 Faults to Abandon & 3 Gates to Hell",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मूढ़चेता नराधम के 3 लक्षण व पण्डित लक्षण",
      "topic_en": "Traits of a Fool vs True Scholar",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch7',
  2,
  'छात्र विदुरनीति के श्लोकों का उच्चारण कर पण्डित व मूढ़ के अंतर, 6 त्याज्य दोष, 3 द्वार और 4 रक्षा सूत्रों को जीवन में अपनाने हेतु प्रेरित होंगे।',
  'Students will recite Viduraniti verses, contrast Pandita vs fool, and remember the 3-6-4 ethical matrices.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "धृतराष्ट्र-विदुर प्रसंग, पण्डित बनाम मूढ़चेता और नरक के 3 द्वार",
    "phase_en": "Context of Viduraniti, Pandita vs Fool & 3 Hell-Gates",
    "teacher_action_hi": "महाभारत युद्ध से पूर्व चिंतित धृतराष्ट्र को विदुर की सलाह से पाठ शुरू करें। श्लोक 1, 3 व 5 का सस्वर पाठ कराकर \"अनाहूतः\", \"अपृष्टः\" व \"काम-क्रोध-लोभ\" बोर्ड पर लिखें।",
    "teacher_action_en": "Set the Mahabharata context, chant Verses 1, 3 & 5, and write the 3 traits of a fool and 3 gates of ruin.",
    "student_check_hi": "छात्रों से पूछें: \"मूढ़चेता के कौन-से तीन काम श्लोक में बताए गए?\"",
    "student_check_en": "Ask students to name all 3 habits of a fool from Verse 3."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विद्यार्थी जीवन के 6 त्याज्य दोष, श्लोक 7 रक्षा सूत्र और नारी-सम्मान",
    "phase_en": "6 Student Faults, Verse 7 Protection Table & Verse 9",
    "teacher_action_hi": "श्लोक 6 के 6 दोषों (निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता) पर छात्रों से आत्म-मूल्यांकन कराएँ कि वे कौन-सा दोष आज छोड़ेंगे। श्लोक 7 के चारों जोड़े रटवाएँ नहीं, समझाकर मिलवाएँ।",
    "teacher_action_en": "Use Verse 6 as a self-reflection check on procrastination and sleep, and practice matching the 4 protections in Verse 7.",
    "student_check_hi": "श्लोक 7 की खाली जगह भरवाएँ: \"_____ रक्ष्यते रूपं, कुलं _____ रक्ष्यते\"।",
    "student_check_en": "Quick fill-in check: Mrija -> Rupa, Vritta -> Kula."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड विदुरनीति शॉर्टकट",
    "heading_en": "Blackboard Viduraniti Quick Box",
    "points_hi": [
      "स्रोत: महाभारत (उद्योगपर्व, विदुरनीति) | प्रवक्ता: महात्मा विदुर (धृतराष्ट्र के प्रति)",
      "नरक के 3 द्वार: काम, क्रोध, लोभ | मूढ़चेता: अनाहूतः, अपृष्टो बहु भाषते, अविश्वस्ते विश्वसिति",
      "त्याज्य 6 दोष: निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता",
      "4 रक्षा: सत्य → धर्म | योग (अभ्यास) → विद्या | मृजा → रूप | वृत्त (सदाचार) → कुल"
    ],
    "points_en": [
      "Source: Mahabharata Udyogaparva | Vidura -> Dhritarashtra",
      "3 Gates: Kama, Krodha, Lobha | 6 Faults: Nidra, Tandra, Bhaya, Krodha, Alasya, Dirghasutrata",
      "4 Protectors: Satya-Dharma, Yoga-Vidya, Mrija-Rupa, Vritta-Kula"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मैं कौन-सा एक दोष छोड़ूँगा? (कक्षा संकल्प एवं जोड़ी मिलान)",
    "title_en": "Self-Audit on the 6 Faults + Verse 7 Matching",
    "materials_hi": "केवल श्यामपट्ट और छात्र अभ्यास पुस्तिका",
    "materials_en": "Chalkboard and student notebooks",
    "steps_hi": "प्रत्येक छात्र 6 दोषों में से अपनी एक कमजोरी पहचानकर सुधार का उपाय बोले और अपने सहपाठी से श्लोक 7 के चारों जोड़े पूछे।",
    "steps_en": "Students pick one personal habit to improve from the 6 faults and quiz partners on Verse 7."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "श्लोक 6 (6 दोष) और श्लोक 7 (4 रक्षा नियम) को संस्कृत में लिखकर उनका हिंदी अर्थ लिखें।",
    "task_en": "Write Verses 6 and 7 in Sanskrit along with their Hindi meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "\"नरक के तीन द्वार\", \"मूढ़चेता के लक्षण\" और \"पण्डित किसे कहते हैं\" के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark Hindi answers for the 3 hell-gates, fool traits, and Pandita."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "श्लोक 8 के आधार पर बताएँ कि कड़वा पर हितकारी सत्य बोलने वाले और सुनने वाले दुर्लभ क्यों हैं? (5 वाक्य)",
    "task_en": "Reflect in 5 sentences on why speakers and listeners of hard, helpful truth are rare."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"तन्द्रा\" और \"दीर्घसूत्रता\" को एक ही या अलग-अलग गलत अर्थों में लिख देते हैं।",
    "misconception_en": "Students confuse Tandra with Dirghasutrata.",
    "correction_hi": "**तन्द्रा** = ऊँघना / सुस्ती (drowsiness); **दीर्घसूत्रता** = काम को देर तक टालते रहना (procrastination)!",
    "correction_en": "**Tandra** = drowsiness; **Dirghasutrata** = procrastination (putting off tasks)."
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
    '10000008-0007-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'रक्षा सूत्र श्लोक 7', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'धर्म, विद्या, रूप और कुल — चारों की रक्षा क्रमशः किससे होती है?',
    'What protects Dharma, Vidya, Rupa (beauty), and Kula (family)?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "श्लोक 7 (\"सत्येन रक्ष्यते धर्मो...\") के अनुसार धर्म, विद्या, रूप और कुल की रक्षा किससे होती है?",
  "front_en": "State the 4 protectors of Dharma, Vidya, Rupa, and Kula.",
  "back_hi": "धर्म = सत्य से (सत्येन) · विद्या = अभ्यास/योग से (योगेन) · रूप = स्वच्छता से (मृजया) · कुल = सदाचरण से (वृत्तेन)।",
  "back_en": "Dharma = Truth · Vidya = Practice (Yoga) · Beauty = Cleanliness (Mrija) · Family = Good conduct (Vritta).",
  "pronunciation_hi": "स-त्ये-न · यो-गे-न · मृ-ज-या · वृ-त्ते-न",
  "mnemonic_hi": "स-यो-मृ-वृ: सत्य → धर्म, योग → विद्या, मृजा → रूप, वृत्त → कुल!",
  "mnemonic_en": "Chain: Satya -> Dharma | Yoga -> Vidya | Mrija -> Rupa | Vritta -> Kula!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'नरक के 3 द्वार व 6 दोष', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    'नरक के 3 द्वार और उन्नति में बाधक 6 दोष कौन-कौन से हैं?',
    'List the 3 gateways to hell and the 6 faults obstructing progress.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विदुरनीति के अनुसार नरक के 3 द्वार और ऐश्वर्य/उन्नति के लिए त्याज्य 6 दोष बताएँ।",
  "front_en": "Recall the 3 gates of ruin and 6 faults to give up for prosperity.",
  "back_hi": "नरक के 3 द्वार: काम, क्रोध, लोभ · त्याज्य 6 दोष: निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता।",
  "back_en": "3 Gates: Lust, Anger, Greed · 6 Faults: Sleep, Drowsiness, Fear, Anger, Laziness, Procrastination.",
  "pronunciation_hi": "का-म-क्रो-ध-लो-भ · नि-द्रा-त-न्द्रा-भ-य-क्रो-ध-आ-ल-स्य-दी-र्घ-सू-त्र-ता",
  "mnemonic_hi": "3 द्वार = का-क्रो-लो (काम, क्रोध, लोभ); 6 दोष दोनों \"क्रोध\" में मिलते हैं!",
  "mnemonic_en": "Notice \"Krodha\" (Anger) appears in BOTH lists!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'दोष-नाशक गुण मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'श्लोक 10 के अनुसार किस गुण से क्या नष्ट होता है — सही मिलान करें:',
    'Match each virtue in Column A with what it destroys in Column B (Verse 10):',
    NULL, NULL,
    'विनय, पराक्रम, क्षमा और आचार के जोड़े मिलाएँ।', 'Pair Vinaya, Parakrama, Kshama, and Achara accurately.',
    'विनय → अकीर्ति (अपयश), पराक्रम → अनर्थ, क्षमा → क्रोध, आचार → अलक्षण (बुरे लक्षण)।', 'All 4 match Verse 10 directly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सद्गुणों को उनके नष्ट किए जाने वाले दोष से मिलाएँ",
  "instruction_en": "Match virtues to what they conquer",
  "pairs": [
    {
      "id": "s7-m1",
      "left_hi": "विनयः (नम्रता)",
      "left_en": "Vinayah (Humility)",
      "right_hi": "अकीर्ति (अपयश) का नाश",
      "right_en": "Destroys disgrace (Akirti)"
    },
    {
      "id": "s7-m2",
      "left_hi": "पराक्रमः (साहस)",
      "left_en": "Parakramah (Valour)",
      "right_hi": "अनर्थ (संकट) का नाश",
      "right_en": "Destroys calamity (Anartha)"
    },
    {
      "id": "s7-m3",
      "left_hi": "क्षमा (माफ़ी)",
      "left_en": "Kshama (Forgiveness)",
      "right_hi": "क्रोध का नाश",
      "right_en": "Destroys anger (Krodha)"
    },
    {
      "id": "s7-m4",
      "left_hi": "आचारः (सदाचार)",
      "left_en": "Acharah (Conduct)",
      "right_hi": "अलक्षण (बुरे लक्षण) का नाश",
      "right_en": "Destroys bad traits (Alakshana)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'श्लोक निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही नीति-पंक्ति सजाएँ: "सत्य से धर्म और योग से विद्या की रक्षा होती है।"',
    'Build the Sanskrit verse line: "Truth protects Dharma; Practice protects Vidya."',
    NULL, NULL,
    'पहले "सत्येन रक्ष्यते धर्मो", फिर "विद्या योगेन रक्ष्यते" जोड़ें।', 'Sequence: "सत्येन रक्ष्यते धर्मो विद्या योगेन रक्ष्यते".',
    'श्लोक 7 का पूर्वार्ध: "सत्येन रक्ष्यते धर्मो विद्या योगेन रक्ष्यते"।', 'Exact half-verse: "सत्येन रक्ष्यते धर्मो विद्या योगेन रक्ष्यते".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सत्य से धर्म की तथा योग (अभ्यास) से विद्या की रक्षा होती है।",
  "prompt_en": "Assemble the first half of Verse 7 from Viduraniti",
  "grammar_formula": "तृतीया (सत्येन) + रक्ष्यते + धर्मो | विद्या + तृतीया (योगेन) + रक्ष्यते",
  "tokens": [
    "सत्येन",
    "रक्ष्यते",
    "धर्मो",
    "विद्या",
    "योगेन",
    "रक्ष्यते"
  ],
  "distractors": [
    "असत्येन",
    "वृत्तेन"
  ],
  "correct_sentence": "सत्येन रक्ष्यते धर्मो विद्या योगेन रक्ष्यते",
  "pronunciation_hi": "स-त्ये-न र-क्ष्य-ते ध-र्मो वि-द्या यो-गे-न र-क्ष्य-ते"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'श्लोक निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही नीति-पंक्ति बनाएँ: "काम, क्रोध और लोभ — आत्मनाश के तीन नरक द्वार हैं।"',
    'Arrange the Sanskrit half-verse naming the 3 gates to hell:',
    NULL, NULL,
    'श्लोक 5 की पंक्ति: "त्रिविधं नरकस्येदं द्वारं नाशनमात्मनः"।', 'Order: "त्रिविधं नरकस्य इदं द्वारं नाशनम् आत्मनः".',
    'सही पंक्ति: "त्रिविधं नरकस्य इदं द्वारं नाशनम् आत्मनः"।', 'Verse 5 opening: "त्रिविधं नरकस्य इदं द्वारं नाशनम् आत्मनः".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "यह नरक का तीन प्रकार का द्वार आत्मा का नाश करने वाला है।",
  "prompt_en": "Assemble the opening line of Verse 5 (Three Gates to Hell)",
  "grammar_formula": "विशेषण (त्रिविधम्) + षष्ठी (नरकस्य) + इदम् + द्वारम् + नाशनम् + आत्मनः",
  "tokens": [
    "त्रिविधं",
    "नरकस्य",
    "इदं",
    "द्वारं",
    "नाशनम्",
    "आत्मनः"
  ],
  "distractors": [
    "स्वर्गस्य",
    "षड्विधं"
  ],
  "correct_sentence": "त्रिविधं नरकस्य इदं द्वारं नाशनम् आत्मनः",
  "pronunciation_hi": "त्रि-वि-धं न-र-क-स्ये-दं द्वा-रं ना-श-न-मा-त्म-नः"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'चरित्र पहचान लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'विदुरनीति के अनुसार किस व्यवहार वाले व्यक्ति को "पण्डितः" (सच्चा ज्ञानी) माना जाएगा?',
    'Which person exemplifies a true "Pandita" according to Verses 1–2 of Nitishlokah?',
    NULL, NULL,
    'शीत-उष्ण, भय-रति और तत्त्वज्ञ/योगज्ञ गुणों को पहचानें।', 'Look for emotional steadiness and mastery of truth and action.',
    'जिसके कार्य में सर्दी-गर्मी, भय या समृद्धि बाधा न डाले तथा जो सब जीवों के तत्त्व व कर्मों के कौशल को जानता हो, वही पण्डित है।', 'A Pandita remains steady regardless of heat/cold or wealth/loss and knows truth and right action.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "विदुरनीति कसौटी: सच्चा \"पण्डित\" बनाम \"मूढ़चेता\"",
  "scene_title_en": "Vidura’s Test: True Scholar (Pandita) vs Fool",
  "prompt_hi": "नीचे दिए गए आचरणों में से महात्मा विदुर ने किसे \"पण्डित\" कहा है?",
  "prompt_en": "Pick the exact behavior that defines a true Pandita in Nitishlokah:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "MessageSquare",
      "label_hi": "जो बिना बुलाए सभा में चला जाए और बिना पूछे खूब बोलता रहे।",
      "label_en": "One who enters uninvited and speaks unasked."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "जो केवल अपने स्वार्थ के लिए मीठा बोलकर दूसरों को धोखा दे।",
      "label_en": "One who only flatters selfishly."
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "जिसके काम में सर्दी-गर्मी, भय या सुख-दुःख विघ्न न डालें और जो तत्त्वज्ञ व उपायज्ञ हो।",
      "label_en": "One whose duty is unshaken by heat, cold, fear, or fortune, knowing truth and skilled action."
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "जो आलस्य और दीर्घसूत्रता के साथ हमेशा काम को कल पर टालता रहे।",
      "label_en": "One who delays tasks with laziness and procrastination."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'ग्रन्थ स्रोत MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'नीतिश्लोकाः पाठ महाभारत के किस पर्व से संकलित है?',
    'From which Parva (book) of the Mahabharata is "Nitishlokah" taken?',
    $json$[{"key":"A","text_hi":"वनपर्व","text_en":"Vanaparva"},{"key":"B","text_hi":"उद्योगपर्व (विदुरनीति)","text_en":"Udyogaparva (Viduraniti)"},{"key":"C","text_hi":"भीष्मपर्व","text_en":"Bhishmaparva"},{"key":"D","text_hi":"शान्तिपर्व","text_en":"Shantiparva"}]$json$::jsonb, 'B',
    'युद्ध से पहले धृतराष्ट्र के मन की शांति हेतु विदुर का उपदेश।', 'The book just before the war, containing Viduraniti.',
    'नीतिश्लोकाः पाठ महाभारत के **उद्योगपर्व** (अध्याय 33–40, विदुरनीति) से संकलित है।', 'Nitishlokah comes from Viduraniti inside Mahabharata’s Udyogaparva.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'नरक द्वार MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'विदुरनीति के अनुसार नरक के कितने द्वार बताए गए हैं?',
    'How many gateways to hell (ruin of the self) are described in Nitishlokah?',
    $json$[{"key":"A","text_hi":"दो","text_en":"Two"},{"key":"B","text_hi":"चार","text_en":"Four"},{"key":"C","text_hi":"पाँच","text_en":"Five"},{"key":"D","text_hi":"तीन (काम, क्रोध, लोभ)","text_en":"Three (Lust, Anger, Greed)"}]$json$::jsonb, 'D',
    '"त्रिविधं नरकस्येदं द्वारं नाशनमात्मनः"।', 'Recall "Trividham narakasyedam dvaram".',
    'नरक के **तीन** द्वार हैं — काम, क्रोध तथा लोभ।', 'There are 3 gates: Lust, Anger, and Greed.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'रक्षा सूत्र MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'किससे विद्या की रक्षा होती है?',
    'By what is knowledge (Vidya) protected?',
    $json$[{"key":"A","text_hi":"योग (निरंतर अभ्यास) से","text_en":"Practice / Discipline (Yogena)"},{"key":"B","text_hi":"सत्य से","text_en":"Truth"},{"key":"C","text_hi":"मृजा से","text_en":"Cleanliness"},{"key":"D","text_hi":"वृत्त (आचरण) से","text_en":"Good conduct"}]$json$::jsonb, 'A',
    '"विद्या _____ रक्ष्यते" (श्लोक 7)।', 'Recall the second pair in Verse 7.',
    'निरंतर अभ्यास (**योगेन**) से विद्या की रक्षा होती है; सत्य से धर्म, मृजा से रूप व वृत्त से कुल की रक्षा होती है।', 'Vidya is guarded by continuous practice (Yogena).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'कुल व रूप रक्षा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कुल की रक्षा किससे होती है?',
    'What protects family honor (Kula)?',
    $json$[{"key":"A","text_hi":"सत्य से","text_en":"Truth"},{"key":"B","text_hi":"धन से","text_en":"Wealth"},{"key":"C","text_hi":"वृत्त (उत्तम आचरण) से","text_en":"Virtuous conduct (Vrittena)"},{"key":"D","text_hi":"अभिमान से","text_en":"Pride"}]$json$::jsonb, 'C',
    '"कुलं _____ रक्ष्यते" — धन से नहीं बल्कि चरित्र से!', 'Not wealth, not force — moral conduct.',
    '"कुलं वृत्तेन रक्ष्यते" — सदाचार/उत्तम चरित्र (वृत्त) से कुल की रक्षा होती है।', 'Family honor is protected by virtuous conduct (Vrittena).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'मूढ़चेता व त्याज्य दोष MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'ऐश्वर्य (उन्नति) चाहने वाले पुरुष को कितने दोष त्याग देने चाहिए?',
    'How many faults must a person desiring prosperity abandon according to Verse 6?',
    $json$[{"key":"A","text_hi":"तीन","text_en":"Three"},{"key":"B","text_hi":"छह (षड् दोषाः)","text_en":"Six (Shad doshah)"},{"key":"C","text_hi":"आठ","text_en":"Eight"},{"key":"D","text_hi":"दस","text_en":"Ten"}]$json$::jsonb, 'B',
    'निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता — गिनें!', '"Shad doshah purusheneha hatavya bhutimichchhata".',
    'उन्नति चाहने वाले पुरुष को निद्रा, तन्द्रा, भय, क्रोध, आलस्य और दीर्घसूत्रता — ये **6 (षड्)** दोष त्यागने चाहिए।', 'Six faults must be abandoned.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'उत्तम शान्ति व अहिंसा MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'नीतिश्लोकाः के अनुसार परम तृप्ति (संतोष) देने वाली कौन है और उत्तम शान्ति क्या है?',
    'What brings supreme contentment, and what is the highest peace in Verse 4?',
    $json$[{"key":"A","text_hi":"क्रोध से तृप्ति और लोभ से शान्ति","text_en":"Anger and greed"},{"key":"B","text_hi":"धन से तृप्ति और भय से शान्ति","text_en":"Wealth and fear"},{"key":"C","text_hi":"अहंकार से तृप्ति और कलह से शान्ति","text_en":"Pride and strife"},{"key":"D","text_hi":"विद्या से परम तृप्ति और क्षमा से उत्तम शान्ति","text_en":"Knowledge gives contentment; Forgiveness gives highest peace"}]$json$::jsonb, 'D',
    '"क्षमैका शान्तिरुत्तमा, विद्यैका परमा तृप्तिः"।', 'Translate "Kshamaika shantiruttama, vidyaika parama triptih".',
    'विदुर के अनुसार **विद्या** परम तृप्ति देने वाली है और **क्षमा** उत्तम शान्ति है।', 'Knowledge grants supreme contentment; forgiveness grants highest peace.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'Exam Pool: गृहलक्ष्मी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'नीतिश्लोकाः में "घर की लक्ष्मी (गृहस्य श्रियः / गृहदीप्तयः)" किसे कहा गया है?',
    'Who are called the "lamps and fortunes of the home" in Verse 9 of Nitishlokah?',
    $json$[{"key":"A","text_hi":"स्त्रियों को","text_en":"Women (Striyah)"},{"key":"B","text_hi":"सम्पत्ति को","text_en":"Gold coins"},{"key":"C","text_hi":"भवन को","text_en":"Mansions"},{"key":"D","text_hi":"आलसियों को","text_en":"Lazy persons"}]$json$::jsonb, 'A',
    '"पूजनीया महाभागाः पुण्याश्च गृहदीप्तयः..." आगे का पद।', 'Complete: "Striyah shriyo grihasyoktah".',
    'श्लोक 9 में **स्त्रियों (स्त्रियः)** को घर की शोभा, लक्ष्मी व महाभागा बताकर विशेष रूप से रक्षणीय कहा गया है।', 'Women are honored as Grihadiptayah and Shriyah.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'Exam Pool: गुण-दोष नाश', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"विनय" किसका नाश करता है?',
    'What does Vinaya (humility) destroy according to Verse 10?',
    $json$[{"key":"A","text_hi":"क्रोध का","text_en":"Anger"},{"key":"B","text_hi":"अनर्थ का","text_en":"Calamity"},{"key":"C","text_hi":"अपयश / अकीर्ति का","text_en":"Ill-fame / Disgrace (Akirti)"},{"key":"D","text_hi":"सत्य का","text_en":"Truth"}]$json$::jsonb, 'C',
    'श्लोक 10: अकीर्तिं विनयो हन्ति, हन्त्यनर्थं पराक्रमः।', 'Verse 10: Vinaya conquers ill-repute, whereas valour conquers calamity.',
    'विनम्रता (विनय) सदैव **अपयश (अकीर्ति)** को नष्ट करती है।', 'Humility overcomes disgrace (Akirti).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अपने जीवन की उन्नति चाहने वाले पुरुष को कौन-से 6 दोष त्याग देने चाहिए? (हिंदी में लिखें)',
    'Which 6 faults should a person seeking prosperity abandon according to Viduraniti?',
    NULL, NULL,
    'श्लोक 6 के सभी छह नाम (निद्रा, तन्द्रा, भय, क्रोध, आलस्य, दीर्घसूत्रता) अर्थ सहित लिखें।', 'List all 6 faults cleanly.',
    NULL, NULL,
    'महात्मा विदुर के अनुसार इस लोक में अपनी उन्नति (ऐश्वर्य) चाहने वाले व्यक्ति को निम्नलिखित **छह दोष** त्याग देने चाहिए:
**1. निद्रा** (अधिक सोना), **2. तन्द्रा** (ऊँघना), **3. भय** (डर), **4. क्रोध** (गुस्सा), **5. आलस्य** (सुस्ती), तथा **6. दीर्घसूत्रता** (काम को कल पर टालने की आदत)।', 'According to Mahatma Vidura, anyone desiring prosperity (*bhuti*) must give up **6 faults**: **1. Nidra** (excess sleep), **2. Tandra** (drowsiness), **3. Bhaya** (fear), **4. Krodha** (anger), **5. Alasya** (laziness), and **6. Dirghasutrata** (procrastination).',
    $json$[{"cue_hi":"निद्रा, तन्द्रा, भय","cue_en":"Sleep, drowsiness, fear"},{"cue_hi":"क्रोध, आलस्य, दीर्घसूत्रता","cue_en":"Anger, laziness, procrastination"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रथम तीन दोषों (निद्रा, तन्द्रा, भय) के नाम लिखने पर","criterion_en":"Names sleep, drowsiness, fear"},{"step_no":2,"marks":1,"criterion_hi":"शेष तीन दोषों (क्रोध, आलस्य, दीर्घसूत्रता) व अर्थ पर","criterion_en":"Names anger, laziness, procrastination"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0007-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch7', 'दीर्घ / निबन्धात्मक (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"नीतिश्लोकाः" पाठ के आधार पर पण्डित के लक्षण, मूढ़चेता के लक्षण तथा विदुर की प्रमुख नीतियों का वर्णन करें।',
    'Describe the traits of a Pandita, a fool, and the major ethical principles from Nitishlokah.',
    NULL, NULL,
    'स्रोत (महाभारत उद्योगपर्व), पण्डित (2 श्लोक), मूढ़ (3 गुण), 3 द्वार, 6 दोष, 4 रक्षा व नारी सम्मान लिखें।', 'Cover Viduraniti source, Pandita, Fool, 3 gates, 6 faults, 4 protectors & respect for women.',
    NULL, NULL,
    '**"नीतिश्लोकाः"** महाभारत के **उद्योगपर्व (विदुरनीति)** से संकलित है, जिसमें महात्मा विदुर ने जीवन-दर्शन के अमर सूत्र दिए हैं:

1. **पण्डित के लक्षण:** जिसके कर्म में सर्दी, गर्मी, भय या सम्पन्नता बाधा नहीं बनते, और जो तत्त्वज्ञ, योगज्ञ तथा उपायज्ञ है — वही सच्चा पण्डित है।
2. **मूढ़चेता नराधम:** बिना बुलाए आने वाला, बिना पूछे बोलने वाला और अविश्वसनीय पर भरोसा करने वाला नीच व मूर्ख है।
3. **नरक के 3 द्वार व 6 त्याज्य दोष:** काम, क्रोध व लोभ नरक के तीन द्वार हैं; उन्नति चाहने वाले को निद्रा, तन्द्रा, भय, क्रोध, आलस्य व दीर्घसूत्रता त्यागने चाहिए।
4. **रक्षा-नियम व नारी-सम्मान:** सत्य से धर्म, अभ्यास से विद्या, स्वच्छता से रूप तथा सदाचार से कुल की रक्षा होती है। स्त्रियाँ घर की लक्ष्मी (*गृहदीप्तयः*) हैं, अतः वे सदा पूजनीय एवं रक्षणीय हैं।', '**"Nitishlokah"** compiles 10 verses from **Viduraniti** (Mahabharata Udyogaparva):

1. **True Pandita:** Undeterred by heat, cold, fear, or fortune; skilled in truth, action, and remedy.
2. **Fool (*Mudhacheta*):** Enters uninvited, speaks unasked, trusts the untrustworthy.
3. **Ruins & Faults:** Abandon the 3 hell-gates (lust, anger, greed) and 6 progress-blockers (sleep, drowsiness, fear, anger, laziness, procrastination).
4. **Protectors & Honour:** Truth guards Dharma, practice guards Vidya, cleanliness beauty, and character family; women are honored as illuminating fortunes of the home.',
    $json$[{"cue_hi":"पण्डित (स्थिरता + तत्त्वज्ञ) बनाम मूढ़ (3 लक्षण)","cue_en":"Pandita vs Fool"},{"cue_hi":"3 नरक द्वार + 6 त्याज्य दोष","cue_en":"3 hell-gates + 6 faults"},{"cue_hi":"सत्य-योग-मृजा-वृत्त 4 रक्षा","cue_en":"4 protections"},{"cue_hi":"नारी सम्मान व विनय-पराक्रम-क्षमा-आचार","cue_en":"Women & 4 virtues"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विदुरनीति स्रोत व पण्डित लक्षण","criterion_en":"Source and Pandita traits"},{"step_no":2,"marks":1.5,"criterion_hi":"मूढ़चेता के 3 लक्षण व नरक के 3 द्वार","criterion_en":"Fool traits & 3 gates"},{"step_no":3,"marks":1.5,"criterion_hi":"6 त्याज्य दोष व श्लोक 7 के 4 रक्षा नियम","criterion_en":"6 faults & 4 protections"},{"step_no":4,"marks":1,"criterion_hi":"नारी गौरव व विनय-क्षमा-आचार निष्कर्ष","criterion_en":"Women honor & concluding virtues"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-10-SAN-CH8 — Karmavirakatha (The Triumph of Diligence — Rampravesh Ram of Bhikhantola)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-san-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कर्मवीरकथा (रामप्रवेश राम)",
  "title_en": "30-Second Mindmap: Karmavirakatha (Rampravesh Ram)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "san8-root",
    "label_hi": "कर्मवीरकथा (रामप्रवेश राम)",
    "label_en": "Karmavirakatha — Rampravesh Ram",
    "subtitle_hi": "पीयूषम्-2, पाठ 8 · मूल सूत्र: \"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\"",
    "subtitle_en": "Piyusham-2, Ch 8 · Motto: Fortune Favours the Industrious"
  },
  "branches": [
    {
      "id": "san8-b1",
      "label_hi": "1. पृष्ठभूमि: भीखनटोला (बिहार)",
      "label_en": "1. Village Bhikhantola (Bihar)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "san8-b1a",
          "label_hi": "बिहार राज्य का दुर्गम ग्राम \"भीखनटोला\"; निर्धन, अशिक्षित, कष्टमय जीवन",
          "label_en": "Remote Bhikhantola in Bihar; extreme poverty and deprivation"
        },
        {
          "id": "san8-b1b",
          "label_hi": "टूटी-फूटी झोपड़ी (जीर्णशीर्णम्) केवल धूप से बचाती थी, वर्षा से नहीं",
          "label_en": "Crumbling hut shielded from heat but leaked in monsoon rain"
        }
      ]
    },
    {
      "id": "san8-b2",
      "label_hi": "2. शिक्षक की नवीन दृष्टि (टर्निंग पॉइंट)",
      "label_en": "2. Mentor Teacher & Primary School",
      "color": "#059669",
      "children": [
        {
          "id": "san8-b2a",
          "label_hi": "गाँव से 1 कोस दूर प्राथमिक विद्यालय; नवीन-दृष्टि-सम्पन्न शिक्षक ने खेलते बालक में प्रतिभा देखी",
          "label_en": "School 1 kos away; visionary teacher spotted talent in the playing boy"
        },
        {
          "id": "san8-b2b",
          "label_hi": "कर्मवीर: जीवन का परम लक्ष्य = विद्या की प्राप्ति (स्वाध्याय व निरंतर लगन)",
          "label_en": "Rampravesh made learning his life mission despite poverty"
        }
      ]
    },
    {
      "id": "san8-b3",
      "label_hi": "3. शिक्षा संघर्ष व प्रथम स्थान",
      "label_en": "3. Struggles & Academic Topper",
      "color": "#D97706",
      "children": [
        {
          "id": "san8-b3a",
          "label_hi": "छात्रवृत्ति (Scholarship) व छोटे बच्चों को ट्यूशन पढ़ाकर उच्च विद्यालय व महाविद्यालय में प्रवेश",
          "label_en": "Funded college via scholarships and tutoring junior students"
        },
        {
          "id": "san8-b3b",
          "label_hi": "स्नातक (Graduation) परीक्षा में पूरे महाविद्यालय में प्रथम स्थान पाया!",
          "label_en": "Secured 1st position in the B.A. / Graduation examination!"
        }
      ]
    },
    {
      "id": "san8-b4",
      "label_hi": "4. केन्द्रीय लोक सेवा में महाविजय",
      "label_en": "4. Central Public Service Triumph",
      "color": "#7C3AED",
      "children": [
        {
          "id": "san8-b4a",
          "label_hi": "स्वाध्याय से केन्द्रीय लोक सेवा परीक्षा (UPSC) में उन्नत स्थान प्राप्त किया",
          "label_en": "Topped into high rank in Central Public Service exam via self-study"
        },
        {
          "id": "san8-b4b",
          "label_hi": "साक्षात्कार (Interview) में समिति उनके व्यापक ज्ञान व कठिन परिश्रम से मुग्ध हो गई!",
          "label_en": "Interview board admired his vast knowledge & persevering character"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "san8-sec1",
    "order": 1,
    "heading_hi": "1. बिहार के भीखनटोला की झोपड़ी से \"कर्मवीर\" रामप्रवेश राम का उदय",
    "heading_en": "1. From a Leaky Hut in Bhikhantola (Bihar) to National Distinction",
    "analogy_hi": "यह कहानी दूर किसी महल की नहीं, बल्कि अपने ही **बिहार** के एक पिछड़े गाँव **भीखनटोला** की है! सोचिए — घर इतना टूटा था कि धूप तो रुकती पर बारिश टपकती थी, पिता मजदूरी करते, पढ़ने का कोई माहौल नहीं — फिर भी एक गाँव के सरकारी शिक्षक की पारखी नज़र और **रामप्रवेश राम** के अदम्य स्वाध्याय ने उन्हें भारत की सबसे बड़ी परीक्षा **(केन्द्रीय लोक सेवा आयोग)** में पहुँचा दिया!",
    "analogy_en": "Set right in rural **Bihar**, Rampravesh Ram’s true-to-life journey proves to every village student that poverty and a broken hut are never barriers when a caring teacher’s spark meets relentless self-study (*svadhyaya*).",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "रामप्रवेश राम की सफलता के 5 प्रेरणादायक सोपान",
      "title_en": "5 Milestones of Rampravesh Ram’s Rise",
      "events": [
        {
          "year": "बचपन",
          "title_hi": "भीखनटोला ग्राम व टूटी झोपड़ी",
          "title_en": "Bhikhantola Hut & Poverty",
          "detail_hi": "बिहार के दुर्गम क्षेत्र में कष्टमय परिवार; खेलते हुए शिक्षक ने प्रतिभा पहचानी।",
          "detail_en": "Born into hardship; a perceptive teacher spotted his spark 1 kos away from school.",
          "highlight": true
        },
        {
          "year": "विद्यालय",
          "title_hi": "प्रथम स्थान व छात्रवृत्ति",
          "title_en": "Topper & Scholarship",
          "detail_hi": "शिक्षक के शिक्षण व स्वयं के स्वाध्याय से विद्यालय से महाविद्यालय तक प्रथम श्रेणी।",
          "detail_en": "Excelled via teacher mentorship and scholarship support."
        },
        {
          "year": "महाविद्यालय",
          "title_hi": "ट्यूशन पढ़ाकर स्नातक में प्रथम स्थान",
          "title_en": "Tutoring Juniors & 1st in Graduation",
          "detail_hi": "नगर के महाविद्यालय में छोटे छात्रों को पढ़ाकर पढ़ाई की और स्नातक में प्रथम आए।",
          "detail_en": "Tutored younger students to afford fees; ranked 1st in graduation.",
          "highlight": true
        },
        {
          "year": "UPSC शिखर",
          "title_hi": "केन्द्रीय लोक सेवा परीक्षा में उन्नत स्थान",
          "title_en": "Central Public Service Merit",
          "detail_hi": "व्यापक स्वाध्याय व कठिन परिश्रम से साक्षात्कार समिति को मुग्ध कर उच्च पद पाया।",
          "detail_en": "Won over the interview board with vast self-acquired knowledge and character."
        }
      ]
    },
    "concept_md_hi": "### कथा के मुख्य संस्कृत उद्धरण व बिहार-कनेक्शन\n- **गाँव का नाम:** *\"अस्ति बिहारराज्यस्य दुर्गमप्रान्तप्राये प्रदेषे भीखनटोला नाम ग्रामः।\"* — बिहार राज्य के अत्यंत पिछड़े (दुर्गम) क्षेत्र में **भीखनटोला** नामक गाँव था।\n- **परिवार की स्थिति:** *\"तत्र कुटीरे एकस्मिन् कश्चित् अत्यन्तं निर्धनः...\"* — टूटी झोपड़ी केवल सूर्य की धूप से रक्षा करती थी (*आतपमात्ररक्षिणी*), वर्षा से नहीं (*न वृष्टेः*)!\n- **टर्निंग पॉइंट:** गाँव से **एक कोस (क्रोशमात्रदूरस्थम्)** की दूरी पर प्रशासन द्वारा एक प्राथमिक विद्यालय स्थापित किया गया, जहाँ एक **नवीनदृष्टिसम्पन्नः सामाजिकसामरस्यरसिकः शिक्षकः** (नए विचारों व समरसता वाले शिक्षक) आए।\n- **पहचान:** शिक्षक ने खेल में मग्न दलित बालक की अद्भुत प्रतिभा को देखकर उसे विद्यालय लाकर पढ़ाना शुरू किया।",
    "concept_md_en": "### Turning Point at Bhikhantola\n- In a remote Bihar village, a primary school was opened **1 kos** (*kroshamatradurastham*) away, led by a **visionary teacher committed to social harmony**.\n- Spotting brilliance in young Dalit boy Rampravesh Ram, he personally mentored him into making education his highest life goal.",
    "exam_tip_hi": "प्रसिद्ध ऑब्जेक्टिव बिंदु: (1) गाँव का नाम? → **भीखनटोला** (बिहार राज्य)। (2) बालक का नाम? → **रामप्रवेश राम**। (3) विद्यालय कितनी दूर? → **एक कोस (क्रोशमात्रदूरस्थम्)**!",
    "exam_tip_en": "Key MCQ anchors: State = **Bihar**, Village = **Bhikhantola**, Hero = **Rampravesh Ram**, Distance = **1 Kos**.",
    "glossary_terms": [
      {
        "term_hi": "जीर्णशीर्णम् (जी-र्ण-शी-र्णम्)",
        "term_en": "Jirnashirnam",
        "pronunciation_hi": "जीर्णशीर्णम्",
        "definition_hi": "अत्यंत पुराना व टूटा-फूटा (कुटी/झोपड़ी)।",
        "definition_en": "Dilapidated / worn out."
      },
      {
        "term_hi": "आतपमात्ररक्षिणी",
        "term_en": "Atapamatrarakshini",
        "pronunciation_hi": "आतपमात्ररक्षिणी",
        "definition_hi": "केवल धूप से बचाने वाली (वर्षा से नहीं)।",
        "definition_en": "Shielding only from sunlight, not rain."
      }
    ],
    "quick_check": {
      "q_hi": "भीखनटोला देखने कौन आए थे और रामप्रवेश राम उस समय क्या कर रहे थे?",
      "q_en": "Who visited Bhikhantola, and what was Rampravesh Ram doing at that moment?",
      "answer_hi": "एक **नवीन दृष्टि-सम्पन्न शिक्षक** आए थे; बालक रामप्रवेश राम **खेल में मग्न (क्रीडारतः)** था।",
      "answer_en": "A **visionary school teacher** visited while the boy was absorbed in play."
    }
  },
  {
    "id": "san8-sec2",
    "order": 2,
    "heading_hi": "2. छात्रवृत्ति, ट्यूशन से स्वाध्याय, स्नातक में प्रथम स्थान व UPSC विजय",
    "heading_en": "2. Scholarship, Tutoring, Graduation 1st Rank & UPSC Triumph",
    "analogy_hi": "सोचिए जब पिता पैसे भेजने में असमर्थ हो गए तो रामप्रवेश ने पढ़ाई नहीं छोड़ी! उन्होंने खुद से छोटे छात्रों को ट्यूशन पढ़ाकर अपना खर्च चलाया, विश्वविद्यालय की लाइब्रेरी में घंटों स्वाध्याय किया — और जब वे **केन्द्रीय लोक सेवा आयोग (UPSC)** के साक्षात्कार में पहुँचे, तो उनकी विद्वत्ता देखकर समिति भी दंग रह गई!",
    "analogy_en": "Even when family poverty blocked money for college fees, Rampravesh funded himself by tutoring younger students and studying relentlessly in the library — topping Graduation and impressing the UPSC interview board!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "रामप्रवेश राम ने बिना धन के उच्च शिक्षा कैसे पूरी की?",
      "title_en": "How Rampravesh Overcame Poverty Step by Step",
      "direction": "LR",
      "steps": [
        {
          "id": "kr-1",
          "label_hi": "1. छात्रवृत्ति (Scholarship)",
          "label_en": "1. Merit Scholarship",
          "detail_hi": "विद्यालय व उच्च विद्यालय में प्रथम श्रेणी से प्राप्त छात्रवृत्ति",
          "detail_en": "Earned scholarships through top school grades",
          "accent": "indigo"
        },
        {
          "id": "kr-2",
          "label_hi": "2. कनिष्ठ छात्र शिक्षण (Tuition)",
          "label_en": "2. Tutoring Juniors",
          "detail_hi": "छोटे छात्रों को पढ़ाकर महाविद्यालय में पढ़ाई का खर्च निकाला",
          "detail_en": "Funded college fees by tutoring younger learners",
          "accent": "amber"
        },
        {
          "id": "kr-3",
          "label_hi": "3. पुस्तकालय स्वाध्याय",
          "label_en": "3. Library Self-Study",
          "detail_hi": "अवकाश काल में गुरु के पुस्तकालय में विभिन्न विषयों का गहन अध्ययन",
          "detail_en": "Deep self-study across subjects during breaks",
          "accent": "emerald"
        },
        {
          "id": "kr-4",
          "label_hi": "4. स्नातक #1 व लोक सेवा आयोग",
          "label_en": "4. Grad Rank 1 & UPSC",
          "detail_hi": "स्नातक में प्रथम स्थान + केन्द्रीय लोक सेवा में सर्वोच्च प्रतिष्ठा",
          "detail_en": "Topped Graduation & earned high Central Service rank",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "kr-1",
          "to": "kr-2",
          "label_hi": "आत्मनिर्भर",
          "label_en": "Self-reliant"
        },
        {
          "from": "kr-2",
          "to": "kr-3",
          "label_hi": "गहन अध्ययन",
          "label_en": "Deep reading"
        },
        {
          "from": "kr-3",
          "to": "kr-4",
          "label_hi": "शिखर विजय",
          "label_en": "Triumph"
        }
      ]
    },
    "concept_md_hi": "### महाविद्यालय से केन्द्रीय लोक सेवा तक\n- **अध्यापन से आय:** पिता द्वारा धन के अभाव में उन्होंने **कनिष्ठ छात्रों को शिक्षण कार्य (छोटे बच्चों को पढ़ाना)** करके नगर के महाविद्यालय में प्रवेश लिया।\n- **स्नातक परीक्षा:** महाविद्यालय के पुस्तकालय में आत्मसात् ज्ञान से उन्होंने **स्नातक (Graduation) परीक्षा में प्रथम स्थान** प्राप्त किया और विद्यालय व राज्य की प्रतिष्ठा बढ़ाई।\n- **अमर सूक्ति:** *\"सत्यमेवोक्तम् — उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः।\"*\n  - **अर्थ:** ठीक ही कहा गया है कि **परिश्रमी (उद्योगी) पुरुष-सिंह (वीर मनुष्य) के पास ही लक्ष्मी (सफलता/समृद्धि) स्वयं चलकर आती है!**\n- **अंतिम उपलब्धि:** आज रामप्रवेश राम प्रशासन-क्षमता व संकटकाल में निर्णय-सामर्थ्य के कारण सर्वत्र प्रशंसित हैं।",
    "concept_md_en": "### Golden Quote of Karmavirakatha\n- *\"Udyoginam purushasimham upaiti Lakshmih\"* — Success and fortune come naturally to the courageous, hardworking individual!\n- At the Central Public Service interview, members were deeply impressed by Rampravesh’s vast knowledge and resolute hardship-forged character.",
    "exam_tip_hi": "पक्का बिहार बोर्ड सूत्र: **\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\"** यह पंक्ति किस पाठ से है? → **कर्मवीरकथा**! और स्नातक परीक्षा में कौन-सा स्थान मिला? → **प्रथम स्थान**!",
    "exam_tip_en": "Key lock: *\"Udyoginam purushasimham upaiti Lakshmih\"* -> **Karmavirakatha**; Graduation rank -> **1st position**.",
    "glossary_terms": [
      {
        "term_hi": "उद्योगिनम् (उ-द्यो-गि-नम्)",
        "term_en": "Udyoginam",
        "pronunciation_hi": "उद्योगिनम्",
        "definition_hi": "परिश्रमी / कर्मठ व्यक्ति को।",
        "definition_en": "To the diligent / hardworking person."
      },
      {
        "term_hi": "स्वाध्यायनिरतः",
        "term_en": "Svadhyayaniratah",
        "pronunciation_hi": "स्वाध्यायनिरतः",
        "definition_hi": "निरंतर स्व-अध्ययन (सेल्फ-स्टडी) में लीन।",
        "definition_en": "Devoted to regular self-study."
      }
    ],
    "quick_check": {
      "q_hi": "रामप्रवेश राम ने स्नातक (Graduation) और केन्द्रीय लोक सेवा परीक्षा में कैसा प्रदर्शन किया?",
      "q_en": "How did Rampravesh Ram perform in Graduation and the Central Public Service exam?",
      "answer_hi": "स्नातक परीक्षा में **प्रथम स्थान** तथा केन्द्रीय लोक सेवा परीक्षा में अपने स्वाध्याय से **उन्नत (उच्च) स्थान** प्राप्त किया।",
      "answer_en": "He stood **1st in Graduation** and earned a **high rank** in the Central Public Service exam."
    }
  },
  {
    "id": "san8-sec3",
    "order": 3,
    "heading_hi": "3. कर्मवीरकथा के प्रमुख संधि-विच्छेद, समास एवं प्रत्यय अभ्यास",
    "heading_en": "3. Sandhi, Samasa & Word Breakdown in Karmavirakatha",
    "analogy_hi": "पाठ के बड़े-बड़े संयुक्त शब्दों (जैसे *कर्मवीरः, सत्यासत्य, छात्रवृत्त्या, अर्थार्जनम्*) से डरें नहीं — उन्हें दो टुकड़ों में तोड़ते ही अर्थ और संधि दोनों मक्खन की तरह साफ हो जाते हैं!",
    "analogy_en": "Splitting large compounds like *Artharjanam* and *Karmavirah* reveals instant clarity for both translation and grammar MCQs.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कर्मवीरकथा के परीक्षा-उपयोगी संधि, समास एवं शब्द-रचना",
      "title_en": "Key Sandhi, Samasa & Vocabulary from Chapter 8",
      "headers_hi": [
        "संयुक्त पद",
        "विच्छेद / विग्रह",
        "व्याकरण भेद"
      ],
      "headers_en": [
        "Word",
        "Breakdown",
        "Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "कर्मवीरः",
            "कर्मणि वीरः (कर्म में वीर)",
            "सप्तमी तत्पुरुष समास"
          ],
          "cells_en": [
            "Karmavirah",
            "Karmani virah",
            "Saptami Tatpurusha"
          ]
        },
        {
          "cells_hi": [
            "अर्थार्जनम्",
            "अर्थ + अर्जनम् (धन कमाना)",
            "दीर्घ स्वर संधि (अ + अ = आ)"
          ],
          "cells_en": [
            "Artharjanam",
            "Artha + arjanam",
            "Dirgha Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "सत्यमेवोक्तम्",
            "सत्यम् + एव + उक्तम्",
            "गुण स्वर संधि (अ + उ = ओ)"
          ],
          "cells_en": [
            "Satyamevoktam",
            "Satyam + eva + uktam",
            "Guna Svara Sandhi"
          ]
        },
        {
          "cells_hi": [
            "परामृश्य / आदाय",
            "परा+मृश्+ल्यप् / आ+दा+ल्यप्",
            "ल्यप् प्रत्यय (परखकर / लेकर)"
          ],
          "cells_en": [
            "Paramrishya / Adaya",
            "Lyap suffix",
            "Absolutive Participle"
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण व्याकरण तथ्य\n- **\"उपैति\"** = उप + एति (पास आती है — लट् लकार प्रथम पुरुष एकवचन)।\n- **\"स्वाध्याय\"** = स्व + अध्याय (दीर्घ स्वर संधि — स्वयं का अध्ययन / Self-study)।\n- **अर्थाभावे** = अर्थ + अभावे (धन के अभाव में — सप्तमी एकवचन)।",
    "concept_md_en": "### Verb & Sandhi Notes\n- *Upaiti* = *Upa + eti* (approaches/comes). *Arthabhave* = *Artha + abhave* (in scarcity of money).",
    "exam_tip_hi": "**कर्मवीरः** का सही समास विग्रह **\"कर्मणि वीरः\"** (कर्म में वीर — सप्तमी तत्पुरुष) याद रखें!",
    "exam_tip_en": "Samasa key: **Karmavirah** = *Karmani virah* (Hero in action — Saptami Tatpurusha).",
    "glossary_terms": [
      {
        "term_hi": "परिवृतः (प-रि-वृ-तः)",
        "term_en": "Parivritah",
        "pronunciation_hi": "परिवृतः",
        "definition_hi": "घिरा हुआ (निर्धनता से घिरा परिवार)।",
        "definition_en": "Surrounded / beset by."
      },
      {
        "term_hi": "सङ्कटकाळे (स-ङ्क-ट-का-ले)",
        "term_en": "Sankatakale",
        "pronunciation_hi": "सङ्कटकाळे",
        "definition_hi": "संकट या कठिन समय में।",
        "definition_en": "During times of crisis."
      }
    ],
    "quick_check": {
      "q_hi": "धन के अभाव में रामप्रवेश राम ने महाविद्यालय की पढ़ाई का खर्च कैसे चलाया?",
      "q_en": "How did Rampravesh afford college when his father lacked money?",
      "answer_hi": "प्राप्त **छात्रवृत्ति (scholarship)** तथा **कनिष्ठ छात्रों (छोटे बच्चों) को पढ़ाकर**।",
      "answer_en": "With **merit scholarships** and by **tutoring younger students**."
    }
  },
  {
    "id": "san8-sec4",
    "order": 4,
    "heading_hi": "4. बिहार बोर्ड के 2-अंकीय व 5-अंकीय प्रेरणा-लेखन उत्तर",
    "heading_en": "4. BSEB 2-Mark & 5-Mark Inspirational Essay Answers",
    "analogy_hi": "\"रामप्रवेश राम का चरित्र-चित्रण करें\" या \"कर्मवीरकथा से हमें क्या प्रेरणा मिलती है?\" — जब आप इन उत्तरों में *\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\"* उद्धृत करते हैं, तो परीक्षक तुरंत पूरे अंक देता है!",
    "analogy_en": "Quoting *\"Udyoginam purushasimham upaiti Lakshmih\"* lifts your subjective answers from ordinary to full 5/5 distinction.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कर्मवीरकथा के 2-अंकीय प्रश्नोत्तर मानचित्र",
      "title_en": "2-Mark Q&A Checklist for Chapter 8",
      "headers_hi": [
        "प्रश्न",
        "अनिवार्य मुख्य बिंदु"
      ],
      "headers_en": [
        "Question",
        "Mandatory Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "रामप्रवेश राम कौन थे और कहाँ के निवासी थे?",
            "1. भीखनटोला (बिहार) के दलित परिवार के बालक। 2. कठिन परिश्रम से केन्द्रीय लोक सेवा के अधिकारी बने।"
          ],
          "cells_en": [
            "Who was Rampravesh Ram?",
            "1. Dalit boy from Bhikhantola, Bihar. 2. Rose to Central Public Service via diligence."
          ]
        },
        {
          "cells_hi": [
            "कर्मवीरकथा पाठ से क्या शिक्षा मिलती है?",
            "1. निर्धनता परिश्रम के आगे बाधा नहीं। 2. स्वाध्याय और गुरु-मार्गदर्शन से सर्वोच्च पद मिल सकता है।"
          ],
          "cells_en": [
            "Moral of Karmavirakatha?",
            "1. Poverty cannot stop perseverance. 2. Self-study + mentorship bring success."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n- **प्रश्न: कर्मवीर रामप्रवेश राम की चारित्रिक विशेषताएँ क्या थीं?**\n  - **उत्तर:** रामप्रवेश राम अत्यंत **परिश्रमी (उद्योगी), स्वाध्यायशील, स्वावलम्बी और संकल्पनिष्ठ** छात्र थे। उन्होंने निर्धनता व जीर्ण-शीर्ण झोपड़ी की कठिनाइयों को अवसर में बदला, छात्रवृत्ति और ट्यूशन से स्वयं अपनी पढ़ाई का खर्च उठाया तथा स्नातक में प्रथम स्थान एवं केन्द्रीय लोक सेवा में उच्च पद प्राप्त किया।",
    "concept_md_en": "### Character Summary Key Words\n- Hardworking (*Udyogi*), Self-studious (*Svadhyayanirata*), Self-reliant (scholarships & tutoring), Calm decision-maker in crisis.",
    "exam_tip_hi": "ध्यान रहे: **रामप्रवेश राम का ग्राम भीखनटोला बिहार में है** (मिथिला नहीं, गुजरात नहीं)! यह बार-बार पूछा जाता है।",
    "exam_tip_en": "Lock: Bhikhantola is in **Bihar**; the hero is **Rampravesh Ram**!",
    "glossary_terms": [
      {
        "term_hi": "प्रशासनक्षमता",
        "term_en": "Prashasanakshamata",
        "pronunciation_hi": "प्रशासनक्षमता",
        "definition_hi": "प्रशासन (अधिकारी के रूप में शासन) संभालने की योग्यता।",
        "definition_en": "Administrative competence."
      },
      {
        "term_hi": "लक्ष्मीः (ल-क्ष्मीः)",
        "term_en": "Lakshmih",
        "pronunciation_hi": "लक्ष्मीः",
        "definition_hi": "सम्पत्ति, वैभव एवं सफलता की देवी।",
        "definition_en": "Wealth, fortune, success."
      }
    ],
    "quick_check": {
      "q_hi": "\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\" इस सूक्ति का सरल हिंदी अर्थ क्या है?",
      "q_en": "What is the meaning of \"Udyoginam purushasimham upaiti Lakshmih\"?",
      "answer_hi": "**परिश्रमी (कर्मठ) पुरुष-सिंह (वीर मनुष्य) के पास ही लक्ष्मी (सफलता/धन) स्वयं चलकर आती है।**",
      "answer_en": "**Fortune and success come naturally to the courageous, hardworking person.**"
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पात्र व स्थान",
      "fact_hi": "ग्राम: भीखनटोला (बिहार राज्य का दुर्गम क्षेत्र) | नायक: रामप्रवेश राम।",
      "fact_en": "Village: Bhikhantola (Bihar) | Hero: Rampravesh Ram."
    },
    {
      "tag": "विद्यालय व गुरु",
      "fact_hi": "1 कोस (क्रोशमात्रदूरस्थम्) दूर प्राथमिक विद्यालय; नवीन दृष्टि-सम्पन्न शिक्षक ने प्रतिभा पहचानी।",
      "fact_en": "School 1 kos away; perceptive teacher mentored him."
    },
    {
      "tag": "उच्च शिक्षा",
      "fact_hi": "छात्रवृत्ति व छोटे छात्रों को ट्यूशन पढ़ाकर पढ़ाई की → स्नातक (Graduation) में प्रथम स्थान।",
      "fact_en": "Scholarships + tutoring juniors -> 1st in Graduation."
    },
    {
      "tag": "सर्वोच्च विजय",
      "fact_hi": "स्वाध्याय से केन्द्रीय लोक सेवा परीक्षा (UPSC) में उन्नत स्थान पाया।",
      "fact_en": "Earned top rank in Central Public Service exam."
    },
    {
      "tag": "अमर सूक्ति",
      "fact_hi": "\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\" — परिश्रमी को ही सफलता मिलती है।",
      "fact_en": "Fortune seeks out the diligent."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"भीखनटोला\" को उत्तर प्रदेश या टंकारा (गुजरात) से भ्रमित कर देना।",
      "mistake_en": "Confusing Bhikhantola with Tankara (Swami Dayananda’s birthplace).",
      "fix_hi": "**भीखनटोला** = बिहार (रामप्रवेश राम, पाठ 8); **टंकारा** = गुजरात (स्वामी दयानन्द, पाठ 9)!",
      "fix_en": "Bhikhantola (Bihar) -> Rampravesh Ram; Tankara (Gujarat) -> Swami Dayananda."
    },
    {
      "mistake_hi": "स्नातक में उनका स्थान द्वितीय या सामान्य उत्तीर्ण लिख देना।",
      "mistake_en": "Understating his graduation rank.",
      "fix_hi": "महाविद्यालय की स्नातक परीक्षा में उन्होंने **प्रथम स्थान (प्रथमं स्थानम्)** प्राप्त किया था!",
      "fix_en": "He secured **First Place (1st rank)** in Graduation."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भीखनटोला, शिक्षक का योगदान व रामप्रवेश का संघर्ष",
      "topic_en": "Bhikhantola, Mentor Teacher & Struggles",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "स्नातक में प्रथम स्थान एवं केन्द्रीय लोक सेवा परीक्षा सफलता",
      "topic_en": "Graduation Rank & Central Service Success",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":4,"analogy_count":4,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-san-ch8',
  2,
  'छात्र रामप्रवेश राम के जीवन संघर्ष से प्रेरणा लेकर स्वाध्याय, छात्रवृत्ति व परिश्रम के महत्व पर 2-अंकीय व 5-अंकीय उत्तर लिख सकेंगे।',
  'Students will trace Rampravesh Ram’s rise from poverty to administrative distinction and explain the motto on diligence.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "भीखनटोला जीवन-चित्रण, शिक्षक की भूमिका और संघर्ष की कहानी",
    "phase_en": "Bhikhantola Reality, Teacher Impact & Early Struggles",
    "teacher_action_hi": "ग्रामीण बिहार के बच्चों से जोड़ते हुए पाठ पढ़ाएँ कि एक टूटी झोपड़ी से भी बड़ा अधिकारी निकल सकता है। शिक्षक की नवीन दृष्टि व एक कोस दूर विद्यालय के तथ्य बोर्ड पर लिखें।",
    "teacher_action_en": "Connect the Bhikhantola setting to Bihar’s rural students, highlighting how a perceptive teacher transformed a child’s future.",
    "student_check_hi": "पूछें: \"रामप्रवेश की झोपड़ी किससे बचाती थी और किससे नहीं?\" (धूप से हाँ, बारिश से नहीं)।",
    "student_check_en": "Ask: What did the hut shield from and fail to shield from?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\" सूत्र व 5-अंकीय चरित्र-चित्रण",
    "phase_en": "Diligence Motto, Grad/UPSC Triumph & 5-Mark Character Sketch",
    "teacher_action_hi": "ट्यूशन पढ़ाने, पुस्तकालय स्वाध्याय और साक्षात्कार समिति के प्रभाव पर चर्चा करें। सभी छात्र सूक्ति को 3 बार दोहराएँ और चरित्र-चित्रण के 4 बिंदु कॉपी में लिखें।",
    "teacher_action_en": "Discuss tutoring, library study, UPSC interview impression, and write 4 character-sketch points together.",
    "student_check_hi": "कमज़ोर छात्रों से बोलवाएँ: \"कर्मवीरः कः आसीत्? रामप्रवेश रामः।\"",
    "student_check_en": "Have shy learners state who the Karmavira was and his home village."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कर्मवीरकथा सार",
    "heading_en": "Blackboard Karmavirakatha Summary",
    "points_hi": [
      "ग्राम: भीखनटोला (बिहार राज्य) | नायक: कर्मवीर रामप्रवेश राम",
      "विद्यालय: 1 कोस दूर प्राथमिक विद्यालय | गुरु: नवीन दृष्टि वाले शिक्षक",
      "खर्च कैसे चला: छात्रवृत्ति + छोटे बच्चों को ट्यूशन + पुस्तकालय स्वाध्याय",
      "उपलब्धि: स्नातक में प्रथम स्थान + केन्द्रीय लोक सेवा (UPSC) में उन्नत स्थान | सूक्ति: उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः"
    ],
    "points_en": [
      "Village: Bhikhantola (Bihar) | Hero: Rampravesh Ram",
      "School 1 kos away | Mentor: Visionary teacher",
      "Financed by: Scholarship + tutoring juniors | 1st in Grad & UPSC merit"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "संकल्प-संवाद: \"मेरा भी लक्ष्य — कर्मवीर बनना\" (5-मिनट वर्ग चर्चा)",
    "title_en": "My Goal & Study Habit Sharing Circle",
    "materials_hi": "केवल ब्लैकबोर्ड पर लिखी सूक्ति: उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः",
    "materials_en": "Sanskrit motto on board",
    "steps_hi": "हर छात्र अपनी एक अच्छी स्वाध्याय-आदत (जैसे सुबह 1 घंटा पढ़ना) बताए तथा इस पाठ के किसी एक प्रश्न का उत्तर मित्र से पूछे।",
    "steps_en": "Students share one self-study habit they will adopt and quiz their bench partner on one Bhikhantola fact."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\" सूक्ति और पाठ के 5 मुख्य तथ्य (भीखनटोला, 1 कोस, छात्रवृत्ति, स्नातक, लोक सेवा) लिखें।",
    "task_en": "Copy the Sanskrit motto and 5 milestone facts."
  },
  {
    "level": "BOARD",
    "task_hi": "रामप्रवेश राम ने निर्धनता में भी उच्च शिक्षा कैसे प्राप्त की? 2-अंकीय उत्तर लिखें।",
    "task_en": "Write a 2-mark answer on how Rampravesh funded higher studies despite poverty."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"कर्मवीरकथा\" पाठ के आधार पर रामप्रवेश राम का चरित्र-चित्रण 5 अंकों के स्तर का लिखें।",
    "task_en": "Write a full 5-mark character sketch of Rampravesh Ram."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि रामप्रवेश राम को उसके पिता ने शहर भेजकर खूब पैसे दिए थे।",
    "misconception_en": "Students assume his family funded his college.",
    "correction_hi": "पाठ में स्पष्ट है कि **पिता धन भेजने में असमर्थ थे** — रामप्रवेश ने **छात्रवृत्ति और छोटे छात्रों को ट्यूशन पढ़ाकर** स्वयं पढ़ाई की!",
    "correction_en": "Clarify: His father could not afford college fees; scholarships and tutoring juniors paid his way."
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
    '10000008-0008-4000-8000-000000000001', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'पात्र एवं स्थान', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'कर्मवीरकथा के नायक, उनके गाँव और विद्यालय की दूरी बताएँ।',
    'Name the hero, his village, and the distance to his first school in Karmavirakatha.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कर्मवीर कौन हैं? वे किस राज्य के किस गाँव के थे और विद्यालय कितनी दूर था?",
  "front_en": "Identify the Karmavira, his state, village, and distance to the primary school.",
  "back_hi": "कर्मवीर: रामप्रवेश राम · राज्य: बिहार · गाँव: भीखनटोला · प्राथमिक विद्यालय की दूरी: 1 कोस (क्रोशमात्रदूरस्थम्)।",
  "back_en": "Hero: Rampravesh Ram · State: Bihar · Village: Bhikhantola · School distance: 1 Kos.",
  "pronunciation_hi": "रा-म-प्र-वे-श रा-म · भी-ख-न-टो-ला · क्रो-श-मा-त्र-दू-र-स्थ-म्",
  "mnemonic_hi": "बिहार → भीखनटोला → रामप्रवेश राम → 1 कोस दूर स्कूल!",
  "mnemonic_en": "Bihar -> Bhikhantola -> Rampravesh -> 1 Kos!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000002', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'अमर सूक्ति', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', NULL,
    '"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः" इस सूक्ति का अर्थ व समास बताएँ।',
    'Explain the maxim "Udyoginam purushasimham upaiti Lakshmih" and "Karmavirah".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः\" का अर्थ और \"कर्मवीरः\" का समास बताएँ।",
  "front_en": "Give the meaning of the diligence proverb and Samasa of Karmavirah.",
  "back_hi": "अर्थ: परिश्रमी पुरुष-सिंह के पास ही लक्ष्मी (सफलता) आती है · कर्मवीरः = कर्मणि वीरः (सप्तमी तत्पुरुष समास)।",
  "back_en": "Fortune seeks the hardworking lion-hearted person · Karmavirah = Karmani virah (Saptami Tatpurusha).",
  "pronunciation_hi": "उ-द्यो-गि-नं पु-रु-ष-सिं-ह-मु-पै-ति ल-क्ष्मीः",
  "mnemonic_hi": "उद्योगी = परिश्रमी; कर्म में वीर = कर्मवीर!",
  "mnemonic_en": "Udyogi = diligent; hero in action = Karmavira!"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000003', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'घटनाक्रम मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'रामप्रवेश राम के जीवन की घटनाओं का सही मिलान करें:',
    'Match the milestones of Rampravesh Ram’s life cleanly:',
    NULL, NULL,
    'गाँव, छात्रवृत्ति, स्नातक स्थान और मुख्य सूक्ति जोड़ें।', 'Match village, fee source, graduation rank, and final triumph.',
    'भीखनटोला = बिहार ग्राम, महाविद्यालय खर्च = छात्रवृत्ति व ट्यूशन, स्नातक = प्रथम स्थान, परीक्षा = केन्द्रीय लोक सेवा।', 'All 4 facts reflect Chapter 8 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "जीवन घटनाओं का मिलान करें",
  "instruction_en": "Match milestones of Karmavirakatha",
  "pairs": [
    {
      "id": "s8-m1",
      "left_hi": "भीखनटोला",
      "left_en": "Bhikhantola",
      "right_hi": "बिहार राज्य का दुर्गम गाँव (जन्मस्थान)",
      "right_en": "Remote Bihar village where he was born"
    },
    {
      "id": "s8-m2",
      "left_hi": "महाविद्यालय का खर्च",
      "left_en": "College Funding",
      "right_hi": "छात्रवृत्ति व छोटे छात्रों को ट्यूशन पढ़ाकर",
      "right_en": "Scholarships & tutoring junior pupils"
    },
    {
      "id": "s8-m3",
      "left_hi": "स्नातक परीक्षा (B.A.)",
      "left_en": "Graduation Exam",
      "right_hi": "महाविद्यालय में प्रथम स्थान प्राप्त किया",
      "right_en": "Secured 1st Rank in college"
    },
    {
      "id": "s8-m4",
      "left_hi": "केन्द्रीय लोक सेवा परीक्षा",
      "left_en": "Central Public Service",
      "right_hi": "स्वाध्याय से उन्नत स्थान प्राप्त किया",
      "right_en": "Won top merit via self-study"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000004', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'संस्कृत सूक्ति 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अमर सूक्ति सजाएँ: "परिश्रमी पुरुष-सिंह के पास लक्ष्मी आती है।"',
    'Assemble the golden proverb: "Fortune approaches the hardworking lion-like man."',
    NULL, NULL,
    '"उद्योगिनं" विशेषण के बाद "पुरुषसिंहम्" और "उपैति लक्ष्मीः" रखें।', 'Order: "उद्योगिनं पुरुषसिंहम् उपैति लक्ष्मीः".',
    'मूल सूक्ति: "उद्योगिनं पुरुषसिंहम् उपैति लक्ष्मीः" (संधि रूप: पुरुषसिंहमुपैति)।', 'Exact maxim: "उद्योगिनं पुरुषसिंहम् उपैति लक्ष्मीः".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "परिश्रमी पुरुष-सिंह के पास लक्ष्मी स्वयं आती है।",
  "prompt_en": "Build the iconic Sanskrit motto of Karmavirakatha",
  "grammar_formula": "कर्म (उद्योगिनं पुरुषसिंहम्) + क्रिया (उपैति) + कर्ता (लक्ष्मीः)",
  "tokens": [
    "उद्योगिनं",
    "पुरुषसिंहम्",
    "उपैति",
    "लक्ष्मीः"
  ],
  "distractors": [
    "अलसः",
    "गच्छति"
  ],
  "correct_sentence": "उद्योगिनं पुरुषसिंहम् उपैति लक्ष्मीः",
  "pronunciation_hi": "उ-द्यो-गि-नं पु-रु-ष-सिं-ह-मु-पै-ति ल-क्ष्मीः"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000005', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'संस्कृत वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', NULL,
    'सही संस्कृत वाक्य बनाएँ: "बिहार राज्य के दुर्गम क्षेत्र में भीखनटोला नामक ग्राम है।"',
    'Assemble the opening sentence introducing Bhikhantola in Bihar:',
    NULL, NULL,
    '"बिहारराज्यस्य" (षष्ठी) और "दुर्गमप्रान्ते" (सप्तमी) के बाद गाँव का नाम रखें।', 'Sequence: "बिहारराज्यस्य दुर्गमप्रान्ते भीखनटोला नाम ग्रामः अस्ति".',
    'सही वाक्य: "बिहारराज्यस्य दुर्गमप्रान्ते भीखनटोला नाम ग्रामः अस्ति"।', 'Exact sentence: "बिहारराज्यस्य दुर्गमप्रान्ते भीखनटोला नाम ग्रामः अस्ति".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिहार राज्य के दुर्गम क्षेत्र में भीखनटोला नामक ग्राम है।",
  "prompt_en": "Build the geographical opening of Chapter 8",
  "grammar_formula": "षष्ठी (बिहारराज्यस्य) + सप्तमी (दुर्गमप्रान्ते) + नाम + कर्ता (ग्रामः) + अस्ति",
  "tokens": [
    "बिहारराज्यस्य",
    "दुर्गमप्रान्ते",
    "भीखनटोला",
    "नाम",
    "ग्रामः",
    "अस्ति"
  ],
  "distractors": [
    "मिथिलायाः",
    "नगरम्"
  ],
  "correct_sentence": "बिहारराज्यस्य दुर्गमप्रान्ते भीखनटोला नाम ग्रामः अस्ति",
  "pronunciation_hi": "बि-हा-र-रा-ज्य-स्य दु-र्ग-म-प्रा-न्ते भी-ख-न-टो-ला ना-म ग्रा-मः अ-स्ति"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000006', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'निर्णय व संघर्ष लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'रामप्रवेश राम ने पिता द्वारा धन न भेज पाने की कठिन परिस्थिति में भी स्नातक की पढ़ाई कैसे पूरी की?',
    'How did Rampravesh sustain his college studies when his father could no longer send money?',
    NULL, NULL,
    'छात्रवृत्ति के साथ उनके अपने परिश्रम (कनिष्ठ छात्रों को पढ़ाना) को देखें।', 'Look for merit scholarships plus tutoring younger students.',
    'उन्होंने छात्रवृत्ति और नगर के कनिष्ठ (छोटे) छात्रों को ट्यूशन पढ़ाकर धन कमाया और स्वाध्याय से स्नातक में प्रथम स्थान प्राप्त किया।', 'He combined scholarships with teaching junior pupils while excelling in self-study.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "संकट समाधान जाँच: रामप्रवेश का महाविद्यालय संघर्ष",
  "scene_title_en": "Adversity Test: Rampravesh’s College Struggle",
  "prompt_hi": "कथा के अनुसार धन के अभाव में रामप्रवेश ने क्या सही कदम उठाया?",
  "prompt_en": "Pick the exact path Rampravesh followed in Chapter 8:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पढ़ाई बीच में छोड़कर गाँव लौटकर केवल मजदूरी करने लगे।",
      "label_en": "Dropped out to return home."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "अपने मित्रों से भारी कर्ज लेकर शहर से दूर चले गए।",
      "label_en": "Took heavy loans and left town."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "परीक्षा दिए बिना ही स्नातक की डिग्री प्राप्त कर ली।",
      "label_en": "Received a degree without exams."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "छात्रवृत्ति व छोटे छात्रों को ट्यूशन पढ़ाकर पढ़ाई का खर्च उठाया और स्वाध्याय से प्रथम स्थान पाया।",
      "label_en": "Used scholarships and tutored junior students to pay fees, ranking 1st via self-study."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000007', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'गाँव का नाम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'कर्मवीर रामप्रवेश राम के गाँव का क्या नाम था?',
    'What was the name of Karmavira Rampravesh Ram’s village?',
    $json$[{"key":"A","text_hi":"रामटोला","text_en":"Ramtola"},{"key":"B","text_hi":"भीखनटोला","text_en":"Bhikhantola"},{"key":"C","text_hi":"सीतापुर","text_en":"Sitapur"},{"key":"D","text_hi":"कपिलवस्तु","text_en":"Kapilavastu"}]$json$::jsonb, 'B',
    'बिहार राज्य का दुर्गम ग्राम जहाँ एक कोस दूर विद्यालय खुला था।', 'The remote Bihar village visited by the visionary teacher.',
    'कर्मवीर रामप्रवेश राम का जन्म बिहार के **भीखनटोला** गाँव में हुआ था।', 'His village was Bhikhantola in Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000008', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'विद्यालय दूरी MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'भीखनटोला से प्राथमिक विद्यालय कितनी दूर था?',
    'How far was the primary school from Bhikhantola village?',
    $json$[{"key":"A","text_hi":"एक कोस (क्रोशमात्रदूरस्थम्)","text_en":"One Kos (Kroshamatradurastham)"},{"key":"B","text_hi":"दस कोस","text_en":"Ten Kos"},{"key":"C","text_hi":"सौ मील","text_en":"Hundred Miles"},{"key":"D","text_hi":"पाँच योजन","text_en":"Five Yojanas"}]$json$::jsonb, 'A',
    '"क्रोशमात्रदूरस्थम् प्राथमिकं विद्यालयं..."।', 'Translate "Krosha-matra" = just one kos.',
    'प्रशासन द्वारा भीखनटोला से **एक कोस (क्रोशमात्रदूरस्थम्)** की दूरी पर प्राथमिक विद्यालय स्थापित किया गया था।', 'The primary school was 1 Kos away.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000009', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'स्नातक स्थान MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'स्नातक (Graduation) की परीक्षा में रामप्रवेश राम ने विश्वविद्यालय/महाविद्यालय में कौन-सा स्थान प्राप्त किया?',
    'Which rank did Rampravesh Ram secure in his Graduation (B.A.) examination?',
    $json$[{"key":"A","text_hi":"तृतीय स्थान","text_en":"Third place"},{"key":"B","text_hi":"द्वितीय स्थान","text_en":"Second place"},{"key":"C","text_hi":"प्रथम स्थान","text_en":"First place"},{"key":"D","text_hi":"चतुर्थ स्थान","text_en":"Fourth place"}]$json$::jsonb, 'C',
    'उन्होंने विद्यालय का नाम रोशन करते हुए सर्वोच्च स्थान पाया।', 'He topped his entire college!',
    'रामप्रवेश राम ने स्नातक परीक्षा में **प्रथम स्थान** प्राप्त कर अपने महाविद्यालय की ख्याति बढ़ाई।', 'He secured First Position in Graduation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000010', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'लक्ष्मी सूक्ति MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः" — लक्ष्मी (सफलता) किसके पास आती है?',
    'To whom does Lakshmi (success/fortune) come according to the proverb in Karmavirakatha?',
    $json$[{"key":"A","text_hi":"आलसी व्यक्ति के पास","text_en":"To the lazy person"},{"key":"B","text_hi":"सोते हुए व्यक्ति के पास","text_en":"To the sleeping person"},{"key":"C","text_hi":"डरपोक व्यक्ति के पास","text_en":"To the fearful person"},{"key":"D","text_hi":"उद्योगी (परिश्रमी) पुरुष-सिंह के पास","text_en":"To the diligent, courageous worker"}]$json$::jsonb, 'D',
    'सूक्ति का प्रथम शब्द "उद्योगिनम्" का अर्थ सोचें।', 'Translate "Udyoginam".',
    'लक्ष्मी सदैव **उद्योगी (परिश्रमी)** पुरुष-सिंह के पास चलकर आती है।', 'Fortune seeks out the diligent (Udyoginam).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000011', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'भीखनटोला दर्शक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'भीखनटोला गाँव में बालक रामप्रवेश को खेलते हुए किसने देखा और पढ़ाना शुरू किया?',
    'Who noticed young Rampravesh playing in Bhikhantola and guided his education?',
    $json$[{"key":"A","text_hi":"राजा ने","text_en":"A King"},{"key":"B","text_hi":"नेता ने","text_en":"A Politician"},{"key":"C","text_hi":"व्यापारी ने","text_en":"A Merchant"},{"key":"D","text_hi":"नवीन-दृष्टि-सम्पन्न शिक्षक ने","text_en":"A visionary school teacher"}]$json$::jsonb, 'D',
    'जिन्होंने खेलते हुए बालक की विलक्षण प्रतिभा पहचान कर उसे विद्यालय में प्रवेश दिलाया।', 'The progressive primary school teacher.',
    'भीखनटोला देखने आए एक **नवीन-दृष्टि-सम्पन्न शिक्षक** ने रामप्रवेश को खेलते देखकर उसकी प्रतिभा पहचानी और उसे पढ़ाना आरम्भ किया।', 'A progressive teacher spotted his spark and mentored him.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000012', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'लोक सेवा परीक्षा MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'रामप्रवेश राम ने किस अखिल भारतीय परीक्षा में अपने व्यापक स्वाध्याय से उन्नत स्थान प्राप्त किया?',
    'In which national competition did Rampravesh Ram win a high position through self-study?',
    $json$[{"key":"A","text_hi":"केन्द्रीय लोक सेवा परीक्षा में","text_en":"Central Public Service Examination"},{"key":"B","text_hi":"केवल पंचायत परीक्षा में","text_en":"Village Panchayat test only"},{"key":"C","text_hi":"संगीत प्रतियोगिता में","text_en":"Music contest"},{"key":"D","text_hi":"खेल प्रतियोगिता में","text_en":"Sports tournament"}]$json$::jsonb, 'A',
    'जहाँ साक्षात्कार (Interview) में समिति उनके ज्ञान व कठिन अभ्यास से मुग्ध हुई।', 'The highest administrative exam described in the chapter.',
    'रामप्रवेश राम ने **केन्द्रीय लोक सेवा परीक्षा (Central Public Service Examination)** में उच्च स्थान प्राप्त किया।', 'He secured a high rank in the Central Public Service exam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000013', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'Exam Pool: कर्मवीर व्यक्ति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'कर्मवीरकथा किसकी संघर्षपूर्ण सफलता की कहानी है?',
    'Whose inspiring struggle and success is narrated in "Karmavirakatha"?',
    $json$[{"key":"A","text_hi":"वीरेश्वर की","text_en":"Vireshvara"},{"key":"B","text_hi":"रामप्रवेश राम की","text_en":"Rampravesh Ram"},{"key":"C","text_hi":"स्वामी विरजानन्द की","text_en":"Swami Virajananda"},{"key":"D","text_hi":"दामोदरगुप्त की","text_en":"Damodargupta"}]$json$::jsonb, 'B',
    'भीखनटोला ग्राम के दलित परिवार का प्रतिभाशाली बालक।', 'The diligent boy from Bhikhantola.',
    'कर्मवीरकथा **रामप्रवेश राम** के जीवन संघर्ष और सफलता की कथा है।', 'Karmavirakatha tells the story of Rampravesh Ram.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000014', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'Exam Pool: कर्मवीर समास', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'अर्थाभाव (धन की कमी) के समय रामप्रवेश ने महाविद्यालय में अपनी फीस और अध्ययन का खर्च कैसे निकाला?',
    'During financial hardship, how did Rampravesh finance his college education?',
    $json$[{"key":"A","text_hi":"खेती बेचकर","text_en":"Selling land"},{"key":"B","text_hi":"बैंक ऋण लेकर","text_en":"Bank loan"},{"key":"C","text_hi":"छात्रवृत्ति व कनिष्ठ छात्रों को ट्यूशन पढ़ाकर","text_en":"Merit scholarships & tutoring younger students"},{"key":"D","text_hi":"चोरी से धन लेकर","text_en":"Stealing"}]$json$::jsonb, 'C',
    'अपने ज्ञान को ही आमदनी और पढ़ाई दोनों का माध्यम बनाया!', 'He used scholarships and taught junior students.',
    'छात्रवृत्ति से मिली राशि और नगर के कनिष्ठ (छोटे) छात्रों को पढ़ाकर रामप्रवेश ने महाविद्यालय की पढ़ाई पूरी की।', 'Scholarships and teaching junior pupils funded his college education.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000015', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'रामप्रवेश राम का जन्म कहाँ हुआ था और उन्होंने किस प्रकार उच्च पद प्राप्त किया?',
    'Where was Rampravesh Ram born, and how did he rise to a high administrative position?',
    NULL, NULL,
    'भीखनटोला (बिहार), नवीन-दृष्टि शिक्षक, छात्रवृत्ति/ट्यूशन, स्नातक #1 व केन्द्रीय लोक सेवा लिखें।', 'Include Bhikhantola, teacher, scholarships/tutoring, and UPSC.',
    NULL, NULL,
    'रामप्रवेश राम का जन्म बिहार राज्य के दुर्गम क्षेत्र **भीखनटोला** गाँव के एक निर्धन दलित परिवार में हुआ था। एक **नवीन-दृष्टि वाले शिक्षक** के मार्गदर्शन, विद्यालय से प्राप्त **छात्रवृत्ति**, छोटे बच्चों को **ट्यूशन पढ़ाने**, और पुस्तकालय में गहन **स्वाध्याय** द्वारा उन्होंने स्नातक में प्रथम स्थान तथा **केन्द्रीय लोक सेवा परीक्षा** में उन्नत स्थान प्राप्त किया।', 'Rampravesh Ram was born into a poor Dalit family in remote **Bhikhantola (Bihar)**. Guided by a visionary teacher and sustained through **scholarships, tutoring junior students, and tireless library self-study**, he topped Graduation and earned a high position in the **Central Public Service examination**.',
    $json$[{"cue_hi":"भीखनटोला (बिहार) · टूटी झोपड़ी · शिक्षक","cue_en":"Bhikhantola & mentor teacher"},{"cue_hi":"छात्रवृत्ति + ट्यूशन + स्वाध्याय → लोक सेवा","cue_en":"Scholarships + tutoring -> UPSC"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भीखनटोला (बिहार) व पारिवारिक निर्धनता का उल्लेख","criterion_en":"Mentions Bhikhantola & poverty"},{"step_no":2,"marks":1,"criterion_hi":"शिक्षक, छात्रवृत्ति, ट्यूशन व केन्द्रीय लोक सेवा सफलता लिखने पर","criterion_en":"Covers mentorship, self-funding & UPSC triumph"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000008-0008-4000-8000-000000000016', 'bseb-10-sil-san', 'bseb-10-san-ch8', 'दीर्घ / चरित्र-चित्रण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"कर्मवीरकथा" पाठ से विद्यार्थियों को क्या प्रेरणा मिलती है? रामप्रवेश राम का सविस्तार चरित्र-चित्रण करें।',
    'What inspiration does Karmavirakatha offer students? Write a detailed character sketch of Rampravesh Ram.',
    NULL, NULL,
    'भीखनटोला संघर्ष, नवीन शिक्षक, ट्यूशन-स्वाध्याय, स्नातक/लोक सेवा व "उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः" लिखें।', 'Structure across early hardship, education, self-reliance, excellence, and message.',
    NULL, NULL,
    '**"कर्मवीरकथा"** बिहार के ग्रामीण छात्रों के लिए आशा और पुरुषार्थ का जीवन्त उदाहरण है:

1. **विपरीत परिस्थितियों से संघर्ष:** भीखनटोला की झोपड़ी (जो वर्षा नहीं रोक सकती थी) में जन्म लेकर भी उन्होंने गरीबी को कभी बहाना नहीं बनाया।
2. **गुरु-निष्ठा व ज्ञान-पिपासा:** नवीन दृष्टि वाले शिक्षक के प्रोत्साहन से उन्होंने अध्ययन को ही जीवन की परम गति (*विद्याधिगमः*) बना लिया।
3. **स्वावलम्बन (Self-Reliance):** छात्रवृत्ति और छोटे बच्चों को पढ़ाकर महाविद्यालय का खर्च उठाया, तथा पुस्तकालय में सभी विषयों का गहन स्वाध्याय किया।
4. **सर्वोच्च उपलब्धि व संदेश:** स्नातक में प्रथम स्थान एवं केन्द्रीय लोक सेवा परीक्षा में उन्नत स्थान प्राप्त कर उन्होंने सिद्ध कर दिया — *"उद्योगिनं पुरुषसिंहमुपैति लक्ष्मीः"* अर्थात् परिश्रमी व्यक्ति को सफलता अवश्य मिलती है।', '**"Karmavirakatha"** inspires rural youth across Bihar:

1. **Overcoming Deprivation:** Born in a leaking hut in Bhikhantola, Rampravesh never made poverty an excuse.
2. **Respect for Mentorship:** Guided by a visionary teacher, he made learning his supreme mission.
3. **Self-Reliance & Self-Study:** He earned scholarships, tutored younger students for college fees, and mastered wide knowledge in the library.
4. **National Excellence:** Standing 1st in Graduation and impressing the Central Public Service interview board, he proved the timeless proverb: *"Fortune seeks out the diligent, courageous worker."*',
    $json$[{"cue_hi":"भीखनटोला की झोपड़ी से संघर्ष","cue_en":"Humble Bhikhantola roots"},{"cue_hi":"शिक्षक का मार्गदर्शन व विद्याप्रेम","cue_en":"Teacher spark & devotion to study"},{"cue_hi":"छात्रवृत्ति व ट्यूशन से स्वावलम्बन","cue_en":"Self-reliance via tutoring"},{"cue_hi":"स्नातक #1, लोक सेवा व अमर सूक्ति","cue_en":"UPSC merit & closing motto"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भीखनटोला व गरीबी की पृष्ठभूमि","criterion_en":"Bhikhantola roots & poverty"},{"step_no":2,"marks":1.5,"criterion_hi":"शिक्षक का सहयोग, छात्रवृत्ति व ट्यूशन से स्वावलम्बन","criterion_en":"Mentorship & self-funding college"},{"step_no":3,"marks":1.5,"criterion_hi":"स्नातक प्रथम स्थान, स्वाध्याय व लोक सेवा सफलता","criterion_en":"Grad 1st, library study & UPSC"},{"step_no":4,"marks":1,"criterion_hi":"अमर सूक्ति व विद्यार्थियों के लिए स्पष्ट संदेश","criterion_en":"Quote & student inspiration"}]$json$::jsonb,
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
