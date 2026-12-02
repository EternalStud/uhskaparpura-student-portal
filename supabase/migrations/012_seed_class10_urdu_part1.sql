-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Urdu (MIL · Darakhshan Part-2) — Part 1 (Ch 1–6)
-- Subject ID: bseb-10-mil-ur (BSEB Code 103)
-- Covers: Hamd-e-Khuda-e-Azz-o-Jal, Bhabhi Jaan, Faraar & Kati Hui Shaakh, Aashiyana & Global Warming,
--         Riya / Adab Ki Pehchan / Dr. Bhimrao Ambedkar, Urdu Drama / Aryabhatta & Taregna / Maktoob Nigari
--         (6 Chapters, 6 Lesson Plans, 96 Questions — 78 PRACTICE + 18 EXAM_ONLY)
-- Deterministic Namespace: 10000012-0001..0006-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-mil-ur-ch1', 'bseb-10-mil-ur', 1, 'Hamd-e-Khuda-e-Azz-o-Jal (Praise of the Almighty — Shabnam Kamali)', 'हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल (حمدِ خدائے عزّوجل — शबनम कमाली)', 'The opening devotional poem of Darakhshan Part-2 by Bihar poet Shabnam Kamali (Mustafa Raza, Sitamarhi), glorifying the Creator of both worlds (Khaliq-e-Do-Jahan), explaining the literary distinction among Hamd, Naat, Manqabat, and Qasida, with ash-ar-by-ash-ar meaning and complete BSEB textbook Q&A.', 'दरख़्शाँ हिस्सा-2 का आरंभिक पाठ — बिहार के सीतामढ़ी ज़िले के मशहूर शायर शबनम कमाली (असली नाम: मुस्तफ़ा रज़ा) की हम्द "حمدِ خدائے عزّوجل", जिसमें अल्लाह तआला की अज़मत, रज़्ज़ाक़ी और क़ुदरत की तारीफ़ तथा हम्द-नात-मनक़बत-क़सीदा का अंतर व संपूर्ण अभ्यास प्रश्नोत्तर शामिल हैं।', 8, 22, true),
  ('bseb-10-mil-ur-ch2', 'bseb-10-mil-ur', 2, 'Bhabhi Jaan (Afsana — Suhail Azimabadi)', 'भाभी जान (بھابھی جان — सोहेल अज़ीमाबादी) — अफ़साना', 'Suhail Azimabadi’s celebrated Bihari Urdu short story (Afsana) portraying Ruqayya Bhabhi — a resilient, educated, and compassionate woman who runs her household with dignity while her husband is repeatedly jailed for politics, teaches at a college, and even sells her golden bangles to pay poor student Shammi’s exam fee.', 'पटना (अज़ीमाबाद) के मशहूर अफ़साना-निगार सोहेल अज़ीमाबादी (असली नाम: सैयद मुजीबुर्रहमान) का हृदयस्पर्शी अफ़साना "بھابھی جان", जिसमें रुक़य्या भाभी के त्याग, स्वाभिमान, शैक्षणिक सेवा और गरीब छात्रा शम्मी की मदद के लिए सोने की चूड़ियाँ बेचने की प्रेरणादायी कथा का संपूर्ण विश्लेषण व प्रश्नोत्तर शामिल हैं।', 9, 24, true),
  ('bseb-10-mil-ur-ch3', 'bseb-10-mil-ur', 3, 'Faraar & Kati Hui Shaakh (Syed Mohammad Mohsin & Dr. Qamar Jahan)', 'फ़रार और कटी हुई शाख़ (فرار اور کٹی ہوئی شاخ — सैयद मोहम्मद मोहसिन व डॉ. क़मर जहाँ)', 'A twin mastery module of two acclaimed psychological and social Urdu short stories from Bihar: Dr. Syed Mohammad Mohsin’s "Faraar" (Mahmood’s childhood trauma and fear of marriage) and Dr. Qamar Jahan’s "Kati Hui Shaakh" (modern alienation and emotional disconnection from one’s roots).', 'बिहार के दो प्रसिद्ध विश्वविद्यालयी प्रोफ़ेसरों के मनोवैज्ञानिक व सामाजिक अफ़सानों का संयुक्त अध्ययन — डॉ. सैयद मोहम्मद मोहसिन (पटना) का "فرار (फ़रार — महमूद की बाल-मनोवैज्ञानिक ग्रंथि)" तथा डॉ. क़मर जहाँ (समस्तीपुर/भागलपुर) की "کٹی ہوئی شاخ (कटी हुई शाख़ — आधुनिक अलगाव व जड़ों से कटने की पीड़ा)"।', 9, 24, true),
  ('bseb-10-mil-ur-ch4', 'bseb-10-mil-ur', 4, 'Aashiyana & Aalami Hiddat / Global Warming (Nigar Azim & Science Essay)', 'आशियाना और आलमी हिद्दत / Global Warming (آشیانہ اور عالمی حدت — निगार अज़ीम व माख़ूज़ मज़मून)', 'Combines Nigar Azim’s touching family story "Aashiyana" (Barkat Ali Siddiqui & Zareena missing their own warm home while staying at son Siraj and daughter-in-law Irfana’s Bangalore flat) with the BSEB environmental essay "Aalami Hiddat (Global Warming)" covering greenhouse gases, Kyoto Protocol, and the 2008 Dimapur Bal Vigyan Congress.', 'निगार अज़ीम (असली नाम: मलका मेहर निगार) का पारिवारिक अफ़साना "آشیانہ (आशियाना — बरकत अली सिद्दीक़ी व ज़रीना का अपने घर की आज़ादी के लिए तड़पना)" तथा पर्यावरण पर आधारित वैज्ञानिक मज़मून "عالمی حدت (ग्लोबल वार्मिंग — ग्रीनहाउस गैसें, क्योटो प्रोटोकॉल व 2008 दीमापुर बाल विज्ञान कांग्रेस)" का संपूर्ण अध्ययन।', 8, 22, true),
  ('bseb-10-mil-ur-ch5', 'bseb-10-mil-ur', 5, 'Riya, Adab Ki Pehchan & Dr. Bhimrao Ambedkar (Sir Syed & Abdul Mughni)', 'रिया, अदब की पहचान और डॉ. भीमराव आंबेडकर (ریا، ادب کی شناخت اور بھیم راؤ امبیڈکر — सर सैयद, अब्दुल मुग़नी)', 'Mastery of three foundational prose essays in Darakhshan Part-2: Sir Syed Ahmad Khan’s moral essay "Riya" (hypocrisy vs. sincerity), Bihar critic Dr. Abdul Mughni’s "Adab Ki Pehchan" (how to recognize true literature), and the inspiring biographical essay "Hindustani Aaeen Ke Memar: Dr. Bhimrao Ambedkar".', 'दरख़्शाँ भाग-2 के तीन महत्वपूर्ण मज़ामीन (निबंधों) का संपूर्ण अध्ययन — सर सैयद अहमद ख़ाँ का नैतिक निबंध "ریا (रिया — दिखावा व पाखंड)", बिहार के मशहूर आलोचक डॉ. अब्दुल मुग़नी का "ادب کی شناخت (अदब की पहचान)" तथा "ہندوستانی آئین کے معمار: ڈاکٹر بھیم راؤ امبیڈکر (भारतीय संविधान के निर्माता)"।', 9, 24, true),
  ('bseb-10-mil-ur-ch6', 'bseb-10-mil-ur', 6, 'Urdu Drama Nigari, Aryabhatta & Taregna, and Maktoob Nigari', 'उर्दू ड्रामा निगारी, आर्यभट और तरेगना व मकतूब निगारी (اردو ڈراما، آریہ بھٹ اور تریگنا، مکتوب نگاری — लुत्फ़ुर्रहमान, ग़ालिब, शाहबाज़)', 'Covers three high-scoring Darakhshan Part-2 units: Prof. Lutfur Rahman’s essay on Urdu Drama & Agha Hashr Kashmiri, Bihar’s proud astronomical heritage in "Aryabhatta aur Taregna" (22 July 2009 total solar eclipse), and classical Urdu epistolography (Maktoob Nigari) featuring Mirza Ghalib, Abdul Ghafoor Shahbaz (letter to daughter Sughra), and Mehdi Afadi.', 'दरख़्शाँ भाग-2 के तीन प्रमुख पाठों का एकीकृत अध्ययन — प्रो. लुत्फ़ुर्रहमान का "اردو ڈراما نگاری اور آغا حشر", बिहार के वैज्ञानिक गौरव पर आधारित "آریہ بھٹ اور تریگنا (22 जुलाई 2009 पूर्ण सूर्यग्रहण)" तथा उर्दू मकतूब निगारी — मिर्ज़ा ग़ालिब, अब्दुल ग़फ़ूर शाहबाज़ (बेटी सुग़रा के नाम ख़त) और मेहदी अफ़ादी।', 9, 24, true)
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
-- CHAPTER 1: BSEB-10-MIL-UR-CH1 — Hamd-e-Khuda-e-Azz-o-Jal (Praise of the Almighty — Shabnam Kamali)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल (شبنَم کمالی)",
  "title_en": "30-Second Mindmap: Hamd-e-Khuda-e-Azz-o-Jal (Shabnam Kamali)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd1-root",
    "label_hi": "حمدِ خدائے عزّوجل (हम्द)",
    "label_en": "Hamd-e-Khuda-e-Azz-o-Jal",
    "subtitle_hi": "दरख़्शाँ-2, सबक़ 1 · शायर: शबनम कमाली (सीतामढ़ी, बिहार)",
    "subtitle_en": "Darakhshan-2, Ch 1 · Poet: Shabnam Kamali (Sitamarhi, Bihar)"
  },
  "branches": [
    {
      "id": "urd1-b1",
      "label_hi": "1. शायर परिचय (تعارفِ شاعر)",
      "label_en": "1. Poet Biography",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd1-b1a",
          "label_hi": "असली नाम: मुस्तफ़ा रज़ा (مصطفیٰ رضا) | तख़ल्लुस: शबनम (شبنم)",
          "label_en": "Real name: Mustafa Raza | Pen name: Shabnam Kamali"
        },
        {
          "id": "urd1-b1b",
          "label_hi": "जन्म: 22 जुलाई 1938, पोखरेरा (सीतामढ़ी, बिहार) | वफ़ात: 2004",
          "label_en": "Born: 22 July 1938, Pokhraira, Sitamarhi, Bihar | Died: 2004"
        }
      ]
    },
    {
      "id": "urd1-b2",
      "label_hi": "2. प्रमुख नातिया मजमूए (تصانیف)",
      "label_en": "2. Major Poetry Collections",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd1-b2a",
          "label_hi": "अनवार-ए-अक़ीदत (انوارِ عقیدت), रियाज़-ए-अक़ीदत, ज़िया-ए-अक़ीदत",
          "label_en": "Anwar-e-Aqeedat, Riyaz-e-Aqeedat, Ziya-e-Aqeedat"
        },
        {
          "id": "urd1-b2b",
          "label_hi": "फ़िरदौस-ए-अक़ीदत, सहबा-ए-अक़ीदत — कुल 5 प्रसिद्ध नातिया मजमूए",
          "label_en": "Firdaus-e-Aqeedat, Sahba-e-Aqeedat (5 devotional volumes)"
        }
      ]
    },
    {
      "id": "urd1-b3",
      "label_hi": "3. हम्द का केंद्रीय भाव (مرکزی خیال)",
      "label_en": "3. Central Theme of the Hamd",
      "color": "#B45309",
      "children": [
        {
          "id": "urd1-b3a",
          "label_hi": "ख़ालिक़-ए-दो-जहाँ: दोनों जहानों का पैदा करने वाला और सबको रिज़्क़ देने वाला",
          "label_en": "Khaliq-e-Do-Jahan: Creator and Sustainer of both worlds"
        },
        {
          "id": "urd1-b3b",
          "label_hi": "बे-मिसाल ज़ात: न कोई शरीक है न कोई हमसर; अक़्ल उसकी सिफ़ात बयान करने में क़ासिर",
          "label_en": "Matchless Being: Beyond human intellect; source of life and mercy"
        }
      ]
    },
    {
      "id": "urd1-b4",
      "label_hi": "4. सिन्फ़ का अंतर (حمد، نعت، منقبت، قصیدہ)",
      "label_en": "4. Poetic Genre Distinctions",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd1-b4a",
          "label_hi": "हम्द (حمد) = अल्लाह की तारीफ़ | नात (نعت) = हुज़ूर (स.अ.व.) की तारीफ़",
          "label_en": "Hamd = Praise of Allah | Naat = Praise of Prophet Muhammad (PBUH)"
        },
        {
          "id": "urd1-b4b",
          "label_hi": "मनक़बत (منقبت) = बुज़ुर्गाने-दीन की तारीफ़ | क़सीदा (قصیدہ) = किसी बादशाह/शख़्स की मदह",
          "label_en": "Manqabat = Praise of saints/Imams | Qasida = Eulogy of a king or dignitary"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd1-sec1",
    "order": 1,
    "heading_hi": "1. शबनम कमाली का जीवन-परिचय और बिहार से उनका गौरवशाली नाता",
    "heading_en": "1. Biography of Shabnam Kamali & His Literary Heritage in Bihar",
    "analogy_hi": "जैसे बिहार में हर किताब, जलसे और शुभ काम की शुरुआत ईश्वर के स्मरण से होती है, वैसे ही उर्दू अदब की हर रिवायती किताब का पहला सबक़ **हम्द (حمد)** होता है। गर्व की बात है कि कक्षा 10 **दरख़्शाँ-2** की शुरुआत सीतामढ़ी (बिहार) के अपने ही शायर **शबनम कमाली** की पाक हम्द से होती है।",
    "analogy_en": "Just as traditional literary gatherings in Bihar open with an invocation to the Almighty, **Darakhshan Part-2** opens with a classic **Hamd (حمد)** composed by Bihar-born devotional poet **Shabnam Kamali** of Sitamarhi.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "शबनम कमाली (مصطفیٰ رضا) — जीवन एवं साहित्यिक यात्रा",
      "title_en": "Shabnam Kamali (Mustafa Raza) — Biographical Timeline",
      "caption_hi": "BSEB वस्तुनिष्ठ प्रश्नों में हर वर्ष पूछे जाने वाले प्रमुख तथ्य",
      "caption_en": "High-yield biographical milestones tested in BSEB OMR",
      "events": [
        {
          "year": "22 July 1938",
          "title_hi": "पोखरेरा (सीतामढ़ी, बिहार) में जन्म",
          "title_en": "Birth in Pokhraira, Sitamarhi, Bihar",
          "detail_hi": "असली नाम मुस्तफ़ा रज़ा रखा गया; बाद में \"शबनम\" तख़ल्लुस अपनाया।",
          "detail_en": "Born as Mustafa Raza; later adopted the poetic pen name Shabnam.",
          "highlight": true
        },
        {
          "year": "1960s–1990s",
          "title_hi": "नातिया शायरी और 5 अक़ीदत मजमूए",
          "title_en": "Devotional Poetry & Five Aqeedat Volumes",
          "detail_hi": "अनवार-ए-अक़ीदत, रियाज़-ए-अक़ीदत, ज़िया-ए-अक़ीदत, फ़िरदौस-ए-अक़ीदत और सहबा-ए-अक़ीदत।",
          "detail_en": "Published five celebrated Naat/Hamd collections ending in \"-e-Aqeedat\"."
        },
        {
          "year": "2004",
          "title_hi": "इंतिक़ाल और अमर विरासत",
          "title_en": "Passing & Enduring BSEB Legacy",
          "detail_hi": "उनकी हम्द \"ख़ालिक़-ए-दो-जहाँ है तू\" बिहार बोर्ड कक्षा 10 के छात्रों की पहली पसंद बनी।",
          "detail_en": "His Hamd remains the cherished opening chapter of BSEB Class 10 Urdu.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### शबनम कमाली: महत्वपूर्ण बोर्ड तथ्य (اہم نکات)\n- **असली नाम (اصل نام):** मुस्तफ़ा रज़ा (مصطفیٰ رضا)\n- **तख़ल्लुस (تخلص):** शबनम (شبنم) — जिसे शायर अपनी ग़ज़ल या नज़्म के आख़िरी शेर (मक्ता) में इस्तेमाल करता है।\n- **जन्म-स्थान (جائے پیدائش):** पोखरेरा (پوکھریرا), ज़िला सीतामढ़ी (سیتامڑھی), बिहार।\n- **अदबी पहचान:** शबनम कमाली उर्दू के आला दर्जे के मज़हबी व नातिया शायर थे। उनकी ज़बान निहायत सादा, शीरीं (मीठी) और दिल को छू लेने वाली है।\n- **मशहूर मजमूए-कलाम:** *अनवार-ए-अक़ीदत (انوارِ عقیدت)*, *रियाज़-ए-अक़ीदत (ریاضِ عقیدت)*, *ज़िया-ए-अक़ीदत (ضیائے عقیدت)*, *फ़िरदौस-ए-अक़ीदत (فردوسِ عقیدت)* और *सहबा-ए-अक़ीदत (صہبائے عقیدت)*।",
    "concept_md_en": "### Shabnam Kamali: Core Board Facts\n- **Real Name:** Mustafa Raza (مصطفیٰ رضا)\n- **Pen Name (Takhallus):** Shabnam (شبنم)\n- **Birthplace & Date:** Pokhraira village, Sitamarhi district, Bihar (22 July 1938).\n- **Literary Signature:** Devotional poetry (Hamd and Naat) marked by pure reverence, melodic Urdu rhythm, and effortless diction.\n- **Five Famous Collections:** *Anwar-e-Aqeedat*, *Riyaz-e-Aqeedat*, *Ziya-e-Aqeedat*, *Firdaus-e-Aqeedat*, and *Sahba-e-Aqeedat*.",
    "exam_tip_hi": "ट्रिक: शबनम कमाली के पाँचों मजमूओं के आख़िर में **\"अक़ीदत (عقیدت)\"** शब्द जुड़ा है — परीक्षा में इस पैटर्न से आप तुरंत सही विकल्प पहचान सकते हैं!",
    "exam_tip_en": "Memory shortcut: All five famous collections by Shabnam Kamali end with the word **\"Aqeedat\" (عقیدت)**.",
    "glossary_terms": [
      {
        "term_hi": "तख़ल्लुस (تخلص)",
        "term_en": "Takhallus",
        "pronunciation_hi": "त-ख़-ल्लुस",
        "definition_hi": "वह छोटा उपनाम जिसे शायर अपने शेर (मक्ता) में प्रयोग करता है (जैसे शबनम, ग़ालिब)।",
        "definition_en": "A poet’s pen name used in the concluding verse (Maqta)."
      },
      {
        "term_hi": "अक़ीदत (عقیدت)",
        "term_en": "Aqeedat",
        "pronunciation_hi": "अ-क़ी-दत",
        "definition_hi": "सच्ची श्रद्धा, आस्था और गहरा आदर-भाव।",
        "definition_en": "Deep faith, reverence, and spiritual devotion."
      }
    ],
    "quick_check": {
      "q_hi": "शबनम कमाली का असली नाम क्या था और उनका जन्म बिहार के किस ज़िले में हुआ?",
      "q_en": "What was Shabnam Kamali’s real name and birth district in Bihar?",
      "answer_hi": "असली नाम **मुस्तफ़ा रज़ा (مصطفیٰ رضا)** और जन्म-ज़िला **सीतामढ़ी (पोखरेरा गाँव)**।",
      "answer_en": "Real name **Mustafa Raza**; born in **Pokhraira, Sitamarhi district, Bihar**."
    }
  },
  {
    "id": "urd1-sec2",
    "order": 2,
    "heading_hi": "2. हम्द, नात, मनक़बत और क़सीदा में स्पष्ट अंतर (اصنافِ سخن)",
    "heading_en": "2. Clear Distinction Among Hamd, Naat, Manqabat & Qasida",
    "analogy_hi": "सोचिए कि एक ही बगीचे में चार अलग-अलग खुशबू वाले फूल हैं — चारों तारीफ़ (प्रशंसा) की शायरी हैं, पर हर एक का **संबोधन (ममदूह)** अलग है। हम्द केवल अल्लाह के लिए है, नात पैग़ंबर के लिए, मनक़बत औलिया-बुज़ुर्गों के लिए और क़सीदा किसी बादशाह या अमीर की शान में।",
    "analogy_en": "Think of these four Urdu praise genres as four distinct floral bouquets: all express praise, yet each is addressed to a completely different subject.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तारीफ़ी शायरी के चार प्रकार (100% बोर्ड गारंटीड तालिका)",
      "title_en": "Four Praise Genres in Urdu Poetry (Guaranteed Board Table)",
      "headers_hi": [
        "सिन्फ़ (اردو)",
        "किसकी तारीफ़ की जाती है?",
        "प्रमुख पहचान / उदाहरण"
      ],
      "headers_en": [
        "Genre (Urdu)",
        "Subject of Praise",
        "Key Feature / Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "हम्द (حمد)",
            "सिर्फ़ अल्लाह तआला (ईश्वर) की तारीफ़",
            "ख़ालिक़-ए-दो-जहाँ है तू — शबनम कमाली"
          ],
          "cells_en": [
            "Hamd (حمد)",
            "Exclusive praise of Almighty Allah",
            "Khaliq-e-Do-Jahan Hai Tu — Shabnam Kamali"
          ]
        },
        {
          "cells_hi": [
            "नात (نعت)",
            "हुज़ूर पैग़ंबर मुहम्मद (स.अ.व.) की तारीफ़",
            "सीरत-ए-नबी और मोहब्बत-ए-रसूल का बयान"
          ],
          "cells_en": [
            "Naat (نعت)",
            "Praise of Prophet Muhammad (PBUH)",
            "Celebrates prophetic character and mercy"
          ]
        },
        {
          "cells_hi": [
            "मनक़बत (منقبت)",
            "औलिया-ए-कराम, बुज़ुर्गाने-दीन व अहल-ए-बैत की तारीफ़",
            "ख़्वाजा मुईनुद्दीन चिश्ती या हज़रत अली की शान में"
          ],
          "cells_en": [
            "Manqabat (منقبت)",
            "Praise of saints, spiritual elders, and Imams",
            "Devotional tribute to Sufi saints and Imams"
          ]
        },
        {
          "cells_hi": [
            "क़सीदा (قصیدہ)",
            "किसी बादशाह, अमीर या बड़े शख़्स की मदह या हिज्व",
            "सौदा और ज़ौक़ इसके सबसे बड़े उस्ताद शायर"
          ],
          "cells_en": [
            "Qasida (قصیدہ)",
            "Eulogy (or satire) of a king, patron, or notable figure",
            "Mastered by Mirza Rafi Sauda and Zauq"
          ]
        }
      ]
    },
    "concept_md_hi": "### हम्द और मनक़बत में बुनियादी फ़र्क़ (बोर्ड 2-अंकीय सवाल)\n- **हम्द (حمد):** वह नज़्म जिसमें ख़ुदा-ए-वाहिद (अल्लाह तआला) की तारीफ़, अज़मत, क़ुदरत और नेमतों का बयान हो। इसमें शायर अपनी आजिज़ी (विनम्रता) और ख़ुदा की बुज़ुर्गी (महानता) ज़ाहिर करता है।\n- **मनक़बत (منقبت):** वह नज़्म जिसमें बुज़ुर्गाने-दीन, सूफ़िया-ए-कराम या खुलफ़ा-ए-राशिदीन की तारीफ़ की जाए।\n- **मुनाजात (مناجات):** जब हम्द के भीतर बंदा अल्लाह से दुआ और बख़्शिश माँगता है, तो उसे मुनाजात कहते हैं।",
    "concept_md_en": "### Core Board Distinction: Hamd vs. Manqabat vs. Naat\n- **Hamd (حمد):** Exclusively praises God (Allah) — His creation, sustenance, and matchless attributes.\n- **Naat (نعت):** Exclusively praises Prophet Muhammad (PBUH).\n- **Manqabat (منقبت):** Praises spiritual elders, saints, and righteous companions.\n- **Qasida (قصیدہ):** Formal classical ode praising (or critiquing) a worldly ruler or patron.",
    "exam_tip_hi": "BSEB में लगभग हर साल पूछा जाता है: *\"हम्द और मनक़बत में क्या बुनियादी फ़र्क़ है?\"* — दोनों की 1-1 सटीक परिभाषा लिखने पर पूरे 2/2 अंक मिलते हैं।",
    "exam_tip_en": "BSEB asks almost every year: \"What is the fundamental difference between Hamd and Manqabat?\" Give both crisp definitions for a guaranteed 2/2.",
    "glossary_terms": [
      {
        "term_hi": "ज़ुल-जलाल (ذوالجلال)",
        "term_en": "Zul-Jalal",
        "pronunciation_hi": "ज़ुल-ज-लाल",
        "definition_hi": "अत्यंत गौरव, प्रताप और बुज़ुर्गी वाला (अल्लाह की सिफ़त)।",
        "definition_en": "Possessor of supreme majesty and glory."
      },
      {
        "term_hi": "बाबे-फ़ैज़ (بابِ فیض)",
        "term_en": "Baab-e-Faiz",
        "pronunciation_hi": "बा-बे-फ़ैज़",
        "definition_hi": "कृपा, दान और वरदान का द्वार जो सबके लिए खुला रहता है।",
        "definition_en": "The door of divine bounty and grace open to all."
      }
    ],
    "quick_check": {
      "q_hi": "जिस नज़्म में बुज़ुर्गाने-दीन की तारीफ़ की जाए, उसे क्या कहते हैं?",
      "q_en": "What is a poem praising spiritual saints and elders called?",
      "answer_hi": "उसे **मनक़बत (منقبت)** कहते हैं।",
      "answer_en": "It is called **Manqabat (منقبت)**."
    }
  },
  {
    "id": "urd1-sec3",
    "order": 3,
    "heading_hi": "3. हम्द का केंद्रीय भाव और ख़ुदा की पाँच प्रमुख सिफ़ात (صفاتِ الٰہی)",
    "heading_en": "3. Central Theme & Five Divine Attributes Highlighted in the Hamd",
    "analogy_hi": "जैसे एक छोटा दीपक सूरज की पूरी रोशनी को माप नहीं सकता, ठीक वैसे ही शबनम कमाली कहते हैं कि इंसान की सीमित बुद्धि (अक़्ल) अल्लाह की अनंत महानता का पूरा बयान नहीं कर सकती — फिर भी दिल की श्रद्धा शब्दों में ढल जाती है।",
    "analogy_en": "Just as a tiny lamp cannot measure the full radiance of the sun, Shabnam Kamali humbly notes that limited human intellect can never fully encompass Divine perfection.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "शबनम कमाली की हम्द का वैचारिक प्रवाह",
      "title_en": "Thematic Flow of Shabnam Kamali’s Hamd",
      "direction": "LR",
      "steps": [
        {
          "id": "h1",
          "label_hi": "1. ख़ालिक़-ए-दो-जहाँ",
          "label_en": "1. Creator of Two Worlds",
          "detail_hi": "संपूर्ण कायनात की रचना",
          "detail_en": "Origin of universe & afterlife",
          "accent": "emerald"
        },
        {
          "id": "h2",
          "label_hi": "2. रज़्ज़ाक़-ए-आलम",
          "label_en": "2. Universal Sustainer",
          "detail_hi": "सबको रिज़्क़ और जीवन देना",
          "detail_en": "Provides sustenance to all",
          "accent": "indigo"
        },
        {
          "id": "h3",
          "label_hi": "3. बे-मिसाल ज़ात",
          "label_en": "3. Matchless Unity",
          "detail_hi": "न कोई शरीक, न हमसर",
          "detail_en": "Without partner or equal",
          "accent": "amber"
        },
        {
          "id": "h4",
          "label_hi": "4. दुआ-ए-शबनम",
          "label_en": "4. Humble Prayer",
          "detail_hi": "नेक मक़सद में कामयाबी की दुआ",
          "detail_en": "Prayer for noble purpose",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "h1",
          "to": "h2",
          "label_hi": "पालनहार",
          "label_en": "Sustains"
        },
        {
          "from": "h2",
          "to": "h3",
          "label_hi": "एकता",
          "label_en": "Uniqueness"
        },
        {
          "from": "h3",
          "to": "h4",
          "label_hi": "अक़ीदत",
          "label_en": "Devotion"
        }
      ]
    },
    "concept_md_hi": "### हम्द में बयान की गई ख़ुदा की 5 प्रमुख सिफ़ात\n1. **ख़ालिक़-ए-दो-जहाँ (خالقِ دو جہاں):** दोनों जहानों (दुनिया और आख़िरत) का पैदा करने वाला।\n2. **रज़्ज़ाक़ (رزاق):** हर जानदार — चींटी से लेकर हाथी तक — को रिज़्क़ (रोज़ी) पहुँचाने वाला।\n3. **ख़ालिक़-ए-हयात-ओ-मौत:** ज़िंदगी और मौत दोनों उसी के हुक्म के ताबे (अधीन) हैं।\n4. **ला-शरीक और बे-मिसाल:** उसकी ज़ात-ए-पाक का कोई शरीक (साझीदार) या हमसर (बराबरी वाला) नहीं।\n5. **बाबे-फ़ैज़ का मालिक:** उसका रहमत का दरवाज़ा अमीर-ग़रीब, हर बंदे के लिए हर वक़्त खुला रहता है।",
    "concept_md_en": "### Five Divine Attributes in the Hamd\n1. **Khaliq-e-Do-Jahan:** Creator of both the temporal world and the hereafter.\n2. **Razzaq:** Provider of sustenance to every living being without distinction.\n3. **Lord of Life and Death:** Both vitality and mortality operate strictly by His command.\n4. **La-Shareek (Unique):** No equal, rival, or partner shares His sovereignty.\n5. **Owner of Baab-e-Faiz:** His door of grace and mercy remains forever open to sincere seekers.",
    "exam_tip_hi": "दीर्घ उत्तरीय (5-अंकीय) प्रश्न में **\"हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल का ख़ुलासा\"** लिखते समय इन पाँचों बिंदुओं को क्रम से लिखें और मक्ता का हवाला ज़रूर दें।",
    "exam_tip_en": "When writing the 5-mark summary (Khulasa), organize your answer around these five attributes and conclude with Shabnam’s final prayer.",
    "glossary_terms": [
      {
        "term_hi": "कायनात (کائنات)",
        "term_en": "Kayenaat",
        "pronunciation_hi": "का-य-नात",
        "definition_hi": "संपूर्ण ब्रह्माण्ड, सृष्टि और समस्त संसार।",
        "definition_en": "The entire universe and all creation."
      },
      {
        "term_hi": "क़ासिर (قاصر)",
        "term_en": "Qaasir",
        "pronunciation_hi": "क़ा-सिर",
        "definition_hi": "असमर्थ या लाचार (इंसान की अक़्ल ख़ुदा की पूरी तारीफ़ करने में क़ासिर है)।",
        "definition_en": "Incapable or falling short of a vast task."
      }
    ],
    "quick_check": {
      "q_hi": "हम्द के अनुसार दोनों जहानों को रिज़्क़ (रोज़ी) कौन देता है?",
      "q_en": "According to the Hamd, who provides sustenance to both worlds?",
      "answer_hi": "अल्लाह तआला (ख़ालिक़-ए-दो-जहाँ) सबको रिज़्क़ देता है।",
      "answer_en": "Almighty Allah (Khaliq-e-Do-Jahan) sustains all creation."
    }
  },
  {
    "id": "urd1-sec4",
    "order": 4,
    "heading_hi": "4. सप्रसंग व्याख्या (تشریح) की बोर्ड तकनीक और क़वायद बिंदु",
    "heading_en": "4. BSEB Verse Explanation (Tashreeh) Formula & Grammar Highlights",
    "analogy_hi": "उर्दू बोर्ड पेपर में शेर की **तशरीह (व्याख्या)** लिखना ठीक वैसा ही है जैसे किसी तस्वीर को फ़्रेम में सजाना — पहले **हवाला-ए-शायर (संदर्भ)**, फिर **सरल अर्थ**, और अंत में **अदबी ख़ूबी**। यह 3-कदम फ़ॉर्मूला हर बार पूरे अंक दिलाता है।",
    "analogy_en": "Writing a board-level **Tashreeh** works like framing artwork: always give the poet reference (Hawala), explain the literal and deeper meaning clearly, and note its poetic beauty.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "तशरीह (व्याख्या) लेखन के 3 सुनहरे स्तंभ",
      "title_en": "3-Step BSEB Tashreeh (Explanation) Architecture",
      "caption_hi": "किसी भी हम्द, नज़्म या ग़ज़ल के शेर की व्याख्या का सटीक ढाँचा",
      "caption_en": "Universal scoring structure for explaining any Urdu couplet",
      "viewBox": "0 0 640 200",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 30,
          "width": 180,
          "height": 130,
          "rx": 12,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 110,
          "y": 65,
          "text_hi": "1. हवाला-ए-शायर",
          "text_en": "1. Poet Reference",
          "fill": "#0F766E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 110,
          "y": 95,
          "text_hi": "नज़्म: हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल",
          "text_en": "Poem: Hamd",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 110,
          "y": 120,
          "text_hi": "शायर: शबनम कमाली",
          "text_en": "Poet: Shabnam Kamali",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 200,
          "y1": 95,
          "x2": 230,
          "y2": 95,
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 230,
          "y": 30,
          "width": 180,
          "height": 130,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 65,
          "text_hi": "2. सरल व्याख्या",
          "text_en": "2. Clear Meaning",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 95,
          "text_hi": "दोनों मिसरों का साफ़ अर्थ",
          "text_en": "Line-by-line sense",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "मूल भाव व अक़ीदत",
          "text_en": "Core devotion & depth",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 95,
          "x2": 440,
          "y2": 95,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 30,
          "width": 180,
          "height": 130,
          "rx": 12,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 530,
          "y": 65,
          "text_hi": "3. शब्दार्थ व सौंदर्य",
          "text_en": "3. Diction & Polish",
          "fill": "#B45309",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 530,
          "y": 95,
          "text_hi": "कठिन अल्फ़ाज़ का अर्थ",
          "text_en": "Key Urdu terms explained",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 530,
          "y": 120,
          "text_hi": "सादा व शीरीं ज़बान",
          "text_en": "Pure, melodic style",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ से जुड़े ज़रूरी क़वायद बिंदु (अल्फ़ाज़-ओ-अज़दाद व वाहिद-जमा)\n- **ज़िद (विलोम / متضاد):** हयात (حیات) × मौत (موت) | ज़ुल्मत (ظلمت / अंधेरा) × नूर (نور / प्रकाश) | ख़ालिक़ (خالق) × मख़लूक़ (مخلوق)\n- **वाहिद-जमा (एकवचन-बहुवचन):** सिफ़त (صفت) → सिफ़ात (صفات) | मक़सद (مقصد) → मक़ासिद (مقاصد) | बाब (باب) → अबवाब (ابواب) | ज़ात (ذات) → ज़वात\n- **इज़ाफ़त (اضافت) की पहचान:** \"ख़ालिक़-ए-दो-जहाँ\", \"बाबे-फ़ैज़\", \"अक़्ल-ओ-दानाई\" में ज़ेर (ِ) संबंध (का/के/की) जोड़ता है।",
    "concept_md_en": "### High-Yield Grammar from Chapter 1\n- **Antonyms (Mutazad):** Hayat (life) vs Maut (death); Zulmat (darkness) vs Noor (light); Khaliq (Creator) vs Makhlooq (creation).\n- **Singular–Plural (Wahid–Jama):** Sifat -> Sifaat; Maqsad -> Maqasid; Baab -> Abwaab.\n- **Izafat Constructions:** Phrases like *Khaliq-e-Do-Jahan* and *Baab-e-Faiz* use the Persian/Urdu linking vowel (*zer*) meaning \"of\".",
    "exam_tip_hi": "बोर्ड ऑब्जेक्टिव में **\"बाबे-फ़ैज़ से दोनों जहाँ को क्या मिलता है?\"** (रिज़्क़) और **\"सिफ़त की जमा क्या है?\"** (सिफ़ात) बार-बार पूछे जाते हैं।",
    "exam_tip_en": "Objective favorites: What does the world receive from Baab-e-Faiz? (Rizq/sustenance). Plural of Sifat? (Sifaat).",
    "glossary_terms": [
      {
        "term_hi": "ला-शरीक (لاشریک)",
        "term_en": "La-Shareek",
        "pronunciation_hi": "ला-श-रीक",
        "definition_hi": "जिसका कोई साझीदार या बराबरी करने वाला न हो।",
        "definition_en": "Without any partner or equal."
      },
      {
        "term_hi": "मुराद (مراد)",
        "term_en": "Muraad",
        "pronunciation_hi": "मु-राद",
        "definition_hi": "इच्छा, तमन्ना या नेक उद्देश्य।",
        "definition_en": "Heartfelt wish, desire, or noble aim."
      }
    ],
    "quick_check": {
      "q_hi": "\"हयात\" और \"ख़ालिक़\" के सही मुतज़ाद (विलोम) शब्द क्या हैं?",
      "q_en": "What are the exact Urdu antonyms of \"Hayat\" and \"Khaliq\"?",
      "answer_hi": "हयात × **मौत (موت)** तथा ख़ालिक़ × **मख़लूक़ (مخلوق)**।",
      "answer_en": "Hayat vs **Maut**; Khaliq vs **Makhlooq**."
    }
  },
  {
    "id": "urd1-sec5-translation",
    "order": 5,
    "heading_hi": "5. अशआर-दर-अशआर उर्दू → सरल हिंदी व्याख्या व शब्दार्थ (حمدِ خدائے عزّوجل)",
    "heading_en": "5. Ash-ar-by-Ash-ar Urdu to Hindi/English Explanation & Glossary",
    "analogy_hi": "शायरी का असली लुत्फ़ तभी आता है जब हम हर शेर के उर्दू शब्दों को तोड़कर उसका सीधा हिंदी भाव और रूहानी गहराई समझ लें। नीचे हम्द के सभी प्रमुख अशआर की क्रमानुसार व्याख्या दी गई है।",
    "analogy_en": "True appreciation of Urdu devotional verse comes from reading each couplet alongside its exact word meanings and simple prose explanation.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल — अशआर-दर-अशआर व्याख्या तालिका",
      "title_en": "Hamd-e-Khuda-e-Azz-o-Jal — Couplet-by-Couplet Explanation",
      "caption_hi": "दरख़्शाँ भाग-2, पाठ 1 के प्रमुख अशआर, मूल उर्दू पाठ एवं सरल भावार्थ",
      "caption_en": "Key verses from Darakhshan Part-2 Ch 1 with accurate bilingual explanation",
      "headers_hi": [
        "शेर क्रम",
        "मूल उर्दू अशआर (اردو)",
        "सरल हिंदी व्याख्या व शब्दार्थ"
      ],
      "headers_en": [
        "Couplet",
        "Original Urdu Verse",
        "Clear English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "शेर 1 (मतला)",
            "خالقِ دو جہاں ہے تو، یزداں ہے، ذوالجلال ہے / یکتا ہے تیری ذاتِ پاک، عالی و بے مثال ہے",
            "हे अल्लाह! तू ही दोनों जहानों का पैदा करने वाला और अत्यंत प्रतापवान (ज़ुल-जलाल) है। तेरी पवित्र सत्ता अकेली, सर्वोच्च और बेमिसाल है।"
          ],
          "cells_en": [
            "Couplet 1 (Matla)",
            "خالقِ دو جہاں ہے تو، یزداں ہے، ذوالجلال ہے / یکتا ہے تیری ذاتِ پاک، عالی و بے مثال ہے",
            "O Lord! You are the Creator of both worlds and Sovereign of Majesty; Your pure Being is unique, lofty, and beyond comparison."
          ]
        },
        {
          "cells_hi": [
            "शेर 2",
            "تیرے ہی بابِ فیض سے ملتا ہے دو جہاں کو رزق / سب کی حیات و موت کا مولا تجھی کو خیال ہے",
            "तेरे ही कृपा-द्वार (बाबे-फ़ैज़) से दोनों संसारों को रिज़्क़ (भोजन-जीविका) मिलता है; सभी प्राणियों के जीवन और मृत्यु की देखभाल तेरे ही हाथ में है।"
          ],
          "cells_en": [
            "Couplet 2",
            "تیرے ہی بابِ فیض سے ملتا ہے دو جہاں کو رزق / سب کی حیات و موت کا مولا تجھی کو خیال ہے",
            "From Your door of bounty alone both worlds receive sustenance; You alone govern the life and death of all creation."
          ]
        },
        {
          "cells_hi": [
            "शेर 3",
            "قدرتِ خاص کا تیری عکس ہے بزمِ کائنات / کون و مکاں میں جلوہ گر تیرا ہی بس جمال ہے",
            "यह संपूर्ण ब्रह्माण्ड (बज़्म-ए-कायनात) तेरी विशेष शक्ति (क़ुदरत) का ही प्रतिबिंब है; पूरे विश्व में केवल तेरा ही सौंदर्य प्रकाशित है।"
          ],
          "cells_en": [
            "Couplet 3",
            "قدرتِ خاص کا تیری عکس ہے بزمِ کائنات / کون و مکاں میں جلوہ گر تیرا ہی بس جمال ہے",
            "The vast assembly of the universe mirrors Your unique power; Your radiance alone shines across time and space."
          ]
        },
        {
          "cells_hi": [
            "शेर 4",
            "قائم ہے تیرے حکم سے آج بھی نظمِ زندگی / تیرے سوا کہیں ملے تو یہ حیات محال ہے",
            "तेरे ही आदेश से आज भी जीवन की संपूर्ण व्यवस्था (नज़्म-ए-ज़िंदगी) स्थिर चल रही है; तेरे अतिरिक्त किसी और के सहारे जीवन असंभव है।"
          ],
          "cells_en": [
            "Couplet 4",
            "قائم ہے تیرے حکم سے آج بھی نظمِ زندگی / تیرے سوا کہیں ملے تو یہ حیات محال ہے",
            "The entire order of life endures solely by Your command; existence without Your grace is utterly impossible."
          ]
        },
        {
          "cells_hi": [
            "शेर 5",
            "صاحبِ عقل و فہم کو ناز ہے تیری ذات پر / نام سے تیرے دو جہاں واقفِ حال و قال ہے",
            "बुद्धिमान और समझदार लोगों को तेरी सत्ता पर गर्व और भरोसा है; तेरे ही पवित्र नाम से दोनों जहानों की दशा और वाणी परिचित है।"
          ],
          "cells_en": [
            "Couplet 5",
            "صاحبِ عقل و فہم کو ناز ہے تیری ذات پر / نام سے تیرے دو جہاں واقفِ حال و قال ہے",
            "People of wisdom take pride in knowing You; both worlds recognize Your name in every state and utterance."
          ]
        },
        {
          "cells_hi": [
            "शेर 6",
            "لاکھ برس اگر کوئی حمد و ثنا تیری کرے / ہو سکے حق ادا تیرا، ممکن نہیں محال ہے",
            "यदि कोई इंसान लाख वर्षों तक भी तेरी प्रशंसा (हम्द-ओ-सना) करता रहे, तब भी तेरा पूरा हक़ अदा करना असंभव (मुहाल) है।"
          ],
          "cells_en": [
            "Couplet 6",
            "لاکھ برس اگر کوئی حمد و ثنا تیری کرے / ہو سکے حق ادا تیرا، ممکن نہیں محال ہے",
            "Even if someone praised You for a hundred thousand years, doing full justice to Your greatness would remain impossible."
          ]
        },
        {
          "cells_hi": [
            "शेर 7 (मक्ता)",
            "ظلمتِ دہر میں ہمیں نورِ سحر کی ہے تلاش / لطف و کرم کی ایک نظر مولا یہ عرضِ حال ہے — شبنمِ بے نوا کو بھی دے دے عروجِ بندگی / فکر و طلب کی راہ میں آج یہ پائمال ہے",
            "दुनिया के अंधकार (ज़ुल्मत-ए-दहर) में हमें सुबह के प्रकाश की तलाश है; शबनम कमाली विनम्र प्रार्थना करते हैं कि हे प्रभु, मुझ दीन-हीन बंदे को भी सच्ची बंदगी की ऊँचाई और नेक मक़सद में सफलता प्रदान कर।"
          ],
          "cells_en": [
            "Couplet 7 (Maqta)",
            "ظلمتِ دہر میں ہمیں نورِ سحر کی ہے تلاش / شبنمِ بے نوا کو بھی دے دے عروجِ بندگی",
            "Amid worldly darkness we seek the light of dawn; humble Shabnam prays for a glance of mercy and elevation in sincere devotion."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی — संपूर्ण सूची)\n- **ख़ालिक़ (خالق):** पैदा करने वाला, सृष्टिकर्ता।\n- **यज़्दाँ (یزداں):** ईश्वर, ख़ुदा (फ़ारसी शब्द)।\n- **ज़ुल-जलाल (ذوالجلال):** महान प्रताप और ऐश्वर्य वाला।\n- **यकता (یکتا):** अद्वितीय, अकेला, जिसके समान कोई न हो।\n- **बाबे-फ़ैज़ (بابِ فیض):** कृपा और अनुग्रह का दरवाज़ा।\n- **बज़्म-ए-कायनात (بزمِ کائنات):** संपूर्ण संसार की महफ़िल।\n- **नज़्म-ए-ज़िंदगी (نظمِ زندگی):** जीवन की सुव्यवस्थित प्रणाली।\n- **मुहाल (محال):** असंभव, नामुमकिन।\n- **ज़ुल्मत-ए-दहर (ظلمتِ دہر):** संसार का अंधकार / अज्ञान।\n- **शबनम-ए-बे-नवा (شبنمِ بے نوا):** दीन-हीन, विनम्र शबनम (शायर की आजिज़ी)।",
    "concept_md_en": "### Essential Chapter Glossary (Alfaz-o-Maani)\n- **Khaliq (خالق):** Creator of all existence.\n- **Yazdan (یزداں):** Persian title for God.\n- **Yakta (یکتا):** Singular, matchless.\n- **Baab-e-Faiz (بابِ فیض):** Gate of Divine bounty.\n- **Nazm-e-Zindagi (نظمِ زندگی):** Harmonious order of life.\n- **Muhaal (محال):** Impossible.\n- **Zulmat-e-Dahr (ظلمتِ دہر):** Darkness of the temporal world.\n- **Be-Nawa (بے نوا):** Humble, modest, without worldly boast.",
    "exam_tip_hi": "शेर 6 और मक्ता में प्रयुक्त शब्द **\"मुहाल (असंभव)\"** और **\"बाबे-फ़ैज़ (कृपा-द्वार)\"** सीधे ऑब्जेक्टिव व 2-अंकीय प्रश्नों में पूछे जाते हैं।",
    "exam_tip_en": "Keep **Muhaal (impossible)** and **Baab-e-Faiz (door of grace)** handy — both recur in BSEB OMR and short questions.",
    "glossary_terms": [
      {
        "term_hi": "यज़्दाँ (یزداں)",
        "term_en": "Yazdan",
        "pronunciation_hi": "यज़्-दाँ",
        "definition_hi": "ख़ुदा, परमात्मा (सृष्टि का स्वामी)।",
        "definition_en": "God, the Supreme Creator (Persian origin)."
      },
      {
        "term_hi": "नूर-ए-सहर (نورِ سحر)",
        "term_en": "Noor-e-Sahar",
        "pronunciation_hi": "नू-रे-स-हर",
        "definition_hi": "प्रातःकाल का प्रकाश, ज्ञान और आशा की किरण।",
        "definition_en": "Light of dawn; symbol of guidance and hope."
      }
    ],
    "quick_check": {
      "q_hi": "मक्ता में शबनम कमाली ने अपने लिए कौन-सा विनम्र विशेषण इस्तेमाल किया है?",
      "q_en": "Which humble epithet does Shabnam Kamali use for himself in the Maqta?",
      "answer_hi": "**शबनम-ए-बे-नवा (شبنمِ بے نوا)** — अर्थात् विनम्र, दीन-हीन शबनम।",
      "answer_en": "**Shabnam-e-Be-Nawa** (humble, voiceless servant Shabnam)."
    }
  },
  {
    "id": "urd1-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Q&A & BSEB Past-Year Questions",
    "analogy_hi": "बिहार बोर्ड की उर्दू परीक्षा में अधिकांश सवाल सीधे दरख़्शाँ पाठ के पीछे दिए **मुख़्तसर तरीन (अति लघु)**, **मुख़्तसर (लघु)** और **तवील (दीर्घ)** सवालात से आते हैं। इन्हें समझकर याद करने से आपका स्कोर 95+ पक्का होता है।",
    "analogy_en": "BSEB Urdu exams draw directly from the end-of-chapter Very Short (Mukhtasar Tareen), Short (Mukhtasar), and Long (Taweel) textbook exercises.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "दरख़्शाँ-2 पाठ 1 — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Darakhshan-2 Ch 1 — Complete Textbook Exercise Answer Bank",
      "caption_hi": "मुख़्तसर तरीन एवं मुख़्तसर सवालात के सटीक बोर्ड उत्तर",
      "caption_en": "Exact board-scoring solutions for textbook exercises",
      "headers_hi": [
        "वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Category",
        "Textbook Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख़्तसर तरीन 1",
            "शबनम कमाली कब पैदा हुए? (شبنم کمالی کب پیدا ہوئے؟)",
            "22 जुलाई 1938 ई. को (پوکھریرا، سیتامڑھی، بہار)।"
          ],
          "cells_en": [
            "Very Short 1",
            "When was Shabnam Kamali born?",
            "22 July 1938 in Pokhraira, Sitamarhi, Bihar."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 2",
            "शबनम कमाली कहाँ पैदा हुए? (کہاں پیدا ہوئے؟)",
            "बिहार के सीतामढ़ी ज़िले के पोखरेरा गाँव में।"
          ],
          "cells_en": [
            "Very Short 2",
            "Where was Shabnam Kamali born?",
            "Village Pokhraira, District Sitamarhi, Bihar."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 3",
            "शबनम कमाली का इंतिक़ाल कब हुआ? (انتقال کب ہوا؟)",
            "2004 ई. में (कुछ बोर्ड गाइड में 2006 भी दर्ज मिलता है, पर प्रामाणिक वर्ष 2004 है)।"
          ],
          "cells_en": [
            "Very Short 3",
            "When did Shabnam Kamali pass away?",
            "In 2004 (19 August 2004)."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 4",
            "कायनात की तख़्लीक़ किसने की? (کائنات کی تخلیق کس نے کی؟)",
            "अल्लाह तआला (خالقِ دو جہاں) ने कायनात की तख़्लीक़ की।"
          ],
          "cells_en": [
            "Very Short 4",
            "Who created the universe (Kayenaat)?",
            "Almighty Allah (Khaliq-e-Do-Jahan) created the universe."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 5",
            "इंसान की मुश्किलों को कौन हल करता है?",
            "अल्लाह तआला ही इंसान की तमाम मुश्किलों को हल करता है।"
          ],
          "cells_en": [
            "Very Short 5",
            "Who resolves all human hardships?",
            "Almighty Allah resolves every difficulty of humanity."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 6",
            "शबनम कमाली का असली नाम क्या है?",
            "मुस्तफ़ा रज़ा (مصطفیٰ رضا)।"
          ],
          "cells_en": [
            "Very Short 6",
            "What is Shabnam Kamali’s real name?",
            "Mustafa Raza (مصطفیٰ رضا)."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर (2M) 1",
            "हम्द किसे कहते हैं? पाँच जुमलों में लिखें।",
            "वह नज़्म जिसमें सिर्फ़ अल्लाह तआला की तारीफ़, अज़मत और सिफ़ात बयान की जाएँ, हम्द कहलाती है।"
          ],
          "cells_en": [
            "Short (2M) 1",
            "Define Hamd clearly.",
            "A devotional poem exclusively praising Allah’s glory, unity, and attributes."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर (2M) 2",
            "हम्द और मनक़बत में क्या बुनियादी फ़र्क़ है?",
            "हम्द में ख़ुदा की तारीफ़ होती है, जबकि मनक़बत में बुज़ुर्गाने-दीन व औलिया की तारीफ़ की जाती है।"
          ],
          "cells_en": [
            "Short (2M) 2",
            "Key difference between Hamd and Manqabat?",
            "Hamd praises Allah exclusively; Manqabat praises saints and spiritual elders."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक के मुख़्तसर व तवील सवालात के संपूर्ण मॉडल उत्तर\n1. **प्रश्न (मुख़्तसर — BSEB 2022, 2024):** *हम्द, नात और क़सीदा में क्या फ़र्क़ है?*\n   - **उत्तर:** **हम्द (حمد)** उस नज़्म को कहते हैं जिसमें सिर्फ़ अल्लाह तआला की तारीफ़ की जाए। **नात (نعت)** में हुज़ूर पैग़ंबर मुहम्मद (स.अ.व.) की तारीफ़ व सीरत बयान की जाती है। **क़सीदा (قصیدہ)** में किसी बादशाह, अमीर या दुनियावी शख़्सियत की मदह (प्रशंसा) की जाती है।\n2. **प्रश्न (मुख़्तसर — BSEB 2023):** *शबनम कमाली की तीन नातिया मजमूओं के नाम लिखें।*\n   - **उत्तर:** शबनम कमाली के प्रमुख नातिया मजमूए हैं: (1) *अनवार-ए-अक़ीदत (انوارِ عقیدت)*, (2) *रियाज़-ए-अक़ीदत (ریاضِ عقیدت)*, (3) *ज़िया-ए-अक़ीदत (ضیائے عقیدت)*, (4) *फ़िरदौस-ए-अक़ीदत* और (5) *सहबा-ए-अक़ीदत*।\n3. **प्रश्न (तवील — 5 अंक, BSEB 2021, 2024):** *शामिल-ए-निसाब हम्द का ख़ुलासा अपने अल्फ़ाज़ में लिखें।*\n   - **उत्तर:** शबनम कमाली की हम्द **\"حمدِ خدائے عزّوجل\"** में अल्लाह तआला की अज़मत और रज़्ज़ाक़ी को निहायत अक़ीदत से पेश किया गया है। शायर फ़रमाते हैं कि ख़ुदा दोनों जहानों का पैदा करने वाला, यकता और बेमिसाल है। उसी के बाबे-फ़ैज़ से हर मख़लूक़ को रिज़्क़ मिलता है और ज़िंदगी-मौत का निज़ाम उसी के हुक्म से क़ायम है। यह पूरी कायनात उसकी क़ुदरत का आईना है। इंसान लाख बरस भी उसकी तारीफ़ करे तो उसका हक़ अदा नहीं कर सकता। अंत में शबनम कमाली अपनी आजिज़ी ज़ाहिर करते हुए दुनिया की ज़ुल्मत में नूर-ए-सहर और नेक मक़सद में कामयाबी की दुआ माँगते हैं।",
    "concept_md_en": "### Complete Short & Long Textbook Solutions (BSEB PYQs)\n1. **Q (Short — BSEB 2022, 2024):** *Differentiate Hamd, Naat, and Qasida.*\n   - **Ans:** **Hamd** praises Almighty Allah alone; **Naat** praises Prophet Muhammad (PBUH); **Qasida** praises (or satirizes) a worldly ruler or prominent person.\n2. **Q (Short — BSEB 2023):** *Name three poetic collections by Shabnam Kamali.*\n   - **Ans:** *Anwar-e-Aqeedat*, *Riyaz-e-Aqeedat*, and *Ziya-e-Aqeedat* (also *Firdaus-e-Aqeedat* and *Sahba-e-Aqeedat*).\n3. **Q (Long 5M — BSEB 2021, 2024):** *Write the summary (Khulasa) of the prescribed Hamd.*\n   - **Ans:** Shabnam Kamali’s *Hamd-e-Khuda-e-Azz-o-Jal* celebrates Allah as the matchless Creator and Sustainer of both worlds. From His door of grace every creature receives sustenance, and the entire order of life and death obeys His command. The universe reflects His beauty, yet human praise across a lakh years can never repay His grace. In the closing verse, the poet humbly prays for spiritual light amid worldly darkness and success in noble intentions.",
    "exam_tip_hi": "परीक्षा में **तवील (5M)** सवाल में कम से कम 2 उर्दू मूल शब्दों (जैसे *ख़ालिक़-ए-दो-जहाँ, बाबे-फ़ैज़, ज़ुल-जलाल*) का उल्लेख करने से परीक्षक तुरंत पूरे 5/5 अंक देते हैं।",
    "exam_tip_en": "Including authentic Urdu terms (*Khaliq-e-Do-Jahan, Baab-e-Faiz, Zul-Jalal*) in 5-mark answers ensures top examiner scores.",
    "glossary_terms": [
      {
        "term_hi": "तख़्लीक़ (تخلیق)",
        "term_en": "Takhleeq",
        "pronunciation_hi": "तख़्-लीक़",
        "definition_hi": "सृजन या रचना (अल्लाह ने कायनात की तख़्लीक़ की)।",
        "definition_en": "Creation / bringing into existence."
      },
      {
        "term_hi": "ख़ुलासा (خلاصہ)",
        "term_en": "Khulasa",
        "pronunciation_hi": "ख़ु-ला-सा",
        "definition_hi": "किसी नज़्म या सबक़ का संक्षिप्त और पूर्ण सारांश।",
        "definition_en": "Concise yet complete summary of a poem or prose lesson."
      }
    ],
    "quick_check": {
      "q_hi": "दरख़्शाँ भाग-2 के पहले पाठ के शायर कौन हैं और इसकी सिन्फ़ क्या है?",
      "q_en": "Who wrote Chapter 1 of Darakhshan Part-2 and what is its literary genre?",
      "answer_hi": "शायर: **शबनम कमाली (شبنم کمالی)** | सिन्फ़: **हम्द (حمد)**।",
      "answer_en": "Poet: **Shabnam Kamali** | Genre: **Hamd**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "शायर व असली नाम",
      "fact_hi": "शबनम कमाली — असली नाम: मुस्तफ़ा रज़ा (مصطفیٰ رضا)।",
      "fact_en": "Shabnam Kamali — Real name: Mustafa Raza."
    },
    {
      "tag": "जन्म व स्थान",
      "fact_hi": "22 जुलाई 1938, गाँव पोखरेरा, ज़िला सीतामढ़ी (बिहार); इंतिक़ाल: 2004।",
      "fact_en": "Born 22 July 1938, Pokhraira, Sitamarhi, Bihar; died 2004."
    },
    {
      "tag": "5 नातिया मजमूए",
      "fact_hi": "अनवार-ए-अक़ीदत, रियाज़-ए-अक़ीदत, ज़िया-ए-अक़ीदत, फ़िरदौस-ए-अक़ीदत, सहबा-ए-अक़ीदत।",
      "fact_en": "Five famous devotional collections all ending in \"-e-Aqeedat\"."
    },
    {
      "tag": "सिन्फ़ पहचान",
      "fact_hi": "हम्द (अल्लाह), नात (रसूल), मनक़बत (बुज़ुर्गान-ए-दीन), क़सीदा (बादशाह/अमीर)।",
      "fact_en": "Hamd (Allah), Naat (Prophet), Manqabat (Saints), Qasida (Kings)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "शबनम कमाली का जन्म-ज़िला पटना या दरभंगा लिख देना।",
      "mistake_en": "Mistaking Sitamarhi for Patna or Darbhanga.",
      "fix_hi": "हमेशा याद रखें: **पोखरेरा गाँव, ज़िला सीतामढ़ी (बिहार)**।",
      "fix_en": "Remember exact birthplace: **Pokhraira, Sitamarhi, Bihar**."
    },
    {
      "mistake_hi": "हम्द और नात की परिभाषा आपस में मिला देना।",
      "mistake_en": "Confusing Hamd with Naat.",
      "fix_hi": "हम्द = सिर्फ़ **अल्लाह** की तारीफ़; नात = **हुज़ूर पैग़ंबर मुहम्मद (स.अ.व.)** की तारीफ़।",
      "fix_en": "Hamd praises **Allah** exclusively; Naat praises **Prophet Muhammad (PBUH)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "हम्द, नात और मनक़बत का अंतर",
      "topic_en": "Difference among Hamd, Naat & Manqabat",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "हम्द का ख़ुलासा व शबनम कमाली की जीवनी",
      "topic_en": "Summary of Hamd & Poet Biography",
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
  'bseb-10-mil-ur-ch1',
  2,
  'छात्र शबनम कमाली की हम्द का शुद्ध उच्चारण (तलफ़्फ़ुज़) के साथ सस्वर वाचन कर सकेंगे, हम्द-नात-मनक़बत-क़सीदा में अंतर स्पष्ट करेंगे और अशआर की तशरीह व अभ्यास प्रश्न हल करेंगे।',
  'Students will recite the Hamd with accurate Urdu pronunciation, distinguish Hamd/Naat/Manqabat/Qasida, and write full-marks verse explanations and textbook answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "आदर्श सस्वर वाचन, शायर परिचय और कठिन अल्फ़ाज़",
    "phase_en": "Model Recitation, Poet Introduction & Vocabulary",
    "teacher_action_hi": "शिक्षक हम्द के सभी अशआर का स्पष्ट नुक़्ता (क़, ख़, ज़, फ़) के साथ तरन्नुम में वाचन करें। ब्लैकबोर्ड पर शबनम कमाली (मुस्तफ़ा रज़ा, सीतामढ़ी, 1938) और पाँचों अक़ीदत मजमूओं का चार्ट बनाएँ।",
    "teacher_action_en": "Recite the Hamd rhythmically highlighting Urdu nuqta sounds. Draw Shabnam Kamali’s Sitamarhi timeline and 5 Aqeedat books on the board.",
    "student_check_hi": "3 छात्रों से पूछें: \"हम्द में किसकी तारीफ़ होती है?\" और \"शबनम कमाली का असली नाम क्या है?\"",
    "student_check_en": "Cold-call 3 students: Who is praised in Hamd? What was Shabnam Kamali’s real name?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अशआर की तशरीह, सिन्फ़ तालिका व बोर्ड लेखन अभ्यास",
    "phase_en": "Verse Tashreeh, Genre Table & Board Answer Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर हम्द-नात-मनक़बत-क़सीदा के 4 कॉलम बनाकर अंतर समझाएँ। इसके बाद मतला और मक्ता की 3-कदम तशरीह कॉपी पर लिखवाएँ और मुख़्तसर तरीन सवालों की मौखिक ड्रिल कराएँ।",
    "teacher_action_en": "Compare the 4 praise genres in a 4-column board table, guide 3-step Tashreeh of the opening/closing verses, and run an oral Q&A drill.",
    "student_check_hi": "प्रत्येक छात्र से \"हम्द और मनक़बत में फ़र्क़\" दो शुद्ध वाक्यों में लिखवाकर जाँचें।",
    "student_check_en": "Check every student’s 2-sentence written distinction between Hamd and Manqabat."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड हम्द मास्टर बॉक्स (حمدِ خدائے عزّوجل)",
    "heading_en": "Blackboard Hamd Quick Reference Box",
    "points_hi": [
      "शायर: शबनम कमाली (असली नाम: मुस्तफ़ा रज़ा) | जन्म: 22 जुलाई 1938, पोखरेरा (सीतामढ़ी)",
      "मजमूए: अनवार, रियाज़, ज़िया, फ़िरदौस, सहबा (-ए-अक़ीदत)",
      "हम्द = अल्लाह की तारीफ़ | नात = रसूल की तारीफ़ | मनक़बत = बुज़ुर्गों की तारीफ़ | क़सीदा = बादशाह/अमीर की मदह",
      "मुख्य अल्फ़ाज़: ख़ालिक़ (सृष्टिकर्ता), बाबे-फ़ैज़ (कृपा-द्वार), मुहाल (असंभव), ज़ुल्मत (अंधेरा)"
    ],
    "points_en": [
      "Poet: Shabnam Kamali (Mustafa Raza) | Born 22 July 1938, Pokhraira, Sitamarhi",
      "Collections: Anwar, Riyaz, Ziya, Firdaus, Sahba (-e-Aqeedat)",
      "Hamd (Allah) | Naat (Prophet) | Manqabat (Saints) | Qasida (Rulers)",
      "Key Terms: Khaliq, Baab-e-Faiz, Muhaal, Zulmat"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "सिन्फ़ पहचानो — 5-मिनट मौखिक रिले (صنف پہچانو)",
    "title_en": "Spot the Poetic Genre — 5-Min Oral Relay",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड पर लिखे 4 नाम: हम्द, नात, मनक़बत, क़सीदा",
    "materials_en": "Chalkboard displaying the 4 genre names",
    "steps_hi": "शिक्षक एक विषय बोलें (जैसे \"हज़रत ख़्वाजा ग़रीब नवाज़ की शान में नज़्म\" या \"सृष्टि के रचयिता की स्तुति\") और छात्रों की पंक्तियाँ बारी-बारी से सही उर्दू सिन्फ़ व अर्थ बताएँ।",
    "steps_en": "Teacher announces a praise theme; student rows alternate naming the exact Urdu genre and defining it in one sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "शबनम कमाली के जीवन के 5 मुख्य तथ्य और पाठ के 8 कठिन उर्दू शब्दों के अर्थ कॉपी में लिखें।",
    "task_en": "Write 5 biographical facts on Shabnam Kamali and 8 glossary meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "हम्द, नात और मनक़बत का अंतर लिखें तथा पाठ्यपुस्तक के सभी 6 मुख़्तसर तरीन सवाल हल करें।",
    "task_en": "Write the differences among Hamd, Naat, Manqabat and solve all 6 very-short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "हम्द के मतला और मक्ता की 3-कदम सप्रसंग तशरीह अपने शब्दों में लिखें।",
    "task_en": "Write a 3-step contextual Tashreeh of the opening and closing couplets."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र नुक़्ते वाले अक्षरों (क़, ख़, ज़, फ़) को सामान्य क, ख, ज, फ की तरह बोलकर वर्तनी (इमला) ग़लत कर देते हैं।",
    "misconception_en": "Students ignore Urdu nuqta pronunciation (q, kh, z, f), leading to spelling mistakes.",
    "correction_hi": "ख़ालिक़, रिज़्क़, फ़ैज़ और ज़ुल्मत का सस्वर अभ्यास कराकर नुक़्ते की ध्वनि व अर्थ-भेद समझाएँ।",
    "correction_en": "Drill vocal contrast on Khaliq, Rizq, Faiz, and Zulmat to build accurate Urdu orthography."
  },
  {
    "misconception_hi": "छात्र नात और मनक़बत को एक ही समझ लेते हैं।",
    "misconception_en": "Students confuse Naat with Manqabat.",
    "correction_hi": "स्पष्ट करें कि नात केवल पैग़ंबर मुहम्मद (स.अ.व.) के लिए है, जबकि मनक़बत औलिया व बुज़ुर्गाने-दीन के लिए।",
    "correction_en": "Clarify that Naat is strictly for Prophet Muhammad (PBUH), whereas Manqabat honors saints and spiritual elders."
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
    '10000012-0001-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'शबनम कमाली परिचय', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'शबनम कमाली का असली नाम, जन्म-तिथि और जन्म-स्थान क्या है?',
    'What are Shabnam Kamali’s real name, birth date, and birthplace?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "شبنَم کمالی (शबनम कमाली) — असली नाम, जन्म-तिथि, जन्म-स्थान और 2 मजमूए बताएँ।",
  "front_en": "Shabnam Kamali — Recall real name, birth date, birthplace, and 2 collections.",
  "back_hi": "असली नाम: मुस्तफ़ा रज़ा (مصطفیٰ رضا) · जन्म: 22 जुलाई 1938, पोखरेरा (सीतामढ़ी, बिहार) · मजमूए: अनवार-ए-अक़ीदत, रियाज़-ए-अक़ीदत।",
  "back_en": "Real name: Mustafa Raza · Born: 22 July 1938, Pokhraira (Sitamarhi, Bihar) · Books: Anwar-e-Aqeedat, Riyaz-e-Aqeedat.",
  "pronunciation_hi": "मु-स्त-फ़ा र-ज़ा · पो-ख-रे-रा, सी-ता-म-ढ़ी",
  "mnemonic_hi": "ट्रिक: \"सीतामढ़ी के मुस्तफ़ा = शबनम, पाँचों किताबों में अक़ीदत!\"",
  "mnemonic_en": "Tip: Sitamarhi’s Mustafa = Shabnam, all 5 books end in \"-e-Aqeedat\"!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'असफ़ाफ़-ए-सुख़न फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हम्द, नात, मनक़बत और क़सीदा में क्या अंतर है?',
    'Distinguish Hamd, Naat, Manqabat, and Qasida.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "حمد (हम्द) · نعت (नात) · منقبت (मनक़बत) · قصیدہ (क़सीदा) — किसमें किसकी तारीफ़ होती है?",
  "front_en": "Hamd · Naat · Manqabat · Qasida — Who is praised in each?",
  "back_hi": "हम्द = अल्लाह तआला · नात = हुज़ूर पैग़ंबर (स.अ.व.) · मनक़बत = बुज़ुर्गाने-दीन व औलिया · क़सीदा = बादशाह या किसी बड़े शख़्स की मदह।",
  "back_en": "Hamd = Almighty Allah · Naat = Prophet Muhammad (PBUH) · Manqabat = Saints/Imams · Qasida = Kings or dignitaries.",
  "pronunciation_hi": "हम्द · नात · मन-क़-बत · क़-सी-दा",
  "mnemonic_hi": "याद रखें: ह-ना-म-क़ = ख़ुदा → नबी → औलिया → बादशाह!",
  "mnemonic_en": "Ladder: Allah (Hamd) -> Prophet (Naat) -> Saints (Manqabat) -> Kings (Qasida)."
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'सिन्फ़ व शब्दार्थ मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के उर्दू शब्दों को स्तंभ B के सही अर्थ से मिलाएँ:',
    'Match each Urdu term in Column A with its exact meaning in Column B:',
    NULL, NULL,
    'हम्द में प्रयुक्त शब्दों के सही भाव पहचानें।', 'Recall the exact meanings from Chapter 1 Hamd.',
    'हम्द = ख़ुदा की तारीफ़, बाबे-फ़ैज़ = कृपा का द्वार, मुहाल = असंभव, ज़ुल्मत-ए-दहर = संसार का अंधकार।', 'Each Urdu literary term pairs with its exact textbook meaning.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही उर्दू-हिंदी जोड़े मिलाएँ",
  "instruction_en": "Match Urdu terms with their meanings",
  "pairs": [
    {
      "id": "u1-m1",
      "left_hi": "حمد (हम्द)",
      "left_en": "Hamd",
      "right_hi": "अल्लाह तआला की तारीफ़",
      "right_en": "Praise of Almighty Allah"
    },
    {
      "id": "u1-m2",
      "left_hi": "بابِ فیض (बाबे-फ़ैज़)",
      "left_en": "Baab-e-Faiz",
      "right_hi": "कृपा और रिज़्क़ का द्वार",
      "right_en": "Door of Divine bounty"
    },
    {
      "id": "u1-m3",
      "left_hi": "محال (मुहाल)",
      "left_en": "Muhaal",
      "right_hi": "असंभव / नामुमकिन",
      "right_en": "Impossible"
    },
    {
      "id": "u1-m4",
      "left_hi": "ظلمتِ دہر (ज़ुल्मत-ए-दहर)",
      "left_en": "Zulmat-e-Dahr",
      "right_hi": "संसार का अंधकार",
      "right_en": "Darkness of the world"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही उर्दू-हिंदी परिभाषा वाक्य सजाएँ: "हम्द में अल्लाह तआला की तारीफ़ की जाती है"',
    'Arrange the accurate definition of Hamd in proper order:',
    NULL, NULL,
    '"हम्द में" से शुरू करें और क्रिया "की जाती है" अंत में रखें।', 'Start with "हम्द में" and finish with "की जाती है".',
    'सही वाक्य: "हम्द में अल्लाह तआला की तारीफ़ की जाती है"।', 'Correct sentence: "हम्द में अल्लाह तआला की तारीफ़ की जाती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हम्द की सही परिभाषा बनाएँ",
  "prompt_en": "Build the exact definition of Hamd",
  "grammar_formula": "सिन्फ़ (हम्द में) + विषय (अल्लाह तआला की) + कर्म (तारीफ़) + क्रिया",
  "tokens": [
    "हम्द",
    "में",
    "अल्लाह",
    "तआला",
    "की",
    "तारीफ़",
    "की",
    "जाती",
    "है"
  ],
  "distractors": [
    "बादशाह",
    "शिकायत"
  ],
  "correct_sentence": "हम्द में अल्लाह तआला की तारीफ़ की जाती है",
  "pronunciation_hi": "हम्द में अ-ल्लाह त-आ-ला की ता-रीफ़ की जा-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही शेर-पंक्ति सजाएँ: "ख़ालिक़-ए-दो-जहाँ तेरे ही बाबे-फ़ैज़ से सबको रिज़्क़ मिलता है"',
    'Assemble the core statement from Couplet 2 of the Hamd:',
    NULL, NULL,
    '"तेरे ही बाबे-फ़ैज़ से" से वाक्य आरंभ करें।', 'Begin with "तेरे ही बाबे-फ़ैज़ से" and end with "मिलता है".',
    'सही क्रम: "तेरे ही बाबे-फ़ैज़ से दोनों जहाँ को रिज़्क़ मिलता है"।', 'Correct sequence: "तेरे ही बाबे-फ़ैज़ से दोनों जहाँ को रिज़्क़ मिलता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हम्द के दूसरे शेर का मुख्य भाव सजाएँ",
  "prompt_en": "Assemble the meaning of Couplet 2",
  "grammar_formula": "स्रोत (तेरे ही बाबे-फ़ैज़ से) + प्राप्तकर्ता (दोनों जहाँ को) + कर्म (रिज़्क़) + क्रिया",
  "tokens": [
    "तेरे",
    "ही",
    "बाबे-फ़ैज़",
    "से",
    "दोनों",
    "जहाँ",
    "को",
    "रिज़्क़",
    "मिलता",
    "है"
  ],
  "distractors": [
    "अंधेरा",
    "छिनता"
  ],
  "correct_sentence": "तेरे ही बाबे-फ़ैज़ से दोनों जहाँ को रिज़्क़ मिलता है",
  "pronunciation_hi": "ते-रे ही बा-बे-फ़ैज़ से दो-नों ज-हाँ को रिज़्क़ मि-ल-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'संदर्भ प्रयोगशाला (तशरीह)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड परीक्षा में "हम्द और मनक़बत में क्या फ़र्क़ है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Pick the highest-scoring BSEB 2-mark answer distinguishing Hamd and Manqabat:',
    NULL, NULL,
    'दोनों की सटीक और अलग-अलग परिभाषा वाला उत्तर खोजें।', 'Look for the response that accurately defines both Allah’s praise and saints’ praise.',
    'हम्द केवल अल्लाह तआला की तारीफ़ है और मनक़बत बुज़ुर्गाने-दीन व औलिया की तारीफ़ — यही सटीक उत्तर पूरे 2 अंक दिलाता है।', 'Precisely separating Hamd (Allah) from Manqabat (saints/elders) secures full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: हम्द बनाम मनक़बत (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Hamd vs Manqabat (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर बिहार बोर्ड की मार्किंग स्कीम के अनुसार पूरे 2/2 अंक पाएगा?",
  "prompt_en": "Which answer strictly meets the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "हम्द उस नज़्म को कहते हैं जिसमें सिर्फ़ अल्लाह तआला की तारीफ़ की जाए, जबकि मनक़बत में बुज़ुर्गाने-दीन और औलिया-ए-कराम की तारीफ़ की जाती है।",
      "label_en": "Hamd is a poem exclusively praising Almighty Allah, whereas Manqabat praises spiritual elders and saints."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "हम्द और मनक़बत दोनों में केवल बादशाहों और अमीरों की शान में शायरी लिखी जाती है।",
      "label_en": "Both Hamd and Manqabat praise worldly kings and wealthy patrons."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "हम्द एक कहानी (अफ़साना) है और मनक़बत एक ड्रामा है।",
      "label_en": "Hamd is a short story and Manqabat is a stage drama."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "हम्द केवल दुख व्यक्त करने के लिए और मनक़बत हँसी-मज़ाक़ के लिए लिखी जाती है।",
      "label_en": "Hamd expresses mourning while Manqabat is humorous satire."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'शबनम कमाली असली नाम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'शबनम कमाली का असली नाम (اصل نام) क्या था?',
    'What was the real name of poet Shabnam Kamali?',
    $json$[{"key":"A","text_hi":"अहमद रज़ा (احمد رضا)","text_en":"Ahmad Raza"},{"key":"B","text_hi":"मुस्तफ़ा रज़ा (مصطفیٰ رضا)","text_en":"Mustafa Raza"},{"key":"C","text_hi":"हसन रज़ा (حسن رضا)","text_en":"Hasan Raza"},{"key":"D","text_hi":"हामिद रज़ा (حامد رضا)","text_en":"Hamid Raza"}]$json$::jsonb, 'B',
    'दरख़्शाँ पाठ 1 के शायर-परिचय की पहली पंक्ति याद करें।', 'Recall the opening line of Shabnam Kamali’s biography in Darakhshan-2.',
    'शबनम कमाली का असली नाम मुस्तफ़ा रज़ा था और "शबनम" उनका तख़ल्लुस था।', 'Shabnam Kamali’s real name was Mustafa Raza.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'जन्म-स्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'शबनम कमाली बिहार के किस ज़िले में पैदा हुए थे?',
    'In which district of Bihar was Shabnam Kamali born?',
    $json$[{"key":"A","text_hi":"सीतामढ़ी (سیتامڑھی)","text_en":"Sitamarhi"},{"key":"B","text_hi":"पटना (پٹنہ)","text_en":"Patna"},{"key":"C","text_hi":"मुज़फ़्फ़रपुर (مظفرپور)","text_en":"Muzaffarpur"},{"key":"D","text_hi":"दरभंगा (دربھنگہ)","text_en":"Darbhanga"}]$json$::jsonb, 'A',
    'गाँव पोखरेरा किस ज़िले में स्थित है?', 'Which Bihar district is home to village Pokhraira?',
    'शबनम कमाली 22 जुलाई 1938 को सीतामढ़ी ज़िले के पोखरेरा गाँव में पैदा हुए थे।', 'He was born in Pokhraira village, Sitamarhi district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'सिन्फ़-ए-सुख़न MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'जिस नज़्म में ख़ुदा (अल्लाह तआला) की तारीफ़ की जाए, उसे क्या कहते हैं?',
    'What is a poem written in praise of Almighty Allah called?',
    $json$[{"key":"A","text_hi":"नात (نعت)","text_en":"Naat"},{"key":"B","text_hi":"मनक़बत (منقبت)","text_en":"Manqabat"},{"key":"C","text_hi":"हम्द (حمد)","text_en":"Hamd"},{"key":"D","text_hi":"मर्सिया (مرثیہ)","text_en":"Marsiya"}]$json$::jsonb, 'C',
    'दरख़्शाँ भाग-2 का सबसे पहला सबक़ यही सिन्फ़ है।', 'This is the very first genre appearing in Darakhshan Part-2.',
    'अल्लाह तआला की तारीफ़ में लिखी गई नज़्म को हम्द (حمد) कहते हैं।', 'A poem glorifying Allah is called Hamd.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'हम्द विषयवस्तु MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'शबनम कमाली की हम्द के अनुसार "बाबे-फ़ैज़ (بابِ فیض)" से दोनों जहाँ को क्या मिलता है?',
    'According to the Hamd, what do both worlds receive from Allah’s Baab-e-Faiz?',
    $json$[{"key":"A","text_hi":"दौलत और ताज","text_en":"Crowns and gold"},{"key":"B","text_hi":"अंधेरा और ग़म","text_en":"Darkness and grief"},{"key":"C","text_hi":"सिर्फ़ किताबें","text_en":"Only books"},{"key":"D","text_hi":"रिज़्क़ (رزق / रोज़ी-रोटी)","text_en":"Rizq (sustenance)"}]$json$::jsonb, 'D',
    'शेर 2 याद करें: "तेरे ही बाबे-फ़ैज़ से मिलता है दो जहाँ को..."', 'Complete Couplet 2: "Tere hi baab-e-faiz se milta hai do jahan ko..."',
    'शेर 2 में स्पष्ट है कि ख़ुदा के बाबे-फ़ैज़ (कृपा-द्वार) से दोनों जहानों को रिज़्क़ मिलता है।', 'Couplet 2 explicitly states that both worlds receive Rizq (sustenance) from Baab-e-Faiz.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'नातिया मजमूआ MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'इनमें से कौन-सा मजमूआ शबनम कमाली का नहीं है?',
    'Which of the following books is NOT written by Shabnam Kamali?',
    $json$[{"key":"A","text_hi":"अनवार-ए-अक़ीदत (انوارِ عقیدت)","text_en":"Anwar-e-Aqeedat"},{"key":"B","text_hi":"गुलज़ार-ए-नसीम (گلزارِ نسیم)","text_en":"Gulzar-e-Naseem"},{"key":"C","text_hi":"रियाज़-ए-अक़ीदत (ریاضِ عقیدت)","text_en":"Riyaz-e-Aqeedat"},{"key":"D","text_hi":"ज़िया-ए-अक़ीदत (ضیائے عقیدت)","text_en":"Ziya-e-Aqeedat"}]$json$::jsonb, 'B',
    'शबनम कमाली के सभी प्रसिद्ध मजमूओं के अंत में "अक़ीदत" जुड़ा होता है।', 'Notice which title does NOT follow the "-e-Aqeedat" naming pattern.',
    'गुलज़ार-ए-नसीम दयाशंकर नसीम की मशहूर मसनवी है, जबकि बाक़ी तीनों शबनम कमाली के नातिया मजमूए हैं।', 'Gulzar-e-Naseem is a famous Masnavi by Dayashankar Naseem, not by Shabnam Kamali.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'Exam Pool: जन्म-वर्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'शबनम कमाली किस ईस्वी वर्ष में पैदा हुए थे?',
    'In which year was Shabnam Kamali born?',
    $json$[{"key":"A","text_hi":"1938 ई.","text_en":"1938"},{"key":"B","text_hi":"1911 ई.","text_en":"1911"},{"key":"C","text_hi":"1945 ई.","text_en":"1945"},{"key":"D","text_hi":"1925 ई.","text_en":"1925"}]$json$::jsonb, 'A',
    'जन्म-तिथि 22 जुलाई 1938 है।', 'He was born on 22 July 1938 in Sitamarhi.',
    'शबनम कमाली की पैदाइश 22 जुलाई 1938 को पोखरेरा (सीतामढ़ी) में हुई।', 'Shabnam Kamali was born on 22 July 1938.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'Exam Pool: मनक़बत पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'जिस नज़्म में बुज़ुर्गाने-दीन व औलिया-ए-कराम की तारीफ़ की जाए, उसे क्या कहते हैं?',
    'What is a poem praising saints and spiritual elders called?',
    $json$[{"key":"A","text_hi":"हम्द (حمد)","text_en":"Hamd"},{"key":"B","text_hi":"क़सीदा (قصیدہ)","text_en":"Qasida"},{"key":"C","text_hi":"मनक़बत (منقبت)","text_en":"Manqabat"},{"key":"D","text_hi":"ग़ज़ल (غزل)","text_en":"Ghazal"}]$json$::jsonb, 'C',
    'औलिया और बुज़ुर्गों की शान में लिखी जाने वाली सिन्फ़।', 'Recall the genre specifically devoted to spiritual saints and Imams.',
    'बुज़ुर्गाने-दीन की तारीफ़ में लिखी जाने वाली नज़्म को मनक़बत कहते हैं।', 'Manqabat is dedicated to praising saints and spiritual elders.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'Exam Pool: शब्दार्थ मुहाल', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'हम्द में प्रयुक्त शब्द "ज़ुल्मत-ए-दहर (ظلمتِ دہر)" में "ज़ुल्मत" का सही अर्थ क्या है?',
    'What does the word "Zulmat" mean in the phrase "Zulmat-e-Dahr"?',
    $json$[{"key":"A","text_hi":"सुबह की रोशनी","text_en":"Morning light"},{"key":"B","text_hi":"फूलों का बाग़","text_en":"Garden of flowers"},{"key":"C","text_hi":"ऊँचा पहाड़","text_en":"High mountain"},{"key":"D","text_hi":"अंधेरा / तारीकी","text_en":"Darkness"}]$json$::jsonb, 'D',
    'यह "नूर" (प्रकाश) का ठीक विलोम (मुतज़ाद) शब्द है।', 'It is the exact antonym of "Noor" (light).',
    '"ज़ुल्मत" का अर्थ अंधेरा या तारीकी होता है और "नूर-ए-सहर" उसका विलोम प्रकाश है।', 'Zulmat means darkness, contrasted with Noor-e-Sahar (light of dawn).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'हम्द और नात में क्या बुनियादी फ़र्क़ है? स्पष्ट लिखें।',
    'What is the fundamental difference between Hamd and Naat? Explain clearly.',
    NULL, NULL,
    'दोनों की 1-1 सटीक परिभाषा लिखें और उदाहरण दें।', 'Define both genres concisely and identify who is praised in each.',
    NULL, NULL,
    '**हम्द (حمد)** और **नात (نعت)** दोनों उर्दू की पाक तारीफ़ी असनाफ़ हैं, लेकिन इनका विषय अलग है:
1. **हम्द:** वह नज़्म जिसमें केवल **अल्लाह तआला (ईश्वर)** की तारीफ़, अज़मत, क़ुदरत और नेमतों का बयान किया जाए (जैसे शबनम कमाली की *हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल*)।
2. **नात:** वह नज़्म जिसमें **हुज़ूर पैग़ंबर मुहम्मद (स.अ.व.)** की तारीफ़, सीरत और मोहब्बत का बयान किया जाए।', '**Hamd** and **Naat** are both devotional Urdu poetic genres, differing in their subject of praise:
1. **Hamd:** A poem praising **Almighty Allah** exclusively — His creation, majesty, and sustenance (e.g., Shabnam Kamali’s *Hamd-e-Khuda-e-Azz-o-Jal*).
2. **Naat:** A poem praising **Prophet Muhammad (PBUH)**, his noble character, and message.',
    $json$[{"cue_hi":"हम्द = सिर्फ़ अल्लाह तआला की तारीफ़","cue_en":"Hamd = Praise of Allah alone"},{"cue_hi":"नात = हुज़ूर पैग़ंबर मुहम्मद (स.अ.व.) की तारीफ़","cue_en":"Naat = Praise of Prophet Muhammad (PBUH)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"हम्द की सटीक परिभाषा व उदाहरण लिखने पर","criterion_en":"Accurate definition and example of Hamd"},{"step_no":2,"marks":1,"criterion_hi":"नात की सटीक परिभाषा द्वारा स्पष्ट अंतर बताने पर","criterion_en":"Accurate definition contrasting Naat"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0001-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch1', 'तवील सवाल — ख़ुलासा (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'शबनम कमाली की हम्द "ख़ुदा-ए-अज़्ज़-ओ-जल" का केंद्रीय भाव (ख़ुलासा) और शायर की विशेषताएँ लिखें।',
    'Write the central summary (Khulasa) of Shabnam Kamali’s Hamd and highlight the poet’s qualities.',
    NULL, NULL,
    'परिचय → ख़ुदा की सिफ़ात → बाबे-फ़ैज़ व क़ुदरत → मक्ता की दुआ — चार चरणों में लिखें।', 'Structure in 4 parts: Poet intro, Divine attributes, Universal order, and Closing prayer.',
    NULL, NULL,
    '**"हम्द-ए-ख़ुदा-ए-अज़्ज़-ओ-जल" (حمدِ خدائے عزّوجل)** दरख़्शाँ भाग-2 का प्रथम पाठ है, जिसे बिहार के सीतामढ़ी ज़िले के मशहूर शायर **शबनम कमाली (मुस्तफ़ा रज़ा)** ने लिखा है।

1. **ख़ुदा की अज़मत और एकता:** शायर फ़रमाते हैं कि अल्लाह दोनों जहानों का पैदा करने वाला (ख़ालिक़-ए-दो-जहाँ), ज़ुल-जलाल और बेमिसाल है। उसका कोई शरीक नहीं।
2. **रिज़्क़ और जीवन-व्यवस्था:** उसी के बाबे-फ़ैज़ से पूरी सृष्टि को रिज़्क़ मिलता है। ज़िंदगी और मौत का सारा निज़ाम केवल उसी के हुक्म से क़ायम है।
3. **कायनात और अक़्ल की सीमा:** पूरा ब्रह्माण्ड उसकी क़ुदरत का आईना है। इंसान लाख बरस भी उसकी तारीफ़ करे तो उसका हक़ अदा करना मुहाल (असंभव) है।
4. **मक्ता की विनम्र दुआ:** अंत में शबनम कमाली खुद को "शबनम-ए-बे-नवा" कहकर दुनिया की ज़ुल्मत में नूर-ए-सहर और नेक मक़सद में कामयाबी की दुआ करते हैं। उनकी ज़बान निहायत सादा, मीठी और अक़ीदत से भरी है।', '**"Hamd-e-Khuda-e-Azz-o-Jal"** is the opening chapter of *Darakhshan Part-2*, authored by **Shabnam Kamali (Mustafa Raza)** of Sitamarhi, Bihar.

1. **Creator’s Majesty & Unity:** The poet glorifies Allah as *Khaliq-e-Do-Jahan* — singular, supreme, and matchless without any partner.
2. **Sustenance & Order of Life:** Both worlds receive *Rizq* from His *Baab-e-Faiz*, and all life and death abide by His command.
3. **Mirror of Creation & Limit of Praise:** The universe reflects His beauty; praising Him even for a hundred thousand years cannot do full justice to His greatness.
4. **Humble Closing Prayer & Style:** Calling himself *Shabnam-e-Be-Nawa*, the poet prays for dawn’s light amid worldly darkness and purity in devotion. His diction is simple, musical, and deeply reverent.',
    $json$[{"cue_hi":"शबनम कमाली (मुस्तफ़ा रज़ा), पोखरेरा, सीतामढ़ी (1938)","cue_en":"Shabnam Kamali (Mustafa Raza), Sitamarhi"},{"cue_hi":"ख़ालिक़-ए-दो-जहाँ, यकता व बेमिसाल ज़ात","cue_en":"Matchless Creator of both worlds"},{"cue_hi":"बाबे-फ़ैज़ से रिज़्क़ और नज़्म-ए-ज़िंदगी","cue_en":"Sustenance from Baab-e-Faiz & order of life"},{"cue_hi":"लाख बरस तारीफ़ भी कम + मक्ता में नूर-ए-सहर की दुआ","cue_en":"Praise beyond limits + prayer for dawn’s light"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शायर और पाठ का प्रामाणिक परिचय","criterion_en":"Accurate introduction of poet and Hamd"},{"step_no":2,"marks":1.5,"criterion_hi":"ख़ालिक़-ए-दो-जहाँ, बाबे-फ़ैज़ और नज़्म-ए-ज़िंदगी का वर्णन","criterion_en":"Covers Creator, Baab-e-Faiz, and order of life"},{"step_no":3,"marks":1.5,"criterion_hi":"कायनात का आईना और तारीफ़ की सीमा का उल्लेख","criterion_en":"Explains universe reflection and limit of human praise"},{"step_no":4,"marks":1,"criterion_hi":"मक्ता की दुआ और शायर की भाषा-शैली का निष्कर्ष","criterion_en":"Concludes with closing prayer and poetic style"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-MIL-UR-CH2 — Bhabhi Jaan (Afsana — Suhail Azimabadi)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भाभी जान (بھابھی جان — سہیل عظیم آبادی)",
  "title_en": "30-Second Mindmap: Bhabhi Jaan (Suhail Azimabadi)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd2-root",
    "label_hi": "بھابھی جان (भाभी जान)",
    "label_en": "Bhabhi Jaan — Afsana",
    "subtitle_hi": "दरख़्शाँ-2, सबक़ 2 · मुसन्निफ़: सोहेल अज़ीमाबादी (पटना)",
    "subtitle_en": "Darakhshan-2, Ch 2 · Author: Suhail Azimabadi (Patna)"
  },
  "branches": [
    {
      "id": "urd2-b1",
      "label_hi": "1. मुसन्निफ़ परिचय (سہیل عظیم آبادی)",
      "label_en": "1. Author Biography",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd2-b1a",
          "label_hi": "असली नाम: सैयद मुजीबुर्रहमान | जन्म: 1911 (पटना) | वफ़ात: 1979",
          "label_en": "Real name: Syed Mujibur Rahman | Born: 1911 (Patna) | Died: 1979"
        },
        {
          "id": "urd2-b1b",
          "label_hi": "पहला अफ़सानवी मजमूआ: \"चार चेहरे\" (1934) | अन्य: अलाव, आदमी के रूप | नॉवेल: बेजड़ के पौधे",
          "label_en": "First collection: Chaar Chehre (1934) | Also: Alav, Aadmi Ke Roop | Novel: Bejad Ke Paudhe"
        }
      ]
    },
    {
      "id": "urd2-b2",
      "label_hi": "2. प्रमुख पात्र (مرکزی کردار)",
      "label_en": "2. Central Characters",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd2-b2a",
          "label_hi": "रुक़य्या भाभी (رقیہ بھابھی): नायिका, कॉलेज लेक्चरर, धैर्य व त्याग की मूर्ति",
          "label_en": "Ruqayya Bhabhi: Heroine, college lecturer, emblem of dignity and sacrifice"
        },
        {
          "id": "urd2-b2b",
          "label_hi": "अख़्तर (देवर), भाईजान (राजनीति के कारण बार-बार जेल), रेहाना (बेटी), शम्मी (ग़रीब छात्रा)",
          "label_en": "Akhtar (brother-in-law), Bhaijaan (political activist), Rehana (daughter), Shammi (poor student)"
        }
      ]
    },
    {
      "id": "urd2-b3",
      "label_hi": "3. मुख्य घटनाएँ (اہم واقعات)",
      "label_en": "3. Turning Points",
      "color": "#B45309",
      "children": [
        {
          "id": "urd2-b3a",
          "label_hi": "शम्मी के भाई की एम.ए. फ़ीस के लिए अपनी सोने की चूड़ियाँ बेच देना",
          "label_en": "Sells her own golden bangles to pay poor student Shammi’s brother’s M.A. fee"
        },
        {
          "id": "urd2-b3b",
          "label_hi": "दिललगी/फ़ुर्सत का वक़्त: ख़त लिखना और अख़्तर से शायरी-अदब पर बातें करना",
          "label_en": "Finds solace writing letters in spare time and nurturing Akhtar’s love of poetry"
        }
      ]
    },
    {
      "id": "urd2-b4",
      "label_hi": "4. साहित्यिक संदेश (پیغام)",
      "label_en": "4. Core Message",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd2-b4a",
          "label_hi": "शिक्षित नारी का स्वाभिमान: मुसीबत में भी हाथ न फैलाकर मेहनत से घर चलाना",
          "label_en": "Self-reliant educated womanhood facing adversity without complaint"
        },
        {
          "id": "urd2-b4b",
          "label_hi": "परोपकार और सहानुभूति: अपने दुःख छिपाकर दूसरों के आँसू पोंछना",
          "label_en": "Quiet generosity: hiding personal sorrow while lifting others"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd2-sec1",
    "order": 1,
    "heading_hi": "1. सोहेल अज़ीमाबादी: बिहार में उर्दू अफ़साने के स्तंभ",
    "heading_en": "1. Suhail Azimabadi: Pioneer of Modern Urdu Short Fiction in Bihar",
    "analogy_hi": "जैसे मुंशी प्रेमचंद ने हिंदी-उर्दू कहानियों को गाँव और आम इंसान से जोड़ा, वैसे ही पटना के **सोहेल अज़ीमाबादी** ने बिहार के मध्यवर्गीय और ग्रामीण जीवन की सच्ची तस्वीर अपने अफ़सानों में उतारी। उन्होंने **\"साथी\"** नाम का रोज़नामा अख़बार भी निकाला था।",
    "analogy_en": "Just as Premchand anchored fiction in everyday Indian life, Patna’s **Suhail Azimabadi** brought Bihar’s middle-class resilience and rural empathy into modern Urdu short stories.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "सोहेल अज़ीमाबादी (सैयद मुजीबुर्रहमान) — प्रमुख पड़ाव",
      "title_en": "Suhail Azimabadi — Literary Milestones",
      "caption_hi": "BSEB ऑब्जेक्टिव के लिए सबसे ज़्यादा पूछे जाने वाले वर्ष व पुस्तकें",
      "caption_en": "High-yield dates and titles for BSEB Objective OMR",
      "events": [
        {
          "year": "1911",
          "title_hi": "पटना (अज़ीमाबाद) में जन्म",
          "title_en": "Birth in Patna (Azimabad)",
          "detail_hi": "असली नाम: सैयद मुजीबुर्रहमान; एक ज़मींदार घराने में पैदा हुए, पर बचपन में माँ का इंतिक़ाल हो गया।",
          "detail_en": "Born Syed Mujibur Rahman in Patna; early upbringing in his maternal village Shahpur Bhadaul.",
          "highlight": true
        },
        {
          "year": "1934",
          "title_hi": "पहला अफ़सानवी मजमूआ \"चार चेहरे\"",
          "title_en": "First Story Collection \"Chaar Chehre\"",
          "detail_hi": "इसी संग्रह से उर्दू अदब में सोहेल अज़ीमाबादी की पहचान बनी; कुल लगभग 125 अफ़साने लिखे।",
          "detail_en": "Established his reputation; went on to author around 125 Urdu short stories.",
          "highlight": true
        },
        {
          "year": "1940s–1970s",
          "title_hi": "अलाव, आदमी के रूप, बेजड़ के पौधे व \"साथी\" अख़बार",
          "title_en": "Alav, Aadmi Ke Roop, Bejad Ke Paudhe & Saathi Daily",
          "detail_hi": "ऑल इंडिया रेडियो (पटना व दिल्ली) में सेवाएँ दीं और पटना से \"साथी\" अख़बार निकाला।",
          "detail_en": "Served All India Radio and edited the Patna Urdu daily \"Saathi\"."
        },
        {
          "year": "1979",
          "title_hi": "इंतिक़ाल (वफ़ात)",
          "title_en": "Passing in 1979",
          "detail_hi": "बिहार में उर्दू अफ़साना-निगारी की सशक्त परंपरा छोड़कर विदा हुए।",
          "detail_en": "Left behind an enduring legacy in Bihari Urdu literature."
        }
      ]
    },
    "concept_md_hi": "### सोहेल अज़ीमाबादी की प्रमुख रचनाएँ (100% बोर्ड सूची)\n- **असली नाम:** सैयद मुजीबुर्रहमान (سید مجیب الرحمٰن)\n- **तख़ल्लुस / क़लमी नाम:** सोहेल अज़ीमाबादी (سہیل عظیم آبادی)\n- **अफ़सानवी मजमूए (कहानी संग्रह):**\n  1. **चार चेहरे (چار چہرے — 1934):** पहला अफ़सानवी मजमूआ।\n  2. **अलाव (الاؤ):** अत्यंत लोकप्रिय संग्रह।\n  3. **आदमी के रूप (آدمی کے روپ):** मानवीय संवेदनाओं का संग्रह।\n- **एकमात्र प्रसिद्ध नॉवेल (उपन्यास):** **बेजड़ के पौधे (بے جڑ کے پودے)**।\n- **पत्रकारिता:** पटना से रोज़नामा **\"साथी (ساتھی)\"** अख़बार जारी किया। छोटानागपुर के जंगलों व आदिवासियों के बीच भी उर्दू के प्रचार के लिए काम किया।",
    "concept_md_en": "### Major Works of Suhail Azimabadi\n- **Real Name:** Syed Mujibur Rahman (1911–1979, Patna).\n- **Short Story Collections:** *Chaar Chehre* (first, 1934), *Alav*, *Aadmi Ke Roop* (~125 stories in total).\n- **Famous Novel:** *Bejad Ke Paudhe* (Rootless Plants).\n- **Journalism & Public Service:** Launched the daily Urdu newspaper *Saathi* in Patna and served at All India Radio.",
    "exam_tip_hi": "BSEB के 3 सबसे लोकप्रिय ऑब्जेक्टिव: (1) असली नाम = **सैयद मुजीबुर्रहमान**, (2) पहला मजमूआ = **चार चेहरे (1934)**, (3) नॉवेल = **बेजड़ के पौधे**।",
    "exam_tip_en": "Top 3 BSEB MCQs: Real name (**Syed Mujibur Rahman**), first collection (**Chaar Chehre, 1934**), novel (**Bejad Ke Paudhe**).",
    "glossary_terms": [
      {
        "term_hi": "अफ़साना (افسانہ)",
        "term_en": "Afsana",
        "pronunciation_hi": "अफ़्-सा-ना",
        "definition_hi": "उर्दू की आधुनिक लघु कथा जिसे एक ही बैठक में पढ़ा जा सके।",
        "definition_en": "Modern Urdu short story focused on a single vivid theme or character."
      },
      {
        "term_hi": "रोज़नामा (روزنامہ)",
        "term_en": "Roznama",
        "pronunciation_hi": "रोज़्-ना-मा",
        "definition_hi": "प्रतिदिन प्रकाशित होने वाला समाचार-पत्र (दैनिक अख़बार)।",
        "definition_en": "Daily newspaper (e.g., Suhail Azimabadi’s *Saathi*)."
      }
    ],
    "quick_check": {
      "q_hi": "सोहेल अज़ीमाबादी के पहले अफ़सानवी मजमूए और एकमात्र नॉवेल का नाम क्या है?",
      "q_en": "Name Suhail Azimabadi’s first story collection and famous novel.",
      "answer_hi": "पहला मजमूआ: **चार चेहरे (1934)** | नॉवेल: **बेजड़ के पौधे**।",
      "answer_en": "First collection: **Chaar Chehre (1934)** | Novel: **Bejad Ke Paudhe**."
    }
  },
  {
    "id": "urd2-sec2",
    "order": 2,
    "heading_hi": "2. \"भाभी जान\" अफ़साने के सभी पात्र और उनके रिश्ते",
    "heading_en": "2. Complete Character Map of \"Bhabhi Jaan\"",
    "analogy_hi": "किसी भी कहानी को एक बार में समझने का सबसे आसान तरीक़ा उसका **परिवार-वृक्ष (पात्र नक़्शा)** बनाना है। इस पूरे अफ़साने की धुरी **रुक़य्या भाभी** हैं, जिनके चारों ओर घर, कॉलेज और समाज के सभी पात्र घूमते हैं।",
    "analogy_en": "Mapping the family web makes the whole story unforgettable: **Ruqayya Bhabhi** stands at the moral center around whom every character revolves.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अफ़साना \"भाभी जान\" — संपूर्ण पात्र परिचय तालिका",
      "title_en": "Bhabhi Jaan — Complete Character Reference Table",
      "headers_hi": [
        "पात्र (کردار)",
        "रुक़य्या भाभी से रिश्ता",
        "अफ़साने में मुख्य भूमिका"
      ],
      "headers_en": [
        "Character",
        "Relation to Ruqayya Bhabhi",
        "Role in the Story"
      ],
      "rows": [
        {
          "cells_hi": [
            "रुक़य्या भाभी (رقیہ بھابھی)",
            "केंद्रीय नायिका (مرکزی کردار)",
            "कॉलेज में पढ़ाती हैं, ₹400 तनख़्वाह + ट्यूशन से घर चलाती हैं; सोने की चूड़ियाँ बेचकर शम्मी की मदद करती हैं।"
          ],
          "cells_en": [
            "Ruqayya Bhabhi",
            "Central Protagonist",
            "College teacher earning Rs. 400 + tuition; runs home with grace and sells her gold bangles for Shammi."
          ]
        },
        {
          "cells_hi": [
            "अख़्तर (اختر)",
            "देवर (पति का छोटा भाई)",
            "भाभी से शायरी-अदब की बातें करता है; अपनी महबूबा जमीला से शादी करने के लिए भाभी की मदद चाहता है।"
          ],
          "cells_en": [
            "Akhtar",
            "Brother-in-law (Devar)",
            "Loves poetry; confides in Bhabhi about marrying Jamila and observes her quiet sacrifices."
          ]
        },
        {
          "cells_hi": [
            "भाईजान (شوہر)",
            "रुक़य्या भाभी के पति",
            "सियासत (राजनीति) के शौक़ के कारण बार-बार जेल जाते हैं; घर की ज़िम्मेदारी भाभी सँभालती हैं।"
          ],
          "cells_en": [
            "Bhaijaan (Husband)",
            "Ruqayya’s Husband",
            "Frequently imprisoned due to political activism; leaves household responsibility to Ruqayya."
          ]
        },
        {
          "cells_hi": [
            "रेहाना (ریحانہ)",
            "रुक़य्या भाभी की बेटी",
            "छोटी बच्ची, जिसकी देखभाल व परवरिश भाभी बड़े प्यार से करती हैं।"
          ],
          "cells_en": [
            "Rehana",
            "Ruqayya’s Daughter",
            "Young daughter cared for lovingly by Ruqayya despite hectic days."
          ]
        },
        {
          "cells_hi": [
            "शम्मी (شمی)",
            "ग़रीब छात्रा (सिम्मी / शम्मी)",
            "रुक़य्या भाभी की छात्रा, जिसके भाई की एम.ए. की फ़ीस भरने के लिए भाभी ने अपनी चूड़ियाँ बेच दीं।"
          ],
          "cells_en": [
            "Shammi (Simmi)",
            "Needy Student",
            "Student whose brother’s M.A. exam fee Ruqayya pays by selling her golden bangles."
          ]
        }
      ]
    },
    "concept_md_hi": "### रुक़य्या भाभी के चरित्र की 5 अमर विशेषताएँ (کردار نگاری)\n1. **स्वाभिमान और कर्मठता:** पति के बार-बार जेल जाने पर भी वे किसी के आगे हाथ नहीं फैलातीं; कॉलेज में पढ़ाकर (400 रुपये मासिक वेतन) और घर पर ट्यूशन पढ़ाकर इज़्ज़त से गुज़ारा करती हैं।\n2. **परोपकार और दरियादिली:** ग़रीब लड़की **शम्मी** को न सिर्फ़ मुफ़्त पढ़ाती हैं, बल्कि उसके भाई के एम.ए. इम्तिहान की फ़ीस के लिए अपनी **सोने की चूड़ियाँ** तक बेच देती हैं।\n3. **गहरा धैर्य (सब्र-ओ-तहम्मुल):** अपने व्यक्तिगत दुःख और पति से जुदाई का दर्द कभी चेहरे पर नहीं आने देतीं; हमेशा मुस्कुराकर सबका स्वागत करती हैं।\n4. **साहित्य-प्रेम और ख़त-नवीसी:** फ़ुर्सत के वक़्त अपने दोस्तों और रिश्तेदारों को लंबे-लंबे ख़त लिखना उनका सबसे बड़ा शौक़ (दिललगी) है।\n5. **अख़्तर के प्रति वात्सल्य:** देवर अख़्तर को सगे भाई की तरह स्नेह देती हैं और उसकी शायरी सुनकर उसका हौसला बढ़ाती हैं।",
    "concept_md_en": "### Five Enduring Traits of Ruqayya Bhabhi’s Character\n1. **Self-Reliant Dignity:** Despite her husband’s repeated political imprisonments, she supports the family independently through her Rs. 400 college salary and tuition.\n2. **Selfless Generosity:** She teaches needy student Shammi free and even sells her golden bangles to pay Shammi’s brother’s M.A. exam fee.\n3. **Quiet Resilience:** She conceals personal grief behind a calm, warm smile.\n4. **Refined Sensibility:** In rare leisure moments she delights in writing heartfelt letters and discussing poetry.\n5. **Family Warmth:** She nurtures both daughter Rehana and brother-in-law Akhtar with maternal grace.",
    "exam_tip_hi": "बोर्ड में **\"रुक़य्या भाभी को किस लड़की की तालीम का ख़र्च उठाना पड़ता था?\"** (शम्मी) और **\"भाभी के पति को किस चीज़ का शौक़ था?\"** (सियासत/राजनीति) हर वर्ष पूछे जाते हैं।",
    "exam_tip_en": "Repeated BSEB questions: Which girl’s education did Ruqayya support? (**Shammi**). What led her husband to jail repeatedly? (**Politics / Siyasat**).",
    "glossary_terms": [
      {
        "term_hi": "सियासत (سیاست)",
        "term_en": "Siyasat",
        "pronunciation_hi": "सि-या-सत",
        "definition_hi": "राजनीति; आज़ादी व सामाजिक बदलाव का राजनीतिक आंदोलन।",
        "definition_en": "Politics / political activism."
      },
      {
        "term_hi": "दिललगी / मश्ग़ला (مشغلہ)",
        "term_en": "Mashghala",
        "pronunciation_hi": "मश्-ग़-ला",
        "definition_hi": "फ़ुर्सत के समय का पसंदीदा शौक़ (भाभी का मश्ग़ला ख़त लिखना था)।",
        "definition_en": "Favorite pastime or hobby (letter-writing for Ruqayya Bhabhi)."
      }
    ],
    "quick_check": {
      "q_hi": "रुक़य्या भाभी को कॉलेज से कितनी तनख़्वाह (वेतन) मिलती थी?",
      "q_en": "How much monthly salary did Ruqayya Bhabhi earn at the college?",
      "answer_hi": "उन्हें कॉलेज से **400 रुपये (چار سو روپے)** मासिक तनख़्वाह मिलती थी।",
      "answer_en": "She earned **Rs. 400 per month** at the college."
    }
  },
  {
    "id": "urd2-sec3",
    "order": 3,
    "heading_hi": "3. कहानी का कथानक (پلاٹ) और सोने की चूड़ियों का मार्मिक प्रसंग",
    "heading_en": "3. Plot Arc & The Moving Episode of the Golden Bangles",
    "analogy_hi": "सोचिए कि कोई इंसान बाहर से बिल्कुल शांत और ख़ुशमिज़ाज दिखे, पर उसके भीतर त्याग का समंदर छिपा हो। जब अख़्तर को पता चलता है कि भाभी ने अपनी कलाई की सोने की चूड़ियाँ किसी ग़रीब छात्र की फ़ीस के लिए बेच दीं, तब कहानी अपने भावनात्मक चरम (क्लाइमेक्स) पर पहुँच जाती है।",
    "analogy_en": "The emotional climax arrives when Akhtar discovers that Bhabhi’s bare wrists are not from poverty alone—she quietly sold her golden bangles so a needy student’s brother could sit for his M.A. exam.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अफ़साना \"भाभी जान\" — कथानक का क्रमिक विकास",
      "title_en": "Plot Progression of \"Bhabhi Jaan\"",
      "direction": "LR",
      "steps": [
        {
          "id": "b1",
          "label_hi": "1. परिचय व दिनचर्या",
          "label_en": "1. Daily Routine",
          "detail_hi": "कॉलेज + ट्यूशन + घर की देखभाल",
          "detail_en": "College, tuition & home care",
          "accent": "indigo"
        },
        {
          "id": "b2",
          "label_hi": "2. पति का जेल जाना",
          "label_en": "2. Husband’s Arrests",
          "detail_hi": "सियासत के कारण बार-बार जुदाई",
          "detail_en": "Political imprisonments",
          "accent": "slate"
        },
        {
          "id": "b3",
          "label_hi": "3. शम्मी की मदद",
          "label_en": "3. Helping Shammi",
          "detail_hi": "सोने की चूड़ियाँ बेचकर एम.ए. फ़ीस भरी",
          "detail_en": "Sells gold bangles for M.A. fee",
          "accent": "amber"
        },
        {
          "id": "b4",
          "label_hi": "4. अख़्तर का सम्मान",
          "label_en": "4. Akhtar’s Awe",
          "detail_hi": "भाभी के त्याग पर गहरा आदर",
          "detail_en": "Deep reverence for Bhabhi",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "b1",
          "to": "b2",
          "label_hi": "संघर्ष",
          "label_en": "Struggle"
        },
        {
          "from": "b2",
          "to": "b3",
          "label_hi": "त्याग",
          "label_en": "Sacrifice"
        },
        {
          "from": "b3",
          "to": "b4",
          "label_hi": "संदेश",
          "label_en": "Impact"
        }
      ]
    },
    "concept_md_hi": "### सोने की चूड़ियों वाला प्रसंग क्यों अमर है?\n- रुक़य्या भाभी के घर एक ग़रीब और होनहार लड़की **शम्मी** पढ़ने आती थी। भाभी उसकी पूरी तालीम का ख़र्च उठाती थीं।\n- एक दिन शम्मी के बड़े भाई को **एम.ए. (M.A.) का इम्तिहान** देने के लिए फ़ीस की सख़्त ज़रूरत पड़ी, पर घर में पैसे नहीं थे।\n- रुक़य्या भाभी के पास भी उस वक़्त नक़द रकम नहीं थी, लेकिन वे किसी छात्र का भविष्य बर्बाद होते नहीं देख सकती थीं।\n- उन्होंने बिना किसी को बताए अपनी **सोने की चूड़ियाँ बेच दीं** और फ़ीस का इंतज़ाम कर दिया। यह प्रसंग दिखाता है कि सच्ची अमीरी धन में नहीं, बल्कि बड़े दिल में होती है।",
    "concept_md_en": "### Why the Golden Bangles Episode Is Unforgettable\n- Ruqayya Bhabhi mentored and funded **Shammi**, a bright girl from a modest home.\n- When Shammi’s elder brother urgently needed exam fees for his **M.A. examination**, Ruqayya had no spare cash on hand.\n- Refusing to let a promising student’s future stall, she quietly **sold her own golden bangles** to pay his fee.\n- The incident crystallizes Suhail Azimabadi’s message: true nobility shines in quiet, unadvertised sacrifice.",
    "exam_tip_hi": "2-अंकीय प्रश्न: *\"रुक़य्या भाभी ने अपनी सोने की चूड़ियाँ क्यों बेचीं?\"* — सीधा सटीक उत्तर लिखें: **शम्मी के भाई की एम.ए. परीक्षा की फ़ीस भरने के लिए।**",
    "exam_tip_en": "Direct 2M question: Why did Ruqayya sell her golden bangles? **To pay the M.A. exam fee of Shammi’s brother.**",
    "glossary_terms": [
      {
        "term_hi": "एसार / कुर्बानी (ایثار)",
        "term_en": "Eesaar",
        "pronunciation_hi": "ई-सार",
        "definition_hi": "अपनी ज़रूरत को पीछे रखकर दूसरों के हित में निस्वार्थ त्याग करना।",
        "definition_en": "Selfless altruism—putting another’s need above one’s own."
      },
      {
        "term_hi": "अख़्लाक़ (اخلاق)",
        "term_en": "Akhlaaq",
        "pronunciation_hi": "अख़्-लाक़",
        "definition_hi": "सदाचार, विनम्र व्यवहार और उच्च नैतिक चरित्र।",
        "definition_en": "Noble manners, grace, and moral conduct."
      }
    ],
    "quick_check": {
      "q_hi": "रुक़य्या भाभी के देवर अख़्तर की महबूबा का नाम क्या था?",
      "q_en": "What was the name of Akhtar’s beloved whom he wished to marry?",
      "answer_hi": "उसका नाम **जमीला (جمیلہ)** था।",
      "answer_en": "Her name was **Jamila (جمیلہ)**."
    }
  },
  {
    "id": "urd2-sec4",
    "order": 4,
    "heading_hi": "4. अफ़साना-निगारी के तत्व और सोहेल की भाषा-शैली",
    "heading_en": "4. Elements of Urdu Afsana & Suhail Azimabadi’s Narrative Craft",
    "analogy_hi": "जैसे एक अच्छे चित्रकार को कम रंगों में जीवंत तस्वीर बनानी आती है, वैसे ही सोहेल अज़ीमाबादी बिना भारी-भरकम शब्दों के केवल छोटे-छोटे संवादों से रुक़य्या भाभी का पूरा व्यक्तित्व आँखों के सामने जीवंत कर देते हैं।",
    "analogy_en": "Like a master sketch artist working with clean strokes, Suhail Azimabadi brings Ruqayya Bhabhi alive through natural household dialogue rather than ornate prose.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उर्दू अफ़साना (कहानी) के 4 प्रमुख स्तंभ",
      "title_en": "Four Structural Pillars of an Urdu Afsana",
      "caption_hi": "भाभी जान में प्लॉट, किरदार, मुकालमा और पैग़ाम का सुंदर संतुलन",
      "caption_en": "Balanced plot, character, dialogue, and moral message in Bhabhi Jaan",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 25,
          "width": 140,
          "height": 130,
          "rx": 10,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 85,
          "y": 65,
          "text_hi": "1. प्लॉट (پلاٹ)",
          "text_en": "1. Plot",
          "fill": "#0F766E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 85,
          "y": 98,
          "text_hi": "सरल व क्रमिक घटनाएँ",
          "text_en": "Cohesive sequence",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 170,
          "y": 25,
          "width": 140,
          "height": 130,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 240,
          "y": 65,
          "text_hi": "2. किरदार (کردار)",
          "text_en": "2. Character",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 240,
          "y": 98,
          "text_hi": "सजीव रुक़य्या भाभी",
          "text_en": "Lifelike Ruqayya",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 325,
          "y": 25,
          "width": 140,
          "height": 130,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 395,
          "y": 65,
          "text_hi": "3. मुकालमा (مکالمہ)",
          "text_en": "3. Dialogue",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 395,
          "y": 98,
          "text_hi": "स्वाभाविक बातचीत",
          "text_en": "Natural Bihari tone",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 480,
          "y": 25,
          "width": 145,
          "height": 130,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 552,
          "y": 65,
          "text_hi": "4. पैग़ाम (پیغام)",
          "text_en": "4. Message",
          "fill": "#7C3AED",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 98,
          "text_hi": "त्याग व स्वाभिमान",
          "text_en": "Dignity & empathy",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### सोहेल अज़ीमाबादी की शैली की ख़ासियतें\n- **सादा और रवाँ ज़बान:** बिहार की घरेलू तहज़ीब (अदब-ओ-लिहाज़) और सहज बोलचाल की उर्दू का प्रयोग।\n- **नफ़्सियाती (मनोवैज्ञानिक) सूझ-बूझ:** रुक़य्या भाभी के बाहरी मुस्कान के पीछे छिपी अंदरूनी तन्हाई को बेहद संवेदनशीलता से उभारा गया है।\n- **हक़ीक़त-निगारी (यथार्थवाद):** स्वतंत्रता-पूर्व और उत्तर भारतीय मध्यमवर्गीय परिवारों की आर्थिक चुनौतियों और नारी-शिक्षा के महत्व का सच्चा चित्रण।",
    "concept_md_en": "### Hallmarks of Suhail Azimabadi’s Style\n- **Natural Diction:** Uses graceful, conversational Bihari household Urdu without artificial heaviness.\n- **Psychological Depth:** Contrasts Ruqayya’s cheerful exterior with her quiet inward loneliness.\n- **Social Realism:** Highlights the dignity of educated women navigating financial and political turbulence.",
    "exam_tip_hi": "अगर परीक्षा में **\"रुक़य्या भाभी की किरदार-निगारी\"** (5 अंक) आए, तो 5 उपशीर्षकों — *तालीम व रोज़गार, सब्र, शम्मी की मदद, ख़त-नवीसी, और अख़्तर से स्नेह* — में लिखें।",
    "exam_tip_en": "For a 5-mark character sketch of Ruqayya Bhabhi, use 5 bulleted headings: Education/Work, Patience, Helping Shammi, Letter-Writing, and Affection for Akhtar.",
    "glossary_terms": [
      {
        "term_hi": "किरदार-निगारी (کردار نگاری)",
        "term_en": "Kirdaar-Nigaari",
        "pronunciation_hi": "किर-दार नि-गा-री",
        "definition_hi": "कहानी में किसी पात्र के गुणों और व्यक्तित्व का सजीव चित्रण।",
        "definition_en": "Art of characterization in fiction."
      },
      {
        "term_hi": "मुकालमा (مکالمہ)",
        "term_en": "Mukaalma",
        "pronunciation_hi": "मु-काल-मा",
        "definition_hi": "दो या अधिक पात्रों के बीच होने वाला संवाद।",
        "definition_en": "Dialogue between characters."
      }
    ],
    "quick_check": {
      "q_hi": "सोहेल अज़ीमाबादी ने पटना से कौन-सा दैनिक अख़बार निकाला था?",
      "q_en": "Which daily Urdu newspaper did Suhail Azimabadi publish from Patna?",
      "answer_hi": "दैनिक अख़बार **\"साथी (ساتھی)\"**।",
      "answer_en": "The daily newspaper **\"Saathi\" (ساتھی)**."
    }
  },
  {
    "id": "urd2-sec5-translation",
    "order": 5,
    "heading_hi": "5. प्रमुख गद्यांश व संवादों का उर्दू → सरल हिंदी अनुवाद व शब्दार्थ (بھابھی جان)",
    "heading_en": "5. Key Passages & Dialogues — Urdu to Hindi/English Translation",
    "analogy_hi": "कहानी के मुख्य उर्दू अंशों को हिंदी अनुवाद के साथ पढ़ने से आपको न केवल कठिन शब्दों के अर्थ याद होते हैं, बल्कि परीक्षा में सप्रसंग व्याख्या लिखना बेहद आसान हो जाता है।",
    "analogy_en": "Reading key original Urdu passages alongside clear translations builds vocabulary and prepares you for reference-to-context questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अफ़साना \"भाभी जान\" — प्रमुख अंशों का क्रमानुसार अनुवाद",
      "title_en": "Bhabhi Jaan — Passage-by-Passage Translation Table",
      "caption_hi": "दरख़्शाँ-2 पाठ 2 के केंद्रीय प्रसंगों का प्रामाणिक भावार्थ",
      "caption_en": "Sequential bilingual translation of key episodes in Chapter 2",
      "headers_hi": [
        "प्रसंग",
        "मूल उर्दू अंश (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Passage",
        "Original Urdu Excerpt",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "अंश 1: पारिवारिक माहौल",
            "رقیہ بھابھی کی زندگی صبر، محنت اور خودداری کی جیتی جاگتی تصویر تھی۔",
            "रुक़य्या भाभी का जीवन धैर्य, परिश्रम और स्वाभिमान की जीती-जागती तस्वीर था।"
          ],
          "cells_en": [
            "Excerpt 1: Character",
            "رقیہ بھابھی کی زندگی صبر، محنت اور خودداری کی جیتی جاگتی تصویر تھی۔",
            "Ruqayya Bhabhi’s life was a living portrait of patience, hard work, and self-respect."
          ]
        },
        {
          "cells_hi": [
            "अंश 2: पति और सियासत",
            "بھائی جان کو سیاست کا شوق تھا اور اسی وجہ سے انہیں بار بار جیل جانا پڑتا تھا۔",
            "भाईजान को राजनीति (सियासत) का शौक़ था और इसी कारण उन्हें बार-बार जेल जाना पड़ता था।"
          ],
          "cells_en": [
            "Excerpt 2: Politics",
            "بھائی جان کو سیاست کا شوق تھا اور اسی وجہ سے انہیں بار بار جیل جانا پڑتا تھا۔",
            "Bhaijaan was passionate about politics and was repeatedly imprisoned for it."
          ]
        },
        {
          "cells_hi": [
            "अंश 3: कॉलेज व ट्यूशन",
            "بھابھی کالج میں پڑھاتی تھیں جہاں چار سو روپے تنخواہ ملتی تھی اور گھر پر ٹیوشن بھی پڑھاتی تھیں۔",
            "भाभी कॉलेज में पढ़ाती थीं जहाँ उन्हें चार सौ रुपये वेतन मिलता था, और घर पर ट्यूशन भी पढ़ाती थीं।"
          ],
          "cells_en": [
            "Excerpt 3: Livelihood",
            "بھابھی کالج میں پڑھاتی تھیں جہاں چار سو روپے تنخواہ ملتی تھی اور گھر پر ٹیوشن بھی پڑھاتی تھیں۔",
            "Bhabhi taught at a college for Rs. 400 a month and also gave private tuitions at home."
          ]
        },
        {
          "cells_hi": [
            "अंश 4: फ़ुर्सत का शौक़",
            "فرصت کے اوقات میں رقیہ بھابھی کا سب سے بڑا مشغلہ خط لکھنا تھا۔",
            "फ़ुर्सत के समय में रुक़य्या भाभी का सबसे पसंदीदा शौक़ (मश्ग़ला) ख़त लिखना था।"
          ],
          "cells_en": [
            "Excerpt 4: Pastime",
            "فرصت کے اوقات میں رقیہ بھابھی کا سب سے بڑا مشغلہ خط لکھنا تھا۔",
            "During her spare moments, Ruqayya Bhabhi’s favorite pastime was writing letters."
          ]
        },
        {
          "cells_hi": [
            "अंश 5: सोने की चूड़ियाँ",
            "شمی کے بھائی کے ایم۔اے امتحان کی فیس کے لیے بھابھی نے اپنی سونے کی چوڑیاں فروخت کر دیں۔",
            "शम्मी के भाई की एम.ए. परीक्षा की फ़ीस भरने के लिए भाभी ने अपनी सोने की चूड़ियाँ बेच दीं।"
          ],
          "cells_en": [
            "Excerpt 5: Sacrifice",
            "شمی کے بھائی کے ایم۔اے امتحان کی فیس کے لیے بھابھی نے اپنی سونے کی چوڑیاں فروخت کر دیں۔",
            "To pay the M.A. exam fee of Shammi’s brother, Bhabhi sold her own golden bangles."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **ख़ुद्दारी (خودداری):** स्वाभिमान, आत्मसम्मान।\n- **तनख़्वाह (تنخواہ):** मासिक वेतन।\n- **फ़रोख़्त करना (فروخت کرنا):** बेचना।\n- **फ़ुर्सत के औक़ात (فرصت کے اوقات):** खाली समय के क्षण।\n- **मसरूफ़ियत (مصروفیت):** व्यस्तता।\n- **तहम्मुल (تحمل):** सहनशीलता और धीरज।\n- **तालीम-ओ-तरबियत (تعلیم و تربیت):** शिक्षा और अच्छे संस्कार।",
    "concept_md_en": "### Key Urdu Vocabulary\n- **Khuddaari (خودداری):** Self-respect and dignity.\n- **Tankhwah (تنخواہ):** Monthly salary.\n- **Farokht karna (فروخت کرنا):** To sell.\n- **Masroofiyat (مصروفیت):** Busy schedule.\n- **Tahammul (تحمل):** Endurance and composure.\n- **Taleem-o-Tarbiyat (تعلیم و تربیت):** Education and moral upbringing.",
    "exam_tip_hi": "उर्दू शब्दों के शुद्ध अर्थ याद रखें — विशेषकर **फ़रोख़्त (बेचना)** और **ख़ुद्दारी (स्वाभिमान)** अक्सर शब्दार्थ व वाक्य-प्रयोग में आते हैं।",
    "exam_tip_en": "Remember **Farokht (to sell)** and **Khuddaari (self-respect)** for vocabulary and sentence-use tasks.",
    "glossary_terms": [
      {
        "term_hi": "फ़रोख़्त (فروخت)",
        "term_en": "Farokht",
        "pronunciation_hi": "फ़-रोख़्त",
        "definition_hi": "बिक्री या बेचना (ख़रीद का विलोम)।",
        "definition_en": "Sale / selling (antonym of Khareed)."
      },
      {
        "term_hi": "ख़ुद्दारी (خودداری)",
        "term_en": "Khuddaari",
        "pronunciation_hi": "ख़ुद्-दा-री",
        "definition_hi": "आत्मसम्मान और स्वाभिमान।",
        "definition_en": "Self-respect and personal dignity."
      }
    ],
    "quick_check": {
      "q_hi": "फ़ुर्सत के वक़्त रुक़य्या भाभी का सबसे बड़ा मश्ग़ला (शौक़) क्या था?",
      "q_en": "What was Ruqayya Bhabhi’s favorite pastime during spare moments?",
      "answer_hi": "उनका सबसे बड़ा मश्ग़ला **ख़त लिखना (خط لکھنا)** था।",
      "answer_en": "Her favorite pastime was **writing letters (Khat likhna)**."
    }
  },
  {
    "id": "urd2-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "दरख़्शाँ के पाठ 2 \"भाभी जान\" से लगभग हर साल 4 से 6 अंक के ऑब्जेक्टिव और एक 2-अंकीय या 5-अंकीय प्रश्न ज़रूर पूछा जाता है। नीचे सभी पाठ्यपुस्तक सवालात के प्रामाणिक जवाब दिए गए हैं।",
    "analogy_en": "Chapter 2 \"Bhabhi Jaan\" reliably contributes 4–6 OMR marks plus a subjective question almost every year. Master every textbook Q&A below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 2 \"भाभी जान\" — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर तालिका",
      "title_en": "Ch 2 \"Bhabhi Jaan\" — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "मुख़्तसर तरीन व मुख़्तसर सवालात के सटीक बोर्ड उत्तर",
      "caption_en": "Complete textbook very-short and short exercise answers",
      "headers_hi": [
        "वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Category",
        "Textbook Question",
        "Accurate Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख़्तसर तरीन 1",
            "सोहेल अज़ीमाबादी कहाँ पैदा हुए?",
            "1911 ई. में पटना (अज़ीमाबाद) में पैदा हुए।"
          ],
          "cells_en": [
            "Very Short 1",
            "Where was Suhail Azimabadi born?",
            "In Patna (Azimabad) in 1911."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 2",
            "सोहेल अज़ीमाबादी के बचपन का नाम क्या था?",
            "सैयद मुजीबुर्रहमान (سید مجیب الرحمٰن)।"
          ],
          "cells_en": [
            "Very Short 2",
            "What was his childhood/real name?",
            "Syed Mujibur Rahman."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 3",
            "सोहेल अज़ीमाबादी के पहले अफ़सानवी मजमूए का नाम क्या था और वह किस साल छपा?",
            "\"चार चेहरे\" (چار چہرے), जो 1934 ई. में प्रकाशित हुआ।"
          ],
          "cells_en": [
            "Very Short 3",
            "Name & year of his first story collection?",
            "Chaar Chehre, published in 1934."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर तरीन 4",
            "सोहेल अज़ीमाबादी की इब्तिदाई तालीम किस मदरसे में हुई?",
            "उनके ननिहाल (शाहपुर भदौल) में एक मदरसे में हुई।"
          ],
          "cells_en": [
            "Very Short 4",
            "Where did he receive early schooling?",
            "At a madrasa in his maternal village, Shahpur Bhadaul."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर (2M) 1",
            "रुक़य्या भाभी के पति को बार-बार जेल क्यों जाना पड़ता था?",
            "उन्हें सियासत (राजनीति) का गहरा शौक़ था, इसलिए बार-बार जेल जाना पड़ता था।"
          ],
          "cells_en": [
            "Short (2M) 1",
            "Why was Ruqayya’s husband jailed often?",
            "Because of his active involvement in politics (Siyasat)."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर (2M) 2",
            "रुक़य्या भाभी को किस लड़की की तालीम का ख़र्च ख़ुद बर्दाश्त करना पड़ता था और क्यों?",
            "ग़रीब छात्रा शम्मी (सिम्मी) की तालीम का, क्योंकि वह होनहार थी पर उसका परिवार ग़रीब था।"
          ],
          "cells_en": [
            "Short (2M) 2",
            "Whose education did Ruqayya sponsor and why?",
            "Poor student Shammi, because she was bright yet financially needy."
          ]
        },
        {
          "cells_hi": [
            "मुख़्तसर (2M) 3",
            "रुक़य्या भाभी को जब फ़ुर्सत मिलती थी तो वे अपना शौक़ पूरा करने के लिए क्या करती थीं?",
            "वे फ़ुर्सत के समय अपने सगे-संबंधियों और दोस्तों को ख़त लिखा करती थीं।"
          ],
          "cells_en": [
            "Short (2M) 3",
            "What did Ruqayya do in her spare time?",
            "She wrote warm letters to relatives and friends."
          ]
        }
      ]
    },
    "concept_md_hi": "### तवील (5-अंकीय) एवं महत्वपूर्ण बोर्ड प्रश्नोत्तर\n1. **प्रश्न (BSEB 2023):** *रुक़य्या भाभी के अख़्तर से क्या रिश्ते थे और अख़्तर किससे शादी करना चाहता था?*\n   - **उत्तर:** अख़्तर रुक़य्या भाभी का देवर (पति का छोटा भाई) था। भाभी उससे बेहद स्नेह करती थीं और उसकी शायरी की प्रशंसा करती थीं। अख़्तर **जमीला** नाम की लड़की से शादी करना चाहता था।\n2. **प्रश्न (BSEB 2022, 2024 — 5 अंक):** *रुक़य्या भाभी के किरदार पर रोशनी डालें।*\n   - **उत्तर:** रुक़य्या भाभी अफ़साना \"भाभी जान\" का सबसे चमकदार और आदर्श किरदार हैं। पति के राजनीति के कारण बार-बार जेल जाने के बावजूद वे हिम्मत नहीं हारतीं। वे कॉलेज में पढ़ाकर (400 रुपये वेतन) और ट्यूशन के ज़रिये स्वाभिमान से घर चलाती हैं। वे न केवल अपनी बेटी रेहाना और देवर अख़्तर की देखभाल करती हैं, बल्कि ग़रीब छात्रा शम्मी की पढ़ाई का ख़र्च उठाती हैं और उसके भाई की एम.ए. फ़ीस के लिए अपनी सोने की चूड़ियाँ तक बेच देती हैं। उनका जीवन त्याग, धैर्य, परोपकार और शिक्षित भारतीय नारी के आत्मसम्मान का जीवंत उदाहरण है।",
    "concept_md_en": "### Key Long & Board Q&A Solutions\n1. **Q (BSEB 2023):** *How was Akhtar related to Ruqayya Bhabhi, and whom did he want to marry?*\n   - **Ans:** Akhtar was Ruqayya Bhabhi’s younger brother-in-law (Devar), and he wanted to marry **Jamila**.\n2. **Q (BSEB 2022, 2024 — 5M):** *Write a character sketch of Ruqayya Bhabhi.*\n   - **Ans:** Ruqayya Bhabhi is the luminous moral heart of *Bhabhi Jaan*. Though her husband is repeatedly jailed for political activism, she never gives in to despair. Earning Rs. 400 at a college plus private tuition, she raises daughter Rehana, guides brother-in-law Akhtar, funds needy student Shammi’s schooling, and quietly sells her golden bangles to pay Shammi’s brother’s M.A. exam fee. She epitomizes dignity, patience, and quiet generosity.",
    "exam_tip_hi": "अक्सर छात्र **शम्मी (छात्रा)** और **जमीला (अख़्तर की महबूबा)** के नामों में भ्रम कर लेते हैं — स्पष्ट अंतर याद रखें!",
    "exam_tip_en": "Never mix up **Shammi** (the needy student) with **Jamila** (Akhtar’s beloved)!",
    "glossary_terms": [
      {
        "term_hi": "इब्तिदाई तालीम (ابتدائی تعلیم)",
        "term_en": "Ibtidaai Taleem",
        "pronunciation_hi": "इब्-ति-दा-ई ता-लीम",
        "definition_hi": "प्रारंभिक शिक्षा (बचपन की पढ़ाई)।",
        "definition_en": "Primary / early childhood education."
      },
      {
        "term_hi": "मजमूआ-ए-अफ़साना (مجموعۂ افسانہ)",
        "term_en": "Majmua-e-Afsana",
        "pronunciation_hi": "मज्-मू-आ-ए-अफ़्-सा-ना",
        "definition_hi": "लघु कथाओं (अफ़सानों) का प्रकाशित संग्रह।",
        "definition_en": "Published collection of short stories."
      }
    ],
    "quick_check": {
      "q_hi": "रुक़य्या भाभी की बेटी का नाम क्या था?",
      "q_en": "What was the name of Ruqayya Bhabhi’s daughter?",
      "answer_hi": "उनकी बेटी का नाम **रेहाना (ریحانہ)** था।",
      "answer_en": "Her daughter’s name was **Rehana (ریحانہ)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "लेखक परिचय",
      "fact_hi": "सोहेल अज़ीमाबादी (असली नाम: सैयद मुजीबुर्रहमान) · जन्म: 1911 (पटना) · वफ़ात: 1979।",
      "fact_en": "Suhail Azimabadi (Syed Mujibur Rahman), 1911–1979, Patna."
    },
    {
      "tag": "प्रमुख पुस्तकें",
      "fact_hi": "चार चेहरे (पहला मजमूआ, 1934), अलाव, आदमी के रूप | नॉवेल: बेजड़ के पौधे | अख़बार: साथी।",
      "fact_en": "Chaar Chehre (1934), Alav, Aadmi Ke Roop | Novel: Bejad Ke Paudhe | Daily: Saathi."
    },
    {
      "tag": "नायिका व वेतन",
      "fact_hi": "रुक़य्या भाभी कॉलेज में पढ़ाती थीं (400 रुपये वेतन) और फ़ुर्सत में ख़त लिखती थीं।",
      "fact_en": "Ruqayya Bhabhi earned Rs. 400 at college and loved writing letters."
    },
    {
      "tag": "त्याग प्रसंग",
      "fact_hi": "शम्मी के भाई की एम.ए. फ़ीस के लिए अपनी सोने की चूड़ियाँ बेच दीं।",
      "fact_en": "Sold her golden bangles to pay Shammi’s brother’s M.A. fee."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "शम्मी (ग़रीब छात्रा) और रेहाना (भाभी की बेटी) के नाम आपस में बदल देना।",
      "mistake_en": "Mixing up Shammi and Rehana.",
      "fix_hi": "याद रखें: **रेहाना = बेटी**, **शम्मी = ग़रीब छात्रा**, **जमीला = अख़्तर की महबूबा**।",
      "fix_en": "Keep clear: **Rehana = daughter**, **Shammi = needy student**, **Jamila = Akhtar’s beloved**."
    },
    {
      "mistake_hi": "\"चार चेहरे\" को नॉवेल और \"बेजड़ के पौधे\" को अफ़साना संग्रह लिख देना।",
      "mistake_en": "Reversing Chaar Chehre and Bejad Ke Paudhe genres.",
      "fix_hi": "**चार चेहरे (1934)** = पहला अफ़सानवी मजमूआ; **बेजड़ के पौधे** = एकमात्र प्रसिद्ध नॉवेल।",
      "fix_en": "**Chaar Chehre (1934)** = first story collection; **Bejad Ke Paudhe** = novel."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रुक़य्या भाभी की किरदार-निगारी (चरित्र-चित्रण)",
      "topic_en": "Character Sketch of Ruqayya Bhabhi",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "सोहेल अज़ीमाबादी की रचनाएँ व सोने की चूड़ियों का प्रसंग",
      "topic_en": "Suhail’s Works & Golden Bangles Sacrifice",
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
  'bseb-10-mil-ur-ch2',
  2,
  'छात्र सोहेल अज़ीमाबादी के जीवन-साहित्य को जानेंगे, "भाभी जान" के सभी पात्रों के संबंध स्पष्ट करेंगे और रुक़य्या भाभी के त्याग व स्वाभिमान पर 2-अंकीय व 5-अंकीय उत्तर लिख सकेंगे।',
  'Students will recall Suhail Azimabadi’s literary contributions, map every character in Bhabhi Jaan, and write structured 2M/5M character analyses.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सोहेल अज़ीमाबादी का परिचय एवं कहानी का सजीव वाचन",
    "phase_en": "Author Biography & Expressive Story Reading",
    "teacher_action_hi": "पटना की साहित्यिक परंपरा से जोड़ते हुए सोहेल अज़ीमाबादी (1911–1979) का परिचय दें। कहानी के प्रमुख अंशों का सस्वर वाचन कराएँ और ब्लैकबोर्ड पर पाँचों पात्रों का संबंध-वृक्ष बनाएँ।",
    "teacher_action_en": "Connect Suhail Azimabadi to Patna’s Urdu heritage, read key passages aloud, and sketch the 5-character relationship map on the board.",
    "student_check_hi": "पूछें: \"रुक़य्या भाभी की तनख़्वाह कितनी थी?\" और \"भाईजान बार-बार जेल क्यों जाते थे?\"",
    "student_check_en": "Ask: How much was Ruqayya’s salary? Why was Bhaijaan repeatedly jailed?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "सोने की चूड़ियों का प्रसंग, चरित्र-चित्रण व अभ्यास प्रश्नोत्तर",
    "phase_en": "Golden Bangles Episode, Character Sketch & Exercise Drill",
    "teacher_action_hi": "शम्मी के भाई की एम.ए. फ़ीस के लिए चूड़ियाँ बेचने के प्रसंग पर कक्षा में चर्चा करें। 5 बिंदुओं में रुक़य्या भाभी की किरदार-निगारी ब्लैकबोर्ड पर लिखवाएँ।",
    "teacher_action_en": "Discuss the emotional power of the golden bangles sacrifice and guide students to draft a 5-point character sketch.",
    "student_check_hi": "3 छात्रों से शम्मी, रेहाना और जमीला का अंतर एक-एक वाक्य में सुनें।",
    "student_check_en": "Have 3 students orally distinguish Shammi, Rehana, and Jamila."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार-कोष्ठक: भाभी जान (بھابھی جان)",
    "heading_en": "Blackboard Reference: Bhabhi Jaan",
    "points_hi": [
      "मुसन्निफ़: सोहेल अज़ीमाबादी (सैयद मुजीबुर्रहमान) · 1911 (पटना) – 1979",
      "पुस्तकें: चार चेहरे (1934), अलाव, आदमी के रूप | नॉवेल: बेजड़ के पौधे | अख़बार: साथी",
      "पात्र: रुक़य्या भाभी (नायिका, ₹400 वेतन), अख़्तर (देवर), रेहाना (बेटी), शम्मी (छात्रा), जमीला",
      "मूल त्याग: शम्मी के भाई की एम.ए. फ़ीस के लिए सोने की चूड़ियाँ बेचना"
    ],
    "points_en": [
      "Author: Suhail Azimabadi (Syed Mujibur Rahman), 1911–1979, Patna",
      "Works: Chaar Chehre (1934), Alav, Aadmi Ke Roop, Bejad Ke Paudhe, Saathi",
      "Cast: Ruqayya (Rs. 400 salary), Akhtar, Rehana, Shammi, Jamila",
      "Climax: Selling gold bangles for Shammi’s brother’s M.A. fee"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "किरदार पहचानो खेल (کردار پہچانو — 5 मिनट)",
    "title_en": "Guess the Character — 5-Min Classroom Game",
    "materials_hi": "केवल चॉक और छात्रों की कॉपी",
    "materials_en": "Chalk and notebooks only",
    "steps_hi": "शिक्षक एक संकेत बोलें (जैसे \"मुझे राजनीति का शौक़ है\" या \"मैं फ़ुर्सत में ख़त लिखती हूँ\") और छात्र तुरंत पात्र का नाम व भूमिका बताएँ।",
    "steps_en": "Teacher reads a one-line clue; students name the character and recall one associated fact."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सोहेल अज़ीमाबादी की 4 रचनाओं के नाम और पाँचों पात्रों का एक-एक वाक्य में परिचय लिखें।",
    "task_en": "List 4 works of Suhail Azimabadi and a 1-line intro for all 5 characters."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी मुख़्तसर तरीन और 3 मुख़्तसर सवाल कॉपी में हल करें।",
    "task_en": "Solve all very-short and 3 short textbook exercises in your notebook."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"रुक़य्या भाभी आज की महिलाओं के लिए प्रेरणा क्यों हैं?\" 8 वाक्यों में अनुच्छेद लिखें।",
    "task_en": "Write an 8-sentence reflection on why Ruqayya Bhabhi inspires modern women."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि रुक़य्या भाभी ने चूड़ियाँ अपने घर का ख़र्च चलाने के लिए बेची थीं।",
    "misconception_en": "Students think Ruqayya sold her bangles for her own household bills.",
    "correction_hi": "स्पष्ट करें कि उन्होंने चूड़ियाँ अपनी ग़रीब छात्रा **शम्मी के भाई की एम.ए. फ़ीस** के लिए बेची थीं।",
    "correction_en": "Clarify she sold them exclusively to pay Shammi’s brother’s M.A. exam fee."
  },
  {
    "misconception_hi": "अख़्तर को भाभी का बेटा समझ लेना।",
    "misconception_en": "Mistaking Akhtar for Ruqayya’s son.",
    "correction_hi": "अख़्तर रुक़य्या भाभी का **देवर** (पति का छोटा भाई) है; उनकी संतान छोटी बेटी **रेहाना** है।",
    "correction_en": "Akhtar is her brother-in-law (Devar); her child is her daughter Rehana."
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
    '10000012-0002-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'सोहेल अज़ीमाबादी परिचय', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'सोहेल अज़ीमाबादी का असली नाम, जन्म-स्थान और 3 प्रमुख किताबें बताएँ।',
    'Recall Suhail Azimabadi’s real name, birthplace, and 3 major books.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "سہیل عظیم آبادی — असली नाम, जन्म (साल व शहर), पहला मजमूआ और एकमात्र नॉवेल बताएँ।",
  "front_en": "Suhail Azimabadi — Real name, birth year/city, first story book & novel.",
  "back_hi": "असली नाम: सैयद मुजीबुर्रहमान · जन्म: 1911 (पटना) · पहला मजमूआ: चार चेहरे (1934) · नॉवेल: बेजड़ के पौधे।",
  "back_en": "Syed Mujibur Rahman · Born 1911 (Patna) · First collection: Chaar Chehre (1934) · Novel: Bejad Ke Paudhe.",
  "pronunciation_hi": "सै-यद मु-जी-बु-र्रह-मान · चार चेह-रे · बे-जड़ के पौ-धे",
  "mnemonic_hi": "याद रखें: \"1911 पटना में मुजीबुर्रहमान, 1934 में चार चेहरे!\"",
  "mnemonic_en": "1911 Patna -> Mujibur Rahman -> 1934 Chaar Chehre!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'भाभी जान पात्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'अफ़साना "भाभी जान" के पाँचों पात्रों की भूमिका याद करें।',
    'Review the roles of all five key characters in Bhabhi Jaan.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "रुक़य्या भाभी · अख़्तर · रेहाना · शम्मी · जमीला — सबकी भूमिका बताएँ।",
  "front_en": "Ruqayya Bhabhi · Akhtar · Rehana · Shammi · Jamila — Recall each role.",
  "back_hi": "रुक़य्या भाभी = नायिका (₹400 कॉलेज वेतन) · अख़्तर = देवर · रेहाना = भाभी की बेटी · शम्मी = ग़रीब छात्रा · जमीला = अख़्तर की महबूबा।",
  "back_en": "Ruqayya = Heroine (Rs. 400 salary) · Akhtar = Devar · Rehana = Daughter · Shammi = Poor student · Jamila = Akhtar’s beloved.",
  "pronunciation_hi": "रु-क़-य्या · अख़्-तर · रे-हा-ना · शम्-मी · ज-मी-ला",
  "mnemonic_hi": "रेहाना बेटी है, शम्मी छात्रा है और जमीला अख़्तर की पसंद!",
  "mnemonic_en": "Rehana = daughter, Shammi = student, Jamila = Akhtar’s match."
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'रचना व पात्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with its accurate fact in Column B:',
    NULL, NULL,
    'सोहेल अज़ीमाबादी की किताबों और कहानी के पात्रों को सही जोड़ें।', 'Match Suhail’s publications and story characters accurately.',
    'चार चेहरे = पहला अफ़सानवी मजमूआ, बेजड़ के पौधे = नॉवेल, साथी = दैनिक अख़बार, शम्मी = ग़रीब छात्रा।', 'All four items map to their exact literary or story identities.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match books & characters to their roles",
  "pairs": [
    {
      "id": "u2-m1",
      "left_hi": "चार चेहरे (1934)",
      "left_en": "Chaar Chehre (1934)",
      "right_hi": "पहला अफ़सानवी मजमूआ",
      "right_en": "First short-story collection"
    },
    {
      "id": "u2-m2",
      "left_hi": "बेजड़ के पौधे",
      "left_en": "Bejad Ke Paudhe",
      "right_hi": "सोहेल अज़ीमाबादी का नॉवेल",
      "right_en": "Suhail Azimabadi’s novel"
    },
    {
      "id": "u2-m3",
      "left_hi": "साथी (ساتھی)",
      "left_en": "Saathi",
      "right_hi": "पटना से प्रकाशित रोज़नामा अख़बार",
      "right_en": "Daily newspaper from Patna"
    },
    {
      "id": "u2-m4",
      "left_hi": "शम्मी (شمی)",
      "left_en": "Shammi",
      "right_hi": "छात्रा जिसके भाई के लिए चूड़ियाँ बेचीं",
      "right_en": "Student aided by gold bangles"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "रुक़य्या भाभी को फ़ुर्सत के वक़्त ख़त लिखने का शौक़ था"',
    'Assemble the sentence describing Ruqayya Bhabhi’s favorite pastime:',
    NULL, NULL,
    '"रुक़य्या भाभी को" से शुरू करें और "शौक़ था" अंत में रखें।', 'Start with "रुक़य्या भाभी को" and end with "शौक़ था".',
    'सही वाक्य: "रुक़य्या भाभी को फ़ुर्सत में ख़त लिखने का शौक़ था"।', 'Correct sentence: "रुक़य्या भाभी को फ़ुर्सत में ख़त लिखने का शौक़ था".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "रुक़य्या भाभी के शौक़ पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence about Ruqayya’s pastime",
  "grammar_formula": "कर्ता (रुक़य्या भाभी को) + समय (फ़ुर्सत में) + कर्म (ख़त लिखने का) + शौक़ था",
  "tokens": [
    "रुक़य्या",
    "भाभी",
    "को",
    "फ़ुर्सत",
    "में",
    "ख़त",
    "लिखने",
    "का",
    "शौक़",
    "था"
  ],
  "distractors": [
    "सियासत",
    "जेल"
  ],
  "correct_sentence": "रुक़य्या भाभी को फ़ुर्सत में ख़त लिखने का शौक़ था",
  "pronunciation_hi": "रु-क़-य्या भा-भी को फ़ुर-सत में ख़त लि-ख-ने का शौक़ था"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "भाभी ने शम्मी के भाई के लिए सोने की चूड़ियाँ बेच दीं"',
    'Assemble the sentence about Ruqayya’s sacrifice of golden bangles:',
    NULL, NULL,
    '"भाभी ने" से शुरू करें और "बेच दीं" पर समाप्त करें।', 'Start with "भाभी ने" and conclude with "बेच दीं".',
    'सही वाक्य: "भाभी ने शम्मी के भाई के लिए सोने की चूड़ियाँ बेच दीं"।', 'Correct sentence: "भाभी ने शम्मी के भाई के लिए सोने की चूड़ियाँ बेच दीं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भाभी जान के त्याग पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Bhabhi’s sacrifice",
  "grammar_formula": "कर्ता (भाभी ने) + उद्देश्य (शम्मी के भाई के लिए) + कर्म (सोने की चूड़ियाँ) + क्रिया",
  "tokens": [
    "भाभी",
    "ने",
    "शम्मी",
    "के",
    "भाई",
    "के",
    "लिए",
    "सोने",
    "की",
    "चूड़ियाँ",
    "बेच",
    "दीं"
  ],
  "distractors": [
    "ख़रीद",
    "किताबें"
  ],
  "correct_sentence": "भाभी ने शम्मी के भाई के लिए सोने की चूड़ियाँ बेच दीं",
  "pronunciation_hi": "भा-भी ने शम्-मी के भा-ई के लि-ए सो-ने की चू-ड़ि-याँ बेच दीं"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'संदर्भ प्रयोगशाला (2M उत्तर)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रश्न "रुक़य्या भाभी ने अपनी सोने की चूड़ियाँ क्यों बेचीं?" के लिए सबसे सटीक बोर्ड उत्तर चुनें:',
    'Select the best 2-mark board answer for why Ruqayya sold her golden bangles:',
    NULL, NULL,
    'शम्मी और उसके भाई की एम.ए. परीक्षा की फ़ीस का उल्लेख खोजें।', 'Look for Shammi’s brother’s M.A. exam fee in the explanation.',
    'ग़रीब छात्रा शम्मी के भाई की एम.ए. फ़ीस अदा करने के लिए भाभी ने अपनी सोने की चूड़ियाँ बेच दीं।', 'Selling her golden bangles for Shammi’s brother’s M.A. fee is the exact factual answer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: सोने की चूड़ियों का प्रसंग",
  "scene_title_en": "BSEB Marking Check: The Golden Bangles Incident",
  "prompt_hi": "नीचे दिए गए चार उत्तरों में से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "वे नया मकान ख़रीदना चाहती थीं और विदेश यात्रा पर जाना चाहती थीं।",
      "label_en": "She wanted to buy a new house and travel abroad."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "रुक़य्या भाभी ने अपनी ग़रीब छात्रा शम्मी के भाई की एम.ए. परीक्षा की फ़ीस भरने के लिए अपनी सोने की चूड़ियाँ बेच दीं।",
      "label_en": "Ruqayya Bhabhi sold her golden bangles to pay the M.A. examination fee of her poor student Shammi’s brother."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "उनके देवर अख़्तर ने कविता की किताब छपवाने के लिए चूड़ियाँ माँगी थीं।",
      "label_en": "Her brother-in-law Akhtar asked for the bangles to print his poetry."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "उन्हें सोने के गहने पसंद नहीं थे इसलिए उन्होंने बाज़ार में बेच दिए।",
      "label_en": "She disliked gold jewelry and simply gave them away."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'सोहेल असली नाम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सोहेल अज़ीमाबादी के बचपन (असली) का नाम क्या था?',
    'What was the real/childhood name of Suhail Azimabadi?',
    $json$[{"key":"A","text_hi":"सैयद मुजीबुर्रहमान (سید مجیب الرحمٰن)","text_en":"Syed Mujibur Rahman"},{"key":"B","text_hi":"सैयद हबीबुर्रहमान","text_en":"Syed Habibur Rahman"},{"key":"C","text_hi":"सैयद कलीमुर्रहमान","text_en":"Syed Kalimur Rahman"},{"key":"D","text_hi":"सैयद अज़ीज़ुर्रहमान","text_en":"Syed Azizur Rahman"}]$json$::jsonb, 'A',
    'पटना में 1911 में जन्मे अफ़साना-निगार का मूल नाम।', 'Recall the real name of the 1911 Patna-born writer.',
    'सोहेल अज़ीमाबादी का असली नाम सैयद मुजीबुर्रहमान था।', 'Suhail Azimabadi’s real name was Syed Mujibur Rahman.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'पहला मजमूआ MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'सोहेल अज़ीमाबादी का पहला अफ़सानवी मजमूआ कौन-सा है?',
    'Which is the first short-story collection of Suhail Azimabadi?',
    $json$[{"key":"A","text_hi":"अलाव (الاؤ)","text_en":"Alav"},{"key":"B","text_hi":"चार चेहरे (چار چہرے)","text_en":"Chaar Chehre"},{"key":"C","text_hi":"आदमी के रूप","text_en":"Aadmi Ke Roop"},{"key":"D","text_hi":"दर्पन","text_en":"Darpan"}]$json$::jsonb, 'B',
    'यह संग्रह 1934 ई. में प्रकाशित हुआ था।', 'Published in 1934, its title literally means "Four Faces".',
    '"चार चेहरे" (1934) सोहेल अज़ीमाबादी का पहला अफ़सानवी मजमूआ था।', 'Chaar Chehre (1934) was Suhail Azimabadi’s debut story collection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'रुक़य्या भाभी पात्र MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'अफ़साना "भाभी जान" का केंद्रीय किरदार कौन है?',
    'Who is the central protagonist of the story "Bhabhi Jaan"?',
    $json$[{"key":"A","text_hi":"सकीना भाभी","text_en":"Sakina Bhabhi"},{"key":"B","text_hi":"ज़ैनब भाभी","text_en":"Zainab Bhabhi"},{"key":"C","text_hi":"रुक़य्या भाभी (رقیہ بھابھی)","text_en":"Ruqayya Bhabhi"},{"key":"D","text_hi":"फ़ातिमा भाभी","text_en":"Fatima Bhabhi"}]$json$::jsonb, 'C',
    'कॉलेज में पढ़ाने वाली स्वाभिमानी भाभी का नाम।', 'Recall the name of the dignified college lecturer in the story.',
    'अफ़साना "भाभी जान" की केंद्रीय नायिका रुक़य्या भाभी हैं।', 'Ruqayya Bhabhi is the central protagonist of Bhabhi Jaan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'वेतन व जीविका MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'रुक़य्या भाभी को कॉलेज में पढ़ाने से हर महीने कितनी तनख़्वाह मिलती थी?',
    'What was Ruqayya Bhabhi’s monthly salary at the college?',
    $json$[{"key":"A","text_hi":"200 रुपये","text_en":"Rs. 200"},{"key":"B","text_hi":"300 रुपये","text_en":"Rs. 300"},{"key":"C","text_hi":"500 रुपये","text_en":"Rs. 500"},{"key":"D","text_hi":"400 रुपये","text_en":"Rs. 400"}]$json$::jsonb, 'D',
    'चार सौ रुपये मासिक वेतन और साथ में ट्यूशन।', 'She earned four hundred rupees per month.',
    'अफ़साने के अनुसार रुक़य्या भाभी को कॉलेज से 400 रुपये मासिक वेतन मिलता था।', 'Ruqayya Bhabhi received Rs. 400 per month from the college.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'सोहेल का नॉवेल MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'सोहेल अज़ीमाबादी के प्रसिद्ध नॉवेल (उपन्यास) का नाम क्या है?',
    'What is the title of Suhail Azimabadi’s famous novel?',
    $json$[{"key":"A","text_hi":"बेजड़ के पौधे (بے جڑ کے پودے)","text_en":"Bejad Ke Paudhe"},{"key":"B","text_hi":"उमराव जान अदा","text_en":"Umrao Jaan Ada"},{"key":"C","text_hi":"आग का दरिया","text_en":"Aag Ka Dariya"},{"key":"D","text_hi":"गौदान","text_en":"Godaan"}]$json$::jsonb, 'A',
    'इसका शाब्दिक अर्थ "बिना जड़ के पौधे" होता है।', 'The title translates literally to "Rootless Plants".',
    '"बेजड़ के पौधे" सोहेल अज़ीमाबादी का एकमात्र प्रसिद्ध उर्दू नॉवेल है।', 'Bejad Ke Paudhe is Suhail Azimabadi’s well-known novel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'Exam Pool: अख़बार साथी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'सोहेल अज़ीमाबादी ने पटना से कौन-सा रोज़नामा अख़बार जारी किया था?',
    'Which daily newspaper did Suhail Azimabadi launch from Patna?',
    $json$[{"key":"A","text_hi":"कौमी आवाज़","text_en":"Qaumi Awaz"},{"key":"B","text_hi":"साथी (ساتھی)","text_en":"Saathi"},{"key":"C","text_hi":"अल-हिलाल","text_en":"Al-Hilal"},{"key":"D","text_hi":"अवध पंच","text_en":"Awadh Punch"}]$json$::jsonb, 'B',
    'इसका अर्थ "मित्र / हमसफ़र" होता है।', 'Its name literally means "Companion".',
    'सोहेल अज़ीमाबादी ने पटना से रोज़नामा "साथी" अख़बार निकाला था।', 'He published the daily Urdu newspaper "Saathi" in Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'Exam Pool: भाभी का शौक़', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'फ़ुर्सत के वक़्त रुक़य्या भाभी का सबसे पसंदीदा शौक़ (मश्ग़ला) क्या था?',
    'What was Ruqayya Bhabhi’s favorite pastime in her free time?',
    $json$[{"key":"A","text_hi":"सिनेमा देखना","text_en":"Watching cinema"},{"key":"B","text_hi":"बाज़ार घूमना","text_en":"Shopping in markets"},{"key":"C","text_hi":"ख़त लिखना (خط لکھنا)","text_en":"Writing letters"},{"key":"D","text_hi":"चित्रकारी करना","text_en":"Painting"}]$json$::jsonb, 'C',
    'वे रिश्तेदारों और सहेलियों को चिट्ठियाँ लिखा करती थीं।', 'She enjoyed corresponding with relatives and friends.',
    'फ़ुर्सत के समय रुक़य्या भाभी का सबसे बड़ा मश्ग़ला ख़त लिखना था।', 'Writing letters was Ruqayya Bhabhi’s favorite leisure activity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'Exam Pool: जन्म व वफ़ात', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'सोहेल अज़ीमाबादी का जन्म और इंतिक़ाल क्रमशः किस वर्ष हुआ?',
    'In which years were Suhail Azimabadi born and passed away respectively?',
    $json$[{"key":"A","text_hi":"1905 – 1972","text_en":"1905 – 1972"},{"key":"B","text_hi":"1920 – 1988","text_en":"1920 – 1988"},{"key":"C","text_hi":"1915 – 1985","text_en":"1915 – 1985"},{"key":"D","text_hi":"1911 – 1979","text_en":"1911 – 1979"}]$json$::jsonb, 'D',
    '1911 में पटना में पैदा हुए और 1979 में वफ़ात पाई।', 'Born in 1911 in Patna and passed away in 1979.',
    'सोहेल अज़ीमाबादी का जीवनकाल 1911 ई. से 1979 ई. तक रहा।', 'Suhail Azimabadi lived from 1911 to 1979.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'रुक़य्या भाभी के पति को बार-बार जेल क्यों जाना पड़ता था और भाभी घर कैसे चलाती थीं?',
    'Why was Ruqayya Bhabhi’s husband repeatedly jailed, and how did she run the household?',
    NULL, NULL,
    'सियासत का शौक़ + कॉलेज (₹400) व ट्यूशन का उल्लेख करें।', 'Mention political activism and her Rs. 400 college job plus private tuitions.',
    NULL, NULL,
    'रुक़य्या भाभी के पति (भाईजान) को **सियासत (राजनीति)** का गहरा शौक़ था, जिसके कारण उन्हें बार-बार जेल जाना पड़ता था। ऐसी कठिन परिस्थिति में रुक़य्या भाभी किसी से मदद न माँगकर स्वाभिमान से **कॉलेज में पढ़ाती थीं (400 रुपये मासिक वेतन)** और साथ ही घर पर **ट्यूशन पढ़ाकर** पूरे परिवार का ख़र्च चलाती थीं।', 'Ruqayya Bhabhi’s husband was deeply involved in **politics (Siyasat)**, leading to repeated imprisonments. Displaying remarkable self-reliance, Ruqayya ran the entire household independently through her **Rs. 400 monthly college teaching salary** and **home tuitions**.',
    $json$[{"cue_hi":"भाईजान को सियासत का शौक़ → बार-बार जेल","cue_en":"Husband’s politics -> frequent jail"},{"cue_hi":"कॉलेज (₹400 तनख़्वाह) + ट्यूशन से स्वाभिमानी जीविका","cue_en":"Rs. 400 college salary + tuition"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पति के बार-बार जेल जाने का कारण (सियासत) लिखने पर","criterion_en":"States politics as cause of repeated arrests"},{"step_no":2,"marks":1,"criterion_hi":"कॉलेज वेतन (₹400) व ट्यूशन से घर चलाने का विवरण","criterion_en":"Explains college salary and tuition livelihood"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0002-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch2', 'तवील सवाल — किरदार-निगारी (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'अफ़साना "भाभी जान" के आधार पर रुक़य्या भाभी के चरित्र (किरदार-निगारी) का विस्तार से वर्णन करें।',
    'Write a detailed character sketch of Ruqayya Bhabhi based on Suhail Azimabadi’s story "Bhabhi Jaan".',
    NULL, NULL,
    'परिचय, स्वाभिमान, परोपकार (शम्मी व सोने की चूड़ियाँ), धैर्य व निष्कर्ष लिखें।', 'Cover introduction, self-reliance, generosity to Shammi, patience, and conclusion.',
    NULL, NULL,
    '**रुक़य्या भाभी** सोहेल अज़ीमाबादी के मशहूर अफ़साने **"भाभी जान"** का केंद्रीय और सर्वाधिक प्रभावशाली किरदार हैं:

1. **स्वाभिमानी और मेहनती:** पति के सियासत के कारण बार-बार जेल जाने पर भी वे टूटती नहीं; कॉलेज में पढ़ाकर (₹400 वेतन) व ट्यूशन से इज़्ज़त के साथ घर चलाती हैं।
2. **त्याग और परोपकार की मूर्ति:** वे ग़रीब छात्रा **शम्मी** की पढ़ाई का ख़र्च उठाती हैं और उसके भाई की एम.ए. फ़ीस भरने के लिए अपनी **सोने की चूड़ियाँ** तक बेच देती हैं।
3. **असीम धैर्य और मधुर स्वभाव:** अपने भीतर के दुःख और तन्हाई को छिपाकर हमेशा मुस्कुराती हैं। बेटी रेहाना की परवरिश और देवर अख़्तर के प्रति उनका स्नेह आदर्श है।
4. **साहित्यिक रुचि:** फ़ुर्सत के पलों में ख़त लिखना और अख़्तर के साथ शायरी-अदब की बातें करना उनकी सुसंस्कृत सोच को दर्शाता है।
**निष्कर्ष:** रुक़य्या भाभी शिक्षित, स्वाभिमानी और संवेदनशील भारतीय नारी का अमर आदर्श हैं।', '**Ruqayya Bhabhi** is the unforgettable central protagonist of Suhail Azimabadi’s *Bhabhi Jaan*:

1. **Self-Reliant & Industrious:** Despite her husband’s repeated political imprisonments, she sustains the family with dignity via her Rs. 400 college salary and home tuitions.
2. **Selfless Generosity:** She funds needy student **Shammi’s** education and quietly sells her **golden bangles** to pay Shammi’s brother’s M.A. exam fee.
3. **Quiet Patience & Affection:** Hiding inward sorrow behind a gentle smile, she raises daughter Rehana and encourages brother-in-law Akhtar warmly.
4. **Cultured Sensibility:** Her love of letter-writing and Urdu poetry reflects refined taste and inner strength.
**Conclusion:** Ruqayya Bhabhi stands as an enduring symbol of educated, compassionate womanhood.',
    $json$[{"cue_hi":"सोहेल अज़ीमाबादी का अफ़साना — रुक़य्या भाभी केंद्रीय किरदार","cue_en":"Central heroine of Suhail’s story"},{"cue_hi":"₹400 कॉलेज वेतन + ट्यूशन से स्वाभिमानी जीवन","cue_en":"Rs. 400 salary + tuition dignity"},{"cue_hi":"शम्मी के भाई की एम.ए. फ़ीस हेतु सोने की चूड़ियाँ बेचना","cue_en":"Sold bangles for Shammi’s brother’s M.A. fee"},{"cue_hi":"धैर्य, रेहाना व अख़्तर से स्नेह, ख़त लिखने का शौक़","cue_en":"Patience, warmth & letter-writing"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अफ़साना व मुसन्निफ़ का परिचय","criterion_en":"Introduces story and Suhail Azimabadi"},{"step_no":2,"marks":1.5,"criterion_hi":"स्वाभिमान, कॉलेज नौकरी और पारिवारिक ज़िम्मेदारी का उल्लेख","criterion_en":"Covers self-reliance, college job, and family duty"},{"step_no":3,"marks":1.5,"criterion_hi":"शम्मी व सोने की चूड़ियों के त्याग प्रसंग का वर्णन","criterion_en":"Highlights Shammi and golden bangles sacrifice"},{"step_no":4,"marks":1,"criterion_hi":"धैर्य, ख़त-नवीसी और संतुलित निष्कर्ष","criterion_en":"Concludes with composure, letter-writing, and moral"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-MIL-UR-CH3 — Faraar & Kati Hui Shaakh (Syed Mohammad Mohsin & Dr. Qamar Jahan)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: फ़रार और कटी हुई शाख़ (فرار اور کٹی ہوئی شاخ)",
  "title_en": "30-Second Mindmap: Faraar & Kati Hui Shaakh",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd3-root",
    "label_hi": "فرار اور کٹی ہوئی شاخ",
    "label_en": "Faraar & Kati Hui Shaakh",
    "subtitle_hi": "दरख़्शाँ-2 · दो मनोवैज्ञानिक व सामाजिक अफ़साने",
    "subtitle_en": "Darakhshan-2 · Twin Psychological & Social Afsanas"
  },
  "branches": [
    {
      "id": "urd3-b1",
      "label_hi": "1. सैयद मोहम्मद मोहसिन (فرار)",
      "label_en": "1. Dr. Syed Mohammad Mohsin",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd3-b1a",
          "label_hi": "जन्म: 10 जुलाई 1910 (पटना) | वफ़ात: 2002 (दिल्ली) | विषय: नफ़्सियात (मनोविज्ञान)",
          "label_en": "Born: 10 July 1910 (Patna) | Died: 2002 (Delhi) | Prof. of Psychology, Patna Univ."
        },
        {
          "id": "urd3-b1b",
          "label_hi": "अफ़सानवी मजमूआ: \"अनोखी मुस्कुराहट\" | अन्य: नफ़्सियाती ज़ाविये, ज़ख़्म के फूल",
          "label_en": "Story collection: Anokhi Muskurahat | Also: Nafsiyati Zawiye, Zakhm Ke Phool"
        }
      ]
    },
    {
      "id": "urd3-b2",
      "label_hi": "2. अफ़साना \"फ़रार\" (مہمود)",
      "label_en": "2. Story \"Faraar\" (Mahmood)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd3-b2a",
          "label_hi": "केंद्रीय पात्र: महमूद (10 वर्ष में पिता की मृत्यु) | पत्नी: ज़ुबैदा | दोस्त: अज़ीम",
          "label_en": "Protagonist: Mahmood (father died when he was 10) | Wife: Zubaida | Friend: Azeem"
        },
        {
          "id": "urd3-b2b",
          "label_hi": "थीम: माँ के कठोर स्वभाव व माता-पिता के कलह से उपजा स्त्री-भय व मानसिक पलायन (फ़रार)",
          "label_en": "Theme: Childhood domestic conflict breeds fear of women and psychological escape"
        }
      ]
    },
    {
      "id": "urd3-b3",
      "label_hi": "3. डॉ. क़मर जहाँ (کٹی ہوئی شاخ)",
      "label_en": "3. Dr. Qamar Jahan",
      "color": "#B45309",
      "children": [
        {
          "id": "urd3-b3a",
          "label_hi": "जन्म: 1951–52, बुज़ुर्गद्वार (समस्तीपुर, बिहार) | पिता: सैयद अताउल हक़",
          "label_en": "Born: 1951–52, Buzurgdwar, Samastipur, Bihar | Father: Syed Ataul Haq"
        },
        {
          "id": "urd3-b3b",
          "label_hi": "पहली कहानी: \"जुनून-ए-वफ़ा\" (1966) | संग्रह: चारागर (1983), अजनबी चेहरे (1991), याद नगर",
          "label_en": "First story: Junoon-e-Wafa (1966) | Books: Charagar (1983), Ajnabi Chehre (1991)"
        }
      ]
    },
    {
      "id": "urd3-b4",
      "label_hi": "4. \"कटी हुई शाख़\" का प्रतीक",
      "label_en": "4. Symbolism of Kati Hui Shaakh",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd3-b4a",
          "label_hi": "केंद्रीय पात्र: असद (विदेश/खाड़ी में नौकरी कर धन कमाने वाला युवक)",
          "label_en": "Protagonist: Asad (young man working abroad for wealth)"
        },
        {
          "id": "urd3-b4b",
          "label_hi": "संदेश: वतन व अपनों से कटकर इंसान पेड़ से टूटी सूखी डाल (कटी हुई शाख़) जैसा हो जाता है",
          "label_en": "Message: Cut off from homeland and loved ones, one withers like a severed branch"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd3-sec1",
    "order": 1,
    "heading_hi": "1. डॉ. सैयद मोहम्मद मोहसिन और अफ़साना \"फ़रार\" (मनोवैज्ञानिक विश्लेषण)",
    "heading_en": "1. Dr. Syed Mohammad Mohsin & Psychological Story \"Faraar\"",
    "analogy_hi": "बचपन की गीली मिट्टी पर जो निशान पड़ जाते हैं, वे बड़े होने पर भी आसानी से नहीं मिटते। पटना यूनिवर्सिटी में मनोविज्ञान (नफ़्सियात) के विभागाध्यक्ष **डॉ. सैयद मोहम्मद मोहसिन** ने *\"फ़रार\"* में दिखाया है कि घर के कलह और सख़्ती का बच्चे के कोमल मन पर कितना गहरा असर पड़ता है।",
    "analogy_en": "Impressions stamped on wet clay in childhood harden with age. Patna University Psychology Head **Dr. Syed Mohammad Mohsin** illustrates in *Faraar* how childhood domestic conflict shapes adult psychology.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "महमूद के मानसिक पलायन (फ़रार) की मनोवैज्ञानिक कड़ी",
      "title_en": "Psychological Chain Behind Mahmood’s \"Faraar\" (Escape)",
      "direction": "LR",
      "steps": [
        {
          "id": "f1",
          "label_hi": "1. बचपन का कलह",
          "label_en": "1. Childhood Trauma",
          "detail_hi": "माँ का कठोर स्वभाव व पिता का अपमान",
          "detail_en": "Harsh mother & father’s distress",
          "accent": "slate"
        },
        {
          "id": "f2",
          "label_hi": "2. अनाथपन (उम्र 10)",
          "label_en": "2. Orphaned at 10",
          "detail_hi": "पिता व माँ की मृत्यु; हॉस्टल जीवन",
          "detail_en": "Parents pass away; hostel life",
          "accent": "amber"
        },
        {
          "id": "f3",
          "label_hi": "3. स्त्री-भय व सफलता",
          "label_en": "3. Fear & Career",
          "detail_hi": "डिप्टी कलेक्टर बना, पर शादी से डर",
          "detail_en": "Becomes Deputy Collector yet fears marriage",
          "accent": "indigo"
        },
        {
          "id": "f4",
          "label_hi": "4. ज़ुबैदा से शादी",
          "label_en": "4. Marriage to Zubaida",
          "detail_hi": "अज़ीम के कहने पर विवाह व मानसिक द्वंद्व",
          "detail_en": "Marries Zubaida; inner conflict surfaces",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "f1",
          "to": "f2",
          "label_hi": "आघात",
          "label_en": "Trauma"
        },
        {
          "from": "f2",
          "to": "f3",
          "label_hi": "ग्रंथि",
          "label_en": "Complex"
        },
        {
          "from": "f3",
          "to": "f4",
          "label_hi": "फ़रार",
          "label_en": "Escape"
        }
      ]
    },
    "concept_md_hi": "### डॉ. सैयद मोहम्मद मोहसिन: प्रामाणिक बोर्ड तथ्य\n- **जन्म:** 10 जुलाई 1910, पटना (बिहार) | **पिता:** सैयद मोहम्मद रशीद | **इंतिक़ाल:** 2002 (दिल्ली में इलाज के दौरान)।\n- **पेशा:** पटना यूनिवर्सिटी में **नफ़्सियात (मनोविज्ञान / Psychology)** के प्रोफ़ेसर एवं विभागाध्यक्ष (1953 में सदर-ए-शोबा बने, 1974 में रिटायर हुए)।\n- **प्रमुख पुस्तकें:** अफ़सानवी मजमूआ **अनोखी मुस्कुराहट (انوکھی مسکراہٹ)** (जिसमें *फ़रार* शामिल है), **नफ़्सियाती ज़ाविये** और शेरी मजमूआ **ज़ख़्म के फूल**।\n\n### \"फ़रार\" कहानी का सार\n- **महमूद** एक मेधावी छात्र है, पर बचपन में उसने अपनी तेज़-मिज़ाज माँ को पिता से झगड़ते और उन पर हुक्म चलाते देखा था। जब महमूद 10 साल का था, तब पिता चल बसे और कुछ समय बाद माँ भी न रहीं।\n- हॉस्टल में रहते हुए उसके मन में औरतों के प्रति एक अनजाना डर और नफ़रत (मनोवैज्ञानिक ग्रंथि) बैठ गई। वह पढ़ाई में अव्वल आकर **डिप्टी कलेक्टर** की प्रतियोगिता पास कर लेता है।\n- अपने दोस्त **अज़ीम** के समझाने पर वह **ज़ुबैदा** से शादी कर लेता है, पर शादी की पहली रात ही बचपन के डरावने दृश्य उसकी आँखों के सामने घूम जाते हैं। वह हक़ीक़त से मानसिक रूप से भागने (*फ़रार*) की छटपटाहट महसूस करता है।",
    "concept_md_en": "### Dr. Syed Mohammad Mohsin & \"Faraar\" Overview\n- **Biography:** Born 10 July 1910 in Patna (father: Syed Mohammad Rashid); Head of Psychology at Patna University (1953–1974); passed away in 2002 in Delhi.\n- **Books:** *Anokhi Muskurahat* (short stories), *Nafsiyati Zawiye* (psychology essays), *Zakhm Ke Phool* (poetry).\n- **Plot Summary:** Mahmood grows up witnessing his dominant mother humiliate his gentle father. Orphaned around age 10, he excels academically and qualifies as a **Deputy Collector**, yet harbors a deep psychological fear of women. Persuaded by his friend **Azeem**, he marries **Zubaida**, only for suppressed childhood memories to trigger inner panic and psychological flight (*Faraar*).",
    "exam_tip_hi": "BSEB में बार-बार आने वाले 4 ऑब्जेक्टिव: (1) सैयद मोहम्मद मोहसिन किस विषय के प्रोफ़ेसर थे? **नफ़्सियात (मनोविज्ञान)**, (2) मजमूआ = **अनोखी मुस्कुराहट**, (3) महमूद की पत्नी = **ज़ुबैदा**, (4) महमूद का दोस्त = **अज़ीम**।",
    "exam_tip_en": "Top 4 MCQs: Subject = **Psychology (Nafsiyat)**, collection = **Anokhi Muskurahat**, wife = **Zubaida**, friend = **Azeem**.",
    "glossary_terms": [
      {
        "term_hi": "नफ़्सियात (نفسیات)",
        "term_en": "Nafsiyat",
        "pronunciation_hi": "नफ़्-सि-यात",
        "definition_hi": "मनोविज्ञान (मानव मन और व्यवहार का अध्ययन)।",
        "definition_en": "Psychology — scientific study of mind and behavior."
      },
      {
        "term_hi": "फ़रार (فرار)",
        "term_en": "Faraar",
        "pronunciation_hi": "फ़-रार",
        "definition_hi": "भाग जाना या यथार्थ की ज़िम्मेदारियों से मानसिक पलायन।",
        "definition_en": "Flight or psychological escape from reality."
      }
    ],
    "quick_check": {
      "q_hi": "अफ़साना \"फ़रार\" के मुख्य पात्र महमूद के दोस्त और पत्नी के नाम क्या थे?",
      "q_en": "Name Mahmood’s friend and wife in the story \"Faraar\".",
      "answer_hi": "दोस्त: **अज़ीम (عظیم)** | पत्नी: **ज़ुबैदा (زبیدہ)**।",
      "answer_en": "Friend: **Azeem** | Wife: **Zubaida**."
    }
  },
  {
    "id": "urd3-sec2",
    "order": 2,
    "heading_hi": "2. डॉ. क़मर जहाँ और अफ़साना \"कटी हुई शाख़\" (जड़ों से कटने की पीड़ा)",
    "heading_en": "2. Dr. Qamar Jahan & \"Kati Hui Shaakh\" (Pain of Uprootedness)",
    "analogy_hi": "सोचिए कि आम के हरे-भरे पेड़ से एक टहनी टूटकर अलग गिर जाए — शुरू में वह हरी दिखती है, पर जड़ से कटने के कारण धीरे-धीरे मुरझा जाती है। डॉ. क़मर जहाँ ने *\"कटी हुई शाख़\"* में यही दिखाया है कि केवल पैसा कमाने के लिए वतन, परिवार और संस्कृति से कट जाने वाला इंसान भीतर से अकेला पड़ जाता है।",
    "analogy_en": "A branch severed from a mango tree looks green at first, yet slowly withers away from its roots. In *Kati Hui Shaakh*, Dr. Qamar Jahan shows how chasing wealth abroad can sever a person emotionally from home and identity.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "डॉ. क़मर जहाँ — जीवन और साहित्यिक सफ़र",
      "title_en": "Dr. Qamar Jahan — Biographical & Literary Milestones",
      "caption_hi": "समस्तीपुर से भागलपुर विश्वविद्यालय तक का प्रेरणादायी शैक्षणिक सफ़र",
      "caption_en": "Inspiring academic journey from Samastipur to Bhagalpur University",
      "events": [
        {
          "year": "1951–52",
          "title_hi": "बुज़ुर्गद्वार (समस्तीपुर, बिहार) में जन्म",
          "title_en": "Birth in Buzurgdwar, Samastipur, Bihar",
          "detail_hi": "पिता का नाम: सैयद अताउल हक़; पटना यूनिवर्सिटी से उर्दू में एम.ए. और पीएच.डी. की।",
          "detail_en": "Daughter of Syed Ataul Haq; earned M.A. and Ph.D. in Urdu from Patna University.",
          "highlight": true
        },
        {
          "year": "1966",
          "title_hi": "पहली कहानी \"जुनून-ए-वफ़ा\" प्रकाशित",
          "title_en": "First Story \"Junoon-e-Wafa\" Published",
          "detail_hi": "पटना की मशहूर पत्रिका \"सुबह-ए-नौ\" (माहनामा) में 1966 में छपी।",
          "detail_en": "Published in Patna’s monthly literary magazine \"Subh-e-Nau\".",
          "highlight": true
        },
        {
          "year": "1983 & 1991",
          "title_hi": "प्रमुख कहानी संग्रह: चारागर व अजनबी चेहरे",
          "title_en": "Major Collections: Charagar & Ajnabi Chehre",
          "detail_hi": "चारागर (1983), अजनबी चेहरे (1991) और याद नगर; सुंदरवती महिला कॉलेज, भागलपुर में प्राध्यापन।",
          "detail_en": "Published Charagar (1983), Ajnabi Chehre (1991), Yaad Nagar; taught at S.M. College, Bhagalpur."
        }
      ]
    },
    "concept_md_hi": "### \"कटी हुई शाख़\" अफ़साने का सार और प्रतीकात्मक अर्थ\n- **केंद्रीय पात्र:** **असद** — एक शिक्षित युवक जो बेहतर आमदनी और आधुनिक जीवन की चाह में विदेश (खाड़ी देश) चला जाता है।\n- **अकेलापन और अलगाव:** विदेश में उसके पास पैसा और भौतिक सुविधाएँ तो आ जाती हैं, लेकिन माँ-बाप, दोस्तों, त्योहारों और अपनी मिट्टी की खुशबू छूट जाती है।\n- **लौटने पर बदला हुआ संसार:** जब वह सालों बाद अपने वतन लौटता है, तो उसे लगता है कि रिश्ते बदल चुके हैं, पुराने साथी बिछड़ गए हैं और वह अपने ही घर में अजनबी बन गया है।\n- **शीर्षक की सार्थकता:** जिस तरह पेड़ से **कटी हुई शाख़ (کٹی ہوئی شاخ)** न ज़मीन से जुड़ पाती है और न पेड़ से, उसी तरह अपनी जड़ों से कटा प्रवासी इंसान भीतर से सूखता चला जाता है।",
    "concept_md_en": "### Summary & Symbolism of \"Kati Hui Shaakh\"\n- **Central Character:** **Asad**, an educated young man who migrates abroad seeking prosperity.\n- **Emotional Alienation:** Though he earns wealth, he loses touch with family warmth, childhood friends, and cultural belonging.\n- **Return as a Stranger:** Returning home years later, he finds old bonds altered and feels like a stranger in his own homeland.\n- **Title Meaning:** Like a **severed branch (Kati Hui Shaakh)** cut off from its trunk, an individual detached from roots and loved ones gradually loses inner vitality.",
    "exam_tip_hi": "ध्यान दें: डॉ. क़मर जहाँ की पहली कहानी **\"जुनून-ए-वफ़ा (1966)\"** है जो **\"सुबह-ए-नौ\"** पत्रिका में छपी थी; उनका पहला मजमूआ **\"चारागर (1983)\"** है।",
    "exam_tip_en": "Distinguish carefully: First story = **Junoon-e-Wafa (1966 in Subh-e-Nau)**; First story collection = **Charagar (1983)**.",
    "glossary_terms": [
      {
        "term_hi": "शाख़ (شاخ)",
        "term_en": "Shaakh",
        "pronunciation_hi": "शाख़",
        "definition_hi": "पेड़ की डाली या टहनी।",
        "definition_en": "Branch of a tree."
      },
      {
        "term_hi": "तनहाई / अजनबियत (اجنبیت)",
        "term_en": "Ajnabiyat",
        "pronunciation_hi": "अज्-न-बि-यत",
        "definition_hi": "परायापन और अपनों के बीच अकेला महसूस करना।",
        "definition_en": "Alienation; feeling like a stranger."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. क़मर जहाँ का जन्म बिहार के किस ज़िले में हुआ और उनकी पहली कहानी कौन-सी है?",
      "q_en": "In which Bihar district was Dr. Qamar Jahan born, and what was her first story?",
      "answer_hi": "जन्म: **समस्तीपुर (बुज़ुर्गद्वार)** | पहली कहानी: **जुनून-ए-वफ़ा (1966)**।",
      "answer_en": "Born in **Samastipur (Buzurgdwar)** | First story: **Junoon-e-Wafa (1966)**."
    }
  },
  {
    "id": "urd3-sec3",
    "order": 3,
    "heading_hi": "3. \"फ़रार\" और \"कटी हुई शाख़\" का तुलनात्मक बोर्ड चार्ट",
    "heading_en": "3. Side-by-Side Board Comparison: Faraar vs. Kati Hui Shaakh",
    "analogy_hi": "परीक्षा में दोनों अफ़सानों के लेखक, संग्रह और पात्र अक्सर एक-दूसरे के विकल्पों में मिलाकर दिए जाते हैं। यह तुलनात्मक तालिका आपका सारा भ्रम एक नज़र में दूर कर देगी।",
    "analogy_en": "BSEB examiners often mix authors, protagonists, and books of these two stories in MCQ distractors. This table locks every pairing cleanly.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "फ़रार बनाम कटी हुई शाख़ — 100% बोर्ड तुलना तालिका",
      "title_en": "Faraar vs. Kati Hui Shaakh — Master Comparison Table",
      "headers_hi": [
        "बिंदु",
        "फ़रार (فرار)",
        "कटी हुई शाख़ (کٹی ہوئی شاخ)"
      ],
      "headers_en": [
        "Aspect",
        "Faraar",
        "Kati Hui Shaakh"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुसन्निफ़ (लेखक)",
            "डॉ. सैयद मोहम्मद मोहसिन (पटना, 1910–2002)",
            "डॉ. क़मर जहाँ (समस्तीपुर, जन्म 1951–52)"
          ],
          "cells_en": [
            "Author",
            "Dr. Syed Mohammad Mohsin (Patna, 1910–2002)",
            "Dr. Qamar Jahan (Samastipur, b. 1951–52)"
          ]
        },
        {
          "cells_hi": [
            "विश्वविद्यालय / विषय",
            "पटना यूनिवर्सिटी (नफ़्सियात / मनोविज्ञान)",
            "भागलपुर यूनिवर्सिटी (सुंदरवती महिला कॉलेज, उर्दू)"
          ],
          "cells_en": [
            "Academic Role",
            "Patna University (Psychology Professor)",
            "S.M. College, Bhagalpur (Urdu Professor)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख कहानी संग्रह",
            "अनोखी मुस्कुराहट (انوکھی مسکراہٹ)",
            "चारागर (1983), अजनबी चेहरे (1991), याद नगर"
          ],
          "cells_en": [
            "Story Collections",
            "Anokhi Muskurahat",
            "Charagar (1983), Ajnabi Chehre (1991), Yaad Nagar"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय पात्र",
            "महमूद (डिप्टी कलेक्टर), ज़ुबैदा, अज़ीम",
            "असद (प्रवासी युवक व उसका परिवार)"
          ],
          "cells_en": [
            "Protagonists",
            "Mahmood, Zubaida, Azeem",
            "Asad (migrant youth and his family)"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय विषय",
            "बाल-मनोवैज्ञानिक ग्रंथि और शादी से मानसिक पलायन",
            "प्रवास, भौतिकवाद और अपनी मिट्टी-परिवार से अलगाव"
          ],
          "cells_en": [
            "Core Theme",
            "Childhood psychological complex and fear of marriage",
            "Migration, materialism, and cultural uprootedness"
          ]
        }
      ]
    },
    "concept_md_hi": "### दोनों अफ़सानों का साझा मानवीय संदेश\n- दोनों ही कहानियाँ **मानव मन की भीतरी पीड़ा** को समझाने वाली आधुनिक उर्दू कहानियाँ हैं।\n- **फ़रार** माता-पिता को चेतावनी देता है कि घर का कलह और कठोरता बच्चों के भविष्य को कैसे प्रभावित करती है।\n- **कटी हुई शाख़** नई पीढ़ी को याद दिलाता है कि तरक़्क़ी और रोज़गार ज़रूरी हैं, पर अपनी जड़ों, माता-पिता और वतन से जुड़ाव खोना सबसे बड़ा नुक़सान है।",
    "concept_md_en": "### Shared Human Message of Both Stories\n- Both are sensitive psychological portraits of modern inner loneliness.\n- **Faraar** warns parents how domestic bitterness scars a child’s emotional future.\n- **Kati Hui Shaakh** reminds young people that career success cannot replace family warmth and cultural roots.",
    "exam_tip_hi": "याद रखने की ट्रिक: **मोहसिन = मनोविज्ञान (महमूद = फ़रार)** और **क़मर जहाँ = समस्तीपुर (असद = कटी हुई शाख़)**।",
    "exam_tip_en": "Quick anchor: **Mohsin = Psychology (Mahmood -> Faraar)**; **Qamar Jahan = Samastipur (Asad -> Kati Hui Shaakh)**.",
    "glossary_terms": [
      {
        "term_hi": "तसव्वुर (تصور)",
        "term_en": "Tasawwur",
        "pronunciation_hi": "त-स-व्वुर",
        "definition_hi": "कल्पना या मन में उभरने वाली छवि।",
        "definition_en": "Imagination or mental picture."
      },
      {
        "term_hi": "माहौल (ماحول)",
        "term_en": "Maahaul",
        "pronunciation_hi": "मा-हौल",
        "definition_hi": "परिवेश या वातावरण (घरेलू माहौल)।",
        "definition_en": "Environment or domestic atmosphere."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. सैयद मोहम्मद मोहसिन की मशहूर कहानी-किताब का नाम क्या है?",
      "q_en": "What is the famous short-story collection by Dr. Syed Mohammad Mohsin?",
      "answer_hi": "**अनोखी मुस्कुराहट (انوکھی مسکراہٹ)**।",
      "answer_en": "**Anokhi Muskurahat**."
    }
  },
  {
    "id": "urd3-sec4",
    "order": 4,
    "heading_hi": "4. नफ़्सियाती अफ़साना और अलामती (प्रतीकात्मक) शैली की समझ",
    "heading_en": "4. Understanding Psychological & Symbolic Urdu Fiction",
    "analogy_hi": "जिस तरह डॉक्टर एक्स-रे से शरीर के भीतर की चोट देखता है, उसी तरह **नफ़्सियाती अफ़साना** (फ़रार) इंसान के अवचेतन मन को पढ़ता है; और **अलामती अफ़साना** (कटी हुई शाख़) एक प्रतीक (टूटी डाली) के ज़रिये बड़ी सच्चाई कह देता है।",
    "analogy_en": "Just as an X-ray reveals hidden fractures, psychological fiction (*Faraar*) examines the subconscious mind, while symbolic fiction (*Kati Hui Shaakh*) uses an emblem (a cut branch) to mirror human uprootedness.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आधुनिक उर्दू अफ़साने की दो धाराएँ (दरख़्शाँ-2)",
      "title_en": "Two Modern Streams of Urdu Short Fiction",
      "caption_hi": "नफ़्सियाती (मनोवैज्ञानिक) बनाम अलामती (प्रतीकात्मक) कथा-शैली",
      "caption_en": "Psychological vs. Symbolic storytelling styles in Class 10 Urdu",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 25,
          "width": 265,
          "height": 140,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 162,
          "y": 60,
          "text_hi": "नफ़्सियाती अफ़साना (نفسیاتی)",
          "text_en": "Psychological Story",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 162,
          "y": 92,
          "text_hi": "उदाहरण: फ़रार (सैयद मोहम्मद मोहसिन)",
          "text_en": "Example: Faraar",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 162,
          "y": 118,
          "text_hi": "अवचेतन मन, बचपन की ग्रंथि व डर",
          "text_en": "Subconscious fears & trauma",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 345,
          "y": 25,
          "width": 265,
          "height": 140,
          "rx": 12,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 477,
          "y": 60,
          "text_hi": "अलामती व सामाजिक (علامتی)",
          "text_en": "Symbolic & Social Story",
          "fill": "#0F766E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 477,
          "y": 92,
          "text_hi": "उदाहरण: कटी हुई शाख़ (क़मर जहाँ)",
          "text_en": "Example: Kati Hui Shaakh",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 477,
          "y": 118,
          "text_hi": "टूटी डाली = जड़ों से कटा इंसान",
          "text_en": "Severed branch = uprooted self",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से जुड़े क़वायद बिंदु\n- **अलामत (علامت):** प्रतीक या संकेत (यहाँ \"कटी हुई शाख़\" अपने वतन व रिश्तों से कटे इंसान की अलामत है)।\n- **वाहिद-जमा:** ज़ाविया (زاویہ) → ज़ाविये (زاویے) | शऊर → शऊर | शाख़ (شاخ) → शाख़ें (شاخیں) | ज़ख़्म → ज़ख़्म/ज़ख़्मों।\n- **मुतज़ाद (विलोम):** वतन (وطن) × ग़ुरबत/परदेस | मोहब्बत × नफ़रत | क़रीब × दूर | ख़ुशी × ग़म।",
    "concept_md_en": "### Grammar Notes from Both Stories\n- **Alaamat (علامت):** Literary symbol (\"Kati Hui Shaakh\" symbolizes an uprooted individual).\n- **Plural Forms:** Zawiya -> Zawiye; Shaakh -> Shaakhein.\n- **Antonyms:** Watan (homeland) vs Pardes (foreign land); Mohabbat vs Nafrat; Qareeb vs Door.",
    "exam_tip_hi": "अगर प्रश्न आए *\"अफ़साना कटी हुई शाख़ के उनवान (शीर्षक) की मानवीयत लिखें\"*, तो **अलामत (प्रतीक)** शब्द ज़रूर लिखें।",
    "exam_tip_en": "Whenever asked to justify the title *Kati Hui Shaakh*, explicitly explain it as an **Alaamat (symbol)** of uprootedness.",
    "glossary_terms": [
      {
        "term_hi": "उनवान (عنوان)",
        "term_en": "Unwaan",
        "pronunciation_hi": "उन्-वान",
        "definition_hi": "किसी कहानी, लेख या कविता का शीर्षक।",
        "definition_en": "Title or heading of a literary work."
      },
      {
        "term_hi": "शऊर (شعور)",
        "term_en": "Sha-oor",
        "pronunciation_hi": "श-ऊर",
        "definition_hi": "चेतना, समझ और विवेक।",
        "definition_en": "Consciousness, awareness, and sensibility."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. क़मर जहाँ ने पटना से एम.ए. और पीएच.डी. के बाद किस कॉलेज में अध्यापन किया?",
      "q_en": "At which college did Dr. Qamar Jahan teach after completing her Ph.D.?",
      "answer_hi": "**सुंदरवती महिला कॉलेज (S.M. College), भागलपुर** में उर्दू की प्राध्यापिका रहीं।",
      "answer_en": "She taught Urdu at **Sundarwati Mahila College (S.M. College), Bhagalpur**."
    }
  },
  {
    "id": "urd3-sec5-translation",
    "order": 5,
    "heading_hi": "5. दोनों अफ़सानों के प्रमुख अंशों का उर्दू → सरल हिंदी अनुवाद व शब्दार्थ",
    "heading_en": "5. Key Excerpts of Faraar & Kati Hui Shaakh — Bilingual Translation",
    "analogy_hi": "नीचे दोनों कहानियों के मुख्य उर्दू वाक्यों और उनके सरल हिंदी-अंग्रेज़ी अर्थ को एक साथ सजाया गया है ताकि आप बोर्ड में किसी भी इक़्तिबास (अंश) को तुरंत पहचान सकें।",
    "analogy_en": "Reviewing the key original Urdu lines from both stories side by side helps you identify any extract instantly in the exam.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "फ़रार व कटी हुई शाख़ — प्रमुख अंशों का अनुवाद",
      "title_en": "Faraar & Kati Hui Shaakh — Excerpt Translation Table",
      "caption_hi": "दोनों अफ़सानों की केंद्रीय पंक्तियों का सटीक अनुवाद",
      "caption_en": "Accurate bilingual meaning of core sentences from both stories",
      "headers_hi": [
        "पाठ व प्रसंग",
        "मूल उर्दू वाक्य (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Story & Context",
        "Original Urdu Line",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "फ़रार — बचपन का असर",
            "محمود کے ذہن پر بچپن کے تلخ گھریلو ماحول نے گہرا نفسیاتی اثر ڈالا تھا۔",
            "महमूद के मन पर बचपन के कड़वे घरेलू वातावरण ने गहरा मनोवैज्ञानिक प्रभाव डाला था।"
          ],
          "cells_en": [
            "Faraar — Childhood",
            "محمود کے ذہن پر بچپن کے تلخ گھریلو ماحول نے گہرا نفسیاتی اثر ڈالا تھا۔",
            "The bitter domestic climate of childhood left a deep psychological mark on Mahmood’s mind."
          ]
        },
        {
          "cells_hi": [
            "फ़रार — प्रतियोगिता में सफलता",
            "محمود نے محنت سے تعلیم حاصل کی اور ڈپٹی کلکٹر کے مقابلے میں کامیاب ہوا۔",
            "महमूद ने मेहनत से शिक्षा प्राप्त की और डिप्टी कलेक्टर की प्रतियोगिता परीक्षा में सफल हुआ।"
          ],
          "cells_en": [
            "Faraar — Career",
            "محمود نے محنت سے تعلیم حاصل کی اور ڈپٹی کلکٹر کے مقابلے میں کامیاب ہوا۔",
            "Mahmood studied diligently and succeeded in the Deputy Collector competition."
          ]
        },
        {
          "cells_hi": [
            "फ़रार — शादी का द्वंद्व",
            "دوست عظیم کے مشورے پر اس نے زبیدہ سے شادی کی مگر دل کا خوف ختم نہ ہوا۔",
            "दोस्त अज़ीम की सलाह पर उसने ज़ुबैदा से शादी की, मगर उसके मन का डर समाप्त न हुआ।"
          ],
          "cells_en": [
            "Faraar — Marriage",
            "دوست عظیم کے مشورے پر اس نے زبیدہ سے شادی کی مگر دل کا خوف ختم نہ ہوا۔",
            "On friend Azeem’s advice he married Zubaida, yet his inner fear did not vanish."
          ]
        },
        {
          "cells_hi": [
            "कटी हुई शाख़ — प्रवास",
            "دولت کی تلاش میں انسان اپنے وطن اور اپنوں سے دور جا کر تنہا ہو جاتا ہے۔",
            "दौलत की तलाश में इंसान अपने वतन और अपनों से दूर जाकर भीतर से अकेला हो जाता है।"
          ],
          "cells_en": [
            "Kati Hui Shaakh — Migration",
            "دولت کی تلاش میں انسان اپنے وطن اور اپنوں سے دور جا کر تنہا ہو جاتا ہے۔",
            "In pursuit of wealth, a person drifts far from homeland and family and grows lonely."
          ]
        },
        {
          "cells_hi": [
            "कटी हुई शाख़ — प्रतीक",
            "اپنی جڑوں سے کٹ کر آدمی درخت سے ٹوٹی ہوئی کٹی ہوئی شاخ کی مانند سوکھ جاتا ہے۔",
            "अपनी जड़ों से कटकर मनुष्य पेड़ से टूटी हुई \"कटी हुई शाख़\" के समान भीतर से सूख जाता है।"
          ],
          "cells_en": [
            "Kati Hui Shaakh — Symbol",
            "اپنی جڑوں سے کٹ کر آدمی درخت سے ٹوٹی ہوئی کٹی ہوئی شاخ کی مانند سوکھ جاتا ہے۔",
            "Cut off from one’s roots, a human being withers like a severed branch broken from a tree."
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण उर्दू शब्दार्थ (الفاظ و معانی)\n- **तल्ख़ (تلخ):** कड़वा, कटु (तल्ख़ तजुर्बा = कड़वा अनुभव)।\n- **ज़ेहन (ذہن):** मस्तिष्क, बुद्धि, मन।\n- **मुक़ाबला (مقابلہ):** प्रतियोगिता या प्रतिस्पर्धा।\n- **मशविरा (مشورہ):** सलाह, परामर्श।\n- **ख़ौफ़ (خوف):** भय, डर।\n- **मानिंद (مانند):** के समान, की तरह।\n- **जड़ (جڑ):** मूल आधार, परंपरा और परिवार।",
    "concept_md_en": "### Key Vocabulary from Both Stories\n- **Talkh (تلخ):** Bitter or harsh.\n- **Zehn (ذہن):** Mind or intellect.\n- **Muqabla (مقابلہ):** Competitive examination or contest.\n- **Mashwara (مشورہ):** Advice or counsel.\n- **Khauf (خوف):** Fear.\n- **Maanind (مانند):** Like / similar to.",
    "exam_tip_hi": "उर्दू के मुहावरेदार शब्दों जैसे **तल्ख़ (कड़वा)** और **मशविरा (सलाह)** का उपयोग आपके 5-अंकीय उत्तर की भाषा को तुरंत निखार देता है।",
    "exam_tip_en": "Using authentic terms like *Talkh* (bitter) and *Mashwara* (advice) elevates your 5-mark Urdu prose.",
    "glossary_terms": [
      {
        "term_hi": "तल्ख़ (تلخ)",
        "term_en": "Talkh",
        "pronunciation_hi": "तल्ख़",
        "definition_hi": "कड़वा या दुखद (जैसे बचपन की कड़वी यादें)।",
        "definition_en": "Bitter or painful."
      },
      {
        "term_hi": "मानिंद (مانند)",
        "term_en": "Maanind",
        "pronunciation_hi": "मा-निंद",
        "definition_hi": "के समान या जैसा।",
        "definition_en": "Like / resembling."
      }
    ],
    "quick_check": {
      "q_hi": "महमूद ने किस प्रतियोगी परीक्षा में सफलता प्राप्त की थी?",
      "q_en": "Which competitive examination did Mahmood pass?",
      "answer_hi": "महमूद ने **डिप्टी कलेक्टर (Deputy Collector)** की प्रतियोगिता परीक्षा पास की थी।",
      "answer_en": "Mahmood qualified for the **Deputy Collector** competitive examination."
    }
  },
  {
    "id": "urd3-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "दोनों पाठों से बिहार बोर्ड में हर साल 6 से 8 अंक के प्रश्न आते हैं। नीचे दरख़्शाँ के सभी मुख़्तसर तरीन, मुख़्तसर और तवील सवालों के सटीक उत्तर दिए गए हैं।",
    "analogy_en": "Together, Faraar and Kati Hui Shaakh account for 6–8 marks in BSEB papers. Practice every textbook Q&A below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "फ़रार और कटी हुई शाख़ — संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर बैंक",
      "title_en": "Faraar & Kati Hui Shaakh — Complete Textbook Exercise Q&A",
      "caption_hi": "दरख़्शाँ-2 के दोनों अफ़सानों के प्रामाणिक बोर्ड उत्तर",
      "caption_en": "Verified board answers for textbook exercises of both stories",
      "headers_hi": [
        "पाठ व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Chapter & Type",
        "Textbook Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "फ़रार — मुख़्तसर तरीन 1",
            "सैयद मोहम्मद मोहसिन की पैदाइश किस शहर में हुई?",
            "पटना शहर में (10 जुलाई 1910 ई. को)।"
          ],
          "cells_en": [
            "Faraar — VS 1",
            "In which city was Syed Mohammad Mohsin born?",
            "Patna, Bihar (on 10 July 1910)."
          ]
        },
        {
          "cells_hi": [
            "फ़रार — मुख़्तसर तरीन 2",
            "सैयद मोहम्मद मोहसिन किस विषय के प्रोफ़ेसर थे?",
            "नफ़्सियात (मनोविज्ञान / Psychology) के प्रोफ़ेसर थे।"
          ],
          "cells_en": [
            "Faraar — VS 2",
            "Which subject did he teach as professor?",
            "Psychology (Nafsiyat) at Patna University."
          ]
        },
        {
          "cells_hi": [
            "फ़रार — मुख़्तसर तरीन 3",
            "अफ़साना \"फ़रार\" के केंद्रीय किरदार का नाम क्या है?",
            "महमूद (محمود)।"
          ],
          "cells_en": [
            "Faraar — VS 3",
            "Who is the central character of Faraar?",
            "Mahmood."
          ]
        },
        {
          "cells_hi": [
            "फ़रार — मुख़्तसर तरीन 4",
            "महमूद की अहलिया (पत्नी) का नाम क्या था?",
            "ज़ुबैदा (زبیدہ)।"
          ],
          "cells_en": [
            "Faraar — VS 4",
            "What was Mahmood’s wife’s name?",
            "Zubaida."
          ]
        },
        {
          "cells_hi": [
            "कटी हुई शाख़ — VS 1",
            "क़मर जहाँ की पैदाइश कब और कहाँ हुई?",
            "1951–52 ई. में बुज़ुर्गद्वार, ज़िला समस्तीपुर (बिहार) में।"
          ],
          "cells_en": [
            "Kati Hui Shaakh — VS 1",
            "When and where was Qamar Jahan born?",
            "1951–52 in Buzurgdwar, Samastipur district, Bihar."
          ]
        },
        {
          "cells_hi": [
            "कटी हुई शाख़ — VS 2",
            "क़मर जहाँ की पहली कहानी कौन-सी है और किस पत्रिका में छपी?",
            "\"जुनून-ए-वफ़ा\" (1966), माहनामा \"सुबह-ए-नौ\" (पटना) में।"
          ],
          "cells_en": [
            "Kati Hui Shaakh — VS 2",
            "First story of Qamar Jahan and its magazine?",
            "Junoon-e-Wafa (1966) in monthly Subh-e-Nau (Patna)."
          ]
        },
        {
          "cells_hi": [
            "कटी हुई शाख़ — VS 3",
            "क़मर जहाँ के दो अफ़सानवी मजमूओं के नाम लिखें।",
            "(1) चारागर (1983) और (2) अजनबी चेहरे (1991) (तीसरा: याद नगर)।"
          ],
          "cells_en": [
            "Kati Hui Shaakh — VS 3",
            "Name two story collections of Qamar Jahan.",
            "Charagar (1983) and Ajnabi Chehre (1991) (also Yaad Nagar)."
          ]
        }
      ]
    },
    "concept_md_hi": "### मुख़्तसर (2M) और तवील (5M) मॉडल उत्तर\n1. **प्रश्न (2M — BSEB 2023):** *महमूद शादी करने से क्यों घबराता था?*\n   - **उत्तर:** बचपन में महमूद ने अपनी माँ के कठोर स्वभाव और माता-पिता के रोज़ाना के झगड़ों को देखा था। इसका उसके बाल-मन पर इतना गहरा मनोवैज्ञानिक असर पड़ा कि उसके दिल में औरतों और शादी के प्रति डर बैठ गया।\n2. **प्रश्न (2M — BSEB 2024):** *अफ़साना \"कटी हुई शाख़\" का केंद्रीय विचार क्या है?*\n   - **उत्तर:** इस अफ़साने का केंद्रीय विचार यह है कि जब कोई नौजवान केवल दौलत और शोहरत के लिए अपने वतन, परिवार और सांस्कृतिक जड़ों से कट जाता है, तो वह पेड़ से टूटी हुई \"कटी हुई शाख़\" की तरह अकेला और भावशून्य हो जाता है।\n3. **प्रश्न (5M — BSEB 2022):** *\"फ़रार\" अफ़साने का ख़ुलासा अपने अल्फ़ाज़ में लिखें।*\n   - **उत्तर:** डॉ. सैयद मोहम्मद मोहसिन का अफ़साना \"फ़रार\" एक श्रेष्ठ मनोवैज्ञानिक कहानी है। इसका मुख्य पात्र महमूद बचपन में माँ की सख़्ती और घरेलू कलह का शिकार होता है। 10 वर्ष की आयु में पिता और फिर माँ के इंतिक़ाल के बाद वह हॉस्टल में पढ़ता है। वह मेधावी होकर डिप्टी कलेक्टर बन जाता है, किंतु बचपन की कड़वी यादें उसे स्त्रियों से दूर रखती हैं। दोस्त अज़ीम के समझाने पर वह ज़ुबैदा से विवाह करता है, पर पहली ही रात बचपन की दहशत उसके मन में उभर आती है और वह मानसिक पलायन (फ़रार) की स्थिति में पहुँच जाता है।",
    "concept_md_en": "### Short (2M) & Long (5M) Textbook Model Answers\n1. **Q (2M — BSEB 2023):** *Why was Mahmood afraid of getting married?*\n   - **Ans:** Witnessing his harsh mother and frequent parental quarrels in childhood created a lasting psychological complex in Mahmood, making him fear women and marriage.\n2. **Q (2M — BSEB 2024):** *What is the central theme of \"Kati Hui Shaakh\"?*\n   - **Ans:** The story conveys that chasing wealth far away from one’s homeland and family leaves a person emotionally isolated—withered like a branch cut off from its tree.\n3. **Q (5M — BSEB 2022):** *Summarize the story \"Faraar\".*\n   - **Ans:** Written by Patna University psychology professor Dr. Syed Mohammad Mohsin, *Faraar* traces Mahmood’s psychological scars from a turbulent childhood. Orphaned around age 10, he excels in studies and becomes a Deputy Collector, yet avoids women due to buried trauma. Persuaded by friend Azeem to marry Zubaida, he finds old fears resurfacing on his wedding night, pushing him into inner flight (*Faraar*).",
    "exam_tip_hi": "सैयद मोहम्मद मोहसिन का जन्म **1910 (पटना)** और इंतिक़ाल **2002 (दिल्ली)** — दोनों तारीख़ें बोर्ड ऑब्जेक्टिव में बार-बार आती हैं।",
    "exam_tip_en": "Remember both dates for Dr. Syed Mohammad Mohsin: Born **1910 (Patna)**, Passed away **2002 (Delhi)**.",
    "glossary_terms": [
      {
        "term_hi": "अहलिया (اہلیہ)",
        "term_en": "Ahliya",
        "pronunciation_hi": "अह्-लि-या",
        "definition_hi": "पत्नी या जीवनसंगिनी (महमूद की अहलिया ज़ुबैदा थी)।",
        "definition_en": "Wife / spouse."
      },
      {
        "term_hi": "माहनामा (ماہنامہ)",
        "term_en": "Maahnaama",
        "pronunciation_hi": "माह्-ना-मा",
        "definition_hi": "महीने में एक बार प्रकाशित होने वाली मासिक पत्रिका।",
        "definition_en": "Monthly magazine (e.g., *Subh-e-Nau*)."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. क़मर जहाँ के वालिद (पिता) का नाम क्या था?",
      "q_en": "What was Dr. Qamar Jahan’s father’s name?",
      "answer_hi": "उनके वालिद का नाम **सैयद अताउल हक़ (سید عطاء الحق)** था।",
      "answer_en": "Her father’s name was **Syed Ataul Haq**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "डॉ. मोहसिन",
      "fact_hi": "जन्म: 10 जुलाई 1910 (पटना), वफ़ात: 2002 (दिल्ली); पटना वि.वि. में नफ़्सियात के प्रोफ़ेसर; संग्रह: अनोखी मुस्कुराहट।",
      "fact_en": "Dr. S.M. Mohsin (1910–2002), Psychology Prof., Patna Univ.; book: Anokhi Muskurahat."
    },
    {
      "tag": "फ़रार के पात्र",
      "fact_hi": "महमूद (डिप्टी कलेक्टर), ज़ुबैदा (पत्नी), अज़ीम (दोस्त)।",
      "fact_en": "Faraar cast: Mahmood (Deputy Collector), Zubaida (wife), Azeem (friend)."
    },
    {
      "tag": "डॉ. क़मर जहाँ",
      "fact_hi": "जन्म: 1951–52, बुज़ुर्गद्वार (समस्तीपुर); पिता: सैयद अताउल हक़; कॉलेज: S.M. College भागलपुर।",
      "fact_en": "Dr. Qamar Jahan (b. 1951–52, Samastipur); father: Syed Ataul Haq; S.M. College Bhagalpur."
    },
    {
      "tag": "क़मर जहाँ की किताबें",
      "fact_hi": "पहली कहानी: जुनून-ए-वफ़ा (1966, सुबह-ए-नौ); संग्रह: चारागर (1983), अजनबी चेहरे (1991), याद नगर।",
      "fact_en": "First story: Junoon-e-Wafa (1966); Books: Charagar (1983), Ajnabi Chehre (1991), Yaad Nagar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सैयद मोहम्मद मोहसिन को उर्दू का प्रोफ़ेसर लिख देना।",
      "mistake_en": "Writing Urdu instead of Psychology as Mohsin’s subject.",
      "fix_hi": "वे पटना यूनिवर्सिटी में **नफ़्सियात (मनोविज्ञान / Psychology)** के प्रोफ़ेसर थे!",
      "fix_en": "He was Professor and Head of **Psychology (Nafsiyat)** at Patna University."
    },
    {
      "mistake_hi": "\"जुनून-ए-वफ़ा\" और \"चारागर\" में भ्रम करना।",
      "mistake_en": "Confusing Junoon-e-Wafa with Charagar.",
      "fix_hi": "**जुनून-ए-वफ़ा (1966)** = पहली कहानी (पत्रिका सुबह-ए-नौ); **चारागर (1983)** = पहला कहानी संग्रह।",
      "fix_en": "**Junoon-e-Wafa (1966)** = first story; **Charagar (1983)** = first story collection."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "महमूद की मनोवैज्ञानिक ग्रंथि और \"फ़रार\" का ख़ुलासा",
      "topic_en": "Mahmood’s Trauma & Summary of Faraar",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"कटी हुई शाख़\" के शीर्षक की सार्थकता और क़मर जहाँ की जीवनी",
      "topic_en": "Symbolism of Kati Hui Shaakh & Qamar Jahan Bio",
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
  'bseb-10-mil-ur-ch3',
  2,
  'छात्र डॉ. सैयद मोहम्मद मोहसिन के "फ़रार" और डॉ. क़मर जहाँ की "कटी हुई शाख़" का मनोवैज्ञानिक व प्रतीकात्मक अर्थ समझेंगे और दोनों लेखकों के तथ्यों में बिना भ्रम सही उत्तर दे सकेंगे।',
  'Students will analyze the psychological depth of Faraar and symbolic message of Kati Hui Shaakh while keeping both authors’ facts cleanly distinct.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अफ़साना \"फ़रार\" — मनोविज्ञान और महमूद का चरित्र",
    "phase_en": "Story \"Faraar\" — Psychology & Mahmood’s Conflict",
    "teacher_action_hi": "पटना यूनिवर्सिटी के मनोविज्ञान प्रोफ़ेसर डॉ. मोहसिन का परिचय दें। महमूद के बचपन, हॉस्टल जीवन, डिप्टी कलेक्टर बनने और ज़ुबैदा से विवाह के मानसिक द्वंद्व को ब्लैकबोर्ड फ़्लोचार्ट से समझाएँ।",
    "teacher_action_en": "Introduce Dr. Mohsin of Patna University and map Mahmood’s childhood trauma, career success, and marriage anxiety via a flowchart.",
    "student_check_hi": "पूछें: \"महमूद को शादी के लिए किस दोस्त ने राज़ी किया?\" (अज़ीम) और \"मोहसिन के मजमूए का नाम क्या है?\" (अनोखी मुस्कुराहट)।",
    "student_check_en": "Ask: Which friend convinced Mahmood to marry? (Azeem). Name Mohsin’s collection? (Anokhi Muskurahat)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अफ़साना \"कटी हुई शाख़\" — प्रतीक व तुलनात्मक अभ्यास",
    "phase_en": "Story \"Kati Hui Shaakh\" — Symbolism & Comparative Drill",
    "teacher_action_hi": "एक पेड़ और टूटी टहनी का उदाहरण देकर \"कटी हुई शाख़\" का प्रतीकात्मक अर्थ समझाएँ। डॉ. क़मर जहाँ (समस्तीपुर) की रचनाएँ व दोनों पाठों का तुलनात्मक चार्ट कॉपी में बनवाएँ।",
    "teacher_action_en": "Use the severed branch metaphor to unpack alienation in Kati Hui Shaakh, then guide students through the comparative author table.",
    "student_check_hi": "छात्रों से दोनों लेखकों के जन्म-ज़िले और पहले मजमूए का मौखिक मिलान कराएँ।",
    "student_check_en": "Run an oral check matching both authors to their birth districts and debut books."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड तुलना बॉक्स: फ़रार बनाम कटी हुई शाख़",
    "heading_en": "Blackboard Comparison: Faraar vs Kati Hui Shaakh",
    "points_hi": [
      "फ़रार: डॉ. सैयद मोहम्मद मोहसिन (1910 पटना – 2002 दिल्ली) | विषय: नफ़्सियात | संग्रह: अनोखी मुस्कुराहट",
      "फ़रार पात्र: महमूद (डिप्टी कलेक्टर), ज़ुबैदा (पत्नी), अज़ीम (दोस्त)",
      "कटी हुई शाख़: डॉ. क़मर जहाँ (1951–52, बुज़ुर्गद्वार, समस्तीपुर) | पिता: सैयद अताउल हक़",
      "क़मर जहाँ कृतियाँ: जुनून-ए-वफ़ा (1966, सुबह-ए-नौ), चारागर (1983), अजनबी चेहरे (1991), याद नगर"
    ],
    "points_en": [
      "Faraar: Dr. S.M. Mohsin (1910–2002) | Psychology | Anokhi Muskurahat",
      "Faraar Cast: Mahmood, Zubaida, Azeem",
      "Kati Hui Shaakh: Dr. Qamar Jahan (Samastipur) | Father: Syed Ataul Haq",
      "Works: Junoon-e-Wafa (1966), Charagar (1983), Ajnabi Chehre (1991)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "दो टीमें — फ़रार बनाम कटी हुई शाख़ क्विज़ (5 मिनट)",
    "title_en": "Two-Team Rapid Quiz: Faraar vs Kati Hui Shaakh",
    "materials_hi": "ब्लैकबोर्ड पर दो कॉलम व चॉक",
    "materials_en": "Chalkboard divided into two columns",
    "steps_hi": "कक्षा को 2 टीमों में बाँटें। शिक्षक एक तथ्य बोलें (जैसे \"सुबह-ए-नौ\", \"ज़ुबैदा\", \"चारागर\", \"नफ़्सियात\") और टीमें तुरंत पाठ व लेखक का नाम बताएँ।",
    "steps_en": "Split the class into two teams; call out clues (Subh-e-Nau, Zubaida, Charagar, Nafsiyat) for rapid identification."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "दोनों लेखकों का तुलनात्मक चार्ट (जन्म, स्थान, विषय, पुस्तकें) कॉपी में लिखें।",
    "task_en": "Write the side-by-side bio and book table for both authors."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों के 7 मुख़्तसर तरीन और 2 मुख़्तसर प्रश्न उत्तर सहित हल करें।",
    "task_en": "Solve all 7 very-short and 2 short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"अच्छे घरेलू माहौल का बच्चों के विकास पर क्या प्रभाव पड़ता है?\" फ़रार के संदर्भ में 6 वाक्य लिखें।",
    "task_en": "Write 6 sentences linking a healthy home environment to Faraar’s message."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"कटी हुई शाख़\" को केवल जंगल या पेड़ काटने की पर्यावरण कहानी समझ लेते हैं।",
    "misconception_en": "Students read Kati Hui Shaakh literally as a story about tree-cutting.",
    "correction_hi": "समझाएँ कि \"कटी हुई शाख़\" एक **प्रतीक (अलामत)** है — अपनी मिट्टी व परिवार से कटकर अकेले पड़ने वाले आधुनिक इंसान का।",
    "correction_en": "Explain that the cut branch is a metaphor for emotional detachment from homeland and family."
  },
  {
    "misconception_hi": "सैयद मोहम्मद मोहसिन और सोहेल अज़ीमाबादी की किताबें आपस में मिला देना।",
    "misconception_en": "Mixing Mohsin’s and Suhail’s story collections.",
    "correction_hi": "सोहेल = चार चेहरे/अलाव; मोहसिन = अनोखी मुस्कुराहट/नफ़्सियाती ज़ाविये।",
    "correction_en": "Suhail = Chaar Chehre/Alav; Mohsin = Anokhi Muskurahat/Nafsiyati Zawiye."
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
    '10000012-0003-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'सैयद मोहम्मद मोहसिन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'डॉ. सैयद मोहम्मद मोहसिन के विषय, संग्रह और फ़रार के पात्र याद करें।',
    'Recall Dr. Syed Mohammad Mohsin’s subject, collection, and Faraar cast.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "سید محمد محسن — जन्म, विषय, अफ़सानवी मजमूआ और \"फ़रार\" के 3 पात्र बताएँ।",
  "front_en": "Dr. Syed Mohammad Mohsin — Birth, subject, book, and 3 characters of Faraar.",
  "back_hi": "जन्म: 10 जुलाई 1910 (पटना) · विषय: नफ़्सियात (मनोविज्ञान) · संग्रह: अनोखी मुस्कुराहट · पात्र: महमूद, ज़ुबैदा, अज़ीम।",
  "back_en": "Born: 10 July 1910 (Patna) · Subject: Psychology · Book: Anokhi Muskurahat · Cast: Mahmood, Zubaida, Azeem.",
  "pronunciation_hi": "नफ़्-सि-यात · अ-नो-खी मु-स्कु-रा-हट · मह-मूद",
  "mnemonic_hi": "म-म-म ट्रिक: मोहसिन = मनोविज्ञान = महमूद!",
  "mnemonic_en": "M-M-M link: Mohsin -> Mind (Psychology) -> Mahmood!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'डॉ. क़मर जहाँ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'डॉ. क़मर जहाँ का जन्म-स्थान, पहली कहानी और तीनों संग्रह याद करें।',
    'Recall Dr. Qamar Jahan’s birthplace, debut story, and three collections.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ڈاکٹر قمر جہاں — जन्म-स्थान, पहली कहानी (पत्रिका सहित) और 3 मजमूए बताएँ।",
  "front_en": "Dr. Qamar Jahan — Birthplace, debut story & magazine, and 3 collections.",
  "back_hi": "जन्म: बुज़ुर्गद्वार (समस्तीपुर, 1951–52) · पहली कहानी: जुनून-ए-वफ़ा (1966, सुबह-ए-नौ) · संग्रह: चारागर (1983), अजनबी चेहरे (1991), याद नगर।",
  "back_en": "Samastipur (1951–52) · First story: Junoon-e-Wafa (1966, Subh-e-Nau) · Books: Charagar (1983), Ajnabi Chehre (1991), Yaad Nagar.",
  "pronunciation_hi": "जु-नू-ने-व-फ़ा · चा-रा-गर · अज्-न-बी चेह-रे",
  "mnemonic_hi": "क्रम याद करें: जुनून-ए-वफ़ा (1966) → चारागर (1983) → अजनबी चेहरे (1991)!",
  "mnemonic_en": "Timeline: Junoon-e-Wafa (1966) -> Charagar (1983) -> Ajnabi Chehre (1991)."
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'लेखक व कृति मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match each title or character in Column A with its correct match in Column B:',
    NULL, NULL,
    'फ़रार और कटी हुई शाख़ के तथ्यों को अलग-अलग पहचानें।', 'Separate the facts of Faraar and Kati Hui Shaakh accurately.',
    'अनोखी मुस्कुराहट = सैयद मोहम्मद मोहसिन, चारागर = डॉ. क़मर जहाँ, ज़ुबैदा = महमूद की पत्नी, जुनून-ए-वफ़ा = सुबह-ए-नौ (1966)।', 'All four pairs match their authentic authors and literary sources.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match works and characters accurately",
  "pairs": [
    {
      "id": "u3-m1",
      "left_hi": "अनोखी मुस्कुराहट",
      "left_en": "Anokhi Muskurahat",
      "right_hi": "डॉ. सैयद मोहम्मद मोहसिन",
      "right_en": "Dr. Syed Mohammad Mohsin"
    },
    {
      "id": "u3-m2",
      "left_hi": "चारागर (1983)",
      "left_en": "Charagar (1983)",
      "right_hi": "डॉ. क़मर जहाँ का पहला मजमूआ",
      "right_en": "Dr. Qamar Jahan’s first collection"
    },
    {
      "id": "u3-m3",
      "left_hi": "ज़ुबैदा (زبیدہ)",
      "left_en": "Zubaida",
      "right_hi": "महमूद की पत्नी (फ़रार)",
      "right_en": "Mahmood’s wife in Faraar"
    },
    {
      "id": "u3-m4",
      "left_hi": "जुनून-ए-वफ़ा (1966)",
      "left_en": "Junoon-e-Wafa (1966)",
      "right_hi": "माहनामा सुबह-ए-नौ में पहली कहानी",
      "right_en": "Debut story in Subh-e-Nau"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "सैयद मोहम्मद मोहसिन पटना यूनिवर्सिटी में नफ़्सियात के प्रोफ़ेसर थे"',
    'Build the factual sentence about Dr. Syed Mohammad Mohsin:',
    NULL, NULL,
    '"सैयद मोहम्मद मोहसिन" से शुरू करें और "प्रोफ़ेसर थे" पर समाप्त करें।', 'Start with "सैयद मोहम्मद मोहसिन" and finish with "प्रोफ़ेसर थे".',
    'सही वाक्य: "सैयद मोहम्मद मोहसिन पटना यूनिवर्सिटी में नफ़्सियात के प्रोफ़ेसर थे"।', 'Correct sentence: "सैयद मोहम्मद मोहसिन पटना यूनिवर्सिटी में नफ़्सियात के प्रोफ़ेसर थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "डॉ. मोहसिन के विषय पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Assemble the fact on Dr. Mohsin’s professorship",
  "grammar_formula": "कर्ता + संस्थान (पटना यूनिवर्सिटी में) + विषय (नफ़्सियात के) + पद",
  "tokens": [
    "सैयद",
    "मोहम्मद",
    "मोहसिन",
    "पटना",
    "यूनिवर्सिटी",
    "में",
    "नफ़्सियात",
    "के",
    "प्रोफ़ेसर",
    "थे"
  ],
  "distractors": [
    "भूगोल",
    "वकील"
  ],
  "correct_sentence": "सैयद मोहम्मद मोहसिन पटना यूनिवर्सिटी में नफ़्सियात के प्रोफ़ेसर थे",
  "pronunciation_hi": "सै-यद मो-ह-म्मद मोह-सिन पट-ना यू-नि-वर-सि-टी में नफ़्-सि-यात के प्रो-फ़े-सर थे"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "डॉ. क़मर जहाँ की पहली कहानी जुनून-ए-वफ़ा थी"',
    'Assemble the factual sentence on Dr. Qamar Jahan’s debut story:',
    NULL, NULL,
    '"डॉ. क़मर जहाँ की" से शुरू करें और "थी" अंत में रखें।', 'Begin with "डॉ. क़मर जहाँ की" and end with "थी".',
    'सही वाक्य: "डॉ. क़मर जहाँ की पहली कहानी जुनून-ए-वफ़ा थी"।', 'Correct sentence: "डॉ. क़मर जहाँ की पहली कहानी जुनून-ए-वफ़ा थी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "डॉ. क़मर जहाँ की पहली कहानी पर वाक्य बनाएँ",
  "prompt_en": "Build the sentence about Qamar Jahan’s first story",
  "grammar_formula": "लेखिका (डॉ. क़मर जहाँ की) + विशेषण (पहली कहानी) + नाम + क्रिया",
  "tokens": [
    "डॉ.",
    "क़मर",
    "जहाँ",
    "की",
    "पहली",
    "कहानी",
    "जुनून-ए-वफ़ा",
    "थी"
  ],
  "distractors": [
    "अलाव",
    "भाभी"
  ],
  "correct_sentence": "डॉ. क़मर जहाँ की पहली कहानी जुनून-ए-वफ़ा थी",
  "pronunciation_hi": "डॉ. क़-मर ज-हाँ की पह-ली क-हा-नी जु-नू-ने-व-फ़ा थी"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'संदर्भ प्रयोगशाला (प्रतीक)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड में "कटी हुई शाख़" शीर्षक का सही साहित्यिक अर्थ बताने वाला उत्तर चुनें:',
    'Choose the highest-scoring BSEB explanation of the symbolic title "Kati Hui Shaakh":',
    NULL, NULL,
    'अपनी मिट्टी, परिवार और जड़ों से कटने के प्रतीकात्मक भाव को पहचानें।', 'Identify the answer explaining emotional detachment from homeland and roots.',
    'यह शीर्षक एक प्रतीक है जो दिखाता है कि वतन व परिवार से कटकर मनुष्य टूटी डाल की तरह अकेला और भावशून्य हो जाता है।', 'Explaining the severed branch as a symbol of emotional uprootedness earns full marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर मूल्यांकन: \"कटी हुई शाख़\" का प्रतीकात्मक अर्थ",
  "scene_title_en": "BSEB Rubric Check: Symbolism of Kati Hui Shaakh",
  "prompt_hi": "परीक्षक इनमें से किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer fulfills the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "यह कहानी केवल लकड़ी काटने वाले एक बढ़ई के व्यापार का वर्णन करती है।",
      "label_en": "It merely describes a carpenter cutting timber for trade."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "यह एक ऐतिहासिक युद्ध की कहानी है जिसमें बाग़ उजड़ जाते हैं।",
      "label_en": "It is a historical battle narrative about ruined orchards."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "\"कटी हुई शाख़\" उस आधुनिक इंसान का प्रतीक है जो धन की तलाश में अपने वतन, परिवार और जड़ों से कटकर भीतर से अकेला व सूखा हो जाता है।",
      "label_en": "\"Kati Hui Shaakh\" symbolizes the modern individual who migrates for wealth and withers emotionally after detaching from homeland and family roots."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "इसमें पेड़ लगाने और सिंचाई की वैज्ञानिक विधियाँ बताई गई हैं।",
      "label_en": "It teaches scientific methods of tree irrigation."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'मोहसिन विषय MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'डॉ. सैयद मोहम्मद मोहसिन किस विषय के प्रोफ़ेसर थे?',
    'Which subject was Dr. Syed Mohammad Mohsin a professor of?',
    $json$[{"key":"A","text_hi":"इतिहास (تاریخ)","text_en":"History"},{"key":"B","text_hi":"नफ़्सियात / मनोविज्ञान (نفسیات)","text_en":"Psychology (Nafsiyat)"},{"key":"C","text_hi":"फ़ारसी (فارسی)","text_en":"Persian"},{"key":"D","text_hi":"अर्थशास्त्र","text_en":"Economics"}]$json$::jsonb, 'B',
    'इसी विषय के कारण उनकी कहानियों में गहरी मानसिक पड़ताल दिखती है।', 'His academic discipline is reflected in his psychological fiction.',
    'डॉ. सैयद मोहम्मद मोहसिन पटना यूनिवर्सिटी में नफ़्सियात (मनोविज्ञान) के विभागाध्यक्ष व प्रोफ़ेसर थे।', 'He served as Professor and Head of Psychology at Patna University.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'फ़रार केंद्रीय पात्र MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'अफ़साना "फ़रार (فرار)" का केंद्रीय पात्र कौन है?',
    'Who is the central protagonist of the story "Faraar"?',
    $json$[{"key":"A","text_hi":"महमूद (محمود)","text_en":"Mahmood"},{"key":"B","text_hi":"अख़्तर","text_en":"Akhtar"},{"key":"C","text_hi":"सिराज","text_en":"Siraj"},{"key":"D","text_hi":"बरकत अली","text_en":"Barkat Ali"}]$json$::jsonb, 'A',
    'वह डिप्टी कलेक्टर बनता है और ज़ुबैदा से शादी करता है।', 'He becomes a Deputy Collector and marries Zubaida.',
    'महमूद अफ़साना "फ़रार" का केंद्रीय किरदार है।', 'Mahmood is the central protagonist of Faraar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'अनोखी मुस्कुराहट MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'अफ़सानवी मजमूआ "अनोखी मुस्कुराहट (انوکھی مسکراہٹ)" के लेखक कौन हैं?',
    'Who authored the story collection "Anokhi Muskurahat"?',
    $json$[{"key":"A","text_hi":"सोहेल अज़ीमाबादी","text_en":"Suhail Azimabadi"},{"key":"B","text_hi":"निगार अज़ीम","text_en":"Nigar Azim"},{"key":"C","text_hi":"डॉ. सैयद मोहम्मद मोहसिन","text_en":"Dr. Syed Mohammad Mohsin"},{"key":"D","text_hi":"डॉ. क़मर जहाँ","text_en":"Dr. Qamar Jahan"}]$json$::jsonb, 'C',
    '"फ़रार" कहानी इसी अफ़सानवी मजमूए में संकलित है।', 'The story "Faraar" is published in this very collection.',
    '"अनोखी मुस्कुराहट" डॉ. सैयद मोहम्मद मोहसिन का प्रसिद्ध कहानी संग्रह है।', 'Anokhi Muskurahat was written by Dr. Syed Mohammad Mohsin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'क़मर जहाँ जन्म-ज़िला MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'डॉ. क़मर जहाँ की पैदाइश बिहार के किस ज़िले में हुई?',
    'In which district of Bihar was Dr. Qamar Jahan born?',
    $json$[{"key":"A","text_hi":"सीतामढ़ी","text_en":"Sitamarhi"},{"key":"B","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"C","text_hi":"पटना","text_en":"Patna"},{"key":"D","text_hi":"समस्तीपुर (سمستی پور)","text_en":"Samastipur"}]$json$::jsonb, 'D',
    'गाँव बुज़ुर्गद्वार इसी ज़िले में स्थित है।', 'Village Buzurgdwar lies in this Bihar district.',
    'डॉ. क़मर जहाँ का जन्म समस्तीपुर ज़िले के बुज़ुर्गद्वार गाँव में हुआ था।', 'Dr. Qamar Jahan was born in Buzurgdwar, Samastipur district.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'क़मर जहाँ पहली कहानी MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'डॉ. क़मर जहाँ की पहली कहानी "जुनून-ए-वफ़ा" किस वर्ष और किस पत्रिका में छपी?',
    'In which year and magazine was Dr. Qamar Jahan’s debut story "Junoon-e-Wafa" published?',
    $json$[{"key":"A","text_hi":"1966 में माहनामा \"सुबह-ए-नौ\" (पटना)","text_en":"1966 in monthly \"Subh-e-Nau\" (Patna)"},{"key":"B","text_hi":"1983 में \"चारागर\"","text_en":"1983 in \"Charagar\""},{"key":"C","text_hi":"1934 में \"साथी\"","text_en":"1934 in \"Saathi\""},{"key":"D","text_hi":"1991 में \"आजकल\"","text_en":"1991 in \"Aajkal\""}]$json$::jsonb, 'A',
    'पटना से निकलने वाली मशहूर मासिक पत्रिका "सुबह-ए-नौ" याद करें।', 'Recall Patna’s monthly literary magazine "Subh-e-Nau" in 1966.',
    '"जुनून-ए-वफ़ा" 1966 ई. में पटना के माहनामा "सुबह-ए-नौ" में प्रकाशित हुई थी।', 'Junoon-e-Wafa appeared in 1966 in Patna’s monthly magazine Subh-e-Nau.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'Exam Pool: चारागर संग्रह', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'डॉ. क़मर जहाँ का पहला अफ़सानवी मजमूआ "चारागर (چارہ گر)" किस वर्ष प्रकाशित हुआ?',
    'In which year was Dr. Qamar Jahan’s first story collection "Charagar" published?',
    $json$[{"key":"A","text_hi":"1966 ई.","text_en":"1966"},{"key":"B","text_hi":"1983 ई.","text_en":"1983"},{"key":"C","text_hi":"1991 ई.","text_en":"1991"},{"key":"D","text_hi":"1975 ई.","text_en":"1975"}]$json$::jsonb, 'B',
    '1983 में चारागर और 1991 में अजनबी चेहरे प्रकाशित हुआ।', 'Charagar appeared in 1983, followed by Ajnabi Chehre in 1991.',
    'डॉ. क़मर जहाँ का पहला अफ़सानवी मजमूआ "चारागर" 1983 ई. में प्रकाशित हुआ।', 'Charagar was published in 1983.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'Exam Pool: महमूद की पत्नी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'अफ़साना "फ़रार" में महमूद की शादी किससे होती है?',
    'Whom does Mahmood marry in the story "Faraar"?',
    $json$[{"key":"A","text_hi":"जमीला","text_en":"Jamila"},{"key":"B","text_hi":"शम्मी","text_en":"Shammi"},{"key":"C","text_hi":"ज़ुबैदा (زبیدہ)","text_en":"Zubaida"},{"key":"D","text_hi":"इरफ़ाना","text_en":"Irfana"}]$json$::jsonb, 'C',
    'दोस्त अज़ीम के मशविरे पर महमूद ने उससे निकाह किया था।', 'Mahmood married her upon friend Azeem’s persuasion.',
    'अफ़साना "फ़रार" में महमूद की पत्नी का नाम ज़ुबैदा है।', 'Zubaida is Mahmood’s wife in Faraar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'Exam Pool: मोहसिन जन्म व वफ़ात', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'डॉ. सैयद मोहम्मद मोहसिन की पैदाइश किस वर्ष हुई थी?',
    'In which year was Dr. Syed Mohammad Mohsin born?',
    $json$[{"key":"A","text_hi":"1905 ई.","text_en":"1905"},{"key":"B","text_hi":"1920 ई.","text_en":"1920"},{"key":"C","text_hi":"1938 ई.","text_en":"1938"},{"key":"D","text_hi":"1910 ई.","text_en":"1910"}]$json$::jsonb, 'D',
    '10 जुलाई 1910 को पटना में पैदा हुए और 2002 में इंतिक़ाल हुआ।', 'Born on 10 July 1910 in Patna.',
    'डॉ. सैयद मोहम्मद मोहसिन का जन्म 10 जुलाई 1910 ई. को पटना में हुआ था।', 'Dr. Syed Mohammad Mohsin was born on 10 July 1910 in Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'महमूद के मन में औरतों और शादी के प्रति डर (मनोवैज्ञानिक ग्रंथि) क्यों बैठ गई थी?',
    'Why did Mahmood develop a psychological fear of women and marriage in "Faraar"?',
    NULL, NULL,
    'बचपन में माँ का कठोर व्यवहार और माता-पिता के कलह का प्रभाव लिखें।', 'Explain his harsh mother and childhood exposure to domestic quarrels.',
    NULL, NULL,
    'बचपन में महमूद ने अपनी तेज़-मिज़ाज माँ को बार-बार अपने शांत स्वभाव वाले पिता से झगड़ते और उन्हें अपमानित करते देखा था। लगभग 10 वर्ष की आयु में माता-पिता के इंतिक़ाल के बाद भी उन कड़वे दृश्यों का उसके बाल-मन पर गहरा **नफ़्सियाती (मनोवैज्ञानिक)** असर रह गया, जिसके कारण वह औरतों और शादी से डरने लगा।', 'In childhood, Mahmood repeatedly witnessed his harsh mother quarrel with and humiliate his gentle father. Even after losing both parents around age 10, those bitter scenes remained etched in his subconscious, leaving him with a deep **psychological fear** of women and marriage.',
    $json$[{"cue_hi":"बचपन में माँ का कठोर स्वभाव और घरेलू कलह","cue_en":"Harsh mother & parental conflict"},{"cue_hi":"अवचेतन मन में स्थायी नफ़्सियाती ग्रंथि व स्त्री-भय","cue_en":"Lasting subconscious fear of marriage"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बचपन के घरेलू कलह व माँ के व्यवहार का उल्लेख","criterion_en":"Mentions childhood domestic conflict and mother’s harshness"},{"step_no":2,"marks":1,"criterion_hi":"मानसिक/नफ़्सियाती ग्रंथि व शादी से डर का निष्कर्ष","criterion_en":"Links conflict to lasting psychological fear of marriage"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0003-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch3', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"फ़रार" और "कटी हुई शाख़" दोनों अफ़सानों के केंद्रीय विचार और उनके लेखकों के साहित्यिक योगदान की समीक्षा करें।',
    'Discuss the central themes of "Faraar" and "Kati Hui Shaakh" along with the literary contributions of their authors.',
    NULL, NULL,
    'दोनों लेखकों का परिचय + दोनों कहानियों का सार + मानवीय संदेश चार चरणों में लिखें।', 'Cover both authors, both central plots, and their modern human message in 4 clear steps.',
    NULL, NULL,
    'बिहार बोर्ड कक्षा 10 **दरख़्शाँ-2** में संकलित **फ़रार** और **कटी हुई शाख़** आधुनिक उर्दू अफ़साने की दो सशक्त रचनाएँ हैं:

1. **डॉ. सैयद मोहम्मद मोहसिन और "फ़रार":** पटना यूनिवर्सिटी में नफ़्सियात के प्रोफ़ेसर डॉ. मोहसिन (1910–2002) ने *"अनोखी मुस्कुराहट"* के माध्यम से उर्दू में मनोवैज्ञानिक अफ़साने को नई ऊँचाई दी। *"फ़रार"* का नायक महमूद डिप्टी कलेक्टर बनने के बावजूद बचपन के घरेलू कलह से उपजे स्त्री-भय के कारण ज़ुबैदा से शादी के बाद भी मानसिक पलायन (फ़रार) महसूस करता है।
2. **डॉ. क़मर जहाँ और "कटी हुई शाख़":** समस्तीपुर की डॉ. क़मर जहाँ ने *जुनून-ए-वफ़ा (1966)*, *चारागर (1983)* और *अजनबी चेहरे (1991)* जैसी रचनाएँ दीं। *"कटी हुई शाख़"* दिखाती है कि केवल धन कमाने के लिए वतन व परिवार से दूर जाने वाला इंसान पेड़ से टूटी सूखी डाली जैसा अकेला हो जाता है।
3. **साझा मानवीय संदेश:** जहाँ *फ़रार* स्वस्थ पारिवारिक वातावरण के महत्व पर ज़ोर देता है, वहीं *कटी हुई शाख़* अपनी मिट्टी, संस्कृति और रिश्तों से जुड़े रहने की सीख देती है।', 'Both **Faraar** and **Kati Hui Shaakh** in *Darakhshan Part-2* showcase Bihar’s finest modern Urdu short fiction:

1. **Dr. Syed Mohammad Mohsin & "Faraar":** Head of Psychology at Patna University (1910–2002) and author of *Anokhi Muskurahat*, Dr. Mohsin reveals how Mahmood’s childhood exposure to parental conflict haunts him even after becoming a Deputy Collector and marrying Zubaida.
2. **Dr. Qamar Jahan & "Kati Hui Shaakh":** Born in Samastipur and author of *Junoon-e-Wafa* (1966), *Charagar* (1983), and *Ajnabi Chehre* (1991), she uses the metaphor of a severed branch to portray the alienation of modern youths detached from homeland and family.
3. **Shared Human Insight:** Together they remind society that emotional health—rooted in loving homes and living cultural bonds—matters far more than external status or wealth.',
    $json$[{"cue_hi":"डॉ. मोहसिन (पटना, नफ़्सियात, अनोखी मुस्कुराहट) → फ़रार","cue_en":"Dr. Mohsin (Psychology, Anokhi Muskurahat) -> Faraar"},{"cue_hi":"महमूद का बचपन, डिप्टी कलेक्टर, अज़ीम व ज़ुबैदा","cue_en":"Mahmood’s trauma, career & marriage"},{"cue_hi":"डॉ. क़मर जहाँ (समस्तीपुर, चारागर, अजनबी चेहरे) → कटी हुई शाख़","cue_en":"Dr. Qamar Jahan (Samastipur, Charagar) -> Kati Hui Shaakh"},{"cue_hi":"जड़ों से कटने की पीड़ा और स्वस्थ परिवार का संदेश","cue_en":"Uprootedness vs. loving roots"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"डॉ. सैयद मोहम्मद मोहसिन और \"फ़रार\" की मनोवैज्ञानिक थीम","criterion_en":"Explains Dr. Mohsin and psychological core of Faraar"},{"step_no":2,"marks":1.5,"criterion_hi":"डॉ. क़मर जहाँ और \"कटी हुई शाख़\" का प्रतीकात्मक संदेश","criterion_en":"Explains Dr. Qamar Jahan and symbolism of Kati Hui Shaakh"},{"step_no":3,"marks":1,"criterion_hi":"प्रमुख कृतियों व पात्रों का प्रामाणिक उल्लेख","criterion_en":"Cites authentic books and key characters"},{"step_no":4,"marks":1,"criterion_hi":"दोनों पाठों का संतुलित मानवीय निष्कर्ष","criterion_en":"Provides cohesive comparative conclusion"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-10-MIL-UR-CH4 — Aashiyana & Aalami Hiddat / Global Warming (Nigar Azim & Science Essay)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: आशियाना और आलमी हिद्दत (آشیانہ اور عالمی حدت)",
  "title_en": "30-Second Mindmap: Aashiyana & Global Warming",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd4-root",
    "label_hi": "آشیانہ اور عالمی حدت",
    "label_en": "Aashiyana & Global Warming",
    "subtitle_hi": "दरख़्शाँ-2 · पारिवारिक अफ़साना + पर्यावरणीय मज़मून",
    "subtitle_en": "Darakhshan-2 · Family Story + Environmental Essay"
  },
  "branches": [
    {
      "id": "urd4-b1",
      "label_hi": "1. निगार अज़ीम (نگار عظیم)",
      "label_en": "1. Author Nigar Azim",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd4-b1a",
          "label_hi": "असली नाम: मलका मेहर निगार (ملکہ مہر نگار) | एम.ए. (उर्दू, ड्राइंग-पेंटिंग), पीएच.डी.",
          "label_en": "Real name: Malka Mehar Nigar | M.A. & Ph.D. (thesis on Manto)"
        },
        {
          "id": "urd4-b1b",
          "label_hi": "संग्रह: \"अक्स\" (1990), \"गहन\" (1999) | सफ़रनामा: \"गर्द-ए-आवारगी\"",
          "label_en": "Story books: Aks (1990), Gahan (1999) | Travelogue: Gard-e-Aawargi"
        }
      ]
    },
    {
      "id": "urd4-b2",
      "label_hi": "2. अफ़साना \"आशियाना\" पात्र",
      "label_en": "2. Aashiyana Characters",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd4-b2a",
          "label_hi": "बरकत अली सिद्दीक़ी व पत्नी ज़रीना (बुज़ुर्ग माता-पिता) — अपना घर \"आशियाना\" चाहते हैं",
          "label_en": "Barkat Ali Siddiqui & Zareena — parents craving their own home"
        },
        {
          "id": "urd4-b2b",
          "label_hi": "बेटा सिराज (बेंगलुरु में नौकरी) व बहू इरफ़ाना (कहानी की आधुनिक पीढ़ी)",
          "label_en": "Son Siraj & daughter-in-law Irfana in Bangalore"
        }
      ]
    },
    {
      "id": "urd4-b3",
      "label_hi": "3. आलमी हिद्दत के कारण",
      "label_en": "3. Causes of Global Warming",
      "color": "#B45309",
      "children": [
        {
          "id": "urd4-b3a",
          "label_hi": "ग्रीनहाउस गैसें: CO2 (31% वृद्धि), मीथेन (149% वृद्धि), N2O, CFCs",
          "label_en": "Greenhouse gases: CO2 (+31%), Methane (+149%), N2O, CFCs"
        },
        {
          "id": "urd4-b3b",
          "label_hi": "पिछले 100 वर्षों में धरती का औसत तापमान लगभग 0.75°C बढ़ा",
          "label_en": "Earth’s average temperature rose ~0.75°C over the past century"
        }
      ]
    },
    {
      "id": "urd4-b4",
      "label_hi": "4. समाधान व अंतर्राष्ट्रीय पहल",
      "label_en": "4. Solutions & Global Treaties",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd4-b4a",
          "label_hi": "क्योटो प्रोटोकॉल (जापान, 2007/1997 संधि) और 2008 बाल विज्ञान कांग्रेस (दीमापुर, नागालैंड)",
          "label_en": "Kyoto Protocol & 2008 Bal Vigyan Congress in Dimapur, Nagaland"
        },
        {
          "id": "urd4-b4b",
          "label_hi": "डॉ. ए.पी.जे. अब्दुल कलाम का मंत्र: ज़्यादा पेड़ लगाना (शजरकारी) और स्वच्छ ऊर्जा",
          "label_en": "Dr. A.P.J. Abdul Kalam’s remedy: mass tree planting & clean energy"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd4-sec1",
    "order": 1,
    "heading_hi": "1. निगार अज़ीम और अफ़साना \"आशियाना\" (अपना घर बनाम पराई सुविधा)",
    "heading_en": "1. Nigar Azim & \"Aashiyana\" (The Irreplaceable Warmth of One’s Own Home)",
    "analogy_hi": "सोने के पिंजरे में भले ही बढ़िया दाना-पानी मिले, पर चिड़िया को असली सुकून अपने तिनकों से बने छोटे से **आशियाने (घोंसले)** में ही मिलता है। निगार अज़ीम के अफ़साने *\"आशियाना\"* में बुज़ुर्ग दंपत्ति बरकत अली सिद्दीक़ी और ज़रीना को बेटे सिराज के बेंगलुरु वाले बड़े घर में भी अपने पुराने घर की आज़ादी की याद सताती है।",
    "analogy_en": "Even a gilded cage cannot replace the freedom of a bird’s own nest (**Aashiyana**). In Nigar Azim’s story, elderly parents Barkat Ali Siddiqui and Zareena feel stifled even inside their loving son Siraj’s Bangalore home.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "निगार अज़ीम व अफ़साना \"आशियाना\" — प्रमुख बोर्ड तथ्य",
      "title_en": "Nigar Azim & \"Aashiyana\" — High-Yield Board Facts",
      "headers_hi": [
        "बिंदु",
        "प्रामाणिक विवरण (दरख़्शाँ-2)",
        "परीक्षा महत्व"
      ],
      "headers_en": [
        "Aspect",
        "Verified Textbook Fact",
        "Exam Relevance"
      ],
      "rows": [
        {
          "cells_hi": [
            "असली नाम",
            "मलका मेहर निगार (ملکہ مہر نگار)",
            "लगभग हर वर्ष OMR में पूछा जाता है"
          ],
          "cells_en": [
            "Real Name",
            "Malka Mehar Nigar",
            "Asked nearly every year in OMR"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख अफ़साना संग्रह",
            "अक्स (ععکس — 1990) और गहन (گہن — 1999)",
            "दोनों संग्रहों के प्रकाशन वर्ष याद रखें"
          ],
          "cells_en": [
            "Story Collections",
            "Aks (1990) and Gahan (1999)",
            "Remember exact years 1990 & 1999"
          ]
        },
        {
          "cells_hi": [
            "सफ़रनामा व शोध",
            "सफ़रनामा: गर्द-ए-आवारगी | पीएच.डी.: सआदत हसन मंटो पर",
            "अति महत्वपूर्ण ऑब्जेक्टिव तथ्य"
          ],
          "cells_en": [
            "Travelogue & Ph.D.",
            "Gard-e-Aawargi | Ph.D. thesis on Manto",
            "Top objective questions"
          ]
        },
        {
          "cells_hi": [
            "कहानी के मुख्य पात्र",
            "बरकत अली सिद्दीक़ी, ज़रीना (माँ), सिराज (बेटा), इरफ़ाना (बहू)",
            "पात्र-संबंध मिलान के लिए अनिवार्य"
          ],
          "cells_en": [
            "Main Characters",
            "Barkat Ali Siddiqui, Zareena, Siraj, Irfana",
            "Key for character matching & 2M Qs"
          ]
        }
      ]
    },
    "concept_md_hi": "### अफ़साना \"आशियाना\" का मर्मस्पर्शी कथानक\n- **बरकत अली सिद्दीक़ी** और उनकी पत्नी **ज़रीना** ने सारी उम्र मेहनत से अपना छोटा-सा घर (*आशियाना*) बसाया था। रिटायर होने के बाद बेटे **सिराज** और बहू **इरफ़ाना** के आग्रह पर वे अपने घर में ताला लगाकर **बेंगलुरु** में उनके साथ रहने आ जाते हैं।\n- सिराज और इरफ़ाना दोनों नौकरी करते हैं और माता-पिता का पूरा सम्मान करते हैं, लेकिन शहर की व्यस्त ज़िंदगी में बरकत अली व ज़रीना को लगता है कि वे अपने ही बेटे के घर में \"मेहमान\" बन गए हैं — न अपनी मर्ज़ी से रसोई सँभाल सकते हैं, न पुराने पड़ोसियों जैसा अपनापन मिलता है।\n- अंततः दोनों बुज़ुर्ग तय करते हैं कि वे अपने पुराने शहर और अपने छोटे से **आशियाने** में लौट जाएँगे जहाँ स्वाभिमान और सुकून है।",
    "concept_md_en": "### Story Arc of \"Aashiyana\"\n- Retired couple **Barkat Ali Siddiqui** and **Zareena** lock up their beloved old house to live with their son **Siraj** and daughter-in-law **Irfana** in **Bangalore**.\n- Although Siraj and Irfana are respectful, their busy urban lifestyle unintentionally makes the elderly parents feel idle and dependent—like guests rather than masters of their own home.\n- Recognizing that self-respect and quiet belonging matter more than modern comfort, Barkat and Zareena resolve to return to their own modest **Aashiyana**.",
    "exam_tip_hi": "ध्यान रखें: निगार अज़ीम का पहला संग्रह **\"अक्स\" (1990)**, दूसरा **\"गहन\" (1999)**, और सफ़रनामा **\"गर्द-ए-आवारगी\"** है। सिराज **बेंगलुरु** में नौकरी करता था।",
    "exam_tip_en": "Lock these four facts: *Aks* (1990), *Gahan* (1999), *Gard-e-Aawargi* (travelogue), and Siraj’s city **Bangalore**.",
    "glossary_terms": [
      {
        "term_hi": "आशियाना (آشیانہ)",
        "term_en": "Aashiyana",
        "pronunciation_hi": "आ-शि-या-ना",
        "definition_hi": "घोंसला, अपना घर या सुखद निवास-स्थान।",
        "definition_en": "Nest or cherished personal home."
      },
      {
        "term_hi": "सफ़रनामा (سفرنامہ)",
        "term_en": "Safarnaama",
        "pronunciation_hi": "स-फ़र-ना-मा",
        "definition_hi": "यात्रा वृत्तांत (यात्रा के अनुभवों पर आधारित पुस्तक)।",
        "definition_en": "Travelogue documenting journeys and observations."
      }
    ],
    "quick_check": {
      "q_hi": "अफ़साना \"आशियाना\" में सिराज की पत्नी (बहू) का नाम क्या था?",
      "q_en": "What was the name of Siraj’s wife in the story \"Aashiyana\"?",
      "answer_hi": "उनका नाम **इरफ़ाना (عرفانہ)** था।",
      "answer_en": "Her name was **Irfana (عرفانہ)**."
    }
  },
  {
    "id": "urd4-sec2",
    "order": 2,
    "heading_hi": "2. आलमी हिद्दत (عالمی حدت / Global Warming): वैज्ञानिक कारण व आँकड़े",
    "heading_en": "2. Aalami Hiddat (Global Warming): Scientific Causes & BSEB Data",
    "analogy_hi": "गर्मी के मौसम में यदि किसी कार के शीशे पूरी तरह बंद करके उसे धूप में खड़ा कर दिया जाए, तो अंदर की हवा बहुत ज़्यादा गर्म हो जाती है क्योंकि धूप अंदर तो आती है पर गर्मी बाहर नहीं निकल पाती। ठीक यही **ग्रीनहाउस प्रभाव** धरती के वायुमंडल में बढ़ रही गैसों के कारण हो रहा है — इसी को उर्दू में **आलमी हिद्दत (عالمی حدت)** कहते हैं।",
    "analogy_en": "Just as a closed car parked in the Bihar summer sun traps heat inside, rising greenhouse gases trap solar heat in Earth’s atmosphere—a crisis called **Aalami Hiddat (Global Warming)**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "आलमी हिद्दत (ग्लोबल वार्मिंग) की कारण-परिणाम श्रृंखला",
      "title_en": "Cause-and-Effect Chain of Global Warming (Aalami Hiddat)",
      "direction": "LR",
      "steps": [
        {
          "id": "gw1",
          "label_hi": "1. मानवीय गतिविधियाँ",
          "label_en": "1. Human Causes",
          "detail_hi": "जंगल कटाई, कारख़ाने, वाहन व कोयला",
          "detail_en": "Deforestation, factories, fossil fuels",
          "accent": "slate"
        },
        {
          "id": "gw2",
          "label_hi": "2. ग्रीनहाउस गैसें",
          "label_en": "2. Greenhouse Gases",
          "detail_hi": "CO2 (+31%), मीथेन (+149%), CFCs",
          "detail_en": "CO2 (+31%), Methane (+149%), CFCs",
          "accent": "amber"
        },
        {
          "id": "gw3",
          "label_hi": "3. तापमान में वृद्धि",
          "label_en": "3. Temperature Rise",
          "detail_hi": "100 वर्षों में ~0.75°C वृद्धि",
          "detail_en": "~0.75°C rise over 100 years",
          "accent": "indigo"
        },
        {
          "id": "gw4",
          "label_hi": "4. जलवायु संकट",
          "label_en": "4. Climate Crisis",
          "detail_hi": "ग्लेशियर पिघलना, बाढ़ व सूखा",
          "detail_en": "Melting glaciers, floods & droughts",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "gw1",
          "to": "gw2",
          "label_hi": "उत्सर्जन",
          "label_en": "Emission"
        },
        {
          "from": "gw2",
          "to": "gw3",
          "label_hi": "ऊष्मा क़ैद",
          "label_en": "Heat Trap"
        },
        {
          "from": "gw3",
          "to": "gw4",
          "label_hi": "संकट",
          "label_en": "Impact"
        }
      ]
    },
    "concept_md_hi": "### दरख़्शाँ-2 मज़मून \"आलमी हिद्दत\" के सटीक बोर्ड तथ्य\n- **आलमी हिद्दत क्या है?** धरती के औसत तापमान में लगातार हो रही खतरनाक बढ़ोतरी को **आलमी हिद्दत (Global Warming)** कहते हैं। यह एक **माख़ूज़ मज़मून (वैज्ञानिक लेख)** है।\n- **प्रमुख ग्रीनहाउस गैसें:** कार्बन डाइऑक्साइड (CO2 — इसमें लगभग **31%** वृद्धि हुई है), मीथेन गैस (CH4 — धान के खेतों व गाय-भैंस के गोबर/जुगाली से निकलती है, इसमें **149%** वृद्धि हुई है), नाइट्रस ऑक्साइड और क्लोरोफ़्लोरोकार्बन (CFCs)।\n- **तापमान का आँकड़ा:** पिछले 100 वर्षों में ज़मीन का औसत तापमान लगभग **0.75°C** बढ़ चुका है। यदि इसे न रोका गया तो ध्रुवों की बर्फ़ (ग्लेशियर) पिघलने से समुद्र का जलस्तर बढ़ेगा और तटीय शहर डूब सकते हैं।",
    "concept_md_en": "### Key Scientific Facts in BSEB \"Aalami Hiddat\"\n- **Definition:** Steady, dangerous rise in Earth’s average temperature caused by heat-trapping gases.\n- **Key Greenhouse Gases:** Carbon Dioxide (up ~**31%**), Methane (emitted from paddy fields and cattle—up ~**149%**), Nitrous Oxide, and CFCs.\n- **Recorded Warming:** Earth’s average temperature climbed roughly **0.75°C** over the last 100 years, threatening glaciers, sea levels, and seasonal monsoons.",
    "exam_tip_hi": "बोर्ड OMR में **31% (CO2)**, **149% (मीथेन)**, **0.75°C (100 साल)** और **धान के खेत / गाय-भैंस के गोबर (मीथेन स्रोत)** सीधे पूछे जाते हैं!",
    "exam_tip_en": "Memorize these exact textbook numbers: **31% (CO2)**, **149% (Methane)**, **0.75°C (100 years)**, and paddy fields/cattle as Methane sources.",
    "glossary_terms": [
      {
        "term_hi": "आलमी हिद्दत (عالمی حدت)",
        "term_en": "Aalami Hiddat",
        "pronunciation_hi": "आ-ल-मी हि-द्दत",
        "definition_hi": "वैश्विक तापन (पृथ्वी के तापमान में विश्वव्यापी वृद्धि)।",
        "definition_en": "Global Warming."
      },
      {
        "term_hi": "माहौलियात (ماحولیات)",
        "term_en": "Maahauliyat",
        "pronunciation_hi": "मा-हौ-लि-यात",
        "definition_hi": "पर्यावरण और पारिस्थितिकी।",
        "definition_en": "Environment and ecology."
      }
    ],
    "quick_check": {
      "q_hi": "पाठ के अनुसार धान के खेतों और गाय-भैंस के गोबर से कौन-सी गैस ज़्यादा निकलती है?",
      "q_en": "According to the essay, which greenhouse gas is released by paddy fields and cattle?",
      "answer_hi": "**मीथेन गैस (Methane / میتھین گیس)**।",
      "answer_en": "**Methane gas (CH4)**."
    }
  },
  {
    "id": "urd4-sec3",
    "order": 3,
    "heading_hi": "3. क्योटो प्रोटोकॉल, 2008 बाल विज्ञान कांग्रेस और डॉ. कलाम का संदेश",
    "heading_en": "3. Kyoto Protocol, 2008 Bal Vigyan Congress & Dr. Kalam’s Remedy",
    "analogy_hi": "अगर किसी गाँव में आग लग जाए, तो एक व्यक्ति बाल्टी लेकर उसे नहीं बुझा सकता — पूरे गाँव को साथ आना पड़ता है। वैसे ही आलमी हिद्दत रोकने के लिए दुनिया के देशों ने **क्योटो सम्मेलन** किया और भारत में बच्चों को जागरूक करने के लिए **2008 में दीमापुर (नागालैंड)** में बाल विज्ञान कांग्रेस आयोजित की गई।",
    "analogy_en": "Stopping a global climate crisis requires worldwide teamwork—represented by the **Kyoto Conference** internationally and the **2008 Bal Vigyan Congress in Dimapur** for Indian youth.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "पर्यावरण संरक्षण के प्रमुख सम्मेलन (दरख़्शाँ-2 पाठ के अनुसार)",
      "title_en": "Key Climate Conferences Cited in Darakhshan-2",
      "caption_hi": "BSEB परीक्षा में बार-बार पूछे जाने वाले स्थान, वर्ष और अतिथि",
      "caption_en": "Frequently tested years, venues, and guests in BSEB exams",
      "events": [
        {
          "year": "2007 (Kyoto)",
          "title_hi": "क्योटो सम्मेलन (جاپان — क्योटो प्रोटोकॉल)",
          "title_en": "Kyoto Conference (Japan)",
          "detail_hi": "ग्रीनहाउस गैसों के उत्सर्जन को नियंत्रित करने के लिए अंतर्राष्ट्रीय ग्लोबल वार्मिंग सम्मेलन (दरख़्शाँ पाठ में 2007 में क्योटो सम्मेलन का विशेष उल्लेख है)।",
          "detail_en": "International conference in Kyoto, Japan aimed at curbing global warming emissions.",
          "highlight": true
        },
        {
          "year": "2008 (Dimapur)",
          "title_hi": "बाल विज्ञान कांग्रेस (दीमापुर, नागालैंड)",
          "title_en": "Bal Vigyan Congress (Dimapur, Nagaland)",
          "detail_hi": "भारत के पूर्व राष्ट्रपति डॉ. ए.पी.जे. अब्दुल कलाम मुख्य अतिथि के रूप में शामिल हुए।",
          "detail_en": "Former President Dr. A.P.J. Abdul Kalam addressed young scientists as chief guest.",
          "highlight": true
        },
        {
          "year": "Action Plan",
          "title_hi": "डॉ. कलाम का वृक्षारोपण (शजरकारी) मंत्र",
          "title_en": "Dr. Kalam’s Tree-Planting Mantra",
          "detail_hi": "10–17 वर्ष के हर विद्यार्थी को कम से कम 5–5 पेड़ लगाने की प्रेरणा दी ताकि धरती का तापमान घट सके।",
          "detail_en": "Urged every youth aged 10–17 to plant at least 5 trees to restore green cover."
        }
      ]
    },
    "concept_md_hi": "### ग्लोबल वार्मिंग से बचाव के 5 व्यावहारिक उपाय (बोर्ड 5M उत्तर हेतु)\n1. **शजरकारी (वृक्षारोपण):** डॉ. ए.पी.जे. अब्दुल कलाम के सुझाव के अनुसार प्रत्येक छात्र को कम से कम 5 पौधे लगाने और उनकी रक्षा करनी चाहिए।\n2. **जंगलों की कटाई पर रोक:** हरे वृक्ष कार्बन डाइऑक्साइड सोखकर ऑक्सीजन देते हैं।\n3. **वाहनों व ईंधन का संतुलित उपयोग:** पेट्रोल-डीज़ल और कोयले के बजाय सौर ऊर्जा (Solar Energy) व पवन ऊर्जा को बढ़ावा।\n4. **प्लास्टिक और CFCs में कमी:** कचरा न जलाना और पर्यावरण-अनुकूल उपकरणों का प्रयोग।\n5. **जन-जागरूकता:** स्कूलों और गाँवों में पर्यावरण दिवस व विज्ञान मेलों के ज़रिये जागरूकता फैलाना।",
    "concept_md_en": "### Five Practical Measures Against Global Warming\n1. **Mass Tree Plantation (Shajarkaari):** Following Dr. Kalam’s call at Dimapur, every student should plant and nurture at least 5 trees.\n2. **Halt Deforestation:** Preserve forests as natural carbon sinks.\n3. **Clean Energy Shift:** Adopt solar and wind power over coal and excess petroleum.\n4. **Cut CFCs & Burning Waste:** Avoid open plastic burning and ozone-depleting coolants.\n5. **Youth Awareness:** Promote eco-clubs and science congresses across schools.",
    "exam_tip_hi": "BSEB में 100% पूछा जाने वाला सवाल: *\"बाल विज्ञान कांग्रेस 2008 ई. में हिंदुस्तान के किस शहर में मुनअक़िद हुआ?\"* — उत्तर: **दीमापुर (नागालैंड)**, और मुख्य अतिथि: **डॉ. ए.पी.जे. अब्दुल कलाम**!",
    "exam_tip_en": "Guaranteed BSEB question: Where was the 2008 Bal Vigyan Congress held? **Dimapur (Nagaland)**; Chief Guest: **Dr. A.P.J. Abdul Kalam**.",
    "glossary_terms": [
      {
        "term_hi": "शजरकारी (شجرکاری)",
        "term_en": "Shajarkaari",
        "pronunciation_hi": "श-जर्-का-री",
        "definition_hi": "वृक्षारोपण — नए पेड़-पौधे लगाना।",
        "definition_en": "Afforestation / tree plantation."
      },
      {
        "term_hi": "मुनअक़िद होना (منعقد ہونا)",
        "term_en": "Munaqid Hona",
        "pronunciation_hi": "मुन्-अ-क़िद हो-ना",
        "definition_hi": "आयोजित होना (जैसे सम्मेलन आयोजित होना)।",
        "definition_en": "To be convened or organized."
      }
    ],
    "quick_check": {
      "q_hi": "2008 की बाल विज्ञान कांग्रेस में कौन-से पूर्व राष्ट्रपति व वैज्ञानिक शामिल हुए थे?",
      "q_en": "Which former President and scientist attended the 2008 Bal Vigyan Congress?",
      "answer_hi": "**डॉ. ए.पी.जे. अब्दुल कलाम (ڈاکٹر اے۔پی۔جے۔ عبدالکلام)**।",
      "answer_en": "**Dr. A.P.J. Abdul Kalam**."
    }
  },
  {
    "id": "urd4-sec4",
    "order": 4,
    "heading_hi": "4. \"आशियाना\" और \"आलमी हिद्दत\" — एक साथ दो संसारों की रक्षा",
    "heading_en": "4. Connecting Both Chapters: Protecting Our Home & Our Planet",
    "analogy_hi": "ध्यान दीजिए कि दोनों पाठों में **\"घर\"** का ही विचार छिपा है — *\"आशियाना\"* हमारे **पारिवारिक घर** की गर्माहट और बुज़ुर्गों के सम्मान की बात करता है, जबकि *\"आलमी हिद्दत\"* हमारे साझा **वैश्विक घर (धरती)** को बचाने की पुकार है!",
    "analogy_en": "Both lessons revolve around protecting our \"home\"—*Aashiyana* guards the warmth of the family home for elders, while *Aalami Hiddat* guards our shared planetary home, Earth.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "दो आशियाने: परिवार का घर और धरती का पर्यावरण",
      "title_en": "Two Homes: Family Nest & Planetary Ecosystem",
      "caption_hi": "दोनों पाठों के केंद्रीय मूल्यों का दृश्य संश्लेषण",
      "caption_en": "Visual synthesis of Chapter 4’s dual lessons",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 25,
          "width": 270,
          "height": 140,
          "rx": 12,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 58,
          "text_hi": "आशियाना (पारिवारिक घर)",
          "text_en": "Aashiyana (Family Home)",
          "fill": "#0F766E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 90,
          "text_hi": "निगार अज़ीम (मलका मेहर निगार)",
          "text_en": "Nigar Azim (Afsana)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 160,
          "y": 118,
          "text_hi": "बरकत अली व ज़रीना का स्वाभिमान",
          "text_en": "Elder dignity & emotional warmth",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 345,
          "y": 25,
          "width": 270,
          "height": 140,
          "rx": 12,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 58,
          "text_hi": "आलमी हिद्दत (धरती घर)",
          "text_en": "Global Warming (Planet Home)",
          "fill": "#B45309",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 90,
          "text_hi": "माख़ूज़ वैज्ञानिक मज़मून",
          "text_en": "Scientific Essay",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 480,
          "y": 118,
          "text_hi": "ग्रीनहाउस गैसें रोकें, 5 पेड़ लगाएँ",
          "text_en": "Curb emissions & plant trees",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ से जुड़े प्रमुख क़वायद बिंदु\n- **वाहिद-जमा:** गैस → गैसें | दरख़्त (पेड़) → दरख़्तों | मसअला (समस्या) → मसाइल (مسائل) | ख़तरा → ख़तरात।\n- **मुतज़ाद (विलोम):** हिद्दत (गर्मी) × बुरुदत/सर्दी | आबाद × वीरान | सुकून × बेचैनी | ज़ियादा × कम।\n- **सिन्फ़ पहचान:** *आशियाना* = **अफ़साना (कहानी)** | *आलमी हिद्दत* = **मज़मून (निबंध)**।",
    "concept_md_en": "### Grammar & Genre Checkpoints\n- **Plurals:** Mas’ala -> Masaail; Khatra -> Khatraat.\n- **Antonyms:** Hiddat (heat) vs Sardi (cold); Aabaad vs Veeraan; Sukoon vs Bechaini.\n- **Genre Distinction:** *Aashiyana* is an **Afsana** (short story); *Aalami Hiddat* is a **Mazmoon** (scientific essay).",
    "exam_tip_hi": "ऑब्जेक्टिव में अक्सर पूछा जाता है: *\"आलमी हिद्दत कैसा मज़मून है?\"* — सही उत्तर: **साइंसी (वैज्ञानिक / माख़ूज़) मज़मून**।",
    "exam_tip_en": "Common MCQ: What kind of essay is *Aalami Hiddat*? **A scientific (Sainsi / Makhooz) essay.**",
    "glossary_terms": [
      {
        "term_hi": "मज़मून (مضمون)",
        "term_en": "Mazmoon",
        "pronunciation_hi": "मज़्-मून",
        "definition_hi": "किसी विषय पर लिखा गया सुव्यवस्थित निबंध या लेख।",
        "definition_en": "Structured essay or informative article."
      },
      {
        "term_hi": "माख़ूज़ (ماخوذ)",
        "term_en": "Maakhooz",
        "pronunciation_hi": "मा-ख़ूज़",
        "definition_hi": "किसी अन्य स्रोत से संकलित या रूपांतरित रचना।",
        "definition_en": "Adapted or compiled from authoritative sources."
      }
    ],
    "quick_check": {
      "q_hi": "निगार अज़ीम के सफ़रनामे का नाम क्या है?",
      "q_en": "What is the title of Nigar Azim’s travelogue?",
      "answer_hi": "**गर्द-ए-आवारगी (گردِ آوارگی)**।",
      "answer_en": "**Gard-e-Aawargi**."
    }
  },
  {
    "id": "urd4-sec5-translation",
    "order": 5,
    "heading_hi": "5. दोनों पाठों के मुख्य अंशों का उर्दू → सरल हिंदी अनुवाद व शब्दार्थ",
    "heading_en": "5. Key Excerpts of Aashiyana & Global Warming — Translation",
    "analogy_hi": "मूल उर्दू पंक्तियों को उनके हिंदी-अंग्रेज़ी भावार्थ के साथ दोहराने से पाठ के तथ्य और शब्दावली स्थायी रूप से याद हो जाते हैं।",
    "analogy_en": "Reviewing the original Urdu lines side by side with clear translations cements both literary and scientific terms.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "आशियाना व आलमी हिद्दत — प्रमुख अंशों का अनुवाद",
      "title_en": "Aashiyana & Global Warming — Passage Translation Table",
      "caption_hi": "दरख़्शाँ-2 के दोनों पाठों की मुख्य पंक्तियाँ व सरल अर्थ",
      "caption_en": "Key Urdu passages with bilingual translations",
      "headers_hi": [
        "पाठ व प्रसंग",
        "मूल उर्दू अंश (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Lesson & Context",
        "Original Urdu Text",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "आशियाना — बेंगलुरु प्रवास",
            "برکت علی صدیقی اور زرینہ بیٹے سراج کے پاس بنگلور رہنے گئے مگر اپنے آشیانے کی یاد نہ بھولے۔",
            "बरकत अली सिद्दीक़ी और ज़रीना बेटे सिराज के पास बेंगलुरु रहने गए, पर अपने आशियाने की याद न भूल सके।"
          ],
          "cells_en": [
            "Aashiyana — Bangalore",
            "برکت علی صدیقی اور زرینہ بیٹے سراج کے پاس بنگلور رہنے گئے مگر اپنے آشیانے کی یاد نہ بھولے۔",
            "Barkat Ali Siddiqui and Zareena moved to Bangalore with son Siraj, yet could never forget their own home."
          ]
        },
        {
          "cells_hi": [
            "आशियाना — अपनापन",
            "انسان کو جو آزادی اور سکون اپنے چھوٹے سے گھر میں ملتا ہے وہ دوسروں کے محل میں بھی نہیں۔",
            "इंसान को जो आज़ादी और सुकून अपने छोटे से घर में मिलता है, वह दूसरों के महल में भी नहीं मिलता।"
          ],
          "cells_en": [
            "Aashiyana — Belonging",
            "انسان کو جو آزادی اور سکون اپنے چھوٹے سے گھر میں ملتا ہے وہ دوسروں کے محل میں بھی نہیں۔",
            "The peace and freedom one feels in a modest home of one’s own cannot be matched even in another’s palace."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — परिभाषा",
            "زمین کے درجہ حرارت میں مسلسل اضافے کو عالمی حدت یا گلوبل وارمنگ کہتے ہیں۔",
            "पृथ्वी के तापमान में लगातार हो रही वृद्धि को आलमी हिद्दत या ग्लोबल वार्मिंग कहते हैं।"
          ],
          "cells_en": [
            "Global Warming — Core",
            "زمین کے درجہ حرارت میں مسلسل اضافے کو عالمی حدت یا گلوبل وارمنگ کہتے ہیں۔",
            "The steady rise in Earth’s temperature is called Aalami Hiddat or Global Warming."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — गैसें",
            "کاربن ڈائی آکسائیڈ اور میتھین گیسوں کے بڑھنے سے فضائی توازن بگڑ رہا ہے۔",
            "कार्बन डाइऑक्साइड और मीथेन गैसों के बढ़ने से वायुमंडलीय संतुलन बिगड़ रहा है।"
          ],
          "cells_en": [
            "Global Warming — Gases",
            "کاربن ڈائی آکسائیڈ اور میتھین گیسوں کے بڑھنے سے فضائی توازن بگڑ رہا ہے۔",
            "Rising levels of Carbon Dioxide and Methane are upsetting atmospheric balance."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — कलाम संदेश",
            "ڈاکٹر عبدالکلام نے دیماپور میں طلبہ کو پانچ پانچ درخت لگانے کا گرُ بتایا۔",
            "डॉ. अब्दुल कलाम ने दीमापुर में विद्यार्थियों को पाँच-पाँच पेड़ लगाने का मंत्र बताया।"
          ],
          "cells_en": [
            "Global Warming — Remedy",
            "ڈاکٹر عبدالکلام نے دیماپور میں طلبہ کو پانچ پانچ درخت لگانے کا گرُ بتایا۔",
            "At Dimapur, Dr. Abdul Kalam gave students the mantra of planting five trees each."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **दर्जा-ए-हरारत (درجہ حرارت):** तापमान (Temperature)।\n- **इज़ाफ़ा (اضافہ):** वृद्धि या बढ़ोतरी।\n- **फ़ज़ा / फ़ज़ाई तवाज़ुन (فضائی توازن):** वायुमंडलीय संतुलन।\n- **मुसलसल (مسلسل):** निरंतर, लगातार।\n- **दरख़्त (درخت):** वृक्ष, पेड़।\n- **सुकून (سکون):** मानसिक शांति व संतोष।",
    "concept_md_en": "### Essential Vocabulary\n- **Darja-e-Hararat (درجہ حرارت):** Temperature.\n- **Izaafa (اضافہ):** Increase or rise.\n- **Fazaai Tawazun (فضائی توازن):** Atmospheric balance.\n- **Musalsal (مسلسل):** Continuous, steady.\n- **Darakht (درخت):** Tree.",
    "exam_tip_hi": "**\"दर्जा-ए-हरारत\"** का अर्थ तापमान है — यह शब्द ग्लोबल वार्मिंग के लगभग हर सवाल में प्रयुक्त होता है।",
    "exam_tip_en": "Remember **Darja-e-Hararat = temperature**, a key term across Global Warming questions.",
    "glossary_terms": [
      {
        "term_hi": "दर्जा-ए-हरारत (درجہ حرارت)",
        "term_en": "Darja-e-Hararat",
        "pronunciation_hi": "दर्-जा-ए-ह-रा-रत",
        "definition_hi": "तापमान (गर्मी या ठंडक का माप)।",
        "definition_en": "Temperature."
      },
      {
        "term_hi": "तवाज़ुन (توازن)",
        "term_en": "Tawaazun",
        "pronunciation_hi": "त-वा-ज़ुन",
        "definition_hi": "संतुलन (प्रकृति व पर्यावरण का संतुलन)।",
        "definition_en": "Balance / ecological equilibrium."
      }
    ],
    "quick_check": {
      "q_hi": "पिछले 100 वर्षों में धरती के औसत दर्जा-ए-हरारत में कितना इज़ाफ़ा हुआ है?",
      "q_en": "By how much has Earth’s average temperature increased in the past 100 years?",
      "answer_hi": "लगभग **0.75°C (0.75 डिग्री सेल्सियस)**।",
      "answer_en": "Approximately **0.75°C**."
    }
  },
  {
    "id": "urd4-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "नीचे दरख़्शाँ के दोनों पाठों — \"आशियाना\" और \"आलमी हिद्दत\" — के सभी पाठ्यपुस्तक प्रश्नों के सटीक बोर्ड उत्तर एक ही तालिका और मॉडल खंड में दिए गए हैं।",
    "analogy_en": "Complete board-verified answers for every textbook exercise in both Aashiyana and Aalami Hiddat appear below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "आशियाना और आलमी हिद्दत — पाठ्यपुस्तक अभ्यास उत्तर बैंक",
      "title_en": "Aashiyana & Global Warming — Complete Textbook Q&A Bank",
      "caption_hi": "मुख़्तसर तरीन व मुख़्तसर सवालात के प्रामाणिक उत्तर",
      "caption_en": "Verified very-short and short textbook solutions",
      "headers_hi": [
        "पाठ व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Lesson & Type",
        "Textbook Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "आशियाना — VS 1",
            "निगार अज़ीम का असली नाम क्या है?",
            "मलका मेहर निगार (ملکہ مہر نگار)।"
          ],
          "cells_en": [
            "Aashiyana — VS 1",
            "What is Nigar Azim’s real name?",
            "Malka Mehar Nigar."
          ]
        },
        {
          "cells_hi": [
            "आशियाना — VS 2",
            "निगार अज़ीम ने किस विषय में एम.ए. किया?",
            "उर्दू के साथ-साथ ड्राइंग और पेंटिंग में एम.ए. किया।"
          ],
          "cells_en": [
            "Aashiyana — VS 2",
            "In which subjects did she earn M.A. degrees?",
            "Urdu as well as Drawing and Painting."
          ]
        },
        {
          "cells_hi": [
            "आशियाना — VS 3",
            "निगार अज़ीम के पहले अफ़सानवी मजमूए का नाम व वर्ष क्या है?",
            "\"अक्स\" (عکس — 1990); दूसरा मजमूआ \"गहन\" (1999)।"
          ],
          "cells_en": [
            "Aashiyana — VS 3",
            "First story collection & publication year?",
            "Aks (1990); second collection Gahan (1999)."
          ]
        },
        {
          "cells_hi": [
            "आशियाना — VS 4",
            "अफ़साना \"आशियाना\" के मुख्य पात्र कौन हैं?",
            "बरकत अली सिद्दीक़ी, ज़रीना, सिराज और इरफ़ाना।"
          ],
          "cells_en": [
            "Aashiyana — VS 4",
            "Main characters of Aashiyana?",
            "Barkat Ali Siddiqui, Zareena, Siraj, and Irfana."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — VS 1",
            "ग्लोबल वार्मिंग कैसा मसअला (समस्या) है?",
            "एक संगीन (गंभीर) आलमी / वैश्विक समस्या है।"
          ],
          "cells_en": [
            "Global Warming — VS 1",
            "What kind of problem is Global Warming?",
            "A grave global (Aalami / Sangeen) crisis."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — VS 2",
            "कार्बन डाइऑक्साइड गैस में कितना इज़ाफ़ा हुआ है?",
            "लगभग 31% (और मीथेन गैस में 149% इज़ाफ़ा हुआ है)।"
          ],
          "cells_en": [
            "Global Warming — VS 2",
            "How much has CO2 increased?",
            "About 31% (and Methane has risen by 149%)."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत — VS 3",
            "बाल विज्ञान कांग्रेस 2008 भारत के किस शहर में हुआ?",
            "दीमापुर (नागालैंड) में, जहाँ डॉ. ए.पी.जे. अब्दुल कलाम आए थे।"
          ],
          "cells_en": [
            "Global Warming — VS 3",
            "Where was the 2008 Bal Vigyan Congress held?",
            "Dimapur, Nagaland, attended by Dr. A.P.J. Abdul Kalam."
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण 2-अंकीय व 5-अंकीय बोर्ड प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2023):** *बरकत अली सिद्दीक़ी और ज़रीना अपने बेटे सिराज का घर छोड़कर अपने पुराने आशियाने क्यों लौटना चाहते थे?*\n   - **उत्तर:** बेंगलुरु में सिराज और इरफ़ाना के व्यस्त जीवन में बरकत अली और ज़रीना को मेहमान जैसा परायापन महसूस होता था। वे अपने छोटे से घर की आज़ादी, स्वाभिमान और सुकून के लिए वापस अपने आशियाने लौटना चाहते थे।\n2. **प्रश्न (5M — BSEB 2022, 2024):** *ग्लोबल वार्मिंग (आलमी हिद्दत) क्या है? इसके कारण, ख़तरे और बचाव के उपाय लिखें।*\n   - **उत्तर:** पृथ्वी के औसत तापमान में लगातार हो रही वृद्धि को आलमी हिद्दत कहते हैं। जंगलों की कटाई, कारख़ानों और वाहनों से कार्बन डाइऑक्साइड (31% वृद्धि), मीथेन (149% वृद्धि) और CFCs जैसी ग्रीनहाउस गैसें बढ़ गई हैं, जिससे 100 वर्षों में तापमान 0.75°C बढ़ा है। इसके ख़तरों में ग्लेशियर पिघलना, बाढ़, सूखा और मौसम का असंतुलन शामिल हैं। क्योटो सम्मेलन और 2008 दीमापुर बाल विज्ञान कांग्रेस में डॉ. ए.पी.जे. अब्दुल कलाम ने इससे बचने के लिए बड़े पैमाने पर पेड़ लगाने (शजरकारी) और स्वच्छ ऊर्जा अपनाने का संदेश दिया।",
    "concept_md_en": "### Key 2M & 5M Board Solutions\n1. **Q (2M — BSEB 2023):** *Why did Barkat Ali Siddiqui and Zareena wish to return to their old home?*\n   - **Ans:** Amid Siraj and Irfana’s busy Bangalore routine, the elderly parents felt like dependent guests and longed for the freedom, dignity, and warmth of their own modest Aashiyana.\n2. **Q (5M — BSEB 2022, 2024):** *Explain Global Warming, its causes, dangers, and remedies.*\n   - **Ans:** Global Warming (*Aalami Hiddat*) is the continuous rise in Earth’s average temperature (~0.75°C in 100 years) driven by deforestation, industry, and rising greenhouse gases like CO2 (+31%) and Methane (+149%). It threatens glaciers, coastlines, and crops. As highlighted at Kyoto and by Dr. A.P.J. Abdul Kalam at the 2008 Dimapur Bal Vigyan Congress, large-scale tree planting and clean energy are vital remedies.",
    "exam_tip_hi": "निगार अज़ीम की पीएच.डी. का विषय **\"सआदत हसन मंटो की अफ़साना-निगारी\"** था — यह टॉपर्स वाला ऑब्जेक्टिव प्रश्न है!",
    "exam_tip_en": "Topper MCQ fact: Nigar Azim completed her Ph.D. research on **Saadat Hasan Manto’s short fiction**.",
    "glossary_terms": [
      {
        "term_hi": "संगीन (سنگین)",
        "term_en": "Sangeen",
        "pronunciation_hi": "सं-गीन",
        "definition_hi": "अत्यंत गंभीर या चिंताजनक।",
        "definition_en": "Grave, serious, or alarming."
      },
      {
        "term_hi": "ग्लेशियर / बर्फ़ानी तौदे",
        "term_en": "Glaciers",
        "pronunciation_hi": "बर्-फ़ा-नी तौ-दे",
        "definition_hi": "पहाड़ों और ध्रुवों पर जमे बर्फ़ के विशाल भंडार।",
        "definition_en": "Massive ice sheets and glaciers melting due to warming."
      }
    ],
    "quick_check": {
      "q_hi": "क्योटो सम्मेलन किस देश में आयोजित हुआ था?",
      "q_en": "In which country was the Kyoto climate conference held?",
      "answer_hi": "**जापान (جاپان)** के क्योटो शहर में।",
      "answer_en": "In **Kyoto, Japan**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "निगार अज़ीम",
      "fact_hi": "असली नाम: मलका मेहर निगार · संग्रह: अक्स (1990), गहन (1999) · सफ़रनामा: गर्द-ए-आवारगी।",
      "fact_en": "Nigar Azim (Malka Mehar Nigar); Aks (1990), Gahan (1999), Gard-e-Aawargi."
    },
    {
      "tag": "आशियाना पात्र",
      "fact_hi": "बरकत अली सिद्दीक़ी, ज़रीना (माता-पिता), सिराज (बेटा — बेंगलुरु), इरफ़ाना (बहू)।",
      "fact_en": "Barkat Ali Siddiqui, Zareena, Siraj (Bangalore), Irfana."
    },
    {
      "tag": "ग्लोबल वार्मिंग आँकड़े",
      "fact_hi": "CO2 (+31%), मीथेन (+149%, धान खेत व गोबर), तापमान वृद्धि ~0.75°C (100 वर्ष)।",
      "fact_en": "CO2 (+31%), Methane (+149%), ~0.75°C rise in 100 years."
    },
    {
      "tag": "प्रमुख सम्मेलन",
      "fact_hi": "क्योटो (जापान) व 2008 बाल विज्ञान कांग्रेस (दीमापुर, नागालैंड — डॉ. ए.पी.जे. अब्दुल कलाम)।",
      "fact_en": "Kyoto (Japan) & 2008 Bal Vigyan Congress (Dimapur, Nagaland — Dr. Kalam)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "CO2 (31%) और मीथेन (149%) के प्रतिशत आँकड़े उलट देना।",
      "mistake_en": "Swapping CO2 (31%) and Methane (149%) figures.",
      "fix_hi": "याद रखें: कार्बन डाइऑक्साइड = **31%**, मीथेन = **149%**!",
      "fix_en": "Lock exact numbers: CO2 = **31%**, Methane = **149%**."
    },
    {
      "mistake_hi": "बाल विज्ञान कांग्रेस 2008 का शहर पटना या दिल्ली लिख देना।",
      "mistake_en": "Writing Patna or Delhi for the 2008 Bal Vigyan Congress.",
      "fix_hi": "सटीक उत्तर: **दीमापुर (नागालैंड)**।",
      "fix_en": "Exact venue: **Dimapur (Nagaland)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ग्लोबल वार्मिंग के कारण, गैसें और डॉ. कलाम के उपाय",
      "topic_en": "Global Warming Causes, Gases & Dr. Kalam’s Message",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "आशियाना का संदेश व निगार अज़ीम की कृतियाँ",
      "topic_en": "Theme of Aashiyana & Nigar Azim’s Books",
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
  'bseb-10-mil-ur-ch4',
  2,
  'छात्र निगार अज़ीम के "आशियाना" की पारिवारिक संवेदना को समझेंगे तथा "आलमी हिद्दत" के सभी वैज्ञानिक आँकड़े, सम्मेलन और बचाव के उपाय स्पष्ट कर सकेंगे।',
  'Students will appreciate the emotional message of Aashiyana and master all scientific figures, conferences, and remedies of Global Warming.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "निगार अज़ीम का परिचय और अफ़साना \"आशियाना\"",
    "phase_en": "Nigar Azim Introduction & Story \"Aashiyana\"",
    "teacher_action_hi": "निगार अज़ीम (मलका मेहर निगार) की जीवनी व पुस्तकें ब्लैकबोर्ड पर लिखें। बरकत अली, ज़रीना, सिराज और इरफ़ाना के संवादों से संयुक्त परिवार व बुज़ुर्गों के स्वाभिमान पर चर्चा कराएँ।",
    "teacher_action_en": "Introduce Nigar Azim and her books; read key Aashiyana scenes exploring elders’ dignity in modern cities.",
    "student_check_hi": "पूछें: \"सिराज कहाँ नौकरी करता था?\" (बेंगलुरु) और \"निगार अज़ीम के सफ़रनामे का नाम क्या है?\" (गर्द-ए-आवारगी)।",
    "student_check_en": "Check: Where did Siraj work? (Bangalore). Name Nigar Azim’s travelogue? (Gard-e-Aawargi)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आलमी हिद्दत (ग्लोबल वार्मिंग) — आँकड़े व डॉ. कलाम का संदेश",
    "phase_en": "Global Warming — Data, Conferences & Tree-Planting Pledge",
    "teacher_action_hi": "बंद कार के उदाहरण से ग्रीनहाउस प्रभाव समझाएँ। ब्लैकबोर्ड पर CO2 (31%), मीथेन (149%), 0.75°C, क्योटो (जापान) व 2008 दीमापुर कांग्रेस के तथ्य लिखकर 5-अंकीय निबंध की रूपरेखा बनवाएँ।",
    "teacher_action_en": "Demonstrate the greenhouse effect with the parked-car analogy; drill key numbers and outline a 5M board essay.",
    "student_check_hi": "हर छात्र से ग्लोबल वार्मिंग रोकने का एक व्यावहारिक उपाय सुनें।",
    "student_check_en": "Ask each student to name one actionable remedy against Global Warming."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार बॉक्स: आशियाना व आलमी हिद्दत",
    "heading_en": "Blackboard Summary: Aashiyana & Global Warming",
    "points_hi": [
      "निगार अज़ीम (मलका मेहर निगार) | संग्रह: अक्स (1990), गहन (1999) | सफ़रनामा: गर्द-ए-आवारगी",
      "आशियाना पात्र: बरकत अली सिद्दीक़ी, ज़रीना, सिराज (बेंगलुरु), इरफ़ाना",
      "आलमी हिद्दत: CO2 (+31%), मीथेन (+149%, धान खेत/गोबर), 100 साल में तापमान +0.75°C",
      "सम्मेलन: क्योटो (जापान) · 2008 बाल विज्ञान कांग्रेस (दीमापुर, नागालैंड — डॉ. ए.पी.जे. अब्दुल कलाम)"
    ],
    "points_en": [
      "Nigar Azim (Malka Mehar Nigar) | Aks (1990), Gahan (1999), Gard-e-Aawargi",
      "Aashiyana Cast: Barkat Ali Siddiqui, Zareena, Siraj (Bangalore), Irfana",
      "Global Warming: CO2 +31%, Methane +149%, +0.75°C in 100 yrs",
      "Conferences: Kyoto (Japan) & 2008 Bal Vigyan Congress (Dimapur — Dr. Kalam)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "हर छात्र 5 पेड़ — हरित संकल्प गतिविधि (شجرکاری عہد)",
    "title_en": "5-Tree Green Pledge Activity",
    "materials_hi": "केवल कॉपी और ब्लैकबोर्ड",
    "materials_en": "Notebooks and chalkboard",
    "steps_hi": "डॉ. कलाम के दीमापुर संदेश से प्रेरित होकर छात्र अपनी कॉपी में अपने गाँव/मोहल्ले में लगने वाले 5 उपयोगी पेड़ों के उर्दू-हिंदी नाम और उनसे होने वाले लाभ लिखें।",
    "steps_en": "Inspired by Dr. Kalam’s Dimapur call, students list 5 local trees they pledge to plant and note their ecological benefits."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "निगार अज़ीम की 3 रचनाएँ और ग्लोबल वार्मिंग के 4 मुख्य आँकड़े कॉपी में लिखें।",
    "task_en": "Write 3 works of Nigar Azim and 4 key Global Warming figures."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों के सभी 7 मुख़्तसर तरीन प्रश्न और 2 मुख़्तसर प्रश्न हल करें।",
    "task_en": "Complete all 7 very-short and 2 short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"आलमी हिद्दत (ग्लोबल वार्मिंग)\" पर 150 शब्दों का एक आदर्श बोर्ड मज़मून लिखें।",
    "task_en": "Draft a 150-word model board essay on Global Warming."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि सिराज और इरफ़ाना अपने माता-पिता का अपमान करते थे।",
    "misconception_en": "Students assume Siraj and Irfana mistreated Barkat Ali and Zareena.",
    "correction_hi": "स्पष्ट करें कि बेटा-बहू उनका सम्मान करते थे, किंतु शहरी व्यस्तता में बुज़ुर्गों को अपनापन और स्वावलंबन नहीं मिल पाता था।",
    "correction_en": "Clarify that Siraj and Irfana were respectful, yet modern urban busyness left the parents feeling idle and out of place."
  },
  {
    "misconception_hi": "मीथेन को केवल कारख़ानों से निकलने वाली गैस मानना।",
    "misconception_en": "Thinking Methane comes solely from factories.",
    "correction_hi": "पाठ में स्पष्ट है कि धान के खेतों और गाय-भैंस के गोबर/जुगाली से भी मीथेन गैस बड़ी मात्रा में निकलती है।",
    "correction_en": "Highlight the textbook point that paddy fields and livestock are major Methane sources."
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
    '10000012-0004-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'निगार अज़ीम फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'निगार अज़ीम का असली नाम, अफ़साना संग्रह और सफ़रनामा याद करें।',
    'Recall Nigar Azim’s real name, story collections, and travelogue.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "نگار عظیم (निगार अज़ीम) — असली नाम, दोनों अफ़साना संग्रह (वर्ष सहित) और सफ़रनामा बताएँ।",
  "front_en": "Nigar Azim — Real name, both story collections with years, and travelogue.",
  "back_hi": "असली नाम: मलका मेहर निगार · संग्रह: अक्स (1990), गहन (1999) · सफ़रनामा: गर्द-ए-आवारगी।",
  "back_en": "Real name: Malka Mehar Nigar · Books: Aks (1990), Gahan (1999) · Travelogue: Gard-e-Aawargi.",
  "pronunciation_hi": "म-ल-का मेह-र नि-गार · अक्स · ग-हन · गर्-दे-आ-वा-र-गी",
  "mnemonic_hi": "अक्स (1990) + गहन (1999) + गर्द-ए-आवारगी = निगार अज़ीम!",
  "mnemonic_en": "Aks (1990) + Gahan (1999) + Gard-e-Aawargi = Nigar Azim!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'ग्लोबल वार्मिंग आँकड़े फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'आलमी हिद्दत (Global Warming) के चार प्रमुख बोर्ड आँकड़े याद करें।',
    'Review the four essential board figures from Aalami Hiddat.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "CO2 वृद्धि · मीथेन वृद्धि · 100 साल तापमान वृद्धि · 2008 बाल विज्ञान कांग्रेस शहर बताएँ।",
  "front_en": "CO2 rise · Methane rise · 100-year temperature rise · 2008 Bal Vigyan Congress venue.",
  "back_hi": "CO2: +31% · मीथेन: +149% · तापमान: +0.75°C · 2008 कांग्रेस: दीमापुर (नागालैंड, मुख्य अतिथि डॉ. ए.पी.जे. अब्दुल कलाम)।",
  "back_en": "CO2: +31% · Methane: +149% · Temp: +0.75°C · 2008 Venue: Dimapur, Nagaland (Dr. A.P.J. Abdul Kalam).",
  "pronunciation_hi": "आ-ल-मी हि-द्दत · दी-मा-पुर, ना-गा-लैंड",
  "mnemonic_hi": "31% CO2 — 149% मीथेन — 0.75°C — दीमापुर 2008!",
  "mnemonic_en": "31% CO2, 149% Methane, 0.75°C, Dimapur 2008!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'पाठ व तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with its exact fact in Column B:',
    NULL, NULL,
    'आशियाना और आलमी हिद्दत के तथ्यों को सटीक जोड़ें।', 'Pair each title, person, or venue with its chapter fact.',
    'अक्स = निगार अज़ीम (1990), बरकत अली सिद्दीक़ी = आशियाना, दीमापुर = बाल विज्ञान कांग्रेस 2008, मीथेन = धान के खेत व गोबर।', 'All four items match their exact literary and scientific facts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match literary and climate facts",
  "pairs": [
    {
      "id": "u4-m1",
      "left_hi": "अक्स (1990) व गहन (1999)",
      "left_en": "Aks (1990) & Gahan (1999)",
      "right_hi": "निगार अज़ीम के अफ़साना संग्रह",
      "right_en": "Nigar Azim’s story collections"
    },
    {
      "id": "u4-m2",
      "left_hi": "बरकत अली सिद्दीक़ी",
      "left_en": "Barkat Ali Siddiqui",
      "right_hi": "अफ़साना \"आशियाना\" का केंद्रीय पात्र",
      "right_en": "Protagonist of Aashiyana"
    },
    {
      "id": "u4-m3",
      "left_hi": "दीमापुर (नागालैंड)",
      "left_en": "Dimapur (Nagaland)",
      "right_hi": "बाल विज्ञान कांग्रेस 2008 स्थल",
      "right_en": "2008 Bal Vigyan Congress venue"
    },
    {
      "id": "u4-m4",
      "left_hi": "मीथेन गैस (149% वृद्धि)",
      "left_en": "Methane (+149%)",
      "right_hi": "धान के खेत व पशु-गोबर से उत्सर्जन",
      "right_en": "Emitted by paddy fields & cattle"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "निगार अज़ीम का असली नाम मलका मेहर निगार है"',
    'Build the factual sentence on Nigar Azim’s real name:',
    NULL, NULL,
    '"निगार अज़ीम का" से शुरू करें और "है" अंत में रखें।', 'Begin with "निगार अज़ीम का" and conclude with "है".',
    'सही वाक्य: "निगार अज़ीम का असली नाम मलका मेहर निगार है"।', 'Correct sentence: "निगार अज़ीम का असली नाम मलका मेहर निगार है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "निगार अज़ीम के असली नाम पर वाक्य बनाएँ",
  "prompt_en": "Assemble Nigar Azim’s real name sentence",
  "grammar_formula": "लेखिका + असली नाम + पूरा नाम + क्रिया",
  "tokens": [
    "निगार",
    "अज़ीम",
    "का",
    "असली",
    "नाम",
    "मलका",
    "मेहर",
    "निगार",
    "है"
  ],
  "distractors": [
    "रुक़य्या",
    "ज़ुबैदा"
  ],
  "correct_sentence": "निगार अज़ीम का असली नाम मलका मेहर निगार है",
  "pronunciation_hi": "नि-गार अ-ज़ीम का अ-स-ली नाम म-ल-का मेह-र नि-गार है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "ग्लोबल वार्मिंग रोकने के लिए पेड़ लगाना ज़रूरी है"',
    'Assemble the core climate-action sentence from Aalami Hiddat:',
    NULL, NULL,
    '"ग्लोबल वार्मिंग रोकने" से वाक्य शुरू करें।', 'Start with "ग्लोबल वार्मिंग रोकने" and end with "ज़रूरी है".',
    'सही वाक्य: "ग्लोबल वार्मिंग रोकने के लिए पेड़ लगाना ज़रूरी है"।', 'Correct sentence: "ग्लोबल वार्मिंग रोकने के लिए पेड़ लगाना ज़रूरी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आलमी हिद्दत के समाधान पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the Global Warming remedy sentence",
  "grammar_formula": "उद्देश्य (ग्लोबल वार्मिंग रोकने के लिए) + उपाय (पेड़ लगाना) + ज़रूरी है",
  "tokens": [
    "ग्लोबल",
    "वार्मिंग",
    "रोकने",
    "के",
    "लिए",
    "पेड़",
    "लगाना",
    "ज़रूरी",
    "है"
  ],
  "distractors": [
    "काटना",
    "धुआँ"
  ],
  "correct_sentence": "ग्लोबल वार्मिंग रोकने के लिए पेड़ लगाना ज़रूरी है",
  "pronunciation_hi": "ग्लो-बल वार-मिंग रो-क-ने के लि-ए पेड़ ल-गा-ना ज़-रू-री है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'संदर्भ प्रयोगशाला (पर्यावरण)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रश्न "आलमी हिद्दत (Global Warming) क्या है और इसे कैसे रोकें?" के लिए सबसे सटीक उत्तर चुनें:',
    'Pick the best BSEB 2-mark answer defining Global Warming and its primary solution:',
    NULL, NULL,
    'तापमान वृद्धि + ग्रीनहाउस गैसें + वृक्षारोपण वाला विकल्प खोजें।', 'Look for Earth’s temperature rise, greenhouse gases, and tree planting.',
    'ग्रीनहाउस गैसों के कारण पृथ्वी के तापमान का बढ़ना ही आलमी हिद्दत है और शजरकारी (पेड़ लगाना) इसका प्रमुख उपाय है।', 'Defining warming from greenhouse gases and recommending reforestation earns full marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: आलमी हिद्दत की परिभाषा व उपाय",
  "scene_title_en": "BSEB Rubric Check: Global Warming Definition & Cure",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Which answer strictly matches the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "आलमी हिद्दत का अर्थ केवल सर्दियों में बर्फ़ गिरना और नदियों का जम जाना है।",
      "label_en": "Global Warming means snow falling in winter and rivers freezing."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अधिक कारख़ाने खोलना और जंगलों को साफ़ करना आलमी हिद्दत को रोकने का सबसे अच्छा उपाय है।",
      "label_en": "Opening more smoky factories and clearing forests stops Global Warming."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "आलमी हिद्दत केवल समुद्र के अंदर मछलियों की बीमारी का नाम है।",
      "label_en": "Global Warming is simply a disease of ocean fish."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "CO2 और मीथेन जैसी ग्रीनहाउस गैसों के बढ़ने से धरती के तापमान में लगातार वृद्धि को आलमी हिद्दत कहते हैं; ज़्यादा पेड़ लगाना (शजरकारी) इसका प्रमुख उपाय है।",
      "label_en": "Rising CO2 and Methane trap heat and continuously raise Earth’s temperature (Global Warming); large-scale tree planting and clean energy are its key remedies."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'निगार अज़ीम असली नाम MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निगार अज़ीम का असली नाम क्या है?',
    'What is the real name of writer Nigar Azim?',
    $json$[{"key":"A","text_hi":"मलका मेहर निगार (ملکہ مہر نگار)","text_en":"Malka Mehar Nigar"},{"key":"B","text_hi":"सईदा बानो","text_en":"Saeeda Bano"},{"key":"C","text_hi":"क़मर जहाँ","text_en":"Qamar Jahan"},{"key":"D","text_hi":"इस्मत चुग़ताई","text_en":"Ismat Chughtai"}]$json$::jsonb, 'A',
    'उनके नाम में "मलका मेहर" जुड़ा है।', 'Her full real name begins with "Malka Mehar".',
    'निगार अज़ीम का असली नाम मलका मेहर निगार है।', 'Nigar Azim’s real name is Malka Mehar Nigar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'आशियाना पात्र MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'अफ़साना "आशियाना" में सिराज और इरफ़ाना किस शहर में रहते थे?',
    'In which city did Siraj and Irfana live in the story "Aashiyana"?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"बेंगलुरु (بنگلور)","text_en":"Bangalore"},{"key":"C","text_hi":"कोलकाता","text_en":"Kolkata"},{"key":"D","text_hi":"लखनऊ","text_en":"Lucknow"}]$json$::jsonb, 'B',
    'दक्षिण भारत का प्रसिद्ध आईटी शहर (बंगलोर)।', 'The famous South Indian city where Siraj worked.',
    'सिराज और इरफ़ाना बेंगलुरु में रहते थे जहाँ बरकत अली व ज़रीना उनके पास गए थे।', 'Siraj and Irfana lived in Bangalore.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'ग्लोबल वार्मिंग CO2 MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'पाठ "आलमी हिद्दत" के अनुसार कार्बन डाइऑक्साइड (CO2) गैस में पहले की तुलना में कितना इज़ाफ़ा हुआ है?',
    'According to "Aalami Hiddat", by what percentage has Carbon Dioxide increased?',
    $json$[{"key":"A","text_hi":"10%","text_en":"10%"},{"key":"B","text_hi":"15%","text_en":"15%"},{"key":"C","text_hi":"31%","text_en":"31%"},{"key":"D","text_hi":"85%","text_en":"85%"}]$json$::jsonb, 'C',
    'CO2 में 31% और मीथेन में 149% वृद्धि दर्ज की गई है।', 'CO2 increased by 31% while Methane rose by 149%.',
    'पाठ्यपुस्तक के अनुसार कार्बन डाइऑक्साइड गैस में लगभग 31% इज़ाफ़ा हुआ है।', 'The textbook explicitly cites a 31% rise in CO2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'बाल विज्ञान कांग्रेस MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'बाल विज्ञान कांग्रेस 2008 ई. में हिंदुस्तान के किस शहर में आयोजित हुई थी?',
    'In which Indian city was the 2008 Bal Vigyan Congress held?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"पुणे","text_en":"Pune"},{"key":"C","text_hi":"शिमला","text_en":"Shimla"},{"key":"D","text_hi":"दीमापुर (دیماپور، ناگالینڈ)","text_en":"Dimapur (Nagaland)"}]$json$::jsonb, 'D',
    'नागालैंड राज्य का प्रमुख शहर जहाँ डॉ. कलाम पधारे थे।', 'The city in Nagaland visited by Dr. A.P.J. Abdul Kalam.',
    '2008 ई. की बाल विज्ञान कांग्रेस दीमापुर (नागालैंड) में मुनअक़िद हुई थी।', 'The 2008 Bal Vigyan Congress took place in Dimapur, Nagaland.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'निगार अज़ीम सफ़रनामा MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'निगार अज़ीम के प्रसिद्ध सफ़रनामे का नाम क्या है?',
    'What is the title of Nigar Azim’s travelogue?',
    $json$[{"key":"A","text_hi":"गर्द-ए-आवारगी (گردِ آوارگی)","text_en":"Gard-e-Aawargi"},{"key":"B","text_hi":"इब्न-ए-बतूता के ताक़ुब में","text_en":"Ibn-e-Batuta Ke Taqub Mein"},{"key":"C","text_hi":"अक्स","text_en":"Aks"},{"key":"D","text_hi":"गहन","text_en":"Gahan"}]$json$::jsonb, 'A',
    '"अक्स" और "गहन" कहानी संग्रह हैं; सफ़रनामे का नाम "गर्द" से शुरू होता है।', 'Aks and Gahan are story books; the travelogue starts with "Gard-e-".',
    '"गर्द-ए-आवारगी" निगार अज़ीम का प्रसिद्ध सफ़रनामा है।', 'Gard-e-Aawargi is Nigar Azim’s celebrated travelogue.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'Exam Pool: तापमान वृद्धि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'पिछले 100 वर्षों में धरती के औसत तापमान में लगभग कितनी वृद्धि हुई है?',
    'By roughly how much has Earth’s average temperature risen over the last 100 years?',
    $json$[{"key":"A","text_hi":"5.5°C","text_en":"5.5°C"},{"key":"B","text_hi":"0.75°C","text_en":"0.75°C"},{"key":"C","text_hi":"10°C","text_en":"10°C"},{"key":"D","text_hi":"0.01°C","text_en":"0.01°C"}]$json$::jsonb, 'B',
    'एक डिग्री से थोड़ा कम — पौने एक डिग्री सेल्सियस।', 'Three-quarters of a degree Celsius.',
    'दरख़्शाँ पाठ के अनुसार पिछले 100 वर्षों में पृथ्वी का औसत तापमान लगभग 0.75°C बढ़ा है।', 'The chapter notes a ~0.75°C rise over the last century.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'Exam Pool: क्योटो सम्मेलन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'ग्लोबल वार्मिंग रोकने हेतु प्रसिद्ध क्योटो सम्मेलन किस देश में हुआ था?',
    'In which country was the Kyoto Global Warming conference held?',
    $json$[{"key":"A","text_hi":"अमेरिका","text_en":"USA"},{"key":"B","text_hi":"फ़्रांस","text_en":"France"},{"key":"C","text_hi":"जापान (جاپان)","text_en":"Japan"},{"key":"D","text_hi":"जर्मनी","text_en":"Germany"}]$json$::jsonb, 'C',
    'क्योटो एक ऐतिहासिक जापानी शहर है।', 'Kyoto is a historic city in East Asia.',
    'क्योटो सम्मेलन जापान में आयोजित किया गया था।', 'Kyoto is located in Japan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'Exam Pool: अक्स और गहन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'निगार अज़ीम का दूसरा अफ़सानवी मजमूआ "गहन (گہن)" किस वर्ष प्रकाशित हुआ?',
    'In which year was Nigar Azim’s second story collection "Gahan" published?',
    $json$[{"key":"A","text_hi":"1983 ई.","text_en":"1983"},{"key":"B","text_hi":"1990 ई.","text_en":"1990"},{"key":"C","text_hi":"2004 ई.","text_en":"2004"},{"key":"D","text_hi":"1999 ई.","text_en":"1999"}]$json$::jsonb, 'D',
    'पहला संग्रह "अक्स" 1990 में और दूसरा "गहन" ठीक 9 साल बाद छपा।', 'Published nine years after Aks (1990).',
    'निगार अज़ीम का पहला संग्रह "अक्स" 1990 में और दूसरा संग्रह "गहन" 1999 ई. में छपा।', 'Gahan was published in 1999.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'डॉ. ए.पी.जे. अब्दुल कलाम ने 2008 की बाल विज्ञान कांग्रेस में विद्यार्थियों को ग्लोबल वार्मिंग रोकने का क्या मंत्र दिया?',
    'What remedy did Dr. A.P.J. Abdul Kalam give students at the 2008 Bal Vigyan Congress to combat Global Warming?',
    NULL, NULL,
    'दीमापुर (नागालैंड) का उल्लेख करें और 5–5 पेड़ लगाने (शजरकारी) का मंत्र लिखें।', 'Mention Dimapur (Nagaland) and his call for every youth to plant 5 trees.',
    NULL, NULL,
    '2008 ई. में **दीमापुर (नागालैंड)** में आयोजित बाल विज्ञान कांग्रेस में पूर्व राष्ट्रपति **डॉ. ए.पी.जे. अब्दुल कलाम** ने विद्यार्थियों को ग्लोबल वार्मिंग रोकने का सरल व कारगर मंत्र दिया कि **10 से 17 वर्ष के प्रत्येक बच्चे को कम से कम 5–5 पेड़ लगाने (शजरकारी)** चाहिए ताकि धरती का हरा आवरण बढ़े और तापमान संतुलित हो सके।', 'At the 2008 Bal Vigyan Congress in **Dimapur (Nagaland)**, former President **Dr. A.P.J. Abdul Kalam** advised that **every student aged 10 to 17 should plant and nurture at least 5 trees** so that expanding green cover absorbs carbon dioxide and curbs Global Warming.',
    $json$[{"cue_hi":"2008 दीमापुर (नागालैंड) बाल विज्ञान कांग्रेस","cue_en":"2008 Dimapur Bal Vigyan Congress"},{"cue_hi":"10–17 वर्ष के हर विद्यार्थी द्वारा 5–5 पेड़ लगाना","cue_en":"Planting 5 trees by every student aged 10–17"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"2008 दीमापुर (नागालैंड) सम्मेलन व डॉ. कलाम का उल्लेख","criterion_en":"Cites 2008 Dimapur congress and Dr. Kalam"},{"step_no":2,"marks":1,"criterion_hi":"5–5 पेड़ लगाने (शजरकारी) व पर्यावरण संतुलन का संदेश","criterion_en":"States the 5-tree planting remedy clearly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0004-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch4', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"आलमी हिद्दत (Global Warming)" पर एक संपूर्ण लेख लिखिए जिसमें इसके कारण, प्रमुख गैसें, ख़तरे और रोकथाम के उपाय हों।',
    'Write a comprehensive note on Global Warming (Aalami Hiddat) covering its causes, greenhouse gases, hazards, and solutions.',
    NULL, NULL,
    'परिभाषा → गैसें (31% CO2, 149% मीथेन) → 0.75°C व ख़तरे → क्योटो/दीमापुर व उपाय।', 'Cover definition, gas percentages, 0.75°C impact, and Kyoto/Dimapur solutions.',
    NULL, NULL,
    '**आलमी हिद्दत (Global Warming)** आज पूरी मानवता के सामने एक अत्यंत संगीन समस्या है:

1. **परिभाषा:** वायुमंडल में ऊष्मा क़ैद करने वाली गैसों के बढ़ने से पृथ्वी के औसत तापमान में लगातार हो रही बढ़ोतरी को आलमी हिद्दत कहते हैं।
2. **मुख्य कारण व ग्रीनहाउस गैसें:** जंगलों की अंधाधुंध कटाई, कारख़ानों का धुआँ, वाहनों का ईंधन और कृषि उत्सर्जन से **कार्बन डाइऑक्साइड में 31%** तथा धान के खेतों व पशुओं से निकलने वाली **मीथेन गैस में 149%** की वृद्धि हुई है। पिछले 100 वर्षों में पृथ्वी का औसत तापमान **0.75°C** बढ़ गया है।
3. **गंभीर ख़तरे:** ध्रुवों व हिमालय के ग्लेशियर पिघलने से समुद्र का जलस्तर बढ़ेगा, बाढ़-सूखा बढ़ेगा और फ़सल-चक्र बिगड़ जाएगा।
4. **वैश्विक पहल व उपाय:** **क्योटो सम्मेलन (जापान)** तथा **2008 दीमापुर बाल विज्ञान कांग्रेस** में इस संकट पर गंभीर चिंता जताई गई। डॉ. ए.पी.जे. अब्दुल कलाम के संदेश के अनुसार **शजरकारी (वृक्षारोपण)**, वनों की रक्षा और स्वच्छ ऊर्जा ही धरती को बचा सकते हैं।', '**Global Warming (Aalami Hiddat)** is one of the gravest challenges confronting humanity today:

1. **Definition:** It refers to the steady rise in Earth’s average temperature caused by heat-trapping greenhouse gases in the atmosphere.
2. **Causes & Key Figures:** Deforestation, industrial smoke, vehicle emissions, and agriculture have pushed **CO2 up by 31%** and **Methane up by 149%** (including from paddy fields and cattle). Over the last 100 years, Earth’s mean temperature rose by about **0.75°C**.
3. **Major Hazards:** Accelerated glacier melt raises sea levels, worsens floods and droughts, and disrupts monsoon farming.
4. **Global Action & Solutions:** Both the **Kyoto Conference (Japan)** and the **2008 Dimapur Bal Vigyan Congress** called for urgent action. Following Dr. A.P.J. Abdul Kalam’s mantra of mass **tree planting (Shajarkaari)** alongside forest conservation and renewable energy can safeguard our planet.',
    $json$[{"cue_hi":"आलमी हिद्दत = धरती के तापमान में लगातार वृद्धि","cue_en":"Steady rise in Earth’s temperature"},{"cue_hi":"CO2 (+31%), मीथेन (+149%), 100 वर्ष में +0.75°C","cue_en":"CO2 +31%, Methane +149%, +0.75°C"},{"cue_hi":"ग्लेशियर पिघलना, बाढ़, सूखा व जलवायु असंतुलन","cue_en":"Glacier melt, floods, droughts"},{"cue_hi":"क्योटो सम्मेलन, 2008 दीमापुर व डॉ. कलाम का वृक्षारोपण मंत्र","cue_en":"Kyoto, Dimapur 2008 & tree planting"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आलमी हिद्दत की सटीक परिभाषा","criterion_en":"Clear definition of Global Warming"},{"step_no":2,"marks":1.5,"criterion_hi":"CO2 (31%), मीथेन (149%) और 0.75°C के सटीक आँकड़े","criterion_en":"Accurate textbook data on CO2, Methane, and 0.75°C"},{"step_no":3,"marks":1.5,"criterion_hi":"पर्यावरणीय ख़तरों और क्योटो/दीमापुर सम्मेलन का उल्लेख","criterion_en":"Explains climate hazards and Kyoto/Dimapur events"},{"step_no":4,"marks":1,"criterion_hi":"शजरकारी (वृक्षारोपण) व स्वच्छ ऊर्जा के उपाय","criterion_en":"Lists tree planting and clean energy solutions"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-MIL-UR-CH5 — Riya, Adab Ki Pehchan & Dr. Bhimrao Ambedkar (Sir Syed & Abdul Mughni)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रिया, अदब की पहचान और डॉ. आंबेडकर",
  "title_en": "30-Second Mindmap: Riya, Adab Ki Pehchan & Dr. Ambedkar",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd5-root",
    "label_hi": "ریا، ادب کی شناخت اور امبیڈکر",
    "label_en": "Three Classic Prose Essays",
    "subtitle_hi": "दरख़्शाँ-2 · नैतिकता, साहित्य-आलोचना व संविधान-निर्माण",
    "subtitle_en": "Darakhshan-2 · Ethics, Literary Criticism & Constitution"
  },
  "branches": [
    {
      "id": "urd5-b1",
      "label_hi": "1. सर सैयद और \"रिया\" (ریا)",
      "label_en": "1. Sir Syed & \"Riya\"",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd5-b1a",
          "label_hi": "जन्म: 17 अक्टूबर 1817 (दिल्ली) | वफ़ात: 1898 (अलीगढ़) | माँ: अज़ीज़ुन्निसा बेगम",
          "label_en": "Born 17 Oct 1817 (Delhi), Died 1898 (Aligarh) | Mother: Azizunnisa Begum"
        },
        {
          "id": "urd5-b1b",
          "label_hi": "रिया = दिखावा/बनावट; आसारुस्सवादीद, तहज़ीबुल-अख़्लाक़ (1870), अलीगढ़ मुस्लिम वि.वि.",
          "label_en": "Riya = Hypocrisy; Asar-us-Sanadid, Tahzeeb-ul-Akhlaq (1870), AMU founder"
        }
      ]
    },
    {
      "id": "urd5-b2",
      "label_hi": "2. डॉ. अब्दुल मुग़नी (ادب کی شناخت)",
      "label_en": "2. Dr. Abdul Mughni",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd5-b2a",
          "label_hi": "जन्म: 1934 (औरंगाबाद, बिहार) | वफ़ात: 2006 (पटना) | अंग्रेज़ी के प्रोफ़ेसर व उर्दू आलोचक",
          "label_en": "Born 1934 (Aurangabad, Bihar), Died 2006 (Patna) | Critic & Prof. of English"
        },
        {
          "id": "urd5-b2b",
          "label_hi": "पुस्तकें: जादा-ए-एतिदाल, नुक़्ता-ए-नज़र, तश्कील-ए-जदीद, इक़बाल और आलमी अदब",
          "label_en": "Books: Jada-e-Etedal, Nukta-e-Nazar, Tashkeel-e-Jadeed, Iqbal aur Aalmi Adab"
        }
      ]
    },
    {
      "id": "urd5-b3",
      "label_hi": "3. डॉ. भीमराव आंबेडकर",
      "label_en": "3. Dr. Bhimrao Ambedkar",
      "color": "#B45309",
      "children": [
        {
          "id": "urd5-b3a",
          "label_hi": "जन्म: 14 अप्रैल 1891 (महू, म.प्र.) | पिता: रामजी मालोजी सकपाल | माता: भीमाबाई",
          "label_en": "Born 14 April 1891 (Mhow, MP) | Father: Ramji Sakpal | Mother: Bhimabai"
        },
        {
          "id": "urd5-b3b",
          "label_hi": "संविधान प्रारूप समिति अध्यक्ष, प्रथम क़ानून मंत्री, 14 अक्टूबर 1956 बौद्ध धर्म, वफ़ात 6 दिसंबर 1956",
          "label_en": "Drafting Committee Chair, 1st Law Minister, Buddhism (1956), Died 6 Dec 1956"
        }
      ]
    },
    {
      "id": "urd5-b4",
      "label_hi": "4. तीनों निबंधों की सीख",
      "label_en": "4. Combined Board Insights",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd5-b4a",
          "label_hi": "सच्चा आचरण (रिया से बचो) + सच्चा साहित्य (अदब = कला व जीवन-मूल्य)",
          "label_en": "Sincere conduct (avoid hypocrisy) + True literature (art + meaning)"
        },
        {
          "id": "urd5-b4b",
          "label_hi": "समानता, शिक्षा और भारतीय संविधान (आजादी, बराबरी व भाईचारा)",
          "label_en": "Equality, education, and constitutional justice for all"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd5-sec1",
    "order": 1,
    "heading_hi": "1. सर सैयद अहमद ख़ाँ और मज़मून \"रिया (ریا — दिखावा)\"",
    "heading_en": "1. Sir Syed Ahmad Khan & Moral Essay \"Riya\" (Hypocrisy)",
    "analogy_hi": "यदि कोई पीतल के कंगन पर सोने का पानी चढ़ाकर सबको दिखाए, तो वह बाहर से चमकता है पर भीतर से असली सोना नहीं होता। सर सैयद अहमद ख़ाँ अपने प्रसिद्ध निबंध **\"रिया\"** में बताते हैं कि दूसरों की वाहवाही लूटने के लिए नेकी का दिखावा करना ही **रिया (पाखंड)** है — और यह इंसान के चरित्र को खोखला कर देता है।",
    "analogy_en": "Gold-plated brass gleams outside yet lacks true value inside. In **\"Riya\"**, Sir Syed Ahmad Khan warns that performing good deeds merely for public applause hollows out moral character.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "सर सैयद अहमद ख़ाँ (1817–1898) — शिक्षा व साहित्य के महानायक",
      "title_en": "Sir Syed Ahmad Khan (1817–1898) — Key Milestones",
      "caption_hi": "BSEB परीक्षा में हर वर्ष पूछे जाने वाले वर्ष, संस्थाएँ व पुस्तकें",
      "caption_en": "High-yield dates, institutions, and books tested in BSEB",
      "events": [
        {
          "year": "17 Oct 1817",
          "title_hi": "दिल्ली में जन्म",
          "title_en": "Birth in Delhi",
          "detail_hi": "माता अज़ीज़ुन्निसा बेगम की सख़्त व स्नेही परवरिश ने उनके चरित्र को गढ़ा।",
          "detail_en": "Shaped by his mother Azizunnisa Begum’s principled upbringing.",
          "highlight": true
        },
        {
          "year": "1847 & 1859",
          "title_hi": "आसारुस्सवादीद व असबाब-ए-बग़ावत-ए-हिंद",
          "title_en": "Asar-us-Sanadid & Causes of Indian Revolt",
          "detail_hi": "दिल्ली की ऐतिहासिक इमारतों पर अमर ग्रंथ \"आसारुस्सवादीद\" लिखा।",
          "detail_en": "Authored Delhi’s architectural chronicle Asar-us-Sanadid."
        },
        {
          "year": "1864 & 1870",
          "title_hi": "साइंटिफ़िक सोसाइटी (ग़ाज़ीपुर) व तहज़ीबुल-अख़्लाक़",
          "title_en": "Scientific Society (1864) & Tahzeeb-ul-Akhlaq (1870)",
          "detail_hi": "उर्दू में आधुनिक वैज्ञानिक व नैतिक निबंध परंपरा की शुरुआत की।",
          "detail_en": "Pioneered modern Urdu prose journalism via Tahzeeb-ul-Akhlaq.",
          "highlight": true
        },
        {
          "year": "1875–1898",
          "title_hi": "अलीगढ़ कॉलेज (AMU) व 1898 में इंतिक़ाल",
          "title_en": "M.A.O. College (1875/77) & Passing (1898)",
          "detail_hi": "1878 में \"सर\" का ख़िताब मिला; 1920 में कॉलेज अलीगढ़ मुस्लिम यूनिवर्सिटी बना।",
          "detail_en": "Knighted in 1878; M.A.O. College became Aligarh Muslim University in 1920."
        }
      ]
    },
    "concept_md_hi": "### मज़मून \"रिया (ریا)\" का केंद्रीय भाव\n- **रिया का अर्थ:** दिल में कुछ और, ज़बान व व्यवहार में कुछ और रखना — यानी केवल लोगों की तारीफ़ और शोहरत पाने के लिए नेकी या इबादत का दिखावा करना।\n- **रियाकार की पहचान:** रियाकार इंसान अकेले में वह नेकी नहीं करता जो लोगों के सामने करता है। वह सच बोलने की जगह चापलूसी और बनावट का सहारा लेता है।\n- **सर सैयद का संदेश:** हमें अपने भीतर **ख़ुलूस (सच्चाई और निष्कपटता)** पैदा करना चाहिए, क्योंकि सच्चा काम वही है जो बिना किसी दिखावे के केवल कर्तव्य और ईश्वर की प्रसन्नता के लिए किया जाए।",
    "concept_md_en": "### Core Message of Sir Syed’s \"Riya\"\n- **Definition of Riya:** Performing pious or noble acts solely to win public praise rather than from sincere conviction.\n- **Trait of a Hypocrite (Riyakaar):** Behaves differently in private versus public; relies on flattery and outward show.\n- **Sir Syed’s Moral Call:** Cultivate **Khuloos (sincerity)**—true virtue requires honesty of heart, not applause.",
    "exam_tip_hi": "सर सैयद के 4 पक्के OMR तथ्य: जन्म **1817 (दिल्ली)**, पत्रिका **तहज़ीबुल-अख़्लाक़ (1870)**, पुस्तक **आसारुस्सवादीद**, और वफ़ात **1898 (अलीगढ़)**।",
    "exam_tip_en": "Four guaranteed Sir Syed OMR facts: Born **1817 (Delhi)**, journal **Tahzeeb-ul-Akhlaq (1870)**, book **Asar-us-Sanadid**, died **1898 (Aligarh)**.",
    "glossary_terms": [
      {
        "term_hi": "रिया (ریا)",
        "term_en": "Riya",
        "pronunciation_hi": "रि-या",
        "definition_hi": "दिखावा, पाखंड या बनावटी नेकी।",
        "definition_en": "Hypocrisy or ostentatious show."
      },
      {
        "term_hi": "ख़ुलूस (خلوص)",
        "term_en": "Khuloos",
        "pronunciation_hi": "ख़ु-लूस",
        "definition_hi": "निष्कपट सच्चाई और शुद्ध नीयत (रिया का विलोम)।",
        "definition_en": "Pure sincerity (antonym of Riya)."
      }
    ],
    "quick_check": {
      "q_hi": "सर सैयद अहमद ख़ाँ ने कौन-सी मशहूर पत्रिका (रिसाला) जारी की थी?",
      "q_en": "Which famous Urdu journal was launched by Sir Syed Ahmad Khan?",
      "answer_hi": "रिसाला **\"तहज़ीबुल-अख़्लाक़ (تہذیب الاخلاق — 1870)\"**।",
      "answer_en": "The journal **\"Tahzeeb-ul-Akhlaq\" (1870)**."
    }
  },
  {
    "id": "urd5-sec2",
    "order": 2,
    "heading_hi": "2. डॉ. अब्दुल मुग़नी और तनक़ीदी मज़मून \"अदब की पहचान (ادب کی شناخت)\"",
    "heading_en": "2. Dr. Abdul Mughni & Critical Essay \"Adab Ki Pehchan\"",
    "analogy_hi": "अख़बार की ख़बर और एक अमर शायरी — दोनों में शब्द होते हैं, पर ख़बर कल पुरानी हो जाती है जबकि शायरी सदियों तक दिल को छूती है। बिहार के प्रख्यात आलोचक **डॉ. अब्दुल मुग़नी** *\"अदब की पहचान\"* में यही समझाते हैं कि हर लिखी हुई चीज़ साहित्य (अदब) नहीं होती।",
    "analogy_en": "Both a newspaper bulletin and an immortal poem use words, yet news fades by tomorrow while true literature (**Adab**) moves hearts across centuries—the central thesis of Bihar critic **Dr. Abdul Mughni**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "साधारण लेखन बनाम सच्चा अदब (साहित्य) — डॉ. अब्दुल मुग़नी",
      "title_en": "Ordinary Writing vs. True Literature (Adab) — Dr. Abdul Mughni",
      "headers_hi": [
        "कसौटी",
        "साधारण लेखन / विज्ञान-अख़बार",
        "सच्चा अदब (साहित्य / ادب)"
      ],
      "headers_en": [
        "Criterion",
        "Ordinary / Factual Writing",
        "True Literature (Adab)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख्य उद्देश्य",
            "केवल सूचना, आँकड़े या सीधी बात पहुँचाना",
            "हृदय को छूना, सौंदर्य-बोध और मानवीय संवेदना जगाना"
          ],
          "cells_en": [
            "Primary Purpose",
            "Convey raw facts, news, or data",
            "Stir human emotion, beauty, and moral insight"
          ]
        },
        {
          "cells_hi": [
            "भाषा-शैली",
            "सीधी, सपाट और सूचनात्मक",
            "कलात्मक (फ़न्नी), मधुर, प्रतीकात्मक और असरदार"
          ],
          "cells_en": [
            "Style & Craft",
            "Plain, direct, and informational",
            "Artistic (Fanni), rhythmic, imaginative, and enduring"
          ]
        },
        {
          "cells_hi": [
            "स्थायित्व",
            "समय बीतने के साथ पुराना पड़ जाता है",
            "हर युग और हर पीढ़ी के लिए ताज़ा व प्रासंगिक रहता है"
          ],
          "cells_en": [
            "Longevity",
            "Becomes dated quickly",
            "Remains timeless across generations"
          ]
        }
      ]
    },
    "concept_md_hi": "### डॉ. अब्दुल मुग़नी: बिहार के गौरवशाली आलोचक\n- **जन्म:** 1934 ई., औरंगाबाद (बिहार) | **इंतिक़ाल:** 5 सितंबर 2006 (पटना)।\n- **शिक्षा व सेवा:** मदरसा शम्सुल हुदा (पटना) से आलिम की डिग्री और पटना यूनिवर्सिटी से अंग्रेज़ी में एम.ए.। पटना कॉलेज में **अंग्रेज़ी के प्रोफ़ेसर** रहे और ललित नारायण मिथिला विश्वविद्यालय के कुलपति भी बने।\n- **प्रमुख आलोचनात्मक पुस्तकें (कुल ~20 किताबें):** *जादा-ए-एतिदाल (جادۂ اعتدال)*, *नुक़्ता-ए-नज़र (نقطۂ نظر)*, *तश्कील-ए-जदीद*, *इक़बाल और आलमी अदब*, *मेयार-ओ-अक़्दार*।\n- **मज़मून का सार:** \"अदब की पहचान\" एक **तनक़ीदी (आलोचनात्मक) मज़मून** है। डॉ. मुग़नी कहते हैं कि सच्चे अदब में **फ़िक्र (उच्च विचार)** और **फ़न (कलात्मक सौंदर्य)** दोनों का सुंदर मेल होता है।",
    "concept_md_en": "### Dr. Abdul Mughni: Bihar’s Renowned Literary Critic\n- **Bio:** Born 1934 in Aurangabad, Bihar; studied at Madrasa Shamsul Huda (Patna) and Patna University; Professor of English and later Vice-Chancellor of L.N. Mithila University; passed away 5 September 2006 in Patna.\n- **Key Critical Books:** *Jada-e-Etedal*, *Nukta-e-Nazar*, *Tashkeel-e-Jadeed*, *Iqbal aur Aalmi Adab*.\n- **Core Thesis:** True literature (**Adab**) harmonizes noble thought (*Fikr*) with refined artistic form (*Fan*), elevating human taste and ethics.",
    "exam_tip_hi": "BSEB का पसंदीदा प्रश्न: *\"अदब की पहचान कैसा मज़मून है?\"* — **तनक़ीदी (आलोचनात्मक) मज़मून**, और डॉ. मुग़नी ने इब्तिदाई तालीम **मदरसा शम्सुल हुदा (पटना)** में पाई।",
    "exam_tip_en": "BSEB favorite: *Adab Ki Pehchan* is a **Tanqeedi (critical) essay**; Dr. Mughni studied at **Madrasa Shamsul Huda, Patna**.",
    "glossary_terms": [
      {
        "term_hi": "तनक़ीद (تنقید)",
        "term_en": "Tanqeed",
        "pronunciation_hi": "तन्-क़ीद",
        "definition_hi": "साहित्यिक आलोचना — किसी रचना के गुण-दोष की निष्पक्ष परख।",
        "definition_en": "Literary criticism and balanced evaluation."
      },
      {
        "term_hi": "अदब (ادب)",
        "term_en": "Adab",
        "pronunciation_hi": "अ-दब",
        "definition_hi": "उच्च कोटि का साहित्य तथा शिष्टाचार।",
        "definition_en": "Literature / refined cultural taste."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. अब्दुल मुग़नी का जन्म बिहार के किस ज़िले में हुआ था?",
      "q_en": "In which district of Bihar was Dr. Abdul Mughni born?",
      "answer_hi": "**औरंगाबाद (اورنگ آباد)** ज़िले में (1934 ई.)।",
      "answer_en": "In **Aurangabad district, Bihar** (1934)."
    }
  },
  {
    "id": "urd5-sec3",
    "order": 3,
    "heading_hi": "3. हिंदुस्तानी आईन के मेमार: डॉ. भीमराव आंबेडकर (संविधान निर्माता)",
    "heading_en": "3. Architect of the Indian Constitution: Dr. Bhimrao Ambedkar",
    "analogy_hi": "जैसे किसी विशाल देश रूपी भवन के लिए मज़बूत नींव और नक़्शा चाहिए, वैसे ही आज़ाद भारत को समानता, स्वतंत्रता और न्याय का संविधान देने वाले प्रमुख शिल्पकार (*मेमार*) **बाबा साहेब डॉ. भीमराव आंबेडकर** थे।",
    "analogy_en": "Just as a great nation needs an unshakeable blueprint of justice, liberty, and equality, **Dr. Bhimrao Ambedkar** served as the chief architect (*Memaar*) of the Indian Constitution.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "डॉ. भीमराव आंबेडकर (1891–1956) — संघर्ष से संविधान तक",
      "title_en": "Dr. Bhimrao Ambedkar (1891–1956) — Life & Legacy",
      "caption_hi": "दरख़्शाँ पाठ के सभी प्रमुख वर्ष व तथ्य",
      "caption_en": "Every key year and milestone tested from the BSEB chapter",
      "events": [
        {
          "year": "14 April 1891",
          "title_hi": "महू (मध्य प्रदेश) में जन्म",
          "title_en": "Birth in Mhow (Madhya Pradesh)",
          "detail_hi": "पिता: रामजी मालोजी सकपाल (फ़ौजी सूबेदार), माता: भीमाबाई (महार समुदाय)।",
          "detail_en": "Born to Ramji Maloji Sakpal and Bhimabai in a Mahar family.",
          "highlight": true
        },
        {
          "year": "1908 & 1912",
          "title_hi": "मैट्रिक (1908) व एल्फिंस्टन कॉलेज से बी.ए. (1912)",
          "title_en": "Matric (1908) & B.A. Elphinstone College (1912)",
          "detail_hi": "बड़ौदा के महाराजा की छात्रवृत्ति से कोलंबिया यूनिवर्सिटी (अमेरिका) से एम.ए. व पीएच.डी. और लंदन से बैरिस्टरी।",
          "detail_en": "Earned M.A., Ph.D. from Columbia Univ. and Bar-at-Law in London via Baroda scholarship."
        },
        {
          "year": "1947–1950",
          "title_hi": "प्रथम क़ानून मंत्री व संविधान प्रारूप समिति अध्यक्ष",
          "title_en": "First Law Minister & Constitution Drafting Chair",
          "detail_hi": "26 जनवरी 1950 को लागू भारतीय संविधान के प्रमुख निर्माता (हिंदुस्तानी आईन के मेमार)।",
          "detail_en": "Chief architect of the Constitution enforced on 26 January 1950.",
          "highlight": true
        },
        {
          "year": "1956 & 1990",
          "title_hi": "बौद्ध धर्म दीक्षा (14 अक्टू. 1956), वफ़ात (6 दिसं. 1956), भारत रत्न (1990)",
          "title_en": "Buddhism (Oct 1956), Passing (Dec 1956), Bharat Ratna (1990)",
          "detail_hi": "नागपुर में बौद्ध धर्म स्वीकार किया; मरणोपरांत 1990 में भारत रत्न से सम्मानित।",
          "detail_en": "Embraced Buddhism in Nagpur; posthumously awarded Bharat Ratna in 1990."
        }
      ]
    },
    "concept_md_hi": "### डॉ. भीमराव आंबेडकर के जीवन से प्रमुख परीक्षा बिंदु\n- **जन्म:** 14 अप्रैल 1891, महू (सेंट्रल इंडिया / मध्य प्रदेश) | **दादा का नाम:** मालोजी सकपाल | **पिता:** रामजी मालोजी सकपाल | **माता:** भीमाबाई।\n- **विवाह:** 14 वर्ष की आयु में **रमाबाई** से विवाह हुआ। वे अपने माता-पिता की **14वीं संतान** थे।\n- **शिक्षा व संघर्ष:** छुआछूत (अछूत प्रथा) के बावजूद उन्होंने हार नहीं मानी — 1908 में मैट्रिक, 1912 में बी.ए. (एल्फिंस्टन कॉलेज, बंबई), फिर अमेरिका व लंदन से उच्चतम डिग्रियाँ हासिल कीं।\n- **राष्ट्र-निर्माण:** आज़ाद भारत के प्रथम क़ानून मंत्री (वज़ीर-ए-क़ानून) और **संविधान प्रारूप समिति के अध्यक्ष** बने। उन्होंने दलितों, महिलाओं और पिछड़ों को समान संवैधानिक अधिकार दिलाए।",
    "concept_md_en": "### Key Exam Facts on Dr. Bhimrao Ambedkar\n- **Birth & Family:** Born 14 April 1891 in Mhow (MP) as the 14th child of Ramji Maloji Sakpal and Bhimabai; married Ramabai.\n- **Academic Excellence:** Passed Matric (1908), B.A. from Elphinstone College (1912), Ph.D. from Columbia University (USA), and Bar-at-Law from London.\n- **Constitutional Leadership:** Independent India’s first Law Minister and Chairman of the Constitution Drafting Committee, enshrining equality and dignity for all citizens.",
    "exam_tip_hi": "ध्यान दें: **14 अप्रैल 1891 (महू)**, **रमाबाई (पत्नी)**, **बौद्ध धर्म (14 अक्टूबर 1956)**, **वफ़ात (6 दिसंबर 1956)** — चारों ऑब्जेक्टिव हर साल घूम-फिरकर आते हैं।",
    "exam_tip_en": "High-yield 4 facts: Born **14 April 1891 (Mhow)**, wife **Ramabai**, embraced **Buddhism (14 Oct 1956)**, passed away **6 Dec 1956**.",
    "glossary_terms": [
      {
        "term_hi": "आईन (آئین)",
        "term_en": "Aaeen",
        "pronunciation_hi": "आ-ईन",
        "definition_hi": "संविधान (देश का सर्वोच्च क़ानून)।",
        "definition_en": "Constitution."
      },
      {
        "term_hi": "मेमार (معمار)",
        "term_en": "Memaar",
        "pronunciation_hi": "मे-मार",
        "definition_hi": "निर्माता या शिल्पकार (आईन के मेमार = संविधान निर्माता)।",
        "definition_en": "Architect or builder."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. भीमराव आंबेडकर ने 14 अक्टूबर 1956 को नागपुर में किस धर्म की दीक्षा ली थी?",
      "q_en": "Which religion did Dr. Bhimrao Ambedkar embrace in Nagpur on 14 October 1956?",
      "answer_hi": "**बौद्ध धर्म (بدھ مذہب)**।",
      "answer_en": "**Buddhism**."
    }
  },
  {
    "id": "urd5-sec4",
    "order": 4,
    "heading_hi": "4. तीनों निबंधों की एकीकृत बोर्ड तालिका और क़वायद अभ्यास",
    "heading_en": "4. Unified Board Revision Chart & Grammar Practice",
    "analogy_hi": "तीन बड़े निबंध एक साथ याद रखने के लिए उन्हें 3 शब्दों में बाँध लें: **सर सैयद = नैतिकता (रिया)**, **अब्दुल मुग़नी = साहित्य (अदब)**, **आंबेडकर = संविधान (आईन)**!",
    "analogy_en": "Anchor all three essays with three crisp words: **Sir Syed = Ethics (Riya)**, **Abdul Mughni = Literature (Adab)**, **Ambedkar = Constitution (Aaeen)**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 5 के तीनों निबंध — त्वरित बोर्ड तुलना तालिका",
      "title_en": "Chapter 5’s Three Essays — Rapid Board Comparison",
      "headers_hi": [
        "पाठ (مضمون)",
        "मुसन्निफ़ / विषय",
        "मुख्य पहचान व वर्ष"
      ],
      "headers_en": [
        "Essay Title",
        "Author / Subject",
        "Signature Facts & Years"
      ],
      "rows": [
        {
          "cells_hi": [
            "रिया (ریا)",
            "सर सैयद अहमद ख़ाँ (1817–1898)",
            "नैतिक निबंध; तहज़ीबुल-अख़्लाक़ (1870); AMU संस्थापक"
          ],
          "cells_en": [
            "Riya",
            "Sir Syed Ahmad Khan (1817–1898)",
            "Moral essay; Tahzeeb-ul-Akhlaq (1870); AMU founder"
          ]
        },
        {
          "cells_hi": [
            "अदब की पहचान",
            "डॉ. अब्दुल मुग़नी (1934–2006)",
            "तनक़ीदी निबंध; औरंगाबाद (बिहार); जादा-ए-एतिदाल"
          ],
          "cells_en": [
            "Adab Ki Pehchan",
            "Dr. Abdul Mughni (1934–2006)",
            "Critical essay; Aurangabad (Bihar); Jada-e-Etedal"
          ]
        },
        {
          "cells_hi": [
            "हिंदुस्तानी आईन के मेमार",
            "डॉ. भीमराव आंबेडकर (1891–1956)",
            "जीवनीपरक निबंध; महू (म.प्र.); संविधान निर्माता; 1990 भारत रत्न"
          ],
          "cells_en": [
            "Architect of Constitution",
            "Dr. Bhimrao Ambedkar (1891–1956)",
            "Biographical essay; Mhow (MP); Drafting Chair; Bharat Ratna 1990"
          ]
        }
      ]
    },
    "concept_md_hi": "### क़वायद अभ्यास (तीनों पाठों से)\n- **मुतज़ाद (विलोम):** रिया (दिखावा) × ख़ुलूस (सच्चाई) | अमीर × ग़रीब | आज़ादी × ग़ुलामी | अदब × बे-अदबी।\n- **वाहिद-जमा:** मज़मून → मज़ामीन | हक़ → हुक़ूक़ (حقوق — अधिकार) | क़ानून → क़वानीन (قوانین) | अख़्लाक़ (स्वयं ख़ुल्क़ की जमा है)।",
    "concept_md_en": "### Grammar Practice from Chapter 5\n- **Antonyms:** Riya vs Khuloos; Azaadi vs Ghulami; Adab vs Be-Adabi.\n- **Plurals:** Mazmoon -> Mazameen; Haq -> Huqooq (rights); Qanoon -> Qawaneen (laws).",
    "exam_tip_hi": "**\"हक़\" की जमा \"हुक़ूक़\"** और **\"क़ानून\" की जमा \"क़वानीन\"** उर्दू क़वायद ऑब्जेक्टिव के अत्यंत लोकप्रिय सवाल हैं!",
    "exam_tip_en": "Remember **Haq -> Huqooq** and **Qanoon -> Qawaneen** for Urdu grammar MCQs!",
    "glossary_terms": [
      {
        "term_hi": "हुक़ूक़ (حقوق)",
        "term_en": "Huqooq",
        "pronunciation_hi": "हु-क़ूक़",
        "definition_hi": "अधिकार (\"हक़\" का बहुवचन — मौलिक अधिकार)।",
        "definition_en": "Rights (plural of Haq)."
      },
      {
        "term_hi": "मुसावात (مساوات)",
        "term_en": "Musaawaat",
        "pronunciation_hi": "मु-सा-वात",
        "definition_hi": "समानता और बराबरी का सिद्धांत।",
        "definition_en": "Equality before law and society."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू शब्द \"हक़ (حق)\" और \"क़ानून (قانون)\" की सही जमा (बहुवचन) क्या है?",
      "q_en": "What are the correct Urdu plurals of \"Haq\" and \"Qanoon\"?",
      "answer_hi": "हक़ → **हुक़ूक़ (حقوق)** | क़ानून → **क़वानीन (قوانین)**।",
      "answer_en": "Haq -> **Huqooq** | Qanoon -> **Qawaneen**."
    }
  },
  {
    "id": "urd5-sec5-translation",
    "order": 5,
    "heading_hi": "5. तीनों निबंधों के प्रमुख अंशों का उर्दू → सरल हिंदी अनुवाद व शब्दार्थ",
    "heading_en": "5. Key Excerpts of Riya, Adab Ki Pehchan & Dr. Ambedkar — Translation",
    "analogy_hi": "तीनों निबंधों के केंद्रीय उर्दू कथनों को हिंदी अनुवाद के साथ पढ़ने से विषय की गंभीरता और शब्दावली दोनों सहज हो जाती हैं।",
    "analogy_en": "Studying the core Urdu sentences from all three essays alongside translations builds precision for both OMR and long answers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रिया, अदब की पहचान व डॉ. आंबेडकर — मुख्य अंशों का अनुवाद",
      "title_en": "Chapter 5 Essays — Bilingual Passage Translation Table",
      "caption_hi": "तीनों निबंधों की प्रमुख पंक्तियों का सरल हिंदी-अंग्रेज़ी भावार्थ",
      "caption_en": "Core Urdu statements translated cleanly",
      "headers_hi": [
        "निबंध",
        "मूल उर्दू पंक्ति (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Essay",
        "Original Urdu Line",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "रिया (सर सैयद)",
            "ریا کا مطلب دکھاوا اور بناوٹ ہے جو انسان کے اخلاق کو برباد کر دیتی ہے۔",
            "रिया का अर्थ दिखावा और बनावट है, जो मनुष्य के नैतिक चरित्र को नष्ट कर देती है।"
          ],
          "cells_en": [
            "Riya (Sir Syed)",
            "ریا کا مطلب دکھاوا اور بناوٹ ہے جو انسان کے اخلاق کو برباد کر دیتی ہے۔",
            "Riya means hypocrisy and show, which ruins human moral character."
          ]
        },
        {
          "cells_hi": [
            "रिया (ख़ुलूस)",
            "سچی نیکی وہی ہے جو بغیر کسی دکھاوے کے محض خلوصِ نیت سے کی جائے۔",
            "सच्ची नेकी वही है जो बिना किसी दिखावे के केवल शुद्ध नीयत और ख़ुलूस से की जाए।"
          ],
          "cells_en": [
            "Riya (Sincerity)",
            "سچی نیکی وہی ہے جو بغیر کسی دکھاوے کے محض خلوصِ نیت سے کی جائے۔",
            "True virtue is performed purely out of sincere intention without any display."
          ]
        },
        {
          "cells_hi": [
            "अदब की पहचान",
            "ہر لکھی ہوئی تحریر ادب نہیں ہوتی، بلکہ ادب میں حسنِ بیان اور فکری گہرائی ضروری ہے۔",
            "हर लिखी हुई रचना अदब (साहित्य) नहीं होती, बल्कि अदब में अभिव्यक्ति का सौंदर्य और वैचारिक गहराई आवश्यक है।"
          ],
          "cells_en": [
            "Adab Ki Pehchan",
            "ہر لکھی ہوئی تحریر ادب نہیں ہوتی، بلکہ ادب میں حسنِ بیان اور فکری گہرائی ضروری ہے۔",
            "Not every written text is literature; true Adab demands beauty of expression and depth of thought."
          ]
        },
        {
          "cells_hi": [
            "डॉ. आंबेडकर",
            "ڈاکٹر بھیم راؤ امبیڈکر نے ہندوستان کو مساوات، آزادی اور انصاف پر مبنی آئین دیا۔",
            "डॉ. भीमराव आंबेडकर ने भारत को समानता, स्वतंत्रता और न्याय पर आधारित संविधान दिया।"
          ],
          "cells_en": [
            "Dr. Ambedkar",
            "ڈاکٹر بھیم راؤ امبیڈکر نے ہندوستان کو مساوات، آزادی اور انصاف پر مبنی آئین دیا۔",
            "Dr. Bhimrao Ambedkar gave India a Constitution rooted in equality, liberty, and justice."
          ]
        },
        {
          "cells_hi": [
            "डॉ. आंबेडकर (शिक्षा)",
            "انہوں نے سماجی ناانصافی کے باوجود اعلیٰ تعلیم حاصل کر کے ملک کی قیادت کی۔",
            "उन्होंने सामाजिक अन्याय के बावजूद उच्चतम शिक्षा प्राप्त करके देश का नेतृत्व किया।"
          ],
          "cells_en": [
            "Dr. Ambedkar (Education)",
            "انہوں نے سماجی ناانصافی کے باوجود اعلیٰ تعلیم حاصل کر کے ملک کی قیادت کی۔",
            "Despite social injustice, he attained the highest education and guided the nation."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **तहरीर (تحریر):** लेख, लिखित रचना।\n- **हुस्न-ए-बयान (حسنِ بیان):** सुंदर व प्रभावशाली अभिव्यक्ति शैली।\n- **क़यादत (قیادت):** नेतृत्व (Leadership)।\n- **ना-इंसाफ़ी (ناانصافی):** अन्याय।\n- **मबनी (مبنی):** आधारित (जैसे समानता पर मबनी संविधान)।",
    "concept_md_en": "### Key Urdu Vocabulary\n- **Tahreer (تحریر):** Written composition.\n- **Husn-e-Bayan (حسنِ بیان):** Elegance of expression.\n- **Qayadat (قیادت):** Leadership.\n- **Na-Insaafi (ناانصافی):** Injustice.\n- **Mabni (مبنی):** Based upon.",
    "exam_tip_hi": "**\"हुस्न-ए-बयान\"** और **\"मुसावात (समानता)\"** — ये दोनों उर्दू शब्द क्रमशः *अदब की पहचान* और *डॉ. आंबेडकर* के उत्तरों में ज़रूर शामिल करें।",
    "exam_tip_en": "Include **Husn-e-Bayan** in *Adab Ki Pehchan* answers and **Musaawaat** in *Dr. Ambedkar* answers.",
    "glossary_terms": [
      {
        "term_hi": "तहरीर (تحریر)",
        "term_en": "Tahreer",
        "pronunciation_hi": "तह्-रीर",
        "definition_hi": "लिखित रचना या आलेख।",
        "definition_en": "Written text or essay."
      },
      {
        "term_hi": "क़यादत (قیادت)",
        "term_en": "Qayadat",
        "pronunciation_hi": "क़-या-दत",
        "definition_hi": "नेतृत्व या मार्गदर्शन।",
        "definition_en": "Leadership."
      }
    ],
    "quick_check": {
      "q_hi": "\"रिया\" का ठीक विपरीत (मुतज़ाद) नैतिक गुण क्या है?",
      "q_en": "What is the exact moral opposite of \"Riya\"?",
      "answer_hi": "**ख़ुलूस (خلوص — सच्चाई व निष्कपटता)**।",
      "answer_en": "**Khuloos (sincerity)**."
    }
  },
  {
    "id": "urd5-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "इन तीनों निबंधों से बिहार बोर्ड में हर वर्ष 8 से 10 अंक के प्रश्न आते हैं। नीचे दरख़्शाँ के सभी मुख़्तसर तरीन, मुख़्तसर और तवील सवालों के सटीक जवाब दिए गए हैं।",
    "analogy_en": "These three essays regularly contribute 8–10 marks in BSEB Urdu exams. Practice every textbook solution below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रिया, अदब की पहचान व आंबेडकर — पाठ्यपुस्तक प्रश्नोत्तर बैंक",
      "title_en": "Chapter 5 — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "दरख़्शाँ-2 के तीनों पाठों के प्रामाणिक बोर्ड उत्तर",
      "caption_en": "Verified board solutions across all three prose essays",
      "headers_hi": [
        "पाठ व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Essay & Type",
        "Textbook Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "रिया — VS 1",
            "सर सैयद अहमद ख़ाँ की पैदाइश कब और कहाँ हुई?",
            "17 अक्टूबर 1817 ई. को दिल्ली में (वफ़ात 1898, अलीगढ़)।"
          ],
          "cells_en": [
            "Riya — VS 1",
            "When and where was Sir Syed born?",
            "17 October 1817 in Delhi (died 1898 in Aligarh)."
          ]
        },
        {
          "cells_hi": [
            "रिया — VS 2",
            "सर सैयद की वालिदा (माँ) का नाम क्या था?",
            "अज़ीज़ुन्निसा बेगम (عزیزالنساء بیگم)।"
          ],
          "cells_en": [
            "Riya — VS 2",
            "What was Sir Syed’s mother’s name?",
            "Azizunnisa Begum."
          ]
        },
        {
          "cells_hi": [
            "रिया — VS 3",
            "सर सैयद की दो मशहूर किताबों के नाम लिखें।",
            "आसारुस्सवादीद और असबाब-ए-बग़ावत-ए-हिंद।"
          ],
          "cells_en": [
            "Riya — VS 3",
            "Name two famous books by Sir Syed.",
            "Asar-us-Sanadid and Asbab-e-Baghawat-e-Hind."
          ]
        },
        {
          "cells_hi": [
            "अदब — VS 1",
            "अब्दुल मुग़नी की पैदाइश कब और कहाँ हुई?",
            "1934 ई. में बिहार के औरंगाबाद ज़िले में।"
          ],
          "cells_en": [
            "Adab — VS 1",
            "When and where was Abdul Mughni born?",
            "In 1934 in Aurangabad district, Bihar."
          ]
        },
        {
          "cells_hi": [
            "अदब — VS 2",
            "अब्दुल मुग़नी ने किस मदरसे में तालीम हासिल की?",
            "मदरसा शम्सुल हुदा (पटना) में।"
          ],
          "cells_en": [
            "Adab — VS 2",
            "At which madrasa did Abdul Mughni study?",
            "Madrasa Shamsul Huda, Patna."
          ]
        },
        {
          "cells_hi": [
            "आंबेडकर — VS 1",
            "भीमराव आंबेडकर की पैदाइश कब और कहाँ हुई?",
            "14 अप्रैल 1891 ई. को महू (मध्य प्रदेश) में।"
          ],
          "cells_en": [
            "Ambedkar — VS 1",
            "When and where was Dr. Ambedkar born?",
            "14 April 1891 in Mhow, Madhya Pradesh."
          ]
        },
        {
          "cells_hi": [
            "आंबेडकर — VS 2",
            "आंबेडकर के वालिद व वालिदा का नाम क्या था?",
            "पिता: रामजी मालोजी सकपाल; माता: भीमाबाई; पत्नी: रमाबाई।"
          ],
          "cells_en": [
            "Ambedkar — VS 2",
            "Parents’ and wife’s names?",
            "Father: Ramji Maloji Sakpal; Mother: Bhimabai; Wife: Ramabai."
          ]
        },
        {
          "cells_hi": [
            "आंबेडकर — VS 3",
            "आंबेडकर ने किस कॉलेज से बी.ए. और कब किया?",
            "एल्फिंस्टन कॉलेज, बंबई से 1912 ई. में (मैट्रिक 1908)।"
          ],
          "cells_en": [
            "Ambedkar — VS 3",
            "College and year of his B.A.?",
            "Elphinstone College, Bombay in 1912 (Matric 1908)."
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण 2-अंकीय व 5-अंकीय प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2024):** *रिया किसे कहते हैं और इससे क्या नुक़सान होता है?*\n   - **उत्तर:** दूसरों की वाहवाही और तारीफ़ पाने के लिए नेकी का दिखावा करना **रिया** कहलाता है। रिया से इंसान का असली चरित्र नष्ट हो जाता है और उसके अच्छे कामों की रूहानी क़ीमत ख़त्म हो जाती है।\n2. **प्रश्न (2M — BSEB 2023):** *डॉ. अब्दुल मुग़नी के अनुसार अदब (साहित्य) की असली पहचान क्या है?*\n   - **उत्तर:** हर लिखित सामग्री अदब नहीं होती; सच्चे अदब की पहचान उसके **हुस्न-ए-बयान (कलात्मक सौंदर्य)**, भावनात्मक असर और जीवन को बेहतर बनाने वाले उच्च विचारों से होती है।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *डॉ. भीमराव आंबेडकर के जीवन और भारतीय संविधान के निर्माण में उनके योगदान पर प्रकाश डालें।*\n   - **उत्तर:** 14 अप्रैल 1891 को महू में जन्मे डॉ. भीमराव आंबेडकर ने कठिन सामाजिक परिस्थितियों के बावजूद एल्फिंस्टन कॉलेज (बंबई), कोलंबिया यूनिवर्सिटी (अमेरिका) और लंदन से उच्चतम शिक्षा अर्जित की। वे आज़ाद भारत के पहले क़ानून मंत्री और **संविधान प्रारूप समिति के अध्यक्ष** बने। उन्होंने भारत को समानता, स्वतंत्रता, बंधुत्व और मौलिक अधिकारों से युक्त दुनिया का सबसे बड़ा लोकतांत्रिक संविधान दिया, जिसके कारण उन्हें **\"हिंदुस्तानी आईन के मेमार\"** कहा जाता है। 1990 में उन्हें मरणोपरांत भारत रत्न प्रदान किया गया।",
    "concept_md_en": "### Key 2M & 5M Model Solutions\n1. **Q (2M — BSEB 2024):** *Define Riya and state its harm.*\n   - **Ans:** Riya is performing virtuous deeds solely to earn public praise; it destroys sincerity and erodes genuine moral character.\n2. **Q (2M — BSEB 2023):** *How does Dr. Abdul Mughni define true literature (Adab)?*\n   - **Ans:** True Adab is recognized not by mere writing, but by artistic beauty (*Husn-e-Bayan*), emotional depth, and elevating human values.\n3. **Q (5M — BSEB 2022, 2024):** *Highlight Dr. Bhimrao Ambedkar’s life and constitutional legacy.*\n   - **Ans:** Born 14 April 1891 in Mhow, Dr. Ambedkar overcame social barriers to earn top degrees from Bombay, Columbia University, and London. As India’s first Law Minister and Chairman of the Constitution Drafting Committee, he authored a democratic Constitution rooted in equality, liberty, and justice, earning the title *Architect of the Indian Constitution* and the Bharat Ratna (1990).",
    "exam_tip_hi": "सर सैयद को **\"सर (Sir)\"** का ख़िताब **1878 ई.** में मिला था और वे **1869 ई.** में इंग्लैंड गए थे — ये दोनों वर्ष OMR के लिए अति उपयोगी हैं!",
    "exam_tip_en": "Extra OMR edge: Sir Syed visited England in **1869** and received his Knighthood (\"Sir\") in **1878**.",
    "glossary_terms": [
      {
        "term_hi": "वज़ीर-ए-क़ानून (وزیرِ قانون)",
        "term_en": "Wazeer-e-Qanoon",
        "pronunciation_hi": "व-ज़ी-रे-क़ा-नून",
        "definition_hi": "क़ानून मंत्री (आज़ाद भारत के प्रथम क़ानून मंत्री डॉ. आंबेडकर)।",
        "definition_en": "Law Minister."
      },
      {
        "term_hi": "ख़िताब (خطاب)",
        "term_en": "Khitaab",
        "pronunciation_hi": "ख़ि-ताब",
        "definition_hi": "सम्मान या उपाधि (जैसे सर सैयद को \"सर\" का ख़िताब)।",
        "definition_en": "Honorific title or distinction."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. भीमराव आंबेडकर को मरणोपरांत \"भारत रत्न\" किस वर्ष दिया गया?",
      "q_en": "In which year was Dr. Bhimrao Ambedkar posthumously awarded the Bharat Ratna?",
      "answer_hi": "**1990 ई.** में।",
      "answer_en": "In **1990**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "सर सैयद",
      "fact_hi": "17 अक्टू. 1817 (दिल्ली) – 1898 (अलीगढ़); माँ: अज़ीज़ुन्निसा बेगम; तहज़ीबुल-अख़्लाक़ (1870), आसारुस्सवादीद, AMU।",
      "fact_en": "Sir Syed (1817–1898); Mother: Azizunnisa Begum; Tahzeeb-ul-Akhlaq (1870), Asar-us-Sanadid, AMU."
    },
    {
      "tag": "डॉ. अब्दुल मुग़नी",
      "fact_hi": "1934 (औरंगाबाद, बिहार) – 2006 (पटना); मदरसा शम्सुल हुदा; जादा-ए-एतिदाल, नुक़्ता-ए-नज़र, इक़बाल और आलमी अदब।",
      "fact_en": "Dr. Abdul Mughni (1934–2006, Aurangabad); Madrasa Shamsul Huda; Jada-e-Etedal."
    },
    {
      "tag": "डॉ. आंबेडकर",
      "fact_hi": "14 अप्रैल 1891 (महू) – 6 दिसं. 1956; पिता रामजी सकपाल, माता भीमाबाई, पत्नी रमाबाई; प्रथम क़ानून मंत्री; भारत रत्न 1990।",
      "fact_en": "Dr. Ambedkar (1891–1956, Mhow); Ramji Sakpal & Bhimabai; First Law Minister; Bharat Ratna 1990."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "डॉ. अब्दुल मुग़नी को उर्दू का प्रोफ़ेसर लिख देना।",
      "mistake_en": "Listing Abdul Mughni as Professor of Urdu.",
      "fix_hi": "वे पटना कॉलेज में **अंग्रेज़ी (English)** के प्रोफ़ेसर थे, यद्यपि उर्दू के महान आलोचक थे।",
      "fix_en": "He was Professor of **English** while renowned as a leading Urdu critic."
    },
    {
      "mistake_hi": "आंबेडकर के जन्म-वर्ष (1891) और बौद्ध धर्म दीक्षा (1956) में भ्रम।",
      "mistake_en": "Mixing up Ambedkar’s key years.",
      "fix_hi": "जन्म: **14 अप्रैल 1891 (महू)** · मैट्रिक: **1908** · बी.ए.: **1912** · बौद्ध धर्म व वफ़ात: **1956**।",
      "fix_en": "Birth: **1891** · Matric: **1908** · B.A.: **1912** · Buddhism & Death: **1956**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "डॉ. भीमराव आंबेडकर का जीवन व संविधान निर्माण",
      "topic_en": "Dr. Ambedkar’s Life & Constitution",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "सर सैयद का \"रिया\" व अब्दुल मुग़नी की \"अदब की पहचान\"",
      "topic_en": "Sir Syed’s Riya & Abdul Mughni’s Adab",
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
  'bseb-10-mil-ur-ch5',
  3,
  'छात्र सर सैयद के नैतिक निबंध "रिया", डॉ. अब्दुल मुग़नी की साहित्य-कसौटी "अदब की पहचान" और डॉ. आंबेडकर के संवैधानिक योगदान को गहराई से समझकर बोर्ड प्रश्न हल कर सकेंगे।',
  'Students will master Sir Syed’s moral critique of hypocrisy, Abdul Mughni’s literary standards, and Dr. Ambedkar’s constitutional leadership.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सर सैयद अहमद ख़ाँ और मज़मून \"रिया\"",
    "phase_en": "Sir Syed Ahmad Khan & Essay \"Riya\"",
    "teacher_action_hi": "सर सैयद की 1817–1898 जीवन-रेखा व अलीगढ़ आंदोलन का परिचय दें। रिया (दिखावा) और ख़ुलूस (सच्चाई) का दैनिक जीवन से उदाहरण देकर अंतर स्पष्ट करें।",
    "teacher_action_en": "Present Sir Syed’s 1817–1898 timeline and contrast Riya vs. Khuloos with relatable school examples.",
    "student_check_hi": "पूछें: \"तहज़ीबुल-अख़्लाक़ किसने जारी किया?\" और \"रिया का विलोम क्या है?\"",
    "student_check_en": "Ask: Who launched Tahzeeb-ul-Akhlaq? What is the opposite of Riya?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "डॉ. अब्दुल मुग़नी और \"अदब की पहचान\"",
    "phase_en": "Dr. Abdul Mughni & \"Adab Ki Pehchan\"",
    "teacher_action_hi": "अख़बार की एक सामान्य ख़बर और एक शेर की तुलना करके समझाएँ कि अदब (साहित्य) में सौंदर्य व गहराई क्यों ज़रूरी है। औरंगाबाद व मदरसा शम्सुल हुदा के तथ्य नोट कराएँ।",
    "teacher_action_en": "Contrast a daily news report with a classic couplet to teach Dr. Mughni’s standard of true Adab.",
    "student_check_hi": "छात्रों से डॉ. मुग़नी की 2 आलोचनात्मक किताबों के नाम पूछें।",
    "student_check_en": "Ask students to recall 2 critical books by Dr. Abdul Mughni."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "संविधान निर्माता डॉ. भीमराव आंबेडकर व अभ्यास प्रश्नोत्तर",
    "phase_en": "Dr. Bhimrao Ambedkar & Board Practice",
    "teacher_action_hi": "14 अप्रैल 1891 से 6 दिसंबर 1956 तक बाबा साहेब की शिक्षा-यात्रा और संविधान निर्माण के आदर्श (समानता, स्वतंत्रता, बंधुत्व) समझाएँ और सभी पाठों की मौखिक प्रश्नोत्तरी कराएँ।",
    "teacher_action_en": "Trace Dr. Ambedkar’s journey from Mhow to the Drafting Committee and run a consolidated oral quiz.",
    "student_check_hi": "सभी छात्रों से संविधान की 3 मुख्य विशेषताएँ और आंबेडकर के 3 वर्ष (1891, 1950, 1956) सुनें।",
    "student_check_en": "Verify students recall 1891, 1950, 1956 and three constitutional ideals."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स: तीन महान निबंध",
    "heading_en": "Blackboard Box: Three Prose Pillars",
    "points_hi": [
      "रिया: सर सैयद (1817 दिल्ली – 1898 अलीगढ़) | तहज़ीबुल-अख़्लाक़ (1870) | आसारुस्सवादीद",
      "अदब की पहचान: डॉ. अब्दुल मुग़नी (1934 औरंगाबाद – 2006) | तनक़ीदी मज़मून | जादा-ए-एतिदाल",
      "डॉ. आंबेडकर: 14 अप्रैल 1891 (महू) – 6 दिसं. 1956 | संविधान प्रारूप समिति अध्यक्ष | भारत रत्न 1990",
      "मुख्य शब्द: रिया × ख़ुलूस | हक़ → हुक़ूक़ | क़ानून → क़वानीन | आईन = संविधान"
    ],
    "points_en": [
      "Riya: Sir Syed (1817–1898) | Tahzeeb-ul-Akhlaq (1870) | Asar-us-Sanadid",
      "Adab Ki Pehchan: Dr. Abdul Mughni (1934–2006, Aurangabad) | Critical essay",
      "Dr. Ambedkar: 14 Apr 1891 (Mhow) – 6 Dec 1956 | Constitution Chair | Bharat Ratna 1990",
      "Terms: Riya vs Khuloos | Haq -> Huqooq | Qanoon -> Qawaneen | Aaeen = Constitution"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "सच्चा अदब या साधारण सूचना? (5-मिनट कक्षा चर्चा)",
    "title_en": "True Literature or Plain Fact? (5-Min Class Sort)",
    "materials_hi": "ब्लैकबोर्ड पर लिखे 4 छोटे वाक्य (2 सूचनात्मक + 2 साहित्यिक)",
    "materials_en": "4 sample lines on the chalkboard",
    "steps_hi": "शिक्षक बोर्ड पर 4 वाक्य लिखें और छात्र तर्क सहित बताएँ कि कौन-सा वाक्य साधारण सूचना है और कौन-सा \"अदब\" की श्रेणी में आता है।",
    "steps_en": "Students classify 4 board sentences into factual prose vs. artistic literature and defend their reasoning."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "सर सैयद, डॉ. अब्दुल मुग़नी और डॉ. आंबेडकर के जन्म-वर्ष, स्थान और 2-2 प्रमुख कार्य लिखें।",
    "task_en": "Write birth years, places, and 2 achievements each for Sir Syed, Abdul Mughni, and Dr. Ambedkar."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी 8 मुख़्तसर तरीन और 2 मुख़्तसर प्रश्न हल करें।",
    "task_en": "Solve all 8 very-short and 2 short textbook exercises."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"डॉ. भीमराव आंबेडकर की शिक्षा-यात्रा विद्यार्थियों को क्या प्रेरणा देती है?\" 100 शब्दों में लिखें।",
    "task_en": "Write a 100-word note on how Dr. Ambedkar’s educational perseverance inspires students."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"अलीगढ़ मुस्लिम यूनिवर्सिटी\" की स्थापना का वर्ष 1875 लिख देते हैं।",
    "misconception_en": "Stating 1875 as the year AMU became a university.",
    "correction_hi": "1875 में मदरसातुल-उलूम / 1877 में एम.ए.ओ. कॉलेज बना, और **1920 ई.** में इसे अलीगढ़ मुस्लिम यूनिवर्सिटी का दर्जा मिला।",
    "correction_en": "M.A.O. School/College began in 1875/77 and became Aligarh Muslim University in **1920**."
  },
  {
    "misconception_hi": "डॉ. आंबेडकर को भारत का प्रथम प्रधानमंत्री या राष्ट्रपति लिख देना।",
    "misconception_en": "Misstating Dr. Ambedkar’s cabinet role.",
    "correction_hi": "वे आज़ाद भारत के **प्रथम क़ानून मंत्री (वज़ीर-ए-क़ानून)** और **संविधान प्रारूप समिति के अध्यक्ष** थे।",
    "correction_en": "He was independent India’s **first Law Minister** and **Chairman of the Constitution Drafting Committee**."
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
    '10000012-0005-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'सर सैयद फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'सर सैयद अहमद ख़ाँ के जन्म, माँ, पत्रिका और प्रमुख किताबों को याद करें।',
    'Recall Sir Syed Ahmad Khan’s birth, mother, journal, and books.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "سر سید احمد خاں — जन्म, माता, पत्रिका और 2 मशहूर किताबें बताएँ।",
  "front_en": "Sir Syed Ahmad Khan — Birth, mother, journal, and 2 famous books.",
  "back_hi": "जन्म: 17 अक्टू. 1817 (दिल्ली), वफ़ात: 1898 · माता: अज़ीज़ुन्निसा बेगम · पत्रिका: तहज़ीबुल-अख़्लाक़ (1870) · किताबें: आसारुस्सवादीद, असबाब-ए-बग़ावत-ए-हिंद।",
  "back_en": "Born 17 Oct 1817 (Delhi), Died 1898 · Mother: Azizunnisa Begum · Journal: Tahzeeb-ul-Akhlaq (1870) · Books: Asar-us-Sanadid, Asbab-e-Baghawat-e-Hind.",
  "pronunciation_hi": "तह्-ज़ी-बुल-अख़्-लाक़ · आ-सा-रुस्-स-ना-दीद",
  "mnemonic_hi": "1817 दिल्ली → 1870 तहज़ीबुल-अख़्लाक़ → 1878 \"सर\" ख़िताब → 1898 अलीगढ़!",
  "mnemonic_en": "1817 Delhi -> 1870 Tahzeeb-ul-Akhlaq -> 1878 Sir -> 1898 Aligarh!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'डॉ. आंबेडकर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'डॉ. भीमराव आंबेडकर के जीवन के 5 प्रमुख वर्ष याद करें।',
    'Review the 5 milestone years in Dr. Bhimrao Ambedkar’s life.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1891 · 1908 · 1912 · 1956 · 1990 — डॉ. आंबेडकर के जीवन में इन वर्षों का महत्व बताएँ।",
  "front_en": "1891 · 1908 · 1912 · 1956 · 1990 — State the significance of each year.",
  "back_hi": "1891: महू में जन्म (14 अप्रैल) · 1908: मैट्रिक · 1912: बी.ए. (एल्फिंस्टन कॉलेज) · 1956: बौद्ध धर्म (14 अक्टू.) व वफ़ात (6 दिसं.) · 1990: भारत रत्न।",
  "back_en": "1891: Born Mhow · 1908: Matric · 1912: B.A. Elphinstone · 1956: Buddhism & Death · 1990: Bharat Ratna.",
  "pronunciation_hi": "हिं-दु-स्ता-नी आ-ईन के मे-मार",
  "mnemonic_hi": "1891 (जन्म) → 1908 (मैट्रिक) → 1912 (बी.ए.) → 1956 (दीक्षा/वफ़ात) → 1990 (भारत रत्न)!",
  "mnemonic_en": "1891 Birth -> 1908 Matric -> 1912 B.A. -> 1956 Buddhism/Death -> 1990 Bharat Ratna."
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'लेखक व निबंध मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match each author or title in Column A with its accurate fact in Column B:',
    NULL, NULL,
    'सर सैयद, डॉ. अब्दुल मुग़नी और डॉ. आंबेडकर के सही तथ्य जोड़ें।', 'Connect each writer or leader to their authentic work/title.',
    'रिया = सर सैयद, अदब की पहचान = डॉ. अब्दुल मुग़नी, हिंदुस्तानी आईन के मेमार = डॉ. आंबेडकर, जादा-ए-एतिदाल = आलोचनात्मक पुस्तक।', 'All four items align cleanly with their authentic textbook facts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match authors and essays accurately",
  "pairs": [
    {
      "id": "u5-m1",
      "left_hi": "रिया (ریا)",
      "left_en": "Riya",
      "right_hi": "सर सैयद अहमद ख़ाँ का नैतिक निबंध",
      "right_en": "Moral essay by Sir Syed Ahmad Khan"
    },
    {
      "id": "u5-m2",
      "left_hi": "अदब की पहचान",
      "left_en": "Adab Ki Pehchan",
      "right_hi": "डॉ. अब्दुल मुग़नी का तनक़ीदी निबंध",
      "right_en": "Critical essay by Dr. Abdul Mughni"
    },
    {
      "id": "u5-m3",
      "left_hi": "हिंदुस्तानी आईन के मेमार",
      "left_en": "Architect of Constitution",
      "right_hi": "डॉ. भीमराव आंबेडकर",
      "right_en": "Dr. Bhimrao Ambedkar"
    },
    {
      "id": "u5-m4",
      "left_hi": "तहज़ीबुल-अख़्लाक़ (1870)",
      "left_en": "Tahzeeb-ul-Akhlaq (1870)",
      "right_hi": "सर सैयद द्वारा जारी मशहूर पत्रिका",
      "right_en": "Famous journal launched by Sir Syed"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "डॉ. भीमराव आंबेडकर भारतीय संविधान के प्रमुख निर्माता थे"',
    'Assemble the sentence honoring Dr. Bhimrao Ambedkar:',
    NULL, NULL,
    '"डॉ. भीमराव आंबेडकर" से शुरू करें और "निर्माता थे" अंत में रखें।', 'Start with "डॉ. भीमराव आंबेडकर" and conclude with "निर्माता थे".',
    'सही वाक्य: "डॉ. भीमराव आंबेडकर भारतीय संविधान के प्रमुख निर्माता थे"।', 'Correct sentence: "डॉ. भीमराव आंबेडकर भारतीय संविधान के प्रमुख निर्माता थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "डॉ. आंबेडकर पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the sentence about Dr. Ambedkar",
  "grammar_formula": "कर्ता + भारतीय संविधान के + प्रमुख निर्माता + थे",
  "tokens": [
    "डॉ.",
    "भीमराव",
    "आंबेडकर",
    "भारतीय",
    "संविधान",
    "के",
    "प्रमुख",
    "निर्माता",
    "थे"
  ],
  "distractors": [
    "शायर",
    "ग़ज़ल"
  ],
  "correct_sentence": "डॉ. भीमराव आंबेडकर भारतीय संविधान के प्रमुख निर्माता थे",
  "pronunciation_hi": "डॉ. भीम-राव आं-बे-ड-कर भा-र-ती-य सं-वि-धान के प्र-मुख नि-र्मा-ता थे"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "अदब की पहचान डॉ. अब्दुल मुग़नी का तनक़ीदी मज़मून है"',
    'Assemble the sentence identifying Dr. Abdul Mughni’s essay:',
    NULL, NULL,
    '"अदब की पहचान" से आरंभ करें और "मज़मून है" पर समाप्त करें।', 'Begin with "अदब की पहचान" and finish with "मज़मून है".',
    'सही वाक्य: "अदब की पहचान डॉ. अब्दुल मुग़नी का तनक़ीदी मज़मून है"।', 'Correct sentence: "अदब की पहचान डॉ. अब्दुल मुग़नी का तनक़ीदी मज़मून है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अदब की पहचान के लेखक व विधा पर वाक्य बनाएँ",
  "prompt_en": "Build the fact about Adab Ki Pehchan",
  "grammar_formula": "शीर्षक + लेखक का + विधा (तनक़ीदी मज़मून) + है",
  "tokens": [
    "अदब",
    "की",
    "पहचान",
    "डॉ.",
    "अब्दुल",
    "मुग़नी",
    "का",
    "तनक़ीदी",
    "मज़मून",
    "है"
  ],
  "distractors": [
    "अफ़साना",
    "मर्सिया"
  ],
  "correct_sentence": "अदब की पहचान डॉ. अब्दुल मुग़नी का तनक़ीदी मज़मून है",
  "pronunciation_hi": "अ-दब की पह-चान डॉ. अ-ब्दुल मु-ग़-नी का तन्-क़ी-दी मज़्-मून है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'संदर्भ प्रयोगशाला (रिया)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'सर सैयद के निबंध "रिया" के अनुसार सच्ची नेकी और दिखावे में अंतर बताने वाला सर्वोत्तम उत्तर चुनें:',
    'Select the best 2-mark answer explaining Sir Syed’s contrast between true virtue and Riya:',
    NULL, NULL,
    'ख़ुलूस (सच्ची नीयत) बनाम दिखावा/वाहवाही वाला विकल्प खोजें।', 'Look for sincere intention (Khuloos) contrasted with ostentatious show.',
    'दिखावे की नेकी (रिया) चरित्र को खोखला करती है, जबकि शुद्ध नीयत (ख़ुलूस) से किया गया काम ही सच्चा होता है।', 'Contrasting Riya (public show) with Khuloos (sincerity) directly satisfies Sir Syed’s argument.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: मज़मून \"रिया\" का नैतिक संदेश",
  "scene_title_en": "BSEB Rubric Check: Moral Core of \"Riya\"",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक प्राप्त करेगा?",
  "prompt_en": "Which answer meets the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सर सैयद के अनुसार लोगों की वाहवाही के लिए नेकी का दिखावा करना \"रिया\" है जो अख़्लाक़ को बिगाड़ती है, जबकि सच्ची नेकी बिना दिखावे के ख़ुलूस से की जाती है।",
      "label_en": "According to Sir Syed, doing good merely for applause is Riya (hypocrisy) that ruins morals, whereas true virtue comes from quiet sincerity (Khuloos)."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "सर सैयद के अनुसार हर काम का ढिंढोरा पीटना और दिखावा करना ही सफलता की कुंजी है।",
      "label_en": "Sir Syed argues that boastful show is the true secret of success."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "\"रिया\" एक पुरानी ऐतिहासिक इमारत का नाम है जो दिल्ली में स्थित है।",
      "label_en": "Riya is the name of an ancient monument located in Delhi."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "\"रिया\" में केवल स्कूल की इमारत बनाने के नियम बताए गए हैं।",
      "label_en": "Riya only lists architectural rules for building schools."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'सर सैयद जन्म MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सर सैयद अहमद ख़ाँ की पैदाइश कब और कहाँ हुई थी?',
    'When and where was Sir Syed Ahmad Khan born?',
    $json$[{"key":"A","text_hi":"1857 ई., लखनऊ","text_en":"1857, Lucknow"},{"key":"B","text_hi":"1817 ई., दिल्ली (17 अक्टूबर 1817)","text_en":"1817, Delhi (17 October 1817)"},{"key":"C","text_hi":"1891 ई., पटना","text_en":"1891, Patna"},{"key":"D","text_hi":"1835 ई., आगरा","text_en":"1835, Agra"}]$json$::jsonb, 'B',
    '1817 में दिल्ली में पैदा हुए और 1898 में अलीगढ़ में इंतिक़ाल हुआ।', 'Born in Delhi in 1817; died in Aligarh in 1898.',
    'सर सैयद अहमद ख़ाँ 17 अक्टूबर 1817 ई. को दिल्ली में पैदा हुए थे।', 'Sir Syed Ahmad Khan was born in Delhi on 17 October 1817.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'आंबेडकर जन्म MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'डॉ. भीमराव आंबेडकर की पैदाइश किस स्थान पर हुई थी?',
    'Where was Dr. Bhimrao Ambedkar born?',
    $json$[{"key":"A","text_hi":"महू, मध्य प्रदेश (14 अप्रैल 1891)","text_en":"Mhow, Madhya Pradesh (14 April 1891)"},{"key":"B","text_hi":"नागपुर, महाराष्ट्र","text_en":"Nagpur, Maharashtra"},{"key":"C","text_hi":"पटना, बिहार","text_en":"Patna, Bihar"},{"key":"D","text_hi":"अलीगढ़, उत्तर प्रदेश","text_en":"Aligarh, Uttar Pradesh"}]$json$::jsonb, 'A',
    'सेंट्रल इंडिया (मध्य प्रदेश) का छावनी शहर महू।', 'The cantonment town of Mhow in Madhya Pradesh.',
    'डॉ. भीमराव आंबेडकर का जन्म 14 अप्रैल 1891 को महू (मध्य प्रदेश) में हुआ था।', 'Dr. Bhimrao Ambedkar was born in Mhow, Madhya Pradesh on 14 April 1891.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'अब्दुल मुग़नी विधा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'डॉ. अब्दुल मुग़नी का मज़मून "अदब की पहचान" किस प्रकार का मज़मून है?',
    'What type of essay is Dr. Abdul Mughni’s "Adab Ki Pehchan"?',
    $json$[{"key":"A","text_hi":"तारीख़ी (ऐतिहासिक)","text_en":"Historical"},{"key":"B","text_hi":"मज़ाहिया (हास्य)","text_en":"Humorous"},{"key":"C","text_hi":"तनक़ीदी (आलोचनात्मक / تنقیدی)","text_en":"Critical (Tanqeedi)"},{"key":"D","text_hi":"साइंसी (वैज्ञानिक)","text_en":"Scientific"}]$json$::jsonb, 'C',
    'डॉ. अब्दुल मुग़नी उर्दू के बड़े आलोचक (नक़्क़ाद) थे।', 'Dr. Abdul Mughni was an eminent literary critic (Naqqaad).',
    '"अदब की पहचान" एक तनक़ीदी (आलोचनात्मक) मज़मून है जो साहित्य की कसौटी तय करता है।', 'Adab Ki Pehchan is a critical (Tanqeedi) essay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'अब्दुल मुग़नी जन्म-ज़िला MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'डॉ. अब्दुल मुग़नी की पैदाइश बिहार के किस ज़िले में हुई थी?',
    'In which district of Bihar was Dr. Abdul Mughni born?',
    $json$[{"key":"A","text_hi":"सीतामढ़ी","text_en":"Sitamarhi"},{"key":"B","text_hi":"समस्तीपुर","text_en":"Samastipur"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"औरंगाबाद (اورنگ آباد، 1934)","text_en":"Aurangabad (1934)"}]$json$::jsonb, 'D',
    'दक्षिण बिहार का ज़िला जहाँ 1934 में उनका जन्म हुआ।', 'A district in southern Bihar where he was born in 1934.',
    'डॉ. अब्दुल मुग़नी 1934 ई. में औरंगाबाद (बिहार) में पैदा हुए थे।', 'Dr. Abdul Mughni was born in Aurangabad, Bihar in 1934.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'तहज़ीबुल-अख़्लाक़ MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'सर सैयद अहमद ख़ाँ ने मशहूर रिसाला "तहज़ीबुल-अख़्लाक़" किस वर्ष जारी किया?',
    'In which year did Sir Syed launch the journal "Tahzeeb-ul-Akhlaq"?',
    $json$[{"key":"A","text_hi":"1870 ई.","text_en":"1870"},{"key":"B","text_hi":"1857 ई.","text_en":"1857"},{"key":"C","text_hi":"1898 ई.","text_en":"1898"},{"key":"D","text_hi":"1920 ई.","text_en":"1920"}]$json$::jsonb, 'A',
    '1869 में इंग्लैंड यात्रा से लौटने के तुरंत बाद शुरू किया।', 'Launched right after returning from England in 1869.',
    'सर सैयद ने 1870 ई. में "तहज़ीबुल-अख़्लाक़" रिसाला जारी किया।', 'Tahzeeb-ul-Akhlaq was launched in 1870.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'Exam Pool: आंबेडकर बौद्ध धर्म', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'डॉ. भीमराव आंबेडकर ने 14 अक्टूबर 1956 को किस धर्म को स्वीकार किया?',
    'Which religion did Dr. Bhimrao Ambedkar embrace on 14 October 1956?',
    $json$[{"key":"A","text_hi":"जैन धर्म","text_en":"Jainism"},{"key":"B","text_hi":"बौद्ध धर्म (بدھ مذہب)","text_en":"Buddhism"},{"key":"C","text_hi":"सिख धर्म","text_en":"Sikhism"},{"key":"D","text_hi":"पारसी धर्म","text_en":"Zoroastrianism"}]$json$::jsonb, 'B',
    'नागपुर में लाखों अनुयायियों के साथ दीक्षा ली थी।', 'He took Diksha in Nagpur along with lakhs of followers.',
    '14 अक्टूबर 1956 को नागपुर में डॉ. आंबेडकर ने बौद्ध धर्म स्वीकार किया।', 'Dr. Ambedkar embraced Buddhism in Nagpur on 14 October 1956.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'Exam Pool: आसारुस्सवादीद', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'दिल्ली की ऐतिहासिक इमारतों पर लिखी पुस्तक "आसारुस्सवादीद (آثارالصنادید)" किसकी रचना है?',
    'Who wrote the famous historical work "Asar-us-Sanadid"?',
    $json$[{"key":"A","text_hi":"मिर्ज़ा ग़ालिब","text_en":"Mirza Ghalib"},{"key":"B","text_hi":"डॉ. अब्दुल मुग़नी","text_en":"Dr. Abdul Mughni"},{"key":"C","text_hi":"सर सैयद अहमद ख़ाँ","text_en":"Sir Syed Ahmad Khan"},{"key":"D","text_hi":"सोहेल अज़ीमाबादी","text_en":"Suhail Azimabadi"}]$json$::jsonb, 'C',
    'यह "रिया" निबंध के लेखक की प्रसिद्ध ऐतिहासिक कृति है।', 'Authored by the writer of the essay "Riya".',
    '"आसारुस्सवादीद" सर सैयद अहमद ख़ाँ की विश्वप्रसिद्ध ऐतिहासिक रचना है।', 'Asar-us-Sanadid was authored by Sir Syed Ahmad Khan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'Exam Pool: मदरसा शम्सुल हुदा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'डॉ. अब्दुल मुग़नी ने अपनी इब्तिदाई व आलिम की तालीम पटना के किस मदरसे में हासिल की?',
    'At which Patna madrasa did Dr. Abdul Mughni complete his Alim studies?',
    $json$[{"key":"A","text_hi":"मदरसा आलिया","text_en":"Madrasa Aliya"},{"key":"B","text_hi":"मदरसा इस्लामिया","text_en":"Madrasa Islamiya"},{"key":"C","text_hi":"मदरसा रशीदिया","text_en":"Madrasa Rashidiya"},{"key":"D","text_hi":"मदरसा शम्सुल हुदा (مدرسہ شمس الہدیٰ)","text_en":"Madrasa Shamsul Huda"}]$json$::jsonb, 'D',
    'पटना का सबसे प्रसिद्ध ऐतिहासिक मदरसा।', 'Patna’s historic premier madrasa.',
    'डॉ. अब्दुल मुग़नी ने मदरसा शम्सुल हुदा (पटना) से आलिम की शिक्षा पूरी की।', 'Dr. Abdul Mughni studied at Madrasa Shamsul Huda, Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'डॉ. अब्दुल मुग़नी के अनुसार सच्चे अदब (साहित्य) और साधारण लेखन में क्या अंतर है?',
    'According to Dr. Abdul Mughni, how does true literature (Adab) differ from ordinary writing?',
    NULL, NULL,
    'सूचनात्मक लेखन बनाम हुस्न-ए-बयान (कलात्मक सौंदर्य) व वैचारिक गहराई लिखें।', 'Contrast factual information with artistic beauty and emotional depth.',
    NULL, NULL,
    'डॉ. अब्दुल मुग़नी के अनुसार **साधारण लेखन** (जैसे अख़बार या विज्ञान की सूचना) केवल तथ्य पहुँचाता है और समय के साथ पुराना पड़ जाता है। इसके विपरीत **सच्चा अदब (साहित्य)** अपने **हुस्न-ए-बयान (कलात्मक सौंदर्य)**, भावनात्मक प्रभाव और उच्च मानवीय विचारों के कारण हर युग में ताज़ा और अमर रहता है।', 'According to Dr. Abdul Mughni, **ordinary writing** (such as news or technical notes) merely conveys facts and soon grows dated. **True literature (Adab)**, by contrast, unites artistic beauty (*Husn-e-Bayan*), emotional resonance, and timeless human values.',
    $json$[{"cue_hi":"साधारण लेखन = केवल तथ्य व सूचना","cue_en":"Ordinary prose = plain facts"},{"cue_hi":"सच्चा अदब = हुस्न-ए-बयान + उच्च विचार + अमरता","cue_en":"True Adab = artistic craft + timeless values"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"साधारण सूचनात्मक लेखन की सीमा स्पष्ट करने पर","criterion_en":"Explains ordinary informational prose"},{"step_no":2,"marks":1,"criterion_hi":"अदब के हुस्न-ए-बयान व वैचारिक सौंदर्य का उल्लेख","criterion_en":"Highlights artistic beauty and depth of true Adab"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0005-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch5', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    '"हिंदुस्तानी आईन के मेमार" के रूप में डॉ. भीमराव आंबेडकर के जीवन-संघर्ष, शिक्षा और ऐतिहासिक योगदान का वर्णन करें।',
    'Describe the life struggle, education, and historic constitutional contribution of Dr. Bhimrao Ambedkar.',
    NULL, NULL,
    'जन्म व परिवार → शिक्षा-संघर्ष → संविधान निर्माण → बौद्ध धर्म व सम्मान (4 बिंदु)।', 'Cover birth/family, educational perseverance, Constitution drafting, and legacy.',
    NULL, NULL,
    '**डॉ. भीमराव आंबेडकर** को भारत के इतिहास में **"हिंदुस्तानी आईन के मेमार (संविधान निर्माता)"** के रूप में सदैव सम्मान से याद किया जाता है:

1. **जन्म और प्रारंभिक संघर्ष:** उनका जन्म **14 अप्रैल 1891** को महू (मध्य प्रदेश) में रामजी मालोजी सकपाल और भीमाबाई के घर हुआ। बचपन में उन्हें सामाजिक भेदभाव झेलना पड़ा, पर उन्होंने शिक्षा को अपना सबसे बड़ा हथियार बनाया।
2. **उच्चतम शिक्षा:** 1908 में मैट्रिक और 1912 में एल्फिंस्टन कॉलेज (बंबई) से बी.ए. करने के बाद बड़ौदा के महाराजा की छात्रवृत्ति पर अमेरिका की **कोलंबिया यूनिवर्सिटी** से एम.ए.-पीएच.डी. और लंदन से क़ानून (बैरिस्टरी) की डिग्री प्राप्त की।
3. **संविधान निर्माण और राष्ट्र-सेवा:** वे आज़ाद भारत के **प्रथम क़ानून मंत्री** और **संविधान प्रारूप समिति के अध्यक्ष** बने। उन्होंने 26 जनवरी 1950 को लागू भारतीय संविधान में समानता, स्वतंत्रता, न्याय और मौलिक अधिकारों को सुनिश्चित किया।
4. **सामाजिक जागरण व सम्मान:** 14 अक्टूबर 1956 को नागपुर में बौद्ध धर्म स्वीकार किया और 6 दिसंबर 1956 को उनका इंतिक़ाल हुआ। 1990 में उन्हें मरणोपरांत **भारत रत्न** से सम्मानित किया गया।', '**Dr. Bhimrao Ambedkar** is revered across India as the **Architect of the Indian Constitution (*Hindustani Aaeen Ke Memar*)**:

1. **Birth & Early Determination:** Born on **14 April 1891** in Mhow (MP) to Ramji Maloji Sakpal and Bhimabai, he overcame rigid social barriers through relentless pursuit of knowledge.
2. **Global Scholarship:** After Matric (1908) and B.A. from Elphinstone College (1912), a Baroda scholarship enabled him to earn an M.A. and Ph.D. from Columbia University and Bar-at-Law in London.
3. **Drafting the Constitution:** As independent India’s **first Law Minister** and **Chairman of the Drafting Committee**, he framed a democratic Constitution (enforced 26 January 1950) enshrining equality, liberty, and fundamental rights.
4. **Enduring Legacy:** He embraced Buddhism on 14 October 1956 in Nagpur, passed away on 6 December 1956, and received the **Bharat Ratna** posthumously in 1990.',
    $json$[{"cue_hi":"14 अप्रैल 1891, महू; रामजी सकपाल व भीमाबाई","cue_en":"14 Apr 1891, Mhow; parents"},{"cue_hi":"1908 मैट्रिक, 1912 बी.ए., कोलंबिया Ph.D., लंदन क़ानून","cue_en":"Bombay, Columbia & London degrees"},{"cue_hi":"प्रथम क़ानून मंत्री व संविधान प्रारूप समिति अध्यक्ष","cue_en":"First Law Minister & Drafting Chair"},{"cue_hi":"1956 बौद्ध धर्म/वफ़ात और 1990 भारत रत्न","cue_en":"1956 Buddhism/death & 1990 Bharat Ratna"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जन्म-तिथि, स्थान व माता-पिता का प्रामाणिक परिचय","criterion_en":"Accurate birth date, place, and family details"},{"step_no":2,"marks":1.5,"criterion_hi":"शिक्षा-संघर्ष और देश-विदेश की उपाधियों का उल्लेख","criterion_en":"Covers academic achievements in India and abroad"},{"step_no":3,"marks":1.5,"criterion_hi":"प्रथम क़ानून मंत्री व संविधान निर्माण में भूमिका","criterion_en":"Explains Law Minister & Constitution Drafting role"},{"step_no":4,"marks":1,"criterion_hi":"1956 बौद्ध दीक्षा, वफ़ात व 1990 भारत रत्न निष्कर्ष","criterion_en":"Concludes with 1956 events and 1990 Bharat Ratna"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-MIL-UR-CH6 — Urdu Drama Nigari, Aryabhatta & Taregna, and Maktoob Nigari
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: ड्रामा, आर्यभट-तरेगना और मकतूब निगारी",
  "title_en": "30-Second Mindmap: Urdu Drama, Aryabhatta & Letters",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd6-root",
    "label_hi": "ڈراما، آریہ بھٹ اور مکتوب نگاری",
    "label_en": "Drama, Astronomy & Letters",
    "subtitle_hi": "दरख़्शाँ-2 · बिहार की साहित्यिक व वैज्ञानिक विरासत",
    "subtitle_en": "Darakhshan-2 · Literary & Scientific Heritage of Bihar"
  },
  "branches": [
    {
      "id": "urd6-b1",
      "label_hi": "1. उर्दू ड्रामा व लुत्फ़ुर्रहमान",
      "label_en": "1. Urdu Drama & Lutfur Rahman",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd6-b1a",
          "label_hi": "प्रो. लुत्फ़ुर्रहमान (जन्म: 1941, बनवारा/छपरा, बिहार); पुस्तकें: ताज़गी-ए-बर्ग-ए-नवा, बोसा-ए-नम",
          "label_en": "Prof. Lutfur Rahman (b. 1941, Bihar); former Bihar Minister"
        },
        {
          "id": "urd6-b1b",
          "label_hi": "प्रथम उर्दू ड्रामा: इंद्रसभा (अमानत लखनवी, 1853) | उर्दू का शेक्सपियर: आग़ा हश्र कश्मीरी",
          "label_en": "First Urdu play: Inder Sabha (1853) | Urdu Shakespeare: Agha Hashr Kashmiri"
        }
      ]
    },
    {
      "id": "urd6-b2",
      "label_hi": "2. आर्यभट और तरेगना (बिहार)",
      "label_en": "2. Aryabhatta & Taregna",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd6-b2a",
          "label_hi": "आर्यभट: जन्म 476 ई. (कुसुमपुर/पटना); ग्रंथ: आर्यभटीय व आर्य-सिद्धांत; शून्य (0) व पृथ्वी-घूर्णन की खोज",
          "label_en": "Aryabhatta (476 CE, Patna); Aryabhatiya; Zero & Earth’s rotation"
        },
        {
          "id": "urd6-b2b",
          "label_hi": "तरेगना (पटना से 30 किमी दक्षिण, मसौढ़ी के पास): 22 जुलाई 2009 को 21वीं सदी का सबसे बड़ा सूर्यग्रहण",
          "label_en": "Taregna (30 km south of Patna): 22 July 2009 century’s longest total solar eclipse"
        }
      ]
    },
    {
      "id": "urd6-b3",
      "label_hi": "3. मिर्ज़ा ग़ालिब के ख़ुतूत",
      "label_en": "3. Mirza Ghalib’s Letters",
      "color": "#B45309",
      "children": [
        {
          "id": "urd6-b3a",
          "label_hi": "जन्म: 27 दिसं. 1797 (आगरा) | वफ़ात: 1869 (दिल्ली) | मुरसला को मुकालमा बनाया",
          "label_en": "Born 27 Dec 1797 (Agra), Died 1869 (Delhi) | Turned letters into lively dialogue"
        },
        {
          "id": "urd6-b3b",
          "label_hi": "लगभग 900 उर्दू ख़ुतूत: ऊद-ए-हिंदी व उर्दू-ए-मुअल्ला | दरख़्शाँ ख़त: मौलवी करामत हुसैन हमदानी के नाम",
          "label_en": "~900 letters in Ood-e-Hindi & Urdu-e-Mualla | Letter to Karamat Hussain Hamdani"
        }
      ]
    },
    {
      "id": "urd6-b4",
      "label_hi": "4. शाहबाज़ व मेहदी अफ़ादी",
      "label_en": "4. Shahbaz & Mehdi Afadi",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd6-b4a",
          "label_hi": "अब्दुल ग़फ़ूर शाहबाज़ (1860, बाढ़/पटना – 1908): भोपाल से बेटी सुग़रा के नाम ख़त",
          "label_en": "Abdul Ghafoor Shahbaz (1860, Barh/Patna – 1908): Letter from Bhopal to daughter Sughra"
        },
        {
          "id": "urd6-b4b",
          "label_hi": "मेहदी अफ़ादी (गोरखपुर, 1828–1921): दोस्त मक़बूल अहमद समदानी के नाम ख़त",
          "label_en": "Mehdi Afadi: Literary letter to friend Maqbool Ahmad Samdani"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd6-sec1",
    "order": 1,
    "heading_hi": "1. उर्दू ड्रामा निगारी और आग़ा हश्र कश्मीरी (प्रो. लुत्फ़ुर्रहमान)",
    "heading_en": "1. Urdu Drama Tradition & Agha Hashr Kashmiri (Prof. Lutfur Rahman)",
    "analogy_hi": "कहानी हम किताब में पढ़ते हैं, पर जब वही कहानी कलाकारों के अभिनय, संवाद और मंच (स्टेज) के ज़रिये आँखों के सामने जीवंत हो उठे, तो उसे **ड्रामा (नाटक)** कहते हैं। बिहार के मशहूर अदीब और पूर्व मंत्री **प्रो. लुत्फ़ुर्रहमान** ने इस पाठ में उर्दू ड्रामे के सफ़र और **\"उर्दू के शेक्सपियर\" आग़ा हश्र कश्मीरी** की कला का परिचय दिया है।",
    "analogy_en": "When a story leaves the page and comes alive on stage through acting and dialogue, it becomes **Drama**. Bihar scholar **Prof. Lutfur Rahman** traces Urdu theatre from *Inder Sabha* to its greatest master, **Agha Hashr Kashmiri**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उर्दू ड्रामा निगारी के प्रमुख पड़ाव व रचनाएँ (बोर्ड चार्ट)",
      "title_en": "Milestones of Urdu Drama (BSEB Reference Table)",
      "headers_hi": [
        "व्यक्तित्व / कृति",
        "भूमिका व विशेषता",
        "प्रमुख रचनाएँ"
      ],
      "headers_en": [
        "Figure / Work",
        "Role & Distinction",
        "Major Works"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रो. लुत्फ़ुर्रहमान",
            "जन्म 1941 (बनवारा/छपरा, बिहार); भागलपुर वि.वि. में उर्दू विभागाध्यक्ष व बिहार के शिक्षा मंत्री",
            "ताज़गी-ए-बर्ग-ए-नवा, बोसा-ए-नम, सनम आशना"
          ],
          "cells_en": [
            "Prof. Lutfur Rahman",
            "Born 1941 (Bihar); Prof. at Bhagalpur Univ. & former Bihar Minister",
            "Tazgi-e-Barg-e-Nawa, Bosa-e-Nam, Sanam Aashna"
          ]
        },
        {
          "cells_hi": [
            "अमानत लखनवी",
            "1853 में वाजिद अली शाह के दरबार में प्रथम उर्दू मंच-ड्रामा लिखा",
            "इंद्रसभा (اندر سبھا — 1853)"
          ],
          "cells_en": [
            "Amanat Lakhnavi",
            "Authored Urdu’s first stage play under Wajid Ali Shah (1853)",
            "Inder Sabha (1853)"
          ]
        },
        {
          "cells_hi": [
            "आग़ा हश्र कश्मीरी",
            "\"उर्दू ड्रामे का शेक्सपियर\" (जन्म 1879 वाराणसी); पारसी थिएटर के महानायक",
            "यहूदी की लड़की, रुस्तम-ओ-सोहराब, सफ़ेद ख़ून, असीर-ए-हिर्स"
          ],
          "cells_en": [
            "Agha Hashr Kashmiri",
            "Known as the \"Shakespeare of Urdu Drama\" (b. 1879 Varanasi)",
            "Yahudi Ki Ladki, Rustom-o-Sohrab, Safed Khoon"
          ]
        }
      ]
    },
    "concept_md_hi": "### ड्रामे का सबसे ज़रूरी तत्व क्या है?\n- **ड्रामा (ڈراما):** यूनानी शब्द से बना है जिसका अर्थ है \"करके दिखाना (अमल)\"। ड्रामे का सबसे लाज़िमी (अनिवार्य) तत्व **स्टेज (मंच)** और **मुकालमा (संवाद)** है।\n- **आग़ा हश्र कश्मीरी:** उन्होंने पारसी रंगमंच को गंभीर साहित्यिक भाषा, देशभक्ति और शेक्सपियर जैसी नाटकीय तीव्रता दी। *यहूदी की लड़की*, *रुस्तम-ओ-सोहराब* और *सफ़ेद ख़ून* उनके अमर नाटक हैं।\n- **प्रो. लुत्फ़ुर्रहमान का योगदान:** बिहार के छपरा (मामाघर बनवारा, दरभंगा/छपरा क्षेत्र) में 1941 में जन्मे लुत्फ़ुर्रहमान ने उर्दू आलोचना और शायरी दोनों में बड़ा योगदान दिया।",
    "concept_md_en": "### Essential Elements of Urdu Drama\n- **Core Element:** Derived from Greek meaning \"action\", drama’s indispensable element is the **Stage** along with crisp dialogue (*Mukaalma*).\n- **Agha Hashr Kashmiri:** Transformed Parsi theatre with literary polish and dramatic power; celebrated as the *Shakespeare of Urdu Drama* (*Yahudi Ki Ladki*, *Rustom-o-Sohrab*, *Safed Khoon*).",
    "exam_tip_hi": "100% गारंटीड ऑब्जेक्टिव: *\"ड्रामे की तकमील का लाज़िमी उन्सुर क्या है?\"* — **स्टेज (मंच)**! और *\"उर्दू का पहला ड्रामा कौन-सा है?\"* — **इंद्रसभा (अमानत लखनवी)**।",
    "exam_tip_en": "Guaranteed OMR hits: Indispensable element of drama = **Stage**; first Urdu drama = **Inder Sabha (Amanat Lakhnavi)**.",
    "glossary_terms": [
      {
        "term_hi": "लाज़िमी उन्सुर (لازمی عنصر)",
        "term_en": "Laazimi Unsur",
        "pronunciation_hi": "ला-ज़ि-मी उन्-सुर",
        "definition_hi": "अनिवार्य तत्व (ड्रामे का लाज़िमी उन्सुर स्टेज है)।",
        "definition_en": "Indispensable element (Stage for Drama)."
      },
      {
        "term_hi": "तकमील (تکمیل)",
        "term_en": "Takmeel",
        "pronunciation_hi": "तक्-मील",
        "definition_hi": "पूर्णता या पूरा होना।",
        "definition_en": "Completion / fulfillment."
      }
    ],
    "quick_check": {
      "q_hi": "आग़ा हश्र कश्मीरी को उर्दू अदब में किस उपाधि से जाना जाता है?",
      "q_en": "By what famous title is Agha Hashr Kashmiri known in Urdu literature?",
      "answer_hi": "**\"उर्दू ड्रामे का शेक्सपियर\"**।",
      "answer_en": "**\"Shakespeare of Urdu Drama\"**."
    }
  },
  {
    "id": "urd6-sec2",
    "order": 2,
    "heading_hi": "2. आर्यभट और तरेगना (बिहार का विश्वप्रसिद्ध खगोलीय गौरव)",
    "heading_en": "2. Aryabhatta & Taregna (Bihar’s World-Famous Astronomical Pride)",
    "analogy_hi": "जब 22 जुलाई 2009 को दुनिया भर के वैज्ञानिक नासा (NASA) से लेकर यूरोप तक सूर्यग्रहण देखने बिहार के पटना ज़िले के एक छोटे से क़स्बे **तरेगना** पहुँचे, तो पूरी दुनिया को याद आया कि 1,500 साल पहले महान गणितज्ञ **आर्यभट** ने यहीं बैठकर तारों की गणना (*तारे गिनना → तरेगना*) की थी!",
    "analogy_en": "When scientists worldwide converged on **Taregna** near Patna on 22 July 2009 for the century’s longest solar eclipse, the world remembered **Aryabhatta**, who calculated planetary orbits here 1,500 years ago (\"Tare Ginna\" -> Taregna).",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आर्यभट का खगोलीय सिद्धांत — पूर्ण सूर्यग्रहण (तरेगना, 22 जुलाई 2009)",
      "title_en": "Aryabhatta’s Eclipse Science — Total Solar Eclipse (Taregna, 22 July 2009)",
      "caption_hi": "जब चंद्रमा सूर्य और पृथ्वी के बीच आता है तो सूर्यग्रहण लगता है — राहु-केतु मिथक का वैज्ञानिक खंडन",
      "caption_en": "Scientific explanation of Solar Eclipse: Moon aligns between Sun and Earth",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "circle",
          "cx": 100,
          "cy": 95,
          "r": 46,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 100,
          "y": 98,
          "text_hi": "सूर्य (سورج)",
          "text_en": "Sun",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 146,
          "y1": 68,
          "x2": 315,
          "y2": 83,
          "stroke": "#D97706",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "line",
          "x1": 146,
          "y1": 122,
          "x2": 315,
          "y2": 107,
          "stroke": "#D97706",
          "strokeWidth": 1.5,
          "dashed": true
        },
        {
          "kind": "circle",
          "cx": 330,
          "cy": 95,
          "r": 18,
          "fill": "#E2E8F0",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 330,
          "y": 132,
          "text_hi": "चंद्रमा (چاند)",
          "text_en": "Moon",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "polygon",
          "points": "348,83 500,95 348,107",
          "fill": "#CBD5E1",
          "stroke": "#64748B",
          "strokeWidth": 1
        },
        {
          "kind": "circle",
          "cx": 525,
          "cy": 95,
          "r": 34,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 525,
          "y": 98,
          "text_hi": "पृथ्वी / तरेगना",
          "text_en": "Earth / Taregna",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 24,
          "text_hi": "आर्यभट (476 ई., कुसुमपुर/पटना) — 22 जुलाई 2009 को तरेगना में ऐतिहासिक सूर्यग्रहण",
          "text_en": "Aryabhatta (476 CE, Patna) — Historic Solar Eclipse at Taregna (22 July 2009)",
          "fill": "#0F766E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### \"आर्यभट और तरेगना\" — 100% बोर्ड तथ्य सूची\n- **जन्म:** **476 ई.** में बिहार के **खगौल / कुसुमपुर (पाटलिपुत्र / पटना)** में (गुप्त काल — भारतीय इतिहास का स्वर्ण युग)। वफ़ात: 564 ई. (88 वर्ष की आयु में)।\n- **महान वैज्ञानिक खोजें:** (1) दुनिया को **शून्य (0 / सिफ़र)** का प्रयोग दिया, (2) पाई का मान **3.1416** निकाला, (3) सबसे पहले सिद्ध किया कि **पृथ्वी गोल है और अपनी धुरी पर घूमती है**, जिससे दिन-रात होते हैं, (4) सूर्यग्रहण और चंद्रग्रहण का सही वैज्ञानिक कारण बताया।\n- **अमर ग्रंथ:** **आर्यभटीय** और **आर्य-सिद्धांत** (जिसमें गणित व खगोल के नियम हैं)।\n- **तरेगना (تریگنا):** पटना से लगभग **30 किमी दक्षिण** (मसौढ़ी के निकट) स्थित वह स्थान जहाँ आर्यभट की प्रयोगशाला (तजुर्बागाह) थी। **22 जुलाई 2009** को यहाँ 21वीं सदी का सबसे लंबा पूर्ण सूर्यग्रहण देखा गया।\n- **आधुनिक सम्मान:** भारत ने अपना पहला कृत्रिम उपग्रह (19 अप्रैल 1975) उन्हीं के नाम पर **\"आर्यभट\"** रखा।",
    "concept_md_en": "### \"Aryabhatta aur Taregna\" — Verified Board Facts\n- **Life:** Born **476 CE** at Kusumpur/Khagaul near Patna during the Gupta Golden Age; lived 88 years (died 564 CE).\n- **Discoveries:** Formalized Zero, calculated pi (~3.1416), proved Earth is spherical and rotates on its axis, and scientifically explained solar and lunar eclipses.\n- **Works:** *Aryabhatiya* and *Arya-Siddhanta*.\n- **Taregna Observatory:** Located ~30 km south of Patna; hosted global astronomers during the **22 July 2009** total solar eclipse. India’s first satellite (1975) was named *Aryabhatta*.",
    "exam_tip_hi": "BSEB के 4 सबसे ज़्यादा आने वाले OMR सवाल: (1) आर्यभट का जन्म = **476 ई.**, (2) किस काल से संबंध = **गुप्त काल**, (3) तजुर्बागाह (प्रयोगशाला) = **तरेगना**, (4) 21वीं सदी का बड़ा सूर्यग्रहण = **22 जुलाई 2009**।",
    "exam_tip_en": "Four top OMR hits: Born **476 CE**, **Gupta Era**, observatory at **Taregna**, total solar eclipse on **22 July 2009**.",
    "glossary_terms": [
      {
        "term_hi": "तजुर्बागाह (تجربہ گاہ)",
        "term_en": "Tajurbaagaah",
        "pronunciation_hi": "त-जुर्-बा-गाह",
        "definition_hi": "प्रयोगशाला या वेधशाला (आर्यभट की तजुर्बागाह तरेगना में थी)।",
        "definition_en": "Laboratory or astronomical observatory."
      },
      {
        "term_hi": "इल्म-ए-नजूम / फ़लकियात",
        "term_en": "Ilm-e-Falakiyat",
        "pronunciation_hi": "इल्-मे-फ़-ल-कि-यात",
        "definition_hi": "खगोल विज्ञान (ग्रहों-नक्षत्रों का अध्ययन)।",
        "definition_en": "Astronomy."
      }
    ],
    "quick_check": {
      "q_hi": "आर्यभट ने अपनी प्रसिद्ध पुस्तक \"आर्य-सिद्धांत\" और \"आर्यभटीय\" की रचना किस युग में की?",
      "q_en": "During which golden age of Indian history did Aryabhatta write his treatises?",
      "answer_hi": "**गुप्त काल (گپت عہد)** में (जन्म 476 ई., पटना)।",
      "answer_en": "During the **Gupta Era** (born 476 CE, Patna)."
    }
  },
  {
    "id": "urd6-sec3",
    "order": 3,
    "heading_hi": "3. उर्दू मकतूब निगारी (خُطوط): मिर्ज़ा ग़ालिब, अब्दुल ग़फ़ूर शाहबाज़ व मेहदी अफ़ादी",
    "heading_en": "3. Classical Urdu Letters (Maktoob Nigari): Ghalib, Shahbaz & Mehdi Afadi",
    "analogy_hi": "पुराने ज़माने में ख़त भारी-भरकम दरबारी अलक़ाब (उपाधियों) से भरे होते थे। **मिर्ज़ा ग़ालिब** ने इस पुरानी परंपरा को बदलकर **\"मुरसला को मुकालमा\"** बना दिया — यानी ख़त ऐसा लिखा मानो सामने बैठकर अपने दोस्त से मीठी बातचीत कर रहे हों!",
    "analogy_en": "Before **Mirza Ghalib**, Urdu letters were stiff and ceremonial. Ghalib revolutionized letter-writing by turning **Murasla (formal epistle) into Mukalma (warm, face-to-face conversation)**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "दरख़्शाँ-2 के तीनों मकतूब निगार (ख़त लेखक) — संपूर्ण बोर्ड तालिका",
      "title_en": "Three Master Letter-Writers in Darakhshan-2",
      "headers_hi": [
        "लेखक (مکتوب نگار)",
        "जन्म व वफ़ात",
        "दरख़्शाँ में शामिल ख़त (किसके नाम?)"
      ],
      "headers_en": [
        "Writer",
        "Lifespan & Place",
        "Prescribed Letter & Key Work"
      ],
      "rows": [
        {
          "cells_hi": [
            "मिर्ज़ा असदुल्लाह ख़ाँ ग़ालिब",
            "27 दिसं. 1797 (आगरा) – 15 फ़रवरी 1869 (दिल्ली)",
            "मौलवी करामत हुसैन हमदानी के नाम ख़त; ख़ुतूत के 2 संग्रह: ऊद-ए-हिंदी और उर्दू-ए-मुअल्ला (~900 ख़ुतूत)"
          ],
          "cells_en": [
            "Mirza Ghalib",
            "27 Dec 1797 (Agra) – 15 Feb 1869 (Delhi)",
            "Letter to Maulvi Karamat Hussain Hamdani; collections: Ood-e-Hindi & Urdu-e-Mualla (~900 letters)"
          ]
        },
        {
          "cells_hi": [
            "अब्दुल ग़फ़ूर शाहबाज़",
            "1860 (बाढ़, पटना, बिहार) – 1908 (भोपाल)",
            "भोपाल से अपनी बेटी सुग़रा (صغرا) के नाम ख़त (मजमूआ: मकातीब-ए-शाहबाज़); छोटी बेटी का नाम बुशरा था"
          ],
          "cells_en": [
            "Abdul Ghafoor Shahbaz",
            "1860 (Barh, Patna, Bihar) – 1908",
            "Warm paternal letter from Bhopal to elder daughter Sughra (younger daughter: Bushra)"
          ]
        },
        {
          "cells_hi": [
            "मेहदी अफ़ादी",
            "1828 (गोरखपुर, उ.प्र.) – 1921",
            "दोस्त मक़बूल अहमद समदानी के नाम अदबी ख़त; पत्नी: बेगम मेहदी (अज़ीमुन्निसा)"
          ],
          "cells_en": [
            "Mehdi Afadi",
            "1828 (Gorakhpur, UP) – 1921",
            "Literary letter to friend Maqbool Ahmad Samdani; renowned stylist"
          ]
        }
      ]
    },
    "concept_md_hi": "### मकतूब निगारी के 3 सुनहरे बोर्ड तथ्य\n1. **मिर्ज़ा ग़ालिब (مرزا غالب):** असली नाम असदुल्लाह ख़ाँ। शुरू में \"असद\" तख़ल्लुस रखते थे, बाद में \"ग़ालिब\" रखा। उन्होंने लगभग **900 उर्दू ख़ुतूत** लिखे, जो दो प्रसिद्ध किताबों — **ऊद-ए-हिंदी (عودِ ہندی)** और **उर्दू-ए-मुअल्ला (اردوئے معلیٰ)** — में संकलित हैं। उन्होंने अपने ख़तों में 1857 के हालात और दिल्ली की ज़िंदगी को जीवंत किया।\n2. **अब्दुल ग़फ़ूर शाहबाज़ (عبدالغفور شہباز):** बिहार के पटना ज़िले के **बाढ़ (سرہند / باڑھ)** में 1860 में पैदा हुए। उन्होंने भोपाल में रहते हुए अपनी बेटी **सुग़रा** को अत्यंत स्नेहभरा और शिक्षाप्रद ख़त लिखा, जिसमें छोटी बेटी **बुशरा** और पारिवारिक स्नेह का ज़िक्र है।\n3. **मेहदी अफ़ादी (مہدی افادی):** अपनी रंगीन, शायराना और दिलकश गद्य-शैली के लिए प्रसिद्ध हैं। दरख़्शाँ में उनका ख़त **मक़बूल अहमद समदानी** के नाम है।",
    "concept_md_en": "### Key Highlights of Maktoob Nigari\n1. **Mirza Ghalib:** Born Asadullah Khan (1797 Agra – 1869 Delhi); wrote ~900 lively Urdu letters collected in *Ood-e-Hindi* and *Urdu-e-Mualla*. Prescribed letter is addressed to **Maulvi Karamat Hussain Hamdani**.\n2. **Abdul Ghafoor Shahbaz:** Born in **Barh (Patna, Bihar)** in 1860; wrote an affectionate, instructive letter from Bhopal to his daughter **Sughra** (also mentioning younger daughter **Bushra**).\n3. **Mehdi Afadi:** Celebrated Urdu prose stylist whose prescribed letter is addressed to **Maqbool Ahmad Samdani**.",
    "exam_tip_hi": "याद रखें: ग़ालिब का ख़त = **करामत हुसैन हमदानी**; शाहबाज़ का ख़त = **बेटी सुग़रा** (भोपाल से); मेहदी अफ़ादी का ख़त = **मक़बूल अहमद समदानी**!",
    "exam_tip_en": "Exact addressees: Ghalib -> **Karamat Hussain Hamdani**; Shahbaz -> **daughter Sughra**; Mehdi Afadi -> **Maqbool Ahmad Samdani**.",
    "glossary_terms": [
      {
        "term_hi": "मकतूब (مکتوب)",
        "term_en": "Maktoob",
        "pronunciation_hi": "मक्-तूब",
        "definition_hi": "लिखा हुआ पत्र या ख़त (बहुवचन: मकातीब)।",
        "definition_en": "Letter or epistle (plural: Makaateeb)."
      },
      {
        "term_hi": "मुरसला को मुकालमा",
        "term_en": "Murasla to Mukalma",
        "pronunciation_hi": "मुर्-स-ला को मु-काल-मा",
        "definition_hi": "औपचारिक पत्र को सहज बातचीत जैसा जीवंत बना देना (ग़ालिब की देन)।",
        "definition_en": "Turning stiff correspondence into living conversation (Ghalib’s innovation)."
      }
    ],
    "quick_check": {
      "q_hi": "मिर्ज़ा ग़ालिब के ख़ुतूत के दोनों प्रसिद्ध मजमूओं के नाम क्या हैं?",
      "q_en": "Name the two celebrated collections of Mirza Ghalib’s Urdu letters.",
      "answer_hi": "**ऊद-ए-हिंदी (عودِ ہندی)** और **उर्दू-ए-मुअल्ला (اردوئے معلیٰ)**।",
      "answer_en": "**Ood-e-Hindi** and **Urdu-e-Mualla**."
    }
  },
  {
    "id": "urd6-sec4",
    "order": 4,
    "heading_hi": "4. बिहार का त्रिवेणी गौरव और पाठ-आधारित क़वायद",
    "heading_en": "4. Bihar’s Cultural Triad & Chapter Grammar Highlights",
    "analogy_hi": "देखिए इस अध्याय की ख़ूबसूरती — **प्रो. लुत्फ़ुर्रहमान** (छपरा/भागलपुर), **आर्यभट व तरेगना** (पटना), और **अब्दुल ग़फ़ूर शाहबाज़** (बाढ़, पटना) — तीनों बिहार की धरती से दुनिया को रोशनी देने वाले रत्न हैं!",
    "analogy_en": "Notice Bihar’s triple crown in this unit: **Prof. Lutfur Rahman**, **Aryabhatta at Taregna (Patna)**, and **Abdul Ghafoor Shahbaz (Barh, Patna)** all enriched world knowledge from Bihar.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अध्याय 6 के तीनों विषय — त्वरित पुनरावृत्ति प्रवाह",
      "title_en": "Chapter 6 Revision Map",
      "direction": "LR",
      "steps": [
        {
          "id": "c6a",
          "label_hi": "1. उर्दू ड्रामा",
          "label_en": "1. Urdu Drama",
          "detail_hi": "इंद्रसभा (1853) → आग़ा हश्र → स्टेज",
          "detail_en": "Inder Sabha -> Agha Hashr -> Stage",
          "accent": "emerald"
        },
        {
          "id": "c6b",
          "label_hi": "2. आर्यभट-तरेगना",
          "label_en": "2. Aryabhatta",
          "detail_hi": "476 ई. पटना · 0 · 22 जुलाई 2009",
          "detail_en": "476 CE Patna · Zero · 22 July 2009",
          "accent": "indigo"
        },
        {
          "id": "c6c",
          "label_hi": "3. मकतूब निगारी",
          "label_en": "3. Letters",
          "detail_hi": "ग़ालिब (~900) · शाहबाज़ (सुग़रा) · अफ़ादी",
          "detail_en": "Ghalib · Shahbaz (Sughra) · Afadi",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "c6a",
          "to": "c6b",
          "label_hi": "साहित्य से विज्ञान",
          "label_en": "Arts to Science"
        },
        {
          "from": "c6b",
          "to": "c6c",
          "label_hi": "संवाद कला",
          "label_en": "Epistolary Art"
        }
      ]
    },
    "concept_md_hi": "### क़वायद बिंदु (अध्याय 6)\n- **वाहिद-जमा:** ख़त (خط) → ख़ुतूत (خطوط) | मकतूब → मकातीब (مکاتیب) | उन्सुर (तत्व) → अनासिर (عناصر) | तजुर्बा → तजुर्बात।\n- **सिन्फ़ पहचान:** *उर्दू ड्रामा निगारी* = साहित्यिक मज़मून | *आर्यभट और तरेगना* = साइंसी/तारीख़ी मज़मून | *ग़ालिब व शाहबाज़* = मकतूब (ख़त)।",
    "concept_md_en": "### Grammar Checkpoints\n- **Plurals:** Khat -> Khutoot; Maktoob -> Makaateeb; Unsur -> Anaasir; Tajurba -> Tajurbaat.\n- **Genres:** Drama essay, historical-scientific essay, and classical epistles (*Makaateeb*).",
    "exam_tip_hi": "**\"ख़त\" की जमा \"ख़ुतूत\"** और **\"मकतूब\" की जमा \"मकातीब\"** हर साल बोर्ड क़वायद में पूछी जाती हैं!",
    "exam_tip_en": "Remember **Khat -> Khutoot** and **Maktoob -> Makaateeb** for grammar OMR!",
    "glossary_terms": [
      {
        "term_hi": "मकातीब (مکاتیب)",
        "term_en": "Makaateeb",
        "pronunciation_hi": "म-का-तीब",
        "definition_hi": "पत्रों का संग्रह (\"मकतूब\" का बहुवचन)।",
        "definition_en": "Collected letters (plural of Maktoob)."
      },
      {
        "term_hi": "सूर्यग्रहण / सूरज ग्रहण",
        "term_en": "Solar Eclipse",
        "pronunciation_hi": "सू-रज ग्र-हण",
        "definition_hi": "चंद्रमा का सूर्य और पृथ्वी के बीच आ जाना।",
        "definition_en": "Astronomical alignment obscuring the sun."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू शब्द \"ख़त (خط)\" और \"उन्सुर (عنصر)\" की सही जमा क्या है?",
      "q_en": "What are the Urdu plurals of \"Khat\" and \"Unsur\"?",
      "answer_hi": "ख़त → **ख़ुतूत (خطوط)** | उन्सुर → **अनासिर (عناصر)**।",
      "answer_en": "Khat -> **Khutoot** | Unsur -> **Anaasir**."
    }
  },
  {
    "id": "urd6-sec5-translation",
    "order": 5,
    "heading_hi": "5. तीनों पाठों के प्रमुख अंशों का उर्दू → सरल हिंदी अनुवाद व शब्दार्थ",
    "heading_en": "5. Key Excerpts of Drama, Aryabhatta & Letters — Bilingual Translation",
    "analogy_hi": "नीचे उर्दू ड्रामा, आर्यभट-तरेगना और ग़ालिब-शाहबाज़ के ख़तों के मुख्य उर्दू उद्धरणों का सरल हिंदी व अंग्रेज़ी अनुवाद दिया गया है।",
    "analogy_en": "Read the key Urdu lines across all three sub-chapters with their clear bilingual meanings below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 6 — प्रमुख उर्दू अंश व सरल हिंदी अनुवाद",
      "title_en": "Chapter 6 — Bilingual Excerpt Translation Table",
      "caption_hi": "ड्रामा, आर्यभट और मकतूब निगारी की प्रमुख पंक्तियाँ",
      "caption_en": "Core passages from Drama, Aryabhatta, and Maktoob Nigari",
      "headers_hi": [
        "पाठ",
        "मूल उर्दू अंश (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Unit",
        "Original Urdu Line",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "उर्दू ड्रामा",
            "ڈرامے کی تکمیل کا سب سے لازمی عنصر اسٹیج ہے۔",
            "ड्रामे (नाटक) की पूर्णता का सबसे अनिवार्य तत्व स्टेज (मंच) है।"
          ],
          "cells_en": [
            "Urdu Drama",
            "ڈرامے کی تکمیل کا سب سے لازمی عنصر اسٹیج ہے۔",
            "The single most indispensable element for completing a drama is the stage."
          ]
        },
        {
          "cells_hi": [
            "आर्यभट व तरेगना",
            "آریہ بھٹ نے دنیا کو صفر کا تصور دیا اور ثابت کیا کہ زمین اپنے محور پر گھومتی ہے۔",
            "आर्यभट ने दुनिया को शून्य (सिफ़र) की संकल्पना दी और सिद्ध किया कि पृथ्वी अपनी धुरी पर घूमती है।"
          ],
          "cells_en": [
            "Aryabhatta",
            "آریہ بھٹ نے دنیا کو صفر کا تصور دیا اور ثابت کیا کہ زمین اپنے محور پر گھومتی ہے۔",
            "Aryabhatta gave the world the concept of Zero and proved that Earth rotates on its axis."
          ]
        },
        {
          "cells_hi": [
            "तरेगना 2009",
            "22 جولائی 2009 کو تریگنا میں اکیسویں صدی کا سب سے بڑا مکمل سورج گرہن دیکھا گیا۔",
            "22 जुलाई 2009 को तरेगना में 21वीं सदी का सबसे बड़ा पूर्ण सूर्यग्रहण देखा गया।"
          ],
          "cells_en": [
            "Taregna 2009",
            "22 جولائی 2009 کو تریگنا میں اکیسویں صدی کا سب سے بڑا مکمل سورج گرہن دیکھا گیا۔",
            "On 22 July 2009, the longest total solar eclipse of the 21st century was observed at Taregna."
          ]
        },
        {
          "cells_hi": [
            "मकतूब-ए-ग़ालिब",
            "غالب نے اردو مکتوب نگاری میں مراسلہ کو مکالمہ بنا دیا۔",
            "मिर्ज़ा ग़ालिब ने उर्दू मकतूब निगारी में औपचारिक पत्र (मुरसला) को सजीव संवाद (मुकालमा) बना दिया।"
          ],
          "cells_en": [
            "Ghalib’s Letters",
            "غالب نے اردو مکتوب نگاری میں مراسلہ کو مکالمہ بنا دیا۔",
            "Ghalib transformed formal Urdu letter-writing into living conversation."
          ]
        },
        {
          "cells_hi": [
            "मकतूब-ए-शाहबाज़",
            "عبدالغفور شہباز نے بھوپال سے اپنی بیٹی صغرا کو محبت اور نصیحت بھرا خط لکھا۔",
            "अब्दुल ग़फ़ूर शाहबाज़ ने भोपाल से अपनी बेटी सुग़रा को स्नेह और अच्छी सीख से भरा ख़त लिखा।"
          ],
          "cells_en": [
            "Shahbaz’s Letter",
            "عبدالغفور شہباز نے بھوپال سے اپنی بیٹی صغرا کو محبت اور نصیحت بھرا خط لکھا۔",
            "Abdul Ghafoor Shahbaz wrote a warm, instructive letter from Bhopal to his daughter Sughra."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **सिफ़र (صفر):** शून्य (Zero)।\n- **मेहवर (محور):** धुरी या अक्ष (Axis)।\n- **सदी (صدی):** शताब्दी (100 वर्ष)।\n- **मुकम्मल (مکمل):** पूर्ण (जैसे मुकम्मल सूरज ग्रहण)।\n- **नसीहत (نصیحت):** हितकारी उपदेश या सीख।",
    "concept_md_en": "### Essential Vocabulary\n- **Sifar (صفر):** Zero.\n- **Mehwar (محور):** Axis.\n- **Sadi (صدی):** Century.\n- **Mukammal (مکمل):** Complete / total.\n- **Naseehat (نصیحت):** Sound paternal advice.",
    "exam_tip_hi": "**\"सिफ़र\" (शून्य)** और **\"मेहवर\" (धुरी)** — इन दोनों वैज्ञानिक उर्दू शब्दों को आर्यभट वाले प्रश्न में ज़रूर लिखें।",
    "exam_tip_en": "Use **Sifar (zero)** and **Mehwar (axis)** in Aryabhatta answers for instant academic polish.",
    "glossary_terms": [
      {
        "term_hi": "सिफ़र (صفر)",
        "term_en": "Sifar",
        "pronunciation_hi": "सि-फ़र",
        "definition_hi": "शून्य (0), जिसकी वैज्ञानिक उपयोगिता आर्यभट ने सिद्ध की।",
        "definition_en": "Zero."
      },
      {
        "term_hi": "मेहवर (محور)",
        "term_en": "Mehwar",
        "pronunciation_hi": "मेह्-वर",
        "definition_hi": "धुरी या अक्ष जिस पर पृथ्वी घूमती है।",
        "definition_en": "Axis of rotation."
      }
    ],
    "quick_check": {
      "q_hi": "अब्दुल ग़फ़ूर शाहबाज़ ने अपनी बेटी सुग़रा को ख़त किस शहर से लिखा था?",
      "q_en": "From which city did Abdul Ghafoor Shahbaz write his letter to Sughra?",
      "answer_hi": "**भोपाल (بھوپال)** से।",
      "answer_en": "From **Bhopal**."
    }
  },
  {
    "id": "urd6-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "इन तीनों पाठों से BSEB कक्षा 10 उर्दू पेपर में हर साल कम से कम 8–10 अंक के प्रश्न आते हैं। नीचे सभी पाठ्यपुस्तक सवालों के प्रामाणिक जवाब दिए गए हैं।",
    "analogy_en": "These three units routinely contribute 8–10 marks in BSEB Class 10 Urdu. Review every verified answer below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ड्रामा, आर्यभट-तरेगना व मकतूब — संपूर्ण अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Chapter 6 — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "मुख़्तसर तरीन व मुख़्तसर सवालात के प्रामाणिक बोर्ड उत्तर",
      "caption_en": "Verified board answers across all three textbook units",
      "headers_hi": [
        "पाठ व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Unit & Type",
        "Textbook Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "ड्रामा — VS 1",
            "लुत्फ़ुर्रहमान की पैदाइश कब और कहाँ हुई?",
            "1941 ई. में बनवारा (छपरा/दरभंगा क्षेत्र, बिहार) में।"
          ],
          "cells_en": [
            "Drama — VS 1",
            "When and where was Lutfur Rahman born?",
            "In 1941 in Bihar (Banwara, Chhapra/Darbhanga region)."
          ]
        },
        {
          "cells_hi": [
            "ड्रामा — VS 2",
            "ड्रामे की तकमील का लाज़िमी उन्सुर क्या है?",
            "स्टेज (मंच)।"
          ],
          "cells_en": [
            "Drama — VS 2",
            "Indispensable element of Drama?",
            "The Stage."
          ]
        },
        {
          "cells_hi": [
            "ड्रामा — VS 3",
            "आग़ा हश्र के दो मशहूर ड्रामों के नाम लिखें।",
            "यहूदी की लड़की और रुस्तम-ओ-सोहराब (तथा सफ़ेद ख़ून)।"
          ],
          "cells_en": [
            "Drama — VS 3",
            "Name two plays by Agha Hashr.",
            "Yahudi Ki Ladki and Rustom-o-Sohrab (also Safed Khoon)."
          ]
        },
        {
          "cells_hi": [
            "आर्यभट — VS 1",
            "आर्यभट की पैदाइश कब और कहाँ हुई?",
            "476 ई. में बिहार के खगौल/कुसुमपुर (पटना) में (गुप्त काल)।"
          ],
          "cells_en": [
            "Aryabhatta — VS 1",
            "When and where was Aryabhatta born?",
            "476 CE at Khagaul/Kusumpur (Patna, Bihar) in the Gupta Age."
          ]
        },
        {
          "cells_hi": [
            "आर्यभट — VS 2",
            "आर्यभट ने अपनी तजुर्बागाह (प्रयोगशाला) कहाँ क़ायम की?",
            "तरेगना (पटना से 30 किमी दक्षिण, मसौढ़ी के पास) में।"
          ],
          "cells_en": [
            "Aryabhatta — VS 2",
            "Where did Aryabhatta set up his observatory?",
            "At Taregna, about 30 km south of Patna."
          ]
        },
        {
          "cells_hi": [
            "ग़ालिब — VS 1",
            "ग़ालिब के ख़ुतूत के दोनों मजमूओं के नाम लिखें।",
            "ऊद-ए-हिंदी और उर्दू-ए-मुअल्ला (कुल लगभग 900 ख़ुतूत)।"
          ],
          "cells_en": [
            "Ghalib — VS 1",
            "Name both collections of Ghalib’s letters.",
            "Ood-e-Hindi and Urdu-e-Mualla (~900 letters)."
          ]
        },
        {
          "cells_hi": [
            "शाहबाज़ — VS 1",
            "शाहबाज़ ने अपनी किस बेटी के नाम ख़त लिखा और छोटी बेटी का नाम क्या था?",
            "बड़ी बेटी सुग़रा के नाम ख़त लिखा; छोटी बेटी का नाम बुशरा था।"
          ],
          "cells_en": [
            "Shahbaz — VS 1",
            "To which daughter did Shahbaz write? Younger daughter’s name?",
            "Wrote to elder daughter Sughra; younger daughter was Bushra."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख 2-अंकीय व 5-अंकीय बोर्ड प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2023):** *ग़ालिब ने उर्दू मकतूब निगारी में क्या इंक़लाब (क्रांति) लाया?*\n   - **उत्तर:** मिर्ज़ा ग़ालिब ने भारी-भरकम अलक़ाब और बनावटी भाषा को छोड़कर सरल, सजीव और हास्य-विनोद से भरी बोलचाल की भाषा अपनाई — उन्होंने **\"मुरसला को मुकालमा\"** बना दिया।\n2. **प्रश्न (2M — BSEB 2024):** *तरेगना का नाम तरेगना कैसे पड़ा और 2009 में यह दुनिया भर में क्यों मशहूर हुआ?*\n   - **उत्तर:** आर्यभट यहाँ बैठकर तारों की गणना (*तारे गिनना*) करते थे, जिससे इस स्थान का नाम **तरेगना** पड़ा। **22 जुलाई 2009** को यहाँ 21वीं सदी का सबसे बड़ा पूर्ण सूर्यग्रहण देखने दुनिया भर के वैज्ञानिक आए।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *आर्यभट के वैज्ञानिक योगदान और तरेगना के महत्व पर एक निबंध लिखें।*\n   - **उत्तर:** गुप्त काल में 476 ई. में बिहार के पटना (खगौल/कुसुमपुर) में जन्मे आर्यभट महान गणितज्ञ और खगोलशास्त्री थे। उन्होंने अपनी वेधशाला (तजुर्बागाह) पटना से 30 किमी दक्षिण **तरेगना** में बनाई। अपने ग्रंथ *आर्यभटीय* और *आर्य-सिद्धांत* में उन्होंने शून्य (सिफ़र), पाई (3.1416), पृथ्वी के गोल होने व अपनी धुरी पर घूमने तथा सूर्य-चंद्र ग्रहण का सटीक वैज्ञानिक कारण सिद्ध किया। 22 जुलाई 2009 के पूर्ण सूर्यग्रहण ने तरेगना को पुनः विश्व मानचित्र पर ला दिया और भारत ने अपने पहले उपग्रह का नाम *आर्यभट* रखकर उन्हें अमर सम्मान दिया।",
    "concept_md_en": "### Key 2M & 5M Board Model Answers\n1. **Q (2M — BSEB 2023):** *How did Mirza Ghalib revolutionize Urdu letter-writing?*\n   - **Ans:** Abandoning stiff titles and ornate phrasing, Ghalib wrote in lively, witty conversational Urdu, turning formal epistles (*Murasla*) into vivid dialogue (*Mukalma*).\n2. **Q (2M — BSEB 2024):** *Why is Taregna famous historically and in 2009?*\n   - **Ans:** Named after Aryabhatta’s star-counting (*Tare Ginna*), Taregna housed his observatory and drew global scientists during the longest total solar eclipse of the 21st century on **22 July 2009**.\n3. **Q (5M — BSEB 2022, 2024):** *Write a detailed note on Aryabhatta’s scientific legacy and Taregna.*\n   - **Ans:** Born in 476 CE near Patna during the Gupta Age, Aryabhatta established his observatory at Taregna and authored *Aryabhatiya* and *Arya-Siddhanta*. He pioneered Zero, calculated pi (3.1416), proved Earth’s axial rotation, and scientifically explained eclipses. Honored via India’s first satellite *Aryabhatta* (1975), his observatory at Taregna regained world attention on 22 July 2009.",
    "exam_tip_hi": "अब्दुल ग़फ़ूर शाहबाज़ **बाढ़ (पटना)** में 1860 में पैदा हुए थे और ग़ालिब का पहला तख़ल्लुस **\"असद\"** था — दोनों शानदार OMR पॉइंट हैं!",
    "exam_tip_en": "Extra OMR facts: Shahbaz was born in **Barh (Patna, 1860)**, and Ghalib’s early pen name was **Asad**.",
    "glossary_terms": [
      {
        "term_hi": "इंक़लाब (انقلاب)",
        "term_en": "Inqilaab",
        "pronunciation_hi": "इन्-क़-लाब",
        "definition_hi": "बड़ा परिवर्तन या क्रांतिकारी बदलाव।",
        "definition_en": "Revolution or transformative shift."
      },
      {
        "term_hi": "मसनूई सैयारा (مصنوعی سیارہ)",
        "term_en": "Artificial Satellite",
        "pronunciation_hi": "मस्-नू-ई सै-या-रा",
        "definition_hi": "कृत्रिम उपग्रह (भारत का पहला उपग्रह \"आर्यभट\")।",
        "definition_en": "Artificial satellite (India’s first: Aryabhatta, 1975)."
      }
    ],
    "quick_check": {
      "q_hi": "भारत के प्रथम कृत्रिम उपग्रह (1975) का नाम किस महान बिहारी वैज्ञानिक पर रखा गया?",
      "q_en": "After which great Bihar-born scientist was India’s first satellite (1975) named?",
      "answer_hi": "**आर्यभट (آریہ بھٹ)** के नाम पर।",
      "answer_en": "**Aryabhatta**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "ड्रामा व लुत्फ़ुर्रहमान",
      "fact_hi": "प्रो. लुत्फ़ुर्रहमान (1941, बिहार); पहला उर्दू ड्रामा: इंद्रसभा (1853); उर्दू का शेक्सपियर: आग़ा हश्र; लाज़िमी उन्सुर: स्टेज।",
      "fact_en": "Lutfur Rahman (1941); first play Inder Sabha (1853); Agha Hashr; Stage essential."
    },
    {
      "tag": "आर्यभट व तरेगना",
      "fact_hi": "जन्म 476 ई. (पटना, गुप्त काल); तजुर्बागाह: तरेगना; ग्रंथ: आर्यभटीय व आर्य-सिद्धांत; 22 जुलाई 2009 पूर्ण सूर्यग्रहण।",
      "fact_en": "Aryabhatta (476 CE, Patna); Taregna observatory; 22 July 2009 total solar eclipse."
    },
    {
      "tag": "मिर्ज़ा ग़ालिब",
      "fact_hi": "1797 (आगरा) – 1869 (दिल्ली); ~900 ख़ुतूत (ऊद-ए-हिंदी, उर्दू-ए-मुअल्ला); ख़त: करामत हुसैन हमदानी।",
      "fact_en": "Ghalib (1797–1869); ~900 letters in Ood-e-Hindi & Urdu-e-Mualla."
    },
    {
      "tag": "शाहबाज़ व अफ़ादी",
      "fact_hi": "अब्दुल ग़फ़ूर शाहबाज़ (1860, बाढ़) ने भोपाल से बेटी सुग़रा को ख़त लिखा; मेहदी अफ़ादी ने मक़बूल अहमद समदानी को।",
      "fact_en": "Shahbaz (1860, Barh) wrote to daughter Sughra; Mehdi Afadi to Maqbool Ahmad Samdani."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "शाहबाज़ की बड़ी बेटी सुग़रा और छोटी बेटी बुशरा के नाम उलट देना।",
      "mistake_en": "Swapping Shahbaz’s daughters Sughra and Bushra.",
      "fix_hi": "ख़त बड़ी बेटी **सुग़रा** के नाम है और उसमें छोटी बेटी **बुशरा** का ज़िक्र है।",
      "fix_en": "Letter is addressed to elder daughter **Sughra**; younger daughter is **Bushra**."
    },
    {
      "mistake_hi": "22 जुलाई 2009 के सूर्यग्रहण का वर्ष 2008 या 2010 लिख देना।",
      "mistake_en": "Miswriting the year of Taregna’s solar eclipse.",
      "fix_hi": "सटीक तिथि याद रखें: **22 जुलाई 2009** (जबकि दीमापुर बाल विज्ञान कांग्रेस 2008 में हुई थी)।",
      "fix_en": "Taregna eclipse = **22 July 2009** (Dimapur Science Congress = 2008)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "आर्यभट के वैज्ञानिक आविष्कार और तरेगना (2009)",
      "topic_en": "Aryabhatta’s Discoveries & Taregna",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "ग़ालिब के ख़ुतूत व आग़ा हश्र की ड्रामा निगारी",
      "topic_en": "Ghalib’s Letters & Agha Hashr’s Drama",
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
  'bseb-10-mil-ur-ch6',
  3,
  'छात्र उर्दू ड्रामा परंपरा व आग़ा हश्र, आर्यभट के खगोलीय आविष्कार व तरेगना, तथा ग़ालिब, शाहबाज़ और मेहदी अफ़ादी की मकतूब निगारी का संपूर्ण ज्ञान अर्जित करेंगे।',
  'Students will master Urdu drama history, Aryabhatta’s astronomy at Taregna, and classical Urdu letter-writing by Ghalib, Shahbaz, and Mehdi Afadi.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "उर्दू ड्रामा निगारी और आग़ा हश्र (लुत्फ़ुर्रहमान)",
    "phase_en": "Urdu Drama & Agha Hashr Kashmiri",
    "teacher_action_hi": "कहानी और नाटक के अंतर को कक्षा के दो छात्रों के छोटे संवाद से दिखाएँ। इंद्रसभा (1853), आग़ा हश्र कश्मीरी और प्रो. लुत्फ़ुर्रहमान की रचनाएँ बोर्ड पर लिखवाएँ।",
    "teacher_action_en": "Demonstrate drama via a 1-minute student dialogue; map Inder Sabha, Agha Hashr, and Lutfur Rahman on the board.",
    "student_check_hi": "पूछें: \"ड्रामे का लाज़िमी उन्सुर क्या है?\" (स्टेज) और \"आग़ा हश्र के 2 ड्रामे?\"",
    "student_check_en": "Ask: Essential element of drama? (Stage). Two plays of Agha Hashr?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आर्यभट और तरेगना — बिहार का वैज्ञानिक गौरव",
    "phase_en": "Aryabhatta & Taregna — Astronomy Lesson",
    "teacher_action_hi": "ब्लैकबोर्ड पर सूर्य-चंद्रमा-पृथ्वी का चित्र बनाकर सूर्यग्रहण समझाएँ। 476 ई., गुप्त काल, शून्य, 3.1416 और 22 जुलाई 2009 तरेगना ग्रहण के तथ्य स्पष्ट करें।",
    "teacher_action_en": "Draw the Sun-Moon-Earth eclipse diagram on the board and review Aryabhatta’s discoveries and the 2009 Taregna eclipse.",
    "student_check_hi": "छात्रों से पूछें: \"आर्यभट की तजुर्बागाह कहाँ थी?\" (तरेगना) और \"उनके 2 ग्रंथ?\"",
    "student_check_en": "Verify students know Taregna and Aryabhatta’s treatises."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मकतूब निगारी — ग़ालिब, शाहबाज़ व मेहदी अफ़ादी",
    "phase_en": "Classical Urdu Letters — Ghalib, Shahbaz & Afadi",
    "teacher_action_hi": "ग़ालिब के \"मुरसला को मुकालमा\" सिद्धांत को उनके एक छोटे ख़त के उदाहरण से समझाएँ। तीनों लेखकों व उनके ख़तों के प्राप्तकर्ताओं की तालिका बनवाएँ।",
    "teacher_action_en": "Explain Ghalib’s conversational letter style and build the addressee chart for Ghalib, Shahbaz, and Mehdi Afadi.",
    "student_check_hi": "मौखिक मिलान कराएँ: करामत हुसैन, सुग़रा और मक़बूल अहमद समदानी को किसने ख़त लिखा?",
    "student_check_en": "Oral match: Who wrote to Karamat Hussain, Sughra, and Maqbool Ahmad Samdani?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड बॉक्स: ड्रामा, आर्यभट और मकतूब निगारी",
    "heading_en": "Blackboard Box: Drama, Astronomy & Letters",
    "points_hi": [
      "ड्रामा: लाज़िमी उन्सुर = स्टेज | पहला ड्रामा = इंद्रसभा (1853) | आग़ा हश्र = उर्दू के शेक्सपियर",
      "आर्यभट: 476 ई. पटना (गुप्त काल) | शून्य (0), पाई (3.1416), पृथ्वी-घूर्णन | तरेगना: 22 जुलाई 2009 सूर्यग्रहण",
      "ग़ालिब (1797–1869): ऊद-ए-हिंदी व उर्दू-ए-मुअल्ला (~900 ख़ुतूत) | ख़त: करामत हुसैन हमदानी",
      "शाहबाज़ (1860, बाढ़): भोपाल से बेटी सुग़रा के नाम | मेहदी अफ़ादी: मक़बूल अहमद समदानी के नाम"
    ],
    "points_en": [
      "Drama: Essential = Stage | Inder Sabha (1853) | Agha Hashr = Urdu Shakespeare",
      "Aryabhatta: 476 CE Patna | Zero, pi, rotation | Taregna: 22 July 2009 eclipse",
      "Ghalib (1797–1869): Ood-e-Hindi & Urdu-e-Mualla (~900 letters)",
      "Shahbaz (Barh, 1860) -> Sughra | Mehdi Afadi -> Maqbool Ahmad Samdani"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "ख़त किसके नाम? (मकतूब मिलान रिले — 5 मिनट)",
    "title_en": "Who Wrote to Whom? (5-Min Letter Relay)",
    "materials_hi": "ब्लैकबोर्ड पर 3 लेखक और 3 प्राप्तकर्ता",
    "materials_en": "Chalkboard with 3 writers and 3 recipients",
    "steps_hi": "छात्र जोड़े में बैठकर ग़ालिब, शाहबाज़ और मेहदी अफ़ादी के ख़तों के प्राप्तकर्ता, शहर और एक-एक विशेषता बोर्ड पर मिलाएँ।",
    "steps_en": "Student pairs match each letter-writer with their recipient, city, and hallmark style."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "आर्यभट की 4 खोजें और ग़ालिब-शाहबाज़-अफ़ादी के ख़तों की तालिका कॉपी में लिखें।",
    "task_en": "List 4 discoveries of Aryabhatta and the 3-writer letter chart."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी 7 मुख़्तसर तरीन और 2 मुख़्तसर प्रश्न हल करें।",
    "task_en": "Complete all 7 very-short and 2 short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "ग़ालिब की सहज शैली में अपने मित्र को बिहार के ऐतिहासिक स्थान तरेगना के बारे में 10 पंक्तियों का ख़त लिखें।",
    "task_en": "Write a 10-line friendly letter about Taregna in Ghalib’s natural conversational style."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि पृथ्वी के घूमने की खोज सबसे पहले यूरोप में हुई थी।",
    "misconception_en": "Assuming Earth’s rotation was discovered solely in Europe.",
    "correction_hi": "स्पष्ट करें कि बिहार के महान वैज्ञानिक **आर्यभट (476 ई.)** ने यूरोप से सैकड़ों वर्ष पहले पृथ्वी के धुरी पर घूमने और ग्रहण का वैज्ञानिक कारण सिद्ध कर दिया था।",
    "correction_en": "Clarify that Aryabhatta proved Earth’s axial rotation and eclipse mechanics over a millennium before modern Europe."
  },
  {
    "misconception_hi": "ग़ालिब के ख़ुतूत के मजमूए और शेरी दीवान को एक मान लेना।",
    "misconception_en": "Confusing Ghalib’s letter collections with his poetry Diwan.",
    "correction_hi": "दीवान-ए-ग़ालिब उनकी शायरी है, जबकि **ऊद-ए-हिंदी** और **उर्दू-ए-मुअल्ला** उनके उर्दू ख़ुतूत के संग्रह हैं।",
    "correction_en": "Diwan-e-Ghalib is his poetry; *Ood-e-Hindi* and *Urdu-e-Mualla* are his letter collections."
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
    '10000012-0006-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'आर्यभट व तरेगना फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'आर्यभट का जन्म, काल, तजुर्बागाह और 2009 सूर्यग्रहण की तिथि याद करें।',
    'Recall Aryabhatta’s birth, era, observatory, and 2009 eclipse date.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "آریہ بھٹ اور تریگنا — जन्म-वर्ष, काल, प्रयोगशाला (तजुर्बागाह), ग्रंथ और सूर्यग्रहण तिथि बताएँ।",
  "front_en": "Aryabhatta & Taregna — Birth year, era, observatory, treatise, and eclipse date.",
  "back_hi": "जन्म: 476 ई. (पटना, गुप्त काल) · तजुर्बागाह: तरेगना (पटना से 30 किमी दक्षिण) · ग्रंथ: आर्यभटीय व आर्य-सिद्धांत · पूर्ण सूर्यग्रहण: 22 जुलाई 2009।",
  "back_en": "476 CE (Patna, Gupta Era) · Observatory: Taregna · Books: Aryabhatiya, Arya-Siddhanta · Eclipse: 22 July 2009.",
  "pronunciation_hi": "आ-र्य-भट · त-रे-ग-ना · त-जुर्-बा-गाह",
  "mnemonic_hi": "476 ई. पटना में आर्यभट → तरेगना में तारे गिने → 22 जुलाई 2009 सूर्यग्रहण!",
  "mnemonic_en": "476 CE Patna -> Taregna star-counting -> 22 July 2009 eclipse!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'मकतूब निगारी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'ग़ालिब, शाहबाज़ और मेहदी अफ़ादी के ख़तों के प्राप्तकर्ता याद करें।',
    'Recall the recipients of letters by Ghalib, Shahbaz, and Mehdi Afadi.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "غالب · عبدالغفور شہباز · مہدی افادی — दरख़्शाँ में किसने किसे ख़त लिखा?",
  "front_en": "Ghalib · Shahbaz · Mehdi Afadi — Who addressed whom in Darakhshan-2?",
  "back_hi": "ग़ालिब → मौलवी करामत हुसैन हमदानी · शाहबाज़ (भोपाल से) → बेटी सुग़रा · मेहदी अफ़ादी → मक़बूल अहमद समदानी।",
  "back_en": "Ghalib -> Maulvi Karamat Hussain Hamdani · Shahbaz -> Daughter Sughra · Mehdi Afadi -> Maqbool Ahmad Samdani.",
  "pronunciation_hi": "म-क़-तूब नि-गा-री · ऊ-दे-हिं-दी · उ-र्दू-ए-मु-अ-ल्ला",
  "mnemonic_hi": "ग़ालिब → करामत | शाहबाज़ → सुग़रा | अफ़ादी → समदानी!",
  "mnemonic_en": "Ghalib -> Karamat | Shahbaz -> Sughra | Afadi -> Samdani!"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'अध्याय 6 मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each name or book in Column A with its exact description in Column B:',
    NULL, NULL,
    'ड्रामा, आर्यभट और मकतूब निगारी के तथ्यों को सही जोड़ें।', 'Connect each item to its authentic literary or scientific fact.',
    'आग़ा हश्र = उर्दू के शेक्सपियर, तरेगना = आर्यभट की तजुर्बागाह, ऊद-ए-हिंदी = ग़ालिब के ख़ुतूत, सुग़रा = शाहबाज़ की बेटी।', 'All four items match their exact chapter references.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match figures and works accurately",
  "pairs": [
    {
      "id": "u6-m1",
      "left_hi": "आग़ा हश्र कश्मीरी",
      "left_en": "Agha Hashr Kashmiri",
      "right_hi": "उर्दू ड्रामे के शेक्सपियर (यहूदी की लड़की)",
      "right_en": "Shakespeare of Urdu Drama"
    },
    {
      "id": "u6-m2",
      "left_hi": "तरेगना (تریگنا)",
      "left_en": "Taregna",
      "right_hi": "आर्यभट की वेधशाला व 2009 सूर्यग्रहण",
      "right_en": "Aryabhatta’s observatory & 2009 eclipse"
    },
    {
      "id": "u6-m3",
      "left_hi": "ऊद-ए-हिंदी व उर्दू-ए-मुअल्ला",
      "left_en": "Ood-e-Hindi & Urdu-e-Mualla",
      "right_hi": "मिर्ज़ा ग़ालिब के ख़ुतूत के मजमूए",
      "right_en": "Mirza Ghalib’s letter collections"
    },
    {
      "id": "u6-m4",
      "left_hi": "सुग़रा (صغرا)",
      "left_en": "Sughra",
      "right_hi": "अब्दुल ग़फ़ूर शाहबाज़ की बड़ी बेटी",
      "right_en": "Elder daughter of Shahbaz"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "ड्रामे की तकमील का लाज़िमी उन्सुर स्टेज है"',
    'Assemble the core fact about Urdu Drama:',
    NULL, NULL,
    '"ड्रामे की" से शुरू करें और "स्टेज है" पर समाप्त करें।', 'Begin with "ड्रामे की" and finish with "स्टेज है".',
    'सही वाक्य: "ड्रामे की तकमील का लाज़िमी उन्सुर स्टेज है"।', 'Correct sentence: "ड्रामे की तकमील का लाज़िमी उन्सुर स्टेज है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "उर्दू ड्रामे के अनिवार्य तत्व पर वाक्य बनाएँ",
  "prompt_en": "Build the core Urdu drama sentence",
  "grammar_formula": "ड्रामे की तकमील का + लाज़िमी उन्सुर + स्टेज है",
  "tokens": [
    "ड्रामे",
    "की",
    "तकमील",
    "का",
    "लाज़िमी",
    "उन्सुर",
    "स्टेज",
    "है"
  ],
  "distractors": [
    "अख़बार",
    "क़सीदा"
  ],
  "correct_sentence": "ड्रामे की तकमील का लाज़िमी उन्सुर स्टेज है",
  "pronunciation_hi": "ड्रा-मे की तक्-मील का ला-ज़ि-मी उन्-सुर स्टेज है"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "मिर्ज़ा ग़ालिब ने उर्दू ख़ुतूत में मुरसला को मुकालमा बनाया"',
    'Assemble the sentence describing Ghalib’s contribution to Urdu letters:',
    NULL, NULL,
    '"मिर्ज़ा ग़ालिब ने" से शुरू करें और "मुकालमा बनाया" पर अंत करें।', 'Start with "मिर्ज़ा ग़ालिब ने" and conclude with "मुकालमा बनाया".',
    'सही वाक्य: "मिर्ज़ा ग़ालिब ने उर्दू ख़ुतूत में मुरसला को मुकालमा बनाया"।', 'Correct sentence: "मिर्ज़ा ग़ालिब ने उर्दू ख़ुतूत में मुरसला को मुकालमा बनाया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "ग़ालिब की मकतूब निगारी पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the sentence on Ghalib’s letter style",
  "grammar_formula": "कर्ता + क्षेत्र (उर्दू ख़ुतूत में) + मुरसला को मुकालमा + क्रिया",
  "tokens": [
    "मिर्ज़ा",
    "ग़ालिब",
    "ने",
    "उर्दू",
    "ख़ुतूत",
    "में",
    "मुरसला",
    "को",
    "मुकालमा",
    "बनाया"
  ],
  "distractors": [
    "ड्रामा",
    "अफ़साना"
  ],
  "correct_sentence": "मिर्ज़ा ग़ालिब ने उर्दू ख़ुतूत में मुरसला को मुकालमा बनाया",
  "pronunciation_hi": "मिर्-ज़ा ग़ा-लिब ने उ-र्दू ख़ु-तूत में मुर्-स-ला को मु-काल-मा ब-ना-या"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'संदर्भ प्रयोगशाला (आर्यभट)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रश्न "आर्यभट की वैज्ञानिक उपलब्धियाँ और तरेगना का महत्व लिखें" का सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Pick the best BSEB 2-mark answer summarizing Aryabhatta’s achievements and Taregna:',
    NULL, NULL,
    'शून्य, पृथ्वी के घूमने और तरेगना वेधशाला वाला सटीक विकल्प चुनें।', 'Select the choice mentioning Zero, Earth’s rotation, and Taregna observatory.',
    'आर्यभट ने शून्य, पृथ्वी-घूर्णन और ग्रहण का वैज्ञानिक सिद्धांत दिया तथा तरेगना में अपनी वेधशाला बनाई।', 'Accurately pairing Aryabhatta’s discoveries with Taregna earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: आर्यभट और तरेगना (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Aryabhatta & Taregna (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "आर्यभट एक प्रसिद्ध उर्दू शायर थे जिन्होंने तरेगना में कई ग़ज़लें लिखीं।",
      "label_en": "Aryabhatta was a famous Urdu poet who wrote ghazals at Taregna."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "गुप्त काल (476 ई., पटना) के महान वैज्ञानिक आर्यभट ने शून्य, पृथ्वी के अपनी धुरी पर घूमने और ग्रहण का सिद्धांत दिया; तरेगना में उनकी वेधशाला थी जहाँ 22 जुलाई 2009 को पूर्ण सूर्यग्रहण देखा गया।",
      "label_en": "Gupta-era Patna scientist Aryabhatta (476 CE) pioneered Zero, Earth’s axial rotation, and eclipse science; his observatory stood at Taregna, venue of the 22 July 2009 total solar eclipse."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "तरेगना यूरोप का एक आधुनिक हवाई अड्डा है जिसे 2009 में बनाया गया।",
      "label_en": "Taregna is a modern airport in Europe constructed in 2009."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "आर्यभट ने केवल हिंदी ड्रामा और संगीत के नियम लिखे थे।",
      "label_en": "Aryabhatta only wrote rules of drama and music."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'ड्रामा लाज़िमी उन्सुर MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'ड्रामे की तकमील का सबसे लाज़िमी (अनिवार्य) उन्सुर क्या है?',
    'What is the most indispensable element for the completion of a Drama?',
    $json$[{"key":"A","text_hi":"स्टेज (اسٹیج / मंच)","text_en":"Stage"},{"key":"B","text_hi":"क़ाफ़िया","text_en":"Rhyme (Qafiya)"},{"key":"C","text_hi":"रदीफ़","text_en":"Refrain (Radeef)"},{"key":"D","text_hi":"मक्ता","text_en":"Maqta"}]$json$::jsonb, 'A',
    'नाटक तभी पूर्ण होता है जब उसका मंचन किया जाए।', 'A play is fulfilled when performed live.',
    'प्रो. लुत्फ़ुर्रहमान के पाठ के अनुसार स्टेज (मंच) ड्रामे का सबसे लाज़िमी उन्सुर है।', 'The stage is the indispensable element of drama.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'आर्यभट तजुर्बागाह MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'आर्यभट ने अपनी तजुर्बागाह (वेधशाला) बिहार के किस स्थान पर क़ायम की थी?',
    'Where in Bihar did Aryabhatta establish his astronomical observatory?',
    $json$[{"key":"A","text_hi":"गया","text_en":"Gaya"},{"key":"B","text_hi":"तरेगना (تریگنا)","text_en":"Taregna"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"सीतामढ़ी","text_en":"Sitamarhi"}]$json$::jsonb, 'B',
    'पटना से 30 किमी दक्षिण जहाँ "तारे गिनने" के कारण यह नाम पड़ा।', 'Located 30 km south of Patna, named after star-counting.',
    'आर्यभट ने तरेगना में अपनी तजुर्बागाह (वेधशाला) स्थापित की थी।', 'Aryabhatta’s observatory was established at Taregna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', '2009 सूर्यग्रहण MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'तरेगना में 21वीं सदी का सबसे बड़ा पूर्ण सूर्यग्रहण किस तारीख़ को देखा गया था?',
    'On which date was the century’s longest total solar eclipse observed at Taregna?',
    $json$[{"key":"A","text_hi":"15 अगस्त 2008","text_en":"15 August 2008"},{"key":"B","text_hi":"26 जनवरी 2010","text_en":"26 January 2010"},{"key":"C","text_hi":"22 जुलाई 2009","text_en":"22 July 2009"},{"key":"D","text_hi":"14 अप्रैल 2007","text_en":"14 April 2007"}]$json$::jsonb, 'C',
    'जुलाई 2009 का ऐतिहासिक दिन जब देश-विदेश के वैज्ञानिक बिहार आए थे।', 'July 2009 date when global scientists visited Bihar.',
    '22 जुलाई 2009 को तरेगना में 21वीं सदी का सबसे बड़ा पूर्ण सूर्यग्रहण देखा गया।', 'The total solar eclipse occurred on 22 July 2009.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'शाहबाज़ की बेटी MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'अब्दुल ग़फ़ूर शाहबाज़ ने भोपाल से अपनी किस बेटी के नाम ख़त लिखा था?',
    'To which daughter did Abdul Ghafoor Shahbaz address his letter from Bhopal?',
    $json$[{"key":"A","text_hi":"रेहाना","text_en":"Rehana"},{"key":"B","text_hi":"ज़ुबैदा","text_en":"Zubaida"},{"key":"C","text_hi":"शम्मी","text_en":"Shammi"},{"key":"D","text_hi":"सुग़रा (صغرا)","text_en":"Sughra"}]$json$::jsonb, 'D',
    'छोटी बेटी का नाम बुशरा था और बड़ी बेटी के नाम ख़त लिखा गया।', 'His elder daughter (younger sister was Bushra).',
    'अब्दुल ग़फ़ूर शाहबाज़ ने अपनी बड़ी बेटी सुग़रा के नाम ख़त लिखा था।', 'Shahbaz addressed the letter to his elder daughter Sughra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'ग़ालिब ख़ुतूत संख्या MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'मिर्ज़ा ग़ालिब के लगभग कितने उर्दू ख़ुतूत मिलते हैं और उनके मजमूए कौन-से हैं?',
    'Roughly how many Urdu letters did Ghalib write, and what are their collections?',
    $json$[{"key":"A","text_hi":"लगभग 900 ख़ुतूत — ऊद-ए-हिंदी और उर्दू-ए-मुअल्ला","text_en":"~900 letters — Ood-e-Hindi & Urdu-e-Mualla"},{"key":"B","text_hi":"केवल 50 ख़ुतूत — चार चेहरे","text_en":"Only 50 — Chaar Chehre"},{"key":"C","text_hi":"200 ख़ुतूत — ज़हर-ए-इश्क़","text_en":"200 — Zahr-e-Ishq"},{"key":"D","text_hi":"500 ख़ुतूत — चारागर","text_en":"500 — Charagar"}]$json$::jsonb, 'A',
    'करीब नौ सौ ख़ुतूत दो मशहूर किताबों में छपे हैं।', 'Nearly nine hundred letters across two classic volumes.',
    'ग़ालिब के लगभग 900 उर्दू ख़ुतूत "ऊद-ए-हिंदी" और "उर्दू-ए-मुअल्ला" में संकलित हैं।', 'About 900 letters are collected in Ood-e-Hindi and Urdu-e-Mualla.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'Exam Pool: आग़ा हश्र ड्रामा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'मशहूर उर्दू ड्रामा "यहूदी की लड़की" और "रुस्तम-ओ-सोहराब" किसने लिखे?',
    'Who authored the classic Urdu plays "Yahudi Ki Ladki" and "Rustom-o-Sohrab"?',
    $json$[{"key":"A","text_hi":"अमानत लखनवी","text_en":"Amanat Lakhnavi"},{"key":"B","text_hi":"आग़ा हश्र कश्मीरी (آغا حشر کشمیری)","text_en":"Agha Hashr Kashmiri"},{"key":"C","text_hi":"सोहेल अज़ीमाबादी","text_en":"Suhail Azimabadi"},{"key":"D","text_hi":"सर सैयद अहमद ख़ाँ","text_en":"Sir Syed Ahmad Khan"}]$json$::jsonb, 'B',
    'उन्हें "उर्दू ड्रामे का शेक्सपियर" कहा जाता है।', 'He is acclaimed as the "Shakespeare of Urdu Drama".',
    'आग़ा हश्र कश्मीरी ने "यहूदी की लड़की", "रुस्तम-ओ-सोहराब" और "सफ़ेद ख़ून" जैसे अमर ड्रामा लिखे।', 'Agha Hashr Kashmiri wrote Yahudi Ki Ladki and Rustom-o-Sohrab.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'Exam Pool: आर्यभट काल', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'महान गणितज्ञ और खगोलशास्त्री आर्यभट का संबंध भारतीय इतिहास के किस युग से है?',
    'With which era of Indian history was mathematician Aryabhatta associated?',
    $json$[{"key":"A","text_hi":"मुग़ल काल","text_en":"Mughal Era"},{"key":"B","text_hi":"सल्तनत काल","text_en":"Sultanate Era"},{"key":"C","text_hi":"गुप्त काल (گپت عہد)","text_en":"Gupta Era"},{"key":"D","text_hi":"अंग्रेज़ी काल","text_en":"British Era"}]$json$::jsonb, 'C',
    '476 ई. में बिहार में भारतीय इतिहास का स्वर्ण युग चल रहा था।', 'The Golden Age of ancient India during 476 CE.',
    'आर्यभट (476 ई.) का संबंध प्राचीन भारत के स्वर्ण युग यानी गुप्त काल से था।', 'Aryabhatta lived during the Gupta Era.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'Exam Pool: ग़ालिब का ख़त प्राप्तकर्ता', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'दरख़्शाँ भाग-2 में शामिल मिर्ज़ा ग़ालिब का ख़त किसके नाम लिखा गया है?',
    'To whom is Mirza Ghalib’s prescribed letter in Darakhshan Part-2 addressed?',
    $json$[{"key":"A","text_hi":"अल्ताफ़ हुसैन हाली","text_en":"Altaf Hussain Hali"},{"key":"B","text_hi":"मक़बूल अहमद समदानी","text_en":"Maqbool Ahmad Samdani"},{"key":"C","text_hi":"सुग़रा बेगम","text_en":"Sughra Begum"},{"key":"D","text_hi":"मौलवी करामत हुसैन हमदानी","text_en":"Maulvi Karamat Hussain Hamdani"}]$json$::jsonb, 'D',
    'मेहदी अफ़ादी ने समदानी को और शाहबाज़ ने सुग़रा को लिखा था।', 'Eliminate Shahbaz’s and Mehdi Afadi’s recipients.',
    'दरख़्शाँ-2 में शामिल ग़ालिब का ख़त मौलवी करामत हुसैन हमदानी के नाम है।', 'Ghalib’s prescribed letter is addressed to Maulvi Karamat Hussain Hamdani.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'आर्यभट की किन्हीं दो महान वैज्ञानिक खोजों का उल्लेख करें।',
    'State any two great scientific discoveries made by Aryabhatta.',
    NULL, NULL,
    'शून्य (सिफ़र), पृथ्वी का अपनी धुरी पर घूमना या ग्रहण का वैज्ञानिक सिद्धांत लिखें।', 'Mention Zero, Earth’s axial rotation, pi (3.1416), or eclipse mechanics.',
    NULL, NULL,
    'महान बिहारी गणितज्ञ व खगोलशास्त्री **आर्यभट (476 ई., पटना)** की दो प्रमुख वैज्ञानिक खोजें हैं:
1. **शून्य (सिफ़र) और गणित:** उन्होंने दुनिया को शून्य (0) की वैज्ञानिक संकल्पना और पाई का सटीक मान (~3.1416) दिया।
2. **पृथ्वी-घूर्णन और ग्रहण:** उन्होंने सबसे पहले सिद्ध किया कि पृथ्वी गोल है, अपनी धुरी (मेहवर) पर घूमती है जिससे दिन-रात होते हैं, और सूर्य-चंद्र ग्रहण का कारण छाया का पड़ना है।', 'Two landmark discoveries of Bihar-born scientist **Aryabhatta (476 CE, Patna)** are:
1. **Zero & Mathematics:** He established the scientific use of Zero (*Sifar*) and calculated pi accurately (~3.1416).
2. **Earth’s Rotation & Eclipses:** He proved that Earth is spherical and rotates on its axis causing day and night, and scientifically explained solar and lunar eclipses via shadows.',
    $json$[{"cue_hi":"शून्य (सिफ़र) और पाई (~3.1416) का मान","cue_en":"Zero and value of pi (~3.1416)"},{"cue_hi":"पृथ्वी का धुरी पर घूमना और ग्रहण का वैज्ञानिक कारण","cue_en":"Earth’s rotation & eclipse science"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शून्य (सिफ़र) या पाई मान की खोज लिखने पर","criterion_en":"Cites Zero or pi discovery"},{"step_no":2,"marks":1,"criterion_hi":"पृथ्वी-घूर्णन व ग्रहण के वैज्ञानिक सिद्धांत का उल्लेख","criterion_en":"Explains Earth’s axial rotation and eclipse science"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000012-0006-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch6', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'उर्दू मकतूब निगारी (ख़त-नवीसी) के विकास में मिर्ज़ा ग़ालिब और अब्दुल ग़फ़ूर शाहबाज़ के योगदान की व्याख्या करें।',
    'Explain the contributions of Mirza Ghalib and Abdul Ghafoor Shahbaz to the art of Urdu letter-writing (Maktoob Nigari).',
    NULL, NULL,
    'मकतूब निगारी का अर्थ → ग़ालिब की क्रांति (मुरसला को मुकालमा) → शाहबाज़ का सुग़रा के नाम ख़त → निष्कर्ष।', 'Cover definition, Ghalib’s conversational revolution, Shahbaz’s letter to Sughra, and conclusion.',
    NULL, NULL,
    'उर्दू गद्य साहित्य में **मकतूब निगारी (ख़त-नवीसी)** का अत्यंत महत्वपूर्ण स्थान है:

1. **मिर्ज़ा ग़ालिब का क्रांतिकारी योगदान:** आगरा में जन्मे (1797) मिर्ज़ा ग़ालिब से पहले उर्दू ख़त बनावटी अलक़ाब और भारी भाषा में लिखे जाते थे। ग़ालिब ने अपने लगभग **900 उर्दू ख़ुतूत** (*ऊद-ए-हिंदी* और *उर्दू-ए-मुअल्ला*) के ज़रिये **"मुरसला को मुकालमा"** बना दिया। उनके ख़तों में सरलता, हास्य-विनोद और 1857 के दिल्ली के सजीव इतिहास की झलक मिलती है। दरख़्शाँ में उनका ख़त मौलवी करामत हुसैन हमदानी के नाम है।
2. **अब्दुल ग़फ़ूर शाहबाज़ का योगदान:** 1860 ई. में बिहार के बाढ़ (पटना) में जन्मे शाहबाज़ ने सरल, स्नेही और शिक्षाप्रद शैली अपनाई। भोपाल से अपनी बड़ी बेटी **सुग़रा** के नाम लिखे ख़त में एक पिता की ममता, नैतिक सीख और छोटी बेटी **बुशरा** के प्रति वात्सल्य हृदय को छू लेता है।
3. **मेहदी अफ़ादी व निष्कर्ष:** मेहदी अफ़ादी की साहित्यिक शैली (*मक़बूल अहमद समदानी* के नाम ख़त) ने इस विधा को और समृद्ध किया। इस प्रकार ग़ालिब व शाहबाज़ ने ख़तों को केवल संदेश नहीं, बल्कि अमर उर्दू साहित्य बना दिया।', '**Maktoob Nigari (Epistolary Literature)** holds a luminous place in Urdu prose:

1. **Mirza Ghalib’s Revolution:** Born in Agra (1797), Ghalib discarded stiff courtly titles and wrote ~**900 Urdu letters** (*Ood-e-Hindi*, *Urdu-e-Mualla*) in warm, witty, everyday Urdu—famously turning *Murasla* (formal letter) into *Mukalma* (living dialogue). His prescribed letter is to Maulvi Karamat Hussain Hamdani.
2. **Abdul Ghafoor Shahbaz’s Warmth:** Born in Barh, Patna (1860), Shahbaz enriched Urdu letters with tender paternal affection and sound moral counsel in his Bhopal letter to elder daughter **Sughra** (mentioning younger daughter **Bushra**).
3. **Legacy & Conclusion:** Together with Mehdi Afadi’s artistic prose (letter to Maqbool Ahmad Samdani), Ghalib and Shahbaz elevated personal letters into enduring classics of Urdu literature.',
    $json$[{"cue_hi":"ग़ालिब (1797–1869): ~900 ख़ुतूत, ऊद-ए-हिंदी व उर्दू-ए-मुअल्ला","cue_en":"Ghalib: ~900 letters, 2 collections"},{"cue_hi":"ग़ालिब की देन: मुरसला को मुकालमा बनाया","cue_en":"Turned Murasla into Mukalma"},{"cue_hi":"शाहबाज़ (1860, बाढ़): भोपाल से बेटी सुग़रा के नाम ख़त","cue_en":"Shahbaz (Barh) letter to Sughra"},{"cue_hi":"मेहदी अफ़ादी: मक़बूल अहमद समदानी के नाम अदबी ख़त","cue_en":"Mehdi Afadi to Samdani"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मकतूब निगारी का परिचय व ऐतिहासिक पृष्ठभूमि","criterion_en":"Introduces Urdu Maktoob Nigari"},{"step_no":2,"marks":1.5,"criterion_hi":"ग़ालिब की \"मुरसला को मुकालमा\" शैली व दोनों मजमूओं का उल्लेख","criterion_en":"Explains Ghalib’s conversational shift and collections"},{"step_no":3,"marks":1.5,"criterion_hi":"शाहबाज़ का परिचय व बेटी सुग़रा के नाम ख़त की विशेषताएँ","criterion_en":"Covers Shahbaz’s Bihar roots and letter to Sughra"},{"step_no":4,"marks":1,"criterion_hi":"मेहदी अफ़ादी का संदर्भ व संतुलित निष्कर्ष","criterion_en":"Cites Mehdi Afadi and concludes cleanly"}]$json$::jsonb,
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
