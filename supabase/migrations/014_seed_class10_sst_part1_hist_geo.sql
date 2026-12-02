-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Social Science (Part 1: History & Geography)
-- Subject ID: bseb-10-sst (BSEB Code 111)
-- Covers 7 Chapters: Ch 1, 2, 3 (upgraded) & Ch 6, 7, 8, 9 (new) — 7 Notes, 7 Lesson Plans, 112 Questions
-- Preserves ch1 reference IDs 10000000-0030-4000-8000-000000000001..0007 + dedicated namespace 10000014-0001..0009-*
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (BSEB Class 10 Social Science — History & Geography)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-sst-ch1', 'bseb-10-sst', 1, 'Nationalism in India & Champaran Satyagraha', 'भारत में राष्ट्रवाद एवं चम्पारण सत्याग्रह', 'Complete BSEB History mastery of Indian Nationalism (1915–1942): Bihar’s Champaran Satyagraha (1917), Rowlatt Act & Jallianwala Bagh (1919), Khilafat & Non-Cooperation (1920–22), Dandi March & Bihar’s Anti-Chowkidari movement (1930), Kisan Sabha (Swami Sahajanand Saraswati), and Quit India (1942).', 'भारतीय राष्ट्रीय आंदोलन (1915–1942) का संपूर्ण बिहार बोर्ड अध्ययन — बिहार का चम्पारण सत्याग्रह (1917), रॉलेट एक्ट व जलियांवाला बाग (1919), खिलाफत व असहयोग आंदोलन (1920–22), दांडी यात्रा व बिहार का चौकीदारी कर विरोध (1930), स्वामी सहजानंद सरस्वती का किसान आंदोलन एवं भारत छोड़ो (1942)।', 12, 24, true),
  ('bseb-10-sst-ch2', 'bseb-10-sst', 2, 'Rise of Nationalism in Europe', 'यूरोप में राष्ट्रवाद का उदय', 'Complete BSEB History coverage of European Nationalism: French Revolution (1789), Napoleon, Vienna Congress & Metternich Era (1815–48), 1830 & 1848 Revolutions, Greek Independence, Unification of Italy (Mazzini, Cavour, Garibaldi) and Germany (Zollverein, Bismarck’s Blood & Iron, Sedan 1870, Frankfurt Treaty 1871).', 'यूरोप में राष्ट्रवाद का संपूर्ण बिहार बोर्ड अध्ययन — फ्रांसीसी क्रांति (1789), नेपोलियन, वियना सम्मेलन व मेटरनिख युग (1815–48), 1830 व 1848 की क्रांतियाँ, यूनान की स्वतंत्रता, इटली का एकीकरण (मेजिनी, कावूर, गैरीबाल्डी) तथा जर्मनी का एकीकरण (जालवेरीन, बिस्मार्क की रक्त-लौह नीति, सेडॉन युद्ध 1870, फ्रैंकफर्ट संधि 1871)।', 10, 22, true),
  ('bseb-10-sst-ch3', 'bseb-10-sst', 3, 'Resources & Bihar Geography', 'संसाधन एवं बिहार का भूगोल', 'Complete BSEB Geography mastery of Resources, Conservation (Rio 1992, Sustainable Development), Soil types & Terrace farming, Water & Multipurpose River Valley Projects (Kosi, Gandak, Sone), Forests & Wildlife (Valmiki Tiger Reserve, Kawar Lake), and Bihar’s rivers, soils & minerals.', 'संसाधन एवं बिहार भूगोल का संपूर्ण बिहार बोर्ड अध्ययन — संसाधन वर्गीकरण व संरक्षण (रियो सम्मेलन 1992, सतत विकास), मृदा प्रकार व सोपानी कृषि, जल संसाधन व नदी घाटी परियोजनाएँ (कोसी, गंडक, सोन), वन्यजीव (वाल्मीकि टाइगर रिज़र्व, काँवर झील) तथा बिहार की नदियाँ व खनिज।', 10, 24, true),
  ('bseb-10-sst-ch6', 'bseb-10-sst', 6, 'Socialism, Russian Revolution (1917) & Indo-China Nationalist Movement', 'समाजवाद, साम्यवाद एवं हिन्द-चीन में राष्ट्रवादी आंदोलन', 'Complete BSEB History coverage of SCERT Ch 2 & Ch 3: Utopian vs Scientific Socialism (Karl Marx, Das Kapital 1867), Russian Revolution (Bloody Sunday 1905, Bolshevik Revolution Nov 1917, Lenin’s NEP 1921, Trotsky’s Red Army), and Indo-China Nationalism (Vietnam-Laos-Cambodia, Angkor Wat, Ho Chi Minh, Dien Bien Phu 1954, Geneva Accord, My Lai, Vietnam Unification 1975).', 'SCERT बिहार इतिहास पाठ 2 व 3 का संपूर्ण अध्ययन — स्वप्नदर्शी बनाम वैज्ञानिक समाजवाद (कार्ल मार्क्स, दास कैपिटल 1867), रूसी क्रांति (खूनी रविवार 1905, बोल्शेविक क्रांति नवंबर 1917, लेनिन की नई आर्थिक नीति 1921, लाल सेना) तथा हिन्द-चीन में राष्ट्रवाद (अंकोरवाट मंदिर, हो-ची-मिन्ह, दियन बियन फू 1954, जेनेवा समझौता, वियतनाम एकीकरण 1975)।', 10, 24, true),
  ('bseb-10-sst-ch7', 'bseb-10-sst', 7, 'Industrialization, Urbanization, Globalization & Print Culture', 'अर्थव्यवस्था, आजीविका, शहरीकरण एवं प्रेस-संस्कृति', 'Complete BSEB History coverage of SCERT Ch 5–8: Industrial Revolution (Spinning Jenny, Safety Lamp, TISCO 1907, Factory Act 1881), Urbanization & Patna (Golghar 1786, Garden City), Silk Route, Girmitiya Labour from Bihar, 1929 Depression, Bretton Woods (1944), and Print Culture (Gutenberg, Vernacular Press Act 1878, Indian Press).', 'SCERT बिहार इतिहास पाठ 5 से 8 का संपूर्ण अध्ययन — औद्योगीकरण (स्पिनिंग जेनी, सेफ्टी लैंप, टिस्को 1907, फैक्ट्री एक्ट 1881), शहरीकरण व पटना (गोलघर 1786, गार्डन सिटी), रेशम मार्ग, बिहार के गिरमिटिया मज़दूर, 1929 महामंदी, ब्रेटन वुड्स (1944) तथा प्रेस-संस्कृति (गुटेनबर्ग, वर्नाक्युलर प्रेस एक्ट 1878, भारतीय समाचारपत्र)।', 10, 24, true),
  ('bseb-10-sst-ch8', 'bseb-10-sst', 8, 'Agriculture, Minerals, Energy Resources & Manufacturing Industries', 'कृषि, खनिज, ऊर्जा संसाधन एवं निर्माण उद्योग', 'Complete BSEB Geography mastery of SCERT Units 2–4 & Bihar Economy: Rabi/Kharif/Zaid crops, Bihar’s Shahi Litchi & Makhana, Iron/Manganese/Bauxite/Mica/Limestone, Coal types, Digboi & Barauni Refinery, Tarapur Nuclear & Kahalgaon Thermal plants, Cotton/Steel/Cement/IT industries, Bhopal Gas Tragedy (1984), and Bihar’s Jamalpur & Bhagalpur industries.', 'SCERT बिहार भूगोल इकाई 2, 3, 4 व बिहार उद्योग का संपूर्ण अध्ययन — रबी-खरीफ-जायद फसलें, बिहार की शाही लीची व मखाना, लौह-मैंगनीज़-बॉक्साइट-अभ्रक-चूनापत्थर, कोयला प्रकार, डिगबोई व बरौनी रिफाइनरी, तारापुर व कहलगाँव ऊर्जा केंद्र, लौह-इस्पात/सूती/सीमेंट/IT उद्योग, भोपाल गैस त्रासदी (1984) तथा जमालपुर व भागलपुर उद्योग।', 10, 24, true),
  ('bseb-10-sst-ch9', 'bseb-10-sst', 9, 'Transport, Communication, Trade & Map Studies', 'परिवहन, संचार, व्यापार एवं मानचित्र अध्ययन', 'Complete BSEB Geography mastery of SCERT Units 5 & 6: Golden Quadrilateral, GT Road (Sher Shah Suri), Indian Railways (1853) & East Central Railway Hajipur (Bihar), NW-1 Ganga (Prayagraj–Haldia), Major Ports, 8 Postal Zones, Falta SEZ, and Map Relief Representation (Contour Lines, Hachures by Lehmann, Hill Shading, Layer Colours, Spot Height & Bench Mark).', 'SCERT बिहार भूगोल इकाई 5 व 6 का संपूर्ण अध्ययन — स्वर्णिम चतुर्भुज, जी.टी. रोड (शेरशाह सूरी), भारतीय रेल (1853) व पूर्व मध्य रेलवे हाजीपुर (बिहार), राष्ट्रीय जलमार्ग-1 गंगा (प्रयागराज–हल्दिया), प्रमुख बंदरगाह, 8 डाक क्षेत्र, फाल्टा SEZ तथा मानचित्र अध्ययन में उच्चावच निरूपण (समोच्च रेखाएँ, हैश्यूर विधि — लेहमान, पर्वतीय छायाकरण, रंग विधि व तल चिह्न)।', 10, 22, true)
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
-- CHAPTER 1: BSEB-10-SST-CH1 — Nationalism in India & Champaran Satyagraha
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारत में राष्ट्रवाद एवं बिहार का चम्पारण सत्याग्रह",
  "title_en": "30-Second Mindmap: Nationalism in India & Bihar’s Champaran Satyagraha",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst1-root",
    "label_hi": "भारत में राष्ट्रवाद (1915–1942)",
    "label_en": "Indian Nationalism (1915–1942)",
    "subtitle_hi": "चम्पारण सत्याग्रह से भारत छोड़ो आंदोलन तक",
    "subtitle_en": "From Champaran Satyagraha to Quit India Movement"
  },
  "branches": [
    {
      "id": "sst1-b1",
      "label_hi": "1. चम्पारण सत्याग्रह (1917 — बिहार)",
      "label_en": "1. Champaran Satyagraha (1917 — Bihar)",
      "color": "#B45309",
      "children": [
        {
          "id": "sst1-b1a",
          "label_hi": "तिनकठिया प्रथा: 1 बीघा (20 कट्ठा) के 3 कट्ठे (3/20) पर जबरन नील की खेती",
          "label_en": "Tinkathia System: Forced indigo cultivation on 3/20 of peasant land"
        },
        {
          "id": "sst1-b1b",
          "label_hi": "राजकुमार शुक्ल (लखनऊ 1916) ने गांधीजी को चम्पारण बुलाया; डॉ. राजेंद्र प्रसाद जुड़े",
          "label_en": "Raj Kumar Shukla invited Gandhi at Lucknow (1916); Dr. Rajendra Prasad joined"
        },
        {
          "id": "sst1-b1c",
          "label_hi": "चम्पारण कृषि अधिनियम (1918): तिनकठिया समाप्त, 25% अवैध वसूली वापस",
          "label_en": "Champaran Agrarian Act (1918): Tinkathia abolished, 25% illegal dues refunded"
        }
      ]
    },
    {
      "id": "sst1-b2",
      "label_hi": "2. 1919 का संकट व असहयोग (1920–22)",
      "label_en": "2. 1919 Crisis & Non-Cooperation (1920–22)",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst1-b2a",
          "label_hi": "रॉलेट एक्ट (मार्च 1919): बिना मुकदमे 2 साल जेल (न अपील, न वकील, न दलील)",
          "label_en": "Rowlatt Act (Mar 1919): 2-year jail without trial (Black Law)"
        },
        {
          "id": "sst1-b2b",
          "label_hi": "जलियांवाला बाग (13 अप्रैल 1919): जनरल डायर; टैगोर ने नाइटहुड त्यागी",
          "label_en": "Jallianwala Bagh (13 Apr 1919): Gen. Dyer; Tagore renounced Knighthood"
        },
        {
          "id": "sst1-b2c",
          "label_hi": "असहयोग (1920) व बिहार विद्यापीठ (1921); चौरी-चौरा (5 फरवरी 1922) से स्थगन",
          "label_en": "Non-Cooperation (1920) & Bihar Vidyapeeth (1921); halted after Chauri Chaura (1922)"
        }
      ]
    },
    {
      "id": "sst1-b3",
      "label_hi": "3. सविनय अवज्ञा व 1930 के दशक के समझौते",
      "label_en": "3. Civil Disobedience & 1930s Pacts",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst1-b3a",
          "label_hi": "साइमन कमीशन (1928) विरोध व लाहौर अधिवेशन (1929 — पूर्ण स्वराज, नेहरू)",
          "label_en": "Simon Commission (1928) protest & Lahore Congress (1929 — Purna Swaraj)"
        },
        {
          "id": "sst1-b3b",
          "label_hi": "दांडी मार्च (12 मार्च – 6 अप्रैल 1930) व बिहार में चौकीदारी कर विरोधी आंदोलन",
          "label_en": "Dandi March (12 Mar – 6 Apr 1930) & Bihar’s Anti-Chowkidari Tax movement"
        },
        {
          "id": "sst1-b3c",
          "label_hi": "गांधी-इरविन समझौता (5 मार्च 1931) एवं पूना पैक्ट (सितंबर 1932 — गांधी-अंबेडकर)",
          "label_en": "Gandhi-Irwin Pact (5 Mar 1931) & Poona Pact (Sept 1932 — Gandhi-Ambedkar)"
        }
      ]
    },
    {
      "id": "sst1-b4",
      "label_hi": "4. किसान-मजदूर आंदोलन व भारत छोड़ो (1942)",
      "label_en": "4. Peasant-Worker Movements & Quit India (1942)",
      "color": "#059669",
      "children": [
        {
          "id": "sst1-b4a",
          "label_hi": "बिहार प्रांतीय किसान सभा (1929) व अखिल भारतीय किसान सभा (1936): स्वामी सहजानंद",
          "label_en": "Bihar (1929) & All India Kisan Sabha (1936) led by Swami Sahajanand Saraswati"
        },
        {
          "id": "sst1-b4b",
          "label_hi": "गदर पार्टी (1913, लाला हरदयाल), AITUC (1920), स्वराज पार्टी (1923)",
          "label_en": "Ghadar Party (1913, Lala Hardayal), AITUC (1920), Swaraj Party (1923)"
        },
        {
          "id": "sst1-b4c",
          "label_hi": "भारत छोड़ो (8 अगस्त 1942 — करो या मरो) व 11 अगस्त पटना सचिवालय के 7 छात्र शहीद",
          "label_en": "Quit India (8 Aug 1942 — Do or Die) & 11 Aug Patna Secretariat 7 Student Martyrs"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst1-sec1-champaran",
    "order": 1,
    "heading_hi": "1. बिहार की धरती से सत्याग्रह का उदय: चम्पारण सत्याग्रह (1917)",
    "heading_en": "1. Rise of Satyagraha from Bihar’s Soil: Champaran Satyagraha (1917)",
    "analogy_hi": "मान लीजिए आपके परिवार के पास 1 बीघा (20 कट्ठा) सबसे उपजाऊ खेत है और बाहर से आया एक ठेकेदार जबरन कहे — \"अपने खेत के सबसे अच्छे 3 कट्ठे पर सिर्फ़ नील बोओ, चाहे ज़मीन बंजर हो जाए और दाम मैं अपनी मर्ज़ी से कौड़ियों में दूँगा!\" यही शोषण **तिनकठिया प्रणाली (3/20 भाग)** था। पश्चिम चम्पारण के मुरली भरहवा गाँव के किसान **राजकुमार शुक्ल** ने हार नहीं मानी और लखनऊ कांग्रेस (1916) में जाकर महात्मा गांधी को बिहार बुलाया।",
    "analogy_en": "Imagine your family owns 1 bigha (20 kathas) of fertile farmland and an outside planter forces you to grow indigo on the best 3 kathas (3/20), exhausting the soil while paying almost nothing. That was the **Tinkathia System**. Determined peasant **Raj Kumar Shukla** from West Champaran followed Mahatma Gandhi from the 1916 Lucknow Congress until Gandhi reached Bihar in April 1917.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "चम्पारण सत्याग्रह (1917) — शोषण से कानूनन विजय तक",
      "title_en": "Champaran Satyagraha (1917) — From Exploitation to Legal Victory",
      "direction": "LR",
      "steps": [
        {
          "id": "c1",
          "label_hi": "तिनकठिया प्रथा",
          "label_en": "Tinkathia System",
          "detail_hi": "20 कट्ठे में 3 कट्ठे पर जबरन नील खेती व अवैध तवान",
          "detail_en": "Forced indigo on 3/20 land & illegal dues",
          "accent": "slate"
        },
        {
          "id": "c2",
          "label_hi": "राजकुमार शुक्ल (1916)",
          "label_en": "Raj Kumar Shukla (1916)",
          "detail_hi": "लखनऊ अधिवेशन में गांधीजी को चम्पारण आमंत्रित किया",
          "detail_en": "Invited Gandhi at Lucknow Congress",
          "accent": "amber"
        },
        {
          "id": "c3",
          "label_hi": "अप्रैल 1917: मोतिहारी-बेतिया",
          "label_en": "Apr 1917: Motihari-Bettiah",
          "detail_hi": "डॉ. राजेंद्र प्रसाद, ब्रजकिशोर व अनुग्रह बाबू साथ जुड़े",
          "detail_en": "Dr. Rajendra Prasad & Bihar leaders joined",
          "accent": "indigo"
        },
        {
          "id": "c4",
          "label_hi": "चम्पारण कृषि कानून (1918)",
          "label_en": "Champaran Act (1918)",
          "detail_hi": "तिनकठिया समाप्त और 25% अवैध लगान वापस",
          "detail_en": "Tinkathia abolished & 25% dues refunded",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "c1",
          "to": "c2"
        },
        {
          "from": "c2",
          "to": "c3"
        },
        {
          "from": "c3",
          "to": "c4"
        }
      ]
    },
    "concept_md_hi": "### प्रथम विश्व युद्ध (1914–1918) और भारतीय राष्ट्रवाद का उभार\nप्रथम विश्व युद्ध के दौरान ब्रिटिश सरकार ने भारत पर भारी **रक्षा व्यय**, नया **आयकर (Income Tax)**, आवश्यक वस्तुओं की दोगुनी महँगाई और गाँवों में जबरन सैन्य भर्ती थोप दी। इससे आम भारतीयों में गहरा असंतोष फैला।\n\n### चम्पारण सत्याग्रह (अप्रैल 1917) — गांधीजी की प्रथम प्रयोगशाला\n- **पृष्ठभूमि:** यूरोपीय नीलहे बागान मालिकों ने बिहार के चम्पारण के किसानों को **तिनकठिया अनुबंध** (प्रति बीघा 3 कट्ठा यानी 3/20 भूमि पर नील) में जकड़ रखा था। जर्मनी में कृत्रिम रासायनिक रंग बनने के बाद नील की माँग घट गई, तो बागान मालिकों ने किसानों से मुक्ति के बदले भारी **शरहबेशी (लगान वृद्धि)** और **तवान (मुआवज़ा)** वसूलना शुरू कर दिया।\n- **बिहार के प्रमुख सहयोगी:** महात्मा गांधी के साथ **डॉ. राजेंद्र प्रसाद**, ब्रजकिशोर प्रसाद, अनुग्रह नारायण सिन्हा, मज़हरुल हक और आचार्य जे.बी. कृपलानी ने हज़ारों किसानों के बयान दर्ज किए।\n- **ऐतिहासिक परिणाम:** ब्रिटिश सरकार को **चम्पारण एग्रेरियन कमिटी** बनानी पड़ी जिसमें गांधीजी भी सदस्य थे। **चम्पारण कृषि अधिनियम (1918)** के तहत तिनकठिया प्रथा हमेशा के लिए समाप्त हो गई। इसके बाद गांधीजी ने **खेड़ा (1918)** और **अहमदाबाद मिल मज़दूर (1918)** सत्याग्रह भी जीते।",
    "concept_md_en": "### First World War (1914–1918) & Rise of Mass Nationalism\nWorld War I brought soaring British war taxes, doubled prices of essential goods, and forced village recruitment, creating deep resentment across India.\n\n### Champaran Satyagraha (April 1917) — Gandhi’s First Indian Laboratory\n- **Background:** European indigo planters trapped Champaran peasants under the **Tinkathia contract** (forced indigo on 3 kathas out of 20 per bigha). When German synthetic dyes lowered indigo demand, planters demanded heavy illegal **tawan (compensation)** and rent hikes to release farmers.\n- **Key Bihar Leaders:** Alongside Mahatma Gandhi, **Dr. Rajendra Prasad**, Brajkishore Prasad, Anugrah Narayan Sinha, Mazharul Haq, and Acharya J.B. Kripalani recorded thousands of peasant statements.\n- **Outcome:** The British formed the **Champaran Agrarian Committee** (with Gandhi as a member) and passed the **Champaran Agrarian Act (1918)** abolishing Tinkathia and refunding 25% of illegal exactions. Gandhi soon led successful struggles in **Kheda (1918)** and **Ahmedabad (1918)**.",
    "exam_tip_hi": "BSEB का सबसे पसंदीदा प्रश्न: \"तिनकठिया प्रणाली किन पर लागू थी?\" उत्तर — **किसानों (चम्पारण के नील किसानों) पर**। और \"गांधीजी को चम्पारण किसने बुलाया?\" उत्तर — **राजकुमार शुक्ल**।",
    "exam_tip_en": "Top repeated BSEB MCQ: \"Upon whom was Tinkathia imposed?\" Answer — **Peasants (Champaran indigo farmers)**. \"Who invited Gandhi to Champaran?\" Answer — **Raj Kumar Shukla**.",
    "glossary_terms": [
      {
        "term_hi": "तिनकठिया प्रणाली",
        "term_en": "Tinkathia System",
        "pronunciation_hi": "तिन-कठि-या प्र-णा-ली",
        "definition_hi": "चम्पारण के किसानों से 1 बीघा (20 कट्ठा) के 3 कट्ठे (3/20 भाग) पर जबरन नील की खेती कराने की औपनिवेशिक प्रथा।",
        "definition_en": "Colonial system forcing Champaran peasants to cultivate indigo on 3/20 (3 kathas per bigha) of their land."
      },
      {
        "term_hi": "सत्याग्रह",
        "term_en": "Satyagraha",
        "pronunciation_hi": "स-त्या-ग्रह",
        "definition_hi": "सत्य की नैतिक शक्ति और अहिंसा के बल पर अन्याय का शांतिपूर्ण प्रतिरोध करने की गांधीवादी पद्धति।",
        "definition_en": "Gandhian method of peaceful resistance against injustice rooted in truth and non-violence."
      }
    ],
    "quick_check": {
      "q_hi": "चम्पारण सत्याग्रह के बाद तिनकठिया प्रथा किस वर्ष के अधिनियम से समाप्त हुई?",
      "q_en": "Under which year’s Act was the Tinkathia system abolished after Champaran Satyagraha?",
      "answer_hi": "चम्पारण कृषि अधिनियम, 1918 (जिसके तहत अवैध वसूली का 25% भी किसानों को लौटाया गया)।",
      "answer_en": "Champaran Agrarian Act, 1918 (which also refunded 25% of illegal exactions to peasants)."
    }
  },
  {
    "id": "sst1-sec2-timeline",
    "order": 2,
    "heading_hi": "2. 1919 से 1942 तक स्वतंत्रता संग्राम की मास्टर समय-रेखा",
    "heading_en": "2. Master Freedom Struggle Timeline (1919–1942)",
    "analogy_hi": "इतिहास की तारीखें अलग-अलग रटने से परीक्षा हॉल में उलझ जाती हैं। इन्हें एक **धारावाहिक कहानी** की तरह देखें: 1917 (चम्पारण की जीत) के बाद अंग्रेज़ घबराए तो 1919 में काला कानून (रॉलेट एक्ट) लाए, विरोध में 1920 में असहयोग हुआ, 1930 में नमक कानून टूटा और 1942 में \"अंग्रेज़ों भारत छोड़ो\" गूँज उठा!",
    "analogy_en": "Memorising isolated dates causes exam confusion. Read them as one **connected storyline**: after Champaran (1917), frightened British rulers passed the Rowlatt Act (1919), sparking Non-Cooperation (1920), Dandi March (1930), and finally Quit India (1942)!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारतीय राष्ट्रीय आंदोलन के प्रमुख मील के पत्थर (1915–1942)",
      "title_en": "Major Milestones of the Indian National Movement (1915–1942)",
      "events": [
        {
          "year": "1915",
          "title_hi": "गांधीजी का भारत आगमन",
          "title_en": "Gandhi Returns to India",
          "detail_hi": "9 जनवरी 1915 को दक्षिण अफ्रीका से भारत लौटे; साबरमती आश्रम स्थापित किया।",
          "detail_en": "Returned from South Africa on 9 January 1915; founded Sabarmati Ashram."
        },
        {
          "year": "1917",
          "title_hi": "चम्पारण सत्याग्रह (बिहार)",
          "title_en": "Champaran Satyagraha (Bihar)",
          "detail_hi": "राजकुमार शुक्ल के बुलावे पर तिनकठिया के विरुद्ध पहला सफल सत्याग्रह।",
          "detail_en": "First successful Satyagraha in India against Tinkathia.",
          "highlight": true
        },
        {
          "year": "1919",
          "title_hi": "रॉलेट एक्ट व जलियांवाला बाग",
          "title_en": "Rowlatt Act & Jallianwala Bagh",
          "detail_hi": "13 अप्रैल 1919 अमृतसर नरसंहार (जनरल डायर); टैगोर ने नाइटहुड, गांधी ने कैसर-ए-हिंद लौटाई।",
          "detail_en": "13 April 1919 Amritsar massacre by Gen. Dyer; Tagore renounced Knighthood.",
          "highlight": true
        },
        {
          "year": "1920",
          "title_hi": "असहयोग व खिलाफत आंदोलन",
          "title_en": "Non-Cooperation & Khilafat",
          "detail_hi": "नागपुर कांग्रेस स्वीकृति; फरवरी 1921 में पटना में बिहार विद्यापीठ की स्थापना।",
          "detail_en": "Adopted at Nagpur Congress; Bihar Vidyapeeth founded in Patna (Feb 1921)."
        },
        {
          "year": "1922",
          "title_hi": "चौरी-चौरा कांड (5 फ़रवरी)",
          "title_en": "Chauri Chaura Incident (5 Feb)",
          "detail_hi": "गोरखपुर थाने में 22 पुलिसकर्मियों की मृत्यु के बाद गांधीजी ने असहयोग स्थगित किया।",
          "detail_en": "Police station burnt in Gorakhpur; Gandhi suspended Non-Cooperation."
        },
        {
          "year": "1929",
          "title_hi": "लाहौर कांग्रेस — पूर्ण स्वराज",
          "title_en": "Lahore Congress — Purna Swaraj",
          "detail_hi": "जवाहरलाल नेहरू की अध्यक्षता में 26 जनवरी 1930 को प्रथम स्वतंत्रता दिवस का संकल्प।",
          "detail_en": "Under J.L. Nehru, pledged Complete Independence on 26 January 1930."
        },
        {
          "year": "1930",
          "title_hi": "दांडी मार्च व सविनय अवज्ञा",
          "title_en": "Dandi March & Civil Disobedience",
          "detail_hi": "12 मार्च – 6 अप्रैल 1930 (78 अनुयायी, 240 मील); बिहार में चौकीदारी कर विरोध।",
          "detail_en": "12 Mar – 6 Apr 1930 (78 volunteers, 240 miles); Anti-Chowkidari movement in Bihar.",
          "highlight": true
        },
        {
          "year": "1942",
          "title_hi": "भारत छोड़ो व पटना सचिवालय शहीद",
          "title_en": "Quit India & Patna Martyrs",
          "detail_hi": "8 अगस्त को \"करो या मरो\"; 11 अगस्त 1942 को पटना सचिवालय पर 7 छात्र शहीद हुए।",
          "detail_en": "8 Aug \"Do or Die\"; 7 Bihar students martyred hoisting Tricolour at Patna Secretariat (11 Aug).",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### 1919 का काला कानून (रॉलेट एक्ट) एवं जलियांवाला बाग नरसंहार\n- **रॉलेट एक्ट (मार्च 1919):** न्यायाधीश सिडनी रॉलेट की अध्यक्षता में बने इस कानून के अनुसार सरकार किसी भी भारतीय को संदेह मात्र पर **बिना मुकदमे 2 वर्ष तक जेल** में रख सकती थी। इसे **\"न अपील, न वकील, न दलील\"** कहा गया।\n- **जलियांवाला बाग (13 अप्रैल 1919):** डॉ. सत्यपाल और डॉ. सैफुद्दीन किचलू की गिरफ्तारी के विरोध में अमृतसर के जलियांवाला बाग में बैसाखी के दिन शांतिपूर्ण सभा पर **जनरल ओ’ डायर** ने अंधाधुंध गोलियाँ चलवा दीं। इसके विरोध में **रवींद्रनाथ टैगोर** ने **नाइटहुड (सर)** और महात्मा गांधी ने **कैसर-ए-हिंद** की उपाधि लौटा दी। सरकार ने जाँच के लिए **हंटर समिति** गठित की।\n\n### खिलाफत (1919–20) और असहयोग आंदोलन (1920–22)\nतुर्की के खलीफा के सम्मान की रक्षा के लिए **अली बंधुओं (मोहम्मद अली व शौकत अली)** ने खिलाफत आंदोलन चलाया। गांधीजी ने इसे हिंदू-मुस्लिम एकता का सुनहरा अवसर मानकर **1 अगस्त 1920** को असहयोग आंदोलन शुरू किया। बिहार में **मज़हरुल हक** ने पटना में **सदाकत आश्रम** बनाया और **6 फरवरी 1921** को गांधीजी ने **बिहार विद्यापीठ** की स्थापना की। परंतु **5 फरवरी 1922** को गोरखपुर के **चौरी-चौरा** में हिंसक घटना होने से आहत होकर गांधीजी ने **12 फरवरी 1922** को आंदोलन वापस ले लिया।",
    "concept_md_en": "### Rowlatt Act (1919) & Jallianwala Bagh Massacre\n- **Rowlatt Act (March 1919):** Drafted under Justice Sydney Rowlatt, it allowed **2-year detention without trial** on mere suspicion (\"No appeal, no lawyer, no argument\").\n- **Jallianwala Bagh (13 April 1919):** Peaceful citizens gathered on Baisakhi in Amritsar protesting the arrest of Dr. Satyapal and Dr. Saifuddin Kitchlew were fired upon by **General Dyer**. In protest, **Rabindranath Tagore** returned **Knighthood** and Gandhi returned **Kaiser-i-Hind**. The British appointed the **Hunter Committee**.\n\n### Khilafat (1919–20) & Non-Cooperation Movement (1920–22)\nLed by the **Ali Brothers (Mohammad Ali & Shaukat Ali)** to protect the Turkish Khalifa, Khilafat united with Gandhi’s **Non-Cooperation Movement (1 August 1920)**. In Bihar, **Mazharul Haq** established **Sadaqat Ashram** and Gandhi inaugurated **Bihar Vidyapeeth (6 Feb 1921)**. Following violence at **Chauri Chaura (5 February 1922)**, Gandhi suspended the movement on **12 February 1922**.",
    "exam_tip_hi": "उपाधि वापसी का अंतर पक्का याद रखें: **रवींद्रनाथ टैगोर = नाइटहुड (सर)**, जबकि **महात्मा गांधी = कैसर-ए-हिंद**। और जाँच समिति = **हंटर कमिटी**।",
    "exam_tip_en": "Keep title returns distinct: **Rabindranath Tagore = Knighthood**, **Mahatma Gandhi = Kaiser-i-Hind**, and inquiry body = **Hunter Committee**.",
    "glossary_terms": [
      {
        "term_hi": "रॉलेट एक्ट",
        "term_en": "Rowlatt Act",
        "pronunciation_hi": "रॉ-लेट एक्ट",
        "definition_hi": "मार्च 1919 का दमनकारी ब्रिटिश कानून जिसके तहत बिना मुकदमे 2 वर्ष तक कारावास दिया जा सकता था।",
        "definition_en": "Repressive March 1919 British Act permitting 2-year imprisonment without trial."
      },
      {
        "term_hi": "खिलाफत आंदोलन",
        "term_en": "Khilafat Movement",
        "pronunciation_hi": "खि-ला-फत आन-दो-लन",
        "definition_hi": "1919–20 में अली बंधुओं द्वारा तुर्की के खलीफा की सत्ता की रक्षा हेतु चलाया गया आंदोलन।",
        "definition_en": "1919–20 movement led by the Ali Brothers to defend the authority of the Turkish Khalifa."
      }
    ],
    "quick_check": {
      "q_hi": "असहयोग आंदोलन को अचानक किस घटना के कारण 1922 में स्थगित करना पड़ा?",
      "q_en": "Which 1922 incident forced Mahatma Gandhi to suspend the Non-Cooperation Movement?",
      "answer_hi": "5 फ़रवरी 1922 को उत्तर प्रदेश के गोरखपुर जिले के चौरी-चौरा थाने में हुई हिंसक घटना।",
      "answer_en": "The violent Chauri Chaura police station incident in Gorakhpur on 5 February 1922."
    }
  },
  {
    "id": "sst1-sec3-comparison",
    "order": 3,
    "heading_hi": "3. असहयोग बनाम सविनय अवज्ञा आंदोलन एवं 1930–32 के प्रमुख समझौते",
    "heading_en": "3. Non-Cooperation vs Civil Disobedience & Key 1930–32 Pacts",
    "analogy_hi": "असहयोग और सविनय अवज्ञा में अंतर समझना बेहद आसान है: अगर कोई अन्यायी दुकानदार है तो **उसकी दुकान से सामान न खरीदना = असहयोग**, और यदि वह गलत नियम थोपे तो **शांतिपूर्वक उस गलत नियम को मानने से इनकार कर देना = सविनय अवज्ञा**!",
    "analogy_en": "Distinguishing the two movements is simple: refusing to buy from an unfair ruler’s shop is **Non-Cooperation**, while peacefully breaking an unjust law itself (like making salt or refusing Chowkidari tax) is **Civil Disobedience**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "असहयोग आंदोलन (1920–22) बनाम सविनय अवज्ञा आंदोलन (1930–34)",
      "title_en": "Non-Cooperation Movement (1920–22) vs Civil Disobedience Movement (1930–34)",
      "headers_hi": [
        "तुलना का आधार",
        "असहयोग आंदोलन (1920–22)",
        "सविनय अवज्ञा आंदोलन (1930–34)"
      ],
      "headers_en": [
        "Basis",
        "Non-Cooperation (1920–22)",
        "Civil Disobedience (1930–34)"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमुख लक्ष्य",
            "स्वराज प्राप्ति व खिलाफत का समर्थन",
            "पूर्ण स्वराज (लाहौर संकल्प 1929)"
          ],
          "cells_en": [
            "Primary Goal",
            "Swaraj and Khilafat support",
            "Purna Swaraj (Lahore Resolution 1929)"
          ]
        },
        {
          "cells_hi": [
            "आंदोलन की विधि",
            "सरकारी स्कूल, कोर्ट, उपाधि व विदेशी वस्त्र बहिष्कार",
            "अन्यायपूर्ण ब्रिटिश कानून (नमक कानून, चौकीदारी कर) तोड़ना"
          ],
          "cells_en": [
            "Method",
            "Boycott of British titles, courts, schools & cloth",
            "Peacefully breaking British laws (Salt Law, Chowkidari tax)"
          ]
        },
        {
          "cells_hi": [
            "बिहार में प्रमुख रूप",
            "बिहार विद्यापीठ व सदाकत आश्रम की स्थापना",
            "चौकीदारी कर विरोधी आंदोलन व बिहपुर/सारण में नमक सत्याग्रह"
          ],
          "cells_en": [
            "Bihar Highlight",
            "Founding of Bihar Vidyapeeth & Sadaqat Ashram",
            "Anti-Chowkidari Tax movement & salt making in Saran/Champaran"
          ]
        },
        {
          "cells_hi": [
            "महिलाओं की भागीदारी",
            "सीमित स्तर पर शहरी भागीदारी",
            "अभूतपूर्व व्यापक स्तर पर महिलाओं का नेतृत्व"
          ],
          "cells_en": [
            "Women’s Role",
            "Limited urban participation",
            "Massive nationwide leadership by women"
          ]
        },
        {
          "cells_hi": [
            "समाप्ति / विराम",
            "चौरी-चौरा कांड (5 फ़रवरी 1922) के बाद स्थगन",
            "गांधी-इरविन समझौता (1931) व 1934 में अंतिम स्थगन"
          ],
          "cells_en": [
            "Suspension",
            "Halted after Chauri Chaura violence (Feb 1922)",
            "Gandhi-Irwin Pact (1931) & final suspension in 1934"
          ]
        }
      ]
    },
    "concept_md_hi": "### साइमन कमीशन (1928) से दांडी यात्रा (1930) तक\n- **स्वराज पार्टी (जनवरी 1923):** असहयोग स्थगित होने पर **चितरंजन दास (अध्यक्ष)** और **मोतीलाल नेहरू (सचिव)** ने विधान परिषदों के भीतर से संघर्ष हेतु स्वराज पार्टी बनाई।\n- **साइमन कमीशन (फरवरी 1928):** सर जॉन साइमन के नेतृत्व वाले 7 सदस्यीय आयोग में **एक भी भारतीय सदस्य नहीं था**। लाहौर में विरोध के दौरान लाठीचार्ज में **लाला लाजपत राय** शहीद हुए।\n- **बारदोली सत्याग्रह (1928):** गुजरात के किसानों के लगान विरोध का सफल नेतृत्व करने पर बारदोली की महिलाओं ने **वल्लभभाई पटेल** को **\"सरदार\"** की उपाधि दी।\n- **दांडी मार्च (12 मार्च – 6 अप्रैल 1930):** गांधीजी ने साबरमती आश्रम से **78 अनुयायियों** के साथ **240 मील (24 दिन)** पैदल चलकर दांडी तट पर समुद्री पानी से नमक बनाकर ब्रिटिश एकाधिकार तोड़ा। समुद्र तट न होने के कारण बिहार के सारण, चम्पारण, भागलपुर और मुंगेर में नोनिया मिट्टी से नमक बनाया गया और पूरे बिहार में **चौकीदारी कर (Chowkidari Tax)** बंद करने का ज़बरदस्त आंदोलन चला।\n- **गांधी-इरविन समझौता (5 मार्च 1931):** इसे **दिल्ली समझौता** भी कहते हैं; इसके बाद गांधीजी **द्वितीय गोलमेज सम्मेलन (लंदन)** गए। **सितंबर 1932** में गांधीजी और **डॉ. बी.आर. अंबेडकर** के बीच **पूना पैक्ट (Poona Pact)** हुआ जिसमें दलित वर्गों को संयुक्त निर्वाचन के भीतर आरक्षित सीटें दी गईं।",
    "concept_md_en": "### From Simon Commission (1928) to Dandi March (1930)\n- **Swaraj Party (Jan 1923):** Founded by **C.R. Das** and **Motilal Nehru** to contest councils and oppose British policies from within.\n- **Simon Commission (Feb 1928):** An all-white 7-member commission with **zero Indian members**, greeted with \"Simon Go Back\". **Lala Lajpat Rai** succumbed to lathi injuries during protests in Lahore.\n- **Bardoli Satyagraha (1928):** Successful no-tax movement where Bardoli women conferred the title **\"Sardar\"** upon **Vallabhbhai Patel**.\n- **Dandi March (12 March – 6 April 1930):** Mahatma Gandhi walked **240 miles in 24 days with 78 volunteers** from Sabarmati to Dandi to break the Salt Law. In landlocked Bihar, people made salt from saline soil (*nonia mitti*) in Saran and Champaran and launched a fierce **Anti-Chowkidari Tax** agitation.\n- **Gandhi-Irwin Pact (5 March 1931):** Also called the **Delhi Pact**, leading Gandhi to attend the **Second Round Table Conference**. In **September 1932**, Mahatma Gandhi and **Dr. B.R. Ambedkar** signed the **Poona Pact** reserving seats for Depressed Classes under joint electorates.",
    "exam_tip_hi": "बिहार बोर्ड में \"दिल्ली समझौता\" पूछा जाए तो घबराएँ नहीं — **5 मार्च 1931 का गांधी-इरविन समझौता** ही दिल्ली समझौता है! और **वल्लभभाई पटेल** को \"सरदार\" की उपाधि **बारदोली किसान आंदोलन (1928)** में मिली।",
    "exam_tip_en": "In BSEB exams, \"Delhi Pact\" refers to the **Gandhi-Irwin Pact (5 March 1931)**, and Vallabhbhai Patel received the title **\"Sardar\"** during the **Bardoli Satyagraha (1928)**.",
    "glossary_terms": [
      {
        "term_hi": "चौकीदारी कर आंदोलन",
        "term_en": "Anti-Chowkidari Tax Movement",
        "pronunciation_hi": "चौ-की-दा-री कर आन-दो-लन",
        "definition_hi": "सविनय अवज्ञा आंदोलन (1930) के दौरान बिहार में ग्रामीण चौकीदारी कर न देने का ऐतिहासिक जन-संघर्ष।",
        "definition_en": "Historic Bihar mass agitation during Civil Disobedience (1930) refusing payment of rural watchman tax."
      },
      {
        "term_hi": "पूना पैक्ट (1932)",
        "term_en": "Poona Pact (1932)",
        "pronunciation_hi": "पू-ना पैक्ट",
        "definition_hi": "सितंबर 1932 में महात्मा गांधी और डॉ. बी.आर. अंबेडकर के बीच संयुक्त निर्वाचन में आरक्षित सीटों हेतु समझौता।",
        "definition_en": "September 1932 agreement between Mahatma Gandhi and Dr. B.R. Ambedkar granting reserved seats within joint electorates."
      }
    ],
    "quick_check": {
      "q_hi": "समुद्र तट न होने के कारण बिहार में सविनय अवज्ञा आंदोलन का सबसे सशक्त रूप कौन-सा था?",
      "q_en": "Being landlocked, what became the strongest form of Civil Disobedience in Bihar?",
      "answer_hi": "चौकीदारी कर विरोधी आंदोलन (तथा नोनिया मिट्टी से नमक बनाना)।",
      "answer_en": "The Anti-Chowkidari Tax movement (alongside making salt from saline soil)."
    }
  },
  {
    "id": "sst1-sec4-kisan-quitindia",
    "order": 4,
    "heading_hi": "4. किसान-मज़दूर-जनजातीय आंदोलन एवं भारत छोड़ो (1942) में बिहार",
    "heading_en": "4. Peasant, Worker & Tribal Movements and Bihar in Quit India (1942)",
    "analogy_hi": "आज़ादी की इमारत केवल एक स्तंभ पर नहीं टिकी थी — उस इमारत के चार मज़बूत पाये थे: **किसान** (स्वामी सहजानंद सरस्वती), **मज़दूर** (AITUC), **आदिवासी क्रांतिकारी** (रम्पा व संथाल-मुंडा परंपरा) और **युवा छात्र** (1942 के पटना सचिवालय के 7 अमर शहीद)!",
    "analogy_en": "India’s freedom rested on four sturdy pillars working together: **peasants** (Swami Sahajanand Saraswati), **workers** (AITUC), **tribal fighters**, and **fearless youth** (the 7 student martyrs of Patna Secretariat in August 1942)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय स्वतंत्रता संग्राम के चार जन-स्तंभ एवं बिहार का योगदान",
      "title_en": "Four Mass Pillars of India’s Freedom Struggle & Bihar’s Contribution",
      "caption_hi": "किसान सभा, मज़दूर संघ, क्रांतिकारी दल और 1942 के छात्र बलिदान ने राष्ट्रवाद को अजेय बनाया।",
      "caption_en": "Peasant sabhas, worker unions, revolutionary groups, and 1942 youth sacrifices made nationalism invincible.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 205,
          "y": 16,
          "width": 230,
          "height": 48,
          "rx": 10,
          "fill": "#1E3A8A",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 45,
          "text_hi": "भारतीय जन-राष्ट्रवाद (1913–1942)",
          "text_en": "Indian Mass Nationalism (1913–1942)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 64,
          "x2": 85,
          "y2": 112,
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 290,
          "y1": 64,
          "x2": 242,
          "y2": 112,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 64,
          "x2": 398,
          "y2": 112,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 64,
          "x2": 555,
          "y2": 112,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 15,
          "y": 115,
          "width": 140,
          "height": 130,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 85,
          "y": 140,
          "text_hi": "किसान आंदोलन",
          "text_en": "Peasant Sabha",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 85,
          "y": 168,
          "text_hi": "बिहार (1929)",
          "text_en": "Bihar (1929)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 85,
          "y": 192,
          "text_hi": "अखिल भारतीय (1936)",
          "text_en": "All India (1936)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 85,
          "y": 218,
          "text_hi": "स्वामी सहजानंद",
          "text_en": "Swami Sahajanand",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 172,
          "y": 115,
          "width": 140,
          "height": 130,
          "rx": 8,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 242,
          "y": 140,
          "text_hi": "मज़दूर व जनजाति",
          "text_en": "Workers & Tribals",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 242,
          "y": 168,
          "text_hi": "AITUC (1920)",
          "text_en": "AITUC (1920)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 192,
          "text_hi": "रम्पा विद्रोह (1916)",
          "text_en": "Rampa Revolt (1916)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 218,
          "text_hi": "मोपला विद्रोह (1921)",
          "text_en": "Moplah Revolt (1921)",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 328,
          "y": 115,
          "width": 140,
          "height": 130,
          "rx": 8,
          "fill": "#EDE9FE",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 140,
          "text_hi": "क्रांतिकारी व दल",
          "text_en": "Parties & Pact",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 168,
          "text_hi": "गदर पार्टी (1913)",
          "text_en": "Ghadar Party (1913)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 192,
          "text_hi": "लखनऊ समझौता (1916)",
          "text_en": "Lucknow Pact (1916)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 218,
          "text_hi": "स्वराज पार्टी (1923)",
          "text_en": "Swaraj Party (1923)",
          "fill": "#7C3AED",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 485,
          "y": 115,
          "width": 140,
          "height": 130,
          "rx": 8,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 555,
          "y": 140,
          "text_hi": "भारत छोड़ो (1942)",
          "text_en": "Quit India (1942)",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 555,
          "y": 168,
          "text_hi": "करो या मरो (8 अगस्त)",
          "text_en": "Do or Die (8 Aug)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 555,
          "y": 192,
          "text_hi": "11 अगस्त पटना शहीद",
          "text_en": "11 Aug Patna Martyrs",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 555,
          "y": 218,
          "text_hi": "जयप्रकाश आज़ाद दस्ता",
          "text_en": "JP’s Azad Dasta",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### किसान, मज़दूर और जनजातीय आंदोलन (SCERT बिहार महत्वपूर्ण तथ्य)\n- **बिहार प्रांतीय किसान सभा (1929):** **स्वामी सहजानंद सरस्वती** ने सोनपुर (बिहार) में इसकी स्थापना की। आगे चलकर **11 अप्रैल 1936** को लखनऊ में **अखिल भारतीय किसान सभा** बनी, जिसके प्रथम अध्यक्ष स्वामी सहजानंद सरस्वती और महासचिव एन.जी. रंगा बने।\n- **अखिल भारतीय ट्रेड यूनियन कांग्रेस (AITUC):** **31 अक्टूबर 1920** को बंबई में स्थापित, प्रथम अध्यक्ष **लाला लाजपत राय**।\n- **प्रमुख क्षेत्रीय विद्रोह:** **रम्पा विद्रोह (1916)** (आंध्र प्रदेश, बाद में अल्लूरी सीताराम राजू), **मोपला विद्रोह (1921)** (केरल के मालाबार तट पर), **गदर पार्टी (1913)** (सैन फ्रांसिस्को, लाला हरदयाल), **लखनऊ समझौता (1916)** (कांग्रेस व मुस्लिम लीग के बीच एकता), और **राष्ट्रीय स्वयंसेवक संघ (1925, के.बी. हेडगेवार)** तथा **भारतीय कम्युनिस्ट पार्टी (1925)**।\n\n### भारत छोड़ो आंदोलन (अगस्त 1942) और बिहार के 7 अमर छात्र शहीद\n8 अगस्त 1942 को बंबई के ग्वालिया टैंक मैदान में गांधीजी ने **\"करो या मरो\"** का मंत्र दिया। बिहार में **11 अगस्त 1942** को पटना सचिवालय पर तिरंगा फहराते समय सात वीर छात्र — **उमाकांत प्रसाद सिन्हा, रामानंद सिंह, सतीश प्रसाद झा, जगतपति कुमार, देवीपद चौधरी, राजेंद्र सिंह और रामगोविंद सिंह** — अंग्रेज़ी गोलियों से शहीद हो गए। **जयप्रकाश नारायण** ने हज़ारीबाग जेल से निकलकर नेपाल की तराई में **आज़ाद दस्ता** बनाया।",
    "concept_md_en": "### Peasant, Worker & Tribal Movements (Key SCERT Bihar Facts)\n- **Kisan Sabha Movement:** **Swami Sahajanand Saraswati** founded the **Bihar Provincial Kisan Sabha (1929)** at Sonepur and presided over the **All India Kisan Sabha (11 April 1936, Lucknow)** with N.G. Ranga as General Secretary.\n- **AITUC (31 October 1920):** All India Trade Union Congress founded in Bombay with **Lala Lajpat Rai** as first President.\n- **Other Key Milestones:** **Ghadar Party (1913)** in San Francisco by **Lala Hardayal**; **Lucknow Pact (1916)** uniting Congress and Muslim League; **Rampa Rebellion (1916)** in Andhra; **Moplah Rebellion (1921)** in Kerala.\n\n### Quit India Movement (August 1942) & Bihar’s Seven Student Martyrs\nOn 8 August 1942, Gandhi gave the clarion call **\"Do or Die\"**. In Bihar, on **11 August 1942**, seven brave students — **Umakant Prasad Sinha, Ramanand Singh, Satish Prasad Jha, Jagatpati Kumar, Devipada Choudhary, Rajendra Singh, and Ramgovind Singh** — were martyred hoisting the Tricolour at the Patna Secretariat. **Jayaprakash Narayan** escaped Hazaribagh Jail to organise the underground **Azad Dasta**.",
    "exam_tip_hi": "SCERT बिहार की पुस्तक से सीधे पूछे जाने वाले 4 सुपर-हिट वर्ष: **गदर पार्टी = 1913**, **लखनऊ समझौता = 1916**, **रम्पा विद्रोह = 1916**, **AITUC = 1920**, **अखिल भारतीय किसान सभा = 1936**।",
    "exam_tip_en": "Four rapid-fire SCERT Bihar dates: **Ghadar Party = 1913**, **Lucknow Pact = 1916**, **Rampa Revolt = 1916**, **AITUC = 1920**, **All India Kisan Sabha = 1936**.",
    "glossary_terms": [
      {
        "term_hi": "अखिल भारतीय किसान सभा",
        "term_en": "All India Kisan Sabha",
        "pronunciation_hi": "अ-खिल भा-र-ती-य कि-सान स-भा",
        "definition_hi": "1936 में लखनऊ में स्थापित देशव्यापी किसान संगठन, जिसके प्रथम अध्यक्ष बिहार के स्वामी सहजानंद सरस्वती थे।",
        "definition_en": "Nationwide peasant organisation founded at Lucknow in 1936 with Bihar’s Swami Sahajanand Saraswati as first President."
      },
      {
        "term_hi": "आज़ाद दस्ता",
        "term_en": "Azad Dasta",
        "pronunciation_hi": "आ-ज़ाद दस-ता",
        "definition_hi": "1942 के भारत छोड़ो आंदोलन के दौरान जयप्रकाश नारायण द्वारा गठित भूमिगत क्रांतिकारी संगठन।",
        "definition_en": "Underground revolutionary squad organised by Jayaprakash Narayan during the 1942 Quit India Movement."
      }
    ],
    "quick_check": {
      "q_hi": "1936 में लखनऊ में गठित अखिल भारतीय किसान सभा के प्रथम अध्यक्ष कौन थे?",
      "q_en": "Who was the first President of the All India Kisan Sabha formed at Lucknow in 1936?",
      "answer_hi": "स्वामी सहजानंद सरस्वती (बिहार के महान किसान नेता)।",
      "answer_en": "Swami Sahajanand Saraswati (the great peasant leader of Bihar)."
    }
  },
  {
    "id": "sst1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "बोर्ड परीक्षा में 70% से अधिक प्रश्न सीधे SCERT बिहार की पुस्तक **इतिहास की दुनिया भाग-2** के पाठ के अंत में दिए अभ्यास से बनते हैं — इसलिए हर वस्तुनिष्ठ, रिक्तस्थान, मिलान और लघु-दीर्घ उत्तर यहाँ एक जगह तैयार कर दिया गया है!",
    "analogy_en": "Over 70% of BSEB exam questions come directly from the back-exercises of SCERT Bihar’s **Itihas Ki Duniya Part-2** — every objective, fill-in-the-blank, match, short, and long answer is solved cleanly here.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 4 अभ्यास — वस्तुनिष्ठ, रिक्तस्थान एवं सुमेलन मास्टर कुंजी",
      "title_en": "SCERT Ch 4 Exercises — Objective, Fill-in-the-Blanks & Matching Master Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "गदर पार्टी की स्थापना किसने और कब की?",
            "लाला हरदयाल ने 1913 ई. में (सैन फ्रांसिस्को)"
          ],
          "cells_en": [
            "Objective 1",
            "Who founded the Ghadar Party and when?",
            "Lala Hardayal in 1913 (San Francisco)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "जलियांवाला बाग हत्याकांड किस तिथि को हुआ?",
            "13 अप्रैल 1919 ई. (अमृतसर)"
          ],
          "cells_en": [
            "Objective 2",
            "On which date did Jallianwala Bagh occur?",
            "13 April 1919 (Amritsar)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "लखनऊ समझौता किस वर्ष हुआ?",
            "1916 ई. (कांग्रेस एवं मुस्लिम लीग के बीच)"
          ],
          "cells_en": [
            "Objective 3",
            "In which year was the Lucknow Pact signed?",
            "1916 (between Congress and Muslim League)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "रम्पा विद्रोह कब हुआ?",
            "1916 ई. (आंध्र प्रदेश के गोदावरी क्षेत्र में)"
          ],
          "cells_en": [
            "Objective 4",
            "When did the Rampa Rebellion take place?",
            "1916 (Godavari region of Andhra Pradesh)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "वल्लभभाई पटेल को सरदार की उपाधि किस आंदोलन में मिली?",
            "बारदोली किसान आंदोलन (1928)"
          ],
          "cells_en": [
            "Objective 5",
            "During which movement was Patel titled Sardar?",
            "Bardoli Peasant Movement (1928)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 1",
            "बिहार में चौकीदारी कर के विरुद्ध आंदोलन ______ में चला।",
            "सविनय अवज्ञा आंदोलन (1930)"
          ],
          "cells_en": [
            "Fill Blank 1",
            "Anti-Chowkidari movement in Bihar occurred during ______.",
            "Civil Disobedience Movement (1930)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 2",
            "अखिल भारतीय ट्रेड यूनियन कांग्रेस (AITUC) की स्थापना ______ में हुई।",
            "1920 ई. (अध्यक्ष: लाला लाजपत राय)"
          ],
          "cells_en": [
            "Fill Blank 2",
            "All India Trade Union Congress (AITUC) was formed in ______.",
            "1920 (President: Lala Lajpat Rai)"
          ]
        },
        {
          "cells_hi": [
            "सुमेलन (Match)",
            "गांधी-इरविन पैक्ट · चौरी-चौरा · पूर्ण स्वराज · किसान सभा",
            "1931 · 1922 · 1929 (लाहौर) · 1936 (स्वामी सहजानंद)"
          ],
          "cells_en": [
            "Matching",
            "Gandhi-Irwin · Chauri Chaura · Purna Swaraj · Kisan Sabha",
            "1931 · 1922 · 1929 (Lahore) · 1936 (Swami Sahajanand)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — अति-लघु एवं लघु उत्तरीय प्रश्नोत्तर\n1. **खिलाफत आंदोलन क्यों हुआ?**\n   प्रथम विश्व युद्ध में तुर्की की हार के बाद ब्रिटिश सरकार ने ऑटोमन साम्राज्य का विभाजन कर दिया और तुर्की के सुल्तान (खलीफा) के अधिकार समाप्त कर दिए। विश्व भर के मुसलमानों के धार्मिक गुरु खलीफा की सत्ता की बहाली हेतु भारत में **अली बंधुओं** ने 1919–20 में खिलाफत आंदोलन चलाया।\n2. **दांडी यात्रा का क्या उद्देश्य था?**\n   दांडी यात्रा (12 मार्च – 6 अप्रैल 1930) का उद्देश्य समुद्र तट पर नमक बनाकर अन्यायपूर्ण **ब्रिटिश नमक कानून तोड़ना** तथा पूरे देश में **सविनय अवज्ञा आंदोलन** की शुरुआत करना था।\n3. **गांधी-इरविन पैक्ट (दिल्ली समझौता) क्या था?**\n   5 मार्च 1931 को महात्मा गांधी और वायसराय लॉर्ड इरविन के बीच हुए समझौते के तहत कांग्रेस ने सविनय अवज्ञा स्थगित कर द्वितीय गोलमेज सम्मेलन में भाग लेना स्वीकार किया और सरकार ने अहिंसक राजनीतिक बंदियों को रिहा किया।\n4. **स्वराज पार्टी की स्थापना के मुख्य उद्देश्य क्या थे?**\n   जनवरी 1923 में चितरंजन दास व मोतीलाल नेहरू द्वारा स्थापित स्वराज पार्टी का उद्देश्य चुनाव जीतकर विधान परिषदों में प्रवेश करना और भीतर से सरकारी कामकाज में अवरोध डालकर स्वशासन की माँग बुलंद करना था।\n\n### SCERT दीर्घ उत्तरीय (5-अंक) मुख्य बिंदु — असहयोग आंदोलन प्रथम जन-आंदोलन कैसे था?\n- **सभी वर्गों की एकता:** पहली बार किसान, मज़दूर, छात्र, वकील, महिलाएँ और हिंदू-मुस्लिम एक साझा मंच पर आए।\n- **दोहरा कार्यक्रम:** नकारात्मक (सरकारी स्कूल, अदालत, विदेशी कपड़ों का बहिष्कार) और सकारात्मक (खादी, चरखा, पंचायत, बिहार विद्यापीठ जैसे राष्ट्रीय विद्यालय)।\n- **परिणाम:** भारतीय जनता के मन से ब्रिटिश शासन का भय समाप्त हो गया और राष्ट्रवाद गाँव-गाँव पहुँच गया।",
    "concept_md_en": "### SCERT Bihar Exercises — Very Short & Short Solutions\n1. **Why was the Khilafat Movement launched?**\n   After Turkey’s defeat in World War I, Britain dismantled the Ottoman Empire and stripped the Sultan (Khalifa) of spiritual authority. The **Ali Brothers** launched the Khilafat Movement (1919–20) to restore the Khalifa’s dignity.\n2. **What was the objective of the Dandi March?**\n   The Dandi March (12 March – 6 April 1930) aimed to manufacture salt at Dandi beach, symbolically **breaking the British Salt Law** and launching the nationwide **Civil Disobedience Movement**.\n3. **What was the Gandhi-Irwin Pact (Delhi Pact)?**\n   Signed on 5 March 1931 between Mahatma Gandhi and Viceroy Lord Irwin, it suspended Civil Disobedience so Congress could attend the Second Round Table Conference in return for releasing non-violent political prisoners.\n4. **What were the objectives of the Swaraj Party?**\n   Founded in January 1923 by C.R. Das and Motilal Nehru to enter legislative councils through elections and obstruct unjust colonial bills from within.\n\n### SCERT Long Answer (5 Marks) — Why Was Non-Cooperation the First Mass Movement?\n- **Broad Social Unity:** United peasants, workers, students, lawyers, women, and Hindu-Muslim communities on one national platform.\n- **Twin Programme:** Combined boycott of foreign goods, courts, and titles with constructive promotion of Khadi, Panchayats, and national colleges like **Bihar Vidyapeeth**.\n- **Impact:** Destroyed fear of British rule and carried nationalism into rural India.",
    "exam_tip_hi": "अभ्यास के रिक्तस्थान और मिलान वाले प्रश्न सीधे BSEB के 1-अंकीय OMR पेपर में विकल्प बनाकर पूछे जाते हैं — तालिका की हर पंक्ति दो बार दोहराएँ।",
    "exam_tip_en": "Textbook fill-in-the-blanks and match items frequently reappear as 1-mark BSEB OMR MCQs — revise every row in the master key twice.",
    "glossary_terms": [
      {
        "term_hi": "स्वराज पार्टी",
        "term_en": "Swaraj Party",
        "pronunciation_hi": "स्व-राज पार-टी",
        "definition_hi": "जनवरी 1923 में चितरंजन दास और मोतीलाल नेहरू द्वारा स्थापित राजनीतिक दल।",
        "definition_en": "Political party founded in January 1923 by C.R. Das and Motilal Nehru."
      }
    ],
    "quick_check": {
      "q_hi": "बारदोली किसान आंदोलन (1928) में वल्लभभाई पटेल को कौन-सी उपाधि मिली?",
      "q_en": "Which title was conferred upon Vallabhbhai Patel during the Bardoli Movement (1928)?",
      "answer_hi": "\"सरदार\" की उपाधि (बारदोली की महिलाओं की ओर से महात्मा गांधी द्वारा)।",
      "answer_en": "The title \"Sardar\" (on behalf of the women of Bardoli)."
    }
  },
  {
    "id": "sst1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "जैसे क्रिकेट बल्लेबाज़ मैच से पहले विपक्षी गेंदबाज़ की पुरानी वीडियो देखकर हर यॉर्कर की तैयारी कर लेता है, वैसे ही **2018 से 2025 के असली BSEB बोर्ड प्रश्न** देख लेने से परीक्षा में एक भी प्रश्न नया नहीं लगता!",
    "analogy_en": "Just as a batter studies past match footage before facing a bowler, mastering authentic **2018–2025 BSEB board questions** guarantees zero surprises inside the exam hall!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 इतिहास PYQ मास्टर बैंक (2018–2025) — पाठ 1",
      "title_en": "BSEB Class 10 History PYQ Master Bank (2018–2025) — Chapter 1",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर (कुंजी)"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question Asked",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "1M OMR",
            "तिनकठिया प्रणाली किन पर लागू थी?",
            "किसानों (चम्पारण के नील किसानों) पर (3/20 भूमि)"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "1M OMR",
            "Upon whom was the Tinkathia system imposed?",
            "Peasants / Indigo farmers of Champaran (3/20 land)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "1M OMR",
            "जलियांवाला बाग हत्याकांड कब हुआ था?",
            "13 अप्रैल 1919 को अमृतसर में"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "1M OMR",
            "When did the Jallianwala Bagh Massacre occur?",
            "13 April 1919 in Amritsar"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023",
            "1M OMR",
            "भारतीय राष्ट्रीय कांग्रेस की स्थापना कब और किसने की?",
            "28 दिसंबर 1885, ए.ओ. ह्यूम (प्रथम अध्यक्ष: डब्ल्यू.सी. बनर्जी)"
          ],
          "cells_en": [
            "2020, 2023",
            "1M OMR",
            "When and by whom was the Indian National Congress founded?",
            "28 Dec 1885 by A.O. Hume (First President: W.C. Bonnerjee)"
          ]
        },
        {
          "cells_hi": [
            "2021, 2024",
            "1M OMR",
            "पूर्ण स्वराज की माँग का प्रस्ताव किस कांग्रेस अधिवेशन में पारित हुआ?",
            "1929 के लाहौर अधिवेशन में (अध्यक्ष: जवाहरलाल नेहरू)"
          ],
          "cells_en": [
            "2021, 2024",
            "1M OMR",
            "At which Congress session was Purna Swaraj passed?",
            "1929 Lahore Session (President: Jawaharlal Nehru)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "2M लघु",
            "रॉलेट एक्ट से आप क्या समझते हैं?",
            "मार्च 1919 का काला कानून: बिना मुकदमे 2 वर्ष कारावास; न अपील, न वकील, न दलील।"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "2M Short",
            "What do you understand by the Rowlatt Act?",
            "March 1919 Black Law: 2-year jail without trial; no appeal or lawyer."
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2025",
            "4M/5M दीर्घ",
            "चम्पारण सत्याग्रह के कारण व महत्व का वर्णन करें।",
            "4 शीर्षक: (1) तिनकठिया (3/20), (2) राजकुमार शुक्ल व गांधीजी (1917), (3) 1918 अधिनियम व 25% वापसी, (4) प्रथम सफल सत्याग्रह।"
          ],
          "cells_en": [
            "2019, 2023, 2025",
            "4M/5M Long",
            "Describe causes & significance of Champaran Satyagraha.",
            "4 headings: Tinkathia (3/20), Shukla & Gandhi (1917), 1918 Act + 25% refund, first mass Satyagraha."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक की कॉपी-जाँच रणनीति (पूरे 4/4 और 2/2 अंक कैसे पाएँ?)\n1. **2-अंकीय लघु उत्तरीय (40–60 शब्द):** सीधा वर्ष, मुख्य नेता और 2 स्पष्ट बिंदु लिखें। जैसे **असहयोग आंदोलन क्यों स्थगित हुआ?** — उत्तर में **5 फ़रवरी 1922**, **गोरखपुर का चौरी-चौरा थाना**, **22 पुलिसकर्मियों की मृत्यु**, और **अहिंसा भंग होने से 12 फ़रवरी 1922 को गांधीजी का निर्णय** अवश्य रेखांकित करें।\n2. **4/5-अंकीय दीर्घ उत्तरीय (120–150 शब्द):** कभी भी एक लंबा अनुच्छेद न लिखें। हमेशा **4 स्पष्ट रेखांकित शीर्षक** बनाएँ — (1) पृष्ठभूमि/कारण, (2) प्रमुख घटनाक्रम व बिहार की भूमिका, (3) तात्कालिक परिणाम, (4) ऐतिहासिक महत्व।\n3. **अतिरिक्त सुपर-हिट PYQ उत्तर:**\n   - **साइमन कमीशन का विरोध क्यों हुआ? (BSEB 2021, 2023):** भारत के संवैधानिक सुधारों की समीक्षा करने आए 7 सदस्यीय आयोग में एक भी भारतीय सदस्य नहीं था, इसलिए इसे \"श्वेत कमीशन\" कहकर काले झंडे दिखाए गए।\n   - **बिहार किसान आंदोलन में स्वामी सहजानंद की भूमिका (BSEB 2022, 2024):** उन्होंने 1929 में बिहार प्रांतीय किसान सभा तथा 1936 में अखिल भारतीय किसान सभा के माध्यम से ज़मींदारी शोषण व बकाश्त भूमि समस्या के विरुद्ध किसानों को संगठित किया।",
    "concept_md_en": "### BSEB Examiner Scoring Blueprint (Full 2/2 & 4/4 Marks)\n1. **2-Mark Short Answer (40–60 words):** State exact year, key leader, and 2 crisp points. For *Why was Non-Cooperation withdrawn?* underline **5 February 1922**, **Chauri Chaura (Gorakhpur)**, **burning of the police station**, and **Gandhi’s commitment to non-violence**.\n2. **4/5-Mark Long Answer (120–150 words):** Always divide into **4 underlined headings**: Background/Causes, Course & Bihar’s Role, Immediate Outcome, and National Significance.\n3. **Extra High-Yield PYQ Models:**\n   - **Why was the Simon Commission boycotted? (BSEB 2021, 2023):** All 7 members deciding India’s constitutional future were British with zero Indian representation.\n   - **Role of Swami Sahajanand Saraswati (BSEB 2022, 2024):** Organised peasants against zamindari oppression and Bakasht land eviction through the Bihar Provincial Kisan Sabha (1929) and All India Kisan Sabha (1936).",
    "exam_tip_hi": "इतिहास के उत्तर में **वर्ष और स्थान को अंडरलाइन** करने से परीक्षक को सही तथ्य तुरंत दिखता है और पूरे अंक मिलना लगभग तय हो जाता है।",
    "exam_tip_en": "Underlining **exact years and places** in History answers makes key facts jump out to BSEB examiners and secures full marks.",
    "glossary_terms": [
      {
        "term_hi": "बकाश्त भूमि आंदोलन",
        "term_en": "Bakasht Land Movement",
        "pronunciation_hi": "ब-काश्त भू-मि आन-दो-लन",
        "definition_hi": "बिहार में ज़मींदारों द्वारा छीनी गई खेती की ज़मीन वापस पाने हेतु स्वामी सहजानंद व कार्यानंद शर्मा के नेतृत्व में चला किसान संघर्ष।",
        "definition_en": "Bihar peasant struggle led by Swami Sahajanand and Karyanand Sharma to reclaim lands seized by zamindars."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड के अनुसार भारतीय राष्ट्रीय कांग्रेस की स्थापना किस वर्ष और किसके द्वारा की गई?",
      "q_en": "In which year and by whom was the Indian National Congress founded?",
      "answer_hi": "28 दिसंबर 1885 को ए.ओ. ह्यूम द्वारा (प्रथम अध्यक्ष व्योमेश चंद्र बनर्जी)।",
      "answer_en": "On 28 December 1885 by A.O. Hume (first President: W.C. Bonnerjee)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1885",
      "fact_hi": "भारतीय राष्ट्रीय कांग्रेस की स्थापना (ए.ओ. ह्यूम, बंबई; प्रथम अध्यक्ष डब्ल्यू.सी. बनर्जी)।",
      "fact_en": "Indian National Congress founded (A.O. Hume, Bombay; 1st President W.C. Bonnerjee)."
    },
    {
      "tag": "1913",
      "fact_hi": "लाला हरदयाल ने सैन फ्रांसिस्को में गदर पार्टी की स्थापना की।",
      "fact_en": "Lala Hardayal founded the Ghadar Party in San Francisco."
    },
    {
      "tag": "1917",
      "fact_hi": "चम्पारण सत्याग्रह — राजकुमार शुक्ल के बुलावे पर तिनकठिया (3/20) के विरुद्ध गांधीजी का पहला सत्याग्रह।",
      "fact_en": "Champaran Satyagraha — Gandhi’s first Indian Satyagraha against Tinkathia (3/20)."
    },
    {
      "tag": "13 Apr 1919",
      "fact_hi": "जलियांवाला बाग हत्याकांड (अमृतसर) — जनरल डायर; टैगोर ने नाइटहुड लौटाई।",
      "fact_en": "Jallianwala Bagh Massacre (Amritsar) — Gen. Dyer; Tagore renounced Knighthood."
    },
    {
      "tag": "5 Feb 1922",
      "fact_hi": "चौरी-चौरा कांड — अहिंसा भंग होने पर असहयोग आंदोलन स्थगित।",
      "fact_en": "Chauri Chaura incident — Non-Cooperation Movement suspended."
    },
    {
      "tag": "12 Mar 1930",
      "fact_hi": "दांडी मार्च प्रारंभ (6 अप्रैल 1930 को नमक कानून तोड़ा); बिहार में चौकीदारी कर विरोध।",
      "fact_en": "Dandi March started (Salt Law broken 6 April 1930); Anti-Chowkidari movement in Bihar."
    },
    {
      "tag": "1936",
      "fact_hi": "अखिल भारतीय किसान सभा (लखनऊ) — प्रथम अध्यक्ष बिहार के स्वामी सहजानंद सरस्वती।",
      "fact_en": "All India Kisan Sabha (Lucknow) — First President Bihar’s Swami Sahajanand Saraswati."
    },
    {
      "tag": "11 Aug 1942",
      "fact_hi": "भारत छोड़ो आंदोलन के दौरान पटना सचिवालय पर बिहार के 7 छात्र शहीद हुए।",
      "fact_en": "Seven Bihar students martyred hoisting Tricolour at Patna Secretariat during Quit India."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "दांडी मार्च शुरू होने (12 मार्च 1930) और नमक कानून तोड़ने (6 अप्रैल 1930) की तारीखें उलट देना।",
      "mistake_en": "Reversing Dandi March start date (12 March) with Salt Law breaking date (6 April).",
      "fix_hi": "याद रखें: मार्च पहले आता है (12 मार्च को साबरमती से चले) और 24 दिन बाद अप्रैल में (6 अप्रैल को) दांडी में नमक बनाया।",
      "fix_en": "March comes first (left Sabarmati on 12 March); reached Dandi 24 days later on 6 April."
    },
    {
      "mistake_hi": "जलियांवाला बाग के विरोध में टैगोर और गांधीजी की लौटाई उपाधियों को आपस में बदल देना।",
      "mistake_en": "Swapping the titles returned by Tagore and Gandhi after Jallianwala Bagh.",
      "fix_hi": "टैगोर = नाइटहुड (सर) की उपाधि; महात्मा गांधी = कैसर-ए-हिंद की उपाधि।",
      "fix_en": "Tagore = Knighthood; Mahatma Gandhi = Kaiser-i-Hind."
    },
    {
      "mistake_hi": "बिहार प्रांतीय किसान सभा (1929) और अखिल भारतीय किसान सभा (1936) के वर्ष मिला देना।",
      "mistake_en": "Confusing Bihar Provincial Kisan Sabha (1929) with All India Kisan Sabha (1936).",
      "fix_hi": "पहले बिहार प्रांत (1929, सोनपुर), फिर 7 साल बाद पूरा भारत (1936, लखनऊ) — दोनों के नायक स्वामी सहजानंद सरस्वती।",
      "fix_en": "First Bihar province (1929, Sonepur), then All India 7 years later (1936, Lucknow) — both led by Swami Sahajanand."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चम्पारण सत्याग्रह (1917) एवं तिनकठिया प्रथा",
      "topic_en": "Champaran Satyagraha (1917) & Tinkathia",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "रॉलेट एक्ट एवं जलियांवाला बाग हत्याकांड (1919)",
      "topic_en": "Rowlatt Act & Jallianwala Bagh (1919)",
      "years": [
        "2019",
        "2022",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "असहयोग बनाम सविनय अवज्ञा व बिहार का चौकीदारी कर आंदोलन",
      "topic_en": "Non-Cooperation vs Civil Disobedience & Bihar",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "स्वामी सहजानंद सरस्वती एवं भारतीय किसान आंदोलन",
      "topic_en": "Swami Sahajanand Saraswati & Kisan Sabha",
      "years": [
        "2021",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-sst-ch1',
  3,
  'विद्यार्थी बिहार के चम्पारण सत्याग्रह की भूमिका समझेंगे, 1915–1942 की घटनाओं का सटीक कालक्रम याद करेंगे, असहयोग व सविनय अवज्ञा की तुलना करेंगे तथा BSEB के 2-अंक व 4/5-अंक उत्तर शीर्षक-वार लिख सकेंगे।',
  'Students will understand Bihar’s Champaran Satyagraha, sequence 1915–1942 milestones accurately, compare Non-Cooperation with Civil Disobedience, and write structured 2-mark and 5-mark BSEB answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "चम्पारण सत्याग्रह (1917) व 1919 का संकट",
    "phase_en": "Champaran Satyagraha (1917) & 1919 Crisis",
    "teacher_action_hi": "ब्लैकबोर्ड पर 20 कट्ठे का खेत बनाकर 3 कट्ठे (तिनकठिया) छायांकित करें; राजकुमार शुक्ल की कहानी व 13 अप्रैल 1919 के जलियांवाला बाग की घटना सस्वर सुनाएँ।",
    "teacher_action_en": "Draw a 20-katha grid on the board shading 3 kathas (Tinkathia); narrate Raj Kumar Shukla’s journey and 13 April 1919.",
    "student_check_hi": "पूछें: 1 बीघे के कितने भाग पर नील बोना अनिवार्य था और टैगोर ने कौन-सी उपाधि लौटाई?",
    "student_check_en": "Ask: What fraction of land was forced under indigo, and which title did Tagore return?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "असहयोग (1920–22) बनाम सविनय अवज्ञा (1930–34)",
    "phase_en": "Non-Cooperation (1920–22) vs Civil Disobedience (1930–34)",
    "teacher_action_hi": "बोर्ड पर 2-कॉलम तालिका बनाकर चौरी-चौरा (1922), लाहौर पूर्ण स्वराज (1929), दांडी मार्च (1930) व बिहार के चौकीदारी कर आंदोलन को जोड़ें।",
    "teacher_action_en": "Build a 2-column table connecting Chauri Chaura (1922), Lahore Purna Swaraj (1929), Dandi March (1930), and Bihar’s Anti-Chowkidari movement.",
    "student_check_hi": "दो विद्यार्थियों से असहयोग और सविनय अवज्ञा का एक-एक अंतर और बिहार की भूमिका पूछें।",
    "student_check_en": "Cold-call two students for one difference between NCM and CDM plus Bihar’s role."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "किसान सभा, भारत छोड़ो (1942) व बोर्ड उत्तर अभ्यास",
    "phase_en": "Kisan Sabha, Quit India (1942) & Board Answer Drill",
    "teacher_action_hi": "स्वामी सहजानंद सरस्वती व 11 अगस्त 1942 पटना सचिवालय के 7 शहीदों का परिचय दें और 4-शीर्षक 5-अंक उत्तर का मॉडल लिखवाएँ।",
    "teacher_action_en": "Highlight Swami Sahajanand Saraswati and the 7 Patna Secretariat martyrs (11 Aug 1942), then model a 4-heading 5-mark answer.",
    "student_check_hi": "पूरी कक्षा से 1917 → 1919 → 1920 → 1922 → 1930 → 1942 क्रम में बुलवाएँ।",
    "student_check_en": "Have the class recite 1917 → 1919 → 1920 → 1922 → 1930 → 1942 in sequence."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड तिथियाँ (1913–1942)",
    "heading_en": "Blackboard Master Dates (1913–1942)",
    "points_hi": [
      "1913 — गदर पार्टी (लाला हरदयाल) | 1916 — लखनऊ समझौता व रम्पा विद्रोह",
      "1917 — चम्पारण सत्याग्रह (तिनकठिया 3/20, राजकुमार शुक्ल)",
      "13 अप्रैल 1919 — जलियांवाला बाग | 5 फ़रवरी 1922 — चौरी-चौरा कांड",
      "12 मार्च–6 अप्रैल 1930 — दांडी मार्च | 11 अगस्त 1942 — पटना सचिवालय के 7 शहीद"
    ],
    "points_en": [
      "1913 — Ghadar Party | 1916 — Lucknow Pact & Rampa Revolt",
      "1917 — Champaran Satyagraha (Tinkathia 3/20, Raj Kumar Shukla)",
      "13 Apr 1919 — Jallianwala Bagh | 5 Feb 1922 — Chauri Chaura",
      "12 Mar–6 Apr 1930 — Dandi March | 11 Aug 1942 — Patna Secretariat Martyrs"
    ]
  },
  {
    "heading_hi": "बिहार के गौरव नायक",
    "heading_en": "Bihar’s Freedom Heroes",
    "points_hi": [
      "राजकुमार शुक्ल व डॉ. राजेंद्र प्रसाद — चम्पारण सत्याग्रह (1917)",
      "मज़हरुल हक — सदाकत आश्रम व बिहार विद्यापीठ (1921)",
      "स्वामी सहजानंद सरस्वती — किसान सभा (1929 बिहार, 1936 अखिल भारतीय)",
      "जयप्रकाश नारायण — आज़ाद दस्ता (1942)"
    ],
    "points_en": [
      "Raj Kumar Shukla & Dr. Rajendra Prasad — Champaran (1917)",
      "Mazharul Haq — Sadaqat Ashram & Bihar Vidyapeeth (1921)",
      "Swami Sahajanand Saraswati — Kisan Sabha (1929 Bihar, 1936 All India)",
      "Jayaprakash Narayan — Azad Dasta (1942)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मानव समय-रेखा (Human Timeline)",
    "title_en": "Human Timeline Game",
    "materials_hi": "कागज़ की 7 पर्चियाँ: 1917, 1919, 1920, 1922, 1929, 1930, 1942",
    "materials_en": "7 paper slips: 1917, 1919, 1920, 1922, 1929, 1930, 1942",
    "steps_hi": "7 विद्यार्थी बिना क्रम के पर्चियाँ उठाएँ, फिर कक्षा के सामने सही कालक्रम में खड़े होकर अपनी तिथि की घटना 1 वाक्य में सुनाएँ।",
    "steps_en": "7 students pick random slips, arrange themselves chronologically in front of class, and narrate their milestone in 1 clear sentence."
  },
  {
    "title_hi": "जोड़ी मिलान — नायक और आंदोलन",
    "title_en": "Pair Match — Hero & Movement",
    "materials_hi": "चॉक और ब्लैकबोर्ड की 2 सूचियाँ",
    "materials_en": "Chalk and two blackboard columns",
    "steps_hi": "संकोची विद्यार्थियों को जोड़ी में बुलाकर नेता (राजकुमार शुक्ल, स्वामी सहजानंद, लाला हरदयाल, वल्लभभाई पटेल) को उनके आंदोलन से मिलवाएँ।",
    "steps_en": "Invite shy learners in pairs to match leaders (Shukla, Sahajanand, Hardayal, Patel) with their movements."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तिनकठिया प्रणाली, रॉलेट एक्ट और चौरी-चौरा कांड पर 3-3 पंक्तियाँ लिखकर याद करें।",
    "task_en": "Write and revise 3 lines each on Tinkathia System, Rowlatt Act, and Chauri Chaura."
  },
  {
    "level": "BOARD",
    "task_hi": "असहयोग आंदोलन और सविनय अवज्ञा आंदोलन में 4 प्रमुख अंतर तालिका रूप में लिखें।",
    "task_en": "Write 4 key differences between Non-Cooperation and Civil Disobedience in table format."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "भारतीय स्वतंत्रता संग्राम में बिहार (चम्पारण 1917 से पटना शहीद 1942 तक) की भूमिका पर 150 शब्दों का निबंध लिखें।",
    "task_en": "Write a 150-word structured essay on Bihar’s role from Champaran (1917) to Patna Martyrs (1942)."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "विद्यार्थी चम्पारण सत्याग्रह का वर्ष 1917 के बजाय 1919 या 1920 लिख देते हैं।",
    "misconception_en": "Students misplace Champaran Satyagraha as 1919 or 1920 instead of 1917.",
    "correction_hi": "विषम वर्षों की सीढ़ी याद कराएँ: 1915 (आगमन) → 1917 (चम्पारण) → 1919 (जलियांवाला) → 1920 (असहयोग)।",
    "correction_en": "Anchor the odd-year ladder: 1915 (return) → 1917 (Champaran) → 1919 (Jallianwala) → 1920 (NCM)."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि बिहार में समुद्र न होने से सविनय अवज्ञा आंदोलन नहीं चला।",
    "misconception_en": "Students assume Civil Disobedience had little effect in landlocked Bihar.",
    "correction_hi": "स्पष्ट करें कि बिहार में नोनिया मिट्टी से नमक बना और चौकीदारी कर विरोधी आंदोलन देश के सबसे उग्र आंदोलनों में था।",
    "correction_en": "Explain that Bihar made salt from saline soil and led one of India’s fiercest Anti-Chowkidari Tax agitations."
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
    '10000000-0030-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Champaran 1917', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'तिनकठिया प्रथा क्या थी और गांधीजी को चम्पारण किसने बुलाया?',
    'What was Tinkathia System and who invited Gandhi to Champaran?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चम्पारण में \"तिनकठिया प्रथा\" क्या थी और गांधीजी को बिहार किसने बुलाया?",
  "front_en": "What was the Tinkathia system in Champaran and who invited Mahatma Gandhi?",
  "back_hi": "प्रत्येक बीघे (20 कट्ठे) के 3 कट्ठे (3/20 भाग) पर जबरन नील की खेती। बिहार के किसान राजकुमार शुक्ल ने 1916 के लखनऊ अधिवेशन में मिलकर गांधीजी को 1917 में चम्पारण बुलाया।",
  "back_en": "Forced indigo cultivation on 3/20 (3 kathas per bigha) of peasant land. Bihar peasant Raj Kumar Shukla invited Mahatma Gandhi at Lucknow (1916) to visit Champaran in 1917.",
  "pronunciation_hi": "तिन-कठि-या प्र-था",
  "mnemonic_hi": "तीन कट्ठा नील + राजकुमार शुक्ल = 1917 चम्पारण विजय!",
  "mnemonic_en": "Three kathas indigo + Raj Kumar Shukla = 1917 Champaran victory!"
}$json$::jsonb,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Timeline Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित ऐतिहासिक वर्षों को उनकी सही घटना से मिलाएँ:',
    'Match the historical years in Column A with the correct event in Column B:',
    NULL, NULL,
    '1917 बिहार से, 1919 अमृतसर से, 1922 गोरखपुर से और 1930 गुजरात से जुड़ा है।', '1917 is Bihar, 1919 is Amritsar, 1922 is Gorakhpur, and 1930 is Gujarat.',
    'चम्पारण (1917), जलियांवाला बाग (13 अप्रैल 1919), चौरी-चौरा (5 फ़रवरी 1922), दांडी मार्च (12 मार्च 1930)।', 'Champaran (1917), Jallianwala Bagh (13 April 1919), Chauri Chaura (5 Feb 1922), Dandi March (12 March 1930).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही वर्ष और ऐतिहासिक घटना मिलाएँ",
  "instruction_en": "Match each year with its historical event",
  "pairs": [
    {
      "id": "s1",
      "left_hi": "1917",
      "left_en": "1917",
      "right_hi": "चम्पारण सत्याग्रह (बिहार)",
      "right_en": "Champaran Satyagraha (Bihar)"
    },
    {
      "id": "s2",
      "left_hi": "13 अप्रैल 1919",
      "left_en": "13 April 1919",
      "right_hi": "जलियांवाला बाग हत्याकांड",
      "right_en": "Jallianwala Bagh Massacre"
    },
    {
      "id": "s3",
      "left_hi": "5 फ़रवरी 1922",
      "left_en": "5 February 1922",
      "right_hi": "चौरी-चौरा कांड",
      "right_en": "Chauri Chaura Incident"
    },
    {
      "id": "s4",
      "left_hi": "12 मार्च 1930",
      "left_en": "12 March 1930",
      "right_hi": "दांडी यात्रा की शुरुआत",
      "right_en": "Start of Dandi March"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Tinkathia', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'तिनकठिया प्रणाली किन पर लागू थी?',
    'Upon whom was the Tinkathia system imposed?',
    $json$[{"key":"A","text_hi":"उद्योगपतियों पर","text_en":"Industrialists"},{"key":"B","text_hi":"व्यापारियों पर","text_en":"Merchants"},{"key":"C","text_hi":"श्रमिकों पर","text_en":"Factory workers"},{"key":"D","text_hi":"किसानों पर","text_en":"Peasants / Farmers"}]$json$::jsonb, 'D',
    'चम्पारण में नील की खेती करने वाले लोगों को याद करें।', 'Recall the indigo cultivators of Champaran, Bihar.',
    'तिनकठिया प्रणाली बिहार के चम्पारण के नील किसानों पर लागू थी, जिसमें 20 कट्ठे में 3 कट्ठे पर नील उगाना अनिवार्य था।', 'The Tinkathia system was imposed on indigo peasants of Champaran, forcing indigo on 3/20 of their land.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Jallianwala Bagh', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'जलियांवाला बाग हत्याकांड के विरोध में किसने अपनी "नाइटहुड (Knighthood)" की उपाधि त्याग दी थी?',
    'Who renounced his "Knighthood" title in protest against the Jallianwala Bagh Massacre?',
    $json$[{"key":"A","text_hi":"महात्मा गांधी","text_en":"Mahatma Gandhi"},{"key":"B","text_hi":"रवींद्रनाथ टैगोर","text_en":"Rabindranath Tagore"},{"key":"C","text_hi":"जवाहरलाल नेहरू","text_en":"Jawaharlal Nehru"},{"key":"D","text_hi":"डॉ. राजेंद्र प्रसाद","text_en":"Dr. Rajendra Prasad"}]$json$::jsonb, 'B',
    'गांधीजी ने "कैसर-ए-हिंद" लौटाई थी, जबकि "नाइटहुड" राष्ट्रगान के रचयिता ने लौटाई थी।', 'Gandhi returned Kaiser-i-Hind; the author of India’s National Anthem returned Knighthood.',
    'रवींद्रनाथ टैगोर ने 13 अप्रैल 1919 के जलियांवाला बाग नरसंहार के विरोध में ब्रिटिश "नाइटहुड" उपाधि वापस कर दी।', 'Rabindranath Tagore renounced his British Knighthood in protest against the 13 April 1919 Jallianwala Bagh massacre.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Purna Swaraj', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'भारतीय राष्ट्रीय कांग्रेस के किस अधिवेशन में "पूर्ण स्वराज" का प्रस्ताव पारित किया गया था?',
    'At which session of the Indian National Congress was the "Purna Swaraj" resolution passed?',
    $json$[{"key":"A","text_hi":"1920 नागपुर अधिवेशन","text_en":"1920 Nagpur Session"},{"key":"B","text_hi":"1929 लाहौर अधिवेशन","text_en":"1929 Lahore Session"},{"key":"C","text_hi":"1916 लखनऊ अधिवेशन","text_en":"1916 Lucknow Session"},{"key":"D","text_hi":"1931 कराची अधिवेशन","text_en":"1931 Karachi Session"}]$json$::jsonb, 'B',
    'जवाहरलाल नेहरू की अध्यक्षता में रावी नदी के तट पर 1929 में यह प्रस्ताव पारित हुआ।', 'Passed in 1929 on the banks of River Ravi under Jawaharlal Nehru.',
    'दिसंबर 1929 के लाहौर अधिवेशन में पूर्ण स्वराज का प्रस्ताव पारित हुआ और 26 जनवरी 1930 को प्रथम स्वतंत्रता दिवस मनाने का निर्णय लिया गया।', 'The Purna Swaraj resolution was passed at the December 1929 Lahore Session under Jawaharlal Nehru.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Rowlatt Act 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2022',
    'रॉलेट एक्ट (1919) क्या था? भारतीयों ने इसे "काला कानून" क्यों कहा?',
    'What was the Rowlatt Act (1919)? Why did Indians call it a "Black Law"?',
    NULL, NULL,
    'बिना मुकदमे 2 वर्ष कारावास का प्रावधान लिखें।', 'Mention detention for 2 years without trial.',
    NULL, NULL,
    'मार्च 1919 में ब्रिटिश सरकार ने क्रांतिकारी गतिविधियों को कुचलने के लिए **रॉलेट एक्ट** पारित किया। इसके अनुसार सरकार किसी भी भारतीय को **केवल संदेह के आधार पर बिना मुकदमा चलाए 2 वर्ष तक जेल** में बंद रख सकती थी। इसमें न अपील, न वकील और न दलील की अनुमति थी — इसलिए भारतीयों ने इसे **काला कानून** कहा।', 'Passed in March 1919 by the British, the **Rowlatt Act** empowered the government to imprison any Indian political activist for **up to 2 years without trial** on mere suspicion. Because it stripped citizens of appeal, legal defence, and fair hearing, Indians condemned it as a **Black Law**.',
    $json$[{"cue_hi":"मार्च 1919 में न्यायाधीश सिडनी रॉलेट की समिति से पारित","cue_en":"Passed March 1919 under Justice Sydney Rowlatt"},{"cue_hi":"बिना मुकदमे 2 वर्ष कैद (न अपील, न वकील, न दलील)","cue_en":"2-year detention without trial, appeal, or lawyer"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"1919 के रॉलेट एक्ट का प्रावधान (बिना मुकदमे 2 साल जेल)","criterion_en":"States 1919 Act provision: 2 years jail without trial"},{"step_no":2,"marks":1,"criterion_hi":"नागरिक अधिकार हनन के कारण काला कानून कहे जाने का तर्क","criterion_en":"Explains why it was opposed as a Black Law"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000000-0030-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Champaran 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'चम्पारण सत्याग्रह (1917) के कारणों, घटनाक्रम एवं भारतीय राष्ट्रीय आंदोलन में इसके महत्व का वर्णन करें।',
    'Describe the causes, course, and significance of the Champaran Satyagraha (1917) in India’s freedom struggle.',
    NULL, NULL,
    '4 स्पष्ट शीर्षकों में लिखें: (1) कारण/तिनकठिया, (2) राजकुमार शुक्ल व गांधीजी का आगमन, (3) परिणाम, (4) राष्ट्रीय महत्व।', 'Structure into 4 crisp headings: Causes (Tinkathia), Gandhi’s Arrival, Result (1918 Act), and National Significance.',
    NULL, NULL,
    '**1. कारण (तिनकठिया प्रणाली):** बिहार के चम्पारण में अंग्रेज़ नीलहे बागान मालिक किसानों से उनकी भूमि के 3/20 भाग (प्रति बीघा 3 कट्ठा) पर जबरन नील की खेती कराते थे। इससे मिट्टी की उर्वरता नष्ट होती थी और कृत्रिम रंग आने के बाद किसानों से भारी मुआवज़ा (तवान) वसूला जाने लगा।

**2. गांधीजी का आगमन (अप्रैल 1917):** चम्पारण के किसान **राजकुमार शुक्ल** के अनुरोध पर गांधीजी मोतिहारी व बेतिया पहुँचे। **डॉ. राजेंद्र प्रसाद**, ब्रजकिशोर प्रसाद व अनुग्रह नारायण सिन्हा ने उनके साथ हज़ारों किसानों के बयान दर्ज किए।

**3. तात्कालिक परिणाम:** जन-दबाव में ब्रिटिश सरकार ने चम्पारण एग्रेरियन कमिटी बनाई और **चम्पारण कृषि अधिनियम (1918)** पारित कर तिनकठिया प्रथा समाप्त कर दी तथा अवैध वसूली का 25% लौटाया गया।

**4. ऐतिहासिक महत्व:** यह भारत में गांधीजी के **सत्याग्रह का प्रथम सफल प्रयोग** था। इसने भारतीय स्वतंत्रता संग्राम को शहरों से निकालकर गाँवों और किसानों तक पहुँचाया।', '**1. Causes (Tinkathia System):** European indigo planters in Champaran (Bihar) forced peasants to grow indigo on 3/20 of their land, exhausting soil fertility and later demanding heavy illegal dues.

**2. Arrival of Gandhi (April 1917):** Invited persistently by peasant **Raj Kumar Shukla**, Mahatma Gandhi reached Motihari and Bettiah, joined by **Dr. Rajendra Prasad**, Brajkishore Prasad, and Anugrah Narayan Sinha to record thousands of peasant testimonies.

**3. Immediate Result:** Bowing to peaceful mass resolve, the British appointed the Champaran Agrarian Committee and enacted the **Champaran Agrarian Act (1918)**, abolishing Tinkathia and refunding 25% of illegal exactions.

**4. Historical Significance:** It was Gandhi’s **first triumphant Satyagraha in India**, transforming the freedom movement from an elite urban debate into a mass peasant revolution.',
    $json$[{"cue_hi":"तिनकठिया = 3/20 भूमि पर जबरन नील","cue_en":"Tinkathia = forced indigo on 3/20 land"},{"cue_hi":"राजकुमार शुक्ल + डॉ. राजेंद्र प्रसाद (अप्रैल 1917)","cue_en":"Raj Kumar Shukla + Dr. Rajendra Prasad (Apr 1917)"},{"cue_hi":"1918 अधिनियम = प्रथा समाप्त + 25% वापसी","cue_en":"1918 Act = abolished + 25% refund"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"तिनकठिया प्रथा व किसानों के शोषण का सटीक विवरण","criterion_en":"Explains Tinkathia system and peasant exploitation"},{"step_no":2,"marks":1.5,"criterion_hi":"राजकुमार शुक्ल, गांधीजी व बिहार के नेताओं की भूमिका","criterion_en":"Covers Raj Kumar Shukla, Gandhi, and Bihar leaders"},{"step_no":3,"marks":1,"criterion_hi":"चम्पारण कृषि अधिनियम 1918 व 25% वापसी का उल्लेख","criterion_en":"States 1918 Agrarian Act & 25% refund"},{"step_no":4,"marks":1,"criterion_hi":"भारत में प्रथम सफल सत्याग्रह के रूप में महत्व","criterion_en":"Highlights national significance as first Satyagraha"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Kisan Sabha', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'स्वामी सहजानंद सरस्वती और अखिल भारतीय किसान सभा (1936) के बारे में मुख्य तथ्य क्या हैं?',
    'What are the key facts about Swami Sahajanand Saraswati and the All India Kisan Sabha (1936)?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिहार प्रांतीय किसान सभा (1929) और अखिल भारतीय किसान सभा (1936) के संस्थापक व प्रथम अध्यक्ष कौन थे?",
  "front_en": "Who founded the Bihar Provincial Kisan Sabha (1929) and presided over the All India Kisan Sabha (1936)?",
  "back_hi": "बिहार के महान किसान नेता स्वामी सहजानंद सरस्वती। उन्होंने 1929 में सोनपुर में बिहार प्रांतीय किसान सभा तथा 11 अप्रैल 1936 को लखनऊ में अखिल भारतीय किसान सभा का नेतृत्व किया।",
  "back_en": "Bihar’s iconic peasant leader Swami Sahajanand Saraswati, who formed the Bihar Provincial Kisan Sabha at Sonepur (1929) and presided over the All India Kisan Sabha at Lucknow (1936).",
  "pronunciation_hi": "स्वा-मी स-ह-जा-नंद स-र-स्व-ती",
  "mnemonic_hi": "1929 सोनपुर (बिहार) → 1936 लखनऊ (अखिल भारतीय) = स्वामी सहजानंद!",
  "mnemonic_en": "1929 Sonepur (Bihar) → 1936 Lucknow (All India) = Swami Sahajanand!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Dandi March Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'दांडी यात्रा और नमक कानून भंग करने का सही ऐतिहासिक वाक्य क्रम में जोड़ें:',
    'Arrange the tokens to form the accurate historical statement on Dandi March:',
    NULL, NULL,
    'दांडी मार्च 12 मार्च 1930 को शुरू हुआ और 6 अप्रैल 1930 को नमक कानून टूटा।', 'Dandi March started on 12 March 1930 and broke the Salt Law on 6 April 1930.',
    'महात्मा गांधी ने 12 मार्च 1930 को साबरमती आश्रम से दांडी यात्रा शुरू कर 6 अप्रैल 1930 को नमक कानून तोड़ा।', 'Mahatma Gandhi began the Dandi March on 12 March 1930 from Sabarmati and broke the Salt Law on 6 April 1930.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर दांडी यात्रा का वाक्य पूरा करें",
  "prompt_en": "Arrange tokens in order to complete the Dandi March historical fact",
  "grammar_formula": "नेता + तिथि + घटना + परिणाम",
  "tokens": [
    "महात्मा गांधी ने",
    "6 अप्रैल 1930 को",
    "दांडी में",
    "नमक कानून",
    "तोड़ा"
  ],
  "distractors": [
    "1917 को",
    "लखनऊ में",
    "रॉलेट एक्ट"
  ],
  "correct_sentence": "महात्मा गांधी ने 6 अप्रैल 1930 को दांडी में नमक कानून तोड़ा",
  "pronunciation_hi": "म-हात्-मा गां-धी ने छ-ह अ-प्रैल उन-नीस सौ तीस को दां-डी में न-मक का-नून तो-ड़ा"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Chauri Chaura Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'असहयोग आंदोलन के स्थगन का कारण बताने वाला शुद्ध वाक्य क्रम में बनाएँ:',
    'Assemble the exact historical sentence explaining why Non-Cooperation was suspended:',
    NULL, NULL,
    '1922 के गोरखपुर जिले के कांड को याद करें।', 'Recall the February 1922 incident in Gorakhpur district.',
    '5 फ़रवरी 1922 के चौरी-चौरा कांड के कारण गांधीजी ने असहयोग आंदोलन स्थगित किया।', 'Following the Chauri Chaura incident of 5 February 1922, Gandhi suspended the Non-Cooperation Movement.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "असहयोग आंदोलन स्थगित होने का सही ऐतिहासिक कारण क्रम में जोड़ें",
  "prompt_en": "Order the tokens to state the exact cause of Non-Cooperation suspension",
  "grammar_formula": "घटना + कारण + नेता + निर्णय",
  "tokens": [
    "चौरी-चौरा कांड",
    "के बाद",
    "गांधीजी ने",
    "असहयोग आंदोलन",
    "स्थगित किया"
  ],
  "distractors": [
    "दांडी मार्च",
    "तिनकठिया",
    "शुरू किया"
  ],
  "correct_sentence": "चौरी-चौरा कांड के बाद गांधीजी ने असहयोग आंदोलन स्थगित किया",
  "pronunciation_hi": "चौ-री चौ-रा कांड के बाद गां-धी-जी ने अ-स-ह-योग आन-दो-लन स्थ-गित कि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Bihar CDM Strategy', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '1930 के सविनय अवज्ञा आंदोलन में बिहार के एक ग्रामीण सत्याग्रही की सही रणनीति चुनें:',
    'Choose the authentic strategy used by a rural Bihar Satyagrahi during Civil Disobedience (1930):',
    NULL, NULL,
    'बिहार स्थलरुद्ध राज्य है जहाँ समुद्र तट नहीं है — इसलिए कौन-सा स्थानीय ब्रिटिश कर विरोध का मुख्य केंद्र बना?', 'Bihar is landlocked with no coastline — which rural British tax became the main target of protest?',
    'समुद्र न होने के कारण बिहार के सारण, चम्पारण व भागलपुर में चौकीदारी कर न देने का शांतिपूर्ण आंदोलन सविनय अवज्ञा का सबसे सशक्त रूप बना।', 'With no sea coast, peaceful refusal of the rural Chowkidari Tax alongside saline-soil salt making became Bihar’s strongest form of Civil Disobedience.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बिहार सत्याग्रह परिदृश्य (अप्रैल 1930 — सारण व चम्पारण)",
  "scene_title_en": "Bihar Satyagraha Scene (April 1930 — Saran & Champaran)",
  "prompt_hi": "दांडी में नमक कानून टूट चुका है। बिहार में समुद्र नहीं है — यहाँ के गाँवों में सविनय अवज्ञा का सबसे प्रभावी अहिंसक कदम क्या था?",
  "prompt_en": "Salt Law has been broken at Dandi. Since Bihar has no coastline, what was the most effective non-violent Civil Disobedience action in Bihar villages?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "सविनय अवज्ञा (1930) — तटीय भारत बनाम बिहार",
    "title_en": "Civil Disobedience (1930) — Coastal India vs Bihar",
    "headers_hi": [
      "क्षेत्र",
      "भौगोलिक स्थिति",
      "प्रमुख अहिंसक कार्यक्रम"
    ],
    "headers_en": [
      "Region",
      "Geography",
      "Primary Non-Violent Action"
    ],
    "rows": [
      {
        "cells_hi": [
          "गुजरात / दांडी",
          "समुद्र तट",
          "समुद्री जल से नमक कानून तोड़ना"
        ],
        "cells_en": [
          "Gujarat / Dandi",
          "Sea coast",
          "Making sea salt to break Salt Law"
        ]
      },
      {
        "cells_hi": [
          "बिहार के गाँव",
          "स्थलरुद्ध (समुद्र नहीं)",
          "किस स्थानीय कर व उपाय का चयन?"
        ],
        "cells_en": [
          "Bihar Villages",
          "Landlocked (no sea)",
          "Which local tax & method was chosen?"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "चौकीदारी कर न देना और नोनिया मिट्टी से नमक बनाना",
      "label_en": "Refusing Chowkidari Tax and making salt from saline soil"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल समुद्र तट की प्रतीक्षा कर आंदोलन स्थगित रखना",
      "label_en": "Postponing the movement until reaching a coastline"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "ब्रिटिश विधान परिषद में केवल याचिका भेजना",
      "label_en": "Sending only formal petitions to the British council"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "थानों पर हिंसक हमला कर हथियार लूटना",
      "label_en": "Launching violent attacks on police stations"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Ghadar Party', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'गदर पार्टी की स्थापना किसने और कब की थी?',
    'Who founded the Ghadar Party and in which year?',
    $json$[{"key":"A","text_hi":"लाला हरदयाल, 1913 ई.","text_en":"Lala Hardayal, 1913"},{"key":"B","text_hi":"चंद्रशेखर आज़ाद, 1920 ई.","text_en":"Chandrashekhar Azad, 1920"},{"key":"C","text_hi":"गुरदयाल सिंह, 1916 ई.","text_en":"Gurdayal Singh, 1916"},{"key":"D","text_hi":"सोहन सिंह भाखना, 1918 ई.","text_en":"Sohan Singh Bhakna, 1918"}]$json$::jsonb, 'A',
    'यह क्रांतिकारी दल अमेरिका के सैन फ्रांसिस्को शहर में प्रथम विश्व युद्ध से एक वर्ष पूर्व बना था।', 'Formed in San Francisco, USA, one year before World War I began.',
    '1913 ई. में लाला हरदयाल ने अमेरिका के सैन फ्रांसिस्को में गदर पार्टी की स्थापना की थी।', 'Lala Hardayal founded the Ghadar Party in San Francisco in 1913.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Bardoli Title', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'वल्लभभाई पटेल को "सरदार" की उपाधि किस किसान आंदोलन के दौरान दी गई?',
    'During which peasant movement was Vallabhbhai Patel given the title "Sardar"?',
    $json$[{"key":"A","text_hi":"चम्पारण आंदोलन","text_en":"Champaran Movement"},{"key":"B","text_hi":"खेड़ा आंदोलन","text_en":"Kheda Movement"},{"key":"C","text_hi":"बारदोली आंदोलन","text_en":"Bardoli Movement"},{"key":"D","text_hi":"अहमदाबाद आंदोलन","text_en":"Ahmedabad Movement"}]$json$::jsonb, 'C',
    '1928 में गुजरात के एक तालुका में लगान वृद्धि के विरुद्ध सफल आंदोलन याद करें।', 'Recall the 1928 successful no-tax peasant satyagraha in a Gujarat taluka.',
    '1928 के बारदोली किसान सत्याग्रह के सफल नेतृत्व के बाद वहाँ की महिलाओं की ओर से वल्लभभाई पटेल को "सरदार" की उपाधि मिली।', 'Following the triumphant 1928 Bardoli Satyagraha, the women of Bardoli honoured Vallabhbhai Patel with the title "Sardar".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Poona Pact', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'सितंबर 1932 का "पूना पैक्ट (Poona Pact)" किन दो नेताओं के बीच हुआ था?',
    'Between which two leaders was the September 1932 "Poona Pact" signed?',
    $json$[{"key":"A","text_hi":"महात्मा गांधी और डॉ. बी.आर. अंबेडकर","text_en":"Mahatma Gandhi and Dr. B.R. Ambedkar"},{"key":"B","text_hi":"महात्मा गांधी और लॉर्ड इरविन","text_en":"Mahatma Gandhi and Lord Irwin"},{"key":"C","text_hi":"जवाहरलाल नेहरू और मोहम्मद अली जिन्ना","text_en":"Jawaharlal Nehru and M.A. Jinnah"},{"key":"D","text_hi":"चितरंजन दास और मोतीलाल नेहरू","text_en":"C.R. Das and Motilal Nehru"}]$json$::jsonb, 'A',
    'यह समझौता यरवदा जेल में दलित वर्गों के लिए संयुक्त निर्वाचन व आरक्षित सीटों के प्रश्न पर हुआ था।', 'Signed at Yerwada Jail over joint electorates and reserved seats for Depressed Classes.',
    'सितंबर 1932 में महात्मा गांधी और डॉ. भीमराव अंबेडकर के बीच पूना पैक्ट हुआ, जिसमें संयुक्त निर्वाचन के भीतर दलितों के लिए आरक्षित सीटों की व्यवस्था की गई।', 'The Poona Pact (Sept 1932) was signed between Mahatma Gandhi and Dr. B.R. Ambedkar providing reserved seats under joint electorates.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Lucknow Pact', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'लखनऊ समझौता (कांग्रेस एवं मुस्लिम लीग के बीच) किस वर्ष हुआ था?',
    'In which year was the Lucknow Pact (between Congress and Muslim League) signed?',
    $json$[{"key":"A","text_hi":"1918 ई.","text_en":"1918"},{"key":"B","text_hi":"1920 ई.","text_en":"1920"},{"key":"C","text_hi":"1916 ई.","text_en":"1916"},{"key":"D","text_hi":"1922 ई.","text_en":"1922"}]$json$::jsonb, 'C',
    'इसी अधिवेशन में राजकुमार शुक्ल महात्मा गांधी से मिलकर उन्हें चम्पारण आने का न्योता दे रहे थे।', 'At this very session, Raj Kumar Shukla met Mahatma Gandhi to invite him to Champaran.',
    'दिसंबर 1916 में लखनऊ समझौता हुआ जिसमें कांग्रेस के गरम व नरम दल तथा मुस्लिम लीग एकजुट हुए।', 'The Lucknow Pact was signed in December 1916, uniting Congress moderates, extremists, and the Muslim League.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0001-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch1', 'Kisan Sabha 1936', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '1936 में लखनऊ में स्थापित अखिल भारतीय किसान सभा के प्रथम अध्यक्ष कौन चुने गए थे?',
    'Who was elected the first President of the All India Kisan Sabha founded at Lucknow in 1936?',
    $json$[{"key":"A","text_hi":"एन.जी. रंगा","text_en":"N.G. Ranga"},{"key":"B","text_hi":"लाला लाजपत राय","text_en":"Lala Lajpat Rai"},{"key":"C","text_hi":"बाबा रामचंद्र","text_en":"Baba Ramchandra"},{"key":"D","text_hi":"स्वामी सहजानंद सरस्वती","text_en":"Swami Sahajanand Saraswati"}]$json$::jsonb, 'D',
    'वे बिहार के महान किसान नेता थे जिन्होंने 1929 में सोनपुर में बिहार प्रांतीय किसान सभा भी बनाई थी।', 'He was Bihar’s great peasant leader who also founded the Bihar Provincial Kisan Sabha in 1929.',
    'अप्रैल 1936 में लखनऊ में गठित अखिल भारतीय किसान सभा के प्रथम अध्यक्ष बिहार के स्वामी सहजानंद सरस्वती थे (एन.जी. रंगा महासचिव थे)।', 'Swami Sahajanand Saraswati of Bihar became the first President of the All India Kisan Sabha in April 1936 (N.G. Ranga was General Secretary).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-SST-CH2 — Rise of Nationalism in Europe
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: यूरोप में राष्ट्रवाद का उदय",
  "title_en": "30-Second Mindmap: Rise of Nationalism in Europe",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst2-root",
    "label_hi": "यूरोप में राष्ट्रवाद (1789–1871)",
    "label_en": "European Nationalism (1789–1871)",
    "subtitle_hi": "फ्रांसीसी क्रांति से इटली व जर्मनी के एकीकरण तक",
    "subtitle_en": "From French Revolution to Italian & German Unification"
  },
  "branches": [
    {
      "id": "sst2-b1",
      "label_hi": "1. फ्रांसीसी क्रांति व मेटरनिख युग",
      "label_en": "1. French Revolution & Metternich Era",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst2-b1a",
          "label_hi": "1789 फ्रांसीसी क्रांति व 1804 नेपोलियन संहिता",
          "label_en": "1789 French Revolution & 1804 Napoleonic Code"
        },
        {
          "id": "sst2-b1b",
          "label_hi": "1815 वियना सम्मेलन: ऑस्ट्रियाई चांसलर मेटरनिख (1815–1848)",
          "label_en": "1815 Vienna Congress: Austrian Chancellor Metternich (1815–48)"
        },
        {
          "id": "sst2-b1c",
          "label_hi": "1830 जुलाई क्रांति (चार्ल्स X का पतन) व 1848 क्रांति (मेटरनिख का अंत)",
          "label_en": "1830 July Revolution & 1848 Revolution (End of Metternich)"
        }
      ]
    },
    {
      "id": "sst2-b2",
      "label_hi": "2. इटली का एकीकरण (1871)",
      "label_en": "2. Unification of Italy (1871)",
      "color": "#059669",
      "children": [
        {
          "id": "sst2-b2a",
          "label_hi": "मेजिनी (आत्मा): यंग इटली (1831), यंग यूरोप (1834), कार्बोनरी सदस्य",
          "label_en": "Mazzini (Soul): Young Italy (1831), Young Europe (1834), Carbonari"
        },
        {
          "id": "sst2-b2b",
          "label_hi": "काउंट कावूर (कूटनीतिज्ञ): सार्डिनिया-पीडमोंट के प्रधानमंत्री (विक्टर इमैनुएल II)",
          "label_en": "Count Cavour (Diplomat): PM of Piedmont-Sardinia under Victor Emmanuel II"
        },
        {
          "id": "sst2-b2c",
          "label_hi": "गैरीबाल्डी (तलवार): पेशे से नाविक, लाल कुर्ती सेना, सिसिली-नेपल्स विजय",
          "label_en": "Garibaldi (Sword): Sailor, Red Shirts army, conquered Sicily & Naples"
        }
      ]
    },
    {
      "id": "sst2-b3",
      "label_hi": "3. जर्मनी का एकीकरण (1871)",
      "label_en": "3. Unification of Germany (1871)",
      "color": "#B45309",
      "children": [
        {
          "id": "sst2-b3a",
          "label_hi": "जालवेरीन (1834): व्यापारियों का शुल्क संघ (आर्थिक एकता)",
          "label_en": "Zollverein (1834): Merchants’ customs union (economic unity)"
        },
        {
          "id": "sst2-b3b",
          "label_hi": "ऑटो वॉन बिस्मार्क: प्रशा के चांसलर, \"रक्त एवं लौह\" नीति",
          "label_en": "Otto von Bismarck: Prussian Chancellor, \"Blood and Iron\" policy"
        },
        {
          "id": "sst2-b3c",
          "label_hi": "3 युद्ध: डेनमार्क (1864), सेडोवा (1866), सेडॉन (1870) → फ्रैंकफर्ट संधि (1871)",
          "label_en": "3 Wars: Denmark (1864), Sadowa (1866), Sedan (1870) → Frankfurt Treaty (1871)"
        }
      ]
    },
    {
      "id": "sst2-b4",
      "label_hi": "4. यूनान, हंगरी व बाल्कन राष्ट्रवाद",
      "label_en": "4. Greece, Hungary & Balkan Nationalism",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst2-b4a",
          "label_hi": "यूनान स्वतंत्रता संग्राम: एड्रियानोपुल संधि (1829) व 1832 में स्वतंत्र राष्ट्र",
          "label_en": "Greek Independence: Treaty of Adrianople (1829) & free nation in 1832"
        },
        {
          "id": "sst2-b4b",
          "label_hi": "तुर्की = \"यूरोप का मरीज\" (ऑटोमन साम्राज्य का पतन)",
          "label_en": "Turkey = \"Sick Man of Europe\" (decline of Ottoman Empire)"
        },
        {
          "id": "sst2-b4c",
          "label_hi": "हंगरी की भाषा मैग्यार; कोसुथ व फ्रांसिस डिक प्रमुख नेता",
          "label_en": "Hungary’s language Magyar; Kossuth & Francis Deak led nationalism"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst2-sec1-vienna",
    "order": 1,
    "heading_hi": "1. फ्रांसीसी क्रांति (1789), नेपोलियन एवं मेटरनिख युग (1815–1848)",
    "heading_en": "1. French Revolution (1789), Napoleon & Metternich Era (1815–1848)",
    "analogy_hi": "सोचिए कि एक पुराने ज़मींदार के बगीचे में आज़ादी के बीज उग आए (1789 फ्रांसीसी क्रांति)। फिर 1815 में कई पुराने राजा इकट्ठे होकर एक सख्त पहरेदार **मेटरनिख** को बिठा देते हैं कि कोई नया पौधा न उगने पाए। पर 1830 और 1848 में ऐसी आँधी चली कि पहरेदार खुद भाग गया — यही था **यूरोप में राष्ट्रवाद का उभार**!",
    "analogy_en": "Imagine freedom seeds sprouting in an old feudal estate (1789 French Revolution). In 1815, monarchies appoint a strict guard — **Metternich** — to stop every democratic shoot. Yet storms in 1830 and 1848 blew the guard away — that was the unstoppable rise of **European Nationalism**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "फ्रांसीसी क्रांति से 1848 की क्रांति तक का घटनाक्रम",
      "title_en": "Chronology from French Revolution to 1848 Revolution",
      "events": [
        {
          "year": "1789",
          "title_hi": "फ्रांसीसी क्रांति",
          "title_en": "French Revolution",
          "detail_hi": "स्वतंत्रता, समानता व बंधुत्व के विचार से आधुनिक राष्ट्रवाद का जन्म।",
          "detail_en": "Birth of modern nationalism through Liberty, Equality, Fraternity.",
          "highlight": true
        },
        {
          "year": "1804",
          "title_hi": "नेपोलियन संहिता (Civil Code)",
          "title_en": "Napoleonic Code",
          "detail_hi": "जन्मजात विशेषाधिकार समाप्त, जर्मन राइन राज्य संघ का निर्माण।",
          "detail_en": "Abolished feudal privileges; created German Confederation of the Rhine."
        },
        {
          "year": "1815",
          "title_hi": "वियना सम्मेलन व मेटरनिख युग",
          "title_en": "Vienna Congress & Metternich Era",
          "detail_hi": "ऑस्ट्रियाई चांसलर मेटरनिख की मेज़बानी में पुरानी राजतंत्र व्यवस्था की पुनर्स्थापना।",
          "detail_en": "Hosted by Austrian Chancellor Metternich to restore conservative monarchies.",
          "highlight": true
        },
        {
          "year": "1829",
          "title_hi": "एड्रियानोपुल की संधि",
          "title_en": "Treaty of Adrianople",
          "detail_hi": "तुर्की के ऑटोमन शासन से यूनान को स्वायत्तता; 1832 में स्वतंत्र राष्ट्र बना।",
          "detail_en": "Granted Greek autonomy from Ottoman Turkey; independent in 1832."
        },
        {
          "year": "1830",
          "title_hi": "जुलाई 1830 की फ्रांसीसी क्रांति",
          "title_en": "July Revolution of 1830",
          "detail_hi": "निरंकुश राजा चार्ल्स X का पतन; लुई फिलिप नया उदारवादी शासक बना।",
          "detail_en": "Despotic Charles X overthrown; Louis Philippe became constitutional king."
        },
        {
          "year": "1848",
          "title_hi": "1848 की क्रांति व मेटरनिख का पतन",
          "title_en": "1848 Revolution & Fall of Metternich",
          "detail_hi": "लुई फिलिप का पतन, फ्रांस में गणतंत्र और मेटरनिख युग (1815–48) का अंत।",
          "detail_en": "Louis Philippe fled, Republic declared, and Metternich Era ended.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### राष्ट्रवाद क्या है? (BSEB 2-अंक का अनिवार्य प्रश्न)\n**राष्ट्रवाद** एक ऐसी आधुनिक राजनीतिक और सांस्कृतिक चेतना है जिसमें किसी निश्चित भौगोलिक क्षेत्र में रहने वाले लोग साझा इतिहास, भाषा, संस्कृति और परंपरा के कारण स्वयं को एक **एकीकृत राष्ट्र** का सदस्य मानते हैं।\n\n### वियना सम्मेलन (1815) और मेटरनिख व्यवस्था\nनेपोलियन के पतन (वाटरलू युद्ध, 1815) के बाद ब्रिटेन, रूस, प्रशा और ऑस्ट्रिया ने वियना में बैठक की, जिसकी अध्यक्षता ऑस्ट्रिया के घोर प्रतिक्रियावादी चांसलर **मेटरनिख** ने की। उसका उद्देश्य यूरोप में 1789 से पहले की राजतंत्रीय व्यवस्था लौटाना था। **1815 से 1848** तक का काल **मेटरनिख युग** कहलाता है। मेटरनिख ने ही कहा था — *\"जब फ्रांस छींकता है तो बाकी यूरोप को सर्दी-जुकाम हो जाता है।\"*\n\n### 1830 एवं 1848 की फ्रांसीसी क्रांतियाँ\n- **जुलाई 1830 क्रांति:** बूर्बो वंश के राजा **चार्ल्स दशम (Charles X)** और उसके प्रतिक्रियावादी प्रधानमंत्री **पॉलिग्नेक** के विरुद्ध जनता ने विद्रोह किया। चार्ल्स X इंग्लैंड भाग गया और ऑर्लियंस वंश का **लुई फिलिप** राजा बना।\n- **फ़रवरी 1848 क्रांति:** लुई फिलिप के प्रधानमंत्री **गीज़ो** की पूँजीपति-परस्त नीतियों व भुखमरी से त्रस्त जनता ने विद्रोह कर दिया। लुई फिलिप भाग गया और इसका असर ऑस्ट्रिया तक पहुँचा जिससे **मेटरनिख युग समाप्त** हो गया।",
    "concept_md_en": "### What Is Nationalism? (Mandatory BSEB 2-Mark Question)\n**Nationalism** is a modern political and cultural consciousness in which people sharing a common territory, history, language, and heritage feel united as one sovereign nation.\n\n### Vienna Congress (1815) & Metternich System\nAfter Napoleon’s defeat at Waterloo (1815), Britain, Russia, Prussia, and Austria met at Vienna under conservative Austrian Chancellor **Metternich** to restore pre-1789 monarchies. The period **1815–1848** is called the **Metternich Era**. Metternich famously remarked: *\"When France sneezes, the rest of Europe catches cold.\"*\n\n### Revolutions of 1830 and 1848\n- **July 1830 Revolution:** Parisians overthrew despotic Bourbon King **Charles X** and reactionary PM **Polignac**, installing constitutional monarch **Louis Philippe**.\n- **February 1848 Revolution:** Widespread hunger and PM **Guizot’s** elitist policies sparked revolt; Louis Philippe fled, and revolutions swept Austria, **ending the Metternich Era**.",
    "exam_tip_hi": "BSEB में बार-बार पूछा जाता है: \"मेटरनिख कौन था?\" → **ऑस्ट्रिया का चांसलर**। \"वियना सम्मेलन कब हुआ?\" → **1815 ई.**। \"जर्मन राइन राज्य का निर्माण किसने किया?\" → **नेपोलियन बोनापार्ट**।",
    "exam_tip_en": "Repeated BSEB MCQs: \"Who was Metternich?\" → **Chancellor of Austria**. \"Vienna Congress year?\" → **1815**. \"Who formed the German Confederation of the Rhine?\" → **Napoleon Bonaparte**.",
    "glossary_terms": [
      {
        "term_hi": "मेटरनिख युग",
        "term_en": "Metternich Era",
        "pronunciation_hi": "मे-टर-निख युग",
        "definition_hi": "1815 से 1848 तक यूरोप में ऑस्ट्रियाई चांसलर मेटरनिख के नेतृत्व वाला प्रतिक्रियावादी और राजतंत्र-समर्थक काल।",
        "definition_en": "Reactionary monarchist era in Europe (1815–1848) dominated by Austrian Chancellor Metternich."
      },
      {
        "term_hi": "नेपोलियन संहिता (1804)",
        "term_en": "Napoleonic Code (1804)",
        "pronunciation_hi": "ने-पो-लि-यन सं-हि-ता",
        "definition_hi": "नेपोलियन द्वारा लागू समान नागरिक कानून जिसने जन्म आधारित सामंती विशेषाधिकार समाप्त किए।",
        "definition_en": "Uniform Civil Code introduced by Napoleon abolishing feudal birth privileges."
      }
    ],
    "quick_check": {
      "q_hi": "जुलाई 1830 की क्रांति के बाद फ्रांस का शासक कौन बना?",
      "q_en": "Who became the ruler of France after the July Revolution of 1830?",
      "answer_hi": "ऑर्लियंस वंश का लुई फिलिप (चार्ल्स X के भागने के बाद)।",
      "answer_en": "Louis Philippe of the Orleans dynasty (after Charles X fled)."
    }
  },
  {
    "id": "sst2-sec2-italy",
    "order": 2,
    "heading_hi": "2. इटली का एकीकरण: मेजिनी, काउंट कावूर और गैरीबाल्डी की तिकड़ी",
    "heading_en": "2. Unification of Italy: The Trio of Mazzini, Cavour & Garibaldi",
    "analogy_hi": "इटली का एकीकरण एक **कबड्डी या क्रिकेट टीम** की तरह हुआ जिसमें तीन नायकों के अलग-अलग रोल थे: **मेजिनी = टीम का विचारक/आत्मा**, **काउंट कावूर = चतुर कप्तान/कूटनीतिज्ञ**, और **गैरीबाल्डी = मैदान पर लड़ने वाली तलवार (लाल कुर्ती सेना)**! तीनों के तालमेल से 1871 में अखंड इटली बना।",
    "analogy_en": "Italian unification worked like a winning team with three distinct roles: **Mazzini = the Soul/Ideologue**, **Count Cavour = the Master Diplomat**, and **Garibaldi = the Sword on the battlefield (Red Shirts)**! Together they united Italy by 1871.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "इटली के एकीकरण के तीन महानायक और चरण (1831–1871)",
      "title_en": "Three Architects & Stages of Italian Unification (1831–1871)",
      "direction": "LR",
      "steps": [
        {
          "id": "i1",
          "label_hi": "मेजिनी (आत्मा)",
          "label_en": "Mazzini (Soul)",
          "detail_hi": "कार्बोनरी सदस्य; यंग इटली (1831) व यंग यूरोप (1834)",
          "detail_en": "Carbonari member; Young Italy (1831) & Young Europe (1834)",
          "accent": "indigo"
        },
        {
          "id": "i2",
          "label_hi": "काउंट कावूर (कूटनीति)",
          "label_en": "Count Cavour (Diplomacy)",
          "detail_hi": "सार्डिनिया-पीडमोंट के PM; फ्रांस की मदद से उत्तरी इटली (लोम्बार्डी) जीता",
          "detail_en": "PM of Piedmont-Sardinia; allied with France to win Lombardy",
          "accent": "amber"
        },
        {
          "id": "i3",
          "label_hi": "गैरीबाल्डी (तलवार)",
          "label_en": "Garibaldi (Sword)",
          "detail_hi": "पेशे से नाविक; लाल कुर्ती सेना से सिसिली व नेपल्स (1860) जीता",
          "detail_en": "Sailor; led Red Shirts to conquer Sicily & Naples (1860)",
          "accent": "emerald"
        },
        {
          "id": "i4",
          "label_hi": "अखंड इटली (1871)",
          "label_en": "United Italy (1871)",
          "detail_hi": "विक्टर इमैनुएल II सम्राट; वेनेशिया (1866) व रोम (1870–71) जुड़ा",
          "detail_en": "Victor Emmanuel II crowned; Venetia (1866) & Rome (1870–71) merged",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "i1",
          "to": "i2"
        },
        {
          "from": "i2",
          "to": "i3"
        },
        {
          "from": "i3",
          "to": "i4"
        }
      ]
    },
    "concept_md_hi": "### इटली के एकीकरण में बाधक तत्व\n19वीं सदी में इटली 7 छोटे-बड़े राज्यों में बँटा था और **ऑस्ट्रिया** इसका सबसे बड़ा शत्रु था। मध्य इटली में **पोप का राज्य (रोम)** धार्मिक बाधा था।\n\n### तीनों महानायकों का योगदान (BSEB 5-अंक सुपर-हिट)\n1. **ज्यूसेपे मेजिनी (आत्मा/मसीहा):** वे गुप्त क्रांतिकारी संगठन **कार्बोनरी** के सदस्य थे। उन्होंने युवाओं में राष्ट्रप्रेम जगाने हेतु **1831 में \"यंग इटली\"** और **1834 में \"यंग यूरोप\"** की स्थापना की।\n2. **काउंट कावूर (कूटनीतिज्ञ):** सार्डिनिया-पीडमोंट के शासक **विक्टर इमैनुएल द्वितीय** ने कावूर को **प्रधानमंत्री** नियुक्त किया। कावूर ने **क्रीमिया युद्ध (1853–56)** में फ्रांस की मदद कर इटली की समस्या को अंतरराष्ट्रीय मंच पर रखा। 1859 में फ्रांस के नेपोलियन III की मदद से ऑस्ट्रिया को हराकर **लोम्बार्डी** प्राप्त किया।\n3. **ज्यूसेपे गैरीबाल्डी (तलवार):** गैरीबाल्डी **पेशे से नाविक** थे। उन्होंने अपने स्वयंसेवकों की **\"लाल कुर्ती\" (Red Shirts)** सेना बनाकर 1860 में दक्षिण इटली के **सिसिली और नेपल्स** जीते और निस्वार्थ भाव से सम्राट विक्टर इमैनुएल द्वितीय को सौंप दिए (गैरीबाल्डी की त्याग भावना की तुलना भारतीय इतिहासकार लाला लाजपत राय ने भी की)।\n4. **अंतिम चरण (1870–71):** 1866 में वेनेशिया और 1870–71 में फ्रांस-प्रशा युद्ध का लाभ उठाकर **रोम** को इटली की राजधानी बनाकर एकीकरण पूरा हुआ।",
    "concept_md_en": "### Obstacles to Italian Unification\nIn the 19th century, Italy was fragmented into 7 states, with **Austria** as its chief obstacle and the **Papal States (Rome)** dividing north and south.\n\n### Contribution of the Three Heroes (BSEB 5-Mark Classic)\n1. **Giuseppe Mazzini (Soul):** Member of the secret **Carbonari** society; founded **Young Italy (1831)** and **Young Europe (1834)** to awaken nationalist idealism.\n2. **Count Cavour (Diplomat):** Appointed **Prime Minister** of Piedmont-Sardinia by King **Victor Emmanuel II**. By joining the **Crimean War (1853–56)** on France’s side, Cavour internationalised the Italian cause and allied with Napoleon III to win **Lombardy (1859)** from Austria.\n3. **Giuseppe Garibaldi (Sword):** A **sailor by profession**, Garibaldi formed the volunteer **Red Shirts (Lal Kurti)** army, conquered **Sicily and Naples (1860)**, and selflessly handed them to Victor Emmanuel II.\n4. **Completion (1870–71):** Venetia joined in 1866, and during the Franco-Prussian War (1870–71) **Rome** became united Italy’s capital.",
    "exam_tip_hi": "BSEB के 4 गारंटीशुदा 1-अंकीय प्रश्न: (1) गैरीबाल्डी पेशे से क्या था? → **नाविक**। (2) काउंट कावूर को विक्टर इमैनुएल ने किस पद पर नियुक्त किया? → **प्रधानमंत्री**। (3) मेजिनी का संबंध किस संगठन से था? → **कार्बोनरी**। (4) लाल कुर्ती सेना किसने बनाई? → **गैरीबाल्डी**।",
    "exam_tip_en": "4 guaranteed BSEB MCQs: Garibaldi’s profession → **Sailor**; Cavour’s post under Victor Emmanuel II → **Prime Minister**; Mazzini’s secret society → **Carbonari**; Red Shirts founder → **Garibaldi**.",
    "glossary_terms": [
      {
        "term_hi": "कार्बोनरी",
        "term_en": "Carbonari",
        "pronunciation_hi": "कार-बो-न-री",
        "definition_hi": "इटली का एक गुप्त राष्ट्रवादी क्रांतिकारी संगठन जिससे मेजिनी जुड़े थे।",
        "definition_en": "Secret Italian nationalist revolutionary society to which Mazzini belonged."
      },
      {
        "term_hi": "लाल कुर्ती (Red Shirts)",
        "term_en": "Red Shirts",
        "pronunciation_hi": "लाल कुर-ती",
        "definition_hi": "गैरीबाल्डी द्वारा गठित देशभक्त स्वयंसेवकों की सेना जिसने 1860 में सिसिली और नेपल्स को मुक्त कराया।",
        "definition_en": "Volunteer army formed by Garibaldi that liberated Sicily and Naples in 1860."
      }
    ],
    "quick_check": {
      "q_hi": "मेजिनी ने \"यंग इटली\" और \"यंग यूरोप\" की स्थापना क्रमशः किन वर्षों में की?",
      "q_en": "In which years did Mazzini found \"Young Italy\" and \"Young Europe\"?",
      "answer_hi": "यंग इटली — 1831 ई. तथा यंग यूरोप — 1834 ई.।",
      "answer_en": "Young Italy in 1831 and Young Europe in 1834."
    }
  },
  {
    "id": "sst2-sec3-germany",
    "order": 3,
    "heading_hi": "3. जर्मनी का एकीकरण: जालवेरीन (1834) और बिस्मार्क की \"रक्त एवं लौह\" नीति",
    "heading_en": "3. Unification of Germany: Zollverein (1834) & Bismarck’s \"Blood and Iron\" Policy",
    "analogy_hi": "कल्पना कीजिए बिहार के 38 जिलों के बीच हर जिले की सीमा पर अलग-अलग चुंगी (टैक्स) और अलग नोट चलें तो व्यापार कैसे चलेगा? जर्मनी के 39 राज्यों में यही हाल था! पहले **जालवेरीन (1834)** ने व्यापार की दीवारें गिराईं, फिर **बिस्मार्क** ने तीन सटीक युद्ध जीतकर पूरे जर्मनी को एक मज़बूत राष्ट्र बना दिया।",
    "analogy_en": "Imagine if every Bihar district had its own border tax and currency — trade would stall! Germany’s 39 states faced this exact hurdle. First, **Zollverein (1834)** removed trade walls; then **Bismarck** won three decisive wars to forge one united Germany.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिस्मार्क की रक्त एवं लौह नीति — जर्मनी एकीकरण के तीन युद्ध (1864–1871)",
      "title_en": "Bismarck’s Blood & Iron Policy — Three Wars of German Unification (1864–1871)",
      "caption_hi": "आर्थिक एकता (जालवेरीन 1834) के बाद प्रशा के चांसलर बिस्मार्क ने 3 युद्धों से 1871 में जर्मन साम्राज्य बनाया।",
      "caption_en": "After economic unity (Zollverein 1834), Prussian Chancellor Bismarck won 3 wars to proclaim the German Empire in 1871.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 130,
          "height": 68,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 85,
          "y": 46,
          "text_hi": "जालवेरीन (1834)",
          "text_en": "Zollverein (1834)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 85,
          "y": 68,
          "text_hi": "व्यापारियों का संघ",
          "text_en": "Customs Union",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 150,
          "y1": 54,
          "x2": 185,
          "y2": 54,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 188,
          "y": 20,
          "width": 130,
          "height": 68,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 253,
          "y": 46,
          "text_hi": "युद्ध 1: डेनमार्क",
          "text_en": "War 1: Denmark",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 253,
          "y": 68,
          "text_hi": "1864 (श्लेश्विग)",
          "text_en": "1864 (Schleswig)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 318,
          "y1": 54,
          "x2": 353,
          "y2": 54,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 356,
          "y": 20,
          "width": 125,
          "height": 68,
          "rx": 8,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 418,
          "y": 46,
          "text_hi": "युद्ध 2: सेडोवा",
          "text_en": "War 2: Sadowa",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 418,
          "y": 68,
          "text_hi": "1866 (ऑस्ट्रिया हारा)",
          "text_en": "1866 (Austria beat)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 481,
          "y1": 54,
          "x2": 505,
          "y2": 54,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 508,
          "y": 20,
          "width": 115,
          "height": 68,
          "rx": 8,
          "fill": "#EDE9FE",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 565,
          "y": 46,
          "text_hi": "युद्ध 3: सेडॉन",
          "text_en": "War 3: Sedan",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 565,
          "y": 68,
          "text_hi": "1870 (फ्रांस हारा)",
          "text_en": "1870 (France beat)",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 565,
          "y1": 88,
          "x2": 565,
          "y2": 138,
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 115,
          "y": 142,
          "width": 495,
          "height": 78,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 362,
          "y": 172,
          "text_hi": "फ्रैंकफर्ट की संधि (10 मई 1871) — एकीकृत जर्मनी का उदय!",
          "text_en": "Treaty of Frankfurt (10 May 1871) — Unified German Empire!",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 362,
          "y": 200,
          "text_hi": "प्रशा के राजा विलियम प्रथम (Kaiser William I) वर्साय के शीशमहल में सम्राट बने",
          "text_en": "Prussian King William I crowned German Emperor at Versailles Palace",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### जर्मनी की आर्थिक एकता: जालवेरीन (1834)\nप्रशा की पहल पर **1834 में जालवेरीन (Zollverein)** नामक **व्यापारियों की शुल्क संस्था** बनी जिसने आंतरिक सीमा शुल्क समाप्त किए और मुद्राओं की संख्या घटाकर जर्मन राज्यों को आर्थिक रूप से जोड़ दिया।\n\n### ऑटो वॉन बिस्मार्क और \"रक्त एवं लौह\" की नीति\nप्रशा के शासक **विलियम प्रथम** ने 1862 में कूटनीतिज्ञ **ऑटो वॉन बिस्मार्क** को चांसलर बनाया। बिस्मार्क का मानना था कि *\"समय की बड़ी समस्याएँ भाषणों व बहुमत से नहीं, बल्कि रक्त और लौह (सैन्य शक्ति व कूटनीति) से सुलझेंगी।\"*\n1. **डेनमार्क से युद्ध (1864):** ऑस्ट्रिया के साथ मिलकर श्लेश्विग और होल्सटीन प्रांत जीते।\n2. **ऑस्ट्रिया-प्रशा युद्ध / सेडोवा का युद्ध (1866):** ऑस्ट्रिया को परास्त कर उत्तरी जर्मन महासंघ बनाया।\n3. **फ्रांस-प्रशा युद्ध / सेडॉन का युद्ध (1870):** नेपोलियन तृतीय को **सेडॉन (Sedan)** में हराया। दक्षिणी जर्मन राज्य भी जुड़ गए और **10 मई 1871 को फ्रैंकफर्ट की संधि** के साथ जर्मनी का एकीकरण पूर्ण हुआ।",
    "concept_md_en": "### Economic Unity: Zollverein (1834)\nInitiated by Prussia in **1834**, **Zollverein** was a **merchants’ customs union** that abolished internal tariff barriers and united German states economically.\n\n### Otto von Bismarck & \"Blood and Iron\" Policy\nAppointed Prussian Chancellor in 1862 by King **William I**, **Bismarck** declared that great questions are settled not by speeches, but by **\"Blood and Iron\"** (military strength and diplomacy):\n1. **War with Denmark (1864):** Allied with Austria to win Schleswig and Holstein.\n2. **Austro-Prussian War / Battle of Sadowa (1866):** Defeated Austria to form the North German Confederation.\n3. **Franco-Prussian War / Battle of Sedan (1870):** Defeated Napoleon III at **Sedan**, bringing southern German states into the empire and sealing German unification via the **Treaty of Frankfurt (10 May 1871)**.",
    "exam_tip_hi": "दो युद्धों के नाम में छात्र सबसे ज़्यादा उलझते हैं — ट्रिक याद रखें: **सेडोवा (Sadowa, 1866) = ऑस्ट्रिया vs प्रशा**, जबकि **सेडॉन (Sedan, 1870) = फ्रांस vs प्रशा** (\"डॉन\" = फ्रांस का नेपोलियन III हारा)!",
    "exam_tip_en": "Never mix up the two S-battles: **Sadowa (1866) = Austria vs Prussia**, while **Sedan (1870) = France vs Prussia**!",
    "glossary_terms": [
      {
        "term_hi": "जालवेरीन (Zollverein)",
        "term_en": "Zollverein",
        "pronunciation_hi": "जाल-वे-रीन",
        "definition_hi": "1834 में प्रशा द्वारा स्थापित व्यापारियों की शुल्क संघ संस्था जिसने जर्मन राज्यों को आर्थिक एकता दी।",
        "definition_en": "Merchants’ customs union initiated by Prussia in 1834 to create German economic unity."
      },
      {
        "term_hi": "रक्त एवं लौह नीति",
        "term_en": "Blood and Iron Policy",
        "pronunciation_hi": "रक्त ए-वं लौह नी-ति",
        "definition_hi": "बिस्मार्क की सैन्य शक्ति और कूटनीति पर आधारित नीति जिसके बल पर जर्मनी का एकीकरण हुआ।",
        "definition_en": "Bismarck’s policy of military strength and diplomacy used to unify Germany."
      }
    ],
    "quick_check": {
      "q_hi": "फ्रैंकफर्ट की संधि कब हुई थी और इसके द्वारा किस देश का एकीकरण पूरा हुआ?",
      "q_en": "When was the Treaty of Frankfurt signed and which country’s unification did it complete?",
      "answer_hi": "10 मई 1871 ई. को — इसके द्वारा जर्मनी का एकीकरण पूर्ण हुआ।",
      "answer_en": "On 10 May 1871 — completing the unification of Germany."
    }
  },
  {
    "id": "sst2-sec4-greece-balkans",
    "order": 4,
    "heading_hi": "4. यूनान स्वतंत्रता संग्राम, हंगरी व इटली-जर्मनी एकीकरण की तुलना",
    "heading_en": "4. Greek Independence, Hungary & Comparing Italian vs German Unification",
    "analogy_hi": "यूरोप के लिए प्राचीन **यूनान (Greece)** वैसा ही सांस्कृतिक गुरु था जैसे भारत के लिए **नालंदा और पाटलिपुत्र**! इसलिए जब यूनान तुर्की के ऑटोमन शासन से आज़ादी के लिए लड़ा, तो अंग्रेज़ कवि लॉर्ड बायरन समेत पूरा यूरोप उसके समर्थन में खड़ा हो गया।",
    "analogy_en": "Ancient **Greece** was Europe’s cultural cradle just as **Nalanda and Pataliputra** are to India! When Greeks fought Ottoman Turkey for independence, poets like Lord Byron and scholars across Europe rallied behind them.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "इटली बनाम जर्मनी का एकीकरण — बिहार बोर्ड तुलनात्मक चार्ट",
      "title_en": "Unification of Italy vs Germany — BSEB Comparison Chart",
      "headers_hi": [
        "आधार",
        "इटली का एकीकरण",
        "जर्मनी का एकीकरण"
      ],
      "headers_en": [
        "Basis",
        "Unification of Italy",
        "Unification of Germany"
      ],
      "rows": [
        {
          "cells_hi": [
            "अग्रणी राज्य",
            "सार्डिनिया-पीडमोंट",
            "प्रशा (Prussia)"
          ],
          "cells_en": [
            "Leading State",
            "Piedmont-Sardinia",
            "Prussia"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख नायक",
            "मेजिनी, काउंट कावूर, गैरीबाल्डी",
            "ऑटो वॉन बिस्मार्क"
          ],
          "cells_en": [
            "Key Architects",
            "Mazzini, Cavour, Garibaldi",
            "Otto von Bismarck"
          ]
        },
        {
          "cells_hi": [
            "मुख्य नीति",
            "जन-क्रांति + कूटनीति + लाल कुर्ती अभियान",
            "जालवेरीन + रक्त एवं लौह नीति (3 युद्ध)"
          ],
          "cells_en": [
            "Core Strategy",
            "Revolution + Diplomacy + Red Shirts",
            "Zollverein + Blood & Iron (3 wars)"
          ]
        },
        {
          "cells_hi": [
            "अंतिम सम्राट व वर्ष",
            "विक्टर इमैनुएल द्वितीय (1871, राजधानी रोम)",
            "कैसर विलियम प्रथम (1871, फ्रैंकफर्ट संधि)"
          ],
          "cells_en": [
            "Final Monarch & Year",
            "Victor Emmanuel II (1871, Rome capital)",
            "Kaiser William I (1871, Treaty of Frankfurt)"
          ]
        }
      ]
    },
    "concept_md_hi": "### यूनान का स्वतंत्रता संग्राम (1821–1832)\n- प्राचीन यूनान को यूरोपीय सभ्यता, कला, साहित्य और दर्शन का पालना माना जाता था, परंतु मध्यकाल में यह **तुर्की (ऑटोमन साम्राज्य)** के अधीन आ गया। **तुर्की को \"यूरोप का मरीज\" (Sick Man of Europe)** कहा जाता था।\n- यूनानियों ने **हेटेरिया फिलाइके** नामक गुप्त संस्था बनाई। इंग्लैंड के कवि **लॉर्ड बायरन** यूनान की आज़ादी के लिए लड़ते हुए 1824 में शहीद हुए।\n- रूस, इंग्लैंड और फ्रांस के हस्तक्षेप से **1829 में एड्रियानोपुल की संधि** हुई और **1832 ई. में कुस्तुनतुनिया की संधि** द्वारा यूनान एक स्वतंत्र राष्ट्र घोषित हुआ (बवेरिया के शासक **ओटो** को यूनान का राजा बनाया गया)।\n\n### हंगरी एवं पोलैंड में राष्ट्रवाद\nऑस्ट्रिया के अधीन **हंगरी** में अधिकांश जनता **मैग्यार (Magyar)** भाषा बोलती थी। **लुई कोसुथ** और **फ्रांसिस डिक** ने हंगरी में लोकतांत्रिक राष्ट्रवाद का नेतृत्व किया। हंगरी की राजधानी **बुडापेस्ट** थी।",
    "concept_md_en": "### Greek War of Independence (1821–1832)\n- Admired as the cradle of European philosophy and culture, Greece was ruled by the **Ottoman Empire (Turkey)**, famously called the **\"Sick Man of Europe\"**.\n- Greek patriots formed the secret society **Hetaeria Philike**, and English poet **Lord Byron** died in 1824 fighting for Greek freedom.\n- With backing from Russia, Britain, and France, the **Treaty of Adrianople (1829)** and **Treaty of Constantinople (1832)** recognised Greece as an independent kingdom under **King Otto**.\n\n### Nationalism in Hungary & Poland\nIn Austrian-ruled **Hungary**, the majority spoke **Magyar** (capital **Budapest**), and **Louis Kossuth** and **Francis Deak** led nationalist reform.",
    "exam_tip_hi": "अति-महत्वपूर्ण BSEB वस्तुनिष्ठ: \"यूरोप का मरीज किसे कहा जाता था?\" → **तुर्की को**। \"एड्रियानोपुल की संधि किन दो देशों के बीच हुई?\" → **तुर्की और रूस (1829)**। \"हंगरी की भाषा क्या थी?\" → **मैग्यार**।",
    "exam_tip_en": "High-frequency BSEB MCQs: \"Sick Man of Europe?\" → **Turkey**. \"Treaty of Adrianople (1829) was between?\" → **Turkey and Russia**. \"Language of Hungary?\" → **Magyar**.",
    "glossary_terms": [
      {
        "term_hi": "यूरोप का मरीज",
        "term_en": "Sick Man of Europe",
        "pronunciation_hi": "यू-रोप का म-रीज़",
        "definition_hi": "19वीं सदी में कमज़ोर पड़ चुके तुर्की (ऑटोमन साम्राज्य) के लिए प्रयुक्त ऐतिहासिक उपनाम।",
        "definition_en": "Historical nickname for the weakening Ottoman Empire (Turkey) in the 19th century."
      },
      {
        "term_hi": "एड्रियानोपुल की संधि (1829)",
        "term_en": "Treaty of Adrianople (1829)",
        "pronunciation_hi": "ए-ड्रि-या-नो-पुल की सं-धि",
        "definition_hi": "1829 में तुर्की और रूस के बीच हुई संधि जिसने यूनान की स्वतंत्रता का मार्ग प्रशस्त किया।",
        "definition_en": "1829 treaty between Turkey and Russia paving the way for Greek independence."
      }
    ],
    "quick_check": {
      "q_hi": "एड्रियानोपुल की संधि (1829) किन दो देशों के बीच हुई थी?",
      "q_en": "Between which two nations was the Treaty of Adrianople (1829) signed?",
      "answer_hi": "तुर्की और रूस के बीच (1829 ई.)।",
      "answer_en": "Between Turkey and Russia (1829)."
    }
  },
  {
    "id": "sst2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार पाठ 1 (*यूरोप में राष्ट्रवाद*) के हर वस्तुनिष्ठ, रिक्तस्थान, समूह-मिलान तथा लघु-दीर्घ प्रश्न का शुद्ध बोर्ड समाधान यहाँ एक ही स्थान पर संकलित है!",
    "analogy_en": "Every objective, fill-in-the-blank, column-matching, short, and long question from SCERT Bihar Chapter 1 (*Nationalism in Europe*) is solved cleanly in one master guide!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 1 अभ्यास — वस्तुनिष्ठ, रिक्तस्थान एवं सुमेलन कुंजी",
      "title_en": "SCERT Ch 1 Exercises — Objective, Fill-in-the-Blanks & Matching Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "इटली एवं जर्मनी वर्तमान में किस महादेश के अंतर्गत आते हैं?",
            "यूरोप महादेश"
          ],
          "cells_en": [
            "Objective 1",
            "In which continent are Italy and Germany located?",
            "Europe"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "फ्रांस में किस शासन वंश की पुनर्स्थापना वियना कांग्रेस द्वारा की गई?",
            "बूर्बो वंश (Bourbon Dynasty)"
          ],
          "cells_en": [
            "Objective 2",
            "Which dynasty was restored in France by Vienna Congress?",
            "Bourbon Dynasty"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "मेजिनी का संबंध किस संगठन से था?",
            "कार्बोनरी (Carbonari)"
          ],
          "cells_en": [
            "Objective 3",
            "Which organisation was Mazzini associated with?",
            "Carbonari"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "काउंट कावूर को विक्टर इमैनुएल ने किस पद पर नियुक्त किया?",
            "प्रधानमंत्री (Prime Minister)"
          ],
          "cells_en": [
            "Objective 4",
            "To which post did Victor Emmanuel appoint Cavour?",
            "Prime Minister"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "गैरीबाल्डी पेशे से क्या था?",
            "नाविक (Sailor)"
          ],
          "cells_en": [
            "Objective 5",
            "What was Garibaldi by profession?",
            "Sailor"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "जालवेरीन एक संस्था थी —",
            "व्यापारियों की (1834 ई.)"
          ],
          "cells_en": [
            "Objective 6",
            "Zollverein was an organisation of —",
            "Merchants (1834)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 7",
            "रक्त एवं लौह की नीति का अवलंबन किसने किया?",
            "ऑटो वॉन बिस्मार्क ने"
          ],
          "cells_en": [
            "Objective 7",
            "Who adopted the policy of Blood and Iron?",
            "Otto von Bismarck"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान / मिलान",
            "सेडोवा युद्ध · सेडॉन युद्ध · फ्रैंकफर्ट संधि · यूरोप का मरीज",
            "1866 (ऑस्ट्रिया हारा) · 1870 (फ्रांस हारा) · 1871 · तुर्की"
          ],
          "cells_en": [
            "Blanks / Match",
            "Sadowa · Sedan · Treaty of Frankfurt · Sick Man of Europe",
            "1866 (Austria lost) · 1870 (France lost) · 1871 · Turkey"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — अति-लघु एवं लघु उत्तरीय प्रश्नोत्तर\n1. **राष्ट्रवाद क्या है?**\n   राष्ट्रवाद किसी विशेष भौगोलिक, सांस्कृतिक या सामाजिक परिवेश में रहने वाले लोगों के बीच विकसित होने वाली एकता और देशभक्ति की भावना है जो उन्हें एक स्वतंत्र राष्ट्र के रूप में संगठित करती है।\n2. **मेजिनी कौन था?**\n   ज्यूसेपे मेजिनी इटली का महान राष्ट्रवादी विचारक, साहित्यकार और योग्य सेनापति था। वह कार्बोनरी का सदस्य था और उसने 1831 में \"यंग इटली\" व 1834 में \"यंग यूरोप\" की स्थापना की।\n3. **जर्मनी के एकीकरण की मुख्य बाधाएँ क्या थीं?**\n   (i) जर्मनी का लगभग 300 (बाद में 39) छोटे-बड़े राज्यों में विभाजन, (ii) धार्मिक व सामाजिक विषमता (उत्तर प्रोटेस्टेंट, दक्षिण कैथोलिक), (iii) ऑस्ट्रिया और फ्रांस का हस्तक्षेप।\n4. **मेटरनिख युग क्या है?**\n   1815 के वियना सम्मेलन से लेकर 1848 की क्रांति तक यूरोपीय राजनीति पर ऑस्ट्रिया के प्रतिक्रियावादी चांसलर मेटरनिख का वर्चस्व रहा — इसी काल को मेटरनिख युग कहा जाता है।\n\n### SCERT दीर्घ उत्तरीय (5-अंक) मुख्य रूपरेखा — जर्मनी के एकीकरण में बिस्मार्क की भूमिका\n- **प्रशा की सैन्य तैयारी:** विलियम प्रथम के साथ मिलकर शक्तिशाली सेना बनाई और \"रक्त एवं लौह\" नीति अपनाई।\n- **तीन युद्धों की कूटनीति:** डेनमार्क युद्ध (1864), ऑस्ट्रिया से सेडोवा युद्ध (1866), तथा फ्रांस से सेडॉन युद्ध (1870)।\n- **अंतिम सफलता:** 10 मई 1871 की फ्रैंकफर्ट संधि और वर्साय में कैसर विलियम प्रथम का राज्याभिषेक।",
    "concept_md_en": "### SCERT Bihar Exercises — Very Short & Short Answers\n1. **What is Nationalism?**\n   Nationalism is a shared sense of political and cultural unity among people of a common territory and heritage inspiring them to form one independent nation.\n2. **Who was Mazzini?**\n   Giuseppe Mazzini was an Italian nationalist thinker, Carbonari member, and founder of Young Italy (1831) and Young Europe (1834).\n3. **What were the main obstacles to German Unification?**\n   (i) Political division into 39 states, (ii) Religious and regional differences (Protestant North vs Catholic South), (iii) Interference by Austria and France.\n4. **What is the Metternich Era?**\n   The conservative period from the 1815 Vienna Congress to the 1848 Revolutions dominated by Austrian Chancellor Metternich.\n\n### SCERT Long Answer (5 Marks) — Bismarck’s Role in German Unification\n- **Military Strengthening:** Rebuilt Prussia’s army under King William I using \"Blood and Iron\".\n- **Three Strategic Wars:** Denmark (1864), Sadowa vs Austria (1866), and Sedan vs France (1870).\n- **Completion:** Treaty of Frankfurt (10 May 1871) and proclamation of Kaiser William I at Versailles.",
    "exam_tip_hi": "SCERT पाठ 1 के 10 में से कम-से-कम 3 वस्तुनिष्ठ प्रश्न हर साल BSEB के वार्षिक पेपर में हूबहू छपते हैं — ऊपर दी तालिका कंठस्थ कर लें।",
    "exam_tip_en": "At least 3 of the objective items from SCERT Ch 1 appear verbatim in BSEB exams every year — master every row in the table above.",
    "glossary_terms": [
      {
        "term_hi": "बूर्बो वंश",
        "term_en": "Bourbon Dynasty",
        "pronunciation_hi": "बूर-बो वंश",
        "definition_hi": "फ्रांस का पुराना राजवंश जिसे 1815 के वियना सम्मेलन द्वारा पुनः गद्दी पर बैठाया गया।",
        "definition_en": "Old French royal dynasty restored to the throne by the 1815 Vienna Congress."
      }
    ],
    "quick_check": {
      "q_hi": "1815 के वियना सम्मेलन द्वारा फ्रांस में किस राजवंश की पुनर्स्थापना की गई?",
      "q_en": "Which royal dynasty was restored in France by the 1815 Vienna Congress?",
      "answer_hi": "बूर्बो वंश (Bourbon Dynasty — लुई XVIII शासक बना)।",
      "answer_en": "The Bourbon Dynasty (under Louis XVIII)."
    }
  },
  {
    "id": "sst2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "पाठ 1 (*यूरोप में राष्ट्रवाद*) इतिहास का सबसे अधिक अंक देने वाला अध्याय है — 2018 से 2025 के बीच गैरीबाल्डी, बिस्मार्क, जालवेरीन और फ्रैंकफर्ट संधि लगभग हर वर्ष दोहराए गए हैं!",
    "analogy_en": "Chapter 1 (*Nationalism in Europe*) is one of the highest-scoring History chapters — Garibaldi, Bismarck, Zollverein, and Treaty of Frankfurt have repeated nearly every year from 2018 to 2025!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 इतिहास PYQ मास्टर बैंक (2018–2025) — यूरोप में राष्ट्रवाद",
      "title_en": "BSEB Class 10 History PYQ Master Bank (2018–2025) — Nationalism in Europe",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2022, 2024",
            "1M OMR",
            "गैरीबाल्डी पेशे से क्या था?",
            "नाविक (Sailor)"
          ],
          "cells_en": [
            "2018, 2020, 2022, 2024",
            "1M OMR",
            "What was Garibaldi by profession?",
            "Sailor"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2023, 2025",
            "1M OMR",
            "रक्त एवं लौह की नीति का अवलंबन किसने किया?",
            "ऑटो वॉन बिस्मार्क ने"
          ],
          "cells_en": [
            "2019, 2021, 2023, 2025",
            "1M OMR",
            "Who adopted the Blood and Iron policy?",
            "Otto von Bismarck"
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "1M OMR",
            "फ्रैंकफर्ट की संधि कब हुई थी?",
            "10 मई 1871 ई."
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "1M OMR",
            "When was the Treaty of Frankfurt signed?",
            "10 May 1871"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025",
            "1M OMR",
            "जालवेरीन कैसी संस्था थी?",
            "व्यापारियों की (शुल्क संघ, 1834)"
          ],
          "cells_en": [
            "2020, 2022, 2025",
            "1M OMR",
            "What type of organisation was Zollverein?",
            "Merchants’ customs union (1834)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "2M लघु",
            "गैरीबाल्डी के कार्यों की चर्चा करें।",
            "लाल कुर्ती सेना का गठन, 1860 में सिसिली-नेपल्स विजय व विक्टर इमैनुएल II को राज्य समर्पण।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "2M Short",
            "Discuss the works of Garibaldi.",
            "Formed Red Shirts, conquered Sicily & Naples (1860), handed them to Victor Emmanuel II."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "4M/5M दीर्घ",
            "इटली के एकीकरण में मेजिनी, कावूर और गैरीबाल्डी का योगदान लिखें।",
            "4 शीर्षक: (1) मेजिनी (आत्मा), (2) कावूर (कूटनीति), (3) गैरीबाल्डी (तलवार), (4) 1871 में रोम सहित एकीकरण।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "4M/5M Long",
            "Explain roles of Mazzini, Cavour & Garibaldi.",
            "4 headings: Mazzini (Soul), Cavour (Diplomacy), Garibaldi (Sword), 1871 Rome unification."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2-अंक व 4/5-अंक के अतिरिक्त मॉडल उत्तर\n- **जुलाई 1830 की क्रांति का फ्रांस पर क्या प्रभाव पड़ा? (BSEB 2021, 2023):** (1) बूर्बो वंश के निरंकुश शासक चार्ल्स X का अंत हुआ और लुई फिलिप के नेतृत्व में संवैधानिक राजतंत्र स्थापित हुआ। (2) पूरे यूरोप (बेल्जियम, पोलैंड, इटली, जर्मनी) में राष्ट्रवादी आंदोलनों को नई ऊर्जा मिली।\n- **1848 की फ्रांसीसी क्रांति के दो प्रमुख कारण (BSEB 2022, 2024):** (1) लुई फिलिप व प्रधानमंत्री गीज़ो की पूँजीपति-समर्थक नीतियों से मध्यम व मज़दूर वर्ग में असंतोष। (2) फसल खराब होने से भुखमरी व बेरोज़गारी का बढ़ना।",
    "concept_md_en": "### Additional BSEB 2-Mark & 4/5-Mark Model Answers\n- **Impact of the July 1830 Revolution on France (BSEB 2021, 2023):** (1) Ended Bourbon despotism under Charles X and established a constitutional monarchy under Louis Philippe. (2) Sparked nationalist uprisings across Belgium, Poland, Italy, and Germany.\n- **Two Causes of the 1848 French Revolution (BSEB 2022, 2024):** (1) Pro-capitalist policies of Louis Philippe and PM Guizot alienating workers and middle classes. (2) Severe food shortages and unemployment.",
    "exam_tip_hi": "जब भी \"इटली के एकीकरण\" का 4/5-अंक प्रश्न आए तो **मेजिनी = आत्मा, कावूर = मस्तिष्क/कूटनीतिज्ञ, गैरीबाल्डी = तलवार** ये तीनों उपनाम अवश्य लिखें — परीक्षक तुरंत प्रभावित होते हैं!",
    "exam_tip_en": "Whenever writing the 5-mark Italian Unification answer, highlight **Mazzini = Soul, Cavour = Brain/Diplomat, Garibaldi = Sword** — examiners immediately award top marks!",
    "glossary_terms": [
      {
        "term_hi": "फ्रैंकफर्ट की संधि",
        "term_en": "Treaty of Frankfurt",
        "pronunciation_hi": "फ्रैंक-फर्ट की सं-धि",
        "definition_hi": "10 मई 1871 को फ्रांस और प्रशा के बीच हुई संधि जिसने जर्मनी के एकीकरण पर अंतिम मुहर लगाई।",
        "definition_en": "Treaty signed on 10 May 1871 between France and Prussia completing German unification."
      }
    ],
    "quick_check": {
      "q_hi": "जर्मन राइन राज्य संघ का निर्माण किसने किया था?",
      "q_en": "Who created the German Confederation of the Rhine?",
      "answer_hi": "नेपोलियन बोनापार्ट ने (1806 ई. में)।",
      "answer_en": "Napoleon Bonaparte (in 1806)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1815",
      "fact_hi": "वियना सम्मेलन — ऑस्ट्रिया के चांसलर मेटरनिख की अध्यक्षता; बूर्बो वंश की पुनर्स्थापना।",
      "fact_en": "Vienna Congress chaired by Austrian Chancellor Metternich; Bourbon restoration."
    },
    {
      "tag": "1829",
      "fact_hi": "एड्रियानोपुल की संधि (तुर्की और रूस के बीच) — यूनान की आज़ादी का आधार।",
      "fact_en": "Treaty of Adrianople (Turkey & Russia) — paved path to Greek freedom."
    },
    {
      "tag": "1831 / 1834",
      "fact_hi": "मेजिनी द्वारा यंग इटली (1831) एवं यंग यूरोप (1834) की स्थापना।",
      "fact_en": "Mazzini founded Young Italy (1831) and Young Europe (1834)."
    },
    {
      "tag": "1834",
      "fact_hi": "जालवेरीन — प्रशा के नेतृत्व में व्यापारियों का शुल्क संघ।",
      "fact_en": "Zollverein — merchants’ customs union initiated by Prussia."
    },
    {
      "tag": "1866",
      "fact_hi": "सेडोवा का युद्ध — प्रशा ने ऑस्ट्रिया को परास्त किया।",
      "fact_en": "Battle of Sadowa — Prussia defeated Austria."
    },
    {
      "tag": "1870",
      "fact_hi": "सेडॉन का युद्ध — प्रशा ने फ्रांस (नेपोलियन III) को परास्त किया।",
      "fact_en": "Battle of Sedan — Prussia defeated France (Napoleon III)."
    },
    {
      "tag": "10 May 1871",
      "fact_hi": "फ्रैंकफर्ट की संधि — जर्मनी का एकीकरण पूर्ण; कैसर विलियम प्रथम सम्राट।",
      "fact_en": "Treaty of Frankfurt — German unification completed under Kaiser William I."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सेडोवा युद्ध (1866, ऑस्ट्रिया) और सेडॉन युद्ध (1870, फ्रांस) को आपस में उलट देना।",
      "mistake_en": "Mixing up Battle of Sadowa (1866, Austria) with Battle of Sedan (1870, France).",
      "fix_hi": "याद रखें: 1866 सेडोवा = ऑस्ट्रिया हारा; 1870 सेडॉन = फ्रांस हारा (फिर 1871 फ्रैंकफर्ट संधि)।",
      "fix_en": "1866 Sadowa = Austria defeated; 1870 Sedan = France defeated (followed by 1871 Frankfurt Treaty)."
    },
    {
      "mistake_hi": "जालवेरीन को क्रांतिकारियों या सैनिकों की संस्था लिख देना।",
      "mistake_en": "Labelling Zollverein as a revolutionary or military group.",
      "fix_hi": "जालवेरीन (1834) एक आर्थिक शुल्क संघ अर्थात \"व्यापारियों की संस्था\" थी।",
      "fix_en": "Zollverein (1834) was strictly an economic customs union of merchants."
    },
    {
      "mistake_hi": "गैरीबाल्डी को पेशे से सिपाही या किसान लिख देना।",
      "mistake_en": "Writing soldier or farmer for Garibaldi’s profession.",
      "fix_hi": "SCERT बिहार पाठ्यपुस्तक के अनुसार गैरीबाल्डी पेशे से \"नाविक\" (Sailor) था।",
      "fix_en": "Per SCERT Bihar textbook, Garibaldi was a \"Sailor\" by profession."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "इटली के एकीकरण में मेजिनी, कावूर व गैरीबाल्डी का योगदान",
      "topic_en": "Roles of Mazzini, Cavour & Garibaldi in Italy",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "जर्मनी के एकीकरण में बिस्मार्क की रक्त एवं लौह नीति",
      "topic_en": "Bismarck’s Blood & Iron in German Unification",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "वियना सम्मेलन (1815) एवं मेटरनिख युग",
      "topic_en": "Vienna Congress (1815) & Metternich Era",
      "years": [
        "2020",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "यूनान का स्वतंत्रता संग्राम एवं एड्रियानोपुल संधि",
      "topic_en": "Greek Independence & Treaty of Adrianople",
      "years": [
        "2021",
        "2022",
        "2025"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-sst-ch2',
  3,
  'विद्यार्थी यूरोपीय राष्ट्रवाद का अर्थ, वियना सम्मेलन व मेटरनिख युग की विशेषताएँ, इटली व जर्मनी के एकीकरण के चरण तथा यूनान की स्वतंत्रता का विश्लेषण कर सकेंगे।',
  'Students will explain European nationalism, Vienna Congress & Metternich Era, compare Italian and German unification stages, and recall Greek independence milestones.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "राष्ट्रवाद, 1815 वियना सम्मेलन व 1830/1848 क्रांतियाँ",
    "phase_en": "Nationalism, Vienna Congress & 1830/1848 Revolutions",
    "teacher_action_hi": "मेटरनिख के कथन (\"जब फ्रांस छींकता है...\") से पाठ प्रारंभ कर 1789 → 1815 → 1830 → 1848 की कड़ी बोर्ड पर समझाएँ।",
    "teacher_action_en": "Open with Metternich’s quote (\"When France sneezes...\") and map 1789 → 1815 → 1830 → 1848 on the board.",
    "student_check_hi": "पूछें: मेटरनिख किस देश का चांसलर था और 1815 में फ्रांस में कौन-सा वंश लौटा?",
    "student_check_en": "Ask: Which country’s Chancellor was Metternich, and which dynasty returned in 1815?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "इटली का एकीकरण — मेजिनी, कावूर, गैरीबाल्डी",
    "phase_en": "Italian Unification — Mazzini, Cavour, Garibaldi",
    "teacher_action_hi": "तीन छात्रों को मेजिनी (आत्मा), कावूर (कूटनीति) और गैरीबाल्डी (तलवार) की भूमिका देकर संक्षिप्त संवाद कराएँ।",
    "teacher_action_en": "Assign three students the roles of Mazzini (Soul), Cavour (Diplomacy), and Garibaldi (Sword) for a short role-play.",
    "student_check_hi": "पूछें: लाल कुर्ती सेना किसने बनाई और गैरीबाल्डी पेशे से क्या था?",
    "student_check_en": "Ask: Who formed the Red Shirts, and what was Garibaldi’s profession?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "जर्मनी का एकीकरण, यूनान व बोर्ड तुलना तालिका",
    "phase_en": "German Unification, Greece & Board Comparison",
    "teacher_action_hi": "जालवेरीन (1834) और बिस्मार्क के तीन युद्ध (1864, 1866 सेडोवा, 1870 सेडॉन) समझाकर इटली बनाम जर्मनी तुलना लिखवाएँ।",
    "teacher_action_en": "Teach Zollverein (1834) and Bismarck’s three wars (1864, 1866 Sadowa, 1870 Sedan), then draw the Italy vs Germany table.",
    "student_check_hi": "पूछें: सेडोवा और सेडॉन युद्ध किन देशों के बीच हुए और फ्रैंकफर्ट संधि कब हुई?",
    "student_check_en": "Ask: Which nations fought Sadowa vs Sedan, and when was the Treaty of Frankfurt signed?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "इटली के तीन महानायक",
    "heading_en": "Three Heroes of Italy",
    "points_hi": [
      "मेजिनी (आत्मा) — कार्बोनरी, यंग इटली (1831), यंग यूरोप (1834)",
      "काउंट कावूर (कूटनीति) — सार्डिनिया-पीडमोंट के प्रधानमंत्री",
      "गैरीबाल्डी (तलवार) — पेशे से नाविक, लाल कुर्ती सेना, सिसिली-नेपल्स (1860)"
    ],
    "points_en": [
      "Mazzini (Soul) — Carbonari, Young Italy (1831), Young Europe (1834)",
      "Count Cavour (Diplomacy) — PM of Piedmont-Sardinia",
      "Garibaldi (Sword) — Sailor, Red Shirts army, Sicily-Naples (1860)"
    ]
  },
  {
    "heading_hi": "जर्मनी व यूनान के बोर्ड सूत्र",
    "heading_en": "Germany & Greece Board Keys",
    "points_hi": [
      "जालवेरीन (1834) = व्यापारियों की संस्था",
      "बिस्मार्क = रक्त एवं लौह नीति | 1866 सेडोवा (ऑस्ट्रिया) | 1870 सेडॉन (फ्रांस)",
      "10 मई 1871 = फ्रैंकफर्ट की संधि | यूरोप का मरीज = तुर्की"
    ],
    "points_en": [
      "Zollverein (1834) = Merchants’ customs union",
      "Bismarck = Blood & Iron | 1866 Sadowa (Austria) | 1870 Sedan (France)",
      "10 May 1871 = Treaty of Frankfurt | Sick Man of Europe = Turkey"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रैपिड-फायर: इटली या जर्मनी?",
    "title_en": "Rapid-Fire: Italy or Germany?",
    "materials_hi": "ब्लैकबोर्ड पर दो स्तंभ — इटली और जर्मनी",
    "materials_en": "Two blackboard columns — Italy and Germany",
    "steps_hi": "शिक्षक नाम बोलें (जालवेरीन, कार्बोनरी, सेडॉन, लाल कुर्ती, कावूर, बिस्मार्क) और विद्यार्थी तुरंत हाथ उठाकर सही देश बताएँ।",
    "steps_en": "Teacher calls out terms (Zollverein, Carbonari, Sedan, Red Shirts, Cavour, Bismarck) and students identify Italy or Germany."
  },
  {
    "title_hi": "तीन नायकों की पर्ची संवाद",
    "title_en": "Three Heroes Slip Dialogue",
    "materials_hi": "3 पर्चियाँ (मेजिनी, कावूर, गैरीबाल्डी)",
    "materials_en": "3 slips (Mazzini, Cavour, Garibaldi)",
    "steps_hi": "3 विद्यार्थी अपनी पर्ची के नायक की 2-2 उपलब्धियाँ प्रथम पुरुष (\"मैं मेजिनी हूँ...\") में सुनाएँ।",
    "steps_en": "3 students introduce their hero in first person (\"I am Mazzini...\") stating 2 key contributions."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मेजिनी, कावूर, गैरीबाल्डी और बिस्मार्क के बारे में 2-2 मुख्य तथ्य लिखकर याद करें।",
    "task_en": "Write and learn 2 key facts each on Mazzini, Cavour, Garibaldi, and Bismarck."
  },
  {
    "level": "BOARD",
    "task_hi": "जर्मनी के एकीकरण की 3 मुख्य बाधाएँ और जालवेरीन की भूमिका पर लघु उत्तर लिखें।",
    "task_en": "Write short answers on 3 obstacles to German unification and the role of Zollverein."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "इटली के एकीकरण में मेजिनी, काउंट कावूर और गैरीबाल्डी के योगदान का 150 शब्दों में वर्णन करें।",
    "task_en": "Write a 150-word structured answer on the contributions of Mazzini, Cavour, and Garibaldi."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "विद्यार्थी सेडोवा (1866) और सेडॉन (1870) युद्धों को एक ही मान लेते हैं।",
    "misconception_en": "Students treat Sadowa (1866) and Sedan (1870) as the same war.",
    "correction_hi": "स्पष्ट करें: सेडोवा = प्रशा बनाम ऑस्ट्रिया (1866); सेडॉन = प्रशा बनाम फ्रांस (1870)।",
    "correction_en": "Clarify: Sadowa = Prussia vs Austria (1866); Sedan = Prussia vs France (1870)."
  },
  {
    "misconception_hi": "छात्र यंग इटली की स्थापना का श्रेय गैरीबाल्डी को दे देते हैं।",
    "misconception_en": "Students credit Garibaldi with founding Young Italy.",
    "correction_hi": "यंग इटली (1831) व यंग यूरोप (1834) = मेजिनी; लाल कुर्ती सेना = गैरीबाल्डी।",
    "correction_en": "Young Italy (1831) & Young Europe (1834) = Mazzini; Red Shirts = Garibaldi."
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
    '10000014-0002-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Garibaldi Profession', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'गैरीबाल्डी पेशे से क्या थे और इटली के एकीकरण में उनकी मुख्य भूमिका क्या थी?',
    'What was Garibaldi by profession and what was his role in Italian unification?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ज्यूसेपे गैरीबाल्डी पेशे से क्या थे और उन्होंने कौन-सी सेना गठित की?",
  "front_en": "What was Giuseppe Garibaldi’s profession and which volunteer army did he form?",
  "back_hi": "गैरीबाल्डी पेशे से नाविक (Sailor) थे। उन्होंने \"लाल कुर्ती\" (Red Shirts) सेना बनाकर 1860 में सिसिली व नेपल्स जीते और विक्टर इमैनुएल द्वितीय को सौंप दिए।",
  "back_en": "Garibaldi was a sailor by profession. He raised the \"Red Shirts\" army, conquered Sicily and Naples in 1860, and handed them to Victor Emmanuel II.",
  "pronunciation_hi": "गै-री-बाल्-डी",
  "mnemonic_hi": "नाविक + लाल कुर्ती + सिसिली-नेपल्स = गैरीबाल्डी (इटली की तलवार)!",
  "mnemonic_en": "Sailor + Red Shirts + Sicily-Naples = Garibaldi (Sword of Italy)!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Zollverein Fact', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'जालवेरीन (Zollverein) क्या था और इसकी स्थापना कब हुई?',
    'What was the Zollverein and when was it founded?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जालवेरीन (Zollverein) किस प्रकार की संस्था थी और इसे कब स्थापित किया गया?",
  "front_en": "What kind of organisation was Zollverein and when was it established?",
  "back_hi": "जालवेरीन 1834 में प्रशा की पहल पर बनी व्यापारियों की शुल्क संघ संस्था थी, जिसने आंतरिक सीमा शुल्क समाप्त कर जर्मनी की आर्थिक एकता की नींव रखी।",
  "back_en": "Zollverein was a merchants’ customs union initiated by Prussia in 1834 that abolished internal tariffs and laid the economic foundation of German unity.",
  "pronunciation_hi": "जाल-वे-रीन",
  "mnemonic_hi": "1834 प्रशा + व्यापारियों का शुल्क संघ = जालवेरीन!",
  "mnemonic_en": "1834 Prussia + merchants’ customs union = Zollverein!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Europe Heroes Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'यूरोपीय राष्ट्रवाद के प्रमुख व्यक्तियों एवं घटनाओं का सही मिलान करें:',
    'Match the key figures and events of European Nationalism accurately:',
    NULL, NULL,
    'मेटरनिख ऑस्ट्रिया से, मेजिनी कार्बोनरी से, बिस्मार्क रक्त-लौह से और तुर्की यूरोप के मरीज से जुड़ा है।', 'Link Metternich to Austria, Mazzini to Young Italy, Bismarck to Blood & Iron, and Turkey to Sick Man.',
    'मेजिनी = यंग इटली (1831), मेटरनिख = ऑस्ट्रियाई चांसलर, बिस्मार्क = रक्त एवं लौह नीति, तुर्की = यूरोप का मरीज।', 'Mazzini = Young Italy (1831), Metternich = Austrian Chancellor, Bismarck = Blood and Iron, Turkey = Sick Man of Europe.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "व्यक्ति/देश को सही तथ्य से मिलाएँ",
  "instruction_en": "Match each figure or nation with its exact historical fact",
  "pairs": [
    {
      "id": "e1",
      "left_hi": "ज्यूसेपे मेजिनी",
      "left_en": "Giuseppe Mazzini",
      "right_hi": "यंग इटली (1831) व कार्बोनरी",
      "right_en": "Young Italy (1831) & Carbonari"
    },
    {
      "id": "e2",
      "left_hi": "मेटरनिख",
      "left_en": "Metternich",
      "right_hi": "ऑस्ट्रिया का चांसलर (वियना 1815)",
      "right_en": "Chancellor of Austria (Vienna 1815)"
    },
    {
      "id": "e3",
      "left_hi": "ऑटो वॉन बिस्मार्क",
      "left_en": "Otto von Bismarck",
      "right_hi": "रक्त एवं लौह की नीति",
      "right_en": "Policy of Blood and Iron"
    },
    {
      "id": "e4",
      "left_hi": "तुर्की (ऑटोमन)",
      "left_en": "Turkey (Ottoman)",
      "right_hi": "यूरोप का मरीज",
      "right_en": "Sick Man of Europe"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Bismarck Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'बिस्मार्क की नीति और जर्मनी के एकीकरण का सही वाक्य क्रम में जोड़ें:',
    'Arrange the tokens to form the accurate sentence on Bismarck’s policy:',
    NULL, NULL,
    'जर्मनी के एकीकरण के लिए बिस्मार्क की प्रसिद्ध नीति का नाम याद करें।', 'Recall the famous policy used by Bismarck to unify Germany.',
    'बिस्मार्क ने जर्मनी के एकीकरण के लिए रक्त एवं लौह की नीति अपनाई।', 'Bismarck adopted the policy of Blood and Iron for German unification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिस्मार्क की नीति से संबंधित शुद्ध ऐतिहासिक वाक्य बनाएँ",
  "prompt_en": "Assemble the exact historical sentence on Bismarck’s policy",
  "grammar_formula": "नेता + लक्ष्य + नीति + क्रिया",
  "tokens": [
    "बिस्मार्क ने",
    "जर्मनी के एकीकरण हेतु",
    "रक्त एवं लौह की नीति",
    "अपनाई"
  ],
  "distractors": [
    "मेजिनी ने",
    "इटली के",
    "लाल कुर्ती"
  ],
  "correct_sentence": "बिस्मार्क ने जर्मनी के एकीकरण हेतु रक्त एवं लौह की नीति अपनाई",
  "pronunciation_hi": "बिस-मार्क ने जर-म-नी के ए-की-क-रण हे-तु रक्त ए-वं लौह की नी-ति अ-प-ना-ई"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Frankfurt Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'फ्रैंकफर्ट की संधि (1871) से संबंधित सटीक ऐतिहासिक कथन क्रम में सजाएँ:',
    'Order the tokens to form the accurate statement on the Treaty of Frankfurt (1871):',
    NULL, NULL,
    'सेडॉन युद्ध (1870) के बाद 10 मई 1871 को हुई संधि को याद करें।', 'Recall the 10 May 1871 treaty following the Battle of Sedan (1870).',
    '1871 में फ्रैंकफर्ट की संधि के द्वारा जर्मनी का एकीकरण पूर्ण हुआ।', 'German unification was completed by the Treaty of Frankfurt in 1871.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "फ्रैंकफर्ट की संधि का सही वाक्य क्रम में बनाएँ",
  "prompt_en": "Assemble the exact sentence on the Treaty of Frankfurt",
  "grammar_formula": "वर्ष + संधि + परिणाम",
  "tokens": [
    "1871 की",
    "फ्रैंकफर्ट की संधि से",
    "जर्मनी का एकीकरण",
    "पूर्ण हुआ"
  ],
  "distractors": [
    "1815 की",
    "एड्रियानोपुल",
    "यूनान का"
  ],
  "correct_sentence": "1871 की फ्रैंकफर्ट की संधि से जर्मनी का एकीकरण पूर्ण हुआ",
  "pronunciation_hi": "अ-ठा-रह सौ इ-क-हत्-तर की फ्रैंक-फर्ट की सं-धि से जर-म-नी का ए-की-क-रण पूर्ण हु-आ"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Cavour Diplomacy Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '1853–59 में सार्डिनिया-पीडमोंट के प्रधानमंत्री काउंट कावूर की सबसे चतुर कूटनीतिक चाल चुनें:',
    'Select Count Cavour’s smartest diplomatic move as Prime Minister of Piedmont-Sardinia (1853–59):',
    NULL, NULL,
    'ऑस्ट्रिया अकेले हराना कठिन था — कावूर ने किस अंतरराष्ट्रीय युद्ध में भाग लेकर फ्रांस की मित्रता पाई?', 'Austria was too strong alone — which international war did Cavour join to earn France’s alliance?',
    'कावूर ने क्रीमिया युद्ध (1853–56) में फ्रांस का साथ देकर इटली के प्रश्न को अंतरराष्ट्रीय बनाया और नेपोलियन III की मदद से ऑस्ट्रिया को हराकर लोम्बार्डी जीता।', 'By aiding France in the Crimean War (1853–56), Cavour gained Napoleon III’s military alliance and defeated Austria in 1859 to win Lombardy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "ट्यूरिन मंत्रिपरिषद परिदृश्य (1855 — काउंट कावूर की कूटनीति)",
  "scene_title_en": "Turin Cabinet Scenario (1855 — Count Cavour’s Diplomacy)",
  "prompt_hi": "उत्तरी इटली (लोम्बार्डी-वेनेशिया) पर शक्तिशाली ऑस्ट्रिया का कब्ज़ा है। सार्डिनिया-पीडमोंट के प्रधानमंत्री के रूप में कावूर ने कौन-सी ऐतिहासिक रणनीति चुनी?",
  "prompt_en": "Powerful Austria controls Northern Italy. As Prime Minister of Piedmont-Sardinia, which historic diplomatic step did Cavour take?",
  "scene_diagram": {
    "type": "FLOWCHART",
    "title_hi": "कावूर की कूटनीतिक चुनौती",
    "title_en": "Cavour’s Diplomatic Challenge",
    "direction": "LR",
    "steps": [
      {
        "id": "cv1",
        "label_hi": "बाधा: ऑस्ट्रिया",
        "label_en": "Obstacle: Austria",
        "detail_hi": "सैन्य रूप से बहुत शक्तिशाली",
        "detail_en": "Militarily far stronger",
        "accent": "slate"
      },
      {
        "id": "cv2",
        "label_hi": "कावूर का दांव",
        "label_en": "Cavour’s Move",
        "detail_hi": "बड़ी यूरोपीय शक्ति का समर्थन?",
        "detail_en": "Win a major European ally?",
        "accent": "amber"
      },
      {
        "id": "cv3",
        "label_hi": "लक्ष्य: उत्तरी इटली",
        "label_en": "Goal: North Italy",
        "detail_hi": "लोम्बार्डी की मुक्ति",
        "detail_en": "Liberation of Lombardy",
        "accent": "emerald"
      }
    ],
    "edges": [
      {
        "from": "cv1",
        "to": "cv2"
      },
      {
        "from": "cv2",
        "to": "cv3"
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "अकेले बिना किसी सहयोगी के ऑस्ट्रिया पर आक्रमण करना",
      "label_en": "Attacking Austria alone without any European ally"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "क्रीमिया युद्ध में फ्रांस की मदद कर नेपोलियन III से संधि करना",
      "label_en": "Aiding France in the Crimean War to ally with Napoleon III"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "ऑस्ट्रिया के चांसलर मेटरनिख की शरण लेना",
      "label_en": "Surrendering Piedmont to Austrian Chancellor Metternich"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "इटली के एकीकरण का विचार पूरी तरह त्याग देना",
      "label_en": "Abandoning the goal of Italian unification altogether"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Garibaldi MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'गैरीबाल्डी पेशे से क्या था?',
    'What was Garibaldi by profession?',
    $json$[{"key":"A","text_hi":"नाविक","text_en":"Sailor"},{"key":"B","text_hi":"सिपाही","text_en":"Soldier"},{"key":"C","text_hi":"किसान","text_en":"Farmer"},{"key":"D","text_hi":"ज़मींदार","text_en":"Landlord"}]$json$::jsonb, 'A',
    'वह समुद्र में जहाज़ चलाने के व्यवसाय से जुड़ा था।', 'He earned his living navigating ships at sea.',
    'इटली के एकीकरण की "तलवार" कहे जाने वाले ज्यूसेपे गैरीबाल्डी पेशे से नाविक थे।', 'Giuseppe Garibaldi, called the "Sword" of Italian unification, was a sailor by profession.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Cavour Post MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'काउंट कावूर को विक्टर इमैनुएल ने किस पद पर नियुक्त किया था?',
    'To which post did Victor Emmanuel II appoint Count Cavour?',
    $json$[{"key":"A","text_hi":"सेनापति","text_en":"Army Commander"},{"key":"B","text_hi":"प्रधानमंत्री","text_en":"Prime Minister"},{"key":"C","text_hi":"फ्रांस में राजदूत","text_en":"Ambassador to France"},{"key":"D","text_hi":"गृह मंत्री","text_en":"Home Minister"}]$json$::jsonb, 'B',
    'वे सार्डिनिया-पीडमोंट सरकार के प्रमुख और मुख्य कूटनीतिज्ञ थे।', 'He served as head of government and chief diplomat of Piedmont-Sardinia.',
    'सार्डिनिया-पीडमोंट के सम्राट विक्टर इमैनुएल द्वितीय ने काउंट कावूर को प्रधानमंत्री नियुक्त किया था।', 'King Victor Emmanuel II appointed Count Cavour as Prime Minister of Piedmont-Sardinia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Zollverein MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'जालवेरीन (Zollverein) कैसी संस्था थी?',
    'What kind of organisation was Zollverein?',
    $json$[{"key":"A","text_hi":"क्रांतिकारियों की","text_en":"Of revolutionaries"},{"key":"B","text_hi":"विद्वानों की","text_en":"Of scholars"},{"key":"C","text_hi":"व्यापारियों की","text_en":"Of merchants"},{"key":"D","text_hi":"पादरी-सामंतों की","text_en":"Of clergy and nobles"}]$json$::jsonb, 'C',
    '1834 में बना यह संघ सीमा शुल्क हटाकर व्यापार को आसान बनाता था।', 'Formed in 1834, this union removed tariff barriers to boost trade.',
    'जालवेरीन (1834) प्रशा द्वारा स्थापित व्यापारियों की शुल्क संघ संस्था थी जिसने जर्मनी की आर्थिक एकता को मज़बूत किया।', 'Zollverein (1834) was a merchants’ customs union initiated by Prussia to build German economic unity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Blood and Iron MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"रक्त एवं लौह" की नीति का अवलंबन किसने किया था?',
    'Who adopted the policy of "Blood and Iron"?',
    $json$[{"key":"A","text_hi":"मेजिनी","text_en":"Mazzini"},{"key":"B","text_hi":"हिटलर","text_en":"Hitler"},{"key":"C","text_hi":"विलियम प्रथम","text_en":"William I"},{"key":"D","text_hi":"बिस्मार्क","text_en":"Bismarck"}]$json$::jsonb, 'D',
    'वे प्रशा के चांसलर थे जिन्होंने तीन युद्धों से जर्मनी का एकीकरण किया।', 'He was the Prussian Chancellor who unified Germany through three wars.',
    'प्रशा के चांसलर ऑटो वॉन बिस्मार्क ने जर्मनी के एकीकरण के लिए "रक्त एवं लौह" की नीति अपनाई।', 'Prussian Chancellor Otto von Bismarck adopted the "Blood and Iron" policy to unify Germany.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Sedan War MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '1870 का प्रसिद्ध "सेडॉन (Sedan) का युद्ध" किन दो देशों के बीच हुआ था?',
    'Between which two countries was the famous "Battle of Sedan" (1870) fought?',
    $json$[{"key":"A","text_hi":"फ्रांस और प्रशा","text_en":"France and Prussia"},{"key":"B","text_hi":"ऑस्ट्रिया और प्रशा","text_en":"Austria and Prussia"},{"key":"C","text_hi":"तुर्की और रूस","text_en":"Turkey and Russia"},{"key":"D","text_hi":"इटली और ऑस्ट्रिया","text_en":"Italy and Austria"}]$json$::jsonb, 'A',
    'इस युद्ध में नेपोलियन तृतीय की हार हुई और इसके बाद 1871 में फ्रैंकफर्ट की संधि हुई।', 'Napoleon III lost this decisive war, leading directly to the 1871 Treaty of Frankfurt.',
    'सेडॉन का युद्ध (1870) फ्रांस और प्रशा के बीच हुआ था जिसमें फ्रांस की हार से जर्मनी का एकीकरण संभव हुआ। (ऑस्ट्रिया से 1866 में सेडोवा युद्ध हुआ था।)', 'The Battle of Sedan (1870) was fought between France and Prussia (whereas Austria fought Prussia at Sadowa in 1866).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Mazzini Carbonari MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'ज्यूसेपे मेजिनी का संबंध किस गुप्त संगठन से था?',
    'With which secret organisation was Giuseppe Mazzini associated?',
    $json$[{"key":"A","text_hi":"लाल सेना","text_en":"Red Army"},{"key":"B","text_hi":"कार्बोनरी","text_en":"Carbonari"},{"key":"C","text_hi":"डायट","text_en":"Diet"},{"key":"D","text_hi":"जालवेरीन","text_en":"Zollverein"}]$json$::jsonb, 'B',
    'यह इटली के कोयला जलाने वाले क्रांतिकारियों के नाम से प्रसिद्ध गुप्त दल था।', 'It was a secret Italian revolutionary society named after charcoal burners.',
    'मेजिनी का संबंध इटली के गुप्त राष्ट्रवादी संगठन "कार्बोनरी" से था। बाद में उन्होंने यंग इटली (1831) की स्थापना की।', 'Mazzini belonged to the secret Italian society "Carbonari" before founding Young Italy (1831).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Frankfurt Treaty MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'फ्रैंकफर्ट की संधि कब हुई थी?',
    'When was the Treaty of Frankfurt signed?',
    $json$[{"key":"A","text_hi":"1864 ई.","text_en":"1864"},{"key":"B","text_hi":"1866 ई.","text_en":"1866"},{"key":"C","text_hi":"1871 ई.","text_en":"1871"},{"key":"D","text_hi":"1870 ई.","text_en":"1870"}]$json$::jsonb, 'C',
    '1870 के सेडॉन युद्ध के अगले वर्ष 10 मई को यह संधि हुई थी।', 'Signed on 10 May of the year immediately following the 1870 Battle of Sedan.',
    '10 मई 1871 ई. को फ्रांस और प्रशा के बीच फ्रैंकफर्ट की संधि हुई, जिससे जर्मनी का एकीकरण पूरा हुआ।', 'The Treaty of Frankfurt was signed on 10 May 1871 between France and Prussia, completing German unification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Adrianople Treaty MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '1829 ई. की एड्रियानोपुल की संधि किन दो देशों के बीच हुई थी?',
    'Between which two nations was the 1829 Treaty of Adrianople signed?',
    $json$[{"key":"A","text_hi":"तुर्की और हंगरी","text_en":"Turkey and Hungary"},{"key":"B","text_hi":"पोलैंड और रूस","text_en":"Poland and Russia"},{"key":"C","text_hi":"हंगरी और ऑस्ट्रिया","text_en":"Hungary and Austria"},{"key":"D","text_hi":"तुर्की और रूस","text_en":"Turkey and Russia"}]$json$::jsonb, 'D',
    'यह संधि यूनान की स्वायत्तता हेतु ऑटोमन साम्राज्य और उसके उत्तरी पड़ोसी महाशक्ति के बीच हुई थी।', 'Signed over Greek autonomy between the Ottoman Empire and its northern imperial rival.',
    '1829 की एड्रियानोपुल की संधि तुर्की और रूस के बीच हुई थी, जिससे यूनान की स्वतंत्रता का मार्ग खुला।', 'The 1829 Treaty of Adrianople was signed between Turkey and Russia, opening the path to Greek independence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Metternich Era 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'मेटरनिख युग क्या है? इसके मुख्य उद्देश्य क्या थे?',
    'What is the Metternich Era? State its main objectives.',
    NULL, NULL,
    '1815 से 1848 की अवधि, ऑस्ट्रियाई चांसलर मेटरनिख और पुरातन राजतंत्र की बहाली लिखें।', 'Include 1815–1848 period, Austrian Chancellor Metternich, and restoration of old monarchies.',
    NULL, NULL,
    '1815 के वियना सम्मेलन से लेकर 1848 की क्रांति तक यूरोपीय राजनीति पर ऑस्ट्रिया के घोर प्रतिक्रियावादी चांसलर **मेटरनिख** का गहरा प्रभाव रहा — इसी काल को **मेटरनिख युग** कहा जाता है। इसका मुख्य उद्देश्य नेपोलियन द्वारा लाए गए उदारवादी व राष्ट्रवादी विचारों को कुचलना और यूरोप में 1789 से पूर्व की **पुरातन राजतंत्रीय व्यवस्था** को पुनः स्थापित करना था।', 'The period from the **1815 Vienna Congress to the 1848 Revolutions**, dominated by conservative Austrian Chancellor **Metternich**, is called the **Metternich Era**. Its main aim was to suppress liberal-nationalist ideals spread by the French Revolution and Napoleon and restore pre-1789 **absolute monarchies** across Europe.',
    $json$[{"cue_hi":"अवधि: 1815 (वियना सम्मेलन) से 1848 (क्रांति) तक","cue_en":"Period: 1815 (Vienna Congress) to 1848"},{"cue_hi":"लक्ष्य: पुरातन राजतंत्र की बहाली व राष्ट्रवाद का दमन","cue_en":"Aim: Restore old monarchies & crush nationalism"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मेटरनिख की पहचान (ऑस्ट्रिया चांसलर) एवं 1815–1848 अवधि का उल्लेख","criterion_en":"Identifies Metternich (Austrian Chancellor) and 1815–48 span"},{"step_no":2,"marks":1,"criterion_hi":"पुरातन राजतंत्र पुनर्स्थापना व राष्ट्रवाद विरोध का स्पष्ट उद्देश्य","criterion_en":"States objective of restoring monarchies & suppressing nationalism"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0002-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch2', 'Italy Unification 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'इटली के एकीकरण में मेजिनी, काउंट कावूर और गैरीबाल्डी के योगदानों का वर्णन करें।',
    'Describe the contributions of Mazzini, Count Cavour, and Garibaldi in the unification of Italy.',
    NULL, NULL,
    '4 शीर्षकों में लिखें: (1) मेजिनी — आत्मा, (2) काउंट कावूर — कूटनीतिज्ञ, (3) गैरीबाल्डी — तलवार, (4) अंतिम एकीकरण (1871)।', 'Organise into 4 headings: Mazzini (Soul), Cavour (Diplomacy), Garibaldi (Sword), and Final Unification (1871).',
    NULL, NULL,
    '**1. ज्यूसेपे मेजिनी (इटली की आत्मा):** मेजिनी ने गुप्त संस्था **कार्बोनरी** से जुड़कर तथा **यंग इटली (1831)** और **यंग यूरोप (1834)** की स्थापना कर युवाओं में अखंड गणतंत्रीय इटली की प्रबल भावना जगाई।

**2. काउंट कावूर (इटली का मस्तिष्क व कूटनीतिज्ञ):** सार्डिनिया-पीडमोंट के प्रधानमंत्री कावूर ने **क्रीमिया युद्ध (1853–56)** में फ्रांस का साथ देकर इटली के प्रश्न को अंतरराष्ट्रीय बनाया। 1859 में नेपोलियन तृतीय की सैन्य सहायता से ऑस्ट्रिया को हराकर **लोम्बार्डी** को पीडमोंट में मिलाया।

**3. ज्यूसेपे गैरीबाल्डी (इटली की तलवार):** पेशे से नाविक गैरीबाल्डी ने **"लाल कुर्ती" (Red Shirts)** स्वयंसेवी सेना गठित कर 1860 में दक्षिण इटली के **सिसिली और नेपल्स** जीते और निःस्वार्थ भाव से उन्हें सम्राट विक्टर इमैनुएल द्वितीय को सौंप दिया।

**4. अंतिम चरण (1871):** 1866 में वेनेशिया और 1870–71 में फ्रांस-प्रशा युद्ध का लाभ उठाकर **रोम** को राजधानी बनाया गया और इस प्रकार अखंड इटली का सपना साकार हुआ।', '**1. Giuseppe Mazzini (Soul of Italy):** A Carbonari member who founded **Young Italy (1831)** and **Young Europe (1834)**, igniting nationalist awakening among Italian youth.

**2. Count Cavour (Diplomat & Brain):** Prime Minister of Piedmont-Sardinia who joined the **Crimean War (1853–56)** to win French support, allied with Napoleon III, and defeated Austria in 1859 to annex **Lombardy**.

**3. Giuseppe Garibaldi (Sword of Italy):** A sailor who formed the volunteer **Red Shirts** army, liberated **Sicily and Naples (1860)**, and selflessly handed them over to King Victor Emmanuel II.

**4. Final Completion (1871):** Venetia merged in 1866, and **Rome** became united Italy’s capital in 1870–71, completing unification.',
    $json$[{"cue_hi":"मेजिनी = आत्मा (यंग इटली 1831, कार्बोनरी)","cue_en":"Mazzini = Soul (Young Italy 1831, Carbonari)"},{"cue_hi":"कावूर = कूटनीति (PM, क्रीमिया युद्ध, लोम्बार्डी 1859)","cue_en":"Cavour = Diplomacy (PM, Crimean War, Lombardy)"},{"cue_hi":"गैरीबाल्डी = तलवार (नाविक, लाल कुर्ती, सिसिली-नेपल्स 1860)","cue_en":"Garibaldi = Sword (Sailor, Red Shirts, Sicily-Naples)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"मेजिनी (कार्बोनरी, यंग इटली 1831, वैचारिक आधार) का वर्णन","criterion_en":"Explains Mazzini’s Carbonari & Young Italy ideological role"},{"step_no":2,"marks":1.5,"criterion_hi":"कावूर की कूटनीति (क्रीमिया युद्ध, फ्रांस संधि, लोम्बार्डी)","criterion_en":"Covers Cavour’s diplomacy, Crimean War & Lombardy"},{"step_no":3,"marks":1,"criterion_hi":"गैरीबाल्डी की लाल कुर्ती सेना, सिसिली-नेपल्स विजय व त्याग","criterion_en":"Covers Garibaldi’s Red Shirts, Sicily-Naples & sacrifice"},{"step_no":4,"marks":1,"criterion_hi":"1866 वेनेशिया व 1870–71 रोम सहित अंतिम एकीकरण","criterion_en":"States final 1870–71 unification with Rome as capital"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-SST-CH3 — Resources & Bihar Geography
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संसाधन एवं बिहार का भूगोल",
  "title_en": "30-Second Mindmap: Resources & Bihar Geography",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst3-root",
    "label_hi": "संसाधन एवं बिहार भूगोल",
    "label_en": "Resources & Bihar Geography",
    "subtitle_hi": "मृदा, जल, वन्यजीव एवं बिहार की प्राकृतिक संपदा",
    "subtitle_en": "Soil, Water, Wildlife & Bihar’s Natural Wealth"
  },
  "branches": [
    {
      "id": "sst3-b1",
      "label_hi": "1. संसाधन व संरक्षण सम्मेलन",
      "label_en": "1. Resources & Conservation Summits",
      "color": "#059669",
      "children": [
        {
          "id": "sst3-b1a",
          "label_hi": "जिम्मरमैन: \"संसाधन होते नहीं, बनते हैं\"; नवीकरणीय बनाम अनवीकरणीय",
          "label_en": "Zimmermann: \"Resources are not, they become\"; Renewable vs Non-renewable"
        },
        {
          "id": "sst3-b1b",
          "label_hi": "प्रथम पृथ्वी सम्मेलन: रियो डी जेनेरो (1992) — एजेंडा 21; क्योटो (1997)",
          "label_en": "First Earth Summit: Rio de Janeiro (1992) — Agenda 21; Kyoto (1997)"
        },
        {
          "id": "sst3-b1c",
          "label_hi": "अपवर्जक आर्थिक क्षेत्र (EEZ): तटरेखा से 200 नॉटिकल मील तक",
          "label_en": "Exclusive Economic Zone (EEZ): up to 200 nautical miles from coast"
        }
      ]
    },
    {
      "id": "sst3-b2",
      "label_hi": "2. मृदा संसाधन व भूमि संरक्षण",
      "label_en": "2. Soil Resources & Conservation",
      "color": "#B45309",
      "children": [
        {
          "id": "sst3-b2a",
          "label_hi": "जलोढ़ मृदा: सबसे उपजाऊ; खादर (नई) व बांगर (पुरानी) — बिहार के मैदान",
          "label_en": "Alluvial Soil: Most fertile; Khadar (new) & Bangar (old) — Bihar plains"
        },
        {
          "id": "sst3-b2b",
          "label_hi": "काली (रेगुर) मृदा: कपास की खेती (महाराष्ट्र/गुजरात); लाल-पीली व लैटेराइट",
          "label_en": "Black (Regur) Soil: Cotton cultivation; Red-Yellow & Laterite soils"
        },
        {
          "id": "sst3-b2c",
          "label_hi": "सोपानी कृषि (उत्तराखंड) व पट्टिका कृषि मृदा अपरदन रोकती है",
          "label_en": "Terrace farming (Uttarakhand) & strip cropping prevent soil erosion"
        }
      ]
    },
    {
      "id": "sst3-b3",
      "label_hi": "3. जल संसाधन व बिहार की परियोजनाएँ",
      "label_en": "3. Water & Bihar River Projects",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst3-b3a",
          "label_hi": "पं. नेहरू: बाँध = \"आधुनिक भारत के मंदिर\"; पृथ्वी = नीला ग्रह",
          "label_en": "Pt. Nehru: Dams = \"Temples of Modern India\"; Earth = Blue Planet"
        },
        {
          "id": "sst3-b3b",
          "label_hi": "बिहार की 3 बड़ी परियोजनाएँ: सोन (1874, इंद्रपुरी), कोसी (बिहार का शोक), गंडक",
          "label_en": "Bihar’s 3 Major Projects: Sone (1874, Indrapuri), Kosi, Gandak"
        },
        {
          "id": "sst3-b3c",
          "label_hi": "भाखड़ा-नांगल (सतलज), हीराकुंड (महानदी), सरदार सरोवर (नर्मदा)",
          "label_en": "Bhakra-Nangal (Sutlej), Hirakud (Mahanadi), Sardar Sarovar (Narmada)"
        }
      ]
    },
    {
      "id": "sst3-b4",
      "label_hi": "4. वन, वन्यजीव एवं बिहार के खनिज",
      "label_en": "4. Forests, Wildlife & Bihar Minerals",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst3-b4a",
          "label_hi": "वाल्मीकि टाइगर रिज़र्व (प. चम्पारण), काँवर झील (बेगूसराय), भीमबांध (मुंगेर)",
          "label_en": "Valmiki Tiger Reserve (W. Champaran), Kawar Lake (Begusarai), Bhimbandh"
        },
        {
          "id": "sst3-b4b",
          "label_hi": "टैक्सॉल = कैंसर दवा; चिपको आंदोलन (सुंदरलाल बहुगुणा); प्रोजेक्ट टाइगर (1973)",
          "label_en": "Taxol = Cancer drug; Chipko (Sunderlal Bahuguna); Project Tiger (1973)"
        },
        {
          "id": "sst3-b4c",
          "label_hi": "बिहार के खनिज: पाइराइट (रोहतास-अमझोर), चूनापत्थर (कैमूर), अभ्रक (नवादा-गया)",
          "label_en": "Bihar Minerals: Pyrite (Rohtas-Amjhore), Limestone (Kaimur), Mica (Nawada)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst3-sec1-resources",
    "order": 1,
    "heading_hi": "1. संसाधन की अवधारणा, वर्गीकरण एवं अंतरराष्ट्रीय संरक्षण सम्मेलन",
    "heading_en": "1. Concept of Resources, Classification & Global Conservation Summits",
    "analogy_hi": "नदी के किनारे पड़ा बालू या धरती के नीचे दबा कोयला तब तक बेकार है जब तक इंसान अपनी बुद्धि और तकनीक से उसका घर या बिजली बनाने में उपयोग न करे! इसीलिए भूगोलवेत्ता **जिम्मरमैन** ने कहा — *\"संसाधन होते नहीं, बनते हैं।\"*",
    "analogy_en": "Sand on a riverbank or coal underground is useless until human knowledge and technology turn it into homes or electricity! That is why geographer **Zimmermann** famously said — *\"Resources are not, they become.\"*",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संसाधनों का वर्गीकरण (SCERT बिहार भूगोल इकाई-1)",
      "title_en": "Classification of Resources (SCERT Bihar Geography Unit 1)",
      "headers_hi": [
        "वर्गीकरण का आधार",
        "प्रमुख प्रकार",
        "स्पष्ट उदाहरण"
      ],
      "headers_en": [
        "Basis of Classification",
        "Major Types",
        "Clear Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "उत्पत्ति के आधार पर",
            "जैव (सजीव) एवं अजैव (निर्जीव)",
            "जैव: वन, पशु, मत्स्य | अजैव: चट्टान, धातु, जल"
          ],
          "cells_en": [
            "Origin",
            "Biotic (living) & Abiotic (non-living)",
            "Biotic: forests, wildlife | Abiotic: rocks, metals, water"
          ]
        },
        {
          "cells_hi": [
            "उपयोगिता के आधार पर",
            "नवीकरणीय एवं अनवीकरणीय",
            "नवीकरणीय: सौर, पवन, जल | अनवीकरणीय: कोयला, पेट्रोलियम"
          ],
          "cells_en": [
            "Exhaustibility",
            "Renewable & Non-Renewable",
            "Renewable: solar, wind | Non-renewable: coal, petroleum"
          ]
        },
        {
          "cells_hi": [
            "स्वामित्व के आधार पर",
            "व्यक्तिगत, सामुदायिक, राष्ट्रीय, अंतरराष्ट्रीय",
            "खेत, पंचायत तालाब, रेल/खनिज, 200 नॉटिकल मील के पार महासागर"
          ],
          "cells_en": [
            "Ownership",
            "Individual, Community, National, International",
            "Farm, village pond, railways, open ocean beyond 200 NM"
          ]
        },
        {
          "cells_hi": [
            "विकास के स्तर पर",
            "संभावी, विकसित, भंडार, संचित कोष",
            "हिमालयी पवन ऊर्जा, कोयला खान, जल से हाइड्रोजन, बाँध जल"
          ],
          "cells_en": [
            "Development Status",
            "Potential, Developed, Stock, Reserves",
            "Wind energy, coal mines, water hydrogen, dam water"
          ]
        }
      ]
    },
    "concept_md_hi": "### संसाधन संरक्षण एवं सतत पोषणीय विकास (Sustainable Development)\n- **महात्मा गांधी का अमर विचार:** *\"हमारे पास हर व्यक्ति का पेट भरने के लिए बहुत कुछ है, लेकिन किसी की पेटी (लालच) भरने के लिए नहीं।\"*\n- **सतत पोषणीय विकास:** ऐसा विकास जो पर्यावरण को बिना नुकसान पहुँचाए वर्तमान की आवश्यकताएँ पूरी करे और **भविष्य की पीढ़ियों** की ज़रूरतों से समझौता न करे (ब्रंटलैंड आयोग, 1987 — *Our Common Future*)।\n- **प्रमुख अंतरराष्ट्रीय सम्मेलन (BSEB बार-बार पूछे गए प्रश्न):**\n  1. **प्रथम पृथ्वी सम्मेलन:** **3–14 जून 1992**, **रियो डी जेनेरो (ब्राज़ील)** — **एजेंडा-21** पारित।\n  2. **द्वितीय पृथ्वी सम्मेलन (प्लस-5):** **1997**, न्यूयॉर्क।\n  3. **क्योटो प्रोटोकॉल:** **दिसंबर 1997**, क्योटो (जापान) — ग्लोबल वार्मिंग (ग्रीनहाउस गैसों) को कम करने हेतु।\n  4. **तृतीय पृथ्वी सम्मेलन:** **2002**, जोहान्सबर्ग (दक्षिण अफ्रीका)।\n- **सामुद्रिक सीमा:** किसी देश की तटरेखा से **12 समुद्री मील (22.2 किमी)** तक क्षेत्रीय समुद्र और **200 नॉटिकल मील** तक **अपवर्जक आर्थिक क्षेत्र (EEZ)** राष्ट्रीय संसाधन माना जाता है।",
    "concept_md_en": "### Resource Conservation & Sustainable Development\n- **Mahatma Gandhi’s Quote:** *\"There is enough for everybody’s need, but not for anybody’s greed.\"*\n- **Sustainable Development:** Development that meets present needs without harming nature or compromising **future generations** (Brundtland Report, 1987).\n- **Landmark Global Summits (BSEB Hotlist):**\n  1. **First Earth Summit:** **June 1992, Rio de Janeiro (Brazil)** — adopted **Agenda 21**.\n  2. **Second Earth Summit (Rio+5):** **1997, New York**.\n  3. **Kyoto Protocol:** **December 1997, Kyoto (Japan)** — curbing greenhouse gases / global warming.\n  4. **Third Earth Summit:** **2002, Johannesburg (South Africa)**.\n- **Maritime Boundary:** National resources extend **12 nautical miles** (territorial waters) and **200 nautical miles** as the **Exclusive Economic Zone (EEZ)**.",
    "exam_tip_hi": "तीन अचूक BSEB OMR तथ्य: (1) **\"संसाधन होते नहीं, बनते हैं\"** = **जिम्मरमैन**। (2) **प्रथम पृथ्वी सम्मेलन** = **1992 रियो डी जेनेरो**। (3) **सौर ऊर्जा** = **पुनःपूर्ति योग्य (नवीकरणीय)** संसाधन, जबकि **कोयला** = **अनवीकरणीय**।",
    "exam_tip_en": "Three guaranteed BSEB OMR facts: **\"Resources are not, they become\"** = **Zimmermann**; **First Earth Summit** = **1992 Rio de Janeiro**; **Solar energy** = **Renewable**, **Coal** = **Non-renewable**.",
    "glossary_terms": [
      {
        "term_hi": "सतत पोषणीय विकास",
        "term_en": "Sustainable Development",
        "pronunciation_hi": "स-तत पो-ष-णी-य वि-कास",
        "definition_hi": "पर्यावरण को सुरक्षित रखते हुए वर्तमान और भावी पीढ़ियों की आवश्यकताओं का संतुलित विकास।",
        "definition_en": "Environment-friendly development meeting present needs without compromising future generations."
      },
      {
        "term_hi": "एजेंडा-21",
        "term_en": "Agenda 21",
        "pronunciation_hi": "ए-जें-डा इक्-कीस",
        "definition_hi": "1992 के रियो पृथ्वी सम्मेलन में 21वीं सदी में सतत विकास हेतु स्वीकृत 800 पृष्ठीय कार्ययोजना।",
        "definition_en": "Global action plan adopted at the 1992 Rio Earth Summit for sustainable development in the 21st century."
      }
    ],
    "quick_check": {
      "q_hi": "\"संसाधन होते नहीं, बनते हैं\" — यह प्रसिद्ध कथन किस भूगोलवेत्ता का है?",
      "q_en": "Which geographer stated \"Resources are not, they become\"?",
      "answer_hi": "जिम्मरमैन (Zimmermann)।",
      "answer_en": "Zimmermann."
    }
  },
  {
    "id": "sst3-sec2-soils",
    "order": 2,
    "heading_hi": "2. भारत एवं बिहार के मृदा संसाधन, खादर-बांगर तथा मृदा संरक्षण",
    "heading_en": "2. Soil Resources of India & Bihar, Khadar vs Bangar & Soil Conservation",
    "analogy_hi": "बिहार के उत्तर में गंगा, कोसी और गंडक हर साल बाढ़ के साथ ताज़ी उपजाऊ मिट्टी बिछा जाती हैं — यही **खादर (नई जलोढ़)** है, जिसमें धान, गेहूँ, मक्का और लीची बम्पर उगती है! जबकि ऊँचे इलाकों की पुरानी मिट्टी **बांगर** कहलाती है।",
    "analogy_en": "Every monsoon, Bihar’s Ganga, Kosi, and Gandak deposit fresh fertile silt across the plains — that is **Khadar (new alluvial soil)** producing bumper rice, wheat, maize, and litchi! Higher older alluvial terraces are called **Bangar**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत की 6 प्रमुख मृदाएँ — पहचान, प्रमुख फसलें व राज्य",
      "title_en": "Six Major Soils of India — Traits, Crops & Regions",
      "headers_hi": [
        "मृदा का प्रकार",
        "मुख्य विशेषता",
        "प्रमुख फसलें",
        "प्रमुख क्षेत्र / राज्य"
      ],
      "headers_en": [
        "Soil Type",
        "Key Trait",
        "Major Crops",
        "Major Regions"
      ],
      "rows": [
        {
          "cells_hi": [
            "जलोढ़ मृदा (Alluvial)",
            "सबसे विस्तृत (6.4 करोड़ हे.) व उपजाऊ; खादर (नई) व बांगर (पुरानी)",
            "धान, गेहूँ, गन्ना, मक्का, दलहन",
            "बिहार, उत्तर प्रदेश, पंजाब, पश्चिम बंगाल"
          ],
          "cells_en": [
            "Alluvial Soil",
            "Most widespread & fertile; Khadar (new) & Bangar (old)",
            "Rice, wheat, sugarcane, maize",
            "Bihar, UP, Punjab, West Bengal"
          ]
        },
        {
          "cells_hi": [
            "काली मृदा (रेगुर)",
            "लावा से निर्मित, नमी धारण की उच्च क्षमता; सूखने पर दरारें",
            "कपास (सर्वोत्तम), गन्ना, प्याज",
            "महाराष्ट्र, गुजरात, मध्य प्रदेश (दक्कन)"
          ],
          "cells_en": [
            "Black (Regur) Soil",
            "Volcanic lava origin; high moisture retention",
            "Cotton (best), sugarcane, onion",
            "Maharashtra, Gujarat, MP (Deccan)"
          ]
        },
        {
          "cells_hi": [
            "लाल एवं पीली मृदा",
            "लौह ऑक्साइड के कारण लाल रंग; जलयोजन से पीली",
            "ज्वार, बाजरा, मूँगफली, तंबाकू",
            "तमिलनाडु, कर्नाटक, ओडिशा, झारखंड, बिहार (कैमूर/जमुई)"
          ],
          "cells_en": [
            "Red & Yellow Soil",
            "Red due to iron oxide; yellow when hydrated",
            "Millets, groundnut, tobacco",
            "Tamil Nadu, Odisha, Jharkhand, South Bihar"
          ]
        },
        {
          "cells_hi": [
            "लैटेराइट मृदा",
            "अत्यधिक वर्षा से निक्षालन (Leaching); कम उपजाऊ",
            "काजू, चाय, कॉफी",
            "केरल, कर्नाटक, तमिलनाडु, मेघालय"
          ],
          "cells_en": [
            "Laterite Soil",
            "Intense leaching from heavy rain; acidic",
            "Cashew, tea, coffee",
            "Kerala, Karnataka, Tamil Nadu, Meghalaya"
          ]
        },
        {
          "cells_hi": [
            "मरुस्थलीय मृदा",
            "रेतीली, लवणीय व ह्यूमस की कमी",
            "बाजरा, ज्वार, कपास (सिंचाई से)",
            "पश्चिमी राजस्थान, सौराष्ट्र, कच्छ"
          ],
          "cells_en": [
            "Arid / Desert Soil",
            "Sandy, saline, low humus",
            "Bajra, jowar, irrigated cotton",
            "Western Rajasthan, Kutch"
          ]
        },
        {
          "cells_hi": [
            "पर्वतीय मृदा",
            "ढालों पर पतली परत; सोपानी कृषि हेतु उपयुक्त",
            "चाय, सेब, आलू, मसाले",
            "उत्तराखंड, हिमाचल, जम्मू-कश्मीर"
          ],
          "cells_en": [
            "Mountain Soil",
            "Thin layer on slopes; terrace farming",
            "Tea, apples, potatoes, spices",
            "Uttarakhand, Himachal, J&K"
          ]
        }
      ]
    },
    "concept_md_hi": "### खादर बनाम बांगर एवं बिहार की विशिष्ट मिट्टियाँ\n- **खादर (Khadar):** प्रतिवर्ष बाढ़ के पानी से जमा होने वाली **नई जलोढ़ मिट्टी** — महीन कणों वाली एवं अत्यधिक उपजाऊ (बिहार का उत्तरी मैदान, दियारा क्षेत्र)।\n- **बांगर (Bangar):** बाढ़ के पानी से ऊँचे स्थानों पर पाई जाने वाली **पुरानी जलोढ़ मिट्टी** — इसमें कंकड़-पत्थर अधिक होते हैं।\n- **बिहार की विशेष स्थानीय मिट्टियाँ:** गंगा के दक्षिण में जलजमाव वाला उपजाऊ **ताल क्षेत्र** (पटना से लखीसराय/मुंगेर — दलहन/चना का कटोरा), दक्षिण-पश्चिम बिहार की **करैल-केवाल (काली-दोमट)** मिट्टी (धान-गेहूँ), तथा तराई क्षेत्र की **बलसुंदरी** मिट्टी (सहरसा-पूर्णिया-मुजफ्फरपुर — लीची, मक्का, गन्ना)।\n\n### भूमि निम्नीकरण के कारण व मृदा संरक्षण के उपाय\n- **पंजाब व हरियाणा** में भूमि निम्नीकरण का मुख्य कारण = **अधिक सिंचाई (जलाक्रांतता व लवणीयता)**।\n- **पहाड़ी राज्यों (उत्तराखंड)** में मृदा अपरदन रोकने की सर्वोत्तम विधि = **सोपानी कृषि (सीढ़ीदार खेती / Terrace Farming)**।\n- **अन्य उपाय:** पट्टिका कृषि, रक्षक मेखला (पेड़ों की कतार), फसल चक्रण (दलहन उगाना), तथा मेढ़क का प्रजनन नष्ट करने वाले रासायनिक कीटनाशक **एंड्रिन (Endrin)** पर रोक!",
    "concept_md_en": "### Khadar vs Bangar & Bihar’s Distinct Soils\n- **Khadar:** **New alluvial soil** renewed every monsoon by floods — fine-grained and extremely fertile (North Bihar plains & Diara).\n- **Bangar:** **Old alluvial soil** on higher terraces containing lime nodules (*kankar*).\n- **Bihar Local Soils:** South-of-Ganga **Tal belt** (Patna–Lakhisarai–Munger, famous for pulses), **Karail-Kewal** clayey soil in South-West Bihar (rice/wheat), and **Balsundari** soil in North Bihar (litchi, maize, sugarcane).\n\n### Land Degradation & Soil Conservation\n- Primary cause of land degradation in **Punjab & Haryana** = **Over-irrigation** (waterlogging & salinity).\n- Best conservation method in hilly states like **Uttarakhand** = **Terrace Farming (Sopani Krishi)**.\n- Other measures: Strip cropping, shelter belts, crop rotation with pulses, and banning toxic pesticide **Endrin** (which destroys frog reproduction and natural pest control).",
    "exam_tip_hi": "BSEB के 4 बार-बार पूछे जाने वाले मिट्टी प्रश्न: (1) काली मृदा का दूसरा नाम = **रेगुर मृदा**। (2) सोपानी कृषि प्रचलित है = **उत्तराखंड**। (3) पंजाब में भूमि निम्नीकरण का मुख्य कारण = **अधिक सिंचाई**। (4) मेढ़क के प्रजनन को नष्ट करने वाला रसायन = **एंड्रिन (Endrin)**।",
    "exam_tip_en": "4 repeat BSEB soil MCQs: Black soil’s other name = **Regur**; Terrace farming state = **Uttarakhand**; Punjab land degradation cause = **Over-irrigation**; Chemical harming frog breeding = **Endrin**.",
    "glossary_terms": [
      {
        "term_hi": "रेगुर मृदा",
        "term_en": "Regur Soil",
        "pronunciation_hi": "रे-गुर मृ-दा",
        "definition_hi": "काली कपासी मृदा का लोकप्रिय नाम जो दक्कन के लावा चट्टानों से निर्मित होती है।",
        "definition_en": "Popular name for Black Cotton Soil formed from Deccan volcanic lava rocks."
      },
      {
        "term_hi": "सोपानी कृषि",
        "term_en": "Terrace Farming",
        "pronunciation_hi": "सो-पा-नी कृ-षि",
        "definition_hi": "पहाड़ी ढालों (जैसे उत्तराखंड) पर सीढ़ीनुमा खेत बनाकर मृदा अपरदन रोकने की कृषि पद्धति।",
        "definition_en": "Step-like hillside cultivation practiced in states like Uttarakhand to arrest soil erosion."
      }
    ],
    "quick_check": {
      "q_hi": "मेढ़क के प्रजनन को नष्ट करने वाला रसायन कौन-सा है?",
      "q_en": "Which chemical destroys the reproduction of frogs?",
      "answer_hi": "एंड्रिन (Endrin)।",
      "answer_en": "Endrin."
    }
  },
  {
    "id": "sst3-sec3-water-bihar",
    "order": 3,
    "heading_hi": "3. जल संसाधन, बहुउद्देश्यीय परियोजनाएँ एवं बिहार की नदियाँ",
    "heading_en": "3. Water Resources, Multipurpose River Projects & Rivers of Bihar",
    "analogy_hi": "जैसे एक ही सोलर इन्वर्टर से घर में पंखा, बल्ब और मोबाइल चार्जिंग सब एक साथ चलता है, वैसे ही एक **बहुउद्देश्यीय नदी घाटी परियोजना (बाँध)** से सिंचाई, जलविद्युत, बाढ़ नियंत्रण, पेयजल और मत्स्यपालन एक साथ होता है! इसलिए पं. नेहरू ने बाँधों को **\"आधुनिक भारत का मंदिर\"** कहा।",
    "analogy_en": "Just as one solar inverter powers fans, lights, and chargers simultaneously, a **Multipurpose River Valley Project** delivers irrigation, hydroelectricity, flood control, drinking water, and fisheries together — which is why Pt. Nehru called dams **\"Temples of Modern India\"**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार का नदी तंत्र एवं तीन प्रमुख बहुउद्देश्यीय परियोजनाएँ",
      "title_en": "Bihar’s River System & Three Major Multipurpose Projects",
      "caption_hi": "गंगा नदी बिहार को उत्तरी बिहार (बाढ़-प्रवण हिमालयी नदियाँ) और दक्षिणी बिहार (पठारी नदियाँ) में बाँटती है।",
      "caption_en": "River Ganga divides Bihar into North Bihar (flood-prone Himalayan rivers) and South Bihar (plateau rivers).",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 15,
          "width": 610,
          "height": 250,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#94A3B8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 36,
          "text_hi": "नेपाल हिमालय (उत्तरी सीमा)",
          "text_en": "Nepal Himalayas (Northern Border)",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "path",
          "d": "M 40 155 Q 200 142 360 152 T 600 148",
          "fill": "none",
          "stroke": "#1D4ED8",
          "strokeWidth": 6
        },
        {
          "kind": "label",
          "x": 320,
          "y": 174,
          "text_hi": "गंगा नदी (बक्सर से कटिहार — बिहार की जीवनरेखा)",
          "text_en": "River Ganga (Buxar to Katihar — Lifeline of Bihar)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 120,
          "y1": 50,
          "x2": 145,
          "y2": 144,
          "stroke": "#0284C7",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 115,
          "y": 78,
          "text_hi": "गंडक (वाल्मीकि नगर)",
          "text_en": "Gandak (Valmiki Nagar)",
          "fill": "#0369A1",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 270,
          "y1": 50,
          "x2": 285,
          "y2": 145,
          "stroke": "#0284C7",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 275,
          "y": 92,
          "text_hi": "बूढ़ी गंडक / बागमती",
          "text_en": "Burhi Gandak / Bagmati",
          "fill": "#0369A1",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 475,
          "y1": 50,
          "x2": 460,
          "y2": 145,
          "stroke": "#DC2626",
          "strokeWidth": 3.5
        },
        {
          "kind": "label",
          "x": 485,
          "y": 78,
          "text_hi": "कोसी (\"बिहार का शोक\")",
          "text_en": "Kosi (\"Sorrow of Bihar\")",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 485,
          "y": 96,
          "text_hi": "हनुमान नगर बैराज",
          "text_en": "Hanuman Nagar Barrage",
          "fill": "#7F1D1D",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 135,
          "y1": 250,
          "x2": 195,
          "y2": 158,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 135,
          "y": 222,
          "text_hi": "सोन नदी (इंद्रपुरी बैराज, 1874)",
          "text_en": "Sone River (Indrapuri, 1874)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 315,
          "y1": 250,
          "x2": 310,
          "y2": 158,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 325,
          "y": 222,
          "text_hi": "पुनपुन / फल्गु (गया)",
          "text_en": "Punpun / Phalgu (Gaya)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 485,
          "y1": 250,
          "x2": 455,
          "y2": 158,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 495,
          "y": 222,
          "text_hi": "किऊल / अजय नदियाँ",
          "text_en": "Kiul / Ajay Rivers",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### जल संसाधन के प्रमुख आंकड़े (BSEB OMR कुंजी)\n- पृथ्वी के **71% भाग** पर जल होने के कारण इसे **\"नीला ग्रह\"** कहा जाता है। कुल जल का **96.5% महासागरों (खारा)** में और केवल **2.5% अलवणीय (मीठा जल)** है।\n- **प्राणियों के शरीर में जल की मात्रा:** लगभग **65%** (पौधों में 65–99%)।\n- **जल प्रदूषण (बिहार विशेष):** बिहार में अति-जल दोहन से **आर्सेनिक (Arsenic)** का संकेंद्रण बढ़ा है (पश्चिम बंगाल व बिहार के गंगा तटीय जिलों में), जबकि राजस्थान व महाराष्ट्र में **फ्लोराइड** बढ़ा है।\n\n### बिहार की तीन प्रमुख नदी घाटी परियोजनाएँ\n1. **सोन नदी घाटी परियोजना (1874 ई.):** यह **बिहार की सबसे प्राचीन** परियोजना है। डिहरी-ऑन-सोन व **इंद्रपुरी बैराज** से रोहतास, भोजपुर, बक्सर, औरंगाबाद, पटना व गया की सिंचाई होती है (इसी से यह क्षेत्र \"बिहार का धान का कटोरा\" बना)।\n2. **कोसी नदी घाटी परियोजना (1955–65):** मार्ग बदलने व भयंकर बाढ़ के कारण **कोसी को \"बिहार का शोक\"** कहते हैं। भारत-नेपाल सहयोग से **हनुमान नगर (नेपाल)** में बैराज व पूर्वी-पश्चिमी कोसी नहरें बनीं।\n3. **गंडक परियोजना:** भारत-नेपाल संयुक्त परियोजना; **वाल्मीकि नगर (भैंसालोटन)** में बैराज बनाकर उत्तर-पश्चिमी बिहार (चम्पारण, सारण, मुजफ्फरपुर, वैशाली) की सिंचाई होती है।",
    "concept_md_en": "### Key Water Resource Facts (BSEB OMR Keys)\n- Covered by **71% water**, Earth is called the **\"Blue Planet\"**. About **96.5%** is salty ocean water and only **2.5%** is freshwater.\n- **Water in living animal bodies:** approximately **65%**.\n- **Groundwater Contamination (Bihar Focus):** Over-extraction has increased **Arsenic** concentration in Bihar and West Bengal’s Gangetic districts, whereas **Fluoride** increased in Rajasthan and Maharashtra.\n\n### Bihar’s Three Major River Valley Projects\n1. **Sone Valley Project (1874):** Bihar’s **oldest canal project** (Dehri-on-Sone & **Indrapuri Barrage**), turning Rohtas, Bhojpur, Buxar, and Aurangabad into Bihar’s rice bowl.\n2. **Kosi Valley Project (1955–65):** Called the **\"Sorrow of Bihar\"** for shifting courses and floods; Indo-Nepal barrage at **Hanuman Nagar**.\n3. **Gandak Project:** Indo-Nepal project with barrage at **Valmiki Nagar**, irrigating Champaran, Saran, Muzaffarpur, and Vaishali.",
    "exam_tip_hi": "तीन सुपर-हिट बिहार-केंद्रित BSEB प्रश्न: (1) बिहार की सबसे प्राचीन नदी घाटी परियोजना = **सोन परियोजना (1874)**। (2) बिहार का शोक = **कोसी नदी**। (3) बिहार में अति-जल दोहन से किस तत्व का संकेंद्रण बढ़ा? = **आर्सेनिक (Arsenic)**।",
    "exam_tip_en": "Three super-hit Bihar MCQs: Oldest river project in Bihar = **Sone Project (1874)**; Sorrow of Bihar = **Kosi River**; Element rising in Bihar groundwater due to over-extraction = **Arsenic**.",
    "glossary_terms": [
      {
        "term_hi": "बहुउद्देश्यीय परियोजना",
        "term_en": "Multipurpose Project",
        "pronunciation_hi": "ब-हु-उद्-दे-शी-य प-रि-यो-ज-ना",
        "definition_hi": "नदी पर बाँध बनाकर एक साथ सिंचाई, जलविद्युत, बाढ़ नियंत्रण, पेयजल व मत्स्यपालन पूरा करने की योजना।",
        "definition_en": "River dam project serving irrigation, hydroelectricity, flood control, drinking water, and fisheries together."
      },
      {
        "term_hi": "इंद्रपुरी बैराज",
        "term_en": "Indrapuri Barrage",
        "pronunciation_hi": "इं-द्र-पु-री बै-राज",
        "definition_hi": "रोहतास जिले में सोन नदी पर निर्मित प्रमुख सिंचाई बैराज।",
        "definition_en": "Major irrigation barrage built across the Sone River in Rohtas district, Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "देश के बाँधों को \"आधुनिक भारत का मंदिर\" किसने कहा था?",
      "q_en": "Who called India’s dams the \"Temples of Modern India\"?",
      "answer_hi": "पंडित जवाहरलाल नेहरू ने।",
      "answer_en": "Pandit Jawaharlal Nehru."
    }
  },
  {
    "id": "sst3-sec4-forests-minerals",
    "order": 4,
    "heading_hi": "4. वन, वन्यजीव संरक्षण एवं बिहार के प्रमुख अभयारण्य व खनिज",
    "heading_en": "4. Forests, Wildlife Conservation & Bihar’s Sanctuaries and Minerals",
    "analogy_hi": "वन धरती के **फेफड़े** हैं! जैसे स्वस्थ शरीर के लिए दोनों फेफड़ों का मज़बूत होना ज़रूरी है, वैसे ही पर्यावरण संतुलन के लिए **33% वन क्षेत्र** आवश्यक है — लेकिन विभाजन (2000 में झारखंड अलग होने) के बाद बिहार में वन लगभग **7–8%** ही बचे हैं, इसलिए **जल-जीवन-हरियाली** व वृक्षारोपण हमारे लिए जीवन-मरण का प्रश्न है!",
    "analogy_en": "Forests are the Earth’s **lungs**! Ecological balance requires **33% forest cover**, yet after Jharkhand’s separation in 2000, Bihar has only **~7–8% forest area**, making sanctuaries like **Valmiki Tiger Reserve** and tree-planting drives vital for Bihar’s survival!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार के प्रमुख वन्यजीव अभयारण्य एवं खनिज केंद्र (SCERT बिहार)",
      "title_en": "Major Wildlife Sanctuaries & Mineral Centres of Bihar (SCERT Bihar)",
      "headers_hi": [
        "श्रेणी",
        "प्रमुख स्थल / खनिज",
        "बिहार का जिला",
        "बोर्ड परीक्षा की खास पहचान"
      ],
      "headers_en": [
        "Category",
        "Site / Mineral",
        "Bihar District",
        "Key BSEB Exam Identity"
      ],
      "rows": [
        {
          "cells_hi": [
            "बाघ अभयारण्य",
            "वाल्मीकि नगर टाइगर रिज़र्व",
            "पश्चिमी चम्पारण",
            "बिहार का एकमात्र राष्ट्रीय उद्यान व बाघ अभयारण्य"
          ],
          "cells_en": [
            "Tiger Reserve",
            "Valmiki Tiger Reserve",
            "West Champaran",
            "Bihar’s sole National Park & Tiger Reserve"
          ]
        },
        {
          "cells_hi": [
            "पक्षी विहार",
            "काँवर झील (Kawar Lake)",
            "बेगूसराय",
            "एशिया की प्रमुख गोखुर झील व रामसर आर्द्रभूमि (साइबेरियन पक्षी)"
          ],
          "cells_en": [
            "Bird Sanctuary",
            "Kawar Lake",
            "Begusarai",
            "Famous oxbow lake & Ramsar wetland for migratory birds"
          ]
        },
        {
          "cells_hi": [
            "अभयारण्य",
            "भीमबांध / गौतम बुद्ध / संजय गांधी",
            "मुंगेर / गया / पटना",
            "पटना का संजय गांधी जैविक उद्यान (गैंडा प्रजनन हेतु प्रसिद्ध)"
          ],
          "cells_en": [
            "Sanctuaries",
            "Bhimbandh / Gautam Buddha / Sanjay Gandhi",
            "Munger / Gaya / Patna",
            "Patna’s Sanjay Gandhi Biological Park (famous for rhino breeding)"
          ]
        },
        {
          "cells_hi": [
            "खनिज (अधात्विक)",
            "पाइराइट (गंधक स्रोत)",
            "रोहतास (अमझोर)",
            "भारत के 95% पाइराइट भंडार अकेले बिहार में!"
          ],
          "cells_en": [
            "Mineral (Non-metal)",
            "Pyrite (Sulphur source)",
            "Rohtas (Amjhore)",
            "Bihar holds ~95% of India’s Pyrite reserves!"
          ]
        },
        {
          "cells_hi": [
            "खनिज (सीमेंट)",
            "चूनापत्थर (Limestone)",
            "कैमूर व रोहतास",
            "डालमियानगर व बंजारी सीमेंट उद्योग का कच्चा माल"
          ],
          "cells_en": [
            "Mineral (Cement)",
            "Limestone",
            "Kaimur & Rohtas",
            "Key raw material for Dalmianagar & Banjari cement plants"
          ]
        },
        {
          "cells_hi": [
            "खनिज (अभ्रक/सोना)",
            "अभ्रक (Mica) एवं स्वर्ण अयस्क",
            "नवादा-गया-जमुई",
            "जमुई में सोना व क्वार्ट्ज़; नवादा-गया में अभ्रक"
          ],
          "cells_en": [
            "Mineral (Mica/Gold)",
            "Mica & Gold Ore",
            "Nawada-Gaya-Jamui",
            "Gold/quartz reserves in Jamui; Mica in Nawada-Gaya"
          ]
        }
      ]
    },
    "concept_md_hi": "### भारत में वन एवं वन्यजीव संरक्षण (BSEB हाई-यील्ड तथ्य)\n- **सर्वाधिक वन क्षेत्र वाला राज्य:** **मध्य प्रदेश** (प्रतिशत में मिज़ोरम/अरुणाचल)। **बिहार में वन विस्तार:** लगभग **7.1% से 7.8%** (SCERT पुस्तक के अनुसार 7% क्षेत्र में वन का विस्तार है)।\n- **भारत का राष्ट्रीय पक्षी:** **मोर (मयूर)**; राष्ट्रीय पशु: **बाघ** (प्रोजेक्ट टाइगर 1973)। **गिर राष्ट्रीय उद्यान (गुजरात)** एशियाई शेरों के लिए तथा **काजीरंगा (असम)** एक सींग वाले गैंडे के लिए प्रसिद्ध है।\n- **औषधीय पादप:** हिमालयी यव (चीड़ जैसा वृक्ष) से प्राप्त **टैक्सॉल (Taxol)** का उपयोग **कैंसर** के इलाज में तथा सिनकोना की छाल से प्राप्त **कुनैन (Quinine)** का उपयोग **मलेरिया** में होता है।\n- **चिपको आंदोलन (1970 का दशक):** उत्तराखंड के टिहरी गढ़वाल में **सुंदरलाल बहुगुणा** के नेतृत्व में पेड़ों से चिपककर वनों को बचाने का जन-आंदोलन।\n- **संविधान की धारा 21:** वन्यजीवों तथा प्राकृतिक संसाधनों के संरक्षण से जुड़ी (SCERT बिहार संदर्भ)। **रेड डेटा बुक** में संकटग्रस्त प्रजातियों की सूची रखी जाती है।",
    "concept_md_en": "### Forest & Wildlife Conservation in India (BSEB High-Yield)\n- **Largest forest area state:** **Madhya Pradesh**. **Bihar forest cover:** approximately **7%** (per SCERT Bihar text — far below the 33% ecological norm).\n- **National Bird:** **Peacock (Mayur)**; National Animal: **Tiger** (Project Tiger 1973). **Gir National Park (Gujarat)** protects Asiatic lions; **Kaziranga (Assam)** protects one-horned rhinos.\n- **Medicinal Plants:** **Taxol** (from Himalayan Yew) treats **Cancer**; **Quinine** (from Cinchona bark) treats **Malaria**.\n- **Chipko Movement (1970s):** Led by **Sunderlal Bahuguna** in Tehri Garhwal (Uttarakhand), villagers hugged trees to stop commercial logging.\n- **Red Data Book** records endangered species.",
    "exam_tip_hi": "चार पक्के BSEB OMR सवाल: (1) **टैक्सॉल** किस रोग में उपयोग होता है? → **कैंसर**। (2) **काँवर झील** किस जिले में है? → **बेगूसराय**। (3) **संजय गांधी जैविक उद्यान** कहाँ है? → **पटना**। (4) **पाइराइट** किस प्रकार का खनिज है? → **अधात्विक खनिज**।",
    "exam_tip_en": "Four sure-shot BSEB MCQs: **Taxol** treats → **Cancer**; **Kawar Lake** district → **Begusarai**; **Sanjay Gandhi Biological Park** → **Patna**; **Pyrite** mineral type → **Non-metallic**.",
    "glossary_terms": [
      {
        "term_hi": "टैक्सॉल (Taxol)",
        "term_en": "Taxol",
        "pronunciation_hi": "टैक-सॉल",
        "definition_hi": "हिमालयी यव वृक्ष की छाल व पत्तियों से प्राप्त रसायन जिसका उपयोग कैंसर के उपचार में होता है।",
        "definition_en": "Chemical compound extracted from the Himalayan Yew used in treating cancer."
      },
      {
        "term_hi": "काँवर झील",
        "term_en": "Kawar Lake",
        "pronunciation_hi": "काँ-वर झील",
        "definition_hi": "बिहार के बेगूसराय जिले में स्थित प्रसिद्ध गोखुर झील व प्रवासी पक्षी विहार।",
        "definition_en": "Famous oxbow lake and migratory bird sanctuary in Begusarai district, Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार के किस जिले में काँवर झील पक्षी विहार स्थित है?",
      "q_en": "In which district of Bihar is Kawar Lake Bird Sanctuary located?",
      "answer_hi": "बेगूसराय जिले में।",
      "answer_en": "In Begusarai district."
    }
  },
  {
    "id": "sst3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार भूगोल (*भारत : संसाधन एवं उपयोग*) की इकाई-1 (संसाधन, भूमि-मृदा, जल, वन्यजीव) और बिहार भूगोल के सभी पाठ्यांत अभ्यासों के प्रामाणिक उत्तर यहाँ संकलित हैं!",
    "analogy_en": "Authentic solutions to every textbook back-exercise from SCERT Bihar Geography (*Bharat: Sansadhan evam Upyog*) Unit 1 & Bihar Geography are consolidated right here!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT भूगोल इकाई-1 व बिहार — वस्तुनिष्ठ अभ्यास मास्टर कुंजी",
      "title_en": "SCERT Geography Unit 1 & Bihar — Objective Exercise Master Key",
      "headers_hi": [
        "अभ्यास क्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ex. No.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रश्न 1",
            "कोयला किस प्रकार का संसाधन है?",
            "अनवीकरणीय संसाधन (Non-renewable)"
          ],
          "cells_en": [
            "Q1",
            "What type of resource is coal?",
            "Non-renewable resource"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 2",
            "सौर ऊर्जा निम्नलिखित में से कौन-सा संसाधन है?",
            "पुनःपूर्ति योग्य / नवीकरणीय (Replenishable)"
          ],
          "cells_en": [
            "Q2",
            "Solar energy is which type of resource?",
            "Replenishable / Renewable"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 3",
            "तटरेखा से कितने किमी क्षेत्र सीमा अपवर्जक आर्थिक क्षेत्र कहलाते हैं?",
            "200 नॉटिकल मील (लगभग 200 NM)"
          ],
          "cells_en": [
            "Q3",
            "Up to what coastal limit is the EEZ defined?",
            "200 nautical miles"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 4",
            "पंजाब में भूमि निम्नीकरण का मुख्य कारण है —",
            "अधिक सिंचाई (Over-irrigation)"
          ],
          "cells_en": [
            "Q4",
            "Main cause of land degradation in Punjab —",
            "Over-irrigation"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 5",
            "सोपानी कृषि किस राज्य में प्रचलित है?",
            "उत्तराखंड (Uttarakhand)"
          ],
          "cells_en": [
            "Q5",
            "In which state is terrace farming practiced?",
            "Uttarakhand"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 6",
            "काली मृदा का दूसरा नाम क्या है?",
            "रेगुर मृदा (Regur Soil)"
          ],
          "cells_en": [
            "Q6",
            "What is another name for Black Soil?",
            "Regur Soil"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 7",
            "बृहद क्षेत्र में जल की उपस्थिति के कारण पृथ्वी को कहते हैं —",
            "नीला ग्रह (Blue Planet)"
          ],
          "cells_en": [
            "Q7",
            "Due to vast water presence, Earth is called —",
            "Blue Planet"
          ]
        },
        {
          "cells_hi": [
            "प्रश्न 8",
            "बिहार में कितने प्रतिशत भौगोलिक क्षेत्र में वन का फैलाव है?",
            "लगभग 7% (7.1%–7.8%)"
          ],
          "cells_en": [
            "Q8",
            "What % of Bihar’s area has forest cover?",
            "About 7% (7.1%–7.8%)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु एवं दीर्घ उत्तरीय समाधान\n1. **संसाधन को परिभाषित कीजिए।**\n   मानवीय आवश्यकताओं को पूरा करने वाले सभी जैविक एवं अजैविक पदार्थ, जिन्हें तकनीक द्वारा उपयोगी बनाया जाता है, **संसाधन** कहलाते हैं (जिम्मरमैन — \"संसाधन होते नहीं, बनते हैं\")।\n2. **खादर और बांगर मिट्टी में क्या अंतर है?**\n   नदियों द्वारा हर वर्ष बाढ़ में लाई गई **नई जलोढ़ मिट्टी को खादर** कहते हैं (अत्यधिक उपजाऊ, महीन कण), जबकि बाढ़ से ऊँचे क्षेत्रों की **पुरानी जलोढ़ मिट्टी को बांगर** कहते हैं (कंकड़ युक्त, अपेक्षाकृत कम उपजाऊ)।\n3. **फसल चक्रण मृदा संरक्षण में किस प्रकार सहायक है?**\n   एक ही खेत में लगातार एक फसल उगाने से मिट्टी के पोषक तत्व घट जाते हैं। गेहूँ-धान के बीच **दलहन (चना, मसूर, अरहर)** उगाने से जड़ों के राइजोबियम जीवाणु वायुमंडलीय नाइट्रोजन को मिट्टी में स्थिर कर उर्वरता लौटाते हैं।\n4. **जल संकट क्या है? बिहार में जल संरक्षण के उपाय बताएँ।**\n   उपलब्ध मीठे जल की तुलना में जनसंख्या व सिंचाई की माँग अधिक हो जाना जल संकट है। उपाय: छत वर्षा जल संचयन, आहर-पइन (दक्षिण बिहार की पारंपरिक जल प्रणाली) का जीर्णोद्धार, टपक (ड्रिप) सिंचाई व पोखर संरक्षण।\n\n### SCERT दीर्घ उत्तरीय (5-अंक) मुख्य बिंदु — वन एवं वन्यजीवों के ह्रास के 4 कारण व संरक्षण\n- **ह्रास के कारण:** (1) कृषि व शहरीकरण हेतु वनों की कटाई, (2) बड़ी बाँध व खनन परियोजनाएँ, (3) अवैध शिकार व तस्करी, (4) जलवायु परिवर्तन व दावानल।\n- **संरक्षण के उपाय:** राष्ट्रीय उद्यानों (वाल्मीकि टाइगर रिज़र्व) की सुरक्षा, सामाजिक वानिकी, चिपको जैसी जन-भागीदारी तथा वन्यजीव संरक्षण अधिनियम 1972 का कठोर पालन।",
    "concept_md_en": "### SCERT Bihar Exercises — Short & Long Solutions\n1. **Define Resource.**\n   Any biotic or abiotic substance transformed by human technology to satisfy needs is a **resource** (Zimmermann: \"Resources are not, they become\").\n2. **Distinguish between Khadar and Bangar soil.**\n   **Khadar** is fine, highly fertile **new alluvial soil** renewed annually by floods; **Bangar** is **old alluvial soil** on higher terraces with kankar nodules.\n3. **How does crop rotation help conserve soil?**\n   Alternating cereals with **legumes/pulses** replenishes soil nitrogen naturally through root-nodule Rhizobium bacteria.\n4. **What is Water Scarcity? Suggest Bihar solutions.**\n   Mismatch between freshwater supply and demand. Solutions: rooftop rainwater harvesting, reviving Bihar’s traditional **Ahar-Pyne** channels, drip irrigation, and pond restoration.\n\n### SCERT Long Answer (5 Marks) — Causes of Deforestation & Conservation\n- **Causes:** Agricultural/urban expansion, mining & mega-dams, poaching, forest fires.\n- **Conservation:** Protecting sanctuaries (Valmiki Tiger Reserve), social forestry, community drives like Chipko, and strict Wildlife Protection Act (1972).",
    "exam_tip_hi": "दक्षिण बिहार की पारंपरिक जल संरक्षण प्रणाली **\"आहर-पइन\" (Ahar-Pyne)** का उल्लेख जल संरक्षण के उत्तर में अवश्य करें — यह बिहार के परीक्षकों को बेहद पसंद आता है!",
    "exam_tip_en": "Mentioning South Bihar’s traditional **\"Ahar-Pyne\"** water-harvesting system earns instant praise from BSEB examiners!",
    "glossary_terms": [
      {
        "term_hi": "आहर-पइन प्रणाली",
        "term_en": "Ahar-Pyne System",
        "pronunciation_hi": "आ-हर प-इन प्र-णा-ली",
        "definition_hi": "दक्षिण बिहार (गया, नवादा, नालंदा, औरंगाबाद) की पारंपरिक वर्षा जल संचयन एवं सिंचाई व्यवस्था।",
        "definition_en": "Traditional rainwater harvesting and floodwater irrigation network of South Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "दलहन फसलें (चना, मसूर, अरहर) मिट्टी में किस पोषक तत्व की पूर्ति करती हैं?",
      "q_en": "Which key nutrient do pulse crops naturally replenish in soil?",
      "answer_hi": "नाइट्रोजन (जड़ों के राइजोबियम जीवाणुओं द्वारा)।",
      "answer_en": "Nitrogen (through Rhizobium bacteria in root nodules)."
    }
  },
  {
    "id": "sst3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड भूगोल के 50% से अधिक सवाल इसी अध्याय (संसाधन, मृदा, जल, वन्यजीव व बिहार) से आते हैं — नीचे 2018–2025 के सबसे ज़्यादा दोहराए गए बोर्ड प्रश्नों का पूरा संग्रह है!",
    "analogy_en": "Over half of BSEB Geography questions draw from Resources, Soils, Water, Wildlife & Bihar — study this authentic 2018–2025 PYQ master bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 भूगोल PYQ मास्टर बैंक (2018–2025) — संसाधन एवं बिहार",
      "title_en": "BSEB Class 10 Geography PYQ Master Bank (2018–2025) — Resources & Bihar",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "1M OMR",
            "काली मृदा किस फसल के लिए सर्वाधिक उपयुक्त है?",
            "कपास (दूसरा नाम: रेगुर मृदा)"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "1M OMR",
            "Black soil is best suited for which crop?",
            "Cotton (also called Regur soil)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "1M OMR",
            "बिहार का शोक किस नदी को कहा जाता है?",
            "कोसी नदी को"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "1M OMR",
            "Which river is called the Sorrow of Bihar?",
            "Kosi River"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2023",
            "1M OMR",
            "देश के बाँधों को \"भारत का मंदिर\" किसने कहा था?",
            "पंडित जवाहरलाल नेहरू ने"
          ],
          "cells_en": [
            "2019, 2021, 2023",
            "1M OMR",
            "Who called dams \"Temples of India\"?",
            "Pandit Jawaharlal Nehru"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "1M OMR",
            "बिहार में अति-जल दोहन से किस तत्व का संकेंद्रण बढ़ा है?",
            "आर्सेनिक (Arsenic)"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "1M OMR",
            "Which element increased in Bihar due to over-extraction?",
            "Arsenic"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "2M लघु",
            "चिपको आंदोलन क्या था? इसके प्रणेता कौन थे?",
            "1970 के दशक में उत्तराखंड में सुंदरलाल बहुगुणा के नेतृत्व में पेड़ों से चिपककर वन कटाई रोकने का जन-आंदोलन।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "2M Short",
            "What was Chipko Movement & who led it?",
            "1970s Uttarakhand movement led by Sunderlal Bahuguna hugging trees to stop logging."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "4M/5M दीर्घ",
            "बहुउद्देश्यीय परियोजना से आप क्या समझते हैं? बिहार की 3 परियोजनाएँ लिखें।",
            "परिभाषा + लाभ + (1) सोन (1874), (2) कोसी (हनुमान नगर), (3) गंडक (वाल्मीकि नगर)।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "4M/5M Long",
            "Explain Multipurpose Projects & 3 Bihar projects.",
            "Definition + benefits + Sone (1874), Kosi (Hanuman Nagar), Gandak (Valmiki Nagar)."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB भूगोल उत्तर-लेखन के स्वर्णिम नियम\n1. **तुलना व उदाहरण अनिवार्य:** जब भी **संसाधन वर्गीकरण** या **मृदा प्रकार** पूछें, हर प्रकार के साथ **कम-से-कम 2 उदाहरण और 1 राज्य (विशेषकर बिहार)** ज़रूर लिखें।\n2. **अतिरिक्त सुपर-हिट 2-अंकीय PYQ:**\n   - **समोच्च जुताई (Contour Ploughing) क्या है? (BSEB 2021, 2023):** पहाड़ी ढालों के समानांतर जुताई करने से वर्षा जल का बहाव धीमा पड़ता है और उपजाऊ मिट्टी का कटाव रुकता है।\n   - **बिहार में वन संपदा के ह्रास के दो कारण (BSEB 2022, 2024):** (i) सन् 2000 में वन-समृद्ध झारखंड राज्य का बिहार से पृथक होना, (ii) बढ़ती जनसंख्या हेतु कृषि भूमि व आवास का विस्तार।",
    "concept_md_en": "### Golden Rules for BSEB Geography Answers\n1. **Always Pair Definitions with Examples & States:** Include at least 2 examples and 1 state (highlighting Bihar) in every soil or resource answer.\n2. **Extra High-Yield 2-Mark PYQs:**\n   - **What is Contour Ploughing? (BSEB 2021, 2023):** Ploughing along contour lines slows water runoff down hill slopes and prevents topsoil erosion.\n   - **Two reasons for low forest cover in Bihar (BSEB 2022, 2024):** (i) Separation of forest-rich Jharkhand in 2000, (ii) Expanding cultivation and settlements due to high population density.",
    "exam_tip_hi": "भूगोल के 4/5-अंकीय उत्तर में बिहार के जिलों का सही नाम (जैसे **बेगूसराय = काँवर झील, प. चम्पारण = वाल्मीकि नगर, रोहतास = पाइराइट व सोन बैराज**) लिखने से उत्तर तुरंत टॉपर स्तर का बन जाता है!",
    "exam_tip_en": "Naming exact Bihar districts (**Begusarai = Kawar Lake, W. Champaran = Valmiki Nagar, Rohtas = Pyrite & Sone Barrage**) elevates any 5-mark Geography answer to topper level!",
    "glossary_terms": [
      {
        "term_hi": "समोच्च जुताई",
        "term_en": "Contour Ploughing",
        "pronunciation_hi": "स-मोच्-च जु-ता-ई",
        "definition_hi": "ढाल वाली भूमि पर समान ऊँचाई की रेखाओं के साथ जुताई कर मिट्टी का कटाव रोकने की विधि।",
        "definition_en": "Ploughing parallel to elevation contours on slopes to slow runoff and check soil erosion."
      }
    ],
    "quick_check": {
      "q_hi": "प्रथम पृथ्वी सम्मेलन किस वर्ष और किस शहर में आयोजित हुआ था?",
      "q_en": "In which year and city was the First Earth Summit held?",
      "answer_hi": "जून 1992 में रियो डी जेनेरो (ब्राज़ील) में।",
      "answer_en": "In June 1992 at Rio de Janeiro (Brazil)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "जिम्मरमैन",
      "fact_hi": "प्रसिद्ध भूगोल कथन — \"संसाधन होते नहीं, बनते हैं।\"",
      "fact_en": "Famous quote — \"Resources are not, they become.\""
    },
    {
      "tag": "1992 रियो",
      "fact_hi": "प्रथम पृथ्वी सम्मेलन (रियो डी जेनेरो, ब्राज़ील) — एजेंडा 21 स्वीकृत।",
      "fact_en": "First Earth Summit (Rio de Janeiro, Brazil) — Agenda 21 adopted."
    },
    {
      "tag": "1997 क्योटो",
      "fact_hi": "क्योटो सम्मेलन (जापान) — ग्लोबल वार्मिंग (ग्रीनहाउस गैस) नियंत्रण हेतु।",
      "fact_en": "Kyoto Protocol (Japan) — reducing global greenhouse gas emissions."
    },
    {
      "tag": "1874 सोन",
      "fact_hi": "सोन नदी घाटी परियोजना (इंद्रपुरी बैराज) — बिहार की सबसे पुरानी परियोजना।",
      "fact_en": "Sone River Valley Project (Indrapuri Barrage) — Bihar’s oldest canal project."
    },
    {
      "tag": "कोसी / गंडक",
      "fact_hi": "कोसी = \"बिहार का शोक\" (हनुमान नगर); गंडक = वाल्मीकि नगर बैराज।",
      "fact_en": "Kosi = \"Sorrow of Bihar\" (Hanuman Nagar); Gandak = Valmiki Nagar barrage."
    },
    {
      "tag": "बिहार वन ~7%",
      "fact_hi": "बिहार में लगभग 7% क्षेत्र में वन; वाल्मीकि टाइगर रिज़र्व (प. चम्पारण) एकमात्र राष्ट्रीय उद्यान।",
      "fact_en": "Bihar forest cover ~7%; Valmiki Tiger Reserve (W. Champaran) is its sole National Park."
    },
    {
      "tag": "रोहतास पाइराइट",
      "fact_hi": "देश का लगभग 95% पाइराइट (अधात्विक खनिज) बिहार के रोहतास (अमझोर) में।",
      "fact_en": "Nearly 95% of India’s Pyrite (non-metallic mineral) lies in Rohtas (Amjhore), Bihar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "खादर और बांगर की परिभाषा उलट देना।",
      "mistake_en": "Reversing definitions of Khadar and Bangar soils.",
      "fix_hi": "याद रखें: \"खा\" से खाद जैसा नया व उपजाऊ = खादर (नई जलोढ़); \"बा\" से बासी/पुरानी = बांगर (पुरानी जलोढ़)!",
      "fix_en": "Khadar = fresh/fertile new alluvium; Bangar = older terrace alluvium with kankar."
    },
    {
      "mistake_hi": "बिहार में जल दोहन से बढ़ने वाले तत्व में आर्सेनिक की जगह फ्लोराइड चुन लेना।",
      "mistake_en": "Picking Fluoride instead of Arsenic for Bihar’s groundwater contamination.",
      "fix_hi": "बिहार व पश्चिम बंगाल = आर्सेनिक; राजस्थान व महाराष्ट्र = फ्लोराइड।",
      "fix_en": "Bihar & West Bengal = Arsenic; Rajasthan & Maharashtra = Fluoride."
    },
    {
      "mistake_hi": "काँवर झील को पटना या दरभंगा जिले में बता देना।",
      "mistake_en": "Placing Kawar Lake in Patna or Darbhanga.",
      "fix_hi": "काँवर झील पक्षी विहार = बेगूसराय जिला; संजय गांधी जैविक उद्यान = पटना।",
      "fix_en": "Kawar Lake Bird Sanctuary = Begusarai; Sanjay Gandhi Biological Park = Patna."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संसाधन वर्गीकरण, रियो सम्मेलन (1992) व सतत विकास",
      "topic_en": "Resources, Rio Summit (1992) & Sustainable Development",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "जलोढ़ (खादर-बांगर), काली (रेगुर) व सोपानी कृषि",
      "topic_en": "Alluvial (Khadar-Bangar), Regur Soil & Terrace Farming",
      "years": [
        "2018",
        "2020",
        "2022",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बहुउद्देश्यीय परियोजनाएँ — सोन, कोसी व गंडक (बिहार)",
      "topic_en": "Multipurpose River Projects — Sone, Kosi & Gandak",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "वन्यजीव संरक्षण, चिपको आंदोलन, काँवर झील व टैक्सॉल",
      "topic_en": "Wildlife, Chipko, Kawar Lake & Taxol",
      "years": [
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    }
  ]
}$json$::jsonb,
  $json${"hindi_reviewed":true,"english_reviewed":true,"visuals_count":6,"analogy_count":6,"bseb_pyq_mapped":true,"syllabus_year":"2026-27"}$json$::jsonb,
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
  'bseb-10-sst-ch3',
  3,
  'विद्यार्थी संसाधनों का वर्गीकरण व सतत विकास समझेंगे, भारत व बिहार की मिट्टियों में अंतर करेंगे, बिहार की नदी घाटी परियोजनाएँ मानचित्र पर दिखा सकेंगे तथा वन्यजीव संरक्षण के उपाय बताएँगे।',
  'Students will classify resources and sustainable development, distinguish Indian & Bihar soils, locate Bihar river projects, and explain wildlife conservation.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "संसाधन, जिम्मरमैन कथन व रियो सम्मेलन (1992)",
    "phase_en": "Resources, Zimmermann & Rio Summit (1992)",
    "teacher_action_hi": "कक्षा में चॉक, धूप, कोयला व पानी के उदाहरण से नवीकरणीय बनाम अनवीकरणीय और गांधीजी के संरक्षण विचार समझाएँ।",
    "teacher_action_en": "Use chalk, sunlight, coal, and water to contrast renewable vs non-renewable resources and Gandhi’s conservation quote.",
    "student_check_hi": "पूछें: सौर ऊर्जा और कोयला किस श्रेणी के संसाधन हैं तथा प्रथम पृथ्वी सम्मेलन कहाँ हुआ?",
    "student_check_en": "Ask: Classify solar energy vs coal, and name the city of the 1992 Earth Summit."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मृदा संसाधन (खादर-बांगर, रेगुर) व बिहार की नदियाँ",
    "phase_en": "Soils (Khadar-Bangar, Regur) & Bihar Rivers",
    "teacher_action_hi": "बोर्ड पर बिहार की गंगा नदी खींचकर उत्तर में गंडक-कोसी और दक्षिण में सोन-पुनपुन दिखाएँ तथा खादर-बांगर का अंतर स्पष्ट करें।",
    "teacher_action_en": "Sketch Bihar’s Ganga with northern (Gandak, Kosi) and southern (Sone, Punpun) tributaries and contrast Khadar vs Bangar.",
    "student_check_hi": "पूछें: बिहार की सबसे प्राचीन नदी परियोजना और बिहार का शोक कौन-सी नदी है?",
    "student_check_en": "Ask: Name Bihar’s oldest river project and the river called Sorrow of Bihar."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वन, वन्यजीव अभयारण्य व बिहार के खनिज",
    "phase_en": "Forests, Wildlife Sanctuaries & Bihar Minerals",
    "teacher_action_hi": "वाल्मीकि नगर (प. चम्पारण), काँवर झील (बेगूसराय), रोहतास पाइराइट व टैक्सॉल के उपयोग को चार्ट द्वारा दोहराएँ।",
    "teacher_action_en": "Review Valmiki Nagar, Kawar Lake, Rohtas Pyrite, and Taxol on a district-wise chart.",
    "student_check_hi": "छात्रों से बिहार के 3 अभयारण्यों के नाम और जिले पूछें।",
    "student_check_en": "Ask students to name 3 Bihar sanctuaries with their districts."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "संसाधन व मृदा के सूत्र",
    "heading_en": "Resource & Soil Keys",
    "points_hi": [
      "जिम्मरमैन = \"संसाधन होते नहीं, बनते हैं\" | रियो 1992 = एजेंडा 21",
      "खादर = नई जलोढ़ (उपजाऊ) | बांगर = पुरानी जलोढ़ | काली = रेगुर (कपास)",
      "सोपानी कृषि = उत्तराखंड | पंजाब भूमि निम्नीकरण = अधिक सिंचाई"
    ],
    "points_en": [
      "Zimmermann = \"Resources are not, they become\" | Rio 1992 = Agenda 21",
      "Khadar = new alluvial | Bangar = old alluvial | Black = Regur (cotton)",
      "Terrace farming = Uttarakhand | Punjab degradation = over-irrigation"
    ]
  },
  {
    "heading_hi": "बिहार भूगोल विशेष बॉक्स",
    "heading_en": "Bihar Geography Special Box",
    "points_hi": [
      "सोन परियोजना (1874, इंद्रपुरी) | कोसी (बिहार का शोक) | गंडक (वाल्मीकि नगर)",
      "वाल्मीकि टाइगर रिज़र्व (प. चम्पारण) | काँवर झील (बेगूसराय) | संजय गांधी उद्यान (पटना)",
      "रोहतास (अमझोर) = 95% पाइराइट | बिहार वन = लगभग 7% | जल प्रदूषण = आर्सेनिक"
    ],
    "points_en": [
      "Sone (1874, Indrapuri) | Kosi (Sorrow of Bihar) | Gandak (Valmiki Nagar)",
      "Valmiki Tiger Reserve (W. Champaran) | Kawar Lake (Begusarai) | Patna Zoo",
      "Rohtas = 95% Pyrite | Bihar forests ~7% | Groundwater concern = Arsenic"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "बिहार जिला-संसाधन मिलान खेल",
    "title_en": "Bihar District-Resource Match Game",
    "materials_hi": "5 जिले (बेगूसराय, प. चम्पारण, रोहतास, पटना, मुंगेर) की पर्चियाँ",
    "materials_en": "5 slips with Bihar districts (Begusarai, W. Champaran, Rohtas, Patna, Munger)",
    "steps_hi": "प्रत्येक समूह एक जिला पर्ची उठाए और उस जिले का प्रमुख अभयारण्य, परियोजना या खनिज बताए।",
    "steps_en": "Each group draws a district slip and names its key sanctuary, river project, or mineral."
  },
  {
    "title_hi": "मिट्टी पहचान प्रयोग",
    "title_en": "Local Soil Observation Drill",
    "materials_hi": "विद्यालय प्रांगण की मिट्टी व बालू का छोटा नमूना",
    "materials_en": "Small samples of local schoolyard soil and river sand",
    "steps_hi": "छात्र मिट्टी के कण व नमी देखकर जलोढ़ (खादर/बांगर) व बलुई मिट्टी के गुणों की तुलना करें।",
    "steps_en": "Students inspect texture and moisture retention to compare alluvial (Khadar/Bangar) and sandy soils."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "खादर-बांगर और नवीकरणीय-अनवीकरणीय संसाधनों में 2-2 अंतर लिखें।",
    "task_en": "Write 2 differences each between Khadar-Bangar and Renewable-Non-renewable resources."
  },
  {
    "level": "BOARD",
    "task_hi": "बिहार की तीन प्रमुख नदी घाटी परियोजनाओं (सोन, कोसी, गंडक) पर संक्षिप्त टिप्पणी लिखें।",
    "task_en": "Write short notes on Bihar’s three river projects: Sone, Kosi, and Gandak."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार में वन क्षेत्र केवल 7% क्यों है? इसे बढ़ाने के 4 व्यावहारिक उपाय सुझाएँ।",
    "task_en": "Why is Bihar’s forest cover only ~7%? Suggest 4 practical measures to expand it."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र पाइराइट को धात्विक खनिज (लोहा जैसा) समझ लेते हैं।",
    "misconception_en": "Students mistake Pyrite for a metallic mineral.",
    "correction_hi": "SCERT बिहार के अनुसार पाइराइट गंधक (गंधकाम्ल) का प्रमुख स्रोत है और यह \"अधात्विक खनिज\" है।",
    "correction_en": "Per SCERT Bihar, Pyrite is a sulphur source classified as a \"Non-metallic mineral\"."
  },
  {
    "misconception_hi": "छात्र बिहार की सबसे पुरानी परियोजना कोसी को लिख देते हैं।",
    "misconception_en": "Students write Kosi as Bihar’s oldest river project.",
    "correction_hi": "सोन नदी घाटी परियोजना (1874) बिहार की सबसे प्राचीन परियोजना है, जबकि कोसी 1955 के बाद बनी।",
    "correction_en": "Sone Project (1874) is Bihar’s oldest river project; Kosi came after 1955."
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
    '10000014-0003-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Khadar vs Bangar', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'खादर और बांगर जलोढ़ मिट्टी में क्या मुख्य अंतर है?',
    'What is the key difference between Khadar and Bangar alluvial soils?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जलोढ़ मृदा के दो रूपों — \"खादर\" और \"बांगर\" में क्या अंतर है?",
  "front_en": "How do \"Khadar\" and \"Bangar\" alluvial soils differ?",
  "back_hi": "खादर प्रतिवर्ष बाढ़ से जमा होने वाली नई, महीन और अत्यधिक उपजाऊ जलोढ़ मिट्टी है। बांगर ऊँचे क्षेत्रों की पुरानी कंकड़युक्त जलोढ़ मिट्टी है।",
  "back_en": "Khadar is newly deposited, fine, highly fertile flood-plain alluvium. Bangar is older, coarser terrace alluvium containing lime nodules (kankar).",
  "pronunciation_hi": "खा-दर ब-नाम बां-गर",
  "mnemonic_hi": "खादर = खाद जैसी नई उपजाऊ मिट्टी | बांगर = बासी/पुरानी मिट्टी!",
  "mnemonic_en": "Khadar = fresh fertile flood silt | Bangar = older upland terrace!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Taxol & Valmiki', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'टैक्सॉल क्या है और वाल्मीकि टाइगर रिज़र्व बिहार के किस जिले में है?',
    'What is Taxol and in which Bihar district is Valmiki Tiger Reserve located?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"टैक्सॉल\" का उपयोग किस रोग में होता है और बिहार का एकमात्र राष्ट्रीय उद्यान कहाँ है?",
  "front_en": "Which disease is treated with \"Taxol\" and where is Bihar’s sole National Park?",
  "back_hi": "टैक्सॉल (हिमालयी यव वृक्ष से प्राप्त) कैंसर के उपचार में प्रयुक्त होता है। वाल्मीकि नगर टाइगर रिज़र्व बिहार के पश्चिमी चम्पारण जिले में स्थित है।",
  "back_en": "Taxol (from Himalayan Yew) is used to treat Cancer. Valmiki Tiger Reserve, Bihar’s only National Park, lies in West Champaran district.",
  "pronunciation_hi": "टैक-सॉल ए-वं वाल्-मी-कि न-गर",
  "mnemonic_hi": "टैक्सॉल = कैंसर | कुनैन = मलेरिया | वाल्मीकि नगर = प. चम्पारण!",
  "mnemonic_en": "Taxol = Cancer | Quinine = Malaria | Valmiki Nagar = West Champaran!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Bihar Places Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'बिहार के प्रमुख स्थलों व संसाधनों को उनके सही जिले से मिलाएँ:',
    'Match Bihar’s famous sites and resources with their exact districts:',
    NULL, NULL,
    'काँवर झील बेगूसराय में, पाइराइट रोहतास में, वाल्मीकि नगर प. चम्पारण में और संजय गांधी उद्यान पटना में है।', 'Link Kawar Lake to Begusarai, Pyrite to Rohtas, Valmiki Nagar to W. Champaran, and Sanjay Gandhi Park to Patna.',
    'काँवर झील = बेगूसराय, वाल्मीकि टाइगर रिज़र्व = पश्चिमी चम्पारण, पाइराइट (अमझोर) = रोहतास, संजय गांधी जैविक उद्यान = पटना।', 'Kawar Lake = Begusarai, Valmiki Tiger Reserve = West Champaran, Pyrite (Amjhore) = Rohtas, Sanjay Gandhi Biological Park = Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "संसाधन / अभयारण्य को बिहार के सही जिले से मिलाएँ",
  "instruction_en": "Match each Bihar sanctuary or resource with its district",
  "pairs": [
    {
      "id": "b1",
      "left_hi": "काँवर झील पक्षी विहार",
      "left_en": "Kawar Lake Bird Sanctuary",
      "right_hi": "बेगूसराय",
      "right_en": "Begusarai"
    },
    {
      "id": "b2",
      "left_hi": "वाल्मीकि टाइगर रिज़र्व",
      "left_en": "Valmiki Tiger Reserve",
      "right_hi": "पश्चिमी चम्पारण",
      "right_en": "West Champaran"
    },
    {
      "id": "b3",
      "left_hi": "पाइराइट (अमझोर) व इंद्रपुरी बैराज",
      "left_en": "Pyrite (Amjhore) & Indrapuri",
      "right_hi": "रोहतास",
      "right_en": "Rohtas"
    },
    {
      "id": "b4",
      "left_hi": "संजय गांधी जैविक उद्यान",
      "left_en": "Sanjay Gandhi Biological Park",
      "right_hi": "पटना",
      "right_en": "Patna"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Zimmermann Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'संसाधन से संबंधित जिम्मरमैन का प्रसिद्ध कथन सही क्रम में जोड़ें:',
    'Arrange the tokens to form Zimmermann’s famous geographical statement:',
    NULL, NULL,
    'भूगोलवेत्ता जिम्मरमैन ने संसाधन निर्माण में मानवीय तकनीक की भूमिका बताई थी।', 'Geographer Zimmermann highlighted how human effort turns nature into resources.',
    'जिम्मरमैन के अनुसार संसाधन होते नहीं बल्कि मानवीय प्रयास से बनते हैं।', 'According to Zimmermann, resources are not naturally ready, they become resources through human use.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जिम्मरमैन के प्रसिद्ध कथन को सही क्रम में जोड़ें",
  "prompt_en": "Assemble Zimmermann’s famous statement in exact order",
  "grammar_formula": "भूगोलवेत्ता + कथन",
  "tokens": [
    "जिम्मरमैन के अनुसार",
    "संसाधन",
    "होते नहीं",
    "बनते हैं"
  ],
  "distractors": [
    "गांधीजी के अनुसार",
    "नष्ट होते",
    "अनवीकरणीय"
  ],
  "correct_sentence": "जिम्मरमैन के अनुसार संसाधन होते नहीं बनते हैं",
  "pronunciation_hi": "जिम-मर-मैन के अ-नु-सार सं-सा-धन हो-ते न-हीं ब-न-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Dams Temple Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'बाँधों के संबंध में पंडित जवाहरलाल नेहरू का प्रसिद्ध कथन क्रम में बनाएँ:',
    'Arrange the tokens to form Pandit Jawaharlal Nehru’s famous statement on dams:',
    NULL, NULL,
    'नेहरूजी ने बहुउद्देश्यीय परियोजनाओं को राष्ट्र निर्माण का प्रतीक बताया था।', 'Nehru called multipurpose river projects symbols of modern nation-building.',
    'पंडित जवाहरलाल नेहरू ने देश के बाँधों को आधुनिक भारत का मंदिर कहा।', 'Pandit Jawaharlal Nehru called India’s dams the Temples of Modern India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बाँधों पर पं. नेहरू का प्रसिद्ध वाक्य क्रम में सजाएँ",
  "prompt_en": "Order the tokens to complete Pt. Nehru’s statement on dams",
  "grammar_formula": "नेता + विषय + उपमा + क्रिया",
  "tokens": [
    "पंडित नेहरू ने",
    "देश के बाँधों को",
    "आधुनिक भारत का मंदिर",
    "कहा"
  ],
  "distractors": [
    "मेधा पाटकर ने",
    "नीला ग्रह",
    "विरोध किया"
  ],
  "correct_sentence": "पंडित नेहरू ने देश के बाँधों को आधुनिक भारत का मंदिर कहा",
  "pronunciation_hi": "पं-डित ने-ह-रू ने देश के बाँ-धों को आ-धु-निक भा-रत का मं-दिर क-हा"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Soil Conservation Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'एक पहाड़ी ढाल वाले गाँव (जैसे उत्तराखंड) में वर्षा से मिट्टी बहने से रोकने का सबसे वैज्ञानिक तरीका चुनें:',
    'Choose the most scientific method to stop soil erosion on steep hill slopes (like Uttarakhand):',
    NULL, NULL,
    'सीढ़ीनुमा खेत बनाकर पानी के वेग को धीमा करने की विधि याद करें।', 'Recall the method of cutting step-like fields across slopes to slow rainwater flow.',
    'पहाड़ी ढालों पर सोपानी कृषि (सीढ़ीदार खेती) और समोच्च जुताई वर्षा जल के बहाव को धीमा कर मृदा अपरदन को सबसे प्रभावी ढंग से रोकती है।', 'Terrace farming (Sopani Krishi) and contour ploughing slow slope runoff and are the most effective way to stop hillside soil erosion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "मृदा संरक्षण क्षेत्र सर्वेक्षण — पर्वतीय ढाल",
  "scene_title_en": "Soil Conservation Field Survey — Mountain Slope",
  "prompt_hi": "तीव्र पहाड़ी ढाल पर हर मानसून में उपजाऊ ऊपरी मिट्टी बह जाती है। मृदा अपरदन रोकने हेतु सर्वोत्तम कृषि पद्धति चुनें:",
  "prompt_en": "Every monsoon washes away fertile topsoil on a steep mountain slope. Select the best soil conservation method:",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "क्षेत्र के अनुसार मृदा संरक्षण पद्धति",
    "title_en": "Region-Wise Soil Conservation Methods",
    "headers_hi": [
      "भू-आकृति",
      "समस्या",
      "उपयुक्त समाधान"
    ],
    "headers_en": [
      "Landform",
      "Problem",
      "Best Solution"
    ],
    "rows": [
      {
        "cells_hi": [
          "मरुस्थलीय मैदान",
          "तेज़ पवन अपरदन",
          "रक्षक मेखला (पेड़ों की कतार)"
        ],
        "cells_en": [
          "Desert plains",
          "Wind erosion",
          "Shelter belts (tree rows)"
        ]
      },
      {
        "cells_hi": [
          "तीव्र पहाड़ी ढाल",
          "वर्षा जल द्वारा कटाव",
          "कौन-सी कृषि पद्धति?"
        ],
        "cells_en": [
          "Steep hill slope",
          "Rainwater runoff erosion",
          "Which farming method?"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "ढाल के ऊपर से नीचे की ओर सीधी जुताई करना",
      "label_en": "Ploughing straight up and down the steep slope"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "खेतों में अत्यधिक सिंचाई व एंड्रिन रसायन छिड़कना",
      "label_en": "Flooding fields with excess water and Endrin pesticide"
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "सोपानी कृषि (सीढ़ीदार खेत) और समोच्च जुताई अपनाना",
      "label_en": "Practicing Terrace Farming (Sopani Krishi) and contour ploughing"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "पहाड़ के सभी पेड़ों को काटकर खुला चारागाह बनाना",
      "label_en": "Clearing all trees for open grazing on the slope"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Regur Soil MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'काली मृदा का दूसरा नाम क्या है?',
    'What is another name for Black Soil?',
    $json$[{"key":"A","text_hi":"रेगुर मृदा","text_en":"Regur soil"},{"key":"B","text_hi":"बलुई मृदा","text_en":"Sandy soil"},{"key":"C","text_hi":"लाल मृदा","text_en":"Red soil"},{"key":"D","text_hi":"पर्वतीय मृदा","text_en":"Mountain soil"}]$json$::jsonb, 'A',
    'यह कपास की खेती के लिए सर्वोत्तम मानी जाती है।', 'It is renowned as the best soil for cotton cultivation.',
    'काली कपासी मिट्टी को "रेगुर मृदा" भी कहा जाता है, जो महाराष्ट्र व गुजरात के दक्कन पठार में विस्तृत है।', 'Black cotton soil is also known as "Regur soil", widespread across the Deccan plateau of Maharashtra and Gujarat.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Kosi Sorrow MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'निम्नलिखित में से किस नदी को "बिहार का शोक" कहा जाता है?',
    'Which of the following rivers is known as the "Sorrow of Bihar"?',
    $json$[{"key":"A","text_hi":"सोन","text_en":"Sone"},{"key":"B","text_hi":"कोसी","text_en":"Kosi"},{"key":"C","text_hi":"पुनपुन","text_en":"Punpun"},{"key":"D","text_hi":"फल्गु","text_en":"Phalgu"}]$json$::jsonb, 'B',
    'यह नेपाल से आने वाली उत्तरी बिहार की नदी है जो बार-बार अपना मार्ग बदलकर विनाशकारी बाढ़ लाती है।', 'This Himalayan river entering North Bihar frequently shifts its course, causing devastating floods.',
    'कोसी नदी अपने मार्ग परिवर्तन और भयंकर बाढ़ के कारण "बिहार का शोक" कहलाती है।', 'Due to shifting courses and severe floods, the Kosi River is called the "Sorrow of Bihar".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Bihar Arsenic MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'बिहार में अति-जल दोहन से भूमिगत जल में किस तत्व का संकेंद्रण बढ़ा है?',
    'Concentration of which element has increased in Bihar’s groundwater due to over-extraction?',
    $json$[{"key":"A","text_hi":"फ्लोराइड","text_en":"Fluoride"},{"key":"B","text_hi":"क्लोराइड","text_en":"Chloride"},{"key":"C","text_hi":"आर्सेनिक","text_en":"Arsenic"},{"key":"D","text_hi":"लौह","text_en":"Iron"}]$json$::jsonb, 'C',
    'यह विषाक्त तत्व बिहार और पश्चिम बंगाल के गंगा तटीय जिलों के भूजल में बढ़ा है।', 'This toxic element has risen in Gangetic groundwater across Bihar and West Bengal.',
    'बिहार और पश्चिम बंगाल में अति-जल दोहन से भूजल में आर्सेनिक (Arsenic) का संकेंद्रण बढ़ा है (राजस्थान व महाराष्ट्र में फ्लोराइड बढ़ा है)।', 'Over-extraction in Bihar and West Bengal has elevated Arsenic levels in groundwater (while Rajasthan/Maharashtra face Fluoride).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Kawar Lake MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'प्रसिद्ध "काँवर झील" पक्षी विहार बिहार के किस जिले में स्थित है?',
    'In which district of Bihar is the famous "Kawar Lake" Bird Sanctuary situated?',
    $json$[{"key":"A","text_hi":"दरभंगा जिला","text_en":"Darbhanga district"},{"key":"B","text_hi":"भागलपुर जिला","text_en":"Bhagalpur district"},{"key":"C","text_hi":"मुजफ्फरपुर जिला","text_en":"Muzaffarpur district"},{"key":"D","text_hi":"बेगूसराय जिला","text_en":"Begusarai district"}]$json$::jsonb, 'D',
    'यह जिला बरौनी तेल शोधक कारखाने और गंगा के उत्तरी तट के लिए भी प्रसिद्ध है।', 'This district is also famous for the Barauni oil refinery on the northern bank of the Ganga.',
    'एशिया की प्रसिद्ध गोखुर झील व रामसर स्थल "काँवर झील" बिहार के बेगूसराय जिले में स्थित है।', 'Kawar Lake, a renowned oxbow lake and Ramsar wetland, lies in Begusarai district of Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Rio Summit MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'प्रथम पृथ्वी सम्मेलन (1992) कहाँ आयोजित हुआ था जिसमें "एजेंडा-21" स्वीकृत किया गया?',
    'Where was the First Earth Summit (1992) held that adopted "Agenda 21"?',
    $json$[{"key":"A","text_hi":"रियो डी जेनेरो (ब्राज़ील)","text_en":"Rio de Janeiro (Brazil)"},{"key":"B","text_hi":"क्योटो (जापान)","text_en":"Kyoto (Japan)"},{"key":"C","text_hi":"जोहान्सबर्ग (दक्षिण अफ्रीका)","text_en":"Johannesburg (South Africa)"},{"key":"D","text_hi":"न्यूयॉर्क (अमेरिका)","text_en":"New York (USA)"}]$json$::jsonb, 'A',
    'दक्षिण अमेरिका के सबसे बड़े देश ब्राज़ील के प्रसिद्ध तटीय शहर को याद करें।', 'Recall the famous coastal city in Brazil, South America.',
    'जून 1992 में ब्राज़ील के रियो डी जेनेरो शहर में प्रथम पृथ्वी सम्मेलन हुआ जिसमें सतत विकास हेतु एजेंडा-21 स्वीकृत हुआ।', 'The First Earth Summit took place in June 1992 at Rio de Janeiro, Brazil, adopting Agenda 21.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Punjab Degradation MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'पंजाब में भूमि निम्नीकरण (Land Degradation) का मुख्य कारण निम्नलिखित में से क्या है?',
    'What is the primary cause of land degradation in Punjab?',
    $json$[{"key":"A","text_hi":"वनोन्मूलन","text_en":"Deforestation"},{"key":"B","text_hi":"अधिक सिंचाई","text_en":"Over-irrigation"},{"key":"C","text_hi":"अति पशुचारण","text_en":"Overgrazing"},{"key":"D","text_hi":"गहन खनन","text_en":"Deep mining"}]$json$::jsonb, 'B',
    'हरित क्रांति वाले इस राज्य में खेतों में अत्यधिक पानी भरने से मिट्टी में लवणीयता बढ़ी है।', 'In this Green Revolution state, excessive field watering caused waterlogging and salinity.',
    'पंजाब, हरियाणा और पश्चिमी उत्तर प्रदेश में भूमि निम्नीकरण का प्रमुख कारण अधिक सिंचाई से उत्पन्न जलाक्रांतता है।', 'Over-irrigation causing waterlogging and soil salinity is the chief cause of land degradation in Punjab and Haryana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Taxol Cancer MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'हिमालयी यव से प्राप्त "टैक्सॉल (Taxol)" का उपयोग किस रोग के उपचार में होता है?',
    '"Taxol", extracted from the Himalayan Yew, is used to treat which disease?',
    $json$[{"key":"A","text_hi":"मलेरिया","text_en":"Malaria"},{"key":"B","text_hi":"क्षयरोग (टी.बी.)","text_en":"Tuberculosis (TB)"},{"key":"C","text_hi":"कैंसर","text_en":"Cancer"},{"key":"D","text_hi":"हैजा","text_en":"Cholera"}]$json$::jsonb, 'C',
    'मलेरिया के लिए कुनैन (सिनकोना) प्रयुक्त होता है, जबकि टैक्सॉल विश्व की सबसे अधिक बिकने वाली एक घातक रोग की दवा है।', 'Quinine treats malaria; Taxol is a globally vital medicine against malignant tumour cells.',
    'हिमालयी यव (हिमाचल व अरुणाचल) से प्राप्त रसायन टैक्सॉल कैंसर के उपचार में उपयोग किया जाता है।', 'Taxol extracted from the Himalayan Yew is widely used in treating Cancer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Pyrite Mineral MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'बिहार के रोहतास (अमझोर) में प्रचुर मात्रा में पाया जाने वाला "पाइराइट (Pyrite)" किस प्रकार का खनिज है?',
    'What type of mineral is "Pyrite", abundantly found in Rohtas (Amjhore), Bihar?',
    $json$[{"key":"A","text_hi":"धात्विक खनिज","text_en":"Metallic mineral"},{"key":"B","text_hi":"परमाणु खनिज","text_en":"Atomic mineral"},{"key":"C","text_hi":"ईंधन खनिज","text_en":"Fuel mineral"},{"key":"D","text_hi":"अधात्विक खनिज","text_en":"Non-metallic mineral"}]$json$::jsonb, 'D',
    'इसका उपयोग गंधकाम्ल (सल्फ्यूरिक अम्ल) व उर्वरक बनाने में होता है और SCERT भूगोल इसे अधात्विक वर्ग में रखता है।', 'Used as a sulphur source for sulphuric acid and fertilisers; SCERT classifies it outside metallic ores.',
    'पाइराइट एक अधात्विक खनिज है और देश के लगभग 95% पाइराइट भंडार बिहार के रोहतास जिले (अमझोर) में स्थित हैं।', 'Pyrite is classified as a non-metallic mineral in SCERT Bihar, with ~95% of India’s reserves in Rohtas (Amjhore).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Sustainable Dev 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'सतत पोषणीय विकास (Sustainable Development) से आप क्या समझते हैं?',
    'What do you understand by Sustainable Development?',
    NULL, NULL,
    'पर्यावरण सुरक्षा + वर्तमान आवश्यकता + भविष्य की पीढ़ियों का ध्यान — ये तीनों बिंदु लिखें।', 'Include environmental protection, meeting present needs, and safeguarding future generations.',
    NULL, NULL,
    '**सतत पोषणीय विकास** विकास की वह अवधारणा है जिसमें **पर्यावरण को बिना क्षति पहुँचाए** वर्तमान पीढ़ी की आवश्यकताओं की पूर्ति इस प्रकार की जाती है कि **भविष्य की पीढ़ियों** की ज़रूरतों के लिए भी प्राकृतिक संसाधन सुरक्षित रहें। इसे 1987 के ब्रंटलैंड आयोग और 1992 के रियो पृथ्वी सम्मेलन (एजेंडा-21) में वैश्विक लक्ष्य बनाया गया।', '**Sustainable Development** means balanced economic progress that meets the needs of the present generation **without damaging the environment** and without compromising the ability of **future generations** to meet their own needs. It was championed by the 1987 Brundtland Commission and the 1992 Rio Earth Summit (Agenda 21).',
    $json$[{"cue_hi":"पर्यावरण को बिना नुकसान पहुँचाए विकास","cue_en":"Development without harming environment"},{"cue_hi":"वर्तमान + भविष्य की पीढ़ियों का संतुलन (रियो 1992)","cue_en":"Balance of present & future generations (Rio 1992)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पर्यावरण संरक्षण के साथ वर्तमान आवश्यकताओं की पूर्ति की परिभाषा","criterion_en":"Defines eco-friendly fulfilment of present needs"},{"step_no":2,"marks":1,"criterion_hi":"भावी पीढ़ियों के संसाधन अधिकार एवं रियो/ब्रंटलैंड संदर्भ","criterion_en":"Highlights future generations’ needs & Rio/Brundtland link"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0003-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch3', 'Bihar River Projects 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'बहुउद्देश्यीय नदी घाटी परियोजना क्या है? बिहार की तीन प्रमुख नदी घाटी परियोजनाओं का वर्णन करें।',
    'What is a Multipurpose River Valley Project? Describe the three major river valley projects of Bihar.',
    NULL, NULL,
    '4 शीर्षक बनाएँ: (1) परिभाषा व लाभ, (2) सोन परियोजना (1874), (3) कोसी परियोजना, (4) गंडक परियोजना।', 'Use 4 headings: Definition & Benefits, Sone Project (1874), Kosi Project, and Gandak Project.',
    NULL, NULL,
    '**1. बहुउद्देश्यीय परियोजना का अर्थ व उद्देश्य:** नदियों पर बाँध व बैराज बनाकर जब एक साथ सिंचाई, जलविद्युत उत्पादन, बाढ़ नियंत्रण, पेयजल व मत्स्यपालन जैसे अनेक लक्ष्य साधे जाते हैं, तो उसे बहुउद्देश्यीय परियोजना कहते हैं। पं. नेहरू ने इन्हें "आधुनिक भारत का मंदिर" कहा।

**2. सोन नदी घाटी परियोजना (1874 ई.):** यह **बिहार की सबसे प्राचीन** परियोजना है। रोहतास के डिहरी व **इंद्रपुरी बैराज** से निकाली गई नहरें भोजपुर, बक्सर, रोहतास, औरंगाबाद व पटना की लगभग 3 लाख हेक्टेयर भूमि सींचती हैं, जिससे यह क्षेत्र बिहार का धान का कटोरा बना।

**3. कोसी नदी घाटी परियोजना:** बाढ़ व मार्ग परिवर्तन के कारण "बिहार का शोक" कही जाने वाली कोसी पर भारत-नेपाल सहयोग से **हनुमान नगर (नेपाल)** में बैराज व तटबंध बनाए गए, जिससे सुपौल, सहरसा, मधेपुरा व पूर्णिया में बाढ़ नियंत्रण व सिंचाई होती है।

**4. गंडक परियोजना:** भारत-नेपाल की संयुक्त परियोजना के तहत **वाल्मीकि नगर (प. चम्पारण)** में बैराज बनाया गया है। इसकी त्रिवेणी व तिरहुत नहरें चम्पारण, सारण, मुजफ्फरपुर और वैशाली को सिंचाई व जलविद्युत प्रदान करती हैं।', '**1. Meaning & Benefits:** A river dam/barrage project serving irrigation, hydroelectricity, flood control, drinking water, and fisheries simultaneously is a Multipurpose Project — called "Temples of Modern India" by Pt. Nehru.

**2. Sone Valley Project (1874):** Bihar’s **oldest** river project, anchored at Dehri and **Indrapuri Barrage** (Rohtas), irrigating Rohtas, Bhojpur, Buxar, Aurangabad, and Patna into Bihar’s rice bowl.

**3. Kosi Valley Project:** Built jointly by India and Nepal with a barrage at **Hanuman Nagar** to tame the flood-prone Kosi ("Sorrow of Bihar") and irrigate Supaul, Saharsa, Madhepura, and Purnia.

**4. Gandak Project:** Indo-Nepal project with a barrage at **Valmiki Nagar (West Champaran)**, irrigating Champaran, Saran, Muzaffarpur, and Vaishali through Tirhut and Triveni canals.',
    $json$[{"cue_hi":"नेहरू = आधुनिक भारत का मंदिर (सिंचाई + बिजली + बाढ़ रोक)","cue_en":"Nehru = Temples of Modern India"},{"cue_hi":"सोन (1874, इंद्रपुरी) = सबसे प्राचीन, धान का कटोरा","cue_en":"Sone (1874, Indrapuri) = oldest, rice bowl"},{"cue_hi":"कोसी (हनुमान नगर) + गंडक (वाल्मीकि नगर) = भारत-नेपाल","cue_en":"Kosi (Hanuman Nagar) + Gandak (Valmiki Nagar) = Indo-Nepal"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"बहुउद्देश्यीय परियोजना की परिभाषा एवं 3–4 मुख्य उद्देश्य","criterion_en":"Defines multipurpose project & lists 3–4 objectives"},{"step_no":2,"marks":1.25,"criterion_hi":"सोन परियोजना (1874, इंद्रपुरी बैराज, लाभान्वित जिले)","criterion_en":"Describes Sone Project (1874, Indrapuri & districts)"},{"step_no":3,"marks":1.25,"criterion_hi":"कोसी परियोजना (बिहार का शोक, हनुमान नगर, बाढ़ नियंत्रण)","criterion_en":"Describes Kosi Project (Hanuman Nagar & flood control)"},{"step_no":4,"marks":1,"criterion_hi":"गंडक परियोजना (वाल्मीकि नगर बैराज, भारत-नेपाल सहयोग)","criterion_en":"Describes Gandak Project (Valmiki Nagar, Indo-Nepal)"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-SST-CH6 — Socialism, Russian Revolution (1917) & Indo-China Nationalist Movement
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: समाजवाद, रूसी क्रांति एवं हिन्द-चीन",
  "title_en": "30-Second Mindmap: Socialism, Russian Revolution & Indo-China",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst6-root",
    "label_hi": "समाजवाद एवं हिन्द-चीन राष्ट्रवाद",
    "label_en": "Socialism & Indo-China Nationalism",
    "subtitle_hi": "कार्ल मार्क्स, लेनिन (1917) एवं हो-ची-मिन्ह (1975)",
    "subtitle_en": "Karl Marx, Lenin (1917) & Ho Chi Minh (1975)"
  },
  "branches": [
    {
      "id": "sst6-b1",
      "label_hi": "1. समाजवाद व कार्ल मार्क्स",
      "label_en": "1. Socialism & Karl Marx",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst6-b1a",
          "label_hi": "स्वप्नदर्शी समाजवादी: सेंट साइमन, चार्ल्स फूरिये, लुई ब्लाँ, रॉबर्ट ओवन",
          "label_en": "Utopian Socialists: Saint-Simon, Fourier, Louis Blanc, Robert Owen"
        },
        {
          "id": "sst6-b1b",
          "label_hi": "कार्ल मार्क्स (जन्म: 1818 जर्मनी): वैज्ञानिक समाजवाद के जनक",
          "label_en": "Karl Marx (born 1818 Germany): Father of Scientific Socialism"
        },
        {
          "id": "sst6-b1c",
          "label_hi": "साम्यवादी घोषणापत्र (1848) व दास कैपिटल (1867 = समाजवादियों की बाइबिल)",
          "label_en": "Communist Manifesto (1848) & Das Kapital (1867 = Bible of Socialists)"
        }
      ]
    },
    {
      "id": "sst6-b2",
      "label_hi": "2. रूसी बोल्शेविक क्रांति (1917)",
      "label_en": "2. Russian Bolshevik Revolution (1917)",
      "color": "#B45309",
      "children": [
        {
          "id": "sst6-b2a",
          "label_hi": "ज़ार = रूस का सम्राट; 1861 कृषक दास प्रथा अंत; 9 जनवरी 1905 खूनी रविवार",
          "label_en": "Tsar = Russian Emperor; 1861 Serfdom ended; 9 Jan 1905 Bloody Sunday"
        },
        {
          "id": "sst6-b2b",
          "label_hi": "नवंबर 1917 बोल्शेविक क्रांति (लेनिन); लाल सेना (ट्रॉट्स्की); चेका (पुलिस)",
          "label_en": "Nov 1917 Bolshevik Revolution (Lenin); Red Army (Trotsky); Cheka"
        },
        {
          "id": "sst6-b2c",
          "label_hi": "लेनिन की नई आर्थिक नीति (NEP, 1921); ब्रेस्ट-लिटोवस्क संधि (1918); मृत्यु 1924",
          "label_en": "Lenin’s NEP (1921); Treaty of Brest-Litovsk (1918); Lenin died 1924"
        }
      ]
    },
    {
      "id": "sst6-b3",
      "label_hi": "3. हिन्द-चीन व अंकोरवाट मंदिर",
      "label_en": "3. Indo-China & Angkor Wat Temple",
      "color": "#059669",
      "children": [
        {
          "id": "sst6-b3a",
          "label_hi": "हिन्द-चीन क्षेत्र = वियतनाम, लाओस एवं कंबोडिया (फ्रांसीसी उपनिवेश)",
          "label_en": "Indo-China = Vietnam, Laos & Cambodia (French colony)"
        },
        {
          "id": "sst6-b3b",
          "label_hi": "अंकोरवाट मंदिर (कंबोडिया): 12वीं सदी में राजा सूर्यवर्मन II ने बनवाया (भगवान विष्णु)",
          "label_en": "Angkor Wat (Cambodia): built by King Suryavarman II (Lord Vishnu)"
        },
        {
          "id": "sst6-b3c",
          "label_hi": "कोलोन = हिन्द-चीन में बसे फ्रांसीसी नागरिक; नरोत्तम सिंहानुक = कंबोडिया शासक",
          "label_en": "Colons = French settlers in Indo-China; Norodom Sihanouk = Cambodia ruler"
        }
      ]
    },
    {
      "id": "sst6-b4",
      "label_hi": "4. हो-ची-मिन्ह व वियतनाम एकीकरण",
      "label_en": "4. Ho Chi Minh & Vietnam Unification",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst6-b4a",
          "label_hi": "हो-ची-मिन्ह = \"पथ प्रदर्शक\"; हुआ-हुआ आंदोलन (1939, हुइन्ह फु सो)",
          "label_en": "Ho Chi Minh = \"Pathfinder\"; Hoa Hao Movement (1939, Huynh Phu So)"
        },
        {
          "id": "sst6-b4b",
          "label_hi": "दियन बियन फू (1954): फ्रांस की हार; जेनेवा समझौता (मई 1954): दो वियतनाम",
          "label_en": "Dien Bien Phu (1954): France defeated; Geneva Accord (1954): split Vietnam"
        },
        {
          "id": "sst6-b4c",
          "label_hi": "माई ली गाँव हत्याकांड (1968), हो-ची-मिन्ह मार्ग व 1975 में वियतनाम एकीकरण",
          "label_en": "My Lai Massacre (1968), Ho Chi Minh Trail & Vietnam Unification (1975)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst6-sec1-marx",
    "order": 1,
    "heading_hi": "1. समाजवाद का उदय: स्वप्नदर्शी समाजवादी एवं कार्ल मार्क्स का वैज्ञानिक समाजवाद",
    "heading_en": "1. Rise of Socialism: Utopian Socialists & Karl Marx’s Scientific Socialism",
    "analogy_hi": "सोचिए एक ईंट-भट्ठे या कारखाने में 100 मज़दूर दिन-रात पसीना बहाकर 1 लाख रुपये का माल बनाते हैं, पर मालिक उन्हें सिर्फ़ 20 हज़ार देकर 80 हज़ार खुद रख लेता है। इस असमानता को खत्म कर संसाधनों पर पूरे समाज का अधिकार स्थापित करने की विचारधारा ही **समाजवाद** है!",
    "analogy_en": "Imagine 100 factory workers producing goods worth ₹1 lakh while the owner pays them ₹20,000 and keeps ₹80,000. The ideology seeking to end such exploitation and place wealth under collective social ownership is **Socialism**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "स्वप्नदर्शी (यूटोपियन) समाजवाद बनाम वैज्ञानिक (मार्क्सवादी) समाजवाद",
      "title_en": "Utopian Socialism vs Scientific (Marxist) Socialism",
      "headers_hi": [
        "तुलना का आधार",
        "स्वप्नदर्शी (यूटोपियन) समाजवाद",
        "वैज्ञानिक (मार्क्सवादी) समाजवाद"
      ],
      "headers_en": [
        "Basis",
        "Utopian Socialism",
        "Scientific (Marxist) Socialism"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्रमुख विचारक",
            "सेंट साइमन, चार्ल्स फूरिये, लुई ब्लाँ, रॉबर्ट ओवन",
            "कार्ल मार्क्स (1818–1883) एवं फ्रेडरिक एंगेल्स"
          ],
          "cells_en": [
            "Key Thinkers",
            "Saint-Simon, Fourier, Louis Blanc, Robert Owen",
            "Karl Marx (1818–1883) & Friedrich Engels"
          ]
        },
        {
          "cells_hi": [
            "मुख्य दृष्टिकोण",
            "वर्ग-समन्वय और आदर्श नैतिक अपील पर आधारित",
            "वर्ग-संघर्ष (पूँजीपति बनाम सर्वहारा) के ऐतिहासिक नियम पर आधारित"
          ],
          "cells_en": [
            "Core Approach",
            "Class harmony and moral persuasion",
            "Historical law of class struggle (Bourgeoisie vs Proletariat)"
          ]
        },
        {
          "cells_hi": [
            "प्रसिद्ध रचना/कार्य",
            "रॉबर्ट ओवन का \"न्यू लैनार्क\" (स्कॉटलैंड) आदर्श कारखाना",
            "साम्यवादी घोषणापत्र (1848) एवं दास कैपिटल (1867)"
          ],
          "cells_en": [
            "Landmark Work",
            "Robert Owen’s \"New Lanark\" model mill (Scotland)",
            "Communist Manifesto (1848) & Das Kapital (1867)"
          ]
        }
      ]
    },
    "concept_md_hi": "### कार्ल मार्क्स (1818–1883) और \"दास कैपिटल\"\n- **जन्म:** **5 मई 1818** को **जर्मनी** के राइन प्रांत के ट्रियर नगर में एक यहूदी परिवार में हुआ। विवाह बचपन की मित्र **जेनी** से हुआ।\n- **साम्यवादी घोषणापत्र (Communist Manifesto, 1848):** मित्र **फ्रेडरिक एंगेल्स** के साथ लिखा — प्रसिद्ध नारा: *\"दुनिया के मज़दूरों एक हो जाओ!\"*\n- **दास कैपिटल (1867):** इस महान ग्रंथ को **\"समाजवादियों की बाइबिल\"** कहा जाता है।\n- **मार्क्स के 5 प्रमुख सिद्धांत:** (1) द्वंद्वात्मक भौतिकवाद, (2) वर्ग-संघर्ष का सिद्धांत, (3) इतिहास की भौतिकवादी व्याख्या, (4) अतिरिक्त मूल्य का सिद्धांत, (5) राज्यहीन व वर्गहीन समाज की स्थापना।\n- **प्रथम अंतर्राष्ट्रीय (First International, 1864):** लंदन में स्थापित (मार्क्स ने नारा दिया — \"अधिकार के बिना कर्तव्य नहीं और कर्तव्य के बिना अधिकार नहीं\")। **द्वितीय अंतर्राष्ट्रीय (1889, पेरिस):** इसी ने **1 मई** को **अंतर्राष्ट्रीय मज़दूर दिवस** घोषित किया।",
    "concept_md_en": "### Karl Marx (1818–1883) & \"Das Kapital\"\n- **Birth:** Born on **5 May 1818** in Trier, **Germany**; married his childhood friend **Jenny**.\n- **Communist Manifesto (1848):** Co-authored with **Friedrich Engels** — famous call: *\"Workers of the world, unite!\"*\n- **Das Kapital (1867):** Revered worldwide as the **\"Bible of Socialists\"**.\n- **First International (1864, London)** and **Second International (1889, Paris)** — which declared **1 May** as **International Workers’ Day**.",
    "exam_tip_hi": "BSEB के 4 अचूक प्रश्न: (1) कार्ल मार्क्स का जन्म कहाँ हुआ? → **जर्मनी**। (2) दास कैपिटल का प्रकाशन कब हुआ? → **1867 ई.**। (3) समाजवादियों की बाइबिल किसे कहते हैं? → **दास कैपिटल**। (4) अंतर्राष्ट्रीय मज़दूर दिवस कब मनाया जाता है? → **1 मई** (और महिला दिवस = **8 मार्च**)।",
    "exam_tip_en": "4 sure-shot BSEB MCQs: Karl Marx’s birthplace → **Germany**; *Das Kapital* published → **1867**; Bible of Socialists → **Das Kapital**; Workers’ Day → **1 May** (Women’s Day → **8 March**).",
    "glossary_terms": [
      {
        "term_hi": "दास कैपिटल (1867)",
        "term_en": "Das Kapital (1867)",
        "pronunciation_hi": "दास कै-पि-टल",
        "definition_hi": "कार्ल मार्क्स की प्रसिद्ध कृति जिसे \"समाजवादियों की बाइबिल\" कहा जाता है।",
        "definition_en": "Karl Marx’s landmark 1867 book widely called the \"Bible of Socialists\"."
      },
      {
        "term_hi": "सर्वहारा वर्ग",
        "term_en": "Proletariat",
        "pronunciation_hi": "सर-व-हा-रा वर्ग",
        "definition_hi": "समाज का वह श्रमिक, किसान और गरीब वर्ग जिसके पास उत्पादन के निजी साधन नहीं होते।",
        "definition_en": "The working class of labourers and poor peasants owning no private means of production."
      }
    ],
    "quick_check": {
      "q_hi": "कार्ल मार्क्स का जन्म किस देश में हुआ और \"दास कैपिटल\" किस वर्ष प्रकाशित हुई?",
      "q_en": "In which country was Karl Marx born, and in which year was Das Kapital published?",
      "answer_hi": "जर्मनी में (5 मई 1818), और दास कैपिटल 1867 ई. में प्रकाशित हुई।",
      "answer_en": "In Germany (5 May 1818), and Das Kapital was published in 1867."
    }
  },
  {
    "id": "sst6-sec2-russia",
    "order": 2,
    "heading_hi": "2. 1917 की रूसी बोल्शेविक क्रांति, लेनिन एवं नई आर्थिक नीति (NEP 1921)",
    "heading_en": "2. Russian Bolshevik Revolution (1917), Lenin & New Economic Policy (1921)",
    "analogy_hi": "रूस के सम्राट **ज़ार** ने जनता को भूख, ज़मींदारी और प्रथम विश्व युद्ध की आग में झोंक दिया। जैसे उबलती केतली का ढक्कन भाप के दबाव से उड़ जाता है, वैसे ही **नवंबर 1917** में **लेनिन** के नेतृत्व में मज़दूरों-किसानों ने ज़ारशाही उखाड़कर दुनिया की पहली समाजवादी सरकार बना दी!",
    "analogy_en": "Russia’s autocratic **Tsar** pushed citizens into hunger, serfdom, and World War I defeats. Like steam blowing off a sealed kettle, workers and peasants led by **Lenin** overthrew the old order in **November 1917** to build the world’s first socialist state!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "रूसी क्रांति की समय-रेखा (1861–1924)",
      "title_en": "Russian Revolution Timeline (1861–1924)",
      "events": [
        {
          "year": "1861",
          "title_hi": "कृषक दास प्रथा का अंत",
          "title_en": "Abolition of Serfdom",
          "detail_hi": "ज़ार अलेक्जेंडर द्वितीय ने रूस में कृषक दास प्रथा समाप्त की।",
          "detail_en": "Tsar Alexander II formally abolished serfdom in Russia."
        },
        {
          "year": "1905",
          "title_hi": "खूनी रविवार (9 जनवरी 1905)",
          "title_en": "Bloody Sunday (9 Jan 1905)",
          "detail_hi": "सेंट पीटर्सबर्ग में \"रोटी दो\" माँग रहे निहत्थे लोगों पर ज़ार की सेना ने गोली चलाई।",
          "detail_en": "Tsar’s troops fired on unarmed \"Give us bread\" demonstrators in St. Petersburg.",
          "highlight": true
        },
        {
          "year": "Nov 1917",
          "title_hi": "बोल्शेविक (अक्टूबर) क्रांति",
          "title_en": "Bolshevik (October) Revolution",
          "detail_hi": "लेनिन के नेतृत्व में करेंस्की सरकार गिरी; \"भूमि, शांति और रोटी\" का नारा सफल।",
          "detail_en": "Lenin overthrew Kerensky’s government under the slogan \"Peace, Land, Bread\".",
          "highlight": true
        },
        {
          "year": "1918",
          "title_hi": "ब्रेस्ट-लिटोवस्क की संधि",
          "title_en": "Treaty of Brest-Litovsk",
          "detail_hi": "लेनिन ने जर्मनी के साथ संधि कर रूस को प्रथम विश्व युद्ध से बाहर निकाला।",
          "detail_en": "Lenin signed peace with Germany to pull Russia out of World War I."
        },
        {
          "year": "1921",
          "title_hi": "नई आर्थिक नीति (NEP)",
          "title_en": "New Economic Policy (NEP)",
          "detail_hi": "लेनिन ने किसानों से अनाज छीनने के बजाय निश्चित कर व सीमित निजी व्यापार की छूट दी।",
          "detail_en": "Lenin replaced grain seizure with fixed tax and limited private enterprise.",
          "highlight": true
        },
        {
          "year": "1924",
          "title_hi": "लेनिन की मृत्यु",
          "title_en": "Death of Lenin",
          "detail_hi": "1924 में लेनिन के निधन के बाद स्टालिन ने सोवियत संघ (USSR) का नेतृत्व संभाला।",
          "detail_en": "After Lenin’s death in 1924, Stalin assumed leadership of the USSR."
        }
      ]
    },
    "concept_md_hi": "### रूसी क्रांति के प्रमुख तथ्य (SCERT बिहार मास्टर चेकलिस्ट)\n- **रूस में \"ज़ार\" का अर्थ:** **रूस का सम्राट** (1917 में ज़ार निकोलस द्वितीय शासक था; उसकी पत्नी ज़ारीना अलेक्सांद्रा और पादरी **रासपुतिन** कुख्यात थे)।\n- **खूनी रविवार (9 जनवरी 1905 — नए कैलेंडर से 22 जनवरी 1905):** रूस-जापान युद्ध (1904–05) में हार के बाद भूखे मज़दूर पादरी गैपॉन के नेतृत्व में सेंट पीटर्सबर्ग के महल की ओर शांतिपूर्ण जुलूस लेकर गए जहाँ सैकड़ों लोग गोलियों से मारे गए।\n- **बोल्शेविक (बहुमत) बनाम मेन्शेविक (अल्पमत):** बोल्शेविक दल के नेता **व्लादिमीर लेनिन** थे। **ट्रॉट्स्की** ने **लाल सेना (Red Army)** का गठन किया और आंतरिक विद्रोह दबाने हेतु **चेका (Cheka)** नामक गुप्त पुलिस दस्ता बना।\n- **वार एंड पीस (War and Peace):** प्रसिद्ध रूसी उपन्यासकार **लियो टॉलस्टॉय** की अमर रचना (तथा *मदर* = मैक्सिम गोर्की)।\n- **नई आर्थिक नीति (NEP, 1921):** गृहयुद्ध से टूटी अर्थव्यवस्था को सुधारने हेतु लेनिन ने (1) किसानों से ज़बरन अनाज लेना बंद कर निश्चित कर लगाया, (2) 20 से कम मज़दूरों वाले छोटे उद्योग निजी हाथों में रखे, (3) विदेशी पूँजी को सीमित आमंत्रण दिया।",
    "concept_md_en": "### Russian Revolution High-Yield Facts (SCERT Bihar)\n- **Meaning of \"Tsar\":** **Emperor of Russia** (Tsar Nicholas II ruled in 1917; monk **Rasputin** discredited the court).\n- **Bloody Sunday (9 Jan 1905 old / 22 Jan new):** Following Russia’s defeat by Japan (1904–05), unarmed workers marching for bread in St. Petersburg were massacred.\n- **Bolsheviks vs Mensheviks:** **Vladimir Lenin** led the Bolsheviks (majority); **Leon Trotsky** organised the **Red Army**; **Cheka** was the special police squad.\n- ***War and Peace*:** Classic novel by **Leo Tolstoy** (*Mother* by Maxim Gorky).\n- **New Economic Policy (NEP, 1921):** Lenin revived Russia’s economy by replacing forced grain requisition with a fixed tax and permitting small private industries (<20 workers).",
    "exam_tip_hi": "पाँच गारंटीशुदा BSEB OMR प्रश्न: (1) रूस में ज़ार का अर्थ = **रूस का सम्राट**। (2) वार एंड पीस के लेखक = **टॉलस्टॉय**। (3) लाल सेना का गठन = **ट्रॉट्स्की**। (4) चेका क्या था? = **विशेष पुलिस दस्ता**। (5) लेनिन की मृत्यु = **1924 ई.** (NEP = **1921 ई.**)।",
    "exam_tip_en": "5 guaranteed BSEB OMR MCQs: Tsar = **Russian Emperor**; *War and Peace* = **Tolstoy**; Red Army = **Trotsky**; Cheka = **Police squad**; Lenin’s death = **1924** (NEP = **1921**).",
    "glossary_terms": [
      {
        "term_hi": "बोल्शेविक क्रांति (नवंबर 1917)",
        "term_en": "Bolshevik Revolution (Nov 1917)",
        "pronunciation_hi": "बोल-शे-विक क्रां-ति",
        "definition_hi": "लेनिन के नेतृत्व में नवंबर 1917 में हुई समाजवादी क्रांति जिसने रूस में सर्वहारा शासन स्थापित किया।",
        "definition_en": "November 1917 socialist revolution led by Lenin establishing workers’ rule in Russia."
      },
      {
        "term_hi": "चेका (Cheka)",
        "term_en": "Cheka",
        "pronunciation_hi": "चे-का",
        "definition_hi": "बोल्शेविक क्रांति के बाद लेनिन द्वारा आंतरिक विद्रोह दबाने हेतु गठित विशेष पुलिस दस्ता।",
        "definition_en": "Special security police squad formed by Lenin after the 1917 Revolution to curb counter-revolution."
      }
    ],
    "quick_check": {
      "q_hi": "ब्रेस्ट-लिटोवस्क की संधि (1918) किन दो देशों के बीच हुई थी?",
      "q_en": "Between which two nations was the Treaty of Brest-Litovsk (1918) signed?",
      "answer_hi": "रूस और जर्मनी के बीच।",
      "answer_en": "Between Russia and Germany."
    }
  },
  {
    "id": "sst6-sec3-indochina",
    "order": 3,
    "heading_hi": "3. हिन्द-चीन क्षेत्र, अंकोरवाट मंदिर एवं फ्रांसीसी उपनिवेशवाद",
    "heading_en": "3. Indo-China Region, Angkor Wat Temple & French Colonialism",
    "analogy_hi": "दक्षिण-पूर्व एशिया के तीन देशों — **वियतनाम, लाओस और कंबोडिया** — पर प्राचीन भारत (हिन्द) और चीन दोनों की संस्कृतियों का गहरा प्रभाव पड़ा। इसलिए इस क्षेत्र का नाम ही **\"हिन्द-चीन\"** पड़ा! यहाँ कंबोडिया में आज भी दुनिया का सबसे विशाल हिंदू मंदिर **अंकोरवाट** भारतीय संस्कृति का गौरव बढ़ाता है।",
    "analogy_en": "Three Southeast Asian nations — **Vietnam, Laos, and Cambodia** — blended ancient Indian (\"Hind\") and Chinese cultural influences, earning the name **Indo-China**! Cambodia still houses the world’s largest temple complex, **Angkor Wat**, dedicated to Lord Vishnu.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "हिन्द-चीन में फ्रांसीसी उपनिवेश से वियतनाम के एकीकरण (1975) तक",
      "title_en": "From French Indo-China Colony to Vietnam Unification (1975)",
      "direction": "LR",
      "steps": [
        {
          "id": "ic1",
          "label_hi": "हिन्द-चीन (3 देश)",
          "label_en": "Indo-China (3 Nations)",
          "detail_hi": "वियतनाम, लाओस, कंबोडिया; फ्रांसीसी कोलोन बसे",
          "detail_en": "Vietnam, Laos, Cambodia; French Colons settled",
          "accent": "slate"
        },
        {
          "id": "ic2",
          "label_hi": "हो-ची-मिन्ह का नेतृत्व",
          "label_en": "Ho Chi Minh’s Rise",
          "detail_hi": "वियतनामी कम्युनिस्ट पार्टी (1930) व वियत मिन्ह (1941)",
          "detail_en": "Vietnamese Communist Party (1930) & Viet Minh (1941)",
          "accent": "amber"
        },
        {
          "id": "ic3",
          "label_hi": "दियन बियन फू व जेनेवा (1954)",
          "label_en": "Dien Bien Phu & Geneva (1954)",
          "detail_hi": "फ्रांस बुरी तरह हारा; वियतनाम उत्तर-दक्षिण में बँटा",
          "detail_en": "France defeated; Vietnam split North & South",
          "accent": "indigo"
        },
        {
          "id": "ic4",
          "label_hi": "वियतनाम एकीकरण (1975)",
          "label_en": "Vietnam Unified (1975)",
          "detail_hi": "अमेरिकी सेना की वापसी के बाद अखंड वियतनाम बना",
          "detail_en": "Reunified after US withdrawal & fall of Saigon",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "ic1",
          "to": "ic2"
        },
        {
          "from": "ic2",
          "to": "ic3"
        },
        {
          "from": "ic3",
          "to": "ic4"
        }
      ]
    },
    "concept_md_hi": "### हिन्द-चीन के 6 सबसे महत्वपूर्ण BSEB तथ्य\n1. **हिन्द-चीन क्षेत्र में कौन-से देश आते हैं?** — **कंबोडिया, वियतनाम और लाओस**।\n2. **अंकोरवाट का मंदिर:** **कंबोडिया** में स्थित है। इसका निर्माण **12वीं शताब्दी में कंबुज के राजा सूर्यवर्मन द्वितीय** ने करवाया था और यह **भगवान विष्णु** को समर्पित है।\n3. **हिन्द-चीन पहुँचने वाले प्रथम व्यापारी:** **पुर्तगाली** (बाद में **फ्रांस** ने इसे अपना उपनिवेश बनाया)।\n4. **कोलोन (Colons):** हिन्द-चीन में बसने वाले **फ्रांसीसी नागरिकों** को कोलोन कहा जाता था।\n5. **प्रारंभिक राष्ट्रवादी:** **फान बोई चाऊ** ने 1903 में *दुई तान होई* बनाया और प्रसिद्ध पुस्तक ***द हिस्ट्री ऑफ द लॉस ऑफ वियतनाम*** लिखी। **हुआ-हुआ आंदोलन (1939)** एक क्रांतिकारी-धार्मिक आंदोलन था जिसके नेता **हुइन्ह फु सो** थे।\n6. **नरोत्तम सिंहानुक:** **कंबोडिया** के शासक थे। **हनोई समझौता** मार्च 1946 में फ्रांस और वियतनाम के बीच हुआ था।",
    "concept_md_en": "### Six Must-Know BSEB Facts on Indo-China\n1. **Countries in Indo-China:** **Cambodia, Vietnam, and Laos**.\n2. **Angkor Wat Temple:** Located in **Cambodia**, built in the **12th century by King Suryavarman II**, dedicated to **Lord Vishnu**.\n3. **First European Traders:** **Portuguese** (later colonised by **France**).\n4. **Colons:** **French citizens** settled in Indo-China.\n5. **Early Nationalists:** **Phan Boi Chau** authored ***The History of the Loss of Vietnam***. The **Hoa Hao Movement (1939)** was a revolutionary-religious movement led by **Huynh Phu So**.\n6. **Norodom Sihanouk:** Ruler of **Cambodia**. The **Hanoi Accord** (March 1946) was signed between France and Vietnam.",
    "exam_tip_hi": "BSEB का हर साल आने वाला सवाल: (1) अंकोरवाट मंदिर कहाँ है? → **कंबोडिया** (निर्माता: **सूर्यवर्मन द्वितीय**)। (2) हिन्द-चीन में बसने वाले फ्रांसीसी क्या कहलाते थे? → **कोलोन**। (3) *द हिस्ट्री ऑफ द लॉस ऑफ वियतनाम* किसने लिखी? → **फान बोई चाऊ**।",
    "exam_tip_en": "Annual BSEB favourites: Angkor Wat → **Cambodia** (built by **Suryavarman II**); French settlers in Indo-China → **Colons**; *The History of the Loss of Vietnam* → **Phan Boi Chau**.",
    "glossary_terms": [
      {
        "term_hi": "कोलोन (Colons)",
        "term_en": "Colons",
        "pronunciation_hi": "को-लोन",
        "definition_hi": "हिन्द-चीन (वियतनाम, लाओस, कंबोडिया) में आकर बसने वाले फ्रांसीसी नागरिक।",
        "definition_en": "French colonial settlers living in Indo-China."
      },
      {
        "term_hi": "अंकोरवाट मंदिर",
        "term_en": "Angkor Wat Temple",
        "pronunciation_hi": "अं-कोर-वाट मं-दिर",
        "definition_hi": "कंबोडिया में 12वीं सदी में राजा सूर्यवर्मन द्वितीय द्वारा निर्मित भगवान विष्णु का विशाल मंदिर।",
        "definition_en": "Monumental 12th-century temple of Lord Vishnu built by King Suryavarman II in Cambodia."
      }
    ],
    "quick_check": {
      "q_hi": "कंबोडिया के अंकोरवाट मंदिर का निर्माण किस शासक ने करवाया था?",
      "q_en": "Which king built the Angkor Wat temple in Cambodia?",
      "answer_hi": "राजा सूर्यवर्मन द्वितीय ने (12वीं शताब्दी में)।",
      "answer_en": "King Suryavarman II (in the 12th century)."
    }
  },
  {
    "id": "sst6-sec4-vietnam-war",
    "order": 4,
    "heading_hi": "4. हो-ची-मिन्ह, दियन बियन फू (1954), अमेरिकी हस्तक्षेप एवं वियतनाम एकीकरण (1975)",
    "heading_en": "4. Ho Chi Minh, Dien Bien Phu (1954), US War & Vietnam Unification (1975)",
    "analogy_hi": "वियतनाम युद्ध दुनिया को यह सिखा गया कि भारी बमों और रासायनिक हथियारों से भी एक छोटे देश के देशभक्त लोगों को हराया नहीं जा सकता! **हो-ची-मिन्ह मार्ग** (जंगल व पहाड़ों से गुज़रती सैकड़ों कच्ची पगडंडियों का जाल) ने दुनिया की सबसे बड़ी महाशक्ति अमेरिका को भी 1975 में झुकने पर मजबूर कर दिया।",
    "analogy_en": "The Vietnam War proved that even massive bombs and chemical weapons cannot defeat a united patriotic people! The **Ho Chi Minh Trail** — a web of hidden forest footpaths — helped Vietnam defeat both France (1954) and the USA (1975).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वियतनाम स्वतंत्रता संग्राम के निर्णायक मोड़ (1945–1975)",
      "title_en": "Decisive Turning Points of Vietnam’s Freedom Struggle (1945–1975)",
      "headers_hi": [
        "घटना / शब्द",
        "वर्ष",
        "ऐतिहासिक महत्व (BSEB उत्तर कुंजी)"
      ],
      "headers_en": [
        "Event / Term",
        "Year",
        "Historical Significance (BSEB Key)"
      ],
      "rows": [
        {
          "cells_hi": [
            "हो-ची-मिन्ह (पथ प्रदर्शक)",
            "1930 / 1945",
            "वियतनामी कम्युनिस्ट पार्टी के संस्थापक व 2 सितंबर 1945 को उत्तरी वियतनाम गणराज्य के अध्यक्ष"
          ],
          "cells_en": [
            "Ho Chi Minh (Pathfinder)",
            "1930 / 1945",
            "Founded Vietnamese Communist Party; proclaimed Vietnam Republic on 2 Sept 1945"
          ]
        },
        {
          "cells_hi": [
            "दियन बियन फू का युद्ध",
            "1954",
            "वियत मिन्ह ने फ्रांस की सेना को निर्णायक रूप से परास्त कर फ्रांसीसी शासन समाप्त किया"
          ],
          "cells_en": [
            "Battle of Dien Bien Phu",
            "1954",
            "Viet Minh decisively defeated France, ending French colonial rule"
          ]
        },
        {
          "cells_hi": [
            "जेनेवा समझौता",
            "मई 1954",
            "वियतनाम को दो भागों — उत्तरी (हो-ची-मिन्ह) व दक्षिणी (बाओ दाई / न्गो दिन्ह दीम) में बाँटा"
          ],
          "cells_en": [
            "Geneva Accord",
            "May 1954",
            "Temporarily divided Vietnam into North (Ho Chi Minh) and South (Ngo Dinh Diem)"
          ]
        },
        {
          "cells_hi": [
            "हो-ची-मिन्ह मार्ग",
            "1960–75",
            "हनोई से लाओस-कंबोडिया होते हुए दक्षिण वियतनाम तक रसद पहुँचाने वाला गुप्त सप्लाई मार्ग"
          ],
          "cells_en": [
            "Ho Chi Minh Trail",
            "1960–75",
            "Secret supply network from Hanoi via Laos & Cambodia into South Vietnam"
          ]
        },
        {
          "cells_hi": [
            "माई ली गाँव हत्याकांड",
            "1968",
            "दक्षिणी वियतनाम में अमेरिकी सैनिकों द्वारा निहत्थे ग्रामीणों का नरसंहार; विश्व विरोध भड़का"
          ],
          "cells_en": [
            "My Lai Massacre",
            "1968",
            "US troops massacred unarmed South Vietnamese villagers, sparking global outrage"
          ]
        },
        {
          "cells_hi": [
            "वियतनाम का एकीकरण",
            "30 अप्रैल 1975",
            "अमेरिकी वापसी (1973 पेरिस संधि) के बाद उत्तरी व दक्षिणी वियतनाम एकीकृत हुए"
          ],
          "cells_en": [
            "Vietnam Unification",
            "30 April 1975",
            "North and South Vietnam reunited after US withdrawal (1973 Paris Accord)"
          ]
        }
      ]
    },
    "concept_md_hi": "### रासायनिक हथियार (नापाम व एजेंट ऑरेंज) और अमेरिका की पराजय\n- **नापाम (Napalm):** यह एक ऑर्गेनिक यौगिक था जो अग्नि-बमों में गैसोलीन के साथ मिलकर त्वचा से चिपक जाता और जलता रहता था।\n- **एजेंट ऑरेंज (Agent Orange):** यह एक घातक **जहर** था जिसे जंगलों के पेड़ों की पत्तियाँ झुलसाने हेतु छिड़का जाता था (नारंगी पट्टियों वाले ड्रम में रखे जाने के कारण यह नाम पड़ा)।\n- **अमेरिकी राष्ट्रपति निक्सन** ने शांति हेतु **5-सूत्री योजना** रखी, 1973 में **पेरिस शांति समझौता** हुआ और **अप्रैल 1975** में **एकीकृत वियतनाम** का उदय हुआ।",
    "concept_md_en": "### Chemical Weapons (Napalm & Agent Orange) and US Exit\n- **Napalm:** An incendiary organic gel mixed with gasoline in firebombs that stuck to human skin while burning.\n- **Agent Orange:** A toxic defoliant stored in orange-striped drums, sprayed to destroy forest cover and crops.\n- US President **Richard Nixon** proposed a **Five-Point Peace Plan**, followed by the **1973 Paris Peace Accord** and complete **Vietnam Unification in April 1975**.",
    "exam_tip_hi": "BSEB के 2-अंक के दो सबसे प्रसिद्ध प्रश्न: (1) **\"माई ली गाँव की घटना\"** (1968 — अमेरिकी नरसंहार), (2) **\"हो-ची-मिन्ह मार्ग\"** (हनोई से लाओस-कंबोडिया होकर दक्षिण वियतनाम तक रसद मार्ग) और **\"नापाम व एजेंट ऑरेंज\"**।",
    "exam_tip_en": "Top 2-mark BSEB short questions: **My Lai Massacre (1968)**, **Ho Chi Minh Trail**, and **Napalm & Agent Orange**.",
    "glossary_terms": [
      {
        "term_hi": "हो-ची-मिन्ह मार्ग",
        "term_en": "Ho Chi Minh Trail",
        "pronunciation_hi": "हो-ची-मिन्ह मार्ग",
        "definition_hi": "हनोई से लाओस व कंबोडिया की सीमा से होकर दक्षिण वियतनाम तक रसद पहुँचाने वाला गुप्त मार्ग जाल।",
        "definition_en": "Secret network of footpaths and roads running from Hanoi via Laos & Cambodia into South Vietnam."
      },
      {
        "term_hi": "एजेंट ऑरेंज",
        "term_en": "Agent Orange",
        "pronunciation_hi": "ए-जेंट ऑ-रेंज",
        "definition_hi": "वियतनाम युद्ध में अमेरिका द्वारा जंगलों की पत्तियाँ नष्ट करने हेतु प्रयुक्त घातक रासायनिक जहर।",
        "definition_en": "Toxic chemical defoliant sprayed by the US military to destroy Vietnamese forests."
      }
    ],
    "quick_check": {
      "q_hi": "जेनेवा समझौता (1954) के तहत किस देश को दो भागों (उत्तरी व दक्षिणी) में बाँटा गया था?",
      "q_en": "Which country was divided into North and South under the Geneva Accord (1954)?",
      "answer_hi": "वियतनाम को (जिसका एकीकरण 1975 में हुआ)।",
      "answer_en": "Vietnam (which was reunified in 1975)."
    }
  },
  {
    "id": "sst6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार इतिहास के पाठ 2 (*समाजवाद एवं साम्यवाद*) और पाठ 3 (*हिन्द-चीन में राष्ट्रवादी आंदोलन*) के सभी वस्तुनिष्ठ, रिक्तस्थान व लघु-दीर्घ अभ्यास एक साथ यहाँ हल हैं!",
    "analogy_en": "All textbook exercises from SCERT Bihar History Chapter 2 (*Socialism & Communism*) and Chapter 3 (*Nationalist Movement in Indo-China*) are solved right here!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 2 व 3 अभ्यास — वस्तुनिष्ठ, रिक्तस्थान एवं सुमेलन कुंजी",
      "title_en": "SCERT Ch 2 & 3 Exercises — Objective, Blanks & Matching Master Key",
      "headers_hi": [
        "पाठ / प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Chapter / Type",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 2 वस्तुनिष्ठ",
            "रूस में कृषक दास प्रथा का अंत कब हुआ?",
            "1861 ई. (ज़ार अलेक्जेंडर द्वितीय द्वारा)"
          ],
          "cells_en": [
            "Ch 2 Objective",
            "When was serfdom abolished in Russia?",
            "1861 (by Tsar Alexander II)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 वस्तुनिष्ठ",
            "रूस में \"ज़ार\" का अर्थ क्या होता था?",
            "रूस का सम्राट"
          ],
          "cells_en": [
            "Ch 2 Objective",
            "What did \"Tsar\" mean in Russia?",
            "Emperor of Russia"
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 वस्तुनिष्ठ",
            "\"वार एंड पीस\" किसकी रचना है?",
            "लियो टॉलस्टॉय"
          ],
          "cells_en": [
            "Ch 2 Objective",
            "Who wrote \"War and Peace\"?",
            "Leo Tolstoy"
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 वस्तुनिष्ठ",
            "बोल्शेविक क्रांति कब हुई? / लाल सेना का गठन किसने किया?",
            "नवंबर 1917 / ट्रॉट्स्की"
          ],
          "cells_en": [
            "Ch 2 Objective",
            "When was Bolshevik Revolution? / Who formed Red Army?",
            "November 1917 / Leon Trotsky"
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 वस्तुनिष्ठ",
            "हिन्द-चीन क्षेत्र में कौन-से देश आते हैं?",
            "कंबोडिया, वियतनाम एवं लाओस"
          ],
          "cells_en": [
            "Ch 3 Objective",
            "Which nations form Indo-China?",
            "Cambodia, Vietnam, and Laos"
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 वस्तुनिष्ठ",
            "अंकोरवाट का मंदिर कहाँ स्थित है?",
            "कंबोडिया (निर्माता: सूर्यवर्मन द्वितीय)"
          ],
          "cells_en": [
            "Ch 3 Objective",
            "Where is Angkor Wat temple located?",
            "Cambodia (built by Suryavarman II)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 वस्तुनिष्ठ",
            "हिन्द-चीन पहुँचने वाले प्रथम व्यापारी कौन थे?",
            "पुर्तगाली (Portuguese)"
          ],
          "cells_en": [
            "Ch 3 Objective",
            "Who were the first European traders in Indo-China?",
            "Portuguese"
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 वस्तुनिष्ठ",
            "हुआ-हुआ आंदोलन किस प्रकृति का था?",
            "क्रांतिकारी-धार्मिक (1939, हुइन्ह फु सो)"
          ],
          "cells_en": [
            "Ch 3 Objective",
            "What was the nature of Hoa Hao Movement?",
            "Revolutionary-religious (1939, Huynh Phu So)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु उत्तरीय प्रश्नोत्तर\n1. **पूंजीवाद क्या है?**\n   ऐसी आर्थिक व्यवस्था जिसमें उत्पादन के साधनों (कारखाने, भूमि, पूँजी) पर निजी व्यक्तियों का स्वामित्व होता है और उत्पादन का मुख्य उद्देश्य अधिकतम निजी लाभ कमाना होता है।\n2. **खूनी रविवार क्या है?**\n   9 जनवरी 1905 (नए कैलेंडर से 22 जनवरी) को सेंट पीटर्सबर्ग में \"रोटी दो\" के नारे के साथ महल की ओर जा रहे निहत्थे रूसी मज़दूरों पर ज़ार की सेना ने गोलियाँ बरसाईं। उस दिन रविवार था, इसलिए इसे \"खूनी रविवार\" कहा गया।\n3. **जेनेवा समझौता (मई 1954) कब और किनके बीच हुआ?**\n   मई 1954 में दियन बियन फू में फ्रांस की हार के बाद जेनेवा सम्मेलन में वियतनाम को अस्थायी रूप से दो भागों — उत्तरी वियतनाम (साम्यवादी, हो-ची-मिन्ह) और दक्षिणी वियतनाम (पश्चिम-समर्थित) में बाँटा गया तथा लाओस-कंबोडिया को स्वतंत्रता मिली।\n4. **एकतरफा अनुबंध व्यवस्था क्या थी?**\n   फ्रांसीसियों द्वारा वियतनाम के रबड़ बागानों में लागू ऐसी शोषणकारी मज़दूरी व्यवस्था जिसमें मज़दूरों को कोई अधिकार नहीं था, जबकि मालिक को असीमित दंड देने का अधिकार प्राप्त था।",
    "concept_md_en": "### SCERT Bihar Exercises — Short Answers\n1. **What is Capitalism?**\n   An economic system where factories, land, and capital are privately owned and operated primarily for private profit.\n2. **What is Bloody Sunday?**\n   On Sunday, 9 January 1905 (22 Jan new style), Tsarist troops fired on unarmed Russian workers marching peacefully in St. Petersburg demanding bread.\n3. **What was the Geneva Accord (May 1954)?**\n   After France’s defeat at Dien Bien Phu, the May 1954 Geneva Accord granted independence to Laos and Cambodia and split Vietnam into North (Ho Chi Minh) and South Vietnam.\n4. **What was the One-Sided Contract System?**\n   An exploitative labour contract in French Vietnamese rubber plantations granting unlimited powers to owners and zero rights to labourers.",
    "exam_tip_hi": "SCERT पाठ 2 व 3 के \"मिलान\" प्रश्न अक्सर सीधे OMR में आते हैं: **नरोत्तम सिंहानुक = कंबोडिया**, **लेनिन की मृत्यु = 1924**, **चेका = पुलिस दस्ता**, **ब्रेस्ट-लिटोवस्क संधि = रूस और जर्मनी**।",
    "exam_tip_en": "Memorise these direct OMR pairs: **Norodom Sihanouk = Cambodia**, **Lenin’s death = 1924**, **Cheka = Police squad**, **Brest-Litovsk = Russia & Germany**.",
    "glossary_terms": [
      {
        "term_hi": "एकतरफा अनुबंध व्यवस्था",
        "term_en": "One-Sided Contract System",
        "pronunciation_hi": "एक-तर-फा अ-नु-बंध व्य-वस्-था",
        "definition_hi": "हिन्द-चीन के बागानों में फ्रांसीसी मालिकों द्वारा मज़दूरों के शोषण हेतु थोपा गया अधिकारहीन श्रम अनुबंध।",
        "definition_en": "Exploitative French plantation labour contract in Indo-China giving workers zero legal rights."
      }
    ],
    "quick_check": {
      "q_hi": "पुस्तक \"द हिस्ट्री ऑफ द लॉस ऑफ वियतनाम\" किसने लिखी थी?",
      "q_en": "Who wrote the book \"The History of the Loss of Vietnam\"?",
      "answer_hi": "फान बोई चाऊ (Phan Boi Chau) ने।",
      "answer_en": "Phan Boi Chau."
    }
  },
  {
    "id": "sst6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "कार्ल मार्क्स, लेनिन की नई आर्थिक नीति (NEP 1921), अंकोरवाट मंदिर और हो-ची-मिन्ह — ये चार टॉपिक बिहार बोर्ड इतिहास के सबसे भरोसेमंद अंक-दाता हैं!",
    "analogy_en": "Karl Marx, Lenin’s NEP (1921), Angkor Wat, and Ho Chi Minh are four of the highest-frequency scoring topics in BSEB History!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 इतिहास PYQ मास्टर बैंक (2018–2025) — समाजवाद व हिन्द-चीन",
      "title_en": "BSEB Class 10 History PYQ Master Bank (2018–2025) — Socialism & Indo-China",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025",
            "1M OMR",
            "दास कैपिटल का प्रकाशन किस वर्ष हुआ था?",
            "1867 ई. (लेखक: कार्ल मार्क्स)"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025",
            "1M OMR",
            "In which year was Das Kapital published?",
            "1867 (Author: Karl Marx)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "1M OMR",
            "लेनिन की मृत्यु किस वर्ष हुई थी?",
            "1924 ई. (NEP लागू: 1921 ई.)"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "1M OMR",
            "In which year did Lenin die?",
            "1924 (NEP launched in 1921)"
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024",
            "1M OMR",
            "अंकोरवाट के मंदिर का निर्माण किस शासक ने करवाया था?",
            "सूर्यवर्मन द्वितीय (कंबोडिया, भगवान विष्णु)"
          ],
          "cells_en": [
            "2018, 2022, 2024",
            "1M OMR",
            "Which ruler built Angkor Wat temple?",
            "Suryavarman II (Cambodia, Lord Vishnu)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025",
            "1M OMR",
            "मार्च 1946 में फ्रांस और वियतनाम के बीच होने वाला समझौता क्या कहलाता है?",
            "हनोई समझौता (Hanoi Accord)"
          ],
          "cells_en": [
            "2020, 2022, 2025",
            "1M OMR",
            "What is the March 1946 France-Vietnam pact called?",
            "Hanoi Accord"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "2M लघु",
            "रूसी क्रांति के किन्हीं दो कारणों को लिखें।",
            "(1) ज़ार की निरंकुशता व अयोग्यता, (2) किसानों-मज़दूरों की दयनीय दशा व प्रथम विश्व युद्ध में हार।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "2M Short",
            "Write any two causes of the Russian Revolution.",
            "(1) Autocracy of Tsar Nicholas II, (2) Peasant/worker misery & WWI defeats."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "4M/5M दीर्घ",
            "लेनिन की नई आर्थिक नीति (NEP 1921) की मुख्य विशेषताएँ लिखें।",
            "पृष्ठभूमि + 4 प्रावधान: निश्चित कृषि कर, छोटे निजी उद्योग (<20 श्रमिक), निजी संपत्ति सीमित, विदेशी पूँजी व बैंकिंग सुधार।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "4M/5M Long",
            "Explain features of Lenin’s NEP (1921).",
            "Background + fixed crop tax, small private mills (<20 workers), limited foreign capital & banking reforms."
          ]
        }
      ]
    },
    "concept_md_hi": "### अतिरिक्त 2-अंकीय व 5-अंकीय BSEB मॉडल उत्तर\n- **हो-ची-मिन्ह के विषय में संक्षिप्त टिप्पणी (BSEB 2021, 2023):** हो-ची-मिन्ह (शाब्दिक अर्थ — \"पथ प्रदर्शक\", मूल नाम न्युगेन आई क्वोक) वियतनाम के राष्ट्रपिता थे। उन्होंने 1930 में वियतनामी कम्युनिस्ट पार्टी और 1941 में वियत मिन्ह बनाकर फ्रांस व अमेरिका के विरुद्ध स्वतंत्रता संघर्ष का नेतृत्व किया।\n- **अक्टूबर/बोल्शेविक क्रांति (1917) का विश्व पर प्रभाव (BSEB 2022, 2024):** (1) दुनिया में पहली बार सर्वहारा (श्रमिक-किसान) वर्ग की सरकार बनी, (2) विश्व दो वैचारिक गुटों (पूँजीवादी व समाजवादी) में बँट गया, (3) एशिया व अफ्रीका के उपनिवेशों (भारत सहित) में आज़ादी के आंदोलनों को प्रेरणा मिली।",
    "concept_md_en": "### Extra 2-Mark & 5-Mark BSEB Model Answers\n- **Short Note on Ho Chi Minh (BSEB 2021, 2023):** Ho Chi Minh (meaning \"Pathfinder\") was the father of Vietnamese independence who founded the Vietnamese Communist Party (1930) and Viet Minh (1941) to defeat colonial rule.\n- **Global Impact of the 1917 Bolshevik Revolution (BSEB 2022, 2024):** (1) Established the world’s first workers’ and peasants’ state, (2) Divided the world into Capitalist and Socialist blocs, (3) Inspired anti-colonial movements across Asia and Africa.",
    "exam_tip_hi": "रूस के पुराने जूलियन कैलेंडर (13 दिन पीछे) के कारण 25 अक्टूबर 1917 की क्रांति नए ग्रेगोरियन कैलेंडर में **7 नवंबर 1917** थी — इसलिए इसे **अक्टूबर क्रांति या नवंबर क्रांति** दोनों कहा जाता है!",
    "exam_tip_en": "Because Russia’s old Julian calendar was 13 days behind, the 25 October 1917 Revolution fell on **7 November 1917** — hence it is called both the **October and November Revolution**!",
    "glossary_terms": [
      {
        "term_hi": "नई आर्थिक नीति (NEP 1921)",
        "term_en": "New Economic Policy (NEP 1921)",
        "pronunciation_hi": "न-ई आर-थिक नी-ति",
        "definition_hi": "1921 में लेनिन द्वारा रूसी अर्थव्यवस्था को संकट से उबारने हेतु लागू व्यावहारिक मिश्रित सुधार नीति।",
        "definition_en": "Pragmatic 1921 mixed economic reform introduced by Lenin to revive post-war Russia."
      }
    ],
    "quick_check": {
      "q_hi": "1917 की बोल्शेविक क्रांति को \"अक्टूबर क्रांति\" और \"नवंबर क्रांति\" दोनों क्यों कहते हैं?",
      "q_en": "Why is the 1917 Bolshevik Revolution called both the October and November Revolution?",
      "answer_hi": "पुराने रूसी (जूलियन) कैलेंडर में तिथि 25 अक्टूबर 1917 थी, जो नए अंतर्राष्ट्रीय कैलेंडर में 7 नवंबर 1917 थी।",
      "answer_en": "Under Russia’s old Julian calendar it was 25 October 1917, equal to 7 November 1917 in the modern calendar."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1848 / 1867",
      "fact_hi": "कार्ल मार्क्स का साम्यवादी घोषणापत्र (1848) व दास कैपिटल (1867 = समाजवादियों की बाइबिल)।",
      "fact_en": "Karl Marx’s Communist Manifesto (1848) & Das Kapital (1867 = Bible of Socialists)."
    },
    {
      "tag": "1861 / 1905",
      "fact_hi": "रूस में कृषक दास प्रथा अंत (1861) तथा खूनी रविवार (9 जनवरी 1905)।",
      "fact_en": "Russian serfdom abolished (1861) & Bloody Sunday (9 Jan 1905)."
    },
    {
      "tag": "Nov 1917",
      "fact_hi": "लेनिन के नेतृत्व में रूसी बोल्शेविक क्रांति; ट्रॉट्स्की = लाल सेना; चेका = पुलिस दस्ता।",
      "fact_en": "Russian Bolshevik Revolution (Lenin); Trotsky = Red Army; Cheka = police squad."
    },
    {
      "tag": "1921 / 1924",
      "fact_hi": "लेनिन की नई आर्थिक नीति NEP (1921) तथा लेनिन की मृत्यु (1924)।",
      "fact_en": "Lenin’s New Economic Policy NEP (1921) and Lenin’s death (1924)."
    },
    {
      "tag": "अंकोरवाट",
      "fact_hi": "कंबोडिया में 12वीं सदी में राजा सूर्यवर्मन द्वितीय द्वारा निर्मित विष्णु मंदिर।",
      "fact_en": "Angkor Wat temple in Cambodia built by King Suryavarman II (Lord Vishnu)."
    },
    {
      "tag": "1954 / 1975",
      "fact_hi": "दियन बियन फू व जेनेवा समझौता (1954) → वियतनाम का पूर्ण एकीकरण (1975)।",
      "fact_en": "Dien Bien Phu & Geneva Accord (1954) → Complete Vietnam Unification (1975)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "लाल कुर्ती सेना (गैरीबाल्डी) और लाल सेना (ट्रॉट्स्की) को आपस में मिला देना।",
      "mistake_en": "Confusing Red Shirts (Garibaldi) with Red Army (Trotsky).",
      "fix_hi": "लाल कुर्ती (Red Shirts) = गैरीबाल्डी (इटली); लाल सेना (Red Army) = ट्रॉट्स्की (रूस)!",
      "fix_en": "Red Shirts = Garibaldi (Italy); Red Army = Leon Trotsky (Russia)!"
    },
    {
      "mistake_hi": "अंकोरवाट मंदिर को वियतनाम या लाओस में लिख देना।",
      "mistake_en": "Placing Angkor Wat temple in Vietnam or Laos.",
      "fix_hi": "अंकोरवाट मंदिर कंबोडिया में है (राजा सूर्यवर्मन द्वितीय, 12वीं सदी)।",
      "fix_en": "Angkor Wat is strictly in Cambodia (built by Suryavarman II)."
    },
    {
      "mistake_hi": "लेनिन की नई आर्थिक नीति (1921) और लेनिन की मृत्यु (1924) के वर्ष उलट देना।",
      "mistake_en": "Swapping Lenin’s NEP year (1921) with Lenin’s death year (1924).",
      "fix_hi": "पहले 1921 में NEP लागू की, फिर 3 साल बाद 1924 में लेनिन की मृत्यु हुई।",
      "fix_en": "First NEP in 1921, then Lenin died 3 years later in 1924."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "कार्ल मार्क्स (दास कैपिटल) एवं रूसी क्रांति के कारण",
      "topic_en": "Karl Marx (Das Kapital) & Causes of Russian Revolution",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "लेनिन की नई आर्थिक नीति (NEP 1921) व खूनी रविवार",
      "topic_en": "Lenin’s NEP (1921) & Bloody Sunday",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अंकोरवाट मंदिर, कोलोन व हिन्द-चीन में फ्रांसीसी उपनिवेश",
      "topic_en": "Angkor Wat, Colons & French Indo-China",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "हो-ची-मिन्ह मार्ग, जेनेवा समझौता (1954) व माई ली हत्याकांड",
      "topic_en": "Ho Chi Minh Trail, Geneva Accord & My Lai",
      "years": [
        "2020",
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
  'bseb-10-sst-ch6',
  3,
  'विद्यार्थी वैज्ञानिक समाजवाद व 1917 की रूसी क्रांति के कारण-परिणाम समझेंगे, लेनिन की NEP (1921) का विश्लेषण करेंगे तथा हिन्द-चीन के राष्ट्रीय आंदोलन व वियतनाम एकीकरण को स्पष्ट कर सकेंगे।',
  'Students will explain scientific socialism, causes and results of the 1917 Russian Revolution, Lenin’s NEP (1921), and Indo-China’s struggle up to Vietnam’s unification.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "समाजवाद, कार्ल मार्क्स व 1905–1917 रूसी क्रांति",
    "phase_en": "Socialism, Karl Marx & 1905–1917 Russian Revolution",
    "teacher_action_hi": "कारखाने के मालिक-मज़दूर उदाहरण से समाजवाद समझाएँ, फिर 1867 दास कैपिटल, 1905 खूनी रविवार व नवंबर 1917 बोल्शेविक क्रांति की समय-रेखा बनाएँ।",
    "teacher_action_en": "Explain socialism via a factory analogy, then chart 1867 Das Kapital, 1905 Bloody Sunday, and Nov 1917 Bolshevik Revolution.",
    "student_check_hi": "पूछें: रूस में ज़ार का अर्थ क्या था और दास कैपिटल किसने लिखी?",
    "student_check_en": "Ask: What did Tsar mean in Russia, and who authored Das Kapital?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "लेनिन की NEP (1921), ट्रॉट्स्की व हिन्द-चीन का परिचय",
    "phase_en": "Lenin’s NEP (1921), Trotsky & Intro to Indo-China",
    "teacher_action_hi": "NEP के 4 बिंदु लिखवाएँ, फिर एशिया के मानचित्र पर वियतनाम-लाओस-कंबोडिया और अंकोरवाट मंदिर दिखाएँ।",
    "teacher_action_en": "List NEP’s 4 reforms, then locate Vietnam, Laos, Cambodia, and Angkor Wat on Asia’s map.",
    "student_check_hi": "पूछें: लाल सेना व लाल कुर्ती में क्या अंतर है और अंकोरवाट मंदिर कहाँ है?",
    "student_check_en": "Ask: Distinguish Red Army vs Red Shirts, and locate Angkor Wat."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "हो-ची-मिन्ह, दियन बियन फू (1954), माई ली व 1975 एकीकरण",
    "phase_en": "Ho Chi Minh, Dien Bien Phu (1954), My Lai & 1975 Unification",
    "teacher_action_hi": "हो-ची-मिन्ह मार्ग, जेनेवा समझौता (1954), नापाम/एजेंट ऑरेंज और 1975 वियतनाम एकीकरण को कहानी के रूप में समझाएँ।",
    "teacher_action_en": "Narrate the Ho Chi Minh Trail, 1954 Geneva Accord, Napalm/Agent Orange, and 1975 reunification.",
    "student_check_hi": "पूछें: 1954 में किस युद्ध में फ्रांस हारा और वियतनाम एकीकरण कब हुआ?",
    "student_check_en": "Ask: Which 1954 battle defeated France, and when was Vietnam reunified?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "रूसी क्रांति के बोर्ड बिंदु",
    "heading_en": "Russian Revolution Board Keys",
    "points_hi": [
      "कार्ल मार्क्स (जन्म: जर्मनी 1818) → दास कैपिटल (1867 = समाजवादियों की बाइबिल)",
      "1861 = कृषक दास प्रथा अंत | 9 जनवरी 1905 = खूनी रविवार | नवंबर 1917 = बोल्शेविक क्रांति",
      "लाल सेना = ट्रॉट्स्की | चेका = पुलिस दस्ता | NEP = 1921 (लेनिन) | लेनिन मृत्यु = 1924"
    ],
    "points_en": [
      "Karl Marx (Germany 1818) → Das Kapital (1867 = Bible of Socialists)",
      "1861 = Serfdom ended | 9 Jan 1905 = Bloody Sunday | Nov 1917 = Bolshevik Revolution",
      "Red Army = Trotsky | Cheka = Police | NEP = 1921 (Lenin) | Lenin died = 1924"
    ]
  },
  {
    "heading_hi": "हिन्द-चीन के बोर्ड बिंदु",
    "heading_en": "Indo-China Board Keys",
    "points_hi": [
      "हिन्द-चीन = वियतनाम + लाओस + कंबोडिया | प्रथम व्यापारी = पुर्तगाली | कोलोन = फ्रांसीसी नागरिक",
      "अंकोरवाट मंदिर = कंबोडिया (राजा सूर्यवर्मन द्वितीय, भगवान विष्णु)",
      "1954 = दियन बियन फू व जेनेवा समझौता | 1968 = माई ली हत्याकांड | 1975 = वियतनाम एकीकरण"
    ],
    "points_en": [
      "Indo-China = Vietnam + Laos + Cambodia | First traders = Portuguese | Colons = French settlers",
      "Angkor Wat = Cambodia (King Suryavarman II, Lord Vishnu)",
      "1954 = Dien Bien Phu & Geneva Accord | 1968 = My Lai | 1975 = Vietnam Unified"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "भ्रम निवारण खेल — रूस बनाम इटली बनाम हिन्द-चीन",
    "title_en": "Confusion-Buster Quiz — Russia vs Italy vs Indo-China",
    "materials_hi": "ब्लैकबोर्ड पर 3 स्तंभ व चॉक",
    "materials_en": "3 blackboard columns and chalk",
    "steps_hi": "छात्रों से लाल कुर्ती, लाल सेना, चेका, कोलोन, कार्बोनरी व वियत मिन्ह को सही देश के स्तंभ में लिखवाएँ।",
    "steps_en": "Have students place Red Shirts, Red Army, Cheka, Colons, Carbonari, and Viet Minh under the right country."
  },
  {
    "title_hi": "तिथि-कड़ी अभ्यास",
    "title_en": "Chronology Chain Drill",
    "materials_hi": "कागज़ की पर्चियाँ (1867, 1905, 1917, 1921, 1954, 1975)",
    "materials_en": "Paper slips (1867, 1905, 1917, 1921, 1954, 1975)",
    "steps_hi": "6 विद्यार्थी अपनी तिथि की मुख्य घटना एक वाक्य में सुनाएँ और अगली तिथि वाले साथी को बुलाएँ।",
    "steps_en": "6 students state their year’s milestone in one sentence and pass the baton chronologically."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "खूनी रविवार, चेका, कोलोन और अंकोरवाट मंदिर पर 2-2 वाक्य लिखें।",
    "task_en": "Write 2 sentences each on Bloody Sunday, Cheka, Colons, and Angkor Wat."
  },
  {
    "level": "BOARD",
    "task_hi": "लेनिन की नई आर्थिक नीति (1921) के 4 प्रमुख प्रावधान व हो-ची-मिन्ह मार्ग का महत्व लिखें।",
    "task_en": "Write 4 features of Lenin’s NEP (1921) and the importance of the Ho Chi Minh Trail."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "1917 की रूसी क्रांति के 4 कारणों एवं विश्व इतिहास पर इसके प्रभावों का 150 शब्दों में वर्णन करें।",
    "task_en": "Write a 150-word structured answer on causes and global impact of the 1917 Russian Revolution."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र लाल सेना (रूस) का संस्थापक लेनिन या गैरीबाल्डी को लिख देते हैं।",
    "misconception_en": "Students credit Lenin or Garibaldi with forming the Red Army.",
    "correction_hi": "लाल सेना (Red Army) = लियोन ट्रॉट्स्की (रूस); लाल कुर्ती = गैरीबाल्डी (इटली)।",
    "correction_en": "Red Army = Leon Trotsky (Russia); Red Shirts = Garibaldi (Italy)."
  },
  {
    "misconception_hi": "विद्यार्थी समझते हैं कि हिन्द-चीन में भारत और चीन देश शामिल हैं।",
    "misconception_en": "Students think Indo-China literally consists of India and China.",
    "correction_hi": "स्पष्ट करें कि हिन्द-चीन में वियतनाम, लाओस और कंबोडिया आते हैं (भारत व चीन के सांस्कृतिक प्रभाव के कारण यह नाम पड़ा)।",
    "correction_en": "Clarify that Indo-China comprises Vietnam, Laos, and Cambodia — named for Indian & Chinese cultural influence."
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
    '10000014-0006-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Das Kapital Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"दास कैपिटल" किसने लिखी, कब प्रकाशित हुई और इसे किस नाम से जाना जाता है?',
    'Who wrote "Das Kapital", when was it published, and what is it famously called?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"दास कैपिटल\" के लेखक, प्रकाशन वर्ष और इसके प्रसिद्ध उपनाम बताएँ।",
  "front_en": "Name the author, publication year, and famous title of \"Das Kapital\".",
  "back_hi": "लेखक: कार्ल मार्क्स (जन्म: जर्मनी, 1818) · प्रकाशन वर्ष: 1867 ई. · उपनाम: \"समाजवादियों की बाइबिल\"।",
  "back_en": "Author: Karl Marx (born Germany, 1818) · Year: 1867 · Famous title: \"Bible of Socialists\".",
  "pronunciation_hi": "दास कै-पि-टल",
  "mnemonic_hi": "1867 कार्ल मार्क्स की दास कैपिटल = समाजवादियों की बाइबिल!",
  "mnemonic_en": "1867 Karl Marx’s Das Kapital = Bible of Socialists!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Angkor Wat Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'अंकोरवाट का मंदिर कहाँ स्थित है और इसे किस शासक ने बनवाया था?',
    'Where is Angkor Wat temple located and which ruler built it?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विश्व प्रसिद्ध अंकोरवाट मंदिर किस देश में है, किसने बनवाया और यह किस देवता को समर्पित है?",
  "front_en": "In which nation is Angkor Wat located, who built it, and to which deity is it dedicated?",
  "back_hi": "देश: कंबोडिया · निर्माता: 12वीं सदी में कंबुज के राजा सूर्यवर्मन द्वितीय · देवता: भगवान विष्णु।",
  "back_en": "Country: Cambodia · Builder: 12th-century King Suryavarman II · Deity: Lord Vishnu.",
  "pronunciation_hi": "अं-कोर-वाट मं-दिर",
  "mnemonic_hi": "कंबोडिया + सूर्यवर्मन द्वितीय + भगवान विष्णु = अंकोरवाट!",
  "mnemonic_en": "Cambodia + Suryavarman II + Lord Vishnu = Angkor Wat!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Socialism & IndoChina Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'रूसी क्रांति और हिन्द-चीन के प्रमुख व्यक्तित्वों व शब्दों का सही मिलान करें:',
    'Match key figures and terms from Russian Revolution and Indo-China accurately:',
    NULL, NULL,
    'ट्रॉट्स्की ने लाल सेना बनाई, टॉलस्टॉय ने वार एंड पीस लिखी, कोलोन फ्रांसीसी नागरिक थे और सिंहानुक कंबोडिया के शासक थे।', 'Link Trotsky to Red Army, Tolstoy to War and Peace, Colons to French settlers, and Sihanouk to Cambodia.',
    'ट्रॉट्स्की = लाल सेना, लियो टॉलस्टॉय = वार एंड पीस, कोलोन = हिन्द-चीन में बसे फ्रांसीसी, नरोत्तम सिंहानुक = कंबोडिया के शासक।', 'Trotsky = Red Army, Leo Tolstoy = War and Peace, Colons = French settlers, Norodom Sihanouk = Cambodia ruler.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "व्यक्ति / शब्द को उसके सटीक तथ्य से मिलाएँ",
  "instruction_en": "Match each figure or term with its exact historical fact",
  "pairs": [
    {
      "id": "r1",
      "left_hi": "लियोन ट्रॉट्स्की",
      "left_en": "Leon Trotsky",
      "right_hi": "लाल सेना (Red Army) का गठन",
      "right_en": "Founder of the Red Army"
    },
    {
      "id": "r2",
      "left_hi": "लियो टॉलस्टॉय",
      "left_en": "Leo Tolstoy",
      "right_hi": "वार एंड पीस के लेखक",
      "right_en": "Author of War and Peace"
    },
    {
      "id": "r3",
      "left_hi": "कोलोन (Colons)",
      "left_en": "Colons",
      "right_hi": "हिन्द-चीन में बसे फ्रांसीसी नागरिक",
      "right_en": "French citizens settled in Indo-China"
    },
    {
      "id": "r4",
      "left_hi": "नरोत्तम सिंहानुक",
      "left_en": "Norodom Sihanouk",
      "right_hi": "कंबोडिया के शासक",
      "right_en": "Ruler of Cambodia"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch6', 'NEP Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'लेनिन की नई आर्थिक नीति (NEP) से संबंधित शुद्ध ऐतिहासिक वाक्य क्रम में जोड़ें:',
    'Order the tokens to form the accurate historical statement on Lenin’s NEP:',
    NULL, NULL,
    'लेनिन ने 1921 ई. में रूस की अर्थव्यवस्था सुधारने हेतु नई आर्थिक नीति लागू की।', 'Lenin launched the New Economic Policy in 1921 to revive Russia’s economy.',
    'लेनिन ने 1921 में रूस में नई आर्थिक नीति लागू की।', 'Lenin introduced the New Economic Policy in Russia in 1921.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लेनिन की नई आर्थिक नीति का सही वाक्य क्रम में बनाएँ",
  "prompt_en": "Assemble the exact sentence on Lenin’s New Economic Policy",
  "grammar_formula": "नेता + वर्ष + स्थान + नीति + क्रिया",
  "tokens": [
    "लेनिन ने",
    "1921 ई. में",
    "रूस में",
    "नई आर्थिक नीति",
    "लागू की"
  ],
  "distractors": [
    "1924 ई. में",
    "स्टालिन ने",
    "रक्त और लौह"
  ],
  "correct_sentence": "लेनिन ने 1921 ई. में रूस में नई आर्थिक नीति लागू की",
  "pronunciation_hi": "ले-निन ने उन-नीस सौ इक्-कीस ईस-वी में रूस में न-ई आर-थिक नी-ति ला-गू की"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Geneva Accord Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'जेनेवा समझौता (1954) का परिणाम बताने वाला सही वाक्य क्रम में जोड़ें:',
    'Arrange the tokens to form the accurate sentence on the Geneva Accord (1954):',
    NULL, NULL,
    'मई 1954 के समझौते ने वियतनाम को अस्थायी रूप से दो भागों में बाँटा था।', 'The May 1954 accord temporarily divided Vietnam into two parts.',
    '1954 के जेनेवा समझौते ने वियतनाम को दो हिस्सों में बाँट दिया।', 'The 1954 Geneva Accord divided Vietnam into two parts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जेनेवा समझौते का शुद्ध ऐतिहासिक कथन क्रम में सजाएँ",
  "prompt_en": "Order the tokens to state the exact outcome of the Geneva Accord",
  "grammar_formula": "वर्ष + समझौता + देश + परिणाम",
  "tokens": [
    "1954 के",
    "जेनेवा समझौते ने",
    "वियतनाम को",
    "दो भागों में",
    "बाँट दिया"
  ],
  "distractors": [
    "1975 के",
    "हनोई समझौते ने",
    "कंबोडिया को"
  ],
  "correct_sentence": "1954 के जेनेवा समझौते ने वियतनाम को दो भागों में बाँट दिया",
  "pronunciation_hi": "उन-नीस सौ चौ-वन के जे-ने-वा स-म-झौ-ते ने वि-य-त-नाम को दो भा-गों में बाँट दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Lenin NEP Scenario', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    '1921 में गृहयुद्ध से तबाह रूसी अर्थव्यवस्था को बचाने के लिए लेनिन द्वारा अपनाया गया सबसे व्यावहारिक कदम चुनें:',
    'Select the practical step taken by Lenin in 1921 to rescue Russia’s war-torn economy:',
    NULL, NULL,
    'किसानों से सारा अनाज ज़बरन लेने से उत्पादन गिर गया था — लेनिन ने "नई आर्थिक नीति" में क्या बदला?', 'Forced grain seizure caused output to collapse — what did Lenin change under the NEP?',
    'लेनिन ने 1921 की नई आर्थिक नीति (NEP) के तहत किसानों से जबरन अनाज लेना बंद कर निश्चित कर लगाया और 20 से कम मज़दूरों वाले छोटे उद्योग निजी हाथों में चलाने की छूट दी।', 'Under NEP (1921), Lenin replaced forced grain requisition with a fixed tax and allowed small private workshops (<20 workers) to revive production.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "मॉस्को आर्थिक संकट परिषद (1921 — लेनिन का निर्णय)",
  "scene_title_en": "Moscow Economic Crisis Council (1921 — Lenin’s Decision)",
  "prompt_hi": "1921 में युद्ध साम्यवाद के कारण किसान अनाज कम उगा रहे हैं और कारखाने ठप हैं। अर्थव्यवस्था को पटरी पर लाने हेतु लेनिन का सही ऐतिहासिक कदम क्या था?",
  "prompt_en": "In 1921, grain output has plummeted and factories stand idle under War Communism. Which historic policy did Lenin launch to revive Russia?",
  "scene_diagram": {
    "type": "FLOWCHART",
    "title_hi": "1921 रूसी आर्थिक संकट → लेनिन की नीति",
    "title_en": "1921 Russian Crisis → Lenin’s Reform",
    "direction": "LR",
    "steps": [
      {
        "id": "np1",
        "label_hi": "संकट (1920–21)",
        "label_en": "Crisis (1920–21)",
        "detail_hi": "अनाज उत्पादन गिरा, अकाल",
        "detail_en": "Output fell, severe famine",
        "accent": "slate"
      },
      {
        "id": "np2",
        "label_hi": "लेनिन का सुधार",
        "label_en": "Lenin’s Reform",
        "detail_hi": "नई आर्थिक नीति (NEP 1921)",
        "detail_en": "New Economic Policy (1921)",
        "accent": "amber"
      },
      {
        "id": "np3",
        "label_hi": "परिणाम",
        "label_en": "Result",
        "detail_hi": "कृषि व उद्योग पुनः जीवित",
        "detail_en": "Farms & mills recovered",
        "accent": "emerald"
      }
    ],
    "edges": [
      {
        "from": "np1",
        "to": "np2"
      },
      {
        "from": "np2",
        "to": "np3"
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "ज़ार निकोलस द्वितीय को पुनः सम्राट घोषित कर देना",
      "label_en": "Restoring Tsar Nicholas II as absolute emperor"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "सभी छोटे किसानों की पूरी फसल बिना मुआवज़े ज़ब्त करना",
      "label_en": "Confiscating 100% of every farmer’s harvest without relief"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "सभी कारखाने बंद कर केवल जर्मनी से भोजन आयात करना",
      "label_en": "Closing all factories and relying solely on German food imports"
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "निश्चित कृषि कर लगाना व छोटे निजी उद्योगों को छूट देना (NEP 1921)",
      "label_en": "Introducing a fixed agricultural tax & permitting small private industry (NEP 1921)"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Karl Marx Birth MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'वैज्ञानिक समाजवाद के जनक कार्ल मार्क्स का जन्म कहाँ हुआ था?',
    'Where was Karl Marx, the father of Scientific Socialism, born?',
    $json$[{"key":"A","text_hi":"जर्मनी","text_en":"Germany"},{"key":"B","text_hi":"रूस","text_en":"Russia"},{"key":"C","text_hi":"इंग्लैंड","text_en":"England"},{"key":"D","text_hi":"इटली","text_en":"Italy"}]$json$::jsonb, 'A',
    'उनका जन्म 5 मई 1818 को राइन प्रांत के ट्रियर नगर में हुआ था।', 'He was born on 5 May 1818 in Trier in the Rhine province.',
    'कार्ल मार्क्स का जन्म 5 मई 1818 को जर्मनी के राइन प्रांत के ट्रियर नगर में हुआ था।', 'Karl Marx was born on 5 May 1818 in Trier, Germany.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Bolshevik Month MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'रूस में बोल्शेविक क्रांति कब हुई थी?',
    'When did the Bolshevik Revolution take place in Russia?',
    $json$[{"key":"A","text_hi":"फ़रवरी 1917","text_en":"February 1917"},{"key":"B","text_hi":"नवंबर 1917","text_en":"November 1917"},{"key":"C","text_hi":"अप्रैल 1917","text_en":"April 1917"},{"key":"D","text_hi":"जनवरी 1905","text_en":"January 1905"}]$json$::jsonb, 'B',
    'पुराने रूसी कैलेंडर में यह 25 अक्टूबर 1917 और नए कैलेंडर में अगले महीने की 7 तारीख थी।', 'On 25 October 1917 in the old Julian calendar, which was 7th of the following month in the modern calendar.',
    'लेनिन के नेतृत्व में बोल्शेविक क्रांति 7 नवंबर 1917 (नए कैलेंडर के अनुसार) को हुई थी।', 'Led by Vladimir Lenin, the Bolshevik Revolution took place in November 1917 (new calendar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Indo-China Countries MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'हिन्द-चीन क्षेत्र में कौन-से देश आते हैं?',
    'Which countries are included in the Indo-China region?',
    $json$[{"key":"A","text_hi":"चीन, वियतनाम और लाओस","text_en":"China, Vietnam, and Laos"},{"key":"B","text_hi":"हिन्द-चीन, वियतनाम और भारत","text_en":"Indo-China, Vietnam, and India"},{"key":"C","text_hi":"कंबोडिया, वियतनाम और लाओस","text_en":"Cambodia, Vietnam, and Laos"},{"key":"D","text_hi":"कंबोडिया, थाईलैंड और चीन","text_en":"Cambodia, Thailand, and China"}]$json$::jsonb, 'C',
    'ये तीनों दक्षिण-पूर्व एशिया के देश फ्रांस के उपनिवेश थे — इनमें न भारत शामिल है न चीन।', 'These three Southeast Asian nations were French colonies — neither India nor China is part of them.',
    'हिन्द-चीन क्षेत्र में वर्तमान कंबोडिया, वियतनाम और लाओस शामिल हैं।', 'The Indo-China region comprises Cambodia, Vietnam, and Laos.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Angkor Wat MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'अंकोरवाट का मंदिर कहाँ स्थित है?',
    'Where is the Angkor Wat temple situated?',
    $json$[{"key":"A","text_hi":"वियतनाम","text_en":"Vietnam"},{"key":"B","text_hi":"थाईलैंड","text_en":"Thailand"},{"key":"C","text_hi":"लाओस","text_en":"Laos"},{"key":"D","text_hi":"कंबोडिया","text_en":"Cambodia"}]$json$::jsonb, 'D',
    '12वीं शताब्दी में कंबुज के शासक राजा सूर्यवर्मन द्वितीय ने इसे बनवाया था।', 'It was built in the 12th century by King Suryavarman II of Kambuja.',
    'विश्व प्रसिद्ध अंकोरवाट का विष्णु मंदिर कंबोडिया में स्थित है।', 'The world-famous Vishnu temple of Angkor Wat is located in Cambodia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Hanoi Accord MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'मार्च 1946 में फ्रांस एवं वियतनाम के बीच होने वाला समझौता किस नाम से जाना जाता है?',
    'By what name is the March 1946 agreement between France and Vietnam known?',
    $json$[{"key":"A","text_hi":"हनोई समझौता","text_en":"Hanoi Accord"},{"key":"B","text_hi":"जेनेवा समझौता","text_en":"Geneva Accord"},{"key":"C","text_hi":"पेरिस समझौता","text_en":"Paris Accord"},{"key":"D","text_hi":"ब्रेस्ट-लिटोवस्क संधि","text_en":"Treaty of Brest-Litovsk"}]$json$::jsonb, 'A',
    'यह समझौता उत्तरी वियतनाम की राजधानी के नाम पर जाना जाता है (जेनेवा समझौता 1954 में हुआ था)।', 'Named after the capital of North Vietnam (whereas Geneva Accord happened in 1954).',
    '6 मार्च 1946 को फ्रांस और वियतनाम के बीच "हनोई समझौता" हुआ था, जिसमें फ्रांस ने वियतनाम को स्वतंत्र गणराज्य माना।', 'The March 1946 pact between France and Vietnam is known as the "Hanoi Accord".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Russia Serfdom MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'रूस में कृषक दास प्रथा का अंत किस वर्ष हुआ था?',
    'In which year was serfdom abolished in Russia?',
    $json$[{"key":"A","text_hi":"1862 ई.","text_en":"1862"},{"key":"B","text_hi":"1861 ई.","text_en":"1861"},{"key":"C","text_hi":"1863 ई.","text_en":"1863"},{"key":"D","text_hi":"1864 ई.","text_en":"1864"}]$json$::jsonb, 'B',
    'ज़ार अलेक्जेंडर द्वितीय ने 1860 के दशक के पहले ही वर्ष में यह सुधार किया।', 'Tsar Alexander II passed this reform in the very first year of the 1860s.',
    '1861 ई. में ज़ार अलेक्जेंडर द्वितीय ने रूस में कृषक दास प्रथा समाप्त की थी।', 'Tsar Alexander II abolished serfdom in Russia in 1861.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch6', 'IndoChina First Traders MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'हिन्द-चीन पहुँचने वाले प्रथम यूरोपीय व्यापारी कौन थे?',
    'Who were the first European traders to reach Indo-China?',
    $json$[{"key":"A","text_hi":"इंग्लैंडवासी","text_en":"English"},{"key":"B","text_hi":"फ्रांसीसी","text_en":"French"},{"key":"C","text_hi":"पुर्तगाली","text_en":"Portuguese"},{"key":"D","text_hi":"डच","text_en":"Dutch"}]$json$::jsonb, 'C',
    'भारत की ही तरह हिन्द-चीन में भी सबसे पहले वास्को डी गामा के देश के व्यापारी पहुँचे थे।', 'Just as in India, traders from Vasco da Gama’s nation arrived first in Indo-China.',
    'हिन्द-चीन पहुँचने वाले प्रथम यूरोपीय व्यापारी पुर्तगाली (1510 में मलक्का केंद्र बनाकर) थे।', 'The Portuguese were the first European traders to reach Indo-China.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Hoa Hao Movement MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'वियतनाम में 1939 ई. में शुरू हुआ "हुआ-हुआ आंदोलन" किस प्रकृति का था?',
    'What was the nature of the "Hoa Hao Movement" started in Vietnam in 1939?',
    $json$[{"key":"A","text_hi":"केवल धार्मिक","text_en":"Purely religious"},{"key":"B","text_hi":"केवल आर्थिक","text_en":"Purely economic"},{"key":"C","text_hi":"साम्राज्यवाद समर्थक","text_en":"Pro-imperialist"},{"key":"D","text_hi":"क्रांतिकारी-धार्मिक","text_en":"Revolutionary-religious"}]$json$::jsonb, 'D',
    'इसके नेता हुइन्ह फु सो ने धार्मिक सुधार के साथ उपनिवेशवाद का क्रांतिकारी विरोध जोड़ा।', 'Its leader Huynh Phu So blended religious reform with revolutionary anti-colonial resistance.',
    '1939 ई. में हुइन्ह फु सो के नेतृत्व में चला हुआ-हुआ आंदोलन एक क्रांतिकारी-धार्मिक प्रकृति का आंदोलन था।', 'Led by Huynh Phu So in 1939, the Hoa Hao Movement was revolutionary-religious in nature.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Bloody Sunday 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    '"खूनी रविवार" (Bloody Sunday) क्या है? संक्षेप में लिखें।',
    'What is "Bloody Sunday"? Explain briefly.',
    NULL, NULL,
    'तिथि (9 जनवरी 1905), स्थान (सेंट पीटर्सबर्ग), "रोटी दो" नारा और ज़ार की सेना की गोलीबारी लिखें।', 'Mention 9 Jan 1905, St. Petersburg, "Give us bread" march, and firing by Tsar’s troops.',
    NULL, NULL,
    'रूस-जापान युद्ध (1904–05) में हार व भुखमरी से त्रस्त निहत्थे रूसी मज़दूर **9 जनवरी 1905** (नए कैलेंडर से 22 जनवरी) को **"रोटी दो"** के नारे लगाते हुए सेंट पीटर्सबर्ग के महल की ओर शांतिपूर्ण प्रदर्शन करने पहुँचे। ज़ार की सेना ने उन पर अंधाधुंध गोलियाँ चला दीं जिसमें हज़ारों लोग मारे गए व घायल हुए। उस दिन रविवार था, अतः इतिहास में इसे **"खूनी रविवार"** कहा गया।', 'On **Sunday, 9 January 1905** (22 Jan new style), starving Russian workers marched peacefully toward the Tsar’s palace in St. Petersburg chanting **"Give us bread"**. The Tsar’s troops opened fire on the unarmed crowd, killing and wounding hundreds. Because it occurred on a Sunday, it became infamous as **"Bloody Sunday"**.',
    $json$[{"cue_hi":"9 जनवरी 1905 (सेंट पीटर्सबर्ग, रविवार)","cue_en":"9 Jan 1905 (St. Petersburg, Sunday)"},{"cue_hi":"\"रोटी दो\" जुलूस पर ज़ार की सेना की गोलीबारी","cue_en":"Tsarist troops fired on \"Give us bread\" marchers"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"9 जनवरी 1905, सेंट पीटर्सबर्ग व निहत्थे मज़दूरों के जुलूस का उल्लेख","criterion_en":"States 9 Jan 1905, St. Petersburg & unarmed workers’ march"},{"step_no":2,"marks":1,"criterion_hi":"ज़ार की सेना द्वारा गोलीबारी व \"खूनी रविवार\" नामकरण का कारण","criterion_en":"Explains Tsarist firing and why it was named Bloody Sunday"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0006-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch6', 'Lenin NEP 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'लेनिन की नई आर्थिक नीति (NEP, 1921) क्या थी? इसकी प्रमुख विशेषताओं एवं महत्व का वर्णन करें।',
    'What was Lenin’s New Economic Policy (NEP, 1921)? Describe its key features and significance.',
    NULL, NULL,
    '4 शीर्षक बनाएँ: (1) पृष्ठभूमि (1921), (2) कृषि सुधार, (3) औद्योगिक व व्यापारिक छूट, (4) ऐतिहासिक महत्व।', 'Use 4 headings: Background (1921), Agricultural Reform, Industrial/Trade Concessions, and Historical Significance.',
    NULL, NULL,
    '**1. पृष्ठभूमि:** 1917 की बोल्शेविक क्रांति और गृहयुद्ध के बाद रूस की अर्थव्यवस्था चरमरा गई थी। उत्पादन गिरने और अकाल से निपटने हेतु **लेनिन ने 1921 में नई आर्थिक नीति (NEP)** लागू की, जो मार्क्सवादी सिद्धांतों से अस्थायी व्यावहारिक समझौता थी।

**2. कृषि क्षेत्र में सुधार:** किसानों से जबरन अनाज छीनना बंद कर एक **निश्चित कृषि कर** लगाया गया। शेष उपज को किसान बाज़ार में स्वतंत्र रूप से बेच सकते थे और ज़मीन पर व्यवहारिक अधिकार मिला।

**3. उद्योग, व्यापार एवं बैंकिंग:** 20 से कम मज़दूरों वाले छोटे कारखानों को **निजी हाथों** में चलाने की छूट दी गई, व्यक्तिगत संपत्ति को सीमित मान्यता मिली, विदेशी पूँजी को नियंत्रित आमंत्रण दिया गया और राज्य के विभिन्न बैंक खोले गए।

**4. ऐतिहासिक महत्व:** NEP से रूस में कृषि और औद्योगिक उत्पादन तेज़ी से बढ़ा, अकाल समाप्त हुआ और सोवियत संघ की अर्थव्यवस्था मज़बूत आधार पर खड़ी हो सकी।', '**1. Background:** After the 1917 Revolution and Civil War, Russia faced famine and collapsing production. In **1921, Lenin launched the New Economic Policy (NEP)** as a pragmatic temporary compromise to rebuild the economy.

**2. Agricultural Reforms:** Forced grain requisition ended; peasants paid a **fixed tax** and were permitted to sell surplus produce freely in the open market.

**3. Industry, Trade & Banking:** Small industries employing fewer than 20 workers were returned to **private management**, limited private trade and foreign capital were invited, and new state banks revived finance.

**4. Significance:** NEP rapidly boosted food and industrial output, ended famine, and stabilized the early USSR economy.',
    $json$[{"cue_hi":"1921 में लेनिन द्वारा लागू व्यावहारिक नीति","cue_en":"Launched by Lenin in 1921"},{"cue_hi":"जबरन अनाज बंद → निश्चित कर + शेष अनाज बिक्री की छूट","cue_en":"Fixed crop tax + surplus market sale"},{"cue_hi":"20 से कम श्रमिक वाले छोटे उद्योग निजी हाथों में + बैंक सुधार","cue_en":"Small private workshops (<20 workers) + banks"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"1921 में NEP लागू करने की पृष्ठभूमि व उद्देश्य","criterion_en":"Explains 1921 background and purpose of NEP"},{"step_no":2,"marks":1.5,"criterion_hi":"कृषि सुधार (निश्चित कर व अतिरिक्त उपज बिक्री)","criterion_en":"Covers fixed agricultural tax & free surplus sale"},{"step_no":3,"marks":1.5,"criterion_hi":"छोटे निजी उद्योग (<20 श्रमिक), विदेशी पूँजी व बैंकिंग सुधार","criterion_en":"Covers small private industry, foreign capital & banking"},{"step_no":4,"marks":1,"criterion_hi":"रूसी अर्थव्यवस्था के पुनरुद्धार में महत्व","criterion_en":"Highlights role in Soviet economic recovery"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-10-SST-CH7 — Industrialization, Urbanization, Globalization & Print Culture
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: औद्योगीकरण, शहरीकरण, भूमंडलीकरण व प्रेस",
  "title_en": "30-Second Mindmap: Industrialization, Urbanization, Globalization & Print",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst7-root",
    "label_hi": "आधुनिक विश्व व प्रेस-संस्कृति",
    "label_en": "Modern World & Print Culture",
    "subtitle_hi": "औद्योगीकरण, शहरीकरण, भूमंडलीकरण एवं मुद्रण क्रांति",
    "subtitle_en": "Industry, Cities, Global Trade & Printing Revolution"
  },
  "branches": [
    {
      "id": "sst7-b1",
      "label_hi": "1. औद्योगीकरण व भारतीय कारखाने",
      "label_en": "1. Industrialization & Indian Mills",
      "color": "#B45309",
      "children": [
        {
          "id": "sst7-b1a",
          "label_hi": "स्पिनिंग जेनी (1764/1770, हारग्रीव्स), सेफ्टी लैंप (हम्फ्री डेवी), वाष्प इंजन (जेम्स वाट)",
          "label_en": "Spinning Jenny (Hargreaves), Safety Lamp (Humphry Davy), Steam Engine (Watt)"
        },
        {
          "id": "sst7-b1b",
          "label_hi": "बंबई प्रथम सूती मिल (1854), टाटा आयरन एंड स्टील TISCO (1907, जमशेदजी टाटा)",
          "label_en": "First Bombay Cotton Mill (1854), TISCO (1907, Jamshedji Tata)"
        },
        {
          "id": "sst7-b1c",
          "label_hi": "भारत में प्रथम जूट मिल (कलकत्ता 1917), पहला फैक्ट्री एक्ट (1881)",
          "label_en": "First Indian Jute Mill (Kolkata 1917), First Factory Act (1881)"
        }
      ]
    },
    {
      "id": "sst7-b2",
      "label_hi": "2. शहरीकरण व पाटलिपुत्र (पटना)",
      "label_en": "2. Urbanization & Pataliputra (Patna)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst7-b2a",
          "label_hi": "गार्डन सिटी योजना: एबेनेज़र हावर्ड; लंदन भूमिगत रेल (1863) व अनिवार्य शिक्षा (1870)",
          "label_en": "Garden City: Ebenezer Howard; London Underground (1863) & Education (1870)"
        },
        {
          "id": "sst7-b2b",
          "label_hi": "पटना का गोलघर (1786, जॉन गार्स्टिन — अनाज भंडारण हेतु); सिखों के 10वें गुरु जन्मस्थान",
          "label_en": "Patna Golghar (1786, John Garstin — grain storage); Guru Govind Singh birthplace"
        },
        {
          "id": "sst7-b2c",
          "label_hi": "पाटलिपुत्र का प्राचीन वर्णन: मेगस्थनीज की \"इंडिका\" में",
          "label_en": "Ancient Pataliputra described in Megasthenes’ \"Indica\""
        }
      ]
    },
    {
      "id": "sst7-b3",
      "label_hi": "3. व्यापार, गिरमिटिया व भूमंडलीकरण",
      "label_en": "3. Trade, Girmitiya & Globalization",
      "color": "#059669",
      "children": [
        {
          "id": "sst7-b3a",
          "label_hi": "प्राचीन रेशम मार्ग (चीन से यूरोप-एशिया); बिहार के पश्चिमी भाग से गिरमिटिया मज़दूर",
          "label_en": "Ancient Silk Route (China to Europe); Girmitiya labour from Western Bihar"
        },
        {
          "id": "sst7-b3b",
          "label_hi": "विश्वव्यापी आर्थिक महामंदी (1929); ब्रेटन वुड्स सम्मेलन (1944 — IMF व विश्व बैंक)",
          "label_en": "Great Depression (1929); Bretton Woods (1944 — IMF & World Bank)"
        },
        {
          "id": "sst7-b3c",
          "label_hi": "भूमंडलीकरण शब्द: जॉन विलियमसन (1990 का दशक); भारत में 1991 सुधार",
          "label_en": "Globalization era (1990s); India’s 1991 economic reforms"
        }
      ]
    },
    {
      "id": "sst7-b4",
      "label_hi": "4. मुद्रण क्रांति व भारतीय प्रेस",
      "label_en": "4. Print Revolution & Indian Press",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst7-b4a",
          "label_hi": "कागज़ व मुद्रण शुरुआत: चीन; गुटेनबर्ग (जर्मनी) की पहली छपी पुस्तक = बाइबिल",
          "label_en": "Paper & print began in China; Gutenberg (Germany) printed the Bible first"
        },
        {
          "id": "sst7-b4b",
          "label_hi": "वर्नाक्युलर प्रेस एक्ट (1878, लॉर्ड लिटन); रातोंरात अंग्रेज़ी बना = अमृत बाज़ार पत्रिका",
          "label_en": "Vernacular Press Act (1878, Lytton); Amrita Bazar Patrika turned English overnight"
        },
        {
          "id": "sst7-b4c",
          "label_hi": "संवाद कौमुदी (राजा राममोहन राय), यंग इंडिया/हरिजन (गांधीजी), मराठा-केसरी (तिलक)",
          "label_en": "Samvad Kaumudi (Raja Ram Mohan Roy), Young India (Gandhi), Kesari (Tilak)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst7-sec1-industry",
    "order": 1,
    "heading_hi": "1. औद्योगिक क्रांति के आविष्कार एवं भारत में आधुनिक उद्योगों का उदय",
    "heading_en": "1. Inventions of Industrial Revolution & Rise of Modern Industry in India",
    "analogy_hi": "एक समय बिहार और बंगाल के जुलाहे हाथ के चरखे व करघे से दुनिया का सबसे महीन मलमल बुनते थे। लेकिन 18वीं सदी में इंग्लैंड में **स्पिनिंग जेनी**, **पावरलूम** और **भाप इंजन** आ गए — मशीनों ने एक दिन में सैकड़ों बुनकरों जितना कपड़ा बना दिया, जिससे **औद्योगिक क्रांति** शुरू हुई और कुटीर उद्योग संकट में आ गए!",
    "analogy_en": "Handloom weavers of Bihar and Bengal once crafted the world’s finest textiles. In the 18th century, England’s **Spinning Jenny**, **Powerloom**, and **Steam Engine** produced cloth hundreds of times faster — launching the **Industrial Revolution** and transforming global livelihoods!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "औद्योगिक क्रांति के प्रमुख आविष्कार एवं भारत के प्रथम आधुनिक कारखाने",
      "title_en": "Key Industrial Inventions & India’s First Modern Factories",
      "headers_hi": [
        "आविष्कार / उद्योग",
        "आविष्कारक / संस्थापक",
        "वर्ष व स्थान (BSEB कुंजी)"
      ],
      "headers_en": [
        "Invention / Mill",
        "Inventor / Founder",
        "Year & Place (BSEB Key)"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्पिनिंग जेनी (सूत कताई मशीन)",
            "जेम्स हारग्रीव्स",
            "1764 / 1770 (इंग्लैंड)"
          ],
          "cells_en": [
            "Spinning Jenny",
            "James Hargreaves",
            "1764 / 1770 (England)"
          ]
        },
        {
          "cells_hi": [
            "वाष्प इंजन (Steam Engine)",
            "जेम्स वाट",
            "1769 (इंग्लैंड)"
          ],
          "cells_en": [
            "Steam Engine",
            "James Watt",
            "1769 (England)"
          ]
        },
        {
          "cells_hi": [
            "सेफ्टी लैंप (कोयला खदान सुरक्षा)",
            "हम्फ्री डेवी",
            "1815 (इंग्लैंड)"
          ],
          "cells_en": [
            "Safety Lamp (Coal mines)",
            "Humphry Davy",
            "1815 (England)"
          ]
        },
        {
          "cells_hi": [
            "भारत की पहली सूती कपड़ा मिल",
            "कावसजी नानाभाई डावर",
            "1854 (बंबई)"
          ],
          "cells_en": [
            "India’s First Cotton Mill",
            "Cowasjee Nanabhai Davar",
            "1854 (Bombay)"
          ]
        },
        {
          "cells_hi": [
            "टाटा आयरन एंड स्टील (TISCO)",
            "जमशेदजी टाटा",
            "1907 (साकची / जमशेदपुर)"
          ],
          "cells_en": [
            "Tata Iron & Steel (TISCO)",
            "Jamshedji Tata",
            "1907 (Sakchi / Jamshedpur)"
          ]
        },
        {
          "cells_hi": [
            "भारत की पहली जूट मिल",
            "सेठ हुकुमचंद",
            "1917 (कलकत्ता)"
          ],
          "cells_en": [
            "India’s First Jute Mill",
            "Seth Hukumchand",
            "1917 (Kolkata)"
          ]
        }
      ]
    },
    "concept_md_hi": "### औद्योगीकरण का सामाजिक प्रभाव एवं भारत में श्रम कानून\n- **औद्योगिक क्रांति की शुरुआत:** सर्वप्रथम **इंग्लैंड** में वस्त्र उद्योग से हुई क्योंकि वहाँ कोयला-लोहा, पूँजी और विशाल उपनिवेश (बाज़ार) उपलब्ध थे।\n- **निरुद्योगीकरण (De-industrialization):** सस्ते ब्रिटिश मशीनी कपड़ों ने भारत के पारंपरिक हथकरघा और कुटीर उद्योग (ढाका, भागलपुर, पटना के बुनकर) बर्बाद कर दिए।\n- **स्लम पद्धति (Slum System):** औद्योगीकरण के कारण गाँवों से आए मज़दूर कारखानों के पास गंदी, तंग व सुविधाहीन बस्तियों में रहने को मजबूर हुए जिन्हें स्लम कहा गया।\n- **भारत में पहला फैक्ट्री एक्ट:** **1881 ई.** में पारित हुआ (बाल श्रम सीमित किया गया); **न्यूनतम मज़दूरी कानून 1948** में तथा **अखिल भारतीय ट्रेड यूनियन कांग्रेस (AITUC)** की स्थापना **1920** में हुई।",
    "concept_md_en": "### Social Impact of Industrialization & Indian Labour Laws\n- **Origin:** Began in **England’s** textile sector backed by coal, iron, capital, and colonial markets.\n- **De-industrialization:** Cheap British machine-made cloth devastated traditional Indian weavers across Bengal and Bihar.\n- **Slum System:** Migrant factory workers lived in overcrowded, unsanitary settlements near mills called slums.\n- **First Factory Act in India:** Passed in **1881** (restricting child labour); **Minimum Wages Act** in **1948**; **AITUC** formed in **1920**.",
    "exam_tip_hi": "चार पक्के BSEB OMR प्रश्न: (1) सेफ्टी लैंप का आविष्कार = **हम्फ्री डेवी**। (2) स्पिनिंग जेनी = **जेम्स हारग्रीव्स** (SCERT विकल्प में 1770 भी रहता है)। (3) TISCO स्थापना = **1907**। (4) भारत में पहला फैक्ट्री एक्ट = **1881 ई.**।",
    "exam_tip_en": "4 sure-shot BSEB MCQs: Safety Lamp = **Humphry Davy**; Spinning Jenny = **James Hargreaves**; TISCO = **1907**; First Factory Act = **1881**.",
    "glossary_terms": [
      {
        "term_hi": "स्लम पद्धति",
        "term_en": "Slum System",
        "pronunciation_hi": "स्लम पद्-ध-ति",
        "definition_hi": "औद्योगीकरण के बाद कारखानों के निकट मज़दूरों के लिए बनी तंग, अस्वच्छ और बुनियादी सुविधाविहीन बस्तियाँ।",
        "definition_en": "Overcrowded, unsanitary working-class settlements emerging near industrial factories."
      },
      {
        "term_hi": "निरुद्योगीकरण",
        "term_en": "De-industrialization",
        "pronunciation_hi": "नि-रुद्-यो-गी-क-रण",
        "definition_hi": "ब्रिटिश मशीनी वस्तुओं की प्रतिस्पर्धा से भारत के पारंपरिक कुटीर एवं हस्तशिल्प उद्योगों का पतन।",
        "definition_en": "Decline of India’s traditional cottage and handicraft industries under British machine competition."
      }
    ],
    "quick_check": {
      "q_hi": "जमशेदजी टाटा ने टाटा आयरन एंड स्टील कंपनी (TISCO) की स्थापना किस वर्ष की?",
      "q_en": "In which year did Jamshedji Tata establish Tata Iron and Steel Company (TISCO)?",
      "answer_hi": "1907 ई. में (साकची / जमशेदपुर में)।",
      "answer_en": "In 1907 (at Sakchi / Jamshedpur)."
    }
  },
  {
    "id": "sst7-sec2-cities",
    "order": 2,
    "heading_hi": "2. शहरीकरण, आधुनिक शहर (लंदन-बंबई) एवं गौरवशाली पटना (पाटलिपुत्र)",
    "heading_en": "2. Urbanization, Modern Cities (London-Bombay) & Historic Patna (Pataliputra)",
    "analogy_hi": "आज जब आप पटना के गांधी मैदान के पास विशाल गुंबद वाला **गोलघर** देखते हैं, तो वह केवल एक स्मारक नहीं बल्कि 1770 के भयानक अकाल के बाद **1786 में अनाज भंडारण** के लिए बनी ऐतिहासिक इमारत है! पटना (प्राचीन पाटलिपुत्र) 2,500 वर्षों से शहरी सभ्यता का जीवंत प्रतीक है।",
    "analogy_en": "When you visit Patna’s iconic beehive-shaped **Golghar**, you are standing before a **1786 grain granary** built after the devastating 1770 famine! Patna (ancient Pataliputra) has stood as a living symbol of Indian urbanism for over 2,500 years.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पाटलिपुत्र से आधुनिक पटना — बिहार की शहरी विरासत के 4 युग",
      "title_en": "Pataliputra to Modern Patna — Four Eras of Bihar’s Urban Heritage",
      "direction": "LR",
      "steps": [
        {
          "id": "pt1",
          "label_hi": "मौर्य युग (पाटलिपुत्र)",
          "label_en": "Mauryan Pataliputra",
          "detail_hi": "अजातशत्रु/उदायिन द्वारा स्थापित; मेगस्थनीज की इंडिका में वर्णन",
          "detail_en": "Founded by Udayin; praised in Megasthenes’ Indica",
          "accent": "indigo"
        },
        {
          "id": "pt2",
          "label_hi": "शेरशाह व अज़ीमाबाद",
          "label_en": "Sher Shah & Azimabad",
          "detail_hi": "शेरशाह सूरी ने 1541 में पटना बसाया; गुरु गोविन्द सिंह जन्म (पटना साहिब)",
          "detail_en": "Sher Shah rebuilt Patna (1541); Guru Govind Singh born here",
          "accent": "amber"
        },
        {
          "id": "pt3",
          "label_hi": "गोलघर (1786)",
          "label_en": "Golghar (1786)",
          "detail_hi": "कप्तान जॉन गार्स्टिन ने अनाज रखने हेतु बनवाया (145 सीढ़ियाँ)",
          "detail_en": "Built by Capt. John Garstin for grain storage",
          "accent": "emerald"
        },
        {
          "id": "pt4",
          "label_hi": "आधुनिक राजधानी (1912)",
          "label_en": "Modern Capital (1912)",
          "detail_hi": "बंगाल से अलग बिहार प्रांत की राजधानी; उच्च न्यायालय व विश्वविद्यालय",
          "detail_en": "Capital of Bihar province; High Court & Patna University",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "pt1",
          "to": "pt2"
        },
        {
          "from": "pt2",
          "to": "pt3"
        },
        {
          "from": "pt3",
          "to": "pt4"
        }
      ]
    },
    "concept_md_hi": "### शहरीकरण के प्रमुख ऐतिहासिक तथ्य (SCERT बिहार पाठ 6)\n- **गार्डन सिटी की अवधारणा:** ब्रिटिश वास्तुकार **एबेनेज़र हावर्ड (Ebenezer Howard)** ने विकसित की।\n- **लंदन का रूपांतरण:** **1863** में विश्व की पहली **भूमिगत रेल (Underground Railway)** लंदन में चली और **1870** में लंदन में **अनिवार्य प्राथमिक शिक्षा** लागू हुई। पूँजीपति वर्ग द्वारा **श्रमिक वर्ग** का शोषण बढ़ा।\n- **बंबई (मायानगरी):** सात टापुओं का शहर; मज़दूरों की बहुमंज़िला तंग बस्तियों को **चॉल (Chawl)** कहा जाता था। **दादा साहेब फाल्के** ने 1913 में भारत की पहली मूक फिल्म *राजा हरिश्चंद्र* बनाई।\n- **पटना (पाटलिपुत्र):** सिखों के **दसवें एवं अंतिम गुरु गोविन्द सिंह** का जन्म बिहार के **पटना (पटना साहिब)** में हुआ। यूनानी राजदूत **मेगस्थनीज** ने चंद्रगुप्त मौर्य के समय पाटलिपुत्र का विस्तृत वर्णन अपनी पुस्तक ***इंडिका*** में किया। **पटना में गोलघर** का निर्माण **1786** में **अनाज रखने** के उद्देश्य से किया गया था।",
    "concept_md_en": "### Key Urbanization Facts (SCERT Bihar Ch 6)\n- **Garden City Concept:** Designed by **Ebenezer Howard**.\n- **London Milestones:** World’s first **Underground Railway (1863)** and **Compulsory Primary Education (1870)**.\n- **Bombay:** City of seven islands; cramped multi-storey worker tenements were called **Chawls**.\n- **Patna (Pataliputra):** Birthplace of the **10th Sikh Guru, Guru Govind Singh**; described by Greek envoy **Megasthenes** in ***Indica***; **Patna Golghar** was constructed in **1786** strictly for **grain storage**.",
    "exam_tip_hi": "बिहार बोर्ड के 4 सुपर-हिट शहरीकरण प्रश्न: (1) गार्डन सिटी = **एबेनेज़र हावर्ड**। (2) लंदन में अनिवार्य प्राथमिक शिक्षा = **1870 ई.**। (3) पटना में गोलघर किस उद्देश्य से बना? = **अनाज रखने के लिए (1786)**। (4) सिखों के दसवें गुरु का जन्म किस नगर में हुआ? = **पटना**।",
    "exam_tip_en": "4 hot BSEB Urbanization MCQs: Garden City = **Ebenezer Howard**; London compulsory schooling = **1870**; Golghar purpose = **Grain storage (1786)**; 10th Sikh Guru birthplace = **Patna**.",
    "glossary_terms": [
      {
        "term_hi": "गार्डन सिटी",
        "term_en": "Garden City",
        "pronunciation_hi": "गार-डन सि-टी",
        "definition_hi": "एबेनेज़र हावर्ड द्वारा प्रस्तावित हरा-भरा नियोजित नगर मॉडल जहाँ आबादी और बाग-बगीचों में संतुलन हो।",
        "definition_en": "Planned green urban model designed by Ebenezer Howard balancing housing with gardens and open space."
      },
      {
        "term_hi": "चॉल (Chawl)",
        "term_en": "Chawl",
        "pronunciation_hi": "चॉल",
        "definition_hi": "औपनिवेशिक बंबई में कारखाना मज़दूरों के रहने हेतु निर्मित बहुमंज़िला एक-कमरे वाली तंग इमारतें।",
        "definition_en": "Multi-storey single-room tenement buildings housing mill workers in colonial Bombay."
      }
    ],
    "quick_check": {
      "q_hi": "पटना के प्रसिद्ध गोलघर का निर्माण किस वर्ष और किस उद्देश्य से किया गया था?",
      "q_en": "In which year and for what purpose was Patna’s famous Golghar constructed?",
      "answer_hi": "1786 ई. में अनाज भंडारण के उद्देश्य से (कप्तान जॉन गार्स्टिन द्वारा)।",
      "answer_en": "In 1786 for grain storage (designed by Captain John Garstin)."
    }
  },
  {
    "id": "sst7-sec3-globalization",
    "order": 3,
    "heading_hi": "3. प्राचीन रेशम मार्ग, बिहार के गिरमिटिया मज़दूर, 1929 महामंदी एवं ब्रेटन वुड्स (1944)",
    "heading_en": "3. Ancient Silk Route, Bihar’s Girmitiya Labour, 1929 Depression & Bretton Woods (1944)",
    "analogy_hi": "आज मॉरीशस, फिजी और सूरीनाम जैसे दूर देशों में भोजपुरी गीत और छठ पर्व क्यों गूँजते हैं? क्योंकि 19वीं सदी में अंग्रेज़ हमारे **पश्चिमी बिहार** (सारण, शाहाबाद, चम्पारण) से किसानों को एक अनुबंध (\"एग्रीमेंट\" → **\"गिरमिट\"**) पर गन्ना बागानों में काम करने समुद्र पार ले गए — वे ही हमारे **गिरमिटिया मज़दूर** थे!",
    "analogy_en": "Why are Bhojpuri folk songs and Chhath Puja celebrated in Mauritius, Fiji, and Suriname today? Because in the 19th century, British recruiters took peasants mainly from **Western Bihar** under a fixed contract (\"Agreement\" → **\"Girmit\"**) to overseas plantations — our **Girmitiya labourers**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "विश्व बाज़ार और भूमंडलीकरण की ऐतिहासिक समय-रेखा",
      "title_en": "Historical Timeline of World Market & Globalization",
      "events": [
        {
          "year": "प्राचीन काल",
          "title_hi": "रेशम मार्ग (Silk Route)",
          "title_en": "Ancient Silk Route",
          "detail_hi": "चीन से प्रारंभ होकर मध्य एशिया व भारत होते हुए यूरोप तक व्यापार व संस्कृति का मार्ग।",
          "detail_en": "Trade and cultural highway linking China, Asia, India, and Europe."
        },
        {
          "year": "1834–1917",
          "title_hi": "गिरमिटिया मज़दूर व्यवस्था",
          "title_en": "Girmitiya Indentured Labour",
          "detail_hi": "बिहार के पश्चिमी क्षेत्र से अनुबंधित मज़दूर मॉरीशस, फिजी, त्रिनिदाद व गुयाना भेजे गए।",
          "detail_en": "Indentured labourers largely from Western Bihar sent to Mauritius, Fiji & Caribbean.",
          "highlight": true
        },
        {
          "year": "1929",
          "title_hi": "विश्वव्यापी आर्थिक महामंदी",
          "title_en": "The Great Depression",
          "detail_hi": "अमेरिकी शेयर बाज़ार क्रैश से कृषि कीमतें गिरीं, बैंक डूबे व करोड़ों लोग बेरोज़गार हुए।",
          "detail_en": "Triggered by US crash; farm prices collapsed and mass unemployment spread worldwide.",
          "highlight": true
        },
        {
          "year": "1944",
          "title_hi": "ब्रेटन वुड्स सम्मेलन (USA)",
          "title_en": "Bretton Woods Conference",
          "detail_hi": "अंतर्राष्ट्रीय मुद्रा कोष (IMF) और विश्व बैंक (IBRD) नामक दो जुड़वाँ संस्थाओं की स्थापना।",
          "detail_en": "Created the twin institutions: International Monetary Fund (IMF) & World Bank.",
          "highlight": true
        },
        {
          "year": "1991",
          "title_hi": "भारत में नई आर्थिक नीति (LPG)",
          "title_en": "India’s 1991 Economic Reforms",
          "detail_hi": "उदारीकरण, निजीकरण और भूमंडलीकरण से भारतीय बाज़ार विश्व अर्थव्यवस्था से जुड़ा।",
          "detail_en": "Liberalization, Privatization & Globalization integrated India into the world market."
        }
      ]
    },
    "concept_md_hi": "### विश्व बाज़ार और भूमंडलीकरण (SCERT बिहार पाठ 7)\n- **विश्व बाज़ार का पहला केंद्र:** प्राचीन काल में सिकंदर द्वारा बसाया गया **अलेक्जेंड्रिया** प्रथम विश्व बाज़ार के रूप में उभरा।\n- **रेशम मार्ग (Silk Route):** प्राचीन काल में **एशिया और यूरोप** के बीच व्यापार का मुख्य स्थल मार्ग जो **चीन** से प्रारंभ होता था।\n- **गिरमिटिया मज़दूर:** वे **अनुबंधित मज़दूर** जिन्हें एक निश्चित समझौते के तहत नकदी फसलों (मुख्यतः गन्ना) के उत्पादन हेतु औपनिवेशिक देशों में भेजा जाता था। **बिहार के पश्चिमी क्षेत्र** (भोजपुर, सारण, चम्पारण) से सबसे अधिक गिरमिटिया मज़दूर भेजे गए।\n- **1929 का आर्थिक संकट (महामंदी):** **1929** में अमेरिका से शुरू होकर पूरे यूरोप व विश्व में फैल गई (सोवियत संघ अछूता रहा)। अमेरिकी राष्ट्रपति **फ्रैंकलिन डी. रूज़वेल्ट** ने **न्यू डील (New Deal)** नीति से इसे सँभाला।\n- **ब्रेटन वुड्स सम्मेलन (जुलाई 1944, अमेरिका):** इससे **विश्व बैंक** व **अंतर्राष्ट्रीय मुद्रा कोष (IMF)** की स्थापना हुई। **भूमंडलीकरण (Globalization)** की शुरुआत आधुनिक रूप में **1990 के दशक** में मानी जाती है।",
    "concept_md_en": "### World Market & Globalization (SCERT Bihar Ch 7)\n- **First World Market:** **Alexandria** founded by Alexander.\n- **Silk Route:** Ancient overland trade corridor linking **Asia and Europe**, originating from **China**.\n- **Girmitiya Labourers:** **Indentured workers** sent under fixed contracts to grow sugarcane and cash crops abroad — recruited heavily from **Western Bihar**.\n- **Great Depression (1929):** Began in the USA, devastating global trade and agriculture; US President **Franklin D. Roosevelt** countered it with the **New Deal**.\n- **Bretton Woods Conference (1944):** Established the **IMF** and **World Bank**. Modern **Globalization** accelerated in the **1990s**.",
    "exam_tip_hi": "पाँच बार-बार पूछे जाने वाले OMR सवाल: (1) गिरमिटिया मज़दूर बिहार के किस क्षेत्र से भेजे जाते थे? = **पश्चिमी क्षेत्र**। (2) प्राचीन रेशम मार्ग कहाँ से शुरू होता था? = **चीन**। (3) आर्थिक महामंदी कब आई? = **1929 ई.**। (4) ब्रेटन वुड्स सम्मेलन किस वर्ष हुआ? = **1944 ई.**। (5) भूमंडलीकरण की शुरुआत किस दशक में हुई? = **1990 के दशक**।",
    "exam_tip_en": "5 repeat OMR MCQs: Girmitiya Bihar region = **Western Bihar**; Silk Route origin = **China**; Great Depression = **1929**; Bretton Woods = **1944**; Globalization decade = **1990s**.",
    "glossary_terms": [
      {
        "term_hi": "गिरमिटिया मज़दूर",
        "term_en": "Girmitiya Labourer",
        "pronunciation_hi": "गिर-मि-टि-या मज़-दूर",
        "definition_hi": "ब्रिटिश काल में एक निश्चित अनुबंध के तहत विदेशों (मॉरीशस, फिजी आदि) में भेजे जाने वाले भारतीय श्रमिक।",
        "definition_en": "Indian indentured labourers contracted during British rule to work on overseas colonial plantations."
      },
      {
        "term_hi": "ब्रेटन वुड्स सम्मेलन (1944)",
        "term_en": "Bretton Woods Conference (1944)",
        "pronunciation_hi": "ब्रे-टन वुड्स सम्-मे-लन",
        "definition_hi": "1944 में अमेरिका में आयोजित अंतर्राष्ट्रीय सम्मेलन जिसमें विश्व बैंक और IMF की स्थापना हुई।",
        "definition_en": "1944 international conference in the USA that established the World Bank and IMF."
      }
    ],
    "quick_check": {
      "q_hi": "1944 के ब्रेटन वुड्स सम्मेलन में किन दो प्रमुख अंतर्राष्ट्रीय संस्थाओं की स्थापना हुई?",
      "q_en": "Which two major international financial institutions were created at Bretton Woods (1944)?",
      "answer_hi": "अंतर्राष्ट्रीय मुद्रा कोष (IMF) और विश्व बैंक (World Bank)।",
      "answer_en": "The International Monetary Fund (IMF) and the World Bank."
    }
  },
  {
    "id": "sst7-sec4-print",
    "order": 4,
    "heading_hi": "4. मुद्रण संस्कृति: चीन-गुटेनबर्ग से भारतीय प्रेस व राष्ट्रवाद तक",
    "heading_en": "4. Print Culture: From China & Gutenberg to Indian Press & Nationalism",
    "analogy_hi": "कल्पना कीजिए अगर आज किताबें और अखबार न छपते, तो एक हाथ से लिखी किताब की कीमत हज़ारों रुपये होती और आम छात्र पढ़ न पाते! **योहान गुटेनबर्ग** की प्रिंटिंग मशीन ने ज्ञान को राजाओं के महलों से निकालकर आम लोगों के हाथ में पहुँचा दिया — और भारत में **अखबारों** ने आज़ादी की चिंगारी पूरे देश में फैला दी!",
    "analogy_en": "Without printing presses, hand-copied books would be rare luxuries! **Johann Gutenberg’s** printing press placed knowledge into ordinary hands — and in India, nationalist **newspapers** carried the flame of freedom across villages and towns!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विश्व मुद्रण क्रांति एवं भारत के प्रमुख राष्ट्रवादी समाचारपत्र (BSEB मास्टर चार्ट)",
      "title_en": "Global Print Revolution & Nationalist Indian Newspapers (BSEB Master Chart)",
      "headers_hi": [
        "समाचारपत्र / पुस्तक / कानून",
        "संपादक / निर्माता",
        "महत्वपूर्ण तथ्य (BSEB OMR कुंजी)"
      ],
      "headers_en": [
        "Paper / Book / Act",
        "Editor / Creator",
        "Key Fact (BSEB OMR Key)"
      ],
      "rows": [
        {
          "cells_hi": [
            "कागज़ व वुडब्लॉक मुद्रण",
            "त्साई लून / चीनी कारीगर",
            "विश्व में सर्वप्रथम मुद्रण की शुरुआत चीन में हुई"
          ],
          "cells_en": [
            "Paper & Woodblock Print",
            "Cai Lun / Chinese artisans",
            "World’s earliest printing began in China"
          ]
        },
        {
          "cells_hi": [
            "प्रथम आधुनिक छापाखाना व बाइबिल",
            "योहान गुटेनबर्ग (जर्मनी)",
            "गुटेनबर्ग का जन्म जर्मनी में; सर्वप्रथम बाइबिल पुस्तक छापी"
          ],
          "cells_en": [
            "Movable-Type Press & Bible",
            "Johann Gutenberg (Germany)",
            "Born in Germany; first book printed was the Bible"
          ]
        },
        {
          "cells_hi": [
            "बंगाल गज़ट (1780)",
            "जेम्स ऑगस्टस हिक्की",
            "भारत का प्रथम अंग्रेज़ी समाचारपत्र (कलकत्ता)"
          ],
          "cells_en": [
            "Bengal Gazette (1780)",
            "James Augustus Hicky",
            "India’s first printed newspaper (Kolkata)"
          ]
        },
        {
          "cells_hi": [
            "संवाद कौमुदी (1821) व मिरातुल अखबार",
            "राजा राममोहन राय",
            "बंगाली व फारसी में समाज सुधार के अग्रदूत पत्र"
          ],
          "cells_en": [
            "Samvad Kaumudi & Mirat-ul-Akhbar",
            "Raja Ram Mohan Roy",
            "Pioneering Bengali & Persian reform journals"
          ]
        },
        {
          "cells_hi": [
            "अमृत बाज़ार पत्रिका (1868)",
            "शिशिर कुमार घोष व मोतीलाल घोष",
            "1878 वर्नाक्युलर प्रेस एक्ट से बचने हेतु रातोंरात अंग्रेज़ी हो गई!"
          ],
          "cells_en": [
            "Amrita Bazar Patrika (1868)",
            "Sisir & Motilal Ghosh",
            "Turned English overnight to escape 1878 Vernacular Press Act!"
          ]
        },
        {
          "cells_hi": [
            "यंग इंडिया / हरिजन एवं मराठा / केसरी",
            "महात्मा गांधी एवं बाल गंगाधर तिलक",
            "गांधीजी = यंग इंडिया व हरिजन; तिलक = मराठा (अंग्रेज़ी) व केसरी (मराठी)"
          ],
          "cells_en": [
            "Young India / Harijan & Kesari",
            "Mahatma Gandhi & B.G. Tilak",
            "Gandhi = Young India, Harijan; Tilak = Maratha (Eng), Kesari (Marathi)"
          ]
        }
      ]
    },
    "concept_md_hi": "### मुद्रण संस्कृति के अमर कथन और वर्नाक्युलर प्रेस एक्ट (1878)\n- **मार्टिन लूथर (जर्मन धर्मसुधारक):** *\"मुद्रण ईश्वर की दी हुई महानतम देन है, सबसे बड़ा तोहफा है।\"* (इसी से यूरोप में धर्मसुधार आंदोलन सफल हुआ)।\n- **महात्मा गांधी:** *\"आज़ादी की लड़ाई सबसे पहले वाणी की स्वतंत्रता, प्रेस की स्वतंत्रता और सामूहिकता की आज़ादी की लड़ाई है।\"*\n- **वर्नाक्युलर प्रेस एक्ट (1878):** वायसराय **लॉर्ड लिटन** ने भारतीय भाषाओं के राष्ट्रवादी अखबारों का मुँह बंद करने हेतु यह कठोर कानून लागू किया। **अमृत बाज़ार पत्रिका** ने इससे बचने के लिए रातोंरात अपनी भाषा बंगाली से **अंग्रेज़ी** कर ली! (बाद में **लॉर्ड रिपन** ने 1882 में इसे रद्द किया)।\n- **रूसो (Rousseau):** फ्रांस का महान दार्शनिक जिसने अपनी पुस्तकों से फ्रांसीसी क्रांति की वैचारिक नींव रखी।\n- **बिहार में पत्रकारिता:** **बिहार हेराल्ड** (गुरुप्रसाद सेन, 1875), **सर्चलाइट** (मुरली मनोहर प्रसाद), तथा **मदरलैंड** (मौलाना मज़हरुल हक, सदाकत आश्रम पटना) ने बिहार में राष्ट्रवाद फैलाया।",
    "concept_md_en": "### Iconic Print Quotes & Vernacular Press Act (1878)\n- **Martin Luther:** *\"Printing is the ultimate gift of God and the greatest one.\"*\n- **Vernacular Press Act (1878):** Enacted by Viceroy **Lord Lytton** to gag Indian-language newspapers. **Amrita Bazar Patrika** famously converted overnight from Bengali to **English** to evade censorship! (**Lord Ripon** repealed it in 1882).\n- **Rousseau:** Great French philosopher whose printed works inspired the French Revolution.\n- **Bihar’s Nationalist Press:** *Bihar Herald* (Guru Prasad Sen), *Searchlight*, and Maulana Mazharul Haq’s *Motherland* (Sadaqat Ashram, Patna).",
    "exam_tip_hi": "चार सुपर-हिट प्रेस OMR सवाल: (1) *\"मुद्रण ईश्वर की महानतम देन है\"* = **मार्टिन लूथर**। (2) वर्नाक्युलर प्रेस एक्ट से बचने को रातोंरात भाषा बदली = **अमृत बाज़ार पत्रिका**। (3) गुटेनबर्ग ने सर्वप्रथम कौन-सी पुस्तक छापी? = **बाइबिल**। (4) *\"हरिजन\"* व *\"यंग इंडिया\"* = **महात्मा गांधी**।",
    "exam_tip_en": "4 sure-shot Press MCQs: *\"Printing is ultimate gift of God\"* = **Martin Luther**; Overnight language switch = **Amrita Bazar Patrika**; Gutenberg’s first book = **Bible**; *Harijan* & *Young India* = **Mahatma Gandhi**.",
    "glossary_terms": [
      {
        "term_hi": "वर्नाक्युलर प्रेस एक्ट (1878)",
        "term_en": "Vernacular Press Act (1878)",
        "pronunciation_hi": "वर-ना-क्यु-लर प्रेस एक्ट",
        "definition_hi": "वायसराय लॉर्ड लिटन द्वारा भारतीय देशी भाषाओं के समाचारपत्रों पर कठोर सेंसरशिप लगाने वाला कानून।",
        "definition_en": "Repressive 1878 law enacted by Lord Lytton imposing strict censorship on Indian-language newspapers."
      },
      {
        "term_hi": "पांडुलिपि",
        "term_en": "Manuscript",
        "pronunciation_hi": "पां-डु-लि-पि",
        "definition_hi": "मुद्रण कला के आविष्कार से पूर्व ताड़पत्र या हस्तनिर्मित कागज़ पर हाथ से लिखी जाने वाली प्राचीन पुस्तकें।",
        "definition_en": "Handwritten books on palm leaves or handmade paper produced before printing presses existed."
      }
    ],
    "quick_check": {
      "q_hi": "किस समाचारपत्र ने 1878 के वर्नाक्युलर प्रेस एक्ट से बचने के लिए रातोंरात अपनी भाषा बदल दी थी?",
      "q_en": "Which newspaper switched its language overnight to escape the Vernacular Press Act of 1878?",
      "answer_hi": "अमृत बाज़ार पत्रिका ने (बंगाली से अंग्रेज़ी में)।",
      "answer_en": "Amrita Bazar Patrika (from Bengali to English)."
    }
  },
  {
    "id": "sst7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार इतिहास के पाठ 5, 6, 7 और 8 के सभी महत्वपूर्ण वस्तुनिष्ठ, रिक्तस्थान व लघु-दीर्घ प्रश्नोत्तर यहाँ एक मास्टर बैंक में हल किए गए हैं!",
    "analogy_en": "Every key back-exercise from SCERT Bihar History Chapters 5, 6, 7, and 8 is solved cleanly in this consolidated master key!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 5–8 अभ्यास — वस्तुनिष्ठ एवं रिक्तस्थान मास्टर कुंजी",
      "title_en": "SCERT Ch 5–8 Exercises — Objective & Fill-in-the-Blanks Master Key",
      "headers_hi": [
        "पाठ क्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Chapter",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 5",
            "सेफ्टी लैंप का आविष्कार किसने किया?",
            "हम्फ्री डेवी (1815 ई.)"
          ],
          "cells_en": [
            "Ch 5",
            "Who invented the Safety Lamp?",
            "Humphry Davy (1815)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 5",
            "बंबई में सर्वप्रथम सूती कपड़ों के मिलों की स्थापना कब हुई?",
            "1854 ई. (कावसजी नानाभाई डावर)"
          ],
          "cells_en": [
            "Ch 5",
            "When was the first cotton mill set up in Bombay?",
            "1854 (Cowasjee Nanabhai Davar)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 6",
            "गार्डन सिटी की अवधारणा किसने विकसित की?",
            "एबेनेज़र हावर्ड"
          ],
          "cells_en": [
            "Ch 6",
            "Who developed the Garden City concept?",
            "Ebenezer Howard"
          ]
        },
        {
          "cells_hi": [
            "पाठ 6",
            "पटना में गोलघर किस उद्देश्य से बनाया गया था?",
            "अनाज रखने के लिए (1786 ई.)"
          ],
          "cells_en": [
            "Ch 6",
            "For what purpose was Golghar built in Patna?",
            "For storing grain (1786)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 7",
            "प्राचीन काल में किस स्थल मार्ग से एशिया व यूरोप का व्यापार होता था?",
            "रेशम मार्ग (Silk Route — चीन से)"
          ],
          "cells_en": [
            "Ch 7",
            "Which ancient land route linked Asian & European trade?",
            "Silk Route (from China)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 7",
            "आर्थिक संकट (महामंदी) यूरोप में किस वर्ष आरंभ हुआ?",
            "1929 ई. (ब्रेटन वुड्स सम्मेलन: 1944)"
          ],
          "cells_en": [
            "Ch 7",
            "In which year did the Great Depression begin?",
            "1929 (Bretton Woods Conference: 1944)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 8",
            "महात्मा गांधी ने किस पत्र का संपादन किया?",
            "यंग इंडिया (तथा हरिजन)"
          ],
          "cells_en": [
            "Ch 8",
            "Which newspaper did Mahatma Gandhi edit?",
            "Young India (and Harijan)"
          ]
        },
        {
          "cells_hi": [
            "पाठ 8",
            "गुटेनबर्ग का जन्म किस देश में हुआ व पहली पुस्तक कौन-सी छापी?",
            "जर्मनी · बाइबिल (Bible)"
          ],
          "cells_en": [
            "Ch 8",
            "Where was Gutenberg born & what book did he print first?",
            "Germany · The Bible"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT पाठ 5–8 लघु उत्तरीय प्रश्नोत्तर\n1. **औद्योगीकरण ने मज़दूरों की आजीविका को किस प्रकार प्रभावित किया?**\n   मशीनों के आगमन से हाथ से काम करने वाले पारंपरिक कारीगर व बुनकर बेरोज़गार हो गए। वे शहरों में कम मज़दूरी व 14–16 घंटे की कठोर शिफ्ट करने तथा स्लम बस्तियों में रहने को विवश हुए।\n2. **गिरमिटिया मज़दूर किन्हें कहते हैं?**\n   औपनिवेशिक काल में एक निश्चित अनुबंध के तहत भारत (मुख्यतः पश्चिमी बिहार व पूर्वी यूपी) से मॉरीशस, फिजी, त्रिनिदाद व गुयाना जैसे देशों के गन्ना बागानों में काम करने भेजे गए मज़दूर गिरमिटिया कहलाते थे।\n3. **पांडुलिपि क्या है? इसकी उपयोगिता लिखें।**\n   छापेखाने के आविष्कार से पहले ताड़पत्र या हस्तनिर्मित कागज़ पर हाथ से लिखी गई पुस्तकें पांडुलिपि कहलाती थीं। ये हमारे प्राचीन ज्ञान, साहित्य व इतिहास को पीढ़ी-दर-पीढ़ी सुरक्षित रखने का अमूल्य साधन थीं।\n4. **छापेखाने (प्रेस) ने भारतीय राष्ट्रवाद को कैसे बढ़ावा दिया?**\n   *संवाद कौमुदी, केसरी, अमृत बाज़ार पत्रिका, यंग इंडिया* और बिहार के *सर्चलाइट-मदरलैंड* जैसे अखबारों ने ब्रिटिश आर्थिक शोषण उजागर किया, विभिन्न प्रांतों के नेताओं को जोड़ा और जन-आंदोलनों को देशव्यापी बनाया।",
    "concept_md_en": "### SCERT Ch 5–8 Short Answer Solutions\n1. **How did industrialization affect workers’ livelihoods?**\n   Machines displaced traditional artisans and weavers, pushing them into crowded urban slums with low wages and long factory shifts.\n2. **Who were Girmitiya labourers?**\n   Indentured Indian workers recruited mainly from Western Bihar and Eastern UP under fixed contracts for sugarcane plantations in Mauritius, Fiji, and the Caribbean.\n3. **What is a Manuscript?**\n   Handwritten books on palm leaves or handmade paper created before printing presses; they preserved ancient knowledge across generations.\n4. **How did the printing press boost Indian nationalism?**\n   Newspapers like *Samvad Kaumudi, Kesari, Amrita Bazar Patrika, Young India*, and Bihar’s *Motherland* exposed colonial exploitation and united citizens nationwide.",
    "exam_tip_hi": "जब भी \"गिरमिटिया मज़दूर\" पर 2-अंक प्रश्न आए, तो **पश्चिमी बिहार (भोजपुर-सारण-चम्पारण)** और **मॉरीशस-फिजी के गन्ना बागान** का उल्लेख ज़रूर करें!",
    "exam_tip_en": "Always mention **Western Bihar** and **Mauritius/Fiji sugarcane plantations** in any 2-mark answer on Girmitiya labourers!",
    "glossary_terms": [
      {
        "term_hi": "बंगाल गज़ट (1780)",
        "term_en": "Bengal Gazette (1780)",
        "pronunciation_hi": "बं-गाल ग-ज़ट",
        "definition_hi": "जेम्स ऑगस्टस हिक्की द्वारा 1780 में कलकत्ता से प्रकाशित भारत का प्रथम समाचारपत्र।",
        "definition_en": "India’s first printed newspaper published from Kolkata in 1780 by James Augustus Hicky."
      }
    ],
    "quick_check": {
      "q_hi": "\"मुद्रण ईश्वर की दी हुई महानतम देन है, सबसे बड़ा तोहफा है\" — यह कथन किसका है?",
      "q_en": "Who stated \"Printing is the ultimate gift of God and the greatest one\"?",
      "answer_hi": "मार्टिन लूथर (जर्मन धर्मसुधारक)।",
      "answer_en": "Martin Luther (German religious reformer)."
    }
  },
  {
    "id": "sst7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "इतिहास के इन चारों अध्यायों (5–8) से हर साल 8 से 10 OMR और 2 से 3 सब्जेक्टिव प्रश्न पक्के आते हैं — नीचे 2018–2025 के असली बोर्ड प्रश्नों का पूरा रिवीजन बैंक है!",
    "analogy_en": "History Chapters 5–8 yield 8–10 OMR items and 2–3 subjective questions every single year — master this authentic 2018–2025 BSEB PYQ bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 इतिहास PYQ मास्टर बैंक (2018–2025) — पाठ 5 से 8",
      "title_en": "BSEB Class 10 History PYQ Master Bank (2018–2025) — Chapters 5–8",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "1M OMR",
            "सेफ्टी लैंप का आविष्कार किसने किया था?",
            "हम्फ्री डेवी ने (1815 ई.)"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "1M OMR",
            "Who invented the Safety Lamp?",
            "Humphry Davy (1815)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "1M OMR",
            "गिरमिटिया मज़दूर बिहार के किस क्षेत्र से भेजे जाते थे?",
            "पश्चिमी क्षेत्र (सारण, शाहाबाद, चम्पारण)"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "1M OMR",
            "From which region of Bihar were Girmitiya workers sent?",
            "Western region of Bihar"
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2023",
            "1M OMR",
            "विश्व में सर्वप्रथम मुद्रण की शुरुआत कहाँ हुई?",
            "चीन में (कागज़ का आविष्कार भी चीन में)"
          ],
          "cells_en": [
            "2018, 2020, 2023",
            "1M OMR",
            "Where did printing originate in the world?",
            "China (paper was also invented in China)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "1M OMR",
            "किस पत्र ने रातोंरात वर्नाक्युलर प्रेस एक्ट से बचने हेतु अपनी भाषा बदली?",
            "अमृत बाज़ार पत्रिका (बंगाली से अंग्रेज़ी)"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "1M OMR",
            "Which paper changed language overnight to evade VPA 1878?",
            "Amrita Bazar Patrika (Bengali to English)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2023, 2025",
            "2M लघु",
            "1929 के आर्थिक संकट (महामंदी) के दो मुख्य कारण लिखें।",
            "(1) कृषि क्षेत्र में अति-उत्पादन से कीमतों का गिरना, (2) अमेरिकी शेयर बाज़ार क्रैश व यूरोपीय कर्ज़ वापसी।"
          ],
          "cells_en": [
            "2019, 2023, 2025",
            "2M Short",
            "Write two causes of the 1929 Great Depression.",
            "(1) Agricultural overproduction crashing prices, (2) US stock crash & loan recall."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "4M/5M दीर्घ",
            "भारतीय राष्ट्रीय आंदोलन में प्रेस की भूमिका की विवेचना करें।",
            "4 बिंदु: ब्रिटिश शोषण का पर्दाफाश, सामाजिक सुधार (राजा राममोहन राय), राष्ट्रव्यापी एकता, बिहार प्रेस व दमन विरोध।"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "4M/5M Long",
            "Discuss the role of the press in India’s freedom struggle.",
            "4 headings: Exposing exploitation, social reform, national unity, Bihar press & resisting censorship."
          ]
        }
      ]
    },
    "concept_md_hi": "### अतिरिक्त हाई-यील्ड 2-अंकीय PYQ उत्तर\n- **ब्रेटन वुड्स सम्मेलन (1944) का मुख्य उद्देश्य (BSEB 2021, 2023):** द्वितीय विश्व युद्ध से तबाह विश्व में आर्थिक स्थिरता, पूर्ण रोज़गार व अंतर्राष्ट्रीय व्यापार संतुलन बनाए रखने हेतु **IMF** और **विश्व बैंक** की स्थापना करना।\n- **रूसो कौन था? (BSEB 2020, 2024):** रूसो (जीन जैक्स रूसो) 18वीं सदी का महान **फ्रांसीसी दार्शनिक** था जिसने *सोशल कॉन्ट्रैक्ट* लिखकर जन-संप्रभुता व फ्रांसीसी क्रांति को प्रेरित किया।",
    "concept_md_en": "### Extra High-Yield 2-Mark PYQ Answers\n- **Objective of Bretton Woods Conference (1944) (BSEB 2021, 2023):** Ensure post-WWII global economic stability, full employment, and trade balance by creating the **IMF** and **World Bank**.\n- **Who was Rousseau? (BSEB 2020, 2024):** Great 18th-century **French philosopher** whose *Social Contract* inspired popular sovereignty and the French Revolution.",
    "exam_tip_hi": "बाल गंगाधर तिलक के दो पत्रों की भाषा में उलझन न हो: **मराठा = अंग्रेज़ी भाषा में**, और **केसरी = मराठी भाषा में** छपता था!",
    "exam_tip_en": "Never mix up B.G. Tilak’s two papers: **Maratha was in English**, and **Kesari was in Marathi**!",
    "glossary_terms": [
      {
        "term_hi": "न्यू डील (New Deal)",
        "term_en": "New Deal",
        "pronunciation_hi": "न्यू डील",
        "definition_hi": "1929 की महामंदी से अमेरिका को उबारने हेतु राष्ट्रपति फ्रैंकलिन डी. रूज़वेल्ट की आर्थिक सुधार योजना।",
        "definition_en": "Economic recovery programme launched by US President Franklin D. Roosevelt after the 1929 Depression."
      }
    ],
    "quick_check": {
      "q_hi": "किस देश के दार्शनिक थे जीन जैक्स रूसो?",
      "q_en": "Which country did philosopher Jean-Jacques Rousseau belong to?",
      "answer_hi": "फ्रांस के दार्शनिक।",
      "answer_en": "France."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1764 / 1815",
      "fact_hi": "स्पिनिंग जेनी (जेम्स हारग्रीव्स) तथा सेफ्टी लैंप (हम्फ्री डेवी, 1815)।",
      "fact_en": "Spinning Jenny (James Hargreaves) and Safety Lamp (Humphry Davy, 1815)."
    },
    {
      "tag": "1854 / 1907",
      "fact_hi": "बंबई प्रथम सूती मिल (1854), पहला फैक्ट्री एक्ट (1881), TISCO जमशेदपुर (1907), कलकत्ता जूट मिल (1917)।",
      "fact_en": "Bombay Cotton Mill (1854), Factory Act (1881), TISCO (1907), Kolkata Jute Mill (1917)."
    },
    {
      "tag": "1786 गोलघर",
      "fact_hi": "पटना में गोलघर अनाज भंडारण हेतु बना; सिखों के 10वें गुरु गोविन्द सिंह का जन्मस्थान पटना।",
      "fact_en": "Patna Golghar built for grain storage (1786); Patna is Guru Govind Singh’s birthplace."
    },
    {
      "tag": "1929 / 1944",
      "fact_hi": "विश्वव्यापी आर्थिक महामंदी (1929) तथा ब्रेटन वुड्स सम्मेलन (1944 — IMF व विश्व बैंक)।",
      "fact_en": "Great Depression (1929) and Bretton Woods Conference (1944 — IMF & World Bank)."
    },
    {
      "tag": "चीन / गुटेनबर्ग",
      "fact_hi": "मुद्रण की शुरुआत चीन में; गुटेनबर्ग (जर्मनी) ने सर्वप्रथम बाइबिल छापी।",
      "fact_en": "Printing originated in China; Gutenberg (Germany) printed the Bible first."
    },
    {
      "tag": "1878 VPA",
      "fact_hi": "वर्नाक्युलर प्रेस एक्ट (लॉर्ड लिटन) से बचने हेतु अमृत बाज़ार पत्रिका रातोंरात अंग्रेज़ी बनी।",
      "fact_en": "Amrita Bazar Patrika switched overnight to English to escape Lord Lytton’s 1878 VPA."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "गिरमिटिया मज़दूरों के लिए बिहार का पूर्वी या उत्तरी क्षेत्र लिख देना।",
      "mistake_en": "Selecting Eastern or Northern Bihar for Girmitiya recruitment.",
      "fix_hi": "SCERT बिहार के अनुसार गिरमिटिया मज़दूर मुख्यतः बिहार के \"पश्चिमी क्षेत्र\" से भेजे जाते थे।",
      "fix_en": "Per SCERT Bihar, Girmitiya labourers were recruited predominantly from \"Western Bihar\"."
    },
    {
      "mistake_hi": "गुटेनबर्ग की जन्मभूमि इंग्लैंड या अमेरिका लिख देना।",
      "mistake_en": "Writing England or USA as Gutenberg’s birthplace.",
      "fix_hi": "योहान गुटेनबर्ग का जन्म जर्मनी (मेंज नगर) में हुआ और उन्होंने सबसे पहले बाइबिल छापी।",
      "fix_en": "Johann Gutenberg was born in Germany (Mainz) and printed the Bible first."
    },
    {
      "mistake_hi": "तिलक के \"मराठा\" पत्र को मराठी भाषा का मान लेना।",
      "mistake_en": "Assuming Tilak’s \"Maratha\" newspaper was written in Marathi.",
      "fix_hi": "मराठा = अंग्रेज़ी में, जबकि केसरी = मराठी भाषा में प्रकाशित होता था!",
      "fix_en": "Maratha was in English, whereas Kesari was published in Marathi!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "स्पिनिंग जेनी, सेफ्टी लैंप, TISCO (1907) व स्लम पद्धति",
      "topic_en": "Industrial Inventions, TISCO (1907) & Slums",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "पटना का गोलघर (1786), गार्डन सिटी व पाटलिपुत्र इतिहास",
      "topic_en": "Patna Golghar (1786), Garden City & Pataliputra",
      "years": [
        "2019",
        "2021",
        "2023"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "गिरमिटिया मज़दूर, रेशम मार्ग, 1929 महामंदी व ब्रेटन वुड्स (1944)",
      "topic_en": "Girmitiya, Silk Route, 1929 Depression & Bretton Woods",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "गुटेनबर्ग, वर्नाक्युलर प्रेस एक्ट (1878) व भारतीय प्रेस की भूमिका",
      "topic_en": "Gutenberg, VPA (1878) & Role of Indian Press",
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
  'bseb-10-sst-ch7',
  3,
  'विद्यार्थी औद्योगिक क्रांति व भारतीय कारखानों के उदय, शहरीकरण व पटना के ऐतिहासिक महत्व, रेशम मार्ग व बिहार के गिरमिटिया इतिहास तथा भारतीय स्वतंत्रता संग्राम में प्रेस की भूमिका को स्पष्ट कर सकेंगे।',
  'Students will explain Industrialization & Indian mills, Urbanization & Patna’s heritage, Silk Route & Bihar’s Girmitiya history, and the printing press’s role in Indian nationalism.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "औद्योगीकरण, आविष्कार (1764–1907) व शहरीकरण (पटना गोलघर)",
    "phase_en": "Industrial Inventions (1764–1907) & Urbanization (Patna)",
    "teacher_action_hi": "स्पिनिंग जेनी, सेफ्टी लैंप, TISCO (1907) व फैक्ट्री एक्ट (1881) का चार्ट बनाकर पटना गोलघर (1786) व गार्डन सिटी समझाएँ।",
    "teacher_action_en": "Chart Spinning Jenny, Safety Lamp, TISCO (1907), Factory Act (1881), then discuss Patna Golghar (1786) & Garden City.",
    "student_check_hi": "पूछें: सेफ्टी लैंप किसने बनाया और पटना का गोलघर किस उद्देश्य से बना?",
    "student_check_en": "Ask: Who invented the Safety Lamp, and why was Patna’s Golghar built?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "रेशम मार्ग, बिहार के गिरमिटिया मज़दूर व 1929–1944 विश्व अर्थव्यवस्था",
    "phase_en": "Silk Route, Bihar’s Girmitiya & 1929–1944 Global Economy",
    "teacher_action_hi": "भोजपुरी प्रवासी संस्कृति (मॉरीशस-फिजी) से जोड़कर गिरमिटिया प्रथा, 1929 महामंदी व 1944 ब्रेटन वुड्स (IMF/विश्व बैंक) पढ़ाएँ।",
    "teacher_action_en": "Connect Bhojpuri diaspora (Mauritius/Fiji) to Girmitiya labour, then teach the 1929 Depression and 1944 Bretton Woods.",
    "student_check_hi": "पूछें: गिरमिटिया मज़दूर बिहार के किस क्षेत्र से जाते थे और ब्रेटन वुड्स से कौन-सी 2 संस्थाएँ बनीं?",
    "student_check_en": "Ask: Which Bihar region sent most Girmitiya workers, and which 2 bodies came from Bretton Woods?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "गुटेनबर्ग मुद्रण क्रांति व भारतीय राष्ट्रवादी प्रेस",
    "phase_en": "Gutenberg Print Revolution & Indian Nationalist Press",
    "teacher_action_hi": "चीन → गुटेनबर्ग (बाइबिल) → मार्टिन लूथर → वर्नाक्युलर प्रेस एक्ट (1878) व अमृत बाज़ार पत्रिका की रोमांचक कहानी सुनाएँ।",
    "teacher_action_en": "Trace China → Gutenberg (Bible) → Martin Luther → 1878 Vernacular Press Act and Amrita Bazar Patrika’s overnight switch.",
    "student_check_hi": "छात्रों से गांधीजी, तिलक और राजा राममोहन राय के 1-1 समाचारपत्र का नाम पूछें।",
    "student_check_en": "Ask students to name one newspaper each by Gandhi, Tilak, and Raja Ram Mohan Roy."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "उद्योग, शहर व विश्व बाज़ार सूत्र",
    "heading_en": "Industry, City & Global Trade Keys",
    "points_hi": [
      "स्पिनिंग जेनी = हारग्रीव्स | सेफ्टी लैंप = हम्फ्री डेवी | TISCO = 1907 | फैक्ट्री एक्ट = 1881",
      "गार्डन सिटी = एबेनेज़र हावर्ड | लंदन शिक्षा = 1870 | गोलघर = 1786 (अनाज भंडारण)",
      "रेशम मार्ग = चीन | गिरमिटिया = पश्चिमी बिहार | महामंदी = 1929 | ब्रेटन वुड्स = 1944"
    ],
    "points_en": [
      "Spinning Jenny = Hargreaves | Safety Lamp = Davy | TISCO = 1907 | Factory Act = 1881",
      "Garden City = Howard | London schooling = 1870 | Golghar = 1786 (grain)",
      "Silk Route = China | Girmitiya = Western Bihar | Depression = 1929 | Bretton Woods = 1944"
    ]
  },
  {
    "heading_hi": "मुद्रण व भारतीय प्रेस बॉक्स",
    "heading_en": "Print & Indian Press Box",
    "points_hi": [
      "मुद्रण शुरुआत = चीन | गुटेनबर्ग (जर्मनी) = बाइबिल | मार्टिन लूथर = \"ईश्वर की महानतम देन\"",
      "बंगाल गज़ट (1780) = हिक्की | संवाद कौमुदी = राजा राममोहन राय | यंग इंडिया = महात्मा गांधी",
      "वर्नाक्युलर प्रेस एक्ट (1878, लिटन) → रातोंरात अंग्रेज़ी बनी = अमृत बाज़ार पत्रिका"
    ],
    "points_en": [
      "Print origin = China | Gutenberg (Germany) = Bible | Luther = \"Ultimate gift of God\"",
      "Bengal Gazette (1780) = Hicky | Samvad Kaumudi = R.R.M. Roy | Young India = Gandhi",
      "Vernacular Press Act (1878, Lytton) → Amrita Bazar Patrika turned English overnight"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "समाचारपत्र और संपादक जोड़ी खेल",
    "title_en": "Newspaper & Editor Matching Relay",
    "materials_hi": "6 पर्चियाँ (अखबार) व 6 पर्चियाँ (संपादक)",
    "materials_en": "6 newspaper slips and 6 editor slips",
    "steps_hi": "12 विद्यार्थी कक्षा में अपने सही जोड़ीदार (जैसे यंग इंडिया ↔ महात्मा गांधी, केसरी ↔ तिलक) को खोजकर 1 तथ्य सुनाएँ।",
    "steps_en": "12 students find their matching partner (e.g., Young India ↔ Gandhi, Kesari ↔ Tilak) and share 1 board fact."
  },
  {
    "title_hi": "एक मिनट का बोर्ड प्रेस संवाद",
    "title_en": "One-Minute 1878 Newsroom Roleplay",
    "materials_hi": "स्लेट या कॉपी का पन्ना",
    "materials_en": "Notebook sheet",
    "steps_hi": "दो विद्यार्थी अमृत बाज़ार पत्रिका के संपादक बनकर समझाएँ कि उन्होंने 1878 में अखबार को रातोंरात अंग्रेज़ी क्यों किया।",
    "steps_en": "Two students role-play Amrita Bazar Patrika editors explaining their overnight switch to English in 1878."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "स्पिनिंग जेनी, सेफ्टी लैंप, गोलघर, गिरमिटिया और गुटेनबर्ग पर 2-2 पंक्तियाँ लिखें।",
    "task_en": "Write 2 lines each on Spinning Jenny, Safety Lamp, Golghar, Girmitiya, and Gutenberg."
  },
  {
    "level": "BOARD",
    "task_hi": "1929 की महामंदी के कारण और वर्नाक्युलर प्रेस एक्ट (1878) पर लघु उत्तर लिखें।",
    "task_en": "Write short answers on causes of the 1929 Depression and the Vernacular Press Act (1878)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "भारतीय राष्ट्रीय आंदोलन में समाचारपत्रों एवं मुद्रण संस्कृति की भूमिका पर 150 शब्दों का उत्तर लिखें।",
    "task_en": "Write a 150-word structured answer on the role of newspapers and print in India’s freedom struggle."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मुद्रण की पहली शुरुआत जर्मनी से मान लेते हैं।",
    "misconception_en": "Students think printing first started in Germany.",
    "correction_hi": "विश्व में सर्वप्रथम वुडब्लॉक मुद्रण और कागज़ की शुरुआत चीन में हुई; आधुनिक छापाखाना जर्मनी में गुटेनबर्ग ने बनाया।",
    "correction_en": "Woodblock printing and paper originated in China; Gutenberg built the modern movable-type press in Germany."
  },
  {
    "misconception_hi": "विद्यार्थी पटना गोलघर को सैन्य किला या राजमहल लिख देते हैं।",
    "misconception_en": "Students write that Patna Golghar was built as a fort or palace.",
    "correction_hi": "1770 के अकाल के बाद 1786 में गोलघर केवल \"अनाज भंडारण\" के उद्देश्य से बनवाया गया था।",
    "correction_en": "Golghar was built in 1786 specifically for \"grain storage\" after the 1770 famine."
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
    '10000014-0007-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Safety Lamp & TISCO', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'सेफ्टी लैंप का आविष्कार किसने किया और TISCO की स्थापना कब हुई?',
    'Who invented the Safety Lamp and when was TISCO established?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कोयला खदानों के लिए \"सेफ्टी लैंप\" किसने बनाया और जमशेदजी टाटा ने TISCO की स्थापना कब की?",
  "front_en": "Who invented the \"Safety Lamp\" for coal miners and when did Jamshedji Tata found TISCO?",
  "back_hi": "सेफ्टी लैंप: हम्फ्री डेवी (1815 ई.) · टाटा आयरन एंड स्टील कंपनी (TISCO): 1907 ई. (साकची / जमशेदपुर)।",
  "back_en": "Safety Lamp: Humphry Davy (1815) · Tata Iron and Steel Company (TISCO): 1907 (Sakchi / Jamshedpur).",
  "pronunciation_hi": "हम्-फ्री डे-वी ए-वं टिस-को",
  "mnemonic_hi": "हम्फ्री डेवी (1815 सेफ्टी लैंप) + टाटा TISCO (1907) = पक्के 2 OMR अंक!",
  "mnemonic_en": "Humphry Davy (1815 Safety Lamp) + Tata TISCO (1907) = 2 sure OMR marks!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Gutenberg & Luther', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'योहान गुटेनबर्ग किस देश के थे और उन्होंने सर्वप्रथम कौन-सी पुस्तक छापी?',
    'Which country was Johann Gutenberg from and what was the first book he printed?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "गुटेनबर्ग का जन्म कहाँ हुआ, उन्होंने सबसे पहले कौन-सी पुस्तक छापी और मार्टिन लूथर ने मुद्रण को क्या कहा?",
  "front_en": "Where was Gutenberg born, what was his first printed book, and what did Martin Luther call printing?",
  "back_hi": "जन्म: जर्मनी (मेंज नगर) · पहली पुस्तक: बाइबिल · मार्टिन लूथर: \"मुद्रण ईश्वर की दी हुई महानतम देन है, सबसे बड़ा तोहफा है।\"",
  "back_en": "Birthplace: Germany (Mainz) · First book: The Bible · Martin Luther: \"Printing is the ultimate gift of God and the greatest one.\"",
  "pronunciation_hi": "यो-हान गु-टेन-बर्ग",
  "mnemonic_hi": "जर्मनी का गुटेनबर्ग → बाइबिल छापी → लूथर बोले ईश्वर का सबसे बड़ा तोहफा!",
  "mnemonic_en": "Germany’s Gutenberg → printed Bible → Luther hailed it God’s ultimate gift!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Modern World Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'आधुनिक विश्व व मुद्रण संस्कृति के प्रमुख तथ्यों का सही मिलान करें:',
    'Match key figures and facts from Industrialization, Urbanization, and Print Culture:',
    NULL, NULL,
    'हारग्रीव्स ने स्पिनिंग जेनी बनाई, हावर्ड ने गार्डन सिटी दी, गांधीजी ने यंग इंडिया और लिटन ने 1878 प्रेस एक्ट लाया।', 'Link Hargreaves to Spinning Jenny, Howard to Garden City, Gandhi to Young India, and Lytton to VPA 1878.',
    'जेम्स हारग्रीव्स = स्पिनिंग जेनी, एबेनेज़र हावर्ड = गार्डन सिटी, महात्मा गांधी = यंग इंडिया/हरिजन, लॉर्ड लिटन = वर्नाक्युलर प्रेस एक्ट (1878)।', 'James Hargreaves = Spinning Jenny, Ebenezer Howard = Garden City, Mahatma Gandhi = Young India, Lord Lytton = Vernacular Press Act (1878).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "व्यक्ति को सही आविष्कार / योजना / पत्र से मिलाएँ",
  "instruction_en": "Match each person with the exact invention, plan, or publication",
  "pairs": [
    {
      "id": "m1",
      "left_hi": "जेम्स हारग्रीव्स",
      "left_en": "James Hargreaves",
      "right_hi": "स्पिनिंग जेनी का आविष्कार",
      "right_en": "Invention of Spinning Jenny"
    },
    {
      "id": "m2",
      "left_hi": "एबेनेज़र हावर्ड",
      "left_en": "Ebenezer Howard",
      "right_hi": "गार्डन सिटी की अवधारणा",
      "right_en": "Garden City concept"
    },
    {
      "id": "m3",
      "left_hi": "महात्मा गांधी",
      "left_en": "Mahatma Gandhi",
      "right_hi": "यंग इंडिया व हरिजन का संपादन",
      "right_en": "Editor of Young India & Harijan"
    },
    {
      "id": "m4",
      "left_hi": "लॉर्ड लिटन (1878)",
      "left_en": "Lord Lytton (1878)",
      "right_hi": "वर्नाक्युलर प्रेस एक्ट लागू किया",
      "right_en": "Enacted Vernacular Press Act"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Golghar Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'पटना के गोलघर से संबंधित सटीक ऐतिहासिक वाक्य क्रम में जोड़ें:',
    'Order the tokens to form the accurate historical sentence on Patna’s Golghar:',
    NULL, NULL,
    '1786 में पटना के गोलघर का निर्माण अनाज भंडारण हेतु किया गया था।', 'Patna’s Golghar was built in 1786 for grain storage.',
    'पटना में गोलघर का निर्माण 1786 में अनाज रखने के लिए हुआ।', 'Patna’s Golghar was constructed in 1786 for storing grain.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पटना के गोलघर का सही ऐतिहासिक कथन क्रम में बनाएँ",
  "prompt_en": "Assemble the exact historical sentence on Patna’s Golghar",
  "grammar_formula": "स्थान + स्मारक + वर्ष + उद्देश्य",
  "tokens": [
    "पटना में",
    "गोलघर का निर्माण",
    "1786 ई. में",
    "अनाज रखने हेतु",
    "हुआ"
  ],
  "distractors": [
    "1854 ई. में",
    "सैन्य किले हेतु",
    "कलकत्ता में"
  ],
  "correct_sentence": "पटना में गोलघर का निर्माण 1786 ई. में अनाज रखने हेतु हुआ",
  "pronunciation_hi": "पट-ना में गोल-घर का निर-माण स-त्रह सौ छि-या-सी ईस-वी में अ-नाज र-ख-ने हे-तु हु-आ"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch7', 'VPA Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'वर्नाक्युलर प्रेस एक्ट (1878) से जुड़ी प्रसिद्ध घटना का वाक्य क्रम में सजाएँ:',
    'Arrange the tokens to describe the famous event linked to the Vernacular Press Act (1878):',
    NULL, NULL,
    'अमृत बाज़ार पत्रिका ने 1878 के कानून से बचने के लिए रातोंरात भाषा बदल ली थी।', 'Amrita Bazar Patrika switched its language overnight to escape the 1878 Act.',
    'अमृत बाज़ार पत्रिका ने वर्नाक्युलर प्रेस एक्ट से बचने हेतु रातोंरात भाषा बदली।', 'Amrita Bazar Patrika changed its language overnight to evade the Vernacular Press Act.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अमृत बाज़ार पत्रिका की ऐतिहासिक घटना क्रम में जोड़ें",
  "prompt_en": "Order the tokens to form the Amrita Bazar Patrika historical fact",
  "grammar_formula": "समाचारपत्र + कानून + रणनीति + क्रिया",
  "tokens": [
    "अमृत बाज़ार पत्रिका ने",
    "वर्नाक्युलर प्रेस एक्ट से",
    "बचने हेतु",
    "रातोंरात भाषा",
    "बदल दी"
  ],
  "distractors": [
    "बंगाल गज़ट ने",
    "रॉलेट एक्ट से",
    "प्रकाशन बंद"
  ],
  "correct_sentence": "अमृत बाज़ार पत्रिका ने वर्नाक्युलर प्रेस एक्ट से बचने हेतु रातोंरात भाषा बदल दी",
  "pronunciation_hi": "अ-मृत बा-ज़ार प-त्रि-का ने वर-ना-क्यु-लर प्रेस एक्ट से ब-च-ने हे-तु रा-तों-रात भा-षा ब-दल दी"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Press Censorship Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'मार्च 1878 में लॉर्ड लिटन का वर्नाक्युलर प्रेस एक्ट लागू होते ही राष्ट्रवादी बंगाली अखबार के संपादक का सबसे चतुर ऐतिहासिक कदम चुनें:',
    'Choose the clever historic step taken by a nationalist Bengali paper’s editors when Lord Lytton passed the Vernacular Press Act (1878):',
    NULL, NULL,
    'यह कानून केवल भारतीय देशी भाषाओं (Vernacular) के अखबारों पर लागू होता था, अंग्रेज़ी अखबारों पर नहीं!', 'The Act targeted Indian vernacular-language newspapers only, not English-language newspapers!',
    'शिशिर कुमार घोष व मोतीलाल घोष ने अपनी "अमृत बाज़ार पत्रिका" को रातोंरात बंगाली से अंग्रेज़ी समाचारपत्र में बदल दिया, जिससे 1878 का वर्नाक्युलर प्रेस एक्ट उस पर लागू नहीं हो सका।', 'The Ghosh brothers converted "Amrita Bazar Patrika" overnight from Bengali into an English daily, legally bypassing the 1878 Vernacular Press Act.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "कलकत्ता न्यूज़ रूम परिदृश्य (14 मार्च 1878 — प्रेस सेंसरशिप)",
  "scene_title_en": "Kolkata Newsroom Scenario (14 March 1878 — Press Censorship)",
  "prompt_hi": "वायसराय लॉर्ड लिटन ने देशी भाषा के राष्ट्रवादी अखबारों की मशीन ज़ब्त करने का कानून पारित कर दिया है। अखबार को जीवित रखने का सबसे चतुर कानूनी उपाय क्या था?",
  "prompt_en": "Viceroy Lord Lytton has just passed a law to confiscate Indian-language nationalist presses. What was the smartest historic move to survive?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "वर्नाक्युलर प्रेस एक्ट (1878) का दायरा",
    "title_en": "Scope of the Vernacular Press Act (1878)",
    "headers_hi": [
      "समाचारपत्र श्रेणी",
      "1878 कानून का प्रभाव"
    ],
    "headers_en": [
      "Newspaper Category",
      "Effect of 1878 Act"
    ],
    "rows": [
      {
        "cells_hi": [
          "देशी भाषा (बंगाली, हिंदी, उर्दू आदि)",
          "कठोर सेंसरशिप व प्रेस ज़ब्ती का खतरा"
        ],
        "cells_en": [
          "Indian Vernacular Languages",
          "Strict censorship & press seizure"
        ]
      },
      {
        "cells_hi": [
          "अंग्रेज़ी भाषा के समाचारपत्र",
          "इस कानून के दायरे से बाहर"
        ],
        "cells_en": [
          "English-Language Newspapers",
          "Exempt from this Act"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "अखबार को रातोंरात बंगाली से अंग्रेज़ी में परिवर्तित कर प्रकाशित करना",
      "label_en": "Converting the newspaper overnight from Bengali into English"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "प्रेस हमेशा के लिए बंद कर ब्रिटिश सरकार की प्रशंसा लिखना",
      "label_en": "Shutting the press forever and praising British policies"
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "मुद्रण छोड़कर केवल हस्तलिखित ताड़पत्र बाँटना",
      "label_en": "Abandoning printing to distribute handwritten palm leaves"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "अखबार का कार्यालय लंदन स्थानांतरित कर देना",
      "label_en": "Relocating the entire press office to London"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Safety Lamp MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सेफ्टी लैंप (Safety Lamp) का आविष्कार किसने किया था?',
    'Who invented the Safety Lamp?',
    $json$[{"key":"A","text_hi":"हम्फ्री डेवी","text_en":"Humphry Davy"},{"key":"B","text_hi":"जेम्स हारग्रीव्स","text_en":"James Hargreaves"},{"key":"C","text_hi":"जॉन के","text_en":"John Kay"},{"key":"D","text_hi":"क्रॉम्पटन","text_en":"Samuel Crompton"}]$json$::jsonb, 'A',
    'इस अंग्रेज़ रसायनशास्त्री ने 1815 में कोयला खदान मज़दूरों की सुरक्षा हेतु यह लैंप बनाया।', 'This English chemist created the miner’s lamp in 1815 to prevent coal-mine explosions.',
    'हम्फ्री डेवी ने 1815 ई. में कोयला खदानों में सुरक्षित प्रकाश हेतु सेफ्टी लैंप का आविष्कार किया।', 'Humphry Davy invented the Safety Lamp in 1815 for coal miners.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Girmitiya Bihar MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'गिरमिटिया मज़दूर बिहार के किस क्षेत्र से सर्वाधिक भेजे जाते थे?',
    'From which region of Bihar were most Girmitiya labourers sent abroad?',
    $json$[{"key":"A","text_hi":"पूर्वी क्षेत्र","text_en":"Eastern region"},{"key":"B","text_hi":"पश्चिमी क्षेत्र","text_en":"Western region"},{"key":"C","text_hi":"उत्तरी क्षेत्र","text_en":"Northern region"},{"key":"D","text_hi":"दक्षिणी क्षेत्र","text_en":"Southern region"}]$json$::jsonb, 'B',
    'सारण, शाहाबाद (भोजपुर) और चम्पारण वाला भोजपुरी भाषी इलाका बिहार की किस दिशा में है?', 'In which direction of Bihar do the Bhojpuri districts of Saran, Bhojpur, and Champaran lie?',
    'गिरमिटिया मज़दूर मुख्यतः बिहार के पश्चिमी क्षेत्र (शाहाबाद, सारण, चम्पारण) से मॉरीशस, फिजी व कैरेबियाई द्वीपों में भेजे जाते थे।', 'Girmitiya indentured workers were recruited largely from Western Bihar (Shahabad, Saran, Champaran).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Print Origin MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'विश्व में सर्वप्रथम मुद्रण (छपाई) की शुरुआत किस देश में हुई थी?',
    'In which country did printing originate first in the world?',
    $json$[{"key":"A","text_hi":"भारत","text_en":"India"},{"key":"B","text_hi":"जापान","text_en":"Japan"},{"key":"C","text_hi":"चीन","text_en":"China"},{"key":"D","text_hi":"जर्मनी","text_en":"Germany"}]$json$::jsonb, 'C',
    'इसी एशियाई देश में कागज़ और लकड़ी के ब्लॉक (वुडब्लॉक) से छपाई दोनों की शुरुआत हुई।', 'Both paper and woodblock printing originated in this East Asian country.',
    'विश्व में सर्वप्रथम कागज़ और मुद्रण की शुरुआत चीन में हुई (बाद में जर्मनी में गुटेनबर्ग ने आधुनिक छापाखाना बनाया)।', 'Paper and earliest printing began in China (later Gutenberg developed movable-type printing in Germany).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Bretton Woods MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'अंतर्राष्ट्रीय मुद्रा कोष (IMF) व विश्व बैंक को जन्म देने वाला "ब्रेटन वुड्स सम्मेलन" किस वर्ष हुआ था?',
    'In which year was the "Bretton Woods Conference" held, creating the IMF and World Bank?',
    $json$[{"key":"A","text_hi":"1945 ई.","text_en":"1945"},{"key":"B","text_hi":"1947 ई.","text_en":"1947"},{"key":"C","text_hi":"1952 ई.","text_en":"1952"},{"key":"D","text_hi":"1944 ई.","text_en":"1944"}]$json$::jsonb, 'D',
    'यह सम्मेलन द्वितीय विश्व युद्ध समाप्त होने से ठीक एक वर्ष पूर्व अमेरिका में आयोजित हुआ था।', 'Held in the USA one year before World War II ended.',
    'जुलाई 1944 में अमेरिका के न्यू हैम्पशायर में ब्रेटन वुड्स सम्मेलन हुआ जिसमें IMF व विश्व बैंक की नींव पड़ी।', 'The Bretton Woods Conference took place in July 1944 in the USA, establishing the IMF and World Bank.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Martin Luther Quote MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'किसने कहा था — "मुद्रण ईश्वर की दी हुई महानतम देन है, सबसे बड़ा तोहफा है"?',
    'Who said — "Printing is the ultimate gift of God and the greatest one"?',
    $json$[{"key":"A","text_hi":"मार्टिन लूथर","text_en":"Martin Luther"},{"key":"B","text_hi":"महात्मा गांधी","text_en":"Mahatma Gandhi"},{"key":"C","text_hi":"योहान गुटेनबर्ग","text_en":"Johann Gutenberg"},{"key":"D","text_hi":"जीन जैक्स रूसो","text_en":"Jean-Jacques Rousseau"}]$json$::jsonb, 'A',
    'वे जर्मनी के प्रसिद्ध प्रोटेस्टेंट धर्मसुधारक थे जिनकी 95 थीसिस छपाई से पूरे यूरोप में फैल गईं।', 'He was the German Protestant reformer whose 95 Theses spread across Europe via print.',
    'जर्मन धर्मसुधारक मार्टिन लूथर ने मुद्रण कला की प्रशंसा करते हुए इसे ईश्वर का महानतम तोहफा कहा था।', 'German religious reformer Martin Luther hailed printing as the ultimate gift of God.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch7', 'TISCO Year MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'जमशेदजी टाटा ने "टाटा आयरन एंड स्टील कंपनी (TISCO)" की स्थापना किस वर्ष की थी?',
    'In which year did Jamshedji Tata establish Tata Iron and Steel Company (TISCO)?',
    $json$[{"key":"A","text_hi":"1854 ई.","text_en":"1854"},{"key":"B","text_hi":"1907 ई.","text_en":"1907"},{"key":"C","text_hi":"1915 ई.","text_en":"1915"},{"key":"D","text_hi":"1923 ई.","text_en":"1923"}]$json$::jsonb, 'B',
    'यह कंपनी सूरत कांग्रेस विभाजन वाले वर्ष में साकची (जमशेदपुर) में स्थापित हुई थी।', 'Established at Sakchi (Jamshedpur) in the very first decade of the 20th century.',
    'टाटा आयरन एंड स्टील कंपनी (TISCO) की स्थापना 1907 ई. में साकची (वर्तमान जमशेदपुर) में हुई थी।', 'TISCO was founded in 1907 at Sakchi (present-day Jamshedpur).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Great Depression MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'विश्वव्यापी आर्थिक संकट (महामंदी) किस वर्ष आरंभ हुआ था?',
    'In which year did the global Great Depression begin?',
    $json$[{"key":"A","text_hi":"1914 ई.","text_en":"1914"},{"key":"B","text_hi":"1922 ई.","text_en":"1922"},{"key":"C","text_hi":"1929 ई.","text_en":"1929"},{"key":"D","text_hi":"1939 ई.","text_en":"1939"}]$json$::jsonb, 'C',
    'यह वही वर्ष था जब भारत में कांग्रेस का प्रसिद्ध लाहौर अधिवेशन (पूर्ण स्वराज) हुआ था।', 'It began in the same year as the historic Lahore Congress session of Purna Swaraj.',
    'विश्वव्यापी आर्थिक महामंदी 1929 ई. में अमेरिका से आरंभ होकर पूरे विश्व में फैल गई।', 'The worldwide Great Depression began in 1929 in the USA.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Gutenberg Bible MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'जर्मनी के योहान गुटेनबर्ग ने अपने छापेखाने में सर्वप्रथम किस पुस्तक की छपाई की थी?',
    'Which book was the very first printed by Germany’s Johann Gutenberg on his press?',
    $json$[{"key":"A","text_hi":"कुरान","text_en":"Quran"},{"key":"B","text_hi":"गीता","text_en":"Gita"},{"key":"C","text_hi":"हदीस","text_en":"Hadith"},{"key":"D","text_hi":"बाइबिल","text_en":"Bible"}]$json$::jsonb, 'D',
    'लगभग 1448–1455 के बीच उन्होंने ईसाई धर्म के पवित्र ग्रंथ की 180 प्रतियाँ छापीं।', 'He printed about 180 copies of the sacred Christian scripture in the mid-15th century.',
    'योहान गुटेनबर्ग ने सर्वप्रथम "बाइबिल" की छपाई की थी जिसे गुटेनबर्ग बाइबिल कहा जाता है।', 'Johann Gutenberg’s first printed book was the "Bible" (the Gutenberg Bible).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Slum System 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    '"स्लम पद्धति" (Slum System) की शुरुआत कैसे हुई? संक्षेप में लिखें।',
    'How did the "Slum System" originate? Explain briefly.',
    NULL, NULL,
    'औद्योगीकरण से गाँवों के मज़दूरों का शहर पलायन और कारखानों के पास तंग अस्वच्छ बस्तियाँ लिखें।', 'Connect industrialization, rural migration to factories, and cramped unsanitary worker quarters.',
    NULL, NULL,
    'औद्योगिक क्रांति के बाद बड़े-बड़े कारखाने शहरों में खुले जहाँ काम की तलाश में गाँवों से लाखों मज़दूर पहुँचे। कम मज़दूरी के कारण ये श्रमिक कारखानों के आसपास **छोटे, तंग, गंदे और पेयजल-स्वच्छता से वंचित घरों** में रहने को मजबूर हुए। इन्हीं अस्वच्छ श्रमिक बस्तियों से **"स्लम पद्धति"** की शुरुआत हुई।', 'Industrialization drew millions of rural workers into factory towns. Paid meager wages, labourers were forced to crowd into **cramped, unsanitary settlements lacking clean water and ventilation** near mills — giving rise to the **"Slum System"**.',
    $json$[{"cue_hi":"औद्योगीकरण → ग्रामीण मज़दूरों का शहर पलायन","cue_en":"Industrialization → rural migration to cities"},{"cue_hi":"कारखानों के पास तंग व अस्वच्छ श्रमिक बस्तियाँ = स्लम","cue_en":"Cramped unsanitary quarters near mills = Slums"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"औद्योगीकरण व मज़दूरों के शहरी प्रवासन का कारण","criterion_en":"Links origin to industrialization & worker migration"},{"step_no":2,"marks":1,"criterion_hi":"तंग, अस्वच्छ व सुविधाहीन श्रमिक बस्तियों (स्लम) का स्पष्ट वर्णन","criterion_en":"Describes cramped, unsanitary slum conditions clearly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0007-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch7', 'Indian Press 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'भारतीय राष्ट्रीय आंदोलन में प्रेस (समाचारपत्रों) की भूमिका का वर्णन करें।',
    'Describe the role of the Press (newspapers) in India’s national freedom movement.',
    NULL, NULL,
    '4 शीर्षक लिखें: (1) ब्रिटिश शोषण उजागर, (2) समाज सुधार व चेतना, (3) अखिल भारतीय एकता, (4) सेंसरशिप का प्रतिरोध (1878 VPA)।', 'Use 4 headings: Exposing Exploitation, Social Reform, National Unity, and Resisting Censorship (1878 VPA).',
    NULL, NULL,
    '**1. ब्रिटिश आर्थिक व राजनीतिक शोषण का पर्दाफाश:** *बंगाल गज़ट (1780)* से शुरू हुई पत्रकारिता ने *अमृत बाज़ार पत्रिका, केसरी, मराठा* और *यंग इंडिया* के माध्यम से अंग्रेज़ों के भारी कर, अकाल-उपेक्षा और धन-निष्कासन को जनता के सामने उजागर किया।

**2. सामाजिक सुधार एवं आधुनिक चेतना:** राजा राममोहन राय ने *संवाद कौमुदी (1821)* और *मिरातुल अखबार* द्वारा सती प्रथा व कुरीतियों के विरुद्ध जनमत तैयार कर भारतीय पुनर्जागरण की नींव रखी।

**3. अखिल भारतीय एकता व बिहार की पत्रकारिता:** समाचारपत्रों ने अलग-अलग प्रांतों के स्वतंत्रता सेनानियों को जोड़ा। बिहार में *बिहार हेराल्ड, सर्चलाइट* और मौलाना मज़हरुल हक के *मदरलैंड* ने चम्पारण, असहयोग व भारत छोड़ो आंदोलनों का संदेश गाँव-गाँव पहुँचाया।

**4. ब्रिटिश दमन का साहसी प्रतिरोध:** लॉर्ड लिटन के **वर्नाक्युलर प्रेस एक्ट (1878)** का डटकर मुकाबला करते हुए *अमृत बाज़ार पत्रिका* रातोंरात अंग्रेज़ी बन गई। इस प्रकार प्रेस ने आज़ादी के संग्राम में शक्तिशाली शस्त्र का कार्य किया।', '**1. Exposing Colonial Exploitation:** Nationalist journals like *Amrita Bazar Patrika, Kesari, Maratha*, and Gandhi’s *Young India* exposed British taxes, famine neglect, and economic drain.

**2. Social Reform & Awakening:** Raja Ram Mohan Roy’s *Samvad Kaumudi (1821)* and *Mirat-ul-Akhbar* campaigned against social evils and sparked modern civic awareness.

**3. National Unity & Bihar’s Press:** Newspapers connected leaders across provinces. In Bihar, *Bihar Herald, Searchlight*, and Maulana Mazharul Haq’s *Motherland* spread nationalist campaigns into rural areas.

**4. Defying Censorship:** Papers bravely resisted Lord Lytton’s **Vernacular Press Act (1878)** — notably *Amrita Bazar Patrika* switching overnight to English — making the press a mighty weapon of freedom.',
    $json$[{"cue_hi":"शोषण उजागर: केसरी (तिलक), यंग इंडिया (गांधीजी)","cue_en":"Exposed drain: Kesari (Tilak), Young India (Gandhi)"},{"cue_hi":"समाज सुधार: संवाद कौमुदी (राजा राममोहन राय)","cue_en":"Social reform: Samvad Kaumudi (Raja Ram Mohan Roy)"},{"cue_hi":"बिहार प्रेस (मदरलैंड, सर्चलाइट) + 1878 VPA विरोध (अमृत बाज़ार)","cue_en":"Bihar press (Motherland) + 1878 VPA resistance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"ब्रिटिश शोषण उजागर करने में प्रमुख पत्रों (केसरी, यंग इंडिया) की भूमिका","criterion_en":"Shows how papers exposed British exploitation"},{"step_no":2,"marks":1.25,"criterion_hi":"राजा राममोहन राय व सामाजिक पुनर्जागरण में प्रेस का योगदान","criterion_en":"Covers Raja Ram Mohan Roy & social reform role"},{"step_no":3,"marks":1.25,"criterion_hi":"अखिल भारतीय एकता व बिहार की राष्ट्रवादी पत्रकारिता का उल्लेख","criterion_en":"Mentions national unity & Bihar nationalist press"},{"step_no":4,"marks":1.25,"criterion_hi":"1878 वर्नाक्युलर प्रेस एक्ट व अमृत बाज़ार पत्रिका के प्रतिरोध का वर्णन","criterion_en":"Explains 1878 VPA & Amrita Bazar Patrika resistance"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-10-SST-CH8 — Agriculture, Minerals, Energy Resources & Manufacturing Industries
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कृषि, खनिज, ऊर्जा एवं निर्माण उद्योग",
  "title_en": "30-Second Mindmap: Agriculture, Minerals, Energy & Industries",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst8-root",
    "label_hi": "कृषि, खनिज, ऊर्जा व उद्योग",
    "label_en": "Agriculture, Minerals, Energy & Industry",
    "subtitle_hi": "भारत एवं बिहार की आर्थिक रीढ़",
    "subtitle_en": "Economic Backbone of India & Bihar"
  },
  "branches": [
    {
      "id": "sst8-b1",
      "label_hi": "1. भारतीय व बिहार कृषि",
      "label_en": "1. Indian & Bihar Agriculture",
      "color": "#059669",
      "children": [
        {
          "id": "sst8-b1a",
          "label_hi": "खरीफ (धान, मक्का, कपास), रबी (गेहूँ, चना, सरसों), जायद (तरबूज़, खीरा)",
          "label_en": "Kharif (rice, maize), Rabi (wheat, gram), Zaid (melon, cucumber)"
        },
        {
          "id": "sst8-b1b",
          "label_hi": "जूट = सुनहरा रेशा (प. बंगाल #1; बिहार: पूर्णिया-कटिहार); धान = भारत की प्रमुख फसल",
          "label_en": "Jute = Golden Fibre (WB #1; Bihar: Purnia-Katihar); Rice = staple crop"
        },
        {
          "id": "sst8-b1c",
          "label_hi": "बिहार जीआई पहचान: शाही लीची (मुजफ्फरपुर), मखाना (दरभंगा-मधुबनी), कतरनी चावल (भागलपुर)",
          "label_en": "Bihar GI icons: Shahi Litchi (Muzaffarpur), Makhana (Darbhanga), Katarni rice"
        }
      ]
    },
    {
      "id": "sst8-b2",
      "label_hi": "2. खनिज संसाधन (धात्विक-अधात्विक)",
      "label_en": "2. Mineral Resources",
      "color": "#B45309",
      "children": [
        {
          "id": "sst8-b2a",
          "label_hi": "लौह अयस्क: हेमाटाइट (भारत में प्रमुख), मैग्नेटाइट; 1 टन इस्पात = 10 किग्रा मैंगनीज़",
          "label_en": "Iron ore: Haematite, Magnetite; 1 tonne steel needs 10 kg Manganese"
        },
        {
          "id": "sst8-b2b",
          "label_hi": "बॉक्साइट से एल्युमिनियम; मैंगनीज़ उत्पादन में ओडिशा #1; चूनापत्थर = सीमेंट कच्चा माल",
          "label_en": "Bauxite → Aluminium; Odisha #1 Manganese; Limestone = Cement raw material"
        },
        {
          "id": "sst8-b2c",
          "label_hi": "अभ्रक (कोडरमा-नवादा पट्टी) विद्युत उपकरण में; ताँबा = खेतड़ी (राजस्थान)",
          "label_en": "Mica (Koderma-Nawada belt) in electronics; Copper = Khetri (Rajasthan)"
        }
      ]
    },
    {
      "id": "sst8-b3",
      "label_hi": "3. ऊर्जा संसाधन व बिहार बिजली केंद्र",
      "label_en": "3. Energy & Bihar Power Plants",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst8-b3a",
          "label_hi": "कोयला 4 प्रकार: एंथ्रासाइट (सर्वोत्तम), बिटुमिनस (भारत में सर्वाधिक), लिग्नाइट, पीट",
          "label_en": "4 Coals: Anthracite (best), Bituminous (India’s main), Lignite, Peat"
        },
        {
          "id": "sst8-b3b",
          "label_hi": "डिगबोई (असम — सबसे पुराना तेल क्षेत्र), मुंबई हाई (1973), बरौनी रिफाइनरी (बेगूसराय)",
          "label_en": "Digboi (Assam — oldest oil field), Mumbai High (1973), Barauni Refinery (Bihar)"
        },
        {
          "id": "sst8-b3c",
          "label_hi": "तारापुर (महाराष्ट्र — एशिया का प्रथम परमाणु केंद्र); बिहार तापीय: कहलगाँव, काँटी, बरौनी",
          "label_en": "Tarapur (Asia’s first nuclear plant); Bihar thermal: Kahalgaon, Kanti, Barauni"
        }
      ]
    },
    {
      "id": "sst8-b4",
      "label_hi": "4. निर्माण उद्योग व बिहार के कारखाने",
      "label_en": "4. Manufacturing & Bihar Industries",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst8-b4a",
          "label_hi": "सूती वस्त्र राजधानी = मुंबई; बेंगलुरु = इलेक्ट्रॉनिक/सिलिकॉन राजधानी; बोकारो/भिलाई इस्पात",
          "label_en": "Cottonopolis = Mumbai; Bengaluru = Electronic capital; Bokaro/Bhilai steel"
        },
        {
          "id": "sst8-b4b",
          "label_hi": "भोपाल गैस त्रासदी (3 दिसंबर 1984): मिथाइल आइसोसाइनेट (MIC) गैस रिसाव",
          "label_en": "Bhopal Gas Tragedy (3 Dec 1984): Methyl Isocyanate (MIC) gas leak"
        },
        {
          "id": "sst8-b4c",
          "label_hi": "बिहार: जमालपुर (रेलवे वर्कशॉप, मुंगेर), भागलपुर (रेशम नगरी), बरौनी (तेल व खाद)",
          "label_en": "Bihar: Jamalpur (Railway Workshop, Munger), Bhagalpur (Silk City), Barauni"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst8-sec1-agriculture",
    "order": 1,
    "heading_hi": "1. भारतीय कृषि के तीन मौसम एवं बिहार की कृषि-प्रधान अर्थव्यवस्था",
    "heading_en": "1. Three Cropping Seasons of India & Bihar’s Agro-Economy",
    "analogy_hi": "बिहार के खेत साल भर तीन पालियों में काम करते हैं: बारिश आते ही **खरीफ** (धान-मक्का), सर्दी में **रबी** (गेहूँ-चना-सरसों), और मई-जून की तपती गर्मी में नदी के दियारे में **जायद** (तरबूज़, खीरा, ककड़ी)! बिहार की लगभग **80% आबादी** सीधे या परोक्ष रूप से इसी खेती पर निर्भर है।",
    "analogy_en": "Bihar’s farms work three shifts a year: **Kharif** with the monsoon (rice, maize), **Rabi** in winter (wheat, gram, mustard), and **Zaid** in summer Diara riverbeds (watermelon, cucumber)! Around **80% of Bihar’s population** relies on agriculture.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत एवं बिहार के तीन कृषि मौसम — बुवाई, कटाई व प्रमुख फसलें",
      "title_en": "India & Bihar’s Three Cropping Seasons — Sowing, Harvest & Crops",
      "headers_hi": [
        "कृषि मौसम",
        "बुवाई व कटाई का समय",
        "प्रमुख फसलें",
        "बिहार के प्रमुख उत्पादक जिले"
      ],
      "headers_en": [
        "Season",
        "Sowing & Harvest",
        "Major Crops",
        "Key Bihar Districts"
      ],
      "rows": [
        {
          "cells_hi": [
            "खरीफ (वर्षाकालीन)",
            "जून–जुलाई बोना · अक्टूबर–नवंबर काटना",
            "धान (चावल), मक्का, जूट, कपास, ज्वार",
            "धान: रोहतास-कैमूर; जूट: पूर्णिया-कटिहार-किशनगंज"
          ],
          "cells_en": [
            "Kharif (Monsoon)",
            "Sown Jun–Jul · Harvested Oct–Nov",
            "Rice (paddy), maize, jute, cotton",
            "Rice: Rohtas-Kaimur; Jute: Purnia-Katihar"
          ]
        },
        {
          "cells_hi": [
            "रबी (शीतकालीन)",
            "अक्टूबर–नवंबर बोना · मार्च–अप्रैल काटना",
            "गेहूँ, चना, मसूर, सरसों, जौ, आलू",
            "गेहूँ: रोहतास-भोजपुर; दलहन: पटना-नालंदा (ताल क्षेत्र)"
          ],
          "cells_en": [
            "Rabi (Winter)",
            "Sown Oct–Nov · Harvested Mar–Apr",
            "Wheat, gram, lentil, mustard, barley",
            "Wheat: Rohtas-Bhojpur; Pulses: Patna-Nalanda Tal"
          ]
        },
        {
          "cells_hi": [
            "जायद (गरमा)",
            "मार्च–अप्रैल बोना · मई–जून काटना",
            "तरबूज़, खरबूजा, खीरा, ककड़ी, मूँग, सब्ज़ी",
            "गंगा-गंडक दियारा क्षेत्र (हाजीपुर, पटना, बक्सर)"
          ],
          "cells_en": [
            "Zaid (Summer)",
            "Sown Mar–Apr · Harvested May–Jun",
            "Watermelon, muskmelon, cucumber, moong",
            "Ganga-Gandak Diara belts (Hajipur, Patna)"
          ]
        }
      ]
    },
    "concept_md_hi": "### कृषि से जुड़े सबसे ज़रूरी BSEB OMR तथ्य\n- **भारत की प्रमुख खाद्य फसल:** **धान (चावल)** (दूसरी प्रमुख = गेहूँ)। **दाल (दलहन)** किस पौष्टिक अंश का स्रोत है? → **प्रोटीन**।\n- **सुनहरा रेशा (Golden Fibre):** **जूट (पटसन)** — भारत में प्रथम राज्य = **पश्चिम बंगाल**, दूसरा = **बिहार** (पूर्णिया, कटिहार, किशनगंज, अररिया)। **उजला सोना (White Gold):** **कपास** (गुजरात व महाराष्ट्र)।\n- **चाय उत्पादन में प्रथम:** **असम** (दार्जिलिंग प. बंगाल); **कॉफी (कहवा) में प्रथम:** **कर्नाटक** (अरेबिका उच्च कोटि की कॉफी); **रबड़:** **केरल**।\n- **ऑपरेशन फ्लड (श्वेत क्रांति):** **दुग्ध उत्पादन** से संबंधित (डॉ. वर्गीज़ कुरियन); **हरित क्रांति:** उच्च उपज बीज व सिंचाई से गेहूँ-धान उत्पादन में क्रांति (डॉ. एम.एस. स्वामीनाथन)।\n- **बिहार की विश्व-प्रसिद्ध कृषि पहचान:** **शाही लीची** (मुजफ्फरपुर), **मिथिला मखाना** (दरभंगा-मधुबनी — देश का 85% मखाना!), **कतरनी चावल व जर्दालु आम** (भागलपुर), **हाजीपुर का केला** (वैशाली), तथा **तंबाकू** (समस्तीपुर-वैशाली)।",
    "concept_md_en": "### High-Yield BSEB Agriculture Facts\n- **India’s principal food crop:** **Rice (Paddy)**; second is Wheat. **Pulses** are the primary source of **Protein**.\n- **Golden Fibre:** **Jute** (West Bengal #1, **Bihar #2** — Purnia, Katihar, Kishanganj). **White Gold:** **Cotton** (Gujarat & Maharashtra).\n- **Top Producers:** Tea = **Assam**; Coffee (*Arabica*) = **Karnataka**; Rubber = **Kerala**.\n- **Operation Flood (White Revolution):** **Milk production** (Dr. Verghese Kurien); **Green Revolution:** HYV wheat & rice (Dr. M.S. Swaminathan).\n- **Bihar’s GI Agricultural Icons:** **Shahi Litchi** (Muzaffarpur), **Mithila Makhana** (Darbhanga-Madhubani — ~85% of India’s output), **Katarni Rice & Zardalu Mango** (Bhagalpur), **Hajipur Banana** (Vaishali).",
    "exam_tip_hi": "बिहार बोर्ड का हर साल आने वाला सवाल: (1) निम्न में खरीफ फसल कौन है? → **चावल/धान** (रबी = **गेहूँ/चना**)। (2) सुनहरा रेशा = **जूट**। (3) दाल किसका स्रोत है? → **प्रोटीन**। (4) बिहार के कितने प्रतिशत लोग कृषि पर निर्भर हैं? → लगभग **75%–80%**।",
    "exam_tip_en": "Annual BSEB hits: Kharif crop = **Rice/Paddy** (Rabi = **Wheat/Gram**); Golden Fibre = **Jute**; Pulses provide = **Protein**; Bihar population reliant on farming ≈ **75%–80%**.",
    "glossary_terms": [
      {
        "term_hi": "सुनहरा रेशा (Golden Fibre)",
        "term_en": "Golden Fibre",
        "pronunciation_hi": "सु-न-ह-रा रे-शा",
        "definition_hi": "जूट (पटसन) को उसके सुनहरे रंग और बोरे-कालीन उद्योग में आर्थिक महत्व के कारण दिया गया उपनाम।",
        "definition_en": "Nickname for Jute due to its golden lustre and commercial value in bags and carpets."
      },
      {
        "term_hi": "ऑपरेशन फ्लड (श्वेत क्रांति)",
        "term_en": "Operation Flood (White Revolution)",
        "pronunciation_hi": "ऑ-प-रे-शन फ्लड",
        "definition_hi": "डॉ. वर्गीज़ कुरियन के नेतृत्व में भारत को विश्व का सबसे बड़ा दुग्ध उत्पादक बनाने वाला अभियान।",
        "definition_en": "Dairy revolution led by Dr. Verghese Kurien making India the world’s largest milk producer."
      }
    ],
    "quick_check": {
      "q_hi": "निम्नलिखित में से कौन-सी फसल \"सुनहरा रेशा\" कहलाती है और बिहार के किन जिलों में उगती है?",
      "q_en": "Which crop is called \"Golden Fibre\" and in which Bihar districts does it grow?",
      "answer_hi": "जूट (पटसन) — बिहार के पूर्णिया, कटिहार, किशनगंज व अररिया जिलों में।",
      "answer_en": "Jute — grown in Purnia, Katihar, Kishanganj, and Araria districts of Bihar."
    }
  },
  {
    "id": "sst8-sec2-minerals",
    "order": 2,
    "heading_hi": "2. खनिज संसाधन: लौह अयस्क, मैंगनीज़, बॉक्साइट, अभ्रक व चूनापत्थर",
    "heading_en": "2. Mineral Resources: Iron Ore, Manganese, Bauxite, Mica & Limestone",
    "analogy_hi": "घर की छड़ (लोहा), रसोई के बर्तन (एल्युमिनियम), बिजली के तार (ताँबा), बिजली का आयरन/स्विच (अभ्रक) और घर की दीवारों का सीमेंट (चूनापत्थर) — हमारे दैनिक जीवन की हर चीज़ धरती से निकले इन्हीं **खनिजों** से बनी है!",
    "analogy_en": "Steel rods (iron), kitchen utensils (aluminium from bauxite), electric wires (copper), iron press insulators (mica), and cement walls (limestone) — almost everything around us comes from **minerals**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के प्रमुख खनिज — अयस्क/प्रकार, उपयोग व अग्रणी राज्य",
      "title_en": "Major Minerals of India — Ores, Uses & Leading States",
      "headers_hi": [
        "खनिज",
        "श्रेणी व मुख्य अयस्क",
        "प्रमुख औद्योगिक उपयोग",
        "अग्रणी राज्य (BSEB कुंजी)"
      ],
      "headers_en": [
        "Mineral",
        "Type & Ore",
        "Industrial Use",
        "Leading State (BSEB Key)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लौह अयस्क",
            "लौह-युक्त धात्विक: हेमाटाइट (लाल), मैग्नेटाइट (काला)",
            "उद्योगों की जननी — इस्पात व मशीन निर्माण",
            "ओडिशा, कर्नाटक (कुद्रेमुख), छत्तीसगढ़ (बैलाडीला), झारखंड"
          ],
          "cells_en": [
            "Iron Ore",
            "Ferrous metallic: Haematite, Magnetite",
            "Mother of industries — steel & machinery",
            "Odisha, Karnataka, Chhattisgarh, Jharkhand"
          ]
        },
        {
          "cells_hi": [
            "मैंगनीज़",
            "लौह-युक्त धात्विक",
            "1 टन इस्पात बनाने में 10 किग्रा मैंगनीज़ लगता है!",
            "ओडिशा (#1), मध्य प्रदेश, महाराष्ट्र"
          ],
          "cells_en": [
            "Manganese",
            "Ferrous metallic",
            "10 kg Manganese needed per 1 tonne of steel!",
            "Odisha (#1), Madhya Pradesh, Maharashtra"
          ]
        },
        {
          "cells_hi": [
            "बॉक्साइट",
            "अलौह धात्विक (एल्युमिनियम का अयस्क)",
            "वायुयान, बिजली के तार व बर्तन बनाने में",
            "ओडिशा (#1), गुजरात, झारखंड"
          ],
          "cells_en": [
            "Bauxite",
            "Non-ferrous (ore of Aluminium)",
            "Aircraft, cables, utensils",
            "Odisha (#1), Gujarat, Jharkhand"
          ]
        },
        {
          "cells_hi": [
            "अभ्रक (Mica)",
            "अधात्विक (ऊष्मा व विद्युत का कुचालक)",
            "विद्युत एवं इलेक्ट्रॉनिक उपकरणों में अनिवार्य",
            "झारखंड (कोडरमा), बिहार (नवादा-गया), आंध्र प्रदेश"
          ],
          "cells_en": [
            "Mica",
            "Non-metallic (insulator)",
            "Essential in electrical & electronic devices",
            "Jharkhand (Koderma), Bihar (Nawada-Gaya), Andhra"
          ]
        },
        {
          "cells_hi": [
            "चूनापत्थर",
            "अधात्विक खनिज",
            "सीमेंट उद्योग का सबसे प्रमुख कच्चा माल",
            "मध्य प्रदेश, राजस्थान, बिहार (कैमूर-रोहतास)"
          ],
          "cells_en": [
            "Limestone",
            "Non-metallic mineral",
            "Chief raw material for Cement industry",
            "Madhya Pradesh, Rajasthan, Bihar (Kaimur-Rohtas)"
          ]
        }
      ]
    },
    "concept_md_hi": "### खनिज संरक्षण और धातुओं का सही जोड़ा\n- **भारत में लगभग 100 खनिज** पाए जाते हैं। लोहा **उद्योगों की जननी** कहलाता है।\n- **अयस्क जोड़े (100% बोर्ड गारंटी):**\n  - **लौह अयस्क:** हेमाटाइट (भारत में सर्वाधिक), मैग्नेटाइट, लिमोनाइट, सिडेराइट।\n  - **एल्युमिनियम का अयस्क:** **बॉक्साइट (Bauxite)** (1 टन एल्युमिनियम के लिए लगभग 6 टन बॉक्साइट चाहिए)।\n  - **सीमेंट का प्रमुख कच्चा माल:** **चूनापत्थर (Limestone)**।\n  - **ताँबा प्रमुख खानें:** **खेतड़ी (राजस्थान)** और **घाटशिला (झारखंड)**।\n- **खनिज संरक्षण:** खनिज **अनवीकरणीय** हैं; अतः धातुओं का **पुनर्चक्रण (Recycling)**, कम अपव्यय व वैकल्पिक स्रोतों का उपयोग ज़रूरी है।",
    "concept_md_en": "### Mineral Conservation & Exact Ore Pairs\n- Around **100 minerals** occur in India; **Iron** is called the **Mother of Industries**.\n- **Guaranteed BSEB Ore Pairs:** Iron → **Haematite** & Magnetite; Aluminium → **Bauxite**; Cement chief raw material → **Limestone**; Copper mines → **Khetri (Rajasthan)** & Ghatshila (Jharkhand).\n- **Conservation:** Minerals are finite; conservation demands **metal recycling**, efficient smelting, and substitutes.",
    "exam_tip_hi": "पाँच सबसे अधिक पूछे जाने वाले खनिज MCQ: (1) 1 टन इस्पात में कितना मैंगनीज़? = **10 किग्रा**। (2) एल्युमिनियम किस खनिज से बनता है? = **बॉक्साइट**। (3) सीमेंट उद्योग का प्रमुख कच्चा माल = **चूनापत्थर**। (4) मैंगनीज़ उत्पादन में प्रथम राज्य = **ओडिशा**। (5) लोहा = **उद्योगों की जननी**।",
    "exam_tip_en": "5 repeat Mineral MCQs: Manganese per tonne steel = **10 kg**; Aluminium ore = **Bauxite**; Cement raw material = **Limestone**; Top Manganese state = **Odisha**; Mother of industries = **Iron**.",
    "glossary_terms": [
      {
        "term_hi": "बॉक्साइट (Bauxite)",
        "term_en": "Bauxite",
        "pronunciation_hi": "बॉक-साइट",
        "definition_hi": "एल्युमिनियम धातु प्राप्त करने का मुख्य अलौह खनिज अयस्क, जिसका सर्वाधिक भंडार ओडिशा में है।",
        "definition_en": "Chief non-ferrous ore from which aluminium is extracted, most abundant in Odisha."
      },
      {
        "term_hi": "हेमाटाइट",
        "term_en": "Haematite",
        "pronunciation_hi": "हे-मा-टाइट",
        "definition_hi": "उच्च गुणवत्ता वाला लाल लौह अयस्क जो भारत के अधिकांश लौह-इस्पात कारखानों में प्रयुक्त होता है।",
        "definition_en": "High-grade reddish iron ore most widely used across Indian steel plants."
      }
    ],
    "quick_check": {
      "q_hi": "एक टन इस्पात (Steel) बनाने में कितने किलोग्राम मैंगनीज़ का उपयोग होता है?",
      "q_en": "How many kilograms of manganese are required to manufacture 1 tonne of steel?",
      "answer_hi": "10 किलोग्राम मैंगनीज़।",
      "answer_en": "10 kilograms of manganese."
    }
  },
  {
    "id": "sst8-sec3-energy",
    "order": 3,
    "heading_hi": "3. ऊर्जा संसाधन: कोयला, पेट्रोलियम, परमाणु ऊर्जा एवं बिहार के विद्युत केंद्र",
    "heading_en": "3. Energy Resources: Coal, Petroleum, Nuclear Power & Bihar Power Plants",
    "analogy_hi": "जिस तरह भोजन के बिना हमारा शरीर नहीं चल सकता, उसी तरह **ऊर्जा (कोयला, तेल, बिजली, सौर ऊर्जा)** के बिना एक भी कारखाना, ट्रेन या मोबाइल नहीं चल सकता! बिहार में **बरौनी तेल शोधक कारखाना** और **कहलगाँव, काँटी व बाढ़ तापीय विद्युत केंद्र** राज्य की ऊर्जा धड़कन हैं।",
    "analogy_en": "Just as the body cannot run without food, no factory, train, or phone can run without **energy**! In Bihar, **Barauni Oil Refinery** and **Kahalgaon, Kanti, and Barh thermal power stations** power the state.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कोयले के 4 प्रकार (कार्बन प्रतिशत के अनुसार गुणवत्ता सीढ़ी)",
      "title_en": "Four Types of Coal (Quality Ladder by Carbon Content)",
      "caption_hi": "कार्बन की मात्रा जितनी अधिक होगी, कोयला उतना ही कम धुआँ और अधिक ऊष्मा देगा।",
      "caption_en": "Higher carbon content gives cleaner burning and greater heat output.",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 20,
          "width": 135,
          "height": 190,
          "rx": 8,
          "fill": "#1E293B",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 92,
          "y": 55,
          "text_hi": "1. एंथ्रासाइट",
          "text_en": "1. Anthracite",
          "fill": "#F8FAFC",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 88,
          "text_hi": "कार्बन: 90%+",
          "text_en": "Carbon: 90%+",
          "fill": "#FCD34D",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 125,
          "text_hi": "सर्वोत्तम कोयला",
          "text_en": "Highest Grade",
          "fill": "#E2E8F0",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 92,
          "y": 155,
          "text_hi": "धुआँ रहित",
          "text_en": "Smokeless",
          "fill": "#94A3B8",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 178,
          "y": 45,
          "width": 135,
          "height": 165,
          "rx": 8,
          "fill": "#334155",
          "stroke": "#1E293B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 245,
          "y": 78,
          "text_hi": "2. बिटुमिनस",
          "text_en": "2. Bituminous",
          "fill": "#F8FAFC",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 108,
          "text_hi": "कार्बन: 70–90%",
          "text_en": "Carbon: 70–90%",
          "fill": "#FCD34D",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 245,
          "y": 142,
          "text_hi": "भारत में सर्वाधिक",
          "text_en": "Most used in India",
          "fill": "#E2E8F0",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 245,
          "y": 170,
          "text_hi": "गोंडवाना कोयला",
          "text_en": "Gondwana coal",
          "fill": "#CBD5E1",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 331,
          "y": 75,
          "width": 135,
          "height": 135,
          "rx": 8,
          "fill": "#92400E",
          "stroke": "#78350F",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 105,
          "text_hi": "3. लिग्नाइट",
          "text_en": "3. Lignite",
          "fill": "#FEF3C7",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 132,
          "text_hi": "कार्बन: 30–70%",
          "text_en": "Carbon: 30–70%",
          "fill": "#FDE68A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 162,
          "text_hi": "भूरा कोयला (नेवेली)",
          "text_en": "Brown Coal (Neyveli)",
          "fill": "#FEF3C7",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 484,
          "y": 105,
          "width": 135,
          "height": 105,
          "rx": 8,
          "fill": "#B45309",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 551,
          "y": 135,
          "text_hi": "4. पीट (Peat)",
          "text_en": "4. Peat",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 551,
          "y": 162,
          "text_hi": "कार्बन: <30%",
          "text_en": "Carbon: <30%",
          "fill": "#FEF3C7",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 551,
          "y": 188,
          "text_hi": "सबसे घटिया कोयला",
          "text_en": "Lowest Grade",
          "fill": "#FDE68A",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### ऊर्जा के परंपरागत व गैर-परंपरागत स्रोत (BSEB सुपर-हिट)\n- **कोयला:** **एंथ्रासाइट** सर्वोत्तम और **पीट** सबसे घटिया कोयला है। भारत का **96% कोयला गोंडवाना समूह** (20 करोड़ वर्ष पुराना — झरिया, रानीगंज, बोकारो) का है। **कोयला उत्पादन में अग्रणी:** झारखंड/ओडिशा/छत्तीसगढ़।\n- **पेट्रोलियम:** भारत का **सबसे पुराना तेल क्षेत्र = डिगबोई (असम, 1866/1901)**; **मुंबई हाई (1973)** अरब सागर में अपतटीय तेल क्षेत्र (सागर सम्राट मंच); बिहार में **बरौनी तेल शोधक कारखाना (बेगूसराय, 1964)**।\n- **परमाणु ऊर्जा:** **तारापुर (महाराष्ट्र, 1969)** एशिया का प्रथम परमाणु विद्युत गृह है। अन्य प्रमुख केंद्र: **नरोरा (UP)**, **रावतभाटा (राजस्थान)**, **कलपक्कम व कुडनकुलम (तमिलनाडु)**, **कैगा (कर्नाटक)**, **काकरापारा (गुजरात)**। **यूरेनियम** का प्रमुख उत्पादक = **जादूगोड़ा (झारखंड)**।\n- **बिहार के प्रमुख तापीय विद्युत केंद्र:** **कहलगाँव (भागलपुर)**, **काँटी (मुजफ्फरपुर)**, **बरौनी (बेगूसराय)**, **बाढ़ (पटना)** व **नबीनगर (औरंगाबाद)**।\n- **गैर-परंपरागत (स्वच्छ) ऊर्जा:** सौर ऊर्जा (पश्चिमी भारत — राजस्थान/गुजरात में अपार संभावना), पवन ऊर्जा, ज्वारीय व भूतापीय ऊर्जा (मणिकरण, हिमाचल)।",
    "concept_md_en": "### Conventional & Non-Conventional Energy (BSEB Super-Hits)\n- **Coal:** **Anthracite** is highest grade; **Peat** is lowest. **96% of India’s coal** belongs to the **Gondwana group** (200 million years old — Jharia, Raniganj, Bokaro).\n- **Petroleum:** India’s oldest oil field = **Digboi (Assam)**; **Mumbai High (1973)** is a major offshore field; Bihar has the **Barauni Oil Refinery (Begusarai)**.\n- **Nuclear Energy:** **Tarapur (Maharashtra)** is Asia’s first nuclear power station; others include Narora (UP), Kalpakkam (TN), Kaiga (Karnataka), Kakrapara (Gujarat). **Uranium** hub = **Jadugoda (Jharkhand)**.\n- **Bihar Thermal Power Plants:** **Kahalgaon (Bhagalpur)**, **Kanti (Muzaffarpur)**, **Barauni (Begusarai)**, **Barh (Patna)**.\n- **Non-Conventional Energy:** Solar (huge scope in Western India — Rajasthan/Gujarat), Wind, Tidal, Geothermal (Manikaran).",
    "exam_tip_hi": "पाँच गारंटीशुदा ऊर्जा OMR प्रश्न: (1) सबसे घटिया कोयला = **पीट** (सर्वोत्तम = **एंथ्रासाइट**)। (2) एशिया का पहला परमाणु ऊर्जा केंद्र = **तारापुर (महाराष्ट्र)**। (3) यूरेनियम का प्रमुख केंद्र = **जादूगोड़ा**। (4) कहलगाँव तापीय विद्युत परियोजना = **भागलपुर**। (5) काँटी तापीय परियोजना = **मुजफ्फरपुर**।",
    "exam_tip_en": "5 sure-shot Energy MCQs: Lowest coal = **Peat** (best = **Anthracite**); Asia’s first nuclear plant = **Tarapur**; Uranium hub = **Jadugoda**; Kahalgaon plant = **Bhagalpur**; Kanti plant = **Muzaffarpur**.",
    "glossary_terms": [
      {
        "term_hi": "गोंडवाना समूह कोयला",
        "term_en": "Gondwana Group Coal",
        "pronunciation_hi": "गोंड-वा-ना स-मूह को-य-ला",
        "definition_hi": "लगभग 20 करोड़ वर्ष पूर्व निर्मित उच्च गुणवत्ता वाला कोयला जो भारत के 96% भंडार का निर्माण करता है।",
        "definition_en": "200-million-year-old coal deposits accounting for 96% of India’s coal reserves."
      },
      {
        "term_hi": "तारापुर परमाणु केंद्र",
        "term_en": "Tarapur Nuclear Station",
        "pronunciation_hi": "ता-रा-पुर प-र-मा-णु कें-द्र",
        "definition_hi": "महाराष्ट्र में स्थित भारत एवं एशिया का प्रथम परमाणु विद्युत उत्पादन केंद्र।",
        "definition_en": "India’s and Asia’s first commercial nuclear power station, located in Maharashtra."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार की कहलगाँव और काँटी तापीय विद्युत परियोजनाएँ किन जिलों में स्थित हैं?",
      "q_en": "In which districts of Bihar are Kahalgaon and Kanti Thermal Power Projects located?",
      "answer_hi": "कहलगाँव = भागलपुर जिले में तथा काँटी = मुजफ्फरपुर जिले में।",
      "answer_en": "Kahalgaon in Bhagalpur district and Kanti in Muzaffarpur district."
    }
  },
  {
    "id": "sst8-sec4-industries",
    "order": 4,
    "heading_hi": "4. निर्माण उद्योग, भोपाल गैस त्रासदी (1984) एवं बिहार के प्रमुख उद्योग",
    "heading_en": "4. Manufacturing Industries, Bhopal Gas Tragedy (1984) & Bihar’s Industries",
    "analogy_hi": "कच्चा गन्ना खेत में 300 रुपये क्विंटल बिकता है, पर चीनी मिल में जाकर वही **चीनी** बनकर दोगुना मूल्य देता है — यही **विनिर्माण (Manufacturing)** की शक्ति है! बिहार में **भागलपुर का तसर रेशम**, **जमालपुर का रेलवे वर्कशॉप** और **बरौनी का तेल शोधक कारखाना** औद्योगिक गौरव के प्रतीक हैं।",
    "analogy_en": "Raw sugarcane gains double value when processed into sugar — that is the power of **Manufacturing**! In Bihar, **Bhagalpur’s silk**, **Jamalpur’s historic railway workshop**, and **Barauni’s refinery** showcase industrial heritage.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत एवं बिहार के प्रमुख औद्योगिक केंद्र (BSEB सुपर-हिट चार्ट)",
      "title_en": "Major Industrial Centres of India & Bihar (BSEB Super-Hit Chart)",
      "headers_hi": [
        "उद्योग",
        "भारत के प्रमुख केंद्र",
        "बिहार के प्रमुख केंद्र (जिला)"
      ],
      "headers_en": [
        "Industry",
        "Major Indian Centres",
        "Major Bihar Centres (District)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लौह-इस्पात (आधारभूत)",
            "जमशेदपुर (TISCO), बोकारो, भिलाई, राउरकेला, दुर्गापुर, सलेम",
            "अविभाजित बिहार में बोकारो व जमशेदपुर (अब झारखंड)"
          ],
          "cells_en": [
            "Iron & Steel (Basic)",
            "Jamshedpur, Bokaro, Bhilai, Rourkela, Durgapur, Salem",
            "Historically Jamshedpur & Bokaro (now Jharkhand)"
          ]
        },
        {
          "cells_hi": [
            "सूती व रेशमी वस्त्र",
            "मुंबई (सूती वस्त्र राजधानी), अहमदाबाद, सूरत, कोयंबटूर",
            "भागलपुर (\"रेशम नगरी\"), गया (मानपुर पावरलूम)"
          ],
          "cells_en": [
            "Cotton & Silk Textiles",
            "Mumbai (Cottonopolis), Ahmedabad, Surat",
            "Bhagalpur (\"Silk City\"), Gaya (Manpur powerlooms)"
          ]
        },
        {
          "cells_hi": [
            "रेलवे व भारी इंजीनियरिंग",
            "चित्तरंजन, वाराणसी, पेराम्बूर (चेन्नई)",
            "जमालपुर (मुंगेर) — एशिया का सबसे पुराना रेलवे वर्कशॉप (1862); मढ़ौरा (सारण)"
          ],
          "cells_en": [
            "Railway & Engineering",
            "Chittaranjan, Varanasi, Perambur",
            "Jamalpur (Munger) — Asia’s oldest Railway Workshop (1862); Marhaura"
          ]
        },
        {
          "cells_hi": [
            "तेल शोधन, खाद व सीमेंट",
            "जामनगर, मथुरा, डिगबोई, सिंदरी",
            "बरौनी (बेगूसराय) — तेल शोधक व खाद; डालमियानगर व बंजारी (रोहतास) — सीमेंट"
          ],
          "cells_en": [
            "Refinery, Fertilizer & Cement",
            "Jamnagar, Mathura, Digboi, Sindri",
            "Barauni (Begusarai) — refinery & fertilizer; Dalmianagar/Banjari — cement"
          ]
        },
        {
          "cells_hi": [
            "सूचना प्रौद्योगिकी (IT)",
            "बेंगलुरु (\"भारत की इलेक्ट्रॉनिक राजधानी / सिलिकॉन वैली\"), हैदराबाद, पुणे",
            "पटना (आईटी व स्टार्टअप हब) तथा मुंगेर (सिगरेट व बंदूक कारखाना)"
          ],
          "cells_en": [
            "IT & Electronics",
            "Bengaluru (\"Electronic Capital / Silicon Valley of India\")",
            "Patna (IT hub) & Munger (cigarette & gun factory)"
          ]
        }
      ]
    },
    "concept_md_hi": "### उद्योग वर्गीकरण व भोपाल गैस त्रासदी (BSEB अनिवार्य तथ्य)\n- **स्वामित्व के आधार पर:** सार्वजनिक क्षेत्र (SAIL, BHEL, बोकारो), निजी क्षेत्र (TISCO, डाबर), संयुक्त क्षेत्र (OIL), तथा सहकारी क्षेत्र (सुधा डेयरी, अमूल)।\n- **उपभोक्ता उद्योग:** चीनी, दंतमंजन, कागज़, पंखे (जो सीधे उपभोक्ता उपयोग करते हैं)। **आधारभूत उद्योग:** लौह-इस्पात। **लघु उद्योग:** खिलौना, मोमबत्ती, बीड़ी।\n- **भोपाल गैस त्रासदी (3 दिसंबर 1984):** मध्य प्रदेश के भोपाल में **यूनियन कार्बाइड** कीटनाशक कारखाने से अत्यंत ज़हरीली **मिथाइल आइसोसाइनेट (MIC)** गैस का रिसाव हुआ जिसमें हज़ारों लोगों की जान गई।\n- **बिहार के औद्योगिक पिछड़ेपन के कारण:** (1) सन् 2000 में खनिज-समृद्ध झारखंड का विभाजन, (2) पूँजी व आधारभूत संरचना की कमी, (3) उत्तरी बिहार की वार्षिक बाढ़।",
    "concept_md_en": "### Industry Classification & Bhopal Gas Tragedy (Mandatory BSEB Facts)\n- **By Ownership:** Public (SAIL, BHEL, Bokaro), Private (TISCO, Dabur), Joint (OIL), Cooperative (Sudha Dairy, Amul).\n- **Consumer Industries:** Sugar, toothpaste, paper; **Basic Industry:** Iron & Steel.\n- **Bhopal Gas Tragedy (3 December 1984):** Deadly leak of **Methyl Isocyanate (MIC)** gas from the Union Carbide pesticide plant in Bhopal, Madhya Pradesh.\n- **Why Bihar lags industrially:** (1) Separation of mineral-rich Jharkhand in 2000, (2) Capital & infrastructure gaps, (3) Recurring North Bihar floods.",
    "exam_tip_hi": "चार सुपर-हिट उद्योग OMR सवाल: (1) भोपाल गैस त्रासदी में कौन-सी गैस रिसी? = **मिथाइल आइसोसाइनेट (MIC)**। (2) जमालपुर रेलवे वर्कशॉप = **मुंगेर जिला**। (3) रेशम नगरी = **भागलपुर**। (4) भारत की इलेक्ट्रॉनिक राजधानी = **बेंगलुरु**।",
    "exam_tip_en": "4 hot Industry MCQs: Bhopal Gas = **Methyl Isocyanate (MIC)**; Jamalpur Railway Workshop = **Munger**; Silk City = **Bhagalpur**; Electronic Capital = **Bengaluru**.",
    "glossary_terms": [
      {
        "term_hi": "मिथाइल आइसोसाइनेट (MIC)",
        "term_en": "Methyl Isocyanate (MIC)",
        "pronunciation_hi": "मि-था-इल आ-इ-सो-सा-य-नेट",
        "definition_hi": "3 दिसंबर 1984 को भोपाल के यूनियन कार्बाइड कारखाने से रिसने वाली अत्यंत घातक रासायनिक गैस।",
        "definition_en": "Lethal toxic gas that leaked from the Union Carbide factory in Bhopal on 3 December 1984."
      },
      {
        "term_hi": "आधारभूत उद्योग",
        "term_en": "Basic Industry",
        "pronunciation_hi": "आ-धार-भूत उद्-योग",
        "definition_hi": "वे उद्योग (जैसे लौह-इस्पात) जिनके उत्पाद अन्य सभी कारखानों की मशीनें व कच्चा माल बनते हैं।",
        "definition_en": "Core industries (like Iron & Steel) whose outputs serve as raw material or machinery for other industries."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में रेलवे वर्कशॉप कहाँ स्थित है और किस शहर को बिहार की \"रेशम नगरी\" कहा जाता है?",
      "q_en": "Where is Bihar’s historic railway workshop located and which city is called Bihar’s \"Silk City\"?",
      "answer_hi": "रेलवे वर्कशॉप = जमालपुर (मुंगेर) तथा रेशम नगरी = भागलपुर।",
      "answer_en": "Railway Workshop = Jamalpur (Munger) and Silk City = Bhagalpur."
    }
  },
  {
    "id": "sst8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार भूगोल की इकाई 2 (कृषि), इकाई 3 (निर्माण उद्योग) और खनिज-ऊर्जा के सभी पाठ्यांत वस्तुनिष्ठ व लघु-दीर्घ अभ्यास यहाँ एक साथ हल हैं!",
    "analogy_en": "Every back-exercise from SCERT Bihar Geography Units 2, 3, Minerals, Energy & Bihar Industries is solved clearly below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT भूगोल कृषि, खनिज, ऊर्जा व उद्योग — वस्तुनिष्ठ अभ्यास कुंजी",
      "title_en": "SCERT Geography Agriculture, Minerals, Energy & Industry — Objective Key",
      "headers_hi": [
        "इकाई",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Unit",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "कृषि",
            "निम्नलिखित में से कौन रबी फसल है? (ज्वार, धान, गेहूँ, जूट)",
            "गेहूँ (रबी); धान (खरीफ)"
          ],
          "cells_en": [
            "Agriculture",
            "Which of these is a Rabi crop? (Jowar, Rice, Wheat, Jute)",
            "Wheat (Rabi); Rice (Kharif)"
          ]
        },
        {
          "cells_hi": [
            "कृषि",
            "दाल किस पौष्टिक अंश का स्रोत है?",
            "प्रोटीन (Protein)"
          ],
          "cells_en": [
            "Agriculture",
            "Pulses are a rich source of which nutrient?",
            "Protein"
          ]
        },
        {
          "cells_hi": [
            "खनिज",
            "1 टन इस्पात बनाने में कितने मैंगनीज़ का उपयोग होता है?",
            "10 किलोग्राम"
          ],
          "cells_en": [
            "Minerals",
            "How much manganese is used per tonne of steel?",
            "10 kilograms"
          ]
        },
        {
          "cells_hi": [
            "खनिज",
            "सीमेंट उद्योग का सबसे प्रमुख कच्चा माल क्या है?",
            "चूनापत्थर (Limestone)"
          ],
          "cells_en": [
            "Minerals",
            "What is the chief raw material of cement industry?",
            "Limestone"
          ]
        },
        {
          "cells_hi": [
            "ऊर्जा",
            "सर्वोत्तम कोयले का प्रकार कौन-सा है?",
            "एंथ्रासाइट (सबसे घटिया = पीट)"
          ],
          "cells_en": [
            "Energy",
            "Which is the best quality coal?",
            "Anthracite (lowest = Peat)"
          ]
        },
        {
          "cells_hi": [
            "ऊर्जा",
            "तारापुर परमाणु ऊर्जा केंद्र किस राज्य में है?",
            "महाराष्ट्र (एशिया का प्रथम)"
          ],
          "cells_en": [
            "Energy",
            "In which state is Tarapur nuclear plant?",
            "Maharashtra (Asia’s first)"
          ]
        },
        {
          "cells_hi": [
            "उद्योग",
            "निम्न में कौन उपभोक्ता उद्योग है? (पेट्रोरसायन, लौह-इस्पात, चीनी)",
            "चीनी उद्योग (Sugar Industry)"
          ],
          "cells_en": [
            "Industry",
            "Which is a consumer industry? (Steel, Petrochem, Sugar)",
            "Sugar Industry"
          ]
        },
        {
          "cells_hi": [
            "उद्योग",
            "भोपाल गैस त्रासदी में किस गैस का रिसाव हुआ था?",
            "मिथाइल आइसोसाइनेट (MIC, 1984)"
          ],
          "cells_en": [
            "Industry",
            "Which gas leaked in the Bhopal Gas Tragedy?",
            "Methyl Isocyanate (MIC, 1984)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु उत्तरीय प्रश्नोत्तर\n1. **हरित क्रांति से आप क्या समझते हैं?**\n   1960 के दशक में डॉ. एम.एस. स्वामीनाथन के प्रयासों से अधिक उपज देने वाले संकर बीजों (HYV), रासायनिक उर्वरकों और आधुनिक सिंचाई के उपयोग द्वारा गेहूँ व धान के उत्पादन में हुई अभूतपूर्व वृद्धि को **हरित क्रांति** कहते हैं।\n2. **धात्विक एवं अधात्विक खनिज में 2 अंतर लिखें।**\n   (i) धात्विक खनिजों (लोहा, ताँबा, बॉक्साइट) को गलाकर धातु प्राप्त होती है और इनमें चमक होती है; अधात्विक खनिजों (अभ्रक, चूनापत्थर, पाइराइट) में धातु नहीं होती। (ii) धात्विक खनिज प्रायः आग्नेय चट्टानों में और अधात्विक प्रायः परतदार चट्टानों में मिलते हैं।\n3. **गोंडवाना समूह के कोयला क्षेत्रों के नाम लिखें।**\n   झारखंड (झरिया, बोकारो, गिरिडीह, कर्णपुरा), पश्चिम बंगाल (रानीगंज), ओडिशा (तालचर) और मध्य प्रदेश (सिंगरौली)।\n4. **स्वामित्व के आधार पर उद्योगों के प्रकार उदाहरण सहित लिखें।**\n   (1) सार्वजनिक उद्योग (SAIL, बोकारो), (2) निजी उद्योग (TISCO), (3) संयुक्त उद्योग (OIL), (4) सहकारी उद्योग (सुधा डेयरी, अमूल)।",
    "concept_md_en": "### SCERT Bihar Exercises — Short Answers\n1. **What is the Green Revolution?**\n   The massive surge in wheat and rice production during the 1960s (led by Dr. M.S. Swaminathan) through HYV seeds, fertilisers, and modern irrigation.\n2. **Distinguish between Metallic and Non-Metallic minerals.**\n   Metallic minerals (iron, copper, bauxite) yield metals on smelting and have lustre; non-metallic minerals (mica, limestone, pyrite) contain no metal and occur mainly in sedimentary rocks.\n3. **Name major Gondwana coal fields.**\n   Jharia, Bokaro, Giridih (Jharkhand), Raniganj (WB), Talcher (Odisha), Singrauli (MP).\n4. **Classify industries by ownership.**\n   Public (SAIL), Private (TISCO), Joint (OIL), and Cooperative (Sudha Dairy, Amul).",
    "exam_tip_hi": "अंतर वाले प्रश्नों (जैसे **रबी बनाम खरीफ**, **धात्विक बनाम अधात्विक**, **परंपरागत बनाम गैर-परंपरागत ऊर्जा**) में हमेशा बीच में लाइन खींचकर 2-कॉलम तालिका बनाएँ!",
    "exam_tip_en": "For every \"Distinguish between\" question (Rabi vs Kharif, Metallic vs Non-metallic, Conventional vs Non-conventional energy), draw a crisp 2-column table!",
    "glossary_terms": [
      {
        "term_hi": "हरित क्रांति",
        "term_en": "Green Revolution",
        "pronunciation_hi": "ह-रित क्रां-ति",
        "definition_hi": "उन्नत बीजों, उर्वरकों और सिंचाई से भारतीय खाद्यान्न (गेहूँ-धान) उत्पादन में हुई ऐतिहासिक वृद्धि।",
        "definition_en": "Historic leap in Indian foodgrain (wheat and rice) output through HYV seeds, fertilisers, and irrigation."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में यूरेनियम का प्रमुख उत्पादक स्थल कौन-सा है?",
      "q_en": "Which place is India’s leading Uranium mining hub?",
      "answer_hi": "जादूगोड़ा (झारखंड)।",
      "answer_en": "Jadugoda (Jharkhand)."
    }
  },
  {
    "id": "sst8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "कृषि, खनिज, ऊर्जा और उद्योग भूगोल के सबसे स्कोरिंग खंड हैं — 2018 से 2025 के बीच बॉक्साइट, चूनापत्थर, तारापुर, कहलगाँव और भोपाल गैस त्रासदी लगातार पूछे गए हैं!",
    "analogy_en": "Agriculture, Minerals, Energy & Industries form the highest-scoring segment of BSEB Geography — Bauxite, Limestone, Tarapur, Kahalgaon, and Bhopal Gas repeat constantly!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 भूगोल PYQ मास्टर बैंक (2018–2025) — कृषि, खनिज व उद्योग",
      "title_en": "BSEB Class 10 Geography PYQ Master Bank (2018–2025) — Agro, Minerals & Industry",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "1M OMR",
            "सीमेंट उद्योग का सबसे प्रमुख कच्चा माल क्या है?",
            "चूनापत्थर (Limestone)"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "1M OMR",
            "Chief raw material of cement industry?",
            "Limestone"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "1M OMR",
            "निम्न में किस खनिज से एल्युमिनियम बनाया जाता है?",
            "बॉक्साइट (Bauxite)"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "1M OMR",
            "Aluminium is extracted from which ore?",
            "Bauxite"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2023",
            "1M OMR",
            "कहलगाँव तापीय विद्युत परियोजना बिहार के किस जिले में है?",
            "भागलपुर जिले में (काँटी = मुजफ्फरपुर)"
          ],
          "cells_en": [
            "2019, 2021, 2023",
            "1M OMR",
            "Kahalgaon Thermal Power Plant is in which Bihar district?",
            "Bhagalpur district (Kanti = Muzaffarpur)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2024",
            "1M OMR",
            "भारत में सबसे पुराना तेल भंडार (तेल क्षेत्र) कहाँ है?",
            "डिगबोई (असम)"
          ],
          "cells_en": [
            "2020, 2022, 2024",
            "1M OMR",
            "Where is India’s oldest oil field?",
            "Digboi (Assam)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "2M लघु",
            "बिहार में कृषि की दो प्रमुख समस्याएँ लिखें।",
            "(1) उत्तर बिहार में बाढ़ व दक्षिण बिहार में सूखा, (2) छोटे जोत का आकार व आधुनिक तकनीक/पूँजी की कमी।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "2M Short",
            "Write two major problems of Bihar agriculture.",
            "(1) North Bihar floods & South Bihar drought, (2) Fragmented small farms & low capital."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "4M/5M दीर्घ",
            "ऊर्जा के परंपरागत व गैर-परंपरागत स्रोतों में अंतर व संरक्षण उपाय लिखें।",
            "तालिका (कोयला/पेट्रोल बनाम सौर/पवन) + 4 संरक्षण उपाय (LED, सार्वजनिक परिवहन, सौर पैनल, बायोगैस)।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "4M/5M Long",
            "Distinguish conventional vs non-conventional energy & conservation.",
            "Table (coal/oil vs solar/wind) + 4 conservation steps (LED, transit, solar, biogas)."
          ]
        }
      ]
    },
    "concept_md_hi": "### अतिरिक्त हाई-यील्ड 2-अंकीय PYQ उत्तर\n- **निर्यात संवर्द्धन क्षेत्र / फाल्टा विशेष आर्थिक क्षेत्र (BSEB 2021, 2024):** **फाल्टा SEZ पश्चिम बंगाल** में स्थित है। **पक्की सड़क** और **बिजली** उद्योगों की स्थापना के प्रमुख भौतिक कारक हैं।\n- **बिहार में जूट उद्योग के केंद्र (BSEB 2022, 2023):** कटिहार, पूर्णिया, समस्तीपुर और दरभंगा (उत्तर-पूर्वी बिहार में अधिक वर्षा व जलोढ़ मिट्टी जूट के लिए अनुकूल है)।",
    "concept_md_en": "### Extra High-Yield 2-Mark PYQ Answers\n- **Falta Special Economic Zone (BSEB 2021, 2024):** Located in **West Bengal**.\n- **Jute Industry Centres in Bihar (BSEB 2022, 2023):** Katihar, Purnia, Samastipur, and Darbhanga (favoured by heavy rainfall and alluvial soil).",
    "exam_tip_hi": "गोंडवाना कोयला (20 करोड़ वर्ष पुराना — झरिया-रानीगंज) और टर्शियरी कोयला (5.5 करोड़ वर्ष पुराना — असम-मेघालय) का आयु अंतर 2-अंकीय प्रश्न में पूरे अंक दिलाता है!",
    "exam_tip_en": "Citing Gondwana (200 million yrs — Jharia/Raniganj) vs Tertiary coal (55 million yrs — Assam/Meghalaya) secures full marks in 2-mark answers!",
    "glossary_terms": [
      {
        "term_hi": "बरौनी तेल शोधक कारखाना",
        "term_en": "Barauni Oil Refinery",
        "pronunciation_hi": "ब-रौ-नी तेल शो-धक कार-खा-ना",
        "definition_hi": "बिहार के बेगूसराय जिले में सोवियत सहयोग से स्थापित राज्य का एकमात्र प्रमुख तेल शोधक कारखाना।",
        "definition_en": "Bihar’s sole major oil refinery, established in Begusarai district with Soviet assistance."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार का एकमात्र तेल शोधक कारखाना किस स्थान व जिले में स्थित है?",
      "q_en": "At which town and district is Bihar’s sole oil refinery situated?",
      "answer_hi": "बरौनी (बेगूसराय जिला)।",
      "answer_en": "Barauni (Begusarai district)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "रबी / खरीफ",
      "fact_hi": "खरीफ = धान, मक्का, जूट (जून–अक्टूबर); रबी = गेहूँ, चना, सरसों (अक्टूबर–अप्रैल)।",
      "fact_en": "Kharif = rice, maize, jute; Rabi = wheat, gram, mustard."
    },
    {
      "tag": "10 kg मैंगनीज़",
      "fact_hi": "1 टन इस्पात बनाने में 10 किग्रा मैंगनीज़ लगता है; मैंगनीज़ व बॉक्साइट में ओडिशा #1।",
      "fact_en": "10 kg manganese needed per tonne of steel; Odisha leads in Manganese & Bauxite."
    },
    {
      "tag": "बॉक्साइट / चूनापत्थर",
      "fact_hi": "एल्युमिनियम = बॉक्साइट से; सीमेंट उद्योग का प्रमुख कच्चा माल = चूनापत्थर।",
      "fact_en": "Aluminium from Bauxite; Cement chief raw material = Limestone."
    },
    {
      "tag": "एंथ्रासाइट / पीट",
      "fact_hi": "सर्वोत्तम कोयला = एंथ्रासाइट; भारत में सर्वाधिक = बिटुमिनस; सबसे घटिया = पीट।",
      "fact_en": "Best coal = Anthracite; India’s main = Bituminous; Lowest = Peat."
    },
    {
      "tag": "तारापुर / डिगबोई",
      "fact_hi": "तारापुर (महाराष्ट्र) = एशिया का प्रथम परमाणु केंद्र; डिगबोई (असम) = सबसे पुराना तेल क्षेत्र।",
      "fact_en": "Tarapur (Maharashtra) = Asia’s 1st nuclear plant; Digboi (Assam) = oldest oil field."
    },
    {
      "tag": "3 Dec 1984",
      "fact_hi": "भोपाल गैस त्रासदी — यूनियन कार्बाइड से मिथाइल आइसोसाइनेट (MIC) गैस रिसाव।",
      "fact_en": "Bhopal Gas Tragedy — Methyl Isocyanate (MIC) leak from Union Carbide."
    },
    {
      "tag": "बिहार उद्योग",
      "fact_hi": "बरौनी (तेल-खाद), जमालपुर (रेलवे वर्कशॉप, मुंगेर), भागलपुर (रेशम नगरी), कहलगाँव (तापीय बिजली)।",
      "fact_en": "Barauni (refinery), Jamalpur (railway workshop), Bhagalpur (silk), Kahalgaon (thermal)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "गेहूँ को खरीफ और धान को रबी फसल लिख देना।",
      "mistake_en": "Calling wheat a Kharif crop and rice a Rabi crop.",
      "fix_hi": "याद रखें: धान बारिश (खरीफ) में उगता है; गेहूँ सर्दी (रबी) में उगता है!",
      "fix_en": "Rice grows in monsoon (Kharif); Wheat grows in winter (Rabi)!"
    },
    {
      "mistake_hi": "कहलगाँव और काँटी तापीय विद्युत केंद्र के जिले आपस में उलट देना।",
      "mistake_en": "Swapping districts of Kahalgaon and Kanti thermal power plants.",
      "fix_hi": "कहलगाँव = भागलपुर जिला; काँटी = मुजफ्फरपुर जिला; बरौनी = बेगूसराय जिला।",
      "fix_en": "Kahalgaon = Bhagalpur; Kanti = Muzaffarpur; Barauni = Begusarai."
    },
    {
      "mistake_hi": "एल्युमिनियम का अयस्क अभ्रक या मैंगनीज़ चुन लेना।",
      "mistake_en": "Picking Mica or Manganese as aluminium ore.",
      "fix_hi": "एल्युमिनियम केवल बॉक्साइट (Bauxite) खनिज से बनता है।",
      "fix_en": "Aluminium is strictly extracted from Bauxite."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रबी-खरीफ-जायद, हरित क्रांति व बिहार की कृषि समस्याएँ",
      "topic_en": "Rabi-Kharif-Zaid, Green Revolution & Bihar Farming",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "लौह अयस्क, मैंगनीज़ (10 kg), बॉक्साइट व चूनापत्थर",
      "topic_en": "Iron Ore, Manganese (10 kg), Bauxite & Limestone",
      "years": [
        "2019",
        "2021",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "कोयला के 4 प्रकार, तारापुर, डिगबोई व बिहार विद्युत परियोजनाएँ",
      "topic_en": "4 Coal Types, Tarapur, Digboi & Bihar Power Plants",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भोपाल गैस त्रासदी (MIC), जमालपुर, भागलपुर व उद्योग वर्गीकरण",
      "topic_en": "Bhopal Gas (MIC), Jamalpur, Bhagalpur & Industries",
      "years": [
        "2020",
        "2022",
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
  'bseb-10-sst-ch8',
  3,
  'विद्यार्थी भारत व बिहार की फसल ऋतुएँ, प्रमुख खनिज अयस्क, कोयले के 4 प्रकार, ऊर्जा केंद्र एवं बिहार के प्रमुख उद्योगों का सटीक मानचित्र व परीक्षा-उपयोगी विश्लेषण कर सकेंगे।',
  'Students will classify cropping seasons, match mineral ores, distinguish 4 coal grades, locate power plants, and explain Bihar’s industrial profile.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कृषि के तीन मौसम व बिहार की कृषि पहचान",
    "phase_en": "Three Cropping Seasons & Bihar Agro-Identity",
    "teacher_action_hi": "विद्यार्थियों के गाँव में उगने वाली फसलों से खरीफ (धान-मक्का), रबी (गेहूँ-चना) व जायद की तालिका बनवाएँ और बिहार के GI उत्पाद जोड़ें।",
    "teacher_action_en": "Use students’ village crops to build the Kharif-Rabi-Zaid table and highlight Bihar’s GI crops (litchi, makhana).",
    "student_check_hi": "पूछें: धान और गेहूँ किस मौसम की फसलें हैं तथा सुनहरा रेशा किसे कहते हैं?",
    "student_check_en": "Ask: Classify rice and wheat by season, and name the Golden Fibre."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "खनिज अयस्क व ऊर्जा के परंपरागत-गैर परंपरागत स्रोत",
    "phase_en": "Mineral Ores & Conventional vs Non-Conventional Energy",
    "teacher_action_hi": "कोयले के 4 स्तरों की सीढ़ी बोर्ड पर बनाएँ तथा बॉक्साइट, मैंगनीज़ (10 kg), डिगबोई, तारापुर व कहलगाँव को मानचित्र से जोड़ें।",
    "teacher_action_en": "Draw the 4-coal quality ladder and map Bauxite, Manganese (10 kg), Digboi, Tarapur, and Kahalgaon.",
    "student_check_hi": "पूछें: सबसे घटिया कोयला कौन-सा है और कहलगाँव बिजली केंद्र किस जिले में है?",
    "student_check_en": "Ask: Name the lowest-grade coal and the district of Kahalgaon thermal plant."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "निर्माण उद्योग, भोपाल गैस त्रासदी व बिहार के कारखाने",
    "phase_en": "Manufacturing, Bhopal Gas Tragedy & Bihar Factories",
    "teacher_action_hi": "उद्योगों का स्वामित्व वर्गीकरण, 1984 MIC गैस रिसाव की सावधानी तथा बिहार के जमालपुर, भागलपुर व बरौनी उद्योग समझाएँ।",
    "teacher_action_en": "Teach industry ownership types, the 1984 MIC tragedy, and Bihar’s hubs: Jamalpur, Bhagalpur, and Barauni.",
    "student_check_hi": "पूछें: बिहार में रेलवे वर्कशॉप कहाँ है और सीमेंट का कच्चा माल क्या है?",
    "student_check_en": "Ask: Where is Bihar’s railway workshop, and what is cement’s chief raw material?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "कृषि व खनिज के बोर्ड सूत्र",
    "heading_en": "Agriculture & Mineral Keys",
    "points_hi": [
      "खरीफ = धान-मक्का-जूट | रबी = गेहूँ-चना-सरसों | जूट = सुनहरा रेशा | दाल = प्रोटीन",
      "1 टन इस्पात = 10 किग्रा मैंगनीज़ (ओडिशा #1) | एल्युमिनियम = बॉक्साइट | सीमेंट = चूनापत्थर",
      "कोयला क्रम: एंथ्रासाइट > बिटुमिनस > लिग्नाइट > पीट (सबसे घटिया)"
    ],
    "points_en": [
      "Kharif = Rice-Maize-Jute | Rabi = Wheat-Gram-Mustard | Jute = Golden Fibre",
      "1t Steel = 10 kg Manganese (Odisha #1) | Aluminium = Bauxite | Cement = Limestone",
      "Coal order: Anthracite > Bituminous > Lignite > Peat (lowest)"
    ]
  },
  {
    "heading_hi": "ऊर्जा व बिहार उद्योग बॉक्स",
    "heading_en": "Energy & Bihar Industry Box",
    "points_hi": [
      "डिगबोई (असम) = सबसे पुराना तेल क्षेत्र | तारापुर (महाराष्ट्र) = एशिया का प्रथम परमाणु केंद्र",
      "भोपाल गैस त्रासदी (3 दिसंबर 1984) = मिथाइल आइसोसाइनेट (MIC) | बेंगलुरु = इलेक्ट्रॉनिक राजधानी",
      "बिहार: कहलगाँव (भागलपुर), काँटी (मुजफ्फरपुर), बरौनी (बेगूसराय), जमालपुर वर्कशॉप (मुंगेर)"
    ],
    "points_en": [
      "Digboi (Assam) = Oldest oil field | Tarapur (Maharashtra) = Asia’s 1st nuclear station",
      "Bhopal Gas (3 Dec 1984) = MIC | Bengaluru = Electronic Capital",
      "Bihar: Kahalgaon (Bhagalpur), Kanti (Muzaffarpur), Barauni (Begusarai), Jamalpur (Munger)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कच्चा माल → तैयार उत्पाद श्रृंखला",
    "title_en": "Raw Material to Finished Product Chain",
    "materials_hi": "ब्लैकबोर्ड पर 2 स्तंभ (कच्चा माल व उत्पाद)",
    "materials_en": "2 blackboard columns (raw material & product)",
    "steps_hi": "छात्र चूनापत्थर → सीमेंट, बॉक्साइट → एल्युमिनियम, गन्ना → चीनी और लौह+मैंगनीज़ → इस्पात की कड़ियाँ जोड़ें।",
    "steps_en": "Students link Limestone → Cement, Bauxite → Aluminium, Sugarcane → Sugar, and Iron+Manganese → Steel."
  },
  {
    "title_hi": "बिहार औद्योगिक जिला क्विज़",
    "title_en": "Bihar Industrial District Quiz",
    "materials_hi": "चॉक व 5 शहर (जमालपुर, भागलपुर, बरौनी, कहलगाँव, काँटी)",
    "materials_en": "Chalk and 5 towns (Jamalpur, Bhagalpur, Barauni, Kahalgaon, Kanti)",
    "steps_hi": "संकोची छात्र जोड़ी में आकर प्रत्येक शहर का उद्योग और जिला बताएँ।",
    "steps_en": "Pairs of students name the exact industry and district for each Bihar town."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "रबी-खरीफ की 4-4 फसलें तथा कोयले के चारों प्रकार क्रम से लिखें।",
    "task_en": "List 4 Rabi and 4 Kharif crops plus the 4 coal grades in order."
  },
  {
    "level": "BOARD",
    "task_hi": "धात्विक व अधात्विक खनिज में 3 अंतर तथा बिहार के 4 औद्योगिक नगरों पर टिप्पणी लिखें।",
    "task_en": "Write 3 differences between metallic & non-metallic minerals and notes on 4 Bihar industrial towns."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "परंपरागत एवं गैर-परंपरागत ऊर्जा स्रोतों में अंतर स्पष्ट कर ऊर्जा संरक्षण के 5 उपाय लिखें।",
    "task_en": "Contrast conventional vs non-conventional energy and propose 5 energy conservation measures."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि भारत में सबसे अधिक एंथ्रासाइट कोयला मिलता है।",
    "misconception_en": "Students assume Anthracite is the most abundant coal in India.",
    "correction_hi": "एंथ्रासाइट सबसे उच्च कोटि का है, पर भारत में सर्वाधिक उपयोग व भंडार \"बिटुमिनस\" (गोंडवाना) कोयले का है।",
    "correction_en": "Anthracite is highest quality, but \"Bituminous\" (Gondwana) coal is the most widespread in India."
  },
  {
    "misconception_hi": "विद्यार्थी बरौनी तेल शोधक कारखाने को पटना या भागलपुर में लिख देते हैं।",
    "misconception_en": "Students place Barauni Oil Refinery in Patna or Bhagalpur.",
    "correction_hi": "बरौनी रिफाइनरी व थर्मल पावर स्टेशन बिहार के \"बेगूसराय\" जिले में स्थित हैं।",
    "correction_en": "Barauni Oil Refinery and Thermal Station are located in \"Begusarai\" district."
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
    '10000014-0008-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Coal Types Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'कोयले के चारों प्रकार गुणवत्ता के क्रम में क्या हैं?',
    'What are the four types of coal in descending order of quality?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कार्बन की मात्रा के आधार पर कोयले के 4 प्रकार (सर्वोत्तम से सबसे घटिया) कौन-से हैं?",
  "front_en": "Name the 4 grades of coal from highest to lowest carbon content.",
  "back_hi": "1. एंथ्रासाइट (90%+ कार्बन, सर्वोत्तम) → 2. बिटुमिनस (भारत में सर्वाधिक) → 3. लिग्नाइट (भूरा कोयला) → 4. पीट (<30% कार्बन, सबसे घटिया)।",
  "back_en": "1. Anthracite (90%+ carbon, best) → 2. Bituminous (most used in India) → 3. Lignite (brown coal) → 4. Peat (<30% carbon, lowest grade).",
  "pronunciation_hi": "एं-थ्रा-साइट · बि-टु-मि-नस · लिग-ना-इट · पीट",
  "mnemonic_hi": "ट्रिक \"A-B-L-P\": एंथ्रासाइट (A) > बिटुमिनस (B) > लिग्नाइट (L) > पीट (P)!",
  "mnemonic_en": "Mnemonic \"A-B-L-P\": Anthracite > Bituminous > Lignite > Peat!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Bihar Industries Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'बिहार के चार प्रमुख औद्योगिक केंद्र — बरौनी, जमालपुर, भागलपुर और कहलगाँव किसके लिए प्रसिद्ध हैं?',
    'What are Bihar’s four major centres — Barauni, Jamalpur, Bhagalpur, and Kahalgaon — famous for?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बरौनी, जमालपुर, भागलपुर और कहलगाँव बिहार में किन उद्योगों/परियोजनाओं के लिए प्रसिद्ध हैं?",
  "front_en": "Identify the main industry or project at Barauni, Jamalpur, Bhagalpur, and Kahalgaon.",
  "back_hi": "बरौनी (बेगूसराय) = तेल शोधक व खाद · जमालपुर (मुंगेर) = रेलवे वर्कशॉप · भागलपुर = रेशम वस्त्र उद्योग · कहलगाँव (भागलपुर) = तापीय विद्युत परियोजना।",
  "back_en": "Barauni (Begusarai) = Oil Refinery & Fertilizer · Jamalpur (Munger) = Railway Workshop · Bhagalpur = Silk Textiles · Kahalgaon (Bhagalpur) = Thermal Power Plant.",
  "pronunciation_hi": "ब-रौ-नी · ज-माल-पुर · भा-गल-पुर · क-ह-ल-गाँव",
  "mnemonic_hi": "बरौनी = तेल | जमालपुर = रेल | भागलपुर = रेशम | कहलगाँव = बिजली!",
  "mnemonic_en": "Barauni = Oil | Jamalpur = Rail | Bhagalpur = Silk | Kahalgaon = Power!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Minerals & Energy Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'भारत के प्रमुख खनिज एवं ऊर्जा स्थलों का सही मिलान करें:',
    'Match India’s major minerals and energy hubs with their exact identity:',
    NULL, NULL,
    'बॉक्साइट से एल्युमिनियम, चूनापत्थर से सीमेंट, तारापुर महाराष्ट्र में और डिगबोई असम में है।', 'Link Bauxite to Aluminium, Limestone to Cement, Tarapur to Nuclear Power, and Digboi to Oil.',
    'बॉक्साइट = एल्युमिनियम अयस्क, चूनापत्थर = सीमेंट कच्चा माल, तारापुर = परमाणु ऊर्जा (महाराष्ट्र), डिगबोई = सबसे पुराना तेल क्षेत्र (असम)।', 'Bauxite = Aluminium ore, Limestone = Cement raw material, Tarapur = Nuclear power, Digboi = Oldest oil field.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "खनिज / केंद्र को सही उपयोग या पहचान से मिलाएँ",
  "instruction_en": "Match each mineral or hub with its exact use or identity",
  "pairs": [
    {
      "id": "k1",
      "left_hi": "बॉक्साइट",
      "left_en": "Bauxite",
      "right_hi": "एल्युमिनियम का मुख्य अयस्क",
      "right_en": "Chief ore of Aluminium"
    },
    {
      "id": "k2",
      "left_hi": "चूनापत्थर",
      "left_en": "Limestone",
      "right_hi": "सीमेंट उद्योग का कच्चा माल",
      "right_en": "Chief raw material for Cement"
    },
    {
      "id": "k3",
      "left_hi": "तारापुर (महाराष्ट्र)",
      "left_en": "Tarapur (Maharashtra)",
      "right_hi": "एशिया का प्रथम परमाणु विद्युत केंद्र",
      "right_en": "Asia’s first nuclear power station"
    },
    {
      "id": "k4",
      "left_hi": "डिगबोई (असम)",
      "left_en": "Digboi (Assam)",
      "right_hi": "भारत का सबसे पुराना तेल क्षेत्र",
      "right_en": "India’s oldest oil field"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Manganese Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'इस्पात निर्माण में मैंगनीज़ की मात्रा बताने वाला सही वाक्य क्रम में जोड़ें:',
    'Arrange the tokens to form the accurate fact on manganese in steel making:',
    NULL, NULL,
    '1 टन इस्पात बनाने में 10 किलोग्राम मैंगनीज़ लगता है।', 'Manufacturing 1 tonne of steel requires 10 kilograms of manganese.',
    'एक टन इस्पात बनाने में दस किलोग्राम मैंगनीज़ का उपयोग होता है।', 'Ten kilograms of manganese are used to produce one tonne of steel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "इस्पात व मैंगनीज़ से संबंधित बोर्ड तथ्य क्रम में सजाएँ",
  "prompt_en": "Order the tokens to state the exact steel-manganese board fact",
  "grammar_formula": "उत्पाद + मात्रा + खनिज + क्रिया",
  "tokens": [
    "एक टन इस्पात",
    "बनाने में",
    "10 किलोग्राम",
    "मैंगनीज़",
    "लगता है"
  ],
  "distractors": [
    "50 किलोग्राम",
    "बॉक्साइट",
    "चूनापत्थर"
  ],
  "correct_sentence": "एक टन इस्पात बनाने में 10 किलोग्राम मैंगनीज़ लगता है",
  "pronunciation_hi": "एक टन इस-पात ब-ना-ने में दस कि-लो-ग्राम मैंग-नीज़ लग-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Bhopal Gas Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'भोपाल गैस त्रासदी (1984) से संबंधित सटीक वाक्य क्रम में बनाएँ:',
    'Order the tokens to state the exact historical fact on the Bhopal Gas Tragedy (1984):',
    NULL, NULL,
    'भोपाल गैस त्रासदी में मिथाइल आइसोसाइनेट (MIC) गैस का रिसाव हुआ था।', 'Methyl Isocyanate (MIC) gas leaked during the Bhopal Gas Tragedy.',
    'भोपाल गैस त्रासदी में मिथाइल आइसोसाइनेट गैस का रिसाव हुआ था।', 'Methyl Isocyanate gas leaked during the Bhopal Gas Tragedy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भोपाल गैस त्रासदी का शुद्ध वाक्य क्रम में जोड़ें",
  "prompt_en": "Assemble the exact sentence on the Bhopal Gas Tragedy",
  "grammar_formula": "घटना + गैस का नाम + क्रिया",
  "tokens": [
    "भोपाल गैस त्रासदी में",
    "मिथाइल आइसोसाइनेट",
    "गैस का",
    "रिसाव",
    "हुआ था"
  ],
  "distractors": [
    "कार्बन डाइऑक्साइड",
    "सल्फर",
    "1991 में"
  ],
  "correct_sentence": "भोपाल गैस त्रासदी में मिथाइल आइसोसाइनेट गैस का रिसाव हुआ था",
  "pronunciation_hi": "भो-पाल गैस त्रा-स-दी में मि-था-इल आ-इ-सो-सा-य-नेट गैस का रि-साव हु-आ था"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Cement Plant Location Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार में एक नया सीमेंट कारखाना लगाने के लिए कच्चे माल (चूनापत्थर) के निकट सर्वोत्तम जिले का चयन करें:',
    'Select the best Bihar location near raw material (Limestone) for setting up a new Cement factory:',
    NULL, NULL,
    'चूनापत्थर भारी कच्चा माल है — बिहार में चूनापत्थर पहाड़ियाँ मुख्यतः रोहतास और कैमूर में हैं।', 'Limestone is bulky and heavy — Bihar’s limestone hills lie mainly in Rohtas and Kaimur.',
    'चूनापत्थर सीमेंट उद्योग का सबसे प्रमुख भारी कच्चा माल है। रोहतास और कैमूर की विंध्य पहाड़ियों में प्रचुर चूनापत्थर उपलब्ध होने के कारण डालमियानगर व बंजारी सीमेंट उद्योग के सर्वश्रेष्ठ केंद्र हैं।', 'Because heavy Limestone is cement’s core raw material, Rohtas and Kaimur (Dalmianagar/Banjari) are Bihar’s ideal cement manufacturing zones.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बिहार औद्योगिक स्थल चयन — सीमेंट कारखाना",
  "scene_title_en": "Bihar Industrial Siting Lab — Cement Plant",
  "prompt_hi": "एक उद्योगपति बिहार में सीमेंट कारखाना लगाना चाहता है ताकि भारी कच्चे माल की ढुलाई का खर्च सबसे कम हो। उसे कौन-सा क्षेत्र चुनना चाहिए?",
  "prompt_en": "An entrepreneur wants to build a cement factory in Bihar with minimal transport cost for bulky raw materials. Which zone should be chosen?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "बिहार के क्षेत्र एवं उपलब्ध कच्चा माल",
    "title_en": "Bihar Regions & Available Raw Materials",
    "headers_hi": [
      "बिहार क्षेत्र",
      "प्रमुख स्थानीय संसाधन"
    ],
    "headers_en": [
      "Bihar Region",
      "Key Local Resource"
    ],
    "rows": [
      {
        "cells_hi": [
          "पूर्णिया – कटिहार",
          "जूट (पटसन) व मक्का"
        ],
        "cells_en": [
          "Purnia – Katihar",
          "Jute & Maize"
        ]
      },
      {
        "cells_hi": [
          "रोहतास – कैमूर (विंध्य पठार)",
          "चूनापत्थर व पाइराइट"
        ],
        "cells_en": [
          "Rohtas – Kaimur",
          "Limestone & Pyrite"
        ]
      },
      {
        "cells_hi": [
          "मुजफ्फरपुर – दरभंगा",
          "शाही लीची व मखाना"
        ],
        "cells_en": [
          "Muzaffarpur – Darbhanga",
          "Shahi Litchi & Makhana"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "पूर्णिया – कटिहार (जूट क्षेत्र)",
      "label_en": "Purnia – Katihar (Jute belt)"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "रोहतास – कैमूर (प्रचुर चूनापत्थर क्षेत्र)",
      "label_en": "Rohtas – Kaimur (abundant Limestone belt)"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "दरभंगा – मधुबनी (मखाना व आर्द्रभूमि)",
      "label_en": "Darbhanga – Madhubani (Makhana wetlands)"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "सुपौल – सहरसा (कोसी बाढ़ मैदान)",
      "label_en": "Supaul – Saharsa (Kosi flood plain)"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Cement Raw Material MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'सीमेंट उद्योग का सबसे प्रमुख कच्चा माल क्या है?',
    'What is the most important raw material of the cement industry?',
    $json$[{"key":"A","text_hi":"चूनापत्थर","text_en":"Limestone"},{"key":"B","text_hi":"बॉक्साइट","text_en":"Bauxite"},{"key":"C","text_hi":"ग्रेनाइट","text_en":"Granite"},{"key":"D","text_hi":"लौह अयस्क","text_en":"Iron ore"}]$json$::jsonb, 'A',
    'यह अधात्विक खनिज बिहार के रोहतास और कैमूर की पहाड़ियों में भी प्रचुर मात्रा में मिलता है।', 'This non-metallic mineral is abundant in Bihar’s Rohtas and Kaimur hills.',
    'चूनापत्थर (Limestone) सीमेंट उद्योग का सबसे प्रमुख कच्चा माल है।', 'Limestone is the primary raw material used to manufacture cement.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Bauxite Ore MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'एल्युमिनियम बनाने के लिए किस खनिज की आवश्यकता पड़ती है?',
    'Which mineral ore is required to manufacture Aluminium?',
    $json$[{"key":"A","text_hi":"मैंगनीज़","text_en":"Manganese"},{"key":"B","text_hi":"बॉक्साइट","text_en":"Bauxite"},{"key":"C","text_hi":"टिन","text_en":"Tin"},{"key":"D","text_hi":"लोहा","text_en":"Iron"}]$json$::jsonb, 'B',
    'भारत में इस अलौह खनिज का सबसे बड़ा उत्पादक राज्य ओडिशा है।', 'Odisha is India’s largest producer of this non-ferrous mineral.',
    'एल्युमिनियम धातु का उत्पादन बॉक्साइट (Bauxite) अयस्क से किया जाता है।', 'Aluminium is extracted from Bauxite ore.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Kahalgaon District MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'कहलगाँव तापीय विद्युत परियोजना बिहार के किस जिले में स्थित है?',
    'In which district of Bihar is the Kahalgaon Thermal Power Project located?',
    $json$[{"key":"A","text_hi":"मुंगेर","text_en":"Munger"},{"key":"B","text_hi":"जमुई","text_en":"Jamui"},{"key":"C","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"D","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"}]$json$::jsonb, 'C',
    'यह जिला "रेशम नगरी" और कतरनी चावल के लिए भी प्रसिद्ध है।', 'This district is also renowned as Bihar’s "Silk City" and for Katarni rice.',
    'NTPC की कहलगाँव तापीय विद्युत परियोजना बिहार के भागलपुर जिले में स्थित है (काँटी मुजफ्फरपुर में है)।', 'NTPC’s Kahalgaon Thermal Power Project is located in Bhagalpur district (while Kanti is in Muzaffarpur).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Lowest Coal MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'निम्नलिखित में से कोयले का सबसे घटिया (निम्न कोटि का) प्रकार कौन-सा है?',
    'Which of the following is the lowest-grade variety of coal?',
    $json$[{"key":"A","text_hi":"एंथ्रासाइट","text_en":"Anthracite"},{"key":"B","text_hi":"बिटुमिनस","text_en":"Bituminous"},{"key":"C","text_hi":"लिग्नाइट","text_en":"Lignite"},{"key":"D","text_hi":"पीट","text_en":"Peat"}]$json$::jsonb, 'D',
    'इसमें कार्बन की मात्रा 30% से भी कम होती है और यह जलने पर बहुत धुआँ देता है।', 'It contains less than 30% carbon and produces heavy smoke when burned.',
    'पीट (Peat) सबसे निम्न कोटि का कोयला है (30% से कम कार्बन), जबकि एंथ्रासाइट सर्वोत्तम है।', 'Peat is the lowest-grade coal (<30% carbon), whereas Anthracite is the finest grade.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Jamalpur Workshop MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'एशिया का सबसे पुराना (1862) रेलवे वर्कशॉप बिहार के किस स्थान पर स्थित है?',
    'At which town in Bihar is Asia’s oldest (1862) Railway Workshop located?',
    $json$[{"key":"A","text_hi":"जमालपुर (मुंगेर)","text_en":"Jamalpur (Munger)"},{"key":"B","text_hi":"बरौनी (बेगूसराय)","text_en":"Barauni (Begusarai)"},{"key":"C","text_hi":"डालमियानगर (रोहतास)","text_en":"Dalmianagar (Rohtas)"},{"key":"D","text_hi":"कटिहार","text_en":"Katihar"}]$json$::jsonb, 'A',
    'यह ऐतिहासिक रेल कारखाना बिहार के मुंगेर जिले में स्थित है।', 'This historic railway workshop is located in Munger district of Bihar.',
    'जमालपुर रेलवे वर्कशॉप (मुंगेर, 1862) बिहार और एशिया का सबसे पुराना रेलवे कारखाना है।', 'Jamalpur Railway Workshop (Munger, 1862) is Asia’s oldest railway workshop.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Tarapur Nuclear MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'एशिया का प्रथम परमाणु विद्युत गृह "तारापुर" भारत के किस राज्य में स्थित है?',
    'In which Indian state is Asia’s first nuclear power station "Tarapur" situated?',
    $json$[{"key":"A","text_hi":"गुजरात","text_en":"Gujarat"},{"key":"B","text_hi":"महाराष्ट्र","text_en":"Maharashtra"},{"key":"C","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"D","text_hi":"राजस्थान","text_en":"Rajasthan"}]$json$::jsonb, 'B',
    'यह केंद्र मुंबई के पास पश्चिमी तट वाले राज्य में 1969 में शुरू हुआ था।', 'Located near Mumbai on India’s western coast, commissioned in 1969.',
    'तारापुर परमाणु ऊर्जा केंद्र महाराष्ट्र राज्य में स्थित है।', 'Tarapur Atomic Power Station is situated in Maharashtra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Golden Fibre MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से किस फसल को "सुनहरा रेशा" (Golden Fibre) कहा जाता है?',
    'Which of the following crops is known as the "Golden Fibre"?',
    $json$[{"key":"A","text_hi":"कपास","text_en":"Cotton"},{"key":"B","text_hi":"रेशम","text_en":"Silk"},{"key":"C","text_hi":"जूट (पटसन)","text_en":"Jute"},{"key":"D","text_hi":"गन्ना","text_en":"Sugarcane"}]$json$::jsonb, 'C',
    'पश्चिम बंगाल के बाद बिहार (पूर्णिया-कटिहार) इसका दूसरा सबसे बड़ा उत्पादक राज्य है।', 'Bihar (Purnia-Katihar) is India’s second-largest producer after West Bengal.',
    'जूट (पटसन) को उसके सुनहरे रंग व आर्थिक उपयोगिता के कारण "सुनहरा रेशा" कहा जाता है (कपास = उजला सोना)।', 'Jute is called the "Golden Fibre" (whereas Cotton is called White Gold).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Electronic Capital MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से किस शहर को "भारत की इलेक्ट्रॉनिक राजधानी / सिलिकॉन नगर" कहा जाता है?',
    'Which city is called the "Electronic Capital / Silicon City of India"?',
    $json$[{"key":"A","text_hi":"मुंबई","text_en":"Mumbai"},{"key":"B","text_hi":"कोलकाता","text_en":"Kolkata"},{"key":"C","text_hi":"पटना","text_en":"Patna"},{"key":"D","text_hi":"बेंगलुरु","text_en":"Bengaluru"}]$json$::jsonb, 'D',
    'यह कर्नाटक की राजधानी है जो सॉफ्टवेयर व सूचना प्रौद्योगिकी उद्योग का शीर्ष केंद्र है।', 'This capital of Karnataka is India’s premier software and IT hub.',
    'कर्नाटक की राजधानी बेंगलुरु को भारत की इलेक्ट्रॉनिक राजधानी एवं सिलिकॉन नगर कहा जाता है।', 'Bengaluru, capital of Karnataka, is celebrated as India’s Electronic Capital / Silicon City.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Rabi vs Kharif 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'खरीफ फसल और रबी फसल में दो प्रमुख अंतर उदाहरण सहित लिखें।',
    'Write two key differences between Kharif and Rabi crops with examples.',
    NULL, NULL,
    'बुवाई-कटाई का समय तथा 2-2 उदाहरण (धान/मक्का बनाम गेहूँ/चना) लिखें।', 'Mention sowing/harvest seasons and 2 examples each (rice/maize vs wheat/gram).',
    NULL, NULL,
    '**1. समय एवं जलवायु:** **खरीफ फसलें** मानसून आने पर **जून–जुलाई** में बोई जाती हैं और अक्टूबर–नवंबर में काटी जाती हैं (अधिक वर्षा व तापमान चाहिए)। **रबी फसलें** सर्दी की शुरुआत में **अक्टूबर–नवंबर** में बोई जाती हैं और मार्च–अप्रैल में काटी जाती हैं।

**2. उदाहरण:** खरीफ = **धान, मक्का, जूट, कपास**; रबी = **गेहूँ, चना, सरसों, मसूर**।', '**1. Season & Climate:** **Kharif crops** are sown at monsoon onset (**June–July**) and harvested in October–November. **Rabi crops** are sown in winter (**October–November**) and harvested in March–April.

**2. Examples:** Kharif = **rice, maize, jute, cotton**; Rabi = **wheat, gram, mustard, lentils**.',
    $json$[{"cue_hi":"खरीफ = जून–अक्टूबर (मानसून) → धान, मक्का, जूट","cue_en":"Kharif = Jun–Oct (monsoon) → rice, maize, jute"},{"cue_hi":"रबी = अक्टूबर–अप्रैल (शीतकाल) → गेहूँ, चना, सरसों","cue_en":"Rabi = Oct–Apr (winter) → wheat, gram, mustard"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दोनों फसलों के बुवाई व कटाई समय का सटीक अंतर","criterion_en":"States exact sowing & harvesting periods for both"},{"step_no":2,"marks":1,"criterion_hi":"खरीफ व रबी के कम-से-कम 2–2 सही उदाहरण","criterion_en":"Gives at least 2 accurate examples each"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0008-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch8', 'Energy Conservation 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'ऊर्जा के परंपरागत और गैर-परंपरागत स्रोतों में अंतर स्पष्ट कीजिए तथा ऊर्जा संरक्षण के प्रमुख उपाय लिखिए।',
    'Distinguish between conventional and non-conventional sources of energy and suggest major energy conservation measures.',
    NULL, NULL,
    '4 शीर्षक लिखें: (1) परंपरागत स्रोत, (2) गैर-परंपरागत स्रोत, (3) 3 मुख्य अंतर, (4) ऊर्जा संरक्षण के 4 व्यावहारिक उपाय।', 'Use 4 headings: Conventional sources, Non-conventional sources, 3 Differences, and 4 Conservation steps.',
    NULL, NULL,
    '**1. परंपरागत (अनवीकरणीय) स्रोत:** कोयला, पेट्रोलियम और प्राकृतिक गैस जिनका उपयोग लंबे समय से हो रहा है। इनके भंडार सीमित हैं और जलने पर प्रदूषण होता है।

**2. गैर-परंपरागत (नवीकरणीय) स्रोत:** सौर ऊर्जा, पवन ऊर्जा, बायोगैस, ज्वारीय एवं भूतापीय ऊर्जा। ये असीमित, स्वच्छ और पर्यावरण-अनुकूल हैं।

**3. तीन प्रमुख अंतर:** (i) परंपरागत स्रोत समाप्त होने वाले हैं जबकि गैर-परंपरागत पुनःपूर्ति योग्य हैं। (ii) परंपरागत से ग्रीनहाउस गैस व वायु प्रदूषण होता है जबकि गैर-परंपरागत स्वच्छ हैं। (iii) परंपरागत का वितरण असमान है जबकि सौर/पवन ऊर्जा सर्वत्र उपलब्ध है।

**4. ऊर्जा संरक्षण के 4 उपाय:** (1) निजी वाहनों के बजाय सार्वजनिक परिवहन (रेल/बस) का उपयोग, (2) घरों व स्कूलों में LED बल्ब व 5-स्टार उपकरण लगाना, (3) उपयोग न होने पर बिजली स्विच बंद रखना, (4) छतों पर सौर पैनल व गाँवों में बायोगैस संयंत्र को बढ़ावा देना।', '**1. Conventional Sources:** Coal, petroleum, and natural gas — limited in supply and polluting when burned.

**2. Non-Conventional Sources:** Solar, wind, biogas, tidal, and geothermal energy — renewable, abundant, and eco-friendly.

**3. Three Key Differences:** (i) Conventional reserves exhaust; non-conventional renew naturally. (ii) Conventional fuels pollute; non-conventional sources are clean. (iii) Conventional deposits are uneven; solar/wind are widely available.

**4. Four Conservation Measures:** (1) Prefer public transport over private cars, (2) Use LED bulbs and energy-efficient appliances, (3) Switch off unused lights/fans, (4) Adopt rooftop solar panels and rural biogas plants.',
    $json$[{"cue_hi":"परंपरागत = कोयला-तेल (सीमित, प्रदूषक)","cue_en":"Conventional = coal/oil (finite, polluting)"},{"cue_hi":"गैर-परंपरागत = सौर-पवन-बायोगैस (नवीकरणीय, स्वच्छ)","cue_en":"Non-conventional = solar/wind/biogas (clean)"},{"cue_hi":"संरक्षण = LED + सार्वजनिक परिवहन + सौर पैनल + स्विच बंद","cue_en":"Save = LED + public transit + solar + switch off"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परंपरागत ऊर्जा स्रोतों की परिभाषा व उदाहरण","criterion_en":"Defines conventional energy with examples"},{"step_no":2,"marks":1,"criterion_hi":"गैर-परंपरागत ऊर्जा स्रोतों की परिभाषा व उदाहरण","criterion_en":"Defines non-conventional energy with examples"},{"step_no":3,"marks":1.5,"criterion_hi":"दोनों के बीच 3 स्पष्ट तुलनात्मक अंतर","criterion_en":"Presents 3 clear comparative differences"},{"step_no":4,"marks":1.5,"criterion_hi":"ऊर्जा संरक्षण के 4 व्यावहारिक उपाय","criterion_en":"Lists 4 practical energy conservation measures"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-10-SST-CH9 — Transport, Communication, Trade & Map Studies
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: परिवहन, संचार, व्यापार एवं मानचित्र अध्ययन",
  "title_en": "30-Second Mindmap: Transport, Communication, Trade & Map Studies",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-root",
    "label_hi": "परिवहन, व्यापार व मानचित्र अध्ययन",
    "label_en": "Transport, Trade & Map Studies",
    "subtitle_hi": "राष्ट्रीय अर्थव्यवस्था की जीवनरेखाएँ एवं उच्चावच निरूपण",
    "subtitle_en": "Lifelines of Economy & Relief Representation"
  },
  "branches": [
    {
      "id": "sst9-b1",
      "label_hi": "1. सड़क व रेल परिवहन (बिहार विशेष)",
      "label_en": "1. Road & Rail Transport (Bihar Focus)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-b1a",
          "label_hi": "स्वर्णिम चतुर्भुज: 6-लेन राजमार्ग (दिल्ली–मुंबई–चेन्नई–कोलकाता)",
          "label_en": "Golden Quadrilateral: 6-lane highway (Delhi–Mumbai–Chennai–Kolkata)"
        },
        {
          "id": "sst9-b1b",
          "label_hi": "ग्रैंड ट्रंक (GT) रोड: शेरशाह सूरी (सासाराम, बिहार) — NH-2 / NH-19",
          "label_en": "Grand Trunk (GT) Road: Sher Shah Suri (Sasaram, Bihar) — NH-2"
        },
        {
          "id": "sst9-b1c",
          "label_hi": "प्रथम रेल (16 अप्रैल 1853, मुंबई–ठाणे); पूर्व मध्य रेलवे मुख्यालय = हाजीपुर (बिहार)",
          "label_en": "First train (16 Apr 1853, Mumbai–Thane); East Central Railway HQ = Hajipur (Bihar)"
        }
      ]
    },
    {
      "id": "sst9-b2",
      "label_hi": "2. जलमार्ग, बंदरगाह व वायु परिवहन",
      "label_en": "2. Waterways, Ports & Airways",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-b2a",
          "label_hi": "राष्ट्रीय जलमार्ग-1 (NW-1): गंगा नदी (प्रयागराज से हल्दिया, 1620 किमी — पटना होकर)",
          "label_en": "National Waterway-1 (NW-1): Ganga (Prayagraj to Haldia, 1620 km via Patna)"
        },
        {
          "id": "sst9-b2b",
          "label_hi": "बंदरगाह: मुंबई (सबसे बड़ा), कांडला (गुजरात), विशाखापत्तनम (सबसे गहरा), एन्नौर (तमिलनाडु)",
          "label_en": "Ports: Mumbai (largest), Kandla (Gujarat), Visakhapatnam (deepest), Ennore (TN)"
        },
        {
          "id": "sst9-b2c",
          "label_hi": "वायु परिवहन राष्ट्रीयकरण (1953); बिहार हवाई अड्डे: पटना (JPNI), गया, दरभंगा",
          "label_en": "Airways nationalised (1953); Bihar airports: Patna, Gaya, Darbhanga"
        }
      ]
    },
    {
      "id": "sst9-b3",
      "label_hi": "3. संचार, डाक क्षेत्र व अंतर्राष्ट्रीय व्यापार",
      "label_en": "3. Communication, Postal Zones & Trade",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-b3a",
          "label_hi": "भारत में 8 डाक क्षेत्र (PIN Code 1972); आकाशवाणी (1936), दूरदर्शन (1959)",
          "label_en": "8 Postal Zones in India; AIR (1936), Doordarshan (1959)"
        },
        {
          "id": "sst9-b3b",
          "label_hi": "फाल्टा विशेष आर्थिक क्षेत्र (SEZ) = पश्चिम बंगाल",
          "label_en": "Falta Special Economic Zone (SEZ) = West Bengal"
        },
        {
          "id": "sst9-b3c",
          "label_hi": "अनुकूल व्यापार संतुलन (निर्यात > आयात) बनाम प्रतिकूल व्यापार संतुलन",
          "label_en": "Favourable Balance of Trade (Exports > Imports) vs Unfavourable"
        }
      ]
    },
    {
      "id": "sst9-b4",
      "label_hi": "4. मानचित्र अध्ययन (उच्चावच निरूपण)",
      "label_en": "4. Map Studies (Relief Representation)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-b4a",
          "label_hi": "समोच्च रेखाएँ (Contours): समुद्र तल से समान ऊँचाई वाले बिंदुओं को मिलाने वाली रेखाएँ",
          "label_en": "Contour Lines: Lines joining points of equal height above sea level"
        },
        {
          "id": "sst9-b4b",
          "label_hi": "हैश्यूर विधि के जनक: ऑस्ट्रिया के सैन्य अधिकारी लेहमान (Lehmann)",
          "label_en": "Hachure Method developed by Austrian officer Lehmann"
        },
        {
          "id": "sst9-b4c",
          "label_hi": "मानचित्र रंग: नीला = जल, हरा = मैदान, पीला = पठार, भूरा = पर्वत, सफेद = हिमाच्छादित",
          "label_en": "Map colours: Blue = Water, Green = Plains, Yellow = Plateau, Brown = Mountains"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-sec1-road-rail",
    "order": 1,
    "heading_hi": "1. भारत एवं बिहार के सड़क और रेल परिवहन तंत्र",
    "heading_en": "1. Roadways & Railways of India and Bihar",
    "analogy_hi": "जैसे हमारे शरीर की नसें रक्त को हर अंग तक पहुँचाती हैं, वैसे ही **सड़कें, रेल और जलमार्ग** बिहार के खेतों से मखाना-लीची को देश के बाज़ारों तक और कारखानों से सामान को हर गाँव तक पहुँचाते हैं — इसलिए इन्हें **\"राष्ट्रीय अर्थव्यवस्था की जीवनरेखाएँ\"** कहते हैं!",
    "analogy_en": "Just as blood vessels carry life to every cell, **roads, railways, and waterways** carry Bihar’s produce to national markets and supplies to every village — hence they are called the **\"Lifelines of the National Economy\"**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत एवं बिहार के प्रमुख सड़क व रेल परिवहन तथ्य (BSEB सुपर-हिट)",
      "title_en": "Key Roadway & Railway Facts of India & Bihar (BSEB Super-Hits)",
      "headers_hi": [
        "परिवहन अंग",
        "प्रमुख तथ्य व इतिहास",
        "बिहार से सीधा जुड़ाव"
      ],
      "headers_en": [
        "Transport Wing",
        "Key Facts & History",
        "Direct Bihar Link"
      ],
      "rows": [
        {
          "cells_hi": [
            "स्वर्णिम चतुर्भुज महामार्ग",
            "6-लेन सुपर हाईवे: दिल्ली–मुंबई–चेन्नई–कोलकाता को जोड़ता है",
            "बिहार के कैमूर (मोहनिया), सासाराम, औरंगाबाद व गया (NH-2/19) से गुज़रता है"
          ],
          "cells_en": [
            "Golden Quadrilateral",
            "6-lane superhighway linking Delhi–Mumbai–Chennai–Kolkata",
            "Passes through Kaimur, Sasaram, Aurangabad & Gaya (NH-2/19)"
          ]
        },
        {
          "cells_hi": [
            "ग्रैंड ट्रंक (GT) रोड",
            "शेरशाह सूरी द्वारा निर्मित; कोलकाता से अमृतसर (NH-1 व NH-2)",
            "शेरशाह सूरी का मकबरा बिहार के सासाराम (रोहतास) में है"
          ],
          "cells_en": [
            "Grand Trunk Road",
            "Built by Sher Shah Suri; Kolkata to Amritsar (NH-1 & NH-2)",
            "Sher Shah Suri’s tomb stands in Sasaram (Rohtas), Bihar"
          ]
        },
        {
          "cells_hi": [
            "सबसे लंबा राष्ट्रीय राजमार्ग",
            "NH-7 (अब विस्तारित NH-44: श्रीनगर से कन्याकुमारी)",
            "पक्की सड़कों की लंबाई में महाराष्ट्र #1; बिहार में NH-31 व NH-27 प्रमुख"
          ],
          "cells_en": [
            "Longest National Highway",
            "NH-7 (expanded as NH-44: Srinagar to Kanyakumari)",
            "Maharashtra #1 in surfaced roads; NH-31 & NH-27 vital in Bihar"
          ]
        },
        {
          "cells_hi": [
            "भारतीय रेलवे (1853)",
            "प्रथम रेल: 16 अप्रैल 1853, मुंबई से ठाणे (34 किमी)",
            "पूर्व मध्य रेलवे (ECR) का मुख्यालय हाजीपुर (वैशाली, बिहार) में है!"
          ],
          "cells_en": [
            "Indian Railways (1853)",
            "First train: 16 April 1853, Mumbai to Thane (34 km)",
            "East Central Railway (ECR) HQ is at Hajipur (Bihar)!"
          ]
        }
      ]
    },
    "concept_md_hi": "### सड़कों के प्रमुख प्रकार व भारतीय रेल ज़ोन\n- **सड़कों का वर्गीकरण:** (1) **स्वर्णिम चतुर्भुज सुपर हाईवे** (NHAI), (2) **राष्ट्रीय राजमार्ग (NH)** (केंद्र सरकार / CPWD), (3) **राज्य राजमार्ग (SH)** (राज्य सरकार / PWD), (4) **ज़िला सड़कें** (ज़िला परिषद), (5) **ग्रामीण सड़कें** (प्रधानमंत्री ग्राम सड़क योजना — PMGSY), (6) **सीमांत सड़कें** (सीमा सड़क संगठन — BRO, 1960)।\n- **नागपुर सड़क योजना (1943):** भारत की आधुनिक सड़कों को 4 श्रेणियों में बाँटा।\n- **रेलवे विशेष तथ्य:** भारत में **मेट्रो रेल** की शुरुआत सर्वप्रथम **कोलकाता (1984)** में हुई। बिहार में गंगा नदी पर प्रसिद्ध रेल-सह-सड़क पुल: **राजेंद्र सेतु (मोकामा)**, **जे.पी. सेतु (दीघा-सोनपुर)** और **मुंगेर गंगा पुल**। बिहार में पहली रेल लाइन **1860 ई.** में ईस्ट इंडिया कंपनी द्वारा बिछाई गई थी।",
    "concept_md_en": "### Road Types & Railway Highlights\n- **Road Classification:** Golden Quadrilateral (NHAI), National Highways (Central Govt), State Highways (PWD), District Roads, Rural Roads (PMGSY), and Border Roads (BRO, 1960).\n- **Nagpur Road Plan (1943):** Classified Indian roads into 4 tiers.\n- **Railway Highlights:** India’s first **Metro Rail** opened in **Kolkata (1984)**. Major rail-cum-road bridges across the Ganga in Bihar include **Rajendra Setu (Mokama)**, **JP Setu (Digha–Sonepur)**, and **Munger Bridge**.",
    "exam_tip_hi": "चार पक्के BSEB OMR प्रश्न: (1) **पूर्व मध्य रेलवे का मुख्यालय** = **हाजीपुर (बिहार)**। (2) **पक्की सड़कों की लंबाई में प्रथम राज्य** = **महाराष्ट्र**। (3) **भारत में पहली रेल कब चली?** = **1853 (मुंबई से ठाणे)**। (4) **स्वर्णिम चतुर्भुज** किससे संबंधित है? = **सड़क मार्ग (4 महानगर)**।",
    "exam_tip_en": "4 sure-shot BSEB MCQs: **East Central Railway HQ** = **Hajipur (Bihar)**; Top state in surfaced roads = **Maharashtra**; First Indian train = **1853 (Mumbai–Thane)**; **Golden Quadrilateral** = **Roadways**.",
    "glossary_terms": [
      {
        "term_hi": "स्वर्णिम चतुर्भुज महामार्ग",
        "term_en": "Golden Quadrilateral Superhighway",
        "pronunciation_hi": "स्वर-णिम च-तुर-भुज म-हा-मार्ग",
        "definition_hi": "देश के चार महानगरों (दिल्ली, मुंबई, चेन्नई, कोलकाता) को जोड़ने वाला 6-लेन राष्ट्रीय महामार्ग।",
        "definition_en": "Six-lane national superhighway network connecting Delhi, Mumbai, Chennai, and Kolkata."
      },
      {
        "term_hi": "पूर्व मध्य रेलवे (ECR)",
        "term_en": "East Central Railway (ECR)",
        "pronunciation_hi": "पूर्व मध्-य रेल-वे",
        "definition_hi": "भारतीय रेल का प्रमुख ज़ोन जिसका मुख्यालय बिहार के हाजीपुर (वैशाली) में स्थित है।",
        "definition_en": "Major zone of Indian Railways headquartered at Hajipur (Vaishali) in Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "पूर्व मध्य रेलवे (East Central Railway) का मुख्यालय बिहार के किस शहर में स्थित है?",
      "q_en": "In which city of Bihar is the headquarters of East Central Railway located?",
      "answer_hi": "हाजीपुर (वैशाली जिला) में।",
      "answer_en": "In Hajipur (Vaishali district)."
    }
  },
  {
    "id": "sst9-sec2-water-air-trade",
    "order": 2,
    "heading_hi": "2. जलमार्ग, प्रमुख बंदरगाह, वायु परिवहन, संचार एवं अंतर्राष्ट्रीय व्यापार",
    "heading_en": "2. Waterways, Major Ports, Airways, Communication & International Trade",
    "analogy_hi": "भारी सामान (कोयला, अनाज, मशीन) को सबसे कम खर्च में एक जगह से दूसरी जगह भेजने का तरीका **जलमार्ग** है — बिहार के बीचों-बीच बहने वाली **गंगा नदी** ही भारत का **राष्ट्रीय जलमार्ग संख्या-1 (प्रयागराज से हल्दिया)** है, जिसका बड़ा टर्मिनल **पटना (गायघाट)** में स्थित है!",
    "analogy_en": "The cheapest way to haul heavy cargo (coal, grain, machinery) is by **waterway** — the **Ganga** flowing right across Bihar forms India’s **National Waterway-1 (Prayagraj to Haldia)** with a busy terminal at **Patna (Gaighat)**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के प्रमुख राष्ट्रीय जलमार्ग, बंदरगाह एवं संचार तथ्य (BSEB कुंजी)",
      "title_en": "India’s National Waterways, Major Ports & Communication Keys",
      "headers_hi": [
        "श्रेणी",
        "नाम / संख्या",
        "सटीक मार्ग / राज्य (BSEB OMR कुंजी)"
      ],
      "headers_en": [
        "Category",
        "Name / Number",
        "Exact Route / State (BSEB Key)"
      ],
      "rows": [
        {
          "cells_hi": [
            "राष्ट्रीय जलमार्ग-1",
            "NW-1 (गंगा नदी)",
            "प्रयागराज (इलाहाबाद) से हल्दिया (1,620 किमी — बिहार/पटना से होकर)"
          ],
          "cells_en": [
            "National Waterway-1",
            "NW-1 (River Ganga)",
            "Prayagraj (Allahabad) to Haldia (1,620 km — passing via Patna, Bihar)"
          ]
        },
        {
          "cells_hi": [
            "राष्ट्रीय जलमार्ग-2",
            "NW-2 (ब्रह्मपुत्र नदी)",
            "सदिया से धुबरी (असम, 891 किमी)"
          ],
          "cells_en": [
            "National Waterway-2",
            "NW-2 (Brahmaputra)",
            "Sadiya to Dhubri (Assam, 891 km)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख बंदरगाह (पश्चिम तट)",
            "कांडला, मुंबई, जवाहरलाल नेहरू, मर्मगाओ, कोच्चि",
            "कांडला = गुजरात (ज्वारीय पत्तन); मुंबई = सबसे बड़ा प्राकृतिक पत्तन"
          ],
          "cells_en": [
            "West Coast Ports",
            "Kandla, Mumbai, JNPT, Marmagao, Kochi",
            "Kandla = Gujarat (tidal port); Mumbai = largest natural port"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख बंदरगाह (पूर्व तट)",
            "हल्दिया, पारादीप, विशाखापत्तनम, चेन्नई, एन्नौर, तूतीकोरिन",
            "पारादीप = ओडिशा; विशाखापत्तनम = सबसे गहरा; एन्नौर = तमिलनाडु"
          ],
          "cells_en": [
            "East Coast Ports",
            "Haldia, Paradip, Visakhapatnam, Chennai, Ennore",
            "Paradip = Odisha; Visakhapatnam = deepest; Ennore = Tamil Nadu"
          ]
        },
        {
          "cells_hi": [
            "वायु, डाक व SEZ",
            "वायु राष्ट्रीयकरण · डाक क्षेत्र · फाल्टा SEZ",
            "वायु परिवहन राष्ट्रीयकरण: 1953 · भारत में 8 डाक क्षेत्र · फाल्टा SEZ: पश्चिम बंगाल"
          ],
          "cells_en": [
            "Air, Post & SEZ",
            "Airways · Postal Zones · Falta SEZ",
            "Airways nationalised: 1953 · 8 Postal Zones · Falta SEZ: West Bengal"
          ]
        }
      ]
    },
    "concept_md_hi": "### संचार सेवाएँ, बिहार के हवाई अड्डे एवं अंतर्राष्ट्रीय व्यापार\n- **वायु परिवहन:** भारत में वायु परिवहन का राष्ट्रीयकरण **1953 ई.** में हुआ। बिहार के प्रमुख हवाई अड्डे: **जयप्रकाश नारायण अंतर्राष्ट्रीय हवाई अड्डा (पटना)**, **गया अंतर्राष्ट्रीय हवाई अड्डा** (बौद्ध पर्यटन हेतु) तथा **दरभंगा हवाई अड्डा**।\n- **संचार के साधन:** भारत का डाक नेटवर्क विश्व में सबसे बड़ा है — इसे **8 डाक क्षेत्रों (Postal Zones)** में बाँटा गया है (SCERT बिहार पाठ्यपुस्तक)। **आल इंडिया रेडियो (आकाशवाणी)** का नामकरण **1936** में और **दूरदर्शन** का प्रारंभ **1959** में हुआ।\n- **अंतर्राष्ट्रीय व्यापार व व्यापार संतुलन:** दो या अधिक देशों के बीच वस्तुओं का विनिमय अंतर्राष्ट्रीय व्यापार है। जब **निर्यात का मूल्य आयात से अधिक** हो तो **अनुकूल व्यापार संतुलन**, और जब **आयात अधिक** हो तो **प्रतिकूल व्यापार संतुलन** कहलाता है। **विशेष आर्थिक क्षेत्र (SEZ)** निर्यात बढ़ाने हेतु बनाए जाते हैं — जैसे **फाल्टा (पश्चिम बंगाल)** और **कांडला (गुजरात)**।",
    "concept_md_en": "### Communication, Bihar Airports & International Trade\n- **Airways:** Nationalised in **1953**. Bihar’s key airports: **Jay Prakash Narayan International Airport (Patna)**, **Gaya International Airport**, and **Darbhanga Airport**.\n- **Communication:** India operates the world’s largest postal network divided into **8 Postal Zones** (per SCERT Bihar). **All India Radio** got its name in **1936**; **Doordarshan** began in **1959**.\n- **Balance of Trade:** **Favourable** when Exports > Imports; **Unfavourable** when Imports > Exports. **Falta SEZ** is in **West Bengal**.",
    "exam_tip_hi": "चार अचूक BSEB OMR सवाल: (1) **भारत को कितने डाक क्षेत्रों में बाँटा गया है?** = **8**। (2) **फाल्टा विशेष आर्थिक क्षेत्र** = **पश्चिम बंगाल**। (3) **राष्ट्रीय जलमार्ग-1** = **इलाहाबाद (प्रयागराज) से हल्दिया**। (4) **एन्नौर पत्तन** = **तमिलनाडु** (कांडला = **गुजरात**, पारादीप = **ओडिशा**)।",
    "exam_tip_en": "4 sure-shot BSEB MCQs: **Postal zones in India** = **8**; **Falta SEZ** = **West Bengal**; **NW-1** = **Prayagraj to Haldia**; **Ennore Port** = **Tamil Nadu** (Kandla = **Gujarat**, Paradip = **Odisha**).",
    "glossary_terms": [
      {
        "term_hi": "राष्ट्रीय जलमार्ग-1 (NW-1)",
        "term_en": "National Waterway-1 (NW-1)",
        "pronunciation_hi": "राष्-ट्री-य जल-मार्ग एक",
        "definition_hi": "गंगा नदी पर प्रयागराज से हल्दिया (1,620 किमी) तक फैला भारत का सबसे लंबा आंतरिक जलमार्ग जो पटना से गुज़रता है।",
        "definition_en": "India’s longest inland waterway (1,620 km) along the Ganga from Prayagraj to Haldia via Patna."
      },
      {
        "term_hi": "व्यापार संतुलन",
        "term_en": "Balance of Trade",
        "pronunciation_hi": "व्या-पार सं-तु-लन",
        "definition_hi": "किसी देश के वार्षिक निर्यात मूल्य और आयात मूल्य के बीच का अंतर।",
        "definition_en": "Difference between the total value of a country’s exports and imports in a year."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में वायु परिवहन का राष्ट्रीयकरण किस वर्ष किया गया था?",
      "q_en": "In which year was air transport nationalised in India?",
      "answer_hi": "1953 ई. में।",
      "answer_en": "In 1953."
    }
  },
  {
    "id": "sst9-sec3-contours",
    "order": 3,
    "heading_hi": "3. मानचित्र अध्ययन: उच्चावच निरूपण एवं समोच्च रेखाएँ (Contour Lines)",
    "heading_en": "3. Map Studies: Relief Representation & Contour Lines",
    "analogy_hi": "एक चपटे कागज़ (2D मानचित्र) पर किसी ऊँचे पहाड़, पठार या गहरी घाटी की ऊँचाई कैसे दिखाएँ? सोचिए एक शंकु के आकार की पहाड़ी को हर 100 मीटर की ऊँचाई पर चाकू से बराबर काटकर ऊपर से देखें — जो गोल छल्ले दिखेंगे, वही **समोच्च रेखाएँ (Contour Lines)** हैं!",
    "analogy_en": "How do you show a 3D mountain or valley on flat 2D paper? Imagine slicing a conical hill horizontally every 100 metres and viewing it from above — the concentric rings you see are **Contour Lines**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समोच्च रेखाओं (Contours) द्वारा ढाल व शंक्वाकार पहाड़ी की पहचान",
      "title_en": "Identifying Slopes & a Conical Hill via Contour Lines",
      "caption_hi": "समोच्च रेखाएँ पास-पास: खड़ी ढाल (Steep Slope) · दूर-दूर: मंद ढाल (Gentle Slope) · संकेंद्रित वृत्त: शंक्वाकार पहाड़ी।",
      "caption_en": "Close contours: Steep Slope · Wide contours: Gentle Slope · Concentric rings: Conical Hill.",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 15,
          "width": 190,
          "height": 225,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 110,
          "y": 40,
          "text_hi": "1. शंक्वाकार पहाड़ी",
          "text_en": "1. Conical Hill",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 110,
          "cy": 132,
          "r": 66,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 110,
          "cy": 132,
          "r": 46,
          "fill": "#FDE68A",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 110,
          "cy": 132,
          "r": 26,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 110,
          "y": 136,
          "text_hi": "300m",
          "text_en": "300m",
          "fill": "#FFFFFF",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 110,
          "y": 168,
          "text_hi": "200m",
          "text_en": "200m",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 110,
          "y": 192,
          "text_hi": "100m",
          "text_en": "100m",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 110,
          "y": 222,
          "text_hi": "अंदर मान बढ़ता है",
          "text_en": "Height rises inward",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 225,
          "y": 15,
          "width": 190,
          "height": 225,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 40,
          "text_hi": "2. खड़ी ढाल (पास-पास)",
          "text_en": "2. Steep Slope (Close)",
          "fill": "#DC2626",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 265,
          "y1": 68,
          "x2": 265,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 282,
          "y1": 68,
          "x2": 282,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 299,
          "y1": 68,
          "x2": 299,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 316,
          "y1": 68,
          "x2": 316,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 333,
          "y1": 68,
          "x2": 333,
          "y2": 192,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 365,
          "y": 125,
          "text_hi": "तेज़ ढाल",
          "text_en": "Steep",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 222,
          "text_hi": "रेखाएँ बहुत निकट",
          "text_en": "Lines packed closely",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 435,
          "y": 15,
          "width": 190,
          "height": 225,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 530,
          "y": 40,
          "text_hi": "3. मंद ढाल (दूर-दूर)",
          "text_en": "3. Gentle Slope (Wide)",
          "fill": "#059669",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 455,
          "y1": 68,
          "x2": 455,
          "y2": 192,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 505,
          "y1": 68,
          "x2": 505,
          "y2": 192,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 555,
          "y1": 68,
          "x2": 555,
          "y2": 192,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 605,
          "y1": 68,
          "x2": 605,
          "y2": 192,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 530,
          "y": 222,
          "text_hi": "रेखाएँ दूर-दूर",
          "text_en": "Lines spaced widely",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### उच्चावच निरूपण (Relief Representation) की प्रमुख विधियाँ (SCERT इकाई 6)\nपृथ्वी की सतह की ऊँचाई-निचाई (पर्वत, पठार, मैदान, घाटी) को मानचित्र पर दर्शाने को **उच्चावच निरूपण** कहते हैं:\n1. **समोच्च रेखाएँ (Contour Lines — सर्वश्रेष्ठ वैज्ञानिक विधि):** समुद्र तल से **समान ऊँचाई** वाले स्थानों को मिलाने वाली काल्पनिक रेखाएँ। इन्हें मानचित्र पर **बादामी (भूरे)** रंग से खींचा जाता है।\n   - रेखाएँ **पास-पास** → **खड़ी ढाल (तीव्र ढाल)**; रेखाएँ **दूर-दूर** → **मंद ढाल**।\n   - गोल संकेंद्रित रेखाएँ (अंदर मान बढ़े) → **शंक्वाकार पहाड़ी**; बीच में बड़ा खाली हिस्सा → **पठार**; उल्टे \"V\" आकार की रेखाएँ → **V-आकार की घाटी**।\n2. **हैश्यूर विधि (Hachure Method):** ऑस्ट्रिया के सैन्य अधिकारी **लेहमान (Lehmann)** ने विकसित की। इसमें ढाल की दिशा में छोटी-महीन खंडित रेखाएँ खींची जाती हैं — तीव्र ढाल पर रेखाएँ मोटी व घनी (काली), जबकि समतल भाग सफेद छूटा रहता है।\n3. **पर्वतीय छायाकरण विधि (Hill Shading):** मानचित्र पर **उत्तर-पश्चिम कोने** से प्रकाश पड़ने की कल्पना की जाती है, जिससे दक्षिण-पूर्वी ढाल पर गहरी छाया दिखती है।",
    "concept_md_en": "### Major Methods of Relief Representation (SCERT Unit 6)\nShowing surface elevation (mountains, plateaus, plains, valleys) on a flat map is called **Relief Representation**:\n1. **Contour Lines (Best scientific method):** Imaginary lines joining places of **equal height above mean sea level**, drawn in brown.\n   - **Close contours** → **Steep slope**; **Wide contours** → **Gentle slope**.\n   - Concentric circles increasing inward → **Conical Hill**; wide flat top → **Plateau**; V-shaped contours → **V-shaped Valley**.\n2. **Hachure Method:** Developed by Austrian military officer **Lehmann** using fine broken lines along slopes (thick/dense = steep; blank white = flat).\n3. **Hill Shading:** Assumes light shining from the **North-West corner**, casting dark shadow on South-East slopes.",
    "exam_tip_hi": "SCERT इकाई 6 से हर साल पूछे जाने वाले 3 पक्के प्रश्न: (1) हैश्यूर विधि का विकास किसने किया? = **लेहमान**। (2) समोच्च रेखाओं द्वारा क्या प्रस्तुत किया जाता है? = **उच्चावच प्रदर्शन**। (3) पर्वतीय छायाकरण में प्रकाश किस दिशा से माना जाता है? = **उत्तर-पश्चिम**।",
    "exam_tip_en": "3 annual SCERT Unit 6 MCQs: Hachure inventor = **Lehmann**; Contours show = **Relief representation**; Hill Shading light direction = **North-West**.",
    "glossary_terms": [
      {
        "term_hi": "समोच्च रेखा (Contour Line)",
        "term_en": "Contour Line",
        "pronunciation_hi": "स-मोच्-च रे-खा",
        "definition_hi": "मानचित्र पर समुद्र तल से समान ऊँचाई वाले बिंदुओं को मिलाने वाली काल्पनिक रेखा।",
        "definition_en": "Imaginary line on a map connecting points of equal elevation above mean sea level."
      },
      {
        "term_hi": "हैश्यूर विधि (Hachure Method)",
        "term_en": "Hachure Method",
        "pronunciation_hi": "हैश-यूर वि-धि",
        "definition_hi": "ऑस्ट्रियाई अधिकारी लेहमान द्वारा विकसित छोटी खंडित ढाल रेखाओं से उच्चावच दर्शाने की विधि।",
        "definition_en": "Relief shading method invented by Lehmann using short broken lines drawn along slopes."
      }
    ],
    "quick_check": {
      "q_hi": "मानचित्र पर उच्चावच निरूपण की \"हैश्यूर विधि\" का विकास किसने किया था?",
      "q_en": "Who developed the \"Hachure Method\" of relief representation on maps?",
      "answer_hi": "ऑस्ट्रिया के सैन्य अधिकारी लेहमान (Lehmann) ने।",
      "answer_en": "Austrian military officer Lehmann."
    }
  },
  {
    "id": "sst9-sec4-map-symbols",
    "order": 4,
    "heading_hi": "4. मानचित्र के मानक रंग, तल चिह्न (Bench Mark), स्थानिक ऊँचाई एवं त्रिकोणमितीय स्टेशन",
    "heading_en": "4. Standard Map Colours, Bench Mark, Spot Height & Trigonometric Station",
    "analogy_hi": "जब आप रेलवे स्टेशन के पीले बोर्ड पर **\"समुद्र तल से ऊँचाई: 53 मीटर (पटना जंक्शन)\"** लिखा देखते हैं — वही वास्तविक जीवन में **तल चिह्न (Bench Mark)** है! इसी तरह मानचित्र में हर रंग (नीला, हरा, पीला, भूरा) दुनिया भर में एक ही अर्थ बताता है।",
    "analogy_en": "When you read **\"Height above Mean Sea Level: 53 m\"** on Patna Junction’s yellow railway board, you are looking at a real-world **Bench Mark**! Similarly, standard map colours mean the exact same landform worldwide.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मानचित्र रंग विधि (Layer Tinting) एवं ऊँचाई संकेतक (BSEB OMR कुंजी)",
      "title_en": "Map Colour Code (Layer Tinting) & Elevation Symbols (BSEB OMR Key)",
      "headers_hi": [
        "रंग / प्रतीक",
        "मानचित्र पर अर्थ (भू-आकृति)",
        "उदाहरण / उपयोग"
      ],
      "headers_en": [
        "Colour / Symbol",
        "Map Meaning (Landform)",
        "Example / Usage"
      ],
      "rows": [
        {
          "cells_hi": [
            "नीला रंग (Blue)",
            "जलीय भाग (महासागर, नदी, झील)",
            "गंगा नदी, बंगाल की खाड़ी, काँवर झील"
          ],
          "cells_en": [
            "Blue",
            "Water bodies (oceans, rivers, lakes)",
            "River Ganga, Bay of Bengal, Kawar Lake"
          ]
        },
        {
          "cells_hi": [
            "हरा रंग (Green)",
            "मैदानी भाग (समतल निचली भूमि)",
            "बिहार व उत्तर प्रदेश का गंगा मैदान"
          ],
          "cells_en": [
            "Green",
            "Plains (low flat land)",
            "Gangetic plains of Bihar & UP"
          ]
        },
        {
          "cells_hi": [
            "पीला / हल्का भूरा",
            "पठारी भाग (मध्यम ऊँचाई)",
            "छोटानागपुर पठार, दक्कन का पठार"
          ],
          "cells_en": [
            "Yellow / Light Brown",
            "Plateaus (medium elevation)",
            "Chota Nagpur & Deccan plateaus"
          ]
        },
        {
          "cells_hi": [
            "गहरा भूरा / बादामी",
            "पर्वतीय क्षेत्र (उच्च भूमि)",
            "हिमालय पर्वत श्रृंखला, सोमेश्वर श्रेणी"
          ],
          "cells_en": [
            "Dark Brown",
            "Mountains (high elevation)",
            "Himalayas, Someshwar range"
          ]
        },
        {
          "cells_hi": [
            "सफेद रंग (White)",
            "बर्फ से ढके शिखर (हिमाच्छादित)",
            "माउंट एवरेस्ट, कंचनजंगा"
          ],
          "cells_en": [
            "White",
            "Snow-covered peaks",
            "Mount Everest, Kanchenjunga"
          ]
        },
        {
          "cells_hi": [
            "तल चिह्न (BM) व स्थानिक ऊँचाई",
            "BM = वास्तविक सर्वेक्षित ऊँचाई · बिंदु (•240) = स्थानिक ऊँचाई · त्रिभुज (△) = त्रिकोणमितीय स्टेशन",
            "रेलवे स्टेशन, पुलों व पहाड़ी चोटियों की सटीक ऊँचाई"
          ],
          "cells_en": [
            "Bench Mark (BM) & Spot Height",
            "BM = surveyed mark · Dot (•240) = Spot Height · Triangle = Trigonometric Station",
            "Exact elevation on railway stations, bridges & peaks"
          ]
        }
      ]
    },
    "concept_md_hi": "### तीन प्रमुख ऊँचाई संकेतक (2-अंकीय BSEB प्रश्न)\n1. **तल चिह्न (Bench Mark — BM):** वास्तविक सर्वेक्षण द्वारा किसी भवन, पुल, खंभे या रेलवे स्टेशन पर **समुद्र तल से मापी गई सटीक ऊँचाई** को अंकित करने वाला चिह्न (जैसे `BM 53m`)।\n2. **स्थानिक ऊँचाई (Spot Height):** तल चिह्न की सहायता से किसी विशेष स्थान की मापी गई ऊँचाई जिसे मानचित्र पर एक **बिंदु के पास संख्या** (जैसे `• 215`) लिखकर दिखाते हैं।\n3. **त्रिकोणमितीय स्टेशन (Trigonometric Station):** त्रिकोणमिति सर्वेक्षण द्वारा ज्ञात प्रमुख बिंदुओं की ऊँचाई जिसे मानचित्र पर **त्रिभुज के साथ संख्या** लिखकर दर्शाया जाता है।",
    "concept_md_en": "### Three Elevation Indicators (2-Mark BSEB Favourites)\n1. **Bench Mark (BM):** Surveyed exact elevation above mean sea level engraved on permanent structures like railway stations, bridges, or pillars (e.g., `BM 53m`).\n2. **Spot Height:** Height of a specific point shown on a map as a dot beside a number (e.g., `• 215`).\n3. **Trigonometric Station:** Surveyed peak/point elevation denoted by a triangle beside a number on topographic maps.",
    "exam_tip_hi": "रंग विधि पर हर साल 1 OMR सवाल पक्का आता है: **नीला = जल**, **हरा = मैदान**, **पीला = पठार**, **भूरा/बादामी = पर्वत**, **सफेद = बर्फ**! याद रखें: \"नी-ह-पी-भू-स\"!",
    "exam_tip_en": "One OMR question on map colours appears nearly every year: **Blue = Water, Green = Plains, Yellow = Plateau, Brown = Mountains, White = Snow**!",
    "glossary_terms": [
      {
        "term_hi": "तल चिह्न (Bench Mark)",
        "term_en": "Bench Mark",
        "pronunciation_hi": "तल चिह्न",
        "definition_hi": "वास्तविक सर्वेक्षण द्वारा किसी स्थायी इमारत, पुल या स्टेशन पर समुद्र तल से अंकित सटीक ऊँचाई।",
        "definition_en": "Exact surveyed height above mean sea level marked on a permanent building, bridge, or railway station."
      },
      {
        "term_hi": "स्थानिक ऊँचाई",
        "term_en": "Spot Height",
        "pronunciation_hi": "स्था-निक ऊँ-चा-ई",
        "definition_hi": "मानचित्र पर किसी विशेष बिंदु की समुद्र तल से ऊँचाई जिसे बिंदु व संख्या द्वारा दर्शाया जाता है।",
        "definition_en": "Elevation of a specific point above sea level indicated by a dot and number on a map."
      }
    ],
    "quick_check": {
      "q_hi": "स्तर रंजन (रंग) विधि के अंतर्गत मानचित्र में नीले और हरे रंग से किस भाग को दिखाया जाता है?",
      "q_en": "Under the layer tinting method, what do Blue and Green represent on a map?",
      "answer_hi": "नीला रंग = जलीय भाग (नदी/समुद्र) तथा हरा रंग = मैदानी भाग।",
      "answer_en": "Blue = Water bodies and Green = Plains."
    }
  },
  {
    "id": "sst9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार भूगोल की इकाई 5 (*परिवहन, संचार एवं व्यापार*) और इकाई 6 (*मानचित्र अध्ययन*) के सभी वस्तुनिष्ठ व लघु-दीर्घ प्रश्नोत्तर यहाँ एक साथ हल किए गए हैं!",
    "analogy_en": "All textbook back-exercises from SCERT Bihar Geography Unit 5 (*Transport, Communication & Trade*) and Unit 6 (*Map Studies*) are solved right here!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT भूगोल इकाई 5 व 6 अभ्यास — वस्तुनिष्ठ मास्टर कुंजी",
      "title_en": "SCERT Geography Units 5 & 6 Exercises — Objective Master Key",
      "headers_hi": [
        "इकाई",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Unit",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "इकाई 5",
            "स्वतंत्रता प्राप्ति के समय देश में सड़कों की कुल लंबाई कितनी थी?",
            "लगभग 3.88 लाख किमी"
          ],
          "cells_en": [
            "Unit 5",
            "Total road length in India at Independence (1947)?",
            "Approx. 3.88 lakh km"
          ]
        },
        {
          "cells_hi": [
            "इकाई 5",
            "पक्की सड़कों की लंबाई की दृष्टि से प्रथम स्थान पर कौन-सा राज्य है?",
            "महाराष्ट्र"
          ],
          "cells_en": [
            "Unit 5",
            "Which state ranks first in surfaced road length?",
            "Maharashtra"
          ]
        },
        {
          "cells_hi": [
            "इकाई 5",
            "भारत का कौन-सा शहर ग्रैंड ट्रंक रोड (NH-2) पर स्थित नहीं है?",
            "लखनऊ (इलाहाबाद, वाराणसी, सासाराम स्थित हैं)"
          ],
          "cells_en": [
            "Unit 5",
            "Which city is NOT on GT Road (NH-2)?",
            "Lucknow (Allahabad, Varanasi, Sasaram lie on it)"
          ]
        },
        {
          "cells_hi": [
            "इकाई 5",
            "भारत में सबसे पहले रेलगाड़ी किन स्टेशनों के बीच चली?",
            "मुंबई से ठाणे (16 अप्रैल 1853, 34 किमी)"
          ],
          "cells_en": [
            "Unit 5",
            "Between which stations did India’s first train run?",
            "Mumbai to Thane (16 April 1853, 34 km)"
          ]
        },
        {
          "cells_hi": [
            "इकाई 5",
            "राष्ट्रीय जलमार्ग-1 है —",
            "इलाहाबाद (प्रयागराज) से हल्दिया (गंगा नदी)"
          ],
          "cells_en": [
            "Unit 5",
            "National Waterway-1 runs between —",
            "Allahabad (Prayagraj) and Haldia (Ganga)"
          ]
        },
        {
          "cells_hi": [
            "इकाई 5",
            "भारत को कुल कितने डाक क्षेत्रों में बाँटा गया है?",
            "8 डाक क्षेत्र"
          ],
          "cells_en": [
            "Unit 5",
            "Into how many postal zones is India divided?",
            "8 postal zones"
          ]
        },
        {
          "cells_hi": [
            "इकाई 6",
            "हैश्यूर विधि का विकास किसने किया था?",
            "लेहमान (ऑस्ट्रियाई सैन्य अधिकारी)"
          ],
          "cells_en": [
            "Unit 6",
            "Who developed the Hachure method?",
            "Lehmann (Austrian military officer)"
          ]
        },
        {
          "cells_hi": [
            "इकाई 6",
            "स्तर रंजन विधि में नीले रंग से किस भाग को दिखाया जाता है?",
            "जल (समुद्र, नदी, झील)"
          ],
          "cells_en": [
            "Unit 6",
            "What does Blue depict in layer tinting?",
            "Water bodies (seas, rivers, lakes)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT इकाई 5 व 6 — लघु उत्तरीय प्रश्नोत्तर\n1. **स्वर्णिम चतुर्भुज राजमार्ग क्या है?**\n   भारत के चार प्रमुख महानगरों — दिल्ली, मुंबई, चेन्नई और कोलकाता — को आपस में जोड़ने वाला 6-लेन वाला आधुनिक सुपर हाईवे (NHAI द्वारा निर्मित), जो बिहार के कैमूर-रोहतास-गया से भी गुज़रता है।\n2. **बिहार में जल परिवहन का क्या महत्व है?**\n   बिहार में गंगा, गंडक व घाघरा जैसी सदानीरा नदियाँ हैं। गंगा नदी पर **राष्ट्रीय जलमार्ग-1 (प्रयागराज–हल्दिया)** होने से पटना (गायघाट) के माध्यम से भारी माल (खाद्यान्न, पत्थर, कोयला) सस्ते व प्रदूषण-रहित तरीके से ढोया जा सकता है।\n3. **समोच्च रेखा से आप क्या समझते हैं?**\n   मानचित्र पर समुद्र तल से समान ऊँचाई वाले बिंदुओं को मिलाने वाली काल्पनिक रेखा को **समोच्च रेखा (Contour Line)** कहते हैं। यह उच्चावच निरूपण की सबसे वैज्ञानिक विधि है।\n4. **तल चिह्न (Bench Mark) एवं स्थानिक ऊँचाई में क्या अंतर है?**\n   वास्तविक सर्वेक्षण द्वारा भवन, पुल या रेलवे स्टेशन पर अंकित ऊँचाई को **तल चिह्न (BM)** कहते हैं, जबकि तल चिह्न के आधार पर किसी अन्य विशेष बिंदु की मानचित्र पर दिखाई गई ऊँचाई (`•240`) को **स्थानिक ऊँचाई** कहते हैं।",
    "concept_md_en": "### SCERT Units 5 & 6 — Short Answers\n1. **What is the Golden Quadrilateral?**\n   A 6-lane superhighway built by NHAI connecting India’s four metros — Delhi, Mumbai, Chennai, and Kolkata — passing through southern Bihar.\n2. **Importance of water transport in Bihar:**\n   Perennial rivers like Ganga carry **National Waterway-1 (Prayagraj–Haldia)** via Patna (Gaighat), enabling low-cost, eco-friendly bulk freight transport.\n3. **What is a Contour Line?**\n   An imaginary line joining points of equal height above mean sea level — the most accurate method of relief representation.\n4. **Bench Mark vs Spot Height:**\n   **Bench Mark (BM)** is surveyed elevation engraved on permanent structures (stations/bridges); **Spot Height** is point elevation plotted on a map as a dot and number.",
    "exam_tip_hi": "SCERT इकाई 6 के मात्र 6 वस्तुनिष्ठ प्रश्न हैं और उनमें से **2 प्रश्न लगभग हर साल** बोर्ड पेपर में आते हैं — लेहमान (हैश्यूर), समोच्च रेखा, तल चिह्न और नीला रंग कंठस्थ रखें!",
    "exam_tip_en": "SCERT Unit 6 has only a handful of core facts, yet **2 questions repeat almost every year** — master Lehmann (Hachures), Contours, Bench Mark, and Blue = Water!",
    "glossary_terms": [
      {
        "term_hi": "फाल्टा विशेष आर्थिक क्षेत्र",
        "term_en": "Falta Special Economic Zone",
        "pronunciation_hi": "फाल्-टा वि-शेष आर-थिक क्षे-त्र",
        "definition_hi": "पश्चिम बंगाल में स्थित प्रमुख निर्यात संवर्द्धन एवं विशेष आर्थिक क्षेत्र (SEZ)।",
        "definition_en": "Major Special Economic Zone (SEZ) for export promotion located in West Bengal."
      }
    ],
    "quick_check": {
      "q_hi": "जब मानचित्र पर समोच्च रेखाएँ एक-दूसरे के बहुत पास-पास खींची हों, तो वे किस प्रकार की ढाल दर्शाती हैं?",
      "q_en": "When contour lines are drawn very close together on a map, what type of slope do they show?",
      "answer_hi": "खड़ी (तीव्र) ढाल (Steep Slope)।",
      "answer_en": "A steep slope."
    }
  },
  {
    "id": "sst9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Previous Years’ Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "हाजीपुर रेलवे मुख्यालय, राष्ट्रीय जलमार्ग-1, फाल्टा SEZ, 8 डाक क्षेत्र और समोच्च रेखाएँ — ये प्रश्न बिहार बोर्ड भूगोल में बोनस अंकों की तरह हर साल आते हैं!",
    "analogy_en": "Hajipur Railway HQ, NW-1, Falta SEZ, 8 Postal Zones, and Contour Lines appear like guaranteed bonus marks in BSEB Geography every year!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 भूगोल PYQ मास्टर बैंक (2018–2025) — परिवहन व मानचित्र",
      "title_en": "BSEB Class 10 Geography PYQ Master Bank (2018–2025) — Transport & Maps",
      "headers_hi": [
        "बोर्ड वर्ष",
        "अंक",
        "विगत वर्षों में पूछा गया वास्तविक प्रश्न",
        "परीक्षक मॉडल उत्तर"
      ],
      "headers_en": [
        "Board Year",
        "Marks",
        "Actual BSEB Question",
        "Examiner Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2023, 2025",
            "1M OMR",
            "पूर्व मध्य रेलवे का मुख्यालय कहाँ स्थित है?",
            "हाजीपुर (बिहार)"
          ],
          "cells_en": [
            "2018, 2020, 2023, 2025",
            "1M OMR",
            "Where is East Central Railway HQ located?",
            "Hajipur (Bihar)"
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024",
            "1M OMR",
            "भारत में कितने डाक क्षेत्र हैं?",
            "8 डाक क्षेत्र"
          ],
          "cells_en": [
            "2019, 2021, 2024",
            "1M OMR",
            "How many postal zones exist in India?",
            "8 postal zones"
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024",
            "1M OMR",
            "फाल्टा विशेष आर्थिक क्षेत्र कहाँ स्थित है?",
            "पश्चिम बंगाल में"
          ],
          "cells_en": [
            "2018, 2022, 2024",
            "1M OMR",
            "Where is Falta Special Economic Zone located?",
            "West Bengal"
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "1M OMR",
            "उच्चावच प्रदर्शन के लिए हैश्यूर विधि का विकास किसने किया?",
            "लेहमान ने (ऑस्ट्रिया)"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "1M OMR",
            "Who developed the Hachure method for relief?",
            "Lehmann (Austria)"
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2024",
            "2M लघु",
            "समोच्च रेखा क्या है? खड़ी व मंद ढाल कैसे पहचानेंगे?",
            "समान ऊँचाई मिलाने वाली रेखा; पास-पास = खड़ी ढाल, दूर-दूर = मंद ढाल।"
          ],
          "cells_en": [
            "2020, 2023, 2024",
            "2M Short",
            "What is a contour line? Identify steep vs gentle slope.",
            "Equal-height line; close = steep slope, wide = gentle slope."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "4M/5M दीर्घ",
            "भारतीय अर्थव्यवस्था में परिवहन के महत्व एवं प्रमुख साधनों का वर्णन करें।",
            "4 शीर्षक: (1) सड़क व स्वर्णिम चतुर्भुज, (2) रेल व हाजीपुर ECR, (3) NW-1 जलमार्ग व पत्तन, (4) आर्थिक महत्व।"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "4M/5M Long",
            "Describe transport modes & importance in India’s economy.",
            "4 headings: Roads/GQ, Railways/ECR, NW-1/Ports, Economic importance."
          ]
        }
      ]
    },
    "concept_md_hi": "### अतिरिक्त हाई-यील्ड 2-अंकीय PYQ उत्तर\n- **रेल परिवहन की तुलना में सड़क परिवहन के दो लाभ (BSEB 2021, 2023):** (1) सड़कों की निर्माण लागत कम होती है और पहाड़ी-ऊबड़खाबड़ क्षेत्रों में भी आसानी से बन जाती हैं, (2) सड़कें घर-घर (Door-to-Door) सेवा देती हैं और कृषि उपज को सीधे मंडी तक पहुँचाती हैं।\n- **पर्वतीय छायाकरण विधि क्या है? (BSEB 2020, 2024):** उच्चावच दर्शाने की ऐसी विधि जिसमें मानचित्र पर **उत्तर-पश्चिम दिशा** से प्रकाश पड़ने की कल्पना कर अंधेरे वाले ढालों को गहरी आभा से छायांकित किया जाता है।",
    "concept_md_en": "### Extra High-Yield 2-Mark PYQ Answers\n- **Two Advantages of Roadways over Railways (BSEB 2021, 2023):** (1) Lower construction cost even across hills and uneven terrain, (2) Door-to-door service carrying farm produce straight to markets.\n- **What is Hill Shading? (BSEB 2020, 2024):** Relief shading assuming light falls from the **North-West**, darkening shadowed South-East slopes.",
    "exam_tip_hi": "यदि मानचित्र अध्ययन का 2-अंक या 4-अंक प्रश्न आए तो **पेंसिल से 3 संकेंद्रित वृत्त (100m, 200m, 300m) बनाकर शंक्वाकार पहाड़ी** का छोटा चित्र ज़रूर बना दें — परीक्षक पूरा अंक देते हैं!",
    "exam_tip_en": "Sketching 3 concentric circles (`100m, 200m, 300m`) for a conical hill in any contour-line answer immediately earns full marks from BSEB examiners!",
    "glossary_terms": [
      {
        "term_hi": "पर्वतीय छायाकरण विधि",
        "term_en": "Hill Shading Method",
        "pronunciation_hi": "पर-व-ती-य छा-या-क-रण वि-धि",
        "definition_hi": "उत्तर-पश्चिम दिशा से प्रकाश मानकर ढालों पर छाया डालकर उच्चावच दर्शाने की मानचित्र कला विधि।",
        "definition_en": "Cartographic technique depicting relief by shading slopes assuming illumination from the North-West."
      }
    ],
    "quick_check": {
      "q_hi": "देश का सबसे बड़ा प्राकृतिक बंदरगाह और सबसे गहरा बंदरगाह कौन-से हैं?",
      "q_en": "Which are India’s largest natural port and deepest landlocked port?",
      "answer_hi": "सबसे बड़ा प्राकृतिक बंदरगाह = मुंबई तथा सबसे गहरा बंदरगाह = विशाखापत्तनम (आंध्र प्रदेश)।",
      "answer_en": "Largest natural port = Mumbai; deepest port = Visakhapatnam (Andhra Pradesh)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "16 Apr 1853",
      "fact_hi": "भारत की पहली रेलगाड़ी मुंबई से ठाणे (34 किमी) चली; पूर्व मध्य रेलवे मुख्यालय = हाजीपुर (बिहार)।",
      "fact_en": "India’s first train ran Mumbai to Thane (34 km); East Central Railway HQ = Hajipur (Bihar)."
    },
    {
      "tag": "स्वर्णिम चतुर्भुज",
      "fact_hi": "दिल्ली–मुंबई–चेन्नई–कोलकाता को जोड़ने वाला 6-लेन महामार्ग; जी.टी. रोड = शेरशाह सूरी (सासाराम)।",
      "fact_en": "6-lane highway linking Delhi–Mumbai–Chennai–Kolkata; GT Road = Sher Shah Suri."
    },
    {
      "tag": "NW-1 गंगा",
      "fact_hi": "राष्ट्रीय जलमार्ग-1 = प्रयागराज से हल्दिया (1,620 किमी, पटना होकर); NW-2 = ब्रह्मपुत्र (सदिया–धुबरी)।",
      "fact_en": "NW-1 = Prayagraj to Haldia (1,620 km via Patna); NW-2 = Brahmaputra."
    },
    {
      "tag": "1953 / 8 डाक",
      "fact_hi": "वायु परिवहन राष्ट्रीयकरण = 1953; भारत में 8 डाक क्षेत्र; फाल्टा SEZ = पश्चिम बंगाल।",
      "fact_en": "Airways nationalised = 1953; 8 Postal Zones; Falta SEZ = West Bengal."
    },
    {
      "tag": "लेहमान हैश्यूर",
      "fact_hi": "ऑस्ट्रियाई अधिकारी लेहमान ने उच्चावच प्रदर्शन की हैश्यूर विधि विकसित की।",
      "fact_en": "Austrian officer Lehmann developed the Hachure method of relief mapping."
    },
    {
      "tag": "समोच्च व रंग",
      "fact_hi": "समोच्च रेखाएँ पास = खड़ी ढाल, दूर = मंद ढाल; रंग: नीला = जल, हरा = मैदान, पीला = पठार, भूरा = पर्वत।",
      "fact_en": "Close contours = steep slope, wide = gentle; Blue = water, Green = plains, Brown = mountains."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "पूर्व मध्य रेलवे का मुख्यालय पटना या समस्तीपुर लिख देना।",
      "mistake_en": "Writing Patna or Samastipur as East Central Railway headquarters.",
      "fix_hi": "पूर्व मध्य रेलवे (ECR) का मुख्यालय बिहार के \"हाजीपुर\" (वैशाली जिला) में है!",
      "fix_en": "East Central Railway HQ is strictly in \"Hajipur\" (Vaishali district, Bihar)!"
    },
    {
      "mistake_hi": "समोच्च रेखाएँ पास-पास होने को मंद ढाल और दूर होने को खड़ी ढाल समझ लेना।",
      "mistake_en": "Mixing up close contours with gentle slope and wide contours with steep slope.",
      "fix_hi": "याद रखें: कम दूरी में ऊँचाई तेज़ी से बढ़े (रेखाएँ पास-पास) = खड़ी/तीव्र ढाल; दूर-दूर = मंद ढाल!",
      "fix_en": "Rapid elevation change over short distance (close contours) = Steep slope; wide spacing = Gentle slope!"
    },
    {
      "mistake_hi": "एन्नौर बंदरगाह को ओडिशा या गुजरात में लिख देना।",
      "mistake_en": "Placing Ennore Port in Odisha or Gujarat.",
      "fix_hi": "एन्नौर पत्तन = तमिलनाडु; पारादीप = ओडिशा; कांडला = गुजरात।",
      "fix_en": "Ennore Port = Tamil Nadu; Paradip = Odisha; Kandla = Gujarat."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "स्वर्णिम चतुर्भुज, जी.टी. रोड एवं पूर्व मध्य रेलवे (हाजीपुर)",
      "topic_en": "Golden Quadrilateral, GT Road & ECR (Hajipur)",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "राष्ट्रीय जलमार्ग-1 (गंगा), प्रमुख बंदरगाह, 8 डाक क्षेत्र व फाल्टा SEZ",
      "topic_en": "NW-1 (Ganga), Ports, 8 Postal Zones & Falta SEZ",
      "years": [
        "2019",
        "2021",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "समोच्च रेखाएँ (खड़ी-मंद ढाल) एवं हैश्यूर विधि (लेहमान)",
      "topic_en": "Contour Lines (Slopes) & Hachure Method (Lehmann)",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मानचित्र रंग विधि, तल चिह्न (BM) एवं स्थानिक ऊँचाई",
      "topic_en": "Map Colours, Bench Mark & Spot Height",
      "years": [
        "2020",
        "2022",
        "2023"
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
  'bseb-10-sst-ch9',
  3,
  'विद्यार्थी भारत व बिहार के सड़क, रेल, जल व वायु परिवहन के मुख्य तथ्य याद करेंगे, प्रमुख बंदरगाह व व्यापार संतुलन समझेंगे तथा समोच्च रेखाओं, हैश्यूर व मानचित्र रंग विधि को प्रयोगपूर्वक पढ़ सकेंगे।',
  'Students will master India & Bihar’s road, rail, water & air transport networks, major ports & trade balance, and read contour lines, hachures, and standard map colours accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सड़क व रेल परिवहन — स्वर्णिम चतुर्भुज, जी.टी. रोड व हाजीपुर ECR",
    "phase_en": "Roadways & Railways — Golden Quadrilateral, GT Road & ECR",
    "teacher_action_hi": "बोर्ड पर भारत का चतुर्भुज (दिल्ली–मुंबई–चेन्नई–कोलकाता) बनाकर सासाराम (जी.टी. रोड) और हाजीपुर (पूर्व मध्य रेलवे) चिह्नित करें।",
    "teacher_action_en": "Sketch the Delhi–Mumbai–Chennai–Kolkata quadrilateral on the board and mark Sasaram (GT Road) and Hajipur (ECR).",
    "student_check_hi": "पूछें: भारत में पहली रेल कब व कहाँ चली तथा पूर्व मध्य रेलवे का मुख्यालय कहाँ है?",
    "student_check_en": "Ask: When & where did India’s first train run, and where is ECR HQ?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "राष्ट्रीय जलमार्ग-1 (गंगा), बंदरगाह, 8 डाक क्षेत्र व व्यापार",
    "phase_en": "NW-1 (Ganga), Major Ports, 8 Postal Zones & Trade",
    "teacher_action_hi": "प्रयागराज → पटना → हल्दिया (NW-1) व पूर्वी-पश्चिमी तट के बंदरगाहों (कांडला, मुंबई, विशाखापत्तनम, एन्नौर, पारादीप) का मानचित्र अभ्यास कराएँ।",
    "teacher_action_en": "Trace Prayagraj → Patna → Haldia (NW-1) and practice locating Kandla, Mumbai, Visakhapatnam, Ennore, and Paradip.",
    "student_check_hi": "पूछें: भारत में कितने डाक क्षेत्र हैं और फाल्टा SEZ किस राज्य में है?",
    "student_check_en": "Ask: How many postal zones exist in India, and which state hosts Falta SEZ?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मानचित्र अध्ययन — समोच्च रेखाएँ, हैश्यूर (लेहमान) व रंग विधि",
    "phase_en": "Map Studies — Contours, Hachures (Lehmann) & Map Colours",
    "teacher_action_hi": "एक कागज़ की शंकु टोपी या मुट्ठी से समोच्च वृत्त समझाएँ; पास-पास = खड़ी ढाल व दूर-दूर = मंद ढाल तथा नीला-हरा-पीला-भूरा रंग चार्ट लिखवाएँ।",
    "teacher_action_en": "Use a paper cone to demonstrate contour rings, contrast close vs wide spacing, and review the Blue-Green-Yellow-Brown code.",
    "student_check_hi": "छात्रों से बोर्ड पर शंक्वाकार पहाड़ी की 3 समोच्च रेखाएँ (100m, 200m, 300m) बनवाएँ।",
    "student_check_en": "Invite a student to sketch 3 concentric contour rings (100m, 200m, 300m) for a conical hill."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "परिवहन व संचार के अचूक बिंदु",
    "heading_en": "Transport & Communication Keys",
    "points_hi": [
      "स्वर्णिम चतुर्भुज = 6-लेन (दिल्ली–मुंबई–चेन्नई–कोलकाता) | जी.टी. रोड = शेरशाह सूरी",
      "प्रथम रेल = 16 अप्रैल 1853 (मुंबई–ठाणे, 34 किमी) | पूर्व मध्य रेलवे = हाजीपुर (बिहार)",
      "NW-1 = प्रयागराज से हल्दिया (गंगा, पटना) | वायु राष्ट्रीयकरण = 1953 | डाक क्षेत्र = 8 | फाल्टा SEZ = प. बंगाल"
    ],
    "points_en": [
      "Golden Quadrilateral = 6-lane (4 metros) | GT Road = Sher Shah Suri",
      "First train = 16 Apr 1853 (Mumbai–Thane) | ECR HQ = Hajipur (Bihar)",
      "NW-1 = Prayagraj–Haldia (Ganga) | Air nationalised = 1953 | 8 Postal Zones | Falta SEZ = WB"
    ]
  },
  {
    "heading_hi": "मानचित्र अध्ययन (उच्चावच निरूपण)",
    "heading_en": "Map Studies (Relief Representation)",
    "points_hi": [
      "समोच्च रेखाएँ = समान ऊँचाई की रेखाएँ (पास = खड़ी ढाल, दूर = मंद ढाल)",
      "हैश्यूर विधि = लेहमान (ऑस्ट्रिया) | पर्वतीय छायाकरण = उत्तर-पश्चिम से प्रकाश",
      "मानचित्र रंग: नीला = जल | हरा = मैदान | पीला = पठार | भूरा = पर्वत | सफेद = बर्फ"
    ],
    "points_en": [
      "Contours = equal-height lines (close = steep slope, wide = gentle slope)",
      "Hachures = Lehmann (Austria) | Hill shading = North-West light source",
      "Colours: Blue = Water | Green = Plains | Yellow = Plateau | Brown = Mountains | White = Snow"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मुट्ठी से समोच्च रेखा प्रयोग",
    "title_en": "Fist-to-Contour Hands-On Demo",
    "materials_hi": "छात्र की बंद मुट्ठी व चॉक/पेन",
    "materials_en": "Student’s closed fist and chalk/pen",
    "steps_hi": "मुट्ठी को पहाड़ी मानकर अलग-अलग ऊँचाई पर गोल रेखाएँ कल्पित कराएँ और ऊपर से देखने पर शंक्वाकार पहाड़ी के समोच्च वृत्त कॉपी में बनवाएँ।",
    "steps_en": "Treat a closed fist as a hill, imagine level rings around it, and draw its top-down contour map in notebooks."
  },
  {
    "title_hi": "बंदरगाह तट खेल (पूर्व बनाम पश्चिम)",
    "title_en": "East Coast vs West Coast Port Drill",
    "materials_hi": "ब्लैकबोर्ड पर भारत के दक्षिणी तट का रेखांकन",
    "materials_en": "Blackboard sketch of peninsular India’s coastline",
    "steps_hi": "छात्र कांडला, मुंबई, कोच्चि को पश्चिम तट पर तथा हल्दिया, पारादीप, विशाखापत्तनम, एन्नौर को पूर्व तट पर अंकित करें।",
    "steps_en": "Students place Kandla, Mumbai, Kochi on the West Coast and Haldia, Paradip, Visakhapatnam, Ennore on the East Coast."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मानचित्र के 5 मानक रंगों व उनके अर्थ तथा भारत के 4 प्रमुख बंदरगाहों के नाम व राज्य लिखें।",
    "task_en": "List the 5 standard map colours with meanings and 4 major Indian ports with states."
  },
  {
    "level": "BOARD",
    "task_hi": "समोच्च रेखा क्या है? कॉपी में खड़ी ढाल, मंद ढाल व शंक्वाकार पहाड़ी का समोच्च चित्र बनाएँ।",
    "task_en": "Define contour lines and draw neat contour sketches for steep slope, gentle slope, and conical hill."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार के आर्थिक विकास में सड़क (NH-2/31), पूर्व मध्य रेलवे (हाजीपुर) व गंगा जलमार्ग (NW-1) की भूमिका पर 150 शब्द लिखें।",
    "task_en": "Write 150 words on how highways, East Central Railway (Hajipur), and NW-1 (Ganga) power Bihar’s economy."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "विद्यार्थी मानचित्र में पीले रंग को मैदान और हरे रंग को जंगल/पहाड़ लिख देते हैं।",
    "misconception_en": "Students confuse Yellow with plains and Green with mountains.",
    "correction_hi": "मानक स्तर-रंजन नियम याद कराएँ: हरा = मैदानी भाग, पीला = पठारी भाग, भूरा = पर्वतीय भाग, नीला = जल।",
    "correction_en": "Reinforce standard layer tinting: Green = Plains, Yellow = Plateaus, Brown = Mountains, Blue = Water."
  },
  {
    "misconception_hi": "छात्र राष्ट्रीय जलमार्ग-1 को ब्रह्मपुत्र नदी या मुंबई-कोच्चि मान लेते हैं।",
    "misconception_en": "Students mistake NW-1 for the Brahmaputra or a coastal route.",
    "correction_hi": "NW-1 = गंगा नदी (प्रयागराज से हल्दिया, बिहार/पटना से गुज़रता हुआ); NW-2 = ब्रह्मपुत्र नदी (असम)।",
    "correction_en": "NW-1 = River Ganga (Prayagraj to Haldia via Patna); NW-2 = Brahmaputra (Assam)."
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
    '10000014-0009-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch9', 'NW-1 & ECR Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'राष्ट्रीय जलमार्ग-1 (NW-1) और पूर्व मध्य रेलवे (ECR) का बिहार से क्या संबंध है?',
    'How are National Waterway-1 (NW-1) and East Central Railway (ECR) connected to Bihar?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "राष्ट्रीय जलमार्ग-1 (NW-1) कहाँ से कहाँ तक है और पूर्व मध्य रेलवे का मुख्यालय कहाँ है?",
  "front_en": "Between which cities does NW-1 run and where is East Central Railway headquartered?",
  "back_hi": "NW-1 गंगा नदी पर प्रयागराज (इलाहाबाद) से हल्दिया (1,620 किमी) तक पटना होकर जाता है। पूर्व मध्य रेलवे (ECR) का मुख्यालय बिहार के हाजीपुर में है।",
  "back_en": "NW-1 runs 1,620 km along the Ganga from Prayagraj to Haldia via Patna. East Central Railway (ECR) is headquartered at Hajipur, Bihar.",
  "pronunciation_hi": "हा-जी-पुर ए-वं प्र-या-ग-राज हल्-दि-या",
  "mnemonic_hi": "हाजीपुर = पूर्व मध्य रेल | गंगा NW-1 = प्रयागराज से हल्दिया (पटना होकर)!",
  "mnemonic_en": "Hajipur = ECR HQ | Ganga NW-1 = Prayagraj to Haldia (via Patna)!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Map Colours Card', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'मानचित्र की स्तर रंजन (रंग) विधि में नीला, हरा, पीला, भूरा और सफेद रंग क्या दर्शाते हैं?',
    'What do Blue, Green, Yellow, Brown, and White represent in layer tinting on maps?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मानचित्र में नीला, हरा, पीला, भूरा और सफेद रंग किन भू-आकृतियों को दर्शाते हैं?",
  "front_en": "Which landforms are shown by Blue, Green, Yellow, Brown, and White on physical maps?",
  "back_hi": "नीला = जल (नदी/सागर) · हरा = मैदान · पीला = पठार · भूरा/बादामी = पर्वत · सफेद = बर्फ से ढके शिखर।",
  "back_en": "Blue = Water bodies · Green = Plains · Yellow = Plateaus · Brown = Mountains · White = Snow-covered peaks.",
  "pronunciation_hi": "स्-तर रं-जन वि-धि",
  "mnemonic_hi": "नी-ह-पी-भू-स = नीला (जल), हरा (मैदान), पीला (पठार), भूरा (पर्वत), सफेद (बर्फ)!",
  "mnemonic_en": "Blue Water, Green Plains, Yellow Plateau, Brown Mountains, White Snow!"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Transport & Map Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'परिवहन, बंदरगाह और मानचित्र विधियों का सही मिलान करें:',
    'Match transport hubs, ports, and relief mapping methods accurately:',
    NULL, NULL,
    'हाजीपुर रेलवे मुख्यालय है, लेहमान हैश्यूर के जनक हैं, एन्नौर तमिलनाडु में और फाल्टा पश्चिम बंगाल में है।', 'Link Hajipur to ECR, Lehmann to Hachures, Ennore to Tamil Nadu, and Falta SEZ to West Bengal.',
    'हाजीपुर = पूर्व मध्य रेलवे मुख्यालय, लेहमान = हैश्यूर विधि, एन्नौर पत्तन = तमिलनाडु, फाल्टा SEZ = पश्चिम बंगाल।', 'Hajipur = ECR HQ, Lehmann = Hachure method, Ennore Port = Tamil Nadu, Falta SEZ = West Bengal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "स्थान / व्यक्ति को सही तथ्य से मिलाएँ",
  "instruction_en": "Match each place or person with its exact geographical fact",
  "pairs": [
    {
      "id": "t1",
      "left_hi": "हाजीपुर (बिहार)",
      "left_en": "Hajipur (Bihar)",
      "right_hi": "पूर्व मध्य रेलवे का मुख्यालय",
      "right_en": "Headquarters of East Central Railway"
    },
    {
      "id": "t2",
      "left_hi": "लेहमान (ऑस्ट्रिया)",
      "left_en": "Lehmann (Austria)",
      "right_hi": "हैश्यूर विधि का विकास",
      "right_en": "Developer of Hachure method"
    },
    {
      "id": "t3",
      "left_hi": "एन्नौर बंदरगाह",
      "left_en": "Ennore Port",
      "right_hi": "तमिलनाडु राज्य में स्थित",
      "right_en": "Located in Tamil Nadu"
    },
    {
      "id": "t4",
      "left_hi": "फाल्टा SEZ",
      "left_en": "Falta SEZ",
      "right_hi": "पश्चिम बंगाल विशेष आर्थिक क्षेत्र",
      "right_en": "Special Economic Zone in West Bengal"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch9', 'First Train Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2022',
    'भारत की प्रथम रेलगाड़ी से संबंधित सटीक वाक्य क्रम में जोड़ें:',
    'Order the tokens to form the exact statement on India’s first train:',
    NULL, NULL,
    'भारत में पहली रेलगाड़ी 1853 में मुंबई से ठाणे के बीच चली थी।', 'India’s first train ran between Mumbai and Thane in 1853.',
    'भारत में पहली रेलगाड़ी 1853 में मुंबई से ठाणे चली।', 'India’s first train ran from Mumbai to Thane in 1853.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भारत की प्रथम रेलगाड़ी का शुद्ध वाक्य क्रम में बनाएँ",
  "prompt_en": "Assemble the exact sentence on India’s first train",
  "grammar_formula": "देश + वर्ष + घटना + मार्ग",
  "tokens": [
    "भारत में",
    "पहली रेलगाड़ी",
    "1853 ई. में",
    "मुंबई से ठाणे",
    "चली"
  ],
  "distractors": [
    "1953 ई. में",
    "दिल्ली से आगरा",
    "कोलकाता से पटना"
  ],
  "correct_sentence": "भारत में पहली रेलगाड़ी 1853 ई. में मुंबई से ठाणे चली",
  "pronunciation_hi": "भा-रत में प-ह-ली रेल-गा-ड़ी अ-ठा-रह सौ तिर-पन ईस-वी में मुं-ब-ई से ठा-णे च-ली"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Contour Steep Builder', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2023',
    'मानचित्र पर समोच्च रेखाओं के पास-पास होने का अर्थ बताने वाला सही वाक्य बनाएँ:',
    'Arrange the tokens to explain what closely spaced contour lines indicate:',
    NULL, NULL,
    'जब समोच्च रेखाएँ पास-पास हों तो वह तीव्र या खड़ी ढाल दिखाती हैं।', 'Closely spaced contour lines indicate a steep slope.',
    'समोच्च रेखाएँ पास-पास होने पर खड़ी ढाल दर्शाती हैं।', 'Closely spaced contour lines represent a steep slope.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समोच्च रेखाओं के नियम का सही वाक्य क्रम में सजाएँ",
  "prompt_en": "Order the tokens to state the contour spacing rule accurately",
  "grammar_formula": "रेखाएँ + स्थिति + भू-आकृति + क्रिया",
  "tokens": [
    "समोच्च रेखाएँ",
    "पास-पास होने पर",
    "खड़ी ढाल",
    "दर्शाती हैं"
  ],
  "distractors": [
    "दूर-दूर होने पर",
    "समतल मैदान",
    "नीला रंग"
  ],
  "correct_sentence": "समोच्च रेखाएँ पास-पास होने पर खड़ी ढाल दर्शाती हैं",
  "pronunciation_hi": "स-मोच्-च रे-खा-एँ पास-पास हो-ने पर ख-ड़ी ढाल दर-शा-ती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Contour Reading Lab', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'सड़क निर्माण इंजीनियर के रूप में दिए गए समोच्च मानचित्र को पढ़कर सबसे सुरक्षित और आसान ढाल (मंद ढाल) वाले क्षेत्र की पहचान करें:',
    'As a road survey engineer reading a contour map, identify the feature representing an easy, gentle slope:',
    NULL, NULL,
    'समोच्च रेखाएँ दूर-दूर हों तो ऊँचाई धीरे-धीरे बदलती है (मंद ढाल), और पास-पास हों तो सीधी खड़ी चट्टान होती है।', 'Widely spaced contours mean gradual height change (gentle slope); tightly packed contours mean steep cliffs.',
    'मानचित्र पर समोच्च रेखाओं के बीच अधिक दूरी (दूर-दूर खींची रेखाएँ) मंद ढाल को दर्शाती है, जहाँ सड़क या रेल लाइन बनाना सबसे सुरक्षित और कम खर्चीला होता है।', 'Widely spaced contour lines indicate a gentle slope, ideal for safe and economical road or rail alignment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "भू-सर्वेक्षण मानचित्र प्रयोगशाला — समोच्च रेखा पठन",
  "scene_title_en": "Topographic Survey Lab — Reading Contour Maps",
  "prompt_hi": "एक पहाड़ी क्षेत्र में नई ग्रामीण सड़क बनानी है। मानचित्र पर किस प्रकार की समोच्च रेखाएँ \"मंद ढाल\" (सड़क के लिए सबसे सुरक्षित क्षेत्र) की पहचान कराएँगी?",
  "prompt_en": "A new rural road must be aligned across hilly terrain. Which contour pattern on the topographic map identifies a gentle, road-friendly slope?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "समोच्च रेखा प्रतिरूप बनाम भू-आकृति",
    "title_en": "Contour Pattern vs Landform",
    "headers_hi": [
      "समोच्च रेखा पैटर्न",
      "भूमि की ढाल / आकृति"
    ],
    "headers_en": [
      "Contour Pattern",
      "Slope / Landform"
    ],
    "rows": [
      {
        "cells_hi": [
          "रेखाएँ बहुत पास-पास",
          "खड़ी / तीव्र ढाल (खतरनाक)"
        ],
        "cells_en": [
          "Tightly packed lines",
          "Steep slope (hazardous)"
        ]
      },
      {
        "cells_hi": [
          "रेखाएँ एक-दूसरे से दूर-दूर",
          "सड़क के लिए उपयुक्त ढाल?"
        ],
        "cells_en": [
          "Widely spaced lines",
          "Road-friendly slope?"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "एक-दूसरे से चिपकी हुई अत्यंत पास-पास समोच्च रेखाएँ",
      "label_en": "Tightly bunched contour lines almost touching each other"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "नीले रंग से छायांकित गहरा जलीय क्षेत्र",
      "label_en": "Deep blue shaded water body zone"
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "एक-दूसरे से अधिक दूरी (दूर-दूर) पर खींची समोच्च रेखाएँ",
      "label_en": "Widely spaced contour lines indicating a gentle slope"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "अंदर की ओर तेज़ी से घटती V-आकार की गहरी खाई रेखाएँ",
      "label_en": "Tightly nested V-shaped gorge contours"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch9', 'ECR Hajipur MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पूर्व मध्य रेलवे (East Central Railway) का मुख्यालय कहाँ स्थित है?',
    'Where is the headquarters of East Central Railway situated?',
    $json$[{"key":"A","text_hi":"हाजीपुर","text_en":"Hajipur"},{"key":"B","text_hi":"पटना","text_en":"Patna"},{"key":"C","text_hi":"समस्तीपुर","text_en":"Samastipur"},{"key":"D","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"}]$json$::jsonb, 'A',
    'यह शहर बिहार के वैशाली जिले में गंगा और गंडक नदियों के संगम के पास स्थित है।', 'This city lies in Vaishali district near the Ganga–Gandak confluence.',
    'पूर्व मध्य रेलवे (ECR) का मुख्यालय बिहार के हाजीपुर में स्थित है।', 'The headquarters of East Central Railway is located at Hajipur, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Postal Zones MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'SCERT बिहार भूगोल के अनुसार भारत को कुल कितने डाक क्षेत्रों (Postal Zones) में बाँटा गया है?',
    'Into how many Postal Zones is India divided according to SCERT Bihar Geography?',
    $json$[{"key":"A","text_hi":"7","text_en":"7"},{"key":"B","text_hi":"8","text_en":"8"},{"key":"C","text_hi":"5","text_en":"5"},{"key":"D","text_hi":"6","text_en":"6"}]$json$::jsonb, 'B',
    'भारत के 6-अंकीय पिनकोड का पहला अंक 1 से 8 तक भौगोलिक डाक क्षेत्रों को दर्शाता है।', 'The first digit of Indian PIN codes (1 through 8) represents these geographical postal zones.',
    'भारत को कुल 8 डाक क्षेत्रों में बाँटा गया है (बिहार क्षेत्र संख्या 8 में आता है — पिनकोड 8 से शुरू होता है!)।', 'India is divided into 8 geographic postal zones (Bihar falls in Zone 8 — PIN codes start with 8!).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Hachure Lehmann MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'मानचित्र पर उच्चावच प्रदर्शन के लिए "हैश्यूर विधि" का विकास किसने किया था?',
    'Who developed the "Hachure Method" for relief representation on maps?',
    $json$[{"key":"A","text_hi":"गुटेनबर्ग","text_en":"Gutenberg"},{"key":"B","text_hi":"जिम्मरमैन","text_en":"Zimmermann"},{"key":"C","text_hi":"लेहमान","text_en":"Lehmann"},{"key":"D","text_hi":"रिटर","text_en":"Ritter"}]$json$::jsonb, 'C',
    'वे ऑस्ट्रिया के एक प्रसिद्ध सैन्य अधिकारी थे जिन्होंने ढाल की दिशा में खंडित रेखाओं से उच्चावच दर्शाया।', 'He was an Austrian military officer who used fine broken slope lines to depict relief.',
    'ऑस्ट्रिया के सैन्य अधिकारी लेहमान (Lehmann) ने उच्चावच निरूपण की हैश्यूर विधि विकसित की थी।', 'Austrian military officer Lehmann developed the Hachure method of depicting relief.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Falta SEZ MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'प्रसिद्ध "फाल्टा विशेष आर्थिक क्षेत्र (Falta SEZ)" भारत के किस राज्य में स्थित है?',
    'In which Indian state is the famous "Falta Special Economic Zone (SEZ)" situated?',
    $json$[{"key":"A","text_hi":"बिहार","text_en":"Bihar"},{"key":"B","text_hi":"केरल","text_en":"Kerala"},{"key":"C","text_hi":"ओडिशा","text_en":"Odisha"},{"key":"D","text_hi":"पश्चिम बंगाल","text_en":"West Bengal"}]$json$::jsonb, 'D',
    'यह निर्यात केंद्र बिहार के पूर्वी पड़ोसी राज्य में हुगली नदी के पास स्थित है।', 'Located near the Hooghly River in Bihar’s eastern neighbouring state.',
    'फाल्टा विशेष आर्थिक क्षेत्र (SEZ) पश्चिम बंगाल राज्य में स्थित है।', 'Falta Special Economic Zone (SEZ) is located in West Bengal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch9', 'NW1 Route MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'गंगा नदी पर निर्मित भारत का "राष्ट्रीय जलमार्ग-1 (NW-1)" किन दो स्थानों के बीच फैला है?',
    'Between which two terminals does India’s "National Waterway-1 (NW-1)" run along the Ganga?',
    $json$[{"key":"A","text_hi":"प्रयागराज (इलाहाबाद) से हल्दिया","text_en":"Prayagraj (Allahabad) to Haldia"},{"key":"B","text_hi":"सदिया से धुबरी","text_en":"Sadiya to Dhubri"},{"key":"C","text_hi":"कोल्लम से कोट्टापुरम","text_en":"Kollam to Kottapuram"},{"key":"D","text_hi":"मुंबई से गोवा","text_en":"Mumbai to Goa"}]$json$::jsonb, 'A',
    'यह 1,620 किमी लंबा जलमार्ग उत्तर प्रदेश से बिहार (पटना) होते हुए पश्चिम बंगाल के बंदरगाह तक जाता है।', 'This 1,620 km Ganga route runs from Uttar Pradesh via Patna (Bihar) to West Bengal’s river port.',
    'राष्ट्रीय जलमार्ग-1 गंगा नदी पर प्रयागराज (इलाहाबाद) से हल्दिया (1,620 किमी) तक विस्तृत है (सदिया–धुबरी NW-2 है)।', 'NW-1 extends 1,620 km along the Ganga from Prayagraj to Haldia (Sadiya–Dhubri is NW-2).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Blue Map Colour MCQ', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'स्तर रंजन (रंग) विधि के अंतर्गत मानचित्र में "नीले रंग" से किस भौगोलिक भाग को दर्शाया जाता है?',
    'In layer tinting on maps, which geographical feature is represented by the colour "Blue"?',
    $json$[{"key":"A","text_hi":"पर्वत","text_en":"Mountains"},{"key":"B","text_hi":"जल","text_en":"Water bodies"},{"key":"C","text_hi":"पठार","text_en":"Plateaus"},{"key":"D","text_hi":"मैदान","text_en":"Plains"}]$json$::jsonb, 'B',
    'नदियों, झीलों और महासागरों के प्राकृतिक रंग को याद करें।', 'Think of the universal colour used for rivers, lakes, and oceans on every atlas.',
    'मानचित्र में नीला रंग जलीय भाग को, हरा मैदान को, पीला पठार को और भूरा पर्वतों को दर्शाता है।', 'Blue represents water bodies, Green plains, Yellow plateaus, and Brown mountains.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Ennore Port MCQ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'प्रसिद्ध "एन्नौर पत्तन (बंदरगाह)" भारत के किस राज्य में स्थित है?',
    'In which state of India is "Ennore Port" located?',
    $json$[{"key":"A","text_hi":"गुजरात","text_en":"Gujarat"},{"key":"B","text_hi":"गोवा","text_en":"Goa"},{"key":"C","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"D","text_hi":"कर्नाटक","text_en":"Karnataka"}]$json$::jsonb, 'C',
    'यह चेन्नई बंदरगाह का दबाव कम करने के लिए भारत के सुदूर दक्षिण-पूर्वी तटीय राज्य में बनाया गया।', 'Built to ease congestion at Chennai Port in India’s southeastern coastal state.',
    'एन्नौर (कामराजार) पत्तन तमिलनाडु राज्य में स्थित है।', 'Ennore (Kamarajar) Port is situated in Tamil Nadu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Surfaced Roads State MCQ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'पक्की सड़कों की लंबाई की दृष्टि से भारत में प्रथम स्थान पर कौन-सा राज्य है?',
    'Which state ranks first in India in terms of length of surfaced (pucca) roads?',
    $json$[{"key":"A","text_hi":"बिहार","text_en":"Bihar"},{"key":"B","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"C","text_hi":"केरल","text_en":"Kerala"},{"key":"D","text_hi":"महाराष्ट्र","text_en":"Maharashtra"}]$json$::jsonb, 'D',
    'यह पश्चिमी भारत का प्रमुख औद्योगिक राज्य है जिसकी राजधानी मुंबई है।', 'This leading western industrial state has Mumbai as its capital.',
    'SCERT बिहार पाठ्यपुस्तक के अनुसार पक्की सड़कों की लंबाई की दृष्टि से महाराष्ट्र प्रथम स्थान पर है।', 'According to SCERT Bihar Geography, Maharashtra ranks first in surfaced road length.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Contour Line 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2023',
    'समोच्च रेखा (Contour Line) से आप क्या समझते हैं? यह ढाल कैसे दर्शाती है?',
    'What do you understand by a Contour Line? How does it show slope?',
    NULL, NULL,
    'समुद्र तल से समान ऊँचाई वाली काल्पनिक रेखा की परिभाषा + पास-पास (खड़ी ढाल) व दूर-दूर (मंद ढाल) लिखें।', 'Define equal-height lines above sea level and contrast close (steep) vs wide (gentle) spacing.',
    NULL, NULL,
    'मानचित्र पर **समुद्र तल से समान ऊँचाई** वाले स्थानों को मिलाने वाली काल्पनिक रेखा को **समोच्च रेखा (Contour Line)** कहते हैं। यह उच्चावच निरूपण की सर्वश्रेष्ठ विधि है। जब समोच्च रेखाएँ **पास-पास** खींची होती हैं तो वे **खड़ी (तीव्र) ढाल** दर्शाती हैं, और जब **दूर-दूर** होती हैं तो **मंद ढाल** का बोध होता है।', 'An imaginary line on a map connecting points of **equal elevation above mean sea level** is called a **Contour Line** — the most accurate method of depicting relief. **Closely spaced** contours represent a **steep slope**, whereas **widely spaced** contours indicate a **gentle slope**.',
    $json$[{"cue_hi":"समुद्र तल से समान ऊँचाई मिलाने वाली रेखा","cue_en":"Joins points of equal height above sea level"},{"cue_hi":"पास-पास = खड़ी ढाल | दूर-दूर = मंद ढाल","cue_en":"Close = steep slope | Wide = gentle slope"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समुद्र तल से समान ऊँचाई मिलाने वाली रेखा की शुद्ध परिभाषा","criterion_en":"Defines line joining points of equal sea-level height"},{"step_no":2,"marks":1,"criterion_hi":"पास-पास (खड़ी ढाल) व दूर-दूर (मंद ढाल) का स्पष्ट अंतर","criterion_en":"Explains close (steep) vs wide (gentle) contour spacing"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000014-0009-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch9', 'Transport Economy 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'भारतीय अर्थव्यवस्था में परिवहन के साधनों (सड़क, रेल एवं जलमार्ग) के महत्व का बिहार के संदर्भ सहित वर्णन करें।',
    'Describe the importance of transport modes (roadways, railways, and waterways) in the Indian economy with special reference to Bihar.',
    NULL, NULL,
    '4 शीर्षक बनाएँ: (1) सड़क परिवहन व स्वर्णिम चतुर्भुज, (2) रेल व हाजीपुर ECR, (3) जलमार्ग NW-1 व बंदरगाह, (4) आर्थिक महत्व।', 'Use 4 headings: Roadways/GQ, Railways/ECR, Waterways NW-1/Ports, and Economic Importance.',
    NULL, NULL,
    '**1. सड़क परिवहन (घर-घर संपर्क):** सड़कें कृषि उपज (लीची, मखाना, अनाज) को खेतों से सीधे मंडी तक पहुँचाती हैं। **स्वर्णिम चतुर्भुज (6-लेन)** और शेरशाह सूरी का **जी.टी. रोड (NH-2/19)** बिहार के रोहतास-गया होते हुए देश के महानगरों को जोड़ते हैं।

**2. रेल परिवहन (जन-संपर्क की रीढ़):** 16 अप्रैल 1853 को मुंबई–ठाणे से शुरू हुई भारतीय रेल आज माल व यात्री ढुलाई का सबसे बड़ा माध्यम है। बिहार के **हाजीपुर** में स्थित **पूर्व मध्य रेलवे (ECR)** का मुख्यालय राज्य की व्यापारिक जीवनरेखा है।

**3. जल परिवहन व बंदरगाह (सबसे सस्ता साधन):** भारी व सस्ते माल की ढुलाई के लिए जलमार्ग सर्वश्रेष्ठ हैं। गंगा नदी पर **राष्ट्रीय जलमार्ग-1 (प्रयागराज से हल्दिया, 1,620 किमी)** पटना होकर गुज़रता है, जबकि मुंबई, कांडला, पारादीप व विशाखापत्तनम पत्तन विदेशी व्यापार सँभालते हैं।

**4. अर्थव्यवस्था में समग्र महत्व:** परिवहन कच्चे माल को कारखानों तक, तैयार माल को बाज़ारों तक पहुँचाता है, रोज़गार पैदा करता है, पर्यटन (बोधगया, नालंदा) को बढ़ाता है तथा बाढ़-आपदा में राहत पहुँचाकर राष्ट्रीय एकता सुदृढ़ करता है।', '**1. Roadways (Door-to-Door Lifeline):** Roads link farms directly to mandis. The 6-lane **Golden Quadrilateral** and Sher Shah Suri’s **GT Road (NH-2/19)** connect southern Bihar directly to India’s metros.

**2. Railways (Backbone of Bulk Mobility):** Starting on 16 April 1853 (Mumbai–Thane), railways haul massive passenger and freight loads. **East Central Railway (ECR)** headquartered at **Hajipur** anchors Bihar’s rail economy.

**3. Waterways & Ports (Most Economical):** Ideal for bulky goods, **National Waterway-1 (Prayagraj to Haldia, 1,620 km)** runs via Patna along the Ganga, while major ports (Mumbai, Kandla, Paradip, Visakhapatnam) drive global trade.

**4. Overall Economic Significance:** Transport links raw materials to factories, boosts Bihar tourism (Bodh Gaya, Nalanda), creates jobs, accelerates disaster relief, and strengthens national integration.',
    $json$[{"cue_hi":"सड़क = घर-घर सेवा, स्वर्णिम चतुर्भुज व जी.टी. रोड (सासाराम)","cue_en":"Roads = door-to-door, Golden Quadrilateral & GT Road"},{"cue_hi":"रेल = 1853 मुंबई–ठाणे + पूर्व मध्य रेलवे मुख्यालय हाजीपुर","cue_en":"Rail = 1853 Mumbai–Thane + ECR HQ Hajipur"},{"cue_hi":"जलमार्ग = NW-1 गंगा (प्रयागराज–हल्दिया, पटना) + प्रमुख पत्तन","cue_en":"Waterways = NW-1 Ganga (via Patna) + major ports"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"सड़क परिवहन, स्वर्णिम चतुर्भुज व जी.टी. रोड का विवरण","criterion_en":"Covers roadways, Golden Quadrilateral & GT Road"},{"step_no":2,"marks":1.25,"criterion_hi":"भारतीय रेल (1853) व पूर्व मध्य रेलवे (हाजीपुर) की भूमिका","criterion_en":"Covers railways (1853) & ECR Hajipur role"},{"step_no":3,"marks":1.25,"criterion_hi":"राष्ट्रीय जलमार्ग-1 (गंगा/पटना) व प्रमुख बंदरगाहों का उल्लेख","criterion_en":"Covers NW-1 Ganga (Patna) & major ports"},{"step_no":4,"marks":1.25,"criterion_hi":"आर्थिक विकास, बाज़ार, पर्यटन व आपदा राहत में महत्व","criterion_en":"Explains overall economic, tourism & relief impact"}]$json$::jsonb,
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
