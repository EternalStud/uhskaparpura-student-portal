-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Urdu (MIL · Darakhshan Part-2 + Roshni + Qawaid & Insha) — Part 2 (Ch 7–12)
-- Subject ID: bseb-10-mil-ur (BSEB Code 103)
-- Covers: Nazmein Part 1, Nazmein Part 2 / Marsiya / Masnavi, Ghazalein, Roshni (Book 2),
--         Urdu Qawaid Sampoorna Mastery, Urdu Insha / Khat-Navesi / Mazmoon & BSEB PYQ Master
--         (6 Chapters, 6 Lesson Plans, 96 Questions — 78 PRACTICE + 18 EXAM_ONLY)
-- Deterministic Namespace: 10000013-0007..0012-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-mil-ur-ch7', 'bseb-10-mil-ur', 7, 'Nazmein Part 1: Munazir-e-Fitrat, Hum Naujawan Hain & Bijli Ka Khamba', 'नज़्में भाग-1: मुनाज़िर-ए-फ़ितरत, हम नौजवान हैं, बिजली का खम्भा (مناظرِ فطرت، ہم نوجوان ہیں، بجلی کا کھمبا — चकबस्त, परवेज़ शाहिदी, निदा फ़ाज़ली)', 'Complete BSEB Class 10 Urdu mastery of Darakhshan Part-2’s core Nazms: Pandit Brij Narayan Chakbast’s nature-poem "Munazir-e-Fitrat", Patna-born Parvez Shahidi’s inspiring youth anthem "Hum Naujawan Hain", and Nida Fazli’s modern symbolic poem "Bijli Ka Khamba" (with quick reference to Jagannath Azad’s "India Gate").', 'दरख़्शाँ भाग-2 की प्रमुख नज़्मों का संपूर्ण अध्ययन — पंडित बृज नारायण चकबस्त की प्रकृति-नज़्म "مناظرِ فطرت", पटना के शायर परवेज़ शाहिदी की जोशीली नज़्म "ہم نوجوان ہیں" और निदा फ़ाज़ली की आधुनिक प्रतीकात्मक नज़्म "بجلی کا کھمبا" (साथ ही जगन्नाथ आज़ाद की "इंडिया गेट" का संदर्भ) व अशआर-दर-अशआर व्याख्या और प्रश्नोत्तर।', 9, 24, true),
  ('bseb-10-mil-ur-ch8', 'bseb-10-mil-ur', 8, 'Nazmein Part 2, Marsiya & Masnavi: Khada Dinner, Marsiya-e-Ghalib & Shauq Lakhnavi', 'नज़्में भाग-2 व मर्सिया: खड़ा डिनर, आरिफ़ की मौत पर मर्सिया और मसनवी (کھڑا ڈنر، مرثیہ غالب اور مثنوی — सैयद मोहम्मद जाफ़री, मिर्ज़ा ग़ालिब, शौक़ लखनवी)', 'Explores three distinct Urdu poetic genres in Darakhshan Part-2: Syed Mohammad Jafri’s witty satirical poem "Khada Dinner" (buffet-party satire), Mirza Ghalib’s deeply moving personal elegy "Aarif Ki Maut Par" (Marsiya), and Shauq Lakhnavi’s narrative Masnavi "Zahr-e-Ishq" (plus Karbalai Marsiya & Gulzar-e-Naseem overview).', 'दरख़्शाँ भाग-2 की तीन अनूठी काव्य विधाओं का संपूर्ण अध्ययन — सैयद मोहम्मद जाफ़री की हास्य-व्यंग्य नज़्म "کھڑا ڈنر (खड़ा डिनर)", मिर्ज़ा ग़ालिब का मार्मिक शख़्सी मर्सिया "عارف کی موت پر (आरिफ़ की मौत पर)" तथा शौक़ लखनवी की मशहूर मसनवी "زہرِ عشق (ज़हर-ए-इश्क़)" व दयाशंकर नसीम/मीर हसन का संदर्भ।', 9, 24, true),
  ('bseb-10-mil-ur-ch9', 'bseb-10-mil-ur', 9, 'Ghazalein (Mubarak Azimabadi, Ahmad Faraz, Hasan Naeem, Parveen Shakir, Irfan Siddiqui)', 'ग़ज़लें (غزلیں — मुबारक अज़ीमाबादी, अहमद फ़राज़, हसन नईम, परवीन शाकिर, इरफ़ान सिद्दीक़ी)', 'Complete BSEB Class 10 Urdu mastery of the Ghazal unit in Darakhshan Part-2: technical anatomy of a Ghazal (Matla, Maqta, Qafiya, Radeef, Shah-Bait) plus deep study of all five celebrated poets — Mubarak Azimabadi, Ahmad Faraz, Hasan Naeem, Parveen Shakir, and Irfan Siddiqui — with ash-ar-by-ash-ar meaning and textbook Q&A.', 'दरख़्शाँ भाग-2 के संपूर्ण ग़ज़ल खंड की 10/10 तैयारी — ग़ज़ल की तकनीक (मतला, मक्ता, क़ाफ़िया, रदीफ़, बैतुल-ग़ज़ल) तथा पाँचों महान शायरों (मुबारक अज़ीमाबादी, अहमद फ़राज़, हसन नईम, परवीन शाकिर और इरफ़ान सिद्दीक़ी) का जीवन-परिचय, प्रमुख अशआर की हिंदी व्याख्या और संपूर्ण बोर्ड प्रश्नोत्तर।', 10, 25, true),
  ('bseb-10-mil-ur-ch10', 'bseb-10-mil-ur', 10, 'Roshni (Book 2): Second Hand, Suraj Ka Ghoda, Arjun, Khali Sandook & Angreziya Babu', 'रौशनी (दूसरी किताब — روشنی): सेकंड हैंड, सूरज का घोड़ा, अर्जुन, ख़ाली संदूक, अंग्रेज़िया बाबू', 'Complete BSEB Class 10 supplementary reader (Roshni Part-2) mastery uniting five iconic Indian regional stories translated into Urdu: Vaikom Muhammad Basheer’s "Second Hand" (Malayalam), U.R. Ananthamurthy’s "Suraj Ka Ghoda" (Kannada), Mahasweta Devi’s "Arjun" (Bengali), Indira Goswami’s "Khali Sandook" (Assamese), and Hari Mohan Jha’s "Angreziya Babu" (Maithili).', 'बिहार बोर्ड कक्षा 10 की दूसरी उर्दू पाठ्यपुस्तक "روشنی (रौशनी)" की पाँचों प्रमुख अनूदित भारतीय कहानियों का संपूर्ण अध्ययन — सेकंड हैंड (मलयालम), सूरज का घोड़ा (कन्नड़), अर्जुन (बंगाली), ख़ाली संदूक (असमिया) और अंग्रेज़िया बाबू (मैथिली — हरिमोहन झा) — पात्र, भाषा, अनुवादक, सारांश और BSEB अभ्यास प्रश्नोत्तर सहित।', 10, 25, true),
  ('bseb-10-mil-ur-ch11', 'bseb-10-mil-ur', 11, 'Urdu Qawaid Sampoorna Mastery (Complete BSEB Class 10 Urdu Grammar)', 'उर्दू क़वायद संपूर्ण मास्टरी (اردو قواعد — इस्म, ज़मीर, सिफ़त, फ़ेल, वाहिद-जमा, मुज़क्कर-मोअन्नस, मुतज़ाद, मुतरादिफ़, साबिक़ा-लाहिक़ा, मुहावरे)', 'A powerhouse grammar master module targeting the 50%+ grammar share of BSEB Class 10 Urdu OMR: Ism (Marifa, Nakira, Zarf, Aala, Saut, Alam’s 5 subtypes), Zameer, Sifat, Fe-l & 6 Maazi tenses, Wahid-Jama, Tazkeer-o-Tanees, Mutazad, Mutaradif, Sabiqa-Lahiqa, and high-frequency Urdu Muhavare.', 'बिहार बोर्ड कक्षा 10 उर्दू के 50%+ ऑब्जेक्टिव अंक दिलाने वाला संपूर्ण व्याकरण अध्याय — इस्म (मारिफ़ा, नकिरा, ज़र्फ़, आला, सौत, अलम के 5 भेद), ज़मीर, सिफ़त, फ़ेल व माज़ी के 6 भेद, वाहिद-जमा, मुज़क्कर-मोअन्नस, मुतज़ाद, मुतरादिफ़, साबिक़ा-लाहिक़ा तथा परीक्षा-उपयोगी मुहावरे।', 15, 28, true),
  ('bseb-10-mil-ur-ch12', 'bseb-10-mil-ur', 12, 'Urdu Insha, Khat-Navesi, Mazmoon & BSEB 100-Mark PYQ Master', 'उर्दू इंशा, ख़त-नवीसी, मज़मून और BSEB PYQ मास्टर (انشاء، خط نویسی، مضمون اور سابقہ سوالات)', 'The ultimate BSEB Class 10 Urdu (Code 103) exam-finisher: exact 100-mark paper blueprint (50 OMR + 50 Subjective), full-marks templates for Formal Applications (Darkhwast) & Personal Letters (Khat), high-yield Board Essays (Mazmoon), Unseen Passage & Summary (Talkhees) strategy, and a cross-syllabus PYQ revision capsule.', 'बिहार बोर्ड कक्षा 10 उर्दू (कोड 103) में 95+ अंक दिलाने वाला फाइनल मास्टर अध्याय — 100-अंकीय बोर्ड ब्लूप्रिंट (50 OMR + 50 विषयनिष्ठ), दरख़्वास्त व ख़त-नवीसी के पूर्ण मॉडल फ़ॉर्मेट, शीर्ष बोर्ड मज़ामीन (निबंध), तलख़ीस (सारांश) तकनीक और संपूर्ण पाठ्यक्रम PYQ महा-बैंक।', 15, 28, true)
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
-- CHAPTER 7: BSEB-10-MIL-UR-CH7 — Nazmein Part 1: Munazir-e-Fitrat, Hum Naujawan Hain & Bijli Ka Khamba
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: नज़्में भाग-1 (مناظرِ فطرت، ہم نوجوان ہیں، بجلی کا کھمبا)",
  "title_en": "30-Second Mindmap: Nazmein Part 1 (Three Classic Urdu Nazms)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd7-root",
    "label_hi": "نظمیں حصہ-1 (नज़्में भाग-1)",
    "label_en": "Nazmein Part 1 (Darakhshan-2)",
    "subtitle_hi": "प्रकृति-प्रेम, युवा-शक्ति और आधुनिकता का दर्द",
    "subtitle_en": "Nature, Youth Energy & Modern Alienation"
  },
  "branches": [
    {
      "id": "urd7-b1",
      "label_hi": "1. चकबस्त: मुनाज़िर-ए-फ़ितरत",
      "label_en": "1. Chakbast: Munazir-e-Fitrat",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd7-b1a",
          "label_hi": "पंडित बृज नारायण चकबस्त (1882 फ़ैज़ाबाद – 1926 रायबरेली); संग्रह: सुबह-ए-वतन",
          "label_en": "Pandit Brij Narayan Chakbast (1882–1926); book: Subh-e-Watan"
        },
        {
          "id": "urd7-b1b",
          "label_hi": "विषय: देहरादून/प्रकृति के पहाड़, झरने, हरियाली व क़ुदरत की ख़ूबसूरती",
          "label_en": "Theme: Vivid beauty of mountains, springs, and nature’s grandeur"
        }
      ]
    },
    {
      "id": "urd7-b2",
      "label_hi": "2. परवेज़ शाहिदी: हम नौजवान हैं",
      "label_en": "2. Parvez Shahidi: Hum Naujawan Hain",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd7-b2a",
          "label_hi": "असली नाम: सैयद इकराम हुसैन | जन्म: 1910 लोदीकटरा (पटना सिटी) | वफ़ात: 1968",
          "label_en": "Real name: Syed Ikram Hussain | Born 1910 Patna City | Died 1968"
        },
        {
          "id": "urd7-b2b",
          "label_hi": "मजमूए: रक़्स-ए-हयात (1957), तसलीस-ए-हयात (1968); युवा जोश व देश-निर्माण का संदेश",
          "label_en": "Books: Raqs-e-Hayat (1957), Taslees-e-Hayat (1968); youth energy"
        }
      ]
    },
    {
      "id": "urd7-b3",
      "label_hi": "3. निदा फ़ाज़ली: बिजली का खम्भा",
      "label_en": "3. Nida Fazli: Bijli Ka Khamba",
      "color": "#B45309",
      "children": [
        {
          "id": "urd7-b3a",
          "label_hi": "असली नाम: मुक़्तदा हसन | जन्म: 1938 (दिल्ली) | बचपन: ग्वालियर | वफ़ात: 2016",
          "label_en": "Real name: Muqtada Hasan | Born 1938 Delhi | Gwalior childhood | Died 2016"
        },
        {
          "id": "urd7-b3b",
          "label_hi": "मजमूए: लफ़्ज़ों का पुल, मोर नाच, आँख और ख़्वाब के दरमियान; आधुनिक तन्हाई का प्रतीक",
          "label_en": "Books: Lafzon Ka Pul, Mor Naach; symbol of modern isolation"
        }
      ]
    },
    {
      "id": "urd7-b4",
      "label_hi": "4. नज़्म की परिभाषा व इंडिया गेट",
      "label_en": "4. Nazm Form & India Gate Ref",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd7-b4a",
          "label_hi": "नज़्म = एक केंद्रीय विषय (उनवान) पर क्रमानुसार लिखी कविता (पाबंद, आज़ाद, मुअर्रा)",
          "label_en": "Nazm = unified theme poem (Paband, Azad, Muarra)"
        },
        {
          "id": "urd7-b4b",
          "label_hi": "जगन्नाथ आज़ाद (1918–2004): मशहूर नज़्म \"इंडिया गेट\" (दिल्ली के ऐतिहासिक स्मारक पर)",
          "label_en": "Jagannath Azad (1918–2004): Prescribed poem \"India Gate\""
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd7-sec1",
    "order": 1,
    "heading_hi": "1. नज़्म (نظم) क्या है? और पंडित बृज नारायण चकबस्त की \"मुनाज़िर-ए-फ़ितरत\"",
    "heading_en": "1. What Is an Urdu Nazm? & Chakbast’s \"Munazir-e-Fitrat\"",
    "analogy_hi": "ग़ज़ल मोतियों की माला जैसी है जहाँ हर मोती (शेर) अलग चमक रखता है, जबकि **नज़्म (نظم)** एक सुंदर तस्वीर जैसी है जहाँ हर पंक्ति मिलकर एक ही विषय (जैसे प्रकृति, देशभक्ति या बिजली का खम्भा) को पूरा करती है!",
    "analogy_en": "If a Ghazal is a necklace of independent pearls, a **Nazm** is a single painting where every line contributes to one unified subject—such as nature’s splendor in Chakbast’s *Munazir-e-Fitrat*.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नज़्म भाग-1 के तीनों प्रमुख शायर — 100% बोर्ड तुलना तालिका",
      "title_en": "Three Key Nazm Poets — BSEB Master Reference Table",
      "headers_hi": [
        "नज़्म (نظم)",
        "शायर व असली नाम",
        "जन्म-वफ़ात व प्रमुख पुस्तकें"
      ],
      "headers_en": [
        "Poem Title",
        "Poet & Real Name",
        "Lifespan & Famous Books"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुनाज़िर-ए-फ़ितरत (مناظرِ فطرت)",
            "पंडित बृज नारायण \"चकबस्त\"",
            "1882 (फ़ैज़ाबाद) – 1926 (रायबरेली); सुबह-ए-वतन"
          ],
          "cells_en": [
            "Munazir-e-Fitrat",
            "Pandit Brij Narayan Chakbast",
            "1882 (Faizabad) – 1926 (Rae Bareli); Subh-e-Watan"
          ]
        },
        {
          "cells_hi": [
            "हम नौजवान हैं (ہم نوجوان ہیں)",
            "परवेज़ शाहिदी (सैयद इकराम हुसैन)",
            "1910 (लोदीकटरा, पटना) – 1968 (कोलकाता); रक़्स-ए-हयात, तसलीस-ए-हयात"
          ],
          "cells_en": [
            "Hum Naujawan Hain",
            "Parvez Shahidi (Syed Ikram Hussain)",
            "1910 (Patna City) – 1968; Raqs-e-Hayat, Taslees-e-Hayat"
          ]
        },
        {
          "cells_hi": [
            "बिजली का खम्भा (بجلی کا کھمبا)",
            "निदा फ़ाज़ली (मुक़्तदा हसन)",
            "1938 (दिल्ली) – 2016 (मुंबई); लफ़्ज़ों का पुल, मोर नाच"
          ],
          "cells_en": [
            "Bijli Ka Khamba",
            "Nida Fazli (Muqtada Hasan)",
            "1938 (Delhi) – 2016; Lafzon Ka Pul, Mor Naach"
          ]
        },
        {
          "cells_hi": [
            "इंडिया गेट (संदर्भ नज़्म)",
            "जगन्नाथ आज़ाद (पिता: तिलोक चंद महरूम)",
            "1918 (ईसा ख़ेल) – 2004; बेकराँ, सितारों से ज़र्रों तक"
          ],
          "cells_en": [
            "India Gate (Ref)",
            "Jagannath Azad",
            "1918 – 2004; Bekaran, Sitaron Se Zarron Tak"
          ]
        }
      ]
    },
    "concept_md_hi": "### चकबस्त की \"मुनाज़िर-ए-फ़ितरत (प्रकृति के दृश्य)\"\n- **शायर परिचय:** पंडित बृज नारायण चकबस्त का जन्म **1882 ई.** में फ़ैज़ाबाद (उ.प्र.) में हुआ। वे पेशे से वकील (लखनऊ) थे और देशभक्ति व प्रकृति-चित्रण के महान शायर माने जाते हैं। 1926 ई. में रायबरेली रेलवे स्टेशन पर फ़ालिज (लकवा) के कारण उनका इंतिक़ाल हुआ।\n- **नज़्म का केंद्रीय भाव:** \"मुनाज़िर-ए-फ़ितरत\" में चकबस्त ने देहरादून और पर्वतीय प्रकृति की मनमोहक छटा — ऊँचे पहाड़, हरे-भरे जंगल, कलकल बहते झरने, सुगंधित हवाएँ और खिलते फूलों का इतना सजीव चित्र खींचा है कि पाठक स्वयं प्रकृति की गोद में पहुँच जाता है। वे दिखाते हैं कि प्रकृति की हर चीज़ में सृष्टिकर्ता की कारीगरी छिपी है।",
    "concept_md_en": "### Chakbast’s \"Munazir-e-Fitrat\" (Scenes of Nature)\n- **Poet Bio:** Pandit Brij Narayan Chakbast (1882 Faizabad – 1926 Rae Bareli), a Lucknow lawyer renowned for patriotic and nature poetry (*Subh-e-Watan*).\n- **Central Theme:** Paints lush hills, whispering forests, sparkling streams, and blooming valleys—celebrating nature as a living gallery of Divine artistry.",
    "exam_tip_hi": "BSEB OMR के पक्के सवाल: चकबस्त की पैदाइश **1882 (फ़ैज़ाबाद)**, इंतिक़ाल **1926 (रायबरेली, फ़ालिज की बीमारी से)**, और नज़्म *\"मुनाज़िर-ए-फ़ितरत\"* (या *\"मुनाज़िर-ए-क़ुदरत\"*)।",
    "exam_tip_en": "Top OMR hits: Chakbast born **1882 (Faizabad)**, died **1926 (Rae Bareli)**, collection **Subh-e-Watan**.",
    "glossary_terms": [
      {
        "term_hi": "मुनाज़िर (مناظر)",
        "term_en": "Munaazir",
        "pronunciation_hi": "मु-ना-ज़िर",
        "definition_hi": "दृश्य या नज़ारे (\"मंज़र\" का बहुवचन)।",
        "definition_en": "Scenes / landscapes (plural of Manzar)."
      },
      {
        "term_hi": "फ़ितरत (فطرت)",
        "term_en": "Fitrat",
        "pronunciation_hi": "फ़ित्-रत",
        "definition_hi": "प्रकृति या स्वाभाविक रचना।",
        "definition_en": "Nature / natural world."
      }
    ],
    "quick_check": {
      "q_hi": "चकबस्त का पूरा नाम क्या था और उनका इंतिक़ाल किस बीमारी से हुआ?",
      "q_en": "What was Chakbast’s full name and cause of death?",
      "answer_hi": "**पंडित बृज नारायण चकबस्त**; 1926 में रायबरेली में **फ़ालिज (लकवा)** की बीमारी से इंतिक़ाल हुआ।",
      "answer_en": "**Pandit Brij Narayan Chakbast**; passed away in 1926 in Rae Bareli due to **paralysis (Faalij)**."
    }
  },
  {
    "id": "urd7-sec2",
    "order": 2,
    "heading_hi": "2. परवेज़ शाहिदी की \"हम नौजवान हैं\" (पटना के क्रांतिकारी शायर)",
    "heading_en": "2. Parvez Shahidi’s \"Hum Naujawan Hain\" (Patna’s Progressive Poet)",
    "analogy_hi": "जैसे सुबह का सूरज अंधेरे को चीरकर नई रोशनी लाता है, वैसे ही पटना सिटी के लोदीकटरा में जन्मे **परवेज़ शाहिदी** की नज़्म **\"हम नौजवान हैं\"** युवाओं में देशभक्ति, साहस और नए भारत के निर्माण का जोश भरती है!",
    "analogy_en": "Like sunrise scattering darkness, Patna-born **Parvez Shahidi’s** *Hum Naujawan Hain* electrifies youth with courage, unity, and dedication to building a just nation.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "नज़्म \"हम नौजवान हैं\" का ऊर्जावान संदेश",
      "title_en": "Thematic Drive of \"Hum Naujawan Hain\"",
      "direction": "LR",
      "steps": [
        {
          "id": "hn1",
          "label_hi": "1. युवा पहचान",
          "label_en": "1. Youth Identity",
          "detail_hi": "देश के भविष्य व नई सुबह के वाहक",
          "detail_en": "Bearers of a bright dawn",
          "accent": "emerald"
        },
        {
          "id": "hn2",
          "label_hi": "2. साहस व संघर्ष",
          "label_en": "2. Fearless Resolve",
          "detail_hi": "तूफ़ानों व बाधाओं से न डरना",
          "detail_en": "Undaunted by storms",
          "accent": "indigo"
        },
        {
          "id": "hn3",
          "label_hi": "3. प्रगतिशील सोच",
          "label_en": "3. Progressive Vision",
          "detail_hi": "अन्याय व पिछड़ेपन का अंत",
          "detail_en": "Ending injustice & stagnation",
          "accent": "amber"
        },
        {
          "id": "hn4",
          "label_hi": "4. नव-निर्माण",
          "label_en": "4. Nation Building",
          "detail_hi": "अमन, एकता और तरक़्क़ी का संकल्प",
          "detail_en": "Peace, unity & progress",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "hn1",
          "to": "hn2",
          "label_hi": "हौसला",
          "label_en": "Courage"
        },
        {
          "from": "hn2",
          "to": "hn3",
          "label_hi": "चेतना",
          "label_en": "Awareness"
        },
        {
          "from": "hn3",
          "to": "hn4",
          "label_hi": "संकल्प",
          "label_en": "Action"
        }
      ]
    },
    "concept_md_hi": "### परवेज़ शाहिदी: बिहार के गौरवशाली तथ्य\n- **असली नाम:** सैयद इकराम हुसैन (سید اکرام حسین) | **पिता:** सैयद अहमद हुसैन।\n- **जन्म:** 30 सितंबर 1910, **लोदीकटरा, पटना सिटी (बिहार)** | **वफ़ात:** 5 मई 1968 (कोलकाता, तपेदिक/टी.बी. से)।\n- **शिक्षा व सेवा:** पटना यूनिवर्सिटी से उर्दू व फ़ारसी में एम.ए.; कोलकाता यूनिवर्सिटी में उर्दू के प्राध्यापक रहे।\n- **प्रमुख काव्य संग्रह:** **रक़्स-ए-हयात (رقصِ حیات — 1957)** और **तसलीस-ए-हयात (تثلیثِ حیات — 1968)**।\n- **नज़्म का सार:** *\"हम नौजवान हैं\"* एक ओजस्वी देशभक्ति व तरक़्क़ीपसंद नज़्म है जिसमें युवा पीढ़ी घोषणा करती है कि हम ज़िंदगी की बाज़ी हारने वाले नहीं, बल्कि मेहनत, एकता और साहस से नए ज़माने का निर्माण करने वाले हैं।",
    "concept_md_en": "### Parvez Shahidi: Key Board Facts\n- **Real Name:** Syed Ikram Hussain (father: Syed Ahmad Hussain); born **30 September 1910 in Lodikatra, Patna City**; died **5 May 1968 in Kolkata**.\n- **Collections:** *Raqs-e-Hayat* (1957) and *Taslees-e-Hayat* (1968).\n- **Poem Summary:** *Hum Naujawan Hain* celebrates fearless youth rising above obstacles to usher in peace, equality, and national renewal.",
    "exam_tip_hi": "दोनों संग्रहों के आख़िर में **\"हयात (حیات)\"** जुड़ा है — **रक़्स-ए-हयात** और **तसलीस-ए-हयात** = परवेज़ शाहिदी (पटना सिटी, 1910)!",
    "exam_tip_en": "Shortcut: Both collections end in **\"-e-Hayat\"** (*Raqs-e-Hayat*, *Taslees-e-Hayat*) = Parvez Shahidi of Patna City!",
    "glossary_terms": [
      {
        "term_hi": "रक़्स-ए-हयात (رقصِ حیات)",
        "term_en": "Raqs-e-Hayat",
        "pronunciation_hi": "रक़्-से-ह-यात",
        "definition_hi": "जीवन का नृत्य / उल्लास (परवेज़ शाहिदी का प्रथम संग्रह)।",
        "definition_en": "Dance of Life (Parvez Shahidi’s 1957 collection)."
      },
      {
        "term_hi": "तरक़्क़ीपसंद (ترقی پسند)",
        "term_en": "Taraqqi-Pasand",
        "pronunciation_hi": "त-र-क़्क़ी-प-संद",
        "definition_hi": "प्रगतिशील विचारधारा वाला साहित्य।",
        "definition_en": "Progressive literary movement."
      }
    ],
    "quick_check": {
      "q_hi": "परवेज़ शाहिदी का असली नाम क्या था और उनका जन्म पटना के किस मोहल्ले में हुआ?",
      "q_en": "What was Parvez Shahidi’s real name and birthplace neighborhood in Patna?",
      "answer_hi": "असली नाम: **सैयद इकराम हुसैन** | स्थान: **लोदीकटरा, पटना सिटी (1910)**।",
      "answer_en": "Real name: **Syed Ikram Hussain** | Place: **Lodikatra, Patna City (1910)**."
    }
  },
  {
    "id": "urd7-sec3",
    "order": 3,
    "heading_hi": "3. निदा फ़ाज़ली और आधुनिक नज़्म \"बिजली का खम्भा (بجلی کا کھمبا)\"",
    "heading_en": "3. Nida Fazli & Modern Symbolic Poem \"Bijli Ka Khamba\"",
    "analogy_hi": "गाँव के पुराने बरगद के पेड़ के नीचे लोग बैठकर सुख-दुख बाँटते थे, पर आज सड़क के किनारे खड़ा **लोहे का बिजली का खम्भा** रोशनी तो देता है लेकिन उसमें छाया, आत्मीयता या भावना नहीं है। **निदा फ़ाज़ली** की नज़्म यही आधुनिक मशीनी अकेलेपन को दर्शाती है!",
    "analogy_en": "Unlike an old village banyan tree offering shade and companionship, a cold **electric pole (Bijli Ka Khamba)** gives artificial light yet no warmth—Nida Fazli’s emblem for modern urban isolation.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "निदा फ़ाज़ली की नज़्म \"बिजली का खम्भा\" — परंपरा बनाम आधुनिकता",
      "title_en": "Nida Fazli’s \"Bijli Ka Khamba\" — Traditional Warmth vs. Modern Isolation",
      "caption_hi": "मशीनी सभ्यता में इंसानी रिश्तों की दूरी का प्रतीकात्मक चित्रण",
      "caption_en": "Symbolic contrast between warm human bonds and cold mechanization",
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
          "text_hi": "पहले का समाज (अपनापन)",
          "text_en": "Earlier Era (Warmth)",
          "fill": "#0F766E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 92,
          "text_hi": "पेड़ की छाया, पड़ोसियों का मिलना",
          "text_en": "Shade of trees & neighborly care",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 160,
          "y": 120,
          "text_hi": "आसान रिश्ते व सच्ची हमदर्दी",
          "text_en": "Simple bonds & genuine empathy",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 295,
          "y1": 95,
          "x2": 345,
          "y2": 95,
          "stroke": "#B45309",
          "strokeWidth": 2.5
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
          "text_hi": "बिजली का खम्भा (आधुनिक युग)",
          "text_en": "Electric Pole (Modern Age)",
          "fill": "#B45309",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 92,
          "text_hi": "तेज़ चकाचौंध, लोहा और तार",
          "text_en": "Harsh glare, iron & wires",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 480,
          "y": 120,
          "text_hi": "आस-पास भीड़, फिर भी दिल अकेला",
          "text_en": "Crowded cities yet lonely hearts",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### निदा फ़ाज़ली: प्रमुख तथ्य और नज़्म का मर्म\n- **असली नाम:** मुक़्तदा हसन (مقتدا حسن) | **जन्म:** 12 अक्टूबर 1938 (दिल्ली), पर बचपन व शिक्षा **ग्वालियर** में हुई | **वफ़ात:** 2016 (मुंबई)।\n- **प्रमुख काव्य संग्रह:** *लफ़्ज़ों का पुल (لفظوں کا پل)*, *मोर नाच*, *आँख और ख़्वाब के दरमियान*, *खोया हुआ सा कुछ* (साहित्य अकादमी पुरस्कार विजेता)। **ख़ाका (संस्मरण):** *मुलाक़ातें*।\n- **नज़्म \"बिजली का खम्भा\" का भाव:** यह एक **आज़ाद नज़्म** है जो आधुनिक शहरी जीवन के खोखलेपन पर गहरा व्यंग्य करती है। सड़क पर खड़ा लोहे का बिजली का खम्भा बाहर से चमकता है, पर न तो उसमें पेड़ जैसी हरियाली है और न किसी के दुख-सुख में शामिल होने की संवेदना। यह बदलते समय और टूटते मानवीय रिश्तों का जीवंत प्रतीक है।",
    "concept_md_en": "### Nida Fazli: Biography & Poem Core\n- **Real Name:** Muqtada Hasan (1938 Delhi – 2016 Mumbai; raised in Gwalior); Sahitya Akademi awardee.\n- **Collections:** *Lafzon Ka Pul*, *Mor Naach*, *Aankh Aur Khwab Ke Darmiyan*, *Khoya Hua Sa Kuch*.\n- **Poem Summary:** Written in free verse (*Azad Nazm*), *Bijli Ka Khamba* contrasts earlier warmth and community with today’s dazzling yet cold urban isolation.",
    "exam_tip_hi": "ध्यान रखें: निदा फ़ाज़ली का जन्म **दिल्ली (1938)** और शिक्षा **ग्वालियर** में हुई; **बिजली का खम्भा** एक **आज़ाद नज़्म** है और **मुलाक़ातें** उनकी ख़ाका-किताब है।",
    "exam_tip_en": "Remember: Born **Delhi (1938)**, raised **Gwalior**; *Bijli Ka Khamba* is an **Azad Nazm**; *Mulaqatein* is his prose sketches.",
    "glossary_terms": [
      {
        "term_hi": "आज़ाद नज़्म (آزاد نظم)",
        "term_en": "Azad Nazm",
        "pronunciation_hi": "आ-ज़ाद नज़्म",
        "definition_hi": "वह नज़्म जिसमें क़ाफ़िया-रदीफ़ और बराबर मिसरों की पाबंदी न हो, पर लय और गहरा भाव हो।",
        "definition_en": "Free-verse Urdu poem unbound by strict rhyme or equal line length."
      },
      {
        "term_hi": "पाबंद नज़्म (پابند نظم)",
        "term_en": "Paband Nazm",
        "pronunciation_hi": "पा-बंद नज़्म",
        "definition_hi": "वह नज़्म जो छंद (बहर) और क़ाफ़िया के पारंपरिक नियमों का पालन करे।",
        "definition_en": "Classical metrical poem adhering to strict rhyme and meter."
      }
    ],
    "quick_check": {
      "q_hi": "निदा फ़ाज़ली की प्रसिद्ध नज़्म \"बिजली का खम्भा\" नज़्म की किस क़िस्म में आती है?",
      "q_en": "To which category of Nazm does Nida Fazli’s \"Bijli Ka Khamba\" belong?",
      "answer_hi": "**आज़ाद नज़्म (آزاد نظم)**।",
      "answer_en": "**Azad Nazm (Free Verse)**."
    }
  },
  {
    "id": "urd7-sec4",
    "order": 4,
    "heading_hi": "4. नज़्म के प्रकार (पाबंद, मुअर्रा, आज़ाद) और इंडिया गेट का संक्षिप्त परिचय",
    "heading_en": "4. Three Forms of Urdu Nazm & Quick Reference to \"India Gate\"",
    "analogy_hi": "जैसे संगीत में शास्त्रीय राग, लोकगीत और आधुनिक धुन होती है, वैसे ही उर्दू में नज़्म की तीन मुख्य शैलियाँ हैं: **पाबंद नज़्म**, **नज़्म-ए-मुअर्रा** और **आज़ाद नज़्म**।",
    "analogy_en": "Just as music spans classical ragas and modern rhythms, Urdu Nazms take three classic forms: **Paband**, **Muarra**, and **Azad**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उर्दू नज़्म के तीन प्रकार (बोर्ड व्याकरण व साहित्य तालिका)",
      "title_en": "Three Forms of Urdu Nazm (Board Literature Table)",
      "headers_hi": [
        "नज़्म का प्रकार",
        "बहर (छंद)",
        "क़ाफ़िया व मिसरों की लंबाई"
      ],
      "headers_en": [
        "Nazm Type",
        "Meter (Bahr)",
        "Rhyme & Line Length"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाबंद नज़्म (پابند نظم)",
            "निश्चित छंद का पालन",
            "क़ाफ़िया निश्चित व सभी मिसरे बराबर (जैसे मुनाज़िर-ए-फ़ितरत, हम नौजवान हैं)"
          ],
          "cells_en": [
            "Paband Nazm",
            "Strict meter",
            "Fixed rhyme & equal line length (e.g., Munazir-e-Fitrat)"
          ]
        },
        {
          "cells_hi": [
            "नज़्म-ए-मुअर्रा (نظمِ معریٰ)",
            "निश्चित छंद का पालन",
            "मिसरे बराबर, पर क़ाफ़िया नहीं (Blank Verse)"
          ],
          "cells_en": [
            "Nazm-e-Muarra",
            "Strict meter",
            "Equal lines without end-rhyme (Blank Verse)"
          ]
        },
        {
          "cells_hi": [
            "आज़ाद नज़्म (آزاد نظم)",
            "बहर के अर्कान की आज़ादी",
            "मिसरे छोटे-बड़े व क़ाफ़िया की पाबंदी नहीं (जैसे बिजली का खम्भा)"
          ],
          "cells_en": [
            "Azad Nazm",
            "Flexible rhythmic feet",
            "Varying line lengths, no fixed rhyme (e.g., Bijli Ka Khamba)"
          ]
        }
      ]
    },
    "concept_md_hi": "### जगन्नाथ आज़ाद और \"इंडिया गेट\" (त्वरित बोर्ड नोट)\n- **शायर:** जगन्नाथ आज़ाद (1918 ईसा ख़ेल – 2004 दिल्ली); पिता प्रसिद्ध शायर **तिलोक चंद महरूम**।\n- **नज़्म \"इंडिया गेट\":** नई दिल्ली में प्रथम विश्व युद्ध के शहीद भारतीय सैनिकों की याद में अंग्रेज़ हुकूमत द्वारा बनाए गए ऐतिहासिक स्मारक इंडिया गेट की भव्यता और आज़ाद भारत की गौरवगाथा का वर्णन करती है।",
    "concept_md_en": "### Quick Reference: Jagannath Azad’s \"India Gate\"\n- **Poet:** Jagannath Azad (1918–2004; son of poet Tilok Chand Mehroom).\n- **Theme:** Celebrates New Delhi’s iconic war memorial **India Gate**, honoring fallen Indian soldiers and India’s independent spirit.",
    "exam_tip_hi": "BSEB में *\"इंडिया गेट की तामीर किसने की?\"* (अंग्रेज़ों ने) और *\"इंडिया गेट नज़्म के शायर कौन हैं?\"* (जगन्नाथ आज़ाद) भी अक्सर पूछे जाते हैं!",
    "exam_tip_en": "Bonus OMR point: *India Gate* was written by **Jagannath Azad** and built by the **British**.",
    "glossary_terms": [
      {
        "term_hi": "मिसरा (مصرع)",
        "term_en": "Misra",
        "pronunciation_hi": "मिस-रा",
        "definition_hi": "शेर की एक पंक्ति (दो मिसरों से एक शेर बनता है)।",
        "definition_en": "Single hemistich / line of verse."
      },
      {
        "term_hi": "क़ाफ़िया (قافیہ)",
        "term_en": "Qafiya",
        "pronunciation_hi": "क़ा-फ़ि-या",
        "definition_hi": "शेर के अंत में आने वाले हम-आवाज़ (तुकांत) शब्द।",
        "definition_en": "Rhyming word pattern at the end of verses."
      }
    ],
    "quick_check": {
      "q_hi": "जिस नज़्म में मिसरे बराबर हों पर क़ाफ़िया की पाबंदी न हो, उसे क्या कहते हैं?",
      "q_en": "What is a poem with equal metrical lines but no end-rhyme called?",
      "answer_hi": "**नज़्म-ए-मुअर्रा (نظمِ معریٰ / Blank Verse)**।",
      "answer_en": "**Nazm-e-Muarra (Blank Verse)**."
    }
  },
  {
    "id": "urd7-sec5-translation",
    "order": 5,
    "heading_hi": "5. अशआर-दर-अशआर उर्दू → सरल हिंदी व्याख्या व शब्दार्थ (नज़्में भाग-1)",
    "heading_en": "5. Verse-by-Verse Bilingual Explanation & Glossary (Nazmein Part 1)",
    "analogy_hi": "तीनों नज़्मों के प्रतिनिधि अशआर को मूल उर्दू और सरल हिंदी भावार्थ के साथ समझने से आप बोर्ड में किसी भी सप्रसंग तशरीह का सटीक उत्तर लिख सकेंगे।",
    "analogy_en": "Studying signature verses from all three Nazms with clean translations equips you for full-marks Tashreeh questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नज़्में भाग-1 — प्रमुख अशआर एवं सरल हिंदी व्याख्या",
      "title_en": "Nazmein Part 1 — Signature Verses & Explanations",
      "caption_hi": "मुनाज़िर-ए-फ़ितरत, हम नौजवान हैं और बिजली का खम्भा के प्रतिनिधि अंश",
      "caption_en": "Representative lines from all three poems with bilingual translations",
      "headers_hi": [
        "नज़्म व शायर",
        "मूल उर्दू अशआर (اردو)",
        "सरल हिंदी व्याख्या व भावार्थ"
      ],
      "headers_en": [
        "Poem & Poet",
        "Original Urdu Verse",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुनाज़िर-ए-फ़ितरत (चकबस्त)",
            "فطرت کے حسن کا ہر سمت جلوہ عام ہے / کوہ و دمن میں قدرتِ خالق کا نام ہے",
            "प्रकृति के सौंदर्य का प्रकाश चारों ओर फैला है; पर्वतों और घाटियों के हर कण में सृष्टिकर्ता की महिमा झलकती है।"
          ],
          "cells_en": [
            "Munazir-e-Fitrat",
            "فطرت کے حسن کا ہر سمت جلوہ عام ہے / کوہ و دمن میں قدرتِ خالق کا نام ہے",
            "Nature’s beauty shines everywhere; hills and valleys alike proclaim the Creator’s artistry."
          ]
        },
        {
          "cells_hi": [
            "मुनाज़िर-ए-फ़ितरत (झरने-वन)",
            "چشمے ابل رہے ہیں پہاڑوں کی گود سے / سرسبز وادیاں ہیں بھری رنگ و بو سے",
            "पहाड़ों की गोद से निर्मल झरने फूट रहे हैं और हरी-भरी घाटियाँ रंगों व सुगंध से महक रही हैं।"
          ],
          "cells_en": [
            "Munazir-e-Fitrat",
            "چشمے ابل رہے ہیں پہاڑوں کی گود سے / سرسبز وادیاں ہیں بھری رنگ و بو سے",
            "Fresh springs gush from mountain laps, filling green valleys with color and fragrance."
          ]
        },
        {
          "cells_hi": [
            "हम नौजवान हैं (परवेज़ शाहिदी)",
            "ہم نوجوان ہیں، ہم ہیں زمانے کے رہنما / طوفانِ وقت سے بھی کبھی ڈرتے نہیں ہیں ہم",
            "हम नौजवान हैं और नए युग के पथ-प्रदर्शक हैं; हम समय के बड़े से बड़े तूफ़ानों से भी कभी नहीं घबराते।"
          ],
          "cells_en": [
            "Hum Naujawan Hain",
            "ہم نوجوان ہیں، ہم ہیں زمانے کے رہنما / طوفانِ وقت سے بھی کبھی ڈرتے نہیں ہیں ہم",
            "We are the youth, guides of our age; we never fear even the fiercest tempests of time."
          ]
        },
        {
          "cells_hi": [
            "हम नौजवान हैं (नव-निर्माण)",
            "تعمیرِ نو کی شمع جلا کر چلیں گے ہم / ہر ظلمتِ حیات مٹا کر چلیں گے ہم",
            "हम नव-निर्माण का दीपक जलाकर आगे बढ़ेंगे और जीवन के हर अंधकार व अन्याय को मिटा देंगे।"
          ],
          "cells_en": [
            "Hum Naujawan Hain",
            "تعمیرِ نو کی شمع جلا کر چلیں گے ہم / ہر ظلمتِ حیات مٹا کر چلیں گے ہم",
            "Carrying the lamp of renewal, we march forward to banish every shadow of darkness from life."
          ]
        },
        {
          "cells_hi": [
            "बिजली का खम्भा (निदा फ़ाज़ली)",
            "بہت آسان تھی پہلے، مگر اب زندگی دشوار ہے / لوہے کا یہ کھمبا روشنی میں بھی تنہا کھڑا ہے",
            "पहले जीवन और मानवीय रिश्ते सहज थे, पर आधुनिक मशीनी युग में लोहे का बिजली का खम्भा रोशनी के बीच भी अकेलेपन का प्रतीक बन गया है।"
          ],
          "cells_en": [
            "Bijli Ka Khamba",
            "بہت آسان تھی پہلے، مگر اب زندگی دشوار ہے / لوہے کا یہ کھمبا روشنی میں بھی تنہا کھڑا ہے",
            "Life and human bonds were once simple; today the iron electric pole stands lonely even amid bright urban glare."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **कोह-ओ-दमन (کوہ و دمن):** पहाड़ और उसकी तलहटी/घाटियाँ।\n- **चश्मा (چشمہ):** प्राकृतिक जल-स्रोत या झरना।\n- **रहनुमा (رہنما):** मार्गदर्शक, नेता।\n- **तामीर-ए-नौ (تعمیرِ نو):** नव-निर्माण, नया सृजन।\n- **दुश्वार (دشوار):** कठिन, जटिल।",
    "concept_md_en": "### Key Poetic Glossary\n- **Koh-o-Daman:** Mountains and valleys.\n- **Chashma:** Natural spring.\n- **Rahnuma:** Guide / leader.\n- **Tameer-e-Nau:** Reconstruction / renewal.\n- **Dushwaar:** Difficult, harsh.",
    "exam_tip_hi": "तशरीह लिखते समय **चकबस्त = प्रकृति-चित्रण**, **परवेज़ शाहिदी = युवा ओज**, और **निदा फ़ाज़ली = आधुनिक अकेलापन** — इन मूल शब्दों का प्रयोग अवश्य करें।",
    "exam_tip_en": "Anchor every verse explanation with the poet’s core tone: Chakbast (nature), Parvez Shahidi (youth vigor), Nida Fazli (modern solitude).",
    "glossary_terms": [
      {
        "term_hi": "कोह (کوہ)",
        "term_en": "Koh",
        "pronunciation_hi": "कोह",
        "definition_hi": "पर्वत या पहाड़।",
        "definition_en": "Mountain."
      },
      {
        "term_hi": "रहनुमा (رہنما)",
        "term_en": "Rahnuma",
        "pronunciation_hi": "रह्-नु-मा",
        "definition_hi": "सही मार्ग दिखाने वाला नेता या पथ-प्रदर्शक।",
        "definition_en": "Guide or leader."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू शब्द \"कोह (کوہ)\" और \"चश्मा (چشمہ)\" के क्या अर्थ हैं?",
      "q_en": "What do the Urdu poetic words \"Koh\" and \"Chashma\" mean?",
      "answer_hi": "कोह = **पहाड़** | चश्मा = **प्राकृतिक झरना / जल-स्रोत**।",
      "answer_en": "Koh = **Mountain** | Chashma = **Natural spring**."
    }
  },
  {
    "id": "urd7-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "नज़्म खंड से हर वर्ष BSEB में 8 से 10 अंक के वस्तुनिष्ठ व लघु/दीर्घ प्रश्न आते हैं। नीचे दरख़्शाँ के सभी पाठ्यपुस्तक सवालात के प्रामाणिक उत्तर दिए गए हैं।",
    "analogy_en": "Nazmein Part 1 carries 8–10 high-scoring marks in BSEB Urdu. Practice every textbook solution below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नज़्में भाग-1 — पाठ्यपुस्तक अभ्यास उत्तर बैंक",
      "title_en": "Nazmein Part 1 — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "चकबस्त, परवेज़ शाहिदी और निदा फ़ाज़ली के पाठ्यपुस्तक प्रश्नोत्तर",
      "caption_en": "Verified board answers for all three Nazm lessons",
      "headers_hi": [
        "नज़्म व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Poem & Type",
        "Textbook Question",
        "Accurate Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "चकबस्त — VS 1",
            "चकबस्त का पूरा नाम क्या था?",
            "पंडित बृज नारायण चकबस्त।"
          ],
          "cells_en": [
            "Chakbast — VS 1",
            "What was Chakbast’s full name?",
            "Pandit Brij Narayan Chakbast."
          ]
        },
        {
          "cells_hi": [
            "चकबस्त — VS 2",
            "चकबस्त की पैदाइश कब और कहाँ हुई?",
            "1882 ई. में फ़ैज़ाबाद (उ.प्र.) में; इंतिक़ाल 1926 ई. (रायबरेली)।"
          ],
          "cells_en": [
            "Chakbast — VS 2",
            "Birth & death details of Chakbast?",
            "Born 1882 (Faizabad); died 1926 (Rae Bareli)."
          ]
        },
        {
          "cells_hi": [
            "परवेज़ — VS 1",
            "परवेज़ शाहिदी का असली नाम और जन्म-स्थान क्या है?",
            "असली नाम: सैयद इकराम हुसैन; जन्म: 1910 ई., लोदीकटरा (पटना सिटी)।"
          ],
          "cells_en": [
            "Parvez — VS 1",
            "Real name & birthplace of Parvez Shahidi?",
            "Syed Ikram Hussain; born 1910 in Lodikatra, Patna City."
          ]
        },
        {
          "cells_hi": [
            "परवेज़ — VS 2",
            "परवेज़ शाहिदी के दोनों शेरी मजमूओं के नाम लिखें।",
            "(1) रक़्स-ए-हयात (1957) और (2) तसलीस-ए-हयात (1968)।"
          ],
          "cells_en": [
            "Parvez — VS 2",
            "Name both poetry collections of Parvez Shahidi.",
            "Raqs-e-Hayat (1957) and Taslees-e-Hayat (1968)."
          ]
        },
        {
          "cells_hi": [
            "निदा — VS 1",
            "निदा फ़ाज़ली की पैदाइश कब और कहाँ हुई?",
            "12 अक्टूबर 1938 ई. को दिल्ली में (परवरिश ग्वालियर में हुई)।"
          ],
          "cells_en": [
            "Nida — VS 1",
            "When and where was Nida Fazli born?",
            "12 October 1938 in Delhi (raised in Gwalior)."
          ]
        },
        {
          "cells_hi": [
            "निदा — VS 2",
            "निदा फ़ाज़ली के दो शेरी मजमूओं के नाम लिखें।",
            "लफ़्ज़ों का पुल और मोर नाच (तथा आँख और ख़्वाब के दरमियान)।"
          ],
          "cells_en": [
            "Nida — VS 2",
            "Name two poetry books by Nida Fazli.",
            "Lafzon Ka Pul and Mor Naach."
          ]
        },
        {
          "cells_hi": [
            "इंडिया गेट — VS",
            "नज़्म \"इंडिया गेट\" के शायर कौन हैं?",
            "जगन्नाथ आज़ाद (1918–2004)।"
          ],
          "cells_en": [
            "India Gate — VS",
            "Who wrote the poem \"India Gate\"?",
            "Jagannath Azad (1918–2004)."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख 2-अंकीय व 5-अंकीय प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2024):** *नज़्म \"हम नौजवान हैं\" के माध्यम से परवेज़ शाहिदी युवाओं को क्या पैग़ाम देते हैं?*\n   - **उत्तर:** परवेज़ शाहिदी युवाओं को संदेश देते हैं कि वे समाज की सबसे बड़ी ताक़त हैं; उन्हें तूफ़ानों और बाधाओं से डरे बिना एकता, परिश्रम और प्रगतिशील सोच से नए, न्यायपूर्ण राष्ट्र का निर्माण करना चाहिए।\n2. **प्रश्न (2M — BSEB 2023):** *\"बिजली का खम्भा\" नज़्म में निदा फ़ाज़ली ने क्या प्रतीक उभारा है?*\n   - **उत्तर:** बिजली का खम्भा आधुनिक मशीनी युग के अकेलेपन और भावशून्यता का प्रतीक है, जो तेज़ रोशनी देने के बावजूद पारंपरिक पेड़ों जैसी छाया और मानवीय अपनापन नहीं दे पाता।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *नज़्म \"मुनाज़िर-ए-फ़ितरत\" का ख़ुलासा लिखें।*\n   - **उत्तर:** पंडित बृज नारायण चकबस्त की नज़्म *\"मुनाज़िर-ए-फ़ितरत\"* प्रकृति की अनुपम सुंदरता का सजीव चित्रण है। शायर ने देहरादून और पहाड़ी वादियों के ऊँचे पर्वत, हरे-भरे जंगल, कलकल बहते झरने, सुगंधित हवा और पक्षियों के मधुर गीतों को बड़ी कलात्मकता से पिरोया है। चकबस्त बताते हैं कि प्रकृति का हर दृश्य इंसान को शांति और सृष्टिकर्ता की महानता का बोध कराता है।",
    "concept_md_en": "### Key 2M & 5M Model Answers\n1. **Q (2M — BSEB 2024):** *What message does Parvez Shahidi convey in \"Hum Naujawan Hain\"?*\n   - **Ans:** He urges youth to recognize their transformative power, remain fearless before storms, and build a peaceful, progressive society through unity and labor.\n2. **Q (2M — BSEB 2023):** *What does the electric pole symbolize in \"Bijli Ka Khamba\"?*\n   - **Ans:** It symbolizes modern mechanized isolation—bright and towering, yet lacking the shade, warmth, and living empathy of older human bonds.\n3. **Q (5M — BSEB 2022, 2024):** *Summarize Chakbast’s \"Munazir-e-Fitrat\".*\n   - **Ans:** Pandit Brij Narayan Chakbast’s *Munazir-e-Fitrat* celebrates the majesty of natural landscapes—lofty hills, emerald forests, gushing springs, and fragrant breezes—revealing how every element of nature mirrors Divine artistry and soothes the human soul.",
    "exam_tip_hi": "परवेज़ शाहिदी का पटना कनेक्शन (**लोदीकटरा, पटना सिटी, 1910**) बिहार बोर्ड में लगभग हर साल पूछा जाता है!",
    "exam_tip_en": "Parvez Shahidi’s Patna City birthplace (**Lodikatra, 1910**) is a perennial BSEB favorite!",
    "glossary_terms": [
      {
        "term_hi": "तपेदिक (تپِ دق)",
        "term_en": "Tuberculosis",
        "pronunciation_hi": "त-पे-दिक़",
        "definition_hi": "क्षय रोग (टी.बी.), जिससे 1968 में परवेज़ शाहिदी का इंतिक़ाल हुआ।",
        "definition_en": "Tuberculosis."
      },
      {
        "term_hi": "ख़ाका (خاکہ)",
        "term_en": "Khaaka",
        "pronunciation_hi": "ख़ा-का",
        "definition_hi": "व्यक्तित्व का शब्द-चित्र या संस्मरण (निदा फ़ाज़ली की पुस्तक: मुलाक़ातें)।",
        "definition_en": "Literary character sketch / biographical portrait."
      }
    ],
    "quick_check": {
      "q_hi": "निदा फ़ाज़ली के ख़ाकों (संस्मरणों) की प्रसिद्ध पुस्तक का नाम क्या है?",
      "q_en": "What is the title of Nida Fazli’s collection of literary sketches?",
      "answer_hi": "**मुलाक़ातें (ملاقاتیں)**।",
      "answer_en": "**Mulaqatein**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "चकबस्त",
      "fact_hi": "पंडित बृज नारायण चकबस्त (1882 फ़ैज़ाबाद – 1926 रायबरेली, फ़ालिज); नज़्म: मुनाज़िर-ए-फ़ितरत; संग्रह: सुबह-ए-वतन।",
      "fact_en": "Chakbast (1882–1926); Munazir-e-Fitrat; Subh-e-Watan."
    },
    {
      "tag": "परवेज़ शाहिदी",
      "fact_hi": "सैयद इकराम हुसैन (1910 लोदीकटरा, पटना सिटी – 1968 कोलकाता); रक़्स-ए-हयात, तसलीस-ए-हयात; हम नौजवान हैं।",
      "fact_en": "Parvez Shahidi (1910 Patna City – 1968); Raqs-e-Hayat, Taslees-e-Hayat."
    },
    {
      "tag": "निदा फ़ाज़ली",
      "fact_hi": "मुक़्तदा हसन (1938 दिल्ली – 2016 मुंबई; ग्वालियर); लफ़्ज़ों का पुल, मोर नाच, मुलाक़ातें; बिजली का खम्भा।",
      "fact_en": "Nida Fazli (1938–2016); Lafzon Ka Pul, Mor Naach; Bijli Ka Khamba."
    },
    {
      "tag": "इंडिया गेट",
      "fact_hi": "शायर: जगन्नाथ आज़ाद (1918–2004, पिता तिलोक चंद महरूम)।",
      "fact_en": "India Gate by Jagannath Azad (1918–2004)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मुनाज़िर-ए-फ़ितरत के शायर जगन्नाथ आज़ाद और इंडिया गेट के शायर चकबस्त लिख देना।",
      "mistake_en": "Swapping the poets of Munazir-e-Fitrat and India Gate.",
      "fix_hi": "सटीक जोड़ा: **मुनाज़िर-ए-फ़ितरत = चकबस्त** | **इंडिया गेट = जगन्नाथ आज़ाद**!",
      "fix_en": "Exact pairing: **Munazir-e-Fitrat = Chakbast**; **India Gate = Jagannath Azad**."
    },
    {
      "mistake_hi": "निदा फ़ाज़ली का जन्म-स्थान ग्वालियर लिख देना।",
      "mistake_en": "Listing Gwalior as Nida Fazli’s birthplace.",
      "fix_hi": "जन्म **दिल्ली (1938)** में हुआ था, जबकि बचपन और शिक्षा **ग्वालियर** में हुई।",
      "fix_en": "Born in **Delhi (1938)**; grew up and studied in **Gwalior**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "हम नौजवान हैं व मुनाज़िर-ए-फ़ितरत का ख़ुलासा",
      "topic_en": "Summaries of Hum Naujawan Hain & Munazir-e-Fitrat",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "परवेज़ शाहिदी व निदा फ़ाज़ली की जीवनी व पुस्तकें",
      "topic_en": "Biographies & Books of Parvez Shahidi & Nida Fazli",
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
  'bseb-10-mil-ur-ch7',
  3,
  'छात्र नज़्म के तीनों प्रकार समझेंगे तथा चकबस्त, परवेज़ शाहिदी और निदा फ़ाज़ली की नज़्मों का सस्वर वाचन, अशआर की तशरीह व बोर्ड प्रश्नोत्तर कर सकेंगे।',
  'Students will classify Urdu Nazm forms and recite, interpret, and answer board questions on Chakbast, Parvez Shahidi, and Nida Fazli.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "नज़्म के प्रकार व चकबस्त की \"मुनाज़िर-ए-फ़ितरत\"",
    "phase_en": "Nazm Forms & Chakbast’s Munazir-e-Fitrat",
    "teacher_action_hi": "पाबंद, मुअर्रा और आज़ाद नज़्म का अंतर समझाएँ। चकबस्त की नज़्म का सस्वर पाठ कर प्रकृति-सौंदर्य के अशआर की व्याख्या कराएँ।",
    "teacher_action_en": "Teach the 3 Nazm forms and recite Chakbast’s nature verses with vivid word-meaning breakdowns.",
    "student_check_hi": "पूछें: \"चकबस्त का पूरा नाम क्या है?\" और \"मुनाज़िर का अर्थ क्या है?\"",
    "student_check_en": "Check Chakbast’s full name and the meaning of Munazir."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पटना के शायर परवेज़ शाहिदी — \"हम नौजवान हैं\"",
    "phase_en": "Parvez Shahidi’s Hum Naujawan Hain",
    "teacher_action_hi": "लोदीकटरा (पटना सिटी) से जुड़े परवेज़ शाहिदी का परिचय दें और कक्षा में समवेत (कोरस) वाचन से युवा जोश जगाएँ।",
    "teacher_action_en": "Introduce Patna-born Parvez Shahidi and lead an energetic choral reading of Hum Naujawan Hain.",
    "student_check_hi": "परवेज़ शाहिदी के दोनों \"हयात\" मजमूओं के नाम सुनें।",
    "student_check_en": "Verify both \"-e-Hayat\" collection titles."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "निदा फ़ाज़ली की \"बिजली का खम्भा\" व बोर्ड प्रश्नोत्तर",
    "phase_en": "Nida Fazli’s Bijli Ka Khamba & Exam Drill",
    "teacher_action_hi": "पेड़ बनाम बिजली का खम्भा तुलना चित्र ब्लैकबोर्ड पर बनाकर आधुनिक अकेलेपन का प्रतीक समझाएँ और तीनों नज़्मों की क्विज़ कराएँ।",
    "teacher_action_en": "Contrast tree vs. electric pole on the board to unpack modern alienation, then run a rapid Q&A drill.",
    "student_check_hi": "तीनों नज़्मों और इंडिया गेट के शायरों का मौखिक मिलान कराएँ।",
    "student_check_en": "Oral match of all 4 Nazm titles with their poets."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड नज़्म मास्टर चार्ट (भाग-1)",
    "heading_en": "Blackboard Nazm Master Chart (Part 1)",
    "points_hi": [
      "मुनाज़िर-ए-फ़ितरत → पं. बृज नारायण चकबस्त (1882–1926, फ़ैज़ाबाद) | सुबह-ए-वतन",
      "हम नौजवान हैं → परवेज़ शाहिदी (सैयद इकराम हुसैन, 1910 पटना सिटी – 1968) | रक़्स-ए-हयात, तसलीस-ए-हयात",
      "बिजली का खम्भा → निदा फ़ाज़ली (मुक़्तदा हसन, 1938 दिल्ली – 2016) | लफ़्ज़ों का पुल, मोर नाच (आज़ाद नज़्म)",
      "इंडिया गेट → जगन्नाथ आज़ाद (1918–2004)"
    ],
    "points_en": [
      "Munazir-e-Fitrat -> Chakbast (1882–1926) | Subh-e-Watan",
      "Hum Naujawan Hain -> Parvez Shahidi (1910 Patna – 1968) | Raqs-e-Hayat",
      "Bijli Ka Khamba -> Nida Fazli (1938–2016) | Lafzon Ka Pul (Azad Nazm)",
      "India Gate -> Jagannath Azad (1918–2004)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शायर-नज़्म त्वरित मिलान रिले (5 मिनट)",
    "title_en": "Poet-Poem Rapid Relay (5 Min)",
    "materials_hi": "चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalkboard only",
    "steps_hi": "शिक्षक एक नज़्म या किताब का नाम बोलें (जैसे \"रक़्स-ए-हयात\", \"लफ़्ज़ों का पुल\", \"सुबह-ए-वतन\") और छात्र तुरंत शायर व जन्म-शहर बताएँ।",
    "steps_en": "Teacher calls out a poem or book title; students immediately reply with poet and birthplace."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीनों नज़्मों के शायर, असली नाम, जन्म-वर्ष और 2-2 किताबों की सारणी बनाएँ।",
    "task_en": "Create a summary table of all three poets, real names, birth years, and 2 books each."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी 7 मुख़्तसर तरीन और 2 मुख़्तसर प्रश्न हल करें।",
    "task_en": "Solve all 7 very-short and 2 short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"हम नौजवान हैं\" नज़्म आज के बिहार के विद्यार्थियों के लिए क्या संदेश देती है? 6 वाक्य लिखें।",
    "task_en": "Write 6 sentences connecting Hum Naujawan Hain to Bihar’s youth today."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"आज़ाद नज़्म\" का अर्थ \"देश की आज़ादी पर लिखी कविता\" समझ लेते हैं।",
    "misconception_en": "Interpreting \"Azad Nazm\" literally as a poem about political independence.",
    "correction_hi": "स्पष्ट करें कि **आज़ाद नज़्म** काव्य-रूप है जो क़ाफ़िया और बराबर मिसरों की पाबंदी से आज़ाद होती है।",
    "correction_en": "Clarify that Azad Nazm refers to free-verse poetic structure, not the topic of independence."
  },
  {
    "misconception_hi": "चकबस्त और जगन्नाथ आज़ाद की नज़्मों को आपस में बदल देना।",
    "misconception_en": "Mixing Chakbast and Jagannath Azad.",
    "correction_hi": "चकबस्त = मुनाज़िर-ए-फ़ितरत; जगन्नाथ आज़ाद = इंडिया गेट।",
    "correction_en": "Chakbast = Munazir-e-Fitrat; Jagannath Azad = India Gate."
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
    '10000013-0007-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'परवेज़ शाहिदी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'परवेज़ शाहिदी का असली नाम, जन्म-स्थान और दोनों शेरी मजमूए याद करें।',
    'Recall Parvez Shahidi’s real name, birthplace, and both poetry books.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "پرویز شاہیدی — असली नाम, जन्म (वर्ष व पटना मोहल्ला), नज़्म और दोनों मजमूए बताएँ।",
  "front_en": "Parvez Shahidi — Real name, birth year/Patna locality, poem & 2 collections.",
  "back_hi": "सैयद इकराम हुसैन · 1910 (लोदीकटरा, पटना सिटी) – 1968 · नज़्म: हम नौजवान हैं · संग्रह: रक़्स-ए-हयात (1957), तसलीस-ए-हयात (1968)।",
  "back_en": "Syed Ikram Hussain · 1910 (Lodikatra, Patna City) – 1968 · Hum Naujawan Hain · Raqs-e-Hayat, Taslees-e-Hayat.",
  "pronunciation_hi": "सै-यद इ-क-राम हु-सैन · रक़्-से-ह-यात · तस-ली-से-ह-यात",
  "mnemonic_hi": "पटना के परवेज़ → दोनों किताबों में \"हयात\" (रक़्स-ए-हयात व तसलीस-ए-हयात)!",
  "mnemonic_en": "Patna’s Parvez -> both books end in \"-e-Hayat\"!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'चकबस्त व निदा फ़ाज़ली फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'चकबस्त और निदा फ़ाज़ली के असली नाम, जन्म और प्रमुख रचनाएँ याद करें।',
    'Recall real names, birth years, and famous collections of Chakbast and Nida Fazli.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चकबस्त (مناظرِ فطرت) और निदा फ़ाज़ली (بجلی کا کھمبا) — मुख्य तथ्य बताएँ।",
  "front_en": "Chakbast & Nida Fazli — Key facts & books.",
  "back_hi": "चकबस्त: पं. बृज नारायण (1882 फ़ैज़ाबाद – 1926 रायबरेली; सुबह-ए-वतन) · निदा फ़ाज़ली: मुक़्तदा हसन (1938 दिल्ली – 2016; लफ़्ज़ों का पुल, मोर नाच)।",
  "back_en": "Chakbast: Pt. Brij Narayan (1882–1926; Subh-e-Watan) · Nida Fazli: Muqtada Hasan (1938–2016; Lafzon Ka Pul, Mor Naach).",
  "pronunciation_hi": "बृज ना-रा-यण च-क-बस्त · मुक़्-त-दा ह-सन",
  "mnemonic_hi": "चकबस्त = सुबह-ए-वतन (प्रकृति) | निदा = लफ़्ज़ों का पुल (आज़ाद नज़्म)!",
  "mnemonic_en": "Chakbast = Subh-e-Watan | Nida = Lafzon Ka Pul!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'नज़्म व शायर मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की नज़्मों को स्तंभ B के सही शायरों से मिलाएँ:',
    'Match each Nazm in Column A with its exact poet in Column B:',
    NULL, NULL,
    'दरख़्शाँ भाग-2 की चारों प्रसिद्ध नज़्मों के शायर पहचानें।', 'Match all four prescribed Nazms to their poets.',
    'मुनाज़िर-ए-फ़ितरत = चकबस्त, हम नौजवान हैं = परवेज़ शाहिदी, बिजली का खम्भा = निदा फ़ाज़ली, इंडिया गेट = जगन्नाथ आज़ाद।', 'Each Nazm pairs with its exact author.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "नज़्म और शायर मिलाएँ",
  "instruction_en": "Match Nazm titles with their poets",
  "pairs": [
    {
      "id": "u7-m1",
      "left_hi": "मुनाज़िर-ए-फ़ितरत",
      "left_en": "Munazir-e-Fitrat",
      "right_hi": "पंडित बृज नारायण चकबस्त",
      "right_en": "Pandit Brij Narayan Chakbast"
    },
    {
      "id": "u7-m2",
      "left_hi": "हम नौजवान हैं",
      "left_en": "Hum Naujawan Hain",
      "right_hi": "परवेज़ शाहिदी (पटना)",
      "right_en": "Parvez Shahidi (Patna)"
    },
    {
      "id": "u7-m3",
      "left_hi": "बिजली का खम्भा",
      "left_en": "Bijli Ka Khamba",
      "right_hi": "निदा फ़ाज़ली",
      "right_en": "Nida Fazli"
    },
    {
      "id": "u7-m4",
      "left_hi": "इंडिया गेट",
      "left_en": "India Gate",
      "right_hi": "जगन्नाथ आज़ाद",
      "right_en": "Jagannath Azad"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "हम नौजवान हैं परवेज़ शाहिदी की प्रसिद्ध नज़्म है"',
    'Assemble the sentence linking "Hum Naujawan Hain" to Parvez Shahidi:',
    NULL, NULL,
    '"हम नौजवान हैं" से वाक्य शुरू करें।', 'Start with "हम नौजवान हैं" and finish with "नज़्म है".',
    'सही वाक्य: "हम नौजवान हैं परवेज़ शाहिदी की प्रसिद्ध नज़्म है"।', 'Correct sentence: "हम नौजवान हैं परवेज़ शाहिदी की प्रसिद्ध नज़्म है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "परवेज़ शाहिदी की नज़्म पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Parvez Shahidi’s poem",
  "grammar_formula": "नज़्म का नाम + शायर की + प्रसिद्ध नज़्म + है",
  "tokens": [
    "हम",
    "नौजवान",
    "हैं",
    "परवेज़",
    "शाहिदी",
    "की",
    "प्रसिद्ध",
    "नज़्म",
    "है"
  ],
  "distractors": [
    "ग़ालिब",
    "मर्सिया"
  ],
  "correct_sentence": "हम नौजवान हैं परवेज़ शाहिदी की प्रसिद्ध नज़्म है",
  "pronunciation_hi": "हम नौ-ज-वान हैं प-र-वेज़ शा-हि-दी की प्र-सि-द्ध नज़्म है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "निदा फ़ाज़ली की नज़्म बिजली का खम्भा आज़ाद नज़्म है"',
    'Assemble the sentence identifying the poetic form of "Bijli Ka Khamba":',
    NULL, NULL,
    '"निदा फ़ाज़ली की नज़्म" से शुरू करें और "आज़ाद नज़्म है" अंत में रखें।', 'Begin with "निदा फ़ाज़ली की नज़्म" and end with "आज़ाद नज़्म है".',
    'सही वाक्य: "निदा फ़ाज़ली की नज़्म बिजली का खम्भा आज़ाद नज़्म है"।', 'Correct sentence: "निदा फ़ाज़ली की नज़्म बिजली का खम्भा आज़ाद नज़्म है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिजली का खम्भा की काव्य-शैली पर वाक्य सजाएँ",
  "prompt_en": "Build the sentence on Bijli Ka Khamba’s poetic form",
  "grammar_formula": "शायर की नज़्म + शीर्षक + आज़ाद नज़्म है",
  "tokens": [
    "निदा",
    "फ़ाज़ली",
    "की",
    "नज़्म",
    "बिजली",
    "का",
    "खम्भा",
    "आज़ाद",
    "नज़्म",
    "है"
  ],
  "distractors": [
    "क़सीदा",
    "अफ़साना"
  ],
  "correct_sentence": "निदा फ़ाज़ली की नज़्म बिजली का खम्भा आज़ाद नज़्म है",
  "pronunciation_hi": "नि-दा फ़ा-ज़-ली की नज़्म बि-ज-ली का ख-म्भा आ-ज़ाद नज़्म है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'संदर्भ प्रयोगशाला (नज़्म)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड परीक्षा में "पाबंद नज़्म और आज़ाद नज़्म में क्या अंतर है?" का सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Pick the best BSEB 2-mark answer distinguishing Paband Nazm and Azad Nazm:',
    NULL, NULL,
    'क़ाफ़िया व बराबर मिसरों की पाबंदी बनाम मुक्त संरचना वाला उत्तर खोजें।', 'Look for strict rhyme/equal lines vs. flexible free-verse form.',
    'पाबंद नज़्म में छंद, क़ाफ़िया व बराबर मिसरों की पाबंदी होती है, जबकि आज़ाद नज़्म में क़ाफ़िया व बराबर मिसरों की पाबंदी नहीं होती।', 'Accurately defining structural rules of Paband vs. Azad Nazm secures full marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: पाबंद नज़्म बनाम आज़ाद नज़्म",
  "scene_title_en": "BSEB Rubric Check: Paband vs. Azad Nazm",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which answer meets the exact BSEB 2-mark standard?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "पाबंद नज़्म जेल में लिखी जाती है और आज़ाद नज़्म देश की आज़ादी के बाद लिखी जाती है।",
      "label_en": "Paband Nazm is written in prison and Azad Nazm after independence."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "पाबंद नज़्म में केवल दो शब्द होते हैं और आज़ाद नज़्म गद्य (अफ़साना) है।",
      "label_en": "Paband Nazm has two words and Azad Nazm is prose fiction."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "पाबंद नज़्म में बहर (छंद), क़ाफ़िया और बराबर मिसरों की पाबंदी होती है (जैसे मुनाज़िर-ए-फ़ितरत), जबकि आज़ाद नज़्म में क़ाफ़िया व बराबर मिसरों की पाबंदी नहीं होती (जैसे बिजली का खम्भा)।",
      "label_en": "Paband Nazm follows strict meter, rhyme, and equal line lengths (e.g., Munazir-e-Fitrat), whereas Azad Nazm frees lines from fixed rhyme and equal length (e.g., Bijli Ka Khamba)."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "पाबंद और आज़ाद नज़्म दोनों में कोई अंतर नहीं होता।",
      "label_en": "There is no structural difference between Paband and Azad Nazm."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'चकबस्त जन्म MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पंडित बृज नारायण चकबस्त की पैदाइश किस वर्ष और किस शहर में हुई थी?',
    'In which year and city was Pandit Brij Narayan Chakbast born?',
    $json$[{"key":"A","text_hi":"1882 ई., फ़ैज़ाबाद","text_en":"1882, Faizabad"},{"key":"B","text_hi":"1910 ई., पटना","text_en":"1910, Patna"},{"key":"C","text_hi":"1938 ई., दिल्ली","text_en":"1938, Delhi"},{"key":"D","text_hi":"1869 ई., दरभंगा","text_en":"1869, Darbhanga"}]$json$::jsonb, 'A',
    '1882 में फ़ैज़ाबाद में जन्मे और 1926 में रायबरेली में वफ़ात पाई।', 'Born in Faizabad in 1882; passed away in 1926.',
    'पंडित बृज नारायण चकबस्त का जन्म 1882 ई. में फ़ैज़ाबाद (उ.प्र.) में हुआ था।', 'Chakbast was born in Faizabad in 1882.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'परवेज़ शाहिदी जन्म-स्थान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"हम नौजवान हैं" के शायर परवेज़ शाहिदी बिहार के किस शहर में पैदा हुए थे?',
    'In which city of Bihar was Parvez Shahidi born?',
    $json$[{"key":"A","text_hi":"गया","text_en":"Gaya"},{"key":"B","text_hi":"पटना सिटी (लोदीकटरा, 1910)","text_en":"Patna City (Lodikatra, 1910)"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"मुज़फ़्फ़रपुर","text_en":"Muzaffarpur"}]$json$::jsonb, 'B',
    'पटना सिटी का ऐतिहासिक मोहल्ला लोदीकटरा।', 'Lodikatra neighborhood in historic Patna City.',
    'परवेज़ शाहिदी 1910 ई. में लोदीकटरा (पटना सिटी) में पैदा हुए थे।', 'Parvez Shahidi was born in Lodikatra, Patna City in 1910.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'निदा फ़ाज़ली नज़्म MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'दरख़्शाँ भाग-2 में शामिल नज़्म "बिजली का खम्भा (بجلی کا کھمبا)" के शायर कौन हैं?',
    'Who composed the prescribed poem "Bijli Ka Khamba"?',
    $json$[{"key":"A","text_hi":"चकबस्त","text_en":"Chakbast"},{"key":"B","text_hi":"परवेज़ शाहिदी","text_en":"Parvez Shahidi"},{"key":"C","text_hi":"निदा फ़ाज़ली (ندا فاضلی)","text_en":"Nida Fazli"},{"key":"D","text_hi":"जगन्नाथ आज़ाद","text_en":"Jagannath Azad"}]$json$::jsonb, 'C',
    'इनका असली नाम मुक़्तदा हसन था और इन्होंने "लफ़्ज़ों का पुल" लिखी।', 'His real name was Muqtada Hasan, author of Lafzon Ka Pul.',
    'आधुनिक आज़ाद नज़्म "बिजली का खम्भा" निदा फ़ाज़ली की प्रसिद्ध रचना है।', 'Bijli Ka Khamba was written by Nida Fazli.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'तसलीस-ए-हयात MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'शेरी मजमूआ "रक़्स-ए-हयात" और "तसलीस-ए-हयात" किस शायर के हैं?',
    'Who authored the poetry collections "Raqs-e-Hayat" and "Taslees-e-Hayat"?',
    $json$[{"key":"A","text_hi":"निदा फ़ाज़ली","text_en":"Nida Fazli"},{"key":"B","text_hi":"चकबस्त","text_en":"Chakbast"},{"key":"C","text_hi":"शबनम कमाली","text_en":"Shabnam Kamali"},{"key":"D","text_hi":"परवेज़ शाहिदी","text_en":"Parvez Shahidi"}]$json$::jsonb, 'D',
    '"हम नौजवान हैं" के पटना-निवासी शायर।', 'The Patna-born poet of "Hum Naujawan Hain".',
    'रक़्स-ए-हयात (1957) और तसलीस-ए-हयात (1968) परवेज़ शाहिदी के दोनों प्रमुख काव्य-संग्रह हैं।', 'Both collections belong to Parvez Shahidi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'चकबस्त बीमारी MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    '1926 ई. में रायबरेली में चकबस्त का इंतिक़ाल किस बीमारी के कारण हुआ था?',
    'Which illness caused Chakbast’s untimely passing in Rae Bareli in 1926?',
    $json$[{"key":"A","text_hi":"फ़ालिज / लकवा (فالج)","text_en":"Paralysis (Faalij)"},{"key":"B","text_hi":"हैज़ा","text_en":"Cholera"},{"key":"C","text_hi":"मलेरिया","text_en":"Malaria"},{"key":"D","text_hi":"चेचक","text_en":"Smallpox"}]$json$::jsonb, 'A',
    'रायबरेली रेलवे स्टेशन पर अचानक आघात (लकवा) लगा था।', 'He suffered a sudden paralytic stroke at Rae Bareli station.',
    'चकबस्त का इंतिक़ाल 1926 में रायबरेली में फ़ालिज (लकवा) की बीमारी से हुआ।', 'Chakbast died of paralysis (Faalij) in 1926.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'Exam Pool: परवेज़ असली नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'परवेज़ शाहिदी का असली नाम क्या था?',
    'What was Parvez Shahidi’s real name?',
    $json$[{"key":"A","text_hi":"मुस्तफ़ा रज़ा","text_en":"Mustafa Raza"},{"key":"B","text_hi":"सैयद इकराम हुसैन (سید اکرام حسین)","text_en":"Syed Ikram Hussain"},{"key":"C","text_hi":"मुक़्तदा हसन","text_en":"Muqtada Hasan"},{"key":"D","text_hi":"सैयद मुजीबुर्रहमान","text_en":"Syed Mujibur Rahman"}]$json$::jsonb, 'B',
    'उनके पिता का नाम सैयद अहमद हुसैन था।', 'Son of Syed Ahmad Hussain of Patna City.',
    'परवेज़ शाहिदी का असली नाम सैयद इकराम हुसैन था।', 'Parvez Shahidi’s real name was Syed Ikram Hussain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'Exam Pool: निदा असली नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रसिद्ध शायर निदा फ़ाज़ली का असली नाम क्या था?',
    'What was poet Nida Fazli’s real name?',
    $json$[{"key":"A","text_hi":"सैयद अहमद शाह","text_en":"Syed Ahmad Shah"},{"key":"B","text_hi":"असदुल्लाह ख़ाँ","text_en":"Asadullah Khan"},{"key":"C","text_hi":"मुक़्तदा हसन (مقتدا حسن)","text_en":"Muqtada Hasan"},{"key":"D","text_hi":"तसद्दुक़ हुसैन ख़ाँ","text_en":"Tasadduq Hussain Khan"}]$json$::jsonb, 'C',
    '1938 में दिल्ली में जन्मे व ग्वालियर में पले-बढ़े शायर का मूल नाम।', 'Original name of the Delhi-born, Gwalior-raised poet.',
    'निदा फ़ाज़ली का असली नाम मुक़्तदा हसन था।', 'Nida Fazli’s real name was Muqtada Hasan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'Exam Pool: इंडिया गेट शायर', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'प्रसिद्ध नज़्म "इंडिया गेट" के शायर कौन हैं?',
    'Who wrote the prescribed poem "India Gate"?',
    $json$[{"key":"A","text_hi":"चकबस्त","text_en":"Chakbast"},{"key":"B","text_hi":"निदा फ़ाज़ली","text_en":"Nida Fazli"},{"key":"C","text_hi":"परवेज़ शाहिदी","text_en":"Parvez Shahidi"},{"key":"D","text_hi":"जगन्नाथ आज़ाद (جگن ناتھ آزاد)","text_en":"Jagannath Azad"}]$json$::jsonb, 'D',
    'उनके पिता मशहूर शायर तिलोक चंद महरूम थे।', 'Son of famed Urdu poet Tilok Chand Mehroom.',
    'नज़्म "इंडिया गेट" जगन्नाथ आज़ाद (1918–2004) ने लिखी है।', 'Jagannath Azad authored the poem India Gate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'चकबस्त की नज़्म "मुनाज़िर-ए-फ़ितरत" की दो प्रमुख विशेषताएँ लिखें।',
    'State two chief literary features of Chakbast’s "Munazir-e-Fitrat".',
    NULL, NULL,
    'सजीव प्रकृति-चित्रण और क़ुदरत में सृष्टिकर्ता के सौंदर्य का दर्शन लिखें।', 'Highlight vivid nature imagery and reverence for Divine artistry.',
    NULL, NULL,
    'पंडित बृज नारायण चकबस्त की नज़्म **"मुनाज़िर-ए-फ़ितरत"** की दो प्रमुख विशेषताएँ हैं:
1. **सजीव प्रकृति-चित्रण:** पहाड़ों, हरे-भरे जंगलों, बहते झरनों और सुगंधित वादियों का अत्यंत चित्रमय व मधुर वर्णन।
2. **आध्यात्मिक अनुभूति:** प्रकृति की हर सुंदर रचना के माध्यम से सृष्टिकर्ता की कारीगरी और मानसिक शांति का अनुभव।', 'Two standout qualities of Chakbast’s **"Munazir-e-Fitrat"** are:
1. **Vivid Natural Imagery:** Paints mountains, lush forests, springs, and fragrant valleys with luminous musicality.
2. **Spiritual Wonder:** Reveals the Creator’s artistry within every facet of the natural world.',
    $json$[{"cue_hi":"पहाड़, झरने व वादियों का सजीव चित्रण","cue_en":"Vivid hills, springs & valleys"},{"cue_hi":"प्रकृति में ख़ालिक़ की कारीगरी व शांति","cue_en":"Creator’s beauty & inner peace"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सजीव प्रकृति-चित्रण का उल्लेख","criterion_en":"Highlights vivid nature depiction"},{"step_no":2,"marks":1,"criterion_hi":"सृष्टिकर्ता की सुंदरता व काव्य-प्रभाव स्पष्ट करने पर","criterion_en":"Notes spiritual wonder and poetic appeal"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0007-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch7', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'परवेज़ शाहिदी की नज़्म "हम नौजवान हैं" का ख़ुलासा लिखते हुए निदा फ़ाज़ली की "बिजली का खम्भा" से उसका वैचारिक अंतर स्पष्ट करें।',
    'Summarize Parvez Shahidi’s "Hum Naujawan Hain" and contrast its mood with Nida Fazli’s "Bijli Ka Khamba".',
    NULL, NULL,
    'परवेज़ शाहिदी परिचय + हम नौजवान हैं का सार + निदा फ़ाज़ली का प्रतीक + तुलनात्मक निष्कर्ष।', 'Cover Parvez Shahidi, summary of Hum Naujawan Hain, Nida Fazli’s symbolism, and contrast.',
    NULL, NULL,
    'दरख़्शाँ भाग-2 की दोनों नज़्में — **"हम नौजवान हैं"** और **"बिजली का खम्भा"** — जीवन के दो अलग-अलग पहलुओं को उभारती हैं:

1. **परवेज़ शाहिदी और "हम नौजवान हैं":** पटना सिटी (लोदीकटरा, 1910) में जन्मे परवेज़ शाहिदी (*रक़्स-ए-हयात, तसलीस-ए-हयात*) ने इस पाबंद नज़्म में युवाओं के अदम्य साहस और देश-निर्माण के जोश को स्वर दिया है। युवा घोषणा करते हैं कि वे समय के तूफ़ानों से डरे बिना नव-निर्माण का दीप जलाकर अन्याय और अंधकार को मिटा देंगे।
2. **निदा फ़ाज़ली और "बिजली का खम्भा":** मुक़्तदा हसन यानी निदा फ़ाज़ली (1938–2016) ने इस आज़ाद नज़्म में आधुनिक शहरी मशीनीकरण के भीतर बढ़ते इंसानी अकेलेपन को दिखाया है। सड़क किनारे खड़ा लोहे का खम्भा तेज़ रोशनी तो देता है पर उसमें पुराने पेड़ों जैसी छाया और मानवीय गर्माहट नहीं है।
3. **वैचारिक अंतर:** जहाँ *हम नौजवान हैं* सामूहिक जोश, आशावाद और क्रांतिकारी संकल्प की नज़्म है, वहीं *बिजली का खम्भा* आधुनिक जीवन के अकेलेपन पर शांत, संवेदनशील आत्मचिंतन है।', 'Both prescribed poems — **"Hum Naujawan Hain"** and **"Bijli Ka Khamba"** — illuminate contrasting dimensions of modern life:

1. **Parvez Shahidi’s "Hum Naujawan Hain":** Composed by Patna-born poet Parvez Shahidi (*Raqs-e-Hayat*, *Taslees-e-Hayat*), this metrical poem energizes youth with fearless resolve to overcome storms, banish darkness, and build a progressive, united nation.
2. **Nida Fazli’s "Bijli Ka Khamba":** Written in free verse (*Azad Nazm*) by Nida Fazli (Muqtada Hasan), the poem uses a stark iron electric pole to symbolize mechanized urban loneliness—radiating harsh light without the shade or warmth of human closeness.
3. **Thematic Contrast:** *Hum Naujawan Hain* rings with collective optimism and action, while *Bijli Ka Khamba* offers quiet reflection on emotional alienation in modern cities.',
    $json$[{"cue_hi":"परवेज़ शाहिदी (पटना, 1910) → हम नौजवान हैं (पाबंद नज़्म)","cue_en":"Parvez Shahidi -> Hum Naujawan Hain"},{"cue_hi":"युवा शक्ति, साहस व नव-निर्माण का संदेश","cue_en":"Youth courage & nation building"},{"cue_hi":"निदा फ़ाज़ली (1938) → बिजली का खम्भा (आज़ाद नज़्म)","cue_en":"Nida Fazli -> Bijli Ka Khamba (Azad Nazm)"},{"cue_hi":"सामूहिक उत्साह बनाम आधुनिक शहरी अकेलापन","cue_en":"Collective vigor vs. modern solitude"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परवेज़ शाहिदी का प्रामाणिक परिचय","criterion_en":"Accurate intro to Parvez Shahidi"},{"step_no":2,"marks":1.5,"criterion_hi":"\"हम नौजवान हैं\" का स्पष्ट ख़ुलासा","criterion_en":"Clear summary of Hum Naujawan Hain"},{"step_no":3,"marks":1.5,"criterion_hi":"निदा फ़ाज़ली की \"बिजली का खम्भा\" का प्रतीकात्मक अर्थ","criterion_en":"Explains symbolism of Bijli Ka Khamba"},{"step_no":4,"marks":1,"criterion_hi":"दोनों नज़्मों का वैचारिक व शैलीगत अंतर","criterion_en":"Contrasts tone and poetic form cleanly"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-10-MIL-UR-CH8 — Nazmein Part 2, Marsiya & Masnavi: Khada Dinner, Marsiya-e-Ghalib & Shauq Lakhnavi
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: खड़ा डिनर, मर्सिया-ए-ग़ालिब व मसनवी",
  "title_en": "30-Second Mindmap: Khada Dinner, Marsiya & Masnavi",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd8-root",
    "label_hi": "کھڑا ڈنر، مرثیہ اور مثنوی",
    "label_en": "Satire, Elegy & Narrative Verse",
    "subtitle_hi": "दरख़्शाँ-2 · ज़रीफ़ाना नज़्म, मर्सिया और मसनवी",
    "subtitle_en": "Darakhshan-2 · Humorous Nazm, Marsiya & Masnavi"
  },
  "branches": [
    {
      "id": "urd8-b1",
      "label_hi": "1. खड़ा डिनर (सैयद मोहम्मद जाफ़री)",
      "label_en": "1. Khada Dinner (S.M. Jafri)",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd8-b1a",
          "label_hi": "जन्म: 1905 (लाहौर) | वफ़ात: 1976 | संग्रह: शोख़ी-ए-तहरीर (شوخیِ تحریر)",
          "label_en": "Born 1905 (Lahore), Died 1976 | Collection: Shokhi-e-Tahrir"
        },
        {
          "id": "urd8-b1b",
          "label_hi": "विधा: ज़रीफ़ाना / मज़ाहिया नज़्म — पश्चिमी बफ़े (खड़े होकर खाने) की प्रथा पर तीखा व्यंग्य",
          "label_en": "Genre: Zarifana (satirical/humorous) poem mocking standing buffet parties"
        }
      ]
    },
    {
      "id": "urd8-b2",
      "label_hi": "2. मर्सिया-ए-ग़ालिब (आरिफ़ की मौत पर)",
      "label_en": "2. Ghalib’s Marsiya on Aarif",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd8-b2a",
          "label_hi": "शख़्सी मर्सिया: भांजे ज़ैनुल आबिदीन ख़ाँ \"आरिफ़\" (निधन 1852) की असमय मृत्यु पर शोकगीत",
          "label_en": "Personal elegy on adopted nephew Zain-ul-Abideen Khan Aarif (died 1852)"
        },
        {
          "id": "urd8-b2b",
          "label_hi": "अमर मतला: \"लाज़िम था कि देखो मेरा रस्ता कोई दिन और / तन्हा गए क्यों अब रहो तन्हा कोई दिन और\"",
          "label_en": "Immortal opening: \"Lazim tha ke dekho mera rasta koi din aur...\""
        }
      ]
    },
    {
      "id": "urd8-b3",
      "label_hi": "3. मर्सिया के 8 अज्ज़ा-ए-तरकीबी",
      "label_en": "3. Classical Karbalai Marsiya",
      "color": "#B45309",
      "children": [
        {
          "id": "urd8-b3a",
          "label_hi": "करबलाई मर्सिया के उस्ताद: मीर अनीस और मिर्ज़ा दबीर (6-पंक्ति मुसद्दस शैली)",
          "label_en": "Masters of Karbalai Marsiya: Mir Anis & Mirza Dabeer (Musaddas)"
        },
        {
          "id": "urd8-b3b",
          "label_hi": "8 अंग: चेहरा, सरापा, रुख़्सत, आमद, रजज़, जंग, शहादत, बैन",
          "label_en": "8 parts: Chehra, Sarapa, Rukhsat, Aamad, Rajaz, Jang, Shahadat, Bain"
        }
      ]
    },
    {
      "id": "urd8-b4",
      "label_hi": "4. मसनवी व शौक़ लखनवी",
      "label_en": "4. Masnavi & Shauq Lakhnavi",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd8-b4a",
          "label_hi": "शौक़ लखनवी (असली नाम: तसद्दुक़ हुसैन ख़ाँ, 1783–1871): ज़हर-ए-इश्क़, फ़रेब-ए-इश्क़, बहार-ए-इश्क़",
          "label_en": "Shauq Lakhnavi (Tasadduq Hussain Khan, 1783–1871): Zahr-e-Ishq"
        },
        {
          "id": "urd8-b4b",
          "label_hi": "अन्य अमर मसनवियाँ: सहरुल-बयान (मीर हसन), गुलज़ार-ए-नसीम (दयाशंकर नसीम), क़दम राव पदम राव (पहली)",
          "label_en": "Also: Sehr-ul-Bayan (Mir Hasan), Gulzar-e-Naseem (Naseem), first: Qadam Rao Padam Rao"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd8-sec1",
    "order": 1,
    "heading_hi": "1. सैयद मोहम्मद जाफ़री की ज़रीफ़ाना नज़्म \"खड़ा डिनर (کھڑا ڈنر)\"",
    "heading_en": "1. Syed Mohammad Jafri’s Satirical Gem \"Khada Dinner\"",
    "analogy_hi": "बिहार की शादियों में पहले पंगत या दस्तरख़्वान पर आराम से बैठकर भोजन परोसा जाता था। आजकल बफ़े (Buffet) सिस्टम में लोग प्लेट हाथ में थामे भीड़ में खड़े होकर खाते हैं — इसी आधुनिक दिखावे पर **सैयद मोहम्मद जाफ़री** ने हँसी-हँसी में करारा व्यंग्य किया है!",
    "analogy_en": "Contrasting traditional seated hospitality with crowded modern buffet parties where guests juggle plates standing up, **Syed Mohammad Jafri** delivers sharp yet good-humored social satire.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "तीन काव्य विधाएँ: ज़रीफ़ाना नज़्म, मर्सिया और मसनवी (बोर्ड तालिका)",
      "title_en": "Three Urdu Poetic Genres: Satire, Elegy & Narrative Masnavi",
      "headers_hi": [
        "विधा (صنف)",
        "शाब्दिक व साहित्यिक अर्थ",
        "दरख़्शाँ-2 उदाहरण व शायर"
      ],
      "headers_en": [
        "Genre",
        "Core Literary Meaning",
        "Darakhshan-2 Work & Poet"
      ],
      "rows": [
        {
          "cells_hi": [
            "ज़रीफ़ाना / मज़ाहिया नज़्म",
            "हास्य व व्यंग्य के माध्यम से सामाजिक सुधार व मनोरंजन",
            "खड़ा डिनर — सैयद मोहम्मद जाफ़री (शोख़ी-ए-तहरीर)"
          ],
          "cells_en": [
            "Zarifana Nazm",
            "Humorous & satirical verse critiquing social follies",
            "Khada Dinner — Syed Mohammad Jafri (Shokhi-e-Tahrir)"
          ]
        },
        {
          "cells_hi": [
            "मर्सिया (مرثیہ)",
            "किसी की मृत्यु पर शोक व गुणगान करने वाली कविता (रसा शब्द से)",
            "आरिफ़ की मौत पर — मिर्ज़ा ग़ालिब (शख़्सी मर्सिया)"
          ],
          "cells_en": [
            "Marsiya (Elegy)",
            "Poem of mourning & tribute (from Arabic \"Rasa\")",
            "Aarif Ki Maut Par — Mirza Ghalib (Personal Marsiya)"
          ]
        },
        {
          "cells_hi": [
            "मसनवी (مثنوی)",
            "लंबी कथात्मक कविता जिसके हर शेर के दोनों मिसरे हम-क़ाफ़िया हों",
            "ज़हर-ए-इश्क़ — शौक़ लखनवी (तसद्दुक़ हुसैन ख़ाँ)"
          ],
          "cells_en": [
            "Masnavi",
            "Long narrative poem in rhyming couplets (AA BB CC)",
            "Zahr-e-Ishq — Shauq Lakhnavi (Tasadduq Hussain Khan)"
          ]
        }
      ]
    },
    "concept_md_hi": "### \"खड़ा डिनर\" के मुख्य बोर्ड बिंदु\n- **शायर:** सैयद मोहम्मद जाफ़री (जन्म: **1905 ई., लाहौर**; पिता: सैयद मोहम्मद अली जाफ़री; इंतिक़ाल: **1976 ई.**)।\n- **मशहूर मजमूआ:** **शोख़ी-ए-तहरीर (شوخیِ تحریر)**।\n- **व्यंग्य का विषय:** शायर ने आधुनिक \"बफ़े डिनर\" (खड़े होकर खाने की दावत) पर मज़ेदार चुटकी ली है। मेहमान ऐसे टूट पड़ते हैं मानो खाने पर हमला हो रहा हो; कोई प्लेट सँभालता है, कोई सालन गिरने से बचाता है और मेज़बान की आरामदेह तहज़ीब ग़ायब हो जाती है। शायर ने अंग्रेज़ी नक़ल की जगह भारतीय अतिथि-सत्कार की सहजता को याद दिलाया है।",
    "concept_md_en": "### Key Board Notes on \"Khada Dinner\"\n- **Poet:** Syed Mohammad Jafri (1905 Lahore – 1976); celebrated collection *Shokhi-e-Tahrir*.\n- **Satirical Core:** Playfully mocks standing buffet dinners where guests battle over plates and gravy spills, critiquing blind imitation of Western habits over graceful Eastern hospitality.",
    "exam_tip_hi": "100% OMR प्रश्न: *\"खड़ा डिनर कैसी नज़्म है?\"* — **ज़रीफ़ाना / मज़ाहिया नज़्म**; संग्रह = **शोख़ी-ए-तहरीर**; जन्म = **1905 (लाहौर)**।",
    "exam_tip_en": "Top OMR hits: *Khada Dinner* = **Zarifana (humorous) poem**; book = **Shokhi-e-Tahrir**; born **1905 (Lahore)**.",
    "glossary_terms": [
      {
        "term_hi": "ज़रीफ़ाना (ظریفانہ)",
        "term_en": "Zarifana",
        "pronunciation_hi": "ज़-री-फ़ा-ना",
        "definition_hi": "हास्य, विनोद और चुटीले व्यंग्य से भरपूर।",
        "definition_en": "Witty, humorous, and gently satirical."
      },
      {
        "term_hi": "शोख़ी-ए-तहरीर",
        "term_en": "Shokhi-e-Tahrir",
        "pronunciation_hi": "शो-ख़ी-ए-तह्-रीर",
        "definition_hi": "लेखन की चुलबुलाहट और हास्य-चमक (जाफ़री का संग्रह)।",
        "definition_en": "Playfulness of writing (Jafri’s book title)."
      }
    ],
    "quick_check": {
      "q_hi": "सैयद मोहम्मद जाफ़री के प्रसिद्ध हास्य काव्य-संग्रह का नाम क्या है?",
      "q_en": "Name Syed Mohammad Jafri’s famous humorous poetry collection.",
      "answer_hi": "**शोख़ी-ए-तहरीर (شوخیِ تحریر)**।",
      "answer_en": "**Shokhi-e-Tahrir**."
    }
  },
  {
    "id": "urd8-sec2",
    "order": 2,
    "heading_hi": "2. मिर्ज़ा ग़ालिब का शख़्सी मर्सिया \"आरिफ़ की मौत पर\" और मर्सिया के 8 अंग",
    "heading_en": "2. Mirza Ghalib’s Personal Elegy on Aarif & The 8 Parts of Marsiya",
    "analogy_hi": "मिर्ज़ा ग़ालिब की अपनी कोई संतान जीवित नहीं रही थी; उन्होंने अपनी पत्नी के भांजे **ज़ैनुल आबिदीन ख़ाँ \"आरिफ़\"** को सगे बेटे की तरह पाला था। जब 1852 में आरिफ़ की जवानी में मृत्यु हो गई, तो ग़ालिब का टूटा दिल अमर शोकगीत (**मर्सिया**) बनकर फूट पड़ा!",
    "analogy_en": "Having lost all seven of his own infants, Mirza Ghalib raised his wife’s nephew **Zain-ul-Abideen Khan Aarif** as a son. Aarif’s untimely death in 1852 inspired one of Urdu’s most tender personal elegies.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मर्सिया के दो भेद और करबलाई मर्सिया के 8 अज्ज़ा-ए-तरकीबी",
      "title_en": "Two Types of Marsiya & 8 Structural Parts",
      "direction": "LR",
      "steps": [
        {
          "id": "m1",
          "label_hi": "1. चेहरा व सरापा",
          "label_en": "1. Chehra & Sarapa",
          "detail_hi": "वातावरण व नायक का रूप-वर्णन",
          "detail_en": "Prelude & physical portrait",
          "accent": "slate"
        },
        {
          "id": "m2",
          "label_hi": "2. रुख़्सत व आमद",
          "label_en": "2. Rukhsat & Aamad",
          "detail_hi": "विदाई और रणभूमि में प्रवेश",
          "detail_en": "Farewell & battlefield entry",
          "accent": "indigo"
        },
        {
          "id": "m3",
          "label_hi": "3. रजज़ व जंग",
          "label_en": "3. Rajaz & Jang",
          "detail_hi": "शौर्य-घोषणा और वीरतापूर्ण युद्ध",
          "detail_en": "Heroic boast & battle",
          "accent": "amber"
        },
        {
          "id": "m4",
          "label_hi": "4. शहादत व बैन",
          "label_en": "4. Shahadat & Bain",
          "detail_hi": "बलिदान और हृदयविदारक विलाप",
          "detail_en": "Martyrdom & lamentation",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "प्रस्थान",
          "label_en": "Departure"
        },
        {
          "from": "m2",
          "to": "m3",
          "label_hi": "संघर्ष",
          "label_en": "Combat"
        },
        {
          "from": "m3",
          "to": "m4",
          "label_hi": "शोक",
          "label_en": "Lament"
        }
      ]
    },
    "concept_md_hi": "### मर्सिया के दो प्रकार (बोर्ड 2-अंकीय अनिवार्य प्रश्न)\n1. **करबलाई मर्सिया (کربلائی مرثیہ):** हज़रत इमाम हुसैन और शहीदाने-करबला की शहादत पर लिखा गया मर्सिया। **मीर अनीस** और **मिर्ज़ा दबीर** इसके सबसे बड़े उस्ताद हैं। इसके 8 अंग (अज्ज़ा-ए-तरकीबी) होते हैं: *चेहरा, सरापा, रुख़्सत, आमद, रजज़, जंग, शहादत और बैन*।\n2. **शख़्सी मर्सिया (شخصی مرثیہ):** किसी प्रिय रिश्तेदार, मित्र, गुरु या महान व्यक्ति की मृत्यु पर लिखा गया शोकगीत — जैसे मिर्ज़ा ग़ालिब का **\"आरिफ़ की मौत पर\"** (आरिफ़ ग़ालिब का भांजा और दत्तक पुत्र था)।\n\n### ग़ालिब के मर्सिया की मार्मिकता\n- ग़ालिब आरिफ़ से उलाहना (शिकवा) करते हैं कि *\"लाज़िम था कि देखो मेरा रस्ता कोई दिन और\"* — मेरी उम्र ढल चुकी थी, पहले मुझे जाना था; तुम इतनी जल्दी अकेले क्यों चले गए? ग़ालिब ने सादा, दिल चीर देने वाले शब्दों में पिता-तुल्य शोक को अमर कर दिया।",
    "concept_md_en": "### Two Forms of Marsiya & Ghalib’s Elegy\n1. **Karbalai Marsiya:** Mourns the martyrdom of Imam Hussain at Karbala, perfected in 6-line *Musaddas* stanzas by **Mir Anis** and **Mirza Dabeer** across 8 parts (*Chehra, Sarapa, Rukhsat, Aamad, Rajaz, Jang, Shahadat, Bain*).\n2. **Shakhsi (Personal) Marsiya:** Mourns a beloved individual—exemplified by Ghalib’s elegy on his adopted nephew **Aarif** (1852), tenderly reproaching him for departing too soon.",
    "exam_tip_hi": "100% OMR सवाल: *\"आरिफ़ ग़ालिब के कौन थे?\"* — **भांजे (पत्नी उमराव बेगम के भांजे, जिन्हें ग़ालिब ने गोद लिया था)**; मर्सिया किस शब्द से बना है? **अरबी शब्द \"रसा (رثاء)\"** से!",
    "exam_tip_en": "Guaranteed OMR: Who was Aarif to Ghalib? **Nephew (adopted son)**. Root word of Marsiya? Arabic **\"Rasa\"** (mourning).",
    "glossary_terms": [
      {
        "term_hi": "रसा (رثاء)",
        "term_en": "Rasa",
        "pronunciation_hi": "र-सा",
        "definition_hi": "अरबी मूल शब्द जिसका अर्थ \"मरने वाले पर रोना व उसके गुण गाना\" है; इसी से मर्सिया बना।",
        "definition_en": "Arabic root meaning mourning and eulogizing the departed."
      },
      {
        "term_hi": "बैन (بین)",
        "term_en": "Bain",
        "pronunciation_hi": "बैन",
        "definition_hi": "मर्सिया का अंतिम और सबसे करुण विलाप वाला भाग।",
        "definition_en": "Final, deeply sorrowful lamentation section of a Marsiya."
      }
    ],
    "quick_check": {
      "q_hi": "ग़ालिब का मर्सिया \"आरिफ़ की मौत पर\" मर्सिया की किस क़िस्म में आता है?",
      "q_en": "To which category of Marsiya does Ghalib’s elegy on Aarif belong?",
      "answer_hi": "**शख़्सी मर्सिया (شخصی مرثیہ / Personal Elegy)**।",
      "answer_en": "**Shakhsi Marsiya (Personal Elegy)**."
    }
  },
  {
    "id": "urd8-sec3",
    "order": 3,
    "heading_hi": "3. मसनवी (مثنوی) की परंपरा और शौक़ लखनवी की \"ज़हर-ए-इश्क़\"",
    "heading_en": "3. The Urdu Masnavi Tradition & Shauq Lakhnavi’s \"Zahr-e-Ishq\"",
    "analogy_hi": "अगर किसी कवि को महाकाव्य या लंबी प्रेम-कथा कविता में सुनानी हो, तो ग़ज़ल की एक ही क़ाफ़िया-रदीफ़ की पाबंदी कम पड़ जाती है। इसलिए उर्दू में **मसनवी (مثنوی)** बनी — जहाँ हर नए शेर के दोनों मिसरों का अपना अलग क़ाफ़िया (AA, BB, CC...) होता है ताकि कहानी हज़ारों शेरों तक धाराप्रवाह चल सके!",
    "analogy_en": "To narrate an epic tale in verse without running out of rhymes, Urdu poets use the **Masnavi**—rhyming couplets (AA, BB, CC...) allowing uninterrupted storytelling across thousands of lines.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उर्दू की 4 सबसे प्रसिद्ध मसनवियाँ (100% बोर्ड OMR तालिका)",
      "title_en": "Four Classic Urdu Masnavis (Guaranteed Board Table)",
      "headers_hi": [
        "मसनवी (مثنوی)",
        "शायर",
        "विशेष साहित्यिक पहचान"
      ],
      "headers_en": [
        "Masnavi Title",
        "Poet",
        "Key Literary Distinction"
      ],
      "rows": [
        {
          "cells_hi": [
            "ज़हर-ए-इश्क़ (زہرِ عشق)",
            "मिर्ज़ा शौक़ लखनवी (तसद्दुक़ हुसैन ख़ाँ)",
            "दरख़्शाँ-2 में शामिल; लखनऊ की सरल व दर्दभरी प्रेम-मसनवी; अन्य: फ़रेब-ए-इश्क़, बहार-ए-इश्क़"
          ],
          "cells_en": [
            "Zahr-e-Ishq",
            "Mirza Shauq Lakhnavi (Tasadduq Hussain Khan)",
            "Prescribed in Darakhshan-2; poignant Lucknow school classic"
          ]
        },
        {
          "cells_hi": [
            "गुलज़ार-ए-नसीम (گلزارِ نسیم)",
            "पंडित दयाशंकर नसीम (लखनऊ)",
            "गुल-बकावली की कथा; संक्षिप्तता और चमत्कारी भाषा का शिखर"
          ],
          "cells_en": [
            "Gulzar-e-Naseem",
            "Pandit Dayashankar Naseem",
            "Tale of Gul-e-Bakawali; famous for crisp linguistic artistry"
          ]
        },
        {
          "cells_hi": [
            "सहरुल-बयान (سحرالبیان)",
            "मीर हसन (दिल्ली/लखनऊ)",
            "शहज़ादा बेनज़ीर व बद्र-ए-मुनीर की अमर कथा; सर्वश्रेष्ठ उर्दू मसनवी"
          ],
          "cells_en": [
            "Sehr-ul-Bayan",
            "Mir Hasan",
            "Prince Benazir & Badr-e-Munir; crowning classic of Urdu Masnavi"
          ]
        },
        {
          "cells_hi": [
            "क़दम राव पदम राव",
            "फ़ख़रुद्दीन निज़ामी (दकन, 1421–35)",
            "उर्दू भाषा की सबसे पहली (प्रथम) मसनवी"
          ],
          "cells_en": [
            "Qadam Rao Padam Rao",
            "Fakhruddin Nizami (Deccan)",
            "The earliest known Masnavi in Urdu literature"
          ]
        }
      ]
    },
    "concept_md_hi": "### मिर्ज़ा शौक़ लखनवी और \"ज़हर-ए-इश्क़\" के मुख्य बिंदु\n- **असली नाम:** हकीम **तसद्दुक़ हुसैन ख़ाँ** (تصدق حسین خاں) | **तख़ल्लुस:** शौक़ (شوق) | **जीवनकाल:** 1783–1871 ई., लखनऊ (नवाब वाजिद अली शाह के शाही हकीम थे)।\n- **तीन प्रमुख मसनवियाँ:** *फ़रेब-ए-इश्क़*, *बहार-ए-इश्क़* और सर्वाधिक प्रसिद्ध **ज़हर-ए-इश्क़ (زہرِ عشق)**।\n- **दरख़्शाँ में शामिल अंश:** *\"ज़हर-ए-इश्क़\"* में सौदागर की बेटी और उसके प्रेमी के मार्मिक विरह और करुण अंत का बेहद सहज, बोलचाल की लखनवी उर्दू में वर्णन है। मुहावरों का सटीक प्रयोग और हृदय को पिघलाने वाली सादगी शौक़ लखनवी की सबसे बड़ी ताक़त है।",
    "concept_md_en": "### Mirza Shauq Lakhnavi & \"Zahr-e-Ishq\"\n- **Real Name:** Hakeem Tasadduq Hussain Khan (1783–1871, Lucknow), royal physician to Nawab Wajid Ali Shah.\n- **Three Famous Masnavis:** *Fareb-e-Ishq*, *Bahar-e-Ishq*, and *Zahr-e-Ishq*.\n- **Literary Craft:** Celebrated for pure Lucknow conversational idiom, emotional intensity, and moving dialogue.",
    "exam_tip_hi": "4 गारंटीड मसनवी OMR सवाल: (1) शौक़ लखनवी का असली नाम = **तसद्दुक़ हुसैन ख़ाँ**, (2) पहली उर्दू मसनवी = **क़दम राव पदम राव**, (3) गुलज़ार-ए-नसीम = **दयाशंकर नसीम**, (4) सहरुल-बयान = **मीर हसन**।",
    "exam_tip_en": "Four top Masnavi MCQs: Shauq’s real name (**Tasadduq Hussain Khan**), first Masnavi (**Qadam Rao Padam Rao**), *Gulzar-e-Naseem* (**Naseem**), *Sehr-ul-Bayan* (**Mir Hasan**).",
    "glossary_terms": [
      {
        "term_hi": "मसनवी (مثنوی)",
        "term_en": "Masnavi",
        "pronunciation_hi": "मस्-न-वी",
        "definition_hi": "अरबी \"सनी\" (दो-दो) से बना; लंबी कथा-कविता जिसके प्रत्येक शेर के दोनों मिसरे तुकांत हों।",
        "definition_en": "Long narrative poem in rhyming couplets (from Arabic root for \"two\")."
      },
      {
        "term_hi": "तवील क़िस्सा",
        "term_en": "Long Narrative",
        "pronunciation_hi": "त-वील क़ि-स्सा",
        "definition_hi": "लंबी कहानी जिसे पद्य रूप में मसनवी द्वारा कहा जाता है।",
        "definition_en": "Extended verse story."
      }
    ],
    "quick_check": {
      "q_hi": "मिर्ज़ा शौक़ लखनवी का असली नाम क्या था और उनका पेशा क्या था?",
      "q_en": "What were Mirza Shauq Lakhnavi’s real name and profession?",
      "answer_hi": "असली नाम: **तसद्दुक़ हुसैन ख़ाँ** | पेशा: वे प्रसिद्ध **शाही हकीम (चिकित्सक)** थे।",
      "answer_en": "Real name: **Tasadduq Hussain Khan** | Profession: **Royal Physician (Hakeem)**."
    }
  },
  {
    "id": "urd8-sec4",
    "order": 4,
    "heading_hi": "4. काव्य-संरचना की समझ: मर्सिया बनाम मसनवी बनाम ज़रीफ़ाना नज़्म",
    "heading_en": "4. Structural Comparison: Marsiya vs. Masnavi vs. Satirical Nazm",
    "analogy_hi": "तीन रंग एक ही कैनवास पर: **खड़ा डिनर** हमें हँसाता है (हास्य रस), **ग़ालिब का मर्सिया** आँखें नम करता है (करुण रस), और **शौक़ की मसनवी** एक दर्दभरी प्रेम-कथा सुनाती है!",
    "analogy_en": "Three emotional palettes in one chapter: *Khada Dinner* brings laughter, Ghalib’s *Marsiya* brings tears, and Shauq’s *Masnavi* weaves tragic narrative.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मसनवी की तुकबंदी योजना (AA · BB · CC) बनाम ग़ज़ल",
      "title_en": "Masnavi Rhyming Scheme (AA · BB · CC) for Endless Storytelling",
      "caption_hi": "हर नए शेर में नया क़ाफ़िया होने के कारण मसनवी में हज़ारों शेरों की कथा लिखी जा सकती है",
      "caption_en": "Each couplet carries its own rhyme pair, enabling epic narratives",
      "viewBox": "0 0 640 175",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 25,
          "width": 175,
          "height": 120,
          "rx": 10,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 58,
          "text_hi": "शेर 1 (A — A)",
          "text_en": "Couplet 1 (A — A)",
          "fill": "#0F766E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 92,
          "text_hi": "दोनों मिसरे हम-क़ाफ़िया",
          "text_en": "Both lines rhyme",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 200,
          "y1": 85,
          "x2": 232,
          "y2": 85,
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 232,
          "y": 25,
          "width": 175,
          "height": 120,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 319,
          "y": 58,
          "text_hi": "शेर 2 (B — B)",
          "text_en": "Couplet 2 (B — B)",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 319,
          "y": 92,
          "text_hi": "नया क़ाफ़िया, कथा जारी",
          "text_en": "Fresh rhyme pair",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 407,
          "y1": 85,
          "x2": 439,
          "y2": 85,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 439,
          "y": 25,
          "width": 175,
          "height": 120,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 58,
          "text_hi": "शेर 3 (C — C)",
          "text_en": "Couplet 3 (C — C)",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 92,
          "text_hi": "लंबी कथा (ज़हर-ए-इश्क़)",
          "text_en": "Continuous epic tale",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ से जुड़े प्रमुख क़वायद व साहित्य बिंदु\n- **मुसद्दस (مسدس):** 6 मिसरों (3 शेरों) वाला बंद — मीर अनीस व मिर्ज़ा दबीर के करबलाई मर्सिए इसी रूप में लिखे जाते हैं।\n- **वाहिद-जमा:** जुज़्व (अंग) → अज्ज़ा (اجزاء) | मर्सिया → मरासी (مراثی) | मसनवी → मसनवियाँ।\n- **मुतज़ाद:** हँसी × रोना | तन्हा (अकेला) × महफ़िल | वस्ल (मिलन) × हिज्र (विरह)।",
    "concept_md_en": "### Grammar & Poetic Terms\n- **Musaddas:** Six-line stanza used in classical Karbalai Marsiyas.\n- **Plurals:** Juzw -> Ajzaa; Marsiya -> Maraasi.\n- **Antonyms:** Wasl (union) vs Hijr (separation).",
    "exam_tip_hi": "उर्दू क़वायद में **\"जुज़्व\" की जमा \"अज्ज़ा\"** और **\"मर्सिया\" की जमा \"मरासी\"** टॉपर्स वाले प्रश्न हैं!",
    "exam_tip_en": "Remember **Juzw -> Ajzaa** and **Marsiya -> Maraasi** for grammar OMR!",
    "glossary_terms": [
      {
        "term_hi": "मुसद्दस (مسدس)",
        "term_en": "Musaddas",
        "pronunciation_hi": "मु-स-द्दस",
        "definition_hi": "छह पंक्तियों (मिसरों) वाले बंद की काव्य-शैली।",
        "definition_en": "Six-line stanzaic poetic form."
      },
      {
        "term_hi": "हिज्र (ہجر)",
        "term_en": "Hijr",
        "pronunciation_hi": "हिज्र",
        "definition_hi": "जुदाई या विरह की पीड़ा।",
        "definition_en": "Pain of separation."
      }
    ],
    "quick_check": {
      "q_hi": "करबलाई मर्सिया के कुल कितने अज्ज़ा-ए-तरकीबी (अंग) माने जाते हैं?",
      "q_en": "How many traditional structural parts (Ajza-e-Tarkeebi) does a Karbalai Marsiya have?",
      "answer_hi": "कुल **8 अंग (आठ अज्ज़ा-ए-तरकीबी)** — चेहरा से लेकर बैन तक।",
      "answer_en": "**Eight structural parts** (from Chehra to Bain)."
    }
  },
  {
    "id": "urd8-sec5-translation",
    "order": 5,
    "heading_hi": "5. अशआर-दर-अशआर उर्दू → सरल हिंदी व्याख्या व शब्दार्थ (खड़ा डिनर, मर्सिया, मसनवी)",
    "heading_en": "5. Couplet-by-Couplet Explanation & Glossary (Chapter 8)",
    "analogy_hi": "नीचे खड़ा डिनर, मिर्ज़ा ग़ालिब के अमर मर्सिया और शौक़ लखनवी की मसनवी ज़हर-ए-इश्क़ के प्रमुख अशआर की सटीक हिंदी-अंग्रेज़ी व्याख्या दी गई है।",
    "analogy_en": "Explore the signature Urdu verses of Jafri, Ghalib, and Shauq Lakhnavi with clear explanations below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 8 — प्रमुख अशआर व सरल हिंदी व्याख्या तालिका",
      "title_en": "Chapter 8 — Key Verses & Bilingual Explanation Table",
      "caption_hi": "खड़ा डिनर, मर्सिया-ए-ग़ालिब व ज़हर-ए-इश्क़ के सर्वाधिक महत्वपूर्ण शेर",
      "caption_en": "High-yield verses for BSEB Tashreeh and OMR",
      "headers_hi": [
        "रचना व शायर",
        "मूल उर्दू अशआर (اردو)",
        "सरल हिंदी व्याख्या व शब्दार्थ"
      ],
      "headers_en": [
        "Work & Poet",
        "Original Urdu Verse",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "खड़ा डिनर (जाफ़री)",
            "کھڑے ہو کر کھانا ہے تہذیبِ نو کا / کہ میزوں پہ حملہ ہے فوجِ شکم کا",
            "नई पश्चिमी तहज़ीब का यह कैसा रिवाज है कि भूखे मेहमानों की फ़ौज खड़े-खड़े खाने की मेज़ों पर टूट पड़ती है!"
          ],
          "cells_en": [
            "Khada Dinner",
            "کھڑے ہو کر کھانا ہے تہذیبِ نو کا / کہ میزوں پہ حملہ ہے فوجِ شکم کا",
            "What strange new etiquette is this where an army of hungry guests charges the buffet table standing up!"
          ]
        },
        {
          "cells_hi": [
            "मर्सिया-ए-ग़ालिब (मतला)",
            "لازم تھا کہ دیکھو میرا رستہ کوئی دن اور / تنہا گئے کیوں اب رہو تنہا کوئی دن اور",
            "हे आरिफ़! उचित था कि तुम कुछ दिन और मेरी राह देखते (मैं बुज़ुर्ग था, पहले मुझे जाना था); तुम अकेले क्यों चले गए? अब क़ब्र में कुछ दिन अकेले रहो (मैं भी जल्द आने वाला हूँ)।"
          ],
          "cells_en": [
            "Marsiya-e-Ghalib 1",
            "لازم تھا کہ دیکھو میرا رستہ کوئی دن اور / تنہا گئے کیوں اب رہو تنہا کوئی دن اور",
            "You ought to have waited for me a few days more, Aarif; why did you depart alone—now wait alone a few days more."
          ]
        },
        {
          "cells_hi": [
            "मर्सिया-ए-ग़ालिब (शेर 2)",
            "مٹ جائے گا سر گر ترا پتھر نہ گھسے گا / ہوں در پہ ترے ناصیہ فرسا کوئی دن اور",
            "तुम्हारे वियोग में मेरी व्याकुलता का कोई अंत नहीं; मैं कुछ दिन और इस जीवन की चौखट पर दर्द सहकर तुम्हारे पास आ जाऊँगा।"
          ],
          "cells_en": [
            "Marsiya-e-Ghalib 2",
            "مٹ جائے گا سر گر ترا پتھر نہ گھسے گا / ہوں در پہ ترے ناصیہ فرسا کوئی دن اور",
            "Overwhelmed with grief, Ghalib expresses unwavering devotion and longing for reunion in the hereafter."
          ]
        },
        {
          "cells_hi": [
            "मर्सिया-ए-ग़ालिब (शेर 3)",
            "تم ماہِ شبِ چاردہم تھے مرے گھر کے / پھر کیوں نہ رہا گھر کا وہ نقشہ کوئی دن اور",
            "हे आरिफ़! तुम मेरे घर के चौदहवीं के पूरे चाँद थे; काश मेरे घर की वही रौनक़ कुछ दिन और बनी रहती!"
          ],
          "cells_en": [
            "Marsiya-e-Ghalib 3",
            "تم ماہِ شبِ چاردہم تھے مرے گھر کے / پھر کیوں نہ رہا گھر کا وہ نقشہ کوئی دن اور",
            "You were the full fourteenth-night moon of my home; why could that brightness not remain a few days longer?"
          ]
        },
        {
          "cells_hi": [
            "ज़हर-ए-इश्क़ (शौक़ लखनवी)",
            "موت سے کس کو رستگاری ہے / آج وہ کل ہماری باری ہے",
            "मृत्यु से भला किसे छुटकारा (रिहाई) मिल सकती है? आज एक की बारी है तो कल हमारी बारी अवश्य आएगी।"
          ],
          "cells_en": [
            "Zahr-e-Ishq",
            "موت سے کس کو رستگاری ہے / آج وہ کل ہماری باری ہے",
            "Who can ever escape death? Today it claims another; tomorrow our own turn arrives."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **लाज़िम (لازم):** आवश्यक, उचित।\n- **तन्हा (تنہا):** अकेला।\n- **माह-ए-शब-ए-चारदहुम (ماہِ شبِ چاردہم):** चौदहवीं रात का पूरा चाँद (अत्यंत सुंदर और प्रिय व्यक्ति के लिए उपमा)।\n- **रुस्तगारी (رستگاری):** मुक्ति या छुटकारा।\n- **फ़ौज-ए-शिकम (فوجِ شکم):** पेट की फ़ौज (भूखे मेहमानों पर हास्य व्यंग्य)।",
    "concept_md_en": "### Essential Poetic Glossary\n- **Laazim:** Fitting, necessary.\n- **Mah-e-Shab-e-Chardahum:** Full moon of the fourteenth night (symbol of radiance).\n- **Rustgaari:** Release or escape.\n- **Fauj-e-Shikam:** \"Army of stomachs\" (humorous metaphor).",
    "exam_tip_hi": "ग़ालिब का शेर **\"लाज़िम था कि देखो मेरा रस्ता कोई दिन और\"** और शौक़ लखनवी का **\"मौत से किस को रुस्तगारी है\"** — दोनों BSEB में लगभग हर वर्ष तशरीह व OMR में पूछे जाते हैं!",
    "exam_tip_en": "Both *\"Lazim tha ke dekho...\"* (Ghalib) and *\"Maut se kis ko rustgaari hai\"* (Shauq) are perennial BSEB exam favorites!",
    "glossary_terms": [
      {
        "term_hi": "रुस्तगारी (رستگاری)",
        "term_en": "Rustgaari",
        "pronunciation_hi": "रुस्त्-गा-री",
        "definition_hi": "मुक्ति, निजात या छुटकारा।",
        "definition_en": "Deliverance or escape."
      },
      {
        "term_hi": "माह-ए-शब-ए-चारदहुम",
        "term_en": "Full Moon",
        "pronunciation_hi": "मा-हे-श-बे-चार-द-हुम",
        "definition_hi": "चौदहवीं रात का पूर्ण चंद्रमा।",
        "definition_en": "Full moon of the 14th night."
      }
    ],
    "quick_check": {
      "q_hi": "\"मौत से किस को रुस्तगारी है / आज वह कल हमारी बारी है\" — यह अमर शेर किस मसनवी का है?",
      "q_en": "From which famous Masnavi is the couplet \"Maut se kis ko rustgaari hai...\" taken?",
      "answer_hi": "मिर्ज़ा शौक़ लखनवी की मसनवी **\"ज़हर-ए-इश्क़ (زہرِ عشق)\"** का।",
      "answer_en": "Mirza Shauq Lakhnavi’s Masnavi **\"Zahr-e-Ishq\"**."
    }
  },
  {
    "id": "urd8-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "खड़ा डिनर, मर्सिया-ए-ग़ालिब और मसनवी ज़हर-ए-इश्क़ से बोर्ड में हर वर्ष 8–10 अंक के प्रश्न आते हैं। नीचे दरख़्शाँ के सभी सवालात के प्रामाणिक जवाब दिए गए हैं।",
    "analogy_en": "Master all verified textbook Q&As across Khada Dinner, Ghalib’s Marsiya, and Shauq Lakhnavi’s Masnavi below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अध्याय 8 — संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर बैंक",
      "title_en": "Chapter 8 — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "मुख़्तसर तरीन व मुख़्तसर सवालात के प्रामाणिक बोर्ड उत्तर",
      "caption_en": "Verified board answers for all three Chapter 8 units",
      "headers_hi": [
        "पाठ व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Unit & Type",
        "Textbook Question",
        "Accurate Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "खड़ा डिनर — VS 1",
            "सैयद मोहम्मद जाफ़री की पैदाइश कब और कहाँ हुई?",
            "1905 ई. में लाहौर में (इंतिक़ाल 1976 ई.)।"
          ],
          "cells_en": [
            "Khada Dinner — VS 1",
            "When and where was Syed Mohammad Jafri born?",
            "In 1905 in Lahore (died 1976)."
          ]
        },
        {
          "cells_hi": [
            "खड़ा डिनर — VS 2",
            "\"खड़ा डिनर\" कैसी नज़्म है और इसके संग्रह का नाम क्या है?",
            "ज़रीफ़ाना (हास्य-व्यंग्य) नज़्म; संग्रह: \"शोख़ी-ए-तहरीर\"।"
          ],
          "cells_en": [
            "Khada Dinner — VS 2",
            "Genre and collection of Khada Dinner?",
            "Zarifana (humorous) poem; collection Shokhi-e-Tahrir."
          ]
        },
        {
          "cells_hi": [
            "मर्सिया — VS 1",
            "आरिफ़ मरहूम ग़ालिब के कौन थे?",
            "ग़ालिब की पत्नी के भांजे (जिन्हें ग़ालिब ने बेटे की तरह पाला था)।"
          ],
          "cells_en": [
            "Marsiya — VS 1",
            "How was Aarif related to Ghalib?",
            "Ghalib’s nephew (raised as an adopted son)."
          ]
        },
        {
          "cells_hi": [
            "मर्सिया — VS 2",
            "ग़ालिब के कितने बच्चे जीवित रहे थे?",
            "ग़ालिब के सात बच्चे पैदा हुए, पर कोई भी जीवित नहीं रहा।"
          ],
          "cells_en": [
            "Marsiya — VS 2",
            "How many of Ghalib’s own children survived?",
            "None of his seven children survived infancy."
          ]
        },
        {
          "cells_hi": [
            "मसनवी — VS 1",
            "शौक़ लखनवी का असली नाम क्या था?",
            "तसद्दुक़ हुसैन ख़ाँ (1783–1871, लखनऊ)।"
          ],
          "cells_en": [
            "Masnavi — VS 1",
            "What was Shauq Lakhnavi’s real name?",
            "Tasadduq Hussain Khan (1783–1871, Lucknow)."
          ]
        },
        {
          "cells_hi": [
            "मसनवी — VS 2",
            "शौक़ लखनवी की तीन मसनवियों के नाम लिखें।",
            "ज़हर-ए-इश्क़, फ़रेब-ए-इश्क़ और बहार-ए-इश्क़।"
          ],
          "cells_en": [
            "Masnavi — VS 2",
            "Name three Masnavis by Shauq Lakhnavi.",
            "Zahr-e-Ishq, Fareb-e-Ishq, and Bahar-e-Ishq."
          ]
        },
        {
          "cells_hi": [
            "मसनवी — VS 3",
            "उर्दू की सबसे पहली मसनवी कौन-सी है?",
            "\"क़दम राव पदम राव\" (फ़ख़रुद्दीन निज़ामी)।"
          ],
          "cells_en": [
            "Masnavi — VS 3",
            "Which is the first Urdu Masnavi?",
            "Qadam Rao Padam Rao by Fakhruddin Nizami."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख 2-अंकीय व 5-अंकीय बोर्ड प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2024):** *शख़्सी मर्सिया और करबलाई मर्सिया में क्या अंतर है?*\n   - **उत्तर:** **करबलाई मर्सिया** हज़रत इमाम हुसैन व शहीदाने-करबला की शहादत पर लिखा जाता है (मीर अनीस, मिर्ज़ा दबीर)। **शख़्सी मर्सिया** किसी प्रिय व्यक्ति, रिश्तेदार या महान हस्ती के निधन पर लिखा जाता है (जैसे ग़ालिब का *\"आरिफ़ की मौत पर\"*)।\n2. **प्रश्न (2M — BSEB 2023):** *नज़्म \"खड़ा डिनर\" में शायर ने किस सामाजिक प्रथा पर व्यंग्य किया है?*\n   - **उत्तर:** सैयद मोहम्मद जाफ़री ने पश्चिमी नक़ल पर आधारित \"बफ़े (खड़े होकर खाने की दावत)\" पर हास्य-व्यंग्य किया है जहाँ मेहमान आराम से बैठकर खाने की तहज़ीब खोकर प्लेटों के लिए धक्का-मुक्की करते हैं।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *मिर्ज़ा ग़ालिब के मर्सिया \"आरिफ़ की मौत पर\" का केंद्रीय भाव (ख़ुलासा) लिखें।*\n   - **उत्तर:** मिर्ज़ा ग़ालिब की अपनी कोई संतान जीवित नहीं रही थी, इसलिए उन्होंने भांजे ज़ैनुल आबिदीन ख़ाँ आरिफ़ को बेटे की तरह पाला। 1852 में आरिफ़ के असमय निधन पर ग़ालिब ने यह हृदयस्पर्शी शख़्सी मर्सिया लिखा। वे प्यार-भरा शिकवा करते हैं कि तुम मेरे घर के चौदहवीं के चाँद थे; मेरी उम्र ज़्यादा थी, पहले मुझे जाना था — तुम इतनी जल्दी अकेले क्यों चले गए? यह मर्सिया सादगी, दर्द की सच्चाई और वात्सल्य की अमर मिसाल है।",
    "concept_md_en": "### Key 2M & 5M Model Solutions\n1. **Q (2M — BSEB 2024):** *Differentiate Karbalai Marsiya and Shakhsi Marsiya.*\n   - **Ans:** Karbalai Marsiya commemorates Imam Hussain and the martyrs of Karbala (Mir Anis, Mirza Dabeer); Shakhsi Marsiya mourns an individual loved one or eminent figure (e.g., Ghalib’s elegy on Aarif).\n2. **Q (2M — BSEB 2023):** *What social custom does \"Khada Dinner\" satirize?*\n   - **Ans:** It humorously mocks modern standing buffet parties that replace graceful seated dining with frantic scrambling for food.\n3. **Q (5M — BSEB 2022, 2024):** *Write the summary of Ghalib’s elegy \"Aarif Ki Maut Par\".*\n   - **Ans:** Having lost all seven of his own children, Ghalib cherished his adopted nephew Aarif as his own son. Upon Aarif’s untimely death in 1852, Ghalib composed this tender elegy—calling him the full moon of his household and gently reproaching him for departing ahead of his aged uncle.",
    "exam_tip_hi": "ध्यान दें: ग़ालिब की शादी 13 वर्ष की आयु में **उमराव बेगम** से हुई थी और आरिफ़ उन्हीं का भांजा था!",
    "exam_tip_en": "Note: Ghalib’s wife was **Umrao Begum**, and Aarif was her nephew raised by Ghalib.",
    "glossary_terms": [
      {
        "term_hi": "मरहूम (مرحوم)",
        "term_en": "Marhoom",
        "pronunciation_hi": "मर्-हूम",
        "definition_hi": "स्वर्गीय / दिवंगत (जिसका देहांत हो चुका हो)।",
        "definition_en": "The late / departed."
      },
      {
        "term_hi": "शिकवा (شکوہ)",
        "term_en": "Shikwa",
        "pronunciation_hi": "शिक्-वा",
        "definition_hi": "प्रेमभरा उलाहना या शिकायत।",
        "definition_en": "Tender reproach or complaint."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू की प्रसिद्ध मसनवी \"सहरुल-बयान\" और \"गुलज़ार-ए-नसीम\" के शायर कौन हैं?",
      "q_en": "Who authored \"Sehr-ul-Bayan\" and \"Gulzar-e-Naseem\"?",
      "answer_hi": "सहरुल-बयान = **मीर हसन** | गुलज़ार-ए-नसीम = **दयाशंकर नसीम**।",
      "answer_en": "Sehr-ul-Bayan = **Mir Hasan** | Gulzar-e-Naseem = **Dayashankar Naseem**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "खड़ा डिनर",
      "fact_hi": "सैयद मोहम्मद जाफ़री (1905 लाहौर – 1976); ज़रीफ़ाना नज़्म; मजमूआ: शोख़ी-ए-तहरीर।",
      "fact_en": "Khada Dinner by Syed Mohammad Jafri (1905–1976); Shokhi-e-Tahrir."
    },
    {
      "tag": "मर्सिया-ए-ग़ालिब",
      "fact_hi": "भांजे आरिफ़ (ज़ैनुल आबिदीन ख़ाँ, निधन 1852) पर शख़्सी मर्सिया; करबलाई मर्सिया के 8 अंग (मीर अनीस, दबीर)।",
      "fact_en": "Ghalib’s personal Marsiya on nephew Aarif (1852); Karbalai Marsiya has 8 parts."
    },
    {
      "tag": "मसनवी व शौक़",
      "fact_hi": "शौक़ लखनवी (तसद्दुक़ हुसैन ख़ाँ, 1783–1871): ज़हर-ए-इश्क़, फ़रेब-ए-इश्क़, बहार-ए-इश्क़।",
      "fact_en": "Shauq Lakhnavi (Tasadduq Hussain Khan): Zahr-e-Ishq, Fareb-e-Ishq, Bahar-e-Ishq."
    },
    {
      "tag": "क्लासिक मसनवी",
      "fact_hi": "प्रथम: क़दम राव पदम राव (निज़ामी) | सर्वश्रेष्ठ: सहरुल-बयान (मीर हसन) | गुलज़ार-ए-नसीम (नसीम)।",
      "fact_en": "First: Qadam Rao Padam Rao | Mir Hasan: Sehr-ul-Bayan | Naseem: Gulzar-e-Naseem."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "आरिफ़ को ग़ालिब का सगा बेटा या भाई लिख देना।",
      "mistake_en": "Calling Aarif Ghalib’s biological son or brother.",
      "fix_hi": "आरिफ़ ग़ालिब की पत्नी का **भांजा** था जिसे उन्होंने बेटे की तरह गोद लेकर पाला था।",
      "fix_en": "Aarif was Ghalib’s **nephew**, raised as an adopted son."
    },
    {
      "mistake_hi": "मसनवी और मर्सिया के अर्थ आपस में बदल देना।",
      "mistake_en": "Confusing Masnavi and Marsiya.",
      "fix_hi": "**मर्सिया** = शोकगीत (रसा से); **मसनवी** = लंबी कथात्मक कविता (दो-दो तुकांत मिसरे)।",
      "fix_en": "**Marsiya** = Elegy; **Masnavi** = Long narrative poem in rhyming couplets."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मर्सिया के प्रकार, 8 अंग व ग़ालिब के मर्सिया का ख़ुलासा",
      "topic_en": "Types of Marsiya & Ghalib’s Elegy",
      "years": [
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "खड़ा डिनर का व्यंग्य व शौक़ लखनवी की मसनवियाँ",
      "topic_en": "Khada Dinner Satire & Shauq’s Masnavis",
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
  'bseb-10-mil-ur-ch8',
  3,
  'छात्र ज़रीफ़ाना नज़्म (खड़ा डिनर), मर्सिया (करबलाई व शख़्सी — ग़ालिब) और मसनवी (शौक़ लखनवी) के रूप-भेद, प्रमुख अशआर व बोर्ड प्रश्नोत्तर में पूर्ण दक्षता हासिल करेंगे।',
  'Students will master the forms, famous verses, and board answers across satirical Nazm, Marsiya, and Masnavi.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "खड़ा डिनर — हास्य-व्यंग्य वाचन व सामाजिक संदेश",
    "phase_en": "Khada Dinner — Humorous Recitation & Satire",
    "teacher_action_hi": "सैयद मोहम्मद जाफ़री की नज़्म का रोचक हाव-भाव से वाचन करें और पारंपरिक अतिथि-सत्कार बनाम आधुनिक बफ़े पर कक्षा संवाद कराएँ।",
    "teacher_action_en": "Recite Khada Dinner expressively and spark a short discussion on traditional hospitality vs. standing buffets.",
    "student_check_hi": "जाफ़री का जन्म-वर्ष (1905) और संग्रह (शोख़ी-ए-तहरीर) पूछें।",
    "student_check_en": "Check Jafri’s birth year (1905) and collection (Shokhi-e-Tahrir)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मर्सिया-ए-ग़ालिब और मर्सिया के 8 अंग",
    "phase_en": "Ghalib’s Marsiya on Aarif & 8 Parts",
    "teacher_action_hi": "\"लाज़िम था कि देखो मेरा रस्ता कोई दिन और\" की करुण तशरीह समझाएँ और ब्लैकबोर्ड पर करबलाई मर्सिया के 8 अज्ज़ा-ए-तरकीबी क्रम से लिखवाएँ।",
    "teacher_action_en": "Unpack Ghalib’s opening couplet on Aarif and map the 8 classical parts of Marsiya on the board.",
    "student_check_hi": "शख़्सी और करबलाई मर्सिया का अंतर 2 छात्रों से सुनें।",
    "student_check_en": "Have 2 students contrast Shakhsi and Karbalai Marsiya."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मसनवी परंपरा व शौक़ लखनवी की \"ज़हर-ए-इश्क़\"",
    "phase_en": "Masnavi Tradition & Shauq Lakhnavi",
    "teacher_action_hi": "AA-BB-CC तुकबंदी चित्र द्वारा मसनवी की बनावट समझाएँ तथा शौक़ लखनवी, मीर हसन, नसीम व फ़ख़रुद्दीन निज़ामी का तुलना चार्ट बनवाएँ।",
    "teacher_action_en": "Explain AA-BB-CC Masnavi rhyme and build the 4-poet classic Masnavi chart.",
    "student_check_hi": "शौक़ लखनवी की तीनों मसनवियाँ व असली नाम पूछें।",
    "student_check_en": "Verify Shauq’s real name and three Masnavi titles."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स: ज़रीफ़ाना, मर्सिया और मसनवी",
    "heading_en": "Blackboard Box: Satire, Elegy & Masnavi",
    "points_hi": [
      "खड़ा डिनर: सैयद मोहम्मद जाफ़री (1905–1976, लाहौर) | संग्रह: शोख़ी-ए-तहरीर (ज़रीफ़ाना नज़्म)",
      "मर्सिया-ए-ग़ालिब: भांजे आरिफ़ (1852) पर शख़्सी मर्सिया | रसा शब्द से | 8 अंग (चेहरा → बैन)",
      "शौक़ लखनवी (तसद्दुक़ हुसैन ख़ाँ, 1783–1871): ज़हर-ए-इश्क़, फ़रेब-ए-इश्क़, बहार-ए-इश्क़",
      "अन्य मसनवी: क़दम राव पदम राव (पहली), सहरुल-बयान (मीर हसन), गुलज़ार-ए-नसीम (नसीम)"
    ],
    "points_en": [
      "Khada Dinner: S.M. Jafri (1905–1976) | Shokhi-e-Tahrir",
      "Marsiya-e-Ghalib: Nephew Aarif (1852) | 8 parts of Karbalai Marsiya",
      "Shauq Lakhnavi (Tasadduq Hussain Khan): Zahr-e-Ishq",
      "Classics: Qadam Rao Padam Rao (first), Sehr-ul-Bayan, Gulzar-e-Naseem"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "तीन रस पहचानो (हास्य, करुण, कथा — 5 मिनट)",
    "title_en": "Spot the Poetic Genre & Mood (5 Min)",
    "materials_hi": "ब्लैकबोर्ड और चॉक",
    "materials_en": "Chalkboard only",
    "steps_hi": "शिक्षक अध्याय के शेर पढ़ें और छात्र तुरंत विधा (ज़रीफ़ाना नज़्म / मर्सिया / मसनवी), शायर और मूल भाव बताएँ।",
    "steps_en": "Teacher reads a couplet; students identify genre, poet, and emotional tone."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मर्सिया के 8 अज्ज़ा-ए-तरकीबी और 4 प्रसिद्ध उर्दू मसनवियों व उनके शायरों के नाम लिखें।",
    "task_en": "Write the 8 parts of Marsiya and 4 famous Urdu Masnavis with poets."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी 7 मुख़्तसर तरीन और 2 मुख़्तसर प्रश्न हल करें।",
    "task_en": "Solve all 7 very-short and 2 short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "ग़ालिब के शेर \"लाज़िम था कि देखो मेरा रस्ता कोई दिन और\" की 3-कदम सप्रसंग तशरीह लिखें।",
    "task_en": "Write a 3-step Tashreeh of Ghalib’s opening Marsiya couplet."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि मर्सिया केवल करबला की घटना पर ही लिखा जा सकता है।",
    "misconception_en": "Assuming Marsiya is exclusively about Karbala.",
    "correction_hi": "स्पष्ट करें कि मर्सिया के 2 भेद हैं — करबलाई मर्सिया और **शख़्सी मर्सिया** (जैसे ग़ालिब ने अपने भांजे आरिफ़ पर लिखा)।",
    "correction_en": "Distinguish Karbalai Marsiya from **Shakhsi (Personal) Marsiya**."
  },
  {
    "misconception_hi": "शौक़ लखनवी की \"ज़हर-ए-इश्क़\" को ग़ज़ल या अफ़साना समझ लेना।",
    "misconception_en": "Calling Zahr-e-Ishq a Ghazal or story.",
    "correction_hi": "यह एक प्रसिद्ध **मसनवी (कथात्मक काव्य)** है जिसके हर शेर के दोनों मिसरे हम-क़ाफ़िया हैं।",
    "correction_en": "It is a classic **Masnavi** written in rhyming narrative couplets."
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
    '10000013-0008-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'मर्सिया व ग़ालिब फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'मर्सिया का मूल शब्द, दो प्रकार, 8 अंग और ग़ालिब के मर्सिया का विषय याद करें।',
    'Recall the root, types, 8 parts of Marsiya, and Ghalib’s elegy subject.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "مرثیہ (मर्सिया) — मूल शब्द, 2 प्रकार, 8 अंग और ग़ालिब ने किस पर मर्सिया लिखा?",
  "front_en": "Marsiya — Root word, 2 types, 8 parts, and whom did Ghalib mourn?",
  "back_hi": "मूल शब्द: रसा (رثاء) · 2 प्रकार: करबलाई (अनीस/दबीर) व शख़्सी · 8 अंग: चेहरा, सरापा, रुख़्सत, आमद, रजज़, जंग, शहादत, बैन · ग़ालिब का मर्सिया: भांजे आरिफ़ (1852) पर।",
  "back_en": "Root: Rasa · 2 types: Karbalai & Shakhsi · 8 parts: Chehra to Bain · Ghalib mourned nephew Aarif (1852).",
  "pronunciation_hi": "र-सा · चेह-रा, स-रा-पा, रुख़्-सत, आ-मद, र-जज़, जंग, श-हा-दत, बैन",
  "mnemonic_hi": "ग़ालिब का शख़्सी मर्सिया = भांजा आरिफ़ (1852)!",
  "mnemonic_en": "Ghalib’s personal elegy = nephew Aarif (1852)!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'मसनवी व खड़ा डिनर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'खड़ा डिनर और उर्दू की 4 प्रसिद्ध मसनवियों के शायर याद करें।',
    'Review Khada Dinner and the 4 landmark Urdu Masnavis.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "खड़ा डिनर · ज़हर-ए-इश्क़ · सहरुल-बयान · गुलज़ार-ए-नसीम · क़दम राव पदम राव — शायर बताएँ।",
  "front_en": "Recall the poet of each of these 5 classics.",
  "back_hi": "खड़ा डिनर = सैयद मोहम्मद जाफ़री (शोख़ी-ए-तहरीर) · ज़हर-ए-इश्क़ = शौक़ लखनवी (तसद्दुक़ हुसैन) · सहरुल-बयान = मीर हसन · गुलज़ार-ए-नसीम = नसीम · क़दम राव पदम राव = निज़ामी।",
  "back_en": "Khada Dinner = Jafri · Zahr-e-Ishq = Shauq · Sehr-ul-Bayan = Mir Hasan · Gulzar-e-Naseem = Naseem · Qadam Rao = Nizami.",
  "pronunciation_hi": "शो-ख़ी-ए-तह्-रीर · ज़ह्-रे-इश्क़ · स-ह-रुल-ब-यान",
  "mnemonic_hi": "शौक़ = ज़हर/फ़रेब/बहार-ए-इश्क़ — तीनों में \"इश्क़\" जुड़ा है!",
  "mnemonic_en": "Shauq’s 3 Masnavis all end in \"-e-Ishq\"!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'रचना व शायर मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की कृतियों को स्तंभ B के सही शायर से मिलाएँ:',
    'Match each work in Column A with its poet in Column B:',
    NULL, NULL,
    'ज़रीफ़ाना नज़्म, मर्सिया और मसनवी के शायर पहचानें।', 'Match satire, elegy, and Masnavi works accurately.',
    'खड़ा डिनर = जाफ़री, आरिफ़ की मौत पर = ग़ालिब, ज़हर-ए-इश्क़ = शौक़ लखनवी, सहरुल-बयान = मीर हसन।', 'All four pairings match their authentic poets.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "रचना और शायर मिलाएँ",
  "instruction_en": "Match literary classics to their poets",
  "pairs": [
    {
      "id": "u8-m1",
      "left_hi": "खड़ा डिनर (शोख़ी-ए-तहरीर)",
      "left_en": "Khada Dinner",
      "right_hi": "सैयद मोहम्मद जाफ़री",
      "right_en": "Syed Mohammad Jafri"
    },
    {
      "id": "u8-m2",
      "left_hi": "आरिफ़ की मौत पर (मर्सिया)",
      "left_en": "Aarif Ki Maut Par",
      "right_hi": "मिर्ज़ा असदुल्लाह ख़ाँ ग़ालिब",
      "right_en": "Mirza Ghalib"
    },
    {
      "id": "u8-m3",
      "left_hi": "ज़हर-ए-इश्क़ (मसनवी)",
      "left_en": "Zahr-e-Ishq",
      "right_hi": "मिर्ज़ा शौक़ लखनवी",
      "right_en": "Mirza Shauq Lakhnavi"
    },
    {
      "id": "u8-m4",
      "left_hi": "सहरुल-बयान (मसनवी)",
      "left_en": "Sehr-ul-Bayan",
      "right_hi": "मीर हसन",
      "right_en": "Mir Hasan"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "खड़ा डिनर सैयद मोहम्मद जाफ़री की ज़रीफ़ाना नज़्म है"',
    'Assemble the sentence identifying the genre and poet of "Khada Dinner":',
    NULL, NULL,
    '"खड़ा डिनर" से शुरू करें और "नज़्म है" पर समाप्त करें।', 'Start with "खड़ा डिनर" and finish with "नज़्म है".',
    'सही वाक्य: "खड़ा डिनर सैयद मोहम्मद जाफ़री की ज़रीफ़ाना नज़्म है"।', 'Correct sentence: "खड़ा डिनर सैयद मोहम्मद जाफ़री की ज़रीफ़ाना नज़्म है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "खड़ा डिनर पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Khada Dinner",
  "grammar_formula": "शीर्षक + शायर की + ज़रीफ़ाना नज़्म + है",
  "tokens": [
    "खड़ा",
    "डिनर",
    "सैयद",
    "मोहम्मद",
    "जाफ़री",
    "की",
    "ज़रीफ़ाना",
    "नज़्म",
    "है"
  ],
  "distractors": [
    "मर्सिया",
    "मसनवी"
  ],
  "correct_sentence": "खड़ा डिनर सैयद मोहम्मद जाफ़री की ज़रीफ़ाना नज़्म है",
  "pronunciation_hi": "ख-ड़ा डि-नर सै-यद मो-ह-म्मद जा-फ़-री की ज़-री-फ़ा-ना नज़्म है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "मिर्ज़ा ग़ालिब ने अपने भांजे आरिफ़ की मौत पर मर्सिया लिखा"',
    'Assemble the factual sentence on Ghalib’s personal elegy:',
    NULL, NULL,
    '"मिर्ज़ा ग़ालिब ने" से शुरू करें और "मर्सिया लिखा" अंत में रखें।', 'Start with "मिर्ज़ा ग़ालिब ने" and end with "मर्सिया लिखा".',
    'सही वाक्य: "मिर्ज़ा ग़ालिब ने अपने भांजे आरिफ़ की मौत पर मर्सिया लिखा"।', 'Correct sentence: "मिर्ज़ा ग़ालिब ने अपने भांजे आरिफ़ की मौत पर मर्सिया लिखा".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "ग़ालिब के मर्सिया पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Ghalib’s Marsiya",
  "grammar_formula": "कर्ता + अपने भांजे आरिफ़ की मौत पर + कर्म + क्रिया",
  "tokens": [
    "मिर्ज़ा",
    "ग़ालिब",
    "ने",
    "अपने",
    "भांजे",
    "आरिफ़",
    "की",
    "मौत",
    "पर",
    "मर्सिया",
    "लिखा"
  ],
  "distractors": [
    "क़सीदा",
    "अफ़साना"
  ],
  "correct_sentence": "मिर्ज़ा ग़ालिब ने अपने भांजे आरिफ़ की मौत पर मर्सिया लिखा",
  "pronunciation_hi": "मिर्-ज़ा ग़ा-लिब ने अ-प-ने भां-जे आ-रिफ़ की मौत पर मर्-सि-या लि-खा"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'संदर्भ प्रयोगशाला (मसनवी)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रश्न "मसनवी किसे कहते हैं? दो उदाहरण दें" का सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Select the best BSEB 2-mark answer defining Masnavi with two authentic examples:',
    NULL, NULL,
    'लंबी कथात्मक कविता + हर शेर के दोनों मिसरे हम-क़ाफ़िया + ज़हर-ए-इश्क़/सहरुल-बयान वाला उत्तर खोजें।', 'Look for long narrative poem, rhyming couplets, and authentic examples.',
    'मसनवी में हर शेर के दोनों मिसरे हम-क़ाफ़िया होते हैं ताकि लंबी कथा कही जा सके (जैसे ज़हर-ए-इश्क़, सहरुल-बयान)।', 'Defining rhyming narrative couplets with authentic Masnavi titles secures 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: मसनवी की परिभाषा व उदाहरण",
  "scene_title_en": "BSEB Rubric Check: Definition & Examples of Masnavi",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which answer meets the exact BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "मसनवी केवल दो पंक्तियों का एक छोटा-सा चुटकुला होता है।",
      "label_en": "A Masnavi is merely a two-line comic joke."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "मसनवी में केवल किसी बादशाह की तारीफ़ की जाती है।",
      "label_en": "A Masnavi only praises worldly kings."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "मसनवी गद्य (नस्र) में लिखी गई एक छोटी कहानी है।",
      "label_en": "A Masnavi is a short prose story."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "मसनवी वह लंबी कथात्मक नज़्म है जिसके हर शेर के दोनों मिसरे आपस में हम-क़ाफ़िया होते हैं; जैसे शौक़ लखनवी की \"ज़हर-ए-इश्क़\" और मीर हसन की \"सहरुल-बयान\"।",
      "label_en": "Masnavi is a long narrative poem in which every couplet has its own rhyming pair; e.g., Shauq Lakhnavi’s \"Zahr-e-Ishq\" and Mir Hasan’s \"Sehr-ul-Bayan\"."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'खड़ा डिनर विधा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सैयद मोहम्मद जाफ़री की नज़्म "खड़ा डिनर" किस प्रकार की नज़्म है?',
    'What type of poem is Syed Mohammad Jafri’s "Khada Dinner"?',
    $json$[{"key":"A","text_hi":"मर्सिया","text_en":"Elegy (Marsiya)"},{"key":"B","text_hi":"ज़रीफ़ाना / मज़ाहिया नज़्म (ظریفانہ نظم)","text_en":"Humorous / Satirical Poem (Zarifana)"},{"key":"C","text_hi":"हम्द","text_en":"Hamd"},{"key":"D","text_hi":"क़सीदा","text_en":"Qasida"}]$json$::jsonb, 'B',
    'इसमें आधुनिक बफ़े दावत पर हँसी-व्यंग्य किया गया है।', 'It humorously satirizes standing buffet dinners.',
    '"खड़ा डिनर" एक ज़रीफ़ाना (हास्य-व्यंग्य) नज़्म है।', 'Khada Dinner is a Zarifana (humorous/satirical) poem.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'आरिफ़ रिश्ता MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'जिस आरिफ़ की मौत पर मिर्ज़ा ग़ालिब ने मर्सिया लिखा, वह ग़ालिब का कौन था?',
    'How was Aarif (mourned in Ghalib’s Marsiya) related to Mirza Ghalib?',
    $json$[{"key":"A","text_hi":"भांजा (بھانجا — दत्तक पुत्र)","text_en":"Nephew (adopted son)"},{"key":"B","text_hi":"पिता","text_en":"Father"},{"key":"C","text_hi":"बड़ा भाई","text_en":"Elder brother"},{"key":"D","text_hi":"पड़ोसी","text_en":"Neighbor"}]$json$::jsonb, 'A',
    'ग़ालिब की पत्नी उमराव बेगम का भांजा जिसे उन्होंने बेटे जैसा पाला।', 'His wife’s nephew raised by Ghalib as a son.',
    'ज़ैनुल आबिदीन ख़ाँ "आरिफ़" ग़ालिब का भांजा था।', 'Aarif was Ghalib’s nephew and adopted son.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'शौक़ असली नाम MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'मशहूर मसनवी "ज़हर-ए-इश्क़" के शायर मिर्ज़ा शौक़ लखनवी का असली नाम क्या था?',
    'What was the real name of Mirza Shauq Lakhnavi?',
    $json$[{"key":"A","text_hi":"असदुल्लाह ख़ाँ","text_en":"Asadullah Khan"},{"key":"B","text_hi":"सैयद इकराम हुसैन","text_en":"Syed Ikram Hussain"},{"key":"C","text_hi":"तसद्दुक़ हुसैन ख़ाँ (تصدق حسین خاں)","text_en":"Tasadduq Hussain Khan"},{"key":"D","text_hi":"मुक़्तदा हसन","text_en":"Muqtada Hasan"}]$json$::jsonb, 'C',
    'वे लखनऊ के प्रसिद्ध शाही हकीम थे।', 'The royal Hakeem of Lucknow who authored Zahr-e-Ishq.',
    'मिर्ज़ा शौक़ लखनवी का असली नाम तसद्दुक़ हुसैन ख़ाँ था।', 'Mirza Shauq Lakhnavi’s real name was Tasadduq Hussain Khan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'पहली उर्दू मसनवी MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'उर्दू अदब की सबसे पहली मसनवी कौन-सी मानी जाती है?',
    'Which work is recognized as the very first Masnavi in Urdu literature?',
    $json$[{"key":"A","text_hi":"ज़हर-ए-इश्क़","text_en":"Zahr-e-Ishq"},{"key":"B","text_hi":"गुलज़ार-ए-नसीम","text_en":"Gulzar-e-Naseem"},{"key":"C","text_hi":"सहरुल-बयान","text_en":"Sehr-ul-Bayan"},{"key":"D","text_hi":"क़दम राव पदम राव (قدم راؤ پدم راؤ)","text_en":"Qadam Rao Padam Rao"}]$json$::jsonb, 'D',
    'दकन के शायर फ़ख़रुद्दीन निज़ामी द्वारा 15वीं सदी में रचित।', 'Composed by Deccani poet Fakhruddin Nizami in the 15th century.',
    'फ़ख़रुद्दीन निज़ामी की "क़दम राव पदम राव" उर्दू की प्रथम मसनवी है।', 'Qadam Rao Padam Rao by Fakhruddin Nizami is the earliest Urdu Masnavi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'अमर शेर पहचान MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    '"मौत से किस को रुस्तगारी है / आज वह कल हमारी बारी है" — यह मशहूर शेर किस शायर का है?',
    'Who composed the famous couplet "Maut se kis ko rustgaari hai..."?',
    $json$[{"key":"A","text_hi":"मिर्ज़ा शौक़ लखनवी (ज़हर-ए-इश्क़)","text_en":"Mirza Shauq Lakhnavi (Zahr-e-Ishq)"},{"key":"B","text_hi":"सैयद मोहम्मद जाफ़री","text_en":"Syed Mohammad Jafri"},{"key":"C","text_hi":"चकबस्त","text_en":"Chakbast"},{"key":"D","text_hi":"परवेज़ शाहिदी","text_en":"Parvez Shahidi"}]$json$::jsonb, 'A',
    'यह दरख़्शाँ में शामिल मसनवी "ज़हर-ए-इश्क़" का अमर शेर है।', 'Taken from the prescribed Masnavi "Zahr-e-Ishq".',
    'यह शेर मिर्ज़ा शौक़ लखनवी की मशहूर मसनवी "ज़हर-ए-इश्क़" से उद्धृत है।', 'This couplet comes from Mirza Shauq Lakhnavi’s Zahr-e-Ishq.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'Exam Pool: शोख़ी-ए-तहरीर', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"शोख़ी-ए-तहरीर (شوخیِ تحریر)" किस शायर के हास्य कलाम का मजमूआ है?',
    'Whose humorous poetry collection is titled "Shokhi-e-Tahrir"?',
    $json$[{"key":"A","text_hi":"मिर्ज़ा ग़ालिब","text_en":"Mirza Ghalib"},{"key":"B","text_hi":"सैयद मोहम्मद जाफ़री","text_en":"Syed Mohammad Jafri"},{"key":"C","text_hi":"दयाशंकर नसीम","text_en":"Dayashankar Naseem"},{"key":"D","text_hi":"निदा फ़ाज़ली","text_en":"Nida Fazli"}]$json$::jsonb, 'B',
    '"खड़ा डिनर" नज़्म इसी संग्रह में संकलित है।', 'The poem "Khada Dinner" appears in this collection.',
    '"शोख़ी-ए-तहरीर" सैयद मोहम्मद जाफ़री की प्रसिद्ध पुस्तक है।', 'Shokhi-e-Tahrir is by Syed Mohammad Jafri.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'Exam Pool: मर्सिया के अंग', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'पारंपरिक करबलाई मर्सिया के कुल कितने अज्ज़ा-ए-तरकीबी (अंग) होते हैं?',
    'How many classical structural parts (Ajza-e-Tarkeebi) does a Karbalai Marsiya contain?',
    $json$[{"key":"A","text_hi":"4","text_en":"4"},{"key":"B","text_hi":"6","text_en":"6"},{"key":"C","text_hi":"8","text_en":"8"},{"key":"D","text_hi":"12","text_en":"12"}]$json$::jsonb, 'C',
    'चेहरा, सरापा, रुख़्सत, आमद, रजज़, जंग, शहादत और बैन।', 'Count from Chehra through Bain.',
    'करबलाई मर्सिया के कुल 8 अज्ज़ा-ए-तरकीबी होते हैं।', 'A traditional Karbalai Marsiya has 8 structural components.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'Exam Pool: गुलज़ार-ए-नसीम', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'प्रसिद्ध उर्दू मसनवी "गुलज़ार-ए-नसीम" किस शायर की रचना है?',
    'Who composed the renowned Urdu Masnavi "Gulzar-e-Naseem"?',
    $json$[{"key":"A","text_hi":"मीर हसन","text_en":"Mir Hasan"},{"key":"B","text_hi":"शौक़ लखनवी","text_en":"Shauq Lakhnavi"},{"key":"C","text_hi":"फ़ख़रुद्दीन निज़ामी","text_en":"Fakhruddin Nizami"},{"key":"D","text_hi":"पंडित दयाशंकर नसीम","text_en":"Pandit Dayashankar Naseem"}]$json$::jsonb, 'D',
    'शीर्षक के अंत में ही शायर का तख़ल्लुस "नसीम" छिपा है।', 'The poet’s pen name "Naseem" appears right in the title.',
    '"गुलज़ार-ए-नसीम" पंडित दयाशंकर नसीम की अमर मसनवी है।', 'Gulzar-e-Naseem was authored by Pandit Dayashankar Naseem.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'ग़ालिब के शेर "लाज़िम था कि देखो मेरा रस्ता कोई दिन और / तन्हा गए क्यों अब रहो तन्हा कोई दिन और" की सरल व्याख्या लिखें।',
    'Explain Ghalib’s famous Marsiya couplet "Lazim tha ke dekho mera rasta koi din aur...".',
    NULL, NULL,
    'हवाला (आरिफ़ की मौत पर, ग़ालिब) + भांजे आरिफ़ से प्रेमभरा उलाहना लिखें।', 'Give reference to Ghalib’s elegy on Aarif and explain his tender paternal grief.',
    NULL, NULL,
    'यह मार्मिक शेर मिर्ज़ा ग़ालिब के शख़्सी मर्सिया **"आरिफ़ की मौत पर"** का मतला है। ग़ालिब अपने दिवंगत भांजे आरिफ़ से प्रेमभरा शिकवा करते हैं कि *"मैं उम्र में बड़ा था, पहले मुझे इस दुनिया से जाना था — तुम्हें कुछ दिन और मेरी प्रतीक्षा करनी चाहिए थी। तुम इतनी जल्दी अकेले क्यों चल दिए? अब कुछ दिन और क़ब्र में अकेले रहो, जल्द ही मैं भी तुम्हारे पास आ जाऊँगा।"*', 'This moving opening couplet is from Mirza Ghalib’s personal elegy **"Aarif Ki Maut Par"**. Addressing his departed nephew Aarif with tender grief, Ghalib reproaches him: *"Being elder, I should have gone first—you ought to have waited a few days more. Since you left alone in haste, now wait alone a little longer until I join you."*',
    $json$[{"cue_hi":"हवाला: मिर्ज़ा ग़ालिब का शख़्सी मर्सिया (आरिफ़ की मौत पर)","cue_en":"Reference: Ghalib’s elegy on Aarif"},{"cue_hi":"उलाहना: मेरी प्रतीक्षा करनी थी, जल्द मैं भी आऊँगा","cue_en":"Tender grief & longing for reunion"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शायर (ग़ालिब) व प्रसंग (भांजे आरिफ़ का निधन) का उल्लेख","criterion_en":"Cites Ghalib and context of Aarif’s death"},{"step_no":2,"marks":1,"criterion_hi":"दोनों मिसरों का सटीक और संवेदनशील अर्थ लिखने पर","criterion_en":"Accurately explains both lines and emotional tone"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0008-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch8', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'उर्दू मर्सिया और मसनवी की परिभाषा, प्रमुख विशेषताओं तथा दरख़्शाँ-2 में शामिल उदाहरणों (ग़ालिब व शौक़ लखनवी) का विस्तार से परिचय दें।',
    'Define Urdu Marsiya and Masnavi, outline their literary features, and illustrate them with Ghalib and Shauq Lakhnavi.',
    NULL, NULL,
    'मर्सिया (रसा, 2 भेद, 8 अंग) → ग़ालिब का आरिफ़ मर्सिया → मसनवी (कथात्मक, AA-BB) → शौक़ लखनवी व अन्य मसनवियाँ।', 'Cover Marsiya types/parts, Ghalib’s elegy, Masnavi structure, and Shauq/classic examples.',
    NULL, NULL,
    'उर्दू काव्य-साहित्य में **मर्सिया** और **मसनवी** दो अत्यंत समृद्ध विधाएँ हैं:

1. **मर्सिया की परिभाषा व भेद:** अरबी शब्द *रसा* से बना मर्सिया वह कविता है जिसमें किसी दिवंगत के निधन पर शोक और उसके सद्गुणों का बयान हो। इसके दो भेद हैं — **करबलाई मर्सिया** (मीर अनीस व मिर्ज़ा दबीर, 8 अंग: चेहरा से बैन तक) और **शख़्सी मर्सिया**।
2. **ग़ालिब का मर्सिया (आरिफ़ की मौत पर):** मिर्ज़ा ग़ालिब ने अपने दत्तक भांजे ज़ैनुल आबिदीन ख़ाँ आरिफ़ के असमय निधन (1852) पर अत्यंत मार्मिक शख़्सी मर्सिया लिखा — *"तुम माह-ए-शब-ए-चारदहुम थे मेरे घर के"*। इसकी सादगी और सच्चा दर्द अद्वितीय है।
3. **मसनवी की परिभाषा व संरचना:** *मसनवी* वह लंबी कथात्मक कविता है जिसके हर शेर के दोनों मिसरे आपस में हम-क़ाफ़िया (AA, BB, CC) होते हैं, जिससे लंबी कहानी सहजता से कही जा सके।
4. **शौक़ लखनवी व क्लासिक मसनवियाँ:** लखनऊ के शाही हकीम **मिर्ज़ा शौक़ लखनवी (तसद्दुक़ हुसैन ख़ाँ)** की *ज़हर-ए-इश्क़* अपनी दर्दभरी सादगी व मुहावरों के लिए अमर है। इसके साथ *क़दम राव पदम राव* (प्रथम), *सहरुल-बयान* (मीर हसन) और *गुलज़ार-ए-नसीम* (दयाशंकर नसीम) उर्दू मसनवी के शिखर हैं।', '**Marsiya** and **Masnavi** are two towering genres of classical Urdu poetry:

1. **Marsiya (Elegy):** Derived from Arabic *Rasa* (mourning), Marsiya eulogizes the departed. It divides into **Karbalai Marsiya** (perfected by Mir Anis and Mirza Dabeer in 8 parts from *Chehra* to *Bain*) and **Shakhsi (Personal) Marsiya**.
2. **Ghalib’s Elegy on Aarif:** Mourning his beloved adopted nephew Aarif (1852), Mirza Ghalib composed an immortal personal elegy (*"Lazim tha ke dekho mera rasta..."*), renowned for heartfelt simplicity and paternal grief.
3. **Masnavi (Narrative Verse):** Written in independent rhyming couplets (AA, BB, CC...), Masnavi accommodates long romantic, moral, or epic stories.
4. **Shauq Lakhnavi & Great Classics:** Lucknow physician **Mirza Shauq Lakhnavi (Tasadduq Hussain Khan)** wrote *Zahr-e-Ishq*, *Fareb-e-Ishq*, and *Bahar-e-Ishq*, standing alongside *Qadam Rao Padam Rao* (first Urdu Masnavi), Mir Hasan’s *Sehr-ul-Bayan*, and Dayashankar Naseem’s *Gulzar-e-Naseem*.',
    $json$[{"cue_hi":"मर्सिया = रसा से; करबलाई (8 अंग) व शख़्सी","cue_en":"Marsiya: Karbalai (8 parts) & Shakhsi"},{"cue_hi":"ग़ालिब का भांजे आरिफ़ (1852) पर अमर मर्सिया","cue_en":"Ghalib’s elegy on nephew Aarif"},{"cue_hi":"मसनवी = लंबी कथा, हर शेर के दोनों मिसरे हम-क़ाफ़िया","cue_en":"Masnavi: long narrative in rhyming couplets"},{"cue_hi":"शौक़ लखनवी (ज़हर-ए-इश्क़), मीर हसन, नसीम, निज़ामी","cue_en":"Shauq, Mir Hasan, Naseem, Nizami"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मर्सिया की परिभाषा, 2 भेद व 8 अंगों का उल्लेख","criterion_en":"Defines Marsiya, types, and 8 parts"},{"step_no":2,"marks":1.5,"criterion_hi":"ग़ालिब के \"आरिफ़ की मौत पर\" मर्सिया का विश्लेषण","criterion_en":"Analyzes Ghalib’s elegy on Aarif"},{"step_no":3,"marks":1.5,"criterion_hi":"मसनवी की परिभाषा व AA-BB संरचना स्पष्ट करना","criterion_en":"Defines Masnavi and couplet structure"},{"step_no":4,"marks":1,"criterion_hi":"शौक़ लखनवी व प्रमुख उर्दू मसनवियों के उदाहरण","criterion_en":"Cites Shauq Lakhnavi and classic Masnavis"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-10-MIL-UR-CH9 — Ghazalein (Mubarak Azimabadi, Ahmad Faraz, Hasan Naeem, Parveen Shakir, Irfan Siddiqui)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: दरख़्शाँ-2 ग़ज़लें (غزلیں — 5 महान शायर)",
  "title_en": "30-Second Mindmap: Darakhshan-2 Ghazals (Five Poets)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd9-root",
    "label_hi": "غزلیں (ग़ज़लें — 5 शायर)",
    "label_en": "Ghazalein (Five Poets)",
    "subtitle_hi": "दरख़्शाँ-2 · मतला-मक्ता तकनीक व 5 अमर ग़ज़लगो",
    "subtitle_en": "Darakhshan-2 · Ghazal Craft & 5 Master Poets"
  },
  "branches": [
    {
      "id": "urd9-b1",
      "label_hi": "1. ग़ज़ल की तकनीक (تکنیک)",
      "label_en": "1. Anatomy of a Ghazal",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd9-b1a",
          "label_hi": "मतला (पहला हम-क़ाफ़िया शेर) · मक्ता (तख़ल्लुस वाला आख़िरी शेर) · बैतुल-ग़ज़ल (सर्वश्रेष्ठ शेर)",
          "label_en": "Matla (opening) · Maqta (closing with pen name) · Bait-ul-Ghazal (best couplet)"
        },
        {
          "id": "urd9-b1b",
          "label_hi": "क़ाफ़िया (तुकांत शब्द) · रदीफ़ (अंत में ज्यों का त्यों दोहराया जाने वाला शब्द)",
          "label_en": "Qafiya (rhyming word) · Radeef (exact repeated refrain)"
        }
      ]
    },
    {
      "id": "urd9-b2",
      "label_hi": "2. बिहार के गौरव: मुबारक व हसन नईम",
      "label_en": "2. Bihar Poets: Mubarak & Hasan Naeem",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd9-b2a",
          "label_hi": "मुबारक अज़ीमाबादी (1869 ताजपुर, दरभंगा – 1958): दाग़ देहलवी के शागिर्द; संग्रह \"जलवा-ए-दाग़\" (1951)",
          "label_en": "Mubarak Azimabadi (1869 Darbhanga – 1958): Jalwa-e-Daagh (1951)"
        },
        {
          "id": "urd9-b2b",
          "label_hi": "हसन नईम (1924 पटना सिटी – 1991 मुंबई): असली नाम सैयद हसन; ग़ालिब इंस्टीट्यूट दिल्ली के निदेशक",
          "label_en": "Hasan Naeem (1924 Patna City – 1991): Director, Ghalib Institute Delhi"
        }
      ]
    },
    {
      "id": "urd9-b3",
      "label_hi": "3. अहमद फ़राज़ व परवीन शाकिर",
      "label_en": "3. Ahmad Faraz & Parveen Shakir",
      "color": "#B45309",
      "children": [
        {
          "id": "urd9-b3a",
          "label_hi": "अहमद फ़राज़ (1931 पेशावर – 2008): सैयद अहमद शाह; तन्हा-तन्हा, दर्द आशोब (\"दौलत-ए-दर्द को...\")",
          "label_en": "Ahmad Faraz (1931–2008): Syed Ahmad Shah; Tanha Tanha"
        },
        {
          "id": "urd9-b3b",
          "label_hi": "परवीन शाकिर (1952 कराची – 1994; पुश्तैनी गाँव चंदनपट्टी, दरभंगा, बिहार): \"ख़ुशबू\" (1977), सद-बर्ग",
          "label_en": "Parveen Shakir (1952–1994; ancestral village Chandnpatti, Darbhanga): Khushboo (1977)"
        }
      ]
    },
    {
      "id": "urd9-b4",
      "label_hi": "4. इरफ़ान सिद्दीक़ी (عرفان صدیقی)",
      "label_en": "4. Irfan Siddiqui",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd9-b4a",
          "label_hi": "जन्म: 1939 बदायूँ (उ.प्र.) | वफ़ात: 2004 लखनऊ | पिता: सलमान अहमद सिद्दीक़ी",
          "label_en": "Born 1939 Budaun (UP), Died 2004 Lucknow"
        },
        {
          "id": "urd9-b4b",
          "label_hi": "संग्रह: कैनवास, शब-ए-दरमियान, इश्क़-नामा; संस्कृत नाटक \"मालविकाग्निमित्रम्\" का उर्दू अनुवाद",
          "label_en": "Books: Canvas, Shab-e-Dar-Miyan, Ishq-Nama; translated Kalidasa’s Malavikagnimitram"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd9-sec1",
    "order": 1,
    "heading_hi": "1. ग़ज़ल (غزل) की बनावट: मतला, मक्ता, क़ाफ़िया, रदीफ़ और शाह-बैत",
    "heading_en": "1. Anatomy of an Urdu Ghazal: Matla, Maqta, Qafiya, Radeef & Shah-Bait",
    "analogy_hi": "ग़ज़ल को एक सुंदर मकान समझिए: **मतला** उसका मुख्य प्रवेश द्वार है, **क़ाफ़िया व रदीफ़** उसकी संगीतभरी ईंटें हैं, **शाह-बैत (बैतुल-ग़ज़ल)** उसका सबसे चमकदार कमरा है, और **मक्ता** वह अंतिम नेमप्लेट है जहाँ शायर अपना तख़ल्लुस (नाम) लिखता है!",
    "analogy_en": "Picture a Ghazal like a finely designed house: **Matla** is the entrance arch, **Qafiya & Radeef** are its musical bricks, **Shah-Bait** is the centerpiece hall, and **Maqta** is the closing nameplate bearing the poet’s pen name.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उर्दू ग़ज़ल के 5 अनिवार्य अंग (100% बोर्ड OMR डायग्राम)",
      "title_en": "Five Structural Elements of an Urdu Ghazal",
      "caption_hi": "हर शेर स्वतंत्र अर्थ रखता है, पर पूरी ग़ज़ल एक ही बहर, क़ाफ़िया व रदीफ़ में बँधी होती है",
      "caption_en": "Each couplet is self-contained while bound by unified meter, Qafiya, and Radeef",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 25,
          "width": 115,
          "height": 130,
          "rx": 10,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 72,
          "y": 60,
          "text_hi": "1. मतला (مطلع)",
          "text_en": "1. Matla",
          "fill": "#0F766E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 72,
          "y": 92,
          "text_hi": "पहला शेर (दोनों",
          "text_en": "First couplet",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 72,
          "y": 110,
          "text_hi": "मिसरे हम-क़ाफ़िया)",
          "text_en": "(both lines rhyme)",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 140,
          "y": 25,
          "width": 115,
          "height": 130,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 197,
          "y": 60,
          "text_hi": "2. क़ाफ़िया (قافیہ)",
          "text_en": "2. Qafiya",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 197,
          "y": 92,
          "text_hi": "रदीफ़ से पहले",
          "text_en": "Rhyming words",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 197,
          "y": 110,
          "text_hi": "तुकांत शब्द",
          "text_en": "before Radeef",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 265,
          "y": 25,
          "width": 115,
          "height": 130,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 322,
          "y": 60,
          "text_hi": "3. रदीफ़ (ردیف)",
          "text_en": "3. Radeef",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 322,
          "y": 92,
          "text_hi": "अंत में समान",
          "text_en": "Exact repeated",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 322,
          "y": 110,
          "text_hi": "दोहराया शब्द",
          "text_en": "closing refrain",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 390,
          "y": 25,
          "width": 115,
          "height": 130,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 447,
          "y": 60,
          "text_hi": "4. शाह-बैत",
          "text_en": "4. Shah-Bait",
          "fill": "#7C3AED",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 447,
          "y": 92,
          "text_hi": "बैतुल-ग़ज़ल:",
          "text_en": "Best couplet of",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 447,
          "y": 110,
          "text_hi": "सबसे श्रेष्ठ शेर",
          "text_en": "the whole ghazal",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 515,
          "y": 25,
          "width": 110,
          "height": 130,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 570,
          "y": 60,
          "text_hi": "5. मक्ता (مقطع)",
          "text_en": "5. Maqta",
          "fill": "#059669",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 570,
          "y": 92,
          "text_hi": "अंतिम शेर जिसमें",
          "text_en": "Closing couplet",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 570,
          "y": 110,
          "text_hi": "तख़ल्लुस आए",
          "text_en": "with Takhallus",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### ग़ज़ल की 5 अनिवार्य परिभाषाएँ (बोर्ड में हर साल 4+ अंक)\n- **ग़ज़ल का शाब्दिक अर्थ:** \"औरतों से या प्रेम की बातें करना\"। यह **क़सीदे की तश्बीब** से निकली है।\n- **मतला (مطلع):** ग़ज़ल का पहला शेर जिसके दोनों मिसरे हम-क़ाफ़िया व हम-रदीफ़ होते हैं। यदि दूसरा शेर भी वैसा ही हो, तो उसे **हुस्न-ए-मतला** (मतला-ए-सानी) कहते हैं।\n- **मक्ता (مقطع):** ग़ज़ल का अंतिम शेर जिसमें शायर अपना **तख़ल्लुस** इस्तेमाल करता है। (यदि अंतिम शेर में तख़ल्लुस न हो तो वह केवल आख़िरी शेर कहलाता है, मक्ता नहीं!)\n- **क़ाफ़िया और रदीफ़:** उदाहरण — *\"छुपा कर रखना\"* और *\"बचा कर रखना\"* में **छुपा/बचा** = क़ाफ़िया, और **कर रखना** = रदीफ़।",
    "concept_md_en": "### Five Must-Know Ghazal Definitions\n- **Origin:** Evolved out of the opening lyrical prelude (*Tashbeeb*) of the classical Qasida.\n- **Matla:** Opening couplet where both lines share Qafiya and Radeef.\n- **Maqta:** Concluding couplet containing the poet’s pen name (*Takhallus*).\n- **Qafiya vs. Radeef:** *Qafiya* changes its initial letters while keeping the same rhyming sound (*chhupa / bacha*), while *Radeef* repeats word-for-word (*kar rakhna*).",
    "exam_tip_hi": "BSEB का सदाबहार सवाल: *\"ग़ज़ल अरबी/उर्दू की किस सिन्फ़ से निकली है?\"* — **क़सीदे की तश्बीब से**; *\"ग़ज़ल के सबसे अच्छे शेर को क्या कहते हैं?\"* — **शाह-बैत / बैतुल-ग़ज़ल**!",
    "exam_tip_en": "Evergreen OMR questions: Ghazal evolved from **Qasida’s Tashbeeb**; best couplet = **Shah-Bait / Bait-ul-Ghazal**.",
    "glossary_terms": [
      {
        "term_hi": "मतला (مطلع)",
        "term_en": "Matla",
        "pronunciation_hi": "मत्-ला",
        "definition_hi": "ग़ज़ल का प्रथम शेर जिसके दोनों मिसरे तुकांत हों।",
        "definition_en": "Opening rhyming couplet of a Ghazal."
      },
      {
        "term_hi": "मक्ता (مقطع)",
        "term_en": "Maqta",
        "pronunciation_hi": "मक्-ता",
        "definition_hi": "ग़ज़ल का अंतिम शेर जिसमें शायर का तख़ल्लुस आए।",
        "definition_en": "Closing couplet bearing the poet’s pen name."
      }
    ],
    "quick_check": {
      "q_hi": "यदि ग़ज़ल के अंतिम शेर में शायर अपना तख़ल्लुस न लिखे, तो क्या वह मक्ता कहलाएगा?",
      "q_en": "If a Ghazal’s final couplet lacks the poet’s Takhallus, is it still called a Maqta?",
      "answer_hi": "**नहीं**, तख़ल्लुस के बिना वह केवल आख़िरी शेर कहलाएगा, मक्ता नहीं।",
      "answer_en": "**No** — without the poet’s pen name it is simply the last couplet, not a Maqta."
    }
  },
  {
    "id": "urd9-sec2",
    "order": 2,
    "heading_hi": "2. पाँचों महान ग़ज़लगो शायर — संपूर्ण बिहार बोर्ड जीवन-परिचय तालिका",
    "heading_en": "2. All Five Prescribed Ghazal Poets — Complete Board Reference Table",
    "analogy_hi": "दरख़्शाँ के ग़ज़ल खंड में 5 दिग्गज शायर हैं — और गर्व की बात है कि इनमें से **मुबारक अज़ीमाबादी (दरभंगा)**, **हसन नईम (पटना सिटी)** और **परवीन शाकिर (चंदनपट्टी, दरभंगा — पुश्तैनी जड़ें)** तीनों का सीधा संबंध बिहार से है!",
    "analogy_en": "Three of the five prescribed Ghazal masters—**Mubarak Azimabadi (Darbhanga)**, **Hasan Naeem (Patna City)**, and **Parveen Shakir (ancestral roots in Darbhanga)**—share proud ties with Bihar!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "दरख़्शाँ-2 के पाँचों ग़ज़लगो शायर (100% बोर्ड मास्टर चार्ट)",
      "title_en": "All Five Ghazal Poets of Darakhshan-2 (Master Table)",
      "headers_hi": [
        "शायर (شاعر)",
        "जन्म व वफ़ात",
        "असली नाम, संबंध व प्रमुख संग्रह"
      ],
      "headers_en": [
        "Poet",
        "Lifespan & Place",
        "Real Name, Bihar Link & Key Books"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुबारक अज़ीमाबादी",
            "1869 (ताजपुर, दरभंगा, बिहार) – 1958",
            "मुबारक हुसैन; दाग़ देहलवी के शागिर्द; संग्रह: जलवा-ए-दाग़ (1951); 1954 राष्ट्रपति सम्मान"
          ],
          "cells_en": [
            "Mubarak Azimabadi",
            "1869 (Darbhanga, Bihar) – 1958",
            "Mubarak Hussain; pupil of Daagh Dehlavi; Jalwa-e-Daagh (1951); 1954 President’s Award"
          ]
        },
        {
          "cells_hi": [
            "अहमद फ़राज़",
            "1931 (पेशावर) – 2008",
            "सैयद अहमद शाह; पेशावर वि.वि. में लेक्चरर; तन्हा-तन्हा, दर्द आशोब, नाबीना शहर में आईना"
          ],
          "cells_en": [
            "Ahmad Faraz",
            "1931 (Peshawar) – 2008",
            "Syed Ahmad Shah; collections: Tanha Tanha, Dard Aashob"
          ]
        },
        {
          "cells_hi": [
            "हसन नईम",
            "1924 (पटना सिटी, बिहार) – 1991 (मुंबई)",
            "सैयद हसन; ग़ालिब इंस्टीट्यूट दिल्ली के निदेशक रहे; क्लासिकी व आधुनिक ग़ज़ल का सुंदर संगम"
          ],
          "cells_en": [
            "Hasan Naeem",
            "1924 (Patna City, Bihar) – 1991 (Mumbai)",
            "Syed Hasan; former Director of Ghalib Institute, New Delhi"
          ]
        },
        {
          "cells_hi": [
            "परवीन शाकिर",
            "1952 (कराची) – 1994 (सड़क दुर्घटना)",
            "पिता: सैयद साक़िब हुसैन (चंदनपट्टी, दरभंगा, बिहार); पहला संग्रह: ख़ुशबू (1977), सद-बर्ग, ख़ुदकलामी"
          ],
          "cells_en": [
            "Parveen Shakir",
            "1952 (Karachi) – 1994",
            "Ancestral roots in Chandnpatti, Darbhanga, Bihar; Khushboo (1977), Sad-Barg"
          ]
        },
        {
          "cells_hi": [
            "इरफ़ान सिद्दीक़ी",
            "1939 (बदायूँ, उ.प्र.) – 2004 (लखनऊ)",
            "इरफ़ान अहमद सिद्दीक़ी; कैनवास, शब-ए-दरमियान, इश्क़-नामा; कालिदास के नाटक का उर्दू अनुवाद"
          ],
          "cells_en": [
            "Irfan Siddiqui",
            "1939 (Budaun) – 2004 (Lucknow)",
            "Irfan Ahmad Siddiqui; Canvas, Shab-e-Dar-Miyan, Ishq-Nama; translated Kalidasa"
          ]
        }
      ]
    },
    "concept_md_hi": "### हर शायर की 1 सबसे बड़ी परीक्षा पहचान (ज़ेहन में बैठा लें)\n1. **मुबारक अज़ीमाबादी:** उर्दू में **दाग़ देहलवी** और फ़ारसी में **अब्दुल हमीद परेशान** के शागिर्द; एकमात्र प्रसिद्ध शेरी मजमूआ **जलवा-ए-दाग़ (1951)**; 1954 में राष्ट्रपति पुरस्कार मिला।\n2. **अहमद फ़राज़:** आधुनिक रोमांटिक व इंक़लाबी ग़ज़ल के सिरमौर; दरभंगा-पटना से लेकर दुनिया भर के मुशायरों में बेहद लोकप्रिय (पटना के मुशायरे में कई बार आए)।\n3. **हसन नईम:** पटना के अज़ीमाबाद स्कूल की शान; दिल्ली के **ग़ालिब इंस्टीट्यूट** के डायरेक्टर रहे और विदेश मंत्रालय में भी सेवा दी।\n4. **परवीन शाकिर:** उर्दू में स्त्री-संवेदना (लहजा-ए-निस्वाँ) की सबसे मधुर आवाज़; उनके पिता बिहार के **चंदनपट्टी (दरभंगा)** से कराची गए थे; पहला संग्रह **\"ख़ुशबू\"** (1977) आते ही अमर हो गया।\n5. **इरफ़ान सिद्दीक़ी:** शास्त्रीय और आधुनिक बिंबों का अद्भुत मेल; उन्होंने महाकवि कालिदास के संस्कृत नाटक **मालविकाग्निमित्रम्** का उर्दू अनुवाद भी किया।",
    "concept_md_en": "### One-Line Exam Signatures of Each Poet\n1. **Mubarak Azimabadi:** Pupil of Daagh Dehlavi; *Jalwa-e-Daagh* (1951); 1954 Presidential honor.\n2. **Ahmad Faraz:** Celebrated modern lyrical and resistance poet (*Tanha Tanha*, *Dard Aashob*).\n3. **Hasan Naeem:** Born in Patna City (1924); Director of Ghalib Institute, New Delhi.\n4. **Parveen Shakir:** Ancestral village **Chandnpatti, Darbhanga (Bihar)**; debut classic *Khushboo* (1977).\n5. **Irfan Siddiqui:** Classical elegance with modern imagery; translated Kalidasa’s *Malavikagnimitram* into Urdu.",
    "exam_tip_hi": "बार-बार आने वाले 3 OMR हीरे: (1) परवीन शाकिर का पुश्तैनी गाँव = **चंदनपट्टी (दरभंगा)**, (2) मुबारक अज़ीमाबादी का संग्रह = **जलवा-ए-दाग़ (1951)**, (3) हसन नईम किस संस्थान के निदेशक थे? **ग़ालिब इंस्टीट्यूट, दिल्ली**।",
    "exam_tip_en": "Top 3 OMR gems: Parveen Shakir’s ancestral Bihar village = **Chandnpatti (Darbhanga)**; Mubarak’s book = **Jalwa-e-Daagh (1951)**; Hasan Naeem = **Ghalib Institute, Delhi**.",
    "glossary_terms": [
      {
        "term_hi": "शागिर्द (شاگرد)",
        "term_en": "Shaagird",
        "pronunciation_hi": "शा-गिर्द",
        "definition_hi": "शिष्य (मुबारक अज़ीमाबादी दाग़ देहलवी के शागिर्द थे)।",
        "definition_en": "Disciple or poetic pupil."
      },
      {
        "term_hi": "पुश्तैनी वतन",
        "term_en": "Ancestral Homeland",
        "pronunciation_hi": "पुश्-तै-नी व-तन",
        "definition_hi": "बाप-दादा का पैतृक गाँव (परवीन शाकिर का चंदनपट्टी, दरभंगा)।",
        "definition_en": "Ancestral village / family roots."
      }
    ],
    "quick_check": {
      "q_hi": "परवीन शाकिर के पहले ग़ज़ल-संग्रह का नाम और प्रकाशन वर्ष क्या है?",
      "q_en": "Name Parveen Shakir’s debut poetry collection and its publication year.",
      "answer_hi": "**\"ख़ुशबू (خوشبو)\" — 1977 ई.**।",
      "answer_en": "**\"Khushboo\" — 1977**."
    }
  },
  {
    "id": "urd9-sec3",
    "order": 3,
    "heading_hi": "3. ग़ज़ल की कलात्मक ख़ूबियाँ: इश्क़-ए-हक़ीक़ी, इश्क़-ए-मजाज़ी और तग़ज़्ज़ुल",
    "heading_en": "3. Aesthetic Soul of the Ghazal: Taghazzul, Metaphor & Depth",
    "analogy_hi": "अच्छी ग़ज़ल की सबसे बड़ी ख़ूबी **तग़ज़्ज़ुल (नर्मी, लय और कोमलता)** है — जैसे बाँसुरी की मधुर तान बिना शोर मचाए सीधे दिल में उतर जाती है, वैसे ही दो पंक्तियों का एक शेर जीवन का बड़ा सच कह जाता है!",
    "analogy_en": "Like a flute melody that enters the heart softly, **Taghazzul** (lyrical tenderness and suggestive depth) lets a two-line Ghazal couplet hold a lifetime of human emotion.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पाँचों ग़ज़लों के मुख्य भावनात्मक स्वर",
      "title_en": "Signature Emotional Notes Across the Five Ghazals",
      "direction": "LR",
      "steps": [
        {
          "id": "g1",
          "label_hi": "मुबारक व हसन नईम",
          "label_en": "Mubarak & Hasan Naeem",
          "detail_hi": "अज़ीमाबाद की तहज़ीब व क्लासिकी सलीक़ा",
          "detail_en": "Azimabad classical grace",
          "accent": "emerald"
        },
        {
          "id": "g2",
          "label_hi": "अहमद फ़राज़",
          "label_en": "Ahmad Faraz",
          "detail_hi": "दौलत-ए-दर्द व स्वाभिमानी प्रेम",
          "detail_en": "Dignity in love & sorrow",
          "accent": "indigo"
        },
        {
          "id": "g3",
          "label_hi": "परवीन शाकिर",
          "label_en": "Parveen Shakir",
          "detail_hi": "ख़ुशबू, हवा और नारी-हृदय की कोमलता",
          "detail_en": "Fragrance & feminine lyricism",
          "accent": "amber"
        },
        {
          "id": "g4",
          "label_hi": "इरफ़ान सिद्दीक़ी",
          "label_en": "Irfan Siddiqui",
          "detail_hi": "ऐतिहासिक प्रतीक व दार्शनिक गहराई",
          "detail_en": "Symbolic & philosophical depth",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "g1",
          "to": "g2",
          "label_hi": "परंपरा से आधुनिकता",
          "label_en": "Classical to Modern"
        },
        {
          "from": "g2",
          "to": "g3",
          "label_hi": "कोमल संवेदना",
          "label_en": "Delicate Lyricism"
        },
        {
          "from": "g3",
          "to": "g4",
          "label_hi": "बिंब-विधान",
          "label_en": "Rich Imagery"
        }
      ]
    },
    "concept_md_hi": "### ग़ज़ल के कुछ ज़रूरी तकनीकी शब्द (अक्सर OMR में पूछे जाते हैं)\n- **तग़ज़्ज़ुल (تغزل):** ग़ज़ल का वह कोमल, संगीतमय और संवेदनशील अंदाज़ जो उसे आम कविता से अलग बनाता है।\n- **इश्क़-ए-हक़ीक़ी:** ईश्वर (ख़ुदा) के प्रति आध्यात्मिक प्रेम।\n- **इश्क़-ए-मजाज़ी:** मानवीय या सांसारिक प्रेम।\n- **ग़ैर-मुरद्दफ़ ग़ज़ल:** जिस ग़ज़ल में केवल क़ाफ़िया हो और रदीफ़ न हो।",
    "concept_md_en": "### Technical Ghazal Terms for Toppers\n- **Taghazzul:** Soft lyrical music and suggestive emotional grace unique to the Ghazal.\n- **Ishq-e-Haqeeqi vs. Majazi:** Spiritual love of God vs. earthly human love.\n- **Ghair-Muraddaf Ghazal:** A Ghazal composed with Qafiya alone (without a Radeef).",
    "exam_tip_hi": "अगर किसी ग़ज़ल में रदीफ़ न हो तो उसे **ग़ैर-मुरद्दफ़ ग़ज़ल** कहते हैं — यह टॉपर्स श्रेणी का ऑब्जेक्टिव प्रश्न है!",
    "exam_tip_en": "Topper MCQ fact: A Ghazal without Radeef is called **Ghair-Muraddaf**.",
    "glossary_terms": [
      {
        "term_hi": "तग़ज़्ज़ुल (تغزل)",
        "term_en": "Taghazzul",
        "pronunciation_hi": "त-ग़-ज़्ज़ुल",
        "definition_hi": "ग़ज़ल की कोमल, मधुर और कलात्मक अभिव्यक्ति-शैली।",
        "definition_en": "Delicate lyrical essence of a Ghazal."
      },
      {
        "term_hi": "ग़ैर-मुरद्दफ़",
        "term_en": "Ghair-Muraddaf",
        "pronunciation_hi": "ग़ैर-मु-र-द्दफ़",
        "definition_hi": "बिना रदीफ़ की ग़ज़ल (जिसमें केवल क़ाफ़िया हो)।",
        "definition_en": "Ghazal without a Radeef refrain."
      }
    ],
    "quick_check": {
      "q_hi": "जिस ग़ज़ल में रदीफ़ न हो, केवल क़ाफ़िया हो, उसे क्या कहते हैं?",
      "q_en": "What is a Ghazal without Radeef called?",
      "answer_hi": "**ग़ैर-मुरद्दफ़ ग़ज़ल (غیر مردف غزل)**।",
      "answer_en": "**Ghair-Muraddaf Ghazal**."
    }
  },
  {
    "id": "urd9-sec4",
    "order": 4,
    "heading_hi": "4. ग़ज़ल के शेर की तशरीह कैसे करें? (प्रायोगिक उदाहरण व क़वायद)",
    "heading_en": "4. How to Score Full Marks on Ghazal Tashreeh + Grammar Tips",
    "analogy_hi": "ग़ज़ल का एक शेर बीज की तरह छोटा होता है, पर उसमें पूरा वृक्ष छिपा होता है। तशरीह करते समय पहले **शायर का नाम**, फिर **सीधा अर्थ**, और फिर **छिपा हुआ दार्शनिक या मानवीय भाव** खोल दें — पूरे अंक पक्के!",
    "analogy_en": "A Ghazal couplet is like a tiny seed holding an entire tree: state the poet, unpack the literal line, and reveal its deeper human insight for full marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ग़ज़ल खंड के महत्वपूर्ण शब्द — वाहिद-जमा व मुतज़ाद",
      "title_en": "Key Grammar Items from the Ghazal Chapter",
      "headers_hi": [
        "उर्दू शब्द",
        "व्याकरण रूप (जमा / मुतज़ाद)",
        "हिंदी अर्थ"
      ],
      "headers_en": [
        "Urdu Word",
        "Grammar Form",
        "Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "शेर (شعر)",
            "जमा: अशआर (اشعار)",
            "दो मिसरों की काव्य-पंक्ति"
          ],
          "cells_en": [
            "Sher",
            "Plural: Ash-aar",
            "Couplet / verse"
          ]
        },
        {
          "cells_hi": [
            "ग़ज़ल (غزل)",
            "जमा: ग़ज़लें / ग़ज़लियात",
            "प्रेम व संवेदना की काव्य विधा"
          ],
          "cells_en": [
            "Ghazal",
            "Plural: Ghazalein / Ghazaliyat",
            "Lyrical poetic form"
          ]
        },
        {
          "cells_hi": [
            "शायर (شاعر)",
            "जमा: शोअरा (شعراء)",
            "कवि / ग़ज़ल रचयिता"
          ],
          "cells_en": [
            "Shayar",
            "Plural: Sho-araa",
            "Poet"
          ]
        },
        {
          "cells_hi": [
            "ख़ुशबू (خوشبو)",
            "मुतज़ाद: बदबू (بدبو)",
            "सुगंध × दुर्गंध"
          ],
          "cells_en": [
            "Khushboo",
            "Antonym: Badboo",
            "Fragrance vs. foul odor"
          ]
        }
      ]
    },
    "concept_md_hi": "### ग़ज़ल तशरीह का सटीक बोर्ड नमूना (अहमद फ़राज़)\n> **दौलत-ए-दर्द को दुनिया से छुपा कर रखना / आँख में बूँद न हो दिल में समंदर रखना**\n- **हवाला:** यह शेर आधुनिक उर्दू के महान शायर **अहमद फ़राज़** की दरख़्शाँ-2 में शामिल ग़ज़ल का मतला है।\n- **तशरीह:** शायर स्वाभिमान और धैर्य की अनमोल सीख देते हैं कि अपने दुख-दर्द को एक क़ीमती खज़ाने (*दौलत-ए-दर्द*) की तरह दुनिया की नज़रों से छिपाकर रखो। तुम्हारे हृदय में भले ही दर्द का पूरा समंदर उमड़ रहा हो, पर आँखों से एक आँसू भी बाहर मत छलकने दो — सच्चा धैर्य और ख़ुद्दारी यही है।",
    "concept_md_en": "### Model Board Tashreeh (Ahmad Faraz)\n> *Daulat-e-dard ko duniya se chhupa kar rakhna / Aankh mein boond na ho dil mein samandar rakhna*\n- **Reference:** Opening couplet (*Matla*) of **Ahmad Faraz’s** prescribed Ghazal.\n- **Explanation:** The poet counsels quiet dignity and resilience: guard your sorrow like precious wealth away from public gaze; even if an ocean of grief surges in your heart, let not a single tear betray your composure.",
    "exam_tip_hi": "अहमद फ़राज़ का यह मतला (*\"दौलत-ए-दर्द को...\"*) और परवीन शाकिर का *\"वह तो ख़ुशबू है हवाओं में बिखर जाएगा\"* — दोनों हर साल तशरीह में सबसे ज़्यादा पूछे जाते हैं!",
    "exam_tip_en": "Master the Tashreeh of both Ahmad Faraz’s *\"Daulat-e-dard...\"* and Parveen Shakir’s *\"Woh toh khushboo hai...\"*!",
    "glossary_terms": [
      {
        "term_hi": "शोअरा (شعراء)",
        "term_en": "Sho-araa",
        "pronunciation_hi": "शो-अ-रा",
        "definition_hi": "कविगण (\"शायर\" का बहुवचन)।",
        "definition_en": "Poets (plural of Shayar)."
      },
      {
        "term_hi": "दौलत-ए-दर्द",
        "term_en": "Wealth of Sorrow",
        "pronunciation_hi": "दौ-ल-ते-दर्द",
        "definition_hi": "दर्द रूपी अमूल्य संवेदना।",
        "definition_en": "Treasure of heartfelt sensitivity."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू शब्द \"शायर (شاعر)\" और \"शेर (شعر)\" की शुद्ध जमा क्या है?",
      "q_en": "What are the exact Urdu plurals of \"Shayar\" and \"Sher\"?",
      "answer_hi": "शायर → **शोअरा (شعراء)** | शेर → **अशआर (اشعار)**।",
      "answer_en": "Shayar -> **Sho-araa** | Sher -> **Ash-aar**."
    }
  },
  {
    "id": "urd9-sec5-translation",
    "order": 5,
    "heading_hi": "5. अशआर-दर-अशआर उर्दू → सरल हिंदी व्याख्या व शब्दार्थ (पाँचों ग़ज़लें)",
    "heading_en": "5. Couplet-by-Couplet Explanation Across All Five Ghazals",
    "analogy_hi": "पाँचों शायरों के चुनिंदा अमर अशआर एक ही तालिका में मूल उर्दू और सरल हिंदी व्याख्या सहित दिए गए हैं ताकि आपकी तशरीह तैयारी 100% पक्की हो।",
    "analogy_en": "Signature couplets from all five prescribed Ghazal poets with accurate bilingual interpretations appear below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाँचों ग़ज़लों के प्रतिनिधि अशआर एवं सरल हिंदी व्याख्या",
      "title_en": "Representative Couplets of All 5 Ghazals & Explanations",
      "caption_hi": "मुबारक अज़ीमाबादी, अहमद फ़राज़, हसन नईम, परवीन शाकिर व इरफ़ान सिद्दीक़ी",
      "caption_en": "Key couplets for BSEB Tashreeh and poet identification",
      "headers_hi": [
        "शायर",
        "मूल उर्दू शेर (اردو)",
        "सरल हिंदी व्याख्या व भावार्थ"
      ],
      "headers_en": [
        "Poet",
        "Original Urdu Couplet",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुबारक अज़ीमाबादी",
            "کیا کہیے حسنِ یار کی نیرنگیوں کا حال / ہر لحظہ اک نیا سا تماشا نظر میں ہے",
            "प्रियतम के सौंदर्य और जीवन की रंगीनियों का क्या वर्णन करें; हर क्षण आँखों के सामने एक नया अनुपम सौंदर्य दिखाई देता है।"
          ],
          "cells_en": [
            "Mubarak Azimabadi",
            "کیا کہیے حسنِ یار کی نیرنگیوں کا حال / ہر لحظہ اک نیا سا تماشا نظر میں ہے",
            "How can one describe the wondrous hues of beauty—every moment unveils a fresh marvel before the eyes."
          ]
        },
        {
          "cells_hi": [
            "अहमद फ़राज़",
            "دولتِ درد کو دنیا سے چھپا کر رکھنا / آنکھ میں بوند نہ ہو دل میں سمندر رکھنا",
            "अपने दर्द की दौलत को दुनिया से छिपाकर रखो; दिल में भले ही ग़म का समंदर हो, पर आँखों में आँसू की एक बूँद न आने दो।"
          ],
          "cells_en": [
            "Ahmad Faraz",
            "دولتِ درد کو دنیا سے چھپا کر رکھنا / آنکھ میں بوند نہ ہو دل میں سمندر رکھنا",
            "Conceal the treasure of grief from the world; hold an ocean in your heart without letting a single drop reach your eye."
          ]
        },
        {
          "cells_hi": [
            "हसन नईम",
            "قلب و جاں حسن کی گہرائی میں ڈوبے ہیں مگر / یادِ ایامِ گزشتہ بھی ستاتی ہے ہمیں",
            "हृदय और प्राण सौंदर्य की गहराई में डूबे हैं, फिर भी बीते हुए सुनहरे दिनों की यादें मन को बार-बार भावुक कर जाती हैं।"
          ],
          "cells_en": [
            "Hasan Naeem",
            "قلب و جاں حسن کی گہرائی میں ڈوبے ہیں مگر / یادِ ایامِ گزشتہ بھی ستاتی ہے ہمیں",
            "Though heart and soul immerse in beauty’s depth, memories of bygone days continue to stir quiet longing."
          ]
        },
        {
          "cells_hi": [
            "परवीन शाकिर",
            "وہ تو خوشبو ہے ہواؤں میں بکھر جائے گا / مسئلہ پھول کا ہے پھول کدھر جائے گا",
            "प्रिय व्यक्ति तो सुगंध (ख़ुशबू) के समान है जो हवाओं में स्वतंत्र बिखर जाएगा; असली चिंता तो उस कोमल फूल (प्रेम करने वाले हृदय) की है कि वह कहाँ जाएगा!"
          ],
          "cells_en": [
            "Parveen Shakir",
            "وہ تو خوشبو ہے ہواؤں میں بکھر جائے گا / مسئلہ پھول کا ہے پھول کدھر جائے گا",
            "He is like fragrance free to drift upon the winds; the real question is where the rooted flower will go!"
          ]
        },
        {
          "cells_hi": [
            "इरफ़ान सिद्दीक़ी",
            "یہی چراغ بجھیں گے تو روشنی ہوگی / کہ شب کے بعد سحر کا ظہور ہونا ہے",
            "अंधकार और संघर्ष की रात के बाद नई सुबह का उदय निश्चित है; त्याग और तपस्या से ही सच्चा प्रकाश फैलता है।"
          ],
          "cells_en": [
            "Irfan Siddiqui",
            "یہی چراغ بجھیں گے تو روشنی ہوگی / کہ شب کے بعد سحر کا ظہور ہونا ہے",
            "After the long night of struggle, dawn inevitably appears; true radiance is born of quiet endurance."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **लहज़ा (لحظہ):** क्षण, पल।\n- **क़ल्ब-ओ-जाँ (قلب و جاں):** दिल और जान (हृदय व प्राण)।\n- **अय्याम-ए-गुज़िश्ता (ایامِ گزشتہ):** बीते हुए दिन।\n- **सहर (سحر):** भोर, प्रातःकाल।\n- **ज़ुहूर (ظہور):** प्रकट होना, उदय होना।",
    "concept_md_en": "### Essential Poetic Glossary\n- **Lahza:** Moment.\n- **Qalb-o-Jaan:** Heart and soul.\n- **Ayyaam-e-Guzishta:** Days gone by.\n- **Sahar:** Dawn.\n- **Zuhoor:** Emergence / dawning.",
    "exam_tip_hi": "परवीन शाकिर के शेर में **ख़ुशबू = आज़ाद हवा में बिखरने वाला** और **फूल = अपनी जगह ठहरा हुआ संवेदनशील हृदय** — यह उपमा ज़रूर स्पष्ट करें!",
    "exam_tip_en": "In Parveen Shakir’s couplet, highlight the contrast between **Khushboo (free to drift)** and **Phool (rooted, tender heart)**.",
    "glossary_terms": [
      {
        "term_hi": "क़ल्ब (قلب)",
        "term_en": "Qalb",
        "pronunciation_hi": "क़ल्ब",
        "definition_hi": "दिल या अंतःकरण।",
        "definition_en": "Heart / inner self."
      },
      {
        "term_hi": "अय्याम (ایام)",
        "term_en": "Ayyaam",
        "pronunciation_hi": "अ-य्याम",
        "definition_hi": "दिनों का समूह (\"यौम\" का बहुवचन)।",
        "definition_en": "Days / era (plural of Yaum)."
      }
    ],
    "quick_check": {
      "q_hi": "\"वह तो ख़ुशबू है हवाओं में बिखर जाएगा / मसअला फूल का है फूल किधर जाएगा\" — यह प्रसिद्ध शेर किसका है?",
      "q_en": "Who composed the iconic couplet \"Woh toh khushboo hai hawaon mein bikhar jayega...\"?",
      "answer_hi": "**परवीन शाकिर (پروین شاکر)**।",
      "answer_en": "**Parveen Shakir**."
    }
  },
  {
    "id": "urd9-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs (سوالات و جوابات)",
    "heading_en": "6. Complete Textbook Exercise Solutions & BSEB Past Questions",
    "analogy_hi": "ग़ज़ल खंड से हर वर्ष BSEB परीक्षा में 10+ अंक के वस्तुनिष्ठ, 2-अंकीय और तशरीह प्रश्न पूछे जाते हैं। नीचे सभी पाँच शायरों के पाठ्यपुस्तक सवालों के प्रामाणिक जवाब दिए गए हैं।",
    "analogy_en": "The Ghazal unit contributes 10+ marks annually in BSEB Urdu. Master every textbook Q&A below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ग़ज़ल खंड — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Ghazalein — Complete Textbook Exercise Q&A Bank",
      "caption_hi": "पाँचों ग़ज़लगो शायरों से संबंधित प्रामाणिक बोर्ड उत्तर",
      "caption_en": "Verified board answers covering all five Ghazal poets",
      "headers_hi": [
        "शायर व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Poet & Type",
        "Textbook Question",
        "Accurate Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुबारक — VS 1",
            "मुबारक अज़ीमाबादी कहाँ पैदा हुए और उनके उस्ताद कौन थे?",
            "1869 ई., ताजपुर (दरभंगा, बिहार); उस्ताद: दाग़ देहलवी।"
          ],
          "cells_en": [
            "Mubarak — VS 1",
            "Birthplace & poetic mentor of Mubarak Azimabadi?",
            "1869, Tajpur (Darbhanga, Bihar); mentor: Daagh Dehlavi."
          ]
        },
        {
          "cells_hi": [
            "मुबारक — VS 2",
            "मुबारक अज़ीमाबादी के शेरी मजमूए का नाम व वर्ष क्या है?",
            "\"जलवा-ए-दाग़\" (1951 ई.); 1954 में राष्ट्रपति पुरस्कार मिला।"
          ],
          "cells_en": [
            "Mubarak — VS 2",
            "Poetry collection & year of Mubarak Azimabadi?",
            "Jalwa-e-Daagh (1951); 1954 President’s Award."
          ]
        },
        {
          "cells_hi": [
            "अहमद फ़राज़ — VS",
            "अहमद फ़राज़ की पैदाइश कब और कहाँ हुई?",
            "1931 ई. में पेशावर में (असली नाम: सैयद अहमद शाह; वफ़ात 2008)।"
          ],
          "cells_en": [
            "Ahmad Faraz — VS",
            "Birth & real name of Ahmad Faraz?",
            "Born 1931 in Peshawar (real name: Syed Ahmad Shah; died 2008)."
          ]
        },
        {
          "cells_hi": [
            "हसन नईम — VS",
            "हसन नईम की पैदाइश कहाँ हुई और वे किस संस्थान के डायरेक्टर थे?",
            "1924 ई., पटना सिटी (बिहार); ग़ालिब इंस्टीट्यूट (दिल्ली) के निदेशक।"
          ],
          "cells_en": [
            "Hasan Naeem — VS",
            "Birthplace & institutional leadership of Hasan Naeem?",
            "1924, Patna City (Bihar); Director, Ghalib Institute (Delhi)."
          ]
        },
        {
          "cells_hi": [
            "परवीन शाकिर — VS 1",
            "परवीन शाकिर के आबा-ओ-अजदाद बिहार के किस गाँव के थे?",
            "चंदनपट्टी, ज़िला दरभंगा (बिहार); पिता: सैयद साक़िब हुसैन।"
          ],
          "cells_en": [
            "Parveen — VS 1",
            "Ancestral Bihar village of Parveen Shakir?",
            "Chandnpatti, Darbhanga district, Bihar."
          ]
        },
        {
          "cells_hi": [
            "परवीन शाकिर — VS 2",
            "परवीन शाकिर के पहले संग्रह का नाम क्या है?",
            "\"ख़ुशबू\" (1977 ई.); अन्य: सद-बर्ग, ख़ुदकलामी।"
          ],
          "cells_en": [
            "Parveen — VS 2",
            "First poetry book of Parveen Shakir?",
            "Khushboo (1977); also Sad-Barg, Khud-Kalami."
          ]
        },
        {
          "cells_hi": [
            "इरफ़ान सिद्दीक़ी — VS",
            "इरफ़ान सिद्दीक़ी ने कालिदास के किस संस्कृत नाटक का उर्दू अनुवाद किया?",
            "\"मालविकाग्निमित्रम्\" का उर्दू अनुवाद किया (जन्म 1939 बदायूँ, वफ़ात 2004 लखनऊ)।"
          ],
          "cells_en": [
            "Irfan — VS",
            "Which Kalidasa play did Irfan Siddiqui translate?",
            "Malavikagnimitram (born 1939 Budaun, died 2004 Lucknow)."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख 2-अंकीय व 5-अंकीय प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2024):** *ग़ज़ल के मतला और मक्ता में क्या फ़र्क़ है?*\n   - **उत्तर:** **मतला** ग़ज़ल का पहला शेर है जिसके दोनों मिसरे हम-क़ाफ़िया व हम-रदीफ़ होते हैं। **मक्ता** ग़ज़ल का आख़िरी शेर है जिसमें शायर अपना **तख़ल्लुस** (उपनाम) प्रयोग करता है।\n2. **प्रश्न (2M — BSEB 2023):** *मुबारक अज़ीमाबादी की शायरी की दो ख़ूबियाँ लिखें।*\n   - **उत्तर:** (1) दाग़ देहलवी की परंपरा के अनुसार साफ़-सुथरी, मुहावरेदार और मधुर ज़बान; (2) अज़ीमाबाद (पटना-दरभंगा) की क्लासिकी तहज़ीब और तसव्वुफ़ (आध्यात्मिकता) की गहराई।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *ग़ज़ल की परिभाषा, उसके प्रमुख अंग (मतला, मक्ता, क़ाफ़िया, रदीफ़, शाह-बैत) और बिहार से जुड़े दो ग़ज़लगो शायरों का परिचय दें।*\n   - **उत्तर:** ग़ज़ल उर्दू की सबसे लोकप्रिय काव्य विधा है जो क़सीदे की तश्बीब से निकली है। इसके हर शेर का अर्थ स्वतंत्र होता है। इसके 5 मुख्य अंग हैं — मतला (प्रथम तुकांत शेर), क़ाफ़िया (तुकांत शब्द), रदीफ़ (अंत का समान दोहराया शब्द), शाह-बैत (सर्वश्रेष्ठ शेर) और मक्ता (तख़ल्लुस वाला अंतिम शेर)। बिहार के दो महान ग़ज़लगो हैं — **मुबारक अज़ीमाबादी** (1869 ताजपुर, दरभंगा — *जलवा-ए-दाग़*) और **हसन नईम** (1924 पटना सिटी — ग़ालिब इंस्टीट्यूट के निदेशक)।",
    "concept_md_en": "### Key 2M & 5M Board Solutions\n1. **Q (2M — BSEB 2024):** *Differentiate Matla and Maqta.*\n   - **Ans:** **Matla** is the opening couplet where both lines rhyme; **Maqta** is the closing couplet containing the poet’s pen name (*Takhallus*).\n2. **Q (2M — BSEB 2023):** *Highlight two qualities of Mubarak Azimabadi’s Ghazals.*\n   - **Ans:** Pure, idiomatic diction inherited from Daagh Dehlavi, combined with Azimabad’s classical elegance and spiritual grace.\n3. **Q (5M — BSEB 2022, 2024):** *Define Ghazal, explain its 5 elements, and introduce two Bihar-born Ghazal poets.*\n   - **Ans:** Evolved from Qasida’s *Tashbeeb*, Ghazal consists of independent couplets united by meter, Qafiya, and Radeef—comprising Matla, Qafiya, Radeef, Shah-Bait, and Maqta. Bihar’s two illustrious Ghazal masters are **Mubarak Azimabadi** (1869 Darbhanga, *Jalwa-e-Daagh*) and **Hasan Naeem** (1924 Patna City, Ghalib Institute Director).",
    "exam_tip_hi": "परवीन शाकिर का जन्म **1952 (कराची)** और वफ़ात **1994 (सड़क हादसे में)** — तथा उनका पैतृक गाँव **चंदनपट्टी (दरभंगा, बिहार)** हर साल OMR में पूछा जाता है!",
    "exam_tip_en": "Lock Parveen Shakir’s key trio: Born **1952**, died **1994**, ancestral Bihar village **Chandnpatti (Darbhanga)**.",
    "glossary_terms": [
      {
        "term_hi": "बैतुल-ग़ज़ल (بیت الغزل)",
        "term_en": "Bait-ul-Ghazal",
        "pronunciation_hi": "बै-तुल-ग़-ज़ल",
        "definition_hi": "पूरी ग़ज़ल का सबसे बेहतरीन शेर (शाह-बैत)।",
        "definition_en": "Finest couplet of a Ghazal."
      },
      {
        "term_hi": "हुस्न-ए-मतला",
        "term_en": "Husn-e-Matla",
        "pronunciation_hi": "हुस्-ने-मत्-ला",
        "definition_hi": "मतला के तुरंत बाद आने वाला दूसरा हम-क़ाफ़िया शेर।",
        "definition_en": "Second rhyming couplet immediately following the Matla."
      }
    ],
    "quick_check": {
      "q_hi": "ग़ालिब इंस्टीट्यूट (नई दिल्ली) के निदेशक रहे पटना सिटी के शायर कौन हैं?",
      "q_en": "Which Patna-born Ghazal poet served as Director of Ghalib Institute, New Delhi?",
      "answer_hi": "**हसन नईम (حسن نعیم — 1924–1991)**।",
      "answer_en": "**Hasan Naeem (1924–1991)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "ग़ज़ल तकनीक",
      "fact_hi": "क़सीदे की तश्बीब से निकली; 5 अंग: मतला, क़ाफ़िया, रदीफ़, शाह-बैत (बैतुल-ग़ज़ल), मक्ता (तख़ल्लुस सहित)।",
      "fact_en": "From Qasida’s Tashbeeb; 5 parts: Matla, Qafiya, Radeef, Shah-Bait, Maqta."
    },
    {
      "tag": "मुबारक व हसन नईम",
      "fact_hi": "मुबारक अज़ीमाबादी (1869 दरभंगा – 1958, जलवा-ए-दाग़); हसन नईम (1924 पटना सिटी – 1991, ग़ालिब इंस्टीट्यूट)।",
      "fact_en": "Mubarak Azimabadi (1869 Darbhanga, Jalwa-e-Daagh); Hasan Naeem (1924 Patna)."
    },
    {
      "tag": "फ़राज़ व परवीन",
      "fact_hi": "अहमद फ़राज़ (1931 पेशावर – 2008, तन्हा-तन्हा); परवीन शाकिर (1952–1994, चंदनपट्टी दरभंगा, ख़ुशबू 1977)।",
      "fact_en": "Ahmad Faraz (1931–2008); Parveen Shakir (1952–1994, Darbhanga roots, Khushboo 1977)."
    },
    {
      "tag": "इरफ़ान सिद्दीक़ी",
      "fact_hi": "1939 (बदायूँ) – 2004 (लखनऊ); कैनवास, इश्क़-नामा; कालिदास के मालविकाग्निमित्रम् का अनुवाद।",
      "fact_en": "Irfan Siddiqui (1939–2004); Canvas, Ishq-Nama; translated Malavikagnimitram."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "क़ाफ़िया और रदीफ़ को आपस में उलट देना।",
      "mistake_en": "Swapping Qafiya and Radeef.",
      "fix_hi": "जो शब्द **अंत में बिल्कुल समान दोहराया** जाए वह **रदीफ़** है; उससे ठीक पहले बदलता हुआ तुकांत शब्द **क़ाफ़िया** है।",
      "fix_en": "**Radeef** repeats identically at the end; **Qafiya** rhymes right before it."
    },
    {
      "mistake_hi": "मुबारक अज़ीमाबादी का जन्म-स्थान पटना लिख देना (उनके नाम में \"अज़ीमाबादी\" देखकर)।",
      "mistake_en": "Writing Patna as Mubarak Azimabadi’s birthplace.",
      "fix_hi": "वे अज़ीमाबाद (पटना) में बसे व प्रसिद्ध हुए, पर उनका जन्म **ताजपुर, ज़िला दरभंगा (1869)** में हुआ था!",
      "fix_en": "He flourished in Patna/Azimabad, but was born in **Tajpur, Darbhanga (1869)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मतला, मक्ता, क़ाफ़िया, रदीफ़ और शाह-बैत",
      "topic_en": "Ghazal Anatomy (Matla, Maqta, Qafiya, Radeef)",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अहमद फ़राज़ व परवीन शाकिर के अशआर की तशरीह",
      "topic_en": "Tashreeh of Ahmad Faraz & Parveen Shakir",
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
  'bseb-10-mil-ur-ch9',
  3,
  'छात्र ग़ज़ल के पाँचों तकनीकी अंग पहचान सकेंगे, पाँचों शायरों के जीवनी तथ्य याद करेंगे और प्रमुख अशआर की सप्रसंग तशरीह शुद्धता से लिख सकेंगे।',
  'Students will identify all 5 Ghazal components, recall biographies of all 5 poets, and write full-marks verse explanations.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "ग़ज़ल की तकनीक — मतला, मक्ता, क़ाफ़िया, रदीफ़",
    "phase_en": "Ghazal Anatomy — Live Board Breakdown",
    "teacher_action_hi": "ब्लैकबोर्ड पर अहमद फ़राज़ का मतला लिखकर रेखांकित करके क़ाफ़िया (छुपा/बचा) और रदीफ़ (कर रखना) दिखाएँ। मतला, मक्ता व शाह-बैत की परिभाषाएँ नोट कराएँ।",
    "teacher_action_en": "Underline Qafiya and Radeef live on Ahmad Faraz’s opening couplet; define Matla, Maqta, and Shah-Bait.",
    "student_check_hi": "परवीन शाकिर के शेर में क़ाफ़िया और रदीफ़ छात्रों से पहचानवाएँ।",
    "student_check_en": "Have students spot Qafiya and Radeef in Parveen Shakir’s couplet."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बिहार के शायर: मुबारक अज़ीमाबादी, हसन नईम व परवीन शाकिर",
    "phase_en": "Bihar-Linked Poets: Mubarak, Hasan Naeem & Parveen Shakir",
    "teacher_action_hi": "दरभंगा (ताजपुर व चंदनपट्टी) और पटना सिटी से इन तीनों शायरों का गौरवशाली संबंध बताकर उनकी ग़ज़लों का तरन्नुम वाचन करें।",
    "teacher_action_en": "Highlight Darbhanga and Patna City connections and recite representative couplets rhythmically.",
    "student_check_hi": "जलवा-ए-दाग़ (1951), ख़ुशबू (1977) और ग़ालिब इंस्टीट्यूट का मौखिक परीक्षण लें।",
    "student_check_en": "Oral check on Jalwa-e-Daagh, Khushboo, and Ghalib Institute."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "अहमद फ़राज़, इरफ़ान सिद्दीक़ी व बोर्ड तशरीह अभ्यास",
    "phase_en": "Ahmad Faraz, Irfan Siddiqui & Tashreeh Drill",
    "teacher_action_hi": "अहमद फ़राज़ और इरफ़ान सिद्दीक़ी (कालिदास अनुवाद) के मुख्य शेरों की 3-कदम तशरीह कॉपी में कराएँ और पाँचों शायरों की क्विज़ लें।",
    "teacher_action_en": "Guide 3-step Tashreeh on Faraz and Siddiqui and run a 5-poet rapid quiz.",
    "student_check_hi": "हर छात्र से एक शेर की तशरीह 3 वाक्यों में जाँचें।",
    "student_check_en": "Review each student’s 3-sentence verse explanation."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड ग़ज़ल मास्टर बॉक्स (غزلیں)",
    "heading_en": "Blackboard Ghazal Reference Box",
    "points_hi": [
      "ग़ज़ल के 5 अंग: मतला (पहला) · क़ाफ़िया (तुकांत) · रदीफ़ (अंत में समान शब्द) · शाह-बैत (सर्वश्रेष्ठ) · मक्ता (तख़ल्लुस)",
      "मुबारक अज़ीमाबादी (1869 ताजपुर, दरभंगा): दाग़ के शागिर्द, जलवा-ए-दाग़ (1951)",
      "हसन नईम (1924 पटना सिटी): ग़ालिब इंस्टीट्यूट दिल्ली | परवीन शाकिर (1952–94, चंदनपट्टी दरभंगा): ख़ुशबू (1977)",
      "अहमद फ़राज़ (1931 पेशावर): तन्हा-तन्हा | इरफ़ान सिद्दीक़ी (1939 बदायूँ): कैनवास, मालविकाग्निमित्रम् अनुवाद"
    ],
    "points_en": [
      "5 Parts: Matla, Qafiya, Radeef, Shah-Bait, Maqta",
      "Mubarak Azimabadi (1869 Darbhanga): Jalwa-e-Daagh (1951)",
      "Hasan Naeem (1924 Patna) | Parveen Shakir (Darbhanga roots): Khushboo (1977)",
      "Ahmad Faraz (1931): Tanha Tanha | Irfan Siddiqui (1939): Canvas, Kalidasa translation"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "क़ाफ़िया और रदीफ़ खोजो (5-मिनट ब्लैकबोर्ड चुनौती)",
    "title_en": "Spot the Qafiya & Radeef (5-Min Challenge)",
    "materials_hi": "चॉक और ब्लैकबोर्ड पर लिखे 3 शेर",
    "materials_en": "Chalkboard with 3 Ghazal couplets",
    "steps_hi": "छात्र बारी-बारी से बोर्ड पर आकर प्रत्येक शेर में क़ाफ़िया पर गोला और रदीफ़ के नीचे रेखा खींचें।",
    "steps_en": "Students come to the board to circle the Qafiya and underline the Radeef in each couplet."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मतला, मक्ता, क़ाफ़िया, रदीफ़ और शाह-बैत की 1-1 पंक्ति की परिभाषा लिखें।",
    "task_en": "Write crisp 1-line definitions for all 5 Ghazal terms."
  },
  {
    "level": "BOARD",
    "task_hi": "पाँचों ग़ज़लगो शायरों की तालिका बनाएँ और सभी 7 मुख़्तसर तरीन सवाल हल करें।",
    "task_en": "Complete the 5-poet table and all 7 very-short textbook questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अहमद फ़राज़ और परवीन शाकिर के 1-1 शेर की संपूर्ण 3-कदम तशरीह लिखें।",
    "task_en": "Write full 3-step Tashreeh for one couplet each by Ahmad Faraz and Parveen Shakir."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "ग़ज़ल के किसी भी अंतिम शेर को मक्ता कह देना।",
    "misconception_en": "Calling every last couplet of a Ghazal a Maqta.",
    "correction_hi": "मक्ता तभी कहलाता है जब अंतिम शेर में शायर का **तख़ल्लुस (पेन नेम)** मौजूद हो।",
    "correction_en": "Only a closing couplet containing the poet’s **Takhallus** qualifies as a Maqta."
  },
  {
    "misconception_hi": "परवीन शाकिर का जन्म-स्थान दरभंगा लिख देना।",
    "misconception_en": "Writing Darbhanga as Parveen Shakir’s birthplace.",
    "correction_hi": "उनका जन्म **कराची (1952)** में हुआ था; **चंदनपट्टी (दरभंगा, बिहार)** उनके पिता व पूर्वजों का पुश्तैनी गाँव था।",
    "correction_en": "She was born in **Karachi (1952)**; **Chandnpatti (Darbhanga)** was her ancestral family village."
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
    '10000013-0009-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'ग़ज़ल तकनीक फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'ग़ज़ल के पाँचों तकनीकी अंग (मतला, मक्ता, क़ाफ़िया, रदीफ़, शाह-बैत) याद करें।',
    'Recall all five structural elements of an Urdu Ghazal.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "مطلع · مقطع · قافیہ · ردیف · شاہ بیت — पाँचों की सटीक पहचान बताएँ।",
  "front_en": "Matla · Maqta · Qafiya · Radeef · Shah-Bait — Define each.",
  "back_hi": "मतला = पहला हम-क़ाफ़िया शेर · मक्ता = तख़ल्लुस वाला आख़िरी शेर · क़ाफ़िया = तुकांत शब्द · रदीफ़ = अंत में ज्यों का त्यों दोहराया शब्द · शाह-बैत = ग़ज़ल का सर्वश्रेष्ठ शेर।",
  "back_en": "Matla = opening couplet · Maqta = closing with pen name · Qafiya = rhyme · Radeef = refrain · Shah-Bait = best couplet.",
  "pronunciation_hi": "मत्-ला · मक्-ता · क़ा-फ़ि-या · र-दीफ़ · शाह-बैत",
  "mnemonic_hi": "मतला = शुरुआत (\"तुलू\" = उदय), मक्ता = अंत (\"क़ता\" = समाप्त)!",
  "mnemonic_en": "Matla = Rising/Opening; Maqta = Cutting/Closing!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'बिहार ग़ज़लगो फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मुबारक अज़ीमाबादी, हसन नईम और परवीन शाकिर के बिहार से जुड़े तथ्य याद करें।',
    'Recall Bihar links and famous works of Mubarak Azimabadi, Hasan Naeem, and Parveen Shakir.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मुबारक अज़ीमाबादी · हसन नईम · परवीन शाकिर — बिहार संबंध व प्रमुख किताब बताएँ।",
  "front_en": "Mubarak Azimabadi · Hasan Naeem · Parveen Shakir — Bihar link & key book.",
  "back_hi": "मुबारक: 1869 ताजपुर (दरभंगा), जलवा-ए-दाग़ (1951) · हसन नईम: 1924 पटना सिटी, ग़ालिब इंस्टीट्यूट · परवीन शाकिर: पुश्तैनी गाँव चंदनपट्टी (दरभंगा), ख़ुशबू (1977)।",
  "back_en": "Mubarak: 1869 Darbhanga, Jalwa-e-Daagh · Hasan Naeem: 1924 Patna City, Ghalib Inst. · Parveen Shakir: Chandnpatti Darbhanga roots, Khushboo (1977).",
  "pronunciation_hi": "जल्-वा-ए-दाग़ · चं-दन-प-ट्टी, द-र-भं-गा · ख़ुश-बू",
  "mnemonic_hi": "दरभंगा दो बार (ताजपुर मुबारक + चंदनपट्टी परवीन) और पटना सिटी (हसन नईम)!",
  "mnemonic_en": "Darbhanga twice (Mubarak + Parveen’s roots) & Patna City (Hasan Naeem)!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'शायर व संग्रह मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के ग़ज़लगो शायरों को स्तंभ B की सही कृति/पहचान से मिलाएँ:',
    'Match each Ghazal poet in Column A with their exact book or fact in Column B:',
    NULL, NULL,
    'पाँचों ग़ज़लगो शायरों की मुख्य पुस्तकों को सही जोड़ें।', 'Pair each poet with their signature collection or achievement.',
    'मुबारक अज़ीमाबादी = जलवा-ए-दाग़, परवीन शाकिर = ख़ुशबू (1977), अहमद फ़राज़ = तन्हा-तन्हा, इरफ़ान सिद्दीक़ी = कैनवास व मालविकाग्निमित्रम्।', 'All four poets match their authentic literary works.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "शायर और संग्रह मिलाएँ",
  "instruction_en": "Match Ghazal poets with their collections",
  "pairs": [
    {
      "id": "u9-m1",
      "left_hi": "मुबारक अज़ीमाबादी",
      "left_en": "Mubarak Azimabadi",
      "right_hi": "जलवा-ए-दाग़ (1951)",
      "right_en": "Jalwa-e-Daagh (1951)"
    },
    {
      "id": "u9-m2",
      "left_hi": "परवीन शाकिर",
      "left_en": "Parveen Shakir",
      "right_hi": "ख़ुशबू (1977) व सद-बर्ग",
      "right_en": "Khushboo (1977) & Sad-Barg"
    },
    {
      "id": "u9-m3",
      "left_hi": "अहमद फ़राज़",
      "left_en": "Ahmad Faraz",
      "right_hi": "तन्हा-तन्हा व दर्द आशोब",
      "right_en": "Tanha Tanha & Dard Aashob"
    },
    {
      "id": "u9-m4",
      "left_hi": "इरफ़ान सिद्दीक़ी",
      "left_en": "Irfan Siddiqui",
      "right_hi": "कैनवास व मालविकाग्निमित्रम् अनुवाद",
      "right_en": "Canvas & Malavikagnimitram translation"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "ग़ज़ल के पहले शेर को मतला कहते हैं"',
    'Assemble the exact definition of Matla:',
    NULL, NULL,
    '"ग़ज़ल के" से शुरू करें और "कहते हैं" पर समाप्त करें।', 'Start with "ग़ज़ल के" and finish with "कहते हैं".',
    'सही वाक्य: "ग़ज़ल के पहले शेर को मतला कहते हैं"।', 'Correct sentence: "ग़ज़ल के पहले शेर को मतला कहते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मतला की परिभाषा पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the definition of Matla",
  "grammar_formula": "ग़ज़ल के + पहले शेर को + मतला + कहते हैं",
  "tokens": [
    "ग़ज़ल",
    "के",
    "पहले",
    "शेर",
    "को",
    "मतला",
    "कहते",
    "हैं"
  ],
  "distractors": [
    "मक्ता",
    "आख़िरी"
  ],
  "correct_sentence": "ग़ज़ल के पहले शेर को मतला कहते हैं",
  "pronunciation_hi": "ग़-ज़ल के पह-ले शेर को मत्-ला कह-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "परवीन शाकिर का पहला शेरी मजमूआ ख़ुशबू है"',
    'Assemble the sentence on Parveen Shakir’s debut collection:',
    NULL, NULL,
    '"परवीन शाकिर का" से आरंभ करें और "ख़ुशबू है" अंत में रखें।', 'Begin with "परवीन शाकिर का" and conclude with "ख़ुशबू है".',
    'सही वाक्य: "परवीन शाकिर का पहला शेरी मजमूआ ख़ुशबू है"।', 'Correct sentence: "परवीन शाकिर का पहला शेरी मजमूआ ख़ुशबू है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "परवीन शाकिर के पहले संग्रह पर वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Parveen Shakir’s debut book",
  "grammar_formula": "शायरा का + पहला शेरी मजमूआ + ख़ुशबू है",
  "tokens": [
    "परवीन",
    "शाकिर",
    "का",
    "पहला",
    "शेरी",
    "मजमूआ",
    "ख़ुशबू",
    "है"
  ],
  "distractors": [
    "अक्स",
    "अलाव"
  ],
  "correct_sentence": "परवीन शाकिर का पहला शेरी मजमूआ ख़ुशबू है",
  "pronunciation_hi": "प-र-वीन शा-किर का पह-ला शे-री मज्-मू-आ ख़ुश-बू है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'संदर्भ प्रयोगशाला (तशरीह)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'अहमद फ़राज़ के शेर "दौलत-ए-दर्द को दुनिया से छुपा कर रखना / आँख में बूँद न हो दिल में समंदर रखना" की सर्वोत्तम व्याख्या चुनें:',
    'Pick the best BSEB explanation of Ahmad Faraz’s famous couplet "Daulat-e-dard ko...":',
    NULL, NULL,
    'स्वाभिमान, धैर्य और दुनिया से अपना दर्द छिपाकर रखने का भाव खोजें।', 'Look for dignity, quiet endurance, and hiding inner grief from public view.',
    'दिल में दर्द का समंदर होते हुए भी आँखों से आँसू न बहने देना — यही स्वाभिमान और धैर्य इस शेर का असली भाव है।', 'Highlighting composed dignity despite deep inner grief matches Ahmad Faraz’s exact meaning.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB तशरीह मूल्यांकन: अहमद फ़राज़ का मतला",
  "scene_title_en": "BSEB Rubric Check: Ahmad Faraz’s Opening Couplet",
  "prompt_hi": "इनमें से कौन-सी व्याख्या पूरे 2/2 अंक प्राप्त करेगी?",
  "prompt_en": "Which explanation secures full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "अहमद फ़राज़ कहते हैं कि अपने दर्द को अनमोल दौलत समझकर दुनिया की नज़रों से छिपाकर रखो; दिल में भले ही ग़म का समंदर हो, पर स्वाभिमान से आँखों में एक भी आँसू न आने दो।",
      "label_en": "Ahmad Faraz advises guarding grief like precious wealth from the world’s gaze; even if an ocean of sorrow fills the heart, maintain dignity without letting a tear fall."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "शायर कहते हैं कि समुद्र के किनारे पैसा छिपाकर रखना चाहिए ताकि कोई चुरा न ले।",
      "label_en": "The poet advises hiding gold coins beside the ocean shore."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "इसमें बारिश के मौसम में नाव चलाने के नियम बताए गए हैं।",
      "label_en": "It describes rules for sailing boats during the monsoon."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "शायर चाहते हैं कि हर इंसान सड़क पर ज़ोर-ज़ोर से रोकर सबको अपना दुख सुनाए।",
      "label_en": "The poet urges everyone to weep loudly in public."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'ग़ज़ल का पहला शेर MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'ग़ज़ल के पहले शेर को (जिसके दोनों मिसरे हम-क़ाफ़िया हों) क्या कहते हैं?',
    'What is the opening rhyming couplet of a Ghazal called?',
    $json$[{"key":"A","text_hi":"मतला (مطلع)","text_en":"Matla"},{"key":"B","text_hi":"मक्ता (مقطع)","text_en":"Maqta"},{"key":"C","text_hi":"रदीफ़ (ردیف)","text_en":"Radeef"},{"key":"D","text_hi":"क़सीदा","text_en":"Qasida"}]$json$::jsonb, 'A',
    'इसका शाब्दिक अर्थ "उदय होने या शुरू होने का स्थान" है।', 'Its Arabic root literally means "the place of rising/beginning".',
    'ग़ज़ल के प्रथम हम-क़ाफ़िया शेर को मतला (مطلع) कहते हैं।', 'The opening rhyming couplet of a Ghazal is called Matla.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'मक्ता पहचान MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'ग़ज़ल के उस आख़िरी शेर को क्या कहते हैं जिसमें शायर अपना तख़ल्लुस इस्तेमाल करता है?',
    'What is the closing couplet of a Ghazal containing the poet’s pen name called?',
    $json$[{"key":"A","text_hi":"मतला","text_en":"Matla"},{"key":"B","text_hi":"मक्ता (مقطع)","text_en":"Maqta"},{"key":"C","text_hi":"हुस्न-ए-मतला","text_en":"Husn-e-Matla"},{"key":"D","text_hi":"बहर","text_en":"Bahr"}]$json$::jsonb, 'B',
    'जहाँ ग़ज़ल समाप्त होती है और शायर अपना नाम दर्ज करता है।', 'Derived from the Arabic root meaning "to conclude".',
    'तख़ल्लुस वाले अंतिम शेर को मक्ता (مقطع) कहते हैं।', 'The concluding couplet with the poet’s Takhallus is called Maqta.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'मुबारक अज़ीमाबादी संग्रह MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'मुबारक अज़ीमाबादी के प्रसिद्ध शेरी मजमूए का नाम क्या है?',
    'What is the title of Mubarak Azimabadi’s famous poetry collection?',
    $json$[{"key":"A","text_hi":"ख़ुशबू","text_en":"Khushboo"},{"key":"B","text_hi":"तन्हा-तन्हा","text_en":"Tanha Tanha"},{"key":"C","text_hi":"जलवा-ए-दाग़ (جلوۂ داغ — 1951)","text_en":"Jalwa-e-Daagh (1951)"},{"key":"D","text_hi":"कैनवास","text_en":"Canvas"}]$json$::jsonb, 'C',
    'उनके उस्ताद दाग़ देहलवी का नाम इस संग्रह के शीर्षक में जुड़ा है।', 'Named in tribute to his mentor Daagh Dehlavi.',
    'मुबारक अज़ीमाबादी का प्रसिद्ध शेरी मजमूआ "जलवा-ए-दाग़" (1951) है।', 'Jalwa-e-Daagh (1951) is Mubarak Azimabadi’s celebrated collection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'परवीन शाकिर बिहार लिंक MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रसिद्ध शायरा परवीन शाकिर के आबा-ओ-अजदाद बिहार के किस ज़िले के थे?',
    'To which district of Bihar did Parveen Shakir’s ancestors belong?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"गया","text_en":"Gaya"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"दरभंगा (चंदनपट्टी गाँव)","text_en":"Darbhanga (Chandnpatti village)"}]$json$::jsonb, 'D',
    'उनके पिता सैयद साक़िब हुसैन चंदनपट्टी (दरभंगा) से थे।', 'Her ancestral village Chandnpatti lies in this Mithila district.',
    'परवीन शाकिर के पूर्वज बिहार के दरभंगा ज़िले के चंदनपट्टी गाँव के निवासी थे।', 'Parveen Shakir’s family hailed from Chandnpatti, Darbhanga district.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'ग़ज़ल की उत्पत्ति MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'उर्दू ग़ज़ल किस प्राचीन काव्य विधा की "तश्बीब" से उत्पन्न हुई है?',
    'From the "Tashbeeb" (opening section) of which classical genre did the Urdu Ghazal originate?',
    $json$[{"key":"A","text_hi":"क़सीदा (قصیدہ)","text_en":"Qasida"},{"key":"B","text_hi":"मर्सिया","text_en":"Marsiya"},{"key":"C","text_hi":"ड्रामा","text_en":"Drama"},{"key":"D","text_hi":"अफ़साना","text_en":"Afsana"}]$json$::jsonb, 'A',
    'दरबारी प्रशंसा-काव्य के शुरुआती प्रेम-सौंदर्य भाग से ग़ज़ल अलग होकर स्वतंत्र विधा बनी।', 'It branched off from the lyrical opening of the classical praise ode.',
    'ग़ज़ल क़सीदे की तश्बीब (आरंभिक प्रेम-वर्णन) से निकलकर एक स्वतंत्र सिन्फ़ बनी।', 'The Ghazal evolved from the Tashbeeb prelude of the Qasida.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'Exam Pool: हसन नईम जन्म', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'प्रसिद्ध ग़ज़लगो शायर हसन नईम की पैदाइश बिहार के किस शहर में हुई थी?',
    'In which city of Bihar was Ghazal poet Hasan Naeem born?',
    $json$[{"key":"A","text_hi":"मुज़फ़्फ़रपुर","text_en":"Muzaffarpur"},{"key":"B","text_hi":"पटना सिटी (1924 ई.)","text_en":"Patna City (1924)"},{"key":"C","text_hi":"आरा","text_en":"Arrah"},{"key":"D","text_hi":"छपरा","text_en":"Chhapra"}]$json$::jsonb, 'B',
    'वे बाद में नई दिल्ली के ग़ालिब इंस्टीट्यूट के निदेशक भी रहे।', 'He later served as Director of Ghalib Institute, New Delhi.',
    'हसन नईम की पैदाइश 1924 ई. में पटना सिटी (बिहार) में हुई थी।', 'Hasan Naeem was born in Patna City in 1924.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'Exam Pool: अहमद फ़राज़ असली नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रसिद्ध आधुनिक शायर अहमद फ़राज़ का असली नाम क्या था?',
    'What was poet Ahmad Faraz’s real name?',
    $json$[{"key":"A","text_hi":"सैयद इकराम हुसैन","text_en":"Syed Ikram Hussain"},{"key":"B","text_hi":"मुस्तफ़ा रज़ा","text_en":"Mustafa Raza"},{"key":"C","text_hi":"सैयद अहमद शाह (سید احمد شاہ)","text_en":"Syed Ahmad Shah"},{"key":"D","text_hi":"सैयद हसन","text_en":"Syed Hasan"}]$json$::jsonb, 'C',
    '1931 में पेशावर में जन्मे और "तन्हा-तन्हा" के रचयिता।', 'Born in Peshawar in 1931, author of Tanha Tanha.',
    'अहमद फ़राज़ का असली नाम सैयद अहमद शाह था।', 'Ahmad Faraz’s real name was Syed Ahmad Shah.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'Exam Pool: इरफ़ान सिद्दीक़ी अनुवाद', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'इरफ़ान सिद्दीक़ी ने महाकवि कालिदास के किस संस्कृत नाटक का उर्दू अनुवाद किया?',
    'Which Sanskrit play by Kalidasa did Irfan Siddiqui translate into Urdu?',
    $json$[{"key":"A","text_hi":"मुद्राराक्षस","text_en":"Mudrarakshasa"},{"key":"B","text_hi":"मृच्छकटिकम्","text_en":"Mrichchhakatika"},{"key":"C","text_hi":"उत्तररामचरितम्","text_en":"Uttararamacharita"},{"key":"D","text_hi":"मालविकाग्निमित्रम् (مالویکا اگنی مترم)","text_en":"Malavikagnimitram"}]$json$::jsonb, 'D',
    'कालिदास का प्रसिद्ध प्रेम-नाटक जिसका नायक अग्निमित्र है।', 'Kalidasa’s classic court play centered on Malavika and Agnimitra.',
    'इरफ़ान सिद्दीक़ी ने कालिदास के संस्कृत नाटक "मालविकाग्निमित्रम्" का उर्दू में सुंदर अनुवाद किया।', 'Irfan Siddiqui translated Kalidasa’s Malavikagnimitram into Urdu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'ग़ज़ल में क़ाफ़िया और रदीफ़ किसे कहते हैं? एक उदाहरण सहित स्पष्ट करें।',
    'Define Qafiya and Radeef in a Ghazal with a clear example.',
    NULL, NULL,
    'तुकांत शब्द (क़ाफ़िया) + अंत में ज्यों का त्यों दोहराया शब्द (रदीफ़) उदाहरण सहित लिखें।', 'Define rhyming word (Qafiya) and repeated refrain (Radeef) with an authentic line.',
    NULL, NULL,
    '1. **क़ाफ़िया (قافیہ):** रदीफ़ से ठीक पहले आने वाले वे हम-आवाज़ (तुकांत) शब्द जो हर शेर में बदलते रहते हैं, क़ाफ़िया कहलाते हैं।
2. **रदीफ़ (ردیف):** शेर के बिल्कुल अंत में ज्यों का त्यों दोहराया जाने वाला समान शब्द या शब्द-समूह रदीफ़ कहलाता है।
- **उदाहरण:** *"छुपा कर रखना"* और *"बचा कर रखना"* में **छुपा / बचा = क़ाफ़िया** तथा **कर रखना = रदीफ़** है।', '1. **Qafiya:** The rhyming words appearing just before the refrain that change in each couplet while preserving the ending sound.
2. **Radeef:** The exact word or phrase repeated verbatim at the end of rhyming lines.
- **Example:** In *"chhupa kar rakhna"* and *"bacha kar rakhna"*, **chhupa / bacha = Qafiya** and **kar rakhna = Radeef**.',
    $json$[{"cue_hi":"क़ाफ़िया = रदीफ़ से पहले तुकांत शब्द (छुपा / बचा)","cue_en":"Qafiya = rhyming word before refrain"},{"cue_hi":"रदीफ़ = अंत में बिल्कुल समान शब्द (कर रखना)","cue_en":"Radeef = identical closing refrain"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"क़ाफ़िया और रदीफ़ की शुद्ध परिभाषा लिखने पर","criterion_en":"Accurate definitions of Qafiya and Radeef"},{"step_no":2,"marks":1,"criterion_hi":"सटीक उदाहरण द्वारा दोनों को अलग दिखाने पर","criterion_en":"Clear example identifying both parts"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0009-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch9', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'उर्दू ग़ज़ल की परिभाषा, उसके पाँच प्रमुख अंग और बिहार से जुड़े दो प्रसिद्ध ग़ज़लगो शायरों (मुबारक अज़ीमाबादी व हसन नईम) के योगदान पर प्रकाश डालें।',
    'Define the Urdu Ghazal, explain its five core elements, and highlight the contributions of Bihar poets Mubarak Azimabadi and Hasan Naeem.',
    NULL, NULL,
    'ग़ज़ल उत्पत्ति → 5 अंग (मतला, क़ाफ़िया, रदीफ़, शाह-बैत, मक्ता) → मुबारक अज़ीमाबादी → हसन नईम।', 'Structure in 4 clean steps: origin, 5 parts, Mubarak Azimabadi, and Hasan Naeem.',
    NULL, NULL,
    '**ग़ज़ल (غزل)** उर्दू शायरी की सबसे लोकप्रिय और मधुर विधा है जो क़सीदे की तश्बीब से निकली है। इसके हर शेर का भाव स्वतंत्र होता है, फिर भी पूरी ग़ज़ल एक ही लय में बँधी रहती है।

1. **ग़ज़ल के पाँच अंग:** (क) **मतला** — प्रथम हम-क़ाफ़िया शेर; (ख) **क़ाफ़िया** — तुकांत शब्द; (ग) **रदीफ़** — अंत में समान दोहराया शब्द; (घ) **शाह-बैत / बैतुल-ग़ज़ल** — ग़ज़ल का सर्वश्रेष्ठ शेर; (ङ) **मक्ता** — अंतिम शेर जिसमें शायर का तख़ल्लुस आए।
2. **मुबारक अज़ीमाबादी (1869–1958):** बिहार के दरभंगा (ताजपुर) में जन्मे और पटना में प्रसिद्धि पाने वाले मुबारक अज़ीमाबादी **दाग़ देहलवी** के शिष्य थे। उनका मजमूआ **जलवा-ए-दाग़ (1951)** साफ़-सुथरी भाषा और अज़ीमाबादी तहज़ीब का शिखर है; 1954 में उन्हें राष्ट्रपति सम्मान मिला।
3. **हसन नईम (1924–1991):** पटना सिटी में जन्मे हसन नईम दिल्ली के **ग़ालिब इंस्टीट्यूट** के निदेशक रहे। उनकी ग़ज़लों में क्लासिकी सलीक़ा और आधुनिक संवेदना का अद्भुत संगम है। साथ ही दरभंगा (चंदनपट्टी) मूल की **परवीन शाकिर** (*ख़ुशबू*, 1977) ने ग़ज़ल को नई कोमलता दी।', 'The **Ghazal** is the crown jewel of Urdu poetry, originating from the *Tashbeeb* prelude of the classical Qasida. Each couplet conveys a self-contained thought while united by meter, Qafiya, and Radeef.

1. **Five Core Elements:** (a) **Matla** — opening rhyming couplet; (b) **Qafiya** — rhyming words; (c) **Radeef** — repeated final refrain; (d) **Shah-Bait / Bait-ul-Ghazal** — finest couplet; (e) **Maqta** — closing couplet bearing the poet’s Takhallus.
2. **Mubarak Azimabadi (1869–1958):** Born in Tajpur (Darbhanga) and pupil of Daagh Dehlavi, his classic *Jalwa-e-Daagh* (1951) exemplifies Azimabad’s idiomatic grace and earned him the 1954 Presidential Honor.
3. **Hasan Naeem (1924–1991):** Born in Patna City and Director of Ghalib Institute (Delhi), he fused classical refinement with modern sensibility—complemented by Darbhanga-rooted **Parveen Shakir** (*Khushboo*, 1977).',
    $json$[{"cue_hi":"क़सीदे की तश्बीब से उत्पत्ति; स्वतंत्र शेर","cue_en":"Evolved from Qasida’s Tashbeeb"},{"cue_hi":"5 अंग: मतला, क़ाफ़िया, रदीफ़, शाह-बैत, मक्ता","cue_en":"5 parts: Matla to Maqta"},{"cue_hi":"मुबारक अज़ीमाबादी (1869 दरभंगा, जलवा-ए-दाग़ 1951)","cue_en":"Mubarak Azimabadi -> Jalwa-e-Daagh"},{"cue_hi":"हसन नईम (1924 पटना सिटी, ग़ालिब इंस्टीट्यूट)","cue_en":"Hasan Naeem -> Patna & Ghalib Institute"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ग़ज़ल की परिभाषा और उत्पत्ति का उल्लेख","criterion_en":"Defines Ghazal and its origin"},{"step_no":2,"marks":1.5,"criterion_hi":"पाँचों तकनीकी अंगों का सही स्पष्टीकरण","criterion_en":"Clearly explains all 5 technical elements"},{"step_no":3,"marks":1.5,"criterion_hi":"मुबारक अज़ीमाबादी व हसन नईम का प्रामाणिक योगदान","criterion_en":"Details Mubarak Azimabadi and Hasan Naeem accurately"},{"step_no":4,"marks":1,"criterion_hi":"सुसंगत निष्कर्ष व परवीन शाकिर/फ़राज़ संदर्भ","criterion_en":"Cohesive conclusion with broader Darakhshan link"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-MIL-UR-CH10 — Roshni (Book 2): Second Hand, Suraj Ka Ghoda, Arjun, Khali Sandook & Angreziya Babu
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रौशनी (روشنی — भारतीय क्षेत्रीय कहानियाँ)",
  "title_en": "30-Second Mindmap: Roshni Book 2 (Five Regional Stories)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd10-root",
    "label_hi": "روشنی (रौशनी — दूसरी किताब)",
    "label_en": "Roshni (Book 2 — Five Stories)",
    "subtitle_hi": "भारत की 5 क्षेत्रीय भाषाओं की उर्दू अनूदित कहानियाँ",
    "subtitle_en": "Five Masterpieces Translated into Urdu"
  },
  "branches": [
    {
      "id": "urd10-b1",
      "label_hi": "1. दक्षिण भारत: सेकंड हैंड व सूरज का घोड़ा",
      "label_en": "1. South India: Second Hand & Suraj Ka Ghoda",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd10-b1a",
          "label_hi": "सेकंड हैंड (मलयालम): वैकोम मुहम्मद बशीर (अनुवाद: जीलानी बानो) | पात्र: गोपीनाथ, शारदा",
          "label_en": "Second Hand (Malayalam): Vaikom Muhammad Basheer | Tr. Jilani Bano | Gopinath, Sharda"
        },
        {
          "id": "urd10-b1b",
          "label_hi": "सूरज का घोड़ा (कन्नड़): यू.आर. अनंतमूर्ति (अनुवाद: सैयद हैदर जाफ़री) | पात्र: वेंकटाचल",
          "label_en": "Suraj Ka Ghoda (Kannada): U.R. Ananthamurthy | Venkatachala"
        }
      ]
    },
    {
      "id": "urd10-b2",
      "label_hi": "2. पूर्व भारत: अर्जुन व ख़ाली संदूक",
      "label_en": "2. East India: Arjun & Khali Sandook",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd10-b2a",
          "label_hi": "अर्जुन (बंगाली): महाश्वेता देवी (अनुवाद: शफ़ी क़िदवाई) | पात्र: केतू शबर, बिशाल महतो, अर्जुन वृक्ष",
          "label_en": "Arjun (Bengali): Mahasweta Devi | Ketoo Shabar, Bishal Mahato, sacred Arjun tree"
        },
        {
          "id": "urd10-b2b",
          "label_hi": "ख़ाली संदूक (असमिया): इंदिरा गोस्वामी (अनुवाद: सादिक़) | पात्र: तारादोई (विधवा की पीड़ा)",
          "label_en": "Khali Sandook (Assamese): Indira Goswami | Toradoi’s grief & memories"
        }
      ]
    },
    {
      "id": "urd10-b3",
      "label_hi": "3. बिहार/मिथिला: अंग्रेज़िया बाबू",
      "label_en": "3. Mithila (Bihar): Angreziya Babu",
      "color": "#B45309",
      "children": [
        {
          "id": "urd10-b3a",
          "label_hi": "अंग्रेज़िया बाबू (मैथिली): प्रो. हरिमोहन झा | पात्र: मधुकांत (ससुराल यात्रा), झमेली",
          "label_en": "Angreziya Babu (Maithili): Hari Mohan Jha | Madhukant’s comic in-laws visit"
        },
        {
          "id": "urd10-b3b",
          "label_hi": "थीम: बनावटी पश्चिमी फैशन और अंधी अंग्रेज़ी नक़ल पर मीठा मैथिली व्यंग्य",
          "label_en": "Theme: Gentle satire on fake Westernization and colonial airs"
        }
      ]
    },
    {
      "id": "urd10-b4",
      "label_hi": "4. राष्ट्रीय एकता व बोर्ड कुंजी",
      "label_en": "4. Unity in Diversity & Exam Keys",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd10-b4a",
          "label_hi": "5 राज्य, 5 भाषाएँ (मलयालम, कन्नड़, बंगाली, असमिया, मैथिली) — एक भारतीय संवेदना",
          "label_en": "5 languages united in one Urdu reader celebrating Indian unity"
        },
        {
          "id": "urd10-b4b",
          "label_hi": "हर वर्ष OMR में \"भाषा–कहानी–लेखक–पात्र\" पर 6 से 8 सीधे प्रश्न पूछे जाते हैं",
          "label_en": "6–8 direct OMR questions annually test Language-Story-Author-Character matching"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd10-sec1",
    "order": 1,
    "heading_hi": "1. रौशनी (दूसरी किताब) — सभी 5 कहानियों का महा-चार्ट (100% बोर्ड OMR)",
    "heading_en": "1. Roshni Book 2 — Complete 5-Story Master Matrix (Guaranteed OMR)",
    "analogy_hi": "बिहार बोर्ड की दूसरी उर्दू किताब **\"रौशनी (روشنی)\"** भारत की \"अनेकता में एकता\" का सुंदर गुलदस्ता है — इसमें केरल, कर्नाटक, बंगाल, असम और अपने बिहार (मिथिला) की 5 अनमोल कहानियाँ उर्दू में एक साथ मिलती हैं!",
    "analogy_en": "Think of **Roshni Part-2** as a cultural bouquet of India: five treasured stories from Kerala, Karnataka, Bengal, Assam, and Bihar’s own Mithila translated into fluent Urdu.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रौशनी (روشنی) — कहानी, मूल भाषा, लेखक, अनुवादक और मुख्य पात्र",
      "title_en": "Roshni Book 2 — Story, Language, Author, Translator & Protagonists",
      "headers_hi": [
        "कहानी (افسانہ)",
        "मूल भाषा व लेखक",
        "उर्दू अनुवादक व मुख्य पात्र"
      ],
      "headers_en": [
        "Story Title",
        "Language & Original Author",
        "Urdu Translator & Key Characters"
      ],
      "rows": [
        {
          "cells_hi": [
            "सेकंड हैंड (سیکنڈ ہینڈ)",
            "मलयालम — वैकोम मुहम्मद बशीर (केरल)",
            "अनुवाद: जीलानी बानो | पात्र: गोपीनाथ, शारदा"
          ],
          "cells_en": [
            "Second Hand",
            "Malayalam — Vaikom Muhammad Basheer",
            "Tr. Jilani Bano | Gopinath, Sharda"
          ]
        },
        {
          "cells_hi": [
            "सूरज का घोड़ा (سورج کا گھوڑا)",
            "कन्नड़ — यू.आर. अनंतमूर्ति (कर्नाटक)",
            "अनुवाद: सैयद हैदर जाफ़री | पात्र: वेंकटाचल"
          ],
          "cells_en": [
            "Suraj Ka Ghoda",
            "Kannada — U.R. Ananthamurthy",
            "Tr. Syed Haidar Jafri | Venkatachala"
          ]
        },
        {
          "cells_hi": [
            "अर्जुन (ارجن)",
            "बंगाली — महाश्वेता देवी (बंगाल)",
            "अनुवाद: शफ़ी क़िदवाई | पात्र: केतू शबर, बिशाल महतो, अर्जुन पेड़"
          ],
          "cells_en": [
            "Arjun",
            "Bengali — Mahasweta Devi",
            "Tr. Shafi Qidwai | Ketoo Shabar, Bishal Mahato"
          ]
        },
        {
          "cells_hi": [
            "ख़ाली संदूक (خالی صندوق)",
            "असमिया — इंदिरा गोस्वामी (असम)",
            "अनुवाद: सादिक़ | पात्र: तारादोई (विधवा स्त्री)"
          ],
          "cells_en": [
            "Khali Sandook",
            "Assamese — Indira Goswami",
            "Tr. Sadiq | Toradoi"
          ]
        },
        {
          "cells_hi": [
            "अंग्रेज़िया बाबू (انگریزیا بابو)",
            "मैथिली — प्रो. हरिमोहन झा (बिहार)",
            "उर्दू रूपांतरण | पात्र: मधुकांत, झमेली (गाड़ीवान), सालियाँ"
          ],
          "cells_en": [
            "Angreziya Babu",
            "Maithili — Prof. Hari Mohan Jha",
            "Urdu adaptation | Madhukant, Jhameli"
          ]
        }
      ]
    },
    "concept_md_hi": "### रौशनी की कहानियाँ क्यों ख़ास हैं?\n- बिहार बोर्ड के 100-अंकीय उर्दू पेपर में **रौशनी (दूसरी किताब)** से लगभग **10 से 14 अंक** के प्रश्न (वस्तुनिष्ठ + 2-अंकीय + 5-अंकीय) सीधे पूछे जाते हैं।\n- **अतिरिक्त संदर्भ (गुजराती कहानी):** रौशनी पुस्तक में पन्नालाल पटेल की गुजराती कहानी *\"वातरा के किनारे (واترا کے کنارے)\"* (पात्र: नवल) भी शामिल है — इसकी भाषा (गुजराती) याद रखना बोनस अंक दिलाता है।",
    "concept_md_en": "### Why Roshni Is a High-Scoring Goldmine\n- Roshni contributes **10–14 marks** directly in the BSEB paper through straightforward author-language-character MCQs and concise short answers.\n- **Bonus Reference:** The reader also includes Pannalal Patel’s Gujarati story *Waatra Ke Kinare* (remember Gujarati!).",
    "exam_tip_hi": "5 भाषा-जोड़े रट लें: सेकंड हैंड = **मलयालम**, सूरज का घोड़ा = **कन्नड़**, अर्जुन = **बंगाली**, ख़ाली संदूक = **असमिया**, अंग्रेज़िया बाबू = **मैथिली**!",
    "exam_tip_en": "Lock the 5 language pairs: Second Hand (**Malayalam**), Suraj Ka Ghoda (**Kannada**), Arjun (**Bengali**), Khali Sandook (**Assamese**), Angreziya Babu (**Maithili**).",
    "glossary_terms": [
      {
        "term_hi": "तर्जुमा (ترجمہ)",
        "term_en": "Tarjuma",
        "pronunciation_hi": "तर्-जु-मा",
        "definition_hi": "अनुवाद — किसी एक भाषा की रचना को दूसरी भाषा में प्रस्तुत करना।",
        "definition_en": "Translation from one language into another."
      },
      {
        "term_hi": "मुतर्जिम (مترجم)",
        "term_en": "Mutarjim",
        "pronunciation_hi": "मु-तर्-जिम",
        "definition_hi": "अनुवादक (जैसे सेकंड हैंड की मुतर्जिम जीलानी बानो हैं)।",
        "definition_en": "Translator (e.g., Jilani Bano for Second Hand)."
      }
    ],
    "quick_check": {
      "q_hi": "अफ़साना \"सेकंड हैंड\" की मूल भाषा क्या है और इसका उर्दू तर्जुमा किसने किया?",
      "q_en": "What is the original language of \"Second Hand\", and who translated it into Urdu?",
      "answer_hi": "मूल भाषा: **मलयालम** (वैकोम मुहम्मद बशीर) | उर्दू तर्जुमा: **जीलानी बानो**।",
      "answer_en": "Original language: **Malayalam** (Vaikom Muhammad Basheer) | Urdu translator: **Jilani Bano**."
    }
  },
  {
    "id": "urd10-sec2",
    "order": 2,
    "heading_hi": "2. सेकंड हैंड (मलयालम) और सूरज का घोड़ा (कन्नड़) — मानवीय संवेदना",
    "heading_en": "2. Second Hand (Malayalam) & Suraj Ka Ghoda (Kannada) — Deep Dive",
    "analogy_hi": "समाज अक्सर बिना सोचे-समझे बेगुनाह लोगों पर पुराने लेबल चिपका देता है। **\"सेकंड हैंड\"** में गोपीनाथ समाज की संकीर्ण सोच को चुनौती देते हुए सिद्ध करता है कि सच्चा इंसान किसी के अतीत से नहीं, बल्कि उसके दिल और चरित्र से प्रेम करता है!",
    "analogy_en": "Society hastily attaches harsh labels to innocent victims. In **Second Hand**, Gopinath defies narrow prejudice by honoring Sharda’s dignity and character.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अफ़साना \"सेकंड हैंड\" — सामाजिक सुधार का मार्मिक सफ़र",
      "title_en": "Narrative Arc of \"Second Hand\"",
      "direction": "LR",
      "steps": [
        {
          "id": "sh1",
          "label_hi": "1. शारदा का धोखा",
          "label_en": "1. Betrayal",
          "detail_hi": "कॉलेज के शायर द्वारा त्याग व सामाजिक लांछन",
          "detail_en": "Abandoned by poet & stigmatized",
          "accent": "slate"
        },
        {
          "id": "sh2",
          "label_hi": "2. गोपीनाथ का संवेदन",
          "label_en": "2. Gopinath’s Empathy",
          "detail_hi": "अख़बार के संपादक गोपीनाथ का प्रगतिशील दृष्टिकोण",
          "detail_en": "Progressive newspaper editor stands by her",
          "accent": "indigo"
        },
        {
          "id": "sh3",
          "label_hi": "3. विवाह व सम्मान",
          "label_en": "3. Dignified Union",
          "detail_hi": "रूढ़िवादी ताने ठुकराकर शारदा से विवाह",
          "detail_en": "Rejects taunts & marries Sharda with honor",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "sh1",
          "to": "sh2",
          "label_hi": "सहानुभूति",
          "label_en": "Compassion"
        },
        {
          "from": "sh2",
          "to": "sh3",
          "label_hi": "संदेश",
          "label_en": "Reform"
        }
      ]
    },
    "concept_md_hi": "### 1. सेकंड हैंड (سیکنڈ ہینڈ — वैकोम मुहम्मद बशीर)\n- **कथा-सार:** केरल की एक पढ़ी-लिखी युवती **शारदा** अपने सहपाठी शायर के झूठे वादों का शिकार होकर सामाजिक तिरस्कार झेलती है। समाज उसे ताने देकर \"सेकंड हैंड\" कहता है। लेकिन एक प्रगतिशील अख़बार के संपादक/मैनेजर **गोपीनाथ** उसकी सच्चाई व चरित्र को समझते हैं और सामाजिक रूढ़ियों को तोड़ते हुए पूरे सम्मान से उससे विवाह करते हैं।\n- **संदेश:** स्त्री कोई उपभोग की वस्तु नहीं बल्कि सम्माननीय इंसान है।\n\n### 2. सूरज का घोड़ा (سورج کا گھوڑا — यू.आर. अनंतमूर्ति)\n- **कथा-सार:** ज्ञानपीठ पुरस्कार विजेता कन्नड़ लेखक **यू.आर. अनंतमूर्ति** की यह कहानी ग्रामीण व मध्यमवर्गीय कर्नाटक के आम लोगों (जैसे वेंकटाचल) के जीवन, लोक-विश्वास, संघर्ष और मानवीय स्वभाव की गहराई को प्रतीकात्मक ढंग से प्रस्तुत करती है।",
    "concept_md_en": "### 1. Second Hand (Vaikom Muhammad Basheer)\n- Betrayed by a college poet, **Sharda** endures harsh social stigma. Newspaper manager **Gopinath** rises above narrow prejudice and marries her with full respect—affirming women’s human dignity.\n\n### 2. Suraj Ka Ghoda (U.R. Ananthamurthy)\n- Crafted by Jnanpith-winning Kannada master **U.R. Ananthamurthy**, this story explores ordinary village psychology, quiet endurance, and symbolic reflections on human life.",
    "exam_tip_hi": "BSEB में *\"गोपीनाथ का पेशा क्या था?\"* (अख़बार का संपादक/मैनेजर) और *\"सूरज का घोड़ा किस भाषा की कहानी है?\"* (कन्नड़) बहुत पूछे जाते हैं।",
    "exam_tip_en": "Frequently tested: Gopinath’s profession (**newspaper editor/manager**) and language of *Suraj Ka Ghoda* (**Kannada**).",
    "glossary_terms": [
      {
        "term_hi": "तअस्सुब (تعصب)",
        "term_en": "Ta-assub",
        "pronunciation_hi": "त-अ-स्सुब",
        "definition_hi": "संकीर्ण पक्षपात या रूढ़िवादी पूर्वाग्रह।",
        "definition_en": "Prejudice or narrow bias."
      },
      {
        "term_hi": "मुदीर / संपादक",
        "term_en": "Editor",
        "pronunciation_hi": "मु-दीर",
        "definition_hi": "अख़बार या पत्रिका का संपादक।",
        "definition_en": "Newspaper editor or manager."
      }
    ],
    "quick_check": {
      "q_hi": "कन्नड़ कहानी \"सूरज का घोड़ा\" के मूल लेखक कौन हैं?",
      "q_en": "Who is the original Kannada author of \"Suraj Ka Ghoda\"?",
      "answer_hi": "**यू.आर. अनंतमूर्ति (یو۔آر۔ اننت مورتی)**।",
      "answer_en": "**U.R. Ananthamurthy**."
    }
  },
  {
    "id": "urd10-sec3",
    "order": 3,
    "heading_hi": "3. अर्जुन (बंगाली), ख़ाली संदूक (असमिया) और अंग्रेज़िया बाबू (मैथिली)",
    "heading_en": "3. Arjun (Bengali), Khali Sandook (Assamese) & Angreziya Babu (Maithili)",
    "analogy_hi": "तीन राज्यों की तीन अमिट तस्वीरें: बंगाल के जंगल में **अर्जुन का पवित्र पेड़** आदिवासियों की आस्था व पर्यावरण की ढाल बनता है; असम में **तारादोई का ख़ाली संदूक** विधवा जीवन के मौन दुख को कहता है; और अपने मिथिला में **अंग्रेज़िया बाबू मधुकांत** हँसी-हँसी में नक़ली अंग्रेज़ी फैशन की पोल खोलते हैं!",
    "analogy_en": "Three unforgettable Indian portraits: Bengal’s sacred **Arjun tree** defending tribal dignity, Assam’s **empty box** echoing Toradoi’s quiet grief, and Mithila’s comic **Angreziya Babu Madhukant** mocking fake colonial airs.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रौशनी की तीन सशक्त कहानियाँ — विषय व प्रमुख पात्र",
      "title_en": "Three Iconic Roshni Stories — Themes & Protagonists",
      "caption_hi": "बंगाल (महाश्वेता देवी), असम (इंदिरा गोस्वामी) और मिथिला/बिहार (हरिमोहन झा)",
      "caption_en": "Bengal (Mahasweta Devi), Assam (Indira Goswami) & Mithila (Hari Mohan Jha)",
      "viewBox": "0 0 640 190",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 25,
          "width": 192,
          "height": 140,
          "rx": 10,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 114,
          "y": 55,
          "text_hi": "अर्जुन (बंगाली)",
          "text_en": "Arjun (Bengali)",
          "fill": "#0F766E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 114,
          "y": 84,
          "text_hi": "महाश्वेता देवी",
          "text_en": "Mahasweta Devi",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 110,
          "text_hi": "केतू शबर व पवित्र अर्जुन वृक्ष",
          "text_en": "Ketoo Shabar & sacred tree",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 134,
          "text_hi": "शोषण विरोध व वन-रक्षा",
          "text_en": "Tribal pride & ecology",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 224,
          "y": 25,
          "width": 192,
          "height": 140,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 55,
          "text_hi": "ख़ाली संदूक (असमिया)",
          "text_en": "Khali Sandook (Assamese)",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 84,
          "text_hi": "इंदिरा गोस्वामी",
          "text_en": "Indira Goswami",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 110,
          "text_hi": "तारादोई व स्मृति-संदूक",
          "text_en": "Toradoi & memory box",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 134,
          "text_hi": "ग़रीबी व विधवा की पीड़ा",
          "text_en": "Poverty & widowhood grief",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 430,
          "y": 25,
          "width": 192,
          "height": 140,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 55,
          "text_hi": "अंग्रेज़िया बाबू (मैथिली)",
          "text_en": "Angreziya Babu (Maithili)",
          "fill": "#B45309",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 84,
          "text_hi": "प्रो. हरिमोहन झा (बिहार)",
          "text_en": "Hari Mohan Jha (Bihar)",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 110,
          "text_hi": "मधुकांत की ससुराल यात्रा",
          "text_en": "Madhukant’s comic trip",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 134,
          "text_hi": "नक़ली फैशन पर व्यंग्य",
          "text_en": "Satire on fake Western airs",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### तीनों कहानियों का सटीक बोर्ड सार\n1. **अर्जुन (बंगाली — महाश्वेता देवी):** बंगाल के शबर आदिवासी समुदाय का मेहनती युवक **केतू शबर** स्थानीय ठेकेदार/नेता **बिशाल महतो** के दबाव में जंगल के पेड़ काटने पर मजबूर होता है। किंतु जब गाँव के विशाल, प्राचीन और पूजनीय **अर्जुन के पेड़** को काटने की बारी आती है, तो केतू और पूरा आदिवासी समाज एकजुट होकर पेड़ की रक्षा करता है — यह वन-संरक्षण और आदिवासी स्वाभिमान की जीत है।\n2. **ख़ाली संदूक (असमिया — इंदिरा गोस्वामी):** असम की ग़रीब विधवा **तारादोई (تارادوئی)** के जीवन की मर्मस्पर्शी कथा है, जो अपने दिवंगत पति की यादों से जुड़े एक पुराने **ख़ाली संदूक** को अनमोल धरोहर की तरह सँजोए रखती है। यह संदूक उसके जीवन के सूनेपन और अडिग प्रेम का प्रतीक है।\n3. **अंग्रेज़िया बाबू (मैथिली — प्रो. हरिमोहन झा):** बिहार के महान मैथिली हास्य-व्यंग्यकार हरिमोहन झा की इस कहानी का नायक **मधुकांत** है, जो थोड़ा अंग्रेज़ी पढ़कर स्वयं को बड़ा आधुनिक \"अंग्रेज़िया बाबू\" समझता है। जब वह अपनी ससुराल जाता है तो उसकी बनावटी अंग्रेज़ी चाल-ढाल, गाड़ीवान **झमेली** और सालियों के चुटीले मज़ाक़ से खूब हँसी पैदा होती है।",
    "concept_md_en": "### Board Summaries of All Three Stories\n1. **Arjun (Mahasweta Devi — Bengali):** Tribal laborer **Ketoo Shabar** is pressured by powerful contractor **Bishal Mahato** to fell forest trees, but when ordered to cut the village’s sacred ancient **Arjun tree**, Ketoo and the tribe unite to save it—celebrating tribal courage and environmental protection.\n2. **Khali Sandook (Indira Goswami — Assamese):** Widowed **Toradoi** clings to an old empty wooden chest symbolizing both material hardship and enduring devotion to her late husband.\n3. **Angreziya Babu (Hari Mohan Jha — Maithili):** Bihar’s legendary humorist satirizes **Madhukant**, whose pretentious Westernized airs during a visit to his Mithila in-laws spark hilarious mishaps with driver **Jhameli** and witty sisters-in-law.",
    "exam_tip_hi": "BSEB के 3 सबसे लोकप्रिय रौशनी OMR सवाल: (1) *\"अर्जुन\" कहानी में अर्जुन किसका नाम है?* — **एक दरख़्त (पेड़) का**, (2) *\"ख़ाली संदूक\" की मुख्य नायिका?* — **तारादोई**, (3) *\"अंग्रेज़िया बाबू\" का नायक?* — **मधुकांत**!",
    "exam_tip_en": "Top 3 Roshni MCQs: What is \"Arjun\"? **A sacred tree**; *Khali Sandook* heroine = **Toradoi**; *Angreziya Babu* hero = **Madhukant**.",
    "glossary_terms": [
      {
        "term_hi": "इस्तिहसाल (استحصال)",
        "term_en": "Istehsaal",
        "pronunciation_hi": "इस्-तिह्-साल",
        "definition_hi": "शोषण (ग़रीबों व आदिवासियों का आर्थिक शोषण)।",
        "definition_en": "Exploitation of the marginalized."
      },
      {
        "term_hi": "तंज़-ओ-मज़ाह",
        "term_en": "Tanz-o-Mazaah",
        "pronunciation_hi": "तं-ज़ो-म-ज़ाह",
        "definition_hi": "व्यंग्य और हास्य (जैसे अंग्रेज़िया बाबू की शैली)।",
        "definition_en": "Wit, humor, and social satire."
      }
    ],
    "quick_check": {
      "q_hi": "महाश्वेता देवी की बंगाली कहानी \"अर्जुन\" में \"अर्जुन\" वास्तव में क्या है?",
      "q_en": "In Mahasweta Devi’s Bengali story \"Arjun\", what does \"Arjun\" actually refer to?",
      "answer_hi": "गाँव का एक विशाल, प्राचीन और पूजनीय **दरख़्त (अर्जुन का पेड़)**।",
      "answer_en": "A massive, ancient, sacred **Arjun tree** cherished by the tribal community."
    }
  },
  {
    "id": "urd10-sec4",
    "order": 4,
    "heading_hi": "4. रौशनी के 5 पाठों में छिपे सामाजिक मूल्य और त्वरित याददाश्त सूत्र",
    "heading_en": "4. Core Social Values Across Roshni & Rapid Memory Formula",
    "analogy_hi": "पाँचों कहानियों को एक वाक्य में पिरो लें: **केरल में नारी-सम्मान (सेकंड हैंड), कर्नाटक में लोक-दर्शन (सूरज का घोड़ा), बंगाल में जंगल बचाओ (अर्जुन), असम में विधवा की पीड़ा (ख़ाली संदूक), और मिथिला में नक़ली फैशन पर हँसी (अंग्रेज़िया बाबू)!**",
    "analogy_en": "One-line memory chain: **Kerala = Women’s dignity, Karnataka = Human nature, Bengal = Forest/tribal pride, Assam = Widow’s memory, Mithila = Satire on fake Westernization.**",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रौशनी (दूसरी किताब) — 10-सेकंड परीक्षा-सुबह पुनरावृत्ति तालिका",
      "title_en": "Roshni Book 2 — 10-Second Exam-Morning Revision Table",
      "headers_hi": [
        "कहानी",
        "राज्य / भाषा",
        "केंद्रीय सामाजिक संदेश"
      ],
      "headers_en": [
        "Story",
        "State / Language",
        "Core Social Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "सेकंड हैंड",
            "केरल (मलयालम)",
            "नारी-सम्मान और सामाजिक रूढ़ियों का विरोध"
          ],
          "cells_en": [
            "Second Hand",
            "Kerala (Malayalam)",
            "Women’s dignity over social prejudice"
          ]
        },
        {
          "cells_hi": [
            "सूरज का घोड़ा",
            "कर्नाटक (कन्नड़)",
            "ग्रामीण जीवन-दर्शन व मानवीय स्वभाव की परख"
          ],
          "cells_en": [
            "Suraj Ka Ghoda",
            "Karnataka (Kannada)",
            "Human psychology & everyday life"
          ]
        },
        {
          "cells_hi": [
            "अर्जुन",
            "बंगाल (बंगाली)",
            "आदिवासी स्वाभिमान और पर्यावरण (वृक्ष) संरक्षण"
          ],
          "cells_en": [
            "Arjun",
            "Bengal (Bengali)",
            "Tribal unity & forest preservation"
          ]
        },
        {
          "cells_hi": [
            "ख़ाली संदूक",
            "असम (असमिया)",
            "ग़रीब विधवा स्त्री का मौन दुख और निष्ठा"
          ],
          "cells_en": [
            "Khali Sandook",
            "Assam (Assamese)",
            "Silent grief & devotion of a widow"
          ]
        },
        {
          "cells_hi": [
            "अंग्रेज़िया बाबू",
            "बिहार (मैथिली)",
            "अंधी पश्चिमी नक़ल पर मीठा हास्य-व्यंग्य"
          ],
          "cells_en": [
            "Angreziya Babu",
            "Bihar (Maithili)",
            "Satire on blind colonial imitation"
          ]
        }
      ]
    },
    "concept_md_hi": "### रौशनी पाठों से जुड़े क़वायद बिंदु\n- **क्षेत्रीय भाषाओं के उर्दू नाम:** मलयालम (ملیالم), कन्नड़ (کنڑ), बंगला/बंगाली (بنگلہ), असमिया (آسامی), मैथिली (میتھلی), गुजराती (گجراتی)।\n- **मुतज़ाद (विलोम):** ख़ाली × भरा | सम्मान (इज़्ज़त) × ज़िल्लत | पुराना (क़दीम) × नया (जदीद)।",
    "concept_md_en": "### Language & Grammar Checkpoints\n- **Indian Language Names in Urdu:** Malayalam, Kannada, Bangla, Asami, Maithili, Gujarati.\n- **Antonyms:** Khali vs Bhara; Izzat vs Zillat; Qadeem vs Jadeed.",
    "exam_tip_hi": "रौशनी से आने वाले 2-अंकीय सवालों में हमेशा पहले **मूल भाषा और मूल लेखक का नाम** लिखें — इससे 2/2 अंक पक्के हो जाते हैं!",
    "exam_tip_en": "Always begin every Roshni 2-mark answer by citing the **original language and author** for instant full credit.",
    "glossary_terms": [
      {
        "term_hi": "क़दीम (قدیم)",
        "term_en": "Qadeem",
        "pronunciation_hi": "क़-दीम",
        "definition_hi": "प्राचीन या पुराना (जदीद का विलोम)।",
        "definition_en": "Ancient / old (antonym of Jadeed)."
      },
      {
        "term_hi": "तहफ़्फ़ुज़ (تحفظ)",
        "term_en": "Tahaffuz",
        "pronunciation_hi": "त-ह-फ़्फ़ुज़",
        "definition_hi": "सुरक्षा या संरक्षण (जैसे जंगल व पेड़ का तहफ़्फ़ुज़)।",
        "definition_en": "Protection / conservation."
      }
    ],
    "quick_check": {
      "q_hi": "गुजराती कहानी \"वातरा के किनारे\" (रौशनी) के लेखक कौन हैं?",
      "q_en": "Who authored the Gujarati story \"Waatra Ke Kinare\" in Roshni?",
      "answer_hi": "**पन्नालाल पटेल (پنالال پٹیل)**।",
      "answer_en": "**Pannalal Patel**."
    }
  },
  {
    "id": "urd10-sec5-translation",
    "order": 5,
    "heading_hi": "5. रौशनी की पाँचों कहानियों के मुख्य अंशों का उर्दू → सरल हिंदी अनुवाद",
    "heading_en": "5. Key Excerpts Across All Five Roshni Stories — Translation",
    "analogy_hi": "पाँचों कहानियों के प्रतिनिधि उर्दू वाक्यों को सरल हिंदी व अंग्रेज़ी अर्थ के साथ पढ़ने से कहानी का पूरा भाव एक ही नज़र में स्पष्ट हो जाता है।",
    "analogy_en": "Reviewing the core Urdu excerpts from all five stories side by side locks both vocabulary and story context.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रौशनी (दूसरी किताब) — प्रमुख अंशों का अनुवाद",
      "title_en": "Roshni Book 2 — Excerpt Translation Table",
      "caption_hi": "पाँचों अनूदित कहानियों की प्रतिनिधि उर्दू पंक्तियाँ व अर्थ",
      "caption_en": "Representative Urdu lines from all 5 stories translated cleanly",
      "headers_hi": [
        "कहानी",
        "मूल उर्दू अंश (اردو)",
        "सरल हिंदी अनुवाद"
      ],
      "headers_en": [
        "Story",
        "Original Urdu Line",
        "English / Hindi Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "सेकंड हैंड",
            "گوپی ناتھ نے سماج کے طعنوں کی پروا کیے بغیر شاردا کو عزت کے ساتھ اپنایا۔",
            "गोपीनाथ ने समाज के तानों की परवाह किए बिना शारदा को पूरे सम्मान के साथ अपनाया।"
          ],
          "cells_en": [
            "Second Hand",
            "گوپی ناتھ نے سماج کے طعنوں کی پروا کیے بغیر شاردا کو عزت کے ساتھ اپنایا۔",
            "Ignoring society’s taunts, Gopinath accepted Sharda with dignity and respect."
          ]
        },
        {
          "cells_hi": [
            "सूरज का घोड़ा",
            "سورج کا گھوڑا کنڑ زبان کی ایک عمدہ اور بامعنی کہانی ہے۔",
            "सूरज का घोड़ा कन्नड़ भाषा की एक उत्कृष्ट और अर्थपूर्ण कहानी है।"
          ],
          "cells_en": [
            "Suraj Ka Ghoda",
            "سورج کا گھوڑا کنڑ زبان کی ایک عمدہ اور بامعنی کہانی ہے۔",
            "Suraj Ka Ghoda is a fine and meaningful story from Kannada literature."
          ]
        },
        {
          "cells_hi": [
            "अर्जुन",
            "کیتو شبر اور گاؤں والوں نے مل کر قدیم ارجن کے درخت کو کٹنے سے بچا لیا۔",
            "केतू शबर और गाँव वालों ने मिलकर प्राचीन अर्जुन के पेड़ को कटने से बचा लिया।"
          ],
          "cells_en": [
            "Arjun",
            "کیتو شبر اور گاؤں والوں نے مل کر قدیم ارجن کے درخت کو کٹنے سے بچا لیا۔",
            "Ketoo Shabar and the villagers united to save the ancient Arjun tree from being felled."
          ]
        },
        {
          "cells_hi": [
            "ख़ाली संदूक",
            "تارادوئی کے لیے وہ خالی صندوق محض لکڑی کا ڈبہ نہیں بلکہ محبت کی نشانی تھا۔",
            "तारादोई के लिए वह ख़ाली संदूक मात्र लकड़ी का डिब्बा नहीं, बल्कि प्रेम और यादों की निशानी था।"
          ],
          "cells_en": [
            "Khali Sandook",
            "تارادوئی کے لیے وہ خالی صندوق محض لکڑی کا ڈبہ نہیں بلکہ محبت کی نشانی تھا۔",
            "For Toradoi, that empty box was not mere wood, but a cherished emblem of love and memory."
          ]
        },
        {
          "cells_hi": [
            "अंग्रेज़िया बाबू",
            "مدھوکانت اپنی بناوٹی انگریزی وضع قطع کی وجہ سے سسرال میں مذاق کا باعث بن گیا۔",
            "मधुकांत अपनी बनावटी अंग्रेज़ी वेशभूषा और चाल-ढाल के कारण ससुराल में हँसी का पात्र बन गया।"
          ],
          "cells_en": [
            "Angreziya Babu",
            "مدھوکانت اپنی بناوٹی انگریزی وضع قطع کی وجہ سے سسرال میں مذاق کا باعث بن گیا۔",
            "Madhukant’s pretentious Western manners made him an object of gentle fun at his in-laws’ home."
          ]
        }
      ]
    },
    "concept_md_hi": "### कठिन उर्दू शब्दार्थ (الفاظ و معانی)\n- **ताना (طعنہ):** व्यंग्य या चुभती हुई बात।\n- **परवाह (پروا):** चिंता।\n- **मेहज़ (محض):** केवल, मात्र।\n- **वज़ा-क़ता (وضع قطع):** पहनावा और चाल-ढाल।\n- **बाइस (باعث):** कारण या वजह।",
    "concept_md_en": "### Essential Glossary\n- **Taana:** Taunt or social gibe.\n- **Mahaz:** Merely / only.\n- **Waza-Qata:** Attire and outward mannerisms.\n- **Baais:** Cause or reason.",
    "exam_tip_hi": "**\"वज़ा-क़ता\" (पहनावा-चालढाल)** और **\"ताना\" (व्यंग्य)** — ये दोनों शब्द क्रमशः *अंग्रेज़िया बाबू* और *सेकंड हैंड* के उत्तरों में बहुत उपयोगी हैं।",
    "exam_tip_en": "Use *Waza-Qata* for Angreziya Babu and *Taana* for Second Hand to sharpen your Urdu answers.",
    "glossary_terms": [
      {
        "term_hi": "वज़ा-क़ता (وضع قطع)",
        "term_en": "Waza-Qata",
        "pronunciation_hi": "व-ज़ा-क़-ता",
        "definition_hi": "वेशभूषा, हुलिया और चाल-ढाल।",
        "definition_en": "Dress, appearance, and outward demeanor."
      },
      {
        "term_hi": "मेहज़ (محض)",
        "term_en": "Mahaz",
        "pronunciation_hi": "मेह्-ज़",
        "definition_hi": "केवल या मात्र।",
        "definition_en": "Merely, solely."
      }
    ],
    "quick_check": {
      "q_hi": "\"अंग्रेज़िया बाबू\" में मधुकांत को ससुराल ले जाने वाले गाड़ीवान का नाम क्या था?",
      "q_en": "What was the name of the carriage driver in \"Angreziya Babu\"?",
      "answer_hi": "**झमेली (جھمیلی)**।",
      "answer_en": "**Jhameli**."
    }
  },
  {
    "id": "urd10-sec6-exercises",
    "order": 6,
    "heading_hi": "6. पाठ्यपुस्तक \"रौशनी\" के संपूर्ण अभ्यास प्रश्नोत्तर एवं BSEB PYQs",
    "heading_en": "6. Complete Roshni Textbook Exercise Q&A & BSEB Past Questions",
    "analogy_hi": "नीचे दूसरी किताब \"रौशनी\" की पाँचों कहानियों के सर्वाधिक पूछे जाने वाले मुख़्तसर तरीन, मुख़्तसर और तवील सवालों के सटीक बोर्ड उत्तर दिए गए हैं।",
    "analogy_en": "Every high-yield Roshni textbook question and past BSEB board query is answered below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रौशनी (दूसरी किताब) — संपूर्ण पाठ्यपुस्तक प्रश्नोत्तर बैंक",
      "title_en": "Roshni Book 2 — Complete Exercise Q&A Bank",
      "caption_hi": "BSEB कक्षा 10 उर्दू के लिए प्रामाणिक उत्तर तालिका",
      "caption_en": "Verified board solutions across all five Roshni stories",
      "headers_hi": [
        "कहानी व वर्ग",
        "पाठ्यपुस्तक प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Story & Type",
        "Textbook Question",
        "Accurate Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "सेकंड हैंड — VS",
            "अफ़साना \"सेकंड हैंड\" के लेखक व अनुवादक कौन हैं?",
            "लेखक: वैकोम मुहम्मद बशीर (मलयालम); अनुवादक: जीलानी बानो।"
          ],
          "cells_en": [
            "Second Hand — VS",
            "Author and Urdu translator of Second Hand?",
            "Author: Vaikom Muhammad Basheer (Malayalam); Translator: Jilani Bano."
          ]
        },
        {
          "cells_hi": [
            "सूरज का घोड़ा — VS",
            "\"सूरज का घोड़ा\" किस भाषा की कहानी है और इसके लेखक कौन हैं?",
            "कन्नड़ भाषा की; मूल लेखक: यू.आर. अनंतमूर्ति।"
          ],
          "cells_en": [
            "Suraj Ka Ghoda — VS",
            "Language and author of Suraj Ka Ghoda?",
            "Kannada; authored by U.R. Ananthamurthy."
          ]
        },
        {
          "cells_hi": [
            "अर्जुन — VS 1",
            "अफ़साना \"अर्जुन\" के लेखक कौन हैं और इसकी भाषा क्या है?",
            "महाश्वेता देवी; मूल भाषा: बंगाली (बंगला)।"
          ],
          "cells_en": [
            "Arjun — VS 1",
            "Author and original language of Arjun?",
            "Mahasweta Devi; original language: Bengali."
          ]
        },
        {
          "cells_hi": [
            "अर्जुन — VS 2",
            "अफ़साना \"अर्जुन\" में मुख्य आदिवासी पात्र कौन है?",
            "केतू शबर (اور ठेकेदार बिशाल महतो; अर्जुन एक पवित्र वृक्ष है)।"
          ],
          "cells_en": [
            "Arjun — VS 2",
            "Who is the tribal protagonist of Arjun?",
            "Ketoo Shabar (defending the sacred Arjun tree from Bishal Mahato)."
          ]
        },
        {
          "cells_hi": [
            "ख़ाली संदूक — VS",
            "\"ख़ाली संदूक\" किस भाषा की कहानी है और इसकी लेखिका व नायिका कौन हैं?",
            "असमिया भाषा की; लेखिका: इंदिरा गोस्वामी; नायिका: तारादोई।"
          ],
          "cells_en": [
            "Khali Sandook — VS",
            "Language, author, and protagonist of Khali Sandook?",
            "Assamese; authored by Indira Goswami; heroine: Toradoi."
          ]
        },
        {
          "cells_hi": [
            "अंग्रेज़िया बाबू — VS",
            "\"अंग्रेज़िया बाबू\" किस भाषा की कहानी है और इसके लेखक व नायक कौन हैं?",
            "मैथिली भाषा की; लेखक: प्रो. हरिमोहन झा; नायक: मधुकांत।"
          ],
          "cells_en": [
            "Angreziya Babu — VS",
            "Language, author, and hero of Angreziya Babu?",
            "Maithili; authored by Prof. Hari Mohan Jha; hero: Madhukant."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख 2-अंकीय व 5-अंकीय बोर्ड प्रश्नोत्तर\n1. **प्रश्न (2M — BSEB 2024):** *अफ़साना \"अर्जुन\" हमें क्या संदेश देता है?*\n   - **उत्तर:** महाश्वेता देवी की बंगाली कहानी *\"अर्जुन\"* संदेश देती है कि जंगल और प्राचीन वृक्ष हमारी सांस्कृतिक धरोहर व जीवन का आधार हैं। केतू शबर और आदिवासियों की एकता दिखाती है कि अन्याय व पर्यावरण विनाश के विरुद्ध सामूहिक साहस से विजय मिलती है।\n2. **प्रश्न (2M — BSEB 2023):** *\"ख़ाली संदूक\" की नायिका तारादोई उस संदूक से इतना लगाव क्यों रखती थी?*\n   - **उत्तर:** असमिया कहानी *\"ख़ाली संदूक\"* की विधवा नायिका तारादोई के लिए वह संदूक उसके दिवंगत पति की अंतिम स्मृति और जीवन-संघर्ष का साथी था।\n3. **प्रश्न (5M — BSEB 2022, 2024):** *\"सेकंड हैंड\" या \"अंग्रेज़िया बाबू\" का सारांश (ख़ुलासा) लिखिए।*\n   - **उत्तर (सेकंड हैंड):** वैकोम मुहम्मद बशीर की मलयालम कहानी *\"सेकंड हैंड\"* (उर्दू अनुवाद: जीलानी बानो) समाज की दोहरी मानसिकता पर चोट करती है। शारदा एक सहपाठी शायर के धोखे के बाद समाज के तानों (\"सेकंड हैंड\") से टूट चुकी है, किंतु अख़बार के संपादक गोपीनाथ रूढ़ियों को नकारकर उसके सच्चे चरित्र का सम्मान करते हैं और उससे विवाह कर नारी-गरिमा का उज्ज्वल उदाहरण पेश करते हैं।",
    "concept_md_en": "### Key 2M & 5M Model Solutions\n1. **Q (2M — BSEB 2024):** *What message does the story \"Arjun\" convey?*\n   - **Ans:** Mahasweta Devi’s Bengali story affirms that forests and heritage trees sustain tribal identity and ecology, and collective courage can defeat exploitation.\n2. **Q (2M — BSEB 2023):** *Why was Toradoi deeply attached to the empty box?*\n   - **Ans:** In Indira Goswami’s Assamese story, the empty chest represented Toradoi’s cherished link to her late husband’s memory amid poverty and widowhood.\n3. **Q (5M — BSEB 2022, 2024):** *Summarize \"Second Hand\".*\n   - **Ans:** Written in Malayalam by Vaikom Muhammad Basheer and translated by Jilani Bano, *Second Hand* exposes social hypocrisy toward betrayed women. Newspaper editor Gopinath rejects cruel labels and marries Sharda with honor, upholding true human dignity.",
    "exam_tip_hi": "ध्यान दें: **महाश्वेता देवी (अर्जुन)** और **इंदिरा गोस्वामी (ख़ाली संदूक)** दोनों ज्ञानपीठ पुरस्कार से सम्मानित महान भारतीय लेखिकाएँ हैं!",
    "exam_tip_en": "Both **Mahasweta Devi** (*Arjun*) and **Indira Goswami** (*Khali Sandook*) are celebrated Jnanpith Award laureates!",
    "glossary_terms": [
      {
        "term_hi": "क़ौमी यकजेहती",
        "term_en": "National Integration",
        "pronunciation_hi": "क़ौ-मी यक-जेह-ती",
        "definition_hi": "विभिन्न भाषाओं व संस्कृतियों की राष्ट्रीय एकता।",
        "definition_en": "National unity across diverse regions and languages."
      },
      {
        "term_hi": "संदूक (صندوق)",
        "term_en": "Sandook",
        "pronunciation_hi": "सं-दूक",
        "definition_hi": "लकड़ी या लोहे का बड़ा बक्सा (स्मृति का प्रतीक)।",
        "definition_en": "Wooden chest or trunk."
      }
    ],
    "quick_check": {
      "q_hi": "अफ़साना \"ख़ाली संदूक\" की मुख्य नायिका का नाम क्या है?",
      "q_en": "What is the name of the protagonist of \"Khali Sandook\"?",
      "answer_hi": "**तारादोई (تارادوئی)**।",
      "answer_en": "**Toradoi**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "सेकंड हैंड",
      "fact_hi": "मलयालम — वैकोम मुहम्मद बशीर (अनुवाद: जीलानी बानो); पात्र: गोपीनाथ, शारदा।",
      "fact_en": "Second Hand (Malayalam) — Vaikom Muhammad Basheer; Tr. Jilani Bano; Gopinath & Sharda."
    },
    {
      "tag": "सूरज का घोड़ा",
      "fact_hi": "कन्नड़ — यू.आर. अनंतमूर्ति (अनुवाद: सैयद हैदर जाफ़री); पात्र: वेंकटाचल।",
      "fact_en": "Suraj Ka Ghoda (Kannada) — U.R. Ananthamurthy."
    },
    {
      "tag": "अर्जुन व ख़ाली संदूक",
      "fact_hi": "अर्जुन (बंगाली — महाश्वेता देवी; केतू शबर व अर्जुन वृक्ष) | ख़ाली संदूक (असमिया — इंदिरा गोस्वामी; तारादोई)।",
      "fact_en": "Arjun (Bengali — Mahasweta Devi) | Khali Sandook (Assamese — Indira Goswami; Toradoi)."
    },
    {
      "tag": "अंग्रेज़िया बाबू",
      "fact_hi": "मैथिली — प्रो. हरिमोहन झा (बिहार); नायक: मधुकांत, गाड़ीवान: झमेली।",
      "fact_en": "Angreziya Babu (Maithili) — Hari Mohan Jha; Madhukant & Jhameli."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "अर्जुन कहानी में \"अर्जुन\" को महाभारत का योद्धा या किसी लड़के का नाम लिख देना।",
      "mistake_en": "Saying Arjun is a boy or Mahabharata character in Mahasweta Devi’s story.",
      "fix_hi": "स्पष्ट याद रखें: कहानी में **\"अर्जुन\"** गाँव के एक **विशाल पवित्र पेड़ (दरख़्त)** का नाम है!",
      "fix_en": "Remember clearly: \"Arjun\" is the name of a **sacred ancient tree**!"
    },
    {
      "mistake_hi": "मलयालम (सेकंड हैंड) और कन्नड़ (सूरज का घोड़ा) को आपस में उलट देना।",
      "mistake_en": "Swapping Malayalam and Kannada for the two South Indian stories.",
      "fix_hi": "**सेकंड हैंड = मलयालम (बशीर)**; **सूरज का घोड़ा = कन्नड़ (अनंतमूर्ति)**।",
      "fix_en": "**Second Hand = Malayalam (Basheer)**; **Suraj Ka Ghoda = Kannada (Ananthamurthy)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रौशनी की कहानियों की मूल भाषा व लेखक मिलान",
      "topic_en": "Matching Roshni Stories, Languages & Authors",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "सेकंड हैंड, अर्जुन व अंग्रेज़िया बाबू के मुख्य पात्र",
      "topic_en": "Protagonists of Second Hand, Arjun & Angreziya Babu",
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
  'bseb-10-mil-ur-ch10',
  3,
  'छात्र दूसरी किताब "रौशनी" की पाँचों भारतीय क्षेत्रीय कहानियों के लेखक, भाषा, अनुवादक, पात्र और सामाजिक संदेश में 100% दक्षता प्राप्त करेंगे।',
  'Students will master the original languages, authors, translators, characters, and themes of all five Roshni stories.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "भारत के मानचित्र पर रौशनी की 5 कहानियाँ (सेकंड हैंड व सूरज का घोड़ा)",
    "phase_en": "Mapping Roshni Across India (South Indian Stories)",
    "teacher_action_hi": "ब्लैकबोर्ड पर भारत का सरल रेखाचित्र बनाकर 5 राज्यों (केरल, कर्नाटक, बंगाल, असम, बिहार) पर पाँचों कहानियों के नाम लिखें। सेकंड हैंड और सूरज का घोड़ा सुनाएँ।",
    "teacher_action_en": "Sketch a quick map of India placing each story in its home state; narrate Second Hand and Suraj Ka Ghoda.",
    "student_check_hi": "गोपीनाथ, शारदा और जीलानी बानो की भूमिका पूछें।",
    "student_check_en": "Check roles of Gopinath, Sharda, and translator Jilani Bano."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अर्जुन (बंगाली) और ख़ाली संदूक (असमिया)",
    "phase_en": "Arjun & Khali Sandook — Ecology & Human Grief",
    "teacher_action_hi": "केतू शबर द्वारा अर्जुन वृक्ष की रक्षा और तारादोई के ख़ाली संदूक के प्रतीकात्मक अर्थ पर चर्चा कराएँ।",
    "teacher_action_en": "Discuss Ketoo Shabar’s defense of the Arjun tree and Toradoi’s symbolic empty box.",
    "student_check_hi": "महाश्वेता देवी और इंदिरा गोस्वामी की भाषाएँ व नायिका/पात्र सुनें।",
    "student_check_en": "Verify languages and protagonists of both stories."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मिथिला का हास्य-व्यंग्य \"अंग्रेज़िया बाबू\" व समग्र क्विज़",
    "phase_en": "Hari Mohan Jha’s Angreziya Babu & Rapid Quiz",
    "teacher_action_hi": "मधुकांत की ससुराल यात्रा के मज़ेदार संवाद सुनाकर कक्षा में रोचकता लाएँ, फिर पाँचों कहानियों की 10-प्रश्न OMR ड्रिल कराएँ।",
    "teacher_action_en": "Share comic scenes of Madhukant’s in-laws visit and run a 10-question Roshni OMR drill.",
    "student_check_hi": "सभी छात्रों से 5 कहानियाँ = 5 भाषाएँ बिना देखे दोहरवाएँ।",
    "student_check_en": "Have students recite all 5 story-to-language pairs from memory."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड रौशनी महा-बॉक्स (روشنی — 5 कहानियाँ)",
    "heading_en": "Blackboard Roshni Master Box",
    "points_hi": [
      "सेकंड हैंड = मलयालम | वैकोम मुहम्मद बशीर (अनुवाद: जीलानी बानो) | गोपीनाथ, शारदा",
      "सूरज का घोड़ा = कन्नड़ | यू.आर. अनंतमूर्ति (सैयद हैदर जाफ़री) | वेंकटाचल",
      "अर्जुन = बंगाली | महाश्वेता देवी (शफ़ी क़िदवाई) | केतू शबर, बिशाल महतो, अर्जुन पेड़",
      "ख़ाली संदूक = असमिया (इंदिरा गोस्वामी, तारादोई) | अंग्रेज़िया बाबू = मैथिली (हरिमोहन झा, मधुकांत)"
    ],
    "points_en": [
      "Second Hand = Malayalam | Basheer (Tr. Jilani Bano) | Gopinath, Sharda",
      "Suraj Ka Ghoda = Kannada | U.R. Ananthamurthy",
      "Arjun = Bengali | Mahasweta Devi | Ketoo Shabar & Arjun tree",
      "Khali Sandook = Assamese (Indira Goswami, Toradoi) | Angreziya Babu = Maithili (Hari Mohan Jha, Madhukant)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "राज्य बताओ — कहानी बताओ (5-मिनट भूगोल-साहित्य खेल)",
    "title_en": "Name the State, Name the Story (5-Min Game)",
    "materials_hi": "ब्लैकबोर्ड पर लिखे 5 राज्य: केरल, कर्नाटक, बंगाल, असम, बिहार",
    "materials_en": "5 state names on the board",
    "steps_hi": "शिक्षक किसी एक राज्य का नाम लें; छात्र तुरंत वहाँ की भाषा, रौशनी कहानी, मूल लेखक और मुख्य पात्र बताएँ।",
    "steps_en": "Teacher calls a state; students instantly supply the language, Roshni story, author, and hero."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "रौशनी की पाँचों कहानियों की (कहानी–भाषा–लेखक–पात्र) सारणी 2 बार लिखें।",
    "task_en": "Write the 5-story master table (Title–Language–Author–Characters) twice."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के सभी 6 मुख़्तसर तरीन और 2 मुख़्तसर सवाल हल करें।",
    "task_en": "Solve all 6 very-short and 2 short Roshni questions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"रौशनी की कहानियाँ भारत की सांस्कृतिक एकता कैसे दिखाती हैं?\" 6 वाक्यों में लिखें।",
    "task_en": "Write 6 sentences on how Roshni celebrates India’s cultural unity."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"अंग्रेज़िया बाबू\" को अंग्रेज़ी भाषा की कहानी मान लेते हैं।",
    "misconception_en": "Assuming Angreziya Babu was originally written in English.",
    "correction_hi": "यह बिहार की मधुर क्षेत्रीय भाषा **मैथिली** में प्रो. हरिमोहन झा द्वारा लिखी व्यंग्य कहानी है।",
    "correction_en": "It was originally written in **Maithili** by Bihar writer Prof. Hari Mohan Jha."
  },
  {
    "misconception_hi": "\"अर्जुन\" को किसी व्यक्ति का नाम मान लेना।",
    "misconception_en": "Mistaking Arjun for a human character.",
    "correction_hi": "महाश्वेता देवी की कहानी में **अर्जुन** एक प्राचीन पवित्र **पेड़** है जिसकी रक्षा केतू शबर करता है।",
    "correction_en": "In Mahasweta Devi’s story, **Arjun** is a sacred ancient tree defended by Ketoo Shabar."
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
    '10000013-0010-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'रौशनी भाषा-लेखक फ़्लैशकार्ड 1', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'सेकंड हैंड, सूरज का घोड़ा और अर्जुन की मूल भाषा व लेखक याद करें।',
    'Recall original languages and authors of Second Hand, Suraj Ka Ghoda, and Arjun.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "سیکنڈ ہینڈ · سورج کا گھوڑا · ارجن — मूल भाषा, लेखक और मुख्य पात्र बताएँ।",
  "front_en": "Second Hand · Suraj Ka Ghoda · Arjun — Language, author & protagonist.",
  "back_hi": "सेकंड हैंड = मलयालम (वैकोम मुहम्मद बशीर; गोपीनाथ, शारदा) · सूरज का घोड़ा = कन्नड़ (यू.आर. अनंतमूर्ति) · अर्जुन = बंगाली (महाश्वेता देवी; केतू शबर व अर्जुन वृक्ष)।",
  "back_en": "Second Hand = Malayalam (Basheer) · Suraj Ka Ghoda = Kannada (Ananthamurthy) · Arjun = Bengali (Mahasweta Devi).",
  "pronunciation_hi": "वै-कोम मु-ह-म्मद ब-शीर · अ-नं-त-मू-र्ति · म-हा-श्वे-ता दे-वी",
  "mnemonic_hi": "केरल (मलयालम) → कर्नाटक (कन्नड़) → बंगाल (बंगाली)!",
  "mnemonic_en": "Kerala (Malayalam) -> Karnataka (Kannada) -> Bengal (Bengali)!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'रौशनी भाषा-लेखक फ़्लैशकार्ड 2', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'ख़ाली संदूक और अंग्रेज़िया बाबू की भाषा, लेखक और पात्र याद करें।',
    'Recall languages, authors, and characters of Khali Sandook and Angreziya Babu.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "خالی صندوق (ख़ाली संदूक) और انگریزیا بابو (अंग्रेज़िया बाबू) — भाषा, लेखक व पात्र बताएँ।",
  "front_en": "Khali Sandook & Angreziya Babu — Language, author, and protagonists.",
  "back_hi": "ख़ाली संदूक = असमिया (इंदिरा गोस्वामी; तारादोई) · अंग्रेज़िया बाबू = मैथिली (प्रो. हरिमोहन झा; मधुकांत, झमेली)।",
  "back_en": "Khali Sandook = Assamese (Indira Goswami; Toradoi) · Angreziya Babu = Maithili (Hari Mohan Jha; Madhukant).",
  "pronunciation_hi": "ता-रा-दो-ई · ह-रि-मो-हन झा · म-धु-कांत",
  "mnemonic_hi": "असम की तारादोई (ख़ाली संदूक) और मिथिला के मधुकांत (अंग्रेज़िया बाबू)!",
  "mnemonic_en": "Assam’s Toradoi (Khali Sandook) & Mithila’s Madhukant (Angreziya Babu)!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'रौशनी कहानी-भाषा मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की रौशनी कहानियों को स्तंभ B की सही मूल भाषा से मिलाएँ:',
    'Match each Roshni story in Column A with its original Indian language in Column B:',
    NULL, NULL,
    'पाँचों भारतीय राज्यों और भाषाओं को याद करें।', 'Recall the regional language of each translated story.',
    'सेकंड हैंड = मलयालम, अर्जुन = बंगाली, ख़ाली संदूक = असमिया, अंग्रेज़िया बाबू = मैथिली।', 'Each story pairs cleanly with its authentic original language.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "कहानी और मूल भाषा मिलाएँ",
  "instruction_en": "Match each Roshni story to its original language",
  "pairs": [
    {
      "id": "u10-m1",
      "left_hi": "सेकंड हैंड (बशीर)",
      "left_en": "Second Hand",
      "right_hi": "मलयालम (केरल)",
      "right_en": "Malayalam (Kerala)"
    },
    {
      "id": "u10-m2",
      "left_hi": "अर्जुन (महाश्वेता देवी)",
      "left_en": "Arjun",
      "right_hi": "बंगाली (बंगाल)",
      "right_en": "Bengali (Bengal)"
    },
    {
      "id": "u10-m3",
      "left_hi": "ख़ाली संदूक (इंदिरा गोस्वामी)",
      "left_en": "Khali Sandook",
      "right_hi": "असमिया (असम)",
      "right_en": "Assamese (Assam)"
    },
    {
      "id": "u10-m4",
      "left_hi": "अंग्रेज़िया बाबू (हरिमोहन झा)",
      "left_en": "Angreziya Babu",
      "right_hi": "मैथिली (बिहार)",
      "right_en": "Maithili (Bihar)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "अफ़साना अर्जुन बंगाली भाषा में महाश्वेता देवी ने लिखा है"',
    'Assemble the sentence stating the language and author of "Arjun":',
    NULL, NULL,
    '"अफ़साना अर्जुन" से शुरू करें और "लिखा है" अंत में रखें।', 'Begin with "अफ़साना अर्जुन" and finish with "लिखा है".',
    'सही वाक्य: "अफ़साना अर्जुन बंगाली भाषा में महाश्वेता देवी ने लिखा है"।', 'Correct sentence: "अफ़साना अर्जुन बंगाली भाषा में महाश्वेता देवी ने लिखा है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अर्जुन कहानी की भाषा व लेखिका पर वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Arjun’s language and author",
  "grammar_formula": "शीर्षक + भाषा (बंगाली भाषा में) + लेखिका ने + लिखा है",
  "tokens": [
    "अफ़साना",
    "अर्जुन",
    "बंगाली",
    "भाषा",
    "में",
    "महाश्वेता",
    "देवी",
    "ने",
    "लिखा",
    "है"
  ],
  "distractors": [
    "असमिया",
    "मैथिली"
  ],
  "correct_sentence": "अफ़साना अर्जुन बंगाली भाषा में महाश्वेता देवी ने लिखा है",
  "pronunciation_hi": "अफ़्-सा-ना अ-र्जुन बं-गा-ली भा-षा में म-हा-श्वे-ता दे-वी ने लि-खा है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "अंग्रेज़िया बाबू मैथिली भाषा की प्रसिद्ध व्यंग्य कहानी है"',
    'Assemble the sentence describing "Angreziya Babu":',
    NULL, NULL,
    '"अंग्रेज़िया बाबू" से शुरू करें और "कहानी है" पर अंत करें।', 'Start with "अंग्रेज़िया बाबू" and conclude with "कहानी है".',
    'सही वाक्य: "अंग्रेज़िया बाबू मैथिली भाषा की प्रसिद्ध व्यंग्य कहानी है"।', 'Correct sentence: "अंग्रेज़िया बाबू मैथिली भाषा की प्रसिद्ध व्यंग्य कहानी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अंग्रेज़िया बाबू पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the sentence on Angreziya Babu",
  "grammar_formula": "शीर्षक + मैथिली भाषा की + प्रसिद्ध व्यंग्य कहानी + है",
  "tokens": [
    "अंग्रेज़िया",
    "बाबू",
    "मैथिली",
    "भाषा",
    "की",
    "प्रसिद्ध",
    "व्यंग्य",
    "कहानी",
    "है"
  ],
  "distractors": [
    "अंग्रेज़ी",
    "मर्सिया"
  ],
  "correct_sentence": "अंग्रेज़िया बाबू मैथिली भाषा की प्रसिद्ध व्यंग्य कहानी है",
  "pronunciation_hi": "अं-ग्रे-ज़ि-या बा-बू मै-थि-ली भा-षा की प्र-सि-द्ध व्यं-ग्य क-हा-नी है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'संदर्भ प्रयोगशाला (सेकंड हैंड)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बोर्ड में "अफ़साना सेकंड हैंड का मुख्य संदेश क्या है?" का सबसे सटीक 2-अंकीय उत्तर चुनें:',
    'Pick the best BSEB 2-mark answer explaining the message of "Second Hand":',
    NULL, NULL,
    'गोपीनाथ के प्रगतिशील निर्णय और नारी-सम्मान वाला उत्तर चुनें।', 'Select the option highlighting Gopinath’s empathy and women’s dignity.',
    'गोपीनाथ समाज के रूढ़िवादी तानों को ठुकराकर शारदा से विवाह करता है — यही नारी-सम्मान इस कहानी का केंद्रीय संदेश है।', 'Highlighting Gopinath’s rejection of prejudice in marrying Sharda directly captures Basheer’s message.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: अफ़साना \"सेकंड हैंड\" का संदेश",
  "scene_title_en": "BSEB Rubric Check: Core Message of \"Second Hand\"",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which answer meets the BSEB 2-mark standard?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "यह कहानी पुरानी साइकिल और पुरानी किताबें बेचने वाले एक दुकानदार पर आधारित है।",
      "label_en": "The story is about a shopkeeper selling used bicycles and old books."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "वैकोम मुहम्मद बशीर की मलयालम कहानी \"सेकंड हैंड\" संदेश देती है कि स्त्री कोई वस्तु नहीं बल्कि सम्माननीय इंसान है; गोपीनाथ समाज के तानों को ठुकराकर शारदा को सम्मान से अपनाता है।",
      "label_en": "Vaikom Muhammad Basheer’s Malayalam story affirms that a woman is a dignified human being, not an object; Gopinath defies social taunts to marry Sharda with honor."
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "यह कहानी केवल असम के एक ख़ाली लकड़ी के संदूक का वर्णन करती है।",
      "label_en": "It describes an empty wooden chest in Assam."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "इसमें मधुकांत की ससुराल यात्रा के हास्य प्रसंग हैं।",
      "label_en": "It recounts Madhukant’s comic visit to his in-laws."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'सेकंड हैंड भाषा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'रौशनी पुस्तक की कहानी "सेकंड हैंड (سیکنڈ ہینڈ)" मूल रूप से किस भाषा की है?',
    'What is the original language of the Roshni story "Second Hand"?',
    $json$[{"key":"A","text_hi":"मलयालम (ملیالم)","text_en":"Malayalam"},{"key":"B","text_hi":"कन्नड़","text_en":"Kannada"},{"key":"C","text_hi":"बंगाली","text_en":"Bengali"},{"key":"D","text_hi":"असमिया","text_en":"Assamese"}]$json$::jsonb, 'A',
    'वैकोम मुहम्मद बशीर केरल राज्य के महान लेखक थे।', 'Vaikom Muhammad Basheer hailed from Kerala.',
    '"सेकंड हैंड" केरल के मशहूर मलयालम लेखक वैकोम मुहम्मद बशीर की कहानी है।', 'Second Hand is originally a Malayalam story by Vaikom Muhammad Basheer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'अर्जुन विषय MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'महाश्वेता देवी की बंगाली कहानी "अर्जुन" में "अर्जुन" किसका नाम है?',
    'In Mahasweta Devi’s story "Arjun", what is "Arjun" the name of?',
    $json$[{"key":"A","text_hi":"एक नदी का","text_en":"A river"},{"key":"B","text_hi":"एक विशाल व पूजनीय दरख़्त (पेड़) का","text_en":"A massive sacred tree"},{"key":"C","text_hi":"एक घोड़े का","text_en":"A horse"},{"key":"D","text_hi":"एक रेलवे स्टेशन का","text_en":"A railway station"}]$json$::jsonb, 'B',
    'केतू शबर और आदिवासी गाँव वाले उसे कटने से बचाते हैं।', 'Ketoo Shabar and his tribe unite to protect it from loggers.',
    'कहानी में "अर्जुन" एक प्राचीन और पूजनीय पेड़ (दरख़्त) का नाम है।', 'Arjun refers to a revered ancient tree in the village.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'ख़ाली संदूक नायिका MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'असमिया कहानी "ख़ाली संदूक" (इंदिरा गोस्वामी) की मुख्य नायिका कौन है?',
    'Who is the central female protagonist of Indira Goswami’s "Khali Sandook"?',
    $json$[{"key":"A","text_hi":"शारदा","text_en":"Sharda"},{"key":"B","text_hi":"रुक़य्या","text_en":"Ruqayya"},{"key":"C","text_hi":"तारादोई (تارادوئی)","text_en":"Toradoi"},{"key":"D","text_hi":"ज़रीना","text_en":"Zareena"}]$json$::jsonb, 'C',
    'असम की विधवा स्त्री जो ख़ाली संदूक को स्मृति के रूप में सँजोए रखती है।', 'The Assamese widow who treasures the empty wooden chest.',
    'तारादोई असमिया अफ़साने "ख़ाली संदूक" की मुख्य नायिका है।', 'Toradoi is the protagonist of Khali Sandook.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'अंग्रेज़िया बाबू भाषा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रो. हरिमोहन झा की प्रसिद्ध हास्य कहानी "अंग्रेज़िया बाबू" किस भाषा की है?',
    'In which regional language was Prof. Hari Mohan Jha’s "Angreziya Babu" originally written?',
    $json$[{"key":"A","text_hi":"अंग्रेज़ी","text_en":"English"},{"key":"B","text_hi":"गुजराती","text_en":"Gujarati"},{"key":"C","text_hi":"कन्नड़","text_en":"Kannada"},{"key":"D","text_hi":"मैथिली (میتھلی)","text_en":"Maithili"}]$json$::jsonb, 'D',
    'बिहार के मिथिलांचल की मधुर क्षेत्रीय भाषा।', 'The sweet regional language of Bihar’s Mithila region.',
    '"अंग्रेज़िया बाबू" बिहार के प्रख्यात मैथिली लेखक प्रो. हरिमोहन झा की रचना है।', 'Angreziya Babu is a celebrated Maithili satirical story.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'सेकंड हैंड अनुवादक MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'मलयालम कहानी "सेकंड हैंड" का उर्दू तर्जुमा (अनुवाद) किस मशहूर लेखिका ने किया?',
    'Which renowned Urdu writer translated "Second Hand" from Malayalam into Urdu?',
    $json$[{"key":"A","text_hi":"जीलानी बानो (جیلانی بانو)","text_en":"Jilani Bano"},{"key":"B","text_hi":"निगार अज़ीम","text_en":"Nigar Azim"},{"key":"C","text_hi":"क़मर जहाँ","text_en":"Qamar Jahan"},{"key":"D","text_hi":"परवीन शाकिर","text_en":"Parveen Shakir"}]$json$::jsonb, 'A',
    'हैदराबाद की प्रसिद्ध उर्दू कथाकार जिन्होंने बशीर की कहानी अनूदित की।', 'Celebrated Urdu fiction author who translated Basheer’s work.',
    '"सेकंड हैंड" का उर्दू अनुवाद मशहूर लेखिका जीलानी बानो ने किया है।', 'Jilani Bano translated Second Hand into Urdu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'Exam Pool: सूरज का घोड़ा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'अफ़साना "सूरज का घोड़ा" मूल रूप से किस भाषा की कहानी है?',
    'Which is the original language of the story "Suraj Ka Ghoda"?',
    $json$[{"key":"A","text_hi":"तमिल","text_en":"Tamil"},{"key":"B","text_hi":"कन्नड़ (کنڑ — यू.आर. अनंतमूर्ति)","text_en":"Kannada (U.R. Ananthamurthy)"},{"key":"C","text_hi":"मराठी","text_en":"Marathi"},{"key":"D","text_hi":"पंजाबी","text_en":"Punjabi"}]$json$::jsonb, 'B',
    'कर्नाटक के ज्ञानपीठ विजेता लेखक यू.आर. अनंतमूर्ति की भाषा।', 'Language of Karnataka author U.R. Ananthamurthy.',
    '"सूरज का घोड़ा" कन्नड़ भाषा की कहानी है जिसे यू.आर. अनंतमूर्ति ने लिखा।', 'Suraj Ka Ghoda is originally a Kannada story.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'Exam Pool: अंग्रेज़िया बाबू नायक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'मैथिली कहानी "अंग्रेज़िया बाबू" के मुख्य नायक का नाम क्या है?',
    'Who is the comic protagonist of "Angreziya Babu"?',
    $json$[{"key":"A","text_hi":"गोपीनाथ","text_en":"Gopinath"},{"key":"B","text_hi":"केतू शबर","text_en":"Ketoo Shabar"},{"key":"C","text_hi":"मधुकांत (مدھوکانت)","text_en":"Madhukant"},{"key":"D","text_hi":"महमूद","text_en":"Mahmood"}]$json$::jsonb, 'C',
    'वह बनावटी अंग्रेज़ी अंदाज़ में अपनी ससुराल जाता है।', 'The young man visiting his Mithila in-laws in Westernized airs.',
    'मधुकांत "अंग्रेज़िया बाबू" कहानी का मुख्य नायक है।', 'Madhukant is the protagonist of Angreziya Babu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'Exam Pool: वातरा के किनारे', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'रौशनी पुस्तक की कहानी "वातरा के किनारे" (पन्नालाल पटेल) किस भाषा की है?',
    'What is the original language of Pannalal Patel’s story "Waatra Ke Kinare" in Roshni?',
    $json$[{"key":"A","text_hi":"असमिया","text_en":"Assamese"},{"key":"B","text_hi":"बंगाली","text_en":"Bengali"},{"key":"C","text_hi":"मलयालम","text_en":"Malayalam"},{"key":"D","text_hi":"गुजराती (گجراتی)","text_en":"Gujarati"}]$json$::jsonb, 'D',
    'पन्नालाल पटेल गुजरात के प्रसिद्ध ज्ञानपीठ विजेता कथाकार थे।', 'Pannalal Patel was a Jnanpith-winning writer from Gujarat.',
    '"वातरा के किनारे" गुजराती भाषा की प्रसिद्ध कहानी है।', 'Waatra Ke Kinare was originally written in Gujarati.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अफ़साना "अंग्रेज़िया बाबू" में प्रो. हरिमोहन झा ने किस बात पर हास्य-व्यंग्य किया है?',
    'What social habit does Prof. Hari Mohan Jha satirize in "Angreziya Babu"?',
    NULL, NULL,
    'मधुकांत के बनावटी पश्चिमी फैशन और ससुराल यात्रा के हास्य का उल्लेख करें।', 'Mention Madhukant’s fake colonial airs and his comic visit to his in-laws.',
    NULL, NULL,
    'बिहार के प्रसिद्ध मैथिली लेखक **प्रो. हरिमोहन झा** ने *"अंग्रेज़िया बाबू"* में अपनी संस्कृति भूलकर पश्चिमी सभ्यता की अंधी और बनावटी नक़ल करने की प्रवृत्ति पर मीठा व्यंग्य किया है। नायक **मधुकांत** अंग्रेज़ी बोलने और विदेशी वेशभूषा दिखाने के चक्कर में अपनी ससुराल में हँसी का पात्र बन जाता है।', 'In his Maithili satire *"Angreziya Babu"*, **Prof. Hari Mohan Jha** playfully mocks blind, pretentious imitation of Western fashion at the expense of one’s native culture. Protagonist **Madhukant’s** artificial English airs turn his visit to his in-laws into a comedy of errors.',
    $json$[{"cue_hi":"मैथिली कहानी — प्रो. हरिमोहन झा; नायक मधुकांत","cue_en":"Maithili satire by Hari Mohan Jha; Madhukant"},{"cue_hi":"अंधी पश्चिमी नक़ल व बनावटी फैशन पर व्यंग्य","cue_en":"Satire on fake Westernization"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मूल भाषा (मैथिली), लेखक व नायक मधुकांत का उल्लेख","criterion_en":"Cites Maithili, Hari Mohan Jha, and Madhukant"},{"step_no":2,"marks":1,"criterion_hi":"बनावटी पश्चिमी नक़ल पर हास्य-व्यंग्य स्पष्ट करने पर","criterion_en":"Explains the satire on blind Western imitation"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0010-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch10', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'दूसरी किताब "रौशनी" की किन्हीं चार कहानियों के लेखक, मूल भाषा और केंद्रीय संदेश का परिचय देते हुए बताइए कि यह पुस्तक भारतीय एकता को कैसे मज़बूत करती है।',
    'Introduce the authors, original languages, and central themes of any four stories from "Roshni" and explain how the reader strengthens Indian unity.',
    NULL, NULL,
    'सेकंड हैंड + अर्जुन + ख़ाली संदूक + अंग्रेज़िया बाबू (4 कहानियाँ) + राष्ट्रीय एकता निष्कर्ष।', 'Summarize 4 stories with language/author and conclude on unity in diversity.',
    NULL, NULL,
    'बिहार बोर्ड कक्षा 10 की दूसरी उर्दू किताब **"रौशनी (روشنی)"** भारत की विभिन्न क्षेत्रीय भाषाओं की श्रेष्ठ कहानियों को उर्दू में पिरोकर राष्ट्रीय एकता का सुंदर संदेश देती है:

1. **सेकंड हैंड (मलयालम — वैकोम मुहम्मद बशीर, अनुवाद: जीलानी बानो):** केरल की यह कहानी गोपीनाथ और शारदा के माध्यम से सामाजिक रूढ़ियों को तोड़कर नारी-सम्मान का संदेश देती है।
2. **अर्जुन (बंगाली — महाश्वेता देवी):** बंगाल में केतू शबर और आदिवासियों द्वारा पवित्र अर्जुन वृक्ष की रक्षा दिखाती है कि शोषण के विरुद्ध एकता और पर्यावरण संरक्षण अनिवार्य है।
3. **ख़ाली संदूक (असमिया — इंदिरा गोस्वामी):** असम की विधवा तारादोई के ख़ाली संदूक द्वारा ग़रीबी, एकाकीपन और अडिग स्नेह को मार्मिकता से उभारा गया है।
4. **अंग्रेज़िया बाबू (मैथिली — प्रो. हरिमोहन झा):** बिहार की यह हास्य कहानी मधुकांत के ज़रिये बनावटी पश्चिमी नक़ल पर चुटीला व्यंग्य करती है।
**निष्कर्ष:** केरल से असम और बंगाल से मिथिला तक की ये कहानियाँ सिद्ध करती हैं कि भारत की भाषाएँ अलग हों, पर मानवीय संवेदनाएँ और मूल्य एक ही हैं।', 'BSEB’s supplementary Urdu reader **"Roshni"** brings together classic short stories from across India’s regional languages to celebrate national unity:

1. **Second Hand (Malayalam — Vaikom Muhammad Basheer, tr. Jilani Bano):** Through Gopinath and Sharda, it challenges prejudice and champions women’s dignity.
2. **Arjun (Bengali — Mahasweta Devi):** Depicts Ketoo Shabar and tribal villagers uniting to protect the sacred Arjun tree, highlighting ecology and courage.
3. **Khali Sandook (Assamese — Indira Goswami):** Portrays widow Toradoi’s quiet grief and enduring love symbolized by an empty wooden box.
4. **Angreziya Babu (Maithili — Prof. Hari Mohan Jha):** Uses Madhukant’s comic misadventures to satirize superficial Westernization.
**Conclusion:** Spanning Kerala, Bengal, Assam, and Bihar, *Roshni* proves that while India speaks many languages, its human heart beats as one.',
    $json$[{"cue_hi":"सेकंड हैंड (मलयालम, बशीर) — नारी सम्मान","cue_en":"Second Hand (Malayalam) — dignity"},{"cue_hi":"अर्जुन (बंगाली, महाश्वेता देवी) — वृक्ष रक्षा","cue_en":"Arjun (Bengali) — forest protection"},{"cue_hi":"ख़ाली संदूक (असमिया, इंदिरा गोस्वामी) — तारादोई","cue_en":"Khali Sandook (Assamese) — Toradoi"},{"cue_hi":"अंग्रेज़िया बाबू (मैथिली, हरिमोहन झा) — मधुकांत","cue_en":"Angreziya Babu (Maithili) — Madhukant"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"रौशनी पुस्तक का परिचय व राष्ट्रीय एकता भूमिका","criterion_en":"Introduces Roshni and its pan-Indian theme"},{"step_no":2,"marks":1.5,"criterion_hi":"दो दक्षिण/पूर्व भारतीय कहानियों (सेकंड हैंड, अर्जुन) का सही विवरण","criterion_en":"Accurately covers Second Hand & Arjun"},{"step_no":3,"marks":1.5,"criterion_hi":"ख़ाली संदूक व अंग्रेज़िया बाबू के लेखक-भाषा-संदेश का विवरण","criterion_en":"Accurately covers Khali Sandook & Angreziya Babu"},{"step_no":4,"marks":1,"criterion_hi":"अनेकता में एकता का प्रभावशाली निष्कर्ष","criterion_en":"Strong conclusion on India’s cultural unity"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-MIL-UR-CH11 — Urdu Qawaid Sampoorna Mastery (Complete BSEB Class 10 Urdu Grammar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: उर्दू क़वायद संपूर्ण मास्टरी (اردو قواعد)",
  "title_en": "30-Second Mindmap: Complete Urdu Qawaid Mastery",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd11-root",
    "label_hi": "اردو قواعد (उर्दू क़वायद)",
    "label_en": "Complete Urdu Grammar",
    "subtitle_hi": "BSEB OMR के 50%+ अंकों की अचूक कुंजी",
    "subtitle_en": "Key to 50%+ of BSEB Class 10 Urdu OMR"
  },
  "branches": [
    {
      "id": "urd11-b1",
      "label_hi": "1. इस्म (اسم) व अलम के 5 भेद",
      "label_en": "1. Noun (Ism) & 5 Subtypes of Alam",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd11-b1a",
          "label_hi": "मारिफ़ा (ख़ास: पटना, ग़ालिब) · नकिरा (आम: शहर, किताब) · ज़र्फ़ (जगह/वक़्त) · आला (औज़ार) · सौत (आवाज़)",
          "label_en": "Marifa (Proper) · Nakira (Common) · Zarf (Time/Place) · Aala (Tool) · Saut (Sound)"
        },
        {
          "id": "urd11-b1b",
          "label_hi": "अलम के 5 भेद: ख़िताब (सर, पद्मश्री), लक़ब (शेर-ए-बिहार), उर्फ़ (छोटू), कुन्नियत (इब्न-ए-मरियम), तख़ल्लुस (ग़ालिब)",
          "label_en": "Alam: Khitaab, Laqab, Urf, Kuniyat, Takhallus"
        }
      ]
    },
    {
      "id": "urd11-b2",
      "label_hi": "2. ज़मीर, सिफ़त और फ़ेल (काल)",
      "label_en": "2. Pronoun, Adjective & Verb Tenses",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd11-b2a",
          "label_hi": "ज़मीर (वह, मैं, तुम) · सिफ़त (अच्छा, लाल, पाँच) · फ़ेल (लिखना, पढ़ना — काम का होना)",
          "label_en": "Zameer (Pronoun) · Sifat (Adjective) · Fe-l (Verb)"
        },
        {
          "id": "urd11-b2b",
          "label_hi": "माज़ी के 6 भेद: मुतलक़ (आया), क़रीब (आया है), बईद (आया था), इस्तिमरारी (आता था), शकिया (आया होगा), तमन्नाई (आता)",
          "label_en": "6 Past Tenses: Mutlaq, Qareeb, Baeed, Istimrari, Shakkiya, Tamannai"
        }
      ]
    },
    {
      "id": "urd11-b3",
      "label_hi": "3. वाहिद-जमा, जिंस व मुतज़ाद",
      "label_en": "3. Number, Gender & Antonyms",
      "color": "#B45309",
      "children": [
        {
          "id": "urd11-b3a",
          "label_hi": "वाहिद-जमा: किताब→कुतुब, शायर→शोअरा, ख़त→ख़ुतूत, हक़→हुक़ूक़, क़ौम→अक़्वाम, फ़र्ज़→फ़राइज़",
          "label_en": "Plurals: Kitaab->Kutub, Shayar->Sho-araa, Haq->Huqooq"
        },
        {
          "id": "urd11-b3b",
          "label_hi": "मुज़क्कर (दही, पानी, मोती, दरख़्त) · मोअन्नस (हवा, किताब, आवाज़, सुबह, शाम) · मुतज़ाद व मुतरादिफ़",
          "label_en": "Masculine (Dahi, Paani, Moti) vs Feminine (Hawa, Kitaab, Subah)"
        }
      ]
    },
    {
      "id": "urd11-b4",
      "label_hi": "4. साबिक़ा-लाहिक़ा और मुहावरे",
      "label_en": "4. Prefixes, Suffixes & Idioms",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd11-b4a",
          "label_hi": "साबिक़ा (पहले जुड़ने वाला: बे-अदब, ना-काम, ख़ुश-बू) · लाहिक़ा (बाद में जुड़ने वाला: ईमान-दार, अक़्ल-मंद)",
          "label_en": "Sabiqa (Prefix: Be-, Na-, Khush-) · Lahiqa (Suffix: -daar, -mand)"
        },
        {
          "id": "urd11-b4b",
          "label_hi": "मुहावरा: अंत में \"ना\" (आब-आब होना = शर्मिंदा होना, नौ दो ग्यारह होना = भाग जाना)",
          "label_en": "Idioms end in \"-na\": Aab-aab hona (ashamed), Nau do gyarah hona (flee)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd11-sec1",
    "order": 1,
    "heading_hi": "1. इस्म (اسم) के भेद और इस्म-ए-अलम की 5 क़िस्में (100% BSEB OMR खज़ाना)",
    "heading_en": "1. Types of Urdu Noun (Ism) & The 5 Subtypes of Alam",
    "analogy_hi": "उर्दू क़वायद का सबसे ज़्यादा नंबर देने वाला हिस्सा **इस्म (संज्ञा)** है! जैसे एक इंसान के अलग-अलग पहचान-पत्र होते हैं — सरकार से मिला सम्मान (**ख़िताब**), जनता से मिला प्यार भरा नाम (**लक़ब**), घर का नाम (**उर्फ़**), रिश्ते वाला नाम (**कुन्नियत**) और शायरी का नाम (**तख़ल्लुस**) — बस यही पाँचों मिलकर **इस्म-ए-अलम** बनाते हैं!",
    "analogy_en": "Think of **Ism-e-Alam’s** five subtypes as five ID badges a person can carry: State honor (**Khitaab**), public nickname (**Laqab**), home pet name (**Urf**), kinship name (**Kuniyat**), and poet’s pen name (**Takhallus**)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "इस्म-ए-अलम के 5 भेद + इस्म-ए-ज़र्फ़, आला व सौत (गारंटीड बोर्ड तालिका)",
      "title_en": "5 Subtypes of Alam + Zarf, Aala & Saut (Guaranteed Board Table)",
      "headers_hi": [
        "क़वायद पद (اردو)",
        "सटीक पहचान (परिभाषा)",
        "बोर्ड में पूछे जाने वाले उदाहरण"
      ],
      "headers_en": [
        "Grammar Term",
        "Clear Definition",
        "Top BSEB Exam Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "ख़िताब (خطاب)",
            "सरकार या हुकूमत द्वारा दिया गया सम्मान",
            "सर (सर सैयद), ख़ान बहादुर, पद्मश्री, भारत रत्न"
          ],
          "cells_en": [
            "Khitaab",
            "Official title awarded by government",
            "Sir, Khan Bahadur, Padma Shri, Bharat Ratna"
          ]
        },
        {
          "cells_hi": [
            "लक़ब (لقب)",
            "अवाम (जनता) द्वारा किसी ख़ूबी के कारण दिया नाम",
            "शेर-ए-बिहार, बुलबुल-ए-हिंद, ख़ुदा-ए-सुख़न, बापू"
          ],
          "cells_en": [
            "Laqab",
            "Honorific given by the public for a quality",
            "Sher-e-Bihar, Bulbul-e-Hind, Bapu"
          ]
        },
        {
          "cells_hi": [
            "उर्फ़ (عرف)",
            "असली नाम के अलावा प्यार या पुकार का घरेलू नाम",
            "छोटू, बब्लू, मुन्ना, कल्लू, शम्मू"
          ],
          "cells_en": [
            "Urf",
            "Affectionate pet or colloquial nickname",
            "Chhotu, Munna, Babloo"
          ]
        },
        {
          "cells_hi": [
            "कुन्नियत (کنیت)",
            "माता-पिता या संतान के रिश्ते से जुड़ा नाम",
            "इब्न-ए-मरियम, अबुल-क़ासिम, उम्मे-सल्मा"
          ],
          "cells_en": [
            "Kuniyat",
            "Name linked to parent or child (Ibn/Abu/Umm)",
            "Ibn-e-Maryam, Abul-Qasim, Umm-e-Salma"
          ]
        },
        {
          "cells_hi": [
            "तख़ल्लुस (تخلص)",
            "शायर द्वारा अपने शेर (मक्ता) में प्रयुक्त छोटा नाम",
            "ग़ालिब, शबनम, इक़बाल, फ़राज़, शाकिर"
          ],
          "cells_en": [
            "Takhallus",
            "Poet’s pen name used in Maqta",
            "Ghalib, Shabnam, Iqbal, Faraz"
          ]
        },
        {
          "cells_hi": [
            "इस्म-ए-ज़र्फ़ (ظرف)",
            "जगह (मकान) या समय (ज़मान) बताने वाला इस्म",
            "मकान: स्कूल, मस्जिद, बाग़ | ज़मान: सुबह, शाम, आज"
          ],
          "cells_en": [
            "Ism-e-Zarf",
            "Noun denoting place (Makan) or time (Zaman)",
            "Place: School, Masjid | Time: Subah, Shaam"
          ]
        },
        {
          "cells_hi": [
            "इस्म-ए-आला (آلہ)",
            "किसी औज़ार या हथियार का नाम",
            "क़लम, चाक़ू, तलवार, झाड़ू, आरी, कैंची"
          ],
          "cells_en": [
            "Ism-e-Aala",
            "Noun denoting a tool or instrument",
            "Qalam (pen), Chaqu (knife), Talwar, Kainchi"
          ]
        },
        {
          "cells_hi": [
            "इस्म-ए-सौत (صوت)",
            "किसी प्राणी या वस्तु की आवाज़",
            "टिक-टिक, काँव-काँव, म्याऊँ-म्याऊँ, छम-छम"
          ],
          "cells_en": [
            "Ism-e-Saut",
            "Onomatopoeic sound noun",
            "Tik-tik, Kaanw-kaanw, Chham-chham"
          ]
        }
      ]
    },
    "concept_md_hi": "### इस्म-ए-मुसग़्ग़र और इस्म-ए-मुकब्बर (छोटा बनाम बड़ा रूप)\n- **इस्म-ए-मुसग़्ग़र (اسمِ مصغر):** जिससे किसी चीज़ का छोटापन ज़ाहिर हो — जैसे **बाग़ीचा** (बाग़ से छोटा), **किताबचा** (छोटी किताब), **ढोलकी** (छोटा ढोल), **संदूक़चा** (छोटा संदूक)।\n- **इस्म-ए-मुकब्बर (اسمِ مکبر):** जिससे किसी चीज़ का बड़ापन ज़ाहिर हो — जैसे **शाहकार**, **शहसवार**, **बात → बतंगड़**, **राह → शाहराह**।",
    "concept_md_en": "### Diminutive (Musaghghar) vs. Augmentative (Mukabbar)\n- **Ism-e-Musaghghar (Smallness):** *Bagheecha* (small garden), *Kitabcha* (booklet), *Dholki* (small drum), *Sandookcha* (small box).\n- **Ism-e-Mukabbar (Largeness):** *Shahkaar* (masterpiece), *Shahraah* (grand highway), *Batangad*.",
    "exam_tip_hi": "OMR शॉर्टकट: शब्द के अंत में **\"चा / ची / की\"** दिखे (बाग़ीचा, किताबचा, ढोलकी) तो वह 100% **इस्म-ए-मुसग़्ग़र** है; औज़ार दिखे (क़लम, चाक़ू, झाड़ू) तो **इस्म-ए-आला**!",
    "exam_tip_en": "OMR shortcut: Endings *-cha / -ki* (*Bagheecha, Kitabcha*) = **Ism-e-Musaghghar**; any tool (*Qalam, Chaqu*) = **Ism-e-Aala**!",
    "glossary_terms": [
      {
        "term_hi": "इस्म-ए-मारिफ़ा (معرفہ)",
        "term_en": "Proper Noun",
        "pronunciation_hi": "इस्-मे-मा-रि-फ़ा",
        "definition_hi": "व्यक्तिवाचक संज्ञा — किसी विशेष व्यक्ति, स्थान या वस्तु का नाम (पटना, गंगा)।",
        "definition_en": "Proper noun (Patna, Ganga, Ghalib)."
      },
      {
        "term_hi": "इस्म-ए-नकिरा (نکرہ)",
        "term_en": "Common Noun",
        "pronunciation_hi": "इस्-मे-न-कि-रा",
        "definition_hi": "जातिवाचक संज्ञा — सामान्य नाम (शहर, नदी, लड़का, किताब)।",
        "definition_en": "Common noun (city, river, book)."
      }
    ],
    "quick_check": {
      "q_hi": "\"बाग़ीचा\" और \"क़लम\" व्याकरण की दृष्टि से इस्म के कौन-से भेद हैं?",
      "q_en": "Classify \"Bagheecha\" and \"Qalam\" under Urdu Ism subtypes.",
      "answer_hi": "बाग़ीचा = **इस्म-ए-मुसग़्ग़र** | क़लम = **इस्म-ए-आला**।",
      "answer_en": "Bagheecha = **Ism-e-Musaghghar** | Qalam = **Ism-e-Aala**."
    }
  },
  {
    "id": "urd11-sec2",
    "order": 2,
    "heading_hi": "2. ज़मीर (सर्वनाम), सिफ़त (विशेषण) और फ़ेल-ए-माज़ी के 6 भेद (100% गारंटीड)",
    "heading_en": "2. Zameer (Pronoun), Sifat (Adjective) & Six Past Tenses of Fe-l",
    "analogy_hi": "बिहार बोर्ड के हर साल के पेपर में **\"वह आया\", \"वह आया है\", \"वह आया था\", \"वह आता था\", \"वह आया होगा\", \"काश वह आता\"** — इनमें से कम से कम 3 सवाल फ़ेल-ए-माज़ी के 6 भेदों से पक्के आते हैं! नीचे की तालिका देखकर आप 1 सेकंड में सही भेद पहचान लेंगे।",
    "analogy_en": "BSEB asks at least 3 OMR questions every year on the **6 subtypes of Urdu Past Tense (Fe-l-e-Maazi)**. Learn the exact ending signals below to solve them in one second!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "फ़ेल-ए-माज़ी (भूतकाल) के 6 भेद — 1-सेकंड पहचान सूत्र",
      "title_en": "Six Subtypes of Urdu Past Tense (Maazi) — Instant Recognition Table",
      "headers_hi": [
        "माज़ी का भेद (اردو)",
        "पहचान चिह्न",
        "सटीक उदाहरण"
      ],
      "headers_en": [
        "Past Tense Type",
        "Ending Cue",
        "Clear Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. माज़ी मुतलक़ (ماضی مطلق)",
            "केवल सामान्य भूतकाल (न है, न था)",
            "अहमद आया। उसने ख़त लिखा।"
          ],
          "cells_en": [
            "Maazi Mutlaq (Simple Past)",
            "No auxiliary (no hai/tha)",
            "Ahmad aaya. Usne khat likha."
          ]
        },
        {
          "cells_hi": [
            "2. माज़ी क़रीब (ماضی قریب)",
            "अंत में \"है / हैं\" (अभी-अभी काम हुआ)",
            "अहमद आया है। उसने ख़त लिखा है।"
          ],
          "cells_en": [
            "Maazi Qareeb (Recent Past)",
            "Ends with \"hai / hain\"",
            "Ahmad aaya hai."
          ]
        },
        {
          "cells_hi": [
            "3. माज़ी बईद (ماضی بعید)",
            "अंत में \"था / थी / थे\" (बहुत पहले हुआ)",
            "अहमद आया था। उसने ख़त लिखा था।"
          ],
          "cells_en": [
            "Maazi Baeed (Distant Past)",
            "Ends with \"tha / thi / the\"",
            "Ahmad aaya tha."
          ]
        },
        {
          "cells_hi": [
            "4. माज़ी इस्तिमरारी / नातमाम",
            "\"ता था / रहा था\" (काम जारी था)",
            "अहमद आता था। वह पढ़ रहा था।"
          ],
          "cells_en": [
            "Maazi Istimrari (Imperfect)",
            "\"ta tha / raha tha\"",
            "Ahmad aata tha. Woh padh raha tha."
          ]
        },
        {
          "cells_hi": [
            "5. माज़ी शकिया / एहतिमाली",
            "अंत में \"होगा / होगी\" (संदेह/अनुमान)",
            "अहमद आया होगा। उसने पढ़ा होगा।"
          ],
          "cells_en": [
            "Maazi Shakkiya (Doubtful)",
            "Ends with \"hoga / hogi\"",
            "Ahmad aaya hoga."
          ]
        },
        {
          "cells_hi": [
            "6. माज़ी तमन्नाई / शर्तिया",
            "\"काश / अगर\" (इच्छा या शर्त)",
            "काश वह आता! अगर तुम पढ़ते तो पास होते।"
          ],
          "cells_en": [
            "Maazi Tamannai (Optative)",
            "Wish/condition (\"Kaash / Agar\")",
            "Kaash woh aata!"
          ]
        }
      ]
    },
    "concept_md_hi": "### ज़मीर, सिफ़त और फ़ेल के मुख्य भेद\n- **ज़मीर (ضمیر — Pronoun):** इस्म के बदले आने वाला शब्द (*मैं, हम, तू, तुम, वह, यह*)। ज़मीर-ए-शख़्सी के 3 रूप: **मुतकल्लिम** (मैं, हम — बोलने वाला), **हाज़िर** (तू, तुम — सुनने वाला), **ग़ायब** (वह, वे — जिसके बारे में बात हो)।\n- **सिफ़त (صفت — Adjective):** इस्म की ख़ूबी या ख़राबी बताने वाला शब्द (*काला घोड़ा, नेक लड़का, पाँच किताबें*)। जिसकी विशेषता बताई जाए उसे **मौसूफ़ (موصوف)** कहते हैं — *\"काला घोड़ा\"* में **काला = सिफ़त**, **घोड़ा = मौसूफ़**!\n- **फ़ेल-ए-लाज़िम बनाम फ़ेल-ए-मुतअद्दी:** जिस क्रिया में कर्म (मफ़ऊल) की ज़रूरत न हो = **लाज़िम** (*अहमद सोया*); जिसमें कर्म ज़रूरी हो = **मुतअद्दी** (*अहमद ने आम खाया*)।",
    "concept_md_en": "### Core Rules of Zameer, Sifat & Fe-l\n- **Zameer-e-Shakhsi:** *Mutakallim* (1st person: Main/Hum), *Haazir* (2nd: Tum/Aap), *Ghaayab* (3rd: Woh).\n- **Sifat & Mausoof:** In *\"Kaala ghoda\"*, **Kaala** = Sifat (adjective) and **Ghoda** = Mausoof (noun described).\n- **Fe-l-e-Laazim vs. Muta-addi:** Intransitive (*Ahmad soya*) vs. Transitive needing an object (*Ahmad ne aam khaya*).",
    "exam_tip_hi": "OMR गोल्ड ट्रिक: **\"आया है\" = माज़ी क़रीब**, **\"आया था\" = माज़ी बईद**, **\"आया होगा\" = माज़ी शकिया**, **\"आता था\" = माज़ी इस्तिमरारी**!",
    "exam_tip_en": "Instant OMR decoder: *hai* = Qareeb, *tha* = Baeed, *hoga* = Shakkiya, *ta tha / raha tha* = Istimrari!",
    "glossary_terms": [
      {
        "term_hi": "मौसूफ़ (موصوف)",
        "term_en": "Mausoof",
        "pronunciation_hi": "मौ-सूफ़",
        "definition_hi": "वह संज्ञा जिसकी विशेषता (सिफ़त) बताई जा रही हो।",
        "definition_en": "The noun qualified by an adjective (Sifat)."
      },
      {
        "term_hi": "मुतकल्लिम (متکلم)",
        "term_en": "First Person",
        "pronunciation_hi": "मु-त-क-ल्लिम",
        "definition_hi": "बात करने वाला सर्वनाम (मैं, हम)।",
        "definition_en": "First-person pronoun (I, we)."
      }
    ],
    "quick_check": {
      "q_hi": "\"वह गया था\" और \"उसने ख़त लिखा होगा\" — माज़ी के कौन-से भेद हैं?",
      "q_en": "Identify the Maazi subtypes of \"Woh gaya tha\" and \"Usne khat likha hoga\".",
      "answer_hi": "वह गया था = **माज़ी बईद** | उसने ख़त लिखा होगा = **माज़ी शकिया (एहतिमाली)**।",
      "answer_en": "Woh gaya tha = **Maazi Baeed** | Usne khat likha hoga = **Maazi Shakkiya**."
    }
  },
  {
    "id": "urd11-sec3",
    "order": 3,
    "heading_hi": "3. वाहिद-जमा, मुज़क्कर-मोअन्नस (तज़्कीर-ओ-तानीस), मुतज़ाद व मुतरादिफ़",
    "heading_en": "3. Singular-Plural, Gender Rules, Antonyms & Synonyms",
    "analogy_hi": "उर्दू व्याकरण में कई शब्द ऐसे हैं जिनका लिंग (जिंस) हिंदी-भाषी छात्रों को चौंका देता है — जैसे **\"दही खट्टा है\" (मुज़क्कर)** और **\"हवा चल रही है\" (मोअन्नस)**। नीचे की प्रामाणिक सूची बिहार बोर्ड के पिछले 10 वर्षों के सभी पसंदीदा शब्दों को समेटे हुए है!",
    "analogy_en": "Gender (*Tazkeer-o-Tanees*) and irregular Arabic plurals (*Jama Mukassar*) frequently trick students—for example, *Dahi* and *Paani* are masculine, while *Hawa* and *Awaaz* are feminine.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB के सर्वाधिक पूछे जाने वाले वाहिद-जमा, जिंस व मुतज़ाद",
      "title_en": "Highest-Yield BSEB Plurals, Gender & Antonyms",
      "headers_hi": [
        "वाहिद → जमा (واحد جمع)",
        "मुज़क्कर / मोअन्नस (تذکیر و تانیث)",
        "मुतज़ाद (विलोम / متضاد)"
      ],
      "headers_en": [
        "Singular -> Plural",
        "Masculine / Feminine",
        "Antonyms (Mutazad)"
      ],
      "rows": [
        {
          "cells_hi": [
            "किताब → कुतुब | ख़त → ख़ुतूत",
            "मुज़क्कर: दही, पानी, मोती, घी, अख़बार",
            "नूर × ज़ुल्मत | हयात × मौत"
          ],
          "cells_en": [
            "Kitaab->Kutub | Khat->Khutoot",
            "Masc: Dahi, Paani, Moti, Ghee",
            "Noor vs Zulmat | Hayat vs Maut"
          ]
        },
        {
          "cells_hi": [
            "शायर → शोअरा | शेर → अशआर",
            "मुज़क्कर: दरख़्त, कलम, आसमान, दिन",
            "क़दीम × जदीद | आज़ादी × ग़ुलामी"
          ],
          "cells_en": [
            "Shayar->Sho-araa | Sher->Ash-aar",
            "Masc: Darakht, Qalam, Din",
            "Qadeem vs Jadeed | Azaadi vs Ghulami"
          ]
        },
        {
          "cells_hi": [
            "हक़ → हुक़ूक़ | क़ौम → अक़्वाम",
            "मोअन्नस: हवा, किताब, आवाज़, सुबह, शाम",
            "आगाज़ × अंजाम | अमानत × ख़यानत"
          ],
          "cells_en": [
            "Haq->Huqooq | Qaum->Aqwaam",
            "Fem: Hawa, Kitaab, Awaaz, Subah",
            "Aaghaz vs Anjaam | Amanat vs Khayanat"
          ]
        },
        {
          "cells_hi": [
            "फ़र्ज़ → फ़राइज़ | वक़्त → औक़ात",
            "मोअन्नस: दवा, दुआ, नदी, रात, ज़मीन",
            "तुलू × ग़ुरूब | ख़ुश्क × तर"
          ],
          "cells_en": [
            "Farz->Faraaiz | Waqt->Auqaat",
            "Fem: Dawa, Dua, Nadi, Raat",
            "Tulu vs Ghuroob | Khushk vs Tar"
          ]
        },
        {
          "cells_hi": [
            "अमीर → उमरा | मर्ज़ → अमराज़",
            "मोअन्नस: अदालत, हुकूमत, मोहब्बत, इज़्ज़त",
            "ज़मीन × आसमान | वस्ल × हिज्र"
          ],
          "cells_en": [
            "Ameer->Umraa | Marz->Amraaz",
            "Fem: Adalat, Hukumat, Mohabbat",
            "Zameen vs Aasmaan | Wasl vs Hijr"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुतरादिफ़ (समानार्थी / مترادف) शब्द जो हर वर्ष पूछे जाते हैं\n- **चाँद:** क़मर, महताब | **सूरज:** शम्स, आफ़ताब | **जंगल:** वन, दश्त | **दोस्त:** रफ़ीक़, हमदम | **ख़ुशी:** मसर्रत, फ़रहत | **ग़म:** रंज, अलम | **घर:** मकान, आशियाना | **पहाड़:** कोह, जबल।\n- **जिंस पहचानने की ट्रिक:** किसी भी शब्द से छोटा-सा वाक्य बनाइए — *\"दही मीठा है\"* (मुज़क्कर), *\"सुबह हो गई\"* (मोअन्नस), *\"अख़बार छपा\"* (मुज़क्कर), *\"किताब फट गई\"* (मोअन्नस)!",
    "concept_md_en": "### High-Yield Synonyms (Mutaradif) & Gender Trick\n- **Synonyms:** Chaand = Qamar/Mahtaab; Suraj = Shams/Aftaab; Dost = Rafeeq; Khushi = Masarrat; Gham = Ranj/Alam; Pahaad = Koh.\n- **Gender Trick:** Test the word in a 3-word sentence (*Dahi meetha hai* = Masculine; *Subah ho gayi* = Feminine).",
    "exam_tip_hi": "**\"अमीर की जमा = उमरा\"**, **\"वक़्त की जमा = औक़ात\"**, **\"आग़ाज़ का मुतज़ाद = अंजाम\"**, और **\"तुलू का मुतज़ाद = ग़ुरूब\"** — चारों OMR के सुपरहिट प्रश्न हैं!",
    "exam_tip_en": "Superhit OMR items: *Ameer -> Umraa*, *Waqt -> Auqaat*, *Aaghaz vs Anjaam*, *Tulu vs Ghuroob*!",
    "glossary_terms": [
      {
        "term_hi": "तज़्कीर-ओ-तानीस",
        "term_en": "Gender (Masc/Fem)",
        "pronunciation_hi": "तज़्-की-रो-ता-नीस",
        "definition_hi": "पुल्लिंग (मुज़क्कर) और स्त्रीलिंग (मोअन्नस) का व्याकरणिक नियम।",
        "definition_en": "Grammatical gender classification in Urdu."
      },
      {
        "term_hi": "मुतरादिफ़ (مترادف)",
        "term_en": "Mutaradif",
        "pronunciation_hi": "मु-त-रा-दिफ़",
        "definition_hi": "समान अर्थ देने वाले पर्यायवाची शब्द (जैसे शम्स-आफ़ताब)।",
        "definition_en": "Synonyms sharing the same meaning."
      }
    ],
    "quick_check": {
      "q_hi": "\"आग़ाज़\" और \"तुलू\" के सही मुतज़ाद (विलोम) शब्द क्या हैं?",
      "q_en": "Give the exact Urdu antonyms of \"Aaghaz\" and \"Tulu\".",
      "answer_hi": "आग़ाज़ × **अंजाम (انجام)** | तुलू × **ग़ुरूब (غروب)**।",
      "answer_en": "Aaghaz vs **Anjaam** | Tulu vs **Ghuroob**."
    }
  },
  {
    "id": "urd11-sec4",
    "order": 4,
    "heading_hi": "4. साबिक़ा-लाहिक़ा (उपसर्ग-प्रत्यय) और प्रमुख उर्दू मुहावरे",
    "heading_en": "4. Sabiqa (Prefixes), Lahiqa (Suffixes) & High-Yield Urdu Idioms",
    "analogy_hi": "एक ट्रेन के इंजन को **साबिक़ा (उपसर्ग — आगे जुड़ने वाला)** समझिए और आख़िरी गार्ड के डिब्बे को **लाहिक़ा (प्रत्यय — पीछे जुड़ने वाला)**! जैसे *अदब* के आगे **बे-** लगा तो **बे-अदब** (साबिक़ा), और *ईमान* के पीछे **-दार** लगा तो **ईमान-दार** (लाहिक़ा)!",
    "analogy_en": "Picture a train: **Sabiqa (Prefix)** hooks onto the front (*Be-adab, Na-kaam*), while **Lahiqa (Suffix)** hooks onto the back (*Imaan-daar, Aql-mand*).",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "साबिक़ा (पहले) बनाम लाहिक़ा (बाद में) — 100% सटीक अंतर",
      "title_en": "Sabiqa (Prefix) vs. Lahiqa (Suffix) — Visual Rule",
      "caption_hi": "मूल शब्द के आगे जुड़े = साबिक़ा | मूल शब्द के पीछे जुड़े = लाहिक़ा",
      "caption_en": "Attached before root = Sabiqa | Attached after root = Lahiqa",
      "viewBox": "0 0 640 175",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 25,
          "width": 280,
          "height": 125,
          "rx": 12,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 56,
          "text_hi": "साबिक़ा (سابقہ — उपसर्ग)",
          "text_en": "Sabiqa (Prefix — Before)",
          "fill": "#0F766E",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 88,
          "text_hi": "बे + अदब = बेअदब | ना + काम = नाकाम",
          "text_en": "Be + adab | Na + kaam",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 160,
          "y": 116,
          "text_hi": "ख़ुश + बू = ख़ुशबू | बा + इज़्ज़त = बाइज़्ज़त",
          "text_en": "Khush + boo | Ba + izzat",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 340,
          "y": 25,
          "width": 280,
          "height": 125,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 56,
          "text_hi": "लाहिक़ा (لاحقہ — प्रत्यय)",
          "text_en": "Lahiqa (Suffix — After)",
          "fill": "#1E3A8A",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 88,
          "text_hi": "ईमान + दार = ईमानदार | अक़्ल + मंद = अक़्लमंद",
          "text_en": "Imaan + daar | Aql + mand",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 480,
          "y": 116,
          "text_hi": "ख़िदमत + गार | क़ुतुब + ख़ाना | बाग़ + बान",
          "text_en": "Khidmat-gaar | Kutub-khana",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### मुहावरा और कहावत (ज़रबुल-मसल) में अंतर\n- **मुहावरा (محاورہ):** इसके अंत में प्रायः मस्दर चिह्न **\"ना\"** होता है और यह अपने शाब्दिक अर्थ के बजाय विशेष लाक्षणिक अर्थ देता है — जैसे **आब-आब होना** (बहुत शर्मिंदा होना), **आँखों का तारा होना** (अत्यंत प्यारा होना), **नौ दो ग्यारह होना** (भाग जाना), **ईद का चाँद होना** (बहुत दिनों बाद दिखाई देना), **बाग़-बाग़ होना** (अत्यंत प्रसन्न होना)।\n- **ज़रबुल-मसल (कहावत / ضرب المثل):** एक पूर्ण वाक्य जो लोक-अनुभव से बना हो — जैसे *\"नाच न जाने आँगन टेढ़ा\"*, *\"ऊँची दुकान फीका पकवान\"*।",
    "concept_md_en": "### Muhavara (Idiom) vs. Zarb-ul-Masal (Proverb)\n- **Muhavara:** Ends in the infinitive **\"-na\"** and carries figurative meaning (*Aab-aab hona* = deeply ashamed; *Eid ka chaand hona* = rarely seen; *Bagh-bagh hona* = overjoyed).\n- **Zarb-ul-Masal:** Complete folk proverb standing as a full sentence (*Naach na jaane aangan tedha*).",
    "exam_tip_hi": "बोर्ड में **आब-आब होना (शर्मिंदा होना)** और **बाग़-बाग़ होना (बहुत ख़ुश होना)** लगभग हर साल पूछे जाते हैं!",
    "exam_tip_en": "Remember **Aab-aab hona = deeply ashamed** and **Bagh-bagh hona = overjoyed**!",
    "glossary_terms": [
      {
        "term_hi": "साबिक़ा (سابقہ)",
        "term_en": "Sabiqa (Prefix)",
        "pronunciation_hi": "सा-बि-क़ा",
        "definition_hi": "वह शब्दांश जो किसी शब्द के आरंभ में जुड़कर नया अर्थ बनाए।",
        "definition_en": "Prefix attached before a root word."
      },
      {
        "term_hi": "लाहिक़ा (لاحقہ)",
        "term_en": "Lahiqa (Suffix)",
        "pronunciation_hi": "ला-हि-क़ा",
        "definition_hi": "वह शब्दांश जो किसी शब्द के अंत में जुड़कर नया अर्थ बनाए।",
        "definition_en": "Suffix attached after a root word."
      }
    ],
    "quick_check": {
      "q_hi": "\"बेवफ़ा\" में साबिक़ा क्या है और \"ख़िदमतगार\" में लाहिक़ा क्या है?",
      "q_en": "Identify the Sabiqa in \"Be-wafa\" and the Lahiqa in \"Khidmat-gaar\".",
      "answer_hi": "बेवफ़ा में साबिक़ा = **बे (بے)** | ख़िदमतगार में लाहिक़ा = **गार (گار)**।",
      "answer_en": "Sabiqa = **Be-** | Lahiqa = **-gaar**."
    }
  },
  {
    "id": "urd11-sec5-translation",
    "order": 5,
    "heading_hi": "5. उर्दू क़वायद की प्रमुख शब्दावली व मुहावरों का उर्दू → सरल हिंदी अनुवाद",
    "heading_en": "5. Core Urdu Grammar Terms & Idioms — Bilingual Reference",
    "analogy_hi": "नीचे 8 सबसे महत्वपूर्ण उर्दू मुहावरों और क़वायद वाक्यों का मूल उर्दू रूप, सरल हिंदी अर्थ और शुद्ध वाक्य-प्रयोग दिया गया है।",
    "analogy_en": "Review these top 8 Urdu idioms with literal forms, meanings, and exam-ready sentences.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बोर्ड के 8 सुपरहिट उर्दू मुहावरे — अर्थ एवं वाक्य प्रयोग",
      "title_en": "Top 8 BSEB Urdu Idioms — Meaning & Usage",
      "caption_hi": "वाक्य-प्रयोग (जुमलों में इस्तेमाल) के लिए प्रामाणिक बैंक",
      "caption_en": "Authentic Urdu idioms for OMR and sentence-construction questions",
      "headers_hi": [
        "मुहावरा (اردو)",
        "सरल हिंदी अर्थ",
        "शुद्ध वाक्य प्रयोग"
      ],
      "headers_en": [
        "Urdu Idiom",
        "Clear Meaning",
        "Model Usage"
      ],
      "rows": [
        {
          "cells_hi": [
            "آب آب ہونا (आब-आब होना)",
            "बहुत अधिक शर्मिंदा होना",
            "चोरी पकड़े जाने पर वह सबके सामने आब-आब हो गया।"
          ],
          "cells_en": [
            "Aab-aab hona",
            "To feel deeply ashamed",
            "Caught lying, he felt utterly ashamed before all."
          ]
        },
        {
          "cells_hi": [
            "باغ باغ ہونا (बाग़-बाग़ होना)",
            "अत्यंत प्रसन्न / ख़ुश होना",
            "परीक्षा में प्रथम आने की ख़बर सुनकर माँ का दिल बाग़-बाग़ हो गया।"
          ],
          "cells_en": [
            "Bagh-bagh hona",
            "To be overjoyed",
            "Mother’s heart blossomed with joy at the first-division result."
          ]
        },
        {
          "cells_hi": [
            "عید کا چاند ہونا (ईद का चाँद होना)",
            "बहुत दिनों बाद दिखाई देना",
            "अरे दोस्त! तुम तो बिल्कुल ईद का चाँद हो गए हो।"
          ],
          "cells_en": [
            "Eid ka chaand hona",
            "To be seen after ages",
            "My friend, you have become as rare as the Eid moon!"
          ]
        },
        {
          "cells_hi": [
            "نو دو گیارہ ہونا (नौ दो ग्यारह होना)",
            "तुरंत भाग जाना",
            "पुलिस को देखते ही चोर नौ दो ग्यारह हो गया।"
          ],
          "cells_en": [
            "Nau do gyarah hona",
            "To flee instantly",
            "Seeing the police, the thief fled immediately."
          ]
        },
        {
          "cells_hi": [
            "آنکھوں کا تارا ہونا (आँखों का तारा)",
            "अत्यंत प्रिय / दुलारा होना",
            "आज्ञाकारी संतान अपने माता-पिता की आँखों का तारा होती है।"
          ],
          "cells_en": [
            "Aankhon ka taara",
            "Apple of one’s eye",
            "An obedient child is the apple of their parents’ eyes."
          ]
        },
        {
          "cells_hi": [
            "پاپڑ بیلنا (पापड़ बेलना)",
            "बहुत अधिक कष्ट व मेहनत उठाना",
            "सफलता पाने के लिए कई पापड़ बेलने पड़ते हैं।"
          ],
          "cells_en": [
            "Paapad belna",
            "To endure great toil",
            "One must work through many hardships to earn success."
          ]
        }
      ]
    },
    "concept_md_hi": "### इल्म-ए-क़वायद के 5 मुख्य विभाग (बोर्ड में हर साल पूछा जाता है)\n1. **इल्म-ए-हिज्जा (علمِ ہجا):** अक्षरों (हुरूफ़) और वर्तनी (इमला) का अध्ययन।\n2. **इल्म-ए-सर्फ़ (علمِ صرف):** शब्दों की बनावट, रूप-परिवर्तन (वाहिद-जमा, मुज़क्कर-मोअन्नस) का अध्ययन।\n3. **इल्म-ए-नह्व (علمِ نحو):** वाक्यों (जुमलों) की संरचना और व्याकरणिक क्रम का अध्ययन।\n4. **इल्म-ए-बलाग़त:** भाषा के सौंदर्य और अलंकारों का अध्ययन।\n5. **इल्म-ए-उरूज़ (علمِ عروض):** शेर-ओ-शायरी के छंद (बहर व वज़्न) का अध्ययन।",
    "concept_md_en": "### Five Classical Branches of Urdu Grammar (Ilm-e-Qawaid)\n1. **Ilm-e-Hijja:** Letters and orthography.\n2. **Ilm-e-Sarf:** Word formation and morphology.\n3. **Ilm-e-Nahw:** Sentence syntax.\n4. **Ilm-e-Balaghat:** Rhetoric and literary figures.\n5. **Ilm-e-Urooz:** Poetic meter and prosody.",
    "exam_tip_hi": "BSEB का सबसे प्रसिद्ध व्याकरण प्रश्न: **\"उर्दू क़वायद को कितने हिस्सों में बाँटा गया है?\"** — **5 हिस्सों में**; और **\"शेर-ओ-शायरी के वज़्न किस इल्म में पढ़े जाते हैं?\"** — **इल्म-ए-उरूज़**!",
    "exam_tip_en": "Classic BSEB MCQs: Urdu Qawaid has **5 branches**; poetic meter is studied under **Ilm-e-Urooz**!",
    "glossary_terms": [
      {
        "term_hi": "इल्म-ए-उरूज़ (علمِ عروض)",
        "term_en": "Ilm-e-Urooz",
        "pronunciation_hi": "इल्-मे-उ-रूज़",
        "definition_hi": "शायरी के छंद, बहर और वज़्न का शास्त्र।",
        "definition_en": "Science of Urdu poetic meter and prosody."
      },
      {
        "term_hi": "इल्म-ए-नह्व (علمِ نحو)",
        "term_en": "Ilm-e-Nahw",
        "pronunciation_hi": "इल्-मे-नह्-व",
        "definition_hi": "वाक्य-रचना (Syntax) का विज्ञान।",
        "definition_en": "Science of sentence structure (syntax)."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू क़वायद के किस हिस्से में शेर-ओ-शायरी के बहर व वज़्न का अध्ययन होता है?",
      "q_en": "Which branch of Urdu Qawaid deals with poetic meter and prosody?",
      "answer_hi": "**इल्म-ए-उरूज़ (علمِ عروض)**।",
      "answer_en": "**Ilm-e-Urooz**."
    }
  },
  {
    "id": "urd11-sec6-exercises",
    "order": 6,
    "heading_hi": "6. उर्दू क़वायद अभ्यास प्रश्नोत्तर एवं BSEB PYQs मास्टर बैंक",
    "heading_en": "6. Complete Urdu Qawaid Exercises & BSEB Past-Year Q&A Bank",
    "analogy_hi": "नीचे बिहार बोर्ड कक्षा 10 की पिछले वर्षों की परीक्षाओं में बार-बार आए सभी प्रमुख क़वायद सवालों के सटीक हल दिए गए हैं।",
    "analogy_en": "Master the most frequently repeated BSEB Class 10 Urdu grammar exercises below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 उर्दू क़वायद — 10 सुपरहिट अभ्यास प्रश्नोत्तर",
      "title_en": "BSEB Class 10 Urdu Grammar — 10 Superhit Exercise Q&As",
      "caption_hi": "OMR एवं 2-अंकीय व्याकरण प्रश्नों के प्रामाणिक हल",
      "caption_en": "Verified solutions for repeated board grammar items",
      "headers_hi": [
        "वर्ग",
        "बोर्ड प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Topic",
        "Board Question",
        "Accurate Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "इस्म-ए-अलम",
            "\"शेर-ए-बिहार\" और \"पद्मश्री\" इस्म की कौन-सी क़िस्में हैं?",
            "शेर-ए-बिहार = लक़ब (जनता द्वारा); पद्मश्री = ख़िताब (सरकार द्वारा)।"
          ],
          "cells_en": [
            "Alam",
            "Classify Sher-e-Bihar and Padma Shri.",
            "Sher-e-Bihar = Laqab; Padma Shri = Khitaab."
          ]
        },
        {
          "cells_hi": [
            "इस्म-ए-आला/ज़र्फ़",
            "\"स्कूल\" और \"चाक़ू\" किस प्रकार के इस्म हैं?",
            "स्कूल = इस्म-ए-ज़र्फ़ (मकान); चाक़ू = इस्म-ए-आला (औज़ार)।"
          ],
          "cells_en": [
            "Zarf / Aala",
            "Classify School and Chaqu.",
            "School = Ism-e-Zarf (place); Chaqu = Ism-e-Aala (tool)."
          ]
        },
        {
          "cells_hi": [
            "माज़ी भेद",
            "\"अहमद आया है\" और \"अहमद आता था\" कौन-से काल हैं?",
            "आया है = माज़ी क़रीब; आता था = माज़ी इस्तिमरारी।"
          ],
          "cells_en": [
            "Past Tense",
            "Identify tenses of \"aaya hai\" and \"aata tha\".",
            "aaya hai = Maazi Qareeb; aata tha = Maazi Istimrari."
          ]
        },
        {
          "cells_hi": [
            "वाहिद-जमा",
            "किताब, फ़र्ज़, क़ौम और अमीर की जमा लिखें।",
            "कुतुब, फ़राइज़, अक़्वाम, उमरा।"
          ],
          "cells_en": [
            "Plurals",
            "Plurals of Kitaab, Farz, Qaum, Ameer?",
            "Kutub, Faraaiz, Aqwaam, Umraa."
          ]
        },
        {
          "cells_hi": [
            "तज़्कीर-ओ-तानीस",
            "\"दही\", \"पानी\", \"हवा\" और \"किताब\" का लिंग बताएँ।",
            "दही व पानी = मुज़क्कर; हवा व किताब = मोअन्नस।"
          ],
          "cells_en": [
            "Gender",
            "Gender of Dahi, Paani, Hawa, Kitaab?",
            "Dahi & Paani = Masculine; Hawa & Kitaab = Feminine."
          ]
        },
        {
          "cells_hi": [
            "साबिक़ा-लाहिक़ा",
            "\"नाकाम\" और \"अक़्लमंद\" में साबिक़ा व लाहिक़ा अलग करें।",
            "नाकाम में \"ना\" = साबिक़ा; अक़्लमंद में \"मंद\" = लाहिक़ा।"
          ],
          "cells_en": [
            "Affixes",
            "Identify Sabiqa/Lahiqa in Nakaam & Aqlmand.",
            "Na- = Sabiqa; -mand = Lahiqa."
          ]
        },
        {
          "cells_hi": [
            "मुहावरा",
            "\"आब-आब होना\" का सही अर्थ क्या है?",
            "बहुत अधिक शर्मिंदा होना।"
          ],
          "cells_en": [
            "Idiom",
            "Meaning of \"Aab-aab hona\"?",
            "To feel deeply ashamed."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय व्याकरण परिभाषाएँ (हर साल पूछी जाती हैं)\n1. **प्रश्न (2M):** *इस्म-ए-मारिफ़ा और इस्म-ए-नकिरा में उदाहरण सहित अंतर लिखें।*\n   - **उत्तर:** **इस्म-ए-मारिफ़ा (व्यक्तिवाचक)** किसी ख़ास व्यक्ति, स्थान या वस्तु के नाम को कहते हैं (जैसे *पटना, गंगा, ग़ालिब*)। **इस्म-ए-नकिरा (जातिवाचक)** किसी आम चीज़ या वर्ग के नाम को कहते हैं (जैसे *शहर, नदी, शायर*)।\n2. **प्रश्न (2M):** *ख़िताब और लक़ब में क्या फ़र्क़ है?*\n   - **उत्तर:** **ख़िताब** वह सम्मानजनक उपाधि है जो किसी सरकार या हुकूमत की तरफ़ से दी जाए (जैसे *सर, पद्मश्री, भारत रत्न*)। **लक़ब** वह उपनाम है जो जनता (अवाम) किसी की ख़ूबी से प्रभावित होकर प्यार से देती है (जैसे *शेर-ए-बिहार, बापू*)।",
    "concept_md_en": "### Essential 2-Mark Grammar Definitions\n1. **Q (2M):** *Differentiate Ism-e-Marifa and Ism-e-Nakira with examples.*\n   - **Ans:** **Ism-e-Marifa** names a specific person, place, or thing (*Patna, Ganga, Ghalib*); **Ism-e-Nakira** names a general class (*city, river, poet*).\n2. **Q (2M):** *Differentiate Khitaab and Laqab.*\n   - **Ans:** **Khitaab** is awarded officially by a government (*Sir, Bharat Ratna*); **Laqab** is bestowed affectionately by the public for a distinct quality (*Sher-e-Bihar, Bapu*).",
    "exam_tip_hi": "ध्यान दें: **इस्म-ए-सौत** (टिक-टिक, काँव-काँव) और **इस्म-ए-आला** (क़लम, तलवार, झाड़ू) के एक-एक सवाल हर साल OMR में लगभग तय होते हैं!",
    "exam_tip_en": "Count on at least one OMR question each year on **Ism-e-Saut** (sounds) and **Ism-e-Aala** (tools)!",
    "glossary_terms": [
      {
        "term_hi": "क़वायद (قواعد)",
        "term_en": "Qawaid",
        "pronunciation_hi": "क़-वा-यद",
        "definition_hi": "व्याकरण के नियम (\"क़ायदा\" का बहुवचन)।",
        "definition_en": "Grammar rules (plural of Qaida)."
      },
      {
        "term_hi": "इमला (املا)",
        "term_en": "Imla",
        "pronunciation_hi": "इम्-ला",
        "definition_hi": "शुद्ध वर्तनी (अक्षरों की सही लिखावट)।",
        "definition_en": "Accurate spelling / orthography."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू शब्द \"क़ायदा (قاعدہ)\" की जमा (बहुवचन) क्या होती है?",
      "q_en": "What is the Urdu plural of \"Qaida\" (rule)?",
      "answer_hi": "**क़वायद (قواعد)**।",
      "answer_en": "**Qawaid**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "क़वायद के 5 भाग",
      "fact_hi": "इल्म-ए-हिज्जा, इल्म-ए-सर्फ़, इल्म-ए-नह्व, इल्म-ए-बलाग़त, इल्म-ए-उरूज़ (शायरी का वज़्न)।",
      "fact_en": "5 branches: Hijja, Sarf, Nahw, Balaghat, Urooz."
    },
    {
      "tag": "अलम के 5 भेद",
      "fact_hi": "ख़िताब (सरकार), लक़ब (अवाम), उर्फ़ (घरेलू), कुन्नियत (रिश्ता), तख़ल्लुस (शायर का उपनाम)।",
      "fact_en": "Alam: Khitaab, Laqab, Urf, Kuniyat, Takhallus."
    },
    {
      "tag": "माज़ी के 6 भेद",
      "fact_hi": "मुतलक़ (आया), क़रीब (आया है), बईद (आया था), इस्तिमरारी (आता था), शकिया (आया होगा), तमन्नाई (काश आता)।",
      "fact_en": "6 Maazi tenses: Mutlaq, Qareeb, Baeed, Istimrari, Shakkiya, Tamannai."
    },
    {
      "tag": "सुपरहिट जमा व जिंस",
      "fact_hi": "किताब→कुतुब, अमीर→उमरा, वक़्त→औक़ात, फ़र्ज़→फ़राइज़ | मुज़क्कर: दही, पानी, मोती | मोअन्नस: हवा, सुबह, आवाज़।",
      "fact_en": "Kutub, Umraa, Auqaat, Faraaiz | Masc: Dahi, Paani | Fem: Hawa, Subah."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"दही\" या \"पानी\" को मोअन्नस (स्त्रीलिंग) चुन लेना।",
      "mistake_en": "Marking \"Dahi\" or \"Paani\" as feminine.",
      "fix_hi": "उर्दू-हिंदी दोनों में **दही, पानी, घी और मोती** सदैव **मुज़क्कर (पुल्लिंग)** हैं!",
      "fix_en": "**Dahi, Paani, Ghee, and Moti** are always **Masculine (Muzakkar)**."
    },
    {
      "mistake_hi": "ख़िताब और लक़ब को एक-दूसरे की जगह चुन लेना।",
      "mistake_en": "Confusing Khitaab with Laqab.",
      "fix_hi": "सरकार दे = **ख़िताब** (*पद्मश्री, सर*); जनता प्यार से दे = **लक़ब** (*शेर-ए-बिहार, बापू*)।",
      "fix_en": "Government award = **Khitaab**; public honorific = **Laqab**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "इस्म-ए-अलम के 5 भेद, ज़र्फ़, आला व सौत",
      "topic_en": "Ism Subtypes (Alam, Zarf, Aala, Saut)",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 6
    },
    {
      "topic_hi": "माज़ी के 6 भेद, वाहिद-जमा व साबिक़ा-लाहिक़ा",
      "topic_en": "Maazi Tenses, Plurals & Affixes",
      "years": [
        "2020",
        "2023",
        "2024"
      ],
      "expected_marks": 6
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
  'bseb-10-mil-ur-ch11',
  3,
  'छात्र इस्म के सभी भेद, फ़ेल-ए-माज़ी के 6 काल, वाहिद-जमा, जिंस, मुतज़ाद, साबिक़ा-लाहिक़ा और मुहावरों के नियमों को समझकर BSEB OMR में 95%+ सटीकता हासिल करेंगे।',
  'Students will master Urdu nouns, 6 past tenses, plurals, gender, affixes, and idioms for 95%+ OMR accuracy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "इस्म के भेद (मारिफ़ा-नकिरा, अलम के 5 रूप, ज़र्फ़, आला, सौत)",
    "phase_en": "Noun Taxonomy & Alam’s 5 Subtypes",
    "teacher_action_hi": "ब्लैकबोर्ड पर 5 पहचान-पत्र बनाकर ख़िताब, लक़ब, उर्फ़, कुन्नियत और तख़ल्लुस समझाएँ। कक्षा की वस्तुओं (क़लम = आला, स्कूल = ज़र्फ़) से तुरंत अभ्यास कराएँ।",
    "teacher_action_en": "Use the 5-badge analogy for Alam and classify real classroom objects into Aala, Zarf, and Marifa/Nakira.",
    "student_check_hi": "\"इब्न-ए-मरियम\", \"बाग़ीचा\" और \"टिक-टिक\" के भेद 3 छात्रों से पूछें।",
    "student_check_en": "Cold-call 3 students to classify Ibn-e-Maryam, Bagheecha, and Tik-tik."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "फ़ेल-ए-माज़ी के 6 भेद, ज़मीर और सिफ़त-मौसूफ़",
    "phase_en": "Six Past Tenses & Adjective-Noun Pairing",
    "teacher_action_hi": "एक ही वाक्य (\"अहमद आया\") को 6 रूपों में बदलकर ब्लैकबोर्ड पर दिखाएँ और अंत के चिह्न (है, था, ता था, होगा, काश) पर गोला लगाएँ।",
    "teacher_action_en": "Transform one base sentence across all 6 Maazi forms, circling each ending marker.",
    "student_check_hi": "छात्रों को \"उसने किताब पढ़ी\" के सभी 6 माज़ी रूप कॉपी में लिखवाएँ।",
    "student_check_en": "Have students conjugate \"Usne kitab padhi\" into all 6 Maazi subtypes."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वाहिद-जमा, जिंस, साबिक़ा-लाहिक़ा व मुहावरे ड्रिल",
    "phase_en": "Plurals, Gender, Affixes & Idioms Relay",
    "teacher_action_hi": "ट्रेन के इंजन (साबिक़ा) व अंतिम डिब्बे (लाहिक़ा) का चित्र बनाकर शब्द-निर्माण कराएँ तथा 15 उच्च-आवृत्ति OMR प्रश्नों की त्वरित ड्रिल लें।",
    "teacher_action_en": "Teach Sabiqa/Lahiqa using the train diagram and run a 15-item rapid-fire OMR drill.",
    "student_check_hi": "दही, पानी, हवा, किताब का वाक्य बनाकर लिंग जाँचें।",
    "student_check_en": "Verify gender mastery via short spoken sentences."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड क़वायद सुपर-बॉक्स (اردو قواعد)",
    "heading_en": "Blackboard Urdu Qawaid Cheat-Sheet",
    "points_hi": [
      "अलम (5): ख़िताब (सरकार), लक़ब (अवाम), उर्फ़ (छोटू), कुन्नियत (इब्न/अबू), तख़ल्लुस (ग़ालिब)",
      "ज़र्फ़ = जगह/वक़्त (स्कूल, सुबह) | आला = औज़ार (क़लम, चाक़ू) | सौत = आवाज़ (टिक-टिक) | मुसग़्ग़र = छोटा (बाग़ीचा)",
      "माज़ी (6): आया (मुतलक़), आया है (क़रीब), आया था (बईद), आता था (इस्तिमरारी), आया होगा (शकिया), काश आता (तमन्नाई)",
      "साबिक़ा (आगे: बे, ना, ख़ुश) | लाहिक़ा (पीछे: दार, मंद, गार) | क़वायद के 5 हिस्से (उरूज़ = शायरी वज़्न)"
    ],
    "points_en": [
      "Alam (5): Khitaab, Laqab, Urf, Kuniyat, Takhallus",
      "Zarf (Place/Time) | Aala (Tool) | Saut (Sound) | Musaghghar (Small)",
      "Maazi (6): Mutlaq, Qareeb (hai), Baeed (tha), Istimrari (ta tha), Shakkiya (hoga), Tamannai",
      "Sabiqa (Prefix) vs Lahiqa (Suffix) | 5 branches of Qawaid (Urooz = prosody)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "1-सेकंड माज़ी पहचान रिले (5 मिनट)",
    "title_en": "1-Second Maazi Tense Relay (5 Min)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalkboard only",
    "steps_hi": "शिक्षक कोई भी भूतकाल वाक्य बोलें (जैसे \"बारिश हुई होगी\" या \"वह स्कूल जाता था\") और छात्र बिना रुके सही माज़ी भेद का नाम पुकारें।",
    "steps_en": "Teacher calls out past-tense Urdu sentences; students instantly call out the exact Maazi subtype."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "इस्म-ए-अलम के पाँचों भेदों के 2-2 उदाहरण और 10 वाहिद-जमा कॉपी में लिखें।",
    "task_en": "Write 2 examples each for Alam’s 5 subtypes plus 10 Wahid-Jama pairs."
  },
  {
    "level": "BOARD",
    "task_hi": "किसी एक क्रिया के माज़ी के सभी 6 रूप लिखें तथा 6 मुहावरों का वाक्यों में प्रयोग करें।",
    "task_en": "Conjugate one verb across all 6 Maazi forms and use 6 idioms in sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "5 साबिक़ा (बे, ना, ख़ुश, बा, हम) और 5 लाहिक़ा (दार, मंद, गार, ख़ाना, बान) से 2-2 नए उर्दू शब्द बनाएँ।",
    "task_en": "Form 2 words each from 5 Sabiqa prefixes and 5 Lahiqa suffixes."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "\"आया है\" में \"है\" देखकर छात्र इसे फ़ेल-ए-हाल (वर्तमान काल) चुन लेते हैं।",
    "misconception_en": "Mistaking \"aaya hai\" for Present Tense because it ends in \"hai\".",
    "correction_hi": "स्पष्ट करें कि काम *हो चुका* है (आया + है) — इसलिए यह **माज़ी क़रीब** है; वर्तमान काल *\"आता है / आ रहा है\"* होता है!",
    "correction_en": "Clarify that the action is already completed (*aaya hai* = **Maazi Qareeb**); present tense uses *aata hai / aa raha hai*."
  },
  {
    "misconception_hi": "मुहावरे और ज़रबुल-मसल को एक ही मान लेना।",
    "misconception_en": "Treating idioms and proverbs identically.",
    "correction_hi": "मुहावरे के अंत में **\"ना\"** होता है और वह वाक्य का अंश है, जबकि ज़रबुल-मसल एक स्वतंत्र पूर्ण कहावत वाक्य है।",
    "correction_en": "Muhavara ends in \"-na\" and functions inside a clause; Zarb-ul-Masal is a complete standalone proverb."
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
    '10000013-0011-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'इस्म-ए-अलम फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'इस्म-ए-अलम के पाँचों भेद उदाहरण सहित याद करें।',
    'Recall all 5 subtypes of Ism-e-Alam with examples.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "خطاب · لقب · عرف · کنیت · تخلص — पाँचों का अंतर व 1-1 उदाहरण बताएँ।",
  "front_en": "Khitaab · Laqab · Urf · Kuniyat · Takhallus — Define with 1 example each.",
  "back_hi": "ख़िताब (सरकार: पद्मश्री, सर) · लक़ब (अवाम: शेर-ए-बिहार) · उर्फ़ (घरेलू: छोटू) · कुन्नियत (रिश्ता: इब्न-ए-मरियम) · तख़ल्लुस (शायर: ग़ालिब)।",
  "back_en": "Khitaab (State: Sir) · Laqab (Public: Sher-e-Bihar) · Urf (Pet: Chhotu) · Kuniyat (Kinship: Ibn-e-Maryam) · Takhallus (Pen name: Ghalib).",
  "pronunciation_hi": "ख़ि-ताब · ल-क़ब · उर्फ़ · कु-न्नि-यत · त-ख़-ल्लुस",
  "mnemonic_hi": "सरकार→ख़िताब, जनता→लक़ब, घर→उर्फ़, रिश्ता→कुन्नियत, शायरी→तख़ल्लुस!",
  "mnemonic_en": "State->Khitaab, Public->Laqab, Home->Urf, Kinship->Kuniyat, Poetry->Takhallus!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'फ़ेल-ए-माज़ी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'फ़ेल-ए-माज़ी के छहों भेदों की 1-सेकंड पहचान याद करें।',
    'Review the 6 subtypes of Urdu Past Tense (Maazi).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आया · आया है · आया था · आता था · आया होगा · काश आता — माज़ी के 6 नाम बताएँ।",
  "front_en": "Name the 6 Maazi subtypes corresponding to each form.",
  "back_hi": "आया = मुतलक़ · आया है = क़रीब · आया था = बईद · आता था = इस्तिमरारी · आया होगा = शकिया · काश आता = तमन्नाई।",
  "back_en": "Mutlaq · Qareeb · Baeed · Istimrari · Shakkiya · Tamannai.",
  "pronunciation_hi": "मुत्-लक़ · क़-रीब · ब-ईद · इस्-तिम्-रा-री · श-कि-या · त-म-न्ना-ई",
  "mnemonic_hi": "है=क़रीब, था=बईद, ता था=इस्तिमरारी, होगा=शकिया, काश=तमन्नाई!",
  "mnemonic_en": "hai=Qareeb, tha=Baeed, ta tha=Istimrari, hoga=Shakkiya, kaash=Tamannai!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'क़वायद भेद मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के उदाहरणों को स्तंभ B के सही क़वायद भेद से मिलाएँ:',
    'Match each Urdu example in Column A with its exact grammar category in Column B:',
    NULL, NULL,
    'औज़ार, जगह, छोटापन और आवाज़ पहचानें।', 'Identify tool, place, diminutive, and sound.',
    'चाक़ू = इस्म-ए-आला, मस्जिद = इस्म-ए-ज़र्फ़, बाग़ीचा = इस्म-ए-मुसग़्ग़र, टिक-टिक = इस्म-ए-सौत।', 'All four words match their exact Ism categories.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "उदाहरण को सही इस्म भेद से मिलाएँ",
  "instruction_en": "Match Urdu examples to their Ism categories",
  "pairs": [
    {
      "id": "u11-m1",
      "left_hi": "चाक़ू / क़लम (چاقو)",
      "left_en": "Chaqu / Qalam",
      "right_hi": "इस्म-ए-आला (औज़ार)",
      "right_en": "Ism-e-Aala (Tool)"
    },
    {
      "id": "u11-m2",
      "left_hi": "स्कूल / बाग़ (اسکول)",
      "left_en": "School / Bagh",
      "right_hi": "इस्म-ए-ज़र्फ़ (स्थान)",
      "right_en": "Ism-e-Zarf (Place)"
    },
    {
      "id": "u11-m3",
      "left_hi": "बाग़ीचा / किताबचा",
      "left_en": "Bagheecha / Kitabcha",
      "right_hi": "इस्म-ए-मुसग़्ग़र (छोटा)",
      "right_en": "Ism-e-Musaghghar (Small)"
    },
    {
      "id": "u11-m4",
      "left_hi": "टिक-टिक / काँव-काँव",
      "left_en": "Tik-tik / Kaanw-kaanw",
      "right_hi": "इस्म-ए-सौत (आवाज़)",
      "right_en": "Ism-e-Saut (Sound)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही व्याकरण वाक्य सजाएँ: "इस्म के बदले आने वाले लफ़्ज़ को ज़मीर कहते हैं"',
    'Assemble the exact definition of Zameer (Pronoun):',
    NULL, NULL,
    '"इस्म के बदले" से शुरू करें और "ज़मीर कहते हैं" अंत में रखें।', 'Start with "इस्म के बदले" and finish with "ज़मीर कहते हैं".',
    'सही वाक्य: "इस्म के बदले आने वाले लफ़्ज़ को ज़मीर कहते हैं"।', 'Correct sentence: "इस्म के बदले आने वाले लफ़्ज़ को ज़मीर कहते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "ज़मीर की शुद्ध परिभाषा सजाएँ",
  "prompt_en": "Build the exact definition of Zameer",
  "grammar_formula": "इस्म के बदले + आने वाले लफ़्ज़ को + ज़मीर कहते हैं",
  "tokens": [
    "इस्म",
    "के",
    "बदले",
    "आने",
    "वाले",
    "लफ़्ज़",
    "को",
    "ज़मीर",
    "कहते",
    "हैं"
  ],
  "distractors": [
    "फ़ेल",
    "ख़िताब"
  ],
  "correct_sentence": "इस्म के बदले आने वाले लफ़्ज़ को ज़मीर कहते हैं",
  "pronunciation_hi": "इस्म के ब-द-ले आ-ने वा-ले लफ़्ज़ को ज़-मीर कह-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "शेर-ओ-शायरी के वज़्न इल्म-ए-उरूज़ में पढ़े जाते हैं"',
    'Assemble the sentence on Ilm-e-Urooz:',
    NULL, NULL,
    '"शेर-ओ-शायरी के वज़्न" से शुरू करें।', 'Start with "शेर-ओ-शायरी के वज़्न" and end with "पढ़े जाते हैं".',
    'सही वाक्य: "शेर-ओ-शायरी के वज़्न इल्म-ए-उरूज़ में पढ़े जाते हैं"।', 'Correct sentence: "शेर-ओ-शायरी के वज़्न इल्म-ए-उरूज़ में पढ़े जाते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "इल्म-ए-उरूज़ पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the sentence defining Ilm-e-Urooz",
  "grammar_formula": "विषय (शेर-ओ-शायरी के वज़्न) + इल्म-ए-उरूज़ में + पढ़े जाते हैं",
  "tokens": [
    "शेर-ओ-शायरी",
    "के",
    "वज़्न",
    "इल्म-ए-उरूज़",
    "में",
    "पढ़े",
    "जाते",
    "हैं"
  ],
  "distractors": [
    "इल्म-ए-हिज्जा",
    "कहानी"
  ],
  "correct_sentence": "शेर-ओ-शायरी के वज़्न इल्म-ए-उरूज़ में पढ़े जाते हैं",
  "pronunciation_hi": "शे-रो-शा-य-री के वज़्न इल्-मे-उ-रूज़ में प-ढ़े जा-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'संदर्भ प्रयोगशाला (क़वायद)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रश्न "ख़िताब और लक़ब में उदाहरण सहित अंतर स्पष्ट करें" का सर्वोत्तम 2-अंकीय उत्तर चुनें:',
    'Pick the best BSEB 2-mark answer differentiating Khitaab and Laqab:',
    NULL, NULL,
    'सरकार/हुकूमत (ख़िताब) बनाम जनता/अवाम (लक़ब) और सटीक उदाहरण खोजें।', 'Look for State honor (Khitaab) vs. public honorific (Laqab) with examples.',
    'सरकार से मिलने वाला सम्मान ख़िताब है (पद्मश्री, सर) और जनता द्वारा दिया गया नाम लक़ब है (शेर-ए-बिहार, बापू)।', 'Distinguishing official state honors from public honorifics with examples earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB क़वायद जाँच: ख़िताब बनाम लक़ब (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Khitaab vs. Laqab (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर पूरे 2/2 अंक अर्जित करेगा?",
  "prompt_en": "Which answer meets the exact BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "ख़िताब घर का प्यार का नाम है जैसे छोटू, और लक़ब किसी औज़ार का नाम है जैसे चाक़ू।",
      "label_en": "Khitaab is a pet name like Chhotu, and Laqab is a tool like a knife."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "ख़िताब और लक़ब दोनों एक ही चीज़ हैं और केवल शायरों के तख़ल्लुस को कहते हैं।",
      "label_en": "Both Khitaab and Laqab mean the exact same thing as a poet’s pen name."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "ख़िताब वह सम्मानजनक नाम है जो सरकार या हुकूमत दे (जैसे सर, पद्मश्री), जबकि लक़ब वह नाम है जो जनता किसी ख़ूबी के कारण प्यार से दे (जैसे शेर-ए-बिहार, बापू)।",
      "label_en": "Khitaab is an official title granted by a government (e.g., Sir, Padma Shri), whereas Laqab is bestowed affectionately by the public for a merit (e.g., Sher-e-Bihar, Bapu)."
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "ख़िताब एकवचन को और लक़ब बहुवचन को कहते हैं।",
      "label_en": "Khitaab means singular and Laqab means plural."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'इस्म-ए-आला MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से "इस्म-ए-आला (اسمِ آلہ)" की सही मिसाल कौन-सी है?',
    'Which of the following is an accurate example of Ism-e-Aala?',
    $json$[{"key":"A","text_hi":"चाक़ू / क़लम (چاقو / قلم)","text_en":"Chaqu / Qalam (Knife / Pen)"},{"key":"B","text_hi":"पटना","text_en":"Patna"},{"key":"C","text_hi":"सुबह","text_en":"Morning (Subah)"},{"key":"D","text_hi":"बाग़ीचा","text_en":"Bagheecha (Small garden)"}]$json$::jsonb, 'A',
    'जिस इस्म से किसी औज़ार या हथियार का बोध हो।', 'Look for a tool or instrument.',
    'चाक़ू और क़लम औज़ार हैं, इसलिए ये इस्म-ए-आला हैं।', 'Chaqu (knife) and Qalam (pen) are instruments, hence Ism-e-Aala.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'माज़ी क़रीब MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"अहमद आया है" — यह वाक्य फ़ेल-ए-माज़ी के किस भेद का उदाहरण है?',
    '"Ahmad aaya hai" belongs to which subtype of Urdu Past Tense (Maazi)?',
    $json$[{"key":"A","text_hi":"माज़ी बईद","text_en":"Maazi Baeed"},{"key":"B","text_hi":"माज़ी क़रीब (ماضی قریب)","text_en":"Maazi Qareeb"},{"key":"C","text_hi":"माज़ी शकिया","text_en":"Maazi Shakkiya"},{"key":"D","text_hi":"माज़ी तमन्नाई","text_en":"Maazi Tamannai"}]$json$::jsonb, 'B',
    'क्रिया के तुरंत बाद "है" लगा है (काम अभी-अभी पूरा हुआ)।', 'Completed past verb followed by "hai" signals recent past.',
    'अंत में "आया है" निकट भूतकाल यानी माज़ी क़रीब की पहचान है।', 'Past participle + "hai" defines Maazi Qareeb (Recent Past).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'वाहिद-जमा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'उर्दू शब्द "अमीर (امیر)" की शुद्ध जमा (बहुवचन) क्या है?',
    'What is the exact Urdu plural of "Ameer"?',
    $json$[{"key":"A","text_hi":"अमीरें","text_en":"Ameerein"},{"key":"B","text_hi":"अमीरात","text_en":"Ameeraat"},{"key":"C","text_hi":"उमरा (امراء)","text_en":"Umraa"},{"key":"D","text_hi":"अमोर","text_en":"Amoor"}]$json$::jsonb, 'C',
    'यह अरबी पैटर्न की जमा मुकस्सर है (जैसे ग़रीब→ग़ुरबा, शायर→शोअरा)।', 'Follows the classic Arabic broken plural pattern like Shayar->Sho-araa.',
    '"अमीर" की शुद्ध जमा "उमरा (امراء)" होती है।', 'The correct plural of Ameer is Umraa.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'तज़्कीर-ओ-तानीस MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'इनमें से कौन-सा शब्द मुज़क्कर (पुल्लिंग) है?',
    'Which of the following Urdu nouns is Masculine (Muzakkar)?',
    $json$[{"key":"A","text_hi":"हवा","text_en":"Hawa (Wind)"},{"key":"B","text_hi":"आवाज़","text_en":"Awaaz (Voice)"},{"key":"C","text_hi":"सुबह","text_en":"Subah (Morning)"},{"key":"D","text_hi":"दही (دہی)","text_en":"Dahi (Curd)"}]$json$::jsonb, 'D',
    'वाक्य बनाकर जाँचें: "___ खट्टा/मीठा है" (पुल्लिंग)।', 'Test in a sentence: "Dahi meetha hai".',
    '"दही" सदैव मुज़क्कर (पुल्लिंग) है, जबकि हवा, आवाज़ और सुबह मोअन्नस हैं।', 'Dahi is masculine; Hawa, Awaaz, and Subah are feminine.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'साबिक़ा-लाहिक़ा MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'इनमें से किस शब्द में "लाहिक़ा (प्रत्यय)" का प्रयोग हुआ है?',
    'Which of the following words is formed using a Lahiqa (Suffix)?',
    $json$[{"key":"A","text_hi":"ईमानदार (ایماندار — दार लाहिक़ा)","text_en":"Imaan-daar (-daar suffix)"},{"key":"B","text_hi":"बेअदब","text_en":"Be-adab"},{"key":"C","text_hi":"नाकाम","text_en":"Na-kaam"},{"key":"D","text_hi":"बाइज़्ज़त","text_en":"Ba-izzat"}]$json$::jsonb, 'A',
    'लाहिक़ा मूल शब्द के *अंत* में जुड़ता है, जबकि बे-, ना-, बा- आगे जुड़ते हैं।', 'Lahiqa attaches at the end of a root word.',
    '"ईमान + दार" में "दार" अंत में जुड़ा है इसलिए यह लाहिक़ा है; बाक़ी तीनों साबिक़ा के उदाहरण हैं।', 'Imaan-daar uses the suffix "-daar" (Lahiqa); the others use prefixes (Sabiqa).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'Exam Pool: कुन्नियत पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"इब्न-ए-मरियम" और "अबुल-क़ासिम" इस्म-ए-अलम के किस भेद के उदाहरण हैं?',
    '"Ibn-e-Maryam" and "Abul-Qasim" are examples of which Ism-e-Alam subtype?',
    $json$[{"key":"A","text_hi":"उर्फ़","text_en":"Urf"},{"key":"B","text_hi":"कुन्नियत (کنیت)","text_en":"Kuniyat"},{"key":"C","text_hi":"ख़िताब","text_en":"Khitaab"},{"key":"D","text_hi":"तख़ल्लुस","text_en":"Takhallus"}]$json$::jsonb, 'B',
    'माता-पिता या संतान के रिश्ते (इब्न, अबू, उम्म) से बना नाम।', 'Names denoting parental/filial kinship (Ibn, Abu, Umm).',
    'रिश्ते से जुड़ा नाम कुन्नियत कहलाता है (इब्न-ए-मरियम = मरियम के पुत्र)।', 'Kinship-based names like Ibn-e-Maryam are Kuniyat.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'Exam Pool: मुहावरा आब-आब होना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'मशहूर उर्दू मुहावरा "आब-आब होना (آب آب ہونا)" का सही अर्थ क्या है?',
    'What is the exact figurative meaning of the idiom "Aab-aab hona"?',
    $json$[{"key":"A","text_hi":"प्यास लगना","text_en":"To feel thirsty"},{"key":"B","text_hi":"बारिश में भीगना","text_en":"To get soaked in rain"},{"key":"C","text_hi":"बहुत शर्मिंदा होना (پشیمان ہونا)","text_en":"To feel deeply ashamed"},{"key":"D","text_hi":"तैरना सीखना","text_en":"To learn swimming"}]$json$::jsonb, 'C',
    'लज्जा के कारण पानी-पानी हो जाना।', 'Equivalent to "turning to water out of shame".',
    '"आब-आब होना" का सही अर्थ अत्यंत शर्मिंदा (लज्जित) होना है।', 'Aab-aab hona means feeling deeply ashamed.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'Exam Pool: इस्म-ए-मुसग़्ग़र', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"बाग़ीचा (باغیچہ)" और "किताबचा (کتابچہ)" इस्म की कौन-सी क़िस्म हैं?',
    'Which Ism subtype do "Bagheecha" and "Kitabcha" represent?',
    $json$[{"key":"A","text_hi":"इस्म-ए-मुकब्बर","text_en":"Ism-e-Mukabbar"},{"key":"B","text_hi":"इस्म-ए-सौत","text_en":"Ism-e-Saut"},{"key":"C","text_hi":"इस्म-ए-आला","text_en":"Ism-e-Aala"},{"key":"D","text_hi":"इस्म-ए-मुसग़्ग़र (اسمِ مصغر)","text_en":"Ism-e-Musaghghar"}]$json$::jsonb, 'D',
    'जो शब्द किसी चीज़ का छोटा रूप (छोटा बाग़, छोटी किताब) बताएँ।', 'Diminutive nouns denoting smallness.',
    'छोटापन बताने वाले शब्द (बाग़ीचा, किताबचा, ढोलकी) इस्म-ए-मुसग़्ग़र कहलाते हैं।', 'Bagheecha and Kitabcha are diminutive nouns (Ism-e-Musaghghar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'साबिक़ा और लाहिक़ा की परिभाषा लिखें और प्रत्येक के दो-दो उदाहरण दें।',
    'Define Sabiqa (Prefix) and Lahiqa (Suffix) with two examples each.',
    NULL, NULL,
    'शब्द के शुरू में जुड़ने वाला = साबिक़ा; अंत में जुड़ने वाला = लाहिक़ा।', 'Define prefix vs. suffix and cite clean Urdu examples.',
    NULL, NULL,
    '1. **साबिक़ा (سابقہ — उपसर्ग):** वह शब्दांश जो किसी मूल शब्द के **शुरू (पहले)** में जुड़कर नया अर्थपूर्ण शब्द बनाए — जैसे *बे + अदब = बेअदब*, *ना + काम = नाकाम*, *ख़ुश + बू = ख़ुशबू*।
2. **लाहिक़ा (لاحقہ — प्रत्यय):** वह शब्दांश जो किसी मूल शब्द के **अंत (बाद)** में जुड़कर नया अर्थ बनाए — जैसे *ईमान + दार = ईमानदार*, *अक़्ल + मंद = अक़्लमंद*।', '1. **Sabiqa (Prefix):** An affix placed **before** a root word to form a new word — e.g., *Be-adab*, *Na-kaam*, *Khush-boo*.
2. **Lahiqa (Suffix):** An affix attached **after** a root word — e.g., *Imaan-daar*, *Aql-mand*.',
    $json$[{"cue_hi":"साबिक़ा = पहले जुड़े (बेअदब, नाकाम)","cue_en":"Sabiqa = Prefix (Be-adab, Na-kaam)"},{"cue_hi":"लाहिक़ा = बाद में जुड़े (ईमानदार, अक़्लमंद)","cue_en":"Lahiqa = Suffix (Imaan-daar, Aql-mand)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"साबिक़ा की परिभाषा व 2 शुद्ध उदाहरण","criterion_en":"Definition & 2 examples of Sabiqa"},{"step_no":2,"marks":1,"criterion_hi":"लाहिक़ा की परिभाषा व 2 शुद्ध उदाहरण","criterion_en":"Definition & 2 examples of Lahiqa"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0011-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch11', 'तवील सवाल (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2023',
    'फ़ेल-ए-माज़ी (भूतकाल) की सभी छह क़िस्मों की उदाहरण सहित व्याख्या करें तथा इस्म-ए-अलम के पाँचों भेद लिखें।',
    'Explain all six subtypes of Urdu Past Tense (Fe-l-e-Maazi) with examples and summarize the five subtypes of Ism-e-Alam.',
    NULL, NULL,
    'माज़ी के 6 भेद उदाहरण सहित + अलम के 5 भेद उदाहरण सहित क्रमबद्ध लिखें।', 'List all 6 Maazi forms clearly, then all 5 Alam subtypes with authentic examples.',
    NULL, NULL,
    '### भाग 1: फ़ेल-ए-माज़ी (भूतकाल) की 6 क़िस्में
1. **माज़ी मुतलक़:** सामान्य भूतकाल — *अहमद आया।*
2. **माज़ी क़रीब:** अभी-अभी पूरा हुआ काम — *अहमद आया है।*
3. **माज़ी बईद:** बहुत पहले पूरा हुआ काम — *अहमद आया था।*
4. **माज़ी इस्तिमरारी (नातमाम):** भूतकाल में जारी काम — *अहमद आता था / पढ़ रहा था।*
5. **माज़ी शकिया (एहतिमाली):** संदेहयुक्त भूतकाल — *अहमद आया होगा।*
6. **माज़ी तमन्नाई (शर्तिया):** इच्छा या शर्त — *काश अहमद आता!*

### भाग 2: इस्म-ए-अलम के 5 भेद
1. **ख़िताब:** सरकार द्वारा प्रदत्त सम्मान (*सर, पद्मश्री*)। 2. **लक़ब:** जनता द्वारा प्रदत्त नाम (*शेर-ए-बिहार*)। 3. **उर्फ़:** घरेलू पुकार का नाम (*छोटू, मुन्ना*)। 4. **कुन्नियत:** रिश्ते वाला नाम (*इब्न-ए-मरियम, अबुल-क़ासिम*)। 5. **तख़ल्लुस:** शायर का उपनाम (*ग़ालिब, शबनम*)।', '### Part 1: Six Subtypes of Fe-l-e-Maazi (Past Tense)
1. **Maazi Mutlaq:** *Ahmad aaya.* (Simple past)
2. **Maazi Qareeb:** *Ahmad aaya hai.* (Recent past)
3. **Maazi Baeed:** *Ahmad aaya tha.* (Distant past)
4. **Maazi Istimrari:** *Ahmad aata tha.* (Imperfect/continuous past)
5. **Maazi Shakkiya:** *Ahmad aaya hoga.* (Doubtful past)
6. **Maazi Tamannai:** *Kaash Ahmad aata!* (Optative/conditional past)

### Part 2: Five Subtypes of Ism-e-Alam
1. **Khitaab:** Official honor (*Sir, Padma Shri*). 2. **Laqab:** Public honorific (*Sher-e-Bihar*). 3. **Urf:** Pet name (*Chhotu*). 4. **Kuniyat:** Kinship name (*Ibn-e-Maryam*). 5. **Takhallus:** Poet’s pen name (*Ghalib, Shabnam*).',
    $json$[{"cue_hi":"माज़ी 6: मुतलक़, क़रीब, बईद, इस्तिमरारी, शकिया, तमन्नाई","cue_en":"6 Maazi tenses"},{"cue_hi":"प्रत्येक का 1-1 सटीक वाक्य उदाहरण","cue_en":"1 exact sentence each"},{"cue_hi":"अलम 5: ख़िताब, लक़ब, उर्फ़, कुन्नियत, तख़ल्लुस","cue_en":"5 Alam subtypes"},{"cue_hi":"शुद्ध वर्तनी व स्पष्ट क्रमांक प्रस्तुति","cue_en":"Clean numbered layout"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"माज़ी के प्रथम 3 भेद (मुतलक़, क़रीब, बईद) उदाहरण सहित","criterion_en":"First 3 Maazi tenses with examples"},{"step_no":2,"marks":1.5,"criterion_hi":"माज़ी के अंतिम 3 भेद (इस्तिमरारी, शकिया, तमन्नाई) उदाहरण सहित","criterion_en":"Remaining 3 Maazi tenses with examples"},{"step_no":3,"marks":1,"criterion_hi":"अलम के पाँचों भेदों की सटीक परिभाषा","criterion_en":"Accurate definitions of Alam’s 5 subtypes"},{"step_no":4,"marks":1,"criterion_hi":"प्रत्येक भेद का प्रामाणिक उर्दू उदाहरण","criterion_en":"Authentic examples for all Alam subtypes"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-MIL-UR-CH12 — Urdu Insha, Khat-Navesi, Mazmoon & BSEB 100-Mark PYQ Master
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-ur-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: उर्दू इंशा, ख़त, मज़मून व BSEB 100-अंक रणनीति",
  "title_en": "30-Second Mindmap: Urdu Writing & BSEB 100-Mark Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "urd12-root",
    "label_hi": "انشاء، خط، مضمون اور PYQ",
    "label_en": "Urdu Insha & 100-Mark Mastery",
    "subtitle_hi": "BSEB कोड 103 · 50 OMR + 50 सब्जेक्टिव ब्लूप्रिंट",
    "subtitle_en": "BSEB Code 103 · 50 OMR + 50 Subjective Strategy"
  },
  "branches": [
    {
      "id": "urd12-b1",
      "label_hi": "1. BSEB 100-अंक ब्लूप्रिंट",
      "label_en": "1. 100-Mark Paper Blueprint",
      "color": "#0F766E",
      "children": [
        {
          "id": "urd12-b1a",
          "label_hi": "खंड अ (OMR — 50 अंक): 100 में से कोई 50 प्रश्न (~45% दरख़्शाँ/रौशनी + ~55% क़वायद)",
          "label_en": "Section A (50M): Any 50 of 100 MCQs (~45% Books + ~55% Qawaid)"
        },
        {
          "id": "urd12-b1b",
          "label_hi": "खंड ब (सब्जेक्टिव — 50 अंक): मज़मून 10M + ख़त/दरख़्वास्त 5M + मुख़्तसर 20M (10×2) + तवील 15M (3×5)",
          "label_en": "Section B (50M): Essay 10M + Letter 5M + Short 20M + Long 15M"
        }
      ]
    },
    {
      "id": "urd12-b2",
      "label_hi": "2. ख़त व दरख़्वास्त (5 अंक)",
      "label_en": "2. Letters & Applications (5M)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "urd12-b2a",
          "label_hi": "दरख़्वास्त (प्रधानाध्यापक को): ब-ख़िदमत जनाब हेडमास्टर साहब → मौज़ू (विषय) → जनाब-ए-आली → अर्ज़ → आपका फ़रमाँबरदार",
          "label_en": "Darkhwast: Ba-Khidmat -> Mauzu -> Janab-e-Aali -> Body -> Farmanbardar"
        },
        {
          "id": "urd12-b2b",
          "label_hi": "निजी ख़त (वालिद/दोस्त को): इम्तिहानगाह + तारीख़ → अस्सलामु अलैकुम → हाल-चाल व मुख्य बात → वस्सलाम",
          "label_en": "Personal Khat: Imtihangah & Date -> Salaam -> Body -> Wassalaam"
        }
      ]
    },
    {
      "id": "urd12-b3",
      "label_hi": "3. शीर्ष बोर्ड मज़ामीन (10 अंक)",
      "label_en": "3. Top Board Essays (10M)",
      "color": "#B45309",
      "children": [
        {
          "id": "urd12-b3a",
          "label_hi": "तालीम के फ़ायदे / इल्म की अहमियत · मेरा पसंदीदा शायर (ग़ालिब/इक़बाल) · वक़्त की पाबंदी",
          "label_en": "Value of Education · Favorite Poet (Ghalib/Iqbal) · Punctuality"
        },
        {
          "id": "urd12-b3b",
          "label_hi": "आलमी हिद्दत (ग्लोबल वार्मिंग) · क़ौमी यकजेहती · कंप्यूटर / इंटरनेट के लाभ-हानि (250–300 शब्द)",
          "label_en": "Global Warming · National Unity · Computer/Internet (250–300 words)"
        }
      ]
    },
    {
      "id": "urd12-b4",
      "label_hi": "4. तलख़ीस व PYQ गोल्ड रूल्स",
      "label_en": "4. Talkhees & PYQ Strategy",
      "color": "#7C3AED",
      "children": [
        {
          "id": "urd12-b4a",
          "label_hi": "तलख़ीस (सारांश) = मूल अनुच्छेद का ठीक एक-तिहाई (1/3) + उपयुक्त उनवान (शीर्षक)",
          "label_en": "Talkhees (Precis) = Exact 1/3 length + crisp title (Unwaan)"
        },
        {
          "id": "urd12-b4b",
          "label_hi": "परीक्षा टिप: दाएँ-बाएँ साफ़ हाशिया, स्पष्ट नुक़्ते और हर उत्तर में 1 प्रामाणिक शेर या तथ्य जोड़ें",
          "label_en": "Exam edge: Clean margins, accurate nuqtas, and 1 relevant couplet in essays"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "urd12-sec1",
    "order": 1,
    "heading_hi": "1. BSEB कक्षा 10 उर्दू (कोड 103) — 100-अंकीय वार्षिक पेपर ब्लूप्रिंट",
    "heading_en": "1. Official BSEB Class 10 Urdu (Code 103) 100-Mark Paper Blueprint",
    "analogy_hi": "बिना नक़्शे के सफ़र करने पर वक़्त ज़ाया होता है, पर सही नक़्शा हाथ में हो तो मंज़िल आधी आसान हो जाती है। बिहार बोर्ड कक्षा 10 उर्दू का 100-अंकीय ब्लूप्रिंट बिल्कुल तय है — **50 अंक OMR + 50 अंक सब्जेक्टिव**!",
    "analogy_en": "Knowing the exact exam blueprint turns preparation into precision: **50 OMR Marks + 50 Subjective Marks** with generous internal choices across every section.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 उर्दू (कोड 103) — 100-अंकीय प्रश्नपत्र संरचना",
      "title_en": "BSEB Class 10 Urdu (Code 103) — Official 100-Mark Structure",
      "headers_hi": [
        "खंड व प्रश्न प्रकार",
        "पूछे जाने वाले बनाम हल करने योग्य",
        "अंक विभाजन व समय रणनीति"
      ],
      "headers_en": [
        "Section & Item Type",
        "Asked vs. To Attempt",
        "Marks & Time Strategy"
      ],
      "rows": [
        {
          "cells_hi": [
            "खंड अ: वस्तुनिष्ठ (OMR)",
            "100 MCQ पूछे जाएँगे → कोई भी 50 हल करें",
            "50 × 1 = 50 अंक (समय: 45–50 मिनट)"
          ],
          "cells_en": [
            "Section A: Objective OMR",
            "100 asked -> Answer any 50",
            "50 x 1 = 50 Marks (45–50 mins)"
          ]
        },
        {
          "cells_hi": [
            "खंड ब (1): मज़मून (निबंध)",
            "5 विषयों में से कोई 1 (250–300 शब्द)",
            "1 × 10 = 10 अंक (समय: 25 मिनट)"
          ],
          "cells_en": [
            "Section B (1): Essay (Mazmoon)",
            "Any 1 of 5 topics (250–300 words)",
            "1 x 10 = 10 Marks (25 mins)"
          ]
        },
        {
          "cells_hi": [
            "खंड ब (2): ख़त या दरख़्वास्त",
            "2 में से कोई 1 (आवेदन पत्र या निजी ख़त)",
            "1 × 5 = 5 अंक (समय: 12 मिनट)"
          ],
          "cells_en": [
            "Section B (2): Letter / Application",
            "Any 1 of 2 (Formal or Personal)",
            "1 x 5 = 5 Marks (12 mins)"
          ]
        },
        {
          "cells_hi": [
            "खंड ब (3): मुख़्तसर सवालात",
            "20 में से कोई 10 प्रश्न (दरख़्शाँ + रौशनी + क़वायद)",
            "10 × 2 = 20 अंक (समय: 35 मिनट)"
          ],
          "cells_en": [
            "Section B (3): Short Questions",
            "Any 10 of 20 questions",
            "10 x 2 = 20 Marks (35 mins)"
          ]
        },
        {
          "cells_hi": [
            "खंड ब (4): तवील सवालात / तशरीह / ख़ुलासा",
            "6 में से कोई 3 प्रश्न (व्याख्या, सारांश, चरित्र या तलख़ीस)",
            "3 × 5 = 15 अंक (समय: 40 मिनट)"
          ],
          "cells_en": [
            "Section B (4): Long / Tashreeh / Precis",
            "Any 3 of 6 questions",
            "3 x 5 = 15 Marks (40 mins)"
          ]
        }
      ]
    },
    "concept_md_hi": "### 95+ अंक लाने की 4 अचूक परीक्षा रणनीतियाँ\n1. **OMR में पहले 50 सबसे आसान सवाल चुनें:** 100 में से केवल पहले जाँचे गए 50 उत्तर ही गिने जाते हैं — इसलिए पहले क़वायद और पक्के दरख़्शाँ/रौशनी के 50 सटीक सवाल भरें।\n2. **मज़मून (10 अंक) को 4 भागों में बाँटें:** *तम्हीद (प्रस्तावना) → मुख्य विचार/लाभ → समस्या/समाधान → ख़ातिमा (निष्कर्ष)* + विषय से जुड़ा **1 प्रामाणिक शेर** लिखें!\n3. **ख़त/दरख़्वास्त में फ़ॉर्मेट के 2 अंक पक्के हैं:** ऊपर *\"इम्तिहानगाह / ब-ख़िदमत\"* और नीचे *\"आपका फ़रमाँबरदार / वस्सलाम\"* बिल्कुल सही जगह लिखें।\n4. **अंतिम 15 मिनट पुनरीक्षण (रिवीजन):** नुक़्ते, तारीख़ और प्रश्न संख्या ज़रूर जाँचें।",
    "concept_md_en": "### Four Proven Strategies for 95+ in BSEB Urdu\n1. **Smart OMR Selection:** Since only your first 50 filled bubbles are evaluated, pick your 50 most certain grammar and textbook MCQs first.\n2. **4-Part Essay Structure:** Organize every 10M *Mazmoon* into Introduction (*Tamheed*), Core Body, Relevance/Solutions, and Conclusion (*Khatima*) + 1 apt Urdu couplet.\n3. **Flawless Letter Layout:** Proper Urdu salutation, subject line (*Mauzu*), and sign-off lock full format marks.\n4. **15-Minute Final Proofread:** Check question numbers, dates, and Urdu spellings.",
    "exam_tip_hi": "याद रखें: परीक्षा में निजी ख़त लिखते समय कभी अपना असली शहर या नाम न लिखकर ऊपर **\"इम्तिहानगाह (امتحان گاہ)\"** और नीचे **\"अलिफ़, बे, जीम (ا، ب، ج)\"** लिखना बोर्ड का सबसे सुरक्षित नियम है!",
    "exam_tip_en": "Board rule: In exam letters, always write **\"Imtihangah\" (Examination Hall)** instead of your real city and **\"Alif, Be, Jeem\"** instead of your personal name!",
    "glossary_terms": [
      {
        "term_hi": "इम्तिहानगाह (امتحان گاہ)",
        "term_en": "Examination Hall",
        "pronunciation_hi": "इम्-ति-हान-गाह",
        "definition_hi": "परीक्षा कक्ष (बोर्ड में निजी ख़त के दाएँ ऊपर लिखा जाता है)।",
        "definition_en": "Examination Hall (standard board heading for personal letters)."
      },
      {
        "term_hi": "तम्हीद व ख़ातिमा",
        "term_en": "Intro & Conclusion",
        "pronunciation_hi": "तम्-हीद व ख़ा-ति-मा",
        "definition_hi": "निबंध की प्रस्तावना (तम्हीद) और उपसंहार (ख़ातिमा)।",
        "definition_en": "Opening introduction and closing conclusion of an essay."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 उर्दू के सब्जेक्टिव खंड में मज़मून (निबंध) और ख़त/दरख़्वास्त के क्रमशः कितने अंक होते हैं?",
      "q_en": "How many marks are allotted to Mazmoon (Essay) and Khat/Darkhwast (Letter) in BSEB Urdu?",
      "answer_hi": "मज़मून = **10 अंक** | ख़त / दरख़्वास्त = **5 अंक**।",
      "answer_en": "Mazmoon = **10 Marks** | Khat / Darkhwast = **5 Marks**."
    }
  },
  {
    "id": "urd12-sec2",
    "order": 2,
    "heading_hi": "2. दरख़्वास्त (आवेदन पत्र) और निजी ख़त-नवीसी के पूर्ण 5/5 मॉडल फ़ॉर्मेट",
    "heading_en": "2. Full-Marks 5/5 Templates for Darkhwast (Application) & Personal Khat",
    "analogy_hi": "जैसे एक सुंदर लिफ़ाफ़ा पत्र की शोभा बढ़ाता है, वैसे ही **दरख़्वास्त** और **निजी ख़त** का सही उर्दू ढाँचा परीक्षक पर पहली नज़र में शानदार असर डालता है और पूरे 5 में 5 अंक दिलाता है।",
    "analogy_en": "A crisp traditional Urdu format instantly signals mastery to the BSEB examiner and secures a clean 5/5 score.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "आदर्श उर्दू दरख़्वास्त (آवेदन पत्र) के 5 अनिवार्य चरण",
      "title_en": "5 Mandatory Steps of a Full-Marks Urdu Darkhwast",
      "direction": "LR",
      "steps": [
        {
          "id": "d1",
          "label_hi": "1. ब-ख़िदमत",
          "label_en": "1. Recipient",
          "detail_hi": "ब-ख़िदमत जनाब हेडमास्टर साहब",
          "detail_en": "To the Respected Principal",
          "accent": "emerald"
        },
        {
          "id": "d2",
          "label_hi": "2. मौज़ू (विषय)",
          "label_en": "2. Subject",
          "detail_hi": "एक पंक्ति में स्पष्ट उद्देश्य",
          "detail_en": "Crisp 1-line subject",
          "accent": "indigo"
        },
        {
          "id": "d3",
          "label_hi": "3. जनाब-ए-आली",
          "label_en": "3. Salutation",
          "detail_hi": "आदरसूचक संबोधन",
          "detail_en": "Formal salutation",
          "accent": "amber"
        },
        {
          "id": "d4",
          "label_hi": "4. नफ़्स-ए-मज़मून",
          "label_en": "4. Body & Request",
          "detail_hi": "गुज़ारिश व कारण (5–6 पंक्तियाँ)",
          "detail_en": "Polite request & reason",
          "accent": "slate"
        },
        {
          "id": "d5",
          "label_hi": "5. ख़ातिमा व तारीख़",
          "label_en": "5. Sign-off",
          "detail_hi": "आपका फ़रमाँबरदार शागिर्द + तारीख़",
          "detail_en": "Obedient student + date",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "d1",
          "to": "d2",
          "label_hi": "विषय",
          "label_en": "Subject"
        },
        {
          "from": "d2",
          "to": "d3",
          "label_hi": "संबोधन",
          "label_en": "Greet"
        },
        {
          "from": "d3",
          "to": "d4",
          "label_hi": "अर्ज़",
          "label_en": "Body"
        },
        {
          "from": "d4",
          "to": "d5",
          "label_hi": "समापन",
          "label_en": "Close"
        }
      ]
    },
    "concept_md_hi": "### मॉडल दरख़्वास्त (5 अंक): फ़ीस माफ़ी / 5 दिन की छुट्टी हेतु हेडमास्टर को आवेदन\n> **ब-ख़िदमत जनाब हेडमास्टर साहब (بخدمت جناب ہیڈ ماسٹر صاحب)**\n> **उच्च विद्यालय (इम्तिहानगाह), बिहार**\n> **मौज़ू (موضوع):** फ़ीस माफ़ी (या बीमारी के कारण 5 दिन की रुख़्सत) के सिलसिले में दरख़्वास्त।\n> **जनाब-ए-आली (جنابِ عالی),**\n> गुज़ारिश-ए-ख़िदमत है कि मैं आपके विद्यालय की कक्षा 10 का नियमित और अनुशासित छात्र हूँ। मेरे पिता एक साधारण किसान हैं और परिवार की आर्थिक स्थिति कमज़ोर होने के कारण मासिक फ़ीस जमा करना कठिन हो रहा है। मैं पढ़ाई में निरंतर प्रथम श्रेणी में आता रहा हूँ।\n> लिहाज़ा हुज़ूर से मोअद्दबाना इल्तिमास (विनम्र प्रार्थना) है कि मेरी विद्यालय फ़ीस माफ़ करने की कृपा करें। इसके लिए मैं आपका सदैव आभारी (शुक्रगुज़ार) रहूँगा।\n> **आपका फ़रमाँबरदार शागिर्द (آپ کا فرماں بردار شاگرد)**\n> **नाम:** अलिफ़, बे, जीम · **कक्षा:** 10 · **तारीख़:** परीक्षा तिथि\n\n### मॉडल निजी ख़त (5 अंक): वालिद साहब को बोर्ड परीक्षा की तैयारी व किताबों के लिए ख़त\n> **इम्तिहानगाह (امتحان گاہ)** | **तारीख़:** परीक्षा तिथि\n> **मोहतरम वालिद साहब, अस्सलामु अलैकुम!**\n> उम्मीद है आप और घर में सभी लोग ख़ैरियत से होंगे। यहाँ मेरी पढ़ाई बहुत अच्छी चल रही है। आगामी मैट्रिक बोर्ड परीक्षा के लिए मैंने दरख़्शाँ, रौशनी और क़वायद की पूरी पुनरावृत्ति कर ली है। मुझे कुछ अभ्यास-पुस्तिकाओं और परीक्षा फ़ीस के लिए 1,000 रुपये की आवश्यकता है। कृपा कर मनी-ऑर्डर द्वारा भेज दें। अम्मी जान को सलाम और छोटों को प्यार।\n> **वस्सलाम — आपका फ़रमाँबरदार बेटा, अलिफ़-बे-जीम।**",
    "concept_md_en": "### Model Formal Darkhwast & Personal Khat (5/5 Standard)\n- **Formal Darkhwast Structure:** *Ba-Khidmat Janab Headmaster Sahab* -> *Mauzu* (Fee concession / sick leave) -> *Janab-e-Aali* -> Polite 5-line body (*Guzarish-e-Khidmat hai ke...*) -> *Aap ka Farmanbardar Shagird (Alif, Be, Jeem)* + Date.\n- **Personal Khat Structure:** *Imtihangah* + Date -> *Mohtaram Walid Sahab, Assalamu Alaikum* -> Warm family inquiry + exam readiness + book request -> *Wassalaam, Aap ka Farmanbardar Beta*.",
    "exam_tip_hi": "दरख़्वास्त में 3 राजसी उर्दू शब्द लिखने से 5/5 अंक मिलते हैं: **ब-ख़िदमत (بخدمت)**, **मोअद्दबाना इल्तिमास (مؤدبانہ التماس)** और **फ़रमाँबरदार शागिर्द**!",
    "exam_tip_en": "Three magic phrases for 5/5 in Urdu Darkhwast: *Ba-Khidmat*, *Moaddabana Iltimas* (humble request), and *Farmanbardar Shagird*!",
    "glossary_terms": [
      {
        "term_hi": "मौज़ू (موضوع)",
        "term_en": "Mauzu (Subject)",
        "pronunciation_hi": "मौ-ज़ू",
        "definition_hi": "आवेदन पत्र या निबंध का मुख्य विषय।",
        "definition_en": "Subject line of an application or essay."
      },
      {
        "term_hi": "इल्तिमास (التماس)",
        "term_en": "Iltimas",
        "pronunciation_hi": "इल्-ति-मास",
        "definition_hi": "विनम्र निवेदन या प्रार्थना।",
        "definition_en": "Polite humble request."
      }
    ],
    "quick_check": {
      "q_hi": "दरख़्वास्त में प्रधानाध्यापक को संबोधित करने के लिए कौन-सा आदरसूचक शब्द लिखा जाता है?",
      "q_en": "Which formal Urdu salutation is used to address the Principal in a Darkhwast?",
      "answer_hi": "**जनाब-ए-आली (جنابِ عالی)**।",
      "answer_en": "**Janab-e-Aali**."
    }
  },
  {
    "id": "urd12-sec3",
    "order": 3,
    "heading_hi": "3. बिहार बोर्ड के 5 सुपरहिट मज़ामीन (निबंध — 10 अंक) और तलख़ीस तकनीक",
    "heading_en": "3. Five High-Yield BSEB Essays (10 Marks) & Talkhees (Precis) Rules",
    "analogy_hi": "10 अंक का **मज़मून (निबंध)** पूरे उर्दू पेपर का सबसे बड़ा अकेला प्रश्न है! अगर आप 4 स्पष्ट अनुच्छेदों में लिखें और बीच में **1 सुंदर उर्दू शेर** जोड़ दें, तो आपका निबंध 10 में 9–10 अंक खींच लाता है।",
    "analogy_en": "The 10-mark **Mazmoon** is the single highest-value subjective question. Organizing four crisp paragraphs enriched with one apt couplet guarantees top marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB के 5 सबसे अधिक पूछे जाने वाले मज़ामीन — रूपरेखा व उपयुक्त शेर",
      "title_en": "Top 5 BSEB Urdu Essay Topics — Blueprint & Apt Couplets",
      "headers_hi": [
        "मज़मून का विषय",
        "4 मुख्य बिंदु (रूपरेखा)",
        "अंक बढ़ाने वाला उपयुक्त उर्दू शेर / सूत्र"
      ],
      "headers_en": [
        "Essay Topic",
        "4-Paragraph Outline",
        "Scoring Couplet / Anchor"
      ],
      "rows": [
        {
          "cells_hi": [
            "तालीम की अहमियत / इल्म के फ़ायदे",
            "1. ज्ञान का महत्व 2. चरित्र-निर्माण 3. रोज़गार व समाज-विकास 4. निष्कर्ष",
            "तालीम इंसान को अंधेरे से रोशनी और अज्ञान से विवेक की ओर ले जाती है।"
          ],
          "cells_en": [
            "Importance of Education",
            "1. Value of knowledge 2. Character 3. Progress 4. Conclusion",
            "Knowledge leads humanity from darkness to light."
          ]
        },
        {
          "cells_hi": [
            "मेरा पसंदीदा शायर (ग़ालिब / इक़बाल)",
            "1. जन्म व परिचय 2. शायरी की ख़ूबियाँ 3. प्रमुख रचनाएँ 4. पसंद का कारण",
            "हैं और भी दुनिया में सुख़नवर बहुत अच्छे / कहते हैं कि ग़ालिब का है अंदाज़-ए-बयाँ और"
          ],
          "cells_en": [
            "Favorite Poet (Ghalib)",
            "1. Biography 2. Poetic genius 3. Works 4. Why admired",
            "Hain aur bhi duniya mein sukhanwar bahut achhe... (Ghalib)"
          ]
        },
        {
          "cells_hi": [
            "वक़्त की पाबंदी (وقت کی پابندی)",
            "1. समय का मूल्य 2. प्रकृति का अनुशासन 3. छात्रों के लिए लाभ 4. निष्कर्ष",
            "गया वक़्त फिर हाथ आता नहीं — समय ही जीवन की सबसे बड़ी पूँजी है।"
          ],
          "cells_en": [
            "Value of Punctuality",
            "1. Worth of time 2. Nature’s clock 3. Student success 4. Conclusion",
            "Time lost never returns; discipline builds greatness."
          ]
        },
        {
          "cells_hi": [
            "आलमी हिद्दत / पर्यावरण रक्षा",
            "1. परिभाषा 2. CO2/मीथेन व जंगल कटाई 3. ख़तरे 4. डॉ. कलाम का वृक्षारोपण मंत्र",
            "हर छात्र 5 पेड़ लगाए — धरती बचाएँ, भविष्य बचाएँ।"
          ],
          "cells_en": [
            "Global Warming & Ecology",
            "1. Definition 2. Gases/deforestation 3. Hazards 4. Tree planting",
            "Dr. Kalam’s Dimapur 5-tree mantra."
          ]
        },
        {
          "cells_hi": [
            "क़ौमी यकजेहती (राष्ट्रीय एकता)",
            "1. भारत की विविधता 2. गंगा-जमुनी तहज़ीब 3. एकता की शक्ति 4. हमारा कर्तव्य",
            "मज़हब नहीं सिखाता आपस में बैर रखना / हिंदी हैं हम वतन है हिंदोस्ताँ हमारा (इक़बाल)"
          ],
          "cells_en": [
            "National Integration",
            "1. Diversity 2. Shared heritage 3. Strength in unity 4. Duty",
            "Mazhab nahin sikhata aapas mein bair rakhna... (Iqbal)"
          ]
        }
      ]
    },
    "concept_md_hi": "### तलख़ीस (सारांश लेखन / تلخیص) के 3 सुनहरे नियम (5 अंक)\n1. **शब्दों की गिनती (एक-तिहाई नियम):** मूल इक़्तिबास (अनुच्छेद) के कुल शब्द गिनें और अपना सारांश लगभग **1/3 (एक-तिहाई)** शब्दों में लिखें (जैसे 90 शब्दों का अनुच्छेद → ~30 शब्दों की तलख़ीस)।\n2. **उपयुक्त उनवान (शीर्षक):** सारांश के सबसे ऊपर 2–4 शब्दों का सटीक शीर्षक (*मुनासिब उनवान*) अवश्य लिखें — अकेले शीर्षक के 1–1.5 अंक होते हैं!\n3. **अपने सरल शब्दों का प्रयोग:** मूल पंक्तियाँ ज्यों की त्यों न उतारकर केवल मुख्य विचार सरल उर्दू में लिखें।",
    "concept_md_en": "### Three Golden Rules of Talkhees (Precis Writing — 5 Marks)\n1. **One-Third Rule:** Compress the passage cleanly to approximately **1/3** of its original word count.\n2. **Crisp Title (Unwaan):** Always supply a 2–4 word heading capturing the central idea.\n3. **Own Simple Words:** Avoid verbatim copying; retain only core arguments.",
    "exam_tip_hi": "इक़बाल का शेर **\"मज़हब नहीं सिखाता आपस में बैर रखना\"** क़ौमी यकजेहती या 15 अगस्त निबंध में लिखने से परीक्षक तुरंत प्रभावित होते हैं!",
    "exam_tip_en": "Quoting Allama Iqbal’s *\"Mazhab nahin sikhata aapas mein bair rakhna\"* elevates any essay on National Unity or Independence Day!",
    "glossary_terms": [
      {
        "term_hi": "तलख़ीस (تلخیص)",
        "term_en": "Talkhees (Precis)",
        "pronunciation_hi": "तल्-ख़ीस",
        "definition_hi": "किसी बड़े अनुच्छेद को उसके एक-तिहाई शब्दों में सारगर्भित रूप से लिखना।",
        "definition_en": "Precis writing — condensing a passage to one-third length."
      },
      {
        "term_hi": "गंगा-जमुनी तहज़ीब",
        "term_en": "Composite Culture",
        "pronunciation_hi": "गं-गा ज-मु-नी तह्-ज़ीब",
        "definition_hi": "भारत की मिली-जुली प्रेम, सद्भाव और भाईचारे की साझा संस्कृति।",
        "definition_en": "India’s harmonious composite cultural heritage."
      }
    ],
    "quick_check": {
      "q_hi": "यदि तलख़ीस के लिए दिया गया मूल अनुच्छेद 120 शब्दों का है, तो आदर्श तलख़ीस लगभग कितने शब्दों की होनी चाहिए?",
      "q_en": "If a passage for Talkhees is 120 words long, how long should the ideal precis be?",
      "answer_hi": "मूल का लगभग एक-तिहाई (1/3), अर्थात् लगभग **40 शब्दों** की (एक सटीक शीर्षक सहित)।",
      "answer_en": "About one-third (**~40 words**) plus a crisp title (*Unwaan*)."
    }
  },
  {
    "id": "urd12-sec4",
    "order": 4,
    "heading_hi": "4. संपूर्ण पाठ्यक्रम (दरख़्शाँ + रौशनी + क़वायद) — फाइनल रिवीजन रोडमैप",
    "heading_en": "4. Full-Syllabus Final Revision Roadmap (Darakhshan + Roshni + Qawaid)",
    "analogy_hi": "परीक्षा से ठीक एक रात पहले पूरी किताब नहीं पढ़ी जाती — बल्कि सभी 12 अध्यायों की मुख्य चाबियाँ 10 मिनट में दोहराई जाती हैं! नीचे आपका पूरा क्लास-10 उर्दू जीत का नक़्शा है।",
    "analogy_en": "The night before the BSEB exam, skip panic and run this clean 4-pillar revision checklist covering all 12 chapters in 10 minutes.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "BSEB कक्षा 10 उर्दू — 95+ स्कोर का 4-स्तंभ महा-रोडमैप",
      "title_en": "4-Pillar Roadmap to 95+ in BSEB Class 10 Urdu",
      "caption_hi": "दरख़्शाँ नसर + दरख़्शाँ नज़्म/ग़ज़ल + रौशनी + क़वायद व इंशा",
      "caption_en": "Complete 100-mark coverage across Prose, Poetry, Roshni, and Grammar/Writing",
      "viewBox": "0 0 640 185",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 25,
          "width": 142,
          "height": 135,
          "rx": 10,
          "fill": "#F0FDFA",
          "stroke": "#0F766E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 86,
          "y": 58,
          "text_hi": "1. दरख़्शाँ नसर",
          "text_en": "1. Prose (Ch 2–6)",
          "fill": "#0F766E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 86,
          "y": 88,
          "text_hi": "भाभी जान, फ़रार,",
          "text_en": "Bhabhi Jaan, Faraar,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 86,
          "y": 108,
          "text_hi": "आशियाना, रिया,",
          "text_en": "Aashiyana, Riya,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 86,
          "y": 128,
          "text_hi": "आर्यभट, ख़ुतूत",
          "text_en": "Aryabhatta, Letters",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 171,
          "y": 25,
          "width": 142,
          "height": 135,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 242,
          "y": 58,
          "text_hi": "2. नज़्म व ग़ज़ल",
          "text_en": "2. Poetry (Ch 1,7–9)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 242,
          "y": 88,
          "text_hi": "हम्द, मुनाज़िर,",
          "text_en": "Hamd, Nazms,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 108,
          "text_hi": "खड़ा डिनर, मर्सिया,",
          "text_en": "Marsiya, Masnavi,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 128,
          "text_hi": "मसनवी व 5 ग़ज़लें",
          "text_en": "& 5 Ghazals",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 327,
          "y": 25,
          "width": 142,
          "height": 135,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 58,
          "text_hi": "3. रौशनी (Ch 10)",
          "text_en": "3. Roshni (Book 2)",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 88,
          "text_hi": "5 भारतीय भाषाएँ:",
          "text_en": "5 Indian Languages:",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 108,
          "text_hi": "मलयालम, कन्नड़,",
          "text_en": "Malayalam, Kannada,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 128,
          "text_hi": "बंगाली, असमिया, मैथिली",
          "text_en": "Bengali, Assamese, Maithili",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 483,
          "y": 25,
          "width": 142,
          "height": 135,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 554,
          "y": 58,
          "text_hi": "4. क़वायद व इंशा",
          "text_en": "4. Qawaid & Insha",
          "fill": "#7C3AED",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 554,
          "y": 88,
          "text_hi": "इस्म, माज़ी, जमा,",
          "text_en": "Ism, Maazi, Plurals,",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 554,
          "y": 108,
          "text_hi": "दरख़्वास्त/ख़त (5M),",
          "text_en": "Letters (5M),",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 554,
          "y": 128,
          "text_hi": "मज़मून (10M) व PYQ",
          "text_en": "Essay (10M) & PYQs",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### परीक्षा कक्ष में समय प्रबंधन (कुल 3 घंटे 15 मिनट)\n- **0:00 – 0:15 (15 मिनट):** पूरा पेपर शांति से पढ़ें और चुन लें कि 100 में से कौन से 50 OMR और कौन से मज़मून/ख़त करने हैं।\n- **0:15 – 1:05 (50 मिनट):** खंड अ — 50 पक्के OMR गोले काले/नीले बॉल पेन से साफ़ भरें।\n- **1:05 – 1:45 (40 मिनट):** मज़मून (10 अंक) और दरख़्वास्त/ख़त (5 अंक) सुंदर लिखावट में लिखें।\n- **1:45 – 3:00 (75 मिनट):** 10 मुख़्तसर (20 अंक) और 3 तवील सवालात (15 अंक) क्रमबद्ध हल करें।\n- **3:00 – 3:15 (15 मिनट):** सभी प्रश्न संख्या, नुक़्ते और रोल नंबर की अंतिम जाँच।",
    "concept_md_en": "### Optimal 3h 15m Exam Time Plan\n- **First 15 min:** Read calmly and select your strongest 50 OMR items and essay/letter choices.\n- **Next 50 min:** Bubble 50 OMR answers cleanly.\n- **Next 40 min:** Complete the 10M Mazmoon and 5M Darkhwast/Khat neatly.\n- **Next 75 min:** Answer 10 Short (20M) and 3 Long (15M) questions.\n- **Final 15 min:** Proofread numbers, Urdu spellings, and roll details.",
    "exam_tip_hi": "कभी भी 100 में से 50 से अधिक OMR गोले न भरें — बोर्ड मशीन केवल शुरुआती 50 उत्तरों का मूल्यांकन करती है!",
    "exam_tip_en": "Never bubble more than 50 OMR questions—the optical scanner evaluates only your first 50 marked responses!",
    "glossary_terms": [
      {
        "term_hi": "इंशा-परदाज़ी (انشا پردازی)",
        "term_en": "Insha-Pardazi",
        "pronunciation_hi": "इन्-शा प-र्दा-ज़ी",
        "definition_hi": "रचनात्मक व कलात्मक गद्य-लेखन (निबंध, पत्र, सारांश)।",
        "definition_en": "Art of refined Urdu prose composition."
      },
      {
        "term_hi": "नफ़्स-ए-मज़मून",
        "term_en": "Main Body",
        "pronunciation_hi": "नफ़्-से-मज़्-मून",
        "definition_hi": "पत्र या निबंध का मुख्य विषय-भाग।",
        "definition_en": "Core body paragraph of a letter or essay."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू बोर्ड पेपर में यदि कोई छात्र 100 में से 60 OMR गोले भर दे, तो कितने प्रश्नों की जाँच होगी?",
      "q_en": "If a student marks 60 out of 100 OMR questions, how many are evaluated?",
      "answer_hi": "केवल **शुरुआती 50 प्रश्नों** की ही जाँच होती है।",
      "answer_en": "Only the **first 50 marked questions** are evaluated."
    }
  },
  {
    "id": "urd12-sec5-translation",
    "order": 5,
    "heading_hi": "5. पत्र-लेखन, निबंध व तलख़ीस की प्रमुख उर्दू अभिव्यक्तियों का हिंदी अनुवाद",
    "heading_en": "5. Essential Urdu Phrases for Letters, Essays & Precis — Bilingual Table",
    "analogy_hi": "उर्दू इंशा (लेखन) में कुछ ख़ास औपचारिक और साहित्यिक वाक्य-अंश लिखने से आपकी कॉपी बिल्कुल टॉपर जैसी चमक उठती है। नीचे उनका उर्दू रूप और सरल हिंदी अर्थ दिया गया है।",
    "analogy_en": "Mastering these crisp formal Urdu expressions instantly elevates your letters, essays, and summaries to topper level.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उर्दू ख़त, दरख़्वास्त और मज़मून के 6 टॉपर वाक्य-अंश",
      "title_en": "Six Topper Urdu Phrases for Writing Tasks",
      "caption_hi": "बोर्ड उत्तर-पुस्तिका में सीधे प्रयुक्त होने वाली शुद्ध उर्दू अभिव्यक्तियाँ",
      "caption_en": "Authentic expressions ready for direct use in BSEB writing tasks",
      "headers_hi": [
        "लेखन खंड",
        "मूल उर्दू अभिव्यक्ति (اردو)",
        "सरल हिंदी अर्थ"
      ],
      "headers_en": [
        "Writing Section",
        "Original Urdu Expression",
        "Clear Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "दरख़्वास्त आरंभ",
            "بخدمت جناب ہیڈ ماسٹر صاحب، گزارشِ خدمت ہے کہ...",
            "सेवा में श्रीमान प्रधानाध्यापक महोदय, विनम्र निवेदन है कि..."
          ],
          "cells_en": [
            "Application Opening",
            "بخدمت جناب ہیڈ ماسٹر صاحب، گزارشِ خدمت ہے کہ...",
            "To the Respected Principal, I humbly submit that..."
          ]
        },
        {
          "cells_hi": [
            "दरख़्वास्त प्रार्थना",
            "لہٰذا حضور سے مؤدبانہ التماس ہے کہ رخصت عنایت فرمائیں۔",
            "अतः महोदय से विनम्र प्रार्थना है कि अवकाश प्रदान करने की कृपा करें।"
          ],
          "cells_en": [
            "Polite Request",
            "لہٰذا حضور سے مؤدبانہ التماس ہے کہ رخصت عنایت فرمائیں۔",
            "Therefore, I respectfully request you to grant me leave."
          ]
        },
        {
          "cells_hi": [
            "निजी ख़त आरंभ",
            "محترم والد صاحب، السلام علیکم! امید ہے آپ خیریت سے ہوں گے۔",
            "आदरणीय पिताजी, अस्सलामु अलैकुम! आशा है आप सकुशल होंगे।"
          ],
          "cells_en": [
            "Personal Letter",
            "محترم والد صاحب، السلام علیکم! امید ہے آپ خیریت سے ہوں گے۔",
            "Respected Father, Assalamu Alaikum! I hope you are well."
          ]
        },
        {
          "cells_hi": [
            "निबंध प्रस्तावना",
            "تعلیم انسان کا تیسرا آنکھ اور ترقی کی سب سے بڑی کنجی ہے۔",
            "शिक्षा मनुष्य का तीसरा नेत्र और उन्नति की सबसे बड़ी कुंजी है।"
          ],
          "cells_en": [
            "Essay Opening",
            "تعلیم انسان کا تیسرا آنکھ اور ترقی کی سب سے بڑی کنجی ہے۔",
            "Education is humanity’s third eye and the supreme key to progress."
          ]
        },
        {
          "cells_hi": [
            "निबंध निष्कर्ष",
            "مختصر یہ کہ ہمیں مل کر ملک کی ترقی اور اتحاد کے لیے کام کرنا چاہیے۔",
            "संक्षेप में यह कि हमें मिलकर देश की उन्नति और एकता के लिए कार्य करना चाहिए।"
          ],
          "cells_en": [
            "Essay Conclusion",
            "مختصر یہ کہ ہمیں مل کر ملک کی ترقی اور اتحاد کے لیے کام کرنا چاہیے۔",
            "In brief, we must work together for national progress and unity."
          ]
        },
        {
          "cells_hi": [
            "तलख़ीस शीर्षक",
            "مناسب عنوان: وقت کی قدر و قیمت / علم کی اہمیت",
            "उपयुक्त शीर्षक: समय का मूल्य / ज्ञान का महत्व।"
          ],
          "cells_en": [
            "Precis Heading",
            "مناسب عنوان: وقت کی قدر و قیمت / علم کی اہمیت",
            "Suitable Title: Value of Time / Importance of Knowledge."
          ]
        }
      ]
    },
    "concept_md_hi": "### पत्र व निबंध के 6 उपयोगी उर्दू शब्दार्थ\n- **रुख़्सत (رخصت):** छुट्टी या अवकाश।\n- **इनायत फ़रमाना (عنایت فرمانا):** कृपा कर प्रदान करना।\n- **ख़ैरियत (خیریت):** कुशल-मंगल।\n- **इत्तिहाद (اتحاد):** एकता और संगठन।\n- **मुनासिब (مناسب):** उपयुक्त या उचित।\n- **लिहाज़ा (لہٰذا):** इसलिए, अतः।",
    "concept_md_en": "### Six Essential Composition Words\n- **Rukhsat:** Leave of absence.\n- **Inayat Farmana:** Kindly grant.\n- **Khairiyat:** Well-being.\n- **Ittihaad:** Unity.\n- **Munasib:** Appropriate / suitable.\n- **Lihaaza:** Therefore.",
    "exam_tip_hi": "निबंध के अंतिम पैराग्राफ़ की शुरुआत **\"मुख़्तसर यह कि... (مختصر یہ کہ...)\"** से करने से निष्कर्ष अत्यंत प्रभावशाली लगता है।",
    "exam_tip_en": "Begin your concluding essay paragraph with **\"Mukhtasar yeh ke...\"** (In brief...) for polished Urdu flow.",
    "glossary_terms": [
      {
        "term_hi": "इत्तिहाद (اتحاد)",
        "term_en": "Ittihaad (Unity)",
        "pronunciation_hi": "इ-त्ति-हाद",
        "definition_hi": "एकता, भाईचारा और संगठन।",
        "definition_en": "Unity and harmony."
      },
      {
        "term_hi": "रुख़्सत (رخصت)",
        "term_en": "Rukhsat (Leave)",
        "pronunciation_hi": "रुख़्-सत",
        "definition_hi": "अवकाश, छुट्टी या विदाई।",
        "definition_en": "Leave of absence or farewell."
      }
    ],
    "quick_check": {
      "q_hi": "उर्दू आवेदन पत्र में \"अतः / इसलिए\" के लिए कौन-सा औपचारिक शब्द प्रयुक्त होता है?",
      "q_en": "Which formal Urdu connector means \"Therefore\" in an application?",
      "answer_hi": "**लिहाज़ा (لہٰذا)**।",
      "answer_en": "**Lihaaza**."
    }
  },
  {
    "id": "urd12-sec6-exercises",
    "order": 6,
    "heading_hi": "6. संपूर्ण पाठ्यक्रम BSEB PYQ महा-अभ्यास बैंक (2020–2024)",
    "heading_en": "6. Cross-Syllabus BSEB Past-Year Question Master Bank (2020–2024)",
    "analogy_hi": "अंत में पूरे 12 अध्यायों (दरख़्शाँ + रौशनी + क़वायद + इंशा) के सबसे ज़्यादा दोहराए जाने वाले बिहार बोर्ड PYQs का यह महा-बैंक आपकी 100/100 तैयारी पर अंतिम मुहर लगाता है!",
    "analogy_en": "This cross-syllabus BSEB PYQ bank brings together the most frequently repeated exam questions across all 12 chapters.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 उर्दू (2020–2024) — क्रॉस-सिलेबस PYQ महा-तालिका",
      "title_en": "BSEB Class 10 Urdu (2020–2024) — Cross-Syllabus PYQ Master Table",
      "caption_hi": "दरख़्शाँ, रौशनी, क़वायद व इंशा के सर्वाधिक पूछे जाने वाले बोर्ड सवाल",
      "caption_en": "Most frequently repeated BSEB Class 10 Urdu questions",
      "headers_hi": [
        "स्रोत व वर्ष",
        "BSEB बोर्ड प्रश्न (سوال)",
        "सटीक उत्तर (جواب)"
      ],
      "headers_en": [
        "Source & Year",
        "BSEB Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "दरख़्शाँ (2024)",
            "शबनम कमाली का असली नाम व जन्म-ज़िला क्या है?",
            "मुस्तफ़ा रज़ा; पोखरेरा, ज़िला सीतामढ़ी (22 जुलाई 1938)।"
          ],
          "cells_en": [
            "Darakhshan 2024",
            "Shabnam Kamali’s real name & district?",
            "Mustafa Raza; Pokhraira, Sitamarhi (1938)."
          ]
        },
        {
          "cells_hi": [
            "दरख़्शाँ (2023)",
            "रुक़य्या भाभी ने अपनी सोने की चूड़ियाँ क्यों बेचीं?",
            "ग़रीब छात्रा शम्मी के भाई की एम.ए. फ़ीस भरने के लिए।"
          ],
          "cells_en": [
            "Darakhshan 2023",
            "Why did Ruqayya sell her bangles?",
            "To pay Shammi’s brother’s M.A. exam fee."
          ]
        },
        {
          "cells_hi": [
            "दरख़्शाँ (2024)",
            "बाल विज्ञान कांग्रेस 2008 कहाँ हुई और तरेगना में सूर्यग्रहण कब लगा?",
            "बाल विज्ञान कांग्रेस: दीमापुर (2008); सूर्यग्रहण: 22 जुलाई 2009।"
          ],
          "cells_en": [
            "Darakhshan 2024",
            "2008 Bal Vigyan venue & Taregna eclipse date?",
            "Dimapur (2008); Taregna eclipse: 22 July 2009."
          ]
        },
        {
          "cells_hi": [
            "दरख़्शाँ (2023)",
            "ग़ालिब के ख़ुतूत के दोनों मजमूए व मर्सिया का विषय क्या है?",
            "ऊद-ए-हिंदी व उर्दू-ए-मुअल्ला; मर्सिया: भांजे आरिफ़ की मौत पर।"
          ],
          "cells_en": [
            "Darakhshan 2023",
            "Ghalib’s letter books & Marsiya subject?",
            "Ood-e-Hindi & Urdu-e-Mualla; nephew Aarif."
          ]
        },
        {
          "cells_hi": [
            "रौशनी (2024)",
            "सेकंड हैंड, अर्जुन, ख़ाली संदूक और अंग्रेज़िया बाबू की मूल भाषाएँ बताएँ।",
            "क्रमशः मलयालम, बंगाली, असमिया और मैथिली।"
          ],
          "cells_en": [
            "Roshni 2024",
            "Original languages of those 4 Roshni stories?",
            "Malayalam, Bengali, Assamese, and Maithili respectively."
          ]
        },
        {
          "cells_hi": [
            "क़वायद (2024)",
            "\"बाग़ीचा\", \"चाक़ू\" और \"अहमद आया है\" के क़वायद भेद बताएँ।",
            "क्रमशः इस्म-ए-मुसग़्ग़र, इस्म-ए-आला और माज़ी क़रीब।"
          ],
          "cells_en": [
            "Qawaid 2024",
            "Classify Bagheecha, Chaqu, Ahmad aaya hai.",
            "Ism-e-Musaghghar, Ism-e-Aala, Maazi Qareeb."
          ]
        },
        {
          "cells_hi": [
            "इंशा (2023)",
            "तलख़ीस मूल अनुच्छेद का कितना हिस्सा होती है?",
            "लगभग एक-तिहाई (1/3) हिस्सा + उपयुक्त शीर्षक (उनवान)।"
          ],
          "cells_en": [
            "Insha 2023",
            "Ideal length of Talkhees (precis)?",
            "Approximately one-third (1/3) + suitable title."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 10-अंकीय बोर्ड मज़मून: \"तालीम की अहमियत (تعلیم کی اہمیت)\"\n1. **तम्हीद (प्रस्तावना):** शिक्षा (तालीम) मनुष्य को पशु से श्रेष्ठ बनाती है और अंधेरे से प्रकाश की ओर ले जाती है। किसी भी राष्ट्र की वास्तविक संपत्ति उसके शिक्षित नागरिक होते हैं।\n2. **व्यक्तिगत व नैतिक लाभ:** तालीम इंसान में अच्छे-बुरे की पहचान, अनुशासन, विनम्रता और आत्मविश्वास जगाती है। सर सैयद अहमद ख़ाँ और डॉ. भीमराव आंबेडकर ने शिक्षा को ही समाज के उत्थान का सबसे बड़ा माध्यम बताया।\n3. **सामाजिक व आर्थिक प्रगति:** शिक्षित समाज में ग़रीबी, अंधविश्वास और बेरोज़गारी दूर होती है। विज्ञान, चिकित्सा और तकनीक के हर क्षेत्र में शिक्षा नई राहें खोलती है।\n4. **ख़ातिमा (निष्कर्ष):** मुख़्तसर यह कि आज के युग में प्रत्येक बालक और बालिका को गुणवत्तापूर्ण शिक्षा प्राप्त कर देश और बिहार के नव-निर्माण में योगदान देना चाहिए।",
    "concept_md_en": "### Model 10-Mark Board Essay: \"Taleem Ki Ahmiyat\" (Importance of Education)\n1. **Introduction (Tamheed):** Education elevates human dignity, leading society from ignorance into light.\n2. **Moral & Personal Growth:** Education nurtures discernment, discipline, and self-reliance—championed by visionaries like Sir Syed Ahmad Khan and Dr. Bhimrao Ambedkar.\n3. **Social & Economic Progress:** Educated communities overcome poverty and superstition while advancing science, healthcare, and civic harmony.\n4. **Conclusion (Khatima):** In brief, empowering every boy and girl with quality education is the surest path to a strong, prosperous India.",
    "exam_tip_hi": "इस पूरे 12-अध्याय पाठ्यक्रम को दोहराने के बाद आप बिहार बोर्ड कक्षा 10 उर्दू (कोड 103) के 100 के 100 अंकों के लिए पूरी तरह तैयार हैं!",
    "exam_tip_en": "Having completed all 12 chapters, you are 100% equipped for every section of the BSEB Class 10 Urdu (Code 103) examination!",
    "glossary_terms": [
      {
        "term_hi": "तअस्सुरात (تاثرات)",
        "term_en": "Impressions",
        "pronunciation_hi": "त-अ-स्सु-रात",
        "definition_hi": "प्रभाव या अनुभूति।",
        "definition_en": "Impressions or impact."
      },
      {
        "term_hi": "तरक़्क़ी (ترقی)",
        "term_en": "Taraqqi (Progress)",
        "pronunciation_hi": "त-र-क़्क़ी",
        "definition_hi": "उन्नति, विकास और समृद्धि।",
        "definition_en": "Progress and advancement."
      }
    ],
    "quick_check": {
      "q_hi": "बोर्ड परीक्षा में 10-अंकीय मज़मून (निबंध) लगभग कितने शब्दों में लिखना आदर्श माना जाता है?",
      "q_en": "What is the ideal target word count for the 10-mark BSEB Urdu Mazmoon?",
      "answer_hi": "लगभग **250 से 300 शब्दों** में (4 सुव्यवस्थित अनुच्छेदों व 1 उपयुक्त शेर सहित)।",
      "answer_en": "Around **250–300 words** across 4 clean paragraphs plus 1 apt couplet."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "100-अंक ब्लूप्रिंट",
      "fact_hi": "50 OMR (100 में से 50) + मज़मून 10M + ख़त/दरख़्वास्त 5M + मुख़्तसर 20M (10×2) + तवील 15M (3×5)।",
      "fact_en": "50 OMR + Essay 10M + Letter 5M + Short 20M + Long 15M = 100M."
    },
    {
      "tag": "दरख़्वास्त फ़ॉर्मेट",
      "fact_hi": "ब-ख़िदमत जनाब हेडमास्टर साहब → मौज़ू → जनाब-ए-आली → गुज़ारिश → आपका फ़रमाँबरदार शागिर्द (अलिफ़, बे, जीम)।",
      "fact_en": "Ba-Khidmat -> Mauzu -> Janab-e-Aali -> Body -> Farmanbardar Shagird."
    },
    {
      "tag": "निजी ख़त नियम",
      "fact_hi": "ऊपर \"इम्तिहानगाह\" + तारीख़, बीच में \"अस्सलामु अलैकुम\", अंत में \"वस्सलाम\"।",
      "fact_en": "Imtihangah + Date -> Salaam -> Body -> Wassalaam."
    },
    {
      "tag": "तलख़ीस सूत्र",
      "fact_hi": "मूल अनुच्छेद का ठीक एक-तिहाई (1/3) + 2–4 शब्दों का सटीक शीर्षक (उनवान)।",
      "fact_en": "Exact 1/3 length + crisp title (Unwaan)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "दरख़्वास्त में \"मौज़ू (विषय)\" या नीचे तारीख़ लिखना भूल जाना।",
      "mistake_en": "Omitting the subject line (Mauzu) or date in a Darkhwast.",
      "fix_hi": "ब-ख़िदमत के तुरंत बाद **मौज़ू** और अंत में **तारीख़** ज़रूर लिखें — इससे 5/5 अंक मिलते हैं।",
      "fix_en": "Always include **Mauzu** right under recipient and **Date** at the close."
    },
    {
      "mistake_hi": "तलख़ीस में मूल अनुच्छेद की पूरी पंक्तियाँ ज्यों की त्यों उतार देना।",
      "mistake_en": "Copying the entire passage verbatim in Talkhees.",
      "fix_hi": "मूल शब्दों को गिनकर ठीक **1/3 शब्दों** में अपने सरल वाक्यों में सार लिखें और ऊपर उनवान दें।",
      "fix_en": "Condense to **1/3 length** in your own words with an apt title."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मज़मून (तालीम, पसंदीदा शायर, वक़्त की पाबंदी, क़ौमी यकजेहती)",
      "topic_en": "High-Yield 10M Urdu Essays",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "हेडमास्टर को दरख़्वास्त व वालिद/दोस्त को ख़त",
      "topic_en": "5M Formal Application & Personal Letter",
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
  'bseb-10-mil-ur-ch12',
  3,
  'छात्र BSEB 100-अंकीय उर्दू पेपर की रणनीति समझेंगे, 5/5 अंक की दरख़्वास्त व ख़त लिख सकेंगे, 10/10 मज़मून व 1/3 तलख़ीस बना सकेंगे और संपूर्ण पाठ्यक्रम PYQs हल करेंगे।',
  'Students will master the 100-mark exam blueprint, compose full-marks letters, essays, and precis, and complete a full-syllabus PYQ mock drill.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "100-अंकीय ब्लूप्रिंट व दरख़्वास्त/ख़त लेखन कार्यशाला",
    "phase_en": "100-Mark Blueprint & Letter-Writing Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर 50 OMR + 50 सब्जेक्टिव का पूरा अंक-विभाजन लिखें। फिर फ़ीस माफ़ी की दरख़्वास्त का 5-चरणीय ढाँचा सभी छात्रों से कॉपी में लिखवाएँ।",
    "teacher_action_en": "Break down the 100-mark paper and guide every student to draft a complete 5-step formal Darkhwast.",
    "student_check_hi": "जाँचें कि हर छात्र ने \"ब-ख़िदमत\", \"मौज़ू\", \"जनाब-ए-आली\" और \"अलिफ़-बे-जीम\" सही लिखा है।",
    "student_check_en": "Inspect notebooks for accurate Urdu formal layout elements."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "10-अंकीय मज़मून लेखन और 1/3 तलख़ीस अभ्यास",
    "phase_en": "10M Essay Craft & 1/3 Precis Practice",
    "teacher_action_hi": "बोर्ड पर 90 शब्दों का एक अनुच्छेद लिखकर उसकी 30 शब्दों की तलख़ीस व शीर्षक बनवाएँ। \"तालीम की अहमियत\" पर 4 अनुच्छेदों की रूपरेखा तैयार कराएँ।",
    "teacher_action_en": "Model compressing a 90-word passage into a 30-word Talkhees with a title, then outline a 10M essay.",
    "student_check_hi": "3 छात्रों से उनके प्रस्तावित शीर्षक (उनवान) और 1 उपयुक्त शेर सुनें।",
    "student_check_en": "Hear 3 students’ proposed precis titles and essay couplets."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "महा-पुनरावृत्ति: संपूर्ण 12-अध्याय PYQ मॉक क्विज़",
    "phase_en": "Grand Revision: 12-Chapter PYQ Mock Drill",
    "teacher_action_hi": "दरख़्शाँ, रौशनी और क़वायद से 20 तेज़-तर्रार बोर्ड सवाल पूछकर छात्रों का आत्मविश्वास बढ़ाएँ और अंतिम समय-प्रबंधन टिप्स दें।",
    "teacher_action_en": "Conduct a 20-question rapid-fire full-syllabus PYQ drill and review exam-day time management.",
    "student_check_hi": "प्रत्येक छात्र से पूछें कि वे 3 घंटे 15 मिनट को कैसे बाँटेंगे।",
    "student_check_en": "Verify every student can state their 3h 15m time plan."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड 100-अंक फाइनल विजय बॉक्स (BSEB 103)",
    "heading_en": "Blackboard 100-Mark Victory Blueprint",
    "points_hi": [
      "खंड अ: 50/100 OMR (50 अंक) | खंड ब: मज़मून 10M + ख़त 5M + मुख़्तसर 20M + तवील 15M = 100 अंक",
      "दरख़्वास्त: ब-ख़िदमत → मौज़ू → जनाब-ए-आली → मोअद्दबाना इल्तिमास → फ़रमाँबरदार शागिर्द",
      "निजी ख़त: इम्तिहानगाह + तारीख़ → अस्सलामु अलैकुम → हाल-चाल → वस्सलाम (अलिफ़-बे-जीम)",
      "तलख़ीस = 1/3 शब्द + शीर्षक | मज़मून = 250–300 शब्द (4 पैरा + 1 शेर)"
    ],
    "points_en": [
      "Sec A: 50/100 OMR | Sec B: Essay 10M + Letter 5M + Short 20M + Long 15M",
      "Darkhwast: Ba-Khidmat -> Mauzu -> Janab-e-Aali -> Body -> Farmanbardar",
      "Khat: Imtihangah + Date -> Salaam -> Body -> Wassalaam",
      "Talkhees = 1/3 words + title | Mazmoon = 250–300 words + 1 couplet"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "बोर्ड परीक्षक बनो — ख़त व तलख़ीस जाँच गतिविधि (5 मिनट)",
    "title_en": "Be the Board Examiner — Peer Rubric Check (5 Min)",
    "materials_hi": "छात्रों की अपनी कॉपी और पेन",
    "materials_en": "Student notebooks and pens",
    "steps_hi": "दो-दो छात्र आपस में अपनी लिखी दरख़्वास्त बदलें और 5 बिंदुओं (ब-ख़िदमत, मौज़ू, संबोधन, विषयवस्तु, समापन) पर 1-1 अंक देकर जाँच करें।",
    "steps_en": "Pairs swap their formal applications and grade each other 1 mark per component across the 5-step rubric."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रधानाध्यापक को 5 दिन की बीमारी की छुट्टी के लिए एक स्वच्छ उर्दू दरख़्वास्त लिखें।",
    "task_en": "Write a neat Urdu formal application for 5 days of sick leave."
  },
  {
    "level": "BOARD",
    "task_hi": "पिताजी को मैट्रिक बोर्ड की तैयारी बताते हुए एक निजी ख़त लिखें।",
    "task_en": "Write a personal letter to your father detailing your Matric exam preparation."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"तालीम की अहमियत\" या \"मेरा पसंदीदा शायर (ग़ालिब)\" पर 250 शब्दों का एक पूर्ण 10-अंकीय मज़मून लिखें।",
    "task_en": "Compose a complete 250-word 10-mark essay on Education or Favorite Poet."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र परीक्षा में निजी ख़त के ऊपर अपना असली घर का पता और नाम लिख देते हैं।",
    "misconception_en": "Writing personal home addresses and real names on board exam letters.",
    "correction_hi": "बोर्ड गोपनीयता नियम के तहत हमेशा **\"इम्तिहानगाह\"** और **\"अलिफ़, बे, जीम\"** लिखना चाहिए।",
    "correction_en": "Always write **\"Imtihangah\"** and **\"Alif, Be, Jeem\"** per board examination rules."
  },
  {
    "misconception_hi": "100 OMR में से 60–70 सवाल भर देना कि \"जो सही होगा उसके नंबर मिल जाएँगे\"।",
    "misconception_en": "Marking more than 50 OMR bubbles hoping extras will be counted.",
    "correction_hi": "स्पष्ट बताएँ कि मशीन केवल **पहले 50 भरे गए उत्तरों** की ही गणना करती है — इसलिए केवल 50 सबसे पक्के उत्तर भरें।",
    "correction_en": "Clarify that the scanner grades only the **first 50 marked responses**."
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
    '10000013-0012-4000-8000-000000000001', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', '100-अंक ब्लूप्रिंट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 उर्दू (कोड 103) के 100 अंकों का पूरा विभाजन याद करें।',
    'Recall the complete 100-mark distribution of BSEB Class 10 Urdu (Code 103).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "BSEB कक्षा 10 उर्दू (103) — OMR, मज़मून, ख़त, मुख़्तसर और तवील के अंक बताएँ।",
  "front_en": "State marks for OMR, Essay, Letter, Short, and Long sections.",
  "back_hi": "OMR = 50 अंक (100 में से 50) · मज़मून = 10 अंक · ख़त/दरख़्वास्त = 5 अंक · मुख़्तसर = 20 अंक (10×2) · तवील = 15 अंक (3×5) · कुल = 100 अंक।",
  "back_en": "OMR 50M + Essay 10M + Letter 5M + Short 20M (10x2) + Long 15M (3x5) = 100 Marks.",
  "pronunciation_hi": "प-चास + दस + पाँच + बीस + पं-द्रह = सौ अंक",
  "mnemonic_hi": "50 + (10 + 5 + 20 + 15) = 100 अंक!",
  "mnemonic_en": "50 OMR + (10 + 5 + 20 + 15 Subjective) = 100!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000002', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'दरख़्वास्त व तलख़ीस फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'दरख़्वास्त के 5 चरण और तलख़ीस का 1/3 नियम याद करें।',
    'Recall the 5 steps of a Darkhwast and the 1/3 rule of Talkhees.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दरख़्वास्त के 5 चरण और तलख़ीस (सारांश) का मुख्य नियम क्या है?",
  "front_en": "List the 5 parts of Darkhwast and the golden rule of Talkhees.",
  "back_hi": "दरख़्वास्त: (1) ब-ख़िदमत (2) मौज़ू (3) जनाब-ए-आली (4) नफ़्स-ए-मज़मून (5) फ़रमाँबरदार शागिर्द + तारीख़ · तलख़ीस: मूल का ठीक 1/3 हिस्सा + मुनासिब उनवान।",
  "back_en": "Darkhwast: Recipient -> Mauzu -> Janab-e-Aali -> Body -> Sign-off + Date · Talkhees: 1/3 length + crisp title.",
  "pronunciation_hi": "ब-ख़िद-मत · मौ-ज़ू · ज-ना-बे-आ-ली · तल्-ख़ीस",
  "mnemonic_hi": "ब-ख़िदमत + मौज़ू + जनाब-ए-आली = पूरे 5/5 अंक!",
  "mnemonic_en": "Ba-Khidmat + Mauzu + Janab-e-Aali = guaranteed 5/5!"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000003', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'इंशा अंग मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की उर्दू लेखन शब्दावली को स्तंभ B के सही कार्य से मिलाएँ:',
    'Match each Urdu composition term in Column A with its exact function in Column B:',
    NULL, NULL,
    'पत्र, निबंध और सारांश के मुख्य भागों को पहचानें।', 'Identify key elements of letters, essays, and precis.',
    'इम्तिहानगाह = निजी ख़त का शीर्ष, मौज़ू = दरख़्वास्त का विषय, तम्हीद = निबंध की प्रस्तावना, तलख़ीस = 1/3 सारांश।', 'All four terms align with their authentic composition roles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "उर्दू लेखन पदों का सही मिलान करें",
  "instruction_en": "Match Urdu writing terms to their roles",
  "pairs": [
    {
      "id": "u12-m1",
      "left_hi": "इम्तिहानगाह (امتحان گاہ)",
      "left_en": "Imtihangah",
      "right_hi": "बोर्ड में निजी ख़त का शीर्ष स्थान",
      "right_en": "Top heading for exam personal letters"
    },
    {
      "id": "u12-m2",
      "left_hi": "मौज़ू (موضوع)",
      "left_en": "Mauzu",
      "right_hi": "दरख़्वास्त का एक-पंक्ति विषय",
      "right_en": "One-line subject of an application"
    },
    {
      "id": "u12-m3",
      "left_hi": "तम्हीद (تمہید)",
      "left_en": "Tamheed",
      "right_hi": "मज़मून (निबंध) की प्रस्तावना",
      "right_en": "Opening introduction of an essay"
    },
    {
      "id": "u12-m4",
      "left_hi": "तलख़ीस (تلخیص)",
      "left_en": "Talkhees",
      "right_hi": "मूल अनुच्छेद का 1/3 सारांश",
      "right_en": "One-third precis with title"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000004', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'वाक्य निर्माण 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही वाक्य सजाएँ: "तलख़ीस मूल अनुच्छेद के एक-तिहाई शब्दों में लिखी जाती है"',
    'Assemble the core rule of Talkhees (precis writing):',
    NULL, NULL,
    '"तलख़ीस" से शुरू करें और "लिखी जाती है" अंत में रखें।', 'Start with "तलख़ीस" and conclude with "लिखी जाती है".',
    'सही वाक्य: "तलख़ीस मूल अनुच्छेद के एक-तिहाई शब्दों में लिखी जाती है"।', 'Correct sentence: "तलख़ीस मूल अनुच्छेद के एक-तिहाई शब्दों में लिखी जाती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "तलख़ीस के नियम पर शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the core rule of Talkhees",
  "grammar_formula": "तलख़ीस + मूल अनुच्छेद के + एक-तिहाई शब्दों में + लिखी जाती है",
  "tokens": [
    "तलख़ीस",
    "मूल",
    "अनुच्छेद",
    "के",
    "एक-तिहाई",
    "शब्दों",
    "में",
    "लिखी",
    "जाती",
    "है"
  ],
  "distractors": [
    "दोगुने",
    "ग़ज़ल"
  ],
  "correct_sentence": "तलख़ीस मूल अनुच्छेद के एक-तिहाई शब्दों में लिखी जाती है",
  "pronunciation_hi": "तल्-ख़ीस मूल अ-नु-च्छेद के एक-ति-हा-ई श-ब्दों में लि-खी जा-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000005', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'वाक्य निर्माण 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सही वाक्य सजाएँ: "दरख़्वास्त की शुरुआत ब-ख़िदमत जनाब हेडमास्टर साहब से होती है"',
    'Assemble the opening rule of a school Darkhwast:',
    NULL, NULL,
    '"दरख़्वास्त की शुरुआत" से वाक्य आरंभ करें।', 'Begin with "दरख़्वास्त की शुरुआत" and end with "होती है".',
    'सही वाक्य: "दरख़्वास्त की शुरुआत ब-ख़िदमत जनाब हेडमास्टर साहब से होती है"।', 'Correct sentence: "दरख़्वास्त की शुरुआत ब-ख़िदमत जनाब हेडमास्टर साहब से होती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दरख़्वास्त की शुरुआत पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Build the Darkhwast opening sentence",
  "grammar_formula": "दरख़्वास्त की शुरुआत + ब-ख़िदमत जनाब हेडमास्टर साहब + से होती है",
  "tokens": [
    "दरख़्वास्त",
    "की",
    "शुरुआत",
    "ब-ख़िदमत",
    "जनाब",
    "हेडमास्टर",
    "साहब",
    "से",
    "होती",
    "है"
  ],
  "distractors": [
    "वस्सलाम",
    "मक्ता"
  ],
  "correct_sentence": "दरख़्वास्त की शुरुआत ब-ख़िदमत जनाब हेडमास्टर साहब से होती है",
  "pronunciation_hi": "द-र-ख़्वा-स्त की शु-रु-आत ब-ख़िद-मत ज-नाब हेड-मा-स्टर सा-हब से हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000006', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'संदर्भ प्रयोगशाला (दरख़्वास्त)', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'हेडमास्टर को 5 दिन की छुट्टी की दरख़्वास्त के लिए सबसे सही औपचारिक उर्दू फ़ॉर्मेट चुनें:',
    'Choose the exact 5/5 formal Urdu layout for a leave application to the Principal:',
    NULL, NULL,
    'ब-ख़िदमत → मौज़ू → जनाब-ए-आली → मोअद्दबाना इल्तिमास → फ़रमाँबरदार शागिर्द क्रम खोजें।', 'Look for the authentic sequence from Ba-Khidmat through Farmanbardar Shagird.',
    'सही औपचारिक क्रम और आदरसूचक उर्दू शब्दावली ही दरख़्वास्त में पूरे 5/5 अंक दिलाती है।', 'Following the complete formal Urdu sequence secures full 5/5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB लेखन जाँच: आदर्श उर्दू दरख़्वास्त फ़ॉर्मेट (5 अंक)",
  "scene_title_en": "BSEB Rubric Check: Formal Urdu Darkhwast Layout (5 Marks)",
  "prompt_hi": "इनमें से कौन-सा प्रारूप पूरे 5/5 अंक दिलाएगा?",
  "prompt_en": "Which format earns full 5/5 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "प्यारे हेडमास्टर जी, मुझे कल घूमने जाना है इसलिए छुट्टी दो। तुम्हारा दोस्त।",
      "label_en": "Dear Headmaster, I want to go out tomorrow so give me leave. Your friend."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "बिना किसी विषय (मौज़ू), संबोधन या तारीख़ के सीधे एक पैराग्राफ़ लिखकर छोड़ देना।",
      "label_en": "Writing a plain paragraph without recipient, subject line, salutation, or date."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "केवल एक ग़ज़ल के चार शेर लिखकर नीचे अपना फ़ोन नंबर लिख देना।",
      "label_en": "Writing four Ghazal couplets and signing with a phone number."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "ब-ख़िदमत जनाब हेडमास्टर साहब → मौज़ू (5 दिन की रुख़्सत) → जनाब-ए-आली → गुज़ारिश-ए-ख़िदमत व मोअद्दबाना इल्तिमास → आपका फ़रमाँबरदार शागिर्द (अलिफ़-बे-जीम) + तारीख़।",
      "label_en": "Ba-Khidmat Janab Headmaster Sahab -> Mauzu (5-day leave) -> Janab-e-Aali -> Polite request -> Aap ka Farmanbardar Shagird (Alif-Be-Jeem) + Date."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000007', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'मज़मून अंक MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 उर्दू (कोड 103) के वार्षिक पेपर में मज़मून (निबंध) कितने अंक का होता है?',
    'How many marks are allotted to the Essay (Mazmoon) in BSEB Class 10 Urdu?',
    $json$[{"key":"A","text_hi":"5 अंक","text_en":"5 Marks"},{"key":"B","text_hi":"10 अंक","text_en":"10 Marks"},{"key":"C","text_hi":"2 अंक","text_en":"2 Marks"},{"key":"D","text_hi":"20 अंक","text_en":"20 Marks"}]$json$::jsonb, 'B',
    'सब्जेक्टिव खंड का पहला और सबसे बड़े अंक वाला प्रश्न (250–300 शब्द)।', 'The highest single-question mark allocation in Section B.',
    'BSEB कक्षा 10 उर्दू में मज़मून (निबंध) 10 अंक का होता है।', 'Mazmoon carries 10 marks in BSEB Class 10 Urdu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000008', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'निजी ख़त शीर्ष MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'बोर्ड परीक्षा में निजी ख़त लिखते समय ऊपर शहर के स्थान पर क्या लिखना सबसे सही है?',
    'What is the proper heading in place of your real city when writing a personal letter in a board exam?',
    $json$[{"key":"A","text_hi":"इम्तिहानगाह (امتحان گاہ)","text_en":"Imtihangah (Examination Hall)"},{"key":"B","text_hi":"अपना पूरा घरेलू पता व फ़ोन नंबर","text_en":"Full home address & phone number"},{"key":"C","text_hi":"मौज़ू","text_en":"Mauzu"},{"key":"D","text_hi":"ख़ातिमा","text_en":"Khatima"}]$json$::jsonb, 'A',
    'परीक्षा कक्ष के लिए प्रयुक्त पारंपरिक उर्दू शब्द।', 'Traditional Urdu word for Examination Hall.',
    'बोर्ड परीक्षा में निजी ख़त के ऊपर दाएँ कोने पर "इम्तिहानगाह" और तारीख़ लिखी जाती है।', 'Board candidates write "Imtihangah" and the exam date.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000009', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'तलख़ीस नियम MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'तलख़ीस (सारांश लेखन) मूल अनुच्छेद के लगभग कितने हिस्से में लिखी जाती है?',
    'Approximately what fraction of the original passage should a Talkhees (precis) be?',
    $json$[{"key":"A","text_hi":"दोगुना (2x)","text_en":"Double (2x)"},{"key":"B","text_hi":"पूरा का पूरा (100%)","text_en":"Full length (100%)"},{"key":"C","text_hi":"एक-तिहाई (1/3 हिस्सा)","text_en":"One-third (1/3)"},{"key":"D","text_hi":"तीन-चौथाई (3/4)","text_en":"Three-quarters (3/4)"}]$json$::jsonb, 'C',
    'जैसे 90 शब्दों के अनुच्छेद की तलख़ीस ~30 शब्दों में।', 'For example, 90 words condensed cleanly to ~30 words.',
    'आदर्श तलख़ीस मूल इक़्तिबास का लगभग एक-तिहाई (1/3) होती है और ऊपर एक सटीक उनवान लिखा जाता है।', 'An ideal Talkhees is roughly one-third of the original passage.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000010', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'दरख़्वास्त संबोधन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'प्रधानाध्यापक को लिखी जाने वाली उर्दू दरख़्वास्त में कौन-सा आदरसूचक संबोधन प्रयुक्त होता है?',
    'Which formal salutation is used in an Urdu application addressed to the Headmaster?',
    $json$[{"key":"A","text_hi":"अज़ीज़ दोस्त","text_en":"Azeez Dost"},{"key":"B","text_hi":"प्यारे भाई","text_en":"Pyare Bhai"},{"key":"C","text_hi":"वस्सलाम","text_en":"Wassalaam"},{"key":"D","text_hi":"जनाब-ए-आली (جنابِ عالی)","text_en":"Janab-e-Aali"}]$json$::jsonb, 'D',
    'विषय (मौज़ू) के ठीक नीचे लिखा जाने वाला औपचारिक सम्मान-शब्द।', 'Placed right below the Mauzu (subject) line.',
    'औपचारिक दरख़्वास्त में प्रधानाध्यापक या अधिकारी के लिए "जनाब-ए-आली" लिखा जाता है।', '"Janab-e-Aali" is the standard formal Urdu salutation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000011', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'क्रॉस-सिलेबस PYQ 1', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'क्रॉस-सिलेबस PYQ: "मज़हब नहीं सिखाता आपस में बैर रखना / हिंदी हैं हम वतन है हिंदोस्ताँ हमारा" — यह अमर शेर किसका है?',
    'Cross-syllabus PYQ: Who composed the immortal patriotic couplet "Mazhab nahin sikhata aapas mein bair rakhna..."?',
    $json$[{"key":"A","text_hi":"अल्लामा इक़बाल (علامہ اقبال)","text_en":"Allama Iqbal"},{"key":"B","text_hi":"सैयद मोहम्मद जाफ़री","text_en":"Syed Mohammad Jafri"},{"key":"C","text_hi":"मिर्ज़ा शौक़ लखनवी","text_en":"Mirza Shauq Lakhnavi"},{"key":"D","text_hi":"अमानत लखनवी","text_en":"Amanat Lakhnavi"}]$json$::jsonb, 'A',
    '"सारे जहाँ से अच्छा हिंदोस्ताँ हमारा" के रचयिता।', 'Author of "Sare Jahan Se Achha".',
    'यह अमर राष्ट्रीय एकता का शेर अल्लामा इक़बाल के "तराना-ए-हिंदी" से है।', 'This timeless couplet comes from Allama Iqbal’s Tarana-e-Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000012', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'Exam Pool: OMR मूल्यांकन नियम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'BSEB कक्षा 10 उर्दू के खंड अ में 100 वस्तुनिष्ठ प्रश्नों में से कितने प्रश्नों का उत्तर देना अनिवार्य है?',
    'Out of 100 objective questions in Section A of BSEB Class 10 Urdu, how many must a student answer?',
    $json$[{"key":"A","text_hi":"40 प्रश्न","text_en":"40 Questions"},{"key":"B","text_hi":"50 प्रश्न (50 × 1 = 50 अंक)","text_en":"50 Questions (50 Marks)"},{"key":"C","text_hi":"80 प्रश्न","text_en":"80 Questions"},{"key":"D","text_hi":"100 प्रश्न","text_en":"100 Questions"}]$json$::jsonb, 'B',
    '100 में से कोई भी 50 सबसे पक्के उत्तर।', 'Any 50 certain answers out of 100.',
    'खंड अ में 100 में से किन्हीं 50 प्रश्नों का उत्तर देना होता है (कुल 50 अंक)।', 'Students answer any 50 out of 100 MCQs for 50 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000013', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'Exam Pool: निबंध की प्रस्तावना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'मज़मून (निबंध) के सबसे पहले हिस्से यानी प्रस्तावना (भूमिका) को उर्दू में क्या कहते हैं?',
    'What is the introductory paragraph of an Urdu essay called?',
    $json$[{"key":"A","text_hi":"ख़ातिमा","text_en":"Khatima"},{"key":"B","text_hi":"मक्ता","text_en":"Maqta"},{"key":"C","text_hi":"तम्हीद (تمہید)","text_en":"Tamheed"},{"key":"D","text_hi":"रदीफ़","text_en":"Radeef"}]$json$::jsonb, 'C',
    'निबंध के 3 भाग: तम्हीद → नफ़्स-ए-मज़मून → ख़ातिमा।', 'The opening part before Nafs-e-Mazmoon and Khatima.',
    'निबंध की प्रस्तावना को उर्दू में "तम्हीद (تمہید)" कहते हैं।', 'The opening introduction of an Urdu Mazmoon is called Tamheed.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000014', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'Exam Pool: क्रॉस-सिलेबस PYQ 2', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'क्रॉस-सिलेबस PYQ: बिहार बोर्ड कक्षा 10 उर्दू (MIL) का आधिकारिक विषय कोड क्या है?',
    'What is the official BSEB Class 10 Urdu (MIL) subject code?',
    $json$[{"key":"A","text_hi":"101","text_en":"101"},{"key":"B","text_hi":"105","text_en":"105"},{"key":"C","text_hi":"113","text_en":"113"},{"key":"D","text_hi":"103","text_en":"103"}]$json$::jsonb, 'D',
    '101 हिंदी (MIL), 102 बांग्ला (MIL), और अगला कोड उर्दू (MIL) है।', '101 = Hindi, 102 = Bangla, 103 = Urdu (MIL).',
    'बिहार विद्यालय परीक्षा समिति (BSEB) में कक्षा 10 उर्दू (MIL) का आधिकारिक विषय कोड 103 है।', 'BSEB Class 10 Urdu (MIL) carries official subject code 103.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000015', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'मुख़्तसर सवाल (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'उर्दू में तलख़ीस (सारांश लेखन) करते समय किन दो मुख्य नियमों का पालन करना ज़रूरी है?',
    'State two essential rules to follow while writing an Urdu Talkhees (precis).',
    NULL, NULL,
    'एक-तिहाई (1/3) लंबाई और उपयुक्त शीर्षक (मुनासिब उनवान) + अपने सरल शब्द लिखें।', 'State the 1/3 word-limit rule and suitable title/own-words rule.',
    NULL, NULL,
    'उर्दू में **तलख़ीस (تلخیص)** लिखते समय दो मुख्य नियमों का पालन अनिवार्य है:
1. **एक-तिहाई (1/3) का नियम:** तलख़ीस हमेशा मूल अनुच्छेद के लगभग एक-तिहाई शब्दों में अपने सरल वाक्यों में लिखी जानी चाहिए।
2. **मुनासिब उनवान (उपयुक्त शीर्षक):** सारांश के ऊपर 2 से 4 शब्दों का एक सटीक और आकर्षक शीर्षक अवश्य लिखा जाना चाहिए।', 'Two essential rules for writing an Urdu **Talkhees (precis)** are:
1. **One-Third Rule:** Condense the passage to roughly **1/3** of its original length using your own simple sentences.
2. **Suitable Title (Munasib Unwaan):** Always provide a crisp 2–4 word heading reflecting the passage’s central theme.',
    $json$[{"cue_hi":"मूल अनुच्छेद का ठीक एक-तिहाई (1/3) सरल शब्दों में","cue_en":"1/3 length in own words"},{"cue_hi":"ऊपर 2–4 शब्दों का मुनासिब उनवान (शीर्षक)","cue_en":"Crisp title (Munasib Unwaan)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"1/3 लंबाई व अपने सरल शब्दों के नियम का उल्लेख","criterion_en":"States 1/3 length and own-words rule"},{"step_no":2,"marks":1,"criterion_hi":"उपयुक्त शीर्षक (मुनासिब उनवान) की अनिवार्यता लिखने पर","criterion_en":"Highlights mandatory suitable title"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000013-0012-4000-8000-000000000016', 'bseb-10-mil-ur', 'bseb-10-mil-ur-ch12', 'तवील सवाल — दरख़्वास्त/ख़त (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'अपने विद्यालय के प्रधानाध्यापक (हेडमास्टर साहब) को बीमारी के कारण 5 दिनों के अवकाश (रुख़्सत) के लिए एक आदर्श उर्दू दरख़्वास्त लिखें।',
    'Write a full-marks formal Urdu application (Darkhwast) to your school Headmaster requesting 5 days of sick leave.',
    NULL, NULL,
    'ब-ख़िदमत → मौज़ू → जनाब-ए-आली → कारण व तारीख़ें → मोअद्दबाना इल्तिमास → आपका फ़रमाँबरदार शागिर्द (अलिफ़-बे-जीम)।', 'Follow all 5 formal Darkhwast elements cleanly without real personal details.',
    NULL, NULL,
    '**ब-ख़िदमत जनाब हेडमास्टर साहब (بخدمت جناب ہیڈ ماسٹر صاحب)**
उच्च विद्यालय (इम्तिहानगाह), बिहार

**मौज़ू (موضوع):** बीमारी के कारण 5 दिनों की रुख़्सत (अवकाश) के सिलसिले में दरख़्वास्त।

**जनाब-ए-आली (جنابِ عالی),**
गुज़ारिश-ए-ख़िदमत है कि मैं आपके विद्यालय की कक्षा 10 का नियमित छात्र हूँ। कल शाम से मुझे तेज़ बुख़ार हो गया है और डॉक्टर ने मुझे 5 दिनों तक पूर्ण आराम करने की सलाह दी है। इसी कारण मैं विद्यालय आने में असमर्थ हूँ।

लिहाज़ा हुज़ूर से मोअद्दबाना इल्तिमास है कि मुझे आगामी 5 दिनों की रुख़्सत इनायत फ़रमाने की कृपा करें। इसके लिए मैं आपका सदैव शुक्रगुज़ार रहूँगा।

**आपका फ़रमाँबरदार शागिर्द (آپ کا فرماں بردار شاگرد)**
नाम: अलिफ़, बे, जीम (ا، ب، ج)
कक्षा: 10 · रोल नं.: XXXX · तारीख़: परीक्षा तिथि', '**Ba-Khidmat Janab Headmaster Sahab**
High School (Imtihangah), Bihar

**Mauzu (Subject):** Application for 5 days of sick leave.

**Janab-e-Aali,**
I humbly submit that I am a regular Class 10 student of your school. Since yesterday evening I have been down with high fever, and the doctor has advised 5 days of complete rest. Consequently, I am unable to attend classes.

Therefore, I respectfully request you (*Moaddabana Iltimas*) to kindly grant me 5 days of leave. I shall remain deeply grateful for your kindness.

**Aap ka Farmanbardar Shagird**
Name: Alif, Be, Jeem · Class: 10 · Date: Exam Date',
    $json$[{"cue_hi":"ब-ख़िदमत जनाब हेडमास्टर साहब + मौज़ू (विषय)","cue_en":"Recipient + Mauzu line"},{"cue_hi":"जनाब-ए-आली + गुज़ारिश-ए-ख़िदमत है कि...","cue_en":"Formal salutation & reason"},{"cue_hi":"लिहाज़ा मोअद्दबाना इल्तिमास है कि 5 दिन की रुख़्सत इनायत फ़रमाएँ","cue_en":"Polite request for 5 days leave"},{"cue_hi":"आपका फ़रमाँबरदार शागिर्द (अलिफ़-बे-जीम) + तारीख़","cue_en":"Sign-off (Alif-Be-Jeem) + Date"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शुद्ध आरंभ (ब-ख़िदमत) एवं स्पष्ट मौज़ू (विषय)","criterion_en":"Accurate recipient heading and Mauzu line"},{"step_no":2,"marks":1,"criterion_hi":"उचित आदरसूचक संबोधन (जनाब-ए-आली)","criterion_en":"Correct formal salutation"},{"step_no":3,"marks":2,"criterion_hi":"स्पष्ट कारण, 5 दिन की अवधि और विनम्र उर्दू निवेदन (नफ़्स-ए-मज़मून)","criterion_en":"Clear body explaining illness, 5 days, and polite request"},{"step_no":4,"marks":1,"criterion_hi":"सही समापन (फ़रमाँबरदार शागिर्द, अलिफ़-बे-जीम व तारीख़)","criterion_en":"Proper closing, anonymized signature, and date"}]$json$::jsonb,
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
