-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Hindi (MIL, गोधूलि भाग-2 काव्य खण्ड + वर्णिका भाग-2 + हिन्दी व्याकरण व रचना) — Part 2 (Ch 8–14)
-- Subject ID: bseb-10-mil-hi (BSEB Code 101)
-- Covers: काव्य खण्ड भाग 1–4 (गुरु नानक, रसखान, घनानंद, प्रेमघन, पंत, दिनकर, अज्ञेय, कुँवर नारायण,
--         वीरेन डंगवाल, अनामिका, जीवनानंद दास, रेनर मारिया रिल्के), वर्णिका भाग-2 (5 संपूर्ण कहानियाँ),
--         हिन्दी व्याकरण संपूर्ण मास्टरी एवं हिन्दी रचना व 100-अंक BSEB बोर्ड मास्टर (7 Chapters, 7 Lesson Plans, 140 Questions)
-- Deterministic UUID Namespace: 10000017-0008..0014-4000-8000-000000000001..0020
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-mil-hi-ch8', 'bseb-10-mil-hi', 8, 'Kavya Khand Part 1 — Guru Nanak, Raskhan & Ghananand', 'काव्य खण्ड भाग-1 — गुरु नानक, रसखान एवं घनानंद', 'Three timeless jewels of Bhakti and Ritimukta poetry from Godhuli Part-2: Guru Nanak on inner devotion beyond ritualism, Raskhan on selfless Krishna-Radha bhakti in Braj, and Ghananand on the pure, uncalculating pain of love.', 'गोधूलि भाग-2 काव्य खण्ड के प्रथम तीन महान कवि — गुरु नानक (निर्गुण भक्ति: राम नाम बिनु बिरथे जगि जनमा, जो नर दुख में दुख नहिं मानै), रसखान (सगुण कृष्णभक्ति: प्रेम अयनि श्री राधिका, करील के कुंजन ऊपर वारौं) तथा घनानंद (रीतिमुक्त प्रेम की पीर: अति सूधो सनेह को मारग है, मो अँसुवानिहिं लै बरसौ)।', 10, 24, true),
  ('bseb-10-mil-hi-ch9', 'bseb-10-mil-hi', 9, 'Kavya Khand Part 2 — Premghan, Sumitranandan Pant & Ramdhari Singh Dinkar', 'काव्य खण्ड भाग-2 — प्रेमघन, सुमित्रानंदन पंत एवं रामधारी सिंह दिनकर', 'Three monumental patriotic voices from Godhuli Part-2: Premghan satire on colonial aping in Swadeshi, Sumitranandan Pant poignant portrait of rural Mother India in Bharatmata, and Bihar Rashtrakavi Dinkar thunderous anthem of democracy in Jantantra Ka Janma.', 'राष्ट्रीय चेतना के तीन महान कवि — बदरीनारायण चौधरी प्रेमघन (स्वदेशी: विदेशी अनुकरण पर व्यंग्य), सुमित्रानंदन पंत (भारतमाता: ग्रामवासिनी भारतमाता का करुण व अहिंसामयी रूप) तथा बिहार के राष्ट्रकवि रामधारी सिंह दिनकर (जनतंत्र का जन्म: सिंहासन खाली करो कि जनता आती है)।', 10, 24, true),
  ('bseb-10-mil-hi-ch10', 'bseb-10-mil-hi', 10, 'Kavya Khand Part 3 — Agyeya, Kunwar Narayan & Viren Dangwal', 'काव्य खण्ड भाग-3 — अज्ञेय, कुँवर नारायण एवं वीरेन डंगवाल', 'Three sharp modern warnings from Godhuli Part-2: Agyeya haunting elegy on the nuclear devastation of Hiroshima, Kunwar Narayan ecological alarm in Ek Vriksha Ki Hatya, and Viren Dangwal socio-political awakening in Hamari Neend.', 'आधुनिक विश्व की तीन गंभीर चुनौतियाँ — स.ही. वात्स्यायन अज्ञेय (हिरोशिमा: परमाणु विनाश की त्रासदी), कुँवर नारायण (एक वृक्ष की हत्या: पर्यावरण व मानवीयता रक्षा की पुकार) तथा वीरेन डंगवाल (हमारी नींद: सुविधाभोगी आलस्य के बीच जीवन-संघर्ष व प्रतिरोध)।', 10, 24, true),
  ('bseb-10-mil-hi-ch11', 'bseb-10-mil-hi', 11, 'Kavya Khand Part 4 — Anamika, Jibanananda Das & Rainer Maria Rilke', 'काव्य खण्ड भाग-4 — अनामिका, जीवनानंद दास एवं रेनर मारिया रिल्के', 'The final trio of Godhuli Part-2 Kavya Khand: Muzaffarpur-born poetess Anamika on a child first tears of learning (Akshar-Gyan), Bengali poet Jibanananda Das eternal love for Bengal (Lautkar Aaunga Phir), and German master Rilke on the intimate bond between devotee and God (Mere Bina Tum Prabhu).', 'काव्य खण्ड के अंतिम तीन अनमोल मोती — बिहार (मुजफ्फरपुर) की कवयित्री अनामिका (अक्षर-ज्ञान: बालक की वर्णमाला साधना और प्रथमाक्षर के आँसू), बांग्ला कवि जीवनानंद दास (लौटकर आऊँगा फिर: बंगाल की धरती से असीम प्रेम) तथा जर्मन महाकवि रेनर मारिया रिल्के (मेरे बिना तुम प्रभु: भक्त व भगवान का अटूट अद्वैत संबंध)।', 10, 24, true),
  ('bseb-10-mil-hi-ch12', 'bseb-10-mil-hi', 12, 'Varnika Part 2 — Complete Second Textbook (All 5 Regional Masterpieces)', 'वर्णिका भाग-2 (संपूर्ण द्वितीय पाठ्यपुस्तक — पाँचों प्रादेशिक कहानियाँ)', 'Complete mastery of all five regional Indian stories in BSEB Class 10 Varnika Part-2: Dahi Wali Mangamma (Kannada), Dhahte Vishwas (Odia), Maa (Gujarati), Nagar (Tamil), and Dharti Kab Tak Ghumegi (Rajasthani) with characters, translators, themes, textbook exercises, and 2018–2025 PYQs.', 'द्वितीय पाठ्यपुस्तक "वर्णिका भाग-2" की पाँचों कहानियों का संपूर्ण अध्ययन — दही वाली मंगम्मा (श्रीनिवास, कन्नड़), ढहते विश्वास (सातकोड़ी होता, ओड़िया), माँ (ईश्वर पेटलीकर, गुजराती), नगर (सुजाता, तमिल) तथा धरती कब तक घूमेगी (साँवर दइया, राजस्थानी)।', 12, 28, true),
  ('bseb-10-mil-hi-ch13', 'bseb-10-mil-hi', 13, 'Complete Hindi Grammar Mastery — Varn, Sandhi, Samas, Karak, Prefixes, Tenses & Idioms', 'हिन्दी व्याकरण संपूर्ण मास्टरी — वर्ण, संधि, समास, कारक, उपसर्ग-प्रत्यय, काल, वाक्य व मुहावरे', 'Complete zero-to-topper BSEB Class 10 Hindi Vyakaran mastery covering ~50% of the 100-MCQ OMR paper: Phonetics & articulation places, Sandhi, Samas, Karak, Upasarga-Pratyaya, Ling-Vachan, Kaal, Vakya-Bhed, Muhavare, Vilom, and Paryayvachi.', 'BSEB कक्षा 10 हिंदी OMR के लगभग 50% अंकों की कुंजी — वर्ण-उच्चारण स्थान, संधि (स्वर-व्यंजन-विसर्ग), समास के 6 भेद, कारक के 8 चिह्न, उपसर्ग-प्रत्यय, लिंग-वचन, काल, वाक्य-भेद, मुहावरे, विलोम एवं पर्यायवाची का संपूर्ण सूत्र-संग्रह।', 25, 35, true),
  ('bseb-10-mil-hi-ch14', 'bseb-10-mil-hi', 14, 'Hindi Composition & BSEB 100-Mark Board Master — Passages, Essays, Letters, Dialogue & Blueprint', 'हिन्दी रचना एवं BSEB बोर्ड मास्टर — अपठित गद्यांश, निबंध, पत्र व संवाद लेखन एवं 100-अंक ब्लूप्रिंट', 'Complete 50-mark BSEB Class 10 Hindi Subjective mastery: Unseen Passages (20M), High-Scoring Essays (10M), Formal/Informal Letters & Dialogues (5M), Contextual Explanations (5M), and an exact 100-Mark Exam Time-Management Blueprint.', 'बिहार बोर्ड कक्षा 10 हिंदी के 50-अंकीय विषयनिष्ठ खंड में 45+ अंक सुनिश्चित करने का संपूर्ण मास्टर गाइड — अपठित गद्यांश (20 अंक), संकेत-बिंदु निबंध (10 अंक), पत्र व संवाद लेखन (5 अंक), सप्रसंग व्याख्या (5 अंक) एवं 100-अंक PYQ ब्लूप्रिंट।', 35, 35, true)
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
-- CHAPTER 8: BSEB-10-MIL-HI-CH8 — Kavya Khand Part 1 — Guru Nanak, Raskhan & Ghananand
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड भाग-1 (नानक, रसखान, घनानंद)",
  "title_en": "30-Second Mindmap: Kavya Khand Part 1 (Nanak, Raskhan, Ghananand)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin8-root",
    "label_hi": "काव्य खण्ड भाग-1",
    "label_en": "Kavya Khand Part 1",
    "subtitle_hi": "गोधूलि भाग-2 · पाठ 1–3 · भक्ति व रीतिमुक्त काव्य",
    "subtitle_en": "Godhuli Part-2 · Poems 1–3 · Bhakti & Ritimukta Verse"
  },
  "branches": [
    {
      "id": "hin8-b1",
      "label_hi": "1. गुरु नानक (निर्गुण भक्ति)",
      "label_en": "1. Guru Nanak (Nirguna Bhakti)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin8-b1a",
          "label_hi": "जन्म 1469 तलवंडी (ननकाना साहिब); रचनाएँ: जपुजी, आसादीवार, रहिरास, सोहिला",
          "label_en": "Born 1469 Talwandi; Works: Japuji, Asadiwar, Rahiras, Sohila"
        },
        {
          "id": "hin8-b1b",
          "label_hi": "बाह्याडंबर का खंडन; समदर्शी मन में ही ब्रह्म का निवास (ज्यों पानी सँग पानी)",
          "label_en": "Rejects empty rituals; God dwells in the equanimous heart"
        }
      ]
    },
    {
      "id": "hin8-b2",
      "label_hi": "2. रसखान (सगुण कृष्णभक्ति)",
      "label_en": "2. Raskhan (Saguna Krishna Bhakti)",
      "color": "#059669",
      "children": [
        {
          "id": "hin8-b2a",
          "label_hi": "रचनाएँ: प्रेमवाटिका व सुजान रसखान; दीक्षा गुरु: गोस्वामी विट्ठलनाथ",
          "label_en": "Works: Premvatika & Sujan Raskhan; Initiated by Vitthalnath"
        },
        {
          "id": "hin8-b2b",
          "label_hi": "राधा-कृष्ण प्रेम-वाटिका के माली-मालिन; करील के कुंजों पर करोड़ों स्वर्ण महल न्यौछावर",
          "label_en": "Radha-Krishna as gardeners of love; Braj groves above golden palaces"
        }
      ]
    },
    {
      "id": "hin8-b3",
      "label_hi": "3. घनानंद (रीतिमुक्त काव्यधारा)",
      "label_en": "3. Ghananand (Ritimukta Love-Pain)",
      "color": "#D97706",
      "children": [
        {
          "id": "hin8-b3a",
          "label_hi": "प्रेम की पीर के कवि (1689–1739); रचनाएँ: सुजानसागर, विरहलीला, रसाकेलिबल्ली",
          "label_en": "Poet of Love-Pain (1689–1739); Works: Sujansagar, Virahlila"
        },
        {
          "id": "hin8-b3b",
          "label_hi": "प्रेम का मार्ग अति सीधा; पर्जन्य (बादल) से सुजान के आँगन में आँसू बरसाने की विनती",
          "label_en": "Straight path of love; requests cloud to rain his tears in Sujan courtyard"
        }
      ]
    },
    {
      "id": "hin8-b4",
      "label_hi": "4. BSEB उच्च-अंक परीक्षा सूत्र",
      "label_en": "4. BSEB High-Yield Exam Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin8-b4a",
          "label_hi": "रसखान: दोहा-सवैया | घनानंद: सवैया | नानक: गुरु ग्रंथ साहिब (गुरु अर्जुन देव 1604)",
          "label_en": "Metres & Sources: Doha-Savaiya (Raskhan), Savaiya (Ghananand), Guru Granth Sahib"
        },
        {
          "id": "hin8-b4b",
          "label_hi": "प्रमुख पद: बिखु (विष), कलधौत (स्वर्ण), पर्जन्य (बादल), मन-छटाँक (श्लेष-यमक)",
          "label_en": "Key terms: Bikhu (poison), Kaldhaut (gold), Parjanya (cloud), Man-Chhatank"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin8-sec1",
    "order": 1,
    "heading_hi": "1. तीनों कवियों का तुलनात्मक साहित्यिक मानचित्र (भक्ति व रीतिकाल)",
    "heading_en": "1. Comparative Literary Map of Guru Nanak, Raskhan & Ghananand",
    "analogy_hi": "बिहार के गाँव-कस्बों में सुबह प्रभाती भजन से लेकर शाम के कीर्तन तक तीन तरह के सच्चे साधक मिलते हैं — पहले वे संत जो दिखावे की पूजा छोड़ सीधे हृदय में ईश्वर खोजते हैं (**गुरु नानक**), दूसरे वे प्रेमी भक्त जो कृष्ण की लीलाभूमि ब्रज की धूल में ही स्वर्ग देख लेते हैं (**रसखान**), और तीसरे वे विरही कलाकार जो बिना किसी स्वार्थ या चतुराई के अपने आँसुओं को भी प्रेम का गीत बना देते हैं (**घनानंद**)।",
    "analogy_en": "Think of three timeless voices of Indian devotion and love: the fearless saint rejecting hollow ritual (**Guru Nanak**), the ecstatic devotee choosing Braj dust over golden palaces (**Raskhan**), and the Ritimukta poet pouring uncalculating heartbreak into cloud-borne tears (**Ghananand**).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गुरु नानक, रसखान व घनानंद — BSEB 100% गारंटीड परीक्षा तालिका",
      "title_en": "Guru Nanak, Raskhan & Ghananand — Guaranteed BSEB Master Table",
      "headers_hi": [
        "कवि एवं काल",
        "काव्यधारा व भाषा",
        "प्रमुख रचनाएँ",
        "गोधूलि के संकलित पद"
      ],
      "headers_en": [
        "Poet & Period",
        "Stream & Language",
        "Major Works",
        "Prescribed Poems"
      ],
      "rows": [
        {
          "cells_hi": [
            "गुरु नानक (1469–1539, तलवंडी/ननकाना साहिब)",
            "निर्गुण भक्ति धारा (पंजाबी मिश्रित हिंदी)",
            "जपुजी, आसादीवार, रहिरास, सोहिला (गुरु ग्रंथ साहिब)",
            "राम नाम बिनु बिरथे जगि जनमा; जो नर दुख में दुख नहिं मानै"
          ],
          "cells_en": [
            "Guru Nanak (1469–1539, Talwandi / Nankana Sahib)",
            "Nirguna Bhakti (Punjabi-infused Hindi)",
            "Japuji, Asadiwar, Rahiras, Sohila",
            "Ram Naam Binu Birthe Jagi Janma; Jo Nar Dukh Mein Dukh Nahin Manai"
          ]
        },
        {
          "cells_hi": [
            "रसखान (लगभग 1610 ई. में प्रेमवाटिका; पठान वंश, दिल्ली)",
            "सगुण कृष्णभक्ति (सरस ब्रजभाषा, दोहा-सवैया)",
            "प्रेमवाटिका, सुजान रसखान (दीक्षा: गोस्वामी विट्ठलनाथ)",
            "प्रेम अयनि श्री राधिका; करील के कुंजन ऊपर वारौं"
          ],
          "cells_en": [
            "Raskhan (Premvatika c. 1610; Pathan lineage, Delhi)",
            "Saguna Krishna Bhakti (Sweet Brajbhasha)",
            "Premvatika, Sujan Raskhan (Guru: Vitthalnath)",
            "Prem Ayani Shri Radhika; Kareel Ke Kunjan Upar Waron"
          ]
        },
        {
          "cells_hi": [
            "घनानंद (1689–1739; मीर मुंशी, मथुरा में निधन)",
            "रीतिमुक्त काव्यधारा (प्रेम की पीर, शुद्ध ब्रजभाषा)",
            "सुजानसागर, विरहलीला, रसाकेलिबल्ली",
            "अति सूधो सनेह को मारग है; मो अँसुवानिहिं लै बरसौ"
          ],
          "cells_en": [
            "Ghananand (1689–1739; Mir Munshi, killed in Mathura)",
            "Ritimukta Stream (Poet of Love-Pain, Pure Braj)",
            "Sujansagar, Virahlila, Rasakeliballi",
            "Ati Sudho Saneh Ko Marag Hai; Mo Ansuvanihin Lai Barsau"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के लिए अनिवार्य कवि-परिचय तथ्य\n- **गुरु नानक:** पिता **कालूचंद खत्री**, माता **तृप्ता**, पत्नी **सुलक्षणी**। सिख धर्म के प्रथम गुरु। 1539 ई. में **'वाहेगुरु'** कहते हुए प्राण त्यागे। पाँचवें गुरु **अर्जुन देव** ने 1604 ई. में इनकी वाणी को **गुरु ग्रंथ साहिब** में संकलित किया।\n- **रसखान:** मूल नाम सैयद इब्राहिम। दिल्ली के पठान राजवंश से जुड़े थे, पर कृष्णभक्ति में डूबकर ब्रज में बस गए। भारतेंदु हरिश्चंद्र ने कहा था — *\"इन मुसलमान हरिजनन पै कोटिन हिंदू वारिए।\"*\n- **घनानंद:** मुगल बादशाह **मुहम्मद शाह रंगीले** के यहाँ मीर मुंशी थे। **सुजान** नामक नर्तकी से विरह के बाद वृंदावन जाकर **निंबार्क संप्रदाय** में दीक्षित हुए। 1739 में नादिरशाह के सैनिकों ने इनसे तीन बार **'जर-जर'** (सोना) माँगा, इन्होंने तीन मुट्ठी धूल उठाकर **'रज-रज'** कहकर प्राण न्यौछावर कर दिए।",
    "concept_md_en": "### Essential Poet Biographies for BSEB\n- **Guru Nanak:** Founder of Sikhism; parents Kaluchand Khatri and Tripta, wife Sulakshani. Passed away in 1539 uttering *Waheguru*. Guru Arjan Dev compiled his hymns in *Guru Granth Sahib* (1604).\n- **Raskhan:** Born in Delhi Pathan nobility; initiated into Pushtimarg by **Goswami Vitthalnath**. Bharatendu Harishchandra praised him warmly for his pure Krishna devotion.\n- **Ghananand:** Mir Munshi to Mughal emperor Muhammad Shah Rangeela. Turned ascetic in Vrindavan (Nimbarka sect) after separation from Sujan. Slain by Nadir Shah soldiers in 1739 when he answered their demand for gold (*zar*) with Braj dust (*raj*).",
    "exam_tip_hi": "OMR परीक्षा का पक्का सवाल: गुरु नानक का जन्म स्थान **तलवंडी (ननकाना साहिब)**, रसखान के दीक्षा गुरु **विट्ठलनाथ**, और घनानंद किस धारा के कवि हैं? उत्तर — **रीतिमुक्त काव्यधारा (प्रेम की पीर)**!",
    "exam_tip_en": "Guaranteed OMR trio: Guru Nanak birthplace = **Talwandi (Nankana Sahib)**; Raskhan Guru = **Vitthalnath**; Ghananand stream = **Ritimukta (Poet of Love-Pain)**.",
    "glossary_terms": [
      {
        "term_hi": "निर्गुण भक्ति",
        "term_en": "Nirguna Bhakti",
        "pronunciation_hi": "निर्-गुण भक्-ति",
        "definition_hi": "ईश्वर के निराकार, सर्वव्यापी और गुणों से परे स्वरूप की उपासना (गुरु नानक, कबीर)।",
        "definition_en": "Devotion to the formless, omnipresent Supreme beyond physical attributes."
      },
      {
        "term_hi": "रीतिमुक्त काव्यधारा",
        "term_en": "Ritimukta Poetry",
        "pronunciation_hi": "री-ति-मुक्त काव्-य-धा-रा",
        "definition_hi": "शास्त्रीय बंधनों से मुक्त होकर स्वच्छंद, सच्चे और हृदयस्पर्शी प्रेम की अभिव्यक्ति करने वाली धारा (घनानंद)।",
        "definition_en": "Unfettered, spontaneous poetry of deep heartfelt love free from rigid classical rules."
      }
    ],
    "quick_check": {
      "q_hi": "गुरु नानक की रचनाओं का संकलन किसने और किस ग्रंथ में किया?",
      "q_en": "Who compiled Guru Nanak hymns and in which scripture?",
      "answer_hi": "सिखों के पाँचवें गुरु **अर्जुन देव** ने 1604 ई. में **गुरु ग्रंथ साहिब** में संकलित किया।",
      "answer_en": "The fifth Sikh Guru, **Guru Arjan Dev**, compiled them in the **Guru Granth Sahib** (1604)."
    }
  },
  {
    "id": "hin8-sec2",
    "order": 2,
    "heading_hi": "2. गुरु नानक: बाह्याडंबर का खंडन और समदर्शी जीवन-दर्शन",
    "heading_en": "2. Guru Nanak: Critique of Ritualism & Equanimity of the Soul",
    "analogy_hi": "मान लीजिए कोई छात्र परीक्षा के दिन बहुत महँगा नया पेन और चमकदार बैग लेकर आए, पर उसने साल भर एक पन्ना भी न पढ़ा हो — क्या चमकदार बैग से उसे अच्छे अंक मिलेंगे? बिल्कुल नहीं! **गुरु नानक** ठीक यही कहते हैं कि जटा बढ़ाना, भस्म लगाना या तीर्थ घूमना बेकार है यदि हृदय में **राम-नाम (सच्चा स्मरण)** और सुख-दुख में समभाव न हो।",
    "analogy_en": "Just as carrying an expensive pen cannot replace genuine study in a board exam, Guru Nanak teaches that external displays like matted hair, ash, or rituals are hollow without sincere remembrance of God and inner equanimity.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "गुरु नानक के दोनों पदों का आध्यात्मिक पथ",
      "title_en": "Spiritual Pathway in Guru Nanak Two Hymns",
      "direction": "LR",
      "steps": [
        {
          "id": "gn1",
          "label_hi": "बाह्याडंबर का त्याग",
          "label_en": "Reject Ritualism",
          "detail_hi": "दंड-कमंडल, भस्म, जटा व दिखावे से मुक्ति नहीं",
          "detail_en": "Staff, ashes, matted locks do not liberate",
          "accent": "amber"
        },
        {
          "id": "gn2",
          "label_hi": "राम-नाम व गुरु-शब्द",
          "label_en": "Ram-Naam & Guru Word",
          "detail_hi": "राम नाम बिना खाना-बोलना विष (बिखु) समान",
          "detail_en": "Without Ram-Naam life tastes like poison",
          "accent": "indigo"
        },
        {
          "id": "gn3",
          "label_hi": "समदर्शी चित्त",
          "label_en": "Equanimous Mind",
          "detail_hi": "सोने को मिट्टी समझना, निंदा-स्तुति से परे",
          "detail_en": "Viewing gold as clay, beyond praise or blame",
          "accent": "emerald"
        },
        {
          "id": "gn4",
          "label_hi": "ब्रह्म में विलय",
          "label_en": "Union with Brahman",
          "detail_hi": "ज्यों पानी सँग पानी — जीव का परमात्मा में मिलन",
          "detail_en": "Like water merging into water",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "gn1",
          "to": "gn2",
          "label_hi": "सच्चा मार्ग",
          "label_en": "True Path"
        },
        {
          "from": "gn2",
          "to": "gn3",
          "label_hi": "अंतःशुद्धि",
          "label_en": "Inner Purity"
        },
        {
          "from": "gn3",
          "to": "gn4",
          "label_hi": "गुरु-कृपा",
          "label_en": "Guru Grace"
        }
      ]
    },
    "concept_md_hi": "### प्रथम पद का केंद्रीय भाव: राम नाम बिनु बिरथे जगि जनमा\n- **जीवन की व्यर्थता:** कवि कहते हैं कि ईश्वर के सच्चे नाम के बिना इस संसार में जन्म लेना व्यर्थ (**बिरथे**) है। नाम-स्मरण बिना मनुष्य जो खाता है वह **बिखु (विष)** है और जो बोलता है वह भी व्यर्थ बकवास है।\n- **कर्मकांड पर प्रहार:** पुस्तक पढ़ना, व्याकरण बखानना, तीनों काल संध्या करना, दंड-कमंडल, शिखा-सूत, धोती, तीर्थ-यात्रा, भस्म लगाना या दिगंबर होकर घूमना — यदि हृदय में हरि-भक्ति नहीं है तो ये सब **अरुझि-मरि** (उलझकर मरने) के कारण बनते हैं।\n- **सच्ची मुक्ति:** गुरु के उपदेश रूपी **हरि-रस** का पान करने से ही शांति और मुक्ति मिलती है।\n\n### द्वितीय पद का केंद्रीय भाव: जो नर दुख में दुख नहिं मानै\n- **ब्रह्म का निवास:** जिस मनुष्य के हृदय में दुख में व्याकुलता नहीं, सुख-स्नेह और भय का लोभ नहीं, जो **कंचन (सोने) को माटी (मिट्टी)** मानता है, न किसी की निंदा करता है न झूठी स्तुति, और जो काम-क्रोध से मुक्त है — उसी के **घट (हृदय)** में ब्रह्म का निवास होता है।\n- **गुरु-कृपा का महत्व:** जिस पर **गुरु की कृपा** होती है वही इस जुगति (युक्ति) को पहचानता है और जैसे **पानी में पानी** मिल जाता है, वैसे ही भक्त गोविंद में एकाकार हो जाता है।",
    "concept_md_en": "### Core Message of Both Hymns\n- **Hymn 1:** Human birth is fruitless without genuine devotion (*Ram-Naam*). External markers — scriptures without understanding, matted hair, ashes, staffs, pilgrimages — cannot save a person who has not tasted the nectar of *Hariras* via Guru guidance.\n- **Hymn 2:** True spirituality shows in character: staying calm in sorrow and joy, treating gold like dust (*kanchan mati janai*), rising above praise, slander, greed, anger, and pride. In such a balanced heart dwells the Divine, merging like water into water.",
    "exam_tip_hi": "बोर्ड का सबसे लोकप्रिय 2-अंकीय प्रश्न: **वाणी कब विष के समान हो जाती है?** सटीक उत्तर लिखें — *\"जब मनुष्य राम-नाम (ईश्वर के सच्चे स्मरण) को त्यागकर केवल बाह्य दिखावे और सांसारिक व्यर्थ बातों में उलझता है, तब उसकी वाणी विष (बिखु) के समान हो जाती है।\"*",
    "exam_tip_en": "Classic 2-mark board question: **When does speech become like poison?** Answer: When speech abandons truthful remembrance of God (*Ram-Naam*) and indulges in hollow boasting and worldly vanity.",
    "glossary_terms": [
      {
        "term_hi": "बिरथे / बिखु",
        "term_en": "Birthe / Bikhu",
        "pronunciation_hi": "बिर-थे / बि-खु",
        "definition_hi": "बिरथे = व्यर्थ (बेकार); बिखु = विष (ज़हर)।",
        "definition_en": "Birthe = fruitless/vain; Bikhu = poison."
      },
      {
        "term_hi": "कंचन माटी जानै",
        "term_en": "Kanchan Mati Janai",
        "pronunciation_hi": "कन-चन मा-टी जा-नै",
        "definition_hi": "सोने (धन-संपत्ति) को भी मिट्टी के समान तुच्छ समझने वाला अनासक्त व्यक्ति।",
        "definition_en": "One who regards gold as equal to ordinary clay, free from greed."
      }
    ],
    "quick_check": {
      "q_hi": "गुरु नानक के अनुसार ब्रह्म का निवास किस व्यक्ति के हृदय में होता है?",
      "q_en": "According to Guru Nanak, in whose heart does Brahman dwell?",
      "answer_hi": "जो सुख-दुख, निंदा-स्तुति, लोभ-मोह, काम-क्रोध से मुक्त है और सोने को मिट्टी समान समझता है।",
      "answer_en": "In the heart of one free from grief, greed, ego, praise/blame, who treats gold like clay."
    }
  },
  {
    "id": "hin8-sec3",
    "order": 3,
    "heading_hi": "3. रसखान: राधा-कृष्ण का प्रेम-रूपक और ब्रजभूमि पर सर्वस्व न्यौछावर",
    "heading_en": "3. Raskhan: Metaphor of Radha-Krishna & Surrender to Brajbhumi",
    "analogy_hi": "सोचिए किसी बगीचे के फूल तभी खिलते हैं जब माली और मालिन दिन-रात प्रेम से उसकी देखभाल करें। **रसखान** पूरे संसार को **प्रेम की वाटिका** मानते हैं और **श्रीकृष्ण व राधा** को उस वाटिका का **माली और मालिन**! वे इतने सच्चे भक्त हैं कि कृष्ण की एक मामूली लाठी और कंबल के लिए तीनों लोकों का राज्य छोड़ने को तैयार हैं।",
    "analogy_en": "Just as a lush garden thrives through the loving care of its gardeners, Raskhan sees the realm of love as a garden tended by **Radha and Krishna** — declaring that Krishna simple herding stick and blanket outweigh the kingdoms of all three worlds.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रसखान का त्याग-तुला आरेख: सांसारिक वैभव बनाम ब्रज की भक्ति",
      "title_en": "Raskhan Devotional Exchange: Worldly Wealth vs Braj Devotion",
      "caption_hi": "रसखान कृष्ण के छोटे-से प्रतीक के लिए समस्त राजपाट, सिद्धियाँ और स्वर्ण महल न्यौछावर कर देते हैं।",
      "caption_en": "Raskhan gladly trades empires, mystical powers, and golden palaces for humble symbols of Braj.",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 22,
          "width": 245,
          "height": 50,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 142,
          "y": 44,
          "text_hi": "तीनों लोकों का राज्य",
          "text_en": "Kingdom of Three Worlds",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 142,
          "y": 62,
          "text_hi": "राज तिहूँ पुर को तजि डारौं",
          "text_en": "Gladly renounced",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 90,
          "width": 245,
          "height": 50,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 142,
          "y": 112,
          "text_hi": "आठों सिद्धि व नौ निधि का सुख",
          "text_en": "Eight Siddhis & Nine Nidhis",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 142,
          "y": 130,
          "text_hi": "गाय चराने के सुख पर बिसारौं",
          "text_en": "Forgotten for grazing cows",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 158,
          "width": 245,
          "height": 50,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 142,
          "y": 180,
          "text_hi": "करोड़ों सोने-चाँदी के महल",
          "text_en": "Crores of Golden Palaces",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 142,
          "y": 198,
          "text_hi": "कोटिक हू कलधौत के धाम",
          "text_en": "Offered up in devotion",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 270,
          "y1": 47,
          "x2": 365,
          "y2": 47,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 270,
          "y1": 115,
          "x2": 365,
          "y2": 115,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 270,
          "y1": 183,
          "x2": 365,
          "y2": 183,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 317,
          "y": 38,
          "text_hi": "न्यौछावर",
          "text_en": "Traded for",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 372,
          "y": 22,
          "width": 248,
          "height": 50,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 496,
          "y": 44,
          "text_hi": "कृष्ण की लाठी व कंबल",
          "text_en": "Krishna Stick & Blanket",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 496,
          "y": 62,
          "text_hi": "या लकुटी अरु कामरिया",
          "text_en": "Lakuti aru Kamariya",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 372,
          "y": 90,
          "width": 248,
          "height": 50,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 496,
          "y": 112,
          "text_hi": "नंद की गायें चराना",
          "text_en": "Herding Nanda Cows",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 496,
          "y": 130,
          "text_hi": "नंद की गाइ चराइ",
          "text_en": "Supreme Joy of Service",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 372,
          "y": 158,
          "width": 248,
          "height": 50,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 496,
          "y": 180,
          "text_hi": "ब्रज के करील के कुंज",
          "text_en": "Thorny Kareel Groves of Braj",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 496,
          "y": 198,
          "text_hi": "बन बाग तड़ाग निहारौं",
          "text_en": "Woods, Gardens & Ponds",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### 1. प्रेम अयनि श्री राधिका (दोहे व सोरठा — प्रेमवाटिका)\n- **माली-मालिन का रूपक:** राधा प्रेम की खज़ाना (**अयनि**) हैं और नंदनंदन कृष्ण साक्षात् प्रेम के रंग (**बरन**) हैं। ये दोनों प्रेम रूपी बगीचे (**प्रेम-वाटिका**) के **माली और मालिन** हैं, जो प्रेम-रस को निरंतर सींचते हैं।\n- **धनुष-बाण उपमा:** कृष्ण की मोहनी छवि देखने के बाद कवि की आँखें अपने वश में नहीं रहीं — जैसे **धनुष से छूटा बाण** वापस नहीं लौटता, वैसे ही नेत्र कृष्ण-रूप में अटक गए।\n- **चितचोर कृष्ण:** कृष्ण को कवि ने **'चितै चोर'** (मन रूपी मणि को चुराने वाला) कहा है। कवि पूछते हैं — *\"अब बेमन मैं का करूँ, परी फेर के फंद!\"* और प्रियतम नंदकिशोर को पलक झपककर भी आँखों से ओझल नहीं करना चाहते।\n\n### 2. करील के कुंजन ऊपर वारौं (सवैया — सुजान रसखान)\n- **अनन्य समर्पण:** कवि कृष्ण की **लकुटी (लाठी)** और **कामरिया (कंबल)** पर **तीनों लोकों का राज्य** न्यौछावर करते हैं।\n- **आठ सिद्धि व नौ निधि:** नंद बाबा की गायें चराने के सुख के आगे आठों अलौकिक सिद्धियाँ और कुबेर की नौ निधियाँ भी भुला देते हैं।\n- **ब्रज-प्रेम:** वे आँखों से ब्रज के वन, बाग और तालाब निहारना चाहते हैं और ब्रज की काँटेदार **करील की कुंजों** (जहाँ कृष्ण रास रचाते थे) के ऊपर **करोड़ों सोने-चाँदी के महल (कलधौत के धाम)** वार देते हैं।",
    "concept_md_en": "### Core Analysis of Raskhan Verses\n- **Prem Ayani Shri Radhika:** Radha is the treasury of love and Krishna its very hue; together they tend the garden of love as *Mali* and *Malin*. Once enchanted by Krishna, the poet eyes fly like an arrow released from a bow and never return. He fondly calls Krishna **Chitachor** (stealer of his jewel-like heart).\n- **Kareel Ke Kunjan Upar Waron:** A celebrated *Savaiya* expressing supreme detachment from wealth — exchanging three-world sovereignty for Krishna stick and blanket, eight Siddhis and nine Nidhis for herding Nanda cows, and crores of golden palaces (*Kaldhaut ke dham*) for Braj thorny *kareel* groves.",
    "exam_tip_hi": "बार-बार पूछा गया PYQ: रसखान ने **माली-मालिन** किसे कहा है? उत्तर — **कृष्ण (माली) और राधा (मालिन)** को। और **चोर** किसे कहा है? उत्तर — **श्रीकृष्ण** को, क्योंकि उन्होंने भक्त का मन रूपी माणिक्य चुरा लिया है!",
    "exam_tip_en": "Repeated PYQ: Raskhan calls **Krishna & Radha** the *Mali-Malin* of Premvatika, and calls **Krishna** *Chitachor* because He stole the poet jewel-like mind.",
    "glossary_terms": [
      {
        "term_hi": "अयनि",
        "term_en": "Ayani",
        "pronunciation_hi": "अ-य-नि",
        "definition_hi": "खज़ाना या भंडार (राधिका प्रेम का खज़ाना हैं)।",
        "definition_en": "Treasury or abode (Radha as the treasury of divine love)."
      },
      {
        "term_hi": "कलधौत के धाम",
        "term_en": "Kaldhaut ke Dham",
        "pronunciation_hi": "कल-धौत के धाम",
        "definition_hi": "सोने और चाँदी से बने भव्य राजमहल (कलधौत = सोना/चाँदी)।",
        "definition_en": "Magnificent palaces made of gold and silver."
      },
      {
        "term_hi": "करील के कुंज",
        "term_en": "Kareel ke Kunj",
        "pronunciation_hi": "क-रील के कुंज",
        "definition_hi": "ब्रज में उगने वाली काँटेदार झाड़ियों के सघन झुरमुट।",
        "definition_en": "Dense thickets of thorny desert shrubs in Braj."
      }
    ],
    "quick_check": {
      "q_hi": "कवि रसखान करोड़ों स्वर्ण-महल (कलधौत के धाम) किस पर न्यौछावर करना चाहते हैं?",
      "q_en": "Over what does Raskhan wish to sacrifice crores of golden palaces?",
      "answer_hi": "ब्रज के काँटेदार **करील के कुंजों** पर, जहाँ श्रीकृष्ण ने लीलाएँ की थीं।",
      "answer_en": "Over the thorny **kareel groves of Braj** graced by Krishna."
    }
  },
  {
    "id": "hin8-sec4",
    "order": 4,
    "heading_hi": "4. घनानंद: प्रेम का अति सीधा मार्ग और पर्जन्य (मेघ) के माध्यम से विरह-वेदना",
    "heading_en": "4. Ghananand: The Straight Path of Love & Cloud-Borne Tears",
    "analogy_hi": "सोचिए अगर कोई दोस्त आपसे पूरा 40 किलो (**एक मन**) विश्वास और मदद ले ले, पर बदले में 50 ग्राम (**एक छटाँक**) भी साथ न दे, तो मन को कितनी पीड़ा होगी! **घनानंद** अपनी प्रेयसी सुजान को यही उलाहना देते हैं — *\"तुमने कौन-सी पट्टी पढ़ी है जो पूरा मन (हृदय/40 सेर) ले लेती हो और बदले में छटाँक भर भी नहीं देतीं!\"*",
    "analogy_en": "Imagine giving a whole forty-ser measure (*man*) of devotion and receiving not even a tiny ounce (*chhatank*) in return. Ghananand uses this witty double-meaning wordplay to express pure, unreciprocated love.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "घनानंद के दोनों सवैयों का काव्य-सौंदर्य एवं भाव-प्रवाह",
      "title_en": "Poetic Craft & Emotional Flow in Ghananand Two Savaiyas",
      "direction": "LR",
      "steps": [
        {
          "id": "gh1",
          "label_hi": "अति सूधो सनेह मारग",
          "label_en": "Straight Path of Love",
          "detail_hi": "नेकु सयानप व बाँकपन नहीं; कपटी निशंक नहीं चलते",
          "detail_en": "Zero cunning or crookedness; deceivers hesitate",
          "accent": "indigo"
        },
        {
          "id": "gh2",
          "label_hi": "एक ही आंक (अद्वितीय प्रेम)",
          "label_en": "Single Measure of Love",
          "detail_hi": "मन लेहु पै देहु छटाँक नहीं (यमक/श्लेष चमत्कार)",
          "detail_en": "Takes full heart/man, gives not a chhatank back",
          "accent": "amber"
        },
        {
          "id": "gh3",
          "label_hi": "पर्जन्य (बादल) का परोपकार",
          "label_en": "Altruism of Cloud",
          "detail_hi": "परकाजहिं देह को धारि फिरौ — खारे जल को अमृत बनाता",
          "detail_en": "Cloud embodies service, turns sea salt into nectar rain",
          "accent": "emerald"
        },
        {
          "id": "gh4",
          "label_hi": "सुजान के आँगन में वर्षा",
          "label_en": "Rain in Sujan Courtyard",
          "detail_hi": "मो अँसुवानिहिं लै बरसौ — विरह की चरम व्याकुलता",
          "detail_en": "Carry my tears and rain them at Sujan home",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "gh1",
          "to": "gh2",
          "label_hi": "उलाहना",
          "label_en": "Reproach"
        },
        {
          "from": "gh2",
          "to": "gh3",
          "label_hi": "संबोधन",
          "label_en": "Invocation"
        },
        {
          "from": "gh3",
          "to": "gh4",
          "label_hi": "विनती",
          "label_en": "Plea"
        }
      ]
    },
    "concept_md_hi": "### 1. अति सूधो सनेह को मारग है (सवैया 1)\n- **प्रेम की सरलता:** प्रेम का मार्ग अत्यंत सीधा और सरल है। इसमें तनिक भी चालाकी (**सयानप**) या टेढ़ापन (**बाँक**) नहीं चलता। इस पथ पर केवल वे सच्चे प्रेमी निडर होकर चलते हैं जिन्होंने अपना अहंकार (**आपनपौ**) त्याग दिया हो। कपटी और स्वार्थी लोग यहाँ झिझकते हैं।\n- **सुजान को उलाहना:** घनानंद कहते हैं कि हे प्यारे सुजान! मेरे हृदय में तुम्हारे सिवा कोई दूसरा अंक (**आंक**) नहीं है। तुमने जाने कौन-सी **पाटी** (पहाड़ा/विद्या) पढ़ी है कि **'मन'** (मेरा हृदय तथा चालीस सेर का तौल) तो पूरा ले लेती हो, पर बदले में **'छटाँक'** (तनिक-सा प्रेम) भी नहीं देतीं!\n\n### 2. मो अँसुवानिहिं लै बरसौ (सवैया 2)\n- **परोपकारी बादल:** कवि मेघ (**पर्जन्य**) को संबोधित कर कहते हैं कि तुम तो दूसरों के कल्याण (**परकाजहिं**) के लिए ही शरीर धारण करते हो। तुम समुद्र के खारे जल को भी अपने स्पर्श से **अमृत-समान** जीवनदायक बना देते हो।\n- **आँसुओं की वर्षा का निवेदन:** हे निधि (जल-खज़ाना) के समान उदार बादल! कभी तो मेरे **विश्वास (आस)** को भी प्रकट करो — मेरे विरह के आँसुओं को ले जाकर **सुजान के आँगन** में बरसा दो ताकि उन्हें मेरी पीड़ा का अनुभव हो सके।",
    "concept_md_en": "### Analysis of Ghananand Two Savaiyas\n- **Savaiya 1:** Love road is utterly straight (*ati sudho*), leaving no room for cleverness (*sayanap*) or deceit (*bank*). Only selfless lovers walk it fearlessly. Ghananand playfully reproaches Sujan for taking his entire *man* (heart / 40-ser weight) while returning not even a *chhatank* (a tiny ounce).\n- **Savaiya 2:** Addressing the rain-cloud (*Parjanya*) as an emblem of selfless service (*parkaj*), the poet begs it to turn his bitter tears into life-giving rain and shower them in Sujan courtyard.",
    "exam_tip_hi": "BSEB का प्रिय प्रश्न: **परहित के लिए देह कौन धारण करता है?** उत्तर — **पर्जन्य (बादल)**। और कवि ने आँसुओं को कहाँ पहुँचाने की प्रार्थना की है? उत्तर — **सुजान के आँगन में**!",
    "exam_tip_en": "Favorite BSEB question: Who assumes bodily form purely for others welfare? **Parjanya (the cloud)** — requested to pour the poet tears in **Sujan courtyard**.",
    "glossary_terms": [
      {
        "term_hi": "नेकु सयानप बाँक नहीं",
        "term_en": "Neku Sayanap Bank Nahin",
        "pronunciation_hi": "ने-कु स-या-नप बाँक न-हीं",
        "definition_hi": "तनिक भी चतुराई, कपट या टेढ़ापन नहीं (सच्चे प्रेम की कसौटी)।",
        "definition_en": "Not even a trace of cunning, deceit, or crookedness."
      },
      {
        "term_hi": "पर्जन्य",
        "term_en": "Parjanya",
        "pronunciation_hi": "पर-जन्-य",
        "definition_hi": "वर्षा करने वाला परोपकारी बादल (मेघ)।",
        "definition_en": "Rain-bearing benevolent cloud."
      }
    ],
    "quick_check": {
      "q_hi": "\"मन लेहु पै देहु छटाँक नहीं\" में \"मन\" शब्द के दो अर्थ क्या हैं?",
      "q_en": "What are the two meanings of \"man\" in Ghananand famous line?",
      "answer_hi": "पहला अर्थ **हृदय (चित्त)** और दूसरा अर्थ **चालीस सेर का तौल (वज़न)** — यह सुंदर श्लेष प्रयोग है।",
      "answer_en": "First meaning: **heart/mind**; second meaning: **a traditional weight of 40 sers** (pun/Shlesha)."
    }
  },
  {
    "id": "hin8-sec5-translation",
    "order": 5,
    "heading_hi": "5. प्रमुख काव्यांशों का पंक्ति-दर-पंक्ति सरल भावार्थ (सप्रसंग व्याख्या)",
    "heading_en": "5. Line-by-Line Simple Meaning of Authentic Key Stanzas",
    "analogy_hi": "बिहार बोर्ड में 5 अंक की **सप्रसंग व्याख्या** लिखने का सुनहरा नियम है: पहले **प्रसंग** (कवि + कविता + पुस्तक गोधूलि भाग-2), फिर **पंक्ति-दर-पंक्ति सरल भावार्थ**, और अंत में **काव्य-सौंदर्य (भाषा/छंद/अलंकार)**। नीचे तीनों कवियों के सबसे महत्वपूर्ण मूल पद दिए हैं।",
    "analogy_en": "To score 5/5 in BSEB contextual explanation, always pair the exact poetic lines with reference (poet + poem), line-by-line meaning, and poetic beauty (language, metre, figures of speech).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "काव्य खण्ड भाग-1: प्रमुख पंक्तियाँ और उनका सटीक बोर्ड भावार्थ",
      "title_en": "Kavya Khand Part 1: Key Stanzas & Line-by-Line Meanings",
      "headers_hi": [
        "कवि एवं पद",
        "मूल काव्यांश",
        "सरल हिंदी भावार्थ"
      ],
      "headers_en": [
        "Poet & Poem",
        "Original Key Lines",
        "Clear Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "गुरु नानक (पद 1)",
            "राम नाम बिनु बिरथे जगि जनमा। बिखु खावै बिखु बोलै बिनु नावै निहफलु मति भ्रमना।।",
            "राम-नाम के बिना संसार में जन्म व्यर्थ है; नाम बिना खाना-बोलना विष समान और बुद्धि भ्रमित हो जाती है।"
          ],
          "cells_en": [
            "Guru Nanak (Hymn 1)",
            "Ram naam binu birthe jagi janma...",
            "Birth is vain without God name; food and speech turn poisonous and intellect wanders."
          ]
        },
        {
          "cells_hi": [
            "गुरु नानक (पद 2)",
            "कंचन माटी जानै... नानक लीन भयो गोविंद सों ज्यों पानी सँग पानी।।",
            "जो सोने को मिट्टी समान समझे, वही ब्रह्म को पाता है; नानक गोविंद में वैसे ही लीन हुए जैसे पानी में पानी।"
          ],
          "cells_en": [
            "Guru Nanak (Hymn 2)",
            "Kanchan mati janai... jyon pani sang pani",
            "One viewing gold as clay merges into the Divine just as water merges seamlessly into water."
          ]
        },
        {
          "cells_hi": [
            "रसखान (पद 1)",
            "प्रेम अयनि श्री राधिका, प्रेम बरन नंदनंद। प्रेम वाटिका के दोऊ, माली मालिन द्वंद्व।।",
            "राधिका प्रेम का खज़ाना और कृष्ण प्रेम के स्वरूप हैं; दोनों प्रेम रूपी बगीचे के माली और मालिन हैं।"
          ],
          "cells_en": [
            "Raskhan (Poem 1)",
            "Prem ayani Shri Radhika, prem baran Nandanand...",
            "Radha is love treasury and Krishna its colour; both are the gardeners of love orchard."
          ]
        },
        {
          "cells_hi": [
            "रसखान (सवैया)",
            "कोटिक हू कलधौत के धाम करील के कुंजन ऊपर वारौं।।",
            "कवि ब्रज की काँटेदार करील की झाड़ियों पर करोड़ों सोने-चाँदी के महल न्यौछावर करने को तत्पर हैं।"
          ],
          "cells_en": [
            "Raskhan (Savaiya)",
            "Kotik hu kaldhaut ke dham kareel ke kunjan upar waron",
            "The poet happily sacrifices crores of golden palaces for the thorny kareel groves of Braj."
          ]
        },
        {
          "cells_hi": [
            "घनानंद (सवैया 1)",
            "अति सूधो सनेह को मारग है जहाँ नेकु सयानप बाँक नहीं।... मन लेहु पै देहु छटाँक नहीं।।",
            "प्रेम का रास्ता अत्यंत सीधा है जहाँ छल-चतुराई नहीं चलती; सुजान पूरा मन (हृदय) लेकर छटाँक भर भी नहीं देतीं।"
          ],
          "cells_en": [
            "Ghananand (Savaiya 1)",
            "Ati sudho saneh ko marag hai... man lehu pai dehu chhatank nahin",
            "Love path is utterly straight without cunning; Sujan takes the whole heart and gives not an ounce back."
          ]
        },
        {
          "cells_hi": [
            "घनानंद (सवैया 2)",
            "परकाजहिं देह को धारि फिरौ पर्जन्य जथारथ ह्वै दरसौ।... कछु मेरियौ पीर हियै परसौ।।",
            "हे बादल! तुम परोपकार हेतु शरीर धारण करते हो; मेरे हृदय की पीड़ा समझकर मेरे आँसू सुजान के आँगन में बरसा दो।"
          ],
          "cells_en": [
            "Ghananand (Savaiya 2)",
            "Parkajhin deh ko dhari firau parjanya... mo ansuvanihin lai barsau",
            "O altruistic cloud, feel my heart anguish and shower my tears in Sujan courtyard."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या मॉडल (परीक्षा में 5/5 अंक सुनिश्चित करें)\n**काव्यांश:** *\"कंचन माटी जानै... नानक लीन भयो गोविंद सों ज्यों पानी सँग पानी।।\"*\n- **प्रसंग:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के काव्य खण्ड में संकलित **गुरु नानक** के द्वितीय पद **'जो नर दुख में दुख नहिं मानै'** से उद्धृत हैं।\n- **व्याख्या:** कवि गुरु नानक कहते हैं कि सच्चा साधक वही है जो सुख-दुख, मान-अपमान, लोभ-मोह और काम-क्रोध से ऊपर उठकर **सोने को मिट्टी के समान** समझता है। ऐसे समदर्शी मनुष्य के हृदय में साक्षात् परमात्मा वास करते हैं। जिस पर गुरु की कृपा होती है, वह इस आध्यात्मिक रहस्य को समझकर ईश्वर में वैसे ही एकाकार हो जाता है **जैसे जल में जल मिल जाने पर कोई भेद शेष नहीं रहता**।\n- **विशेष:** सहज निर्गुण भक्ति-दर्शन, उपमा अलंकार (*ज्यों पानी सँग पानी*), शांत रस तथा पंजाबी मिश्रित सरल हिंदी का प्रयोग।",
    "concept_md_en": "### Model 5-Mark Contextual Explanation\n- **Reference:** Taken from Guru Nanak second hymn in *Godhuli Part-2*.\n- **Meaning:** A true seeker rises above sorrow, greed, praise, and blame, treating gold as mere dust. Through the Guru grace, the devotee dissolves all ego and unites with the Supreme just as water blends inseparably into water.\n- **Poetic Craft:** Simile (*Upama Alankara*), Shanta Rasa, and accessible Nirguna devotional diction.",
    "exam_tip_hi": "व्याख्या के अंत में 2 पंक्तियों का **\"विशेष\"** (भाषा, रस, अलंकार) जोड़ने से परीक्षक तुरंत 5 में से पूरे 5 अंक देते हैं!",
    "exam_tip_en": "Adding a crisp 2-line **Poetic Beauty (Vishesh)** note on language, Rasa, and Alankara secures full 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "निहफलु",
        "term_en": "Nihphalu",
        "pronunciation_hi": "निह-फ-लु",
        "definition_hi": "निष्फल या व्यर्थ (बिना किसी सार्थक परिणाम के)।",
        "definition_en": "Fruitless or devoid of spiritual result."
      },
      {
        "term_hi": "परकाजहिं",
        "term_en": "Parkajhin",
        "pronunciation_hi": "पर-का-ज-हिं",
        "definition_hi": "दूसरों के कल्याण या परोपकार के लिए।",
        "definition_en": "For the welfare and service of others."
      }
    ],
    "quick_check": {
      "q_hi": "\"ज्यों पानी सँग पानी\" में कौन-सा अलंकार है?",
      "q_en": "Which figure of speech appears in \"jyon pani sang pani\"?",
      "answer_hi": "**उपमा अलंकार** (वाचक शब्द 'ज्यों' के कारण जीवात्मा के परमात्मा में विलय की तुलना जल-मिलन से की गई है)।",
      "answer_en": "**Upama (Simile)** — comparing the soul union with God to water merging with water."
    }
  },
  {
    "id": "hin8-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर एवं BSEB PYQ (2018–2025) मास्टर बैंक",
    "heading_en": "6. Complete Textbook Q&As & BSEB PYQ (2018–2025) Master Bank",
    "analogy_hi": "जैसे किसी मकान की मजबूती उसकी नींव के चारों कोनों से तय होती है, वैसे ही काव्य खण्ड भाग-1 में 10/10 अंक पाने के लिए **गोधूलि अभ्यास प्रश्नोत्तर** और **2018–2025 के बिहार बोर्ड PYQ** का एक साथ अभ्यास ही सबसे पक्का तरीका है।",
    "analogy_en": "Pairing every prescribed *Godhuli* back-exercise with repeated 2018–2025 BSEB board questions ensures rock-solid mastery across both OMR and subjective papers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि अभ्यास एवं BSEB PYQ 2018–2025 (अति महत्वपूर्ण प्रश्नोत्तर)",
      "title_en": "Godhuli Exercises & Repeated BSEB PYQ (2018–2025)",
      "headers_hi": [
        "पाठ एवं वर्ष",
        "प्रमुख पाठ्यपुस्तक / बोर्ड प्रश्न",
        "सटीक परीक्षक-मानक उत्तर बिंदु"
      ],
      "headers_en": [
        "Poem & Year",
        "Key Textbook / PYQ Question",
        "Examiner-Standard Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "गुरु नानक (BSEB 2021, 2024)",
            "कवि किसके बिना जगत में यह जन्म व्यर्थ मानता है?",
            "राम-नाम (सच्ची ईश्वर-भक्ति व गुरु-शब्द) के बिना जन्म व्यर्थ है; खाना-बोलना विष समान हो जाता है।"
          ],
          "cells_en": [
            "Guru Nanak (2021, 2024)",
            "Without what does the poet call birth in this world vain?",
            "Without Ram-Naam (sincere devotion and Guru grace); food and speech turn to poison."
          ]
        },
        {
          "cells_hi": [
            "गुरु नानक (BSEB 2020, 2023)",
            "हरिरस से कवि का क्या अभिप्राय है?",
            "हरिरस से तात्पर्य राम-नाम रूपी भक्ति के उस अलौकिक आनंद से है जिसे पीकर जीवन के दुख-भ्रम मिट जाते हैं।"
          ],
          "cells_en": [
            "Guru Nanak (2020, 2023)",
            "What does the poet mean by Hariras?",
            "Hariras is the supreme spiritual nectar of God remembrance that dissolves worldly illusion."
          ]
        },
        {
          "cells_hi": [
            "रसखान (BSEB 2022, 2025)",
            "कृष्ण को चोर क्यों कहा गया है?",
            "कृष्ण ने अपनी मोहनी छवि से भक्त कवि का मन रूपी माणिक्य चुरा लिया है, जिससे कवि बेमन हो गए हैं।"
          ],
          "cells_en": [
            "Raskhan (2022, 2025)",
            "Why has Krishna been called a thief?",
            "Because His enchanting form stole the poet jewel-like mind, leaving him completely absorbed."
          ]
        },
        {
          "cells_hi": [
            "रसखान (BSEB 2019, 2024)",
            "सवैया में कवि की कैसी आकांक्षा प्रकट हुई है?",
            "कवि ब्रज के वन, बाग, तालाब निहारने, गाय चराने व करील कुंजों पर करोड़ों स्वर्ण महल वारने की आकांक्षा रखते हैं।"
          ],
          "cells_en": [
            "Raskhan (2019, 2024)",
            "What longing does Raskhan express in his Savaiya?",
            "Longing to behold Braj woods, tend Nanda cows, and trade golden palaces for thorny kareel groves."
          ]
        },
        {
          "cells_hi": [
            "घनानंद (BSEB 2020, 2023)",
            "कवि प्रेम मार्ग को अति सूधो क्यों कहता है?",
            "क्योंकि सच्चे प्रेम में छल, चतुराई या टेढ़ापन नहीं चलता; इसमें पूर्ण समर्पण व निश्छल हृदय चाहिए।"
          ],
          "cells_en": [
            "Ghananand (2020, 2023)",
            "Why does Ghananand call love path utterly straight?",
            "Because true love admits zero deceit or cleverness and demands complete, unselfish surrender."
          ]
        },
        {
          "cells_hi": [
            "घनानंद (BSEB 2021, 2024)",
            "कवि ने अपने आँसुओं को कहाँ पहुँचाने की प्रार्थना की है और क्यों?",
            "परोपकारी बादल से आँसू सुजान के आँगन में बरसाने की विनती की है ताकि सुजान उनकी विरह-पीड़ा जान सकें।"
          ],
          "cells_en": [
            "Ghananand (2021, 2024)",
            "Where does the poet ask his tears to be carried and why?",
            "To Sujan courtyard via the benevolent cloud so she realizes the depth of his longing."
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण गोधूलि अभ्यास प्रश्नोत्तर (त्वरित दोहराव)\n1. **नाम कीर्तन के आगे कवि किन कर्मों की व्यर्थता सिद्ध करता है?** — गुरु नानक पुस्तक-पाठ, व्याकरण-बखान, संध्याकर्म, दंड-कमंडल, शिखा-जनेऊ, तीर्थयात्रा, भस्म-लेपन और नग्न घूमने को राम-नाम के बिना व्यर्थ बताते हैं।\n2. **कवि रसखान ने माली-मालिन किन्हें और क्यों कहा है?** — राधा को मालिन और कृष्ण को माली कहा है, क्योंकि दोनों प्रेम रूपी वाटिका के संरक्षक और रचयिता हैं; उन्हीं के युगल स्वरूप से प्रेम पुष्पित होता है।\n3. **रसखान के द्वितीय दोहे का काव्य-सौंदर्य:** धनुष से छूटे बाण की उपमा के द्वारा भक्त की आँखों के कृष्ण-प्रेम में अटल विलय को दर्शाया गया है।\n4. **घनानंद का 'मन लेहु पै देहु छटाँक नहीं' अभिप्राय:** इसमें प्रेमी के अनन्य त्याग (संपूर्ण मन देना) और प्रेयसी की निष्ठुरता (छटाँक भर भी प्रतिदान न देना) का मार्मिक व्यंग्य निहित है।\n5. **व्याकरण (भाषा की बात):** कंचन = स्वर्ण/सोना; पर्जन्य = मेघ/बादल; कलधौत = सोना-चाँदी; बिरथे = व्यर्थ; चितचोर = तत्पुरुष समास (चित्त को चुराने वाला)।",
    "concept_md_en": "### Complete Textbook Exercise Quick-Revision\n1. **Hollow rituals (Nanak):** Bookish debate, staff, sacred thread, ash-smearing, and pilgrimages fail without inner *Ram-Naam*.\n2. **Mali-Malin (Raskhan):** Krishna and Radha nurture the garden of divine love (*Premvatika*).\n3. **Arrow simile (Raskhan):** Like an arrow shot from a bow, eyes fixed on Krishna never turn back.\n4. **Man vs Chhatank (Ghananand):** Expresses total devotion met with cold silence.\n5. **Key Grammar:** *Chitachor* = Karma Tatpurusha Samas; *Parjanya* = cloud; *Kaldhaut* = gold/silver.",
    "exam_tip_hi": "2-अंकीय उत्तर में 40–50 शब्द लिखें और पाठ की एक सटीक पंक्ति उद्धरण चिह्न में अवश्य लिखें — जैसे *\"परकाजहिं देह को धारि फिरौ\"*।",
    "exam_tip_en": "Write crisp 40–50 word 2-mark answers with one exact line quoted from the text for guaranteed full marks.",
    "glossary_terms": [
      {
        "term_hi": "चितचोर",
        "term_en": "Chitachor",
        "pronunciation_hi": "चित-चोर",
        "definition_hi": "चित्त (मन) को चुराने वाले — श्रीकृष्ण का स्नेहपूर्ण विशेषण (कर्म तत्पुरुष समास)।",
        "definition_en": "Stealer of the heart — affectionate epithet for Shri Krishna."
      },
      {
        "term_hi": "आपनपौ",
        "term_en": "Apanpau",
        "pronunciation_hi": "आ-पन-पौ",
        "definition_hi": "अपना अहंकार या स्वार्थपूर्ण 'मैं' का भाव।",
        "definition_en": "Ego or selfish sense of individual pride."
      }
    ],
    "quick_check": {
      "q_hi": "भारतेंदु हरिश्चंद्र ने किस मुस्लिम कृष्णभक्त कवि के बारे में कहा था — \"इन मुसलमान हरिजनन पै कोटिन हिंदू वारिए\"?",
      "q_en": "About which poet did Bharatendu Harishchandra praise devotion above crores of Hindus?",
      "answer_hi": "सगुण कृष्णभक्ति धारा के महाकवि **रसखान** के बारे में।",
      "answer_en": "About the great Krishna devotee poet **Raskhan**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "गुरु नानक",
      "fact_hi": "जन्म 1469 तलवंडी (ननकाना साहिब), निधन 1539 (वाहेगुरु); संकलन गुरु ग्रंथ साहिब (1604, गुरु अर्जुन देव)।",
      "fact_en": "Born 1469 Talwandi, died 1539; compiled in Guru Granth Sahib (1604)."
    },
    {
      "tag": "रसखान",
      "fact_hi": "दीक्षा गुरु: गोस्वामी विट्ठलनाथ; ग्रंथ: प्रेमवाटिका (1610) व सुजान रसखान; छंद: दोहा, सोरठा, सवैया।",
      "fact_en": "Guru: Vitthalnath; Works: Premvatika & Sujan Raskhan; Doha & Savaiya."
    },
    {
      "tag": "घनानंद",
      "fact_hi": "1689–1739; रीतिमुक्त काव्यधारा, प्रेम की पीर के कवि; मुहम्मद शाह रंगीले के मीर मुंशी; सुजानसागर।",
      "fact_en": "1689–1739; Ritimukta stream, Poet of Love-Pain; Mir Munshi; Sujansagar."
    },
    {
      "tag": "अलंकार व शब्दार्थ",
      "fact_hi": "ज्यों पानी सँग पानी (उपमा); मन-छटाँक (श्लेष); बिखु = विष; कलधौत = स्वर्ण; पर्जन्य = बादल।",
      "fact_en": "Upama simile, Shlesha pun on Man; Bikhu=poison, Kaldhaut=gold, Parjanya=cloud."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "घनानंद को रीतिबद्ध या भक्ति काल का कवि लिख देना।",
      "mistake_en": "Misclassifying Ghananand as Ritibaddha or Bhakti period poet.",
      "fix_hi": "सदैव याद रखें: घनानंद रीतिकाल की **रीतिमुक्त काव्यधारा** के सर्वश्रेष्ठ कवि हैं।",
      "fix_en": "Always identify Ghananand as the foremost **Ritimukta** poet of Ritikal."
    },
    {
      "mistake_hi": "रसखान के \"कलधौत के धाम\" का अर्थ केवल मंदिर या झोपड़ी लिख देना।",
      "mistake_en": "Writing \"temples\" or \"huts\" as the meaning of Kaldhaut ke Dham.",
      "fix_hi": "कलधौत का शुद्ध अर्थ **सोना-चाँदी** है — अर्थात् \"करोड़ों सोने-चाँदी के महल\"।",
      "fix_en": "Kaldhaut means gold/silver — thus \"crores of golden palaces\"."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "वाणी कब विष के समान हो जाती है एवं हरिरस का अर्थ (गुरु नानक)",
      "topic_en": "When speech turns toxic & meaning of Hariras (Guru Nanak)",
      "years": [
        "2020",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "माली-मालिन रूपक, चितचोर एवं करील के कुंज (रसखान)",
      "topic_en": "Mali-Malin metaphor, Chitachor & Kareel groves (Raskhan)",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "अति सूधो सनेह को मारग एवं पर्जन्य सप्रसंग व्याख्या (घनानंद)",
      "topic_en": "Straight path of love & Parjanya contextual explanation (Ghananand)",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch8',
  3,
  'छात्र गुरु नानक, रसखान एवं घनानंद के पदों का लयबद्ध सस्वर वाचन, कठिन ब्रज/पंजाबी शब्दों का अर्थ, 5-अंकीय सप्रसंग व्याख्या और 2-अंकीय बोर्ड प्रश्नोत्तर लिख सकेंगे।',
  'Students will recite verses of Guru Nanak, Raskhan, and Ghananand rhythmically, decode Braj/Punjabi archaic words, and write full-marks 2M and 5M board answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "गुरु नानक के दोनों पदों का सस्वर वाचन एवं निर्गुण भक्ति-दर्शन",
    "phase_en": "Choral Recitation of Guru Nanak Hymns & Nirguna Philosophy",
    "teacher_action_hi": "शिक्षक दोनों पदों का शांत लय में आदर्श वाचन करें। श्यामपट्ट पर \"बिरथे, बिखु, निहफलु, कंचन, घट\" शब्द लिखकर अर्थ समझाएँ और बाह्याडंबर बनाम समदर्शी मन की दो-स्तंभ तालिका बनाएँ।",
    "teacher_action_en": "Model serene recitation of both hymns. Write archaic vocabulary on the board and contrast external rituals against inner equanimity.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"वाणी कब विष के समान हो जाती है?\" और \"कंचन माटी जानै का क्या अर्थ है?\"",
    "student_check_en": "Cold-call students: When does speech turn like poison? What does viewing gold as clay mean?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "रसखान के दोहे-सवैया का लयबद्ध पाठ एवं ब्रज-प्रेम",
    "phase_en": "Rhythmic Reading of Raskhan Dohas & Savaiya",
    "teacher_action_hi": "शिक्षक सवैया \"या लकुटी अरु कामरिया...\" का सस्वर गायन कराएँ। ब्लैकबोर्ड पर त्याग-तुला बनाएँ: तीन लोक राज्य बनाम लाठी-कंबल, आठ सिद्धि-नौ निधि बनाम गाय चराना, कलधौत धाम बनाम करील कुंज।",
    "teacher_action_en": "Lead rhythmic chanting of the Savaiya and draw the devotional exchange pairs on the blackboard.",
    "student_check_hi": "छात्रों से माली-मालिन रूपक और \"चितचोर\" विशेषण का कारण 2 वाक्यों में पूछें।",
    "student_check_en": "Ask students to explain the Mali-Malin metaphor and why Krishna is called Chitachor."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "घनानंद के सवैये, श्लेष-चमत्कार एवं 5-अंकीय सप्रसंग व्याख्या अभ्यास",
    "phase_en": "Ghananand Savaiyas, Wordplay & 5-Mark Explanation Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"मन (हृदय / 40 सेर) बनाम छटाँक\" का चमत्कार और पर्जन्य (बादल) की परोपकारिता समझाएँ। 5-अंकीय सप्रसंग व्याख्या के 3 चरण (प्रसंग + व्याख्या + विशेष) लिखवाकर कॉपी जाँचें।",
    "teacher_action_en": "Explain the Man-Chhatank pun and Parjanya altruism on the board; guide students through the 3-step 5-mark explanation template.",
    "student_check_hi": "प्रत्येक छात्र से किसी एक पद का \"प्रसंग\" 2 पंक्तियों में शुद्ध हिंदी में लिखवाएँ।",
    "student_check_en": "Have each student write a clean 2-line contextual reference for one chosen stanza."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड काव्य खण्ड भाग-1 सारणी",
    "heading_en": "Blackboard Kavya Khand Part 1 Summary",
    "points_hi": [
      "गुरु नानक (1469–1539, तलवंडी) -> निर्गुण भक्ति -> गुरु ग्रंथ साहिब (जपुजी, आसादीवार)",
      "रसखान (दीक्षा: विट्ठलनाथ) -> सगुण कृष्णभक्ति -> प्रेमवाटिका, सुजान रसखान (लकुटी, कलधौत, करील)",
      "घनानंद (1689–1739) -> रीतिमुक्त (प्रेम की पीर) -> सुजानसागर, विरहलीला (सूधो मारग, पर्जन्य)",
      "5-अंक व्याख्या सूत्र = प्रसंग (कवि+पाठ) + सरल भावार्थ + विशेष (भाषा, रस, अलंकार)"
    ],
    "points_en": [
      "Guru Nanak (1469–1539, Talwandi) -> Nirguna Bhakti -> Guru Granth Sahib",
      "Raskhan (Guru: Vitthalnath) -> Saguna Krishna Bhakti -> Premvatika, Sujan Raskhan",
      "Ghananand (1689–1739) -> Ritimukta -> Sujansagar, Virahlila (Parjanya cloud)",
      "5-Mark Formula = Context + Line-by-line Meaning + Poetic Craft"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "पंक्ति बोलो — कवि और छंद पहचानो (5-मिनट मौखिक दौड़)",
    "title_en": "Spot the Line, Name the Poet & Theme (5-Min Oral Relay)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड पर लिखे तीनों कवियों के नाम",
    "materials_en": "Chalkboard with the three poet names",
    "steps_hi": "शिक्षक किसी पद की आधी पंक्ति बोलें (जैसे \"कंचन माटी जानै\", \"कोटिक हू कलधौत के धाम\", \"परकाजहिं देह को धारि फिरौ\") और छात्र समूहवार कवि का नाम, काव्यधारा व 1-वाक्य भावार्थ बताएँ।",
    "steps_en": "Teacher calls out half-lines from the six poems; student rows identify the poet, literary stream, and 1-sentence meaning."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीनों कवियों का जन्म-स्थान, प्रमुख रचनाएँ और 10 कठिन शब्दार्थ (बिखु, बिरथे, अयनि, कलधौत, पर्जन्य आदि) कॉपी में लिखें।",
    "task_en": "Copy the poet bio table and 10 archaic vocabulary words with Hindi meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "गोधूलि अभ्यास के 3 लघु उत्तरीय प्रश्न (वाणी विष, माली-मालिन, अति सूधो प्रेम मार्ग) 40–50 शब्दों में हल करें।",
    "task_en": "Write 3 BSEB 2-mark answers cleanly in 40–50 words each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "रसखान के सवैये \"या लकुटी अरु कामरिया...\" की 5-अंकीय सप्रसंग व्याख्या (प्रसंग, भावार्थ, विशेष सहित) तैयार करें।",
    "task_en": "Draft a complete 5-mark contextual explanation of Raskhan Savaiya with poetic craft."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"सुजान\" शब्द देखकर रसखान की \"सुजान रसखान\" और घनानंद की प्रेयसी \"सुजान\" में भ्रमित हो जाते हैं।",
    "misconception_en": "Students confuse Raskhan text \"Sujan Raskhan\" with Ghananand beloved \"Sujan\".",
    "correction_hi": "स्पष्ट अंतर बताएँ: रसखान ने \"सुजान रसखान\" ग्रंथ कृष्ण-भक्ति में लिखा, जबकि घनानंद की \"सुजान\" नर्तकी (और बाद में कृष्ण-प्रतीक) थीं जिनकी रचना \"सुजानसागर\" है।",
    "correction_en": "Clarify: \"Sujan Raskhan\" is Raskhan book on Krishna; \"Sujansagar\" is Ghananand work inspired by Sujan."
  },
  {
    "misconception_hi": "छात्र गुरु नानक के \"राम नाम\" का अर्थ केवल अयोध्या के दशरथ-पुत्र राम समझकर निर्गुण भक्ति भूल जाते हैं।",
    "misconception_en": "Students misinterpret Guru Nanak \"Ram-Naam\" as Saguna worship instead of Nirguna.",
    "correction_hi": "समझाएँ कि निर्गुण संत परंपरा में \"राम\" निराकार, घट-घट वासी परम ब्रह्म का प्रतीक है।",
    "correction_en": "Explain that in the Nirguna Sant tradition, \"Ram\" symbolizes the formless, all-pervading Supreme."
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
    '10000017-0008-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'कवि व रचनाएँ फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'गुरु नानक, रसखान और घनानंद की प्रमुख रचनाएँ एवं काव्यधारा क्या हैं?',
    'What are the major works and poetic streams of Guru Nanak, Raskhan, and Ghananand?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "गुरु नानक · रसखान · घनानंद — तीनों की काव्यधारा और 2-2 प्रमुख रचनाएँ बताएँ।",
  "front_en": "State the poetic stream and 2 major works each for Nanak, Raskhan, and Ghananand.",
  "back_hi": "गुरु नानक (निर्गुण भक्ति): जपुजी, आसादीवार, रहिरास, सोहिला · रसखान (सगुण कृष्णभक्ति): प्रेमवाटिका, सुजान रसखान · घनानंद (रीतिमुक्त): सुजानसागर, विरहलीला, रसाकेलिबल्ली।",
  "back_en": "Nanak (Nirguna): Japuji, Asadiwar · Raskhan (Saguna Krishna): Premvatika, Sujan Raskhan · Ghananand (Ritimukta): Sujansagar, Virahlila.",
  "pronunciation_hi": "निर्-गुण · स-गुण कृष्ण-भक्ति · री-ति-मुक्त",
  "mnemonic_hi": "ट्रिक: ना-नि (नानक-निर्गुण), र-कृ (रसखान-कृष्ण), घ-री (घनानंद-रीतिमुक्त)!",
  "mnemonic_en": "Mnemonic: Nanak = Nirguna, Raskhan = Krishna Saguna, Ghananand = Ritimukta."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'प्राचीन शब्दार्थ फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'बिखु, अयनि, कलधौत और पर्जन्य शब्दों का सटीक हिंदी अर्थ क्या है?',
    'Give the exact Hindi meanings of Bikhu, Ayani, Kaldhaut, and Parjanya.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिखु · अयनि · कलधौत · पर्जन्य — चारों काव्य शब्दों के अर्थ बताएँ।",
  "front_en": "Define Bikhu, Ayani, Kaldhaut, and Parjanya.",
  "back_hi": "बिखु = विष (नानक) · अयनि = खज़ाना (रसखान) · कलधौत = सोना-चाँदी (रसखान) · पर्जन्य = परोपकारी बादल (घनानंद)।",
  "back_en": "Bikhu = poison · Ayani = treasury · Kaldhaut = gold/silver · Parjanya = benevolent rain-cloud.",
  "pronunciation_hi": "बि-खु · अ-य-नि · कल-धौत · पर-जन्-य",
  "mnemonic_hi": "पर्जन्य = पर-जन्य (दूसरों के कल्याण हेतु बरसने वाला मेघ)!",
  "mnemonic_en": "Parjanya = rain-cloud pouring selflessly for others."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'काव्यांश एवं कवि मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के प्रसिद्ध काव्यांश को स्तंभ B के सही कवि/भाव से मिलाएँ:',
    'Match each poetic line in Column A with its exact poet/concept in Column B:',
    NULL, NULL,
    'कविता की पहचान वाले मुख्य शब्द (बिखु, करील, सूधो मारग, पर्जन्य) देखें।', 'Spot signature cues like Bikhu, Kareel, Sudho Marag, and Parjanya.',
    'नानक = कंचन माटी; रसखान = माली-मालिन व कलधौत धाम; घनानंद = अति सूधो सनेह व पर्जन्य।', 'All four lines map cleanly to Nanak, Raskhan, and Ghananand.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रसिद्ध काव्य-पंक्तियों को उनके सही कवि व विषय से मिलाएँ",
  "instruction_en": "Match the famous poetic lines with their poets and themes",
  "pairs": [
    {
      "id": "h8-m1",
      "left_hi": "कंचन माटी जानै",
      "left_en": "Kanchan mati janai",
      "right_hi": "गुरु नानक (समदर्शी अनासक्त जीवन)",
      "right_en": "Guru Nanak (Detached equanimity)"
    },
    {
      "id": "h8-m2",
      "left_hi": "प्रेम वाटिका के माली-मालिन",
      "left_en": "Mali-Malin of Premvatika",
      "right_hi": "रसखान (राधा-कृष्ण युगल स्वरूप)",
      "right_en": "Raskhan (Radha & Krishna)"
    },
    {
      "id": "h8-m3",
      "left_hi": "कोटिक हू कलधौत के धाम",
      "left_en": "Kotik hu kaldhaut ke dham",
      "right_hi": "रसखान (करील के कुंजों पर न्यौछावर)",
      "right_en": "Raskhan (Offered for Braj groves)"
    },
    {
      "id": "h8-m4",
      "left_hi": "परकाजहिं देह को धारि फिरौ",
      "left_en": "Parkajhin deh ko dhari firau",
      "right_hi": "घनानंद (परोपकारी पर्जन्य / बादल)",
      "right_en": "Ghananand (Selfless rain-cloud)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'काव्य-पंक्ति निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'घनानंद के प्रथम सवैये की अमर आरंभिक पंक्ति को शुद्ध क्रम में सजाएँ:',
    'Arrange the famous opening line of Ghananand first Savaiya in exact order:',
    NULL, NULL,
    'विशेषण "अति सूधो" से शुरू कर "सनेह को मारग है" क्रम बनाएँ।', 'Begin with "अति सूधो", then "सनेह को मारग है".',
    'सही पंक्ति: "अति सूधो सनेह को मारग है" — प्रेम का मार्ग अत्यंत सीधा और निश्छल होता है।', 'Exact line: "अति सूधो सनेह को मारग है" (The path of love is utterly straight).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "घनानंद की पंक्ति: प्रेम का मार्ग अत्यंत सीधा है।",
  "prompt_en": "Assemble Ghananand line on the straightness of love",
  "grammar_formula": "प्रविशेषण (अति) + विशेषण (सूधो) + संज्ञा (सनेह) + संबंध (को) + संज्ञा (मारग) + क्रिया (है)",
  "tokens": [
    "अति",
    "सूधो",
    "सनेह",
    "को",
    "मारग",
    "है"
  ],
  "distractors": [
    "टेढ़ो",
    "कपट"
  ],
  "correct_sentence": "अति सूधो सनेह को मारग है",
  "pronunciation_hi": "अ-ति सू-धो स-नेह को मा-रग है"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'काव्य-पंक्ति निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'गुरु नानक के द्वितीय पद के प्रसिद्ध शीर्षक-वाक्य को शुद्ध क्रम में सजाएँ:',
    'Assemble the opening refrain of Guru Nanak second hymn:',
    NULL, NULL,
    'संबंधवाचक "जो नर" के बाद "दुख में दुख नहिं मानै" सजाएँ।', 'Start with "जो नर", followed by "दुख में दुख नहिं मानै".',
    'सही पंक्ति: "जो नर दुख में दुख नहिं मानै" — जो व्यक्ति दुख में विचलित नहीं होता वही सच्चा ज्ञानी है।', 'Exact refrain: "जो नर दुख में दुख नहिं मानै".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "गुरु नानक की पंक्ति: जो मनुष्य दुख में दुख नहीं मानता।",
  "prompt_en": "Assemble Guru Nanak refrain on equanimity in sorrow",
  "grammar_formula": "सर्वनाम (जो) + कर्ता (नर) + अधिकरण (दुख में) + कर्म (दुख) + निषेध-क्रिया (नहिं मानै)",
  "tokens": [
    "जो",
    "नर",
    "दुख",
    "में",
    "दुख",
    "नहिं",
    "मानै"
  ],
  "distractors": [
    "सुख",
    "रोवै"
  ],
  "correct_sentence": "जो नर दुख में दुख नहिं मानै",
  "pronunciation_hi": "जो नर दुख में दुख न-हिं मा-नै"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'बोर्ड मूल्यांकन प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार बोर्ड के 2-अंकीय प्रश्न "रसखान ने कृष्ण को चोर क्यों कहा है?" का सर्वोत्तम उत्तर चुनें:',
    'Choose the highest-scoring BSEB 2-mark answer to "Why did Raskhan call Krishna a thief?":',
    NULL, NULL,
    'कृष्ण की मोहनी छवि, मन रूपी माणिक्य और "बेमन" भाव वाला सटीक साहित्यिक उत्तर चुनें।', 'Look for the literary explanation linking Krishna beauty to stealing the jewel-like mind.',
    'रसखान के अनुसार कृष्ण ने अपनी रूप-माधुरी से भक्त का "मन-मानिक" (मन रूपी मणि) चुरा लिया है, जिससे कवि बेमन हो गए हैं — यही पूर्ण 2/2 अंक दिलाने वाला उत्तर है।', 'Explaining that Krishna stole the poet jewel-like mind (*man-manik*) leaving him captivated earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक मूल्यांकन: \"कृष्ण को चोर क्यों कहा गया है?\"",
  "scene_title_en": "BSEB Examiner Check: \"Why is Krishna called a Thief?\"",
  "prompt_hi": "नीचे दिए गए चार छात्र-उत्तरों में से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which student response strictly meets the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि कृष्ण ने ब्रज के किसानों के सोने-चाँदी के महल छिपाकर रख लिए थे।",
      "label_en": "Because Krishna hid the golden palaces of Braj farmers."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि रसखान केवल दंड-कमंडल और तीर्थयात्रा को ही चोरी मानते हैं।",
      "label_en": "Because Raskhan regards pilgrimages and rituals as theft."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि सुजान ने घनानंद का मन लेकर छटाँक भर भी नहीं दिया था।",
      "label_en": "Because Sujan took Ghananand heart without returning anything."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "रसखान के अनुसार कृष्ण की मोहनी छवि ने भक्त का \"मन-मानिक\" (मन रूपी मणि) चुरा लिया है, जिससे कवि बिना मन के होकर कृष्ण-प्रेम के फंदे में बँध गए हैं।",
      "label_en": "Per Raskhan, Krishna enchanting grace stole the poet jewel-like mind (man-manik), binding him completely in divine love."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'गुरु नानक जन्मस्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'गुरु नानक का जन्म स्थान कहाँ है, जिसे आज "ननकाना साहिब" कहा जाता है?',
    'Where was Guru Nanak born, the place now revered as Nankana Sahib?',
    $json$[{"key":"A","text_hi":"तलवंडी ग्राम (जिला लाहौर)","text_en":"Talwandi village (Lahore district)"},{"key":"B","text_hi":"अमृतसर","text_en":"Amritsar"},{"key":"C","text_hi":"पटना साहिब","text_en":"Patna Sahib"},{"key":"D","text_hi":"लुधियाना","text_en":"Ludhiana"}]$json$::jsonb, 'A',
    '1469 ई. में लाहौर जिले के एक गाँव में उनका जन्म हुआ था।', 'Born in 1469 in a village in Lahore district (now Pakistan).',
    'गुरु नानक का जन्म 1469 ई. में तलवंडी ग्राम (जिला लाहौर) में हुआ था, जो आज ननकाना साहिब कहलाता है।', 'Guru Nanak was born in 1469 at Talwandi (Lahore district), now Nankana Sahib.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'गुरु नानक वाणी विष MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'गुरु नानक के अनुसार किसके बिना वाणी विष (बिखु) के समान हो जाती है?',
    'According to Guru Nanak, without what does speech become like poison?',
    $json$[{"key":"A","text_hi":"तीर्थयात्रा के बिना","text_en":"Without pilgrimage"},{"key":"B","text_hi":"राम नाम के बिना","text_en":"Without Ram-Naam (God remembrance)"},{"key":"C","text_hi":"ज्ञान-व्याकरण के बिना","text_en":"Without grammar debates"},{"key":"D","text_hi":"दान-पुण्य के बिना","text_en":"Without charity"}]$json$::jsonb, 'B',
    'प्रथम पद का शीर्षक ही उत्तर देता है।', 'The opening title of the first hymn holds the answer.',
    '"बिखु खावै बिखु बोलै बिनु नावै निहफलु मति भ्रमना" — राम नाम के बिना वाणी विष समान हो जाती है।', 'Without sincere remembrance of Ram-Naam, food and speech become toxic.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'गुरु ग्रंथ साहिब संकलन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'गुरु नानक की रचनाओं का संकलन 1604 ई. में किस सिख गुरु ने किया?',
    'Which Sikh Guru compiled Guru Nanak compositions in 1604?',
    $json$[{"key":"A","text_hi":"गुरु गोविंद सिंह","text_en":"Guru Gobind Singh"},{"key":"B","text_hi":"गुरु तेग बहादुर","text_en":"Guru Tegh Bahadur"},{"key":"C","text_hi":"गुरु अर्जुन देव","text_en":"Guru Arjan Dev"},{"key":"D","text_hi":"गुरु अंगद देव","text_en":"Guru Angad Dev"}]$json$::jsonb, 'C',
    'वे सिखों के पाँचवें गुरु थे।', 'He was the fifth Guru of Sikhism.',
    'पाँचवें सिख गुरु अर्जुन देव ने 1604 ई. में गुरु नानक की वाणी को "गुरु ग्रंथ साहिब" में संकलित किया।', 'Guru Arjan Dev compiled Guru Nanak hymns in the Guru Granth Sahib in 1604.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'रसखान दीक्षा गुरु MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'कवि रसखान को पुष्टिमार्ग की दीक्षा किसने दी थी?',
    'Who initiated poet Raskhan into Pushtimarg devotion?',
    $json$[{"key":"A","text_hi":"सूरदास","text_en":"Surdas"},{"key":"B","text_hi":"कबीरदास","text_en":"Kabirdas"},{"key":"C","text_hi":"रामानंद","text_en":"Ramananda"},{"key":"D","text_hi":"गोस्वामी विट्ठलनाथ","text_en":"Goswami Vitthalnath"}]$json$::jsonb, 'D',
    'महाप्रभु वल्लभाचार्य के सुपुत्र व अष्टछाप के संस्थापक।', 'Son of Vallabhacharya who founded the Ashtachhap group.',
    'गोस्वामी विट्ठलनाथ ने रसखान को पुष्टिमार्ग की दीक्षा दी थी।', 'Goswami Vitthalnath initiated Raskhan into Pushtimarg.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'रसखान माली-मालिन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'कवि रसखान ने "प्रेम-वाटिका" के माली और मालिन किसे कहा है?',
    'Whom has Raskhan called the Mali and Malin of Premvatika?',
    $json$[{"key":"A","text_hi":"कृष्ण और राधा को","text_en":"Krishna and Radha"},{"key":"B","text_hi":"राम और सीता को","text_en":"Rama and Sita"},{"key":"C","text_hi":"शिव और पार्वती को","text_en":"Shiva and Parvati"},{"key":"D","text_hi":"नंद और यशोदा को","text_en":"Nanda and Yashoda"}]$json$::jsonb, 'A',
    '"प्रेम अयनि श्री राधिका, प्रेम बरन नंदनंद"।', 'Recall "Prem ayani Shri Radhika, prem baran Nandanand".',
    'रसखान ने राधा को प्रेम-वाटिका की मालिन और श्रीकृष्ण को माली कहा है।', 'Raskhan portrays Krishna and Radha as the gardener pair of love orchard.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'रसखान करील कुंज MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'रसखान "करील के कुंजन ऊपर" क्या न्यौछावर करना चाहते हैं?',
    'What does Raskhan wish to sacrifice over the thorny kareel groves of Braj?',
    $json$[{"key":"A","text_hi":"अपनी कविताएँ","text_en":"His poems"},{"key":"B","text_hi":"करोड़ों सोने-चाँदी के महल (कलधौत के धाम)","text_en":"Crores of golden palaces (Kaldhaut ke dham)"},{"key":"C","text_hi":"गंगा-यमुना का जल","text_en":"Waters of Ganga and Yamuna"},{"key":"D","text_hi":"मथुरा के बाजार","text_en":"Markets of Mathura"}]$json$::jsonb, 'B',
    'सवैये की अंतिम पंक्ति "कोटिक हू कलधौत के धाम..." याद करें।', 'Recall the closing Savaiya line "Kotik hu kaldhaut ke dham...".',
    'कवि रसखान ब्रज की काँटेदार करील की झाड़ियों पर करोड़ों स्वर्ण-रजत महल (कलधौत के धाम) वार देते हैं।', 'Raskhan offers crores of golden palaces for the kareel groves of Braj.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'घनानंद काव्यधारा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"प्रेम की पीर" के कवि घनानंद रीतिकाल की किस काव्यधारा के प्रतिनिधि हैं?',
    'Ghananand, poet of love-pain, represents which poetic stream of Ritikal?',
    $json$[{"key":"A","text_hi":"रीतिबद्ध काव्यधारा","text_en":"Ritibaddha stream"},{"key":"B","text_hi":"रीतिसिद्ध काव्यधारा","text_en":"Ritisiddha stream"},{"key":"C","text_hi":"रीतिमुक्त काव्यधारा","text_en":"Ritimukta stream"},{"key":"D","text_hi":"प्रगतिवादी काव्यधारा","text_en":"Progressive stream"}]$json$::jsonb, 'C',
    'वे शास्त्रीय बंधनों से पूरी तरह स्वतंत्र होकर लिखते थे।', 'He composed freely outside rigid classical conventions.',
    'घनानंद रीतिकाल की रीतिमुक्त काव्यधारा के सिरमौर कवि हैं और "प्रेम की पीर" के कवि कहलाते हैं।', 'Ghananand is the foremost poet of the Ritimukta stream.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'घनानंद पर्जन्य MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2022',
    'घनानंद के द्वितीय सवैये में "पर्जन्य" शब्द का प्रयोग किसके लिए हुआ है?',
    'In Ghananand second Savaiya, who is addressed as "Parjanya"?',
    $json$[{"key":"A","text_hi":"पवन (हवा)","text_en":"Wind"},{"key":"B","text_hi":"समुद्र","text_en":"Ocean"},{"key":"C","text_hi":"पक्षी","text_en":"Bird"},{"key":"D","text_hi":"बादल (मेघ)","text_en":"Cloud (Megh)"}]$json$::jsonb, 'D',
    'जो दूसरों के हित (परकाजहिं) के लिए देह धारण कर वर्षा करता है।', 'The entity that assumes form purely to shower rain for others.',
    'पर्जन्य का अर्थ "बादल" है, जिससे कवि अपने आँसुओं को सुजान के आँगन में बरसाने की प्रार्थना करते हैं।', 'Parjanya denotes the benevolent rain-cloud.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'Exam Pool: गुरु नानक लीन उपमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'गुरु नानक गोविंद (परमात्मा) में किस प्रकार लीन हो गए हैं?',
    'In what manner does Guru Nanak say he has merged into Govinda?',
    $json$[{"key":"A","text_hi":"जैसे पानी में पानी मिल जाता है","text_en":"Just as water merges into water"},{"key":"B","text_hi":"जैसे फूल में काँटा रहता है","text_en":"As a thorn stays with a flower"},{"key":"C","text_hi":"जैसे आकाश में तारे चमकते हैं","text_en":"As stars shine in the sky"},{"key":"D","text_hi":"जैसे पत्थर पहाड़ से जुड़ता है","text_en":"As stone joins a mountain"}]$json$::jsonb, 'A',
    'द्वितीय पद की अंतिम पंक्ति का उपमा उदाहरण स्मरण करें।', 'Recall the closing simile of the second hymn.',
    '"नानक लीन भयो गोविंद सों ज्यों पानी सँग पानी" — जल में जल के विलय के समान।', 'Guru Nanak merges into the Divine just as water blends with water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'Exam Pool: रसखान लकुटी-कामरिया', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'रसखान कृष्ण की लाठी और कंबल (लकुटी अरु कामरिया) पर क्या त्यागने को तैयार हैं?',
    'What is Raskhan ready to renounce for Krishna stick and blanket?',
    $json$[{"key":"A","text_hi":"केवल दिल्ली की सल्तनत","text_en":"Only the Delhi sultanate"},{"key":"B","text_hi":"तीनों लोकों का राज्य","text_en":"Sovereignty of all three worlds"},{"key":"C","text_hi":"केवल मथुरा नगरी","text_en":"Only Mathura city"},{"key":"D","text_hi":"केवल राजदरबार की पदवी","text_en":"Only court honours"}]$json$::jsonb, 'B',
    '"या लकुटी अरु कामरिया पर राज तिहूँ पुर की तजि डारौं"।', 'Recall "raj tihun pur ki taji daron".',
    'रसखान श्रीकृष्ण की लाठी और कंबल के लिए तीनों लोकों का राज्य (राज तिहूँ पुर) त्यागने को तत्पर हैं।', 'He gladly renounces the kingdom of all three worlds.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'Exam Pool: घनानंद ऐतिहासिक तथ्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2021',
    'घनानंद किस मुगल बादशाह के यहाँ "मीर मुंशी" का काम करते थे?',
    'Ghananand served as Mir Munshi in the court of which Mughal emperor?',
    $json$[{"key":"A","text_hi":"अकबर","text_en":"Akbar"},{"key":"B","text_hi":"शाहजहाँ","text_en":"Shah Jahan"},{"key":"C","text_hi":"मुहम्मद शाह रंगीले","text_en":"Muhammad Shah Rangeela"},{"key":"D","text_hi":"बहादुर शाह ज़फर","text_en":"Bahadur Shah Zafar"}]$json$::jsonb, 'C',
    '1739 में नादिरशाह के आक्रमण के समय दिल्ली के बादशाह।', 'The emperor reigning during Nadir Shah 1739 invasion.',
    'घनानंद मुगल बादशाह मुहम्मद शाह रंगीले के दरबार में मीर मुंशी थे और 1739 में नादिरशाह के सैनिकों द्वारा मारे गए।', 'Ghananand was Mir Munshi under Muhammad Shah Rangeela.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'Exam Pool: घनानंद श्लेष विश्लेषण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"तुम कौन धौं पाटी पढ़े हौ लला, मन लेहु पै देहु छटाँक नहीं" — इस पंक्ति में कवि का क्या भाव प्रकट हुआ है?',
    'What sentiment does Ghananand express in "man lehu pai dehu chhatank nahin"?',
    $json$[{"key":"A","text_hi":"व्यापारिक लेन-देन की प्रशंसा","text_en":"Praise of commercial trading"},{"key":"B","text_hi":"बाह्य कर्मकांड का समर्थन","text_en":"Support for external rituals"},{"key":"C","text_hi":"युद्ध के लिए आह्वान","text_en":"A call to battle"},{"key":"D","text_hi":"संपूर्ण प्रेम-समर्पण के बदले प्रेयसी की निष्ठुरता का मार्मिक उलाहना","text_en":"Poignant reproach for receiving nothing in return for total love"}]$json$::jsonb, 'D',
    '"मन" (हृदय/40 सेर) देकर भी "छटाँक" भर प्रेम न मिलने की पीड़ा।', 'Giving the entire heart (man) yet getting not even a tiny ounce (chhatank) back.',
    'घनानंद व्यंग्यात्मक उलाहना देते हैं कि सुजान उनका पूरा मन (हृदय) ले लेती हैं, पर बदले में तनिक भी स्नेह नहीं देतीं।', 'The line voices poignant complaint over unrequited total devotion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'कवि घनानंद प्रेम-मार्ग को "अति सूधो" क्यों कहते हैं? स्पष्ट करें।',
    'Why does poet Ghananand call the path of love "ati sudho" (utterly straight)? Explain.',
    NULL, NULL,
    'छल-कपट का अभाव और निश्छल समर्पण — इन दो बिंदुओं को स्पष्ट करें।', 'Highlight absence of cunning and need for selfless surrender.',
    NULL, NULL,
    'रीतिमुक्त कवि **घनानंद** प्रेम-मार्ग को **अति सूधो (अत्यंत सीधा और सरल)** इसलिए कहते हैं क्योंकि इसमें तनिक भी चतुराई (**नेकु सयानप**), छल-कपट या टेढ़ापन (**बाँक**) नहीं चलता। इस मार्ग पर केवल वे सच्चे प्रेमी निडर होकर चल सकते हैं जो अपना अहंकार (**आपनपौ**) त्यागकर निश्छल समर्पण करते हैं; कपटी और स्वार्थी लोग यहाँ झिझकते हैं।', 'Ritimukta poet **Ghananand** calls the path of love **utterly straight (ati sudho)** because it admits no cleverness, deceit, or crookedness. Only selfless lovers who shed ego (*apanpau*) walk it fearlessly, whereas cunning people hesitate.',
    $json$[{"cue_hi":"नेकु सयानप बाँक नहीं (छल-चतुराई वर्जित)","cue_en":"Zero cunning or deceit"},{"cue_hi":"अहंकार (आपनपौ) त्यागकर सच्चा समर्पण","cue_en":"Egoless, sincere surrender"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रेम-मार्ग में छल-कपट व चतुराई के अभाव का उल्लेख","criterion_en":"States absence of deceit and crookedness in true love"},{"step_no":2,"marks":1,"criterion_hi":"अहंकार-त्याग और निश्छल समर्पण का स्पष्टीकरण","criterion_en":"Explains egoless surrender of true lovers vs hesitant deceivers"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0008-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch8', 'दीर्घ उत्तरीय / तुलनात्मक व्याख्या (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'गुरु नानक के निर्गुण भक्ति-दर्शन और रसखान की सगुण कृष्णभक्ति की प्रमुख विशेषताओं की तुलना करते हुए पाठ के आधार पर समीक्षा कीजिए।',
    'Compare and evaluate the key features of Guru Nanak Nirguna Bhakti and Raskhan Saguna Krishna Bhakti based on the prescribed poems.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: (1) ईश्वर का स्वरूप, (2) भक्ति का माध्यम, (3) प्रमुख प्रतीक/उपमाएँ, (4) साझा मानवतावादी संदेश।', 'Structure in 4 clear steps: view of Divine, mode of devotion, poetic symbols, and shared humanist essence.',
    NULL, NULL,
    '**गोधूलि भाग-2** के काव्य खण्ड में गुरु नानक और रसखान भारतीय भक्ति परंपरा की दो पावन धाराओं के प्रतिनिधि हैं:

1. **ईश्वर का स्वरूप:** **गुरु नानक** निर्गुण निराकार ब्रह्म के उपासक हैं, जो समदर्शी मनुष्य के हृदय (**घट**) में बसता है। इसके विपरीत **रसखान** सगुण साकार श्रीकृष्ण और राधा की मोहनी छवि पर मुग्ध हैं।
2. **भक्ति का माध्यम:** नानक बाह्य कर्मकांड (भस्म, जटा, दंड-कमंडल) का खंडन कर **राम-नाम स्मरण**, गुरु-कृपा और सुख-दुख में समभाव पर बल देते हैं। रसखान अनन्य प्रेम-समर्पण से ब्रज के वन, बाग, तालाब और गाय चराने में ही परम आनंद पाते हैं।
3. **प्रमुख काव्य-प्रतीक:** नानक *"कंचन माटी जानै"* और *"ज्यों पानी सँग पानी"* जैसी दार्शनिक उपमाएँ देते हैं, जबकि रसखान राधा-कृष्ण को **माली-मालिन**, कृष्ण को **चितचोर** और करील कुंजों पर **कलधौत के धाम** न्यौछावर करते हैं।
4. **निष्कर्ष (साझा संदेश):** दोनों कवियों की धाराएँ भिन्न होते हुए भी लक्ष्य एक है — सांसारिक लोभ-मोह और अहंकार को त्यागकर सच्चे हृदय से परमात्मा में लीन हो जाना।', 'In *Godhuli Part-2*, Guru Nanak and Raskhan represent two complementary pillars of Indian Bhakti:

1. **Concept of the Divine:** Guru Nanak worships the formless **Nirguna Brahman** dwelling within an equanimous heart, whereas Raskhan adores the **Saguna** beauty of Radha and Krishna.
2. **Path of Devotion:** Nanak critiques rituals and stresses *Ram-Naam*, Guru grace, and inner balance. Raskhan expresses total emotional surrender to Braj, its cows, and Krishna humble stick and blanket.
3. **Poetic Imagery:** Nanak uses philosophical similes (*water merging in water*, *gold as clay*); Raskhan crafts lush Braj metaphors (*Mali-Malin*, *Chitachor*, *Kaldhaut palaces*).
4. **Shared Essence:** Both transcend greed, sectarianism, and ego to achieve pure union with the Divine.',
    $json$[{"cue_hi":"नानक: निर्गुण ब्रह्म, बाह्याडंबर विरोध, समदर्शिता","cue_en":"Nanak: Nirguna, anti-ritual, equanimity"},{"cue_hi":"रसखान: सगुण राधा-कृष्ण, ब्रजभूमि त्याग-तुला","cue_en":"Raskhan: Saguna Radha-Krishna, Braj devotion"},{"cue_hi":"काव्य-प्रतीक: पानी सँग पानी बनाम करील कुंज","cue_en":"Imagery: water-in-water vs Kareel groves"},{"cue_hi":"साझा लक्ष्य: अहंकार व लोभ त्यागकर सच्ची भक्ति","cue_en":"Shared goal: egoless, pure devotion"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"निर्गुण व सगुण भक्ति धारा का सटीक परिचय","criterion_en":"Accurately introduces Nirguna and Saguna streams"},{"step_no":2,"marks":1.5,"criterion_hi":"गुरु नानक के पदों से प्रमाण (बाह्याडंबर विरोध व समदर्शिता)","criterion_en":"Cites Guru Nanak hymns on anti-ritualism and equanimity"},{"step_no":3,"marks":1.5,"criterion_hi":"रसखान के पदों से प्रमाण (माली-मालिन व ब्रज पर स्वर्ण महल त्याग)","criterion_en":"Cites Raskhan metaphors and Braj surrender"},{"step_no":4,"marks":1,"criterion_hi":"तुलनात्मक निष्कर्ष व शुद्ध साहित्यिक भाषा","criterion_en":"Provides balanced synthesis and clear language"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-10-MIL-HI-CH9 — Kavya Khand Part 2 — Premghan, Sumitranandan Pant & Ramdhari Singh Dinkar
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड भाग-2 (प्रेमघन, पंत, दिनकर)",
  "title_en": "30-Second Mindmap: Kavya Khand Part 2 (Premghan, Pant, Dinkar)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-root",
    "label_hi": "काव्य खण्ड भाग-2",
    "label_en": "Kavya Khand Part 2",
    "subtitle_hi": "गोधूलि भाग-2 · पाठ 4–6 · राष्ट्रीय चेतना व गणतंत्र",
    "subtitle_en": "Godhuli Part-2 · Poems 4–6 · Patriotism & Democracy"
  },
  "branches": [
    {
      "id": "hin9-b1",
      "label_hi": "1. प्रेमघन — स्वदेशी (दोहे)",
      "label_en": "1. Premghan — Swadeshi",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-b1a",
          "label_hi": "1855–1922 (मिर्जापुर); भारतेंदु युग; आनंद कादंबिनी व नागरी नीरद पत्रिकाएँ",
          "label_en": "1855–1922 (Mirzapur); Bharatendu Era; Anand Kadambini journal"
        },
        {
          "id": "hin9-b1b",
          "label_hi": "विदेशी वेशभूषा, अंग्रेजी भाषा व डफाली (चापलूसी) प्रवृत्ति पर तीखा व्यंग्य",
          "label_en": "Sharp satire on foreign habits, English obsession & flattery"
        }
      ]
    },
    {
      "id": "hin9-b2",
      "label_hi": "2. सुमित्रानंदन पंत — भारतमाता",
      "label_en": "2. Sumitranandan Pant — Bharatmata",
      "color": "#059669",
      "children": [
        {
          "id": "hin9-b2a",
          "label_hi": "1900–1977 (कौसानी); प्रकृति के सुकुमार कवि; ग्राम्या संग्रह; चिदंबरा पर ज्ञानपीठ",
          "label_en": "1900–1977 (Kausani); Poet of Nature; from Gramya; Jnanpith for Chidambara"
        },
        {
          "id": "hin9-b2b",
          "label_hi": "भारतमाता ग्रामवासिनी, तीस कोटि संतान, गंगा-यमुना आँसू जल, अहिंसा का अमृत",
          "label_en": "Village-dwelling Mother India, 30 crore children, ahimsa nectar"
        }
      ]
    },
    {
      "id": "hin9-b3",
      "label_hi": "3. दिनकर — जनतंत्र का जन्म",
      "label_en": "3. Dinkar — Birth of Democracy",
      "color": "#D97706",
      "children": [
        {
          "id": "hin9-b3a",
          "label_hi": "1908–1974 (सिमरिया, बेगूसराय, बिहार); राष्ट्रकवि; उर्वशी (ज्ञानपीठ), संस्कृति के चार अध्याय",
          "label_en": "1908–1974 (Simaria, Begusarai, Bihar); Rashtrakavi; Urvashi Jnanpith"
        },
        {
          "id": "hin9-b3b",
          "label_hi": "सिंहासन खाली करो कि जनता आती है; खेतों-खलिहानों व सड़कों पर असली देवता",
          "label_en": "Vacate the throne, the people arrive; true gods are farmers & workers"
        }
      ]
    },
    {
      "id": "hin9-b4",
      "label_hi": "4. BSEB बिहार गौरव व PYQ सूत्र",
      "label_en": "4. BSEB Bihar Pride & PYQ Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin9-b4a",
          "label_hi": "पंत: तीस कोटि संतान (पराधीन भारत) | दिनकर: तैंतीस कोटि जनता (1950 गणतंत्र)",
          "label_en": "Pant: 30 crore (colonial era) | Dinkar: 33 crore (1950 Republic)"
        },
        {
          "id": "hin9-b4b",
          "label_hi": "फावड़े और हल = राजदंड; डफाली = झूठी प्रशंसा करने वाले चापलूस",
          "label_en": "Spade & plough = royal sceptre; Dafali = sycophants"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-sec1",
    "order": 1,
    "heading_hi": "1. राष्ट्रीय जागरण के तीन युग: भारतेंदु युग से भारतीय गणतंत्र तक",
    "heading_en": "1. Three Eras of National Awakening: From Bharatendu Era to the Republic",
    "analogy_hi": "भारत की आज़ादी की कहानी को तीन दृश्यों वाली फिल्म समझिए — दृश्य 1 में **प्रेमघन** लोगों को जगाते हैं कि अपनी भाषा और संस्कृति मत भूलो; दृश्य 2 में **पंत** गाँवों में रहने वाली उदास भारतमाता के आँसू दिखाते हैं; और दृश्य 3 में बिहार के लाल **दिनकर** 26 जनवरी 1950 को शंखनाद करते हैं — *\"सिंहासन खाली करो कि जनता आती है!\"*",
    "analogy_en": "Picture India freedom journey in three acts: **Premghan** warns against cultural slavery, **Pant** portrays the silent pain of rural Mother India under colonial rule, and Bihar own **Dinkar** heralds the 1950 Republic where ordinary farmers and labourers claim the crown.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "प्रेमघन, पंत और दिनकर — साहित्यिक व ऐतिहासिक समयरेखा",
      "title_en": "Literary & Historical Timeline: Premghan, Pant & Dinkar",
      "events": [
        {
          "year": "1855",
          "title_hi": "प्रेमघन का जन्म (मिर्जापुर, उ.प्र.)",
          "title_en": "Birth of Premghan (Mirzapur, UP)",
          "detail_hi": "भारतेंदु युग के अग्रणी कवि; 1874 में रसिक समाज की स्थापना, आनंद कादंबिनी का संपादन।",
          "detail_en": "Pioneer of Bharatendu Era; founded Rasik Samaj (1874) and edited Anand Kadambini."
        },
        {
          "year": "1900",
          "title_hi": "सुमित्रानंदन पंत का जन्म (कौसानी, उत्तरांचल)",
          "title_en": "Birth of Sumitranandan Pant (Kausani)",
          "detail_hi": "छायावाद के स्तंभ व प्रकृति के सुकुमार कवि; ग्राम्या में भारतमाता संकलित, चिदंबरा पर ज्ञानपीठ।",
          "detail_en": "Chhayavad pillar; Bharatmata from Gramya; Jnanpith awardee for Chidambara."
        },
        {
          "year": "1908",
          "title_hi": "रामधारी सिंह दिनकर का जन्म (सिमरिया, बेगूसराय, बिहार)",
          "title_en": "Birth of Ramdhari Singh Dinkar (Simaria, Begusarai, Bihar)",
          "detail_hi": "बिहार की माटी के राष्ट्रकवि; उर्वशी पर ज्ञानपीठ (1972) और संस्कृति के चार अध्याय पर साहित्य अकादमी।",
          "detail_en": "Bihar own Rashtrakavi; Jnanpith for Urvashi and Sahitya Akademi for Sanskriti ke Char Adhyay.",
          "highlight": true
        },
        {
          "year": "1950",
          "title_hi": "गणतंत्र दिवस व \"जनतंत्र का जन्म\"",
          "title_en": "Republic Day & \"Jantantra Ka Janma\"",
          "detail_hi": "26 जनवरी 1950 को दिनकर ने तैंतीस करोड़ भारतीय जनता के राज्याभिषेक का ऐतिहासिक उद्घोष किया।",
          "detail_en": "Dinkar celebrated the crowning of 33 crore citizens on 26 January 1950.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### तीनों कवियों के महत्वपूर्ण बिहार बोर्ड तथ्य\n- **बदरीनारायण चौधरी 'प्रेमघन' (1855–1922):** जन्म मिर्जापुर (उ.प्र.)। **रसिक समाज** (1874) की स्थापना। **आनंद कादंबिनी** (मासिक) और **नागरी नीरद** (साप्ताहिक) का संपादन। प्रसिद्ध नाटक: **भारत सौभाग्य, प्रयाग रामागमन**। कविता *स्वदेशी* **प्रेमघन सर्वस्व** से संकलित है।\n- **सुमित्रानंदन पंत (1900–1977):** जन्म कौसानी (अल्मोड़ा)। माता सरस्वती देवी, पिता गंगादत्त पंत। **पल्लव, वीणा, गुंजन, युगांत, ग्राम्या, लोकायतन, चिदंबरा**। *भारतमाता* कविता **ग्राम्या** संग्रह से ली गई है।\n- **रामधारी सिंह 'दिनकर' (1908–1974):** जन्म 23 सितंबर 1908 को **सिमरिया (बेगूसराय, बिहार)** में। माता मनरूप देवी, पिता रवि सिंह। **भागलपुर विश्वविद्यालय** के उपकुलपति तथा राज्यसभा सांसद रहे। प्रमुख कृतियाँ: **रेणुका, हुंकार, कुरुक्षेत्र, रश्मिरथी, उर्वशी, परशुराम की प्रतीक्षा**।",
    "concept_md_en": "### Key BSEB Facts on the Three Poets\n- **Premghan (1855–1922):** Bharatendu-era satirist from Mirzapur; edited *Anand Kadambini* and *Nagari Nirad*; *Swadeshi* is drawn from *Premghan Sarvasva*.\n- **Sumitranandan Pant (1900–1977):** Born in Kausani; Jnanpith winner (*Chidambara*); *Bharatmata* is taken from his realistic collection *Gramya*.\n- **Ramdhari Singh Dinkar (1908–1974):** Born in Simaria, Begusarai (Bihar); Vice-Chancellor of Bhagalpur University & MP; won Jnanpith (*Urvashi*) and Sahitya Akademi (*Sanskriti ke Char Adhyay*).",
    "exam_tip_hi": "यह अंतर हर साल OMR में पूछा जाता है: पंत की भारतमाता में **तीस कोटि** (30 करोड़) संतान हैं, जबकि दिनकर के जनतंत्र का जन्म में **तैंतीस कोटि** (33 करोड़) जनता का उल्लेख है!",
    "exam_tip_en": "Frequent OMR trap: Pant mentions **30 crore (tees koti)** children in *Bharatmata*, whereas Dinkar cites **33 crore (taintees koti)** citizens in *Jantantra Ka Janma*!",
    "glossary_terms": [
      {
        "term_hi": "भारतेंदु युग",
        "term_en": "Bharatendu Era",
        "pronunciation_hi": "भा-र-तें-दु युग",
        "definition_hi": "आधुनिक हिंदी साहित्य का प्रथम नवजागरण काल (1850–1900), जिसमें स्वदेशी व देशभक्ति की चेतना जागी।",
        "definition_en": "First renaissance period of modern Hindi literature fostering swadeshi and patriotism."
      },
      {
        "term_hi": "राष्ट्रकवि",
        "term_en": "Rashtrakavi",
        "pronunciation_hi": "राष्-ट्र-क-वि",
        "definition_hi": "राष्ट्रीय गौरव, स्वाधीनता और जन-जागरण के ओजस्वी गायक (रामधारी सिंह दिनकर की उपाधि)।",
        "definition_en": "National Poet — honorific celebrating Dinkar spirited patriotic voice."
      }
    ],
    "quick_check": {
      "q_hi": "राष्ट्रकवि रामधारी सिंह दिनकर का जन्म बिहार के किस गाँव और जिले में हुआ था?",
      "q_en": "In which village and district of Bihar was Rashtrakavi Dinkar born?",
      "answer_hi": "23 सितंबर 1908 को **सिमरिया गाँव, बेगूसराय जिला (बिहार)** में।",
      "answer_en": "On 23 September 1908 in **Simaria village, Begusarai district, Bihar**."
    }
  },
  {
    "id": "hin9-sec2",
    "order": 2,
    "heading_hi": "2. प्रेमघन — \"स्वदेशी\": सांस्कृतिक गुलामी और चापलूसी पर तीखा प्रहार",
    "heading_en": "2. Premghan — \"Swadeshi\": Sharp Satire on Cultural Slavery",
    "analogy_hi": "अगर कोई विद्यार्थी अपने ही घर के स्वादिष्ट सत्तू-लिट्टी और मातृभाषा हिंदी पर शर्म करे और नकली अंग्रेजी अंदाज़ में बोले, तो समाज को कैसा लगेगा? **प्रेमघन** ने 100 वर्ष पहले यही व्यंग्य **स्वदेशी** के 10 दोहों में लिखा कि विदेशी वस्तु, वेशभूषा और भाषा की अंधी नकल ने भारतीयों से उनकी पहचान छीन ली है।",
    "analogy_en": "When people feel ashamed of their own mother tongue, attire, and products while blindly imitating foreign ways, a nation loses its soul — the exact target of Premghan 10 witty couplets in *Swadeshi*.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "प्रेमघन के \"स्वदेशी\" में सांस्कृतिक पराधीनता के 4 लक्षण",
      "title_en": "Four Symptoms of Cultural Aping in Premghan \"Swadeshi\"",
      "direction": "LR",
      "steps": [
        {
          "id": "sw1",
          "label_hi": "विदेशी वस्तु व वेशभूषा",
          "label_en": "Foreign Goods & Dress",
          "detail_hi": "सबै बिदेसी वस्तु नर, भारतीयता गायब",
          "detail_en": "Indianness vanished from dress and habits",
          "accent": "amber"
        },
        {
          "id": "sw2",
          "label_hi": "भाषा व पहचान संकट",
          "label_en": "Language Crisis",
          "detail_hi": "अंग्रेजी पढ़कर विदेशी बुद्धि; हिंदू-मुस्लिम-क्रिस्तान पहचान कठिन",
          "detail_en": "Foreign mindset via English; identity blurred",
          "accent": "indigo"
        },
        {
          "id": "sw3",
          "label_hi": "नेताओं की असमर्थता",
          "label_en": "Helpless Leaders",
          "detail_hi": "जिनसे अपनी ढीली धोती नहीं सँभलती, वे देश क्या सँभालेंगे",
          "detail_en": "Leaders unable to manage their own dhoti",
          "accent": "emerald"
        },
        {
          "id": "sw4",
          "label_hi": "डफाली (दास-वृत्ति)",
          "label_en": "Sycophant Culture",
          "detail_hi": "चारों वर्णों में झूठी प्रशंसा व खुशामद की होड़",
          "detail_en": "False flattery like hired drum-beaters",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "sw1",
          "to": "sw2",
          "label_hi": "मानसिकता",
          "label_en": "Mindset"
        },
        {
          "from": "sw2",
          "to": "sw3",
          "label_hi": "नेतृत्व व्यंग्य",
          "label_en": "Satire"
        },
        {
          "from": "sw3",
          "to": "sw4",
          "label_hi": "दास वृत्ति",
          "label_en": "Servility"
        }
      ]
    },
    "concept_md_hi": "### \"स्वदेशी\" के दोहों का मर्म\n- **भारतीयता का लोप:** आज भारत के लोगों की चाल-ढाल, रीति-रिवाज़, वेशभूषा और सामान सब विदेशी हो चुके हैं। भारतीय मनुष्य को देखकर पहचानना कठिन है कि वह हिंदू है, मुसलमान है या क्रिस्तान।\n- **अंग्रेजी का अंधानुकरण:** *\"पढ़ि विद्या परदेस की, बुद्धि बिदेसी पाय\"* — अंग्रेजी शिक्षा और विदेशी साहित्य पढ़कर लोग अपने ही देश की भाषा और हिंदुस्तानी नाम सुनकर संकोच करने लगे हैं। बाजारों में विदेशी माल (**अंग्रेजी माल**) भरा पड़ा है।\n- **नेताओं पर व्यंग्य:** *\"जिनसों संभल सकत नहिं तन की धोती ढीली-ढाली, देस प्रबंध करिहैं वे यह कैसी खाम खयाली!\"* — जो नेता अपनी स्वदेशी धोती तक नहीं सँभाल सकते, वे देश का कुशल प्रबंधन कैसे करेंगे?\n- **डफाली (चापलूस) प्रवृत्ति:** चारों वर्णों के लोग **दास वृत्ति** (नौकरी और गुलामी) के पीछे भागते हुए अंग्रेजों की झूठी प्रशंसा कर **डफाली** (डफली बजाकर गुणगान करने वाले) बन गए हैं।",
    "concept_md_en": "### Essence of Premghan \"Swadeshi\"\n- **Loss of Identity:** Foreign goods, fashion, and manners dominate Indian towns so heavily that native identity has faded.\n- **Blind Anglicization:** People feel embarrassed by the word *Hindustani* and fill markets with imported British wares.\n- **Political Satire:** Premghan mocks leaders who cannot even handle their own loose dhoti yet dream of governing the country.\n- **Dafali Mentality:** Chasing colonial jobs (*das-vritti*), people flatter rulers like hired drum-players (*dafali*).",
    "exam_tip_hi": "BSEB PYQ (2020, 2023): **कवि ने \"डफाली\" किसे कहा है और क्यों?** उत्तर — विदेशी शासकों की झूठी प्रशंसा व खुशामद करने वाले दास-वृत्ति के भारतीयों को डफाली कहा है।",
    "exam_tip_en": "BSEB PYQ: **Dafali** refers to servile Indians who flatter foreign rulers with false praise to gain favours.",
    "glossary_terms": [
      {
        "term_hi": "डफाली",
        "term_en": "Dafali",
        "pronunciation_hi": "ड-फा-ली",
        "definition_hi": "बाजा बजाकर झूठी प्रशंसा व चापलूसी करने वाला व्यक्ति।",
        "definition_en": "Flatterer / sycophant compared to a hired drum-beater."
      },
      {
        "term_hi": "खाम खयाली",
        "term_en": "Kham Khayali",
        "pronunciation_hi": "खाम ख-या-ली",
        "definition_hi": "कोरी कल्पना या व्यर्थ का दिवास्वप्न।",
        "definition_en": "Empty daydream or unrealistic illusion."
      }
    ],
    "quick_check": {
      "q_hi": "प्रेमघन की कविता \"स्वदेशी\" किस छंद में और किस ग्रंथ से संकलित है?",
      "q_en": "In which metre is \"Swadeshi\" written and from which collection is it drawn?",
      "answer_hi": "यह **दोहा छंद** में है और **प्रेमघन सर्वस्व** से संकलित है।",
      "answer_en": "It is composed in **Doha** metre and compiled from **Premghan Sarvasva**."
    }
  },
  {
    "id": "hin9-sec3",
    "order": 3,
    "heading_hi": "3. सुमित्रानंदन पंत — \"भारतमाता\": ग्रामवासिनी का दुःख और अहिंसा का अमृत",
    "heading_en": "3. Sumitranandan Pant — \"Bharatmata\": Rural Sorrow & Nectar of Ahimsa",
    "analogy_hi": "बिहार की असली आत्मा आज भी उसके खेतों, खलिहानों और गाँवों में बसती है। गुलामी के दिनों में जब किसानों के खेतों में सुनहरी फसल उगती थी, तब भी अंग्रेजों के लगान और शोषण के कारण किसान भूखे रहते थे — **पंत** ने इसी सच्चाई को **ग्रामवासिनी भारतमाता** के मर्मस्पर्शी चित्र में उतारा है।",
    "analogy_en": "India true heart beats in its villages. Pant paints colonial Mother India not as a bejewelled queen, but as a dusty, tear-stained village mother whose golden harvest is trampled under foreign exploitation.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "\"भारतमाता\" कविता के प्रमुख बिंब और उनका गूढ़ अर्थ",
      "title_en": "Key Poetic Images & Symbolic Meanings in \"Bharatmata\"",
      "headers_hi": [
        "कविता का बिंब / पंक्ति",
        "प्रतीकात्मक व यथार्थ अर्थ"
      ],
      "headers_en": [
        "Poetic Image / Phrase",
        "Symbolic & Realistic Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारतमाता ग्रामवासिनी, धूल भरा मैला-सा आँचल",
            "भारत की अधिकांश आबादी गाँवों में बसती है; गरीबी व शोषण से आँचल मैला है।"
          ],
          "cells_en": [
            "Village-dwelling mother with dusty, soiled sari hem",
            "India lives in villages impoverished by colonial exploitation."
          ]
        },
        {
          "cells_hi": [
            "गंगा-यमुना में आँसू जल, मिट्टी की प्रतिमा उदासिनी",
            "पावन नदियाँ मानो भारतमाता की पीड़ा के आँसू हैं; वह मौन व उदास है।"
          ],
          "cells_en": [
            "Ganga-Yamuna as tear-streams, sad clay statue",
            "Sacred rivers mirror her grief; she stands mournful like earthen clay."
          ]
        },
        {
          "cells_hi": [
            "तीस कोटि संतान नग्न तन, अर्ध क्षुधित, शोषित",
            "गुलाम भारत के 30 करोड़ लोग गरीबी, भुखमरी, अशिक्षा व शोषण के शिकार हैं।"
          ],
          "cells_en": [
            "Thirty crore children half-fed and exploited",
            "300 million Indians suffering hunger, poverty, and illiteracy under British rule."
          ]
        },
        {
          "cells_hi": [
            "स्वर्ण शस्य पर पदतल लुंठित, राहु ग्रसित शरदेन्दु हासिनी",
            "सुनहरी फसलों पर विदेशी पैर हैं; चाँद-सी मुस्कान पर पराधीनता का ग्रहण है।"
          ],
          "cells_en": [
            "Golden crops trampled; autumn moon eclipsed by Rahu",
            "Rich crops looted; her radiant freedom eclipsed by colonial Rahu."
          ]
        },
        {
          "cells_hi": [
            "गीता प्रकाशिनी, अहिंसा स्तन्य सुधोपम",
            "गांधीजी के सत्य-अहिंसा रूपी अमृत दूध से भारतमाता विश्व का भय व अंधकार हरती है।"
          ],
          "cells_en": [
            "Illuminator of Gita, nectar milk of Ahimsa",
            "Through Gandhi non-violence, she dispels fear and ignorance across the world."
          ]
        }
      ]
    },
    "concept_md_hi": "### \"भारतमाता\" के दो आयाम: पराधीनता की पीड़ा और आध्यात्मिक जागरण\n- **यथार्थवादी करुण चित्र (भाग 1–3):** छायावाद से प्रगतिशील यथार्थ की ओर बढ़ते हुए पंत ने भारतमाता को **ग्रामवासिनी** कहा है। उसका हरा-भरा आँचल धूल से मैला है। वह **अपने ही घर में प्रवासिनी** (विदेशी जैसी पराई) बन गई है। उसके **तीस कोटि (30 करोड़)** संतानें अधभूखी (**अर्ध क्षुधित**), निर्वस्त्र, निरस्त्र, मूढ़ व अशिक्षित हैं और वृक्षों के नीचे (तरुतल) निवास करने को विवश हैं।\n- **प्रकृति-बिंब:** उसकी भौंहें चिंता से तनी हैं, आँखें नीची और आँसुओं के वाष्प से भरी हैं, तथा शरद पूर्णिमा के चाँद जैसी मुस्कान को **पराधीनता रूपी राहु** ने ग्रस लिया है (**राहु ग्रसित शरदेन्दु हासिनी**)।\n- **आशावादी निष्कर्ष (भाग 4–5):** फिर भी भारतमाता का तप-संयम सफल हो रहा है। गीता का संदेश देने वाली यह **जग जननी** अपने पुत्रों (महात्मा गांधी आदि) के माध्यम से **अहिंसा रूपी अमृत-दूध** पिलाकर संसार का भय, अंधकार और भ्रम दूर कर रही है।",
    "concept_md_en": "### Two Dimensions of Pant \"Bharatmata\"\n- **Colonial Realism:** Moving from romanticism to social realism in *Gramya*, Pant depicts Mother India as a foreigner in her own home (*apne ghar mein pravasini*), her 30 crore children half-starved, unarmed, and humiliated under colonial rule, like an autumn moon swallowed by eclipse (*Rahu grasit*).\n- **Moral Renewal:** Yet her austerity bears fruit: illuminating the wisdom of the Gita and nursing humanity with the nectar of **Ahimsa (non-violence)**, she dispels global fear and darkness.",
    "exam_tip_hi": "सबसे अधिक पूछा गया प्रश्न: **भारतमाता अपने ही घर में प्रवासिनी क्यों बनी हुई है?** उत्तर — ब्रिटिश पराधीनता के कारण अपनी ही भूमि, खेतों और संसाधनों पर भारतीयों का अधिकार न होने से भारतमाता परायों जैसी (प्रवासिनी) हो गई है।",
    "exam_tip_en": "Top PYQ: **Why is Bharatmata a foreigner in her own home?** Because colonial rule stripped Indians of sovereignty over their own land and harvest.",
    "glossary_terms": [
      {
        "term_hi": "प्रवासिनी",
        "term_en": "Pravasini",
        "pronunciation_hi": "प्र-वा-सि-नी",
        "definition_hi": "परदेस में रहने वाली या अपने ही घर में पराई बना दी गई स्त्री।",
        "definition_en": "Exile or outsider living alienated in her own homeland."
      },
      {
        "term_hi": "शरदेन्दु हासिनी",
        "term_en": "Sharadendu Hasini",
        "pronunciation_hi": "श-र-दें-दु हा-सि-नी",
        "definition_hi": "शरद ऋतु के निर्मल चंद्रमा जैसी उज्ज्वल मुस्कान वाली।",
        "definition_en": "One whose smile shines like the clear autumn full moon."
      }
    ],
    "quick_check": {
      "q_hi": "पंत के अनुसार भारतमाता की शरद-चंद्र जैसी हँसी को किसने ग्रस लिया है?",
      "q_en": "According to Pant, what has eclipsed Mother India autumn-moon smile?",
      "answer_hi": "पराधीनता (गुलामी) रूपी **राहु** ने (*राहु ग्रसित शरदेन्दु हासिनी*)।",
      "answer_en": "The **Rahu (eclipse)** of colonial bondage."
    }
  },
  {
    "id": "hin9-sec4",
    "order": 4,
    "heading_hi": "4. रामधारी सिंह दिनकर — \"जनतंत्र का जन्म\": जनता का विराट राज्याभिषेक",
    "heading_en": "4. Ramdhari Singh Dinkar — \"Jantantra Ka Janma\": Crowning of the People",
    "analogy_hi": "सोचिए किसी राज्य में सदियों तक राजा सिंहासन पर बैठता रहा, पर एक दिन संविधान ने ऐलान किया कि अब असली मालिक खेत जोतने वाला किसान और सड़क बनाने वाला मजदूर है! **बेगूसराय (बिहार)** के राष्ट्रकवि **दिनकर** की यह कविता उसी ऐतिहासिक 26 जनवरी 1950 का विजयोद्घोष है।",
    "analogy_en": "For centuries kings ruled from gilded thrones; on Republic Day 1950, the Constitution declared that the farmer with his plough and the worker breaking stones on the road are India true sovereigns.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "दिनकर का जनतंत्र आरेख: राजतंत्र का अंत व जनता का राज्याभिषेक",
      "title_en": "Dinkar Democracy Diagram: End of Monarchy & Crowning of Citizens",
      "caption_hi": "दिनकर के अनुसार मंदिर-महल नहीं, बल्कि खेत-खलिहान व सड़कें असली लोकतांत्रिक देवता का निवास हैं।",
      "caption_en": "True deities of democracy dwell in fields and roads, not locked inside royal palaces.",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 30,
          "width": 175,
          "height": 75,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 107,
          "y": 58,
          "text_hi": "पुराना राजतंत्र",
          "text_en": "Old Monarchy",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 107,
          "y": 80,
          "text_hi": "सिंहासन खाली करो",
          "text_en": "Vacate the Throne",
          "fill": "#7F1D1D",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 130,
          "width": 175,
          "height": 75,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 107,
          "y": 158,
          "text_hi": "जन-शक्ति की हुंकार",
          "text_en": "People Awakening",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 107,
          "y": 180,
          "text_hi": "समय के रथ का घर्घर-नाद",
          "text_en": "Roar of Time Chariot",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 200,
          "y1": 68,
          "x2": 270,
          "y2": 115,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 200,
          "y1": 168,
          "x2": 270,
          "y2": 122,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 278,
          "y": 62,
          "width": 150,
          "height": 112,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 353,
          "y": 96,
          "text_hi": "फावड़े और हल",
          "text_en": "Spade & Plough",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 353,
          "y": 120,
          "text_hi": "नए राजदंड",
          "text_en": "New Royal Sceptres",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 353,
          "y": 144,
          "text_hi": "मिट्टी का स्वर्ण ताज",
          "text_en": "Soil Wears Gold Crown",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 432,
          "y1": 118,
          "x2": 472,
          "y2": 118,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 478,
          "y": 42,
          "width": 145,
          "height": 152,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 550,
          "y": 78,
          "text_hi": "तैंतीस कोटि जनता",
          "text_en": "33 Crore Citizens",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 106,
          "text_hi": "असली देवता:",
          "text_en": "True Deities:",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 130,
          "text_hi": "खेतों-खलिहानों में",
          "text_en": "In Fields & Farms",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 550,
          "y": 152,
          "text_hi": "सड़कों पर गिट्टी तोड़ते",
          "text_en": "Breaking Road Stones",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 550,
          "y": 176,
          "text_hi": "प्रजा का अभिषेक",
          "text_en": "Crowning the People",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### \"जनतंत्र का जन्म\" के चार ओजस्वी स्तंभ\n- **क्रांति का शंखनाद:** सदियों की ठंडी-बुझी राख में चिंगारी सुगबुगा उठी है और भारत की मिट्टी सोने का ताज पहनकर इठला रही है। समय के रथ का **घर्घर-नाद** गूँज रहा है — *\"सिंहासन खाली करो कि जनता आती है।\"*\n- **जनता का विराट बल:** जिसे शासक **मिट्टी की अबोध मूरतें** समझते रहे, जो जाड़ा-पाला और साँपों के काटने जैसी पीड़ा चुपचाप सहती रही — जब वही जन-समुद्र क्रोध से जागता है तो *\"हूँकारों से महलों की नींव उखड़ जाती है और साँसों के बल से ताज हवा में उड़ता है।\"*\n- **श्रम का सम्मान (नए राजदंड):** अब राजदंड राजा की तलवार नहीं बल्कि मजदूर के **फावड़े और किसान के हल** बनेंगे! कवि व्यंग्य से पूछते हैं कि हे मूर्ख, तुम आरती की थाली लेकर देवता को मंदिरों, राजमहलों और तहखानों में क्यों खोजते हो? असली देवता तो **सड़कों पर गिट्टी तोड़ रहे हैं** और **खेतों-खलिहानों में पसीना बहा रहे हैं**।\n- **विराट जनतंत्र का अभिषेक:** आज किसी एक राजा का नहीं बल्कि **तैंतीस कोटि (33 करोड़) प्रजा** का राज्याभिषेक है — विश्व का सबसे बड़ा लोकतंत्र भारत आ पहुँचा है!",
    "concept_md_en": "### Four Pillars of Dinkar \"Jantantra Ka Janma\"\n- **Clarion Call:** Dormant embers of centuries have blazed anew; Time chariot rumbles with the immortal cry: *Vacate the throne, the people are coming!*\n- **Sleeping Giant Awakes:** Long dismissed as silent clay idols enduring winter and oppression, the people roar shakes palace foundations and blows crowns into thin air.\n- **Dignity of Labour:** Spades and ploughs (*favde aur hal*) become the new royal sceptres. True gods are not locked inside palaces or vaults — they break stones on roads and toil in farms and threshing floors.\n- **Crowning of 33 Crore Citizens:** Today anoints the people, ushering in the world largest democracy.",
    "exam_tip_hi": "BSEB का हर दूसरे वर्ष आने वाला 2-अंकीय प्रश्न: **कवि की दृष्टि में आज के देवता कौन हैं और वे कहाँ मिलेंगे?** सटीक उत्तर: किसान और मजदूर, जो खेतों-खलिहानों में और सड़कों पर गिट्टी तोड़ते मिलेंगे!",
    "exam_tip_en": "Top recurring 2M question: **Who are today gods and where will they be found?** Farmers and labourers — found in fields, threshing floors, and breaking stones on roads.",
    "glossary_terms": [
      {
        "term_hi": "राजदंड",
        "term_en": "Rajdand",
        "pronunciation_hi": "राज-दंड",
        "definition_hi": "सत्ता और शासन का प्रतीक दंड (लोकतंत्र में फावड़े और हल)।",
        "definition_en": "Royal sceptre of authority — symbolized in democracy by spades and ploughs."
      },
      {
        "term_hi": "राजप्रासाद",
        "term_en": "Rajprasad",
        "pronunciation_hi": "राज-प्रा-साद",
        "definition_hi": "राजाओं के विशाल महल।",
        "definition_en": "Grand royal palaces."
      }
    ],
    "quick_check": {
      "q_hi": "दिनकर के अनुसार अब किसे \"राजदंड\" बनाया जाएगा?",
      "q_en": "According to Dinkar, what will become the new royal sceptres?",
      "answer_hi": "किसानों और मजदूरों के **फावड़े और हल** को (*फावड़े और हल राजदंड बनने को हैं*)।",
      "answer_en": "The **spades and ploughs** of workers and farmers."
    }
  },
  {
    "id": "hin9-sec5-translation",
    "order": 5,
    "heading_hi": "5. प्रमुख काव्यांशों का पंक्ति-दर-पंक्ति सरल भावार्थ (सप्रसंग व्याख्या)",
    "heading_en": "5. Line-by-Line Simple Meaning of Key Stanzas",
    "analogy_hi": "स्वदेशी, भारतमाता और जनतंत्र का जन्म — तीनों कविताओं की सबसे प्रसिद्ध पंक्तियाँ हर साल 5-अंकीय सप्रसंग व्याख्या में पूछी जाती हैं। नीचे प्रत्येक मुख्य पद्यांश का सटीक सरल भावार्थ दिया गया है।",
    "analogy_en": "The landmark stanzas from *Swadeshi*, *Bharatmata*, and *Jantantra Ka Janma* are staple 5-mark board questions. Master each stanza exact line-by-line meaning below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "काव्य खण्ड भाग-2: मूल पंक्तियाँ व पंक्ति-दर-पंक्ति सरल भावार्थ",
      "title_en": "Kavya Khand Part 2: Original Lines & Simple Meanings",
      "headers_hi": [
        "कवि एवं पाठ",
        "मूल काव्यांश",
        "सरल हिंदी भावार्थ"
      ],
      "headers_en": [
        "Poet & Poem",
        "Original Stanza",
        "Clear Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रेमघन (स्वदेशी)",
            "सबै बिदेसी वस्तु नर, गति रति रीति लखात। भारतीयता कछु न अब, भारत मँह दरसात।।",
            "भारत में अब लोगों का व्यवहार, प्रेम, रीति व वस्तुएँ सब विदेशी दिखती हैं; सच्ची भारतीयता लुप्त हो गई है।"
          ],
          "cells_en": [
            "Premghan (Swadeshi)",
            "Sabai bidesi vastu nar... bharatiyata kachhu na ab darsat",
            "Foreign goods and habits dominate Indian life; authentic Indianness is scarcely seen."
          ]
        },
        {
          "cells_hi": [
            "प्रेमघन (स्वदेशी)",
            "दास वृत्ति की चाह चहुँ दिसि चारहु वरन बढ़ाली। करत खुशामद झूठ प्रशंसा मानहुँ बने डफाली।।",
            "चारों वर्णों में नौकरी व गुलामी की लालसा बढ़ गई है; लोग डफाली की तरह झूठी खुशामद कर रहे हैं।"
          ],
          "cells_en": [
            "Premghan (Swadeshi)",
            "Das vritti ki chah... manahun bane dafali",
            "Servility has spread across all classes; people indulge in hollow flattery like hired drummers."
          ]
        },
        {
          "cells_hi": [
            "पंत (भारतमाता)",
            "भारतमाता ग्रामवासिनी। खेतों में फैला है श्यामल, धूल भरा मैला-सा आँचल।।",
            "भारतमाता गाँवों में बसती है; हरे-भरे खेतों रूपी उसका आँचल धूल और गरीबी से मैला हो गया है।"
          ],
          "cells_en": [
            "Pant (Bharatmata)",
            "Bharatmata gramvasini... dhul bhara maila-sa anchal",
            "Mother India dwells in villages; her green field-garment is dusty and soiled by poverty."
          ]
        },
        {
          "cells_hi": [
            "पंत (भारतमाता)",
            "सफल आज उसका तप संयम, पिला अहिंसा स्तन्य सुधोपम, हरती जन मन भय, भव तम भ्रम।।",
            "आज भारतमाता का तप सफल हुआ है; अहिंसा रूपी अमृत दूध पिलाकर वह संसार का भय और अंधकार हर रही है।"
          ],
          "cells_en": [
            "Pant (Bharatmata)",
            "Safal aaj uska tap sanyam, pila ahimsa stanya sudhopam...",
            "Her penance succeeds today; nursing the world with Ahimsa nectar, she dispels fear and illusion."
          ]
        },
        {
          "cells_hi": [
            "दिनकर (जनतंत्र का जन्म)",
            "सदियों की ठंडी-बुझी राख सुगबुगा उठी, मिट्टी सोने का ताज पहन इठलाती है। सिंहासन खाली करो कि जनता आती है।।",
            "सदियों की दबी जन-चेतना अब जाग उठी है; भारत की मिट्टी स्वर्ण-मुकुट पहन रही है — शासको, सिंहासन खाली करो, जनता आ गई है।"
          ],
          "cells_en": [
            "Dinkar (Jantantra)",
            "Sadiyon ki thandi-bujhi rakh... singhasan khali karo ki janta aati hai",
            "Centuries-old dormant spirit has ignited; the soil wears a gold crown — vacate the throne for the people."
          ]
        },
        {
          "cells_hi": [
            "दिनकर (जनतंत्र का जन्म)",
            "देवता कहीं सड़कों पर गिट्टी तोड़ रहे, देवता मिलेंगे खेतों में, खलिहानों में।।",
            "लोकतंत्र के सच्चे देवता मंदिरों-महलों में नहीं, बल्कि सड़कों पर गिट्टी तोड़ते मजदूरों व खेतों के किसानों में हैं।"
          ],
          "cells_en": [
            "Dinkar (Jantantra)",
            "Devta kahin sadkon par gitti tod rahe, devta milenge kheton mein...",
            "True deities of democracy are labourers breaking stones on roads and farmers working the fields."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंकीय सप्रसंग व्याख्या मॉडल\n**काव्यांश:** *\"सदियों की ठंडी-बुझी राख सुगबुगा उठी, मिट्टी सोने का ताज पहन इठलाती है। दो राह, समय के रथ का घर्घर-नाद सुनो, सिंहासन खाली करो कि जनता आती है।।\"*\n- **प्रसंग:** ये ओजस्वी पंक्तियाँ **गोधूलि भाग-2** में संकलित बिहार के राष्ट्रकवि **रामधारी सिंह दिनकर** की प्रसिद्ध कविता **'जनतंत्र का जन्म'** से ली गई हैं।\n- **व्याख्या:** कवि भारत में गणतंत्र के उदय का स्वागत करते हुए कहते हैं कि सदियों की गुलामी में जो जन-चेतना ठंडी राख की तरह दबी पड़ी थी, आज उसमें नई क्रांति की चिंगारी जाग उठी है। देश की सामान्य मिट्टी (साधारण जनता) अब स्वाधीनता और सत्ता का स्वर्ण-मुकुट धारण करने जा रही है। समय का रथ भारी गर्जना करते हुए आगे बढ़ रहा है; अतः पुराने सामंती शासकों को रास्ता छोड़कर सिंहासन खाली कर देना चाहिए क्योंकि अब देश की असली स्वामिनी जनता स्वयं शासन सँभालने आ रही है।\n- **विशेष:** वीर रस, ओज गुण, खड़ी बोली हिंदी, *\"समय के रथ\"* में रूपक अलंकार तथा *\"ठंडी-बुझी राख\"* का प्रतीकात्मक सौंदर्य।",
    "concept_md_en": "### Model 5-Mark Contextual Explanation\n- **Reference:** From Rashtrakavi Ramdhari Singh Dinkar *Jantantra Ka Janma* (*Godhuli Part-2*).\n- **Meaning:** Centuries of suppressed civic energy have rekindled; ordinary Indian soil now dons the golden crown of sovereignty. As Time chariot roars forward, old autocrats must step aside because the people arrive to rule.\n- **Craft:** Vira Rasa, Ojas quality, metaphor (*Time chariot*), and forceful Khadi Boli diction.",
    "exam_tip_hi": "दिनकर की व्याख्या में **वीर रस, ओज गुण** और पंत की व्याख्या में **करुण/शांत रस, तत्सम प्रधान छायावादी शब्दावली** अवश्य लिखें!",
    "exam_tip_en": "Always note **Vira Rasa & Ojas** for Dinkar, and **Karuna/Shanta Rasa with Tatsama diction** for Pant.",
    "glossary_terms": [
      {
        "term_hi": "घर्घर-नाद",
        "term_en": "Gharghar-Naad",
        "pronunciation_hi": "घर-घर नाद",
        "definition_hi": "रथ के पहियों की गंभीर गर्जना (युग-परिवर्तन की आहट)।",
        "definition_en": "Deep rumbling roar of chariot wheels signalling historic change."
      },
      {
        "term_hi": "अर्ध क्षुधित",
        "term_en": "Ardha Kshudhit",
        "pronunciation_hi": "अर्ध क्षु-धित",
        "definition_hi": "आधा भूखा (अल्प भोजन पर जीवित रहने को विवश)।",
        "definition_en": "Half-starved or chronically undernourished."
      }
    ],
    "quick_check": {
      "q_hi": "\"समय के रथ का घर्घर-नाद\" में कौन-सा अलंकार है?",
      "q_en": "Which figure of speech is used in \"samay ke rath ka gharghar-naad\"?",
      "answer_hi": "**रूपक अलंकार** (समय पर रथ का अभेद आरोप किया गया है)।",
      "answer_en": "**Rupaka (Metaphor)** — directly equating Time with a chariot."
    }
  },
  {
    "id": "hin9-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर एवं BSEB PYQ (2018–2025) मास्टर बैंक",
    "heading_en": "6. Complete Textbook Q&As & BSEB PYQ (2018–2025) Master Bank",
    "analogy_hi": "काव्य खण्ड भाग-2 बिहार के विद्यार्थियों का सबसे स्कोरिंग हिस्सा है क्योंकि इसमें **स्वदेशी, भारतमाता और बिहार के अपने कवि दिनकर** से सीधे प्रश्न आते हैं। नीचे सभी पाठ्यपुस्तक प्रश्नोत्तर और विगत बोर्ड PYQ संकलित हैं।",
    "analogy_en": "Kavya Khand Part 2 is one of the highest-scoring BSEB sections because questions come directly from *Swadeshi*, *Bharatmata*, and Bihar own *Dinkar*.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि अभ्यास एवं BSEB PYQ 2018–2025 (प्रेमघन, पंत, दिनकर)",
      "title_en": "Godhuli Exercises & BSEB PYQ 2018–2025",
      "headers_hi": [
        "पाठ एवं वर्ष",
        "महत्वपूर्ण प्रश्न",
        "सटीक बोर्ड उत्तर बिंदु"
      ],
      "headers_en": [
        "Poem & Year",
        "Important Question",
        "Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्वदेशी (BSEB 2021, 2024)",
            "कवि को भारत में भारतीयता क्यों नहीं दिखाई पड़ती?",
            "विदेशी वस्तु, वेशभूषा, अंग्रेजी भाषा व पाश्चात्य चाल-ढाल के अंधानुकरण से भारतीयता लुप्त हो गई है।"
          ],
          "cells_en": [
            "Swadeshi (2021, 2024)",
            "Why does Premghan see no Indianness left in India?",
            "Blind imitation of British goods, dress, English speech, and manners erased native identity."
          ]
        },
        {
          "cells_hi": [
            "स्वदेशी (BSEB 2020, 2023)",
            "नेताओं के बारे में प्रेमघन की क्या राय है?",
            "जिन नेताओं से अपने शरीर की ढीली-ढाली धोती नहीं सँभलती, उनका देश चलाने का दावा खाम-खयाली है।"
          ],
          "cells_en": [
            "Swadeshi (2020, 2023)",
            "What is Premghan view of contemporary leaders?",
            "Leaders who cannot manage their own loose dhoti entertain hollow illusions about governing India."
          ]
        },
        {
          "cells_hi": [
            "भारतमाता (BSEB 2019, 2024)",
            "कविता के प्रथम अनुच्छेद में कवि भारतमाता का कैसा चित्र प्रस्तुत करता है?",
            "ग्रामवासिनी, धूल भरा मैला आँचल, गंगा-यमुना में आँसू जल, मिट्टी की उदास प्रतिमा व अपने घर में प्रवासिनी।"
          ],
          "cells_en": [
            "Bharatmata (2019, 2024)",
            "How is Mother India portrayed in the opening stanza?",
            "Village-dwelling, dusty soiled sari, tears in Ganga-Yamuna, sad clay image, alien in her own home."
          ]
        },
        {
          "cells_hi": [
            "भारतमाता (BSEB 2022, 2025)",
            "पंत की दृष्टि में भारतमाता का तप-संयम क्यों सफल हुआ है?",
            "क्योंकि गांधीजी के सत्य व अहिंसा रूपी अमृत से वह विश्व के मन का भय, अज्ञान व अंधकार दूर कर रही है।"
          ],
          "cells_en": [
            "Bharatmata (2022, 2025)",
            "Why has Mother India penance succeeded per Pant?",
            "Through the nectar of Gandhi Ahimsa, she dispels global fear, darkness, and delusion."
          ]
        },
        {
          "cells_hi": [
            "जनतंत्र का जन्म (BSEB 2020, 2024)",
            "कवि ने जनता के लिए \"मिट्टी की अबोध मूरतें\" क्यों कहा है?",
            "क्योंकि सदियों से गरीब जनता जाड़ा-पाला व शोषण चुपचाप सहती रही और कभी शिकायत नहीं की।"
          ],
          "cells_en": [
            "Jantantra (2020, 2024)",
            "Why did Dinkar call the people \"innocent clay idols\"?",
            "Because ordinary citizens silently endured cold, hardship, and exploitation for centuries."
          ]
        },
        {
          "cells_hi": [
            "जनतंत्र का जन्म (BSEB 2021, 2025)",
            "कवि के अनुसार आज के देवता कौन हैं और वे कहाँ मिलेंगे?",
            "मेहनतकश किसान और मजदूर — वे मंदिर-महल में नहीं, खेतों-खलिहानों व सड़कों पर गिट्टी तोड़ते मिलेंगे।"
          ],
          "cells_en": [
            "Jantantra (2021, 2025)",
            "Who are today gods and where are they found?",
            "Hardworking farmers and workers — found in fields, threshing floors, and breaking road stones."
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण गोधूलि अभ्यास प्रश्नोत्तर (अतिरिक्त प्रमुख बिंदु)\n1. **कवि समाज के किस वर्ग की आलोचना करता है (स्वदेशी)?** — प्रेमघन उन उच्च व मध्यमवर्गीय भारतीयों की आलोचना करते हैं जो अंग्रेजी विद्या पढ़कर अपनी मातृभाषा, वेशभूषा और हिंदुस्तानी पहचान पर लजाते हैं और दास-वृत्ति में डफाली बन गए हैं।\n2. **भारतमाता का ह्रास भी राहु-ग्रसित क्यों दिखाई पड़ता है?** — पराधीनता के कारण भारत की स्वतंत्रता और समृद्धि पर ग्रहण लग गया है, इसलिए शरद-चंद्र जैसी मुस्कान भी मुरझा गई है।\n3. **कवि की दृष्टि में समय के रथ का घर्घर-नाद क्या है?** — युग-परिवर्तन और लोकतांत्रिक क्रांति की अजेय गर्जना, जिसे कोई सामंती ताकत रोक नहीं सकती।\n4. **भाषा की बात (समास व शब्द-निर्माण):** ग्रामवासिनी = ग्राम में वास करने वाली (अधिकरण तत्पुरुष); भारतमाता = भारत की माता (संबंध तत्पुरुष); जनतंत्र = जनता का तंत्र (संबंध तत्पुरुष); राजदंड = राजा का दंड।",
    "concept_md_en": "### Additional Textbook Exercise Points\n1. **Target of satire (Swadeshi):** Anglicized elites ashamed of Indian heritage and addicted to colonial flattery.\n2. **Eclipsed smile (Bharatmata):** Colonial subjugation acts as *Rahu* darkening India natural radiance.\n3. **Roar of Time chariot (Dinkar):** The unstoppable march of democratic revolution.\n4. **Grammar (Samas):** *Gramvasini*, *Bharatmata*, *Jantantra*, and *Rajdand* are classic Tatpurusha compounds.",
    "exam_tip_hi": "बिहार बोर्ड में अक्सर **ग्रामवासिनी, जनतंत्र, राजदंड** का समास पूछा जाता है — ये तीनों **तत्पुरुष समास** हैं!",
    "exam_tip_en": "Board grammar link: **Gramvasini**, **Jantantra**, and **Rajdand** are all **Tatpurusha Samas**.",
    "glossary_terms": [
      {
        "term_hi": "जनतंत्र",
        "term_en": "Jantantra",
        "pronunciation_hi": "जन-तं-त्र",
        "definition_hi": "जनता का, जनता के लिए और जनता द्वारा शासन (लोकतंत्र)।",
        "definition_en": "Democracy — government of the people, by the people, for the people."
      },
      {
        "term_hi": "तप-संयम",
        "term_en": "Tap-Sanyam",
        "pronunciation_hi": "तप सं-यम",
        "definition_hi": "सत्य, अहिंसा और आत्म-नियंत्रण की साधना (स्वाधीनता संग्राम का नैतिक बल)।",
        "definition_en": "Moral austerity and self-restraint powering the freedom struggle."
      }
    ],
    "quick_check": {
      "q_hi": "सुमित्रानंदन पंत को उनकी किस प्रसिद्ध कृति पर भारतीय ज्ञानपीठ पुरस्कार मिला था?",
      "q_en": "For which celebrated work did Sumitranandan Pant receive the Jnanpith Award?",
      "answer_hi": "काव्य-संग्रह **चिदंबरा** पर (और दिनकर को **उर्वशी** पर ज्ञानपीठ पुरस्कार मिला)।",
      "answer_en": "For **Chidambara** (and Dinkar received the Jnanpith Award for **Urvashi**)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "प्रेमघन (स्वदेशी)",
      "fact_hi": "1855–1922 (मिर्जापुर); भारतेंदु युग; आनंद कादंबिनी, नागरी नीरद; दोहा छंद; प्रेमघन सर्वस्व।",
      "fact_en": "1855–1922 (Mirzapur); Bharatendu Era; Doha metre; Premghan Sarvasva."
    },
    {
      "tag": "पंत (भारतमाता)",
      "fact_hi": "1900–1977 (कौसानी); प्रकृति के सुकुमार कवि; ग्राम्या संग्रह; 30 कोटि संतान; चिदंबरा (ज्ञानपीठ)।",
      "fact_en": "1900–1977 (Kausani); from Gramya; 30 crore children; Chidambara Jnanpith."
    },
    {
      "tag": "दिनकर (जनतंत्र)",
      "fact_hi": "23 सित. 1908 सिमरिया (बेगूसराय, बिहार); राष्ट्रकवि; 33 कोटि जनता; उर्वशी (ज्ञानपीठ), संस्कृति के चार अध्याय।",
      "fact_en": "Born 1908 Simaria, Begusarai (Bihar); 33 crore citizens; Urvashi Jnanpith."
    },
    {
      "tag": "प्रमुख प्रतीक",
      "fact_hi": "डफाली = चापलूस; प्रवासिनी = अपने घर में पराई; राजदंड = फावड़े और हल; देवता = किसान-मजदूर।",
      "fact_en": "Dafali=flatterer; Pravasini=alien at home; Sceptre=spade & plough; Gods=farmers/workers."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"तीस कोटि संतान\" और \"तैंतीस कोटि जनता\" को आपस में बदल देना।",
      "mistake_en": "Swapping \"30 crore\" (Pant) and \"33 crore\" (Dinkar).",
      "fix_hi": "पंत (1940 ग्राम्या) = **तीस कोटि संतान**; दिनकर (1950 जनतंत्र) = **तैंतीस कोटि जनता**!",
      "fix_en": "Pant (Gramya) = **30 crore**; Dinkar (1950 Republic) = **33 crore**."
    },
    {
      "mistake_hi": "पंत की भारतमाता का स्रोत \"पल्लव\" या \"चिदंबरा\" लिख देना।",
      "mistake_en": "Writing Pallav or Chidambara as the source book of Bharatmata.",
      "fix_hi": "भारतमाता कविता **ग्राम्या** संग्रह से संकलित है (चिदंबरा पर ज्ञानपीठ मिला था)।",
      "fix_en": "Bharatmata comes from **Gramya** (Chidambara won the Jnanpith)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विदेशी अनुकरण, नेताओं पर व्यंग्य और डफाली (स्वदेशी)",
      "topic_en": "Cultural aping, leaders satire & Dafali (Swadeshi)",
      "years": [
        "2020",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "ग्रामवासिनी भारतमाता व अपने घर में प्रवासिनी (पंत)",
      "topic_en": "Village Mother India & alien at home (Pant)",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आज के देवता (किसान-मजदूर), फावड़े-हल राजदंड व सप्रसंग व्याख्या (दिनकर)",
      "topic_en": "True gods, spade-plough sceptres & explanation (Dinkar)",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch9',
  3,
  'छात्र स्वदेशी, भारतमाता और जनतंत्र का जन्म कविताओं की ऐतिहासिक पृष्ठभूमि, प्रतीकात्मक अर्थ, सप्रसंग व्याख्या और बिहार के राष्ट्रकवि दिनकर के योगदान को समझ सकेंगे।',
  'Students will analyze the historical context, symbolism, and contextual explanations of Swadeshi, Bharatmata, and Jantantra Ka Janma.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्रेमघन के \"स्वदेशी\" दोहों का सस्वर पाठ और व्यंग्य विश्लेषण",
    "phase_en": "Choral Reading & Satire Analysis of Premghan \"Swadeshi\"",
    "teacher_action_hi": "शिक्षक स्वदेशी के दोहे लय में सुनाएँ। छात्रों से कक्षा में पूछें कि आज भी विदेशी भाषा और वस्तुओं की नकल कैसे दिखती है; \"डफाली\" और \"खाम खयाली\" का अर्थ ब्लैकबोर्ड पर स्पष्ट करें।",
    "teacher_action_en": "Recite the Swadeshi couplets aloud; discuss modern parallels of cultural imitation and explain Dafali and Kham Khayali on the board.",
    "student_check_hi": "दो छात्रों से पूछें कि प्रेमघन को भारत में भारतीयता क्यों नहीं दिखती?",
    "student_check_en": "Ask two students why Premghan finds Indianness missing."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पंत की \"भारतमाता\" का भावपूर्ण वाचन और बिंब-तालिका",
    "phase_en": "Expressive Reading & Imagery Chart of Pant \"Bharatmata\"",
    "teacher_action_hi": "ब्लैकबोर्ड पर भारतमाता के दो रूप बनाएँ — बाईं ओर पराधीनता का दुख (धूल भरा आँचल, 30 कोटि संतान, राहु-ग्रसित हँसी) और दाईं ओर गांधी का अहिंसा-अमृत।",
    "teacher_action_en": "Split the board into colonial sorrow (dusty sari, 30 crore children, Rahu eclipse) vs moral triumph (Gita wisdom and Ahimsa nectar).",
    "student_check_hi": "छात्रों से \"अपने घर में प्रवासिनी\" और \"शरदेन्दु हासिनी\" का अर्थ पूछें।",
    "student_check_en": "Check comprehension of Pravasini and Sharadendu Hasini."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "बिहार के राष्ट्रकवि दिनकर का \"जनतंत्र का जन्म\" ओजस्वी वाचन व बोर्ड लेखन",
    "phase_en": "Spirited Recitation of Dinkar & 5-Mark Board Practice",
    "teacher_action_hi": "बेगूसराय के सिमरिया गाँव से राष्ट्रकवि तक दिनकर की यात्रा बताकर कविता का ओजस्वी पाठ कराएँ। \"सिंहासन खाली करो...\" की 5-अंकीय व्याख्या लिखने का अभ्यास कराएँ।",
    "teacher_action_en": "Share Dinkar inspiring Begusarai-to-Rashtrakavi journey, recite with vigour, and coach 5-mark contextual answers.",
    "student_check_hi": "कक्षा से एक साथ पूछें: \"असली देवता कहाँ मिलेंगे?\" और \"राजदंड क्या बनेंगे?\"",
    "student_check_en": "Ask the whole class where true deities dwell and what becomes the sceptre."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड राष्ट्रीय काव्य तुलना तालिका",
    "heading_en": "Blackboard National Poetry Comparison",
    "points_hi": [
      "स्वदेशी (प्रेमघन, मिर्जापुर) -> दोहा छंद -> प्रेमघन सर्वस्व -> डफाली = चापलूस",
      "भारतमाता (पंत, कौसानी) -> ग्राम्या संग्रह -> 30 कोटि संतान -> अहिंसा रूपी अमृत",
      "जनतंत्र का जन्म (दिनकर, सिमरिया, बेगूसराय) -> 33 कोटि जनता -> फावड़े व हल = राजदंड",
      "ज्ञानपीठ जोड़ी: पंत (चिदंबरा) | दिनकर (उर्वशी)"
    ],
    "points_en": [
      "Swadeshi (Premghan) -> Doha -> Premghan Sarvasva -> Dafali satire",
      "Bharatmata (Pant) -> Gramya -> 30 crore -> Ahimsa nectar",
      "Jantantra (Dinkar, Begusarai) -> 33 crore -> Spade & Plough sceptres",
      "Jnanpith pair: Pant (Chidambara) | Dinkar (Urvashi)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "लोकतंत्र संवाद मंच: किसान-मजदूर का सम्मान (5-मिनट समूह गतिविधि)",
    "title_en": "Democracy Forum: Honouring Farmers & Workers (5-Min Group Activity)",
    "materials_hi": "केवल नोटबुक और ब्लैकबोर्ड",
    "materials_en": "Notebooks and chalkboard only",
    "steps_hi": "तीन समूह बनाएँ — समूह 1 स्वदेशी के दो उपाय बताए, समूह 2 गाँवों के विकास के दो विचार रखे, और समूह 3 दिनकर की कविता से किसान-मजदूर के योगदान पर 3 वाक्य सुनाए।",
    "steps_en": "Form 3 groups: Group 1 shares 2 Swadeshi habits, Group 2 lists 2 rural uplift ideas, Group 3 speaks 3 lines honouring farmers and workers."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रेमघन, पंत और दिनकर के जन्म-वर्ष, स्थान, प्रमुख कृतियाँ और 8 कठिन शब्दों के अर्थ लिखें।",
    "task_en": "Write poet biographies, key works, and 8 glossary meanings neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "3 लघु उत्तरीय PYQ (डफाली, प्रवासिनी भारतमाता, आज के देवता) 40–50 शब्दों में हल करें।",
    "task_en": "Answer 3 recurring 2-mark PYQs in 40–50 words each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"सिंहासन खाली करो कि जनता आती है\" — वर्तमान भारतीय लोकतंत्र के संदर्भ में 8 वाक्यों में विचार लिखें।",
    "task_en": "Write an 8-sentence reflection connecting Dinkar democratic anthem to modern India."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र दिनकर का जन्मस्थान पटना या भागलपुर लिख देते हैं।",
    "misconception_en": "Students write Patna or Bhagalpur as Dinkar birthplace.",
    "correction_hi": "स्पष्ट याद रखें: जन्मस्थान **सिमरिया, बेगूसराय (बिहार)** है; वे भागलपुर विश्वविद्यालय के उपकुलपति थे।",
    "correction_en": "Birthplace is **Simaria, Begusarai (Bihar)**; he served as VC of Bhagalpur University."
  },
  {
    "misconception_hi": "छात्र पंत के \"तीस कोटि\" और दिनकर के \"तैंतीस कोटि\" में भ्रमित हो जाते हैं।",
    "misconception_en": "Students confuse 30 crore vs 33 crore figures.",
    "correction_hi": "कालक्रम से याद करें: पहले पंत (1940 = 30 करोड़), दस साल बाद दिनकर (1950 = 33 करोड़)।",
    "correction_en": "Use chronology: Pant in 1940 (30 crore), Dinkar a decade later in 1950 (33 crore)."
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
    '10000017-0009-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'कवि व पुरस्कार फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'प्रेमघन, सुमित्रानंदन पंत और रामधारी सिंह दिनकर की स्रोत-पुस्तक व प्रमुख पुरस्कार क्या हैं?',
    'What are the source texts and major awards of Premghan, Pant, and Dinkar?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वदेशी · भारतमाता · जनतंत्र का जन्म — तीनों के कवि, स्रोत/रचनाएँ और ज्ञानपीठ पुरस्कार बताएँ।",
  "front_en": "Identify poets, source books, and Jnanpith-winning works for the three poems.",
  "back_hi": "स्वदेशी: प्रेमघन (प्रेमघन सर्वस्व) · भारतमाता: सुमित्रानंदन पंत (ग्राम्या; चिदंबरा पर ज्ञानपीठ) · जनतंत्र का जन्म: रामधारी सिंह दिनकर (सिमरिया, बेगूसराय; उर्वशी पर ज्ञानपीठ)।",
  "back_en": "Swadeshi: Premghan (Premghan Sarvasva) · Bharatmata: Pant (Gramya; Chidambara Jnanpith) · Jantantra: Dinkar (Begusarai; Urvashi Jnanpith).",
  "pronunciation_hi": "प्रेम-घन · सु-मि-त्रा-नं-दन पंत · दिन-कर",
  "mnemonic_hi": "ज्ञानपीठ ट्रिक: पं-चि (पंत-चिदंबरा) और दि-उ (दिनकर-उर्वशी)!",
  "mnemonic_en": "Jnanpith pair: Pant = Chidambara; Dinkar = Urvashi."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'प्रतीक व संख्याएँ फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'डफाली, प्रवासिनी, तीस कोटि बनाम तैंतीस कोटि और फावड़े-हल का प्रतीकात्मक अर्थ क्या है?',
    'What do Dafali, Pravasini, 30 vs 33 crore, and spade-plough symbolize?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "डफाली · प्रवासिनी · 30 कोटि बनाम 33 कोटि · फावड़े-हल — बोर्ड अर्थ बताएँ।",
  "front_en": "Explain Dafali, Pravasini, 30 vs 33 crore, and spade-plough.",
  "back_hi": "डफाली = विदेशी चापलूस (प्रेमघन) · प्रवासिनी = अपने घर में पराई भारतमाता (पंत) · 30 कोटि = पंत (1940), 33 कोटि = दिनकर (1950) · फावड़े-हल = लोकतंत्र के नए राजदंड (दिनकर)।",
  "back_en": "Dafali = sycophants · Pravasini = alien in own home · 30 cr (Pant) vs 33 cr (Dinkar) · Spade-plough = democratic sceptres.",
  "pronunciation_hi": "ड-फा-ली · प्र-वा-सि-नी · राज-दंड",
  "mnemonic_hi": "1940 में 30 करोड़ (पंत), 1950 में 33 करोड़ (दिनकर)!",
  "mnemonic_en": "1940 Pant = 30 crore; 1950 Dinkar = 33 crore."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'काव्य-प्रतीक मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की प्रसिद्ध पंक्ति/कृति को स्तंभ B के सही कवि से मिलाएँ:',
    'Match each work or famous line in Column A with its exact poet in Column B:',
    NULL, NULL,
    'पत्रिका, संग्रह और मुख्य प्रतीकों के आधार पर जोड़े मिलाएँ।', 'Match journals, collections, and signature slogans to the right poet.',
    'आनंद कादंबिनी = प्रेमघन; ग्राम्या = पंत; उर्वशी व सिंहासन खाली करो = दिनकर।', 'Anand Kadambini (Premghan), Gramya (Pant), Urvashi & Singhasan Khali Karo (Dinkar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही साहित्यिक जोड़े मिलाएँ",
  "instruction_en": "Match the literary works and slogans to their authors",
  "pairs": [
    {
      "id": "h9-m1",
      "left_hi": "आनंद कादंबिनी व नागरी नीरद",
      "left_en": "Anand Kadambini & Nagari Nirad",
      "right_hi": "बदरीनारायण चौधरी प्रेमघन",
      "right_en": "Badrinarayan Choudhary Premghan"
    },
    {
      "id": "h9-m2",
      "left_hi": "भारतमाता ग्रामवासिनी (ग्राम्या)",
      "left_en": "Bharatmata Gramvasini (Gramya)",
      "right_hi": "सुमित्रानंदन पंत",
      "right_en": "Sumitranandan Pant"
    },
    {
      "id": "h9-m3",
      "left_hi": "सिंहासन खाली करो कि जनता आती है",
      "left_en": "Singhasan khali karo ki janta aati hai",
      "right_hi": "रामधारी सिंह दिनकर",
      "right_en": "Ramdhari Singh Dinkar"
    },
    {
      "id": "h9-m4",
      "left_hi": "संस्कृति के चार अध्याय (साहित्य अकादमी)",
      "left_en": "Sanskriti ke Char Adhyay",
      "right_hi": "दिनकर की गद्य कृति",
      "right_en": "Prose masterpiece by Dinkar"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'काव्य-पंक्ति निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'दिनकर के लोकतांत्रिक उद्घोष की अमर पंक्ति को शुद्ध क्रम में सजाएँ:',
    'Arrange Dinkar immortal democratic clarion call in exact order:',
    NULL, NULL,
    '"सिंहासन खाली करो" के बाद "कि जनता आती है" जोड़ें।', 'Start with "सिंहासन खाली करो", then "कि जनता आती है".',
    'सही पंक्ति: "सिंहासन खाली करो कि जनता आती है" — जनतंत्र का जन्म (रामधारी सिंह दिनकर)।', 'Exact line: "सिंहासन खाली करो कि जनता आती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दिनकर का उद्घोष: सिंहासन खाली करो कि जनता आती है।",
  "prompt_en": "Assemble Dinkar famous Republic Day call",
  "grammar_formula": "कर्म (सिंहासन) + क्रिया (खाली करो) + योजक (कि) + कर्ता (जनता) + क्रिया (आती है)",
  "tokens": [
    "सिंहासन",
    "खाली",
    "करो",
    "कि",
    "जनता",
    "आती",
    "है"
  ],
  "distractors": [
    "राजा",
    "जाती"
  ],
  "correct_sentence": "सिंहासन खाली करो कि जनता आती है",
  "pronunciation_hi": "सिं-हा-सन खा-ली क-रो कि जन-ता आ-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'काव्य-पंक्ति निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'दिनकर के अनुसार श्रम के नए राजदंड वाली प्रसिद्ध पंक्ति सजाएँ:',
    'Arrange Dinkar line declaring spade and plough as the new royal sceptres:',
    NULL, NULL,
    '"फावड़े और हल" के बाद "राजदंड बनने को हैं" सजाएँ।', 'Begin with "फावड़े और हल", followed by "राजदंड बनने को हैं".',
    'सही पंक्ति: "फावड़े और हल राजदंड बनने को हैं" — श्रमशील किसान-मजदूर की सत्ता का प्रतीक।', 'Exact line: "फावड़े और हल राजदंड बनने को हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दिनकर की पंक्ति: फावड़े और हल राजदंड बनने को हैं।",
  "prompt_en": "Assemble Dinkar line on spades and ploughs becoming sceptres",
  "grammar_formula": "कर्ता-युग्म (फावड़े और हल) + पूरक (राजदंड) + क्रिया-पदबंध (बनने को हैं)",
  "tokens": [
    "फावड़े",
    "और",
    "हल",
    "राजदंड",
    "बनने",
    "को",
    "हैं"
  ],
  "distractors": [
    "तलवार",
    "टूटने"
  ],
  "correct_sentence": "फावड़े और हल राजदंड बनने को हैं",
  "pronunciation_hi": "फाव-ड़े और हल राज-दंड बन-ने को हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार बोर्ड के 2-अंकीय प्रश्न "भारतमाता अपने ही घर में प्रवासिनी क्यों बनी हुई है?" का सर्वोत्तम उत्तर चुनें:',
    'Select the best BSEB 2-mark answer to "Why is Bharatmata a foreigner in her own home?":',
    NULL, NULL,
    'अंग्रेजी पराधीनता, संसाधनों पर विदेशी कब्ज़ा और ग्रामवासिनी की विवशता वाला सटीक उत्तर चुनें।', 'Pick the answer citing British subjugation and loss of sovereignty on home soil.',
    'ब्रिटिश गुलामी के कारण अपनी ही मातृभूमि, खेतों और संसाधनों पर भारतीयों का अधिकार नहीं रह गया था; इसी पराधीनता के कारण भारतमाता अपने ही घर में प्रवासिनी बनी हुई है।', 'Colonial bondage deprived Indians of ownership over their own land and harvest, making Mother India an alien in her own home.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक जाँच: \"भारतमाता अपने ही घर में प्रवासिनी क्यों है?\"",
  "scene_title_en": "BSEB Marking Check: \"Why is Bharatmata an alien at home?\"",
  "prompt_hi": "इन चारों उत्तरों में से कौन-सा उत्तर पूरे 2/2 अंक प्राप्त करेगा?",
  "prompt_en": "Choose the exact response deserving full 2/2 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "कवि पंत के अनुसार अंग्रेजी पराधीनता के कारण अपनी ही धरती, खेतों और अधिकारों पर भारतीयों का शासन नहीं रहा, इसलिए भारतमाता अपने ही घर में पराई (प्रवासिनी) बन गई है।",
      "label_en": "Per Pant, British colonial rule stripped Indians of sovereignty over their own land and fields, reducing Mother India to an alien in her own home."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि भारतमाता को अपने गाँव छोड़ने और विदेश में रहने का बहुत शौक था।",
      "label_en": "Because Mother India enjoyed leaving villages to live abroad."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "क्योंकि गंगा और यमुना नदियों का पानी पूरी तरह सूख गया था।",
      "label_en": "Because the Ganga and Yamuna rivers had completely dried up."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि दिनकर ने 1950 में भारतमाता को राजमहलों में रहने का आदेश दिया था।",
      "label_en": "Because Dinkar ordered Mother India to live in palaces in 1950."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'प्रेमघन युग MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'कवि बदरीनारायण चौधरी "प्रेमघन" हिंदी साहित्य के किस युग के प्रमुख कवि थे?',
    'Poet Badrinarayan Choudhary "Premghan" belonged to which era of Hindi literature?',
    $json$[{"key":"A","text_hi":"भारतेंदु युग","text_en":"Bharatendu Era"},{"key":"B","text_hi":"छायावाद युग","text_en":"Chhayavad Era"},{"key":"C","text_hi":"भक्तिकाल","text_en":"Bhakti Period"},{"key":"D","text_hi":"प्रयोगवाद","text_en":"Prayogvad"}]$json$::jsonb, 'A',
    'आधुनिक हिंदी नवजागरण का प्रथम युग (1850–1900)।', 'The founding renaissance period of modern Hindi literature.',
    'प्रेमघन भारतेंदु हरिश्चंद्र के समकालीन और भारतेंदु युग के प्रमुख कवि व संपादक थे।', 'Premghan was a leading poet and editor of the Bharatendu Era.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'स्वदेशी डफाली MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"स्वदेशी" कविता में कवि ने "डफाली" किसे कहा है?',
    'In "Swadeshi", whom has Premghan called "Dafali"?',
    $json$[{"key":"A","text_hi":"स्वतंत्रता सेनानियों को","text_en":"Freedom fighters"},{"key":"B","text_hi":"झूठी प्रशंसा और खुशामद करने वाले चापलूसों को","text_en":"Flatterers singing false praise to rulers"},{"key":"C","text_hi":"खेत जोतने वाले किसानों को","text_en":"Farmers ploughing fields"},{"key":"D","text_hi":"विदेशी व्यापारियों को","text_en":"Foreign merchants"}]$json$::jsonb, 'B',
    '"करत खुशामद झूठ प्रशंसा मानहुँ बने डफाली"।', 'Recall "karat khushamad jhooth prashansa manahun bane dafali".',
    'अंग्रेजी सत्ता की खुशामद और झूठी प्रशंसा करने वाले दास-वृत्ति के लोगों को कवि ने डफाली कहा है।', 'Servile flatterers praising colonial masters are mocked as Dafali.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'पंत संग्रह MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सुमित्रानंदन पंत की कविता "भारतमाता" उनके किस काव्य-संग्रह से संकलित है?',
    'From which collection is Sumitranandan Pant poem "Bharatmata" taken?',
    $json$[{"key":"A","text_hi":"पल्लव","text_en":"Pallav"},{"key":"B","text_hi":"वीणा","text_en":"Veena"},{"key":"C","text_hi":"ग्राम्या","text_en":"Gramya"},{"key":"D","text_hi":"लोकायतन","text_en":"Lokayatan"}]$json$::jsonb, 'C',
    'इस संग्रह का नाम ही "ग्राम" (गाँव) से जुड़ा है।', 'The collection title literally relates to villages (gram).',
    '"भारतमाता" कविता पंत के प्रसिद्ध यथार्थवादी संग्रह "ग्राम्या" से संकलित है।', 'Bharatmata is compiled from Pant realistic anthology Gramya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'पंत संतान संख्या MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'सुमित्रानंदन पंत के अनुसार भारतमाता की कितनी संतानें दरिद्रता व शोषण से पीड़ित थीं?',
    'How many children of Mother India are described as suffering in Pant poem?',
    $json$[{"key":"A","text_hi":"बीस कोटि","text_en":"Twenty crore"},{"key":"B","text_hi":"पच्चीस कोटि","text_en":"Twenty-five crore"},{"key":"C","text_hi":"चालीस कोटि","text_en":"Forty crore"},{"key":"D","text_hi":"तीस कोटि","text_en":"Thirty crore"}]$json$::jsonb, 'D',
    '"___ कोटि संतान नग्न तन, अर्ध क्षुधित, शोषित, निरस्त्र जन"।', 'Recall the exact number from the colonial-era poem Gramya (1940).',
    'पंत ने "तीस कोटि संतान नग्न तन" लिखकर पराधीन भारत के 30 करोड़ लोगों की दशा चित्रित की है।', 'Pant describes thirty crore (tees koti) exploited children of Mother India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'दिनकर जन्मस्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'राष्ट्रकवि रामधारी सिंह "दिनकर" का जन्म बिहार के किस जिले में हुआ था?',
    'In which district of Bihar was Rashtrakavi Ramdhari Singh Dinkar born?',
    $json$[{"key":"A","text_hi":"बेगूसराय (सिमरिया)","text_en":"Begusarai (Simaria)"},{"key":"B","text_hi":"भोजपुर","text_en":"Bhojpur"},{"key":"C","text_hi":"गया","text_en":"Gaya"},{"key":"D","text_hi":"मधुबनी","text_en":"Madhubani"}]$json$::jsonb, 'A',
    'गंगा तट पर स्थित प्रसिद्ध सिमरिया गाँव।', 'The famed Simaria village on the banks of the Ganga.',
    'दिनकर का जन्म 23 सितंबर 1908 को बिहार के बेगूसराय जिले के सिमरिया गाँव में हुआ था।', 'Dinkar was born in Simaria village of Begusarai district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'दिनकर देवता MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'दिनकर के अनुसार जनतंत्र के असली देवता कहाँ मिलेंगे?',
    'According to Dinkar, where will the true gods of democracy be found?',
    $json$[{"key":"A","text_hi":"राजप्रासादों और तहखानों में","text_en":"In royal palaces and vaults"},{"key":"B","text_hi":"सड़कों पर गिट्टी तोड़ते और खेतों-खलिहानों में","text_en":"Breaking stones on roads and in fields & threshing floors"},{"key":"C","text_hi":"केवल बड़े मंदिरों के भीतर","text_en":"Only inside grand temples"},{"key":"D","text_hi":"विदेशी महानगरों में","text_en":"In foreign metropolises"}]$json$::jsonb, 'B',
    'कविता की पंक्ति: "देवता कहीं सड़कों पर गिट्टी तोड़ रहे..."।', 'Recall Dinkar tribute to labourers and farmers.',
    'दिनकर ने सड़कों पर गिट्टी तोड़ते मजदूरों और खेतों-खलिहानों में श्रम करते किसानों को आज का देवता कहा है।', 'Dinkar locates the true deities among stone-breaking labourers and farmers in the fields.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'दिनकर ज्ञानपीठ MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'रामधारी सिंह दिनकर को उनकी किस काव्य-कृति पर भारतीय ज्ञानपीठ पुरस्कार प्रदान किया गया?',
    'For which poetic masterpiece did Ramdhari Singh Dinkar receive the Jnanpith Award?',
    $json$[{"key":"A","text_hi":"कुरुक्षेत्र","text_en":"Kurukshetra"},{"key":"B","text_hi":"रश्मिरथी","text_en":"Rashmirathi"},{"key":"C","text_hi":"उर्वशी","text_en":"Urvashi"},{"key":"D","text_hi":"हुंकार","text_en":"Hunkar"}]$json$::jsonb, 'C',
    '1972 में पुरस्कृत प्रबंध-काव्य (संस्कृति के चार अध्याय पर साहित्य अकादमी मिला था)।', 'Awarded in 1972 (distinct from his Sahitya Akademi prose work).',
    'दिनकर को "उर्वशी" पर 1972 में भारतीय ज्ञानपीठ पुरस्कार और "संस्कृति के चार अध्याय" पर साहित्य अकादमी पुरस्कार मिला था।', 'Dinkar won the Jnanpith Award for Urvashi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'पंत गंगा-यमुना बिंब MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'सुमित्रानंदन पंत ने भारतमाता के आँसुओं की तुलना किससे की है?',
    'To what does Sumitranandan Pant compare the tears of Mother India?',
    $json$[{"key":"A","text_hi":"सागर की लहरों से","text_en":"Ocean waves"},{"key":"B","text_hi":"वर्षा की बूँदों से","text_en":"Raindrops"},{"key":"C","text_hi":"हिमालय की बर्फ से","text_en":"Himalayan snow"},{"key":"D","text_hi":"गंगा और यमुना के जल से","text_en":"Waters of Ganga and Yamuna"}]$json$::jsonb, 'D',
    'प्रथम अनुच्छेद की पंक्ति "गंगा-यमुना में ___ जल"।', 'Recall the opening stanza mentioning two sacred north Indian rivers.',
    '"गंगा-यमुना में आँसू जल, मिट्टी की प्रतिमा उदासिनी" — कवि ने गंगा-यमुना के जल को भारतमाता के आँसू कहा है।', 'Pant equates the waters of Ganga and Yamuna with Mother India tears.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'Exam Pool: प्रेमघन पत्रिका', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'बदरीनारायण चौधरी "प्रेमघन" ने किस मासिक पत्रिका का संपादन किया था?',
    'Which monthly magazine was edited by Premghan?',
    $json$[{"key":"A","text_hi":"आनंद कादंबिनी","text_en":"Anand Kadambini"},{"key":"B","text_hi":"सरस्वती","text_en":"Saraswati"},{"key":"C","text_hi":"हंस","text_en":"Hans"},{"key":"D","text_hi":"माधुरी","text_en":"Madhuri"}]$json$::jsonb, 'A',
    'मिर्जापुर से प्रकाशित प्रसिद्ध मासिक पत्रिका।', 'Famous monthly published from Mirzapur alongside weekly Nagari Nirad.',
    'प्रेमघन ने "आनंद कादंबिनी" (मासिक) तथा "नागरी नीरद" (साप्ताहिक) का संपादन किया था।', 'Premghan edited the monthly journal Anand Kadambini.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'Exam Pool: दिनकर तैंतीस कोटि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"जनतंत्र का जन्म" कविता में कितने करोड़ जनता के सिर पर मुकुट धरने की बात कही गई है?',
    'How many crore citizens are to be crowned in Dinkar "Jantantra Ka Janma"?',
    $json$[{"key":"A","text_hi":"तीस कोटि","text_en":"Thirty crore"},{"key":"B","text_hi":"तैंतीस कोटि","text_en":"Thirty-three crore"},{"key":"C","text_hi":"पचास कोटि","text_en":"Fifty crore"},{"key":"D","text_hi":"सौ कोटि","text_en":"Hundred crore"}]$json$::jsonb, 'B',
    '1950 में भारतीय गणतंत्र के समय देश की अनुमानित जनसंख्या।', 'India population around the founding of the Republic in 1950.',
    '"तैंतीस कोटि जनता के सिर पर मुकुट धरो" — दिनकर ने 33 करोड़ प्रजा के राज्याभिषेक का आह्वान किया है।', 'Dinkar calls for crowning thirty-three crore (taintees koti) citizens.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'Exam Pool: पंत ज्ञानपीठ कृति', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2021',
    '"प्रकृति के सुकुमार कवि" सुमित्रानंदन पंत को किस रचना पर भारतीय ज्ञानपीठ पुरस्कार मिला?',
    'For which collection did Sumitranandan Pant win the Jnanpith Award?',
    $json$[{"key":"A","text_hi":"ग्राम्या","text_en":"Gramya"},{"key":"B","text_hi":"युगांत","text_en":"Yugant"},{"key":"C","text_hi":"चिदंबरा","text_en":"Chidambara"},{"key":"D","text_hi":"उच्छ्वास","text_en":"Uchchhvas"}]$json$::jsonb, 'C',
    '1968 में हिंदी का पहला ज्ञानपीठ पुरस्कार पाने वाली कृति।', 'Winner of the first Jnanpith Award in Hindi literature (1968).',
    'सुमित्रानंदन पंत को "चिदंबरा" पर 1968 में हिंदी का प्रथम भारतीय ज्ञानपीठ पुरस्कार मिला था।', 'Pant won the first Hindi Jnanpith Award for Chidambara.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'Exam Pool: मिट्टी की अबोध मूरतें', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'दिनकर ने "मिट्टी की अबोध मूरतें" किसे कहा है?',
    'Whom has Dinkar described as "innocent idols of clay"?',
    $json$[{"key":"A","text_hi":"प्राचीन राजाओं को","text_en":"Ancient kings"},{"key":"B","text_hi":"ब्रिटिश अफसरों को","text_en":"British officers"},{"key":"C","text_hi":"शिल्पकारों को","text_en":"Sculptors"},{"key":"D","text_hi":"भारत की सहनशील आम जनता को","text_en":"The patient ordinary people of India"}]$json$::jsonb, 'D',
    'जो जाड़ा-पाला और शोषण चुपचाप सहती रही, पर जागने पर सिंहासन हिला देती है।', 'Those who silently endured centuries of hardship before rising in 1950.',
    'दिनकर ने भारत की सीधी-सादी, सहनशील आम जनता को "मिट्टी की अबोध मूरतें" कहा है।', 'Dinkar uses the phrase for the resilient, long-suffering common citizens of India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'कवि दिनकर की दृष्टि में आज के देवता कौन हैं और वे कहाँ मिलेंगे? "जनतंत्र का जन्म" के आधार पर लिखें।',
    'According to Dinkar in "Jantantra Ka Janma", who are today gods and where will they be found?',
    NULL, NULL,
    'मंदिर-राजप्रासाद का निषेध और सड़क-खेत में किसान-मजदूर की उपस्थिति लिखें।', 'Contrast palaces/temples against stone-breakers on roads and farmers in fields.',
    NULL, NULL,
    'राष्ट्रकवि **रामधारी सिंह दिनकर** की दृष्टि में लोकतांत्रिक भारत के सच्चे देवता **मेहनतकश किसान और मजदूर** हैं। कवि कहते हैं कि उन्हें आरती लेकर मंदिरों, राजमहलों या तहखानों में खोजने की मूर्खता नहीं करनी चाहिए; ये असली देवता तो **सड़कों पर गिट्टी तोड़ते हुए** और **खेतों-खलिहानों में अन्न उपजाते हुए** मिलेंगे।', 'In Rashtrakavi **Dinkar** vision, the true deities of democratic India are **hardworking farmers and labourers**. Rather than searching with lamps inside temples, palaces, or vaults, one finds these real gods **breaking stones on roads** and **toiling in fields and threshing floors**.',
    $json$[{"cue_hi":"मंदिर, राजप्रासाद व तहखाने में नहीं","cue_en":"Not in temples, palaces, or vaults"},{"cue_hi":"किसान व मजदूर — सड़कों पर गिट्टी व खेत-खलिहान में","cue_en":"Farmers & workers in fields and roads"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"असली देवता के रूप में किसान और मजदूर की पहचान","criterion_en":"Identifies farmers and labourers as true deities"},{"step_no":2,"marks":1,"criterion_hi":"उनके मिलने के स्थान (सड़कों पर गिट्टी तोड़ते व खेत-खलिहान) का उल्लेख","criterion_en":"States exact places: breaking road stones and working fields"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0009-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch9', 'दीर्घ उत्तरीय समीक्षा (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"स्वदेशी", "भारतमाता" और "जनतंत्र का जन्म" कविताओं के माध्यम से पराधीन भारत से स्वतंत्र गणतंत्र तक की राष्ट्रीय चेतना की यात्रा का सविस्तार वर्णन कीजिए।',
    'Trace the evolution of Indian national consciousness from colonial subjugation to the birth of the Republic across Swadeshi, Bharatmata, and Jantantra Ka Janma.',
    NULL, NULL,
    'तीनों कविताओं को क्रमवार जोड़ें: सांस्कृतिक जागरण (प्रेमघन) -> आर्थिक-नैतिक पीड़ा व अहिंसा (पंत) -> लोकतांत्रिक विजय (दिनकर)।', 'Connect the three stages sequentially: cultural awakening -> rural suffering & Ahimsa -> democratic sovereignty.',
    NULL, NULL,
    '**गोधूलि भाग-2** की ये तीनों कविताएँ भारतीय स्वाधीनता और लोकतंत्र के क्रमिक विकास का जीवंत इतिहास हैं:

1. **सांस्कृतिक आत्मगौरव का आह्वान (प्रेमघन — स्वदेशी):** 19वीं सदी में प्रेमघन ने चेताया कि विदेशी वस्तुओं, अंग्रेजी भाषा और चापलूसी (**डफाली** प्रवृत्ति) ने भारतीयता को मिटा दिया है। स्वाधीनता की पहली शर्त अपनी भाषा और संस्कृति पर गर्व करना है।
2. **ग्रामीण यथार्थ और अहिंसा की शक्ति (पंत — भारतमाता):** 1940 के दशक में पंत ने दिखाया कि असली भारत गाँवों में बसता है, जहाँ तीस करोड़ संतानें शोषित व अर्ध-क्षुधित हैं। परंतु गांधीजी के सत्य और **अहिंसा रूपी अमृत** से भारतमाता विश्व को नया प्रकाश दे रही है।
3. **विराट जनतंत्र का शंखनाद (दिनकर — जनतंत्र का जन्म):** 26 जनवरी 1950 को बिहार के राष्ट्रकवि दिनकर ने घोषित किया कि अब राजा नहीं, **तैंतीस करोड़ प्रजा** सिंहासन की अधिकारी है। **फावड़े और हल** नए राजदंड बनेंगे तथा किसान-मजदूर ही राष्ट्र के सच्चे देवता हैं।
4. **निष्कर्ष:** इस प्रकार यह काव्य-त्रयी हमें स्वदेशी स्वाभिमान, ग्रामीण संवेदनशीलता और श्रमशील लोकतंत्र के आदर्श सिखाती है।', 'These three poems in *Godhuli Part-2* trace India historic journey from cultural awakening to democratic sovereignty:

1. **Cultural Self-Respect (Premghan — Swadeshi):** Warns that aping British dress, English, and sycophancy (*Dafali*) erodes Indian identity; freedom begins with swadeshi pride.
2. **Rural Realism & Ahimsa (Pant — Bharatmata):** Exposes the poverty of 30 crore rural Indians under colonial rule while celebrating the moral triumph of Gandhi non-violence (*Ahimsa nectar*).
3. **Birth of the Republic (Dinkar — Jantantra Ka Janma):** On 26 January 1950, Dinkar proclaims the sovereignty of 33 crore citizens, elevating spades and ploughs as royal sceptres and honouring farmers and workers as true gods.
4. **Conclusion:** Together they build a complete blueprint of self-reliant, compassionate, and labour-honouring Indian democracy.',
    $json$[{"cue_hi":"स्वदेशी: विदेशी नकल व डफाली पर व्यंग्य","cue_en":"Swadeshi: satire on aping & flattery"},{"cue_hi":"भारतमाता: ग्रामवासिनी, 30 कोटि, अहिंसा अमृत","cue_en":"Bharatmata: village reality & Ahimsa"},{"cue_hi":"जनतंत्र: 33 कोटि प्रजा, फावड़े-हल, किसान-मजदूर देवता","cue_en":"Jantantra: 33 cr citizens, labour gods"},{"cue_hi":"क्रमिक यात्रा: सांस्कृतिक -> नैतिक -> लोकतांत्रिक स्वाधीनता","cue_en":"Arc: cultural -> moral -> democratic freedom"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तीनों कविताओं की ऐतिहासिक भूमिका का स्पष्ट परिचय","criterion_en":"Introduces the patriotic arc across all three poems"},{"step_no":2,"marks":1.5,"criterion_hi":"स्वदेशी (प्रेमघन) व भारतमाता (पंत) का सटीक विश्लेषण","criterion_en":"Explains Swadeshi satire and Bharatmata realism + Ahimsa"},{"step_no":3,"marks":1.5,"criterion_hi":"जनतंत्र का जन्म (दिनकर) के प्रमुख प्रतीकों का वर्णन","criterion_en":"Covers Dinkar 33 crore citizens, sceptres, and labour deities"},{"step_no":4,"marks":1,"criterion_hi":"प्रभावी समकालीन निष्कर्ष एवं शुद्ध भाषा","criterion_en":"Delivers coherent synthesis and clean Hindi prose"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-MIL-HI-CH10 — Kavya Khand Part 3 — Agyeya, Kunwar Narayan & Viren Dangwal
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड भाग-3 (अज्ञेय, कुँवर नारायण, डंगवाल)",
  "title_en": "30-Second Mindmap: Kavya Khand Part 3 (Agyeya, Kunwar Narayan, Dangwal)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin10-root",
    "label_hi": "काव्य खण्ड भाग-3",
    "label_en": "Kavya Khand Part 3",
    "subtitle_hi": "गोधूलि भाग-2 · पाठ 7–9 · आधुनिक संवेदना व चेतावनी",
    "subtitle_en": "Godhuli Part-2 · Poems 7–9 · Modern Warnings"
  },
  "branches": [
    {
      "id": "hin10-b1",
      "label_hi": "1. अज्ञेय — हिरोशिमा (सदानीरा)",
      "label_en": "1. Agyeya — Hiroshima",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin10-b1a",
          "label_hi": "1911–1987 (कुशीनगर); प्रयोगवाद के प्रवर्तक; तारसप्तक; कितनी नावों में कितनी बार (ज्ञानपीठ)",
          "label_en": "1911–1987 (Kushinagar); Prayogvad pioneer; Jnanpith winner"
        },
        {
          "id": "hin10-b1b",
          "label_hi": "मानव-निर्मित सूरज (परमाणु बम); नगर के चौक पर धूप; पत्थरों पर झुलसी मानव-छायाएँ",
          "label_en": "Man-made sun (atom bomb); scorched human shadows on stone"
        }
      ]
    },
    {
      "id": "hin10-b2",
      "label_hi": "2. कुँवर नारायण — एक वृक्ष की हत्या",
      "label_en": "2. Kunwar Narayan — Murder of a Tree",
      "color": "#059669",
      "children": [
        {
          "id": "hin10-b2a",
          "label_hi": "1927–2017 (लखनऊ); संग्रह: इन दिनों; आत्मजयी, चक्रव्यूह; ज्ञानपीठ 2005",
          "label_en": "1927–2017 (Lucknow); from In Dinon; Atmajayi; Jnanpith 2005"
        },
        {
          "id": "hin10-b2b",
          "label_hi": "बूढ़ा चौकीदार वृक्ष; नदियों-हवा-भोजन-जंगल और मनुष्य को जंगल होने से बचाना है",
          "label_en": "Old guard tree; save rivers, air, food, forests & humanity"
        }
      ]
    },
    {
      "id": "hin10-b3",
      "label_hi": "3. वीरेन डंगवाल — हमारी नींद",
      "label_en": "3. Viren Dangwal — Our Sleep",
      "color": "#D97706",
      "children": [
        {
          "id": "hin10-b3a",
          "label_hi": "1947–2015 (टिहरी गढ़वाल); दुश्चक्र में स्रष्टा (साहित्य अकादमी), इसी दुनिया में",
          "label_en": "1947–2015 (Tehri Garhwal); Dushchakra Mein Srashta (Sahitya Akademi)"
        },
        {
          "id": "hin10-b3b",
          "label_hi": "नींद के दौरान पेड़-अंकुर व मक्खी का जीवन चक्र; गरीब बस्ती में धमाके से देवी जागरण; हठीला जीवन",
          "label_en": "Sprouts & fly life cycle during sleep; resilient life & clean refusal"
        }
      ]
    },
    {
      "id": "hin10-b4",
      "label_hi": "4. BSEB उच्च-अंक परीक्षा सूत्र",
      "label_en": "4. BSEB High-Yield Exam Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin10-b4a",
          "label_hi": "6 अगस्त 1945 हिरोशिमा (जापान); \"सूरज\" = परमाणु बम; वृक्ष का हथियार = राइफल-सी सूखी डाल",
          "label_en": "6 Aug 1945 Hiroshima (Japan); Sun = Atom Bomb; Dry branch = Rifle"
        },
        {
          "id": "hin10-b4b",
          "label_hi": "स्रोत: हिरोशिमा (सदानीरा), वृक्ष (इन दिनों), हमारी नींद (दुश्चक्र में स्रष्टा)",
          "label_en": "Sources: Sadanira, In Dinon, Dushchakra Mein Srashta"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin10-sec1",
    "order": 1,
    "heading_hi": "1. आधुनिक मानवीय संकट के तीन कवि: विज्ञान, पर्यावरण और सामाजिक चेतना",
    "heading_en": "1. Three Modern Poets of Crisis: Nuclear War, Ecology & Civic Awakening",
    "analogy_hi": "आज हमारे सामने तीन सबसे बड़े खतरे हैं — परमाणु हथियारों का विनाश (**अज्ञेय**), पेड़ों की अंधाधुंध कटाई और प्रदूषण (**कुँवर नारायण**), तथा अत्याचार के सामने आँख बंद कर सोते रहना (**वीरेन डंगवाल**)। ये तीनों कविताएँ मानो भविष्य को बचाने की तीन लाल बत्तियाँ हैं!",
    "analogy_en": "Humanity faces three existential alarms: destructive nuclear power (**Agyeya**), relentless deforestation and pollution (**Kunwar Narayan**), and complacent slumber while injustice grows (**Viren Dangwal**).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अज्ञेय, कुँवर नारायण व वीरेन डंगवाल — संपूर्ण BSEB तुलना तालिका",
      "title_en": "Agyeya, Kunwar Narayan & Viren Dangwal — Complete BSEB Table",
      "headers_hi": [
        "कवि व जन्म-मृत्यु",
        "मूल संग्रह (स्रोत)",
        "प्रमुख सम्मान व कृतियाँ",
        "कविता की मुख्य चेतावनी"
      ],
      "headers_en": [
        "Poet & Dates",
        "Source Collection",
        "Awards & Works",
        "Core Warning"
      ],
      "rows": [
        {
          "cells_hi": [
            "स.ही. वात्स्यायन अज्ञेय (1911–1987, कुशीनगर)",
            "सदानीरा (कविता: हिरोशिमा)",
            "ज्ञानपीठ (कितनी नावों में कितनी बार), साहित्य अकादमी (आँगन के पार द्वार), शेखर: एक जीवनी",
            "मानव-रचित परमाणु सूरज स्वयं मनुष्य को भाप बनाकर सोख लेता है।"
          ],
          "cells_en": [
            "S.H. Vatsyayan Agyeya (1911–1987)",
            "Sadanira (Hiroshima)",
            "Jnanpith, Sahitya Akademi, Shekhar: Ek Jivani",
            "Man-made nuclear sun vaporizes humanity itself."
          ]
        },
        {
          "cells_hi": [
            "कुँवर नारायण (1927–2017, लखनऊ)",
            "इन दिनों (कविता: एक वृक्ष की हत्या)",
            "ज्ञानपीठ (2005), साहित्य अकादमी, आत्मजयी, चक्रव्यूह",
            "वृक्षों के कटने से नदी, हवा, भोजन, जंगल और मनुष्यता सब खतरे में हैं।"
          ],
          "cells_en": [
            "Kunwar Narayan (1927–2017)",
            "In Dinon (Ek Vriksha Ki Hatya)",
            "Jnanpith (2005), Atmajayi, Chakravyuh",
            "Killing trees threatens rivers, air, food, forests, and human values."
          ]
        },
        {
          "cells_hi": [
            "वीरेन डंगवाल (1947–2015, टिहरी गढ़वाल)",
            "दुश्चक्र में स्रष्टा (कविता: हमारी नींद)",
            "साहित्य अकादमी (दुश्चक्र में स्रष्टा), इसी दुनिया में, स्याही ताल",
            "हमारी बेखबर नींद में अत्याचारी सक्रिय रहते हैं, पर हठीला जीवन संघर्ष जारी रखता है।"
          ],
          "cells_en": [
            "Viren Dangwal (1947–2015)",
            "Dushchakra Mein Srashta (Hamari Neend)",
            "Sahitya Akademi, Isi Duniya Mein",
            "While we sleep, oppressors prepare, yet stubborn life keeps pushing forward."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड OMR के अचूक साहित्यिक तथ्य\n- **अज्ञेय:** पूरा नाम **सच्चिदानंद हीरानंद वात्स्यायन 'अज्ञेय'**। जन्म 7 मार्च 1911, कसया (कुशीनगर, उ.प्र.)। **प्रयोगवाद** के सूत्रधार और **तारसप्तक (1943)** के संपादक। *हिरोशिमा* रेलगाड़ी में बैठे-बैठे जापान यात्रा के अनुभव पर लिखी गई और **सदानीरा** में संकलित है।\n- **कुँवर नारायण:** जन्म 19 सितंबर 1927, लखनऊ। संवेदनशील नागर चेतना के कवि। *एक वृक्ष की हत्या* उनके संग्रह **इन दिनों** से संकलित है। उन्हें **2005 का भारतीय ज्ञानपीठ** तथा साहित्य अकादमी पुरस्कार मिला।\n- **वीरेन डंगवाल:** जन्म 5 अगस्त 1947, कीर्तिनगर (टिहरी गढ़वाल)। *हमारी नींद* कविता उनके साहित्य अकादमी पुरस्कृत संग्रह **दुश्चक्र में स्रष्टा** से संकलित है।",
    "concept_md_en": "### High-Yield OMR Facts\n- **Agyeya:** Pioneer of *Prayogvad* and editor of *Tarsaptak* (1943); *Hiroshima* is compiled in *Sadanira*.\n- **Kunwar Narayan:** Urban humanist and environmental voice; *Ek Vriksha Ki Hatya* comes from *In Dinon*.\n- **Viren Dangwal:** Contemporary realist poet; *Hamari Neend* comes from his Sahitya Akademi-winning collection *Dushchakra Mein Srashta*.",
    "exam_tip_hi": "तीनों संग्रह रट लें — **हिरोशिमा -> सदानीरा**, **एक वृक्ष की हत्या -> इन दिनों**, **हमारी नींद -> दुश्चक्र में स्रष्टा**! हर साल इनमें से 1–2 OMR प्रश्न पक्के आते हैं।",
    "exam_tip_en": "Memorize the 3 source anthologies: **Hiroshima -> Sadanira**, **Ek Vriksha Ki Hatya -> In Dinon**, **Hamari Neend -> Dushchakra Mein Srashta**.",
    "glossary_terms": [
      {
        "term_hi": "प्रयोगवाद",
        "term_en": "Prayogvad (Experimentalism)",
        "pronunciation_hi": "प्र-योग-वाद",
        "definition_hi": "अज्ञेय द्वारा 1943 में तारसप्तक से आरंभ आधुनिक हिंदी काव्य-धारा जिसमें नए बिंब और प्रतीकों का प्रयोग हुआ।",
        "definition_en": "Modern Hindi poetic movement launched by Agyeya in 1943 emphasizing fresh imagery and experimentation."
      },
      {
        "term_hi": "सदानीरा",
        "term_en": "Sadanira",
        "pronunciation_hi": "स-दा-नी-रा",
        "definition_hi": "अज्ञेय की संपूर्ण कविताओं का प्रसिद्ध संकलन, जिसमें \"हिरोशिमा\" संकलित है।",
        "definition_en": "Collected poems of Agyeya containing \"Hiroshima\"."
      }
    ],
    "quick_check": {
      "q_hi": "वीरेन डंगवाल को किस काव्य-संग्रह पर साहित्य अकादमी पुरस्कार प्राप्त हुआ था?",
      "q_en": "For which collection did Viren Dangwal win the Sahitya Akademi Award?",
      "answer_hi": "**दुश्चक्र में स्रष्टा** (जिसमें \"हमारी नींद\" कविता संकलित है)।",
      "answer_en": "**Dushchakra Mein Srashta** (source of \"Hamari Neend\")."
    }
  },
  {
    "id": "hin10-sec2",
    "order": 2,
    "heading_hi": "2. अज्ञेय — \"हिरोशिमा\": मानव-रचित सूरज और झुलसे पत्थरों की साखी",
    "heading_en": "2. Agyeya — \"Hiroshima\": The Man-Made Sun & Scorched Stone Shadows",
    "analogy_hi": "प्रकृति का सूरज पूर्व में क्षितिज से उगकर जीवन देता है और शाम को ढल जाता है। लेकिन 6 अगस्त 1945 को जापान के **हिरोशिमा** शहर के बीचोबीच एक ऐसा नकली **सूरज (परमाणु बम)** निकला, जो कुछ ही सेकंडों में उगकर अस्त हो गया और लाखों जीवित मनुष्यों को **भाप** बनाकर केवल पत्थरों पर उनकी काली **छाया** छोड़ गया!",
    "analogy_en": "The natural sun rises at the horizon to nurture life. On 6 August 1945, a terrifying man-made sun (the atomic bomb) exploded right in the city square of Hiroshima — rising and vanishing in a flash while turning living people into vapor and etching their dark shadows onto stone.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "हिरोशिमा त्रासदी का काव्य-क्रम (अज्ञेय)",
      "title_en": "Poetic Progression of the Hiroshima Tragedy (Agyeya)",
      "direction": "LR",
      "steps": [
        {
          "id": "hr1",
          "label_hi": "नगर के चौक पर सूरज",
          "label_en": "Sun at City Square",
          "detail_hi": "क्षितिज से नहीं, फटी मिट्टी से बरसी प्रचंड धूप",
          "detail_en": "Not from the horizon, blistering glare burst from torn earth",
          "accent": "amber"
        },
        {
          "id": "hr2",
          "label_hi": "दिशाहीन छायाएँ",
          "label_en": "Directionless Shadows",
          "detail_hi": "काल-सूर्य के रथ के पहियों-सा चारों ओर प्रहार",
          "detail_en": "Death-chariot wheels struck in every direction at once",
          "accent": "indigo"
        },
        {
          "id": "hr3",
          "label_hi": "मनुष्य भाप बना",
          "label_en": "Humanity Vaporized",
          "detail_hi": "मानव का रचा सूरज मानव को भाप बनाकर सोख गया",
          "detail_en": "The sun invented by man evaporated man himself",
          "accent": "emerald"
        },
        {
          "id": "hr4",
          "label_hi": "पत्थरों पर साखी",
          "label_en": "Testimony on Stones",
          "detail_hi": "झुलसे पत्थरों व उजड़ी सड़कों पर आज भी छायाएँ लिखी हैं",
          "detail_en": "Scorched stones still bear human silhouettes as silent witness",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "hr1",
          "to": "hr2",
          "label_hi": "विस्फोट",
          "label_en": "Blast"
        },
        {
          "from": "hr2",
          "to": "hr3",
          "label_hi": "विनाश",
          "label_en": "Annihilation"
        },
        {
          "from": "hr3",
          "to": "hr4",
          "label_hi": "अमर साक्ष्य",
          "label_en": "Eternal Witness"
        }
      ]
    },
    "concept_md_hi": "### \"हिरोशिमा\" के प्रमुख प्रतीकात्मक प्रश्न और उत्तर\n- **प्रज्ज्वलित क्षण की दोपहरी:** परमाणु विस्फोट का वह क्षण इतना भयावह था कि उसका उदय और अस्त एक ही पल में हो गया — जैसे **काल-सूर्य के रथ के पहिए** टूटकर दसों दिशाओं में बिखर गए हों।\n- **छायाएँ दिशाहीन क्यों हो गईं?** — सामान्य सूर्य एक दिशा में होता है, इसलिए छाया विपरीत दिशा में लंबी बनती है। पर परमाणु बम नगर के बीचोबीच फटा, जिससे प्रकाश चारों ओर फैला और मानव-छायाएँ **दिशाहीन** होकर हर ओर छितरा गईं।\n- **मानव की साखी (गवाही):** आज भी हिरोशिमा के **झुलसे हुए पत्थरों** और **उजड़ी सड़कों की गच** पर जले हुए मनुष्यों की काली छायाएँ अंकित हैं, जो मानव की ही विध्वंसक बुद्धि की दर्दनाक गवाही दे रही हैं।",
    "concept_md_en": "### Key Analytical Points in \"Hiroshima\"\n- **One Blazing Moment:** Unlike the natural sun, the nuclear flash rose and set in a single fiery noon, scattering destruction like broken wheels of Death chariot.\n- **Directionless Shadows:** Because the blast erupted in the centre of the city square, radiation hit from every angle, leaving shadows scattered without direction.\n- **Silent Witness (*Sakhi*):** Scorched silhouettes imprinted on stone slabs and shattered streets testify forever to the horror of unchecked weapons of mass destruction.",
    "exam_tip_hi": "बार-बार पूछा गया PYQ: **मनुष्य की छायाएँ कहाँ और क्यों पड़ी हुई हैं?** उत्तर — हिरोशिमा के झुलसे पत्थरों और उजड़ी सड़कों पर, क्योंकि परमाणु बम के प्रचंड ताप ने मनुष्यों को भाप बना दिया और उनकी जली आकृतियाँ पत्थर पर छप गईं।",
    "exam_tip_en": "Frequent PYQ: Human shadows lie imprinted on Hiroshima **scorched stones and ruined streets** as permanent testimony of nuclear vaporisation.",
    "glossary_terms": [
      {
        "term_hi": "साखी",
        "term_en": "Sakhi",
        "pronunciation_hi": "सा-खी",
        "definition_hi": "साक्षी या प्रत्यक्ष गवाही (पत्थरों पर अंकित छायाएँ मानव-विनाश की साखी हैं)।",
        "definition_en": "Eyewitness testimony (the stone-etched shadows bear witness to human cruelty)."
      },
      {
        "term_hi": "क्षितिज",
        "term_en": "Kshitij",
        "pronunciation_hi": "क्षि-तिज",
        "definition_hi": "वह काल्पनिक रेखा जहाँ धरती और आकाश मिलते हुए प्रतीत होते हैं।",
        "definition_en": "The horizon where earth and sky appear to meet."
      }
    ],
    "quick_check": {
      "q_hi": "अज्ञेय की \"हिरोशिमा\" कविता में \"सूरज\" किसका प्रतीक है और वह कहाँ निकला था?",
      "q_en": "What does \"Suraj\" symbolize in Hiroshima and where did it appear?",
      "answer_hi": "यहाँ \"सूरज\" **परमाणु बम** का प्रतीक है, जो क्षितिज पर नहीं बल्कि **नगर के चौक** में निकला था।",
      "answer_en": "It symbolizes the **atomic bomb**, erupting in the **city square** rather than the horizon."
    }
  },
  {
    "id": "hin10-sec3",
    "order": 3,
    "heading_hi": "3. कुँवर नारायण — \"एक वृक्ष की हत्या\": बूढ़ा चौकीदार और पाँच महासंकट",
    "heading_en": "3. Kunwar Narayan — \"Ek Vriksha Ki Hatya\": The Old Watchman & Five Ecological Alarms",
    "analogy_hi": "बिहार के लगभग हर गाँव के दरवाज़े पर एक पुराना नीम, आम या पीपल का पेड़ दादाजी की तरह खड़ा होकर धूप-लू से घर की रखवाली करता है। जब कोई उसे कुल्हाड़ी से काट डालता है, तो वह केवल लकड़ी काटना नहीं बल्कि एक **मित्र और चौकीदार की हत्या** है — **कुँवर नारायण** ने यही पीड़ा इस कविता में लिखी है।",
    "analogy_en": "Just as an ancestral neem or mango tree stands guard outside a village home in Bihar like a loyal elder, cutting down a tree is not mere logging — it is the **murder** of a lifelong guardian and friend.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कुँवर नारायण के पाँच पर्यावरण व मानवता रक्षा सूत्र",
      "title_en": "Kunwar Narayan Five Ecological & Humanist Imperatives",
      "caption_hi": "एक वृक्ष की हत्या से शुरू होकर संकट घर, शहर, देश और संपूर्ण मानवता तक फैलता है।",
      "caption_en": "The threat escalates from one cut tree to home, city, nation, nature, and humanity itself.",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 22,
          "width": 175,
          "height": 196,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 105,
          "y": 52,
          "text_hi": "बूढ़ा चौकीदार वृक्ष",
          "text_en": "Old Watchman Tree",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 105,
          "y": 80,
          "text_hi": "खाकी वर्दी (पुरानी छाल)",
          "text_en": "Khaki Bark Uniform",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 106,
          "text_hi": "राइफल-सी सूखी डाल",
          "text_en": "Dry Branch like Rifle",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 132,
          "text_hi": "फूल-पत्तीदार पगड़ी",
          "text_en": "Leafy Turban Crown",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 158,
          "text_hi": "फटा-पुराना जूता (जड़ें)",
          "text_en": "Old Boots (Roots)",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 188,
          "text_hi": "संवाद: कौन? — दोस्त!",
          "text_en": "Call: Who? — Friend!",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 198,
          "y1": 120,
          "x2": 248,
          "y2": 120,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 254,
          "y": 18,
          "width": 368,
          "height": 36,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 438,
          "y": 41,
          "text_hi": "1. नदियों को नाला हो जाने से बचाना है",
          "text_en": "1. Save rivers from turning into drains",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 254,
          "y": 61,
          "width": 368,
          "height": 36,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 438,
          "y": 84,
          "text_hi": "2. हवा को धुआँ हो जाने से बचाना है",
          "text_en": "2. Save air from turning into smoke",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 254,
          "y": 104,
          "width": 368,
          "height": 36,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 438,
          "y": 127,
          "text_hi": "3. खाने को ज़हर हो जाने से बचाना है",
          "text_en": "3. Save food from turning into poison",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 254,
          "y": 147,
          "width": 368,
          "height": 36,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 438,
          "y": 170,
          "text_hi": "4. जंगल को मरुस्थल हो जाने से बचाना है",
          "text_en": "4. Save forests from turning into desert",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 254,
          "y": 190,
          "width": 368,
          "height": 36,
          "rx": 8,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 1.8
        },
        {
          "kind": "label",
          "x": 438,
          "y": 213,
          "text_hi": "5. मनुष्य को जंगल हो जाने से बचाना है",
          "text_en": "5. Save humans from turning into savages",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### \"एक वृक्ष की हत्या\" का संवेदनशील विश्लेषण\n- **बूढ़े चौकीदार का रूपक:** कवि जब इस बार घर लौटे तो दरवाज़े पर तैनात **बूढ़ा चौकीदार वृक्ष** कटा हुआ था। कवि ने वृक्ष का मानवीकरण किया है — पुरानी चमड़े-सी खुरदुरी खाकी छाल उसकी वर्दी, **सूखी डाल राइफल**, फूल-पत्ते उसकी पगड़ी और फैली जड़ें **फटा-पुराना जूता** थीं। धूप-बारिश व सर्दी में वह खाकी वर्दी में मुस्कुराता तैनात रहता था।\n- **अविस्मरणीय संवाद:** कवि के आने पर वृक्ष दूर से ललकारता — *\"कौन?\"* और कवि जवाब देते — *\"दोस्त!\"* यह प्रकृति और मनुष्य के आत्मीय मैत्री-संबंध का जीवंत प्रतीक है।\n- **अंदेशों की शृंखला:** कवि कहते हैं कि घर को **लुटेरों** से, शहर को **नादिरों** (विनाशक आक्रांताओं) से और देश को **देश के दुश्मनों** से बचाना है।\n- **पर्यावरण व मानवता की पुकार:** अंत में कवि पाँच महासंकटों से चेताते हैं — नदियों को नाला, हवा को धुआँ, खाने को ज़हर, जंगल को मरुस्थल और सबसे बढ़कर **मनुष्य को जंगल (असभ्य व हिंसक)** होने से बचाना है!",
    "concept_md_en": "### Key Themes of \"Ek Vriksha Ki Hatya\"\n- **Personification as Watchman:** The old tree outside the poet door wore rough khaki bark, shouldered a dry branch like a rifle, crowned itself with a leafy turban, and wore worn roots like old boots. Its warm greeting (*Who? — Friend!*) symbolized deep companionship.\n- **Escalating Threats:** Just as homes must be guarded from robbers, cities from invaders (*Nadirs*), and nations from internal enemies, we must save rivers from becoming drains, air from smoke, food from poison, forests from desert, and **humans from turning into jungle (barbarism)**.",
    "exam_tip_hi": "BSEB PYQ (2020, 2023, 2025): **कवि ने वृक्ष को बूढ़ा चौकीदार क्यों कहा है?** तथा **मनुष्य को जंगल होने से बचाने का क्या अर्थ है?** (अर्थ: संवेदनहीन, हिंसक व स्वार्थी बर्बरता से मनुष्यता की रक्षा)।",
    "exam_tip_en": "Top PYQ: Saving **humans from becoming jungle** means protecting human empathy and civilization from cruel, selfish barbarism.",
    "glossary_terms": [
      {
        "term_hi": "नादिरों",
        "term_en": "Nadiron",
        "pronunciation_hi": "ना-दि-रों",
        "definition_hi": "नादिरशाह जैसे निर्दयी, विनाशक और लुटेरे आक्रांता (कवि शहर को नादिरों से बचाने की बात करते हैं)।",
        "definition_en": "Ruthless destroyers/plunderers like Nadir Shah threatening cities."
      },
      {
        "term_hi": "मरुस्थल",
        "term_en": "Marusthal",
        "pronunciation_hi": "म-रु-स्थ-ल",
        "definition_hi": "रेगिस्तान या वनस्पति-विहीन बंजर भूमि।",
        "definition_en": "Barren desert devoid of trees and water."
      }
    ],
    "quick_check": {
      "q_hi": "वृक्ष और कवि के बीच संवाद कैसे होता था?",
      "q_en": "How did the tree and the poet greet each other?",
      "answer_hi": "वृक्ष दूर से ललकारता — **\"कौन?\"** और कवि आत्मीयता से उत्तर देते — **\"दोस्त!\"**",
      "answer_en": "The tree called out **\"Who?\"** and the poet replied **\"Friend!\"**"
    }
  },
  {
    "id": "hin10-sec4",
    "order": 4,
    "heading_hi": "4. वीरेन डंगवाल — \"हमारी नींद\": आलस्य के पार हठीला जीवन और साफ इनकार",
    "heading_en": "4. Viren Dangwal — \"Hamari Neend\": Stubborn Life & Courageous Refusal",
    "analogy_hi": "जब हम रात में आराम से सो जाते हैं, तब क्या दुनिया रुक जाती है? नहीं! ज़मीन के अंदर दबा छोटा-सा बीज अपनी फूली हुई छत को कोमल सींगों से धकेलकर बाहर निकलता है, तो दूसरी तरफ चालाक अत्याचारी भी अपनी साज़िशें रचते रहते हैं। **वीरेन डंगवाल** की कविता **\"हमारी नींद\"** हमें उसी सुविधाभोगी नींद से जगाती है!",
    "analogy_en": "The world does not pause while we sleep comfortably. Underground, a tiny sprout pushes open the hardened seed-coat with tender horns, while oppressors simultaneously tighten their grip — Viren Dangwal calls us to wake up and refuse injustice.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "\"हमारी नींद\" कविता के दो समानांतर दृश्य (सृजन बनाम शोषण)",
      "title_en": "Two Parallel Realities During \"Our Sleep\"",
      "headers_hi": [
        "सकारात्मक जीवन-प्रवाह (प्रकृति व प्रतिरोध)",
        "नकारात्मक शोषण व सामाजिक विडंबना"
      ],
      "headers_en": [
        "Resilient Life & Resistance",
        "Exploitation & Social Irony"
      ],
      "rows": [
        {
          "cells_hi": [
            "पेड़ कुछ इंच और पौधे कुछ सूत बढ़ गए",
            "दंगे, आगज़नी और बमबारी में कई नवजात शिशु मारे गए"
          ],
          "cells_en": [
            "Trees grew inches and saplings grew steadily",
            "Many infants perished in riots, arson, and bombings"
          ]
        },
        {
          "cells_hi": [
            "अंकुर ने कोमल सींगों से बीज की फूली छत धकेली",
            "गरीब बस्तियों में भी लाउडस्पीकर पर धमाके से देवी जागरण"
          ],
          "cells_en": [
            "Sprouts pushed open seed-coats with tender horns",
            "Loudspeaker spectacle masking poverty in poor slums"
          ]
        },
        {
          "cells_hi": [
            "एक मक्खी का संपूर्ण जीवन-क्रम पूरा हुआ",
            "अत्याचारियों ने शोषण के सभी साधन (हथियार व तंत्र) जुटा लिए"
          ],
          "cells_en": [
            "A fly completed its entire life cycle",
            "Oppressors assembled every tool of domination"
          ]
        },
        {
          "cells_hi": [
            "हठीला जीवन आगे बढ़ता है; अनेक लोग साफ व मजबूत इनकार करते हैं",
            "सुविधाभोगी समाज आरामपसंद नींद (बेपरवाही) में डूबा रहता है"
          ],
          "cells_en": [
            "Stubborn life marches on; brave voices issue firm refusal",
            "Privileged society stays trapped in complacent slumber"
          ]
        }
      ]
    },
    "concept_md_hi": "### \"हमारी नींद\" के गूढ़ संकेत और बोर्ड बिंदु\n- **\"हमारी नींद\" किसका प्रतीक है?** — यह केवल रात की शारीरिक नींद नहीं, बल्कि मध्यवर्ग के **आलस्य, सुविधाभोगिता और सामाजिक बेपरवाही** का प्रतीक है।\n- **अंकुर और मक्खी का जीवन-क्रम:** एक ओर प्रकृति का **हठीला जीवन** निरंतर चलता है — अंकुर अपने कोमल सींगों से सख्त बीज-छत तोड़कर उग आता है और मक्खी जन्म-मरण का पूरा चक्र पूरा कर लेती है।\n- **गरीब बस्तियों में देवी जागरण:** कवि तीखा सामाजिक व्यंग्य करते हैं कि गरीब बस्तियों में बुनियादी सुविधाएँ नहीं हैं, फिर भी अंधविश्वास व शोरगुल वाले लाउडस्पीकर पर धमाके से देवी जागरण होता है — यह जनता का ध्यान असली समस्याओं से भटकाने का प्रतीक है।\n- **आशा की किरण (साफ इनकार):** यद्यपि **अत्याचारियों** ने हर साधन जुटा लिया है, फिर भी कवि निराश नहीं हैं। वे कहते हैं कि बहुत-से जागरूक लोग अभी भी अन्याय के विरुद्ध **साफ और मजबूत इनकार** करना नहीं भूले हैं!",
    "concept_md_en": "### Core Insights of \"Hamari Neend\"\n- **Symbol of Sleep:** Represents middle-class complacency and indifference to social injustice.\n- **Stubborn Life Force:** Tender sprouts break tough seed-coats and a fly completes its entire life cycle without waiting for us.\n- **Slum Loudspeaker Irony:** Blaring spectacles in impoverished slums highlight how distraction and superstition divert attention from real deprivation.\n- **Hope in Refusal:** Despite tyrants accumulating all instruments of power, courageous citizens have not forgotten how to say a **clean, firm NO**.",
    "exam_tip_hi": "BSEB PYQ (2021, 2024): **कवि किन अत्याचारियों की बात करता है?** उत्तर — वे स्वार्थी व शोषक शक्तियाँ जो दंगे, आगज़नी, बमबारी और अंधविश्वास के सहारे गरीब जनता का शोषण करती हैं।",
    "exam_tip_en": "PYQ highlight: **Oppressors (atyachari)** refer to exploitative forces fanning riots, violence, and distraction while amassing instruments of control.",
    "glossary_terms": [
      {
        "term_hi": "हठीला जीवन",
        "term_en": "Hathila Jivan",
        "pronunciation_hi": "ह-ठी-ला जी-वन",
        "definition_hi": "बाधाओं और अत्याचार के बावजूद हार न मानने वाली अदम्य जिजीविषा।",
        "definition_en": "Indomitable, stubborn life-force that refuses to surrender to hardship."
      },
      {
        "term_hi": "साफ इनकार",
        "term_en": "Saaf Inkar",
        "pronunciation_hi": "साफ इन-कार",
        "definition_hi": "अन्याय, शोषण और तानाशाही के विरुद्ध जागरूक लोगों का स्पष्ट व साहसी प्रतिरोध।",
        "definition_en": "Clear, resolute refusal and resistance against injustice."
      }
    ],
    "quick_check": {
      "q_hi": "\"हमारी नींद\" कविता में गरीब बस्तियों में क्या हुआ?",
      "q_en": "What happened in the poor settlements during our sleep?",
      "answer_hi": "गरीब बस्तियों में भी लाउडस्पीकर पर **धमाके से देवी जागरण** हुआ।",
      "answer_en": "A **loud, blaring Devi Jagran** on loudspeakers took place even in poor slums."
    }
  },
  {
    "id": "hin10-sec5-translation",
    "order": 5,
    "heading_hi": "5. प्रमुख काव्यांशों का पंक्ति-दर-पंक्ति सरल भावार्थ (सप्रसंग व्याख्या)",
    "heading_en": "5. Line-by-Line Simple Meaning of Key Stanzas",
    "analogy_hi": "हिरोशिमा, एक वृक्ष की हत्या और हमारी नींद — तीनों मुक्त छंद की आधुनिक कविताएँ हैं, जिनकी पंक्तियाँ संक्षिप्त पर अत्यंत गहरे अर्थ वाली हैं। नीचे सटीक पंक्ति-दर-पंक्ति भावार्थ देखें।",
    "analogy_en": "All three poems are written in crisp modern free verse (*mukt chhand*) packed with deep metaphor. Review each key stanza line-by-line below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "काव्य खण्ड भाग-3: प्रमुख पंक्तियाँ और सरल हिंदी भावार्थ",
      "title_en": "Kavya Khand Part 3: Key Lines & Simple Meanings",
      "headers_hi": [
        "कवि एवं कविता",
        "मूल काव्यांश",
        "सरल हिंदी भावार्थ"
      ],
      "headers_en": [
        "Poet & Poem",
        "Original Lines",
        "Clear Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "अज्ञेय (हिरोशिमा)",
            "एक दिन सहसा सूरज निकला, अरे क्षितिज पर नहीं, नगर के चौक: धूप बरसी पर अंतरिक्ष से नहीं, फटी मिट्टी से।",
            "6 अगस्त 1945 को हिरोशिमा के चौक में अचानक परमाणु बम रूपी सूरज फटा, जिसकी प्रचंड अग्नि धरती चीरकर बरसी।"
          ],
          "cells_en": [
            "Agyeya (Hiroshima)",
            "Ek din sahasa suraj nikla, nagar ke chowk...",
            "Suddenly an atomic sun erupted in the city square, pouring scorching fire from torn earth."
          ]
        },
        {
          "cells_hi": [
            "अज्ञेय (हिरोशिमा)",
            "मानव का रचा हुआ सूरज मानव को भाप बनाकर सोख गया। पत्थर पर लिखी हुई यह जली हुई छाया मानव की साखी है।",
            "मनुष्य द्वारा बनाया गया परमाणु बम स्वयं मनुष्य को भाप बना गया; पत्थरों पर जली छायाएँ मानव-क्रूरता की गवाह हैं।"
          ],
          "cells_en": [
            "Agyeya (Hiroshima)",
            "Manav ka racha hua suraj manav ko bhap banakar sokh gaya...",
            "Man own atomic sun vaporized humans; scorched shadows on stone testify to human destructiveness."
          ]
        },
        {
          "cells_hi": [
            "कुँवर नारायण (वृक्ष)",
            "वही बूढ़ा चौकीदार वृक्ष जो हमेशा मिलता था घर के दरवाजे पर तैनात। राइफल-सी एक सूखी डाल...",
            "दरवाज़े पर खड़ा पुराना वृक्ष मानो खाकी वर्दी व राइफल (सूखी डाल) लिए घर की रखवाली करने वाला बूढ़ा चौकीदार था।"
          ],
          "cells_en": [
            "Kunwar Narayan (Tree)",
            "Wahi budha chaukidar vriksha... rifle-si ek sukhi daal",
            "The ancient tree stood guard at the doorstep like an old watchman with a rifle-like dry branch."
          ]
        },
        {
          "cells_hi": [
            "कुँवर नारायण (वृक्ष)",
            "बचाना है — जंगल को मरुस्थल हो जाने से, बचाना है — मनुष्य को जंगल हो जाने से।",
            "पर्यावरण बचाकर जंगलों को रेगिस्तान बनने से रोकना है और संवेदना बचाकर मनुष्य को हिंसक-बर्बर बनने से रोकना है।"
          ],
          "cells_en": [
            "Kunwar Narayan (Tree)",
            "Bachana hai jangal ko marusthal... manushya ko jangal ho jane se",
            "We must keep forests from becoming deserts and keep humanity from degenerating into savagery."
          ]
        },
        {
          "cells_hi": [
            "वीरेन डंगवाल (हमारी नींद)",
            "अंकुर ने अपने नाममात्र कोमल सींगों से धकेलना शुरू की बीज की फूली हुई छत भीतर से।",
            "हमारी नींद के दौरान भी नन्हे अंकुर ने अपने कोमल सिरे से सख्त बीज-आवरण को तोड़कर जीवन का संघर्ष शुरू कर दिया।"
          ],
          "cells_en": [
            "Viren Dangwal (Neend)",
            "Ankur ne apne komal seengon se dhakelna shuru ki beej ki chhat...",
            "Even while we slept, tender sprouts pushed through swollen seed-coats in quiet resilience."
          ]
        },
        {
          "cells_hi": [
            "वीरेन डंगवाल (हमारी नींद)",
            "यानी साधन तो सभी जुटा लिए हैं अत्याचारियों ने, मगर जीवन हठीला फिर भी बढ़ता ही जाता है।",
            "अत्याचारियों के पास शोषण के सभी आधुनिक साधन हैं, फिर भी अदम्य व हठीला जीवन संघर्ष करते हुए आगे बढ़ता है।"
          ],
          "cells_en": [
            "Viren Dangwal (Neend)",
            "Sadhan to sabhi juta liye hain atyachariyon ne, magar jivan hathila...",
            "Though tyrants possess every tool of oppression, stubborn life continues to advance relentlessly."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंकीय सप्रसंग व्याख्या मॉडल\n**काव्यांश:** *\"बचाना है — नदियों को नाला हो जाने से, हवा को धुआँ हो जाने से, खाने को ज़हर हो जाने से; बचाना है — जंगल को मरुस्थल हो जाने से, बचाना है — मनुष्य को जंगल हो जाने से।\"*\n- **प्रसंग:** प्रस्तुत मार्मिक पंक्तियाँ **गोधूलि भाग-2** में संकलित ज्ञानपीठ विजेता कवि **कुँवर नारायण** की कविता **'एक वृक्ष की हत्या'** (*इन दिनों* संग्रह) से उद्धृत हैं।\n- **व्याख्या:** कवि एक बूढ़े वृक्ष के कटने से उपजी वेदना को विश्वव्यापी पर्यावरण संकट से जोड़ते हैं। वे चेतावनी देते हैं कि यदि अंधाधुंध वृक्ष कटाई और औद्योगिक प्रदूषण न रुका तो पवित्र नदियाँ गंदे नाले बन जाएँगी, प्राणवायु धुएँ में बदल जाएगी, रासायनिक कीटनाशकों से भोजन ज़हर हो जाएगा और हरे-भरे जंगल मरुस्थल बन जाएँगे। सबसे गंभीर चेतावनी यह है कि संवेदनहीनता और स्वार्थ के कारण कहीं **मनुष्य स्वयं जंगल (बर्बर और अमानवीय)** न बन जाए।\n- **विशेष:** मुक्त छंद, पुनरुक्ति प्रकाश, *\"मनुष्य को जंगल होने\"* में गहरा प्रतीकात्मक व्यंग्य, सहज खड़ी बोली।",
    "concept_md_en": "### Model 5-Mark Contextual Explanation\n- **Reference:** From Kunwar Narayan *Ek Vriksha Ki Hatya* (*In Dinon*, *Godhuli Part-2*).\n- **Explanation:** Expanding from a single felled tree to planetary crisis, the poet urges us to prevent rivers turning into drains, air into smoke, food into poison, forests into desert, and humanity itself into heartless savagery.\n- **Craft:** Modern free verse, urgent repetition (*bachana hai*), and striking metaphor.",
    "exam_tip_hi": "अज्ञेय की व्याख्या में **\"काल-सूर्य के रथ के पहिए\"** (पौराणिक व आधुनिक बिंब का संगम) का उल्लेख करने पर अतिरिक्त प्रभाव पड़ता है।",
    "exam_tip_en": "Highlighting Agyeya fusion of ancient myth (*Time-Sun chariot wheels*) with modern nuclear reality boosts 5-mark scores.",
    "glossary_terms": [
      {
        "term_hi": "काल-सूर्य",
        "term_en": "Kaal-Surya",
        "pronunciation_hi": "काल सूर्-य",
        "definition_hi": "मृत्यु और महाविनाश लाने वाला परमाणु बम रूपी सूर्य।",
        "definition_en": "The apocalyptic death-sun symbolizing the nuclear explosion."
      },
      {
        "term_hi": "गच",
        "term_en": "Gach",
        "pronunciation_hi": "गच",
        "definition_hi": "सीमेंट या पत्थर से बना पक्का फर्श / सड़क की सतह।",
        "definition_en": "Paved stone or concrete street surface."
      }
    ],
    "quick_check": {
      "q_hi": "कुँवर नारायण के अनुसार शहर को किससे और देश को किससे बचाना है?",
      "q_en": "From whom must cities and the nation be protected according to Kunwar Narayan?",
      "answer_hi": "घर को लुटेरों से, **शहर को नादिरों (विनाशकों) से** और **देश को देश के दुश्मनों से** बचाना है।",
      "answer_en": "Homes from robbers, **cities from Nadirs (destroyers)**, and the **nation from internal enemies**."
    }
  },
  {
    "id": "hin10-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर एवं BSEB PYQ (2018–2025) मास्टर बैंक",
    "heading_en": "6. Complete Textbook Q&As & BSEB PYQ (2018–2025) Master Bank",
    "analogy_hi": "इन तीनों आधुनिक कविताओं से हर साल 2-अंकीय और 5-अंकीय दोनों प्रकार के प्रश्न आते हैं। नीचे गोधूलि अभ्यास के सभी उत्तर और BSEB PYQ एक साथ दिए गए हैं।",
    "analogy_en": "Master every prescribed back-exercise and repeated 2018–2025 BSEB board question for *Hiroshima*, *Ek Vriksha Ki Hatya*, and *Hamari Neend* below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि अभ्यास एवं BSEB PYQ 2018–2025 (काव्य खण्ड भाग-3)",
      "title_en": "Godhuli Exercises & Repeated BSEB PYQ (2018–2025)",
      "headers_hi": [
        "कविता एवं वर्ष",
        "महत्वपूर्ण प्रश्न",
        "सटीक बोर्ड उत्तर बिंदु"
      ],
      "headers_en": [
        "Poem & Year",
        "Important Question",
        "Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "हिरोशिमा (BSEB 2021, 2024)",
            "छायाएँ दिशाहीन सब ओर क्यों पड़ती हैं? स्पष्ट करें।",
            "परमाणु बम नगर के बीचोबीच फटा था; प्रकाश चारों दिशाओं में एक साथ फैलने से छायाएँ दिशाहीन हो गईं।"
          ],
          "cells_en": [
            "Hiroshima (2021, 2024)",
            "Why did shadows fall directionless everywhere?",
            "The bomb exploded right in the city centre, blasting light in all directions simultaneously."
          ]
        },
        {
          "cells_hi": [
            "हिरोशिमा (BSEB 2020, 2023)",
            "प्रज्ज्वलित क्षण की दोपहरी से कवि का क्या आशय है?",
            "परमाणु विस्फोट के उस भीषण क्षण से है जब भयंकर आग व ताप ने पल भर में पूरे नगर को भस्म कर दिया।"
          ],
          "cells_en": [
            "Hiroshima (2020, 2023)",
            "What does the poet mean by \"noon of a blazing moment\"?",
            "The blinding split-second of nuclear detonation that turned the whole city to ash instantly."
          ]
        },
        {
          "cells_hi": [
            "एक वृक्ष की हत्या (BSEB 2019, 2024)",
            "कवि को वृक्ष बूढ़ा चौकीदार क्यों लगता था?",
            "वह सदा दरवाज़े पर खाकी छाल की वर्दी, राइफल-सी डाल व पत्तेदार पगड़ी पहने घर की रखवाली करता था।"
          ],
          "cells_en": [
            "Ek Vriksha (2019, 2024)",
            "Why did the tree seem like an old watchman?",
            "It stood perpetually at the door in rough khaki bark, dry rifle-like branch, and leafy turban."
          ]
        },
        {
          "cells_hi": [
            "एक वृक्ष की हत्या (BSEB 2022, 2025)",
            "कविता का शीर्षक \"एक वृक्ष की हत्या\" क्यों सार्थक है?",
            "वृक्ष जीवित मित्र व संरक्षक है; उसे काटना केवल लकड़ी काटना नहीं बल्कि एक सजीव प्राणी की हत्या है।"
          ],
          "cells_en": [
            "Ek Vriksha (2022, 2025)",
            "Why is the title \"Murder of a Tree\" apt?",
            "A tree is a living protector and friend; felling it is murder rather than mere cutting."
          ]
        },
        {
          "cells_hi": [
            "हमारी नींद (BSEB 2020, 2023)",
            "मक्खी के जीवन-क्रम का कवि द्वारा उल्लेख किए जाने का क्या आशय है?",
            "यह दर्शाना कि हमारी नींद (निष्क्रियता) में भी निम्नतम जीवों तक का जन्म-मरण व संघर्ष निरंतर चलता रहता है।"
          ],
          "cells_en": [
            "Hamari Neend (2020, 2023)",
            "Why does Dangwal mention a fly life cycle?",
            "To show that even the smallest lives complete birth, struggle, and death while we remain asleep."
          ]
        },
        {
          "cells_hi": [
            "हमारी नींद (BSEB 2022, 2024)",
            "कविता के प्रथम अनुच्छेद में कवि एक बिंब की रचना करता है, उसे स्पष्ट करें।",
            "नींद के दौरान पेड़-पौधों के बढ़ने व नन्हे अंकुर द्वारा कोमल सींगों से बीज की फूली छत धकेलने का सजीव बिंब।"
          ],
          "cells_en": [
            "Hamari Neend (2022, 2024)",
            "Explain the opening image of Hamari Neend.",
            "Vivid image of tender sprouts breaking swollen seed-coats while humans remain asleep."
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण गोधूलि अभ्यास प्रश्नोत्तर (अतिरिक्त बिंदु)\n1. **मनुष्य की छायाएँ कहाँ और क्यों पड़ी हुई हैं (हिरोशिमा)?** — हिरोशिमा के झुलसे पत्थरों और उजड़ी सड़कों की गच पर पड़ी हैं क्योंकि परमाणु ताप से शरीर भाप बन गए और उनकी काली परछाइयाँ पत्थर पर स्थायी गवाही बनकर छप गईं।\n2. **घर, शहर और देश के बाद कवि किन चीज़ों को बचाने की बात करता है?** — नदियों को नाला, हवा को धुआँ, भोजन को ज़हर, जंगल को मरुस्थल और मनुष्य को जंगल हो जाने से बचाने की बात करता है।\n3. **कवि गरीब बस्तियों का ही उल्लेख क्यों करता है (हमारी नींद)?** — क्योंकि गरीब बस्तियों में भूख, बीमारी और अशिक्षा जैसी वास्तविक समस्याएँ हैं, फिर भी वहाँ लाउडस्पीकर पर धमाकेदार देवी जागरण करके जनता को वास्तविक संघर्ष से भटकाया जाता है।\n4. **भाषा की बात:** दिशाहीन = दिशा से हीन (अपादान तत्पुरुष); चौकीदार = चौकी + दार (प्रत्यय); अत्याचारी = अति + आचारी (यण् स्वर संधि)।",
    "concept_md_en": "### Extra Textbook Q&A Highlights\n1. **Stone shadows (Hiroshima):** Vaporized bodies left permanent charred silhouettes on Hiroshima stones and streets.\n2. **Five saves (Kunwar Narayan):** Rivers, air, food, forests, and human compassion.\n3. **Poor slums (Dangwal):** Exposes how blaring spectacles mask systemic poverty.\n4. **Grammar:** *Dishahin* (Tatpurusha Samas); *Atyachari* = *ati + achari* (Yan Sandhi).",
    "exam_tip_hi": "व्याकरण का पक्का सवाल: **\"अत्याचार / अत्याचारी\"** का संधि-विच्छेद = **अति + आचार / अति + आचारी** (यण् स्वर संधि)!",
    "exam_tip_en": "Grammar bonus: **Atyachari** splits as **ati + achari** (Yan Svara Sandhi).",
    "glossary_terms": [
      {
        "term_hi": "अंदेशा",
        "term_en": "Andesha",
        "pronunciation_hi": "अन-दे-शा",
        "definition_hi": "भावी खतरे या अनिष्ट की आशंका।",
        "definition_en": "Apprehension or foreboding of impending danger."
      },
      {
        "term_hi": "आगज़नी",
        "term_en": "Agzani",
        "pronunciation_hi": "आग-ज़-नी",
        "definition_hi": "दंगों या हिंसा में घरों-दुकानों में आग लगाने की घटना।",
        "definition_en": "Arson during riots or violent conflict."
      }
    ],
    "quick_check": {
      "q_hi": "अज्ञेय की \"हिरोशिमा\" कविता किस देश की ऐतिहासिक घटना पर आधारित है?",
      "q_en": "Agyeya poem \"Hiroshima\" is based on a tragic event in which country?",
      "answer_hi": "**जापान** (6 अगस्त 1945 को हिरोशिमा नगर पर परमाणु बम विस्फोट)।",
      "answer_en": "**Japan** (the 6 August 1945 atomic bombing of Hiroshima)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "अज्ञेय (हिरोशिमा)",
      "fact_hi": "1911–1987 (कुशीनगर); तारसप्तक (1943); सदानीरा संग्रह; 6 अगस्त 1945 परमाणु विस्फोट।",
      "fact_en": "1911–1987 (Kushinagar); Tarsaptak; Sadanira; 6 Aug 1945 nuclear tragedy."
    },
    {
      "tag": "कुँवर नारायण (वृक्ष)",
      "fact_hi": "1927–2017 (लखनऊ); संग्रह: इन दिनों; आत्मजयी, चक्रव्यूह; ज्ञानपीठ 2005; वृक्ष = बूढ़ा चौकीदार।",
      "fact_en": "1927–2017 (Lucknow); In Dinon; Jnanpith 2005; tree as old watchman."
    },
    {
      "tag": "वीरेन डंगवाल (नींद)",
      "fact_hi": "1947–2015 (टिहरी गढ़वाल); दुश्चक्र में स्रष्टा (साहित्य अकादमी); इसी दुनिया में; हठीला जीवन।",
      "fact_en": "1947–2015 (Tehri Garhwal); Dushchakra Mein Srashta (Sahitya Akademi)."
    },
    {
      "tag": "मुख्य प्रतीक",
      "fact_hi": "सूरज = परमाणु बम; साखी = झुलसे पत्थर की छाया; नादिर = विनाशक; नींद = सामाजिक बेपरवाही।",
      "fact_en": "Sun=atom bomb; Sakhi=stone shadow; Nadir=destroyer; Sleep=complacency."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"एक वृक्ष की हत्या\" का संग्रह \"चक्रव्यूह\" या \"आत्मजयी\" लिख देना।",
      "mistake_en": "Writing Chakravyuh or Atmajayi as the source collection of Ek Vriksha Ki Hatya.",
      "fix_hi": "सही स्रोत **इन दिनों** है; *आत्मजयी* उनका प्रबंध-काव्य है।",
      "fix_en": "Exact source is **In Dinon**; *Atmajayi* is his narrative poem."
    },
    {
      "mistake_hi": "\"हमारी नींद\" को केवल रात की नींद के स्वास्थ्य लाभ पर आधारित कविता समझ लेना।",
      "mistake_en": "Interpreting \"Hamari Neend\" literally as a poem about sleeping habits.",
      "fix_hi": "यह **सुविधाभोगी आलस्य और सामाजिक उदासीनता** पर तीखा राजनीतिक-सामाजिक व्यंग्य है।",
      "fix_en": "It is a socio-political critique of complacent apathy amidst injustice."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "छायाएँ दिशाहीन क्यों हुईं व पत्थरों पर साखी (हिरोशिमा)",
      "topic_en": "Directionless shadows & scorched stone witness (Hiroshima)",
      "years": [
        "2020",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बूढ़ा चौकीदार रूपक व पाँच पर्यावरण चेतावनी (एक वृक्ष की हत्या)",
      "topic_en": "Old watchman metaphor & 5 ecological warnings (Kunwar Narayan)",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अंकुर, मक्खी जीवन-क्रम व गरीब बस्तियों में देवी जागरण (हमारी नींद)",
      "topic_en": "Sprout, fly cycle & slum loudspeaker irony (Viren Dangwal)",
      "years": [
        "2020",
        "2022",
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
  'bseb-10-mil-hi-ch10',
  3,
  'छात्र परमाणु निरस्त्रीकरण (हिरोशिमा), पर्यावरण संरक्षण (एक वृक्ष की हत्या) और सामाजिक सजगता (हमारी नींद) के आधुनिक काव्य-प्रतीकों को समझकर 2M व 5M बोर्ड उत्तर लिख सकेंगे।',
  'Students will analyze modern poetic symbols of nuclear peace, environmental conservation, and civic vigilance for 2M and 5M BSEB answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अज्ञेय की \"हिरोशिमा\": प्राकृतिक सूरज बनाम मानव-रचित सूरज",
    "phase_en": "Agyeya \"Hiroshima\": Natural Sun vs Nuclear Sun",
    "teacher_action_hi": "ब्लैकबोर्ड पर दो स्तंभ बनाकर प्राकृतिक सूर्य (क्षितिज, जीवन, निश्चित छाया) और परमाणु सूर्य (नगर चौक, विनाश, दिशाहीन छाया) की तुलना करें और 6 अगस्त 1945 का संदर्भ दें।",
    "teacher_action_en": "Draw a two-column contrast of the natural sun vs atomic sun on the board with the 6 August 1945 context.",
    "student_check_hi": "छात्रों से पूछें: \"पत्थरों पर लिखी छायाएँ किसकी साखी हैं?\"",
    "student_check_en": "Ask students what the stone-etched silhouettes bear witness to."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "कुँवर नारायण की \"एक वृक्ष की हत्या\": मानवीकरण व 5 महासंकट",
    "phase_en": "Kunwar Narayan \"Ek Vriksha Ki Hatya\": Personification & 5 Alarms",
    "teacher_action_hi": "कक्षा के बाहर दिखने वाले किसी पेड़ से जोड़कर बूढ़े चौकीदार का रूपक (खाकी छाल, राइफल डाल, फटा जूता) समझाएँ और पाँचों \"बचाना है\" सूत्र ब्लैकबोर्ड पर लिखवाएँ।",
    "teacher_action_en": "Relate the old watchman metaphor to a tree outside the school and list all five ecological imperatives on the board.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"मनुष्य को जंगल होने से बचाने का क्या अर्थ है?\"",
    "student_check_en": "Check understanding of saving humans from turning into jungle."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वीरेन डंगवाल की \"हमारी नींद\": अंकुर-बिंब, व्यंग्य व बोर्ड प्रश्नोत्तर",
    "phase_en": "Viren Dangwal \"Hamari Neend\": Sprout Image & Board Practice",
    "teacher_action_hi": "अंकुर के कोमल सींगों से बीज-छत तोड़ने का चित्र बनाकर \"हठीला जीवन\" समझाएँ। फिर तीनों कविताओं के 2-अंकीय PYQ का लिखित अभ्यास कराएँ।",
    "teacher_action_en": "Sketch a sprouting seed pushing upward to illustrate stubborn life; conclude with timed 2-mark PYQ writing.",
    "student_check_hi": "तीनों कविताओं के मूल संग्रहों (सदानीरा, इन दिनों, दुश्चक्र में स्रष्टा) का मौखिक मिलान कराएँ।",
    "student_check_en": "Conduct an oral match of the three poems to their source anthologies."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड काव्य खण्ड भाग-3 मास्टर चार्ट",
    "heading_en": "Blackboard Kavya Khand Part 3 Master Chart",
    "points_hi": [
      "हिरोशिमा (अज्ञेय, सदानीरा) -> 6 अगस्त 1945 -> मानव-रचित सूरज -> पत्थरों पर साखी",
      "एक वृक्ष की हत्या (कुँवर नारायण, इन दिनों) -> बूढ़ा चौकीदार -> कौन? दोस्त!",
      "5 बचाव: नदी-नाला, हवा-धुआँ, खाना-ज़हर, जंगल-मरुस्थल, मनुष्य-जंगल",
      "हमारी नींद (वीरेन डंगवाल, दुश्चक्र में स्रष्टा) -> अंकुर, मक्खी जीवन-क्रम, देवी जागरण, साफ इनकार"
    ],
    "points_en": [
      "Hiroshima (Agyeya, Sadanira) -> 6 Aug 1945 -> Man-made sun -> Stone witness",
      "Ek Vriksha Ki Hatya (Kunwar Narayan, In Dinon) -> Old watchman -> Who? Friend!",
      "5 Saves: Rivers, Air, Food, Forests, Humanity",
      "Hamari Neend (Dangwal, Dushchakra Mein Srashta) -> Sprout, Fly cycle, Clean refusal"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "स्कूल हरियाली व शांति प्रतिज्ञा (5-मिनट समूह गतिविधि)",
    "title_en": "Green Campus & Peace Pledge (5-Min Group Activity)",
    "materials_hi": "केवल चॉक और छात्रों की कॉपी",
    "materials_en": "Chalk and student notebooks",
    "steps_hi": "छात्र जोड़ियों में अपने गाँव के किसी एक पुराने पेड़ का नाम लिखकर कुँवर नारायण की शैली में 3 वाक्य लिखें कि वह पेड़ गाँव की कैसे रखवाली करता है।",
    "steps_en": "In pairs, students pick an old tree in their village and write 3 sentences describing how it guards their community."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीनों कवियों के नाम, मूल संग्रह, प्रमुख पुरस्कार और 5 पर्यावरण बचाव पंक्तियाँ सुंदर अक्षरों में लिखें।",
    "task_en": "Write poet names, source collections, awards, and the 5 ecological save-lines neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "3 लघु उत्तरीय प्रश्न (दिशाहीन छायाएँ, बूढ़ा चौकीदार, मक्खी जीवन-क्रम) 40–50 शब्दों में हल करें।",
    "task_en": "Answer 3 BSEB 2-mark questions in 40–50 words each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "विज्ञान वरदान या अभिशाप? \"हिरोशिमा\" कविता के संदर्भ में 6–8 वाक्यों में अपने विचार लिखें।",
    "task_en": "Write a 6–8 sentence reflection on Science as boon or bane citing \"Hiroshima\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र हिरोशिमा को अमेरिका या चीन का शहर लिख देते हैं।",
    "misconception_en": "Students mistakenly place Hiroshima in the USA or China.",
    "correction_hi": "स्पष्ट याद रखें: हिरोशिमा **जापान** का शहर है जिस पर 6 अगस्त 1945 को अमेरिका ने परमाणु बम गिराया था।",
    "correction_en": "Clarify: Hiroshima is in **Japan**, bombed on 6 August 1945."
  },
  {
    "misconception_hi": "छात्र \"मनुष्य को जंगल होने से बचाना\" का अर्थ \"मनुष्य को जंगल में जाने से रोकना\" लिख देते हैं।",
    "misconception_en": "Students interpret \"saving humans from becoming jungle\" as avoiding forests.",
    "correction_hi": "समझाएँ कि यहाँ \"जंगल होना\" का अर्थ **असभ्य, हिंसक और संवेदनहीन (जंगली)** हो जाना है।",
    "correction_en": "Explain that turning into jungle metaphorically means becoming cruel, uncivilized, and violent."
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
    '10000017-0010-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'संग्रह व कवि फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हिरोशिमा, एक वृक्ष की हत्या और हमारी नींद — तीनों के कवि व मूल काव्य-संग्रह कौन-से हैं?',
    'Name the poets and exact source anthologies for Hiroshima, Ek Vriksha Ki Hatya, and Hamari Neend.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "हिरोशिमा · एक वृक्ष की हत्या · हमारी नींद — कवि और मूल काव्य-संग्रह बताएँ।",
  "front_en": "Match all three poems to their poets and source anthologies.",
  "back_hi": "हिरोशिमा: अज्ञेय (सदानीरा) · एक वृक्ष की हत्या: कुँवर नारायण (इन दिनों) · हमारी नींद: वीरेन डंगवाल (दुश्चक्र में स्रष्टा)।",
  "back_en": "Hiroshima: Agyeya (Sadanira) · Ek Vriksha Ki Hatya: Kunwar Narayan (In Dinon) · Hamari Neend: Viren Dangwal (Dushchakra Mein Srashta).",
  "pronunciation_hi": "स-दा-नी-रा · इन दि-नों · दुश्-चक्र में स्रष्-टा",
  "mnemonic_hi": "ट्रिक: हि-स (हिरोशिमा-सदानीरा), वृ-इ (वृक्ष-इन दिनों), नीं-दु (नींद-दुश्चक्र)!",
  "mnemonic_en": "Mnemonic: Hi-Sa, Vriksha-In Dinon, Neend-Dushchakra."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'प्रतीक व बिंब फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मानव-रचित सूरज, बूढ़ा चौकीदार, नादिरों और हठीला जीवन का प्रतीकात्मक अर्थ क्या है?',
    'Explain the symbolic meaning of Man-made sun, Old watchman, Nadiron, and Hathila Jivan.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मानव-रचित सूरज · बूढ़ा चौकीदार · नादिरों · हठीला जीवन — प्रतीकार्थ बताएँ।",
  "front_en": "Define the 4 core symbols from Kavya Khand Part 3.",
  "back_hi": "मानव-रचित सूरज = परमाणु बम (अज्ञेय) · बूढ़ा चौकीदार = घर के द्वार का पुराना वृक्ष (कुँवर नारायण) · नादिरों = विनाशक आक्रांता · हठीला जीवन = अत्याचार के विरुद्ध अदम्य जिजीविषा (डंगवाल)।",
  "back_en": "Man-made sun = atom bomb · Old watchman = doorstep tree · Nadiron = destroyers · Stubborn life = resilient struggle.",
  "pronunciation_hi": "चौ-की-दार · ना-दि-रों · ह-ठी-ला जी-वन",
  "mnemonic_hi": "तीन चेतावनी = बम (अज्ञेय) + पेड़ (कुँवर नारायण) + नींद से जागो (डंगवाल)!",
  "mnemonic_en": "Three alarms: Bomb (Agyeya) + Tree (Kunwar Narayan) + Wake up (Dangwal)!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'प्रतीक एवं कविता मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के काव्य-प्रतीक को स्तंभ B के सही अर्थ से मिलाएँ:',
    'Match each poetic symbol in Column A with its exact meaning in Column B:',
    NULL, NULL,
    'हिरोशिमा, वृक्ष के अंगों और हमारी नींद के बिंबों को सही जोड़ें।', 'Pair symbols from Hiroshima, the guard tree, and Hamari Neend accurately.',
    'फटी मिट्टी से धूप = परमाणु बम; राइफल-सी डाल = वृक्ष; कोमल सींग = अंकुर; नाला = प्रदूषित नदी।', 'All four symbols match cleanly to their exact poem meanings.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रतीकों को उनके सही भावार्थ से मिलाएँ",
  "instruction_en": "Match the modern poetic symbols to their meanings",
  "pairs": [
    {
      "id": "h10-m1",
      "left_hi": "फटी मिट्टी से बरसी धूप",
      "left_en": "Glare bursting from torn earth",
      "right_hi": "हिरोशिमा पर परमाणु बम विस्फोट",
      "right_en": "Nuclear blast at Hiroshima"
    },
    {
      "id": "h10-m2",
      "left_hi": "राइफल-सी एक सूखी डाल",
      "left_en": "Dry branch like a rifle",
      "right_hi": "बूढ़े चौकीदार वृक्ष का हथियार",
      "right_en": "Weapon of the guard tree"
    },
    {
      "id": "h10-m3",
      "left_hi": "कोमल सींगों से फूली छत धकेलना",
      "left_en": "Pushing seed-coat with tender horns",
      "right_hi": "अंकुर का हठीला जीवन-संघर्ष",
      "right_en": "Sprout stubborn struggle to grow"
    },
    {
      "id": "h10-m4",
      "left_hi": "पत्थर पर लिखी जली छाया",
      "left_en": "Scorched silhouette on stone",
      "right_hi": "मानव की विनाशक क्रूरता की साखी",
      "right_en": "Witness to human destructiveness"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'काव्य-पंक्ति निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'कुँवर नारायण की मानवता-रक्षा वाली प्रसिद्ध अंतिम चेतावनी पंक्ति सजाएँ:',
    'Assemble Kunwar Narayan closing warning about saving humanity:',
    NULL, NULL,
    '"बचाना है" से आरंभ कर "मनुष्य को जंगल हो जाने से" सजाएँ।', 'Start with "बचाना है", then "मनुष्य को जंगल हो जाने से".',
    'सही पंक्ति: "बचाना है मनुष्य को जंगल हो जाने से" — एक वृक्ष की हत्या (कुँवर नारायण)।', 'Exact line: "बचाना है मनुष्य को जंगल हो जाने से".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "कुँवर नारायण की चेतावनी: मनुष्य को जंगल (बर्बर) हो जाने से बचाना है।",
  "prompt_en": "Assemble Kunwar Narayan warning on saving humanity",
  "grammar_formula": "क्रिया (बचाना है) + कर्म (मनुष्य को) + पूरक-क्रिया (जंगल हो जाने से)",
  "tokens": [
    "बचाना",
    "है",
    "मनुष्य",
    "को",
    "जंगल",
    "हो",
    "जाने",
    "से"
  ],
  "distractors": [
    "काटना",
    "शहर"
  ],
  "correct_sentence": "बचाना है मनुष्य को जंगल हो जाने से",
  "pronunciation_hi": "ब-चा-ना है म-नुष्-य को जं-गल हो जा-ने से"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'काव्य-पंक्ति निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'अज्ञेय की "हिरोशिमा" कविता की मर्मस्पर्शी पंक्ति को शुद्ध क्रम में सजाएँ:',
    'Arrange Agyeya poignant line from Hiroshima on the man-made sun:',
    NULL, NULL,
    '"मानव का रचा हुआ सूरज" के बाद "मानव को भाप बनाकर सोख गया" रखें।', 'Place "मानव का रचा हुआ सूरज" followed by "मानव को भाप बनाकर सोख गया".',
    'सही पंक्ति: "मानव का रचा हुआ सूरज मानव को भाप बनाकर सोख गया" — परमाणु विनाश का चरम सत्य।', 'Exact line: "मानव का रचा हुआ सूरज मानव को भाप बनाकर सोख गया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अज्ञेय की पंक्ति: मानव का रचा हुआ सूरज मानव को भाप बनाकर सोख गया।",
  "prompt_en": "Assemble Agyeya famous Hiroshima warning",
  "grammar_formula": "कर्ता-पदबंध (मानव का रचा हुआ सूरज) + कर्म (मानव को) + पूर्वकालिक (भाप बनाकर) + क्रिया (सोख गया)",
  "tokens": [
    "मानव",
    "का",
    "रचा",
    "हुआ",
    "सूरज",
    "मानव",
    "को",
    "भाप",
    "बनाकर",
    "सोख",
    "गया"
  ],
  "distractors": [
    "चंद्रमा",
    "बचा"
  ],
  "correct_sentence": "मानव का रचा हुआ सूरज मानव को भाप बनाकर सोख गया",
  "pronunciation_hi": "मा-नव का र-चा हु-आ सू-रज मा-नव को भाप ब-ना-कर सोख ग-या"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार बोर्ड के 2-अंकीय प्रश्न "हिरोशिमा में छायाएँ दिशाहीन सब ओर क्यों पड़ती हैं?" का सर्वोत्तम उत्तर चुनें:',
    'Select the full-marks BSEB 2-mark answer to "Why did shadows fall directionless in Hiroshima?":',
    NULL, NULL,
    'नगर के बीचोबीच परमाणु विस्फोट और चारों ओर प्रकाश फैलने का वैज्ञानिक व काव्यात्मक कारण चुनें।', 'Choose the answer explaining the central city-square blast radiating light in every direction.',
    'प्राकृतिक सूर्य एक दिशा में होता है, पर परमाणु बम रूपी सूरज हिरोशिमा के चौक के बीचोबीच फटा था जिससे प्रकाश चारों दिशाओं में फैल गया और मानव-छायाएँ दिशाहीन हो गईं।', 'Because the nuclear blast erupted right inside the city square rather than on one horizon, blinding light radiated everywhere and left shadows directionless.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक जाँच: \"छायाएँ दिशाहीन क्यों पड़ती हैं?\"",
  "scene_title_en": "BSEB Rubric Check: \"Why were shadows directionless?\"",
  "prompt_hi": "इन चार उत्तरों में से पूरे 2/2 अंक पाने योग्य सटीक उत्तर चुनें:",
  "prompt_en": "Select the accurate response earning full 2/2 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि हिरोशिमा में रात के समय बिजली की तेज रोशनी जलाई गई थी।",
      "label_en": "Because bright electric streetlamps were turned on at night."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि मानव-निर्मित सूरज (परमाणु बम) क्षितिज पर नहीं बल्कि नगर के चौक के बीचोबीच फटा था, जिससे प्रचंड प्रकाश चारों दिशाओं में फैल गया और छायाएँ दिशाहीन हो गईं।",
      "label_en": "Because the man-made sun (atom bomb) exploded right in the city square rather than on the horizon, scattering blinding glare in all directions and leaving shadows directionless."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "क्योंकि उस दिन जापान के आकाश में घने काले बादल छाए हुए थे।",
      "label_en": "Because dense dark clouds covered the sky over Japan that day."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि बूढ़े चौकीदार वृक्ष के कटने से सड़क पर धूप बढ़ गई थी।",
      "label_en": "Because cutting down the old watchman tree increased sunlight."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'हिरोशिमा सूरज MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'अज्ञेय की "हिरोशिमा" कविता में "सूरज" किसका प्रतीक है?',
    'What does "Suraj" (sun) symbolize in Agyeya poem "Hiroshima"?',
    $json$[{"key":"A","text_hi":"परमाणु बम का","text_en":"The atomic bomb"},{"key":"B","text_hi":"ग्रीष्म ऋतु की धूप का","text_en":"Summer sunshine"},{"key":"C","text_hi":"उगते हुए प्रातःकाल का","text_en":"Morning sunrise"},{"key":"D","text_hi":"बिजली के प्रकाश का","text_en":"Electric light"}]$json$::jsonb, 'A',
    'मानव का रचा हुआ विनाशकारी हथियार जो 6 अगस्त 1945 को गिराया गया।', 'The destructive man-made weapon dropped on 6 August 1945.',
    '"हिरोशिमा" में मानव-रचित सूरज परमाणु बम का प्रतीक है जिसने नगर को क्षण भर में भस्म कर दिया।', 'The man-made sun symbolizes the atomic bomb dropped on Hiroshima.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'हिरोशिमा देश MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'हिरोशिमा नगर किस देश में स्थित है?',
    'In which country is the city of Hiroshima located?',
    $json$[{"key":"A","text_hi":"चीन में","text_en":"China"},{"key":"B","text_hi":"जापान में","text_en":"Japan"},{"key":"C","text_hi":"रूस में","text_en":"Russia"},{"key":"D","text_hi":"जर्मनी में","text_en":"Germany"}]$json$::jsonb, 'B',
    'द्वितीय विश्व युद्ध के अंत में परमाणु त्रासदी झेलने वाला एशियाई देश।', 'The Asian island nation struck at the end of World War II.',
    'हिरोशिमा जापान का प्रमुख नगर है जहाँ 6 अगस्त 1945 को पहला परमाणु बम गिराया गया था।', 'Hiroshima is a city in Japan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'अज्ञेय तारसप्तक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'हिंदी साहित्य में "तारसप्तक" (1943) का संपादन किसने किया था?',
    'Who edited the landmark anthology "Tarsaptak" (1943) in Hindi poetry?',
    $json$[{"key":"A","text_hi":"सुमित्रानंदन पंत","text_en":"Sumitranandan Pant"},{"key":"B","text_hi":"वीरेन डंगवाल","text_en":"Viren Dangwal"},{"key":"C","text_hi":"स.ही. वात्स्यायन अज्ञेय","text_en":"S.H. Vatsyayan Agyeya"},{"key":"D","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"}]$json$::jsonb, 'C',
    'प्रयोगवाद काव्यधारा के जनक।', 'Founder of the Prayogvad movement.',
    'प्रयोगवाद के प्रवर्तक अज्ञेय ने 1943 में "तारसप्तक" का संपादन किया था।', 'Agyeya edited Tarsaptak in 1943.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'एक वृक्ष संग्रह MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'कुँवर नारायण की कविता "एक वृक्ष की हत्या" उनके किस काव्य-संग्रह से संकलित है?',
    'From which collection is Kunwar Narayan poem "Ek Vriksha Ki Hatya" taken?',
    $json$[{"key":"A","text_hi":"चक्रव्यूह","text_en":"Chakravyuh"},{"key":"B","text_hi":"आत्मजयी","text_en":"Atmajayi"},{"key":"C","text_hi":"अपने सामने","text_en":"Apne Samne"},{"key":"D","text_hi":"इन दिनों","text_en":"In Dinon"}]$json$::jsonb, 'D',
    'वर्तमान समय को दर्शाने वाला दो शब्दों का संग्रह नाम।', 'A two-word title meaning "These Days".',
    '"एक वृक्ष की हत्या" कविता कुँवर नारायण के प्रसिद्ध संग्रह "इन दिनों" से संकलित है।', 'Ek Vriksha Ki Hatya is drawn from In Dinon.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'वृक्ष चौकीदार MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'कुँवर नारायण ने घर के दरवाज़े पर तैनात रहने वाले वृक्ष की तुलना किससे की है?',
    'To whom does Kunwar Narayan compare the tree stationed at his doorstep?',
    $json$[{"key":"A","text_hi":"बूढ़े चौकीदार से","text_en":"An old watchman"},{"key":"B","text_hi":"युवा व्यापारी से","text_en":"A young merchant"},{"key":"C","text_hi":"राजा के मंत्री से","text_en":"A king minister"},{"key":"D","text_hi":"विदेशी यात्री से","text_en":"A foreign traveller"}]$json$::jsonb, 'A',
    'खाकी वर्दी, राइफल-सी सूखी डाल और फटा-पुराना जूता पहनकर पहरा देने वाला।', 'Wearing khaki uniform and holding a rifle-like branch at the gate.',
    'कवि ने पुराने वृक्ष को हमेशा घर के दरवाज़े पर तैनात रहने वाला "बूढ़ा चौकीदार" कहा है।', 'The poet personifies the tree as an old watchman (budha chaukidar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'वृक्ष संवाद MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"एक वृक्ष की हत्या" में दूर से वृक्ष के "कौन?" ललकारने पर कवि क्या जवाब देते थे?',
    'In "Ek Vriksha Ki Hatya", how did the poet answer when the tree challenged "Who?"',
    $json$[{"key":"A","text_hi":"मालिक!","text_en":"Master!"},{"key":"B","text_hi":"दोस्त!","text_en":"Friend!"},{"key":"C","text_hi":"पड़ोसी!","text_en":"Neighbour!"},{"key":"D","text_hi":"कवि!","text_en":"Poet!"}]$json$::jsonb, 'B',
    'प्रकृति और मनुष्य के मैत्री-भाव को दर्शाने वाला एक शब्द।', 'A single word signifying warmth and friendship.',
    'वृक्ष दूर से ललकारता — "कौन?" और कवि उत्तर देते — "दोस्त!"', 'The poet always replied warmly: "Dost!" (Friend!).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'हमारी नींद संग्रह MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'वीरेन डंगवाल की कविता "हमारी नींद" किस साहित्य अकादमी पुरस्कृत संग्रह से ली गई है?',
    'From which Sahitya Akademi-winning collection is Viren Dangwal "Hamari Neend" taken?',
    $json$[{"key":"A","text_hi":"इसी दुनिया में","text_en":"Isi Duniya Mein"},{"key":"B","text_hi":"स्याही ताल","text_en":"Syahi Taal"},{"key":"C","text_hi":"दुश्चक्र में स्रष्टा","text_en":"Dushchakra Mein Srashta"},{"key":"D","text_hi":"सदानीरा","text_en":"Sadanira"}]$json$::jsonb, 'C',
    '2004 में साहित्य अकादमी सम्मान प्राप्त करने वाला काव्य-संग्रह।', 'Won the Sahitya Akademi Award in 2004.',
    '"हमारी नींद" वीरेन डंगवाल के संग्रह "दुश्चक्र में स्रष्टा" से संकलित है।', 'Hamari Neend is compiled from Dushchakra Mein Srashta.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'हमारी नींद गरीब बस्ती MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"हमारी नींद" कविता के अनुसार गरीब बस्तियों में भी धमाके से क्या हुआ?',
    'According to "Hamari Neend", what happened noisily even in poor settlements?',
    $json$[{"key":"A","text_hi":"नए विद्यालय का उद्घाटन","text_en":"Opening of a new school"},{"key":"B","text_hi":"अस्पताल का निर्माण","text_en":"Building of a hospital"},{"key":"C","text_hi":"कृषि मेले का आयोजन","text_en":"An agricultural fair"},{"key":"D","text_hi":"लाउडस्पीकर पर देवी जागरण","text_en":"Devi Jagran blaring on loudspeakers"}]$json$::jsonb, 'D',
    'सामाजिक विडंबना और ध्यान भटकाने वाले शोरगुल का प्रतीक।', 'Symbolic of loud spectacle distracting from poverty.',
    'कवि व्यंग्य करते हैं कि गरीब बस्तियों में भी लाउडस्पीकर पर धमाके से देवी जागरण हुआ।', 'The poem ironically notes a blaring Devi Jagran on loudspeakers in impoverished slums.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'Exam Pool: हिरोशिमा छाया स्थान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'अज्ञेय के अनुसार हिरोशिमा में आज भी जली हुई मानव-छायाएँ कहाँ लिखी हुई हैं?',
    'Where do scorched human silhouettes remain imprinted in Hiroshima per Agyeya?',
    $json$[{"key":"A","text_hi":"झुलसे हुए पत्थरों और उजड़ी सड़कों की गच पर","text_en":"On scorched stones and paved ruined streets"},{"key":"B","text_hi":"ताड़ के पत्तों और पेड़ों पर","text_en":"On palm leaves and trees"},{"key":"C","text_hi":"समुद्र की लहरों पर","text_en":"On ocean waves"},{"key":"D","text_hi":"आकाश के बादलों पर","text_en":"On sky clouds"}]$json$::jsonb, 'A',
    'कविता की अंतिम पंक्तियों में पत्थर और सड़क की गच का उल्लेख है।', 'Recall the closing lines citing stones and ruined street surfaces.',
    'मानव की जली हुई छायाएँ आज भी झुलसे पत्थरों और उजड़ी सड़कों की गच पर साखी बनकर लिखी हैं।', 'Scorched shadows remain imprinted on stones and ruined streets.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'Exam Pool: वृक्ष सुरक्षा क्रम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    '"एक वृक्ष की हत्या" में कवि ने शहर को किससे बचाने की बात कही है?',
    'In "Ek Vriksha Ki Hatya", from whom must the city be saved?',
    $json$[{"key":"A","text_hi":"वर्षा से","text_en":"From rain"},{"key":"B","text_hi":"नादिरों (विनाशक आक्रांताओं) से","text_en":"From Nadirs (ruthless destroyers)"},{"key":"C","text_hi":"किसानों से","text_en":"From farmers"},{"key":"D","text_hi":"पक्षियों से","text_en":"From birds"}]$json$::jsonb, 'B',
    'घर को लुटेरों से, शहर को ___ से और देश को देश के दुश्मनों से।', 'Homes from robbers, cities from ___, nation from internal enemies.',
    'कवि घर को लुटेरों से, शहर को नादिरों (विनाशकों) से और देश को देश के दुश्मनों से बचाने का आह्वान करते हैं।', 'Kunwar Narayan calls to save cities from Nadirs (ruthless destroyers).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'Exam Pool: हमारी नींद जीवन-चक्र', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"हमारी नींद" कविता के अनुसार हमारी नींद के दौरान किस जीव का जीवन-क्रम पूरा हुआ?',
    'According to "Hamari Neend", which creature completed its life cycle while we slept?',
    $json$[{"key":"A","text_hi":"तितली का","text_en":"Butterfly"},{"key":"B","text_hi":"कबूतर का","text_en":"Pigeon"},{"key":"C","text_hi":"एक मक्खी का","text_en":"A fly"},{"key":"D","text_hi":"खरगोश का","text_en":"Rabbit"}]$json$::jsonb, 'C',
    'दूसरा अनुच्छेद इसी छोटे जीव के जीवन-क्रम से शुरू होता है।', 'The second stanza opens with this tiny insect completing its life cycle.',
    '"एक मक्खी का जीवन-क्रम पूरा हुआ" — हमारी नींद के दौरान भी सूक्ष्म जीवन का चक्र निरंतर चलता रहता है।', 'A fly completed its full life cycle during our sleep.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'Exam Pool: अज्ञेय ज्ञानपीठ कृति', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2021',
    'स.ही. वात्स्यायन "अज्ञेय" को किस काव्य-कृति पर भारतीय ज्ञानपीठ पुरस्कार (1978) मिला था?',
    'For which poetic work did Agyeya receive the Jnanpith Award in 1978?',
    $json$[{"key":"A","text_hi":"भग्नदूत","text_en":"Bhagnadoot"},{"key":"B","text_hi":"चिंता","text_en":"Chinta"},{"key":"C","text_hi":"बावरा अहेरी","text_en":"Bawara Aheri"},{"key":"D","text_hi":"कितनी नावों में कितनी बार","text_en":"Kitni Navon Mein Kitni Baar"}]$json$::jsonb, 'D',
    'नावों और यात्रा की आवृत्ति वाले शीर्षक की कृति (आँगन के पार द्वार पर साहित्य अकादमी मिला था)।', 'Title referring to boats and repeated journeys.',
    'अज्ञेय को 1978 में "कितनी नावों में कितनी बार" पर भारतीय ज्ञानपीठ पुरस्कार मिला था।', 'Agyeya won the 1978 Jnanpith Award for Kitni Navon Mein Kitni Baar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'कुँवर नारायण को वृक्ष "बूढ़ा चौकीदार" क्यों लगता था? "एक वृक्ष की हत्या" कविता के आधार पर स्पष्ट करें।',
    'Why did the tree appear to Kunwar Narayan as an "old watchman"? Explain based on the poem.',
    NULL, NULL,
    'वृक्ष की वेशभूषा (छाल, सूखी डाल, पगड़ी, जूता) और उसके सतत पहरे का उल्लेख करें।', 'Describe its bark-uniform, rifle-branch, leafy turban, and perpetual vigil.',
    NULL, NULL,
    'कवि **कुँवर नारायण** के घर के दरवाज़े पर एक पुराना वृक्ष सदा धूप, बारिश और सर्दी में पहरेदार की तरह तैनात रहता था। उसकी खुरदुरी पुरानी छाल **खाकी वर्दी**, सूखी डाल **राइफल**, फूल-पत्ते **पगड़ी** और फैली जड़ें **फटा-पुराना जूता** जैसी लगती थीं। वह दूर से *"कौन?"* ललकारकर कवि का *"दोस्त!"* उत्तर सुनता था — इसी आत्मीय रखवाली के कारण वह कवि को **बूढ़ा चौकीदार** लगता था।', 'An ancient tree stood permanently at **Kunwar Narayan** doorstep through sun, rain, and winter. Its rough bark resembled a **khaki uniform**, its dry branch a **rifle**, its leaves a **turban**, and its roots **old boots**. Challenging visitors with *"Who?"* and welcoming the poet as *"Friend!"*, it truly felt like a loyal **old watchman**.',
    $json$[{"cue_hi":"दरवाज़े पर सदा तैनात + खाकी छाल व राइफल-सी डाल","cue_en":"Perpetual guard + khaki bark & rifle branch"},{"cue_hi":"फूल-पत्ती पगड़ी, जूता रूपी जड़ें व \"कौन? दोस्त!\" संवाद","cue_en":"Leafy turban, root boots & Who/Friend greeting"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वृक्ष के चौकीदार रूपी अंगों (छाल-वर्दी, राइफल डाल, पगड़ी, जूता) का वर्णन","criterion_en":"Describes khaki bark, rifle-branch, leafy turban, and root boots"},{"step_no":2,"marks":1,"criterion_hi":"सदा दरवाज़े पर तैनात रहने व \"कौन? दोस्त!\" संवाद का उल्लेख","criterion_en":"Mentions constant guard duty and the \"Who? Friend!\" dialogue"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0010-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch10', 'दीर्घ उत्तरीय समीक्षा (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'आधुनिक सभ्यता के संकटों — परमाणु युद्ध ("हिरोशिमा"), पर्यावरण विनाश ("एक वृक्ष की हत्या") और सामाजिक उदासीनता ("हमारी नींद") — पर तीनों कवियों के संदेशों की सविस्तार समीक्षा कीजिए।',
    'Critically examine how Agyeya (Hiroshima), Kunwar Narayan (Ek Vriksha Ki Hatya), and Viren Dangwal (Hamari Neend) warn against modern nuclear, ecological, and social crises.',
    NULL, NULL,
    'तीनों कविताओं की मुख्य चेतावनी, एक-एक प्रमुख बिंब और आज के छात्र के कर्तव्य को चार बिंदुओं में लिखें।', 'Cover all three poems with one key image each and conclude with citizen responsibility.',
    NULL, NULL,
    '**गोधूलि भाग-2** की ये तीनों आधुनिक कविताएँ मानवता के अस्तित्व से जुड़े तीन गंभीर खतरों से आगाह करती हैं:

1. **परमाणु विध्वंस की चेतावनी (अज्ञेय — हिरोशिमा):** 6 अगस्त 1945 की त्रासदी के माध्यम से अज्ञेय बताते हैं कि अनियंत्रित विज्ञान से बना **मानव-रचित सूरज** स्वयं मनुष्य को भाप बना देता है और झुलसे पत्थरों पर जली छायाएँ अनंत काल तक मानवीय क्रूरता की **साखी** बनी रहती हैं।
2. **पर्यावरण व संवेदना की रक्षा (कुँवर नारायण — एक वृक्ष की हत्या):** दरवाज़े के **बूढ़े चौकीदार वृक्ष** के कटने से कवि चेताते हैं कि यदि हमने प्रकृति की रक्षा न की तो नदियाँ नाला, हवा धुआँ, भोजन ज़हर, जंगल मरुस्थल और अंततः **मनुष्य स्वयं जंगल (बर्बर)** बन जाएगा।
3. **उदासीनता के विरुद्ध प्रतिरोध (वीरेन डंगवाल — हमारी नींद):** हमारी सुविधाभोगी नींद के दौरान अत्याचारी शोषण के साधन जुटाते हैं और दंगे-आगज़नी फैलाते हैं। फिर भी नन्हे अंकुर की भाँति **हठीला जीवन** संघर्ष जारी रखता है और जागरूक नागरिक अन्याय को **साफ व मजबूत इनकार** कहते हैं।
4. **निष्कर्ष:** ये तीनों कविताएँ हमें सिखाती हैं कि विश्व-शांति, वृक्षारोपण और जागरूक नागरिकता से ही मानवता का भविष्य सुरक्षित रह सकता है।', 'These three modern poems in *Godhuli Part-2* confront three defining threats to contemporary civilization:

1. **Nuclear Peril (Agyeya — Hiroshima):** Evoking 6 August 1945, Agyeya warns that a man-made atomic sun vaporizes its own creators, leaving scorched shadows on stone as eternal testimony.
2. **Ecological & Moral Crisis (Kunwar Narayan — Ek Vriksha Ki Hatya):** Mourning the felled watchman tree, the poet urges saving rivers, air, food, forests, and above all saving humanity from barbarism.
3. **Civic Vigilance (Viren Dangwal — Hamari Neend):** Exposes how complacency lets oppressors thrive during our sleep, yet celebrates stubborn life (like a sprouting seed) and brave refusal against injustice.
4. **Conclusion:** Peace, ecological stewardship, and alert citizenship together safeguard human civilization.',
    $json$[{"cue_hi":"हिरोशिमा: मानव-रचित सूरज व पत्थरों की साखी","cue_en":"Hiroshima: nuclear sun & stone shadows"},{"cue_hi":"वृक्ष की हत्या: 5 पर्यावरण व मानवता बचाव सूत्र","cue_en":"Tree murder: 5 ecological saves"},{"cue_hi":"हमारी नींद: अंकुर, अत्याचारी व साफ मजबूत इनकार","cue_en":"Hamari Neend: sprout & firm refusal"},{"cue_hi":"निष्कर्ष: शांति + पर्यावरण + जागरूक नागरिकता","cue_en":"Synthesis: peace + ecology + vigilance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तीनों कविताओं की आधुनिक प्रासंगिकता का परिचय","criterion_en":"Introduces modern relevance across all three poems"},{"step_no":2,"marks":1.5,"criterion_hi":"हिरोशिमा (परमाणु संकट) व एक वृक्ष की हत्या (5 बचाव सूत्र) का सटीक विश्लेषण","criterion_en":"Analyzes Hiroshima nuclear warning and Kunwar Narayan 5 saves"},{"step_no":3,"marks":1.5,"criterion_hi":"हमारी नींद (हठीला जीवन व साफ इनकार) का स्पष्टीकरण","criterion_en":"Explains Dangwal stubborn life and clean refusal against injustice"},{"step_no":4,"marks":1,"criterion_hi":"सार्थक निष्कर्ष एवं शुद्ध हिंदी अभिव्यक्ति","criterion_en":"Presents strong conclusion in clean Hindi"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-MIL-HI-CH11 — Kavya Khand Part 4 — Anamika, Jibanananda Das & Rainer Maria Rilke
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड भाग-4 (अनामिका, जीवनानंद, रिल्के)",
  "title_en": "30-Second Mindmap: Kavya Khand Part 4 (Anamika, Jibanananda, Rilke)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin11-root",
    "label_hi": "काव्य खण्ड भाग-4",
    "label_en": "Kavya Khand Part 4",
    "subtitle_hi": "गोधूलि भाग-2 · पाठ 10–12 · बाल-मन, मातृभूमि व भक्ति-दर्शन",
    "subtitle_en": "Godhuli Part-2 · Poems 10–12 · Learning, Homeland & Devotion"
  },
  "branches": [
    {
      "id": "hin11-b1",
      "label_hi": "1. अनामिका — अक्षर-ज्ञान (बिहार गौरव)",
      "label_en": "1. Anamika — Akshar-Gyan (Bihar Pride)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin11-b1a",
          "label_hi": "जन्म 17 अगस्त 1961, मुजफ्फरपुर (बिहार); संग्रह: कवि ने कहा; टोकरी में दिगंत (साहित्य अकादमी)",
          "label_en": "Born 1961, Muzaffarpur (Bihar); from Kavi Ne Kaha; Sahitya Akademi"
        },
        {
          "id": "hin11-b1b",
          "label_hi": "क-कबूतर, ख-खरगोश, ग-गमला, घ-घड़ा, ङ का ड=माँ व बिंदु=बेटा; विफलता के आँसू = प्रथमाक्षर",
          "label_en": "Ka-Gh learning struggle; Nga = Mother & child; tears = first letters"
        }
      ]
    },
    {
      "id": "hin11-b2",
      "label_hi": "2. जीवनानंद दास — लौटकर आऊँगा फिर",
      "label_en": "2. Jibanananda Das — I Shall Return Again",
      "color": "#059669",
      "children": [
        {
          "id": "hin11-b2a",
          "label_hi": "1899–1954 (बारीसाल, बंगाल); वनलता सेन, रूपसी बांग्ला; हिंदी अनुवाद: प्रयाग शुक्ल",
          "label_en": "1899–1954 (Bengal); Banalata Sen; Hindi translation by Prayag Shukla"
        },
        {
          "id": "hin11-b2b",
          "label_hi": "धान के खेत, रूपसा नदी, अबाबील/कौआ/हंस/उल्लू व सारस रूप में बंगाल लौटने की कामना",
          "label_en": "Yearns to return to Bengal fields & Rupsa river as bird or swan"
        }
      ]
    },
    {
      "id": "hin11-b3",
      "label_hi": "3. रेनर मारिया रिल्के — मेरे बिना तुम प्रभु",
      "label_en": "3. Rainer Maria Rilke — Without Me, O Lord",
      "color": "#D97706",
      "children": [
        {
          "id": "hin11-b3a",
          "label_hi": "1875–1926 (प्राग, ऑस्ट्रिया); जर्मन कवि; हिंदी अनुवाद: धर्मवीर भारती (देशांतर)",
          "label_en": "1875–1926 (Prague); German poet; translated by Dharmavir Bharati"
        },
        {
          "id": "hin11-b3b",
          "label_hi": "भक्त = ईश्वर का जलपात्र, मदिरा, वेश, वृत्ति, गृह व पादुका; भक्त बिना ईश्वर निरर्थक",
          "label_en": "Devotee as vessel, wine, garment, home & sandals of God"
        }
      ]
    },
    {
      "id": "hin11-b4",
      "label_hi": "4. BSEB अनुवादक व PYQ सूत्र",
      "label_en": "4. BSEB Translators & PYQ Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin11-b4a",
          "label_hi": "अनुवादक जोड़ी: लौटकर आऊँगा फिर -> प्रयाग शुक्ल | मेरे बिना तुम प्रभु -> धर्मवीर भारती",
          "label_en": "Translators: Prayag Shukla (Jibanananda) | Dharmavir Bharati (Rilke)"
        },
        {
          "id": "hin11-b4b",
          "label_hi": "लबादा = चोगा; पादुका = चरण-रक्षक; रूपसा = बंगाल की नदी; खालिस = शुद्ध/बिल्कुल",
          "label_en": "Labada=cloak; Paduka=sandals; Rupsa=Bengal river; Khalis=pure"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin11-sec1",
    "order": 1,
    "heading_hi": "1. मुजफ्फरपुर से प्राग तक: हिंदी, बांग्ला और जर्मन काव्य का विश्व-संगम",
    "heading_en": "1. From Muzaffarpur to Prague: Confluence of Hindi, Bengali & German Poetry",
    "analogy_hi": "गोधूलि भाग-2 के अंतिम तीन पाठ हमें स्थानीय मिट्टी से विश्व-साहित्य तक जोड़ते हैं — पहले बिहार के **मुजफ्फरपुर** की कवयित्री **अनामिका** एक नन्हे बच्चे की स्लेट का जादू दिखाती हैं, फिर **बंगाल** के **जीवनानंद दास** अपनी मातृभूमि की गंध में दोबारा जन्म लेना चाहते हैं, और अंत में **यूरोप (जर्मनी/ऑस्ट्रिया)** के **रिल्के** भक्त और भगवान के अटूट रिश्ते का अद्भुत दर्शन देते हैं।",
    "analogy_en": "The final trio spans from Bihar to Europe: Muzaffarpur-born **Anamika** watches a child wrestle with letters, Bengal beloved **Jibanananda Das** vows to return to rice fields and rivers even after death, and German master **Rilke** asks God how divinity itself can exist without its human devotee.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अनामिका, जीवनानंद दास व रिल्के — संपूर्ण BSEB परीक्षा सारणी",
      "title_en": "Anamika, Jibanananda Das & Rilke — Complete BSEB Table",
      "headers_hi": [
        "कवि / कवयित्री",
        "जन्मस्थान व मूल भाषा",
        "स्रोत / हिंदी अनुवादक",
        "केंद्रीय संवेदना"
      ],
      "headers_en": [
        "Poet",
        "Birthplace & Language",
        "Source / Translator",
        "Central Theme"
      ],
      "rows": [
        {
          "cells_hi": [
            "अनामिका (जन्म 17 अगस्त 1961)",
            "मुजफ्फरपुर (बिहार) · हिंदी",
            "संग्रह: कवि ने कहा (कविता: अक्षर-ज्ञान); टोकरी में दिगंत पर साहित्य अकादमी",
            "बच्चे के अक्षर सीखने का संघर्ष व विफलता के आँसू सृष्टि की विकास-कथा के प्रथमाक्षर हैं।"
          ],
          "cells_en": [
            "Anamika (b. 17 Aug 1961)",
            "Muzaffarpur (Bihar) · Hindi",
            "Kavi Ne Kaha (Akshar-Gyan); Sahitya Akademi winner",
            "A child struggle with letters and tears of effort launch human growth."
          ]
        },
        {
          "cells_hi": [
            "जीवनानंद दास (1899–1954)",
            "बारीसाल (बंगाल) · बांग्ला",
            "हिंदी अनुवाद: प्रयाग शुक्ल (वनलता सेन, रूपसी बांग्ला)",
            "मातृभूमि बंगाल के धान-खेत, कोहरे, नदियों व पक्षियों के बीच पुनर्जन्म की लालसा।"
          ],
          "cells_en": [
            "Jibanananda Das (1899–1954)",
            "Barisal (Bengal) · Bengali",
            "Translated by Prayag Shukla (Banalata Sen, Rupasi Bangla)",
            "Undying love for Bengal paddy fields, rivers, and birds across lifetimes."
          ]
        },
        {
          "cells_hi": [
            "रेनर मारिया रिल्के (1875–1926)",
            "प्राग (ऑस्ट्रिया) · जर्मन",
            "हिंदी अनुवाद: धर्मवीर भारती (देशांतर संकलन)",
            "भक्त और भगवान की पारस्परिक निर्भरता — भक्त के बिना प्रभु भी अर्थहीन हैं।"
          ],
          "cells_en": [
            "Rainer Maria Rilke (1875–1926)",
            "Prague (Austria) · German",
            "Translated by Dharmavir Bharati (Deshantar)",
            "Mutual dependence of God and devotee — without the devotee, God loses meaning."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड OMR के अनिवार्य परिचय-तथ्य\n- **अनामिका:** जन्म 17 अगस्त 1961 को **मुजफ्फरपुर (बिहार)** में हुआ। पिता **श्यामनंदन किशोर** हिंदी के प्रख्यात गीतकार व बिहार विश्वविद्यालय के हिंदी विभागाध्यक्ष थे। रचनाएँ: **गलत पते की चिट्ठी, बीजाक्षर, अनुष्टुप, कवि ने कहा, स्त्रीत्व का मानचित्र**। *अक्षर-ज्ञान* **कवि ने कहा** संग्रह से है।\n- **जीवनानंद दास:** रवींद्रनाथ टैगोर के बाद आधुनिक बांग्ला कविता के सबसे बड़े हस्ताक्षर। 1952 में **वनलता सेन** को श्रेष्ठ काव्य ग्रंथ का पुरस्कार मिला। 1954 में ट्राम दुर्घटना में निधन हुआ। *लौटकर आऊँगा फिर* का हिंदी अनुवाद **प्रयाग शुक्ल** ने किया।\n- **रेनर मारिया रिल्के:** जन्म 4 दिसंबर 1875 को **प्राग (ऑस्ट्रिया)** में। पिता जोसेफ रिल्के, माता सोफिया। *मेरे बिना तुम प्रभु* का हिंदी अनुवाद प्रसिद्ध हिंदी साहित्यकार **धर्मवीर भारती** ने अपने अनूदित संकलन **देशांतर** में किया।",
    "concept_md_en": "### Essential OMR Facts\n- **Anamika:** Born 1961 in Muzaffarpur, Bihar; daughter of renowned Hindi lyricist Shyamnandan Kishore; *Akshar-Gyan* comes from *Kavi Ne Kaha*.\n- **Jibanananda Das:** Post-Tagore giant of Bengali poetry; famous for *Banalata Sen*; *Lautkar Aaunga Phir* translated into Hindi by **Prayag Shukla**.\n- **Rainer Maria Rilke:** Born 1875 in Prague; *Mere Bina Tum Prabhu* translated into Hindi by **Dharmavir Bharati** (*Deshantar*).",
    "exam_tip_hi": "अनुवादक वाला प्रश्न हर साल OMR में आता है — **लौटकर आऊँगा फिर = प्रयाग शुक्ल**, और **मेरे बिना तुम प्रभु = धर्मवीर भारती**! दोनों नाम पक्के याद रखें।",
    "exam_tip_en": "Guaranteed OMR translator pair: **Lautkar Aaunga Phir -> Prayag Shukla**; **Mere Bina Tum Prabhu -> Dharmavir Bharati**.",
    "glossary_terms": [
      {
        "term_hi": "प्रथमाक्षर",
        "term_en": "Prathamakshar",
        "pronunciation_hi": "प्र-थ-मा-क्षर",
        "definition_hi": "पहला अक्षर या प्रारंभिक ज्ञान (बालक के आँसू उसकी विकास-कथा के प्रथमाक्षर हैं)।",
        "definition_en": "First letter / opening alphabet of human growth and learning."
      },
      {
        "term_hi": "देशांतर",
        "term_en": "Deshantar",
        "pronunciation_hi": "दे-शां-तर",
        "definition_hi": "धर्मवीर भारती द्वारा संपादित विदेशी कविताओं के हिंदी अनुवाद का प्रसिद्ध संकलन।",
        "definition_en": "Dharmavir Bharati celebrated anthology of world poems translated into Hindi."
      }
    ],
    "quick_check": {
      "q_hi": "\"अक्षर-ज्ञान\" की कवयित्री अनामिका का जन्म बिहार के किस शहर में हुआ था?",
      "q_en": "In which city of Bihar was poetess Anamika born?",
      "answer_hi": "17 अगस्त 1961 को **मुजफ्फरपुर (बिहार)** में।",
      "answer_en": "On 17 August 1961 in **Muzaffarpur, Bihar**."
    }
  },
  {
    "id": "hin11-sec2",
    "order": 2,
    "heading_hi": "2. अनामिका — \"अक्षर-ज्ञान\": क से ङ तक बाल-मनोविज्ञान और प्रथमाक्षर के आँसू",
    "heading_en": "2. Anamika — \"Akshar-Gyan\": Child Psychology from Ka to Nga & Tears of Growth",
    "analogy_hi": "याद कीजिए जब घर का कोई छोटा बच्चा पहली बार स्लेट पर पेंसिल से **क, ख, ग, घ, ङ** लिखता है — कभी अक्षर लाइन से बाहर भाग जाता है, कभी टेढ़ा बन जाता है, और जब वह बार-बार लिखकर भी सही नहीं बना पाता तो रोने लगता है! **अनामिका** ने उस नन्हे बच्चे की आँखों में **संपूर्ण मानव-सभ्यता की विकास-कथा** देख ली है।",
    "analogy_en": "Watch a toddler writing Hindi letters on a slate for the first time: lines wobble out of the box, strokes spill over, and frustration brings tears. Anamika turns this everyday Bihari home scene into a tender epic of human perseverance.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बेटे की अक्षर-यात्रा (क से ङ तक और विफलता के आँसू)",
      "title_en": "The Child Alphabet Journey from Ka to Nga & First Tears",
      "direction": "LR",
      "steps": [
        {
          "id": "ak1",
          "label_hi": "क व ख की चंचलता",
          "label_en": "Restless Ka & Kha",
          "detail_hi": "चौखटे से बाहर फुदकता क-कबूतर; खरगोश-सा बेचैन ख",
          "detail_en": "Ka hops out like a pigeon; Kha darts like a rabbit",
          "accent": "indigo"
        },
        {
          "id": "ak2",
          "label_hi": "ग व घ का टूटना-लुढ़कना",
          "label_en": "Falling Ga & Gha",
          "detail_hi": "गमले-सा टूटता ग; घड़े-सा लुढ़कता घ",
          "detail_en": "Ga breaks like a flowerpot; Gha rolls like a pitcher",
          "accent": "amber"
        },
        {
          "id": "ak3",
          "label_hi": "ङ पर थम जाना",
          "label_en": "Pausing at Nga",
          "detail_hi": "ड = माँ और बगल का बिंदु = गोदी में बैठा बेटा",
          "detail_en": "Sees Da as Mother and dot beside it as child in lap",
          "accent": "emerald"
        },
        {
          "id": "ak4",
          "label_hi": "प्रथमाक्षर के आँसू",
          "label_en": "Tears as First Letters",
          "detail_hi": "अनवरत कोशिश में छलके आँसू ही सृष्टि की विकास-कथा हैं",
          "detail_en": "Tears after tireless effort start the story of growth",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "ak1",
          "to": "ak2",
          "label_hi": "अभ्यास",
          "label_en": "Practice"
        },
        {
          "from": "ak2",
          "to": "ak3",
          "label_hi": "कठिन पड़ाव",
          "label_en": "Hard Stop"
        },
        {
          "from": "ak3",
          "to": "ak4",
          "label_hi": "आँसू व सृजन",
          "label_en": "Tears & Growth"
        }
      ]
    },
    "concept_md_hi": "### \"अक्षर-ज्ञान\" का अनूठा बाल-बिंब\n- **क, ख, ग, घ का सजीव चित्रण:** नन्हे बेटे का **'क'** स्लेट के चौखटे में नहीं अँटता क्योंकि वह तो **कबूतर** है, जरा-सा फुदककर बाहर निकल जाता है! **'ख'** पंक्ति से उतर जाता है **खरगोश** की खालिस बेचैनी में! **'ग'** **गमले**-सा टूट जाता है और **'घ'** **घड़े**-सा लुढ़क जाता है।\n- **'ङ' पर थमने का मर्म:** बच्चा **'ङ'** लिखते-लिखते थमक जाता है। उसे **'ड'** में अपनी **माँ** दिखती है और उसके बगल में लगे **बिंदु** को वह माँ की **गोदी में बैठा बेटा** समझता है! जब माँ और बेटा दोनों एक साथ सधते नहीं तो बच्चे की आँखों में **अनवरत कोशिश के बावजूद विफलता के पहले आँसू** छलक पड़ते हैं।\n- **सृष्टि की विकास-कथा के प्रथमाक्षर:** कवयित्री कहती हैं कि असफलता पर आने वाले वे सच्चे आँसू हार नहीं हैं — वे ही उस बच्चे के जीवन और **सृष्टि की विकास-कथा के प्रथमाक्षर** हैं, क्योंकि हर बड़ी सफलता के पहले संघर्ष और आँसू होते हैं।",
    "concept_md_en": "### Child Psychology in \"Akshar-Gyan\"\n- **Playful Letters:** *Ka* hops out of the square like a pigeon; *Kha* races off like a restless rabbit; *Ga* cracks like a clay pot; *Gha* tumbles like a water pitcher.\n- **The Mystery of Nga (ङ):** The child pauses at *Nga*, imagining the curved *Da* as his **Mother** and the dot beside it as himself **sitting in her lap**. Unable to balance both neatly, he sheds his first tears of frustration.\n- **First Letters of Creation:** Anamika celebrates these tears as the true *first letters of human development*, proving that persistence through failure builds all knowledge.",
    "exam_tip_hi": "बिहार बोर्ड का सुपरहिट 2-अंकीय प्रश्न: **बेटा \"ङ\" को क्या समझता है और आँसू कब छलकते हैं?** उत्तर — \"ड\" को माँ और बगल के बिंदु को गोदी में बैठा बेटा समझता है; अनवरत कोशिश के बावजूद न लिख पाने पर विफलता के आँसू छलकते हैं।",
    "exam_tip_en": "Super-high-yield 2M PYQ: The child views **Da** as **Mother** and the **dot** as the **child in her lap**; tears well up from earnest failure.",
    "glossary_terms": [
      {
        "term_hi": "खालिस",
        "term_en": "Khalis",
        "pronunciation_hi": "खा-लिस",
        "definition_hi": "शुद्ध, निरा या बिल्कुल सच्चा (खरगोश की खालिस बेचैनी)।",
        "definition_en": "Pure, unadulterated, genuine restlessness."
      },
      {
        "term_hi": "अनवरत",
        "term_en": "Anavarat",
        "pronunciation_hi": "अ-न-व-रत",
        "definition_hi": "लगातार, बिना रुके निरंतर किया जाने वाला प्रयास।",
        "definition_en": "Continuous, relentless, unceasing effort."
      }
    ],
    "quick_check": {
      "q_hi": "कविता में बेटे के विफलता के आँसुओं को कवयित्री ने क्या कहा है?",
      "q_en": "What does Anamika call the child tears of failure?",
      "answer_hi": "उसकी **सृष्टि की विकास-कथा के प्रथमाक्षर**।",
      "answer_en": "The **first letters (Prathamakshar) of his story of growth and creation**."
    }
  },
  {
    "id": "hin11-sec3",
    "order": 3,
    "heading_hi": "3. जीवनानंद दास — \"लौटकर आऊँगा फिर\": बंगाल की प्रकृति से जन्मांतर का प्रेम",
    "heading_en": "3. Jibanananda Das — \"Lautkar Aaunga Phir\": Undying Love for Bengal Nature",
    "analogy_hi": "जैसे बिहार का कोई प्रवासी व्यक्ति दुनिया के किसी भी कोने में चला जाए, उसे छठ के घाट, सरसों के खेत और आम के बगीचों की खुशबू वापस गाँव खींच लाती है — ठीक वैसे ही बांग्ला कवि **जीवनानंद दास** कहते हैं कि मृत्यु के बाद भी मैं मनुष्य न सही, **अबाबील, कौआ, हंस या सारस** बनकर फिर से अपने प्यारे **बंगाल** में लौट आऊँगा!",
    "analogy_en": "Just as a migrant from Bihar longs for the fragrance of home fields and river ghats, Jibanananda Das declares that even if not reborn human, he will return to Bengal rice fields, fog, and rivers as a swallow, crow, swan, or crane.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "\"लौटकर आऊँगा फिर\" में कवि के संभावित रूप और बंगाल के प्राकृतिक दृश्य",
      "title_en": "Forms of Return & Bengal Landscapes in \"Lautkar Aaunga Phir\"",
      "headers_hi": [
        "कवि किस रूप में लौटना चाहते हैं",
        "बंगाल का संबद्ध प्राकृतिक दृश्य"
      ],
      "headers_en": [
        "Form Poet Wishes to Take",
        "Associated Bengal Landscape"
      ],
      "rows": [
        {
          "cells_hi": [
            "अबाबील या भोर का कौआ",
            "धान के खेत, नदी किनारे, कोहरे का पालना और कटहल की छाया में पेंग भरना"
          ],
          "cells_en": [
            "Swallow (Ababil) or morning crow",
            "Paddy fields, mist cradle, swinging toward jackfruit shade"
          ]
        },
        {
          "cells_hi": [
            "किशोरी का हंस (लाल पैरों में घुँघरू)",
            "घास की गंध से भरे स्वच्छ पानी में दिन भर तैरते रहना"
          ],
          "cells_en": [
            "A young girl swan with anklets on red feet",
            "Swimming all day in grass-scented waters"
          ]
        },
        {
          "cells_hi": [
            "उल्लू की आवाज़ (कपास के पेड़ पर)",
            "शाम की ठंडी हवा, जहाँ मुट्ठी भर चावल लिए बालक खेत में खेलता है"
          ],
          "cells_en": [
            "Owl calling from a cotton tree",
            "Evening breeze as a child scatters fistfuls of rice"
          ]
        },
        {
          "cells_hi": [
            "सारस (रंगीन बादलों के बीच)",
            "रूपसा नदी के गंदले पानी में फटे पाल वाली नाव खेता लड़का व संध्या का अँधेरा"
          ],
          "cells_en": [
            "Crane flying among colourful dusk clouds",
            "A boy rowing a torn-sail boat on Rupsa river muddy waters"
          ]
        }
      ]
    },
    "concept_md_hi": "### \"लौटकर आऊँगा फिर\" का काव्यात्मक सौंदर्य\n- **मातृभूमि से अटूट बंधन:** कवि अपनी मृत्यु के बाद भी बंगाल के **धान के खेतों** और **बहती नदियों के किनारे** लौट आने का विश्वास जताते हैं। उन्हें मनुष्य योनि का मोह नहीं — वे **अबाबील**, **भोर का कौआ**, **हंस** या **सारस** बनकर भी अपनी मातृभूमि की मिट्टी का स्पर्श पाना चाहते हैं।\n- **इंद्रिय-संवेदी बिंब:** कविता में बंगाल के ग्रामीण जीवन के अद्भुत चित्र हैं — कोहरे का पालना, **कटहल की छाया**, किशोरी के हंस के **लाल पैरों में घुँघरू**, कपास के पेड़ पर बोलता **उल्लू**, मुट्ठी भर चावल फेंकता बच्चा और **रूपसा नदी** के गंदले पानी में फटे पाल की नाव लिए जाता लड़का।\n- **अमर संदेश:** यह कविता सिखाती है कि सच्चा देशप्रेम बड़े नारों में नहीं, बल्कि अपनी मातृभूमि की धूल, नदियों, फसलों और पक्षियों के प्रति निश्छल अनुराग में बसता है।",
    "concept_md_en": "### Poetic Beauty of \"Lautkar Aaunga Phir\"\n- **Love Beyond Death:** Even if not reborn human, the poet vows to return to Bengal paddy fields and rivers as a swallow, dawn crow, swan, or evening crane.\n- **Sensory Rural Imagery:** Jackfruit shade, mist cradles, grass-scented ponds, a cotton-tree owl, a child throwing rice, and a boy sailing a torn-sail boat on the **Rupsa river** create a luminous painting of rural Bengal.\n- **Timeless Patriotism:** True love of homeland lives in tenderness toward its soil, crops, rivers, and creatures.",
    "exam_tip_hi": "OMR पक्का तथ्य: कविता में जिस बंगाल की नदी का नाम आया है वह **रूपसा** है (गंगा या हुगली नहीं!), और उल्लू **कपास के पेड़** पर बोलता है।",
    "exam_tip_en": "Exact OMR facts: The Bengal river named in the poem is **Rupsa**, and the owl calls from a **cotton tree (kapas)**.",
    "glossary_terms": [
      {
        "term_hi": "रूपसा",
        "term_en": "Rupsa",
        "pronunciation_hi": "रू-प-सा",
        "definition_hi": "बंगाल की एक प्रसिद्ध नदी, जिसके गंदले पानी में लड़का फटे पाल वाली नाव खेता है।",
        "definition_en": "A famous river of Bengal featured in Jibanananda Das poem."
      },
      {
        "term_hi": "अबाबील",
        "term_en": "Ababil",
        "pronunciation_hi": "अ-बा-बील",
        "definition_hi": "एक सुंदर छोटा पक्षी जो भोर के समय कोहरे में उड़ता है।",
        "definition_en": "Swallow — a swift little bird evoked in the poet wish to return."
      }
    ],
    "quick_check": {
      "q_hi": "\"लौटकर आऊँगा फिर\" कविता में किस नदी के गंदले पानी में लड़का नाव खेता दिखता है?",
      "q_en": "On which river muddy waters does a boy sail his boat in the poem?",
      "answer_hi": "बंगाल की **रूपसा नदी** के गंदले पानी में।",
      "answer_en": "On the muddy waters of Bengal **Rupsa river**."
    }
  },
  {
    "id": "hin11-sec4",
    "order": 4,
    "heading_hi": "4. रेनर मारिया रिल्के — \"मेरे बिना तुम प्रभु\": भक्त और भगवान की पारस्परिक निर्भरता",
    "heading_en": "4. Rainer Maria Rilke — \"Mere Bina Tum Prabhu\": Mutual Dependence of Devotee & God",
    "analogy_hi": "सोचिए अगर कोई भी विद्यार्थी न रहे तो क्या \"शिक्षक\" पद का कोई अर्थ बचेगा? या अगर पानी पीने वाला कोई न हो तो कुएँ की क्या महिमा? जर्मन महाकवि **रिल्के** ठीक यही क्रांतिकारी सवाल ईश्वर से पूछते हैं — *\"हे प्रभु! मैं तुम्हारा जलपात्र, तुम्हारी मदिरा, तुम्हारा वस्त्र और तुम्हारा घर हूँ — मेरे बिना तुम प्रभु क्या करोगे?\"*",
    "analogy_en": "Without students, does the title of teacher hold meaning? With startling boldness, German poet **Rilke** asks God the same spiritual question: *I am your vessel, your wine, your cloak, your home, and your sandals — without me, O Lord, what will you do?*",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रिल्के का भक्त-भगवान अद्वैत आरेख (\"मेरे बिना तुम प्रभु\")",
      "title_en": "Rilke Mutual-Dependence Diagram (Devotee & Lord)",
      "caption_hi": "भक्त के बिना ईश्वर की सत्ता, अर्थ, वेश, विश्राम और महिमा सब अधूरी रह जाती है।",
      "caption_en": "Without the human devotee, divinity itself loses vessel, garment, home, and meaning.",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "ellipse",
          "cx": 150,
          "cy": 115,
          "rx": 120,
          "ry": 78,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 150,
          "y": 86,
          "text_hi": "भक्त (मानव सत्ता)",
          "text_en": "Devotee (Human)",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 150,
          "y": 112,
          "text_hi": "जलपात्र · मदिरा · वेश",
          "text_en": "Vessel · Wine · Cloak",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 150,
          "y": 134,
          "text_hi": "वृत्ति · गृह · पादुका",
          "text_en": "Calling · Home · Sandals",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 150,
          "y": 156,
          "text_hi": "आँखों के कपोल का तकिया",
          "text_en": "Pillow of Warm Cheeks",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 274,
          "y1": 98,
          "x2": 364,
          "y2": 98,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "arrow",
          "x1": 364,
          "y1": 132,
          "x2": 274,
          "y2": 132,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 319,
          "y": 88,
          "text_hi": "आधार व अर्थ",
          "text_en": "Meaning & Form",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 319,
          "y": 150,
          "text_hi": "प्रेम व कृपा",
          "text_en": "Grace & Presence",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "ellipse",
          "cx": 490,
          "cy": 115,
          "rx": 120,
          "ry": 78,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 490,
          "y": 88,
          "text_hi": "प्रभु (ईश्वर)",
          "text_en": "The Lord (Divine)",
          "fill": "#92400E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 490,
          "y": 114,
          "text_hi": "भक्त बिना गृहहीन व निर्वासन",
          "text_en": "Homeless & Exiled without Devotee",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 490,
          "y": 136,
          "text_hi": "लबादा गिर जाएगा",
          "text_en": "Cloak Will Fall Away",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 490,
          "y": 158,
          "text_hi": "पाँवों में छाले, लहूलुहान",
          "text_en": "Blistered, Bleeding Feet",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### \"मेरे बिना तुम प्रभु\" का दार्शनिक मर्म\n- **भक्त की अनिवार्यता:** पारंपरिक भक्ति में भक्त भगवान के बिना अधूरा बताया जाता है, पर रिल्के इस संबंध का दूसरा पहलू उजागर करते हैं — **भगवान भी भक्त के बिना अधूरे हैं!** यदि भक्त न हो तो ईश्वर को पूजेगा कौन और उसकी कृपा का अनुभव कौन करेगा?\n- **प्रमुख रूपक:** कवि स्वयं को प्रभु का **जलपात्र**, **मदिरा**, **वेश (वस्त्र)**, **वृत्ति (आजीविका/कर्म)**, **गृह (घर)** और **पादुका (चप्पल)** कहता है। यदि जलपात्र टूट जाए या मदिरा सूख जाए या स्वादहीन हो जाए, तो प्रभु अपना अर्थ खो बैठेंगे।\n- **प्रभु की संभावित विवशता:** भक्त के न रहने पर प्रभु **गृहहीन और निर्वासन** में भटकेंगे; उनका **शानदार लबादा** गिर जाएगा; पादुका न होने से उनके पाँवों में **छाले पड़ जाएँगे और वे लहूलुहान होकर भटकेंगे**; और भक्त के नरम कपोलों रूपी तकिये पर विश्राम करने वाला प्रभु का **दृष्टि-सुख** बुझ जाएगा। अंत में कवि चिंतित होकर पूछते हैं — *\"मेरे बिना तुम प्रभु, क्या करोगे?\"*",
    "concept_md_en": "### Philosophical Core of Rilke Poem\n- **Mutuality of Devotion:** Reversing conventional hierarchy, Rilke suggests that God needs the human worshipper as much as the worshipper needs God.\n- **Rich Metaphors:** The devotee is God water-vessel, wine, garment, vocation, house, and sandals. Without him, God glorious cloak (*labada*) slips off, His unshod feet bleed with blisters, and His gaze loses the warm pillow of human cheeks.\n- **Deep Humanism:** The poem elevates human dignity — human consciousness gives divine glory its living home.",
    "exam_tip_hi": "BSEB का बार-बार आने वाला प्रश्न: **शानदार लबादा किसका गिर जाएगा?** उत्तर — **प्रभु (ईश्वर) का**, और **किसके बिना प्रभु गृहहीन हो जाएँगे?** उत्तर — **भक्त के बिना**!",
    "exam_tip_en": "Repeated PYQ: **Whose grand cloak (labada) will fall?** The **Lord**, who becomes homeless and bleeding-footed without His **devotee**.",
    "glossary_terms": [
      {
        "term_hi": "लबादा",
        "term_en": "Labada",
        "pronunciation_hi": "ल-बा-दा",
        "definition_hi": "लंबा ढीला राजसी या सम्मानजनक चोगा / वस्त्र (ईश्वर की महिमा का प्रतीक)।",
        "definition_en": "Long flowing cloak symbolizing divine splendour."
      },
      {
        "term_hi": "निर्वासन",
        "term_en": "Nirvasan",
        "pronunciation_hi": "निर्-वा-सन",
        "definition_hi": "घर या देश से निष्कासित होकर बेघर भटकने की स्थिति।",
        "definition_en": "Exile or state of being driven homeless."
      }
    ],
    "quick_check": {
      "q_hi": "रिल्के के अनुसार पादुका (भक्त) के न रहने पर प्रभु के पैरों की क्या दशा होगी?",
      "q_en": "According to Rilke, what happens to the Lord feet without His sandals (devotee)?",
      "answer_hi": "प्रभु के पाँवों में **छाले पड़ जाएँगे** और वे **लहूलुहान** होकर भटकेंगे।",
      "answer_en": "The Lord feet will develop **blisters** and wander **bloodied**."
    }
  },
  {
    "id": "hin11-sec5-translation",
    "order": 5,
    "heading_hi": "5. प्रमुख काव्यांशों का पंक्ति-दर-पंक्ति सरल भावार्थ (सप्रसंग व्याख्या)",
    "heading_en": "5. Line-by-Line Simple Meaning of Key Stanzas",
    "analogy_hi": "अक्षर-ज्ञान, लौटकर आऊँगा फिर और मेरे बिना तुम प्रभु — इन तीनों कविताओं की मर्मस्पर्शी पंक्तियाँ 5-अंकीय सप्रसंग व्याख्या में अक्सर पूछी जाती हैं। नीचे सभी महत्वपूर्ण पद्यांशों का स्पष्ट भावार्थ देखें।",
    "analogy_en": "Review the exact line-by-line meanings of landmark stanzas from Anamika, Jibanananda Das, and Rilke for full-marks 5M board answers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "काव्य खण्ड भाग-4: प्रमुख पंक्तियाँ और सरल हिंदी भावार्थ",
      "title_en": "Kavya Khand Part 4: Key Stanzas & Line-by-Line Meanings",
      "headers_hi": [
        "कवि एवं कविता",
        "मूल काव्यांश",
        "सरल हिंदी भावार्थ"
      ],
      "headers_en": [
        "Poet & Poem",
        "Original Lines",
        "Clear Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "अनामिका (अक्षर-ज्ञान)",
            "चौखटे में नहीं अँटता बेटे का क, कबूतर ही है न, फुदक जाता है जरा-सा।",
            "नन्हे बच्चे द्वारा लिखा \"क\" स्लेट के खाने में नहीं समाता; वह कबूतर की तरह चंचल होकर बाहर फुदक जाता है।"
          ],
          "cells_en": [
            "Anamika (Akshar-Gyan)",
            "Chaukhatte mein nahin ant-ta bete ka Ka...",
            "The child letter Ka refuses to stay inside the box, hopping out playfully like a pigeon."
          ]
        },
        {
          "cells_hi": [
            "अनामिका (अक्षर-ज्ञान)",
            "ङ के ड को वह समझता है माँ और उसके बगल के बिंदु को मानता है गोदी में बैठा बेटा।",
            "बच्चा ङ के ड को अपनी माँ और बगल के बिंदु को माँ की गोद में बैठा बालक समझकर भावुक हो जाता है।"
          ],
          "cells_en": [
            "Anamika (Akshar-Gyan)",
            "Nga ke Da ko samajhta hai Maa aur bindu ko beta...",
            "He imagines Da as Mother and the dot beside it as her little child sitting in her lap."
          ]
        },
        {
          "cells_hi": [
            "जीवनानंद (लौटकर आऊँगा)",
            "खेत हैं जहाँ धान के, बहती नदी के किनारे फिर आऊँगा लौटकर एक दिन बंगाल में।",
            "कवि को दृढ़ विश्वास है कि धान के खेतों व नदियों से सजे अपने प्रिय बंगाल में वे एक दिन फिर लौटकर आएँगे।"
          ],
          "cells_en": [
            "Jibanananda (Lautkar)",
            "Khet hain jahan dhan ke... phir aaunga lautkar Bangal mein",
            "The poet vows to return one day to Bengal lush paddy fields and flowing rivers."
          ]
        },
        {
          "cells_hi": [
            "जीवनानंद (लौटकर आऊँगा)",
            "आएगी रूपसा के गंदले-से पानी में नाव लिए जाते एक लड़के को उड़ते फटे पाल की नाव।",
            "बंगाल की रूपसा नदी के मटमैले जल में फटे पाल वाली नाव खेते बालक के सौंदर्य का सजीव चित्रण।"
          ],
          "cells_en": [
            "Jibanananda (Lautkar)",
            "Rupsa ke gandle paani mein phate paal ki naav...",
            "Vivid sketch of a boy steering a torn-sail boat across Rupsa river muddy waters."
          ]
        },
        {
          "cells_hi": [
            "रिल्के (मेरे बिना प्रभु)",
            "जब मेरा अस्तित्व न रहेगा प्रभु तब तुम क्या करोगे? जब मैं तुम्हारा जलपात्र टूटकर बिखर जाऊँगा...",
            "भक्त प्रभु से पूछता है कि यदि तुम्हारे प्रेम का पात्र रूपी मेरा अस्तित्व मिट गया तो तुम्हारी महिमा कैसे टिकेगी?"
          ],
          "cells_en": [
            "Rilke (Mere Bina)",
            "Jab mera astitva na rahega Prabhu tab tum kya karoge...",
            "If I, your water-vessel, shatter and vanish, how will your divine presence endure?"
          ]
        },
        {
          "cells_hi": [
            "रिल्के (मेरे बिना प्रभु)",
            "तुम्हारा शानदार लबादा गिर जाएगा... मेरे बिना तुम प्रभु, क्या करोगे?",
            "भक्त के अभाव में ईश्वर का गौरव रूपी लबादा गिर पड़ेगा और वे बिना अर्थ व सहारे के भटकेंगे।"
          ],
          "cells_en": [
            "Rilke (Mere Bina)",
            "Tumhara shandar labada gir jayega... mere bina kya karoge",
            "Without the devotee, God splendid cloak falls away and divinity wanders unanchored."
          ]
        }
      ]
    },
    "concept_md_hi": "### 5-अंकीय सप्रसंग व्याख्या मॉडल\n**काव्यांश:** *\"अनवरत कोशिश के बावजूद आ जाते हैं उस पर भी आँसू — पहली विफलता पर छलके ये आँसू ही हैं शायद प्रथमाक्षर सृष्टि की विकास-कथा के।\"*\n- **प्रसंग:** ये संवेदनशील पंक्तियाँ **गोधूलि भाग-2** में संकलित बिहार की सुप्रसिद्ध कवयित्री **अनामिका** की कविता **'अक्षर-ज्ञान'** (*कवि ने कहा* संग्रह) से उद्धृत हैं।\n- **व्याख्या:** कवयित्री एक छोटे बच्चे द्वारा वर्णमाला सीखने के क्रम का मर्मस्पर्शी चित्रण करती हैं। 'क, ख, ग, घ' लिखते हुए बच्चा 'ङ' पर अटक जाता है और लगातार अभ्यास के बाद भी जब वह अक्षर नहीं साध पाता, तो उसकी आँखों से पहली विफलता के आँसू छलक पड़ते हैं। कवयित्री इन आँसुओं को कमज़ोरी नहीं, बल्कि **सृष्टि की विकास-कथा के प्रथमाक्षर** मानती हैं — क्योंकि मनुष्य और सभ्यता का प्रत्येक महान विकास प्रारंभिक भूलों, संघर्ष और पुनः उठने के संकल्प से ही आरंभ होता है।\n- **विशेष:** सूक्ष्म बाल-मनोविज्ञान, वात्सल्य रस, सहज संवादात्मक भाषा व गहरा दार्शनिक संकेत।",
    "concept_md_en": "### Model 5-Mark Contextual Explanation\n- **Reference:** From Muzaffarpur-born poetess Anamika *Akshar-Gyan* (*Kavi Ne Kaha*, *Godhuli Part-2*).\n- **Explanation:** After tireless attempts to draw *Nga*, the toddler sheds his first tears of failure. Anamika hails these honest tears as the opening alphabet of human evolution, since every triumph grows out of perseverance.\n- **Craft:** Vatsalya Rasa, empathetic child psychology, and gentle conversational free verse.",
    "exam_tip_hi": "अनामिका की व्याख्या में **वात्सल्य रस एवं बाल-मनोविज्ञान**, जीवनानंद में **प्राकृतिक बिंब-विधान**, तथा रिल्के में **अद्वैत भाव एवं रहस्यवाद** अवश्य लिखें!",
    "exam_tip_en": "Note **Vatsalya Rasa** for Anamika, **nature imagery** for Jibanananda, and **devotional mysticism** for Rilke.",
    "glossary_terms": [
      {
        "term_hi": "दृष्टि-सुख",
        "term_en": "Drishti-Sukh",
        "pronunciation_hi": "दृष्-टि सु-ख",
        "definition_hi": "देखने का आनंद या कृपादृष्टि (जो भक्त के कपोलों के तकिये पर विश्राम करती थी)।",
        "definition_en": "Joy of divine gaze resting warmly upon the devotee."
      },
      {
        "term_hi": "पालना",
        "term_en": "Palna",
        "pronunciation_hi": "पा-ल-ना",
        "definition_hi": "झूला (कवि कोहरे को पालने की तरह झूलता देखते हैं)।",
        "definition_en": "Cradle (poetic metaphor for gentle Bengal winter mist)."
      }
    ],
    "quick_check": {
      "q_hi": "रिल्के की कविता में भक्त स्वयं को प्रभु के किन-किन रूपों में बताता है?",
      "q_en": "In what forms does the devotee describe himself in Rilke poem?",
      "answer_hi": "प्रभु का **जलपात्र, मदिरा, वेश (वस्त्र), वृत्ति (कर्म), गृह (घर)** और **पादुका**।",
      "answer_en": "As the Lord **vessel, wine, garment, vocation, home**, and **sandals**."
    }
  },
  {
    "id": "hin11-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर एवं BSEB PYQ (2018–2025) मास्टर बैंक",
    "heading_en": "6. Complete Textbook Q&As & BSEB PYQ (2018–2025) Master Bank",
    "analogy_hi": "काव्य खण्ड के अंतिम तीन पाठों से हर साल कम से कम 8–10 अंक के ऑब्जेक्टिव व सब्जेक्टिव प्रश्न आते हैं। नीचे सभी पाठ्यपुस्तक प्रश्नोत्तर और विगत बोर्ड PYQ दिए गए हैं।",
    "analogy_en": "These three concluding poems consistently yield 8–10 marks across OMR and subjective papers. Master all textbook exercises and PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि अभ्यास एवं BSEB PYQ 2018–2025 (काव्य खण्ड भाग-4)",
      "title_en": "Godhuli Exercises & Repeated BSEB PYQ (2018–2025)",
      "headers_hi": [
        "कविता एवं वर्ष",
        "महत्वपूर्ण प्रश्न",
        "सटीक बोर्ड उत्तर बिंदु"
      ],
      "headers_en": [
        "Poem & Year",
        "Important Question",
        "Board Answer Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "अक्षर-ज्ञान (BSEB 2021, 2024)",
            "कविता में \"क\" का विवरण स्पष्ट कीजिए।",
            "बेटे का \"क\" चौखटे में नहीं अँटता; वह कबूतर की भाँति चंचल होकर जरा-सा बाहर फुदक जाता है।"
          ],
          "cells_en": [
            "Akshar-Gyan (2021, 2024)",
            "Explain the description of letter Ka in the poem.",
            "The child letter Ka will not fit inside the square; like a pigeon, it hops out playfully."
          ]
        },
        {
          "cells_hi": [
            "अक्षर-ज्ञान (BSEB 2020, 2025)",
            "बेटे के आँसू कब आते हैं और क्यों?",
            "अनवरत कोशिश के बाद भी \"ङ\" न लिख पाने पर पहली विफलता के कारण बच्चे के आँसू छलक पड़ते हैं।"
          ],
          "cells_en": [
            "Akshar-Gyan (2020, 2025)",
            "When and why do the child tears fall?",
            "When tireless effort still fails to master Nga, tears of first frustration well up."
          ]
        },
        {
          "cells_hi": [
            "लौटकर आऊँगा (BSEB 2019, 2023)",
            "कवि अगले जन्म में बंगाल में किन रूपों में लौटने की संभावना व्यक्त करता है?",
            "मनुष्य न सही तो अबाबील, भोर का कौआ, किशोरी का हंस, उल्लू या सारस बनकर लौटना चाहते हैं।"
          ],
          "cells_en": [
            "Lautkar Aaunga (2019, 2023)",
            "In what forms does the poet imagine returning to Bengal?",
            "As a swallow, morning crow, swan, owl, or crane soaring amid evening clouds."
          ]
        },
        {
          "cells_hi": [
            "लौटकर आऊँगा (BSEB 2022, 2024)",
            "कवि किस तरह के बंगाल में एक दिन लौटकर आने की बात करता है?",
            "जहाँ धान के हरे खेत, बहती नदियाँ, कोहरे, कटहल की छाया, रूपसा नदी व सारसों की उड़ान हो।"
          ],
          "cells_en": [
            "Lautkar Aaunga (2022, 2024)",
            "What kind of Bengal does the poet long to return to?",
            "A natural Bengal of paddy fields, mist, jackfruit shade, Rupsa river, and flying cranes."
          ]
        },
        {
          "cells_hi": [
            "मेरे बिना प्रभु (BSEB 2020, 2024)",
            "कवि अपने को जलपात्र और मदिरा क्यों कहता है?",
            "क्योंकि भक्त के हृदय में ही ईश्वर का प्रेम-रस सँजोया जाता है; पात्र टूटने पर रस व्यर्थ हो जाएगा।"
          ],
          "cells_en": [
            "Mere Bina (2020, 2024)",
            "Why does Rilke call himself vessel and wine?",
            "Because the devotee heart holds God grace; if the vessel shatters, the divine wine spills."
          ]
        },
        {
          "cells_hi": [
            "मेरे बिना प्रभु (BSEB 2021, 2025)",
            "कविता के आधार पर भक्त और भगवान के बीच के संबंध पर प्रकाश डालिए।",
            "दोनों एक-दूसरे के पूरक हैं; भक्त बिना ईश्वर गृहहीन, लबादाहीन व अर्थहीन हो जाते हैं।"
          ],
          "cells_en": [
            "Mere Bina (2021, 2025)",
            "Illuminate the bond between devotee and God in the poem.",
            "They are mutually dependent; without the devotee, God loses home, cloak, and meaning."
          ]
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण गोधूलि अभ्यास प्रश्नोत्तर (अतिरिक्त प्रमुख उत्तर)\n1. **खालिस बेचैनी किसकी है और बेचैनी का क्या अभिप्राय है (अक्षर-ज्ञान)?** — खालिस बेचैनी खरगोश (और नन्हे बालक के चंचल मन) की है, जो अक्षर सीखने की उत्सुकता में पंक्ति से उतर जाता है।\n2. **कवि को किस बात का डर है (लौटकर आऊँगा फिर)?** — कवि को मृत्यु के बाद बंगाल के इस अनुपम सौंदर्य से बिछड़ने की चिंता है, इसलिए वे पक्षी बनकर भी यहीं लौटने का वचन देते हैं।\n3. **शानदार लबादा किसका गिर जाएगा और क्यों (मेरे बिना तुम प्रभु)?** — प्रभु (ईश्वर) का शानदार लबादा गिर जाएगा, क्योंकि भक्त ही ईश्वर का वेश और गौरव है; भक्त के न रहने पर ईश्वर की शोभा मिट जाएगी।\n4. **भाषा की बात:** प्रथमाक्षर = प्रथम + अक्षर (दीर्घ स्वर संधि); जलपात्र = जल का पात्र (संबंध तत्पुरुष); गृहहीन = गृह से हीन (अपादान तत्पुरुष); निर्वासन = निः + वासन (विसर्ग संधि)।",
    "concept_md_en": "### Additional Textbook Exercise Notes\n1. **Pure restlessness (Anamika):** Reflects the child lively eagerness as *Kha* slips below the line like a rabbit.\n2. **Poet longing (Jibanananda):** Deep reluctance to part from Bengal rural beauty even after death.\n3. **Falling cloak (Rilke):** God splendour depends on human devotion; without the devotee, the grand cloak falls.\n4. **Grammar:** *Prathamakshar* = *pratham + akshar* (Dirgha Sandhi); *Nirvasan* = *nih + vasan* (Visarga Sandhi).",
    "exam_tip_hi": "संधि-विच्छेद याद रखें: **प्रथमाक्षर = प्रथम + अक्षर** (दीर्घ संधि) तथा **निर्वासन = निः + वासन** (विसर्ग संधि)!",
    "exam_tip_en": "Grammar tip: **Prathamakshar** = *pratham + akshar* (Dirgha Sandhi); **Nirvasan** = *nih + vasan* (Visarga Sandhi).",
    "glossary_terms": [
      {
        "term_hi": "अस्तित्व",
        "term_en": "Astitva",
        "pronunciation_hi": "अस्-तित-व",
        "definition_hi": "होने का भाव या सत्ता (भक्त का अस्तित्व ईश्वर की महिमा का आधार है)।",
        "definition_en": "Existence or living presence."
      },
      {
        "term_hi": "कपोल",
        "term_en": "Kapol",
        "pronunciation_hi": "क-पोल",
        "definition_hi": "गाल (कवि भक्त के नरम कपोलों को प्रभु की दृष्टि के विश्राम का तकिया कहते हैं)।",
        "definition_en": "Cheeks (poetic pillow where the Lord gaze rests)."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"मेरे बिना तुम प्रभु\" मूल रूप से किस भाषा में लिखी गई थी?",
      "q_en": "In which original language was \"Mere Bina Tum Prabhu\" composed?",
      "answer_hi": "**जर्मन भाषा** में (रेनर मारिया रिल्के द्वारा, जिसका हिंदी अनुवाद धर्मवीर भारती ने किया)।",
      "answer_en": "In **German** by Rainer Maria Rilke (translated to Hindi by Dharmavir Bharati)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "अनामिका (अक्षर-ज्ञान)",
      "fact_hi": "जन्म 17 अगस्त 1961, मुजफ्फरपुर (बिहार); पिता: श्यामनंदन किशोर; संग्रह: कवि ने कहा; टोकरी में दिगंत (साहित्य अकादमी)।",
      "fact_en": "Born 1961 Muzaffarpur (Bihar); from Kavi Ne Kaha; Sahitya Akademi winner."
    },
    {
      "tag": "जीवनानंद दास",
      "fact_hi": "1899–1954 (बारीसाल, बंगाल); वनलता सेन (1952 पुरस्कार); अनुवादक: प्रयाग शुक्ल; रूपसा नदी।",
      "fact_en": "1899–1954 (Bengal); Banalata Sen; Translator: Prayag Shukla; Rupsa river."
    },
    {
      "tag": "रेनर मारिया रिल्के",
      "fact_hi": "4 दिस. 1875 प्राग (ऑस्ट्रिया) – 1926; जर्मन कवि; अनुवादक: धर्मवीर भारती (देशांतर)।",
      "fact_en": "1875–1926 (Prague); German poet; Translator: Dharmavir Bharati (Deshantar)."
    },
    {
      "tag": "मुख्य बिंब",
      "fact_hi": "क=कबूतर, ख=खरगोश, ग=गमला, घ=घड़ा, ङ=माँ-बेटा; भक्त=जलपात्र, मदिरा, वेश, पादुका।",
      "fact_en": "Ka-Gha animal/pot imagery; Nga=Mother-child; Devotee=vessel, wine, cloak, sandals."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "दोनों अनूदित कविताओं के अनुवादकों (प्रयाग शुक्ल और धर्मवीर भारती) को आपस में बदल देना।",
      "mistake_en": "Swapping the Hindi translators Prayag Shukla and Dharmavir Bharati.",
      "fix_hi": "याद रखें: बांग्ला *लौटकर आऊँगा फिर* -> **प्रयाग शुक्ल**; जर्मन *मेरे बिना तुम प्रभु* -> **धर्मवीर भारती**!",
      "fix_en": "Bengali poem -> **Prayag Shukla**; German poem -> **Dharmavir Bharati**."
    },
    {
      "mistake_hi": "अनामिका का जन्मस्थान पटना या दिल्ली लिख देना।",
      "mistake_en": "Writing Patna or Delhi as Anamika birthplace.",
      "fix_hi": "अनामिका का जन्म **मुजफ्फरपुर (बिहार)** में हुआ था।",
      "fix_en": "Anamika was born in **Muzaffarpur, Bihar**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "\"ङ\" का माँ-बेटा बिंब व विफलता के प्रथमाक्षर आँसू (अक्षर-ज्ञान)",
      "topic_en": "Nga mother-child metaphor & first tears (Anamika)",
      "years": [
        "2020",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बंगाल की प्रकृति व रूपसा नदी (जीवनानंद दास)",
      "topic_en": "Bengal landscapes & Rupsa river (Jibanananda Das)",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भक्त-भगवान की पारस्परिक निर्भरता व शानदार लबादा (रिल्के)",
      "topic_en": "Mutual dependence of devotee & Lord (Rilke)",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch11',
  3,
  'छात्र अक्षर-ज्ञान के बाल-मनोविज्ञान, लौटकर आऊँगा फिर के प्राकृतिक बिंबों और मेरे बिना तुम प्रभु के अद्वैत दर्शन को समझकर 2M व 5M बोर्ड उत्तर लिख सकेंगे।',
  'Students will interpret child psychology in Akshar-Gyan, nature imagery in Lautkar Aaunga Phir, and mutual devotion in Rilke poem.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अनामिका का \"अक्षर-ज्ञान\": श्यामपट्ट पर क-ख-ग-घ-ङ का जीवंत विश्लेषण",
    "phase_en": "Anamika \"Akshar-Gyan\": Blackboard Breakdown of Ka to Nga",
    "teacher_action_hi": "ब्लैकबोर्ड पर बड़े अक्षरों में \"क, ख, ग, घ, ङ\" लिखें और प्रत्येक के सामने कबूतर, खरगोश, गमला, घड़ा तथा \"ड = माँ + बिंदु = बेटा\" अंकित करें। बिहार (मुजफ्फरपुर) की कवयित्री अनामिका का गौरव बताएँ।",
    "teacher_action_en": "Write Ka-Nga boldly on the board paired with pigeon, rabbit, pot, pitcher, and Mother-child; highlight Muzaffarpur literary pride.",
    "student_check_hi": "छात्रों से पूछें: \"कवयित्री ने आँसुओं को प्रथमाक्षर क्यों कहा है?\"",
    "student_check_en": "Ask students why Anamika calls the child tears \"Prathamakshar\"."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "जीवनानंद दास की \"लौटकर आऊँगा फिर\": मातृभूमि प्रेम और प्रकृति-चित्रण",
    "phase_en": "Jibanananda Das: Love of Homeland & Bengal Imagery",
    "teacher_action_hi": "धान के खेत, कटहल की छाया, रूपसा नदी और सारस के चित्र शब्दों में उकेरें। छात्रों से अपने बिहार के गाँव के प्रिय दृश्यों से इसकी तुलना कराएँ।",
    "teacher_action_en": "Paint the Bengal rural landscapes verbally and invite students to compare them with their own Bihar villages.",
    "student_check_hi": "दो छात्रों से बंगाल की नदी (रूपसा) और हिंदी अनुवादक (प्रयाग शुक्ल) का नाम पूछें।",
    "student_check_en": "Cold-call the river name (Rupsa) and Hindi translator (Prayag Shukla)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "रिल्के की \"मेरे बिना तुम प्रभु\": भक्त-भगवान अद्वैत संवाद व सप्रसंग व्याख्या",
    "phase_en": "Rilke \"Mere Bina Tum Prabhu\": Devotee-God Dialogue & 5M Drill",
    "teacher_action_hi": "शिक्षक-विद्यार्थी के उदाहरण से पारस्परिक निर्भरता समझाएँ; ब्लैकबोर्ड पर भक्त के 6 रूप (जलपात्र, मदिरा, वेश, वृत्ति, गृह, पादुका) लिखवाकर 5-अंकीय व्याख्या अभ्यास कराएँ।",
    "teacher_action_en": "Use the teacher-student analogy to explain mutual dependence; list all 6 devotee metaphors and coach 5-mark writing.",
    "student_check_hi": "प्रत्येक छात्र से एक अनुवादक का नाम और रिल्के के दो रूपक कॉपी पर लिखवाएँ।",
    "student_check_en": "Have each student write the translator name and two Rilke metaphors."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड काव्य खण्ड भाग-4 मुख्य सारणी",
    "heading_en": "Blackboard Kavya Khand Part 4 Summary",
    "points_hi": [
      "अक्षर-ज्ञान (अनामिका, मुजफ्फरपुर) -> क(कबूतर), ख(खरगोश), ग(गमला), घ(घड़ा), ङ(माँ+बेटा)",
      "लौटकर आऊँगा फिर (जीवनानंद दास, अनुवाद: प्रयाग शुक्ल) -> धान खेत, रूपसा नदी, अबाबील/हंस/सारस",
      "मेरे बिना तुम प्रभु (रिल्के, जर्मन, अनुवाद: धर्मवीर भारती) -> जलपात्र, मदिरा, लबादा, पादुका",
      "अद्वैत भाव: भक्त बिना ईश्वर गृहहीन व अर्थहीन हो जाते हैं"
    ],
    "points_en": [
      "Akshar-Gyan (Anamika, Muzaffarpur) -> Ka-Nga learning journey + tears as first letters",
      "Lautkar Aaunga Phir (Jibanananda, tr. Prayag Shukla) -> Bengal fields, Rupsa river, birds",
      "Mere Bina Tum Prabhu (Rilke, tr. Dharmavir Bharati) -> Vessel, wine, cloak, sandals",
      "Core insight: Devotee and God complete each other"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा गाँव — लौटकर आऊँगा फिर (5-मिनट सृजनात्मक गतिविधि)",
    "title_en": "My Bihar Village — Creative Reflection (5-Min Activity)",
    "materials_hi": "केवल स्लेट या कॉपी",
    "materials_en": "Notebooks only",
    "steps_hi": "जीवनानंद दास की शैली में प्रत्येक छात्र अपने गाँव की 3 प्रिय चीज़ें (कोई नदी/पोखर, पेड़, फसल या पक्षी) लिखकर 2 पंक्तियाँ कक्षा में सुनाए।",
    "steps_en": "Inspired by Jibanananda Das, each student lists 3 beloved sights of their Bihar village (river, tree, crop, bird) and shares 2 lines."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अनामिका, जीवनानंद दास व रिल्के का जीवन-परिचय, अनुवादकों के नाम और 8 कठिन शब्दार्थ कॉपी में लिखें।",
    "task_en": "Copy poet bios, translator names, and 8 glossary meanings neatly."
  },
  {
    "level": "BOARD",
    "task_hi": "3 लघु उत्तरीय PYQ (ङ का अर्थ, रूपसा नदी व बंगाल रूप, शानदार लबादा) 40–50 शब्दों में लिखें।",
    "task_en": "Answer 3 BSEB 2-mark PYQs in 40–50 words each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"भक्त के बिना भगवान भी अधूरे हैं\" — रिल्के की कविता के आधार पर 6 वाक्यों में तर्कसंगत टिप्पणी लिखें।",
    "task_en": "Write a 6-sentence reflection on why God needs the devotee in Rilke poem."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"प्रयाग शुक्ल\" और \"धर्मवीर भारती\" को इन कविताओं का मूल कवि लिख देते हैं।",
    "misconception_en": "Students mistake the translators Prayag Shukla and Dharmavir Bharati for the original poets.",
    "correction_hi": "स्पष्ट भेद कराएँ: मूल कवि **जीवनानंद दास** (बांग्ला) व **रिल्के** (जर्मन) हैं; प्रयाग शुक्ल व धर्मवीर भारती इनके **हिंदी अनुवादक** हैं।",
    "correction_en": "Clarify: Jibanananda Das and Rilke are original poets; Prayag Shukla and Dharmavir Bharati are Hindi translators."
  },
  {
    "misconception_hi": "छात्र अक्षर-ज्ञान में \"ङ\" के बिंदु को केवल व्याकरण की बिंदी लिखकर माँ-बेटा रूपक छोड़ देते हैं।",
    "misconception_en": "Students skip the Mother-and-child lap metaphor while explaining Nga.",
    "correction_hi": "पूरे 2 अंक के लिए स्पष्ट लिखें: बच्चा \"ड\" को **माँ** और बगल के बिंदु को **गोदी में बैठा बेटा** समझता है।",
    "correction_en": "For full 2 marks, explicitly state Da = Mother and the dot = child sitting in her lap."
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
    '10000017-0011-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'कवि व अनुवादक फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'अक्षर-ज्ञान, लौटकर आऊँगा फिर और मेरे बिना तुम प्रभु के मूल कवि, भाषा और अनुवादक कौन हैं?',
    'Identify the original poets, languages, and Hindi translators for the three poems.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अक्षर-ज्ञान · लौटकर आऊँगा फिर · मेरे बिना तुम प्रभु — मूल कवि, भाषा और हिंदी अनुवादक बताएँ।",
  "front_en": "State poet, original language, and translator for all three poems.",
  "back_hi": "अक्षर-ज्ञान: अनामिका (हिंदी, मुजफ्फरपुर) · लौटकर आऊँगा फिर: जीवनानंद दास (बांग्ला; अनुवाद: प्रयाग शुक्ल) · मेरे बिना तुम प्रभु: रेनर मारिया रिल्के (जर्मन; अनुवाद: धर्मवीर भारती)।",
  "back_en": "Akshar-Gyan: Anamika (Hindi) · Lautkar Aaunga Phir: Jibanananda Das (Bengali; tr. Prayag Shukla) · Mere Bina Tum Prabhu: Rilke (German; tr. Dharmavir Bharati).",
  "pronunciation_hi": "अ-ना-मि-का · जी-व-ना-नंद दास · रे-नर मा-रि-या रिल्-के",
  "mnemonic_hi": "अनुवाद ट्रिक: जी-प्र (जीवनानंद-प्रयाग शुक्ल) और रि-ध (रिल्के-धर्मवीर भारती)!",
  "mnemonic_en": "Translator pair: Jibanananda = Prayag Shukla; Rilke = Dharmavir Bharati."
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'वर्णमाला व रिल्के रूपक फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'अक्षर-ज्ञान के पाँच अक्षर-बिंब और रिल्के के भक्त-प्रतीक कौन-से हैं?',
    'Recall the 5 alphabet images in Akshar-Gyan and the devotee metaphors in Rilke poem.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "क, ख, ग, घ, ङ के बिंब तथा रिल्के में भक्त के 5 प्रमुख रूपक बताएँ।",
  "front_en": "List the 5 alphabet symbols (Ka–Nga) and 5 devotee metaphors of Rilke.",
  "back_hi": "अक्षर-ज्ञान: क=कबूतर, ख=खरगोश, ग=गमला, घ=घड़ा, ङ=माँ(ड)+गोद में बेटा(बिंदु) · रिल्के: भक्त=जलपात्र, मदिरा, वेश(लबादा), वृत्ति, गृह व पादुका।",
  "back_en": "Akshar-Gyan: Ka-pigeon, Kha-rabbit, Ga-pot, Gha-pitcher, Nga-Mother+child · Rilke: vessel, wine, cloak, home, sandals.",
  "pronunciation_hi": "क-बू-तर · खर-गोश · जल-पात्र · पा-दु-का",
  "mnemonic_hi": "ड = माँ और बगल का बिंदु = गोदी में बैठा बेटा!",
  "mnemonic_en": "Da = Mother, dot = child in her lap!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'काव्य-प्रतीक मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के शब्द/अक्षर को स्तंभ B के सही संदर्भ से मिलाएँ:',
    'Match each term in Column A with its exact literary context in Column B:',
    NULL, NULL,
    'तीनों कविताओं के विशिष्ट प्रतीकों (खरगोश, रूपसा, लबादा, प्रथमाक्षर) को जोड़ें।', 'Pair signature cues like rabbit, Rupsa, Labada, and Prathamakshar accurately.',
    'खरगोश = ख की बेचैनी; रूपसा = बंगाल की नदी; शानदार लबादा = प्रभु का वस्त्र; प्रथमाक्षर = विफलता के आँसू।', 'All four items match cleanly to their exact poems.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही साहित्यिक जोड़े मिलाएँ",
  "instruction_en": "Match each symbol to its exact poem reference",
  "pairs": [
    {
      "id": "h11-m1",
      "left_hi": "खरगोश की खालिस बेचैनी",
      "left_en": "Pure restlessness of a rabbit",
      "right_hi": "बेटे का \"ख\" अक्षर (अनामिका)",
      "right_en": "Child letter Kha (Anamika)"
    },
    {
      "id": "h11-m2",
      "left_hi": "रूपसा का गंदला पानी",
      "left_en": "Muddy waters of Rupsa",
      "right_hi": "फटे पाल की नाव व बंगाल (जीवनानंद)",
      "right_en": "Torn-sail boat in Bengal (Jibanananda)"
    },
    {
      "id": "h11-m3",
      "left_hi": "शानदार लबादा गिर जाना",
      "left_en": "Grand cloak slipping off",
      "right_hi": "भक्त बिना प्रभु की दशा (रिल्के)",
      "right_en": "God state without devotee (Rilke)"
    },
    {
      "id": "h11-m4",
      "left_hi": "सृष्टि की विकास-कथा के प्रथमाक्षर",
      "left_en": "First letters of creation story",
      "right_hi": "पहली विफलता पर छलके आँसू",
      "right_en": "Tears shed on first failure"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'काव्य-पंक्ति निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'जीवनानंद दास के बंगाल-प्रेम की प्रसिद्ध पंक्ति को शुद्ध क्रम में सजाएँ:',
    'Arrange Jibanananda Das famous vow of returning to Bengal:',
    NULL, NULL,
    '"फिर आऊँगा लौटकर" के बाद "एक दिन बंगाल में" क्रम रखें।', 'Place "फिर आऊँगा लौटकर" followed by "एक दिन बंगाल में".',
    'सही पंक्ति: "फिर आऊँगा लौटकर एक दिन बंगाल में" — मातृभूमि के प्रति अनंत अनुराग।', 'Exact line: "फिर आऊँगा लौटकर एक दिन बंगाल में".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जीवनानंद दास की पंक्ति: फिर आऊँगा लौटकर एक दिन बंगाल में।",
  "prompt_en": "Assemble Jibanananda Das promise to return to Bengal",
  "grammar_formula": "क्रिया-विशेषण (फिर) + क्रिया (आऊँगा लौटकर) + काल (एक दिन) + अधिकरण (बंगाल में)",
  "tokens": [
    "फिर",
    "आऊँगा",
    "लौटकर",
    "एक",
    "दिन",
    "बंगाल",
    "में"
  ],
  "distractors": [
    "जाऊँगा",
    "विदेश"
  ],
  "correct_sentence": "फिर आऊँगा लौटकर एक दिन बंगाल में",
  "pronunciation_hi": "फिर आ-ऊँ-गा लौट-कर एक दिन बं-गाल में"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'काव्य-पंक्ति निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'अनामिका की कविता "अक्षर-ज्ञान" की आरंभिक पंक्ति को शुद्ध क्रम में सजाएँ:',
    'Arrange the opening line of Anamika poem "Akshar-Gyan":',
    NULL, NULL,
    '"चौखटे में" से शुरू कर "नहीं अँटता बेटे का क" सजाएँ।', 'Begin with "चौखटे में", followed by "नहीं अँटता बेटे का क".',
    'सही पंक्ति: "चौखटे में नहीं अँटता बेटे का क" — बच्चे की अक्षर-साधना का सजीव आरंभ।', 'Exact line: "चौखटे में नहीं अँटता बेटे का क".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अनामिका की पंक्ति: चौखटे में नहीं अँटता बेटे का क।",
  "prompt_en": "Assemble the opening line of Akshar-Gyan",
  "grammar_formula": "अधिकरण (चौखटे में) + निषेध-क्रिया (नहीं अँटता) + संबंध-कर्ता (बेटे का क)",
  "tokens": [
    "चौखटे",
    "में",
    "नहीं",
    "अँटता",
    "बेटे",
    "का",
    "क"
  ],
  "distractors": [
    "गमले",
    "ग"
  ],
  "correct_sentence": "चौखटे में नहीं अँटता बेटे का क",
  "pronunciation_hi": "चौ-ख-टे में न-हीं अँट-ता बे-टे का क"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'बिहार बोर्ड के 2-अंकीय प्रश्न "रिल्के ने स्वयं को प्रभु का जलपात्र और मदिरा क्यों कहा है?" का सर्वोत्तम उत्तर चुनें:',
    'Pick the full-marks BSEB 2-mark answer to "Why does Rilke call himself the Lord vessel and wine?":',
    NULL, NULL,
    'भक्त के हृदय में ईश्वर के प्रेम-रस का आधार और दोनों की पारस्परिक निर्भरता वाला उत्तर चुनें।', 'Choose the response highlighting the devotee as the vessel holding divine grace and mutual dependence.',
    'भक्त का हृदय ही वह जलपात्र है जिसमें ईश्वर का प्रेम-रस (मदिरा) सुरक्षित रहता है; यदि भक्त टूट जाए या मिट जाए तो ईश्वर की सत्ता और महिमा का स्वाद भी व्यर्थ हो जाएगा।', 'The devotee heart is the living vessel holding God grace; if the devotee vanishes, divine essence loses its receptacle and meaning.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक जाँच: \"जलपात्र और मदिरा का क्या आशय है?\"",
  "scene_title_en": "BSEB Marking Check: \"Meaning of Vessel and Wine\"",
  "prompt_hi": "नीचे दिए गए चार उत्तरों में से कौन-सा उत्तर पूरे 2/2 अंक प्राप्त करेगा?",
  "prompt_en": "Select the accurate response deserving full 2/2 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि रिल्के को मिट्टी के बर्तन बनाने का शौक था और वे प्राग के कुम्हार थे।",
      "label_en": "Because Rilke was a potter from Prague who loved making clay jars."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि बंगाल की रूपसा नदी का जलपात्र फटे पाल की नाव में रखा था।",
      "label_en": "Because a water jar was placed in the boat on Rupsa river."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "क्योंकि बेटे का घड़ा लुढ़ककर टूट गया था और उसमें पानी नहीं बचा था।",
      "label_en": "Because the child letter Gha tumbled like a broken pitcher."
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "कवि रिल्के के अनुसार भक्त का हृदय ही ईश्वर के प्रेम-रस का आधार (जलपात्र व मदिरा) है; यदि भक्त का अस्तित्व मिट जाए तो ईश्वर की कृपा और महिमा का आस्वादन करने वाला कोई न रहेगा।",
      "label_en": "Per Rilke, the devotee heart is the very vessel and wine of divine grace; if the devotee ceases to exist, God glory loses its living anchor and meaning."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'अनामिका जन्मस्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'कवयित्री अनामिका का जन्म बिहार के किस जिले में हुआ था?',
    'In which district of Bihar was poetess Anamika born?',
    $json$[{"key":"A","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"},{"key":"B","text_hi":"दरभंगा","text_en":"Darbhanga"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"नालंदा","text_en":"Nalanda"}]$json$::jsonb, 'A',
    '17 अगस्त 1961 को उत्तर बिहार के प्रसिद्ध लीची नगर में।', 'Born on 17 August 1961 in north Bihar famed city.',
    'कवयित्री अनामिका का जन्म 17 अगस्त 1961 को मुजफ्फरपुर (बिहार) में हुआ था।', 'Anamika was born in Muzaffarpur, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'अक्षर-ज्ञान घड़ा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"अक्षर-ज्ञान" कविता में घड़े-सा लुढ़कता हुआ कौन-सा अक्षर है?',
    'In "Akshar-Gyan", which letter rolls down like a pitcher?',
    $json$[{"key":"A","text_hi":"ग","text_en":"Ga"},{"key":"B","text_hi":"घ","text_en":"Gha"},{"key":"C","text_hi":"क","text_en":"Ka"},{"key":"D","text_hi":"ख","text_en":"Kha"}]$json$::jsonb, 'B',
    '"घ" से घड़ा — ठीक गमले-से टूटते "ग" के बाद।', 'Directly follows pot-breaking Ga.',
    'कविता में गमले-सा टूटता "ग" और घड़े-सा लुढ़कता "घ" चित्रित किया गया है।', 'Letter Gha tumbles like a water pitcher (ghada).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'अक्षर-ज्ञान ङ बिंब MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '"अक्षर-ज्ञान" में बेटा "ङ" के "ड" को क्या समझता है?',
    'In "Akshar-Gyan", what does the child imagine the "Da" inside "Nga" to be?',
    $json$[{"key":"A","text_hi":"पिता","text_en":"Father"},{"key":"B","text_hi":"शिक्षक","text_en":"Teacher"},{"key":"C","text_hi":"माँ","text_en":"Mother"},{"key":"D","text_hi":"मित्र","text_en":"Friend"}]$json$::jsonb, 'C',
    'और उसके बगल के बिंदु को गोदी में बैठा बेटा मानता है।', 'With the dot beside it imagined as the child in her lap.',
    'बच्चा "ङ" के "ड" को माँ और उसके बगल के बिंदु को गोदी में बैठा बेटा समझता है।', 'The child sees Da as Mother and the dot as her baby.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'जीवनानंद भाषा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'जीवनानंद दास किस भाषा के सुप्रसिद्ध आधुनिक कवि थे?',
    'Jibanananda Das was an acclaimed modern poet of which language?',
    $json$[{"key":"A","text_hi":"ओड़िया","text_en":"Odia"},{"key":"B","text_hi":"मराठी","text_en":"Marathi"},{"key":"C","text_hi":"तमिल","text_en":"Tamil"},{"key":"D","text_hi":"बांग्ला","text_en":"Bengali"}]$json$::jsonb, 'D',
    'रवींद्रनाथ टैगोर के बाद इस भाषा के सर्वाधिक लोकप्रिय कवि।', 'Most beloved modern poet of this language after Tagore.',
    'जीवनानंद दास बांग्ला भाषा के युगप्रवर्तक आधुनिक कवि थे; "वनलता सेन" उनकी अमर कृति है।', 'Jibanananda Das was a towering modern Bengali poet.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'लौटकर आऊँगा अनुवादक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"लौटकर आऊँगा फिर" कविता का बांग्ला से हिंदी में अनुवाद किसने किया है?',
    'Who translated "Lautkar Aaunga Phir" from Bengali into Hindi?',
    $json$[{"key":"A","text_hi":"प्रयाग शुक्ल","text_en":"Prayag Shukla"},{"key":"B","text_hi":"धर्मवीर भारती","text_en":"Dharmavir Bharati"},{"key":"C","text_hi":"अशोक वाजपेयी","text_en":"Ashok Vajpeyi"},{"key":"D","text_hi":"विनोद कुमार शुक्ल","text_en":"Vinod Kumar Shukla"}]$json$::jsonb, 'A',
    'यह नाम "प्रयाग" से शुरू होता है (धर्मवीर भारती ने रिल्के का अनुवाद किया था)।', 'Starts with Prayag (distinct from Dharmavir Bharati who translated Rilke).',
    'प्रसिद्ध कवि-कला समीक्षक प्रयाग शुक्ल ने "लौटकर आऊँगा फिर" का हिंदी भाषांतरण किया है।', 'Prayag Shukla translated Lautkar Aaunga Phir into Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'रूपसा नदी MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"लौटकर आऊँगा फिर" कविता में कवि ने बंगाल की किस नदी के गंदले पानी का उल्लेख किया है?',
    'Which Bengal river muddy waters are mentioned in "Lautkar Aaunga Phir"?',
    $json$[{"key":"A","text_hi":"दामोदर","text_en":"Damodar"},{"key":"B","text_hi":"रूपसा","text_en":"Rupsa"},{"key":"C","text_hi":"तीस्ता","text_en":"Teesta"},{"key":"D","text_hi":"कोसी","text_en":"Kosi"}]$json$::jsonb, 'B',
    'इसी नदी पर एक लड़का फटे पाल वाली नाव खेता है।', 'The river where a boy steers a torn-sail boat.',
    'कविता में बंगाल की रूपसा नदी के गंदले पानी और फटे पाल वाली नाव का सुंदर बिंब है।', 'The poem evokes the muddy waters of the Rupsa river.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'रिल्के अनुवादक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'रेनर मारिया रिल्के की कविता "मेरे बिना तुम प्रभु" का हिंदी अनुवाद किसने किया?',
    'Who translated Rainer Maria Rilke "Mere Bina Tum Prabhu" into Hindi?',
    $json$[{"key":"A","text_hi":"प्रयाग शुक्ल","text_en":"Prayag Shukla"},{"key":"B","text_hi":"कुँवर नारायण","text_en":"Kunwar Narayan"},{"key":"C","text_hi":"धर्मवीर भारती","text_en":"Dharmavir Bharati"},{"key":"D","text_hi":"यतीन्द्र मिश्र","text_en":"Yatindra Mishra"}]$json$::jsonb, 'C',
    'उन्होंने "देशांतर" नामक अनूदित कविता-संग्रह में इसे प्रकाशित किया।', 'He published it in his translated anthology Deshantar.',
    'धर्मवीर भारती ने जर्मन कवि रिल्के की इस कविता का हिंदी अनुवाद "देशांतर" संकलन में किया है।', 'Dharmavir Bharati translated Mere Bina Tum Prabhu in Deshantar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'रिल्के लबादा MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"मेरे बिना तुम प्रभु" कविता के अनुसार भक्त के न रहने पर किसका "शानदार लबादा" गिर जाएगा?',
    'According to "Mere Bina Tum Prabhu", whose "grand cloak" will slip off without the devotee?',
    $json$[{"key":"A","text_hi":"राजा का","text_en":"The king"},{"key":"B","text_hi":"सैनिक का","text_en":"The soldier"},{"key":"C","text_hi":"यात्री का","text_en":"The traveller"},{"key":"D","text_hi":"प्रभु (ईश्वर) का","text_en":"The Lord (God)"}]$json$::jsonb, 'D',
    'भक्त स्वयं को ईश्वर का वेश व गौरव बताता है।', 'The devotee calls himself God own garment and splendour.',
    'रिल्के कहते हैं कि भक्त के बिना प्रभु (ईश्वर) का शानदार लबादा गिर जाएगा।', 'Without the devotee, the Lord grand cloak falls away.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'Exam Pool: अनामिका संग्रह', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'अनामिका की कविता "अक्षर-ज्ञान" किस संकलन से ली गई है?',
    'From which collection is Anamika poem "Akshar-Gyan" selected?',
    $json$[{"key":"A","text_hi":"कवि ने कहा","text_en":"Kavi Ne Kaha"},{"key":"B","text_hi":"इन दिनों","text_en":"In Dinon"},{"key":"C","text_hi":"सदानीरा","text_en":"Sadanira"},{"key":"D","text_hi":"ग्राम्या","text_en":"Gramya"}]$json$::jsonb, 'A',
    'तीन शब्दों का शीर्षक जिसमें "कवि" शब्द आता है।', 'Three-word title beginning with "Kavi".',
    '"अक्षर-ज्ञान" कविता अनामिका की चयनित कविताओं की श्रृंखला "कवि ने कहा" से ली गई है।', 'Akshar-Gyan is drawn from Kavi Ne Kaha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'Exam Pool: जीवनानंद वनलता सेन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2021',
    'जीवनानंद दास के किस काव्य-ग्रंथ को 1952 में "श्रेष्ठ काव्य ग्रंथ" का पुरस्कार मिला था?',
    'Which poetry book by Jibanananda Das won the Best Poetry Book award in 1952?',
    $json$[{"key":"A","text_hi":"झरा पालक","text_en":"Jhara Palak"},{"key":"B","text_hi":"वनलता सेन","text_en":"Banalata Sen"},{"key":"C","text_hi":"महापृथिवी","text_en":"Mahaprithivi"},{"key":"D","text_hi":"धूसर पांडुलिपि","text_en":"Dhusar Pandulipi"}]$json$::jsonb, 'B',
    'बांग्ला साहित्य की सर्वाधिक प्रसिद्ध स्त्री-नाम वाली कृति।', 'His most celebrated work named after an iconic poetic figure.',
    'जीवनानंद दास की कालजयी कृति "वनलता सेन" को 1952 में श्रेष्ठ काव्य ग्रंथ का सम्मान मिला।', 'Banalata Sen received the 1952 Best Poetry Book award.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'Exam Pool: रिल्के जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'रेनर मारिया रिल्के का जन्म 4 दिसंबर 1875 को कहाँ हुआ था?',
    'Where was Rainer Maria Rilke born on 4 December 1875?',
    $json$[{"key":"A","text_hi":"पेरिस (फ्रांस)","text_en":"Paris (France)"},{"key":"B","text_hi":"लंदन (इंग्लैंड)","text_en":"London (England)"},{"key":"C","text_hi":"प्राग (ऑस्ट्रिया / वर्तमान चेक गणराज्य)","text_en":"Prague (Austria / Czechia)"},{"key":"D","text_hi":"रोम (इटली)","text_en":"Rome (Italy)"}]$json$::jsonb, 'C',
    'मध्य यूरोप का ऐतिहासिक नगर जो उस समय ऑस्ट्रिया साम्राज्य में था।', 'Historic Central European city then under the Austrian Empire.',
    'रेनर मारिया रिल्के का जन्म 4 दिसंबर 1875 को प्राग (ऑस्ट्रिया) में हुआ था।', 'Rilke was born in Prague (Austria) in 1875.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'Exam Pool: रिल्के चरण-रक्षा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"मेरे बिना तुम प्रभु" में भक्त को प्रभु के पैरों की क्या बताया गया है?',
    'In "Mere Bina Tum Prabhu", what is the devotee described as for the Lord feet?',
    $json$[{"key":"A","text_hi":"धूल","text_en":"Dust"},{"key":"B","text_hi":"पुष्प","text_en":"Flower"},{"key":"C","text_hi":"छाया","text_en":"Shadow"},{"key":"D","text_hi":"पादुका (चप्पल)","text_en":"Sandals (Paduka)"}]$json$::jsonb, 'D',
    'जिसके न रहने पर प्रभु के पाँवों में छाले पड़ जाएँगे और वे लहूलुहान हो जाएँगे।', 'Without which the Lord feet become blistered and bloodied.',
    'भक्त स्वयं को प्रभु की पादुका बताता है जिसके बिना ईश्वर के पाँव लहूलुहान होकर भटकेंगे।', 'The devotee calls himself the Lord sandals (paduka).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'बेटा "ङ" के "ड" और बिंदु को क्या समझता है तथा उसके आँसू कब छलकते हैं? ("अक्षर-ज्ञान" के आधार पर लिखें)',
    'What does the child see in the "Da" and dot of "Nga", and when do his tears fall? (Based on Akshar-Gyan)',
    NULL, NULL,
    '"ड" = माँ, बिंदु = गोदी में बैठा बेटा, और लगातार कोशिश के बाद पहली विफलता का उल्लेख करें।', 'State Da = Mother, dot = child in lap, and tears from earnest failure.',
    NULL, NULL,
    'कवयित्री **अनामिका** की कविता *अक्षर-ज्ञान* के अनुसार नन्हा बेटा **''ङ''** के **''ड''** को अपनी **माँ** और उसके बगल में लगे **बिंदु** को माँ की **गोदी में बैठा बेटा** समझता है। जब वह अनवरत (लगातार) कोशिश करने के बावजूद माँ-बेटे रूपी इस अक्षर को ठीक से नहीं लिख पाता, तब उसकी **पहली विफलता** पर आँखों से आँसू छलक पड़ते हैं।', 'In **Anamika** *Akshar-Gyan*, the little boy imagines the **Da** inside **Nga** as his **Mother** and the **dot** beside it as her **child sitting in her lap**. When continuous effort still fails to shape the letter properly, tears well up from his **first experience of failure**.',
    $json$[{"cue_hi":"ड = माँ और बगल का बिंदु = गोदी में बैठा बेटा","cue_en":"Da = Mother; dot = child in lap"},{"cue_hi":"अनवरत कोशिश के बावजूद पहली विफलता पर आँसू","cue_en":"Tears after earnest first failure"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"\"ड\" को माँ और बिंदु को गोदी में बैठा बेटा लिखने पर","criterion_en":"Correctly explains Da as Mother and dot as child in lap"},{"step_no":2,"marks":1,"criterion_hi":"अनवरत कोशिश के बाद पहली विफलता पर आँसू आने का कारण स्पष्ट करने पर","criterion_en":"Explains tears arising from persistent effort and first failure"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0011-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch11', 'दीर्घ उत्तरीय समीक्षा (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"मेरे बिना तुम प्रभु" कविता के आधार पर स्पष्ट कीजिए कि कवि रेनर मारिया रिल्के ने भक्त और भगवान के संबंध को किस प्रकार एक-दूसरे का पूरक सिद्ध किया है।',
    'Based on "Mere Bina Tum Prabhu", explain in detail how Rainer Maria Rilke proves that devotee and God are mutually complementary.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: (1) कविता व अनुवादक परिचय, (2) भक्त के 6 प्रतीक, (3) भक्त बिना प्रभु की दशा, (4) मानव-गरिमा का निष्कर्ष।', 'Structure in 4 steps: introduction, 6 devotee symbols, God plight without devotee, and humanist conclusion.',
    NULL, NULL,
    'जर्मन महाकवि **रेनर मारिया रिल्के** की कालजयी कविता **''मेरे बिना तुम प्रभु''** (हिंदी अनुवाद: **धर्मवीर भारती**) में भक्त और भगवान के बीच अद्वितीय पारस्परिक निर्भरता दर्शाई गई है:

1. **पारंपरिक भक्ति से नवीन दृष्टि:** सामान्यतः भक्त को ईश्वर पर आश्रित माना जाता है, पर रिल्के यह गहरा सत्य रखते हैं कि **ईश्वर की सत्ता और महिमा भी भक्त के अस्तित्व से ही सार्थक है**।
2. **भक्त के छह जीवंत रूपक:** कवि स्वयं को प्रभु का **जलपात्र**, **मदिरा**, **वेश (लबादा)**, **वृत्ति (कर्म)**, **गृह (घर)** और **पादुका** बताता है — अर्थात् भक्त ही वह माध्यम है जिसके द्वारा ईश्वर संसार में अभिव्यक्त होता है।
3. **भक्त के बिना प्रभु की विवशता:** यदि भक्त रूपी जलपात्र टूट जाए या मदिरा सूख जाए, तो प्रभु **गृहहीन और निर्वासन** में भटकेंगे; उनका **शानदार लबादा** गिर जाएगा; पादुका न होने से उनके पाँवों में **छाले पड़कर लहूलुहान** हो जाएँगे और भक्त के कपोलों पर विश्राम करने वाला उनका **दृष्टि-सुख** बुझ जाएगा।
4. **मानवतावादी निष्कर्ष:** यह कविता मनुष्य के गौरव को सर्वोच्च स्थान देती है और सिद्ध करती है कि भक्त व भगवान एक ही सिक्के के दो पूरक पहलू हैं।', 'German poet **Rainer Maria Rilke** masterpiece *Mere Bina Tum Prabhu* (Hindi translation by **Dharmavir Bharati**) unveils a profound reciprocity between humanity and the Divine:

1. **Fresh Spiritual Insight:** Going beyond one-sided dependence, Rilke argues that God glory itself needs human recognition to remain alive.
2. **Six Living Metaphors:** The devotee is God **vessel**, **wine**, **garment**, **vocation**, **home**, and **sandals**.
3. **God Plight Without the Devotee:** If the devotee vanishes, God wanders **homeless in exile**, His **grand cloak** falls away, His bare feet turn **blistered and bloodied**, and His gaze loses the comforting warmth of human cheeks.
4. **Humanist Conclusion:** The poem celebrates human dignity, proving that devotee and Lord sustain and complete each other.',
    $json$[{"cue_hi":"जर्मन कवि रिल्के + हिंदी अनुवाद धर्मवीर भारती (देशांतर)","cue_en":"Rilke + translator Dharmavir Bharati"},{"cue_hi":"6 प्रतीक: जलपात्र, मदिरा, वेश, वृत्ति, गृह, पादुका","cue_en":"6 symbols: vessel, wine, cloak, calling, home, sandals"},{"cue_hi":"भक्त बिना: गृहहीन, लबादा गिरना, लहूलुहान पाँव","cue_en":"Without devotee: exile, cloak falls, bleeding feet"},{"cue_hi":"निष्कर्ष: मानव-गरिमा व भक्त-भगवान पूरकता","cue_en":"Conclusion: human dignity & reciprocity"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि रिल्के, अनुवादक धर्मवीर भारती व केंद्रीय विचार का परिचय","criterion_en":"Introduces Rilke, Dharmavir Bharati, and core thesis"},{"step_no":2,"marks":1.5,"criterion_hi":"भक्त के प्रमुख रूपकों (जलपात्र, मदिरा, वेश, गृह, पादुका) का उल्लेख","criterion_en":"Lists key devotee metaphors accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"भक्त के अभाव में ईश्वर की विवशता (लबादा गिरना, लहूलुहान पाँव, दृष्टि-सुख) का विवरण","criterion_en":"Explains God plight without the devotee"},{"step_no":4,"marks":1,"criterion_hi":"मानवतावादी निष्कर्ष व शुद्ध साहित्यिक भाषा","criterion_en":"Concludes with clear humanist synthesis"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-MIL-HI-CH12 — Varnika Part 2 — Complete Second Textbook (All 5 Regional Masterpieces)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वर्णिका भाग-2 (पाँचों संपूर्ण कहानियाँ)",
  "title_en": "30-Second Mindmap: Varnika Part 2 (All 5 Regional Stories)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin12-root",
    "label_hi": "वर्णिका भाग-2",
    "label_en": "Varnika Part 2",
    "subtitle_hi": "5 भारतीय भाषाएँ · 5 अमर कहानियाँ · 12–15 अंक BSEB भार",
    "subtitle_en": "5 Regional Languages · 5 Stories · High BSEB Weightage"
  },
  "branches": [
    {
      "id": "hin12-b1",
      "label_hi": "1. दही वाली मंगम्मा (कन्नड़)",
      "label_en": "1. Dahi Wali Mangamma (Kannada)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin12-b1a",
          "label_hi": "लेखक: श्रीनिवास; अनुवाद: बी.आर. नारायण; पात्र: मंगम्मा, नंजम्मा (बहू), रंगप्पा (जुआरी)",
          "label_en": "Author: Srinivas; Tr.: B.R. Narayan; Mangamma, Najamma, Rangappa"
        },
        {
          "id": "hin12-b1b",
          "label_hi": "वेंकटपुर -> बेंगलुरु दही बेचना; पोते पर विवाद -> नंजम्मा की चतुराई से घर में सुलह",
          "label_en": "Sells curd in Bengaluru; quarrel over grandson resolved cleverly by Najamma"
        }
      ]
    },
    {
      "id": "hin12-b2",
      "label_hi": "2. ढहते विश्वास (ओड़िया)",
      "label_en": "2. Dhahte Vishwas (Odia)",
      "color": "#059669",
      "children": [
        {
          "id": "hin12-b2a",
          "label_hi": "लेखक: सातकोड़ी होता; अनुवाद: राजेंद्र प्रसाद मिश्र; पात्र: लक्ष्मी, लक्ष्मण (कोलकाता), अच्युत, गुणनिधि",
          "label_en": "Author: Satkodi Hota; Tr.: R.P. Mishra; Lakshmi, Lakshman, Achyut, Gunanidhi"
        },
        {
          "id": "hin12-b2b",
          "label_hi": "महानदी/हीराकुंड, दलेई बाँध व देवी नदी बाढ़; टीले का स्कूल, बरगद पेड़ व ढहता विश्वास",
          "label_en": "Mahanadi & Dalei dam flood; hilltop school, banyan tree & shattered faith"
        }
      ]
    },
    {
      "id": "hin12-b3",
      "label_hi": "3. माँ (गुजराती) व नगर (तमिल)",
      "label_en": "3. Maa (Gujarati) & Nagar (Tamil)",
      "color": "#D97706",
      "children": [
        {
          "id": "hin12-b3a",
          "label_hi": "माँ: ईश्वर पेटलीकर (गोपालदास नागर); मंगू (पागल-गूँगी), कुसुम, अगहन; अंत में माँ स्वयं पागल",
          "label_en": "Maa: Ishwar Petlikar; Mangu, Kusum, Aghan; mother loses sanity in grief"
        },
        {
          "id": "hin12-b3b",
          "label_hi": "नगर: सुजाता/एस. रंगराजन (के.ए. जमुना); वल्लि अम्माल, पाप्पाति (मेनिनजाइटिस), मदुरै अस्पताल",
          "label_en": "Nagar: Sujatha; Valli Ammal, Pappati (meningitis), Madurai hospital red tape"
        }
      ]
    },
    {
      "id": "hin12-b4",
      "label_hi": "4. धरती कब तक घूमेगी (राजस्थानी)",
      "label_en": "4. Dharti Kab Tak Ghumegi (Rajasthani)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin12-b4a",
          "label_hi": "लेखक व अनुवादक स्वयं: साँवर दइया; माँ सीता; 3 बेटे: कैलाश, नारायण, बिज्जू",
          "label_en": "Author & Tr.: Sanwar Daiya; Mother Sita; sons Kailash, Narayan, Bijju"
        },
        {
          "id": "hin12-b4b",
          "label_hi": "बारी-बारी खाना व 50-50 रुपये का निर्णय; घुटन से मुक्ति हेतु सीता का घर त्याग",
          "label_en": "Monthly rotation & Rs 50 allowance insult; Sita walks out in dignity"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin12-sec1",
    "order": 1,
    "heading_hi": "1. वर्णिका भाग-2 का संपूर्ण मास्टर नक्शा (5 भाषाएँ, 5 लेखक, 5 अनुवादक)",
    "heading_en": "1. Complete Master Map of Varnika Part-2 (5 Languages, Authors & Translators)",
    "analogy_hi": "सोचिए आप भारत-दर्शन ट्रेन से कर्नाटक, ओड़िशा, गुजरात, तमिलनाडु और राजस्थान की यात्रा कर रहे हैं — हर राज्य के एक घर में झाँकने पर आपको **माँ, बहू, बेटी और बाढ़-संघर्ष** की वही सच्ची मानवीय संवेदना दिखती है जो हमारे बिहार के गाँवों में है! यही **\"वर्णिका भाग-2\"** की आत्मा है।",
    "analogy_en": "Imagine taking a journey across Karnataka, Odisha, Gujarat, Tamil Nadu, and Rajasthan — inside each ordinary household you discover universal struggles of motherhood, family conflict, natural disaster, and bureaucratic apathy.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णिका भाग-2 — 100% गारंटीड BSEB OMR मास्टर तालिका",
      "title_en": "Varnika Part-2 — Guaranteed BSEB OMR Master Table",
      "headers_hi": [
        "कहानी",
        "लेखक एवं मूल भाषा",
        "हिंदी अनुवादक",
        "प्रमुख पात्र व केंद्र बिंदु"
      ],
      "headers_en": [
        "Story",
        "Author & Language",
        "Hindi Translator",
        "Key Characters & Theme"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. दही वाली मंगम्मा",
            "श्रीनिवास (मास्ति वेंकटेश अय्यंगार) · कन्नड़",
            "बी.आर. नारायण",
            "मंगम्मा, बहू नंजम्मा, पोता, रंगप्पा (जुआरी), माँजी — सास-बहू स्वाभिमान व समझदारी"
          ],
          "cells_en": [
            "1. Dahi Wali Mangamma",
            "Srinivas · Kannada",
            "B.R. Narayan",
            "Mangamma, Najamma, Rangappa — dignity and reconciliation"
          ]
        },
        {
          "cells_hi": [
            "2. ढहते विश्वास",
            "सातकोड़ी होता · ओड़िया",
            "राजेंद्र प्रसाद मिश्र",
            "लक्ष्मी, लक्ष्मण, अच्युत, गुणनिधि — दलेई बाँध व महानदी बाढ़ में जन-संघर्ष"
          ],
          "cells_en": [
            "2. Dhahte Vishwas",
            "Satkodi Hota · Odia",
            "Rajendra Prasad Mishra",
            "Lakshmi, Lakshman, Achyut, Gunanidhi — devastating Odisha flood"
          ]
        },
        {
          "cells_hi": [
            "3. माँ",
            "ईश्वर पेटलीकर · गुजराती",
            "गोपालदास नागर",
            "माँ, मंगू (पागल-गूँगी), कमू, कुसुम — अगाध मातृत्व व अस्पताल का दर्द"
          ],
          "cells_en": [
            "3. Maa",
            "Ishwar Petlikar · Gujarati",
            "Gopaldas Nagar",
            "Mother, Mangu, Kamu, Kusum — boundless maternal love"
          ]
        },
        {
          "cells_hi": [
            "4. नगर",
            "सुजाता (एस. रंगराजन) · तमिल",
            "के.ए. जमुना",
            "वल्लि अम्माल, पाप्पाति (मेनिनजाइटिस), बड़े डॉक्टर — मदुरै अस्पताल की लालफीताशाही"
          ],
          "cells_en": [
            "4. Nagar",
            "Sujatha (S. Rangarajan) · Tamil",
            "K.A. Jamuna",
            "Valli Ammal, Pappati (meningitis) — bureaucratic apathy in Madurai"
          ]
        },
        {
          "cells_hi": [
            "5. धरती कब तक घूमेगी",
            "साँवर दइया · राजस्थानी",
            "साँवर दइया (स्वयं)",
            "सीता, बेटे कैलाश-नारायण-बिज्जू, बहुएँ राधा-भँवरी-पुष्पा — वृद्धा की उपेक्षा व स्वाभिमान"
          ],
          "cells_en": [
            "5. Dharti Kab Tak Ghumegi",
            "Sanwar Daiya · Rajasthani",
            "Sanwar Daiya (self)",
            "Sita, 3 sons & daughters-in-law — elderly neglect and self-respect"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड OMR में 10/10 अंक दिलाने वाला अनुवादक-भाषा सूत्र\n- **कन्नड़ (दही वाली मंगम्मा):** लेखक **श्रीनिवास** -> अनुवादक **बी.आर. नारायण** (कहानी *कन्नड़ कहानियाँ* से संकलित)।\n- **ओड़िया (ढहते विश्वास):** लेखक **सातकोड़ी होता** -> अनुवादक **राजेंद्र प्रसाद मिश्र**।\n- **गुजराती (माँ):** लेखक **ईश्वर पेटलीकर** -> अनुवादक **गोपालदास नागर**।\n- **तमिल (नगर):** लेखक **सुजाता (एस. रंगराजन)** -> अनुवादक **के.ए. जमुना**।\n- **राजस्थानी (धरती कब तक घूमेगी):** लेखक व अनुवादक दोनों **साँवर दइया** (स्वयं लेखक ने हिंदी अनुवाद किया — यह OMR का अति-प्रसिद्ध सवाल है!)।",
    "concept_md_en": "### Guaranteed OMR Translator & Language Matrix\n- **Kannada:** Srinivas -> B.R. Narayan (*Dahi Wali Mangamma*).\n- **Odia:** Satkodi Hota -> Rajendra Prasad Mishra (*Dhahte Vishwas*).\n- **Gujarati:** Ishwar Petlikar -> Gopaldas Nagar (*Maa*).\n- **Tamil:** Sujatha (S. Rangarajan) -> K.A. Jamuna (*Nagar*).\n- **Rajasthani:** Sanwar Daiya -> Self-translated (*Dharti Kab Tak Ghumegi*).",
    "exam_tip_hi": "OMR ट्रिक याद रखें: वर्णिका की पाँचों कहानियों में केवल **\"धरती कब तक घूमेगी\"** के लेखक **साँवर दइया** ने स्वयं हिंदी अनुवाद किया है!",
    "exam_tip_en": "OMR shortcut: Among all five *Varnika* stories, only **Sanwar Daiya** translated his own story into Hindi.",
    "glossary_terms": [
      {
        "term_hi": "प्रादेशिक साहित्य",
        "term_en": "Regional Literature",
        "pronunciation_hi": "प्रा-दे-शिक सा-हित्-य",
        "definition_hi": "भारत के विभिन्न राज्यों की भाषाओं (कन्नड़, ओड़िया, गुजराती, तमिल, राजस्थानी) में रचित साहित्य।",
        "definition_en": "Literature written in diverse Indian regional languages showcasing cultural unity."
      },
      {
        "term_hi": "लालफीताशाही",
        "term_en": "Red-Tapism",
        "pronunciation_hi": "लाल-फी-ता-शा-ही",
        "definition_hi": "सरकारी दफ्तरों व अस्पतालों में कागज़ी प्रक्रिया के नाम पर आम जनता को परेशान करने की संवेदनहीन व्यवस्था।",
        "definition_en": "Heartless bureaucratic delay and rigid paperwork harming ordinary citizens."
      }
    ],
    "quick_check": {
      "q_hi": "तमिल कहानी \"नगर\" के लेखक सुजाता का वास्तविक नाम क्या है?",
      "q_en": "What is the real name of Tamil author Sujatha who wrote \"Nagar\"?",
      "answer_hi": "**एस. रंगराजन** (जन्म 3 मई 1935, चेन्नई; हिंदी अनुवादक: के.ए. जमुना)।",
      "answer_en": "**S. Rangarajan** (born 1935, Chennai; Hindi translator: K.A. Jamuna)."
    }
  },
  {
    "id": "hin12-sec2",
    "order": 2,
    "heading_hi": "2. \"दही वाली मंगम्मा\" और \"ढहते विश्वास\": पारिवारिक समझदारी बनाम बाढ़-त्रासदी",
    "heading_en": "2. \"Dahi Wali Mangamma\" & \"Dhahte Vishwas\": Domestic Wisdom vs Flood Tragedy",
    "analogy_hi": "बिहार के लगभग हर परिवार ने कभी न कभी दो चीज़ें देखी हैं — पहला, सास-बहू के छोटे झगड़े से घर का बँटवारा और बाहरी लालची लोगों की दखलंदाजी (**मंगम्मा**); और दूसरा, कोसी-गंडक-महानदी की विनाशकारी बाढ़ में बाँध टूटने का भयावह मंजर (**लक्ष्मी**)। इसलिए ये दोनों कहानियाँ हमें एकदम अपनी लगती हैं!",
    "analogy_en": "Students in Bihar immediately connect with both stories: household ego clashes exploited by outsiders (*Mangamma*) and the terrifying roar of breaching river embankments during monsoon floods (*Lakshmi*).",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मंगम्मा का पारिवारिक संघर्ष व नंजम्मा की सूझबूझ (कहानी 1)",
      "title_en": "Plot Flow of \"Dahi Wali Mangamma\" (Story 1)",
      "direction": "LR",
      "steps": [
        {
          "id": "mg1",
          "label_hi": "पोते की पिटाई पर विवाद",
          "label_en": "Quarrel Over Grandson",
          "detail_hi": "बहू नंजम्मा ने बेटे को पीटा; मंगम्मा ने टोका -> सास-बहू अलग हुईं",
          "detail_en": "Najamma scolded son; Mangamma intervened -> household split",
          "accent": "amber"
        },
        {
          "id": "mg2",
          "label_hi": "रंगप्पा की कुदृष्टि",
          "label_en": "Rangappa Greed",
          "detail_hi": "गाँव का जुआरी रंगप्पा अमराई कुएँ पर कर्ज व पैसे हड़पने को घेरता है",
          "detail_en": "Gambler Rangappa tries to exploit lone Mangamma savings",
          "accent": "indigo"
        },
        {
          "id": "mg3",
          "label_hi": "नंजम्मा की चतुराई",
          "label_en": "Najamma Clever Plan",
          "detail_hi": "बहू ने पोते को दादी के पास भेजा; दही बेचने का भार स्वयं लिया",
          "detail_en": "Daughter-in-law sends grandson to grandma to melt her anger",
          "accent": "emerald"
        },
        {
          "id": "mg4",
          "label_hi": "परिवार की एकता",
          "label_en": "Family Reunited",
          "detail_hi": "मंगम्मा के पैसे बचे; परिवार फिर एक होकर प्रेम से रहने लगा",
          "detail_en": "Savings protected; family reunites harmoniously",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "mg1",
          "to": "mg2",
          "label_hi": "अलगाव का खतरा",
          "label_en": "Vulnerability"
        },
        {
          "from": "mg2",
          "to": "mg3",
          "label_hi": "माँजी की सीख",
          "label_en": "Wise Turn"
        },
        {
          "from": "mg3",
          "to": "mg4",
          "label_hi": "सुखद अंत",
          "label_en": "Reunion"
        }
      ]
    },
    "concept_md_hi": "### कहानी 1: दही वाली मंगम्मा (श्रीनिवास — कन्नड़)\n- **कथासार:** **वेंकटपुर** (अवलूर के पास) की मंगम्मा वर्षों से **बेंगलुरु** में दही बेचकर परिवार चलाती थी। वह लेखक की पत्नी (**माँजी**) से अपने सुख-दुख बाँटती थी। एक दिन बहू **नंजम्मा** द्वारा पोते को पीटने पर सास-बहू में अधिकार को लेकर झगड़ा हुआ और मंगम्मा अलग हो गई। गाँव का जुआरी **रंगप्पा** मंगम्मा की जमा-पूँजी हड़पने के लिए **अमराई के कुएँ** के पास उसका पीछा करने लगा। यह जानकर नंजम्मा ने समझदारी से काम लिया — उसने पोते को दादी के पास भेज दिया और क्षमा माँगकर सास को पुनः घर में सम्मानपूर्वक मिला लिया। *\"बेटे पर अधिकार की लड़ाई\"* समझदारी से सुलझ गई।\n\n### कहानी 2: ढहते विश्वास (सातकोड़ी होता — ओड़िया)\n- **कथासार:** ओड़िशा के जनजीवन की मार्मिक कथा की नायिका **लक्ष्मी** है, जिसका पति **लक्ष्मण** कोलकाता में नौकरी करता है। पूर्वजों की मात्र एक बीघा खेत और तहसीलदार साहब के घर काम करके लक्ष्मी किसी तरह चार बच्चों (बड़ा बेटा **अच्युत**, दो बेटियाँ, एक गोद का शिशु) को पालती है। पहले तूफान और सूखे से घर टूट चुका था। इस बार मूसलाधार बारिश से **हीराकुंड बाँध** के पानी का दबाव बढ़ा और **दलेई बाँध** टूटने की नौबत आ गई। गाँव का पढ़ा-लिखा युवक **गुणनिधि** **स्वेच्छा सेवक दल** बनाकर अच्युत के साथ बाँध बचाने में जुट गया। अचानक **देवी नदी** का बाँध टूट गया! लोग **टीले पर बने स्कूल** की ओर भागे। स्कूल भर जाने पर लक्ष्मी अपने बच्चों के साथ **बरगद के पेड़** पर चढ़ी, पर गोद का छोटा शिशु बाढ़ में बह गया। मुंडेश्वरी/चंडेश्वरी देवी से रक्षा की प्रार्थना विफल हो गई — यही **ढहते विश्वास** का दर्दनाक अर्थ है।",
    "concept_md_en": "### Stories 1 & 2 Detailed Summary\n- **Dahi Wali Mangamma:** Mangamma of Venkatpur sells curd in Bengaluru. After splitting from daughter-in-law Najamma over disciplining the grandson, she is targeted by village gambler Rangappa near the mango-grove well. Najamma shrewdly sends the grandson to grandma, reconciling the family and safeguarding Mangamma savings.\n- **Dhahte Vishwas:** Lakshmi struggles to raise her children in Odisha while husband Lakshman works in Kolkata. Educated youth Gunanidhi and her son Achyut lead volunteers to reinforce the Dalei embankment, yet the river breaches. Fleeing to a hilltop school and then climbing a banyan tree, Lakshmi loses her infant to the flood — shattering blind faith in divine rescue.",
    "exam_tip_hi": "OMR पक्के तथ्य: मंगम्मा का गाँव **वेंकटपुर**, शहर **बेंगलुरु**, जुआरी **रंगप्पा**; लक्ष्मी के पति **लक्ष्मण (कोलकाता)**, बड़ा बेटा **अच्युत**, सेवक दल नेता **गुणनिधि**, बाँध **दलेई बाँध**!",
    "exam_tip_en": "Key OMR anchors: Mangamma -> Bengaluru/Rangappa; Lakshmi -> Lakshman (Kolkata), Achyut, Gunanidhi, Dalei dam.",
    "glossary_terms": [
      {
        "term_hi": "स्वेच्छा सेवक दल",
        "term_en": "Volunteer Corps",
        "pronunciation_hi": "स्वे-च्छा से-वक दल",
        "definition_hi": "गुणनिधि द्वारा बाढ़ व बाँध की सुरक्षा हेतु गठित ग्रामीण युवाओं का संगठन।",
        "definition_en": "Village youth volunteer brigade formed by Gunanidhi to guard the dam."
      },
      {
        "term_hi": "अमराई का कुआँ",
        "term_en": "Mango-Grove Well",
        "pronunciation_hi": "अम-रा-ई का कु-आँ",
        "definition_hi": "वेंकटपुर के रास्ते का वह स्थान जहाँ जुआरी रंगप्पा ने मंगम्मा से कर्ज माँगा व हाथ पकड़ा था।",
        "definition_en": "The wayside well where gambler Rangappa accosted Mangamma."
      }
    ],
    "quick_check": {
      "q_hi": "\"ढहते विश्वास\" कहानी में बाढ़ से गाँव को बचाने के लिए स्वेच्छा सेवक दल किसने बनाया था?",
      "q_en": "Who formed the Volunteer Corps in \"Dhahte Vishwas\" to save the village from flood?",
      "answer_hi": "गाँव के पढ़े-लिखे युवक **गुणनिधि** ने (जिसमें लक्ष्मी का बड़ा बेटा **अच्युत** भी शामिल था)।",
      "answer_en": "Educated village youth **Gunanidhi** (joined by Lakshmi elder son **Achyut**)."
    }
  },
  {
    "id": "hin12-sec3",
    "order": 3,
    "heading_hi": "3. \"माँ\" (गुजराती) और \"नगर\" (तमिल): असीम मातृत्व बनाम शहरी संवेदनहीनता",
    "heading_en": "3. \"Maa\" (Gujarati) & \"Nagar\" (Tamil): Limitless Motherhood vs Urban Indifference",
    "analogy_hi": "एक तरफ गुजरात के गाँव की वह **माँ** है जो अपनी जन्मजात पागल बेटी **मंगू** के बिछड़ते ही स्वयं उसकी दुनिया में खो जाती है; दूसरी तरफ तमिलनाडु के गाँव की अशिक्षित माँ **वल्लि अम्माल** है जो अपनी तेज़ बुखार से तपती बेटी **पाप्पाति** को लेकर बड़े शहर **मदुरै** के अस्पताल के कमरों में भटकती रह जाती है!",
    "analogy_en": "Both stories spotlight a mother fierce love: in Gujarat, a mother loses her own sanity after admitting her mentally ill daughter Mangu to a hospital; in Tamil Nadu, illiterate Valli Ammal wanders helplessly through Madurai hospital corridors while her daughter Pappati burns with meningitis.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "\"माँ\" और \"नगर\" — कथा-तुलना एवं बोर्ड परीक्षा बिंदु",
      "title_en": "\"Maa\" vs \"Nagar\" — Story Comparison & Board Points",
      "headers_hi": [
        "तुलना का आधार",
        "कहानी 3: माँ (ईश्वर पेटलीकर)",
        "कहानी 4: नगर (सुजाता)"
      ],
      "headers_en": [
        "Aspect",
        "Story 3: Maa (Petlikar)",
        "Story 4: Nagar (Sujatha)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख्य माँ व बेटी",
            "माँ और 12 वर्षीय बेटी मंगू (जन्मजात पागल व गूँगी)",
            "वल्लि अम्माल और 12 वर्षीय बेटी पाप्पाति (मेनिनजाइटिस)"
          ],
          "cells_en": [
            "Mother & Daughter",
            "Mother & 12-yr Mangu (mentally ill & mute)",
            "Valli Ammal & 12-yr Pappati (meningitis)"
          ]
        },
        {
          "cells_hi": [
            "प्रेरक घटना / कारण",
            "गाँव की कुसुम अस्पताल में ठीक होकर लौटी; ज्योतिषी ने अगहन बताया",
            "गाँव के डॉक्टर ने तुरंत मदुरै के बड़े अस्पताल ले जाने को कहा"
          ],
          "cells_en": [
            "Turning Point",
            "Village girl Kusum recovered at hospital; Aghan prophecy",
            "Village doctor referred Pappati urgently to Madurai hospital"
          ]
        },
        {
          "cells_hi": [
            "अस्पताल का अनुभव",
            "डॉक्टर व मेट्रन संवेदनशील थे; माँ ने मंगू को भर्ती कराया",
            "बड़े डॉक्टर के आदेश के बावजूद लालफीताशाही व कमरा नं. 48 के चक्कर में भर्ती न हुई"
          ],
          "cells_en": [
            "Hospital Experience",
            "Kind doctor & matron admitted Mangu smoothly",
            "Despite chief doctor order, clerks & red tape blocked admission"
          ]
        },
        {
          "cells_hi": [
            "मार्मिक निष्कर्ष",
            "मंगू के वियोग में माँ स्वयं मंगू की श्रेणी (पागलपन) में मिल गईं",
            "थककर वल्लि अम्माल बेटी को गाँव वापस ले आई और मन्नत मानने लगी"
          ],
          "cells_en": [
            "Poignant Ending",
            "Overwhelmed by separation, the mother herself lost sanity",
            "Exhausted, Valli Ammal took Pappati back home to village healers"
          ]
        }
      ]
    },
    "concept_md_hi": "### कहानी 3: माँ (ईश्वर पेटलीकर — गुजराती)\n- **मंगू के प्रति वात्सल्य:** माँ की चार संतानों (दो बेटे, बड़ी बेटी कमू और सबसे छोटी **मंगू**) में मंगू जन्म से पागल और गूँगी है। माँ अस्पताल को **गौशाला** समझकर मंगू को वहाँ भेजने से डरती थीं। ज्योतिषी ने बताया था कि **अगहन** महीने में मंगू ठीक हो जाएगी, इसलिए माँ के लिए अगहन **आराध्य देव** बन गया।\n- **कुसुम का उदाहरण व करुण अंत:** जब गाँव की लड़की **कुसुम** अस्पताल में इलाज से ठीक होकर लौटी, तब बेटे के समझाने पर माँ भारी मन से मंगू को अस्पताल ले गईं। अस्पताल की परिचारिकाओं की सेवा देखकर उन्हें संतोष तो हुआ, पर घर लौटते समय मंगू के कमरे में बंद होने की कल्पना से माँ का हृदय टूट गया और वे स्वयं **मंगू की श्रेणी में** (मानसिक संतुलन खोकर) शामिल हो गईं!\n\n### कहानी 4: नगर (सुजाता — तमिल)\n- **मदुरै अस्पताल की त्रासदी:** गाँव की विधवा व अशिक्षित माँ **वल्लि अम्माल** अपनी 12 वर्षीया बेटी **पाप्पाति** को **मेनिनजाइटिस (मस्तिष्क ज्वर)** के इलाज के लिए **मदुरै** के बड़े सरकारी अस्पताल लाती है। विदेश से पढ़कर लौटे बड़े डॉक्टर ने बीमारी पहचानकर पाप्पाति को तुरंत भर्ती करने का निर्देश दिया।\n- **शहरी व्यवस्था पर व्यंग्य:** परंतु नीचे के संवेदनहीन कर्मचारियों, अंग्रेजी पर्चियों, **कमरा नं. 48** के चक्कर और धक्का-मुक्की के कारण अनपढ़ वल्लि अम्माल पाप्पाति को भर्ती नहीं करा सकी। हारकर वह बेटी को वापस गाँव ले गई और भगवान **वैदीश्वरन** से मन्नत माँगने लगी। यह कहानी शहरी आधुनिक चिकित्सा व्यवस्था की **संवेदनहीनता और अशिक्षा के अभिशाप** को बेनकाब करती है।",
    "concept_md_en": "### Deep Notes on \"Maa\" & \"Nagar\"\n- **Maa:** Fearing the hospital was like an uncaring *gaushala*, Mangu mother refused to part with her until village girl Kusum returned cured. Though touched by the matron kindness, grief over leaving Mangu behind drove the mother herself into Mangu mental world.\n- **Nagar:** In historic **Madurai** (called *Medora* by Greeks and *Madura* by the British), illiterate Valli Ammal fails to get her meningitis-stricken daughter Pappati admitted despite the chief doctor urgent orders because clerks toss her across counters and Room 48 without empathy.",
    "exam_tip_hi": "OMR का गारंटीड प्रश्न: **पाप्पाति को कौन-सा रोग था?** उत्तर — **मेनिनजाइटिस**; और **मंगू किस महीने ठीक होने की भविष्यवाणी थी?** उत्तर — **अगहन**!",
    "exam_tip_en": "Guaranteed OMR pair: Pappati suffered from **Meningitis**; Mangu astrologer predicted recovery in **Aghan**.",
    "glossary_terms": [
      {
        "term_hi": "मेनिनजाइटिस",
        "term_en": "Meningitis",
        "pronunciation_hi": "मे-निन-जा-इ-टिस",
        "definition_hi": "मस्तिष्क ज्वर (दिमागी बुखार) — वह गंभीर रोग जिससे पाप्पाति पीड़ित थी।",
        "definition_en": "Inflammation of brain membranes — the serious illness afflicting Pappati."
      },
      {
        "term_hi": "अगहन",
        "term_en": "Aghan (Margashirsha)",
        "pronunciation_hi": "अग-हन",
        "definition_hi": "हिंदी पंचांग का नौवाँ महीना, जिसे ज्योतिषी की भविष्यवाणी के कारण माँ अपना आराध्य देव मानने लगी थी।",
        "definition_en": "Ninth lunar month revered by Mangu mother after an astrologer forecast."
      }
    ],
    "quick_check": {
      "q_hi": "माँ कहानी में अस्पताल को माँ किसकी उपमा देती थीं और किस लड़की के ठीक होने पर उनका विचार बदला?",
      "q_en": "To what did the mother compare the hospital in \"Maa\", and whose recovery changed her mind?",
      "answer_hi": "माँ अस्पताल को **गौशाला** की उपमा देती थीं; गाँव की **कुसुम** के ठीक होकर लौटने पर उनका विचार बदला।",
      "answer_en": "She compared it to a **gaushala**; village girl **Kusum** recovery persuaded her."
    }
  },
  {
    "id": "hin12-sec4",
    "order": 4,
    "heading_hi": "4. \"धरती कब तक घूमेगी\" (साँवर दइया): वृद्धावस्था की पीड़ा और स्वाभिमान का विद्रोह",
    "heading_en": "4. \"Dharti Kab Tak Ghumegi\" (Sanwar Daiya): Elderly Neglect & Rebellion of Dignity",
    "analogy_hi": "सोचिए जिस माँ ने तीन बेटों को पाल-पोसकर बड़ा किया, वही तीनों बेटे जब माँ को एक महीने की \"बारी\" और **50-50 रुपये** की भीख में बाँट दें, तो उस माँ के आत्मसम्मान पर क्या बीतेगी? **साँवर दइया** की राजस्थानी कहानी **\"धरती कब तक घूमेगी\"** आज के समाज को झकझोर देने वाला आईना है।",
    "analogy_en": "When three grown sons reduce their widowed mother to a monthly meal rotation and a humiliating fifty-rupee stipend, her home turns into a suffocating cage — Sanwar Daiya exposes this painful modern crisis.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सीता का पारिवारिक व मानसिक द्वंद्व (\"धरती कब तक घूमेगी\")",
      "title_en": "Sita Emotional Journey in \"Dharti Kab Tak Ghumegi\"",
      "caption_hi": "पचास-पचास रुपये के अपमान ने सीता की घुटन तोड़ी और वह स्वाभिमान से अपना जीवन जीने निकल पड़ी।",
      "caption_en": "The fifty-rupee insult broke Sita silence, prompting her dignified exit into open air.",
      "viewBox": "0 0 640 220",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 25,
          "width": 175,
          "height": 170,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 105,
          "y": 55,
          "text_hi": "सीता के तीनों बेटे",
          "text_en": "Sita Three Sons",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 105,
          "y": 88,
          "text_hi": "1. कैलाश (पत्नी राधा)",
          "text_en": "1. Kailash (Radha)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 120,
          "text_hi": "2. नारायण (पत्नी भँवरी)",
          "text_en": "2. Narayan (Bhanwari)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 105,
          "y": 152,
          "text_hi": "3. बिज्जू (पत्नी पुष्पा)",
          "text_en": "3. Bijju (Pushpa)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 198,
          "y1": 110,
          "x2": 242,
          "y2": 110,
          "stroke": "#D97706",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 248,
          "y": 35,
          "width": 175,
          "height": 150,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 335,
          "y": 66,
          "text_hi": "अपमान के दो चरण",
          "text_en": "Two Humiliations",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 335,
          "y": 98,
          "text_hi": "1. एक-एक माह की बारी",
          "text_en": "1. Monthly Meal Turns",
          "fill": "#78350F",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 335,
          "y": 128,
          "text_hi": "2. 50-50 रुपये महीना",
          "text_en": "2. Rs 50 Monthly Dole",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 335,
          "y": 158,
          "text_hi": "सीता को रुआँसा व घुटन",
          "text_en": "Suffocation at Home",
          "fill": "#78350F",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 428,
          "y1": 110,
          "x2": 472,
          "y2": 110,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 478,
          "y": 35,
          "width": 145,
          "height": 150,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2.2
        },
        {
          "kind": "label",
          "x": 550,
          "y": 72,
          "text_hi": "स्वाभिमानी निर्णय",
          "text_en": "Dignified Exit",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 550,
          "y": 106,
          "text_hi": "घर का त्याग",
          "text_en": "Leaves the House",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 550,
          "y": 136,
          "text_hi": "घुटन से मुक्ति व",
          "text_en": "Freedom & Open",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 550,
          "y": 154,
          "text_hi": "खुला आकाश",
          "text_en": "Dignified Sky",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### \"धरती कब तक घूमेगी\" का मर्मस्पर्शी विश्लेषण\n- **तीन बेटे और बारी की व्यवस्था:** विधवा **सीता** के तीन बेटे हैं — **कैलाश** (पत्नी **राधा**), **नारायण** (पत्नी **भँवरी**) और **बिज्जू** (पत्नी **पुष्पा**)। बहुओं के रोज़-रोज़ के तानों और कलह से तंग आकर बेटों ने माँ के लिए **एक-एक महीने की पारी (बारी)** बाँध दी। जैसे ही महीना पूरा होता, सीता को अगले बेटे के घर जाना पड़ता — मानो वह माँ नहीं, कोई बोझ हो!\n- **50-50 रुपये का अपमानजनक निर्णय:** एक दिन कैलाश ने बैठक बुलाकर तय किया कि माँ अपना खाना खुद बनाएँ और तीनों बेटे मिलकर हर महीने **50-50 रुपये** दे देंगे। इस फैसले से सीता का हृदय छलनी हो गया — *\"क्या मैं मात्र दो रोटी के लिए भीख की मोहताज हूँ?\"* वह सोचती कि **माई जी रोटी दे** वाला बचपन का खेल आज उसकी अपनी ज़िंदगी बन गया है।\n- **सीता का स्वाभिमान:** उसे अपने ही घर में **घुटन** महसूस होने लगी। उसे काला ओढ़ना ओढ़कर घर के बाहर निकलते ही लगा कि आकाश और धरती पहले जैसे विशाल हैं और अब कोई घुटन नहीं — वह मजदूरी करके भी **आत्मसम्मान** से जी लेगी।",
    "concept_md_en": "### Deep Analysis of \"Dharti Kab Tak Ghumegi\"\n- **Household Alienation:** Widowed **Sita** is shuffled every month among her three sons — **Kailash (Radha)**, **Narayan (Bhanwari)**, and **Bijju (Pushpa)** — amidst constant complaints.\n- **The Rs 50 Humiliation:** When Kailash proposes paying Sita **50 rupees each per month** so she cooks separately, Sita feels reduced to a beggar in her own home.\n- **Reclaiming Dignity:** Rejecting suffocation and pity, Sita walks out into the open night sky, determined to earn her bread with self-respect.",
    "exam_tip_hi": "OMR पक्के तथ्य: सीता के तीन बेटे = **कैलाश, नारायण, बिज्जू**; बहुएँ = **राधा, भँवरी, पुष्पा**; मासिक राशि = **50-50 रुपये**; राधा ने सीता को **दाल का हलवा** भेजा था!",
    "exam_tip_en": "Exact OMR details: 3 sons = **Kailash, Narayan, Bijju**; monthly offer = **Rs 50 each**; Radha sent Sita **dal ka halwa**.",
    "glossary_terms": [
      {
        "term_hi": "पारी (बारी)",
        "term_en": "Monthly Rotation",
        "pronunciation_hi": "पा-री",
        "definition_hi": "तीनों बेटों द्वारा माँ सीता को एक-एक महीने बारी-बारी भोजन कराने की संवेदनहीन व्यवस्था।",
        "definition_en": "The humiliating monthly rotation system imposed on Sita by her sons."
      },
      {
        "term_hi": "काला ओढ़ना",
        "term_en": "Black Shawl",
        "pronunciation_hi": "का-ला ओढ़-ना",
        "definition_hi": "सीता के अपने ही घर में मानसिक घुटन व पीड़ा का प्रतीक बिंब।",
        "definition_en": "Symbol of suffocation felt by Sita inside her own home."
      }
    ],
    "quick_check": {
      "q_hi": "सीता के बेटों ने माँ के खर्चे के लिए कितने-कितने रुपये महीने देने का निर्णय लिया था?",
      "q_en": "How much monthly allowance did each of Sita sons decide to pay her?",
      "answer_hi": "प्रत्येक बेटे द्वारा **50-50 रुपये (पचास रुपये)** प्रतिमाह।",
      "answer_en": "**50 rupees each** per month."
    }
  },
  {
    "id": "hin12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. वर्णिका भाग-2: पाँचों पाठों के संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Varnika Part-2: Complete Textbook Back-Exercise Solutions",
    "analogy_hi": "बिहार बोर्ड के 2-अंकीय और 5-अंकीय प्रश्नों में से हर साल कम से कम 2–3 प्रश्न सीधे **वर्णिका भाग-2** के पाठ्यांत अभ्यास से पूछे जाते हैं। नीचे पाँचों कहानियों के सभी अभ्यास प्रश्नों के सटीक उत्तर संकलित हैं।",
    "analogy_en": "Every BSEB annual exam draws 2–3 subjective questions straight from *Varnika Part-2* back exercises. Master all five chapters official solutions below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णिका भाग-2 के पाँचों पाठों के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Complete Back-Exercise Solutions for All 5 Varnika Stories",
      "headers_hi": [
        "पाठ का नाम",
        "प्रमुख पाठ्यपुस्तक अभ्यास प्रश्न",
        "सटीक बोर्ड-मानक उत्तर"
      ],
      "headers_en": [
        "Story",
        "Textbook Exercise Question",
        "Board-Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. दही वाली मंगम्मा",
            "बहू ने सास को मनाने के लिए कौन-सा तरीका अपनाया?",
            "नंजम्मा ने समझदारी से अपने छोटे बेटे (पोते) को दादी मंगम्मा के पास भेज दिया और स्वयं माफी माँगकर घर की एकता लौटाई।"
          ],
          "cells_en": [
            "1. Dahi Wali Mangamma",
            "How did the daughter-in-law win back Mangamma?",
            "Najamma wisely sent her young son to grandma and apologized humbly to reunite the family."
          ]
        },
        {
          "cells_hi": [
            "1. दही वाली मंगम्मा",
            "रंगप्पा कौन था और वह मंगम्मा से क्या चाहता था?",
            "रंगप्पा गाँव का जुआरी व लंपट व्यक्ति था; वह मंगम्मा से कर्ज के बहाने उसकी जमा पूँजी हड़पना चाहता था।"
          ],
          "cells_en": [
            "1. Dahi Wali Mangamma",
            "Who was Rangappa and what did he want?",
            "A village gambler seeking to grab Mangamma savings under the pretext of a loan."
          ]
        },
        {
          "cells_hi": [
            "2. ढहते विश्वास",
            "बाढ़ की सुरक्षा के लिए गाँव के युवकों ने क्या किया?",
            "गुणनिधि के नेतृत्व में स्वेच्छा सेवक दल बनाकर अच्युत आदि युवकों ने रेत की बोरियों से दलेई बाँध की रक्षा करने का प्रयास किया।"
          ],
          "cells_en": [
            "2. Dhahte Vishwas",
            "What did village youths do for flood safety?",
            "Led by Gunanidhi, volunteers including Achyut reinforced the Dalei dam with sandbags."
          ]
        },
        {
          "cells_hi": [
            "3. माँ",
            "माँ मंगू को अस्पताल में क्यों नहीं भर्ती कराना चाहती थी?",
            "माँ अस्पताल को गौशाला मानती थीं और सोचती थीं कि उनके बिना पागल-गूँगी मंगू की देखभाल व सेवा कोई नहीं कर पाएगा।"
          ],
          "cells_en": [
            "3. Maa",
            "Why did Mother resist admitting Mangu to hospital?",
            "She feared the hospital was like an uncaring shelter where nobody could tend Mangu like a mother."
          ]
        },
        {
          "cells_hi": [
            "4. नगर",
            "बड़े डॉक्टर ने अपने अधीनस्थ डॉक्टरों से पाप्पाति को भर्ती करने क्यों कहा?",
            "क्योंकि विदेश में पढ़े बड़े डॉक्टर ने तुरंत पहचान लिया कि पाप्पाति को जानलेवा मेनिनजाइटिस (दिमागी बुखार) है।"
          ],
          "cells_en": [
            "4. Nagar",
            "Why did the chief doctor order Pappati immediate admission?",
            "He accurately diagnosed acute meningitis requiring urgent hospitalized care."
          ]
        },
        {
          "cells_hi": [
            "5. धरती कब तक घूमेगी",
            "सीता अपने ही घर में घुटन क्यों महसूस करती है?",
            "तीनों बेटों द्वारा बारी-बारी भोजन व 50-50 रुपये देने के अपमानजनक व्यवहार तथा बहुओं के तानों से सीता को घुटन होने लगी।"
          ],
          "cells_en": [
            "5. Dharti Kab Tak Ghumegi",
            "Why did Sita feel suffocated in her own home?",
            "Due to monthly meal rotations, taunts, and the humiliating Rs 50 monthly allowance proposal."
          ]
        }
      ]
    },
    "concept_md_hi": "### अतिरिक्त महत्वपूर्ण पाठ्यपुस्तक प्रश्नोत्तर\n1. **मंगम्मा का चरित्र-चित्रण:** स्वाभिमानी, परिश्रमी, वात्सल्यमयी और व्यावहारिक नारी — जो आत्मसम्मान पर चोट लगने पर अलग होती है, पर पोते के प्रेम और परिवार के हित में फिर एक हो जाती है।\n2. **लक्ष्मी का चरित्र-चित्रण (ढहते विश्वास):** साहसी, संघर्षशील और धैर्यवान ग्रामीण स्त्री — जो पति की अनुपस्थिति में भी विपत्तियों और बाढ़ से जूझती है।\n3. **कुसुम के पागलपन में सुधार देख मंगू के प्रति माँ, परिवार और समाज की प्रतिक्रिया:** कुसुम के ठीक होने से गाँव वालों ने माँ को अस्पताल भेजने की सलाह दी, बेटे ने भी प्रयास किया और अंततः माँ भारी मन से सहमत हुईं।\n4. **वल्लि अम्माल का चरित्र-चित्रण (नगर):** ममतामयी किंतु अशिक्षा और गरीबी से विवश ग्रामीण माँ, जो शहरी अस्पताल की संवेदनहीनता से हारकर गाँव लौट जाती है।\n5. **शीर्षक \"धरती कब तक घूमेगी\" की सार्थकता:** जैसे धरती अपनी धुरी पर लगातार घूमती रहती है, वैसे ही सीता को भी बेटों के घरों के बीच लगातार घूमना पड़ता है — अंत में घर छोड़कर वह इस अपमानजनक चक्र को तोड़ देती है।",
    "concept_md_en": "### Additional Textbook Solutions\n1. **Mangamma Character:** Self-respecting, industrious, affectionate grandmother who values dignity yet reconciles for family unity.\n2. **Lakshmi Character:** Courageous, resilient rural woman confronting repeated natural disasters single-handedly.\n3. **Impact of Kusum Recovery:** Persuaded villagers and Mangu mother to trust hospital treatment.\n4. **Valli Ammal:** Devoted yet helpless illiterate mother defeated by urban hospital red tape.\n5. **Title Significance (\"Dharti Kab Tak Ghumegi\"):** Mirrors Sita endless humiliating rotation between her three sons until she breaks the cycle.",
    "exam_tip_hi": "5-अंकीय दीर्घ प्रश्न में अक्सर **मंगम्मा, लक्ष्मी या सीता का चरित्र-चित्रण** पूछा जाता है — सदैव 4 उपशीर्षक (जैसे स्वाभिमानी, परिश्रमी, ममतामयी, विवेकशील) बनाकर लिखें!",
    "exam_tip_en": "For 5-mark character sketches (Mangamma, Lakshmi, or Sita), organize your answer into 4 clear sub-headings.",
    "glossary_terms": [
      {
        "term_hi": "चरित्र-चित्रण",
        "term_en": "Character Sketch",
        "pronunciation_hi": "च-रि-त्र चि-त्र-ण",
        "definition_hi": "कहानी के किसी प्रमुख पात्र के गुणों, व्यवहार और संघर्ष का बिंदुओं में विश्लेषण।",
        "definition_en": "Structured analysis of a protagonist traits, actions, and values."
      },
      {
        "term_hi": "दलेई बाँध",
        "term_en": "Dalei Embankment",
        "pronunciation_hi": "द-ले-ई बाँध",
        "definition_hi": "ओड़िशा में लक्ष्मी के घर के पास स्थित बाँध, जिसकी रक्षा हेतु गुणनिधि व अच्युत ने संघर्ष किया।",
        "definition_en": "The flood embankment near Lakshmi home in Odisha."
      }
    ],
    "quick_check": {
      "q_hi": "अंग्रेज और यूनानी लोग तमिलनाडु के \"मदुरै\" नगर को किस नाम से पुकारते थे?",
      "q_en": "By what names did the Greeks and British refer to Madurai in \"Nagar\"?",
      "answer_hi": "यूनानी लोग **मेदोरा** और अंग्रेज **मदुरा** कहते थे।",
      "answer_en": "Greeks called it **Medora** and the British called it **Madura**."
    }
  },
  {
    "id": "hin12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. BSEB PYQ 2018–2025 मास्टर बैंक (वर्णिका भाग-2)",
    "heading_en": "6. BSEB PYQ 2018–2025 Master Bank (Varnika Part-2)",
    "analogy_hi": "वर्णिका भाग-2 से हर वर्ष 10 से 14 ऑब्जेक्टिव प्रश्न और 2 से 3 सब्जेक्टिव प्रश्न सीधे दोहराए जाते हैं। नीचे 2018 से 2025 के सबसे अधिक बार आए बोर्ड प्रश्नों का प्रामाणिक संग्रह दिया गया है।",
    "analogy_en": "Varnika Part-2 yields 10–14 OMR questions and 2–3 subjective questions every year. Master the highest-frequency 2018–2025 BSEB PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णिका भाग-2 — BSEB PYQ (2018–2025) सुपरहिट प्रश्न बैंक",
      "title_en": "Varnika Part-2 — High-Frequency BSEB PYQ Bank (2018–2025)",
      "headers_hi": [
        "वर्ष व अंक",
        "बार-बार पूछा गया बोर्ड प्रश्न",
        "अचूक उत्तर"
      ],
      "headers_en": [
        "Year & Marks",
        "Repeated Board Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024 (1M)",
            "दही वाली मंगम्मा किस भाषा से अनूदित कहानी है?",
            "कन्नड़ भाषा से (लेखक: श्रीनिवास, अनुवादक: बी.आर. नारायण)।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (1M)",
            "From which language is Dahi Wali Mangamma translated?",
            "Kannada (Author: Srinivas; Tr.: B.R. Narayan)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (1M)",
            "पाप्पाति किस रोग से पीड़ित थी और उसकी उम्र क्या थी?",
            "मेनिनजाइटिस (मस्तिष्क ज्वर) से; उसकी उम्र 12 वर्ष थी।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (1M)",
            "What illness did Pappati have and how old was she?",
            "Meningitis; she was 12 years old."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024 (1M)",
            "माँ के लिए कौन-सा महीना आराध्य देव बन गया था?",
            "अगहन का महीना (ज्योतिषी की भविष्यवाणी के कारण)।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (1M)",
            "Which month became like a deity for Mangu mother?",
            "Aghan (due to the astrologer prediction)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (1M)",
            "लक्ष्मी का पति लक्ष्मण कहाँ नौकरी करता था?",
            "कोलकाता (कलकत्ता) में।"
          ],
          "cells_en": [
            "2020, 2022, 2025 (1M)",
            "Where did Lakshmi husband Lakshman work?",
            "In Kolkata (Calcutta)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2024 (2M)",
            "मंगम्मा का अपनी बहू के साथ किस बात को लेकर विवाद था?",
            "पोते की पिटाई से शुरू हुआ विवाद वास्तव में बेटे और घर पर अधिकार को लेकर था।"
          ],
          "cells_en": [
            "2019, 2023, 2024 (2M)",
            "What caused the dispute between Mangamma and her daughter-in-law?",
            "Triggered by beating the grandson, it was fundamentally about authority over the son and home."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (2M)",
            "सीता ने किस कारण अपना घर छोड़ दिया?",
            "बेटों द्वारा बारी-बारी भोजन व 50-50 रुपये महीने देने के अपमानजनक निर्णय से आहत होकर स्वाभिमान हेतु।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (2M)",
            "Why did Sita leave her own home?",
            "Hurt by the insulting Rs 50 allowance and meal turns, she left to preserve her self-respect."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2018–2025 त्वरित वन-लाइनर PYQ बूस्टर\n- **मंगम्मा किस रंग का ब्लाउज़ पहनती थी?** — मखमल का ब्लाउज़ (7–8 रुपये का)।\n- **लक्ष्मी के पास पूर्वजों की कितनी ज़मीन थी?** — एक बीघा।\n- **ढहते विश्वास में किस नदी के बाँध के नीचे लक्ष्मी का घर था?** — देवी नदी (तथा समीप दलेई बाँध)।\n- **ईश्वर पेटलीकर का प्रसिद्ध उपन्यास कौन-सा है?** — *खून की सगाई* और *काला पानी*।\n- **वल्लि अम्माल को अस्पताल के किस कमरा नंबर में जाने को कहा गया था?** — कमरा नंबर **48**।\n- **धरती कब तक घूमेगी में सीता को दाल का हलवा किस बहू ने भेजा था?** — बड़ी बहू **राधा** (कैलाश की पत्नी) ने।",
    "concept_md_en": "### 2018–2025 Rapid One-Liner PYQ Booster\n- **Mangamma velvet blouse:** Cost 7–8 rupees.\n- **Lakshmi ancestral land:** One bigha.\n- **Ishwar Petlikar famous novel:** *Khoon Ki Sagai*.\n- **Madurai hospital room number:** Room **48**.\n- **Who sent dal ka halwa to Sita:** Eldest daughter-in-law **Radha**.",
    "exam_tip_hi": "वर्णिका के सभी 5 कहानियों के **मूल भाषा + लेखक + अनुवादक + मुख्य पात्र** एक पेज पर लिखकर परीक्षा सुबह 2 मिनट दोहराएँ — 12+ अंक सीधे पक्के!",
    "exam_tip_en": "A 2-minute exam-morning review of the 5-story table (language + author + translator + characters) locks in 12+ marks instantly.",
    "glossary_terms": [
      {
        "term_hi": "खून की सगाई",
        "term_en": "Khoon Ki Sagai",
        "pronunciation_hi": "खून की स-गा-ई",
        "definition_hi": "गुजराती साहित्यकार ईश्वर पेटलीकर की बहुचर्चित और लोकप्रिय कृति।",
        "definition_en": "Celebrated literary work by Gujarati writer Ishwar Petlikar."
      },
      {
        "term_hi": "मदुरै",
        "term_en": "Madurai",
        "pronunciation_hi": "म-दु-रै",
        "definition_hi": "तमिलनाडु का ऐतिहासिक नगर जहाँ वल्लि अम्माल पाप्पाति के इलाज हेतु आई थी।",
        "definition_en": "Historic city in Tamil Nadu where Valli Ammal brought Pappati for treatment."
      }
    ],
    "quick_check": {
      "q_hi": "वल्लि अम्माल को मदुरै के बड़े अस्पताल में किस कमरा नंबर में जाने के लिए कहा गया था?",
      "q_en": "Which room number was Valli Ammal told to visit at the Madurai hospital?",
      "answer_hi": "कमरा नंबर **48** (अशिक्षित होने के कारण वह कमरा ढूँढ़ने में भटकती रह गई)।",
      "answer_en": "Room number **48**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "दही वाली मंगम्मा",
      "fact_hi": "कन्नड़ · श्रीनिवास · अनुवाद: बी.आर. नारायण · पात्र: मंगम्मा, नंजम्मा, रंगप्पा, माँजी · शहर: बेंगलुरु।",
      "fact_en": "Kannada · Srinivas · Tr: B.R. Narayan · Mangamma, Najamma, Rangappa."
    },
    {
      "tag": "ढहते विश्वास",
      "fact_hi": "ओड़िया · सातकोड़ी होता · अनुवाद: राजेंद्र प्रसाद मिश्र · लक्ष्मी, लक्ष्मण (कोलकाता), अच्युत, गुणनिधि, दलेई बाँध।",
      "fact_en": "Odia · Satkodi Hota · Tr: R.P. Mishra · Lakshmi, Lakshman, Achyut, Gunanidhi."
    },
    {
      "tag": "माँ व नगर",
      "fact_hi": "माँ (गुजराती, ईश्वर पेटलीकर, गोपालदास नागर): मंगू, कुसुम, अगहन | नगर (तमिल, सुजाता, के.ए. जमुना): पाप्पाति, मेनिनजाइटिस, कमरा 48।",
      "fact_en": "Maa (Gujarati, Petlikar): Mangu, Kusum, Aghan | Nagar (Tamil, Sujatha): Pappati, Meningitis, Room 48."
    },
    {
      "tag": "धरती कब तक घूमेगी",
      "fact_hi": "राजस्थानी · साँवर दइया (स्वयं अनुवादक) · सीता · बेटे: कैलाश (राधा), नारायण (भँवरी), बिज्जू (पुष्पा) · 50-50 रुपये।",
      "fact_en": "Rajasthani · Sanwar Daiya (self-tr.) · Sita · 3 sons · Rs 50 monthly allowance."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "पाँचों कहानियों की मूल भाषाएँ (कन्नड़, ओड़िया, गुजराती, तमिल, राजस्थानी) आपस में उलट-पुलट कर देना।",
      "mistake_en": "Mixing up the 5 original regional languages of Varnika Part-2.",
      "fix_hi": "क्रम-सूत्र याद करें: **क-ओ-गु-त-रा** (कन्नड़, ओड़िया, गुजराती, तमिल, राजस्थानी)!",
      "fix_en": "Use the order mnemonic: **Ka-O-Gu-Ta-Ra** (Kannada, Odia, Gujarati, Tamil, Rajasthani)."
    },
    {
      "mistake_hi": "\"नगर\" की लेखिका \"सुजाता\" को स्त्री लेखक समझकर \"उन्होंने लिखी\" में त्रुटि या वास्तविक नाम भूल जाना।",
      "mistake_en": "Forgetting that pen-name Sujatha belongs to male Tamil writer S. Rangarajan.",
      "fix_hi": "याद रखें: सुजाता का वास्तविक नाम **एस. रंगराजन** (तमिल के प्रसिद्ध साहित्यकार) है।",
      "fix_en": "Remember: Sujatha is the pen name of renowned Tamil writer **S. Rangarajan**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पाँचों कहानियों के लेखक, भाषा, अनुवादक व मुख्य पात्र",
      "topic_en": "Authors, languages, translators & protagonists of all 5 stories",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 6
    },
    {
      "topic_hi": "मंगम्मा का बहू से विवाद व नंजम्मा की चतुराई (2M/5M)",
      "topic_en": "Mangamma dispute & Najamma clever reconciliation",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "सीता की घुटन, 50-50 रुपये का निर्णय व चरित्र-चित्रण (5M)",
      "topic_en": "Sita suffocation, Rs 50 decision & character sketch",
      "years": [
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
  'bseb-10-mil-hi-ch12',
  3,
  'छात्र वर्णिका भाग-2 की पाँचों प्रादेशिक कहानियों के लेखक-भाषा-अनुवादक, कथावस्तु, प्रमुख पात्रों के चरित्र-चित्रण और सामाजिक संदेश को स्पष्ट कर सकेंगे।',
  'Students will master all 5 regional stories of Varnika Part-2 including metadata, plots, character sketches, and social themes.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्णिका मानचित्र (क-ओ-गु-त-रा) + दही वाली मंगम्मा व ढहते विश्वास",
    "phase_en": "Varnika Language Map + Stories 1 & 2",
    "teacher_action_hi": "ब्लैकबोर्ड पर भारत का संक्षिप्त क्षेत्रीय चार्ट बनाकर पाँचों भाषाएँ व अनुवादक लिखें। फिर मंगम्मा के पारिवारिक विवाद व लक्ष्मी के दलेई बाँध बाढ़-संघर्ष को रोचक कथा-शैली में सुनाएँ।",
    "teacher_action_en": "Map the 5 states/languages on the board, then narrate Mangamma family conflict and Lakshmi flood ordeal vividly.",
    "student_check_hi": "कमज़ोर छात्रों से रंगप्पा, नंजम्मा, गुणनिधि और अच्युत की भूमिका एक-एक वाक्य में पूछें।",
    "student_check_en": "Check 1-sentence recall of Rangappa, Najamma, Gunanidhi, and Achyut."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "\"माँ\" (मंगू का वात्सल्य) एवं \"नगर\" (पाप्पाति व मदुरै अस्पताल)",
    "phase_en": "Stories 3 & 4: \"Maa\" & \"Nagar\"",
    "teacher_action_hi": "दोनों कहानियों की माताओं (मंगू की माँ और वल्लि अम्माल) की तुलना तालिका बनाएँ; अगहन, कुसुम, मेनिनजाइटिस और कमरा नं. 48 के बोर्ड तथ्य रेखांकित करें।",
    "teacher_action_en": "Compare the two mothers side by side; highlight Aghan, Kusum, meningitis, and Room 48.",
    "student_check_hi": "छात्रों से पूछें: \"पाप्पाति को कौन-सा रोग था और वह भर्ती क्यों नहीं हो सकी?\"",
    "student_check_en": "Ask what disease Pappati had and why she could not get admitted."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "\"धरती कब तक घूमेगी\" (सीता का स्वाभिमान) व 5-अंकीय चरित्र-चित्रण अभ्यास",
    "phase_en": "Story 5: \"Dharti Kab Tak Ghumegi\" & 5M Character Sketch Drill",
    "teacher_action_hi": "सीता के तीनों बेटों-बहुओं व 50-50 रुपये वाले प्रसंग को समझाकर वृद्ध-सम्मान पर संवाद कराएँ। 4 उपशीर्षकों में चरित्र-चित्रण लिखने की विधि ब्लैकबोर्ड पर अभ्यास कराएँ।",
    "teacher_action_en": "Discuss Sita three sons and the Rs 50 episode; coach 4-heading 5M character sketches.",
    "student_check_hi": "पाँचों कहानियों की भाषा और अनुवादकों का 2-मिनट रैपिड-फायर मौखिक टेस्ट लें।",
    "student_check_en": "Run a 2-minute rapid-fire oral drill on all 5 languages and translators."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड वर्णिका भाग-2 महासूत्र (क-ओ-गु-त-रा)",
    "heading_en": "Blackboard Varnika Master Grid",
    "points_hi": [
      "1. कन्नड़: दही वाली मंगम्मा -> श्रीनिवास -> बी.आर. नारायण (नंजम्मा, रंगप्पा)",
      "2. ओड़िया: ढहते विश्वास -> सातकोड़ी होता -> राजेंद्र प्रसाद मिश्र (लक्ष्मी, गुणनिधि, दलेई बाँध)",
      "3. गुजराती: माँ -> ईश्वर पेटलीकर -> गोपालदास नागर (मंगू, कुसुम, अगहन)",
      "4. तमिल: नगर -> सुजाता (एस. रंगराजन) -> के.ए. जमुना (पाप्पाति, मेनिनजाइटिस, कमरा 48)",
      "5. राजस्थानी: धरती कब तक घूमेगी -> साँवर दइया (स्वयं अनुवादक) (सीता, 50 रुपये)"
    ],
    "points_en": [
      "1. Kannada: Mangamma -> Srinivas -> B.R. Narayan",
      "2. Odia: Dhahte Vishwas -> Satkodi Hota -> R.P. Mishra",
      "3. Gujarati: Maa -> Ishwar Petlikar -> Gopaldas Nagar",
      "4. Tamil: Nagar -> Sujatha (S. Rangarajan) -> K.A. Jamuna",
      "5. Rajasthani: Dharti Kab Tak Ghumegi -> Sanwar Daiya (self)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "पात्र बोलो — कहानी व भाषा बताओ (5-मिनट वर्ग खेल)",
    "title_en": "Name the Character, Spot the Story & Language (5-Min Game)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalk and chalkboard only",
    "steps_hi": "शिक्षक पात्र का नाम बोलें (रंगप्पा, अच्युत, कुसुम, पाप्पाति, बिज्जू, भँवरी) और छात्र पंक्तिवार कहानी का नाम, भाषा व पात्र की भूमिका बताएँ।",
    "steps_en": "Teacher calls a character name; student rows identify the story, regional language, and role."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "वर्णिका की पाँचों कहानियों की 4-स्तंभ सारणी (कहानी, लेखक, भाषा, अनुवादक व प्रमुख पात्र) 2 बार लिखकर याद करें।",
    "task_en": "Copy and memorize the 5-story metadata and character table twice."
  },
  {
    "level": "BOARD",
    "task_hi": "पाँचों कहानियों से 1-1 लघु उत्तरीय (2 अंक) प्रश्न 40–50 शब्दों में हल करें।",
    "task_en": "Solve one 2-mark question from each of the 5 stories in 40–50 words."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"मंगम्मा\" अथवा \"सीता\" का 4 उपशीर्षकों में 5-अंकीय चरित्र-चित्रण लिखें।",
    "task_en": "Write a 5-mark structured character sketch of Mangamma or Sita."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मंगम्मा की बहू का नाम \"मंगम्मा\" और लक्ष्मी के बेटे का नाम \"लक्ष्मण\" लिख देते हैं।",
    "misconception_en": "Students mix up character names across Mangamma and Dhahte Vishwas.",
    "correction_hi": "स्पष्ट जोड़े रटें: मंगम्मा की बहू = **नंजम्मा**; लक्ष्मी का पति = **लक्ष्मण**, बड़ा बेटा = **अच्युत**।",
    "correction_en": "Fix exact pairs: Mangamma daughter-in-law = **Najamma**; Lakshmi husband = **Lakshman**, son = **Achyut**."
  },
  {
    "misconception_hi": "छात्र \"धरती कब तक घूमेगी\" के अनुवादक का नाम किसी दूसरे लेखक का लिख देते हैं।",
    "misconception_en": "Students look for a different translator for Dharti Kab Tak Ghumegi.",
    "correction_hi": "याद रखें: साँवर दइया ने स्वयं राजस्थानी से हिंदी में अनुवाद किया है।",
    "correction_en": "Sanwar Daiya himself translated the story from Rajasthani to Hindi."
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
    '10000017-0012-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'पाँच भाषाएँ व अनुवादक फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'वर्णिका भाग-2 की पाँचों कहानियों के लेखक, मूल भाषा और हिंदी अनुवादक कौन हैं?',
    'List the author, original language, and Hindi translator for all five stories in Varnika Part-2.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मंगम्मा · ढहते विश्वास · माँ · नगर · धरती कब तक घूमेगी — भाषा और अनुवादक बताएँ।",
  "front_en": "State the original language and translator for all five Varnika stories.",
  "back_hi": "1. मंगम्मा: कन्नड़ (बी.आर. नारायण) · 2. ढहते विश्वास: ओड़िया (राजेंद्र प्रसाद मिश्र) · 3. माँ: गुजराती (गोपालदास नागर) · 4. नगर: तमिल (के.ए. जमुना) · 5. धरती कब तक घूमेगी: राजस्थानी (स्वयं साँवर दइया)।",
  "back_en": "1. Kannada (B.R. Narayan) · 2. Odia (R.P. Mishra) · 3. Gujarati (Gopaldas Nagar) · 4. Tamil (K.A. Jamuna) · 5. Rajasthani (Sanwar Daiya himself).",
  "pronunciation_hi": "कन्नड़ · ओ-ड़ि-या · गु-ज-रा-ती · त-मिल · रा-ज-स्था-नी",
  "mnemonic_hi": "क्रम-कोड: क-ओ-गु-त-रा (कन्नड़, ओड़िया, गुजराती, तमिल, राजस्थानी)!",
  "mnemonic_en": "Sequence code: Ka-O-Gu-Ta-Ra!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'प्रमुख पात्र व स्थान फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'रंगप्पा, गुणनिधि, कुसुम, पाप्पाति और बिज्जू किस-किस कहानी के पात्र हैं?',
    'Which Varnika story does each of Rangappa, Gunanidhi, Kusum, Pappati, and Bijju belong to?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "रंगप्पा · गुणनिधि · कुसुम · पाप्पाति · बिज्जू — कहानी और भूमिका बताएँ।",
  "front_en": "Match Rangappa, Gunanidhi, Kusum, Pappati, and Bijju to their stories and roles.",
  "back_hi": "रंगप्पा = दही वाली मंगम्मा (जुआरी) · गुणनिधि = ढहते विश्वास (स्वेच्छा सेवक दल) · कुसुम = माँ (ठीक हुई लड़की) · पाप्पाति = नगर (मेनिनजाइटिस से पीड़ित 12 वर्षीय बच्ची) · बिज्जू = धरती कब तक घूमेगी (सीता का छोटा बेटा)।",
  "back_en": "Rangappa (Mangamma, gambler) · Gunanidhi (Dhahte Vishwas, volunteer) · Kusum (Maa, recovered girl) · Pappati (Nagar, sick girl) · Bijju (Dharti, youngest son).",
  "pronunciation_hi": "रं-ग-प्पा · गु-ण-नि-धि · पा-प्पा-ति · बि-ज्जू",
  "mnemonic_hi": "सीता के 3 बेटे = कै-ना-बि (कैलाश, नारायण, बिज्जू)!",
  "mnemonic_en": "Sita 3 sons = Kai-Na-Bi (Kailash, Narayan, Bijju)!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'कहानी व मुख्य तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2025',
    'स्तंभ A की कहानी को स्तंभ B के सही लेखक व मुख्य तथ्य से मिलाएँ:',
    'Match each Varnika story in Column A with its exact author and fact in Column B:',
    NULL, NULL,
    'मदुरै, दलेई बाँध, अगहन और 50 रुपये जैसे निर्णायक संकेतों से मिलाएँ।', 'Use decisive cues like Dalei dam, Aghan, Madurai, and Rs 50.',
    'ढहते विश्वास = सातकोड़ी होता/दलेई बाँध; माँ = ईश्वर पेटलीकर/अगहन; नगर = सुजाता/मदुरै; धरती = साँवर दइया/सीता।', 'All four stories pair cleanly with their authors and signature facts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "वर्णिका की कहानियों को सही लेखक व प्रसंग से मिलाएँ",
  "instruction_en": "Match each Varnika story to its author and key detail",
  "pairs": [
    {
      "id": "h12-m1",
      "left_hi": "ढहते विश्वास (ओड़िया)",
      "left_en": "Dhahte Vishwas (Odia)",
      "right_hi": "सातकोड़ी होता · दलेई बाँध व लक्ष्मी",
      "right_en": "Satkodi Hota · Dalei dam & Lakshmi"
    },
    {
      "id": "h12-m2",
      "left_hi": "माँ (गुजराती)",
      "left_en": "Maa (Gujarati)",
      "right_hi": "ईश्वर पेटलीकर · मंगू व अगहन माह",
      "right_en": "Ishwar Petlikar · Mangu & Aghan"
    },
    {
      "id": "h12-m3",
      "left_hi": "नगर (तमिल)",
      "left_en": "Nagar (Tamil)",
      "right_hi": "सुजाता · पाप्पाति व मदुरै अस्पताल",
      "right_en": "Sujatha · Pappati & Madurai hospital"
    },
    {
      "id": "h12-m4",
      "left_hi": "धरती कब तक घूमेगी (राजस्थानी)",
      "left_en": "Dharti Kab Tak Ghumegi",
      "right_hi": "साँवर दइया · सीता व 50-50 रुपये",
      "right_en": "Sanwar Daiya · Sita & Rs 50"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'तथ्य-वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"नगर" कहानी का सटीक तथ्य-वाक्य शुद्ध क्रम में सजाएँ:',
    'Arrange the accurate factual sentence about Pappati in "Nagar":',
    NULL, NULL,
    'कर्ता "पाप्पाति" से शुरू कर "मदुरै के बड़े अस्पताल में लाई गई" क्रम बनाएँ।', 'Start with "पाप्पाति", ending with "अस्पताल में लाई गई".',
    'सही वाक्य: "पाप्पाति मेनिनजाइटिस के इलाज हेतु मदुरै के अस्पताल में लाई गई"।', 'Exact sentence stating Pappati illness and Madurai hospital.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पाप्पाति को मेनिनजाइटिस के इलाज के लिए मदुरै के अस्पताल लाया गया।",
  "prompt_en": "Assemble the key factual sentence from \"Nagar\"",
  "grammar_formula": "कर्ता (पाप्पाति) + कारण (मेनिनजाइटिस के इलाज हेतु) + अधिकरण (मदुरै के अस्पताल में) + क्रिया",
  "tokens": [
    "पाप्पाति",
    "मेनिनजाइटिस",
    "के",
    "इलाज",
    "हेतु",
    "मदुरै",
    "के",
    "अस्पताल",
    "में",
    "लाई",
    "गई"
  ],
  "distractors": [
    "बेंगलुरु",
    "मलेरिया"
  ],
  "correct_sentence": "पाप्पाति मेनिनजाइटिस के इलाज हेतु मदुरै के अस्पताल में लाई गई",
  "pronunciation_hi": "पा-प्पा-ति मे-निन-जा-इ-टिस के इ-लाज हे-तु म-दु-रै के अस्-प-ताल में ला-ई ग-ई"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'तथ्य-वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    '"धरती कब तक घूमेगी" कहानी का केंद्रीय वाक्य शुद्ध क्रम में सजाएँ:',
    'Arrange the central factual sentence about Sita from "Dharti Kab Tak Ghumegi":',
    NULL, NULL,
    '"सीता ने" से शुरू कर "स्वाभिमान की रक्षा के लिए घर छोड़ दिया" सजाएँ।', 'Begin with "सीता ने", ending with "घर छोड़ दिया".',
    'सही वाक्य: "सीता ने स्वाभिमान की रक्षा के लिए घर छोड़ दिया" — कहानी का सशक्त संदेश।', 'Exact sentence capturing Sita dignified departure.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सीता ने अपने स्वाभिमान की रक्षा के लिए घर छोड़ दिया।",
  "prompt_en": "Assemble the concluding theme sentence of Sita story",
  "grammar_formula": "कर्ता (सीता ने) + उद्देश्य (स्वाभिमान की रक्षा के लिए) + कर्म-क्रिया (घर छोड़ दिया)",
  "tokens": [
    "सीता",
    "ने",
    "स्वाभिमान",
    "की",
    "रक्षा",
    "के",
    "लिए",
    "घर",
    "छोड़",
    "दिया"
  ],
  "distractors": [
    "लक्ष्मी",
    "खरीद"
  ],
  "correct_sentence": "सीता ने स्वाभिमान की रक्षा के लिए घर छोड़ दिया",
  "pronunciation_hi": "सी-ता ने स्वा-भि-मान की र-क्षा के लि-ए घर छोड़ दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार बोर्ड के 2-अंकीय प्रश्न "माँ कहानी का शीर्षक क्यों सार्थक है?" का सर्वोत्तम उत्तर चुनें:',
    'Select the best BSEB 2-mark answer to "Why is the title Maa apt?":',
    NULL, NULL,
    'मंगू के प्रति निःस्वार्थ वात्सल्य और वियोग में माँ का स्वयं मंगू की श्रेणी में मिल जाना — यही सटीक उत्तर है।', 'Choose the answer highlighting selfless maternal love for Mangu and the mother tragic breakdown.',
    'पूरी कहानी जन्म से पागल मंगू के प्रति माँ की निश्छल ममता के इर्द-गिर्द घूमती है और अंततः पुत्री-वियोग में माँ स्वयं अपना मानसिक संतुलन खो देती हैं — अतः "माँ" शीर्षक पूर्णतः सार्थक है।', 'The story revolves entirely around boundless maternal devotion to Mangu, culminating in the mother losing her sanity in separation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक मूल्यांकन: \"माँ कहानी के शीर्षक की सार्थकता\"",
  "scene_title_en": "BSEB Rubric Check: \"Appropriateness of Title Maa\"",
  "prompt_hi": "इन चार उत्तरों में से पूरे 2/2 अंक पाने योग्य सटीक उत्तर चुनें:",
  "prompt_en": "Pick the exact response deserving full 2/2 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि मंगू की माँ बेंगलुरु जाकर रोज़ दही बेचती थी और बहू से झगड़ती थी।",
      "label_en": "Because Mangu mother sold curd in Bengaluru every day."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि माँ ने अपने तीन बेटों से 50-50 रुपये महीने लेने से मना कर दिया था।",
      "label_en": "Because Mother refused 50 rupees per month from her three sons."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "यह संपूर्ण कहानी जन्म से पागल व गूँगी मंगू के प्रति माँ के निःस्वार्थ वात्सल्य पर केंद्रित है; अस्पताल में मंगू को छोड़ने की पीड़ा में अंततः माँ स्वयं मंगू की श्रेणी में मिल जाती हैं — अतः शीर्षक सर्वथा सार्थक है।",
      "label_en": "The entire tale centres on boundless maternal love for mute, mentally ill Mangu, ending with the mother herself losing sanity in grief — making the title deeply apt."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि माँ ने दलेई बाँध टूटने पर गाँव वालों के लिए स्वेच्छा सेवक दल बनाया था।",
      "label_en": "Because Mother organized a volunteer brigade at Dalei dam."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'दही वाली मंगम्मा भाषा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"दही वाली मंगम्मा" कहानी मूल रूप से किस भाषा में लिखी गई है?',
    'In which regional language was "Dahi Wali Mangamma" originally written?',
    $json$[{"key":"A","text_hi":"कन्नड़","text_en":"Kannada"},{"key":"B","text_hi":"तमिल","text_en":"Tamil"},{"key":"C","text_hi":"तेलुगु","text_en":"Telugu"},{"key":"D","text_hi":"मलयालम","text_en":"Malayalam"}]$json$::jsonb, 'A',
    'बेंगलुरु और कर्नाटक राज्य की प्रमुख भाषा।', 'Principal language of Karnataka and Bengaluru.',
    'श्रीनिवास द्वारा रचित "दही वाली मंगम्मा" कन्नड़ कहानी है जिसका हिंदी अनुवाद बी.आर. नारायण ने किया।', 'Srinivas wrote Dahi Wali Mangamma in Kannada.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'मंगम्मा बहू नाम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'मंगम्मा की बहू का नाम क्या था?',
    'What was the name of Mangamma daughter-in-law?',
    $json$[{"key":"A","text_hi":"रंगम्मा","text_en":"Rangamma"},{"key":"B","text_hi":"नंजम्मा","text_en":"Najamma"},{"key":"C","text_hi":"लक्ष्मी","text_en":"Lakshmi"},{"key":"D","text_hi":"राधा","text_en":"Radha"}]$json$::jsonb, 'B',
    'जिसने चतुराई से पोते को दादी के पास भेजकर घर में सुलह कराई।', 'She cleverly sent her son to grandma to heal the rift.',
    'मंगम्मा की बहू का नाम नंजम्मा था।', 'Mangamma daughter-in-law was named Najamma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'ढहते विश्वास पति MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"ढहते विश्वास" कहानी में लक्ष्मी का पति लक्ष्मण कहाँ नौकरी करता था?',
    'In "Dhahte Vishwas", where did Lakshmi husband Lakshman work?',
    $json$[{"key":"A","text_hi":"दिल्ली में","text_en":"Delhi"},{"key":"B","text_hi":"मुंबई में","text_en":"Mumbai"},{"key":"C","text_hi":"कोलकाता में","text_en":"Kolkata"},{"key":"D","text_hi":"पटना में","text_en":"Patna"}]$json$::jsonb, 'C',
    'ओड़िशा से सटे पश्चिम बंगाल की राजधानी।', 'Capital of neighbouring West Bengal.',
    'लक्ष्मी का पति लक्ष्मण कोलकाता में नौकरी करता था और वहाँ से थोड़े पैसे घर भेजता था।', 'Lakshman worked in Kolkata.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'ढहते विश्वास बाँध MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '"ढहते विश्वास" कहानी में किस बाँध के टूटने से बाढ़ का भयानक खतरा उत्पन्न हो गया था?',
    'Which embankment faced imminent breach in "Dhahte Vishwas"?',
    $json$[{"key":"A","text_hi":"भाखड़ा बाँध","text_en":"Bhakra dam"},{"key":"B","text_hi":"टिहरी बाँध","text_en":"Tehri dam"},{"key":"C","text_hi":"फरक्का बाँध","text_en":"Farakka dam"},{"key":"D","text_hi":"दलेई बाँध","text_en":"Dalei dam"}]$json$::jsonb, 'D',
    'जिसकी सुरक्षा के लिए गुणनिधि और अच्युत रेत की बोरियाँ लगा रहे थे।', 'Guarded tirelessly by Gunanidhi and Achyut.',
    'दलेई बाँध के टूटने की आशंका से पूरे गाँव में हाहाकार मच गया था और देवी नदी में भीषण बाढ़ आ गई।', 'The Dalei embankment breach triggered the devastating flood.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'माँ कहानी अगहन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'ईश्वर पेटलीकर की "माँ" कहानी में मंगू के ठीक होने के लिए कौन-सा महीना माँ का आराध्य देव बन गया था?',
    'In Ishwar Petlikar "Maa", which month became like a worshipped deity for Mangu mother?',
    $json$[{"key":"A","text_hi":"अगहन","text_en":"Aghan"},{"key":"B","text_hi":"सावन","text_en":"Sawan"},{"key":"C","text_hi":"फागुन","text_en":"Phagun"},{"key":"D","text_hi":"चैत","text_en":"Chaitra"}]$json$::jsonb, 'A',
    'ज्योतिषी ने इसी हिंदी महीने में मंगू के स्वस्थ होने की भविष्यवाणी की थी।', 'The lunar month forecast by the village astrologer.',
    'ज्योतिषी की भविष्यवाणी के कारण अगहन महीना माँ के लिए आराध्य देव बन गया था।', 'Aghan became an object of sacred hope for Mangu mother.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'नगर पाप्पाति रोग MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'सुजाता की तमिल कहानी "नगर" में 12 वर्षीय पाप्पाति किस गंभीर रोग से पीड़ित थी?',
    'In Sujatha "Nagar", which serious illness afflicted 12-year-old Pappati?',
    $json$[{"key":"A","text_hi":"हैजा","text_en":"Cholera"},{"key":"B","text_hi":"मेनिनजाइटिस (मस्तिष्क ज्वर)","text_en":"Meningitis"},{"key":"C","text_hi":"पीलिया","text_en":"Jaundice"},{"key":"D","text_hi":"चेचक","text_en":"Smallpox"}]$json$::jsonb, 'B',
    'विदेश से पढ़कर लौटे बड़े डॉक्टर ने इस दिमागी बुखार की तुरंत पहचान की।', 'The acute brain-fever diagnosed immediately by the chief doctor.',
    'पाप्पाति को मेनिनजाइटिस (दिमागी बुखार) था, जिसके इलाज हेतु वल्लि अम्माल उसे मदुरै अस्पताल लाई थी।', 'Pappati suffered from meningitis.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'धरती कब तक घूमेगी राशि MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"धरती कब तक घूमेगी" कहानी में सीता के बेटों ने माँ को कितने-कितने रुपये महीने देने का निर्णय लिया?',
    'How much money per month did each son decide to give Sita in "Dharti Kab Tak Ghumegi"?',
    $json$[{"key":"A","text_hi":"100-100 रुपये","text_en":"Rs 100 each"},{"key":"B","text_hi":"25-25 रुपये","text_en":"Rs 25 each"},{"key":"C","text_hi":"50-50 रुपये","text_en":"Rs 50 each"},{"key":"D","text_hi":"200-200 रुपये","text_en":"Rs 200 each"}]$json$::jsonb, 'C',
    'कैलाश ने बैठक में तीनों भाइयों द्वारा पचास-पचास रुपये देने का प्रस्ताव रखा।', 'Half of one hundred rupees each per month.',
    'कैलाश, नारायण और बिज्जू ने तय किया कि हर बेटा माँ को 50-50 रुपये महीने देगा — जिससे सीता का स्वाभिमान आहत हुआ।', 'The sons resolved to pay Sita 50 rupees each per month.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'धरती कब तक घूमेगी अनुवादक MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'राजस्थानी कहानी "धरती कब तक घूमेगी" का हिंदी अनुवाद किसने किया है?',
    'Who translated the Rajasthani story "Dharti Kab Tak Ghumegi" into Hindi?',
    $json$[{"key":"A","text_hi":"बी.आर. नारायण","text_en":"B.R. Narayan"},{"key":"B","text_hi":"गोपालदास नागर","text_en":"Gopaldas Nagar"},{"key":"C","text_hi":"के.ए. जमुना","text_en":"K.A. Jamuna"},{"key":"D","text_hi":"स्वयं लेखक साँवर दइया ने","text_en":"Author Sanwar Daiya himself"}]$json$::jsonb, 'D',
    'वर्णिका की एकमात्र कहानी जिसका हिंदी अनुवाद मूल लेखक ने ही किया।', 'The only story in Varnika self-translated by its original author.',
    'साँवर दइया ने स्वयं अपनी राजस्थानी कहानी "धरती कब तक घूमेगी" का हिंदी अनुवाद किया है।', 'Sanwar Daiya himself translated his Rajasthani story into Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'Exam Pool: सुजाता वास्तविक नाम', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"नगर" कहानी के लेखक "सुजाता" का वास्तविक नाम क्या है?',
    'What is the real name of "Nagar" author Sujatha?',
    $json$[{"key":"A","text_hi":"एस. रंगराजन","text_en":"S. Rangarajan"},{"key":"B","text_hi":"मास्ति वेंकटेश अय्यंगार","text_en":"Masti Venkatesha Iyengar"},{"key":"C","text_hi":"सातकोड़ी होता","text_en":"Satkodi Hota"},{"key":"D","text_hi":"ईश्वर पेटलीकर","text_en":"Ishwar Petlikar"}]$json$::jsonb, 'A',
    'चेन्नई में 1935 में जन्मे प्रसिद्ध तमिल साहित्यकार।', 'Renowned Tamil writer born in Chennai in 1935.',
    'सुजाता का वास्तविक नाम एस. रंगराजन है (जबकि श्रीनिवास का पूरा नाम मास्ति वेंकटेश अय्यंगार है)।', 'Sujatha real name is S. Rangarajan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'Exam Pool: माँ कुसुम प्रसंग', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    '"माँ" कहानी में गाँव की किस लड़की के अस्पताल में ठीक होकर लौटने पर माँ ने मंगू को भर्ती कराने का निश्चय किया?',
    'Whose recovery at the hospital convinced Mangu mother in "Maa"?',
    $json$[{"key":"A","text_hi":"कमू","text_en":"Kamu"},{"key":"B","text_hi":"कुसुम","text_en":"Kusum"},{"key":"C","text_hi":"पुष्पा","text_en":"Pushpa"},{"key":"D","text_hi":"भँवरी","text_en":"Bhanwari"}]$json$::jsonb, 'B',
    'वह लड़की पढ़ी-लिखी थी और पागल होने के बाद अस्पताल से पूरी तरह स्वस्थ होकर लौटी थी।', 'The village girl who returned completely cured from the hospital.',
    'गाँव की लड़की कुसुम के अस्पताल में ठीक होकर लौटने पर माँ का अस्पताल के प्रति डर कम हुआ।', 'Kusum recovery persuaded Mangu mother to try hospital care.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'Exam Pool: मंगम्मा जुआरी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"दही वाली मंगम्मा" में अमराई के कुएँ के पास मंगम्मा से कर्ज किसने माँगा था?',
    'Who accosted Mangamma near the mango-grove well asking for money?',
    $json$[{"key":"A","text_hi":"लक्ष्मण ने","text_en":"Lakshman"},{"key":"B","text_hi":"अच्युत ने","text_en":"Achyut"},{"key":"C","text_hi":"रंगप्पा ने","text_en":"Rangappa"},{"key":"D","text_hi":"कैलाश ने","text_en":"Kailash"}]$json$::jsonb, 'C',
    'गाँव का जुआरी और लंपट किस्म का व्यक्ति।', 'The notorious village gambler in Venkatpur.',
    'जुआरी रंगप्पा ने अमराई के कुएँ के पास अकेली मंगम्मा से कर्ज माँगा और उसका हाथ पकड़ने की कोशिश की।', 'Village gambler Rangappa accosted Mangamma near the mango-grove well.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'Exam Pool: सीता के बेटे व बहू', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"धरती कब तक घूमेगी" कहानी में सीता के लिए दाल का हलवा किस बहू ने भेजा था?',
    'Which daughter-in-law sent dal ka halwa to Sita in "Dharti Kab Tak Ghumegi"?',
    $json$[{"key":"A","text_hi":"भँवरी ने","text_en":"Bhanwari"},{"key":"B","text_hi":"पुष्पा ने","text_en":"Pushpa"},{"key":"C","text_hi":"नंजम्मा ने","text_en":"Najamma"},{"key":"D","text_hi":"राधा ने (बड़े बेटे कैलाश की पत्नी)","text_en":"Radha (wife of eldest son Kailash)"}]$json$::jsonb, 'D',
    'बड़े बेटे कैलाश के जन्मदिन के अवसर पर उसकी पत्नी ने थाली भेजी थी।', 'Wife of eldest son Kailash.',
    'बड़े बेटे कैलाश की पत्नी राधा ने सीता के लिए दाल का हलवा भेजा था।', 'Radha (Kailash wife) sent dal ka halwa to Sita.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"दही वाली मंगम्मा" कहानी में बहू नंजम्मा ने अपनी सास मंगम्मा को मनाने के लिए कौन-सा चतुर तरीका अपनाया?',
    'What clever method did daughter-in-law Najamma use to reconcile with Mangamma?',
    NULL, NULL,
    'रंगप्पा से खतरे की समझ, पोते को दादी के पास भेजना और माफी माँगकर परिवार जोड़ना लिखें।', 'Mention awareness of Rangappa threat, sending the grandson to grandma, and humble reconciliation.',
    NULL, NULL,
    'जब बहू **नंजम्मा** को पता चला कि गाँव का जुआरी **रंगप्पा** अकेली सास मंगम्मा की जमा-पूँजी हड़पना चाहता है, तब उसने अत्यंत सूझबूझ से काम लिया। उसने अपने छोटे बेटे (**मंगम्मा के पोते**) को दादी के पास रहने और खेलने के लिए भेज दिया तथा स्वयं विनम्रता से क्षमा माँगकर दही बेचने का भार सँभाल लिया। पोते के निश्छल प्रेम से मंगम्मा का क्रोध पिघल गया और परिवार पुनः एक हो गया।', 'Realizing that village gambler **Rangappa** was eyeing lone Mangamma savings, daughter-in-law **Najamma** acted wisely. She sent her little son (**Mangamma grandson**) to stay with his grandmother, apologized humbly, and offered to share the curd-selling work. Overwhelmed by love for her grandson, Mangamma forgave her and reunited the family.',
    $json$[{"cue_hi":"रंगप्पा से जमा-पूँजी बचाने की सूझबूझ","cue_en":"Alertness to protect savings from Rangappa"},{"cue_hi":"पोते को दादी के पास भेजकर व क्षमा माँगकर सुलह","cue_en":"Sent grandson & apologized to reunite family"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"रंगप्पा के खतरे को भाँपकर पोते को दादी के पास भेजने की युक्ति लिखने पर","criterion_en":"Mentions sensing Rangappa threat and sending the grandson"},{"step_no":2,"marks":1,"criterion_hi":"विनम्र क्षमा-याचना व परिवार के पुनः एक होने का परिणाम लिखने पर","criterion_en":"Explains humble reconciliation and family reunion"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0012-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch12', 'दीर्घ उत्तरीय / चरित्र-चित्रण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"धरती कब तक घूमेगी" कहानी के आधार पर सीता का चरित्र-चित्रण कीजिए तथा कहानी का सामाजिक संदेश स्पष्ट कीजिए।',
    'Write a detailed character sketch of Sita based on "Dharti Kab Tak Ghumegi" and explain the story social message.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: (1) परिचय, (2) सहनशील व ममतामयी माँ, (3) अपमान व घुटन की पीड़ा, (4) स्वाभिमानी निर्णय व सामाजिक संदेश।', 'Organize in 4 parts: intro, patient mother, pain of Rs 50 humiliation, dignified exit & social message.',
    NULL, NULL,
    'राजस्थानी कथाकार **साँवर दइया** की चर्चित कहानी **''धरती कब तक घूमेगी''** की केंद्रीय पात्र **सीता** भारतीय समाज की उपेक्षित किंतु स्वाभिमानी वृद्ध माँ का सजीव प्रतीक है:

1. **ममतामयी और सहनशील माँ:** पति की मृत्यु के बाद सीता ने तीनों बेटों (**कैलाश, नारायण, बिज्जू**) को पाला। बहुओं के ताने और बारी-बारी भोजन की पीड़ा भी वह बच्चों के सुख के लिए मौन रहकर सहती रही।
2. **संवेदनशील हृदय:** सीता को महसूस होता है कि बेटों के बीच बँटकर वह माँ नहीं बल्कि कोई अवांछित बोझ बन गई है। अपने ही घर में उसे दम घोंटने वाली **घुटन** महसूस होने लगती है।
3. **स्वाभिमानी और साहसी निर्णय:** जब बेटे हर महीने **50-50 रुपये** देकर उसे अलग रसोई बनाने को कहते हैं, तब सीता का आत्मसम्मान जाग उठता है। वह भीख की तरह जीने के बजाय स्वयं श्रम करके जीने हेतु **घर छोड़ देती है**।
4. **सामाजिक संदेश:** कहानी आज की युवा पीढ़ी को चेताती है कि वृद्ध माता-पिता को केवल धन या बारी की रोटी नहीं, बल्कि **सम्मान, आत्मीयता और स्नेह** चाहिए।', 'In Rajasthani author **Sanwar Daiya** acclaimed story *Dharti Kab Tak Ghumegi*, **Sita** embodies the quiet dignity of neglected elderly mothers:

1. **Loving & Patient Mother:** After widowhood, she raised her three sons (**Kailash, Narayan, Bijju**) and silently endured household friction and monthly rotations.
2. **Sensitive Soul:** Treated as a burden rather than a mother, Sita experiences crushing suffocation inside her own house.
3. **Courageous Self-Respect:** Humiliated by her sons proposal of a **Rs 50 monthly allowance**, Sita rejects pity and walks out into the open sky to live with dignity.
4. **Social Message:** The story reminds society that aging parents deserve warmth, belonging, and respect — never charity or cold calculation.',
    $json$[{"cue_hi":"सीता + तीन बेटे (कैलाश, नारायण, बिज्जू)","cue_en":"Sita & her 3 sons"},{"cue_hi":"एक-एक महीने की बारी व घुटन","cue_en":"Monthly turns & suffocation"},{"cue_hi":"50-50 रुपये का अपमान व घर का त्याग","cue_en":"Rs 50 insult & dignified exit"},{"cue_hi":"सामाजिक संदेश: वृद्ध माता-पिता का सम्मान","cue_en":"Message: honour elderly parents"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कहानी, लेखक साँवर दइया व सीता का संक्षिप्त परिचय","criterion_en":"Introduces story, Sanwar Daiya, and Sita"},{"step_no":2,"marks":1.5,"criterion_hi":"सहनशीलता, बारी की व्यवस्था और घर में घुटन का चित्रण","criterion_en":"Describes patience, monthly rotation, and suffocation"},{"step_no":3,"marks":1.5,"criterion_hi":"50-50 रुपये के निर्णय पर स्वाभिमानी विद्रोह व घर-त्याग","criterion_en":"Explains Rs 50 humiliation and courageous departure"},{"step_no":4,"marks":1,"criterion_hi":"समकालीन सामाजिक संदेश एवं शुद्ध हिंदी लेखन","criterion_en":"Articulates strong social message in clean Hindi"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-10-MIL-HI-CH13 — Complete Hindi Grammar Mastery — Varn, Sandhi, Samas, Karak, Prefixes, Tenses & Idioms
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हिन्दी व्याकरण संपूर्ण मास्टरी (50% OMR कुंजी)",
  "title_en": "30-Second Mindmap: Complete Hindi Grammar Mastery",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin13-root",
    "label_hi": "हिन्दी व्याकरण मास्टरी",
    "label_en": "Hindi Grammar Mastery",
    "subtitle_hi": "BSEB OMR में 45–55 प्रश्न सीधे व्याकरण से",
    "subtitle_en": "45–55 Direct OMR Questions in BSEB Exam"
  },
  "branches": [
    {
      "id": "hin13-b1",
      "label_hi": "1. वर्ण-विचार व उच्चारण स्थान",
      "label_en": "1. Phonetics & Articulation",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin13-b1a",
          "label_hi": "क-कंठ, च-तालु, ट-मूर्धा, त-दंत, प-ओष्ठ; व = दंतोष्ठ; ए/ऐ = कंठतालु; ओ/औ = कंठोष्ठ",
          "label_en": "Ka-throat, Cha-palate, Ta-retroflex, Ta-dental, Pa-labial; Va-labiodental"
        },
        {
          "id": "hin13-b1b",
          "label_hi": "स्वर = 11 | स्पर्श व्यंजन = 25 | अल्पप्राण (1,3,5) बनाम महाप्राण (2,4)",
          "label_en": "11 Vowels | 25 Stops | Unaspirated (1,3,5) vs Aspirated (2,4)"
        }
      ]
    },
    {
      "id": "hin13-b2",
      "label_hi": "2. संधि व समास (उच्च-अंक)",
      "label_en": "2. Sandhi & Samas (High-Yield)",
      "color": "#059669",
      "children": [
        {
          "id": "hin13-b2a",
          "label_hi": "स्वर (दीर्घ, गुण, वृद्धि, यण्, अयादि), व्यंजन (उच्चारण, सज्जन), विसर्ग (मनोरथ, निश्चल)",
          "label_en": "Vowel (5 types), Consonant & Visarga Sandhi rules"
        },
        {
          "id": "hin13-b2b",
          "label_hi": "6 समास: अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु (संख्या), द्वंद्व (और), बहुव्रीहि (तीसरा अर्थ)",
          "label_en": "6 Samas: Avyayibhava, Tatpurusha, Karmadharaya, Dvigu, Dvandva, Bahuvrihi"
        }
      ]
    },
    {
      "id": "hin13-b3",
      "label_hi": "3. कारक, उपसर्ग-प्रत्यय व पद-भेद",
      "label_en": "3. Karak, Affixes & Parts of Speech",
      "color": "#D97706",
      "children": [
        {
          "id": "hin13-b3a",
          "label_hi": "8 कारक: करण \"से\" (साधन) बनाम अपादान \"से\" (अलगाव — पेड़ से पत्ता गिरा)",
          "label_en": "8 Cases: Instrumental \"se\" (tool) vs Ablative \"se\" (separation)"
        },
        {
          "id": "hin13-b3b",
          "label_hi": "उपसर्ग आगे (प्र, अनु, अति, निस्); प्रत्यय पीछे (आई, आवट, इक, ईय)",
          "label_en": "Prefixes attach before root; suffixes attach after root"
        }
      ]
    },
    {
      "id": "hin13-b4",
      "label_hi": "4. काल, वाक्य, मुहावरे व शब्द-भंडार",
      "label_en": "4. Tense, Sentence, Idioms & Vocabulary",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin13-b4a",
          "label_hi": "वाक्य (रचना): सरल, संयुक्त (और/किंतु), मिश्र (कि/जो-सो); काल: भूत, वर्तमान, भविष्य",
          "label_en": "Sentences: Simple, Compound, Complex; 3 Tenses"
        },
        {
          "id": "hin13-b4b",
          "label_hi": "मुहावरे, लोकोक्ति, लिंग-वचन शुद्धि, विलोम, पर्यायवाची व अनेक शब्दों का एक शब्द",
          "label_en": "Idioms, Gender/Number agreement, Antonyms & Synonyms"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin13-sec1",
    "order": 1,
    "heading_hi": "1. वर्ण-विचार एवं उच्चारण स्थान (100% गारंटीड 5–6 OMR अंक)",
    "heading_en": "1. Hindi Phonetics & Articulation Places (Guaranteed 5–6 OMR Marks)",
    "analogy_hi": "हमारा मुँह एक जादुई संगीत-यंत्र है! जब आप **\"क\"** बोलते हैं तो आवाज़ गले (**कंठ**) से आती है, **\"प\"** बोलते हैं तो दोनों होंठ (**ओष्ठ**) आपस में मिलते हैं, और **\"त\"** बोलते हैं तो जीभ दाँत (**दंत**) को छूती है। परीक्षा हॉल में बस वह अक्षर धीमे से बोलकर देखिए — उच्चारण स्थान कभी गलत नहीं होगा!",
    "analogy_en": "Your mouth is a living phonetic guide! Pronounce any Hindi consonant silently in the exam hall — throat vibrates for *Ka*, tongue touches teeth for *Ta*, lips close for *Pa* — making articulation MCQs effortless.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णों के उच्चारण स्थान की अचूक तालिका (BSEB सुपरहिट)",
      "title_en": "Complete Articulation Places Table for BSEB Hindi",
      "headers_hi": [
        "उच्चारण स्थान",
        "संबंधित स्वर व व्यंजन",
        "अचूक पहचान ट्रिक"
      ],
      "headers_en": [
        "Place of Articulation",
        "Vowels & Consonants",
        "Instant Identification Trick"
      ],
      "rows": [
        {
          "cells_hi": [
            "कंठ (कंठ्य)",
            "अ, आ, क, ख, ग, घ, ङ, ह, विसर्ग (ः)",
            "क-वर्ग + अ/आ + ह (गले से सीधी ध्वनि)"
          ],
          "cells_en": [
            "Velar / Throat (Kanthya)",
            "a, aa, ka-varga, ha, visarga",
            "Ka-row + a/aa + ha"
          ]
        },
        {
          "cells_hi": [
            "तालु (तालव्य)",
            "इ, ई, च, छ, ज, झ, ञ, य, श",
            "च-वर्ग + इ/ई + य, श (जीभ का मध्य तालु से)"
          ],
          "cells_en": [
            "Palatal (Talavya)",
            "i, ee, cha-varga, ya, sha",
            "Cha-row + i/ee + ya, sha"
          ]
        },
        {
          "cells_hi": [
            "मूर्धा (मूर्धन्य)",
            "ऋ, ट, ठ, ड, ढ, ण, र, ष",
            "ट-वर्ग + ऋ + र, ष (जीभ मुड़कर ऊपर छूती है)"
          ],
          "cells_en": [
            "Retroflex (Murdhanya)",
            "ri, ta-varga (hard), ra, sha",
            "Hard Ta-row + ri + ra, sha"
          ]
        },
        {
          "cells_hi": [
            "दंत (दंत्य)",
            "त, थ, द, ध, न, ल, स",
            "त-वर्ग + ल, स (जीभ दाँतों को छूती है)"
          ],
          "cells_en": [
            "Dental (Dantya)",
            "ta-varga (soft), la, sa",
            "Soft Ta-row + la, sa"
          ]
        },
        {
          "cells_hi": [
            "ओष्ठ (ओष्ठ्य)",
            "उ, ऊ, प, फ, ब, भ, म",
            "प-वर्ग + उ/ऊ (दोनों होंठ गोल या बंद होते हैं)"
          ],
          "cells_en": [
            "Labial (Oshthya)",
            "u, oo, pa-varga",
            "Pa-row + u/oo (lips meet)"
          ]
        },
        {
          "cells_hi": [
            "संयुक्त स्थान",
            "ए/ऐ = कंठतालु | ओ/औ = कंठोष्ठ | व = दंतोष्ठ | पंचमाक्षर = नासिका",
            "व (दंत+ओष्ठ) हर दूसरे वर्ष OMR में आता है!"
          ],
          "cells_en": [
            "Combined Places",
            "e/ai = Kanthatalu | o/au = Kanthoshtha | va = Dantoshtha",
            "Va (labiodental) is a top recurring MCQ!"
          ]
        }
      ]
    },
    "concept_md_hi": "### वर्णमाला के मुख्य संख्यात्मक तथ्य (BSEB में सीधे पूछे जाते हैं)\n- **मूल स्वर:** **11** (अ, आ, इ, ई, उ, ऊ, ऋ, ए, ऐ, ओ, औ)। ह्रस्व स्वर = **4** (अ, इ, उ, ऋ); दीर्घ स्वर = **7**।\n- **स्पर्श व्यंजन:** **25** (क से म तक 5 वर्ग); **अंतःस्थ व्यंजन:** **4** (य, र, ल, व); **ऊष्म व्यंजन:** **4** (श, ष, स, ह); **संयुक्त व्यंजन:** **4** (क्ष = क्+ष, त्र = त्+र, ज्ञ = ज्+ञ, श्र = श्+र)।\n- **अल्पप्राण बनाम महाप्राण:** प्रत्येक वर्ग का **1, 3, 5** (जैसे क, ग, ङ) तथा य, र, ल, व = **अल्पप्राण**; प्रत्येक वर्ग का **2, 4** (जैसे ख, घ) तथा श, ष, स, ह = **महाप्राण**।\n- **अघोष बनाम सघोष (घोष):** प्रत्येक वर्ग का **1, 2** + श, ष, स = **अघोष**; प्रत्येक वर्ग का **3, 4, 5** + य, र, ल, व, ह + सभी स्वर = **सघोष**।",
    "concept_md_en": "### Essential Phonetic Counts & Classifications\n- **Vowels:** 11 total (4 short *Hrasva*: a, i, u, ri; 7 long *Dirgha*).\n- **Consonants:** 25 stops (*Sparsha*), 4 semivowels (*Antahstha*: ya, ra, la, va), 4 sibilants/fricative (*Ushma*: sha, sha, sa, ha), 4 conjuncts (*Ksha, Tra, Gya, Shra*).\n- **Alpaprana vs Mahaprana:** Columns 1, 3, 5 = unaspirated; columns 2, 4 = aspirated.\n- **Aghosha vs Saghosha:** Columns 1, 2 = voiceless; columns 3, 4, 5 + all vowels = voiced.",
    "exam_tip_hi": "तीन सुपरहिट OMR प्रश्न: **\"भ\" / \"म\"** का उच्चारण स्थान = **ओष्ठ**; **\"द\" / \"त\"** = **दंत**; **\"व\"** = **दंतोष्ठ**; **\"ज्ञ\"** = **ज् + ञ**!",
    "exam_tip_en": "Top 4 OMR hits: **bha/ma** -> Labial (*Oshtha*); **da/ta** -> Dental (*Danta*); **va** -> Labiodental (*Dantoshtha*); **gya** -> *j + nya*.",
    "glossary_terms": [
      {
        "term_hi": "अंतःस्थ व्यंजन",
        "term_en": "Antahstha Consonants",
        "pronunciation_hi": "अं-तः-स्थ व्यं-जन",
        "definition_hi": "स्वर और व्यंजन के मध्य स्थित चार वर्ण — य, र, ल, व।",
        "definition_en": "Four semivowel consonants positioned between vowels and stops: ya, ra, la, va."
      },
      {
        "term_hi": "महाप्राण",
        "term_en": "Mahaprana (Aspirated)",
        "pronunciation_hi": "म-हा-प्राण",
        "definition_hi": "जिन व्यंजनों के उच्चारण में मुख से अधिक वायु निकलती है (वर्ग का दूसरा व चौथा वर्ण: ख, घ, छ, झ आदि)।",
        "definition_en": "Aspirated consonants articulated with a strong breath puff (2nd & 4th letters of each row)."
      }
    ],
    "quick_check": {
      "q_hi": "संयुक्त व्यंजन \"क्ष\" और \"ज्ञ\" किन वर्णों के मेल से बनते हैं?",
      "q_en": "Which letters combine to form the conjunct consonants Ksha and Gya?",
      "answer_hi": "**क्ष = क् + ष** और **ज्ञ = ज् + ञ**।",
      "answer_en": "**Ksha = k + sha** and **Gya = j + nya**."
    }
  },
  {
    "id": "hin13-sec2",
    "order": 2,
    "heading_hi": "2. संधि और समास के 100% अचूक बोर्ड सूत्र (12–15 OMR अंक)",
    "heading_en": "2. Foolproof Board Rules for Sandhi & Samas (12–15 OMR Marks)",
    "analogy_hi": "संधि और समास में अंतर एक सेकंड में समझिए — **संधि** में दो **वर्ण (अक्षर)** जुड़ते हैं (जैसे *विद्या + आलय = विद्यालय*), जबकि **समास** में दो या अधिक **शब्द (पद)** बीच की विभक्ति छोड़कर छोटे बन जाते हैं (जैसे *राजा का पुत्र = राजपुत्र*)!",
    "analogy_en": "Distinguish Sandhi vs Samas in one second: **Sandhi** fuses two adjacent **sounds/letters** (*Vidya + Alaya = Vidyalaya*), whereas **Samas** compacts two or more **words** by dropping case markers (*Raja ka Putra = Rajaputra*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संधि (स्वर, व्यंजन, विसर्ग) और समास (6 भेद) — त्वरित बोर्ड सूत्र",
      "title_en": "Quick Board Rules for Sandhi & All 6 Types of Samas",
      "headers_hi": [
        "व्याकरण भेद",
        "अचूक पहचान सूत्र",
        "BSEB सर्वाधिक पूछे गए उदाहरण"
      ],
      "headers_en": [
        "Grammar Category",
        "Instant Recognition Rule",
        "Top BSEB Exam Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "दीर्घ व गुण स्वर संधि",
            "दीर्घ: आ/ई/ऊ | गुण: ए/ओ/अर् (अ+इ=ए, अ+उ=ओ)",
            "हिमालय (हिम+आलय), महेश (महा+ईश), सूर्योदय (सूर्य+उदय), देवर्षि"
          ],
          "cells_en": [
            "Dirgha & Guna Sandhi",
            "Dirgha: aa/ee/oo | Guna: e/o/ar",
            "Himalaya, Mahesh, Suryodaya, Devarshi"
          ]
        },
        {
          "cells_hi": [
            "वृद्धि, यण् व अयादि",
            "वृद्धि: ऐ/औ | यण्: य/व से पहले आधा वर्ण | अयादि: अय/अव",
            "सदैव (सदा+एव), इत्यादि (इति+आदि), स्वागत (सु+आगत), नयन (ने+अन), पवन (पो+अन)"
          ],
          "cells_en": [
            "Vriddhi, Yan & Ayadi",
            "Vriddhi: ai/au | Yan: half-letter before y/v | Ayadi: ay/av",
            "Sadaiv, Ityadi, Swagat, Nayan, Pavan"
          ]
        },
        {
          "cells_hi": [
            "व्यंजन व विसर्ग संधि",
            "व्यंजन: हलन्त (त्/क्/म्) | विसर्ग: (ः) -> ओ/र्/श्/स्",
            "उच्चारण (उत्+चारण), सज्जन (सत्+जन), वागीश (वाक्+ईश), मनोरथ (मनः+रथ), निश्चल (निः+चल)"
          ],
          "cells_en": [
            "Consonant & Visarga Sandhi",
            "Halant roots (t/k/m) | Visarga (ः) turns to o/r/sh/s",
            "Uchcharan, Sajjan, Vagish, Manorath, Nishchal"
          ]
        },
        {
          "cells_hi": [
            "अव्ययीभाव व तत्पुरुष समास",
            "अव्ययीभाव: शुरू में यथा/प्रति/आ/बे | तत्पुरुष: कारक चिह्न लोप",
            "यथाशक्ति, प्रतिदिन, आजन्म | राजपुत्र, गंगाजल, देशभक्ति, रोगमुक्त"
          ],
          "cells_en": [
            "Avyayibhava & Tatpurusha",
            "Prefix/indeclinable first | Dropped case marker",
            "Yathashakti, Pratidin | Rajaputra, Deshbhakti"
          ]
        },
        {
          "cells_hi": [
            "कर्मधारय व द्विगु समास",
            "कर्मधारय: विशेषण-विशेष्य (है जो/के समान) | द्विगु: प्रथम पद संख्या",
            "नीलकमल, चंद्रमुख, महापुरुष | चौराहा, त्रिभुज, पंचवटी, नवग्रह"
          ],
          "cells_en": [
            "Karmadharaya & Dvigu",
            "Adjective-noun comparison | First word is a number",
            "Nilkamal, Chandramukh | Chauraha, Panchvati"
          ]
        },
        {
          "cells_hi": [
            "द्वंद्व व बहुव्रीहि समास",
            "द्वंद्व: दोनों पद प्रधान (योजक -) | बहुव्रीहि: तीसरा विशेष अर्थ",
            "माता-पिता, भाई-बहन, दाल-रोटी | दशानन (रावण), लंबोदर (गणेश), वीणापाणि (सरस्वती)"
          ],
          "cells_en": [
            "Dvandva & Bahuvrihi",
            "Both equal (hyphenated) | Points to third entity",
            "Mata-Pita, Bhai-Bahan | Dashanan, Lambodar, Vinapani"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के सबसे कठिन समास व संधि फँसाने वाले प्रश्न (Topper Tricks)\n- **दशानन / चतुरानन / त्रिनेत्र — द्विगु या बहुव्रीहि?** — यद्यपि पहला पद संख्या है, फिर भी इनका रूढ़ विशेष अर्थ (**रावण / ब्रह्मा / शिव**) निकलता है, इसलिए बोर्ड में **बहुव्रीहि समास** चुनें! (यदि विकल्प में बहुव्रीहि न हो तभी द्विगु चुनें)।\n- **नञ् तत्पुरुष समास:** अज्ञान (न ज्ञान), अधर्म (न धर्म), अन्याय (न न्याय) — नकारात्मक 'अ/अन्' वाले शब्द **नञ् समास** कहलाते हैं।\n- **संधि का अचूक नियम:** **नायक = नै + अक**, **गायक = गै + अक**, **पावक = पौ + अक**, **पवन = पो + अन**, **संहार = सम् + हार**, **नीरोग = निः + रोग**!",
    "concept_md_en": "### Topper Traps in BSEB Sandhi & Samas\n- **Dashanan / Trinetra:** Prefer **Bahuvrihi** over Dvigu because they point to a specific third figure (Ravana / Shiva).\n- **Nan Tatpurusha:** Negative prefixes (*Agyan, Adharma*) belong to *Nan Samas*.\n- **High-Frequency Ayadi & Visarga Splits:** *Nayak = nai + ak*; *Pavak = pau + ak*; *Pavan = po + an*; *Nirog = nih + rog*.",
    "exam_tip_hi": "यह 4 संधि-विच्छेद रट लें — **स्वागत = सु + आगत (यण्)**, **सज्जन = सत् + जन (व्यंजन)**, **मनोरथ = मनः + रथ (विसर्ग)**, **पावक = पौ + अक (अयादि)**!",
    "exam_tip_en": "Must-know 4 splits: **Swagat = su + aagat**, **Sajjan = sat + jan**, **Manorath = manah + rath**, **Pavak = pau + ak**.",
    "glossary_terms": [
      {
        "term_hi": "बहुव्रीहि समास",
        "term_en": "Bahuvrihi Compound",
        "pronunciation_hi": "ब-हु-व्री-हि स-मास",
        "definition_hi": "वह समास जिसमें न पहला न दूसरा पद प्रधान हो, बल्कि दोनों मिलकर किसी तीसरे विशेष अर्थ की ओर संकेत करें (लंबोदर = गणेश)।",
        "definition_en": "Exocentric compound where both words jointly denote a third distinct entity."
      },
      {
        "term_hi": "यण् स्वर संधि",
        "term_en": "Yan Vowel Sandhi",
        "pronunciation_hi": "यण् स्वर सं-धि",
        "definition_hi": "इ/ई के बाद भिन्न स्वर आने पर य्, उ/ऊ का व् तथा ऋ का र् हो जाना (इति+आदि = इत्यादि; सु+आगत = स्वागत)।",
        "definition_en": "Vowel glide sandhi converting i->y, u->v, ri->r before a dissimilar vowel."
      }
    ],
    "quick_check": {
      "q_hi": "\"चौराहा\" और \"दशानन\" में क्रमशः कौन-से समास हैं?",
      "q_en": "Identify the Samas in \"Chauraha\" and \"Dashanan\" respectively.",
      "answer_hi": "चौराहा = **द्विगु समास** (चार राहों का समूह); दशानन = **बहुव्रीहि समास** (दस हैं आनन जिसके अर्थात् रावण)।",
      "answer_en": "Chauraha = **Dvigu Samas**; Dashanan = **Bahuvrihi Samas** (Ravana)."
    }
  },
  {
    "id": "hin13-sec3",
    "order": 3,
    "heading_hi": "3. कारक (8 भेद), उपसर्ग-प्रत्यय, संज्ञा, सर्वनाम एवं विशेषण",
    "heading_en": "3. All 8 Cases (Karak), Prefixes-Suffixes, Nouns, Pronouns & Adjectives",
    "analogy_hi": "बिहार बोर्ड के छात्र सबसे ज़्यादा **\"से\"** चिह्न में फँसते हैं! आसान नियम याद रखिए: अगर \"से\" किसी **औज़ार या साधन** को बताए (*राम ने कलम **से** लिखा*) तो वह **करण कारक** है; और अगर \"से\" **जुदाई (अलगाव), डर या तुलना** बताए (*पेड़ **से** पत्ता गिरा*, *सीता गीता **से** लंबी है*) तो वह **अपादान कारक** है!",
    "analogy_en": "Master the #1 BSEB Karak trap: **\"se\"** indicating a **tool/instrument** (*wrote with a pen*) is **Karana Karak**, whereas **\"se\"** indicating **separation, fear, or comparison** (*leaf fell from tree*) is **Apadana Karak**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कारक, उपसर्ग-प्रत्यय व विकारी शब्द (संज्ञा-सर्वनाम-विशेषण) निर्माण प्रवाह",
      "title_en": "Decision Flow for Karak, Affixes & Parts of Speech",
      "direction": "LR",
      "steps": [
        {
          "id": "gr1",
          "label_hi": "कारक के 8 भेद",
          "label_en": "8 Hindi Cases",
          "detail_hi": "ने, को, से(साधन), के लिए(दान), से(अलगाव), का/के/की, में/पर, हे/अरे",
          "detail_en": "Karta to Sambodhan — watch Karana vs Apadana \"se\"",
          "accent": "indigo"
        },
        {
          "id": "gr2",
          "label_hi": "उपसर्ग (पूर्व जुड़ने वाले)",
          "label_en": "Prefixes (Before Root)",
          "detail_hi": "प्रहार (प्र+हार), विज्ञान (वि+ज्ञान), अधिकार (अधि+कार), निश्छल (निस्)",
          "detail_en": "Attach before root word to transform meaning",
          "accent": "amber"
        },
        {
          "id": "gr3",
          "label_hi": "प्रत्यय (अंत जुड़ने वाले)",
          "label_en": "Suffixes (After Root)",
          "detail_hi": "कृत (क्रिया से: पढ़ाई, लिखावट) व तद्धित (संज्ञा से: बुढ़ापा, सामाजिक)",
          "detail_en": "Krit (verbal) & Taddhita (nominal) suffixes",
          "accent": "emerald"
        },
        {
          "id": "gr4",
          "label_hi": "संज्ञा(5), सर्वनाम(6), विशेषण(4)",
          "label_en": "Noun(5), Pronoun(6), Adj(4)",
          "detail_hi": "बुढ़ापा/मिठास (भाववाचक); सोना/तेल (द्रव्यवाचक); सभा/सेना (समूहवाचक)",
          "detail_en": "Key exact counts frequently asked in OMR",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "gr1",
          "to": "gr2",
          "label_hi": "शब्द रचना",
          "label_en": "Word Formation"
        },
        {
          "from": "gr2",
          "to": "gr3",
          "label_hi": "अंत प्रत्यय",
          "label_en": "Suffixes"
        },
        {
          "from": "gr3",
          "to": "gr4",
          "label_hi": "पद परिचय",
          "label_en": "Word Classes"
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड OMR के अचूक नियम\n- **संप्रदान बनाम कर्म कारक:** यदि किसी को **सदा के लिए दान** दिया जाए (*राजा ने भिखारी को कंबल दिया*, *माँ ने बच्चे को खिलौना दिया*) तो वहाँ **\"को\"** होने पर भी **संप्रदान कारक** होता है!\n- **अपादान कारक के 3 विशेष उदाहरण:** (1) *पेड़ से पत्ता गिरा* (अलगाव), (2) *गंगा हिमालय से निकलती है* (उद्गम), (3) *बच्चा साँप से डरता है* (भय)।\n- **संज्ञा के 5 भेद:** व्यक्तिवाचक (पटना, गंगा), जातिवाचक (नदी, लड़का), भाववाचक (बुढ़ापा, बचपन, मिठास), समूहवाचक (सभा, सेना, गुच्छा), द्रव्यवाचक (सोना, दूध, पानी)।\n- **सर्वनाम के 6 भेद:** पुरुषवाचक (मैं, तुम, वह), निश्चयवाचक (यह, वह), अनिश्चयवाचक (कोई, कुछ), संबंधवाचक (जो-सो), प्रश्नवाचक (कौन, क्या), निजवाचक (आप/स्वयं — *\"मैं आप चला जाऊँगा\"* में **निजवाचक सर्वनाम**)।\n- **विशेषण के 4 भेद:** गुणवाचक (सुंदर, लाल), संख्यावाचक (चार लड़के), परिमाणवाचक (दो किलो आटा, थोड़ा दूध), सार्वनामिक (यह घर मेरा है)।",
    "concept_md_en": "### High-Yield Rules for BSEB OMR\n- **Sampradana (Dative) Trap:** Permanent giving/charity (*King gave a blanket to the beggar*) takes **Sampradana Karak** even with *ko*.\n- **Apadana (Ablative) Triggers:** Separation (*leaf fell from tree*), origin (*Ganga rises from Himalayas*), and fear (*fears a snake*).\n- **Exact Counts:** Nouns = **5**, Pronouns = **6**, Adjectives = **4**, Cases = **8**.\n- **Nijvachak Pronoun:** *Aap* meaning *myself* (*Main aap chala jaunga*) is reflexive (*Nijvachak*), not second-person!",
    "exam_tip_hi": "सुपरहिट प्रत्यय ट्रिक: **\"पढ़ाई\"** में **आई**, **\"लिखावट\"** में **आवट**, **\"बुढ़ापा\"** में **आपा**, **\"लौकिक\"** में **इक**, और **\"लुटेरा\"** में **एरा** प्रत्यय है!",
    "exam_tip_en": "Top suffix keys: **Padhai** (*aai*), **Likhavat** (*aavat*), **Budhapa** (*aapa*), **Laukik** (*ik*), **Lutera** (*era*).",
    "glossary_terms": [
      {
        "term_hi": "अपादान कारक",
        "term_en": "Ablative Case (Apadana)",
        "pronunciation_hi": "अ-पा-दान का-रक",
        "definition_hi": "संज्ञा या सर्वनाम के जिस रूप से अलग होने, निकलने, डरने या तुलना करने का बोध हो (विभक्ति: से)।",
        "definition_en": "Case denoting separation, source, fear, or comparison marked by \"se\"."
      },
      {
        "term_hi": "निजवाचक सर्वनाम",
        "term_en": "Reflexive Pronoun",
        "pronunciation_hi": "निज-वा-चक सर्-व-नाम",
        "definition_hi": "वक्ता द्वारा अपने स्वयं के लिए प्रयुक्त सर्वनाम (जैसे — मैं \"आप\" ही चला जाऊँगा)।",
        "definition_en": "Pronoun referring back to the speaker own self (aap / swayam)."
      }
    ],
    "quick_check": {
      "q_hi": "\"मैं आप ही चला जाऊँगा\" वाक्य में \"आप\" कौन-सा सर्वनाम है?",
      "q_en": "In \"Main aap hi chala jaunga\", which type of pronoun is \"aap\"?",
      "answer_hi": "**निजवाचक सर्वनाम** (यहाँ \"आप\" का अर्थ \"स्वयं / अपने आप\" है)।",
      "answer_en": "**Nijvachak Sarvanam** (Reflexive pronoun meaning \"myself\")."
    }
  },
  {
    "id": "hin13-sec4",
    "order": 4,
    "heading_hi": "4. लिंग-वचन, काल, वाक्य-भेद, मुहावरे, विलोम एवं पर्यायवाची",
    "heading_en": "4. Gender-Number, Tenses, Sentence Types, Idioms, Antonyms & Synonyms",
    "analogy_hi": "बिहार में बोलचाल में अक्सर हम कह देते हैं *\"दही खट्टी है\"* या *\"मोती चमक रही है\"*, लेकिन मानक हिंदी व्याकरण में **दही, मोती, घी, पानी और हाथी** हमेशा **पुल्लिंग** होते हैं! ऐसे ही 20–25 रोज़मर्रा के शब्दों का सही लिंग और प्रसिद्ध मुहावरे जान लेने पर OMR में एक भी अंक नहीं कटता।",
    "analogy_en": "Spoken habits can mislead in exams! In standard Hindi grammar, **dahi (curd), moti (pearl), ghee, pani (water), and hathi** are strictly **masculine (Pulling)**. Mastering these traps plus idioms and sentence types protects easy OMR marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "लिंग, काल, वाक्य-भेद, मुहावरे, विलोम व पर्यायवाची — मास्टर सारणी",
      "title_en": "Master Table: Gender, Tenses, Sentences, Idioms, Antonyms & Synonyms",
      "headers_hi": [
        "व्याकरण विषय",
        "नियम / भेद",
        "BSEB सर्वाधिक पूछे गए शब्द व उदाहरण"
      ],
      "headers_en": [
        "Grammar Topic",
        "Rule / Types",
        "Top BSEB Exam Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "लिंग-निर्णय (अति महत्वपूर्ण)",
            "पुल्लिंग बनाम स्त्रीलिंग अपवाद",
            "पुल्लिंग: दही, घी, मोती, पानी, हाथी, प्राण, आँसू | स्त्रीलिंग: आत्मा, आयु, पुस्तक, भाषा, नदी, हवा, सभा, सेना"
          ],
          "cells_en": [
            "Gender Traps",
            "Masculine vs Feminine exceptions",
            "Masc: dahi, ghee, moti, pani, pran | Fem: atma, ayu, bhasha, sabha, sena"
          ]
        },
        {
          "cells_hi": [
            "वचन व काल",
            "एकवचन-बहुवचन | भूत, वर्तमान, भविष्य",
            "सदैव बहुवचन: प्राण, आँसू, दर्शन, हस्ताक्षर, लोग | काल: वह पढ़ रहा है (वर्तमान), उसने पढ़ा था (भूत), वह पढ़ेगा (भविष्य)"
          ],
          "cells_en": [
            "Number & Tense",
            "Singular-Plural | Past, Present, Future",
            "Always plural: pran, aansu, darshan, hastakshar | 3 Tenses"
          ]
        },
        {
          "cells_hi": [
            "वाक्य-भेद (रचना के आधार पर 3)",
            "सरल, संयुक्त व मिश्र वाक्य",
            "सरल: एक उद्देश्य-विधेय | संयुक्त: और, तथा, किंतु, इसलिए | मिश्र: कि, जो-सो, जब-तब, क्योंकि"
          ],
          "cells_en": [
            "Sentence Structure (3)",
            "Simple, Compound & Complex",
            "Simple (1 clause) | Compound (aur, kintu) | Complex (ki, jo-so, kyunki)"
          ]
        },
        {
          "cells_hi": [
            "प्रसिद्ध मुहावरे",
            "लाक्षणिक अर्थ (वाक्य-प्रयोग योग्य)",
            "नौ दो ग्यारह होना (भाग जाना), आग-बबूला होना (अत्यधिक क्रोधित), कमर कसना (तैयार होना), श्रीगणेश करना (आरंभ करना), ईद का चाँद (बहुत दिनों बाद दिखना)"
          ],
          "cells_en": [
            "Top Idioms",
            "Figurative meanings",
            "Nau do gyarah (flee), Aag-babula (furious), Kamar kasna (get ready), Shri Ganesh (begin)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख विलोम शब्द",
            "सटीक विपरीतार्थक जोड़े",
            "आदान-प्रदान, अनुराग-विराग, उत्कर्ष-अपकर्ष, स्थावर-जंगम, सगुण-निर्गुण, आलोक-तिमिर, कृतज्ञ-कृतघ्न, सजीव-निर्जीव"
          ],
          "cells_en": [
            "Key Antonyms",
            "Exact opposite pairs",
            "Adan-Pradan, Anurag-Virag, Utkarsh-Apkarsh, Sthavar-Jangam, Kritagya-Kritaghna"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पर्यायवाची",
            "समानार्थी शब्द समूह",
            "अग्नि: अनल, पावक, दहन | कमल: पंकज, जलज, सरोज | सूर्य: रवि, दिनकर, भानु | अमृत: सुधा, पीयूष, सोम | हवा: पवन, समीर, अनिल"
          ],
          "cells_en": [
            "Key Synonyms",
            "High-frequency synonym sets",
            "Agni (anal, pavak) | Kamal (pankaj, jalaj) | Surya (ravi, bhanu) | Amrit (sudha, piyush)"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड के 3 सबसे ज़रूरी अंतर (Zero-Confusion Rules)\n1. **अनल बनाम अनिल:** **अनल = आग (अग्नि)** और **अनिल = हवा (वायु)** — इस एक मात्रा के अंतर से हर साल OMR प्रश्न आता है!\n2. **संयुक्त बनाम मिश्र वाक्य:** *\"राम आया **और** श्याम गया\"* = **संयुक्त वाक्य** (दो स्वतंत्र उपवाक्य); *\"गांधीजी ने कहा **कि** सदा सत्य बोलो\"* = **मिश्र वाक्य** (मुख्य + आश्रित उपवाक्य)।\n3. **अनेक शब्दों के लिए एक शब्द:** जो सब कुछ जानता हो = **सर्वज्ञ**; जिसका कोई शत्रु न जन्मा हो = **अजातशत्रु**; किए गए उपकार को मानने वाला = **कृतज्ञ** (न मानने वाला = **कृतघ्न**); आँखों के सामने = **प्रत्यक्ष**।",
    "concept_md_en": "### Three Zero-Confusion Board Distinctions\n1. **Anal vs Anil:** *Anal* = Fire; *Anil* = Wind — watch the short *i* matra!\n2. **Compound vs Complex:** Independent clauses joined by *aur/kintu/isliye* = **Sanyukta**; subordinate clause joined by *ki/jo-so/kyunki* = **Mishra**.\n3. **One-Word Substitutions:** *Sarvagya* (all-knowing), *Ajatshatru* (born without enemies), *Kritagya* (grateful) vs *Kritaghna* (ungrateful).",
    "exam_tip_hi": "शुद्ध वर्तनी (Spelling) के 6 बोर्ड फेवरेट शब्द ध्यान से देखें: **कवयित्री**, **उज्ज्वल** (दो आधे ज्), **आशीर्वाद**, **शृंगार**, **कवित्री नहीं**, **अतिथि**!",
    "exam_tip_en": "Check these 5 classic Hindi spelling traps: **कवयित्री**, **उज्ज्वल** (double half-j), **आशीर्वाद**, **अतिथि**, **पूजनीय**.",
    "glossary_terms": [
      {
        "term_hi": "मिश्र वाक्य",
        "term_en": "Complex Sentence (Mishra Vakya)",
        "pronunciation_hi": "मिश्र वाक्-य",
        "definition_hi": "वह वाक्य जिसमें एक प्रधान उपवाक्य तथा एक या अधिक आश्रित उपवाक्य (कि, जो, जब, क्योंकि से जुड़े) हों।",
        "definition_en": "Sentence containing one principal clause and one or more subordinate clauses."
      },
      {
        "term_hi": "स्थावर / जंगम",
        "term_en": "Sthavar / Jangam",
        "pronunciation_hi": "स्था-वर / जं-गम",
        "definition_hi": "स्थावर = एक स्थान पर स्थिर (अचल); इसका सटीक विलोम = जंगम (चलने-फिरने वाला)।",
        "definition_en": "Immovable (Sthavar) paired with its exact antonym movable (Jangam)."
      }
    ],
    "quick_check": {
      "q_hi": "\"अनल\" और \"अनिल\" शब्दों के अर्थ में क्या अंतर है?",
      "q_en": "What is the difference in meaning between \"Anal\" and \"Anil\"?",
      "answer_hi": "**अनल = आग (अग्नि)** और **अनिल = हवा (वायु)**।",
      "answer_en": "**Anal = Fire** and **Anil = Wind/Air**."
    }
  },
  {
    "id": "hin13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. व्याकरण अभ्यास कार्यशाला: संधि, समास, कारक, उपसर्ग-प्रत्यय व वाक्य-शुद्धि",
    "heading_en": "5. Grammar Practice Workshop: Solved Drills Across All Core Topics",
    "analogy_hi": "गणित की तरह हिंदी व्याकरण भी केवल नियम पढ़ने से नहीं बल्कि **अभ्यास प्रश्न हल करने** से पक्का होता है। नीचे सभी 8 व्याकरण अध्यायों के 25+ हल किए गए परीक्षा-स्तरीय अभ्यास दिए गए हैं।",
    "analogy_en": "Like mathematics, Hindi grammar becomes automatic through solved drills. Practice these exam-grade exercises spanning all major grammar topics.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "व्याकरण संपूर्ण अभ्यास सेट (हल सहित)",
      "title_en": "Complete Solved Hindi Grammar Practice Set",
      "headers_hi": [
        "अभ्यास क्षेत्र",
        "अभ्यास प्रश्न",
        "शुद्ध व्याकरण उत्तर व कारण"
      ],
      "headers_en": [
        "Grammar Area",
        "Practice Item",
        "Verified Answer & Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "संधि-विच्छेद",
            "यशोदा, सज्जन, स्वागत, नयन, निर्धन",
            "यशः+दा (विसर्ग), सत्+जन (व्यंजन), सु+आगत (यण्), ने+अन (अयादि), निः+धन (विसर्ग)"
          ],
          "cells_en": [
            "Sandhi Split",
            "Yashoda, Sajjan, Swagat, Nayan, Nirdhan",
            "Yashah+da, Sat+jan, Su+aagat, Ne+an, Nih+dhan"
          ]
        },
        {
          "cells_hi": [
            "समास पहचान",
            "आजन्म, रोगमुक्त, पंचवटी, दाल-रोटी, पीतांबर",
            "अव्ययीभाव, अपादान तत्पुरुष, द्विगु, द्वंद्व, बहुव्रीहि (श्रीकृष्ण/विष्णु)"
          ],
          "cells_en": [
            "Samas ID",
            "Aajanma, Rogmukt, Panchvati, Dal-Roti, Pitambar",
            "Avyayibhava, Tatpurusha, Dvigu, Dvandva, Bahuvrihi"
          ]
        },
        {
          "cells_hi": [
            "कारक पहचान",
            "1. पेड़ से पत्ता गिरा | 2. चाकू से फल काटो | 3. गरीब को वस्त्र दो",
            "1. अपादान (अलगाव) | 2. करण (साधन) | 3. संप्रदान (दान)"
          ],
          "cells_en": [
            "Karak ID",
            "Leaf from tree | Cut with knife | Clothes to poor",
            "1. Apadana | 2. Karana | 3. Sampradana"
          ]
        },
        {
          "cells_hi": [
            "उपसर्ग व प्रत्यय",
            "उपसर्ग: अभिमान, प्रत्येक, दुर्बल | प्रत्यय: मिठास, भारतीय, घुमक्कड़",
            "उपसर्ग: अभि, प्रति, दुर् | प्रत्यय: आस, ईय, अक्कड़"
          ],
          "cells_en": [
            "Prefixes & Suffixes",
            "Abhiman, Pratyek, Durbal | Mithas, Bharatiya, Ghumakkad",
            "Prefixes: abhi, prati, dur | Suffixes: aas, iya, akkad"
          ]
        },
        {
          "cells_hi": [
            "वाक्य व वर्तनी शुद्धि",
            "अशुद्ध: दही खट्टी है; वह कवित्री है; मेरा प्राण छटपटा रहा है",
            "शुद्ध: दही खट्टा है; वह कवयित्री है; मेरे प्राण छटपटा रहे हैं"
          ],
          "cells_en": [
            "Error Correction",
            "Dahi khatti hai; kavitri; mera pran",
            "Dahi khatta hai; kavayitri; mere pran (plural)"
          ]
        },
        {
          "cells_hi": [
            "वाच्य व वाक्य भेद",
            "1. राम से पढ़ा नहीं जाता | 2. उसने कहा कि वह कल आएगा",
            "1. भाववाच्य | 2. मिश्र वाक्य (\"कि\" से जुड़ा आश्रित उपवाक्य)"
          ],
          "cells_en": [
            "Voice & Clause",
            "Ram se padha nahin jata | Usne kaha ki...",
            "1. Bhavavachya | 2. Mishra Vakya (Complex)"
          ]
        }
      ]
    },
    "concept_md_hi": "### वाच्य (Vachya) और पदबंध (Padbandh) — नवीनतम BSEB ट्रेंड\n- **वाच्य के 3 भेद:** (1) **कर्तृवाच्य** (*राम पुस्तक पढ़ता है* — कर्ता प्रधान), (2) **कर्मवाच्य** (*राम के द्वारा पुस्तक पढ़ी जाती है* — कर्म प्रधान), (3) **भाववाच्य** (*मुझसे चला नहीं जाता* — अकर्मक क्रिया व भाव प्रधान)।\n- **पदबंध के 5 भेद:** संज्ञा पदबंध, सर्वनाम पदबंध, विशेषण पदबंध, क्रिया पदबंध और क्रिया-विशेषण पदबंध। अंतिम मुख्य शब्द (शीर्ष पद) देखकर पदबंध तुरंत पहचानें — जैसे *\"बंगाल की खाड़ी में गिरने वाली **नदी**\"* = **संज्ञा पदबंध**।",
    "concept_md_en": "### Latest BSEB OMR Trend: Voice (Vachya) & Phrases (Padbandh)\n- **3 Voices:** *Kartrivachya* (Active), *Karmavachya* (Passive with *ke dwara*), and *Bhavavachya* (Impersonal intransitive like *mujhse chala nahin jata*).\n- **5 Phrase Types (Padbandh):** Identify by checking the final headword of the underlined phrase.",
    "exam_tip_hi": "अकर्मक क्रिया के साथ **\"से ... नहीं जाता\"** (*रोगी से उठा नहीं जाता*, *पक्षी से उड़ा नहीं जाता*) दिखे तो आँख मूँदकर **भाववाच्य** चुनें!",
    "exam_tip_en": "Intransitive negative constructions like *\"se ... nahin jata\"* always indicate **Bhavavachya**.",
    "glossary_terms": [
      {
        "term_hi": "भाववाच्य",
        "term_en": "Impersonal Voice (Bhavavachya)",
        "pronunciation_hi": "भाव-वाच्-य",
        "definition_hi": "वह वाच्य जिसमें कर्ता या कर्म नहीं बल्कि क्रिया के भाव की प्रधानता होती है (सदैव अकर्मक क्रिया)।",
        "definition_en": "Voice centred on the action/state itself, using intransitive verbs."
      },
      {
        "term_hi": "पदबंध",
        "term_en": "Phrase (Padbandh)",
        "pronunciation_hi": "पद-बंध",
        "definition_hi": "जब कई पद मिलकर एक व्याकरणिक इकाई का कार्य करें (संज्ञा, सर्वनाम, विशेषण, क्रिया, क्रिया-विशेषण पदबंध)।",
        "definition_en": "A group of words functioning as a single grammatical unit."
      }
    ],
    "quick_check": {
      "q_hi": "\"प्रत्येक\" शब्द में कौन-सा उपसर्ग और कौन-सी संधि है?",
      "q_en": "Identify the prefix and Sandhi type in \"Pratyek\".",
      "answer_hi": "उपसर्ग = **प्रति** (प्रति + एक = प्रत्येक) तथा संधि = **यण् स्वर संधि**।",
      "answer_en": "Prefix = **Prati** (*prati + ek*) and Sandhi = **Yan Svara Sandhi**."
    }
  },
  {
    "id": "hin13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. BSEB PYQ 2018–2025 व्याकरण मास्टर बैंक (अति-पुनरावृत्त OMR प्रश्न)",
    "heading_en": "6. BSEB PYQ 2018–2025 Grammar Master Bank (Most Repeated OMR Items)",
    "analogy_hi": "बिहार बोर्ड में पिछले 8 वर्षों के OMR पेपर देखने पर पता चलता है कि व्याकरण के 60% प्रश्न उन्हीं चुनिंदा पैटर्न (उच्चारण स्थान, संधि, समास, कारक, लिंग, मुहावरे) से बार-बार आते हैं। नीचे गोल्डन PYQ बैंक देखें।",
    "analogy_en": "Over 60% of BSEB Hindi grammar MCQs follow recurring high-frequency patterns from 2018–2025. Master this golden PYQ bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB हिंदी व्याकरण PYQ (2018–2025) — सुपरहिट बैंक",
      "title_en": "BSEB Hindi Grammar PYQ Bank (2018–2025)",
      "headers_hi": [
        "वर्ष",
        "बार-बार पूछा गया व्याकरण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "Repeated Grammar PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "\"व\" और \"द\" का उच्चारण स्थान क्या है?",
            "\"व\" = दंतोष्ठ (दंत + ओष्ठ); \"द\" = दंत।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "Articulation places of Va and Da?",
            "Va = Labiodental (Dantoshtha); Da = Dental (Danta)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "\"मनोरथ\" और \"उच्चारण\" का सही संधि-विच्छेद क्या है?",
            "मनोरथ = मनः + रथ (विसर्ग); उच्चारण = उत् + चारण (व्यंजन)।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "Sandhi splits of Manorath & Uchcharan?",
            "Manah + rath (Visarga); Ut + charan (Consonant)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "\"यथाशक्ति\" और \"लंबोदर\" में कौन-सा समास है?",
            "यथाशक्ति = अव्ययीभाव समास; लंबोदर = बहुव्रीहि समास।"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "Samas in Yathashakti & Lambodar?",
            "Yathashakti = Avyayibhava; Lambodar = Bahuvrihi."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "\"पेड़ से पत्ता गिरा\" और \"गंगा हिमालय से निकलती है\" — कौन-सा कारक?",
            "अपादान कारक (अलगाव और उद्गम का बोध)।"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "Case in \"Leaf fell from tree\" & \"Ganga rises from Himalayas\"?",
            "Apadana Karak (Ablative — separation/source)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2025",
            "\"दही\", \"मोती\", \"आत्मा\" और \"सभा\" के लिंग क्या हैं?",
            "दही व मोती = पुल्लिंग; आत्मा व सभा = स्त्रीलिंग।"
          ],
          "cells_en": [
            "2019, 2023, 2025",
            "Gender of Dahi, Moti, Atma & Sabha?",
            "Dahi, Moti = Masculine; Atma, Sabha = Feminine."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024, 2025",
            "\"अक्ल पर पत्थर पड़ना\" और \"नौ दो ग्यारह होना\" का अर्थ?",
            "बुद्धि भ्रष्ट होना; तथा भाग जाना।"
          ],
          "cells_en": [
            "2021, 2024, 2025",
            "Meaning of Akl par patthar padna & Nau do gyarah?",
            "To lose one sense/judgement; and to flee immediately."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2018–2025 के 10 अतिरिक्त गोल्डन व्याकरण PYQ\n1. **हिंदी में वर्णों की कुल संख्या:** 52 (मूल स्वर 11, स्पर्श व्यंजन 25)।\n2. **\"बुढ़ापा\" कौन-सी संज्ञा है?** — भाववाचक संज्ञा (*बूढ़ा + आपा*)।\n3. **\"पवन\" का संधि-विच्छेद:** पो + अन (अयादि स्वर संधि)।\n4. **\"निश्चल\" का संधि-विच्छेद:** निः + चल (विसर्ग संधि)।\n5. **\"अज्ञान / अधर्म\" कौन-सा समास है?** — नञ् (तत्पुरुष) समास।\n6. **\"अधिकार\" में उपसर्ग:** अधि; **\"पढ़ाई\" में प्रत्यय:** आई।\n7. **अर्थ की दृष्टि से वाक्य के भेद:** 8 (रचना की दृष्टि से: 3)।\n8. **\"स्थावर\" का विलोम:** जंगम; **\"उत्कर्ष\" का विलोम:** अपकर्ष।\n9. **\"अमृत\" का पर्यायवाची:** सुधा, पीयूष, अमिय, सोम।\n10. **\"जो ईश्वर में विश्वास रखता है\":** आस्तिक (न रखने वाला: नास्तिक)।",
    "concept_md_en": "### 10 Bonus Golden Grammar PYQs (2018–2025)\n1. Total standard Hindi letters = 52 (11 vowels, 25 stops).\n2. *Budhapa* = Abstract noun (*Bhavavachak*).\n3. *Pavan* = *po + an* (Ayadi Sandhi).\n4. *Nishchal* = *nih + chal* (Visarga Sandhi).\n5. *Agyan* = Nan Samas.\n6. *Adhikar* prefix = *adhi*; *Padhai* suffix = *aai*.\n7. Sentence types: 3 by structure, 8 by meaning.\n8. *Sthavar* <-> *Jangam*; *Utkarsh* <-> *Apkarsh*.\n9. *Amrit* synonyms: *Sudha, Piyush, Som*.\n10. Believer in God = *Aastik* (non-believer = *Nastik*).",
    "exam_tip_hi": "OMR में 100 में से केवल **50 सबसे पक्के प्रश्न** चुनने होते हैं — यदि आपने यह व्याकरण अध्याय पूरा साध लिया तो 35–40 OMR प्रश्न मात्र 15 मिनट में 100% सही हल कर लेंगे!",
    "exam_tip_en": "You only pick 50 out of 100 MCQs in BSEB OMR — mastering this grammar chapter locks in 35–40 effortless marks in 15 minutes!",
    "glossary_terms": [
      {
        "term_hi": "अयादि स्वर संधि",
        "term_en": "Ayadi Vowel Sandhi",
        "pronunciation_hi": "अ-या-दि स्वर सं-धि",
        "definition_hi": "ए/ऐ/ओ/औ के बाद भिन्न स्वर आने पर क्रमशः अय्/आय्/अव्/आव् हो जाना (ने+अन=नयन; पौ+अक=पावक)।",
        "definition_en": "Vowel sandhi turning e/ai/o/au into ay/aay/av/aav before a vowel."
      },
      {
        "term_hi": "कृतज्ञ / कृतघ्न",
        "term_en": "Kritagya / Kritaghna",
        "pronunciation_hi": "कृ-त-ज्ञ / कृ-तघ्न",
        "definition_hi": "कृतज्ञ = उपकार मानने वाला; कृतघ्न = किए गए उपकार को न मानने वाला (विलोम जोड़ा)।",
        "definition_en": "Grateful (Kritagya) vs Ungrateful (Kritaghna)."
      }
    ],
    "quick_check": {
      "q_hi": "रचना के आधार पर और अर्थ के आधार पर वाक्य के क्रमशः कितने भेद होते हैं?",
      "q_en": "How many types of sentences exist by structure and by meaning respectively?",
      "answer_hi": "रचना के आधार पर **3 भेद** (सरल, संयुक्त, मिश्र) और अर्थ के आधार पर **8 भेद**।",
      "answer_en": "**3 types** by structure (Simple, Compound, Complex) and **8 types** by meaning."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "संख्यात्मक सूत्र",
      "fact_hi": "स्वर=11, स्पर्श व्यंजन=25, समास=6, कारक=8, संज्ञा=5, सर्वनाम=6, विशेषण=4, रचना-वाक्य=3, अर्थ-वाक्य=8।",
      "fact_en": "Vowels=11, Stops=25, Samas=6, Karak=8, Noun=5, Pronoun=6, Adj=4, Sentences=3/8."
    },
    {
      "tag": "उच्चारण सूत्र",
      "fact_hi": "क-कंठ, च-तालु, ट-मूर्धा, त-दंत, प-ओष्ठ | व=दंतोष्ठ | ए/ऐ=कंठतालु | ओ/औ=कंठोष्ठ।",
      "fact_en": "Ka-throat, Cha-palate, Ta-retroflex, Ta-dental, Pa-labial, Va-labiodental."
    },
    {
      "tag": "करण बनाम अपादान",
      "fact_hi": "कलम से लिखना = करण (साधन) | पेड़ से पत्ता गिरना / हिमालय से गंगा निकलना = अपादान (अलगाव)।",
      "fact_en": "Tool \"se\" = Karana | Separation/source/fear \"se\" = Apadana."
    },
    {
      "tag": "सुपरहिट लिंग",
      "fact_hi": "पुल्लिंग: दही, घी, मोती, पानी, हाथी | स्त्रीलिंग: आत्मा, आयु, पुस्तक, हवा, सभा, सेना।",
      "fact_en": "Masc: dahi, ghee, moti, pani | Fem: atma, ayu, hawa, sabha, sena."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"पेड़ से पत्ता गिरा\" में \"से\" देखकर करण कारक टिक कर देना।",
      "mistake_en": "Selecting Karana Karak instead of Apadana for \"Leaf fell from tree\".",
      "fix_hi": "यहाँ पत्ता पेड़ से **अलग** हो रहा है — अलगाव में सदैव **अपादान कारक** होता है!",
      "fix_en": "Separation always takes **Apadana Karak** (Ablative)."
    },
    {
      "mistake_hi": "\"अनल\" (आग) और \"अनिल\" (हवा) तथा \"दही\" (पुल्लिंग) के लिंग में गलती करना।",
      "mistake_en": "Confusing Anal (fire) vs Anil (wind) and marking Dahi feminine.",
      "fix_hi": "याद रखें: **अनिल** में छोटी \"इ\" = हवा, **अनल** = आग; तथा **दही खट्टा है (पुल्लिंग)**।",
      "fix_en": "Anil = Wind, Anal = Fire; Dahi is strictly Masculine."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "उच्चारण स्थान, संधि-विच्छेद एवं समास के 6 भेद",
      "topic_en": "Articulation places, Sandhi splits & 6 Samas types",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 15
    },
    {
      "topic_hi": "कारक (करण बनाम अपादान), उपसर्ग-प्रत्यय व लिंग-निर्णय",
      "topic_en": "Karak, prefixes-suffixes & gender rules",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 12
    },
    {
      "topic_hi": "वाक्य-भेद, मुहावरे, विलोम एवं पर्यायवाची",
      "topic_en": "Sentence types, idioms, antonyms & synonyms",
      "years": [
        "2018",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 10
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
  'bseb-10-mil-hi-ch13',
  3,
  'छात्र वर्णों के उच्चारण स्थान, संधि-विच्छेद, समास पहचान, कारक-विभक्ति, उपसर्ग-प्रत्यय, लिंग-वचन व वाक्य-शुद्धि के सभी बोर्ड नियम व्यावहारिक अभ्यास द्वारा सीख सकेंगे।',
  'Students will master Hindi phonetics, Sandhi, Samas, Karak, affixes, gender agreement, and sentence types through hands-on classroom drills.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्ण-उच्चारण प्रत्यक्ष प्रयोग एवं संधि के 3 भेद",
    "phase_en": "Hands-on Articulation Lab & Three Sandhi Types",
    "teacher_action_hi": "छात्रों से कक्षा में स्वयं \"क, च, ट, त, प, व\" का उच्चारण कराकर कंठ से ओष्ठ तक अनुभव कराएँ। फिर ब्लैकबोर्ड पर दीर्घ, गुण, वृद्धि, यण्, अयादि व विसर्ग संधि के 10 बोर्ड उदाहरण तोड़कर सिखाएँ।",
    "teacher_action_en": "Have students pronounce Ka-Pa-Va aloud to feel articulation points, then solve 10 board Sandhi examples on the board.",
    "student_check_hi": "कमज़ोर छात्रों से \"व\" का उच्चारण स्थान और \"स्वागत\" का संधि-विच्छेद पूछें।",
    "student_check_en": "Cold-call articulation of Va and Sandhi split of Swagat."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "समास के 6 भेद, कारक (करण बनाम अपादान) व उपसर्ग-प्रत्यय",
    "phase_en": "6 Samas Types, Karak Contrasts & Prefixes-Suffixes",
    "teacher_action_hi": "ब्लैकबोर्ड पर एक ही \"से\" चिह्न के दो वाक्य लिखकर करण और अपादान का अंतर स्पष्ट करें। 6 समासों की पहचान ट्रिक (यथा/संख्या/योजक/तीसरा अर्थ) लिखवाएँ।",
    "teacher_action_en": "Contrast Karana vs Apadana using two \"se\" sentences on the board; teach the 6 Samas quick-ID chart.",
    "student_check_hi": "छात्रों से \"दशानन\", \"चौराहा\" और \"यथाशक्ति\" में समास पहचानवाएँ।",
    "student_check_en": "Have students classify Dashanan, Chauraha, and Yathashakti."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "लिंग-वचन अपवाद, वाक्य-भेद, मुहावरे व 10-मिनट OMR व्याकरण दौड़",
    "phase_en": "Gender Traps, Sentence Types, Idioms & 10-Min OMR Drill",
    "teacher_action_hi": "बिहार के सामान्य बोलचाल के अशुद्ध वाक्यों (\"दही खट्टी है\", \"कवित्री\") को शुद्ध कराएँ; सरल-संयुक्त-मिश्र वाक्य बदलवाएँ और 15 बोर्ड व्याकरण प्रश्नों का त्वरित टेस्ट लें।",
    "teacher_action_en": "Correct everyday gender/spelling errors, practice sentence transformations, and run a rapid 15-item OMR quiz.",
    "student_check_hi": "प्रत्येक छात्र से एक मुहावरे का अर्थ व शुद्ध वाक्य-प्रयोग कराएँ।",
    "student_check_en": "Have each student use one board idiom accurately in a sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड हिंदी व्याकरण महासूत्र",
    "heading_en": "Blackboard Hindi Grammar Master Formulae",
    "points_hi": [
      "उच्चारण क्रम (गले से होंठ): क-कंठ -> च-तालु -> ट-मूर्धा -> त-दंत -> प-ओष्ठ | व = दंतोष्ठ",
      "संधि: स्वागत=सु+आगत | सज्जन=सत्+जन | मनोरथ=मनः+रथ | पवन=पो+अन | पावक=पौ+अक",
      "समास 6: अव्ययीभाव (यथाशक्ति), तत्पुरुष (राजपुत्र), कर्मधारय (नीलकमल), द्विगु (चौराहा), द्वंद्व (माता-पिता), बहुव्रीहि (दशानन)",
      "अपादान कारक = अलगाव/डर/उद्गम (पेड़ से पत्ता गिरा) | दही, मोती, घी, पानी = पुल्लिंग"
    ],
    "points_en": [
      "Articulation order: Ka-throat -> Cha-palate -> Ta-retroflex -> Ta-dental -> Pa-labial; Va-labiodental",
      "Sandhi keys: Swagat, Sajjan, Manorath, Pavan, Pavak",
      "6 Samas: Avyayibhava, Tatpurusha, Karmadharaya, Dvigu, Dvandva, Bahuvrihi",
      "Apadana = separation/origin/fear | Dahi, Moti, Ghee, Pani = Masculine"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "समास-संधि त्वरित बाज़ी (5-मिनट टीम मुकाबला)",
    "title_en": "Sandhi-Samas Rapid Relay (5-Min Team Game)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड पर 2 टीमों का स्कोर चार्ट",
    "materials_en": "Chalk and 2-team scoreboard",
    "steps_hi": "कक्षा को दो दलों में बाँटें — शिक्षक एक शब्द बोलें (जैसे पंचवटी, निश्चल, बुढ़ापा, कवयित्री, अनल) और दल 5 सेकंड में उसका व्याकरण भेद या शुद्ध अर्थ बताएँ।",
    "steps_en": "Split class into 2 teams; teacher calls a word and teams answer its Samas/Sandhi/meaning within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "उच्चारण स्थान की तालिका, 8 कारक चिह्न और 6 समासों के 2-2 उदाहरण कॉपी में सुंदर अक्षरों में लिखें।",
    "task_en": "Write the articulation chart, 8 case markers, and 2 examples each of all 6 Samas."
  },
  {
    "level": "BOARD",
    "task_hi": "10 संधि-विच्छेद, 5 मुहावरों का वाक्य-प्रयोग और 10 विलोम-पर्यायवाची जोड़े हल करें।",
    "task_en": "Solve 10 Sandhi splits, 5 idiom sentences, and 10 antonym/synonym pairs."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "5 सरल वाक्यों को संयुक्त एवं मिश्र वाक्य में रूपांतरित करें तथा करण व अपादान कारक के 3-3 स्वरचित वाक्य लिखें।",
    "task_en": "Transform 5 simple sentences into compound & complex forms, and write 3 Karana + 3 Apadana examples."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"राजा ने गरीब को कंबल दिया\" में \"को\" चिह्न देखकर कर्म कारक चुन लेते हैं।",
    "misconception_en": "Students pick Karma Karak for charity sentences containing \"ko\".",
    "correction_hi": "स्पष्ट नियम सिखाएँ: जब कोई वस्तु सदा के लिए दान या उपहार में दी जाए तो वहाँ **संप्रदान कारक** होता है।",
    "correction_en": "Clarify: permanent charity/giving always takes **Sampradana Karak** (Dative)."
  },
  {
    "misconception_hi": "छात्र \"प्रत्येक\" में उपसर्ग \"प्र\" लिख देते हैं।",
    "misconception_en": "Students write \"pra\" instead of \"prati\" as the prefix in Pratyek.",
    "correction_hi": "यण् संधि तोड़कर दिखाएँ: **प्रति + एक = प्रत्येक**, अतः शुद्ध उपसर्ग **प्रति** है!",
    "correction_en": "Show the Yan Sandhi split: **prati + ek = pratyek**, so prefix is **prati**."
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
    '10000017-0013-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'उच्चारण स्थान फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हिंदी व्यंजन के पाँचों वर्गों (क, च, ट, त, प) और "व, ए, ओ" के उच्चारण स्थान क्या हैं?',
    'State the articulation places of all 5 consonant rows plus Va, E, and O.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "क-वर्ग · च-वर्ग · ट-वर्ग · त-वर्ग · प-वर्ग · व · ए/ऐ · ओ/औ — उच्चारण स्थान बताएँ।",
  "front_en": "Recall exact articulation places for Ka–Pa rows plus Va, E/Ai, O/Au.",
  "back_hi": "क-वर्ग = कंठ · च-वर्ग = तालु · ट-वर्ग = मूर्धा · त-वर्ग = दंत · प-वर्ग = ओष्ठ · व = दंतोष्ठ · ए/ऐ = कंठतालु · ओ/औ = कंठोष्ठ।",
  "back_en": "Ka=Velar, Cha=Palatal, Ta(hard)=Retroflex, Ta(soft)=Dental, Pa=Labial, Va=Labiodental, E/Ai=Kanthatalu, O/Au=Kanthoshtha.",
  "pronunciation_hi": "कंठ · ता-लु · मूर्-धा · दंत · ओष्ठ · दं-तोष्ठ",
  "mnemonic_hi": "क्रम याद रखें: कं-ता-मू-दं-ओ (गले से होंठ तक सीधी यात्रा)!",
  "mnemonic_en": "Order from throat to lips: Kan-Ta-Mu-Dan-O!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'सुपरहिट संधि-विच्छेद फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'स्वागत, नयन, पावक, उच्चारण, सज्जन और मनोरथ का शुद्ध संधि-विच्छेद क्या है?',
    'Give the exact Sandhi splits of Swagat, Nayan, Pavak, Uchcharan, Sajjan, and Manorath.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वागत · नयन · पावक · उच्चारण · सज्जन · मनोरथ — संधि-विच्छेद व प्रकार बताएँ।",
  "front_en": "Split and classify Swagat, Nayan, Pavak, Uchcharan, Sajjan, and Manorath.",
  "back_hi": "सु+आगत (यण्) · ने+अन (अयादि) · पौ+अक (अयादि) · उत्+चारण (व्यंजन) · सत्+जन (व्यंजन) · मनः+रथ (विसर्ग)।",
  "back_en": "Su+aagat (Yan) · Ne+an (Ayadi) · Pau+ak (Ayadi) · Ut+charan (Consonant) · Sat+jan (Consonant) · Manah+rath (Visarga).",
  "pronunciation_hi": "सु+आ-गत · ने+अन · पौ+अक · म-नः+रथ",
  "mnemonic_hi": "पवन = पो+अन, पावक = पौ+अक (\"आ\" की मात्रा हो तो औ/ऐ चुनें)!",
  "mnemonic_en": "Pavan = po+an; Pavak (with aa) = pau+ak!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'समास पहचान मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के समस्तपद को स्तंभ B के सही समास भेद से मिलाएँ:',
    'Match each compound word in Column A with its exact Samas type in Column B:',
    NULL, NULL,
    'प्रथम पद अव्यय, संख्या, विशेषण और तीसरे अर्थ के आधार पर पहचानें।', 'Identify by prefix, number, adjective, or third-entity reference.',
    'यथाशक्ति = अव्ययीभाव; पंचवटी = द्विगु; माता-पिता = द्वंद्व; वीणापाणि = बहुव्रीहि (सरस्वती)।', 'All four compounds match their exact Samas classes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक शब्द को उसके सही समास से मिलाएँ",
  "instruction_en": "Match each Hindi compound to its exact Samas",
  "pairs": [
    {
      "id": "h13-m1",
      "left_hi": "यथाशक्ति / प्रतिदिन",
      "left_en": "Yathashakti / Pratidin",
      "right_hi": "अव्ययीभाव समास",
      "right_en": "Avyayibhava Samas"
    },
    {
      "id": "h13-m2",
      "left_hi": "पंचवटी / चौराहा",
      "left_en": "Panchvati / Chauraha",
      "right_hi": "द्विगु समास (संख्यावाची)",
      "right_en": "Dvigu Samas (Numeral)"
    },
    {
      "id": "h13-m3",
      "left_hi": "माता-पिता / दाल-रोटी",
      "left_en": "Mata-Pita / Dal-Roti",
      "right_hi": "द्वंद्व समास",
      "right_en": "Dvandva Samas"
    },
    {
      "id": "h13-m4",
      "left_hi": "वीणापाणि / लंबोदर",
      "left_en": "Vinapani / Lambodar",
      "right_hi": "बहुव्रीहि समास",
      "right_en": "Bahuvrihi Samas"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'अपादान कारक वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अपादान कारक (उद्गम व अलगाव) का सबसे प्रसिद्ध मानक हिंदी वाक्य सजाएँ:',
    'Assemble the classic Hindi sentence illustrating Apadana Karak (origin):',
    NULL, NULL,
    'कर्ता "गंगा" के बाद "हिमालय से निकलती है" क्रम रखें।', 'Begin with "गंगा", followed by "हिमालय से निकलती है".',
    'सही वाक्य: "गंगा हिमालय से निकलती है" — उद्गम/अलगाव होने के कारण यहाँ अपादान कारक है।', 'Exact sentence: "गंगा हिमालय से निकलती है" (Apadana Karak).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अपादान कारक उदाहरण: गंगा हिमालय से निकलती है।",
  "prompt_en": "Assemble the classic Apadana Karak example sentence",
  "grammar_formula": "कर्ता (गंगा) + अपादान (हिमालय से) + क्रिया (निकलती है)",
  "tokens": [
    "गंगा",
    "हिमालय",
    "से",
    "निकलती",
    "है"
  ],
  "distractors": [
    "को",
    "निकलता"
  ],
  "correct_sentence": "गंगा हिमालय से निकलती है",
  "pronunciation_hi": "गं-गा हि-मा-लय से नि-कल-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'लिंग-वचन शुद्ध वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'वचन-शुद्धि ("प्राण" सदैव बहुवचन) के अनुसार शुद्ध हिंदी वाक्य सजाएँ:',
    'Build the grammatically accurate Hindi sentence respecting plural agreement for "pran":',
    NULL, NULL,
    '"मेरे प्राण" बहुवचन है, इसलिए अंत में "छटपटा रहे हैं" प्रयोग करें।', '"Pran" is always plural in Hindi — match it with "मेरे" and "रहे हैं".',
    'सही शुद्ध वाक्य: "मेरे प्राण छटपटा रहे हैं" (प्राण, आँसू, दर्शन व हस्ताक्षर सदैव बहुवचन में प्रयुक्त होते हैं)।', 'Exact corrected sentence: "मेरे प्राण छटपटा रहे हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शुद्ध वाक्य बनाएँ (\"प्राण\" सदैव बहुवचन होता है)।",
  "prompt_en": "Build the grammatically correct plural-agreement sentence for \"pran\"",
  "grammar_formula": "विशेषण-बहुवचन (मेरे) + कर्ता-बहुवचन (प्राण) + क्रिया-बहुवचन (छटपटा रहे हैं)",
  "tokens": [
    "मेरे",
    "प्राण",
    "छटपटा",
    "रहे",
    "हैं"
  ],
  "distractors": [
    "मेरा",
    "रहा"
  ],
  "correct_sentence": "मेरे प्राण छटपटा रहे हैं",
  "pronunciation_hi": "मे-रे प्राण छट-प-टा र-हे हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'व्याकरण त्रुटि जाँच प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'बिहार बोर्ड "शुद्ध वाक्य चुनें" प्रश्न में नीचे दिए गए चार वाक्यों में से पूर्णतः व्याकरण-शुद्ध वाक्य की पहचान करें:',
    'Select the 100% grammatically accurate Hindi sentence for the BSEB sentence-correction item:',
    NULL, NULL,
    '"कवयित्री" की शुद्ध वर्तनी और "दही" के पुल्लिंग प्रयोग की जाँच करें।', 'Verify both the spelling of "kavayitri" and masculine gender of "dahi".',
    'मानक हिंदी में "कवयित्री" शुद्ध वर्तनी है और "दही" पुल्लिंग है ("दही खट्टा है") — अतः यही वाक्य सर्वथा शुद्ध है।', 'In standard Hindi, "कवयित्री" is the exact spelling and "दही" is masculine ("खट्टा है").',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "PICTURE_GRAMMAR",
  "scene_title_hi": "BSEB शुद्ध वाक्य एवं वर्तनी जाँच (100% सटीकता)",
  "scene_title_en": "BSEB Hindi Grammar & Spelling Verification",
  "prompt_hi": "नीचे दिए गए चार वाक्यों में से कौन-सा वाक्य वर्तनी, लिंग और वचन की दृष्टि से पूरी तरह शुद्ध है?",
  "prompt_en": "Which sentence is completely error-free in spelling, gender, and number?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Type",
      "label_hi": "अनामिका एक प्रसिद्ध कवयित्री हैं और बाजार का दही बहुत खट्टा है।",
      "label_en": "Anamika is a renowned poetess (kavayitri) and the curd (dahi) is very sour (khatta)."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "अनामिका एक प्रसिद्ध कवित्री हैं और बाजार की दही बहुत खट्टी है।",
      "label_en": "Contains misspelled \"kavitri\" and feminine \"khatti\" for dahi."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "मैंने हस्ताक्षर कर दिया हूँ और मेरा प्राण निकल गया।",
      "label_en": "Violates plural agreement for hastakshar and pran."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "वह उज्वल भविष्य के लिए आर्शीवाद लेने आया।",
      "label_en": "Contains misspelled \"ujval\" and \"arshivad\"."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'उच्चारण स्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'वर्ण "व" का शुद्ध उच्चारण स्थान क्या है?',
    'What is the exact place of articulation of the Hindi consonant "va"?',
    $json$[{"key":"A","text_hi":"दंतोष्ठ (दंत + ओष्ठ)","text_en":"Labiodental (Dantoshtha)"},{"key":"B","text_hi":"कंठ","text_en":"Velar (Kantha)"},{"key":"C","text_hi":"तालु","text_en":"Palatal (Talu)"},{"key":"D","text_hi":"मूर्धा","text_en":"Retroflex (Murdha)"}]$json$::jsonb, 'A',
    'बोलकर देखें — ऊपर के दाँत और नीचे का होंठ मिलते हैं।', 'Upper teeth touch the lower lip when pronouncing "va".',
    'संस्कृत-हिंदी सूत्र "वकारस्य दन्तोष्ठम्" के अनुसार "व" का उच्चारण स्थान दंतोष्ठ है।', 'Va is articulated at the teeth and lips (Dantoshtha).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'संधि-विच्छेद (विसर्ग) MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"मनोरथ" शब्द का शुद्ध संधि-विच्छेद कौन-सा है?',
    'Choose the exact Sandhi split of "Manorath":',
    $json$[{"key":"A","text_hi":"मनो + रथ","text_en":"Mano + rath"},{"key":"B","text_hi":"मनः + रथ","text_en":"Manah + rath"},{"key":"C","text_hi":"मन + ओरथ","text_en":"Man + orath"},{"key":"D","text_hi":"मन् + रथ","text_en":"Man + rath"}]$json$::jsonb, 'B',
    'यह विसर्ग संधि का उदाहरण है जहाँ विसर्ग "ओ" में बदलता है।', 'A classic Visarga Sandhi where Visarga turns into "o".',
    'मनः + रथ = मनोरथ (विसर्ग संधि; इसी तरह यशः+दा = यशोदा, तपः+बल = तपोबल)।', 'Manah + rath combines via Visarga Sandhi into Manorath.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'संधि-विच्छेद (अयादि) MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '"पावक" शब्द का सही संधि-विच्छेद क्या होगा?',
    'What is the correct Sandhi split of "Pavak"?',
    $json$[{"key":"A","text_hi":"पो + अक","text_en":"Po + ak"},{"key":"B","text_hi":"पा + वक","text_en":"Paa + vak"},{"key":"C","text_hi":"पौ + अक","text_en":"Pau + ak"},{"key":"D","text_hi":"पव् + अक","text_en":"Pav + ak"}]$json$::jsonb, 'C',
    'अयादि संधि में "औ + अ = आव्" बनता है (पवन में पो + अन होता है)।', 'In Ayadi Sandhi, au + a produces "aav".',
    'पौ + अक = पावक (अयादि स्वर संधि; जबकि पो + अन = पवन)।', 'Pau + ak yields Pavak by Ayadi Svara Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'समास (अव्ययीभाव) MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"यथाशक्ति" शब्द में कौन-सा समास है?',
    'Which Samas is present in the word "Yathashakti"?',
    $json$[{"key":"A","text_hi":"तत्पुरुष समास","text_en":"Tatpurusha Samas"},{"key":"B","text_hi":"द्विगु समास","text_en":"Dvigu Samas"},{"key":"C","text_hi":"द्वंद्व समास","text_en":"Dvandva Samas"},{"key":"D","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhava Samas"}]$json$::jsonb, 'D',
    'प्रथम पद "यथा" एक अव्यय (अविकारी शब्द) है।', 'The opening element "yatha" is an indeclinable.',
    'जहाँ प्रथम पद अव्यय (यथा, प्रति, आ, भर) हो वहाँ अव्ययीभाव समास होता है (शक्ति के अनुसार)।', 'Yathashakti is a textbook Avyayibhava compound.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'कारक (अपादान) MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"पेड़ से पत्ता गिरा" — इस वाक्य में "से" किस कारक का चिह्न है?',
    'In "Ped se patta gira" (A leaf fell from the tree), which Karak does "se" mark?',
    $json$[{"key":"A","text_hi":"अपादान कारक","text_en":"Apadana Karak (Ablative)"},{"key":"B","text_hi":"करण कारक","text_en":"Karana Karak (Instrumental)"},{"key":"C","text_hi":"संबंध कारक","text_en":"Sambandha Karak (Genitive)"},{"key":"D","text_hi":"अधिकरण कारक","text_en":"Adhikarana Karak (Locative)"}]$json$::jsonb, 'A',
    'यहाँ पत्ते के पेड़ से अलग होने (जुदाई) का भाव है।', 'The leaf separates from the tree.',
    'अलगाव के अर्थ में "से" चिह्न सदैव अपादान कारक को प्रकट करता है।', 'Separation takes the Ablative case (Apadana Karak).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'उपसर्ग (यण् संधि) MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"प्रत्येक" शब्द में कौन-सा उपसर्ग प्रयुक्त हुआ है?',
    'Which prefix (Upasarga) is used in the word "Pratyek"?',
    $json$[{"key":"A","text_hi":"प्र","text_en":"Pra"},{"key":"B","text_hi":"प्रति","text_en":"Prati"},{"key":"C","text_hi":"प्रत्य","text_en":"Pratya"},{"key":"D","text_hi":"परि","text_en":"Pari"}]$json$::jsonb, 'B',
    'यण् संधि तोड़ें: ___ + एक = प्रत्येक।', 'Apply Yan Sandhi split: ___ + ek = pratyek.',
    'प्रति + एक = प्रत्येक; अतः मूल उपसर्ग "प्रति" है।', 'Prati + ek combines into Pratyek, so the prefix is Prati.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'लिंग निर्णय MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'निम्नलिखित में से कौन-सा शब्द मानक हिंदी व्याकरण में "पुल्लिंग" है?',
    'Which of the following nouns is strictly Masculine (Pulling) in standard Hindi?',
    $json$[{"key":"A","text_hi":"आत्मा","text_en":"Atma"},{"key":"B","text_hi":"सभा","text_en":"Sabha"},{"key":"C","text_hi":"दही","text_en":"Dahi (curd)"},{"key":"D","text_hi":"आयु","text_en":"Ayu (age)"}]$json$::jsonb, 'C',
    'वाक्य-प्रयोग: "___ खट्टा है" (घी, पानी, मोती की श्रेणी में)।', 'Belongs to the masculine set alongside ghee, pani, and moti.',
    'दही पुल्लिंग शब्द है ("दही खट्टा है"), जबकि आत्मा, सभा और आयु स्त्रीलिंग हैं।', 'Dahi is masculine; Atma, Sabha, and Ayu are feminine.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'विलोम शब्द MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    '"स्थावर" शब्द का शुद्ध विलोम (विपरीतार्थक) क्या है?',
    'What is the exact antonym of "Sthavar" (immovable)?',
    $json$[{"key":"A","text_hi":"अचल","text_en":"Achal"},{"key":"B","text_hi":"स्थिर","text_en":"Sthir"},{"key":"C","text_hi":"सचेत","text_en":"Sachet"},{"key":"D","text_hi":"जंगम","text_en":"Jangam (movable)"}]$json$::jsonb, 'D',
    'स्थावर = एक जगह स्थिर रहने वाला; इसका शास्त्रीय विलोम "ज" से शुरू होता है।', 'Classical Sanskrit-Hindi opposite meaning movable.',
    '"स्थावर" का शुद्ध विलोम "जंगम" है।', 'Jangam is the exact antonym of Sthavar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'Exam Pool: संप्रदान कारक', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '"राजा ने भिखारी को कंबल दिया" — रेखांकित "भिखारी को" में कौन-सा कारक है?',
    'In "The king gave a blanket to the beggar", which Karak is used in "bhikhari ko"?',
    $json$[{"key":"A","text_hi":"संप्रदान कारक","text_en":"Sampradana Karak (Dative)"},{"key":"B","text_hi":"कर्म कारक","text_en":"Karma Karak (Accusative)"},{"key":"C","text_hi":"करण कारक","text_en":"Karana Karak (Instrumental)"},{"key":"D","text_hi":"संबंध कारक","text_en":"Sambandha Karak (Genitive)"}]$json$::jsonb, 'A',
    'सदा के लिए दान या उपहार देने के अर्थ में कौन-सा कारक प्रयुक्त होता है?', 'Permanent charity/giving triggers which case?',
    'जहाँ किसी को सदा के लिए कुछ दान दिया जाए वहाँ "को" चिह्न होने पर भी संप्रदान कारक होता है।', 'Permanent charity takes Sampradana Karak (Dative).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'Exam Pool: मिश्र वाक्य', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"गांधीजी ने कहा कि सदा सत्य बोलो" — रचना की दृष्टि से यह किस प्रकार का वाक्य है?',
    'By structure, what type of sentence is "Gandhiji said that always speak the truth"?',
    $json$[{"key":"A","text_hi":"सरल वाक्य","text_en":"Simple sentence"},{"key":"B","text_hi":"मिश्र वाक्य","text_en":"Complex sentence (Mishra)"},{"key":"C","text_hi":"संयुक्त वाक्य","text_en":"Compound sentence"},{"key":"D","text_hi":"विस्मयादिबोधक वाक्य","text_en":"Exclamatory sentence"}]$json$::jsonb, 'B',
    'योजक शब्द "कि" प्रधान उपवाक्य को आश्रित उपवाक्य से जोड़ रहा है।', 'Conjunction "ki" links a main clause to a subordinate clause.',
    '"कि" से जुड़ा आश्रित उपवाक्य होने के कारण यह मिश्र वाक्य है।', 'A main clause linked to a subordinate clause via "ki" forms a Mishra Vakya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'Exam Pool: अनल-अनिल पर्यायवाची', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'निम्नलिखित में से कौन-सा शब्द "हवा" का पर्यायवाची है?',
    'Which of the following words is a synonym of "Hawa" (wind)?',
    $json$[{"key":"A","text_hi":"अनल","text_en":"Anal"},{"key":"B","text_hi":"पावक","text_en":"Pavak"},{"key":"C","text_hi":"अनिल","text_en":"Anil"},{"key":"D","text_hi":"दहन","text_en":"Dahan"}]$json$::jsonb, 'C',
    'अनल, पावक व दहन तीनों "आग" के पर्यायवाची हैं।', 'Anal, Pavak, and Dahan all mean fire.',
    'अनिल (पवन, समीर, वायु) हवा का पर्यायवाची है; अनल का अर्थ अग्नि होता है।', 'Anil means wind/air, whereas Anal means fire.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'Exam Pool: प्रत्यय पहचान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"लिखावट" शब्द में मूल धातु और सही प्रत्यय कौन-सा है?',
    'Identify the root and exact suffix (Pratyaya) in "Likhavat":',
    $json$[{"key":"A","text_hi":"लिख + वट","text_en":"Likh + vat"},{"key":"B","text_hi":"लिखा + वट","text_en":"Likha + vat"},{"key":"C","text_hi":"लिख + ट","text_en":"Likh + ta"},{"key":"D","text_hi":"लिख + आवट","text_en":"Likh + aavat"}]$json$::jsonb, 'D',
    'मूल क्रिया धातु "लिख" के अंत में आ की मात्रा जुड़कर भाववाचक कृत प्रत्यय बनता है।', 'Root verb "likh" takes the abstract suffix "-aavat".',
    'लिख + आवट = लिखावट (इसी प्रकार सजावट = सज + आवट, बनावट = बन + आवट)।', 'Likh + aavat forms Likhavat.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'लघु उत्तरीय व्याकरण (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'करण कारक और अपादान कारक में क्या अंतर है? दोनों का एक-एक स्पष्ट उदाहरण लिखें।',
    'Explain the difference between Karana Karak and Apadana Karak with one clear example each.',
    NULL, NULL,
    'दोनों का विभक्ति चिह्न "से" है, पर करण = साधन और अपादान = अलगाव/उद्गम।', 'Both use "se", but Karana denotes instrument while Apadana denotes separation.',
    NULL, NULL,
    'करण कारक और अपादान कारक दोनों का विभक्ति चिह्न **"से"** होता है, किंतु उनके अर्थ में स्पष्ट अंतर है:
1. **करण कारक (साधन):** जब "से" किसी कार्य को करने के **माध्यम या औज़ार** को बताए। उदाहरण: *राम कलम **से** पत्र लिखता है।*
2. **अपादान कारक (अलगाव):** जब "से" किसी वस्तु के **अलग होने, निकलने या डरने** का बोध कराए। उदाहरण: *पेड़ **से** पत्ता गिरा।*', 'Both Karana and Apadana use the postposition **"se"**, yet differ clearly in function:
1. **Karana Karak (Instrumental):** Indicates the tool or means of action. Example: *Ram writes a letter **with** a pen.*
2. **Apadana Karak (Ablative):** Indicates separation, origin, or fear. Example: *A leaf fell **from** the tree.*',
    $json$[{"cue_hi":"करण \"से\" = कार्य का साधन (कलम से लिखना)","cue_en":"Karana = instrument/tool"},{"cue_hi":"अपादान \"से\" = अलगाव/उद्गम (पेड़ से पत्ता गिरना)","cue_en":"Apadana = separation/origin"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"करण कारक (साधन) की परिभाषा व सटीक उदाहरण","criterion_en":"Defines Karana (instrument) with accurate example"},{"step_no":2,"marks":1,"criterion_hi":"अपादान कारक (अलगाव) की परिभाषा व सटीक उदाहरण","criterion_en":"Defines Apadana (separation) with accurate example"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0013-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch13', 'दीर्घ उत्तरीय व्याकरण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'समास की परिभाषा लिखिए तथा इसके सभी छह प्रमुख भेदों को सटीक पहचान-सूत्र और दो-दो उदाहरणों सहित स्पष्ट कीजिए।',
    'Define Samas and explain all six major types with clear identification rules and two examples each.',
    NULL, NULL,
    'परिभाषा (संक्षिप्तीकरण) + 6 भेद: अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व और बहुव्रीहि क्रमशः लिखें।', 'State definition followed by all 6 Samas classes with crisp rules and 2 examples each.',
    NULL, NULL,
    '**समास की परिभाषा:** दो या दो से अधिक शब्दों के मेल से (बीच की विभक्ति छोड़कर) एक नया संक्षिप्त व सार्थक शब्द बनाने की प्रक्रिया को **समास** कहते हैं। इसके **6 प्रमुख भेद** हैं:

1. **अव्ययीभाव समास:** पहला पद अव्यय व प्रधान होता है। उदाहरण — *यथाशक्ति* (शक्ति के अनुसार), *प्रतिदिन* (हर दिन)।
2. **तत्पुरुष समास:** उत्तरपद (दूसरा पद) प्रधान होता है और कारक चिह्न का लोप होता है। उदाहरण — *राजपुत्र* (राजा का पुत्र), *देशभक्ति* (देश के लिए भक्ति)।
3. **कर्मधारय समास:** दोनों पदों में विशेषण-विशेष्य या उपमान-उपमेय का संबंध होता है। उदाहरण — *नीलकमल* (नीला है जो कमल), *चंद्रमुख* (चंद्र के समान मुख)।
4. **द्विगु समास:** पहला पद संख्यावाची विशेषण होता है और समूह का बोध कराता है। उदाहरण — *चौराहा* (चार राहों का समूह), *पंचवटी* (पाँच वटों का समूह)।
5. **द्वंद्व समास:** दोनों पद समान रूप से प्रधान होते हैं और विग्रह में "और/या" आता है। उदाहरण — *माता-पिता*, *दाल-रोटी*।
6. **बहुव्रीहि समास:** कोई पद प्रधान न होकर दोनों मिलकर किसी तीसरे विशेष अर्थ की ओर संकेत करते हैं। उदाहरण — *दशानन* (रावण), *लंबोदर* (गणेश)।', '**Definition of Samas:** Compressing two or more words (dropping case markers) into a single meaningful compound is called **Samas**. Its **6 main types** are:

1. **Avyayibhava:** First word is an indeclinable (*Yathashakti, Pratidin*).
2. **Tatpurusha:** Second word dominates with dropped case marker (*Rajaputra, Deshbhakti*).
3. **Karmadharaya:** Modifier-modified or comparison relation (*Nilkamal, Chandramukh*).
4. **Dvigu:** First word is a numeral expressing a group (*Chauraha, Panchvati*).
5. **Dvandva:** Both members hold equal weight (*Mata-Pita, Dal-Roti*).
6. **Bahuvrihi:** Together denote a distinct third entity (*Dashanan = Ravana, Lambodar = Ganesha*).',
    $json$[{"cue_hi":"परिभाषा: दो या अधिक शब्दों का संक्षिप्त सार्थक मेल","cue_en":"Definition: compacting words"},{"cue_hi":"अव्ययीभाव (यथा/प्रति) + तत्पुरुष (कारक लोप)","cue_en":"Avyayibhava + Tatpurusha"},{"cue_hi":"कर्मधारय (विशेषण) + द्विगु (संख्या)","cue_en":"Karmadharaya + Dvigu"},{"cue_hi":"द्वंद्व (दोनों प्रधान) + बहुव्रीहि (तीसरा अर्थ)","cue_en":"Dvandva + Bahuvrihi"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समास की शुद्ध परिभाषा व 6 भेदों के नाम लिखने पर","criterion_en":"Defines Samas accurately and lists all 6 types"},{"step_no":2,"marks":1.5,"criterion_hi":"अव्ययीभाव, तत्पुरुष व कर्मधारय के नियम व 2-2 उदाहरण","criterion_en":"Explains Avyayibhava, Tatpurusha, and Karmadharaya with examples"},{"step_no":3,"marks":1.5,"criterion_hi":"द्विगु, द्वंद्व व बहुव्रीहि के नियम व 2-2 उदाहरण","criterion_en":"Explains Dvigu, Dvandva, and Bahuvrihi with examples"},{"step_no":4,"marks":1,"criterion_hi":"स्पष्ट प्रस्तुति व शुद्ध वर्तनी","criterion_en":"Clean presentation and accurate Hindi spelling"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-10-MIL-HI-CH14 — Hindi Composition & BSEB 100-Mark Board Master — Passages, Essays, Letters, Dialogue & Blueprint
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हिन्दी रचना एवं 100-अंक BSEB बोर्ड मास्टर",
  "title_en": "30-Second Mindmap: Hindi Writing & 100-Mark BSEB Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin14-root",
    "label_hi": "100-अंक BSEB हिंदी मास्टर",
    "label_en": "100-Mark BSEB Hindi Master",
    "subtitle_hi": "खंड-अ (50 OMR) + खंड-ब (50 रचना व साहित्य)",
    "subtitle_en": "Section A (50 OMR) + Section B (50 Subjective)"
  },
  "branches": [
    {
      "id": "hin14-b1",
      "label_hi": "1. अपठित गद्यांश (20 अंक)",
      "label_en": "1. Unseen Passages (20 Marks)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin14-b1a",
          "label_hi": "2 गद्यांश × 10 अंक (5 प्रश्न × 2 अंक); पहले प्रश्न पढ़ें फिर गद्यांश",
          "label_en": "2 passages x 10M (5 Qs x 2M); read questions before passage"
        },
        {
          "id": "hin14-b1b",
          "label_hi": "शीर्षक 2–4 शब्दों में सटीक; उत्तर अपनी सरल शुद्ध भाषा में लिखें",
          "label_en": "Crisp 2–4 word title; write answers in clean complete sentences"
        }
      ]
    },
    {
      "id": "hin14-b2",
      "label_hi": "2. निबंध लेखन (10 अंक)",
      "label_en": "2. Essay Writing (10 Marks)",
      "color": "#059669",
      "children": [
        {
          "id": "hin14-b2a",
          "label_hi": "250–300 शब्द; 5 संकेत-बिंदु अनिवार्य (भूमिका से उपसंहार तक)",
          "label_en": "250–300 words across all 5 given sub-headings"
        },
        {
          "id": "hin14-b2b",
          "label_hi": "टॉप विषय: बिहार में बाढ़/शिक्षा, पर्यावरण, कंप्यूटर/इंटरनेट, नारी शिक्षा, छात्र व अनुशासन",
          "label_en": "Top topics: Bihar floods, environment, internet, women education, discipline"
        }
      ]
    },
    {
      "id": "hin14-b3",
      "label_hi": "3. पत्र या संवाद (5 अंक)",
      "label_en": "3. Letter or Dialogue (5 Marks)",
      "color": "#D97706",
      "children": [
        {
          "id": "hin14-b3a",
          "label_hi": "औपचारिक पत्र: सेवा में, प्रधानाध्यापक, विषय, महाशय, मुख्य भाग, आपका आज्ञाकारी शिष्य",
          "label_en": "Formal letter format: Receiver, Subject, Salutation, Body, Sign-off"
        },
        {
          "id": "hin14-b3b",
          "label_hi": "संवाद: दो पात्रों के बीच 8–10 छोटे, स्वाभाविक व सार्थक संवाद",
          "label_en": "Dialogue: 8–10 crisp, natural exchanges between two speakers"
        }
      ]
    },
    {
      "id": "hin14-b4",
      "label_hi": "4. सप्रसंग व्याख्या व समय-नियोजन",
      "label_en": "4. Explanation & Time Plan",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin14-b4a",
          "label_hi": "5M व्याख्या = प्रसंग (कवि+पाठ) + सरल भावार्थ + विशेष (भाषा-रस-अलंकार)",
          "label_en": "5M Explanation = Reference + Meaning + Poetic Craft"
        },
        {
          "id": "hin14-b4b",
          "label_hi": "3 घंटे 15 मिनट प्लान: 15m पढ़ना + 45m OMR + 120m खंड-ब + 15m पुनरीक्षण",
          "label_en": "195-min plan: 15m read + 45m OMR + 120m Subjective + 15m review"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin14-sec1",
    "order": 1,
    "heading_hi": "1. BSEB कक्षा 10 हिंदी (कोड 101) — सटीक 100-अंक ब्लूप्रिंट व 3 घंटे की रणनीति",
    "heading_en": "1. Exact 100-Mark BSEB Class 10 Hindi Blueprint & Time Strategy",
    "analogy_hi": "जैसे क्रिकेट मैच जीतने के लिए हर ओवर की रणनीति तय होती है, वैसे ही हिंदी में **90+ अंक** लाने के लिए पहले से पता होना चाहिए कि किस प्रश्न पर कितने अंक और कितने मिनट लगाने हैं। मज़ेदार बात यह है कि खंड-ब के **35 अंक** (गद्यांश 20 + निबंध 10 + पत्र/संवाद 5) केवल **शुद्ध लेखन कला** से बिना रटे प्राप्त किए जा सकते हैं!",
    "analogy_en": "Scoring 90+ in BSEB Class 10 Hindi is pure strategy: 35 of the 50 subjective marks come directly from structured writing skills (Passages 20 + Essay 10 + Letter/Dialogue 5) that any prepared student can master completely.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 हिंदी (MIL 101) — पूर्ण 100-अंक परीक्षा ब्लूप्रिंट",
      "title_en": "BSEB Class 10 Hindi (Code 101) — Complete 100-Mark Blueprint",
      "headers_hi": [
        "खंड एवं प्रश्न प्रकार",
        "विकल्प व हल संख्या",
        "निर्धारित अंक",
        "आदर्श समय-सीमा"
      ],
      "headers_en": [
        "Section & Question Type",
        "Choice & Attempts",
        "Marks",
        "Ideal Time"
      ],
      "rows": [
        {
          "cells_hi": [
            "खंड-अ: वस्तुनिष्ठ प्रश्न (OMR — गोधूलि, वर्णिका व व्याकरण)",
            "100 में से कोई 50 प्रश्न",
            "50 अंक",
            "45 मिनट"
          ],
          "cells_en": [
            "Section A: Objective MCQs (OMR)",
            "Any 50 out of 100 MCQs",
            "50 Marks",
            "45 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र.1 व 2): अपठित गद्यांश (क + ख)",
            "2 + 2 में से 2 गद्यांश (प्रत्येक में 5 × 2 अंक)",
            "20 अंक",
            "30 मिनट"
          ],
          "cells_en": [
            "Section B (Q1–2): Unseen Passages",
            "2 passages (5 Qs x 2M each)",
            "20 Marks",
            "30 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र.3): निबंध लेखन (संकेत-बिंदु आधारित)",
            "5 में से कोई 1 निबंध (250–300 शब्द)",
            "10 अंक",
            "30 मिनट"
          ],
          "cells_en": [
            "Section B (Q3): Essay Writing",
            "1 out of 5 topics (250–300 words)",
            "10 Marks",
            "30 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र.4): पत्र लेखन अथवा संवाद लेखन",
            "2 में से कोई 1 प्रश्न",
            "5 अंक",
            "15 मिनट"
          ],
          "cells_en": [
            "Section B (Q4): Letter or Dialogue",
            "1 out of 2 options",
            "5 Marks",
            "15 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र.5): लघु उत्तरीय प्रश्न (गोधूलि + वर्णिका)",
            "10 में से कोई 5 प्रश्न × 2 अंक",
            "10 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B (Q5): Short Textbook Q&A",
            "Any 5 out of 10 Qs x 2M",
            "10 Marks",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र.6): दीर्घ उत्तरीय / सप्रसंग व्याख्या",
            "2 में से कोई 1 प्रश्न (100–120 शब्द)",
            "5 अंक",
            "20 मिनट"
          ],
          "cells_en": [
            "Section B (Q6): Long / Contextual Explanation",
            "1 out of 2 (100–120 words)",
            "5 Marks",
            "20 mins"
          ]
        }
      ]
    },
    "concept_md_hi": "### बोर्ड टॉपर्स के 5 स्वर्ण नियम (95+ अंकों का रहस्य)\n1. **15 मिनट कूल-ऑफ टाइम का उपयोग:** प्रश्नपत्र मिलते ही पहले 50 सबसे आसान OMR प्रश्न पेंसिल से हल्के टिक कर लें और तय कर लें कि कौन-सा निबंध व पत्र लिखना है।\n2. **OMR में केवल 50 गोले भरें:** यदि आपने 50 से अधिक गोले भर दिए तो बिहार बोर्ड की मशीन केवल **प्रथम 50 उत्तरों** की जाँच करती है — इसलिए 50 गिनकर ही भरें!\n3. **हस्ताक्षर व स्वच्छता:** प्रत्येक उत्तर के बीच 2 पंक्तियाँ खाली छोड़ें, मुख्य शब्दों को हल्का रेखांकित करें और काट-पीट से बचें।\n4. **अंतिम 15 मिनट पुनरीक्षण:** वर्तनी (विशेषकर *कवयित्री, उज्ज्वल, आशीर्वाद, क्योंकि*), प्रश्न संख्या और अनुक्रमांक अवश्य जाँचें।",
    "concept_md_en": "### Five Golden Rules of BSEB Toppers\n1. Use the 15-minute reading window to shortlist your 50 strongest MCQs and choose your essay/letter.\n2. Fill **strictly 50 OMR bubbles** — BSEB scanners evaluate only the first 50 marked responses.\n3. Leave 2 blank lines between answers, underline key literary phrases neatly, and avoid messy strike-throughs.\n4. Reserve the final 15 minutes to verify spelling, question numbers, and OMR roll number.",
    "exam_tip_hi": "याद रखें: **अपठित गद्यांश के 20 अंक** पूरे प्रश्नपत्र का सबसे आसान स्कोरिंग हिस्सा है — इसमें 20 में से 20 अंक लाना हर छात्र के बस में है!",
    "exam_tip_en": "Unseen passages carry **20 full marks** — the easiest guaranteed marks in the entire 100-mark paper!",
    "glossary_terms": [
      {
        "term_hi": "अपठित गद्यांश",
        "term_en": "Unseen Comprehension Passage",
        "pronunciation_hi": "अ-प-ठित गद्-यांश",
        "definition_hi": "पाठ्यपुस्तक से बाहर का वह गद्य अनुच्छेद जिसे पढ़कर नीचे दिए पाँच प्रश्नों के सटीक उत्तर लिखने होते हैं।",
        "definition_en": "An unfamiliar prose passage followed by 5 comprehension questions worth 2 marks each."
      },
      {
        "term_hi": "संकेत-बिंदु",
        "term_en": "Guided Sub-Headings",
        "pronunciation_hi": "सं-केत बिं-दु",
        "definition_hi": "निबंध प्रश्न में दिए गए 4–5 उपशीर्षक (जैसे भूमिका, महत्व, समस्याएँ, समाधान, उपसंहार) जिन पर अनुच्छेद लिखने होते हैं।",
        "definition_en": "Prescribed sub-headings provided in the exam prompt to structure the essay."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 हिंदी में अपठित गद्यांश कुल कितने अंकों का पूछा जाता है?",
      "q_en": "How many total marks are allotted to Unseen Passages in BSEB Class 10 Hindi?",
      "answer_hi": "कुल **20 अंक** (2 गद्यांश × 10 अंक; प्रत्येक में 5 प्रश्न × 2 अंक)।",
      "answer_en": "**20 marks** total (2 passages x 10 marks each)."
    }
  },
  {
    "id": "hin14-sec2",
    "order": 2,
    "heading_hi": "2. अपठित गद्यांश (20/20 अंक ट्रिक) एवं संकेत-बिंदु निबंध लेखन (10 अंक)",
    "heading_en": "2. Unseen Passages (20/20 Method) & High-Scoring Guided Essays (10 Marks)",
    "analogy_hi": "गद्यांश हल करना बिल्कुल **खज़ाना खोजने** जैसा है — पहले 5 प्रश्नों को पढ़िए (नक्शा देखिए), फिर गद्यांश में उन शब्दों को रेखांकित कीजिए (खज़ाना मिल गया!), और उन्हें पूर्ण शुद्ध वाक्य में लिख दीजिए। ठीक ऐसे ही निबंध में 5 **संकेत-बिंदुओं** को 5 अलग-अलग सुंदर कमरों की तरह सजाइए!",
    "analogy_en": "Solving an unseen passage is like a treasure hunt: read the 5 questions first to know what to look for, locate exact sentences in the passage, and answer cleanly in full sentences.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अपठित गद्यांश (20M) व निबंध (10M) में पूर्ण अंक पाने की 4-चरणीय विधि",
      "title_en": "4-Step Full-Marks Method for Passages & Guided Essays",
      "direction": "LR",
      "steps": [
        {
          "id": "wr1",
          "label_hi": "चरण 1: प्रश्न पहले पढ़ें",
          "label_en": "Step 1: Read Questions First",
          "detail_hi": "गद्यांश पढ़ने से पहले 5 प्रश्नों के मुख्य शब्द पहचान लें",
          "detail_en": "Spot key nouns in all 5 questions before reading passage",
          "accent": "indigo"
        },
        {
          "id": "wr2",
          "label_hi": "चरण 2: पूर्ण वाक्य में उत्तर",
          "label_en": "Step 2: Full-Sentence Answers",
          "detail_hi": "केवल एक शब्द न लिखें; सरल पूर्ण वाक्य + 2–4 शब्द शीर्षक लिखें",
          "detail_en": "Write clean complete sentences + crisp 2–4 word title",
          "accent": "amber"
        },
        {
          "id": "wr3",
          "label_hi": "चरण 3: निबंध के 5 उपशीर्षक",
          "label_en": "Step 3: 5 Essay Headings",
          "detail_hi": "भूमिका, कारण/लाभ, चुनौतियाँ, उपाय व उपसंहार (250–300 शब्द)",
          "detail_en": "Cover all 5 prompt headings cleanly in 250–300 words",
          "accent": "emerald"
        },
        {
          "id": "wr4",
          "label_hi": "चरण 4: एक सूक्ति / बिहार संदर्भ",
          "label_en": "Step 4: Add 1 Quote / Local Link",
          "detail_hi": "गांधीजी/दिनकर का एक सुविचार व बिहार संदर्भ जोड़कर 9–10 अंक पाएँ",
          "detail_en": "Include one crisp quote or Bihar example for 9–10/10 marks",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "wr1",
          "to": "wr2",
          "label_hi": "गद्यांश 20/20",
          "label_en": "Passage 20/20"
        },
        {
          "from": "wr2",
          "to": "wr3",
          "label_hi": "निबंध ढाँचा",
          "label_en": "Essay Frame"
        },
        {
          "from": "wr3",
          "to": "wr4",
          "label_hi": "टॉपर टच",
          "label_en": "Topper Edge"
        }
      ]
    },
    "concept_md_hi": "### मॉडल निबंध रूपरेखा: \"पर्यावरण संरक्षण (वृक्षारोपण का महत्व)\" — 10 अंक\n- **1. भूमिका:** *\"परि + आवरण\"* = हमारे चारों ओर का प्राकृतिक आवरण। जल, वायु, मिट्टी और वृक्षों का संतुलन ही जीवन का आधार है। कवि कुँवर नारायण ने भी *\"एक वृक्ष की हत्या\"* में हमें पर्यावरण रक्षा की चेतावनी दी है।\n- **2. पर्यावरण प्रदूषण के प्रमुख कारण:** अंधाधुंध वनों की कटाई, कारखानों व वाहनों का धुआँ, प्लास्टिक कचरा और रासायनिक उर्वरकों का अत्यधिक प्रयोग।\n- **3. दुष्परिणाम:** ग्लोबल वार्मिंग, अनियमित वर्षा, बिहार में बाढ़ व सुखाड़ की मार, दूषित पेयजल और श्वास रोगों में वृद्धि।\n- **4. संरक्षण के व्यावहारिक उपाय:** प्रत्येक छात्र द्वारा जन्मदिन पर एक पौधा लगाना, प्लास्टिक का बहिष्कार, जल संचयन (बिहार का *जल-जीवन-हरियाली* अभियान) तथा सौर ऊर्जा का प्रयोग।\n- **5. उपसंहार:** वृक्ष हैं तो कल है। स्वच्छ और हरा-भरा पर्यावरण हमारी भावी पीढ़ियों के लिए सबसे अमूल्य धरोहर है।\n\n### BSEB के 6 सर्वाधिक संभावित निबंध विषय\n1. **विद्यार्थी जीवन और अनुशासन** | 2. **पर्यावरण प्रदूषण व वृक्षारोपण** | 3. **बिहार में बाढ़ की समस्या एवं समाधान** | 4. **नारी शिक्षा का महत्व** | 5. **इंटरनेट / विज्ञान: वरदान या अभिशाप** | 6. **मेरे प्रिय कवि (रामधारी सिंह दिनकर / तुलसीदास)**।",
    "concept_md_en": "### Model 10-Mark Essay Blueprint (\"Environmental Conservation\")\n- **1. Introduction:** Define *Paryavaran* (*Pari + Avaran*), citing Kunwar Narayan warning.\n- **2. Causes:** Deforestation, vehicular/factory smoke, single-use plastic, chemical runoff.\n- **3. Impacts:** Climate imbalance, Bihar floods/droughts, polluted rivers and air.\n- **4. Solutions:** Student tree-planting, water harvesting (*Jal-Jeevan-Hariyali*), banning plastic.\n- **5. Conclusion:** Protecting nature protects tomorrow.",
    "exam_tip_hi": "निबंध में कभी भी एक लंबा पैराग्राफ न लिखें! प्रश्न में दिए गए **सभी 4–5 संकेत-बिंदुओं को मोटे अक्षरों में उपशीर्षक बनाकर** लिखने से परीक्षक तुरंत 9–10 अंक देते हैं।",
    "exam_tip_en": "Never write a single wall of text! Always use the **exact 4–5 headings** given in the prompt as bold subheadings.",
    "glossary_terms": [
      {
        "term_hi": "भूमिका (प्रस्तावना)",
        "term_en": "Introduction (Bhumika)",
        "pronunciation_hi": "भू-मि-का",
        "definition_hi": "निबंध का प्रथम अनुच्छेद जिसमें विषय का आकर्षक परिचय और महत्व स्पष्ट किया जाता है।",
        "definition_en": "Opening paragraph introducing the essay theme clearly."
      },
      {
        "term_hi": "उपसंहार (निष्कर्ष)",
        "term_en": "Conclusion (Upasanhar)",
        "pronunciation_hi": "उप-सं-हार",
        "definition_hi": "निबंध का अंतिम अनुच्छेद जिसमें सकारात्मक संदेश व समाधान का सार प्रस्तुत होता है।",
        "definition_en": "Concluding paragraph summarizing solutions and positive takeaway."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 हिंदी में निबंध लगभग कितने शब्दों में लिखना आदर्श माना जाता है?",
      "q_en": "What is the ideal word count for the 10-mark BSEB Class 10 Hindi essay?",
      "answer_hi": "लगभग **250 से 300 शब्दों** में (दिए गए सभी संकेत-बिंदुओं सहित)।",
      "answer_en": "Approximately **250 to 300 words** covering all prompt sub-headings."
    }
  },
  {
    "id": "hin14-sec3",
    "order": 3,
    "heading_hi": "3. पत्र लेखन (औपचारिक व अनौपचारिक) एवं संवाद लेखन — पूरे 5/5 अंक का प्रारूप",
    "heading_en": "3. Formal/Informal Letters & Dialogue Writing — Full 5/5 Format",
    "analogy_hi": "पत्र लिखने में **5 में से 2 अंक केवल सही प्रारूप (Format)** के मिलते हैं! जैसे डाकघर का लिफाफा सही पते के बिना अपनी मंज़िल तक नहीं पहुँचता, वैसे ही **\"सेवा में, विषय, महाशय, दिनांक, भवदीय/आज्ञाकारी शिष्य\"** को सही स्थान पर लिखने से आपका पत्र तुरंत 5/5 अंक का हकदार बन जाता है।",
    "analogy_en": "In BSEB 5-mark letter writing, exact formatting alone earns 2 marks! Placing the address, subject line, salutation, body, and sign-off cleanly guarantees top scores.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "औपचारिक आवेदन-पत्र (प्रधानाध्यापक को) का मानक BSEB प्रारूप (5 अंक)",
      "title_en": "Standard BSEB Formal Application Format (5 Marks)",
      "caption_hi": "बाएँ किनारे (Left Alignment) पर सभी 5 अंग स्वच्छता से लिखें।",
      "caption_en": "Align all 5 sections neatly along the left margin for full 5/5 marks.",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 24,
          "y": 14,
          "width": 380,
          "height": 212,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 42,
          "y": 38,
          "text_hi": "सेवा में, श्रीमान प्रधानाध्यापक महोदय",
          "text_en": "To, The Principal / Headmaster",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 42,
          "y": 56,
          "text_hi": "उत्क्रमित उच्च माध्यमिक विद्यालय, कपरपुरा (बिहार)",
          "text_en": "School Name & Place, Bihar",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 80,
          "text_hi": "विषय: शुल्क माफी / पुस्तकालय व्यवस्था हेतु आवेदन।",
          "text_en": "Subject: Crisp 1-line purpose of letter",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 42,
          "y": 104,
          "text_hi": "महाशय, सविनय निवेदन है कि मैं कक्षा 10 का नियमित छात्र...",
          "text_en": "Sir, With due respect I beg to state...",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 124,
          "text_hi": "(मुख्य कारण एवं विनम्र अनुरोध — 2 संक्षिप्त अनुच्छेद)",
          "text_en": "(Main reason & polite request in 2 short paragraphs)",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 148,
          "text_hi": "अतः श्रीमान से प्रार्थना है कि कृपा प्रदान करें। सधन्यवाद!",
          "text_en": "Therefore I kindly request your approval. Thank you.",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 180,
          "text_hi": "दिनांक: ...           आपका आज्ञाकारी छात्र (नाम: क, ख, ग)",
          "text_en": "Date: ...               Yours obediently (Name: X, Y, Z)",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 42,
          "y": 204,
          "text_hi": "नोट: परीक्षा में अपना वास्तविक नाम/पता न लिखकर क, ख, ग लिखें।",
          "text_en": "Note: Use placeholder name in board exams.",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "start"
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 45,
          "x2": 452,
          "y2": 45,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 80,
          "x2": 452,
          "y2": 80,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 128,
          "x2": 452,
          "y2": 128,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 180,
          "x2": 452,
          "y2": 180,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 458,
          "y": 28,
          "width": 162,
          "height": 34,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 539,
          "y": 49,
          "text_hi": "1. संबोधन व पता (1 अंक)",
          "text_en": "1. Receiver (1M)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 458,
          "y": 66,
          "width": 162,
          "height": 34,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 539,
          "y": 87,
          "text_hi": "2. स्पष्ट विषय (0.5 अंक)",
          "text_en": "2. Subject (0.5M)",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 458,
          "y": 110,
          "width": 162,
          "height": 40,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 539,
          "y": 134,
          "text_hi": "3. मुख्य विषयवस्तु (2.5 अंक)",
          "text_en": "3. Main Body (2.5M)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 458,
          "y": 164,
          "width": 162,
          "height": 34,
          "rx": 8,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 539,
          "y": 185,
          "text_hi": "4. दिनांक व समापन (1 अंक)",
          "text_en": "4. Sign-off (1M)",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### 1. अनौपचारिक (पारिवारिक) पत्र के नियम (पिताजी / मित्र को)\n- **दाएँ ऊपर:** *\"परीक्षा भवन, दिनांक: ...\"* (वास्तविक घर का पता नहीं लिखें)।\n- **अभिवादन:** पिताजी को -> *\"पूज्य पिताजी, सादर चरण-स्पर्श\"*; मित्र को -> *\"प्रिय मित्र, सप्रेम नमस्ते\"*।\n- **मुख्य भाग:** कुशल-क्षेम + परीक्षा की तैयारी / पुस्तक खरीदने हेतु राशि माँगना + बड़ों को प्रणाम व छोटों को स्नेह।\n- **समापन:** *\"आपका आज्ञाकारी पुत्र / तुम्हारा अभिन्न मित्र — क, ख, ग\"*।\n\n### 2. संवाद लेखन का 5/5 अंक मॉडल (दो मित्रों के बीच बोर्ड परीक्षा की तैयारी पर संवाद)\n- **अमन:** नमस्ते मोहन! तुम्हारी मैट्रिक परीक्षा की तैयारी कैसी चल रही है?\n- **मोहन:** नमस्ते अमन! तैयारी अच्छी चल रही है, बस हिंदी व्याकरण और निबंध का नियमित अभ्यास कर रहा हूँ।\n- **अमन:** बहुत बढ़िया! मैंने भी गोधूलि और वर्णिका के सभी लेखकों की तालिका बना ली है।\n- **मोहन:** हाँ, यदि हम रोज़ एक मॉडल सेट और अपठित गद्यांश हल करें तो 90 से अधिक अंक आराम से आ सकते हैं।\n- **अमन:** बिल्कुल! चलो आज शाम को एक साथ संधि और समास का अभ्यास करते हैं।\n- **मोहन:** ज़रूर, शाम पाँच बजे मिलते हैं। शुभकामनाएँ!",
    "concept_md_en": "### Informal Letters & Dialogue Rules\n- **Informal Letter:** Write *Pariksha Bhavan* + date at top right, warm greeting (*Pujya Pitaji / Priya Mitra*), 2 short clear paragraphs, and polite sign-off.\n- **Dialogue Writing:** Keep 8–10 crisp, natural turns using colon (`:`) after speaker names, proper punctuation, and a meaningful conclusion.",
    "exam_tip_hi": "परीक्षा में **पत्र या संवाद** में से कोई एक चुनना होता है — यदि औपचारिक आवेदन-पत्र का प्रारूप पक्का याद है तो वह सबसे कम समय में 5/5 अंक दिलाता है!",
    "exam_tip_en": "You choose either Letter or Dialogue for Q4 — a crisp formal application is the fastest path to a sure 5/5.",
    "glossary_terms": [
      {
        "term_hi": "औपचारिक पत्र",
        "term_en": "Formal Letter / Application",
        "pronunciation_hi": "औ-प-चा-रिक पत्र",
        "definition_hi": "प्रधानाध्यापक, नगर निगम, संपादक या अधिकारी को लिखा जाने वाला नियमबद्ध पत्र (जिसमें \"विषय\" अनिवार्य है)।",
        "definition_en": "Official application or letter with mandatory Subject line and formal tone."
      },
      {
        "term_hi": "संवाद लेखन",
        "term_en": "Dialogue Writing",
        "pronunciation_hi": "सं-वाद ले-खन",
        "definition_hi": "दो व्यक्तियों के बीच किसी समसामयिक विषय पर स्वाभाविक, संक्षिप्त व रोचक बातचीत का लिखित रूप।",
        "definition_en": "Written natural conversation between two speakers on a given topic."
      }
    ],
    "quick_check": {
      "q_hi": "औपचारिक और अनौपचारिक पत्र के प्रारूप में सबसे बड़ा अंतर क्या है?",
      "q_en": "What is the biggest structural difference between formal and informal Hindi letters?",
      "answer_hi": "औपचारिक पत्र में **\"सेवा में\"** तथा **\"विषय\"** लिखना अनिवार्य होता है, जबकि अनौपचारिक पत्र में \"विषय\" नहीं लिखा जाता।",
      "answer_en": "Formal letters require **\"Seva Mein\"** and a **\"Vishay (Subject)\"** line; informal letters omit the Subject line."
    }
  },
  {
    "id": "hin14-sec4",
    "order": 4,
    "heading_hi": "4. सप्रसंग व्याख्या (5 अंक) एवं 2-अंकीय लघु उत्तरीय लेखन कला",
    "heading_en": "4. Mastering 5-Mark Contextual Explanation & 2-Mark Short Answers",
    "analogy_hi": "सप्रसंग व्याख्या का उत्तर एक 3-मंज़िला मकान की तरह है — **पहली मंज़िल (प्रसंग)**: पुस्तक, पाठ और लेखक/कवि का नाम; **दूसरी मंज़िल (व्याख्या)**: पंक्ति का सरल, गहरा भावार्थ; **तीसरी मंज़िल (विशेष)**: भाषा, रस, अलंकार या संदेश। जो छात्र ये तीनों लिखता है उसे 5 में से 5 अंक मिलना तय है!",
    "analogy_en": "Build every 5-mark contextual explanation like a three-storey house: **1. Reference (Prasang)** naming textbook, chapter, and author; **2. Explanation (Vyakhya)** unpacking the meaning clearly; **3. Craft (Vishesh)** noting style, Rasa, and figures of speech.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "सप्रसंग व्याख्या (5M) और लघु उत्तरीय (2M) — परीक्षक अंक-विभाजन सूत्र",
      "title_en": "Examiner Marking Breakdown for 5M Explanation & 2M Short Answers",
      "headers_hi": [
        "उत्तर का अंग",
        "क्या अवश्य लिखें",
        "अंक भार"
      ],
      "headers_en": [
        "Answer Component",
        "Must-Include Content",
        "Mark Weight"
      ],
      "rows": [
        {
          "cells_hi": [
            "5M भाग 1: प्रसंग (Reference)",
            "पुस्तक (गोधूलि भाग-2), पाठ का नाम, कवि/लेखक का नाम व संदर्भ",
            "1 अंक"
          ],
          "cells_en": [
            "5M Part 1: Reference",
            "Textbook, chapter title, poet/author & context",
            "1 Mark"
          ]
        },
        {
          "cells_hi": [
            "5M भाग 2: सरल व सविस्तार व्याख्या",
            "प्रत्येक शब्द व प्रतीक का स्पष्ट भावार्थ (80–90 शब्द)",
            "3 अंक"
          ],
          "cells_en": [
            "5M Part 2: Detailed Explanation",
            "Clear unpacking of symbols and meaning (80–90 words)",
            "3 Marks"
          ]
        },
        {
          "cells_hi": [
            "5M भाग 3: विशेष / काव्य-सौंदर्य",
            "भाषा (ब्रज/खड़ी बोली), रस, अलंकार (उपमा/रूपक/श्लेष) व संदेश",
            "1 अंक"
          ],
          "cells_en": [
            "5M Part 3: Poetic Craft",
            "Language, Rasa, figures of speech & message",
            "1 Mark"
          ]
        },
        {
          "cells_hi": [
            "2M लघु उत्तरीय उत्तर (30–50 शब्द)",
            "सीधा सटीक उत्तर + पाठ से 1 मुख्य शब्द/तथ्य (अनावश्यक भूमिका नहीं)",
            "2 अंक"
          ],
          "cells_en": [
            "2M Short Answer (30–50 words)",
            "Direct crisp answer + 1 textual keyword (no fluff)",
            "2 Marks"
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड में गद्य बनाम पद्य सप्रसंग व्याख्या की पहचान\n- **गद्य सप्रसंग व्याख्या (Ch 1–7 से):** जैसे *\"सफलता और चरितार्थता में अंतर है...\"* (नाखून क्यों बढ़ते हैं — हजारी प्रसाद द्विवेदी) या *\"जाति प्रथा श्रम विभाजन के साथ-साथ श्रमिक विभाजन का भी रूप लिए हुए है\"* (डॉ. भीमराव आंबेडकर)। यहाँ **विशेष** में *विचारात्मक गद्य शैली, तत्सम शब्दावली व मानवीय संदेश* लिखें।\n- **पद्य सप्रसंग व्याख्या (Ch 8–11 से):** जैसे *\"अति सूधो सनेह को मारग है...\"* (घनानंद) या *\"सदियों की ठंडी-बुझी राख सुगबुगा उठी...\"* (दिनकर)। यहाँ **विशेष** में *ब्रज/खड़ी बोली, छंद (सवैया/दोहा/मुक्त छंद), रस व अलंकार* अवश्य लिखें।\n- **2-अंकीय लघु उत्तरीय टिप:** 10 में से केवल **5 सबसे पक्के प्रश्न** चुनें और प्रत्येक के उत्तर में 3 से 4 शुद्ध वाक्य लिखें।",
    "concept_md_en": "### Prose vs Poetry Contextual Explanations\n- **Prose passages (Ch 1–7):** Note analytical/narrative style, diction, and social message under *Vishesh*.\n- **Poetry stanzas (Ch 8–11):** Note language (Braj / Khadi Boli), metre (*Doha / Savaiya / Free Verse*), Rasa, and Alankara under *Vishesh*.\n- **Short Q&A (Q5):** Select your strongest 5 out of 10 and write crisp 3–4 sentence answers.",
    "exam_tip_hi": "यदि प्रश्न 6 में \"सप्रसंग व्याख्या\" और \"दीर्घ समीक्षा/चरित्र-चित्रण\" दोनों का विकल्प हो, तो जिस पाठ के कवि/पात्र आपको 100% याद हों वही चुनें और उपशीर्षक बनाकर लिखें!",
    "exam_tip_en": "In Q6, pick whichever option (contextual explanation or character sketch) you recall with 100% textual accuracy and use clear subheadings.",
    "glossary_terms": [
      {
        "term_hi": "सप्रसंग व्याख्या",
        "term_en": "Contextual Explanation",
        "pronunciation_hi": "स-प्र-संग व्-या-ख्या",
        "definition_hi": "किसी गद्यांश या काव्यांश का पाठ-लेखक के संदर्भ (प्रसंग) सहित विस्तृत भावार्थ व सौंदर्य-विश्लेषण।",
        "definition_en": "Explanation of an excerpt with full textual reference and stylistic appreciation."
      },
      {
        "term_hi": "काव्य-सौंदर्य (विशेष)",
        "term_en": "Poetic Beauty (Vishesh)",
        "pronunciation_hi": "काव्-य सौं-दर्य",
        "definition_hi": "व्याख्या के अंत में भाषा, छंद, रस, अलंकार और केंद्रीय भाव की 2-पंक्ति कलात्मक टिप्पणी।",
        "definition_en": "Concluding 2-line note on language, metre, Rasa, and figures of speech."
      }
    ],
    "quick_check": {
      "q_hi": "5-अंकीय सप्रसंग व्याख्या के तीन अनिवार्य चरण कौन-से हैं?",
      "q_en": "What are the three mandatory parts of a 5-mark contextual explanation?",
      "answer_hi": "1. **प्रसंग** (पुस्तक, पाठ व लेखक/कवि), 2. **सरल व्याख्या**, तथा 3. **विशेष (काव्य/गद्य सौंदर्य)**।",
      "answer_en": "1. **Reference (Prasang)**, 2. **Explanation (Vyakhya)**, and 3. **Craft/Special Note (Vishesh)**."
    }
  },
  {
    "id": "hin14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. हल किया गया अभ्यास सेट: अपठित गद्यांश, औपचारिक पत्र एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Solved Practice Set: Passage, Formal Letter & Explanation",
    "analogy_hi": "आइए बोर्ड परीक्षा के असली पेपर की तरह एक **अपठित गद्यांश**, एक **औपचारिक आवेदन-पत्र** और एक **संवाद** को मॉडल उत्तर सहित हल करके देखें ताकि परीक्षा हॉल में कलम बिना रुके चले!",
    "analogy_en": "Walk through a realistic BSEB practice set — an unseen passage, formal application, and model dialogue — so your exam writing flows effortlessly.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हल किया गया रचना अभ्यास सेट (बोर्ड परीक्षा मानक)",
      "title_en": "Solved BSEB Composition Practice Set",
      "headers_hi": [
        "रचना कार्य",
        "बोर्ड अभ्यास प्रश्न",
        "पूर्ण-अंक मॉडल समाधान मुख्य बिंदु"
      ],
      "headers_en": [
        "Writing Task",
        "Board Prompt",
        "Full-Marks Model Solution Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "अपठित गद्यांश (10M)",
            "गद्यांश: \"स्वाध्याय (स्वयं अध्ययन) विद्यार्थी की सबसे बड़ी शक्ति है। जो छात्र प्रतिदिन एकाग्रता से पुस्तकों का अध्ययन करता है, उसके भीतर आत्मविश्वास और मौलिक चिंतन विकसित होता है।\" — उपयुक्त शीर्षक व मुख्य प्रश्न",
            "शीर्षक: \"स्वाध्याय का महत्व\" | सबसे बड़ी शक्ति = स्वाध्याय | लाभ = आत्मविश्वास व मौलिक चिंतन का विकास।"
          ],
          "cells_en": [
            "Unseen Passage (10M)",
            "Short passage on the power of self-study (Swadhyaya)",
            "Title: Importance of Self-Study | Benefits: self-confidence and original thinking."
          ]
        },
        {
          "cells_hi": [
            "औपचारिक पत्र (5M)",
            "प्रधानाध्यापक को निर्धन छात्र कोष से आर्थिक सहायता / शुल्क माफी हेतु आवेदन-पत्र लिखें।",
            "सेवा में -> प्रधानाध्यापक -> विषय: शुल्क माफी हेतु आवेदन -> महाशय, पिता की सीमित आय व कक्षा 10 में प्रथम स्थान का उल्लेख -> विनम्र प्रार्थना -> आपका आज्ञाकारी शिष्य (क, ख, ग)।"
          ],
          "cells_en": [
            "Formal Letter (5M)",
            "Application to Principal for fee concession from Poor Boys Fund",
            "Left-aligned receiver, crisp subject, polite financial & academic reason, respectful sign-off."
          ]
        },
        {
          "cells_hi": [
            "अनौपचारिक पत्र (5M)",
            "पिताजी को मैट्रिक बोर्ड परीक्षा की तैयारी बताते हुए व पुस्तक खरीदने हेतु रुपये मँगवाने के लिए पत्र लिखें।",
            "परीक्षा भवन व दिनांक (दाएँ) -> पूज्य पिताजी, सादर चरण-स्पर्श -> सभी विषयों की तैयारी का विवरण -> नई मॉडल सेट पुस्तक हेतु राशि अनुरोध -> आपका आज्ञाकारी पुत्र (क, ख, ग)।"
          ],
          "cells_en": [
            "Informal Letter (5M)",
            "Letter to father detailing board preparation and requesting money for books",
            "Pariksha Bhavan + date, warm greeting, study update, polite request, affectionate closing."
          ]
        },
        {
          "cells_hi": [
            "संवाद लेखन (5M)",
            "मोबाइल फोन के सदुपयोग और दुरुपयोग पर दो मित्रों (रवि और सुमित) के बीच संवाद लिखें।",
            "रवि व सुमित के 8 छोटे स्वाभाविक संवाद: ऑनलाइन पढ़ाई के लाभ बनाम समय बर्बादी व आँखों पर असर, अंत में सीमित सदुपयोग का संकल्प।"
          ],
          "cells_en": [
            "Dialogue (5M)",
            "Dialogue between Ravi and Sumit on proper use vs misuse of mobile phones",
            "8 balanced natural exchanges weighing online learning vs screen addiction, ending with a balanced pledge."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल औपचारिक आवेदन-पत्र (5/5 अंक पूर्ण प्रारूप)\n> **सेवा में,**\n> श्रीमान प्रधानाध्यापक महोदय,\n> उत्क्रमित उच्च माध्यमिक विद्यालय, कपरपुरा (बिहार)।\n>\n> **विषय:** विद्यालय पुस्तकालय में हिंदी व्याकरण व संदर्भ पुस्तकें उपलब्ध कराने हेतु आवेदन।\n>\n> **महाशय,**\n> सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 10 का नियमित विद्यार्थी हूँ। आगामी बिहार बोर्ड वार्षिक परीक्षा की तैयारी हेतु हम सभी छात्रों को हिंदी व्याकरण, गोधूलि एवं वर्णिका की अतिरिक्त संदर्भ पुस्तकों की आवश्यकता है। वर्तमान में पुस्तकालय में इनकी प्रतियाँ सीमित हैं।\n>\n> अतः श्रीमान से विनम्र प्रार्थना है कि विद्यालय पुस्तकालय में उपयोगी हिंदी संदर्भ पुस्तकें उपलब्ध कराने की कृपा करें। इसके लिए हम सभी विद्यार्थी आपके सदा आभारी रहेंगे।\n>\n> सधन्यवाद!\n> **दिनांक:** 15 जनवरी 2026\n> **आपका आज्ञाकारी छात्र,**\n> नाम: क, ख, ग | कक्षा: दशम | क्रमांक: 12",
    "concept_md_en": "### Full 5/5 Formal Application Model\nIncludes exact left-aligned header (*Seva Mein*), crisp 1-line Subject (*Vishay*), respectful salutation (*Mahashay*), 2 focused paragraphs stating need and polite request, thank-you line, date, and placeholder exam identity (*Ka, Kha, Ga*).",
    "exam_tip_hi": "अपठित गद्यांश के शीर्षक वाले प्रश्न में कभी भी पूरा वाक्य न लिखें — **2 से 4 शब्दों का सटीक शीर्षक** (जैसे *\"समय का सदुपयोग\"*, *\"परिश्रम का महत्व\"*) ही पूरे 2/2 अंक दिलाता है!",
    "exam_tip_en": "Keep unseen passage titles crisp (**2–4 words** like *\"Importance of Time\"*), never a full sentence!",
    "glossary_terms": [
      {
        "term_hi": "सविनय निवेदन",
        "term_en": "Humble Submission",
        "pronunciation_hi": "स-वि-नय नि-वे-दन",
        "definition_hi": "औपचारिक आवेदन-पत्र के प्रथम अनुच्छेद का मानक विनम्र प्रारंभिक वाक्यांश।",
        "definition_en": "Standard polite opening phrase of Hindi formal applications."
      },
      {
        "term_hi": "भवदीय / आज्ञाकारी",
        "term_en": "Yours Faithfully / Obediently",
        "pronunciation_hi": "भ-व-दीय / आ-ज्ञा-का-री",
        "definition_hi": "अधिकारी को पत्र के अंत में \"भवदीय\" तथा प्रधानाध्यापक को पत्र के अंत में \"आपका आज्ञाकारी छात्र/छात्रा\" लिखा जाता है।",
        "definition_en": "Standard Hindi sign-offs: Bhavadiya for officials, Agyakari Chhatra for principals."
      }
    ],
    "quick_check": {
      "q_hi": "प्रधानाध्यापक को लिखे आवेदन के अंत में क्या लिखना सर्वाधिक उपयुक्त है?",
      "q_en": "What is the most appropriate closing phrase for an application to a school Principal?",
      "answer_hi": "**\"आपका आज्ञाकारी छात्र / आपकी आज्ञाकारी छात्रा\"** (और अधिकारी/संपादक को *\"भवदीय / भवदीया\"*)।",
      "answer_en": "**\"Aapka Agyakari Chhatra/Chhatra\"** (and *\"Bhavadiya\"* for civic officials)."
    }
  },
  {
    "id": "hin14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. BSEB PYQ 2018–2025 रचना मास्टर बैंक एवं संपूर्ण पाठ्यक्रम पुनरीक्षण",
    "heading_en": "6. BSEB PYQ 2018–2025 Composition Master Bank & Final Revision",
    "analogy_hi": "पिछले 8 वर्षों (2018–2025) के बिहार बोर्ड पेपर में निबंध, पत्र और संवाद के विषय बार-बार दोहराए गए हैं। नीचे दिया गया मास्टर बैंक तैयार कर लेने के बाद खंड-ब में कोई भी प्रश्न नया नहीं लगेगा!",
    "analogy_en": "BSEB essay, letter, and dialogue prompts repeat remarkably consistent themes across 2018–2025. Prepare this master PYQ bank to walk into the exam hall completely ready.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB हिंदी रचना PYQ (2018–2025) — सर्वाधिक पुनरावृत्त विषय",
      "title_en": "Most Repeated BSEB Hindi Writing PYQs (2018–2025)",
      "headers_hi": [
        "खंड-ब प्रश्न प्रकार",
        "बार-बार पूछे गए बोर्ड विषय (2018–2025)",
        "अंक-प्राप्ति कुंजी"
      ],
      "headers_en": [
        "Subjective Category",
        "Most Repeated Prompts (2018–2025)",
        "Scoring Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "निबंध लेखन (10M)",
            "छात्र व अनुशासन (2019, 2022, 2024); पर्यावरण/वृक्षारोपण (2020, 2023, 2025)",
            "5 संकेत-बिंदु + 1 सूक्ति + 250–300 शब्द"
          ],
          "cells_en": [
            "Essay Writing (10M)",
            "Student & Discipline; Environment & Tree Plantation",
            "All 5 prompt headings + 1 quote + 250–300 words"
          ]
        },
        {
          "cells_hi": [
            "निबंध लेखन (10M)",
            "बिहार में बाढ़ की समस्या (2018, 2021, 2024); नारी शिक्षा / बेरोजगारी (2020, 2023)",
            "बिहार की कोसी-गंडक बाढ़ व समाधान का सटीक उल्लेख"
          ],
          "cells_en": [
            "Essay Writing (10M)",
            "Floods in Bihar; Women Education / Unemployment",
            "Include Bihar-specific context & practical remedies"
          ]
        },
        {
          "cells_hi": [
            "औपचारिक पत्र (5M)",
            "प्रधानाध्यापक को शुल्क माफी, स्थानांतरण प्रमाण-पत्र (TC) या अवकाश हेतु आवेदन (2019–2025)",
            "बाएँ किनारे प्रारूप + स्पष्ट 1-पंक्ति विषय"
          ],
          "cells_en": [
            "Formal Letter (5M)",
            "Fee concession, Transfer Certificate (TC) or Sick Leave",
            "Left-aligned format + crisp 1-line Subject"
          ]
        },
        {
          "cells_hi": [
            "अनौपचारिक पत्र (5M)",
            "पिताजी से पुस्तक खरीदने हेतु रुपये मँगवाना; मित्र को परीक्षा तैयारी बताना (2020–2025)",
            "परीक्षा भवन + सादर चरण-स्पर्श + संक्षिप्त 2 अनुच्छेद"
          ],
          "cells_en": [
            "Informal Letter (5M)",
            "Requesting book money from father; board prep letter to friend",
            "Pariksha Bhavan + warm greeting + 2 crisp paragraphs"
          ]
        },
        {
          "cells_hi": [
            "संवाद लेखन (5M)",
            "महँगाई पर दो गृहिणियाँ; मोबाइल/परीक्षा तैयारी पर दो मित्र; डॉक्टर-रोगी (2021–2025)",
            "8–10 सजीव संवाद + शुद्ध विराम चिह्न + सकारात्मक अंत"
          ],
          "cells_en": [
            "Dialogue (5M)",
            "Inflation; exam prep/mobile between friends; doctor-patient",
            "8–10 crisp turns + clean punctuation + clear conclusion"
          ]
        },
        {
          "cells_hi": [
            "दीर्घ सप्रसंग व्याख्या (5M)",
            "गोधूलि के प्रमुख पद (नानक, रसखान, घनानंद, दिनकर, कुँवर नारायण) व गद्य पंक्तियाँ",
            "प्रसंग (1M) + सरल भावार्थ (3M) + विशेष (1M)"
          ],
          "cells_en": [
            "5M Explanation",
            "Core Godhuli stanzas & prose excerpts",
            "Reference (1M) + Meaning (3M) + Poetic Craft (1M)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा से 1 रात पहले 10-मिनट अंतिम चेकलिस्ट\n1. **गोधूलि गद्य व पद्य के सभी 24 पाठों के लेखक/कवि + विधा/संग्रह** एक बार दोहराएँ।\n2. **वर्णिका के 5 पाठों का कोड (क-ओ-गु-त-रा)** — भाषा, लेखक, अनुवादक व मुख्य पात्र देखें।\n3. **व्याकरण के 5 अचूक क्षेत्र:** उच्चारण स्थान, संधि, समास, कारक (अपादान बनाम करण) और लिंग (दही, मोती, आत्मा)।\n4. **रचना अभ्यास:** एक औपचारिक आवेदन-पत्र का प्रारूप और दो निबंधों के 5-5 संकेत-बिंदु मन में दोहरा लें।\n5. **आत्मविश्वास:** शांत मन, साफ लिखावट और सही समय-नियोजन से **90+ अंक** आपके हाथ में हैं!",
    "concept_md_en": "### 10-Minute Night-Before-Exam Checklist\n1. Scan all 24 *Godhuli* prose/poetry authors, genres, and source collections.\n2. Review the 5 *Varnika* stories (Ka-O-Gu-Ta-Ra language/translator map).\n3. Refresh top 5 grammar zones: phonetics, Sandhi, Samas, Karak, and gender exceptions.\n4. Visualize the formal letter format and 5 essay subheadings.\n5. Stay calm, write legibly, and manage all 195 minutes steadily for 90+!",
    "exam_tip_hi": "बोर्ड कॉपी में हर नए प्रश्न के ऊपर बीच में स्पष्ट लिखें — **\"प्रश्न संख्या 3 का उत्तर\"** और प्रश्नपत्र का क्रमांक कदापि न बदलें।",
    "exam_tip_en": "Write clear centred question headings (*Answer to Question 3*) and strictly preserve exact question numbers from the paper.",
    "glossary_terms": [
      {
        "term_hi": "परीक्षा भवन",
        "term_en": "Examination Hall",
        "pronunciation_hi": "प-री-क्षा भ-वन",
        "definition_hi": "बोर्ड परीक्षा में अनौपचारिक पत्र के ऊपर प्रेषक के पते के स्थान पर लिखा जाने वाला मानक शब्द।",
        "definition_en": "Standard placeholder address written atop informal letters in board exams."
      },
      {
        "term_hi": "विराम चिह्न",
        "term_en": "Punctuation Marks",
        "pronunciation_hi": "वि-राम चिह्न",
        "definition_hi": "वाक्य में ठहराव व भाव स्पष्ट करने वाले चिह्न (पूर्ण विराम ।, अल्प विराम , प्रश्नवाचक ?, विस्मयादिबोधक !)।",
        "definition_en": "Marks clarifying pauses and tone in Hindi writing (purn viram, comma, question mark)."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 हिंदी के 100 अंकों के प्रश्नपत्र में खंड-अ और खंड-ब का अंक विभाजन क्या है?",
      "q_en": "What is the mark split between Section A and Section B in the 100-mark BSEB Hindi paper?",
      "answer_hi": "खंड-अ = **50 अंक** (100 में से 50 OMR MCQ) और खंड-ब = **50 अंक** (गद्यांश 20 + निबंध 10 + पत्र/संवाद 5 + लघु 10 + दीर्घ 5)।",
      "answer_en": "Section A = **50 marks** (50 of 100 MCQs) + Section B = **50 marks** (20+10+5+10+5)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "100-अंक विभाजन",
      "fact_hi": "OMR 50 + अपठित गद्यांश 20 + निबंध 10 + पत्र/संवाद 5 + लघु उत्तरीय 10 + दीर्घ/व्याख्या 5 = 100 अंक।",
      "fact_en": "OMR 50 + Passages 20 + Essay 10 + Letter/Dialogue 5 + Short 10 + Long 5 = 100 Marks."
    },
    {
      "tag": "OMR नियम",
      "fact_hi": "100 में से केवल प्रथम 50 भरे हुए गोलों की ही जाँच होती है; कभी 50 से अधिक गोले न भरें।",
      "fact_en": "Only the first 50 marked bubbles out of 100 are evaluated — fill strictly 50."
    },
    {
      "tag": "निबंध व पत्र",
      "fact_hi": "निबंध = 250–300 शब्द (सभी 5 संकेत-बिंदु); औपचारिक पत्र = सेवा में + विषय + महाशय + आज्ञाकारी छात्र।",
      "fact_en": "Essay = 250–300 words across 5 subheadings; Formal letter requires Subject line."
    },
    {
      "tag": "व्याख्या सूत्र",
      "fact_hi": "5-अंक व्याख्या = प्रसंग (1M) + सरल भावार्थ (3M) + विशेष/काव्य-सौंदर्य (1M)।",
      "fact_en": "5M Explanation = Reference (1M) + Meaning (3M) + Poetic Craft (1M)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "औपचारिक आवेदन-पत्र में \"विषय\" छोड़ देना या अनौपचारिक पत्र में भी \"सेवा में / विषय\" लिख देना।",
      "mistake_en": "Omitting Subject in formal applications or adding it wrongly to personal letters.",
      "fix_hi": "औपचारिक पत्र में **विषय अनिवार्य** है; पिता/मित्र को अनौपचारिक पत्र में **विषय नहीं** लिखा जाता।",
      "fix_en": "Formal letter -> mandatory Subject line; Informal letter -> NO Subject line."
    },
    {
      "mistake_hi": "अपठित गद्यांश के उत्तर में पूरा अनुच्छेद ज्यों-का-त्यों उतार देना और शीर्षक को लंबे वाक्य में लिखना।",
      "mistake_en": "Copying whole paragraphs verbatim in passage answers or writing sentence-long titles.",
      "fix_hi": "प्रत्येक उत्तर 1–2 सटीक शुद्ध वाक्यों में लिखें और शीर्षक केवल **2–4 शब्दों** का रखें।",
      "fix_en": "Write crisp 1–2 sentence answers and keep the title strictly **2–4 words**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अपठित गद्यांश (20 अंक — शीर्षक व संक्षिप्त प्रश्नोत्तर)",
      "topic_en": "Unseen Passages (20M — crisp title & comprehension)",
      "years": [
        "2019",
        "2020",
        "2021",
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 20
    },
    {
      "topic_hi": "संकेत-बिंदु निबंध (पर्यावरण, अनुशासन, बिहार बाढ़, नारी शिक्षा)",
      "topic_en": "Guided Essays (Environment, Discipline, Bihar Floods, Women Education)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "औपचारिक आवेदन-पत्र, पारिवारिक पत्र व संवाद लेखन",
      "topic_en": "Formal Applications, Informal Letters & Dialogues",
      "years": [
        "2019",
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
  'bseb-10-mil-hi-ch14',
  3,
  'छात्र 100-अंकीय BSEB हिंदी ब्लूप्रिंट, अपठित गद्यांश की सटीक तकनीक, 5-बिंदु निबंध लेखन, औपचारिक-अनौपचारिक पत्र, संवाद लेखन और 5-अंकीय सप्रसंग व्याख्या में दक्ष हो सकेंगे।',
  'Students will master the 100-mark BSEB Hindi blueprint, unseen passages, guided essays, letters, dialogues, and contextual explanations.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "100-अंक ब्लूप्रिंट परिचय व अपठित गद्यांश (20 अंक) प्रत्यक्ष अभ्यास",
    "phase_en": "100-Mark Blueprint & Live Unseen Passage Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर 100 अंकों का पूरा विभाजन (50 + 20 + 10 + 5 + 10 + 5) लिखें। एक छोटा अपठित गद्यांश पढ़कर पहले प्रश्न पढ़ने और 2–4 शब्दों में शीर्षक चुनने की कला सिखाएँ।",
    "teacher_action_en": "Present the full 100-mark split on the board and model the question-first strategy on a live passage.",
    "student_check_hi": "छात्रों से उस गद्यांश का 3-शब्दों का उपयुक्त शीर्षक कॉपी पर लिखवाएँ।",
    "student_check_en": "Have students propose a crisp 3-word title for the practice passage."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "संकेत-बिंदु निबंध (10 अंक) एवं औपचारिक-अनौपचारिक पत्र प्रारूप (5 अंक)",
    "phase_en": "Guided Essay Structure (10M) & Letter Formats (5M)",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"पर्यावरण संरक्षण\" के 5 संकेत-बिंदु लिखकर प्रत्येक पर 3–4 वाक्य बनवाएँ। बाएँ हिस्से पर औपचारिक आवेदन-पत्र और दाएँ हिस्से पर पिताजी को पत्र का प्रारूप तुलनात्मक रूप से दिखाएँ।",
    "teacher_action_en": "Build a 5-heading essay outline together, then draw formal vs informal letter formats side by side.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"किस पत्र में विषय लिखा जाता है और किसमें नहीं?\"",
    "student_check_en": "Check which letter format requires a Subject line and which omits it."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "संवाद लेखन, 5-अंकीय सप्रसंग व्याख्या एवं समय-प्रबंधन अभ्यास",
    "phase_en": "Dialogue Writing, 5M Explanation & Time-Management Drill",
    "teacher_action_hi": "दो छात्रों को खड़ा करके परीक्षा तैयारी पर 6 पंक्तियों का लाइव संवाद बुलवाएँ और उसे शुद्ध विराम चिह्नों सहित बोर्ड पर लिखें। फिर 3-चरणीय सप्रसंग व्याख्या (प्रसंग+व्याख्या+विशेष) का अभ्यास कराएँ।",
    "teacher_action_en": "Have two students role-play a 6-line dialogue and transcribe it with proper punctuation; conclude with 3-step explanation practice.",
    "student_check_hi": "प्रत्येक छात्र से 3 घंटे 15 मिनट की समय-तालिका अपनी कॉपी के पहले पन्ने पर लिखवाएँ।",
    "student_check_en": "Have every student record the 195-minute exam time plan on page 1 of their revision notebook."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 100-अंक BSEB हिंदी मास्टर ब्लूप्रिंट",
    "heading_en": "Blackboard 100-Mark BSEB Hindi Blueprint",
    "points_hi": [
      "खंड-अ (50 अंक): 100 में से केवल 50 OMR MCQ (45 मिनट)",
      "खंड-ब (50 अंक): गद्यांश 20 + निबंध 10 + पत्र/संवाद 5 + लघु 10 + दीर्घ 5 = 50 अंक",
      "पत्र प्रारूप: औपचारिक -> सेवा में + विषय + महाशय + आज्ञाकारी छात्र | अनौपचारिक -> परीक्षा भवन + प्रणाम",
      "5M व्याख्या सूत्र = प्रसंग (1M) + सरल भावार्थ (3M) + विशेष/सौंदर्य (1M)"
    ],
    "points_en": [
      "Section A (50M): Strictly 50 of 100 OMR MCQs (45 mins)",
      "Section B (50M): Passages 20 + Essay 10 + Letter/Dialogue 5 + Short 10 + Long 5",
      "Letters: Formal requires Subject line; Informal uses Pariksha Bhavan without Subject",
      "5M Explanation = Reference (1M) + Meaning (3M) + Craft (1M)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "लाइव कक्षा संवाद मंच (5-मिनट युगल अभ्यास)",
    "title_en": "Live Classroom Dialogue Stage (5-Min Pair Activity)",
    "materials_hi": "केवल चॉक और 3 विषय (मोबाइल, स्वच्छता, परीक्षा तैयारी)",
    "materials_en": "Chalkboard listing 3 everyday topics",
    "steps_hi": "दो-दो छात्रों की जोड़ी 4-4 वाक्य का स्वाभाविक संवाद बोले; शेष कक्षा शुद्ध हिंदी व उचित विराम-चिह्नों की सराहना करे।",
    "steps_en": "Student pairs perform a quick 4-turn dialogue on a chosen topic while peers note clarity and natural Hindi tone."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रधानाध्यापक को 2 दिनों के अवकाश हेतु औपचारिक आवेदन-पत्र स्वच्छ प्रारूप में लिखें।",
    "task_en": "Write a neatly formatted formal application to the Principal for 2 days of sick leave."
  },
  {
    "level": "BOARD",
    "task_hi": "\"विद्यार्थी जीवन और अनुशासन\" अथवा \"पर्यावरण संरक्षण\" पर 5 संकेत-बिंदुओं सहित 250–300 शब्दों का निबंध लिखें।",
    "task_en": "Write a 250–300 word guided essay on Student Discipline or Environment using 5 subheadings."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "गोधूलि काव्य खण्ड के किसी एक महत्वपूर्ण पद की 3-चरणीय (प्रसंग + व्याख्या + विशेष) 5-अंकीय व्याख्या और 1 संवाद तैयार करें।",
    "task_en": "Write one full 5-mark contextual explanation from Godhuli plus one 8-line model dialogue."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र OMR शीट में 50 से अधिक (60–70) गोले भर देते हैं यह सोचकर कि सबसे सही 50 चुने जाएँगे।",
    "misconception_en": "Students mark 60–70 OMR bubbles assuming the best 50 will be counted.",
    "correction_hi": "कठोर नियम स्पष्ट करें: बोर्ड स्कैनर केवल **प्रथम 50 भरे हुए गोलों** को ही गिनता है, इसलिए हमेशा गिनकर ठीक 50 गोले भरें!",
    "correction_en": "Emphasize: scanners evaluate strictly the **first 50 marked responses**, so count carefully and fill exactly 50."
  },
  {
    "misconception_hi": "छात्र बोर्ड परीक्षा के पत्र में अपना असली नाम, रोल नंबर और गाँव का पता लिख देते हैं।",
    "misconception_en": "Students write their real personal name and home address inside exam letters.",
    "correction_hi": "सिखाएँ कि बोर्ड नियमों के अनुसार सदैव **\"परीक्षा भवन\"** और नाम के स्थान पर **\"क, ख, ग\"** या **\"अ, ब, स\"** लिखें।",
    "correction_en": "Always write **\"Pariksha Bhavan\"** and placeholder initials like **\"Ka, Kha, Ga\"**."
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
    '10000017-0014-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', '100-अंक ब्लूप्रिंट फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'BSEB कक्षा 10 हिंदी (कोड 101) के 100 अंकों का संपूर्ण प्रश्न-वार विभाजन क्या है?',
    'What is the complete 100-mark question-by-question split for BSEB Class 10 Hindi (Code 101)?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "BSEB कक्षा 10 हिंदी (100 अंक) — खंड-अ और खंड-ब के सभी 6 हिस्सों के अंक बताएँ।",
  "front_en": "List the exact marks for Section A and all 5 parts of Section B.",
  "back_hi": "खंड-अ: 50 OMR MCQ (100 में से 50) · खंड-ब: अपठित गद्यांश = 20 अंक (10+10), निबंध = 10 अंक, पत्र/संवाद = 5 अंक, लघु उत्तरीय = 10 अंक (5×2), दीर्घ/व्याख्या = 5 अंक -> कुल 100 अंक।",
  "back_en": "Sec A: 50 OMR · Sec B: Passages 20 + Essay 10 + Letter/Dialogue 5 + Short 10 + Long 5 = 100 Marks.",
  "pronunciation_hi": "50 + 20 + 10 + 5 + 10 + 5 = 100 अंक",
  "mnemonic_hi": "रचना शक्ति = 20 (गद्यांश) + 10 (निबंध) + 5 (पत्र/संवाद) = 35 पक्के अंक!",
  "mnemonic_en": "Pure writing skills = 20 + 10 + 5 = 35 guaranteed marks!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'पत्र व व्याख्या प्रारूप फ्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'औपचारिक पत्र और 5-अंकीय सप्रसंग व्याख्या के अनिवार्य अंग कौन-से हैं?',
    'What are the mandatory parts of a formal letter and a 5-mark contextual explanation?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "औपचारिक आवेदन-पत्र के 5 अंग तथा सप्रसंग व्याख्या के 3 अंग बताएँ।",
  "front_en": "List the 5 parts of a formal letter and 3 parts of a 5M explanation.",
  "back_hi": "औपचारिक पत्र: 1. सेवा में व पद/पता, 2. स्पष्ट विषय, 3. महाशय (संबोधन), 4. मुख्य निवेदन, 5. दिनांक व आपका आज्ञाकारी छात्र · सप्रसंग व्याख्या: 1. प्रसंग (1M), 2. सरल व्याख्या (3M), 3. विशेष/सौंदर्य (1M)।",
  "back_en": "Formal letter: Receiver, Subject, Salutation, Body, Date/Sign-off · Explanation: Reference (1M), Meaning (3M), Poetic Craft (1M).",
  "pronunciation_hi": "प्र-संग · व्-या-ख्या · वि-शेष",
  "mnemonic_hi": "व्याख्या का 1-3-1 नियम: प्रसंग (1) + व्याख्या (3) + विशेष (1) = 5/5 अंक!",
  "mnemonic_en": "1-3-1 rule for 5M Explanation: Reference + Meaning + Craft!"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'अंक विभाजन व प्रारूप मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2025',
    'स्तंभ A के प्रश्न-प्रकार को स्तंभ B के सही BSEB अंक/मानक से मिलाएँ:',
    'Match each BSEB Section B item in Column A with its exact mark weight/format in Column B:',
    NULL, NULL,
    'अपठित गद्यांश, निबंध, पत्र/संवाद और लघु उत्तरीय के निर्धारित अंकों से मिलाएँ।', 'Pair each Subjective component to its exact marks and word/format rule.',
    'अपठित गद्यांश = 20 अंक; निबंध = 10 अंक (250–300 शब्द); पत्र/संवाद = 5 अंक; लघु उत्तरीय = 10 अंक (5×2)।', 'All four Section B components match their official BSEB weights.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "खंड-ब के प्रश्नों को उनके सटीक अंक व मानक से मिलाएँ",
  "instruction_en": "Match Section B tasks with exact BSEB marks and standards",
  "pairs": [
    {
      "id": "h14-m1",
      "left_hi": "अपठित गद्यांश (2 गद्यांश)",
      "left_en": "Unseen Passages (2 passages)",
      "right_hi": "20 अंक (प्रत्येक में 5 × 2 अंक)",
      "right_en": "20 Marks (5 Qs x 2M each)"
    },
    {
      "id": "h14-m2",
      "left_hi": "संकेत-बिंदु निबंध लेखन",
      "left_en": "Guided Essay Writing",
      "right_hi": "10 अंक (250–300 शब्द)",
      "right_en": "10 Marks (250–300 words)"
    },
    {
      "id": "h14-m3",
      "left_hi": "पत्र अथवा संवाद लेखन",
      "left_en": "Letter or Dialogue Writing",
      "right_hi": "5 अंक (मानक प्रारूप अनिवार्य)",
      "right_en": "5 Marks (Standard format)"
    },
    {
      "id": "h14-m4",
      "left_hi": "पाठ्यपुस्तक लघु उत्तरीय",
      "left_en": "Textbook Short Answers",
      "right_hi": "10 अंक (10 में से 5 × 2 अंक)",
      "right_en": "10 Marks (Any 5 of 10 x 2M)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'आवेदन-पत्र मानक वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'औपचारिक आवेदन-पत्र का शुद्ध प्रारंभिक वाक्य सही क्रम में सजाएँ:',
    'Assemble the standard opening sentence of a Hindi formal school application:',
    NULL, NULL,
    '"सविनय निवेदन है कि" के बाद "मैं कक्षा दस का नियमित छात्र हूँ" रखें।', 'Start with "सविनय निवेदन है कि", followed by "मैं कक्षा दस का नियमित छात्र हूँ".',
    'सही वाक्य: "सविनय निवेदन है कि मैं कक्षा दस का नियमित छात्र हूँ" — आवेदन-पत्र का आदर्श आरंभ।', 'Exact formal opening sentence for school applications.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आवेदन-पत्र का मानक आरंभ: सविनय निवेदन है कि मैं कक्षा दस का नियमित छात्र हूँ।",
  "prompt_en": "Assemble the polite opening sentence of a formal application",
  "grammar_formula": "विनम्र आरंभ (सविनय निवेदन है कि) + कर्ता (मैं) + पूरक (कक्षा दस का नियमित छात्र) + क्रिया (हूँ)",
  "tokens": [
    "सविनय",
    "निवेदन",
    "है",
    "कि",
    "मैं",
    "कक्षा",
    "दस",
    "का",
    "नियमित",
    "छात्र",
    "हूँ"
  ],
  "distractors": [
    "आदेश",
    "तुम"
  ],
  "correct_sentence": "सविनय निवेदन है कि मैं कक्षा दस का नियमित छात्र हूँ",
  "pronunciation_hi": "स-वि-नय नि-वे-दन है कि मैं क-क्षा दस का नि-य-मित छात्र हूँ"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'सप्रसंग व्याख्या संदर्भ वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    '5-अंकीय सप्रसंग व्याख्या के "प्रसंग" का मानक वाक्य सही क्रम में सजाएँ:',
    'Build the standard reference (Prasang) sentence for a 5-mark contextual explanation:',
    NULL, NULL,
    '"प्रस्तुत पंक्तियाँ" से शुरू कर "हमारी पाठ्यपुस्तक गोधूलि भाग दो से ली गई हैं" सजाएँ।', 'Begin with "प्रस्तुत पंक्तियाँ", ending with "ली गई हैं".',
    'सही वाक्य: "प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक गोधूलि भाग दो से ली गई हैं"।', 'Exact reference opening for any Godhuli Part-2 contextual explanation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "व्याख्या का मानक प्रसंग वाक्य बनाएँ।",
  "prompt_en": "Assemble the standard contextual reference sentence",
  "grammar_formula": "कर्ता (प्रस्तुत पंक्तियाँ) + अपादान (हमारी पाठ्यपुस्तक गोधूलि भाग दो से) + क्रिया (ली गई हैं)",
  "tokens": [
    "प्रस्तुत",
    "पंक्तियाँ",
    "हमारी",
    "पाठ्यपुस्तक",
    "गोधूलि",
    "भाग",
    "दो",
    "से",
    "ली",
    "गई",
    "हैं"
  ],
  "distractors": [
    "दिया",
    "वर्णिका"
  ],
  "correct_sentence": "प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक गोधूलि भाग दो से ली गई हैं",
  "pronunciation_hi": "प्रस्-तुत पंक्-ति-याँ ह-मा-री पाठ्य-पुस्-तक गो-धू-लि भाग दो से ली ग-ई हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'औपचारिक पत्र प्रारूप प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'प्रधानाध्यापक को शुल्क माफी हेतु आवेदन-पत्र में इनमें से कौन-सा प्रारूप पूरे 5/5 अंक दिलाएगा?',
    'Which application format to the school Principal will earn full 5/5 marks in BSEB?',
    NULL, NULL,
    'बाएँ किनारे पर "सेवा में -> प्रधानाध्यापक -> स्पष्ट विषय -> महाशय -> आज्ञाकारी छात्र (क, ख, ग)" वाला प्रारूप चुनें।', 'Pick the formal structure with Receiver, explicit Subject, Mahashay, polite request, and placeholder name.',
    'औपचारिक आवेदन में सेवा में, स्पष्ट एक-पंक्ति विषय, महाशय, विनम्र कारण और "आपका आज्ञाकारी छात्र (क, ख, ग)" वाला क्रम ही पूर्ण 5/5 अंक दिलाता है।', 'A formal application requires Seva Mein, clear 1-line Subject, Mahashay, concise polite body, and placeholder student sign-off.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षक जाँच: औपचारिक आवेदन-पत्र (5 अंक)",
  "scene_title_en": "BSEB Examiner Check: Formal Application Format (5M)",
  "prompt_hi": "प्रधानाध्यापक को शुल्क माफी आवेदन के लिए सबसे सटीक प्रारूप चुनें:",
  "prompt_en": "Select the exact formal application layout deserving 5/5 marks:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "Mail",
      "label_hi": "प्रिय प्रधानाध्यापक जी, सप्रेम नमस्ते! बिना विषय लिखे सीधे अपनी परेशानी बताकर अंत में \"तुम्हारा मित्र\" लिखना।",
      "label_en": "Using friendly salutation \"Priya\", omitting Subject, and closing with \"Your friend\"."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "बाएँ किनारे पर \"सेवा में, प्रधानाध्यापक महोदय\", स्पष्ट \"विषय: शुल्क माफी हेतु आवेदन\", \"महाशय\", 2 संक्षिप्त विनम्र अनुच्छेद, दिनांक तथा \"आपका आज्ञाकारी छात्र (क, ख, ग)\"।",
      "label_en": "Left-aligned \"Seva Mein, Principal\", crisp Subject line, \"Mahashay\", 2 concise polite paragraphs, Date, and \"Yours obediently (Ka, Kha, Ga)\"."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "केवल एक लंबा 20-पंक्तियों का अनुच्छेद लिखकर अपना वास्तविक मोबाइल नंबर और घर का पूरा पता लिख देना।",
      "label_en": "Writing one unbroken 20-line paragraph with real personal phone number and home address."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "सेवा में लिखकर बिना कारण या प्रार्थना बताए केवल दो पंक्तियों में शुल्क माफ करने का आदेश देना।",
      "label_en": "Writing a 2-line commanding demand without polite request or reason."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'BSEB OMR नियम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'BSEB कक्षा 10 हिंदी के खंड-अ (OMR) में 100 वस्तुनिष्ठ प्रश्नों में से कितने प्रश्नों का उत्तर देना अनिवार्य है?',
    'In BSEB Class 10 Hindi Section A (OMR), how many out of 100 MCQs must a student answer?',
    $json$[{"key":"A","text_hi":"किन्हीं 50 प्रश्नों का","text_en":"Any 50 questions"},{"key":"B","text_hi":"सभी 100 प्रश्नों का","text_en":"All 100 questions"},{"key":"C","text_hi":"किन्हीं 40 प्रश्नों का","text_en":"Any 40 questions"},{"key":"D","text_hi":"किन्हीं 60 प्रश्नों का","text_en":"Any 60 questions"}]$json$::jsonb, 'A',
    'खंड-अ कुल 50 अंकों का होता है (प्रत्येक प्रश्न 1 अंक)।', 'Section A carries 50 marks at 1 mark per question.',
    '100 में से किन्हीं 50 प्रश्नों का उत्तर देना होता है; अधिक भरने पर केवल प्रथम 50 की ही जाँच होती है।', 'Students answer strictly any 50 out of 100 MCQs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'अपठित गद्यांश अंक MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 हिंदी के खंड-ब में दोनों अपठित गद्यांशों को मिलाकर कुल कितने अंक निर्धारित हैं?',
    'How many total marks are assigned to the two Unseen Passages in BSEB Class 10 Hindi?',
    $json$[{"key":"A","text_hi":"10 अंक","text_en":"10 Marks"},{"key":"B","text_hi":"20 अंक (10 + 10)","text_en":"20 Marks (10 + 10)"},{"key":"C","text_hi":"15 अंक","text_en":"15 Marks"},{"key":"D","text_hi":"25 अंक","text_en":"25 Marks"}]$json$::jsonb, 'B',
    '2 गद्यांश × 5 प्रश्न × 2 अंक।', '2 passages x 5 questions x 2 marks each.',
    'दो अपठित गद्यांश (क व ख) कुल 20 अंकों (10 + 10) के पूछे जाते हैं।', 'The two unseen passages carry 10 + 10 = 20 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'निबंध शब्द-सीमा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'बिहार बोर्ड कक्षा 10 हिंदी में 10-अंकीय निबंध के लिए मानक शब्द-सीमा क्या निर्धारित है?',
    'What is the prescribed word limit for the 10-mark essay in BSEB Class 10 Hindi?',
    $json$[{"key":"A","text_hi":"50–60 शब्द","text_en":"50–60 words"},{"key":"B","text_hi":"80–100 शब्द","text_en":"80–100 words"},{"key":"C","text_hi":"250–300 शब्द","text_en":"250–300 words"},{"key":"D","text_hi":"800–1000 शब्द","text_en":"800–1000 words"}]$json$::jsonb, 'C',
    'लगभग ढाई से तीन सौ शब्दों में सभी 5 संकेत-बिंदुओं का विस्तार।', 'Roughly two-and-a-half to three hundred words across 5 subheadings.',
    'BSEB प्रश्नपत्र के निर्देशानुसार 10-अंकीय निबंध 250–300 शब्दों में लिखना होता है।', 'The standard BSEB essay word limit is 250–300 words.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'औपचारिक पत्र अंग MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से किस प्रकार के पत्र में "विषय" (Subject) लिखना अनिवार्य होता है?',
    'In which type of Hindi letter is writing a "Vishay" (Subject line) mandatory?',
    $json$[{"key":"A","text_hi":"मित्र को लिखे बधाई-पत्र में","text_en":"Congratulatory letter to a friend"},{"key":"B","text_hi":"माता-पिता को लिखे व्यक्तिगत पत्र में","text_en":"Personal letter to parents"},{"key":"C","text_hi":"छोटे भाई को लिखे सलाह-पत्र में","text_en":"Advice letter to younger brother"},{"key":"D","text_hi":"प्रधानाध्यापक या अधिकारी को लिखे औपचारिक पत्र में","text_en":"Formal application to Principal or official"}]$json$::jsonb, 'D',
    'कार्यालयी व विद्यालयी पत्राचार की मुख्य पहचान।', 'Signature rule of official and school applications.',
    'औपचारिक पत्रों (प्रधानाध्यापक, संपादक, अधिकारी) में संक्षिप्त व स्पष्ट "विषय" लिखना अनिवार्य होता है।', 'Formal applications require a crisp Subject line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'अनौपचारिक पत्र पता MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'बोर्ड परीक्षा में पिताजी या मित्र को पत्र लिखते समय सबसे ऊपर प्रेषक के पते के स्थान पर क्या लिखना चाहिए?',
    'In a board exam personal letter, what should replace the sender home address at the top?',
    $json$[{"key":"A","text_hi":"परीक्षा भवन","text_en":"Pariksha Bhavan (Examination Hall)"},{"key":"B","text_hi":"अपना वास्तविक मोबाइल नंबर","text_en":"Personal phone number"},{"key":"C","text_hi":"अपना बोर्ड अनुक्रमांक","text_en":"Board roll number"},{"key":"D","text_hi":"सेवा में, महोदय","text_en":"Seva Mein, Mahoday"}]$json$::jsonb, 'A',
    'गोपनीयता बनाए रखने हेतु मानक परीक्षा स्थान का नाम।', 'Standard anonymous exam placeholder.',
    'बोर्ड परीक्षा की गोपनीयता हेतु अनौपचारिक पत्र में ऊपर "परीक्षा भवन" और नीचे नाम की जगह "क, ख, ग" लिखा जाता है।', 'Students write "Pariksha Bhavan" at the top of board-exam personal letters.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'सप्रसंग व्याख्या चरण MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '5-अंकीय "सप्रसंग व्याख्या" लिखते समय सबसे पहले अनुच्छेद ("प्रसंग") में क्या लिखा जाता है?',
    'What is written in the opening "Prasang" paragraph of a 5-mark contextual explanation?',
    $json$[{"key":"A","text_hi":"केवल कठिन शब्दों की सूची","text_en":"Only a list of hard words"},{"key":"B","text_hi":"पुस्तक, पाठ एवं कवि/लेखक का नाम व संदर्भ","text_en":"Textbook, chapter, author/poet & context"},{"key":"C","text_hi":"प्रधानाध्यापक का नाम और दिनांक","text_en":"Principal name and date"},{"key":"D","text_hi":"निबंध का उपसंहार","text_en":"Essay conclusion"}]$json$::jsonb, 'B',
    'यह अंश कहाँ से और किसके द्वारा रचित है — इसका स्पष्ट परिचय।', 'Identifies exactly where the excerpt comes from and who wrote it.',
    'प्रसंग में पाठ्यपुस्तक (गोधूलि भाग-2), पाठ का नाम, लेखक/कवि का नाम और मूल संदर्भ लिखा जाता है।', 'Prasang cites textbook, lesson title, author/poet, and context.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'अपठित गद्यांश शीर्षक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'अपठित गद्यांश का "उपयुक्त शीर्षक" कैसा होना चाहिए?',
    'How should the "appropriate title" of an unseen passage be framed?',
    $json$[{"key":"A","text_hi":"दो या तीन लंबे वाक्यों में","text_en":"Two or three long sentences"},{"key":"B","text_hi":"गद्यांश की पूरी अंतिम पंक्ति","text_en":"The entire closing sentence"},{"key":"C","text_hi":"संक्षिप्त (2–4 शब्द), आकर्षक और मूल भाव पर आधारित","text_en":"Crisp (2–4 words), apt & reflecting central theme"},{"key":"D","text_hi":"अंग्रेजी भाषा में अनुवादित","text_en":"Translated into English"}]$json$::jsonb, 'C',
    'छोटा, सारगर्भित और पूरे अनुच्छेद के केंद्र बिंदु को बताने वाला।', 'Concise, catchy, and capturing the core idea.',
    'सटीक शीर्षक सदैव 2 से 4 शब्दों का संक्षिप्त और गद्यांश के केंद्रीय भाव पर आधारित होना चाहिए।', 'An ideal title is crisp (2–4 words) and reflects the central idea.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'संवाद लेखन गुण MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'प्रभावशाली "संवाद लेखन" (5 अंक) की सबसे प्रमुख विशेषता क्या है?',
    'What is the defining quality of an effective 5-mark Dialogue (Samvad Lekhan)?',
    $json$[{"key":"A","text_hi":"एक ही पात्र द्वारा 20 पंक्तियों का लंबा भाषण","text_en":"A 20-line monologue by one speaker"},{"key":"B","text_hi":"विराम चिह्नों का बिल्कुल प्रयोग न करना","text_en":"Omitting all punctuation marks"},{"key":"C","text_hi":"कठिन अप्रचलित शब्दों से विषय भटकाना","text_en":"Digressing with obscure words"},{"key":"D","text_hi":"पात्रानुकूल स्वाभाविक, संक्षिप्त व सार्थक बातचीत तथा शुद्ध विराम चिह्न","text_en":"Natural, concise character-fit turns with accurate punctuation"}]$json$::jsonb, 'D',
    'रोचक और स्वाभाविक दो-तरफा बातचीत।', 'Lively, balanced two-way exchange matching the speakers.',
    'संवाद की भाषा पात्रों के अनुकूल, सरल, संक्षिप्त, रोचक व शुद्ध विराम चिह्नों से युक्त होनी चाहिए।', 'Good dialogue uses concise, natural turns suited to the speakers with proper punctuation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'Exam Pool: लघु उत्तरीय अंक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'BSEB कक्षा 10 हिंदी के खंड-ब में पाठ्यपुस्तक के लघु उत्तरीय प्रश्न कितने पूछे जाते हैं और कितने हल करने होते हैं?',
    'In Section B, how many textbook short questions are given and how many must be attempted?',
    $json$[{"key":"A","text_hi":"10 प्रश्न पूछे जाते हैं, किन्हीं 5 का उत्तर (5 × 2 = 10 अंक)","text_en":"10 given, answer any 5 (5 x 2 = 10 marks)"},{"key":"B","text_hi":"5 प्रश्न पूछे जाते हैं, सभी 5 का उत्तर","text_en":"5 given, answer all 5"},{"key":"C","text_hi":"12 प्रश्न पूछे जाते हैं, 8 का उत्तर","text_en":"12 given, answer 8"},{"key":"D","text_hi":"4 प्रश्न पूछे जाते हैं, 2 का उत्तर","text_en":"4 given, answer 2"}]$json$::jsonb, 'A',
    'कुल 10 अंक के लिए 2-2 अंक के पाँच प्रश्न।', 'Five questions of 2 marks each out of double options.',
    'खंड-ब प्रश्न 5 में 10 लघु उत्तरीय प्रश्न दिए जाते हैं जिनमें से किन्हीं 5 का उत्तर (5 × 2 = 10 अंक) देना होता है।', 'Students answer any 5 out of 10 textbook short questions for 10 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'Exam Pool: अधिकारी को पत्र समापन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'नगर निगम आयुक्त या समाचार-पत्र के संपादक को लिखे पत्र के अंत में कौन-सा समापन शब्द सर्वाधिक शुद्ध है?',
    'Which closing word is most appropriate at the end of a letter to a civic official or newspaper editor?',
    $json$[{"key":"A","text_hi":"आपका आज्ञाकारी पुत्र","text_en":"Your obedient son"},{"key":"B","text_hi":"भवदीय / भवदीया","text_en":"Bhavadiya (Yours faithfully)"},{"key":"C","text_hi":"तुम्हारा प्रिय मित्र","text_en":"Your dear friend"},{"key":"D","text_hi":"सादर चरण-स्पर्श","text_en":"Respectful regards"}]$json$::jsonb, 'B',
    'सरकारी व संपादकीय पत्राचार का मानक समापन शब्द।', 'Standard formal Hindi equivalent of "Yours faithfully".',
    'अधिकारी या संपादक को लिखे औपचारिक पत्र के अंत में "भवदीय / भवदीया" लिखा जाता है।', 'Bhavadiya / Bhavadiyaa is the standard closing for civic/editorial letters.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'Exam Pool: निबंध अंतिम अनुच्छेद', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'एक आदर्श निबंध के अंतिम संकेत-बिंदु को हिंदी में किस नाम से जाना जाता है?',
    'What is the concluding sub-heading of a standard Hindi essay called?',
    $json$[{"key":"A","text_hi":"भूमिका","text_en":"Bhumika"},{"key":"B","text_hi":"प्रसंग","text_en":"Prasang"},{"key":"C","text_hi":"उपसंहार","text_en":"Upasanhar (Conclusion)"},{"key":"D","text_hi":"अभिवादन","text_en":"Abhivadan"}]$json$::jsonb, 'C',
    'पहला अनुच्छेद भूमिका/प्रस्तावना होता है और अंतिम अनुच्छेद निष्कर्ष को दर्शाता है।', 'Opposite of Bhumika (Introduction).',
    'निबंध के अंतिम समापन अनुच्छेद को "उपसंहार" या "निष्कर्ष" कहा जाता है।', 'Upasanhar denotes the concluding section of a Hindi essay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'Exam Pool: OMR अतिरिक्त गोले नियम', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि कोई परीक्षार्थी बिहार बोर्ड की OMR शीट में 50 के बजाय 60 प्रश्नों के गोले भर दे, तो मूल्यांकन कैसे होगा?',
    'If a student marks 60 OMR bubbles instead of 50 in BSEB, how is the sheet graded?',
    $json$[{"key":"A","text_hi":"सबसे सही 50 उत्तर छाँटकर अंक दिए जाएँगे","text_en":"Best 50 correct answers are picked"},{"key":"B","text_hi":"पूरे 60 उत्तरों के अंक जोड़ दिए जाएँगे","text_en":"All 60 answers are awarded marks"},{"key":"C","text_hi":"अंतिम 50 प्रश्नों की जाँच होगी","text_en":"Only the last 50 answers are checked"},{"key":"D","text_hi":"केवल प्रथम 50 भरे हुए उत्तरों का ही मूल्यांकन किया जाएगा","text_en":"Strictly the first 50 marked responses are evaluated"}]$json$::jsonb, 'D',
    'प्रश्नपत्र के मुखपृष्ठ पर लिखा बिहार बोर्ड का स्पष्ट निर्देश याद करें।', 'Recall the explicit BSEB front-page instruction.',
    'BSEB नियम के अनुसार 50 से अधिक उत्तर भरने पर मशीन केवल प्रथम 50 उत्तरों का ही मूल्यांकन करती है।', 'BSEB evaluates strictly the first 50 marked responses in sequence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'लघु उत्तरीय प्रश्न (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अपठित गद्यांश के प्रश्नों को हल करते समय किन दो मुख्य सावधानियों का पालन करने से पूरे 20/20 अंक प्राप्त किए जा सकते हैं?',
    'State two essential strategies to score full 20/20 marks in BSEB Unseen Passages.',
    NULL, NULL,
    'प्रश्न पहले पढ़कर उत्तर खोजना तथा अपनी सरल पूर्ण भाषा व 2–4 शब्द के सटीक शीर्षक का उल्लेख करें।', 'Mention question-first reading, clean full-sentence answers, and crisp 2–4 word titles.',
    NULL, NULL,
    'अपठित गद्यांश में पूरे 20/20 अंक प्राप्त करने की दो प्रमुख सावधानियाँ हैं:
1. **प्रश्न-प्रथम विधि व पूर्ण वाक्य:** गद्यांश पढ़ने से पहले सभी 5 प्रश्न पढ़ लें और प्रत्येक उत्तर को बिना पूरा अनुच्छेद उतारे **1–2 सरल व शुद्ध पूर्ण वाक्यों** में लिखें।
2. **संक्षिप्त सटीक शीर्षक:** शीर्षक कभी पूरे वाक्य में न लिखें; गद्यांश के केंद्रीय भाव को दर्शाने वाला **2 से 4 शब्दों का सटीक शीर्षक** लिखें।', 'Two key strategies for full 20/20 marks in Unseen Passages are:
1. **Question-First & Full Sentences:** Read all 5 questions before the passage and frame crisp, complete 1–2 sentence answers instead of copying paragraphs blindly.
2. **Crisp Title:** Frame a concise **2–4 word title** capturing the passage central theme rather than a long sentence.',
    $json$[{"cue_hi":"पहले 5 प्रश्न पढ़ें + 1–2 शुद्ध पूर्ण वाक्य में उत्तर","cue_en":"Read questions first + crisp complete sentences"},{"cue_hi":"शीर्षक सदैव 2–4 शब्दों का केंद्रीय भाव आधारित","cue_en":"Title strictly 2–4 words reflecting core theme"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रश्न पहले पढ़कर सरल पूर्ण वाक्य में उत्तर लिखने का उल्लेख","criterion_en":"States question-first reading and concise full-sentence answers"},{"step_no":2,"marks":1,"criterion_hi":"2–4 शब्दों के सटीक केंद्रीय भाव वाले शीर्षक की सावधानी लिखने पर","criterion_en":"Explains crisp 2–4 word theme-based title rule"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000017-0014-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch14', 'दीर्घ / औपचारिक पत्र लेखन (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'अपने विद्यालय के प्रधानाध्यापक को निर्धन छात्र कोष से आर्थिक सहायता (शुल्क माफी) हेतु एक औपचारिक आवेदन-पत्र लिखिए।',
    'Write a formal Hindi application to your school Principal requesting fee concession / financial aid from the Poor Students Fund.',
    NULL, NULL,
    'सेवा में -> प्रधानाध्यापक -> विषय -> महाशय -> 2 विनम्र अनुच्छेद (कारण + शैक्षणिक उपलब्धि) -> दिनांक व आपका आज्ञाकारी छात्र (क, ख, ग)।', 'Follow exact 4-part formal layout: Receiver, Subject, polite 2-paragraph Body, Date & placeholder Sign-off.',
    NULL, NULL,
    '**सेवा में,**
श्रीमान प्रधानाध्यापक महोदय,
उत्क्रमित उच्च माध्यमिक विद्यालय, बिहार।

**विषय:** निर्धन छात्र कोष से शुल्क माफी (आर्थिक सहायता) हेतु आवेदन।

**महाशय,**
सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा दशम का एक नियमित एवं परिश्रमी छात्र हूँ। मेरे पिताजी एक छोटे किसान हैं और परिवार की आर्थिक स्थिति अत्यंत सामान्य है। पिछले वर्ष बाढ़ से फसल नष्ट हो जाने के कारण वे मेरा विद्यालय शुल्क व पुस्तक खर्च वहन करने में असमर्थ हैं। मैंने गत अर्धवार्षिक परीक्षा में अपनी कक्षा में प्रथम स्थान प्राप्त किया था।

अतः श्रीमान से विनम्र प्रार्थना है कि मेरी पारिवारिक स्थिति एवं अध्ययन के प्रति लगन को देखते हुए मुझे **निर्धन छात्र कोष** से शुल्क माफी प्रदान करने की कृपा करें। इस कृपा के लिए मैं सदा आपका आभारी रहूँगा।

सधन्यवाद!
**दिनांक:** 20 जनवरी 2026
**आपका आज्ञाकारी छात्र,**
नाम: क, ख, ग | कक्षा: दशम | क्रमांक: 08', '**To,**
The Headmaster / Principal,
Upgraded High Secondary School, Bihar.

**Subject:** Application for fee concession from the Poor Students Fund.

**Sir,**
With due respect, I state that I am a regular and hardworking student of Class 10 in your school. My father is a small farmer whose crops were damaged in recent floods, making it difficult to afford my school fees and books. I secured first rank in my class in the half-yearly examination.

Therefore, I kindly request you to grant me fee concession from the **Poor Students Fund** so I may continue my board exam preparation smoothly. I shall remain deeply grateful.

Thanking you!
**Date:** 20 January 2026
**Yours obediently,**
Name: Ka, Kha, Ga | Class: 10 | Roll No.: 08',
    $json$[{"cue_hi":"बाएँ किनारे पर सेवा में + प्रधानाध्यापक + विद्यालय","cue_en":"Left-aligned Receiver header"},{"cue_hi":"स्पष्ट 1-पंक्ति विषय: निर्धन छात्र कोष से शुल्क माफी","cue_en":"Crisp 1-line Subject"},{"cue_hi":"महाशय + सविनय निवेदन (आर्थिक स्थिति + प्रथम स्थान)","cue_en":"Polite 2-paragraph body"},{"cue_hi":"दिनांक + आपका आज्ञाकारी छात्र (क, ख, ग)","cue_en":"Date + placeholder sign-off"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शुद्ध बाएँ-किनारे संबोधन (सेवा में, प्रधानाध्यापक महोदय व विद्यालय)","criterion_en":"Accurate left-aligned receiver address"},{"step_no":2,"marks":1,"criterion_hi":"स्पष्ट व संक्षिप्त विषय (शुल्क माफी / निर्धन छात्र कोष)","criterion_en":"Crisp 1-line Subject line"},{"step_no":3,"marks":2,"criterion_hi":"महाशय, सविनय निवेदन, आर्थिक कारण, शैक्षणिक लगन व विनम्र प्रार्थना","criterion_en":"Well-structured, polite 2-paragraph body with clear reason"},{"step_no":4,"marks":1,"criterion_hi":"सधन्यवाद, दिनांक व आपका आज्ञाकारी छात्र (क, ख, ग) का शुद्ध समापन","criterion_en":"Proper thank-you, date, and placeholder sign-off"}]$json$::jsonb,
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
