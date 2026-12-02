-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Social Science — Part 2 (Civics, Economics, Disaster Management & Grand PYQ Master)
-- Subject ID: bseb-10-sst (BSEB Code 111)
-- Covers: Ch 4 (Power Sharing & Bihar Panchayati Raj — UPGRADE), Ch 5 (Economy & Bihar Development — UPGRADE),
--         Ch 10 (Political Parties, Struggles, Outcomes & Challenges), Ch 11 (National Income, Money-Credit & Finance),
--         Ch 12 (Employment-Services, Globalization & Consumer Protection), Ch 13 (Natural Disasters & Bihar Management),
--         Ch 14 (BSEB SST Grand Revision, Chronology & PYQ Master)
-- Total: 7 Chapters (6 Visual Sections each = 42 sections), 7 Teacher Lesson Plans, 112 Questions (91 PRACTICE + 21 EXAM_ONLY)
-- Deterministic UUID Namespace: 10000015-0004..0014-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (Upgrades Ch 4-5 + Adds Ch 10-14)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-sst-ch4', 'bseb-10-sst', 4, 'Power Sharing, Federalism & Bihar Panchayati Raj', 'सत्ता में साझेदारी और बिहार में पंचायती राज', 'Power sharing in democracy (Belgium vs Sri Lanka), horizontal and vertical distribution of power, Indian federalism (Union, State, Concurrent Lists), 73rd/74th Constitutional Amendments, Bihar Panchayati Raj Act 2006 (50% women reservation, Gram Panchayat, Mukhiya, Gram Kachahari, Sarpanch) and Urban Local Bodies (Patna Municipal Corporation).', 'लोकतंत्र में सत्ता की साझेदारी (बेल्जियम व श्रीलंका उदाहरण), क्षैतिज व ऊर्ध्वाधर वितरण, भारतीय संघवाद (संघ, राज्य, समवर्ती सूची), 73वाँ व 74वाँ संविधान संशोधन, बिहार पंचायती राज अधिनियम 2006 (50% महिला आरक्षण, ग्राम पंचायत, मुखिया, ग्राम कचहरी, सरपंच) तथा नगरीय स्वशासन (पटना नगर निगम)।', 9, 22, true),
  ('bseb-10-sst-ch5', 'bseb-10-sst', 5, 'Economy & History of Bihar’s Development', 'अर्थव्यवस्था और बिहार के विकास का इतिहास', 'Structure of economy (Primary/Agriculture, Secondary/Industrial, Tertiary/Service sectors), Capitalist, Socialist & Mixed Economy (India), Economic Planning (Planning Commission 1950 -> NITI Aayog 2015, NDC 1952), HDI, Sustainable & Inclusive Development, and Causes & Remedies of Bihar’s Economic Backwardness.', 'अर्थव्यवस्था की संरचना (प्राथमिक, द्वितीयक, तृतीयक क्षेत्र), पूँजीवादी-समाजवादी-मिश्रित अर्थव्यवस्था (भारत), आर्थिक नियोजन (योजना आयोग 1950 व नीति आयोग 2015, राष्ट्रीय विकास परिषद् 1952), मानव विकास सूचकांक (HDI), सतत व समावेशी विकास तथा बिहार के पिछड़ेपन के कारण एवं दूर करने के उपाय।', 7, 20, true),
  ('bseb-10-sst-ch10', 'bseb-10-sst', 10, 'Political Parties, Popular Struggles, Outcomes & Challenges of Democracy', 'लोकतंत्र में प्रतिस्पर्धा, जनसंघर्ष, उपलब्धियाँ एवं चुनौतियाँ', 'Popular movements (1974 Bihar Student Movement & JP Sampoorna Kranti, Chipko 1973, Anti-Arrack 1992, RTI Act 2005, Bolivia Water War 2000, Nepal 2006), National & Regional Political Parties, Election Commission & Anti-Defection Law 1985, Outcomes of Democracy, and Core Challenges (casteism, dynastic politics, corruption) with reforms.', 'प्रमुख जनसंघर्ष (1974 बिहार छात्र आंदोलन व जेपी सम्पूर्ण क्रांति, चिपको आंदोलन 1973, ताड़ी विरोधी आंदोलन 1992, सूचना का अधिकार 2005, बोलीविया जल युद्ध 2000, नेपाल 2006), राष्ट्रीय व क्षेत्रीय राजनीतिक दल, चुनाव आयोग व दल-बदल कानून 1985, लोकतंत्र की उपलब्धियाँ तथा चुनौतियाँ एवं सुधार।', 8, 22, true),
  ('bseb-10-sst-ch11', 'bseb-10-sst', 11, 'National Income, Money-Savings-Credit & Financial Institutions', 'राज्य एवं राष्ट्र की आय, मुद्रा-बचत-साख एवं वित्तीय संस्थाएँ', 'National & State Income (GDP, GNP, NNP, Per Capita Income, Dadabhai Naoroji 1868, CSO 1954, Bihar highest Patna / lowest Sheohar), Barter problems vs Functions & Forms of Money, Savings & Credit, and Financial Institutions (RBI 1935, Commercial Banks 1969, RRB 1975, NABARD 1982, Cooperative Banks & SHG / JEEViKA in Bihar).', 'राज्य एवं राष्ट्र की आय (GDP, GNP, NNP, प्रति व्यक्ति आय, दादाभाई नौरोजी 1868, CSO 1954, बिहार में सर्वाधिक पटना व न्यूनतम शिवहर), वस्तु-विनिमय बनाम मुद्रा के कार्य व रूप, बचत व साख तथा वित्तीय संस्थाएँ (RBI 1935, व्यावसायिक बैंक 1969, RRB 1975, नाबार्ड 1982, सहकारिता व बिहार में स्वयं सहायता समूह / जीविका)।', 6, 22, true),
  ('bseb-10-sst-ch12', 'bseb-10-sst', 12, 'Employment & Services, Globalization & Consumer Protection', 'रोजगार-सेवाएँ, वैश्वीकरण एवं उपभोक्ता जागरण व संरक्षण', 'Employment & Service Sector (Government vs Non-Government services, 5 pillars of Human Capital, MGNREGA 100 days, Outsourcing), 1991 Economic Reforms (LPG — Liberalization, Privatization, Globalization), MNCs & WTO (1995 Geneva), Consumer Protection Act (COPRA 1986 / 2019), 6 Consumer Rights, ISI/Agmark/Hallmark logos, and 3-tier Consumer Forums.', 'रोजगार एवं सेवा क्षेत्र (सरकारी व गैर-सरकारी सेवाएँ, मानव पूँजी के 5 घटक, मनरेगा 100 दिन, बाह्य स्रोतीकरण / आउटसोर्सिंग), 1991 की नई आर्थिक नीति (उदारीकरण, निजीकरण, वैश्वीकरण), बहुराष्ट्रीय कंपनियाँ व WTO (1995 जिनेवा), उपभोक्ता संरक्षण अधिनियम (1986 व 2019), 6 उपभोक्ता अधिकार, ISI/एगमार्क/हॉलमार्क एवं त्रि-स्तरीय उपभोक्ता न्यायिक तंत्र।', 6, 22, true),
  ('bseb-10-sst-ch13', 'bseb-10-sst', 13, 'Natural Disasters & Bihar Disaster Management', 'प्राकृतिक आपदाएँ एवं बिहार में आपदा प्रबंधन', 'Natural vs Man-made disasters, Floods in North Bihar (Kosi — Sorrow of Bihar, 2008 Kusaha breach) & Drought in South Bihar, Earthquakes (Focus, Epicenter, Seismograph, Richter Scale, Seismic Zones II–V, Bihar 1934 quake, earthquake-resistant buildings), Tsunami (26 Dec 2004), Life-Saving Emergency Management (Infrared Camera) & Alternative Communication (HAM Radio, Satellite Phone).', 'प्राकृतिक बनाम मानवजनित आपदाएँ, उत्तरी बिहार की बाढ़ (कोसी — बिहार का शोक, 2008 कुसहा बाढ़) व दक्षिणी बिहार का सुखाड़, भूकम्प (अधिकेंद्र, सिस्मोग्राफ, रिक्टर स्केल, ज़ोन II–V, 1934 बिहार भूकम्प, भूकम्परोधी भवन), सुनामी (26 दिसम्बर 2004), जीवन रक्षक आकस्मिक प्रबंधन (इन्फ्रारेड कैमरा) एवं वैकल्पिक संचार साधन (हैम रेडियो व उपग्रह संचार)।', 6, 20, true),
  ('bseb-10-sst-ch14', 'bseb-10-sst', 14, 'BSEB Social Science Grand Revision, Master Chronology & PYQ Blueprint', 'बिहार बोर्ड सामाजिक विज्ञान — महा-रिवीजन, प्रमुख तिथियाँ एवं PYQ मास्टर', 'Complete BSEB Class 10 Social Science (Code 111) 80-mark theory + 20-mark internal blueprint covering all 5 SCERT books (History 20, Geography 20, Civics 17, Economics 17, Disaster Management 6), master chronology (1815–2015), all-book leaders/institutions chart, 2h 45m exam-hall time strategy, and top repeated BSEB 2018–2025 PYQs.', 'बिहार बोर्ड कक्षा 10 सामाजिक विज्ञान (कोड 111) का संपूर्ण 80-अंक लिखित + 20-अंक आंतरिक मूल्यांकन ब्लूप्रिंट — पाँचों SCERT पुस्तकों (इतिहास 20, भूगोल 20, राजनीति 17, अर्थशास्त्र 17, आपदा प्रबंधन 6) का महा-रिवीजन, 1815–2015 स्वर्ण तिथियाँ, प्रमुख व्यक्तित्व व संस्थाएँ, 2 घंटे 45 मिनट समय-प्रबंधन रणनीति तथा 2018–2025 महा-दोहराए गए PYQ।', 10, 25, true)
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
-- CHAPTER 4: BSEB-10-SST-CH4 — Power Sharing, Federalism & Bihar Panchayati Raj
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: सत्ता में साझेदारी एवं बिहार में पंचायती राज",
  "title_en": "30-Second Mindmap: Power Sharing & Bihar Panchayati Raj",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst4-root",
    "label_hi": "सत्ता में साझेदारी व पंचायती राज",
    "label_en": "Power Sharing & Panchayati Raj",
    "subtitle_hi": "लोकतांत्रिक राजनीति-2 · पाठ 1–2 · बिहार बोर्ड 9 अंक",
    "subtitle_en": "Democratic Politics-2 · Ch 1–2 · BSEB 9 Marks"
  },
  "branches": [
    {
      "id": "sst4-b1",
      "label_hi": "1. सत्ता की साझेदारी के रूप",
      "label_en": "1. Forms of Power Sharing",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst4-b1a",
          "label_hi": "क्षैतिज वितरण: विधायिका, कार्यपालिका, न्यायपालिका (नियंत्रण व संतुलन)",
          "label_en": "Horizontal: Legislature, Executive, Judiciary (Checks & Balances)"
        },
        {
          "id": "sst4-b1b",
          "label_hi": "बेल्जियम (सफल साझेदारी) बनाम श्रीलंका (सिंहली बहुसंख्यकवाद -> गृहयुद्ध)",
          "label_en": "Belgium (accommodation) vs Sri Lanka (majoritarianism -> civil war)"
        }
      ]
    },
    {
      "id": "sst4-b2",
      "label_hi": "2. भारतीय संघीय व्यवस्था",
      "label_en": "2. Indian Federalism",
      "color": "#059669",
      "children": [
        {
          "id": "sst4-b2a",
          "label_hi": "तीन सूचियाँ: संघ सूची (रक्षा, रेलवे), राज्य सूची (पुलिस, कृषि), समवर्ती सूची (शिक्षा, वन)",
          "label_en": "Three Lists: Union, State & Concurrent Lists in 7th Schedule"
        },
        {
          "id": "sst4-b2b",
          "label_hi": "अवशिष्ट शक्तियाँ केंद्र के पास; 22 अनुसूचित भाषाएँ; स्वतंत्र न्यायपालिका",
          "label_en": "Residuary powers with Centre; 22 Scheduled Languages; independent judiciary"
        }
      ]
    },
    {
      "id": "sst4-b3",
      "label_hi": "3. बिहार में त्रि-स्तरीय पंचायती राज",
      "label_en": "3. Three-Tier Panchayati Raj in Bihar",
      "color": "#D97706",
      "children": [
        {
          "id": "sst4-b3a",
          "label_hi": "73वाँ संशोधन (1992-93) व बिहार अधिनियम 2006 — महिलाओं को 50% आरक्षण (देश में प्रथम)",
          "label_en": "73rd Amendment & Bihar Act 2006 — 50% women reservation (first in India)"
        },
        {
          "id": "sst4-b3b",
          "label_hi": "ग्राम पंचायत (मुखिया), पंचायत समिति (प्रमुख), जिला परिषद् (अध्यक्ष) + ग्राम कचहरी (सरपंच)",
          "label_en": "Gram Panchayat (Mukhiya), Panchayat Samiti (Pramukh), Zila Parishad + Gram Kachahari"
        }
      ]
    },
    {
      "id": "sst4-b4",
      "label_hi": "4. नगरीय स्वशासन (74वाँ संशोधन)",
      "label_en": "4. Urban Local Government (74th Amendment)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst4-b4a",
          "label_hi": "तीन स्तर: नगर पंचायत, नगर परिषद्, नगर निगम (पटना नगर निगम: 1952)",
          "label_en": "Three tiers: Nagar Panchayat, Nagar Parishad, Nagar Nigam (Patna 1952)"
        },
        {
          "id": "sst4-b4b",
          "label_hi": "नगर निगम प्रमुख = महापौर (मेयर); प्रशासनिक अधिकारी = नगर आयुक्त",
          "label_en": "Municipal head = Mayor (Mahapaur); executive officer = Municipal Commissioner"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst4-sec1",
    "order": 1,
    "heading_hi": "1. लोकतंत्र में सत्ता की साझेदारी: क्यों आवश्यक है और इसके रूप",
    "heading_en": "1. Power Sharing in Democracy: Why It Matters & Its Forms",
    "analogy_hi": "बिहार के किसी संयुक्त परिवार या विद्यालय उत्सव की कल्पना करें। यदि सारा निर्णय अकेले एक ही व्यक्ति थोपे और बाकी सबकी बात अनसुनी करे, तो घर में तनाव व झगड़ा बढ़ेगा। इसके विपरीत, यदि बजट, भोजन, सजावट और मंच की जिम्मेदारी अलग-अलग सदस्यों में बाँट दी जाए तो सबको अपनापन महसूस होता है। लोकतंत्र में यही सिद्धांत **सत्ता की साझेदारी (Power Sharing)** कहलाता है।",
    "analogy_en": "Imagine organizing a Bihar school festival: if one person dictates everything, resentment grows; if duties are shared fairly across teams, harmony and efficiency rise. In democracy, this shared governance is **Power Sharing**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बेल्जियम बनाम श्रीलंका तथा सत्ता की साझेदारी के चार प्रमुख रूप",
      "title_en": "Belgium vs Sri Lanka & Four Forms of Power Sharing",
      "caption_hi": "बोर्ड परीक्षा में बार-बार पूछा जाने वाला तुलनात्मक मानचित्र",
      "caption_en": "High-frequency BSEB comparison chart",
      "headers_hi": [
        "आधार / मॉडल",
        "मुख्य विशेषता",
        "परिणाम / लोकतांत्रिक सीख"
      ],
      "headers_en": [
        "Basis / Model",
        "Core Feature",
        "Outcome / Democratic Lesson"
      ],
      "rows": [
        {
          "cells_hi": [
            "बेल्जियम मॉडल (1970–1993)",
            "डच (59%), फ्रेंच (40%) व जर्मन (1%) भाषियों को समान प्रतिनिधित्व; सामुदायिक सरकार",
            "गृहयुद्ध टला; ब्रुसेल्स यूरोपीय संघ का मुख्यालय बना"
          ],
          "cells_en": [
            "Belgium Model (1970–1993)",
            "Equal ministers for Dutch (59%) & French (40%); Community Government",
            "Prevented civil strife; Brussels became EU headquarters"
          ]
        },
        {
          "cells_hi": [
            "श्रीलंका (1956 कानून)",
            "सिंहली (74%) भाषा को एकमात्र राजभाषा बनाया; तमिल (18%) अल्पसंख्यकों की उपेक्षा",
            "लम्बा गृहयुद्ध व सामाजिक तनाव — बहुसंख्यकवाद का दुष्परिणाम"
          ],
          "cells_en": [
            "Sri Lanka (1956 Act)",
            "Sinhala (74%) declared sole official language; Tamils (18%) marginalized",
            "Prolonged civil war — danger of majoritarianism"
          ]
        },
        {
          "cells_hi": [
            "क्षैतिज वितरण (Horizontal)",
            "विधायिका, कार्यपालिका और न्यायपालिका के बीच समान स्तर पर शक्ति विभाजन",
            "नियंत्रण और संतुलन (Checks and Balances) की व्यवस्था"
          ],
          "cells_en": [
            "Horizontal Sharing",
            "Power shared among Legislature, Executive, and Judiciary at same level",
            "Creates a system of Checks and Balances"
          ]
        },
        {
          "cells_hi": [
            "ऊर्ध्वाधर वितरण (Vertical)",
            "केंद्र सरकार -> राज्य सरकार -> स्थानीय स्वशासन (पंचायत/नगर निगम)",
            "संघीय शासन और जमीनी लोकतंत्र (सत्ता का विकेंद्रीकरण)"
          ],
          "cells_en": [
            "Vertical Sharing",
            "Central Govt -> State Govt -> Local Self-Government (Panchayat/Municipality)",
            "Federalism and grassroots democratic decentralization"
          ]
        }
      ]
    },
    "concept_md_hi": "### सत्ता की साझेदारी क्यों जरूरी है?\n1. **युक्तिपरक तर्क (Prudential Reason):** विभिन्न सामाजिक, भाषायी और धार्मिक समूहों के बीच टकराव की आशंका कम होती है और राजनीतिक स्थिरता आती है।\n2. **नैतिक तर्क (Moral Reason):** सत्ता की साझेदारी **लोकतंत्र की आत्मा** है। एक वैध सरकार वही है जहाँ सभी नागरिक शासन में भागीदारी के माध्यम से जुड़े हों।\n\n### सामाजिक विविधता और बिहार का संदर्भ\n- भारत में भाषा, धर्म, जाति और क्षेत्र की विविधता है। संविधान के **अनुच्छेद 15** के अनुसार धर्म, मूलवंश, जाति, लिंग या जन्मस्थान के आधार पर भेदभाव वर्जित है।\n- **लैंगिक विभाजन (Gender Division):** यह जैविक न होकर सामाजिक रूढ़ियों पर आधारित है। भारत की लोकसभा व विधानसभाओं में महिला भागीदारी बढ़ाने हेतु **नारी शक्ति वंदन अधिनियम (2023)** तथा बिहार के पंचायतों में **50% महिला आरक्षण (2006)** मील का पत्थर हैं।",
    "concept_md_en": "### Why Is Power Sharing Desirable?\n1. **Prudential Reason:** Reduces the possibility of conflict between social groups and ensures political stability.\n2. **Moral Reason:** Power sharing is the **very spirit of democracy**; people have a right to be consulted on how they are governed.\n\n### Social Diversity & Constitutional Safeguards\n- **Article 15** prohibits discrimination based on religion, race, caste, sex, or place of birth.\n- **Gender Division** is rooted in social expectations rather than biology. Bihar pioneered **50% reservation for women** in Panchayati Raj institutions in **2006** to strengthen democratic inclusion.",
    "exam_tip_hi": "बिहार बोर्ड का फेवरेट MCQ: **\"भारत में कहाँ औरतों के लिए आरक्षण की व्यवस्था है?\"** — सही उत्तर: **पंचायती राज संस्थाएँ** (बिहार में 50% आरक्षण, 2006 अधिनियम से)!",
    "exam_tip_en": "Classic BSEB MCQ: Where is reservation for women constitutionally established at the grassroots? **Panchayati Raj Institutions** (50% in Bihar since 2006)!",
    "glossary_terms": [
      {
        "term_hi": "सत्ता की साझेदारी",
        "term_en": "Power Sharing",
        "pronunciation_hi": "स-त्ता की सा-झे-दा-री",
        "definition_hi": "शासन की शक्तियों को विभिन्न अंगों, स्तरों व सामाजिक समूहों के बीच बाँटना।",
        "definition_en": "Distributing governing authority across organs, tiers, and social groups."
      },
      {
        "term_hi": "बहुसंख्यकवाद",
        "term_en": "Majoritarianism",
        "pronunciation_hi": "ब-हु-सं-ख्य-क-वा-द",
        "definition_hi": "यह मान्यता कि बहुसंख्यक समुदाय अल्पसंख्यकों की इच्छाओं की अवहेलना कर मनचाहे ढंग से शासन कर सकता है।",
        "definition_en": "Belief that the majority community can rule disregarding minority needs."
      },
      {
        "term_hi": "धर्मनिरपेक्ष राज्य",
        "term_en": "Secular State",
        "pronunciation_hi": "ध-र्म-नि-र-पे-क्ष रा-ज्य",
        "definition_hi": "ऐसा राज्य जिसका अपना कोई राजकीय धर्म नहीं होता और जो सभी धर्मों का समान सम्मान करता है।",
        "definition_en": "A state with no official religion that grants equal freedom to all faiths."
      }
    ],
    "quick_check": {
      "q_hi": "विधायिका, कार्यपालिका और न्यायपालिका के बीच सत्ता का बँटवारा क्या कहलाता है?",
      "q_en": "What is power distribution among Legislature, Executive, and Judiciary called?",
      "answer_hi": "**क्षैतिज वितरण (Horizontal Distribution)** — इससे नियंत्रण और संतुलन (Checks & Balances) बनता है।",
      "answer_en": "**Horizontal Distribution** of power (Checks and Balances)."
    }
  },
  {
    "id": "sst4-sec2",
    "order": 2,
    "heading_hi": "2. संघवाद एवं भारत में संघीय व्यवस्था (तीन सूचियाँ)",
    "heading_en": "2. Federalism & India’s Three-List Constitutional Structure",
    "analogy_hi": "जैसे भारतीय रेलवे पूरे देश को जोड़ती है (केंद्र का काम), जबकि आपके गाँव की सड़क और बिहार पुलिस राज्य की जिम्मेदारी है (राज्य का काम), और स्कूल की पढ़ाई पर केंद्र व बिहार सरकार दोनों मिलकर योजना बनाते हैं (समवर्ती काम) — ठीक इसी स्पष्ट कार्य-विभाजन को **संघीय व्यवस्था (Federalism)** कहते हैं।",
    "analogy_en": "Just as Indian Railways serves the whole nation (Union List), Bihar Police maintains state law and order (State List), and school education involves both Centre and State (Concurrent List) — this constitutional division of powers defines **Federalism**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय संविधान की 7वीं अनुसूची: शक्तियों का त्रि-स्तरीय विभाजन",
      "title_en": "7th Schedule of Indian Constitution: Three-List Division of Powers",
      "caption_hi": "संघ सूची (केंद्र), राज्य सूची (राज्य), समवर्ती सूची (दोनों) तथा अवशिष्ट शक्तियाँ (केंद्र)",
      "caption_en": "Union List (Centre), State List (States), Concurrent List (Both) & Residuary Powers (Centre)",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 185,
          "y": 12,
          "width": 270,
          "height": 42,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 38,
          "text_hi": "भारतीय संविधान (7वीं अनुसूची)",
          "text_en": "Indian Constitution (7th Schedule)",
          "fill": "#FFFFFF",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 230,
          "y1": 54,
          "x2": 110,
          "y2": 88,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 54,
          "x2": 320,
          "y2": 88,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 54,
          "x2": 530,
          "y2": 88,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 92,
          "width": 184,
          "height": 112,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 110,
          "y": 116,
          "text_hi": "संघ सूची (Union)",
          "text_en": "Union List",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 110,
          "y": 138,
          "text_hi": "कानून: केवल केंद्र सरकार",
          "text_en": "Law: Central Govt only",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 110,
          "y": 160,
          "text_hi": "रक्षा, विदेश नीति, रेलवे,",
          "text_en": "Defence, Foreign Affairs,",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 110,
          "y": 178,
          "text_hi": "बैंकिंग, मुद्रा, संचार",
          "text_en": "Railways, Banking, Currency",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 228,
          "y": 92,
          "width": 184,
          "height": 112,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 116,
          "text_hi": "राज्य सूची (State)",
          "text_en": "State List",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 138,
          "text_hi": "कानून: राज्य सरकार",
          "text_en": "Law: State Govt",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 160,
          "text_hi": "पुलिस, कृषि, सिंचाई,",
          "text_en": "Police, Agriculture,",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 178,
          "text_hi": "स्थानीय शासन, व्यापार",
          "text_en": "Irrigation, Local Govt",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 438,
          "y": 92,
          "width": 184,
          "height": 112,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 530,
          "y": 116,
          "text_hi": "समवर्ती सूची (Concurrent)",
          "text_en": "Concurrent List",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 530,
          "y": 138,
          "text_hi": "कानून: केंद्र + राज्य दोनों",
          "text_en": "Law: Centre + States",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 530,
          "y": 160,
          "text_hi": "शिक्षा, वन, विवाह, मजदूर",
          "text_en": "Education, Forests,",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 530,
          "y": 178,
          "text_hi": "(टकराव में केंद्र मान्य)",
          "text_en": "(Centre prevails on clash)",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 110,
          "y": 220,
          "width": 420,
          "height": 36,
          "rx": 6,
          "fill": "#F5F3FF",
          "stroke": "#7C3AED",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 243,
          "text_hi": "अवशिष्ट विषय (कंप्यूटर/साइबर कानून आदि) -> केंद्र सरकार के अधिकार में",
          "text_en": "Residuary Subjects (IT/Cyber Laws etc.) -> Central Government",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### संघीय शासन की प्रमुख विशेषताएँ (बोर्ड 4-अंकीय प्रश्न)\n1. **दो या अधिक स्तर की सरकारें:** केंद्र (संघ), राज्य तथा 1992 से तीसरा स्तर (पंचायत/नगरपालिका)।\n2. **लिखित और सर्वोच्च संविधान:** संविधान में प्रत्येक स्तर के अधिकार स्पष्ट रूप से दर्ज हैं।\n3. **स्वतंत्र न्यायपालिका:** केंद्र व राज्यों के विवादों का निपटारा सर्वोच्च न्यायालय (Supreme Court) करता है।\n4. **वित्तीय स्वायत्तता:** दोनों स्तरों के लिए राजस्व (कर) के अलग स्रोत निर्धारित हैं।\n\n### संघ बनने के दो तरीके\n- **साथ आकर संघ (Coming Together):** अमेरिका, स्विट्जरलैंड, ऑस्ट्रेलिया — स्वतंत्र राज्य आपस में मिलकर बड़ा संघ बनाते हैं।\n- **साथ लेकर संघ (Holding Together):** भारत, बेल्जियम, स्पेन — एक बड़ा देश आंतरिक विविधता को सम्मान देने हेतु राज्यों में शक्ति बाँटता है। इसमें केंद्र अपेक्षाकृत अधिक शक्तिशाली होता है।",
    "concept_md_en": "### Core Features of Federalism\n1. **Two or more tiers of government** governing the same citizens with distinct jurisdictions.\n2. **Constitutional guarantee** of powers — neither tier can unilaterally alter fundamental clauses.\n3. **Independent Judiciary** (Supreme Court) acts as umpire in Centre–State disputes.\n4. **Specified revenue sources** for each tier ensuring financial autonomy.\n\n### Two Routes to Federation\n- **Coming Together:** USA, Switzerland, Australia (constituent states hold equal power).\n- **Holding Together:** India, Belgium, Spain (large diverse nation divides power between Centre and States; Centre tends to be stronger).",
    "exam_tip_hi": "याद रखें: **शिक्षा (Education)** पहले राज्य सूची में थी, पर 42वें संशोधन (1976) के बाद इसे **समवर्ती सूची (Concurrent List)** में रखा गया है — बोर्ड OMR में हर दूसरे साल पूछा जाता है!",
    "exam_tip_en": "High-yield OMR fact: **Education** and **Forests** belong to the **Concurrent List** (both Centre and State can legislate).",
    "glossary_terms": [
      {
        "term_hi": "संघवाद",
        "term_en": "Federalism",
        "pronunciation_hi": "सं-घ-वा-द",
        "definition_hi": "शासन प्रणाली जिसमें शक्ति केंद्रीय प्राधिकार और उसकी विभिन्न आनुषंगिक इकाइयों (राज्यों) में बँटी होती है।",
        "definition_en": "System dividing constitutional power between a central authority and constituent states."
      },
      {
        "term_hi": "समवर्ती सूची",
        "term_en": "Concurrent List",
        "pronunciation_hi": "स-म-व-र्ती सू-ची",
        "definition_hi": "संविधान की वह सूची जिस पर केंद्र और राज्य दोनों कानून बना सकते हैं (जैसे शिक्षा, वन, विवाह)।",
        "definition_en": "List of subjects of common interest where both Centre and State governments can make laws."
      },
      {
        "term_hi": "अवशिष्ट शक्तियाँ",
        "term_en": "Residuary Powers",
        "pronunciation_hi": "अ-व-शि-ष्ट श-क्ति-याँ",
        "definition_hi": "वे विषय जो तीनों सूचियों में शामिल नहीं हैं (जैसे सॉफ्टवेयर/साइबर विषय); इन पर कानून केंद्र बनाता है।",
        "definition_en": "Subjects not listed in any of the three lists; legislated exclusively by the Union Government."
      }
    ],
    "quick_check": {
      "q_hi": "समवर्ती सूची के किसी विषय पर केंद्र और राज्य के कानून में टकराव हो तो किसका कानून मान्य होता है?",
      "q_en": "If Central and State laws conflict on a Concurrent List subject, whose law prevails?",
      "answer_hi": "**केंद्र सरकार (संसद)** का कानून मान्य होता है।",
      "answer_en": "The law made by the **Central Government (Parliament)** prevails."
    }
  },
  {
    "id": "sst4-sec3",
    "order": 3,
    "heading_hi": "3. बिहार में त्रि-स्तरीय पंचायती राज व्यवस्था और ग्राम कचहरी",
    "heading_en": "3. Three-Tier Panchayati Raj & Gram Kachahari in Bihar",
    "analogy_hi": "पटना सचिवालय में बैठे अधिकारी को यह तुरंत पता नहीं चल सकता कि आपके टोले का कौन-सा चापाकल खराब है या किस नाली में जलजमाव है। जब गाँव के लोग स्वयं **ग्राम सभा** में बैठकर अपने **मुखिया** और **वार्ड सदस्य** चुनते हैं तथा गाँव का बजट तय करते हैं, तो इसी को **लोकतांत्रिक विकेंद्रीकरण** कहते हैं।",
    "analogy_en": "An officer sitting in Patna Secretariat cannot instantly know which village handpump is broken. When villagers meet in the **Gram Sabha**, elect their **Mukhiya**, and prioritize local works, democracy reaches the doorstep — this is **Decentralization**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बिहार पंचायती राज अधिनियम 2006: त्रि-स्तरीय ग्रामीण स्वशासन",
      "title_en": "Bihar Panchayati Raj Act 2006: Three-Tier Rural Self-Government",
      "caption_hi": "73वाँ संविधान संशोधन (1992-93) · कार्यकाल: 5 वर्ष · महिला आरक्षण: 50% (बिहार प्रथम राज्य)",
      "caption_en": "73rd Amendment (1992-93) · Term: 5 Years · Women Reservation: 50% (Bihar pioneered)",
      "direction": "TB",
      "steps": [
        {
          "id": "tier1",
          "label_hi": "स्तर 1: ग्राम पंचायत (लगभग 7,000 आबादी पर)",
          "label_en": "Tier 1: Gram Panchayat (~7,000 population)",
          "detail_hi": "प्रमुख: मुखिया | विधायिका: ग्राम सभा | न्यायिक अंग: ग्राम कचहरी (सरपंच) | सरकारी सचिव: पंचायत सेवक",
          "detail_en": "Head: Mukhiya | Legislature: Gram Sabha | Justice wing: Gram Kachahari (Sarpanch)",
          "accent": "emerald"
        },
        {
          "id": "tier2",
          "label_hi": "स्तर 2: पंचायत समिति (प्रखण्ड / ब्लॉक स्तर पर)",
          "label_en": "Tier 2: Panchayat Samiti (Block Level)",
          "detail_hi": "प्रमुख: प्रखण्ड प्रमुख | सरकारी पदेन सचिव: प्रखण्ड विकास पदाधिकारी (BDO)",
          "detail_en": "Head: Pramukh | Official Ex-officio Secretary: Block Development Officer (BDO)",
          "accent": "indigo"
        },
        {
          "id": "tier3",
          "label_hi": "स्तर 3: जिला परिषद् (जिला स्तर पर — 50,000 आबादी पर 1 सदस्य)",
          "label_en": "Tier 3: Zila Parishad (District Level — 1 member per 50,000)",
          "detail_hi": "प्रमुख: जिला परिषद् अध्यक्ष | कार्यपालक पदाधिकारी: उप विकास आयुक्त (DDC)",
          "detail_en": "Head: Zila Parishad Chairperson | Executive Officer: Deputy Development Commissioner (DDC)",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "tier1",
          "to": "tier2",
          "label_hi": "प्रखण्ड स्तर पर समन्वय",
          "label_en": "Block coordination"
        },
        {
          "from": "tier2",
          "to": "tier3",
          "label_hi": "जिला विकास योजनाएँ",
          "label_en": "District planning"
        }
      ]
    },
    "concept_md_hi": "### पंचायती राज का ऐतिहासिक आधार (बलवंत राय मेहता से बिहार 2006 तक)\n- **बलवंत राय मेहता समिति (1957):** त्रि-स्तरीय पंचायती राज की अनुशंसा की। सर्वप्रथम **2 अक्टूबर 1959** को **राजस्थान के नागौर जिले** से पंचायती राज प्रारंभ हुआ।\n- **73वाँ संविधान संशोधन (1992, लागू 24 अप्रैल 1993):** संविधान में **भाग-9** और **11वीं अनुसूची (29 विषय)** जोड़ी गई। हर 5 वर्ष में नियमित चुनाव व राज्य निर्वाचन आयोग अनिवार्य किया गया।\n- **बिहार पंचायती राज अधिनियम 2006:** बिहार देश का **पहला राज्य** बना जिसने पंचायतों में महिलाओं को **50% आरक्षण** (तथा अत्यंत पिछड़ा वर्ग EBC को 20%, SC/ST को जनसंख्या अनुपात में आरक्षण) प्रदान किया।\n\n### बिहार की अनूठी विशेषता: ग्राम कचहरी (Gram Kachahari)\n- बिहार में प्रत्येक ग्राम पंचायत में छोटे दीवानी (Civil — 10,000 रुपये तक) व फौजदारी (Criminal) मामलों के त्वरित व सस्ते निपटारे हेतु **ग्राम कचहरी** होती है।\n- इसके प्रधान को **सरपंच** तथा सदस्यों को **पंच** कहा जाता है। इनका चुनाव सीधे जनता 5 वर्ष के लिए करती है। न्याय मित्र (विधि सलाहकार) व कचहरी सचिव इनकी सहायता करते हैं।",
    "concept_md_en": "### Constitutional Evolution of Panchayati Raj\n- **Balwant Rai Mehta Committee (1957):** Recommended the 3-tier structure; first inaugurated in **Nagaur, Rajasthan on 2 October 1959**.\n- **73rd Constitutional Amendment (1992, effective 24 April 1993):** Added **Part IX** and the **11th Schedule (29 subjects)**, mandating elections every 5 years.\n- **Bihar Panchayati Raj Act 2006:** Made Bihar the **first state in India** to provide **50% reservation for women** in all tiers of Panchayati Raj.\n\n### Bihar’s Unique Village Court: Gram Kachahari\n- Handles minor civil disputes (up to Rs. 10,000) and minor criminal cases through peaceful conciliation right in the village.\n- Headed by the directly elected **Sarpanch** and **Panch** members, assisted by a Nyaya Mitra and Secretary.",
    "exam_tip_hi": "कभी भ्रमित न हों: **ग्राम पंचायत का प्रधान = मुखिया** और **ग्राम कचहरी का प्रधान = सरपंच**। ग्राम पंचायत का सरकारी सचिव = **पंचायत सेवक (पंचायत सचिव)** होता है!",
    "exam_tip_en": "Never mix up: Head of **Gram Panchayat = Mukhiya**; Head of **Gram Kachahari = Sarpanch**; Government secretary of Gram Panchayat = **Panchayat Sevak/Secretary**!",
    "glossary_terms": [
      {
        "term_hi": "ग्राम सभा",
        "term_en": "Gram Sabha",
        "pronunciation_hi": "ग्रा-म स-भा",
        "definition_hi": "पंचायत क्षेत्र के सभी 18 वर्ष या अधिक उम्र के पंजीकृत मतदाताओं की आम सभा (पंचायत की विधायिका)।",
        "definition_en": "General assembly of all registered voters (18+ years) in a Gram Panchayat area."
      },
      {
        "term_hi": "ग्राम कचहरी",
        "term_en": "Gram Kachahari",
        "pronunciation_hi": "ग्रा-म क-च-ह-री",
        "definition_hi": "बिहार में ग्राम स्तर की स्थानीय न्यायपालिका जिसका प्रमुख सरपंच होता है।",
        "definition_en": "Village-level local judicial body in Bihar headed by the elected Sarpanch."
      },
      {
        "term_hi": "लोकतांत्रिक विकेंद्रीकरण",
        "term_en": "Democratic Decentralization",
        "pronunciation_hi": "लो-क-तां-त्रि-क वि-कें-द्री-क-र-ण",
        "definition_hi": "केंद्र व राज्य सरकार से शक्तियाँ लेकर स्थानीय निकायों (पंचायत व नगरपालिका) को सौंपना।",
        "definition_en": "Transferring administrative and financial powers from Centre/States to local bodies."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में ग्राम कचहरी का प्रधान कौन होता है और महिलाओं को पंचायत में कितना प्रतिशत आरक्षण है?",
      "q_en": "Who heads the Gram Kachahari in Bihar, and what is the women reservation share in Bihar Panchayats?",
      "answer_hi": "ग्राम कचहरी का प्रधान **सरपंच** होता है तथा बिहार के पंचायतों में महिलाओं को **50% आरक्षण** प्राप्त है।",
      "answer_en": "The **Sarpanch** heads the Gram Kachahari, and women hold **50% reservation** in Bihar Panchayats."
    }
  },
  {
    "id": "sst4-sec4",
    "order": 4,
    "heading_hi": "4. बिहार में नगरीय स्वशासन व्यवस्था (74वाँ संशोधन व नगर निगम)",
    "heading_en": "4. Urban Local Government in Bihar (74th Amendment & Municipal Corporations)",
    "analogy_hi": "जैसे गाँव में सड़क, पेयजल व स्ट्रीट लाइट के लिए ग्राम पंचायत होती है, वैसे ही जब आप पटना, गया, मुजफ्फरपुर, भागलपुर या दरभंगा जैसे शहरों में जाते हैं, तो वहाँ कचरा प्रबंधन, जलापूर्ति, होल्डिंग टैक्स और पार्क की व्यवस्था **नगर निगम (Municipal Corporation)** संभालता है।",
    "analogy_en": "Just as Gram Panchayats manage rural services, cities like Patna, Gaya, Muzaffarpur, Bhagalpur, and Darbhanga rely on **Municipal Corporations (Nagar Nigams)** for sanitation, water supply, street lighting, and urban planning.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार में नगरीय स्वशासन के तीन स्तर (74वाँ संशोधन, 12वीं अनुसूची — 18 विषय)",
      "title_en": "Three Tiers of Urban Local Self-Government in Bihar (74th Amendment, 12th Schedule)",
      "headers_hi": [
        "नगरीय निकाय",
        "जनसंख्या मानक",
        "निर्वाचित प्रमुख",
        "प्रशासनिक अधिकारी"
      ],
      "headers_en": [
        "Urban Body",
        "Population Threshold",
        "Elected Head",
        "Executive Officer"
      ],
      "rows": [
        {
          "cells_hi": [
            "नगर पंचायत",
            "12,000 से 40,000 (ग्रामीण से शहरी क्षेत्र)",
            "अध्यक्ष (चेयरमैन)",
            "कार्यपालक पदाधिकारी"
          ],
          "cells_en": [
            "Nagar Panchayat",
            "12,000 to 40,000 (transitional area)",
            "Chairperson",
            "Executive Officer"
          ]
        },
        {
          "cells_hi": [
            "नगर परिषद्",
            "40,000 से 2 लाख (मध्यम शहर)",
            "सभापति (अध्यक्ष)",
            "कार्यपालक पदाधिकारी"
          ],
          "cells_en": [
            "Nagar Parishad",
            "40,000 to 2 Lakh (medium towns)",
            "Chairperson",
            "Executive Officer"
          ]
        },
        {
          "cells_hi": [
            "नगर निगम",
            "2 लाख से अधिक (बड़े महानगर)",
            "महापौर (मेयर)",
            "नगर आयुक्त (IAS अधिकारी)"
          ],
          "cells_en": [
            "Nagar Nigam",
            "Above 2 Lakh (large cities)",
            "Mayor (Mahapaur)",
            "Municipal Commissioner"
          ]
        }
      ]
    },
    "concept_md_hi": "### पटना नगर निगम और 74वाँ संविधान संशोधन\n- **74वाँ संविधान संशोधन (1992):** भारतीय संविधान में **भाग-9क** तथा **12वीं अनुसूची (18 विषय)** जोड़कर नगरीय स्वशासन को संवैधानिक दर्जा दिया गया।\n- **पटना नगर निगम की स्थापना:** **1952 ई.** में हुई थी (मूलतः बिहार में 75 वार्डों के साथ सबसे बड़ा नगर निगम)। वर्तमान में बिहार में **19 नगर निगम** हैं (पटना, गया, भागलपुर, मुजफ्फरपुर, दरभंगा, पूर्णिया, आरा, बिहारशरीफ, कटिहार, बेगूसराय, मुंगेर, छपरा, सासाराम, मोतिहारी, बेतिया, मधुबनी, समस्तीपुर, सहरसा व सीतामढ़ी)।\n- **नगर निगम के प्रमुख कार्य:** स्वच्छ पेयजल की आपूर्ति, गलियों व नालियों की सफाई, कूड़ा-कचरा प्रबंधन, जन्म-मृत्यु निबंधन, सड़कों पर रोशनी (स्ट्रीट लाइट), महामारी रोकथाम तथा पार्क व पुस्तकालय का निर्माण।\n- **आय के प्रमुख स्रोत:** गृहकर (होल्डिंग टैक्स), जलकर, शौचालय कर, बाजार/मेला शुल्क तथा राज्य सरकार से प्राप्त अनुदान।",
    "concept_md_en": "### Patna Municipal Corporation & 74th Amendment\n- **74th Constitutional Amendment (1992):** Added **Part IX-A** and the **12th Schedule (18 urban functions)**.\n- **Patna Municipal Corporation:** Established in **1952** (75 wards). Bihar currently has **19 Municipal Corporations** across major district headquarters.\n- **Key Civic Functions:** Clean drinking water, drainage and waste management, street lighting, birth and death registration, epidemic prevention, parks, and primary urban infrastructure.\n- **Revenue Sources:** Property/holding tax, water tax, market fees, and State Finance Commission grants.",
    "exam_tip_hi": "पटना नगर निगम के **प्रधान को \"महापौर (Mayor)\"** कहते हैं और इसके मुख्य सरकारी अधिकारी को **\"नगर आयुक्त (Municipal Commissioner)\"** कहते हैं। स्थापना वर्ष = **1952**!",
    "exam_tip_en": "Remember for OMR: Patna Municipal Corporation was established in **1952**; its elected head is the **Mayor (Mahapaur)** and administrative head is the **Municipal Commissioner**.",
    "glossary_terms": [
      {
        "term_hi": "महापौर (मेयर)",
        "term_en": "Mayor",
        "pronunciation_hi": "म-हा-पौ-र",
        "definition_hi": "नगर निगम का प्रथम नागरिक एवं निर्वाचित प्रमुख, जो निगम की बैठकों की अध्यक्षता करता है।",
        "definition_en": "First citizen and elected head of a Municipal Corporation who presides over its council."
      },
      {
        "term_hi": "नगर आयुक्त",
        "term_en": "Municipal Commissioner",
        "pronunciation_hi": "न-ग-र आ-यु-क्त",
        "definition_hi": "राज्य सरकार द्वारा नियुक्त वरिष्ठ प्रशासनिक अधिकारी जो नगर निगम के निर्णयों को लागू करता है।",
        "definition_en": "Senior state-appointed executive officer implementing Municipal Corporation resolutions."
      }
    ],
    "quick_check": {
      "q_hi": "पटना नगर निगम की स्थापना कब हुई थी और इसके निर्वाचित प्रमुख को क्या कहते हैं?",
      "q_en": "When was Patna Municipal Corporation established and what is its elected head called?",
      "answer_hi": "पटना नगर निगम की स्थापना **1952 ई.** में हुई थी और इसके निर्वाचित प्रमुख को **महापौर (मेयर)** कहते हैं।",
      "answer_en": "Established in **1952**; its elected head is called the **Mayor (Mahapaur)**."
    }
  },
  {
    "id": "sst4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "बिहार बोर्ड के 70% से अधिक प्रश्न सीधे SCERT (BTBC) पाठ्यपुस्तक *लोकतांत्रिक राजनीति भाग-2* के पाठ 1 व पाठ 2 के अंत में दिए अभ्यास प्रश्नों से आते हैं। यहाँ सभी वस्तुनिष्ठ, रिक्तस्थान, लघु एवं दीर्घ उत्तरीय प्रश्नोत्तर एक ही स्थान पर दिए गए हैं।",
    "analogy_en": "Over 70% of BSEB Civics questions come straight from SCERT *Loktantrik Rajniti Part-2* Chapters 1–2 back exercises. Master every objective, fill-in-the-blank, short, and long answer below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ्यपुस्तक अभ्यास: वस्तुनिष्ठ एवं रिक्तस्थान उत्तर-कुंजी",
      "title_en": "SCERT Textbook Exercises: Objective & Fill-in-the-Blanks Key",
      "headers_hi": [
        "प्रश्न (पाठ्यपुस्तक अभ्यास)",
        "सटीक उत्तर",
        "कारण / तथ्य"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Key Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारत में औरतों के लिए आरक्षण की व्यवस्था किस संस्था में है?",
            "पंचायती राज व्यवस्था",
            "बिहार में 2006 से 50% आरक्षण"
          ],
          "cells_en": [
            "Where are seats reserved for women in India?",
            "Panchayati Raj Institutions",
            "50% in Bihar since 2006"
          ]
        },
        {
          "cells_hi": [
            "संघ राज्य की विशेषता नहीं है:",
            "इकहरी शासन व्यवस्था",
            "संघ में दो या अधिक स्तर की सरकारें होती हैं"
          ],
          "cells_en": [
            "Not a feature of a federal state:",
            "Unitary (single-tier) system",
            "Federal states have 2+ tiers"
          ]
        },
        {
          "cells_hi": [
            "संघ सरकार का उदाहरण है:",
            "अमेरिका (तथा भारत, कनाडा)",
            "लिखित संविधान व शक्तियों का विभाजन"
          ],
          "cells_en": [
            "Example of a federal government:",
            "USA (also India, Canada)",
            "Written constitution & division of power"
          ]
        },
        {
          "cells_hi": [
            "सत्ता में साझेदारी सही है क्योंकि:",
            "विभिन्न समुदायों के बीच टकराव कम करती है",
            "युक्तिपरक व नैतिक दोनों दृष्टि से उत्तम"
          ],
          "cells_en": [
            "Power sharing is desirable because:",
            "It reduces conflict between communities",
            "Ensures stability & legitimacy"
          ]
        },
        {
          "cells_hi": [
            "बिहार में पंचायती राज संस्थाओं का कार्यकाल होता है:",
            "5 वर्ष",
            "73वें संविधान संशोधन द्वारा अनिवार्य"
          ],
          "cells_en": [
            "Tenure of Panchayati Raj bodies in Bihar:",
            "5 years",
            "Mandated by 73rd Amendment"
          ]
        },
        {
          "cells_hi": [
            "पटना नगर निगम के प्रधान को कहा जाता है:",
            "महापौर (मेयर)",
            "स्थापना वर्ष: 1952 ई."
          ],
          "cells_en": [
            "Head of Patna Municipal Corporation:",
            "Mayor (Mahapaur)",
            "Established in 1952"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय अभ्यास प्रश्नोत्तर (2 अंक)\n1. **प्रश्न: सत्ता की साझेदारी लोकतंत्र में क्या महत्व रखती है?**\n   - **उत्तर:** सत्ता की साझेदारी विभिन्न सामाजिक, भाषायी व धार्मिक समूहों के बीच टकराव को रोकती है, राजनीतिक स्थिरता सुनिश्चित करती है तथा सभी नागरिकों को शासन में भागीदारी देकर लोकतंत्र को मजबूत और वैध बनाती है।\n2. **प्रश्न: लैंगिक असमानता (अथवा भ्रूण हत्या) क्या है?**\n   - **उत्तर:** समाज द्वारा स्त्री और पुरुष को दिए गए असमान अवसर, श्रम का रूढ़िवादी विभाजन और सार्वजनिक जीवन में महिलाओं की सीमित भागीदारी को लैंगिक असमानता कहते हैं।\n3. **प्रश्न: संघीय शासन की दो प्रमुख विशेषताएँ लिखें।**\n   - **उत्तर:** (i) इसमें दो या अधिक स्तरों की सरकारें (केंद्र व राज्य) होती हैं। (ii) संविधान लिखित व सर्वोच्च होता है तथा स्वतंत्र न्यायपालिका केंद्र-राज्य विवाद सुलझाती है।\n4. **प्रश्न: ग्राम पंचायत के प्रमुख अंगों के नाम लिखें।**\n   - **उत्तर:** बिहार में ग्राम पंचायत के चार प्रमुख अंग हैं — (1) ग्राम सभा, (2) कार्यकारिणी समिति (मुखिया व वार्ड सदस्य), (3) ग्राम रक्षा दल (दलपति) तथा (4) ग्राम कचहरी (सरपंच व पंच)।\n\n### SCERT दीर्घ उत्तरीय अभ्यास प्रश्नोत्तर (4–5 अंक)\n**प्रश्न: नगर निगम के प्रमुख कार्यों एवं आय के स्रोतों का वर्णन करें।**\n- **उत्तर:** 74वें संविधान संशोधन के तहत बड़े शहरों (2 लाख से अधिक आबादी) में नगर निगम स्थापित किए जाते हैं। इसके मुख्य कार्य हैं: (1) स्वच्छ पेयजल व सड़कों पर प्रकाश की व्यवस्था, (2) नालियों की सफाई व कूड़ा-कचरा प्रबंधन, (3) जन्म-मृत्यु का पंजीकरण, (4) महामारी की रोकथाम व टीकाकरण, (5) पार्क, बाजार व पुस्तकालय का रखरखाव। आय के स्रोत: गृहकर (होल्डिंग टैक्स), जलकर, व्यवसाय शुल्क, बाजार कर तथा राज्य सरकार का अनुदान।",
    "concept_md_en": "### SCERT Short Answer Solutions (2 Marks)\n1. **Importance of Power Sharing:** Prevents social conflict, ensures political stability, and deepens democratic legitimacy by giving every group a voice.\n2. **Two Features of Federalism:** (i) Two or more tiers of government with constitutional powers; (ii) Written supreme constitution backed by an independent judiciary.\n3. **Four Organs of Bihar Gram Panchayat:** (1) Gram Sabha, (2) Executive Committee (Mukhiya), (3) Gram Raksha Dal, and (4) Gram Kachahari (Sarpanch).\n\n### SCERT Long Answer Solution (4–5 Marks)\n- **Functions & Revenue of a Municipal Corporation:** Supplies safe drinking water, maintains drainage and sanitation, manages street lights, registers births/deaths, prevents epidemics, and builds parks/markets. Funded by holding tax, water tax, license fees, and state grants.",
    "exam_tip_hi": "दीर्घ उत्तरीय उत्तर हमेशा **शीर्षक (Heading) + 4 से 5 क्रमांकित बिंदुओं (Numbered Points)** में लिखें — बिहार बोर्ड परीक्षक बिंदुवार उत्तर पर पूरे 4/4 या 5/5 अंक देते हैं!",
    "exam_tip_en": "Always structure long answers with a brief intro and **4–5 numbered headings** — BSEB examiners award full marks for crisp structured points.",
    "glossary_terms": [
      {
        "term_hi": "ग्राम रक्षा दल",
        "term_en": "Gram Raksha Dal",
        "pronunciation_hi": "ग्रा-म र-क्षा द-ल",
        "definition_hi": "ग्राम पंचायत का पुलिस-सहयोगी स्वयंसेवी अंग जिसमें 18 से 30 वर्ष के स्वस्थ युवा शामिल होते हैं; इसका प्रमुख दलपति होता है।",
        "definition_en": "Village volunteer security wing of youth aged 18–30 led by a Dalpati."
      },
      {
        "term_hi": "संविधान की 11वीं अनुसूची",
        "term_en": "11th Schedule of Constitution",
        "pronunciation_hi": "ग्या-र-ह-वीं अ-नु-सू-ची",
        "definition_hi": "73वें संशोधन द्वारा जोड़ी गई अनुसूची जिसमें पंचायती राज के 29 कार्य-विषय दर्ज हैं।",
        "definition_en": "Schedule added by the 73rd Amendment enumerating 29 functional subjects for Panchayats."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में ग्राम पंचायत के चार प्रमुख अंग कौन-कौन से हैं?",
      "q_en": "Name the four main organs of a Gram Panchayat in Bihar.",
      "answer_hi": "**ग्राम सभा, कार्यकारिणी (मुखिया), ग्राम रक्षा दल (दलपति) और ग्राम कचहरी (सरपंच)।**",
      "answer_en": "**Gram Sabha, Executive (Mukhiya), Gram Raksha Dal (Dalpati), and Gram Kachahari (Sarpanch).**"
    }
  },
  {
    "id": "sst4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड में पिछले 8 वर्षों के प्रश्नपत्रों को देखने पर पता चलता है कि पंचायती राज, ग्राम कचहरी, समवर्ती सूची, 73वाँ संशोधन और संघवाद से लगभग हर वर्ष 5 से 7 प्रश्न सीधे दोहराए जाते हैं। इस मास्टर बैंक को कंठस्थ करने से आपके 9 अंक पक्के हो जाते हैं।",
    "analogy_en": "Analyzing 8 years of BSEB Social Science papers shows that Panchayati Raj, Gram Kachahari, Concurrent List, 73rd Amendment, and Federalism repeat every single year. Mastering this bank locks in 9 board marks.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) सर्वाधिक दोहराए गए वस्तुनिष्ठ प्रश्न (PYQ)",
      "title_en": "Most Repeated BSEB PYQ MCQs (2018–2025)",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2024",
            "बिहार में पंचायती राज संस्थाओं में महिलाओं के लिए कितनी सीटें आरक्षित हैं?",
            "50% (आधी सीटें)"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2024",
            "What percentage of seats are reserved for women in Bihar Panchayats?",
            "50% (Half the seats)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023",
            "ग्राम पंचायत का सचिव कौन होता है?",
            "पंचायत सचिव (पंचायत सेवक)"
          ],
          "cells_en": [
            "BSEB 2020, 2023",
            "Who is the official secretary of a Gram Panchayat?",
            "Panchayat Secretary (Sevak)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018, 2021, 2024",
            "भारत में किस प्रकार की शासन प्रणाली है?",
            "संघीय और संसदीय"
          ],
          "cells_en": [
            "BSEB 2018, 2021, 2024",
            "What system of government does India follow?",
            "Federal and Parliamentary"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021, 2023, 2025",
            "समवर्ती सूची में रखा जाता है:",
            "केंद्र एवं राज्य दोनों को (जैसे शिक्षा व वन)"
          ],
          "cells_en": [
            "BSEB 2021, 2023, 2025",
            "Who legislates on the Concurrent List?",
            "Both Centre and States (e.g., Education)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2022, 2025",
            "भारत में सर्वप्रथम नगर निगम की स्थापना कहाँ की गई थी?",
            "मद्रास (चेन्नई, 1688 ई.)"
          ],
          "cells_en": [
            "BSEB 2020, 2022, 2025",
            "Where was India’s first Municipal Corporation set up?",
            "Madras (Chennai, 1688)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2024",
            "पंचायती राज व्यवस्था सर्वप्रथम किस राज्य में लागू किया गया?",
            "राजस्थान (नागौर, 2 अक्टूबर 1959)"
          ],
          "cells_en": [
            "BSEB 2019, 2024",
            "Which state first implemented Panchayati Raj?",
            "Rajasthan (Nagaur, 2 Oct 1959)"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ लघु एवं दीर्घ उत्तरीय मॉडल उत्तर (2019–2025)\n1. **ग्राम कचहरी के गठन और शक्तियों का उल्लेख करें। (BSEB 2022, 2024 — 2 अंक)**\n   - **उत्तर:** बिहार पंचायती राज अधिनियम 2006 के तहत प्रत्येक ग्राम पंचायत में एक ग्राम कचहरी होती है, जिसका प्रमुख **सरपंच** होता है। यह 10,000 रुपये तक के दीवानी तथा सामान्य फौजदारी मामलों को आपसी समझौते से सुलझाती है।\n2. **समवर्ती सूची क्या है? दो उदाहरण दें। (BSEB 2021, 2023 — 2 अंक)**\n   - **उत्तर:** संविधान की 7वीं अनुसूची की वह सूची जिस पर केंद्र और राज्य दोनों कानून बना सकते हैं, समवर्ती सूची कहलाती है (उदाहरण: **शिक्षा, वन, विवाह, मजदूर संघ**)। विवाद की स्थिति में केंद्र का कानून मान्य होता है।\n3. **बिहार में पंचायती राज व्यवस्था की त्रि-स्तरीय संरचना का वर्णन करें। (BSEB 2020, 2023, 2025 — 4 अंक)**\n   - **उत्तर:** (1) **ग्राम पंचायत (ग्राम स्तर):** मुखिया प्रधान, लगभग 7,000 आबादी पर गठन, ग्राम सभा व ग्राम कचहरी इसके अंग हैं। (2) **पंचायत समिति (प्रखण्ड स्तर):** प्रखण्ड प्रमुख अध्यक्ष व BDO पदेन सचिव होते हैं। (3) **जिला परिषद् (जिला स्तर):** 50,000 आबादी पर 1 सदस्य चुना जाता है; अध्यक्ष निर्वाचित व DDC मुख्य कार्यपालक पदाधिकारी होते हैं। बिहार में तीनों स्तरों पर महिलाओं को 50% आरक्षण है।",
    "concept_md_en": "### BSEB PYQ Subjective Model Answers (2019–2025)\n1. **Gram Kachahari (BSEB 2022, 2024 — 2M):** Headed by the directly elected Sarpanch under the Bihar Act 2006; settles minor civil disputes (up to Rs. 10,000) and petty criminal cases amicably.\n2. **Concurrent List (BSEB 2021, 2023 — 2M):** Subjects like Education, Forests, and Marriage where both Centre and State legislate; Central law prevails on conflict.\n3. **Three-Tier Panchayati Raj in Bihar (BSEB 2020, 2023, 2025 — 4M):** Gram Panchayat (Mukhiya) at village level, Panchayat Samiti (Pramukh, BDO secretary) at block level, and Zila Parishad (Chairperson, DDC executive) at district level — all with 50% women reservation.",
    "exam_tip_hi": "बोर्ड परीक्षा में **मद्रास नगर निगम (भारत का पहला, 1688)** और **पटना नगर निगम (बिहार का पहला, 1952)** के बीच अंतर अवश्य ध्यान रखें — यह बहुत बड़ा OMR ट्रैप है!",
    "exam_tip_en": "Avoid the classic OMR trap: India’s first Municipal Corporation = **Madras (1688)**; Bihar’s first Municipal Corporation = **Patna (1952)**!",
    "glossary_terms": [
      {
        "term_hi": "राज्य निर्वाचन आयोग",
        "term_en": "State Election Commission",
        "pronunciation_hi": "रा-ज्य नि-र्वा-च-न आ-यो-ग",
        "definition_hi": "स्वतंत्र संवैधानिक संस्था जो राज्य में पंचायत व नगरपालिका चुनाव निष्पक्ष रूप से कराती है।",
        "definition_en": "Independent constitutional body conducting Panchayat and Municipal elections in a state."
      },
      {
        "term_hi": "73वाँ एवं 74वाँ संशोधन",
        "term_en": "73rd & 74th Amendments",
        "pronunciation_hi": "ति-ह-त्त-र-वाँ व चौ-ह-त्त-र-वाँ सं-शो-ध-न",
        "definition_hi": "1992 के ऐतिहासिक संविधान संशोधन जिन्होंने क्रमशः पंचायती राज (ग्रामीण) व नगरपालिका (नगरीय) को संवैधानिक दर्जा दिया।",
        "definition_en": "1992 Constitutional Amendments granting constitutional status to rural Panchayats and urban Municipalities."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में सर्वप्रथम नगर निगम की स्थापना कहाँ हुई थी और सर्वप्रथम पंचायती राज किस राज्य में लागू हुआ?",
      "q_en": "Where was India’s first Municipal Corporation set up, and which state launched Panchayati Raj first?",
      "answer_hi": "प्रथम नगर निगम: **मद्रास (चेन्नई, 1688)** · प्रथम पंचायती राज राज्य: **राजस्थान (नागौर, 1959)**।",
      "answer_en": "First Municipal Corporation: **Madras (1688)** · First Panchayati Raj state: **Rajasthan (Nagaur, 1959)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1688",
      "fact_hi": "भारत में सर्वप्रथम नगर निगम की स्थापना मद्रास (चेन्नई) में हुई।",
      "fact_en": "India’s first Municipal Corporation was established in Madras (1688)."
    },
    {
      "tag": "1952",
      "fact_hi": "पटना नगर निगम की स्थापना (75 वार्ड, प्रधान = महापौर)।",
      "fact_en": "Patna Municipal Corporation established in 1952 (Head = Mayor)."
    },
    {
      "tag": "2 अक्टू. 1959",
      "fact_hi": "राजस्थान के नागौर से बलवंत राय मेहता समिति की सिफारिश पर पंचायती राज प्रारंभ।",
      "fact_en": "Panchayati Raj launched in Nagaur, Rajasthan on 2 October 1959."
    },
    {
      "tag": "1992–93",
      "fact_hi": "73वाँ संशोधन (पंचायत, 11वीं अनुसूची, 29 विषय) व 74वाँ संशोधन (नगरपालिका, 12वीं अनुसूची, 18 विषय)।",
      "fact_en": "73rd (Panchayats, 29 subjects) & 74th (Urban bodies, 18 subjects) Amendments."
    },
    {
      "tag": "2006 (बिहार)",
      "fact_hi": "बिहार पंचायती राज अधिनियम 2006 — पंचायतों में 50% महिला आरक्षण देने वाला देश का पहला राज्य।",
      "fact_en": "Bihar Act 2006 made Bihar the first state with 50% women reservation in Panchayats."
    },
    {
      "tag": "तीन सूचियाँ",
      "fact_hi": "संघ सूची (रक्षा, रेलवे), राज्य सूची (पुलिस, कृषि), समवर्ती सूची (शिक्षा, वन)।",
      "fact_en": "Union (Defence/Railways), State (Police/Agri), Concurrent (Education/Forests)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मुखिया और सरपंच की भूमिका को एक ही मान लेना।",
      "mistake_en": "Confusing the roles of Mukhiya and Sarpanch.",
      "fix_hi": "स्पष्ट याद रखें: **मुखिया = ग्राम पंचायत (विकास कार्य)** का प्रमुख, जबकि **सरपंच = ग्राम कचहरी (स्थानीय न्याय)** का प्रमुख होता है।",
      "fix_en": "Remember clearly: **Mukhiya heads Gram Panchayat (development)**; **Sarpanch heads Gram Kachahari (local justice)**."
    },
    {
      "mistake_hi": "पंचायती राज चुनाव का संचालन भारत निर्वाचन आयोग (ECI) द्वारा मान लेना।",
      "mistake_en": "Thinking the Election Commission of India conducts Panchayat elections.",
      "fix_hi": "पंचायत और नगर निकाय के चुनाव **राज्य निर्वाचन आयोग (State Election Commission)** द्वारा कराए जाते हैं!",
      "fix_en": "Panchayat and Municipal elections are conducted by the **State Election Commission**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बिहार में त्रि-स्तरीय पंचायती राज व ग्राम कचहरी",
      "topic_en": "Three-Tier Panchayati Raj & Gram Kachahari in Bihar",
      "years": [
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "संघीय व्यवस्था व तीन सूचियाँ (संघ, राज्य, समवर्ती)",
      "topic_en": "Federalism & Three Constitutional Lists",
      "years": [
        "2019",
        "2021",
        "2023",
        "2024"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "नगर निगम के कार्य एवं आय के स्रोत",
      "topic_en": "Municipal Corporation Functions & Revenue",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 4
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
  'bseb-10-sst-ch4',
  3,
  'छात्र सत्ता की साझेदारी के महत्व, भारतीय संघवाद की तीनों सूचियों, बिहार के त्रि-स्तरीय पंचायती राज (मुखिया/सरपंच/50% महिला आरक्षण) तथा नगरीय स्वशासन (नगर निगम) को उदाहरण सहित समझा सकेंगे।',
  'Students will explain power sharing, India’s 3-list federalism, Bihar’s 3-tier Panchayati Raj (Mukhiya/Sarpanch/50% women quota), and Municipal Corporations with local examples.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सत्ता में साझेदारी (बेल्जियम-श्रीलंका कथा) व क्षैतिज/ऊर्ध्वाधर वितरण",
    "phase_en": "Power Sharing Story (Belgium vs Sri Lanka) & Horizontal/Vertical Sharing",
    "teacher_action_hi": "विद्यालय की बाल संसद के उदाहरण से कक्षा प्रारंभ करें। ब्लैकबोर्ड पर दो स्तंभ बनाकर बेल्जियम (सफल साझेदारी) और श्रीलंका (बहुसंख्यकवाद) की तुलना कराएँ तथा क्षैतिज व ऊर्ध्वाधर वितरण का रेखाचित्र बनाएँ।",
    "teacher_action_en": "Open with a school student-council analogy. Draw a two-column comparison of Belgium vs Sri Lanka and sketch horizontal vs vertical power sharing.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"विधायिका, कार्यपालिका और न्यायपालिका किस प्रकार का वितरण हैं?\" और \"श्रीलंका में 1956 में किस भाषा को राजभाषा बनाया गया?\"",
    "student_check_en": "Cold-call check: Name the 3 organs in horizontal sharing and the language made official in Sri Lanka in 1956."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "भारतीय संघवाद की तीन सूचियाँ और बिहार में त्रि-स्तरीय पंचायती राज",
    "phase_en": "Indian Federalism Three Lists & Bihar Three-Tier Panchayati Raj",
    "teacher_action_hi": "ब्लैकबोर्ड पर संघ, राज्य व समवर्ती सूची के 3 डिब्बे बनाएँ और छात्रों से रेलवे, पुलिस, शिक्षा, कृषि को सही डिब्बे में डलवाएँ। फिर बिहार के त्रि-स्तरीय पंचायती राज (ग्राम पंचायत, पंचायत समिति, जिला परिषद्) व ग्राम कचहरी का पिरामिड समझाएँ।",
    "teacher_action_en": "Draw 3 list boxes on the board and let students classify Railways, Police, Education, and Agriculture. Then teach Bihar’s 3-tier Panchayat pyramid and Gram Kachahari.",
    "student_check_hi": "कक्षा से पूछें: \"आपके गाँव के मुखिया और सरपंच के काम में क्या अंतर है?\" और \"बिहार में महिलाओं को पंचायत में कितना आरक्षण है?\"",
    "student_check_en": "Ask students to contrast their village Mukhiya vs Sarpanch and recall Bihar’s 50% women reservation year (2006)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "नगरीय स्वशासन (74वाँ संशोधन), मॉक ग्राम सभा व बोर्ड उत्तर लेखन",
    "phase_en": "Urban Local Bodies (74th Amendment), Mock Gram Sabha & PYQ Writing",
    "teacher_action_hi": "नगर पंचायत, नगर परिषद् और पटना नगर निगम (1952) की तालिका समझाएँ। 10 मिनट का संक्षिप्त \"मॉक ग्राम कचहरी\" अभ्यास कराएँ और अंत में 2-अंकीय व 4-अंकीय PYQ उत्तर का प्रारूप लिखवाएँ।",
    "teacher_action_en": "Teach the 3 urban tiers and Patna Municipal Corporation (1952). Run a 10-minute mock Gram Sabha/Kachahari roleplay and model a 4M board answer.",
    "student_check_hi": "प्रत्येक छात्र कॉपी में 73वें व 74वें संशोधन के बीच 2 अंतर और पटना नगर निगम के प्रमुख का नाम लिखे।",
    "student_check_en": "Have every student write 2 differences between 73rd and 74th Amendments plus the head of Patna Municipal Corporation."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सूत्र: संघवाद व बिहार पंचायती राज",
    "heading_en": "Blackboard Box: Federalism & Bihar Panchayati Raj",
    "points_hi": [
      "संघ सूची: रक्षा, रेलवे, बैंकिंग | राज्य सूची: पुलिस, कृषि | समवर्ती सूची: शिक्षा, वन",
      "73वाँ संशोधन (1992): पंचायती राज (11वीं अनुसूची, 29 विषय) | 74वाँ संशोधन: नगरपालिका (12वीं अनुसूची, 18 विषय)",
      "बिहार पंचायती राज अधिनियम 2006: महिलाओं को 50% आरक्षण (देश में प्रथम)",
      "ग्राम पंचायत = मुखिया | ग्राम कचहरी = सरपंच | पंचायत समिति = प्रमुख | जिला परिषद् = अध्यक्ष | नगर निगम = महापौर"
    ],
    "points_en": [
      "Union: Defence/Railways | State: Police/Agriculture | Concurrent: Education/Forests",
      "73rd Amendment: Rural Panchayats (29 subjects) | 74th Amendment: Urban Bodies (18 subjects)",
      "Bihar Act 2006: 50% women reservation (first state in India)",
      "Gram Panchayat = Mukhiya | Gram Kachahari = Sarpanch | Municipal Corp = Mayor"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मॉक ग्राम सभा एवं सूची-वर्गीकरण खेल (शून्य खर्च)",
    "title_en": "Mock Gram Sabha & List-Sorting Game (Zero Cost)",
    "materials_hi": "केवल चॉक, ब्लैकबोर्ड और कागज की 12 पर्चियाँ (रक्षा, पुलिस, शिक्षा, रेलवे, कृषि, वन आदि)",
    "materials_en": "Chalk, blackboard, and 12 paper slips naming subjects (Defence, Police, Education, etc.)",
    "steps_hi": "1. चार छात्रों को मुखिया, सरपंच, पंचायत सचिव और महिला वार्ड सदस्य की भूमिका दें; वे गाँव में नाली व सोलर लाइट पर 3 मिनट में प्रस्ताव पास करें। 2. शर्मीले छात्रों को एक-एक पर्ची देकर बोर्ड पर सही सूची (संघ/राज्य/समवर्ती) में चिपकाने या लिखने को कहें।",
    "steps_en": "1. Assign 4 students as Mukhiya, Sarpanch, Secretary, and Ward Member to pass a 3-minute resolution on village drainage. 2. Invite quiet learners to place subject slips into Union/State/Concurrent columns."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अपनी ग्राम पंचायत या नगर निकाय का नाम, मुखिया/वार्ड पार्षद के 3 कार्य और 73वें-74वें संशोधन का वर्ष कॉपी में लिखें।",
    "task_en": "Write your local Panchayat/Municipality name, 3 duties of your Mukhiya/Councillor, and years of 73rd/74th Amendments."
  },
  {
    "level": "BOARD",
    "task_hi": "समवर्ती सूची (2 अंक) और बिहार में त्रि-स्तरीय पंचायती राज व्यवस्था (4 अंक) के मॉडल उत्तर बिंदुवार लिखें।",
    "task_en": "Write structured BSEB answers on Concurrent List (2M) and Bihar’s 3-Tier Panchayati Raj (4M)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार में पंचायतों में 50% महिला आरक्षण से गाँवों के विकास और महिला सशक्तिकरण पर क्या सकारात्मक प्रभाव पड़ा है? 6 वाक्यों में विचार लिखें।",
    "task_en": "Write 6 sentences analyzing how 50% women reservation in Bihar Panchayats has strengthened grassroots empowerment."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"शिक्षा\" को केवल राज्य सूची का विषय मान लेते हैं क्योंकि स्कूल राज्य सरकार चलाती है।",
    "misconception_en": "Students think Education belongs only to the State List.",
    "correction_hi": "स्पष्ट करें कि 1976 के 42वें संशोधन के बाद शिक्षा **समवर्ती सूची** में है — इसलिए केंद्र (NCERT/समग्र शिक्षा) और बिहार सरकार (SCERT) दोनों इस पर काम करते हैं।",
    "correction_en": "Clarify that Education is in the **Concurrent List**, enabling both Central and State policies."
  },
  {
    "misconception_hi": "कई छात्र सरपंच को मुखिया का सहायक समझ लेते हैं।",
    "misconception_en": "Many students think the Sarpanch works under the Mukhiya.",
    "correction_hi": "समझाएँ कि मुखिया (कार्यपालिका) और सरपंच (ग्राम कचहरी — न्यायपालिका) दोनों जनता द्वारा सीधे चुने जाने वाले स्वतंत्र पद हैं।",
    "correction_en": "Explain that Mukhiya (executive) and Sarpanch (Gram Kachahari judiciary) are independent directly elected offices."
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
    '10000015-0004-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch4', 'बिहार पंचायती राज प्रमुख पद', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'बिहार के ग्रामीण व नगरीय स्थानीय स्वशासन के पाँच प्रमुख निर्वाचित पद कौन से हैं?',
    'Name the five key elected heads of rural and urban local bodies in Bihar.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ग्राम पंचायत · ग्राम कचहरी · पंचायत समिति · जिला परिषद् · नगर निगम — इन पाँचों के निर्वाचित प्रमुख कौन होते हैं?",
  "front_en": "Name the elected heads of Gram Panchayat, Gram Kachahari, Panchayat Samiti, Zila Parishad, and Nagar Nigam.",
  "back_hi": "ग्राम पंचायत -> मुखिया | ग्राम कचहरी -> सरपंच | पंचायत समिति -> प्रमुख | जिला परिषद् -> अध्यक्ष | नगर निगम -> महापौर (मेयर)।",
  "back_en": "Gram Panchayat -> Mukhiya | Gram Kachahari -> Sarpanch | Panchayat Samiti -> Pramukh | Zila Parishad -> Chairperson | Nagar Nigam -> Mayor.",
  "pronunciation_hi": "मु-खि-या · स-र-पं-च · प्र-मु-ख · अ-ध्य-क्ष · म-हा-पौ-र",
  "mnemonic_hi": "ट्रिक: \"मु-स-प्र-अ-म\" (मुखिया, सरपंच, प्रमुख, अध्यक्ष, महापौर)!",
  "mnemonic_en": "Chain from village to city: Mukhiya -> Sarpanch -> Pramukh -> Adhyaksha -> Mayor!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch4', 'संविधान संशोधन व अनुसूचियाँ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    '73वें और 74वें संविधान संशोधन में क्या अंतर है?',
    'What is the difference between the 73rd and 74th Constitutional Amendments?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "73वाँ संशोधन बनाम 74वाँ संशोधन — अनुसूची, विषय संख्या और क्षेत्र बताएँ।",
  "front_en": "Compare 73rd vs 74th Amendment: Schedule, subjects, and area.",
  "back_hi": "73वाँ संशोधन (1992): ग्रामीण पंचायती राज, 11वीं अनुसूची, 29 विषय | 74वाँ संशोधन (1992): नगरीय नगरपालिका, 12वीं अनुसूची, 18 विषय।",
  "back_en": "73rd Amendment (1992): Rural Panchayats, 11th Schedule, 29 subjects | 74th Amendment (1992): Urban Municipalities, 12th Schedule, 18 subjects.",
  "pronunciation_hi": "ति-ह-त्त-र-वाँ व चौ-ह-त्त-र-वाँ सं-शो-ध-न",
  "mnemonic_hi": "याद रखें: पहले गाँव (73 -> 11वीं -> 29), फिर शहर (74 -> 12वीं -> 18)!",
  "mnemonic_en": "Rural first (73 -> 11th -> 29), Urban next (74 -> 12th -> 18)!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch4', 'सूची व संस्था मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की संवैधानिक सूची/संस्था को स्तंभ B के सही उदाहरण से मिलाएँ:',
    'Match each constitutional list/body in Column A with its exact example in Column B:',
    NULL, NULL,
    'रक्षा केंद्र के पास, पुलिस राज्य के पास, शिक्षा दोनों के पास और सरपंच ग्राम कचहरी का प्रमुख होता है।', 'Defence is Union, Police is State, Education is Concurrent, and Sarpanch heads Gram Kachahari.',
    'संघ सूची -> रक्षा व रेलवे, राज्य सूची -> पुलिस व कृषि, समवर्ती सूची -> शिक्षा व वन, ग्राम कचहरी -> सरपंच।', 'Union -> Defence/Railways; State -> Police/Agriculture; Concurrent -> Education/Forests; Gram Kachahari -> Sarpanch.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match the federal lists and local bodies accurately",
  "pairs": [
    {
      "id": "sst4-m1",
      "left_hi": "संघ सूची",
      "left_en": "Union List",
      "right_hi": "रक्षा, रेलवे एवं बैंकिंग",
      "right_en": "Defence, Railways & Banking"
    },
    {
      "id": "sst4-m2",
      "left_hi": "राज्य सूची",
      "left_en": "State List",
      "right_hi": "पुलिस, कृषि एवं सिंचाई",
      "right_en": "Police, Agriculture & Irrigation"
    },
    {
      "id": "sst4-m3",
      "left_hi": "समवर्ती सूची",
      "left_en": "Concurrent List",
      "right_hi": "शिक्षा, वन एवं विवाह",
      "right_en": "Education, Forests & Marriage"
    },
    {
      "id": "sst4-m4",
      "left_hi": "ग्राम कचहरी (बिहार)",
      "left_en": "Gram Kachahari (Bihar)",
      "right_hi": "सरपंच (स्थानीय न्याय)",
      "right_en": "Sarpanch (Local Justice)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch4', 'बिहार महिला आरक्षण तथ्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सही बोर्ड तथ्य वाक्य बनाएँ: बिहार में पंचायतों में 50% महिला आरक्षण।',
    'Assemble the Bihar Board fact sentence on women reservation in Bihar Panchayats:',
    NULL, NULL,
    'शुरुआत "बिहार में" से करें और अंत "प्रदान किया गया है" पर।', 'Start with "बिहार में" and end with "प्रदान किया गया है".',
    'बिहार पंचायती राज अधिनियम 2006 के तहत बिहार में पंचायती राज संस्थाओं में महिलाओं को 50 प्रतिशत आरक्षण प्रदान किया गया है।', 'Under Bihar Panchayati Raj Act 2006, 50% reservation is granted to women in Panchayati Raj institutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिहार में महिलाओं के पंचायती राज आरक्षण पर शुद्ध वाक्य सजाएँ",
  "prompt_en": "Assemble the accurate statement on 50% women reservation in Bihar Panchayats",
  "grammar_formula": "स्थान (बिहार में) + संस्था + लाभार्थी + प्रतिशत (50 प्रतिशत आरक्षण) + क्रिया",
  "tokens": [
    "बिहार में",
    "पंचायती राज",
    "संस्थाओं में",
    "महिलाओं को",
    "50 प्रतिशत",
    "आरक्षण",
    "प्रदान किया गया है"
  ],
  "distractors": [
    "33 प्रतिशत",
    "लोकसभा में"
  ],
  "correct_sentence": "बिहार में पंचायती राज संस्थाओं में महिलाओं को 50 प्रतिशत आरक्षण प्रदान किया गया है",
  "pronunciation_hi": "बि-हा-र में पं-चा-य-ती रा-ज सं-स्था-ओं में म-हि-ला-ओं को प-चा-स प्र-ति-श-त आ-र-क्ष-ण"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch4', 'क्षैतिज सत्ता वितरण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सत्ता के क्षैतिज वितरण की सटीक परिभाषा सजाएँ:',
    'Arrange the exact definition of horizontal power distribution:',
    NULL, NULL,
    '"विधायिका कार्यपालिका और न्यायपालिका" के बीच शक्ति का बँटवारा क्षैतिज वितरण है।', 'Power shared among Legislature, Executive, and Judiciary is horizontal sharing.',
    'विधायिका, कार्यपालिका और न्यायपालिका के बीच सत्ता का विभाजन क्षैतिज वितरण कहलाता है।', 'Division of power among Legislature, Executive, and Judiciary is called horizontal distribution.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सत्ता के क्षैतिज वितरण का मानक वाक्य बनाएँ",
  "prompt_en": "Build the standard sentence defining horizontal power sharing",
  "grammar_formula": "तीन अंग (विधायिका, कार्यपालिका, न्यायपालिका) + सत्ता का विभाजन + क्षैतिज वितरण",
  "tokens": [
    "विधायिका",
    "कार्यपालिका और",
    "न्यायपालिका के बीच",
    "सत्ता का विभाजन",
    "क्षैतिज वितरण",
    "कहलाता है"
  ],
  "distractors": [
    "ऊर्ध्वाधर वितरण",
    "एकात्मक शासन"
  ],
  "correct_sentence": "विधायिका कार्यपालिका और न्यायपालिका के बीच सत्ता का विभाजन क्षैतिज वितरण कहलाता है",
  "pronunciation_hi": "वि-धा-यि-का का-र्य-पा-लि-का औ-र न्या-य-पा-लि-का के बी-च क्षै-ति-ज वि-त-र-ण"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch4', 'ग्राम कचहरी व्यावहारिक प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'बिहार के एक गाँव में 6,000 रुपये के मेड़-विवाद को बिना महँगे मुकदमे के गाँव में ही सुलझाने हेतु किसके पास जाना चाहिए?',
    'In a Bihar village, where should two farmers go to resolve a Rs. 6,000 boundary dispute locally without expensive court fees?',
    NULL, NULL,
    'बिहार में 10,000 रुपये तक के दीवानी मामलों के लिए गठित स्थानीय न्यायिक संस्था याद करें।', 'Recall Bihar’s village-level judicial body handling civil cases up to Rs. 10,000.',
    'बिहार पंचायती राज अधिनियम 2006 के तहत ग्राम कचहरी (प्रमुख: सरपंच) 10,000 रुपये तक के दीवानी विवादों का सुलह-समझौते से त्वरित निपटारा करती है।', 'Under Bihar Act 2006, the Gram Kachahari headed by the Sarpanch settles minor civil disputes up to Rs. 10,000.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "ग्रामीण बिहार परिस्थिति: स्थानीय विवाद का लोकतांत्रिक समाधान",
  "scene_title_en": "Rural Bihar Case: Grassroots Dispute Resolution",
  "prompt_hi": "दो किसानों के बीच 6,000 रुपये के भूमि-मेड़ विवाद के लिए सबसे उपयुक्त संवैधानिक मंच चुनें:",
  "prompt_en": "Choose the most appropriate local statutory forum for a Rs. 6,000 village dispute:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "ग्राम कचहरी (सरपंच के समक्ष) — 10,000 रुपये तक के दीवानी मामलों के सुलह-समझौते हेतु अधिकृत स्थानीय न्यायपीठ",
      "label_en": "Gram Kachahari (before the Sarpanch) — authorized for civil disputes up to Rs. 10,000"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "सीधे भारत का सर्वोच्च न्यायालय (नई दिल्ली) क्योंकि सभी भूमि विवाद केवल वहीं सुने जाते हैं",
      "label_en": "Directly to the Supreme Court of India in New Delhi"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "पटना नगर निगम के महापौर के पास क्योंकि महापौर पूरे बिहार के गाँवों के न्यायाधीश होते हैं",
      "label_en": "Mayor of Patna Municipal Corporation as village judge"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "राज्य निर्वाचन आयोग के पास क्योंकि आयोग जमीन से जुड़े हर विवाद का फैसला करता है",
      "label_en": "State Election Commission for land dispute settlement"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch4', 'महिला आरक्षण MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बिहार में पंचायती राज संस्थाओं में महिलाओं के लिए कितने प्रतिशत सीटें आरक्षित हैं?',
    'What percentage of seats are reserved for women in Panchayati Raj institutions in Bihar?',
    $json$[{"key":"A","text_hi":"33 प्रतिशत","text_en":"33 percent"},{"key":"B","text_hi":"50 प्रतिशत","text_en":"50 percent"},{"key":"C","text_hi":"25 प्रतिशत","text_en":"25 percent"},{"key":"D","text_hi":"40 प्रतिशत","text_en":"40 percent"}]$json$::jsonb, 'B',
    'बिहार 2006 में आधी आबादी को आधा प्रतिनिधित्व देने वाला देश का पहला राज्य बना।', 'Bihar became India’s first state in 2006 to reserve half the Panchayat seats for women.',
    'बिहार पंचायती राज अधिनियम 2006 द्वारा महिलाओं को पंचायतों के सभी स्तरों पर 50 प्रतिशत आरक्षण दिया गया है।', 'The Bihar Panchayati Raj Act 2006 reserves 50% of seats for women across all tiers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch4', 'प्रथम पंचायती राज MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'भारत में पंचायती राज व्यवस्था सर्वप्रथम किस राज्य में लागू की गई थी?',
    'In which Indian state was the Panchayati Raj system first implemented?',
    $json$[{"key":"A","text_hi":"राजस्थान","text_en":"Rajasthan"},{"key":"B","text_hi":"बिहार","text_en":"Bihar"},{"key":"C","text_hi":"उत्तर प्रदेश","text_en":"Uttar Pradesh"},{"key":"D","text_hi":"मध्य प्रदेश","text_en":"Madhya Pradesh"}]$json$::jsonb, 'A',
    '2 अक्टूबर 1959 को नागौर जिले से पंडित नेहरू ने इसका शुभारंभ किया था।', 'Launched on 2 October 1959 in Nagaur district.',
    'बलवंत राय मेहता समिति की अनुशंसा पर सर्वप्रथम राजस्थान के नागौर जिले में 2 अक्टूबर 1959 को पंचायती राज लागू हुआ।', 'Panchayati Raj began in Nagaur, Rajasthan on 2 October 1959.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch4', 'समवर्ती सूची MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारतीय संविधान में "शिक्षा" और "वन" को किस सूची में रखा गया है?',
    'In which constitutional list are "Education" and "Forests" placed in India?',
    $json$[{"key":"A","text_hi":"संघ सूची","text_en":"Union List"},{"key":"B","text_hi":"राज्य सूची","text_en":"State List"},{"key":"C","text_hi":"समवर्ती सूची","text_en":"Concurrent List"},{"key":"D","text_hi":"अवशिष्ट सूची","text_en":"Residuary List"}]$json$::jsonb, 'C',
    'इस सूची पर केंद्र और राज्य दोनों सरकारें कानून बना सकती हैं।', 'Both Central and State governments can legislate on this list.',
    'शिक्षा और वन समवर्ती सूची के विषय हैं, जिन पर केंद्र और राज्य दोनों कानून बना सकते हैं।', 'Education and Forests lie in the Concurrent List.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch4', 'पटना नगर निगम MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'पटना नगर निगम के निर्वाचित प्रधान को क्या कहा जाता है?',
    'What is the elected head of the Patna Municipal Corporation called?',
    $json$[{"key":"A","text_hi":"मुखिया","text_en":"Mukhiya"},{"key":"B","text_hi":"सरपंच","text_en":"Sarpanch"},{"key":"C","text_hi":"प्रमुख","text_en":"Pramukh"},{"key":"D","text_hi":"महापौर (मेयर)","text_en":"Mayor (Mahapaur)"}]$json$::jsonb, 'D',
    'बड़े महानगर के नगर निगम का प्रथम नागरिक।', 'The first citizen of a Municipal Corporation.',
    'पटना नगर निगम (स्थापना 1952) के निर्वाचित प्रमुख को महापौर (मेयर) कहा जाता है।', 'The elected head of a Municipal Corporation is the Mayor (Mahapaur).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch4', 'ग्राम पंचायत सचिव MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'बिहार में ग्राम पंचायत का सरकारी सचिव कौन होता है?',
    'Who serves as the official government secretary of a Gram Panchayat in Bihar?',
    $json$[{"key":"A","text_hi":"पंचायत सचिव (पंचायत सेवक)","text_en":"Panchayat Secretary (Panchayat Sevak)"},{"key":"B","text_hi":"उप-मुखिया","text_en":"Up-Mukhiya"},{"key":"C","text_hi":"सरपंच","text_en":"Sarpanch"},{"key":"D","text_hi":"दलपति","text_en":"Dalpati"}]$json$::jsonb, 'A',
    'यह राज्य सरकार द्वारा नियुक्त कर्मचारी होता है जो पंचायत का लेखा-जोखा रखता है।', 'State-appointed official maintaining Panchayat records and accounts.',
    'ग्राम पंचायत का सरकारी सचिव पंचायत सेवक (पंचायत सचिव) होता है, जिसकी नियुक्ति राज्य सरकार करती है।', 'The Panchayat Secretary (Sevak) is appointed by the state government as official secretary.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch4', 'Exam Pool: प्रथम नगर निगम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारत में सर्वप्रथम नगर निगम की स्थापना किस शहर में की गई थी?',
    'In which city was India’s first Municipal Corporation established?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"मद्रास (चेन्नई)","text_en":"Madras (Chennai)"},{"key":"C","text_hi":"कोलकाता","text_en":"Kolkata"},{"key":"D","text_hi":"मुंबई","text_en":"Mumbai"}]$json$::jsonb, 'B',
    'इसकी स्थापना 1688 ई. में दक्षिण भारत के एक प्रमुख बंदरगाह शहर में हुई थी।', 'Established in 1688 in a major South Indian coastal city.',
    'भारत का पहला नगर निगम 1688 ई. में मद्रास (वर्तमान चेन्नई) में स्थापित हुआ था।', 'India’s first Municipal Corporation was set up in Madras (Chennai) in 1688.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch4', 'Exam Pool: 73वाँ संविधान संशोधन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'भारतीय संविधान के 73वें संशोधन का संबंध निम्नलिखित में किससे है?',
    'The 73rd Constitutional Amendment of India is directly related to which institution?',
    $json$[{"key":"A","text_hi":"उच्च न्यायालय","text_en":"High Courts"},{"key":"B","text_hi":"नगर निगम","text_en":"Municipal Corporations"},{"key":"C","text_hi":"पंचायती राज व्यवस्था","text_en":"Panchayati Raj System"},{"key":"D","text_hi":"राष्ट्रपति चुनाव","text_en":"Presidential Election"}]$json$::jsonb, 'C',
    'इसने 11वीं अनुसूची जोड़कर ग्रामीण स्थानीय स्वशासन को संवैधानिक दर्जा दिया।', 'Added the 11th Schedule to grant constitutional status to rural self-government.',
    '73वाँ संविधान संशोधन (1992) पंचायती राज व्यवस्था (ग्रामीण स्वशासन) से संबंधित है।', 'The 73rd Amendment (1992) constitutionalized rural Panchayati Raj institutions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch4', 'Exam Pool: श्रीलंका 1956 कानून', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    '1956 में श्रीलंका में किस भाषा को एकमात्र राजभाषा घोषित किया गया था, जिससे गृहयुद्ध की नींव पड़ी?',
    'Which language was declared the sole official language of Sri Lanka in 1956, triggering ethnic conflict?',
    $json$[{"key":"A","text_hi":"तमिल","text_en":"Tamil"},{"key":"B","text_hi":"अंग्रेज़ी","text_en":"English"},{"key":"C","text_hi":"डच","text_en":"Dutch"},{"key":"D","text_hi":"सिंहली","text_en":"Sinhala"}]$json$::jsonb, 'D',
    'श्रीलंका के 74% बहुसंख्यक समुदाय की भाषा याद करें।', 'Recall the language of Sri Lanka’s 74% majority community.',
    '1956 के अधिनियम से सिंहली को एकमात्र राजभाषा बना दिया गया, जिससे तमिल समुदाय में अलगाव और गृहयुद्ध पैदा हुआ।', 'The 1956 Act made Sinhala the sole official language, alienating Sri Lankan Tamils.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch4', 'लघु उत्तरीय: ग्राम कचहरी (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'बिहार में "ग्राम कचहरी" क्या है? इसके दो प्रमुख कार्य लिखें।',
    'What is a "Gram Kachahari" in Bihar? Mention two of its main functions.',
    NULL, NULL,
    'सरपंच, पंच, 10,000 रुपये तक के दीवानी मामले और आपसी समझौता लिखें।', 'Mention Sarpanch, Panch, civil disputes up to Rs. 10,000, and amicable settlement.',
    NULL, NULL,
    'बिहार पंचायती राज अधिनियम 2006 के अंतर्गत प्रत्येक ग्राम पंचायत में ग्रामीणों को सस्ता और त्वरित न्याय देने हेतु स्थापित स्थानीय न्यायपालिका को **ग्राम कचहरी** कहते हैं। इसका निर्वाचित प्रमुख **सरपंच** होता है।
1. **दीवानी मामलों का निपटारा:** यह 10,000 रुपये तक के भूमि, संपत्ति या लेन-देन विवादों को सुलझाती है।
2. **सुलह-समझौता व सामान्य फौजदारी मामले:** यह छोटे झगड़ों का आपसी समझौते से शांतिपूर्ण समाधान करती है ताकि ग्रामीणों को शहर की कचहरी के खर्च से बचाया जा सके।', 'Under the Bihar Panchayati Raj Act 2006, a **Gram Kachahari** is the village-level local court headed by the directly elected **Sarpanch**.
1. **Minor Civil Disputes:** Settles property or money claims up to Rs. 10,000 locally.
2. **Conciliation & Petty Criminal Cases:** Resolves minor village disputes peacefully through compromise, saving villagers expensive litigation.',
    $json$[{"cue_hi":"बिहार अधिनियम 2006 · प्रमुख: सरपंच + पंच","cue_en":"Bihar Act 2006 · Head: Sarpanch"},{"cue_hi":"10,000 रुपये तक दीवानी व सामान्य फौजदारी समझौता","cue_en":"Civil claims up to Rs. 10,000 & conciliation"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ग्राम कचहरी की परिभाषा व प्रमुख (सरपंच) का सही उल्लेख","criterion_en":"Defines Gram Kachahari and names Sarpanch as head"},{"step_no":2,"marks":1,"criterion_hi":"दो प्रमुख कार्य (दीवानी सीमा व सुलह-समझौता) स्पष्ट लिखने पर","criterion_en":"Lists two accurate functions (civil limit & conciliation)"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0004-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch4', 'दीर्घ उत्तरीय: बिहार पंचायती राज (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'बिहार में पंचायती राज व्यवस्था की त्रि-स्तरीय संरचना तथा इसकी प्रमुख विशेषताओं का सविस्तार वर्णन करें।',
    'Describe in detail the three-tier structure and key features of the Panchayati Raj system in Bihar.',
    NULL, NULL,
    '73वाँ संशोधन, बिहार अधिनियम 2006, तीनों स्तर (ग्राम पंचायत, पंचायत समिति, जिला परिषद्) व 50% महिला आरक्षण लिखें।', 'Cover 73rd Amendment, Bihar Act 2006, all 3 tiers, and 50% women reservation.',
    NULL, NULL,
    'भारतीय संविधान के **73वें संशोधन (1992)** तथा **बिहार पंचायती राज अधिनियम 2006** के अंतर्गत बिहार में लोकतांत्रिक विकेंद्रीकरण हेतु **त्रि-स्तरीय पंचायती राज व्यवस्था** लागू है:

1. **ग्राम पंचायत (प्रथम स्तर — ग्राम स्तर):** लगभग 7,000 की आबादी पर गठित होती है। इसके निर्वाचित प्रमुख **मुखिया** होते हैं और सरकारी सचिव पंचायत सेवक होता है। ग्राम सभा इसकी विधायिका तथा **ग्राम कचहरी (सरपंच)** इसका न्यायिक अंग है।
2. **पंचायत समिति (द्वितीय स्तर — प्रखण्ड स्तर):** प्रखण्ड स्तर पर लगभग 5,000 की आबादी पर एक सदस्य चुना जाता है। इसका अध्यक्ष **प्रखण्ड प्रमुख** और पदेन सचिव **प्रखण्ड विकास पदाधिकारी (BDO)** होता है।
3. **जिला परिषद् (तृतीय स्तर — जिला स्तर):** यह शीर्ष इकाई है, जहाँ 50,000 की आबादी पर एक सदस्य चुना जाता है। इसका निर्वाचित प्रमुख **अध्यक्ष** तथा कार्यपालक पदाधिकारी **उप विकास आयुक्त (DDC)** होता है।
4. **प्रमुख विशेषताएँ:** बिहार महिलाओं को **50% आरक्षण** देने वाला देश का पहला राज्य है; प्रत्येक स्तर का कार्यकाल **5 वर्ष** है और चुनाव **राज्य निर्वाचन आयोग** द्वारा कराए जाते हैं।', 'Guided by the **73rd Constitutional Amendment (1992)** and the **Bihar Panchayati Raj Act 2006**, Bihar operates a robust **Three-Tier Panchayati Raj System**:

1. **Gram Panchayat (Village Tier):** Formed for ~7,000 population; headed by the directly elected **Mukhiya** with the Panchayat Secretary as official clerk. Includes the **Gram Sabha** (legislature) and **Gram Kachahari** headed by the **Sarpanch**.
2. **Panchayat Samiti (Block Tier):** Coordinates block development; headed by the **Pramukh**, with the **BDO** serving as ex-officio secretary.
3. **Zila Parishad (District Tier):** Apex district body electing 1 member per 50,000 people; led by the **Chairperson**, with the **DDC** as chief executive officer.
4. **Key Highlights:** Bihar pioneered **50% reservation for women**, maintains a fixed **5-year tenure**, and holds regular elections via the **State Election Commission**.',
    $json$[{"cue_hi":"73वाँ संशोधन (1992) + बिहार अधिनियम 2006","cue_en":"73rd Amendment + Bihar Act 2006"},{"cue_hi":"स्तर 1: ग्राम पंचायत (मुखिया) + ग्राम कचहरी (सरपंच)","cue_en":"Tier 1: Gram Panchayat & Gram Kachahari"},{"cue_hi":"स्तर 2: पंचायत समिति (प्रमुख/BDO) · स्तर 3: जिला परिषद् (अध्यक्ष/DDC)","cue_en":"Tier 2: Samiti (BDO) · Tier 3: Zila Parishad (DDC)"},{"cue_hi":"50% महिला आरक्षण + 5 वर्ष कार्यकाल","cue_en":"50% women quota + 5-year term"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"73वें संशोधन व बिहार पंचायती राज अधिनियम 2006 की भूमिका","criterion_en":"Introduces 73rd Amendment and Bihar Act 2006"},{"step_no":2,"marks":1.5,"criterion_hi":"ग्राम पंचायत (मुखिया, ग्राम सभा, ग्राम कचहरी) का सटीक वर्णन","criterion_en":"Details Gram Panchayat, Mukhiya, and Gram Kachahari"},{"step_no":3,"marks":1.5,"criterion_hi":"पंचायत समिति (प्रमुख/BDO) व जिला परिषद् (अध्यक्ष/DDC) का विवरण","criterion_en":"Explains Panchayat Samiti and Zila Parishad tiers"},{"step_no":4,"marks":1,"criterion_hi":"50% महिला आरक्षण, 5-वर्षीय कार्यकाल व निष्कर्ष","criterion_en":"Highlights 50% women quota, 5-year term, and conclusion"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-SST-CH5 — Economy & History of Bihar’s Development
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: अर्थव्यवस्था एवं बिहार के विकास का इतिहास",
  "title_en": "30-Second Mindmap: Economy & Bihar’s Development",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst5-root",
    "label_hi": "अर्थव्यवस्था व बिहार का विकास",
    "label_en": "Economy & Bihar Development",
    "subtitle_hi": "हमारी अर्थव्यवस्था-2 · पाठ 1 · बिहार बोर्ड 7 अंक",
    "subtitle_en": "Our Economy-2 · Ch 1 · BSEB 7 Marks"
  },
  "branches": [
    {
      "id": "sst5-b1",
      "label_hi": "1. अर्थव्यवस्था के 3 क्षेत्र व 3 प्रकार",
      "label_en": "1. Three Sectors & Three Types",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst5-b1a",
          "label_hi": "प्राथमिक (कृषि), द्वितीयक (उद्योग), तृतीयक (सेवा — बैंकिंग, परिवहन, शिक्षा)",
          "label_en": "Primary (Agri), Secondary (Industry), Tertiary (Services)"
        },
        {
          "id": "sst5-b1b",
          "label_hi": "पूँजीवादी (अमेरिका), समाजवादी (चीन/क्यूबा), मिश्रित (भारत)",
          "label_en": "Capitalist (USA), Socialist (Cuba), Mixed Economy (India)"
        }
      ]
    },
    {
      "id": "sst5-b2",
      "label_hi": "2. आर्थिक नियोजन एवं संस्थाएँ",
      "label_en": "2. Planning & Institutions",
      "color": "#059669",
      "children": [
        {
          "id": "sst5-b2a",
          "label_hi": "योजना आयोग (15 मार्च 1950) -> नीति आयोग (1 जनवरी 2015), पदेन अध्यक्ष = प्रधानमंत्री",
          "label_en": "Planning Commission (1950) -> NITI Aayog (1 Jan 2015), Chair = PM"
        },
        {
          "id": "sst5-b2b",
          "label_hi": "राष्ट्रीय विकास परिषद् (NDC): 6 अगस्त 1952 · प्रथम पंचवर्षीय योजना: 1951–56",
          "label_en": "NDC: 6 Aug 1952 · First Five-Year Plan: 1951–56"
        }
      ]
    },
    {
      "id": "sst5-b3",
      "label_hi": "3. विकास के आधुनिक मानक",
      "label_en": "3. Modern Development Benchmarks",
      "color": "#D97706",
      "children": [
        {
          "id": "sst5-b3a",
          "label_hi": "सतत विकास (भावी पीढ़ी के हितों की रक्षा) व समावेशी विकास (सभी वर्गों का कल्याण)",
          "label_en": "Sustainable Development & Inclusive Development"
        },
        {
          "id": "sst5-b3b",
          "label_hi": "मानव विकास सूचकांक (HDI — UNDP): जीवन प्रत्याशा + शिक्षा + प्रति व्यक्ति आय",
          "label_en": "HDI (UNDP): Life Expectancy + Education + Per Capita Income"
        }
      ]
    },
    {
      "id": "sst5-b4",
      "label_hi": "4. बिहार का पिछड़ापन व उपाय",
      "label_en": "4. Bihar’s Backwardness & Remedies",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst5-b4a",
          "label_hi": "कारण: जनसंख्या वृद्धि, कृषि निर्भरता, कोसी बाढ़ व दक्षिण सुखाड़, औद्योगिक कमी",
          "label_en": "Causes: Population growth, farm dependence, floods/droughts, low industry"
        },
        {
          "id": "sst5-b4b",
          "label_hi": "डॉ. कलाम: \"बिहार के विकास के बिना भारत का विकास संभव नहीं\" · BIMARU राज्य",
          "label_en": "Dr. Kalam: \"India’s development is impossible without Bihar’s development\""
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst5-sec1",
    "order": 1,
    "heading_hi": "1. अर्थव्यवस्था की संरचना (तीन क्षेत्र) एवं अर्थव्यवस्था के प्रकार",
    "heading_en": "1. Structure of an Economy (3 Sectors) & Types of Economies",
    "analogy_hi": "एक पैकेट बिस्कुट की यात्रा देखें: (1) बक्सर के खेत में किसान गेहूँ उगाता है — यह **प्राथमिक क्षेत्र** है; (2) पटना के कारखाने में उस गेहूँ से बिस्कुट बनता है — यह **द्वितीयक क्षेत्र** है; (3) ट्रक, दुकानदार और बैंक उस बिस्कुट को आप तक पहुँचाते हैं — यह **तृतीयक (सेवा) क्षेत्र** है!",
    "analogy_en": "Trace a single biscuit packet in Bihar: (1) a Buxar farmer grows wheat (**Primary Sector**); (2) a Patna bakery turns wheat into biscuits (**Secondary Sector**); (3) trucks, shops, and banks deliver and finance it (**Tertiary / Service Sector**)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अर्थव्यवस्था के तीन क्षेत्र एवं तीन प्रमुख प्रकार (100% बोर्ड सारणी)",
      "title_en": "Three Sectors & Three Types of Economy (Board Master Chart)",
      "headers_hi": [
        "वर्ग / नाम",
        "अन्य नाम / स्वामित्व",
        "प्रमुख उदाहरण"
      ],
      "headers_en": [
        "Category / Name",
        "Alias / Ownership",
        "Key Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्राथमिक क्षेत्र (Primary)",
            "कृषि क्षेत्र (प्रकृति से सीधा संबंध)",
            "कृषि, पशुपालन, मत्स्य पालन, वानिकी, खनन"
          ],
          "cells_en": [
            "Primary Sector",
            "Agricultural Sector (nature-based)",
            "Farming, dairy, fisheries, forestry, mining"
          ]
        },
        {
          "cells_hi": [
            "द्वितीयक क्षेत्र (Secondary)",
            "औद्योगिक क्षेत्र (विनिर्माण)",
            "चीनी मिल, कपड़ा, इस्पात, निर्माण, बिजली-गैस"
          ],
          "cells_en": [
            "Secondary Sector",
            "Industrial / Manufacturing Sector",
            "Sugar mills, textiles, steel, construction"
          ]
        },
        {
          "cells_hi": [
            "तृतीयक क्षेत्र (Tertiary)",
            "सेवा क्षेत्र (सर्वाधिक GDP हिस्सा)",
            "बैंकिंग, परिवहन, संचार, शिक्षा, स्वास्थ्य, व्यापार"
          ],
          "cells_en": [
            "Tertiary Sector",
            "Service Sector (largest GDP share)",
            "Banking, transport, telecom, education, health"
          ]
        },
        {
          "cells_hi": [
            "पूँजीवादी अर्थव्यवस्था",
            "निजी स्वामित्व · लाभ का उद्देश्य",
            "अमेरिका, जापान, ऑस्ट्रेलिया"
          ],
          "cells_en": [
            "Capitalist Economy",
            "Private ownership · Profit motive",
            "USA, Japan, Australia"
          ]
        },
        {
          "cells_hi": [
            "समाजवादी अर्थव्यवस्था",
            "सरकारी स्वामित्व · सामाजिक कल्याण",
            "क्यूबा, पूर्व सोवियत संघ, चीन (ऐतिहासिक)"
          ],
          "cells_en": [
            "Socialist Economy",
            "State ownership · Social welfare",
            "Cuba, former USSR, China (traditional)"
          ]
        },
        {
          "cells_hi": [
            "मिश्रित अर्थव्यवस्था",
            "निजी + सरकारी दोनों का सह-अस्तित्व",
            "भारत (1947 के बाद से अपनाया गया)"
          ],
          "cells_en": [
            "Mixed Economy",
            "Co-existence of private & public sectors",
            "India (adopted since Independence)"
          ]
        }
      ]
    },
    "concept_md_hi": "### अर्थव्यवस्था क्या है?\n- **आर्थर लेविस के अनुसार:** अर्थव्यवस्था का अर्थ किसी राष्ट्र के संपूर्ण व्यवहार से होता है, जिसके आधार पर मानवीय आवश्यकताओं की संतुष्टि के लिए वह अपने संसाधनों का प्रयोग करता है।\n- सरल शब्दों में, **अर्थव्यवस्था आजीविका अर्जन की एक प्रणाली है**, जो समाज की सभी आर्थिक क्रियाओं (उत्पादन, उपभोग, विनिमय और वितरण) का संपादन करती है।\n\n### अंग्रेजों का उपनिवेशवाद और \"फूट डालो और शासन करो\"\n- अंग्रेजों ने भारत को लगभग **200 वर्षों** तक अपना उपनिवेश बनाए रखा। भारत को कच्चे माल (नील, कपास) का निर्यातक और ब्रिटिश कारखानों के तैयार माल का बाजार बना दिया गया, जिससे भारतीय कुटीर उद्योग नष्ट हो गए।",
    "concept_md_en": "### What Is an Economy?\n- An **economy** is a system of livelihood and resource organization through which society conducts production, exchange, distribution, and consumption to satisfy human wants.\n- **India as a Mixed Economy:** Combines government planning and public welfare enterprises (Railways, public schools) alongside private businesses and farmers.\n- **Colonial Drain:** Over nearly 200 years of British rule, India was reduced to a supplier of raw materials and buyer of finished British goods, crippling traditional crafts.",
    "exam_tip_hi": "बोर्ड में सबसे ज्यादा दोहराया जाने वाला OMR प्रश्न: **\"निम्न में किसे प्राथमिक क्षेत्र कहा जाता है?\" -> कृषि क्षेत्र**; और **\"भारत में किस प्रकार की अर्थव्यवस्था है?\" -> मिश्रित अर्थव्यवस्था**!",
    "exam_tip_en": "Guaranteed OMR pair: **Primary Sector = Agricultural Sector**; **India’s economy type = Mixed Economy**!",
    "glossary_terms": [
      {
        "term_hi": "मिश्रित अर्थव्यवस्था",
        "term_en": "Mixed Economy",
        "pronunciation_hi": "मि-श्रि-त अ-र्थ-व्य-व-स्था",
        "definition_hi": "ऐसी अर्थव्यवस्था जहाँ उत्पादन के साधनों पर सरकार और निजी व्यक्तियों दोनों का स्वामित्व होता है (जैसे भारत)।",
        "definition_en": "An economy combining both public (government) and private enterprise ownership, as in India."
      },
      {
        "term_hi": "उपनिवेश",
        "term_en": "Colony",
        "pronunciation_hi": "उ-प-नि-वे-श",
        "definition_hi": "जब कोई शक्तिशाली राष्ट्र किसी कमजोर देश पर राजनीतिक व आर्थिक नियंत्रण स्थापित कर उसका शोषण करता है।",
        "definition_en": "A territory under the political and economic domination of a foreign power."
      }
    ],
    "quick_check": {
      "q_hi": "बैंकिंग, परिवहन और संचार अर्थव्यवस्था के किस क्षेत्र के अंतर्गत आते हैं?",
      "q_en": "Banking, transport, and communication belong to which sector of the economy?",
      "answer_hi": "**तृतीयक क्षेत्र (सेवा क्षेत्र)**।",
      "answer_en": "**Tertiary Sector (Service Sector)**."
    }
  },
  {
    "id": "sst5-sec2",
    "order": 2,
    "heading_hi": "2. भारत में आर्थिक नियोजन: योजना आयोग से नीति आयोग तक",
    "heading_en": "2. Economic Planning in India: From Planning Commission to NITI Aayog",
    "analogy_hi": "जैसे कोई किसान फसल बोने से पहले तय करता है कि कितने बीघे में धान, कितने में गेहूँ और कितने में सब्जी लगानी है तथा सिंचाई का खर्च कहाँ से आएगा, वैसे ही देश के सीमित संसाधनों को प्राथमिकता के आधार पर अगले 5 वर्षों के लिए बाँटना **आर्थिक नियोजन (Economic Planning)** कहलाता है।",
    "analogy_en": "Just as a smart farmer allocates land, seeds, and irrigation budgets before sowing, allocating national resources systematically toward priority goals is **Economic Planning**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारत में आर्थिक नियोजन एवं विकास संस्थाओं की समय-रेखा (1950–2015)",
      "title_en": "Timeline of Economic Planning & Development Bodies in India (1950–2015)",
      "caption_hi": "हर एक तिथि BSEB वस्तुनिष्ठ परीक्षा में पूछी जा चुकी है",
      "caption_en": "Every single milestone below is a verified BSEB OMR favorite",
      "events": [
        {
          "year": "15 मार्च 1950",
          "title_hi": "योजना आयोग (Planning Commission) का गठन",
          "title_en": "Planning Commission Formed",
          "detail_hi": "पदेन अध्यक्ष = भारत के प्रधानमंत्री (प्रथम अध्यक्ष: पं. जवाहरलाल नेहरू)। कुल 8 सदस्य।",
          "detail_en": "Ex-officio Chair = Prime Minister (First Chair: Pt. Jawaharlal Nehru).",
          "highlight": true
        },
        {
          "year": "1 अप्रैल 1951",
          "title_hi": "प्रथम पंचवर्षीय योजना प्रारंभ (1951–1956)",
          "title_en": "First Five-Year Plan Launched (1951–56)",
          "detail_hi": "कृषि, सिंचाई और भाखड़ा-नांगल, दामोदर घाटी जैसी परियोजनाओं पर मुख्य बल।",
          "detail_en": "Focused on agriculture, irrigation, and multipurpose river projects."
        },
        {
          "year": "6 अगस्त 1952",
          "title_hi": "राष्ट्रीय विकास परिषद् (NDC) का गठन",
          "title_en": "National Development Council (NDC) Formed",
          "detail_hi": "सभी राज्यों के मुख्यमंत्री इसके पदेन सदस्य; पंचवर्षीय योजनाओं को अंतिम स्वीकृति देती थी।",
          "detail_en": "Included all State Chief Ministers to approve Five-Year Plans.",
          "highlight": true
        },
        {
          "year": "1987",
          "title_hi": "ब्रंटलैंड आयोग: सतत विकास (Sustainable Development)",
          "title_en": "Brundtland Commission: Sustainable Development",
          "detail_hi": "\"हमारा साझा भविष्य\" रिपोर्ट में भावी पीढ़ी की आवश्यकताओं से समझौता किए बिना विकास पर बल।",
          "detail_en": "Defined development meeting present needs without compromising future generations."
        },
        {
          "year": "1990",
          "title_hi": "मानव विकास सूचकांक (HDI) की शुरुआत",
          "title_en": "Human Development Index (HDI) Launched",
          "detail_hi": "UNDP द्वारा पाकिस्तानी अर्थशास्त्री महबूब-उल-हक के निर्देशन में तैयार (3 सूचक: स्वास्थ्य, शिक्षा, आय)।",
          "detail_en": "Created by UNDP under Mahbub ul Haq (3 pillars: health, education, income)."
        },
        {
          "year": "1 जनवरी 2015",
          "title_hi": "नीति आयोग (NITI Aayog) की स्थापना",
          "title_en": "NITI Aayog Replaced Planning Commission",
          "detail_hi": "National Institution for Transforming India — सहकारी संघवाद पर आधारित थिंक-टैंक; पदेन अध्यक्ष = प्रधानमंत्री।",
          "detail_en": "Policy think-tank anchored in cooperative federalism; chaired by the PM.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### मानव विकास सूचकांक (HDI) के तीन स्तंभ\nसंयुक्त राष्ट्र विकास कार्यक्रम (UNDP) प्रतिवर्ष मानव विकास रिपोर्ट जारी करता है। इसके तीन मुख्य सूचक हैं:\n1. **जीवन आशा (Life Expectancy / स्वास्थ्य):** जन्म के समय औसत आयु।\n2. **शिक्षा प्राप्ति (Education):** साक्षरता दर एवं विद्यालय नामांकन।\n3. **जीवन स्तर (Standard of Living):** प्रति व्यक्ति आय (Per Capita Income)।\n- भारत में राज्यों की तुलना में **केरल** मानव विकास सूचकांक में शीर्ष स्थान पर है क्योंकि वहाँ साक्षरता व स्वास्थ्य सुविधाएँ श्रेष्ठ हैं।\n\n### राष्ट्रीय विकास परिषद् (NDC) की भूमिका\n- 6 अगस्त 1952 को गठित इस परिषद् में केंद्र और सभी राज्यों के मुख्यमंत्री शामिल होते थे ताकि योजनाओं के निर्माण में राज्यों की भागीदारी सुनिश्चित हो सके।",
    "concept_md_en": "### Three Pillars of Human Development Index (HDI)\nPublished annually by **UNDP**, HDI evaluates human progress beyond mere money using 3 indicators:\n1. **Life Expectancy (Health)**\n2. **Educational Attainment (Literacy & Schooling)**\n3. **Standard of Living (Per Capita Income)**\n- Among Indian states, **Kerala** consistently ranks highest on HDI due to strong literacy and healthcare.\n\n### Planning Commission to NITI Aayog\n- India completed **12 Five-Year Plans** (the 12th ran 2012–2017). On **1 January 2015**, **NITI Aayog** replaced the Planning Commission to promote cooperative federalism.",
    "exam_tip_hi": "तिथियाँ रट लें: **योजना आयोग = 15 मार्च 1950**, **NDC = 6 अगस्त 1952**, **नीति आयोग = 1 जनवरी 2015**। तीनों के पदेन अध्यक्ष **प्रधानमंत्री** होते हैं!",
    "exam_tip_en": "Lock these dates: **Planning Commission = 15 Mar 1950**, **NDC = 6 Aug 1952**, **NITI Aayog = 1 Jan 2015** — all chaired ex-officio by the **Prime Minister**!",
    "glossary_terms": [
      {
        "term_hi": "आर्थिक नियोजन",
        "term_en": "Economic Planning",
        "pronunciation_hi": "आ-र्थि-क नि-यो-ज-न",
        "definition_hi": "राष्ट्र की प्राथमिकताओं के अनुसार देश के संसाधनों का विभिन्न विकासात्मक क्रियाओं में सुनियोजित उपयोग।",
        "definition_en": "Planned utilization of national resources across priority development activities."
      },
      {
        "term_hi": "मानव विकास सूचकांक (HDI)",
        "term_en": "Human Development Index",
        "pronunciation_hi": "मा-न-व वि-का-स सू-च-कां-क",
        "definition_hi": "स्वास्थ्य (जीवन प्रत्याशा), शिक्षा और प्रति व्यक्ति आय का औसत सूचकांक जिसे UNDP जारी करता है।",
        "definition_en": "Composite UNDP index combining life expectancy, education, and per capita income."
      }
    ],
    "quick_check": {
      "q_hi": "योजना आयोग को भंग कर कौन-सा नया आयोग बनाया गया और इसकी स्थापना कब हुई?",
      "q_en": "Which body replaced the Planning Commission and on what exact date?",
      "answer_hi": "**नीति आयोग (NITI Aayog)** — स्थापना **1 जनवरी 2015**।",
      "answer_en": "**NITI Aayog**, established on **1 January 2015**."
    }
  },
  {
    "id": "sst5-sec3",
    "order": 3,
    "heading_hi": "3. आर्थिक वृद्धि बनाम आर्थिक विकास, सतत विकास एवं समावेशी विकास",
    "heading_en": "3. Economic Growth vs Development, Sustainable & Inclusive Development",
    "analogy_hi": "मान लीजिए किसी गाँव में केवल दो बड़े व्यापारियों की आमदनी बढ़ी, पर किसानों, मजदूरों, स्कूल और अस्पताल की हालत वैसी ही रही — तो आय बढ़ी है, पर सच्चा विकास नहीं हुआ। यदि सभी वर्गों का जीवन सुधरे तो वह **समावेशी विकास** है, और यदि भूजल व पेड़ों को बचाकर भावी पीढ़ी के लिए भी संसाधन सुरक्षित रखे जाएँ तो वह **सतत विकास** है।",
    "analogy_en": "If only two rich traders earn more while village schools, groundwater, and labourers stay neglected, income rose without true development. Lifting every community together is **Inclusive Development**, and protecting soil, water, and forests for future generations is **Sustainable Development**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "विकास की चार प्रमुख अवधारणाएँ (बोर्ड 2-अंकीय परिभाषा प्रवाह)",
      "title_en": "Four Core Concepts of Development (Board 2-Mark Concept Flow)",
      "direction": "LR",
      "steps": [
        {
          "id": "dev1",
          "label_hi": "आर्थिक वृद्धि (Growth)",
          "label_en": "Economic Growth",
          "detail_hi": "विकसित देशों में राष्ट्रीय आय की मात्रात्मक बढ़ोतरी",
          "detail_en": "Quantitative rise in output in developed nations",
          "accent": "slate"
        },
        {
          "id": "dev2",
          "label_hi": "आर्थिक विकास (Development)",
          "label_en": "Economic Development",
          "detail_hi": "विकासशील देशों में आय + शिक्षा, स्वास्थ्य व जीवन-स्तर सुधार",
          "detail_en": "Income + structural & quality-of-life gains in developing nations",
          "accent": "indigo"
        },
        {
          "id": "dev3",
          "label_hi": "समावेशी विकास (Inclusive)",
          "label_en": "Inclusive Development",
          "detail_hi": "समाज के अंतिम व्यक्ति व हर वर्ग को विकास का लाभ",
          "detail_en": "Ensuring every marginalized group shares growth benefits",
          "accent": "emerald"
        },
        {
          "id": "dev4",
          "label_hi": "सतत विकास (Sustainable)",
          "label_en": "Sustainable Development",
          "detail_hi": "पर्यावरण रक्षा + भावी पीढ़ी के संसाधनों की सुरक्षा",
          "detail_en": "Growth protecting environment & future generations",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "dev1",
          "to": "dev2",
          "label_hi": "गुणवत्ता जुड़े",
          "label_en": "Adds welfare"
        },
        {
          "from": "dev2",
          "to": "dev3",
          "label_hi": "सबका साथ",
          "label_en": "Adds equity"
        },
        {
          "from": "dev3",
          "to": "dev4",
          "label_hi": "भविष्य सुरक्षित",
          "label_en": "Adds ecology"
        }
      ]
    },
    "concept_md_hi": "### आर्थिक वृद्धि और आर्थिक विकास में अंतर (श्रीमती उर्सुला हिक्स व प्रो. मेयर)\n- **आर्थिक वृद्धि (Economic Growth):** इस शब्द का प्रयोग प्रायः **विकसित देशों** (जैसे अमेरिका, ब्रिटेन) में राष्ट्रीय आय की केवल संख्यात्मक वृद्धि के लिए किया जाता है।\n- **आर्थिक विकास (Economic Development):** इसका प्रयोग **विकासशील देशों** (जैसे भारत) में आय वृद्धि के साथ-साथ गरीबी उन्मूलन, शिक्षा, स्वास्थ्य और संरचनात्मक परिवर्तन के लिए किया जाता है।\n\n### राष्ट्रीय आय व प्रति व्यक्ति आय का प्रारंभिक सूत्र\n- **प्रति व्यक्ति आय (Per Capita Income)** = कुल राष्ट्रीय आय / देश की कुल जनसंख्या।\n- विश्व बैंक की विश्व विकास रिपोर्ट के अनुसार किसी देश के आर्थिक विकास की तुलना का सबसे सामान्य मापदंड **प्रति व्यक्ति आय** है।",
    "concept_md_en": "### Economic Growth vs Economic Development\n- **Economic Growth** (per Ursula Hicks): Used mainly for **developed nations**, measuring quantitative increases in national income.\n- **Economic Development**: Used for **developing nations** like India, capturing both higher income and qualitative gains in literacy, health, and infrastructure.\n\n### Key Measurement Indicator\n- **Per Capita Income (PCI)** = Total National Income / Total Population — widely used by the World Bank to compare countries.",
    "exam_tip_hi": "2-अंकीय बोर्ड प्रश्न में **\"समावेशी विकास\"** आए तो यह पंक्ति जरूर लिखें: *\"विकास की वह प्रक्रिया जिसमें समाज के किसी भी वर्ग (गरीब, दलित, महिला, किसान) को अछूता न छोड़ा जाए।\"*",
    "exam_tip_en": "For 2M answers on **Inclusive Development**, highlight that **no section of society is left untouched** by the fruits of progress.",
    "glossary_terms": [
      {
        "term_hi": "सतत विकास (धारणीय विकास)",
        "term_en": "Sustainable Development",
        "pronunciation_hi": "स-त-त वि-का-स",
        "definition_hi": "ऐसा विकास जो वर्तमान पीढ़ी की आवश्यकताएँ पूरी करे और भावी पीढ़ी के संसाधनों को भी सुरक्षित रखे।",
        "definition_en": "Development that meets present needs without depleting resources for future generations."
      },
      {
        "term_hi": "समावेशी विकास",
        "term_en": "Inclusive Development",
        "pronunciation_hi": "स-मा-वे-शी वि-का-स",
        "definition_hi": "विकास की वह प्रक्रिया जिसमें समाज के सभी वर्गों का जीवन स्तर ऊँचा उठे और कोई वर्ग वंचित न रहे।",
        "definition_en": "Development process raising living standards equitably across all social groups."
      }
    ],
    "quick_check": {
      "q_hi": "आर्थिक विकास की माप के लिए विश्व बैंक द्वारा प्रयुक्त सबसे सामान्य सूचकांक क्या है?",
      "q_en": "What is the most common indicator used by the World Bank to compare economic development?",
      "answer_hi": "**प्रति व्यक्ति आय (Per Capita Income)** = राष्ट्रीय आय / कुल जनसंख्या।",
      "answer_en": "**Per Capita Income (PCI)** = National Income / Total Population."
    }
  },
  {
    "id": "sst5-sec4",
    "order": 4,
    "heading_hi": "4. बिहार के आर्थिक पिछड़ेपन के कारण और दूर करने के उपाय",
    "heading_en": "4. Causes & Remedies of Bihar’s Economic Backwardness",
    "analogy_hi": "अविभाजित बिहार में छोटानागपुर के कोयला, लोहा और अभ्रक के भंडार थे, पर **15 नवम्बर 2000** को झारखण्ड के अलग हो जाने के बाद बिहार के पास उपजाऊ मैदान और मेहनती मानव संसाधन बचे, जबकि अधिकांश बड़े खनिज व कारखाने झारखण्ड में चले गए। इसके साथ उत्तरी बिहार की बाढ़ और दक्षिणी बिहार के सुखाड़ ने नई चुनौती खड़ी की।",
    "analogy_en": "Before **15 November 2000**, undivided Bihar held Chotanagpur’s coal, iron, and steel belt. After Jharkhand’s separation, Bihar retained fertile plains and energetic youth while losing most mineral industries, facing northern floods and southern droughts simultaneously.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार का पिछड़ापन: प्रमुख कारण बनाम विकास के 6 ठोस उपाय",
      "title_en": "Bihar’s Backwardness: Root Causes vs 6 Actionable Remedies",
      "caption_hi": "डॉ. ए.पी.जे. अब्दुल कलाम: \"बिहार के विकास के बिना भारत का विकास संभव नहीं\"",
      "caption_en": "Dr. A.P.J. Abdul Kalam: \"India’s development is impossible without Bihar’s development\"",
      "viewBox": "0 0 640 275",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 18,
          "width": 270,
          "height": 235,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 155,
          "y": 44,
          "text_hi": "पिछड़ेपन के प्रमुख कारण",
          "text_en": "Major Causes of Backwardness",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 35,
          "y": 74,
          "text_hi": "1. तेजी से बढ़ती जनसंख्या",
          "text_en": "1. Rapid population growth",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 100,
          "text_hi": "2. आधारिक संरचना (बिजली-सड़क) कमी",
          "text_en": "2. Infrastructure deficit",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 126,
          "text_hi": "3. कृषि पर अत्यधिक निर्भरता (~75%)",
          "text_en": "3. Heavy farm dependence",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 152,
          "text_hi": "4. उत्तर में बाढ़ (कोसी) व दक्षिण में सूखा",
          "text_en": "4. North floods & South drought",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 178,
          "text_hi": "5. 2000 विभाजन से औद्योगिक पिछड़ापन",
          "text_en": "5. Low industry post-2000 split",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 204,
          "text_hi": "6. गरीबी का कुचक्र एवं पूँजी का अभाव",
          "text_en": "6. Poverty cycle & low capital",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 230,
          "text_hi": "7. निम्न साक्षरता व कौशल प्रशिक्षण कमी",
          "text_en": "7. Lower literacy & skills gap",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "arrow",
          "x1": 294,
          "y1": 135,
          "x2": 344,
          "y2": 135,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 350,
          "y": 18,
          "width": 270,
          "height": 235,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 485,
          "y": 44,
          "text_hi": "पिछड़ापन दूर करने के उपाय",
          "text_en": "Remedies for Rapid Growth",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 365,
          "y": 74,
          "text_hi": "1. जनसंख्या पर प्रभावी नियंत्रण",
          "text_en": "1. Population stabilization",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 365,
          "y": 100,
          "text_hi": "2. कृषि का आधुनिकीकरण व खाद्य प्रसंस्करण",
          "text_en": "2. Modern farming & food processing",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 365,
          "y": 126,
          "text_hi": "3. बाढ़ नियंत्रण व सिंचाई परियोजनाएँ",
          "text_en": "3. Flood control & irrigation",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 365,
          "y": 152,
          "text_hi": "4. सड़क, बिजली, शिक्षा व स्वास्थ्य विस्तार",
          "text_en": "4. Roads, power, education & health",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 365,
          "y": 178,
          "text_hi": "5. कृषि-आधारित उद्योग (चीनी, मखाना, जूट)",
          "text_en": "5. Agro-industries (sugar, makhana)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 365,
          "y": 204,
          "text_hi": "6. सुशासन, शांति व केंद्र से अधिक निवेश",
          "text_en": "6. Good governance & higher investment",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        }
      ]
    },
    "concept_md_hi": "### BIMARU (बीमारू) राज्य और बिहार का ऐतिहासिक गौरव\n- अर्थशास्त्रियों ने ऐतिहासिक रूप से **BI (बिहार), MA (मध्य प्रदेश), R (राजस्थान), U (उत्तर प्रदेश)** को **BIMARU** राज्य कहा है (अर्थात् आर्थिक रूप से पिछड़े राज्य)। **कर्नाटक, केरल, महाराष्ट्र, पंजाब** बीमारू राज्य नहीं हैं!\n- **बिहार का गौरवशाली इतिहास:** प्राचीन मगध, नालंदा, विक्रमशिला, महात्मा बुद्ध, महावीर, सम्राट अशोक, चाणक्य, आर्यभट्ट, डॉ. राजेन्द्र प्रसाद और जयप्रकाश नारायण की यह धरती सदैव भारत को दिशा देती रही है।\n- **आधारिक संरचना (Infrastructure):** वे सभी सुविधाएँ व सेवाएँ जो देश के आर्थिक विकास के लिए सहायक होती हैं — जैसे **बिजली, परिवहन (सड़क/रेल), संचार, बैंकिंग, स्कूल, कॉलेज और अस्पताल**।",
    "concept_md_en": "### BIMARU States & Bihar’s Development Potential\n- **BIMARU Acronym:** Stands for **BI (Bihar), MA (Madhya Pradesh), R (Rajasthan), U (Uttar Pradesh)** — states historically lagging in per capita income. States like Karnataka, Kerala, or Gujarat are NOT BIMARU states.\n- **Infrastructure (Adharik Sanrachna):** Foundational facilities enabling economic progress — power, roads, railways, telecom, banking, schools, and hospitals.\n- **Bihar’s Strengths:** Fertile Gangetic plains (makhana, litchi, paddy, maize), young workforce, Buddhist/Jain/Sikh heritage tourism, and rapid expansion in roads, electricity, and agro-processing.",
    "exam_tip_hi": "हर वर्ष आने वाला OMR प्रश्न: **\"इनमें से कौन-सा एक बीमारू (BIMARU) राज्य नहीं है?\"** — ट्रिक: **BI-MA-R-U** (बिहार, मध्य प्रदेश, राजस्थान, उत्तर प्रदेश; पहले उड़ीसा भी गिना जाता था) के अलावा जो विकल्प हो (जैसे **कर्नाटक / केरल / पंजाब**), वही उत्तर होगा!",
    "exam_tip_en": "High-frequency OMR: \"Which is NOT a BIMARU state?\" Recall **BI-MA-R-U** (Bihar, Madhya Pradesh, Rajasthan, Uttar Pradesh) — any other option like **Karnataka** is the answer!",
    "glossary_terms": [
      {
        "term_hi": "आधारिक संरचना",
        "term_en": "Infrastructure",
        "pronunciation_hi": "आ-धा-रि-क सं-र-च-ना",
        "definition_hi": "वे मूलभूत सुविधाएँ (बिजली, सड़क, परिवहन, बैंकिंग, स्कूल, अस्पताल) जो देश के आर्थिक विकास की नींव होती हैं।",
        "definition_en": "Basic facilities like power, transport, banking, schools, and hospitals that underpin economic growth."
      },
      {
        "term_hi": "बीमारू (BIMARU) राज्य",
        "term_en": "BIMARU States",
        "pronunciation_hi": "बी-मा-रू रा-ज्य",
        "definition_hi": "आर्थिक व जनसांख्यिकीय दृष्टि से पिछड़े राज्यों का समूह: बिहार, मध्य प्रदेश, राजस्थान एवं उत्तर प्रदेश।",
        "definition_en": "Acronym for historically less-developed states: Bihar, Madhya Pradesh, Rajasthan, and Uttar Pradesh."
      }
    ],
    "quick_check": {
      "q_hi": "\"बिहार के विकास के बिना भारत का विकास संभव नहीं है\" — यह प्रसिद्ध कथन किसका है?",
      "q_en": "Who stated: \"Without the development of Bihar, the development of India is impossible\"?",
      "answer_hi": "भारत के पूर्व राष्ट्रपति एवं मिसाइल मैन **डॉ. ए.पी.जे. अब्दुल कलाम**।",
      "answer_en": "Former President of India **Dr. A.P.J. Abdul Kalam**."
    }
  },
  {
    "id": "sst5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार की पुस्तक *हमारी अर्थव्यवस्था भाग-2* के पाठ 1 के सभी वस्तुनिष्ठ, रिक्तस्थान, लघु एवं दीर्घ उत्तरीय प्रश्नों के सटीक, बोर्ड-मानक हल यहाँ दिए गए हैं।",
    "analogy_en": "Complete board-standard solutions to all objective, fill-in-the-blank, short, and long questions from SCERT *Hamari Arthvyavastha Part-2* Chapter 1.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 1 अभ्यास: वस्तुनिष्ठ एवं रिक्तस्थान उत्तर-कुंजी",
      "title_en": "SCERT Ch 1 Exercises: Objective & Fill-in-the-Blanks Key",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर",
        "प्रमुख बिंदु"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Key Note"
      ],
      "rows": [
        {
          "cells_hi": [
            "निम्न में किसे प्राथमिक क्षेत्र कहा जाता है?",
            "कृषि क्षेत्र",
            "पशुपालन, मत्स्य व खनन भी शामिल"
          ],
          "cells_en": [
            "Which is called the Primary Sector?",
            "Agricultural Sector",
            "Includes dairy, fishing, mining"
          ]
        },
        {
          "cells_hi": [
            "इनमें से कौन-से देश में मिश्रित अर्थव्यवस्था है?",
            "भारत",
            "निजी + सार्वजनिक क्षेत्र"
          ],
          "cells_en": [
            "Which country has a Mixed Economy?",
            "India",
            "Public + private sectors coexist"
          ]
        },
        {
          "cells_hi": [
            "भारत में योजना आयोग का गठन कब किया गया था?",
            "15 मार्च 1950",
            "वर्तमान उत्तराधिकारी: नीति आयोग (2015)"
          ],
          "cells_en": [
            "When was the Planning Commission formed?",
            "15 March 1950",
            "Replaced by NITI Aayog in 2015"
          ]
        },
        {
          "cells_hi": [
            "जिस देश की राष्ट्रीय आय अधिक होती है वह कहलाता है:",
            "विकसित देश",
            "जैसे अमेरिका, जापान"
          ],
          "cells_en": [
            "A country with high national income is called:",
            "Developed country",
            "Example: USA, Japan"
          ]
        },
        {
          "cells_hi": [
            "इनमें से किसे पिछड़ा राज्य कहा जाता है?",
            "बिहार",
            "कम प्रति व्यक्ति आय व औद्योगिक कमी"
          ],
          "cells_en": [
            "Which among these is termed a backward state?",
            "Bihar",
            "Lower PCI and post-2000 industrial deficit"
          ]
        },
        {
          "cells_hi": [
            "बिहार के विकास के बिना भारत का विकास संभव नहीं (रिक्तस्थान):",
            "डॉ. ए.पी.जे. अब्दुल कलाम",
            "पूर्व राष्ट्रपति का ऐतिहासिक कथन"
          ],
          "cells_en": [
            "India’s development impossible without Bihar (blank):",
            "Dr. A.P.J. Abdul Kalam",
            "Former President of India"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय प्रश्नोत्तर (2 अंक)\n1. **प्रश्न: अर्थव्यवस्था किसे कहते हैं?**\n   - **उत्तर:** अर्थव्यवस्था एक ऐसा ढाँचा है जिसके अंतर्गत समाज की विभिन्न आर्थिक क्रियाएँ (कृषि, उद्योग, व्यापार, बैंकिंग आदि) संपादित होती हैं। यह लोगों को आजीविका प्रदान करती है और मानवीय आवश्यकताओं की पूर्ति करती है।\n2. **प्रश्न: मिश्रित अर्थव्यवस्था क्या है?**\n   - **उत्तर:** वह अर्थव्यवस्था जहाँ उत्पादन के साधनों पर सरकारी (सार्वजनिक) और निजी दोनों क्षेत्रों का स्वामित्व होता है, मिश्रित अर्थव्यवस्था कहलाती है। यह पूँजीवाद और समाजवाद का मध्य मार्ग है, जैसे भारत।\n3. **प्रश्न: सतत विकास क्या है?**\n   - **उत्तर:** ऐसा आर्थिक विकास जो न केवल वर्तमान पीढ़ी की आवश्यकताओं को पूरा करे, बल्कि पर्यावरण व प्राकृतिक संसाधनों को सुरक्षित रखकर भावी पीढ़ी की आवश्यकताओं को भी ध्यान में रखे, सतत विकास कहलाता है।\n4. **प्रश्न: आर्थिक नियोजन क्या है?**\n   - **उत्तर:** देश के उपलब्ध सीमित संसाधनों का राष्ट्र की प्राथमिकताओं के अनुसार विभिन्न विकासात्मक कार्यों में सुनियोजित उपयोग करना आर्थिक नियोजन कहलाता है।\n\n### SCERT दीर्घ उत्तरीय प्रश्नोत्तर (4–5 अंक)\n**प्रश्न: बिहार के आर्थिक पिछड़ेपन के क्या कारण हैं? इसे दूर करने के मुख्य उपाय बताएँ।**\n- **उत्तर (कारण):** (1) तेजी से बढ़ती जनसंख्या, (2) आधारिक संरचना (बिजली-सड़क) का अभाव, (3) कृषि पर अत्यधिक निर्भरता, (4) उत्तरी बिहार में कोसी आदि नदियों की बाढ़ व दक्षिण में सुखाड़, (5) 2000 में झारखण्ड विभाजन के बाद औद्योगिक पिछड़ापन, (6) गरीबी व पूँजी का अभाव।\n- **उपाय:** (1) जनसंख्या नियंत्रण, (2) आधुनिक कृषि व सिंचाई विस्तार, (3) बाढ़ प्रबंधन, (4) कृषि-आधारित उद्योग (चीनी, मखाना, खाद्य प्रसंस्करण), (5) शिक्षा-कौशल विकास एवं (6) सुशासन व निवेश।",
    "concept_md_en": "### SCERT Short Answers (2 Marks)\n1. **Economy:** System organizing production, exchange, and consumption to provide livelihood and fulfill human wants.\n2. **Mixed Economy:** Co-existence of public (state) and private ownership of production resources, e.g., India.\n3. **Sustainable Development:** Development meeting present needs without compromising resources for future generations.\n4. **Economic Planning:** Systematic allocation of national resources according to priority development goals.\n\n### SCERT Long Answer (4–5 Marks)\n- **Bihar’s Backwardness & Remedies:** Driven by rapid population growth, heavy farm dependence, north floods/south droughts, and loss of mineral-industrial belts after the 2000 Jharkhand split. Remedies include population stabilization, modern agro-processing, flood control, education/skill expansion, infrastructure, and good governance.",
    "exam_tip_hi": "यदि बोर्ड में केवल \"आधारिक संरचना (Infrastructure) पर प्रकाश डालें\" आए (2 अंक), तो **बिजली, परिवहन, संचार, बैंकिंग, स्कूल व अस्पताल** — इन 6 उदाहरणों को अवश्य रेखांकित करें!",
    "exam_tip_en": "For 2M questions on **Infrastructure**, underline the 6 core examples: **power, transport, telecom, banking, schools, and hospitals**!",
    "glossary_terms": [
      {
        "term_hi": "आर्थिक क्रियाएँ",
        "term_en": "Economic Activities",
        "pronunciation_hi": "आ-र्थि-क क्रि-या-एँ",
        "definition_hi": "वे सभी मानवीय क्रियाएँ जिनसे आय (धन) की प्राप्ति होती है — जैसे खेती, नौकरी, व्यापार, मजदूरी।",
        "definition_en": "All human activities performed to earn income or livelihood."
      },
      {
        "term_hi": "पंचवर्षीय योजना",
        "term_en": "Five-Year Plan",
        "pronunciation_hi": "पं-च-व-र्षी-य यो-ज-ना",
        "definition_hi": "देश के समग्र आर्थिक विकास हेतु 5 वर्षों की अवधि के लिए तैयार की जाने वाली राष्ट्रीय योजना (भारत में प्रथम: 1951–56)।",
        "definition_en": "National development blueprint drawn for a five-year horizon (India’s first: 1951–56)."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार का विभाजन कर झारखण्ड राज्य कब बनाया गया था?",
      "q_en": "On what date was Jharkhand carved out of Bihar?",
      "answer_hi": "**15 नवम्बर 2000 ई.**।",
      "answer_en": "**15 November 2000**."
    }
  },
  {
    "id": "sst5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "अर्थशास्त्र के पाठ 1 से हर साल बिहार बोर्ड में 4 से 6 OMR प्रश्न तथा कम से कम एक 2-अंकीय व एक 4-अंकीय दीर्घ उत्तरीय प्रश्न अवश्य पूछा जाता है। नीचे 2018 से 2025 के सबसे भरोसेमंद PYQ संकलित हैं।",
    "analogy_en": "Economics Chapter 1 delivers 4–6 OMR questions plus at least one 2M and one 4M subjective question every year in BSEB. Master the 2018–2025 PYQ bank below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) अर्थशास्त्र पाठ 1 PYQ मास्टर बैंक",
      "title_en": "BSEB PYQ Master Bank (2018–2025) — Economics Ch 1",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2019, 2021, 2024",
            "भारत में नीति आयोग की स्थापना कब हुई?",
            "1 जनवरी 2015"
          ],
          "cells_en": [
            "BSEB 2019, 2021, 2024",
            "When was NITI Aayog established in India?",
            "1 January 2015"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018, 2022, 2025",
            "राष्ट्रीय विकास परिषद् (NDC) का गठन कब हुआ था?",
            "6 अगस्त 1952"
          ],
          "cells_en": [
            "BSEB 2018, 2022, 2025",
            "When was the National Development Council formed?",
            "6 August 1952"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023, 2024",
            "निम्न में कौन बीमारू (BIMARU) राज्य नहीं है?",
            "कर्नाटक (या केरल / गुजरात)"
          ],
          "cells_en": [
            "BSEB 2020, 2023, 2024",
            "Which among these is NOT a BIMARU state?",
            "Karnataka (or Kerala / Gujarat)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2024",
            "द्वितीयक क्षेत्र किसे कहा जाता है?",
            "औद्योगिक क्षेत्र"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2024",
            "What is the Secondary Sector also called?",
            "Industrial Sector"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021, 2023",
            "मानव विकास सूचकांक (HDI) के कितने सूचक हैं?",
            "तीन (जीवन आशा, शिक्षा प्राप्ति, जीवन स्तर)"
          ],
          "cells_en": [
            "BSEB 2021, 2023",
            "How many indicators make up the HDI?",
            "Three (Life expectancy, education, standard of living)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2025",
            "भारत की प्रथम पंचवर्षीय योजना का कार्यकाल था:",
            "1951 से 1956"
          ],
          "cells_en": [
            "BSEB 2020, 2025",
            "Duration of India’s First Five-Year Plan:",
            "1951 to 1956"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ सब्जेक्टिव मॉडल उत्तर (2019–2025)\n1. **आर्थिक नियोजन क्या है? इसके मुख्य उद्देश्य क्या हैं? (BSEB 2021, 2024 — 2 अंक)**\n   - **उत्तर:** देश के सीमित संसाधनों का प्राथमिकता के आधार पर सुनियोजित उपयोग आर्थिक नियोजन है। इसके मुख्य उद्देश्य हैं — राष्ट्रीय आय व प्रति व्यक्ति आय बढ़ाना, रोजगार सृजन, गरीबी उन्मूलन और आत्मनिर्भरता प्राप्त करना।\n2. **समावेशी विकास से आप क्या समझते हैं? (BSEB 2020, 2023 — 2 अंक)**\n   - **उत्तर:** विकास की वह पद्धति जिसमें समाज के सभी वर्गों (गरीब, किसान, महिला, पिछड़ा वर्ग) को विकास का समान लाभ मिले और कोई भी वर्ग विकास से वंचित न रहे, समावेशी विकास कहलाता है।\n3. **बिहार के आर्थिक पिछड़ेपन के कारणों एवं उपायों की विवेचना करें। (BSEB 2019, 2022, 2025 — 4 अंक)**\n   - **उत्तर:** कारणों में तीव्र जनसंख्या वृद्धि, बाढ़-सुखाड़, आधारिक संरचना की कमी व 2000 विभाजन के बाद औद्योगिक कमी प्रमुख हैं। उपायों में कृषि का आधुनिकीकरण, खाद्य प्रसंस्करण उद्योग, शिक्षा-कौशल विकास, बाढ़ नियंत्रण और सुशासन शामिल हैं।",
    "concept_md_en": "### BSEB PYQ Subjective Model Answers (2019–2025)\n1. **Economic Planning & Goals (2M):** Planned allocation of resources to raise national income, generate employment, reduce poverty, and build self-reliance.\n2. **Inclusive Development (2M):** Growth process ensuring every stratum of society shares progress with zero exclusion.\n3. **Bihar’s Backwardness & Remedies (4M):** Structure neatly in 2 halves — 4 Causes (population, floods/droughts, farm dependence, industrial deficit) + 4 Remedies (modern agro-industry, flood control, infrastructure, skill education).",
    "exam_tip_hi": "ध्यान दें: बिहार बोर्ड में **योजना आयोग के प्रथम अध्यक्ष = पं. जवाहरलाल नेहरू** और **नीति आयोग के पदेन अध्यक्ष = भारत के प्रधानमंत्री** — दोनों अलग-अलग रूप में पूछे जाते हैं!",
    "exam_tip_en": "Remember both variants: First Chairman of Planning Commission = **Pt. Jawaharlal Nehru**; Ex-officio Chairman of NITI Aayog = **Prime Minister of India**!",
    "glossary_terms": [
      {
        "term_hi": "आर्थिक वृद्धि",
        "term_en": "Economic Growth",
        "pronunciation_hi": "आ-र्थि-क वृ-द्धि",
        "definition_hi": "किसी देश के कुल उत्पादन या राष्ट्रीय आय में होने वाली मात्रात्मक वृद्धि (मुख्यतः विकसित देशों के संदर्भ में)।",
        "definition_en": "Quantitative increase in a nation’s real output or national income."
      },
      {
        "term_hi": "आर्थिक विकास",
        "term_en": "Economic Development",
        "pronunciation_hi": "आ-र्थि-क वि-का-स",
        "definition_hi": "आय वृद्धि के साथ शिक्षा, स्वास्थ्य, रोजगार और जीवन की गुणवत्ता में दीर्घकालीन सकारात्मक परिवर्तन।",
        "definition_en": "Sustained improvement in income alongside education, health, equity, and living standards."
      }
    ],
    "quick_check": {
      "q_hi": "मानव विकास सूचकांक (HDI) किस अंतर्राष्ट्रीय संस्था द्वारा जारी किया जाता है और भारत का कौन-सा राज्य इसमें शीर्ष पर है?",
      "q_en": "Which international agency publishes HDI, and which Indian state ranks at the top?",
      "answer_hi": "**संयुक्त राष्ट्र विकास कार्यक्रम (UNDP)** द्वारा; भारत में **केरल** शीर्ष स्थान पर है।",
      "answer_en": "Published by **UNDP**; **Kerala** ranks at the top among Indian states."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "3 क्षेत्र",
      "fact_hi": "प्राथमिक = कृषि क्षेत्र · द्वितीयक = औद्योगिक क्षेत्र · तृतीयक = सेवा क्षेत्र।",
      "fact_en": "Primary = Agriculture · Secondary = Industry · Tertiary = Services."
    },
    {
      "tag": "मिश्रित",
      "fact_hi": "भारत में मिश्रित अर्थव्यवस्था (निजी + सरकारी दोनों क्षेत्र) है।",
      "fact_en": "India follows a Mixed Economy combining public and private sectors."
    },
    {
      "tag": "15 मार्च 1950",
      "fact_hi": "योजना आयोग की स्थापना; 1 जनवरी 2015 को इसका स्थान नीति आयोग ने लिया।",
      "fact_en": "Planning Commission formed (1950); replaced by NITI Aayog on 1 Jan 2015."
    },
    {
      "tag": "6 अगस्त 1952",
      "fact_hi": "राष्ट्रीय विकास परिषद् (NDC) का गठन (सभी राज्यों के मुख्यमंत्री सदस्य)।",
      "fact_en": "National Development Council (NDC) formed on 6 Aug 1952."
    },
    {
      "tag": "HDI (UNDP)",
      "fact_hi": "तीन सूचक: जीवन प्रत्याशा + शिक्षा प्राप्ति + जीवन स्तर (प्रति व्यक्ति आय)।",
      "fact_en": "HDI 3 indicators: Life Expectancy + Education + Standard of Living."
    },
    {
      "tag": "15 नवम्बर 2000",
      "fact_hi": "बिहार से अलग होकर झारखण्ड राज्य बना; अधिकांश खनिज व बड़े कारखाने झारखण्ड में गए।",
      "fact_en": "Jharkhand carved out of Bihar on 15 Nov 2000, taking most mineral-industrial zones."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "योजना आयोग (1950) और राष्ट्रीय विकास परिषद् (1952) की तिथियाँ आपस में बदल देना।",
      "mistake_en": "Swapping the formation years of Planning Commission (1950) and NDC (1952).",
      "fix_hi": "क्रम याद रखें: पहले योजना बनाने वाला आयोग (**15 मार्च 1950**), फिर प्रथम योजना (**1951**), फिर स्वीकृति देने वाली परिषद् NDC (**6 अगस्त 1952**)!",
      "fix_en": "Sequence: Planning Commission (**1950**) -> First Plan (**1951**) -> NDC (**1952**)!"
    },
    {
      "mistake_hi": "पशुपालन या मत्स्य पालन को द्वितीयक (औद्योगिक) क्षेत्र मान लेना।",
      "mistake_en": "Classifying dairy or fisheries under the Secondary sector.",
      "fix_hi": "कृषि, पशुपालन, मत्स्य पालन, वानिकी व खनन — ये सभी सीधे प्रकृति से जुड़े **प्राथमिक क्षेत्र** हैं!",
      "fix_en": "Farming, dairy, fisheries, forestry, and mining are all nature-based **Primary Sector** activities!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बिहार के पिछड़ेपन के कारण और दूर करने के उपाय",
      "topic_en": "Causes & Remedies of Bihar’s Backwardness",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "योजना आयोग, नीति आयोग, NDC व तीन क्षेत्र (OMR)",
      "topic_en": "Planning Commission, NITI Aayog, NDC & 3 Sectors",
      "years": [
        "2018",
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "सतत विकास एवं समावेशी विकास",
      "topic_en": "Sustainable & Inclusive Development",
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
  'bseb-10-sst-ch5',
  2,
  'छात्र अर्थव्यवस्था के तीन क्षेत्रों व प्रकारों, योजना आयोग से नीति आयोग की यात्रा, सतत व समावेशी विकास, HDI तथा बिहार के पिछड़ेपन के कारण व उपायों का विश्लेषण कर सकेंगे।',
  'Students will classify economic sectors and systems, trace Indian planning from 1950 to NITI Aayog, explain HDI/sustainable/inclusive development, and analyze Bihar’s growth roadmap.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "तीन क्षेत्र (बिस्कुट यात्रा उदाहरण), मिश्रित अर्थव्यवस्था व नियोजन समय-रेखा",
    "phase_en": "Three Sectors (Biscuit Chain), Mixed Economy & Planning Timeline",
    "teacher_action_hi": "गेहूँ -> बिस्कुट कारखाना -> दुकान व बैंक के उदाहरण से प्राथमिक, द्वितीयक व तृतीयक क्षेत्र ब्लैकबोर्ड पर समझाएँ। फिर 1950 (योजना आयोग), 1952 (NDC) और 2015 (नीति आयोग) की समय-रेखा बनवाएँ।",
    "teacher_action_en": "Use the wheat -> factory -> shop/bank chain to map the 3 sectors on the board. Draw the 1950 -> 1952 -> 2015 planning timeline.",
    "student_check_hi": "छात्रों से पूछें: \"आपके माता-पिता या पड़ोसी का व्यवसाय किस क्षेत्र (प्राथमिक/द्वितीयक/तृतीयक) में आता है?\"",
    "student_check_en": "Ask students to classify 3 local occupations in their village/town into Primary, Secondary, or Tertiary."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "सतत-समावेशी विकास, HDI और बिहार के विकास का रोडमैप",
    "phase_en": "Sustainable/Inclusive Development, HDI & Bihar’s Development Roadmap",
    "teacher_action_hi": "डॉ. कलाम के कथन से शुरुआत कर बिहार के पिछड़ेपन के 6 कारण और 6 उपाय आमने-सामने दो स्तंभों में लिखवाएँ। मखाना, लीची और खाद्य प्रसंस्करण जैसे स्थानीय अवसरों पर चर्चा कराकर 4-अंकीय PYQ उत्तर का अभ्यास कराएँ।",
    "teacher_action_en": "Begin with Dr. Kalam’s quote, chart Causes vs Remedies of Bihar’s backwardness in two columns, discuss local agro-industries (makhana, litchi), and practice a 4M PYQ.",
    "student_check_hi": "प्रत्येक छात्र HDI के 3 सूचक और बिहार के विकास के कोई 2 ठोस उपाय मौखिक रूप से बताए।",
    "student_check_en": "Have students orally state the 3 HDI pillars and 2 remedies for Bihar’s economic growth."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सारणी: अर्थशास्त्र पाठ 1 कुंजी",
    "heading_en": "Blackboard Summary: Economics Ch 1 Key",
    "points_hi": [
      "प्राथमिक = कृषि | द्वितीयक = उद्योग | तृतीयक = सेवा | भारत = मिश्रित अर्थव्यवस्था",
      "योजना आयोग: 15 मार्च 1950 -> नीति आयोग: 1 जनवरी 2015 | NDC: 6 अगस्त 1952",
      "HDI (UNDP) = जीवन प्रत्याशा + शिक्षा + प्रति व्यक्ति आय (शीर्ष राज्य: केरल)",
      "बिहार विभाजन: 15 नवम्बर 2000 | BIMARU: बिहार, मध्य प्रदेश, राजस्थान, उत्तर प्रदेश"
    ],
    "points_en": [
      "Primary = Agriculture | Secondary = Industry | Tertiary = Services | India = Mixed Economy",
      "Planning Commission: 15 Mar 1950 -> NITI Aayog: 1 Jan 2015 | NDC: 6 Aug 1952",
      "HDI (UNDP) = Life Expectancy + Education + Per Capita Income (Top state: Kerala)",
      "Bihar split: 15 Nov 2000 | BIMARU: Bihar, MP, Rajasthan, UP"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा गाँव — तीन क्षेत्र मानचित्रण (5-मिनट समूह गतिविधि)",
    "title_en": "My Village Three-Sector Mapping (5-Min Group Activity)",
    "materials_hi": "चॉक व ब्लैकबोर्ड (3 स्तंभ: प्राथमिक, द्वितीयक, तृतीयक)",
    "materials_en": "Chalk and blackboard divided into 3 sector columns",
    "steps_hi": "कक्षा को 3 समूहों में बाँटें। प्रत्येक समूह अपने ब्लॉक/प्रखण्ड के 5 वास्तविक व्यवसायों (जैसे डेयरी, ईंट-भट्ठा, आटा चक्की, किराना दुकान, स्कूल शिक्षक, ऑटो चालक) के नाम बोले और सही स्तंभ में लिखवाए।",
    "steps_en": "Divide class into 3 groups; each names 5 real occupations from their block (dairy, brick kiln, flour mill, teacher, auto driver) and sorts them into the 3 columns."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्राथमिक, द्वितीयक और तृतीयक क्षेत्र के 4-4 उदाहरण तथा योजना आयोग, NDC व नीति आयोग की स्थापना तिथि लिखें।",
    "task_en": "Write 4 examples each of Primary, Secondary, and Tertiary sectors plus formation dates of Planning Commission, NDC, and NITI Aayog."
  },
  {
    "level": "BOARD",
    "task_hi": "सतत विकास (2 अंक) और बिहार के पिछड़ेपन के कारण व उपाय (4 अंक) के बोर्ड-मानक उत्तर लिखें।",
    "task_en": "Write board-standard answers on Sustainable Development (2M) and Causes/Remedies of Bihar’s Backwardness (4M)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि आप बिहार के विकास मंत्री होते तो अपने जिले में रोजगार बढ़ाने के लिए कौन-से 3 कृषि-आधारित उद्योग शुरू करते? 6 पंक्तियों में लिखें।",
    "task_en": "Propose 3 agro-based industries suited to your Bihar district to boost local jobs in 6 lines."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि नीति आयोग एक संवैधानिक निकाय है और इसके अध्यक्ष वित्त मंत्री होते हैं।",
    "misconception_en": "Students think NITI Aayog is chaired by the Finance Minister.",
    "correction_hi": "स्पष्ट करें कि नीति आयोग (और पूर्व योजना आयोग) के पदेन अध्यक्ष सदैव **भारत के प्रधानमंत्री** होते हैं।",
    "correction_en": "Clarify that the **Prime Minister of India** is always the ex-officio Chairperson of NITI Aayog."
  },
  {
    "misconception_hi": "छात्र \"सतत विकास\" का अर्थ केवल \"लगातार फैक्ट्री बढ़ाना\" समझ लेते हैं।",
    "misconception_en": "Students equate sustainable development with nonstop factory expansion.",
    "correction_hi": "समझाएँ कि सतत विकास का अर्थ पर्यावरण, जल व खनिजों को नष्ट किए बिना **भावी पीढ़ी के हितों की रक्षा** करते हुए विकास करना है।",
    "correction_en": "Emphasize that sustainable development protects environment and resources for future generations."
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
    '10000015-0005-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch5', 'अर्थव्यवस्था के तीन क्षेत्र', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'अर्थव्यवस्था के तीनों क्षेत्रों के उपनाम और उदाहरण क्या हैं?',
    'What are the alternate names and examples of the three sectors of an economy?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्राथमिक क्षेत्र · द्वितीयक क्षेत्र · तृतीयक क्षेत्र — तीनों के दूसरे नाम व 2-2 उदाहरण बताएँ।",
  "front_en": "Give alternate names and 2 examples each for Primary, Secondary, and Tertiary sectors.",
  "back_hi": "प्राथमिक = कृषि क्षेत्र (खेती, पशुपालन, मत्स्य) · द्वितीयक = औद्योगिक क्षेत्र (चीनी मिल, कपड़ा, निर्माण) · तृतीयक = सेवा क्षेत्र (बैंकिंग, परिवहन, शिक्षा)।",
  "back_en": "Primary = Agricultural (farming, dairy) · Secondary = Industrial (mills, construction) · Tertiary = Service (banking, transport, education).",
  "pronunciation_hi": "प्रा-थ-मि-क · द्वि-ती-य-क · तृ-ती-य-क",
  "mnemonic_hi": "ट्रिक: \"कृ-उ-से\" (कृषि -> उद्योग -> सेवा)!",
  "mnemonic_en": "Remember the chain: Farm -> Factory -> Service!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch5', 'नियोजन तिथियाँ व HDI', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'योजना आयोग, NDC, नीति आयोग की तिथियाँ और HDI के 3 सूचक क्या हैं?',
    'Recall the dates of Planning Commission, NDC, NITI Aayog, and the 3 HDI indicators.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "योजना आयोग · राष्ट्रीय विकास परिषद् (NDC) · नीति आयोग (तिथियाँ) और HDI के 3 स्तंभ?",
  "front_en": "Dates of Planning Commission, NDC, NITI Aayog + 3 HDI pillars?",
  "back_hi": "योजना आयोग: 15 मार्च 1950 · NDC: 6 अगस्त 1952 · नीति आयोग: 1 जनवरी 2015 | HDI (UNDP): जीवन प्रत्याशा + शिक्षा + प्रति व्यक्ति आय।",
  "back_en": "Planning Commission: 15 Mar 1950 · NDC: 6 Aug 1952 · NITI Aayog: 1 Jan 2015 | HDI: Life Expectancy + Education + Per Capita Income.",
  "pronunciation_hi": "यो-ज-ना आ-यो-ग · नी-ति आ-यो-ग · मा-न-व वि-का-स सू-च-कां-क",
  "mnemonic_hi": "तिथि सूत्र: 50 (योजना) -> 52 (NDC) -> 15 (नीति)!",
  "mnemonic_en": "Date chain: 1950 -> 1952 -> 2015!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch5', 'आर्थिक संस्था व देश मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही आर्थिक तथ्य से मिलाएँ:',
    'Match Column A with its exact economic fact in Column B:',
    NULL, NULL,
    'भारत मिश्रित अर्थव्यवस्था है, नीति आयोग 2015 में बना और NDC 1952 में।', 'India is a mixed economy, NITI Aayog started in 2015, and NDC in 1952.',
    'मिश्रित अर्थव्यवस्था -> भारत, पूँजीवादी -> अमेरिका, नीति आयोग -> 1 जनवरी 2015, राष्ट्रीय विकास परिषद् -> 6 अगस्त 1952।', 'Mixed -> India; Capitalist -> USA; NITI Aayog -> 1 Jan 2015; NDC -> 6 Aug 1952.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each economic concept to its correct country or date",
  "pairs": [
    {
      "id": "sst5-m1",
      "left_hi": "मिश्रित अर्थव्यवस्था",
      "left_en": "Mixed Economy",
      "right_hi": "भारत (निजी + सरकारी)",
      "right_en": "India (Public + Private)"
    },
    {
      "id": "sst5-m2",
      "left_hi": "पूँजीवादी अर्थव्यवस्था",
      "left_en": "Capitalist Economy",
      "right_hi": "संयुक्त राज्य अमेरिका",
      "right_en": "United States of America"
    },
    {
      "id": "sst5-m3",
      "left_hi": "नीति आयोग की स्थापना",
      "left_en": "NITI Aayog Founded",
      "right_hi": "1 जनवरी 2015",
      "right_en": "1 January 2015"
    },
    {
      "id": "sst5-m4",
      "left_hi": "राष्ट्रीय विकास परिषद्",
      "left_en": "National Development Council",
      "right_hi": "6 अगस्त 1952",
      "right_en": "6 August 1952"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch5', 'डॉ. कलाम बिहार कथन', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'डॉ. ए.पी.जे. अब्दुल कलाम का बिहार विषयक प्रसिद्ध कथन सजाएँ:',
    'Arrange Dr. A.P.J. Abdul Kalam’s famous statement on Bihar’s development:',
    NULL, NULL,
    '"बिहार के विकास के बिना" से आरम्भ करें।', 'Start with "बिहार के विकास के बिना".',
    'डॉ. ए.पी.जे. अब्दुल कलाम ने कहा था: "बिहार के विकास के बिना भारत का विकास संभव नहीं है"।', 'Dr. Kalam declared that without Bihar’s development, India’s development is not possible.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "डॉ. कलाम का बिहार पर प्रसिद्ध वाक्य क्रम से सजाएँ",
  "prompt_en": "Build Dr. Kalam’s iconic statement about Bihar and India",
  "grammar_formula": "शर्त (बिहार के विकास के बिना) + विषय (भारत का विकास) + निष्कर्ष (संभव नहीं है)",
  "tokens": [
    "बिहार के",
    "विकास के बिना",
    "भारत का",
    "विकास",
    "संभव नहीं है"
  ],
  "distractors": [
    "केरल के",
    "पूरी तरह संभव है"
  ],
  "correct_sentence": "बिहार के विकास के बिना भारत का विकास संभव नहीं है",
  "pronunciation_hi": "बि-हा-र के वि-का-स के बि-ना भा-र-त का वि-का-स सं-भ-व न-हीं है"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch5', 'सतत विकास परिभाषा', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'सतत विकास (Sustainable Development) की मानक परिभाषा बनाएँ:',
    'Assemble the board-standard definition of Sustainable Development:',
    NULL, NULL,
    '"सतत विकास" भावी पीढ़ी के संसाधनों को सुरक्षित रखता है।', 'Sustainable development safeguards resources for future generations.',
    'सतत विकास वर्तमान आवश्यकताओं के साथ भावी पीढ़ी के संसाधनों की रक्षा करता है।', 'Sustainable development fulfills present needs while safeguarding resources for future generations.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सतत विकास का मुख्य सिद्धांत वाक्य बनाएँ",
  "prompt_en": "Construct the core principle of Sustainable Development",
  "grammar_formula": "विषय (सतत विकास) + वर्तमान + भावी पीढ़ी + क्रिया",
  "tokens": [
    "सतत विकास",
    "वर्तमान आवश्यकताओं के साथ",
    "भावी पीढ़ी के",
    "संसाधनों की",
    "रक्षा करता है"
  ],
  "distractors": [
    "केवल उद्योगों की",
    "नष्ट करता है"
  ],
  "correct_sentence": "सतत विकास वर्तमान आवश्यकताओं के साथ भावी पीढ़ी के संसाधनों की रक्षा करता है",
  "pronunciation_hi": "स-त-त वि-का-स व-र्त-मा-न आ-व-श्य-क-ता-ओं के सा-थ भा-वी पी-ढ़ी के सं-सा-ध-नों की र-क्षा"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch5', 'विकास मॉडल निर्णय प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'मिथिला क्षेत्र के एक प्रखण्ड में मखाना किसानों की आय बढ़ाने व भूजल बचाने हेतु कौन-सी रणनीति "सतत एवं समावेशी विकास" कहलाएगी?',
    'In a Mithila block, which strategy best represents "Sustainable and Inclusive Development" for makhana farmers?',
    NULL, NULL,
    'ऐसी योजना चुनें जिसमें छोटे किसान व महिलाएँ जुड़ें और तालाबों/पर्यावरण की रक्षा भी हो।', 'Pick the plan that empowers small farmers/women while preserving wetlands and groundwater.',
    'तालाबों के संरक्षण, मखाना प्रसंस्करण इकाई और महिला स्वयं सहायता समूहों की भागीदारी से पर्यावरण भी सुरक्षित रहता है और सभी वर्गों की आय बढ़ती है।', 'Combining wetland conservation, local makhana processing, and women SHGs ensures both ecological balance and inclusive incomes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बिहार विकास प्रयोगशाला: मिथिला मखाना व जल संरक्षण",
  "scene_title_en": "Bihar Development Lab: Mithila Makhana & Water Conservation",
  "prompt_hi": "नीचे दिए गए चार विकास विकल्पों में से कौन-सा सतत व समावेशी विकास का सर्वोत्तम उदाहरण है?",
  "prompt_en": "Choose the option that best embodies sustainable and inclusive development:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "BarChart3",
      "label_hi": "सभी प्राकृतिक तालाबों को भरकर केवल एक बड़े व्यापारी को रसायन कारखाना लगाने देना",
      "label_en": "Fill all natural ponds to build one private chemical factory"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "तालाबों का पुनर्जीवन कर छोटे किसानों व महिला समूहों के लिए स्थानीय मखाना प्रसंस्करण व विपणन केंद्र बनाना",
      "label_en": "Restore ponds and establish local makhana processing & marketing hubs with small farmers and women SHGs"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल कच्चा मखाना सस्ते दाम पर बाहर भेजना और स्थानीय युवाओं को प्रशिक्षण न देना",
      "label_en": "Sell only raw makhana cheaply outside with zero local skill training"
    },
    {
      "id": "c4",
      "icon": "Table2",
      "label_hi": "भूजल का अत्यधिक दोहन कर एक ही वर्ष में अधिकतम मुनाफा कमाना चाहे अगले वर्ष सूखा पड़े",
      "label_en": "Over-extract groundwater for one-year profit regardless of future drought"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch5', 'प्राथमिक क्षेत्र MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से किसे अर्थव्यवस्था का "प्राथमिक क्षेत्र" कहा जाता है?',
    'Which of the following is known as the "Primary Sector" of the economy?',
    $json$[{"key":"A","text_hi":"कृषि क्षेत्र","text_en":"Agricultural Sector"},{"key":"B","text_hi":"औद्योगिक क्षेत्र","text_en":"Industrial Sector"},{"key":"C","text_hi":"सेवा क्षेत्र","text_en":"Service Sector"},{"key":"D","text_hi":"बैंकिंग क्षेत्र","text_en":"Banking Sector"}]$json$::jsonb, 'A',
    'प्रकृति से सीधे जुड़े उत्पादन कार्य (खेती, पशुपालन, मत्स्य)।', 'Activities directly extracting from nature (farming, dairy, fishing).',
    'कृषि क्षेत्र (जिसमें पशुपालन, मत्स्य पालन व वानिकी भी शामिल हैं) को प्राथमिक क्षेत्र कहा जाता है।', 'The Agricultural Sector is the Primary Sector of the economy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch5', 'मिश्रित अर्थव्यवस्था MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से किस देश में "मिश्रित अर्थव्यवस्था" है?',
    'Which of the following countries has a "Mixed Economy"?',
    $json$[{"key":"A","text_hi":"संयुक्त राज्य अमेरिका","text_en":"USA"},{"key":"B","text_hi":"जापान","text_en":"Japan"},{"key":"C","text_hi":"भारत","text_en":"India"},{"key":"D","text_hi":"क्यूबा","text_en":"Cuba"}]$json$::jsonb, 'C',
    'यहाँ सार्वजनिक (सरकारी) और निजी दोनों क्षेत्र साथ-साथ कार्य करते हैं।', 'Public and private sectors coexist side by side here.',
    'भारत में मिश्रित अर्थव्यवस्था है, जबकि अमेरिका व जापान पूँजीवादी और क्यूबा समाजवादी अर्थव्यवस्था के उदाहरण हैं।', 'India is a Mixed Economy combining public and private enterprise.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch5', 'योजना आयोग तिथि MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारत में योजना आयोग (Planning Commission) का गठन कब किया गया था?',
    'When was the Planning Commission constituted in India?',
    $json$[{"key":"A","text_hi":"15 सितम्बर 1950","text_en":"15 September 1950"},{"key":"B","text_hi":"15 मार्च 1950","text_en":"15 March 1950"},{"key":"C","text_hi":"15 अक्टूबर 1951","text_en":"15 October 1951"},{"key":"D","text_hi":"6 अगस्त 1952","text_en":"6 August 1952"}]$json$::jsonb, 'B',
    'संविधान लागू होने (26 जनवरी 1950) के डेढ़ महीने बाद मार्च 1950 में।', 'Formed in March 1950, shortly after the Constitution came into force.',
    'भारत में योजना आयोग का गठन 15 मार्च 1950 को हुआ था, जिसके प्रथम अध्यक्ष पं. जवाहरलाल नेहरू थे।', 'The Planning Commission was established on 15 March 1950.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch5', 'बीमारू राज्य MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'निम्नलिखित में से कौन-सा राज्य "बीमारू (BIMARU)" राज्य की श्रेणी में नहीं आता है?',
    'Which of the following states does NOT belong to the "BIMARU" category?',
    $json$[{"key":"A","text_hi":"बिहार","text_en":"Bihar"},{"key":"B","text_hi":"मध्य प्रदेश","text_en":"Madhya Pradesh"},{"key":"C","text_hi":"राजस्थान","text_en":"Rajasthan"},{"key":"D","text_hi":"कर्नाटक","text_en":"Karnataka"}]$json$::jsonb, 'D',
    'BI-MA-R-U अक्षरों से बनने वाले चारों राज्यों के नाम मिलाएँ।', 'Expand the letters BI-MA-R-U to spot the odd state out.',
    'BIMARU = बिहार, मध्य प्रदेश, राजस्थान और उत्तर प्रदेश। कर्नाटक एक विकसित दक्षिणी राज्य है और बीमारू श्रेणी में नहीं है।', 'BIMARU stands for Bihar, Madhya Pradesh, Rajasthan, and Uttar Pradesh; Karnataka is not included.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch5', 'नीति आयोग अध्यक्ष MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'भारत में नीति आयोग (NITI Aayog) के पदेन अध्यक्ष कौन होते हैं?',
    'Who is the ex-officio Chairperson of NITI Aayog in India?',
    $json$[{"key":"A","text_hi":"राष्ट्रपति","text_en":"President"},{"key":"B","text_hi":"वित्त मंत्री","text_en":"Finance Minister"},{"key":"C","text_hi":"प्रधानमंत्री","text_en":"Prime Minister"},{"key":"D","text_hi":"रिजर्व बैंक के गवर्नर","text_en":"RBI Governor"}]$json$::jsonb, 'C',
    'जैसे पूर्व योजना आयोग के अध्यक्ष होते थे, वैसे ही नीति आयोग के भी।', 'Same constitutional office that chaired the former Planning Commission.',
    '1 जनवरी 2015 को गठित नीति आयोग के पदेन अध्यक्ष भारत के प्रधानमंत्री होते हैं।', 'The Prime Minister of India is the ex-officio Chairperson of NITI Aayog.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch5', 'Exam Pool: NDC गठन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारत में राष्ट्रीय विकास परिषद् (National Development Council) का गठन कब हुआ था?',
    'When was the National Development Council (NDC) formed in India?',
    $json$[{"key":"A","text_hi":"6 अगस्त 1952","text_en":"6 August 1952"},{"key":"B","text_hi":"15 मार्च 1950","text_en":"15 March 1950"},{"key":"C","text_hi":"26 जनवरी 1950","text_en":"26 January 1950"},{"key":"D","text_hi":"1 जनवरी 2015","text_en":"1 January 2015"}]$json$::jsonb, 'A',
    'प्रथम पंचवर्षीय योजना शुरू होने के एक वर्ष बाद 1952 में।', 'Constituted in August 1952, a year after the First Plan started.',
    'राष्ट्रीय विकास परिषद् (NDC) का गठन 6 अगस्त 1952 को राज्यों के साथ समन्वय हेतु किया गया था।', 'The NDC was formed on 6 August 1952 with all Chief Ministers as members.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch5', 'Exam Pool: मानव विकास सूचकांक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'मानव विकास सूचकांक (HDI) की गणना में निम्नलिखित में से कौन-सा सूचक शामिल नहीं है?',
    'Which of the following is NOT one of the three core indicators of the Human Development Index (HDI)?',
    $json$[{"key":"A","text_hi":"जीवन आशा (स्वास्थ्य)","text_en":"Life Expectancy (Health)"},{"key":"B","text_hi":"सैन्य शक्ति","text_en":"Military Strength"},{"key":"C","text_hi":"शिक्षा प्राप्ति","text_en":"Educational Attainment"},{"key":"D","text_hi":"जीवन स्तर (प्रति व्यक्ति आय)","text_en":"Standard of Living (Per Capita Income)"}]$json$::jsonb, 'B',
    'HDI मानव कल्याण के तीन स्तंभों — स्वास्थ्य, शिक्षा और आय को मापता है।', 'HDI measures human wellbeing: health, education, and income.',
    'UNDP के मानव विकास सूचकांक में जीवन आशा, शिक्षा प्राप्ति और जीवन स्तर शामिल हैं, सैन्य शक्ति नहीं।', 'HDI comprises life expectancy, education, and standard of living — not military strength.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch5', 'Exam Pool: बिहार विभाजन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'बिहार से अलग होकर झारखण्ड राज्य का गठन किस तिथि को हुआ था?',
    'On which exact date was Jharkhand separated from Bihar to form a new state?',
    $json$[{"key":"A","text_hi":"22 मार्च 1912","text_en":"22 March 1912"},{"key":"B","text_hi":"1 अप्रैल 1936","text_en":"1 April 1936"},{"key":"C","text_hi":"1 नवम्बर 2000","text_en":"1 November 2000"},{"key":"D","text_hi":"15 नवम्बर 2000","text_en":"15 November 2000"}]$json$::jsonb, 'D',
    'भगवान बिरसा मुण्डा की जयंती (नवम्बर 2000) याद करें।', 'Coincides with Birsa Munda’s birth anniversary in November 2000.',
    '15 नवम्बर 2000 को बिहार का दक्षिणी खनिज-संपन्न भाग अलग होकर झारखण्ड राज्य बना।', 'Jharkhand was carved out of Bihar on 15 November 2000.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch5', 'लघु उत्तरीय: सतत विकास (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'सतत विकास (धारणीय विकास) क्या है? यह आज के समय में क्यों आवश्यक है?',
    'What is Sustainable Development? Why is it essential today?',
    NULL, NULL,
    'वर्तमान पीढ़ी की आवश्यकता + भावी पीढ़ी के संसाधनों व पर्यावरण की सुरक्षा लिखें।', 'Link present needs with safeguarding environment and resources for future generations.',
    NULL, NULL,
    '**सतत विकास (Sustainable Development)** का अर्थ ऐसा आर्थिक विकास है जो वर्तमान पीढ़ी की आवश्यकताओं को पूरा करे और साथ ही पर्यावरण तथा प्राकृतिक संसाधनों को सुरक्षित रखकर **भावी पीढ़ी** की आवश्यकताओं से कोई समझौता न करे।
- **आवश्यकता:** कोयला, पेट्रोलियम और भूजल जैसे संसाधन सीमित हैं। इनके अंधाधुंध दोहन से प्रदूषण व जलवायु संकट बढ़ रहा है; अतः दीर्घकालीन समृद्धि हेतु सतत विकास अनिवार्य है।', '**Sustainable Development** means economic progress that satisfies the needs of the present generation without compromising the ability of **future generations** to meet their own needs.
- **Need:** Fossil fuels, forests, and groundwater are finite; reckless exploitation causes climate crisis and resource exhaustion.',
    $json$[{"cue_hi":"वर्तमान पीढ़ी + भावी पीढ़ी के संसाधनों की रक्षा","cue_en":"Present needs + future generations safe"},{"cue_hi":"सीमित संसाधन (भूजल, कोयला) व पर्यावरण संरक्षण","cue_en":"Finite resources & ecological balance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सतत विकास की सटीक परिभाषा (वर्तमान व भावी पीढ़ी संदर्भ)","criterion_en":"Accurate definition covering present & future generations"},{"step_no":2,"marks":1,"criterion_hi":"पर्यावरण व सीमित संसाधनों के संरक्षण की आवश्यकता स्पष्ट करने पर","criterion_en":"Explains why finite resources & ecology require sustainability"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0005-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch5', 'दीर्घ उत्तरीय: बिहार पिछड़ापन व उपाय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'बिहार के आर्थिक पिछड़ेपन के प्रमुख कारण क्या हैं? इस पिछड़ेपन को दूर करने के ठोस उपाय बताएँ।',
    'Explain the major causes of Bihar’s economic backwardness and suggest concrete measures to overcome it.',
    NULL, NULL,
    'दो स्पष्ट भागों में लिखें: (1) पिछड़ेपन के 4–5 कारण (2) दूर करने के 4–5 उपाय + डॉ. कलाम का संदर्भ।', 'Organize in two clear parts: Causes (4–5 points) and Remedies (4–5 points) + Dr. Kalam reference.',
    NULL, NULL,
    'पूर्व राष्ट्रपति डॉ. ए.पी.जे. अब्दुल कलाम ने कहा था कि *"बिहार के विकास के बिना भारत का विकास संभव नहीं है।"* ऐतिहासिक रूप से बिहार के आर्थिक पिछड़ेपन के निम्नलिखित मुख्य कारण हैं:

**पिछड़ेपन के प्रमुख कारण:**
1. **तेजी से बढ़ती जनसंख्या:** उच्च जनसंख्या घनत्व से संसाधनों व रोजगार पर भारी दबाव पड़ता है।
2. **कृषि पर अत्यधिक निर्भरता:** लगभग तीन-चौथाई आबादी कृषि पर आश्रित है जो मानसून पर निर्भर है।
3. **बाढ़ तथा सूखा की विभीषिका:** उत्तरी बिहार कोसी-गंडक की बाढ़ और दक्षिणी बिहार सुखाड़ से प्रतिवर्ष प्रभावित होता है।
4. **औद्योगिक पिछड़ापन व आधारिक संरचना की कमी:** 15 नवम्बर 2000 को झारखण्ड के अलग होने के बाद अधिकांश खनिज व भारी उद्योग चले गए; पूँजी व बिजली-सड़क की कमी रही।

**पिछड़ापन दूर करने के ठोस उपाय:**
1. **जनसंख्या पर नियंत्रण एवं शिक्षा-कौशल विस्तार:** साक्षरता, तकनीकी व महिला शिक्षा को बढ़ावा देना।
2. **कृषि का आधुनिकीकरण व कृषि-आधारित उद्योग:** मखाना, लीची, मक्का, चीनी व खाद्य प्रसंस्करण उद्योगों का विस्तार।
3. **बाढ़ नियंत्रण व सिंचाई प्रबंधन:** तटबंध सुदृढ़ीकरण, नहर नेटवर्क व जल-संचयन परियोजनाएँ।
4. **आधारिक संरचना व सुशासन:** निर्बाध बिजली, एक्सप्रेसवे, निवेश अनुकूल नीतियाँ और कानून-व्यवस्था से तीव्र औद्योगिक विकास।', 'Former President Dr. A.P.J. Abdul Kalam remarked that *"without Bihar’s development, India’s development is impossible."*

**Major Causes of Backwardness:**
1. **Rapid Population Growth:** High density strains land, jobs, and public services.
2. **Overdependence on Agriculture:** Roughly three-fourths of workers rely on monsoon-sensitive farming.
3. **Floods & Droughts:** Recurrent Kosi-Gandak floods in North Bihar and droughts in South Bihar destroy crops and infrastructure.
4. **Industrial & Infrastructure Deficit:** The 15 November 2000 Jharkhand split shifted most mineral belts and heavy industries out of Bihar.

**Concrete Remedies:**
1. **Population Stabilization & Skill Education:** Expanding literacy, vocational training, and girls’ education.
2. **Modern Agriculture & Agro-Processing:** Value-addition in makhana, litchi, maize, dairy, and sugar.
3. **Flood Control & Irrigation:** River management, canals, and micro-irrigation.
4. **Infrastructure & Good Governance:** Reliable power, highways, investor confidence, and strong law and order.',
    $json$[{"cue_hi":"कारण: जनसंख्या, कृषि निर्भरता, बाढ़-सुखाड़, 2000 विभाजन","cue_en":"Causes: Population, farm reliance, floods/droughts, 2000 split"},{"cue_hi":"उपाय: कौशल शिक्षा, कृषि-उद्योग (मखाना/लीची), बाढ़ प्रबंधन, सुशासन","cue_en":"Remedies: Skills, agro-industry, flood control, governance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परिचय (डॉ. कलाम कथन / बिहार संदर्भ)","criterion_en":"Context & Dr. Kalam reference"},{"step_no":2,"marks":1.5,"criterion_hi":"पिछड़ेपन के 4 प्रामाणिक कारण स्पष्ट लिखने पर","criterion_en":"States 4 authentic causes clearly"},{"step_no":3,"marks":1.5,"criterion_hi":"पिछड़ापन दूर करने के 4 व्यावहारिक उपाय लिखने पर","criterion_en":"Presents 4 actionable remedies"},{"step_no":4,"marks":1,"criterion_hi":"बिहार के स्थानीय संसाधनों (कृषि/मानव पूँजी) व संतुलित निष्कर्ष पर","criterion_en":"Balanced conclusion highlighting Bihar’s strengths"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-SST-CH10 — Political Parties, Popular Struggles, Outcomes & Challenges of Democracy
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: जनसंघर्ष, राजनीतिक दल, उपलब्धियाँ एवं चुनौतियाँ",
  "title_en": "30-Second Mindmap: Struggles, Parties, Outcomes & Challenges",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst10-root",
    "label_hi": "जनसंघर्ष, दल व लोकतंत्र",
    "label_en": "Struggles, Parties & Democracy",
    "subtitle_hi": "लोकतांत्रिक राजनीति-2 · पाठ 3–5 · बिहार बोर्ड 8 अंक",
    "subtitle_en": "Democratic Politics-2 · Ch 3–5 · BSEB 8 Marks"
  },
  "branches": [
    {
      "id": "sst10-b1",
      "label_hi": "1. प्रमुख जनसंघर्ष व आंदोलन",
      "label_en": "1. Historic Popular Struggles",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst10-b1a",
          "label_hi": "बिहार छात्र आंदोलन (1974): लोकनायक जयप्रकाश नारायण — \"सम्पूर्ण क्रांति\" (पटना गाँधी मैदान)",
          "label_en": "Bihar Movement (1974): Jayaprakash Narayan — \"Total Revolution\" (Patna)"
        },
        {
          "id": "sst10-b1b",
          "label_hi": "चिपको (1973, सुन्दर लाल बहुगुणा), ताड़ी विरोधी (1992, आंध्र), RTI अधिनियम (2005, राजस्थान से पहल)",
          "label_en": "Chipko (1973), Anti-Arrack (1992, Andhra), RTI Act (2005, begun in Rajasthan)"
        }
      ]
    },
    {
      "id": "sst10-b2",
      "label_hi": "2. राजनीतिक दल (लोकतंत्र का प्राण)",
      "label_en": "2. Political Parties (Lifeline of Democracy)",
      "color": "#059669",
      "children": [
        {
          "id": "sst10-b2a",
          "label_hi": "राष्ट्रीय दल: कांग्रेस (1885), भाकपा (1925), माकपा (1964), भाजपा (1980), बसपा (1984)",
          "label_en": "National Parties: INC (1885), CPI (1925), CPI-M (1964), BJP (1980), BSP (1984)"
        },
        {
          "id": "sst10-b2b",
          "label_hi": "क्षेत्रीय दल (बिहार): जदयू (तीर), राजद (लालटेन), लोजपा | दल-बदल कानून: 1985 (52वाँ संशोधन)",
          "label_en": "Regional Parties (Bihar): JDU, RJD, LJP | Anti-Defection Law: 1985"
        }
      ]
    },
    {
      "id": "sst10-b3",
      "label_hi": "3. लोकतंत्र की उपलब्धियाँ",
      "label_en": "3. Outcomes of Democracy",
      "color": "#D97706",
      "children": [
        {
          "id": "sst10-b3a",
          "label_hi": "उत्तरदायी (Accountable), जिम्मेदार (Responsive) और वैध (Legitimate) शासन",
          "label_en": "Accountable, Responsive, and Legitimate Government"
        },
        {
          "id": "sst10-b3b",
          "label_hi": "सामाजिक विविधताओं में सामंजस्य, शांतिपूर्ण सत्ता परिवर्तन और नागरिकों की गरिमा",
          "label_en": "Accommodation of social diversity & dignity of citizens"
        }
      ]
    },
    {
      "id": "sst10-b4",
      "label_hi": "4. लोकतंत्र की चुनौतियाँ व सुधार",
      "label_en": "4. Challenges & Democratic Reforms",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst10-b4a",
          "label_hi": "3 चुनौतियाँ: बुनियादी आधार की, विस्तार की और लोकतंत्र को गहरा करने की चुनौती",
          "label_en": "3 Challenges: Foundational, Expansion, and Deepening of Democracy"
        },
        {
          "id": "sst10-b4b",
          "label_hi": "प्रमुख रोग: जातिवाद, परिवारवाद, भ्रष्टाचार, क्षेत्रवाद | उपचार: शिक्षा, RTI, स्वतंत्र चुनाव आयोग",
          "label_en": "Threats: Casteism, dynasty, corruption | Cure: Education, RTI, active citizens"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst10-sec1",
    "order": 1,
    "heading_hi": "1. लोकतंत्र में जनसंघर्ष: बिहार की सम्पूर्ण क्रांति (1974) से सूचना का अधिकार (2005) तक",
    "heading_en": "1. Popular Struggles: From Bihar’s Total Revolution (1974) to RTI (2005)",
    "analogy_hi": "जब विद्यालय में पेयजल की व्यवस्था बिगड़ जाती है और सभी छात्र शांतिपूर्वक एकजुट होकर प्राचार्य को आवेदन देते हैं, तो तुरंत सुधार होता है। ठीक वैसे ही जब सरकारें जनहित की अनदेखी करती हैं, तो शांतिपूर्ण **जनसंघर्ष (Popular Struggle)** लोकतंत्र को जगाता और मजबूत करता है — बिहार की धरती 1974 के जेपी आंदोलन से इसकी सबसे बड़ी मिसाल रही है।",
    "analogy_en": "When students unite peacefully to demand clean drinking water at school, administration listens immediately. Similarly, peaceful **popular movements** awaken and deepen democracy — exemplified by Bihar’s 1974 JP Movement.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारत एवं विश्व के ऐतिहासिक लोकतांत्रिक जनसंघर्ष (1972–2006)",
      "title_en": "Landmark Democratic Struggles in India & the World (1972–2006)",
      "caption_hi": "बिहार बोर्ड के OMR व लघु उत्तरीय प्रश्नों की सबसे महत्वपूर्ण समय-रेखा",
      "caption_en": "Essential chronology for BSEB OMR and 2-mark questions",
      "events": [
        {
          "year": "1972",
          "title_hi": "दलित पैंथर्स (महाराष्ट्र)",
          "title_en": "Dalit Panthers (Maharashtra)",
          "detail_hi": "जातीय उत्पीड़न के विरुद्ध शिक्षित दलित युवाओं का सामाजिक न्याय संगठन।",
          "detail_en": "Educated Dalit youth movement fighting caste atrocities."
        },
        {
          "year": "1973–74",
          "title_hi": "चिपको आंदोलन (उत्तराखंड — टिहरी गढ़वाल)",
          "title_en": "Chipko Movement (Uttarakhand)",
          "detail_hi": "नेतृत्व: सुन्दर लाल बहुगुणा व चंडी प्रसाद भट्ट। अंगू के पेड़ों से चिपककर व्यावसायिक कटाई रोकी।",
          "detail_en": "Led by Sunderlal Bahuguna; villagers hugged trees to stop commercial logging.",
          "highlight": true
        },
        {
          "year": "1974 (बिहार)",
          "title_hi": "बिहार छात्र आंदोलन व \"सम्पूर्ण क्रांति\"",
          "title_en": "Bihar Student Movement & Total Revolution",
          "detail_hi": "महँगाई, बेरोजगारी व भ्रष्टाचार के विरुद्ध लोकनायक जयप्रकाश नारायण (JP) ने 5 जून 1974 को पटना गाँधी मैदान से आह्वान किया; 1977 में प्रथम गैर-कांग्रेसी जनता पार्टी सरकार (मोरारजी देसाई) बनी।",
          "detail_en": "Led by Jayaprakash Narayan from Patna Gandhi Maidan against inflation & corruption; led to 1977 Janata Party Govt.",
          "highlight": true
        },
        {
          "year": "1992",
          "title_hi": "ताड़ी विरोधी आंदोलन (आंध्र प्रदेश — नेल्लोर)",
          "title_en": "Anti-Arrack Movement (Nellore, Andhra Pradesh)",
          "detail_hi": "ग्रामीण महिलाओं ने शराब/ताड़ी की बिक्री और घरेलू हिंसा के विरुद्ध सफल आंदोलन चलाया।",
          "detail_en": "Rural women campaigned successfully against liquor sales and domestic abuse."
        },
        {
          "year": "2000",
          "title_hi": "बोलीविया का जल युद्ध (कोचाबम्बा)",
          "title_en": "Bolivia’s Water War (Cochabamba)",
          "detail_hi": "पानी के निजीकरण व कीमत 4 गुना बढ़ने के विरुद्ध FEDECOR के नेतृत्व में जनता की जीत।",
          "detail_en": "Citizens led by FEDECOR reversed privatization of municipal water supply."
        },
        {
          "year": "2005 (अक्टू.)",
          "title_hi": "सूचना का अधिकार अधिनियम (RTI Act)",
          "title_en": "Right to Information (RTI) Act",
          "detail_hi": "शुरुआत 1990 में राजस्थान के भीम तहसील (मजदूर किसान शक्ति संगठन) से; संसद ने 2005 में कानून बनाया।",
          "detail_en": "Originated in Rajasthan (1990 MKSS); enacted nationwide in October 2005.",
          "highlight": true
        },
        {
          "year": "2006 (अप्रैल)",
          "title_hi": "नेपाल में लोकतंत्र की पुनर्स्थापना",
          "title_en": "Restoration of Democracy in Nepal",
          "detail_hi": "सप्तदलीय गठबंधन (SPA) व जनआंदोलन से राजा ज्ञानेंद्र का शासन समाप्त; 2008 में नेपाल गणतंत्र बना।",
          "detail_en": "Seven Party Alliance ended King Gyanendra’s rule; Nepal became a republic in 2008."
        }
      ]
    },
    "concept_md_hi": "### अन्य प्रमुख जनआंदोलन (बोर्ड संक्षिप्त नोट्स)\n- **भारतीय किसान यूनियन (BKU):** पश्चिमी उत्तर प्रदेश व हरियाणा के किसानों का संगठन; प्रमुख नेता **महेंद्र सिंह टिकैत** (गन्ने-गेहूँ का उचित मूल्य, बिजली दर में राहत)।\n- **नर्मदा बचाओ आंदोलन (1985–89):** सरदार सरोवर बाँध से विस्थापित लोगों के पुनर्वास हेतु **मेधा पाटकर** के नेतृत्व में चला आंदोलन।\n- **बिहार में सूचना का अधिकार (RTI):** नागरिक किसी भी सरकारी विभाग से विकास कार्य, बजट व राशन वितरण की प्रमाणित जानकारी 30 दिन के भीतर प्राप्त कर सकते हैं — यह भ्रष्टाचार पर सबसे बड़ा प्रहार है।",
    "concept_md_en": "### Other Landmark Movements\n- **Bharatiya Kisan Union (BKU):** Led by **Mahendra Singh Tikait** in western UP & Haryana demanding fair crop prices and electricity rates.\n- **Narmada Bachao Andolan:** Led by **Medha Patkar** seeking fair rehabilitation for families displaced by the Sardar Sarovar Dam.\n- **Right to Information (RTI, 2005):** Empowers every Indian citizen to inspect public works, budgets, and government files within 30 days, curbing corruption.",
    "exam_tip_hi": "बोर्ड OMR के 4 पक्के जोड़े याद रखें: **सम्पूर्ण क्रांति -> जयप्रकाश नारायण (1974)**, **चिपको -> सुन्दर लाल बहुगुणा**, **ताड़ी विरोधी -> आंध्र प्रदेश**, **सूचना का अधिकार आंदोलन शुरुआत -> राजस्थान (कानून 2005)**!",
    "exam_tip_en": "Four guaranteed OMR pairs: **Total Revolution -> JP (1974)**, **Chipko -> Sunderlal Bahuguna**, **Anti-Arrack -> Andhra Pradesh**, **RTI movement origin -> Rajasthan (Act 2005)**!",
    "glossary_terms": [
      {
        "term_hi": "सम्पूर्ण क्रांति",
        "term_en": "Total Revolution",
        "pronunciation_hi": "स-म्पू-र्ण क्रां-ति",
        "definition_hi": "1974 में लोकनायक जयप्रकाश नारायण द्वारा पटना से प्रारंभ किया गया सामाजिक, आर्थिक, राजनीतिक व नैतिक सुधार आंदोलन।",
        "definition_en": "Comprehensive socio-political and ethical reform movement launched by JP from Patna in 1974."
      },
      {
        "term_hi": "सूचना का अधिकार (RTI)",
        "term_en": "Right to Information",
        "pronunciation_hi": "सू-च-ना का अ-धि-का-र",
        "definition_hi": "2005 का केंद्रीय कानून जो नागरिकों को सरकारी विभागों से पारदर्शी जानकारी प्राप्त करने का कानूनी हक देता है।",
        "definition_en": "2005 Act giving citizens the statutory right to seek official records from public authorities."
      },
      {
        "term_hi": "दबाव समूह",
        "term_en": "Pressure Group",
        "pronunciation_hi": "द-बा-व स-मू-ह",
        "definition_hi": "ऐसा संगठन जो स्वयं चुनाव लड़े बिना जनहित या अपने वर्ग के हित में सरकारी नीतियों को प्रभावित करता है।",
        "definition_en": "An organized group influencing government policy without directly contesting elections."
      }
    ],
    "quick_check": {
      "q_hi": "बोलीविया में जनसंघर्ष का मुख्य कारण क्या था और सूचना का अधिकार कानून किस वर्ष लागू हुआ?",
      "q_en": "What triggered Bolivia’s popular struggle, and in which year was India’s RTI Act passed?",
      "answer_hi": "बोलीविया में **पानी की कीमत में वृद्धि (जल निजीकरण)** मुख्य कारण था; भारत में RTI अधिनियम **2005** में बना।",
      "answer_en": "Bolivia’s struggle opposed **water price hike (privatization)**; India’s RTI Act was enacted in **2005**."
    }
  },
  {
    "id": "sst10-sec2",
    "order": 2,
    "heading_hi": "2. राजनीतिक दल: \"लोकतंत्र का प्राण\", प्रकार एवं दल-बदल कानून",
    "heading_en": "2. Political Parties: Lifeline of Democracy, Types & Anti-Defection Law",
    "analogy_hi": "सोचिए यदि चुनाव में कोई राजनीतिक दल न हो और सभी 543 सांसद निर्दलीय हों, तो पूरे देश के लिए एक स्थायी नीति या सरकार बनाना लगभग असंभव हो जाएगा। इसलिए राजनीतिक दलों को **\"लोकतंत्र का प्राण\"** कहा जाता है।",
    "analogy_en": "Without political parties, hundreds of independent candidates could never form a stable national policy or government. That is why political parties are called the **lifeline of democracy**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के प्रमुख राष्ट्रीय एवं बिहार के क्षेत्रीय राजनीतिक दल (स्थापना व चुनाव चिह्न)",
      "title_en": "Major National Parties & Bihar Regional Parties (Founding Year & Symbols)",
      "headers_hi": [
        "राजनीतिक दल",
        "वर्ग व स्थापना वर्ष",
        "चुनाव चिह्न / प्रमुख पहचान"
      ],
      "headers_en": [
        "Political Party",
        "Category & Year",
        "Election Symbol / Key Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारतीय राष्ट्रीय कांग्रेस (INC)",
            "राष्ट्रीय दल · 1885 (ए.ओ. ह्यूम)",
            "हाथ का पंजा · भारत का सबसे पुराना दल"
          ],
          "cells_en": [
            "Indian National Congress (INC)",
            "National · 1885 (A.O. Hume)",
            "Hand · Oldest political party in India"
          ]
        },
        {
          "cells_hi": [
            "भारतीय जनता पार्टी (BJP)",
            "राष्ट्रीय दल · 1980 (अटल बिहारी वाजपेयी प्रथम अध्यक्ष)",
            "कमल का फूल · पूर्ववर्ती: भारतीय जनसंघ (1951)"
          ],
          "cells_en": [
            "Bharatiya Janata Party (BJP)",
            "National · 1980 (A.B. Vajpayee first President)",
            "Lotus · Predecessor: Bharatiya Jana Sangh (1951)"
          ]
        },
        {
          "cells_hi": [
            "भारतीय कम्युनिस्ट पार्टी (CPI) / मार्क्सवादी (CPI-M)",
            "वामपंथी दल · 1925 (CPI) / 1964 (CPI-M)",
            "बाली-हँसिया (CPI) / हँसिया-हथौड़ा-तारा (CPI-M)"
          ],
          "cells_en": [
            "CPI / CPI (Marxist)",
            "Left Parties · 1925 (CPI) / 1964 (CPI-M)",
            "Ears of Corn & Sickle / Hammer, Sickle & Star"
          ]
        },
        {
          "cells_hi": [
            "बहुजन समाज पार्टी (BSP)",
            "राष्ट्रीय दल · 1984 (कांशीराम)",
            "हाथी · सामाजिक न्याय व बहुजन उत्थान"
          ],
          "cells_en": [
            "Bahujan Samaj Party (BSP)",
            "National · 1984 (Kanshi Ram)",
            "Elephant · Bahujan social justice"
          ]
        },
        {
          "cells_hi": [
            "जनता दल (यूनाइटेड) — JDU",
            "बिहार क्षेत्रीय दल · 1999/2003",
            "तीर · बिहार में प्रमुख सत्तारूढ़ दल"
          ],
          "cells_en": [
            "Janata Dal (United) — JDU",
            "Bihar State Party · 1999/2003",
            "Arrow · Major Bihar regional party"
          ]
        },
        {
          "cells_hi": [
            "राष्ट्रीय जनता दल (RJD) व लोजपा (LJP)",
            "बिहार क्षेत्रीय दल · 1997 (RJD) / 2000 (LJP)",
            "लालटेन (RJD) · बिहार की क्षेत्रीय राजनीति के प्रमुख दल"
          ],
          "cells_en": [
            "RJD & LJP",
            "Bihar State Parties · 1997 (RJD) / 2000 (LJP)",
            "Lantern (RJD) · Major Bihar state parties"
          ]
        }
      ]
    },
    "concept_md_hi": "### राजनीतिक दलों के प्रमुख कार्य (बोर्ड 4-अंकीय प्रश्न)\n1. **चुनाव लड़ना और सरकार बनाना:** दल अपने उम्मीदवार उतारते हैं और बहुमत मिलने पर सरकार चलाते हैं।\n2. **विपक्ष की भूमिका:** हारने वाले दल विपक्ष में बैठकर सरकार की गलत नीतियों की आलोचना व नियंत्रण करते हैं।\n3. **नीतियाँ व कार्यक्रम बनाना:** समाज की विभिन्न माँगों को चुनावी घोषणा-पत्र में बदलते हैं।\n4. **जनमत का निर्माण एवं राजनीतिक प्रशिक्षण:** जनता को सरकारी योजनाओं व अधिकारों के प्रति जागरूक करते हैं।\n\n### निर्वाचन आयोग एवं दल-बदल कानून (1985)\n- **भारत निर्वाचन आयोग (Election Commission):** राजनीतिक दलों को मान्यता देना और **चुनाव चिह्न आवंटित करना** निर्वाचन आयोग का कार्य है।\n- **दल-बदल कानून (Anti-Defection Law — 52वाँ संविधान संशोधन, 1985):** सांसदों और विधायकों द्वारा चुनाव जीतने के बाद लोभ में अपनी पार्टी बदलने की प्रवृत्ति रोकने हेतु 10वीं अनुसूची जोड़ी गई। यह कानून **सांसदों और विधायकों** पर लागू होता है!",
    "concept_md_en": "### Key Functions of Political Parties\n1. **Contest Elections & Form Government** by fielding candidates and implementing policies.\n2. **Role of Opposition:** Questioning government decisions and keeping the ruling party accountable.\n3. **Shape Public Opinion** and bridge citizens with welfare schemes.\n\n### Election Commission & Anti-Defection Law\n- **Election Commission of India:** Recognizes National/State parties and allots **election symbols**.\n- **Anti-Defection Law (52nd Amendment, 1985, 10th Schedule):** Applies to **MPs and MLAs** to curb opportunistic party-switching after elections.",
    "exam_tip_hi": "बोर्ड OMR में तीन सदाबहार प्रश्न: (1) **\"लोकतंत्र का प्राण किसे कहा जाता है?\" -> राजनीतिक दल**, (2) **\"राजनीतिक दलों को चुनाव चिह्न कौन देता है?\" -> निर्वाचन आयोग**, (3) **\"दल-बदल कानून किन पर लागू होता है?\" -> सांसदों और विधायकों पर**!",
    "exam_tip_en": "Three evergreen OMR hits: **Lifeline of democracy = Political Parties**; **Election symbols allotted by = Election Commission**; **Anti-defection law applies to = MPs & MLAs**!",
    "glossary_terms": [
      {
        "term_hi": "दल-बदल कानून",
        "term_en": "Anti-Defection Law",
        "pronunciation_hi": "द-ल ब-द-ल का-नू-न",
        "definition_hi": "1985 (52वें संशोधन) द्वारा बनाया गया कानून जिसके तहत निर्वाचित सांसद या विधायक द्वारा पार्टी बदलने पर उसकी सदस्यता रद्द हो सकती है।",
        "definition_en": "1985 constitutional law disqualifying MPs or MLAs who defect from the party on whose ticket they were elected."
      },
      {
        "term_hi": "गठबंधन की सरकार",
        "term_en": "Coalition Government",
        "pronunciation_hi": "ग-ठ-बं-ध-न की स-र-का-र",
        "definition_hi": "जब किसी एक दल को स्पष्ट बहुमत न मिले और दो या अधिक दल मिलकर साझा न्यूनतम कार्यक्रम के तहत सरकार बनाएँ।",
        "definition_en": "A government formed jointly by two or more political parties when no single party secures a majority."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में प्रथम गैर-कांग्रेसी केंद्र सरकार कब बनी और उसके प्रधानमंत्री कौन थे?",
      "q_en": "When was India’s first non-Congress Central Government formed, and who was its Prime Minister?",
      "answer_hi": "**1977 ई.** में जनता पार्टी की सरकार बनी; प्रधानमंत्री **मोरारजी देसाई** थे।",
      "answer_en": "Formed in **1977** (Janata Party); Prime Minister was **Morarji Desai**."
    }
  },
  {
    "id": "sst10-sec3",
    "order": 3,
    "heading_hi": "3. लोकतंत्र की उपलब्धियाँ: उत्तरदायी, जिम्मेदार और वैध शासन",
    "heading_en": "3. Outcomes of Democracy: Accountable, Responsive & Legitimate Rule",
    "analogy_hi": "यदि तानाशाही में एक राजा तुरंत आदेश दे दे तो निर्णय तेज दिख सकता है, पर वह गलत हो तो जनता कुछ नहीं कर सकती। लोकतंत्र में संसद, मीडिया और जनता से बहस होने के कारण निर्णय में थोड़ा समय जरूर लगता है, पर वह **पारदर्शी, सर्वमान्य और जनता के प्रति उत्तरदायी** होता है।",
    "analogy_en": "A dictatorship may issue fast decrees, yet citizens cannot question an unjust order. Democracy takes slightly longer because of debate and procedure, ensuring decisions are **transparent, accepted, and accountable**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "लोकतंत्र की पाँच प्रमुख उपलब्धियाँ (परीक्षा उत्तर संरचना)",
      "title_en": "Five Core Outcomes of Democracy (Exam Answer Map)",
      "direction": "TB",
      "steps": [
        {
          "id": "out1",
          "label_hi": "1. उत्तरदायी, जिम्मेदार एवं वैध शासन",
          "label_en": "1. Accountable, Responsive & Legitimate Government",
          "detail_hi": "नियमित स्वतंत्र चुनाव, पारदर्शिता (RTI) और जनता की सरकार होने से विश्वभर में सर्वाधिक लोकप्रिय।",
          "detail_en": "Regular free elections, transparency (RTI), and people’s own consent.",
          "accent": "indigo"
        },
        {
          "id": "out2",
          "label_hi": "2. सामाजिक विविधताओं में सामंजस्य",
          "label_en": "2. Accommodation of Social Diversity",
          "detail_hi": "विभिन्न धर्म, जाति, भाषा व क्षेत्रों के बीच शांतिपूर्ण संवाद और बहुमत के साथ अल्पमत का सम्मान।",
          "detail_en": "Peaceful coexistence of religions, languages, and castes without violent suppression.",
          "accent": "emerald"
        },
        {
          "id": "out3",
          "label_hi": "3. नागरिकों की गरिमा एवं स्वतंत्रता",
          "label_en": "3. Dignity & Freedom of Citizens",
          "detail_hi": "महिलाओं, दलितों व वंचित वर्गों को समान मताधिकार (\"एक व्यक्ति, एक वोट, एक मोल\") और कानूनी सुरक्षा।",
          "detail_en": "Equal voting rights (\"one person, one vote, one value\") and legal dignity for women & marginalized groups.",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "out1",
          "to": "out2",
          "label_hi": "समावेशी संवाद",
          "label_en": "Inclusive dialogue"
        },
        {
          "from": "out2",
          "to": "out3",
          "label_hi": "मानव गरिमा",
          "label_en": "Human dignity"
        }
      ]
    },
    "concept_md_hi": "### अब्राहम लिंकन की अमर परिभाषा\n- *\"लोकतंत्र जनता का, जनता के द्वारा तथा जनता के लिए शासन है।\"*\n- **आर्थिक संवृद्धि और लोकतंत्र:** यद्यपि तानाशाही की तुलना में लोकतंत्र की औसत आर्थिक विकास दर थोड़ी धीमी दिख सकती है, तथापि लोकतंत्र में आर्थिक संकट, अकाल व मानवाधिकार हनन की आशंका सबसे कम होती है।\n- **लोकतंत्र में गलतियों के सुधार की गुंजाइश:** लोकतंत्र की सबसे बड़ी खूबी यह है कि यदि शासक जन-अपेक्षा पर खरे न उतरें, तो जनता अगले चुनाव में बिना किसी हिंसा के शांतिपूर्वक सरकार बदल सकती है।",
    "concept_md_en": "### Abraham Lincoln’s Classic Definition\n- *\"Democracy is government of the people, by the people, and for the people.\"*\n- **Room to Correct Mistakes:** Unlike dictatorship, democracy allows open criticism and peaceful change of rulers at the ballot box whenever public expectations are not met.\n- **Best System for Dignity:** Democracy uniquely recognizes equal legal status for women and historically disadvantaged castes.",
    "exam_tip_hi": "2-अंकीय प्रश्न: **\"लोकतंत्र को अन्य शासन प्रणालियों से बेहतर क्यों माना जाता है?\"** — चार शब्द रेखांकित करें: **(1) उत्तरदायी शासन, (2) समानता व गरिमा, (3) विवादों का शांतिपूर्ण हल, (4) गलती सुधारने का अवसर**!",
    "exam_tip_en": "For 2M \"Why is democracy better?\": highlight 4 pillars — **accountability, citizen dignity, peaceful conflict resolution, and room to correct mistakes**!",
    "glossary_terms": [
      {
        "term_hi": "वैध शासन",
        "term_en": "Legitimate Government",
        "pronunciation_hi": "वै-ध शा-स-न",
        "definition_hi": "ऐसी सरकार जिसे जनता ने स्वयं स्वतंत्र व निष्पक्ष चुनावों के माध्यम से चुनकर शासन का अधिकार दिया हो।",
        "definition_en": "A government deriving rightful authority from the free electoral consent of its people."
      },
      {
        "term_hi": "पारदर्शिता",
        "term_en": "Transparency",
        "pronunciation_hi": "पा-र-द-र्शि-ता",
        "definition_hi": "सरकार के निर्णयों और प्रक्रियाओं को जानने व जाँचने का नागरिकों का अधिकार (जैसे RTI द्वारा)।",
        "definition_en": "Right and mechanism for citizens to inspect how official decisions are made."
      }
    ],
    "quick_check": {
      "q_hi": "\"लोकतंत्र जनता का, जनता के द्वारा तथा जनता के लिए शासन है\" — यह कथन किसका है?",
      "q_en": "Who defined democracy as \"government of the people, by the people, and for the people\"?",
      "answer_hi": "अमेरिका के पूर्व राष्ट्रपति **अब्राहम लिंकन**।",
      "answer_en": "Former US President **Abraham Lincoln**."
    }
  },
  {
    "id": "sst10-sec4",
    "order": 4,
    "heading_hi": "4. लोकतंत्र की चुनौतियाँ एवं भारतीय लोकतंत्र को सशक्त बनाने के उपाय",
    "heading_en": "4. Challenges to Democracy & Ways to Deepen Indian Democracy",
    "analogy_hi": "जैसे एक मजबूत मकान बनने के बाद भी समय-समय पर उसकी मरम्मत और रखरखाव जरूरी होता है, वैसे ही लोकतंत्र केवल संविधान लिखने से पूर्ण नहीं हो जाता। **जातिवाद, परिवारवाद, भ्रष्टाचार, अशिक्षा और क्षेत्रवाद** जैसी चुनौतियों को जागरूक नागरिक ही दूर कर सकते हैं।",
    "analogy_en": "Even a strong house requires regular upkeep. Likewise, democracy needs vigilant citizens and continuous reform to overcome **casteism, dynastic politics, corruption, illiteracy, and regionalism**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "लोकतंत्र की तीन प्रमुख वैश्विक चुनौतियाँ एवं भारत में सुधार के स्तंभ",
      "title_en": "Three Core Challenges to Democracy & Pillars of Reform in India",
      "caption_hi": "SCERT पाठ 5 का संपूर्ण दृश्य सार (4-अंकीय बोर्ड प्रश्न हेतु)",
      "caption_en": "Visual summary of SCERT Ch 5 for 4-mark board questions",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 18,
          "width": 190,
          "height": 112,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 113,
          "y": 42,
          "text_hi": "1. बुनियादी आधार की चुनौती",
          "text_en": "1. Foundational Challenge",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 113,
          "y": 68,
          "text_hi": "गैर-लोकतांत्रिक शासन हटाकर",
          "text_en": "Replacing non-democratic",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 113,
          "y": 86,
          "text_hi": "संप्रभु लोकतंत्र स्थापित करना",
          "text_en": "rule with democracy",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 113,
          "y": 110,
          "text_hi": "(जैसे पूर्व नेपाल / म्यांमार)",
          "text_en": "(e.g., historic Nepal)",
          "fill": "#B91C1C",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 225,
          "y": 18,
          "width": 190,
          "height": 112,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 42,
          "text_hi": "2. विस्तार की चुनौती",
          "text_en": "2. Challenge of Expansion",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 68,
          "text_hi": "स्थानीय निकायों, महिलाओं व",
          "text_en": "Extending power to local",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 86,
          "text_hi": "अल्पसंख्यकों तक सत्ता विस्तार",
          "text_en": "bodies, women & minorities",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 110,
          "text_hi": "(जैसे भारत व अमेरिका)",
          "text_en": "(e.g., India & USA)",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 432,
          "y": 18,
          "width": 190,
          "height": 112,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 527,
          "y": 42,
          "text_hi": "3. गहरा करने की चुनौती",
          "text_en": "3. Deepening Democracy",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 527,
          "y": 68,
          "text_hi": "लोकतांत्रिक संस्थाओं को मजबूत",
          "text_en": "Strengthening institutions",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 527,
          "y": 86,
          "text_hi": "कर धनबल व भ्रष्टाचार घटाना",
          "text_en": "and curbing money power",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 527,
          "y": 110,
          "text_hi": "(प्रत्येक लोकतंत्र की जरूरत)",
          "text_en": "(Needed in every democracy)",
          "fill": "#1D4ED8",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 113,
          "y1": 132,
          "x2": 260,
          "y2": 168,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 132,
          "x2": 320,
          "y2": 168,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 527,
          "y1": 132,
          "x2": 380,
          "y2": 168,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 60,
          "y": 172,
          "width": 520,
          "height": 76,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 198,
          "text_hi": "भारतीय लोकतंत्र के सुधार उपाय (जागरूक नागरिक सर्वोपरि)",
          "text_en": "Key Reforms for Indian Democracy (Active Citizens First)",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 226,
          "text_hi": "शिक्षा का प्रसार · सूचना का अधिकार (RTI) · निष्पक्ष चुनाव सुधार · महिला भागीदारी · अपराधीकरण पर रोक",
          "text_en": "Education · RTI Transparency · Electoral Reforms · Women Participation · Decriminalization",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### भारतीय लोकतंत्र की प्रमुख चुनौतियाँ\n1. **जातिवाद व परिवारवाद (Casteism & Dynastic Politics):** टिकट वितरण व मतदान में योग्यता की जगह जाति या वंश को प्राथमिकता देना लोकतंत्र को कमजोर करता है।\n2. **भ्रष्टाचार एवं धनबल-बाहुबल:** चुनावों में काले धन और आपराधिक छवि वाले उम्मीदवारों का बढ़ता प्रभाव।\n3. **अशिक्षा एवं गरीबी:** निरक्षर व निर्धन मतदाता कई बार प्रलोभन या भ्रामक प्रचार का शिकार हो जाते हैं।\n4. **क्षेत्रवाद व अलगाववाद:** राष्ट्रीय एकता से ऊपर केवल संकीर्ण क्षेत्रीय स्वार्थ को रखना।\n\n### राजनीतिक सुधार में युवाओं और नागरिकों की भूमिका\n- **केवल कानून बना देना काफी नहीं:** जैसे दहेज या चुनावी खर्च की सीमा के कानून तभी सफल होते हैं जब **नागरिक, मीडिया और राजनीतिक दल** स्वयं ईमानदार बनें। 15वीं लोकसभा (2009) के बाद से महिला भागीदारी व पारदर्शिता की माँग लगातार मजबूत हुई है।",
    "concept_md_en": "### Major Challenges Facing Indian Democracy\n1. **Casteism & Dynastic Politics:** Prioritizing caste identity or family lineage over merit weakens institutions.\n2. **Corruption, Money & Muscle Power:** Rising election costs and criminalization of politics distort representation.\n3. **Illiteracy & Poverty:** Limit informed voter choice.\n4. **Regionalism:** Narrow sectionalism threatening national unity.\n\n### Political Reforms Need Active Citizens\n- Laws alone cannot transform politics; real reform combines strict electoral rules, RTI transparency, internal party democracy, and educated, vigilant voters.",
    "exam_tip_hi": "अक्सर पूछा जाने वाला 2-अंकीय प्रश्न: **\"परिवारवाद (वंशवाद) क्या है?\"** — स्पष्ट लिखें: *\"जब राजनीतिक दलों में प्रमुख पद या चुनावी टिकट योग्यता के बजाय एक ही परिवार के सदस्यों को पीढ़ी-दर-पीढ़ी दिए जाएँ, तो इसे परिवारवाद कहते हैं।\"*",
    "exam_tip_en": "Frequent 2M question: **Dynastic Politics (Parivarvad)** — when party leadership or election tickets pass within one family regardless of merit.",
    "glossary_terms": [
      {
        "term_hi": "परिवारवाद (वंशवाद)",
        "term_en": "Dynastic Politics",
        "pronunciation_hi": "प-रि-वा-र-वा-द",
        "definition_hi": "राजनीतिक दलों में नेतृत्व व चुनाव टिकट योग्यता के बजाय एक ही परिवार के सदस्यों तक सीमित रखने की प्रवृत्ति।",
        "definition_en": "Practice of passing political offices and party tickets within a single family rather than on merit."
      },
      {
        "term_hi": "क्षेत्रवाद",
        "term_en": "Regionalism",
        "pronunciation_hi": "क्षे-त्र-वा-द",
        "definition_hi": "अपने क्षेत्र के प्रति ऐसा संकीर्ण लगाव जो राष्ट्र के व्यापक हितों की अनदेखी कर अलगाव या पूर्वाग्रह पैदा करे।",
        "definition_en": "Excessive narrow loyalty to one’s region at the expense of broader national unity."
      }
    ],
    "quick_check": {
      "q_hi": "विश्व में लोकतंत्र के समक्ष मुख्य रूप से कौन-सी तीन चुनौतियाँ मानी गई हैं?",
      "q_en": "What are the three broad challenges facing democracies worldwide?",
      "answer_hi": "**(1) बुनियादी आधार की चुनौती, (2) विस्तार की चुनौती, (3) लोकतंत्र को गहरा (मजबूत) करने की चुनौती।**",
      "answer_en": "**(1) Foundational challenge, (2) Challenge of expansion, (3) Challenge of deepening democracy.**"
    }
  },
  {
    "id": "sst10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT *लोकतांत्रिक राजनीति भाग-2* के पाठ 3, पाठ 4 और पाठ 5 के सभी महत्वपूर्ण वस्तुनिष्ठ, लघु उत्तरीय और दीर्घ उत्तरीय प्रश्नोत्तर एक साथ यहाँ व्यवस्थित हैं।",
    "analogy_en": "Complete SCERT *Loktantrik Rajniti Part-2* Chapters 3, 4 & 5 textbook exercise answers organized for fast revision.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 3–5 अभ्यास: वस्तुनिष्ठ एवं मिलान उत्तर-कुंजी",
      "title_en": "SCERT Ch 3–5 Exercises: Objective & Matching Answer Key",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर",
        "विशेष संदर्भ"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Context"
      ],
      "rows": [
        {
          "cells_hi": [
            "वर्ष 1975 भारतीय राजनीति में किसलिए जाना जाता है?",
            "देश के अंदर आपातकाल लागू हुआ था",
            "25 जून 1975 को घोषित"
          ],
          "cells_en": [
            "Why is 1975 significant in Indian politics?",
            "Internal Emergency was declared",
            "Proclaimed on 25 June 1975"
          ]
        },
        {
          "cells_hi": [
            "बिहार में \"सम्पूर्ण क्रांति\" का नेतृत्व किसने किया?",
            "जयप्रकाश नारायण (लोकनायक JP)",
            "5 जून 1974, पटना गाँधी मैदान"
          ],
          "cells_en": [
            "Who led \"Total Revolution\" in Bihar?",
            "Jayaprakash Narayan (JP)",
            "5 June 1974, Patna Gandhi Maidan"
          ]
        },
        {
          "cells_hi": [
            "चिपको आंदोलन का मुख्य उद्देश्य क्या था?",
            "पर्यावरण व पेड़ों की सुरक्षा",
            "नेता: सुन्दर लाल बहुगुणा"
          ],
          "cells_en": [
            "Main aim of the Chipko Movement:",
            "Protection of forests & environment",
            "Leader: Sunderlal Bahuguna"
          ]
        },
        {
          "cells_hi": [
            "ताड़ी विरोधी आंदोलन किस प्रान्त से शुरू किया गया?",
            "आंध्र प्रदेश (नेल्लोर जिला)",
            "ग्रामीण महिलाओं का 1992 आंदोलन"
          ],
          "cells_en": [
            "Anti-Arrack Movement started in which state?",
            "Andhra Pradesh (Nellore district)",
            "Rural women’s 1992 movement"
          ]
        },
        {
          "cells_hi": [
            "सूचना का अधिकार आंदोलन की शुरुआत कहाँ से हुई?",
            "राजस्थान (1990)",
            "कानून बना: अक्टूबर 2005"
          ],
          "cells_en": [
            "Where did the RTI movement begin?",
            "Rajasthan (1990)",
            "Enacted as Act: October 2005"
          ]
        },
        {
          "cells_hi": [
            "क्षेत्रवाद की भावना का एक कुपरिणाम है:",
            "अलगाववाद",
            "राष्ट्रीय एकता के लिए चुनौती"
          ],
          "cells_en": [
            "An adverse consequence of regionalism:",
            "Separatism",
            "Threatens national integration"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय अभ्यास प्रश्नोत्तर (2 अंक)\n1. **प्रश्न: बिहार में हुए छात्र आंदोलन (1974) के प्रमुख कारण क्या थे?**\n   - **उत्तर:** 1974 में बिहार के छात्रों ने बढ़ती **महँगाई, खाद्यान्न की कमी, बेरोजगारी और सरकारी भ्रष्टाचार** के विरुद्ध आंदोलन शुरू किया। लोकनायक जयप्रकाश नारायण (JP) ने इसका नेतृत्व स्वीकार कर इसे **\"सम्पूर्ण क्रांति\"** का रूप दिया।\n2. **प्रश्न: चिपको आंदोलन के मुख्य उद्देश्य क्या थे?**\n   - **उत्तर:** 1973–74 में उत्तराखंड के टिहरी गढ़वाल में सुन्दर लाल बहुगुणा के नेतृत्व में चलाए गए इस आंदोलन का उद्देश्य ठेकेदारों द्वारा अंगू आदि पेड़ों की अंधाधुंध कटाई रोकना, स्थानीय वन संसाधनों पर ग्रामीणों का अधिकार सुरक्षित करना और पर्यावरण बचाना था।\n3. **प्रश्न: राजनीतिक दल की परिभाषा दें। इन्हें लोकतंत्र का प्राण क्यों कहा जाता है?**\n   - **उत्तर:** समान राजनीतिक विचारधारा रखने वाले व्यक्तियों का ऐसा संगठित समूह जो चुनाव लड़कर संवैधानिक तरीके से सत्ता प्राप्त करना चाहता है, राजनीतिक दल कहलाता है। ये चुनाव लड़ने, सरकार बनाने, विपक्ष की भूमिका निभाने और जनमत निर्माण के कारण लोकतंत्र का प्राण हैं।\n\n### SCERT दीर्घ उत्तरीय अभ्यास प्रश्नोत्तर (4–5 अंक)\n**प्रश्न: भारतीय लोकतंत्र की प्रमुख चुनौतियाँ क्या हैं? इन्हें दूर करने के उपाय लिखें।**\n- **उत्तर:** चुनौतियाँ: (1) जातिवाद व सांप्रदायिकता, (2) परिवारवाद (वंशवाद), (3) भ्रष्टाचार एवं चुनाव में धनबल-बाहुबल, (4) अशिक्षा व गरीबी, (5) क्षेत्रवाद। उपाय: शिक्षा का प्रसार, सूचना का अधिकार (RTI) का सक्रिय उपयोग, राजनीतिक दलों में आंतरिक लोकतंत्र, महिलाओं को समान प्रतिनिधित्व तथा जागरूक और ईमानदार मतदान।",
    "concept_md_en": "### SCERT Short Answer Solutions (2 Marks)\n1. **Causes of 1974 Bihar Student Movement:** Triggered by soaring prices, food shortages, unemployment, and corruption; Jayaprakash Narayan transformed it into **Sampoorna Kranti**.\n2. **Chipko Movement Objectives:** Stop commercial felling of trees in Uttarakhand, protect ecological balance, and secure local community rights over forest produce.\n3. **Why Political Parties Are Lifeline of Democracy:** They contest elections, form stable governments, provide constructive opposition, and educate voters.\n\n### SCERT Long Answer Solution (4–5 Marks)\n- **Challenges & Reforms in Indian Democracy:** Tackle casteism, dynastic politics, corruption, money/muscle power, and illiteracy through universal education, RTI transparency, electoral reforms, women’s representation, and active citizen participation.",
    "exam_tip_hi": "याद रखें: SCERT अभ्यास में **\"15वीं लोकसभा चुनाव से पूर्व महिलाओं की भागीदारी 10% से कम थी (15वीं में 10.86% हुई)\"** — यह एक महत्वपूर्ण पाठ्यपुस्तक तथ्य है!",
    "exam_tip_en": "Textbook fact: Before the 15th Lok Sabha (2009), women’s representation was under 10%, rising past 10% in the 15th Lok Sabha.",
    "glossary_terms": [
      {
        "term_hi": "आपातकाल (1975)",
        "term_en": "Emergency (1975)",
        "pronunciation_hi": "आ-पा-त-का-ल",
        "definition_hi": "25 जून 1975 से मार्च 1977 तक देश में लागू आंतरिक आपातकाल, जिसके बाद 1977 के चुनाव में जनता पार्टी की सरकार बनी।",
        "definition_en": "Internal Emergency imposed from June 1975 to March 1977, followed by the 1977 Janata Party victory."
      },
      {
        "term_hi": "अलगाववाद",
        "term_en": "Separatism",
        "pronunciation_hi": "अ-ल-गा-व-वा-द",
        "definition_hi": "अति क्षेत्रवाद के कारण किसी क्षेत्र को मुख्य राष्ट्र से अलग करने की प्रवृत्ति।",
        "definition_en": "Tendency arising from extreme regionalism seeking separation from the nation."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय किसान यूनियन (BKU) के प्रमुख नेता कौन थे और नर्मदा बचाओ आंदोलन किसने चलाया?",
      "q_en": "Who led the Bharatiya Kisan Union (BKU) and who spearheaded the Narmada Bachao Andolan?",
      "answer_hi": "BKU नेता: **महेंद्र सिंह टिकैत** · नर्मदा बचाओ आंदोलन: **मेधा पाटकर**।",
      "answer_en": "BKU: **Mahendra Singh Tikait** · Narmada Bachao Andolan: **Medha Patkar**."
    }
  },
  {
    "id": "sst10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "राजनीति विज्ञान के पाठ 3–5 से हर वर्ष बिहार बोर्ड में जेपी की सम्पूर्ण क्रांति, चिपको, ताड़ी विरोधी, दल-बदल कानून, राजनीतिक दलों की स्थापना व चुनाव चिह्न तथा लोकतंत्र की चुनौतियों पर 6–8 प्रश्न आते हैं।",
    "analogy_en": "Civics Chapters 3–5 regularly yield 6–8 board questions on JP’s Total Revolution, Chipko, Anti-Arrack, Anti-Defection Law, party founding years/symbols, and democratic challenges.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) राजनीति विज्ञान पाठ 3–5 PYQ बैंक",
      "title_en": "BSEB PYQ Bank (2018–2025) — Civics Ch 3–5",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2018, 2021, 2024",
            "दल-बदल कानून निम्नलिखित में किस पर लागू होता है?",
            "सांसदों एवं विधायकों पर (1985 कानून)"
          ],
          "cells_en": [
            "BSEB 2018, 2021, 2024",
            "To whom does the Anti-Defection Law apply?",
            "MPs and MLAs (1985 law)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2025",
            "राजनीतिक दलों की मान्यता और उसका चिह्न किसके द्वारा प्रदान किया जाता है?",
            "निर्वाचन आयोग द्वारा"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2025",
            "Who grants recognition and election symbols to political parties?",
            "Election Commission"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023, 2024",
            "भारतीय जनता पार्टी (BJP) की स्थापना कब हुई?",
            "1980 ई. (प्रथम अध्यक्ष: अटल बिहारी वाजपेयी)"
          ],
          "cells_en": [
            "BSEB 2020, 2023, 2024",
            "When was the Bharatiya Janata Party (BJP) founded?",
            "1980 (First President: A.B. Vajpayee)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2021, 2023",
            "लोकतंत्र का प्राण किसे कहा गया है?",
            "राजनीतिक दल को"
          ],
          "cells_en": [
            "BSEB 2019, 2021, 2023",
            "What is termed the lifeline of democracy?",
            "Political Parties"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2022, 2025",
            "बोलीविया में जनसंघर्ष का मुख्य कारण था:",
            "पानी की कीमत में वृद्धि"
          ],
          "cells_en": [
            "BSEB 2020, 2022, 2025",
            "Main cause of the popular struggle in Bolivia:",
            "Hike in water prices"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2021, 2024",
            "निम्नलिखित में कौन राष्ट्रीय दल नहीं है?",
            "लोक जनशक्ति पार्टी / राजद / जदयू (क्षेत्रीय दल)"
          ],
          "cells_en": [
            "BSEB 2021, 2024",
            "Which among these is NOT a national party?",
            "LJP / RJD / JDU (Regional parties)"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ सब्जेक्टिव मॉडल उत्तर (2019–2025)\n1. **दल-बदल कानून क्या है? (BSEB 2020, 2023, 2025 — 2 अंक)**\n   - **उत्तर:** सांसदों और विधायकों द्वारा चुनाव जीतने के बाद निजी स्वार्थ या मंत्री पद के लोभ में अपनी पार्टी छोड़कर दूसरे दल में शामिल होने को दल-बदल कहते हैं। इसे रोकने के लिए **1985 में 52वें संविधान संशोधन (10वीं अनुसूची)** द्वारा दल-बदल कानून बनाया गया।\n2. **सूचना का अधिकार (RTI) लोकतंत्र का रखवाला कैसे है? (BSEB 2021, 2024 — 2 अंक)**\n   - **उत्तर:** 2005 के सूचना का अधिकार कानून से कोई भी नागरिक सरकारी योजनाओं, खर्च और निर्णयों की जानकारी प्राप्त कर सकता है। इससे प्रशासन में पारदर्शिता आती है और भ्रष्टाचार पर अंकुश लगता है।\n3. **राजनीतिक दलों के प्रमुख कार्यों का वर्णन करें। (BSEB 2019, 2022, 2024 — 4 अंक)**\n   - **उत्तर:** (1) चुनाव लड़ना व उम्मीदवार खड़ा करना, (2) नीतियाँ व घोषणा-पत्र प्रस्तुत करना, (3) बहुमत से सरकार बनाना व कानून निर्माण, (4) पराजित होने पर रचनात्मक विपक्ष की भूमिका निभाना तथा (5) जनमत का निर्माण करना।",
    "concept_md_en": "### BSEB PYQ Subjective Answers (2019–2025)\n1. **Anti-Defection Law (2M):** Enacted via the **52nd Amendment (1985, 10th Schedule)** to disqualify MPs and MLAs who switch parties after winning elections.\n2. **RTI as Watchdog of Democracy (2M):** Enables citizens to audit public spending and official files, curbing corruption and enforcing transparency.\n3. **Functions of Political Parties (4M):** Contest elections, shape manifestos/policies, form government and make laws, act as watchdog opposition, and educate public opinion.",
    "exam_tip_hi": "प्रमुख दलों की स्थापना का क्रम याद रखें: **कांग्रेस (1885) -> भाकपा CPI (1925) -> माकपा CPI-M (1964) -> भाजपा BJP (1980) -> बसपा BSP (1984)** — हर साल इनमें से कम से कम 1 OMR जरूर आता है!",
    "exam_tip_en": "Memorize the founding timeline: **INC (1885) -> CPI (1925) -> CPI-M (1964) -> BJP (1980) -> BSP (1984)**!",
    "glossary_terms": [
      {
        "term_hi": "चुनाव घोषणा-पत्र",
        "term_en": "Election Manifesto",
        "pronunciation_hi": "चु-ना-व घो-ष-णा प-त्र",
        "definition_hi": "चुनाव से पूर्व किसी राजनीतिक दल द्वारा जनता के सामने रखे जाने वाले वादों और नीतियों का लिखित दस्तावेज।",
        "definition_en": "Written public declaration of policies and promises issued by a party before elections."
      },
      {
        "term_hi": "विरोधी दल (विपक्ष)",
        "term_en": "Opposition Party",
        "pronunciation_hi": "वि-रो-धी द-ल",
        "definition_hi": "चुनाव में बहुमत न पाने वाले दल जो संसद/विधानसभा में सरकार की नीतियों की समीक्षा व आलोचना करते हैं।",
        "definition_en": "Non-ruling parties in Parliament/Assembly that scrutinize government policies and protect public interest."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय राष्ट्रीय कांग्रेस (INC) और बहुजन समाज पार्टी (BSP) की स्थापना किस वर्ष हुई थी?",
      "q_en": "In which years were the INC and BSP founded?",
      "answer_hi": "कांग्रेस (INC): **1885 ई.** · बहुजन समाज पार्टी (BSP): **1984 ई.** (संस्थापक: कांशीराम)।",
      "answer_en": "INC: **1885** · BSP: **1984** (Founder: Kanshi Ram)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1885 / 1980",
      "fact_hi": "कांग्रेस स्थापना: 1885 (ए.ओ. ह्यूम) · भाजपा स्थापना: 1980 (प्रथम अध्यक्ष: अटल बिहारी वाजपेयी)।",
      "fact_en": "INC founded 1885 · BJP founded 1980 (first President: A.B. Vajpayee)."
    },
    {
      "tag": "1973 / 1974",
      "fact_hi": "चिपको आंदोलन (1973, सुन्दर लाल बहुगुणा) · बिहार सम्पूर्ण क्रांति (1974, जयप्रकाश नारायण)।",
      "fact_en": "Chipko (1973, Bahuguna) · Bihar Total Revolution (1974, JP)."
    },
    {
      "tag": "1975 / 1977",
      "fact_hi": "1975: देश में आपातकाल · 1977: प्रथम गैर-कांग्रेसी जनता पार्टी सरकार (मोरारजी देसाई)।",
      "fact_en": "1975: Emergency · 1977: First non-Congress Janata Party Govt (Morarji Desai)."
    },
    {
      "tag": "1985 (52वाँ)",
      "fact_hi": "दल-बदल कानून (10वीं अनुसूची) — सांसदों व विधायकों पर लागू।",
      "fact_en": "Anti-Defection Law (1985, 52nd Amendment) applies to MPs and MLAs."
    },
    {
      "tag": "1992 / 2000",
      "fact_hi": "ताड़ी विरोधी आंदोलन (1992, आंध्र प्रदेश) · बोलीविया जल युद्ध (2000, पानी कीमत वृद्धि)।",
      "fact_en": "Anti-Arrack (1992, Andhra) · Bolivia Water War (2000)."
    },
    {
      "tag": "2005 (RTI)",
      "fact_hi": "सूचना का अधिकार अधिनियम 2005 (आंदोलन की शुरुआत राजस्थान से 1990 में)।",
      "fact_en": "RTI Act passed in 2005 (grassroots movement started in Rajasthan in 1990)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सूचना का अधिकार आंदोलन की शुरुआत (राजस्थान, 1990) और कानून पारित होने के वर्ष (2005) में भ्रम।",
      "mistake_en": "Confusing where the RTI movement began (Rajasthan) vs when the Act was passed (2005).",
      "fix_hi": "राज्य पूछे तो **राजस्थान**, और अधिनियम लागू होने का वर्ष पूछे तो **2005** चुनें!",
      "fix_en": "State where movement began = **Rajasthan**; Year Act was enacted = **2005**!"
    },
    {
      "mistake_hi": "दल-बदल कानून को राष्ट्रपति या उपराष्ट्रपति पर लागू मान लेना।",
      "mistake_en": "Thinking the Anti-Defection Law applies to the President or Governors.",
      "fix_hi": "यह कानून केवल निर्वाचित **सांसदों (MP) एवं विधायकों (MLA)** पर लागू होता है।",
      "fix_en": "The Anti-Defection Law applies exclusively to **MPs and MLAs**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "1974 बिहार छात्र आंदोलन (जेपी सम्पूर्ण क्रांति) व चिपको आंदोलन",
      "topic_en": "1974 Bihar JP Movement & Chipko Movement",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "राजनीतिक दलों के कार्य, चुनाव चिह्न एवं दल-बदल कानून",
      "topic_en": "Functions of Political Parties & Anti-Defection Law",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "लोकतंत्र की चुनौतियाँ (जातिवाद, परिवारवाद, भ्रष्टाचार)",
      "topic_en": "Challenges to Indian Democracy",
      "years": [
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 4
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
  'bseb-10-sst-ch10',
  3,
  'छात्र भारत व विश्व के प्रमुख जनसंघर्षों (जेपी आंदोलन 1974, चिपको, ताड़ी विरोधी, RTI 2005), राष्ट्रीय व क्षेत्रीय दलों, दल-बदल कानून तथा लोकतंत्र की उपलब्धियों व चुनौतियों का आलोचनात्मक विश्लेषण कर सकेंगे।',
  'Students will analyze historic popular movements (1974 JP Movement, Chipko, Anti-Arrack, RTI 2005), national/state parties, Anti-Defection Law, and democratic outcomes/challenges.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्रमुख जनसंघर्ष कथा-वाचन (1974 जेपी आंदोलन, चिपको, ताड़ी विरोधी, RTI, बोलीविया)",
    "phase_en": "Storytelling of Popular Struggles (1974 JP, Chipko, Anti-Arrack, RTI, Bolivia)",
    "teacher_action_hi": "पटना के गाँधी मैदान में 5 जून 1974 की ऐतिहासिक सभा से पाठ प्रारंभ करें। ब्लैकबोर्ड पर 6 आंदोलनों की तालिका (आंदोलन, वर्ष, राज्य/देश, नेता, कारण) बनवाएँ और छात्रों से सस्वर दोहरवाएँ।",
    "teacher_action_en": "Open with the historic 5 June 1974 Patna Gandhi Maidan rally. Build a 6-row table (Movement, Year, Place, Leader, Cause) on the board for choral recall.",
    "student_check_hi": "कमज़ोर छात्रों से पूछें: \"चिपको आंदोलन के नेता कौन थे?\" और \"बोलीविया के जनसंघर्ष का कारण क्या था?\"",
    "student_check_en": "Quick oral check: Who led Chipko? What triggered Bolivia’s Water War?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "राजनीतिक दल, चुनाव आयोग व दल-बदल कानून (1985)",
    "phase_en": "Political Parties, Election Commission & Anti-Defection Law",
    "teacher_action_hi": "राष्ट्रीय दल बनाम बिहार के क्षेत्रीय दल (जदयू, राजद, लोजपा) के चुनाव चिह्न व स्थापना वर्ष समझाएँ। राजनीतिक दलों के 4 प्रमुख कार्य और 1985 का दल-बदल कानून स्पष्ट करें।",
    "teacher_action_en": "Contrast National Parties vs Bihar Regional Parties with founding years and symbols. Explain the 4 functions of parties and the 1985 Anti-Defection Law.",
    "student_check_hi": "पूछें: \"दलों को चुनाव चिह्न कौन देता है?\" और \"दल-बदल कानून किन पर लागू होता है?\"",
    "student_check_en": "Check: Who allots party symbols? To whom does the Anti-Defection Law apply?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "लोकतंत्र की उपलब्धियाँ, 3 चुनौतियाँ और सुधार हेतु छात्र-संवाद",
    "phase_en": "Outcomes, 3 Challenges & Democratic Reform Discussion",
    "teacher_action_hi": "अब्राहम लिंकन की परिभाषा से शुरू कर लोकतंत्र की उपलब्धियाँ व भारत की 5 चुनौतियाँ (जातिवाद, परिवारवाद, भ्रष्टाचार, अशिक्षा, क्षेत्रवाद) समझाएँ। अंत में 2-अंकीय व 4-अंकीय PYQ उत्तर लिखवाएँ।",
    "teacher_action_en": "Review Lincoln’s definition, democratic outcomes, and India’s 5 challenges. Conclude with timed 2M and 4M PYQ writing.",
    "student_check_hi": "हर छात्र अपनी कॉपी में लोकतंत्र को मजबूत करने के 2 नागरिक कर्तव्य लिखे।",
    "student_check_en": "Each student writes 2 citizen duties that strengthen Indian democracy."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी: जनसंघर्ष एवं राजनीतिक दल",
    "heading_en": "Blackboard Box: Popular Struggles & Political Parties",
    "points_hi": [
      "1973 चिपको (उत्तराखंड, सुन्दर लाल बहुगुणा) | 1974 सम्पूर्ण क्रांति (बिहार, जयप्रकाश नारायण)",
      "1992 ताड़ी विरोधी (आंध्र प्रदेश) | 2000 बोलीविया (पानी कीमत वृद्धि) | 2005 RTI (शुरुआत राजस्थान)",
      "कांग्रेस (1885) · भाकपा (1925) · माकपा (1964) · भाजपा (1980) · बसपा (1984)",
      "दल-बदल कानून: 1985 (सांसद व विधायक) | चुनाव चिह्न: निर्वाचन आयोग | लोकतंत्र का प्राण: राजनीतिक दल"
    ],
    "points_en": [
      "1973 Chipko (Bahuguna) | 1974 Total Revolution (JP, Bihar)",
      "1992 Anti-Arrack (Andhra) | 2000 Bolivia (Water hike) | 2005 RTI (begun in Rajasthan)",
      "INC (1885) · CPI (1925) · CPI-M (1964) · BJP (1980) · BSP (1984)",
      "Anti-Defection: 1985 (MPs/MLAs) | Symbols: Election Commission | Lifeline: Political Parties"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "आदर्श चुनाव घोषणा-पत्र निर्माण (10-मिनट समूह कार्य)",
    "title_en": "Design an Ideal School Manifesto (10-Min Group Activity)",
    "materials_hi": "नोटबुक का एक पन्ना व पेन",
    "materials_en": "One notebook page and pen per group",
    "steps_hi": "कक्षा को 4 काल्पनिक छात्र दलों में बाँटें। प्रत्येक दल अपने स्कूल/गाँव के लिए बिना जातिवाद या झूठे वादों के 3 यथार्थवादी नीतियाँ (पुस्तकालय, स्वच्छ पेयजल, खेल मैदान) लिखे और 1 मिनट में प्रस्तुत करे।",
    "steps_en": "Split class into 4 mock student parties. Each drafts 3 realistic, non-casteist manifesto promises (library, clean water, playground) and pitches in 1 minute."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "6 प्रमुख जनआंदोलनों (चिपको, जेपी, ताड़ी विरोधी, बोलीविया, RTI, नेपाल) के वर्ष और स्थान तालिका में लिखें।",
    "task_en": "Tabulate the year and place of all 6 landmark popular movements."
  },
  {
    "level": "BOARD",
    "task_hi": "दल-बदल कानून (2 अंक) तथा राजनीतिक दलों के प्रमुख कार्य (4 अंक) के मॉडल उत्तर लिखें।",
    "task_en": "Write board answers on Anti-Defection Law (2M) and Functions of Political Parties (4M)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "सूचना का अधिकार (RTI) का उपयोग कर ग्रामीण सड़क या विद्यालय निर्माण में पारदर्शिता कैसे लाई जा सकती है? 5 वाक्यों में लिखें।",
    "task_en": "Explain in 5 sentences how citizens can use RTI to ensure transparency in village road construction."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र दबाव समूह (Pressure Group) और राजनीतिक दल को एक ही मान लेते हैं।",
    "misconception_en": "Students confuse pressure groups with political parties.",
    "correction_hi": "अंतर स्पष्ट करें: राजनीतिक दल **चुनाव लड़कर सत्ता प्राप्त** करते हैं, जबकि दबाव समूह (जैसे किसान यूनियन) चुनाव लड़े बिना नीतियों को प्रभावित करते हैं।",
    "correction_en": "Clarify: Political parties **contest elections to form government**, whereas pressure groups influence policy without contesting."
  },
  {
    "misconception_hi": "छात्र बिहार में 1974 के आंदोलन को महात्मा गाँधी से जोड़ देते हैं।",
    "misconception_en": "Students mistakenly attribute the 1974 Bihar movement to Mahatma Gandhi.",
    "correction_hi": "1917 का चम्पारण सत्याग्रह महात्मा गाँधी ने किया था, जबकि 1974 का बिहार छात्र आंदोलन व सम्पूर्ण क्रांति **लोकनायक जयप्रकाश नारायण (JP)** ने चलाई थी।",
    "correction_en": "Distinguish clearly: 1917 Champaran = Mahatma Gandhi; 1974 Bihar Total Revolution = Jayaprakash Narayan (JP)."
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
    '10000015-0010-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch10', 'प्रमुख जनसंघर्ष कुंजी', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'चिपको, सम्पूर्ण क्रांति, ताड़ी विरोधी और RTI आंदोलन किन वर्षों व स्थानों से जुड़े हैं?',
    'Recall the years, places, and leaders of Chipko, Total Revolution, Anti-Arrack, and RTI.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "चिपको · सम्पूर्ण क्रांति · ताड़ी विरोधी · सूचना का अधिकार (RTI) — वर्ष, स्थान और मुख्य नाम बताएँ।",
  "front_en": "State year, place, and key figure for Chipko, Total Revolution, Anti-Arrack, and RTI.",
  "back_hi": "चिपको: 1973 उत्तराखंड (सुन्दर लाल बहुगुणा) · सम्पूर्ण क्रांति: 1974 बिहार (जयप्रकाश नारायण) · ताड़ी विरोधी: 1992 आंध्र प्रदेश · RTI: शुरुआत राजस्थान (कानून 2005)।",
  "back_en": "Chipko: 1973 Uttarakhand (Bahuguna) · Total Revolution: 1974 Bihar (JP) · Anti-Arrack: 1992 Andhra · RTI: begun in Rajasthan (Act 2005).",
  "pronunciation_hi": "चि-प-को · स-म्पू-र्ण क्रां-ति · ता-ड़ी वि-रो-धी · सू-च-ना का अ-धि-का-र",
  "mnemonic_hi": "क्रम याद रखें: 73 पेड़ (चिपको) -> 74 बिहार (JP) -> 92 आंध्र (ताड़ी) -> 05 कानून (RTI)!",
  "mnemonic_en": "Timeline chain: 73 Trees -> 74 Bihar JP -> 92 Andhra -> 05 RTI Act!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch10', 'राष्ट्रीय दलों की स्थापना', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'भारत के पाँच प्रमुख राजनीतिक दलों की स्थापना वर्ष और चुनाव चिह्न क्या हैं?',
    'Recall founding years and symbols of India’s 5 major political parties.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कांग्रेस (INC) · भाकपा (CPI) · माकपा (CPI-M) · भाजपा (BJP) · बसपा (BSP) — स्थापना वर्ष व चुनाव चिह्न?",
  "front_en": "Founding year & symbol of INC, CPI, CPI-M, BJP, and BSP?",
  "back_hi": "INC: 1885 (पंजा) · CPI: 1925 (बाली-हँसिया) · CPI-M: 1964 (हँसिया-हथौड़ा-तारा) · BJP: 1980 (कमल) · BSP: 1984 (हाथी)।",
  "back_en": "INC: 1885 (Hand) · CPI: 1925 (Corn & Sickle) · CPI-M: 1964 (Hammer-Sickle-Star) · BJP: 1980 (Lotus) · BSP: 1984 (Elephant).",
  "pronunciation_hi": "कां-ग्रे-स · भा-क-पा · मा-क-पा · भा-ज-पा · ब-स-पा",
  "mnemonic_hi": "वर्ष सूत्र: 1885 -> 1925 -> 1964 -> 1980 -> 1984!",
  "mnemonic_en": "Chronological years: 1885 -> 1925 -> 1964 -> 1980 -> 1984!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch10', 'जनसंघर्ष व नेता मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के जनआंदोलन को स्तंभ B के सही नेता या स्थान से मिलाएँ:',
    'Match each popular movement in Column A with its leader or location in Column B:',
    NULL, NULL,
    'जेपी बिहार से, बहुगुणा चिपको से, मेधा पाटकर नर्मदा से और ताड़ी विरोधी आंध्र प्रदेश से जुड़े हैं।', 'JP with Total Revolution, Bahuguna with Chipko, Medha Patkar with Narmada, Anti-Arrack with Andhra.',
    'सम्पूर्ण क्रांति -> जयप्रकाश नारायण, चिपको -> सुन्दर लाल बहुगुणा, नर्मदा बचाओ -> मेधा पाटकर, ताड़ी विरोधी -> आंध्र प्रदेश।', 'Total Revolution -> JP; Chipko -> Bahuguna; Narmada -> Medha Patkar; Anti-Arrack -> Andhra Pradesh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each movement to its exact leader or state",
  "pairs": [
    {
      "id": "sst10-m1",
      "left_hi": "सम्पूर्ण क्रांति (1974)",
      "left_en": "Total Revolution (1974)",
      "right_hi": "जयप्रकाश नारायण (बिहार)",
      "right_en": "Jayaprakash Narayan (Bihar)"
    },
    {
      "id": "sst10-m2",
      "left_hi": "चिपको आंदोलन (1973)",
      "left_en": "Chipko Movement (1973)",
      "right_hi": "सुन्दर लाल बहुगुणा (उत्तराखंड)",
      "right_en": "Sunderlal Bahuguna (Uttarakhand)"
    },
    {
      "id": "sst10-m3",
      "left_hi": "नर्मदा बचाओ आंदोलन",
      "left_en": "Narmada Bachao Andolan",
      "right_hi": "मेधा पाटकर",
      "right_en": "Medha Patkar"
    },
    {
      "id": "sst10-m4",
      "left_hi": "ताड़ी विरोधी आंदोलन (1992)",
      "left_en": "Anti-Arrack Movement (1992)",
      "right_hi": "आंध्र प्रदेश (नेल्लोर)",
      "right_en": "Andhra Pradesh (Nellore)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch10', 'अब्राहम लिंकन लोकतंत्र परिभाषा', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अब्राहम लिंकन द्वारा दी गई लोकतंत्र की विश्व-प्रसिद्ध परिभाषा सजाएँ:',
    'Assemble Abraham Lincoln’s classic definition of democracy in Hindi:',
    NULL, NULL,
    'क्रम: "लोकतंत्र जनता का" -> "जनता के द्वारा" -> "तथा जनता के लिए शासन है"।', 'Order: of the people -> by the people -> for the people.',
    'अब्राहम लिंकन: "लोकतंत्र जनता का जनता के द्वारा तथा जनता के लिए शासन है"।', 'Abraham Lincoln: Democracy is rule of the people, by the people, and for the people.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लोकतंत्र की प्रसिद्ध परिभाषा क्रमबद्ध करें",
  "prompt_en": "Order the iconic Hindi definition of democracy",
  "grammar_formula": "लोकतंत्र + जनता का + जनता के द्वारा + जनता के लिए + शासन है",
  "tokens": [
    "लोकतंत्र",
    "जनता का",
    "जनता के द्वारा",
    "तथा",
    "जनता के लिए",
    "शासन है"
  ],
  "distractors": [
    "राजा का",
    "सेना के द्वारा"
  ],
  "correct_sentence": "लोकतंत्र जनता का जनता के द्वारा तथा जनता के लिए शासन है",
  "pronunciation_hi": "लो-क-तं-त्र ज-न-ता का ज-न-ता के द्वा-रा त-था ज-न-ता के लि-ए शा-स-न है"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch10', 'दल-बदल कानून वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'दल-बदल कानून (1985) के विषय में शुद्ध बोर्ड तथ्य वाक्य बनाएँ:',
    'Build the exact board statement about the Anti-Defection Law:',
    NULL, NULL,
    '"दल-बदल कानून" किन निर्वाचित प्रतिनिधियों पर लागू होता है, इसे सजाएँ।', 'State the year 1985 and that it applies to MPs and MLAs.',
    'दल-बदल कानून 1985 सांसदों और विधायकों पर लागू होता है।', 'The Anti-Defection Law of 1985 applies to MPs and MLAs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दल-बदल कानून पर सटीक वाक्य बनाएँ",
  "prompt_en": "Construct the exact fact about the Anti-Defection Law",
  "grammar_formula": "विषय (दल-बदल कानून 1985) + लक्षित प्रतिनिधि (सांसदों और विधायकों पर) + क्रिया",
  "tokens": [
    "दल-बदल कानून",
    "1985",
    "सांसदों और",
    "विधायकों पर",
    "लागू होता है"
  ],
  "distractors": [
    "राज्यपालों पर",
    "1950"
  ],
  "correct_sentence": "दल-बदल कानून 1985 सांसदों और विधायकों पर लागू होता है",
  "pronunciation_hi": "द-ल ब-द-ल का-नू-न उ-न्नी-स सौ प-चा-सी सां-स-दों औ-र वि-धा-य-कों प-र ला-गू हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch10', 'सूचना का अधिकार (RTI) प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'आपके प्रखण्ड में बनी नई ग्रामीण सड़क दो महीने में ही टूट गई। एक जागरूक नागरिक के रूप में बजट व ठेकेदार की जानकारी पाने का सबसे वैध लोकतांत्रिक कदम क्या है?',
    'A newly built rural road in your block crumbled within two months. What is the most effective lawful democratic step to inspect its budget and contractor details?',
    NULL, NULL,
    '2005 में संसद द्वारा पारित पारदर्शिता कानून का प्रयोग चुनें।', 'Choose the statutory transparency tool enacted by Parliament in 2005.',
    'सूचना का अधिकार अधिनियम (RTI 2005) के अंतर्गत लोक सूचना पदाधिकारी को आवेदन देकर सड़क की लागत, मानक और भुगतान का प्रमाणित ब्योरा प्राप्त किया जा सकता है।', 'Filing an RTI application under the 2005 Act entitles citizens to certified records of road costs, quality standards, and contractor payments.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "नागरिक जागरूकता प्रयोगशाला: लोकतंत्र में पारदर्शिता",
  "scene_title_en": "Active Citizen Lab: Transparency in Democracy",
  "prompt_hi": "सड़क निर्माण में संभावित भ्रष्टाचार की प्रामाणिक जाँच हेतु सर्वोत्तम संवैधानिक उपाय चुनें:",
  "prompt_en": "Select the best constitutional remedy to verify road quality and expenditure:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "MessageSquare",
      "label_hi": "सरकारी कार्यालय में तोड़फोड़ कर सार्वजनिक संपत्ति को नुकसान पहुँचाना",
      "label_en": "Damage public property at the block office in protest"
    },
    {
      "id": "c2",
      "icon": "List",
      "label_hi": "चुपचाप बैठ जाना क्योंकि आम नागरिकों को सरकारी खर्च जानने का कोई हक नहीं है",
      "label_en": "Stay silent assuming citizens have no right to inspect public expenditure"
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "सूचना का अधिकार अधिनियम (RTI 2005) के तहत संबंधित विभाग से सड़क के बजट, मानक व जाँच रिपोर्ट की प्रमाणित प्रति माँगना",
      "label_en": "File an application under the Right to Information Act (RTI 2005) seeking certified budget, quality, and inspection records"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "अफवाह फैलाकर दूसरे गाँव के लोगों से झगड़ा शुरू कर देना",
      "label_en": "Spread rumours and pick a quarrel with a neighbouring village"
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch10', 'सम्पूर्ण क्रांति MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'बिहार में 1974 के "सम्पूर्ण क्रांति" आंदोलन का नेतृत्व निम्नलिखित में से किसने किया था?',
    'Who led the 1974 "Sampoorna Kranti" (Total Revolution) movement in Bihar?',
    $json$[{"key":"A","text_hi":"मोरारजी देसाई","text_en":"Morarji Desai"},{"key":"B","text_hi":"नीतीश कुमार","text_en":"Nitish Kumar"},{"key":"C","text_hi":"जयप्रकाश नारायण","text_en":"Jayaprakash Narayan"},{"key":"D","text_hi":"इंदिरा गाँधी","text_en":"Indira Gandhi"}]$json$::jsonb, 'C',
    'इन्हें "लोकनायक" की उपाधि से जाना जाता है और 5 जून 1974 को पटना गाँधी मैदान में ऐतिहासिक सभा की थी।', 'Revered as "Loknayak", he addressed the historic Patna Gandhi Maidan rally on 5 June 1974.',
    'लोकनायक जयप्रकाश नारायण (JP) ने 1974 में बिहार छात्र आंदोलन और सम्पूर्ण क्रांति का नेतृत्व किया।', 'Loknayak Jayaprakash Narayan led Bihar’s 1974 Total Revolution.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch10', 'चिपको आंदोलन MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"चिपको आंदोलन" निम्नलिखित में से किससे संबंधित है?',
    'The "Chipko Movement" is directly associated with which cause?',
    $json$[{"key":"A","text_hi":"शराबबंदी से","text_en":"Liquor prohibition"},{"key":"B","text_hi":"पेड़ बचाने (पर्यावरण संरक्षण) से","text_en":"Saving trees (environmental protection)"},{"key":"C","text_hi":"आर्थिक शोषण की मुक्ति से","text_en":"Tax exemption"},{"key":"D","text_hi":"कांग्रेस पार्टी के विरोध से","text_en":"Opposition to a political party"}]$json$::jsonb, 'B',
    'उत्तराखंड के ग्रामीणों ने अंगू के पेड़ों से चिपककर ठेकेदारों की कुल्हाड़ी रोकी थी।', 'Uttarakhand villagers hugged trees to stop commercial loggers.',
    'सुन्दर लाल बहुगुणा के नेतृत्व में चला चिपको आंदोलन पेड़ों की कटाई रोकने और पर्यावरण रक्षा से जुड़ा था।', 'Led by Sunderlal Bahuguna, Chipko protected forests from commercial logging.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch10', 'ताड़ी विरोधी आंदोलन MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    '"ताड़ी विरोधी आंदोलन" भारत के किस राज्य से प्रारंभ किया गया था?',
    'In which Indian state did the "Anti-Arrack Movement" begin?',
    $json$[{"key":"A","text_hi":"बिहार","text_en":"Bihar"},{"key":"B","text_hi":"उत्तर प्रदेश","text_en":"Uttar Pradesh"},{"key":"C","text_hi":"तमिलनाडु","text_en":"Tamil Nadu"},{"key":"D","text_hi":"आंध्र प्रदेश","text_en":"Andhra Pradesh"}]$json$::jsonb, 'D',
    '1992 में नेल्लोर जिले की ग्रामीण महिलाओं ने इसे शुरू किया था।', 'Started by rural women in Nellore district in 1992.',
    'ताड़ी विरोधी आंदोलन 1992 में आंध्र प्रदेश के नेल्लोर जिले से प्रारंभ हुआ था।', 'The Anti-Arrack Movement began in Nellore district of Andhra Pradesh in 1992.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch10', 'सूचना का अधिकार कानून MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'भारत में "सूचना का अधिकार (RTI)" अधिनियम किस वर्ष पारित किया गया था?',
    'In which year was the "Right to Information (RTI)" Act passed in India?',
    $json$[{"key":"A","text_hi":"2005","text_en":"2005"},{"key":"B","text_hi":"2004","text_en":"2004"},{"key":"C","text_hi":"2006","text_en":"2006"},{"key":"D","text_hi":"2007","text_en":"2007"}]$json$::jsonb, 'A',
    'राजस्थान से 1990 में शुरू आंदोलन के बाद अक्टूबर 2005 में यह केंद्रीय कानून बना।', 'Enacted by Parliament in October 2005.',
    'सूचना का अधिकार अधिनियम (RTI Act) 2005 में पारित व लागू हुआ।', 'The Right to Information Act was enacted in 2005.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch10', 'चुनाव चिह्न आवंटन MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'राजनीतिक दलों को मान्यता एवं उनका चुनाव चिह्न किस संस्था द्वारा प्रदान किया जाता है?',
    'Which body grants official recognition and election symbols to political parties in India?',
    $json$[{"key":"A","text_hi":"राष्ट्रपति सचिवालय","text_en":"President’s Secretariat"},{"key":"B","text_hi":"निर्वाचन आयोग","text_en":"Election Commission"},{"key":"C","text_hi":"प्रधानमंत्री सचिवालय","text_en":"Prime Minister’s Office"},{"key":"D","text_hi":"सर्वोच्च न्यायालय","text_en":"Supreme Court"}]$json$::jsonb, 'B',
    'देश में स्वतंत्र व निष्पक्ष चुनाव कराने वाली संवैधानिक संस्था।', 'Constitutional body responsible for free and fair elections.',
    'भारत का निर्वाचन आयोग (Election Commission) राजनीतिक दलों को मान्यता और चुनाव चिह्न प्रदान करता है।', 'The Election Commission recognizes parties and allots election symbols.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch10', 'Exam Pool: बोलीविया जल युद्ध', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'वर्ष 2000 में बोलीविया में हुए व्यापक जनसंघर्ष का मुख्य कारण क्या था?',
    'What was the main cause of the widespread popular struggle in Bolivia in 2000?',
    $json$[{"key":"A","text_hi":"पानी की कीमत में भारी वृद्धि","text_en":"Steep hike in water prices"},{"key":"B","text_hi":"खाद्यान्न की कीमत में वृद्धि","text_en":"Rise in foodgrain prices"},{"key":"C","text_hi":"पेट्रोल की कीमत में वृद्धि","text_en":"Hike in petrol prices"},{"key":"D","text_hi":"जीवन रक्षक दवाओं पर कर","text_en":"Tax on life-saving medicines"}]$json$::jsonb, 'A',
    'कोचाबम्बा शहर में जलापूर्ति का निजीकरण कर एक बहुराष्ट्रीय कंपनी को दे दिया गया था।', 'Municipal water supply in Cochabamba was privatized to an MNC.',
    'बोलीविया में पानी के निजीकरण और कीमत 4 गुना बढ़ा देने के विरुद्ध "जल युद्ध" हुआ था।', 'Bolivia’s struggle opposed water privatization and a fourfold price hike.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch10', 'Exam Pool: भाजपा स्थापना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'भारतीय जनता पार्टी (BJP) की स्थापना किस वर्ष हुई थी?',
    'In which year was the Bharatiya Janata Party (BJP) founded?',
    $json$[{"key":"A","text_hi":"1977","text_en":"1977"},{"key":"B","text_hi":"1984","text_en":"1984"},{"key":"C","text_hi":"1980","text_en":"1980"},{"key":"D","text_hi":"1975","text_en":"1975"}]$json$::jsonb, 'C',
    'जनता पार्टी से अलग होकर अप्रैल 1980 में अटल बिहारी वाजपेयी की अध्यक्षता में गठित हुई।', 'Formed in April 1980 with Atal Bihari Vajpayee as its first President.',
    'भारतीय जनता पार्टी (BJP) की स्थापना 6 अप्रैल 1980 को हुई थी।', 'The BJP was founded in 1980.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch10', 'Exam Pool: दल-बदल कानून', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    'भारतीय संविधान का "दल-बदल कानून" (1985) निम्नलिखित में से किस पर लागू होता है?',
    'India’s Anti-Defection Law (1985) applies to which of the following?',
    $json$[{"key":"A","text_hi":"केवल राष्ट्रपति पर","text_en":"Only the President"},{"key":"B","text_hi":"केवल उपराष्ट्रपति पर","text_en":"Only the Vice President"},{"key":"C","text_hi":"केवल राज्यपालों पर","text_en":"Only State Governors"},{"key":"D","text_hi":"सांसदों एवं विधायकों पर","text_en":"MPs and MLAs"}]$json$::jsonb, 'D',
    'जो जनप्रतिनिधि किसी राजनीतिक दल के टिकट पर संसद या विधानसभा में चुने जाते हैं।', 'Elected representatives in Parliament and State Legislatures.',
    '52वें संविधान संशोधन (1985) द्वारा लागू दल-बदल कानून सांसदों एवं विधायकों पर लागू होता है।', 'The 1985 Anti-Defection Law applies to elected MPs and MLAs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch10', 'लघु उत्तरीय: बिहार छात्र आंदोलन 1974 (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '1974 के बिहार छात्र आंदोलन (सम्पूर्ण क्रांति) के दो मुख्य कारण और इसका परिणाम लिखें।',
    'State two main causes and the major outcome of the 1974 Bihar Student Movement (Total Revolution).',
    NULL, NULL,
    'महँगाई-बेरोजगारी-भ्रष्टाचार, लोकनायक जयप्रकाश नारायण और 1977 की जनता पार्टी सरकार लिखें।', 'Mention inflation/unemployment/corruption, JP’s leadership, and the 1977 Janata Party Govt.',
    NULL, NULL,
    'मार्च 1974 में बिहार के छात्रों ने लोकनायक **जयप्रकाश नारायण (JP)** के नेतृत्व में व्यापक जनआंदोलन चलाया, जिसे **"सम्पूर्ण क्रांति"** कहा गया।
1. **प्रमुख कारण:** आसमान छूती **महँगाई, खाद्यान्न संकट, बढ़ती बेरोजगारी और प्रशासनिक भ्रष्टाचार** के कारण छात्रों व आम जनता में गहरा आक्रोश था।
2. **परिणाम:** यह आंदोलन देशव्यापी बना और आपातकाल (1975) के बाद **1977 के आम चुनाव में केंद्र में प्रथम गैर-कांग्रेसी (जनता पार्टी) सरकार** (प्रधानमंत्री: मोरारजी देसाई) बनी।', 'In March 1974, Bihar students launched a mass struggle led by **Jayaprakash Narayan (JP)**, celebrated as **Sampoorna Kranti (Total Revolution)**.
1. **Causes:** Severe **inflation, food scarcity, rising unemployment, and government corruption**.
2. **Outcome:** It sparked nationwide political awakening, resulting in **India’s first non-Congress Central Government (Janata Party, PM Morarji Desai) in 1977**.',
    $json$[{"cue_hi":"नेतृत्व: लोकनायक जयप्रकाश नारायण (5 जून 1974, पटना)","cue_en":"Leader: JP (5 June 1974, Patna)"},{"cue_hi":"कारण: महँगाई, बेरोजगारी, भ्रष्टाचार · परिणाम: 1977 जनता सरकार","cue_en":"Causes: Inflation/unemployment · Outcome: 1977 Janata Govt"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नेतृत्व (जयप्रकाश नारायण) व दो मुख्य कारण (महँगाई/बेरोजगारी/भ्रष्टाचार)","criterion_en":"Names JP and states 2 key causes accurately"},{"step_no":2,"marks":1,"criterion_hi":"1977 में प्रथम गैर-कांग्रेसी सरकार बनने का परिणाम लिखने पर","criterion_en":"Mentions the 1977 Janata Party Govt outcome"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0010-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch10', 'दीर्घ उत्तरीय: लोकतंत्र की चुनौतियाँ व सुधार (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'भारतीय लोकतंत्र के समक्ष प्रमुख चुनौतियाँ कौन-कौन सी हैं? लोकतंत्र को सशक्त बनाने के उपाय सुझाएँ।',
    'What are the major challenges before Indian democracy? Suggest concrete measures to strengthen it.',
    NULL, NULL,
    'जातिवाद, परिवारवाद, भ्रष्टाचार, अशिक्षा, क्षेत्रवाद + सुधार उपाय (शिक्षा, RTI, चुनाव सुधार, महिला भागीदारी) लिखें।', 'Cover casteism, dynasty, corruption, illiteracy, regionalism + reforms (education, RTI, electoral reforms, women quota).',
    NULL, NULL,
    'भारत विश्व का सबसे बड़ा लोकतंत्र है, परंतु इसे पूर्णतः परिपक्व और न्यायपूर्ण बनाने के मार्ग में निम्नलिखित प्रमुख चुनौतियाँ विद्यमान हैं:

1. **जातिवाद एवं सांप्रदायिकता:** मतदान और टिकट वितरण में योग्यता के बजाय जाति व धर्म को आधार बनाना सामाजिक सद्भाव को नुकसान पहुँचाता है।
2. **परिवारवाद (वंशवाद):** कई दलों में नेतृत्व एक ही परिवार तक सीमित रहने से योग्य सामान्य कार्यकर्ताओं को अवसर नहीं मिलता।
3. **भ्रष्टाचार तथा धनबल-बाहुबल:** चुनावों में अवैध धन और आपराधिक पृष्ठभूमि के उम्मीदवारों का प्रभाव लोकतंत्र की शुचिता को कमजोर करता है।
4. **अशिक्षा, गरीबी और क्षेत्रवाद:** निरक्षरता व आर्थिक अभाव के कारण कई मतदाता प्रलोभन में आ जाते हैं और संकीर्ण क्षेत्रवाद राष्ट्रीय एकता को क्षति पहुँचाता है।

**लोकतंत्र को सशक्त बनाने के उपाय:**
- **शिक्षा और मतदाता जागरूकता:** शिक्षित नागरिक ही योग्यता के आधार पर निष्पक्ष मतदान कर सकता है।
- **सूचना का अधिकार (RTI) व पारदर्शिता:** सरकारी कामकाज की नियमित सामाजिक अंकेक्षण (Social Audit) हो।
- **चुनावी सुधार व महिला भागीदारी:** राजनीति के अपराधीकरण पर कठोर रोक, चुनावी खर्च पर नियंत्रण तथा पंचायतों की भाँति संसद व विधानसभाओं में महिलाओं की सक्रिय भागीदारी बढ़ाना।', 'India is the world’s largest democracy, yet faces significant internal challenges on its path to deeper democratic maturity:

1. **Casteism & Communalism:** Voting or distributing tickets by caste/religion instead of merit harms social unity.
2. **Dynastic Politics:** Concentrating leadership within one family denies opportunities to deserving grassroots workers.
3. **Corruption, Money & Muscle Power:** Excessive election spending and criminalized candidates erode public trust.
4. **Illiteracy, Poverty & Regionalism:** Limit informed voter judgment and encourage narrow sectional politics.

**Measures to Strengthen Indian Democracy:**
- **Universal Education & Voter Awareness** so citizens vote on performance and character.
- **Active Use of RTI & Social Audits** to enforce administrative transparency.
- **Electoral Reforms & Women’s Representation:** Strict curbs on criminal candidates, transparent party funding, and greater participation of women and youth.',
    $json$[{"cue_hi":"चुनौतियाँ: जातिवाद, परिवारवाद, भ्रष्टाचार/धनबल, अशिक्षा, क्षेत्रवाद","cue_en":"Challenges: Casteism, dynasty, corruption, illiteracy, regionalism"},{"cue_hi":"सुधार: शिक्षा, RTI पारदर्शिता, चुनाव सुधार, महिला भागीदारी","cue_en":"Reforms: Education, RTI, electoral reform, women participation"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भारतीय लोकतंत्र के संदर्भ में संक्षिप्त भूमिका","criterion_en":"Clear introduction framing Indian democracy"},{"step_no":2,"marks":1.5,"criterion_hi":"जातिवाद, परिवारवाद व भ्रष्टाचार जैसी 4 प्रमुख चुनौतियों का स्पष्ट वर्णन","criterion_en":"Explains 4 core challenges clearly"},{"step_no":3,"marks":1.5,"criterion_hi":"शिक्षा, RTI, चुनाव सुधार व महिला भागीदारी जैसे ठोस सुधार उपाय","criterion_en":"Provides concrete institutional and citizen reforms"},{"step_no":4,"marks":1,"criterion_hi":"जागरूक नागरिकों की भूमिका पर प्रभावी निष्कर्ष","criterion_en":"Strong conclusion highlighting active citizenry"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-SST-CH11 — National Income, Money-Savings-Credit & Financial Institutions
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: राष्ट्रीय आय, मुद्रा-साख एवं वित्तीय संस्थाएँ",
  "title_en": "30-Second Mindmap: National Income, Money-Credit & Finance",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst11-root",
    "label_hi": "आय, मुद्रा व वित्तीय संस्थाएँ",
    "label_en": "Income, Money & Finance",
    "subtitle_hi": "हमारी अर्थव्यवस्था-2 · पाठ 2–4 · बिहार बोर्ड 6 अंक",
    "subtitle_en": "Our Economy-2 · Ch 2–4 · BSEB 6 Marks"
  },
  "branches": [
    {
      "id": "sst11-b1",
      "label_hi": "1. राज्य एवं राष्ट्र की आय",
      "label_en": "1. State & National Income",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst11-b1a",
          "label_hi": "दादाभाई नौरोजी (1868): प्रथम आकलन 20 रुपये | CSO स्थापना: 1954 | वित्तीय वर्ष: 1 अप्रैल–31 मार्च",
          "label_en": "Dadabhai Naoroji (1868): Rs. 20 | CSO: 1954 | Financial Year: 1 Apr–31 Mar"
        },
        {
          "id": "sst11-b1b",
          "label_hi": "प्रति व्यक्ति आय = राष्ट्रीय आय / जनसंख्या | भारत शीर्ष: गोवा | बिहार शीर्ष: पटना, न्यूनतम: शिवहर",
          "label_en": "PCI = National Income / Population | Top India: Goa | Bihar: Patna high, Sheohar low"
        }
      ]
    },
    {
      "id": "sst11-b2",
      "label_hi": "2. मुद्रा, बचत एवं साख",
      "label_en": "2. Money, Savings & Credit",
      "color": "#059669",
      "children": [
        {
          "id": "sst11-b2a",
          "label_hi": "वस्तु-विनिमय की कठिनाई -> मुद्रा के 4 कार्य (माध्यम, मापन, संचय, विलम्बित भुगतान)",
          "label_en": "Barter hurdles -> 4 functions of money (medium, measure, store, deferred payment)"
        },
        {
          "id": "sst11-b2b",
          "label_hi": "बचत = आय - उपभोग | प्लास्टिक मुद्रा: ATM/डेबिट/क्रेडिट कार्ड | साख का मुख्य आधार = विश्वास",
          "label_en": "Savings = Income - Consumption | Plastic money: ATM/Cards | Credit core = Trust"
        }
      ]
    },
    {
      "id": "sst11-b3",
      "label_hi": "3. भारतीय वित्तीय प्रणाली व बैंक",
      "label_en": "3. Indian Banking & Finance",
      "color": "#D97706",
      "children": [
        {
          "id": "sst11-b3a",
          "label_hi": "RBI (केंद्रीय बैंक): स्थापना 1 अप्रैल 1935, राष्ट्रीयकरण 1949 | वित्तीय राजधानी: मुंबई",
          "label_en": "RBI (Central Bank): est. 1 Apr 1935, nationalized 1949 | Financial capital: Mumbai"
        },
        {
          "id": "sst11-b3b",
          "label_hi": "14 बैंकों का राष्ट्रीयकरण: 1969 | RRB: 1975 | नाबार्ड (NABARD): 12 जुलाई 1982 | दीर्घकालीन ऋण: भूमि विकास बैंक",
          "label_en": "14 Banks nationalized: 1969 | RRB: 1975 | NABARD: 1982 | Long-term: Land Dev Bank"
        }
      ]
    },
    {
      "id": "sst11-b4",
      "label_hi": "4. सहकारिता व स्वयं सहायता समूह",
      "label_en": "4. Cooperatives & SHGs in Bihar",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst11-b4a",
          "label_hi": "गैर-संस्थागत (महाजन, सेठ — ऊँचा ब्याज) बनाम संस्थागत (बैंक, PACS, सहकारी समिति)",
          "label_en": "Non-institutional (moneylenders) vs Institutional (Banks, PACS, Cooperatives)"
        },
        {
          "id": "sst11-b4b",
          "label_hi": "SHG (15–20 ग्रामीण महिलाएँ, बिहार में \"जीविका\") | प्रो. मो. यूनुस (बांग्लादेश ग्रामीण बैंक)",
          "label_en": "SHG (15–20 rural women, Bihar JEEViKA) | Prof. M. Yunus (Grameen Bank)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst11-sec1",
    "order": 1,
    "heading_hi": "1. राज्य एवं राष्ट्र की आय: GDP, GNP, NNP और प्रति व्यक्ति आय",
    "heading_en": "1. State & National Income: GDP, GNP, NNP & Per Capita Income",
    "analogy_hi": "मान लीजिए एक परिवार में 5 सदस्य मिलकर साल भर में 2,50,000 रुपये कमाते हैं — यह परिवार की **कुल आय (राष्ट्रीय आय जैसी)** हुई। अब 2,50,000 को 5 से भाग दें तो प्रत्येक सदस्य के हिस्से **50,000 रुपये** आए — यही **प्रति व्यक्ति आय (Per Capita Income)** है!",
    "analogy_en": "If a 5-member Bihar family earns Rs. 2,50,000 in a year, that is total family income (like National Income). Dividing Rs. 2,50,000 by 5 gives Rs. 50,000 per person — that is **Per Capita Income (PCI)**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "राष्ट्रीय आय की प्रमुख अवधारणाएँ एवं बिहार-भारत प्रमुख आंकड़े",
      "title_en": "Core National Income Concepts & Bihar-India Board Facts",
      "headers_hi": [
        "अवधारणा / तथ्य",
        "सरल सूत्र / अर्थ",
        "बोर्ड परीक्षा बिंदु (PYQ)"
      ],
      "headers_en": [
        "Concept / Fact",
        "Formula / Meaning",
        "BSEB Exam Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "सकल घरेलू उत्पाद (GDP)",
            "एक वर्ष में देश की सीमा के भीतर उत्पादित सभी अंतिम वस्तुओं व सेवाओं का मौद्रिक मूल्य",
            "विदेशी कंपनियों का भारत के अंदर उत्पादन भी शामिल"
          ],
          "cells_en": [
            "Gross Domestic Product (GDP)",
            "Money value of all final goods & services produced within domestic territory in 1 year",
            "Includes output by foreign firms inside India"
          ]
        },
        {
          "cells_hi": [
            "सकल राष्ट्रीय उत्पाद (GNP)",
            "GDP + विदेशों से प्राप्त शुद्ध साधन आय (भारतीयों की विदेश में आय - विदेशियों की भारत में आय)",
            "देश के नागरिकों द्वारा कुल उत्पादन"
          ],
          "cells_en": [
            "Gross National Product (GNP)",
            "GDP + Net Factor Income from Abroad",
            "Measures output by nationals worldwide"
          ]
        },
        {
          "cells_hi": [
            "शुद्ध राष्ट्रीय उत्पाद (NNP)",
            "GNP - मूल्यह्रास (मशीनों की घिसावट व टूट-फूट का खर्च)",
            "राष्ट्रीय आय की सबसे शुद्ध माप"
          ],
          "cells_en": [
            "Net National Product (NNP)",
            "GNP minus Depreciation (wear and tear)",
            "Purest measure of net national income"
          ]
        },
        {
          "cells_hi": [
            "प्रति व्यक्ति आय (PCI)",
            "कुल राष्ट्रीय आय / देश या राज्य की कुल जनसंख्या",
            "भारत में सर्वाधिक: गोवा | बिहार में सर्वाधिक: पटना, सबसे कम: शिवहर"
          ],
          "cells_en": [
            "Per Capita Income (PCI)",
            "Total National Income / Total Population",
            "Highest India: Goa | Bihar: Patna highest, Sheohar lowest"
          ]
        },
        {
          "cells_hi": [
            "प्रथम अनुमान व संस्था",
            "दादाभाई नौरोजी (1868): 20 रुपये | CSO (केंद्रीय सांख्यिकी संगठन): 1954",
            "पुस्तक: Poverty and Un-British Rule in India"
          ],
          "cells_en": [
            "First Estimate & Agency",
            "Dadabhai Naoroji (1868): Rs. 20 | CSO founded: 1954",
            "Book: Poverty and Un-British Rule in India"
          ]
        },
        {
          "cells_hi": [
            "भारत का वित्तीय वर्ष",
            "1 अप्रैल से 31 मार्च तक",
            "बजट व राष्ट्रीय आय की गणना इसी अवधि में"
          ],
          "cells_en": [
            "India’s Financial Year",
            "1 April to 31 March",
            "Used for budgets & national accounts"
          ]
        }
      ]
    },
    "concept_md_hi": "### राष्ट्रीय आय की गणना की प्रमुख विधियाँ और कठिनाइयाँ\n- **तीन प्रमुख विधियाँ:** (1) उत्पादन गणना विधि, (2) आय गणना विधि, (3) व्यय गणना विधि।\n- **गणना में मुख्य कठिनाइयाँ:** (1) आँकड़ों को एकत्र करने में कठिनाई, (2) **दोहरी गणना (Double Counting)** की संभावना (जैसे गेहूँ, आटा और बिस्कुट तीनों का मूल्य अलग-अलग जोड़ देना), (3) मूल्य के मापन में कठिनाई (घरेलू गृहिणी की सेवाओं का बाजार मूल्य न जुड़ पाना)।\n- **विकास का संबंध:** जब किसी राज्य या देश की राष्ट्रीय आय और प्रति व्यक्ति आय बढ़ती है, तो गरीबी घटती है, बचत व निवेश बढ़ता है और आर्थिक विकास तेज होता है।",
    "concept_md_en": "### Methods & Challenges in Measuring National Income\n- **Three Methods:** Product/Output method, Income method, and Expenditure method.\n- **Key Challenges:** Difficulty collecting unorganized sector data, risk of **double counting** (counting wheat, flour, and bread separately instead of only final value), and unpaid household services.\n- **Historical Milestone:** **Dadabhai Naoroji** made India’s first national income estimate in **1868** (Rs. 20 per capita) in *Poverty and Un-British Rule in India*.",
    "exam_tip_hi": "OMR में 100% पक्का: **बिहार में सर्वाधिक प्रति व्यक्ति आय वाला जिला = पटना**, **सबसे कम = शिवहर**, **भारत में सर्वाधिक = गोवा**, और **भारत का वित्तीय वर्ष = 1 अप्रैल से 31 मार्च**!",
    "exam_tip_en": "100% OMR lock: **Bihar highest PCI = Patna**, **lowest = Sheohar**, **India highest = Goa**, and **Financial Year = 1 April to 31 March**!",
    "glossary_terms": [
      {
        "term_hi": "सकल घरेलू उत्पाद (GDP)",
        "term_en": "Gross Domestic Product",
        "pronunciation_hi": "स-क-ल घ-रे-लू उ-त्पा-द",
        "definition_hi": "किसी देश की भौगोलिक सीमा के भीतर एक वित्तीय वर्ष में उत्पादित सभी अंतिम वस्तुओं और सेवाओं का कुल मौद्रिक मूल्य।",
        "definition_en": "Total monetary value of all final goods and services produced within a country’s borders in one financial year."
      },
      {
        "term_hi": "दोहरी गणना",
        "term_en": "Double Counting",
        "pronunciation_hi": "दो-ह-री ग-ण-ना",
        "definition_hi": "राष्ट्रीय आय में किसी एक ही वस्तु के मूल्य को कच्चे माल और तैयार माल दोनों रूपों में दो बार जोड़ लेने की त्रुटि।",
        "definition_en": "Error of counting the value of an intermediate good more than once in national income."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में सर्वप्रथम राष्ट्रीय आय का अनुमान किसने और कब लगाया था?",
      "q_en": "Who made the first estimate of India’s national income and in which year?",
      "answer_hi": "**दादाभाई नौरोजी** ने **1868 ई.** में (20 रुपये प्रति व्यक्ति आय)।",
      "answer_en": "**Dadabhai Naoroji** in **1868** (Rs. 20 per capita)."
    }
  },
  {
    "id": "sst11-sec2",
    "order": 2,
    "heading_hi": "2. मुद्रा, बचत एवं साख: वस्तु-विनिमय से ATM व डिजिटल भुगतान तक",
    "heading_en": "2. Money, Savings & Credit: From Barter to ATM & Digital Payments",
    "analogy_hi": "पुराने समय में यदि सोनपुर के किसी किसान के पास गेहूँ है और उसे जूते चाहिए, तो उसे ऐसा मोची ढूँढना पड़ता था जिसे ठीक उसी समय गेहूँ की जरूरत हो — इसे **आवश्यकताओं का दोहरा संयोग** कहते हैं। **मुद्रा (रुपया)** के आविष्कार ने इस झंझट को हमेशा के लिए खत्म कर दिया!",
    "analogy_en": "In olden times, a farmer with wheat needing shoes had to find a shoemaker who wanted wheat at the exact same moment — **double coincidence of wants**. The invention of **money** solved this instantly!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मुद्रा का विकास, चार मुख्य कार्य एवं बचत-साख संबंध",
      "title_en": "Evolution of Money, 4 Core Functions & Savings-Credit Link",
      "direction": "LR",
      "steps": [
        {
          "id": "mon1",
          "label_hi": "1. वस्तु-विनिमय प्रणाली",
          "label_en": "1. Barter System",
          "detail_hi": "वस्तु के बदले वस्तु · कठिनाई: दोहरा संयोग, विभाजन व मूल्य संचय की समस्या",
          "detail_en": "Goods for goods · Problem: Double coincidence & divisibility",
          "accent": "slate"
        },
        {
          "id": "mon2",
          "label_hi": "2. धातु व पत्र मुद्रा",
          "label_en": "2. Metallic & Paper Money",
          "detail_hi": "सोना-चाँदी सिक्के -> कागजी नोट (भारत में रुपया, बांग्लादेश में टका, अमेरिका में डॉलर)",
          "detail_en": "Coins -> Paper currency (Rupee in India, Taka in Bangladesh)",
          "accent": "indigo"
        },
        {
          "id": "mon3",
          "label_hi": "3. साख व प्लास्टिक मुद्रा",
          "label_en": "3. Credit & Plastic Money",
          "detail_hi": "चेक, ड्राफ्ट, ATM/डेबिट कार्ड, क्रेडिट कार्ड व UPI डिजिटल भुगतान",
          "detail_en": "Cheques, Drafts, ATM/Debit/Credit Cards & UPI",
          "accent": "emerald"
        },
        {
          "id": "mon4",
          "label_hi": "4. बचत व साख (Credit)",
          "label_en": "4. Savings & Credit",
          "detail_hi": "बचत = आय - उपभोग | साख के आधार: विश्वास, चरित्र, चुकाने की क्षमता व पूँजी",
          "detail_en": "Savings = Income - Consumption | Credit basis: Trust & capacity",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "mon1",
          "to": "mon2",
          "label_hi": "सुविधाजनक",
          "label_en": "Easier trade"
        },
        {
          "from": "mon2",
          "to": "mon3",
          "label_hi": "बैंकिंग युग",
          "label_en": "Banking era"
        },
        {
          "from": "mon3",
          "to": "mon4",
          "label_hi": "पूंजी निर्माण",
          "label_en": "Capital formation"
        }
      ]
    },
    "concept_md_hi": "### मुद्रा के चार प्रमुख कार्य (प्रसिद्ध दोहा सूत्र)\n*\"मुद्रा के हैं कार्य चार — माध्यम, मापन, संचय, आधार (विलम्बित भुगतान)!\"*\n1. **विनिमय का माध्यम:** किसी भी वस्तु/सेवा को खरीदना-बेचना आसान।\n2. **मूल्य का मापक:** हर वस्तु का दाम रुपये में आँका जा सकता है।\n3. **विलम्बित भुगतान का मान:** उधार या किस्त में भविष्य का भुगतान संभव।\n4. **मूल्य का संचय:** अनाज सड़ सकता है, पर मुद्रा को बैंक में वर्षों सुरक्षित रखा जा सकता है।\n\n### मुद्रा पर प्रसिद्ध कथन एवं ATM का अर्थ\n- **हार्टले विदर्स:** *\"मुद्रा वह है जो मुद्रा का कार्य करे।\"*\n- **प्रो. मार्शल:** *\"मुद्रा वह धुरी है जिसके चारों ओर संपूर्ण अर्थविज्ञान चक्कर काटता है।\"*\n- **ATM (स्वचालित टेलर मशीन — Automated Teller Machine):** प्लास्टिक मुद्रा का आधुनिक रूप जिससे 24 घंटे नकदी निकासी व जमा संभव है।\n- **बचत (Savings):** आय तथा उपभोग का अंतर बचत कहलाता है (`Savings = Income - Consumption`)।\n- **साख (Credit):** इसका अर्थ है **\"विश्वास या भरोसा\"**। किसी व्यक्ति को ऋण देते समय उसकी ईमानदारी (चरित्र), चुकाने की क्षमता, पूँजी व ऋण की अवधि देखी जाती है।",
    "concept_md_en": "### Four Core Functions of Money\n1. **Medium of Exchange** (eliminates double coincidence of wants)\n2. **Measure of Value** (common unit of price)\n3. **Standard of Deferred Payments** (enables loans and installments)\n4. **Store of Value** (easy to save safely over time)\n\n### Famous Quotes, ATM & Credit\n- **Hartley Withers:** *\"Money is what money does.\"*\n- **ATM (Automated Teller Machine):** 24x7 plastic money card facility.\n- **Savings:** `S = Y - C` (Income minus Consumption).\n- **Credit (Sakh):** Literally means **trust/confidence** — backed by character, repayment capacity, capital, and loan duration.",
    "exam_tip_hi": "OMR में हर साल आता है: **\"बचत = आय - उपभोग\"**, **\"ए.टी.एम. (ATM) का अर्थ = स्वचालित टेलर मशीन\"**, **\"बांग्लादेश की मुद्रा = टका\"**, और **\"प्लास्टिक मुद्रा = ए.टी.एम. / डेबिट कार्ड\"**!",
    "exam_tip_en": "Repeated OMR gems: **Savings = Income - Consumption**, **ATM = Automated Teller Machine**, **Plastic money = ATM/Debit/Credit card**, **Bangladesh currency = Taka**!",
    "glossary_terms": [
      {
        "term_hi": "वस्तु-विनिमय प्रणाली",
        "term_en": "Barter System",
        "pronunciation_hi": "व-स्तु वि-नि-म-य प्र-णा-ली",
        "definition_hi": "मुद्रा के उपयोग के बिना एक वस्तु के बदले दूसरी वस्तु का सीधा लेन-देन।",
        "definition_en": "Direct exchange of one commodity for another without using money."
      },
      {
        "term_hi": "साख (क्रेडिट)",
        "term_en": "Credit",
        "pronunciation_hi": "सा-ख",
        "definition_hi": "अर्थशास्त्र में साख का अर्थ विश्वास या भरोसा है, जिसके आधार पर कोई व्यक्ति या बैंक ऋण प्रदान करता है।",
        "definition_en": "Trust or credibility enabling a borrower to obtain loans or goods with a promise of future repayment."
      }
    ],
    "quick_check": {
      "q_hi": "आधुनिक युग में ATM/डेबिट कार्ड किस प्रकार की मुद्रा कहलाते हैं और साख का मुख्य आधार क्या है?",
      "q_en": "What type of money is an ATM/Debit card, and what is the primary basis of credit?",
      "answer_hi": "ATM/डेबिट कार्ड **प्लास्टिक मुद्रा** कहलाते हैं; साख का मुख्य आधार **विश्वास (भरोसा)** है।",
      "answer_en": "ATM/Debit cards are **Plastic Money**; the main basis of credit is **Trust**."
    }
  },
  {
    "id": "sst11-sec3",
    "order": 3,
    "heading_hi": "3. भारत की वित्तीय संस्थाएँ: RBI, व्यावसायिक बैंक, NABARD एवं भूमि विकास बैंक",
    "heading_en": "3. Financial Institutions of India: RBI, Commercial Banks, NABARD & Land Dev Banks",
    "analogy_hi": "जैसे हमारे शरीर में हृदय पूरे शरीर में रक्त का संचार नियंत्रित करता है, वैसे ही **भारतीय रिजर्व बैंक (RBI)** देश के सभी बैंकों और मुद्रा प्रवाह का नियंत्रण करता है — इसीलिए RBI को **\"बैंकों का बैंक\"** और भारत का **केंद्रीय बैंक** कहा जाता है!",
    "analogy_en": "Just as the heart regulates blood flow throughout the body, the **Reserve Bank of India (RBI)** regulates currency and all commercial banks — earning the title **Bankers’ Bank** and **Central Bank of India**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय वित्तीय संस्थाओं की संरचना: संस्थागत बनाम गैर-संस्थागत स्रोत",
      "title_en": "Structure of Indian Financial Institutions: Institutional vs Non-Institutional",
      "caption_hi": "भारत की वित्तीय राजधानी: मुंबई · केंद्रीय बैंक: RBI (1 अप्रैल 1935)",
      "caption_en": "Financial Capital of India: Mumbai · Central Bank: RBI (1 April 1935)",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 170,
          "y": 12,
          "width": 300,
          "height": 42,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 38,
          "text_hi": "भारतीय रिजर्व बैंक (RBI) — केंद्रीय बैंक (1935)",
          "text_en": "Reserve Bank of India (RBI) — Central Bank (1935)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 54,
          "x2": 165,
          "y2": 90,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 54,
          "x2": 475,
          "y2": 90,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 94,
          "width": 290,
          "height": 158,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 165,
          "y": 118,
          "text_hi": "संस्थागत वित्त स्रोत (कम ब्याज, सुरक्षित)",
          "text_en": "Institutional Sources (Low Interest, Safe)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 35,
          "y": 146,
          "text_hi": "• व्यावसायिक बैंक (SBI, PNB — 1969 राष्ट्रीयकरण)",
          "text_en": "• Commercial Banks (SBI, PNB — 1969)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 172,
          "text_hi": "• क्षेत्रीय ग्रामीण बैंक (RRB — स्थापना 1975)",
          "text_en": "• Regional Rural Banks (RRB — 1975)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 198,
          "text_hi": "• नाबार्ड (NABARD — कृषि शीर्ष बैंक, 1982)",
          "text_en": "• NABARD (Apex agri bank — 1982)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 35,
          "y": 224,
          "text_hi": "• भूमि विकास बैंक (दीर्घकालीन कृषि ऋण) व PACS",
          "text_en": "• Land Dev Bank (long-term) & PACS",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 94,
          "width": 290,
          "height": 158,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 475,
          "y": 118,
          "text_hi": "गैर-संस्थागत स्रोत (ऊँचा ब्याज, शोषण)",
          "text_en": "Non-Institutional Sources (High Interest)",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 345,
          "y": 146,
          "text_hi": "• महाजन (गाँवों में सबसे प्रमुख गैर-संस्थागत स्रोत)",
          "text_en": "• Moneylenders (Mahajan — largest informal)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 345,
          "y": 172,
          "text_hi": "• सेठ एवं साहूकार",
          "text_en": "• Seth & Sahukar (traders)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 345,
          "y": 198,
          "text_hi": "• व्यापारी एवं रिश्तेदार",
          "text_en": "• Commission agents & relatives",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 345,
          "y": 224,
          "text_hi": "• बिना कागजी लिखा-पढ़ी के ऊँची ब्याज दर",
          "text_en": "• Unregulated, exploitative interest rates",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "start"
        }
      ]
    },
    "concept_md_hi": "### प्रमुख बैंकिंग तिथियाँ एवं व्यावसायिक बैंकों के कार्य\n- **भारतीय रिजर्व बैंक (RBI):** स्थापना **1 अप्रैल 1935**, राष्ट्रीयकरण **1949**, मुख्यालय **मुंबई** (भारत की वित्तीय राजधानी)। ₹1 के नोट को छोड़कर सभी करेंसी नोट RBI जारी करता है (₹1 का नोट भारत सरकार का वित्त मंत्रालय जारी करता है)।\n- **व्यावसायिक बैंकों का राष्ट्रीयकरण:** **19 जुलाई 1969** को 14 बड़े निजी बैंकों का राष्ट्रीयकरण किया गया (और 1980 में 6 और बैंकों का)।\n- **व्यावसायिक बैंकों के 4 प्रमुख कार्य:** (1) जमा स्वीकार करना (स्थायी, चालू, संचयी/बचत, आवर्ती जमा), (2) ऋण प्रदान करना, (3) सामान्य उपयोगिता कार्य (लॉकर, ड्राफ्ट, ATM), (4) एजेंसी कार्य (चेक संग्रहण, बिल भुगतान)।\n- **दीर्घकालीन ऋण संस्था:** किसानों को ट्रैक्टर, पंपसेट व भूमि सुधार हेतु **दीर्घकालीन (5–20 वर्ष) ऋण** देने वाली संस्था को **भूमि विकास बैंक (Land Development Bank)** कहते हैं।",
    "concept_md_en": "### Key Banking Milestones & Commercial Bank Functions\n- **Reserve Bank of India (RBI):** Founded **1 April 1935**, nationalized **1949**, HQ in **Mumbai** (India’s financial capital). Issues all currency notes except the Re. 1 note (issued by Ministry of Finance).\n- **Bank Nationalization:** **14 major commercial banks** nationalized on **19 July 1969**.\n- **Commercial Bank Functions:** Accepting deposits (Fixed, Current, Savings, Recurring), granting loans, agency services, and locker/ATM facilities.\n- **Long-Term Farm Credit:** Provided by **Land Development Banks (Bhumi Vikas Bank)**; apex rural refinance body is **NABARD (12 July 1982)**.",
    "exam_tip_hi": "बोर्ड में लगातार पूछे जाने वाले 5 सवाल: **केंद्रीय बैंक = RBI (1935)**, **वित्तीय राजधानी = मुंबई**, **व्यावसायिक बैंकों का राष्ट्रीयकरण = 1969**, **दीर्घकालीन ऋण = भूमि विकास बैंक**, और **गैर-संस्थागत वित्त का सबसे लोकप्रिय साधन = महाजन**!",
    "exam_tip_en": "Five repeat hits: **Central Bank = RBI (1935)**, **Financial Capital = Mumbai**, **Bank nationalization = 1969**, **Long-term loan = Land Development Bank**, **Top informal lender = Mahajan**!",
    "glossary_terms": [
      {
        "term_hi": "भारतीय रिजर्व बैंक (RBI)",
        "term_en": "Reserve Bank of India",
        "pronunciation_hi": "भा-र-ती-य रि-ज-र्व बैं-क",
        "definition_hi": "भारत का केंद्रीय बैंक (स्थापना 1 अप्रैल 1935) जो मौद्रिक नीति बनाता है, नोट जारी करता है और सभी बैंकों का नियमन करता है।",
        "definition_en": "India’s Central Bank (est. 1 April 1935) regulating currency, monetary policy, and banking."
      },
      {
        "term_hi": "भूमि विकास बैंक",
        "term_en": "Land Development Bank",
        "pronunciation_hi": "भू-मि वि-का-स बैं-क",
        "definition_hi": "किसानों को जमीन बंधक रखकर ट्रैक्टर, सिंचाई व भूमि सुधार के लिए दीर्घकालीन ऋण देने वाला बैंक।",
        "definition_en": "Specialized bank offering long-term agricultural loans against land mortgage."
      }
    ],
    "quick_check": {
      "q_hi": "किसानों को दीर्घकालीन ऋण प्रदान करने वाली संस्था कौन-सी है और भारत की वित्तीय राजधानी किस शहर को कहा जाता है?",
      "q_en": "Which institution provides long-term farm loans, and which city is India’s financial capital?",
      "answer_hi": "दीर्घकालीन ऋण संस्था: **भूमि विकास बैंक** · भारत की वित्तीय राजधानी: **मुंबई**।",
      "answer_en": "Long-term loan body: **Land Development Bank** · Financial capital: **Mumbai**."
    }
  },
  {
    "id": "sst11-sec4",
    "order": 4,
    "heading_hi": "4. बिहार में सहकारिता, सूक्ष्म वित्त (Microfinance) एवं स्वयं सहायता समूह (SHG)",
    "heading_en": "4. Cooperatives, Microfinance & Self-Help Groups (SHG / JEEViKA) in Bihar",
    "analogy_hi": "आपके गाँव की **जीविका दीदियों (Self-Help Group)** को देखिए — 15 से 20 ग्रामीण महिलाएँ हर सप्ताह छोटी-छोटी रकम बचाकर एक साझा कोष बनाती हैं। जब किसी दीदी को सिलाई मशीन, गाय या किराना दुकान के लिए कर्ज चाहिए, तो वह महाजन के 5% मासिक सूद से बचकर अपने समूह व बैंक से सस्ता ऋण पा लेती है!",
    "analogy_en": "Look at **JEEViKA Didis (Self-Help Groups)** in Bihar villages — 15 to 20 rural women pool small regular savings into a shared fund and access low-interest bank credit for sewing machines, dairy, or shops, escaping exploitative moneylenders!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार में सहकारिता एवं सूक्ष्म वित्त (SHG / जीविका) संरचना",
      "title_en": "Cooperative Credit & Microfinance (SHG / JEEViKA) Structure in Bihar",
      "headers_hi": [
        "संस्था / आंदोलन",
        "गठन एवं स्तर",
        "प्रमुख भूमिका व बोर्ड तथ्य"
      ],
      "headers_en": [
        "Institution / Model",
        "Structure & Level",
        "Role & BSEB Key Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "सहकारिता (Cooperative)",
            "न्यूनतम 10 व्यक्ति स्वेच्छा से (मैक्लेगन समिति: 1914)",
            "1904 में सहकारिता साख समिति कानून; 1919 में प्रान्तीय विषय बना"
          ],
          "cells_en": [
            "Cooperative Society",
            "Min. 10 voluntary members (Maclagan Committee: 1914)",
            "1904 Cooperative Credit Act; transferred to provinces in 1919"
          ]
        },
        {
          "cells_hi": [
            "प्रारंभिक कृषि साख समिति (PACS)",
            "ग्राम पंचायत स्तर (बिहार में 8,400+ पैक्स)",
            "किसानों को अल्पकालीन फसल ऋण, खाद-बीज व धान-गेहूँ खरीद"
          ],
          "cells_en": [
            "Primary Agricultural Credit Society (PACS)",
            "Gram Panchayat level in Bihar",
            "Short-term crop loans, fertilizer, and paddy/wheat procurement"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय सहकारी बैंक व राज्य सहकारी बैंक",
            "जिला स्तर (केंद्रीय) एवं राज्य स्तर (शीर्ष)",
            "बिहार में 25 केंद्रीय सहकारी बैंक व 1 राज्य सहकारी बैंक (बिस्कोमान शीर्ष विपणन संस्था)"
          ],
          "cells_en": [
            "Central & State Cooperative Banks",
            "District level & State apex level",
            "25 District Central Cooperative Banks & 1 State Cooperative Bank in Bihar"
          ]
        },
        {
          "cells_hi": [
            "स्वयं सहायता समूह (SHG / जीविका)",
            "15 से 20 ग्रामीण महिलाओं का समूह",
            "छोटी बचत + सस्ता सूक्ष्म ऋण (Microfinance); बांग्लादेश में प्रो. मो. यूनुस (नोबेल 2006) ने लोकप्रिय किया"
          ],
          "cells_en": [
            "Self-Help Group (SHG / JEEViKA)",
            "Group of 15–20 rural women",
            "Thrift + affordable microfinance; popularized by Prof. Muhammad Yunus (Nobel 2006)"
          ]
        }
      ]
    },
    "concept_md_hi": "### सहकारिता के तीन आधारभूत तत्व\n1. इसकी सदस्यता **स्वैच्छिक** होती है (प्रत्येक सबके लिए और सब प्रत्येक के लिए)।\n2. इसका प्रबंध व संचालन **लोकतांत्रिक** (एक सदस्य, एक मत) होता है।\n3. इसका उद्देश्य केवल मुनाफा नहीं, बल्कि **नैतिक व सामाजिक उत्थान** होता है।\n\n### बिहार में स्वयं सहायता समूह (SHG) और जीविका क्रांति\n- बांग्लादेश के अर्थशास्त्री **प्रो. मो. यूनुस** (ग्रामीण बैंक संस्थापक, 2006 शांति नोबेल) के सूक्ष्म वित्त मॉडल से प्रेरित होकर भारत व बिहार में **स्वयं सहायता समूह (SHG)** का अभूतपूर्व विस्तार हुआ।\n- बिहार सरकार के **जीविका (JEEViKA)** कार्यक्रम ने लाखों ग्रामीण महिलाओं को बैंकिंग, पशुपालन, अगरबत्ती-पापड़ उद्योग और आत्मनिर्भरता से जोड़कर महाजनी शोषण को भारी चोट पहुँचाई है।",
    "concept_md_en": "### Three Principles of Cooperation\n1. **Voluntary membership** (\"Each for all and all for each\").\n2. **Democratic control** (one member, one vote).\n3. **Service and socio-economic uplift** over pure profit.\n\n### SHGs & Bihar’s JEEViKA Transformation\n- Inspired by **Prof. Muhammad Yunus’s** microfinance success in Bangladesh (Grameen Bank, 2006 Nobel Peace Prize), **Self-Help Groups (15–20 women)** pool small savings and obtain collateral-free bank loans.\n- Bihar’s **JEEViKA** movement has empowered lakhs of rural women with livelihoods and financial independence.",
    "exam_tip_hi": "OMR में बहुत बार पूछा गया है: **\"सहकारिता प्रान्तीय सरकारों का हस्तांतरित विषय कब बनी?\" -> 1919 ई.** और **\"स्वयं सहायता समूह में सामान्यतः कितने सदस्य होते हैं?\" -> 15 से 20**!",
    "exam_tip_en": "Top OMR facts: **Cooperatives became a provincial subject = 1919**; **Typical SHG size = 15 to 20 members**!",
    "glossary_terms": [
      {
        "term_hi": "स्वयं सहायता समूह (SHG)",
        "term_en": "Self-Help Group",
        "pronunciation_hi": "स्व-यं स-हा-य-ता स-मू-ह",
        "definition_hi": "15–20 ग्रामीण महिलाओं या गरीब परिवारों का स्वैच्छिक समूह जो छोटी बचत एकत्र कर सदस्यों को कम ब्याज पर ऋण देता है।",
        "definition_en": "Voluntary group of 15–20 rural women pooling small savings to provide low-interest micro-loans."
      },
      {
        "term_hi": "सूक्ष्म वित्त (माइक्रोफाइनेंस)",
        "term_en": "Microfinance",
        "pronunciation_hi": "सू-क्ष्म वि-त्त",
        "definition_hi": "गरीब व छोटे उद्यमियों को बिना बड़ी जमानत के कम ब्याज पर छोटे ऋण और बचत सेवाएँ उपलब्ध कराने की व्यवस्था।",
        "definition_en": "Provision of small, low-interest loans and savings services to low-income households without heavy collateral."
      }
    ],
    "quick_check": {
      "q_hi": "स्वयं सहायता समूह (SHG) में सामान्यतः कितने सदस्य होते हैं और सूक्ष्म वित्त के लिए किस बांग्लादेशी अर्थशास्त्री को नोबेल पुरस्कार मिला?",
      "q_en": "How many members typically form an SHG, and which Bangladeshi economist won the Nobel Prize for microfinance?",
      "answer_hi": "SHG में **15 से 20 सदस्य** होते हैं; **प्रो. मो. यूनुस** (ग्रामीण बैंक, 2006 नोबेल)।",
      "answer_en": "**15 to 20 members**; **Prof. Muhammad Yunus** (Grameen Bank, 2006 Nobel Peace Prize)."
    }
  },
  {
    "id": "sst11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT *हमारी अर्थव्यवस्था भाग-2* के पाठ 2 (आय), पाठ 3 (मुद्रा-बचत-साख) और पाठ 4 (हमारी वित्तीय संस्थाएँ) के संपूर्ण अभ्यास प्रश्नोत्तर यहाँ संकलित हैं।",
    "analogy_en": "Complete SCERT *Hamari Arthvyavastha Part-2* Chapters 2, 3 & 4 textbook exercise answers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 2–4 अभ्यास: वस्तुनिष्ठ उत्तर-कुंजी",
      "title_en": "SCERT Ch 2–4 Exercises: Objective Answer Key",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर",
        "प्रमुख तथ्य"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Key Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारत में वित्तीय वर्ष कहा जाता है:",
            "1 अप्रैल से 31 मार्च तक",
            "बजट व आय गणना अवधि"
          ],
          "cells_en": [
            "India’s financial year runs from:",
            "1 April to 31 March",
            "Official budget & accounts period"
          ]
        },
        {
          "cells_hi": [
            "बिहार के किस जिले का प्रति व्यक्ति आय सर्वाधिक है?",
            "पटना (और सबसे कम: शिवहर)",
            "पटना राजधानी व सेवा केंद्र"
          ],
          "cells_en": [
            "Which Bihar district has the highest PCI?",
            "Patna (lowest: Sheohar)",
            "State capital & commercial hub"
          ]
        },
        {
          "cells_hi": [
            "भारत में किस राज्य की प्रति व्यक्ति आय सर्वाधिक है?",
            "गोवा",
            "उच्च पर्यटन व प्रति व्यक्ति आय"
          ],
          "cells_en": [
            "Which Indian state has the highest PCI?",
            "Goa",
            "Leads India in PCI"
          ]
        },
        {
          "cells_hi": [
            "विनिमय का सर्वोत्तम माध्यम क्या है?",
            "मुद्रा",
            "वस्तु-विनिमय की समस्या का हल"
          ],
          "cells_en": [
            "Best medium of exchange:",
            "Money",
            "Solves double coincidence of wants"
          ]
        },
        {
          "cells_hi": [
            "गैर-संस्थागत वित्त प्रदान करने वाला सबसे लोकप्रिय साधन है:",
            "महाजन",
            "ग्रामीण क्षेत्रों में ऊँचा ब्याज"
          ],
          "cells_en": [
            "Most popular non-institutional credit source:",
            "Moneylender (Mahajan)",
            "Informal rural lending"
          ]
        },
        {
          "cells_hi": [
            "भारत का केंद्रीय बैंक कौन है?",
            "रिजर्व बैंक ऑफ इंडिया (RBI)",
            "स्थापना: 1 अप्रैल 1935"
          ],
          "cells_en": [
            "Which is the Central Bank of India?",
            "Reserve Bank of India (RBI)",
            "Founded 1 April 1935"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय अभ्यास प्रश्नोत्तर (2 अंक)\n1. **प्रश्न: प्रति व्यक्ति आय (Per Capita Income) क्या है?**\n   - **उत्तर:** किसी देश की कुल राष्ट्रीय आय को उस देश की कुल जनसंख्या से भाग देने पर जो औसत आय प्राप्त होती है, उसे प्रति व्यक्ति आय कहते हैं। सूत्र: प्रति व्यक्ति आय = राष्ट्रीय आय / कुल जनसंख्या।\n2. **प्रश्न: वस्तु-विनिमय प्रणाली क्या है? इसकी दो कठिनाइयाँ लिखें।**\n   - **उत्तर:** मुद्रा के बिना एक वस्तु के बदले दूसरी वस्तु के प्रत्यक्ष लेन-देन को वस्तु-विनिमय प्रणाली कहते हैं। कठिनाइयाँ: (1) आवश्यकताओं के दोहरे संयोग का अभाव, (2) मूल्य के सामान्य मापक व विभाजन की समस्या।\n3. **प्रश्न: स्वयं सहायता समूह (SHG) से आप क्या समझते हैं?**\n   - **उत्तर:** ग्रामीण क्षेत्रों में 15–20 महिलाओं या गरीब व्यक्तियों का ऐसा अनौपचारिक समूह जो नियमित छोटी बचत एकत्र कर अपने सदस्यों को कम ब्याज पर ऋण उपलब्ध कराता है और बैंकों से जुड़कर स्वरोजगार को बढ़ावा देता है, स्वयं सहायता समूह कहलाता है।\n\n### SCERT दीर्घ उत्तरीय अभ्यास प्रश्नोत्तर (4–5 अंक)\n**प्रश्न: व्यावसायिक बैंकों के प्रमुख कार्यों की विवेचना करें।**\n- **उत्तर:** (1) **जमा स्वीकार करना:** स्थायी (FD), चालू (Current), संचयी (Savings) तथा आवर्ती (RD) जमा खातों में धन सुरक्षित रखना। (2) **ऋण प्रदान करना:** कृषि, उद्योग, शिक्षा व आवास हेतु नकद साख, अधिविकर्ष (Overdraft) व सामान्य ऋण देना। (3) **एजेंसी कार्य:** चेक व बिल का संग्रहण, वेतन/पेंशन भुगतान व धन हस्तांतरण। (4) **सामान्य उपयोगिता कार्य:** लॉकर सुविधा, यात्री चेक, ATM व डिजिटल बैंकिंग।",
    "concept_md_en": "### SCERT Short Answers (2 Marks)\n1. **Per Capita Income:** Average income per person obtained by dividing Total National Income by Total Population.\n2. **Barter System & 2 Problems:** Direct goods-for-goods exchange; hindered by lack of double coincidence of wants and lack of common value measure/divisibility.\n3. **Self-Help Group (SHG):** Group of 15–20 rural women pooling small savings to grant affordable micro-loans and link with banks.\n\n### SCERT Long Answer (4–5 Marks)\n- **Functions of Commercial Banks:** (1) Accepting deposits (FD, Current, Savings, RD), (2) Advancing loans & overdrafts, (3) Agency functions (cheque clearance, transfers), and (4) General utility services (lockers, ATM, digital banking).",
    "exam_tip_hi": "यदि बोर्ड में \"बचत क्या है?\" आए तो **क्रॉउथर का सूत्र** अवश्य लिखें: *\"किसी व्यक्ति की बचत उसकी आय का वह भाग है जो उपभोग पर व्यय नहीं किया जाता (बचत = आय - उपभोग)।\"*",
    "exam_tip_en": "For 2M \"What is Savings?\", always write the crisp equation: **Savings = Income - Consumption**!",
    "glossary_terms": [
      {
        "term_hi": "वित्तीय वर्ष",
        "term_en": "Financial Year",
        "pronunciation_hi": "वि-त्ती-य व-र्ष",
        "definition_hi": "भारत में सरकारी बजट और राष्ट्रीय आय की गणना का 12-माही चक्र: 1 अप्रैल से अगले वर्ष 31 मार्च तक।",
        "definition_en": "India’s 12-month fiscal accounting cycle running from 1 April to 31 March."
      },
      {
        "term_hi": "प्लास्टिक मुद्रा",
        "term_en": "Plastic Money",
        "pronunciation_hi": "प्ला-स्टि-क मु-द्रा",
        "definition_hi": "ATM कार्ड, डेबिट कार्ड और क्रेडिट कार्ड जैसे प्लास्टिक कार्ड जिनके द्वारा नकदी रहित लेन-देन होता है।",
        "definition_en": "ATM, Debit, and Credit cards enabling convenient cashless payments."
      }
    ],
    "quick_check": {
      "q_hi": "व्यावसायिक बैंक किन चार प्रकार के जमा खाते स्वीकार करते हैं?",
      "q_en": "Name the four types of deposits accepted by commercial banks.",
      "answer_hi": "**स्थायी जमा (Fixed), चालू जमा (Current), संचयी/बचत जमा (Savings) और आवर्ती जमा (Recurring)।**",
      "answer_en": "**Fixed Deposit (FD), Current Deposit, Savings Deposit, and Recurring Deposit (RD).**"
    }
  },
  {
    "id": "sst11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "राष्ट्रीय आय, मुद्रा व बैंकिंग से बिहार बोर्ड में प्रतिवर्ष सबसे ज्यादा तथ्यपरक OMR प्रश्न आते हैं — RBI, 1969 राष्ट्रीयकरण, दादाभाई नौरोजी, पटना/शिवहर, भूमि विकास बैंक और 1 अप्रैल–31 मार्च लगभग हर सेट में मिलते हैं।",
    "analogy_en": "National Income, Money, and Banking produce the highest concentration of fact-based OMR questions every year in BSEB — RBI, 1969 nationalization, Naoroji, Patna/Sheohar, Land Development Bank, and Financial Year appear in nearly every paper.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) अर्थशास्त्र पाठ 2–4 PYQ मास्टर बैंक",
      "title_en": "BSEB PYQ Bank (2018–2025) — Economics Ch 2–4",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2018, 2021, 2024",
            "रिजर्व बैंक ऑफ इंडिया (RBI) की स्थापना कब हुई?",
            "1 अप्रैल 1935 (राष्ट्रीयकरण: 1949)"
          ],
          "cells_en": [
            "BSEB 2018, 2021, 2024",
            "When was the Reserve Bank of India established?",
            "1 April 1935 (Nationalized: 1949)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2025",
            "भारत में कितने राष्ट्रीयकृत व्यावसायिक बैंकों का राष्ट्रीयकरण 1969 में हुआ?",
            "14 बैंक (19 जुलाई 1969)"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2025",
            "How many commercial banks were nationalized in 1969?",
            "14 banks (19 July 1969)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023, 2025",
            "दीर्घकालीन ऋण प्रदान करने वाली संस्था कौन-सी है?",
            "भूमि विकास बैंक"
          ],
          "cells_en": [
            "BSEB 2020, 2023, 2025",
            "Which institution provides long-term agricultural loans?",
            "Land Development Bank"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2021, 2024",
            "भारत की वित्तीय राजधानी किस शहर को कहा गया है?",
            "मुंबई"
          ],
          "cells_en": [
            "BSEB 2019, 2021, 2024",
            "Which city is called the financial capital of India?",
            "Mumbai"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2022, 2024",
            "एक रुपये का नोट कौन जारी करता है?",
            "केंद्र सरकार (वित्त मंत्रालय)"
          ],
          "cells_en": [
            "BSEB 2020, 2022, 2024",
            "Who issues the One Rupee note in India?",
            "Central Government (Ministry of Finance)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018, 2023",
            "सन् 1868 में भारत में प्रति व्यक्ति आय 20 रुपये किसने बताई थी?",
            "दादाभाई नौरोजी"
          ],
          "cells_en": [
            "BSEB 2018, 2023",
            "Who estimated India’s PCI at Rs. 20 in 1868?",
            "Dadabhai Naoroji"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ सब्जेक्टिव मॉडल उत्तर (2019–2025)\n1. **ATM क्या है? इसके दो लाभ लिखें। (BSEB 2020, 2023 — 2 अंक)**\n   - **उत्तर:** ATM का पूर्ण रूप **स्वचालित टेलर मशीन (Automated Teller Machine)** है। यह प्लास्टिक मुद्रा का रूप है जिससे ग्राहक गुप्त पिन (PIN) द्वारा 24 घंटे किसी भी समय पैसे निकाल या खाते की शेष राशि जाँच सकते हैं।\n2. **संस्थागत और गैर-संस्थागत वित्तीय स्रोतों में दो अंतर लिखें। (BSEB 2021, 2024 — 2 अंक)**\n   - **उत्तर:** (1) संस्थागत स्रोत (बैंक, सहकारी समिति) सरकार/RBI के नियंत्रण में कम ब्याज पर ऋण देते हैं, जबकि गैर-संस्थागत स्रोत (महाजन, साहूकार) अनियंत्रित व अत्यधिक ब्याज वसूलते हैं। (2) संस्थागत स्रोतों में लिखित पारदर्शिता होती है, जबकि गैर-संस्थागत स्रोतों में शोषण की आशंका अधिक रहती है।\n3. **मुद्रा के प्रमुख आर्थिक महत्व (कार्यों) पर प्रकाश डालें। (BSEB 2019, 2022, 2025 — 4 अंक)**\n   - **उत्तर:** मुद्रा आधुनिक अर्थव्यवस्था की जीवन-रक्त है। यह (1) विनिमय का माध्यम बनकर व्यापार बढ़ाती है, (2) मूल्य का मापक है, (3) मूल्य का संचय कर पूँजी निर्माण व निवेश बढ़ाती है, (4) विलम्बित भुगतान व बैंकिंग साख को संभव बनाती है।",
    "concept_md_en": "### BSEB PYQ Subjective Answers (2019–2025)\n1. **ATM & Benefits (2M):** Automated Teller Machine allows 24x7 cash withdrawal and balance enquiry using a PIN-protected plastic debit card.\n2. **Institutional vs Non-Institutional Finance (2M):** Institutional (Banks, PACS) are RBI-regulated with low interest and transparency; Non-institutional (Mahajans) are unregulated with high exploitative interest.\n3. **Role & Functions of Money (4M):** Medium of exchange, measure of value, store of value enabling capital formation, and standard of deferred payments powering modern credit.",
    "exam_tip_hi": "OMR में कभी न भूलें: **₹1 का नोट -> केंद्र सरकार (वित्त मंत्रालय)**, जबकि **₹2 से ₹500 तक के सभी नोट -> भारतीय रिजर्व बैंक (RBI)** जारी करता है!",
    "exam_tip_en": "Critical OMR distinction: **Re. 1 note = Central Govt (Finance Ministry)**; **Rs. 2 to Rs. 500 notes = RBI**!",
    "glossary_terms": [
      {
        "term_hi": "नाबार्ड (NABARD)",
        "term_en": "NABARD",
        "pronunciation_hi": "ना-बा-र्ड",
        "definition_hi": "राष्ट्रीय कृषि एवं ग्रामीण विकास बैंक (स्थापना 12 जुलाई 1982) — भारत में कृषि व ग्रामीण वित्त की शीर्ष संस्था।",
        "definition_en": "National Bank for Agriculture and Rural Development (est. 12 July 1982), apex rural credit institution."
      },
      {
        "term_hi": "केंद्रीय सांख्यिकी संगठन (CSO)",
        "term_en": "Central Statistical Organisation",
        "pronunciation_hi": "कें-द्री-य सां-ख्यि-की सं-ग-ठ-न",
        "definition_hi": "1954 में स्थापित सरकारी संस्था जो भारत की राष्ट्रीय आय के आधिकारिक आँकड़े तैयार करती है (अब NSO में समाहित)।",
        "definition_en": "National agency set up in 1954 to compile India’s official national income statistics."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में ₹1 का नोट कौन जारी करता है और नाबार्ड (NABARD) की स्थापना कब हुई?",
      "q_en": "Who issues India’s One Rupee note, and when was NABARD established?",
      "answer_hi": "₹1 का नोट: **केंद्र सरकार (वित्त मंत्रालय)** · नाबार्ड (NABARD): **12 जुलाई 1982**।",
      "answer_en": "Re. 1 note: **Central Government (Ministry of Finance)** · NABARD: **12 July 1982**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1868 / 1954",
      "fact_hi": "दादाभाई नौरोजी (1868): भारत की प्रथम PCI = 20 रुपये · CSO स्थापना: 1954।",
      "fact_en": "Dadabhai Naoroji (1868): Rs. 20 PCI · CSO founded: 1954."
    },
    {
      "tag": "1 अप्रै–31 मा.",
      "fact_hi": "भारत का वित्तीय वर्ष: 1 अप्रैल से 31 मार्च।",
      "fact_en": "India’s Financial Year: 1 April to 31 March."
    },
    {
      "tag": "पटना / शिवहर",
      "fact_hi": "बिहार में सर्वाधिक प्रति व्यक्ति आय = पटना, सबसे कम = शिवहर · भारत में शीर्ष = गोवा।",
      "fact_en": "Bihar PCI: Patna highest, Sheohar lowest · India highest: Goa."
    },
    {
      "tag": "1 अप्रैल 1935",
      "fact_hi": "भारतीय रिजर्व बैंक (RBI) की स्थापना (राष्ट्रीयकरण 1949; मुख्यालय मुंबई)।",
      "fact_en": "RBI established 1 April 1935 (nationalized 1949; HQ Mumbai)."
    },
    {
      "tag": "1969 / 1975",
      "fact_hi": "1969: 14 व्यावसायिक बैंकों का राष्ट्रीयकरण · 1975: क्षेत्रीय ग्रामीण बैंक (RRB) स्थापना।",
      "fact_en": "1969: 14 commercial banks nationalized · 1975: RRBs established."
    },
    {
      "tag": "1982 / SHG",
      "fact_hi": "नाबार्ड (NABARD): 12 जुलाई 1982 · स्वयं सहायता समूह (SHG): 15–20 ग्रामीण महिलाएँ।",
      "fact_en": "NABARD: 12 July 1982 · SHG: 15–20 rural women (Bihar JEEViKA)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "₹1 का नोट भी RBI द्वारा जारी मान लेना।",
      "mistake_en": "Assuming RBI issues the Re. 1 note as well.",
      "fix_hi": "₹1 के नोट व सभी सिक्कों का निर्गमन **केंद्र सरकार (वित्त मंत्रालय)** करती है; ₹2 व उससे ऊपर के नोट RBI जारी करता है!",
      "fix_en": "Re. 1 note is issued by the **Central Government (Finance Ministry)**; Rs. 2+ notes are issued by RBI!"
    },
    {
      "mistake_hi": "बिहार में सबसे कम प्रति व्यक्ति आय वाला जिला किशनगंज या गया लिख देना।",
      "mistake_en": "Guessing Kishanganj or Gaya as Bihar’s lowest PCI district.",
      "fix_hi": "SCERT पाठ्यपुस्तक के अनुसार बिहार में **सर्वाधिक PCI = पटना** और **न्यूनतम PCI = शिवहर** याद रखें!",
      "fix_en": "Per SCERT Bihar textbook: **Highest PCI = Patna** and **Lowest PCI = Sheohar**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "RBI, व्यावसायिक बैंकों के कार्य व राष्ट्रीयकरण (1969)",
      "topic_en": "RBI, Commercial Bank Functions & 1969 Nationalization",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "राष्ट्रीय आय, GDP, प्रति व्यक्ति आय व वित्तीय वर्ष",
      "topic_en": "National Income, GDP, PCI & Financial Year",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 3
    },
    {
      "topic_hi": "वस्तु-विनिमय की कठिनाइयाँ, मुद्रा के कार्य व स्वयं सहायता समूह (SHG)",
      "topic_en": "Barter Problems, Money Functions & SHGs",
      "years": [
        "2020",
        "2023",
        "2025"
      ],
      "expected_marks": 4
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
  'bseb-10-sst-ch11',
  3,
  'छात्र GDP/GNP/प्रति व्यक्ति आय की गणना, वस्तु-विनिमय बनाम मुद्रा के कार्य, बचत-साख, RBI व व्यावसायिक बैंकों की भूमिका तथा बिहार में सहकारिता व स्वयं सहायता समूह (जीविका) के महत्व को समझा सकेंगे।',
  'Students will calculate Per Capita Income, contrast barter vs money functions, explain RBI/commercial banks/NABARD, and appreciate SHGs/JEEViKA in rural Bihar.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "राज्य एवं राष्ट्र की आय (परिवार उदाहरण, GDP/GNP/NNP, दादाभाई नौरोजी व बिहार आंकड़े)",
    "phase_en": "State & National Income (Family Analogy, GDP/GNP/PCI & Bihar Data)",
    "teacher_action_hi": "5 सदस्यों वाले परिवार की कुल आय को 5 से भाग देकर प्रति व्यक्ति आय समझाएँ। ब्लैकबोर्ड पर GDP, GNP, NNP, दादाभाई नौरोजी (1868), CSO (1954), वित्तीय वर्ष और पटना-शिवहर तथ्य लिखवाएँ।",
    "teacher_action_en": "Demonstrate PCI using a 5-member family income calculation. Put GDP, GNP, NNP, Naoroji (1868), CSO (1954), and Patna vs Sheohar facts on the board.",
    "student_check_hi": "एक सरल गणित पूछें: \"यदि किसी गाँव की कुल आय 10 लाख और आबादी 200 है, तो प्रति व्यक्ति आय कितनी होगी?\" (5,000 रुपये)।",
    "student_check_en": "Quick mental math: If total income is Rs. 10 lakh and population is 200, what is PCI? (Rs. 5,000)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "वस्तु-विनिमय नाटिका, मुद्रा के 4 कार्य, बचत व साख",
    "phase_en": "Barter Roleplay, 4 Functions of Money, Savings & Credit",
    "teacher_action_hi": "दो छात्रों से गेहूँ-जूता अदला-बदली का 2-मिनट का नाटक कराकर दोहरे संयोग की कठिनाई दिखाएँ। फिर मुद्रा के 4 कार्य (\"माध्यम, मापन, संचय, विलम्बित भुगतान\"), प्लास्टिक मुद्रा (ATM) व बचत = आय - उपभोग समझाएँ।",
    "teacher_action_en": "Run a 2-minute wheat-for-shoes barter skit to illustrate double coincidence of wants. Teach the 4 functions of money, plastic money (ATM), and S = Y - C.",
    "student_check_hi": "छात्रों से पूछें: \"ATM का पूरा नाम क्या है?\" और \"साख का मुख्य आधार क्या है?\"",
    "student_check_en": "Check: Expand ATM and state the core basis of Credit (Trust)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "वित्तीय संस्थाएँ (RBI, व्यावसायिक बैंक, भूमि विकास बैंक) व बिहार जीविका (SHG)",
    "phase_en": "Financial Institutions (RBI, Commercial Banks) & Bihar JEEViKA SHGs",
    "teacher_action_hi": "संस्थागत (बैंक, PACS, नाबार्ड) और गैर-संस्थागत (महाजन) के बीच ब्याज व सुरक्षा का अंतर दिखाएँ। बिहार की जीविका दीदियों के उदाहरण से SHG (15–20 महिलाएँ) का मॉडल समझाकर 4-अंकीय PYQ अभ्यास कराएँ।",
    "teacher_action_en": "Compare institutional banks vs informal moneylenders. Use Bihar’s JEEViKA Didis to illustrate SHGs and practice a 4M commercial bank question.",
    "student_check_hi": "कक्षा से पूछें: \"RBI की स्थापना कब हुई?\", \"₹1 का नोट कौन जारी करता है?\" और \"दीर्घकालीन कृषि ऋण कौन देता है?\"",
    "student_check_en": "Oral drill: RBI founding date, Re. 1 note issuer, and long-term farm credit bank."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड सार: आय, मुद्रा और बैंकिंग सूत्र",
    "heading_en": "Blackboard Box: Income, Money & Banking Keys",
    "points_hi": [
      "प्रति व्यक्ति आय = राष्ट्रीय आय / कुल जनसंख्या | बचत = आय - उपभोग",
      "वित्तीय वर्ष: 1 अप्रैल–31 मार्च | बिहार शीर्ष PCI: पटना, न्यूनतम: शिवहर | भारत शीर्ष: गोवा",
      "RBI: 1 अप्रैल 1935 (राष्ट्रीयकरण 1949) | 14 बैंक राष्ट्रीयकरण: 1969 | नाबार्ड: 1982",
      "₹1 नोट: वित्त मंत्रालय | दीर्घकालीन ऋण: भूमि विकास बैंक | SHG: 15–20 महिलाएँ (जीविका)"
    ],
    "points_en": [
      "PCI = National Income / Population | Savings = Income - Consumption",
      "Financial Year: 1 Apr–31 Mar | Bihar PCI: Patna high, Sheohar low | India: Goa",
      "RBI: 1 Apr 1935 (Nat. 1949) | 14 Banks Nat.: 1969 | NABARD: 1982",
      "Re. 1 Note: Finance Ministry | Long-term: Land Dev Bank | SHG: 15–20 women"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "वस्तु-विनिमय बाजार बनाम रुपया बाजार (5-मिनट खेल)",
    "title_en": "Barter Market vs Rupee Market (5-Min Game)",
    "materials_hi": "कागज की 6 पर्चियाँ (गेहूँ, जूता, कलम, दूध, किताब, 50 रुपये का काल्पनिक नोट)",
    "materials_en": "6 paper slips (wheat, shoes, pen, milk, book, mock Rs. 50 note)",
    "steps_hi": "पहले दौर में 5 छात्रों को बिना पैसे के अपनी मनपसंद वस्तु बदलने को कहें — वे अटक जाएँगे। दूसरे दौर में \"50 रुपये\" की पर्ची दें और देखें कि लेन-देन 30 सेकंड में पूरा हो गया!",
    "steps_en": "Round 1: 5 students try trading goods directly without money and experience deadlock. Round 2: Introduce the mock Rs. 50 note and watch every trade finish in 30 seconds!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "RBI, 14 बैंकों के राष्ट्रीयकरण, RRB, NABARD और CSO की स्थापना वर्ष तथा मुद्रा के 4 कार्य लिखें।",
    "task_en": "Write founding years of RBI, 14-bank nationalization, RRB, NABARD, and CSO plus 4 functions of money."
  },
  {
    "level": "BOARD",
    "task_hi": "स्वयं सहायता समूह (2 अंक) और व्यावसायिक बैंकों के प्रमुख कार्य (4 अंक) के बोर्ड-मानक उत्तर लिखें।",
    "task_en": "Write BSEB answers on Self-Help Groups (2M) and Functions of Commercial Banks (4M)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने गाँव या मोहल्ले में किसी जीविका दीदी या बैंक खाताधारक से पूछकर लिखें कि महाजन की जगह बैंक/SHG से ऋण लेना क्यों सुरक्षित है।",
    "task_en": "Interview a local SHG member or bank account holder and write 5 lines on why bank/SHG credit beats moneylenders."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"केंद्रीय बैंक (RBI)\" और \"स्टेट बैंक ऑफ इंडिया (SBI)\" में भ्रमित होकर SBI को केंद्रीय बैंक लिख देते हैं।",
    "misconception_en": "Students confuse SBI with India’s Central Bank.",
    "correction_hi": "स्पष्ट करें कि **SBI भारत का सबसे बड़ा व्यावसायिक बैंक** है, जबकि **भारतीय रिजर्व बैंक (RBI)** देश का केंद्रीय बैंक है!",
    "correction_en": "Clarify: **SBI is India’s largest commercial bank**, while **RBI is the Central Bank**!"
  },
  {
    "misconception_hi": "छात्र GDP और GNP को बिल्कुल एक समान मान लेते हैं।",
    "misconception_en": "Students treat GDP and GNP as identical.",
    "correction_hi": "याद कराएँ: **GDP = देश की भौगोलिक सीमा** (घरेलू), जबकि **GNP = देश के नागरिकों** द्वारा देश + विदेश दोनों में अर्जित आय!",
    "correction_en": "Contrast cleanly: **GDP = domestic border**; **GNP = citizens’ output worldwide**!"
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
    '10000015-0011-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch11', 'राष्ट्रीय आय प्रमुख तथ्य', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'दादाभाई नौरोजी, CSO, वित्तीय वर्ष और बिहार के शीर्ष/न्यूनतम PCI जिले कौन-से हैं?',
    'Recall Dadabhai Naoroji, CSO, India’s Financial Year, and Bihar’s highest/lowest PCI districts.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "प्रथम आय अनुमान (1868) · CSO स्थापना · वित्तीय वर्ष · बिहार में सर्वाधिक व सबसे कम PCI जिला?",
  "front_en": "First PCI estimate (1868) · CSO year · Financial Year · Bihar highest/lowest PCI districts?",
  "back_hi": "दादाभाई नौरोजी (1868, 20 रुपये) · CSO: 1954 · वित्तीय वर्ष: 1 अप्रैल–31 मार्च · बिहार: पटना (सर्वाधिक), शिवहर (सबसे कम)।",
  "back_en": "Dadabhai Naoroji (1868, Rs. 20) · CSO: 1954 · Financial Year: 1 Apr–31 Mar · Bihar: Patna (highest), Sheohar (lowest).",
  "pronunciation_hi": "दा-दा-भा-ई नौ-रो-जी · वि-त्ती-य व-र्ष · प-ट-ना · शि-व-ह-र",
  "mnemonic_hi": "याद करें: प से पटना (पीक/टॉप) और श से शिवहर (शॉर्ट/न्यूनतम)!",
  "mnemonic_en": "Patna = Peak PCI in Bihar; Sheohar = Lowest PCI!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch11', 'बैंकिंग एवं वित्त तिथियाँ', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'RBI, 14 बैंकों के राष्ट्रीयकरण, RRB और NABARD के स्थापना वर्ष क्या हैं?',
    'What are the founding/milestone years of RBI, 14-bank nationalization, RRB, and NABARD?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "RBI · 14 बैंकों का राष्ट्रीयकरण · क्षेत्रीय ग्रामीण बैंक (RRB) · नाबार्ड (NABARD) — सटीक वर्ष बताएँ।",
  "front_en": "Exact years for RBI, 14-Bank Nationalization, RRB, and NABARD?",
  "back_hi": "RBI: 1 अप्रैल 1935 (राष्ट्रीयकरण 1949) · 14 बैंक राष्ट्रीयकरण: 1969 · RRB: 1975 · नाबार्ड: 12 जुलाई 1982।",
  "back_en": "RBI: 1 Apr 1935 (nat. 1949) · 14 Banks: 1969 · RRB: 1975 · NABARD: 12 July 1982.",
  "pronunciation_hi": "रि-ज-र्व बैं-क · रा-ष्ट्री-य-क-र-ण · ना-बा-र्ड",
  "mnemonic_hi": "सीढ़ी याद करें: 35 (RBI) -> 69 (14 बैंक) -> 75 (RRB) -> 82 (NABARD)!",
  "mnemonic_en": "Banking ladder: 1935 -> 1969 -> 1975 -> 1982!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch11', 'वित्तीय संस्था मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की वित्तीय संस्था/अवधारणा को स्तंभ B के सही विवरण से मिलाएँ:',
    'Match each financial body/concept in Column A with its exact description in Column B:',
    NULL, NULL,
    'RBI केंद्रीय बैंक है, भूमि विकास बैंक दीर्घकालीन ऋण देता है, महाजन गैर-संस्थागत है और SHG में 15–20 सदस्य होते हैं।', 'RBI is Central Bank, Land Dev Bank gives long-term credit, Mahajan is informal, SHG has 15–20 women.',
    'RBI -> भारत का केंद्रीय बैंक, भूमि विकास बैंक -> दीर्घकालीन कृषि ऋण, महाजन -> गैर-संस्थागत स्रोत, SHG -> 15–20 महिलाओं का समूह।', 'RBI -> Central Bank; Land Dev Bank -> Long-term farm credit; Mahajan -> Informal; SHG -> 15–20 women.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each financial term with its correct role",
  "pairs": [
    {
      "id": "sst11-m1",
      "left_hi": "भारतीय रिजर्व बैंक (RBI)",
      "left_en": "Reserve Bank of India",
      "right_hi": "भारत का केंद्रीय बैंक (1935)",
      "right_en": "Central Bank of India (1935)"
    },
    {
      "id": "sst11-m2",
      "left_hi": "भूमि विकास बैंक",
      "left_en": "Land Development Bank",
      "right_hi": "दीर्घकालीन कृषि ऋण",
      "right_en": "Long-term agricultural credit"
    },
    {
      "id": "sst11-m3",
      "left_hi": "महाजन व साहूकार",
      "left_en": "Mahajan & Moneylenders",
      "right_hi": "गैर-संस्थागत वित्त स्रोत",
      "right_en": "Non-institutional credit source"
    },
    {
      "id": "sst11-m4",
      "left_hi": "स्वयं सहायता समूह (SHG)",
      "left_en": "Self-Help Group (SHG)",
      "right_hi": "15 से 20 ग्रामीण महिलाओं का समूह",
      "right_en": "Group of 15–20 rural women"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch11', 'प्रति व्यक्ति आय सूत्र', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'प्रति व्यक्ति आय की सटीक परिभाषा क्रमबद्ध करें:',
    'Assemble the exact definition of Per Capita Income in Hindi:',
    NULL, NULL,
    'राष्ट्रीय आय को कुल जनसंख्या से भाग देने पर प्रति व्यक्ति आय मिलती है।', 'Dividing National Income by Total Population gives Per Capita Income.',
    'राष्ट्रीय आय को कुल जनसंख्या से भाग देने पर प्रति व्यक्ति आय प्राप्त होती है।', 'Dividing National Income by Total Population yields Per Capita Income.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रति व्यक्ति आय का सूत्र वाक्य सजाएँ",
  "prompt_en": "Build the formula sentence for Per Capita Income",
  "grammar_formula": "राष्ट्रीय आय + कुल जनसंख्या से भाग + प्रति व्यक्ति आय",
  "tokens": [
    "राष्ट्रीय आय को",
    "कुल जनसंख्या से",
    "भाग देने पर",
    "प्रति व्यक्ति आय",
    "प्राप्त होती है"
  ],
  "distractors": [
    "गुणा करने पर",
    "कुल बचत"
  ],
  "correct_sentence": "राष्ट्रीय आय को कुल जनसंख्या से भाग देने पर प्रति व्यक्ति आय प्राप्त होती है",
  "pronunciation_hi": "रा-ष्ट्री-य आ-य को कु-ल ज-न-सं-ख्या से भा-ग दे-ने प-र प्र-ति व्य-क्ति आ-य"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch11', 'मुद्रा के चार कार्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2022',
    'मुद्रा की प्रसिद्ध परिभाषा (हार्टले विदर्स) और कार्य वाक्य बनाएँ:',
    'Build the classic textbook statement defining money’s primary role:',
    NULL, NULL,
    '"मुद्रा विनिमय का" से आरम्भ करें।', 'Start with "मुद्रा विनिमय का".',
    'मुद्रा विनिमय का सर्वोत्तम माध्यम और मूल्य का सामान्य मापक है।', 'Money is the best medium of exchange and common measure of value.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मुद्रा के मुख्य कार्य का मानक वाक्य बनाएँ",
  "prompt_en": "Construct the textbook sentence on money’s core functions",
  "grammar_formula": "मुद्रा + विनिमय का माध्यम + मूल्य का मापक",
  "tokens": [
    "मुद्रा",
    "विनिमय का",
    "सर्वोत्तम माध्यम और",
    "मूल्य का",
    "सामान्य मापक है"
  ],
  "distractors": [
    "वस्तु-विनिमय का",
    "केवल कागज है"
  ],
  "correct_sentence": "मुद्रा विनिमय का सर्वोत्तम माध्यम और मूल्य का सामान्य मापक है",
  "pronunciation_hi": "मु-द्रा वि-नि-म-य का स-र्वो-त्त-म मा-ध्य-म औ-र मू-ल्य का सा-मा-न्य मा-प-क है"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch11', 'ग्रामीण कृषि वित्त प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'नालंदा के एक छोटे किसान को सिंचाई पंपसेट व ट्रैक्टर के लिए 8 वर्ष की अवधि का सस्ता संस्थागत ऋण चाहिए। सबसे उपयुक्त वित्तीय संस्था कौन-सी होगी?',
    'A Nalanda farmer needs an affordable 8-year institutional loan for a pump-set and tractor. Which financial source is most suitable?',
    NULL, NULL,
    'दीर्घकालीन कृषि ऋण देने वाले विशेष संस्थागत बैंक को चुनें।', 'Pick the specialized institutional bank built for long-term farm investment.',
    'भूमि विकास बैंक (Land Development Bank) और संस्थागत कृषि बैंक किसानों को पंपसेट, ट्रैक्टर व भूमि सुधार के लिए कम ब्याज पर दीर्घकालीन ऋण देते हैं।', 'Land Development Banks specialize in affordable long-term loans for tractors, pump-sets, and land improvement.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "ग्रामीण बिहार वित्त निर्णय: दीर्घकालीन कृषि ऋण का चयन",
  "scene_title_en": "Rural Bihar Finance Lab: Choosing Long-Term Farm Credit",
  "prompt_hi": "किसान को महाजनी कर्ज के जाल से बचाने हेतु सबसे उपयुक्त संस्था चुनें:",
  "prompt_en": "Select the safest, most appropriate institution for an 8-year agricultural loan:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "गाँव के महाजन से 5% मासिक (60% वार्षिक) सूद पर बिना रसीद का कर्ज लेना",
      "label_en": "Borrow from a village moneylender at 60% annual interest without receipts"
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "केंद्रीय सांख्यिकी संगठन (CSO) से ऋण आवेदन करना",
      "label_en": "Apply for a farm loan at the Central Statistical Organisation (CSO)"
    },
    {
      "id": "c3",
      "icon": "PenTool",
      "label_hi": "फसल उगने से पहले आधे दाम पर अनाज व्यापारी के पास गिरवी रख देना",
      "label_en": "Pledge the upcoming harvest to a trader at half price"
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "भूमि विकास बैंक (या संस्थागत कृषि बैंक) से कम ब्याज पर दीर्घकालीन कृषि ऋण प्राप्त करना",
      "label_en": "Obtain a low-interest long-term agricultural loan from the Land Development Bank"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch11', 'भारत का वित्तीय वर्ष MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'भारत में "वित्तीय वर्ष (Financial Year)" किस अवधि को कहा जाता है?',
    'Which period is recognized as the "Financial Year" in India?',
    $json$[{"key":"A","text_hi":"1 जनवरी से 31 दिसम्बर तक","text_en":"1 January to 31 December"},{"key":"B","text_hi":"1 जुलाई से 30 जून तक","text_en":"1 July to 30 June"},{"key":"C","text_hi":"1 सितम्बर से 31 अगस्त तक","text_en":"1 September to 31 August"},{"key":"D","text_hi":"1 अप्रैल से 31 मार्च तक","text_en":"1 April to 31 March"}]$json$::jsonb, 'D',
    'अप्रैल महीने के पहले दिन से अगले वर्ष मार्च के अंतिम दिन तक।', 'Runs from the first day of April to the last day of March next year.',
    'भारत में वित्तीय वर्ष 1 अप्रैल से 31 मार्च तक होता है।', 'India’s Financial Year runs from 1 April to 31 March.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch11', 'बिहार सर्वाधिक PCI MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'बिहार के किस जिले की प्रति व्यक्ति आय सर्वाधिक है?',
    'Which district of Bihar has the highest Per Capita Income?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"गया","text_en":"Gaya"},{"key":"C","text_hi":"शिवहर","text_en":"Sheohar"},{"key":"D","text_hi":"नालंदा","text_en":"Nalanda"}]$json$::jsonb, 'A',
    'बिहार की राजधानी और सबसे बड़ा व्यापारिक व सेवा केंद्र।', 'State capital and largest commercial/service hub.',
    'बिहार में सर्वाधिक प्रति व्यक्ति आय पटना जिले की है तथा सबसे कम शिवहर जिले की।', 'Patna has the highest PCI in Bihar, while Sheohar has the lowest.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch11', 'RBI स्थापना MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारतीय रिजर्व बैंक (RBI) की स्थापना किस वर्ष हुई थी?',
    'In which year was the Reserve Bank of India (RBI) established?',
    $json$[{"key":"A","text_hi":"1934","text_en":"1934"},{"key":"B","text_hi":"1935","text_en":"1935"},{"key":"C","text_hi":"1948","text_en":"1948"},{"key":"D","text_hi":"1951","text_en":"1951"}]$json$::jsonb, 'B',
    '1934 के अधिनियम के तहत 1 अप्रैल 1935 को इसकी स्थापना हुई।', 'Founded on 1 April 1935 under the RBI Act 1934.',
    'भारतीय रिजर्व बैंक (RBI) की स्थापना 1 अप्रैल 1935 को हुई थी और राष्ट्रीयकरण 1949 में।', 'RBI was established on 1 April 1935.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch11', 'व्यावसायिक बैंक राष्ट्रीयकरण MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'भारत में 14 प्रमुख व्यावसायिक बैंकों का राष्ट्रीयकरण कब किया गया था?',
    'When were 14 major commercial banks nationalized in India?',
    $json$[{"key":"A","text_hi":"1966","text_en":"1966"},{"key":"B","text_hi":"1980","text_en":"1980"},{"key":"C","text_hi":"1969","text_en":"1969"},{"key":"D","text_hi":"1975","text_en":"1975"}]$json$::jsonb, 'C',
    'जुलाई 1969 में बैंकिंग को गाँवों व किसानों तक पहुँचाने हेतु यह कदम उठाया गया।', 'Carried out in July 1969 to expand banking to rural India.',
    '19 जुलाई 1969 को भारत के 14 बड़े व्यावसायिक बैंकों का राष्ट्रीयकरण किया गया था।', '14 major commercial banks were nationalized on 19 July 1969.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch11', 'एक रुपया नोट MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'भारत में एक रुपये (₹1) का नोट निम्नलिखित में से किसके द्वारा जारी किया जाता है?',
    'Who issues the One Rupee (Re. 1) currency note in India?',
    $json$[{"key":"A","text_hi":"केंद्र सरकार (वित्त मंत्रालय)","text_en":"Central Government (Ministry of Finance)"},{"key":"B","text_hi":"भारतीय रिजर्व बैंक (RBI)","text_en":"Reserve Bank of India (RBI)"},{"key":"C","text_hi":"स्टेट बैंक ऑफ इंडिया (SBI)","text_en":"State Bank of India (SBI)"},{"key":"D","text_hi":"नाबार्ड (NABARD)","text_en":"NABARD"}]$json$::jsonb, 'A',
    'इस पर RBI गवर्नर के नहीं बल्कि भारत सरकार के वित्त सचिव के हस्ताक्षर होते हैं।', 'Bears the signature of the Finance Secretary, not the RBI Governor.',
    'भारत में ₹1 का नोट केंद्र सरकार का वित्त मंत्रालय जारी करता है; शेष सभी नोट RBI जारी करता है।', 'The Ministry of Finance (Central Govt) issues the Re. 1 note.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch11', 'Exam Pool: दादाभाई नौरोजी 1868', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'भारत में सर्वप्रथम राष्ट्रीय आय का अनुमान 1868 ई. में किसने लगाया था?',
    'Who first estimated India’s national income in 1868?',
    $json$[{"key":"A","text_hi":"प्रो. पी.सी. महालनोबिस","text_en":"Prof. P.C. Mahalanobis"},{"key":"B","text_hi":"दादाभाई नौरोजी","text_en":"Dadabhai Naoroji"},{"key":"C","text_hi":"अमर्त्य सेन","text_en":"Amartya Sen"},{"key":"D","text_hi":"डॉ. वी.के.आर.वी. राव","text_en":"Dr. V.K.R.V. Rao"}]$json$::jsonb, 'B',
    'इन्होंने "पॉवर्टी एंड अन-ब्रिटिश रूल इन इंडिया" पुस्तक में प्रति व्यक्ति आय 20 रुपये बताई थी।', 'Author of "Poverty and Un-British Rule in India" who estimated PCI at Rs. 20.',
    'दादाभाई नौरोजी ने 1868 में भारत की राष्ट्रीय आय का प्रथम अनुमान लगाया था।', 'Dadabhai Naoroji produced India’s first national income estimate in 1868.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch11', 'Exam Pool: दीर्घकालीन ऋण संस्था', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'निम्नलिखित में से कौन-सी संस्था किसानों को दीर्घकालीन ऋण प्रदान करती है?',
    'Which of the following institutions provides long-term loans to farmers?',
    $json$[{"key":"A","text_hi":"कृषक महाजन","text_en":"Village Moneylender"},{"key":"B","text_hi":"प्राथमिक कृषि साख समिति","text_en":"Primary Agricultural Credit Society"},{"key":"C","text_hi":"भूमि विकास बैंक","text_en":"Land Development Bank"},{"key":"D","text_hi":"साहूकार","text_en":"Sahukar"}]$json$::jsonb, 'C',
    'यह बैंक जमीन बंधक रखकर 5 से 20 वर्षों का ऋण देता है।', 'Grants 5–20 year loans against land mortgage for tractors and irrigation.',
    'भूमि विकास बैंक किसानों को दीर्घकालीन कृषि ऋण प्रदान करने वाली प्रमुख संस्था है।', 'Land Development Banks specialize in long-term agricultural loans.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch11', 'Exam Pool: सहकारिता 1919', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'भारत में सहकारिता प्रान्तीय सरकारों का हस्तांतरित विषय किस वर्ष बनी थी?',
    'In which year did cooperation become a transferred subject under provincial governments in India?',
    $json$[{"key":"A","text_hi":"1904","text_en":"1904"},{"key":"B","text_hi":"1914","text_en":"1914"},{"key":"C","text_hi":"1929","text_en":"1929"},{"key":"D","text_hi":"1919","text_en":"1919"}]$json$::jsonb, 'D',
    'मॉण्टेग्यू-चेम्सफोर्ड सुधार के वर्ष (1919) को याद करें।', 'Recall the year of the Montagu-Chelmsford Reforms (1919).',
    '1919 के सुधारों के तहत सहकारिता प्रान्तीय सरकारों का हस्तांतरित विषय बन गई।', 'Cooperation became a provincial transferred subject in 1919.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch11', 'लघु उत्तरीय: स्वयं सहायता समूह (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'स्वयं सहायता समूह (SHG) क्या है? बिहार की ग्रामीण महिलाओं के लिए इसके दो लाभ लिखें।',
    'What is a Self-Help Group (SHG)? State two benefits it offers rural women in Bihar.',
    NULL, NULL,
    '15–20 ग्रामीण महिलाएँ, छोटी बचत, कम ब्याज ऋण, महाजन से मुक्ति व जीविका लिखें।', 'Mention 15–20 women, regular savings, low-interest credit, and Bihar’s JEEViKA.',
    NULL, NULL,
    '**स्वयं सहायता समूह (SHG)** ग्रामीण क्षेत्रों में **15 से 20 महिलाओं** (या गरीब परिवारों) का एक स्वैच्छिक संगठन है जो नियमित छोटी बचत इकट्ठा कर साझा कोष बनाता है।
1. **महाजनी शोषण से मुक्ति:** समूह के सदस्यों को बिना भारी जमानत के कम ब्याज दर पर बैंक व समूह से ऋण मिल जाता है।
2. **महिला सशक्तिकरण व स्वरोजगार:** बिहार में **"जीविका"** के माध्यम से महिलाएँ पशुपालन, सिलाई व छोटे व्यवसाय कर आर्थिक रूप से आत्मनिर्भर बन रही हैं।', 'A **Self-Help Group (SHG)** is a voluntary rural group of **15–20 women** who pool small regular savings into a common fund.
1. **Freedom from Moneylenders:** Members access low-interest micro-loans and bank linkage without heavy collateral.
2. **Women’s Empowerment:** Through Bihar’s **JEEViKA**, women launch dairy, tailoring, and small enterprises.',
    $json$[{"cue_hi":"15–20 ग्रामीण महिलाएँ + छोटी नियमित बचत","cue_en":"15–20 rural women + regular thrift"},{"cue_hi":"सस्ता सूक्ष्म ऋण + महाजन से मुक्ति + बिहार जीविका","cue_en":"Affordable microcredit + JEEViKA empowerment"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"SHG की परिभाषा व सदस्य संख्या (15–20) का सही उल्लेख","criterion_en":"Defines SHG and mentions 15–20 members"},{"step_no":2,"marks":1,"criterion_hi":"दो प्रमुख लाभ (कम ब्याज ऋण/महाजन से मुक्ति व स्वरोजगार/जीविका)","criterion_en":"Lists 2 concrete benefits for rural women"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0011-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch11', 'दीर्घ उत्तरीय: व्यावसायिक बैंकों के कार्य (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'व्यावसायिक बैंक किसे कहते हैं? इनके प्रमुख कार्यों का सविस्तार वर्णन करें।',
    'What are Commercial Banks? Explain their major functions in detail.',
    NULL, NULL,
    'परिभाषा + (1) जमा स्वीकार करना (4 खाते), (2) ऋण देना, (3) एजेंसी कार्य, (4) सामान्य उपयोगिता कार्य लिखें।', 'Define commercial banks + explain Deposits (4 types), Loans, Agency functions, and General utility services.',
    NULL, NULL,
    'वे संस्थागत वित्तीय संस्थाएँ जो जनता से अतिरिक्त धन जमा के रूप में स्वीकार करती हैं और जरूरतमंद व्यक्तियों, किसानों व उद्योगों को ब्याज पर ऋण प्रदान करती हैं, **व्यावसायिक बैंक** कहलाती हैं (जैसे SBI, PNB)। भारत में **1969** में 14 प्रमुख व्यावसायिक बैंकों का राष्ट्रीयकरण हुआ। इनके चार प्रमुख कार्य हैं:

1. **जमा राशि स्वीकार करना:** बैंक चार प्रकार के खातों में धन जमा करते हैं — (क) **स्थायी जमा (Fixed Deposit)**, (ख) **चालू जमा (Current Account)**, (ग) **संचयी/बचत जमा (Savings Account)** तथा (घ) **आवर्ती जमा (Recurring Deposit)**।
2. **ऋण प्रदान करना:** बैंक जमा राशि का एक हिस्सा नकद कोष में रखकर शेष राशि कृषि, व्यापार, उद्योग, शिक्षा व आवास हेतु नकद साख, अधिविकर्ष (Overdraft) व सामान्य ऋण के रूप में उधार देते हैं।
3. **एजेंसी संबंधी कार्य:** बैंक ग्राहकों के प्रतिनिधि बनकर चेक व ड्राफ्ट का भुगतान, ब्याज व लाभांश का संग्रहण, बिजली बिल भुगतान तथा धन हस्तांतरण (NEFT/UPI) करते हैं।
4. **सामान्य उपयोगिता कार्य:** मूल्यवान वस्तुओं की सुरक्षा हेतु **लॉकर सुविधा**, ATM/डेबिट कार्ड, विदेशी मुद्रा विनिमय तथा साख-प्रमाणपत्र जारी करना।', '**Commercial Banks** (e.g., SBI, PNB) are regulated financial institutions that accept public deposits and lend money for productive purposes. In **1969**, 14 major Indian commercial banks were nationalized. Their four primary functions are:

1. **Accepting Deposits:** Through four main account types — **Fixed Deposit (FD)**, **Current Account**, **Savings Account**, and **Recurring Deposit (RD)**.
2. **Advancing Loans:** Lending funds for agriculture, trade, industry, education, and housing via cash credit, overdrafts, and term loans.
3. **Agency Functions:** Collecting cheques/dividends, paying utility bills, and transferring funds on behalf of customers.
4. **General Utility Services:** Safe-deposit **lockers**, ATM/Debit cards, foreign exchange, and credit letters.',
    $json$[{"cue_hi":"जमा के 4 खाते: स्थायी (FD), चालू, संचयी (बचत), आवर्ती (RD)","cue_en":"4 Deposits: Fixed, Current, Savings, Recurring"},{"cue_hi":"4 मुख्य कार्य: जमा, ऋण, एजेंसी, उपयोगिता (लॉकर/ATM)","cue_en":"4 Functions: Deposits, Loans, Agency, Utility"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"व्यावसायिक बैंक की परिभाषा व उदाहरण (SBI/PNB, 1969)","criterion_en":"Defines commercial banks with examples"},{"step_no":2,"marks":1.5,"criterion_hi":"जमा स्वीकार करने के चारों प्रकार (FD, चालू, बचत, RD) का उल्लेख","criterion_en":"Covers all 4 deposit account types accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"ऋण प्रदान करने व एजेंसी कार्यों का स्पष्ट विवरण","criterion_en":"Explains lending and agency functions clearly"},{"step_no":4,"marks":1,"criterion_hi":"सामान्य उपयोगिता कार्य (लॉकर/ATM) एवं निष्कर्ष","criterion_en":"Covers utility services and concluding summary"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-SST-CH12 — Employment & Services, Globalization & Consumer Protection
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रोजगार-सेवाएँ, वैश्वीकरण एवं उपभोक्ता संरक्षण",
  "title_en": "30-Second Mindmap: Services, Globalization & Consumer Rights",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst12-root",
    "label_hi": "सेवा, वैश्वीकरण व उपभोक्ता",
    "label_en": "Services, Globalization & Consumers",
    "subtitle_hi": "हमारी अर्थव्यवस्था-2 · पाठ 5–7 · बिहार बोर्ड 6 अंक",
    "subtitle_en": "Our Economy-2 · Ch 5–7 · BSEB 6 Marks"
  },
  "branches": [
    {
      "id": "sst12-b1",
      "label_hi": "1. रोजगार एवं सेवा क्षेत्र",
      "label_en": "1. Employment & Services",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst12-b1a",
          "label_hi": "मानव पूँजी के 5 घटक: भोजन, वस्त्र, आवास, स्वास्थ्य, शिक्षा | मनरेगा: 100 दिन रोजगार",
          "label_en": "5 Human Capital pillars: Food, Clothing, Shelter, Health, Education | MGNREGA: 100 days"
        },
        {
          "id": "sst12-b1b",
          "label_hi": "सरकारी सेवा (सैन्य, रेलवे, शिक्षा) बनाम गैर-सरकारी सेवा (मॉल, निजी बैंकिंग, दूरसंचार)",
          "label_en": "Government services (Railways, Defence) vs Private services (Malls, Telecom)"
        }
      ]
    },
    {
      "id": "sst12-b2",
      "label_hi": "2. वैश्वीकरण व 1991 LPG नीति",
      "label_en": "2. Globalization & 1991 LPG",
      "color": "#059669",
      "children": [
        {
          "id": "sst12-b2a",
          "label_hi": "1991 नई आर्थिक नीति: उदारीकरण (L), निजीकरण (P), वैश्वीकरण (G) · वैश्वीकरण के 5 मुख्य अंग",
          "label_en": "1991 New Economic Policy: Liberalization, Privatization, Globalization (5 pillars)"
        },
        {
          "id": "sst12-b2b",
          "label_hi": "विश्व व्यापार संगठन (WTO): 1 जनवरी 1995 (मुख्यालय: जिनेवा) · बहुराष्ट्रीय कंपनियाँ (MNCs)",
          "label_en": "WTO: 1 January 1995 (HQ: Geneva) · Multinational Corporations (MNCs)"
        }
      ]
    },
    {
      "id": "sst12-b3",
      "label_hi": "3. उपभोक्ता संरक्षण कानून",
      "label_en": "3. Consumer Protection Laws",
      "color": "#D97706",
      "children": [
        {
          "id": "sst12-b3a",
          "label_hi": "उपभोक्ता संरक्षण अधिनियम (COPRA): 24 दिसम्बर 1986 (नया अधिनियम: 2019)",
          "label_en": "Consumer Protection Act (COPRA): 24 Dec 1986 (Updated Act: 2019)"
        },
        {
          "id": "sst12-b3b",
          "label_hi": "विश्व उपभोक्ता दिवस: 15 मार्च | राष्ट्रीय उपभोक्ता दिवस: 24 दिसम्बर | 6 उपभोक्ता अधिकार",
          "label_en": "World Consumer Day: 15 March | National Day: 24 December | 6 Rights"
        }
      ]
    },
    {
      "id": "sst12-b4",
      "label_hi": "4. मानक चिह्न व न्यायिक तंत्र",
      "label_en": "4. Quality Marks & Forums",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst12-b4a",
          "label_hi": "हॉलमार्क (सोना-आभूषण) · एगमार्क (कृषि/खाद्य) · ISI (औद्योगिक/इलेक्ट्रॉनिक वस्तुएँ)",
          "label_en": "Hallmark (Gold jewellery) · Agmark (Agri/Food) · ISI (Industrial goods)"
        },
        {
          "id": "sst12-b4b",
          "label_hi": "त्रि-स्तरीय शिकायत तंत्र: जिला फोरम/आयोग -> राज्य आयोग -> राष्ट्रीय आयोग (नई दिल्ली)",
          "label_en": "3-tier redressal: District Commission -> State Commission -> National Commission"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst12-sec1",
    "order": 1,
    "heading_hi": "1. रोजगार एवं सेवाएँ: सरकारी बनाम गैर-सरकारी सेवा, मानव पूँजी और आउटसोर्सिंग",
    "heading_en": "1. Employment & Services: Public vs Private Services, Human Capital & Outsourcing",
    "analogy_hi": "जब कोई किसान गेहूँ बेचता है तो आप गेहूँ को हाथ में छू सकते हैं (वस्तु), पर जब कोई शिक्षक आपको पढ़ाता है, डॉक्टर इलाज करता है या बस आपको पटना पहुँचाती है, तो आप उसे छू नहीं सकते — यही **सेवा क्षेत्र (Service Sector)** है, जो आज भारत की GDP में सबसे बड़ा योगदानकर्ता है!",
    "analogy_en": "You can hold wheat in your hands (goods), whereas teaching, medical care, banking, or bus travel are intangible — these form the **Service Sector**, today the largest contributor to India’s GDP!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "सेवा क्षेत्र के दो वर्ग, मानव पूँजी के 5 घटक एवं प्रमुख रोजगार योजनाएँ",
      "title_en": "Two Wings of Services, 5 Pillars of Human Capital & Employment Schemes",
      "headers_hi": [
        "विषय / वर्ग",
        "मुख्य घटक / उदाहरण",
        "बिहार बोर्ड परीक्षा तथ्य"
      ],
      "headers_en": [
        "Topic / Category",
        "Core Components / Examples",
        "BSEB Exam Point"
      ],
      "rows": [
        {
          "cells_hi": [
            "सरकारी सेवा (Public)",
            "सैन्य सेवा, शिक्षा, स्वास्थ्य, रेलवे, डाक, वित्त व बैंकिंग",
            "सरकार द्वारा वेतन व जनकल्याण प्रमुख उद्देश्य"
          ],
          "cells_en": [
            "Government Services",
            "Defence, Railways, Postal, Public Education & Health",
            "Paid by government for public welfare"
          ]
        },
        {
          "cells_hi": [
            "गैर-सरकारी सेवा (Private)",
            "निजी बैंक, मॉल सेवा, दूरसंचार, स्वरोजगार, निजी कोचिंग व परिवहन",
            "निजी क्षेत्र द्वारा संचालित सेवाएँ (मॉल सेवा = गैर-सरकारी)"
          ],
          "cells_en": [
            "Non-Government Services",
            "Private banks, Shopping Malls, Telecom, Private transport",
            "BSEB OMR favorite: Mall service = Non-Govt"
          ]
        },
        {
          "cells_hi": [
            "मानव पूँजी के 5 प्रमुख घटक",
            "1. भोजन, 2. वस्त्र, 3. आवास, 4. स्वास्थ्य, 5. शिक्षा",
            "स्वस्थ व शिक्षित आबादी ही देश की असली पूँजी है"
          ],
          "cells_en": [
            "5 Pillars of Human Capital",
            "1. Food, 2. Clothing, 3. Shelter, 4. Health, 5. Education",
            "Repeated OMR: Human capital has 5 major components"
          ]
        },
        {
          "cells_hi": [
            "बाह्य स्रोतीकरण (Outsourcing)",
            "बहुराष्ट्रीय कंपनियों द्वारा कॉल सेंटर, सॉफ्टवेयर व डेटा कार्य भारत जैसे देशों से कराना",
            "बेंगलुरु, हैदराबाद, गुरुग्राम के साथ पटना में भी IT विस्तार"
          ],
          "cells_en": [
            "Outsourcing",
            "Hiring external/overseas teams (IT, BPO, customer support) at lower cost",
            "India leads global IT/BPO outsourcing"
          ]
        },
        {
          "cells_hi": [
            "मनरेगा (MGNREGA)",
            "ग्रामीण परिवार के वयस्क सदस्यों को वर्ष में कम से कम 100 दिन का गारंटीशुदा रोजगार",
            "2005 अधिनियम (2 फरवरी 2006 से लागू)"
          ],
          "cells_en": [
            "MGNREGA",
            "Guarantees at least 100 days of rural wage employment per household annually",
            "Enacted 2005 (launched 2 Feb 2006)"
          ]
        }
      ]
    },
    "concept_md_hi": "### आर्थिक आधारिक संरचना बनाम गैर-आर्थिक (सामाजिक) आधारिक संरचना\n- **आर्थिक आधारिक संरचना:** वित्त (बैंक), ऊर्जा (बिजली-कोयला), यातायात (सड़क-रेल) और संचार — ये सीधे उत्पादन व रोजगार बढ़ाते हैं।\n- **सामाजिक (गैर-आर्थिक) आधारिक संरचना:** शिक्षा, स्वास्थ्य और नागरिक सेवाएँ — ये कुशल **मानव पूँजी (Human Capital)** तैयार करती हैं।\n- **बिहार में सेवा क्षेत्र की संभावनाएँ:** बोधगया, राजगीर, नालंदा, वैशाली और पटना साहिब में **पर्यटन**, मेडिकल-इंजीनियरिंग कॉलेज व **आईटी सेवाएँ** बिहार के युवाओं के लिए नए रोजगार के बड़े द्वार खोल रही हैं।",
    "concept_md_en": "### Economic vs Social Infrastructure\n- **Economic Infrastructure:** Banking/finance, energy (power), transport, and telecom directly accelerate production.\n- **Social Infrastructure:** Education, healthcare, and civic amenities build skilled **Human Capital**.\n- **Service Opportunities in Bihar:** Heritage tourism (Bodh Gaya, Rajgir, Nalanda, Vaishali, Patna Sahib), education hubs, healthcare, and emerging IT services create modern jobs.",
    "exam_tip_hi": "दो पक्के OMR उत्तर याद रखें: **\"मानव पूँजी के प्रमुख घटक कितने हैं?\" -> 5 (भोजन, वस्त्र, आवास, स्वास्थ्य, शिक्षा)**, तथा **\"निम्न में कौन गैर-सरकारी सेवा है?\" -> मॉल सेवा (जबकि सैन्य, वित्त व रेल सेवा सरकारी हैं)**!",
    "exam_tip_en": "Two sure-shot OMR answers: **Human Capital components = 5**; **Non-government service example = Mall service** (unlike Defence/Railways)!",
    "glossary_terms": [
      {
        "term_hi": "बाह्य स्रोतीकरण (आउटसोर्सिंग)",
        "term_en": "Outsourcing",
        "pronunciation_hi": "बा-ह्य स्रो-ती-क-र-ण",
        "definition_hi": "जब कोई बहुराष्ट्रीय कंपनी अपनी नियमित सेवाएँ (जैसे कॉल सेंटर, सॉफ्टवेयर) अपने देश के बजाय सस्ते व कुशल बाहरी देश से करवाती है।",
        "definition_en": "Hiring external or overseas providers (like India’s IT/BPO firms) for specialized services at competitive cost."
      },
      {
        "term_hi": "मानव पूँजी",
        "term_en": "Human Capital",
        "pronunciation_hi": "मा-न-व पूँ-जी",
        "definition_hi": "शिक्षा, प्रशिक्षण और उत्तम स्वास्थ्य से युक्त कार्यशील जनसंख्या जो देश की उत्पादकता बढ़ाती है।",
        "definition_en": "Stock of knowledge, skills, health, and capabilities embedded in a country’s workforce."
      }
    ],
    "quick_check": {
      "q_hi": "मनरेगा (MGNREGA) के अंतर्गत ग्रामीण मजदूरों को साल में कम से कम कितने दिनों का रोजगार देने की गारंटी है?",
      "q_en": "How many minimum days of employment per year are guaranteed under MGNREGA?",
      "answer_hi": "**100 दिन** (प्रत्येक ग्रामीण परिवार को वर्ष में कम से कम 100 दिन का अकुशल रोजगार)।",
      "answer_en": "**100 days** of guaranteed wage employment per rural household each year."
    }
  },
  {
    "id": "sst12-sec2",
    "order": 2,
    "heading_hi": "2. वैश्वीकरण, 1991 की नई आर्थिक नीति (LPG), बहुराष्ट्रीय कंपनियाँ व WTO",
    "heading_en": "2. Globalization, 1991 LPG Reforms, Multinational Corporations & WTO",
    "analogy_hi": "आज बिहार के किसी कस्बे में भी छात्र दक्षिण कोरिया (Samsung) या भारत (Tata) के उत्पाद खरीदते हैं, और बिहार के इंजीनियर अमेरिका व यूरोप की कंपनियों के लिए सॉफ्टवेयर बनाते हैं। पूरी दुनिया के बाजारों का आपस में जुड़कर एक \"वैश्विक गाँव\" बन जाना ही **वैश्वीकरण (Globalization)** है!",
    "analogy_en": "Today a student in a Bihar town can buy electronics made in Korea or cars made by Tata, while engineers from Bihar write software for clients in Europe or the USA. This deep integration of national economies into one global market is **Globalization**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "1991 की नई आर्थिक नीति (LPG) से विश्व व्यापार संगठन (WTO) तक का प्रभाव",
      "title_en": "From 1991 New Economic Policy (LPG) to WTO & Global Markets",
      "direction": "LR",
      "steps": [
        {
          "id": "lpg1",
          "label_hi": "1. उदारीकरण (Liberalization)",
          "label_en": "1. Liberalization",
          "detail_hi": "अनावश्यक लाइसेंस, कोटा व सरकारी प्रतिबंधों में ढील देना",
          "detail_en": "Removing unnecessary licensing, quotas, and trade barriers",
          "accent": "indigo"
        },
        {
          "id": "lpg2",
          "label_hi": "2. निजीकरण (Privatization)",
          "label_en": "2. Privatization",
          "detail_hi": "सार्वजनिक उद्यमों में निजी क्षेत्र की भागीदारी व निवेश बढ़ाना",
          "detail_en": "Expanding private ownership and enterprise in industry",
          "accent": "emerald"
        },
        {
          "id": "lpg3",
          "label_hi": "3. वैश्वीकरण (Globalization)",
          "label_en": "3. Globalization",
          "detail_hi": "देश की अर्थव्यवस्था को विश्व अर्थव्यवस्था के साथ जोड़ना (5 मुख्य अंग)",
          "detail_en": "Integrating domestic economy with world markets (5 pillars)",
          "accent": "amber"
        },
        {
          "id": "lpg4",
          "label_hi": "4. MNCs एवं WTO (1995)",
          "label_en": "4. MNCs & WTO (1995)",
          "detail_hi": "बहुराष्ट्रीय कंपनियाँ (Ford, Samsung, Tata) व विश्व व्यापार संगठन (जिनेवा)",
          "detail_en": "Multinational firms & World Trade Organization (Geneva)",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "lpg1",
          "to": "lpg2",
          "label_hi": "1991 सुधार",
          "label_en": "1991 Reforms"
        },
        {
          "from": "lpg2",
          "to": "lpg3",
          "label_hi": "खुला बाजार",
          "label_en": "Open markets"
        },
        {
          "from": "lpg3",
          "to": "lpg4",
          "label_hi": "विश्व व्यापार",
          "label_en": "Global trade"
        }
      ]
    },
    "concept_md_hi": "### वैश्वीकरण के पाँच मुख्य अंग (बोर्ड 2-अंकीय व OMR प्रश्न)\n1. व्यवसाय एवं व्यापार संबंधी अवरोधों (आयात शुल्क/कोटा) में कमी।\n2. पूँजी का निर्बाध प्रवाह (विदेशी प्रत्यक्ष निवेश — FDI)।\n3. प्रौद्योगिकी (तकनीक) का निर्बाध प्रवाह।\n4. श्रम का निर्बाध प्रवाह।\n5. पूँजी की पूर्ण परिवर्तनशीलता।\n\n### बहुराष्ट्रीय कंपनी (MNC) एवं विश्व व्यापार संगठन (WTO)\n- **बहुराष्ट्रीय कंपनी (MNC):** वह कंपनी जो एक से अधिक देशों में उत्पादन पर नियंत्रण व स्वामित्व रखती है — जैसे **फोर्ड मोटर्स, सैमसंग, कोका-कोला, नोकिया** तथा भारतीय बहुराष्ट्रीय कंपनियाँ जैसे **टाटा मोटर्स, इंफोसिस, रैनबैक्सी, एशियन पेंट्स, पारले**।\n- **विश्व व्यापार संगठन (WTO):** स्थापना **1 जनवरी 1995**, मुख्यालय **जिनेवा (स्विट्जरलैंड)**। इसका उद्देश्य अंतर्राष्ट्रीय व्यापार को उदार बनाना व व्यापार नियमों की निगरानी करना है।\n- **बिहार व आम आदमी पर प्रभाव:** सकारात्मक — बेहतर गुणवत्ता के उत्पाद कम कीमत पर, मोबाइल-इंटरनेट क्रांति व रोजगार अवसर। नकारात्मक — छोटे कुटीर व हथकरघा उद्योगों (जैसे भागलपुरी रेशम/छोटे कारीगरों) को बड़ी MNCs से कड़ी प्रतिस्पर्धा का सामना।",
    "concept_md_en": "### Five Main Components of Globalization\n1. Reduction of trade barriers (tariffs/quotas), 2. Free flow of capital (FDI), 3. Free flow of technology, 4. Free movement of labour, and 5. Full convertibility of capital.\n\n### MNCs & WTO (1995)\n- **Multinational Corporation (MNC):** Controls production in more than one nation — e.g., Ford, Samsung, Nokia, and Indian MNCs like **Tata Motors, Infosys, Asian Paints, Parle**.\n- **World Trade Organization (WTO):** Established **1 January 1995**, HQ in **Geneva (Switzerland)** to liberalize and oversee international trade rules.\n- **Impact on Bihar:** Greater consumer choice, telecom/IT growth, and remittances, alongside stiff competition for small local artisans and cottage industries.",
    "exam_tip_hi": "हर साल रिपीट होने वाले 4 OMR: **नई आर्थिक नीति = 1991**, **वैश्वीकरण के मुख्य अंग = 5**, **WTO की स्थापना = 1995 (मुख्यालय जिनेवा)**, और **पार्ले समूह का थम्स-अप ब्रांड किस MNC ने खरीदा = कोका-कोला**!",
    "exam_tip_en": "Four repeat OMRs: **New Economic Policy = 1991**, **Main organs of globalization = 5**, **WTO founded = 1995 (Geneva)**, **Thums Up bought by = Coca-Cola**!",
    "glossary_terms": [
      {
        "term_hi": "वैश्वीकरण",
        "term_en": "Globalization",
        "pronunciation_hi": "वै-श्वी-क-र-ण",
        "definition_hi": "देश की अर्थव्यवस्था का विश्व की अर्थव्यवस्था के साथ समन्वय एवं वस्तु, पूँजी, तकनीक व श्रम का निर्बाध प्रवाह।",
        "definition_en": "Rapid integration and interconnection of national economies through trade, capital, technology, and labour."
      },
      {
        "term_hi": "बहुराष्ट्रीय कंपनी (MNC)",
        "term_en": "Multinational Corporation",
        "pronunciation_hi": "ब-हु-रा-ष्ट्री-य कं-प-नी",
        "definition_hi": "ऐसी विशाल कंपनी जो एक से अधिक देशों में उत्पादन और व्यापार पर नियंत्रण रखती है (जैसे टाटा, फोर्ड, सैमसंग)।",
        "definition_en": "A corporation owning or controlling production facilities across multiple countries."
      }
    ],
    "quick_check": {
      "q_hi": "विश्व व्यापार संगठन (WTO) की स्थापना कब हुई थी और इसका मुख्यालय कहाँ स्थित है?",
      "q_en": "When was the World Trade Organization (WTO) established and where is its headquarters?",
      "answer_hi": "स्थापना: **1 जनवरी 1995** · मुख्यालय: **जिनेवा (स्विट्जरलैंड)**।",
      "answer_en": "Established: **1 January 1995** · Headquarters: **Geneva (Switzerland)**."
    }
  },
  {
    "id": "sst12-sec3",
    "order": 3,
    "heading_hi": "3. उपभोक्ता जागरण एवं संरक्षण: COPRA (1986/2019), 6 अधिकार व त्रि-स्तरीय न्यायिक तंत्र",
    "heading_en": "3. Consumer Awareness & Protection: COPRA (1986/2019), 6 Rights & 3-Tier Forums",
    "analogy_hi": "हम सभी किसी न किसी रूप में **उपभोक्ता (Consumer)** हैं — चाहे किताब खरीदें, दवा लें या बिजली बिल भरें। यदि कोई दुकानदार एक्सपायरी दवा दे, कम तौले या छपी कीमत (MRP) से ज्यादा वसूले, तो **\"जागो ग्राहक जागो\"** और **उपभोक्ता संरक्षण अधिनियम** आपको मुफ्त व तेज न्याय दिलाता है!",
    "analogy_en": "Every citizen buying a textbook, medicine, or bus ticket is a **Consumer**. If a seller overcharges above MRP, underweighs goods, or sells expired products, the **Consumer Protection Act** provides fast, affordable legal justice!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उपभोक्ता शिकायत निवारण का त्रि-स्तरीय अर्ध-न्यायिक तंत्र (COPRA 1986 / 2019)",
      "title_en": "Three-Tier Quasi-Judicial Consumer Redressal System (COPRA 1986 / 2019)",
      "caption_hi": "यदि जिला आयोग के निर्णय से असंतुष्ट हों तो 30–45 दिन में राज्य आयोग, फिर राष्ट्रीय आयोग व सर्वोच्च न्यायालय में अपील!",
      "caption_en": "Escalation path: District Commission -> State Commission -> National Commission -> Supreme Court!",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 180,
          "y": 14,
          "width": 280,
          "height": 50,
          "rx": 8,
          "fill": "#7C3AED",
          "stroke": "#5B21B6",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 36,
          "text_hi": "3. राष्ट्रीय उपभोक्ता आयोग (नई दिल्ली)",
          "text_en": "3. National Commission (New Delhi)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 54,
          "text_hi": "COPRA 1986: ₹1 करोड़+ | नया 2019: ₹10 करोड़+",
          "text_en": "1986: >Rs.1 Cr | 2019 Act: >Rs.10 Cr",
          "fill": "#EDE9FE",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 98,
          "x2": 320,
          "y2": 66,
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 125,
          "y": 100,
          "width": 390,
          "height": 54,
          "rx": 8,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 123,
          "text_hi": "2. राज्य उपभोक्ता आयोग (राजधानी — जैसे पटना)",
          "text_en": "2. State Consumer Commission (e.g., Patna)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 142,
          "text_hi": "COPRA 1986: ₹20 लाख–₹1 करोड़ | नया 2019: ₹1 करोड़–₹10 करोड़",
          "text_en": "1986: Rs.20L–1 Cr | 2019 Act: Rs.1 Cr–10 Cr",
          "fill": "#DBEAFE",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 188,
          "x2": 320,
          "y2": 156,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 65,
          "y": 190,
          "width": 510,
          "height": 58,
          "rx": 8,
          "fill": "#059669",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 214,
          "text_hi": "1. जिला उपभोक्ता फोरम / आयोग (प्रत्येक जिले में — बिहार के सभी 38 जिलों में)",
          "text_en": "1. District Consumer Forum / Commission (All 38 Bihar Districts)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 235,
          "text_hi": "COPRA 1986: ₹20 लाख तक | नया अधिनियम 2019: ₹1 करोड़ तक (ई-कॉमर्स व ऑनलाइन शिकायत भी)",
          "text_en": "1986: Up to Rs.20L | 2019 Act: Up to Rs.1 Cr (covers e-commerce & online filing)",
          "fill": "#D1FAE5",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### उपभोक्ता संरक्षण अधिनियम (COPRA 1986 व नया अधिनियम 2019)\n- **24 दिसम्बर 1986** को भारत सरकार ने ऐतिहासिक **उपभोक्ता संरक्षण अधिनियम (COPRA)** पारित किया। इसीलिए भारत में **24 दिसम्बर** को **राष्ट्रीय उपभोक्ता अधिकार दिवस** मनाया जाता है।\n- **15 मार्च** को संपूर्ण विश्व में **विश्व उपभोक्ता अधिकार दिवस** मनाया जाता है (1962 में अमेरिकी राष्ट्रपति जॉन एफ. कैनेडी के संदेश की स्मृति में)।\n- **उपभोक्ता के 6 प्रमुख अधिकार (बोर्ड 4-अंकीय प्रश्न):**\n  1. **सुरक्षा का अधिकार:** जीवन व स्वास्थ्य के लिए हानिकारक वस्तुओं (खराब प्रेशर कुकर, नकली दवा) से सुरक्षा।\n  2. **सूचना पाने का अधिकार:** वस्तु की कीमत (MRP), निर्माण व समाप्ति तिथि (Expiry Date), मात्रा और सामग्री जानने का अधिकार।\n  3. **चुनने (पसंद) का अधिकार:** विभिन्न ब्रांड व कीमतों में से स्वेच्छा से वस्तु चुनने का अधिकार।\n  4. **सुनवाई का अधिकार:** ठगी होने पर शिकायत दर्ज कराने व सुने जाने का अधिकार।\n  5. **उपचार (क्षतिपूर्ति) का अधिकार:** दोषपूर्ण वस्तु बदलने, पैसे वापस पाने या मुआवजा पाने का अधिकार।\n  6. **उपभोक्ता शिक्षा का अधिकार:** अपने अधिकारों व कर्तव्यों के प्रति जागरूक होने का अधिकार।",
    "concept_md_en": "### Consumer Protection Act (1986 & 2019) and 6 Consumer Rights\n- **24 December 1986:** Enactment of India’s **COPRA** -> celebrated as **National Consumer Rights Day**.\n- **15 March:** Celebrated globally as **World Consumer Rights Day**.\n- **Six Consumer Rights:** (1) Right to Safety, (2) Right to be Informed (MRP, ingredients, expiry date), (3) Right to Choose, (4) Right to be Heard, (5) Right to Seek Redressal, and (6) Right to Consumer Education.\n- **Consumer Protection Act 2019:** Modernized limits (District up to Rs. 1 Cr), included **e-commerce/online shopping**, and enabled e-filing of complaints.",
    "exam_tip_hi": "याद रखें: यदि किसी वस्तु या सेवा का मूल्य (SCERT 1986 मानक अनुसार) **20 लाख से अधिक और 1 करोड़ से कम** है तो शिकायत **राज्य आयोग** में होगी (और 20 लाख से कम = **जिला फोरम**, 1 करोड़ से अधिक = **राष्ट्रीय आयोग**)!",
    "exam_tip_en": "SCERT textbook (1986 Act) OMR brackets: **Up to Rs. 20L = District Forum**, **Rs. 20L–1 Cr = State Commission**, **Above Rs. 1 Cr = National Commission**!",
    "glossary_terms": [
      {
        "term_hi": "उपभोक्ता शोषण",
        "term_en": "Consumer Exploitation",
        "pronunciation_hi": "उ-प-भो-क्ता शो-ष-ण",
        "definition_hi": "दुकानदार या निर्माता द्वारा मिलावट, कम तौल, नकली वस्तु, अधिक मूल्य या भ्रामक विज्ञापन से ग्राहक को ठगना।",
        "definition_en": "Cheating buyers via adulteration, under-weighing, duplicate goods, overcharging, or false advertisements."
      },
      {
        "term_hi": "अधिकतम खुदरा मूल्य (MRP)",
        "term_en": "Maximum Retail Price",
        "pronunciation_hi": "अ-धि-क-त-म खु-द-रा मू-ल्य",
        "definition_hi": "पैकेट पर छपा वह अधिकतम मूल्य (सभी करों सहित) जिससे अधिक कीमत कोई भी दुकानदार नहीं ले सकता।",
        "definition_en": "Highest legally permitted retail price printed on packaged goods inclusive of all taxes."
      }
    ],
    "quick_check": {
      "q_hi": "विश्व उपभोक्ता अधिकार दिवस और राष्ट्रीय उपभोक्ता अधिकार दिवस किन तिथियों को मनाए जाते हैं?",
      "q_en": "On which dates are World Consumer Rights Day and National Consumer Rights Day observed?",
      "answer_hi": "विश्व उपभोक्ता दिवस: **15 मार्च** · राष्ट्रीय उपभोक्ता दिवस (भारत): **24 दिसम्बर**।",
      "answer_en": "World Consumer Day: **15 March** · National Consumer Day: **24 December**."
    }
  },
  {
    "id": "sst12-sec4",
    "order": 4,
    "heading_hi": "4. वस्तुओं की शुद्धता के मानक चिह्न (ISI, AGMARK, HALLMARK) एवं उपभोक्ता कर्तव्य",
    "heading_en": "4. Quality Certification Marks (ISI, AGMARK, HALLMARK) & Consumer Duties",
    "analogy_hi": "जैसे परीक्षा में असली एडमिट कार्ड पर बिहार बोर्ड की मुहर देखकर विश्वास होता है, वैसे ही बाजार में सोने के गहने पर **हॉलमार्क**, घी-मसाले पर **एगमार्क** और बिजली के तार या प्रेशर कुकर पर **ISI चिह्न** देखकर असली व सुरक्षित सामान की पहचान होती है!",
    "analogy_en": "Just as an official BSEB seal authenticates an admit card, **Hallmark** on gold, **Agmark** on spices/ghee, and **ISI** on electrical goods certify genuine, safe quality!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रमुख भारतीय मानकीकरण चिह्न (100% गारंटीड बोर्ड OMR सारणी)",
      "title_en": "Key Indian Quality Certification Marks (Guaranteed Board Table)",
      "headers_hi": [
        "मानक चिह्न",
        "प्रयोग का क्षेत्र (किन वस्तुओं पर)",
        "जारीकर्ता संस्था / मुख्य तथ्य"
      ],
      "headers_en": [
        "Quality Mark",
        "Applicable Products",
        "Certifying Body / Key Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "HALLMARK (हॉलमार्क)",
            "स्वर्ण (सोने) एवं चाँदी के आभूषणों की शुद्धता",
            "भारतीय मानक ब्यूरो (BIS) — 22 कैरेट / 18 कैरेट शुद्धता प्रमाण"
          ],
          "cells_en": [
            "HALLMARK",
            "Purity of Gold & Silver jewellery",
            "Bureau of Indian Standards (BIS) purity guarantee"
          ]
        },
        {
          "cells_hi": [
            "AGMARK (एगमार्क)",
            "कृषि एवं खाद्य उत्पाद (घी, मसाले, तेल, शहद, आटा, दालें)",
            "विपणन एवं निरीक्षण निदेशालय (भारत सरकार)"
          ],
          "cells_en": [
            "AGMARK",
            "Agricultural & food products (ghee, spices, oil, honey)",
            "Directorate of Marketing & Inspection (Govt of India)"
          ]
        },
        {
          "cells_hi": [
            "ISI मार्क",
            "औद्योगिक एवं बिजली के उपकरण (सीमेंट, प्रेशर कुकर, आयरन, तार, हेलमेट)",
            "भारतीय मानक ब्यूरो (BIS — पूर्व नाम ISI)"
          ],
          "cells_en": [
            "ISI Mark",
            "Industrial & electrical goods (cement, cooker, wires, helmets)",
            "Bureau of Indian Standards (BIS)"
          ]
        },
        {
          "cells_hi": [
            "FPO एवं FSSAI",
            "फल प्रसंस्करण उत्पाद (जैम, जूस, अचार) तथा पैकेटबंद खाद्य सुरक्षा",
            "खाद्य सुरक्षा मानक प्राधिकरण (FSSAI लाइसेंस नंबर)"
          ],
          "cells_en": [
            "FPO & FSSAI",
            "Processed fruit products (jam, juice) & packaged food safety",
            "Food Safety and Standards Authority of India"
          ]
        }
      ]
    },
    "concept_md_hi": "### जागरूक उपभोक्ता के चार प्रमुख कर्तव्य\n1. **पक्की रसीद (Cash Memo / Bill) अवश्य लें:** बिना रसीद के उपभोक्ता आयोग में दावा सिद्ध करना कठिन होता है।\n2. **मानक चिह्न व समाप्ति तिथि जाँचें:** हमेशा ISI, एगमार्क, हॉलमार्क और एक्सपायरी डेट (Expiry Date) देखकर ही सामान खरीदें।\n3. **सही माप-तौल की जाँच:** दुकानदार के तराजू/बटखरे पर सरकारी मुहर सुनिश्चित करें।\n4. **राष्ट्रीय उपभोक्ता हेल्पलाइन:** ठगी होने पर टोल-फ्री नंबर **1915** (या **1800-11-4000**) पर तुरंत शिकायत दर्ज कराएँ।",
    "concept_md_en": "### Four Essential Consumer Duties\n1. **Always demand a Cash Memo / Bill** — essential legal proof for filing claims.\n2. **Verify Quality Marks & Expiry Dates** (ISI, Agmark, Hallmark, MRP, Expiry).\n3. **Check weights & measures** for official government verification seals.\n4. **Use National Consumer Helpline (1915 / 1800-11-4000)** promptly against fraud.",
    "exam_tip_hi": "बिहार बोर्ड का सबसे प्रिय OMR प्रश्न: **\"स्वर्ण भूषणों की परिशुद्धता सुनिश्चित करने के लिए किस मान्यता प्राप्त चिह्न का होना आवश्यक है?\" -> हॉलमार्क (Hallmark)**!",
    "exam_tip_en": "Most repeated BSEB OMR: **Purity of gold jewellery -> Hallmark**; **Agricultural/food products -> Agmark**; **Electrical/industrial goods -> ISI**!",
    "glossary_terms": [
      {
        "term_hi": "हॉलमार्क",
        "term_en": "Hallmark",
        "pronunciation_hi": "हॉ-ल-मा-र्क",
        "definition_hi": "सोने और चाँदी के आभूषणों की शुद्धता को प्रमाणित करने वाला BIS द्वारा प्रदत्त आधिकारिक चिह्न।",
        "definition_en": "Official BIS mark certifying the exact carat purity of gold and silver jewellery."
      },
      {
        "term_hi": "एगमार्क",
        "term_en": "Agmark",
        "pronunciation_hi": "ए-ग-मा-र्क",
        "definition_hi": "कृषि एवं खाद्य उत्पादों (घी, तेल, मसाले, शहद) की गुणवत्ता प्रमाणित करने वाला सरकारी मानक चिह्न।",
        "definition_en": "Government certification mark assuring quality of agricultural and food products in India."
      }
    ],
    "quick_check": {
      "q_hi": "मसाले/घी और सोने के आभूषण खरीदते समय क्रमशः कौन-से दो मानक चिह्न देखने चाहिए?",
      "q_en": "Which two certification marks should you verify when buying spices/ghee and gold jewellery respectively?",
      "answer_hi": "मसाले/घी के लिए **एगमार्क (Agmark)** और सोने के आभूषणों के लिए **हॉलमार्क (Hallmark)**।",
      "answer_en": "**Agmark** for spices/ghee and **Hallmark** for gold jewellery."
    }
  },
  {
    "id": "sst12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT *हमारी अर्थव्यवस्था भाग-2* के पाठ 5 (रोजगार एवं सेवाएँ), पाठ 6 (वैश्वीकरण) और पाठ 7 (उपभोक्ता जागरण एवं संरक्षण) के सभी अभ्यास प्रश्नोत्तर यहाँ संकलित हैं।",
    "analogy_en": "Complete solutions to SCERT *Hamari Arthvyavastha Part-2* Chapters 5, 6 & 7 textbook exercises.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT पाठ 5–7 अभ्यास: वस्तुनिष्ठ उत्तर-कुंजी",
      "title_en": "SCERT Ch 5–7 Exercises: Objective Answer Key",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर",
        "विशेष संदर्भ"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Reference"
      ],
      "rows": [
        {
          "cells_hi": [
            "कौन-सी सेवा गैर-सरकारी है?",
            "मॉल सेवा",
            "सैन्य, वित्त व रेल सरकारी सेवाएँ हैं"
          ],
          "cells_en": [
            "Which service is non-governmental?",
            "Mall service",
            "Defence, Finance, Railways are public"
          ]
        },
        {
          "cells_hi": [
            "मानव पूँजी के प्रमुख घटक कितने हैं?",
            "5 (भोजन, वस्त्र, आवास, स्वास्थ्य, शिक्षा)",
            "कुशल कार्यबल के आधार"
          ],
          "cells_en": [
            "Number of core components of Human Capital:",
            "5 (Food, Clothing, Shelter, Health, Education)",
            "Foundation of skilled workforce"
          ]
        },
        {
          "cells_hi": [
            "नई आर्थिक नीति में किसे सम्मिलित किया गया है?",
            "उदारीकरण, निजीकरण व वैश्वीकरण (तीनों)",
            "जुलाई 1991 में लागू (LPG)"
          ],
          "cells_en": [
            "New Economic Policy (1991) included:",
            "Liberalization, Privatization & Globalization",
            "All three (LPG reforms)"
          ]
        },
        {
          "cells_hi": [
            "वैश्वीकरण के मुख्य अंग कितने हैं?",
            "5 (पाँच)",
            "व्यापार, पूँजी, तकनीक, श्रम, परिवर्तनशीलता"
          ],
          "cells_en": [
            "Main pillars/organs of Globalization:",
            "5 (Five)",
            "Trade, capital, tech, labour, convertibility"
          ]
        },
        {
          "cells_hi": [
            "भारत उपभोक्ता संरक्षण अधिनियम की घोषणा कब हुई?",
            "1986 (24 दिसम्बर 1986)",
            "नया संशोधित कानून: 2019"
          ],
          "cells_en": [
            "When was COPRA enacted in India?",
            "1986 (24 December 1986)",
            "Updated Consumer Protection Act: 2019"
          ]
        },
        {
          "cells_hi": [
            "यदि किसी वस्तु का मूल्य 20 लाख से अधिक व 1 करोड़ से कम हो तो शिकायत कहाँ करें?",
            "राज्य आयोग (State Commission)",
            "SCERT 1986 मानक अनुसार"
          ],
          "cells_en": [
            "Claim above Rs. 20 lakh and below Rs. 1 crore goes to:",
            "State Commission",
            "Per SCERT 1986 bracket"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय अभ्यास प्रश्नोत्तर (2 अंक)\n1. **प्रश्न: बाह्य स्रोतीकरण (Outsourcing) किसे कहते हैं?**\n   - **उत्तर:** जब बहुराष्ट्रीय कंपनियाँ अपनी नियमित सेवाएँ (जैसे ग्राहक सेवा कॉल सेंटर, डेटा प्रोसेसिंग, सॉफ्टवेयर निर्माण) अपने देश के बजाय कम लागत व कुशल मानव संसाधन वाले बाहरी देश (जैसे भारत) से करवाती हैं, तो इसे बाह्य स्रोतीकरण कहते हैं।\n2. **प्रश्न: वैश्वीकरण (Globalization) से आप क्या समझते हैं?**\n   - **उत्तर:** वैश्वीकरण वह प्रक्रिया है जिसके द्वारा विश्व के विभिन्न देशों की अर्थव्यवस्थाओं को आपस में जोड़ा जाता है ताकि वस्तुओं, सेवाओं, पूँजी, तकनीक और श्रम का निर्बाध आदान-प्रदान हो सके।\n3. **प्रश्न: उपभोक्ता के किन्हीं तीन अधिकारों को लिखें।**\n   - **उत्तर:** (1) सुरक्षा का अधिकार, (2) सूचना पाने का अधिकार (MRP, निर्माण/समाप्ति तिथि), (3) सुनवाई व क्षतिपूर्ति (उपचार) का अधिकार।\n\n### SCERT दीर्घ उत्तरीय अभ्यास प्रश्नोत्तर (4–5 अंक)\n**प्रश्न: उपभोक्ता शोषण के मुख्य कारक क्या हैं? उपभोक्ता संरक्षण अधिनियम (1986/2019) के अंतर्गत शिकायत निवारण की त्रि-स्तरीय व्यवस्था का वर्णन करें।**\n- **उत्तर:** शोषण के कारक: मिलावट, कम माप-तौल, अधिक मूल्य, नकली वस्तुएँ, भ्रामक विज्ञापन तथा ग्राहकों में जागरूकता व रसीद न लेने की प्रवृत्ति। निवारण तंत्र: (1) **जिला फोरम/आयोग** (1986: 20 लाख तक / 2019: 1 करोड़ तक), (2) **राज्य आयोग** (1986: 20 लाख–1 करोड़ / 2019: 1–10 करोड़), (3) **राष्ट्रीय आयोग** (नई दिल्ली — 1986: 1 करोड़+ / 2019: 10 करोड़+)। अंतिम अपील सर्वोच्च न्यायालय में की जा सकती है।",
    "concept_md_en": "### SCERT Short Answers (2 Marks)\n1. **Outsourcing:** Contracting regular services (BPO, IT, call centres) to skilled lower-cost external agencies or countries like India.\n2. **Globalization:** Integrating national economies with the world economy for freer flow of goods, capital, technology, and labour.\n3. **Three Consumer Rights:** Right to Safety, Right to Information, and Right to Seek Redressal.\n\n### SCERT Long Answer (4–5 Marks)\n- **Consumer Exploitation & 3-Tier Redressal:** Exploitation arises from adulteration, under-weighing, overcharging, and lack of bills. Redressal operates at 3 tiers: District Commission, State Commission, and National Commission (New Delhi), with final appeal to the Supreme Court.",
    "exam_tip_hi": "ध्यान दें: SCERT पुस्तक में 1986 अधिनियम के आंकड़े (20 लाख / 1 करोड़) दिए गए हैं, अतः दीर्घ उत्तर में 1986 की सीमा लिखकर कोष्ठक में 2019 की नई सीमा (1 करोड़ / 10 करोड़) जोड़ देना आपको टॉपर बनाता है!",
    "exam_tip_en": "Topper strategy: Cite the SCERT 1986 limits (20L / 1 Cr) and briefly note the updated 2019 Act limits (1 Cr / 10 Cr) in parentheses for guaranteed full marks!",
    "glossary_terms": [
      {
        "term_hi": "उदारीकरण",
        "term_en": "Liberalization",
        "pronunciation_hi": "उ-दा-री-क-र-ण",
        "definition_hi": "सरकार द्वारा उद्योग व व्यापार पर लगाए गए अनावश्यक लाइसेंस, कोटा और नियंत्रणों को समाप्त या सरल करना।",
        "definition_en": "Removing unnecessary government controls, industrial licensing, and trade barriers."
      },
      {
        "term_hi": "निजीकरण",
        "term_en": "Privatization",
        "pronunciation_hi": "नि-जी-क-र-ण",
        "definition_hi": "निजी क्षेत्र के उद्यमियों को सार्वजनिक क्षेत्र के उद्योगों के स्वामित्व या संचालन में भागीदारी देना।",
        "definition_en": "Transferring ownership or expanding participation of private enterprises in public-sector domains."
      }
    ],
    "quick_check": {
      "q_hi": "1991 की नई आर्थिक नीति के तीन मुख्य स्तंभ (LPG) कौन-से हैं?",
      "q_en": "What are the three pillars (LPG) of India’s 1991 New Economic Policy?",
      "answer_hi": "**उदारीकरण (Liberalization), निजीकरण (Privatization) और वैश्वीकरण (Globalization)।**",
      "answer_en": "**Liberalization, Privatization, and Globalization (LPG).**"
    }
  },
  {
    "id": "sst12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "वैश्वीकरण, WTO (1995), हॉलमार्क, एगमार्क, 15 मार्च, 24 दिसम्बर, 1986 COPRA और मॉल सेवा — ये 8 प्रश्न बिहार बोर्ड के हर साल के OMR सेट में घूम-फिरकर जरूर पूछे जाते हैं।",
    "analogy_en": "Globalization, WTO (1995), Hallmark, Agmark, 15 March, 24 December, 1986 COPRA, and Mall service are recurring fixtures across BSEB papers from 2018 to 2025.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) अर्थशास्त्र पाठ 5–7 PYQ बैंक",
      "title_en": "BSEB PYQ Bank (2018–2025) — Economics Ch 5–7",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2018, 2021, 2024",
            "विश्व व्यापार संगठन (WTO) की स्थापना कब हुई?",
            "1995 ई. (1 जनवरी 1995, जिनेवा)"
          ],
          "cells_en": [
            "BSEB 2018, 2021, 2024",
            "When was the WTO established?",
            "1995 (1 Jan 1995, Geneva)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2025",
            "स्वर्ण भूषणों की शुद्धता सुनिश्चित करने के लिए कौन-सा चिह्न आवश्यक है?",
            "हॉलमार्क (Hallmark)"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2025",
            "Which mark guarantees purity of gold ornaments?",
            "Hallmark"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023, 2025",
            "उपभोक्ता अधिकार दिवस (विश्व) कब मनाया जाता है?",
            "15 मार्च (राष्ट्रीय: 24 दिसम्बर)"
          ],
          "cells_en": [
            "BSEB 2020, 2023, 2025",
            "When is World Consumer Rights Day celebrated?",
            "15 March (National: 24 Dec)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2021, 2024",
            "वैश्वीकरण के मुख्य अंग कितने हैं?",
            "पाँच (5)"
          ],
          "cells_en": [
            "BSEB 2019, 2021, 2024",
            "How many main components does globalization have?",
            "Five (5)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2022, 2024",
            "इनमें से कौन बहुराष्ट्रीय कंपनी है?",
            "फोर्ड मोटर्स, सैमसंग, कोका-कोला (सभी)"
          ],
          "cells_en": [
            "BSEB 2020, 2022, 2024",
            "Which among these is a multinational company?",
            "Ford Motors, Samsung, Coca-Cola (All)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018, 2023",
            "भारत में उपभोक्ता संरक्षण अधिनियम की घोषणा कब हुई?",
            "1986 ई."
          ],
          "cells_en": [
            "BSEB 2018, 2023",
            "When was India’s Consumer Protection Act announced?",
            "1986"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ सब्जेक्टिव मॉडल उत्तर (2019–2025)\n1. **बहुराष्ट्रीय कंपनी (MNC) किसे कहते हैं? दो उदाहरण दें। (BSEB 2020, 2023 — 2 अंक)**\n   - **उत्तर:** वह विशाल कंपनी जो एक से अधिक देशों में उत्पादन पर स्वामित्व व नियंत्रण रखती है, बहुराष्ट्रीय कंपनी कहलाती है। उदाहरण: **टाटा मोटर्स, इंफोसिस, सैमसंग, फोर्ड मोटर्स**।\n2. **उपभोक्ता जागरण हेतु सरकार के दो नारों और दो मानक चिह्नों का उल्लेख करें। (BSEB 2021, 2024 — 2 अंक)**\n   - **उत्तर:** प्रमुख नारे — *\"जागो ग्राहक जागो\"* तथा *\"सतर्क उपभोक्ता ही सुरक्षित उपभोक्ता है\"*। प्रमुख मानक चिह्न — सोने के लिए **हॉलमार्क**, कृषि/खाद्य उत्पादों के लिए **एगमार्क** और औद्योगिक वस्तुओं के लिए **ISI**।\n3. **वैश्वीकरण का बिहार पर पड़ने वाले प्रभावों का वर्णन करें। (BSEB 2019, 2022, 2025 — 4 अंक)**\n   - **उत्तर:** सकारात्मक प्रभाव: (1) कृषि निर्यात (मखाना, लीची) को वैश्विक बाजार मिला, (2) दूरसंचार, मोबाइल व बैंकिंग सेवा का विस्तार, (3) उपभोक्ताओं को सस्ते व गुणवत्तापूर्ण विकल्प। नकारात्मक प्रभाव: (1) भागलपुरी रेशम व स्थानीय कुटीर उद्योगों को कड़ी प्रतिस्पर्धा, (2) बड़े उद्योगों के अभाव में पूँजी निवेश अपेक्षाकृत कम रहा।",
    "concept_md_en": "### BSEB PYQ Subjective Answers (2019–2025)\n1. **MNC Definition & Examples (2M):** A firm controlling production across multiple nations — e.g., Tata Motors, Infosys, Samsung, Ford.\n2. **Consumer Slogans & Marks (2M):** \"Jago Grahak Jago\"; Marks: Hallmark (gold), Agmark (food/agri), ISI (industrial).\n3. **Impact of Globalization on Bihar (4M):** Positive — wider markets for makhana/litchi, telecom & banking expansion, better consumer choices; Negative — stiff rivalry for traditional weavers and small cottage industries.",
    "exam_tip_hi": "OMR में \"विश्व उपभोक्ता दिवस (15 मार्च)\" और \"भारत राष्ट्रीय उपभोक्ता दिवस (24 दिसम्बर)\" को ध्यान से पढ़ें — शब्द \"विश्व\" या \"राष्ट्रीय\" देखकर सही तिथि चुनें!",
    "exam_tip_en": "Read carefully in OMR: **World Consumer Day = 15 March**; **National Consumer Day (India) = 24 December**!",
    "glossary_terms": [
      {
        "term_hi": "विश्व व्यापार संगठन (WTO)",
        "term_en": "World Trade Organization",
        "pronunciation_hi": "वि-श्व व्या-पा-र सं-ग-ठ-न",
        "definition_hi": "1 जनवरी 1995 को स्थापित अंतर्राष्ट्रीय संस्था (मुख्यालय जिनेवा) जो मुक्त अंतर्राष्ट्रीय व्यापार के नियम बनाती है।",
        "definition_en": "International body (est. 1 Jan 1995, HQ Geneva) governing and liberalizing global trade."
      },
      {
        "term_hi": "विदेशी प्रत्यक्ष निवेश (FDI)",
        "term_en": "Foreign Direct Investment",
        "pronunciation_hi": "वि-दे-शी प्र-त्य-क्ष नि-वे-श",
        "definition_hi": "बहुराष्ट्रीय कंपनियों द्वारा किसी दूसरे देश में भूमि, भवन व मशीनों की खरीद में किया जाने वाला दीर्घकालीन निवेश।",
        "definition_en": "Long-term investment made by MNCs into factories, assets, and enterprises in another country."
      }
    ],
    "quick_check": {
      "q_hi": "जिनेवा किस अंतर्राष्ट्रीय आर्थिक संगठन का मुख्यालय है और भारत में नई आर्थिक नीति किस वर्ष लागू हुई?",
      "q_en": "Geneva hosts the headquarters of which global trade body, and when was India’s New Economic Policy launched?",
      "answer_hi": "जिनेवा में **विश्व व्यापार संगठन (WTO)** का मुख्यालय है; भारत में नई आर्थिक नीति **1991** में लागू हुई।",
      "answer_en": "Geneva hosts the **WTO**; India’s New Economic Policy began in **1991**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1991 (LPG)",
      "fact_hi": "भारत की नई आर्थिक नीति: उदारीकरण (L), निजीकरण (P), वैश्वीकरण (G)।",
      "fact_en": "India’s 1991 New Economic Policy: Liberalization, Privatization, Globalization."
    },
    {
      "tag": "1 जन. 1995",
      "fact_hi": "विश्व व्यापार संगठन (WTO) की स्थापना; मुख्यालय = जिनेवा (स्विट्जरलैंड)।",
      "fact_en": "WTO established on 1 Jan 1995; HQ in Geneva, Switzerland."
    },
    {
      "tag": "5 घटक / 5 अंग",
      "fact_hi": "मानव पूँजी के प्रमुख घटक = 5 · वैश्वीकरण के मुख्य अंग = 5।",
      "fact_en": "Human Capital pillars = 5 · Globalization main components = 5."
    },
    {
      "tag": "24 दिस. 1986",
      "fact_hi": "भारत में उपभोक्ता संरक्षण अधिनियम (COPRA) लागू (नया अधिनियम: 2019); 24 दिसम्बर = राष्ट्रीय उपभोक्ता दिवस।",
      "fact_en": "COPRA enacted 24 Dec 1986 (updated 2019); 24 Dec = National Consumer Day."
    },
    {
      "tag": "15 मार्च",
      "fact_hi": "विश्व उपभोक्ता अधिकार दिवस (World Consumer Rights Day)।",
      "fact_en": "World Consumer Rights Day observed on 15 March."
    },
    {
      "tag": "मानक चिह्न",
      "fact_hi": "हॉलमार्क = सोना आभूषण · एगमार्क = कृषि/खाद्य उत्पाद · ISI = औद्योगिक व बिजली उपकरण।",
      "fact_en": "Hallmark = Gold · Agmark = Agri/Food · ISI = Industrial/Electrical goods."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "विश्व उपभोक्ता दिवस (15 मार्च) और राष्ट्रीय उपभोक्ता दिवस (24 दिसम्बर) को आपस में उलट देना।",
      "mistake_en": "Swapping World Consumer Day (15 March) and National Consumer Day (24 December).",
      "fix_hi": "याद रखें: **24 दिसम्बर 1986** को भारतीय कानून बना -> **24 दिसम्बर = राष्ट्रीय**, जबकि **15 मार्च = विश्व**!",
      "fix_en": "India’s COPRA passed on **24 Dec 1986** -> **National = 24 Dec**; **World = 15 March**!"
    },
    {
      "mistake_hi": "कृषि/खाद्य उत्पादों (घी, मसाले) पर हॉलमार्क या ISI चिह्न लिख देना।",
      "mistake_en": "Mixing up Hallmark, Agmark, and ISI product categories.",
      "fix_hi": "एग्रीकल्चर (Agri) से **एगमार्क (Agmark)** याद रखें; सोने के लिए **हॉलमार्क** और बिजली/मशीन के लिए **ISI**!",
      "fix_en": "Link Agri -> **Agmark**, Gold -> **Hallmark**, Industrial/Electrical -> **ISI**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "उपभोक्ता के 6 अधिकार, COPRA 1986/2019 व त्रि-स्तरीय न्यायिक तंत्र",
      "topic_en": "6 Consumer Rights, COPRA & 3-Tier Forums",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "वैश्वीकरण, 1991 LPG नीति, MNCs एवं WTO (1995)",
      "topic_en": "Globalization, 1991 LPG, MNCs & WTO",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "हॉलमार्क, एगमार्क, ISI, मानव पूँजी व मॉल सेवा (OMR)",
      "topic_en": "Quality Marks, Human Capital & Services OMR",
      "years": [
        "2019",
        "2022",
        "2024",
        "2025"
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
  'bseb-10-sst-ch12',
  3,
  'छात्र सरकारी बनाम गैर-सरकारी सेवाओं, मानव पूँजी, 1991 की LPG नीति, MNCs व WTO, उपभोक्ता के 6 अधिकारों, ISI/एगमार्क/हॉलमार्क चिह्नों तथा त्रि-स्तरीय उपभोक्ता आयोग की कार्यप्रणाली को समझ सकेंगे।',
  'Students will differentiate public vs private services, explain 1991 LPG/WTO, identify ISI/Agmark/Hallmark logos, and exercise consumer rights via the 3-tier redressal system.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "रोजगार-सेवा क्षेत्र, मानव पूँजी के 5 घटक, मनरेगा व आउटसोर्सिंग",
    "phase_en": "Employment & Services, 5 Human Capital Pillars, MGNREGA & Outsourcing",
    "teacher_action_hi": "रेलवे बनाम शॉपिंग मॉल के उदाहरण से सरकारी व गैर-सरकारी सेवा समझाएँ। ब्लैकबोर्ड पर मानव पूँजी के 5 घटक (भोजन, वस्त्र, आवास, स्वास्थ्य, शिक्षा), मनरेगा (100 दिन) व बिहार पर्यटन-आईटी अवसर लिखवाएँ।",
    "teacher_action_en": "Contrast Railways vs Shopping Malls to distinguish public vs private services. Map the 5 Human Capital pillars and MGNREGA (100 days).",
    "student_check_hi": "छात्रों से पूछें: \"मानव पूँजी के 5 घटक कौन-से हैं?\" और \"मॉल सेवा किस प्रकार की सेवा है?\"",
    "student_check_en": "Ask: Name the 5 Human Capital pillars and classify Mall service."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "1991 LPG सुधार, वैश्वीकरण के 5 अंग, MNCs एवं WTO (1995)",
    "phase_en": "1991 LPG Reforms, 5 Pillars of Globalization, MNCs & WTO",
    "teacher_action_hi": "कक्षा में छात्रों की कलम, घड़ी व मोबाइल के ब्रांड नाम पूछकर MNCs की अवधारणा समझाएँ। 1991 LPG (उदारीकरण-निजीकरण-वैश्वीकरण), WTO (1 जनवरी 1995, जिनेवा) और बिहार पर सकारात्मक/नकारात्मक प्रभाव पर चर्चा कराएँ।",
    "teacher_action_en": "List everyday product brands to introduce MNCs. Explain 1991 LPG, WTO (1995, Geneva), and globalization’s dual impact on Bihar.",
    "student_check_hi": "पूछें: \"WTO की स्थापना कब हुई और मुख्यालय कहाँ है?\" और \"दो भारतीय MNC के नाम बताएँ।\"",
    "student_check_en": "Check WTO founding year/HQ and 2 Indian MNCs (Tata Motors, Infosys)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "उपभोक्ता अधिकार, पैकेट निरीक्षण गतिविधि (ISI/एगमार्क/हॉलमार्क) व त्रि-स्तरीय आयोग",
    "phase_en": "Consumer Rights, Label-Check Activity (ISI/Agmark/Hallmark) & 3-Tier Forums",
    "teacher_action_hi": "कक्षा में नमक/मसाले का एक खाली पैकेट दिखाकर MRP, एक्सपायरी डेट और एगमार्क/FSSAI चिह्न की पहचान कराएँ। उपभोक्ता के 6 अधिकार व जिला-राज्य-राष्ट्रीय आयोग की सीढ़ी समझाकर 4-अंकीय PYQ अभ्यास कराएँ।",
    "teacher_action_en": "Inspect a real empty food packet in class to spot MRP, Expiry Date, and Agmark/FSSAI. Teach the 6 rights and 3-tier consumer forums.",
    "student_check_hi": "प्रत्येक छात्र हॉलमार्क, एगमार्क व ISI के 1-1 उत्पाद तथा 15 मार्च व 24 दिसम्बर का अंतर बताए।",
    "student_check_en": "Each student matches Hallmark, Agmark, and ISI to products and distinguishes 15 March vs 24 December."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी: LPG, WTO और उपभोक्ता संरक्षण",
    "heading_en": "Blackboard Box: LPG, WTO & Consumer Protection",
    "points_hi": [
      "मानव पूँजी = 5 घटक | मनरेगा = 100 दिन | मॉल सेवा = गैर-सरकारी सेवा",
      "नई आर्थिक नीति = 1991 (LPG) | वैश्वीकरण के अंग = 5 | WTO = 1 जनवरी 1995 (जिनेवा)",
      "COPRA = 24 दिसम्बर 1986 (नया 2019) | विश्व दिवस = 15 मार्च | राष्ट्रीय दिवस = 24 दिसम्बर",
      "हॉलमार्क = सोना | एगमार्क = कृषि/खाद्य | ISI = औद्योगिक/बिजली | हेल्पलाइन = 1915"
    ],
    "points_en": [
      "Human Capital = 5 pillars | MGNREGA = 100 days | Mall = Non-govt service",
      "New Economic Policy = 1991 (LPG) | WTO = 1 Jan 1995 (Geneva)",
      "COPRA = 24 Dec 1986 (updated 2019) | World Day = 15 Mar | National = 24 Dec",
      "Hallmark = Gold | Agmark = Agri/Food | ISI = Industrial | Helpline = 1915"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "जागो ग्राहक जागो — पैकेट जाँच अभियान (शून्य खर्च)",
    "title_en": "Jago Grahak Jago — Packet Inspection Drill (Zero Cost)",
    "materials_hi": "घर से लाए गए 3–4 खाली रैपर (बिस्कुट, मसाला, टूथपेस्ट, दवाई पत्ता)",
    "materials_en": "3–4 clean empty wrappers brought from home (biscuit, spice, toothpaste)",
    "steps_hi": "जोड़ी में बैठे छात्र रैपर पर 4 चीजें खोजें और कॉपी में लिखें: (1) MRP, (2) निर्माण व एक्सपायरी तिथि, (3) कुल वजन, (4) मानक चिह्न (एगमार्क/FSSAI/ISI)। इससे \"सूचना का अधिकार\" जीवंत हो उठता है!",
    "steps_en": "In pairs, students locate 4 items on each wrapper: MRP, Mfg/Expiry date, Net Weight, and Quality Mark (Agmark/FSSAI/ISI) — bringing the Right to Information alive!"
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "हॉलमार्क, एगमार्क और ISI चिह्न वाले 3-3 उत्पादों के नाम तथा 1991 LPG व WTO के 3 मुख्य तथ्य लिखें।",
    "task_en": "List 3 products each for Hallmark, Agmark, and ISI plus 3 key facts on 1991 LPG and WTO."
  },
  {
    "level": "BOARD",
    "task_hi": "बाह्य स्रोतीकरण (2 अंक) तथा उपभोक्ता के 6 प्रमुख अधिकारों (4 अंक) के बोर्ड-मानक उत्तर लिखें।",
    "task_en": "Write BSEB answers on Outsourcing (2M) and the 6 Consumer Rights (4M)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "कल्पना करें कि आपने एक नया प्रेशर कुकर खरीदा जो 10 दिन में खराब हो गया और दुकानदार बदलने से मना कर रहा है। जिला उपभोक्ता आयोग के लिए 6 पंक्तियों की शिकायत का प्रारूप लिखें।",
    "task_en": "Draft a 6-line consumer complaint to the District Commission for a defective pressure cooker refused replacement by a shop."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"सूचना का अधिकार (RTI 2005)\" और उपभोक्ता के \"सूचना पाने के अधिकार (COPRA)\" को एक ही समझ लेते हैं।",
    "misconception_en": "Students mix up RTI Act 2005 with the Consumer Right to be Informed.",
    "correction_hi": "अंतर बताएँ: उपभोक्ता सूचना का अधिकार उत्पाद की MRP/सामग्री/एक्सपायरी जानने से जुड़ा है, जबकि RTI 2005 सरकारी विभागों से रिकॉर्ड माँगने का कानून है।",
    "correction_en": "Distinguish cleanly: Consumer Right to Information covers product labels (MRP/expiry), whereas RTI 2005 covers public government records."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि उपभोक्ता फोरम में शिकायत करने के लिए महँगे वकील की अनिवार्य आवश्यकता होती है।",
    "misconception_en": "Students assume consumers must hire expensive lawyers to approach consumer commissions.",
    "correction_hi": "स्पष्ट करें कि उपभोक्ता स्वयं सादे कागज पर (या ऑनलाइन ई-दाखिल पोर्टल पर) पक्की रसीद के साथ बिना वकील के शिकायत दर्ज कर सकता है।",
    "correction_en": "Clarify that consumers can file complaints directly on plain paper or online with the bill — no lawyer is mandatory."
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
    '10000015-0012-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch12', 'मानक चिह्न व उपभोक्ता दिवस', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हॉलमार्क, एगमार्क, ISI चिह्न और दोनों उपभोक्ता दिवस कब व कहाँ उपयोग होते हैं?',
    'Recall Hallmark, Agmark, ISI marks and both Consumer Rights Days.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "हॉलमार्क · एगमार्क · ISI किन वस्तुओं पर लगते हैं? और विश्व बनाम राष्ट्रीय उपभोक्ता दिवस कब है?",
  "front_en": "Which products use Hallmark, Agmark, ISI? Dates of World vs National Consumer Day?",
  "back_hi": "हॉलमार्क -> सोने के आभूषण · एगमार्क -> कृषि/खाद्य पदार्थ · ISI -> औद्योगिक व बिजली उपकरण | विश्व दिवस: 15 मार्च · राष्ट्रीय दिवस: 24 दिसम्बर।",
  "back_en": "Hallmark -> Gold jewellery · Agmark -> Agri/Food · ISI -> Industrial goods | World: 15 March · National: 24 December.",
  "pronunciation_hi": "हॉ-ल-मा-र्क · ए-ग-मा-र्क · आ-ई-ए-स-आ-ई",
  "mnemonic_hi": "ट्रिक: सोना हॉल (Hallmark), खेती एग (Agmark), बिजली-लोहा ISI!",
  "mnemonic_en": "Gold -> Hallmark, Agri -> Agmark, Industrial -> ISI!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch12', '1991 LPG व WTO कुंजी', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    '1991 की नई आर्थिक नीति (LPG), वैश्वीकरण के अंग और WTO की प्रमुख जानकारी क्या है?',
    'Recall 1991 LPG reforms, components of globalization, and WTO headquarters/date.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1991 LPG के तीनों शब्द · वैश्वीकरण के मुख्य अंगों की संख्या · WTO स्थापना वर्ष व मुख्यालय?",
  "front_en": "Expand 1991 LPG · Number of globalization organs · WTO year & HQ?",
  "back_hi": "LPG = उदारीकरण, निजीकरण, वैश्वीकरण (1991) · वैश्वीकरण के मुख्य अंग = 5 · WTO = 1 जनवरी 1995, मुख्यालय: जिनेवा (स्विट्जरलैंड)।",
  "back_en": "LPG = Liberalization, Privatization, Globalization (1991) · Organs = 5 · WTO = 1 Jan 1995, HQ: Geneva.",
  "pronunciation_hi": "उ-दा-री-क-र-ण · नि-जी-क-र-ण · वै-श्वी-क-र-ण · जि-ने-वा",
  "mnemonic_hi": "याद रखें: 91 में LPG, 95 में WTO (जिनेवा)!",
  "mnemonic_en": "91 -> LPG; 95 -> WTO in Geneva!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch12', 'मानक चिह्न व संस्था मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही मानक चिह्न या तिथि से मिलाएँ:',
    'Match Column A with its exact quality mark or date in Column B:',
    NULL, NULL,
    'सोना -> हॉलमार्क, खाद्य -> एगमार्क, WTO -> जिनेवा (1995), विश्व उपभोक्ता दिवस -> 15 मार्च।', 'Gold -> Hallmark, Food -> Agmark, WTO -> Geneva (1995), World Consumer Day -> 15 March.',
    'सोने की शुद्धता -> हॉलमार्क, कृषि/खाद्य उत्पाद -> एगमार्क, विश्व व्यापार संगठन -> 1995 (जिनेवा), विश्व उपभोक्ता दिवस -> 15 मार्च।', 'Gold -> Hallmark; Agri/Food -> Agmark; WTO -> 1995 Geneva; World Consumer Day -> 15 March.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each product/body with its exact mark or milestone",
  "pairs": [
    {
      "id": "sst12-m1",
      "left_hi": "सोने के आभूषण की शुद्धता",
      "left_en": "Purity of Gold Jewellery",
      "right_hi": "हॉलमार्क (Hallmark)",
      "right_en": "Hallmark (BIS)"
    },
    {
      "id": "sst12-m2",
      "left_hi": "घी, मसाले व कृषि उत्पाद",
      "left_en": "Ghee, Spices & Agri Goods",
      "right_hi": "एगमार्क (Agmark)",
      "right_en": "Agmark"
    },
    {
      "id": "sst12-m3",
      "left_hi": "विश्व व्यापार संगठन (WTO)",
      "left_en": "World Trade Organization",
      "right_hi": "1 जनवरी 1995 (जिनेवा)",
      "right_en": "1 Jan 1995 (Geneva)"
    },
    {
      "id": "sst12-m4",
      "left_hi": "विश्व उपभोक्ता अधिकार दिवस",
      "left_en": "World Consumer Rights Day",
      "right_hi": "15 मार्च",
      "right_en": "15 March"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch12', 'उपभोक्ता संरक्षण अधिनियम वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'भारत में उपभोक्ता संरक्षण अधिनियम (COPRA) पर सही वाक्य सजाएँ:',
    'Assemble the accurate sentence on India’s Consumer Protection Act (COPRA):',
    NULL, NULL,
    'तिथि 24 दिसम्बर 1986 और राष्ट्रीय उपभोक्ता अधिकार दिवस को जोड़ें।', 'Connect 24 December 1986 with the Consumer Protection Act.',
    'भारत में उपभोक्ता संरक्षण अधिनियम 24 दिसम्बर 1986 को पारित किया गया था।', 'India’s Consumer Protection Act was passed on 24 December 1986.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "उपभोक्ता संरक्षण अधिनियम पर शुद्ध वाक्य क्रमबद्ध करें",
  "prompt_en": "Order the standard sentence on COPRA 1986",
  "grammar_formula": "स्थान (भारत में) + कानून का नाम + तिथि (24 दिसम्बर 1986) + क्रिया",
  "tokens": [
    "भारत में",
    "उपभोक्ता संरक्षण",
    "अधिनियम",
    "24 दिसम्बर 1986 को",
    "पारित किया गया था"
  ],
  "distractors": [
    "15 मार्च 1995 को",
    "रद्द किया गया था"
  ],
  "correct_sentence": "भारत में उपभोक्ता संरक्षण अधिनियम 24 दिसम्बर 1986 को पारित किया गया था",
  "pronunciation_hi": "भा-र-त में उ-प-भो-क्ता सं-र-क्ष-ण अ-धि-नि-य-म चौ-बी-स दि-स-म्ब-र उ-न्नी-स सौ छि-या-सी"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch12', 'वैश्वीकरण परिभाषा वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'वैश्वीकरण (Globalization) की मानक परिभाषा बनाएँ:',
    'Construct the textbook definition of Globalization in Hindi:',
    NULL, NULL,
    'देश की अर्थव्यवस्था को विश्व की अर्थव्यवस्था से जोड़ना ही वैश्वीकरण है।', 'Linking a country’s economy with the world economy is globalization.',
    'देश की अर्थव्यवस्था का विश्व की अर्थव्यवस्था के साथ समन्वय वैश्वीकरण कहलाता है।', 'Integration of a national economy with the world economy is called globalization.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वैश्वीकरण की सटीक परिभाषा सजाएँ",
  "prompt_en": "Assemble the exact definition of Globalization",
  "grammar_formula": "देश की अर्थव्यवस्था + विश्व की अर्थव्यवस्था के साथ समन्वय + वैश्वीकरण",
  "tokens": [
    "देश की अर्थव्यवस्था का",
    "विश्व की अर्थव्यवस्था के साथ",
    "समन्वय",
    "वैश्वीकरण",
    "कहलाता है"
  ],
  "distractors": [
    "राष्ट्रीयकरण",
    "बंद बाजार"
  ],
  "correct_sentence": "देश की अर्थव्यवस्था का विश्व की अर्थव्यवस्था के साथ समन्वय वैश्वीकरण कहलाता है",
  "pronunciation_hi": "दे-श की अ-र्थ-व्य-व-स्था का वि-श्व की अ-र्थ-व्य-व-स्था के सा-थ स-म-न्व-य वै-श्वी-क-र-ण"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch12', 'उपभोक्ता शिकायत प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'पटना में एक छात्र ने पक्की रसीद लेकर ₹45,000 का नया लैपटॉप खरीदा, जो पहले सप्ताह में ही खराब हो गया और दुकानदार बदलने से मना कर रहा है। सही कानूनी मंच क्या है?',
    'A Patna student bought a Rs. 45,000 laptop with a proper bill; it failed within a week and the dealer refuses replacement. Where should the complaint be filed?',
    NULL, NULL,
    '₹45,000 का दावा (1986 और 2019 दोनों मानकों में) सबसे निचले स्थानीय उपभोक्ता मंच के अंतर्गत आता है।', 'A Rs. 45,000 claim falls cleanly within the primary district-level consumer forum.',
    'पक्की रसीद (Cash Memo) के साथ जिला उपभोक्ता फोरम/आयोग में शिकायत दर्ज कर छात्र पूरा रिफंड, नया लैपटॉप और क्षतिपूर्ति प्राप्त कर सकता है।', 'With the cash memo, the student can file at the District Consumer Forum/Commission for replacement, refund, and compensation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "जागो ग्राहक प्रयोगशाला: ₹45,000 के दोषपूर्ण उत्पाद पर कानूनी कदम",
  "scene_title_en": "Consumer Protection Lab: Defective Rs. 45,000 Product",
  "prompt_hi": "छात्र को त्वरित एवं कम खर्च में न्याय दिलाने वाला सर्वोत्तम संवैधानिक उपाय चुनें:",
  "prompt_en": "Select the exact statutory consumer redressal step for this Rs. 45,000 claim:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "पक्की रसीद व वारंटी कार्ड के साथ जिला उपभोक्ता फोरम/आयोग (या हेल्पलाइन 1915) में शिकायत दर्ज करना",
      "label_en": "File a formal complaint with bill & warranty at the District Consumer Forum/Commission (or Helpline 1915)"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "सीधे विश्व व्यापार संगठन (WTO) जिनेवा में मुकदमा दायर करना",
      "label_en": "File a personal refund suit at WTO headquarters in Geneva"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "चुपचाप खराब लैपटॉप फेंक देना क्योंकि दुकानदार से सामान खरीदने के बाद कोई अधिकार नहीं रहता",
      "label_en": "Discard the laptop assuming buyers lose all rights after purchase"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "राष्ट्रीय उपभोक्ता आयोग नई दिल्ली में सीधे ₹45,000 का प्रथम दावा लगाना",
      "label_en": "File the Rs. 45,000 initial claim directly at the National Commission in New Delhi"
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch12', 'हॉलमार्क शुद्धता MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'स्वर्ण आभूषणों (सोने) की परिशुद्धता सुनिश्चित करने के लिए किस मान्यता प्राप्त चिह्न का होना आवश्यक है?',
    'Which certification mark is essential to verify the purity of gold jewellery in India?',
    $json$[{"key":"A","text_hi":"हॉलमार्क (Hallmark)","text_en":"Hallmark"},{"key":"B","text_hi":"एगमार्क (Agmark)","text_en":"Agmark"},{"key":"C","text_hi":"ISI मार्क","text_en":"ISI Mark"},{"key":"D","text_hi":"FPO मार्क","text_en":"FPO Mark"}]$json$::jsonb, 'A',
    'भारतीय मानक ब्यूरो (BIS) द्वारा सोने-चाँदी के गहनों पर लगाया जाने वाला चिह्न।', 'BIS purity certification exclusively for gold and silver ornaments.',
    'सोने के आभूषणों की शुद्धता प्रमाणित करने हेतु हॉलमार्क (Hallmark) का प्रयोग होता है।', 'Hallmark certifies the purity of gold jewellery.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch12', 'WTO स्थापना MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'विश्व व्यापार संगठन (WTO) की स्थापना किस वर्ष की गई थी?',
    'In which year was the World Trade Organization (WTO) established?',
    $json$[{"key":"A","text_hi":"1991","text_en":"1991"},{"key":"B","text_hi":"1995","text_en":"1995"},{"key":"C","text_hi":"1990","text_en":"1990"},{"key":"D","text_hi":"1997","text_en":"1997"}]$json$::jsonb, 'B',
    '1 जनवरी 1995 को जिनेवा में मुख्यालय के साथ GATT के स्थान पर स्थापित।', 'Replaced GATT on 1 January 1995 with HQ in Geneva.',
    'विश्व व्यापार संगठन (WTO) की स्थापना 1 जनवरी 1995 को हुई थी।', 'The WTO was established on 1 January 1995.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch12', 'गैर-सरकारी सेवा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से कौन-सी सेवा "गैर-सरकारी सेवा" का उदाहरण है?',
    'Which of the following is an example of a "Non-Government Service"?',
    $json$[{"key":"A","text_hi":"सैन्य सेवा","text_en":"Military / Defence service"},{"key":"B","text_hi":"वित्त सेवा","text_en":"Public finance service"},{"key":"C","text_hi":"रेल सेवा","text_en":"Railway service"},{"key":"D","text_hi":"मॉल सेवा","text_en":"Shopping Mall service"}]$json$::jsonb, 'D',
    'निजी उद्यमियों द्वारा संचालित आधुनिक शॉपिंग परिसर।', 'Operated by private commercial enterprises rather than the government.',
    'सैन्य, वित्त और रेल सेवाएँ सरकारी हैं, जबकि मॉल सेवा गैर-सरकारी (निजी) सेवा है।', 'Mall service is a non-government private service.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch12', 'विश्व उपभोक्ता दिवस MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'संपूर्ण विश्व में "उपभोक्ता अधिकार दिवस" प्रतिवर्ष किस तिथि को मनाया जाता है?',
    'On which date is "World Consumer Rights Day" observed annually?',
    $json$[{"key":"A","text_hi":"17 मार्च","text_en":"17 March"},{"key":"B","text_hi":"19 अप्रैल","text_en":"19 April"},{"key":"C","text_hi":"15 मार्च","text_en":"15 March"},{"key":"D","text_hi":"22 अप्रैल","text_en":"22 April"}]$json$::jsonb, 'C',
    'मार्च महीने के मध्य में (जबकि भारत में राष्ट्रीय दिवस 24 दिसम्बर को)।', 'Falls mid-March every year (National Day is 24 December).',
    'विश्व उपभोक्ता अधिकार दिवस प्रतिवर्ष 15 मार्च को मनाया जाता है।', 'World Consumer Rights Day is observed on 15 March.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch12', 'वैश्वीकरण के अंग MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'SCERT पाठ्यपुस्तक के अनुसार वैश्वीकरण (Globalization) के मुख्य अंग कितने हैं?',
    'According to the SCERT textbook, how many main components does Globalization have?',
    $json$[{"key":"A","text_hi":"दो (2)","text_en":"Two (2)"},{"key":"B","text_hi":"पाँच (5)","text_en":"Five (5)"},{"key":"C","text_hi":"तीन (3)","text_en":"Three (3)"},{"key":"D","text_hi":"चार (4)","text_en":"Four (4)"}]$json$::jsonb, 'B',
    'व्यापार अवरोध में कमी, पूँजी प्रवाह, तकनीक प्रवाह, श्रम प्रवाह और पूँजी परिवर्तनशीलता — गिनें!', 'Count: trade barriers cut, capital flow, tech flow, labour flow, capital convertibility!',
    'वैश्वीकरण के पाँच (5) मुख्य अंग माने गए हैं।', 'Globalization has five (5) primary components.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch12', 'Exam Pool: उपभोक्ता संरक्षण 1986', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'भारत में उपभोक्ता संरक्षण अधिनियम (COPRA) की घोषणा किस वर्ष की गई थी?',
    'In which year was the Consumer Protection Act (COPRA) enacted in India?',
    $json$[{"key":"A","text_hi":"1986","text_en":"1986"},{"key":"B","text_hi":"1980","text_en":"1980"},{"key":"C","text_hi":"1987","text_en":"1987"},{"key":"D","text_hi":"1988","text_en":"1988"}]$json$::jsonb, 'A',
    '24 दिसम्बर 1986 को संसद द्वारा पारित, जिस कारण 24 दिसम्बर को राष्ट्रीय उपभोक्ता दिवस मनाया जाता है।', 'Passed on 24 December 1986.',
    'भारत में उपभोक्ता संरक्षण अधिनियम की घोषणा 24 दिसम्बर 1986 को हुई थी।', 'India’s Consumer Protection Act (COPRA) was enacted in 1986.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch12', 'Exam Pool: राज्य उपभोक्ता आयोग सीमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'COPRA 1986 के अनुसार यदि किसी वस्तु या सेवा का मूल्य 20 लाख रुपये से अधिक और 1 करोड़ रुपये से कम है, तो उपभोक्ता कहाँ शिकायत करेगा?',
    'Under COPRA 1986, where should a consumer file a claim valued above Rs. 20 lakh and under Rs. 1 crore?',
    $json$[{"key":"A","text_hi":"जिला फोरम","text_en":"District Forum"},{"key":"B","text_hi":"राष्ट्रीय आयोग","text_en":"National Commission"},{"key":"C","text_hi":"राज्य आयोग","text_en":"State Commission"},{"key":"D","text_hi":"ग्राम कचहरी","text_en":"Gram Kachahari"}]$json$::jsonb, 'C',
    'त्रि-स्तरीय तंत्र का मध्य स्तर (जिला 20 लाख तक, राष्ट्रीय 1 करोड़ से ऊपर)।', 'Middle tier of the 3-tier consumer redressal hierarchy.',
    '1986 अधिनियम के अनुसार ₹20 लाख से ₹1 करोड़ तक के विवाद राज्य उपभोक्ता आयोग में सुने जाते हैं।', 'Under COPRA 1986, claims between Rs. 20 lakh and Rs. 1 crore go to the State Commission.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch12', 'Exam Pool: एगमार्क खाद्य उत्पाद', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'कृषि एवं खाद्य उत्पादों (जैसे घी, शहद, मसाले व खाद्य तेल) की गुणवत्ता के लिए किस मानक चिह्न का प्रयोग किया जाता है?',
    'Which quality mark certifies agricultural and food products like ghee, honey, spices, and edible oil?',
    $json$[{"key":"A","text_hi":"हॉलमार्क","text_en":"Hallmark"},{"key":"B","text_hi":"ISI मार्क","text_en":"ISI Mark"},{"key":"C","text_hi":"इकोमार्क","text_en":"Ecomark"},{"key":"D","text_hi":"एगमार्क (Agmark)","text_en":"Agmark"}]$json$::jsonb, 'D',
    'अंग्रेजी के शब्द "Agriculture + Mark" से बना मानक चिह्न।', 'Portmanteau of "Agriculture" and "Mark".',
    'कृषि एवं खाद्य उत्पादों की शुद्धता के लिए एगमार्क (Agmark) प्रमाणन दिया जाता है।', 'Agmark certifies agricultural and food product quality.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch12', 'लघु उत्तरीय: वैश्वीकरण (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'वैश्वीकरण (Globalization) से आप क्या समझते हैं? भारत में इसके दो सकारात्मक प्रभाव लिखें।',
    'What do you understand by Globalization? Write two positive impacts of globalization on India.',
    NULL, NULL,
    'विश्व अर्थव्यवस्था से जुड़ाव (1991 LPG) + बेहतर उत्पाद/तकनीक, विदेशी निवेश (FDI) व IT रोजगार लिखें।', 'Define global economic integration + cite better consumer choice/tech, FDI, and IT/service jobs.',
    NULL, NULL,
    '**वैश्वीकरण** वह प्रक्रिया है जिसके द्वारा किसी देश की अर्थव्यवस्था को विश्व की अर्थव्यवस्था के साथ जोड़ा जाता है, जिससे वस्तुओं, सेवाओं, पूँजी, तकनीक और श्रम का निर्बाध प्रवाह होता है। भारत में इसे **1991 की नई आर्थिक नीति** के अंतर्गत अपनाया गया।
1. **विदेशी निवेश व आधुनिक तकनीक:** बहुराष्ट्रीय कंपनियों (MNCs) के आने से दूरसंचार, वाहन व सूचना प्रौद्योगिकी (IT) में भारी निवेश व नए रोजगार बढ़े।
2. **उपभोक्ताओं को लाभ:** प्रतिस्पर्धा बढ़ने से बेहतर गुणवत्ता की वस्तुएँ कम कीमत पर और अधिक विकल्पों में उपलब्ध हुई हैं।', '**Globalization** is the process of integrating a country’s economy with the world economy for free movement of goods, services, capital, technology, and labour, adopted in India in **1991**.
1. **FDI & Modern Technology:** Entry of MNCs boosted telecom, automobiles, and IT/BPO employment.
2. **Consumer Welfare:** Greater competition delivered higher-quality goods with wider choice at competitive prices.',
    $json$[{"cue_hi":"विश्व अर्थव्यवस्था से जुड़ाव + 1991 LPG नीति","cue_en":"Global integration + 1991 LPG"},{"cue_hi":"लाभ: विदेशी निवेश/IT रोजगार + सस्ते व बेहतर उत्पाद","cue_en":"Benefits: FDI/IT jobs + better consumer choice"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वैश्वीकरण की सटीक परिभाषा (वस्तु-पूँजी-तकनीक प्रवाह)","criterion_en":"Defines globalization accurately"},{"step_no":2,"marks":1,"criterion_hi":"दो प्रामाणिक सकारात्मक प्रभाव लिखने पर","criterion_en":"Mentions two valid positive impacts on India"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0012-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch12', 'दीर्घ उत्तरीय: उपभोक्ता अधिकार व संरक्षण (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'उपभोक्ता संरक्षण अधिनियम के अंतर्गत उपभोक्ता के प्रमुख अधिकार कौन-से हैं? उपभोक्ता शिकायत निवारण की त्रि-स्तरीय व्यवस्था स्पष्ट करें।',
    'Explain the major Consumer Rights under the Consumer Protection Act and describe the three-tier consumer redressal machinery.',
    NULL, NULL,
    'COPRA 1986/2019 परिचय + 6 अधिकार + त्रि-स्तरीय आयोग (जिला, राज्य, राष्ट्रीय) + ISI/एगमार्क/हॉलमार्क।', 'Include COPRA 1986/2019, all 6 rights, and District/State/National Commissions.',
    NULL, NULL,
    'उपभोक्ताओं को मिलावट, कम तौल और ठगी से बचाने हेतु भारत सरकार ने **24 दिसम्बर 1986** को **उपभोक्ता संरक्षण अधिनियम (COPRA)** पारित किया (जिसे **2019** में और सशक्त बनाया गया)।

**उपभोक्ता के 6 प्रमुख अधिकार:**
1. **सुरक्षा का अधिकार:** जीवन व स्वास्थ्य के लिए हानिकारक उत्पादों से सुरक्षा (ISI/हॉलमार्क/एगमार्क चिह्न)।
2. **सूचना पाने का अधिकार:** MRP, निर्माण व समाप्ति तिथि और सामग्री की स्पष्ट जानकारी।
3. **चुनने (पसंद) का अधिकार:** विभिन्न ब्रांड व मूल्य के विकल्पों में स्वतंत्र चुनाव।
4. **सुनवाई का अधिकार:** ठगी होने पर उपभोक्ता मंच के समक्ष अपनी बात रखने का अधिकार।
5. **क्षतिपूर्ति (उपचार) का अधिकार:** खराब वस्तु बदलवाने, पैसा वापस पाने या हर्जाना पाने का हक।
6. **उपभोक्ता शिक्षा का अधिकार:** अपने अधिकारों व कर्तव्यों के प्रति जागरूक होने का अधिकार।

**त्रि-स्तरीय न्यायिक निवारण तंत्र:**
1. **जिला उपभोक्ता फोरम/आयोग:** प्रत्येक जिले में (1986: ₹20 लाख तक | नया 2019: ₹1 करोड़ तक के मामले)।
2. **राज्य उपभोक्ता आयोग:** राज्य मुख्यालय में (1986: ₹20 लाख से ₹1 करोड़ | नया 2019: ₹1 करोड़ से ₹10 करोड़)।
3. **राष्ट्रीय उपभोक्ता आयोग (नई दिल्ली):** शीर्ष मंच (1986: ₹1 करोड़+ | नया 2019: ₹10 करोड़+)। अंतिम अपील सर्वोच्च न्यायालय में की जा सकती है।', 'To protect buyers from adulteration, overcharging, and unfair trade, India enacted the **Consumer Protection Act (COPRA) on 24 December 1986** (strengthened in **2019**).

**Six Fundamental Consumer Rights:**
1. **Right to Safety** against hazardous goods (verified via ISI, Agmark, Hallmark).
2. **Right to be Informed** of MRP, ingredients, and expiry date.
3. **Right to Choose** freely among competing brands.
4. **Right to be Heard** at official consumer forums.
5. **Right to Seek Redressal** (replacement, refund, or compensation).
6. **Right to Consumer Education** to make informed purchases.

**Three-Tier Redressal Machinery:**
1. **District Commission:** Up to Rs. 20 lakh (1986) / up to Rs. 1 crore (2019 Act).
2. **State Commission:** Rs. 20 lakh–1 crore (1986) / Rs. 1–10 crore (2019 Act).
3. **National Commission (New Delhi):** Above Rs. 1 crore (1986) / above Rs. 10 crore (2019 Act), with final appeal to the Supreme Court.',
    $json$[{"cue_hi":"COPRA 24 दिसम्बर 1986 (संशोधित 2019)","cue_en":"COPRA 24 Dec 1986 (updated 2019)"},{"cue_hi":"6 अधिकार: सुरक्षा, सूचना, चुनाव, सुनवाई, उपचार, शिक्षा","cue_en":"6 Rights: Safety, Info, Choose, Heard, Redressal, Education"},{"cue_hi":"3 स्तर: जिला -> राज्य -> राष्ट्रीय आयोग (नई दिल्ली)","cue_en":"3 Tiers: District -> State -> National Commission"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"COPRA 1986/2019 का संक्षिप्त परिचय व उद्देश्य","criterion_en":"Introduces COPRA 1986/2019 and its objective"},{"step_no":2,"marks":2,"criterion_hi":"उपभोक्ता के सभी 6 अधिकारों का स्पष्ट उल्लेख","criterion_en":"Lists and explains all 6 consumer rights clearly"},{"step_no":3,"marks":1.5,"criterion_hi":"त्रि-स्तरीय आयोग (जिला, राज्य, राष्ट्रीय) व सीमा का सही विवरण","criterion_en":"Details 3-tier forums with monetary limits"},{"step_no":4,"marks":0.5,"criterion_hi":"पक्की रसीद/मानक चिह्न व जागरूक उपभोक्ता निष्कर्ष","criterion_en":"Mentions bill/quality marks in conclusion"}]$json$::jsonb,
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
-- CHAPTER 13: BSEB-10-SST-CH13 — Natural Disasters & Bihar Disaster Management
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch13',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्राकृतिक आपदाएँ एवं बिहार में आपदा प्रबंधन",
  "title_en": "30-Second Mindmap: Natural Disasters & Bihar Management",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst13-root",
    "label_hi": "आपदा प्रबंधन (बिहार विशेष)",
    "label_en": "Disaster Management (Bihar)",
    "subtitle_hi": "भूगोल खण्ड-ख (आपदा प्रबंधन) · पाठ 1–6 · 6 अंक",
    "subtitle_en": "Geography Part-B (Disaster Mgmt) · Ch 1–6 · 6 Marks"
  },
  "branches": [
    {
      "id": "sst13-b1",
      "label_hi": "1. आपदा के दो मुख्य प्रकार",
      "label_en": "1. Two Types of Disasters",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst13-b1a",
          "label_hi": "प्राकृतिक: बाढ़, सुखाड़, भूकम्प, सुनामी, चक्रवात, भूस्खलन",
          "label_en": "Natural: Flood, Drought, Earthquake, Tsunami, Cyclone, Landslide"
        },
        {
          "id": "sst13-b1b",
          "label_hi": "मानवजनित: सांप्रदायिक दंगे, आतंकवाद, महामारी, रेल/सड़क दुर्घटना, रासायनिक रिसाव",
          "label_en": "Man-made: Riots, Terrorism, Epidemics, Transport & Chemical accidents"
        }
      ]
    },
    {
      "id": "sst13-b2",
      "label_hi": "2. बिहार में बाढ़ व सुखाड़",
      "label_en": "2. Floods & Drought in Bihar",
      "color": "#059669",
      "children": [
        {
          "id": "sst13-b2a",
          "label_hi": "उत्तरी बिहार: बाढ़ग्रस्त (कोसी = \"बिहार का शोक\", 2008 कुसहा तटबंध टूटा)",
          "label_en": "North Bihar: Flood-prone (Kosi = Sorrow of Bihar, 2008 Kusaha breach)"
        },
        {
          "id": "sst13-b2b",
          "label_hi": "दक्षिणी बिहार: सुखाड़ग्रस्त (25% से कम वर्षा; उपाय: जल संचयन, ड्रिप सिंचाई)",
          "label_en": "South Bihar: Drought-prone (<25% deficit rain; Rainwater harvesting, Drip)"
        }
      ]
    },
    {
      "id": "sst13-b3",
      "label_hi": "3. भूकम्प एवं सुनामी सुरक्षा",
      "label_en": "3. Earthquake & Tsunami Safety",
      "color": "#D97706",
      "children": [
        {
          "id": "sst13-b3a",
          "label_hi": "भूकम्प: अधिकेंद्र, सिस्मोग्राफ/रिक्टर स्केल | 1934 बिहार भूकम्प | उत्तरी बिहार = ज़ोन V | भवन = आयताकार",
          "label_en": "Quake: Epicenter, Richter scale | 1934 Bihar quake | North Bihar = Zone V | Rectangular plan"
        },
        {
          "id": "sst13-b3b",
          "label_hi": "सुनामी: जापानी शब्द (\"त्सु+नामी\"), महासागर की तली में भूकम्प | 26 दिसम्बर 2004 (हिन्द महासागर)",
          "label_en": "Tsunami: Japanese word, undersea quake | 26 December 2004 Indian Ocean Tsunami"
        }
      ]
    },
    {
      "id": "sst13-b4",
      "label_hi": "4. आकस्मिक प्रबंधन व संचार",
      "label_en": "4. Rescue & Emergency Comms",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst13-b4a",
          "label_hi": "मलबे में दबे लोगों का पता: इन्फ्रारेड कैमरा | बाढ़: ऊँची भूमि | आग: ठंडा पानी/अग्निशामक",
          "label_en": "Debris rescue: Infrared Camera | Flood: High ground | Fire: Cold water/extinguisher"
        },
        {
          "id": "sst13-b4b",
          "label_hi": "सामान्य संचार ध्वस्त कारण: केबल टूटना | वैकल्पिक: हैम (HAM) रेडियो, वॉकी-टॉकी, उपग्रह संचार (सैटेलाइट)",
          "label_en": "Outage cause: Cable snap | Backup: HAM Radio, Walkie-Talkie, Satellite Comms"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst13-sec1",
    "order": 1,
    "heading_hi": "1. आपदा क्या है? प्राकृतिक आपदा बनाम मानवजनित आपदा",
    "heading_en": "1. What Is a Disaster? Natural vs Man-Made Disasters",
    "analogy_hi": "जब बारिश सामान्य होती है तो खेत लहलहाते हैं, पर जब वही बारिश कोसी-गंडक के तटबंध तोड़कर हजारों गाँव डुबो दे और जन-धन की भारी हानि करे, तो वह **आपदा (Disaster)** बन जाती है। बिहार बोर्ड में आपदा प्रबंधन के **सभी 6 अंक सीधे और आसान** होते हैं!",
    "analogy_en": "Normal monsoon rain feeds Bihar’s paddy fields, but when torrents breach Kosi embankments and submerge villages, a hazard turns into a **Disaster**. All **6 Disaster Management marks** in BSEB are crisp and high-scoring!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्राकृतिक आपदा बनाम मानवजनित आपदा (100% बोर्ड OMR वर्गीकरण)",
      "title_en": "Natural Disasters vs Man-Made Disasters (BSEB Classification)",
      "headers_hi": [
        "आधार",
        "प्राकृतिक आपदा (Natural)",
        "मानवजनित आपदा (Man-Made)"
      ],
      "headers_en": [
        "Basis",
        "Natural Disaster",
        "Man-Made Disaster"
      ],
      "rows": [
        {
          "cells_hi": [
            "उत्पत्ति कारण",
            "प्राकृतिक व भूगर्भिक शक्तियों से स्वतः उत्पन्न",
            "मानवीय लापरवाही, नफरत या तकनीकी त्रुटि से उत्पन्न"
          ],
          "cells_en": [
            "Origin",
            "Triggered by natural or geological forces",
            "Caused by human negligence, conflict, or industrial failure"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख उदाहरण",
            "भूकम्प, बाढ़, सुखाड़, सुनामी, चक्रवात, भूस्खलन, हिमस्खलन",
            "सांप्रदायिक दंगे, आतंकवाद, महामारी, भोपाल गैस त्रासदी, सड़क/रेल दुर्घटना"
          ],
          "cells_en": [
            "Examples",
            "Earthquake, Flood, Drought, Tsunami, Cyclone, Landslide",
            "Communal riots, Terrorism, Epidemics, Bhopal Gas leak, Rail accidents"
          ]
        },
        {
          "cells_hi": [
            "आपदा प्रबंधन के 3 चरण",
            "पूर्व तैयारी -> आपदा के समय बचाव -> आपदा के बाद पुनर्वास",
            "सामाजिक सद्भाव, सुरक्षा नियम, कानून का पालन व सतर्कता"
          ],
          "cells_en": [
            "3 Management Phases",
            "Preparedness -> Emergency Response -> Rehabilitation",
            "Social harmony, safety audits, strict law enforcement"
          ]
        }
      ]
    },
    "concept_md_hi": "### आपदा प्रबंधन (Disaster Management) क्यों आवश्यक है?\n- प्राकृतिक आपदाओं (जैसे भूकम्प या चक्रवात) को पूरी तरह रोका नहीं जा सकता, परंतु पूर्व चेतावनी, जागरूकता, भूकम्परोधी भवन और त्वरित बचाव (**आपदा प्रबंधन**) से **जान-माल की क्षति को 80% तक कम** किया जा सकता है।\n- **राष्ट्रीय व राज्य बचाव बल:** भारत में **NDRF (राष्ट्रीय आपदा मोचन बल)** और बिहार में **SDRF (राज्य आपदा मोचन बल)** तथा प्रत्येक विद्यालय में **विद्यालय आपदा प्रबंधन समिति** गठित की जाती है।",
    "concept_md_en": "### Why Disaster Management Matters\n- While natural hazards like earthquakes cannot be stopped, early warning, resilient construction, and community readiness (**Disaster Management**) drastically cut casualties and property loss.\n- **Response Forces:** **NDRF** nationally and **SDRF** in Bihar lead rapid rescue operations alongside community volunteers.",
    "exam_tip_hi": "OMR में बार-बार आता है: **\"इनमें कौन प्राकृतिक आपदा नहीं है?\" -> आतंकवाद / सांप्रदायिक दंगा / महामारी** (ये मानवजनित आपदाएँ हैं)!",
    "exam_tip_en": "Classic OMR: \"Which is NOT a natural disaster?\" -> **Terrorism / Communal Riots / Epidemics** (these are man-made)!",
    "glossary_terms": [
      {
        "term_hi": "प्राकृतिक आपदा",
        "term_en": "Natural Disaster",
        "pronunciation_hi": "प्रा-कृ-ति-क आ-प-दा",
        "definition_hi": "प्रकृति की असामान्य हलचल से अचानक होने वाली विनाशकारी घटना (बाढ़, भूकम्प, सुनामी, सुखाड़) जिससे व्यापक जन-धन हानि हो।",
        "definition_en": "Sudden destructive natural event (flood, quake, tsunami, drought) causing heavy human and property loss."
      },
      {
        "term_hi": "आपदा प्रबंधन",
        "term_en": "Disaster Management",
        "pronunciation_hi": "आ-प-दा प्र-बं-ध-न",
        "definition_hi": "आपदा से पहले तैयारी, आपदा के दौरान जीवन रक्षा तथा आपदा के बाद पुनर्निर्माण की सुनियोजित व्यवस्था।",
        "definition_en": "Coordinated cycle of preparedness, emergency rescue, and post-disaster rehabilitation."
      }
    ],
    "quick_check": {
      "q_hi": "सांप्रदायिक दंगा और आतंकवाद किस प्रकार की आपदाएँ हैं?",
      "q_en": "Communal riots and terrorism belong to which category of disasters?",
      "answer_hi": "**मानवजनित आपदाएँ (Man-made Disasters)**।",
      "answer_en": "**Man-made Disasters**."
    }
  },
  {
    "id": "sst13-sec2",
    "order": 2,
    "heading_hi": "2. बिहार में बाढ़ (कोसी — बिहार का शोक) और सुखाड़ प्रबंधन",
    "heading_en": "2. Floods (Kosi — Sorrow of Bihar) & Drought Management in Bihar",
    "analogy_hi": "बिहार की भौगोलिक विडंबना देखिए — एक ही समय में **उत्तरी बिहार** (सुपौल, सहरसा, दरभंगा, मधुबनी, मुजफ्फरपुर, सीतामढ़ी) नेपाल से आने वाली कोसी, गंडक व बागमती के पानी में डूबा रहता है, जबकि **दक्षिणी बिहार** (गया, नवादा, औरंगाबाद, जमुई, बांका) में किसान बारिश के अभाव में सुखाड़ झेलते हैं!",
    "analogy_en": "Bihar faces a striking dual challenge: **North Bihar** suffers recurring floods from Himalayan rivers like Kosi, Gandak, and Bagmati, while **South Bihar** districts like Gaya, Nawada, and Aurangabad frequently face drought!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बिहार की दोहरी जल-आपदा: उत्तरी बिहार बाढ़ बनाम दक्षिणी बिहार सुखाड़ प्रबंधन",
      "title_en": "Bihar’s Twin Water Hazards: North Floods vs South Drought Management",
      "direction": "LR",
      "steps": [
        {
          "id": "fl1",
          "label_hi": "उत्तरी बिहार: बाढ़ (कोसी नदी)",
          "label_en": "North Bihar: Floods (Kosi)",
          "detail_hi": "हिमालयी नदियों में गाद (सिल्ट) जमाव, मार्ग परिवर्तन · अगस्त 2008 कुसहा तटबंध प्रलय",
          "detail_en": "Heavy siltation & course shifts · Aug 2008 Kusaha embankment breach",
          "accent": "indigo"
        },
        {
          "id": "fl2",
          "label_hi": "बाढ़ सुरक्षा व प्रबंधन",
          "label_en": "Flood Safety & Control",
          "detail_hi": "ऊँची भूमि पर जाना, नाव/तैराकी, उबला जल, तटबंध मरम्मत, नदियों के किनारे वृक्षारोपण",
          "detail_en": "Move to high ground, boats, boiled water, embankments & afforestation",
          "accent": "emerald"
        },
        {
          "id": "dr1",
          "label_hi": "दक्षिणी बिहार: कृषि सुखाड़",
          "label_en": "South Bihar: Agri Drought",
          "detail_hi": "सामान्य से 25% कम वर्षा -> मिट्टी की नमी व फसल नष्ट (धीमी गति की आपदा)",
          "detail_en": "Rain >25% below normal -> soil moisture loss (slow-onset disaster)",
          "accent": "amber"
        },
        {
          "id": "dr2",
          "label_hi": "सुखाड़ बचाव के उपाय",
          "label_en": "Drought Mitigation",
          "detail_hi": "वर्षा जल संचयन (Rainwater Harvesting), आहर-पइन, ड्रिप व स्प्रिंकलर सिंचाई, सूखा-रोधी फसल",
          "detail_en": "Rainwater harvesting, traditional Ahar-Pyne, drip/sprinkler irrigation",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "fl1",
          "to": "fl2",
          "label_hi": "बाढ़ प्रबंधन",
          "label_en": "Flood control"
        },
        {
          "from": "dr1",
          "to": "dr2",
          "label_hi": "जल संरक्षण",
          "label_en": "Water conservation"
        }
      ]
    },
    "concept_md_hi": "### बाढ़ एवं सुखाड़ से जुड़े प्रमुख बोर्ड तथ्य\n- **बिहार का शोक (Sorrow of Bihar):** **कोसी नदी** — नेपाल से अत्यधिक गाद लाने और बार-बार धारा बदलने के कारण। **पश्चिम बंगाल का शोक = दामोदर नदी**।\n- **2008 की कोसी बाढ़:** अगस्त 2008 में नेपाल के कुसहा में पूर्वी कोसी तटबंध टूटने से सुपौल, मधेपुरा, सहरसा, अररिया व पूर्णिया में भीषण तबाही हुई।\n- **बाढ़ के समय सुरक्षित स्थान:** बाढ़ आने पर हमें **ऊँची भूमि वाले स्थान** पर जाना चाहिए (कभी भी गाँव के निचले हिस्से या पेड़ के नीचे न रुकें)।\n- **कृषि सुखाड़ (Agricultural Drought):** जल के अभाव (सामान्य से 25% या अधिक कम वर्षा) के कारण मिट्टी की नमी खत्म होने से फसलों का सूखना कृषि सुखाड़ कहलाता है। बिहार की पारंपरिक **आहर-पइन (Ahar-Pyne)** सिंचाई प्रणाली और **वर्षा जल संचयन (छत का पानी टंकी/कुएँ में जमा करना)** इसके सर्वोत्तम स्थानीय उपाय हैं।",
    "concept_md_en": "### Key Board Facts on Floods & Drought\n- **Sorrow of Bihar:** **Kosi River** (heavy Himalayan siltation and frequent channel shifting); **Sorrow of Bengal = Damodar River**.\n- **Immediate Flood Action:** Always move promptly to **higher ground** with dry food, torch, and safe drinking water.\n- **Agricultural Drought:** Occurs when rainfall drops over 25% below normal, exhausting soil moisture. Traditional **Ahar-Pyne** tanks, **rainwater harvesting**, and **drip/sprinkler irrigation** are top remedies.",
    "exam_tip_hi": "बिहार बोर्ड में लगातार पूछे जाने वाले 3 OMR: **(1) किस नदी को \"बिहार का शोक\" कहा जाता है? -> कोसी**, **(2) बिहार का कौन-सा क्षेत्र बाढ़ग्रस्त है? -> उत्तरी बिहार**, **(3) कृषि सुखाड़ किसके अभाव में होता है? -> जल के अभाव में**!",
    "exam_tip_en": "Three repeat OMRs: **Sorrow of Bihar = Kosi**; **Flood-prone region = North Bihar**; **Agricultural drought is caused by lack of = Water**!",
    "glossary_terms": [
      {
        "term_hi": "कृषि सुखाड़",
        "term_en": "Agricultural Drought",
        "pronunciation_hi": "कृ-षि सु-खा-ड़",
        "definition_hi": "वर्षा की भारी कमी के कारण मिट्टी की नमी समाप्त हो जाना जिससे बोई गई फसलें सूखकर नष्ट हो जाएँ।",
        "definition_en": "Deficiency of soil moisture due to scarce rainfall causing standing crops to wither."
      },
      {
        "term_hi": "वर्षा जल संचयन",
        "term_en": "Rainwater Harvesting",
        "pronunciation_hi": "व-र्षा ज-ल सं-च-य-न",
        "definition_hi": "बारिश के पानी को छतों, तालाबों और आहर-पइन में एकत्र कर भूजल पुनर्भरण व सिंचाई हेतु सुरक्षित रखना।",
        "definition_en": "Collecting and storing rainwater from roofs and catchments to recharge groundwater and fight drought."
      }
    ],
    "quick_check": {
      "q_hi": "बाढ़ के समय लोगों को किस स्थान पर जाना चाहिए और बिहार का कौन-सा भाग मुख्यतः बाढ़ से प्रभावित है?",
      "q_en": "Where should people move during a flood, and which region of Bihar is most flood-prone?",
      "answer_hi": "**ऊँची भूमि वाले स्थान** पर जाना चाहिए; **उत्तरी बिहार** मुख्यतः बाढ़ग्रस्त क्षेत्र है।",
      "answer_en": "Move to **higher ground**; **North Bihar** is the primary flood-prone region."
    }
  },
  {
    "id": "sst13-sec3",
    "order": 3,
    "heading_hi": "3. भूकम्प (1934 बिहार भूकम्प, ज़ोन V, आयताकार भवन) एवं सुनामी (2004)",
    "heading_en": "3. Earthquakes (1934 Bihar Quake, Zone V, Safe Design) & Tsunami (2004)",
    "analogy_hi": "जब शांत तालाब में एक पत्थर फेंका जाता है तो चारों ओर गोलाकार लहरें फैलती हैं। ठीक वैसे ही जब पृथ्वी की गहराई (**भूकम्प केंद्र / Focus**) में चट्टानें टकराती हैं, तो ठीक उसके ऊपर सतह पर (**अधिकेंद्र / Epicenter**) सबसे तेज झटका लगता है — और यदि यही भूकम्प समुद्र की तली में आए तो विनाशकारी **सुनामी** उठती है!",
    "analogy_en": "Just as dropping a stone in a pond sends out circular ripples, energy released deep underground (**Focus**) strikes hardest directly above at the **Epicenter** — and when that quake occurs on the ocean floor, it unleashes a **Tsunami**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भूकम्प की संरचना (केंद्र बनाम अधिकेंद्र) एवं भूकम्परोधी भवन का सुरक्षित नक्शा",
      "title_en": "Anatomy of an Earthquake (Focus vs Epicenter) & Safe Rectangular Building Design",
      "caption_hi": "भूकम्प मापक यंत्र: सिस्मोग्राफ (तीव्रता: रिक्टर स्केल) · बिहार में विनाशकारी भूकम्प: 1934 ई.",
      "caption_en": "Instrument: Seismograph (Scale: Richter) · Historic Bihar Quake: 1934",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 18,
          "width": 320,
          "height": 235,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 178,
          "y": 42,
          "text_hi": "भूकम्प केंद्र (Focus) व अधिकेंद्र (Epicenter)",
          "text_en": "Earthquake Focus & Epicenter",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 35,
          "y1": 105,
          "x2": 320,
          "y2": 105,
          "stroke": "#78350F",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 72,
          "y": 95,
          "text_hi": "पृथ्वी की सतह",
          "text_en": "Earth Surface",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "circle",
          "cx": 178,
          "cy": 195,
          "r": 9,
          "fill": "#DC2626",
          "stroke": "#991B1B",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 178,
          "cy": 195,
          "r": 28,
          "fill": "none",
          "stroke": "#F59E0B",
          "strokeWidth": 1.5
        },
        {
          "kind": "circle",
          "cx": 178,
          "cy": 195,
          "r": 52,
          "fill": "none",
          "stroke": "#F59E0B",
          "strokeWidth": 1.5
        },
        {
          "kind": "arrow",
          "x1": 178,
          "y1": 185,
          "x2": 178,
          "y2": 112,
          "stroke": "#DC2626",
          "strokeWidth": 2.5
        },
        {
          "kind": "circle",
          "cx": 178,
          "cy": 105,
          "r": 7,
          "fill": "#1E3A8A",
          "stroke": "#1E40AF",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 255,
          "y": 92,
          "text_hi": "अधिकेंद्र (Epicenter)",
          "text_en": "Epicenter (Max shock)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 178,
          "y": 235,
          "text_hi": "भूकम्प केंद्र / उद्गम केंद्र (Focus)",
          "text_en": "Seismic Focus (Underground)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 356,
          "y": 18,
          "width": 266,
          "height": 235,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 489,
          "y": 42,
          "text_hi": "भूकम्परोधी सुरक्षित भवन आकृति",
          "text_en": "Earthquake-Resistant Design",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 414,
          "y": 66,
          "width": 150,
          "height": 68,
          "rx": 4,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "label",
          "x": 489,
          "y": 104,
          "text_hi": "आयताकार (Rectangular)",
          "text_en": "Rectangular Plan (Safest)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 489,
          "y": 158,
          "text_hi": "• गहरी नींव व सरिया बंधन (Lintel Band)",
          "text_en": "• Deep foundation & steel tie-bands",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 489,
          "y": 182,
          "text_hi": "• L, T या U आकार से बचें",
          "text_en": "• Avoid asymmetric L, T, U shapes",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 489,
          "y": 206,
          "text_hi": "• उत्तरी बिहार (नेपाल सीमा) = ज़ोन V",
          "text_en": "• North Bihar (Nepal border) = Zone V",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 489,
          "y": 230,
          "text_hi": "• 26 दिस. 2004 = हिन्द महासागर सुनामी",
          "text_en": "• 26 Dec 2004 = Indian Ocean Tsunami",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### भूकम्प एवं सुनामी के महत्वपूर्ण बोर्ड तथ्य\n- **भूकम्प तरंगें:** तीन प्रमुख तरंगें होती हैं — **P (प्राथमिक — सबसे तेज)**, **S (द्वितीयक)** और **L (दीर्घ/धरातलीय — सबसे विनाशकारी)**।\n- **बिहार में भूकम्प ज़ोन:** भारत को 4 भूकम्प ज़ोन (II, III, IV, V) में बाँटा गया है (ज़ोन V सर्वाधिक खतरनाक)। **नेपाल सीमा से सटे उत्तरी बिहार के जिले (सीतामढ़ी, मधुबनी, दरभंगा, सुपौल, सहरसा, अररिया, किशनगंज) ज़ोन V** में तथा पटना-गया ज़ोन IV/III में आते हैं। **15 जनवरी 1934** को बिहार में भयंकर विनाशकारी भूकम्प आया था।\n- **भूकम्प संभावित क्षेत्रों में भवनों की आकृति:** हमेशा **आयताकार (Rectangular)** होनी चाहिए; दीवारों में क्षैतिज सरिया बंधन और हल्की छत सुरक्षित होती है।\n- **सुनामी (Tsunami):** यह **जापानी भाषा** का शब्द है (`त्सु = बंदरगाह`, `नामी = लहर`)। सुनामी **महासागर की तली में आने वाले भूकम्प** से उत्पन्न होती है। **26 दिसम्बर 2004** को बंगाल की खाड़ी / हिन्द महासागर में भयंकर सुनामी आई थी। समुद्र तट पर **मैंग्रोव वन** लगाना और कंक्रीट तटबंध बनाना सुनामी से बचाव के प्रभावी उपाय हैं।",
    "concept_md_en": "### Essential Earthquake & Tsunami Facts\n- **Seismic Waves:** **P-waves** (fastest primary), **S-waves** (secondary), and **L-waves** (surface waves — most destructive).\n- **Bihar Seismic Zones:** India has 4 seismic zones (II, III, IV, V; Zone V highest risk). North Bihar border districts (Sitamarhi, Madhubani, Darbhanga, Supaul, Saharsa, Kishanganj) fall in **Zone V**. Bihar’s worst historic earthquake struck in **1934**.\n- **Safe Building Plan:** **Rectangular** layout with reinforced horizontal bands and light roofs.\n- **Tsunami:** Japanese term (`Tsu` = harbour, `Nami` = wave) caused by **undersea earthquakes on the ocean floor**. The devastating Indian Ocean Tsunami struck on **26 December 2004**; **mangrove forests** act as natural coastal shields.",
    "exam_tip_hi": "OMR में 4 गोल्डन तथ्य: **(1) सुनामी कहाँ आती है? -> समुद्र में**, **(2) सुनामी का प्रमुख कारण -> समुद्र में भूकम्प आना**, **(3) भयंकर सुनामी तिथि -> 26 दिसम्बर 2004**, **(4) भूकम्प संभावित क्षेत्र में भवन की आकृति -> आयताकार**!",
    "exam_tip_en": "Four golden OMR locks: **Tsunami occurs in = Sea/Ocean**; **Cause = Undersea earthquake**; **Date = 26 Dec 2004**; **Safe building shape = Rectangular**!",
    "glossary_terms": [
      {
        "term_hi": "अधिकेंद्र (एपीसेंटर)",
        "term_en": "Epicenter",
        "pronunciation_hi": "अ-धि-कें-द्र",
        "definition_hi": "पृथ्वी की सतह पर स्थित वह बिंदु जो भूगर्भ के भूकम्प केंद्र (Focus) के ठीक लंबवत ऊपर होता है; यहाँ सर्वप्रथम व सर्वाधिक झटका महसूस होता है।",
        "definition_en": "Point on the Earth’s surface directly above the underground seismic focus where waves hit first and strongest."
      },
      {
        "term_hi": "सुनामी",
        "term_en": "Tsunami",
        "pronunciation_hi": "सु-ना-मी",
        "definition_hi": "महासागर की तली में भूकम्प या ज्वालामुखी हलचल से उत्पन्न अत्यंत ऊँची व विनाशकारी समुद्री लहरें।",
        "definition_en": "Giant destructive ocean waves triggered by undersea earthquakes on the seabed."
      }
    ],
    "quick_check": {
      "q_hi": "भूकम्प केंद्र के ऊर्ध्वाधर पृथ्वी पर स्थित केंद्र को क्या कहते हैं और बिहार में विनाशकारी भूकम्प किस वर्ष आया था?",
      "q_en": "What is the surface point directly above the focus called, and in which year did Bihar’s devastating historic earthquake occur?",
      "answer_hi": "**अधिकेंद्र (Epicenter)** · बिहार का विनाशकारी भूकम्प: **1934 ई.**।",
      "answer_en": "**Epicenter** · Historic Bihar Earthquake: **1934**."
    }
  },
  {
    "id": "sst13-sec4",
    "order": 4,
    "heading_hi": "4. जीवन रक्षक आकस्मिक प्रबंधन एवं आपदा काल में वैकल्पिक संचार व्यवस्था",
    "heading_en": "4. Life-Saving Emergency Management & Alternative Disaster Communication",
    "analogy_hi": "सोचिए, यदि बड़े भूकम्प या चक्रवात में बिजली के खंभे उखड़ जाएँ, मोबाइल टावर गिर जाएँ और इंटरनेट केबल टूट जाए, तो राहत दल को संदेश कैसे भेजा जाएगा? ऐसे समय में **हैम (HAM) रेडियो**, **वॉकी-टॉकी** और **उपग्रह संचार (सैटेलाइट फोन)** ही जीवन रक्षक बनते हैं!",
    "analogy_en": "When an earthquake or cyclone topples mobile towers and snaps fiber cables, ordinary phones go dead. In those critical hours, **HAM Radio**, **Walkie-Talkies**, and **Satellite Phones** save lives!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "आकस्मिक जीवन रक्षा प्रबंधन एवं वैकल्पिक संचार साधन (BSEB मास्टर सारणी)",
      "title_en": "Emergency Rescue Actions & Alternative Communication Systems",
      "headers_hi": [
        "आपदा स्थिति / आवश्यकता",
        "तत्काल वैज्ञानिक उपाय / उपकरण",
        "प्रमुख बोर्ड परीक्षा तथ्य"
      ],
      "headers_en": [
        "Emergency Situation",
        "Immediate Action / Device",
        "BSEB Exam Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "मलबे के नीचे दबे लोगों का पता लगाना",
            "इन्फ्रारेड कैमरा (Infrared Camera) व प्रशिक्षित खोजी कुत्ते",
            "शरीर की ऊष्मा से मलबे के नीचे जीवित व्यक्ति की पहचान"
          ],
          "cells_en": [
            "Locating people trapped under debris",
            "Infrared Camera & trained rescue dogs",
            "Repeated OMR: Infrared Camera detects body heat"
          ]
        },
        {
          "cells_hi": [
            "आग से जलने की स्थिति में प्राथमिक उपचार",
            "जले स्थान पर ठंडा पानी डालना -> अस्पताल पहुँचाना",
            "बर्फ या तेल/घी न लगाएँ; तत्काल ठंडा पानी डालें"
          ],
          "cells_en": [
            "First aid for fire burns",
            "Pour cool clean water on burn -> rush to hospital",
            "Never apply oil/ice; cool water first"
          ]
        },
        {
          "cells_hi": [
            "सामान्य संचार व्यवस्था बाधित होने का प्रमुख कारण",
            "केबल का टूट जाना (तथा टावर गिरना / बिजली गुल)",
            "SCERT पाठ 5 का सर्वाधिक पूछा गया OMR"
          ],
          "cells_en": [
            "Primary cause of normal communication breakdown",
            "Snapping of cables (plus tower/power failure)",
            "Top SCERT Ch 5 OMR answer"
          ]
        },
        {
          "cells_hi": [
            "वैकल्पिक संचार साधन (आपदा काल)",
            "1. रेडियो संचार / हैम (HAM / Amateur) रेडियो, 2. वॉकी-टॉकी, 3. उपग्रह संचार (सैटेलाइट फोन)",
            "सैटेलाइट फोन अंतरिक्ष उपग्रह से सीधे जुड़ते हैं — टावर गिरने पर भी चालू"
          ],
          "cells_en": [
            "Alternative Disaster Communication",
            "1. HAM / Amateur Radio, 2. Walkie-Talkie, 3. Satellite Phone",
            "Satellite phones work via space satellites even without towers"
          ]
        },
        {
          "cells_hi": [
            "सुदूर संवेदी उपग्रह (Remote Sensing Satellite)",
            "संसाधनों की खोज, बाढ़-सुखाड़ मानचित्रण व चक्रवात पूर्वानुमान",
            "भारत के IRS व INSAT उपग्रह (ISRO द्वारा संचालित)"
          ],
          "cells_en": [
            "Remote Sensing Satellites",
            "Resource mapping, flood/drought tracking & cyclone warnings",
            "Operated by ISRO (IRS & INSAT series)"
          ]
        }
      ]
    },
    "concept_md_hi": "### आपदा काल के तीन प्रमुख वैकल्पिक संचार साधन (बोर्ड 2-अंकीय प्रश्न)\n1. **रेडियो संचार (हैम रेडियो / Amateur Radio):** कम बिजली (बैटरी/सोलर) से चलने वाला विशेष रेडियो संचार जिसे प्रशिक्षित स्वयंसेवक बिना मोबाइल नेटवर्क के चलाते हैं।\n2. **वॉकी-टॉकी (Walkie-Talkie):** कम दूरी में बचाव दलों (NDRF/SDRF/पुलिस) के बीच त्वरित संवाद का वायरलेस साधन।\n3. **उपग्रह संचार (Satellite Communication):** अंतरिक्ष में स्थापित उपग्रहों (जैसे भारत के **INSAT**) द्वारा सीधे संपर्क — आपदा काल में यह **सबसे विश्वसनीय** साधन है।\n- **नोट (SCERT पाठ्यपुस्तक OMR):** सामान्य दिनों में *\"संचार का सबसे लोकप्रिय साधन\"* पूछे तो SCERT पुस्तक के अनुसार **सार्वजनिक टेलीफोन** (तथा आधुनिक संदर्भ में **मोबाइल**) दिया जाता है — विकल्प ध्यान से देखकर चुनें!",
    "concept_md_en": "### Three Alternative Communication Systems in Disasters\n1. **HAM / Amateur Radio:** Battery/solar-powered wireless radio operated by licensed volunteers independent of commercial towers.\n2. **Walkie-Talkie:** Short-range two-way wireless radio for rescue teams.\n3. **Satellite Communication (Satellite Phones):** Direct link via space satellites (such as India’s **INSAT**) — the most reliable system during severe disasters.\n- **Note:** **Remote Sensing Satellites** help locate natural resources and track floods, cyclones, and crop damage.",
    "exam_tip_hi": "इन 3 प्रश्नों को कभी न भूलें: **(1) मलबे के नीचे दबे लोगों का पता -> इन्फ्रारेड कैमरा**, **(2) सामान्य संचार बाधित होने का प्रमुख कारण -> केबल का टूट जाना**, **(3) आग से जलने पर प्राथमिक उपचार -> ठंडा पानी डालना**!",
    "exam_tip_en": "Three guaranteed OMRs: **Debris search -> Infrared Camera**; **Main telecom outage cause -> Cable snapping**; **Burn first aid -> Pour cold water**!",
    "glossary_terms": [
      {
        "term_hi": "हैम (HAM) रेडियो",
        "term_en": "HAM / Amateur Radio",
        "pronunciation_hi": "है-म रे-डि-यो",
        "definition_hi": "बैटरी या सौर ऊर्जा से चलने वाला गैर-व्यावसायिक रेडियो संचार जो आपदा में मोबाइल नेटवर्क ध्वस्त होने पर जीवन रक्षक बनता है।",
        "definition_en": "Non-commercial battery/solar-operated radio network vital for emergency alerts when mobile networks fail."
      },
      {
        "term_hi": "इन्फ्रारेड कैमरा",
        "term_en": "Infrared Camera",
        "pronunciation_hi": "इ-न्फ्रा-रे-ड कै-म-रा",
        "definition_hi": "ऊष्मा-संवेदी (थर्मल) कैमरा जिसकी मदद से भूकम्प के मलबे में दबे जीवित लोगों का पता लगाया जाता है।",
        "definition_en": "Thermal imaging camera used to detect living people trapped beneath earthquake rubble."
      }
    ],
    "quick_check": {
      "q_hi": "मलबे के नीचे दबे हुए लोगों का पता लगाने के लिए किस यंत्र की मदद ली जाती है?",
      "q_en": "Which instrument is used to locate people trapped under collapsed earthquake debris?",
      "answer_hi": "**इन्फ्रारेड कैमरा (Infrared Camera)**।",
      "answer_en": "**Infrared Camera**."
    }
  },
  {
    "id": "sst13-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT *भूगोल खण्ड-ख (आपदा प्रबंधन)* के सभी 6 पाठों के वस्तुनिष्ठ एवं लघु उत्तरीय अभ्यास प्रश्नोत्तर यहाँ संकलित हैं। (याद रखें: BSEB में आपदा प्रबंधन से केवल MCQ और 2-अंकीय लघु उत्तरीय पूछे जाते हैं!)",
    "analogy_en": "Complete SCERT Disaster Management Chapters 1–6 textbook exercise answers. (Remember: BSEB asks MCQs and 2-mark short answers from Disaster Management!)",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT आपदा प्रबंधन पाठ 1–6 अभ्यास: संपूर्ण वस्तुनिष्ठ कुंजी",
      "title_en": "SCERT Disaster Management Ch 1–6: Complete Objective Answer Key",
      "headers_hi": [
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर",
        "संबंधित पाठ"
      ],
      "headers_en": [
        "Textbook Question",
        "Exact Answer",
        "Chapter Link"
      ],
      "rows": [
        {
          "cells_hi": [
            "इनमें कौन प्राकृतिक आपदा नहीं है?",
            "आतंकवाद (या सांप्रदायिक दंगा)",
            "पाठ 1: प्राकृतिक आपदा"
          ],
          "cells_en": [
            "Which is NOT a natural disaster?",
            "Terrorism (or Communal Riots)",
            "Ch 1: Introduction"
          ]
        },
        {
          "cells_hi": [
            "नदियों में बाढ़ आने का प्रमुख कारण क्या है?",
            "जल की अधिकता व नदी की तली में अवसाद (गाद) का जमाव",
            "पाठ 2: बाढ़ व सुखाड़"
          ],
          "cells_en": [
            "Major causes of river floods:",
            "Excess water & heavy silt deposition on riverbed",
            "Ch 2: Flood & Drought"
          ]
        },
        {
          "cells_hi": [
            "बिहार का कौन-सा क्षेत्र बाढ़ग्रस्त क्षेत्र है?",
            "उत्तरी बिहार",
            "पाठ 2: बाढ़ व सुखाड़"
          ],
          "cells_en": [
            "Which region of Bihar is flood-prone?",
            "North Bihar",
            "Ch 2: Flood & Drought"
          ]
        },
        {
          "cells_hi": [
            "महासागर की तली पर होने वाले कम्पन को किस नाम से जाना जाता है?",
            "सुनामी",
            "पाठ 3: भूकम्प व सुनामी"
          ],
          "cells_en": [
            "Tremors occurring on the ocean floor are known as:",
            "Tsunami",
            "Ch 3: Quake & Tsunami"
          ]
        },
        {
          "cells_hi": [
            "भूकम्प से पृथ्वी की सतह पर पहुँचने वाली सबसे पहली तरंग है:",
            "P-तरंग (प्राथमिक तरंग)",
            "पाठ 3: भूकम्प व सुनामी"
          ],
          "cells_en": [
            "First seismic wave to reach the Earth’s surface:",
            "P-wave (Primary wave)",
            "Ch 3: Quake & Tsunami"
          ]
        },
        {
          "cells_hi": [
            "सामान्य संचार व्यवस्था के बाधित होने का मुख्य कारण है:",
            "केबल का टूट जाना",
            "पाठ 5: वैकल्पिक संचार"
          ],
          "cells_en": [
            "Main reason for breakdown of normal communication:",
            "Snapping of cables",
            "Ch 5: Alternative Comms"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT लघु उत्तरीय अभ्यास प्रश्नोत्तर (2 अंक — बोर्ड पैटर्न)\n1. **प्रश्न: आपदा से आप क्या समझते हैं? इसके दो प्रकार लिखें।**\n   - **उत्तर:** अचानक घटित होने वाली वह विनाशकारी घटना जिससे बड़े पैमाने पर जान-माल की क्षति हो और सामान्य जनजीवन अस्त-व्यस्त हो जाए, आपदा कहलाती है। इसके दो प्रकार हैं: (1) **प्राकृतिक आपदा** (बाढ़, भूकम्प, सुनामी, सुखाड़) और (2) **मानवजनित आपदा** (आतंकवाद, दंगे, रेल दुर्घटना)।\n2. **प्रश्न: बाढ़ से होने वाली किन्हीं चार हानियों की चर्चा करें।**\n   - **उत्तर:** (1) खड़ी फसलें व अनाज नष्ट हो जाते हैं, (2) कच्चे-पक्के मकान, सड़कें व पुल टूट जाते हैं, (3) जन-धन व मवेशियों की भारी हानि होती है, (4) बाढ़ उतरने के बाद हैजा, डायरिया व मलेरिया जैसी महामारियाँ फैलती हैं।\n3. **प्रश्न: भूकम्प एवं सुनामी के बीच अंतर स्पष्ट करें।**\n   - **उत्तर:** जब पृथ्वी के स्थल भाग के नीचे विवर्तनिक हलचल से धरती काँपती है तो उसे **भूकम्प** कहते हैं; जबकि जब यही भूकम्प **महासागर की तली** में आता है और विशाल समुद्री लहरें तट से टकराती हैं तो उसे **सुनामी** कहते हैं।\n4. **प्रश्न: आग लगने की स्थिति में क्या प्रबंधन करना चाहिए?**\n   - **उत्तर:** (1) सर्वप्रथम आग में फंसे लोगों को सुरक्षित बाहर निकालना, (2) जले स्थान पर ठंडा पानी डालकर तत्काल अस्पताल पहुँचाना, (3) अग्निशामक यंत्र/बालू से आग बुझाना और बिजली का मुख्य स्विच बंद करना।",
    "concept_md_en": "### SCERT Short Answer Solutions (2 Marks — BSEB Pattern)\n1. **Disaster & Types:** Sudden destructive event causing heavy loss of life/property; 2 types — Natural (flood, quake, tsunami) and Man-made (riots, terrorism, accidents).\n2. **Four Flood Losses:** Crop destruction, damage to homes/roads/bridges, loss of life/livestock, and post-flood waterborne diseases.\n3. **Earthquake vs Tsunami:** Earthquake is ground shaking on land due to tectonic movement; Tsunami consists of giant ocean waves caused by undersea earthquakes on the seabed.\n4. **Fire Emergency Steps:** Evacuate trapped persons, cool burns with clean water and rush to hospital, cut main electricity, and use sand/fire extinguishers.",
    "exam_tip_hi": "याद रखें: BSEB सामाजिक विज्ञान में आपदा प्रबंधन से **4 में से 2 लघु उत्तरीय (2 × 2 = 4 अंक)** अनिवार्य रूप से करने होते हैं — हर उत्तर को 3 से 4 स्पष्ट बिंदुओं में लिखें!",
    "exam_tip_en": "In BSEB theory papers, you answer **2 out of 4 short questions (2 x 2 = 4 marks)** from Disaster Management — keep every answer to 3–4 sharp bullet points!",
    "glossary_terms": [
      {
        "term_hi": "सिस्मोग्राफ व रिक्टर स्केल",
        "term_en": "Seismograph & Richter Scale",
        "pronunciation_hi": "सि-स्मो-ग्रा-फ व रि-क्ट-र स्के-ल",
        "definition_hi": "भूकम्पीय तरंगों को अंकित करने वाला यंत्र (सिस्मोग्राफ) और भूकम्प की तीव्रता मापने का पैमाना (रिक्टर स्केल)।",
        "definition_en": "Instrument recording seismic waves (Seismograph) and scale measuring earthquake magnitude (Richter Scale)."
      },
      {
        "term_hi": "अवसाद (गाद / सिल्ट)",
        "term_en": "Silt / Sediment",
        "pronunciation_hi": "अ-व-सा-द या गा-द",
        "definition_hi": "हिमालयी नदियों (जैसे कोसी) द्वारा पहाड़ों से बहाकर लाई गई मिट्टी-बालू, जो नदी की तली को उथला कर बाढ़ बढ़ाती है।",
        "definition_en": "Sand and mud carried down by Himalayan rivers like Kosi, raising riverbeds and worsening floods."
      }
    ],
    "quick_check": {
      "q_hi": "भूकम्प की तीव्रता किस पैमाने पर मापी जाती है और कौन-सी तरंग सबसे पहले सतह पर पहुँचती है?",
      "q_en": "Which scale measures earthquake magnitude, and which wave reaches the surface first?",
      "answer_hi": "तीव्रता पैमाना: **रिक्टर स्केल** · सबसे पहली तरंग: **P-तरंग (प्राथमिक तरंग)**।",
      "answer_en": "Magnitude scale: **Richter Scale** · First wave: **P-wave (Primary wave)**."
    }
  },
  {
    "id": "sst13-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. BSEB Previous Year Questions (2018–2025 Master Bank)",
    "analogy_hi": "आपदा प्रबंधन पूरे सामाजिक विज्ञान का सबसे अधिक स्कोरिंग भाग है — नीचे दिए गए 2018–2025 के PYQ को 10 मिनट में दोहराकर आप पूरे 6 में से 6 अंक सुरक्षित कर सकते हैं!",
    "analogy_en": "Disaster Management is the highest-return section of BSEB Social Science — revising these 2018–2025 PYQs guarantees a clean 6 out of 6!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष (2018–2025) आपदा प्रबंधन PYQ मास्टर बैंक",
      "title_en": "BSEB PYQ Bank (2018–2025) — Disaster Management",
      "headers_hi": [
        "वर्ष",
        "बोर्ड प्रश्न (PYQ)",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 2018, 2021, 2024",
            "26 दिसम्बर 2004 को विश्व के किस हिस्से में भयंकर सुनामी आया था?",
            "बंगाल की खाड़ी / हिन्द महासागर"
          ],
          "cells_en": [
            "BSEB 2018, 2021, 2024",
            "Which ocean experienced the devastating tsunami on 26 Dec 2004?",
            "Bay of Bengal / Indian Ocean"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2022, 2025",
            "मलबे के नीचे दबे लोगों को पता लगाने के लिए किस यंत्र की मदद ली जाती है?",
            "इन्फ्रारेड कैमरा"
          ],
          "cells_en": [
            "BSEB 2019, 2022, 2025",
            "Which device detects people trapped under rubble?",
            "Infrared Camera"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2023, 2025",
            "भूकम्प संभावित क्षेत्रों में भवनों की आकृति कैसी होनी चाहिए?",
            "आयताकार (Rectangular)"
          ],
          "cells_en": [
            "BSEB 2020, 2023, 2025",
            "What shape should buildings have in earthquake-prone zones?",
            "Rectangular"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2019, 2021, 2024",
            "सुनामी किस स्थान पर आता है?",
            "समुद्र (महासागर की तली में भूकम्प से)"
          ],
          "cells_en": [
            "BSEB 2019, 2021, 2024",
            "Where does a tsunami originate/occur?",
            "Sea / Ocean"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2020, 2022, 2024",
            "बिहार में भयंकर भूकम्प कब आया था?",
            "1934 ई."
          ],
          "cells_en": [
            "BSEB 2020, 2022, 2024",
            "When did the devastating historic earthquake strike Bihar?",
            "1934"
          ]
        },
        {
          "cells_hi": [
            "BSEB 2018, 2023, 2025",
            "सुदूर संवेदी उपग्रह (Remote Sensing Satellite) का प्रयोग किसलिए होता है?",
            "संसाधनों की खोज व आपदा मानचित्रण हेतु"
          ],
          "cells_en": [
            "BSEB 2018, 2023, 2025",
            "What are Remote Sensing Satellites used for?",
            "Exploring resources & disaster mapping"
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB PYQ लघु उत्तरीय मॉडल उत्तर (2019–2025 — 2 अंक)\n1. **आपदा काल में वैकल्पिक संचार साधनों के नाम लिखें। (BSEB 2020, 2023, 2025)**\n   - **उत्तर:** जब बाढ़ या भूकम्प में मोबाइल व टेलीफोन केबल ध्वस्त हो जाते हैं, तो **(1) हैम (HAM) रेडियो**, **(2) वॉकी-टॉकी** तथा **(3) उपग्रह संचार (सैटेलाइट फोन)** वैकल्पिक संचार के सबसे प्रभावी साधन होते हैं।\n2. **सुखाड़ से बचाव के दो मुख्य उपाय लिखें। (BSEB 2019, 2022, 2024)**\n   - **उत्तर:** (1) छत व तालाबों में **वर्षा जल संचयन (Rainwater Harvesting)** और बिहार के पारंपरिक आहर-पइन का पुनर्जीवन। (2) **ड्रिप व स्प्रिंकलर सिंचाई** तथा कम पानी में उगने वाली सूखा-रोधी फसलों की खेती।\n3. **सुनामी से बचाव के दो उपाय लिखें। (BSEB 2021, 2024)**\n   - **उत्तर:** (1) समुद्र तट पर **मैंग्रोव वनस्पति** अधिक लगाना और कंक्रीट तटबंध बनाना। (2) तटीय क्षेत्रों में सुनामी पूर्व-चेतावनी प्रणाली स्थापित कर मछुआरों व नागरिकों को सुरक्षित ऊँचे स्थान पर पहुँचाना।",
    "concept_md_en": "### BSEB PYQ Short Model Answers (2019–2025 — 2 Marks)\n1. **Alternative Disaster Comms:** HAM/Amateur Radio, Walkie-Talkies, and Satellite Phones operate even when cables and mobile towers collapse.\n2. **Two Drought Remedies:** Rainwater harvesting (plus Ahar-Pyne revival) and drip/sprinkler irrigation with drought-resistant crops.\n3. **Two Tsunami Safeguards:** Planting coastal mangrove belts/sea walls and deploying early tsunami warning systems to evacuate coasts.",
    "exam_tip_hi": "OMR में \"बंगाल की खाड़ी में 26 दिसम्बर 2004 की सुनामी\" और \"1934 का बिहार भूकम्प\" — ये दो तिथियाँ लगभग हर साल रिपीट होती हैं!",
    "exam_tip_en": "Lock these two dates for instant marks: **1934 = Great Bihar Earthquake**; **26 December 2004 = Bay of Bengal / Indian Ocean Tsunami**!",
    "glossary_terms": [
      {
        "term_hi": "सुदूर संवेदी उपग्रह",
        "term_en": "Remote Sensing Satellite",
        "pronunciation_hi": "सु-दू-र सं-वे-दी उ-प-ग्र-ह",
        "definition_hi": "अंतरिक्ष से पृथ्वी के संसाधनों, वनों, बाढ़ और चक्रवात के चित्र लेने वाला वैज्ञानिक उपग्रह।",
        "definition_en": "Space satellite capturing Earth imagery for resource discovery and disaster monitoring."
      },
      {
        "term_hi": "मैंग्रोव वन",
        "term_en": "Mangrove Forest",
        "pronunciation_hi": "मैं-ग्रो-व व-न",
        "definition_hi": "समुद्र तट के खारे जल में उगने वाले घने जड़ वाले वृक्ष जो सुनामी व चक्रवात की लहरों की गति कम करते हैं।",
        "definition_en": "Dense coastal salt-tolerant forests whose interlocking roots absorb tsunami and cyclone wave energy."
      }
    ],
    "quick_check": {
      "q_hi": "समुद्र तट पर सुनामी की लहरों को कमजोर करने के लिए कौन-सी वनस्पति लगाना सबसे प्रभावी है?",
      "q_en": "Which coastal vegetation is most effective at dampening tsunami wave energy?",
      "answer_hi": "**मैंग्रोव वनस्पति (Mangrove Forests)**।",
      "answer_en": "**Mangrove Forests**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कोसी नदी",
      "fact_hi": "\"बिहार का शोक\" — उत्तरी बिहार बाढ़ग्रस्त क्षेत्र (अगस्त 2008 कुसहा तटबंध टूटा)।",
      "fact_en": "Kosi = \"Sorrow of Bihar\" — North Bihar flood zone (Aug 2008 Kusaha breach)."
    },
    {
      "tag": "1934 / ज़ोन V",
      "fact_hi": "बिहार में विनाशकारी भूकम्प: 1934 · उत्तरी बिहार सीमावर्ती जिले सर्वाधिक संवेदनशील ज़ोन V में।",
      "fact_en": "Great Bihar Earthquake: 1934 · North Bihar border districts lie in Seismic Zone V."
    },
    {
      "tag": "26 दिस. 2004",
      "fact_hi": "बंगाल की खाड़ी / हिन्द महासागर में भयंकर सुनामी (सुनामी = जापानी शब्द, महासागर तली में भूकम्प)।",
      "fact_en": "Indian Ocean Tsunami: 26 Dec 2004 (Japanese word; triggered by undersea quake)."
    },
    {
      "tag": "भवन आकृति",
      "fact_hi": "भूकम्प संभावित क्षेत्रों में भवनों की सबसे सुरक्षित आकृति = आयताकार (Rectangular)।",
      "fact_en": "Safest building plan in seismic zones = Rectangular."
    },
    {
      "tag": "इन्फ्रारेड कैमरा",
      "fact_hi": "भूकम्प के मलबे के नीचे दबे जीवित लोगों का पता लगाने का प्रमुख वैज्ञानिक यंत्र।",
      "fact_en": "Infrared Camera locates living survivors trapped under earthquake debris."
    },
    {
      "tag": "वैकल्पिक संचार",
      "fact_hi": "केबल टूटने पर आपदा काल के सहारे: हैम (HAM) रेडियो, वॉकी-टॉकी और उपग्रह संचार (सैटेलाइट फोन)।",
      "fact_en": "When cables snap: HAM Radio, Walkie-Talkie & Satellite Phones maintain rescue links."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "महामारी या आतंकवाद को प्राकृतिक आपदा मान लेना।",
      "mistake_en": "Classifying terrorism or communal riots as natural disasters.",
      "fix_hi": "SCERT पाठ्यपुस्तक अनुसार **आतंकवाद, सांप्रदायिक दंगा और महामारी मानवजनित आपदाएँ** हैं; बाढ़, सुखाड़, भूकम्प व सुनामी प्राकृतिक आपदाएँ हैं।",
      "fix_en": "Per SCERT textbook: **Terrorism, communal riots, and epidemics are man-made**, while floods, droughts, quakes, and tsunamis are natural."
    },
    {
      "mistake_hi": "भूकम्प केंद्र (Focus) और अधिकेंद्र (Epicenter) की परिभाषा उलट देना।",
      "mistake_en": "Confusing underground Focus with surface Epicenter.",
      "fix_hi": "याद रखें: **केंद्र (Focus) = पृथ्वी के भीतर** जहाँ भूकम्प पैदा होता है; **अधिकेंद्र (Epicenter) = पृथ्वी की सतह पर** ठीक उसके ऊपर!",
      "fix_en": "**Focus = underground origin**; **Epicenter = point directly above on the Earth’s surface**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बिहार में बाढ़ (कोसी) व सुखाड़ प्रबंधन",
      "topic_en": "Floods (Kosi) & Drought Mitigation in Bihar",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भूकम्प (अधिकेंद्र, आयताकार भवन) व सुनामी (2004)",
      "topic_en": "Earthquake Safety & 2004 Tsunami",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आकस्मिक प्रबंधन (इन्फ्रारेड कैमरा) व वैकल्पिक संचार (HAM/सैटेलाइट)",
      "topic_en": "Emergency Rescue & Alternative Comms",
      "years": [
        "2020",
        "2023",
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
  'bseb-10-sst-ch13',
  2,
  'छात्र प्राकृतिक व मानवजनित आपदाओं का वर्गीकरण कर सकेंगे, बिहार के बाढ़-सुखाड़ व भूकम्प ज़ोन V के जोखिम समझेंगे तथा भूकम्प-आग-बाढ़ में जीवन रक्षक कदम व वैकल्पिक संचार साधनों (HAM/सैटेलाइट) का प्रयोग बता सकेंगे।',
  'Students will distinguish natural vs man-made disasters, map Bihar’s flood/drought/Zone V seismic risks, and apply life-saving protocols and alternative disaster communication.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्राकृतिक बनाम मानवजनित आपदा, बिहार मानचित्र पर उत्तर बाढ़ व दक्षिण सुखाड़",
    "phase_en": "Natural vs Man-Made Disasters & North Flood / South Drought Map of Bihar",
    "teacher_action_hi": "ब्लैकबोर्ड पर बिहार का सरल रेखाचित्र बनाकर गंगा के उत्तर में \"बाढ़ क्षेत्र (कोसी, गंडक)\" और दक्षिण में \"सुखाड़ क्षेत्र (गया, नवादा)\" चिह्नित करें। प्राकृतिक व मानवजनित आपदा की 2-स्तंभ तालिका बनवाएँ।",
    "teacher_action_en": "Sketch a simple Bihar outline showing North Bihar (Kosi floods) and South Bihar (droughts). Build a 2-column Natural vs Man-Made table.",
    "student_check_hi": "छात्रों से पूछें: \"कोसी को बिहार का शोक क्यों कहते हैं?\" और \"आतंकवाद किस प्रकार की आपदा है?\"",
    "student_check_en": "Check: Why is Kosi called Sorrow of Bihar? Classify Terrorism."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "भूकम्प-सुनामी सुरक्षा (ड्रॉप-कवर-होल्ड मॉक ड्रिल) एवं वैकल्पिक संचार (HAM/सैटेलाइट)",
    "phase_en": "Earthquake-Tsunami Safety (Drop-Cover-Hold Drill) & Alternative Comms",
    "teacher_action_hi": "भूकम्प केंद्र व अधिकेंद्र का चित्र समझाकर कक्षा में 2 मिनट का सुरक्षित **\"झुको, ढको और पकड़ो (Drop-Cover-Hold)\"** अभ्यास कराएँ। इन्फ्रारेड कैमरा, आग प्राथमिक उपचार और HAM रेडियो/उपग्रह संचार समझाकर 2-अंकीय PYQ अभ्यास कराएँ।",
    "teacher_action_en": "Illustrate Focus vs Epicenter, conduct a 2-minute Drop-Cover-Hold safety drill, teach Infrared Camera/burn first aid/HAM Radio/Satellite comms, and drill 2M PYQs.",
    "student_check_hi": "प्रत्येक छात्र वैकल्पिक संचार के 3 साधन और 26 दिसम्बर 2004 की घटना बताए।",
    "student_check_en": "Each student names 3 alternative communication devices and recalls 26 December 2004."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड कुंजी: बिहार आपदा प्रबंधन (6/6 अंक)",
    "heading_en": "Blackboard Box: Bihar Disaster Management (6/6 Marks)",
    "points_hi": [
      "उत्तरी बिहार = बाढ़ (कोसी = बिहार का शोक, 2008 कुसहा) | दक्षिणी बिहार = सुखाड़",
      "बिहार भूकम्प = 1934 | उत्तरी सीमावर्ती जिले = ज़ोन V | सुरक्षित भवन = आयताकार",
      "सुनामी = महासागर तली में भूकम्प (26 दिसम्बर 2004, बंगाल की खाड़ी) | सुरक्षा = मैंग्रोव वन",
      "मलबा खोज = इन्फ्रारेड कैमरा | संचार बाधा = केबल टूटना | वैकल्पिक = HAM रेडियो, वॉकी-टॉकी, सैटेलाइट"
    ],
    "points_en": [
      "North Bihar = Flood (Kosi, 2008 Kusaha) | South Bihar = Drought",
      "Bihar Quake = 1934 | North border = Zone V | Safe building = Rectangular",
      "Tsunami = Undersea quake (26 Dec 2004, Bay of Bengal) | Shield = Mangroves",
      "Debris = Infrared Camera | Outage = Cable snap | Backup = HAM, Walkie-Talkie, Satellite"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "2-मिनट भूकम्प सुरक्षा मॉक ड्रिल: \"झुको, ढको, पकड़ो\"",
    "title_en": "2-Minute Earthquake Mock Drill: \"Drop, Cover, Hold On\"",
    "materials_hi": "केवल कक्षा की डेस्क और एक सीटी (या शिक्षक की ताली)",
    "materials_en": "Classroom desks and a clap signal from teacher",
    "steps_hi": "शिक्षक के ताली बजाते ही छात्र बिना भागे-दौड़े मजबूत डेस्क के नीचे सिर ढँककर 15 सेकंड तक \"ड्रॉप-कवर-होल्ड\" करें, फिर झटका रुकने का संकेत मिलने पर शांत पंक्ति में खुले मैदान की ओर निकलने का अभ्यास करें।",
    "steps_en": "On the teacher’s clap signal, students calmly Drop under sturdy desks, Cover their heads for 15 seconds, and then evacuate orderly to open ground without panic."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्राकृतिक व मानवजनित आपदा के 4-4 उदाहरण तथा बाढ़ के समय करने योग्य 3 सुरक्षा उपाय कॉपी में लिखें।",
    "task_en": "List 4 examples each of natural and man-made disasters plus 3 flood safety actions."
  },
  {
    "level": "BOARD",
    "task_hi": "वैकल्पिक संचार के 3 साधन (2 अंक) और भूकम्प व सुनामी में अंतर (2 अंक) के मॉडल उत्तर लिखें।",
    "task_en": "Write BSEB 2M answers on 3 Alternative Communication Systems and Earthquake vs Tsunami."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपने परिवार के लिए एक \"आपातकालीन आपदा किट\" (टॉर्च, सूखा भोजन, ओआरएस, जरूरी कागजात आदि) की 7 वस्तुओं की सूची तैयार करें।",
    "task_en": "Prepare a 7-item Family Emergency Disaster Kit checklist suited for rural/urban Bihar."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि भूकम्प के झटके के दौरान सीढ़ियों से भागना या लिफ्ट का उपयोग करना सुरक्षित है।",
    "misconception_en": "Students think running down stairs or using elevators during shaking is safe.",
    "correction_hi": "स्पष्ट सिखाएँ कि झटके के दौरान **लिफ्ट का उपयोग कभी न करें**; कमरे के भीतर मजबूत मेज के नीचे सिर ढँककर रहें और झटका थमने पर खुले मैदान में आएँ।",
    "correction_en": "Emphasize: **Never use lifts** during shaking; Drop-Cover-Hold inside, then evacuate calmly to an open field once shaking stops."
  },
  {
    "misconception_hi": "छात्र सुनामी को चक्रवाती तूफान (हवा से उत्पन्न) समझ लेते हैं।",
    "misconception_en": "Students confuse tsunami with wind-driven cyclones.",
    "correction_hi": "अंतर स्पष्ट करें: चक्रवात वायुदाब व तेज हवा से बनता है, जबकि **सुनामी महासागर की तली में आए भूकम्प/ज्वालामुखी** से उठती है।",
    "correction_en": "Clarify: Cyclones are atmospheric wind storms; **Tsunamis are generated by undersea earthquakes on the seabed**."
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
    '10000015-0013-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch13', 'भूकम्प व सुनामी मास्टर तथ्य', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'भूकम्प केंद्र, अधिकेंद्र, 1934 बिहार भूकम्प, सुरक्षित भवन आकृति और 2004 सुनामी के तथ्य क्या हैं?',
    'Recall Focus, Epicenter, 1934 Bihar Quake, safe building shape, and 2004 Tsunami.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अधिकेंद्र · बिहार भूकम्प वर्ष · सुरक्षित भवन आकृति · हिन्द महासागर सुनामी तिथि — चारों बताएँ।",
  "front_en": "Define Epicenter · Bihar quake year · Safe building shape · Indian Ocean Tsunami date?",
  "back_hi": "अधिकेंद्र = सतह पर भूकम्प केंद्र के ठीक ऊपर बिंदु · बिहार भूकम्प: 1934 · सुरक्षित भवन: आयताकार · सुनामी: 26 दिसम्बर 2004 (बंगाल की खाड़ी)।",
  "back_en": "Epicenter = Surface point above focus · Bihar quake: 1934 · Safe plan: Rectangular · Tsunami: 26 Dec 2004.",
  "pronunciation_hi": "अ-धि-कें-द्र · आ-य-ता-का-र · सु-ना-मी",
  "mnemonic_hi": "याद रखें: 34 में बिहार हिला (भूकम्प), 04 में सागर उछला (26 दिस. 2004 सुनामी)!",
  "mnemonic_en": "1934 Bihar Quake -> 26 Dec 2004 Tsunami -> Rectangular house saves!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch13', 'वैकल्पिक संचार व आकस्मिक प्रबंधन', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'मलबे में खोज, आग प्राथमिक उपचार और आपदा काल के 3 वैकल्पिक संचार साधन कौन-से हैं?',
    'Recall debris search tool, burn first aid, and 3 alternative disaster communication systems.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मलबा खोज यंत्र · आग से जलने पर प्रथम कार्य · आपदा के 3 वैकल्पिक संचार साधन?",
  "front_en": "Debris detection tool · First aid for burns · 3 alternative communication tools?",
  "back_hi": "मलबा खोज: इन्फ्रारेड कैमरा · आग जलन: ठंडा पानी डालना · वैकल्पिक संचार: हैम (HAM) रेडियो, वॉकी-टॉकी और उपग्रह संचार (सैटेलाइट फोन)।",
  "back_en": "Debris: Infrared Camera · Burns: Pour cold water · Backup Comms: HAM Radio, Walkie-Talkie & Satellite Phone.",
  "pronunciation_hi": "इ-न्फ्रा-रे-ड कै-म-रा · है-म रे-डि-यो · उ-प-ग्र-ह सं-चा-र",
  "mnemonic_hi": "तीन रक्षक संचार: \"है-वॉ-सै\" (हैम रेडियो, वॉकी-टॉकी, सैटेलाइट)!",
  "mnemonic_en": "Three lifesavers: HAM Radio, Walkie-Talkie, Satellite!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch13', 'आपदा व सुरक्षा उपाय मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A की आपदा/आवश्यकता को स्तंभ B के सही तथ्य या उपाय से मिलाएँ:',
    'Match each disaster or need in Column A with its exact fact or remedy in Column B:',
    NULL, NULL,
    'कोसी -> बिहार का शोक, सुनामी -> महासागर की तली, मलबा खोज -> इन्फ्रारेड कैमरा, भूकम्प भवन -> आयताकार।', 'Kosi -> Sorrow of Bihar, Tsunami -> Ocean floor, Debris -> Infrared Camera, Safe house -> Rectangular.',
    'कोसी नदी -> बिहार का शोक, सुनामी -> महासागर तली में भूकम्प, मलबे में दबे लोग -> इन्फ्रारेड कैमरा, भूकम्परोधी भवन -> आयताकार आकृति।', 'Kosi -> Sorrow of Bihar; Tsunami -> Undersea quake; Debris -> Infrared Camera; Safe building -> Rectangular.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each disaster hazard to its exact fact or rescue tool",
  "pairs": [
    {
      "id": "sst13-m1",
      "left_hi": "कोसी नदी (उत्तरी बिहार)",
      "left_en": "Kosi River (North Bihar)",
      "right_hi": "बिहार का शोक (बाढ़)",
      "right_en": "Sorrow of Bihar (Floods)"
    },
    {
      "id": "sst13-m2",
      "left_hi": "सुनामी (26 दिसम्बर 2004)",
      "left_en": "Tsunami (26 Dec 2004)",
      "right_hi": "महासागर की तली में भूकम्प",
      "right_en": "Undersea earthquake on seabed"
    },
    {
      "id": "sst13-m3",
      "left_hi": "मलबे के नीचे दबे लोग",
      "left_en": "People trapped under debris",
      "right_hi": "इन्फ्रारेड कैमरा",
      "right_en": "Infrared Camera"
    },
    {
      "id": "sst13-m4",
      "left_hi": "भूकम्परोधी भवन नक्शा",
      "left_en": "Earthquake-safe building plan",
      "right_hi": "आयताकार आकृति",
      "right_en": "Rectangular shape"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch13', 'सुनामी उत्पत्ति वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सुनामी की उत्पत्ति का सटीक कारण वाक्य सजाएँ:',
    'Assemble the accurate sentence explaining how a tsunami is caused:',
    NULL, NULL,
    '"महासागर की तली में" से आरम्भ करें।', 'Start with "महासागर की तली में".',
    'महासागर की तली में भूकम्प आने से विनाशकारी सुनामी उत्पन्न होती है।', 'An earthquake on the ocean floor generates a destructive tsunami.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सुनामी की उत्पत्ति पर सटीक वाक्य बनाएँ",
  "prompt_en": "Build the exact sentence on how tsunamis form",
  "grammar_formula": "स्थान (महासागर की तली में) + कारण (भूकम्प आने से) + परिणाम (सुनामी)",
  "tokens": [
    "महासागर की तली में",
    "भूकम्प आने से",
    "विनाशकारी",
    "सुनामी",
    "उत्पन्न होती है"
  ],
  "distractors": [
    "पर्वत शिखर पर",
    "सुखाड़"
  ],
  "correct_sentence": "महासागर की तली में भूकम्प आने से विनाशकारी सुनामी उत्पन्न होती है",
  "pronunciation_hi": "म-हा-सा-ग-र की त-ली में भू-क-म्प आ-ने से वि-ना-श-का-री सु-ना-मी"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch13', 'भूकम्परोधी भवन वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'भूकम्प संभावित क्षेत्रों में सुरक्षित भवन निर्माण पर बोर्ड तथ्य वाक्य बनाएँ:',
    'Assemble the exact statement on safe building shape in seismic zones:',
    NULL, NULL,
    'भूकम्प संभावित क्षेत्रों में भवनों की आकृति आयताकार होनी चाहिए।', 'Buildings in earthquake-prone areas should have a rectangular shape.',
    'भूकम्प संभावित क्षेत्रों में भवनों की आकृति आयताकार होनी चाहिए।', 'In earthquake-prone zones, buildings should be rectangular in shape.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भूकम्परोधी भवन की आकृति पर मानक वाक्य सजाएँ",
  "prompt_en": "Construct the textbook fact on safe building layout",
  "grammar_formula": "क्षेत्र + भवनों की आकृति + आयताकार + होनी चाहिए",
  "tokens": [
    "भूकम्प संभावित",
    "क्षेत्रों में",
    "भवनों की आकृति",
    "आयताकार",
    "होनी चाहिए"
  ],
  "distractors": [
    "अंडाकार",
    "त्रिभुजाकार"
  ],
  "correct_sentence": "भूकम्प संभावित क्षेत्रों में भवनों की आकृति आयताकार होनी चाहिए",
  "pronunciation_hi": "भू-क-म्प सं-भा-वि-त क्षे-त्रों में भ-व-नों की आ-कृ-ति आ-य-ता-का-र हो-नी चा-हि-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch13', 'आपदा संचार व बचाव प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'उत्तरी बिहार के मधुबनी (ज़ोन V) में तेज भूकम्प के बाद बिजली और सभी मोबाइल नेटवर्क ध्वस्त हो गए हैं तथा एक मकान का हिस्सा गिर गया है। राहत दल के लिए सबसे प्रभावी तकनीकी संयोजन क्या होगा?',
    'After a strong earthquake in Madhubani (Zone V, North Bihar), power and mobile networks collapse and a house falls. What is the best technical rescue & communication combo?',
    NULL, NULL,
    'मलबे में दबे जीवित लोगों को खोजने का यंत्र + टावर-रहित आपदा संचार साधन चुनें।', 'Combine the thermal debris-search camera with tower-independent emergency communication.',
    'इन्फ्रारेड कैमरा मलबे में दबे जीवित लोगों का पता लगाता है, जबकि हैम (HAM) रेडियो व सैटेलाइट फोन मोबाइल टावर टूटने पर भी राहत केंद्र से संपर्क बनाए रखते हैं।', 'Infrared cameras locate survivors beneath rubble while HAM radio and satellite phones maintain rescue links despite collapsed towers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "बिहार आपदा प्रबंधन प्रयोगशाला: ज़ोन V भूकम्प बचाव व संचार",
  "scene_title_en": "Bihar Disaster Lab: Zone V Quake Rescue & Comms",
  "prompt_hi": "बिजली व मोबाइल टावर ध्वस्त होने की स्थिति में सर्वोत्तम बचाव एवं संचार रणनीति चुनें:",
  "prompt_en": "Choose the optimal rescue and communication combo when power and mobile towers are down:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "मोबाइल नेटवर्क वापस आने का 3 दिन इंतजार करना और बिना जांच भारी मशीन चला देना",
      "label_en": "Wait 3 days for mobile towers to return and run heavy bulldozers blindly"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "मलबे में दबे लोगों की खोज हेतु इन्फ्रारेड कैमरा एवं राहत समन्वय हेतु हैम (HAM) रेडियो व सैटेलाइट फोन का उपयोग करना",
      "label_en": "Deploy Infrared Cameras to locate trapped survivors and HAM Radio / Satellite Phones for rescue coordination"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्षतिग्रस्त बहुमंजिला भवन की लिफ्ट में खड़े होकर आवाज लगाना",
      "label_en": "Stand inside a damaged building elevator and shout for help"
    },
    {
      "id": "c4",
      "icon": "PenTool",
      "label_hi": "केवल अखबार छपने का इंतजार करना ताकि अगले दिन खबर पहुँच सके",
      "label_en": "Wait for next morning’s newspaper to alert rescue teams"
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch13', 'बिहार का शोक MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'निम्नलिखित में से किस नदी को "बिहार का शोक (Sorrow of Bihar)" कहा जाता है?',
    'Which of the following rivers is called the "Sorrow of Bihar"?',
    $json$[{"key":"A","text_hi":"गंगा","text_en":"Ganga"},{"key":"B","text_hi":"कोसी","text_en":"Kosi"},{"key":"C","text_hi":"सोन","text_en":"Son"},{"key":"D","text_hi":"पुनपुन","text_en":"Punpun"}]$json$::jsonb, 'B',
    'उत्तरी बिहार में बार-बार रास्ता बदलकर भीषण बाढ़ लाने वाली हिमालयी नदी।', 'Himalayan river famous for shifting its course and causing devastating North Bihar floods.',
    'कोसी नदी को अत्यधिक गाद व मार्ग परिवर्तन के कारण "बिहार का शोक" कहा जाता है।', 'The Kosi River is known as the "Sorrow of Bihar".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch13', 'मानवजनित आपदा MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'निम्नलिखित में से कौन "प्राकृतिक आपदा" नहीं है?',
    'Which of the following is NOT a "Natural Disaster"?',
    $json$[{"key":"A","text_hi":"सुनामी","text_en":"Tsunami"},{"key":"B","text_hi":"बाढ़","text_en":"Flood"},{"key":"C","text_hi":"भूकम्प","text_en":"Earthquake"},{"key":"D","text_hi":"आतंकवाद","text_en":"Terrorism"}]$json$::jsonb, 'D',
    'तीन विकल्प प्रकृति की हलचल से उत्पन्न हैं; एक मानवीय हिंसा से उत्पन्न है।', 'Three are natural hazards; one is human-induced violence.',
    'आतंकवाद एक मानवजनित आपदा है, जबकि सुनामी, बाढ़ और भूकम्प प्राकृतिक आपदाएँ हैं।', 'Terrorism is a man-made disaster, not a natural disaster.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch13', 'इन्फ्रारेड कैमरा MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'भूकम्प के समय मलबे के नीचे दबे हुए लोगों का पता लगाने के लिए किस यंत्र की मदद ली जाती है?',
    'Which instrument helps rescue teams locate people trapped under earthquake debris?',
    $json$[{"key":"A","text_hi":"इन्फ्रारेड कैमरा","text_en":"Infrared Camera"},{"key":"B","text_hi":"दूरबीन","text_en":"Binoculars"},{"key":"C","text_hi":"हेलीकॉप्टर","text_en":"Helicopter"},{"key":"D","text_hi":"सूक्ष्मदर्शी","text_en":"Microscope"}]$json$::jsonb, 'A',
    'यह ऊष्मा-संवेदी (थर्मल) कैमरा मलबे के नीचे जीवित शरीर की गर्मी पकड़ लेता है।', 'Thermal imaging device that detects human body heat beneath rubble.',
    'मलबे के नीचे दबे लोगों का पता लगाने के लिए इन्फ्रारेड कैमरा का उपयोग किया जाता है।', 'Infrared Cameras detect trapped survivors beneath collapsed structures.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch13', 'सुनामी 2004 तिथि MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '26 दिसम्बर 2004 को विश्व के किस हिस्से में भयंकर सुनामी आई थी?',
    'Which region of the world was struck by a devastating tsunami on 26 December 2004?',
    $json$[{"key":"A","text_hi":"पश्चिम एशिया","text_en":"West Asia"},{"key":"B","text_hi":"प्रशांत महासागर","text_en":"Pacific Ocean"},{"key":"C","text_hi":"बंगाल की खाड़ी (हिन्द महासागर)","text_en":"Bay of Bengal (Indian Ocean)"},{"key":"D","text_hi":"अटलांटिक महासागर","text_en":"Atlantic Ocean"}]$json$::jsonb, 'C',
    'इसने भारत के अंडमान-निकोबार व तमिलनाडु तट को बुरी तरह प्रभावित किया था।', 'Severely hit Andaman-Nicobar Islands and India’s southeastern coast.',
    '26 दिसम्बर 2004 को बंगाल की खाड़ी / हिन्द महासागर में भयंकर सुनामी आई थी।', 'The 26 December 2004 tsunami struck the Bay of Bengal / Indian Ocean.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch13', 'संचार बाधा कारण MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'आपदा के समय सामान्य संचार व्यवस्था के बाधित होने का मुख्य कारण क्या है?',
    'What is the primary cause of normal communication breakdown during a disaster?',
    $json$[{"key":"A","text_hi":"संचार टावरों की दूरी","text_en":"Distance between towers"},{"key":"B","text_hi":"टावरों की ऊँचाई में कमी","text_en":"Short tower height"},{"key":"C","text_hi":"ग्राहकों की संख्या बढ़ना","text_en":"More subscribers"},{"key":"D","text_hi":"केबल का टूट जाना","text_en":"Snapping of cables"}]$json$::jsonb, 'D',
    'SCERT पाठ 5 के अभ्यास का पहला ही वस्तुनिष्ठ प्रश्न याद करें।', 'Recall the very first textbook objective question of SCERT Disaster Management Ch 5.',
    'आपदा के समय केबल का टूट जाना सामान्य संचार व्यवस्था बाधित होने का मुख्य कारण है।', 'Snapping of communication cables is the main reason normal telecom fails.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch13', 'Exam Pool: बिहार भूकम्प 1934', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'बिहार में इतिहास का सबसे भयंकर विनाशकारी भूकम्प किस वर्ष आया था?',
    'In which year did the most devastating historic earthquake strike Bihar?',
    $json$[{"key":"A","text_hi":"1934","text_en":"1934"},{"key":"B","text_hi":"1904","text_en":"1904"},{"key":"C","text_hi":"2008","text_en":"2008"},{"key":"D","text_hi":"1997","text_en":"1997"}]$json$::jsonb, 'A',
    '15 जनवरी 1934 को मुंगेर व उत्तरी बिहार में भारी तबाही हुई थी (जबकि 2008 कोसी बाढ़ वर्ष है)।', 'Struck on 15 January 1934 causing severe devastation across North Bihar and Munger.',
    'बिहार में भयंकर विनाशकारी भूकम्प 1934 ई. में आया था।', 'The devastating historic Bihar earthquake occurred in 1934.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch13', 'Exam Pool: भूकम्प अधिकेंद्र', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'भूकम्प केंद्र के ठीक ऊर्ध्वाधर पृथ्वी की सतह पर स्थित केंद्र को क्या कहा जाता है?',
    'What is the point on the Earth’s surface vertically above the seismic focus called?',
    $json$[{"key":"A","text_hi":"भूकम्प केंद्र","text_en":"Seismic Focus"},{"key":"B","text_hi":"अधिकेंद्र (Epicenter)","text_en":"Epicenter"},{"key":"C","text_hi":"अनुकेंद्र","text_en":"Sub-center"},{"key":"D","text_hi":"रिक्टर बिंदु","text_en":"Richter Point"}]$json$::jsonb, 'B',
    'सतह पर स्थित वह बिंदु जहाँ भूकम्प के झटके सबसे पहले और सर्वाधिक तीव्र महसूस होते हैं।', 'Surface location experiencing the earliest and strongest tremor.',
    'भूकम्प केंद्र के ठीक ऊपर पृथ्वी की सतह के बिंदु को अधिकेंद्र (Epicenter) कहते हैं।', 'The surface point directly above the focus is the Epicenter.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch13', 'Exam Pool: बाढ़ में सुरक्षित स्थान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'बाढ़ के समय लोगों को निम्नलिखित में से किस स्थान पर जाना चाहिए?',
    'To which of the following places should people move during a flood?',
    $json$[{"key":"A","text_hi":"गाँव के निचले हिस्से में","text_en":"Low-lying part of the village"},{"key":"B","text_hi":"खेतों में","text_en":"Into open farm fields"},{"key":"C","text_hi":"ऊँची भूमि वाले स्थान पर","text_en":"To higher ground"},{"key":"D","text_hi":"जहाँ हैं उसी स्थान पर","text_en":"Stay in flooded rooms"}]$json$::jsonb, 'C',
    'जहाँ बाढ़ का पानी न पहुँच सके।', 'Elevated terrain safely above floodwaters.',
    'बाढ़ के समय सुरक्षित बचाव हेतु तत्काल ऊँची भूमि वाले स्थान पर जाना चाहिए।', 'During floods, people should move promptly to higher ground.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch13', 'लघु उत्तरीय: वैकल्पिक संचार साधन (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2025',
    'आपदा काल में वैकल्पिक संचार व्यवस्था से आप क्या समझते हैं? किन्हीं दो वैकल्पिक संचार साधनों के नाम लिखें।',
    'What is alternative disaster communication? Name any two alternative communication systems.',
    NULL, NULL,
    'केबल/टावर टूटने पर काम आने वाले साधन — हैम (HAM) रेडियो, वॉकी-टॉकी और उपग्रह संचार (सैटेलाइट फोन)।', 'Mention systems working when towers/cables fail — HAM Radio, Walkie-Talkie, Satellite Phone.',
    NULL, NULL,
    'भूकम्प, बाढ़ या चक्रवात के दौरान जब बिजली, केबल और मोबाइल टावर ध्वस्त हो जाते हैं, तब राहत व बचाव कार्यों हेतु प्रयुक्त विशेष संचार प्रणाली को **वैकल्पिक संचार व्यवस्था** कहते हैं।
1. **हैम (HAM / Amateur) रेडियो:** बैटरी या सौर ऊर्जा से संचालित रेडियो संचार जो बिना मोबाइल नेटवर्क के संदेश भेजता है।
2. **उपग्रह संचार (सैटेलाइट फोन):** अंतरिक्ष में स्थापित उपग्रहों (जैसे INSAT) के माध्यम से सीधे संपर्क करने वाला सबसे विश्वसनीय साधन (इसके अतिरिक्त वॉकी-टॉकी भी प्रमुख है)।', 'When earthquakes, floods, or cyclones destroy power lines, cables, and mobile towers, backup communication links used for rescue coordination are called **Alternative Communication Systems**.
1. **HAM / Amateur Radio:** Battery/solar-powered wireless radio functioning without commercial towers.
2. **Satellite Phone:** Communicates directly via space satellites (such as INSAT) — the most dependable disaster link.',
    $json$[{"cue_hi":"सामान्य नेटवर्क (केबल/टावर) ध्वस्त होने पर जीवन रक्षक संचार","cue_en":"Backup comms when cables/towers fail"},{"cue_hi":"उदाहरण: हैम (HAM) रेडियो, वॉकी-टॉकी, उपग्रह संचार (सैटेलाइट)","cue_en":"Examples: HAM Radio, Walkie-Talkie, Satellite Phone"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वैकल्पिक संचार व्यवस्था की स्पष्ट परिभाषा व आवश्यकता","criterion_en":"Clearly defines alternative communication and why it is needed"},{"step_no":2,"marks":1,"criterion_hi":"दो सटीक साधनों (हैम रेडियो / सैटेलाइट फोन / वॉकी-टॉकी) का उल्लेख","criterion_en":"Names two accurate backup devices with brief roles"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0013-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch13', 'दीर्घ उत्तरीय: बिहार में बाढ़ व भूकम्प प्रबंधन (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2024',
    'बिहार में बाढ़ और भूकम्प के प्रमुख कारण क्या हैं? इन दोनों प्राकृतिक आपदाओं के प्रभाव को कम करने के व्यावहारिक प्रबंधन उपाय बताएँ।',
    'Explain the major causes of floods and earthquakes in Bihar and suggest practical disaster management measures to minimize their impact.',
    NULL, NULL,
    'उत्तरी बिहार कोसी बाढ़ (2008) + ज़ोन V भूकम्प (1934) के कारण + दोनों के 3-3 ठोस सुरक्षा व प्रबंधन उपाय लिखें।', 'Cover North Bihar Kosi floods & Zone V earthquakes (1934) with concrete mitigation measures for both.',
    NULL, NULL,
    'बिहार भौगोलिक दृष्टि से बाढ़ और भूकम्प दोनों के प्रति अत्यंत संवेदनशील राज्य है:

**1. बिहार में बाढ़ के कारण व प्रबंधन:**
- **कारण:** नेपाल हिमालय से आने वाली **कोसी ("बिहार का शोक")**, गंडक व बागमती नदियों में अत्यधिक जल व गाद (अवसाद) का जमाव, नदियों का मार्ग बदलना तथा तटबंधों का टूटना (जैसे 2008 की कुसहा बाढ़)।
- **प्रबंधन उपाय:** (क) तटबंधों का सुदृढ़ीकरण व नदियों की गाद सफाई, (ख) बाढ़ पूर्व चेतावनी व ऊँचे शरण स्थलों का निर्माण, (ग) नाव, तैराकी प्रशिक्षण, शुद्ध पेयजल व NDRF/SDRF की मुस्तैदी।

**2. बिहार में भूकम्प के कारण व प्रबंधन:**
- **कारण:** उत्तरी बिहार हिमालयी विवर्तनिक प्लेट की सीमा के निकट स्थित है, जिससे सीतामढ़ी, मधुबनी, दरभंगा, सुपौल, सहरसा व किशनगंज जैसे जिले सर्वाधिक संवेदनशील **भूकम्प ज़ोन V** में आते हैं (1934 का विनाशकारी भूकम्प)।
- **प्रबंधन उपाय:** (क) **आयताकार (Rectangular)** नक्शे वाले भूकम्परोधी भवन बनाना, (ख) विद्यालयों में "झुको-ढको-पकड़ो" मॉक ड्रिल, (ग) मलबे में खोज हेतु **इन्फ्रारेड कैमरा** तथा आपदा संचार हेतु **हैम (HAM) रेडियो व सैटेलाइट फोन** की व्यवस्था।', 'Bihar is highly vulnerable to both riverine floods and Himalayan earthquakes:

**1. Floods in Bihar — Causes & Management:**
- **Causes:** Heavy monsoon discharge and siltation in Himalayan rivers like **Kosi ("Sorrow of Bihar")**, Gandak, and Bagmati, channel shifting, and embankment breaches (e.g., 2008 Kusaha).
- **Management:** Strengthening embankments and desiltation, early warning alerts, elevated flood shelters, rescue boats, clean water, and NDRF/SDRF deployment.

**2. Earthquakes in Bihar — Causes & Management:**
- **Causes:** Proximity of North Bihar to the active Himalayan tectonic boundary places border districts (Sitamarhi, Madhubani, Darbhanga, Supaul, Saharsa, Kishanganj) in high-risk **Seismic Zone V** (1934 Great Bihar Quake).
- **Management:** Constructing **rectangular** earthquake-resistant buildings, conducting school Drop-Cover-Hold drills, keeping **Infrared Cameras** for debris rescue, and maintaining **HAM Radio & Satellite Phones**.',
    $json$[{"cue_hi":"बाढ़: कोसी (2008 कुसहा), गाद जमाव · उपाय: तटबंध, ऊँचे स्थल, NDRF/SDRF","cue_en":"Floods: Kosi (2008), silt · Remedies: Embankments, high shelters"},{"cue_hi":"भूकम्प: 1934, उत्तरी बिहार ज़ोन V · उपाय: आयताकार भवन, इन्फ्रारेड कैमरा, HAM/सैटेलाइट","cue_en":"Quake: 1934, Zone V · Remedies: Rectangular buildings, Infrared Camera, HAM/Satellite"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"बिहार में बाढ़ के कारण (कोसी/गाद/उत्तरी बिहार) व 2–3 प्रबंधन उपाय","criterion_en":"Explains Bihar flood causes (Kosi/silt) and mitigation steps"},{"step_no":2,"marks":1.5,"criterion_hi":"बिहार में भूकम्प कारण (ज़ोन V/1934) व भूकम्परोधी आयताकार भवन उपाय","criterion_en":"Explains seismic Zone V/1934 risk and rectangular building design"},{"step_no":3,"marks":1,"criterion_hi":"आकस्मिक बचाव (इन्फ्रारेड कैमरा) व वैकल्पिक संचार (HAM/सैटेलाइट) का समावेश","criterion_en":"Integrates Infrared Camera and HAM/Satellite emergency comms"},{"step_no":4,"marks":1,"criterion_hi":"सामुदायिक जागरूकता व NDRF/SDRF भूमिका के साथ निष्कर्ष","criterion_en":"Concludes with community readiness and NDRF/SDRF role"}]$json$::jsonb,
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
-- CHAPTER 14: BSEB-10-SST-CH14 — BSEB Social Science Grand Revision, Master Chronology & PYQ Blueprint
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sst-ch14',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: सामाजिक विज्ञान (कोड 111) 95+ अंक महा-रिवीजन",
  "title_en": "30-Second Mindmap: Social Science (Code 111) 95+ Grand Revision",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst14-root",
    "label_hi": "SST महा-रिवीजन (कोड 111)",
    "label_en": "SST Grand Revision (Code 111)",
    "subtitle_hi": "5 पुस्तकें · 80 लिखित + 20 प्रैक्टिकल = 100 अंक",
    "subtitle_en": "5 Books · 80 Theory + 20 Internal = 100 Marks"
  },
  "branches": [
    {
      "id": "sst14-b1",
      "label_hi": "1. 80-अंक परीक्षा ब्लूप्रिंट",
      "label_en": "1. 80-Mark Exam Blueprint",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst14-b1a",
          "label_hi": "खण्ड-अ (OMR): 80 में से कोई 40 प्रश्न × 1 = 40 अंक (प्रत्येक सही पर पूरा 1 अंक)",
          "label_en": "Section A (OMR): Answer any 40 of 80 MCQs = 40 Marks"
        },
        {
          "id": "sst14-b1b",
          "label_hi": "खण्ड-ब (Subjective): इतिहास 10 + राजनीति 8 + अर्थशास्त्र 8 + भूगोल 10 + आपदा 4 = 40 अंक",
          "label_en": "Section B: History 10 + Civics 8 + Eco 8 + Geo 10 + Disaster Mgmt 4 = 40 Marks"
        }
      ]
    },
    {
      "id": "sst14-b2",
      "label_hi": "2. इतिहास व भूगोल महा-कुंजी",
      "label_en": "2. History & Geography Master Keys",
      "color": "#059669",
      "children": [
        {
          "id": "sst14-b2a",
          "label_hi": "इतिहास: चम्पारण (1917), जलियाँवाला (1919), दांडी (1930), भारत छोड़ो (1942), रूसी क्रांति (1917)",
          "label_en": "History: Champaran (1917), Jallianwala (1919), Dandi (1930), Quit India (1942)"
        },
        {
          "id": "sst14-b2b",
          "label_hi": "भूगोल: जलोढ़/काली मृदा, खरीफ-रबी फसलें, कोसी-गंडक परियोजना, कहलगाँव-बरौनी-जमालपुर बिहार उद्योग",
          "label_en": "Geo: Alluvial/Black soils, Kharif/Rabi, Kosi-Gandak, Kahalgaon/Barauni/Jamalpur"
        }
      ]
    },
    {
      "id": "sst14-b3",
      "label_hi": "3. नागरिक शास्त्र व अर्थशास्त्र कुंजी",
      "label_en": "3. Civics & Economics Master Keys",
      "color": "#D97706",
      "children": [
        {
          "id": "sst14-b3a",
          "label_hi": "राजनीति: 73वाँ/74वाँ संशोधन (1992), बिहार 50% महिला आरक्षण (2006), जेपी (1974), RTI (2005)",
          "label_en": "Civics: 73rd/74th Amendments, Bihar 50% women quota (2006), JP (1974), RTI (2005)"
        },
        {
          "id": "sst14-b3b",
          "label_hi": "अर्थशास्त्र: RBI (1935), योजना आयोग (1950)->नीति आयोग (2015), 14 बैंक (1969), LPG (1991), WTO (1995), COPRA (1986)",
          "label_en": "Eco: RBI (1935), NITI Aayog (2015), 1969 Banks, 1991 LPG, 1995 WTO, 1986 COPRA"
        }
      ]
    },
    {
      "id": "sst14-b4",
      "label_hi": "4. आपदा प्रबंधन व 95+ रणनीति",
      "label_en": "4. Disaster Mgmt & 95+ Strategy",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst14-b4a",
          "label_hi": "आपदा (6 अंक): कोसी शोक, 1934 बिहार भूकम्प, 26 दिस. 2004 सुनामी, इन्फ्रारेड कैमरा, HAM/सैटेलाइट",
          "label_en": "Disaster (6M): Kosi, 1934 quake, 2004 tsunami, Infrared Camera, HAM/Satellite"
        },
        {
          "id": "sst14-b4b",
          "label_hi": "समय (2 घंटे 45 मिनट): 40 मि. OMR -> 55 मि. 2M -> 55 मि. 4M -> 15 मि. जाँच (बिंदुवार + रेखांकन)",
          "label_en": "Time (2h 45m): 40m OMR -> 55m Short -> 55m Long -> 15m Review"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst14-sec1",
    "order": 1,
    "heading_hi": "1. BSEB कक्षा 10 सामाजिक विज्ञान (कोड 111) का संपूर्ण 100-अंकीय परीक्षा ब्लूप्रिंट",
    "heading_en": "1. Complete BSEB Class 10 Social Science (Code 111) 100-Mark Exam Blueprint",
    "analogy_hi": "यदि कोई खिलाड़ी मैदान में उतरने से पहले पिच और स्कोरिंग नियम जान ले, तो शतक लगाना आसान हो जाता है। सामाजिक विज्ञान में 5 पुस्तकें हैं — हर पुस्तक से कितने 2-अंकीय और कितने 4-अंकीय प्रश्न करने हैं, इसका सटीक मानचित्र नीचे देखें!",
    "analogy_en": "A batter scores a century effortlessly when they know the exact field and scoring rules. Know the precise marks weightage and compulsory question count for each of the 5 SCERT books below!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार बोर्ड सामाजिक विज्ञान (कोड 111): 80 लिखित + 20 आंतरिक = 100 अंक ब्लूप्रिंट",
      "title_en": "BSEB Social Science (Code 111): 80 Theory + 20 Internal = 100 Marks Blueprint",
      "caption_hi": "ध्यान दें: आपदा प्रबंधन से केवल लघु उत्तरीय (2M) पूछा जाता है, दीर्घ उत्तरीय (4M) नहीं!",
      "caption_en": "Key Insight: Disaster Management has only 2M short answers — no 4M long questions!",
      "viewBox": "0 0 640 275",
      "elements": [
        {
          "kind": "rect",
          "x": 145,
          "y": 10,
          "width": 350,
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
          "text_hi": "सामाजिक विज्ञान (100 अंक) = 80 लिखित + 20 प्रैक्टिकल",
          "text_en": "Social Science (100M) = 80 Theory + 20 Internal",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 230,
          "y1": 48,
          "x2": 145,
          "y2": 78,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 48,
          "x2": 465,
          "y2": 78,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 82,
          "width": 254,
          "height": 174,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 145,
          "y": 106,
          "text_hi": "खण्ड-अ: वस्तुनिष्ठ OMR (40 अंक)",
          "text_en": "Section A: Objective OMR (40M)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 145,
          "y": 132,
          "text_hi": "कुल 80 MCQ में से कोई 40 हल करें",
          "text_en": "Answer any 40 out of 80 MCQs",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 145,
          "y": 158,
          "text_hi": "• इतिहास: ~10 अंक OMR",
          "text_en": "• History: ~10M OMR",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 145,
          "y": 180,
          "text_hi": "• भूगोल: ~10 अंक OMR",
          "text_en": "• Geography: ~10M OMR",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 145,
          "y": 202,
          "text_hi": "• राजनीति: ~9 अंक · अर्थशास्त्र: ~9 अंक",
          "text_en": "• Civics: ~9M · Economics: ~9M",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 145,
          "y": 224,
          "text_hi": "• आपदा प्रबंधन: ~2 अंक OMR",
          "text_en": "• Disaster Mgmt: ~2M OMR",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 145,
          "y": 246,
          "text_hi": "लक्ष्य: 40/40 (कोई निगेटिव मार्किंग नहीं!)",
          "text_en": "Target: 40/40 (Zero negative marking!)",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 292,
          "y": 82,
          "width": 330,
          "height": 174,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 457,
          "y": 106,
          "text_hi": "खण्ड-ब: विषयनिष्ठ Subjective (40 अंक)",
          "text_en": "Section B: Subjective Writing (40M)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 306,
          "y": 134,
          "text_hi": "1. इतिहास (10M): 3×2M लघु (6 में से) + 1×4M दीर्घ (2 में से)",
          "text_en": "1. History (10M): 3x2M (of 6) + 1x4M (of 2)",
          "fill": "#1E293B",
          "fontSize": 10.5,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 306,
          "y": 158,
          "text_hi": "2. राजनीति (8M): 2×2M लघु (4 में से) + 1×4M दीर्घ (2 में से)",
          "text_en": "2. Civics (8M): 2x2M (of 4) + 1x4M (of 2)",
          "fill": "#1E293B",
          "fontSize": 10.5,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 306,
          "y": 182,
          "text_hi": "3. अर्थशास्त्र (8M): 2×2M लघु (4 में से) + 1×4M दीर्घ (2 में से)",
          "text_en": "3. Economics (8M): 2x2M (of 4) + 1x4M (of 2)",
          "fill": "#1E293B",
          "fontSize": 10.5,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 306,
          "y": 206,
          "text_hi": "4. भूगोल (10M): 3×2M लघु (6 में से) + 1×4M दीर्घ (2 में से)",
          "text_en": "4. Geography (10M): 3x2M (of 6) + 1x4M (of 2)",
          "fill": "#1E293B",
          "fontSize": 10.5,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 306,
          "y": 230,
          "text_hi": "5. आपदा प्रबंधन (4M): केवल 2×2M लघु (4 में से; दीर्घ नहीं!)",
          "text_en": "5. Disaster (4M): Only 2x2M (of 4; no 4M!)",
          "fill": "#B91C1C",
          "fontSize": 10.5,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### 20 अंक आंतरिक मूल्यांकन / प्रैक्टिकल प्रोजेक्ट\n- बिहार बोर्ड में सामाजिक विज्ञान की लिखित परीक्षा **80 अंकों** की होती है (समय: **2 घंटे 45 मिनट** — 15 मिनट प्रश्नपत्र पढ़ने हेतु अतिरिक्त)।\n- शेष **20 अंक** विद्यालय स्तर पर **आंतरिक मूल्यांकन (10 अंक प्रोजेक्ट कार्य + 10 अंक साक्षरता अभियान/मौखिक प्रैक्टिकल)** द्वारा दिए जाते हैं। समय पर साफ-सुथरी प्रोजेक्ट फाइल जमा कर पूरे 19–20 अंक आसानी से प्राप्त किए जा सकते हैं!\n\n### कुल प्रश्नों का गणित (खण्ड-ब = 40 अंक)\n- कुल **12 लघु उत्तरीय प्रश्न** (प्रत्येक 2 अंक = **24 अंक**) + कुल **4 दीर्घ उत्तरीय प्रश्न** (प्रत्येक 4 अंक = **16 अंक**) = **40 अंक**। हर विषय में **50% विकल्प (Double Choice)** मिलता है!",
    "concept_md_en": "### 20-Mark Internal Assessment & Exam Duration\n- Written theory paper is **80 marks** over **2 hours 45 minutes** (including 15 minutes cool-off reading time).\n- Remaining **20 marks** come from school-level Project Work & Literacy Internal Assessment.\n- **Section B Breakdown (40M):** **12 Short Answers (2M each = 24M)** + **4 Long Answers (4M each = 16M)** across the 5 books with full 50% internal choice!",
    "exam_tip_hi": "याद रखें: OMR शीट में 80 में से **केवल पहले 40 गोले** ही कंप्यूटर जाँचता है! इसलिए कभी 40 से अधिक गोले न रंगें — पहले 100% पक्के 40 प्रश्न चुनें!",
    "exam_tip_en": "Critical OMR rule: Evaluators grade ONLY the **first 40 darkened bubbles** out of 80! Never fill more than 40 — pick your 40 surest answers first!",
    "glossary_terms": [
      {
        "term_hi": "ओ.एम.आर. शीट (OMR)",
        "term_en": "Optical Mark Recognition Sheet",
        "pronunciation_hi": "ओ ए-म आ-र शी-ट",
        "definition_hi": "वस्तुनिष्ठ (MCQ) उत्तर दर्ज करने का मशीन-पठित पत्रक जिसमें नीले या काले बॉल पेन से गोले पूरे भरे जाते हैं।",
        "definition_en": "Machine-readable answer sheet for objective MCQs where bubbles are shaded cleanly with blue/black ball pen."
      },
      {
        "term_hi": "परीक्षा ब्लूप्रिंट",
        "term_en": "Exam Blueprint",
        "pronunciation_hi": "प-री-क्षा ब्लू-प्रिं-ट",
        "definition_hi": "बोर्ड द्वारा निर्धारित विषयवार अंक-विभाजन व प्रश्न-प्रारूप (इतिहास 20, भूगोल 20, राजनीति 17, अर्थशास्त्र 17, आपदा 6)।",
        "definition_en": "Official subject-wise weightage and question structure set by BSEB for Code 111."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड सामाजिक विज्ञान की लिखित परीक्षा कितने अंकों की होती है और किस खण्ड से दीर्घ उत्तरीय प्रश्न नहीं पूछा जाता?",
      "q_en": "How many marks is the BSEB SST theory paper, and which book has no long (4M) question?",
      "answer_hi": "लिखित परीक्षा **80 अंकों** की होती है (20 अंक आंतरिक); **आपदा प्रबंधन** से दीर्घ उत्तरीय (4M) नहीं पूछा जाता।",
      "answer_en": "Theory is **80 marks** (+ 20 internal); **Disaster Management** has no 4M long question."
    }
  },
  {
    "id": "sst14-sec2",
    "order": 2,
    "heading_hi": "2. महा-कालक्रम (1815–2015): सभी 5 पुस्तकों की 12 स्वर्ण तिथियाँ",
    "heading_en": "2. Master Chronology (1815–2015): 12 Golden Dates Across All 5 Books",
    "analogy_hi": "यदि आप पूरे साल के 500 पन्नों में से केवल ये **12 स्वर्ण तिथियाँ** क्रम में याद कर लें, तो इतिहास, नागरिक शास्त्र, अर्थशास्त्र और आपदा प्रबंधन के कम से कम **15 से 18 OMR प्रश्न** सीधे मुट्ठी में आ जाते हैं!",
    "analogy_en": "Locking just these **12 chronological milestones** across all 5 books secures **15–18 OMR marks** directly across History, Civics, Economics, and Disaster Management!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "BSEB कक्षा 10 सामाजिक विज्ञान: संपूर्ण 5-पुस्तक महा-समय-रेखा (1815–2015)",
      "title_en": "BSEB Class 10 SST All-5-Book Master Timeline (1815–2015)",
      "caption_hi": "परीक्षा की सुबह 2 मिनट में दोहराने योग्य संपूर्ण कालक्रम",
      "caption_en": "2-minute exam-morning revision timeline",
      "events": [
        {
          "year": "1815 / 1871",
          "title_hi": "वियना सम्मेलन (1815) व जर्मनी-इटली एकीकरण (1871)",
          "title_en": "Vienna Congress (1815) & German/Italian Unification (1871)",
          "detail_hi": "मेटरनिख युग, मेजिनी, गैरीबाल्डी व बिस्मार्क की \"रक्त एवं लौह नीति\"।",
          "detail_en": "Metternich era, Mazzini, Garibaldi, and Bismarck’s Blood & Iron policy."
        },
        {
          "year": "1885",
          "title_hi": "भारतीय राष्ट्रीय कांग्रेस की स्थापना",
          "title_en": "Indian National Congress Founded",
          "detail_hi": "संस्थापक: ए.ओ. ह्यूम · प्रथम अध्यक्ष: व्योमेशचन्द्र बनर्जी (मुंबई)।",
          "detail_en": "Founded by A.O. Hume; first President: W.C. Bonnerjee."
        },
        {
          "year": "1917",
          "title_hi": "चम्पारण सत्याग्रह (बिहार) व बोल्शेविक क्रांति (रूस)",
          "title_en": "Champaran Satyagraha & Bolshevik Revolution",
          "detail_hi": "राजकुमार शुक्ल के बुलावे पर गाँधीजी का तिनकठिया विरोध; रूस में लेनिन की नवम्बर क्रांति।",
          "detail_en": "Gandhi ended Tinkathia in Bihar; Lenin led Russia’s November Revolution.",
          "highlight": true
        },
        {
          "year": "1919 / 1920",
          "title_hi": "जलियाँवाला बाग (13 अप्रैल 1919) व असहयोग आंदोलन (1920)",
          "title_en": "Jallianwala Bagh (1919) & Non-Cooperation (1920)",
          "detail_hi": "रॉलेट एक्ट (काला कानून) विरोध; 1922 चौरी-चौरा कांड से असहयोग स्थगित।",
          "detail_en": "Rowlatt Act protests; Non-Cooperation suspended after 1922 Chauri Chaura."
        },
        {
          "year": "1930 / 1934",
          "title_hi": "दांडी मार्च (1930) व बिहार का महा-भूकम्प (1934)",
          "title_en": "Dandi March (1930) & Great Bihar Earthquake (1934)",
          "detail_hi": "12 मार्च 1930 सविनय अवज्ञा आरम्भ; 15 जनवरी 1934 बिहार में भीषण भूकम्प।",
          "detail_en": "Civil Disobedience launched 1930; devastating Bihar quake in 1934."
        },
        {
          "year": "1935 / 1942",
          "title_hi": "RBI स्थापना (1935) व भारत छोड़ो आंदोलन (1942)",
          "title_en": "RBI Founded (1935) & Quit India Movement (1942)",
          "detail_hi": "1 अप्रैल 1935 केंद्रीय बैंक RBI; 8 अगस्त 1942 गाँधीजी का \"करो या मरो\" नारा।",
          "detail_en": "RBI founded 1 Apr 1935; Gandhi’s \"Do or Die\" call on 8 Aug 1942.",
          "highlight": true
        },
        {
          "year": "1950 / 1952",
          "title_hi": "योजना आयोग (1950), पटना नगर निगम व NDC (1952)",
          "title_en": "Planning Commission (1950), Patna Corp & NDC (1952)",
          "detail_hi": "15 मार्च 1950 योजना आयोग; 6 अगस्त 1952 NDC; 1952 पटना नगर निगम।",
          "detail_en": "15 Mar 1950 Planning Commission; 6 Aug 1952 NDC; 1952 Patna Municipal Corp."
        },
        {
          "year": "1969 / 1974",
          "title_hi": "14 बैंक राष्ट्रीयकरण (1969) व जेपी सम्पूर्ण क्रांति (1974)",
          "title_en": "14 Banks Nationalized (1969) & JP Total Revolution (1974)",
          "detail_hi": "19 जुलाई 1969 बैंकिंग राष्ट्रीयकरण; 1973 चिपको; 1974 बिहार छात्र आंदोलन (जेपी)।",
          "detail_en": "1969 bank nationalization; 1973 Chipko; 1974 JP movement in Bihar."
        },
        {
          "year": "1986 / 1991",
          "title_hi": "उपभोक्ता संरक्षण COPRA (1986) व नई आर्थिक नीति LPG (1991)",
          "title_en": "COPRA (1986) & New Economic Policy LPG (1991)",
          "detail_hi": "24 दिसम्बर 1986 उपभोक्ता कानून; 1991 उदारीकरण-निजीकरण-वैश्वीकरण।",
          "detail_en": "24 Dec 1986 Consumer Act; 1991 LPG liberalization reforms.",
          "highlight": true
        },
        {
          "year": "1992 / 1995",
          "title_hi": "73वाँ-74वाँ संशोधन (1992) व WTO स्थापना (1995)",
          "title_en": "73rd-74th Amendments (1992) & WTO (1995)",
          "detail_hi": "पंचायती राज व नगरपालिका संवैधानिक दर्जा; 1 जनवरी 1995 WTO (जिनेवा)।",
          "detail_en": "Constitutional Panchayats & Municipalities; WTO founded 1 Jan 1995."
        },
        {
          "year": "2004 / 2005",
          "title_hi": "हिन्द महासागर सुनामी (2004) व सूचना का अधिकार RTI (2005)",
          "title_en": "Indian Ocean Tsunami (2004) & RTI Act (2005)",
          "detail_hi": "26 दिसम्बर 2004 सुनामी; अक्टूबर 2005 RTI अधिनियम।",
          "detail_en": "26 Dec 2004 Tsunami; Oct 2005 Right to Information Act."
        },
        {
          "year": "2006 / 2015",
          "title_hi": "बिहार 50% महिला आरक्षण (2006) व नीति आयोग (2015)",
          "title_en": "Bihar 50% Women Quota (2006) & NITI Aayog (2015)",
          "detail_hi": "बिहार पंचायती राज अधिनियम 2006; 1 जनवरी 2015 नीति आयोग स्थापना।",
          "detail_en": "Bihar Panchayati Raj Act 2006; NITI Aayog established 1 Jan 2015.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### तिथियों को याद रखने की \"जोड़ा तकनीक\" (Memory Pairing)\n- **1917 का जादुई जोड़ा:** भारत में **चम्पारण सत्याग्रह** और रूस में **बोल्शेविक क्रांति** — दोनों एक ही वर्ष **1917** में हुए!\n- **1952 का जादुई जोड़ा:** **राष्ट्रीय विकास परिषद् (NDC)** और **पटना नगर निगम** — दोनों **1952** में स्थापित हुए!\n- **1992 का जादुई जोड़ा:** **73वाँ-74वाँ संविधान संशोधन**, **ताड़ी विरोधी आंदोलन (आंध्र प्रदेश)** और **रियो पृथ्वी सम्मेलन (भूगोल)** — तीनों **1992** के हैं!",
    "concept_md_en": "### Smart \"Year-Pairing\" Memory Trick\n- **1917 Pair:** **Champaran Satyagraha** (Bihar) + **Bolshevik Revolution** (Russia)!\n- **1952 Pair:** **National Development Council (NDC)** + **Patna Municipal Corporation**!\n- **1992 Trio:** **73rd/74th Amendments** + **Anti-Arrack Movement** + **Rio Earth Summit (Geography)**!",
    "exam_tip_hi": "अतिरिक्त बोनस जोड़ा: **1992 में प्रथम पृथ्वी सम्मेलन (रियो डी जनेरियो, ब्राजील)**, **1997 में द्वितीय (न्यूयॉर्क)** और **2002 में तृतीय (जोहान्सबर्ग)** — भूगोल का पक्का OMR!",
    "exam_tip_en": "Bonus Geography trio: **Earth Summits — 1992 (Rio), 1997 (New York), 2002 (Johannesburg)**!",
    "glossary_terms": [
      {
        "term_hi": "तिनकठिया प्रणाली",
        "term_en": "Tinkathia System",
        "pronunciation_hi": "ति-न-क-ठि-या प्र-णा-ली",
        "definition_hi": "चम्पारण में अंग्रेज बागान मालिकों द्वारा किसानों को प्रति बीघा 3 कट्ठे (3/20 भाग) पर नील उगाने की बाध्यता जिसे 1917 में गाँधीजी ने समाप्त कराया।",
        "definition_en": "Colonial rule forcing Champaran peasants to grow indigo on 3/20th of their land, abolished via Gandhi’s 1917 Satyagraha."
      },
      {
        "term_hi": "रियो पृथ्वी सम्मेलन (1992)",
        "term_en": "Rio Earth Summit (1992)",
        "pronunciation_hi": "रि-यो पृ-थ्वी स-म्मे-ल-न",
        "definition_hi": "जून 1992 में ब्राजील के रियो डी जनेरियो में पर्यावरण रक्षा व सतत विकास (एजेंडा-21) हेतु आयोजित प्रथम अंतर्राष्ट्रीय शिखर सम्मेलन।",
        "definition_en": "First global summit in Rio de Janeiro (June 1992) adopting Agenda 21 for sustainable development."
      }
    ],
    "quick_check": {
      "q_hi": "वर्ष 1917 इतिहास में किन दो महान घटनाओं (एक बिहार में, एक रूस में) के लिए प्रसिद्ध है?",
      "q_en": "Which two historic 1917 events occurred in Bihar and Russia respectively?",
      "answer_hi": "बिहार में **चम्पारण सत्याग्रह** और रूस में **बोल्शेविक (अक्टूबर/नवम्बर) क्रांति**।",
      "answer_en": "**Champaran Satyagraha** in Bihar and the **Bolshevik Revolution** in Russia."
    }
  },
  {
    "id": "sst14-sec3",
    "order": 3,
    "heading_hi": "3. सभी 5 पुस्तकों के प्रमुख व्यक्तित्व, स्थान एवं संस्थाएँ (महा-तालिका)",
    "heading_en": "3. Master Directory of Leaders, Landmarks & Institutions Across All 5 Books",
    "analogy_hi": "परीक्षा से ठीक एक शाम पहले 5 अलग-अलग किताबें पलटने की जगह इस एक महा-तालिका को पढ़िए — इतिहास के क्रांतिकारी, भूगोल के बिहार-केंद्र, राजनीति के नायक, अर्थशास्त्र की संस्थाएँ और आपदा के रक्षक सब एक नजर में!",
    "analogy_en": "Instead of flipping through 5 textbooks the night before the board exam, revise this unified master chart covering History, Geography, Civics, Economics, and Disaster Management in one glance!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "5-पुस्तक महा-संकलन: सर्वाधिक पूछे जाने वाले व्यक्तित्व, स्थान व संस्थाएँ",
      "title_en": "All-5-Book Grand Compilation: Top Leaders, Locations & Institutions",
      "headers_hi": [
        "पुस्तक / विषय",
        "प्रमुख नाम / स्थान / संस्था",
        "सटीक बोर्ड उत्तर तथ्य"
      ],
      "headers_en": [
        "Book / Subject",
        "Leader / Place / Institution",
        "Exact Board Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "इतिहास (History)",
            "कार्ल मार्क्स · गैरीबाल्डी · बिस्मार्क · गुटेनबर्ग",
            "दास कैपिटल (1867) · पेशे से नाविक · रक्त-लौह नीति · आधुनिक छापाखाना (जर्मनी)"
          ],
          "cells_en": [
            "History",
            "Karl Marx · Garibaldi · Bismarck · Gutenberg",
            "Das Kapital (1867) · Sailor · Blood & Iron · Printing Press (Germany)"
          ]
        },
        {
          "cells_hi": [
            "इतिहास (भारत)",
            "राजा राममोहन राय · राजकुमार शुक्ल · वल्लभभाई पटेल",
            "संवाद कौमुदी · चम्पारण आमंत्रण (1917) · बारदोली में \"सरदार\" उपाधि"
          ],
          "cells_en": [
            "History (India)",
            "Raja Ram Mohan Roy · Rajkumar Shukla · Patel",
            "Samvad Kaumudi · Invited Gandhi to Champaran · \"Sardar\" at Bardoli"
          ]
        },
        {
          "cells_hi": [
            "भूगोल (भारत)",
            "काली मृदा · भाखड़ा नांगल · नेपानगर · काँवर झील",
            "कपास (रेगुर मृदा) · सतलज नदी · अखबारी कागज (MP) · बिहार (बेगूसराय)"
          ],
          "cells_en": [
            "Geography",
            "Black Soil · Bhakra Nangal · Nepanagar · Kanwar Lake",
            "Cotton (Regur) · Sutlej River · Newsprint (MP) · Begusarai, Bihar"
          ]
        },
        {
          "cells_hi": [
            "भूगोल (बिहार)",
            "बरौनी · जमालपुर · कहलगाँव · राजगीर · भागलपुर",
            "तेल शोधक/खाद · रेलवे वर्कशॉप · तापीय विद्युत · रज्जुमार्ग · सिल्क सिटी"
          ],
          "cells_en": [
            "Bihar Geography",
            "Barauni · Jamalpur · Kahalgaon · Rajgir · Bhagalpur",
            "Oil refinery · Railway workshop · Thermal power · Ropeway · Silk City"
          ]
        },
        {
          "cells_hi": [
            "राजनीति विज्ञान",
            "जयप्रकाश नारायण · सुन्दर लाल बहुगुणा · बलवंत राय मेहता",
            "सम्पूर्ण क्रांति (1974) · चिपको (1973) · त्रि-स्तरीय पंचायती राज (1957)"
          ],
          "cells_en": [
            "Civics",
            "Jayaprakash Narayan · Bahuguna · Balwant Rai Mehta",
            "Total Revolution (1974) · Chipko (1973) · 3-Tier Panchayati Raj (1957)"
          ]
        },
        {
          "cells_hi": [
            "अर्थशास्त्र",
            "दादाभाई नौरोजी · डॉ. कलाम · प्रो. मो. यूनुस · RBI/WTO",
            "प्रथम PCI 20 रु. (1868) · बिहार विकास कथन · ग्रामीण बैंक SHG · 1935 / 1995"
          ],
          "cells_en": [
            "Economics",
            "Dadabhai Naoroji · Dr. Kalam · Prof. Yunus · RBI/WTO",
            "Rs. 20 PCI (1868) · Bihar quote · Grameen SHG · 1935 / 1995"
          ]
        },
        {
          "cells_hi": [
            "आपदा प्रबंधन",
            "कोसी नदी · इन्फ्रारेड कैमरा · हैम रेडियो · मैंग्रोव वन",
            "बिहार का शोक · मलबा खोज · आपदा संचार · सुनामी सुरक्षा कवच"
          ],
          "cells_en": [
            "Disaster Mgmt",
            "Kosi River · Infrared Camera · HAM Radio · Mangroves",
            "Sorrow of Bihar · Debris rescue · Emergency comms · Tsunami shield"
          ]
        }
      ]
    },
    "concept_md_hi": "### भूगोल + इतिहास के 6 बोनस बिहार-विशेष तथ्य (हर साल रिपीट!)\n1. **बिहार में रेल वर्कशॉप:** **जमालपुर (मुंगेर)** — एशिया का सबसे पुराना रेल कारखाना।\n2. **बिहार में काँवर झील (पक्षी विहार):** **बेगूसराय जिला**।\n3. **बिहार में मंदार हिल (बाँका)** व **रज्जुमार्ग (रोपवे):** **राजगीर (नालंदा)**।\n4. **सिगरेट कारखाना:** **मुंगेर** · **खाद कारखाना व तेल शोधक:** **बरौनी (बेगूसराय)** · **तापीय विद्युत:** **कहलगाँव (भागलपुर), काँटी (मुजफ्फरपुर), बाढ़ (पटना)**।\n5. **संजय गाँधी जैविक उद्यान (चिड़ियाघर):** **पटना** · **वाल्मीकि नगर बाघ अभयारण्य:** **पश्चिम चम्पारण**।\n6. **गदर पार्टी (1913):** **लाला हरदयाल** · **लखनऊ समझौता:** **1916** · **अखिल भारतीय ट्रेड यूनियन कांग्रेस (AITUC):** **1920**।",
    "concept_md_en": "### 6 Bonus Bihar-Specific Facts Repeated Every Year\n1. **Railway Workshop:** **Jamalpur (Munger)**.\n2. **Kanwar Lake Bird Sanctuary:** **Begusarai**.\n3. **Ropeway (Rajjumarg):** **Rajgir (Nalanda)**; **Mandar Hill:** **Banka**.\n4. **Refinery & Fertilizer:** **Barauni**; **Thermal Power:** **Kahalgaon, Kanti, Barh**.\n5. **Valmiki Tiger Reserve:** **West Champaran**; **Sanjay Gandhi Biological Park:** **Patna**.\n6. **Ghadar Party (1913):** **Lala Hardayal**; **Lucknow Pact:** **1916**; **AITUC:** **1920**.",
    "exam_tip_hi": "बिहार विशेष भूगोल OMR में **जमालपुर (रेल वर्कशॉप), बरौनी (तेल शोधक/खाद), कहलगाँव (तापीय विद्युत), काँवर झील (बेगूसराय) और राजगीर (रज्जुमार्ग)** — ये 5 नाम 100% कंठस्थ कर लें!",
    "exam_tip_en": "Memorize Bihar’s Big Five Geography hubs: **Jamalpur (Rail), Barauni (Refinery), Kahalgaon (Thermal), Kanwar Lake (Begusarai), Rajgir (Ropeway)**!",
    "glossary_terms": [
      {
        "term_hi": "काली (रेगुर) मृदा",
        "term_en": "Black (Regur) Soil",
        "pronunciation_hi": "का-ली या रे-गु-र मृ-दा",
        "definition_hi": "महाराष्ट्र व गुजरात में पाई जाने वाली नमी-धारक मिट्टी जो कपास की खेती के लिए सर्वोत्तम है।",
        "definition_en": "Moisture-retentive volcanic soil ideal for cotton cultivation (also called Regur soil)."
      },
      {
        "term_hi": "रक्त एवं लौह नीति",
        "term_en": "Blood and Iron Policy",
        "pronunciation_hi": "र-क्त ए-वं लौ-ह नी-ति",
        "definition_hi": "जर्मनी के एकीकरण (1871) हेतु प्रशिया के चांसलर ऑटो वॉन बिस्मार्क द्वारा अपनाई गई सैन्य-कूटनीतिक नीति।",
        "definition_en": "Military-diplomatic strategy pursued by Otto von Bismarck to unify Germany in 1871."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में रेलवे वर्कशॉप और काँवर झील क्रमशः किन जिलों/स्थानों पर स्थित हैं?",
      "q_en": "Where are Bihar’s historic railway workshop and Kanwar Lake located?",
      "answer_hi": "रेलवे वर्कशॉप: **जमालपुर (मुंगेर)** · काँवर झील: **बेगूसराय**।",
      "answer_en": "Railway workshop: **Jamalpur (Munger)** · Kanwar Lake: **Begusarai**."
    }
  },
  {
    "id": "sst14-sec4",
    "order": 4,
    "heading_hi": "4. 2 घंटे 45 मिनट परीक्षा हॉल समय-प्रबंधन एवं 95+ अंक उत्तर-लेखन सूत्र",
    "heading_en": "4. 2h 45m Exam-Hall Time Plan & 95+ Topper Answer-Writing Formula",
    "analogy_hi": "बहुत से मेधावी छात्र सब कुछ जानने के बावजूद पहले दो प्रश्नों में इतना समय लगा देते हैं कि अंत में भूगोल या आपदा प्रबंधन के आसान प्रश्न छूट जाते हैं। नीचे दिया गया **4-चरण समय सूत्र** सुनिश्चित करता है कि आपका एक भी अंक समय की कमी से न छूटे!",
    "analogy_en": "Many bright students lose easy marks in Geography or Disaster Management by spending too long on early answers. Follow this **4-stage clock plan** so every single question shines!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बिहार बोर्ड 2 घंटे 45 मिनट (165 मिनट) का सटीक समय-प्रबंधन चक्र",
      "title_en": "Precision 165-Minute BSEB Exam-Hall Time Plan",
      "direction": "LR",
      "steps": [
        {
          "id": "t1",
          "label_hi": "चरण 1: प्रश्नपत्र अध्ययन (15 मिनट)",
          "label_en": "Phase 1: Reading Time (15 Mins)",
          "detail_hi": "40 सबसे पक्के OMR व 12 लघु + 4 दीर्घ प्रश्नों का चयन (हल्का टिक)",
          "detail_en": "Select surest 40 MCQs + 12 short + 4 long choices",
          "accent": "slate"
        },
        {
          "id": "t2",
          "label_hi": "चरण 2: खण्ड-अ OMR (40 मिनट)",
          "label_en": "Phase 2: Section A OMR (40 Mins)",
          "detail_hi": "ठीक 40 गोले पूरे काले/नीले भरें (40 से अधिक कभी न रंगें!)",
          "detail_en": "Shade exactly 40 bubbles cleanly (never exceed 40!)",
          "accent": "indigo"
        },
        {
          "id": "t3",
          "label_hi": "चरण 3: 12 लघु (55 मि.) + 4 दीर्घ (40 मि.)",
          "label_en": "Phase 3: 12 Short (55m) + 4 Long (40m)",
          "detail_hi": "2M: 40–60 शब्द (3–4 बिंदु) · 4M: 120–150 शब्द (शीर्षक + 5 बिंदु + निष्कर्ष)",
          "detail_en": "2M: 3–4 crisp bullets · 4M: Intro + 5 headings + Conclusion",
          "accent": "emerald"
        },
        {
          "id": "t4",
          "label_hi": "चरण 4: अंतिम जाँच (15 मिनट)",
          "label_en": "Phase 4: Final Polish (15 Mins)",
          "detail_hi": "रोल कोड/नंबर, प्रश्न संख्या और मुख्य शब्दों/तिथियों को अंडरलाइन करें",
          "detail_en": "Verify roll code, question numbers & underline key dates/terms",
          "accent": "amber"
        }
      ],
      "edges": [
        {
          "from": "t1",
          "to": "t2",
          "label_hi": "15 मि. बाद",
          "label_en": "After 15m"
        },
        {
          "from": "t2",
          "to": "t3",
          "label_hi": "OMR जमा",
          "label_en": "OMR done"
        },
        {
          "from": "t3",
          "to": "t4",
          "label_hi": "15 मि. शेष",
          "label_en": "15m left"
        }
      ]
    },
    "concept_md_hi": "### बिहार बोर्ड टॉपर उत्तर-पुस्तिका के 5 सुनहरे नियम\n1. **हर विषय का स्पष्ट शीर्षक डालें:** जैसे *खण्ड-ब — राजनीति विज्ञान (लघु उत्तरीय)* — इससे परीक्षक को अंक देने में सुविधा होती है।\n2. **पैराग्राफ नहीं, बिंदुवार (Bullet/Numbered) उत्तर लिखें:** 2-अंकीय प्रश्न में 2 से 3 सटीक बिंदु और 4-अंकीय प्रश्न में **भूमिका + 4 से 5 रेखांकित शीर्षक + 2 पंक्ति निष्कर्ष** लिखें।\n3. **तिथियों, सूत्रों और उदाहरणों को रेखांकित (Underline) करें:** जैसे **1917 चम्पारण**, **50% महिला आरक्षण**, **RBI (1935)**, **कोसी नदी**।\n4. **मानचित्र व सरल रेखाचित्र का प्रयोग:** भूगोल, पंचायती राज या भूकम्प के 4-अंकीय उत्तर में छोटा साफ रेखाचित्र बनाने पर अतिरिक्त प्रभाव पड़ता है।\n5. **एक भी प्रश्न खाली न छोड़ें:** यदि किसी प्रश्न पर हल्का संदेह हो, तो उससे संबंधित सही अवधारणा व उदाहरण शांत मन से लिखें।",
    "concept_md_en": "### Five Golden Rules of BSEB Topper Answer Sheets\n1. **Label every subject section clearly** (*History*, *Civics*, *Economics*, *Geography*, *Disaster Management*).\n2. **Write structured points, not dense walls of text:** 2–3 crisp points for 2M; Intro + 4–5 numbered headings + Conclusion for 4M.\n3. **Underline key dates, institutions, and Bihar examples** (1917, 50% quota, RBI 1935, Kosi).\n4. **Add tiny clean diagrams/flowcharts** in 4M answers (e.g., 3-tier Panchayat pyramid or Seismic Focus diagram).\n5. **Check question numbering and leave zero required questions blank.**",
    "exam_tip_hi": "OMR शीट पर **सफेद इंक (Whitener) या ब्लेड का प्रयोग बिल्कुल न करें** — इससे मशीन उत्तरपत्रक रद्द कर सकती है। गोला भरने से पहले दो बार प्रश्न संख्या मिला लें!",
    "exam_tip_en": "NEVER use whitener or blades on the OMR sheet — double-check question numbers before shading each bubble cleanly!",
    "glossary_terms": [
      {
        "term_hi": "बिंदुवार उत्तर-लेखन",
        "term_en": "Structured Point-Wise Writing",
        "pronunciation_hi": "बिं-दु-वा-र उ-त्त-र ले-ख-न",
        "definition_hi": "उत्तर को क्रमांकित शीर्षकों, मुख्य शब्दों के रेखांकन और संक्षिप्त निष्कर्ष में प्रस्तुत करने की टॉपर शैली।",
        "definition_en": "Topper presentation style using numbered headings, underlined key terms, and crisp conclusions."
      },
      {
        "term_hi": "आंतरिक विकल्प (Double Choice)",
        "term_en": "Internal Choice",
        "pronunciation_hi": "आं-त-रि-क वि-क-ल्प",
        "definition_hi": "बिहार बोर्ड की व्यवस्था जिसमें दोगुने प्रश्न दिए जाते हैं और छात्र अपनी श्रेष्ठ तैयारी वाले आधे प्रश्नों का चयन करते हैं।",
        "definition_en": "BSEB exam policy offering double choices so students pick the exact half they know best."
      }
    ],
    "quick_check": {
      "q_hi": "खण्ड-अ के 80 वस्तुनिष्ठ प्रश्नों में से यदि कोई छात्र 45 गोले रंग दे, तो बिहार बोर्ड कितने उत्तरों का मूल्यांकन करेगा?",
      "q_en": "If a student shades 45 bubbles out of 80 in Section A OMR, how many will BSEB evaluate?",
      "answer_hi": "केवल **प्रारंभ के 40 उत्तरों** का (बाद के 5 नहीं जाँचे जाते); अतः ठीक 40 पक्के प्रश्न ही रंगें!",
      "answer_en": "Only the **first 40 shaded answers** — therefore always shade exactly your 40 surest answers!"
    }
  },
  {
    "id": "sst14-sec5-exercises",
    "order": 5,
    "heading_hi": "5. सभी 5 SCERT पुस्तकों का संपूर्ण मॉडल महा-अभ्यास (प्रश्नोत्तर सेट)",
    "heading_en": "5. All-5-SCERT-Book Grand Model Practice Set (Complete Solutions)",
    "analogy_hi": "यह अनुभाग एक मिनी बिहार बोर्ड मॉडल पेपर की तरह काम करता है — इसमें पाँचों पुस्तकों के सबसे महत्वपूर्ण अभ्यास प्रश्न (वस्तुनिष्ठ + 2M + 4M) सटीक उत्तर सहित दिए गए हैं।",
    "analogy_en": "Use this section as a mini BSEB Model Paper featuring essential objective, 2-mark, and 4-mark practice solutions across all 5 SCERT books.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ऑल-5-बुक मॉडल महा-अभ्यास: 8 सुपर वस्तुनिष्ठ प्रश्नोत्तर",
      "title_en": "All-5-Book Grand Practice: 8 Super Objective Solutions",
      "headers_hi": [
        "पुस्तक",
        "मॉडल अभ्यास प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Book",
        "Model Practice Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "इतिहास",
            "\"दास कैपिटल\" (1867) की रचना किसने की?",
            "कार्ल मार्क्स (\"समाजवादियों की बाइबिल\")"
          ],
          "cells_en": [
            "History",
            "Who authored \"Das Kapital\" (1867)?",
            "Karl Marx"
          ]
        },
        {
          "cells_hi": [
            "इतिहास",
            "रम्पा विद्रोह कब हुआ था?",
            "1916 ई. (तथा लखनऊ समझौता भी 1916)"
          ],
          "cells_en": [
            "History",
            "When did the Rampa Rebellion occur?",
            "1916 (same year as Lucknow Pact)"
          ]
        },
        {
          "cells_hi": [
            "भूगोल",
            "काली मृदा का दूसरा नाम क्या है?",
            "रेगुर मृदा (कपास के लिए सर्वोत्तम)"
          ],
          "cells_en": [
            "Geography",
            "What is the other name for Black Soil?",
            "Regur Soil (ideal for cotton)"
          ]
        },
        {
          "cells_hi": [
            "भूगोल",
            "भारत का सबसे बड़ा लौह-अयस्क उत्पादक राज्य:",
            "कर्नाटक / ओडिशा (SCERT: कर्नाटक प्रमुख)"
          ],
          "cells_en": [
            "Geography",
            "Leading iron-ore producing state (SCERT):",
            "Karnataka / Odisha (textbook key: Karnataka)"
          ]
        },
        {
          "cells_hi": [
            "राजनीति",
            "गठबंधन की सरकार बनाने की संभावना किस दलीय व्यवस्था में होती है?",
            "बहुदलीय व्यवस्था (जैसे भारत)"
          ],
          "cells_en": [
            "Civics",
            "Which party system enables coalition governments?",
            "Multi-party system (like India)"
          ]
        },
        {
          "cells_hi": [
            "अर्थशास्त्र",
            "राष्ट्रीय आय का अर्थ है:",
            "उत्पादन के साधनों की आय (एक वर्ष में अंतिम उत्पाद मूल्य)"
          ],
          "cells_en": [
            "Economics",
            "National Income means:",
            "Income of factors of production / net annual output"
          ]
        },
        {
          "cells_hi": [
            "अर्थशास्त्र",
            "भारत में किस राज्य की प्रति व्यक्ति आय सबसे कम है?",
            "बिहार (और सर्वाधिक: गोवा)"
          ],
          "cells_en": [
            "Economics",
            "State with lowest PCI in textbook comparison:",
            "Bihar (Highest: Goa)"
          ]
        },
        {
          "cells_hi": [
            "आपदा",
            "सुखाड़ किस प्रकार की आपदा है?",
            "प्राकृतिक आपदा (धीमी गति से आने वाली)"
          ],
          "cells_en": [
            "Disaster",
            "What type of disaster is Drought?",
            "Natural disaster (slow-onset)"
          ]
        }
      ]
    },
    "concept_md_hi": "### महा-अभ्यास: सभी 5 पुस्तकों से 1-1 सुनिश्चित 2-अंकीय मॉडल उत्तर\n1. **इतिहास — चम्पारण सत्याग्रह (1917) का संक्षिप्त महत्व लिखें:** बिहार के किसान नेता **राजकुमार शुक्ल** के आग्रह पर महात्मा गाँधी ने 1917 में चम्पारण में अंग्रेजों की **तिनकठिया प्रणाली** (3/20 भाग पर अनिवार्य नील खेती) के विरुद्ध भारत का प्रथम सफल सत्याग्रह किया और किसानों को शोषण से मुक्ति दिलाई।\n2. **भूगोल — फसल चक्रण (Crop Rotation) मृदा संरक्षण में कैसे सहायक है?** दो अनाज फसलों के बीच एक दलहनी फसल (दाल) बोने से राइजोबियम जीवाणु मिट्टी में नाइट्रोजन की भरपाई कर देते हैं, जिससे मृदा की उर्वरता बनी रहती है।\n3. **राजनीति — संघीय शासन और एकात्मक शासन में अंतर लिखें:** संघीय शासन में शक्तियाँ केंद्र व राज्यों में संविधान द्वारा बँटी होती हैं (जैसे भारत, अमेरिका), जबकि एकात्मक शासन में संपूर्ण शक्ति केवल केंद्रीय सरकार में निहित होती है (जैसे ब्रिटेन, श्रीलंका)।\n4. **अर्थशास्त्र — मौद्रिक प्रणाली (मुद्रा) ने वस्तु-विनिमय की कौन-सी दो कठिनाइयाँ दूर कीं?** मुद्रा ने (1) आवश्यकताओं के दोहरे संयोग की समस्या समाप्त की और (2) मूल्य के सामान्य मापक व भविष्य हेतु बचत (संचय) को सरल बनाया।\n5. **आपदा प्रबंधन — भूकम्प के समय अपनाए जाने वाले दो सुरक्षा उपाय लिखें:** (1) घबराकर लिफ्ट का प्रयोग न करें, मजबूत मेज के नीचे सिर ढँक लें; (2) झटका रुकने पर बिजली-गैस बंद कर खुले मैदान में निकल जाएँ।",
    "concept_md_en": "### Grand Practice: One Sure-Shot 2-Mark Model Answer from Each Book\n1. **History (Champaran 1917):** Invited by **Rajkumar Shukla**, Mahatma Gandhi ended the coercive **Tinkathia** indigo system in Bihar through India’s first successful Satyagraha.\n2. **Geography (Crop Rotation):** Alternating cereals with legumes restores soil nitrogen naturally and preserves fertility.\n3. **Civics (Federal vs Unitary):** Federal systems constitutionally divide powers between Centre and States (India, USA); Unitary systems concentrate power in the Centre (UK).\n4. **Economics (Money vs Barter):** Money eliminated double coincidence of wants and provided a uniform measure and store of value.\n5. **Disaster Management (Earthquake Safety):** Never use lifts; Drop-Cover-Hold under a sturdy desk, then move calmly to open ground once tremors pause.",
    "exam_tip_hi": "यदि आप इन 5 लघु उत्तरों की शैली (स्पष्ट नाम + वर्ष + 2 ठोस बिंदु) हर उत्तर में अपनाएँ, तो खण्ड-ब में 40 में से 37–39 अंक पाना बिल्कुल संभव है!",
    "exam_tip_en": "Applying this crisp formula (Key Name + Year + 2 Sharp Points) across Section B makes 37–39 out of 40 effortlessly achievable!",
    "glossary_terms": [
      {
        "term_hi": "बहुदलीय व्यवस्था",
        "term_en": "Multi-Party System",
        "pronunciation_hi": "ब-हु-द-ली-य व्य-व-स्था",
        "definition_hi": "ऐसी लोकतांत्रिक प्रणाली जहाँ दो से अधिक राजनीतिक दल चुनाव लड़ते हैं और गठबंधन सरकार बना सकते हैं (जैसे भारत)।",
        "definition_en": "Democratic system where multiple national and regional parties compete and may form coalitions (e.g., India)."
      },
      {
        "term_hi": "फसल चक्रण",
        "term_en": "Crop Rotation",
        "pronunciation_hi": "फ-स-ल च-क्र-ण",
        "definition_hi": "एक ही खेत में बदल-बदल कर (विशेषतः दलहन के साथ) फसलें उगाना ताकि मिट्टी की प्राकृतिक उर्वरा शक्ति बनी रहे।",
        "definition_en": "Alternating different crops (especially nitrogen-fixing legumes) on the same land to sustain soil fertility."
      }
    ],
    "quick_check": {
      "q_hi": "दलहनी फसलें (दाल) बोने से मिट्टी में किस आवश्यक पोषक तत्व की प्राकृतिक पूर्ति होती है?",
      "q_en": "Which essential nutrient do leguminous crops naturally replenish in the soil?",
      "answer_hi": "**नाइट्रोजन (Nitrogen)** — जड़ों में पाए जाने वाले राइजोबियम जीवाणु द्वारा।",
      "answer_en": "**Nitrogen** (fixed by Rhizobium bacteria in root nodules)."
    }
  },
  {
    "id": "sst14-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड महा-दोहराए गए सुपर-10 PYQ (2018–2025 ऑल-5-बुक मास्टर बैंक)",
    "heading_en": "6. BSEB Super-10 Most Repeated PYQs Across All 5 Books (2018–2025)",
    "analogy_hi": "अंतिम 10 मिनट की महा-रिवीजन कुंजी! ये वे 10 प्रश्न हैं जो 2018 से 2025 के बीच बिहार बोर्ड के सामाजिक विज्ञान प्रश्नपत्रों में 4 से 6 बार दोहराए जा चुके हैं।",
    "analogy_en": "The ultimate 10-minute final sprint! These 10 questions have repeated 4 to 6 times across BSEB Social Science exams between 2018 and 2025.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB (2018–2025) ऑल-5-बुक सुपर-10 महा-दोहराए गए वस्तुनिष्ठ PYQ",
      "title_en": "BSEB (2018–2025) All-5-Book Super-10 Repeated Objective PYQs",
      "headers_hi": [
        "क्रम व विषय",
        "महा-दोहराया गया बोर्ड प्रश्न (PYQ)",
        "अचूक उत्तर"
      ],
      "headers_en": [
        "No. & Subject",
        "Most Repeated BSEB PYQ",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. इतिहास",
            "हिन्द-चीन पहुँचने वाले प्रथम व्यापारी कौन थे?",
            "पुर्तगाली"
          ],
          "cells_en": [
            "1. History",
            "First European traders to reach Indo-China:",
            "Portuguese"
          ]
        },
        {
          "cells_hi": [
            "2. इतिहास",
            "अंकोरवाट का मंदिर कहाँ स्थित है?",
            "कम्बोडिया (राजा सूर्यवर्मन द्वितीय)"
          ],
          "cells_en": [
            "2. History",
            "Where is the Angkor Wat temple located?",
            "Cambodia (King Suryavarman II)"
          ]
        },
        {
          "cells_hi": [
            "3. इतिहास",
            "जलियाँवाला बाग हत्याकांड किस तिथि को हुआ था?",
            "13 अप्रैल 1919 (अमृतसर)"
          ],
          "cells_en": [
            "3. History",
            "Exact date of Jallianwala Bagh Massacre:",
            "13 April 1919 (Amritsar)"
          ]
        },
        {
          "cells_hi": [
            "4. भूगोल",
            "सोपानी कृषि किस राज्य में प्रचलित है?",
            "उत्तराखंड (पहाड़ी क्षेत्र)"
          ],
          "cells_en": [
            "4. Geography",
            "Terrace farming (Sopani Krishi) is prevalent in:",
            "Uttarakhand"
          ]
        },
        {
          "cells_hi": [
            "5. भूगोल",
            "देश के बाँधों को किसने \"भारत का मंदिर\" कहा था?",
            "पं. जवाहरलाल नेहरू"
          ],
          "cells_en": [
            "5. Geography",
            "Who called dams \"Temples of Modern India\"?",
            "Pt. Jawaharlal Nehru"
          ]
        },
        {
          "cells_hi": [
            "6. राजनीति",
            "बिहार में पंचायती राज में महिलाओं को कितना आरक्षण है?",
            "50 प्रतिशत (2006 अधिनियम)"
          ],
          "cells_en": [
            "6. Civics",
            "Women’s reservation in Bihar Panchayati Raj:",
            "50 percent (2006 Act)"
          ]
        },
        {
          "cells_hi": [
            "7. राजनीति",
            "सूचना का अधिकार (RTI) कानून कब लागू हुआ?",
            "2005 (आंदोलन की शुरुआत: राजस्थान)"
          ],
          "cells_en": [
            "7. Civics",
            "When was India’s RTI Act enacted?",
            "2005 (movement began in Rajasthan)"
          ]
        },
        {
          "cells_hi": [
            "8. अर्थशास्त्र",
            "भारत का केंद्रीय बैंक कौन है (व स्थापना वर्ष)?",
            "रिजर्व बैंक ऑफ इंडिया (RBI, 1935)"
          ],
          "cells_en": [
            "8. Economics",
            "India’s Central Bank & founding year:",
            "Reserve Bank of India (RBI, 1935)"
          ]
        },
        {
          "cells_hi": [
            "9. अर्थशास्त्र",
            "सोने के आभूषण की शुद्धता का मानक चिह्न क्या है?",
            "हॉलमार्क (Hallmark)"
          ],
          "cells_en": [
            "9. Economics",
            "Quality mark for gold ornaments:",
            "Hallmark"
          ]
        },
        {
          "cells_hi": [
            "10. आपदा",
            "किस नदी को बिहार का शोक कहा जाता है?",
            "कोसी नदी (उत्तरी बिहार)"
          ],
          "cells_en": [
            "10. Disaster",
            "Which river is called the Sorrow of Bihar?",
            "Kosi River (North Bihar)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा की पूर्व संध्या हेतु 5 महा-महत्वपूर्ण दीर्घ उत्तरीय (4-अंकीय) संभावित विषय\n1. **इतिहास:** भारतीय राष्ट्रीय आंदोलन में महात्मा गाँधी (चम्पारण 1917, असहयोग 1920, सविनय अवज्ञा 1930, भारत छोड़ो 1942) की भूमिका **या** जर्मनी/इटली के एकीकरण में बिस्मार्क/मेजिनी का योगदान।\n2. **राजनीति विज्ञान:** बिहार में त्रि-स्तरीय पंचायती राज व्यवस्था **या** भारतीय लोकतंत्र की प्रमुख चुनौतियाँ व सुधार उपाय।\n3. **अर्थशास्त्र:** बिहार के आर्थिक पिछड़ेपन के कारण एवं दूर करने के उपाय **या** व्यावसायिक बैंकों के प्रमुख कार्य **या** उपभोक्ता के 6 अधिकार।\n4. **भूगोल:** भारतीय कृषि की विशेषताएँ/समस्याएँ **या** जल संसाधन/मृदा संरक्षण के उपाय **या** बिहार में कृषि व उद्योग की समस्याएँ।\n5. **आपदा प्रबंधन (केवल 2M):** बाढ़/सुखाड़ के उपाय, भूकम्परोधी भवन, सुनामी सुरक्षा और वैकल्पिक संचार साधन (हैम रेडियो व सैटेलाइट फोन)।",
    "concept_md_en": "### Top 5 High-Probability Subjective Themes for Exam-Eve Revision\n1. **History:** Role of Mahatma Gandhi (Champaran 1917 -> Quit India 1942) or Bismarck/Mazzini in European Unification.\n2. **Civics:** Three-tier Panchayati Raj in Bihar or Challenges & Reforms of Indian Democracy.\n3. **Economics:** Causes & Remedies of Bihar’s Backwardness, Functions of Commercial Banks, or 6 Consumer Rights.\n4. **Geography:** Soil/Water conservation, Indian Agriculture, or Bihar’s Agriculture & Industry.\n5. **Disaster Management (2M only):** Flood/Drought control, Safe Rectangular Buildings, Tsunami, and Alternative Comms.",
    "exam_tip_hi": "अंतिम आशीर्वचन: आत्मविश्वास के साथ पहले 40 सटीक OMR हल करें, साफ लिखावट में बिंदुवार उत्तर लिखें और बिहार बोर्ड सामाजिक विज्ञान में **95+ अंक** का लक्ष्य पूरा करें!",
    "exam_tip_en": "Final exam mantra: Lock your 40 surest OMR answers cleanly, write structured underlined points in Section B, and aim confidently for **95+ in BSEB Social Science**!",
    "glossary_terms": [
      {
        "term_hi": "सोपानी कृषि",
        "term_en": "Terrace Farming",
        "pronunciation_hi": "सो-पा-नी कृ-षि",
        "definition_hi": "पहाड़ी ढलानों (जैसे उत्तराखंड) पर सीढ़ीनुमा खेत बनाकर मृदा अपरदन रोकते हुए की जाने वाली खेती।",
        "definition_en": "Step-like cultivation on mountain slopes (e.g., Uttarakhand) that prevents soil erosion."
      },
      {
        "term_hi": "अंकोरवाट मंदिर",
        "term_en": "Angkor Wat Temple",
        "pronunciation_hi": "अं-को-र-वा-ट मं-दि-र",
        "definition_hi": "कम्बोडिया में 12वीं शताब्दी में राजा सूर्यवर्मन द्वितीय द्वारा निर्मित विश्व का विशालतम विष्णु मंदिर।",
        "definition_en": "World’s largest temple complex dedicated to Lord Vishnu, built by King Suryavarman II in Cambodia."
      }
    ],
    "quick_check": {
      "q_hi": "देश के बाँधों को \"भारत का मंदिर\" किसने कहा था और अंकोरवाट मंदिर किस देश में स्थित है?",
      "q_en": "Who called dams \"Temples of Modern India\", and where is Angkor Wat located?",
      "answer_hi": "बाँधों को \"भारत का मंदिर\": **पं. जवाहरलाल नेहरू** · अंकोरवाट मंदिर: **कम्बोडिया**।",
      "answer_en": "Dams quote: **Pt. Jawaharlal Nehru** · Angkor Wat: **Cambodia**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "80 + 20 = 100",
      "fact_hi": "लिखित 80 अंक (40 OMR + 40 Subjective) + 20 प्रैक्टिकल; कुल समय: 2 घंटे 45 मिनट।",
      "fact_en": "80 Theory (40 OMR + 40 Subjective) + 20 Internal; Duration: 2h 45m."
    },
    {
      "tag": "5 पुस्तक अंक",
      "fact_hi": "इतिहास 20 + भूगोल 20 + राजनीति 17 + अर्थशास्त्र 17 + आपदा प्रबंधन 6 = 80 अंक।",
      "fact_en": "History 20 + Geography 20 + Civics 17 + Economics 17 + Disaster Mgmt 6 = 80 Marks."
    },
    {
      "tag": "1917 / 1919",
      "fact_hi": "1917: चम्पारण सत्याग्रह व रूसी बोल्शेविक क्रांति · 13 अप्रैल 1919: जलियाँवाला बाग हत्याकांड।",
      "fact_en": "1917: Champaran & Russian Revolution · 13 Apr 1919: Jallianwala Bagh."
    },
    {
      "tag": "1935 / 1950",
      "fact_hi": "1935: RBI स्थापना · 1950: योजना आयोग (2015 में नीति आयोग) · 1952: NDC व पटना नगर निगम।",
      "fact_en": "1935: RBI · 1950: Planning Commission (2015 NITI Aayog) · 1952: NDC & Patna Corp."
    },
    {
      "tag": "1974 / 2005",
      "fact_hi": "1974: जेपी सम्पूर्ण क्रांति (बिहार) · 1986: COPRA · 1991: LPG · 1995: WTO · 2005: RTI।",
      "fact_en": "1974: JP Total Revolution · 1986: COPRA · 1991: LPG · 1995: WTO · 2005: RTI."
    },
    {
      "tag": "बिहार विशेष",
      "fact_hi": "जमालपुर (रेल वर्कशॉप), बरौनी (रिफाइनरी), काँवर झील (बेगूसराय), कोसी (बिहार का शोक), 50% पंचायत महिला आरक्षण (2006)।",
      "fact_en": "Jamalpur (Rail), Barauni (Refinery), Kanwar Lake (Begusarai), Kosi, 50% women quota (2006)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "OMR शीट में 80 में से 40 से अधिक (जैसे 50–60) गोले रंग देना यह सोचकर कि सही वाले गिन लिए जाएँगे।",
      "mistake_en": "Shading more than 40 OMR bubbles assuming only correct ones will be counted.",
      "fix_hi": "बिहार बोर्ड कंप्यूटर **केवल प्रथम 40 रंगे गए प्रश्नों** की ही जाँच करता है — अतः गिनकर ठीक 40 सबसे सटीक गोले ही रंगें!",
      "fix_en": "BSEB evaluates strictly the **first 40 shaded bubbles** — count carefully and shade exactly 40!"
    },
    {
      "mistake_hi": "दीर्घ उत्तरीय (4M) प्रश्न के लिए अलग-अलग पुस्तक से दो प्रश्न हल कर देना और दूसरे विषय का दीर्घ छोड़ देना।",
      "mistake_en": "Answering two 4M questions from History and skipping Economics’ mandatory 4M question.",
      "fix_hi": "इतिहास, राजनीति, अर्थशास्त्र और भूगोल — चारों विषयों से **ठीक 1-1 दीर्घ उत्तरीय (कुल 4)** हल करना अनिवार्य है!",
      "fix_en": "You MUST answer **1 Long (4M) question each** from History, Civics, Economics, and Geography (total 4)!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ऑल-5-बुक स्वर्ण तिथियाँ (1885–2015) एवं बिहार-विशेष तथ्य",
      "topic_en": "All-5-Book Golden Chronology & Bihar Facts",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 15
    },
    {
      "topic_hi": "80-अंक ब्लूप्रिंट आधारित 2M एवं 4M मॉडल उत्तर लेखन",
      "topic_en": "Blueprint-Based 2M & 4M Answer Writing",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 20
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
  'bseb-10-sst-ch14',
  3,
  'छात्र सामाजिक विज्ञान (कोड 111) के 80+20 अंक ब्लूप्रिंट, सभी 5 पुस्तकों की प्रमुख तिथियों व बिहार-विशेष तथ्यों का त्वरित पुनरावलोकन कर सकेंगे तथा 2 घंटे 45 मिनट की सटीक परीक्षा रणनीति से 95+ अंक लाने में सक्षम होंगे।',
  'Students will master the Code 111 80+20 blueprint, rapidly revise cross-book chronologies and Bihar facts, and execute the 165-minute exam strategy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "80-अंक परीक्षा ब्लूप्रिंट, OMR नियम एवं 1815–2015 महा-तिथि रिवीजन",
    "phase_en": "80-Mark Blueprint, OMR Rules & 1815–2015 Master Timeline Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर पाँचों पुस्तकों का अंक विभाजन (20+20+17+17+6 = 80) लिखकर \"प्रथम 40 OMR\" नियम स्पष्ट करें। फिर 12 स्वर्ण तिथियों का सस्वर मौखिक अभ्यास कराएँ।",
    "teacher_action_en": "Write the 20+20+17+17+6 = 80 breakdown and stress the \"first 40 OMR\" rule. Lead choral recall of the 12 golden dates.",
    "student_check_hi": "रैपिड-फायर: \"1917 की 2 घटनाएँ?\", \"1952 की 2 संस्थाएँ?\", \"1995 WTO मुख्यालय?\" और \"आपदा प्रबंधन कितने अंक का है?\"",
    "student_check_en": "Rapid-fire check on 1917 pair, 1952 pair, WTO HQ, and Disaster Management marks."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बिहार-विशेष महा-रिवीजन (भूगोल, राजनीति, अर्थशास्त्र, आपदा) व सुपर-10 PYQ क्विज़",
    "phase_en": "Bihar-Special Grand Revision & Super-10 PYQ Quiz",
    "teacher_action_hi": "कक्षा को 4 दलों में बाँटकर \"कौन बनेगा बिहार बोर्ड टॉपर\" (सुपर-20 PYQ रैपिड क्विज़) आयोजित करें जिसमें जमालपुर, बरौनी, काँवर झील, कोसी, पटना/शिवहर, 50% महिला आरक्षण, हॉलमार्क व अंकोरवाट शामिल हों।",
    "teacher_action_en": "Run a 4-team rapid PYQ quiz covering all 5 books and Bihar landmarks (Jamalpur, Barauni, Kanwar Lake, Kosi, Patna/Sheohar, Hallmark, Angkor Wat).",
    "student_check_hi": "कमज़ोर छात्रों से कम से कम 3 आसान OMR प्रश्न पूछकर उनका आत्मविश्वास बढ़ाएँ।",
    "student_check_en": "Build confidence by calling on quieter students for foundational PYQ hits."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "समयबद्ध 2M + 4M उत्तर-लेखन अभ्यास एवं मॉडल कॉपी समीक्षा",
    "phase_en": "Timed 2M + 4M Writing Practice & Topper Answer Review",
    "teacher_action_hi": "छात्रों से 20 मिनट में एक 2-अंकीय व एक 4-अंकीय प्रश्न बिंदुवार शीर्षकों व रेखांकन के साथ लिखवाएँ। दो श्रेष्ठ कॉपियाँ पढ़कर सुनाएँ और 165-मिनट परीक्षा हॉल घड़ी रणनीति समझाएँ।",
    "teacher_action_en": "Run a 20-minute timed 2M + 4M drill using headings and underlining; showcase 2 strong scripts and finalize the 165-minute exam clock plan.",
    "student_check_hi": "प्रत्येक छात्र अपने उत्तर में कम से कम 4 मुख्य शब्द रेखांकित कर सहपाठी से जाँच करवाए।",
    "student_check_en": "Peer-check that every answer has numbered points and at least 4 underlined keywords."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड महा-सूत्र: SST कोड 111 (95+ लक्ष्य)",
    "heading_en": "Blackboard Master Formula: SST Code 111 (95+ Target)",
    "points_hi": [
      "कुल 100 = 80 लिखित (40 OMR + 40 Subjective) + 20 प्रैक्टिकल | समय: 2 घंटे 45 मिनट",
      "इतिहास 20 + भूगोल 20 + राजनीति 17 + अर्थशास्त्र 17 + आपदा प्रबंधन 6 = 80 अंक",
      "तिथि जोड़े: 1917 (चम्पारण+रूस) | 1952 (NDC+पटना निगम) | 1992 (73वाँ+ताड़ी+रियो)",
      "उत्तर शैली: 40 सटीक OMR + बिंदुवार 2M/4M + मुख्य तिथियों/नामों का रेखांकन"
    ],
    "points_en": [
      "Total 100 = 80 Theory (40 OMR + 40 Subjective) + 20 Internal | 2h 45m",
      "History 20 + Geography 20 + Civics 17 + Economics 17 + Disaster 6 = 80 Marks",
      "Year pairs: 1917 (Champaran+Russia) | 1952 (NDC+Patna Corp) | 1992 (73rd+Rio)",
      "Style: Exactly 40 sure OMRs + bulleted 2M/4M + underlined key facts"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "ऑल-5-बुक रिले क्विज़: \"कौन बनेगा SST टॉपर?\" (शून्य खर्च)",
    "title_en": "All-5-Book Relay Quiz: \"Who Will Top SST?\" (Zero Cost)",
    "materials_hi": "केवल चॉक, ब्लैकबोर्ड स्कोर तालिका और अध्याय के 20 PYQ प्रश्न",
    "materials_en": "Chalk, blackboard scoreboard, and 20 cross-book PYQs",
    "steps_hi": "कक्षा की 5 पंक्तियों को 5 पुस्तकों (इतिहास, भूगोल, राजनीति, अर्थशास्त्र, आपदा) का नाम दें। हर दौर में एक पंक्ति से 1 तिथि या बिहार-तथ्य पूछा जाए; सही उत्तर पर +2 अंक और पास करने पर बोनस +1 अंक।",
    "steps_en": "Name 5 rows after the 5 SST books. Each round fires one chronology or Bihar-landmark PYQ (+2 direct, +1 pass bonus) to energize full-class revision."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "1815 से 2015 की 12 स्वर्ण तिथियाँ और बिहार के 5 प्रमुख औद्योगिक/भौगोलिक केंद्र (जमालपुर, बरौनी, कहलगाँव, काँवर झील, राजगीर) साफ-साफ लिखकर याद करें।",
    "task_en": "Write and memorize the 12 golden dates (1815–2015) and 5 Bihar geography hubs."
  },
  {
    "level": "BOARD",
    "task_hi": "पाँचों पुस्तकों से 1-1 लघु उत्तरीय (कुल 5 × 2 = 10 अंक) का 25 मिनट में समयबद्ध अभ्यास लिखें।",
    "task_en": "Complete a timed 25-minute writing drill of 5 short answers (1 from each SST book)."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पूरे 80-अंक ब्लूप्रिंट के अनुसार अपना व्यक्तिगत \"अंतिम 7 दिन का SST रिवीजन टाइमटेबल\" तैयार करें।",
    "task_en": "Create a personalized 7-day final BSEB SST revision timetable weighted by the 80-mark blueprint."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि आपदा प्रबंधन से भी 4-अंकीय दीर्घ उत्तरीय प्रश्न आता है और उसी में अनावश्यक लंबे निबंध रटते हैं।",
    "misconception_en": "Students waste time memorizing 5-page essays for Disaster Management.",
    "correction_hi": "ब्लूप्रिंट दिखाकर स्पष्ट करें कि आपदा प्रबंधन से केवल **MCQ (~2 अंक) और 2-अंकीय लघु उत्तरीय (2 × 2 = 4 अंक)** पूछे जाते हैं!",
    "correction_en": "Show the official blueprint: Disaster Management carries ONLY **MCQs (~2M) and two 2-mark short answers (4M)**!"
  },
  {
    "misconception_hi": "छात्र मानते हैं कि OMR में 40 से ज्यादा गोले भरने पर बोर्ड सबसे सही 40 चुन लेता है।",
    "misconception_en": "Students believe shading 50 OMR bubbles lets BSEB pick their best 40.",
    "correction_hi": "कड़ी चेतावनी दें: OMR स्कैनर **केवल शुरुआती 40 रंगे गए प्रश्नों** को ही गिनता है, चाहे बाद वाले 10 सही क्यों न हों!",
    "correction_en": "Warn firmly: OMR scanners grade **strictly the first 40 shaded bubbles**, ignoring any answers beyond 40!"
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
    '10000015-0014-4000-8000-000000000001', 'bseb-10-sst', 'bseb-10-sst-ch14', '80-अंक परीक्षा ब्लूप्रिंट', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'बिहार बोर्ड कक्षा 10 सामाजिक विज्ञान (कोड 111) में पाँचों पुस्तकों का अंक विभाजन क्या है?',
    'What is the exact 80-mark theory weightage across all 5 books in BSEB Class 10 SST (Code 111)?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "इतिहास · भूगोल · राजनीति विज्ञान · अर्थशास्त्र · आपदा प्रबंधन + प्रैक्टिकल — कुल 100 अंक कैसे बनते हैं?",
  "front_en": "Break down the 100 marks across all 5 SST books plus internal assessment.",
  "back_hi": "इतिहास: 20 · भूगोल: 20 · राजनीति: 17 · अर्थशास्त्र: 17 · आपदा प्रबंधन: 6 (कुल लिखित = 80: 40 OMR + 40 Subjective) + 20 आंतरिक प्रैक्टिकल = 100 अंक।",
  "back_en": "History 20 + Geography 20 + Civics 17 + Economics 17 + Disaster Mgmt 6 = 80 Theory (40 OMR + 40 Subjective) + 20 Internal = 100 Marks.",
  "pronunciation_hi": "इ-ति-हा-स · भू-गो-ल · रा-ज-नी-ति · अ-र्थ-शा-स्त्र · आ-प-दा प्र-बं-ध-न",
  "mnemonic_hi": "नंबर कोड याद रखें: 20 - 20 - 17 - 17 - 6 = 80 (+ 20 स्कूल = 100)!",
  "mnemonic_en": "Easy numeric code: 20 + 20 + 17 + 17 + 6 = 80 (+ 20 internal = 100)!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000002', 'bseb-10-sst', 'bseb-10-sst-ch14', 'स्वर्ण तिथि जोड़े (5 पुस्तकें)', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '1917, 1952 और 1992 — इन तीन वर्षों से जुड़े प्रमुख ऐतिहासिक/संवैधानिक जोड़े कौन-से हैं?',
    'Recall the high-yield cross-book pairs linked to 1917, 1952, and 1992.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1917 (2 घटनाएँ) · 1952 (2 संस्थाएँ) · 1992 (3 ऐतिहासिक मील के पत्थर) — तुरंत बताएँ!",
  "front_en": "Name the multi-book events for 1917 (2), 1952 (2), and 1992 (3)!",
  "back_hi": "1917: चम्पारण सत्याग्रह (बिहार) + रूसी बोल्शेविक क्रांति | 1952: NDC + पटना नगर निगम | 1992: 73वाँ-74वाँ संशोधन + ताड़ी विरोधी (आंध्र) + रियो पृथ्वी सम्मेलन।",
  "back_en": "1917: Champaran + Bolshevik Revolution | 1952: NDC + Patna Municipal Corp | 1992: 73rd/74th Amendments + Anti-Arrack + Rio Earth Summit.",
  "pronunciation_hi": "च-म्पा-र-ण · बो-ल्शे-वि-क · रि-यो स-म्मे-ल-न",
  "mnemonic_hi": "एक तिथि, अनेक उत्तर: 1917 (2) · 1952 (2) · 1992 (3) = 7 पक्के OMR!",
  "mnemonic_en": "3 years unlock 7 guaranteed OMR facts across all 5 books!"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000003', 'bseb-10-sst', 'bseb-10-sst-ch14', 'ऑल-5-बुक महा-मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2025',
    'पाँचों पुस्तकों के प्रमुख विषय/स्थान (स्तंभ A) को सही उत्तर (स्तंभ B) से मिलाएँ:',
    'Match key landmarks/institutions from all 5 books in Column A with Column B:',
    NULL, NULL,
    'अंकोरवाट कम्बोडिया में, जमालपुर रेल वर्कशॉप, RBI 1935 और काँवर झील बेगूसराय में है।', 'Angkor Wat in Cambodia, Jamalpur railway workshop, RBI 1935, Kanwar Lake in Begusarai.',
    'अंकोरवाट -> कम्बोडिया, काँवर झील -> बेगूसराय (बिहार), रेल वर्कशॉप -> जमालपुर (बिहार), केंद्रीय बैंक -> RBI (1935)।', 'Angkor Wat -> Cambodia; Kanwar Lake -> Begusarai; Rail Workshop -> Jamalpur; Central Bank -> RBI (1935).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "ऑल-5-बुक सही जोड़े मिलाएँ",
  "instruction_en": "Match these cross-book BSEB high-yield facts accurately",
  "pairs": [
    {
      "id": "sst14-m1",
      "left_hi": "अंकोरवाट का मंदिर (इतिहास)",
      "left_en": "Angkor Wat Temple (History)",
      "right_hi": "कम्बोडिया",
      "right_en": "Cambodia"
    },
    {
      "id": "sst14-m2",
      "left_hi": "काँवर झील पक्षी विहार (भूगोल)",
      "left_en": "Kanwar Lake Sanctuary (Geo)",
      "right_hi": "बेगूसराय जिला (बिहार)",
      "right_en": "Begusarai District (Bihar)"
    },
    {
      "id": "sst14-m3",
      "left_hi": "बिहार का रेल वर्कशॉप (भूगोल)",
      "left_en": "Bihar Railway Workshop (Geo)",
      "right_hi": "जमालपुर (मुंगेर)",
      "right_en": "Jamalpur (Munger)"
    },
    {
      "id": "sst14-m4",
      "left_hi": "भारत का केंद्रीय बैंक (अर्थशास्त्र)",
      "left_en": "Central Bank of India (Eco)",
      "right_hi": "रिजर्व बैंक ऑफ इंडिया (1935)",
      "right_en": "Reserve Bank of India (1935)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000004', 'bseb-10-sst', 'bseb-10-sst-ch14', 'नेहरू जी बाँध कथन', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2024',
    'पं. जवाहरलाल नेहरू का बहुउद्देशीय नदी-घाटी परियोजनाओं पर प्रसिद्ध कथन सजाएँ:',
    'Assemble Pt. Jawaharlal Nehru’s famous statement on India’s multipurpose dams:',
    NULL, NULL,
    '"पं. जवाहरलाल नेहरू ने" से शुरू करके "भारत का मंदिर कहा था" पर समाप्त करें।', 'Start with Pt. Jawaharlal Nehru and end with "भारत का मंदिर कहा था".',
    'पं. जवाहरलाल नेहरू ने देश के बाँधों को आधुनिक भारत का मंदिर कहा था।', 'Pt. Jawaharlal Nehru called the country’s dams the temples of modern India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बाँधों पर पं. नेहरू का प्रसिद्ध बोर्ड कथन सजाएँ",
  "prompt_en": "Order Nehru’s famous quote on multipurpose river dams",
  "grammar_formula": "वक्ता (पं. नेहरू) + विषय (देश के बाँधों को) + उपमा (आधुनिक भारत का मंदिर)",
  "tokens": [
    "पं. जवाहरलाल नेहरू ने",
    "देश के बाँधों को",
    "आधुनिक भारत का",
    "मंदिर",
    "कहा था"
  ],
  "distractors": [
    "महात्मा गाँधी ने",
    "बाजार"
  ],
  "correct_sentence": "पं. जवाहरलाल नेहरू ने देश के बाँधों को आधुनिक भारत का मंदिर कहा था",
  "pronunciation_hi": "पं. ज-वा-ह-र-ला-ल ने-ह-रू ने दे-श के बाँ-धों को आ-धु-नि-क भा-र-त का मं-दि-र क-हा था"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000005', 'bseb-10-sst', 'bseb-10-sst-ch14', '1917 चम्पारण सत्याग्रह वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2025',
    'चम्पारण सत्याग्रह (1917) पर सटीक बोर्ड तथ्य वाक्य क्रमबद्ध करें:',
    'Assemble the board fact sentence on the 1917 Champaran Satyagraha in Bihar:',
    NULL, NULL,
    'महात्मा गाँधी + 1917 + बिहार के चम्पारण + तिनकठिया प्रणाली समाप्त की।', 'Connect Mahatma Gandhi, 1917, Champaran in Bihar, and ending the Tinkathia system.',
    'महात्मा गाँधी ने 1917 में बिहार के चम्पारण से तिनकठिया प्रणाली समाप्त की।', 'Mahatma Gandhi abolished the Tinkathia system from Champaran, Bihar in 1917.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "1917 चम्पारण सत्याग्रह का ऐतिहासिक वाक्य सजाएँ",
  "prompt_en": "Construct the exact board sentence on the 1917 Champaran Satyagraha",
  "grammar_formula": "नेता + वर्ष (1917) + स्थान (बिहार के चम्पारण) + उपलब्धि (तिनकठिया प्रणाली समाप्त की)",
  "tokens": [
    "महात्मा गाँधी ने",
    "1917 में",
    "बिहार के चम्पारण से",
    "तिनकठिया प्रणाली",
    "समाप्त की"
  ],
  "distractors": [
    "1930 में",
    "स्थायी बंदोबस्त"
  ],
  "correct_sentence": "महात्मा गाँधी ने 1917 में बिहार के चम्पारण से तिनकठिया प्रणाली समाप्त की",
  "pronunciation_hi": "म-हा-त्मा गाँ-धी ने उ-न्नी-स सौ स-त्र-ह में च-म्पा-र-ण से ति-न-क-ठि-या प्र-णा-ली स-मा-प्त की"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000006', 'bseb-10-sst', 'bseb-10-sst-ch14', 'परीक्षा हॉल OMR व समय रणनीति प्रयोगशाला', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'बिहार बोर्ड सामाजिक विज्ञान परीक्षा हॉल में आपके सामने 80 OMR प्रश्न हैं (40 करने हैं) और कुल समय 2 घंटे 45 मिनट है। 95+ अंक लाने के लिए सबसे समझदारी भरी रणनीति क्या है?',
    'In the BSEB SST exam hall with 80 OMR choices (attempt 40) and 2h 45m total time, what is the smartest topper strategy to score 95+?',
    NULL, NULL,
    'प्रथम 40 OMR नियम और सभी 5 पुस्तकों के संतुलित समय-प्रबंधन वाला विकल्प चुनें।', 'Choose the strategy respecting the strict "first 40 OMR" rule and balanced timing across Section B.',
    '40 सबसे पक्के OMR गोले (40 से अधिक कभी नहीं!) 40 मिनट में साफ भरना और फिर सभी 5 पुस्तकों के निर्धारित 12 लघु + 4 दीर्घ प्रश्न बिंदुवार व रेखांकित कर समय पर पूरा करना ही 95+ का अचूक मार्ग है।', 'Shading exactly your 40 surest OMR bubbles cleanly in 40 mins and then answering all required 12 short + 4 long questions in structured points with 15 mins left for review secures 95+.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB परीक्षा हॉल रणनीति: 80-अंक लिखित पेपर मास्टर प्लान",
  "scene_title_en": "BSEB Exam Hall Lab: 80-Mark Paper Master Strategy",
  "prompt_hi": "95+ अंक सुनिश्चित करने वाली सर्वोत्तम परीक्षा रणनीति चुनें:",
  "prompt_en": "Select the optimal exam-hall strategy for scoring 95+ in BSEB SST:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "List",
      "label_hi": "सुरक्षा के लिए OMR में 80 में से 60 गोले भर देना ताकि बोर्ड सही वाले 40 चुन ले",
      "label_en": "Shade 60 out of 80 OMR bubbles hoping the board picks the best 40"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल इतिहास के दोनों 4-अंकीय दीर्घ प्रश्न हल कर देना और अर्थशास्त्र का दीर्घ छोड़ देना",
      "label_en": "Answer both 4M History questions and skip the Economics 4M question"
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "पहले 2 घंटे केवल एक 4-अंकीय निबंध लिखने में लगाना और बाकी प्रश्न छोड़ देना",
      "label_en": "Spend 2 hours writing one massive essay and leave remaining sections unfinished"
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "40 मिनट में ठीक 40 सबसे पक्के OMR भरना, फिर पाँचों पुस्तकों के निर्धारित 12 लघु + 4 दीर्घ बिंदुवार व रेखांकित कर हल करना और अंतिम 15 मिनट जाँच के लिए रखना",
      "label_en": "Shade exactly 40 surest OMR bubbles in 40 mins, complete all required 12 short + 4 long answers in structured underlined points, and reserve 15 mins for review"
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000007', 'bseb-10-sst', 'bseb-10-sst-ch14', 'जलियाँवाला बाग तिथि MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'जलियाँवाला बाग हत्याकांड (अमृतसर) किस तिथि को घटित हुआ था?',
    'On which exact date did the Jallianwala Bagh Massacre take place in Amritsar?',
    $json$[{"key":"A","text_hi":"6 अप्रैल 1919","text_en":"6 April 1919"},{"key":"B","text_hi":"9 अप्रैल 1919","text_en":"9 April 1919"},{"key":"C","text_hi":"13 अप्रैल 1919","text_en":"13 April 1919"},{"key":"D","text_hi":"1 मई 1919","text_en":"1 May 1919"}]$json$::jsonb, 'C',
    'बैसाखी के दिन जनरल डायर ने निहत्थी सभा पर गोली चलवाई थी।', 'Occurred on Baisakhi day in April 1919.',
    'जलियाँवाला बाग हत्याकांड 13 अप्रैल 1919 को अमृतसर में हुआ था।', 'The Jallianwala Bagh Massacre took place on 13 April 1919.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000008', 'bseb-10-sst', 'bseb-10-sst-ch14', 'अंकोरवाट मंदिर MCQ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'विश्व-प्रसिद्ध "अंकोरवाट का मंदिर" किस देश में स्थित है?',
    'In which country is the world-famous "Angkor Wat Temple" situated?',
    $json$[{"key":"A","text_hi":"वियतनाम","text_en":"Vietnam"},{"key":"B","text_hi":"लाओस","text_en":"Laos"},{"key":"C","text_hi":"थाईलैंड","text_en":"Thailand"},{"key":"D","text_hi":"कम्बोडिया","text_en":"Cambodia"}]$json$::jsonb, 'D',
    '12वीं सदी में राजा सूर्यवर्मन द्वितीय ने इस विशाल विष्णु मंदिर का निर्माण कराया था।', 'Built in the 12th century by King Suryavarman II.',
    'अंकोरवाट का मंदिर कम्बोडिया में स्थित है।', 'Angkor Wat is located in Cambodia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000009', 'bseb-10-sst', 'bseb-10-sst-ch14', 'काली मृदा (रेगुर) MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'कपास की खेती के लिए सर्वोत्तम "काली मृदा" का दूसरा नाम क्या है?',
    'What is the other widely used name for "Black Soil", ideal for cotton?',
    $json$[{"key":"A","text_hi":"रेगुर मृदा","text_en":"Regur Soil"},{"key":"B","text_hi":"बलुई मृदा","text_en":"Sandy Soil"},{"key":"C","text_hi":"लाल मृदा","text_en":"Red Soil"},{"key":"D","text_hi":"पर्वतीय मृदा","text_en":"Mountain Soil"}]$json$::jsonb, 'A',
    'महाराष्ट्र व गुजरात की लावा निर्मित कपासी मिट्टी का पारंपरिक नाम।', 'Traditional name of lava-derived cotton soil of the Deccan.',
    'काली मृदा को "रेगुर मृदा" (या काली कपासी मृदा) के नाम से भी जाना जाता है।', 'Black Soil is also known as Regur Soil.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000010', 'bseb-10-sst', 'bseb-10-sst-ch14', 'बिहार काँवर झील MCQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'प्रसिद्ध "काँवर झील" बिहार के किस जिले में स्थित है?',
    'In which district of Bihar is the famous "Kanwar Lake" situated?',
    $json$[{"key":"A","text_hi":"दरभंगा जिला","text_en":"Darbhanga district"},{"key":"B","text_hi":"बेगूसराय जिला","text_en":"Begusarai district"},{"key":"C","text_hi":"भागलपुर जिला","text_en":"Bhagalpur district"},{"key":"D","text_hi":"मुजफ्फरपुर जिला","text_en":"Muzaffarpur district"}]$json$::jsonb, 'B',
    'उसी जिले में स्थित है जहाँ बरौनी तेल शोधक कारखाना है।', 'Located in the same district as the Barauni Oil Refinery.',
    'काँवर झील पक्षी विहार बिहार के बेगूसराय जिले में स्थित है।', 'Kanwar Lake is located in Begusarai district of Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000011', 'bseb-10-sst', 'bseb-10-sst-ch14', 'सोपानी कृषि MCQ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"सोपानी कृषि (सीढ़ीनुमा खेती)" भारत के किस राज्य में सर्वाधिक प्रचलित है?',
    'In which Indian state is "Terrace Farming (Sopani Krishi)" most widely practiced?',
    $json$[{"key":"A","text_hi":"हरियाणा","text_en":"Haryana"},{"key":"B","text_hi":"पंजाब","text_en":"Punjab"},{"key":"C","text_hi":"उत्तराखंड","text_en":"Uttarakhand"},{"key":"D","text_hi":"बिहार का मैदानी क्षेत्र","text_en":"Plains of Bihar"}]$json$::jsonb, 'C',
    'पहाड़ी ढलानों पर मृदा अपरदन रोकने हेतु की जाने वाली खेती।', 'Practiced on Himalayan mountain slopes to curb soil erosion.',
    'सोपानी कृषि पहाड़ी राज्य उत्तराखंड में प्रचलित है।', 'Terrace farming is widely practiced in the hilly state of Uttarakhand.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000012', 'bseb-10-sst', 'bseb-10-sst-ch14', 'Exam Pool: हिन्द-चीन प्रथम व्यापारी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'हिन्द-चीन (Indo-China) पहुँचने वाले प्रथम यूरोपीय व्यापारी कौन थे?',
    'Who were the first European traders to reach Indo-China?',
    $json$[{"key":"A","text_hi":"पुर्तगाली","text_en":"Portuguese"},{"key":"B","text_hi":"अंग्रेज","text_en":"British"},{"key":"C","text_hi":"फ्रांसीसी","text_en":"French"},{"key":"D","text_hi":"डच","text_en":"Dutch"}]$json$::jsonb, 'A',
    'भारत में भी वास्को डी गामा (1498) के साथ सबसे पहले यही यूरोपीय पहुँचे थे।', 'Same European pioneers who reached India first via Vasco da Gama.',
    'हिन्द-चीन पहुँचने वाले प्रथम व्यापारी पुर्तगाली थे।', 'The Portuguese were the first European traders to reach Indo-China.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000013', 'bseb-10-sst', 'bseb-10-sst-ch14', 'Exam Pool: बिहार रेल वर्कशॉप', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'बिहार का प्रसिद्ध एवं प्राचीनतम रेलवे वर्कशॉप कहाँ स्थित है?',
    'Where is Bihar’s famous and oldest railway workshop located?',
    $json$[{"key":"A","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"B","text_hi":"जमालपुर","text_en":"Jamalpur"},{"key":"C","text_hi":"दरभंगा","text_en":"Darbhanga"},{"key":"D","text_hi":"आरा","text_en":"Arrah"}]$json$::jsonb, 'B',
    'मुंगेर जिले में 1862 में स्थापित एशिया का ऐतिहासिक रेल कारखाना।', 'Historic 1862 railway workshop in Munger district.',
    'बिहार में रेलवे वर्कशॉप जमालपुर (मुंगेर) में स्थित है।', 'Bihar’s famous railway workshop is located at Jamalpur (Munger).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000014', 'bseb-10-sst', 'bseb-10-sst-ch14', 'Exam Pool: BSEB ब्लूप्रिंट आपदा प्रबंधन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'बिहार बोर्ड कक्षा 10 सामाजिक विज्ञान की 80-अंकीय लिखित परीक्षा में किस पुस्तक से केवल वस्तुनिष्ठ व लघु उत्तरीय (2M) पूछे जाते हैं, दीर्घ उत्तरीय (4M) नहीं?',
    'In the 80-mark BSEB Class 10 SST theory exam, which book carries only MCQs and 2M short questions (no 4M long question)?',
    $json$[{"key":"A","text_hi":"इतिहास","text_en":"History"},{"key":"B","text_hi":"राजनीति विज्ञान","text_en":"Civics"},{"key":"C","text_hi":"अर्थशास्त्र","text_en":"Economics"},{"key":"D","text_hi":"आपदा प्रबंधन","text_en":"Disaster Management"}]$json$::jsonb, 'D',
    'भूगोल का खण्ड-ख जो कुल 6 अंकों का होता है (2 अंक OMR + 4 अंक लघु उत्तरीय)।', 'Part-B of Geography carrying 6 total marks (2M OMR + two 2M short answers).',
    'आपदा प्रबंधन से केवल वस्तुनिष्ठ और 2-अंकीय लघु उत्तरीय प्रश्न पूछे जाते हैं; दीर्घ उत्तरीय नहीं।', 'Disaster Management has no 4M long question in the official BSEB blueprint.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000015', 'bseb-10-sst', 'bseb-10-sst-ch14', 'लघु उत्तरीय: चम्पारण सत्याग्रह 1917 (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2025',
    'बिहार के इतिहास में 1917 के चम्पारण सत्याग्रह का क्या महत्व है? संक्षेप में लिखें।',
    'Briefly explain the significance of the 1917 Champaran Satyagraha in the history of Bihar and India.',
    NULL, NULL,
    'राजकुमार शुक्ल का आमंत्रण, तिनकठिया प्रणाली (3/20 नील खेती) और भारत में गाँधीजी का प्रथम सफल सत्याग्रह लिखें।', 'Include Rajkumar Shukla, Tinkathia system (3/20 indigo), and Gandhi’s first successful Satyagraha in India.',
    NULL, NULL,
    'बिहार के किसान नेता **राजकुमार शुक्ल** के अनुरोध पर महात्मा गाँधी अप्रैल **1917** में चम्पारण पहुँचे और अंग्रेज नील बागान मालिकों की शोषणकारी **तिनकठिया प्रणाली** (प्रति बीघा 3 कट्ठे पर अनिवार्य नील खेती) के विरुद्ध अहिंसक आंदोलन चलाया।
1. **भारत में प्रथम सफल सत्याग्रह:** इस आंदोलन ने सिद्ध किया कि सत्य व अहिंसा के बल पर ब्रिटिश सत्ता को झुकाया जा सकता है।
2. **किसानों की मुक्ति:** सरकार ने चम्पारण एग्रेरियन एक्ट पारित कर तिनकठिया प्रणाली को हमेशा के लिए समाप्त कर दिया।', 'At the request of Bihar peasant leader **Rajkumar Shukla**, Mahatma Gandhi arrived in Champaran in April **1917** to challenge the oppressive **Tinkathia system** (mandatory indigo cultivation on 3/20th of land).
1. **First Successful Satyagraha in India:** Proved the power of non-violent mass resistance.
2. **Peasant Relief:** Forced the colonial government to pass the Champaran Agrarian Act abolishing Tinkathia permanently.',
    $json$[{"cue_hi":"1917 · आमंत्रण: राजकुमार शुक्ल · विरोध: तिनकठिया प्रणाली (3/20 नील)","cue_en":"1917 · Rajkumar Shukla · Tinkathia system"},{"cue_hi":"भारत में गाँधीजी का प्रथम सफल अहिंसक सत्याग्रह","cue_en":"Gandhi’s first successful Satyagraha in India"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"1917 चम्पारण, राजकुमार शुक्ल व तिनकठिया प्रणाली का सटीक उल्लेख","criterion_en":"Mentions 1917, Rajkumar Shukla, and Tinkathia system"},{"step_no":2,"marks":1,"criterion_hi":"भारत के प्रथम सफल सत्याग्रह व तिनकठिया समाप्ति के महत्व पर","criterion_en":"Explains historical significance & abolition of Tinkathia"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000015-0014-4000-8000-000000000016', 'bseb-10-sst', 'bseb-10-sst-ch14', 'दीर्घ उत्तरीय: बिहार समग्र विकास व 5-पुस्तक समन्वय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'बिहार के सामाजिक, राजनीतिक, आर्थिक एवं भौगोलिक पुनरुत्थान में पंचायती राज, कृषि-उद्योग, स्वयं सहायता समूह और आपदा प्रबंधन की भूमिका का समन्वित मूल्यांकन करें।',
    'Present an integrated evaluation of how Panchayati Raj, agro-industries, Self-Help Groups, and Disaster Management together drive Bihar’s comprehensive revival.',
    NULL, NULL,
    'चार स्पष्ट आयामों (राजनीति: 50% महिला आरक्षण, अर्थशास्त्र: जीविका/मखाना-लीची, भूगोल: बरौनी/कहलगाँव/कृषि, आपदा: कोसी/भूकम्परोधी भवन) को जोड़कर लिखें।', 'Synthesize 4 pillars: Civics (50% women Panchayats), Economics (JEEViKA/agro-processing), Geography (fertile plains/power), and Disaster Mgmt (flood/seismic resilience).',
    NULL, NULL,
    'डॉ. ए.पी.जे. अब्दुल कलाम के शब्दों में *"बिहार के विकास के बिना भारत का विकास संभव नहीं है।"* बिहार के समग्र पुनरुत्थान में चारों प्रमुख स्तंभों की समन्वित भूमिका निम्नलिखित है:

1. **राजनीतिक सशक्तिकरण (पंचायती राज व ग्राम कचहरी):** बिहार पंचायती राज अधिनियम **2006** द्वारा महिलाओं को **50% आरक्षण** तथा **ग्राम कचहरी (सरपंच)** से जमीनी लोकतंत्र और सस्ता स्थानीय न्याय मजबूत हुआ है।
2. **आर्थिक आत्मनिर्भरता (जीविका SHG व कृषि-उद्योग):** बिहार के पास उपजाऊ गंगा का मैदान है। मखाना, लीची, मक्का व डेयरी आधारित खाद्य प्रसंस्करण उद्योग, **नाबार्ड/बैंकिंग विस्तार** तथा **स्वयं सहायता समूह (जीविका)** ने ग्रामीण महिलाओं को महाजनी शोषण से मुक्त कर स्वरोजगार से जोड़ा है।
3. **भौगोलिक व आधारिक संरचना विकास:** बरौनी (रिफाइनरी/खाद), जमालपुर (रेल वर्कशॉप), कहलगाँव-काँटी-बाढ़ (विद्युत उत्पादन), सड़कों के जाल और बोधगया-राजगीर-नालंदा पर्यटन सर्किट से सेवा क्षेत्र में तीव्र वृद्धि हुई है।
4. **आपदा प्रबंधन व सतत सुरक्षा:** उत्तरी बिहार की कोसी बाढ़ हेतु तटबंध व पूर्व चेतावनी, दक्षिणी बिहार के सुखाड़ हेतु वर्षा जल संचयन व आहर-पइन तथा भूकम्प ज़ोन V के लिए **आयताकार भूकम्परोधी भवन** व NDRF/SDRF की तैयारी विकास को टिकाऊ बनाती है।', 'As Dr. A.P.J. Abdul Kalam affirmed, *"India’s development is impossible without Bihar’s development."* Four interconnected pillars drive Bihar’s holistic transformation:

1. **Democratic Empowerment (Panchayati Raj):** The **2006 Bihar Act** pioneering **50% women reservation** and **Gram Kachahari (Sarpanch)** has brought inclusive governance and affordable justice to every village.
2. **Economic Self-Reliance (SHGs & Agro-Industry):** Leveraging fertile plains for makhana, litchi, maize, and dairy processing alongside **JEEViKA Self-Help Groups** and formal banking frees rural families from informal debt.
3. **Geographical & Infrastructure Strength:** Industrial and energy hubs like **Barauni, Jamalpur, and Kahalgaon**, improved highways, and heritage tourism (Bodh Gaya, Rajgir, Nalanda) accelerate service-sector jobs.
4. **Disaster Resilience & Sustainability:** Embankment strengthening and early flood warning for North Bihar, rainwater harvesting/Ahar-Pyne for South Bihar droughts, and **rectangular earthquake-resistant construction** in Seismic Zone V protect long-term progress.',
    $json$[{"cue_hi":"1. राजनीति: 2006 अधिनियम (50% महिला आरक्षण, ग्राम कचहरी)","cue_en":"1. Civics: 2006 Act (50% women quota, Gram Kachahari)"},{"cue_hi":"2. अर्थशास्त्र: जीविका SHG, बैंकिंग व मखाना-लीची कृषि उद्योग","cue_en":"2. Economics: JEEViKA SHG & agro-processing"},{"cue_hi":"3. भूगोल: बरौनी, जमालपुर, कहलगाँव व बोधगया-नालंदा पर्यटन","cue_en":"3. Geography: Barauni, Jamalpur, Kahalgaon & tourism"},{"cue_hi":"4. आपदा: कोसी बाढ़ प्रबंधन, आहर-पइन सुखाड़ बचाव व ज़ोन V आयताकार भवन","cue_en":"4. Disaster: Flood, drought & Zone V seismic safety"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बिहार पुनरुत्थान की भूमिका व डॉ. कलाम संदर्भ","criterion_en":"Strong framing introduction with Dr. Kalam quote"},{"step_no":2,"marks":1.5,"criterion_hi":"पंचायती राज (50% महिला आरक्षण/ग्राम कचहरी) व आर्थिक स्तंभ (SHG/कृषि-उद्योग)","criterion_en":"Covers Civics (Panchayats) and Economics (SHG/agro-industry)"},{"step_no":3,"marks":1.5,"criterion_hi":"भौगोलिक आधारिक संरचना (बरौनी/जमालपुर/पर्यटन) व आपदा प्रबंधन उपाय","criterion_en":"Integrates Bihar geography hubs and disaster resilience"},{"step_no":4,"marks":1,"criterion_hi":"सतत एवं समावेशी बिहार पर संतुलित निष्कर्ष","criterion_en":"Cohesive conclusion tying all four pillars together"}]$json$::jsonb,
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
