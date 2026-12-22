-- =============================================================================
-- Migration 032: BSEB Class 9 Social Science (Code 111) — Part 2: Civics, Economics & Disaster Management (Ch 8–14)
-- Subject: bseb-9-sst | Chapters: bseb-9-sst-ch8 .. bseb-9-sst-ch14 (7 Chapters, 42 Visual Sections, 7 Lesson Plans, 140 Questions)
-- UUID Namespace: 10000032-0008..0014-4000-8000-000000000001..000000000020
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (Class 9 SST Part 2: Ch 8-14)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-sst-ch8', 'bseb-9-sst', 8, 'Evolution of Democracy: What is Democracy & Why Democracy?', 'लोकतंत्र का क्रमिक विकास: लोकतंत्र क्या और क्यों?', 'Complete BSEB Class 9 Civics study of the global journey of democracy (Chile, Poland, Ghana, Nepal, Myanmar), defining features of genuine democracy with global counter-examples, arguments for and against democracy, representative democracy, and SCERT Bihar exercises plus annual exam PYQs.', 'बिहार बोर्ड कक्षा 9 नागरिक शास्त्र (लोकतांत्रिक राजनीति भाग-1) का संपूर्ण अध्ययन — चिली, पोलैंड, घाना, नेपाल और म्यांमार में लोकतंत्र का संघर्ष, लोकतंत्र की 4 अनिवार्य विशेषताएँ, लोकतंत्र के पक्ष-विपक्ष में तर्क, प्रतिनिधि लोकतंत्र तथा SCERT बिहार अभ्यास एवं वार्षिक परीक्षा प्रश्न बैंक।', 7, 35, true),
  ('bseb-9-sst-ch9', 'bseb-9-sst', 9, 'Constitutional Design & Electoral Politics', 'संविधान निर्माण एवं चुनावी राजनीति', 'Complete BSEB Class 9 Civics study of South Africa’s anti-apartheid struggle (Nelson Mandela), making of the Indian Constitution (Dr. Rajendra Prasad of Bihar & Dr. B.R. Ambedkar), Preamble values, Indian electoral system, Election Commission, EVM/VVPAT, Model Code of Conduct, and SCERT Bihar solutions.', 'बिहार बोर्ड कक्षा 9 नागरिक शास्त्र का संपूर्ण अध्ययन — दक्षिण अफ्रीका में रंगभेद विरोध (नेल्सन मंडेला), भारतीय संविधान सभा (बिहार के डॉ. राजेन्द्र प्रसाद व डॉ. आंबेडकर), प्रस्तावना के आदर्श, भारत की चुनाव प्रणाली, निर्वाचन आयोग, EVM/VVPAT, आदर्श आचार संहिता तथा SCERT अभ्यास व मॉडल प्रश्नोत्तर।', 8, 35, true),
  ('bseb-9-sst-ch10', 'bseb-9-sst', 10, 'Working of Parliamentary Institutions & Democratic Rights', 'संसदीय लोकतंत्र की संस्थाएँ एवं लोकतांत्रिक अधिकार', 'Complete BSEB Class 9 Civics study of India’s three parliamentary organs — Legislature (Lok Sabha & Rajya Sabha), Executive (President, Prime Minister & Council of Ministers), and Independent Judiciary (Supreme Court, Judicial Review & PIL) — alongside the 6 Fundamental Rights (Articles 14–32), Mandal Commission (Bihar’s B.P. Mandal), NHRC, and SCERT Bihar exercises.', 'बिहार बोर्ड कक्षा 9 नागरिक शास्त्र का संपूर्ण अध्ययन — मंडल आयोग (बिहार के बी.पी. मंडल), संसद (लोकसभा व राज्यसभा), कार्यपालिका (राष्ट्रपति, प्रधानमंत्री व मंत्रिपरिषद्), स्वतंत्र न्यायपालिका (सर्वोच्च न्यायालय, न्यायिक समीक्षा व जनहित याचिका), संविधान के 6 मौलिक अधिकार (अनुच्छेद 14–32), NHRC तथा SCERT अभ्यास व मॉडल प्रश्नोत्तर।', 8, 35, true),
  ('bseb-9-sst-ch11', 'bseb-9-sst', 11, 'Story of a Bihar Village (Fatehpur/Palampur) & People as Resource', 'बिहार के एक गाँव की कहानी एवं मानव संसाधन', 'Complete BSEB Class 9 Economics study of SCERT Bihar’s "Story of a Village (Fatehpur/Palampur)" & "People as Resource" — 4 Factors of Production (Land, Labour, Physical & Human Capital), Multiple Cropping & Modern Farming, Rural Non-Farm Activities, Education & Health as Human Capital Assets, Primary/Secondary/Tertiary Sectors, and Disguised & Seasonal Unemployment in Rural Bihar.', 'बिहार बोर्ड कक्षा 9 अर्थशास्त्र (SCERT बिहार) का संपूर्ण अध्ययन — बिहार के एक गाँव की कहानी (फतेहपुर/पालमपुर), उत्पादन के 4 साधन (भूमि, श्रम, भौतिक व मानव पूँजी), बहुविध फसल प्रणाली व हरित क्रांति, गैर-कृषि क्रियाएँ, शिक्षा व स्वास्थ्य से मानव पूँजी निर्माण, आर्थिक क्षेत्रक तथा ग्रामीण बिहार में प्रच्छन्न एवं मौसमी बेरोज़गारी।', 7, 35, true),
  ('bseb-9-sst-ch12', 'bseb-9-sst', 12, 'Poverty as a Challenge & Unemployment', 'गरीबी: एक चुनौती एवं बेरोज़गारी', 'Complete BSEB Class 9 Economics study of Poverty & Unemployment — Absolute vs Relative Poverty, Social Exclusion & Vulnerability, Poverty Line & Calorie Norms (2400 Rural / 2100 Urban), NSSO & Multidimensional Poverty, Vulnerable Groups, Inter-State Disparities, Causes of Poverty, MGNREGA (2005), Bihar’s JEEViKA Self-Help Groups, Anti-Poverty Programmes, and SCERT Bihar exercises.', 'बिहार बोर्ड कक्षा 9 अर्थशास्त्र का संपूर्ण अध्ययन — गरीबी की अवधारणा, सामाजिक अपवर्जन व असुरक्षा, गरीबी रेखा एवं कैलोरी मानदंड (ग्रामीण 2400 / शहरी 2100 कैलोरी), NSSO सर्वेक्षण, असुरक्षित समूह, अंतर-राज्यीय असमानताएँ, गरीबी के कारण, मनरेगा (2005), बिहार की जीविका (SHG) एवं प्रमुख गरीबी-निरोधी कार्यक्रम।', 8, 35, true),
  ('bseb-9-sst-ch13', 'bseb-9-sst', 13, 'Food Security in India, Agriculture & Agricultural Labourers', 'भारत में खाद्य सुरक्षा, कृषि एवं कृषक मजदूर', 'Complete BSEB Class 9 Economics study of Food Security (Availability, Accessibility, Affordability), 1943 Bengal Famine, Chronic vs Seasonal Hunger, Green Revolution, Buffer Stock, FCI (1965), MSP & Issue Price, Public Distribution System (PDS) & Ration Cards, NFSA 2013, Cooperatives (Amul, Mother Dairy, Bihar Sudha Dairy), and SCERT Bihar’s chapter on Agriculture & Agricultural Labourers.', 'बिहार बोर्ड कक्षा 9 अर्थशास्त्र का संपूर्ण अध्ययन — खाद्य सुरक्षा के 3 आयाम, 1943 का बंगाल अकाल, दीर्घकालिक व मौसमी भुखमरी, हरित क्रांति, बफर स्टॉक, भारतीय खाद्य निगम (FCI 1965), न्यूनतम समर्थन मूल्य (MSP), सार्वजनिक वितरण प्रणाली (PDS/राशन कार्ड), NFSA 2013, सहकारी समितियाँ (सुधा डेयरी/अमूल) तथा बिहार के कृषि एवं कृषक मजदूर।', 8, 35, true),
  ('bseb-9-sst-ch14', 'bseb-9-sst', 14, 'Disaster Management: Natural & Man-Made Disasters', 'आपदा प्रबंधन: प्राकृतिक एवं मानव-जनित आपदाएँ', 'Complete BSEB Class 9 Disaster Management (SCERT Bihar) study covering Hazard vs Disaster, Natural vs Man-Made Disasters, Bihar Floods (Kosi River) & South Bihar Drought, Earthquake Safety (Seismic Zones IV & V, 1934 Bihar Quake, Drop-Cover-Hold), Fire Safety, Road & Rail Safety, Chemical/Biological/Nuclear Hazards (1984 Bhopal MIC Tragedy, ORS), Community First Aid, NDMA/BSDMA, and School Safety.', 'बिहार बोर्ड कक्षा 9 आपदा प्रबंधन (SCERT बिहार) का संपूर्ण अध्ययन — प्राकृतिक एवं मानव-जनित आपदाएँ, बिहार की कोसी बाढ़ व दक्षिण बिहार सुखाड़, भूकम्प सुरक्षा (ज़ोन IV व V, 1934 बिहार भूकम्प, झुको-ढको-पकड़ो), अग्नि सुरक्षा, सड़क-रेल सुरक्षा, रासायनिक-जैविक-नाभिकीय खतरे (1984 भोपाल गैस त्रासदी MIC, महामारी/ORS), सामुदायिक प्राथमिक चिकित्सा तथा NDMA/BSDMA व विद्यालय आपदा योजना।', 6, 35, true)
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
-- CHAPTER 8: BSEB-9-SST-CH8 — Evolution of Democracy: What is Democracy & Why Democracy?
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: लोकतंत्र का क्रमिक विकास, अर्थ और महत्व",
  "title_en": "30-Second Mindmap: Evolution, Meaning & Value of Democracy",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-8-root",
    "label_hi": "लोकतंत्र: विकास, क्या और क्यों?",
    "label_en": "Democracy: Journey, What & Why?",
    "subtitle_hi": "जनता का, जनता के द्वारा, जनता के लिए शासन",
    "subtitle_en": "Government of, by, and for the people"
  },
  "branches": [
    {
      "id": "sst9-8-b1",
      "label_hi": "1. चिली और पोलैंड का संघर्ष",
      "label_en": "1. Chile & Poland Struggles",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-8-b1a",
          "label_hi": "चिली: सल्वाडोर आयेंदे (1970) -> पिनोशे तख्तापलट (1973) -> जनमत संग्रह (1988) -> मिशेल बैशले (2006)",
          "label_en": "Chile: Salvador Allende (1970) -> Pinochet Coup (1973) -> Referendum (1988) -> Michelle Bachelet (2006)"
        },
        {
          "id": "sst9-8-b1b",
          "label_hi": "पोलैंड: ग्डांस्क शिपयार्ड हड़ताल (1980), लेक वालेसा, सोलिडैरिटी -> 1989 स्वतंत्र चुनाव",
          "label_en": "Poland: Gdansk strike (1980), Lech Walesa, Solidarity -> 1989 free elections"
        }
      ]
    },
    {
      "id": "sst9-8-b2",
      "label_hi": "2. विश्व व पड़ोस में विस्तार",
      "label_en": "2. Global & Regional Expansion",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-8-b2a",
          "label_hi": "घाना (1957, क्वामे एनक्रूमा), नेपाल (2006 जनआंदोलन, 2008 गणतंत्र), म्यांमार (आंग सान सू ची, नोबेल 1991)",
          "label_en": "Ghana (1957, Kwame Nkrumah), Nepal (2006 uprising, 2008 Republic), Myanmar (Aung San Suu Kyi, 1991 Nobel)"
        },
        {
          "id": "sst9-8-b2b",
          "label_hi": "वैश्विक संस्थाएँ: संयुक्त राष्ट्र (UN) सुरक्षा परिषद् में 5 स्थायी वीटो सदस्य (लोकतांत्रिक सुधार की माँग)",
          "label_en": "Global bodies: UN Security Council 5 permanent veto members (demand for democratization)"
        }
      ]
    },
    {
      "id": "sst9-8-b3",
      "label_hi": "3. लोकतंत्र की 4 कसौटियाँ",
      "label_en": "3. Four Tests of Real Democracy",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-8-b3a",
          "label_hi": "प्रमुख निर्णय चुने नेताओं के हाथ (पाकिस्तान मुशर्रफ अपवाद) + स्वतंत्र-निष्पक्ष चुनाव (चीन/मेक्सिको अपवाद)",
          "label_en": "Major decisions by elected rulers (Pakistan counter-example) + free & fair elections (China/Mexico)"
        },
        {
          "id": "sst9-8-b3b",
          "label_hi": "एक व्यक्ति, एक वोट, एक मोल (सऊदी अरब/फिजी अपवाद) + कानून का राज व अधिकार (जिम्बाब्वे अपवाद)",
          "label_en": "One person, one vote, one value (Saudi/Fiji) + rule of law & rights (Zimbabwe)"
        }
      ]
    },
    {
      "id": "sst9-8-b4",
      "label_hi": "4. लोकतंत्र क्यों सर्वश्रेष्ठ?",
      "label_en": "4. Why Democracy Is Best",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-8-b4a",
          "label_hi": "जवाबदेह शासन, बेहतर निर्णय, मतभेदों का शांतिपूर्ण हल, नागरिकों का सम्मान व गलती सुधारने का अवसर",
          "label_en": "Accountable rule, better decisions, peaceful conflict resolution, citizen dignity & self-correction"
        },
        {
          "id": "sst9-8-b4b",
          "label_hi": "प्रतिनिधि लोकतंत्र: विशाल आबादी में जनता द्वारा चुने प्रतिनिधि शासन चलाते हैं (ग्राम सभा प्रत्यक्ष उदाहरण)",
          "label_en": "Representative democracy: Elected representatives govern large populations (Gram Sabha is direct)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-8-sec1",
    "order": 1,
    "heading_hi": "1. लोकतंत्र की वैश्विक यात्रा: चिली और पोलैंड के दो ऐतिहासिक संघर्ष",
    "heading_en": "1. Global Journey of Democracy: Two Historic Struggles in Chile and Poland",
    "analogy_hi": "कल्पना कीजिए आपके बिहार के गाँव में सभी ग्रामीणों ने वोट देकर एक मुखिया चुना जो स्कूल और नाली का काम शुरू करता है, लेकिन अचानक कोई ताकतवर व्यक्ति जबरन मुखिया को हटाकर खुद हुक्म चलाने लगे और बोलने पर पाबंदी लगा दे। ठीक ऐसा ही तानाशाही संकट दक्षिण अमेरिका के चिली और यूरोप के पोलैंड ने झेला, पर अंततः जनता की एकजुटता ने लोकतंत्र वापस लौटाया!",
    "analogy_en": "Imagine villagers in Bihar electing a Mukhiya who builds schools and drains, only for an unelected strongman to seize control and ban protests. Citizens of Chile in South America and Poland in Europe faced this exact dictatorship — yet united public courage won democracy back!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "चिली और पोलैंड में लोकतंत्र की वापसी का कालक्रम (1970–2006)",
      "title_en": "Timeline of Restoration of Democracy in Chile and Poland (1970–2006)",
      "caption_hi": "सैन्य तानाशाही और एक-दलीय शासन से लोकतंत्र की ओर ऐतिहासिक यात्रा",
      "caption_en": "Historic transition from military dictatorship and one-party rule back to democracy",
      "events": [
        {
          "year": "1970",
          "title_hi": "चिली में सल्वाडोर आयेंदे राष्ट्रपति निर्वाचित",
          "title_en": "Salvador Allende Elected President of Chile",
          "detail_hi": "सोशलिस्ट पार्टी के संस्थापक आयेंदे ने गरीबों, मजदूरों और बच्चों को मुफ्त दूध, भूमि सुधार व शिक्षा नीतियाँ लागू कीं।",
          "detail_en": "Socialist Party founder Allende introduced free milk for children, land reforms, and education for the poor.",
          "highlight": true
        },
        {
          "year": "11 सितम्बर 1973",
          "title_hi": "जनरल ऑगस्तो पिनोशे का सैन्य तख्तापलट (चिली)",
          "title_en": "Military Coup by General Augusto Pinochet (Chile)",
          "detail_hi": "सेना ने राष्ट्रपति भवन पर बमबारी की; आयेंदे शहीद हुए और 17 वर्षों की क्रूर सैन्य तानाशाही शुरू हुई।",
          "detail_en": "Armed forces bombed the presidential palace; Allende died and 17 years of harsh military dictatorship began."
        },
        {
          "year": "14 अगस्त 1980",
          "title_hi": "पोलैंड के ग्डांस्क शिपयार्ड में मजदूर हड़ताल",
          "title_en": "Gdansk Shipyard Workers Strike in Poland",
          "detail_hi": "इलेक्ट्रीशियन लेक वालेसा के नेतृत्व में मजदूरों ने स्वतंत्र ट्रेड यूनियन \"सोलिडैरिटी\" (Solidarity) की स्थापना की।",
          "detail_en": "Led by electrician Lech Walesa, workers founded the independent trade union \"Solidarity\" against one-party rule.",
          "highlight": true
        },
        {
          "year": "दिसम्बर 1981",
          "title_hi": "पोलैंड में जनरल जारुजेल्स्की द्वारा मार्शल लॉ",
          "title_en": "Martial Law Imposed in Poland by General Jaruzelski",
          "detail_hi": "सोलिडैरिटी के हजारों कार्यकर्ताओं को जेल में डाला गया और प्रेस की आजादी छीन ली गई।",
          "detail_en": "Thousands of Solidarity activists were imprisoned and freedom of expression was suspended."
        },
        {
          "year": "1988 / 1989",
          "title_hi": "चिली में जनमत संग्रह (1988) व पोलैंड में स्वतंत्र चुनाव (1989)",
          "title_en": "Chile Referendum (1988) & Poland Free Elections (1989)",
          "detail_hi": "चिली की जनता ने पिनोशे को नकारा; पोलैंड में सोलिडैरिटी ने सीनेट की 100 में से 99 सीटें जीतीं (1990 में वालेसा राष्ट्रपति)।",
          "detail_en": "Chileans voted NO to Pinochet; Solidarity won 99 of 100 Senate seats in Poland (Walesa became President in 1990).",
          "highlight": true
        },
        {
          "year": "जनवरी 2006",
          "title_hi": "मिशेल बैशले चिली की प्रथम महिला राष्ट्रपति बनीं",
          "title_en": "Michelle Bachelet Elected First Woman President of Chile",
          "detail_hi": "पिनोशे द्वारा प्रताड़ित वायुसेना अधिकारी की बेटी मिशेल बैशले का चुनाव लोकतंत्र की पूर्ण विजय था।",
          "detail_en": "Daughter of an Air Force general tortured under Pinochet, Bachelet symbolized democracy’s triumph."
        }
      ]
    },
    "concept_md_hi": "### चिली और पोलैंड की कहानियों में मुख्य समानताएँ व अंतर\n- **समानता:** दोनों देशों में जनता को अपने शासक चुनने, स्वतंत्र संगठन बनाने और सरकार की आलोचना करने का अधिकार नहीं था। दोनों जगह जनता के शांतिपूर्ण संघर्ष से लोकतंत्र बहाल हुआ।\n- **अंतर:** चिली में **जनरल पिनोशे की सैन्य तानाशाही** थी जो पूँजीपतियों का समर्थन करती थी, जबकि पोलैंड में **पोलिश यूनाइटेड वर्कर्स पार्टी** का **एक-दलीय साम्यवादी शासन** था जिसे सोवियत संघ (USSR) का समर्थन प्राप्त था।\n\n### आयेंदे का अंतिम रेडियो संदेश (11 सितम्बर 1973)\nसल्वाडोर आयेंदे ने मृत्यु से पहले देश के मजदूरों से कहा था — *\"ये मेरे अंतिम शब्द हैं... मुझे विश्वास है कि मेरा बलिदान व्यर्थ नहीं जाएगा... वे हमें कुचल सकते हैं पर सामाजिक प्रक्रिया को नहीं रोक सकते। इतिहास हमारा है और इसे जनता बनाती है।\"*",
    "concept_md_en": "### Similarities and Differences Between Chile and Poland\n- **Similarity:** In both nations, citizens lacked the right to elect leaders, form independent associations, or express dissent. Both restored democracy through resilient mass movements.\n- **Difference:** Chile was ruled by **General Pinochet’s military dictatorship** favoring big business, whereas Poland was governed by a **one-party communist regime** (Polish United Workers Party) backed by the Soviet Union (USSR).\n\n### Allende’s Final Broadcast (11 September 1973)\nBefore dying, Salvador Allende told Chilean workers that force could crush individuals, not the historical march of ordinary people toward dignity and democracy.",
    "exam_tip_hi": "परीक्षा में \"सोलिडैरिटी (Solidarity)\" और \"लेक वालेसा\" को पोलैंड (1980–1990) से तथा \"सल्वाडोर आयेंदे\", \"पिनोशे\" व \"मिशेल बैशले\" को चिली (1970–2006) से सटीक जोड़कर याद रखें!",
    "exam_tip_en": "Lock these exam pairs: **Solidarity + Lech Walesa = Poland (1980–90)**; **Salvador Allende + Pinochet + Michelle Bachelet = Chile (1970–2006)**.",
    "glossary_terms": [
      {
        "term_hi": "तख्तापलट (Coup)",
        "term_en": "Military Coup",
        "pronunciation_hi": "त-ख्ता-प-ल-ट",
        "definition_hi": "सेना या किसी सशस्त्र समूह द्वारा चुनी हुई सरकार को बलपूर्वक और गैर-कानूनी तरीके से उखाड़ फेंकना (जैसे 1973 में चिली)।",
        "definition_en": "Sudden, illegal overthrow of an elected government by the military or armed group (as in Chile in 1973)."
      },
      {
        "term_hi": "जनमत संग्रह (Referendum)",
        "term_en": "Referendum",
        "pronunciation_hi": "ज-न-म-त सं-ग्र-ह",
        "definition_hi": "किसी विशेष कानून, प्रस्ताव या शासक पर सभी मतदाताओं से सीधे \"हाँ\" या \"नहीं\" में राय लेना (चिली, 1988)।",
        "definition_en": "A direct vote in which all eligible citizens say Yes or No to a specific proposal or ruler (Chile, 1988)."
      },
      {
        "term_hi": "मार्शल लॉ (सैनिक शासन)",
        "term_en": "Martial Law",
        "pronunciation_hi": "मा-र्श-ल लॉ",
        "definition_hi": "सामान्य नागरिक कानूनों को स्थगित कर प्रशासन व न्याय का नियंत्रण सीधे सेना के हाथ में दे देना (पोलैंड, 1981)।",
        "definition_en": "Suspension of ordinary civil law and placement of administration under direct military control (Poland, 1981)."
      }
    ],
    "quick_check": {
      "q_hi": "पोलैंड में 1980 में किस स्वतंत्र मजदूर संगठन का गठन हुआ और उसके प्रमुख नेता कौन थे?",
      "q_en": "Which independent trade union formed in Poland in 1980 and who led it?",
      "answer_hi": "संगठन का नाम **सोलिडैरिटी (Solidarity)** था और इसके प्रमुख नेता **लेक वालेसा (Lech Walesa)** थे।",
      "answer_en": "The union was **Solidarity**, led by electrician **Lech Walesa**."
    }
  },
  {
    "id": "sst9-8-sec2",
    "order": 2,
    "heading_hi": "2. विश्व और पड़ोसी देशों में लोकतंत्र का विस्तार: घाना, नेपाल, म्यांमार और UN",
    "heading_en": "2. Expansion of Democracy in Ghana, Nepal, Myanmar & Global Institutions",
    "analogy_hi": "बिहार के छात्र नेपाल से सीधे रोटी-बेटी का संबंध रखते हैं। जैसे नेपाल की जनता ने 2006 में राजशाही के विरुद्ध सड़क पर उतरकर 2008 में लोकतांत्रिक गणराज्य बनाया, वैसे ही अफ्रीका के घाना और पूर्वी पड़ोसी म्यांमार ने भी लोकतंत्र के लिए लंबे उतार-चढ़ाव देखे हैं।",
    "analogy_en": "Students in Bihar share deep cultural ties with neighbouring Nepal. Just as Nepalese citizens rose up in 2006 to replace monarchy with a democratic republic in 2008, people in Ghana and Myanmar also fought long battles for freedom.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विश्व के प्रमुख देशों में लोकतंत्र के उतार-चढ़ाव का तुलनात्मक अध्ययन",
      "title_en": "Comparative Study of Democratic Struggles Across Countries",
      "headers_hi": [
        "देश",
        "प्रमुख नेता / आंदोलन",
        "महत्वपूर्ण वर्ष",
        "लोकतांत्रिक संघर्ष का सार"
      ],
      "headers_en": [
        "Country",
        "Key Leader / Movement",
        "Key Years",
        "Core Democratic Milestone"
      ],
      "rows": [
        {
          "cells_hi": [
            "घाना (पश्चिम अफ्रीका)",
            "क्वामे एनक्रूमा (Kwame Nkrumah)",
            "1957 व 1966",
            "1957 में ब्रिटिश शासन से आजाद पहला अफ्रीकी देश; बाद में आजीवन राष्ट्रपति बने और 1966 में सैन्य तख्तापलट हुआ।"
          ],
          "cells_en": [
            "Ghana (West Africa)",
            "Kwame Nkrumah",
            "1957 & 1966",
            "First sub-Saharan country freed from British rule (1957); turned self into life-president, ousted in 1966 coup."
          ]
        },
        {
          "cells_hi": [
            "नेपाल (भारत का पड़ोसी)",
            "सात दलीय गठबंधन (SPA)",
            "1990, 2006, 2008",
            "राजा ज्ञानेंद्र ने 2005 में संसद भंग की; 2006 जनआंदोलन के बाद 2008 में राजशाही समाप्त कर नेपाल गणराज्य बना।"
          ],
          "cells_en": [
            "Nepal (India’s Neighbour)",
            "Seven Party Alliance (SPA)",
            "1990, 2006, 2008",
            "King Gyanendra dismissed parliament (2005); 2006 mass uprising led to abolition of monarchy and Republic in 2008."
          ]
        },
        {
          "cells_hi": [
            "म्यांमार (बर्मा)",
            "आंग सान सू ची (NLD)",
            "1962, 1990, 1991",
            "1962 से सैन्य शासन; 1990 चुनाव में NLD की भारी जीत के बावजूद सेना ने सत्ता न दी और सू ची को नजरबंद रखा (नोबेल 1991)।"
          ],
          "cells_en": [
            "Myanmar (Burma)",
            "Aung San Suu Kyi (NLD)",
            "1962, 1990, 1991",
            "Military rule since 1962; NLD won 1990 polls yet army kept Suu Kyi under house arrest (Nobel Peace Prize 1991)."
          ]
        },
        {
          "cells_hi": [
            "भारत (दक्षिण एशिया)",
            "स्वतंत्रता संग्राम व संविधान सभा",
            "1947 व 1950",
            "1947 में आजादी के बाद से निरंतर सार्वभौमिक वयस्क मताधिकार (1950) के साथ विश्व का सबसे बड़ा लोकतंत्र।"
          ],
          "cells_en": [
            "India (South Asia)",
            "Freedom Struggle & Constitution",
            "1947 & 1950",
            "World’s largest continuous democracy with universal adult suffrage right from 1950."
          ]
        }
      ]
    },
    "concept_md_hi": "### वैश्विक स्तर पर लोकतंत्र: क्या संयुक्त राष्ट्र (UN) और IMF लोकतांत्रिक हैं?\n- **संयुक्त राष्ट्र महासभा (UN General Assembly):** इसमें 193 सदस्य देशों के पास एक-एक वोट है, जो लोकतांत्रिक संसद जैसा है।\n- **संयुक्त राष्ट्र सुरक्षा परिषद् (UN Security Council):** इसमें कुल **15 सदस्य** होते हैं, जिनमें **5 स्थायी सदस्य (अमेरिका, रूस, ब्रिटेन, फ्रांस, चीन)** के पास **वीटो (Veto — निषेधाधिकार)** की शक्ति है। यदि एक भी स्थायी सदस्य मना कर दे, तो प्रस्ताव पारित नहीं हो सकता।\n- **अंतर्राष्ट्रीय मुद्रा कोष (IMF) व विश्व बैंक:** इनमें मताधिकार इस आधार पर तय होता है कि किस देश ने कितना धन (योगदान) दिया है — जिससे अमीर देशों का वर्चस्व रहता है।\n- **निष्कर्ष:** राष्ट्रों के भीतर लोकतंत्र बढ़ा है, लेकिन अंतर्राष्ट्रीय संस्थाओं को अभी और लोकतांत्रिक बनाने की आवश्यकता है।",
    "concept_md_en": "### Democracy at the Global Level: Are the UN and IMF Democratic?\n- **UN General Assembly:** Every member nation has one equal vote, functioning like a world parliament.\n- **UN Security Council:** Has **15 members**, of whom **5 permanent members (USA, Russia, UK, France, China)** hold **Veto power** — any single permanent member can block a resolution.\n- **IMF & World Bank:** Voting weight depends on financial contribution rather than one-country-one-vote, giving wealthier nations disproportionate control.\n- **Conclusion:** While national democracies have multiplied since 1900, global institutions still need democratic reform.",
    "exam_tip_hi": "BSEB का पक्का प्रश्न: संयुक्त राष्ट्र सुरक्षा परिषद् के 5 स्थायी वीटो सदस्य याद रखने की ट्रिक — **\"ABC-FR\"** (America, Britain, China, France, Russia)!",
    "exam_tip_en": "Memory trick for the 5 UN Security Council Veto powers: **ABC-FR** (America, Britain, China, France, Russia)!",
    "glossary_terms": [
      {
        "term_hi": "वीटो (निषेधाधिकार)",
        "term_en": "Veto Power",
        "pronunciation_hi": "वी-टो",
        "definition_hi": "किसी व्यक्ति, दल या देश को प्राप्त वह विशेष अधिकार जिससे वह अकेले किसी प्रस्ताव या कानून को पारित होने से रोक सकता है।",
        "definition_en": "Special power allowing one member to unilaterally reject or block a decision even if the majority agrees."
      },
      {
        "term_hi": "सार्वभौमिक वयस्क मताधिकार",
        "term_en": "Universal Adult Franchise",
        "pronunciation_hi": "सा-र्व-भौ-मि-क व-य-स्क म-ता-धि-का-र",
        "definition_hi": "जाति, धर्म, लिंग, शिक्षा या संपत्ति के बिना किसी भेदभाव के प्रत्येक वयस्क नागरिक (भारत में 18+ वर्ष) को वोट का समान अधिकार।",
        "definition_en": "Right of every adult citizen (18+ years in India) to vote regardless of caste, religion, gender, or wealth."
      }
    ],
    "quick_check": {
      "q_hi": "म्यांमार में लोकतंत्र के लिए संघर्ष करने वाली किस नेता को 1991 का नोबेल शांति पुरस्कार मिला?",
      "q_en": "Which Myanmar pro-democracy leader received the 1991 Nobel Peace Prize?",
      "answer_hi": "नेशनल लीग फॉर डेमोक्रेसी (NLD) की नेता **आंग सान सू ची (Aung San Suu Kyi)** को।",
      "answer_en": "**Aung San Suu Kyi**, leader of the National League for Democracy (NLD)."
    }
  },
  {
    "id": "sst9-8-sec3",
    "order": 3,
    "heading_hi": "3. लोकतंत्र क्या है? — सच्चे लोकतंत्र की 4 अनिवार्य कसौटियाँ",
    "heading_en": "3. What is Democracy? — Four Essential Pillars of Genuine Democracy",
    "analogy_hi": "बिहार के किसी गाँव में यदि कोई कहे कि चुनाव हुआ है, पर हर बार एक ही परिवार के व्यक्ति को वोट देने की मजबूरी हो या गरीबों के वोट की गिनती न हो, तो क्या वह सच्चा चुनाव होगा? बिल्कुल नहीं! केवल चुनाव का नाम होना लोकतंत्र नहीं — सच्चे लोकतंत्र को 4 कड़ी कसौटियों पर खरा उतरना होता है।",
    "analogy_en": "If a village holds a \"vote\" where only one family is allowed to win or poor villagers’ ballots count half, is that true democracy? Never! Merely holding elections is not enough — real democracy must pass four strict tests.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सच्चे लोकतंत्र के 4 स्तंभ और उनके वैश्विक अपवाद (Counter-Examples)",
      "title_en": "Four Pillars of Real Democracy and Their Global Counter-Examples",
      "caption_hi": "अब्राहम लिंकन: \"लोकतंत्र जनता का, जनता के द्वारा और जनता के लिए शासन है।\"",
      "caption_en": "Abraham Lincoln: \"Democracy is government of the people, by the people, for the people.\"",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 160,
          "y": 10,
          "width": 320,
          "height": 36,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 33,
          "text_hi": "सच्चे लोकतंत्र की 4 अनिवार्य कसौटियाँ",
          "text_en": "4 Essential Tests of Genuine Democracy",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 200,
          "y1": 46,
          "x2": 155,
          "y2": 72,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 440,
          "y1": 46,
          "x2": 485,
          "y2": 72,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 74,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 96,
          "text_hi": "1. प्रमुख निर्णय चुने नेताओं के हाथ",
          "text_en": "1. Major Decisions by Elected Leaders",
          "fill": "#1E3A8A",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 118,
          "text_hi": "अंतिम शक्ति निर्वाचित प्रतिनिधियों के पास हो",
          "text_en": "Final authority must rest with elected reps",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 140,
          "text_hi": "अपवाद: पाकिस्तान (परवेज मुशर्रफ 1999 LFO)",
          "text_en": "Fail: Pakistan (Gen. Musharraf 1999 LFO)",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 74,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 96,
          "text_hi": "2. स्वतंत्र और निष्पक्ष चुनावी मुकाबला",
          "text_en": "2. Free & Fair Electoral Competition",
          "fill": "#065F46",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 118,
          "text_hi": "सत्ताधारी दल के हारने का वास्तविक अवसर हो",
          "text_en": "Ruling party must have a fair chance of losing",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 140,
          "text_hi": "अपवाद: चीन (केवल कम्युनिस्ट दल), मेक्सिको (PRI)",
          "text_en": "Fail: China (CCP only), Mexico (PRI tricks)",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 174,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 196,
          "text_hi": "3. एक व्यक्ति, एक वोट, एक मोल",
          "text_en": "3. One Person, One Vote, One Value",
          "fill": "#92400E",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 218,
          "text_hi": "हर वयस्क नागरिक के मत का समान मूल्य हो",
          "text_en": "Every adult citizen gets one equal vote",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 240,
          "text_hi": "अपवाद: सऊदी अरब (महिलाएँ 2015 से पहले), फिजी, एस्टोनिया",
          "text_en": "Fail: Saudi Arabia (pre-2015), Fiji, Estonia",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 174,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 196,
          "text_hi": "4. कानून का राज और नागरिकों के अधिकार",
          "text_en": "4. Rule of Law & Respect for Rights",
          "fill": "#5B21B6",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 218,
          "text_hi": "संविधान की सीमा व स्वतंत्र न्यायपालिका अनिवार्य",
          "text_en": "Constitutional limits & independent courts",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 240,
          "text_hi": "अपवाद: जिम्बाब्वे (रॉबर्ट मुगाबे व ZANU-PF)",
          "text_en": "Fail: Zimbabwe (Robert Mugabe & ZANU-PF)",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चारों वैश्विक अपवादों का सटीक विश्लेषण\n1. **पाकिस्तान (जनरल परवेज मुशर्रफ):** अक्टूबर 1999 में सैन्य तख्तापलट किया और अगस्त 2002 में **लीगल फ्रेमवर्क ऑर्डर (LFO)** जारी कर राष्ट्रपति को चुनी हुई संसद भंग करने की शक्ति दे दी। इसलिए चुनाव होने के बावजूद अंतिम शक्ति सेना के हाथ में थी।\n2. **चीन और मेक्सिको:** चीन में हर 5 वर्ष पर राष्ट्रीय जन संसद (NPC — लगभग 3000 सदस्य) के चुनाव होते हैं, लेकिन चुनाव लड़ने के लिए **चीनी कम्युनिस्ट पार्टी** की मंजूरी अनिवार्य है। मेक्सिको में 1930 से 2000 तक **PRI (इंस्टीट्यूशनल रिवोल्यूशनरी पार्टी)** हर बार सरकारी तंत्र व मीडिया के दुरुपयोग से जीतती रही।\n3. **सऊदी अरब, एस्टोनिया और फिजी:** सऊदी अरब में 2015 तक महिलाओं को वोट का अधिकार नहीं था; एस्टोनिया में रूसी अल्पसंख्यकों के लिए मतदान कठिन था; फिजी में मूल निवासी के वोट का मूल्य भारतीय मूल के फिजी नागरिक से अधिक था।\n4. **जिम्बाब्वे (रॉबर्ट मुगाबे):** 1980 में स्वतंत्रता के बाद **ZANU-PF** दल और मुगाबे चुनाव तो जीतते रहे, पर संविधान बदलकर विपक्षी दलों, मीडिया और न्यायालयों को दबाया गया।",
    "concept_md_en": "### Analysis of the Four Counter-Examples\n1. **Pakistan (Gen. Pervez Musharraf):** Seized power in Oct 1999 and issued the **Legal Framework Order (Aug 2002)** letting him dismiss elected assemblies; final power stayed with the army.\n2. **China & Mexico:** China’s National People’s Congress (around 3,000 members) requires **Chinese Communist Party** approval to contest. Mexico’s **PRI** won every election from 1930–2000 through dirty tricks and state control.\n3. **Saudi Arabia, Estonia & Fiji:** Women lacked voting rights in Saudi Arabia until 2015; Russian minorities struggled to vote in Estonia; indigenous Fijian votes weighed more than Indian-Fijian votes.\n4. **Zimbabwe (Robert Mugabe):** Popular **ZANU-PF** repeatedly won polls since 1980, yet harassed opposition, censored media, and ignored court rulings — proving popular rulers can still be autocratic.",
    "exam_tip_hi": "शब्द-व्युत्पत्ति याद रखें: अंग्रेज़ी शब्द **Democracy** यूनानी (Greek) भाषा के दो शब्दों **Demos (जनता)** और **Kratia (शासन)** से मिलकर बना है!",
    "exam_tip_en": "Etymology hit: **Democracy** comes from Greek **Demos (people)** + **Kratia (rule)**!",
    "glossary_terms": [
      {
        "term_hi": "लीगल फ्रेमवर्क ऑर्डर (2002)",
        "term_en": "Legal Framework Order (2002)",
        "pronunciation_hi": "ली-ग-ल फ्रे-म-व-र्क ऑ-र्ड-र",
        "definition_hi": "पाकिस्तान के जनरल परवेज मुशर्रफ द्वारा जारी आदेश जिसने राष्ट्रपति को चुनी हुई संसद भंग करने का अधिकार दिया।",
        "definition_en": "Order issued by Gen. Pervez Musharraf in Pakistan empowering the President to dismiss elected assemblies."
      },
      {
        "term_hi": "कानून का राज (Rule of Law)",
        "term_en": "Rule of Law",
        "pronunciation_hi": "का-नू-न का रा-ज",
        "definition_hi": "संविधान और कानून की नजर में राजा-रंक, शासक और सामान्य नागरिक सभी समान हैं; कोई कानून से ऊपर नहीं।",
        "definition_en": "Principle that every ruler and citizen is equally bound by the constitution and law."
      }
    ],
    "quick_check": {
      "q_hi": "मेक्सिको में 1930 से 2000 तक लगातार चुनाव जीतने वाले दल का संक्षिप्त नाम क्या था?",
      "q_en": "What was the abbreviation of the party that won every election in Mexico from 1930 to 2000?",
      "answer_hi": "**PRI** (इंस्टीट्यूशनल रिवोल्यूशनरी पार्टी / Institutional Revolutionary Party)।",
      "answer_en": "**PRI** (Institutional Revolutionary Party)."
    }
  },
  {
    "id": "sst9-8-sec4",
    "order": 4,
    "heading_hi": "4. लोकतंत्र क्यों? — पक्ष-विपक्ष के तर्क और प्रतिनिधि लोकतंत्र का व्यापक अर्थ",
    "heading_en": "4. Why Democracy? — Arguments For & Against and Representative Democracy",
    "analogy_hi": "बिहार के किसी परिवार या पंचायत में जब सड़क बनाने का फैसला सभी ग्रामीणों की सलाह से लिया जाता है, तो बैठक में थोड़ा समय जरूर लगता है, लेकिन किसी के साथ अन्याय नहीं होता और काम टिकाऊ होता है। ठीक यही लोकतंत्र की सबसे बड़ी ताकत है!",
    "analogy_en": "When a Bihar village Gram Sabha debates where to build a road, consultation takes slightly longer, yet nobody feels cheated and the decision lasts. That consultation is democracy’s deepest strength!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "लोकतंत्र अन्य शासन प्रणालियों से बेहतर क्यों है? (5 स्वर्ण तर्क)",
      "title_en": "Why Democracy Outperforms Other Forms of Government (5 Golden Arguments)",
      "caption_hi": "कमियों के बावजूद लोकतंत्र में स्वयं की गलतियाँ सुधारने की अनूठी क्षमता है",
      "caption_en": "Despite flaws, democracy uniquely allows peaceful self-correction",
      "direction": "TB",
      "steps": [
        {
          "id": "s1",
          "label_hi": "1. अधिक जवाबदेह शासन (Accountable)",
          "label_en": "1. More Accountable Government",
          "detail_hi": "1958–61 चीन अकाल (3 करोड़ मौतें) बनाम स्वतंत्र भारत (विपक्ष व स्वतंत्र मीडिया से अकाल पर नियंत्रण)",
          "detail_en": "China 1958–61 famine (3 crore deaths) vs democratic India where press & opposition forced swift relief",
          "accent": "indigo"
        },
        {
          "id": "s2",
          "label_hi": "2. बेहतर निर्णय लेने की गुणवत्ता",
          "label_en": "2. Improves Quality of Decision-Making",
          "detail_hi": "व्यापक विचार-विमर्श व बहस से जल्दबाजी के गलत फैसलों की संभावना घटती है",
          "detail_en": "Broad consultation and debate sharply reduce reckless decisions",
          "accent": "emerald"
        },
        {
          "id": "s3",
          "label_hi": "3. मतभेदों व टकरावों का शांतिपूर्ण समाधान",
          "label_en": "3. Peaceful Resolution of Conflicts",
          "detail_hi": "भारत जैसे विविध भाषा, धर्म व जाति वाले देश में कोई स्थायी विजेता या पराजित नहीं होता",
          "detail_en": "In diverse India, no group is a permanent winner or permanent loser",
          "accent": "amber"
        },
        {
          "id": "s4",
          "label_hi": "4. नागरिकों के सम्मान में वृद्धि",
          "label_en": "4. Enhances Dignity of Citizens",
          "detail_hi": "गरीब-अमीर, अनपढ़-शिक्षित सभी बराबर; लोग प्रजा (Subjects) नहीं बल्कि नागरिक (Citizens) हैं",
          "detail_en": "Equal political status for rich and poor alike — people are citizens, not subjects",
          "accent": "indigo"
        },
        {
          "id": "s5",
          "label_hi": "5. अपनी गलती सुधारने का अवसर",
          "label_en": "5. Allows Room to Correct Mistakes",
          "detail_hi": "सार्वजनिक बहस से या तो शासक फैसला बदलते हैं या जनता अगले चुनाव में शासक ही बदल देती है",
          "detail_en": "Public debate forces rulers to change course — or voters replace them peacefully",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2",
          "label_hi": "बहस से सुधार",
          "label_en": "Debate"
        },
        {
          "from": "s2",
          "to": "s3",
          "label_hi": "समावेशी हल",
          "label_en": "Inclusion"
        },
        {
          "from": "s3",
          "to": "s4",
          "label_hi": "समान सम्मान",
          "label_en": "Dignity"
        },
        {
          "from": "s4",
          "to": "s5",
          "label_hi": "आत्म-सुधार",
          "label_en": "Self-correction"
        }
      ]
    },
    "concept_md_hi": "### लोकतंत्र के विरुद्ध दिए जाने वाले सामान्य तर्क (सीमाएँ)\n1. नेता बदलते रहते हैं, जिससे **अस्थिरता** पैदा हो सकती है।\n2. लोकतंत्र में राजनीतिक प्रतिस्पर्धा के कारण **नैतिकता** की जगह सत्ता का खेल बढ़ता है।\n3. अनेक लोगों से सलाह लेने में **निर्णय में देरी** होती है।\n4. चुनावी लड़ाई महँगी होने से **भ्रष्टाचार** पनप सकता है।\n\n### प्रतिनिधि लोकतंत्र (Representative Democracy) क्यों आवश्यक है?\n- आधुनिक देशों की आबादी करोड़ों में है; सबका एक साथ बैठकर निर्णय लेना (प्रत्यक्ष लोकतंत्र) संभव नहीं (केवल गाँव की **ग्राम सभा** में प्रत्यक्ष लोकतंत्र दिखता है)।\n- इसलिए आज **प्रतिनिधि लोकतंत्र** सबसे व्यावहारिक रूप है जहाँ जनता चुनाव द्वारा विधायक, सांसद और मुखिया चुनती है। लोकतंत्र का व्यापक अर्थ केवल सरकार तक सीमित नहीं — यह परिवार, विद्यालय और समाज में समान परामर्श का सिद्धांत है।",
    "concept_md_en": "### Common Arguments Against Democracy (Limitations)\n1. Frequent change of leaders can cause **political instability**.\n2. Intense political competition may reduce **morality** to power-play.\n3. Consulting many stakeholders leads to **delays** in decisions.\n4. Expensive electoral campaigns can fuel **corruption**.\n\n### Why Representative Democracy Is Necessary Today\n- Modern nations have millions of citizens, making direct daily assemblies impractical (except in small local bodies like a village **Gram Sabha**).\n- Hence **representative democracy** — where citizens elect MLAs, MPs, and Mukhiyas to decide on their behalf — is the most practical form. In its broader sense, democracy is also a principle of equal consultation in families, schools, and society.",
    "exam_tip_hi": "अर्थशास्त्री अमर्त्य सेन का प्रसिद्ध प्रमाण याद रखें: **1958–61 में चीन में भयानक अकाल** (लगभग 3 करोड़ मौतें) पड़ा, जबकि उससे गरीब होते हुए भी **लोकतांत्रिक भारत** में वैसा अकाल नहीं पड़ा क्योंकि स्वतंत्र प्रेस और विपक्ष ने सरकार को जवाबदेह बनाया!",
    "exam_tip_en": "Cite this board topper example: During **1958–61**, China suffered a catastrophic famine (~3 crore deaths), while democratic India avoided it thanks to a free press, multiparty opposition, and accountable elections!",
    "glossary_terms": [
      {
        "term_hi": "प्रतिनिधि लोकतंत्र",
        "term_en": "Representative Democracy",
        "pronunciation_hi": "प्र-ति-नि-धि लो-क-तं-त्र",
        "definition_hi": "लोकतंत्र का वह रूप जिसमें जनता सीधे शासन न चलाकर मतदान द्वारा अपने प्रतिनिधि चुनती है जो कानून व नीतियाँ बनाते हैं।",
        "definition_en": "System where citizens elect representatives to make laws and govern on their behalf."
      },
      {
        "term_hi": "ग्राम सभा",
        "term_en": "Gram Sabha",
        "pronunciation_hi": "ग्रा-म स-भा",
        "definition_hi": "गाँव के सभी पंजीकृत वयस्क मतदाताओं की प्रत्यक्ष बैठक — भारत में प्रत्यक्ष लोकतंत्र का जीवंत उदाहरण।",
        "definition_en": "Direct assembly of all registered adult voters of a village — a living example of direct democracy in India."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में प्रत्यक्ष लोकतंत्र का सबसे अच्छा स्थानीय उदाहरण कौन-सी संस्था है?",
      "q_en": "Which local institution in India best exemplifies direct democracy?",
      "answer_hi": "गाँव की **ग्राम सभा (Gram Sabha)** जहाँ सभी वयस्क मतदाता सीधे बैठकर निर्णय लेते हैं।",
      "answer_en": "The village **Gram Sabha**, where all adult voters gather directly to make decisions."
    }
  },
  {
    "id": "sst9-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार की पुस्तक \"लोकतांत्रिक राजनीति भाग-1\" के पाठ 1 और पाठ 2 के सभी महत्वपूर्ण वस्तुनिष्ठ, लघु एवं दीर्घ उत्तरीय प्रश्नों के मानक उत्तर यहाँ एक ही स्थान पर संकलित हैं।",
    "analogy_en": "All essential objective, short, and long textbook exercises from SCERT Bihar Class 9 Democratic Politics Part-1 Chapters 1 & 2 are solved concisely below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "चिली के राष्ट्रपति सल्वाडोर आयेंदे का तख्तापलट कब और किसने किया?",
            "11 सितम्बर 1973 को सेना प्रमुख जनरल ऑगस्तो पिनोशे ने।"
          ],
          "cells_en": [
            "When and by whom was Chilean President Salvador Allende overthrown?",
            "On 11 September 1973 by army chief General Augusto Pinochet."
          ]
        },
        {
          "cells_hi": [
            "पोलैंड में \"सोलिडैरिटी\" संगठन किसने और कब बनाया?",
            "इलेक्ट्रीशियन लेक वालेसा ने 1980 में ग्डांस्क शिपयार्ड हड़ताल के बाद।"
          ],
          "cells_en": [
            "Who founded \"Solidarity\" in Poland and when?",
            "Electrician Lech Walesa in 1980 after the Gdansk shipyard strike."
          ]
        },
        {
          "cells_hi": [
            "किस अफ्रीकी देश में क्वामे एनक्रूमा प्रथम प्रधानमंत्री बने?",
            "घाना (1957 में स्वतंत्रता के बाद)।"
          ],
          "cells_en": [
            "In which African country did Kwame Nkrumah become first Prime Minister?",
            "Ghana (after independence in 1957)."
          ]
        },
        {
          "cells_hi": [
            "अब्राहम लिंकन द्वारा दी गई लोकतंत्र की परिभाषा लिखें।",
            "\"लोकतंत्र जनता का, जनता के द्वारा और जनता के लिए शासन है।\""
          ],
          "cells_en": [
            "Write Abraham Lincoln’s definition of democracy.",
            "\"Democracy is government of the people, by the people, and for the people.\""
          ]
        },
        {
          "cells_hi": [
            "जिम्बाब्वे को श्वेत अल्पसंख्यक शासन से स्वतंत्रता कब मिली?",
            "वर्ष 1980 में (ZANU-PF दल के नेतृत्व में)।"
          ],
          "cells_en": [
            "When did Zimbabwe gain independence from white minority rule?",
            "In 1980 (led by the ZANU-PF party)."
          ]
        },
        {
          "cells_hi": [
            "क्या चीन और पाकिस्तान (2002) को लोकतांत्रिक कहा जा सकता है?",
            "नहीं; चीन में एक-दलीय नियंत्रण और पाकिस्तान (2002) में सैन्य प्रभुत्व था।"
          ],
          "cells_en": [
            "Can China and Pakistan (2002) be called true democracies?",
            "No; China has one-party control and Pakistan (2002) had military supremacy."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: लोकतंत्र की चार प्रमुख विशेषताओं का वर्णन करें।**\n- **उत्तर:** (1) प्रमुख निर्णय जनता द्वारा चुने हुए नेताओं द्वारा लिए जाते हैं। (2) चुनाव स्वतंत्र व निष्पक्ष होते हैं जिनमें सत्ताधारी दल के हारने की वास्तविक संभावना रहती है। (3) प्रत्येक वयस्क नागरिक को एक वोट और हर वोट का समान मूल्य प्राप्त होता है। (4) चुनी हुई सरकार संवैधानिक कानूनों और नागरिक अधिकारों की सीमा के भीतर शासन करती है।\n\n**प्रश्न 2: लोकतंत्र में अकाल और भुखमरी की संभावना कम क्यों होती है?**\n- **उत्तर:** लोकतंत्र में विपक्षी दल, स्वतंत्र समाचार पत्र और जागरूक मतदाता होते हैं। यदि खाद्य संकट आए तो मीडिया व विपक्ष तुरंत सरकार पर दबाव डालते हैं और सरकार चुनाव हारने के डर से शीघ्र राहत पहुँचाती है — जैसा भारत ने किया जबकि 1958–61 में अलोकतांत्रिक चीन में 3 करोड़ लोग अकाल से मारे गए।\n\n**प्रश्न 3: चिली और पोलैंड के लोकतांत्रिक संघर्ष से हमें क्या शिक्षा मिलती है?**\n- **उत्तर:** तानाशाही चाहे सैन्य हो या एक-दलीय, वह अधिक समय तक जनता की आवाज नहीं दबा सकती। शांतिपूर्ण संगठन, मताधिकार की चेतना और नागरिकों की एकता से लोकतंत्र पुनः स्थापित किया जा सकता है।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Exercise Solutions\n**Q1: Describe the four main features of democracy.**\n- **Answer:** (1) Final decision-making power rests with leaders elected by the people. (2) Elections are free and fair with a real chance for incumbents to lose. (3) Every adult citizen has one vote of equal value. (4) Elected governments rule within constitutional limits and respect citizen rights.\n\n**Q2: Why is famine less likely in a democratic country?**\n- **Answer:** Democracies have independent media, active opposition parties, and periodic elections. Fear of public criticism and electoral defeat compels democratic governments to act swiftly during food shortages — unlike non-democratic China during the 1958–61 famine.\n\n**Q3: What lessons do we draw from Chile and Poland?**\n- **Answer:** Neither military dictatorship nor one-party autocracy can silence citizens forever; peaceful civic unity and free elections ultimately restore democratic rights.",
    "exam_tip_hi": "दीर्घ प्रश्न में हमेशा पहले 1-वाक्य की परिभाषा (अब्राहम लिंकन) लिखें और फिर 4–5 बिंदुवार शीर्षक देकर प्रमुख शब्दों को रेखांकित करें।",
    "exam_tip_en": "Start every long answer with a crisp 1-line definition (Abraham Lincoln) followed by 4–5 numbered underlined headings.",
    "glossary_terms": [
      {
        "term_hi": "सोलिडैरिटी (Solidarity)",
        "term_en": "Solidarity Trade Union",
        "pronunciation_hi": "सो-लि-डै-रि-टी",
        "definition_hi": "पोलैंड में 1980 में लेक वालेसा के नेतृत्व में बना किसी साम्यवादी देश का पहला स्वतंत्र मजदूर संघ।",
        "definition_en": "First independent trade union in a communist state, founded in Poland in 1980 by Lech Walesa."
      },
      {
        "term_hi": "एक-दलीय शासन",
        "term_en": "One-Party Rule",
        "pronunciation_hi": "ए-क-द-ली-य शा-स-न",
        "definition_hi": "वह व्यवस्था जिसमें केवल एक ही राजनीतिक दल को सरकार बनाने व शासन चलाने की अनुमति हो (जैसे चीन)।",
        "definition_en": "System where only one political party is permitted to hold power and control elections (e.g., China)."
      }
    ],
    "quick_check": {
      "q_hi": "नेपाल में राजशाही समाप्त कर लोकतांत्रिक गणराज्य की स्थापना किस वर्ष हुई?",
      "q_en": "In which year did Nepal abolish monarchy to become a democratic republic?",
      "answer_hi": "वर्ष **2008** में (2006 के जनआंदोलन के बाद संविधान सभा के निर्णय से)।",
      "answer_en": "In **2008** (following the 2006 people’s movement and Constituent Assembly decision)."
    }
  },
  {
    "id": "sst9-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "कक्षा 9 की वार्षिक परीक्षा का यह प्रश्न बैंक सीधे बिहार बोर्ड की OMR और 2-अंकीय/5-अंकीय शैली पर तैयार है — इन्हें हल करने से कक्षा 10 के बोर्ड की नींव भी मजबूत हो जाती है!",
    "analogy_en": "This BSEB Class 9 annual exam bank follows the exact OMR and 2M/5M marking pattern — mastering it builds a rock-solid foundation for Class 10 boards too!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 8)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 8)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "लोकतंत्र शब्द की उत्पत्ति किस भाषा से हुई है?",
            "1M",
            "यूनानी (Greek) — Demos (जनता) + Kratia (शासन)।"
          ],
          "cells_en": [
            "1",
            "From which language does the word Democracy originate?",
            "1M",
            "Greek — Demos (people) + Kratia (rule)."
          ]
        },
        {
          "cells_hi": [
            "2",
            "सन् 1988 में चिली में जनमत संग्रह का क्या परिणाम हुआ?",
            "2M",
            "जनता ने पिनोशे के शासन को नकार दिया और सैन्य तानाशाही समाप्त हुई।"
          ],
          "cells_en": [
            "2",
            "What was the outcome of the 1988 Chile referendum?",
            "2M",
            "Citizens voted NO to Pinochet, ending 17 years of dictatorship."
          ]
        },
        {
          "cells_hi": [
            "3",
            "संयुक्त राष्ट्र सुरक्षा परिषद् में कितने स्थायी सदस्य हैं?",
            "1M",
            "5 स्थायी सदस्य (अमेरिका, रूस, ब्रिटेन, फ्रांस, चीन) — वीटो शक्ति।"
          ],
          "cells_en": [
            "3",
            "How many permanent members sit in the UN Security Council?",
            "1M",
            "5 permanent members (USA, Russia, UK, France, China) with veto power."
          ]
        },
        {
          "cells_hi": [
            "4",
            "प्रत्यक्ष और प्रतिनिधि लोकतंत्र में अंतर स्पष्ट करें।",
            "2M",
            "प्रत्यक्ष में सभी नागरिक सीधे निर्णय लेते हैं (ग्राम सभा); प्रतिनिधि में चुने नेता।"
          ],
          "cells_en": [
            "4",
            "Distinguish direct and representative democracy.",
            "2M",
            "Citizens decide directly in direct democracy (Gram Sabha); elected reps in representative."
          ]
        },
        {
          "cells_hi": [
            "5",
            "लोकतंत्र अन्य शासन प्रणालियों से बेहतर क्यों है? 5 तर्क दें।",
            "5M",
            "जवाबदेह शासन, बेहतर निर्णय, शांतिपूर्ण हल, नागरिक सम्मान, गलती सुधारने का अवसर।"
          ],
          "cells_en": [
            "5",
            "Why is democracy better than other systems? Give 5 arguments.",
            "5M",
            "Accountable rule, quality decisions, peaceful resolution, dignity, self-correction."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: जिम्बाब्वे में नियमित चुनाव होने के बावजूद उसे सच्चा लोकतंत्र क्यों नहीं माना गया?**\n- **उत्तर:** जिम्बाब्वे में 1980 के बाद **ZANU-PF** और राष्ट्रपति रॉबर्ट मुगाबे नियमित चुनाव जीतते रहे, किंतु उन्होंने संविधान बदलकर राष्ट्रपति की शक्तियाँ असीमित कर दीं, विपक्षी कार्यकर्ताओं को प्रताड़ित किया तथा रेडियो-टीवी पर सरकारी नियंत्रण रखा। केवल चुनाव नहीं, बल्कि **कानून का राज और नागरिक अधिकार** लोकतंत्र की अनिवार्य शर्त हैं।\n\n### मॉडल 5-अंकीय उत्तर संरचना\n- **परिचय (1 अंक):** लोकतंत्र का अर्थ व अब्राहम लिंकन का कथन।\n- **4 प्रमुख बिंदु (3 अंक):** जवाबदेही (भारत बनाम 1958–61 चीन अकाल), निर्णय गुणवत्ता, विविधता में शांति व नागरिक गरिमा।\n- **निष्कर्ष (1 अंक):** कमियों के बावजूद लोकतंत्र में आत्म-सुधार की क्षमता इसे सर्वश्रेष्ठ बनाती है।",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: Why was Zimbabwe not considered a true democracy despite regular elections?**\n- **Answer:** Although President Robert Mugabe and **ZANU-PF** won regular polls after 1980, they amended the constitution to remove checks, harassed opposition parties, and controlled state media. True democracy requires **rule of law and protected citizen rights**, not just ballots.\n\n### Model 5-Mark Answer Blueprint\n- **Intro (1M):** Meaning of democracy + Abraham Lincoln quote.\n- **4 Core Arguments (3M):** Accountability (India vs 1958–61 China famine), better decisions, conflict resolution, and citizen dignity.\n- **Conclusion (1M):** Unique ability to correct its own mistakes peacefully.",
    "exam_tip_hi": "वार्षिक परीक्षा में चिली (1973, 1988, 2006), पोलैंड (1980, 1989) और नेपाल (2006, 2008) की तिथियों का सटीक मिलान हर बार पूछा जाता है!",
    "exam_tip_en": "Annual exams repeatedly test date matching for Chile (1973, 1988, 2006), Poland (1980, 1989), and Nepal (2006, 2008)!",
    "glossary_terms": [
      {
        "term_hi": "उत्तरदायी शासन",
        "term_en": "Accountable Government",
        "pronunciation_hi": "उ-त्त-र-दा-यी शा-स-न",
        "definition_hi": "ऐसी सरकार जो अपने प्रत्येक निर्णय के लिए संसद और मतदाताओं के प्रति जवाबदेह होती है।",
        "definition_en": "Government that must justify its policies and actions to Parliament and voters."
      },
      {
        "term_hi": "मिशेल बैशले",
        "term_en": "Michelle Bachelet",
        "pronunciation_hi": "मि-शे-ल बै-श-ले",
        "definition_hi": "जनवरी 2006 में चिली की प्रथम महिला राष्ट्रपति निर्वाचित नेता, जो पहले रक्षा मंत्री भी रहीं।",
        "definition_en": "Elected first woman President of Chile in January 2006, symbolizing democratic restoration."
      }
    ],
    "quick_check": {
      "q_hi": "1958–61 के बीच विश्व का सबसे भयावह अकाल किस देश में पड़ा था?",
      "q_en": "Which country suffered the worst recorded famine in world history between 1958 and 1961?",
      "answer_hi": "**चीन** में (लगभग 3 करोड़ लोगों की मृत्यु हुई थी)।",
      "answer_en": "**China** (nearly 3 crore people perished)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "11 सितम्बर 1973",
      "fact_hi": "चिली में जनरल ऑगस्तो पिनोशे का सैन्य तख्तापलट और राष्ट्रपति सल्वाडोर आयेंदे की शहादत।",
      "fact_en": "Military coup by Gen. Augusto Pinochet in Chile; death of President Salvador Allende."
    },
    {
      "tag": "1980 / 1989 (पोलैंड)",
      "fact_hi": "ग्डांस्क शिपयार्ड हड़ताल -> लेक वालेसा का \"सोलिडैरिटी\" संगठन -> 1989 में 100 में से 99 सीनेट सीटें जीतीं।",
      "fact_en": "Gdansk strike -> Lech Walesa’s Solidarity -> won 99/100 Senate seats in 1989."
    },
    {
      "tag": "1988 / 2006 (चिली)",
      "fact_hi": "1988 जनमत संग्रह में पिनोशे की हार; जनवरी 2006 में मिशेल बैशले चिली की प्रथम महिला राष्ट्रपति।",
      "fact_en": "Pinochet defeated in 1988 referendum; Michelle Bachelet elected President in Jan 2006."
    },
    {
      "tag": "1957 (घाना) / 2008 (नेपाल)",
      "fact_hi": "1957 में घाना स्वतंत्र (क्वामे एनक्रूमा); 2008 में नेपाल राजशाही समाप्त कर लोकतांत्रिक गणराज्य बना।",
      "fact_en": "Ghana freed in 1957 (Kwame Nkrumah); Nepal became a Republic in 2008."
    },
    {
      "tag": "1991 (म्यांमार)",
      "fact_hi": "लोकतंत्र नेता आंग सान सू ची (NLD) को नोबेल शांति पुरस्कार मिला।",
      "fact_en": "Myanmar pro-democracy leader Aung San Suu Kyi (NLD) won the 1991 Nobel Peace Prize."
    },
    {
      "tag": "4 अपवाद देश",
      "fact_hi": "पाकिस्तान (मुशर्रफ LFO 2002), चीन (NPC/CCP), मेक्सिको (PRI 1930–2000), जिम्बाब्वे (मुगाबे ZANU-PF)।",
      "fact_en": "Counter-examples: Pakistan (LFO 2002), China (CCP), Mexico (PRI), Zimbabwe (ZANU-PF)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र लेक वालेसा (पोलैंड) और सल्वाडोर आयेंदे (चिली) के देशों की आपस में अदला-बदली कर देते हैं।",
      "mistake_en": "Students confuse Lech Walesa (Poland) with Salvador Allende (Chile).",
      "fix_hi": "याद रखें: **पोलैंड = वालेसा + सोलिडैरिटी (मजदूर संघ)**; **चिली = आयेंदे + पिनोशे + मिशेल बैशले**।",
      "fix_en": "Lock pairs: **Poland = Walesa + Solidarity**; **Chile = Allende + Pinochet + Bachelet**."
    },
    {
      "mistake_hi": "यह मान लेना कि जहाँ नियमित चुनाव होते हैं (जैसे चीन या जिम्बाब्वे), वह देश अपने-आप लोकतांत्रिक है।",
      "mistake_en": "Assuming any nation holding regular elections (like China or Zimbabwe) is democratic.",
      "fix_hi": "केवल चुनाव पर्याप्त नहीं — **सत्ता बदलने का वास्तविक अवसर, समान मताधिकार और कानून का राज** तीनों अनिवार्य हैं।",
      "fix_en": "Elections alone are insufficient — real competition, equal vote value, and rule of law are mandatory."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "चिली (आयेंदे/पिनोशे/बैशले) एवं पोलैंड (वालेसा/सोलिडैरिटी) तुलना",
      "topic_en": "Chile & Poland Democratic Restoration Comparison",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "लोकतंत्र की 4 विशेषताएँ एवं लोकतंत्र के पक्ष-विपक्ष में तर्क",
      "topic_en": "4 Pillars of Democracy & Arguments For/Against",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 7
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
  'bseb-9-sst-ch8',
  3,
  'छात्र चिली, पोलैंड, नेपाल और म्यांमार के उदाहरणों से लोकतंत्र के वैश्विक संघर्ष को समझ सकेंगे, सच्चे लोकतंत्र की 4 कसौटियाँ परख सकेंगे तथा लोकतंत्र के पक्ष-विपक्ष में तर्क प्रस्तुत कर सकेंगे।',
  'Students will trace global democratic struggles (Chile, Poland, Nepal, Myanmar), apply the 4 criteria of genuine democracy, and evaluate arguments for and against democracy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कहानी वाचन: चिली (आयेंदे-पिनोशे-बैशले) व पोलैंड (लेक वालेसा-सोलिडैरिटी)",
    "phase_en": "Storytelling: Democratic Struggles of Chile and Poland",
    "teacher_action_hi": "गाँव के मुखिया चुनाव और जबरन कब्जे के उदाहरण से पाठ शुरू करें। सल्वाडोर आयेंदे का अंतिम भाषण सस्वर सुनाएँ और ब्लैकबोर्ड पर चिली बनाम पोलैंड कालक्रम खींचें।",
    "teacher_action_en": "Open with a Bihar village Mukhiya analogy. Read Allende’s final radio broadcast aloud and sketch the parallel Chile vs Poland timeline on the board.",
    "student_check_hi": "मौखिक प्रश्न: \"1973 में चिली में किसने तख्तापलट किया?\" और \"सोलिडैरिटी किस देश का मजदूर संगठन था?\"",
    "student_check_en": "Cold-call check: Who led the 1973 Chile coup? Which country formed Solidarity?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "सच्चे लोकतंत्र की 4 कसौटियाँ और 4 वैश्विक अपवादों की जाँच",
    "phase_en": "Testing the 4 Pillars of Democracy Against 4 Global Counter-Examples",
    "teacher_action_hi": "ब्लैकबोर्ड पर 4 स्तंभ बनाएँ और छात्रों से पूछें कि पाकिस्तान (2002), चीन, मेक्सिको (PRI), सऊदी अरब व जिम्बाब्वे किस-किस कसौटी पर फेल होते हैं।",
    "teacher_action_en": "Draw the 4 criteria on the board and ask students which test Pakistan (2002), China, Mexico, Saudi Arabia, and Zimbabwe each fail.",
    "student_check_hi": "प्रत्येक बेंच से एक छात्र से पूछें: \"एक व्यक्ति, एक वोट, एक मोल का क्या अर्थ है?\"",
    "student_check_en": "Ask one student per row to explain \"One person, one vote, one value\" with an example."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वाद-विवाद: \"लोकतंत्र बनाम तानाशाही\" और प्रतिनिधि लोकतंत्र",
    "phase_en": "Classroom Debate: Democracy vs Dictatorship & Representative Rule",
    "teacher_action_hi": "कक्षा को दो दलों में बाँटकर लोकतंत्र के पक्ष व विपक्ष में 2-2 मिनट तर्क रखवाएँ। फिर 1958–61 चीन अकाल बनाम भारत उदाहरण से लोकतंत्र की श्रेष्ठता सिद्ध करें।",
    "teacher_action_en": "Split the class into two debate teams for arguments for/against democracy; conclude with the 1958–61 China famine vs India accountability proof.",
    "student_check_hi": "छात्र कॉपी में लोकतंत्र के 5 स्वर्ण तर्क बिंदुवार लिखकर दिखाएँ।",
    "student_check_en": "Students write the 5 golden arguments for democracy in bullet points."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: लोकतंत्र — विकास, अर्थ और कसौटियाँ",
    "heading_en": "Blackboard Summary: Evolution, Meaning & 4 Tests of Democracy",
    "points_hi": [
      "Democracy = Greek Demos (जनता) + Kratia (शासन) | अब्राहम लिंकन की परिभाषा",
      "चिली: आयेंदे (1970) -> पिनोशे तख्तापलट (1973) -> जनमत संग्रह (1988) -> मिशेल बैशले (2006)",
      "पोलैंड: ग्डांस्क हड़ताल (1980) -> लेक वालेसा (सोलिडैरिटी) -> 1989 स्वतंत्र चुनाव",
      "4 कसौटियाँ: चुने नेता (पाक अपवाद) | निष्पक्ष चुनाव (चीन/मेक्सिको) | समान वोट (फिजी/सऊदी) | कानून का राज (जिम्बाब्वे)"
    ],
    "points_en": [
      "Democracy = Greek Demos (people) + Kratia (rule) | Abraham Lincoln quote",
      "Chile: Allende (1970) -> Pinochet (1973) -> Referendum (1988) -> Bachelet (2006)",
      "Poland: Gdansk (1980) -> Lech Walesa (Solidarity) -> 1989 Free Polls",
      "4 Tests: Elected Rulers | Free Polls | One Equal Vote | Rule of Law & Rights"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"लोकतंत्र जाँच अदालत\" (Democracy Audit Court)",
    "title_en": "Zero-Cost Activity: \"Democracy Audit Court\"",
    "materials_hi": "कागज की 5 पर्चियाँ (पाकिस्तान 2002, चीन, मेक्सिको 1990, जिम्बाब्वे, भारत) और चॉक",
    "materials_en": "5 paper slips (Pakistan 2002, China, Mexico 1990, Zimbabwe, India) and chalk",
    "steps_hi": "5 छात्र-जोड़ियाँ एक-एक पर्ची उठाएँ और कक्षा के सामने \"लोकतंत्र की 4 कसौटियों\" पर अपने देश का निर्णय सुनाएँ कि वह सच्चा लोकतंत्र है या नहीं और क्यों।",
    "steps_en": "5 student pairs draw a country slip and deliver a verdict before the class on which of the 4 democratic tests the country passes or fails."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चिली, पोलैंड, घाना, नेपाल और म्यांमार — पाँचों देशों के प्रमुख नेताओं और प्रमुख वर्षों की तालिका कॉपी में बनाएँ।",
    "task_en": "Create a 5-row notebook table mapping Chile, Poland, Ghana, Nepal, and Myanmar to their key leaders and years."
  },
  {
    "level": "BOARD",
    "task_hi": "सच्चे लोकतंत्र की 4 अनिवार्य विशेषताओं को एक-एक वैश्विक अपवाद सहित स्पष्ट लिखें।",
    "task_en": "Write the 4 essential features of genuine democracy along with one counter-example each."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने विद्यालय की छात्र-परिषद् (बाल संसद) या गाँव की ग्राम सभा में लोकतांत्रिक निर्णय प्रक्रिया के 4 उदाहरण लिखें।",
    "task_en": "Document 4 examples of democratic consultation in your school Bal Sansad or village Gram Sabha."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि संयुक्त राष्ट्र (UN) पूरी तरह लोकतांत्रिक है और सभी देशों की शक्ति बराबर है।",
    "misconception_en": "Students assume the UN gives equal decision power to every country.",
    "correction_hi": "महासभा में सभी को 1 वोट है, पर सुरक्षा परिषद् के 5 स्थायी सदस्यों के पास **वीटो शक्ति** है और IMF में वोट धन-योगदान पर निर्भर हैं।",
    "correction_en": "Clarify that while the General Assembly is 1-nation-1-vote, 5 permanent UNSC members hold veto power and IMF votes reflect financial shares."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि लोकतंत्र में गरीबी और भ्रष्टाचार जादू से तुरंत खत्म हो जाते हैं।",
    "misconception_en": "Students believe democracy magically eliminates poverty and corruption overnight.",
    "correction_hi": "स्पष्ट करें कि लोकतंत्र जादू की छड़ी नहीं, बल्कि एक बेहतर शासन प्रणाली है जो नागरिकों को सवाल पूछने और शांतिपूर्ण सुधार करने का अधिकार देती है।",
    "correction_en": "Explain that democracy is not a magic wand — its superiority lies in accountability, citizen dignity, and peaceful self-correction."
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
    '10000032-0008-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch8', 'चिली व पोलैंड संघर्ष', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'चिली और पोलैंड में लोकतंत्र की बहाली से जुड़े प्रमुख नेताओं और वर्षों को दोहराएँ।',
    'Recall the key leaders and milestone years of democratic restoration in Chile and Poland.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चिली (1970, 1973, 1988, 2006) और पोलैंड (1980, 1989, 1990) के प्रमुख नेता कौन थे?",
  "front_en": "Who were the key leaders in Chile (1970–2006) and Poland (1980–1990)?",
  "back_hi": "चिली: सल्वाडोर आयेंदे (1970 राष्ट्रपति), जनरल पिनोशे (1973 तख्तापलट), मिशेल बैशले (2006 प्रथम महिला राष्ट्रपति) | पोलैंड: लेक वालेसा (1980 सोलिडैरिटी, 1990 राष्ट्रपति)।",
  "back_en": "Chile: Salvador Allende (1970), Gen. Pinochet (1973 coup), Michelle Bachelet (2006) | Poland: Lech Walesa (1980 Solidarity, 1990 President).",
  "pronunciation_hi": "स-ल्वा-डो-र आ-यें-दे · पि-नो-शे · ले-क वा-ले-सा · सो-लि-डै-रि-टी",
  "mnemonic_hi": "चिली = आ-पि-बै (आयेंदे-पिनोशे-बैशले) | पोलैंड = वा-सो (वालेसा-सोलिडैरिटी)!",
  "mnemonic_en": "Chile = A-P-B (Allende-Pinochet-Bachelet) | Poland = W-S (Walesa-Solidarity)!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch8', 'लोकतंत्र की 4 कसौटियाँ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सच्चे लोकतंत्र की 4 अनिवार्य विशेषताएँ और उनके अपवाद देश कौन-से हैं?',
    'What are the 4 defining tests of democracy and their global counter-examples?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "केवल चुनाव काफी नहीं — सच्चे लोकतंत्र की वे 4 कसौटियाँ कौन-सी हैं जिन पर पाकिस्तान (2002), चीन, फिजी और जिम्बाब्वे फेल होते हैं?",
  "front_en": "Which 4 democratic criteria do Pakistan (2002), China, Fiji, and Zimbabwe fail?",
  "back_hi": "1. प्रमुख फैसले चुने नेताओं के हाथ (पाकिस्तान फेल) | 2. स्वतंत्र-निष्पक्ष चुनाव (चीन/मेक्सिको फेल) | 3. एक व्यक्ति-एक वोट-एक मोल (सऊदी अरब/फिजी फेल) | 4. कानून का राज व अधिकार (जिम्बाब्वे फेल)।",
  "back_en": "1. Elected leaders decide (Pakistan fails) | 2. Free & fair polls (China/Mexico fail) | 3. One equal vote (Saudi/Fiji fail) | 4. Rule of law & rights (Zimbabwe fails).",
  "pronunciation_hi": "चु-ने ने-ता · नि-ष्प-क्ष चु-ना-व · स-मा-न वो-ट · का-नू-न का रा-ज",
  "mnemonic_hi": "4 क: चुने नेता · निष्पक्ष चुनाव · समान वोट · कानून का राज!",
  "mnemonic_en": "E-F-O-R: Elected rulers, Free polls, One equal vote, Rule of law!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch8', 'वैश्विक लोकतंत्र नेता-देश मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रमुख लोकतांत्रिक नेताओं (स्तंभ A) को उनके सही देश (स्तंभ B) से मिलाएँ:',
    'Match the prominent democratic leaders (Column A) with their countries (Column B):',
    NULL, NULL,
    'सोलिडैरिटी पोलैंड से, एनक्रूमा घाना से, सू ची म्यांमार से और आयेंदे चिली से जुड़े हैं।', 'Link Solidarity with Poland, Nkrumah with Ghana, Suu Kyi with Myanmar, and Allende with Chile.',
    'सल्वाडोर आयेंदे (चिली), लेक वालेसा (पोलैंड), क्वामे एनक्रूमा (घाना) और आंग सान सू ची (म्यांमार)।', 'Allende -> Chile; Lech Walesa -> Poland; Kwame Nkrumah -> Ghana; Aung San Suu Kyi -> Myanmar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "नेता और देश का सही मिलान करें",
  "instruction_en": "Match each leader with the correct country",
  "pairs": [
    {
      "id": "sst9-8-m1",
      "left_hi": "सल्वाडोर आयेंदे",
      "left_en": "Salvador Allende",
      "right_hi": "चिली (दक्षिण अमेरिका)",
      "right_en": "Chile (South America)"
    },
    {
      "id": "sst9-8-m2",
      "left_hi": "लेक वालेसा (सोलिडैरिटी)",
      "left_en": "Lech Walesa (Solidarity)",
      "right_hi": "पोलैंड (यूरोप)",
      "right_en": "Poland (Europe)"
    },
    {
      "id": "sst9-8-m3",
      "left_hi": "क्वामे एनक्रूमा",
      "left_en": "Kwame Nkrumah",
      "right_hi": "घाना (अफ्रीका)",
      "right_en": "Ghana (Africa)"
    },
    {
      "id": "sst9-8-m4",
      "left_hi": "आंग सान सू ची",
      "left_en": "Aung San Suu Kyi",
      "right_hi": "म्यांमार (बर्मा)",
      "right_en": "Myanmar (Burma)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch8', 'अब्राहम लिंकन परिभाषा', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'अब्राहम लिंकन द्वारा दी गई लोकतंत्र की विश्व-प्रसिद्ध परिभाषा क्रमबद्ध करें:',
    'Assemble Abraham Lincoln’s world-famous definition of democracy:',
    NULL, NULL,
    'वाक्य "लोकतंत्र जनता का" से शुरू करके "शासन है" पर समाप्त करें।', 'Start with "लोकतंत्र जनता का" and end with "शासन है".',
    'लोकतंत्र जनता का जनता के द्वारा और जनता के लिए शासन है।', 'Democracy is government of the people, by the people, and for the people.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अब्राहम लिंकन की लोकतंत्र परिभाषा सजाएँ",
  "prompt_en": "Order Abraham Lincoln’s classic definition of democracy",
  "grammar_formula": "विषय (लोकतंत्र) + जनता का + जनता के द्वारा + और जनता के लिए + शासन है",
  "tokens": [
    "लोकतंत्र",
    "जनता का",
    "जनता के द्वारा",
    "और जनता के लिए",
    "शासन है"
  ],
  "distractors": [
    "राजा का",
    "सेना के लिए"
  ],
  "correct_sentence": "लोकतंत्र जनता का जनता के द्वारा और जनता के लिए शासन है",
  "pronunciation_hi": "लो-क-तं-त्र ज-न-ता का ज-न-ता के द्वा-रा औ-र ज-न-ता के लि-ए शा-स-न है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch8', 'समान मताधिकार सिद्धांत', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'लोकतंत्र में समान मताधिकार का मूल सिद्धांत वाक्य के रूप में सजाएँ:',
    'Construct the core principle of political equality in a democracy:',
    NULL, NULL,
    '"सच्चे लोकतंत्र में" से शुरू कर "एक मोल होता है" पर समाप्त करें।', 'Begin with "सच्चे लोकतंत्र में" and end with "एक मोल होता है".',
    'सच्चे लोकतंत्र में एक व्यक्ति एक वोट और एक मोल होता है।', 'In a true democracy, there is one person, one vote, and one value.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लोकतांत्रिक मताधिकार का स्वर्ण सिद्धांत बनाएँ",
  "prompt_en": "Arrange the golden principle of democratic voting equality",
  "grammar_formula": "सच्चे लोकतंत्र में + एक व्यक्ति + एक वोट + और + एक मोल होता है",
  "tokens": [
    "सच्चे लोकतंत्र में",
    "एक व्यक्ति",
    "एक वोट",
    "और",
    "एक मोल होता है"
  ],
  "distractors": [
    "दो वोट",
    "केवल अमीरों का"
  ],
  "correct_sentence": "सच्चे लोकतंत्र में एक व्यक्ति एक वोट और एक मोल होता है",
  "pronunciation_hi": "स-च्चे लो-क-तं-त्र में ए-क व्य-क्ति ए-क वो-ट औ-र ए-क मो-ल हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch8', 'लोकतंत्र कसौटी प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'एक काल्पनिक देश "सूर्यपुर" में हर 5 वर्ष चुनाव होते हैं, किंतु एक सैन्य परिषद् यह तय करती है कि कौन चुनाव लड़ेगा और विपक्षी अखबारों पर रोक है। कक्षा 9 के नागरिक शास्त्र के आधार पर सही आकलन चुनें:',
    'A fictional nation "Suryapur" holds elections every 5 years, yet a military council screens candidates and bans opposition newspapers. Select the accurate Civics verdict:',
    NULL, NULL,
    'जाँचें कि क्या अंतिम शक्ति चुने नेताओं के हाथ में और चुनाव स्वतंत्र हैं।', 'Test whether elected leaders hold final authority and elections are free and fair.',
    'सूर्यपुर लोकतांत्रिक नहीं है क्योंकि यहाँ न तो स्वतंत्र चुनावी प्रतिस्पर्धा है, न अभिव्यक्ति की स्वतंत्रता, और न ही अंतिम निर्णय चुने हुए प्रतिनिधियों के हाथ में है।', 'Suryapur is not democratic because elections are controlled, press freedom is denied, and final power rests with an unelected military council.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "लोकतंत्र जाँच प्रयोगशाला: \"सूर्यपुर\" का संवैधानिक परीक्षण",
  "scene_title_en": "Democracy Audit Lab: Constitutional Test of \"Suryapur\"",
  "prompt_hi": "सच्चे लोकतंत्र की 4 कसौटियों के अनुसार सबसे सटीक निर्णय चुनें:",
  "prompt_en": "Choose the most accurate judgment based on the 4 pillars of democracy:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सूर्यपुर लोकतांत्रिक नहीं है क्योंकि चुनाव स्वतंत्र नहीं हैं, प्रेस पर पाबंदी है और अंतिम सत्ता अनिर्वाचित सैन्य परिषद् के पास है",
      "label_en": "Suryapur is non-democratic because elections are unfree, press is censored, and unelected military officers hold final power"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "सूर्यपुर पूर्ण लोकतंत्र है क्योंकि वहाँ हर 5 वर्ष में मतदान की प्रक्रिया होती है",
      "label_en": "Suryapur is a full democracy simply because polling happens every 5 years"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "सूर्यपुर प्रत्यक्ष लोकतंत्र है क्योंकि सैन्य परिषद् तेजी से निर्णय लेती है",
      "label_en": "Suryapur is a direct democracy because the military council acts quickly"
    },
    {
      "id": "c4",
      "icon": "Search",
      "label_hi": "सूर्यपुर आधा लोकतंत्र है जिसे केवल अखबार खोल देने से पूर्ण लोकतंत्र मान लिया जाएगा",
      "label_en": "Suryapur is half-democratic and reopening newspapers alone fixes military control"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch8', 'चिली तख्तापलट (1973)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '11 सितम्बर 1973 को चिली में राष्ट्रपति सल्वाडोर आयेंदे की सरकार का सैन्य तख्तापलट किसने किया था?',
    'Who led the military coup against President Salvador Allende in Chile on 11 September 1973?',
    $json$[{"key":"A","text_hi":"जनरल ऑगस्तो पिनोशे","text_en":"General Augusto Pinochet"},{"key":"B","text_hi":"जनरल जारुजेल्स्की","text_en":"General Jaruzelski"},{"key":"C","text_hi":"लेक वालेसा","text_en":"Lech Walesa"},{"key":"D","text_hi":"क्वामे एनक्रूमा","text_en":"Kwame Nkrumah"}]$json$::jsonb, 'A',
    'उन्होंने चिली में 17 वर्षों तक सैन्य तानाशाही चलाई।', 'He ruled Chile as a military dictator for 17 years.',
    'चिली में 11 सितम्बर 1973 को सेनाध्यक्ष जनरल ऑगस्तो पिनोशे ने तख्तापलट किया था।', 'General Augusto Pinochet led the 1973 military coup in Chile.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch8', 'पोलैंड सोलिडैरिटी (1980)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'पोलैंड में 1980 में लेक वालेसा के नेतृत्व में गठित स्वतंत्र मजदूर संगठन का नाम क्या था?',
    'What was the name of the independent trade union formed under Lech Walesa in Poland in 1980?',
    $json$[{"key":"A","text_hi":"नेशनल लीग फॉर डेमोक्रेसी","text_en":"National League for Democracy"},{"key":"B","text_hi":"सोलिडैरिटी (Solidarity)","text_en":"Solidarity"},{"key":"C","text_hi":"जानू-पीएफ (ZANU-PF)","text_en":"ZANU-PF"},{"key":"D","text_hi":"सोशलिस्ट पार्टी ऑफ चिली","text_en":"Socialist Party of Chile"}]$json$::jsonb, 'B',
    'ग्डांस्क शिपयार्ड हड़ताल के बाद बना किसी साम्यवादी देश का प्रथम स्वतंत्र मजदूर संघ।', 'First independent trade union in a communist country after the Gdansk shipyard strike.',
    'पोलैंड में लेक वालेसा के नेतृत्व में "सोलिडैरिटी" (Solidarity) मजदूर संगठन बना।', 'Lech Walesa led the independent Polish union named Solidarity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch8', 'Democracy शब्द की व्युत्पत्ति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'अंग्रेज़ी शब्द "Democracy" किस भाषा के "Demos" और "Kratia" शब्दों से बना है?',
    'The English word "Democracy" comes from "Demos" and "Kratia" of which language?',
    $json$[{"key":"A","text_hi":"लैटिन भाषा","text_en":"Latin"},{"key":"B","text_hi":"फ्रेंच भाषा","text_en":"French"},{"key":"C","text_hi":"यूनानी (Greek) भाषा","text_en":"Greek"},{"key":"D","text_hi":"जर्मन भाषा","text_en":"German"}]$json$::jsonb, 'C',
    'प्राचीन एथेंस (यूनान) को लोकतंत्र का प्राचीन केंद्र माना जाता है।', 'Language of ancient Athens, where Demos means people and Kratia means rule.',
    '"Democracy" यूनानी (Greek) शब्द Demos (जनता) और Kratia (शासन) से बना है।', 'Democracy derives from Greek Demos (people) and Kratia (rule).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch8', 'पाकिस्तान LFO (2002)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'अगस्त 2002 में किस देश में "लीगल फ्रेमवर्क ऑर्डर (LFO)" के जरिए संविधान बदलकर राष्ट्रपति को संसद भंग करने की शक्ति दी गई?',
    'In which country was the "Legal Framework Order (2002)" issued empowering the President to dismiss elected assemblies?',
    $json$[{"key":"A","text_hi":"नेपाल","text_en":"Nepal"},{"key":"B","text_hi":"म्यांमार","text_en":"Myanmar"},{"key":"C","text_hi":"जिम्बाब्वे","text_en":"Zimbabwe"},{"key":"D","text_hi":"पाकिस्तान","text_en":"Pakistan"}]$json$::jsonb, 'D',
    'जनरल परवेज मुशर्रफ ने 1999 के तख्तापलट के बाद यह आदेश जारी किया।', 'Issued by General Pervez Musharraf after his 1999 military coup.',
    'पाकिस्तान के जनरल परवेज मुशर्रफ ने अगस्त 2002 में लीगल फ्रेमवर्क ऑर्डर जारी किया था।', 'General Pervez Musharraf issued the Legal Framework Order in Pakistan in August 2002.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch8', 'मेक्सिको PRI दल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'सन् 1930 में आजाद होने के बाद वर्ष 2000 तक मेक्सिको में प्रत्येक राष्ट्रपति चुनाव किस एक ही दल ने जीता?',
    'Which single party won every presidential election in Mexico from 1930 until 2000?',
    $json$[{"key":"A","text_hi":"पी.आर.आई. (PRI — इंस्टीट्यूशनल रिवोल्यूशनरी पार्टी)","text_en":"PRI (Institutional Revolutionary Party)"},{"key":"B","text_hi":"कम्युनिस्ट पार्टी ऑफ मेक्सिको","text_en":"Communist Party of Mexico"},{"key":"C","text_hi":"सोशलिस्ट यूनिटी पार्टी","text_en":"Socialist Unity Party"},{"key":"D","text_hi":"रिपब्लिकन फ्रंट","text_en":"Republican Front"}]$json$::jsonb, 'A',
    'सरकारी शिक्षकों व कर्मचारियों पर दबाव डालकर 70 साल तक जीतने वाला दल।', 'Party that used state machinery and media bias to dominate for 70 years.',
    'मेक्सिको में 1930 से 2000 तक PRI (इंस्टीट्यूशनल रिवोल्यूशनरी पार्टी) ने हर चुनाव जीता।', 'Mexico’s PRI won every election from 1930 through 2000.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch8', 'जिम्बाब्वे (ZANU-PF)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '1980 में श्वेत अल्पसंख्यक शासन से मुक्त होने के बाद जिम्बाब्वे पर किस दल और नेता का दीर्घकालिक शासन रहा?',
    'Which party and leader dominated Zimbabwe after independence from white minority rule in 1980?',
    $json$[{"key":"A","text_hi":"ANC और नेल्सन मंडेला","text_en":"ANC and Nelson Mandela"},{"key":"B","text_hi":"ZANU-PF और रॉबर्ट मुगाबे","text_en":"ZANU-PF and Robert Mugabe"},{"key":"C","text_hi":"NLD और आंग सान सू ची","text_en":"NLD and Aung San Suu Kyi"},{"key":"D","text_hi":"CPP और क्वामे एनक्रूमा","text_en":"CPP and Kwame Nkrumah"}]$json$::jsonb, 'B',
    'लोकप्रिय नेता होते हुए भी प्रेस व न्यायपालिका को दबाने के लिए चर्चित उदाहरण।', 'Text’s counter-example showing even popular leaders can violate rule of law.',
    'जिम्बाब्वे में 1980 के बाद ZANU-PF दल और राष्ट्रपति रॉबर्ट मुगाबे ने लंबे समय तक शासन किया।', 'ZANU-PF under Robert Mugabe ruled Zimbabwe after 1980.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch8', 'संयुक्त राष्ट्र वीटो शक्ति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सा देश संयुक्त राष्ट्र सुरक्षा परिषद् का स्थायी (वीटो-धारक) सदस्य नहीं है?',
    'Which of the following countries is NOT a permanent veto-holding member of the UN Security Council?',
    $json$[{"key":"A","text_hi":"फ्रांस","text_en":"France"},{"key":"B","text_hi":"चीन","text_en":"China"},{"key":"C","text_hi":"जर्मनी","text_en":"Germany"},{"key":"D","text_hi":"रूस","text_en":"Russia"}]$json$::jsonb, 'C',
    '5 स्थायी सदस्य "ABC-FR" (अमेरिका, ब्रिटेन, चीन, फ्रांस, रूस) हैं।', 'Recall the 5 permanent members: USA, UK, China, France, Russia.',
    'जर्मनी सुरक्षा परिषद् का स्थायी सदस्य नहीं है; 5 स्थायी सदस्य अमेरिका, ब्रिटेन, चीन, फ्रांस और रूस हैं।', 'Germany is not a permanent UNSC member; the five are USA, UK, China, France, and Russia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch8', 'चीन अकाल बनाम भारत लोकतंत्र', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'अर्थशास्त्रियों के अनुसार 1958–61 में चीन में पड़े भीषण अकाल जैसी त्रासदी स्वतंत्र भारत में क्यों नहीं हुई?',
    'According to economists, why did independent India avoid a catastrophic famine like China’s 1958–61 famine?',
    $json$[{"key":"A","text_hi":"भारत में उस समय चीन से दोगुनी वर्षा हुई थी","text_en":"India received double the rainfall of China"},{"key":"B","text_hi":"भारत में जनसंख्या बहुत कम थी","text_en":"India had a tiny population"},{"key":"C","text_hi":"भारत ने विदेश से अनाज खरीदना बंद कर दिया था","text_en":"India banned all food imports"},{"key":"D","text_hi":"भारत में बहुदलीय लोकतंत्र, स्वतंत्र प्रेस और जवाबदेह सरकार थी","text_en":"India had multiparty democracy, a free press, and an accountable government"}]$json$::jsonb, 'D',
    'लोकतंत्र की जवाबदेही और स्वतंत्र मीडिया सरकार को खाद्य संकट पर तुरंत कदम उठाने के लिए बाध्य करते हैं।', 'Democratic accountability and press freedom compel timely famine relief.',
    'भारत की बहुदलीय व्यवस्था, विपक्षी दलों की आलोचना और स्वतंत्र प्रेस ने सरकार को खाद्य सुरक्षा के लिए तुरंत जवाबदेह बनाया।', 'India’s multiparty opposition, free press, and electoral accountability forced rapid food relief.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch8', 'Exam Pool: मिशेल बैशले (चिली)', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'जनवरी 2006 में चिली की प्रथम महिला राष्ट्रपति कौन चुनी गईं?',
    'Who was elected the first woman President of Chile in January 2006?',
    $json$[{"key":"A","text_hi":"मिशेल बैशले","text_en":"Michelle Bachelet"},{"key":"B","text_hi":"आंग सान सू ची","text_en":"Aung San Suu Kyi"},{"key":"C","text_hi":"मार्गेट थैचर","text_en":"Margaret Thatcher"},{"key":"D","text_hi":"इंदिरा गाँधी","text_en":"Indira Gandhi"}]$json$::jsonb, 'A',
    'वे पिनोशे द्वारा प्रताड़ित वायुसेना अधिकारी की पुत्री और पूर्व रक्षा मंत्री थीं।', 'Daughter of a tortured Chilean Air Force general and former Defence Minister.',
    'मिशेल बैशले जनवरी 2006 में चिली की प्रथम महिला राष्ट्रपति निर्वाचित हुईं।', 'Michelle Bachelet became Chile’s first woman President in January 2006.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch8', 'Exam Pool: नेपाल गणराज्य', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'नेपाल में राजशाही को औपचारिक रूप से समाप्त कर लोकतांत्रिक गणराज्य किस वर्ष घोषित किया गया?',
    'In which year did Nepal formally abolish monarchy and declare itself a democratic republic?',
    $json$[{"key":"A","text_hi":"2001","text_en":"2001"},{"key":"B","text_hi":"2008","text_en":"2008"},{"key":"C","text_hi":"1995","text_en":"1995"},{"key":"D","text_hi":"2015","text_en":"2015"}]$json$::jsonb, 'B',
    '2006 के जनआंदोलन के दो वर्ष बाद चुनी हुई संविधान सभा ने यह घोषणा की।', 'Two years after the April 2006 people’s uprising.',
    'नेपाल की संविधान सभा ने मई 2008 में राजशाही समाप्त कर लोकतांत्रिक गणराज्य की घोषणा की।', 'Nepal abolished monarchy and became a democratic republic in 2008.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch8', 'Exam Pool: समान वोट अपवाद (फिजी)', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'किस देश की चुनाव प्रणाली में मूल निवासियों के वोट का मूल्य भारतीय मूल के नागरिकों के वोट से अधिक रखा गया था?',
    'In which country’s electoral system did an indigenous citizen’s vote carry more value than that of an Indian-origin citizen?',
    $json$[{"key":"A","text_hi":"दक्षिण अफ्रीका","text_en":"South Africa"},{"key":"B","text_hi":"मॉरीशस","text_en":"Mauritius"},{"key":"C","text_hi":"फिजी","text_en":"Fiji"},{"key":"D","text_hi":"श्रीलंका","text_en":"Sri Lanka"}]$json$::jsonb, 'C',
    'प्रशांत महासागर का द्वीपीय देश जो "एक वोट, एक मोल" के उल्लंघन का उदाहरण है।', 'Pacific island nation cited as violating "one vote, one value".',
    'फिजी की चुनाव प्रणाली में मूल निवासी के मत का महत्व भारतीय मूल के फिजी नागरिक से अधिक था।', 'In Fiji, the electoral system gave higher weight to indigenous Fijians over Indian-Fijians.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch8', 'Exam Pool: चीन की संसद (NPC)', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'चीन की राष्ट्रीय जन संसद (National People’s Congress) के चुनाव को लोकतांत्रिक क्यों नहीं माना जाता?',
    'Why are elections to China’s National People’s Congress not considered genuinely democratic?',
    $json$[{"key":"A","text_hi":"वहाँ हर 20 वर्ष में चुनाव होते हैं","text_en":"Elections happen once every 20 years"},{"key":"B","text_hi":"वहाँ महिलाओं को वोट देने का अधिकार नहीं है","text_en":"Women are barred from voting there"},{"key":"C","text_hi":"वहाँ संसद में केवल 10 सदस्य होते हैं","text_en":"Parliament has only 10 members"},{"key":"D","text_hi":"उम्मीदवारों को चीनी कम्युनिस्ट पार्टी की मंजूरी लेना अनिवार्य है और केवल उसी दल की सरकार बनती है","text_en":"Candidates require Chinese Communist Party approval and only the CCP can form government"}]$json$::jsonb, 'D',
    'मतदाताओं के सामने सत्ताधारी दल को बदलने का कोई वास्तविक विकल्प नहीं होता।', 'Voters have no genuine choice to replace the ruling party.',
    'चीन में चुनाव लड़ने के लिए चीनी कम्युनिस्ट पार्टी की पूर्व स्वीकृति अनिवार्य है, जिससे मतदाताओं को वास्तविक बहुदलीय विकल्प नहीं मिलता।', 'Every candidate needs CCP approval and the Communist Party always forms the government, leaving no real competition.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch8', 'लघु उत्तरीय: लोकतंत्र में प्रतिनिधि शासन (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'आधुनिक युग में प्रतिनिधि लोकतंत्र (Representative Democracy) क्यों आवश्यक है? दो कारण लिखें।',
    'Why is Representative Democracy necessary in the modern world? Give two reasons.',
    NULL, NULL,
    'विशाल जनसंख्या और नागरिकों के समय/विशेषज्ञता की सीमा का उल्लेख करें।', 'Mention massive population size and constraints of citizen time and expertise.',
    NULL, NULL,
    'आधुनिक लोकतंत्र में प्रतिनिधि लोकतंत्र निम्नलिखित दो कारणों से आवश्यक है:
1. **विशाल जनसंख्या:** भारत जैसे करोड़ों की आबादी वाले देश में सभी नागरिकों का एक स्थान पर बैठकर सीधे कानून बनाना असंभव है।
2. **समय व कौशल की सीमा:** प्रत्येक नागरिक के पास रोजमर्रा के शासन संबंधी जटिल निर्णयों में भाग लेने का पर्याप्त समय, इच्छा या तकनीकी विशेषज्ञता नहीं होती; इसलिए जनता अपने प्रतिनिधि चुनती है।', 'Representative democracy is essential in modern states for two key reasons:
1. **Large Population:** Modern democracies involve millions of citizens, making it physically impossible for everyone to sit together and make collective decisions.
2. **Limits of Time & Expertise:** Ordinary citizens lack the time, desire, or specialized skills to participate in every daily administrative decision, so they elect representatives.',
    $json$[{"cue_hi":"1. विशाल जनसंख्या — सबका एक साथ बैठना असंभव","cue_en":"1. Huge population — direct assembly impossible"},{"cue_hi":"2. समय, इच्छा व विशेषज्ञता की सीमा","cue_en":"2. Limits of time, desire, and expertise"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विशाल जनसंख्या के कारण प्रत्यक्ष भागीदारी की असंभवता","criterion_en":"Explains impossibility of direct gathering due to large population"},{"step_no":2,"marks":1,"criterion_hi":"नागरिकों के समय व विशेषज्ञता की सीमा तथा चुने प्रतिनिधियों की भूमिका","criterion_en":"Explains time/skill limits and role of elected representatives"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0008-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch8', 'दीर्घ उत्तरीय: लोकतंत्र के पक्ष में तर्क (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '"लोकतंत्र में कई कमियाँ हो सकती हैं, फिर भी यह शासन के अन्य सभी रूपों से बेहतर है।" पाँच ठोस तर्कों द्वारा इस कथन की पुष्टि करें।',
    '"Democracy may have flaws, yet it is better than all other forms of government." Justify this statement with five strong arguments.',
    NULL, NULL,
    'परिभाषा, जवाबदेह शासन (चीन-भारत अकाल तुलना), बेहतर निर्णय, शांतिपूर्ण मतभेद-निवारण, नागरिक सम्मान और गलती सुधारने का अवसर लिखें।', 'Cover accountability (India vs China famine), quality decisions, peaceful conflict resolution, citizen dignity, and self-correction.',
    NULL, NULL,
    'अब्राहम लिंकन के अनुसार *"लोकतंत्र जनता का, जनता के द्वारा और जनता के लिए शासन है।"* यद्यपि लोकतंत्र में निर्णय में देरी या चुनावी खर्च जैसी कमियाँ हो सकती हैं, फिर भी निम्नलिखित पाँच तर्कों से यह सर्वश्रेष्ठ सिद्ध होता है:

1. **अधिक जवाबदेह शासन प्रणाली:** लोकतांत्रिक सरकार को संसद, स्वतंत्र मीडिया और जनता को उत्तर देना पड़ता है। 1958–61 में अलोकतांत्रिक चीन में 3 करोड़ लोग अकाल से मरे, जबकि लोकतांत्रिक भारत में ऐसा अकाल नहीं पड़ा।
2. **बेहतर निर्णय लेने की संभावना:** लोकतंत्र में व्यापक चर्चा, बहस और परामर्श से निर्णय लिए जाते हैं, जिससे जल्दबाजी या तानाशाही गलतियों का खतरा घटता है।
3. **मतभेदों और टकरावों का शांतिपूर्ण समाधान:** भारत जैसे विविध भाषा, धर्म व जाति वाले देश में लोकतंत्र सबको समान अवसर देता है; यहाँ कोई स्थायी विजेता या पराजित नहीं होता।
4. **नागरिकों के सम्मान में वृद्धि:** राजनीतिक समानता के कारण गरीब और अमीर दोनों का वोट बराबर है। लोग शासक की प्रजा नहीं, बल्कि स्वयं शासक के निर्माता हैं।
5. **अपनी गलती सुधारने का अवसर:** लोकतंत्र में गलतियाँ छिपाई नहीं जा सकतीं। सार्वजनिक आलोचना से या तो शासक निर्णय बदलते हैं या जनता अगले चुनाव में शांतिपूर्ण ढंग से सरकार बदल देती है।', 'As Abraham Lincoln defined, *"Democracy is government of the people, by the people, and for the people."* Despite limitations like delays or electoral expenses, five decisive arguments prove its superiority:

1. **More Accountable Government:** Elected rulers must answer to Parliament, media, and voters. During 1958–61, non-democratic China suffered a famine killing ~3 crore people, while democratic India avoided it through accountability.
2. **Better Quality of Decisions:** Consultation and public debate reduce reckless or autocratic mistakes.
3. **Peaceful Resolution of Differences:** In diverse societies like India, democracy provides peaceful negotiation where no group is a permanent winner or loser.
4. **Enhances Citizen Dignity:** Based on political equality, poor and rich citizens share identical voting power — people are citizens, not subjects.
5. **Room for Self-Correction:** Mistakes cannot stay hidden forever; public scrutiny forces rulers to revise policies or lets voters replace them peacefully.',
    $json$[{"cue_hi":"1. जवाबदेह शासन (1958–61 चीन अकाल बनाम भारत)","cue_en":"1. Accountable rule (India vs 1958–61 China famine)"},{"cue_hi":"2. बहस-परामर्श से बेहतर निर्णय गुणवत्ता","cue_en":"2. Consultation improves decision quality"},{"cue_hi":"3. विविधता में शांतिपूर्ण टकराव-निवारण व नागरिक सम्मान","cue_en":"3. Peaceful conflict resolution & citizen dignity"},{"cue_hi":"4. शांतिपूर्ण ढंग से अपनी गलती सुधारने की अनूठी क्षमता","cue_en":"4. Unique capacity for peaceful self-correction"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भूमिका व अब्राहम लिंकन की सटीक परिभाषा","criterion_en":"Clear introduction with Abraham Lincoln quote"},{"step_no":2,"marks":1.5,"criterion_hi":"जवाबदेह शासन (चीन-भारत अकाल उदाहरण) व निर्णय गुणवत्ता","criterion_en":"Accountability (China-India comparison) and decision quality"},{"step_no":3,"marks":1.5,"criterion_hi":"शांतिपूर्ण टकराव समाधान, नागरिक गरिमा व गलती सुधारने का अवसर","criterion_en":"Conflict resolution, citizen dignity, and room to correct mistakes"},{"step_no":4,"marks":1,"criterion_hi":"संतुलित निष्कर्ष व स्वच्छ बिंदुवार प्रस्तुति","criterion_en":"Balanced conclusion and structured presentation"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-9-SST-CH9 — Constitutional Design & Electoral Politics
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संविधान निर्माण और चुनावी राजनीति",
  "title_en": "30-Second Mindmap: Constitutional Design & Electoral Politics",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-9-root",
    "label_hi": "संविधान और चुनावी राजनीति",
    "label_en": "Constitution & Electoral Politics",
    "subtitle_hi": "सर्वोच्च कानून + स्वतंत्र-निष्पक्ष चुनाव",
    "subtitle_en": "Supreme Law + Free & Fair Elections"
  },
  "branches": [
    {
      "id": "sst9-9-b1",
      "label_hi": "1. दक्षिण अफ्रीका व रंगभेद अंत",
      "label_en": "1. South Africa & End of Apartheid",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-9-b1a",
          "label_hi": "रंगभेद (Apartheid): अश्वेत बहुसंख्यकों से भेदभाव; नेल्सन मंडेला व ANC (28 वर्ष रोबेन द्वीप जेल)",
          "label_en": "Apartheid racial segregation; Nelson Mandela & ANC (28 yrs Robben Island)"
        },
        {
          "id": "sst9-9-b1b",
          "label_hi": "26 अप्रैल 1994: \"इंद्रधनुषी राष्ट्र\" का उदय; 1996 में विश्व का सबसे समावेशी संविधान लागू",
          "label_en": "26 Apr 1994: Rainbow Nation born; 1996 inclusive Constitution"
        }
      ]
    },
    {
      "id": "sst9-9-b2",
      "label_hi": "2. भारतीय संविधान सभा (बिहार गौरव)",
      "label_en": "2. Indian Constituent Assembly",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-9-b2a",
          "label_hi": "जुलाई 1946 गठन (299 सदस्य) | अध्यक्ष: डॉ. राजेन्द्र प्रसाद (सीवान, बिहार) | प्रारूप अध्यक्ष: डॉ. आंबेडकर",
          "label_en": "Formed Jul 1946 (299 members) | President: Dr. Rajendra Prasad (Bihar) | Drafting Chair: Dr. Ambedkar"
        },
        {
          "id": "sst9-9-b2b",
          "label_hi": "अंगीकृत: 26 नवम्बर 1949 (2 वर्ष 11 माह 18 दिन) | लागू: 26 जनवरी 1950 (गणतंत्र दिवस)",
          "label_en": "Adopted: 26 Nov 1949 (2y 11m 18d) | Enforced: 26 Jan 1950 (Republic Day)"
        }
      ]
    },
    {
      "id": "sst9-9-b3",
      "label_hi": "3. प्रस्तावना (संविधान की आत्मा)",
      "label_en": "3. Preamble (Soul of Constitution)",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-9-b3a",
          "label_hi": "हम भारत के लोग: प्रभुत्व-संपन्न, समाजवादी, पंथनिरपेक्ष, लोकतांत्रिक गणराज्य",
          "label_en": "We the People: Sovereign, Socialist, Secular, Democratic Republic"
        },
        {
          "id": "sst9-9-b3b",
          "label_hi": "4 महा-आदर्श: न्याय (सामाजिक-आर्थिक-राजनीतिक), स्वतंत्रता, समता एवं बंधुता",
          "label_en": "4 Core Ideals: Justice, Liberty, Equality, and Fraternity"
        }
      ]
    },
    {
      "id": "sst9-9-b4",
      "label_hi": "4. चुनावी राजनीति व निर्वाचन आयोग",
      "label_en": "4. Electoral Politics & ECI",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-9-b4a",
          "label_hi": "543 लोकसभा व 243 बिहार विधानसभा क्षेत्र; SC/ST आरक्षित सीटें; 18+ मतदाता सूची (EPIC)",
          "label_en": "543 Lok Sabha & 243 Bihar Assembly seats; SC/ST reserved seats; 18+ Voter List"
        },
        {
          "id": "sst9-9-b4b",
          "label_hi": "स्वतंत्र निर्वाचन आयोग (ECI), आदर्श आचार संहिता, EVM-VVPAT व धन-बाहुबल पर रोक",
          "label_en": "Independent ECI, Model Code of Conduct, EVM-VVPAT & curbing money/muscle power"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-9-sec1",
    "order": 1,
    "heading_hi": "1. दक्षिण अफ्रीका में रंगभेद (Apartheid) के विरुद्ध संघर्ष और नया संविधान",
    "heading_en": "1. Struggle Against Apartheid in South Africa and Its New Constitution",
    "analogy_hi": "सोचिए यदि बिहार के किसी स्कूल में नियम बना दिया जाए कि केवल कुछ खास बच्चों को ही कक्षा के अंदर बैठने, पानी पीने और पुस्तकालय जाने की अनुमति होगी, तो वह कितना अन्यायपूर्ण होगा! दक्षिण अफ्रीका में यूरोपीय श्वेत अल्पसंख्यकों ने चमड़ी के रंग के आधार पर ठीक ऐसी ही \"रंगभेद नीति\" चलाई थी, जिसे नेल्सन मंडेला ने समाप्त किया।",
    "analogy_en": "Imagine a Bihar school forbidding most children from sitting inside classrooms or drinking from the handpump based on birth. White European rulers enforced that exact racial segregation — Apartheid — in South Africa until Nelson Mandela defeated it!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "दक्षिण अफ्रीका: रंगभेद से \"इंद्रधनुषी राष्ट्र\" तक का सफर",
      "title_en": "South Africa: From Apartheid to the \"Rainbow Nation\"",
      "caption_hi": "संविधान क्यों चाहिए? — विजेताओं और पूर्व शासकों के बीच स्थायी भरोसा बनाने के लिए!",
      "caption_en": "Why do we need a Constitution? — To build lasting trust between diverse communities!",
      "events": [
        {
          "year": "1948–1989",
          "title_hi": "कठोर रंगभेद (Apartheid) शासन व्यवस्था",
          "title_en": "Strict Apartheid Regime",
          "detail_hi": "अश्वेत (लगभग 3/4 आबादी), रंगीन चमड़ी व भारतीय मूल के लोगों से बस, रेल, स्कूल, अस्पताल व मतदान में नस्लीय भेदभाव।",
          "detail_en": "Blacks (~3/4 population), Coloureds, and Indian-origin citizens faced segregated buses, schools, hospitals, and no voting rights."
        },
        {
          "year": "1950 से",
          "title_hi": "अफ्रीकी नेशनल कांग्रेस (ANC) का जन-संघर्ष",
          "title_en": "Mass Movement Led by African National Congress (ANC)",
          "detail_hi": "ANC के झंडे तले अश्वेत, भारतीय मूल के लोग, मजदूर संघ और कई संवेदनशील श्वेत नागरिक एकजुट हुए।",
          "detail_en": "Umbrella movement uniting Blacks, Indian-origin people, trade unions, and progressive Whites.",
          "highlight": true
        },
        {
          "year": "1964",
          "title_hi": "नेल्सन मंडेला को देशद्रोह में आजीवन कारावास",
          "title_en": "Nelson Mandela Sentenced to Life Imprisonment",
          "detail_hi": "मंडेला व 7 अन्य नेताओं को दक्षिण अफ्रीका की सबसे भयावह जेल \"रोबेन द्वीप\" (Robben Island) में 28 वर्ष रखा गया।",
          "detail_en": "Mandela and 7 leaders spent 28 years in the dreaded Robben Island prison."
        },
        {
          "year": "1990",
          "title_hi": "नेल्सन मंडेला की रिहाई और ANC से प्रतिबंध हटा",
          "title_en": "Release of Nelson Mandela & Lifting of Ban on ANC",
          "detail_hi": "बढ़ते आंदोलन और अंतर्राष्ट्रीय दबाव से झुककर श्वेत सरकार ने भेदभावपूर्ण कानून वापस लिए।",
          "detail_en": "Facing mass protests and global pressure, the white regime repealed discriminatory laws."
        },
        {
          "year": "26 अप्रैल 1994",
          "title_hi": "नए लोकतांत्रिक दक्षिण अफ्रीका का जन्म",
          "title_en": "Birth of Democratic South Africa",
          "detail_hi": "मध्यरात्रि को नया तिरंगा/बहुरंगी ध्वज फहराया गया; नेल्सन मंडेला प्रथम अश्वेत राष्ट्रपति बने।",
          "detail_en": "New multi-coloured flag hoisted at midnight; Nelson Mandela became first Black President.",
          "highlight": true
        },
        {
          "year": "1996",
          "title_hi": "विश्व का सर्वाधिक समावेशी संविधान लागू",
          "title_en": "Most Inclusive Constitution Adopted",
          "detail_hi": "2 वर्षों की बहस से बने संविधान में सभी नस्लों को व्यापक अधिकार व माफी-मेलमिलाप का आदर्श मिला।",
          "detail_en": "Drafted over 2 years, guaranteeing broad rights to all races through forgiveness and reconciliation."
        }
      ]
    },
    "concept_md_hi": "### हमें संविधान की आवश्यकता क्यों होती है? (4 मुख्य कार्य)\nदक्षिण अफ्रीका का अनुभव स्पष्ट करता है कि किसी भी देश में **संविधान (लिखित सर्वोच्च कानून)** चार बुनियादी कार्य करता है:\n1. **आपसी विश्वास और सहयोग:** यह साथ रहने वाले विभिन्न समुदायों के बीच जरूरी भरोसा और समन्वय स्थापित करता है।\n2. **सरकार का गठन व शक्ति-विभाजन:** यह तय करता है कि सरकार कैसे बनेगी और किसे क्या निर्णय लेने का अधिकार होगा।\n3. **सरकार की शक्तियों पर सीमा और नागरिक अधिकार:** यह सरकार के अधिकारों की सीमा तय करता है तथा नागरिकों के मौलिक अधिकारों की रक्षा करता है।\n4. **अच्छे समाज की आकांक्षा:** यह न्यायपूर्ण, समतामूलक और लोकतांत्रिक समाज के निर्माण के आदर्श तय करता है।",
    "concept_md_en": "### Why Do We Need a Constitution? (Four Core Functions)\nSouth Africa’s historic compromise shows that a **Constitution (supreme written law)** performs four vital tasks:\n1. **Trust & Coordination:** Generates the trust needed for diverse communities to live together peacefully.\n2. **Structure of Government:** Specifies how the government is constituted and who holds decision-making authority.\n3. **Limits on Power & Citizen Rights:** Places clear constitutional limits on governmental power and guarantees citizen rights.\n4. **Aspirations of a Good Society:** Expresses the people’s shared vision of justice, equality, and dignity.",
    "exam_tip_hi": "नेल्सन मंडेला की प्रसिद्ध आत्मकथा का नाम परीक्षा में बार-बार आता है — **\"द लॉन्ग वॉक टू फ्रीडम\" (The Long Walk to Freedom)**!",
    "exam_tip_en": "High-frequency exam fact: Nelson Mandela’s famous autobiography is **\"The Long Walk to Freedom\"**!",
    "glossary_terms": [
      {
        "term_hi": "रंगभेद (Apartheid)",
        "term_en": "Apartheid",
        "pronunciation_hi": "रं-ग-भे-द",
        "definition_hi": "दक्षिण अफ्रीका में यूरोपीय श्वेत शासन द्वारा चमड़ी के रंग के आधार पर लागू की गई आधिकारिक नस्लीय भेदभाव व्यवस्था।",
        "definition_en": "Official system of racial discrimination and segregation enforced by white rulers in South Africa."
      },
      {
        "term_hi": "संविधान (Constitution)",
        "term_en": "Constitution",
        "pronunciation_hi": "सं-वि-धा-न",
        "definition_hi": "देश का सर्वोच्च लिखित कानून जो नागरिकों व सरकार के अधिकारों, कर्तव्यों तथा शासन की संरचना को तय करता है।",
        "definition_en": "Supreme written law of a country determining the structure of government and citizen rights."
      }
    ],
    "quick_check": {
      "q_hi": "नेल्सन मंडेला को 28 वर्षों तक किस द्वीप की जेल में कैद रखा गया था और वे राष्ट्रपति कब बने?",
      "q_en": "On which prison island was Nelson Mandela jailed for 28 years, and when did he become President?",
      "answer_hi": "उन्हें **रोबेन द्वीप (Robben Island)** की जेल में रखा गया था और वे **26 अप्रैल 1994** के बाद दक्षिण अफ्रीका के प्रथम अश्वेत राष्ट्रपति बने।",
      "answer_en": "He was imprisoned on **Robben Island** and became South Africa’s first Black President in **1994**."
    }
  },
  {
    "id": "sst9-9-sec2",
    "order": 2,
    "heading_hi": "2. भारतीय संविधान सभा (बिहार का गौरव) और संविधान की प्रस्तावना",
    "heading_en": "2. Indian Constituent Assembly (Pride of Bihar) and the Preamble",
    "analogy_hi": "बिहार के हर विद्यार्थी के लिए यह अत्यंत गर्व की बात है कि स्वतंत्र भारत का संविधान बनाने वाली संविधान सभा के स्थायी अध्यक्ष हमारे बिहार (जीरादेई, सीवान) के सपूत **डॉ. राजेन्द्र प्रसाद** थे, और प्रारूप समिति के अध्यक्ष महामानव **डॉ. भीमराव आंबेडकर** थे!",
    "analogy_en": "Every student in Bihar takes immense pride that the Permanent President of India’s Constituent Assembly was Bihar’s own son **Dr. Rajendra Prasad** (Ziradei, Siwan), working alongside Drafting Committee Chairman **Dr. B.R. Ambedkar**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय संविधान निर्माण व प्रस्तावना के प्रमुख आदर्श (1946–1950)",
      "title_en": "Architecture of India’s Constituent Assembly & Preamble (1946–1950)",
      "caption_hi": "अंगीकृत: 26 नवम्बर 1949 (संविधान दिवस) · पूर्णतः लागू: 26 जनवरी 1950 (गणतंत्र दिवस)",
      "caption_en": "Adopted: 26 Nov 1949 (Constitution Day) · Enforced: 26 Jan 1950 (Republic Day)",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 140,
          "y": 10,
          "width": 360,
          "height": 38,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 34,
          "text_hi": "भारतीय संविधान सभा (जुलाई 1946 · 299 सदस्य)",
          "text_en": "Indian Constituent Assembly (Jul 1946 · 299 Members)",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 230,
          "y1": 48,
          "x2": 155,
          "y2": 74,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 48,
          "x2": 485,
          "y2": 74,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 76,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 98,
          "text_hi": "प्रमुख निर्माता एवं ऐतिहासिक तिथियाँ",
          "text_en": "Key Architects & Historic Dates",
          "fill": "#065F46",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 118,
          "text_hi": "अध्यक्ष: डॉ. राजेन्द्र प्रसाद (बिहार) | प्रारूप: डॉ. आंबेडकर",
          "text_en": "President: Dr. Rajendra Prasad | Draft: Dr. Ambedkar",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 138,
          "text_hi": "समय: 2 वर्ष 11 माह 18 दिन · 114 दिन बहस · 26 Jan 1950 लागू",
          "text_en": "Time: 2y 11m 18d · 114 days debate · Enforced 26 Jan 1950",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 76,
          "width": 292,
          "height": 84,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 98,
          "text_hi": "प्रेरणा स्रोत (संविधान के दर्शन)",
          "text_en": "Global & National Inspirations",
          "fill": "#92400E",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 118,
          "text_hi": "फ्रांस (स्वतंत्रता-समता-बंधुता) | ब्रिटेन (संसद)",
          "text_en": "France (Liberty-Equality-Fraternity) | UK (Parliament)",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 138,
          "text_hi": "अमेरिका (मौलिक अधिकार) | रूस (सामाजिक-आर्थिक न्याय)",
          "text_en": "USA (Bill of Rights) | Russia (Social-Economic Justice)",
          "fill": "#92400E",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 176,
          "width": 604,
          "height": 82,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 198,
          "text_hi": "संविधान की प्रस्तावना (उद्देशिका) — संविधान की आत्मा",
          "text_en": "Preamble of the Constitution — Soul of the Constitution",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 222,
          "text_hi": "प्रभुत्व-संपन्न · समाजवादी · पंथनिरपेक्ष · लोकतांत्रिक · गणराज्य",
          "text_en": "Sovereign · Socialist · Secular · Democratic · Republic",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 244,
          "text_hi": "नागरिक संकल्प: न्याय (सामाजिक, आर्थिक, राजनीतिक) · स्वतंत्रता · समता · बंधुता",
          "text_en": "Citizen Ideals: Justice (Social, Economic, Political) · Liberty · Equality · Fraternity",
          "fill": "#4C1D95",
          "fontSize": 10.5,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### भारतीय संविधान निर्माण के ऐतिहासिक पड़ाव\n- **1928 की मोतीलाल नेहरू रिपोर्ट** और **1931 के कराची कांग्रेस अधिवेशन** में ही स्वतंत्र भारत के संविधान में सार्वभौमिक वयस्क मताधिकार, स्वतंत्रता और अल्पसंख्यक अधिकारों की रूपरेखा तय हो गई थी।\n- **संविधान सभा:** जुलाई 1946 में चुनाव हुए; पहली बैठक **9 दिसम्बर 1946** को हुई (अस्थायी अध्यक्ष: बिहार के **डॉ. सच्चिदानंद सिन्हा**; स्थायी अध्यक्ष: **डॉ. राजेन्द्र प्रसाद**)। विभाजन के बाद भारतीय संविधान सभा में **299 सदस्य** थे।\n- **प्रारूप समिति (Drafting Committee):** अध्यक्ष **डॉ. भीमराव आंबेडकर** ने संविधान का मसौदा तैयार किया। कुल **114 दिनों** की गंभीर बहस के बाद **26 नवम्बर 1949** को संविधान अंगीकृत हुआ और **26 जनवरी 1950** को पूर्णतः लागू हुआ (26 जनवरी 1930 के \"पूर्ण स्वराज दिवस\" की स्मृति में)।\n\n### प्रस्तावना के प्रमुख शब्दों का अर्थ\n- **प्रभुत्व-संपन्न (Sovereign):** भारत अपने आंतरिक व बाहरी फैसले लेने में पूर्णतः स्वतंत्र है।\n- **पंथनिरपेक्ष (Secular):** राज्य का कोई आधिकारिक धर्म नहीं; सभी धर्मों को समान सम्मान।\n- **गणराज्य (Republic):** राष्ट्र का प्रमुख (राष्ट्रपति) वंशानुगत राजा नहीं, बल्कि जनता द्वारा अप्रत्यक्ष रूप से निर्वाचित होता है।",
    "concept_md_en": "### Historic Milestones of India’s Constitution-Making\n- Both the **1928 Motilal Nehru Report** and the **1931 Karachi Congress Resolution** pledged universal adult franchise, liberty, and minority protection well before independence.\n- **Constituent Assembly:** Elected in July 1946; first met on **9 December 1946** (Interim President: **Dr. Sachchidananda Sinha** of Bihar; Permanent President: **Dr. Rajendra Prasad** of Bihar). After Partition, it had **299 members**.\n- **Drafting Committee:** Chaired by **Dr. B.R. Ambedkar**. After **114 days** of debate (preserved in 12 bulky volumes of *Constituent Assembly Debates*), the Constitution was adopted on **26 November 1949** and enforced on **26 January 1950** (honouring 26 Jan 1930 Purna Swaraj Day).\n\n### Key Preamble Terms\n- **Sovereign:** India is completely free to make internal and external decisions.\n- **Secular:** The state has no official religion and treats all faiths with equal respect.\n- **Republic:** The Head of State (President) is elected, never a hereditary monarch.",
    "exam_tip_hi": "ध्यान दें: संविधान सभा के अस्थायी अध्यक्ष (**डॉ. सच्चिदानंद सिन्हा**) और स्थायी अध्यक्ष (**डॉ. राजेन्द्र प्रसाद**) — दोनों ही बिहार के गौरव थे! तथा प्रस्तावना में **\"समाजवादी\" व \"पंथनिरपेक्ष\"** शब्द **42वें संशोधन (1976)** द्वारा जोड़े गए।",
    "exam_tip_en": "Bihar pride & exam hit: Both Interim President (**Dr. Sachchidananda Sinha**) and Permanent President (**Dr. Rajendra Prasad**) hailed from Bihar! Also note **Socialist** and **Secular** were added by the **42nd Amendment (1976)**.",
    "glossary_terms": [
      {
        "term_hi": "पंथनिरपेक्ष (Secular)",
        "term_en": "Secular",
        "pronunciation_hi": "पं-थ-नि-र-पे-क्ष",
        "definition_hi": "नागरिकों को किसी भी धर्म को मानने की पूरी स्वतंत्रता और सरकार द्वारा सभी धर्मों के साथ समान व्यवहार।",
        "definition_en": "Complete freedom for citizens to follow any faith, with the state treating all religions equally."
      },
      {
        "term_hi": "संविधान संशोधन",
        "term_en": "Constitutional Amendment",
        "pronunciation_hi": "सं-वि-धा-न सं-शो-ध-न",
        "definition_hi": "बदलते समय और समाज की जरूरतों के अनुसार देश की संसद द्वारा संविधान में किया जाने वाला औपचारिक परिवर्तन।",
        "definition_en": "Formal change made to the Constitution by Parliament to keep pace with changing times."
      },
      {
        "term_hi": "गणराज्य (Republic)",
        "term_en": "Republic",
        "pronunciation_hi": "ग-ण-रा-ज्य",
        "definition_hi": "ऐसी शासन व्यवस्था जिसमें राष्ट्र का सर्वोच्च प्रमुख (राष्ट्रपति) वंशानुगत न होकर जनता द्वारा चुना जाता है।",
        "definition_en": "Form of state where the head of state (President) is elected rather than hereditary."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय संविधान कब अंगीकृत हुआ और कब पूर्णतः लागू किया गया?",
      "q_en": "When was the Indian Constitution adopted and when was it enforced?",
      "answer_hi": "अंगीकृत: **26 नवम्बर 1949** · पूर्णतः लागू: **26 जनवरी 1950**।",
      "answer_en": "Adopted: **26 November 1949** · Enforced: **26 January 1950**."
    }
  },
  {
    "id": "sst9-9-sec3",
    "order": 3,
    "heading_hi": "3. चुनावी राजनीति: निर्वाचन क्षेत्र, आरक्षित सीटें और संपूर्ण चुनाव चक्र",
    "heading_en": "3. Electoral Politics: Constituencies, Reserved Seats & Election Cycle",
    "analogy_hi": "जब बिहार में विधानसभा या पंचायत चुनाव होते हैं, तो गाँव के सरकारी स्कूल में मतदान केंद्र (बूथ) बनता है, मतदाता पर्ची व पहचान पत्र लेकर लोग कतार में खड़े होकर EVM का बटन दबाते हैं और VVPAT पर्ची देखकर संतुष्ट होते हैं। आइए इस पूरी लोकतांत्रिक चुनाव प्रक्रिया के 6 चरण समझें!",
    "analogy_en": "During Bihar Assembly or Panchayat elections, the village government school becomes a polling booth where voters queue with Voter ID cards, press the EVM button, and verify the VVPAT slip. Let us trace all 6 steps of India’s election cycle!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "भारत में लोकतांत्रिक चुनाव प्रक्रिया के 6 चरण",
      "title_en": "Six Stages of the Indian Democratic Election Cycle",
      "caption_hi": "लोकसभा: 543 निर्वाचन क्षेत्र · बिहार विधानसभा: 243 निर्वाचन क्षेत्र",
      "caption_en": "Lok Sabha: 543 constituencies · Bihar Vidhan Sabha: 243 constituencies",
      "direction": "TB",
      "steps": [
        {
          "id": "e1",
          "label_hi": "1. निर्वाचन क्षेत्र व आरक्षित सीटें",
          "label_en": "1. Constituencies & Reserved Seats",
          "detail_hi": "जनसंख्या आधार पर क्षेत्र विभाजन; कमजोर वर्गों हेतु SC (84) व ST (47) लोकसभा सीटें आरक्षित",
          "detail_en": "Population-based territorial constituencies; Lok Sabha reserves 84 SC and 47 ST seats",
          "accent": "indigo"
        },
        {
          "id": "e2",
          "label_hi": "2. मतदाता सूची (Electoral Roll) व EPIC कार्ड",
          "label_en": "2. Voters List (Electoral Roll) & EPIC",
          "detail_hi": "18 वर्ष या अधिक आयु के सभी नागरिकों का नाम पंजीकृत (सार्वभौमिक वयस्क मताधिकार)",
          "detail_en": "Every citizen aged 18+ enrolled regardless of caste, gender, or wealth",
          "accent": "emerald"
        },
        {
          "id": "e3",
          "label_hi": "3. नामांकन (Nomination) व शपथ-पत्र",
          "label_en": "3. Nomination & Legal Affidavit",
          "detail_hi": "लोकसभा/विधानसभा लड़ने हेतु न्यूनतम आयु 25 वर्ष; संपत्ति, शिक्षा व आपराधिक मामलों की घोषणा अनिवार्य",
          "detail_en": "Minimum age 25 yrs; mandatory legal affidavit declaring assets, education, and pending cases",
          "accent": "amber"
        },
        {
          "id": "e4",
          "label_hi": "4. चुनाव अभियान व आदर्श आचार संहिता",
          "label_en": "4. Election Campaign & Model Code of Conduct",
          "detail_hi": "लगभग 2 सप्ताह प्रचार (घोषणा-पत्र व नारे); धर्मस्थल, सरकारी वाहन या रिश्वत का प्रयोग वर्जित",
          "detail_en": "2-week campaign with manifestos; strict ban on bribes, religious appeals, or state machinery misuse",
          "accent": "indigo"
        },
        {
          "id": "e5",
          "label_hi": "5. मतदान (Polling) — EVM व VVPAT",
          "label_en": "5. Polling via EVM & VVPAT",
          "detail_hi": "गुप्त मतदान; उंगली पर अमिट स्याही; EVM बटन दबाने पर VVPAT स्क्रीन पर 7 सेकंड तक पर्ची दिखती है",
          "detail_en": "Secret ballot with indelible ink; EVM + VVPAT shows paper verification slip for 7 seconds",
          "accent": "emerald"
        },
        {
          "id": "e6",
          "label_hi": "6. मतगणना (Counting) और परिणाम घोषणा",
          "label_en": "6. Counting & Result Declaration",
          "detail_hi": "सभी उम्मीदवारों के एजेंटों की मौजूदगी में EVM खुलती है; सर्वाधिक मत पाने वाला (FPTP) विजेता घोषित",
          "detail_en": "EVMs counted before candidate agents; highest vote-getter (First Past the Post) wins",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "e1",
          "to": "e2",
          "label_hi": "मतदाता पंजीकरण",
          "label_en": "Enrolment"
        },
        {
          "from": "e2",
          "to": "e3",
          "label_hi": "उम्मीदवारी",
          "label_en": "Filing"
        },
        {
          "from": "e3",
          "to": "e4",
          "label_hi": "प्रचार अवधि",
          "label_en": "Campaign"
        },
        {
          "from": "e4",
          "to": "e5",
          "label_hi": "मतदान दिवस",
          "label_en": "Poll Day"
        },
        {
          "from": "e5",
          "to": "e6",
          "label_hi": "परिणाम",
          "label_en": "Result"
        }
      ]
    },
    "concept_md_hi": "### आम चुनाव, उपचुनाव और मध्यावधि चुनाव में अंतर\n- **आम चुनाव (General Election):** हर 5 वर्ष बाद सभी निर्वाचन क्षेत्रों में एक साथ (या चरणों में) होने वाले नियमित चुनाव।\n- **उपचुनाव (By-Election):** किसी एक सांसद या विधायक के निधन या त्यागपत्र से खाली हुई **केवल एक सीट** के लिए होने वाला चुनाव।\n- **मध्यावधि चुनाव (Mid-Term Election):** यदि लोकसभा या विधानसभा अपना 5 वर्ष का कार्यकाल पूरा होने से पहले ही भंग हो जाए, तो पूरे सदन के लिए समय से पहले होने वाला चुनाव।\n\n### आरक्षित निर्वाचन क्षेत्र क्यों बनाए गए?\nसंविधान निर्माताओं को चिंता थी कि खुले चुनावी मुकाबले में संसाधनहीन **अनुसूचित जाति (SC)** और **अनुसूचित जनजाति (ST)** के उम्मीदवार हार सकते हैं। इसलिए उनके प्रतिनिधित्व की गारंटी हेतु लोकसभा में **84 SC** और **47 ST** सीटें आरक्षित हैं (बिहार में पंचायती राज व नगर निकायों में महिलाओं को **50% आरक्षण** प्राप्त है)।",
    "concept_md_en": "### General Election vs By-Election vs Mid-Term Election\n- **General Election:** Regular election held across all constituencies every 5 years.\n- **By-Election:** Held strictly for **one constituency** to fill a vacancy caused by death or resignation of a member.\n- **Mid-Term Election:** Held across the entire house if Lok Sabha or Vidhan Sabha is dissolved before completing its 5-year term.\n\n### Why Were Reserved Constituencies Created?\nTo ensure weaker sections are never shut out of Parliament by wealthier candidates, the Constitution reserves **84 SC** and **47 ST** seats in the Lok Sabha (and Bihar reserves **50% seats for women** in Panchayati Raj and Urban Local Bodies).",
    "exam_tip_hi": "आयु सीमा का पक्का अंतर याद रखें: **मतदान (Vote) की न्यूनतम आयु = 18 वर्ष** (61वें संशोधन 1989 से 21 से घटाकर 18 की गई), जबकि **लोकसभा/विधानसभा चुनाव लड़ने की न्यूनतम आयु = 25 वर्ष**!",
    "exam_tip_en": "Never mix these ages: **Minimum Voting Age = 18 years** (lowered from 21 via 61st Amendment 1989), while **Minimum Age to contest Lok Sabha/Vidhan Sabha = 25 years**!",
    "glossary_terms": [
      {
        "term_hi": "निर्वाचन क्षेत्र (Constituency)",
        "term_en": "Electoral Constituency",
        "pronunciation_hi": "नि-र्वा-च-न क्षे-त्र",
        "definition_hi": "चुनाव के उद्देश्य से देश या राज्य को जनसंख्या के आधार पर बाँटा गया भौगोलिक क्षेत्र जहाँ से एक प्रतिनिधि चुना जाता है।",
        "definition_en": "Geographical area carved on population basis from which voters elect one representative."
      },
      {
        "term_hi": "आदर्श आचार संहिता",
        "term_en": "Model Code of Conduct",
        "pronunciation_hi": "आ-द-र्श आ-चा-र सं-हि-ता",
        "definition_hi": "चुनाव की घोषणा होते ही सभी दलों व उम्मीदवारों पर लागू नियमों की संहिता ताकि प्रचार निष्पक्ष व शांतिपूर्ण रहे।",
        "definition_en": "Set of norms binding all parties and candidates during campaigns to keep elections fair and peaceful."
      },
      {
        "term_hi": "ई.वी.एम. एवं वी.वी.पैट (EVM & VVPAT)",
        "term_en": "EVM & VVPAT",
        "pronunciation_hi": "ई-वी-ए-म ए-वं वी-वी-पै-ट",
        "definition_hi": "इलेक्ट्रॉनिक वोटिंग मशीन (EVM) जिससे वोट दर्ज होता है और वोटर वेरिफाइड पेपर ऑडिट ट्रेल (VVPAT) जो मतदाता को पर्ची दिखाकर पुष्टि करता है।",
        "definition_en": "Electronic Voting Machine recording ballots paired with VVPAT printer showing a 7-second verification paper slip."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में लोकसभा के कुल कितने निर्वाचित क्षेत्र हैं और बिहार विधानसभा में कितनी सीटें हैं?",
      "q_en": "How many elected constituencies are in India’s Lok Sabha and Bihar’s Vidhan Sabha?",
      "answer_hi": "लोकसभा में **543** निर्वाचित क्षेत्र तथा बिहार विधानसभा में **243** सीटें हैं।",
      "answer_en": "**543** elected constituencies in Lok Sabha and **243** seats in Bihar Vidhan Sabha."
    }
  },
  {
    "id": "sst9-9-sec4",
    "order": 4,
    "heading_hi": "4. स्वतंत्र निर्वाचन आयोग (ECI) तथा स्वतंत्र-निष्पक्ष चुनाव की चुनौतियाँ",
    "heading_en": "4. Independent Election Commission (ECI) & Challenges to Free Elections",
    "analogy_hi": "क्रिकेट मैच में यदि अंपायर किसी एक टीम का खिलाड़ी हो तो मैच कभी निष्पक्ष नहीं हो सकता। ठीक वैसे ही लोकतंत्र के चुनाव में **भारत निर्वाचन आयोग (ECI)** एक स्वतंत्र व निष्पक्ष अंपायर है — जो सत्ताधारी प्रधानमंत्री या मुख्यमंत्री पर भी नियम तोड़ने पर कार्रवाई कर सकता है!",
    "analogy_en": "A cricket match cannot be fair if the umpire plays for one team. Likewise, the **Election Commission of India (ECI)** serves as an independent umpire empowered to enforce rules even against ruling ministers!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत निर्वाचन आयोग (ECI) की शक्तियाँ बनाम चुनावी चुनौतियाँ व सुधार",
      "title_en": "Powers of Election Commission of India vs Electoral Challenges & Reforms",
      "headers_hi": [
        "निर्वाचन आयोग की प्रमुख शक्तियाँ",
        "स्वतंत्र चुनाव की चुनौतियाँ",
        "सुधार के उपाय"
      ],
      "headers_en": [
        "Key Powers of ECI",
        "Challenges to Free Polls",
        "Reform Measures"
      ],
      "rows": [
        {
          "cells_hi": [
            "चुनाव अधिसूचना से परिणाम घोषणा तक हर चरण का पूर्ण संचालन व नियंत्रण।",
            "धनबल का बढ़ता प्रभाव (अमीर उम्मीदवारों को अनुचित लाभ)।",
            "चुनावी खर्च की सख्त सीमा और ऑनलाइन व्यय निगरानी।"
          ],
          "cells_en": [
            "Full control over every step from notification to result declaration.",
            "Growing money power giving wealthier candidates an unfair edge.",
            "Strict spending caps and transparent expense auditing."
          ]
        },
        {
          "cells_hi": [
            "आदर्श आचार संहिता लागू करना तथा उल्लंघन पर दल/उम्मीदवार को दंडित करना।",
            "आपराधिक पृष्ठभूमि व बाहुबल वाले उम्मीदवारों को टिकट।",
            "सर्वोच्च न्यायालय के आदेश से अनिवार्य आपराधिक-संपत्ति शपथ-पत्र।"
          ],
          "cells_en": [
            "Enforces Model Code of Conduct and punishes violators.",
            "Candidates with criminal records and muscle power.",
            "Mandatory legal affidavit of criminal cases and assets."
          ]
        },
        {
          "cells_hi": [
            "चुनाव ड्यूटी के दौरान सरकारी अधिकारी सरकार के नहीं, बल्कि आयोग के अधीन रहते हैं।",
            "राजनीतिक दलों के भीतर परिवारवाद (वंशवाद) का प्रभाव।",
            "आंतरिक दलीय लोकतंत्र और युवा-महिला भागीदारी बढ़ाना।"
          ],
          "cells_en": [
            "Government officers on poll duty report solely to ECI, not ministers.",
            "Dynastic politics inside major political parties.",
            "Strengthening internal party democracy and youth representation."
          ]
        },
        {
          "cells_hi": [
            "बूथ कैप्चरिंग या धांधली की शिकायत पर किसी केंद्र पर पुनर्मतदान (Re-poll) का आदेश।",
            "छोटे दलों व निर्दलीय उम्मीदवारों के लिए समान अवसर की कमी।",
            "EVM-VVPAT, NOTA विकल्प व जागरूक मतदाता अभियान (SVEEP)।"
          ],
          "cells_en": [
            "Can order re-polling at any booth facing rigging or booth capturing.",
            "Smaller parties and independents face huge resource disadvantages.",
            "EVM-VVPAT, NOTA button, and voter awareness drives (SVEEP)."
          ]
        }
      ]
    },
    "concept_md_hi": "### भारत में चुनाव लोकतांत्रिक हैं — 3 ठोस प्रमाण\n1. **स्वतंत्र निर्वाचन आयोग:** मुख्य चुनाव आयुक्त (CEC) की नियुक्ति राष्ट्रपति करते हैं, पर नियुक्ति के बाद वे राष्ट्रपति या सरकार के प्रति जवाबदेह नहीं होते — उन्हें हटाना लगभग असंभव है।\n2. **जनता की उत्साही भागीदारी:** पश्चिमी देशों के विपरीत भारत में गरीब, ग्रामीण और वंचित वर्ग के लोग (बिहार सहित) अमीरों की तुलना में अधिक उत्साह से मतदान करते हैं।\n3. **चुनावी नतीजों की सहज स्वीकृति:** भारत में लगभग हर दूसरे चुनाव में सत्ताधारी दल हारते हैं और बिना किसी हिंसा के शांतिपूर्ण सत्ता हस्तांतरण स्वीकार करते हैं।\n\n### प्रसिद्ध भारतीय चुनावी नारे (पाठ्यपुस्तक संदर्भ)\n- **गरीबी हटाओ (1971):** इंदिरा गाँधी (कांग्रेस पार्टी)।\n- **लोकतंत्र बचाओ (1977):** जयप्रकाश नारायण (बिहार) के नेतृत्व में जनता पार्टी।\n- **जमीन जोतने वाले को (1977):** वाम मोर्चा (पश्चिम बंगाल)।\n- **तेलुगु स्वाभिमान की रक्षा (1983):** एन.टी. रामाराव (तेलुगु देशम पार्टी, आंध्र प्रदेश)।",
    "concept_md_en": "### Three Proofs That Indian Elections Are Democratic\n1. **Independent Election Commission:** Though appointed by the President, the Chief Election Commissioner (CEC) is not answerable to the government and enjoys near-complete security of tenure.\n2. **High Popular Participation:** Unlike Western nations, poor, rural, and marginalized voters in India (including Bihar) vote in higher proportions than the wealthy.\n3. **Acceptance of Election Outcomes:** Ruling parties routinely lose elections in India and accept peaceful transfer of power.\n\n### Famous Slogans in Indian Electoral History\n- **Garibi Hatao (1971):** Indira Gandhi (Congress).\n- **Save Democracy (1977):** Janata Party inspired by Bihar’s Jayaprakash Narayan.\n- **Land to the Tiller (1977):** Left Front (West Bengal).\n- **Protect the Self-Respect of the Telugus (1983):** N.T. Rama Rao (TDP, Andhra Pradesh).",
    "exam_tip_hi": "बिहार के लोकनायक **जयप्रकाश नारायण (JP)** से जुड़ा 1977 का नारा **\"लोकतंत्र बचाओ\" (Save Democracy)** और 1971 का **\"गरीबी हटाओ\"** — दोनों BSEB कक्षा 9 में सबसे अधिक पूछे जाते हैं!",
    "exam_tip_en": "Lock the famous slogans: **1971 Garibi Hatao (Indira Gandhi)** and **1977 Save Democracy (Janata Party / Jayaprakash Narayan)**!",
    "glossary_terms": [
      {
        "term_hi": "मुख्य चुनाव आयुक्त (CEC)",
        "term_en": "Chief Election Commissioner",
        "pronunciation_hi": "मु-ख्य चु-ना-व आ-यु-क्त",
        "definition_hi": "भारत निर्वाचन आयोग का प्रमुख, जिसकी नियुक्ति राष्ट्रपति करते हैं पर जिसे न्यायपालिका जैसी संवैधानिक स्वतंत्रता प्राप्त है।",
        "definition_en": "Head of the Election Commission of India enjoying constitutional independence similar to the judiciary."
      },
      {
        "term_hi": "नोटा (NOTA)",
        "term_en": "None Of The Above (NOTA)",
        "pronunciation_hi": "नो-टा",
        "definition_hi": "EVM पर उपलब्ध अंतिम बटन जिससे मतदाता सभी उम्मीदवारों को अस्वीकार करने का अपना लोकतांत्रिक मत दर्ज कर सकता है।",
        "definition_en": "Last option on the EVM enabling voters to formally reject all contesting candidates."
      }
    ],
    "quick_check": {
      "q_hi": "1977 के लोकसभा चुनाव में जनता पार्टी का प्रमुख नारा क्या था?",
      "q_en": "What was the Janata Party’s main slogan in the 1977 Lok Sabha election?",
      "answer_hi": "**\"लोकतंत्र बचाओ\" (Save Democracy)**।",
      "answer_en": "**\"Save Democracy\"** (Loktantra Bachao)."
    }
  },
  {
    "id": "sst9-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार *लोकतांत्रिक राजनीति भाग-1* के \"संविधान निर्माण\" और \"चुनावी राजनीति\" अध्यायों के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के स्पष्ट व सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Complete answers to SCERT Bihar Class 9 Democratic Politics exercises on Constitutional Design and Electoral Politics are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 9)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 9)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारतीय संविधान सभा के स्थायी अध्यक्ष कौन थे?",
            "डॉ. राजेन्द्र प्रसाद (बिहार के जीरादेई, सीवान में जन्म)।"
          ],
          "cells_en": [
            "Who was the Permanent President of India’s Constituent Assembly?",
            "Dr. Rajendra Prasad (born at Ziradei, Siwan, Bihar)."
          ]
        },
        {
          "cells_hi": [
            "संविधान की प्रारूप समिति (Drafting Committee) के अध्यक्ष कौन थे?",
            "डॉ. भीमराव आंबेडकर (संविधान के जनक)।"
          ],
          "cells_en": [
            "Who chaired the Constitution’s Drafting Committee?",
            "Dr. B.R. Ambedkar (Architect of the Indian Constitution)."
          ]
        },
        {
          "cells_hi": [
            "भारत में संविधान निर्माण में कुल कितना समय लगा?",
            "2 वर्ष, 11 महीने और 18 दिन।"
          ],
          "cells_en": [
            "How long did it take to frame India’s Constitution?",
            "2 years, 11 months, and 18 days."
          ]
        },
        {
          "cells_hi": [
            "भारत में मतदाता बनने की न्यूनतम आयु कितनी है?",
            "18 वर्ष (सार्वभौमिक वयस्क मताधिकार)।"
          ],
          "cells_en": [
            "What is the minimum voting age in India?",
            "18 years (Universal Adult Franchise)."
          ]
        },
        {
          "cells_hi": [
            "\"गरीबी हटाओ\" का नारा किस चुनाव और किस नेता ने दिया था?",
            "1971 के लोकसभा चुनाव में इंदिरा गाँधी ने।"
          ],
          "cells_en": [
            "Who gave the \"Garibi Hatao\" slogan and in which election?",
            "Indira Gandhi in the 1971 Lok Sabha election."
          ]
        },
        {
          "cells_hi": [
            "ई.वी.एम. (EVM) का पूर्ण रूप क्या है?",
            "इलेक्ट्रॉनिक वोटिंग मशीन (Electronic Voting Machine)।"
          ],
          "cells_en": [
            "What is the full form of EVM?",
            "Electronic Voting Machine."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: संविधान की प्रस्तावना को \"संविधान की आत्मा\" क्यों कहा जाता है?**\n- **उत्तर:** प्रस्तावना में संविधान के मूल दर्शन और आदर्श संक्षेप में दर्ज हैं। यह घोषित करती है कि शासन का स्रोत स्वयं \"हम भारत के लोग\" हैं और भारत एक प्रभुत्व-संपन्न, समाजवादी, पंथनिरपेक्ष, लोकतांत्रिक गणराज्य है जो सभी नागरिकों को न्याय, स्वतंत्रता, समता और बंधुता सुनिश्चित करता है। यह किसी भी कानून की कसौटी है।\n\n**प्रश्न 2: आदर्श आचार संहिता (Model Code of Conduct) के मुख्य नियम क्या हैं?**\n- **उत्तर:** चुनाव प्रचार के दौरान कोई भी दल या उम्मीदवार (1) किसी धर्मस्थल का चुनाव प्रचार के लिए उपयोग नहीं कर सकता, (2) सरकारी वाहन, विमान या अधिकारियों का चुनावी इस्तेमाल नहीं कर सकता, और (3) चुनाव की घोषणा के बाद मंत्री किसी नई बड़ी योजना का शिलान्यास या लोकलुभावन घोषणा नहीं कर सकते।\n\n**प्रश्न 3: भारतीय संविधान आज भी क्यों स्वीकार्य है?**\n- **उत्तर:** क्योंकि संविधान सभा ने पूरे देश के हर क्षेत्र, जाति और समुदाय का प्रतिनिधित्व किया, सभी निर्णय सहमति व खुली बहस से लिए गए तथा संविधान में समय के अनुसार संशोधन की लचीली व्यवस्था है।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: Why is the Preamble called the \"Soul of the Constitution\"?**\n- **Answer:** The Preamble summarizes the philosophy and guiding values of the entire Constitution — declaring popular sovereignty (\"We the People\") and committing India to Sovereign, Socialist, Secular, Democratic Republic ideals alongside Justice, Liberty, Equality, and Fraternity.\n\n**Q2: State the main rules of the Model Code of Conduct.**\n- **Answer:** No party or candidate may (1) use places of worship for campaigning, (2) misuse government vehicles, aircraft, or officials for elections, or (3) lay foundation stones or announce new major schemes once elections are declared.\n\n**Q3: Why is the Indian Constitution still respected after over seven decades?**\n- **Answer:** Because the Constituent Assembly represented every region and community, debated transparently to reach broad consensus, and included constitutional amendments to adapt with changing times.",
    "exam_tip_hi": "याद रखें: **\"1928 नेहरू रिपोर्ट\"** के अध्यक्ष **मोतीलाल नेहरू** थे (जवाहरलाल नेहरू नहीं)! यह OMR का बड़ा जाल है।",
    "exam_tip_en": "Avoid this classic OMR trap: The **1928 Nehru Report** was drafted by **Motilal Nehru** (not Jawaharlal Nehru)!",
    "glossary_terms": [
      {
        "term_hi": "उपचुनाव (By-Election)",
        "term_en": "By-Election",
        "pronunciation_hi": "उ-प-चु-ना-व",
        "definition_hi": "किसी प्रतिनिधि के निधन या त्यागपत्र से रिक्त हुई एक सीट को भरने हेतु आयोजित चुनाव।",
        "definition_en": "Election held for a single constituency vacated by death or resignation."
      },
      {
        "term_hi": "शपथ-पत्र (Affidavit)",
        "term_en": "Candidate Affidavit",
        "pronunciation_hi": "श-प-थ-प-त्र",
        "definition_hi": "नामांकन के समय उम्मीदवार द्वारा अपनी संपत्ति, देनदारी, शैक्षणिक योग्यता और लंबित आपराधिक मुकदमों की कानूनी घोषणा।",
        "definition_en": "Mandatory legal declaration by candidates disclosing assets, liabilities, education, and pending criminal cases."
      }
    ],
    "quick_check": {
      "q_hi": "संविधान सभा की पहली बैठक 9 दिसम्बर 1946 को किसकी अस्थायी अध्यक्षता में हुई थी?",
      "q_en": "Under whose interim presidency did the Constituent Assembly hold its first sitting on 9 Dec 1946?",
      "answer_hi": "बिहार के महान विद्वान **डॉ. सच्चिदानंद सिन्हा** की अस्थायी अध्यक्षता में।",
      "answer_en": "Under Interim President **Dr. Sachchidananda Sinha** of Bihar."
    }
  },
  {
    "id": "sst9-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "वार्षिक परीक्षा में संविधान निर्माण और चुनावी राजनीति दोनों से 1-अंकीय OMR तथा 2M/5M प्रश्न निश्चित रूप से आते हैं — नीचे दिए गए मॉडल बैंक से शत-प्रतिशत अंक पक्के करें।",
    "analogy_en": "Constitutional Design and Electoral Politics reliably supply high-scoring OMR and subjective questions every year — master this curated bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 9)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 9)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "नेल्सन मंडेला की आत्मकथा का नाम क्या है?",
            "1M",
            "\"द लॉन्ग वॉक टू फ्रीडम\" (The Long Walk to Freedom)।"
          ],
          "cells_en": [
            "1",
            "Name Nelson Mandela’s autobiography.",
            "1M",
            "\"The Long Walk to Freedom\"."
          ]
        },
        {
          "cells_hi": [
            "2",
            "भारतीय संविधान कब अंगीकृत व कब लागू हुआ?",
            "1M",
            "अंगीकृत: 26 नवम्बर 1949 · लागू: 26 जनवरी 1950।"
          ],
          "cells_en": [
            "2",
            "When was India’s Constitution adopted and enforced?",
            "1M",
            "Adopted: 26 Nov 1949 · Enforced: 26 Jan 1950."
          ]
        },
        {
          "cells_hi": [
            "3",
            "आरक्षित निर्वाचन क्षेत्र से आप क्या समझते हैं?",
            "2M",
            "कमजोर वर्गों (SC/ST) के प्रतिनिधित्व हेतु आरक्षित सीटें (लोकसभा: 84 SC, 47 ST)।"
          ],
          "cells_en": [
            "3",
            "What are reserved constituencies?",
            "2M",
            "Seats reserved for SC/ST representation (Lok Sabha: 84 SC, 47 ST)."
          ]
        },
        {
          "cells_hi": [
            "4",
            "भारत निर्वाचन आयोग को स्वतंत्र क्यों माना जाता है?",
            "2M",
            "मुख्य चुनाव आयुक्त सरकार के अधीन नहीं; ड्यूटी पर अधिकारी आयोग के नियंत्रण में।"
          ],
          "cells_en": [
            "4",
            "Why is India’s Election Commission independent?",
            "2M",
            "CEC is not answerable to govt; poll officials report solely to ECI."
          ]
        },
        {
          "cells_hi": [
            "5",
            "भारत में स्वतंत्र व निष्पक्ष चुनाव की प्रमुख चुनौतियाँ व सुधार उपाय लिखें।",
            "5M",
            "धनबल, बाहुबल, परिवारवाद, छोटे दलों की कठिनाई + EVM/VVPAT, शपथ-पत्र, खर्च सीमा।"
          ],
          "cells_en": [
            "5",
            "Explain major challenges and reforms for free elections in India.",
            "5M",
            "Money/muscle power, dynasties + EVM/VVPAT, affidavits, spending limits."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: लोकतांत्रिक चुनाव की चार न्यूनतम शर्तें क्या हैं?**\n- **उत्तर:** (1) प्रत्येक वयस्क को एक समान मताधिकार हो। (2) मतदाताओं के सामने दलों व उम्मीदवारों के वास्तविक विकल्प हों। (3) चुनाव नियमित अंतराल (जैसे हर 5 वर्ष) पर हों। (4) चुनाव स्वतंत्र और निष्पक्ष ढंग से कराए जाएँ ताकि जनता जिसे चाहे वही जीते।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- **निर्वाचन आयोग की भूमिका** पर 5-अंकीय प्रश्न में: (1) संवैधानिक स्वतंत्रता (अनुच्छेद 324), (2) चुनाव तिथि व मतदाता सूची, (3) आदर्श आचार संहिता, (4) सरकारी तंत्र का नियंत्रण, तथा (5) पुनर्मतदान व EVM-VVPAT पारदर्शिता — इन पाँचों बिंदुओं को उदाहरण सहित लिखें।",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: State four minimum conditions of a democratic election.**\n- **Answer:** (1) One equal vote for every adult. (2) Real choice of parties and candidates. (3) Regular elections at fixed intervals (every 5 years). (4) Free and fair polling so the people’s true choice wins.\n\n### Model 5-Mark Answer Framework\n- On **Powers of Election Commission**, organize 5 points: (1) Constitutional independence (Art. 324), (2) Scheduling & Voter Roll, (3) Model Code of Conduct, (4) Control over poll officers, and (5) Re-poll authority & EVM-VVPAT transparency.",
    "exam_tip_hi": "याद रखें: भारतीय संविधान का **अनुच्छेद 324** स्वतंत्र भारत निर्वाचन आयोग की स्थापना करता है — इसे उत्तर में लिखने पर परीक्षक पूरे अंक देते हैं!",
    "exam_tip_en": "Citing **Article 324** for India’s independent Election Commission earns instant full marks in Class 9 & 10 exams!",
    "glossary_terms": [
      {
        "term_hi": "मतदाता पहचान पत्र (EPIC)",
        "term_en": "Election Photo Identity Card (EPIC)",
        "pronunciation_hi": "म-त-दा-ता प-ह-चा-न प-त्र",
        "definition_hi": "निर्वाचन आयोग द्वारा जारी फोटोयुक्त पहचान पत्र जिससे बोगस मतदान रोका जाता है।",
        "definition_en": "Photo ID card issued by the Election Commission to prevent bogus voting."
      },
      {
        "term_hi": "प्रस्तावना (Preamble)",
        "term_en": "Preamble",
        "pronunciation_hi": "प्र-स्ता-व-ना",
        "definition_hi": "संविधान का प्रारंभिक कथन जिसमें देश के मूल मूल्यों, उद्देश्यों और लोकतांत्रिक दर्शन का सार निहित है।",
        "definition_en": "Introductory statement setting out the core values, ideals, and philosophy of the Constitution."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय संविधान का कौन-सा अनुच्छेद भारत निर्वाचन आयोग से संबंधित है?",
      "q_en": "Which Article of the Indian Constitution provides for the Election Commission of India?",
      "answer_hi": "**अनुच्छेद 324 (Article 324)**।",
      "answer_en": "**Article 324**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "26 अप्रैल 1994",
      "fact_hi": "दक्षिण अफ्रीका में रंगभेद समाप्त; नेल्सन मंडेला प्रथम अश्वेत राष्ट्रपति (28 वर्ष रोबेन द्वीप जेल)।",
      "fact_en": "Apartheid ended in South Africa; Nelson Mandela became first Black President."
    },
    {
      "tag": "9 दिसम्बर 1946",
      "fact_hi": "भारतीय संविधान सभा की प्रथम बैठक (अस्थायी अध्यक्ष: डॉ. सच्चिदानंद सिन्हा; स्थायी अध्यक्ष: डॉ. राजेन्द्र प्रसाद — बिहार)।",
      "fact_en": "First sitting of Constituent Assembly (Dr. Sachchidananda Sinha interim; Dr. Rajendra Prasad permanent)."
    },
    {
      "tag": "26 नव. 1949 / 26 जन. 1950",
      "fact_hi": "संविधान अंगीकृत (2 वर्ष 11 माह 18 दिन, 299 सदस्य, प्रारूप अध्यक्ष डॉ. आंबेडकर) एवं 26 जनवरी 1950 को लागू।",
      "fact_en": "Adopted 26 Nov 1949 (2y 11m 18d, Dr. Ambedkar Drafting Chair) and enforced 26 Jan 1950."
    },
    {
      "tag": "543 / 243 सीटें",
      "fact_hi": "लोकसभा में 543 (84 SC, 47 ST आरक्षित) तथा बिहार विधानसभा में 243 निर्वाचन क्षेत्र।",
      "fact_en": "543 Lok Sabha seats (84 SC, 47 ST reserved) and 243 Bihar Vidhan Sabha seats."
    },
    {
      "tag": "18 वर्ष / 25 वर्ष",
      "fact_hi": "मतदान की न्यूनतम आयु 18 वर्ष (61वाँ संशोधन 1989); लोकसभा/विधानसभा चुनाव लड़ने की आयु 25 वर्ष।",
      "fact_en": "Voting age 18 yrs (61st Amendment 1989); contesting Lok Sabha/Assembly age 25 yrs."
    },
    {
      "tag": "अनुच्छेद 324 (ECI)",
      "fact_hi": "स्वतंत्र निर्वाचन आयोग, आदर्श आचार संहिता, EVM-VVPAT व NOTA।",
      "fact_en": "Article 324 independent ECI, Model Code of Conduct, EVM-VVPAT, and NOTA."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "संविधान सभा के अध्यक्ष (डॉ. राजेन्द्र प्रसाद) और प्रारूप समिति के अध्यक्ष (डॉ. आंबेडकर) में भ्रम।",
      "mistake_en": "Confusing Constituent Assembly President (Dr. Rajendra Prasad) with Drafting Committee Chair (Dr. Ambedkar).",
      "fix_hi": "याद रखें: **संविधान सभा अध्यक्ष = डॉ. राजेन्द्र प्रसाद (बिहार)**; **प्रारूप समिति अध्यक्ष = डॉ. भीमराव आंबेडकर**।",
      "fix_en": "Lock clearly: **Assembly President = Dr. Rajendra Prasad**; **Drafting Committee Chair = Dr. B.R. Ambedkar**."
    },
    {
      "mistake_hi": "26 नवम्बर 1949 (अंगीकरण) और 26 जनवरी 1950 (लागू होने) की तिथियों को मिला देना।",
      "mistake_en": "Mixing up 26 Nov 1949 (adoption) with 26 Jan 1950 (enforcement).",
      "fix_hi": "26 नवम्बर 1949 = **बनकर तैयार/अंगीकृत (संविधान दिवस)**; 26 जनवरी 1950 = **संपूर्ण देश में लागू (गणतंत्र दिवस)**।",
      "fix_en": "26 Nov 1949 = **Adopted (Constitution Day)**; 26 Jan 1950 = **Enforced (Republic Day)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संविधान सभा (डॉ. राजेन्द्र प्रसाद/आंबेडकर) एवं प्रस्तावना के आदर्श",
      "topic_en": "Constituent Assembly & Preamble Ideals",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "निर्वाचन आयोग की शक्तियाँ, आदर्श आचार संहिता एवं चुनावी चुनौतियाँ",
      "topic_en": "Election Commission Powers, MCC & Electoral Challenges",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 7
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
  'bseb-9-sst-ch9',
  3,
  'छात्र दक्षिण अफ्रीका में रंगभेद के अंत, भारतीय संविधान सभा में बिहार की भूमिका, प्रस्तावना के मूल शब्दों तथा भारत निर्वाचन आयोग व EVM-VVPAT आधारित चुनावी प्रक्रिया को स्पष्ट रूप से समझ सकेंगे।',
  'Students will explain South Africa’s anti-apartheid transition, Bihar’s leadership in India’s Constituent Assembly, Preamble ideals, and the ECI-led Indian electoral cycle.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "दक्षिण अफ्रीका में रंगभेद विरोध (नेल्सन मंडेला) व संविधान की आवश्यकता",
    "phase_en": "South Africa Apartheid Struggle & Need for a Constitution",
    "teacher_action_hi": "स्कूल के नियमों के उदाहरण से संविधान की जरूरत समझाएँ। नेल्सन मंडेला की 28 वर्ष की जेल और 1994 में क्षमा-मेलमिलाप से बने नए संविधान की कहानी सुनाएँ।",
    "teacher_action_en": "Use school rules to show why constitutions matter; narrate Mandela’s 28 years on Robben Island and South Africa’s 1994 reconciliation.",
    "student_check_hi": "पूछें: \"रंगभेद क्या था?\" और \"संविधान किसी देश के लिए 4 कौन-से मुख्य कार्य करता है?\"",
    "student_check_en": "Check: Define Apartheid and name two key functions of a Constitution."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "भारतीय संविधान सभा (डॉ. राजेन्द्र प्रसाद व डॉ. आंबेडकर) एवं प्रस्तावना वाचन",
    "phase_en": "Indian Constituent Assembly & Choral Reading of the Preamble",
    "teacher_action_hi": "पूरी कक्षा से भारतीय संविधान की प्रस्तावना का सस्वर वाचन कराएँ। डॉ. राजेन्द्र प्रसाद (सीवान, बिहार) और डॉ. आंबेडकर के योगदान तथा प्रभुत्व-संपन्न, पंथनिरपेक्ष, गणराज्य का अर्थ समझाएँ।",
    "teacher_action_en": "Lead choral recitation of the Preamble. Highlight Dr. Rajendra Prasad (Bihar) and Dr. Ambedkar, unpacking Sovereign, Secular, and Republic.",
    "student_check_hi": "प्रत्येक पंक्ति से एक प्रस्तावना शब्द (न्याय, स्वतंत्रता, समता, बंधुता, पंथनिरपेक्ष) का अर्थ पूछें।",
    "student_check_en": "Ask each row to define one Preamble keyword (Sovereign, Secular, Republic, Justice, Fraternity)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "चुनावी राजनीति: 6-चरणीय चुनाव चक्र, निर्वाचन आयोग व मॉक मतदान",
    "phase_en": "Electoral Politics: 6-Stage Cycle, ECI & Classroom Mock Election",
    "teacher_action_hi": "ब्लैकबोर्ड पर 6-चरणीय चुनाव प्रवाह चित्र बनाएँ। बिहार के 243 विधानसभा क्षेत्र, 18+ मताधिकार, आदर्श आचार संहिता व EVM-VVPAT की कार्यप्रणाली समझाएँ।",
    "teacher_action_en": "Sketch the 6-stage election cycle; explain 243 Bihar Assembly seats, 18+ voting age, Model Code of Conduct, and EVM-VVPAT.",
    "student_check_hi": "त्वरित जाँच: \"आम चुनाव और उपचुनाव में क्या अंतर है?\" व \"चुनाव ड्यूटी पर सरकारी कर्मचारी किसके अधीन होते हैं?\"",
    "student_check_en": "Quick check: Distinguish General Election vs By-Election; who controls officers on poll duty?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: संविधान निर्माण एवं चुनावी राजनीति",
    "heading_en": "Blackboard Summary: Constitutional Design & Electoral Politics",
    "points_hi": [
      "दक्षिण अफ्रीका: रंगभेद अंत (26 अप्रैल 1994) | नेल्सन मंडेला (ANC, 28 वर्ष रोबेन द्वीप)",
      "भारतीय संविधान सभा (299 सदस्य): अध्यक्ष डॉ. राजेन्द्र प्रसाद (बिहार) | प्रारूप अध्यक्ष डॉ. आंबेडकर",
      "अंगीकृत: 26 नवम्बर 1949 (2 वर्ष 11 माह 18 दिन) | लागू: 26 जनवरी 1950 (गणतंत्र दिवस)",
      "चुनाव: लोकसभा 543 (84 SC, 47 ST) | बिहार विधानसभा 243 | वोट 18+ | उम्मीदवार 25+ | ECI (अनुच्छेद 324)"
    ],
    "points_en": [
      "South Africa: Apartheid ended 26 Apr 1994 | Nelson Mandela (ANC, 28 yrs Robben Island)",
      "Indian Constituent Assembly (299): President Dr. Rajendra Prasad | Drafting Chair Dr. Ambedkar",
      "Adopted 26 Nov 1949 (2y 11m 18d) | Enforced 26 Jan 1950 (Republic Day)",
      "Elections: 543 Lok Sabha (84 SC, 47 ST) | 243 Bihar Assembly | Vote 18+ | Contest 25+ | ECI Art. 324"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"कक्षा मॉनिटर का लोकतांत्रिक चुनाव\" (Mock ECI)",
    "title_en": "Zero-Cost Activity: \"Democratic Class Monitor Election\" (Mock ECI)",
    "materials_hi": "कागज की मतपत्र पर्चियाँ, एक कार्डबोर्ड मतपेटी और ब्लैकबोर्ड",
    "materials_en": "Paper ballot slips, a cardboard ballot box, and blackboard",
    "steps_hi": "3 छात्रों को \"निर्वाचन आयोग\" बनाएँ जो मतदाता सूची जाँचें और आदर्श आचार संहिता लागू करें। 3 उम्मीदवार 1-1 मिनट का स्वच्छ घोषणा-पत्र रखें और गुप्त मतदान व सार्वजनिक मतगणना द्वारा निष्पक्ष चुनाव का अनुभव कराएँ।",
    "steps_en": "Appoint 3 students as the \"Election Commission\" checking voter rolls and enforcing MCC. Three candidates deliver 1-minute manifestos followed by secret voting and transparent counting."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारतीय संविधान की प्रस्तावना सुंदर अक्षरों में कॉपी में लिखें और उसके 5 मुख्य शब्दों के अर्थ याद करें।",
    "task_en": "Write India’s Preamble neatly in your notebook and memorize the meaning of 5 key terms."
  },
  {
    "level": "BOARD",
    "task_hi": "भारत में निर्वाचन आयोग की 4 प्रमुख शक्तियाँ तथा आदर्श आचार संहिता के 3 नियम लिखें।",
    "task_en": "Write 4 major powers of the Election Commission of India and 3 rules of the Model Code of Conduct."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव/शहर के लोकसभा और बिहार विधानसभा निर्वाचन क्षेत्र का नाम तथा वर्तमान सांसद/विधायक के दायित्वों की सूची तैयार करें।",
    "task_en": "Identify your own Lok Sabha and Bihar Vidhan Sabha constituencies and list 4 key duties of your elected representatives."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि मुख्यमंत्री या प्रधानमंत्री चुनाव के समय निर्वाचन आयोग को आदेश दे सकते हैं।",
    "misconception_en": "Students assume the PM or CM can order the Election Commission during polls.",
    "correction_hi": "अनुच्छेद 324 के तहत भारत निर्वाचन आयोग पूर्णतः स्वतंत्र है; चुनाव आचार संहिता लागू होने पर मंत्री भी आयोग के नियमों से बँधे होते हैं।",
    "correction_en": "Clarify that under Article 324, the ECI is constitutionally independent and even ministers must obey the Model Code of Conduct."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि \"गणराज्य\" और \"लोकतंत्र\" एक ही शब्द हैं।",
    "misconception_en": "Students think \"Republic\" and \"Democracy\" mean the exact same thing.",
    "correction_hi": "ब्रिटेन लोकतंत्र है पर गणराज्य नहीं (वहाँ वंशानुगत राजा/रानी हैं), जबकि भारत **लोकतांत्रिक गणराज्य** है क्योंकि राष्ट्रपति भी निर्वाचित होते हैं।",
    "correction_en": "Distinguish cleanly: The UK is a democracy but a monarchy, whereas India is a Democratic Republic because its Head of State (President) is elected."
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
    '10000032-0009-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch9', 'संविधान सभा के प्रमुख तथ्य', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय संविधान सभा के अध्यक्ष, प्रारूप अध्यक्ष, सदस्य संख्या और तिथियाँ दोहराएँ।',
    'Recall the Presidents, member count, duration, and dates of India’s Constituent Assembly.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "संविधान सभा: प्रथम बैठक, अस्थायी अध्यक्ष, स्थायी अध्यक्ष, प्रारूप अध्यक्ष, समय और अंगीकरण/लागू तिथि बताएँ!",
  "front_en": "Recall first sitting, interim & permanent Presidents, Drafting Chair, duration, and adoption/enforcement dates!",
  "back_hi": "प्रथम बैठक: 9 दिस. 1946 | अस्थायी अध्यक्ष: डॉ. सच्चिदानंद सिन्हा (बिहार) | स्थायी अध्यक्ष: डॉ. राजेन्द्र प्रसाद (बिहार) | प्रारूप अध्यक्ष: डॉ. आंबेडकर | सदस्य: 299 | समय: 2 वर्ष 11 माह 18 दिन | अंगीकृत: 26 नव. 1949 | लागू: 26 जन. 1950।",
  "back_en": "First sitting: 9 Dec 1946 | Interim: Dr. S. Sinha | Permanent: Dr. Rajendra Prasad | Drafting Chair: Dr. Ambedkar | 299 members | 2y 11m 18d | Adopted: 26 Nov 1949 | Enforced: 26 Jan 1950.",
  "pronunciation_hi": "डॉ. रा-जे-न्द्र प्र-सा-द · डॉ. भी-म-रा-व आं-बे-ड-क-र",
  "mnemonic_hi": "9 दिस. 46 (शुरू) -> 26 नव. 49 (तैयार) -> 26 जन. 50 (लागू)!",
  "mnemonic_en": "9 Dec 46 (Start) -> 26 Nov 49 (Adopted) -> 26 Jan 50 (Enforced)!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch9', 'चुनावी आँकड़े व आयु नियम', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'लोकसभा/बिहार विधानसभा सीटें, आरक्षित सीटें और मतदान/उम्मीदवारी आयु याद करें।',
    'Recall Lok Sabha & Bihar Assembly seats, reserved seats, and voting vs contesting ages.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लोकसभा कुल सीटें · SC/ST आरक्षण · बिहार विधानसभा सीटें · वोट आयु · उम्मीदवार आयु — तुरंत बोलें!",
  "front_en": "Recall Lok Sabha total & SC/ST seats, Bihar Assembly seats, voting age, and contesting age!",
  "back_hi": "लोकसभा: 543 (84 SC, 47 ST आरक्षित) | बिहार विधानसभा: 243 | मतदान आयु: 18 वर्ष (61वाँ संशोधन 1989) | चुनाव लड़ने की आयु: 25 वर्ष | निर्वाचन आयोग: अनुच्छेद 324।",
  "back_en": "Lok Sabha: 543 (84 SC, 47 ST) | Bihar Assembly: 243 | Voting Age: 18 yrs | Contesting Age: 25 yrs | ECI: Article 324.",
  "pronunciation_hi": "लो-क-स-भा · वि-धा-न-स-भा · नि-र्वा-च-न आ-यो-ग",
  "mnemonic_hi": "543 देश · 243 बिहार · 18 वोट · 25 चुनाव · 324 आयोग!",
  "mnemonic_en": "543 India · 243 Bihar · 18 Vote · 25 Contest · Art 324 ECI!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch9', 'संविधान व चुनावी नारे मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रमुख नेता/नारों (स्तंभ A) को उनके सही संदर्भ (स्तंभ B) से मिलाएँ:',
    'Match the leaders and slogans (Column A) with their exact context (Column B):',
    NULL, NULL,
    'मंडेला को दक्षिण अफ्रीका से, आंबेडकर को प्रारूप समिति से, गरीबी हटाओ को 1971 से और लोकतंत्र बचाओ को 1977 से जोड़ें।', 'Pair Mandela with South Africa, Ambedkar with Drafting Committee, Garibi Hatao with 1971, Save Democracy with 1977.',
    'नेल्सन मंडेला (दक्षिण अफ्रीका रंगभेद विरोध), डॉ. आंबेडकर (प्रारूप समिति), गरीबी हटाओ (1971 इंदिरा गाँधी), लोकतंत्र बचाओ (1977 जनता पार्टी)।', 'Mandela -> South Africa; Dr. Ambedkar -> Drafting Committee; Garibi Hatao -> 1971; Save Democracy -> 1977.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "संविधान व चुनावी इतिहास के सही जोड़े मिलाएँ",
  "instruction_en": "Match each constitutional or electoral milestone accurately",
  "pairs": [
    {
      "id": "sst9-9-m1",
      "left_hi": "नेल्सन मंडेला (ANC)",
      "left_en": "Nelson Mandela (ANC)",
      "right_hi": "दक्षिण अफ्रीका रंगभेद विरोध",
      "right_en": "South Africa Anti-Apartheid"
    },
    {
      "id": "sst9-9-m2",
      "left_hi": "डॉ. भीमराव आंबेडकर",
      "left_en": "Dr. B.R. Ambedkar",
      "right_hi": "संविधान प्रारूप समिति अध्यक्ष",
      "right_en": "Drafting Committee Chairman"
    },
    {
      "id": "sst9-9-m3",
      "left_hi": "गरीबी हटाओ नारा",
      "left_en": "Garibi Hatao Slogan",
      "right_hi": "1971 लोकसभा चुनाव (कांग्रेस)",
      "right_en": "1971 Lok Sabha Poll (Congress)"
    },
    {
      "id": "sst9-9-m4",
      "left_hi": "लोकतंत्र बचाओ नारा",
      "left_en": "Save Democracy Slogan",
      "right_hi": "1977 लोकसभा चुनाव (जनता पार्टी)",
      "right_en": "1977 Lok Sabha Poll (Janata Party)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch9', 'संविधान सभा व डॉ. राजेन्द्र प्रसाद', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय संविधान सभा के स्थायी अध्यक्ष पर सटीक तथ्य वाक्य सजाएँ:',
    'Assemble the board fact sentence on the Permanent President of India’s Constituent Assembly:',
    NULL, NULL,
    '"डॉ. राजेन्द्र प्रसाद" से शुरू कर "स्थायी अध्यक्ष थे" पर समाप्त करें।', 'Start with "डॉ. राजेन्द्र प्रसाद" and finish with "स्थायी अध्यक्ष थे".',
    'डॉ. राजेन्द्र प्रसाद भारतीय संविधान सभा के स्थायी अध्यक्ष थे।', 'Dr. Rajendra Prasad was the Permanent President of India’s Constituent Assembly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संविधान सभा के अध्यक्ष पर सटीक वाक्य क्रमबद्ध करें",
  "prompt_en": "Order the fact sentence about Dr. Rajendra Prasad",
  "grammar_formula": "नाम (डॉ. राजेन्द्र प्रसाद) + संस्था (भारतीय संविधान सभा के) + पद (स्थायी अध्यक्ष थे)",
  "tokens": [
    "डॉ. राजेन्द्र प्रसाद",
    "भारतीय",
    "संविधान सभा के",
    "स्थायी",
    "अध्यक्ष थे"
  ],
  "distractors": [
    "अस्थायी",
    "रक्षा मंत्री"
  ],
  "correct_sentence": "डॉ. राजेन्द्र प्रसाद भारतीय संविधान सभा के स्थायी अध्यक्ष थे",
  "pronunciation_hi": "डॉ. रा-जे-न्द्र प्र-सा-द भा-र-ती-य सं-वि-धा-न स-भा के स्था-यी अ-ध्य-क्ष थे"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch9', 'निर्वाचन आयोग स्वतंत्रता वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'भारत निर्वाचन आयोग की भूमिका पर सटीक वाक्य बनाएँ:',
    'Construct the exact board sentence on the role of the Election Commission of India:',
    NULL, NULL,
    '"भारत निर्वाचन आयोग" से शुरू कर "निष्पक्ष चुनाव कराता है" पर समाप्त करें।', 'Start with "भारत निर्वाचन आयोग" and end with "निष्पक्ष चुनाव कराता है".',
    'भारत निर्वाचन आयोग देश में स्वतंत्र और निष्पक्ष चुनाव कराता है।', 'The Election Commission of India conducts free and fair elections in the country.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भारत निर्वाचन आयोग का प्रमुख दायित्व वाक्य सजाएँ",
  "prompt_en": "Arrange the core mandate of the Election Commission of India",
  "grammar_formula": "संस्था (भारत निर्वाचन आयोग) + स्थान (देश में) + कार्य (स्वतंत्र और निष्पक्ष चुनाव कराता है)",
  "tokens": [
    "भारत निर्वाचन आयोग",
    "देश में",
    "स्वतंत्र और",
    "निष्पक्ष चुनाव",
    "कराता है"
  ],
  "distractors": [
    "वित्त आयोग",
    "कानून बनाता है"
  ],
  "correct_sentence": "भारत निर्वाचन आयोग देश में स्वतंत्र और निष्पक्ष चुनाव कराता है",
  "pronunciation_hi": "भा-र-त नि-र्वा-च-न आ-यो-ग दे-श में स्व-तं-त्र औ-र नि-ष्प-क्ष चु-ना-व क-रा-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch9', 'आदर्श आचार संहिता प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार विधानसभा चुनाव की तारीख घोषित हो चुकी है और आदर्श आचार संहिता लागू है। एक मंत्री सरकारी हेलीकॉप्टर से एक मंदिर परिसर में वोट माँगने और नई सड़क का शिलान्यास करने की योजना बनाते हैं। निर्वाचन आयोग के नियम के अनुसार सही निर्णय क्या होगा?',
    'Bihar Assembly poll dates are announced and the Model Code of Conduct is in force. A minister plans to use a government helicopter to seek votes inside a temple and lay a new road’s foundation stone. What is the correct ECI action?',
    NULL, NULL,
    'आदर्श आचार संहिता धर्मस्थल के प्रचार, सरकारी वाहन और नए शिलान्यास तीनों पर रोक लगाती है।', 'The Model Code of Conduct strictly bans religious campaigning, official vehicle misuse, and new foundation stones.',
    'आदर्श आचार संहिता के तहत सरकारी वाहन/हेलीकॉप्टर का चुनावी उपयोग, धार्मिक स्थान से प्रचार और चुनाव घोषणा के बाद नई योजना का शिलान्यास — तीनों सख्त वर्जित हैं; निर्वाचन आयोग इसे तुरंत रोककर कार्रवाई करेगा।', 'Under the Model Code of Conduct, using official transport, campaigning at places of worship, and announcing/inaugurating new schemes are all strictly forbidden — ECI must halt the event and act.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "निर्वाचन आयोग प्रयोगशाला: आदर्श आचार संहिता (MCC) जाँच",
  "scene_title_en": "ECI Lab: Model Code of Conduct Enforcement Check",
  "prompt_hi": "निष्पक्ष चुनाव हेतु भारत निर्वाचन आयोग का सही कदम चुनें:",
  "prompt_en": "Select the lawful action by the Election Commission of India:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "मंत्री पद पर होने के कारण उन्हें सरकारी हेलीकॉप्टर व शिलान्यास की छूट देना",
      "label_en": "Allow the minister official helicopter and foundation stone privileges due to office"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "तुरंत रोक लगाना और नोटिस जारी करना क्योंकि सरकारी वाहन, धर्मस्थल से प्रचार और चुनाव घोषणा के बाद नया शिलान्यास — तीनों आदर्श आचार संहिता का उल्लंघन हैं",
      "label_en": "Halt the event and issue a notice because official transport, religious-site campaigning, and new foundation stones all violate the Model Code of Conduct"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "केवल शिलान्यास रोकना पर मंदिर के भीतर चुनावी भाषण की अनुमति दे देना",
      "label_en": "Stop the foundation stone but permit electoral speeches inside the temple"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "चुनाव समाप्त होने के बाद इस विषय पर विचार करने के लिए मामला टाल देना",
      "label_en": "Postpone any action until after election results are declared"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch9', 'दक्षिण अफ्रीका रंगभेद अंत', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'दक्षिण अफ्रीका में रंगभेद (Apartheid) समाप्त होकर नया लोकतांत्रिक राष्ट्र किस तिथि को अस्तित्व में आया?',
    'On which date did Apartheid end and the new democratic Republic of South Africa emerge?',
    $json$[{"key":"A","text_hi":"26 अप्रैल 1994","text_en":"26 April 1994"},{"key":"B","text_hi":"15 अगस्त 1990","text_en":"15 August 1990"},{"key":"C","text_hi":"26 जनवरी 1996","text_en":"26 January 1996"},{"key":"D","text_hi":"10 दिसम्बर 1988","text_en":"10 December 1988"}]$json$::jsonb, 'A',
    'मध्यरात्रि को दक्षिण अफ्रीका का नया बहुरंगी ध्वज फहराया गया था।', 'The new Rainbow Nation flag was unfurled at midnight in April 1994.',
    '26 अप्रैल 1994 की मध्यरात्रि को दक्षिण अफ्रीका में रंगभेद समाप्त हुआ और नया लोकतंत्र बना।', 'Democratic South Africa was born at midnight on 26 April 1994.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch9', 'संविधान प्रारूप समिति अध्यक्ष', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय संविधान सभा की प्रारूप समिति (Drafting Committee) के अध्यक्ष कौन थे?',
    'Who was the Chairman of the Drafting Committee of India’s Constituent Assembly?',
    $json$[{"key":"A","text_hi":"डॉ. राजेन्द्र प्रसाद","text_en":"Dr. Rajendra Prasad"},{"key":"B","text_hi":"डॉ. भीमराव आंबेडकर","text_en":"Dr. B.R. Ambedkar"},{"key":"C","text_hi":"सरदार वल्लभभाई पटेल","text_en":"Sardar Vallabhbhai Patel"},{"key":"D","text_hi":"पं. जवाहरलाल नेहरू","text_en":"Pt. Jawaharlal Nehru"}]$json$::jsonb, 'B',
    'उन्हें "भारतीय संविधान का जनक" भी कहा जाता है।', 'Revered as the Chief Architect of the Indian Constitution.',
    'डॉ. भीमराव आंबेडकर प्रारूप समिति के अध्यक्ष थे, जबकि डॉ. राजेन्द्र प्रसाद संविधान सभा के अध्यक्ष थे।', 'Dr. B.R. Ambedkar chaired the Drafting Committee.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch9', 'संविधान अंगीकरण तिथि', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारतीय संविधान सभा ने संविधान को किस तिथि को अंगीकृत (स्वीकार) किया था?',
    'On which date did the Constituent Assembly adopt the Indian Constitution?',
    $json$[{"key":"A","text_hi":"15 अगस्त 1947","text_en":"15 August 1947"},{"key":"B","text_hi":"9 दिसम्बर 1946","text_en":"9 December 1946"},{"key":"C","text_hi":"26 नवम्बर 1949","text_en":"26 November 1949"},{"key":"D","text_hi":"26 जनवरी 1950","text_en":"26 January 1950"}]$json$::jsonb, 'C',
    'इसी तिथि को भारत में प्रत्येक वर्ष "संविधान दिवस" मनाया जाता है।', 'Celebrated every year across India as Constitution Day (Samvidhan Diwas).',
    'संविधान सभा ने 26 नवम्बर 1949 को संविधान अंगीकृत किया और 26 जनवरी 1950 को इसे लागू किया।', 'The Constitution was adopted on 26 November 1949 and enforced on 26 January 1950.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch9', 'पंथनिरपेक्ष शब्द का अर्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारतीय संविधान की प्रस्तावना में प्रयुक्त "पंथनिरपेक्ष (Secular)" शब्द का सही अर्थ क्या है?',
    'What is the exact meaning of "Secular" in the Preamble of India’s Constitution?',
    $json$[{"key":"A","text_hi":"देश में किसी भी धर्म के पालन पर पाबंदी है","text_en":"Practicing any religion is banned"},{"key":"B","text_hi":"केवल बहुसंख्यक धर्म को सरकारी मान्यता है","text_en":"Only the majority faith is recognized"},{"key":"C","text_hi":"धार्मिक नेताओं को संसद में आरक्षित सीटें मिलती हैं","text_en":"Religious leaders get reserved seats in Parliament"},{"key":"D","text_hi":"राज्य का कोई आधिकारिक धर्म नहीं है और सभी धर्मों को समान सम्मान प्राप्त है","text_en":"The state has no official religion and treats all faiths with equal respect"}]$json$::jsonb, 'D',
    'नागरिकों को पूर्ण धार्मिक स्वतंत्रता और सरकार द्वारा सभी धर्मों से समान व्यवहार।', 'Freedom of faith for citizens plus equal state respect for all religions.',
    'पंथनिरपेक्षता का अर्थ है कि राज्य का कोई आधिकारिक धर्म नहीं है और सरकार सभी धर्मों के साथ समान व्यवहार करती है।', 'Secular means there is no official state religion and the government treats all religious beliefs equally.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch9', 'लोकसभा निर्वाचित क्षेत्र', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत में लोकसभा चुनाव के लिए देश को कुल कितने निर्वाचित क्षेत्रों (Constituencies) में बाँटा गया है?',
    'Into how many elected parliamentary constituencies is India divided for Lok Sabha elections?',
    $json$[{"key":"A","text_hi":"543 निर्वाचन क्षेत्र","text_en":"543 constituencies"},{"key":"B","text_hi":"243 निर्वाचन क्षेत्र","text_en":"243 constituencies"},{"key":"C","text_hi":"299 निर्वाचन क्षेत्र","text_en":"299 constituencies"},{"key":"D","text_hi":"400 निर्वाचन क्षेत्र","text_en":"400 constituencies"}]$json$::jsonb, 'A',
    'ध्यान दें: 243 बिहार विधानसभा की सीटें हैं, जबकि पूरे देश की लोकसभा सीटें 500 से अधिक हैं।', 'Note: 243 is Bihar Vidhan Sabha; Lok Sabha exceeds 500.',
    'लोकसभा चुनाव के लिए पूरे भारत को 543 निर्वाचन क्षेत्रों में बाँटा गया है (जिनमें 40 बिहार से हैं)।', 'India has 543 elected Lok Sabha constituencies (including 40 from Bihar).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch9', 'उपचुनाव (By-Election)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'किसी सांसद या विधायक के निधन अथवा त्यागपत्र से खाली हुई एक सीट के लिए कराया जाने वाला चुनाव क्या कहलाता है?',
    'An election held strictly for one constituency vacated by death or resignation of a member is called:',
    $json$[{"key":"A","text_hi":"आम चुनाव (General Election)","text_en":"General Election"},{"key":"B","text_hi":"उपचुनाव (By-Election)","text_en":"By-Election"},{"key":"C","text_hi":"जनमत संग्रह (Referendum)","text_en":"Referendum"},{"key":"D","text_hi":"मध्यावधि चुनाव (Mid-Term Election)","text_en":"Mid-Term Election"}]$json$::jsonb, 'B',
    'केवल एक रिक्त निर्वाचन क्षेत्र को भरने हेतु होने वाला चुनाव।', 'Targeted single-seat vacancy election.',
    'किसी एक सदस्य की मृत्यु या इस्तीफे से खाली सीट पर होने वाले चुनाव को उपचुनाव (By-Election) कहते हैं।', 'A single-seat vacancy poll is termed a By-Election.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch9', '1928 मोतीलाल नेहरू रिपोर्ट', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'वर्ष 1928 में किस नेता और 8 कांग्रेसी सहयोगियों ने सर्वप्रथम भारत का एक संवैधानिक मसौदा (नेहरू रिपोर्ट) तैयार किया था?',
    'Which leader along with 8 Congress colleagues drafted a Constitution for India back in 1928?',
    $json$[{"key":"A","text_hi":"पं. जवाहरलाल नेहरू","text_en":"Pt. Jawaharlal Nehru"},{"key":"B","text_hi":"महात्मा गाँधी","text_en":"Mahatma Gandhi"},{"key":"C","text_hi":"मोतीलाल नेहरू","text_en":"Motilal Nehru"},{"key":"D","text_hi":"सुभाषचन्द्र बोस","text_en":"Subhas Chandra Bose"}]$json$::jsonb, 'C',
    'वे पं. जवाहरलाल नेहरू के पिता थे।', 'He was the father of Pt. Jawaharlal Nehru.',
    'वर्ष 1928 में मोतीलाल नेहरू और 8 अन्य नेताओं ने भारत का प्रथम संवैधानिक मसौदा तैयार किया था।', 'Motilal Nehru and 8 Congress leaders drafted the 1928 Nehru Report.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch9', 'मुख्य चुनाव आयुक्त की स्वतंत्रता', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'भारत के मुख्य चुनाव आयुक्त (CEC) की नियुक्ति कौन करता है और वे किसके प्रति जवाबदेह होते हैं?',
    'Who appoints India’s Chief Election Commissioner (CEC), and to whom is the CEC answerable afterwards?',
    $json$[{"key":"A","text_hi":"प्रधानमंत्री नियुक्ति करते हैं और वे मंत्रिमंडल के अधीन रहते हैं","text_en":"Appointed by PM and reports to Cabinet"},{"key":"B","text_hi":"लोकसभा अध्यक्ष नियुक्ति करते हैं और वे संसद के अधीन रहते हैं","text_en":"Appointed by Speaker and reports to Lok Sabha"},{"key":"C","text_hi":"मुख्य न्यायाधीश नियुक्ति करते हैं","text_en":"Appointed by Chief Justice"},{"key":"D","text_hi":"भारत के राष्ट्रपति नियुक्ति करते हैं, किंतु नियुक्ति के बाद वे सरकार या राष्ट्रपति के प्रति जवाबदेह नहीं रहते","text_en":"Appointed by the President of India, yet not answerable to the President or government afterwards"}]$json$::jsonb, 'D',
    'इसी संवैधानिक कवच के कारण भारत निर्वाचन आयोग बिना डरे निष्पक्ष चुनाव करा पाता है।', 'This constitutional shield guarantees the Election Commission’s fearless independence.',
    'मुख्य चुनाव आयुक्त की नियुक्ति भारत के राष्ट्रपति करते हैं, पर एक बार नियुक्त होने के बाद वे राष्ट्रपति या सरकार के प्रति जवाबदेह नहीं होते।', 'The President appoints the CEC, who thereafter enjoys constitutional independence and is not answerable to the government.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch9', 'Exam Pool: नेल्सन मंडेला आत्मकथा', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'नेल्सन मंडेला की प्रसिद्ध आत्मकथा का नाम क्या है?',
    'What is the title of Nelson Mandela’s famous autobiography?',
    $json$[{"key":"A","text_hi":"द लॉन्ग वॉक टू फ्रीडम","text_en":"The Long Walk to Freedom"},{"key":"B","text_hi":"सत्य के साथ मेरे प्रयोग","text_en":"My Experiments with Truth"},{"key":"C","text_hi":"भारत की खोज","text_en":"The Discovery of India"},{"key":"D","text_hi":"अग्नि की उड़ान","text_en":"Wings of Fire"}]$json$::jsonb, 'A',
    '28 वर्ष के कारावास व स्वतंत्रता संघर्ष पर लिखी विश्व-प्रसिद्ध पुस्तक।', 'Chronicles his 28 years in prison and the anti-apartheid struggle.',
    'नेल्सन मंडेला की आत्मकथा का नाम "द लॉन्ग वॉक टू फ्रीडम" (The Long Walk to Freedom) है।', 'Nelson Mandela’s autobiography is titled "The Long Walk to Freedom".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch9', 'Exam Pool: लोकसभा चुनाव लड़ने की आयु', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत में लोकसभा या बिहार विधानसभा का चुनाव लड़ने (उम्मीदवार बनने) के लिए न्यूनतम आयु कितनी निर्धारित है?',
    'What is the minimum age required to contest a Lok Sabha or Bihar Vidhan Sabha election?',
    $json$[{"key":"A","text_hi":"18 वर्ष","text_en":"18 years"},{"key":"B","text_hi":"25 वर्ष","text_en":"25 years"},{"key":"C","text_hi":"30 वर्ष","text_en":"30 years"},{"key":"D","text_hi":"35 वर्ष","text_en":"35 years"}]$json$::jsonb, 'B',
    'मतदान की आयु 18 वर्ष है, जबकि विधायक/सांसद बनने की आयु उससे 7 वर्ष अधिक है।', 'Seven years higher than the minimum voting age of 18.',
    'लोकसभा व विधानसभा का उम्मीदवार बनने की न्यूनतम आयु 25 वर्ष है।', 'A candidate must be at least 25 years old to contest Lok Sabha or Assembly elections.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch9', 'Exam Pool: संविधान सभा अस्थायी अध्यक्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '9 दिसम्बर 1946 को भारतीय संविधान सभा की प्रथम बैठक के अस्थायी अध्यक्ष (बिहार से) कौन थे?',
    'Who served as the Interim President (from Bihar) at the Constituent Assembly’s first sitting on 9 Dec 1946?',
    $json$[{"key":"A","text_hi":"डॉ. भीमराव आंबेडकर","text_en":"Dr. B.R. Ambedkar"},{"key":"B","text_hi":"जयप्रकाश नारायण","text_en":"Jayaprakash Narayan"},{"key":"C","text_hi":"डॉ. सच्चिदानंद सिन्हा","text_en":"Dr. Sachchidananda Sinha"},{"key":"D","text_hi":"सरोजिनी नायडू","text_en":"Sarojini Naidu"}]$json$::jsonb, 'C',
    'सभा के सबसे वरिष्ठ सदस्य होने के नाते उन्हें प्रथम दिन अस्थायी अध्यक्ष चुना गया था।', 'Oldest member of the Assembly and a renowned builder of modern Bihar.',
    'बिहार के डॉ. सच्चिदानंद सिन्हा 9 दिसम्बर 1946 को संविधान सभा के अस्थायी अध्यक्ष चुने गए थे।', 'Dr. Sachchidananda Sinha of Bihar presided as Interim President on 9 December 1946.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch9', 'Exam Pool: लोकसभा आरक्षित सीटें', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'भारत की वर्तमान लोकसभा (543 निर्वाचित सीटें) में अनुसूचित जाति (SC) एवं अनुसूचित जनजाति (ST) के लिए क्रमशः कितनी सीटें आरक्षित हैं?',
    'In India’s 543-seat Lok Sabha, how many seats are reserved for Scheduled Castes (SC) and Scheduled Tribes (ST) respectively?',
    $json$[{"key":"A","text_hi":"50 SC और 25 ST","text_en":"50 SC and 25 ST"},{"key":"B","text_hi":"79 SC और 41 ST","text_en":"79 SC and 41 ST"},{"key":"C","text_hi":"100 SC और 50 ST","text_en":"100 SC and 50 ST"},{"key":"D","text_hi":"84 SC और 47 ST","text_en":"84 SC and 47 ST"}]$json$::jsonb, 'D',
    'परिसीमन के बाद कुल 131 सीटें आरक्षित हैं (84 + 47)।', 'Following delimitation, total reserved Lok Sabha seats equal 131 (84 + 47).',
    'वर्तमान में लोकसभा में अनुसूचित जाति (SC) के लिए 84 और अनुसूचित जनजाति (ST) के लिए 47 सीटें आरक्षित हैं।', 'Currently 84 seats are reserved for SCs and 47 seats for STs in the Lok Sabha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch9', 'लघु उत्तरीय: रंगभेद व संविधान आवश्यकता (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'रंगभेद (Apartheid) से आप क्या समझते हैं? दक्षिण अफ्रीका में इसे किसने समाप्त किया?',
    'What do you mean by Apartheid? Who led its abolition in South Africa?',
    NULL, NULL,
    'चमड़ी के रंग पर आधारित सरकारी भेदभाव और नेल्सन मंडेला / ANC (1994) का उल्लेख करें।', 'Define state-backed racial segregation and mention Nelson Mandela / ANC (1994).',
    NULL, NULL,
    '1. **रंगभेद का अर्थ:** दक्षिण अफ्रीका में यूरोपीय श्वेत शासकों द्वारा चमड़ी के रंग के आधार पर लागू की गई आधिकारिक नस्लीय भेदभाव व्यवस्था को **रंगभेद (Apartheid)** कहा जाता था, जिसमें अश्वेत बहुसंख्यकों को मतदान और समान नागरिक सुविधाओं से वंचित रखा गया था।
2. **समाप्ति:** **अफ्रीकी नेशनल कांग्रेस (ANC)** और **नेल्सन मंडेला** (28 वर्ष रोबेन द्वीप कारावास) के लंबे संघर्ष के परिणामस्वरूप **26 अप्रैल 1994** को रंगभेद समाप्त हुआ।', '1. **Meaning of Apartheid:** Apartheid was the official system of racial segregation imposed by white European rulers in South Africa, denying voting and equal civic rights to the Black majority.
2. **Abolition:** Through the sustained struggle of the **African National Congress (ANC)** led by **Nelson Mandela** (imprisoned 28 years on Robben Island), Apartheid ended on **26 April 1994**.',
    $json$[{"cue_hi":"1. चमड़ी के रंग पर आधारित आधिकारिक नस्लीय भेदभाव (दक्षिण अफ्रीका)","cue_en":"1. Official racial discrimination based on skin colour"},{"cue_hi":"2. ANC + नेल्सन मंडेला (28 वर्ष जेल) -> 26 अप्रैल 1994 अंत","cue_en":"2. ANC + Nelson Mandela (28 yrs prison) -> ended 26 Apr 1994"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"रंगभेद (नस्लीय भेदभाव प्रणाली) की सटीक परिभाषा","criterion_en":"Accurate definition of Apartheid racial segregation"},{"step_no":2,"marks":1,"criterion_hi":"नेल्सन मंडेला, ANC और 1994 में रंगभेद समाप्ति का उल्लेख","criterion_en":"Mentions Nelson Mandela, ANC, and 1994 end of Apartheid"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0009-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch9', 'दीर्घ उत्तरीय: निर्वाचन आयोग की शक्तियाँ व चुनावी सुधार (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'भारत में स्वतंत्र और निष्पक्ष चुनाव सुनिश्चित करने में भारत निर्वाचन आयोग (ECI) की प्रमुख शक्तियों और भूमिका का विस्तृत वर्णन करें।',
    'Describe in detail the major powers and role of the Election Commission of India (ECI) in ensuring free and fair elections.',
    NULL, NULL,
    'अनुच्छेद 324 स्वतंत्रता, चुनाव संचालन, आदर्श आचार संहिता, सरकारी अधिकारियों पर नियंत्रण, पुनर्मतदान और EVM-VVPAT लिखें।', 'Include Article 324 independence, election conduct, Model Code of Conduct, control over officials, re-poll power, and EVM-VVPAT.',
    NULL, NULL,
    'लोकतंत्र की सफलता स्वतंत्र और निष्पक्ष चुनावों पर टिकी होती है। भारतीय संविधान के **अनुच्छेद 324** द्वारा स्थापित **भारत निर्वाचन आयोग (ECI)** को न्यायपालिका के समान स्वतंत्रता प्राप्त है। इसकी प्रमुख शक्तियाँ निम्नलिखित हैं:

1. **चुनाव प्रक्रिया का पूर्ण संचालन:** चुनाव की अधिसूचना जारी करने, मतदाता सूची अद्यतन करने, नामांकन जाँचने और परिणाम घोषित करने तक के सभी निर्णय आयोग स्वयं लेता है।
2. **आदर्श आचार संहिता (MCC) का क्रियान्वयन:** चुनाव घोषित होते ही आयोग आचार संहिता लागू करता है और उल्लंघन करने वाले किसी भी दल या मंत्री को चेतावनी या प्रचार-प्रतिबंध का दंड दे सकता है।
3. **सरकारी तंत्र पर नियंत्रण:** चुनाव ड्यूटी पर तैनात सभी जिलाधिकारी, शिक्षक व पुलिसकर्मी सरकार के नहीं, बल्कि सीधे निर्वाचन आयोग के अधीन कार्य करते हैं।
4. **पुनर्मतदान (Re-poll) व निष्पक्षता का आदेश:** यदि किसी मतदान केंद्र पर बूथ कैप्चरिंग या धांधली की सूचना मिले, तो आयोग वहाँ का मतदान रद्द कर पुनर्मतदान का आदेश दे सकता है।
5. **तकनीकी व पारदर्शी सुधार:** **EVM के साथ VVPAT पर्ची**, मतदाता फोटो पहचान पत्र (**EPIC**), **NOTA** विकल्प और उम्मीदवारों के अनिवार्य संपत्ति-अपराध शपथ-पत्र द्वारा आयोग ने भारतीय चुनावों को विश्वसनीय बनाया है।', 'Democratic legitimacy depends on free and fair elections. Established under **Article 324**, the **Election Commission of India (ECI)** enjoys independence comparable to the judiciary. Its key powers are:

1. **Complete Conduct of Elections:** ECI takes every decision from updating voter rolls and announcing schedules to verifying nominations and declaring results.
2. **Enforcing Model Code of Conduct:** Once elections are announced, ECI enforces the MCC and can reprimand or bar violating candidates and parties.
3. **Control Over Government Machinery:** During polls, all civil servants, teachers, and police on election duty work strictly under ECI’s command, not the ruling government.
4. **Power to Order Re-Polls:** If booth capturing or rigging is detected at any station, ECI can cancel polling there and order a fresh re-poll.
5. **Modern Transparency Reforms:** Through **EVM + VVPAT**, **EPIC Voter IDs**, **NOTA**, and mandatory candidate affidavits, ECI upholds transparent and credible elections.',
    $json$[{"cue_hi":"1. अनुच्छेद 324: न्यायपालिका जैसी संवैधानिक स्वतंत्रता","cue_en":"1. Art. 324: Judiciary-like constitutional independence"},{"cue_hi":"2. अधिसूचना से परिणाम तक संपूर्ण संचालन व आचार संहिता","cue_en":"2. End-to-end conduct & Model Code of Conduct"},{"cue_hi":"3. चुनाव ड्यूटी पर सरकारी तंत्र का सीधा नियंत्रण व पुनर्मतदान","cue_en":"3. Direct control over poll staff & re-poll authority"},{"cue_hi":"4. आधुनिक सुधार: EVM-VVPAT, EPIC, NOTA व शपथ-पत्र","cue_en":"4. Reforms: EVM-VVPAT, EPIC, NOTA & affidavits"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अनुच्छेद 324 व निर्वाचन आयोग की संवैधानिक स्वतंत्रता का परिचय","criterion_en":"Introduction citing Article 324 and ECI independence"},{"step_no":2,"marks":1.5,"criterion_hi":"चुनाव संचालन व आदर्श आचार संहिता (MCC) का स्पष्ट वर्णन","criterion_en":"Explains election conduct and Model Code of Conduct"},{"step_no":3,"marks":1.5,"criterion_hi":"सरकारी अधिकारियों पर नियंत्रण एवं पुनर्मतदान की शक्ति","criterion_en":"Covers command over officials and re-poll authority"},{"step_no":4,"marks":1,"criterion_hi":"EVM-VVPAT, EPIC व NOTA जैसे आधुनिक सुधारों के साथ निष्कर्ष","criterion_en":"Concludes with modern reforms (EVM-VVPAT, EPIC, NOTA)"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-9-SST-CH10 — Working of Parliamentary Institutions & Democratic Rights
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: संसदीय संस्थाएँ और लोकतांत्रिक अधिकार",
  "title_en": "30-Second Mindmap: Parliamentary Institutions & Democratic Rights",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-10-root",
    "label_hi": "संसदीय संस्थाएँ व मौलिक अधिकार",
    "label_en": "Institutions & Democratic Rights",
    "subtitle_hi": "विधायिका · कार्यपालिका · न्यायपालिका + 6 अधिकार",
    "subtitle_en": "Legislature · Executive · Judiciary + 6 Rights"
  },
  "branches": [
    {
      "id": "sst9-10-b1",
      "label_hi": "1. संसद (विधायिका)",
      "label_en": "1. Parliament (Legislature)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-10-b1a",
          "label_hi": "लोकसभा (निम्न सदन, जनता द्वारा प्रत्यक्ष निर्वाचित) बनाम राज्यसभा (उच्च सदन, स्थायी सदन)",
          "label_en": "Lok Sabha (directly elected, supreme on Money Bills & Cabinet) vs Rajya Sabha (permanent house)"
        },
        {
          "id": "sst9-10-b1b",
          "label_hi": "मुख्य कार्य: कानून निर्माण, सरकार पर नियंत्रण, धन/बजट स्वीकृति और राष्ट्रीय बहस",
          "label_en": "Core roles: Lawmaking, controlling executive, approving budgets/money bills, national debate"
        }
      ]
    },
    {
      "id": "sst9-10-b2",
      "label_hi": "2. कार्यपालिका (PM व राष्ट्रपति)",
      "label_en": "2. Executive (PM & President)",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-10-b2a",
          "label_hi": "राजनीतिक कार्यपालिका (प्रधानमंत्री व मंत्रिपरिषद् — वास्तविक शक्ति) बनाम स्थायी कार्यपालिका (IAS/नौकरशाही)",
          "label_en": "Political Executive (PM & Council of Ministers — real power) vs Permanent Executive (Civil Servants)"
        },
        {
          "id": "sst9-10-b2b",
          "label_hi": "राष्ट्रपति: राष्ट्र का औपचारिक प्रमुख व सर्वोच्च सेनापति; मंत्रिपरिषद् की सलाह से कार्य",
          "label_en": "President: Ceremonial Head of State & Supreme Commander; acts on Council of Ministers’ advice"
        }
      ]
    },
    {
      "id": "sst9-10-b3",
      "label_hi": "3. स्वतंत्र न्यायपालिका व PIL",
      "label_en": "3. Independent Judiciary & PIL",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-10-b3a",
          "label_hi": "एकीकृत प्रणाली: सर्वोच्च न्यायालय -> उच्च न्यायालय (पटना HC) -> जिला न्यायालय",
          "label_en": "Integrated hierarchy: Supreme Court -> High Courts (Patna HC) -> District Courts"
        },
        {
          "id": "sst9-10-b3b",
          "label_hi": "न्यायिक समीक्षा (Judicial Review) + जनहित याचिका (PIL) — संविधान व अधिकारों का रक्षक",
          "label_en": "Judicial Review + Public Interest Litigation (PIL) — Guardian of Constitution & Rights"
        }
      ]
    },
    {
      "id": "sst9-10-b4",
      "label_hi": "4. 6 मौलिक अधिकार (अनु. 14–32)",
      "label_en": "4. Six Fundamental Rights (Art. 14–32)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-10-b4a",
          "label_hi": "समानता (14–18), स्वतंत्रता (19–22), शोषण विरुद्ध (23–24), धर्म (25–28), संस्कृति-शिक्षा (29–30)",
          "label_en": "Equality (14–18), Freedom (19–22), Against Exploitation (23–24), Religion (25–28), Culture/Edu (29–30)"
        },
        {
          "id": "sst9-10-b4b",
          "label_hi": "संवैधानिक उपचारों का अधिकार (अनुच्छेद 32 — डॉ. आंबेडकर ने \"संविधान का हृदय व आत्मा\" कहा)",
          "label_en": "Right to Constitutional Remedies (Art. 32 — Dr. Ambedkar’s \"Heart and Soul\")"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-10-sec1",
    "order": 1,
    "heading_hi": "1. प्रमुख नीतिगत निर्णय कैसे होते हैं? — मंडल आयोग और संसद की सर्वोच्चता",
    "heading_en": "1. How Major Policy Decisions Happen — Mandal Commission & Parliament",
    "analogy_hi": "सोचिए आपके जिले में एक नया सरकारी कॉलेज खुलना है। क्या कोई एक व्यक्ति अकेले आदेश लिखकर इसे खोल सकता है? नहीं! विधानसभा/संसद बजट पास करती है, मंत्री नीति बनाते हैं, अधिकारी लागू करते हैं और विवाद होने पर पटना उच्च न्यायालय न्याय करता है। ठीक यही संस्थागत तालमेल 1990 के **मंडल आयोग** आदेश में दिखा!",
    "analogy_en": "Opening a new government college in a Bihar district is never one person’s whim — legislators approve funds, ministers craft policy, officers execute it, and courts resolve disputes. This exact institutional balance operated in the historic **1990 Mandal Commission** decision!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "13 अगस्त 1990 का कार्यालय ज्ञापन (मंडल आयोग): तीनों संस्थाओं की भूमिका",
      "title_en": "Office Memorandum of 13 August 1990 (Mandal Commission): Role of All Three Organs",
      "caption_hi": "बिहार (मधेपुरा) के बी.पी. मंडल की अध्यक्षता में 1979 में गठित द्वितीय पिछड़ा वर्ग आयोग",
      "caption_en": "Second Backward Classes Commission (1979) chaired by Bihar’s B.P. Mandal (Madhepura)",
      "direction": "TB",
      "steps": [
        {
          "id": "m1",
          "label_hi": "1. मंडल आयोग रिपोर्ट (1979–1980)",
          "label_en": "1. Mandal Commission Report (1979–1980)",
          "detail_hi": "बी.पी. मंडल (बिहार) की अध्यक्षता में सामाजिक व शैक्षणिक रूप से पिछड़े वर्गों (SEBC) को 27% आरक्षण की सिफारिश",
          "detail_en": "Chaired by B.P. Mandal (Bihar); recommended 27% job reservation for Socially & Educationally Backward Classes (SEBC)",
          "accent": "indigo"
        },
        {
          "id": "m2",
          "label_hi": "2. संसद और जनता दल का चुनावी वादा (1989)",
          "label_en": "2. Parliament & Janata Dal Mandate (1989)",
          "detail_hi": "प्रधानमंत्री वी.पी. सिंह की सरकार ने संसद में चर्चा के बाद कैबिनेट से औपचारिक निर्णय लिया",
          "detail_en": "PM V.P. Singh’s Cabinet took the formal policy decision backed by parliamentary debate",
          "accent": "emerald"
        },
        {
          "id": "m3",
          "label_hi": "3. कार्यपालिका द्वारा कार्यालय ज्ञापन (13 अगस्त 1990)",
          "label_en": "3. Executive Office Memorandum (13 Aug 1990)",
          "detail_hi": "कार्मिक एवं प्रशिक्षण विभाग के संयुक्त सचिव ने सरकारी आदेश (O.M. No. 36012/31/90) जारी किया",
          "detail_en": "Joint Secretary in Dept. of Personnel signed the official Office Memorandum implementing 27% quota",
          "accent": "amber"
        },
        {
          "id": "m4",
          "label_hi": "4. न्यायपालिका का अंतिम निर्णय (इंदिरा साहनी वाद, 1992)",
          "label_en": "4. Supreme Court Verdict (Indira Sawhney Case, 1992)",
          "detail_hi": "11 न्यायाधीशों की पीठ ने आदेश को वैध ठहराया और संपन्न वर्ग (क्रीमी लेयर) को बाहर रखने का संशोधन सुझाया",
          "detail_en": "11-judge bench upheld the 27% order as valid while excluding the well-off \"Creamy Layer\"",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "सिफारिश",
          "label_en": "Recommendation"
        },
        {
          "from": "m2",
          "to": "m3",
          "label_hi": "आदेश जारी",
          "label_en": "Order Issued"
        },
        {
          "from": "m3",
          "to": "m4",
          "label_hi": "न्यायिक समीक्षा",
          "label_en": "Judicial Review"
        }
      ]
    },
    "concept_md_hi": "### संसद के दोनों सदन: लोकसभा बनाम राज्यसभा\nभारतीय संसद में **राष्ट्रपति, लोकसभा और राज्यसभा** शामिल होते हैं। दोनों सदनों में मुख्य अंतर:\n1. **सामान्य विधेयक (Ordinary Bill):** दोनों सदनों से पास होना जरूरी है; मतभेद होने पर **संयुक्त अधिवेशन (Joint Session)** में अधिक सदस्य संख्या (543 बनाम 245) के कारण **लोकसभा** का पलड़ा भारी रहता है।\n2. **धन विधेयक (Money Bill):** केवल लोकसभा में पेश हो सकता है; राज्यसभा इसे रद्द नहीं कर सकती और अधिकतम **14 दिनों** तक रोककर केवल सुझाव दे सकती है।\n3. **मंत्रिपरिषद् पर नियंत्रण:** मंत्रिपरिषद् केवल **लोकसभा** के प्रति उत्तरदायी है। लोकसभा यदि **अविश्वास प्रस्ताव (No-Confidence Motion)** पारित कर दे, तो प्रधानमंत्री सहित पूरी सरकार को त्यागपत्र देना पड़ता है — राज्यसभा के पास यह शक्ति नहीं है।",
    "concept_md_en": "### Two Houses of Parliament: Why Lok Sabha Is More Powerful Than Rajya Sabha\nIndia’s Parliament comprises the **President, Lok Sabha, and Rajya Sabha**:\n1. **Ordinary Laws:** Must pass both houses; in any deadlock, a **Joint Session** favours the **Lok Sabha** because of its larger strength (543 vs 245).\n2. **Money Bills:** Can be introduced only in the Lok Sabha; the Rajya Sabha cannot reject a Money Bill and may delay it for at most **14 days**.\n3. **Control Over Council of Ministers:** Only the Lok Sabha can pass a **No-Confidence Motion** forcing the Prime Minister and ministers to resign — the Rajya Sabha does not possess this power.",
    "exam_tip_hi": "पक्का OMR तथ्य: **धन विधेयक (Money Bill)** को राज्यसभा अधिकतम **14 दिन** तक ही रोक सकती है, और मंडल आयोग के अध्यक्ष **बी.पी. मंडल** बिहार के पूर्व मुख्यमंत्री व मधेपुरा से सांसद थे!",
    "exam_tip_en": "Guaranteed MCQ hits: Rajya Sabha can hold a **Money Bill** for at most **14 days**, and **B.P. Mandal** (Mandal Commission Chair) was from Madhepura, Bihar!",
    "glossary_terms": [
      {
        "term_hi": "कार्यालय ज्ञापन (Office Memorandum)",
        "term_en": "Office Memorandum",
        "pronunciation_hi": "का-र्या-ल-य ज्ञा-प-न",
        "definition_hi": "सरकार के सक्षम अधिकारी द्वारा नीतिगत निर्णय को लागू करने हेतु जारी औपचारिक लिखित आदेश।",
        "definition_en": "Formal written communication issued by a competent government authority announcing a policy decision."
      },
      {
        "term_hi": "अविश्वास प्रस्ताव",
        "term_en": "No-Confidence Motion",
        "pronunciation_hi": "अ-वि-श्वा-स प्र-स्ता-व",
        "definition_hi": "लोकसभा में लाया जाने वाला प्रस्ताव जिसके पारित होने पर प्रधानमंत्री और मंत्रिपरिषद् को त्यागपत्र देना पड़ता है।",
        "definition_en": "Motion moved in the Lok Sabha which, if passed by majority, forces the PM and Council of Ministers to resign."
      }
    ],
    "quick_check": {
      "q_hi": "राज्यसभा किसी धन विधेयक (Money Bill) को अधिकतम कितने दिनों तक रोक सकती है?",
      "q_en": "For how many maximum days can the Rajya Sabha delay a Money Bill?",
      "answer_hi": "अधिकतम **14 दिनों** तक (उसके बाद वह स्वतः पारित मान लिया जाता है)।",
      "answer_en": "A maximum of **14 days** (after which it is deemed passed)."
    }
  },
  {
    "id": "sst9-10-sec2",
    "order": 2,
    "heading_hi": "2. कार्यपालिका: राजनीतिक बनाम स्थायी कार्यपालिका, प्रधानमंत्री और राष्ट्रपति",
    "heading_en": "2. The Executive: Political vs Permanent Executive, Prime Minister & President",
    "analogy_hi": "बिहार के किसी जिले में जनता द्वारा चुने गए विधायक और मंत्री विकास की नीति तय करते हैं (राजनीतिक कार्यपालिका), जबकि जिलाधिकारी (DM/IAS) व प्रखंड विकास पदाधिकारी (BDO) उस नीति को जमीन पर लागू करते हैं (स्थायी कार्यपालिका)।",
    "analogy_en": "In any Bihar district, elected ministers set public policy (Political Executive), while District Magistrates (IAS) and BDOs implement it on the ground (Permanent Executive).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "राजनीतिक कार्यपालिका बनाम स्थायी कार्यपालिका एवं प्रधानमंत्री बनाम राष्ट्रपति",
      "title_en": "Political vs Permanent Executive and Prime Minister vs President",
      "headers_hi": [
        "आधार",
        "राजनीतिक कार्यपालिका (PM व मंत्री)",
        "स्थायी कार्यपालिका (सिविल सेवक / IAS)"
      ],
      "headers_en": [
        "Basis",
        "Political Executive (PM & Ministers)",
        "Permanent Executive (Civil Servants)"
      ],
      "rows": [
        {
          "cells_hi": [
            "चयन प्रक्रिया",
            "जनता द्वारा निश्चित अवधि (5 वर्ष) के लिए निर्वाचित।",
            "प्रतियोगी परीक्षा (UPSC/BPSC) द्वारा योग्यता आधारित स्थायी नियुक्ति।"
          ],
          "cells_en": [
            "Selection",
            "Elected by the people for a fixed 5-year term.",
            "Appointed permanently through merit-based exams (UPSC/BPSC)."
          ]
        },
        {
          "cells_hi": [
            "निर्णय का अंतिम अधिकार",
            "अंतिम नीतिगत निर्णय मंत्री का होता है क्योंकि वह जनता के प्रति उत्तरदायी है।",
            "विशेषज्ञ तकनीकी सलाह देते हैं और मंत्री के निर्णय को लागू करते हैं।"
          ],
          "cells_en": [
            "Final Authority",
            "Ministers take final policy decisions since they answer to voters.",
            "Provide expert advice and execute ministerial policies."
          ]
        },
        {
          "cells_hi": [
            "कार्यकाल",
            "सरकार बदलने या चुनाव हारने पर पद समाप्त।",
            "सरकार बदलने के बावजूद सेवानिवृत्ति तक पद पर बने रहते हैं।"
          ],
          "cells_en": [
            "Tenure",
            "Changes whenever the ruling party or coalition changes.",
            "Remains in office across governments until retirement."
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पद",
            "प्रधानमंत्री (सरकार का प्रमुख), कैबिनेट मंत्री, राज्य मंत्री।",
            "कैबिनेट सचिव, जिलाधिकारी (DM), पुलिस अधीक्षक (SP)।"
          ],
          "cells_en": [
            "Key Roles",
            "Prime Minister (Head of Government), Cabinet & State Ministers.",
            "Cabinet Secretary, District Magistrate (DM), SP."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रधानमंत्री और मंत्रिपरिषद् (वास्तविक कार्यपालिका)\n- **नियुक्ति:** राष्ट्रपति लोकसभा में बहुमत प्राप्त दल या गठबंधन के नेता को प्रधानमंत्री नियुक्त करते हैं। प्रधानमंत्री की सलाह पर अन्य मंत्रियों की नियुक्ति होती है।\n- **मंत्रिपरिषद् के 3 स्तर:** (1) **कैबिनेट मंत्री** (प्रमुख मंत्रालयों के शीर्ष प्रभारी — लगभग 20–25 मंत्री, मुख्य फैसले यही लेते हैं), (2) **स्वतंत्र प्रभार वाले राज्य मंत्री**, तथा (3) **राज्य मंत्री**।\n- **प्रधानमंत्री की शक्तियाँ:** कैबिनेट बैठकों की अध्यक्षता, मंत्रियों को विभाग आवंटन/फेरबदल, विभिन्न मंत्रालयों में समन्वय; हालांकि **गठबंधन सरकार (Coalition Government)** में सहयोगी दलों की सहमति का ध्यान रखना पड़ता है।\n\n### भारत के राष्ट्रपति (राष्ट्र के औपचारिक प्रमुख)\n- राष्ट्रपति का चुनाव सीधे जनता नहीं, बल्कि **संसद के निर्वाचित सदस्यों (MPs) और राज्यों की विधानसभाओं के निर्वाचित विधायकों (MLAs)** के निर्वाचक मंडल द्वारा होता है।\n- सभी प्रमुख नियुक्तियाँ (मुख्य न्यायाधीश, राज्यपाल, चुनाव आयुक्त, राजदूत), अंतर्राष्ट्रीय संधियाँ और सशस्त्र सेनाओं की सर्वोच्च कमान राष्ट्रपति के नाम पर होती है — पर वे यह सब **मंत्रिपरिषद् की सलाह** से करते हैं। (जब किसी दल को स्पष्ट बहुमत न मिले, तब राष्ट्रपति अपने विवेक से प्रधानमंत्री चुनते हैं।)",
    "concept_md_en": "### Prime Minister & Council of Ministers (Real Executive)\n- **Appointment:** The President appoints the leader of the Lok Sabha majority party/coalition as Prime Minister, and appoints other ministers on the PM’s advice.\n- **Three Tiers of Ministers:** (1) **Cabinet Ministers** (top leaders heading major ministries who take core decisions), (2) **Ministers of State with Independent Charge**, and (3) **Ministers of State**.\n- **PM’s Powers:** Chairs Cabinet meetings, coordinates ministries, allocates/reshuffles portfolios (moderated by coalition partners during **Coalition Governments**).\n\n### The President of India (Head of State)\n- Elected indirectly by an electoral college of **elected MPs and elected MLAs**.\n- Supreme Commander of Defence Forces; all major appointments (CJI, Governors, CEC) and treaties occur in the President’s name — exercised strictly on the **advice of the Council of Ministers** (except exercising discretion when no party wins a clear Lok Sabha majority).",
    "exam_tip_hi": "सटीक अंतर याद रखें: **राष्ट्रपति = राष्ट्र का प्रमुख (Head of State)**; **प्रधानमंत्री = सरकार का प्रमुख (Head of Government)**! तथा राष्ट्रपति के चुनाव में केवल **निर्वाचित MP व MLA** वोट देते हैं (मनोनीत सदस्य नहीं)।",
    "exam_tip_en": "Lock the distinction: **President = Head of State**; **Prime Minister = Head of Government**! Only **elected MPs and MLAs** vote in the Presidential election.",
    "glossary_terms": [
      {
        "term_hi": "गठबंधन सरकार",
        "term_en": "Coalition Government",
        "pronunciation_hi": "ग-ठ-बं-ध-न स-र-का-र",
        "definition_hi": "जब किसी एक दल को स्पष्ट बहुमत न मिले तो दो या अधिक राजनीतिक दलों के साझा समझौते से बनने वाली सरकार।",
        "definition_en": "Government formed by an alliance of two or more political parties when no single party secures a clear majority."
      },
      {
        "term_hi": "कैबिनेट (मंत्रिमंडल)",
        "term_en": "Cabinet",
        "pronunciation_hi": "कै-बि-ने-ट",
        "definition_hi": "प्रधानमंत्री और प्रमुख मंत्रालयों के वरिष्ठतम मंत्रियों का आंतरिक समूह जो सरकार के शीर्ष नीतिगत निर्णय लेता है।",
        "definition_en": "Inner ring of top-level ministers headed by the PM taking major policy decisions."
      }
    ],
    "quick_check": {
      "q_hi": "संसदीय लोकतंत्र में तकनीकी रूप से कम शिक्षित होने पर भी अंतिम निर्णय अधिकारी के बजाय मंत्री के हाथ में क्यों होता है?",
      "q_en": "Why does a political minister hold final decision power over a highly qualified civil servant?",
      "answer_hi": "क्योंकि लोकतंत्र में **जनता की इच्छा सर्वोच्च** है — मंत्री जनता द्वारा चुना गया प्रतिनिधि है और चुनाव में जनता के प्रति सीधे जवाबदेह होता है।",
      "answer_en": "Because the **will of the people is supreme** — an elected minister is directly accountable to voters."
    }
  },
  {
    "id": "sst9-10-sec3",
    "order": 3,
    "heading_hi": "3. स्वतंत्र एवं एकीकृत न्यायपालिका: सर्वोच्च न्यायालय, न्यायिक समीक्षा व PIL",
    "heading_en": "3. Independent & Integrated Judiciary: Supreme Court, Judicial Review & PIL",
    "analogy_hi": "यदि बिहार के किसी गाँव के गरीब किसान के साथ कोई सरकारी विभाग अन्याय करे, तो वह बिना डरे **पटना उच्च न्यायालय** या **भारत के सर्वोच्च न्यायालय** की शरण ले सकता है। यदि न्यायाधीश सरकार के दबाव में होते, तो क्या आम नागरिक को न्याय मिल पाता? कभी नहीं!",
    "analogy_en": "If a government department wrongs a poor farmer in Bihar, they can freely petition the **Patna High Court** or **Supreme Court of India**. Without judicial independence, ordinary citizens could never win justice against state power!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारत की एकीकृत एवं स्वतंत्र न्यायपालिका की संरचना",
      "title_en": "Structure of India’s Integrated & Independent Judiciary",
      "caption_hi": "न्यायाधीश की नियुक्ति: राष्ट्रपति (मुख्य न्यायाधीश की सलाह से) | हटाना: केवल संसद द्वारा महाभियोग प्रस्ताव (2/3 बहुमत)",
      "caption_en": "Appointment: President (with CJI consultation) | Removal: Only by Parliamentary Impeachment (2/3rd majority)",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 170,
          "y": 12,
          "width": 300,
          "height": 52,
          "rx": 10,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 34,
          "text_hi": "भारत का सर्वोच्च न्यायालय (नई दिल्ली)",
          "text_en": "Supreme Court of India (New Delhi)",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 53,
          "text_hi": "संविधान का अंतिम व्याख्याकार · न्यायिक समीक्षा · PIL",
          "text_en": "Final Interpreter of Constitution · Judicial Review · PIL",
          "fill": "#DBEAFE",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 64,
          "x2": 320,
          "y2": 96,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 125,
          "y": 98,
          "width": 390,
          "height": 52,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "राज्यों के उच्च न्यायालय (जैसे पटना उच्च न्यायालय — 1916)",
          "text_en": "State High Courts (e.g., Patna High Court — Est. 1916)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 139,
          "text_hi": "राज्य स्तर पर अपील सुनवाई एवं अनुच्छेद 226 के तहत रिट (Writ) अधिकार",
          "text_en": "State-level appeals & Writ protection of rights under Article 226",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 150,
          "x2": 320,
          "y2": 182,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 75,
          "y": 184,
          "width": 490,
          "height": 64,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 206,
          "text_hi": "जिला एवं अधीनस्थ न्यायालय (दीवानी व फौजदारी) + लोक अदालत",
          "text_en": "District & Subordinate Courts (Civil & Criminal) + Lok Adalat",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 226,
          "text_hi": "सर्वोच्च न्यायालय के फैसले देश के सभी न्यायालयों के लिए बाध्यकारी होते हैं (एकीकृत न्याय प्रणाली)",
          "text_en": "Supreme Court rulings bind every court in India (Integrated Judicial System)",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 242,
          "text_hi": "स्वतंत्रता की गारंटी: विधायिका व कार्यपालिका के नियंत्रण से पूर्णतः मुक्त",
          "text_en": "Independence Guarantee: Completely free from legislative & executive control",
          "fill": "#B45309",
          "fontSize": 9.5,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### सर्वोच्च न्यायालय के प्रमुख अधिकार क्षेत्र\n1. **विवाद समाधान:** (क) नागरिकों के बीच, (ख) नागरिक और सरकार के बीच, (ग) दो या अधिक राज्य सरकारों के बीच, तथा (घ) केंद्र और राज्य सरकार के बीच के विवादों का अंतिम निपटारा।\n2. **न्यायिक समीक्षा (Judicial Review):** यदि संसद या विधानसभा कोई ऐसा कानून बनाए जो संविधान के **मूल ढाँचे (Basic Structure)** के विरुद्ध हो, तो सर्वोच्च न्यायालय या उच्च न्यायालय उसे **असंवैधानिक (अवैध)** घोषित कर सकते हैं।\n3. **जनहित याचिका (PIL — Public Interest Litigation):** यदि सरकारी कार्रवाई से व्यापक जनहित को नुकसान पहुँच रहा हो (जैसे नदी प्रदूषण या बाल श्रम), तो कोई भी जागरूक नागरिक या संस्था सीधे अदालत में जनहित याचिका दायर कर सकती है।\n4. **स्वतंत्रता की सुरक्षा:** न्यायाधीशों को एक बार नियुक्त होने के बाद हटाना लगभग असंभव है — केवल संसद के दोनों सदनों में अलग-अलग **दो-तिहाई (2/3) बहुमत** से पारित महाभियोग प्रस्ताव द्वारा ही हटाया जा सकता है।",
    "concept_md_en": "### Core Powers of the Supreme Court of India\n1. **Dispute Resolution:** Adjudicates disputes (a) between citizens, (b) between citizens and government, (c) between two or more states, and (d) between Union and State governments.\n2. **Judicial Review:** Supreme Court and High Courts can strike down any law or executive order that violates the **Basic Structure** of the Constitution.\n3. **Public Interest Litigation (PIL):** Any public-spirited citizen can approach the courts on behalf of society when public interest is harmed (e.g., pollution, child labour, unsafe schools).\n4. **Safeguards of Independence:** Once appointed, a judge cannot be removed by ministers — only by an **Impeachment motion** passed separately by a **two-thirds majority** in both Houses of Parliament.",
    "exam_tip_hi": "याद रखें: बिहार के **पटना उच्च न्यायालय** की स्थापना **1916** में हुई थी, और सर्वोच्च न्यायालय संविधान के **मूल ढाँचे (Basic Structure)** का रक्षक है!",
    "exam_tip_en": "Bihar & Board highlight: **Patna High Court** was established in **1916**, and the Supreme Court protects the Constitution’s **Basic Structure** via Judicial Review!",
    "glossary_terms": [
      {
        "term_hi": "न्यायिक समीक्षा (Judicial Review)",
        "term_en": "Judicial Review",
        "pronunciation_hi": "न्या-यि-क स-मी-क्षा",
        "definition_hi": "संसद या सरकार द्वारा बनाए गए किसी कानून की संवैधानिक वैधता जाँचने और असंवैधानिक होने पर रद्द करने की न्यायालय की शक्ति।",
        "definition_en": "Power of the Supreme Court and High Courts to examine and invalidate any law violating the Constitution."
      },
      {
        "term_hi": "जनहित याचिका (PIL)",
        "term_en": "Public Interest Litigation (PIL)",
        "pronunciation_hi": "ज-न-हि-त या-चि-का",
        "definition_hi": "सार्वजनिक हित की रक्षा हेतु किसी भी नागरिक द्वारा सीधे उच्च या सर्वोच्च न्यायालय में दायर की जाने वाली याचिका।",
        "definition_en": "Petition filed by any citizen in High Court or Supreme Court to protect broad public interest."
      }
    ],
    "quick_check": {
      "q_hi": "सर्वोच्च या उच्च न्यायालय के न्यायाधीश को पद से हटाने के लिए संसद में कितने बहुमत की आवश्यकता होती है?",
      "q_en": "What parliamentary majority is needed to remove a Supreme Court or High Court judge?",
      "answer_hi": "संसद के दोनों सदनों में अलग-अलग **दो-तिहाई (2/3) सदस्यों के बहुमत** से पारित महाभियोग प्रस्ताव।",
      "answer_en": "An impeachment motion passed separately by a **two-thirds majority** in both Houses of Parliament."
    }
  },
  {
    "id": "sst9-10-sec4",
    "order": 4,
    "heading_hi": "4. लोकतांत्रिक अधिकार: भारतीय संविधान के 6 मौलिक अधिकार (अनुच्छेद 14–32) व NHRC",
    "heading_en": "4. Democratic Rights: Six Fundamental Rights (Articles 14–32) & NHRC",
    "analogy_hi": "अधिकारों के बिना जीवन कैसा होता है? इसे सऊदी अरब (जहाँ नागरिक राजा नहीं बदल सकते), गुआंतानामो बे (जहाँ बिना मुकदमे कैदियों को रखा गया) और कोसोवो के जातीय नरसंहार से समझें। भारतीय संविधान हमें **6 मौलिक अधिकार** देता है जो हर नागरिक के सम्मान का कवच हैं!",
    "analogy_en": "What is life without rights? Look at Guantanamo Bay (detention without trial), Saudi Arabia (hereditary monarchy), and Kosovo’s ethnic massacre. India’s Constitution shields every citizen with **6 Fundamental Rights**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतीय संविधान के 6 मौलिक अधिकार (भाग-3, अनुच्छेद 14–32)",
      "title_en": "Six Fundamental Rights in the Indian Constitution (Part III, Art. 14–32)",
      "headers_hi": [
        "मौलिक अधिकार",
        "अनुच्छेद",
        "मुख्य प्रावधान एवं रक्षा"
      ],
      "headers_en": [
        "Fundamental Right",
        "Articles",
        "Core Provisions & Safeguards"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. समानता का अधिकार",
            "अनु. 14–18",
            "कानून के समक्ष समता, धर्म-जाति-लिंग भेदभाव निषेध, अवसर की समानता, अस्पृश्यता (अनु. 17) व उपाधियों का अंत।"
          ],
          "cells_en": [
            "1. Right to Equality",
            "Art. 14–18",
            "Equality before law, ban on discrimination, equal opportunity, abolition of Untouchability (Art. 17) & titles."
          ]
        },
        {
          "cells_hi": [
            "2. स्वतंत्रता का अधिकार",
            "अनु. 19–22",
            "अभिव्यक्ति, शांतिपूर्ण सभा, संगठन, देश में भ्रमण-निवास-पेशा की 6 स्वतंत्रताएँ; जीवन व दैहिक स्वतंत्रता (अनु. 21) तथा शिक्षा (21A)।"
          ],
          "cells_en": [
            "2. Right to Freedom",
            "Art. 19–22",
            "6 freedoms (speech, assembly, union, movement, residence, profession); Life & Personal Liberty (Art. 21) & Education (21A)."
          ]
        },
        {
          "cells_hi": [
            "3. शोषण के विरुद्ध अधिकार",
            "अनु. 23–24",
            "मानव तस्करी व बेगार (बंधुआ मजदूरी) पर रोक (अनु. 23); 14 वर्ष से कम बच्चों से जोखिमपूर्ण श्रम निषेध (अनु. 24)।"
          ],
          "cells_en": [
            "3. Right Against Exploitation",
            "Art. 23–24",
            "Bans human trafficking & Begar/forced labour (Art. 23); prohibits child labour under age 14 in hazardous work (Art. 24)."
          ]
        },
        {
          "cells_hi": [
            "4. धार्मिक स्वतंत्रता का अधिकार",
            "अनु. 25–28",
            "अंतःकरण और किसी भी धर्म को मानने, आचरण करने व प्रचार की स्वतंत्रता (जबरन धर्मांतरण नहीं)।"
          ],
          "cells_en": [
            "4. Right to Freedom of Religion",
            "Art. 25–28",
            "Freedom of conscience to profess, practice, and propagate any faith peacefully (no forced conversion)."
          ]
        },
        {
          "cells_hi": [
            "5. सांस्कृतिक एवं शैक्षणिक अधिकार",
            "अनु. 29–30",
            "अल्पसंख्यकों को अपनी भाषा, लिपि व संस्कृति की रक्षा करने तथा अपने शिक्षण संस्थान स्थापित करने का अधिकार।"
          ],
          "cells_en": [
            "5. Cultural & Educational Rights",
            "Art. 29–30",
            "Protects minorities’ right to preserve language, script, and culture and run educational institutions."
          ]
        },
        {
          "cells_hi": [
            "6. संवैधानिक उपचारों का अधिकार",
            "अनु. 32",
            "किसी मौलिक अधिकार के हनन पर सीधे सर्वोच्च न्यायालय जाने का अधिकार — डॉ. आंबेडकर ने इसे \"संविधान का हृदय व आत्मा\" कहा!"
          ],
          "cells_en": [
            "6. Right to Constitutional Remedies",
            "Art. 32",
            "Right to move Supreme Court directly if rights are violated — called \"Heart and Soul of Constitution\" by Dr. Ambedkar!"
          ]
        }
      ]
    },
    "concept_md_hi": "### अधिकारों की रक्षा: अनुच्छेद 32, रिट (Writs) और NHRC\n- **डॉ. भीमराव आंबेडकर** ने **अनुच्छेद 32 (संवैधानिक उपचारों का अधिकार)** को *\"संविधान का हृदय और आत्मा\"* कहा क्योंकि इसके बिना बाकी पाँच अधिकार केवल कागज के शब्द रह जाते।\n- **राष्ट्रीय मानवाधिकार आयोग (NHRC):** वर्ष **1993** में कानून द्वारा स्थापित स्वतंत्र आयोग जो मानवाधिकार उल्लंघन की जाँच करता है (जैसे हिरासत में हिंसा, बाल मजदूरी) — ध्यान दें कि NHRC स्वयं सजा नहीं दे सकता, बल्कि न्यायालय या सरकार को जाँच रिपोर्ट व अनुशंसा भेजता है।\n- **अधिकारों का बढ़ता दायरा:** संविधान के विस्तार से आज **सूचना का अधिकार (RTI, 2005)**, **निःशुल्क शिक्षा का अधिकार (अनुच्छेद 21A — 6 से 14 वर्ष)** और **भोजन व स्वच्छ पर्यावरण का अधिकार** भी मौलिक अधिकारों से जुड़ चुके हैं।",
    "concept_md_en": "### Enforcing Rights: Article 32, Writs & NHRC\n- **Dr. B.R. Ambedkar** hailed **Article 32 (Right to Constitutional Remedies)** as the *\"Heart and Soul of the Constitution\"* because it makes the other five rights legally enforceable via Supreme Court Writs.\n- **National Human Rights Commission (NHRC):** Independent statutory body established in **1993** to investigate human rights violations; it cannot punish offenders directly but submits inquiries and recommendations to courts and governments.\n- **Expanding Scope of Rights:** Modern constitutional interpretation includes **Right to Information (RTI, 2005)**, **Right to Education (Art. 21A for ages 6–14)**, and Right to Food and Clean Environment.",
    "exam_tip_hi": "पक्का OMR त्रिकूट याद रखें: **अनुच्छेद 17 = अस्पृश्यता (छुआछूत) का अंत** · **अनुच्छेद 24 = 14 वर्ष से कम बाल श्रम निषेध** · **अनुच्छेद 32 = संवैधानिक उपचार (हृदय और आत्मा)**!",
    "exam_tip_en": "Lock this unbeatable MCQ trio: **Art. 17 = Abolition of Untouchability** · **Art. 24 = Ban on Child Labour under 14** · **Art. 32 = Constitutional Remedies (Heart & Soul)**!",
    "glossary_terms": [
      {
        "term_hi": "बेगार (Begar)",
        "term_en": "Forced Unpaid Labour (Begar)",
        "pronunciation_hi": "बे-गा-र",
        "definition_hi": "किसी व्यक्ति से बिना मजदूरी या बहुत कम मजदूरी पर जबरन काम करवाना, जिसे अनुच्छेद 23 के तहत दंडनीय अपराध बनाया गया है।",
        "definition_en": "Practice of forcing workers to render free or nominal-wage labour against their will, outlawed under Article 23."
      },
      {
        "term_hi": "रिट (समादेश / Writ)",
        "term_en": "Constitutional Writ",
        "pronunciation_hi": "रि-ट",
        "definition_hi": "मौलिक अधिकारों के उल्लंघन को रोकने हेतु सर्वोच्च न्यायालय (अनु. 32) या उच्च न्यायालय (अनु. 226) द्वारा जारी औपचारिक कानूनी आदेश।",
        "definition_en": "Formal legal order issued by Supreme Court (Art. 32) or High Court (Art. 226) to enforce Fundamental Rights."
      },
      {
        "term_hi": "राष्ट्रीय मानवाधिकार आयोग (NHRC)",
        "term_en": "National Human Rights Commission",
        "pronunciation_hi": "रा-ष्ट्री-य मा-न-वा-धि-का-र आ-यो-ग",
        "definition_hi": "1993 में स्थापित स्वतंत्र आयोग जो मानवाधिकार हनन के मामलों की जाँच कर सरकार व न्यायालय को अनुशंसा भेजता है।",
        "definition_en": "Independent body set up in 1993 to investigate human rights abuses and recommend relief."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. भीमराव आंबेडकर ने किस मौलिक अधिकार को \"संविधान का हृदय और आत्मा\" कहा था?",
      "q_en": "Which Fundamental Right did Dr. B.R. Ambedkar call the \"Heart and Soul of the Constitution\"?",
      "answer_hi": "**संवैधानिक उपचारों का अधिकार (अनुच्छेद 32)** को।",
      "answer_en": "**Right to Constitutional Remedies (Article 32)**."
    }
  },
  {
    "id": "sst9-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार *लोकतांत्रिक राजनीति भाग-1* के \"संस्थाओं का कामकाज\" और \"लोकतांत्रिक अधिकार\" अध्यायों के सभी पाठ्यपुस्तक प्रश्नों के प्रमाणित उत्तर यहाँ संकलित हैं।",
    "analogy_en": "Verified answers to all textbook exercises from SCERT Bihar Class 9 Democratic Politics chapters on Working of Institutions and Democratic Rights.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 10)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 10)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "13 अगस्त 1990 का कार्यालय ज्ञापन किस विषय से जुड़ा था?",
            "सामाजिक व शैक्षणिक रूप से पिछड़े वर्गों (SEBC) को सरकारी नौकरियों में 27% आरक्षण (मंडल आयोग)।"
          ],
          "cells_en": [
            "What was the 13 August 1990 Office Memorandum about?",
            "27% reservation in central civil jobs for SEBC (Mandal Commission)."
          ]
        },
        {
          "cells_hi": [
            "भारत के सशस्त्र बलों का सर्वोच्च सेनापति कौन होता है?",
            "भारत के राष्ट्रपति (President of India)।"
          ],
          "cells_en": [
            "Who is the Supreme Commander of India’s Defence Forces?",
            "The President of India."
          ]
        },
        {
          "cells_hi": [
            "संसद का कौन-सा सदन अधिक शक्तिशाली है और क्यों?",
            "लोकसभा — क्योंकि वह जनता द्वारा प्रत्यक्ष निर्वाचित है, धन विधेयक व मंत्रिपरिषद् पर उसका सीधा नियंत्रण है।"
          ],
          "cells_en": [
            "Which House of Parliament is more powerful and why?",
            "Lok Sabha — directly elected, controls Money Bills and the Council of Ministers."
          ]
        },
        {
          "cells_hi": [
            "गुआंतानामो बे जेल किस देश के नियंत्रण में थी और वहाँ किस अधिकार का उल्लंघन हुआ?",
            "अमेरिका के नियंत्रण में; लगभग 600 कैदियों को बिना मुकदमे व बिना कानूनी सहायता के रखा गया।"
          ],
          "cells_en": [
            "Which nation ran Guantanamo Bay prison and what right was violated?",
            "The USA; ~600 detainees were held secretly without trial or legal access."
          ]
        },
        {
          "cells_hi": [
            "अस्पृश्यता (छुआछूत) का अंत किस अनुच्छेद में वर्णित है?",
            "अनुच्छेद 17 (समानता के अधिकार के अंतर्गत)।"
          ],
          "cells_en": [
            "Which Article abolishes Untouchability?",
            "Article 17 (under Right to Equality)."
          ]
        },
        {
          "cells_hi": [
            "भारत में राष्ट्रीय मानवाधिकार आयोग (NHRC) की स्थापना कब हुई?",
            "वर्ष 1993 में।"
          ],
          "cells_en": [
            "When was the National Human Rights Commission (NHRC) established?",
            "In 1993."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: लोकतंत्र में राजनीतिक संस्थाओं की क्या आवश्यकता है?**\n- **उत्तर:** संस्थाएँ नियम और बैठकें तय करती हैं जिनसे लोकतांत्रिक निर्णय सुचारू चलते हैं। यद्यपि संस्थागत प्रक्रिया से निर्णय में कुछ समय लगता है, पर व्यापक परामर्श के कारण एक व्यक्ति द्वारा मनमाना या खराब फैसला लेना कठिन हो जाता है और विवाद होने पर न्यायपालिका संतुलन बनाती है।\n\n**प्रश्न 2: शोषण के विरुद्ध अधिकार (अनुच्छेद 23–24) में किन तीन बुराइयों को गैर-कानूनी घोषित किया गया है?**\n- **उत्तर:** (1) **मानव व्यापार (तस्करी)** विशेषकर महिलाओं व बच्चों की खरीद-बिक्री, (2) **बेगार या बंधुआ मजदूरी** (बिना वेतन जबरन काम), तथा (3) **बाल श्रम** (14 वर्ष से कम आयु के बच्चों को कारखानों, खदानों या जोखिमपूर्ण कार्यों में लगाना)।\n\n**प्रश्न 3: गिरफ्तार व्यक्ति को संविधान के अनुच्छेद 22 के तहत कौन-सी तीन सुरक्षाएँ मिलती हैं?**\n- **उत्तर:** (1) गिरफ्तारी का कारण जानने का अधिकार, (2) गिरफ्तारी के **24 घंटे के भीतर** निकटतम मजिस्ट्रेट के सामने पेश होने का अधिकार, और (3) अपनी पसंद के वकील से सलाह लेने व बचाव करने का अधिकार।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: Why does a democracy need political institutions?**\n- **Answer:** Institutions lay down transparent rules and meetings. Although consultation takes time, it prevents hasty, arbitrary one-person decisions and enables courts to balance disputes lawfully.\n\n**Q2: Which three evils are declared illegal under the Right Against Exploitation (Art. 23–24)?**\n- **Answer:** (1) **Human trafficking** (buying and selling humans), (2) **Begar or forced bonded labour**, and (3) **Child labour** under age 14 in factories, mines, or hazardous occupations.\n\n**Q3: What three protections does an arrested person have under Article 22?**\n- **Answer:** (1) Right to be informed of grounds of arrest, (2) Right to be produced before the nearest magistrate within **24 hours**, and (3) Right to consult and be defended by a lawyer.",
    "exam_tip_hi": "गिरफ्तार व्यक्ति के अधिकारों का **\"24 घंटे के भीतर मजिस्ट्रेट के समक्ष पेशी\"** नियम OMR और 2M दोनों में बेहद लोकप्रिय है!",
    "exam_tip_en": "Remember the **24-hour magistrate rule** under Article 22 — asked repeatedly in both OMR and 2-mark questions!",
    "glossary_terms": [
      {
        "term_hi": "अस्पृश्यता (Untouchability)",
        "term_en": "Untouchability",
        "pronunciation_hi": "अ-स्पृ-श्य-ता",
        "definition_hi": "जन्म या जाति के आधार पर सामाजिक बहिष्कार या छुआछूत की कुप्रथा, जिसे अनुच्छेद 17 द्वारा पूर्णतः समाप्त व दंडनीय अपराध घोषित किया गया है।",
        "definition_en": "Discriminatory social exclusion based on caste, completely abolished and made punishable under Article 17."
      },
      {
        "term_hi": "मौलिक अधिकार",
        "term_en": "Fundamental Rights",
        "pronunciation_hi": "मौ-लि-क अ-धि-का-र",
        "definition_hi": "संविधान के भाग-3 में प्रदत्त वे बुनियादी अधिकार जिनकी रक्षा स्वयं सर्वोच्च न्यायालय करता है।",
        "definition_en": "Basic human freedoms guaranteed in Part III of the Constitution and directly enforceable by the Supreme Court."
      }
    ],
    "quick_check": {
      "q_hi": "गिरफ्तार किए गए किसी भी व्यक्ति को कितने घंटे के भीतर निकटतम मजिस्ट्रेट के सामने पेश करना अनिवार्य है?",
      "q_en": "Within how many hours must an arrested person be presented before the nearest magistrate?",
      "answer_hi": "गिरफ्तारी के **24 घंटे के भीतर** (यात्रा समय को छोड़कर)।",
      "answer_en": "Within **24 hours** of arrest (excluding travel time)."
    }
  },
  {
    "id": "sst9-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "संसदीय संस्थाओं और 6 मौलिक अधिकारों से जुड़ा यह प्रश्न बैंक न केवल कक्षा 9 की वार्षिक परीक्षा में, बल्कि आगे चलकर मैट्रिक और प्रतियोगी परीक्षाओं (BPSC/SSC) में भी काम आता है!",
    "analogy_en": "Mastering parliamentary organs and the 6 Fundamental Rights boosts both Class 9 annual scores and future Matric and competitive exams!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 10)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 10)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "भारतीय संविधान में वर्तमान में कुल कितने मौलिक अधिकार हैं?",
            "1M",
            "6 मौलिक अधिकार (संपत्ति का अधिकार 44वें संशोधन 1978 से हटाकर कानूनी बना)।"
          ],
          "cells_en": [
            "1",
            "How many Fundamental Rights exist in India’s Constitution today?",
            "1M",
            "6 Fundamental Rights (Right to Property became a legal right in 1978)."
          ]
        },
        {
          "cells_hi": [
            "2",
            "मंडल आयोग (1979) के अध्यक्ष कौन थे?",
            "1M",
            "बिंदेश्वरी प्रसाद मंडल (बी.पी. मंडल — मधेपुरा, बिहार)।"
          ],
          "cells_en": [
            "2",
            "Who chaired the Mandal Commission (1979)?",
            "1M",
            "Bindeshwari Prasad Mandal (B.P. Mandal — Bihar)."
          ]
        },
        {
          "cells_hi": [
            "3",
            "जनहित याचिका (PIL) क्या है? इसका लाभ बताएँ।",
            "2M",
            "जनहित हनन पर कोई भी नागरिक सीधे HC/SC में याचिका दे सकता है; सस्ता व सुलभ न्याय।"
          ],
          "cells_en": [
            "3",
            "What is PIL and what is its benefit?",
            "2M",
            "Any citizen can approach HC/SC for public interest; ensures accessible justice."
          ]
        },
        {
          "cells_hi": [
            "4",
            "समानता के अधिकार के मुख्य प्रावधान लिखें।",
            "2M",
            "अनुच्छेद 14–18: कानून के समक्ष समता, भेदभाव निषेध, अवसर समानता, अस्पृश्यता अंत।"
          ],
          "cells_en": [
            "4",
            "State main provisions of the Right to Equality.",
            "2M",
            "Art. 14–18: Rule of law, non-discrimination, equal opportunity, no untouchability."
          ]
        },
        {
          "cells_hi": [
            "5",
            "भारत में लोकसभा राज्यसभा से अधिक शक्तिशाली क्यों है? स्पष्ट करें।",
            "5M",
            "प्रत्यक्ष चुनाव, संयुक्त अधिवेशन में बहुमत, धन विधेयक पर एकाधिकार, अविश्वास प्रस्ताव।"
          ],
          "cells_en": [
            "5",
            "Explain why Lok Sabha is more powerful than Rajya Sabha.",
            "5M",
            "Direct election, Joint Session majority, Money Bill monopoly, No-Confidence control."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: सांस्कृतिक एवं शैक्षणिक अधिकार (अनुच्छेद 29–30) अल्पसंख्यकों के लिए ही क्यों विशेष रूप से दिए गए हैं?**\n- **उत्तर:** लोकतंत्र में बहुसंख्यक समुदाय की भाषा और संस्कृति को स्वाभाविक रूप से पर्याप्त संरक्षण मिलता है, किंतु अल्पसंख्यक समुदाय की भाषा, लिपि और संस्कृति के उपेक्षित होने का खतरा रहता है। इसलिए अनुच्छेद 29–30 उन्हें अपनी संस्कृति बचाने और अपने शिक्षण संस्थान चलाने की संवैधानिक गारंटी देता है।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- **6 मौलिक अधिकारों** के दीर्घ प्रश्न में सभी 6 अधिकारों के नाम, उनके अनुच्छेद (14–18, 19–22, 23–24, 25–28, 29–30, 32) और प्रत्येक का 1 सटीक उदाहरण लिखने से पूरे 5 में से 5 अंक पक्के मिलते हैं!",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: Why are Cultural and Educational Rights (Art. 29–30) specifically guaranteed to minorities?**\n- **Answer:** In a democracy, the majority’s language and culture enjoy natural protection, whereas minority languages, scripts, and heritage risk marginalization. Articles 29–30 guarantee minorities the right to conserve their culture and establish educational institutions.\n\n### Model 5-Mark Answer Strategy\n- For a 5-mark question on **Fundamental Rights**, list all 6 titles with their exact Article spans (14–18, 19–22, 23–24, 25–28, 29–30, 32) and one crisp example each!",
    "exam_tip_hi": "ध्यान दें: **संपत्ति का अधिकार (Right to Property)** मूल संविधान में 7वाँ मौलिक अधिकार था, जिसे **44वें संशोधन (1978)** से हटाकर अब केवल एक संवैधानिक कानूनी अधिकार (अनुच्छेद 300A) बना दिया गया है।",
    "exam_tip_en": "Watch this classic MCQ: **Right to Property** was removed from Fundamental Rights by the **44th Amendment (1978)** and is now a legal right (Art. 300A) — leaving exactly **6 Fundamental Rights**.",
    "glossary_terms": [
      {
        "term_hi": "धन विधेयक (Money Bill)",
        "term_en": "Money Bill",
        "pronunciation_hi": "ध-न वि-धे-य-क",
        "definition_hi": "कर लगाने, बजट या सरकारी व्यय से संबंधित विधेयक जो केवल लोकसभा में ही प्रस्तुत किया जा सकता है।",
        "definition_en": "Bill dealing with taxes, budget, or public spending that can be introduced only in the Lok Sabha."
      },
      {
        "term_hi": "महाभियोग (Impeachment)",
        "term_en": "Impeachment",
        "pronunciation_hi": "म-हा-भि-यो-ग",
        "definition_hi": "राष्ट्रपति या सर्वोच्च/उच्च न्यायालय के न्यायाधीश को कदाचार या संविधान उल्लंघन पर हटाने की कठोर संसदीय प्रक्रिया।",
        "definition_en": "Strict parliamentary removal process for the President or Supreme/High Court judges."
      }
    ],
    "quick_check": {
      "q_hi": "मूल संविधान में 7 मौलिक अधिकार थे; किस अधिकार को हटाकर अब 6 मौलिक अधिकार रखे गए हैं?",
      "q_en": "Which right was removed from the original 7 Fundamental Rights to leave 6 today?",
      "answer_hi": "**संपत्ति का अधिकार (Right to Property)** (44वाँ संविधान संशोधन, 1978)।",
      "answer_en": "**Right to Property** (via the 44th Constitutional Amendment, 1978)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1979 / 13 अगस्त 1990",
      "fact_hi": "बी.पी. मंडल (बिहार) की अध्यक्षता में मंडल आयोग -> 13 अगस्त 1990 को 27% SEBC आरक्षण आदेश -> 1992 इंदिरा साहनी वाद में वैध।",
      "fact_en": "B.P. Mandal (Bihar) Commission -> 13 Aug 1990 27% SEBC order -> upheld in 1992 Indira Sawhney case."
    },
    {
      "tag": "लोकसभा की 3 सर्वोच्चताएँ",
      "fact_hi": "संयुक्त अधिवेशन बहुमत · धन विधेयक (राज्यसभा अधिकतम 14 दिन) · मंत्रिपरिषद् पर अविश्वास प्रस्ताव।",
      "fact_en": "Joint session edge · Money Bill monopoly (14-day Rajya Sabha cap) · No-Confidence Motion."
    },
    {
      "tag": "राष्ट्रपति बनाम PM",
      "fact_hi": "राष्ट्रपति = राष्ट्र के औपचारिक प्रमुख व सर्वोच्च सेनापति; प्रधानमंत्री = सरकार के वास्तविक प्रमुख।",
      "fact_en": "President = Head of State & Supreme Commander; Prime Minister = Real Head of Government."
    },
    {
      "tag": "अनुच्छेद 17 / 24 / 32",
      "fact_hi": "अनु. 17: अस्पृश्यता अंत · अनु. 24: 14 वर्ष से कम बाल श्रम निषेध · अनु. 32: संवैधानिक उपचार (हृदय व आत्मा)।",
      "fact_en": "Art. 17: No Untouchability · Art. 24: No Child Labour < 14 · Art. 32: Heart & Soul."
    },
    {
      "tag": "अनुच्छेद 21A / 22",
      "fact_hi": "अनु. 21A: 6–14 वर्ष निःशुल्क शिक्षा · अनु. 22: गिरफ्तार व्यक्ति को 24 घंटे में मजिस्ट्रेट के समक्ष पेशी।",
      "fact_en": "Art. 21A: Free education (ages 6–14) · Art. 22: Magistrate production within 24 hours."
    },
    {
      "tag": "1993 (NHRC) / 1916 (पटना HC)",
      "fact_hi": "राष्ट्रीय मानवाधिकार आयोग 1993 में स्थापित; पटना उच्च न्यायालय 1916 में स्थापित।",
      "fact_en": "NHRC founded 1993; Patna High Court established 1916."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र राज्यसभा को \"उच्च सदन\" सुनकर उसे लोकसभा से अधिक शक्तिशाली मान लेते हैं।",
      "mistake_en": "Students assume Rajya Sabha is more powerful just because it is called the Upper House.",
      "fix_hi": "संविधान में **लोकसभा** अधिक शक्तिशाली है क्योंकि धन विधेयक, बजट और मंत्रिपरिषद् पर नियंत्रण केवल लोकसभा के पास है।",
      "fix_en": "Clarify that **Lok Sabha** holds decisive power over Money Bills, budgets, and the Council of Ministers."
    },
    {
      "mistake_hi": "वर्तमान में मौलिक अधिकारों की संख्या 7 लिख देना।",
      "mistake_en": "Writing 7 instead of 6 Fundamental Rights.",
      "fix_hi": "44वें संशोधन (1978) के बाद से भारतीय संविधान में **ठीक 6 मौलिक अधिकार** हैं (संपत्ति का अधिकार अब कानूनी अधिकार है)।",
      "fix_en": "Since the 44th Amendment (1978), there are exactly **6 Fundamental Rights**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "लोकसभा बनाम राज्यसभा एवं प्रधानमंत्री-राष्ट्रपति की शक्तियाँ",
      "topic_en": "Lok Sabha vs Rajya Sabha & PM/President Powers",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "6 मौलिक अधिकार (अनुच्छेद 14–32), अनुच्छेद 32 एवं PIL/न्यायिक समीक्षा",
      "topic_en": "6 Fundamental Rights (Art. 14–32), Art. 32 & PIL",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 8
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
  'bseb-9-sst-ch10',
  3,
  'छात्र मंडल आयोग के उदाहरण से विधायिका, कार्यपालिका और न्यायपालिका के आपसी संतुलन को समझ सकेंगे तथा भारतीय संविधान के 6 मौलिक अधिकारों और PIL/न्यायिक समीक्षा के व्यावहारिक उपयोग को पहचान सकेंगे।',
  'Students will trace institutional coordination via the Mandal Commission case and apply the 6 Fundamental Rights, Judicial Review, and PIL to real civic cases.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "मंडल आयोग (1990) केस स्टडी एवं संसद (लोकसभा बनाम राज्यसभा)",
    "phase_en": "Mandal Commission Case Study & Parliament (Lok Sabha vs Rajya Sabha)",
    "teacher_action_hi": "बिहार के बी.पी. मंडल से शुरुआत कर 13 अगस्त 1990 के कार्यालय ज्ञापन की यात्रा बोर्ड पर बनाएँ। लोकसभा के 3 विशेषाधिकार (धन विधेयक, संयुक्त अधिवेशन, अविश्वास प्रस्ताव) स्पष्ट करें।",
    "teacher_action_en": "Open with Bihar’s B.P. Mandal and map the 1990 Office Memorandum journey; contrast Lok Sabha’s 3 decisive powers over Rajya Sabha.",
    "student_check_hi": "त्वरित प्रश्न: \"धन विधेयक राज्यसभा में अधिकतम कितने दिन रुक सकता है?\" व \"अविश्वास प्रस्ताव किस सदन में आता है?\"",
    "student_check_en": "Quick check: Max days Rajya Sabha holds a Money Bill? Which house moves a No-Confidence Motion?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "राजनीतिक बनाम स्थायी कार्यपालिका तथा स्वतंत्र न्यायपालिका (पटना HC व SC)",
    "phase_en": "Political vs Permanent Executive & Independent Judiciary",
    "teacher_action_hi": "जिले के विधायक/मंत्री और DM (IAS) के उदाहरण से दोनों कार्यपालिकाओं का अंतर बताएँ। सर्वोच्च न्यायालय की न्यायिक समीक्षा और PIL की शक्तियाँ समझाएँ।",
    "teacher_action_en": "Compare a district minister with the District Magistrate (IAS); illustrate Supreme Court’s Judicial Review and PIL powers.",
    "student_check_hi": "पूछें: \"राष्ट्रपति और प्रधानमंत्री में वास्तविक शक्ति किसके पास है?\" और \"PIL कौन दायर कर सकता है?\"",
    "student_check_en": "Ask: Who holds real executive authority — PM or President? Who can file a PIL?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "6 मौलिक अधिकार (अनुच्छेद 14–32), अनुच्छेद 32 \"हृदय व आत्मा\" व NHRC",
    "phase_en": "Six Fundamental Rights (Art. 14–32), Article 32 & NHRC",
    "teacher_action_hi": "ब्लैकबोर्ड पर 6 मौलिक अधिकारों की तालिका लिखकर सस्वर अभ्यास कराएँ। अनुच्छेद 17 (अस्पृश्यता अंत), अनुच्छेद 24 (बाल श्रम निषेध) व अनुच्छेद 32 (डॉ. आंबेडकर कथन) पर विशेष जोर दें।",
    "teacher_action_en": "List all 6 Fundamental Rights with article ranges on the board; lead choral recall highlighting Art. 17, Art. 24, and Art. 32.",
    "student_check_hi": "3 वास्तविक घटनाएँ सुनाकर छात्रों से पूछें कि इनमें किस मौलिक अधिकार का उल्लंघन हुआ है।",
    "student_check_en": "Read 3 short everyday scenarios and have students identify which Fundamental Right is violated."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: संसदीय संस्थाएँ और 6 मौलिक अधिकार",
    "heading_en": "Blackboard Summary: Parliamentary Organs & 6 Fundamental Rights",
    "points_hi": [
      "संसद = राष्ट्रपति + लोकसभा (प्रत्यक्ष, धन विधेयक, अविश्वास प्रस्ताव) + राज्यसभा (स्थायी सदन)",
      "कार्यपालिका: प्रधानमंत्री व कैबिनेट (वास्तविक) | राष्ट्रपति (औपचारिक प्रमुख) | IAS/BPSC (स्थायी)",
      "न्यायपालिका: SC -> पटना HC (1916) -> जिला न्यायालय | न्यायिक समीक्षा + जनहित याचिका (PIL)",
      "6 अधिकार: समानता (14–18), स्वतंत्रता (19–22), शोषण विरुद्ध (23–24), धर्म (25–28), संस्कृति (29–30), उपचार (32)"
    ],
    "points_en": [
      "Parliament = President + Lok Sabha (Money Bill, No-Confidence) + Rajya Sabha (Permanent)",
      "Executive: PM & Cabinet (Real) | President (Head of State) | Civil Servants (Permanent)",
      "Judiciary: SC -> High Courts -> District Courts | Judicial Review + PIL",
      "6 Rights: Equality (14–18), Freedom (19–22), Exploitation (23–24), Religion (25–28), Culture (29–30), Remedies (32)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"मौलिक अधिकार रक्षक अदालत\" (Rights Detective)",
    "title_en": "Zero-Cost Activity: \"Fundamental Rights Detective\"",
    "materials_hi": "6 कार्ड (6 मौलिक अधिकारों के नाम) और चॉक",
    "materials_en": "6 paper cards naming the 6 Fundamental Rights and chalk",
    "steps_hi": "शिक्षक 6 दैनिक स्थितियाँ बोलें (जैसे 12 साल के बच्चे से चाय दुकान पर मजदूरी, किसी नागरिक को मंदिर/हैंडपंप से रोकना, बिना कारण 3 दिन थाने में बंद रखना)। छात्र सही मौलिक अधिकार कार्ड उठाकर अनुच्छेद बताएँ।",
    "steps_en": "Teacher reads 6 real-life violations (e.g., 12-year-old working in a workshop, denying public handpump access, 3-day detention without magistrate); students raise the matching Fundamental Right card and cite its Article."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारतीय संविधान के सभी 6 मौलिक अधिकार उनके अनुच्छेदों सहित सुंदर तालिका में कॉपी पर लिखकर याद करें।",
    "task_en": "Write and memorize a neat table of all 6 Fundamental Rights with their Article ranges."
  },
  {
    "level": "BOARD",
    "task_hi": "लोकसभा राज्यसभा से अधिक शक्तिशाली क्यों है? तीन स्पष्ट कारण उदाहरण सहित लिखें।",
    "task_en": "Explain with three clear reasons why the Lok Sabha is more powerful than the Rajya Sabha."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव या मोहल्ले की किसी एक जन-समस्या (जैसे खुले नाले या स्कूल में पेयजल) पर एक काल्पनिक \"जनहित याचिका (PIL)\" का 6-पंक्ति का प्रारूप लिखें।",
    "task_en": "Draft a 6-line sample Public Interest Litigation (PIL) note addressing a local civic issue such as safe school drinking water."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि राष्ट्रीय मानवाधिकार आयोग (NHRC) दोषियों को सीधे जेल की सजा सुना सकता है।",
    "misconception_en": "Students think NHRC can directly convict and jail offenders.",
    "correction_hi": "स्पष्ट करें कि NHRC स्वयं सजा नहीं दे सकता — वह स्वतंत्र जाँच कर न्यायालय में पैरवी या सरकार को कार्रवाई की अनुशंसा करता है।",
    "correction_en": "Clarify that NHRC cannot directly sentence offenders; it conducts independent inquiries and recommends action or approaches courts."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि स्वतंत्रता के अधिकार का अर्थ कुछ भी बोलना या हिंसा भड़काना है।",
    "misconception_en": "Students think Right to Freedom permits hate speech or inciting violence.",
    "correction_hi": "अभिव्यक्ति की स्वतंत्रता के साथ **युक्तियुक्त प्रतिबंध** जुड़े हैं — किसी के विरुद्ध हिंसा भड़काना, मानहानि या देश के विरुद्ध विद्रोह भड़काना अपराध है।",
    "correction_en": "Freedom carries reasonable constitutional limits — inciting violence, defamation, or rebellion is strictly unlawful."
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
    '10000032-0010-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch10', 'संसद व कार्यपालिका कुंजी', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'संसद के अंग, लोकसभा की विशेष शक्तियाँ और मंडल आयोग (1990) दोहराएँ।',
    'Recall the organs of Parliament, Lok Sabha’s special powers, and the Mandal Commission (1990).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "संसद के 3 अंग · धन विधेयक 14 दिन नियम · मंडल आयोग 27% आदेश (13 अगस्त 1990) — तुरंत दोहराएँ!",
  "front_en": "Recall the 3 parts of Parliament, the 14-day Money Bill rule, and the 13 Aug 1990 Mandal order!",
  "back_hi": "संसद = राष्ट्रपति + लोकसभा + राज्यसभा | धन विधेयक केवल लोकसभा में (राज्यसभा अधिकतम 14 दिन रोक सकती है) | मंत्रिपरिषद् केवल लोकसभा के प्रति उत्तरदायी | मंडल आयोग (अध्यक्ष बी.पी. मंडल, बिहार): SEBC को 27% आरक्षण (1992 इंदिरा साहनी वाद में वैध)।",
  "back_en": "Parliament = President + Lok Sabha + Rajya Sabha | Money Bill only in Lok Sabha (14-day Rajya Sabha cap) | Mandal Commission (B.P. Mandal, Bihar): 27% SEBC reservation upheld in 1992.",
  "pronunciation_hi": "लो-क-स-भा · रा-ज्य-स-भा · मं-ड-ल आ-यो-ग",
  "mnemonic_hi": "लोकसभा की 3 चाबी: 14 दिन धन विधेयक · संयुक्त बैठक बहुमत · अविश्वास प्रस्ताव!",
  "mnemonic_en": "3 Lok Sabha keys: 14-day Money Bill · Joint Session edge · No-Confidence Motion!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch10', '6 मौलिक अधिकार महा-कार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय संविधान के सभी 6 मौलिक अधिकार और उनके अनुच्छेद याद करें।',
    'Recall all 6 Fundamental Rights of India along with their exact Article spans.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भारतीय संविधान (भाग-3) के 6 मौलिक अधिकार अनुच्छेद 14 से 32 तक क्रम से बताएँ!",
  "front_en": "List all 6 Fundamental Rights in Part III from Article 14 to Article 32 in order!",
  "back_hi": "1. समानता (14–18; 17 अस्पृश्यता अंत) | 2. स्वतंत्रता (19–22; 21A शिक्षा) | 3. शोषण विरुद्ध (23–24; 24 बाल श्रम) | 4. धार्मिक स्वतंत्रता (25–28) | 5. सांस्कृतिक-शैक्षणिक (29–30) | 6. संवैधानिक उपचार (32 — हृदय व आत्मा)।",
  "back_en": "1. Equality (14–18; Art. 17 untouchability) | 2. Freedom (19–22; 21A education) | 3. Against Exploitation (23–24) | 4. Religion (25–28) | 5. Cultural/Edu (29–30) | 6. Constitutional Remedies (32).",
  "pronunciation_hi": "स-मा-न-ता · स्व-तं-त्र-ता · शो-ष-ण वि-रु-द्ध · धा-र्मि-क · सां-स्कृ-ति-क · सं-वै-धा-नि-क उ-प-चा-र",
  "mnemonic_hi": "सूत्र: स-स्व-शो-ध-सां-उ (14–18, 19–22, 23–24, 25–28, 29–30, 32)!",
  "mnemonic_en": "Code E-F-E-R-C-R: Equality, Freedom, Exploitation, Religion, Culture, Remedies!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch10', 'अनुच्छेद व अधिकार मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय संविधान के प्रमुख अनुच्छेदों (स्तंभ A) को उनके सही अधिकार (स्तंभ B) से मिलाएँ:',
    'Match the key Constitutional Articles (Column A) with their exact rights (Column B):',
    NULL, NULL,
    'अनुच्छेद 17 छुआछूत अंत, 21A शिक्षा, 24 बाल श्रम निषेध और 32 संवैधानिक उपचार से जुड़ा है।', 'Match Art. 17 untouchability, Art. 21A education, Art. 24 child labour, Art. 32 remedies.',
    'अनुच्छेद 17 (अस्पृश्यता अंत), अनुच्छेद 21A (6–14 वर्ष शिक्षा), अनुच्छेद 24 (बाल श्रम निषेध), अनुच्छेद 32 (संवैधानिक उपचार)।', 'Art. 17 -> Untouchability abolished; Art. 21A -> Education; Art. 24 -> Child labour ban; Art. 32 -> Remedies.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "अनुच्छेद और मौलिक अधिकार का सही मिलान करें",
  "instruction_en": "Match each Constitutional Article with its guaranteed right",
  "pairs": [
    {
      "id": "sst9-10-m1",
      "left_hi": "अनुच्छेद 17",
      "left_en": "Article 17",
      "right_hi": "अस्पृश्यता (छुआछूत) का अंत",
      "right_en": "Abolition of Untouchability"
    },
    {
      "id": "sst9-10-m2",
      "left_hi": "अनुच्छेद 21A",
      "left_en": "Article 21A",
      "right_hi": "6–14 वर्ष निःशुल्क व अनिवार्य शिक्षा",
      "right_en": "Free & Compulsory Education (6–14 yrs)"
    },
    {
      "id": "sst9-10-m3",
      "left_hi": "अनुच्छेद 24",
      "left_en": "Article 24",
      "right_hi": "14 वर्ष से कम बाल श्रम निषेध",
      "right_en": "Prohibition of Child Labour (<14 yrs)"
    },
    {
      "id": "sst9-10-m4",
      "left_hi": "अनुच्छेद 32",
      "left_en": "Article 32",
      "right_hi": "संवैधानिक उपचारों का अधिकार",
      "right_en": "Right to Constitutional Remedies"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch10', 'अनुच्छेद 32 व डॉ. आंबेडकर कथन', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'अनुच्छेद 32 पर डॉ. आंबेडकर का प्रसिद्ध कथन क्रमबद्ध करें:',
    'Assemble Dr. Ambedkar’s famous statement on Article 32:',
    NULL, NULL,
    '"डॉ. आंबेडकर ने" से शुरू कर "आत्मा कहा है" पर समाप्त करें।', 'Start with "डॉ. आंबेडकर ने" and end with "आत्मा कहा है".',
    'डॉ. आंबेडकर ने अनुच्छेद 32 को संविधान का हृदय और आत्मा कहा है।', 'Dr. Ambedkar called Article 32 the heart and soul of the Constitution.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अनुच्छेद 32 पर डॉ. आंबेडकर का कथन सजाएँ",
  "prompt_en": "Order Dr. Ambedkar’s statement about Article 32",
  "grammar_formula": "वक्ता + अनुच्छेद 32 को + संविधान का + हृदय और + आत्मा कहा है",
  "tokens": [
    "डॉ. आंबेडकर ने",
    "अनुच्छेद 32 को",
    "संविधान का",
    "हृदय और",
    "आत्मा कहा है"
  ],
  "distractors": [
    "अनुच्छेद 19 को",
    "केवल प्रस्तावना"
  ],
  "correct_sentence": "डॉ. आंबेडकर ने अनुच्छेद 32 को संविधान का हृदय और आत्मा कहा है",
  "pronunciation_hi": "डॉ. आं-बे-ड-क-र ने अ-नु-च्छे-द ब-त्ती-स को सं-वि-धा-न का हृ-द-य औ-र आ-त्मा क-हा है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch10', 'लोकसभा उत्तरदायित्व वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'संसदीय व्यवस्था में मंत्रिपरिषद् के सामूहिक उत्तरदायित्व का सटीक वाक्य सजाएँ:',
    'Assemble the core parliamentary rule on the Council of Ministers’ accountability:',
    NULL, NULL,
    '"भारत में मंत्रिपरिषद्" से शुरू कर "उत्तरदायी होती है" पर समाप्त करें।', 'Start with "भारत में मंत्रिपरिषद्" and finish with "उत्तरदायी होती है".',
    'भारत में मंत्रिपरिषद् सामूहिक रूप से लोकसभा के प्रति उत्तरदायी होती है।', 'In India, the Council of Ministers is collectively responsible to the Lok Sabha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मंत्रिपरिषद् के सामूहिक उत्तरदायित्व का वाक्य बनाएँ",
  "prompt_en": "Arrange the principle of collective responsibility of ministers",
  "grammar_formula": "भारत में मंत्रिपरिषद् + सामूहिक रूप से + लोकसभा के प्रति + उत्तरदायी होती है",
  "tokens": [
    "भारत में मंत्रिपरिषद्",
    "सामूहिक रूप से",
    "लोकसभा के",
    "प्रति",
    "उत्तरदायी होती है"
  ],
  "distractors": [
    "राज्यसभा के",
    "सर्वोच्च न्यायालय"
  ],
  "correct_sentence": "भारत में मंत्रिपरिषद् सामूहिक रूप से लोकसभा के प्रति उत्तरदायी होती है",
  "pronunciation_hi": "भा-र-त में मं-त्रि-प-रि-ष-द् सा-मू-हि-क रू-प से लो-क-स-भा के प्र-ति उ-त्त-र-दा-यी हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch10', 'मौलिक अधिकार व जनहित याचिका प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'बिहार के एक कस्बे में एक ईंट-भट्ठा मालिक 11 वर्ष के बच्चों से जबरन काम करवाता है और मजदूरी भी नहीं देता। एक जागरूक नागरिक संवैधानिक तरीके से तुरंत क्या कदम उठा सकता है?',
    'A brick-kiln owner in a Bihar town forces 11-year-old children to work without wages. What lawful constitutional remedy can a concerned citizen immediately take?',
    NULL, NULL,
    'यह अनुच्छेद 23–24 (शोषण के विरुद्ध अधिकार) का सीधा उल्लंघन है; जनहित याचिका (PIL) व अनुच्छेद 32/226 का प्रयोग करें।', 'This violates Articles 23–24 (Right Against Exploitation); use PIL and Article 32/226.',
    '14 वर्ष से कम बाल श्रम (अनुच्छेद 24) और बेगार (अनुच्छेद 23) मौलिक अधिकार का गंभीर उल्लंघन है। कोई भी नागरिक पटना उच्च न्यायालय (अनुच्छेद 226) या सर्वोच्च न्यायालय (अनुच्छेद 32) में जनहित याचिका (PIL) दायर कर सकता है और पुलिस/NHRC को सूचित कर सकता है।', 'Child labour under 14 (Art. 24) and forced unpaid work (Art. 23) violate Fundamental Rights; any citizen can file a PIL in Patna High Court (Art. 226) or Supreme Court (Art. 32) and alert authorities/NHRC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "संवैधानिक उपचार प्रयोगशाला: बाल श्रम व बेगार से मुक्ति",
  "scene_title_en": "Constitutional Remedies Lab: Ending Child Labour & Begar",
  "prompt_hi": "मौलिक अधिकारों की रक्षा के लिए सबसे सटीक संवैधानिक कदम चुनें:",
  "prompt_en": "Select the strongest constitutional action to rescue the children:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "चुप रहना क्योंकि केवल पीड़ित बच्चों के माता-पिता ही अदालत जा सकते हैं",
      "label_en": "Stay silent assuming only the children’s parents can approach a court"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "अगले आम चुनाव का 5 वर्ष इंतजार करना क्योंकि अदालत निजी व्यवसाय में दखल नहीं दे सकती",
      "label_en": "Wait 5 years for the next election assuming courts cannot intervene in private kilns"
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "अनुच्छेद 23–24 (शोषण के विरुद्ध अधिकार) के उल्लंघन पर उच्च/सर्वोच्च न्यायालय में जनहित याचिका (PIL) दायर करना तथा स्थानीय प्रशासन व NHRC को सूचित करना",
      "label_en": "File a Public Interest Litigation (PIL) in High/Supreme Court citing Articles 23–24 (Right Against Exploitation) and alert local authorities & NHRC"
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "यह मामला केवल राज्यसभा को भेजना क्योंकि राज्यसभा सीधे पुलिस कार्रवाई करती है",
      "label_en": "Send the case strictly to Rajya Sabha assuming it conducts police raids"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch10', 'मंडल आयोग आरक्षण प्रतिशत', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '13 अगस्त 1990 के भारत सरकार के कार्यालय ज्ञापन द्वारा सामाजिक एवं शैक्षणिक रूप से पिछड़े वर्गों (SEBC) को सरकारी नौकरियों में कितना प्रतिशत आरक्षण दिया गया?',
    'What percentage of central civil jobs was reserved for SEBC via the 13 August 1990 Office Memorandum?',
    $json$[{"key":"A","text_hi":"27 प्रतिशत","text_en":"27 percent"},{"key":"B","text_hi":"15 प्रतिशत","text_en":"15 percent"},{"key":"C","text_hi":"33 प्रतिशत","text_en":"33 percent"},{"key":"D","text_hi":"50 प्रतिशत","text_en":"50 percent"}]$json$::jsonb, 'A',
    'बी.पी. मंडल आयोग की मुख्य सिफारिश जो 1992 में सर्वोच्च न्यायालय द्वारा वैध ठहराई गई।', 'Core B.P. Mandal Commission quota upheld by the Supreme Court in 1992.',
    '13 अगस्त 1990 के आदेश द्वारा SEBC वर्ग को केंद्र सरकार की नौकरियों में 27% आरक्षण दिया गया।', 'The 13 August 1990 Office Memorandum granted 27% reservation to SEBC.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch10', 'धन विधेयक व राज्यसभा सीमा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'लोकसभा द्वारा पारित किसी "धन विधेयक (Money Bill)" को राज्यसभा अधिकतम कितने दिनों तक रोक सकती है?',
    'For how many maximum days can the Rajya Sabha hold a Money Bill passed by the Lok Sabha?',
    $json$[{"key":"A","text_hi":"7 दिन","text_en":"7 days"},{"key":"B","text_hi":"14 दिन","text_en":"14 days"},{"key":"C","text_hi":"30 दिन","text_en":"30 days"},{"key":"D","text_hi":"6 महीने","text_en":"6 months"}]$json$::jsonb, 'B',
    'ठीक दो सप्ताह की संवैधानिक समय-सीमा।', 'Exactly two weeks under the Indian Constitution.',
    'राज्यसभा किसी धन विधेयक को रद्द नहीं कर सकती और अधिकतम 14 दिनों तक ही रोक सकती है।', 'Rajya Sabha can delay a Money Bill for a maximum of 14 days.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch10', 'अस्पृश्यता का अंत (अनुच्छेद 17)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारतीय संविधान का कौन-सा अनुच्छेद अस्पृश्यता (छुआछूत) को पूर्णतः समाप्त कर उसे दंडनीय अपराध घोषित करता है?',
    'Which Article of the Indian Constitution abolishes Untouchability and makes its practice punishable?',
    $json$[{"key":"A","text_hi":"अनुच्छेद 14","text_en":"Article 14"},{"key":"B","text_hi":"अनुच्छेद 19","text_en":"Article 19"},{"key":"C","text_hi":"अनुच्छेद 17","text_en":"Article 17"},{"key":"D","text_hi":"अनुच्छेद 25","text_en":"Article 25"}]$json$::jsonb, 'C',
    'यह समानता के अधिकार (अनुच्छेद 14–18) के अंतर्गत आता है।', 'Falls within Right to Equality (Articles 14–18).',
    'अनुच्छेद 17 के तहत अस्पृश्यता का किसी भी रूप में आचरण पूर्णतः निषिद्ध व दंडनीय अपराध है।', 'Article 17 strictly abolishes Untouchability in any form.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch10', 'स्थायी कार्यपालिका पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन भारत की "स्थायी कार्यपालिका (Permanent Executive)" का हिस्सा है?',
    'Which of the following belongs to India’s "Permanent Executive"?',
    $json$[{"key":"A","text_hi":"भारत के प्रधानमंत्री","text_en":"Prime Minister of India"},{"key":"B","text_hi":"केंद्रीय वित्त मंत्री","text_en":"Union Finance Minister"},{"key":"C","text_hi":"बिहार के मुख्यमंत्री","text_en":"Chief Minister of Bihar"},{"key":"D","text_hi":"जिलाधिकारी (IAS / सिविल सेवक)","text_en":"District Magistrate (IAS / Civil Servant)"}]$json$::jsonb, 'D',
    'सरकार बदलने के बाद भी सेवानिवृत्ति तक पद पर बने रहने वाले अधिकारी।', 'Merit-appointed civil servants who continue even when governments change.',
    'जिलाधिकारी (IAS) व अन्य लोक सेवक स्थायी कार्यपालिका के अंग हैं, जबकि प्रधानमंत्री व मंत्री राजनीतिक कार्यपालिका हैं।', 'Civil servants like IAS District Magistrates form the Permanent Executive.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch10', 'राष्ट्रीय मानवाधिकार आयोग (1993)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत में राष्ट्रीय मानवाधिकार आयोग (NHRC) की स्थापना किस वर्ष की गई थी?',
    'In which year was the National Human Rights Commission (NHRC) established in India?',
    $json$[{"key":"A","text_hi":"1993","text_en":"1993"},{"key":"B","text_hi":"1950","text_en":"1950"},{"key":"C","text_hi":"1978","text_en":"1978"},{"key":"D","text_hi":"2005","text_en":"2005"}]$json$::jsonb, 'A',
    'यह संसद के कानून द्वारा 1990 के दशक के आरंभ में बना स्वतंत्र आयोग है।', 'Statutory commission set up in the early 1990s.',
    'राष्ट्रीय मानवाधिकार आयोग (NHRC) की स्थापना 1993 में की गई थी।', 'The NHRC was established by law in 1993.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch10', 'बाल श्रम निषेध आयु (अनुच्छेद 24)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'संविधान के अनुच्छेद 24 (शोषण के विरुद्ध अधिकार) के तहत किस आयु से कम के बच्चों को कारखानों, खदानों या जोखिमपूर्ण कार्यों में लगाना गैर-कानूनी है?',
    'Under Article 24 (Right Against Exploitation), employing children below what age in factories, mines, or hazardous work is illegal?',
    $json$[{"key":"A","text_hi":"10 वर्ष से कम","text_en":"Below 10 years"},{"key":"B","text_hi":"14 वर्ष से कम","text_en":"Below 14 years"},{"key":"C","text_hi":"18 वर्ष से कम","text_en":"Below 18 years"},{"key":"D","text_hi":"21 वर्ष से कम","text_en":"Below 21 years"}]$json$::jsonb, 'B',
    'यही आयु सीमा अनुच्छेद 21A के तहत निःशुल्क प्रारंभिक शिक्षा की ऊपरी सीमा भी है।', 'Matches the upper age threshold of compulsory elementary education under Article 21A.',
    'अनुच्छेद 24 के अनुसार 14 वर्ष से कम आयु के किसी भी बच्चे से कारखाने, खदान या जोखिमपूर्ण काम कराना अपराध है।', 'Article 24 prohibits employing any child under 14 years in factories, mines, or hazardous work.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch10', 'न्यायिक समीक्षा की शक्ति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि संसद कोई ऐसा कानून पारित करे जो भारतीय संविधान के मूल ढाँचे के विरुद्ध हो, तो सर्वोच्च न्यायालय किस शक्ति के तहत उसे अमान्य घोषित कर सकता है?',
    'Under which constitutional power can the Supreme Court declare a parliamentary law invalid if it violates the Basic Structure of the Constitution?',
    $json$[{"key":"A","text_hi":"अविश्वास प्रस्ताव","text_en":"No-Confidence Motion"},{"key":"B","text_hi":"वीटो शक्ति","text_en":"Veto Power"},{"key":"C","text_hi":"न्यायिक समीक्षा (Judicial Review)","text_en":"Judicial Review"},{"key":"D","text_hi":"आदर्श आचार संहिता","text_en":"Model Code of Conduct"}]$json$::jsonb, 'C',
    'न्यायालय द्वारा किसी कानून की संवैधानिक वैधता की जाँच।', 'Judicial authority to test and strike down unconstitutional laws.',
    'न्यायिक समीक्षा (Judicial Review) के तहत सर्वोच्च और उच्च न्यायालय असंवैधानिक कानूनों को रद्द कर सकते हैं।', 'Judicial Review empowers the Supreme Court and High Courts to invalidate unconstitutional laws.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch10', 'गिरफ्तार व्यक्ति के अधिकार (अनु. 22)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'संविधान के अनुच्छेद 22 के अनुसार पुलिस द्वारा गिरफ्तार किए गए किसी व्यक्ति को अधिकतम कितने समय के भीतर निकटतम मजिस्ट्रेट के सामने पेश करना अनिवार्य है?',
    'Under Article 22, within what maximum time must a person arrested by police be produced before the nearest magistrate?',
    $json$[{"key":"A","text_hi":"7 दिन के भीतर","text_en":"Within 7 days"},{"key":"B","text_hi":"72 घंटे के भीतर","text_en":"Within 72 hours"},{"key":"C","text_hi":"48 घंटे के भीतर","text_en":"Within 48 hours"},{"key":"D","text_hi":"24 घंटे के भीतर (यात्रा समय छोड़कर)","text_en":"Within 24 hours (excluding journey time)"}]$json$::jsonb, 'D',
    'ठीक एक दिन (24 घंटे) की संवैधानिक सुरक्षा।', 'Strictly one day (24 hours) excluding travel time.',
    'अनुच्छेद 22 के अनुसार गिरफ्तार व्यक्ति को 24 घंटे के भीतर मजिस्ट्रेट के समक्ष पेश करना अनिवार्य है।', 'Article 22 mandates producing any arrested person before a magistrate within 24 hours.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch10', 'Exam Pool: राष्ट्रपति चुनाव मंडल', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत के राष्ट्रपति का चुनाव किसके द्वारा किया जाता है?',
    'Who elects the President of India?',
    $json$[{"key":"A","text_hi":"संसद के निर्वाचित सदस्यों (MPs) और राज्यों की विधानसभाओं के निर्वाचित सदस्यों (MLAs) द्वारा","text_en":"Elected Members of Parliament (MPs) and Elected Members of State Legislative Assemblies (MLAs)"},{"key":"B","text_hi":"देश के सभी वयस्क मतदाताओं द्वारा प्रत्यक्ष रूप से","text_en":"Directly by all adult voters of India"},{"key":"C","text_hi":"केवल लोकसभा के सदस्यों द्वारा","text_en":"Only by Lok Sabha members"},{"key":"D","text_hi":"सर्वोच्च न्यायालय के न्यायाधीशों द्वारा","text_en":"By Supreme Court judges"}]$json$::jsonb, 'A',
    'अप्रत्यक्ष निर्वाचन मंडल जिसमें केंद्र और राज्यों के चुने हुए जनप्रतिनिधि वोट देते हैं।', 'Indirect electoral college comprising elected representatives from both Parliament and State Assemblies.',
    'भारत के राष्ट्रपति का चुनाव संसद के निर्वाचित सांसदों और राज्यों के निर्वाचित विधायकों द्वारा अप्रत्यक्ष रूप से होता है।', 'The President is elected indirectly by elected MPs and elected MLAs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch10', 'Exam Pool: संवैधानिक उपचार अनुच्छेद', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'मौलिक अधिकारों के उल्लंघन पर सीधे सर्वोच्च न्यायालय जाने की शक्ति संविधान के किस अनुच्छेद से मिलती है?',
    'Which Article empowers a citizen to approach the Supreme Court directly if Fundamental Rights are violated?',
    $json$[{"key":"A","text_hi":"अनुच्छेद 14","text_en":"Article 14"},{"key":"B","text_hi":"अनुच्छेद 32","text_en":"Article 32"},{"key":"C","text_hi":"अनुच्छेद 19","text_en":"Article 19"},{"key":"D","text_hi":"अनुच्छेद 324","text_en":"Article 324"}]$json$::jsonb, 'B',
    'इसे डॉ. आंबेडकर ने "संविधान का हृदय और आत्मा" कहा है।', 'Called the "Heart and Soul of the Constitution" by Dr. Ambedkar.',
    'अनुच्छेद 32 (संवैधानिक उपचारों का अधिकार) नागरिकों को सीधे सर्वोच्च न्यायालय में रिट दायर करने का अधिकार देता है।', 'Article 32 guarantees direct access to the Supreme Court to enforce Fundamental Rights.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch10', 'Exam Pool: संपत्ति का अधिकार संशोधन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन वर्तमान में भारत का मौलिक अधिकार (Fundamental Right) नहीं है?',
    'Which of the following is currently NOT a Fundamental Right in India?',
    $json$[{"key":"A","text_hi":"समानता का अधिकार","text_en":"Right to Equality"},{"key":"B","text_hi":"शोषण के विरुद्ध अधिकार","text_en":"Right Against Exploitation"},{"key":"C","text_hi":"संपत्ति का अधिकार","text_en":"Right to Property"},{"key":"D","text_hi":"सांस्कृतिक एवं शैक्षणिक अधिकार","text_en":"Cultural and Educational Rights"}]$json$::jsonb, 'C',
    '44वें संविधान संशोधन (1978) द्वारा इसे मौलिक अधिकार की सूची से हटाया गया था।', 'Removed from Part III by the 44th Constitutional Amendment in 1978.',
    'संपत्ति का अधिकार अब मौलिक अधिकार नहीं, बल्कि अनुच्छेद 300A के तहत कानूनी अधिकार है।', 'Right to Property is no longer a Fundamental Right; it is a legal right under Article 300A.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch10', 'Exam Pool: इंदिरा साहनी वाद (1992)', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '1992 के ऐतिहासिक "इंदिरा साहनी एवं अन्य बनाम भारत संघ" मामले में सर्वोच्च न्यायालय ने मंडल आयोग के 27% आरक्षण आदेश पर क्या फैसला सुनाया?',
    'What did the Supreme Court rule in the 1992 "Indira Sawhney vs Union of India" case regarding the 27% Mandal order?',
    $json$[{"key":"A","text_hi":"पूरे आरक्षण आदेश को असंवैधानिक घोषित कर रद्द कर दिया","text_en":"Struck down the entire order as unconstitutional"},{"key":"B","text_hi":"आरक्षण को बढ़ाकर 75% करने का आदेश दिया","text_en":"Raised reservation to 75%"},{"key":"C","text_hi":"मामला संयुक्त राष्ट्र को सौंप दिया","text_en":"Referred the matter to the UN"},{"key":"D","text_hi":"आदेश को वैध ठहराया, किंतु पिछड़े वर्गों के संपन्न तबके (क्रीमी लेयर) को आरक्षण से बाहर रखने का निर्देश दिया","text_en":"Upheld the 27% order as valid while directing exclusion of the well-off \"Creamy Layer\""}]$json$::jsonb, 'D',
    '11 न्यायाधीशों की पीठ ने सामाजिक न्याय और योग्यता के बीच संतुलन बनाया।', 'The 11-judge bench balanced social justice with exclusion of affluent sections.',
    'सर्वोच्च न्यायालय ने 1992 में 27% SEBC आरक्षण को वैध माना और "क्रीमी लेयर" (संपन्न वर्ग) को लाभ से बाहर रखने को कहा।', 'The Supreme Court upheld the 27% SEBC quota in 1992 with the Creamy Layer exclusion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch10', 'लघु उत्तरीय: राजनीतिक बनाम स्थायी कार्यपालिका (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'राजनीतिक कार्यपालिका और स्थायी कार्यपालिका में दो प्रमुख अंतर स्पष्ट करें।',
    'State two key differences between the Political Executive and the Permanent Executive.',
    NULL, NULL,
    'चयन प्रक्रिया/कार्यकाल और अंतिम नीति-निर्माण उत्तरदायित्व के आधार पर अंतर लिखें।', 'Contrast selection/tenure and final policy authority/accountability.',
    NULL, NULL,
    '1. **चयन एवं कार्यकाल:** **राजनीतिक कार्यपालिका** (प्रधानमंत्री व मंत्री) जनता द्वारा निश्चित अवधि (5 वर्ष) के लिए चुनी जाती है और सरकार बदलने पर बदल जाती है, जबकि **स्थायी कार्यपालिका** (IAS/सिविल सेवक) प्रतियोगी परीक्षा द्वारा दीर्घकालिक रूप से नियुक्त होते हैं और सरकार बदलने पर भी पद पर बने रहते हैं।
2. **अंतिम शक्ति:** राजनीतिक कार्यपालिका अंतिम नीतिगत निर्णय लेती है क्योंकि वह जनता के प्रति उत्तरदायी है, जबकि स्थायी कार्यपालिका विशेषज्ञ सलाह देती है और उन निर्णयों को लागू करती है।', '1. **Selection & Tenure:** The **Political Executive** (PM and ministers) is elected by citizens for a fixed term and changes with governments, whereas the **Permanent Executive** (IAS/civil servants) is appointed on merit for a long career regardless of political changes.
2. **Final Decision Authority:** Elected ministers hold final policy authority because they answer directly to voters, while civil servants advise and implement policies.',
    $json$[{"cue_hi":"1. चयन/कार्यकाल: चुनाव (5 वर्ष) बनाम UPSC/BPSC (सेवानिवृत्ति तक)","cue_en":"1. Elected (5 yrs) vs Merit-appointed (until retirement)"},{"cue_hi":"2. भूमिका: अंतिम निर्णय (जनता के प्रति जवाबदेह) बनाम सलाह व क्रियान्वयन","cue_en":"2. Final policy authority vs technical advice & execution"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"चयन प्रक्रिया व कार्यकाल का सटीक अंतर (उदाहरण सहित)","criterion_en":"Accurate contrast of selection method and tenure with examples"},{"step_no":2,"marks":1,"criterion_hi":"अंतिम निर्णय अधिकार व लोकतांत्रिक उत्तरदायित्व का स्पष्ट अंतर","criterion_en":"Clear contrast of decision-making power and accountability"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0010-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch10', 'दीर्घ उत्तरीय: 6 मौलिक अधिकार एवं अनुच्छेद 32 का महत्व (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'भारतीय संविधान द्वारा नागरिकों को प्रदान किए गए छह मौलिक अधिकारों का संक्षिप्त वर्णन करें तथा स्पष्ट करें कि डॉ. आंबेडकर ने अनुच्छेद 32 को "संविधान का हृदय और आत्मा" क्यों कहा?',
    'Briefly describe the six Fundamental Rights granted by the Indian Constitution and explain why Dr. Ambedkar called Article 32 the "Heart and Soul of the Constitution".',
    NULL, NULL,
    'भाग-3 के सभी 6 अधिकार (अनु. 14–32) बिंदुवार लिखें और अंत में अनुच्छेद 32 (रिट/सीधे SC पहुँच) का महत्व स्पष्ट करें।', 'List all 6 rights in Part III (Art. 14–32) and explain Article 32’s direct enforcement role.',
    NULL, NULL,
    'भारतीय संविधान के **भाग-3 (अनुच्छेद 14 से 32)** में प्रत्येक नागरिक को निम्नलिखित **छह मौलिक अधिकार** प्रदान किए गए हैं:

1. **समानता का अधिकार (अनु. 14–18):** कानून के समक्ष समता, धर्म-जाति-लिंग-जन्मस्थान के आधार पर भेदभाव का निषेध तथा अनुच्छेद 17 द्वारा अस्पृश्यता का पूर्ण अंत।
2. **स्वतंत्रता का अधिकार (अनु. 19–22):** विचार-अभिव्यक्ति, शांतिपूर्ण सभा, संगठन, देश में भ्रमण-निवास-व्यवसाय की स्वतंत्रता तथा जीवन, दैहिक स्वतंत्रता (अनु. 21) व 6–14 वर्ष शिक्षा (अनु. 21A)।
3. **शोषण के विरुद्ध अधिकार (अनु. 23–24):** मानव तस्करी व बेगार पर रोक तथा 14 वर्ष से कम बच्चों के जोखिमपूर्ण बाल श्रम पर पूर्ण प्रतिबंध।
4. **धार्मिक स्वतंत्रता का अधिकार (अनु. 25–28):** किसी भी धर्म को मानने, आचरण करने और शांतिपूर्ण प्रचार करने की पूर्ण स्वतंत्रता।
5. **सांस्कृतिक एवं शैक्षणिक अधिकार (अनु. 29–30):** अल्पसंख्यकों को अपनी भाषा, लिपि व संस्कृति की रक्षा और अपने शिक्षण संस्थान चलाने का अधिकार।
6. **संवैधानिक उपचारों का अधिकार (अनु. 32):** किसी भी मौलिक अधिकार के हनन पर नागरिक सीधे **सर्वोच्च न्यायालय** (या अनुच्छेद 226 के तहत उच्च न्यायालय) की शरण ले सकता है।

**अनुच्छेद 32 — "हृदय और आत्मा":** डॉ. भीमराव आंबेडकर ने इसे संविधान का हृदय और आत्मा कहा क्योंकि यही अधिकार बाकी पाँचों मौलिक अधिकारों को वास्तविक कानूनी सुरक्षा (**रिट**) और गारंटी प्रदान करता है।', 'Part III (**Articles 14–32**) of the Indian Constitution guarantees **six Fundamental Rights** to every citizen:

1. **Right to Equality (Art. 14–18):** Equality before law, ban on discrimination by religion, caste, sex, or birthplace, and abolition of Untouchability (Art. 17).
2. **Right to Freedom (Art. 19–22):** Six civic freedoms (speech, peaceful assembly, association, movement, residence, profession), Life & Liberty (Art. 21), and Education (Art. 21A).
3. **Right Against Exploitation (Art. 23–24):** Prohibits human trafficking, Begar/forced labour, and child labour below age 14 in hazardous work.
4. **Right to Freedom of Religion (Art. 25–28):** Freedom of conscience to profess, practice, and propagate any religion peacefully.
5. **Cultural & Educational Rights (Art. 29–30):** Enables minorities to conserve their language, script, and culture and establish educational institutions.
6. **Right to Constitutional Remedies (Art. 32):** Empowers citizens to directly move the **Supreme Court** (or High Court under Art. 226) for enforcement.

**Why "Heart and Soul":** Dr. B.R. Ambedkar called Article 32 the heart and soul of the Constitution because without judicial enforcement via **Writs**, all other rights would remain hollow promises.',
    $json$[{"cue_hi":"1–3: समानता (14–18), स्वतंत्रता (19–22), शोषण विरुद्ध (23–24)","cue_en":"1–3: Equality (14–18), Freedom (19–22), Exploitation (23–24)"},{"cue_hi":"4–5: धार्मिक स्वतंत्रता (25–28), सांस्कृतिक-शैक्षणिक (29–30)","cue_en":"4–5: Religion (25–28), Cultural & Educational (29–30)"},{"cue_hi":"6. संवैधानिक उपचार (अनु. 32): सीधे SC व रिट सुरक्षा","cue_en":"6. Constitutional Remedies (Art. 32): Direct SC & Writs"},{"cue_hi":"डॉ. आंबेडकर: अनुच्छेद 32 अन्य पाँच अधिकारों का जीवंत कवच है","cue_en":"Dr. Ambedkar: Art. 32 makes the other five rights real"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"प्रथम तीन मौलिक अधिकार (अनु. 14–24) का सटीक वर्णन","criterion_en":"Accurate description of first three rights (Art. 14–24)"},{"step_no":2,"marks":1.5,"criterion_hi":"शेष तीन मौलिक अधिकार (अनु. 25–32) का सटीक वर्णन","criterion_en":"Accurate description of remaining three rights (Art. 25–32)"},{"step_no":3,"marks":1,"criterion_hi":"अनुच्छेद 32 को \"हृदय और आत्मा\" कहे जाने का तर्क (रिट व न्यायिक गारंटी)","criterion_en":"Explains why Dr. Ambedkar called Art. 32 Heart & Soul"},{"step_no":4,"marks":1,"criterion_hi":"स्वच्छ अनुच्छेद उद्धरण एवं संतुलित निष्कर्ष","criterion_en":"Clean article citations and cohesive conclusion"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-9-SST-CH11 — Story of a Bihar Village (Fatehpur/Palampur) & People as Resource
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: बिहार का गाँव (उत्पादन) और मानव संसाधन",
  "title_en": "30-Second Mindmap: Story of a Bihar Village & Human Resource",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-11-root",
    "label_hi": "ग्रामीण उत्पादन व मानव संसाधन",
    "label_en": "Village Production & Human Capital",
    "subtitle_hi": "4 उत्पादन साधन + शिक्षा-स्वास्थ्य = परिसंपत्ति",
    "subtitle_en": "4 Factors of Production + Education & Health"
  },
  "branches": [
    {
      "id": "sst9-11-b1",
      "label_hi": "1. उत्पादन के 4 अनिवार्य साधन",
      "label_en": "1. Four Factors of Production",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-11-b1a",
          "label_hi": "1. भूमि (स्थिर) · 2. श्रम (शारीरिक/मानसिक) · 3. भौतिक पूँजी (स्थायी + कार्यशील)",
          "label_en": "1. Land (Fixed) · 2. Labour · 3. Physical Capital (Fixed + Working)"
        },
        {
          "id": "sst9-11-b1b",
          "label_hi": "4. मानव पूँजी / उद्यमशीलता — अन्य तीनों साधनों को जोड़कर उत्पादन संभव बनाती है",
          "label_en": "4. Human Capital / Enterprise — combines land, labour & physical capital"
        }
      ]
    },
    {
      "id": "sst9-11-b2",
      "label_hi": "2. ग्रामीण कृषि व गैर-कृषि कार्य",
      "label_en": "2. Farm & Non-Farm Activities",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-11-b2a",
          "label_hi": "बहुविध फसल प्रणाली (खरीफ-रबी-जायद) + आधुनिक खेती (HYV बीज, नलकूप, उर्वरक)",
          "label_en": "Multiple cropping (Kharif-Rabi-Zaid) + Modern farming (HYV seeds, tubewells)"
        },
        {
          "id": "sst9-11-b2b",
          "label_hi": "गैर-कृषि क्रियाएँ (बिहार गाँव): डेयरी (सुधा दूध), लघु उद्योग (मखाना/गुड़), दुकानदारी व परिवहन",
          "label_en": "Non-farm jobs: Dairy (Sudha milk), small manufacturing, shopkeeping & transport"
        }
      ]
    },
    {
      "id": "sst9-11-b3",
      "label_hi": "3. मानव संसाधन (बोझ नहीं, पूँजी)",
      "label_en": "3. People as Asset (Human Capital)",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-11-b3a",
          "label_hi": "शिक्षा, प्रशिक्षण व स्वास्थ्य निवेश -> जनसंख्या दायित्व से परिसंपत्ति बनती है (जापान उदाहरण)",
          "label_en": "Education, training & health turn population from liability into asset (Japan example)"
        },
        {
          "id": "sst9-11-b3b",
          "label_hi": "3 आर्थिक क्षेत्रक: प्राथमिक (कृषि-मत्स्य), द्वितीयक (उद्योग-निर्माण), तृतीयक (शिक्षा-बैंक-परिवहन)",
          "label_en": "3 Sectors: Primary (farming), Secondary (manufacturing), Tertiary (services)"
        }
      ]
    },
    {
      "id": "sst9-11-b4",
      "label_hi": "4. बिहार में बेरोज़गारी के रूप",
      "label_en": "4. Types of Unemployment in Bihar",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-11-b4a",
          "label_hi": "प्रच्छन्न (छिपी) बेरोज़गारी: 5 के काम में 8 लोग लगे हों (अतिरिक्त 3 की सीमांत उत्पादकता शून्य)",
          "label_en": "Disguised unemployment: 8 people doing 5 people’s farm work (zero extra output)"
        },
        {
          "id": "sst9-11-b4b",
          "label_hi": "मौसमी बेरोज़गारी (बुआई-कटाई के बीच खाली समय) + शहरी शिक्षित बेरोज़गारी",
          "label_en": "Seasonal unemployment (off-season farm gap) + Urban educated unemployment"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-11-sec1",
    "order": 1,
    "heading_hi": "1. बिहार के एक गाँव (फतेहपुर/पालमपुर) की कहानी और उत्पादन के 4 साधन",
    "heading_en": "1. Story of a Bihar Village (Fatehpur/Palampur) & Four Factors of Production",
    "analogy_hi": "बिहार के पटना के पास बसे गाँव फतेहपुर (या काल्पनिक पालमपुर) की कल्पना कीजिए — सुबह किसान खेत में धान-गेहूँ की देखभाल कर रहे हैं, कोई महिला सुधा डेयरी में दूध दे रही है, कोई गुड़-मखाना तैयार कर रहा है और कोई टेम्पो से शहर सामान ले जा रहा है। इन हर वस्तु को बनाने के लिए अर्थशास्त्र के **4 अनिवार्य साधन** लगते हैं!",
    "analogy_en": "Picture a lively Bihar village like Fatehpur near Patna (or Palampur) — farmers tending paddy, women delivering milk to Sudha dairy, artisans processing makhana, and autos ferrying produce. Every output requires **4 essential Factors of Production**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उत्पादन के चार अनिवार्य साधन (Factors of Production)",
      "title_en": "The Four Essential Factors of Production",
      "caption_hi": "भौतिक पूँजी के दो रूप: स्थायी पूँजी (ट्रैक्टर/भवन) एवं कार्यशील पूँजी (बीज/नकद धन)",
      "caption_en": "Physical Capital splits into Fixed Capital (machines/buildings) & Working Capital (raw materials/cash)",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 175,
          "y": 10,
          "width": 290,
          "height": 36,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 33,
          "text_hi": "उत्पादन के 4 प्रमुख साधन (Factors of Production)",
          "text_en": "4 Essential Factors of Production",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 220,
          "y1": 46,
          "x2": 155,
          "y2": 74,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 420,
          "y1": 46,
          "x2": 485,
          "y2": 74,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 76,
          "width": 292,
          "height": 80,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 98,
          "text_hi": "1. भूमि (Land) — प्राकृतिक व स्थिर साधन",
          "text_en": "1. Land — Natural & Fixed Factor",
          "fill": "#065F46",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 120,
          "text_hi": "जमीन, जल, वन व खनिज; इसका क्षेत्रफल बढ़ाया नहीं जा सकता",
          "text_en": "Soil, water, forests & minerals; total area is fixed",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 140,
          "text_hi": "प्रतिफल: लगान (Rent)",
          "text_en": "Reward: Rent",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 76,
          "width": 292,
          "height": 80,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 98,
          "text_hi": "2. श्रम (Labour) — मानवीय प्रयास",
          "text_en": "2. Labour — Human Effort",
          "fill": "#1E3A8A",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 120,
          "text_hi": "अकुशल शारीरिक श्रम (खेत मजदूर) + कुशल शिक्षित श्रम",
          "text_en": "Unskilled manual labour + skilled educated workers",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 140,
          "text_hi": "प्रतिफल: मजदूरी (Wages)",
          "text_en": "Reward: Wages",
          "fill": "#1D4ED8",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 172,
          "width": 292,
          "height": 82,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 194,
          "text_hi": "3. भौतिक पूँजी (Physical Capital)",
          "text_en": "3. Physical Capital",
          "fill": "#92400E",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 214,
          "text_hi": "स्थायी पूँजी: ट्रैक्टर, पम्पसेट, औजार, भवन (वर्षों चलें)",
          "text_en": "Fixed Capital: Tractor, tubewell, tools, buildings",
          "fill": "#1E293B",
          "fontSize": 9.8,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 234,
          "text_hi": "कार्यशील पूँजी: कच्चा माल (बीज-खाद-मिट्टी) व नकद पैसा",
          "text_en": "Working Capital: Raw materials (seeds/clay) & cash in hand",
          "fill": "#B45309",
          "fontSize": 9.8,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 172,
          "width": 292,
          "height": 82,
          "rx": 8,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 194,
          "text_hi": "4. मानव पूँजी / उद्यम (Human Capital)",
          "text_en": "4. Human Capital / Enterprise",
          "fill": "#5B21B6",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 214,
          "text_hi": "ज्ञान, कौशल व जोखिम उठाकर अन्य 3 साधनों को संयोजित करना",
          "text_en": "Knowledge, skill & enterprise organizing land, labour & capital",
          "fill": "#1E293B",
          "fontSize": 9.8,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 234,
          "text_hi": "सर्वश्रेष्ठ व सक्रिय साधन | प्रतिफल: लाभ (Profit)",
          "text_en": "Active & superior factor | Reward: Profit",
          "fill": "#6D28D9",
          "fontSize": 9.8,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### स्थायी पूँजी (Fixed Capital) और कार्यशील पूँजी (Working Capital) में अंतर\n- **स्थायी पूँजी:** औजार, मशीनें (हल, ट्रैक्टर, सिलाई मशीन, कंप्यूटर) और भवन जिनका उपयोग उत्पादन में **कई वर्षों तक** बार-बार किया जाता है।\n- **कार्यशील पूँजी:** कच्चा माल (कुम्हार की मिट्टी, बुनकर का सूत, किसान के बीज-खाद) और **हाथ में नकद धन (Cash in hand)** जो उत्पादन की एक प्रक्रिया में ही खर्च या समाप्त हो जाते हैं।\n\n### उत्पादन के साधन और उनके पारिश्रमिक\n- भूमि -> **लगान (Rent)** | श्रम -> **मजदूरी (Wages)** | पूँजी -> **ब्याज (Interest)** | उद्यमी/संगठन -> **लाभ (Profit)**।",
    "concept_md_en": "### Fixed Capital vs Working Capital\n- **Fixed Capital:** Tools, machines (ploughs, tractors, generators, computers), and buildings that can be used repeatedly over **many years**.\n- **Working Capital:** Raw materials (potter’s clay, weaver’s yarn, seeds, fertilizers) and **money in hand** which get used up within a single production cycle.\n\n### Factor Rewards\n- Land -> **Rent** | Labour -> **Wages** | Capital -> **Interest** | Entrepreneur -> **Profit**.",
    "exam_tip_hi": "बिहार बोर्ड का पसंदीदा OMR जाल: **\"हाथ में नकद धन (Cash in hand)\"** और **\"कच्चा माल\"** दोनों **कार्यशील पूँजी (Working Capital)** हैं, स्थायी पूँजी नहीं!",
    "exam_tip_en": "Classic MCQ trap: Both **raw materials** and **cash in hand** are **Working Capital**, whereas tractors/buildings are **Fixed Capital**!",
    "glossary_terms": [
      {
        "term_hi": "स्थायी पूँजी (Fixed Capital)",
        "term_en": "Fixed Capital",
        "pronunciation_hi": "स्था-यी पूँ-जी",
        "definition_hi": "मशीनें, औजार और भवन जो उत्पादन में अनेक वर्षों तक लगातार प्रयोग किए जाते हैं।",
        "definition_en": "Tools, machines, and buildings used repeatedly in production over many years."
      },
      {
        "term_hi": "कार्यशील पूँजी (Working Capital)",
        "term_en": "Working Capital",
        "pronunciation_hi": "का-र्य-शी-ल पूँ-जी",
        "definition_hi": "कच्चा माल और नकद मुद्रा जो उत्पादन के दौरान एक ही चक्र में उपभोग या व्यय हो जाते हैं।",
        "definition_en": "Raw materials and cash in hand consumed during a single production cycle."
      }
    ],
    "quick_check": {
      "q_hi": "कुम्हार की मिट्टी और किसान का ट्रैक्टर — इनमें कौन स्थायी पूँजी है और कौन कार्यशील पूँजी?",
      "q_en": "Between a potter’s clay and a farmer’s tractor, which is Fixed Capital and which is Working Capital?",
      "answer_hi": "किसान का ट्रैक्टर **स्थायी पूँजी** है तथा कुम्हार की मिट्टी **कार्यशील पूँजी** है।",
      "answer_en": "The tractor is **Fixed Capital** and the potter’s clay is **Working Capital**."
    }
  },
  {
    "id": "sst9-11-sec2",
    "order": 2,
    "heading_hi": "2. स्थिर भूमि पर अधिक उपज: बहुविध फसल प्रणाली, आधुनिक कृषि और गैर-कृषि कार्य",
    "heading_en": "2. Growing More on Fixed Land: Multiple Cropping, Modern Farming & Non-Farm Work",
    "analogy_hi": "बिहार के गाँवों में जमीन का रकबा तो नहीं बढ़ सकता, पर जब किसान बरसात में **धान (खरीफ)**, सर्दी में **गेहूँ-आलू-सरसों (रबी)** और गर्मी में **मूँग-सब्जी (जायद)** उगाते हैं तथा नलकूप व उन्नत बीज अपनाते हैं, तो उसी 1 एकड़ खेत से साल में तीन बार उपज मिलती है!",
    "analogy_en": "Farm acreage in Bihar cannot expand, yet when a farmer harvests **paddy (Kharif)** in monsoon, **wheat/potato (Rabi)** in winter, and **moong/vegetables (Zaid)** in summer with tubewells and HYV seeds, one acre feeds three times as many people!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पारंपरिक खेती बनाम आधुनिक खेती (हरित क्रांति) एवं ग्रामीण गैर-कृषि कार्य",
      "title_en": "Traditional vs Modern Farming (Green Revolution) & Rural Non-Farm Activities",
      "headers_hi": [
        "आयाम",
        "पारंपरिक कृषि पद्धति",
        "आधुनिक कृषि पद्धति (1960 के दशक से)"
      ],
      "headers_en": [
        "Dimension",
        "Traditional Farming",
        "Modern Farming (Late 1960s Onwards)"
      ],
      "rows": [
        {
          "cells_hi": [
            "बीज का प्रकार",
            "साधारण देसी बीज (कम उपज, कम पानी की जरूरत)।",
            "HYV (उच्च उपज वाले बीज) — विशेषकर गेहूँ व चावल में क्रांति।"
          ],
          "cells_en": [
            "Seed Type",
            "Traditional local seeds needing less water.",
            "HYV (High Yielding Variety) seeds — huge wheat & rice boom."
          ]
        },
        {
          "cells_hi": [
            "सिंचाई व खाद",
            "वर्षा व रहट पर निर्भर; गोबर व जैविक खाद का प्रयोग।",
            "बिजली/डीजल नलकूप, नहरें, रासायनिक उर्वरक व कीटनाशक।"
          ],
          "cells_en": [
            "Irrigation & Manure",
            "Monsoon/Persian wheel; cow dung & natural manure.",
            "Electric/diesel tubewells, canals, chemical fertilizers & pesticides."
          ]
        },
        {
          "cells_hi": [
            "पर्यावरणीय प्रभाव",
            "मृदा की प्राकृतिक उर्वरता लंबे समय तक सुरक्षित रहती है।",
            "अत्यधिक रासायनिक खाद से मिट्टी की उर्वरता घटी व भूजल स्तर नीचे गिरा।"
          ],
          "cells_en": [
            "Ecological Impact",
            "Preserves natural soil fertility and groundwater.",
            "Overuse of chemicals reduced soil fertility and depleted water tables."
          ]
        },
        {
          "cells_hi": [
            "पूंजी की व्यवस्था (छोटे बनाम बड़े किसान)",
            "छोटे किसान साहूकार/महाजन से ऊँचे ब्याज पर कर्ज लेने को विवश।",
            "बड़े किसान अधिशेष (Surplus) अनाज बेचकर अपनी बचत से पूँजी लगाते हैं।"
          ],
          "cells_en": [
            "Capital Source",
            "Small farmers borrow from moneylenders at high interest.",
            "Large farmers sell surplus produce and invest own savings."
          ]
        }
      ]
    },
    "concept_md_hi": "### एक ही भूमि से अधिक उत्पादन के दो तरीके\n1. **बहुविध फसल प्रणाली (Multiple Cropping):** एक वर्ष में एक ही भूमि के टुकड़े पर एक से अधिक फसलें (जैसे खरीफ में धान/ज्वार-बाजरा, रबी में गेहूँ/आलू, जायद में मूँग/सब्जी) उगाना। बिहार के उपजाऊ गंगा मैदान में यह सबसे प्रचलित तरीका है।\n2. **आधुनिक कृषि विधियाँ (हरित क्रांति):** 1960 के दशक के अंत में **HYV बीज**, सिंचाई, रासायनिक उर्वरक और ट्रैक्टर-थ्रेशर के उपयोग से पंजाब, हरियाणा व पश्चिमी उत्तर प्रदेश में गेहूँ-चावल का उत्पादन कई गुना बढ़ा।\n\n### ग्रामीण बिहार में 4 प्रमुख गैर-कृषि क्रियाएँ (Non-Farm Activities)\nगाँव के लगभग **25% कामगार** खेती से इतर कार्यों में लगे हैं — इन्हें बढ़ाकर ग्रामीण गरीबी कम की जा सकती है:\n1. **डेयरी (पशुपालन):** बिहार में **सुधा डेयरी (COMFED)** सहकारी समितियाँ लाखों ग्रामीण परिवारों को नियमित आय देती हैं।\n2. **लघु स्तरीय विनिर्माण:** गुड़ बनाना, मखाना फोड़ी, बांस-बेंत शिल्प, पापड़-अचार, सिलाई केंद्र।\n3. **दुकानदारी एवं व्यापार:** किराना, खाद-बीज व मोबाइल रिपेयर की दुकानें।\n4. **परिवहन:** ई-रिक्शा, टेम्पो, ट्रैक्टर-ट्रॉली व माल ढुलाई।",
    "concept_md_en": "### Two Ways to Grow More on the Same Piece of Land\n1. **Multiple Cropping:** Growing more than one crop on a piece of land during the year (Kharif paddy/jowar, Rabi wheat/potato, Zaid moong/vegetables).\n2. **Modern Farming Methods (Green Revolution):** Introduced in the late 1960s using **HYV seeds**, tubewell irrigation, chemical fertilizers, and machinery (first adopted heavily in Punjab, Haryana, and Western UP).\n\n### Four Key Rural Non-Farm Activities in Bihar\nAbout **25% of rural workers** engage in non-farm work:\n1. **Dairy:** Women and farmers supplying milk to **Sudha Dairy (COMFED)** village cooperatives.\n2. **Small-Scale Manufacturing:** Jaggery, makhana processing, bamboo crafts, tailoring.\n3. **Shopkeeping:** General stores, seed/fertilizer shops, repair kiosks.\n4. **Transport:** E-rickshaws, autos, tractors, and rural logistics.",
    "exam_tip_hi": "भूमि मापन की मानक इकाई याद रखें: **1 हेक्टेयर = 100 मीटर × 100 मीटर वर्ग (10,000 वर्ग मीटर)**! तथा **HYV = High Yielding Variety (अधिक उपज देने वाले बीज)**।",
    "exam_tip_en": "Standard unit hit: **1 Hectare = area of a 100m x 100m square (10,000 sq m)**, and **HYV = High Yielding Variety**!",
    "glossary_terms": [
      {
        "term_hi": "बहुविध फसल प्रणाली",
        "term_en": "Multiple Cropping",
        "pronunciation_hi": "ब-हु-वि-ध फ-स-ल प्र-णा-ली",
        "definition_hi": "एक वर्ष में किसी एक ही भूमि पर दो या अधिक अलग-अलग फसलें (खरीफ, रबी, जायद) उगाने की विधि।",
        "definition_en": "Growing more than one crop on the same plot of land within a single year."
      },
      {
        "term_hi": "अधिशेष उत्पादन (Surplus)",
        "term_en": "Marketable Surplus",
        "pronunciation_hi": "अ-धि-शे-ष उ-त्पा-द-न",
        "definition_hi": "परिवार की स्वयं की उपभोग आवश्यकता पूरी करने के बाद बाजार में बेचने हेतु बचा हुआ अतिरिक्त अनाज।",
        "definition_en": "Excess farm produce remaining after household consumption, sold in the market for income."
      }
    ],
    "quick_check": {
      "q_hi": "एक ही वर्ष में एक ही भूमि पर एक से अधिक फसलें उगाने की प्रणाली क्या कहलाती है?",
      "q_en": "What is the practice of growing more than one crop on the same land in a year called?",
      "answer_hi": "**बहुविध फसल प्रणाली (Multiple Cropping)**।",
      "answer_en": "**Multiple Cropping**."
    }
  },
  {
    "id": "sst9-11-sec3",
    "order": 3,
    "heading_hi": "3. मानव एक संसाधन: शिक्षा और स्वास्थ्य से जनसंख्या कैसे बनती है \"मानव पूँजी\"?",
    "heading_en": "3. People as Resource: How Education & Health Build \"Human Capital\"",
    "analogy_hi": "बिहार के एक ही गाँव के दो मित्रों की कहानी सोचिए — **सकल** ने स्कूल और कंप्यूटर कोर्स पूरा किया और स्वस्थ रहा, जिससे उसे अच्छी नौकरी व वेतन मिला (**सद्गुण चक्र**); जबकि **विलास** गठिया रोग व अशिक्षा के कारण मछली बेचकर मामूली कमाई में अटका रहा (**दुष्चक्र**)। शिक्षा और स्वास्थ्य ही इंसान को \"बोझ\" से \"परिसंपत्ति\" बनाते हैं!",
    "analogy_en": "Compare two village friends: **Sakal** stayed healthy and completed school plus vocational computer training, earning a high salary (**Virtuous Cycle**); **Vilas** suffered arthritis and missed schooling, trapped in low-wage work (**Vicious Cycle**). Education and health transform people from a liability into an asset!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मानव पूँजी निर्माण का \"सद्गुण चक्र\" (Virtuous Cycle) एवं 3 आर्थिक क्षेत्रक",
      "title_en": "Virtuous Cycle of Human Capital Formation & Three Economic Sectors",
      "caption_hi": "जापान के पास प्राकृतिक खनिज नहीं हैं, फिर भी शिक्षा-स्वास्थ्य में निवेश से वह विश्व का धनी देश बना!",
      "caption_en": "Japan lacked natural minerals, yet investing in people’s education & health made it rich!",
      "direction": "TB",
      "steps": [
        {
          "id": "h1",
          "label_hi": "1. शिक्षा, कौशल व स्वास्थ्य में निवेश",
          "label_en": "1. Investment in Education, Skill & Health",
          "detail_hi": "विद्यालय, छात्रवृत्ति, मध्याह्न भोजन (Mid-Day Meal), टीकाकरण व प्राथमिक स्वास्थ्य केंद्र",
          "detail_en": "Schools, scholarships, Mid-Day Meal, immunization & primary healthcare",
          "accent": "indigo"
        },
        {
          "id": "h2",
          "label_hi": "2. उच्च उत्पादकता एवं मानव पूँजी निर्माण",
          "label_en": "2. Higher Productivity & Human Capital",
          "detail_hi": "स्वस्थ व शिक्षित युवा भूमि और मशीनों का श्रेष्ठतम उपयोग करते हैं (डॉक्टर, इंजीनियर, उन्नत किसान)",
          "detail_en": "Healthy educated youth make land & machines far more productive",
          "accent": "emerald"
        },
        {
          "id": "h3",
          "label_hi": "3. उच्च आय एवं तीन आर्थिक क्षेत्रकों में योगदान",
          "label_en": "3. Higher Income Across 3 Sectors",
          "detail_hi": "प्राथमिक (कृषि-मत्स्य-खनन) · द्वितीयक (विनिर्माण-उद्योग) · तृतीयक (शिक्षा-स्वास्थ्य-बैंकिंग-IT)",
          "detail_en": "Primary (agriculture/fishing/mining) · Secondary (manufacturing) · Tertiary (services/IT)",
          "accent": "amber"
        },
        {
          "id": "h4",
          "label_hi": "4. अगली पीढ़ी की बेहतर शिक्षा (सद्गुण चक्र)",
          "label_en": "4. Better Education for Next Generation (Virtuous Cycle)",
          "detail_hi": "शिक्षित माता-पिता अपने बच्चों के स्वास्थ्य व पढ़ाई में पुनः निवेश करते हैं — राष्ट्र समृद्ध होता है",
          "detail_en": "Educated parents reinvest in their children’s health & schooling — enriching the nation",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "h1",
          "to": "h2",
          "label_hi": "कौशल वृद्धि",
          "label_en": "Skills"
        },
        {
          "from": "h2",
          "to": "h3",
          "label_hi": "अधिक आय",
          "label_en": "Income"
        },
        {
          "from": "h3",
          "to": "h4",
          "label_hi": "सद्गुण चक्र",
          "label_en": "Virtuous Cycle"
        }
      ]
    },
    "concept_md_hi": "### आर्थिक क्रियाएँ बनाम गैर-आर्थिक क्रियाएँ\n- **आर्थिक क्रियाएँ (Economic Activities):** वे कार्य जो राष्ट्रीय आय में मूल्य जोड़ते हैं और वेतन या लाभ के लिए किए जाते हैं — इनके दो भाग हैं: (क) **बाजार क्रियाएँ** (वेतन/लाभ हेतु, जैसे शिक्षक पढ़ाना या किसान द्वारा अनाज बेचना) और (ख) **गैर-बाजार क्रियाएँ** (स्व-उपभोग हेतु उत्पादन, जैसे किसान द्वारा अपने परिवार के खाने के लिए गेहूँ उगाना)।\n- **गैर-आर्थिक क्रियाएँ:** घर में माता द्वारा बच्चों की देखभाल या परिवार के लिए भोजन पकाना — ये समाज के लिए अमूल्य हैं पर राष्ट्रीय आय (GDP) में नहीं गिनी जातीं।\n\n### भारत में शिक्षा व स्वास्थ्य सुधार सूचक\n- **साक्षरता दर:** 1951 में मात्र **18%** से बढ़कर 2011 में **74%** हुई (बिहार में भी **मुख्यमंत्री बालिका साइकिल/पोशाक योजना** और **सर्व शिक्षा अभियान** से छात्रा नामांकन में क्रांतिकारी वृद्धि हुई)।\n- **जीवन प्रत्याशा (Life Expectancy):** 1951 में ~37 वर्ष से बढ़कर अब 69+ वर्ष हो गई और शिशु मृत्यु दर (IMR) में भारी गिरावट आई है।",
    "concept_md_en": "### Economic vs Non-Economic Activities\n- **Economic Activities:** Add value to National Income and split into (a) **Market Activities** performed for pay/profit (teaching, selling crops) and (b) **Non-Market Activities** produced for self-consumption (subsistence farming).\n- **Non-Economic Activities:** Household care by parents — priceless for society, though excluded from GDP.\n\n### Education & Health Progress in India and Bihar\n- **Literacy Rate:** Rose from **18% (1951)** to **74% (2011)**, boosted by **Sarva Shiksha Abhiyan**, Mid-Day Meals, and Bihar’s **Mukhyamantri Balika Cycle & Poshak Yojana**.\n- **Health Indicators:** Life expectancy surged past 69 years while Infant Mortality Rate (IMR) declined steeply.",
    "exam_tip_hi": "ध्यान दें: **खनन एवं उत्खनन (Mining & Quarrying)** **प्राथमिक क्षेत्रक (Primary Sector)** में आता है, जबकि **विनिर्माण (Manufacturing)** **द्वितीयक क्षेत्रक (Secondary Sector)** में!",
    "exam_tip_en": "Crucial classification: **Mining & Quarrying** belongs to the **Primary Sector**, whereas **Manufacturing** belongs to the **Secondary Sector**!",
    "glossary_terms": [
      {
        "term_hi": "मानव पूँजी (Human Capital)",
        "term_en": "Human Capital",
        "pronunciation_hi": "मा-न-व पूँ-जी",
        "definition_hi": "शिक्षा, प्रशिक्षण और चिकित्सा देखभाल में निवेश के माध्यम से लोगों में संचित कौशल और उत्पादक ज्ञान का भंडार।",
        "definition_en": "Stock of skills, education, health, and productive knowledge embodied in people."
      },
      {
        "term_hi": "शिशु मृत्यु दर (IMR)",
        "term_en": "Infant Mortality Rate (IMR)",
        "pronunciation_hi": "शि-शु मृ-त्यु द-र",
        "definition_hi": "प्रति 1,000 जीवित जन्मे बच्चों में से 1 वर्ष की आयु पूरी करने से पहले मरने वाले शिशुओं की संख्या।",
        "definition_en": "Number of infants dying before age one per 1,000 live births."
      }
    ],
    "quick_check": {
      "q_hi": "प्राकृतिक संसाधनों की कमी के बावजूद कौन-सा एशियाई देश केवल मानव संसाधन (शिक्षा व स्वास्थ्य) में निवेश कर विकसित व धनी बना?",
      "q_en": "Which Asian country became wealthy by investing heavily in human capital despite lacking natural resources?",
      "answer_hi": "**जापान (Japan)**।",
      "answer_en": "**Japan**."
    }
  },
  {
    "id": "sst9-11-sec4",
    "order": 4,
    "heading_hi": "4. ग्रामीण बिहार में बेरोज़गारी के प्रकार: प्रच्छन्न, मौसमी एवं शिक्षित बेरोज़गारी",
    "heading_en": "4. Types of Unemployment in Rural & Urban Bihar: Disguised, Seasonal & Educated",
    "analogy_hi": "बिहार के किसी गाँव में एक किसान के पास 2 बीघा खेत है जिस पर 4 लोगों से पूरी खेती आराम से हो जाती है, पर परिवार के 7 सदस्य उसी खेत में काम करते हैं। बाहर से सभी काम पर दिखते हैं, पर यदि 3 लोग शहर जाकर दूसरा काम करें तो भी फसल उतनी ही होगी! इसे ही **प्रच्छन्न (छिपी) बेरोज़गारी** कहते हैं।",
    "analogy_en": "On a 2-bigha Bihar farm requiring only 4 workers, all 7 family members work together. Everyone looks busy, yet moving 3 members to dairy or carpentry leaves crop output unchanged! This hidden surplus is **Disguised Unemployment**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत एवं बिहार में बेरोज़गारी के तीन प्रमुख रूप",
      "title_en": "Three Major Forms of Unemployment in India and Bihar",
      "headers_hi": [
        "बेरोज़गारी का प्रकार",
        "प्रमुख क्षेत्र",
        "स्पष्ट परिभाषा व बिहार उदाहरण"
      ],
      "headers_en": [
        "Type of Unemployment",
        "Main Area",
        "Clear Definition & Bihar Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. प्रच्छन्न (छिपी) बेरोज़गारी",
            "ग्रामीण कृषि क्षेत्र",
            "जहाँ आवश्यकता से अधिक लोग काम में लगे हों (जैसे 5 के काम में 8 लोग); अतिरिक्त लोगों की उत्पादकता शून्य होती है।"
          ],
          "cells_en": [
            "1. Disguised Unemployment",
            "Rural Agriculture",
            "More people employed than needed (8 doing 5 people’s work); extra workers add zero marginal output."
          ]
        },
        {
          "cells_hi": [
            "2. मौसमी बेरोज़गारी",
            "ग्रामीण कृषि व चीनी मिलें",
            "वर्ष के कुछ विशेष महीनों (बुआई-कटाई) में काम मिलना और बाकी महीनों में बेकार बैठना।"
          ],
          "cells_en": [
            "2. Seasonal Unemployment",
            "Rural Farming & Agro-mills",
            "Work available only during sowing/harvesting months, leaving workers jobless in off-season."
          ]
        },
        {
          "cells_hi": [
            "3. शिक्षित बेरोज़गारी",
            "शहरी क्षेत्र (पटना/मुजफ्फरपुर आदि)",
            "मैट्रिक, स्नातक व स्नातकोत्तर डिग्रीधारी युवाओं को अपनी योग्यता के अनुरूप रोजगार न मिलना।"
          ],
          "cells_en": [
            "3. Educated Unemployment",
            "Urban Areas",
            "Matriculate, graduate, and postgraduate youth unable to find jobs matching their qualifications."
          ]
        }
      ]
    },
    "concept_md_hi": "### बेरोज़गारी की सटीक परिभाषा (आयु वर्ग 15–59 वर्ष)\n- जब **प्रचलित मजदूरी दर** पर काम करने के **इच्छुक** व्यक्ति (श्रम बल आयु: **15 से 59 वर्ष**) को रोजगार नहीं मिलता, तो उसे **बेरोज़गारी** कहते हैं।\n- **ध्यान दें:** 15 वर्ष से कम के बच्चे, 59 वर्ष से अधिक के बुजुर्ग या स्वेच्छा से काम न चाहने वाले लोग \"बेरोज़गार\" नहीं गिने जाते!\n\n### बेरोज़गारी के दुष्परिणाम व बिहार में समाधान\n- **दुष्परिणाम:** (1) मानव संसाधन की बर्बादी, (2) युवाओं में निराशा व पलायन, (3) कार्यरत लोगों पर **आर्थिक बोझ (निर्भरता अनुपात)** में वृद्धि, तथा (4) अर्थव्यवस्था में मंदी का सूचक।\n- **समाधान:** व्यावसायिक व कौशल शिक्षा (बिहार **कुशल युवा कार्यक्रम**), सिंचाई व बहुविध फसल, कृषि-आधारित उद्योग (मखाना, लीची, डेयरी) तथा ग्रामीण गैर-कृषि रोजगार का विस्तार।",
    "concept_md_en": "### Exact Definition of Unemployment (Workforce Age: 15–59 Years)\n- **Unemployment** exists when people in the **workforce age group (15–59 years)** who are **willing to work at going wages** cannot find jobs.\n- Children under 15, seniors above 59, and those voluntarily not seeking work are NOT counted as unemployed.\n\n### Consequences & Remedies in Bihar\n- **Consequences:** Wastage of human capital, youth despair and forced relocation for work, rising **economic overload (dependency ratio)**, and depressed economic growth.\n- **Remedies:** Skill/vocational training (Bihar’s **Kushal Yuva Programme**), multiple cropping, agro-processing (makhana, litchi, Sudha dairy), and rural non-farm enterprise.",
    "exam_tip_hi": "पक्का OMR तथ्य: भारत में **श्रम बल जनसंख्या (Workforce Population)** का आयु वर्ग **15 वर्ष से 59 वर्ष** माना जाता है!",
    "exam_tip_en": "Key MCQ fact: India’s **workforce population** covers ages **15 to 59 years**!",
    "glossary_terms": [
      {
        "term_hi": "प्रच्छन्न बेरोज़गारी",
        "term_en": "Disguised Unemployment",
        "pronunciation_hi": "प्र-च्छ-न्न बे-रो-ज-गा-री",
        "definition_hi": "कृषि में आवश्यकता से अधिक श्रमिकों का लगा होना जिन्हें हटाने पर भी कुल उत्पादन में कोई कमी न आए।",
        "definition_en": "Hidden rural unemployment where removing surplus farm workers causes zero drop in total output."
      },
      {
        "term_hi": "मौसमी बेरोज़गारी",
        "term_en": "Seasonal Unemployment",
        "pronunciation_hi": "मौ-स-मी बे-रो-ज-गा-री",
        "definition_hi": "कृषि कार्य की मौसमी प्रकृति के कारण वर्ष के कुछ महीनों में काम मिलना और शेष महीनों में बेरोज़गार रहना।",
        "definition_en": "Unemployment occurring during specific off-season months of the agricultural cycle."
      }
    ],
    "quick_check": {
      "q_hi": "बेरोज़गारी की गणना में श्रम बल (Workforce) का आयु वर्ग क्या माना जाता है?",
      "q_en": "What age bracket defines the workforce population in India?",
      "answer_hi": "**15 वर्ष से 59 वर्ष**।",
      "answer_en": "**15 to 59 years**."
    }
  },
  {
    "id": "sst9-11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार *अर्थशास्त्र कक्षा 9* के पाठ 1 (\"बिहार के एक गाँव की कहानी\") और पाठ 2 (\"मानव एक संसाधन\") के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के मानक उत्तर यहाँ प्रस्तुत हैं।",
    "analogy_en": "Standard solutions to all textbook exercises from SCERT Bihar Class 9 Economics Chapters 1 & 2 are compiled cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 11)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 11)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "उत्पादन के चार प्रमुख साधन कौन-से हैं?",
            "भूमि, श्रम, भौतिक पूँजी (स्थायी व कार्यशील) और मानव पूँजी (उद्यम)।"
          ],
          "cells_en": [
            "Name the four factors of production.",
            "Land, Labour, Physical Capital (Fixed & Working), and Human Capital."
          ]
        },
        {
          "cells_hi": [
            "भारत में हरित क्रांति की शुरुआत किस दशक में हुई थी?",
            "1960 के दशक के अंत में (मुख्यतः गेहूँ और चावल हेतु)।"
          ],
          "cells_en": [
            "When did India’s Green Revolution begin?",
            "Late 1960s (primarily transforming wheat and rice yields)."
          ]
        },
        {
          "cells_hi": [
            "कृषि, वानिकी, पशुपालन और खनन किस आर्थिक क्षेत्रक में आते हैं?",
            "प्राथमिक क्षेत्रक (Primary Sector) में।"
          ],
          "cells_en": [
            "Which economic sector includes farming, forestry, dairy, and mining?",
            "Primary Sector."
          ]
        },
        {
          "cells_hi": [
            "शिक्षा, स्वास्थ्य, बैंकिंग, बीमा और परिवहन किस क्षेत्रक के उदाहरण हैं?",
            "तृतीयक क्षेत्रक (Tertiary / Service Sector) के।"
          ],
          "cells_en": [
            "Education, health, banking, insurance, and transport belong to which sector?",
            "Tertiary (Service) Sector."
          ]
        },
        {
          "cells_hi": [
            "मध्याह्न भोजन योजना (Mid-Day Meal) विद्यालयों में क्यों लागू की गई?",
            "बच्चों के नामांकन, उपस्थिति और पोषण स्तर को बढ़ाने हेतु।"
          ],
          "cells_en": [
            "Why was the Mid-Day Meal scheme introduced in schools?",
            "To improve enrolment, retention/attendance, and child nutrition."
          ]
        },
        {
          "cells_hi": [
            "क्या घरेलू कार्य करने वाली माँ को अर्थशास्त्र में \"बेरोज़गार\" माना जाएगा?",
            "नहीं; वे घर के बाहर वेतन हेतु काम की तलाश नहीं कर रहीं, अतः श्रम बल में नहीं गिनी जातीं।"
          ],
          "cells_en": [
            "Is a homemaker mother counted as \"unemployed\" in economics?",
            "No; she is not seeking paid work outside the home, so she is outside the unemployed pool."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: मानव पूँजी अन्य संसाधनों जैसे भूमि और भौतिक पूँजी से श्रेष्ठ क्यों है?**\n- **उत्तर:** भूमि और मशीनें (भौतिक पूँजी) अपने आप उपयोगी नहीं बन सकतीं। केवल शिक्षित, स्वस्थ और प्रशिक्षित **मानव संसाधन** ही भूमि पर आधुनिक खेती कर सकता है और मशीनों का आविष्कार व संचालन कर उन्हें उत्पादक बनाता है — जैसा जापान ने सिद्ध किया।\n\n**प्रश्न 2: ग्रामीण क्षेत्रों में गैर-कृषि उत्पादन क्रियाओं को बढ़ावा देने के तीन उपाय लिखें।**\n- **उत्तर:** (1) कम ब्याज दर पर बैंकों/स्वयं सहायता समूहों से सस्ता ऋण उपलब्ध कराना, (2) गाँवों को शहरों से जोड़ने वाली पक्की सड़कें व निर्बाध बिजली देना, और (3) डेयरी (सुधा), मखाना व खाद्य प्रसंस्करण हेतु स्थानीय बाजार और कौशल प्रशिक्षण देना।\n\n**प्रश्न 3: प्रच्छन्न और मौसमी बेरोज़गारी में क्या अंतर है?**\n- **उत्तर:** **प्रच्छन्न बेरोज़गारी** में जरूरत से अधिक लोग पूरे समय काम पर लगे दिखते हैं पर अतिरिक्त लोगों का उत्पादन योगदान शून्य होता है; जबकि **मौसमी बेरोज़गारी** में फसल के बुआई-कटाई मौसम में काम मिलता है और बाकी महीनों में श्रमिक खाली बैठते हैं।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: Why is Human Capital superior to Land and Physical Capital?**\n- **Answer:** Land and machines cannot become productive on their own. Only educated, healthy, skilled **human capital** can put land and physical capital to innovative use — as Japan proved.\n\n**Q2: Suggest three steps to expand rural non-farm activities.**\n- **Answer:** (1) Low-interest bank/SHG credit, (2) reliable electricity and all-weather rural roads linking markets, and (3) vocational training plus agro-processing hubs (dairy, makhana, tailoring).\n\n**Q3: Distinguish Disguised and Seasonal Unemployment.**\n- **Answer:** In **Disguised Unemployment**, extra people appear employed on a farm yet add zero extra output; in **Seasonal Unemployment**, farm workers get jobs only during sowing/harvesting months and remain idle off-season.",
    "exam_tip_hi": "बिहार के संदर्भ में गैर-कृषि रोजगार लिखते समय **सुधा डेयरी (COMFED)**, **मखाना प्रसंस्करण** और **ई-रिक्शा परिवहन** का नाम अवश्य लिखें — उत्तर जीवंत बनता है!",
    "exam_tip_en": "Citing Bihar-specific non-farm engines (**Sudha Dairy**, **makhana processing**, rural e-rickshaws) makes answers stand out!",
    "glossary_terms": [
      {
        "term_hi": "प्राथमिक क्षेत्रक",
        "term_en": "Primary Sector",
        "pronunciation_hi": "प्रा-थ-मि-क क्षे-त्र-क",
        "definition_hi": "प्रकृति से सीधे जुड़े उत्पादन कार्य — कृषि, पशुपालन, वानिकी, मत्स्यपालन और खनन।",
        "definition_en": "Activities directly harvesting natural resources: agriculture, dairy, forestry, fishing, and mining."
      },
      {
        "term_hi": "तृतीयक क्षेत्रक (सेवा क्षेत्र)",
        "term_en": "Tertiary (Service) Sector",
        "pronunciation_hi": "तृ-ती-य-क क्षे-त्र-क",
        "definition_hi": "वस्तुओं के बजाय सेवाएँ देने वाला क्षेत्र — शिक्षा, स्वास्थ्य, परिवहन, बैंकिंग, व्यापार और संचार।",
        "definition_en": "Sector delivering services rather than physical goods: education, health, transport, banking, and trade."
      }
    ],
    "quick_check": {
      "q_hi": "1 हेक्टेयर भूमि कितने मीटर भुजा वाले वर्ग के क्षेत्रफल के बराबर होती है?",
      "q_en": "One hectare equals the area of a square with what side length?",
      "answer_hi": "**100 मीटर** भुजा वाले वर्ग के क्षेत्रफल (10,000 वर्ग मीटर) के बराबर।",
      "answer_en": "A square with **100 metres** on each side (10,000 sq metres)."
    }
  },
  {
    "id": "sst9-11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "उत्पादन के साधन, हरित क्रांति, आर्थिक क्षेत्रक और प्रच्छन्न बेरोज़गारी से वार्षिक परीक्षा में प्रतिवर्ष 7 से 10 अंकों के प्रश्न पूछे जाते हैं — नीचे का मॉडल बैंक पक्का करें!",
    "analogy_en": "Factors of production, Green Revolution, economic sectors, and disguised unemployment consistently contribute 7–10 marks annually — master this model bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 11)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 11)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "उत्पादन का सबसे सक्रिय एवं अपरिहार्य साधन कौन-सा है?",
            "1M",
            "मानव पूँजी (श्रम व उद्यमशीलता)।"
          ],
          "cells_en": [
            "1",
            "Which is the most active and indispensable factor of production?",
            "1M",
            "Human Capital (labour & enterprise)."
          ]
        },
        {
          "cells_hi": [
            "2",
            "कच्चा माल और नकद धन किस प्रकार की पूँजी के उदाहरण हैं?",
            "1M",
            "कार्यशील पूँजी (Working Capital)।"
          ],
          "cells_en": [
            "2",
            "Raw materials and cash in hand exemplify which capital?",
            "1M",
            "Working Capital."
          ]
        },
        {
          "cells_hi": [
            "3",
            "हरित क्रांति के दो लाभ और दो पर्यावरणीय दुष्प्रभाव लिखें।",
            "2M",
            "लाभ: गेहूँ-चावल उपज व आत्मनिर्भरता; हानि: मृदा उर्वरता ह्रास व भूजल गिरावट।"
          ],
          "cells_en": [
            "3",
            "State two gains and two ecological harms of Green Revolution.",
            "2M",
            "Gains: High grain yield & self-reliance; Harms: Soil fatigue & falling water table."
          ]
        },
        {
          "cells_hi": [
            "4",
            "सद्गुण चक्र और दुष्चक्र में अंतर स्पष्ट करें।",
            "2M",
            "शिक्षित-स्वस्थ अभिभावक -> बेहतर पीढ़ी (सद्गुण); अशिक्षित-अस्वस्थ -> गरीबी चक्र (दुष्चक्र)।"
          ],
          "cells_en": [
            "4",
            "Differentiate Virtuous Cycle and Vicious Cycle.",
            "2M",
            "Educated healthy parents raise asset generation vs uneducated trapped in poverty."
          ]
        },
        {
          "cells_hi": [
            "5",
            "मानव पूँजी निर्माण में शिक्षा और स्वास्थ्य की भूमिका स्पष्ट करें।",
            "5M",
            "उत्पादकता, सकल-विलास तुलना, जापान उदाहरण, साक्षरता-जीवन प्रत्याशा व राष्ट्रीय आय वृद्धि।"
          ],
          "cells_en": [
            "5",
            "Explain the role of education and health in human capital formation.",
            "5M",
            "Productivity, Sakal-Vilas contrast, Japan example, literacy/health gains & GDP growth."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: शिक्षित बेरोज़गारी भारत और बिहार के लिए एक विशेष समस्या क्यों है?**\n- **उत्तर:** भारत के शहरी क्षेत्रों में मैट्रिक, स्नातक और स्नातकोत्तर डिग्रीधारियों की संख्या तेजी से बढ़ी है, किंतु व्यावसायिक व तकनीकी कौशल के अभाव में सभी को नौकरी नहीं मिल पाती। इससे शिक्षित युवाओं में निराशा फैलती है और देश के कीमती मानव संसाधन की बर्बादी होती है।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- **उत्पादन के 4 साधनों** या **मानव पूँजी** पर 5-अंकीय प्रश्न में हर साधन का स्पष्ट शीर्षक, 1 ग्रामीण बिहार उदाहरण (जैसे ट्रैक्टर बनाम बीज, सुधा डेयरी) और निष्कर्ष अवश्य जोड़ें।",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: Why is educated unemployment a peculiar problem for India and Bihar?**\n- **Answer:** Rapid growth in matriculate and graduate numbers without matching vocational and technical skills leaves many degree-holders jobless, wasting valuable human capital and creating youth frustration.\n\n### Model 5-Mark Answer Guide\n- Always include crisp numbered headings, Bihar village examples (tractor vs seed, Sudha dairy, Sakal vs Vilas), and a cohesive conclusion.",
    "exam_tip_hi": "याद रखें: **\"प्राथमिक = कृषि/खनन\"**, **\"द्वितीयक = विनिर्माण/फैक्ट्री\"**, **\"तृतीयक = सेवाएँ (शिक्षक/बैंक/परिवहन)\"** — यह कक्षा 9 और कक्षा 10 दोनों का साझा महा-टॉपिक है!",
    "exam_tip_en": "Lock the 3 sectors forever: **Primary = Farming/Mining**, **Secondary = Manufacturing**, **Tertiary = Services** — vital for both Class 9 and Class 10!",
    "glossary_terms": [
      {
        "term_hi": "जीवन प्रत्याशा",
        "term_en": "Life Expectancy",
        "pronunciation_hi": "जी-व-न प्र-त्या-शा",
        "definition_hi": "किसी देश में जन्म के समय एक व्यक्ति के जीवित रहने की औसत अपेक्षित आयु, जो स्वास्थ्य स्तर का प्रमुख सूचक है।",
        "definition_en": "Average number of years a newborn is expected to live, reflecting overall health quality."
      },
      {
        "term_hi": "द्वितीयक क्षेत्रक",
        "term_en": "Secondary Sector",
        "pronunciation_hi": "द्वि-ती-य-क क्षे-त्र-क",
        "definition_hi": "कच्चे माल को कारखानों या उद्योगों में प्रसंस्कृत कर तैयार वस्तुओं में बदलने वाला विनिर्माण क्षेत्र (जैसे गन्ने से चीनी)।",
        "definition_en": "Manufacturing sector converting raw materials into finished products (e.g., sugarcane into sugar)."
      }
    ],
    "quick_check": {
      "q_hi": "गन्ने से चीनी बनाना और कपास से कपड़ा बुनना किस आर्थिक क्षेत्रक में आते हैं?",
      "q_en": "Making sugar from sugarcane and weaving cloth from cotton belong to which sector?",
      "answer_hi": "**द्वितीयक क्षेत्रक (Secondary / Manufacturing Sector)** में।",
      "answer_en": "The **Secondary (Manufacturing) Sector**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "4 उत्पादन साधन",
      "fact_hi": "1. भूमि (स्थिर) · 2. श्रम · 3. भौतिक पूँजी (स्थायी + कार्यशील) · 4. मानव पूँजी (सर्वश्रेष्ठ)।",
      "fact_en": "1. Land (Fixed) · 2. Labour · 3. Physical Capital (Fixed + Working) · 4. Human Capital."
    },
    {
      "tag": "1 हेक्टेयर = 10,000 मी²",
      "fact_hi": "भूमि मापन की मानक इकाई: 100 मीटर × 100 मीटर वर्ग का क्षेत्रफल।",
      "fact_en": "Standard land unit: 100m x 100m square = 10,000 sq metres."
    },
    {
      "tag": "हरित क्रांति (1960 के अंत)",
      "fact_hi": "HYV बीज, नलकूप सिंचाई, रासायनिक खाद से गेहूँ-चावल उपज में क्रांति; पंजाब-हरियाणा अग्रणी।",
      "fact_en": "Late 1960s HYV seeds, tubewells & fertilizers transformed wheat/rice output."
    },
    {
      "tag": "3 आर्थिक क्षेत्रक",
      "fact_hi": "प्राथमिक (कृषि-मत्स्य-खनन) · द्वितीयक (विनिर्माण) · तृतीयक (शिक्षा-बैंक-परिवहन)।",
      "fact_en": "Primary (farming/mining) · Secondary (manufacturing) · Tertiary (services)."
    },
    {
      "tag": "श्रम बल (15–59 वर्ष)",
      "fact_hi": "प्रचलित मजदूरी पर काम के इच्छुक 15–59 वर्ष के लोगों को काम न मिलना ही बेरोज़गारी है।",
      "fact_en": "Workforce spans ages 15–59 willing to work at prevailing wages."
    },
    {
      "tag": "साक्षरता (18% -> 74%)",
      "fact_hi": "1951 में 18% से बढ़कर 2011 में 74%; जापान मानव पूँजी निवेश का विश्व-प्रसिद्ध उदाहरण।",
      "fact_en": "Literacy climbed from 18% (1951) to 74% (2011); Japan exemplifies human capital success."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "हाथ में नकद धन (Cash) को \"स्थायी पूँजी\" लिख देना।",
      "mistake_en": "Classifying cash in hand as Fixed Capital.",
      "fix_hi": "कच्चा माल और **हाथ में नकद धन** दोनों **कार्यशील पूँजी (Working Capital)** हैं; मशीनें व भवन स्थायी पूँजी हैं।",
      "fix_en": "Both raw materials and **cash in hand** are **Working Capital**; machines/buildings are Fixed Capital."
    },
    {
      "mistake_hi": "खनन (Mining) को द्वितीयक क्षेत्रक (उद्योग) में गिन देना।",
      "mistake_en": "Placing Mining in the Secondary Sector.",
      "fix_hi": "खनन सीधे प्रकृति से खनिज निकालने का कार्य है, इसलिए यह **प्राथमिक क्षेत्रक** में आता है।",
      "fix_en": "Mining extracts directly from nature, so it belongs to the **Primary Sector**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "उत्पादन के 4 साधन, स्थायी-कार्यशील पूँजी एवं बहुविध फसल प्रणाली",
      "topic_en": "4 Factors of Production, Fixed vs Working Capital & Multiple Cropping",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मानव पूँजी निर्माण (शिक्षा-स्वास्थ्य) एवं प्रच्छन्न/मौसमी बेरोज़गारी",
      "topic_en": "Human Capital Formation & Disguised/Seasonal Unemployment",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 7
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
  'bseb-9-sst-ch11',
  3,
  'छात्र ग्रामीण बिहार के उदाहरणों से उत्पादन के चारों साधनों, स्थायी-कार्यशील पूँजी, बहुविध खेती, मानव पूँजी निर्माण तथा प्रच्छन्न व मौसमी बेरोज़गारी में अंतर को स्पष्ट कर सकेंगे।',
  'Students will explain the 4 factors of production, fixed vs working capital, multiple cropping, human capital formation, and rural disguised/seasonal unemployment using Bihar examples.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बिहार के गाँव की कहानी: उत्पादन के 4 साधन व स्थायी बनाम कार्यशील पूँजी",
    "phase_en": "Story of a Bihar Village: 4 Factors & Fixed vs Working Capital",
    "teacher_action_hi": "गाँव के एक कुम्हार या मखाना/धान किसान का उदाहरण लेकर चारों साधन (भूमि, श्रम, पूँजी, उद्यम) बोर्ड पर दिखाएँ। ट्रैक्टर व बीज-नकदी से स्थायी बनाम कार्यशील पूँजी का अंतर पक्का करें।",
    "teacher_action_en": "Use a village potter and paddy farmer to map all 4 factors on the board; contrast tractor (Fixed) vs seeds & cash (Working).",
    "student_check_hi": "त्वरित जाँच: \"सिलाई मशीन और कपड़ा — कौन स्थायी पूँजी और कौन कार्यशील पूँजी?\"",
    "student_check_en": "Check: Between a sewing machine and cloth, which is Fixed and which is Working Capital?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बहुविध फसल प्रणाली, हरित क्रांति व ग्रामीण गैर-कृषि रोजगार",
    "phase_en": "Multiple Cropping, Green Revolution & Rural Non-Farm Work",
    "teacher_action_hi": "खरीफ-रबी-जायद चक्र बोर्ड पर बनाएँ। हरित क्रांति के लाभ व भूजल-मिट्टी संकट की चर्चा करें तथा बिहार के गैर-कृषि कार्यों (सुधा डेयरी, मखाना, ई-रिक्शा) की सूची बनवाएँ।",
    "teacher_action_en": "Map the Kharif-Rabi-Zaid cycle; balance Green Revolution yields against soil/water depletion and list Bihar’s non-farm activities.",
    "student_check_hi": "छात्रों से अपने गाँव के 3 गैर-कृषि व्यवसायों के नाम पूछें।",
    "student_check_en": "Ask students to name 3 non-farm occupations seen in their own village."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मानव संसाधन (सकल-विलास कहानी), 3 आर्थिक क्षेत्रक एवं बेरोज़गारी के रूप",
    "phase_en": "Human Resource (Sakal-Vilas), 3 Sectors & Types of Unemployment",
    "teacher_action_hi": "सकल और विलास की कहानी सुनाकर सद्गुण चक्र व जापान उदाहरण समझाएँ। 5 बनाम 8 खेत श्रमिकों के चित्र से प्रच्छन्न और मौसमी बेरोज़गारी स्पष्ट करें।",
    "teacher_action_en": "Narrate Sakal vs Vilas and Japan’s human capital rise; illustrate Disguised (8 doing 5 people’s work) vs Seasonal unemployment.",
    "student_check_hi": "प्रत्येक पंक्ति से 1 पेशा पूछकर उसे प्राथमिक, द्वितीयक या तृतीयक क्षेत्रक में वर्गीकृत करवाएँ।",
    "student_check_en": "Call out occupations and have rows classify them into Primary, Secondary, or Tertiary sectors."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: ग्रामीण उत्पादन एवं मानव संसाधन",
    "heading_en": "Blackboard Summary: Village Production & Human Resource",
    "points_hi": [
      "4 साधन: 1. भूमि (स्थिर) | 2. श्रम | 3. भौतिक पूँजी (स्थायी: मशीन + कार्यशील: कच्चा माल/नकद) | 4. मानव पूँजी",
      "अधिक उपज: बहुविध फसल प्रणाली (खरीफ-रबी-जायद) + हरित क्रांति (HYV बीज, नलकूप, उर्वरक)",
      "3 क्षेत्रक: प्राथमिक (कृषि-खनन) | द्वितीयक (उद्योग-विनिर्माण) | तृतीयक (शिक्षा-बैंक-परिवहन)",
      "बेरोज़गारी (आयु 15–59): ग्रामीण में प्रच्छन्न (छिपी) व मौसमी | शहरी में शिक्षित बेरोज़गारी"
    ],
    "points_en": [
      "4 Factors: Land (Fixed) | Labour | Physical Capital (Fixed + Working) | Human Capital",
      "Higher Output: Multiple Cropping (Kharif-Rabi-Zaid) + Green Revolution (HYV, tubewells)",
      "3 Sectors: Primary (farming/mining) | Secondary (manufacturing) | Tertiary (services)",
      "Unemployment (15–59 yrs): Rural Disguised & Seasonal | Urban Educated Unemployment"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"मेरे गाँव का आर्थिक सर्वेक्षण चार्ट\"",
    "title_en": "Zero-Cost Activity: \"My Village Economic Survey Chart\"",
    "materials_hi": "छात्र कॉपी और चॉक-ब्लैकबोर्ड",
    "materials_en": "Student notebooks and chalk-blackboard",
    "steps_hi": "छात्र अपने आसपास के 10 परिवारों के पेशों को 3 कॉलम (प्राथमिक, द्वितीयक, तृतीयक) में बाँटें और चर्चा करें कि किन परिवारों में मौसमी या प्रच्छन्न बेरोज़गारी दिखती है तथा डेयरी/कौशल से आय कैसे बढ़ाई जा सकती है।",
    "steps_en": "Students classify 10 neighbourhood occupations into Primary, Secondary, and Tertiary columns and discuss how dairy or skills can cure seasonal and disguised unemployment."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्राथमिक, द्वितीयक और तृतीयक क्षेत्रक के 4-4 उदाहरण तथा स्थायी व कार्यशील पूँजी के 3-3 उदाहरण लिखें।",
    "task_en": "List 4 examples each of Primary, Secondary, and Tertiary sectors plus 3 examples each of Fixed and Working Capital."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रच्छन्न बेरोज़गारी और मौसमी बेरोज़गारी में अंतर स्पष्ट करते हुए ग्रामीण बिहार का एक उदाहरण लिखें।",
    "task_en": "Distinguish Disguised and Seasonal Unemployment with a clear rural Bihar example."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव में किसी एक गैर-कृषि व्यवसाय (जैसे सुधा डेयरी या मखाना प्रसंस्करण) के लिए भूमि, श्रम, स्थायी पूँजी व कार्यशील पूँजी की सूची तैयार करें।",
    "task_en": "Design a mini business plan for a Bihar rural non-farm unit (e.g., Sudha Dairy or makhana processing) listing its Land, Labour, Fixed Capital, and Working Capital."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र अधिक जनसंख्या को हमेशा देश के लिए केवल एक बोझ (दायित्व) मान लेते हैं।",
    "misconception_en": "Students assume a large population is always a liability.",
    "correction_hi": "शिक्षा, प्रशिक्षण व स्वास्थ्य में निवेश होने पर वही जनसंख्या देश की सबसे बड़ी **मानव पूँजी (परिसंपत्ति)** बन जाती है।",
    "correction_en": "Show that investment in education, training, and health transforms population into a nation’s greatest **Asset (Human Capital)**."
  },
  {
    "misconception_hi": "छात्र छोटे बच्चों या बुजुर्ग दादा-दादी को भी \"बेरोज़गार\" श्रेणी में गिन देते हैं।",
    "misconception_en": "Students count young children or retired elders as unemployed.",
    "correction_hi": "बेरोज़गारी केवल **15 से 59 वर्ष** के उन लोगों पर लागू होती है जो काम करने के इच्छुक हैं पर रोजगार नहीं पा रहे।",
    "correction_en": "Unemployment applies strictly to ages **15–59** who are willing and seeking work at going wages."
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
    '10000032-0011-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch11', 'उत्पादन के 4 साधन व पूँजी भेद', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'उत्पादन के चारों साधन और स्थायी बनाम कार्यशील पूँजी दोहराएँ।',
    'Recall the 4 factors of production and Fixed vs Working Capital.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "उत्पादन के 4 साधन कौन-से हैं और स्थायी पूँजी बनाम कार्यशील पूँजी में क्या अंतर है?",
  "front_en": "Name the 4 factors of production and distinguish Fixed vs Working Capital.",
  "back_hi": "4 साधन: 1. भूमि (स्थिर) · 2. श्रम · 3. भौतिक पूँजी · 4. मानव पूँजी (सर्वश्रेष्ठ) | स्थायी पूँजी: ट्रैक्टर, पम्पसेट, औजार, भवन (वर्षों चलें) | कार्यशील पूँजी: कच्चा माल (बीज, खाद, मिट्टी) व हाथ में नकद धन।",
  "back_en": "4 Factors: Land, Labour, Physical Capital, Human Capital | Fixed Capital: tractors, tools, buildings (multi-year) | Working Capital: raw materials & cash in hand.",
  "pronunciation_hi": "भू-मि · श्र-म · स्था-यी पूँ-जी · का-र्य-शी-ल पूँ-जी · मा-न-व पूँ-जी",
  "mnemonic_hi": "ट्रैक्टर-भवन = स्थायी | बीज-मिट्टी-नकदी = कार्यशील!",
  "mnemonic_en": "Tractor & Building = Fixed | Seeds, Clay & Cash = Working!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch11', 'आर्थिक क्षेत्रक व बेरोज़गारी', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'तीनों आर्थिक क्षेत्रक और ग्रामीण बिहार की दो प्रमुख बेरोज़गारियाँ याद करें।',
    'Recall the 3 economic sectors and the 2 main forms of rural unemployment in Bihar.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्राथमिक, द्वितीयक, तृतीयक क्षेत्रक के उदाहरण तथा प्रच्छन्न बनाम मौसमी बेरोज़गारी तुरंत बताएँ!",
  "front_en": "Give examples of the 3 sectors and contrast Disguised vs Seasonal Unemployment!",
  "back_hi": "प्राथमिक: कृषि, पशुपालन, मत्स्य, खनन | द्वितीयक: विनिर्माण, चीनी/कपड़ा उद्योग | तृतीयक: शिक्षा, स्वास्थ्य, बैंक, परिवहन | प्रच्छन्न: 5 के काम में 8 लोग (अतिरिक्त उपज 0) | मौसमी: बुआई-कटाई के बीच खाली समय।",
  "back_en": "Primary: farming, dairy, fishing, mining | Secondary: manufacturing | Tertiary: education, health, banking, transport | Disguised: excess farm workers adding 0 output | Seasonal: off-season joblessness.",
  "pronunciation_hi": "प्रा-थ-मि-क · द्वि-ती-य-क · तृ-ती-य-क · प्र-च्छ-न्न बे-रो-ज-गा-री",
  "mnemonic_hi": "प्रच्छन्न = छिपी (जरूरत से ज्यादा लोग) | मौसमी = मौसम पर निर्भर!",
  "mnemonic_en": "Disguised = Hidden surplus workers | Seasonal = Off-season gap!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch11', 'आर्थिक क्षेत्रक व पूँजी मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'उत्पादन क्रियाओं (स्तंभ A) को उनके सही आर्थिक वर्ग (स्तंभ B) से मिलाएँ:',
    'Match each economic item (Column A) with its accurate category (Column B):',
    NULL, NULL,
    'मत्स्यपालन प्राथमिक, कपड़ा उद्योग द्वितीयक, बैंकिंग तृतीयक और कच्चा माल कार्यशील पूँजी है।', 'Fishing -> Primary; Textile mill -> Secondary; Banking -> Tertiary; Raw material -> Working Capital.',
    'मत्स्यपालन व खनन (प्राथमिक), चीनी/कपड़ा विनिर्माण (द्वितीयक), बैंकिंग व शिक्षा (तृतीयक), बीज व नकद धन (कार्यशील पूँजी)।', 'Fishing -> Primary; Manufacturing -> Secondary; Banking -> Tertiary; Seeds & Cash -> Working Capital.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "आर्थिक क्रियाओं और पूँजी वर्गों का सही मिलान करें",
  "instruction_en": "Match each economic activity or capital item accurately",
  "pairs": [
    {
      "id": "sst9-11-m1",
      "left_hi": "मत्स्यपालन एवं खनन",
      "left_en": "Fishing and Mining",
      "right_hi": "प्राथमिक क्षेत्रक",
      "right_en": "Primary Sector"
    },
    {
      "id": "sst9-11-m2",
      "left_hi": "गन्ने से चीनी निर्माण",
      "left_en": "Sugar Manufacturing",
      "right_hi": "द्वितीयक क्षेत्रक",
      "right_en": "Secondary Sector"
    },
    {
      "id": "sst9-11-m3",
      "left_hi": "बैंकिंग, शिक्षा व परिवहन",
      "left_en": "Banking, Education & Transport",
      "right_hi": "तृतीयक (सेवा) क्षेत्रक",
      "right_en": "Tertiary (Service) Sector"
    },
    {
      "id": "sst9-11-m4",
      "left_hi": "कच्चा माल एवं हाथ में नकद धन",
      "left_en": "Raw Materials & Cash in Hand",
      "right_hi": "कार्यशील पूँजी",
      "right_en": "Working Capital"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch11', 'मानव पूँजी निर्माण वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'जनसंख्या को मानव पूँजी में बदलने का मूल सिद्धांत वाक्य सजाएँ:',
    'Assemble the core principle of Human Capital formation:',
    NULL, NULL,
    '"शिक्षा और स्वास्थ्य में" से शुरू कर "मानव पूँजी बनाती है" पर समाप्त करें।', 'Start with "शिक्षा और स्वास्थ्य में" and end with "मानव पूँजी बनाती है".',
    'शिक्षा और स्वास्थ्य में निवेश जनसंख्या को मानव पूँजी बनाती है।', 'Investment in education and health turns population into human capital.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मानव पूँजी निर्माण का स्वर्ण सिद्धांत सजाएँ",
  "prompt_en": "Order the golden principle of human capital formation",
  "grammar_formula": "शिक्षा और स्वास्थ्य में + निवेश + जनसंख्या को + मानव पूँजी बनाती है",
  "tokens": [
    "शिक्षा और स्वास्थ्य में",
    "निवेश",
    "जनसंख्या को",
    "उत्पादक",
    "मानव पूँजी बनाता है"
  ],
  "distractors": [
    "केवल कर्ज",
    "दायित्व"
  ],
  "correct_sentence": "शिक्षा और स्वास्थ्य में निवेश जनसंख्या को उत्पादक मानव पूँजी बनाता है",
  "pronunciation_hi": "शि-क्षा औ-र स्वा-स्थ्य में नि-वे-श ज-न-सं-ख्या को उ-त्पा-द-क मा-न-व पूँ-जी ब-ना-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch11', 'बहुविध फसल प्रणाली वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'बहुविध फसल प्रणाली की सटीक परिभाषा वाक्य के रूप में क्रमबद्ध करें:',
    'Construct the exact definition sentence for Multiple Cropping:',
    NULL, NULL,
    '"एक वर्ष में" से शुरू कर "बहुविध फसल प्रणाली कहलाती है" पर समाप्त करें।', 'Begin with "एक वर्ष में" and conclude with "बहुविध फसल प्रणाली कहलाती है".',
    'एक वर्ष में एक भूमि पर एक से अधिक फसल उगाना बहुविध फसल प्रणाली कहलाती है।', 'Growing more than one crop on a piece of land during a year is called multiple cropping.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बहुविध फसल प्रणाली की परिभाषा क्रमबद्ध करें",
  "prompt_en": "Assemble the exact definition of Multiple Cropping",
  "grammar_formula": "समय (एक वर्ष में) + स्थान (एक भूमि पर) + क्रिया (एक से अधिक फसल उगाना) + नाम",
  "tokens": [
    "एक वर्ष में",
    "एक भूमि पर",
    "एक से अधिक फसल उगाना",
    "बहुविध फसल प्रणाली",
    "कहलाती है"
  ],
  "distractors": [
    "केवल एक फसल",
    "प्रच्छन्न बेरोज़गारी"
  ],
  "correct_sentence": "एक वर्ष में एक भूमि पर एक से अधिक फसल उगाना बहुविध फसल प्रणाली कहलाती है",
  "pronunciation_hi": "ए-क व-र्ष में ए-क भू-मि प-र ए-क से अ-धि-क फ-स-ल उ-गा-ना ब-हु-वि-ध फ-स-ल प्र-णा-ली क-ह-ला-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch11', 'प्रच्छन्न बेरोज़गारी समाधान प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'समस्तीपुर (बिहार) के एक किसान परिवार के पास 1 हेक्टेयर खेत है जहाँ 4 लोग पर्याप्त हैं, पर परिवार के सभी 7 वयस्क सदस्य उसी खेत में लगे रहते हैं। कुल उपज 25 क्विंटल ही रहती है। इस "प्रच्छन्न बेरोज़गारी" को दूर करने की सबसे समझदार आर्थिक योजना क्या है?',
    'A farmer family in Samastipur (Bihar) owns 1 hectare needing 4 workers, yet all 7 adult members work on it with output stuck at 25 quintals. What is the smartest economic plan to solve this disguised unemployment?',
    NULL, NULL,
    'अतिरिक्त 3 सदस्यों को गैर-कृषि उत्पादक कार्य (डेयरी/कौशल/मखाना प्रसंस्करण) में लगाने से खेती की उपज घटे बिना कुल आय बढ़ेगी।', 'Shifting the 3 surplus members into non-farm work (dairy/skills/processing) raises family income without reducing crop yield.',
    'प्रच्छन्न बेरोज़गारी में अतिरिक्त 3 श्रमिकों की सीमांत उत्पादकता शून्य है। उन्हें सुधा डेयरी, सिलाई/मखाना प्रसंस्करण या कौशल प्रशिक्षण से गैर-कृषि कार्य में जोड़ने पर खेती की 25 क्विंटल उपज यथावत रहेगी और परिवार की कुल आय तेजी से बढ़ेगी।', 'The 3 surplus workers add zero marginal farm output. Shifting them to Sudha Dairy, agro-processing, or skilled non-farm jobs keeps farm yield at 25 quintals while boosting total household income.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "ग्रामीण अर्थशास्त्र प्रयोगशाला: प्रच्छन्न बेरोज़गारी का समाधान",
  "scene_title_en": "Rural Economics Lab: Solving Disguised Unemployment",
  "prompt_hi": "परिवार की कुल आय बढ़ाने हेतु सर्वोत्तम आर्थिक रणनीति चुनें:",
  "prompt_en": "Choose the best economic strategy to boost household income:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "साहूकार से ऊँचे ब्याज पर कर्ज लेकर 3 और मजदूर खेत पर लगा देना",
      "label_en": "Borrow from a moneylender to hire 3 additional labourers on the same plot"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "खेती पूरी तरह बंद कर जमीन खाली छोड़ देना",
      "label_en": "Abandon cultivation completely and leave the land fallow"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "सात लोगों को बिना बदलाव उसी खेत में लगाए रखना क्योंकि सभी व्यस्त दिखते हैं",
      "label_en": "Keep all 7 members on the same plot since everyone appears busy"
    },
    {
      "id": "c4",
      "icon": "BarChart3",
      "label_hi": "4 सदस्यों को आधुनिक व बहुविध खेती करने देना और अतिरिक्त 3 सदस्यों को डेयरी (सुधा), कौशल प्रशिक्षण या लघु गैर-कृषि व्यवसाय से जोड़ना",
      "label_en": "Have 4 members run modern multiple cropping while shifting the 3 surplus members into Sudha Dairy, skill training, or rural non-farm enterprise"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch11', 'कार्यशील पूँजी पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'निम्नलिखित में से कौन "कार्यशील पूँजी (Working Capital)" का उदाहरण है?',
    'Which of the following is an example of "Working Capital"?',
    $json$[{"key":"A","text_hi":"कच्चा माल और हाथ में नकद धन","text_en":"Raw materials and cash in hand"},{"key":"B","text_hi":"ट्रैक्टर और थ्रेशर मशीन","text_en":"Tractor and thresher machine"},{"key":"C","text_hi":"कारखाने का पक्का भवन","text_en":"Factory building"},{"key":"D","text_hi":"बिजली का जनरेटर और टरबाइन","text_en":"Power generator and turbine"}]$json$::jsonb, 'A',
    'जो उत्पादन के एक ही चक्र में उपभोग या खर्च हो जाए।', 'Consumed or spent within a single production cycle.',
    'कच्चा माल और नकद धन कार्यशील पूँजी हैं, जबकि ट्रैक्टर, भवन व जनरेटर स्थायी पूँजी हैं।', 'Raw materials and cash in hand constitute Working Capital; machines and buildings are Fixed Capital.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch11', 'उत्पादन का स्थिर साधन', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'उत्पादन के चारों साधनों में से कौन-सा साधन प्राकृतिक रूप से "स्थिर (Fixed)" है जिसका क्षेत्रफल बढ़ाया नहीं जा सकता?',
    'Which of the four factors of production is naturally "Fixed" in total area?',
    $json$[{"key":"A","text_hi":"श्रम (Labour)","text_en":"Labour"},{"key":"B","text_hi":"भूमि (Land)","text_en":"Land"},{"key":"C","text_hi":"कार्यशील पूँजी","text_en":"Working Capital"},{"key":"D","text_hi":"मानव पूँजी","text_en":"Human Capital"}]$json$::jsonb, 'B',
    'प्रकृति का निःशुल्क उपहार जिसका कुल रकबा सीमित है।', 'A finite natural resource whose area cannot be expanded.',
    'भूमि उत्पादन का स्थिर साधन है; इस पर अधिक उपज बहुविध खेती और आधुनिक विधियों से ही ली जा सकती है।', 'Land is fixed in supply; higher output requires multiple cropping and modern farming.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch11', 'प्राथमिक क्षेत्रक (खनन)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सी आर्थिक गतिविधि "प्राथमिक क्षेत्रक (Primary Sector)" के अंतर्गत आती है?',
    'Which of the following economic activities falls under the "Primary Sector"?',
    $json$[{"key":"A","text_hi":"बैंकिंग एवं बीमा","text_en":"Banking and insurance"},{"key":"B","text_hi":"कपड़ा मिल में वस्त्र निर्माण","text_en":"Cloth manufacturing in a mill"},{"key":"C","text_hi":"कृषि, मत्स्यपालन एवं खनन","text_en":"Agriculture, fishing, and mining"},{"key":"D","text_hi":"रेल एवं बस परिवहन","text_en":"Rail and bus transport"}]$json$::jsonb, 'C',
    'प्रकृति से सीधे संसाधन प्राप्त करने वाली गतिविधियाँ।', 'Activities directly harvesting resources from nature.',
    'कृषि, पशुपालन, वानिकी, मत्स्यपालन और खनन प्राथमिक क्षेत्रक में आते हैं।', 'Agriculture, dairy, forestry, fishing, and mining belong to the Primary Sector.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch11', 'प्रच्छन्न बेरोज़गारी अर्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यदि किसी खेत पर 5 लोगों का काम 8 लोग कर रहे हों और अतिरिक्त 3 लोगों को हटाने पर कुल उपज में कोई कमी न आए, तो उन 3 लोगों की स्थिति क्या कहलाएगी?',
    'If 8 people work on a farm needing only 5, and removing 3 causes zero fall in output, the 3 surplus workers face:',
    $json$[{"key":"A","text_hi":"शिक्षित बेरोज़गारी","text_en":"Educated unemployment"},{"key":"B","text_hi":"तकनीकी बेरोज़गारी","text_en":"Technological unemployment"},{"key":"C","text_hi":"चक्रीय बेरोज़गारी","text_en":"Cyclical unemployment"},{"key":"D","text_hi":"प्रच्छन्न (छिपी) बेरोज़गारी","text_en":"Disguised unemployment"}]$json$::jsonb, 'D',
    'ऊपर से सभी कार्यरत दिखते हैं पर अतिरिक्त श्रमिकों की सीमांत उत्पादकता शून्य होती है।', 'Hidden rural unemployment with zero marginal productivity of surplus workers.',
    'आवश्यकता से अधिक श्रमिकों का कृषि में लगा होना प्रच्छन्न (छिपी) बेरोज़गारी कहलाता है।', 'Surplus workers whose removal does not reduce farm output represent Disguised Unemployment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch11', 'जापान मानव पूँजी उदाहरण', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'प्राकृतिक खनिज संसाधनों की भारी कमी के बावजूद कौन-सा देश शिक्षा और स्वास्थ्य (मानव पूँजी) में निवेश कर विश्व का अत्यंत धनी व विकसित राष्ट्र बना?',
    'Which nation became highly prosperous by investing in human capital (education & health) despite scarce natural resources?',
    $json$[{"key":"A","text_hi":"जापान","text_en":"Japan"},{"key":"B","text_hi":"नाइजीरिया","text_en":"Nigeria"},{"key":"C","text_hi":"कांगो","text_en":"Congo"},{"key":"D","text_hi":"अफगानिस्तान","text_en":"Afghanistan"}]$json$::jsonb, 'A',
    'पूर्वी एशिया का तकनीक-अग्रणी द्वीपीय देश जो कच्चा माल आयात कर श्रेष्ठ उत्पाद बनाता है।', 'East Asian island economy importing raw materials and exporting advanced technology.',
    'जापान ने शिक्षा व स्वास्थ्य में भारी निवेश कर अपने लोगों को श्रेष्ठ मानव पूँजी बनाया और विकसित राष्ट्र बना।', 'Japan invested heavily in education and health, proving human capital drives national prosperity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch11', 'श्रम बल आयु वर्ग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत में श्रम बल जनसंख्या (Workforce Population) के अंतर्गत किस आयु वर्ग के लोगों को शामिल किया जाता है?',
    'Which age group is included in India’s "Workforce Population"?',
    $json$[{"key":"A","text_hi":"6 वर्ष से 14 वर्ष","text_en":"6 to 14 years"},{"key":"B","text_hi":"15 वर्ष से 59 वर्ष","text_en":"15 to 59 years"},{"key":"C","text_hi":"21 वर्ष से 65 वर्ष","text_en":"21 to 65 years"},{"key":"D","text_hi":"10 वर्ष से 45 वर्ष","text_en":"10 to 45 years"}]$json$::jsonb, 'B',
    'बच्चों (15 से कम) और वरिष्ठ नागरिकों (60+) के बीच का कार्यशील आयु वर्ग।', 'Working-age bracket between children (<15) and senior citizens (60+).',
    'भारत में श्रम बल जनसंख्या में 15 वर्ष से 59 वर्ष तक के लोग शामिल किए जाते हैं।', 'India’s workforce population comprises individuals aged 15 to 59 years.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch11', 'हरित क्रांति के प्रारंभिक राज्य', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'भारत में 1960 के दशक के अंत में आधुनिक कृषि विधियों (हरित क्रांति — HYV बीज व नलकूप) को सर्वप्रथम किन राज्यों के किसानों ने अपनाया?',
    'Farmers of which Indian regions were the first to adopt modern Green Revolution methods in the late 1960s?',
    $json$[{"key":"A","text_hi":"बिहार, ओडिशा और झारखंड","text_en":"Bihar, Odisha, and Jharkhand"},{"key":"B","text_hi":"असम, मेघालय और त्रिपुरा","text_en":"Assam, Meghalaya, and Tripura"},{"key":"C","text_hi":"पंजाब, हरियाणा और पश्चिमी उत्तर प्रदेश","text_en":"Punjab, Haryana, and Western Uttar Pradesh"},{"key":"D","text_hi":"केरल, गोवा और सिक्किम","text_en":"Kerala, Goa, and Sikkim"}]$json$::jsonb, 'C',
    'उत्तरी भारत के सिंचित गेहूँ उत्पादक क्षेत्र जहाँ नलकूप व बिजली पहले पहुँची।', 'Well-irrigated northern wheat belt with early tubewell and power access.',
    'पंजाब, हरियाणा और पश्चिमी उत्तर प्रदेश के किसानों ने भारत में सबसे पहले आधुनिक खेती व HYV बीज अपनाए।', 'Punjab, Haryana, and Western UP pioneered modern Green Revolution farming in India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch11', 'गैर-बाजार आर्थिक क्रिया', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि बिहार का एक छोटा किसान अपने खेत में केवल अपने परिवार के खाने (स्व-उपभोग) के लिए धान उगाता है, तो यह किस प्रकार की क्रिया है?',
    'If a small Bihar farmer grows paddy strictly for his own family’s self-consumption, how is this classified?',
    $json$[{"key":"A","text_hi":"द्वितीयक विनिर्माण क्रिया","text_en":"Secondary manufacturing activity"},{"key":"B","text_hi":"तृतीयक सेवा क्रिया","text_en":"Tertiary service activity"},{"key":"C","text_hi":"बाजार आर्थिक क्रिया","text_en":"Market economic activity"},{"key":"D","text_hi":"गैर-बाजार आर्थिक क्रिया (स्व-उपभोग हेतु प्राथमिक उत्पादन)","text_en":"Non-market economic activity (production for self-consumption)"}]$json$::jsonb, 'D',
    'यह प्राथमिक वस्तु का उत्पादन है जो वेतन या बिक्री के बजाय स्वयं के उपयोग हेतु किया गया है।', 'Primary production done for self-consumption rather than market sale.',
    'स्व-उपभोग के लिए प्राथमिक वस्तुओं का उत्पादन "गैर-बाजार आर्थिक क्रिया" कहलाता है।', 'Production of primary goods for self-consumption is classified as a Non-Market Economic Activity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch11', 'Exam Pool: 1 हेक्टेयर माप', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भूमि मापन की मानक इकाई "1 हेक्टेयर" कितने वर्ग मीटर के बराबर होती है?',
    'The standard land unit "1 Hectare" equals how many square metres?',
    $json$[{"key":"A","text_hi":"10,000 वर्ग मीटर (100 मी × 100 मी)","text_en":"10,000 sq metres (100m x 100m)"},{"key":"B","text_hi":"1,000 वर्ग मीटर","text_en":"1,000 sq metres"},{"key":"C","text_hi":"100 वर्ग मीटर","text_en":"100 sq metres"},{"key":"D","text_hi":"1,00,000 वर्ग मीटर","text_en":"1,00,000 sq metres"}]$json$::jsonb, 'A',
    '100 मीटर भुजा वाले एक वर्ग का क्षेत्रफल।', 'Area of a 100m x 100m square.',
    '1 हेक्टेयर = 100 मीटर × 100 मीटर = 10,000 वर्ग मीटर।', 'One hectare equals 100m x 100m = 10,000 square metres.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch11', 'Exam Pool: HYV पूर्ण रूप', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'हरित क्रांति में प्रयुक्त "HYV" बीजों का पूर्ण रूप क्या है?',
    'What is the full form of "HYV" seeds used in the Green Revolution?',
    $json$[{"key":"A","text_hi":"हाई येलो वैरायटी (High Yellow Variety)","text_en":"High Yellow Variety"},{"key":"B","text_hi":"हाई यील्डिंग वैरायटी (High Yielding Variety — अधिक उपज वाले बीज)","text_en":"High Yielding Variety"},{"key":"C","text_hi":"हैवी यार्ड वेजिटेबल (Heavy Yard Vegetable)","text_en":"Heavy Yard Vegetable"},{"key":"D","text_hi":"ह्यूमिड ईयर वैरायटी (Humid Year Variety)","text_en":"Humid Year Variety"}]$json$::jsonb, 'B',
    'एक ही पौधे से पारंपरिक बीज की तुलना में बहुत अधिक अनाज देने वाले बीज।', 'Seeds yielding far greater grain output per plant.',
    'HYV का पूर्ण रूप High Yielding Variety (अधिक उपज देने वाले बीज) है।', 'HYV stands for High Yielding Variety.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch11', 'Exam Pool: शिशु मृत्यु दर (IMR)', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"शिशु मृत्यु दर (Infant Mortality Rate)" से क्या अभिप्राय है?',
    'What does "Infant Mortality Rate (IMR)" measure?',
    $json$[{"key":"A","text_hi":"प्रति 100 लोगों में 5 वर्ष से कम बच्चों की मृत्यु","text_en":"Deaths under age 5 per 100 people"},{"key":"B","text_hi":"प्रति 1,000 लोगों में कुल वार्षिक जन्म संख्या","text_en":"Annual live births per 1,000 population"},{"key":"C","text_hi":"प्रति 1,000 जीवित जन्मे बच्चों में 1 वर्ष की आयु से पूर्व मरने वाले शिशुओं की संख्या","text_en":"Deaths of children under age 1 per 1,000 live births"},{"key":"D","text_hi":"अस्पतालों में बिस्तरों की औसत संख्या","text_en":"Average number of hospital beds"}]$json$::jsonb, 'C',
    '1 वर्ष से छोटे शिशुओं के जीवित रहने का स्वास्थ्य सूचक (प्रति 1,000 जीवित जन्म)।', 'Survival indicator for babies under one year old per 1,000 live births.',
    'प्रति 1,000 जीवित जन्मों पर 1 वर्ष की आयु से पहले मरने वाले शिशुओं की संख्या को शिशु मृत्यु दर कहते हैं।', 'IMR measures deaths of children under one year of age per 1,000 live births.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch11', 'Exam Pool: ग्रामीण गैर-कृषि क्रिया', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से कौन-सी गतिविधि बिहार के किसी गाँव में "गैर-कृषि क्रिया (Non-Farm Activity)" का उदाहरण नहीं है?',
    'Which of the following is NOT an example of a rural "Non-Farm Activity" in a Bihar village?',
    $json$[{"key":"A","text_hi":"सुधा डेयरी समिति में दूध आपूर्ति","text_en":"Supplying milk to a Sudha Dairy cooperative"},{"key":"B","text_hi":"गाँव से शहर ई-रिक्शा या टेम्पो चलाना","text_en":"Running an e-rickshaw or auto between village and town"},{"key":"C","text_hi":"मखाना फोड़ी व गुड़ का लघु उद्योग","text_en":"Small-scale makhana processing and jaggery making"},{"key":"D","text_hi":"खेत में धान की रोपनी और गेहूँ की कटाई करना","text_en":"Transplanting paddy and harvesting wheat in the field"}]$json$::jsonb, 'D',
    'धान रोपनी और गेहूँ कटाई सीधे फसल कृषि कार्य हैं।', 'Paddy transplanting and wheat harvesting are direct farming activities.',
    'धान रोपनी व गेहूँ कटाई कृषि कार्य हैं, जबकि डेयरी, परिवहन और लघु विनिर्माण गैर-कृषि क्रियाएँ हैं।', 'Paddy transplanting and wheat harvesting are farm work; dairy, transport, and small manufacturing are non-farm.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch11', 'लघु उत्तरीय: स्थायी व कार्यशील पूँजी अंतर (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'भौतिक पूँजी के दोनों रूपों — स्थायी पूँजी और कार्यशील पूँजी — में अंतर उदाहरण सहित स्पष्ट करें।',
    'Distinguish between the two types of Physical Capital — Fixed Capital and Working Capital — with examples.',
    NULL, NULL,
    'उपयोग अवधि (कई वर्ष बनाम एक चक्र) और ग्रामीण उदाहरण (ट्रैक्टर बनाम बीज-नकदी) लिखें।', 'Contrast multi-year use vs single-cycle consumption with village examples.',
    NULL, NULL,
    '1. **स्थायी पूँजी (Fixed Capital):** वे औजार, मशीनें और भवन जिनका उपयोग उत्पादन में **अनेक वर्षों तक** बार-बार किया जा सकता है। उदाहरण: किसान का ट्रैक्टर, पम्पसेट, सिलाई मशीन व कारखाने का भवन।
2. **कार्यशील पूँजी (Working Capital):** वह कच्चा माल और **हाथ में नकद धन** जो उत्पादन की एक ही प्रक्रिया में खर्च या समाप्त हो जाते हैं। उदाहरण: किसान के बीज-खाद, कुम्हार की मिट्टी व मजदूरी हेतु नकदी।', '1. **Fixed Capital:** Tools, machines, and buildings that can be used repeatedly in production over **many years**. Examples: farmer’s tractor, tubewell, sewing machine, and buildings.
2. **Working Capital:** Raw materials and **money in hand** that are consumed or spent within a single production cycle. Examples: seeds, fertilizers, potter’s clay, and cash for wages.',
    $json$[{"cue_hi":"1. स्थायी पूँजी: अनेक वर्षों तक उपयोग (ट्रैक्टर, औजार, भवन)","cue_en":"1. Fixed Capital: Multi-year use (tractor, tools, building)"},{"cue_hi":"2. कार्यशील पूँजी: एक ही चक्र में उपभोग (कच्चा माल व नकद धन)","cue_en":"2. Working Capital: Single-cycle use (raw materials & cash)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्थायी पूँजी की परिभाषा एवं सटीक उदाहरण","criterion_en":"Definition and examples of Fixed Capital"},{"step_no":2,"marks":1,"criterion_hi":"कार्यशील पूँजी (कच्चा माल + नकदी) की परिभाषा एवं सटीक उदाहरण","criterion_en":"Definition and examples of Working Capital"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0011-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch11', 'दीर्घ उत्तरीय: मानव पूँजी निर्माण में शिक्षा-स्वास्थ्य की भूमिका (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '"जनसंख्या देश पर बोझ नहीं, बल्कि शिक्षा और स्वास्थ्य में निवेश द्वारा सबसे मूल्यवान मानव पूँजी बन सकती है।" बिहार और विश्व के उदाहरणों के साथ इस कथन की व्याख्या करें।',
    '"Population is not a burden; investment in education and health turns people into a nation’s most valuable Human Capital." Explain with examples from Bihar and the world.',
    NULL, NULL,
    'मानव पूँजी की परिभाषा, शिक्षा की भूमिका, स्वास्थ्य की भूमिका, सकल-विलास/जापान उदाहरण और बिहार के प्रयास लिखें।', 'Cover definition, education, health, Sakal-Vilas & Japan examples, and Bihar’s initiatives.',
    NULL, NULL,
    'जब किसी देश की जनसंख्या में **शिक्षा, प्रशिक्षण और चिकित्सा देखभाल** का निवेश किया जाता है, तो वही जनसंख्या **मानव पूँजी (परिसंपत्ति)** बन जाती है। इसके प्रमुख आयाम निम्नलिखित हैं:

1. **शिक्षा की भूमिका:** शिक्षा व्यक्ति की उत्पादकता, वैज्ञानिक दृष्टिकोण और आय बढ़ाती है। पाठ्यपुस्तक में **सकल** ने शिक्षा व कंप्यूटर प्रशिक्षण से अच्छा रोजगार पाया और **सद्गुण चक्र** बनाया। भारत की साक्षरता 1951 (18%) से बढ़कर 2011 में 74% पहुँची।
2. **स्वास्थ्य की भूमिका:** एक अस्वस्थ व्यक्ति अपनी पूरी क्षमता से कार्य नहीं कर सकता (जैसे गठिया पीड़ित **विलास**)। बेहतर स्वास्थ्य सेवा से जीवन प्रत्याशा बढ़ी है और शिशु मृत्यु दर घटी है।
3. **अन्य साधनों पर श्रेष्ठता (जापान का उदाहरण):** भूमि व मशीनें स्वयं काम नहीं कर सकतीं। **जापान** के पास प्राकृतिक खनिज नहीं थे, फिर भी उसने मानव संसाधन (शिक्षा-स्वास्थ्य) में निवेश कर विश्व की प्रमुख आर्थिक शक्ति बनने में सफलता पाई।
4. **बिहार में मानव संसाधन विकास:** बिहार में **सर्व शिक्षा अभियान**, **मध्याह्न भोजन (PM-POSHAN)**, **मुख्यमंत्री बालिका साइकिल/पोशाक योजना** और **कुशल युवा कार्यक्रम** के माध्यम से युवाओं को सशक्त मानव पूँजी में बदला जा रहा है।', 'When a nation invests in **education, training, and healthcare**, its population transforms from a liability into **Human Capital (an Asset)**:

1. **Role of Education:** Education opens new horizons, raises productivity, and increases earnings — shown by **Sakal** creating a **Virtuous Cycle** through schooling and computer skills. India’s literacy climbed from 18% (1951) to 74% (2011).
2. **Role of Health:** An unhealthy worker cannot realize their potential (like **Vilas** suffering untreated arthritis). Improved healthcare has raised life expectancy and sharply reduced Infant Mortality Rate.
3. **Superiority Over Land & Machines (Japan Example):** Land and capital remain idle without human enterprise. **Japan** lacked minerals yet invested heavily in education and health to become an economic powerhouse.
4. **Human Capital Initiatives in Bihar:** Through **Sarva Shiksha Abhiyan**, **Mid-Day Meals**, **Balika Cycle & Poshak Yojana**, and the **Kushal Yuva Programme**, Bihar is converting its youth into skilled human capital.',
    $json$[{"cue_hi":"1. मानव पूँजी = शिक्षा + प्रशिक्षण + स्वास्थ्य निवेश","cue_en":"1. Human Capital = Education + Training + Health"},{"cue_hi":"2. सकल (सद्गुण चक्र) बनाम विलास (दुष्चक्र)","cue_en":"2. Sakal (Virtuous Cycle) vs Vilas (Vicious Cycle)"},{"cue_hi":"3. जापान उदाहरण: बिना खनिज के मानव पूँजी से समृद्धि","cue_en":"3. Japan example: Prosperity via human capital"},{"cue_hi":"4. बिहार पहल: बालिका साइकिल योजना, मध्याह्न भोजन, कुशल युवा","cue_en":"4. Bihar initiatives: Balika Cycle, Mid-Day Meal, Kushal Yuva"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मानव पूँजी की सटीक परिभाषा व परिचय","criterion_en":"Clear definition and framing of Human Capital"},{"step_no":2,"marks":1.5,"criterion_hi":"शिक्षा एवं स्वास्थ्य की भूमिका (सकल-विलास / साक्षरता-IMR)","criterion_en":"Role of education and health with Sakal-Vilas contrast"},{"step_no":3,"marks":1.5,"criterion_hi":"जापान का वैश्विक उदाहरण व बिहार की प्रमुख मानव-विकास योजनाएँ","criterion_en":"Japan example and Bihar’s human development schemes"},{"step_no":4,"marks":1,"criterion_hi":"प्रच्छन्न/शिक्षित बेरोज़गारी मिटाने पर संतुलित निष्कर्ष","criterion_en":"Balanced conclusion linking human capital to growth"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-9-SST-CH12 — Poverty as a Challenge & Unemployment
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: गरीबी — मापन, कारण और निवारण कार्यक्रम",
  "title_en": "30-Second Mindmap: Poverty — Measurement, Causes & Remedies",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-12-root",
    "label_hi": "गरीबी: चुनौती एवं बेरोज़गारी",
    "label_en": "Poverty & Unemployment Challenge",
    "subtitle_hi": "2400/2100 कैलोरी · मनरेगा 2005 · जीविका बिहार",
    "subtitle_en": "2400/2100 kcal · MGNREGA 2005 · JEEViKA Bihar"
  },
  "branches": [
    {
      "id": "sst9-12-b1",
      "label_hi": "1. गरीबी के आयाम व रेखा",
      "label_en": "1. Dimensions & Poverty Line",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-12-b1a",
          "label_hi": "सामाजिक अपवर्जन (Social Exclusion) + असुरक्षा (Vulnerability) + बहुआयामी गरीबी (MPI)",
          "label_en": "Social Exclusion + Vulnerability + Multidimensional Poverty (MPI)"
        },
        {
          "id": "sst9-12-b1b",
          "label_hi": "कैलोरी मानदंड: ग्रामीण 2400 कैलोरी/दिन (अधिक शारीरिक श्रम) | शहरी 2100 कैलोरी/दिन | NSSO सर्वेक्षण",
          "label_en": "Calorie Norms: Rural 2400 kcal/day (heavier physical work) | Urban 2100 kcal/day | NSSO"
        }
      ]
    },
    {
      "id": "sst9-12-b2",
      "label_hi": "2. असुरक्षित समूह व राज्य अंतर",
      "label_en": "2. Vulnerable Groups & States",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-12-b2a",
          "label_hi": "असुरक्षित वर्ग: SC/ST परिवार, भूमिहीन कृषि मजदूर, शहरी अनियमित मजदूर, महिलाएँ-बच्चे-बुजुर्ग",
          "label_en": "Vulnerable: SC/ST households, landless farm labourers, casual urban workers, women & elders"
        },
        {
          "id": "sst9-12-b2b",
          "label_hi": "राज्य रणनीतियाँ: केरल (मानव विकास), पंजाब-हरियाणा (हरित क्रांति), बंगाल (भूमि सुधार), तमिलनाडु (PDS)",
          "label_en": "State models: Kerala (education), Punjab (Green Rev), Bengal (land reform), Tamil Nadu (PDS)"
        }
      ]
    },
    {
      "id": "sst9-12-b3",
      "label_hi": "3. गरीबी के 5 प्रमुख कारण",
      "label_en": "3. Five Root Causes of Poverty",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-12-b3a",
          "label_hi": "औपनिवेशिक आर्थिक शोषण + तीव्र जनसंख्या वृद्धि + भूमि व संपत्ति का असमान वितरण",
          "label_en": "Colonial exploitation + rapid population growth + unequal land distribution"
        },
        {
          "id": "sst9-12-b3b",
          "label_hi": "उद्योगों की कमी व मौसमी बेरोज़गारी + सामाजिक-धार्मिक खर्च हेतु ऊँचे ब्याज का कर्जजाल",
          "label_en": "Low industrialization, seasonal unemployment + high-interest indebtedness"
        }
      ]
    },
    {
      "id": "sst9-12-b4",
      "label_hi": "4. मनरेगा (2005) व जीविका बिहार",
      "label_en": "4. MGNREGA (2005) & JEEViKA Bihar",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-12-b4a",
          "label_hi": "मनरेगा (2005): 100 दिन रोजगार गारंटी, 1/3 महिला आरक्षण, 15 दिन में काम न मिले तो बेरोज़गारी भत्ता",
          "label_en": "MGNREGA (2005): 100 days guaranteed wage work, 1/3rd women quota, 15-day allowance rule"
        },
        {
          "id": "sst9-12-b4b",
          "label_hi": "बिहार की जीविका (SHG दीदियाँ), PMRY (1993), REGP (1995), SGSY (1999), AAY (2000)",
          "label_en": "Bihar JEEViKA SHGs, PMRY (1993), REGP (1995), SGSY (1999), AAY (2000)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-12-sec1",
    "order": 1,
    "heading_hi": "1. गरीबी क्या है? — गरीबी रेखा, 2400/2100 कैलोरी मानदंड और सामाजिक अपवर्जन",
    "heading_en": "1. Understanding Poverty — Poverty Line, 2400/2100 Calorie Norms & Social Exclusion",
    "analogy_hi": "बिहार के किसी कस्बे के दैनिक मजदूर **रामसरन** और ग्रामीण भूमिहीन मजदूर **लक्खा सिंह** की कहानी याद करें — केवल दो वक्त का अनाज कम पड़ना ही गरीबी नहीं है; स्वच्छ पेयजल, पक्की छत, स्कूल, अस्पताल और आत्मसम्मान से वंचित होना भी गरीबी के असली चेहरे हैं!",
    "analogy_en": "Remember urban daily-wager **Ram Saran** (Ranchi) and rural landless worker **Lakha Singh** — poverty is not merely hunger; it also means lacking clean water, sanitation, schooling, healthcare, and a sense of dignity!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारत में गरीबी रेखा (Poverty Line) का निर्धारण: ग्रामीण बनाम शहरी मानदंड",
      "title_en": "Determining the Poverty Line in India: Rural vs Urban Standards",
      "caption_hi": "सर्वेक्षण संस्था: राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO — प्रत्येक 5 वर्ष पर) एवं नीति आयोग (बहुआयामी गरीबी सूचकांक)",
      "caption_en": "Survey Agency: National Sample Survey Organisation (NSSO — every 5 years) & NITI Aayog (MPI)",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 145,
          "y": 10,
          "width": 350,
          "height": 36,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 33,
          "text_hi": "गरीबी रेखा (Poverty Line) — न्यूनतम जीवन स्तर मानक",
          "text_en": "Poverty Line — Minimum Subsistence Benchmark",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 230,
          "y1": 46,
          "x2": 155,
          "y2": 74,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 46,
          "x2": 485,
          "y2": 74,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 76,
          "width": 292,
          "height": 104,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 98,
          "text_hi": "ग्रामीण क्षेत्र (Rural India)",
          "text_en": "Rural Areas",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 124,
          "text_hi": "2400 कैलोरी प्रति व्यक्ति प्रतिदिन",
          "text_en": "2400 Calories per person per day",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 148,
          "text_hi": "कारण: गाँवों में खेती व मजदूरी में अधिक शारीरिक श्रम",
          "text_en": "Reason: Heavier manual labour in farming",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 164,
          "y": 168,
          "text_hi": "मौद्रिक मानक (2011–12): 816 रुपये/माह प्रति व्यक्ति",
          "text_en": "2011–12 Income benchmark: Rs 816/month",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 76,
          "width": 292,
          "height": 104,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 98,
          "text_hi": "शहरी क्षेत्र (Urban India)",
          "text_en": "Urban Areas",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 124,
          "text_hi": "2100 कैलोरी प्रति व्यक्ति प्रतिदिन",
          "text_en": "2100 Calories per person per day",
          "fill": "#B45309",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 148,
          "text_hi": "कारण: शहर में अपेक्षाकृत कम शारीरिक श्रम पर महँगी वस्तुएँ",
          "text_en": "Reason: Less physical work yet higher living costs",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 476,
          "y": 168,
          "text_hi": "मौद्रिक मानक (2011–12): 1000 रुपये/माह प्रति व्यक्ति",
          "text_en": "2011–12 Income benchmark: Rs 1000/month",
          "fill": "#334155",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 196,
          "width": 604,
          "height": 56,
          "rx": 8,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 218,
          "text_hi": "आधुनिक दृष्टिकोण: सामाजिक अपवर्जन + असुरक्षा + बहुआयामी गरीबी सूचकांक (MPI)",
          "text_en": "Modern View: Social Exclusion + Vulnerability + Multidimensional Poverty Index (MPI)",
          "fill": "#5B21B6",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 238,
          "text_hi": "विश्व बैंक अंतर्राष्ट्रीय गरीबी मानक: 1.90 USD (क्रय शक्ति समता) प्रति व्यक्ति प्रतिदिन (संशोधित 2.15 USD)",
          "text_en": "World Bank global poverty benchmark: 1.90 USD PPP per person per day (updated 2.15 USD)",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### सामाजिक वैज्ञानिकों द्वारा गरीबी के दो व्यापक संकेतक\n1. **सामाजिक अपवर्जन (Social Exclusion):** वह प्रक्रिया जिसमें गरीब लोगों को केवल गरीब परिवेश में रहना पड़ता है और वे बेहतर समाज के लाभों (उत्तम स्कूल, स्वास्थ्य, सम्मान) से वंचित रह जाते हैं — जैसे भारत में ऐतिहासिक जातिगत भेदभाव।\n2. **असुरक्षा (Vulnerability):** बाढ़ (जैसे उत्तरी बिहार की कोसी बाढ़), भूकम्प, बीमारी या नौकरी छूटने जैसे संकट आने पर कुछ समुदायों (SC/ST, विधवा, दिव्यांग, भूमिहीन मजदूर) के गरीब बने रहने या और गरीब होने की अधिक संभावना।\n\n### शहरी क्षेत्र में कम कैलोरी (2100) होने पर भी अधिक रुपये (1000 रुपये बनाम 816 रुपये) क्यों?\nक्योंकि शहरों में अनाज, किराया, बिजली और कई आवश्यक वस्तुओं की कीमतें गाँवों की तुलना में अधिक होती हैं। गरीबी रेखा का आकलन प्रत्येक 5 वर्ष पर **राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO)** द्वारा किया जाता है।",
    "concept_md_en": "### Two Modern Social-Science Indicators of Poverty\n1. **Social Exclusion:** Poverty seen as living in poor surroundings excluded from the facilities and equality enjoyed by better-off citizens (e.g., caste-based exclusion).\n2. **Vulnerability:** Greater probability of certain groups (SC/ST, widows, differently-abled, landless workers) falling or staying poor when shocks like Bihar floods, illness, or job loss strike.\n\n### Why Is Urban Monetary Poverty Line Higher Despite Fewer Calories?\nUrban areas require fewer calories (2100 vs 2400 kcal) due to less manual farm work, yet higher cash expenditure (Rs 1000 vs Rs 816 in 2011–12) because food, rent, and essential goods cost more in cities. Sample surveys are conducted every 5 years by **NSSO**.",
    "exam_tip_hi": "महा-पक्का OMR तथ्य: **ग्रामीण = 2400 कैलोरी/दिन**, **शहरी = 2100 कैलोरी/दिन**! कभी उल्टा मत करिएगा — गाँव में खेत की मेहनत ज्यादा, इसलिए कैलोरी (2400) ज्यादा!",
    "exam_tip_en": "Unbeatable exam trick: **Rural = 2400 kcal** (more farm labour = more calories), **Urban = 2100 kcal**!",
    "glossary_terms": [
      {
        "term_hi": "गरीबी रेखा (Poverty Line)",
        "term_en": "Poverty Line",
        "pronunciation_hi": "ग-री-बी रे-खा",
        "definition_hi": "आय या उपभोग का वह न्यूनतम काल्पनिक स्तर जिससे नीचे रहने वाला व्यक्ति अपनी बुनियादी आवश्यकताएँ पूरी करने में असमर्थ माना जाता है।",
        "definition_en": "Minimum income or consumption threshold below which a person is unable to meet basic subsistence needs."
      },
      {
        "term_hi": "सामाजिक अपवर्जन",
        "term_en": "Social Exclusion",
        "pronunciation_hi": "सा-मा-जि-क अ-प-व-र्ज-न",
        "definition_hi": "ऐसी स्थिति जिसमें गरीब व्यक्तियों या समूहों को समाज की मुख्यधारा के अवसरों व समान सुविधाओं से बाहर रखा जाता है।",
        "definition_en": "Process by which poorer groups are excluded from facilities, benefits, and opportunities enjoyed by others."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में ग्रामीण और शहरी क्षेत्रों के लिए स्वीकृत न्यूनतम दैनिक कैलोरी आवश्यकता कितनी है?",
      "q_en": "What are the accepted daily calorie requirements for rural and urban India?",
      "answer_hi": "ग्रामीण क्षेत्र: **2400 कैलोरी** प्रति व्यक्ति प्रतिदिन · शहरी क्षेत्र: **2100 कैलोरी** प्रति व्यक्ति प्रतिदिन।",
      "answer_en": "Rural: **2400 calories** per person/day · Urban: **2100 calories** per person/day."
    }
  },
  {
    "id": "sst9-12-sec2",
    "order": 2,
    "heading_hi": "2. असुरक्षित समूह, अंतर-राज्यीय असमानताएँ और गरीबी के ऐतिहासिक-आर्थिक कारण",
    "heading_en": "2. Vulnerable Groups, Inter-State Disparities & Root Causes of Poverty",
    "analogy_hi": "भारत के सभी राज्यों में गरीबी एक जैसी नहीं है। जैसे केरल ने शिक्षा-स्वास्थ्य (मानव संसाधन) से, पंजाब-हरियाणा ने हरित क्रांति से और तमिलनाडु ने सस्ते राशन (PDS) से गरीबी तेजी से घटाई — बिहार भी अब सड़क, बिजली, शिक्षा और जीविका के बल पर उसी राह पर तेजी से आगे बढ़ रहा है!",
    "analogy_en": "Poverty varies sharply across Indian states — Kerala cut poverty via education & health, Punjab-Haryana via Green Revolution, and Tamil Nadu via strong PDS. Bihar is accelerating on the same path through education, power, and JEEViKA!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विभिन्न राज्यों द्वारा गरीबी घटाने की सफल रणनीतियाँ (तुलनात्मक चार्ट)",
      "title_en": "Successful Anti-Poverty Models Across Indian States",
      "headers_hi": [
        "राज्य",
        "गरीबी घटाने की प्रमुख रणनीति",
        "बिहार के लिए मुख्य सीख"
      ],
      "headers_en": [
        "State",
        "Primary Poverty-Reduction Strategy",
        "Key Lesson for Bihar"
      ],
      "rows": [
        {
          "cells_hi": [
            "पंजाब और हरियाणा",
            "उच्च कृषि वृद्धि दर (हरित क्रांति, सिंचाई व उन्नत बीज)।",
            "गंगा के उपजाऊ मैदान में आधुनिक सिंचाई, मक्का-मखाना-बागवानी का विस्तार।"
          ],
          "cells_en": [
            "Punjab & Haryana",
            "High agricultural growth via Green Revolution & irrigation.",
            "Modernize irrigation and high-value crops (maize, makhana, horticulture) in Bihar plains."
          ]
        },
        {
          "cells_hi": [
            "केरल",
            "मानव संसाधन विकास (शत-प्रतिशत शिक्षा, स्वास्थ्य व कौशल)।",
            "बालिका शिक्षा, विद्यालयी गुणवत्ता व स्वास्थ्य केंद्रों को मजबूत करना।"
          ],
          "cells_en": [
            "Kerala",
            "Focus on Human Resource Development (universal education & health).",
            "Invest heavily in girls’ schooling, quality education, and primary healthcare."
          ]
        },
        {
          "cells_hi": [
            "पश्चिम बंगाल",
            "भूमि सुधार उपायों (ऑपरेशन बर्गा व जोत सुरक्षा) का क्रियान्वयन।",
            "छोटे व बटाईदार किसानों को सुरक्षित ऋण, भूमि अभिलेख व कृषि सहायता।"
          ],
          "cells_en": [
            "West Bengal",
            "Effective land reform measures protecting small tenants.",
            "Secure land records, institutional credit, and support for sharecroppers."
          ]
        },
        {
          "cells_hi": [
            "आंध्र प्रदेश व तमिलनाडु",
            "अनाज का कुशल सार्वजनिक वितरण (सस्ता व पारदर्शी PDS)।",
            "राशन दुकानों की डिजिटल पारदर्शिता व हर गरीब परिवार तक खाद्य सुरक्षा।"
          ],
          "cells_en": [
            "Andhra Pradesh & Tamil Nadu",
            "Efficient Public Distribution System (PDS) for affordable food grains.",
            "Transparent digitized PDS ensuring subsidized grain reaches every needy household."
          ]
        }
      ]
    },
    "concept_md_hi": "### असुरक्षित सामाजिक व आर्थिक समूह (एवं परिवार के भीतर असमानता)\n- **सामाजिक समूह:** अनुसूचित जनजाति (ST) और अनुसूचित जाति (SC) के परिवार गरीबी के प्रति सर्वाधिक असुरक्षित रहे हैं।\n- **आर्थिक समूह:** ग्रामीण **भूमिहीन कृषि मजदूर** और शहरी **अनियमित दिहाड़ी मजदूर**।\n- **परिवार के भीतर \"गरीबों में भी सबसे गरीब\":** एक गरीब परिवार के भीतर भी **महिलाओं, वृद्धों और बच्चियों** को अक्सर उपलब्ध संसाधनों (भोजन, शिक्षा, दवा) में सबसे कम हिस्सा मिलता है।\n\n### भारत व बिहार में गरीबी के 5 प्रमुख कारण\n1. **ब्रिटिश औपनिवेशिक शासन:** अंग्रेजों ने पारंपरिक भारतीय हस्तशिल्प व वस्त्र उद्योग (बिहार का सूती व रेशम उद्योग) नष्ट कर दिए जिससे आर्थिक विकास रुका रहा।\n2. **तीव्र जनसंख्या वृद्धि:** कम आर्थिक विकास और उच्च जनसंख्या वृद्धि ने प्रति व्यक्ति आय की वृद्धि दर को बहुत धीमा कर दिया।\n3. **भूमि एवं संसाधनों का असमान वितरण:** भूमि सुधार सही से लागू न होने से करोड़ों ग्रामीण परिवार भूमिहीन रह गए।\n4. **उद्योगों व रोजगार का अभाव:** खेती के बाहर पर्याप्त कारखानों व कौशल रोजगार की कमी।\n5. **सामाजिक-धार्मिक दायित्व व कर्जजाल:** विवाह, श्राद्ध आदि अनुष्ठानों और फसल-खाद के लिए साहूकार से ऊँचे ब्याज पर कर्ज लेने से परिवार पीढ़ी-दर-पीढ़ी गरीबी में फँस जाते हैं।",
    "concept_md_en": "### Most Vulnerable Groups (Plus Intra-Household Inequality)\n- **Social Groups:** Scheduled Tribe (ST) and Scheduled Caste (SC) households face higher poverty incidence.\n- **Economic Groups:** Rural **landless agricultural labourers** and urban **casual daily-wage workers**.\n- **Poorest of the Poor:** Even within poor families, **women, elderly people, and female infants** frequently receive unequal access to food, schooling, and healthcare.\n\n### Five Core Causes of Poverty in India & Bihar\n1. **British Colonial Exploitation:** Ruined traditional Indian handicrafts and textiles, leaving low growth.\n2. **High Population Growth:** Combined with low economic growth to depress per-capita income.\n3. **Unequal Land & Asset Distribution:** Incomplete land reforms left millions landless.\n4. **Lack of Industrial Jobs:** Over-dependence on monsoon agriculture with seasonal unemployment.\n5. **Socio-Cultural Spending & Indebtedness:** Borrowing at high interest for rituals, seeds, or illness traps families in debt.",
    "exam_tip_hi": "बिहार के लिए विशेष ध्यान दें: नीति आयोग के हालिया **बहुआयामी गरीबी सूचकांक (MPI)** के अनुसार बिहार ने पिछले एक दशक में भारत में **सर्वाधिक तेजी से करोड़ों लोगों को गरीबी से बाहर** निकालने में ऐतिहासिक प्रगति दर्ज की है!",
    "exam_tip_en": "Important update: According to NITI Aayog’s **Multidimensional Poverty Index (MPI)**, Bihar recorded one of India’s fastest drops in multidimensional poverty over the last decade!",
    "glossary_terms": [
      {
        "term_hi": "असुरक्षा (Vulnerability)",
        "term_en": "Vulnerability to Poverty",
        "pronunciation_hi": "अ-सु-र-क्षा",
        "definition_hi": "प्राकृतिक आपदा, बीमारी या बेरोज़गारी के समय किसी विशेष समुदाय या व्यक्ति के गरीबी में फँसने की अधिक आशंका।",
        "definition_en": "Greater probability of specific communities or individuals becoming or staying poor during shocks."
      },
      {
        "term_hi": "निरपेक्ष एवं सापेक्ष गरीबी",
        "term_en": "Absolute vs Relative Poverty",
        "pronunciation_hi": "नि-र-पे-क्ष ए-वं सा-पे-क्ष ग-री-बी",
        "definition_hi": "निरपेक्ष गरीबी का अर्थ भोजन-कपड़ा-आवास जैसी बुनियादी जरूरतों का अभाव; सापेक्ष गरीबी का अर्थ अन्य आय वर्गों की तुलना में कम आय।",
        "definition_en": "Absolute poverty means lacking basic survival needs; relative poverty measures low income compared to others."
      }
    ],
    "quick_check": {
      "q_hi": "केरल और पश्चिम बंगाल ने क्रमशः किस प्रमुख रणनीति से अपने राज्य में गरीबी कम की?",
      "q_en": "Which primary strategy helped Kerala and West Bengal respectively reduce poverty?",
      "answer_hi": "केरल ने **मानव संसाधन विकास (शिक्षा-स्वास्थ्य)** से और पश्चिम बंगाल ने **भूमि सुधार** से।",
      "answer_en": "Kerala via **Human Resource Development (education/health)** and West Bengal via **Land Reforms**."
    }
  },
  {
    "id": "sst9-12-sec3",
    "order": 3,
    "heading_hi": "3. गरीबी निरोधी रणनीति: मनरेगा (2005), बिहार की जीविका (SHG) और प्रमुख सरकारी योजनाएँ",
    "heading_en": "3. Anti-Poverty Strategy: MGNREGA (2005), Bihar’s JEEViKA SHGs & Core Programmes",
    "analogy_hi": "बिहार के हर गाँव में आज **\"जीविका दीदियाँ\"** (स्वयं सहायता समूह) बैंक से जुड़कर बकरी पालन, सिलाई, किराना और दीदी की रसोई चला रही हैं, और ग्रामीण मजदूर **मनरेगा (MGNREGA)** के जॉब कार्ड से गाँव में ही तालाब-सड़क बनाकर 100 दिन की पक्की मजदूरी पाते हैं। यही है भारत की दो-आयामी गरीबी-निरोधी रणनीति!",
    "analogy_en": "Across Bihar villages, **\"JEEViKA Didis\"** (Self-Help Groups) run dairies, tailoring units, and community kitchens with low-interest bank loans, while rural workers hold **MGNREGA Job Cards** guaranteeing 100 days of local wage work. This is India’s two-pronged anti-poverty strategy in action!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारत एवं बिहार के प्रमुख गरीबी-निरोधी एवं रोजगार कार्यक्रम (1993–वर्तमान)",
      "title_en": "Major Anti-Poverty & Employment Programmes of India and Bihar (1993–Present)",
      "caption_hi": "दो-आयामी रणनीति: (1) तीव्र आर्थिक संवृद्धि को प्रोत्साहन + (2) लक्षित गरीबी-निरोधी कार्यक्रम",
      "caption_en": "Two-pronged strategy: (1) Promotion of economic growth + (2) Targeted anti-poverty programmes",
      "events": [
        {
          "year": "1993",
          "title_hi": "प्रधानमंत्री रोजगार योजना (PMRY)",
          "title_en": "Prime Minister Rozgar Yojana (PMRY)",
          "detail_hi": "ग्रामीण व छोटे शहरों के शिक्षित बेरोज़गार युवाओं को लघु व्यवसाय व स्वरोजगार स्थापित करने हेतु सहायता।",
          "detail_en": "Aimed to create self-employment for educated unemployed youth in rural areas and small towns."
        },
        {
          "year": "1995",
          "title_hi": "ग्रामीण रोजगार सृजन कार्यक्रम (REGP)",
          "title_en": "Rural Employment Generation Programme (REGP)",
          "detail_hi": "गाँवों व छोटे कस्बों में खादी एवं ग्रामोद्योग आधारित स्वरोजगार अवसरों का सृजन।",
          "detail_en": "Created self-employment opportunities in rural areas and small towns via village industries."
        },
        {
          "year": "1999",
          "title_hi": "स्वर्णजयंती ग्राम स्वरोजगार योजना (SGSY -> अब NRLM)",
          "title_en": "Swarnajayanti Gram Swarozgar Yojana (SGSY -> NRLM)",
          "detail_hi": "गरीब परिवारों को स्वयं सहायता समूहों (SHG) में संगठित कर बैंक ऋण व सरकारी सब्सिडी से गरीबी रेखा से ऊपर लाना।",
          "detail_en": "Organized poor families into Self-Help Groups (SHGs) backed by bank credit and government subsidy.",
          "highlight": true
        },
        {
          "year": "2000",
          "title_hi": "प्रधानमंत्री ग्रामोदय योजना (PMGY) व अंत्योदय अन्न योजना (AAY)",
          "title_en": "PM Gramodaya Yojana (PMGY) & Antyodaya Anna Yojana (AAY)",
          "detail_hi": "PMGY: प्राथमिक स्वास्थ्य, शिक्षा, आश्रय, पेयजल व बिजली; AAY: गरीबों में सबसे गरीब परिवारों को अत्यंत सस्ता अनाज।",
          "detail_en": "PMGY funded rural health, schools, shelter, water, power; AAY targeted subsidized grain to the poorest of the poor."
        },
        {
          "year": "2005 (लागू 2006)",
          "title_hi": "महात्मा गाँधी राष्ट्रीय ग्रामीण रोजगार गारंटी अधिनियम (MGNREGA)",
          "title_en": "Mahatma Gandhi National Rural Employment Guarantee Act (MGNREGA)",
          "detail_hi": "हर ग्रामीण परिवार को वर्ष में 100 दिन के अकुशल रोजगार की कानूनी गारंटी; 1/3 रोजगार महिलाओं हेतु आरक्षित; 15 दिन में काम न मिलने पर बेरोज़गारी भत्ता।",
          "detail_en": "Legal guarantee of 100 days/year rural wage employment; 1/3rd reserved for women; unemployment allowance if work not provided within 15 days.",
          "highlight": true
        },
        {
          "year": "2007 से (बिहार विशेष)",
          "title_hi": "जीविका (बिहार ग्रामीण जीविकोपार्जन मिशन) एवं कुशल युवा कार्यक्रम",
          "title_en": "JEEViKA (Bihar Rural Livelihoods Mission) & Kushal Yuva Programme",
          "detail_hi": "1.3 करोड़ से अधिक ग्रामीण महिलाओं (10 लाख+ SHGs) को आर्थिक सशक्तिकरण + युवाओं को कंप्यूटर-कौशल व स्टूडेंट क्रेडिट कार्ड।",
          "detail_en": "Empowers over 1.3 crore Bihar rural women across 10 lakh+ SHGs alongside youth skill training and Student Credit Cards.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### मनरेगा (MGNREGA — 2005) की 5 स्वर्ण विशेषताएँ (बिहार बोर्ड महा-टॉपिक)\n1. **कानूनी रोजगार अधिकार:** प्रत्येक ग्रामीण परिवार के वयस्क सदस्य को वर्ष में कम से कम **100 दिनों** के सुनिश्चित रोजगार की कानूनी गारंटी।\n2. **महिला सशक्तिकरण:** कुल रोजगार में कम से कम **एक-तिहाई (33%)** कार्य महिलाओं के लिए आरक्षित।\n3. **15 दिन का बेरोज़गारी भत्ता नियम:** आवेदन करने के **15 दिनों के भीतर** काम न मिलने पर आवेदक को दैनिक बेरोज़गारी भत्ता पाने का अधिकार।\n4. **टिकाऊ ग्रामीण संपत्ति निर्माण:** सूखा निवारण, तालाब खुदाई, पौधारोपण, नहर व ग्रामीण सड़क निर्माण (सतत विकास)।\n5. **पलायन पर रोक:** गाँव के 5 किमी के दायरे में रोजगार मिलने से बिहार के ग्रामीण मजदूरों को मजबूरी में घर नहीं छोड़ना पड़ता।\n\n### बिहार में \"जीविका\" (JEEViKA) की क्रांतिकारी भूमिका\nबिहार सरकार द्वारा संचालित **जीविका** परियोजना ने ग्रामीण महिलाओं के **स्वयं सहायता समूह (SHGs)** बनाकर उन्हें महाजन के ऊँचे ब्याज (36–60%) से मुक्त किया, सस्ते बैंक ऋण से जोड़ा और लाखों परिवारों को गरीबी रेखा से बाहर निकाला।",
    "concept_md_en": "### Five Golden Features of MGNREGA (2005)\n1. **Legal Right to Work:** Guarantees at least **100 days** of wage employment per financial year to every rural household.\n2. **Women’s Quota:** At least **one-third (33%)** of jobs are reserved for women.\n3. **15-Day Allowance Rule:** If work is not provided within **15 days** of applying, the applicant is legally entitled to a daily unemployment allowance.\n4. **Sustainable Rural Assets:** Builds ponds, check-dams, afforestation, and village roads preventing drought and soil erosion.\n5. **Curbs Forced Relocation:** Local work within 5 km reduces forced moving away from rural Bihar in search of wages.\n\n### Transformative Role of JEEViKA in Bihar\nBihar’s **JEEViKA** initiative organizes rural women into **Self-Help Groups (SHGs)**, liberating families from exploitative moneylenders, connecting them to formal banking, and creating sustainable livelihoods.",
    "exam_tip_hi": "मनरेगा के तीनों आँकड़े हमेशा कंठस्थ रखें: **अधिनियम वर्ष = 2005**, **गारंटी दिवस = 100 दिन**, **महिला आरक्षण = 1/3 (33%)**, **भत्ता सीमा = 15 दिन**!",
    "exam_tip_en": "Memorize the 4 MGNREGA numbers: **Act = 2005**, **Work = 100 days**, **Women = 1/3rd**, **Allowance = 15 days**!",
    "glossary_terms": [
      {
        "term_hi": "मनरेगा (MGNREGA 2005)",
        "term_en": "MGNREGA (2005)",
        "pronunciation_hi": "म-न-रे-गा",
        "definition_hi": "महात्मा गाँधी राष्ट्रीय ग्रामीण रोजगार गारंटी अधिनियम जो ग्रामीण परिवारों को वर्ष में 100 दिनों के सुनिश्चित मजदूरी रोजगार की कानूनी गारंटी देता है।",
        "definition_en": "Act guaranteeing 100 days of rural wage employment per household annually with 1/3rd women reservation."
      },
      {
        "term_hi": "स्वयं सहायता समूह (SHG / जीविका)",
        "term_en": "Self-Help Group (SHG / JEEViKA)",
        "pronunciation_hi": "स्व-यं स-हा-य-ता स-मू-ह",
        "definition_hi": "10–15 ग्रामीण महिलाओं का छोटा बचत व ऋण समूह (बिहार में जीविका दीदियाँ) जो सदस्यों को कम ब्याज पर स्वरोजगार ऋण उपलब्ध कराता है।",
        "definition_en": "Small group of 10–15 rural women pooling savings (JEEViKA Didis in Bihar) to access low-interest bank loans."
      }
    ],
    "quick_check": {
      "q_hi": "मनरेगा (2005) के अंतर्गत कितने दिनों के भीतर काम न मिलने पर आवेदक को बेरोज़गारी भत्ता मिलता है?",
      "q_en": "Under MGNREGA (2005), after how many days without work is an applicant entitled to an unemployment allowance?",
      "answer_hi": "आवेदन के **15 दिनों** के भीतर काम न मिलने पर।",
      "answer_en": "If work is not provided within **15 days** of application."
    }
  },
  {
    "id": "sst9-12-sec4",
    "order": 4,
    "heading_hi": "4. वैश्विक गरीबी परिदृश्य एवं भावी चुनौतियाँ: मानवीय गरीबी (Human Poverty)",
    "heading_en": "4. Global Poverty Scenario & Future Challenges: Human Poverty",
    "analogy_hi": "यदि किसी गरीब परिवार को केवल 2 वक्त की सूखी रोटी मिल जाए, पर उसके बच्चे स्कूल न जा पाएँ, बीमारी में इलाज न मिले और जाति-लिंग का भेदभाव झेलना पड़े — तो क्या वह सच में गरीबी से मुक्त हुआ? नहीं! यही है **\"मानवीय गरीबी (Human Poverty)\"** की व्यापक अवधारणा।",
    "analogy_en": "If a family merely avoids starvation yet cannot send children to school, afford medicine, or live with dignity, has poverty truly ended? No! That broader goal is eliminating **\"Human Poverty\"**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "केवल \"आय गरीबी\" से \"मानवीय गरीबी (Human Poverty)\" उन्मूलन की ओर यात्रा",
      "title_en": "From Narrow \"Income Poverty\" to Eliminating \"Human Poverty\"",
      "caption_hi": "संयुक्त राष्ट्र सतत विकास लक्ष्य (SDG-1): वर्ष 2030 तक विश्व से हर रूप में गरीबी का अंत",
      "caption_en": "UN Sustainable Development Goal 1 (SDG-1): End poverty in all its forms everywhere by 2030",
      "direction": "TB",
      "steps": [
        {
          "id": "p1",
          "label_hi": "चरण 1: न्यूनतम निर्वाह (आय व कैलोरी)",
          "label_en": "Stage 1: Basic Subsistence (Income & Calories)",
          "detail_hi": "2400/2100 कैलोरी पोषण, सस्ता राशन (PDS) और मनरेगा से न्यूनतम आय सुरक्षा",
          "detail_en": "2400/2100 kcal nutrition, affordable PDS food, and MGNREGA minimum wage",
          "accent": "indigo"
        },
        {
          "id": "p2",
          "label_hi": "चरण 2: स्वास्थ्य, आवास व स्वच्छता",
          "label_en": "Stage 2: Health, Shelter & Sanitation",
          "detail_hi": "पक्का मकान, हर घर नल का जल (बिहार), स्वच्छ शौचालय व आयुष्मान चिकित्सा सुरक्षा",
          "detail_en": "Pucca housing, Har Ghar Nal Ka Jal (Bihar), sanitation, and affordable healthcare",
          "accent": "emerald"
        },
        {
          "id": "p3",
          "label_hi": "चरण 3: गुणवत्तापूर्ण शिक्षा व कौशल रोजगार",
          "label_en": "Stage 3: Quality Education & Skilled Jobs",
          "detail_hi": "बालिका शिक्षा, कंप्यूटर-व्यावसायिक कौशल और गैर-कृषि स्वरोजगार (जीविका/उद्योग)",
          "detail_en": "Girls’ schooling, digital/vocational skills, and non-farm livelihoods (JEEViKA/MSMEs)",
          "accent": "amber"
        },
        {
          "id": "p4",
          "label_hi": "चरण 4: मानवीय गरीबी का पूर्ण अंत (गरिमा व समानता)",
          "label_en": "Stage 4: End of Human Poverty (Dignity & Equality)",
          "detail_hi": "जाति-लिंग भेदभाव से मुक्ति, बाल श्रम का अंत और हर नागरिक के लिए आत्मविश्वासपूर्ण जीवन",
          "detail_en": "Freedom from caste/gender discrimination, zero child labour, and dignified living for all",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "p1",
          "to": "p2",
          "label_hi": "बुनियादी सुविधा",
          "label_en": "Amenities"
        },
        {
          "from": "p2",
          "to": "p3",
          "label_hi": "सशक्तिकरण",
          "label_en": "Empowerment"
        },
        {
          "from": "p3",
          "to": "p4",
          "label_hi": "गरिमापूर्ण जीवन",
          "label_en": "Dignity"
        }
      ]
    },
    "concept_md_hi": "### वैश्विक गरीबी परिदृश्य (चीन बनाम उप-सहारा अफ्रीका व दक्षिण एशिया)\n- **विश्व बैंक मानक:** अंतर्राष्ट्रीय तुलना के लिए प्रति व्यक्ति प्रतिदिन **1.90 USD** (क्रय शक्ति समता — PPP; अद्यतन 2.15 USD) से कम पर जीवन-यापन को अत्यधिक गरीबी माना जाता है।\n- **चीन और दक्षिण-पूर्व एशिया:** तीव्र आर्थिक विकास और मानव संसाधन (शिक्षा-स्वास्थ्य) में भारी निवेश से चीन में अत्यधिक गरीबी तेजी से घटकर लगभग शून्य के करीब पहुँच गई।\n- **दक्षिण एशिया (भारत, बांग्लादेश, नेपाल):** पिछले दो दशकों में गरीबी अनुपात में तेज गिरावट आई है, जबकि **उप-सहारा अफ्रीका (Sub-Saharan Africa)** में गरीबी अभी भी सबसे बड़ी वैश्विक चुनौती है।\n\n### गरीबी-निरोधी कार्यक्रमों की 3 प्रमुख सीमाएँ\n1. उचित कार्यान्वयन और सही लाभार्थियों के लक्ष्यीकरण की कमी।\n2. योजनाओं का आपसी दोहराव (Overlapping) और कागजी जटिलता।\n3. सुदूर ग्रामीण इलाकों में जागरूकता की कमी (जिसे अब आधार-DBT और जीविका ने काफी हद तक सुधारा है)।",
    "concept_md_en": "### Global Poverty Trends (China vs South Asia & Sub-Saharan Africa)\n- **World Bank Benchmark:** Uses a uniform international line of **1.90 USD PPP per person per day** (recently updated to 2.15 USD) to compare nations.\n- **China & Southeast Asia:** Rapid economic growth plus massive human capital investment slashed extreme poverty dramatically.\n- **South Asia vs Sub-Saharan Africa:** India and neighbours achieved sharp poverty reductions, while **Sub-Saharan Africa** remains the region with the highest concentration of extreme poverty.\n\n### Three Limitations of Anti-Poverty Programmes\n1. Weak implementation and imperfect targeting of deserving families.\n2. Overlapping schemes creating administrative leakage.\n3. Lack of awareness in remote villages (now significantly reduced via Direct Benefit Transfer and SHG mobilization).",
    "exam_tip_hi": "याद रखें: **आर्थिक संवृद्धि (Economic Growth)** और **गरीबी उन्मूलन** के बीच सीधा घना संबंध है — आर्थिक वृद्धि अवसर बढ़ाती है और शिक्षा-स्वास्थ्य में निवेश के लिए धन जुटाती है!",
    "exam_tip_en": "Strong link: **Economic Growth** widens opportunities and provides public funds for education, health, and targeted anti-poverty schemes!",
    "glossary_terms": [
      {
        "term_hi": "मानवीय गरीबी (Human Poverty)",
        "term_en": "Human Poverty",
        "pronunciation_hi": "मा-न-वी-य ग-री-बी",
        "definition_hi": "केवल न्यूनतम भोजन-आय नहीं, बल्कि शिक्षा, स्वास्थ्य, आश्रय, रोजगार सुरक्षा, आत्मविश्वास और जाति-लिंग समानता का अभाव।",
        "definition_en": "Broader deprivation beyond minimum income, covering education, health, shelter, job security, and dignity."
      },
      {
        "term_hi": "एन.एस.एस.ओ. (NSSO)",
        "term_en": "National Sample Survey Organisation",
        "pronunciation_hi": "रा-ष्ट्री-य प्र-ति-द-र्श स-र्वे-क्ष-ण सं-ग-ठ-न",
        "definition_hi": "भारत में प्रत्येक 5 वर्ष पर उपभोग व्यय व गरीबी रेखा का प्रतिदर्श सर्वेक्षण करने वाली केंद्रीय सांख्यिकीय संस्था।",
        "definition_en": "National statistical body conducting five-yearly sample surveys to estimate consumption and poverty lines."
      }
    ],
    "quick_check": {
      "q_hi": "संयुक्त राष्ट्र के सतत विकास लक्ष्य (SDG-1) के अनुसार किस वर्ष तक विश्व से हर प्रकार की गरीबी समाप्त करने का लक्ष्य रखा गया है?",
      "q_en": "By which year does UN Sustainable Development Goal 1 (SDG-1) aim to end poverty in all its forms?",
      "answer_hi": "वर्ष **2030** तक।",
      "answer_en": "By the year **2030**."
    }
  },
  {
    "id": "sst9-12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 अर्थशास्त्र के \"गरीबी: एक चुनौती\" और \"बेरोज़गारी\" से जुड़े सभी पाठ्यपुस्तक प्रश्नों के प्रमाणित और सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Complete standard answers to SCERT Bihar Class 9 Economics exercises on Poverty and Unemployment are organized below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 12)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 12)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारत में गरीबी रेखा का आकलन किस संस्था द्वारा किया जाता है?",
            "राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO) के सर्वेक्षण आधार पर (अब नीति आयोग)।"
          ],
          "cells_en": [
            "Which agency conducts sample surveys for India’s poverty line?",
            "National Sample Survey Organisation (NSSO) (with NITI Aayog MPI)."
          ]
        },
        {
          "cells_hi": [
            "ग्रामीण क्षेत्र में कैलोरी आवश्यकता शहरी क्षेत्र से अधिक क्यों है?",
            "क्योंकि गाँवों में कृषि और मजदूरी में अधिक शारीरिक श्रम करना पड़ता है (2400 बनाम 2100)।"
          ],
          "cells_en": [
            "Why is the rural calorie norm higher than the urban norm?",
            "Rural people perform heavier physical farm work (2400 vs 2100 kcal)."
          ]
        },
        {
          "cells_hi": [
            "मनरेगा (MGNREGA) अधिनियम किस वर्ष पारित हुआ था?",
            "सितम्बर 2005 में (2 फरवरी 2006 से लागू)।"
          ],
          "cells_en": [
            "In which year was the MGNREGA Act passed?",
            "September 2005 (launched on 2 February 2006)."
          ]
        },
        {
          "cells_hi": [
            "मनरेगा में महिलाओं के लिए कितना रोजगार आरक्षित है?",
            "कुल रोजगार का कम से कम एक-तिहाई (33%) भाग।"
          ],
          "cells_en": [
            "What share of MGNREGA jobs is reserved for women?",
            "At least one-third (33%) of total employment."
          ]
        },
        {
          "cells_hi": [
            "अंत्योदय अन्न योजना (AAY) कब प्रारंभ की गई थी?",
            "दिसम्बर 2000 में (गरीबों में भी सबसे गरीब परिवारों के लिए)।"
          ],
          "cells_en": [
            "When was the Antyodaya Anna Yojana (AAY) launched?",
            "December 2000 (for the poorest of the poor households)."
          ]
        },
        {
          "cells_hi": [
            "\"जीविका\" (JEEViKA) कार्यक्रम बिहार में किस वर्ग के उत्थान हेतु प्रसिद्ध है?",
            "ग्रामीण महिलाओं के स्वयं सहायता समूहों (SHG) द्वारा स्वरोजगार एवं गरीबी उन्मूलन हेतु।"
          ],
          "cells_en": [
            "For whom is Bihar’s JEEViKA programme famous?",
            "Empowering rural women via Self-Help Groups (SHGs) for livelihoods and poverty reduction."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: भारत में गरीबी रेखा का आकलन कैसे किया जाता है?**\n- **उत्तर:** भारत में गरीबी रेखा तय करने के लिए जीवन निर्वाह हेतु आवश्यक न्यूनतम खाद्य (अनाज, दाल, दूध, सब्जी), कपड़ा, ईंधन, शिक्षा और चिकित्सा की मात्रा को उनकी कीमतों से गुणा किया जाता है। खाद्य आवश्यकता का आधार **ग्रामीण 2400 कैलोरी** और **शहरी 2100 कैलोरी** प्रति व्यक्ति प्रतिदिन रखा गया है। NSSO हर 5 वर्ष पर सर्वेक्षण कर इसे अद्यतन करता है।\n\n**प्रश्न 2: क्या आपको लगता है कि गरीबी आकलन का वर्तमान तरीका सही है? \"मानवीय गरीबी\" क्यों बेहतर अवधारणा है?**\n- **उत्तर:** केवल आय या कैलोरी पर आधारित तरीका \"न्यूनतम जीवन निर्वाह स्तर\" मापता है, \"उचित जीवन स्तर\" नहीं। इसलिए सामाजिक वैज्ञानिक **मानवीय गरीबी (Human Poverty)** पर जोर देते हैं जिसमें शिक्षा, स्वास्थ्य, पक्का आवास, स्वच्छ जल, रोजगार सुरक्षा और सामाजिक सम्मान भी शामिल हैं।\n\n**प्रश्न 3: भारत में गरीबी के तीन प्रमुख कारण स्पष्ट करें।**\n- **उत्तर:** (1) ब्रिटिश औपनिवेशिक नीतियों से हस्तशिल्प का विनाश व धीमी आर्थिक वृद्धि, (2) उच्च जनसंख्या वृद्धि दर और सीमित औद्योगिक रोजगार, तथा (3) भूमि का असमान वितरण एवं सामाजिक खर्चों हेतु ऊँचे ब्याज का कर्जजाल।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: How is the poverty line estimated in India?**\n- **Answer:** Minimum physical quantities of food, clothing, fuel, education, and healthcare are multiplied by prevailing prices. Food needs follow the **2400 kcal rural** and **2100 kcal urban** daily norms, revised periodically through five-yearly **NSSO** surveys.\n\n**Q2: Why is \"Human Poverty\" broader than the traditional poverty line?**\n- **Answer:** The traditional poverty line captures only bare subsistence, not a reasonable standard of living. **Human Poverty** broadens the lens to include education, shelter, healthcare, job security, and freedom from caste/gender discrimination.\n\n**Q3: Explain three key causes of poverty in India.**\n- **Answer:** (1) Colonial ruin of traditional crafts and low historical growth, (2) high population growth paired with inadequate non-farm jobs, and (3) unequal land ownership plus high-interest rural debt.",
    "exam_tip_hi": "ध्यान दें: **2000** वर्ष में दो महत्वपूर्ण योजनाएँ शुरू हुईं — **PMGY (प्रधानमंत्री ग्रामोदय योजना)** और **AAY (अंत्योदय अन्न योजना)**!",
    "exam_tip_en": "Easy year pair: Both **PMGY** and **AAY (Antyodaya Anna Yojana)** were launched in the year **2000**!",
    "glossary_terms": [
      {
        "term_hi": "अंत्योदय अन्न योजना (AAY)",
        "term_en": "Antyodaya Anna Yojana (AAY)",
        "pronunciation_hi": "अं-त्यो-द-य अ-न्न यो-ज-ना",
        "definition_hi": "दिसम्बर 2000 में शुरू योजना जिसके तहत गरीबों में सबसे गरीब (अंत्योदय) परिवारों को प्रति माह 35 किग्रा अत्यंत सस्ता अनाज मिलता है।",
        "definition_en": "Launched in Dec 2000 providing 35 kg/month heavily subsidized food grains to the poorest of the poor families."
      },
      {
        "term_hi": "बहुआयामी गरीबी सूचकांक (MPI)",
        "term_en": "Multidimensional Poverty Index (MPI)",
        "pronunciation_hi": "ब-हु-आ-या-मी ग-री-बी सू-च-कां-क",
        "definition_hi": "आय के अतिरिक्त स्वास्थ्य, शिक्षा और जीवन स्तर (बिजली, आवास, स्वच्छ जल, रसोई गैस) के 12 संकेतकों पर आधारित आधुनिक गरीबी मापन।",
        "definition_en": "Modern poverty measure tracking health, education, and living-standard indicators beyond cash income."
      }
    ],
    "quick_check": {
      "q_hi": "स्वर्णजयंती ग्राम स्वरोजगार योजना (SGSY — 1999) में गरीब परिवारों को किस प्रकार के समूहों में संगठित किया जाता है?",
      "q_en": "Under SGSY (1999), poor families are organized into what type of local groups?",
      "answer_hi": "**स्वयं सहायता समूहों (Self-Help Groups — SHGs)** में।",
      "answer_en": "**Self-Help Groups (SHGs)**."
    }
  },
  {
    "id": "sst9-12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "कैलोरी मानदंड (2400/2100), मनरेगा (2005), असुरक्षित वर्ग और बिहार की जीविका — इन चार विषयों से कक्षा 9 की वार्षिक परीक्षा में प्रश्न आना लगभग तय रहता है!",
    "analogy_en": "Calorie norms (2400/2100), MGNREGA (2005), vulnerable groups, and Bihar’s JEEViKA are virtual guarantees in the Class 9 annual exam!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 12)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 12)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "ग्रामीण व शहरी भारत के लिए दैनिक कैलोरी मानक क्या है?",
            "1M",
            "ग्रामीण: 2400 कैलोरी/दिन · शहरी: 2100 कैलोरी/दिन।"
          ],
          "cells_en": [
            "1",
            "What are rural and urban daily calorie norms in India?",
            "1M",
            "Rural: 2400 kcal/day · Urban: 2100 kcal/day."
          ]
        },
        {
          "cells_hi": [
            "2",
            "मनरेगा (2005) के तहत कितने दिन के रोजगार की गारंटी है?",
            "1M",
            "प्रति ग्रामीण परिवार वर्ष में 100 दिन (1/3 महिला आरक्षण)।"
          ],
          "cells_en": [
            "2",
            "How many days of work does MGNREGA (2005) guarantee?",
            "1M",
            "100 days/year per rural household (1/3rd for women)."
          ]
        },
        {
          "cells_hi": [
            "3",
            "सामाजिक अपवर्जन (Social Exclusion) क्या है?",
            "2M",
            "गरीबों को बेहतर परिवेश, शिक्षा, स्वास्थ्य व समान सामाजिक अवसरों से वंचित रहना।"
          ],
          "cells_en": [
            "3",
            "Define Social Exclusion.",
            "2M",
            "Living in poor surroundings excluded from equal social facilities and opportunities."
          ]
        },
        {
          "cells_hi": [
            "4",
            "बिहार में गरीबी घटाने में \"जीविका\" की दो उपलब्धियाँ लिखें।",
            "2M",
            "महिला SHG को सस्ता बैंक ऋण (महाजन से मुक्ति) व स्वरोजगार से घरेलू आय में वृद्धि।"
          ],
          "cells_en": [
            "4",
            "State two gains of JEEViKA in reducing poverty in Bihar.",
            "2M",
            "Low-interest bank credit to women SHGs freeing families from moneylenders + higher income."
          ]
        },
        {
          "cells_hi": [
            "5",
            "भारत में गरीबी के प्रमुख कारण एवं सरकार की दो-आयामी रणनीति लिखें।",
            "5M",
            "5 कारण (औपनिवेशिक, जनसंख्या, भूमि, उद्योग, कर्ज) + आर्थिक संवृद्धि व मनरेगा/जीविका/AAY।"
          ],
          "cells_en": [
            "5",
            "Explain root causes of poverty and India’s two-pronged strategy.",
            "5M",
            "5 causes + Economic Growth & targeted schemes (MGNREGA/JEEViKA/AAY)."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: एक गरीब परिवार के भीतर भी \"गरीबों में सबसे गरीब\" किन्हें कहा गया है और क्यों?**\n- **उत्तर:** एक गरीब परिवार में भी **महिलाओं, वृद्धों और बच्चियों** को \"गरीबों में सबसे गरीब\" कहा जाता है, क्योंकि संसाधनों की कमी होने पर उन्हें अक्सर पौष्टिक भोजन, शिक्षा और समय पर चिकित्सा सुविधा में सबसे कम हिस्सा मिलता है।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- **मनरेगा (2005) व लक्षित योजनाओं** पर दीर्घ उत्तर में: 2005 अधिनियम, 100 दिन गारंटी, 1/3 महिला आरक्षण, 15 दिन बेरोज़गारी भत्ता, PMRY/SGSY/AAY तथा बिहार की **जीविका (SHG)** जोड़ने पर पूरे 5 अंक निश्चित मिलते हैं।",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: Who are called the \"poorest of the poor\" even within a poor household, and why?**\n- **Answer:** **Women, elderly members, and female infants** are called the poorest of the poor because during resource scarcity they systematically receive unequal access to nutritious food, education, and healthcare.\n\n### Model 5-Mark Answer Strategy\n- Combine MGNREGA’s 4 pillars (2005, 100 days, 1/3rd women, 15-day allowance) with PMRY/SGSY/AAY and Bihar’s **JEEViKA SHGs** for a guaranteed 5/5 score.",
    "exam_tip_hi": "परीक्षा में \"बेरोज़गारी और गरीबी का संबंध\" आए तो एक पंक्ति जरूर लिखें: **बेरोज़गारी -> आय का अभाव -> गरीबी -> शिक्षा-स्वास्थ्य में कमी -> पुनः बेरोज़गारी (दुष्चक्र)**!",
    "exam_tip_en": "Write this crisp chain for Poverty-Unemployment questions: **Unemployment -> No Income -> Poverty -> Poor Health/Education -> Unemployment (Vicious Cycle)**!",
    "glossary_terms": [
      {
        "term_hi": "पी.एम.आर.वाई. (PMRY 1993)",
        "term_en": "Prime Minister Rozgar Yojana",
        "pronunciation_hi": "प्र-धा-न-मं-त्री रो-ज-गा-र यो-ज-ना",
        "definition_hi": "1993 में शुरू स्वरोजगार योजना जिसका उद्देश्य ग्रामीण व छोटे शहरों के शिक्षित बेरोज़गार युवाओं को लघु व्यवसाय शुरू करने में मदद करना है।",
        "definition_en": "1993 scheme assisting educated unemployed youth in rural areas and small towns to set up small enterprises."
      },
      {
        "term_hi": "प्रत्यक्ष लाभ अंतरण (DBT)",
        "term_en": "Direct Benefit Transfer (DBT)",
        "pronunciation_hi": "प्र-त्य-क्ष ला-भ अं-त-र-ण",
        "definition_hi": "बिचौलियों को हटाकर सरकारी मजदूरी, छात्रवृत्ति या सब्सिडी सीधे लाभार्थी के बैंक खाते में भेजने की पारदर्शी प्रणाली।",
        "definition_en": "Transparent transfer of wages, scholarships, or subsidies straight into beneficiaries’ bank accounts without middlemen."
      }
    ],
    "quick_check": {
      "q_hi": "प्रधानमंत्री रोजगार योजना (PMRY) किस वर्ष शुरू हुई थी और इसका मुख्य लक्ष्य वर्ग कौन था?",
      "q_en": "When was PMRY launched and who was its primary target group?",
      "answer_hi": "वर्ष **1993** में — ग्रामीण व छोटे शहरों के **शिक्षित बेरोज़गार युवाओं** के स्वरोजगार हेतु।",
      "answer_en": "In **1993** — targeting **educated unemployed youth** in rural areas and small towns."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "2400 / 2100 कैलोरी",
      "fact_hi": "गरीबी रेखा खाद्य मानक: ग्रामीण 2400 कैलोरी/दिन (अधिक शारीरिक श्रम) · शहरी 2100 कैलोरी/दिन।",
      "fact_en": "Poverty line calorie norms: Rural 2400 kcal/day · Urban 2100 kcal/day."
    },
    {
      "tag": "NSSO (5 वर्ष)",
      "fact_hi": "राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO) हर 5 वर्ष पर उपभोग सर्वेक्षण द्वारा गरीबी रेखा का आकलन करता है।",
      "fact_en": "NSSO conducts five-yearly sample surveys to estimate India’s poverty line."
    },
    {
      "tag": "MGNREGA (2005)",
      "fact_hi": "100 दिन रोजगार गारंटी · 1/3 महिला आरक्षण · 15 दिन में काम न मिले तो बेरोज़गारी भत्ता।",
      "fact_en": "100 days guaranteed rural work · 1/3rd women quota · 15-day unemployment allowance."
    },
    {
      "tag": "1993 / 1995 / 1999 / 2000",
      "fact_hi": "1993: PMRY · 1995: REGP · 1999: SGSY (SHG) · 2000: PMGY व अंत्योदय अन्न योजना (AAY)।",
      "fact_en": "1993: PMRY · 1995: REGP · 1999: SGSY (SHGs) · 2000: PMGY & AAY."
    },
    {
      "tag": "जीविका (बिहार)",
      "fact_hi": "1.3 करोड़+ ग्रामीण महिलाओं को स्वयं सहायता समूहों (SHG) के माध्यम से सस्ता बैंक ऋण व स्वरोजगार।",
      "fact_en": "Bihar’s JEEViKA empowers 1.3 crore+ rural women via Self-Help Groups and bank credit."
    },
    {
      "tag": "SDG-1 (2030)",
      "fact_hi": "संयुक्त राष्ट्र लक्ष्य: 2030 तक विश्व से हर रूप में गरीबी का अंत; विश्व बैंक मानक: 1.90 USD PPP/दिन।",
      "fact_en": "UN SDG-1 targets ending poverty by 2030; World Bank standard: 1.90 USD PPP/day."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "ग्रामीण कैलोरी को 2100 और शहरी कैलोरी को 2400 लिख देना।",
      "mistake_en": "Swapping rural (2400) and urban (2100) calorie norms.",
      "fix_hi": "गाँव में शारीरिक श्रम अधिक होता है, इसलिए **ग्रामीण = 2400 कैलोरी** और **शहरी = 2100 कैलोरी** है।",
      "fix_en": "Heavier farm labour in villages requires **Rural = 2400 kcal** and **Urban = 2100 kcal**."
    },
    {
      "mistake_hi": "मनरेगा में गारंटीकृत रोजगार के दिन 100 की जगह 150 या 365 लिख देना।",
      "mistake_en": "Writing 150 or 365 days instead of 100 days for MGNREGA.",
      "fix_hi": "मनरेगा अधिनियम 2005 में सामान्य ग्रामीण परिवार हेतु **100 दिनों** के रोजगार की कानूनी गारंटी है।",
      "fix_en": "MGNREGA (2005) legally guarantees **100 days** of annual rural wage employment per household."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "गरीबी रेखा (2400/2100 कैलोरी), NSSO व सामाजिक अपवर्जन/असुरक्षा",
      "topic_en": "Poverty Line (2400/2100 kcal), NSSO & Social Exclusion",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मनरेगा (2005), बिहार की जीविका (SHG) एवं गरीबी के कारण/उपाय",
      "topic_en": "MGNREGA (2005), Bihar JEEViKA SHGs & Causes/Remedies",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 8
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
  'bseb-9-sst-ch12',
  3,
  'छात्र गरीबी रेखा (2400/2100 कैलोरी), सामाजिक अपवर्जन व असुरक्षा की अवधारणा को स्पष्ट कर सकेंगे, भारत व बिहार में गरीबी के कारणों का विश्लेषण कर सकेंगे तथा मनरेगा (2005) व जीविका के प्रभाव का मूल्यांकन कर सकेंगे।',
  'Students will explain the poverty line (2400/2100 kcal), social exclusion/vulnerability, root causes of poverty, and evaluate MGNREGA (2005) and Bihar’s JEEViKA SHGs.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "गरीबी के आयाम: रामसरन-लक्खा सिंह कहानी, 2400/2100 कैलोरी व सामाजिक अपवर्जन",
    "phase_en": "Faces of Poverty, 2400/2100 Calorie Norms & Social Exclusion",
    "teacher_action_hi": "ब्लैकबोर्ड पर ग्रामीण (2400 कैलोरी, 816 रुपये) और शहरी (2100 कैलोरी, 1000 रुपये) की तुलना करें और समझाएँ कि शहर में कम कैलोरी पर अधिक पैसा क्यों तय हुआ।",
    "teacher_action_en": "Compare Rural (2400 kcal, Rs 816) vs Urban (2100 kcal, Rs 1000) norms on the board, explaining why urban living costs raise the cash line.",
    "student_check_hi": "पूछें: \"गाँव में 2400 कैलोरी क्यों चाहिए?\" व \"गरीबी रेखा सर्वेक्षण कौन-सी संस्था करती है?\"",
    "student_check_en": "Check: Why do rural workers need 2400 kcal? Which body conducts poverty line surveys?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "असुरक्षित वर्ग, अंतर-राज्यीय सफलता मॉडल व गरीबी के 5 मूल कारण",
    "phase_en": "Vulnerable Groups, State Success Models & 5 Causes of Poverty",
    "teacher_action_hi": "केरल, पंजाब-हरियाणा, पश्चिम बंगाल और तमिलनाडु के चार सफल मॉडल बोर्ड पर लिखें और बिहार के संदर्भ में गरीबी के 5 कारणों पर चर्चा करें।",
    "teacher_action_en": "Map the 4 state success stories (Kerala, Punjab, Bengal, Tamil Nadu) and discuss the 5 historical/economic causes of poverty in Bihar.",
    "student_check_hi": "पूछें: \"गरीब परिवार के भीतर भी गरीबों में सबसे गरीब कौन माने जाते हैं?\"",
    "student_check_en": "Ask: Who are termed the \"poorest of the poor\" within a poor household?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "मनरेगा (2005), बिहार की जीविका (SHG) व मानवीय गरीबी उन्मूलन",
    "phase_en": "MGNREGA (2005), Bihar JEEViKA SHGs & Human Poverty",
    "teacher_action_hi": "मनरेगा के 4 मुख्य नियम (2005, 100 दिन, 1/3 महिला, 15 दिन भत्ता) सस्वर दोहराएँ। गाँव की जीविका दीदियों के वास्तविक अनुभवों से SHG मॉडल समझाएँ।",
    "teacher_action_en": "Lead choral recall of MGNREGA’s 4 numbers (2005, 100 days, 1/3rd women, 15 days) and relate SHG finance to local Bihar JEEViKA Didis.",
    "student_check_hi": "छात्र 1993 PMRY, 1999 SGSY, 2000 AAY और 2005 MGNREGA का सही मिलान कॉपी में करें।",
    "student_check_en": "Students match 1993 PMRY, 1999 SGSY, 2000 AAY, and 2005 MGNREGA in their notebooks."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: गरीबी — मापन, कारण और समाधान",
    "heading_en": "Blackboard Summary: Poverty — Norms, Causes & Remedies",
    "points_hi": [
      "कैलोरी मानदंड: ग्रामीण 2400 कैलोरी/दिन | शहरी 2100 कैलोरी/दिन | सर्वेक्षण: NSSO (5 वर्ष)",
      "राज्य मॉडल: केरल (मानव विकास), पंजाब (हरित क्रांति), बंगाल (भूमि सुधार), तमिलनाडु (PDS)",
      "मनरेगा (2005): 100 दिन कानूनी रोजगार + 1/3 महिला आरक्षण + 15 दिन में काम न मिले तो भत्ता",
      "बिहार विशेष: जीविका SHG दीदियाँ (महाजन से मुक्ति), कुशल युवा कार्यक्रम व छात्र क्रेडिट कार्ड"
    ],
    "points_en": [
      "Calorie Norms: Rural 2400 kcal/day | Urban 2100 kcal/day | Survey: NSSO (5 yrs)",
      "State Models: Kerala (Human Dev), Punjab (Green Rev), Bengal (Land Reform), TN (PDS)",
      "MGNREGA (2005): 100 days work + 1/3rd women + 15-day unemployment allowance",
      "Bihar Spotlight: JEEViKA Women SHGs, Kushal Yuva Programme & Student Credit Card"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"ग्राम पंचायत गरीबी उन्मूलन योजना बैठक\"",
    "title_en": "Zero-Cost Activity: \"Gram Panchayat Anti-Poverty Planning Sabha\"",
    "materials_hi": "केवल ब्लैकबोर्ड, चॉक और छात्र कॉपी",
    "materials_en": "Blackboard, chalk, and student notebooks",
    "steps_hi": "कक्षा को 4 समितियों (मनरेगा समिति, जीविका महिला समिति, शिक्षा-कौशल समिति, राशन PDS समिति) में बाँटें। प्रत्येक समिति 3 मिनट में बताए कि वह अपने गाँव के 5 गरीब परिवारों को गरीबी रेखा से ऊपर कैसे उठाएगी।",
    "steps_en": "Divide class into 4 committees (MGNREGA, JEEViKA SHG, Education-Skill, PDS). Each presents a 3-minute village action plan to lift 5 poor families above the poverty line."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "PMRY (1993), REGP (1995), SGSY (1999), PMGY/AAY (2000) और MGNREGA (2005) — सभी के पूरे नाम, वर्ष और मुख्य उद्देश्य लिखें।",
    "task_en": "Write the full names, launch years, and core goals of PMRY, REGP, SGSY, PMGY, AAY, and MGNREGA."
  },
  {
    "level": "BOARD",
    "task_hi": "मनरेगा (2005) की 4 प्रमुख विशेषताएँ तथा ग्रामीण बनाम शहरी कैलोरी मानदंड का अंतर लिखें।",
    "task_en": "Write 4 key features of MGNREGA (2005) and explain why rural and urban calorie norms differ."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव या पड़ोस की किसी \"जीविका दीदी\" से बातचीत कर 5 बिंदुओं में लिखें कि स्वयं सहायता समूह ने उनके परिवार की आय कैसे बढ़ाई।",
    "task_en": "Interview a local JEEViKA Didi or SHG member and write 5 points on how SHG credit improved household income."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि शहर में जीवन अधिक आधुनिक है इसलिए शहरी लोगों को अधिक कैलोरी (2400) चाहिए।",
    "misconception_en": "Students assume urban people need more calories (2400) because cities are costlier.",
    "correction_hi": "कैलोरी शारीरिक मेहनत पर निर्भर करती है — गाँव के खेत मजदूर अधिक शारीरिक श्रम करते हैं, अतः **ग्रामीण = 2400** और **शहरी = 2100 कैलोरी** है।",
    "correction_en": "Calories depend on physical labour — rural workers do heavier manual work, so **Rural = 2400 kcal** and **Urban = 2100 kcal**."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि गरीबी का अर्थ केवल जेब में पैसे की कमी है।",
    "misconception_en": "Students assume poverty means solely low cash income.",
    "correction_hi": "मानवीय गरीबी (Human Poverty) में शिक्षा, स्वास्थ्य, स्वच्छ जल, पक्का आवास, सामाजिक सम्मान और अवसर की समानता भी शामिल है।",
    "correction_en": "Human Poverty encompasses education, healthcare, clean water, housing, dignity, and equal opportunity."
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
    '10000032-0012-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch12', 'गरीबी रेखा व कैलोरी मानदंड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'भारत में ग्रामीण व शहरी कैलोरी मानक, NSSO और विश्व बैंक मानक दोहराएँ।',
    'Recall rural/urban calorie norms, NSSO, and the World Bank global poverty line.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ग्रामीण कैलोरी · शहरी कैलोरी · सर्वेक्षण संस्था (अवधि) · विश्व बैंक मानक — तुरंत बोलें!",
  "front_en": "State rural calories, urban calories, survey agency & interval, and World Bank benchmark!",
  "back_hi": "ग्रामीण: 2400 कैलोरी/दिन (अधिक शारीरिक श्रम) | शहरी: 2100 कैलोरी/दिन | सर्वेक्षण: NSSO (हर 5 वर्ष) | विश्व बैंक अंतर्राष्ट्रीय मानक: 1.90 USD PPP प्रति व्यक्ति प्रतिदिन।",
  "back_en": "Rural: 2400 kcal/day | Urban: 2100 kcal/day | Survey: NSSO (every 5 years) | World Bank standard: 1.90 USD PPP/person/day.",
  "pronunciation_hi": "चौ-बी-स सौ कै-लो-री · इ-क्की-स सौ कै-लो-री · ए-न ए-स ए-स ओ",
  "mnemonic_hi": "गाँव में मेहनत ज्यादा = 2400 | शहर में कम = 2100 | 5 साल में NSSO!",
  "mnemonic_en": "Rural = 2400 kcal (farm work) | Urban = 2100 kcal | NSSO every 5 yrs!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch12', 'मनरेगा (2005) व जीविका बिहार', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'मनरेगा (2005) के चारों मुख्य नियम और बिहार की जीविका योजना याद करें।',
    'Recall the 4 core provisions of MGNREGA (2005) and Bihar’s JEEViKA programme.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मनरेगा (2005): गारंटी दिन · महिला आरक्षण · बेरोज़गारी भत्ता सीमा + बिहार जीविका का मुख्य कार्य बताएँ!",
  "front_en": "Recall MGNREGA (2005) guaranteed days, women’s quota, allowance limit & Bihar JEEViKA’s role!",
  "back_hi": "मनरेगा (2005): प्रति ग्रामीण परिवार 100 दिन रोजगार गारंटी · 1/3 (33%) महिला आरक्षण · 15 दिन में काम न मिले तो बेरोज़गारी भत्ता | जीविका बिहार: ग्रामीण महिलाओं के स्वयं सहायता समूह (SHG) को सस्ता बैंक ऋण व स्वरोजगार।",
  "back_en": "MGNREGA (2005): 100 days/year per rural household · 1/3rd women reservation · 15-day unemployment allowance | Bihar JEEViKA: Rural women SHGs with affordable bank credit & livelihoods.",
  "pronunciation_hi": "म-न-रे-गा · जी-वि-का · स्व-यं स-हा-य-ता स-मू-ह",
  "mnemonic_hi": "कोड: 2005 — 100 दिन — 1/3 महिला — 15 दिन भत्ता!",
  "mnemonic_en": "Code: 2005 — 100 days — 1/3rd women — 15-day allowance!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch12', 'गरीबी-निरोधी योजनाएँ व वर्ष मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रमुख गरीबी-निरोधी योजनाओं (स्तंभ A) को उनके सही प्रारंभ वर्ष (स्तंभ B) से मिलाएँ:',
    'Match the major anti-poverty programmes (Column A) with their launch years (Column B):',
    NULL, NULL,
    'PMRY 1993, SGSY 1999, अंत्योदय अन्न योजना 2000 और मनरेगा 2005 में प्रारंभ हुई।', 'Link PMRY 1993, SGSY 1999, AAY 2000, and MGNREGA 2005.',
    'PMRY (1993), SGSY (1999), अंत्योदय अन्न योजना AAY (2000) और मनरेगा MGNREGA (2005)।', 'PMRY -> 1993; SGSY -> 1999; AAY -> 2000; MGNREGA -> 2005.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "योजनाओं और प्रारंभ वर्षों का सही मिलान करें",
  "instruction_en": "Match each anti-poverty scheme with its launch year",
  "pairs": [
    {
      "id": "sst9-12-m1",
      "left_hi": "प्रधानमंत्री रोजगार योजना (PMRY)",
      "left_en": "Prime Minister Rozgar Yojana (PMRY)",
      "right_hi": "वर्ष 1993",
      "right_en": "Year 1993"
    },
    {
      "id": "sst9-12-m2",
      "left_hi": "स्वर्णजयंती ग्राम स्वरोजगार योजना (SGSY)",
      "left_en": "Swarnajayanti Gram Swarozgar Yojana (SGSY)",
      "right_hi": "वर्ष 1999",
      "right_en": "Year 1999"
    },
    {
      "id": "sst9-12-m3",
      "left_hi": "अंत्योदय अन्न योजना (AAY)",
      "left_en": "Antyodaya Anna Yojana (AAY)",
      "right_hi": "वर्ष 2000",
      "right_en": "Year 2000"
    },
    {
      "id": "sst9-12-m4",
      "left_hi": "महात्मा गाँधी नरेगा (MGNREGA)",
      "left_en": "MGNREGA Act",
      "right_hi": "वर्ष 2005",
      "right_en": "Year 2005"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch12', 'मनरेगा 100 दिन गारंटी वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'मनरेगा (2005) के मुख्य उद्देश्य पर सटीक तथ्य वाक्य सजाएँ:',
    'Assemble the core fact sentence on MGNREGA (2005):',
    NULL, NULL,
    '"मनरेगा अधिनियम 2005" से शुरू कर "गारंटी देता है" पर समाप्त करें।', 'Start with "मनरेगा अधिनियम 2005" and finish with "गारंटी देता है".',
    'मनरेगा अधिनियम 2005 ग्रामीण परिवारों को 100 दिनों के रोजगार की गारंटी देता है।', 'The MGNREGA Act 2005 guarantees 100 days of employment to rural households.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मनरेगा (2005) की रोजगार गारंटी का वाक्य क्रमबद्ध करें",
  "prompt_en": "Order the legal guarantee sentence of MGNREGA (2005)",
  "grammar_formula": "मनरेगा अधिनियम 2005 + ग्रामीण परिवारों को + 100 दिनों के + रोजगार की + गारंटी देता है",
  "tokens": [
    "मनरेगा अधिनियम 2005",
    "ग्रामीण परिवारों को",
    "100 दिनों के",
    "रोजगार की",
    "गारंटी देता है"
  ],
  "distractors": [
    "शहरी उद्योगों को",
    "365 दिनों के"
  ],
  "correct_sentence": "मनरेगा अधिनियम 2005 ग्रामीण परिवारों को 100 दिनों के रोजगार की गारंटी देता है",
  "pronunciation_hi": "म-न-रे-गा अ-धि-नि-य-म दो ह-जा-र पाँ-च ग्रा-मी-ण प-रि-वा-रों को सौ दि-नों के रो-ज-गा-र की गा-रं-टी दे-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch12', 'ग्रामीण व शहरी कैलोरी वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'भारत के ग्रामीण और शहरी कैलोरी मानदंड पर सटीक वाक्य क्रमबद्ध करें:',
    'Construct the exact sentence on India’s rural and urban calorie norms:',
    NULL, NULL,
    '"भारत में गरीबी रेखा हेतु" से शुरू कर "निर्धारित है" पर समाप्त करें।', 'Start with "भारत में गरीबी रेखा हेतु" and end with "निर्धारित है".',
    'भारत में गरीबी रेखा हेतु ग्रामीण 2400 और शहरी 2100 कैलोरी निर्धारित है।', 'For India’s poverty line, 2400 rural and 2100 urban calories are prescribed.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भारत के कैलोरी मानदंड का सटीक वाक्य सजाएँ",
  "prompt_en": "Arrange the exact calorie norm sentence for India",
  "grammar_formula": "भारत में गरीबी रेखा हेतु + ग्रामीण 2400 + और शहरी 2100 + कैलोरी + निर्धारित है",
  "tokens": [
    "भारत में गरीबी रेखा हेतु",
    "ग्रामीण 2400",
    "और शहरी 2100",
    "कैलोरी",
    "निर्धारित है"
  ],
  "distractors": [
    "ग्रामीण 1500",
    "शहरी 3000"
  ],
  "correct_sentence": "भारत में गरीबी रेखा हेतु ग्रामीण 2400 और शहरी 2100 कैलोरी निर्धारित है",
  "pronunciation_hi": "भा-र-त में ग-री-बी रे-खा हे-तु ग्रा-मी-ण चौ-बी-स सौ औ-र श-ह-री इ-क्की-स सौ कै-लो-री नि-र्धा-रि-त है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch12', 'मनरेगा अधिकार एवं जीविका प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'गया (बिहार) के एक गाँव की भूमिहीन महिला मजदूर सुनैना देवी के पास मनरेगा जॉब कार्ड है। उन्होंने ग्राम पंचायत में लिखित आवेदन दिया, पर 18 दिन बीतने पर भी काम नहीं मिला और परिवार कर्ज में है। सुनैना देवी के लिए सबसे सही कानूनी व आर्थिक कदम क्या है?',
    'Sunaina Devi, a landless woman worker in a Gaya (Bihar) village with an MGNREGA Job Card, submitted a written work application yet received no work even after 18 days. What is her best legal and economic course of action?',
    NULL, NULL,
    'मनरेगा के 15-दिन बेरोज़गारी भत्ता नियम और बिहार की जीविका (SHG) से सस्ते बैंक ऋण का लाभ लें।', 'Invoke MGNREGA’s 15-day unemployment allowance right and join Bihar’s JEEViKA SHG for low-interest livelihood credit.',
    'मनरेगा अधिनियम 2005 के तहत 15 दिनों के भीतर काम न मिलने पर सुनैना देवी को दैनिक बेरोज़गारी भत्ता पाने का कानूनी अधिकार है। साथ ही वे गाँव के जीविका स्वयं सहायता समूह (SHG) से जुड़कर बिना महाजनी शोषण के सस्ता ऋण लेकर स्थायी स्वरोजगार शुरू कर सकती हैं।', 'Under MGNREGA (2005), Sunaina Devi is legally entitled to daily unemployment allowance since 15 days have passed; joining a Bihar JEEViKA SHG also unlocks low-interest bank credit for lasting livelihood.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "ग्रामीण रोजगार प्रयोगशाला: मनरेगा अधिकार + जीविका सशक्तिकरण",
  "scene_title_en": "Rural Livelihood Lab: MGNREGA Rights + JEEViKA Empowerment",
  "prompt_hi": "सुनैना देवी के लिए सबसे सशक्त कानूनी व आर्थिक विकल्प चुनें:",
  "prompt_en": "Select the most empowering legal and economic option for Sunaina Devi:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "स्थानीय साहूकार से 60% वार्षिक ब्याज पर कर्ज लेकर मनरेगा आवेदन वापस ले लेना",
      "label_en": "Borrow from a moneylender at 60% annual interest and withdraw the MGNREGA request"
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "मनरेगा अधिनियम 2005 के तहत 15 दिन बीतने पर कानूनी बेरोज़गारी भत्ता व काम की माँग करना तथा जीविका (SHG) से जुड़कर सस्ते बैंक ऋण से स्वरोजगार शुरू करना",
      "label_en": "Claim her legal MGNREGA unemployment allowance & guaranteed work (past 15 days) and join a Bihar JEEViKA SHG for affordable bank-backed self-employment"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "यह मानकर घर बैठ जाना कि महिलाओं को मनरेगा में काम नहीं मिलता",
      "label_en": "Stay home assuming women are excluded from MGNREGA jobs"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "अपने छोटे बच्चों की पढ़ाई छुड़वाकर उन्हें दिहाड़ी मजदूरी पर भेज देना",
      "label_en": "Pull her young children out of school to send them for daily-wage labour"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch12', 'ग्रामीण कैलोरी मानदंड', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत में गरीबी रेखा के निर्धारण हेतु ग्रामीण क्षेत्रों के लिए प्रति व्यक्ति प्रतिदिन न्यूनतम कितनी कैलोरी स्वीकृत है?',
    'What is the accepted minimum daily calorie requirement per person in rural India for determining the poverty line?',
    $json$[{"key":"A","text_hi":"2400 कैलोरी","text_en":"2400 calories"},{"key":"B","text_hi":"2100 कैलोरी","text_en":"2100 calories"},{"key":"C","text_hi":"1800 कैलोरी","text_en":"1800 calories"},{"key":"D","text_hi":"3000 कैलोरी","text_en":"3000 calories"}]$json$::jsonb, 'A',
    'ग्रामीण क्षेत्रों में अधिक शारीरिक श्रम के कारण यह शहरी मानक (2100) से 300 अधिक है।', '300 calories higher than the urban norm (2100) due to heavier rural manual work.',
    'भारत में ग्रामीण क्षेत्र हेतु 2400 कैलोरी तथा शहरी क्षेत्र हेतु 2100 कैलोरी प्रति व्यक्ति प्रतिदिन निर्धारित है।', 'Rural India’s norm is 2400 calories/day while urban India’s norm is 2100 calories/day.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch12', 'मनरेगा गारंटी दिन', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'महात्मा गाँधी राष्ट्रीय ग्रामीण रोजगार गारंटी अधिनियम (MGNREGA 2005) प्रत्येक ग्रामीण परिवार को एक वित्तीय वर्ष में कितने दिनों के सुनिश्चित रोजगार की गारंटी देता है?',
    'How many days of guaranteed wage employment per financial year does MGNREGA (2005) assure every rural household?',
    $json$[{"key":"A","text_hi":"50 दिन","text_en":"50 days"},{"key":"B","text_hi":"100 दिन","text_en":"100 days"},{"key":"C","text_hi":"200 दिन","text_en":"200 days"},{"key":"D","text_hi":"300 दिन","text_en":"300 days"}]$json$::jsonb, 'B',
    'एक शतक (100) दिनों का सुनिश्चित अकुशल ग्रामीण रोजगार।', 'One hundred days of guaranteed rural wage work.',
    'मनरेगा (2005) प्रत्येक ग्रामीण परिवार को वर्ष में 100 दिनों के रोजगार की कानूनी गारंटी देता है।', 'MGNREGA (2005) guarantees 100 days of annual wage employment per rural household.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch12', 'गरीबी सर्वेक्षण संस्था (NSSO)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत में गरीबी रेखा के आकलन हेतु प्रत्येक 5 वर्ष पर उपभोग व्यय का प्रतिदर्श सर्वेक्षण किस संस्था द्वारा किया जाता है?',
    'Which organization conducts five-yearly sample surveys in India to estimate the poverty line?',
    $json$[{"key":"A","text_hi":"भारतीय रिजर्व बैंक (RBI)","text_en":"Reserve Bank of India (RBI)"},{"key":"B","text_hi":"भारत निर्वाचन आयोग (ECI)","text_en":"Election Commission of India (ECI)"},{"key":"C","text_hi":"राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO)","text_en":"National Sample Survey Organisation (NSSO)"},{"key":"D","text_hi":"भारतीय खाद्य निगम (FCI)","text_en":"Food Corporation of India (FCI)"}]$json$::jsonb, 'C',
    'यह भारत का राष्ट्रीय सांख्यिकीय प्रतिदर्श (Sample) सर्वेक्षण निकाय है।', 'India’s national statistical sample survey agency.',
    'राष्ट्रीय प्रतिदर्श सर्वेक्षण संगठन (NSSO) हर 5 वर्ष में सर्वेक्षण कर गरीबी रेखा का आकलन करता है।', 'The National Sample Survey Organisation (NSSO) conducts five-yearly poverty surveys.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch12', 'केरल गरीबी उन्मूलन मॉडल', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत के किस राज्य ने मुख्यतः "मानव संसाधन विकास (शिक्षा और स्वास्थ्य)" पर ध्यान केंद्रित करके गरीबी को काफी हद तक कम किया?',
    'Which Indian state sharply reduced poverty primarily by focusing on "Human Resource Development" (education & health)?',
    $json$[{"key":"A","text_hi":"पंजाब","text_en":"Punjab"},{"key":"B","text_hi":"पश्चिम बंगाल","text_en":"West Bengal"},{"key":"C","text_hi":"हरियाणा","text_en":"Haryana"},{"key":"D","text_hi":"केरल","text_en":"Kerala"}]$json$::jsonb, 'D',
    'भारत का सर्वाधिक साक्षरता दर वाला दक्षिणी राज्य।', 'Southern Indian state renowned for India’s highest literacy and healthcare indicators.',
    'केरल ने शिक्षा व स्वास्थ्य (मानव संसाधन विकास) से, जबकि पंजाब-हरियाणा ने हरित क्रांति और बंगाल ने भूमि सुधार से गरीबी घटाई।', 'Kerala cut poverty through Human Resource Development (education and healthcare).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch12', 'अंत्योदय अन्न योजना (2000)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'दिसम्बर 2000 में शुरू की गई "अंत्योदय अन्न योजना (AAY)" का मुख्य लक्ष्य समूह कौन था?',
    'Who was the primary target group of the "Antyodaya Anna Yojana (AAY)" launched in December 2000?',
    $json$[{"key":"A","text_hi":"निर्धनों में भी सर्वाधिक निर्धन (गरीबों में सबसे गरीब) परिवार","text_en":"The poorest of the poor households"},{"key":"B","text_hi":"शहरी कारखाना मालिक","text_en":"Urban factory owners"},{"key":"C","text_hi":"केवल बड़े जमींदार किसान","text_en":"Only large landowning farmers"},{"key":"D","text_hi":"केवल सरकारी कर्मचारी","text_en":"Only government employees"}]$json$::jsonb, 'A',
    'अंत्योदय का शाब्दिक अर्थ ही "अंतिम पंक्ति के सबसे वंचित व्यक्ति का उदय" है।', 'Antyodaya literally means upliftment of the last and poorest person.',
    'अंत्योदय अन्न योजना (दिसम्बर 2000) गरीबों में सबसे गरीब परिवारों को अत्यंत रियायती दर पर अनाज उपलब्ध कराती है।', 'AAY targets the poorest of the poor families with heavily subsidized food grains.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch12', 'मनरेगा महिला आरक्षण', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'मनरेगा (MGNREGA 2005) के अंतर्गत कुल प्रस्तावित रोजगार का कम से कम कितना हिस्सा महिलाओं के लिए आरक्षित है?',
    'Under MGNREGA (2005), at least what fraction of proposed jobs is reserved for women?',
    $json$[{"key":"A","text_hi":"एक-चौथाई (25%)","text_en":"One-fourth (25%)"},{"key":"B","text_hi":"एक-तिहाई (33%)","text_en":"One-third (33%)"},{"key":"C","text_hi":"दस प्रतिशत (10%)","text_en":"Ten percent (10%)"},{"key":"D","text_hi":"महिलाओं के लिए कोई आरक्षण नहीं","text_en":"No reservation for women"}]$json$::jsonb, 'B',
    'प्रत्येक तीन रोजगार अवसरों में से कम से कम एक महिला के लिए।', 'At least one out of every three jobs.',
    'मनरेगा में कुल रोजगार का कम से कम एक-तिहाई (1/3) हिस्सा महिलाओं के लिए आरक्षित है।', 'At least one-third (33%) of MGNREGA jobs are reserved for women.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch12', 'पश्चिम बंगाल भूमि सुधार मॉडल', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निम्नलिखित में से किस राज्य ने मुख्यतः "भूमि सुधार उपायों (Land Reforms)" के प्रभावी क्रियान्वयन से गरीबी कम करने में उल्लेखनीय सफलता पाई?',
    'Which Indian state notably lowered poverty mainly through effective "Land Reform Measures"?',
    $json$[{"key":"A","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"B","text_hi":"पंजाब","text_en":"Punjab"},{"key":"C","text_hi":"पश्चिम बंगाल","text_en":"West Bengal"},{"key":"D","text_hi":"गुजरात","text_en":"Gujarat"}]$json$::jsonb, 'C',
    'बिहार का पूर्वी पड़ोसी राज्य जहाँ बटाईदारों के अधिकार सुरक्षित किए गए।', 'Bihar’s eastern neighbour famous for tenant land reforms.',
    'पश्चिम बंगाल ने भूमि सुधार उपायों से, जबकि आंध्र प्रदेश व तमिलनाडु ने अनाज के सार्वजनिक वितरण (PDS) से गरीबी कम की।', 'West Bengal lowered poverty primarily through land reform measures.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch12', 'सामाजिक अपवर्जन बनाम असुरक्षा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'उत्तरी बिहार में कोसी बाढ़ आने पर किसी भूमिहीन मजदूर या विधवा महिला के पास पुनर्वास के विकल्प न होने से उनके और अधिक गरीब होने की आशंका को अर्थशास्त्र में क्या कहा जाता है?',
    'When Kosi floods strike North Bihar and landless workers or widows face a high risk of staying or becoming poorer due to lack of assets, economists call this:',
    $json$[{"key":"A","text_hi":"हरित क्रांति","text_en":"Green Revolution"},{"key":"B","text_hi":"मानव पूँजी सद्गुण चक्र","text_en":"Human capital virtuous cycle"},{"key":"C","text_hi":"बहुविध फसल प्रणाली","text_en":"Multiple cropping"},{"key":"D","text_hi":"गरीबी के प्रति असुरक्षा (Vulnerability)","text_en":"Vulnerability to poverty"}]$json$::jsonb, 'D',
    'संकट या आपदा आने पर कुछ विशेष समूहों के गरीब बने रहने की अधिक संभावना।', 'Higher probability of vulnerable groups falling into deeper poverty during shocks.',
    'बाढ़, भूकम्प या नौकरी छूटने जैसे संकटों से निपटने की कम क्षमता के कारण गरीब बने रहने की अधिक संभावना को "असुरक्षा (Vulnerability)" कहते हैं।', 'Greater exposure to becoming or staying poor during natural disasters or shocks is termed Vulnerability.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch12', 'Exam Pool: शहरी कैलोरी मानदंड', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत के शहरी क्षेत्रों में गरीबी रेखा के लिए प्रति व्यक्ति प्रतिदिन न्यूनतम कितनी कैलोरी निर्धारित की गई है?',
    'What is the minimum daily calorie norm per person for urban areas in India?',
    $json$[{"key":"A","text_hi":"2100 कैलोरी","text_en":"2100 calories"},{"key":"B","text_hi":"2400 कैलोरी","text_en":"2400 calories"},{"key":"C","text_hi":"1600 कैलोरी","text_en":"1600 calories"},{"key":"D","text_hi":"2800 कैलोरी","text_en":"2800 calories"}]$json$::jsonb, 'A',
    'ग्रामीण मानक (2400) से 300 कैलोरी कम।', '300 calories below the rural norm of 2400.',
    'शहरी भारत के लिए न्यूनतम दैनिक कैलोरी मानक 2100 कैलोरी प्रति व्यक्ति है।', 'Urban India’s poverty line calorie standard is 2100 calories per person per day.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch12', 'Exam Pool: PMRY प्रारंभ वर्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'शिक्षित बेरोज़गार युवाओं हेतु "प्रधानमंत्री रोजगार योजना (PMRY)" किस वर्ष आरंभ की गई थी?',
    'In which year was the "Prime Minister Rozgar Yojana (PMRY)" launched for educated unemployed youth?',
    $json$[{"key":"A","text_hi":"1985","text_en":"1985"},{"key":"B","text_hi":"1993","text_en":"1993"},{"key":"C","text_hi":"2000","text_en":"2000"},{"key":"D","text_hi":"2005","text_en":"2005"}]$json$::jsonb, 'B',
    'REGP (1995) से दो वर्ष पहले शुरू हुई प्रमुख स्वरोजगार योजना।', 'Launched two years before REGP (1995).',
    'प्रधानमंत्री रोजगार योजना (PMRY) वर्ष 1993 में शुरू की गई थी।', 'PMRY was launched in 1993.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch12', 'Exam Pool: जीविका बिहार SHG', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिहार में गरीबी उन्मूलन और ग्रामीण महिला सशक्तिकरण के लिए प्रसिद्ध "जीविका (JEEViKA)" मॉडल किस संस्थागत आधार पर कार्य करता है?',
    'On what institutional foundation does Bihar’s renowned "JEEViKA" poverty-alleviation programme operate?',
    $json$[{"key":"A","text_hi":"बड़े विदेशी कारखाने","text_en":"Large foreign factories"},{"key":"B","text_hi":"निजी साहूकार संघ","text_en":"Private moneylender guilds"},{"key":"C","text_hi":"ग्रामीण महिलाओं के स्वयं सहायता समूह (SHGs) एवं बैंक लिंकेज","text_en":"Rural women’s Self-Help Groups (SHGs) and formal bank linkage"},{"key":"D","text_hi":"शहरी शेयर बाजार व्यापार","text_en":"Urban stock-market trading"}]$json$::jsonb, 'C',
    '10–15 ग्रामीण महिलाओं के छोटे बचत-ऋण समूह जिन्हें बिहार में "जीविका दीदी" कहा जाता है।', 'Small women’s savings and credit collectives known locally as JEEViKA Didis.',
    'जीविका बिहार ग्रामीण महिलाओं के स्वयं सहायता समूहों (SHGs) को बैंकों से जोड़कर सस्ता ऋण व स्वरोजगार प्रदान करती है।', 'JEEViKA mobilizes rural women into Self-Help Groups (SHGs) linked with formal banking.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch12', 'Exam Pool: विश्व में सर्वाधिक गरीबी क्षेत्र', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'विश्व बैंक के आंकड़ों के अनुसार चीन और दक्षिण एशिया में तेज गिरावट के बाद आज विश्व के किस क्षेत्र में अत्यधिक गरीबी का अनुपात सर्वाधिक बना हुआ है?',
    'According to World Bank trends, after rapid declines in China and South Asia, which global region still has the highest proportion of extreme poverty?',
    $json$[{"key":"A","text_hi":"पश्चिमी यूरोप","text_en":"Western Europe"},{"key":"B","text_hi":"पूर्वी एशिया (चीन व जापान)","text_en":"East Asia (China & Japan)"},{"key":"C","text_hi":"उत्तरी अमेरिका","text_en":"North America"},{"key":"D","text_hi":"उप-सहारा अफ्रीका (Sub-Saharan Africa)","text_en":"Sub-Saharan Africa"}]$json$::jsonb, 'D',
    'सहारा मरुस्थल के दक्षिण में स्थित अफ्रीकी देश।', 'African countries located south of the Sahara Desert.',
    'उप-सहारा अफ्रीका में अत्यधिक गरीबी अभी भी विश्व के अन्य क्षेत्रों की तुलना में सर्वाधिक है।', 'Sub-Saharan Africa continues to record the highest share of global extreme poverty.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch12', 'लघु उत्तरीय: ग्रामीण बनाम शहरी कैलोरी मानदंड (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'भारत में गरीबी रेखा के लिए ग्रामीण क्षेत्र में अधिक कैलोरी (2400) होने के बावजूद शहरी क्षेत्र की तुलना में कम मौद्रिक व्यय क्यों तय किया गया है?',
    'Why is the Indian poverty line set at more calories (2400) for rural areas yet a higher cash amount for urban areas?',
    NULL, NULL,
    'गाँव में अधिक शारीरिक श्रम (2400 बनाम 2100 कैलोरी) तथा शहर में आवश्यक वस्तुओं की अधिक कीमतें लिखें।', 'Explain heavier rural manual labour (2400 vs 2100 kcal) alongside higher urban prices for essentials.',
    NULL, NULL,
    '1. **ग्रामीण अधिक कैलोरी (2400 बनाम 2100):** ग्रामीण क्षेत्रों में कृषि व मजदूरी से जुड़े लोग अधिक शारीरिक श्रम करते हैं, इसलिए उनकी दैनिक ऊर्जा आवश्यकता (2400 कैलोरी) शहरी लोगों (2100 कैलोरी) से अधिक होती है।
2. **शहरी अधिक मौद्रिक मानक:** कम कैलोरी के बावजूद शहरों में खाद्यान्न, मकान किराया, ईंधन व अन्य आवश्यक वस्तुओं की कीमतें गाँवों की तुलना में अधिक होती हैं; अतः शहरी गरीबी रेखा का मासिक मौद्रिक स्तर अधिक रखा जाता है।', '1. **Higher Rural Calories (2400 vs 2100):** Rural people engage in heavier manual farm labour, requiring more daily energy (2400 kcal) than urban residents (2100 kcal).
2. **Higher Urban Monetary Line:** Despite needing fewer calories, urban residents pay higher prices for food, rent, fuel, and essential goods, making the urban monthly expenditure threshold higher.',
    $json$[{"cue_hi":"1. गाँव: अधिक शारीरिक श्रम -> 2400 कैलोरी (शहर: 2100)","cue_en":"1. Rural: Heavier manual work -> 2400 kcal (Urban: 2100)"},{"cue_hi":"2. शहर: वस्तुओं व आवास की ऊँची कीमतें -> अधिक मासिक व्यय","cue_en":"2. Urban: Costlier goods & rent -> higher cash threshold"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ग्रामीण (2400) बनाम शहरी (2100) कैलोरी अंतर का शारीरिक श्रम कारण","criterion_en":"Explains 2400 vs 2100 calorie gap via manual labour"},{"step_no":2,"marks":1,"criterion_hi":"शहरों में ऊँची कीमतों के कारण अधिक मौद्रिक मानक का स्पष्टीकरण","criterion_en":"Explains higher urban cash line due to higher prices"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0012-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch12', 'दीर्घ उत्तरीय: गरीबी के कारण व मनरेगा-जीविका निवारण रणनीति (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'भारत और बिहार में गरीबी के प्रमुख कारणों की व्याख्या करें तथा गरीबी उन्मूलन में मनरेगा (2005) और बिहार की जीविका योजना की भूमिका स्पष्ट करें।',
    'Explain the major causes of poverty in India and Bihar, and evaluate the role of MGNREGA (2005) and Bihar’s JEEViKA programme in poverty alleviation.',
    NULL, NULL,
    '4 प्रमुख कारण (औपनिवेशिक विरासत, जनसंख्या वृद्धि, भूमि असमानता, कर्जजाल/बेरोज़गारी) + दो-आयामी रणनीति (मनरेगा 2005 व जीविका SHG)।', 'Cover 4 root causes plus India’s two-pronged strategy highlighting MGNREGA (2005) and Bihar’s JEEViKA.',
    NULL, NULL,
    'गरीबी भारत और बिहार के सामाजिक-आर्थिक विकास की एक बड़ी चुनौती रही है। इसके प्रमुख कारण और निवारण उपाय निम्नलिखित हैं:

**भाग-1: गरीबी के प्रमुख कारण**
1. **औपनिवेशिक आर्थिक शोषण:** ब्रिटिश शासन की नीतियों ने पारंपरिक भारतीय वस्त्र व हस्तशिल्प उद्योगों को नष्ट कर आर्थिक विकास को पीछे धकेल दिया।
2. **उच्च जनसंख्या वृद्धि व सीमित उद्योग:** तीव्र जनसंख्या वृद्धि और कृषि के बाहर पर्याप्त औद्योगिक रोजगार की कमी से प्रति व्यक्ति आय धीमी रही।
3. **भूमि का असमान वितरण व कर्जजाल:** भूमि सुधार अधूरे रहने से अनेक ग्रामीण परिवार भूमिहीन हैं तथा सामाजिक खर्चों व खेती हेतु साहूकार से ऊँचे ब्याज का कर्ज उन्हें गरीबी में जकड़े रखता है।

**भाग-2: गरीबी उन्मूलन में मनरेगा (2005) व बिहार की जीविका की भूमिका**
4. **मनरेगा (MGNREGA 2005):** प्रत्येक ग्रामीण परिवार को वर्ष में **100 दिनों के सुनिश्चित रोजगार** की कानूनी गारंटी, **एक-तिहाई महिला आरक्षण** तथा **15 दिनों में काम न मिलने पर बेरोज़गारी भत्ता** देकर इसने ग्रामीण मजदूरी व जल-सड़क संरचना को मजबूत किया है।
5. **जीविका (बिहार SHG क्रांति) एवं अन्य योजनाएँ:** बिहार में 1.3 करोड़ से अधिक ग्रामीण महिलाओं को **स्वयं सहायता समूहों (जीविका)** से जोड़कर सस्ते बैंक ऋण, डेयरी व स्वरोजगार से महाजनी कर्ज समाप्त किया गया है। साथ ही **अंत्योदय अन्न योजना (AAY)**, **PMRY** और **कौशल विकास** से बिहार में बहुआयामी गरीबी तेजी से घट रही है।', 'Poverty has been a central challenge to India’s and Bihar’s development. Its root causes and key remedies are:

**Part 1: Major Causes of Poverty**
1. **Colonial Exploitation:** British policies ruined India’s traditional handicrafts and textiles, leaving low historical growth.
2. **Rapid Population Growth & Few Industrial Jobs:** Fast population growth paired with inadequate non-farm jobs kept per-capita income low.
3. **Unequal Land Ownership & Indebtedness:** Incomplete land reforms left millions landless, while high-interest informal debt for rituals or seeds trapped families across generations.

**Part 2: Role of MGNREGA (2005) & Bihar’s JEEViKA**
4. **MGNREGA (2005):** Guarantees **100 days of annual rural wage work**, reserves **one-third jobs for women**, provides an **unemployment allowance after 15 days**, and creates durable water and road assets.
5. **JEEViKA (Bihar SHG Revolution) & Targeted Schemes:** Mobilizing over 1.3 crore Bihar rural women into **Self-Help Groups** has replaced moneylenders with affordable bank credit and livelihoods. Combined with **AAY**, **PMRY**, and youth skills, these drives are sharply reducing multidimensional poverty in Bihar.',
    $json$[{"cue_hi":"1. कारण: औपनिवेशिक शोषण, जनसंख्या वृद्धि, भूमि असमानता, कर्जजाल","cue_en":"1. Causes: Colonialism, population, land inequality, debt trap"},{"cue_hi":"2. दो-आयामी रणनीति: आर्थिक संवृद्धि + लक्षित कार्यक्रम","cue_en":"2. Two-pronged strategy: Growth + Targeted programmes"},{"cue_hi":"3. मनरेगा (2005): 100 दिन · 1/3 महिला · 15 दिन बेरोज़गारी भत्ता","cue_en":"3. MGNREGA (2005): 100 days · 1/3rd women · 15-day allowance"},{"cue_hi":"4. जीविका बिहार: महिला SHG, सस्ता बैंक ऋण व स्वरोजगार","cue_en":"4. Bihar JEEViKA: Women SHGs, affordable bank loans & livelihoods"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"गरीबी के 3–4 ऐतिहासिक व आर्थिक कारणों का स्पष्ट विवरण","criterion_en":"Explains 3–4 historical and economic causes of poverty"},{"step_no":2,"marks":1.5,"criterion_hi":"मनरेगा (2005) के चारों मुख्य प्रावधान (100 दिन, 1/3 महिला, 15 दिन भत्ता)","criterion_en":"Accurate features of MGNREGA (2005)"},{"step_no":3,"marks":1,"criterion_hi":"बिहार की जीविका (SHG) व अन्य योजनाओं (AAY/PMRY) की भूमिका","criterion_en":"Highlights Bihar’s JEEViKA SHGs and complementary schemes"},{"step_no":4,"marks":1,"criterion_hi":"मानवीय गरीबी उन्मूलन पर संतुलित निष्कर्ष","criterion_en":"Balanced conclusion linking to Human Poverty eradication"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-9-SST-CH13 — Food Security in India, Agriculture & Agricultural Labourers
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: खाद्य सुरक्षा, PDS और बिहार के कृषक मजदूर",
  "title_en": "30-Second Mindmap: Food Security, PDS & Bihar Agricultural Labourers",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-13-root",
    "label_hi": "खाद्य सुरक्षा एवं कृषक मजदूर",
    "label_en": "Food Security & Farm Labourers",
    "subtitle_hi": "FCI बफर स्टॉक · MSP · PDS राशन · कृषि मजदूर",
    "subtitle_en": "FCI Buffer Stock · MSP · PDS Ration · Farm Labour"
  },
  "branches": [
    {
      "id": "sst9-13-b1",
      "label_hi": "1. खाद्य सुरक्षा के 3 आयाम व अकाल",
      "label_en": "1. Three Dimensions & Bengal Famine",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-13-b1a",
          "label_hi": "3 आयाम: खाद्य उपलब्धता (Availability) + पहुँच (Accessibility) + सामर्थ्य (Affordability)",
          "label_en": "3 Pillars: Availability + Accessibility + Affordability of nutritious food"
        },
        {
          "id": "sst9-13-b1b",
          "label_hi": "1943 बंगाल अकाल (30 लाख मौतें) | भुखमरी के 2 रूप: दीर्घकालिक (स्थायी) व मौसमी (कृषि चक्र)",
          "label_en": "1943 Bengal Famine (30 lakh deaths) | Chronic vs Seasonal Hunger"
        }
      ]
    },
    {
      "id": "sst9-13-b2",
      "label_hi": "2. हरित क्रांति, FCI व बफर स्टॉक",
      "label_en": "2. Green Revolution, FCI & Buffer Stock",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-13-b2a",
          "label_hi": "जुलाई 1968 \"गेहूँ क्रांति\" डाक टिकट (इंदिरा गाँधी); भारत के हरित क्रांति जनक एम.एस. स्वामीनाथन",
          "label_en": "July 1968 \"Wheat Revolution\" stamp (Indira Gandhi); M.S. Swaminathan"
        },
        {
          "id": "sst9-13-b2b",
          "label_hi": "FCI (1965): किसानों से MSP पर अनाज खरीदकर बफर स्टॉक बनाना और निर्गम कीमत (Issue Price) पर बाँटना",
          "label_en": "FCI (1965): Buys grain at MSP, stores Buffer Stock, distributes at lower Issue Price"
        }
      ]
    },
    {
      "id": "sst9-13-b3",
      "label_hi": "3. PDS राशन, NFSA 2013 व सहकारिता",
      "label_en": "3. PDS Ration, NFSA 2013 & Cooperatives",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-13-b3a",
          "label_hi": "उचित दर दुकान (राशन): AAY, BPL, APL कार्ड | NFSA 2013 (75% ग्रामीण, 50% शहरी को सस्ता अनाज)",
          "label_en": "Fair Price Shops: AAY/BPL/APL | NFSA 2013 (75% rural, 50% urban coverage)"
        },
        {
          "id": "sst9-13-b3b",
          "label_hi": "मध्याह्न भोजन + ICDS (1975) + सहकारी समितियाँ: अमूल (गुजरात), मदर डेयरी, सुधा डेयरी (COMFED बिहार)",
          "label_en": "Mid-Day Meal + ICDS (1975) + Cooperatives: Amul, Mother Dairy, Sudha Dairy (Bihar)"
        }
      ]
    },
    {
      "id": "sst9-13-b4",
      "label_hi": "4. बिहार में कृषि व कृषक मजदूर",
      "label_en": "4. Bihar Agriculture & Farm Labourers",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-13-b4a",
          "label_hi": "कृषक मजदूर: भूमिहीन जो दूसरे के खेत पर मजदूरी करें — समस्याएँ: मौसमी काम, कम मजदूरी, ऋणग्रस्तता",
          "label_en": "Landless agricultural labourers: seasonal work, low wages, debt & low bargaining power"
        },
        {
          "id": "sst9-13-b4b",
          "label_hi": "कल्याण उपाय: न्यूनतम मजदूरी कानून, किसान क्रेडिट कार्ड (KCC), मनरेगा, फसल बीमा व सिंचाई सुधार",
          "label_en": "Welfare: Minimum Wages Act, Kisan Credit Card (KCC), MGNREGA & crop insurance"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-13-sec1",
    "order": 1,
    "heading_hi": "1. खाद्य सुरक्षा क्या है? — 3 आयाम, 1943 बंगाल अकाल और भुखमरी के प्रकार",
    "heading_en": "1. What is Food Security? — Three Dimensions, 1943 Bengal Famine & Types of Hunger",
    "analogy_hi": "सोचिए बिहार के किसी जिले में बाढ़ आ जाए — खेतों की फसल डूब गई, सड़क टूटने से बाजार में चावल दुगने दाम पर बिकने लगा और दिहाड़ी मजदूर की कमाई रुक गई। तब भले शहर के गोदाम में अनाज पड़ा हो, उस मजदूर के परिवार के पास भोजन खरीदने की शक्ति नहीं रहती। इसलिए खाद्य सुरक्षा के **तीनों आयाम** जरूरी हैं!",
    "analogy_en": "When North Bihar floods submerge paddy fields, prices double and daily-wage income stops. Even if town godowns hold grain, poor families cannot afford it. That is why true food security demands **all three pillars**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "खाद्य सुरक्षा के तीन स्तंभ (Availability · Accessibility · Affordability)",
      "title_en": "Three Pillars of Food Security (Availability · Accessibility · Affordability)",
      "caption_hi": "अमर्त्य सेन ने खाद्य सुरक्षा में \"पहुँच (Entitlement)\" और 1943 बंगाल अकाल (30 लाख मौतें) का गहरा अध्ययन किया",
      "caption_en": "Nobel laureate Amartya Sen highlighted \"Entitlement/Access\" alongside the 1943 Bengal Famine (30 lakh deaths)",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 165,
          "y": 10,
          "width": 310,
          "height": 38,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 34,
          "text_hi": "सभी लोगों के लिए सदैव खाद्य सुरक्षा (3 स्तंभ)",
          "text_en": "Food Security for All at All Times (3 Pillars)",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 215,
          "y1": 48,
          "x2": 112,
          "y2": 80,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 48,
          "x2": 320,
          "y2": 80,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 425,
          "y1": 48,
          "x2": 528,
          "y2": 80,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 82,
          "width": 188,
          "height": 100,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 106,
          "text_hi": "1. उपलब्धता",
          "text_en": "1. Availability",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 128,
          "text_hi": "देश में पर्याप्त उत्पादन,",
          "text_en": "Domestic grain output,",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 146,
          "text_hi": "आयात एवं पिछले वर्षों का",
          "text_en": "imports & previous",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 164,
          "text_hi": "सरकारी बफर स्टॉक",
          "text_en": "official Buffer Stock",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 226,
          "y": 82,
          "width": 188,
          "height": 100,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 106,
          "text_hi": "2. पहुँच",
          "text_en": "2. Accessibility",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 128,
          "text_hi": "प्रत्येक व्यक्ति तक बिना",
          "text_en": "Food physically within",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 146,
          "text_hi": "किसी बाधा के नजदीकी",
          "text_en": "easy reach of every",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 164,
          "text_hi": "राशन दुकान/बाजार में अनाज",
          "text_en": "citizen (Fair Price Shops)",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 434,
          "y": 82,
          "width": 188,
          "height": 100,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 528,
          "y": 106,
          "text_hi": "3. सामर्थ्य",
          "text_en": "3. Affordability",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 528,
          "y": 128,
          "text_hi": "हर व्यक्ति के पास पर्याप्त,",
          "text_en": "Enough purchasing",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 528,
          "y": 146,
          "text_hi": "सुरक्षित व पौष्टिक भोजन",
          "text_en": "power to buy safe &",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 528,
          "y": 164,
          "text_hi": "खरीदने हेतु पर्याप्त धन",
          "text_en": "nutritious food always",
          "fill": "#6D28D9",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 198,
          "width": 604,
          "height": 48,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 218,
          "text_hi": "ऐतिहासिक चेतावनी: 1943 का बंगाल अकाल — 30 लाख लोगों की मृत्यु (कृषि मजदूर व मछुआरे सर्वाधिक प्रभावित)",
          "text_en": "Historic Warning: 1943 Bengal Famine — 30 lakh deaths (farm labourers & fishers worst hit)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 236,
          "text_hi": "भुखमरी के 2 रूप: (1) दीर्घकालिक भुखमरी (स्थायी कम आय) · (2) मौसमी भुखमरी (खेती के खाली महीनों में)",
          "text_en": "2 Types of Hunger: (1) Chronic Hunger (persistently low income) · (2) Seasonal Hunger (off-season)",
          "fill": "#7F1D1D",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### 1943 का बंगाल अकाल (भारत का सबसे भयानक अकाल)\n- ब्रिटिश शासन के दौरान **1943** में बंगाल प्रांत में पड़े भयानक अकाल में लगभग **30 लाख लोगों** की मृत्यु हुई थी। सर्वाधिक प्रभावित वर्ग **खेतिहर मजदूर, मछुआरे, परिवहन कर्मी व अनियमित श्रमिक** थे क्योंकि चावल के दाम अचानक आसमान छू गए थे।\n- स्वतंत्रता के बाद भारत ने हरित क्रांति, बफर स्टॉक और PDS द्वारा बंगाल जैसे महा-अकाल को दोबारा कभी नहीं होने दिया।\n\n### दीर्घकालिक बनाम मौसमी भुखमरी\n- **दीर्घकालिक भुखमरी (Chronic Hunger):** बहुत कम और अनियमित आय के कारण मात्रा व गुणवत्ता दोनों में **लगातार** अपर्याप्त आहार मिलना।\n- **मौसमी भुखमरी (Seasonal Hunger):** यह फसल उपजाने व कटाई के चक्र से जुड़ी है — ग्रामीण बिहार में कृषि की मौसमी प्रकृति (तथा शहरों में बरसात में निर्माण कार्य रुकने) के कारण कुछ महीनों में भोजन का संकट आता है।",
    "concept_md_en": "### The Bengal Famine of 1943 (India’s Most Devastating Famine)\n- Under colonial rule in **1943**, nearly **30 lakh people** perished in Bengal. **Agricultural labourers, fishermen, transport workers, and casual labourers** suffered most as rice prices skyrocketed.\n- Independent India prevented any repeat of a Bengal-scale famine through the Green Revolution, Buffer Stocks, and the Public Distribution System.\n\n### Chronic Hunger vs Seasonal Hunger\n- **Chronic Hunger:** Persistent inadequacy in diet quantity and quality caused by very low, unstable income.\n- **Seasonal Hunger:** Linked to agricultural sowing/harvesting cycles in villages (and monsoon slumps for urban construction workers).",
    "exam_tip_hi": "पक्का OMR तथ्य: **1943 का बंगाल अकाल = 30 लाख मौतें**! तथा खाद्य सुरक्षा के तीनों शब्दों का सही क्रम याद रखें: **उपलब्धता (Availability), पहुँच (Accessibility), सामर्थ्य (Affordability)**।",
    "exam_tip_en": "Guaranteed MCQ facts: **1943 Bengal Famine = 30 lakh deaths**, and the 3 pillars are **Availability, Accessibility, Affordability**!",
    "glossary_terms": [
      {
        "term_hi": "दीर्घकालिक भुखमरी",
        "term_en": "Chronic Hunger",
        "pronunciation_hi": "दी-र्घ-का-लि-क भु-ख-म-री",
        "definition_hi": "बहुत कम आय के कारण भोजन की मात्रा और पौष्टिकता दोनों की लगातार बनी रहने वाली कमी।",
        "definition_en": "Persistent inadequate diet in both quantity and quality caused by chronically low income."
      },
      {
        "term_hi": "मौसमी भुखमरी",
        "term_en": "Seasonal Hunger",
        "pronunciation_hi": "मौ-स-मी भु-ख-म-री",
        "definition_hi": "खेती के बुआई-कटाई चक्र या बरसात में काम बंद होने के कारण वर्ष के कुछ विशेष महीनों में होने वाला भोजन संकट।",
        "definition_en": "Hunger occurring in specific off-season months due to seasonal farm or construction cycles."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में 1943 का सबसे भयानक अकाल किस प्रांत में पड़ा था और उसमें लगभग कितने लोग मारे गए थे?",
      "q_en": "Where did India’s worst famine occur in 1943 and roughly how many people died?",
      "answer_hi": "**बंगाल प्रांत** में — लगभग **30 लाख लोगों** की मृत्यु हुई थी।",
      "answer_en": "In **Bengal** — approximately **30 lakh people** died."
    }
  },
  {
    "id": "sst9-13-sec2",
    "order": 2,
    "heading_hi": "2. हरित क्रांति, बफर स्टॉक, FCI (1965), MSP और सार्वजनिक वितरण प्रणाली (PDS)",
    "heading_en": "2. Green Revolution, Buffer Stock, FCI (1965), MSP & Public Distribution System (PDS)",
    "analogy_hi": "बिहार के किसी भी गाँव में **जन वितरण प्रणाली (राशन दुकान / Fair Price Shop)** पर हर महीने राशन कार्डधारी परिवार सस्ते दाम पर चावल और गेहूँ लेते हैं। पर क्या आपने सोचा कि यह अनाज सरकार के पास आता कहाँ से है? आइए **किसान -> MSP -> FCI बफर स्टॉक -> राशन दुकान** की पूरी श्रृंखला देखें!",
    "analogy_en": "Every month in Bihar villages, families collect subsidized rice and wheat from the **Fair Price Shop (Ration Shop)**. Where does this grain come from? Let us trace the exact chain: **Farmer -> MSP -> FCI Buffer Stock -> PDS Ration Shop**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "भारत की खाद्य सुरक्षा प्रणाली: MSP से FCI बफर स्टॉक और PDS राशन दुकान तक",
      "title_en": "India’s Food Security Pipeline: From MSP to FCI Buffer Stock & PDS Ration Shops",
      "caption_hi": "राष्ट्रीय खाद्य सुरक्षा अधिनियम (NFSA 2013): 75% ग्रामीण व 50% शहरी आबादी को कानूनी खाद्य सुरक्षा",
      "caption_en": "National Food Security Act (NFSA 2013): Legal food security covering 75% rural & 50% urban population",
      "direction": "TB",
      "steps": [
        {
          "id": "f1",
          "label_hi": "1. न्यूनतम समर्थन मूल्य (MSP) की घोषणा",
          "label_en": "1. Minimum Support Price (MSP) Announcement",
          "detail_hi": "सरकार बुआई के मौसम से पहले ही गेहूँ-धान की पक्की कीमत घोषित करती है ताकि किसानों को घाटा न हो",
          "detail_en": "Government announces pre-sowing price for wheat & paddy to incentivize farmers and protect farm income",
          "accent": "indigo"
        },
        {
          "id": "f2",
          "label_hi": "2. FCI (1965) द्वारा खरीद व बफर स्टॉक भंडारण",
          "label_en": "2. FCI (1965) Procurement & Buffer Stock Storage",
          "detail_hi": "भारतीय खाद्य निगम (FCI) अधिशेष वाले राज्यों से अनाज खरीदकर देश भर के विशाल गोदामों में सुरक्षित रखता है",
          "detail_en": "Food Corporation of India buys surplus grain from farmers and stores it safely as Buffer Stock",
          "accent": "emerald"
        },
        {
          "id": "f3",
          "label_hi": "3. निर्गम कीमत (Issue Price) पर राज्यों को आवंटन",
          "label_en": "3. Allocation to States at Subsidized Issue Price",
          "detail_hi": "बाजार भाव से काफी कम कीमत (निर्गम कीमत) पर कमी वाले क्षेत्रों व आपदा प्रभावित जिलों में अनाज भेजा जाता है",
          "detail_en": "Grain released below market price (Issue Price) to deficit areas, poor strata, and disaster zones",
          "accent": "amber"
        },
        {
          "id": "f4",
          "label_hi": "4. सार्वजनिक वितरण प्रणाली (PDS — लगभग 5.5 लाख राशन दुकानें)",
          "label_en": "4. Public Distribution System (PDS — ~5.5 Lakh Ration Shops)",
          "detail_hi": "बिहार में e-PoS बायोमेट्रिक व राशन कार्ड (AAY, प्राथमिकता/BPL) द्वारा गरीब परिवारों तक सस्ता व मुफ्त अनाज",
          "detail_en": "Ration cards (AAY, Priority/BPL) with e-PoS verification deliver affordable grain to rural Bihar homes",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "f1",
          "to": "f2",
          "label_hi": "अनाज खरीद",
          "label_en": "Procurement"
        },
        {
          "from": "f2",
          "to": "f3",
          "label_hi": "निर्गम कीमत",
          "label_en": "Issue Price"
        },
        {
          "from": "f3",
          "to": "f4",
          "label_hi": "राशन वितरण",
          "label_en": "Distribution"
        }
      ]
    },
    "concept_md_hi": "### हरित क्रांति और खाद्यान्न आत्मनिर्भरता\n- 1960 के दशक के अंत में **डॉ. एम.एस. स्वामीनाथन** के नेतृत्व में हरित क्रांति से गेहूँ और चावल का उत्पादन अभूतपूर्व ढंग से बढ़ा। तत्कालीन प्रधानमंत्री **इंदिरा गाँधी** ने जुलाई **1968** में **\"गेहूँ क्रांति\" (Wheat Revolution)** शीर्षक से विशेष डाक टिकट जारी किया।\n\n### राशन कार्ड के 3 प्रकार एवं NFSA (2013)\n1. **अंत्योदय कार्ड (AAY):** गरीबों में सबसे गरीब परिवारों के लिए (35 किग्रा अनाज प्रति माह)।\n2. **बी.पी.एल. (BPL — गरीबी रेखा से नीचे) / प्राथमिकता गृहस्थी कार्ड:** प्रति व्यक्ति 5 किग्रा अनाज प्रति माह।\n3. **ए.पी.एल. (APL — गरीबी रेखा से ऊपर):** अन्य परिवारों के लिए।\n- **राष्ट्रीय खाद्य सुरक्षा अधिनियम (NFSA, 2013):** इसके अंतर्गत देश की **75% ग्रामीण** और **50% शहरी** आबादी को अत्यंत रियायती दर (चावल 3 रुपये/किग्रा, गेहूँ 2 रुपये/किग्रा, मोटा अनाज 1 रुपये/किग्रा — तथा वर्तमान में PMGKAY द्वारा निःशुल्क) अनाज का कानूनी अधिकार मिला।\n\n### अन्य महत्वपूर्ण पोषण कार्यक्रम\n- **एकीकृत बाल विकास सेवाएँ (ICDS — 1975):** आँगनबाड़ी केंद्रों के माध्यम से बच्चों व गर्भवती महिलाओं को पूरक पोषण।\n- **मध्याह्न भोजन योजना (Mid-Day Meal / PM-POSHAN):** सरकारी स्कूलों में कक्षा 1–8 के बच्चों को गरम पौष्टिक भोजन।",
    "concept_md_en": "### Green Revolution & Self-Sufficiency in Food Grains\n- Guided by **Dr. M.S. Swaminathan** in the late 1960s, the Green Revolution transformed India into a food self-sufficient nation. PM **Indira Gandhi** issued a special **\"Wheat Revolution\"** postage stamp in **July 1968**.\n\n### Three Types of Ration Cards & NFSA (2013)\n1. **Antyodaya (AAY) Cards:** For the poorest of the poor (35 kg grain/month).\n2. **BPL / Priority Household Cards:** For families below the poverty line (5 kg/person/month).\n3. **APL Cards:** For all other households.\n- **National Food Security Act (NFSA, 2013):** Grants legal food entitlement to **75% rural** and **50% urban** citizens at highly subsidized prices (Rs 3/kg rice, Rs 2/kg wheat, Rs 1/kg coarse grains).\n\n### Complementary Nutrition Schemes\n- **ICDS (1975):** Anganwadi nutrition for children and pregnant mothers.\n- **Mid-Day Meal (PM-POSHAN):** Hot cooked meals in government schools boosting attendance and child nutrition.",
    "exam_tip_hi": "दो कीमतों का फर्क हमेशा याद रखें: **MSP (न्यूनतम समर्थन मूल्य)** = वह कीमत जिस पर FCI **किसान से अनाज खरीदती** है; **निर्गम कीमत (Issue Price)** = वह कम कीमत जिस पर सरकार **राशन दुकान द्वारा गरीबों को अनाज बेचती** है!",
    "exam_tip_en": "Never confuse the two prices: **MSP** = price FCI pays to **buy from farmers**; **Issue Price** = lower price charged to **sell to poor consumers** via PDS!",
    "glossary_terms": [
      {
        "term_hi": "बफर स्टॉक (Buffer Stock)",
        "term_en": "Buffer Stock",
        "pronunciation_hi": "ब-फ-र स्टॉ-क",
        "definition_hi": "भारतीय खाद्य निगम (FCI) द्वारा किसानों से MSP पर खरीदकर सुरक्षित रखा गया गेहूँ और चावल का राष्ट्रीय भंडार।",
        "definition_en": "National stock of wheat and rice procured by FCI from farmers at MSP to meet shortages and disasters."
      },
      {
        "term_hi": "न्यूनतम समर्थन मूल्य (MSP)",
        "term_en": "Minimum Support Price (MSP)",
        "pronunciation_hi": "न्यू-न-त-म स-म-र्थ-न मू-ल्य",
        "definition_hi": "बुआई से पहले सरकार द्वारा घोषित वह न्यूनतम कीमत जिस पर FCI किसानों से अनाज खरीदने की गारंटी देती है।",
        "definition_en": "Pre-announced price declared before sowing at which government agencies procure crops from farmers."
      },
      {
        "term_hi": "निर्गम कीमत (Issue Price)",
        "term_en": "Issue Price",
        "pronunciation_hi": "नि-र्ग-म की-म-त",
        "definition_hi": "बाजार कीमत से काफी कम वह रियायती मूल्य जिस पर बफर स्टॉक का अनाज गरीब परिवारों को राशन दुकानों से वितरित किया जाता है।",
        "definition_en": "Subsidized price below market rate at which Buffer Stock grain is distributed to poor families via PDS."
      }
    ],
    "quick_check": {
      "q_hi": "जुलाई 1968 में तत्कालीन प्रधानमंत्री इंदिरा गाँधी ने हरित क्रांति की सफलता पर किस नाम से विशेष डाक टिकट जारी किया था?",
      "q_en": "What was the title of the special stamp issued by PM Indira Gandhi in July 1968?",
      "answer_hi": "**\"गेहूँ क्रांति\" (Wheat Revolution)**।",
      "answer_en": "**\"Wheat Revolution\"**."
    }
  },
  {
    "id": "sst9-13-sec3",
    "order": 3,
    "heading_hi": "3. खाद्य सुरक्षा में सहकारी समितियों की भूमिका एवं PDS की चुनौतियाँ",
    "heading_en": "3. Role of Cooperatives in Food Security & Challenges of the PDS",
    "analogy_hi": "बिहार के हर शहर-गाँव में नीले-सफेद रंग का **\"सुधा डेयरी (COMFED)\"** बूथ सुबह-शाम शुद्ध दूध, दही और पनीर उचित दाम पर उपलब्ध कराता है और लाखों पशुपालक किसानों को सीधा लाभ देता है — यही सहकारी समितियों की ताकत है!",
    "analogy_en": "Every Bihar town and village trusts **Sudha Dairy (COMFED)** booths for affordable pure milk while paying fair prices directly to rural dairy farmers — that is the magic of Food Cooperatives!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत एवं बिहार में खाद्य सुरक्षा की प्रमुख सहकारी समितियाँ",
      "title_en": "Leading Food Security Cooperatives Across India and Bihar",
      "headers_hi": [
        "सहकारी संस्था / राज्य",
        "प्रमुख खाद्य उत्पाद व सेवा",
        "खाद्य सुरक्षा में योगदान"
      ],
      "headers_en": [
        "Cooperative / State",
        "Key Food Products & Service",
        "Contribution to Food Security"
      ],
      "rows": [
        {
          "cells_hi": [
            "सुधा डेयरी — COMFED (बिहार)",
            "दूध, दही, घी, पनीर व दुग्ध उत्पाद",
            "1983 में स्थापित बिहार राज्य दुग्ध सहकारी संघ; ग्रामीण पशुपालकों को सीधी आय व उपभोक्ताओं को शुद्ध दूध।"
          ],
          "cells_en": [
            "Sudha Dairy — COMFED (Bihar)",
            "Milk, curd, ghee & dairy products",
            "Est. 1983 Bihar Milk Cooperative Federation ensuring fair farmer earnings and affordable pure milk."
          ]
        },
        {
          "cells_hi": [
            "अमूल — AMUL (गुजरात)",
            "दूध, मक्खन, पनीर (श्वेत क्रांति)",
            "आनंद (गुजरात) से \"श्वेत क्रांति (White Revolution)\" का जन्म; भारत को विश्व का शीर्ष दुग्ध उत्पादक बनाया।"
          ],
          "cells_en": [
            "AMUL (Gujarat)",
            "Milk, butter & dairy (White Revolution)",
            "Sparked India’s White Revolution from Anand, Gujarat, making India the world’s top milk producer."
          ]
        },
        {
          "cells_hi": [
            "मदर डेयरी (दिल्ली)",
            "नियंत्रित दरों पर दूध और ताजी सब्जियाँ",
            "दिल्ली सरकार द्वारा निर्धारित उचित मूल्य पर उपभोक्ताओं को दूध व सब्जियों की सहज आपूर्ति।"
          ],
          "cells_en": [
            "Mother Dairy (Delhi)",
            "Milk & vegetables at controlled rates",
            "Provides milk and fresh vegetables at government-regulated affordable rates across Delhi."
          ]
        },
        {
          "cells_hi": [
            "तमिलनाडु सहकारी राशन व ADS (महाराष्ट्र)",
            "उचित दर दुकानें व अनाज बैंक (Grain Banks)",
            "तमिलनाडु की लगभग 94% राशन दुकानें सहकारी समितियाँ चलाती हैं; महाराष्ट्र में ADS ने अनाज बैंक बनाए।"
          ],
          "cells_en": [
            "Tamil Nadu Co-ops & ADS (Maharashtra)",
            "Fair Price Shops & Grain Banks",
            "Nearly 94% of Tamil Nadu’s ration shops are run by cooperatives; ADS built village Grain Banks in Maharashtra."
          ]
        }
      ]
    },
    "concept_md_hi": "### सार्वजनिक वितरण प्रणाली (PDS) की प्रमुख समस्याएँ और सुधार\n- **चुनौतियाँ:**\n  1. **भंडारण की समस्या:** FCI के गोदामों में अक्सर न्यूनतम बफर मानक से अत्यधिक अनाज जमा होने से चूहों, नमी व खुले में सड़ने से बर्बादी होती है।\n  2. **राशन डीलरों की अनियमितता:** कुछ डीलरों द्वारा खुले बाजार में कालाबाजारी, कम तौलना, खराब गुणवत्ता का अनाज देना और दुकान नियमित न खोलना।\n  3. **असंतुलित फसल प्रवृत्ति:** केवल गेहूँ व धान पर अधिक MSP मिलने से किसान मोटे अनाज (ज्वार, बाजरा, मक्का) की खेती घटाते हैं और धान हेतु अत्यधिक भूजल दोहन होता है।\n- **आधुनिक सुधार:** बिहार में **ई-पॉस (e-PoS) बायोमेट्रिक मशीन**, **वन नेशन-वन राशन कार्ड (ONORC — प्रवासी बिहारी मजदूर देश में कहीं भी राशन ले सकते हैं!)**, तथा ऑनलाइन स्टॉक ट्रैकिंग से कालाबाजारी पर बड़ा अंकुश लगा है।",
    "concept_md_en": "### Key Challenges of PDS and Modern Reforms\n- **Challenges:**\n  1. **Overflowing Storage & Wastage:** FCI granaries sometimes hold stocks far above buffer norms, risking rotting and pest losses.\n  2. **Dealer Malpractices:** Diverting grain to open markets, under-weighing, inferior stock, and irregular shop hours.\n  3. **Crop Imbalance:** High MSP concentrated on wheat and paddy discourages coarse grains (millets/maize) and strains groundwater.\n- **Modern Reforms:** Bihar’s **e-PoS biometric machines**, **One Nation One Ration Card (ONORC — enabling migrant Bihar workers to draw ration anywhere in India)**, and digital stock portals sharply curb leakages.",
    "exam_tip_hi": "दो शानदार OMR तथ्य याद रखें: **तमिलनाडु में ~94% राशन दुकानें सहकारी समितियों** द्वारा चलती हैं, और **अमूल (गुजरात)** ने भारत में **\"श्वेत क्रांति\" (दूध उत्पादन)** लाई (जनक: डॉ. वर्गीज कुरियन)!",
    "exam_tip_en": "High-yield MCQ facts: **~94% of Tamil Nadu’s ration shops** are cooperative-run, and **AMUL (Gujarat)** led India’s **White Revolution** (Dr. Verghese Kurien)!",
    "glossary_terms": [
      {
        "term_hi": "श्वेत क्रांति (White Revolution)",
        "term_en": "White Revolution",
        "pronunciation_hi": "श्वे-त क्रां-ति",
        "definition_hi": "सहकारी दुग्ध समितियों (अमूल / ऑपरेशन फ्लड — डॉ. वर्गीज कुरियन) द्वारा भारत में दूध उत्पादन में अभूतपूर्व वृद्धि।",
        "definition_en": "Massive surge in India’s milk production led by dairy cooperatives (AMUL / Operation Flood — Dr. Verghese Kurien)."
      },
      {
        "term_hi": "अनाज बैंक (Grain Bank)",
        "term_en": "Grain Bank",
        "pronunciation_hi": "अ-ना-ज बैं-क",
        "definition_hi": "महाराष्ट्र में एकेडमी ऑफ डेवलपमेंट साइंस (ADS) की पहल से ग्रामीण स्तर पर स्थापित सामुदायिक अनाज भंडार।",
        "definition_en": "Community grain reserves set up across Maharashtra with support from the Academy of Development Science (ADS)."
      }
    ],
    "quick_check": {
      "q_hi": "भारत के किस राज्य में लगभग 94% उचित दर (राशन) दुकानें सहकारी समितियों द्वारा चलाई जाती हैं?",
      "q_en": "In which Indian state are nearly 94% of Fair Price Shops run by cooperatives?",
      "answer_hi": "**तमिलनाडु** में।",
      "answer_en": "In **Tamil Nadu**."
    }
  },
  {
    "id": "sst9-13-sec4",
    "order": 4,
    "heading_hi": "4. बिहार में कृषि एवं कृषक मजदूर (SCERT बिहार विशेष अध्याय)",
    "heading_en": "4. Agriculture & Agricultural Labourers in Bihar (SCERT Bihar Special Chapter)",
    "analogy_hi": "बिहार की लगभग तीन-चौथाई आबादी सीधे कृषि पर निर्भर है। खेत में धान रोपने, सोहनी करने और गेहूँ काटने वाले वे **भूमिहीन कृषक मजदूर (Agricultural Labourers)** जो दिन-रात पसीना बहाकर पूरे देश का पेट भरते हैं — उनकी समस्याओं और अधिकारों को समझना हर बिहार विद्यार्थी का कर्तव्य है।",
    "analogy_en": "Nearly three-fourths of Bihar’s people rely on agriculture. Understanding the struggles and legal rights of **landless agricultural labourers** — whose sweat feeds the entire nation — is essential in SCERT Bihar Class 9 Economics.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार के कृषक मजदूरों की समस्याएँ एवं सरकारी कल्याण उपाय",
      "title_en": "Problems of Agricultural Labourers in Bihar & Government Welfare Measures",
      "headers_hi": [
        "कृषक मजदूरों की मुख्य समस्या",
        "जमीनी प्रभाव",
        "समाधान एवं कल्याण योजनाएँ"
      ],
      "headers_en": [
        "Core Problem of Farm Labourers",
        "Ground Impact",
        "Solutions & Welfare Schemes"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. मौसमी व अनियमित रोजगार",
            "वर्ष के 4–5 महीने खाली बैठना; परिवार पालने हेतु दूसरे राज्यों में पलायन।",
            "मनरेगा (100 दिन रोजगार), बहुविध खेती व ग्रामीण डेयरी/गैर-कृषि कार्य।"
          ],
          "cells_en": [
            "1. Seasonal & Irregular Work",
            "4–5 idle months annually forcing workers to relocate to distant cities.",
            "MGNREGA (100 days), multiple cropping & rural dairy/non-farm jobs."
          ]
        },
        {
          "cells_hi": [
            "2. कम मजदूरी व असंगठित क्षेत्र",
            "संघ न होने से मोलभाव की शक्ति कम; महिलाओं को प्रायः पुरुषों से कम मजदूरी।",
            "न्यूनतम मजदूरी अधिनियम (1948) का कड़ा पालन व समान कार्य हेतु समान वेतन।"
          ],
          "cells_en": [
            "2. Low Wages & Unorganized Nature",
            "Weak bargaining power; gender wage disparities.",
            "Strict enforcement of Minimum Wages Act (1948) & equal pay for equal work."
          ]
        },
        {
          "cells_hi": [
            "3. ऋणग्रस्तता (महाजन का कर्जजाल)",
            "बीमारी या शादी हेतु ऊँचे ब्याज पर कर्ज जिससे बंधुआ मजदूरी का खतरा।",
            "किसान क्रेडिट कार्ड (KCC), सहकारी बैंक, जीविका SHG व सस्ता संस्थागत ऋण।"
          ],
          "cells_en": [
            "3. Indebtedness (Moneylender Trap)",
            "High-interest loans risking debt bondage.",
            "Kisan Credit Card (KCC), cooperative banks & Bihar JEEViKA SHG credit."
          ]
        },
        {
          "cells_hi": [
            "4. बाढ़-सुखाड़ व कृषि जोतों का छोटा आकार",
            "उत्तरी बिहार में बाढ़ व दक्षिणी बिहार में सुखाड़ से फसल व मजदूरी दोनों चौपट।",
            "फसल बीमा, नहर-नलकूप सिंचाई, बिहार कृषि रोड मैप व भूमि चकबंदी।"
          ],
          "cells_en": [
            "4. Floods, Droughts & Tiny Plots",
            "North Bihar floods & South Bihar droughts ruin crops and wages.",
            "Crop insurance, canal/tubewell irrigation & Bihar Agriculture Road Map."
          ]
        }
      ]
    },
    "concept_md_hi": "### बिहार में कृषि की विशेषताएँ एवं कृषक मजदूरों के वर्ग\n- **कृषक मजदूर की परिभाषा:** वे ग्रामीण श्रमिक जिनके पास स्वयं की कृषि भूमि नहीं होती (या इतनी छोटी होती है कि परिवार का भरण-पोषण न हो सके) और जो जीविका के लिए दूसरों के खेतों में मजदूरी करते हैं।\n- **कृषक मजदूर के दो वर्ग:** (1) **भूमिहीन मजदूर** (पूरी तरह दूसरों की खेती पर निर्भर) और (2) **सीमांत किसान-मजदूर** (अति-लघु खेत के साथ खाली समय में मजदूरी करने वाले)।\n- **बिहार कृषि सुधार प्रयास:** बिहार सरकार के **कृषि रोड मैप** द्वारा धान-गेहूँ-मक्का की उत्पादकता बढ़ाने, जैविक कॉरिडोर (गंगा किनारे), **किसान क्रेडिट कार्ड (KCC)**, **ई-श्रम कार्ड** सामाजिक सुरक्षा तथा **न्यूनतम मजदूरी अधिनियम** के क्रियान्वयन पर बल दिया गया है।",
    "concept_md_en": "### Bihar’s Agriculture & Categories of Agricultural Labourers\n- **Definition:** Rural workers who own no land (or tiny uneconomic plots) and earn their livelihood by working for wages on others’ farms.\n- **Two Categories:** (1) **Landless Labourers** (fully dependent on wage work) and (2) **Marginal Farmer-Labourers** (cultivating tiny holdings while also working for wages).\n- **Bihar Agri-Reform Efforts:** Bihar’s **Agriculture Road Maps** focus on boosting paddy/wheat/maize productivity, the Ganga Organic Corridor, **Kisan Credit Card (KCC)**, **e-Shram** worker registration, and enforcing the **Minimum Wages Act**.",
    "exam_tip_hi": "SCERT बिहार विशेष तथ्य: भारत में **न्यूनतम मजदूरी अधिनियम (Minimum Wages Act)** वर्ष **1948** में पारित हुआ था और **किसान क्रेडिट कार्ड (KCC)** वर्ष **1998** में शुरू हुई!",
    "exam_tip_en": "SCERT Bihar exam hits: India’s **Minimum Wages Act** was enacted in **1948** and the **Kisan Credit Card (KCC)** launched in **1998**!",
    "glossary_terms": [
      {
        "term_hi": "कृषक मजदूर (Agricultural Labourer)",
        "term_en": "Agricultural Labourer",
        "pronunciation_hi": "कृ-ष-क म-ज-दू-र",
        "definition_hi": "ग्रामीण क्षेत्र का वह भूमिहीन या अति-सीमांत श्रमिक जो जीविका हेतु दूसरों के खेतों में नकद या अनाज मजदूरी पर कार्य करता है।",
        "definition_en": "Landless or marginal rural worker earning wages in cash or kind by working on others’ farms."
      },
      {
        "term_hi": "किसान क्रेडिट कार्ड (KCC)",
        "term_en": "Kisan Credit Card (KCC)",
        "pronunciation_hi": "कि-सा-न क्रे-डि-ट का-र्ड",
        "definition_hi": "1998 में प्रारंभ बैंकिंग सुविधा जिससे किसानों को बीज, खाद व कृषि उपकरण हेतु समय पर कम ब्याज वाला संस्थागत ऋण मिलता है।",
        "definition_en": "1998 banking facility providing timely, low-interest institutional credit to farmers for seeds and inputs."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में न्यूनतम मजदूरी अधिनियम किस वर्ष पारित हुआ और किसान क्रेडिट कार्ड (KCC) योजना कब शुरू हुई?",
      "q_en": "In which years were the Minimum Wages Act and Kisan Credit Card (KCC) introduced?",
      "answer_hi": "न्यूनतम मजदूरी अधिनियम: **1948** · किसान क्रेडिट कार्ड (KCC): **1998**।",
      "answer_en": "Minimum Wages Act: **1948** · Kisan Credit Card (KCC): **1998**."
    }
  },
  {
    "id": "sst9-13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार *अर्थशास्त्र कक्षा 9* के \"भारत में खाद्य सुरक्षा\" तथा \"कृषि एवं कृषक मजदूर\" के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक उत्तर नीचे संकलित हैं।",
    "analogy_en": "Standard textbook solutions for SCERT Bihar Class 9 Economics chapters on Food Security and Agriculture & Agricultural Labourers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 13)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 13)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "खाद्य सुरक्षा के तीन मुख्य आयाम कौन-से हैं?",
            "खाद्य की उपलब्धता, प्रत्येक व्यक्ति तक पहुँच और खरीदने का सामर्थ्य।"
          ],
          "cells_en": [
            "Name the three dimensions of food security.",
            "Availability, Accessibility, and Affordability of food."
          ]
        },
        {
          "cells_hi": [
            "भारतीय खाद्य निगम (FCI) की स्थापना कब हुई थी?",
            "14 जनवरी 1965 को।"
          ],
          "cells_en": [
            "When was the Food Corporation of India (FCI) established?",
            "14 January 1965."
          ]
        },
        {
          "cells_hi": [
            "बफर स्टॉक (Buffer Stock) सरकार क्यों बनाती है?",
            "अनाज की कमी वाले क्षेत्रों, गरीब वर्गों और बाढ़-सुखाड़ जैसी आपदाओं में सस्ता अनाज उपलब्ध कराने हेतु।"
          ],
          "cells_en": [
            "Why does the government maintain a Buffer Stock?",
            "To supply grain to deficit areas, poor families, and disaster-hit regions at low prices."
          ]
        },
        {
          "cells_hi": [
            "राष्ट्रीय खाद्य सुरक्षा अधिनियम (NFSA) किस वर्ष पारित हुआ?",
            "वर्ष 2013 में (75% ग्रामीण व 50% शहरी जनसंख्या को कवरेज)।"
          ],
          "cells_en": [
            "When was the National Food Security Act (NFSA) passed?",
            "In 2013 (covering 75% rural and 50% urban population)."
          ]
        },
        {
          "cells_hi": [
            "श्वेत क्रांति (दूध उत्पादन) से जुड़ी गुजरात की प्रमुख सहकारी संस्था कौन-सी है?",
            "अमूल (AMUL — आनंद, गुजरात); बिहार में सुधा डेयरी (COMFED)।"
          ],
          "cells_en": [
            "Which Gujarat cooperative led the White Revolution?",
            "AMUL (Anand, Gujarat); in Bihar, Sudha Dairy (COMFED)."
          ]
        },
        {
          "cells_hi": [
            "बिहार के कृषक मजदूरों की दो सबसे बड़ी समस्याएँ क्या हैं?",
            "मौसमी बेरोज़गारी / कम मजदूरी और महाजनी कर्ज का बोझ।"
          ],
          "cells_en": [
            "State two major problems of Bihar’s agricultural labourers.",
            "Seasonal unemployment / low wages and high-interest informal debt."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: न्यूनतम समर्थन मूल्य (MSP) और निर्गम कीमत (Issue Price) में क्या अंतर है?**\n- **उत्तर:** **न्यूनतम समर्थन मूल्य (MSP)** वह पूर्व-घोषित कीमत है जो सरकार (FCI) बुआई से पहले घोषित करती है और जिस पर किसानों से अनाज खरीदती है। इसके विपरीत, **निर्गम कीमत (Issue Price)** बाजार भाव से काफी कम वह रियायती मूल्य है जिस पर सरकार बफर स्टॉक का अनाज राशन दुकानों के जरिए गरीब परिवारों को बेचती है।\n\n**प्रश्न 2: आपदा (जैसे बिहार की बाढ़ या सुखाड़) के समय खाद्य सुरक्षा कैसे प्रभावित होती है?**\n- **उत्तर:** बाढ़ या सूखे से फसल नष्ट हो जाती है जिससे खाद्यान्न का कुल उत्पादन घटता है। कमी के कारण अनाज के दाम तेजी से बढ़ जाते हैं और गरीब मजदूरों की मजदूरी बंद हो जाने से वे अनाज खरीदने में असमर्थ हो जाते हैं — लंबे समय तक ऐसी स्थिति रहने पर भुखमरी व अकाल का खतरा पैदा होता है।\n\n**प्रश्न 3: बिहार के कृषक मजदूरों की दशा सुधारने के चार उपाय लिखें।**\n- **उत्तर:** (1) न्यूनतम मजदूरी अधिनियम का सख्त पालन, (2) मनरेगा व ग्रामीण गैर-कृषि रोजगार (डेयरी, मखाना) का विस्तार, (3) महाजनों से मुक्ति हेतु सस्ता बैंक/जीविका ऋण व KCC, और (4) मजदूरों के बच्चों हेतु शिक्षा, स्वास्थ्य व ई-श्रम सामाजिक सुरक्षा।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: Distinguish Minimum Support Price (MSP) and Issue Price.**\n- **Answer:** **MSP** is the pre-sowing price paid by FCI to procure grain from farmers; **Issue Price** is the much lower subsidized price at which Buffer Stock grain is distributed to poor consumers through PDS Fair Price Shops.\n\n**Q2: How is food security affected during a disaster like floods or drought?**\n- **Answer:** Crop loss reduces total food production, causing shortages and sharp price rises. Simultaneously, farm labourers lose wages and purchasing power — risking starvation or famine without timely Buffer Stock relief.\n\n**Q3: Suggest four measures to uplift Bihar’s agricultural labourers.**\n- **Answer:** (1) Enforce Minimum Wages Act strictly, (2) expand MGNREGA and non-farm jobs (dairy/makhana), (3) provide cheap bank/JEEViKA credit and KCC, and (4) ensure education, healthcare, and e-Shram social security.",
    "exam_tip_hi": "ध्यान दें: **एकेडमी ऑफ डेवलपमेंट साइंस (ADS)** महाराष्ट्र में **अनाज बैंक (Grain Banks)** स्थापित करने के लिए प्रसिद्ध है — यह OMR में अक्सर पूछा जाता है!",
    "exam_tip_en": "High-frequency MCQ fact: **Academy of Development Science (ADS)** established **Grain Banks** across Maharashtra!",
    "glossary_terms": [
      {
        "term_hi": "उचित दर दुकान (Fair Price Shop)",
        "term_en": "Fair Price Shop (Ration Shop)",
        "pronunciation_hi": "उ-चि-त द-र दु-का-न",
        "definition_hi": "सरकार द्वारा अधिकृत राशन दुकान जहाँ राशन कार्डधारियों को नियंत्रित रियायती कीमत पर अनाज, चीनी व केरोसिन उपलब्ध कराया जाता है।",
        "definition_en": "Government-authorized ration shop selling subsidized grain and essentials to ration-card holders."
      },
      {
        "term_hi": "राष्ट्रीय खाद्य सुरक्षा अधिनियम (2013)",
        "term_en": "National Food Security Act (2013)",
        "pronunciation_hi": "रा-ष्ट्री-य खा-द्य सु-र-क्षा अ-धि-नि-य-म",
        "definition_hi": "2013 का केंद्रीय कानून जो देश की 75% ग्रामीण और 50% शहरी आबादी को अत्यंत सस्ते अनाज का कानूनी अधिकार प्रदान करता है।",
        "definition_en": "2013 central Act granting legal right to subsidized food grains to 75% rural and 50% urban citizens."
      }
    ],
    "quick_check": {
      "q_hi": "राष्ट्रीय खाद्य सुरक्षा अधिनियम (2013) के तहत भारत की कितने प्रतिशत ग्रामीण और शहरी जनसंख्या को सस्ता अनाज पाने का कानूनी अधिकार है?",
      "q_en": "What percentages of rural and urban population are covered under NFSA (2013)?",
      "answer_hi": "**75% ग्रामीण** और **50% शहरी** जनसंख्या को।",
      "answer_en": "**75% rural** and **50% urban** population."
    }
  },
  {
    "id": "sst9-13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "बंगाल अकाल (1943), FCI बफर स्टॉक, MSP बनाम निर्गम कीमत, राशन कार्ड (AAY/BPL) और बिहार के कृषक मजदूर — इस प्रश्न बैंक से कक्षा 9 वार्षिक परीक्षा के पूरे अंक पक्के करें!",
    "analogy_en": "Bengal Famine (1943), FCI Buffer Stock, MSP vs Issue Price, PDS Ration Cards, and Bihar farm labourers form the core annual exam pool below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 13)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 13)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "1943 के बंगाल अकाल में लगभग कितने लोगों की मृत्यु हुई थी?",
            "1M",
            "लगभग 30 लाख लोगों की मृत्यु।"
          ],
          "cells_en": [
            "1",
            "Roughly how many died in the 1943 Bengal Famine?",
            "1M",
            "Approximately 30 lakh people."
          ]
        },
        {
          "cells_hi": [
            "2",
            "भारत में हरित क्रांति के जनक किसे माना जाता है?",
            "1M",
            "डॉ. एम.एस. स्वामीनाथन (जुलाई 1968 \"गेहूँ क्रांति\" डाक टिकट)।"
          ],
          "cells_en": [
            "2",
            "Who is known as the Father of India’s Green Revolution?",
            "1M",
            "Dr. M.S. Swaminathan (July 1968 Wheat Revolution stamp)."
          ]
        },
        {
          "cells_hi": [
            "3",
            "दीर्घकालिक और मौसमी भुखमरी में अंतर लिखें।",
            "2M",
            "दीर्घकालिक: लगातार कम आय से स्थायी कमी; मौसमी: खेती के खाली महीनों में।"
          ],
          "cells_en": [
            "3",
            "Distinguish Chronic and Seasonal Hunger.",
            "2M",
            "Chronic: persistent low-income deficit; Seasonal: off-season farm/work gap."
          ]
        },
        {
          "cells_hi": [
            "4",
            "खाद्य सुरक्षा में अमूल और बिहार की सुधा डेयरी की भूमिका लिखें।",
            "2M",
            "सहकारी समितियाँ पशुपालकों को उचित दाम व उपभोक्ताओं को शुद्ध सस्ता दूध देती हैं।"
          ],
          "cells_en": [
            "4",
            "Explain the role of AMUL and Bihar’s Sudha Dairy.",
            "2M",
            "Dairy cooperatives pay fair farmer prices and supply affordable pure milk."
          ]
        },
        {
          "cells_hi": [
            "5",
            "भारत में बफर स्टॉक और सार्वजनिक वितरण प्रणाली (PDS) की कार्यप्रणाली व सुधार लिखें।",
            "5M",
            "MSP खरीद -> FCI भंडारण -> निर्गम कीमत -> PDS राशन (AAY/BPL/NFSA 2013) + e-PoS/ONORC।"
          ],
          "cells_en": [
            "5",
            "Explain India’s Buffer Stock & PDS system plus modern reforms.",
            "5M",
            "MSP -> FCI storage -> Issue Price -> PDS (AAY/BPL/NFSA 2013) + e-PoS/ONORC."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: वन नेशन-वन राशन कार्ड (ONORC) बिहार के प्रवासी मजदूरों के लिए क्यों अत्यंत उपयोगी है?**\n- **उत्तर:** बिहार के लाखों श्रमिक रोजगार हेतु दिल्ली, पंजाब, महाराष्ट्र या गुजरात जाते हैं। **वन नेशन-वन राशन कार्ड** के कारण अब वे अपने ही बिहार के राशन कार्ड से देश के किसी भी राज्य की e-PoS राशन दुकान से अपने हिस्से का सस्ता अनाज ले सकते हैं, जिससे उनकी खाद्य सुरक्षा सुनिश्चित होती है।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- **खाद्य सुरक्षा प्रणाली** पर 5-अंकीय प्रश्न में: 3 आयाम (उपलब्धता-पहुँच-सामर्थ्य), हरित क्रांति, FCI बफर स्टॉक, MSP बनाम निर्गम कीमत, PDS (AAY/NFSA 2013) और सहकारी समितियाँ (सुधा/अमूल) लिखने पर शत-प्रतिशत अंक मिलते हैं।",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: Why is One Nation One Ration Card (ONORC) especially valuable for migrant workers from Bihar?**\n- **Answer:** Millions of Bihar workers migrate temporarily to Delhi, Punjab, or Maharashtra. **ONORC** allows them to draw their entitled subsidized food grain from any e-PoS ration shop nationwide using their existing Bihar ration card.\n\n### Model 5-Mark Answer Strategy\n- Integrate the 3 dimensions, Green Revolution, FCI Buffer Stock, MSP vs Issue Price, PDS/NFSA 2013, and cooperatives (Sudha/AMUL) for full 5/5 marks.",
    "exam_tip_hi": "अंत्योदय (AAY) कार्ड पर **प्रति परिवार 35 किग्रा/माह** अनाज मिलता है और प्राथमिकता (BPL) कार्ड पर **प्रति व्यक्ति 5 किग्रा/माह** — यह अंतर जरूर याद रखें!",
    "exam_tip_en": "Remember exact NFSA grain quotas: **AAY = 35 kg per family/month**; **Priority (BPL) = 5 kg per person/month**!",
    "glossary_terms": [
      {
        "term_hi": "भारतीय खाद्य निगम (FCI)",
        "term_en": "Food Corporation of India (FCI)",
        "pronunciation_hi": "भा-र-ती-य खा-द्य नि-ग-म",
        "definition_hi": "1965 में स्थापित केंद्रीय संस्था जो किसानों से MSP पर गेहूँ-चावल खरीदकर बफर स्टॉक बनाती है और राज्यों को वितरित करती है।",
        "definition_en": "Central agency founded in 1965 to procure grain at MSP, maintain Buffer Stock, and supply PDS."
      },
      {
        "term_hi": "एकीकृत बाल विकास सेवाएँ (ICDS)",
        "term_en": "Integrated Child Development Services",
        "pronunciation_hi": "ए-की-कृ-त बा-ल वि-का-स से-वा-एँ",
        "definition_hi": "1975 में प्रारंभ योजना जो आँगनबाड़ी केंद्रों द्वारा 6 वर्ष से कम बच्चों व माताओं को पोषण और प्रारंभिक स्वास्थ्य सेवा देती है।",
        "definition_en": "1975 programme delivering child and maternal nutrition via village Anganwadi centres."
      }
    ],
    "quick_check": {
      "q_hi": "एकीकृत बाल विकास सेवाएँ (ICDS — आँगनबाड़ी) भारत में प्रायोगिक रूप से किस वर्ष शुरू हुई थीं?",
      "q_en": "In which year was ICDS (Anganwadi nutrition programme) launched on an experimental basis in India?",
      "answer_hi": "वर्ष **1975** में।",
      "answer_en": "In **1975**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "3 खाद्य आयाम",
      "fact_hi": "उपलब्धता (Availability) · पहुँच (Accessibility) · सामर्थ्य (Affordability)।",
      "fact_en": "Availability · Accessibility · Affordability."
    },
    {
      "tag": "1943 बंगाल अकाल",
      "fact_hi": "भारत का सबसे भयानक अकाल — लगभग 30 लाख मौतें (कृषि मजदूर, मछुआरे सर्वाधिक प्रभावित)।",
      "fact_en": "India’s worst famine — ~30 lakh deaths (farm labourers and fishers worst hit)."
    },
    {
      "tag": "1965 (FCI) / 1968 (गेहूँ क्रांति)",
      "fact_hi": "1965 में भारतीय खाद्य निगम (FCI) की स्थापना; जुलाई 1968 में \"गेहूँ क्रांति\" डाक टिकट (डॉ. एम.एस. स्वामीनाथन)।",
      "fact_en": "FCI founded 1965; July 1968 \"Wheat Revolution\" stamp (Dr. M.S. Swaminathan)."
    },
    {
      "tag": "MSP बनाम निर्गम कीमत",
      "fact_hi": "MSP पर FCI किसान से अनाज खरीदती है; कम निर्गम कीमत (Issue Price) पर PDS से गरीबों को बाँटती है।",
      "fact_en": "FCI buys from farmers at MSP and distributes via PDS at lower Issue Price."
    },
    {
      "tag": "NFSA (2013) व ICDS (1975)",
      "fact_hi": "NFSA 2013: 75% ग्रामीण व 50% शहरी को सस्ता अनाज (AAY 35 किग्रा/परिवार, BPL 5 किग्रा/व्यक्ति)।",
      "fact_en": "NFSA 2013 covers 75% rural & 50% urban (AAY 35 kg/family, Priority 5 kg/person)."
    },
    {
      "tag": "सहकारी व कृषि मजदूर",
      "fact_hi": "सुधा डेयरी (COMFED बिहार 1983), अमूल (गुजरात), तमिलनाडु 94% सहकारी PDS · न्यूनतम मजदूरी कानून (1948) · KCC (1998)।",
      "fact_en": "Sudha Dairy (Bihar 1983), AMUL, TN 94% co-op PDS · Minimum Wages Act (1948) · KCC (1998)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "MSP और निर्गम कीमत (Issue Price) के अर्थ आपस में बदल देना।",
      "mistake_en": "Swapping MSP with Issue Price.",
      "fix_hi": "**MSP** = किसान को मिलने वाला खरीद मूल्य; **निर्गम कीमत** = राशन दुकान पर गरीब उपभोक्ता को मिलने वाला सस्ता मूल्य।",
      "fix_en": "**MSP** = procurement price paid to farmers; **Issue Price** = subsidized price for PDS consumers."
    },
    {
      "mistake_hi": "हरित क्रांति (अनाज) और श्वेत क्रांति (दूध) के जनकों में भ्रम।",
      "mistake_en": "Confusing Green Revolution (grain) and White Revolution (milk) pioneers.",
      "fix_hi": "भारत में **हरित क्रांति जनक = डॉ. एम.एस. स्वामीनाथन**; **श्वेत क्रांति जनक = डॉ. वर्गीज कुरियन (अमूल)**।",
      "fix_en": "**Green Revolution = Dr. M.S. Swaminathan**; **White Revolution = Dr. Verghese Kurien (AMUL)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "खाद्य सुरक्षा के 3 आयाम, 1943 बंगाल अकाल एवं दीर्घकालिक/मौसमी भुखमरी",
      "topic_en": "3 Pillars of Food Security, 1943 Bengal Famine & Types of Hunger",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "FCI बफर स्टॉक, MSP, PDS/NFSA 2013, सुधा/अमूल व बिहार के कृषक मजदूर",
      "topic_en": "FCI Buffer Stock, MSP, PDS/NFSA 2013 & Bihar Farm Labourers",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 8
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
  'bseb-9-sst-ch13',
  3,
  'छात्र खाद्य सुरक्षा के तीनों आयामों, 1943 बंगाल अकाल के सबक, FCI बफर स्टॉक व PDS राशन प्रणाली, सहकारी समितियों (सुधा/अमूल) तथा बिहार के कृषक मजदूरों की समस्याओं व अधिकारों को स्पष्ट कर सकेंगे।',
  'Students will explain the 3 pillars of food security, lessons of the 1943 Bengal Famine, FCI Buffer Stock & PDS, dairy cooperatives (Sudha/AMUL), and welfare of Bihar’s farm labourers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "खाद्य सुरक्षा के 3 आयाम, 1943 बंगाल अकाल और भुखमरी के 2 रूप",
    "phase_en": "3 Pillars of Food Security, 1943 Bengal Famine & Types of Hunger",
    "teacher_action_hi": "बिहार बाढ़ के उदाहरण से उपलब्धता, पहुँच और सामर्थ्य तीनों समझाएँ। 1943 के बंगाल अकाल (30 लाख मौतें) और दीर्घकालिक बनाम मौसमी भुखमरी का अंतर बोर्ड पर स्पष्ट करें।",
    "teacher_action_en": "Use a Bihar flood scenario to unpack Availability, Accessibility, and Affordability; explain the 1943 Bengal Famine and Chronic vs Seasonal Hunger.",
    "student_check_hi": "पूछें: \"खाद्य सुरक्षा के तीनों आयाम कौन-से हैं?\" व \"मौसमी भुखमरी किन महीनों में दिखती है?\"",
    "student_check_en": "Check: Name the 3 food security pillars and explain when seasonal hunger occurs."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "हरित क्रांति, FCI (1965), बफर स्टॉक, MSP बनाम निर्गम कीमत व PDS राशन",
    "phase_en": "Green Revolution, FCI, Buffer Stock, MSP vs Issue Price & PDS",
    "teacher_action_hi": "ब्लैकबोर्ड पर किसान -> MSP -> FCI गोदाम -> निर्गम कीमत -> राशन दुकान का प्रवाह चित्र बनाएँ। AAY (35 किग्रा), BPL (5 किग्रा/व्यक्ति) व NFSA 2013 समझाएँ।",
    "teacher_action_en": "Draw the Farmer -> MSP -> FCI -> Issue Price -> PDS pipeline; unpack AAY, BPL/Priority cards, and NFSA 2013.",
    "student_check_hi": "त्वरित जाँच: \"MSP और निर्गम कीमत में क्या अंतर है?\" व \"FCI की स्थापना कब हुई?\"",
    "student_check_en": "Quick check: Distinguish MSP vs Issue Price; when was FCI established?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "सहकारी समितियाँ (सुधा डेयरी/अमूल) एवं बिहार के कृषि व कृषक मजदूर",
    "phase_en": "Cooperatives (Sudha Dairy/AMUL) & Bihar’s Agricultural Labourers",
    "teacher_action_hi": "बिहार की सुधा डेयरी (COMFED), गुजरात के अमूल व महाराष्ट्र के अनाज बैंक (ADS) के उदाहरण दें। बिहार के भूमिहीन कृषक मजदूरों की 4 समस्याएँ व KCC/न्यूनतम मजदूरी कानून समझाएँ।",
    "teacher_action_en": "Showcase Sudha Dairy (Bihar), AMUL, and ADS Grain Banks; analyze the 4 problems and legal protections of Bihar’s landless farm labourers.",
    "student_check_hi": "छात्र अपने गाँव के राशन कार्ड और सुधा/मध्याह्न भोजन से खाद्य सुरक्षा के 2 लाभ बताएँ।",
    "student_check_en": "Students share 2 real ways PDS, Mid-Day Meals, or Sudha Dairy help their village."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: खाद्य सुरक्षा, PDS और बिहार के कृषक मजदूर",
    "heading_en": "Blackboard Summary: Food Security, PDS & Farm Labourers",
    "points_hi": [
      "3 आयाम: उपलब्धता + पहुँच + सामर्थ्य | 1943 बंगाल अकाल (30 लाख मौतें) | दीर्घकालिक व मौसमी भुखमरी",
      "श्रृंखला: किसान -> MSP -> FCI (1965) बफर स्टॉक -> निर्गम कीमत -> PDS राशन दुकान (NFSA 2013: 75% ग्रामीण, 50% शहरी)",
      "सहकारी समितियाँ: सुधा डेयरी (COMFED बिहार), अमूल (श्वेत क्रांति), मदर डेयरी, तमिलनाडु (94% सहकारी राशन)",
      "कृषक मजदूर (बिहार): समस्या — मौसमी काम, कम मजदूरी, कर्ज | उपाय — न्यूनतम मजदूरी कानून (1948), KCC (1998), मनरेगा"
    ],
    "points_en": [
      "3 Pillars: Availability + Accessibility + Affordability | 1943 Bengal Famine (30 lakh)",
      "Chain: Farmer -> MSP -> FCI (1965) Buffer Stock -> Issue Price -> PDS (NFSA 2013: 75% rural, 50% urban)",
      "Cooperatives: Sudha Dairy (Bihar), AMUL (White Rev), Mother Dairy, TN (94% co-op PDS)",
      "Bihar Farm Labourers: Minimum Wages Act (1948), KCC (1998), MGNREGA & ONORC"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"अनाज की यात्रा\" रोल-प्ले (किसान से राशन कार्ड तक)",
    "title_en": "Zero-Cost Activity: \"Journey of Grain\" Classroom Role-Play",
    "materials_hi": "4 कागज पट्टियाँ (किसान, FCI अधिकारी, PDS डीलर, राशन कार्डधारी परिवार)",
    "materials_en": "4 paper badges (Farmer, FCI Officer, PDS Dealer, Ration-Card Family)",
    "steps_hi": "4 छात्र क्रमशः MSP पर बिक्री, FCI बफर भंडारण, निर्गम कीमत पर आवंटन और e-PoS राशन वितरण का 3-मिनट मंचन करें। कक्षा चर्चा करे कि बाढ़ आने पर बफर स्टॉक कैसे अकाल रोकता है।",
    "steps_en": "4 students role-play MSP sale, FCI Buffer Storage, Issue Price transfer, and e-PoS PDS distribution; class discusses how Buffer Stock averts famine during Bihar floods."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "FCI, MSP, PDS, AAY, NFSA, ICDS और KCC — सभी सातों के पूर्ण रूप और मुख्य कार्य कॉपी में लिखें।",
    "task_en": "Write full forms and core functions of FCI, MSP, PDS, AAY, NFSA, ICDS, and KCC."
  },
  {
    "level": "BOARD",
    "task_hi": "न्यूनतम समर्थन मूल्य (MSP) और निर्गम कीमत (Issue Price) में अंतर स्पष्ट करें तथा बफर स्टॉक के दो लाभ लिखें।",
    "task_en": "Distinguish MSP from Issue Price and state two key benefits of Buffer Stock."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने स्कूल की मध्याह्न भोजन योजना (PM-POSHAN) या गाँव की राशन दुकान के कामकाज पर 6 पंक्तियों की संक्षिप्त रिपोर्ट लिखें।",
    "task_en": "Write a 6-line field note on how your school’s Mid-Day Meal or village Fair Price Shop strengthens local food security."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि देश में पर्याप्त अनाज पैदा हो जाना ही खाद्य सुरक्षा के लिए काफी है।",
    "misconception_en": "Students assume producing enough grain nationally guarantees food security.",
    "correction_hi": "उपलब्धता केवल पहला स्तंभ है — जब तक हर गरीब तक **पहुँच (PDS)** और खरीदने का **सामर्थ्य (आय/रियायती कीमत)** न हो, खाद्य सुरक्षा अधूरी है।",
    "correction_en": "Availability alone is not enough — **Accessibility** and **Affordability** are equally vital."
  },
  {
    "misconception_hi": "छात्र MSP को उपभोक्ता द्वारा दुकान पर दी जाने वाली कीमत समझ लेते हैं।",
    "misconception_en": "Students mistake MSP for the retail consumer price.",
    "correction_hi": "MSP वह न्यूनतम कीमत है जो **किसान को फसल बेचने पर** मिलती है, जबकि उपभोक्ता को राशन दुकान पर **निर्गम कीमत (Issue Price)** देनी होती है।",
    "correction_en": "MSP is paid to **farmers** during procurement; **Issue Price** is paid by **consumers** at PDS shops."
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
    '10000032-0013-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch13', 'खाद्य सुरक्षा के 3 स्तंभ व अकाल', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'खाद्य सुरक्षा के तीनों आयाम, 1943 बंगाल अकाल और भुखमरी के 2 रूप दोहराएँ।',
    'Recall the 3 pillars of food security, 1943 Bengal Famine, and the 2 forms of hunger.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "खाद्य सुरक्षा के 3 स्तंभ · 1943 बंगाल अकाल मौतें · दीर्घकालिक बनाम मौसमी भुखमरी — तुरंत बताएँ!",
  "front_en": "Recall the 3 dimensions of food security, 1943 Bengal Famine toll, and Chronic vs Seasonal hunger!",
  "back_hi": "3 स्तंभ: उपलब्धता (Availability) + पहुँच (Accessibility) + सामर्थ्य (Affordability) | 1943 बंगाल अकाल: ~30 लाख मौतें | दीर्घकालिक भुखमरी: स्थायी कम आय से लगातार कमी | मौसमी भुखमरी: कृषि के खाली महीनों में।",
  "back_en": "3 Pillars: Availability + Accessibility + Affordability | 1943 Bengal Famine: ~30 lakh deaths | Chronic: persistent low-income deficit | Seasonal: off-season work gap.",
  "pronunciation_hi": "उ-प-ल-ब्ध-ता · प-हुँ-च · सा-म-र्थ्य · बं-गा-ल अ-का-ल",
  "mnemonic_hi": "3 शब्द: उ-प-सा (उपलब्धता · पहुँच · सामर्थ्य) | 1943 बंगाल = 30 लाख!",
  "mnemonic_en": "3 As: Availability, Accessibility, Affordability | 1943 Bengal = 30 lakh!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch13', 'FCI, MSP, निर्गम कीमत व NFSA', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'FCI (1965), बफर स्टॉक, MSP बनाम निर्गम कीमत और NFSA 2013 याद करें।',
    'Recall FCI (1965), Buffer Stock, MSP vs Issue Price, and NFSA (2013).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "FCI स्थापना वर्ष · MSP बनाम निर्गम कीमत · NFSA 2013 कवरेज (ग्रामीण/शहरी) — तुरंत बोलें!",
  "front_en": "State FCI founding year, MSP vs Issue Price, and NFSA 2013 coverage!",
  "back_hi": "FCI: 1965 (बफर स्टॉक खरीद व भंडारण) | MSP: किसान से सरकारी खरीद मूल्य | निर्गम कीमत (Issue Price): राशन दुकान पर गरीबों को सस्ता बिक्री मूल्य | NFSA (2013): 75% ग्रामीण व 50% शहरी आबादी (AAY 35 किग्रा/परिवार, BPL 5 किग्रा/व्यक्ति)।",
  "back_en": "FCI: 1965 (Buffer Stock) | MSP: Procurement price paid to farmers | Issue Price: Subsidized PDS consumer price | NFSA (2013): 75% rural & 50% urban (AAY 35 kg/family, BPL 5 kg/person).",
  "pronunciation_hi": "भा-र-ती-य खा-द्य नि-ग-म · न्यू-न-त-म स-म-र्थ-न मू-ल्य · नि-र्ग-म की-म-त",
  "mnemonic_hi": "MSP = किसान को | Issue Price = गरीब उपभोक्ता को | NFSA 2013 = 75% गाँव / 50% शहर!",
  "mnemonic_en": "MSP -> Farmer | Issue Price -> PDS Buyer | NFSA 2013 -> 75% Rural / 50% Urban!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch13', 'खाद्य संस्था व सहकारी मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'प्रमुख खाद्य सुरक्षा संस्थाओं (स्तंभ A) को उनके सही राज्य/कार्य (स्तंभ B) से मिलाएँ:',
    'Match key food security institutions (Column A) with their state or role (Column B):',
    NULL, NULL,
    'सुधा डेयरी बिहार से, अमूल गुजरात (श्वेत क्रांति) से, ADS महाराष्ट्र अनाज बैंक से और FCI बफर स्टॉक से जुड़ा है।', 'Match Sudha with Bihar, AMUL with Gujarat, ADS with Maharashtra Grain Banks, FCI with Buffer Stock.',
    'सुधा डेयरी (बिहार COMFED), अमूल (गुजरात श्वेत क्रांति), ADS (महाराष्ट्र अनाज बैंक) और FCI (बफर स्टॉक व MSP खरीद)।', 'Sudha -> Bihar; AMUL -> Gujarat; ADS -> Maharashtra Grain Banks; FCI -> Buffer Stock.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "खाद्य सुरक्षा संस्थाओं और उनके योगदान का सही मिलान करें",
  "instruction_en": "Match each food security body with its exact role or state",
  "pairs": [
    {
      "id": "sst9-13-m1",
      "left_hi": "सुधा डेयरी (COMFED)",
      "left_en": "Sudha Dairy (COMFED)",
      "right_hi": "बिहार दुग्ध सहकारी संघ",
      "right_en": "Bihar Milk Cooperative Federation"
    },
    {
      "id": "sst9-13-m2",
      "left_hi": "अमूल (AMUL)",
      "left_en": "AMUL",
      "right_hi": "गुजरात — श्वेत क्रांति",
      "right_en": "Gujarat — White Revolution"
    },
    {
      "id": "sst9-13-m3",
      "left_hi": "एकेडमी ऑफ डेवलपमेंट साइंस (ADS)",
      "left_en": "Academy of Development Science (ADS)",
      "right_hi": "महाराष्ट्र — अनाज बैंक",
      "right_en": "Maharashtra — Grain Banks"
    },
    {
      "id": "sst9-13-m4",
      "left_hi": "भारतीय खाद्य निगम (FCI, 1965)",
      "left_en": "Food Corporation of India (FCI)",
      "right_hi": "MSP खरीद व बफर स्टॉक भंडारण",
      "right_en": "MSP Procurement & Buffer Stock"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch13', 'बफर स्टॉक व FCI वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'बफर स्टॉक और FCI की भूमिका पर सटीक वाक्य क्रमबद्ध करें:',
    'Assemble the accurate sentence on FCI and Buffer Stock:',
    NULL, NULL,
    '"भारतीय खाद्य निगम" से शुरू कर "भंडारण करता है" पर समाप्त करें।', 'Begin with "भारतीय खाद्य निगम" and conclude with "भंडारण करता है".',
    'भारतीय खाद्य निगम किसानों से अनाज खरीदकर बफर स्टॉक का भंडारण करता है।', 'The Food Corporation of India buys grain from farmers to store Buffer Stock.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "FCI व बफर स्टॉक की कार्यप्रणाली वाक्य सजाएँ",
  "prompt_en": "Order the sentence explaining FCI Buffer Stock procurement",
  "grammar_formula": "संस्था (भारतीय खाद्य निगम) + किसानों से अनाज खरीदकर + बफर स्टॉक का + भंडारण करता है",
  "tokens": [
    "भारतीय खाद्य निगम",
    "किसानों से",
    "अनाज खरीदकर",
    "बफर स्टॉक का",
    "भंडारण करता है"
  ],
  "distractors": [
    "रिजर्व बैंक",
    "विदेश में निर्यात"
  ],
  "correct_sentence": "भारतीय खाद्य निगम किसानों से अनाज खरीदकर बफर स्टॉक का भंडारण करता है",
  "pronunciation_hi": "भा-र-ती-य खा-द्य नि-ग-म कि-सा-नों से अ-ना-ज ख-री-द-क-र ब-फ-र स्टॉ-क का भं-डा-र-ण क-र-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch13', 'खाद्य सुरक्षा के 3 आयाम वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'खाद्य सुरक्षा के तीनों स्तंभों का सटीक परिभाषा वाक्य सजाएँ:',
    'Construct the complete definition sentence listing the 3 pillars of food security:',
    NULL, NULL,
    '"खाद्य सुरक्षा का अर्थ" से शुरू कर "और सामर्थ्य है" पर समाप्त करें।', 'Start with "खाद्य सुरक्षा का अर्थ" and finish with "और सामर्थ्य है".',
    'खाद्य सुरक्षा का अर्थ सभी लोगों के लिए भोजन की उपलब्धता पहुँच और सामर्थ्य है।', 'Food security means availability, accessibility, and affordability of food to all people.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "खाद्य सुरक्षा के तीनों आयामों का वाक्य सजाएँ",
  "prompt_en": "Arrange the three pillars of food security in one sentence",
  "grammar_formula": "खाद्य सुरक्षा का अर्थ + सभी लोगों के लिए + भोजन की उपलब्धता + पहुँच + और सामर्थ्य है",
  "tokens": [
    "खाद्य सुरक्षा का अर्थ",
    "सभी लोगों के लिए",
    "भोजन की उपलब्धता",
    "पहुँच",
    "और सामर्थ्य है"
  ],
  "distractors": [
    "केवल उत्पादन",
    "अकाल"
  ],
  "correct_sentence": "खाद्य सुरक्षा का अर्थ सभी लोगों के लिए भोजन की उपलब्धता पहुँच और सामर्थ्य है",
  "pronunciation_hi": "खा-द्य सु-र-क्षा का अ-र्थ स-भी लो-गों के लि-ए भो-ज-न की उ-प-ल-ब्ध-ता प-हुँ-च औ-र सा-म-र्थ्य है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch13', 'राशन PDS व ONORC प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'दरभंगा (बिहार) का एक भूमिहीन कृषक मजदूर परिवार कुछ महीनों के लिए काम की तलाश में लुधियाना (पंजाब) जाता है। उनके पास बिहार का प्राथमिकता राशन कार्ड है। वे लुधियाना में अपने परिवार की खाद्य सुरक्षा कैसे सुनिश्चित कर सकते हैं?',
    'A landless agricultural labourer family from Darbhanga (Bihar) holding a Bihar Priority Ration Card migrates temporarily to Ludhiana (Punjab) for work. How can they secure affordable grain there?',
    NULL, NULL,
    'वन नेशन-वन राशन कार्ड (ONORC) और e-PoS बायोमेट्रिक प्रणाली देश में कहीं भी राशन लेने की सुविधा देती है।', 'One Nation One Ration Card (ONORC) with e-PoS lets migrant cardholders draw ration anywhere in India.',
    'वन नेशन-वन राशन कार्ड (ONORC) व्यवस्था के अंतर्गत बिहार का राशन कार्डधारक देश के किसी भी राज्य (जैसे पंजाब) की e-PoS उचित दर दुकान से बायोमेट्रिक सत्यापन द्वारा अपने हिस्से का रियायती/निःशुल्क अनाज प्राप्त कर सकता है।', 'Under One Nation One Ration Card (ONORC), Bihar ration-card holders can collect their entitled grain from any e-PoS Fair Price Shop in Punjab via biometric verification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "खाद्य सुरक्षा प्रयोगशाला: प्रवासी कृषक मजदूर और राशन पोर्टेबिलिटी",
  "scene_title_en": "Food Security Lab: Migrant Farm Labourer & Ration Portability",
  "prompt_hi": "दरभंगा के प्रवासी परिवार के लिए सबसे सटीक खाद्य सुरक्षा उपाय चुनें:",
  "prompt_en": "Select the accurate food security solution for the Darbhanga migrant family:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "बिहार का राशन कार्ड फाड़ देना क्योंकि वह दूसरे राज्य में बिल्कुल अमान्य होता है",
      "label_en": "Discard the Bihar ration card assuming it is invalid outside Bihar"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल खुले बाजार से महँगा अनाज खरीदना और सरकारी सहायता छोड़ देना",
      "label_en": "Buy only expensive open-market grain and forfeit public entitlements"
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "\"वन नेशन-वन राशन कार्ड\" (ONORC) सुविधा के तहत लुधियाना की किसी भी नजदीकी e-PoS उचित दर (राशन) दुकान से अपने बिहार राशन कार्ड पर बायोमेट्रिक सत्यापन कर सस्ता/निःशुल्क अनाज प्राप्त करना",
      "label_en": "Use \"One Nation One Ration Card\" (ONORC) at any nearby e-PoS Fair Price Shop in Ludhiana with biometric verification to collect their entitled subsidized/free grain"
    },
    {
      "id": "c4",
      "icon": "MessageSquare",
      "label_hi": "अनाज लेने के लिए हर महीने ट्रेन से दरभंगा वापस आना",
      "label_en": "Travel by train back to Darbhanga every month solely to collect ration"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch13', '1943 बंगाल अकाल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत में वर्ष 1943 का सबसे भयानक अकाल (जिसमें लगभग 30 लाख लोगों की मृत्यु हुई) किस प्रांत में पड़ा था?',
    'In which Indian province did the devastating 1943 famine (killing ~30 lakh people) occur?',
    $json$[{"key":"A","text_hi":"बंगाल प्रांत","text_en":"Bengal Province"},{"key":"B","text_hi":"पंजाब प्रांत","text_en":"Punjab Province"},{"key":"C","text_hi":"गुजरात प्रांत","text_en":"Gujarat Province"},{"key":"D","text_hi":"केरल प्रांत","text_en":"Kerala Province"}]$json$::jsonb, 'A',
    'पूर्वी भारत का प्रमुख चावल उत्पादक प्रांत जहाँ 1943 में चावल के दाम अचानक आसमान छू गए।', 'Major eastern rice-growing province struck in 1943.',
    '1943 का सबसे भयानक अकाल बंगाल प्रांत में पड़ा था, जिसमें लगभग 30 लाख लोग मारे गए थे।', 'The devastating 1943 famine occurred in Bengal, claiming roughly 30 lakh lives.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch13', 'FCI स्थापना वर्ष', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत में किसानों से अनाज खरीदकर बफर स्टॉक बनाने वाली संस्था "भारतीय खाद्य निगम (FCI)" की स्थापना कब हुई थी?',
    'In which year was the Food Corporation of India (FCI) established to procure grain and maintain Buffer Stocks?',
    $json$[{"key":"A","text_hi":"1950","text_en":"1950"},{"key":"B","text_hi":"1965","text_en":"1965"},{"key":"C","text_hi":"1980","text_en":"1980"},{"key":"D","text_hi":"2000","text_en":"2000"}]$json$::jsonb, 'B',
    'हरित क्रांति से ठीक पहले 1960 के दशक के मध्य में (14 जनवरी)।', 'Mid-1960s, right on the eve of the Green Revolution.',
    'भारतीय खाद्य निगम (FCI) की स्थापना 14 जनवरी 1965 को हुई थी।', 'The Food Corporation of India (FCI) was established on 14 January 1965.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch13', 'न्यूनतम समर्थन मूल्य (MSP)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'फसल की बुआई से पहले ही सरकार द्वारा किसानों को प्रोत्साहित करने हेतु घोषित अनाज का पूर्व-निर्धारित खरीद मूल्य क्या कहलाता है?',
    'What is the pre-announced price declared by the government before sowing to procure grain from farmers called?',
    $json$[{"key":"A","text_hi":"निर्गम कीमत (Issue Price)","text_en":"Issue Price"},{"key":"B","text_hi":"कालाबाजार मूल्य","text_en":"Black-market price"},{"key":"C","text_hi":"न्यूनतम समर्थन मूल्य (MSP)","text_en":"Minimum Support Price (MSP)"},{"key":"D","text_hi":"अधिकतम खुदरा मूल्य (MRP)","text_en":"Maximum Retail Price (MRP)"}]$json$::jsonb, 'C',
    'FCI इसी घोषित कीमत पर किसानों से गेहूँ व धान खरीदती है।', 'The floor procurement price FCI pays to farmers.',
    'बुआई से पहले घोषित सरकारी खरीद मूल्य को न्यूनतम समर्थन मूल्य (MSP) कहते हैं।', 'The pre-sowing procurement price declared for farmers is the Minimum Support Price (MSP).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch13', 'निर्गम कीमत (Issue Price)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बफर स्टॉक के अनाज को राशन दुकानों के माध्यम से समाज के गरीब वर्गों में बाजार मूल्य से काफी कम कीमत पर वितरित किया जाता है — इस कम कीमत को क्या कहते हैं?',
    'Buffer Stock grain is distributed to poorer sections through ration shops at a price far below market rate. What is this price called?',
    $json$[{"key":"A","text_hi":"न्यूनतम समर्थन मूल्य (MSP)","text_en":"Minimum Support Price (MSP)"},{"key":"B","text_hi":"आयात शुल्क (Import Tariff)","text_en":"Import Tariff"},{"key":"C","text_hi":"लागत मूल्य (Cost Price)","text_en":"Cost Price"},{"key":"D","text_hi":"निर्गम कीमत (Issue Price)","text_en":"Issue Price"}]$json$::jsonb, 'D',
    'बफर स्टॉक से अनाज "निर्गत (Issue)" करने की रियायती कीमत।', 'Subsidized price at which grain is issued to PDS consumers.',
    'गरीब वर्गों को राशन दुकानों से बाजार से कम कीमत पर अनाज देने के मूल्य को "निर्गम कीमत (Issue Price)" कहते हैं।', 'The subsidized PDS distribution price is known as the Issue Price.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch13', 'राष्ट्रीय खाद्य सुरक्षा अधिनियम (2013)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'राष्ट्रीय खाद्य सुरक्षा अधिनियम (NFSA, 2013) के अंतर्गत भारत की कितनी प्रतिशत ग्रामीण और शहरी जनसंख्या को रियायती अनाज पाने का कानूनी अधिकार प्राप्त है?',
    'Under the National Food Security Act (2013), what percentages of rural and urban India enjoy legal food grain entitlement?',
    $json$[{"key":"A","text_hi":"75% ग्रामीण और 50% शहरी जनसंख्या","text_en":"75% rural and 50% urban population"},{"key":"B","text_hi":"25% ग्रामीण और 10% शहरी जनसंख्या","text_en":"25% rural and 10% urban population"},{"key":"C","text_hi":"100% ग्रामीण और 100% शहरी जनसंख्या","text_en":"100% rural and 100% urban population"},{"key":"D","text_hi":"40% ग्रामीण और 80% शहरी जनसंख्या","text_en":"40% rural and 80% urban population"}]$json$::jsonb, 'A',
    'तीन-चौथाई ग्रामीण आबादी और आधी शहरी आबादी।', 'Three-fourths of rural population and half of urban population.',
    'NFSA 2013 के अंतर्गत 75% ग्रामीण और 50% शहरी आबादी को कानूनी रूप से रियायती खाद्यान्न का अधिकार प्राप्त है।', 'NFSA 2013 covers up to 75% of the rural population and 50% of the urban population.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch13', 'अमूल व श्वेत क्रांति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'गुजरात की किस प्रसिद्ध सहकारी समिति ने भारत में दूध उत्पादन के क्षेत्र में "श्वेत क्रांति (White Revolution)" को जन्म दिया?',
    'Which celebrated Gujarat cooperative sparked India’s "White Revolution" in milk production?',
    $json$[{"key":"A","text_hi":"मदर डेयरी (दिल्ली)","text_en":"Mother Dairy (Delhi)"},{"key":"B","text_hi":"अमूल (AMUL — आनंद, गुजरात)","text_en":"AMUL (Anand, Gujarat)"},{"key":"C","text_hi":"भारतीय खाद्य निगम (FCI)","text_en":"Food Corporation of India (FCI)"},{"key":"D","text_hi":"नाबार्ड (NABARD)","text_en":"NABARD"}]$json$::jsonb, 'B',
    'डॉ. वर्गीज कुरियन के नेतृत्व में आनंद (गुजरात) से शुरू हुई दुग्ध सहकारी क्रांति।', 'Led by Dr. Verghese Kurien from Anand, Gujarat.',
    'गुजरात की अमूल (AMUL) सहकारी समिति ने भारत में श्वेत क्रांति (ऑपरेशन फ्लड) को जन्म दिया।', 'AMUL in Gujarat spearheaded India’s White Revolution.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch13', 'महाराष्ट्र अनाज बैंक (ADS)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'महाराष्ट्र में गैर-सरकारी संगठनों के सहयोग से ग्रामीण "अनाज बैंक (Grain Banks)" स्थापित करने में किस संस्था ने अग्रणी भूमिका निभाई?',
    'Which organization pioneered setting up rural "Grain Banks" across Maharashtra in partnership with NGOs?',
    $json$[{"key":"A","text_hi":"विश्व बैंक","text_en":"World Bank"},{"key":"B","text_hi":"भारत निर्वाचन आयोग","text_en":"Election Commission of India"},{"key":"C","text_hi":"एकेडमी ऑफ डेवलपमेंट साइंस (ADS)","text_en":"Academy of Development Science (ADS)"},{"key":"D","text_hi":"योजना आयोग","text_en":"Planning Commission"}]$json$::jsonb, 'C',
    'संक्षिप्त नाम ADS है, जो महाराष्ट्र के ग्रामीण इलाकों में खाद्य सुरक्षा प्रशिक्षण भी चलाती है।', 'Abbreviated ADS, training local groups in food security across Maharashtra.',
    'महाराष्ट्र में एकेडमी ऑफ डेवलपमेंट साइंस (ADS) ने विभिन्न क्षेत्रों में अनाज बैंकों की स्थापना में प्रमुख भूमिका निभाई।', 'The Academy of Development Science (ADS) facilitated Grain Banks across Maharashtra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch13', 'न्यूनतम मजदूरी अधिनियम (1948)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिहार व भारत के भूमिहीन कृषक मजदूरों को उचित पारिश्रमिक दिलाने हेतु "न्यूनतम मजदूरी अधिनियम (Minimum Wages Act)" किस वर्ष पारित किया गया था?',
    'In which year was India’s "Minimum Wages Act" enacted to protect agricultural and unorganized labourers?',
    $json$[{"key":"A","text_hi":"1935","text_en":"1935"},{"key":"B","text_hi":"1965","text_en":"1965"},{"key":"C","text_hi":"1991","text_en":"1991"},{"key":"D","text_hi":"1948","text_en":"1948"}]$json$::jsonb, 'D',
    'भारत की स्वतंत्रता (1947) के ठीक अगले वर्ष पारित ऐतिहासिक श्रम कानून।', 'Historic labour protection law enacted one year after Independence (1947).',
    'न्यूनतम मजदूरी अधिनियम वर्ष 1948 में पारित हुआ था ताकि कृषक व असंगठित मजदूरों को उचित मजदूरी मिल सके।', 'The Minimum Wages Act was passed in 1948 to safeguard fair wages for workers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch13', 'Exam Pool: गेहूँ क्रांति डाक टिकट (1968)', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'जुलाई 1968 में तत्कालीन प्रधानमंत्री इंदिरा गाँधी ने कृषि क्षेत्र की किस प्रभावशाली प्रगति को दर्ज करने हेतु विशेष डाक टिकट जारी किया था?',
    'In July 1968, PM Indira Gandhi released a special stamp to celebrate which major agricultural breakthrough?',
    $json$[{"key":"A","text_hi":"गेहूँ क्रांति (Wheat Revolution)","text_en":"Wheat Revolution"},{"key":"B","text_hi":"नीली क्रांति (मत्स्य)","text_en":"Blue Revolution"},{"key":"C","text_hi":"पीली क्रांति (तिलहन)","text_en":"Yellow Revolution"},{"key":"D","text_hi":"गुलाबी क्रांति","text_en":"Pink Revolution"}]$json$::jsonb, 'A',
    'हरित क्रांति के प्रारंभिक चरण में सबसे बड़ी छलांग इसी रबी अनाज में हुई थी।', 'The flagship Rabi grain breakthrough of the early Green Revolution.',
    'जुलाई 1968 में इंदिरा गाँधी ने "गेहूँ क्रांति" (Wheat Revolution) शीर्षक से विशेष डाक टिकट जारी किया था।', 'PM Indira Gandhi issued the special "Wheat Revolution" stamp in July 1968.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch13', 'Exam Pool: तमिलनाडु सहकारी PDS', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत के किस राज्य में लगभग 94 प्रतिशत उचित दर (राशन) की दुकानें सहकारी समितियों द्वारा संचालित की जाती हैं?',
    'In which Indian state are roughly 94% of Fair Price Shops operated by cooperatives?',
    $json$[{"key":"A","text_hi":"राजस्थान","text_en":"Rajasthan"},{"key":"B","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"C","text_hi":"हिमाचल प्रदेश","text_en":"Himachal Pradesh"},{"key":"D","text_hi":"असम","text_en":"Assam"}]$json$::jsonb, 'B',
    'दक्षिणी भारत का राज्य जो अपने कुशल और सार्वभौमिक PDS के लिए जाना जाता है।', 'Southern Indian state praised for its efficient, universal PDS.',
    'तमिलनाडु में लगभग 94% उचित दर दुकानें सहकारी समितियों द्वारा चलाई जाती हैं।', 'Around 94% of Fair Price Shops in Tamil Nadu are run by cooperatives.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch13', 'Exam Pool: अंत्योदय कार्ड अनाज मात्रा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'अंत्योदय अन्न योजना (AAY) कार्डधारी (गरीबों में सबसे गरीब) प्रत्येक परिवार को प्रति माह कितने किलोग्राम रियायती अनाज मिलता है?',
    'How many kilograms of subsidized food grain per month does each Antyodaya (AAY) cardholder household receive?',
    $json$[{"key":"A","text_hi":"10 किलोग्राम","text_en":"10 kg"},{"key":"B","text_hi":"20 किलोग्राम","text_en":"20 kg"},{"key":"C","text_hi":"35 किलोग्राम","text_en":"35 kg"},{"key":"D","text_hi":"60 किलोग्राम","text_en":"60 kg"}]$json$::jsonb, 'C',
    'प्रारंभ में 25 किग्रा था जिसे अप्रैल 2002 से बढ़ाकर 35 किग्रा कर दिया गया।', 'Raised from 25 kg to 35 kg per family per month in April 2002.',
    'अंत्योदय अन्न योजना (AAY) के तहत प्रत्येक पात्र परिवार को प्रति माह 35 किलोग्राम अनाज मिलता है।', 'Each AAY household receives 35 kg of food grains per month.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch13', 'Exam Pool: बिहार सुधा डेयरी (COMFED)', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिहार में लाखों ग्रामीण पशुपालकों को संगठित कर "सुधा" ब्रांड के तहत शुद्ध दूध और दुग्ध उत्पाद उपलब्ध कराने वाला सहकारी संघ कौन-सा है?',
    'Which cooperative federation organizes Bihar’s rural dairy farmers to supply pure milk and dairy products under the "Sudha" brand?',
    $json$[{"key":"A","text_hi":"अमूल (गुजरात)","text_en":"AMUL (Gujarat)"},{"key":"B","text_hi":"मदर डेयरी (दिल्ली)","text_en":"Mother Dairy (Delhi)"},{"key":"C","text_hi":"एफ.सी.आई. (FCI)","text_en":"FCI"},{"key":"D","text_hi":"कॉम्फेड — बिहार राज्य दुग्ध सहकारी संघ (COMFED, 1983)","text_en":"COMFED — Bihar State Milk Cooperative Federation (1983)"}]$json$::jsonb, 'D',
    '1983 में स्थापित बिहार का गौरवशाली दुग्ध सहकारी संगठन।', 'Bihar’s flagship milk cooperative federation established in 1983.',
    'बिहार राज्य दुग्ध सहकारी संघ (COMFED — 1983) "सुधा" ब्रांड के तहत बिहार में दुग्ध खाद्य सुरक्षा व ग्रामीण आय का प्रमुख स्तंभ है।', 'COMFED (Bihar State Milk Cooperative Federation, est. 1983) operates the Sudha dairy cooperative network.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch13', 'लघु उत्तरीय: दीर्घकालिक बनाम मौसमी भुखमरी (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'दीर्घकालिक भुखमरी और मौसमी भुखमरी के बीच अंतर उदाहरण सहित स्पष्ट करें।',
    'Differentiate between Chronic Hunger and Seasonal Hunger with clear examples.',
    NULL, NULL,
    'दीर्घकालिक (लगातार कम आय से स्थायी कमी) तथा मौसमी (खेती या निर्माण के खाली महीनों में) का अंतर लिखें।', 'Contrast persistent low-income deficit (Chronic) with off-season agricultural/construction cycle gaps (Seasonal).',
    NULL, NULL,
    '1. **दीर्घकालिक भुखमरी (Chronic Hunger):** यह मात्रा और गुणवत्ता दोनों के संदर्भ में **लगातार** अपर्याप्त आहार ग्रहण करने का परिणाम है। बहुत कम और अनियमित आय वाले अत्यंत गरीब परिवार पूरे वर्ष इससे पीड़ित रहते हैं।
2. **मौसमी भुखमरी (Seasonal Hunger):** यह फसल उपजाने और कटाई के चक्र से जुड़ी है। ग्रामीण क्षेत्रों में बुआई-कटाई के बीच के खाली महीनों तथा शहरों में बरसात के समय निर्माण कार्य बंद रहने पर मजदूर मौसमी भुखमरी के शिकार होते हैं।', '1. **Chronic Hunger:** Results from diets persistently inadequate in quantity and quality due to very low income; very poor households face it year-round.
2. **Seasonal Hunger:** Linked to cycles of food growing and harvesting — rural workers face it during off-season farm months, while urban casual construction labourers face it during heavy monsoon months.',
    $json$[{"cue_hi":"1. दीर्घकालिक: स्थायी कम आय -> पूरे वर्ष मात्रा व पोषण की कमी","cue_en":"1. Chronic: Persistently low income -> year-round deficit"},{"cue_hi":"2. मौसमी: कृषि बुआई-कटाई चक्र व शहरी बरसात -> कुछ महीनों में संकट","cue_en":"2. Seasonal: Farm off-season & urban monsoon -> periodic gap"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"दीर्घकालिक भुखमरी (स्थायी कम आय व लगातार कमी) का सटीक अर्थ","criterion_en":"Accurate explanation of Chronic Hunger"},{"step_no":2,"marks":1,"criterion_hi":"मौसमी भुखमरी का अर्थ एवं ग्रामीण/शहरी उदाहरण","criterion_en":"Accurate explanation of Seasonal Hunger with rural/urban example"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0013-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch13', 'दीर्घ उत्तरीय: बफर स्टॉक, FCI, PDS एवं कृषक मजदूर कल्याण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'भारत में खाद्य सुरक्षा सुनिश्चित करने के लिए बफर स्टॉक और सार्वजनिक वितरण प्रणाली (PDS) किस प्रकार कार्य करते हैं? बिहार के कृषक मजदूरों के संदर्भ में इसके महत्व व सुधार उपायों की व्याख्या करें।',
    'How do Buffer Stock and the Public Distribution System (PDS) ensure food security in India? Explain their significance and modern reforms for Bihar’s agricultural labourers.',
    NULL, NULL,
    'MSP खरीद -> FCI (1965) बफर स्टॉक -> निर्गम कीमत -> PDS राशन (AAY/BPL/NFSA 2013) + बिहार के कृषक मजदूरों हेतु e-PoS/ONORC/सुधा डेयरी/न्यूनतम मजदूरी लिखें।', 'Cover MSP -> FCI Buffer Stock -> Issue Price -> PDS/NFSA 2013 plus ONORC, e-PoS, and Bihar farm labourer welfare.',
    NULL, NULL,
    'खाद्य सुरक्षा का अर्थ सभी नागरिकों के लिए सदैव भोजन की **उपलब्धता, पहुँच और सामर्थ्य** सुनिश्चित करना है। भारत में इसे दो प्रमुख स्तंभों द्वारा लागू किया जाता है:

1. **बफर स्टॉक एवं FCI (1965):** सरकार बुआई से पहले **न्यूनतम समर्थन मूल्य (MSP)** घोषित करती है। **भारतीय खाद्य निगम (FCI)** अधिशेष राज्यों के किसानों से गेहूँ व चावल खरीदकर विशाल गोदामों में **बफर स्टॉक** सुरक्षित रखता है, जो बाढ़-सुखाड़ जैसी आपदाओं में अकाल रोकता है।
2. **सार्वजनिक वितरण प्रणाली (PDS) व NFSA (2013):** FCI के इस अनाज को बाजार से काफी कम **निर्गम कीमत (Issue Price)** पर लगभग 5.5 लाख **उचित दर (राशन) दुकानों** द्वारा बाँटा जाता है। **NFSA 2013** के तहत **75% ग्रामीण व 50% शहरी** आबादी को अंत्योदय (35 किग्रा/परिवार) व प्राथमिकता कार्ड (5 किग्रा/व्यक्ति) पर अनाज मिलता है।
3. **बिहार के कृषक मजदूरों के लिए महत्व:** भूमिहीन कृषक मजदूर मौसमी बेरोज़गारी व बाढ़-सुखाड़ के कारण सर्वाधिक खाद्य असुरक्षित होते हैं। सस्ता राशन, **मध्याह्न भोजन**, **ICDS आँगनबाड़ी** और **सुधा डेयरी** जैसी सहकारी समितियाँ उन्हें भुखमरी से बचाती हैं।
4. **आधुनिक सुधार:** बिहार में **e-PoS बायोमेट्रिक प्रणाली** और **वन नेशन-वन राशन कार्ड (ONORC)** से कालाबाजारी घटी है और प्रवासी बिहारी मजदूर देश के किसी भी कोने में राशन ले सकते हैं। साथ ही **न्यूनतम मजदूरी अधिनियम (1948)** व **KCC** से उनकी क्रय शक्ति बढ़ रही है।', 'Food security ensures **Availability, Accessibility, and Affordability** of nutritious food at all times. India operationalizes it through two institutional pillars:

1. **Buffer Stock & FCI (1965):** Before sowing, the government announces **Minimum Support Price (MSP)**. The **Food Corporation of India (FCI)** procures surplus wheat and rice from farmers into national **Buffer Stocks**, preventing famines during floods or droughts.
2. **Public Distribution System (PDS) & NFSA (2013):** FCI releases grain at a subsidized **Issue Price** through ~5.5 lakh **Fair Price Shops**. Under **NFSA 2013**, **75% rural and 50% urban** citizens receive guaranteed grain (AAY: 35 kg/family; Priority: 5 kg/person).
3. **Vital Lifeline for Bihar’s Agricultural Labourers:** Landless farm workers face seasonal unemployment and flood/drought shocks; PDS, **Mid-Day Meals**, **ICDS Anganwadis**, and cooperatives like **Sudha Dairy (COMFED)** protect them from hunger.
4. **Modern Reforms:** Bihar’s **e-PoS biometric authentication** and **One Nation One Ration Card (ONORC)** curb dealer leakage and let migrant workers access rations nationwide, while the **Minimum Wages Act (1948)** and **KCC** strengthen rural purchasing power.',
    $json$[{"cue_hi":"1. MSP -> FCI (1965) बफर स्टॉक (आपदा सुरक्षा)","cue_en":"1. MSP -> FCI (1965) Buffer Stock"},{"cue_hi":"2. निर्गम कीमत -> PDS राशन व NFSA 2013 (75%/50%)","cue_en":"2. Issue Price -> PDS & NFSA 2013 (75%/50%)"},{"cue_hi":"3. बिहार कृषक मजदूर: मध्याह्न भोजन, ICDS, सुधा डेयरी","cue_en":"3. Bihar farm labourers: Mid-Day Meal, ICDS, Sudha Dairy"},{"cue_hi":"4. सुधार: e-PoS बायोमेट्रिक, ONORC व न्यूनतम मजदूरी","cue_en":"4. Reforms: e-PoS, ONORC & Minimum Wages"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"MSP, FCI (1965) एवं बफर स्टॉक की कार्यप्रणाली का स्पष्ट वर्णन","criterion_en":"Explains MSP, FCI (1965), and Buffer Stock mechanism"},{"step_no":2,"marks":1.5,"criterion_hi":"निर्गम कीमत, PDS राशन कार्ड (AAY/BPL) एवं NFSA 2013 का उल्लेख","criterion_en":"Covers Issue Price, PDS Ration Cards, and NFSA 2013"},{"step_no":3,"marks":1,"criterion_hi":"बिहार के कृषक मजदूरों के लिए महत्व एवं सहकारिता (सुधा/अमूल)","criterion_en":"Links importance to Bihar farm labourers and cooperatives"},{"step_no":4,"marks":1,"criterion_hi":"आधुनिक सुधार (e-PoS, ONORC) के साथ संतुलित निष्कर्ष","criterion_en":"Concludes with modern reforms (e-PoS, ONORC)"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-9-SST-CH14 — Disaster Management: Natural & Man-Made Disasters
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: आपदा प्रबंधन — प्राकृतिक व मानव-जनित आपदाएँ",
  "title_en": "30-Second Mindmap: Disaster Management — Natural & Man-Made",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-14-root",
    "label_hi": "आपदा प्रबंधन (बिहार विशेष)",
    "label_en": "Disaster Management (Bihar Focus)",
    "subtitle_hi": "सजगता + तैयारी + प्राथमिक चिकित्सा = जीवन रक्षा",
    "subtitle_en": "Awareness + Preparedness + First Aid = Saving Lives"
  },
  "branches": [
    {
      "id": "sst9-14-b1",
      "label_hi": "1. प्राकृतिक बनाम मानव-जनित",
      "label_en": "1. Natural vs Man-Made Disasters",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-14-b1a",
          "label_hi": "प्राकृतिक: बाढ़, सुखाड़, भूकम्प, चक्रवात, भूस्खलन, सुनामी, वज्रपात (ठनका)",
          "label_en": "Natural: Flood, drought, earthquake, cyclone, landslide, tsunami, lightning"
        },
        {
          "id": "sst9-14-b1b",
          "label_hi": "मानव-जनित: आग, सड़क-रेल दुर्घटना, रासायनिक गैस रिसाव (भोपाल 1984 MIC), नाभिकीय व जैविक खतरा",
          "label_en": "Man-made: Fire, road/rail accidents, chemical leaks (Bhopal 1984 MIC), nuclear & bio hazards"
        }
      ]
    },
    {
      "id": "sst9-14-b2",
      "label_hi": "2. बिहार की बाढ़, सुखाड़ व भूकम्प",
      "label_en": "2. Bihar Floods, Drought & Quakes",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-14-b2a",
          "label_hi": "कोसी (\"बिहार का शोक\", 2008 त्रासदी, 28 जिले बाढ़ग्रस्त) | दक्षिण बिहार सुखाड़ (आहर-पइन, वर्षा जल संचयन)",
          "label_en": "Kosi (\"Sorrow of Bihar\", 2008 breach, 28 flood districts) | South Bihar drought (Ahar-Pyne)"
        },
        {
          "id": "sst9-14-b2b",
          "label_hi": "भूकम्प: 15 जनवरी 1934 बिहार महा-भूकम्प · उत्तरी बिहार ज़ोन V · रिक्टर स्केल · झुको-ढको-पकड़ो",
          "label_en": "Quake: 15 Jan 1934 Bihar quake · North Bihar Zone V · Richter scale · Drop-Cover-Hold"
        }
      ]
    },
    {
      "id": "sst9-14-b3",
      "label_hi": "3. आग, सड़क-रेल व रासायनिक सुरक्षा",
      "label_en": "3. Fire, Road/Rail & Chemical Safety",
      "color": "#D97706",
      "children": [
        {
          "id": "sst9-14-b3a",
          "label_hi": "आग: रुको-लेटो-लुढ़को (Stop-Drop-Roll), बिजली की आग पर पानी नहीं (रेत/CO2), LPG रेगुलेटर बंद",
          "label_en": "Fire: Stop-Drop-Roll, never water on electrical fire (sand/CO2), close LPG regulator"
        },
        {
          "id": "sst9-14-b3b",
          "label_hi": "सड़क: हेलमेट-सीटबेल्ट, जेब्रा क्रॉसिंग, गोल्डन आवर | भोपाल गैस (2–3 दिस. 1984 MIC) व ORS घोल",
          "label_en": "Road: Helmet/seatbelt, zebra crossing, Golden Hour | Bhopal MIC (1984) & ORS hygiene"
        }
      ]
    },
    {
      "id": "sst9-14-b4",
      "label_hi": "4. प्राथमिक चिकित्सा व NDMA/BSDMA",
      "label_en": "4. First Aid & NDMA/BSDMA",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-14-b4a",
          "label_hi": "आपदा प्रबंधन अधिनियम (2005): NDMA (PM अध्यक्ष) -> BSDMA बिहार (CM अध्यक्ष) -> NDRF/SDRF",
          "label_en": "DM Act (2005): NDMA (PM Chair) -> BSDMA Bihar (CM Chair) -> NDRF/SDRF"
        },
        {
          "id": "sst9-14-b4b",
          "label_hi": "प्राथमिक चिकित्सा (रक्तस्राव, जलन, अस्थिभंग, डूबना, ORS) व हेल्पलाइन: 112 (आपात), 101 (अग्नि), 108 (एम्बुलेंस)",
          "label_en": "First Aid (bleeding, burns, fracture, drowning, ORS) & Helplines: 112, 101, 108"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-14-sec1",
    "order": 1,
    "heading_hi": "1. संकट बनाम आपदा: प्राकृतिक एवं मानव-जनित आपदाएँ तथा आपदा प्रबंधन चक्र",
    "heading_en": "1. Hazard vs Disaster: Natural vs Man-Made Disasters & Management Cycle",
    "analogy_hi": "यदि किसी निर्जन रेगिस्तान में 7.0 तीव्रता का भूकम्प आए जहाँ कोई इंसान या मकान नहीं है, तो वह केवल एक प्राकृतिक घटना (संकट / Hazard) है। लेकिन यदि वही भूकम्प बिहार के सघन आबादी वाले शहर या गाँव में जन-धन की भारी हानि करे, तो वह **आपदा (Disaster)** बन जाती है — और सही तैयारी से हम नुकसान को बहुत कम कर सकते हैं!",
    "analogy_en": "A magnitude-7.0 earthquake in an uninhabited desert is merely a natural **Hazard**. When it strikes a densely populated Bihar town causing heavy loss of life and homes, it becomes a **Disaster** — and preparedness dramatically reduces that harm!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आपदा प्रबंधन के चार प्रमुख चरण (Disaster Management Cycle)",
      "title_en": "Four Key Phases of the Disaster Management Cycle",
      "caption_hi": "आपदा रोकी नहीं जा सकती, किंतु पूर्व तैयारी (Preparedness) व न्यूनीकरण (Mitigation) से जन-धन की हानि न्यूनतम की जा सकती है",
      "caption_en": "Hazards cannot always be stopped, yet Preparedness & Mitigation minimize loss of life and property",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 165,
          "y": 10,
          "width": 310,
          "height": 36,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 33,
          "text_hi": "आपदा प्रबंधन चक्र (4 निरंतर चरण)",
          "text_en": "Disaster Management Cycle (4 Continuous Phases)",
          "fill": "#FFFFFF",
          "fontSize": 12.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 66,
          "width": 274,
          "height": 82,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 161,
          "y": 88,
          "text_hi": "1. पूर्व तैयारी (Preparedness)",
          "text_en": "1. Preparedness (Before Disaster)",
          "fill": "#065F46",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 161,
          "y": 110,
          "text_hi": "आपात किट (टॉर्च, रेडियो, ORS, दवा), मॉक ड्रिल,",
          "text_en": "Emergency kit (torch, radio, ORS), mock drills,",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 161,
          "y": 130,
          "text_hi": "पूर्व चेतावनी तंत्र व विद्यालय सुरक्षा योजना",
          "text_en": "early warnings & school safety plans",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 298,
          "y1": 107,
          "x2": 340,
          "y2": 107,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 342,
          "y": 66,
          "width": 274,
          "height": 82,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 479,
          "y": 88,
          "text_hi": "2. त्वरित अनुक्रिया (Response)",
          "text_en": "2. Response (During Disaster)",
          "fill": "#991B1B",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 479,
          "y": 110,
          "text_hi": "जीवन रक्षा, सुरक्षित निकासी, खोज एवं बचाव,",
          "text_en": "Saving lives, evacuation, search & rescue,",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 479,
          "y": 130,
          "text_hi": "सामुदायिक प्राथमिक चिकित्सा व NDRF/SDRF मदद",
          "text_en": "community first aid & NDRF/SDRF relief",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 479,
          "y1": 148,
          "x2": 479,
          "y2": 174,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 342,
          "y": 176,
          "width": 274,
          "height": 78,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 479,
          "y": 198,
          "text_hi": "3. पुनर्वास एवं पुनर्निर्माण (Recovery)",
          "text_en": "3. Recovery & Rehabilitation",
          "fill": "#92400E",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 479,
          "y": 220,
          "text_hi": "स्वच्छ जल-भोजन, राहत शिविर, सड़क-बिजली बहाली,",
          "text_en": "Clean water, relief camps, restoring roads/power,",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 479,
          "y": 239,
          "text_hi": "महामारी रोकथाम एवं सुरक्षित आवास निर्माण",
          "text_en": "disease prevention & rebuilding safer homes",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 342,
          "y1": 215,
          "x2": 300,
          "y2": 215,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 176,
          "width": 274,
          "height": 78,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 161,
          "y": 198,
          "text_hi": "4. न्यूनीकरण (Mitigation)",
          "text_en": "4. Mitigation (Long-Term Risk Cut)",
          "fill": "#5B21B6",
          "fontSize": 11.5,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 161,
          "y": 220,
          "text_hi": "भूकम्परोधी आयताकार भवन, मजबूत तटबंध,",
          "text_en": "Earthquake-resistant buildings, strong embankments,",
          "fill": "#1E293B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 161,
          "y": 239,
          "text_hi": "वनीकरण, वर्षा जल संचयन व सुरक्षित भूमि उपयोग",
          "text_en": "afforestation, rainwater harvesting & safe zoning",
          "fill": "#6D28D9",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 161,
          "y1": 176,
          "x2": 161,
          "y2": 150,
          "stroke": "#059669",
          "strokeWidth": 2
        }
      ]
    },
    "concept_md_hi": "### प्राकृतिक आपदा बनाम मानव-जनित आपदा (सटीक वर्गीकरण)\n- **प्राकृतिक आपदाएँ (Natural Disasters):** वे विनाशकारी घटनाएँ जो प्राकृतिक शक्तियों से उत्पन्न होती हैं — जैसे **बाढ़, सुखाड़, भूकम्प, चक्रवात, सुनामी, भूस्खलन और वज्रपात (आकाशीय बिजली / ठनका)**।\n- **मानव-जनित आपदाएँ (Man-Made Disasters):** वे आपदाएँ जो मानवीय लापरवाही, तकनीकी त्रुटि या हिंसा से उत्पन्न होती हैं — जैसे **अग्निकांड (आग), सड़क एवं रेल दुर्घटनाएँ, औद्योगिक रासायनिक गैस रिसाव (भोपाल गैस त्रासदी 1984), नाभिकीय विकिरण, जैविक संक्रमण व सांप्रदायिक/आतंकी हिंसा**।\n- **संबद्ध सत्य:** कई बार मानवीय लापरवाही (वनों की कटाई, नालों पर अतिक्रमण, कमजोर निर्माण) प्राकृतिक संकट को और भयानक आपदा में बदल देती है!",
    "concept_md_en": "### Natural Disasters vs Man-Made Disasters\n- **Natural Disasters:** Triggered by natural geophysical or climatic forces — **floods, droughts, earthquakes, cyclones, tsunamis, landslides, and lightning**.\n- **Man-Made Disasters:** Caused by human negligence, industrial failure, or conflict — **fires, road/rail accidents, chemical gas leaks (1984 Bhopal Tragedy), nuclear radiation, biological hazards, and terrorism**.\n- **Key Insight:** Human actions like deforestation, blocking natural drainage, and unsafe construction turn moderate natural hazards into massive disasters.",
    "exam_tip_hi": "पक्का OMR भेद: **वज्रपात (ठनका), बाढ़, सुखाड़, भूकम्प, सुनामी** = प्राकृतिक आपदा; **आग (घरेलू/शॉर्ट-सर्किट), सड़क-रेल दुर्घटना, भोपाल गैस रिसाव, नाभिकीय दुर्घटना** = मानव-जनित आपदा!",
    "exam_tip_en": "Lock the split: **Lightning, Flood, Drought, Quake, Tsunami** = Natural; **Fire, Road/Rail crash, Bhopal gas leak, Nuclear accident** = Man-Made!",
    "glossary_terms": [
      {
        "term_hi": "आपदा (Disaster)",
        "term_en": "Disaster",
        "pronunciation_hi": "आ-प-दा",
        "definition_hi": "अचानक घटने वाली वह विनाशकारी घटना जिससे जन-धन व पर्यावरण को इतनी भारी क्षति पहुँचे कि सामान्य सामुदायिक संसाधन उससे निपटने में असमर्थ हों।",
        "definition_en": "Sudden calamitous event causing severe loss of life, property, and environment exceeding normal community coping capacity."
      },
      {
        "term_hi": "न्यूनीकरण (Mitigation)",
        "term_en": "Disaster Mitigation",
        "pronunciation_hi": "न्यू-नी-क-र-ण",
        "definition_hi": "आपदा आने से पहले दीर्घकालिक संरचनात्मक व गैर-संरचनात्मक उपाय (जैसे भूकम्परोधी भवन, तटबंध, वृक्षारोपण) कर संभावित क्षति को कम करना।",
        "definition_en": "Long-term measures taken before a disaster (safe buildings, embankments, afforestation) to reduce potential damage."
      }
    ],
    "quick_check": {
      "q_hi": "रासायनिक गैस रिसाव और सड़क दुर्घटना किस श्रेणी की आपदाएँ हैं — प्राकृतिक या मानव-जनित?",
      "q_en": "Chemical gas leaks and road accidents fall under which disaster category — Natural or Man-Made?",
      "answer_hi": "**मानव-जनित आपदाएँ (Man-Made Disasters)**।",
      "answer_en": "**Man-Made Disasters**."
    }
  },
  {
    "id": "sst9-14-sec2",
    "order": 2,
    "heading_hi": "2. बिहार की प्रमुख प्राकृतिक आपदाएँ: कोसी बाढ़, दक्षिण बिहार सुखाड़ एवं भूकम्प सुरक्षा",
    "heading_en": "2. Bihar’s Major Natural Disasters: Kosi Floods, South Bihar Drought & Earthquake Safety",
    "analogy_hi": "बिहार की भौगोलिक विडंबना अनूठी है — एक ही मानसून में **उत्तरी बिहार** (सुपौल, सहरसा, दरभंगा, खगड़िया, पूर्णिया) कोसी-बागमती-गंडक की बाढ़ से डूबता है, तो वहीं **दक्षिणी बिहार** (गया, नवादा, औरंगाबाद, जमुई) कई बार सुखाड़ झेलता है; और नेपाल सीमा से सटा उत्तरी बिहार **भूकम्प ज़ोन V** में आता है!",
    "analogy_en": "Bihar faces a striking geographic contrast: while **North Bihar** battles devastating floods from the Kosi, Gandak, and Bagmati rivers, **South Bihar** faces recurring droughts — and North Bihar also sits inside India’s highest-risk **Seismic Zone V**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार की तीन प्रमुख प्राकृतिक आपदाएँ: कारण, प्रभावित क्षेत्र एवं सुरक्षा उपाय",
      "title_en": "Bihar’s Three Major Natural Disasters: Causes, Zones & Safety Measures",
      "headers_hi": [
        "प्राकृतिक आपदा",
        "बिहार में प्रमुख तथ्य व क्षेत्र",
        "जीवन रक्षक सुरक्षा एवं प्रबंधन उपाय"
      ],
      "headers_en": [
        "Natural Disaster",
        "Key Bihar Facts & Zones",
        "Life-Saving Preparedness & Management"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. बाढ़ (Flood)",
            "उत्तरी बिहार के 28 जिले बाढ़-प्रवण; कोसी नदी को \"बिहार का शोक\" कहते हैं (अगस्त 2008 कुसहा तटबंध टूटने से महा-बाढ़)।",
            "पूर्व चेतावनी सुनें, ऊँचे सुरक्षित स्थान पर जाएँ, नाव/लाइफ जैकेट, उबला/क्लोरीन जल पिएँ, साँप व बिजली के खंभों से दूर रहें, तटबंध मजबूती।"
          ],
          "cells_en": [
            "1. Floods",
            "28 North Bihar districts flood-prone; Kosi is \"Sorrow of Bihar\" (Aug 2008 Kusaha breach catastrophe).",
            "Heed early warnings, move to high ground, use boats/life jackets, drink boiled/chlorinated water, stay off power poles, maintain embankments."
          ]
        },
        {
          "cells_hi": [
            "2. सुखाड़ (Drought)",
            "दक्षिणी बिहार (गया, नवादा, औरंगाबाद, रोहतास, जमुई) में 25%+ कम वर्षा से कृषि सुखाड़।",
            "वर्षा जल संचयन (Rainwater Harvesting), बिहार की पारंपरिक \"आहर-पइन\" प्रणाली, ड्रिप सिंचाई, सूखा-रोधी फसलें व चारा बैंक।"
          ],
          "cells_en": [
            "2. Drought",
            "South Bihar (Gaya, Nawada, Aurangabad, Jamui) suffers when rainfall drops 25%+ below normal.",
            "Rainwater harvesting, Bihar’s traditional Ahar-Pyne system, drip irrigation, drought-tolerant crops & fodder banks."
          ]
        },
        {
          "cells_hi": [
            "3. भूकम्प (Earthquake)",
            "उत्तरी बिहार (सीतामढ़ी, मधुबनी, दरभंगा, सुपौल, मुंगेर) ज़ोन V में; 15 जनवरी 1934 व 1988 के भीषण बिहार भूकम्प।",
            "अंदर हों तो \"झुको-ढको-पकड़ो\" (Drop-Cover-Hold) मजबूत मेज के नीचे; लिफ्ट न लें; बाहर खुले मैदान में जाएँ; आयताकार भूकम्परोधी मकान बनाएँ।"
          ],
          "cells_en": [
            "3. Earthquake",
            "North Bihar lies in high-risk Zone V; devastating Bihar quakes struck on 15 Jan 1934 and Aug 1988.",
            "Indoors: Drop-Cover-Hold under sturdy table; never use lifts; move outdoors to open ground; build rectangular seismic-safe houses."
          ]
        },
        {
          "cells_hi": [
            "4. वज्रपात (ठनका / Lightning)",
            "बिहार में मानसून पूर्व व मानसून में खेतों में काम करते किसानों हेतु बड़ा खतरा।",
            "खुले मैदान, ऊँचे अकेले पेड़ या तालाब से तुरंत दूर हटें; पक्के मकान में शरण लें; बिहार के \"इन्द्रवज्र (Indravajra)\" ऐप अलर्ट का पालन करें।"
          ],
          "cells_en": [
            "4. Lightning (Thanka)",
            "Major monsoon hazard for farmers working in open fields across Bihar.",
            "Leave open fields, tall isolated trees & water bodies immediately; shelter indoors; follow Bihar’s Indravajra early-warning alerts."
          ]
        }
      ]
    },
    "concept_md_hi": "### भूकम्प मापन एवं बिहार भूकम्प सुरक्षा के 4 स्वर्ण नियम\n- **भूकम्प केंद्र (Focus / Hypocentre):** पृथ्वी के अंदर का वह स्थान जहाँ भूकम्प तरंगें उत्पन्न होती हैं।\n- **अधिकेंद्र (Epicentre):** भूकम्प केंद्र के ठीक ऊपर पृथ्वी की सतह का बिंदु जहाँ सबसे पहले व सबसे तेज झटके महसूस होते हैं।\n- **मापक यंत्र:** भूकम्प की तीव्रता **रिक्टर स्केल (Richter Scale)** पर और तरंगों का अभिलेखन **सिस्मोग्राफ (Seismograph)** से होता है।\n- **भूकम्प के समय \"झुको, ढको और पकड़ो\" (Drop, Cover, Hold):** यदि कक्षा में हों तो घबराकर भगदड़ न मचाएँ — तुरंत मजबूत डेस्क के नीचे झुकें, सिर व गर्दन को हाथों से ढकें और डेस्क के पाये को मजबूती से पकड़ें। झटके रुकते ही शांति से खुले मैदान में निकलें!",
    "concept_md_en": "### Earthquake Measurement & 4 Golden Safety Rules for Bihar\n- **Focus (Hypocentre):** Underground point where seismic waves originate.\n- **Epicentre:** Point on Earth’s surface directly above the focus where tremors strike hardest first.\n- **Instruments:** Magnitude is measured on the **Richter Scale** and vibrations recorded by a **Seismograph**.\n- **Drop, Cover, Hold:** Inside a classroom, never stampede on stairs or use lifts — drop beneath a sturdy desk, cover head and neck, hold firmly, and evacuate calmly to an open ground once shaking stops.",
    "exam_tip_hi": "बिहार के 3 सुपरहिट OMR तथ्य: **बिहार का शोक = कोसी नदी**, **बिहार का महा-भूकम्प = 15 जनवरी 1934**, तथा **उत्तरी बिहार = भूकम्प ज़ोन V (अत्यधिक संवेदनशील)**!",
    "exam_tip_en": "Lock Bihar’s 3 top Disaster MCQs: **Sorrow of Bihar = Kosi River**, **Great Bihar Earthquake = 15 Jan 1934**, **North Bihar = Seismic Zone V**!",
    "glossary_terms": [
      {
        "term_hi": "अधिकेंद्र (Epicentre)",
        "term_en": "Epicentre",
        "pronunciation_hi": "अ-धि-कें-द्र",
        "definition_hi": "भूकम्प के उद्गम केंद्र (Focus) के ठीक लंबवत ऊपर पृथ्वी की सतह का वह बिंदु जहाँ भूकम्प का सर्वाधिक प्रभाव पड़ता है।",
        "definition_en": "Point on the Earth’s surface directly above the underground focus where earthquake tremors strike first and hardest."
      },
      {
        "term_hi": "आहर-पइन प्रणाली",
        "term_en": "Ahar-Pyne System",
        "pronunciation_hi": "आ-ह-र-प-इ-न प्र-णा-ली",
        "definition_hi": "दक्षिणी बिहार (मगध क्षेत्र) की पारंपरिक सामुदायिक वर्षा जल संचयन एवं सिंचाई प्रणाली जो सुखाड़ से बचाने में अत्यंत प्रभावी है।",
        "definition_en": "Traditional community rainwater harvesting and canal-basin irrigation system of South Bihar preventing drought."
      }
    ],
    "quick_check": {
      "q_hi": "भूकम्प की तीव्रता किस पैमाने पर मापी जाती है और 1934 का बिहार महा-भूकम्प किस तिथि को आया था?",
      "q_en": "On which scale is earthquake magnitude measured, and on what exact date did the 1934 Bihar earthquake strike?",
      "answer_hi": "पैमाना: **रिक्टर स्केल (Richter Scale)** · बिहार महा-भूकम्प: **15 जनवरी 1934**।",
      "answer_en": "Scale: **Richter Scale** · Great Bihar Earthquake: **15 January 1934**."
    }
  },
  {
    "id": "sst9-14-sec3",
    "order": 3,
    "heading_hi": "3. मानव-जनित आपदाएँ: आग सुरक्षा, सड़क-रेल दुर्घटनाएँ और रासायनिक-जैविक-नाभिकीय खतरे",
    "heading_en": "3. Man-Made Disasters: Fire Safety, Road/Rail Safety & Chemical/Biological/Nuclear Hazards",
    "analogy_hi": "गर्मियों में बिहार के गाँवों में पछुआ हवा के दौरान चूल्हे की एक चिंगारी से पूरे टोले में आग लग जाती है, और बिना हेलमेट तेज बाइक चलाने या मानव-रहित रेलवे क्रॉसिंग पार करने से अनमोल जीवन खो जाते हैं। मानव-जनित आपदाओं को **90% तक केवल सावधानी और नियमों के पालन** से रोका जा सकता है!",
    "analogy_en": "During dry summer westerly winds in rural Bihar, a single kitchen spark can burn a hamlet, while helmetless riding or rushing a railway crossing costs precious lives. Nearly **90% of man-made disasters are preventable through discipline and awareness**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रमुख मानव-जनित आपदाएँ: मुख्य कारण एवं तत्काल बचाव नियम",
      "title_en": "Major Man-Made Disasters: Causes & Immediate Life-Saving Rules",
      "headers_hi": [
        "मानव-जनित आपदा",
        "प्रमुख कारण / ऐतिहासिक घटना",
        "तत्काल बचाव एवं सुरक्षा नियम"
      ],
      "headers_en": [
        "Man-Made Disaster",
        "Key Causes / Historic Event",
        "Immediate Safety & Prevention Rules"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. अग्निकांड (Fire Safety)",
            "बिजली शॉर्ट-सर्किट, LPG गैस रिसाव, गर्मी की पछुआ हवा में खुला चूल्हा।",
            "कपड़े में आग लगे तो भागें नहीं — \"रुको, लेटो, लुढ़को\" (Stop-Drop-Roll); बिजली की आग पर पानी कभी न डालें (रेत/CO2 का प्रयोग); LPG गंध पर बिजली स्विच न छुएँ, खिड़की खोलें।"
          ],
          "cells_en": [
            "1. Fire Accidents",
            "Electrical short-circuit, LPG leak, open stoves during dry summer winds.",
            "Clothes on fire: never run — Stop-Drop-Roll; never pour water on electrical/oil fires (use sand/CO2); on LPG smell, open windows & do not touch switches."
          ]
        },
        {
          "cells_hi": [
            "2. सड़क व रेल दुर्घटनाएँ",
            "तेज रफ्तार, बिना हेलमेट/सीटबेल्ट, नशे में ड्राइविंग, बंद रेलवे फाटक पार करना।",
            "हमेशा बाईं ओर चलें, जेब्रा क्रॉसिंग व यातायात संकेत मानें, ISI हेलमेट/सीटबेल्ट पहनें, घायल को \"गोल्डन आवर\" (प्रथम 1 घंटे) में अस्पताल पहुँचाएँ।"
          ],
          "cells_en": [
            "2. Road & Rail Safety",
            "Overspeeding, no helmet/seatbelt, drunk driving, crossing closed rail gates.",
            "Keep left, use zebra crossings & traffic signs, wear ISI helmets/seatbelts, rush injured to hospital within the \"Golden Hour\" (first 1 hour)."
          ]
        },
        {
          "cells_hi": [
            "3. रासायनिक आपदा (Chemical)",
            "भोपाल गैस त्रासदी (2–3 दिसम्बर 1984 — यूनियन कार्बाइड कारखाने से जहरीली MIC गैस रिसाव)।",
            "गीले रुमाल से नाक-मुँह ढकें, हवा की दिशा के लंबवत/विपरीत सुरक्षित स्थान पर जाएँ, आँख-त्वचा को साफ पानी से धोएँ।"
          ],
          "cells_en": [
            "3. Chemical Hazard",
            "Bhopal Gas Tragedy (2–3 Dec 1984 — toxic Methyl Isocyanate / MIC leak at Union Carbide plant).",
            "Cover nose/mouth with wet cloth, move perpendicular/upwind away from plume, wash eyes and skin with clean water."
          ]
        },
        {
          "cells_hi": [
            "4. जैविक एवं नाभिकीय खतरे",
            "महामारी (हैजा, डेंगू, कोविड-19 — बाढ़ के बाद दूषित जल) तथा चेरनोबिल (1986) नाभिकीय दुर्घटना।",
            "उबला पानी, साबुन से हाथ धोना, मच्छरदानी, टीकाकरण, दस्त में ORS घोल; विकिरण की स्थिति में पक्के कमरे में खिड़की बंद रखकर सरकारी निर्देश सुनें।"
          ],
          "cells_en": [
            "4. Biological & Nuclear",
            "Epidemics (cholera, dengue, COVID-19 after floods) and Chernobyl (1986) nuclear accident.",
            "Boiled water, handwashing, mosquito nets, vaccination, ORS for diarrhoea; during radiation alert, shelter indoors with windows sealed."
          ]
        }
      ]
    },
    "concept_md_hi": "### भोपाल गैस त्रासदी (2–3 दिसम्बर 1984) — विश्व की सबसे बड़ी औद्योगिक आपदा\n- मध्य प्रदेश के भोपाल में **यूनियन कार्बाइड** कीटनाशक कारखाने से अत्यंत जहरीली गैस **मिथाइल आइसोसायनेट (MIC — Methyl Isocyanate)** का रिसाव हुआ, जिसमें हजारों लोगों की मृत्यु हुई और लाखों स्थायी बीमारियों के शिकार हुए।\n- **सबक:** खतरनाक रासायनिक कारखाने घनी आबादी से दूर होने चाहिए और आपात चेतावनी व सुरक्षा ऑडिट अनिवार्य हैं।\n\n### सड़क सुरक्षा के 3 प्रकार के यातायात संकेत (Traffic Signs)\n1. **अनिवार्य संकेत (Mandatory — गोल वृत्त में):** रुकिए (STOP), हॉर्न निषेध, गति सीमा।\n2. **चेतावनी संकेत (Cautionary — त्रिभुज में):** आगे स्कूल है, तीव्र मोड़, मानव-रहित रेलवे क्रॉसिंग।\n3. **सूचनात्मक संकेत (Informatory — आयत/वर्ग में):** अस्पताल, पेट्रोल पम्प, भोजन स्थल।",
    "concept_md_en": "### Bhopal Gas Tragedy (2–3 Dec 1984) — World’s Worst Industrial Disaster\n- Toxic **Methyl Isocyanate (MIC)** gas leaked from the **Union Carbide** pesticide plant in Bhopal, killing thousands and causing lifelong illness for lakhs.\n- **Lesson:** Hazardous industrial units must stay far from dense residential zones with strict safety audits and early warnings.\n\n### Three Types of Road Traffic Signs\n1. **Mandatory Signs (Circular):** STOP, No Horn, Speed Limit.\n2. **Cautionary Signs (Triangular):** School Ahead, Sharp Curve, Railway Level Crossing.\n3. **Informatory Signs (Rectangular):** Hospital, Fuel Station, First Aid.",
    "exam_tip_hi": "सुपरहिट OMR तथ्य: **भोपाल गैस त्रासदी (2–3 दिसम्बर 1984)** में रिसाव हुई गैस का नाम **मिथाइल आइसोसायनेट (MIC)** था, तथा बिजली से लगी आग को **पानी से कभी नहीं** बुझाया जाता (करंट लगने का खतरा)!",
    "exam_tip_en": "Top exam hits: The gas leaked in **Bhopal (2–3 Dec 1984)** was **Methyl Isocyanate (MIC)**, and **never pour water on electrical fires** (electrocution hazard)!",
    "glossary_terms": [
      {
        "term_hi": "मिथाइल आइसोसायनेट (MIC)",
        "term_en": "Methyl Isocyanate (MIC)",
        "pronunciation_hi": "मि-था-इ-ल आ-इ-सो-सा-य-ने-ट",
        "definition_hi": "2–3 दिसम्बर 1984 को भोपाल के यूनियन कार्बाइड संयंत्र से रिसने वाली अत्यंत विषैली औद्योगिक गैस।",
        "definition_en": "Highly toxic industrial gas leaked from the Union Carbide plant in Bhopal on 2–3 December 1984."
      },
      {
        "term_hi": "गोल्डन आवर (Golden Hour)",
        "term_en": "Golden Hour",
        "pronunciation_hi": "गो-ल्ड-न आ-व-र",
        "definition_hi": "सड़क दुर्घटना या गंभीर चोट के ठीक बाद का पहला 1 घंटा, जिसमें त्वरित चिकित्सा मिलने पर घायल की जान बचने की संभावना सर्वाधिक होती है।",
        "definition_en": "Critical first hour after a serious accident when prompt medical care maximizes survival chances."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी व्यक्ति के कपड़ों में आग लग जाए, तो उसे तुरंत कौन-सी 3-चरणीय तकनीक अपनानी चाहिए?",
      "q_en": "What 3-step technique should a person follow immediately if their clothes catch fire?",
      "answer_hi": "**रुको, लेटो और लुढ़को (Stop, Drop and Roll)** — भागने से हवा के कारण आग और तेज भड़कती है!",
      "answer_en": "**Stop, Drop, and Roll** — running fans the flames with more oxygen!"
    }
  },
  {
    "id": "sst9-14-sec4",
    "order": 4,
    "heading_hi": "4. सामुदायिक प्राथमिक चिकित्सा (First Aid), NDMA/BSDMA और विद्यालय आपदा सुरक्षा",
    "heading_en": "4. Community First Aid, NDMA/BSDMA Institutions & School Disaster Safety",
    "analogy_hi": "किसी आपदा में सेना या NDRF के पहुँचने से पहले शुरुआती 30 मिनट में सबसे पहला रक्षक **गाँव का समुदाय, शिक्षक और छात्र** होते हैं। यदि हर छात्र को **प्राथमिक चिकित्सा (First Aid)**, **ORS घोल** बनाना और **आपातकालीन नंबर (112, 101, 108)** याद हों, तो सैकड़ों जानें बचाई जा सकती हैं!",
    "analogy_en": "During the first 30 minutes before NDRF arrives, **local villagers, teachers, and students** are the real first responders. Knowing **First Aid**, how to mix **ORS**, and helplines (**112, 101, 108**) saves countless lives!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "भारत व बिहार का त्रि-स्तरीय आपदा प्रबंधन तंत्र (आपदा प्रबंधन अधिनियम 2005)",
      "title_en": "Three-Tier Disaster Management Framework (Disaster Management Act 2005)",
      "caption_hi": "आपातकालीन हेल्पलाइन: 112 (एकीकृत आपात सेवा) · 101 (अग्निशमन) · 108/102 (एम्बुलेंस)",
      "caption_en": "Emergency Helplines: 112 (Unified Emergency) · 101 (Fire) · 108/102 (Ambulance)",
      "direction": "TB",
      "steps": [
        {
          "id": "d1",
          "label_hi": "1. राष्ट्रीय स्तर: NDMA (अध्यक्ष — भारत के प्रधानमंत्री)",
          "label_en": "1. National Level: NDMA (Chaired by Prime Minister)",
          "detail_hi": "आपदा प्रबंधन अधिनियम 2005 के तहत राष्ट्रीय नीतियाँ व NDRF (राष्ट्रीय आपदा मोचन बल) का संचालन",
          "detail_en": "Formed under DM Act 2005; frames national policy and deploys NDRF",
          "accent": "indigo"
        },
        {
          "id": "d2",
          "label_hi": "2. राज्य स्तर: BSDMA बिहार (अध्यक्ष — बिहार के मुख्यमंत्री)",
          "label_en": "2. State Level: BSDMA Bihar (Chaired by Chief Minister)",
          "detail_hi": "बिहार राज्य आपदा प्रबंधन प्राधिकरण (2007), SDRF टीमें, सुरक्षित शनिवार (विद्यालय कार्यक्रम) व इन्द्रवज्र अलर्ट",
          "detail_en": "Bihar State Disaster Management Authority (2007), SDRF, Safe Saturday school drills & alerts",
          "accent": "emerald"
        },
        {
          "id": "d3",
          "label_hi": "3. जिला स्तर: DDMA (अध्यक्ष — जिलाधिकारी / DM)",
          "label_en": "3. District Level: DDMA (Chaired by District Magistrate)",
          "detail_hi": "जिला आपदा नियंत्रण कक्ष, राहत शिविर, नाव-राशन व्यवस्था व अस्पतालों का समन्वय",
          "detail_en": "District emergency control room, relief camps, rescue boats & hospital coordination",
          "accent": "amber"
        },
        {
          "id": "d4",
          "label_hi": "4. गाँव एवं विद्यालय स्तर: समुदाय, पंचायत व छात्र स्वयंसेवक",
          "label_en": "4. Village & School Level: Community, Panchayat & Students",
          "detail_hi": "प्राथमिक चिकित्सा बॉक्स, मॉक ड्रिल, सुरक्षित निकासी मानचित्र व वैकल्पिक संचार (रेडियो/सैटेलाइट)",
          "detail_en": "First-aid kit, mock drills, evacuation map & alternative communication (radio/HAM)",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "d1",
          "to": "d2",
          "label_hi": "राज्य समन्वय",
          "label_en": "State Plan"
        },
        {
          "from": "d2",
          "to": "d3",
          "label_hi": "जिला क्रियान्वयन",
          "label_en": "District Action"
        },
        {
          "from": "d3",
          "to": "d4",
          "label_hi": "सामुदायिक रक्षा",
          "label_en": "Community Ready"
        }
      ]
    },
    "concept_md_hi": "### सामुदायिक प्राथमिक चिकित्सा (Community First Aid) के 5 जीवन-रक्षक नियम\nडॉक्टर या अस्पताल पहुँचने से पहले घायल को दी जाने वाली प्रारंभिक सहायता **प्राथमिक चिकित्सा** कहलाती है:\n1. **गंभीर रक्तस्राव (Bleeding):** घाव पर साफ सूती कपड़े से सीधा दबाव डालें और चोट वाले अंग को हृदय से थोड़ा ऊपर उठाकर रखें।\n2. **जलने पर (Burns):** जले हुए स्थान पर 10–15 मिनट तक **साफ ठंडा पानी** डालें; कभी भी मक्खन, तेल, टूथपेस्ट न लगाएँ और फफोले न फोड़ें।\n3. **हड्डी टूटने पर (Fracture):** टूटे अंग को बिल्कुल न हिलाएँ; लकड़ी की खपच्ची (Splint) और कपड़े की पट्टी से सहारा देकर अस्पताल ले जाएँ।\n4. **डूबने पर (Drowning):** पीड़ित को तुरंत पानी से निकालकर करवट लिटाएँ, पेट का पानी बाहर निकालें, साफ हवा दें और आवश्यकता होने पर कृत्रिम श्वसन (CPR) दें।\n5. **बाढ़ के बाद दस्त/निर्जलीकरण (ORS):** 1 लीटर उबले-ठंडे स्वच्छ पानी में **1 पैकेट ORS** (या 6 चम्मच चीनी + आधा चम्मच नमक) मिलाकर पिलाएँ।\n\n### बिहार का गौरव — \"मुख्यमंत्री विद्यालय सुरक्षा कार्यक्रम (सुरक्षित शनिवार)\"\nबिहार के प्रत्येक सरकारी विद्यालय में हर शनिवार को छात्रों को बाढ़, भूकम्प, वज्रपात, आग और सर्पदंश से बचाव का व्यावहारिक अभ्यास (मॉक ड्रिल) कराया जाता है!",
    "concept_md_en": "### Five Life-Saving Rules of Community First Aid\nImmediate initial care given before a doctor or ambulance arrives is **First Aid**:\n1. **Severe Bleeding:** Press firmly over the wound with a clean cloth pad and elevate the injured limb slightly.\n2. **Burns:** Pour **clean cool running water** for 10–15 minutes; never apply oil, butter, toothpaste, or burst blisters.\n3. **Fracture:** Keep the broken limb completely still; immobilize using a wooden splint and sling before hospital transport.\n4. **Drowning:** Pull victim to safety, clear airway, drain water safely, and administer rescue breathing / CPR if needed.\n5. **Diarrhoea / Dehydration (ORS):** Dissolve **1 ORS packet** (or 6 tsp sugar + half tsp salt) in 1 litre of clean boiled-and-cooled water.\n\n### Pride of Bihar — \"Surakshit Shaniwar (Safe Saturday)\"\nAcross Bihar government schools, every Saturday trains students through hands-on mock drills for floods, earthquakes, lightning, fire, and snakebite safety!",
    "exam_tip_hi": "पक्का OMR त्रिकूट: **आपदा प्रबंधन अधिनियम = 2005**, **NDMA के अध्यक्ष = प्रधानमंत्री**, **BSDMA बिहार के अध्यक्ष = मुख्यमंत्री**, तथा **जिला DDMA के अध्यक्ष = जिलाधिकारी (DM)**!",
    "exam_tip_en": "Lock the 3 chairs under **DM Act 2005**: **NDMA = Prime Minister**, **BSDMA = Chief Minister**, **DDMA = District Magistrate (DM)**!",
    "glossary_terms": [
      {
        "term_hi": "प्राथमिक चिकित्सा (First Aid)",
        "term_en": "First Aid",
        "pronunciation_hi": "प्रा-थ-मि-क चि-कि-त्सा",
        "definition_hi": "दुर्घटना या आपदा के तुरंत बाद डॉक्टर के आने से पहले घायल का जीवन बचाने व स्थिति बिगड़ने से रोकने हेतु दी जाने वाली प्रारंभिक सहायता।",
        "definition_en": "Immediate preliminary assistance given to an injured or ill person before professional medical care arrives."
      },
      {
        "term_hi": "ओ.आर.एस. (ORS घोल)",
        "term_en": "Oral Rehydration Solution (ORS)",
        "pronunciation_hi": "ओ आ-र ए-स घो-ल",
        "definition_hi": "बाढ़ व गर्मी में डायरिया या निर्जलीकरण से बचाने वाला जीवनरक्षक नमक-चीनी व इलेक्ट्रोलाइट घोल।",
        "definition_en": "Life-saving electrolyte-sugar-salt solution preventing fatal dehydration from diarrhoea after floods."
      }
    ],
    "quick_check": {
      "q_hi": "जले हुए अंग पर प्राथमिक चिकित्सा के रूप में सबसे पहले क्या डालना चाहिए और क्या नहीं लगाना चाहिए?",
      "q_en": "What should you apply first to a burn during First Aid, and what should you avoid?",
      "answer_hi": "तुरंत **साफ ठंडा पानी** (10–15 मिनट) डालें; कभी भी तेल, मक्खन या टूथपेस्ट न लगाएँ और फफोले न फोड़ें।",
      "answer_en": "Pour **clean cool water** for 10–15 minutes; never apply oil, butter, or toothpaste, and never pop blisters."
    }
  },
  {
    "id": "sst9-14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 *आपदा प्रबंधन* (भूगोल खण्ड-ख) के सभी प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नों के मानक उत्तर यहाँ संकलित हैं।",
    "analogy_en": "Complete standard answers to all SCERT Bihar Class 9 Disaster Management textbook back-exercises are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार पाठ्यपुस्तक अभ्यास: त्वरित प्रश्नोत्तर तालिका (अध्याय 14)",
      "title_en": "SCERT Bihar Textbook Exercises: Quick Q&A Table (Chapter 14)",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक मानक उत्तर"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Standard Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "बिहार की किस नदी को \"बिहार का शोक\" कहा जाता है?",
            "कोसी नदी (मार्ग बदलने व भारी गाद के कारण उत्तरी बिहार में भीषण बाढ़)।"
          ],
          "cells_en": [
            "Which river is known as the \"Sorrow of Bihar\"?",
            "Kosi River (frequent course shifts & heavy silt causing severe North Bihar floods)."
          ]
        },
        {
          "cells_hi": [
            "भारत में \"आपदा प्रबंधन अधिनियम\" किस वर्ष पारित किया गया?",
            "वर्ष 2005 में (NDMA, SDMA व DDMA की स्थापना)।"
          ],
          "cells_en": [
            "In which year was India’s Disaster Management Act passed?",
            "In 2005 (establishing NDMA, SDMA, and DDMA)."
          ]
        },
        {
          "cells_hi": [
            "भोपाल गैस त्रासदी कब हुई और कौन-सी जहरीली गैस रिस गई थी?",
            "2–3 दिसम्बर 1984; मिथाइल आइसोसायनेट (MIC) गैस।"
          ],
          "cells_en": [
            "When did the Bhopal Gas Tragedy occur and which gas leaked?",
            "2–3 December 1984; Methyl Isocyanate (MIC)."
          ]
        },
        {
          "cells_hi": [
            "बिजली के शॉर्ट-सर्किट से लगी आग को किस चीज़ से बुझाना चाहिए?",
            "मेन स्विच बंद कर सूखी रेत, मिट्टी या CO2 अग्निशामक से (पानी से कभी नहीं)।"
          ],
          "cells_en": [
            "How should an electrical short-circuit fire be extinguished?",
            "Switch off mains and use dry sand or a CO2 extinguisher (never water)."
          ]
        },
        {
          "cells_hi": [
            "राष्ट्रीय आपदा प्रबंधन प्राधिकरण (NDMA) के पदेन अध्यक्ष कौन होते हैं?",
            "भारत के प्रधानमंत्री (तथा राज्य BSDMA के मुख्यमंत्री)।"
          ],
          "cells_en": [
            "Who is the ex-officio Chairperson of NDMA?",
            "Prime Minister of India (and Chief Minister for State BSDMA)."
          ]
        },
        {
          "cells_hi": [
            "आपातकालीन स्थिति में पुलिस, अग्निशमन और एम्बुलेंस हेतु प्रमुख हेल्पलाइन नंबर क्या हैं?",
            "एकीकृत आपात: 112 · अग्निशमन: 101 · एम्बुलेंस: 108/102।"
          ],
          "cells_en": [
            "What are India’s key emergency helplines?",
            "Unified Emergency: 112 · Fire: 101 · Ambulance: 108/102."
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार मुख्य अभ्यास प्रश्नोत्तर (विस्तृत)\n**प्रश्न 1: आपदा प्रबंधन क्या है? इसके मुख्य उद्देश्य लिखें।**\n- **उत्तर:** आपदा के पूर्व, आपदा के दौरान और आपदा के बाद जन-धन की क्षति को न्यूनतम करने हेतु की जाने वाली सुनियोजित तैयारी, बचाव, राहत और पुनर्वास की समग्र प्रक्रिया को **आपदा प्रबंधन** कहते हैं। इसके मुख्य उद्देश्य हैं — मानव जीवन की रक्षा, संपत्ति व पर्यावरण का संरक्षण और सामान्य जनजीवन की शीघ्र बहाली।\n\n**प्रश्न 2: उत्तरी बिहार में बाढ़ से बचाव के चार व्यावहारिक उपाय लिखें।**\n- **उत्तर:** (1) नदियों के तटबंधों की समय पर मरम्मत व वृक्षारोपण, (2) बाढ़ पूर्व चेतावनी व ऊँचे शरण स्थलों (फ्लड शेल्टर) की व्यवस्था, (3) प्रत्येक ग्राम पंचायत में नाव, लाइफ जैकेट, टॉर्च, सूखा राशन व प्राथमिक चिकित्सा किट रखना, तथा (4) बाढ़ के बाद उबला पानी, ब्लीचिंग पाउडर व ORS से महामारी रोकना।\n\n**प्रश्न 3: विद्यालय आपदा प्रबंधन योजना (School Safety Plan) क्यों आवश्यक है?**\n- **उत्तर:** बच्चे दिन के 6–7 घंटे विद्यालय में रहते हैं। विद्यालय में आपात निकासी मानचित्र, अग्निशामक, फर्स्ट-एड बॉक्स और \"सुरक्षित शनिवार\" के नियमित मॉक ड्रिल से भूकम्प या आग के समय बिना भगदड़ सभी बच्चों की जान बचाई जा सकती है।",
    "concept_md_en": "### Detailed SCERT Bihar Textbook Solutions\n**Q1: What is Disaster Management? State its core objectives.**\n- **Answer:** Disaster Management is the organized cycle of preparedness, mitigation, emergency response, relief, and recovery before, during, and after a disaster to save human lives, protect property, and restore normal community life rapidly.\n\n**Q2: List four practical flood-safety measures for North Bihar.**\n- **Answer:** (1) Timely repair of river embankments and afforestation, (2) early warning dissemination and elevated flood shelters, (3) village-level rescue boats, dry rations, torches, and first-aid kits, and (4) boiled water, bleaching powder, and ORS to prevent post-flood epidemics.\n\n**Q3: Why is a School Disaster Management Plan essential?**\n- **Answer:** Students spend 6–7 hours daily at school; evacuation maps, fire extinguishers, first-aid kits, and Bihar’s \"Surakshit Shaniwar\" mock drills prevent stampedes and save young lives during earthquakes or fires.",
    "exam_tip_hi": "याद रखें: सड़क दुर्घटना में घायल व्यक्ति की मदद करने वाले नागरिक को कानून द्वारा पूर्ण सुरक्षा दी गई है (**गुड समैरिटन / नेक नागरिक कानून**) — इसलिए बेझिझक 108/112 बुलाएँ!",
    "exam_tip_en": "Important civic note: India’s **Good Samaritan Law** protects citizens who help road-accident victims reach hospitals during the Golden Hour!",
    "glossary_terms": [
      {
        "term_hi": "सिस्मोग्राफ (Seismograph)",
        "term_en": "Seismograph",
        "pronunciation_hi": "सि-स्मो-ग्रा-फ",
        "definition_hi": "पृथ्वी के भीतर से आने वाली भूकम्पीय तरंगों को मापने और ग्राफ पर अंकित करने वाला वैज्ञानिक उपकरण।",
        "definition_en": "Scientific instrument that detects and records seismic waves produced by an earthquake."
      },
      {
        "term_hi": "सुरक्षित शनिवार (Safe Saturday)",
        "term_en": "Surakshit Shaniwar (Bihar)",
        "pronunciation_hi": "सु-र-क्षि-त श-नि-वा-र",
        "definition_hi": "बिहार सरकार का विद्यालय सुरक्षा कार्यक्रम जिसमें हर शनिवार बच्चों को बाढ़, भूकम्प, आग व वज्रपात से बचाव का व्यावहारिक प्रशिक्षण दिया जाता है।",
        "definition_en": "Bihar’s flagship weekly school safety programme training students in mock drills for floods, quakes, fires, and lightning."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार राज्य आपदा प्रबंधन प्राधिकरण (BSDMA) के पदेन अध्यक्ष कौन होते हैं?",
      "q_en": "Who serves as the ex-officio Chairperson of the Bihar State Disaster Management Authority (BSDMA)?",
      "answer_hi": "**बिहार के मुख्यमंत्री**।",
      "answer_en": "The **Chief Minister of Bihar**."
    }
  },
  {
    "id": "sst9-14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Solutions",
    "analogy_hi": "आपदा प्रबंधन सबसे सरल और 100% अंक दिलाने वाला खण्ड है — कोसी बाढ़, 1934 भूकम्प, भोपाल गैस (1984 MIC), अग्नि/सड़क सुरक्षा और प्राथमिक चिकित्सा का यह बैंक पूरा तैयार कर लें!",
    "analogy_en": "Disaster Management is the highest-scoring section in BSEB SST — lock in Kosi floods, 1934 quake, Bhopal MIC (1984), fire/road safety, and First Aid below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वार्षिक परीक्षा संभावित हाई-यील्ड प्रश्न बैंक (अध्याय 14)",
      "title_en": "High-Yield Annual Exam Question Bank (Chapter 14)",
      "headers_hi": [
        "क्र.",
        "परीक्षा प्रश्न",
        "अंक",
        "मुख्य उत्तर संकेत"
      ],
      "headers_en": [
        "No.",
        "Exam Question",
        "Marks",
        "Key Answer Pointer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "उत्तरी बिहार भूकम्प के किस सर्वाधिक संवेदनशील ज़ोन में आता है?",
            "1M",
            "भूकम्प ज़ोन V (अत्यधिक जोखिम क्षेत्र)।"
          ],
          "cells_en": [
            "1",
            "North Bihar lies in which highest-risk seismic zone?",
            "1M",
            "Seismic Zone V (Very High Damage Risk Zone)."
          ]
        },
        {
          "cells_hi": [
            "2",
            "भूकम्प के समय कक्षा में छात्रों को कौन-सी तकनीक अपनानी चाहिए?",
            "1M",
            "झुको, ढको और पकड़ो (Drop, Cover, Hold)।"
          ],
          "cells_en": [
            "2",
            "Which classroom safety drill applies during an earthquake?",
            "1M",
            "Drop, Cover, and Hold."
          ]
        },
        {
          "cells_hi": [
            "3",
            "सड़क सुरक्षा में \"गोल्डन आवर\" का क्या महत्व है?",
            "2M",
            "दुर्घटना के बाद प्रथम 1 घंटे में इलाज मिलने से घायल का जीवन बचने की संभावना सर्वाधिक होती है।"
          ],
          "cells_en": [
            "3",
            "Why is the \"Golden Hour\" vital in road safety?",
            "2M",
            "Medical care within the first 1 hour after a crash maximizes survival."
          ]
        },
        {
          "cells_hi": [
            "4",
            "दक्षिणी बिहार में सुखाड़ से बचाव के 3 उपाय लिखें।",
            "2M",
            "वर्षा जल संचयन, पारंपरिक आहर-पइन पुनरुद्धार, ड्रिप सिंचाई व सूखा-रोधी फसलें।"
          ],
          "cells_en": [
            "4",
            "List 3 drought-mitigation measures for South Bihar.",
            "2M",
            "Rainwater harvesting, reviving Ahar-Pyne, drip irrigation & drought-hardy crops."
          ]
        },
        {
          "cells_hi": [
            "5",
            "प्राकृतिक व मानव-जनित आपदाओं में अंतर स्पष्ट करें तथा सामुदायिक प्राथमिक चिकित्सा के नियम लिखें।",
            "5M",
            "प्राकृतिक बनाम मानव-जनित उदाहरण + रक्तस्राव, जलन, अस्थिभंग, डूबना व ORS नियम।"
          ],
          "cells_en": [
            "5",
            "Distinguish natural & man-made disasters and outline Community First Aid.",
            "5M",
            "Natural vs man-made examples + First Aid for bleeding, burns, fractures, drowning & ORS."
          ]
        }
      ]
    },
    "concept_md_hi": "### मॉडल 2-अंकीय उत्तर (बिहार बोर्ड मानक)\n**प्रश्न: रसोई घर में LPG गैस सिलेंडर से रिसाव की गंध आने पर तुरंत क्या करना और क्या नहीं करना चाहिए?**\n- **उत्तर:** (1) तुरंत सभी खिड़कियाँ व दरवाजे खोल दें और सिलेंडर का रेगुलेटर बंद कर दें। (2) किसी भी बिजली के स्विच (पंखा, बल्ब) को चालू या बंद **बिल्कुल न करें** तथा माचिस या लाइटर न जलाएँ, क्योंकि छोटी-सी चिंगारी से विस्फोट हो सकता है। तुरंत घर से बाहर निकलकर गैस एजेंसी या 101 पर सूचित करें।\n\n### मॉडल 5-अंकीय उत्तर संकेत\n- आपदा प्रबंधन के दीर्घ उत्तर में हमेशा **आपदा से पहले (तैयारी), आपदा के दौरान (बचाव/प्राथमिक चिकित्सा), तथा आपदा के बाद (पुनर्वास/स्वच्छता)** — इन तीन शीर्षकों में लिखने पर परीक्षक पूरे 5 में से 5 अंक देते हैं!",
    "concept_md_en": "### Model 2-Mark Answer (BSEB Standard)\n**Q: What should you immediately do and NOT do if you smell an LPG gas leak in the kitchen?**\n- **Answer:** (1) Open all doors and windows immediately and switch off the cylinder regulator. (2) **Never** operate any electrical switch (fan/light) or light a match/lighter, as a tiny spark can cause an explosion; step outside and call the gas agency or 101.\n\n### Model 5-Mark Answer Blueprint\n- Organizing any disaster answer into **Before (Preparedness), During (Response/First Aid), and After (Recovery/Hygiene)** guarantees full marks!",
    "exam_tip_hi": "आपातकालीन जीवन-रक्षक किट की 5 अनिवार्य वस्तुएँ याद रखें: **टॉर्च व अतिरिक्त बैटरी, बैटरी वाला रेडियो, प्राथमिक चिकित्सा व ORS, सूखा भोजन-पेयजल, तथा प्लास्टिक थैली में महत्वपूर्ण दस्तावेज**!",
    "exam_tip_en": "Remember the 5 emergency kit essentials: **Torch & batteries, battery radio, First-Aid & ORS, dry food & clean water, and waterproofed documents**!",
    "glossary_terms": [
      {
        "term_hi": "एन.डी.आर.एफ. व एस.डी.आर.एफ.",
        "term_en": "NDRF & SDRF",
        "pronunciation_hi": "ए-न-डी-आ-र-ए-फ ए-वं ए-स-डी-आ-र-ए-फ",
        "definition_hi": "आपदा प्रबंधन अधिनियम 2005 के तहत गठित राष्ट्रीय एवं राज्य आपदा मोचन बल जो बाढ़, भूकम्प व दुर्घटना में विशेष बचाव कार्य करते हैं।",
        "definition_en": "National & State Disaster Response Forces established under the 2005 Act for specialized search and rescue."
      },
      {
        "term_hi": "वैकल्पिक संचार साधन",
        "term_en": "Alternative Communication",
        "pronunciation_hi": "वै-क-ल्पि-क सं-चा-र सा-ध-न",
        "definition_hi": "आपदा में मोबाइल टावर ध्वस्त होने पर काम आने वाले संचार साधन — जैसे रेडियो, हैम (HAM) रेडियो, वॉकी-टॉकी और सैटेलाइट फोन।",
        "definition_en": "Resilient communication channels when mobile networks collapse — radio, HAM radio, walkie-talkies, and satellite phones."
      }
    ],
    "quick_check": {
      "q_hi": "आपदा के समय जब मोबाइल नेटवर्क ठप हो जाए, तो कौन-से दो वैकल्पिक संचार साधन सबसे उपयोगी होते हैं?",
      "q_en": "Which two alternative communication tools prove most useful when mobile networks fail during a disaster?",
      "answer_hi": "**हैम (HAM) रेडियो / वॉकी-टॉकी** और **उपग्रह (सैटेलाइट) फोन**।",
      "answer_en": "**HAM Radio / Walkie-Talkie** and **Satellite Phone**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कोसी (\"बिहार का शोक\")",
      "fact_hi": "उत्तरी बिहार के 28 जिले बाढ़-प्रवण; अगस्त 2008 में कुसहा तटबंध टूटने से भयावह कोसी बाढ़।",
      "fact_en": "28 Bihar districts flood-prone; Aug 2008 Kusaha breach caused massive Kosi floods."
    },
    {
      "tag": "15 जनवरी 1934 (भूकम्प)",
      "fact_hi": "बिहार का महा-भूकम्प; उत्तरी बिहार ज़ोन V में; मापन: रिक्टर स्केल व सिस्मोग्राफ; बचाव: झुको-ढको-पकड़ो।",
      "fact_en": "Great Bihar Earthquake (15 Jan 1934); North Bihar Zone V; Richter Scale & Drop-Cover-Hold."
    },
    {
      "tag": "2–3 दिसम्बर 1984 (भोपाल)",
      "fact_hi": "यूनियन कार्बाइड संयंत्र से मिथाइल आइसोसायनेट (MIC) गैस रिसाव — विश्व की सबसे बड़ी औद्योगिक रासायनिक आपदा।",
      "fact_en": "Union Carbide Methyl Isocyanate (MIC) gas leak in Bhopal — worst industrial chemical disaster."
    },
    {
      "tag": "2005 अधिनियम (NDMA/BSDMA)",
      "fact_hi": "आपदा प्रबंधन अधिनियम 2005: NDMA (PM अध्यक्ष), BSDMA बिहार (CM अध्यक्ष), DDMA (DM अध्यक्ष), NDRF/SDRF।",
      "fact_en": "DM Act 2005: NDMA (PM), BSDMA Bihar (CM), DDMA (DM), NDRF/SDRF."
    },
    {
      "tag": "अग्नि व सड़क सुरक्षा",
      "fact_hi": "कपड़े में आग -> रुको-लेटो-लुढ़को; बिजली आग पर पानी नहीं (रेत/CO2); सड़क घायल हेतु \"गोल्डन आवर\" (प्रथम 1 घंटा)।",
      "fact_en": "Fire: Stop-Drop-Roll, sand/CO2 on electric fire; Road crash: Golden Hour (first 1 hour)."
    },
    {
      "tag": "हेल्पलाइन व ORS",
      "fact_hi": "112 (आपात), 101 (अग्निशमन), 108/102 (एम्बुलेंस) · जलने पर ठंडा पानी · दस्त में ORS घोल · सुरक्षित शनिवार बिहार।",
      "fact_en": "Helplines: 112, 101, 108 · Cool water on burns · ORS for dehydration · Bihar Surakshit Shaniwar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिजली या पेट्रोल से लगी आग पर पानी डालकर बुझाने का विकल्प चुन लेना।",
      "mistake_en": "Choosing water to extinguish electrical or oil fires.",
      "fix_hi": "बिजली से लगी आग पर **पानी कभी नहीं** डालना चाहिए (करंट का खतरा); मेन स्विच बंद कर **रेत या CO2 अग्निशामक** का प्रयोग करें।",
      "fix_en": "**Never pour water** on electrical/oil fires (electrocution/spread risk); switch off mains and use **dry sand or CO2**."
    },
    {
      "mistake_hi": "जलने के प्राथमिक उपचार में तेल, घी या टूथपेस्ट लगाने को सही मान लेना।",
      "mistake_en": "Believing butter, oil, or toothpaste should be applied to burns.",
      "fix_hi": "जले स्थान पर केवल **साफ ठंडा बहता पानी** 10–15 मिनट डालें — तेल या टूथपेस्ट गर्मी को अंदर रोककर घाव व संक्रमण बढ़ाते हैं।",
      "fix_en": "Pour only **clean cool water** for 10–15 minutes — oil or toothpaste traps heat and causes infection."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बिहार की कोसी बाढ़, सुखाड़ (आहर-पइन) एवं भूकम्प ज़ोन V सुरक्षा",
      "topic_en": "Bihar Kosi Floods, South Bihar Drought & Seismic Zone V Safety",
      "years": [
        "2022",
        "2023",
        "2024",
        "2025"
      ],
      "expected_marks": 6
    },
    {
      "topic_hi": "भोपाल गैस (1984 MIC), अग्नि-सड़क सुरक्षा, प्राथमिक चिकित्सा व NDMA/BSDMA",
      "topic_en": "Bhopal MIC (1984), Fire/Road Safety, First Aid & NDMA/BSDMA",
      "years": [
        "2021",
        "2023",
        "2024",
        "2025"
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
  'bseb-9-sst-ch14',
  3,
  'छात्र प्राकृतिक एवं मानव-जनित आपदाओं में अंतर कर सकेंगे, बिहार की बाढ़-सुखाड़-भूकम्प-वज्रपात सुरक्षा विधियों का अभ्यास कर सकेंगे तथा आग, सड़क सुरक्षा, भोपाल गैस सबक और सामुदायिक प्राथमिक चिकित्सा में दक्ष होंगे।',
  'Students will distinguish natural vs man-made disasters, practice Bihar flood/drought/quake/lightning safety drills, and apply fire, road, chemical safety, and Community First Aid.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्राकृतिक बनाम मानव-जनित आपदाएँ एवं बिहार बाढ़-सुखाड़-भूकम्प सुरक्षा",
    "phase_en": "Natural vs Man-Made Disasters & Bihar Flood/Drought/Quake Safety",
    "teacher_action_hi": "आपदा प्रबंधन के 4 चरण बोर्ड पर बनाएँ। उत्तरी बिहार की कोसी बाढ़, दक्षिणी बिहार के आहर-पइन सुखाड़ उपाय और भूकम्प ज़ोन V (\"झुको-ढको-पकड़ो\") का प्रत्यक्ष कक्षा अभ्यास कराएँ।",
    "teacher_action_en": "Map the 4 DM phases; connect North Bihar Kosi floods, South Bihar Ahar-Pyne drought defence, and perform a live classroom Drop-Cover-Hold drill.",
    "student_check_hi": "त्वरित जाँच: \"बिहार का शोक किस नदी को कहते हैं?\", \"1934 का बिहार भूकम्प कब आया?\" व \"झुको-ढको-पकड़ो कब करते हैं?\"",
    "student_check_en": "Check: Sorrow of Bihar? Date of 1934 Bihar quake? When to use Drop-Cover-Hold?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मानव-जनित आपदाएँ: आग सुरक्षा, सड़क-रेल संकेत एवं भोपाल गैस (1984 MIC)",
    "phase_en": "Man-Made Disasters: Fire, Road/Rail Signs & Bhopal MIC (1984)",
    "teacher_action_hi": "बोर्ड पर तीनों प्रकार के यातायात संकेत (वृत्त, त्रिभुज, आयत) बनाएँ। बिजली आग बनाम साधारण आग, LPG रिसाव नियम, \"रुको-लेटो-लुढ़को\" और भोपाल गैस त्रासदी (1984 MIC) समझाएँ।",
    "teacher_action_en": "Sketch circular, triangular, and rectangular road signs; teach LPG leak rules, Stop-Drop-Roll, electrical fire safety, and 1984 Bhopal MIC lessons.",
    "student_check_hi": "पूछें: \"LPG गंध आने पर बिजली स्विच क्यों नहीं छूना चाहिए?\" व \"गोल्डन आवर क्या है?\"",
    "student_check_en": "Ask: Why must you avoid electrical switches during an LPG leak? Define Golden Hour."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "सामुदायिक प्राथमिक चिकित्सा (First Aid), ORS एवं NDMA/BSDMA (सुरक्षित शनिवार)",
    "phase_en": "Community First Aid, ORS Preparation & NDMA/BSDMA (Safe Saturday)",
    "teacher_action_hi": "जलन (ठंडा पानी), रक्तस्राव (साफ कपड़े से दबाव), अस्थिभंग (खपच्ची) व घर में ORS (1 लीटर पानी + 6 चम्मच चीनी + आधा चम्मच नमक) बनाने की विधि सिखाएँ। 112, 101, 108 नंबर दोहराएँ।",
    "teacher_action_en": "Demonstrate First Aid for burns, bleeding, splinting fractures, and mixing ORS; review NDMA/BSDMA/DDMA chairs and helplines 112, 101, 108.",
    "student_check_hi": "प्रत्येक पंक्ति से एक छात्र 112, 101, 108 नंबर और NDMA/BSDMA के अध्यक्ष बताए।",
    "student_check_en": "Cold-call students on helplines 112, 101, 108 and the chairpersons of NDMA and BSDMA."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: आपदा प्रबंधन एवं बिहार सुरक्षा सूत्र",
    "heading_en": "Blackboard Summary: Disaster Management & Bihar Safety Code",
    "points_hi": [
      "बिहार प्राकृतिक आपदाएँ: कोसी बाढ़ (2008, 28 जिले) | द. बिहार सुखाड़ (आहर-पइन) | भूकम्प ज़ोन V (15 जन. 1934)",
      "मानव-जनित: भोपाल गैस (2–3 दिस. 1984, MIC) | बिजली आग (रेत/CO2, पानी नहीं) | कपड़े में आग (रुको-लेटो-लुढ़को)",
      "संस्थाएँ (2005 अधिनियम): NDMA (PM) -> BSDMA बिहार (CM) -> DDMA (DM) -> NDRF/SDRF + सुरक्षित शनिवार",
      "प्राथमिक चिकित्सा व हेल्पलाइन: जलन पर ठंडा पानी | दस्त में ORS | 112 (आपात), 101 (अग्नि), 108 (एम्बुलेंस)"
    ],
    "points_en": [
      "Bihar Natural: Kosi Floods (2008, 28 dist.) | South Bihar Drought (Ahar-Pyne) | Seismic Zone V (1934)",
      "Man-Made: Bhopal Gas (2–3 Dec 1984, MIC) | Electric fire (sand/CO2) | Clothes on fire (Stop-Drop-Roll)",
      "Institutions (2005 Act): NDMA (PM) -> BSDMA Bihar (CM) -> DDMA (DM) -> NDRF/SDRF + Safe Saturday",
      "First Aid & Helplines: Cool water on burns | ORS | 112 (Emergency), 101 (Fire), 108 (Ambulance)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शून्य-खर्च गतिविधि: \"सुरक्षित शनिवार मॉक ड्रिल एवं कक्षा निकासी मानचित्र\"",
    "title_en": "Zero-Cost Activity: \"Surakshit Shaniwar Mock Drill & Evacuation Map\"",
    "materials_hi": "कक्षा के डेस्क, एक सीटी/घंटी और चॉक",
    "materials_en": "Classroom desks, a bell/whistle, and chalk",
    "steps_hi": "सीटी बजने पर सभी छात्र 10 सेकंड में शांत रहकर डेस्क के नीचे \"झुको-ढको-पकड़ो\" अभ्यास करें। दूसरी सीटी पर कतारबद्ध होकर 45 सेकंड में बिना धक्का-मुक्की खुले विद्यालय मैदान में एकत्र हों और प्राथमिक चिकित्सा किट की 5 वस्तुएँ दोहराएँ।",
    "steps_en": "On whistle 1, students execute a 10-second Drop-Cover-Hold under desks. On whistle 2, they evacuate calmly in single file to the open playground within 45 seconds and recite the 5 emergency kit items."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्राकृतिक और मानव-जनित आपदाओं के 5-5 उदाहरण तथा आपातकालीन हेल्पलाइन नंबर (112, 101, 108) कॉपी में लिखें।",
    "task_en": "List 5 natural and 5 man-made disasters along with India’s emergency helplines (112, 101, 108)."
  },
  {
    "level": "BOARD",
    "task_hi": "भूकम्प के समय कक्षा के भीतर सुरक्षा नियम तथा जले हुए व्यक्ति के प्राथमिक उपचार पर 4-4 स्पष्ट बिंदु लिखें।",
    "task_en": "Write 4 rules each for classroom earthquake safety and First Aid for burns."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने घर की एक \"पारिवारिक आपदा तैयारी किट\" की सूची और घर के सभी सदस्यों के लिए बाढ़/भूकम्प मिलने का सुरक्षित स्थान तय कर 1 पृष्ठ पर लिखें।",
    "task_en": "Prepare a 1-page Family Emergency Kit checklist and safe family meeting point plan for floods or earthquakes."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "भूकम्प आने पर छात्र तुरंत सीढ़ियों से भागकर या लिफ्ट से नीचे उतरना सबसे सुरक्षित समझते हैं।",
    "misconception_en": "Students think rushing down stairs or taking lifts during shaking is safest.",
    "correction_hi": "झटकों के दौरान सीढ़ियों पर भगदड़ और लिफ्ट फँसना जानलेवा होता है — पहले **झुको-ढको-पकड़ो** करें और झटके रुकने के बाद शांत होकर सीढ़ियों से बाहर निकलें।",
    "correction_en": "Never run on stairs or use lifts while shaking — perform **Drop-Cover-Hold** first, then evacuate calmly after tremors stop."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि यदि किसी के कपड़े में आग लग जाए तो पानी ढूँढने के लिए तेजी से दौड़ना चाहिए।",
    "misconception_en": "Students believe running toward water helps if clothes catch fire.",
    "correction_hi": "दौड़ने से हवा (ऑक्सीजन) मिलकर आग और भड़कती है — तुरंत वहीं **रुकें, जमीन पर लेटें और लुढ़कें (Stop-Drop-Roll)** या मोटे सूती कम्बल से ढकें।",
    "correction_en": "Running feeds oxygen to flames — immediately **Stop, Drop, and Roll** or wrap in a thick cotton blanket."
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
    '10000032-0014-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch14', 'बिहार आपदा महा-कुंजी', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'बिहार की कोसी बाढ़, 1934 भूकम्प, ज़ोन V और 1984 भोपाल गैस त्रासदी के प्रमुख तथ्य दोहराएँ।',
    'Recall Bihar’s Kosi floods, 1934 earthquake, Seismic Zone V, and 1984 Bhopal Gas Tragedy.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिहार का शोक · 1934 बिहार भूकम्प तिथि · उत्तरी बिहार भूकम्प ज़ोन · 1984 भोपाल जहरीली गैस — तुरंत बोलें!",
  "front_en": "State Sorrow of Bihar, 1934 Bihar quake date, North Bihar seismic zone & 1984 Bhopal gas!",
  "back_hi": "बिहार का शोक: कोसी नदी (2008 कुसहा बाढ़) | बिहार महा-भूकम्प: 15 जनवरी 1934 | उत्तरी बिहार: भूकम्प ज़ोन V | भोपाल गैस त्रासदी (2–3 दिसम्बर 1984): मिथाइल आइसोसायनेट (MIC) गैस।",
  "back_en": "Sorrow of Bihar: Kosi River (2008 breach) | Great Bihar Quake: 15 Jan 1934 | North Bihar: Seismic Zone V | Bhopal Tragedy (2–3 Dec 1984): Methyl Isocyanate (MIC).",
  "pronunciation_hi": "को-सी · रि-क्ट-र स्के-ल · मि-था-इ-ल आ-इ-सो-सा-य-ने-ट",
  "mnemonic_hi": "कोसी (बाढ़) · 15 जन. 1934 (भूकम्प ज़ोन V) · 2–3 दिस. 1984 (भोपाल MIC)!",
  "mnemonic_en": "Kosi (Flood) · 15 Jan 1934 (Quake Zone V) · 2–3 Dec 1984 (Bhopal MIC)!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch14', 'NDMA, BSDMA व प्राथमिक चिकित्सा', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'आपदा प्रबंधन अधिनियम 2005, NDMA/BSDMA अध्यक्ष और आपातकालीन हेल्पलाइन याद करें।',
    'Recall the DM Act 2005, NDMA/BSDMA chairs, First Aid burn rule, and emergency helplines.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आपदा कानून वर्ष · NDMA/BSDMA/DDMA के अध्यक्ष · हेल्पलाइन (आपात/अग्नि/एम्बुलेंस) · जलने पर पहला उपचार बताएँ!",
  "front_en": "State DM Act year, NDMA/BSDMA/DDMA chairs, helplines & burn First Aid rule!",
  "back_hi": "आपदा प्रबंधन अधिनियम: 2005 | NDMA अध्यक्ष: प्रधानमंत्री | BSDMA बिहार अध्यक्ष: मुख्यमंत्री | DDMA अध्यक्ष: जिलाधिकारी (DM) | हेल्पलाइन: 112 (आपात), 101 (अग्निशमन), 108 (एम्बुलेंस) | जलने पर: 10–15 मिनट साफ ठंडा पानी (तेल/टूथपेस्ट नहीं)।",
  "back_en": "DM Act: 2005 | NDMA: PM | BSDMA Bihar: CM | DDMA: DM | Helplines: 112 (Emergency), 101 (Fire), 108 (Ambulance) | Burns: 10–15 mins cool water (never oil/toothpaste).",
  "pronunciation_hi": "ए-न-डी-ए-म-ए · बी-ए-स-डी-ए-म-ए · प्रा-थ-मि-क चि-कि-त्सा",
  "mnemonic_hi": "PM (देश) -> CM (बिहार) -> DM (जिला) | नंबर: 112 · 101 · 108!",
  "mnemonic_en": "PM (NDMA) -> CM (BSDMA) -> DM (DDMA) | Dial: 112 · 101 · 108!"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch14', 'आपदा एवं सुरक्षा नियम मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'आपातकालीन स्थितियों (स्तंभ A) को उनके सही बचाव/उपचार उपाय (स्तंभ B) से मिलाएँ:',
    'Match each emergency situation (Column A) with its accurate life-saving action (Column B):',
    NULL, NULL,
    'भूकम्प में झुको-ढको-पकड़ो, कपड़े में आग पर रुको-लेटो-लुढ़को, बिजली आग पर रेत/CO2 और दस्त में ORS।', 'Quake -> Drop-Cover-Hold; Clothes fire -> Stop-Drop-Roll; Electric fire -> Sand/CO2; Diarrhoea -> ORS.',
    'भूकम्प (झुको-ढको-पकड़ो), कपड़े में आग (रुको-लेटो-लुढ़को), बिजली आग (रेत या CO2), बाढ़ उपरांत दस्त (ORS घोल)।', 'Earthquake -> Drop-Cover-Hold; Clothes fire -> Stop-Drop-Roll; Electric fire -> Sand/CO2; Diarrhoea -> ORS.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "आपदा स्थिति और सही सुरक्षा नियम का मिलान करें",
  "instruction_en": "Match each emergency scenario with its exact safety action",
  "pairs": [
    {
      "id": "sst9-14-m1",
      "left_hi": "कक्षा में अचानक भूकम्प आना",
      "left_en": "Sudden earthquake inside classroom",
      "right_hi": "झुको, ढको और पकड़ो (Drop-Cover-Hold)",
      "right_en": "Drop, Cover, and Hold"
    },
    {
      "id": "sst9-14-m2",
      "left_hi": "व्यक्ति के कपड़ों में आग लगना",
      "left_en": "Person’s clothes catch fire",
      "right_hi": "रुको, लेटो और लुढ़को (Stop-Drop-Roll)",
      "right_en": "Stop, Drop, and Roll"
    },
    {
      "id": "sst9-14-m3",
      "left_hi": "बिजली के शॉर्ट-सर्किट से आग",
      "left_en": "Electrical short-circuit fire",
      "right_hi": "मेन स्विच बंद कर रेत या CO2 अग्निशामक",
      "right_en": "Switch off mains; use dry sand or CO2"
    },
    {
      "id": "sst9-14-m4",
      "left_hi": "बाढ़ के बाद डायरिया / निर्जलीकरण",
      "left_en": "Post-flood diarrhoea / dehydration",
      "right_hi": "उबले पानी में ORS घोल पिलाना",
      "right_en": "Administer ORS in clean boiled water"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch14', 'भूकम्प सुरक्षा मंत्र वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'भूकम्प के समय कक्षा या घर के भीतर सुरक्षा नियम पर सटीक वाक्य क्रमबद्ध करें:',
    'Assemble the indoor earthquake safety rule sentence:',
    NULL, NULL,
    '"भूकम्प आने पर" से शुरू कर "अपनाना चाहिए" पर समाप्त करें।', 'Start with "भूकम्प आने पर" and end with "अपनाना चाहिए".',
    'भूकम्प आने पर मजबूत मेज के नीचे झुको ढको और पकड़ो नियम अपनाना चाहिए।', 'During an earthquake, follow Drop, Cover, and Hold under a sturdy table.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भूकम्प सुरक्षा का स्वर्ण नियम वाक्य सजाएँ",
  "prompt_en": "Order the golden classroom earthquake safety rule",
  "grammar_formula": "भूकम्प आने पर + मजबूत मेज के नीचे + झुको ढको और पकड़ो + नियम + अपनाना चाहिए",
  "tokens": [
    "भूकम्प आने पर",
    "मजबूत मेज के नीचे",
    "झुको ढको और पकड़ो",
    "नियम",
    "अपनाना चाहिए"
  ],
  "distractors": [
    "लिफ्ट से भागने का",
    "काँच की खिड़की"
  ],
  "correct_sentence": "भूकम्प आने पर मजबूत मेज के नीचे झुको ढको और पकड़ो नियम अपनाना चाहिए",
  "pronunciation_hi": "भू-क-म्प आ-ने प-र म-ज-बू-त मे-ज के नी-चे झु-को ढ-को औ-र प-क-ड़ो नि-य-म अ-प-ना-ना चा-हि-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch14', 'कोसी व बिहार बाढ़ वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'कोसी नदी और उत्तरी बिहार की बाढ़ पर सटीक तथ्य वाक्य सजाएँ:',
    'Construct the exact board sentence linking Kosi River with Bihar floods:',
    NULL, NULL,
    '"मार्ग बदलने के कारण" से शुरू कर "कहा जाता है" पर समाप्त करें।', 'Begin with "मार्ग बदलने के कारण" and end with "कहा जाता है".',
    'मार्ग बदलने के कारण कोसी नदी को बिहार का शोक कहा जाता है।', 'Because of its frequent course shifts, the Kosi River is called the Sorrow of Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "कोसी नदी पर सटीक बिहार बोर्ड वाक्य सजाएँ",
  "prompt_en": "Arrange the exact board sentence on the Kosi River",
  "grammar_formula": "कारण (मार्ग बदलने के कारण) + कोसी नदी को + बिहार का शोक + कहा जाता है",
  "tokens": [
    "मार्ग बदलने के कारण",
    "कोसी नदी को",
    "बिहार का",
    "शोक",
    "कहा जाता है"
  ],
  "distractors": [
    "सोन नदी को",
    "वरदान"
  ],
  "correct_sentence": "मार्ग बदलने के कारण कोसी नदी को बिहार का शोक कहा जाता है",
  "pronunciation_hi": "मा-र्ग ब-द-ल-ने के का-र-ण को-सी न-दी को बि-हा-र का शो-क क-हा जा-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch14', 'रसोई LPG गैस रिसाव एवं अग्नि सुरक्षा प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'शाम के समय आप स्कूल से घर लौटते हैं और रसोई घर से LPG गैस रिसाव की तेज गंध आ रही है; कमरा अंधेरा है। एक प्रशिक्षित आपदा प्रबंधन विद्यार्थी के रूप में आपका सबसे सुरक्षित पहला कदम क्या होगा?',
    'You return from school at dusk and smell a strong LPG gas leak inside a dark kitchen. As a trained disaster-safety student, what is your safest immediate action?',
    NULL, NULL,
    'बिजली का कोई स्विच या माचिस बिल्कुल न छुएँ — खिड़की-दरवाजे खोलें, रेगुलेटर बंद करें और बाहर निकलें।', 'Never touch electrical switches or flames — open doors/windows, shut the regulator, evacuate, and call for help.',
    'LPG गैस हवा से भारी होकर कमरे में फैल जाती है; बल्ब या पंखे के स्विच की सूक्ष्म चिंगारी भी भयानक विस्फोट कर सकती है। इसलिए किसी भी बिजली स्विच या माचिस को छुए बिना खिड़की-दरवाजे खोलें, सिलेंडर का रेगुलेटर बंद करें और बाहर निकलकर बड़ों/अग्निशमन (101) को सूचित करें।', 'LPG spreads densely inside rooms and even a tiny light-switch spark can ignite an explosion. Without touching any electric switch or match, open doors/windows, turn off the regulator, step outside, and call adults or Fire Service (101).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "आपदा सुरक्षा प्रयोगशाला: रसोई में LPG गैस रिसाव संकट",
  "scene_title_en": "Disaster Safety Lab: Kitchen LPG Gas Leak Emergency",
  "prompt_hi": "विस्फोट रोकने और परिवार की जान बचाने हेतु सबसे सुरक्षित कदम चुनें:",
  "prompt_en": "Select the safest life-saving response to prevent an LPG explosion:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "गैस बाहर निकालने के लिए तुरंत बिजली का एग्जॉस्ट फैन और बल्ब का स्विच चालू करना",
      "label_en": "Switch on the electric exhaust fan and room light to inspect the cylinder"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "माचिस की तीली जलाकर देखना कि गैस पाइप में छेद कहाँ से हो रहा है",
      "label_en": "Light a matchstick to check where the rubber pipe is leaking"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "रसोई का दरवाजा बाहर से बंद कर देना ताकि गैस की गंध दूसरे कमरे में न आए",
      "label_en": "Shut the kitchen door tightly so the smell stays trapped inside"
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "बिना किसी बिजली स्विच या माचिस को छुए सभी खिड़की-दरवाजे खोलना, सिलेंडर का रेगुलेटर बंद करना और सुरक्षित बाहर निकलकर बड़ों व गैस एजेंसी/101 को सूचित करना",
      "label_en": "Avoid touching any electric switch or flame, open all doors and windows, turn off the cylinder regulator, evacuate safely, and alert elders & gas helpline/101"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch14', 'भोपाल गैस त्रासदी गैस (MIC)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '2–3 दिसम्बर 1984 की भोपाल गैस त्रासदी में यूनियन कार्बाइड कारखाने से किस जहरीली गैस का रिसाव हुआ था?',
    'Which toxic gas leaked from the Union Carbide plant during the Bhopal Gas Tragedy of 2–3 December 1984?',
    $json$[{"key":"A","text_hi":"मिथाइल आइसोसायनेट (MIC)","text_en":"Methyl Isocyanate (MIC)"},{"key":"B","text_hi":"ऑक्सीजन (O2)","text_en":"Oxygen (O2)"},{"key":"C","text_hi":"नाइट्रोजन (N2)","text_en":"Nitrogen (N2)"},{"key":"D","text_hi":"हीलियम (He)","text_en":"Helium (He)"}]$json$::jsonb, 'A',
    'संक्षिप्त नाम MIC है जो कीटनाशक बनाने में प्रयुक्त विषैला रसायन था।', 'Abbreviated MIC, used in pesticide manufacture.',
    'भोपाल गैस त्रासदी (1984) में मिथाइल आइसोसायनेट (MIC) गैस का रिसाव हुआ था।', 'Methyl Isocyanate (MIC) leaked during the 1984 Bhopal Gas Tragedy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch14', 'बिहार महा-भूकम्प तिथि (1934)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिहार के इतिहास का सबसे विनाशकारी महा-भूकम्प किस वर्ष आया था?',
    'In which year did the most devastating Great Earthquake strike Bihar?',
    $json$[{"key":"A","text_hi":"1905","text_en":"1905"},{"key":"B","text_hi":"1934 (15 जनवरी)","text_en":"1934 (15 January)"},{"key":"C","text_hi":"1962","text_en":"1962"},{"key":"D","text_hi":"1999","text_en":"1999"}]$json$::jsonb, 'B',
    'मुंगेर और उत्तरी बिहार को भारी क्षति पहुँचाने वाला ऐतिहासिक भूकम्प (15 जनवरी)।', 'Historic January earthquake that devastated Munger and North Bihar.',
    'बिहार का विनाशकारी महा-भूकम्प 15 जनवरी 1934 को आया था।', 'The devastating Bihar–Nepal earthquake struck on 15 January 1934.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch14', 'मानव-जनित आपदा पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से कौन एक "मानव-जनित आपदा (Man-Made Disaster)" है?',
    'Which of the following is a "Man-Made Disaster"?',
    $json$[{"key":"A","text_hi":"भूकम्प","text_en":"Earthquake"},{"key":"B","text_hi":"चक्रवात (Cyclone)","text_en":"Cyclone"},{"key":"C","text_hi":"रासायनिक गैस रिसाव एवं रेल दुर्घटना","text_en":"Chemical gas leak and rail accident"},{"key":"D","text_hi":"सुनामी (Tsunami)","text_en":"Tsunami"}]$json$::jsonb, 'C',
    'जो मानवीय लापरवाही या औद्योगिक-तकनीकी त्रुटि के कारण उत्पन्न हो।', 'Caused by industrial or human error rather than natural forces.',
    'रासायनिक गैस रिसाव व रेल दुर्घटना मानव-जनित आपदाएँ हैं, जबकि भूकम्प, चक्रवात व सुनामी प्राकृतिक आपदाएँ हैं।', 'Chemical leaks and rail accidents are man-made disasters; earthquakes, cyclones, and tsunamis are natural.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch14', 'जलने का प्राथमिक उपचार', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'आग से जलने (Burn) की स्थिति में प्राथमिक चिकित्सा के रूप में सबसे पहले क्या करना चाहिए?',
    'What is the correct immediate First Aid step for a burn injury?',
    $json$[{"key":"A","text_hi":"जले स्थान पर तुरंत सरसों का तेल और मक्खन लगाना","text_en":"Apply mustard oil and butter immediately"},{"key":"B","text_hi":"जले स्थान के फफोलों को सुई से फोड़ देना","text_en":"Pop any blisters with a needle"},{"key":"C","text_hi":"घाव पर टूथपेस्ट व सूखी मिट्टी लगा देना","text_en":"Coat the burn with toothpaste and dry soil"},{"key":"D","text_hi":"जले हुए अंग पर 10–15 मिनट तक साफ ठंडा पानी डालना और स्वच्छ कपड़े से ढककर डॉक्टर के पास ले जाना","text_en":"Pour clean cool running water for 10–15 minutes, cover cleanly, and seek medical care"}]$json$::jsonb, 'D',
    'ठंडा पानी त्वचा की जलन शांत कर ऊतक क्षति को रोकता है।', 'Cool running water stops further thermal tissue damage safely.',
    'जले स्थान पर 10–15 मिनट तक साफ ठंडा पानी डालना चाहिए; तेल, मक्खन या टूथपेस्ट कभी नहीं लगाना चाहिए।', 'Cool clean water reduces burn depth safely; oil, butter, or toothpaste traps heat and risks infection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch14', 'आपदा प्रबंधन अधिनियम (2005)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भारत की संसद ने राष्ट्रीय आपदा प्रबंधन प्राधिकरण (NDMA) के गठन हेतु "आपदा प्रबंधन अधिनियम" किस वर्ष पारित किया?',
    'In which year did India’s Parliament pass the "Disaster Management Act" establishing NDMA?',
    $json$[{"key":"A","text_hi":"2005","text_en":"2005"},{"key":"B","text_hi":"1984","text_en":"1984"},{"key":"C","text_hi":"1991","text_en":"1991"},{"key":"D","text_hi":"2019","text_en":"2019"}]$json$::jsonb, 'A',
    '26 दिसम्बर 2004 की हिन्द महासागर सुनामी के ठीक अगले वर्ष पारित ऐतिहासिक कानून।', 'Passed one year after the December 2004 Indian Ocean Tsunami.',
    'आपदा प्रबंधन अधिनियम वर्ष 2005 में पारित हुआ, जिसके तहत NDMA, SDMA और NDRF गठित हुए।', 'The Disaster Management Act was enacted in 2005.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch14', 'बिजली आग सुरक्षा नियम', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिजली के शॉर्ट-सर्किट से लगी आग बुझाने के लिए पानी का प्रयोग क्यों नहीं करना चाहिए?',
    'Why must water NEVER be used to extinguish an electrical short-circuit fire?',
    $json$[{"key":"A","text_hi":"पानी बहुत महँगा होता है","text_en":"Water is very expensive"},{"key":"B","text_hi":"सामान्य जल विद्युत का सुचालक है जिससे आग बुझाने वाले को जानलेवा बिजली का झटका (करंट) लग सकता है","text_en":"Ordinary water conducts electricity, risking fatal electrocution"},{"key":"C","text_hi":"पानी से बिजली के तार तुरंत बर्फ बन जाते हैं","text_en":"Water turns wires into ice"},{"key":"D","text_hi":"बिजली की आग अपने आप 1 सेकंड में बुझ जाती है","text_en":"Electrical fires always stop in 1 second"}]$json$::jsonb, 'B',
    'पानी में घुले लवण उसे विद्युत का सुचालक बना देते हैं; अतः रेत या CO2 का उपयोग करें।', 'Water conducts electric current; use dry sand or a CO2 extinguisher instead.',
    'पानी विद्युत का सुचालक होता है, जिससे करंट लगने का गंभीर खतरा रहता है; मेन स्विच बंद कर रेत या CO2 से आग बुझाएँ।', 'Ordinary water conducts electricity and risks electrocution; turn off mains and use dry sand or CO2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch14', 'उत्तरी बिहार भूकम्प ज़ोन V', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'नेपाल सीमा से सटे उत्तरी बिहार के जिले (मधुबनी, सीतामढ़ी, दरभंगा, सुपौल आदि) भारत के किस भूकम्पीय जोखिम ज़ोन के अंतर्गत आते हैं?',
    'North Bihar districts bordering Nepal (Madhubani, Sitamarhi, Darbhanga, Supaul) fall in which Indian Seismic Risk Zone?',
    $json$[{"key":"A","text_hi":"ज़ोन II (न्यूनतम जोखिम)","text_en":"Zone II (Low risk)"},{"key":"B","text_hi":"ज़ोन III (मध्यम जोखिम)","text_en":"Zone III (Moderate risk)"},{"key":"C","text_hi":"ज़ोन V (अत्यधिक उच्च जोखिम)","text_en":"Zone V (Very high damage risk)"},{"key":"D","text_hi":"ज़ोन I (शून्य जोखिम)","text_en":"Zone I (Zero risk)"}]$json$::jsonb, 'C',
    'हिमालयी प्लेट सीमा के निकट होने के कारण भारत का सर्वाधिक संवेदनशील भूकम्प क्षेत्र।', 'India’s highest seismic risk bracket due to proximity to the Himalayan fault belt.',
    'उत्तरी बिहार का बड़ा हिस्सा भारत के सर्वाधिक संवेदनशील भूकम्प ज़ोन V में आता है।', 'Large parts of North Bihar fall under India’s highest-risk Seismic Zone V.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch14', 'चेतावनी यातायात संकेत आकृति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'सड़क सुरक्षा के नियमों के अनुसार "आगे स्कूल है" या "तीव्र मोड़" जैसे चेतावनी संकेत (Cautionary Traffic Signs) किस ज्यामितीय आकृति में बने होते हैं?',
    'Under Indian road safety standards, Cautionary Traffic Signs like "School Ahead" or "Sharp Curve" are drawn in which geometric shape?',
    $json$[{"key":"A","text_hi":"अष्टभुज (Octagon)","text_en":"Octagon"},{"key":"B","text_hi":"वर्ग (Square)","text_en":"Square"},{"key":"C","text_hi":"आयत (Rectangle)","text_en":"Rectangle"},{"key":"D","text_hi":"त्रिभुज (Triangle — लाल बॉर्डर के साथ)","text_en":"Triangle (with red border)"}]$json$::jsonb, 'D',
    'अनिवार्य संकेत वृत्त में, सूचनात्मक आयत में और चेतावनी संकेत 3 भुजाओं वाली आकृति में होते हैं।', 'Mandatory signs are circular, informatory signs rectangular, and cautionary signs 3-sided.',
    'सड़क पर चेतावनी संकेत (जैसे आगे स्कूल है, रेलवे क्रॉसिंग) लाल बॉर्डर वाले त्रिभुज (Triangle) में बने होते हैं।', 'Cautionary traffic signs are enclosed within a red-bordered triangle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch14', 'Exam Pool: भूकम्प मापक पैमाना', 'EXAM_ONLY', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भूकम्प की तीव्रता (Magnitude) मापने के लिए किस पैमाने का उपयोग किया जाता है?',
    'Which scale is used to measure the magnitude of an earthquake?',
    $json$[{"key":"A","text_hi":"रिक्टर स्केल (Richter Scale)","text_en":"Richter Scale"},{"key":"B","text_hi":"थर्मामीटर","text_en":"Thermometer"},{"key":"C","text_hi":"बैरोमीटर","text_en":"Barometer"},{"key":"D","text_hi":"हाइग्रोमीटर","text_en":"Hygrometer"}]$json$::jsonb, 'A',
    'चार्ल्स रिक्टर द्वारा विकसित भूकम्पीय तीव्रता पैमाना।', 'Seismic magnitude scale developed by Charles Richter.',
    'भूकम्प की तीव्रता रिक्टर स्केल पर और तरंगों का अभिलेखन सिस्मोग्राफ से किया जाता है।', 'Earthquake magnitude is measured on the Richter Scale.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch14', 'Exam Pool: NDMA पदेन अध्यक्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'राष्ट्रीय आपदा प्रबंधन प्राधिकरण (NDMA) के पदेन अध्यक्ष कौन होते हैं?',
    'Who serves as the ex-officio Chairperson of the National Disaster Management Authority (NDMA)?',
    $json$[{"key":"A","text_hi":"भारत के राष्ट्रपति","text_en":"President of India"},{"key":"B","text_hi":"भारत के प्रधानमंत्री","text_en":"Prime Minister of India"},{"key":"C","text_hi":"केंद्रीय वित्त मंत्री","text_en":"Union Finance Minister"},{"key":"D","text_hi":"सर्वोच्च न्यायालय के मुख्य न्यायाधीश","text_en":"Chief Justice of India"}]$json$::jsonb, 'B',
    'केंद्र स्तर पर सरकार के प्रमुख (जैसे राज्य स्तर पर मुख्यमंत्री होते हैं)।', 'Head of the Union Government (parallel to Chief Minister at the State SDMA level).',
    'आपदा प्रबंधन अधिनियम 2005 के अनुसार NDMA के पदेन अध्यक्ष भारत के प्रधानमंत्री होते हैं।', 'Under the 2005 Act, the Prime Minister of India chairs the NDMA.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch14', 'Exam Pool: बिहार कुसहा कोसी बाढ़ (2008)', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'नेपाल स्थित कुसहा तटबंध टूटने से उत्तरी बिहार (सुपौल, मधेपुरा, सहरसा, अररिया) में कोसी नदी की भीषण महा-बाढ़ किस वर्ष आई थी?',
    'In which year did the Kusaha embankment breach in Nepal trigger catastrophic Kosi floods across North Bihar (Supaul, Madhepura, Saharsa)?',
    $json$[{"key":"A","text_hi":"1995","text_en":"1995"},{"key":"B","text_hi":"2001","text_en":"2001"},{"key":"C","text_hi":"2008 (अगस्त)","text_en":"2008 (August)"},{"key":"D","text_hi":"2022","text_en":"2022"}]$json$::jsonb, 'C',
    'अगस्त 2008 में कोसी ने अपना पुराना रास्ता पकड़कर 30 लाख से अधिक लोगों को प्रभावित किया था।', 'In August 2008, the Kosi shifted course displacing over 30 lakh people in North Bihar.',
    'अगस्त 2008 में कुसहा तटबंध टूटने से उत्तरी बिहार में कोसी की भयावह बाढ़ आई थी।', 'The catastrophic Kosi Kusaha breach flood struck North Bihar in August 2008.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch14', 'Exam Pool: अस्थिभंग (Fracture) प्राथमिक उपचार', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'किसी दुर्घटना में यदि किसी व्यक्ति के हाथ या पैर की हड्डी टूट (Fracture) जाए, तो प्राथमिक चिकित्सा में सबसे सुरक्षित कदम क्या है?',
    'If a victim suffers a suspected arm or leg fracture during a disaster, what is the safest First Aid action?',
    $json$[{"key":"A","text_hi":"टूटी हड्डी को खुद खींचकर सीधा करने की कोशिश करना","text_en":"Pull and try to reset the broken bone yourself"},{"key":"B","text_hi":"घायल को तुरंत दौड़कर चलने को कहना","text_en":"Ask the victim to walk briskly"},{"key":"C","text_hi":"टूटे हिस्से की जोर-जोर से गर्म तेल से मालिश करना","text_en":"Massage the fracture vigorously with hot oil"},{"key":"D","text_hi":"टूटे अंग को बिल्कुल न हिलाते हुए लकड़ी की खपच्ची (Splint) व साफ कपड़े की पट्टी से स्थिर कर अस्पताल पहुँचाना","text_en":"Immobilize the injured limb gently with a wooden splint and bandage without moving it and rush to hospital"}]$json$::jsonb, 'D',
    'अस्थिभंग को हिलाने या मालिश करने से अंदरूनी नसों को गंभीर क्षति पहुँच सकती है — उसे स्थिर (Immobilize) रखें।', 'Never pull or massage a fracture — immobilize it with a splint.',
    'अस्थिभंग में टूटे अंग को बिना हिलाए खपच्ची (Splint) व पट्टी से स्थिर कर तुरंत चिकित्सक के पास ले जाना चाहिए।', 'Immobilizing a fractured limb with a splint prevents nerve/vessel damage until hospital treatment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch14', 'लघु उत्तरीय: प्राकृतिक बनाम मानव-जनित आपदा (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'प्राकृतिक आपदा और मानव-जनित आपदा के बीच दो उदाहरणों सहित अंतर स्पष्ट करें।',
    'Distinguish between Natural Disasters and Man-Made Disasters with two examples each.',
    NULL, NULL,
    'उत्पत्ति का कारण (प्राकृतिक शक्तियाँ बनाम मानवीय लापरवाही) और बिहार/भारत के सटीक उदाहरण लिखें।', 'Contrast natural forces vs human negligence with authentic Indian/Bihar examples.',
    NULL, NULL,
    '1. **प्राकृतिक आपदा (Natural Disaster):** वे विनाशकारी घटनाएँ जो प्रकृति की भूगर्भीय या जलवायवीय शक्तियों से उत्पन्न होती हैं और जिन पर मानव का सीधा नियंत्रण नहीं होता। उदाहरण: **उत्तरी बिहार की कोसी बाढ़, सुखाड़ और 1934 का बिहार भूकम्प**।
2. **मानव-जनित आपदा (Man-Made Disaster):** वे आपदाएँ जो मानवीय लापरवाही, तकनीकी त्रुटि या औद्योगिक विफलता के कारण घटित होती हैं और जिन्हें सावधानी से रोका जा सकता है। उदाहरण: **1984 की भोपाल गैस त्रासदी (MIC), सड़क-रेल दुर्घटनाएँ और शॉर्ट-सर्किट से अग्निकांड**।', '1. **Natural Disaster:** Catastrophic events triggered by natural geophysical or climatic forces beyond direct human control. Examples: **North Bihar Kosi floods, drought, and the 1934 Bihar earthquake**.
2. **Man-Made Disaster:** Disasters caused by human negligence, industrial failure, or unsafe practices, largely preventable through discipline. Examples: **1984 Bhopal Gas Tragedy (MIC), road/rail crashes, and electrical fires**.',
    $json$[{"cue_hi":"1. प्राकृतिक: प्राकृतिक शक्तियाँ -> बाढ़, सुखाड़, भूकम्प, वज्रपात","cue_en":"1. Natural: Natural forces -> flood, drought, quake, lightning"},{"cue_hi":"2. मानव-जनित: मानवीय त्रुटि -> भोपाल MIC (1984), आग, सड़क-रेल दुर्घटना","cue_en":"2. Man-made: Human error -> Bhopal MIC (1984), fire, road/rail crash"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्राकृतिक आपदा की परिभाषा एवं दो सटीक उदाहरण","criterion_en":"Definition and two examples of Natural Disasters"},{"step_no":2,"marks":1,"criterion_hi":"मानव-जनित आपदा की परिभाषा एवं दो सटीक उदाहरण","criterion_en":"Definition and two examples of Man-Made Disasters"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000032-0014-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch14', 'दीर्घ उत्तरीय: बिहार की बाढ़-भूकम्प सुरक्षा व सामुदायिक प्राथमिक चिकित्सा (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'बिहार में बाढ़ और भूकम्प जैसी प्रमुख आपदाओं के समय क्षति को कम करने हेतु पूर्व तैयारी, बचाव उपाय एवं सामुदायिक प्राथमिक चिकित्सा (First Aid) की विस्तृत कार्ययोजना लिखें।',
    'Outline a comprehensive action plan covering preparedness, life-saving response, and Community First Aid to minimize damage during floods and earthquakes in Bihar.',
    NULL, NULL,
    'बिहार संदर्भ (कोसी बाढ़ व ज़ोन V भूकम्प), पूर्व तैयारी (आपात किट/तटबंध/भूकम्परोधी भवन), आपदा के दौरान बचाव (ऊँचा स्थान/झुको-ढको-पकड़ो), सामुदायिक प्राथमिक चिकित्सा (रक्तस्राव/जलन/अस्थिभंग/ORS) व NDMA/BSDMA लिखें।', 'Synthesize Bihar context (Kosi & Zone V), Before (kit/safe buildings), During (evacuation & Drop-Cover-Hold), Community First Aid, and NDMA/BSDMA.',
    NULL, NULL,
    'बिहार भौगोलिक दृष्टि से अत्यंत आपदा-संवेदनशील राज्य है — उत्तरी बिहार के **28 जिले कोसी-गंडक बाढ़** तथा **भूकम्प ज़ोन V** के दायरे में आते हैं। आपदा क्षति को न्यूनतम करने की त्रि-चरणीय कार्ययोजना निम्नलिखित है:

1. **आपदा से पूर्व तैयारी (Preparedness & Mitigation):**
   - तटबंधों का सुदृढ़ीकरण, **आयताकार भूकम्परोधी भवन निर्माण**, विद्यालयों में **सुरक्षित शनिवार** मॉक ड्रिल तथा प्रत्येक घर में **आपात किट** (टॉर्च, रेडियो, सूखा भोजन, फर्स्ट-एड, ORS व महत्वपूर्ण दस्तावेज) तैयार रखना।
2. **बाढ़ एवं भूकम्प के दौरान बचाव (Response):**
   - **बाढ़ में:** पूर्व चेतावनी मिलते ही ऊँचे सुरक्षित स्थान/राहत शिविर में जाएँ, बिजली के खंभों व जहरीले साँपों से बचें और केवल उबला या क्लोरीनयुक्त जल पिएँ।
   - **भूकम्प में:** कमरे के भीतर हों तो **"झुको, ढको और पकड़ो" (Drop-Cover-Hold)** अपनाएँ, लिफ्ट का उपयोग न करें और झटके रुकते ही खुले मैदान में निकलें।
3. **सामुदायिक प्राथमिक चिकित्सा (Community First Aid):**
   - **रक्तस्राव:** साफ कपड़े से सीधा दबाव डालें; **जलन:** 10–15 मिनट साफ ठंडा पानी डालें (तेल/टूथपेस्ट नहीं); **अस्थिभंग:** खपच्ची (Splint) से स्थिर करें; **डायरिया:** उबले पानी में **ORS घोल** पिलाएँ।
4. **संस्थागत समन्वय व हेल्पलाइन:** आपदा प्रबंधन अधिनियम **2005** के अंतर्गत **NDMA, BSDMA (बिहार), DDMA (जिलाधिकारी)** तथा **NDRF/SDRF** से समन्वय हेतु **112 (आपात), 101 (अग्निशमन), 108 (एम्बुलेंस)** का त्वरित उपयोग करें।', 'Bihar is highly disaster-prone, with **28 flood-prone districts** (Kosi/Gandak) and North Bihar lying inside **Seismic Zone V**. A three-stage community action plan sharply cuts casualties:

1. **Before Disaster (Preparedness & Mitigation):**
   - Strengthen embankments, build **rectangular earthquake-resistant houses**, conduct weekly **Surakshit Shaniwar** school mock drills, and maintain a family **Emergency Kit** (torch, battery radio, dry rations, First-Aid, ORS, waterproofed documents).
2. **During Floods & Earthquakes (Response):**
   - **Floods:** Move early to high ground/shelters, avoid power poles and snakes, and drink only boiled or chlorinated water.
   - **Earthquakes:** Practice **Drop, Cover, and Hold** beneath sturdy furniture, never use lifts, and walk calmly to an open ground once shaking ends.
3. **Community First Aid:**
   - **Bleeding:** Apply firm direct pressure with clean cloth; **Burns:** Cool under clean water for 10–15 mins (never oil/toothpaste); **Fractures:** Immobilize with a wooden splint; **Dehydration:** Administer **ORS** in boiled water.
4. **Institutional Coordination:** Coordinate swiftly with **NDMA, BSDMA Bihar, DDMA (DM)**, and **NDRF/SDRF** using helplines **112 (Emergency), 101 (Fire), and 108 (Ambulance)**.',
    $json$[{"cue_hi":"1. बिहार संदर्भ: कोसी बाढ़ (28 जिले) + उत्तरी बिहार भूकम्प ज़ोन V","cue_en":"1. Bihar context: Kosi floods (28 dist.) + Zone V quakes"},{"cue_hi":"2. पूर्व तैयारी: आपात किट, सुरक्षित शनिवार, आयताकार भवन व तटबंध","cue_en":"2. Before: Emergency kit, Safe Saturday, safe buildings"},{"cue_hi":"3. आपदा दौरान: ऊँचा स्थान/उबला पानी (बाढ़) व झुको-ढको-पकड़ो (भूकम्प)","cue_en":"3. During: High ground/boiled water & Drop-Cover-Hold"},{"cue_hi":"4. प्राथमिक चिकित्सा (रक्तस्राव, जलन, खपच्ची, ORS) व 112/101/108","cue_en":"4. First Aid (bleeding, burns, splint, ORS) & 112/101/108"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बिहार की आपदा संवेदनशीलता (कोसी बाढ़ व ज़ोन V भूकम्प) का परिचय","criterion_en":"Introduces Bihar’s Kosi flood and Seismic Zone V risk"},{"step_no":2,"marks":1.5,"criterion_hi":"पूर्व तैयारी (आपात किट, सुरक्षित शनिवार, भूकम्परोधी भवन) व बचाव नियम","criterion_en":"Covers preparedness and response rules (Drop-Cover-Hold & flood safety)"},{"step_no":3,"marks":1.5,"criterion_hi":"सामुदायिक प्राथमिक चिकित्सा के 4 सटीक नियम (रक्तस्राव, जलन, अस्थिभंग, ORS)","criterion_en":"Details 4 accurate Community First Aid procedures"},{"step_no":4,"marks":1,"criterion_hi":"NDMA/BSDMA/NDRF व आपातकालीन हेल्पलाइन (112/101/108) सहित निष्कर्ष","criterion_en":"Concludes with NDMA/BSDMA coordination and helplines"}]$json$::jsonb,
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
