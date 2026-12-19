-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Non-Hindi / अहिन्दी (SIL Code 106) — किसलय भाग-2 + व्याकरण एवं रचना
-- Subject ID: bseb-9-sil-nhi (BSEB Code 106)
-- Covers: ALL 22 official SCERT Kislay Part-2 lessons (Ch 1–8) + Complete Class 9 Grammar (Ch 9) + Composition & Annual Blueprint (Ch 10)
-- Total: 10 Chapters, 10 Chapter Notes (60 Visual Sections), 10 Lesson Plans, 200 Questions (160 PRACTICE + 40 EXAM_ONLY)
-- Deterministic UUID Namespace: 10000026-0001..0010-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-sil-nhi-ch1', 'bseb-9-sil-nhi', 1, 'Manav Bano (Shivmangal Singh Suman) & Nachiketa (Kathopanishad Tale)', 'मानव बनो (कविता — शिवमंगल सिंह सुमन) एवं नचिकेता (कथा — कठोपनिषद्)', 'Opens Bihar Board Class 9 Non-Hindi (Kislay Part-2) with Shivmangal Singh Suman’s fiery motivational poem "Manav Bano" urging self-reliance, resilience, and constructive sacrifice, paired with the timeless Kathopanishad story "Nachiketa" celebrating truth, filial devotion, patience, and fearless quest for self-knowledge.', 'बिहार बोर्ड कक्षा 9 अहिन्दी (किसलय भाग-2) के प्रारंभिक दो प्रेरक पाठों का संपूर्ण अध्ययन — शिवमंगल सिंह सुमन की ओजस्वी कविता "मानव बनो" (स्वावलंबन, साहस, हाथ न फैलाना व धरा को उर्वरा बनाना) तथा कठोपनिषद् पर आधारित कथा "नचिकेता" (महर्षि वाजश्रवा का सर्वमेध यज्ञ, सत्यनिष्ठा, पितृभक्ति और यमराज से प्राप्त तीन वरदान व आत्मज्ञान)।', 10, 28, true),
  ('bseb-9-sil-nhi-ch2', 'bseb-9-sil-nhi', 2, 'Pushp Ki Abhilasha (Makhanlal Chaturvedi) & Dani Ped (Shel Silverstein)', 'पुष्प की अभिलाषा (कविता — माखनलाल चतुर्वेदी) एवं दानी पेड़ (कहानी — शैल सिल्वरस्टीन)', 'Pairs Makhanlal Chaturvedi’s iconic patriotic poem "Pushp Ki Abhilasha" (where a humble flower rejects royal garlands and divine altars to lie beneath the footsteps of freedom fighters) with Shel Silverstein’s deeply moving story "Dani Ped" (The Giving Tree) celebrating unconditional love, nature’s generosity, and gratitude.', 'किसलय भाग-2 के दो अत्यंत भावपूर्ण पाठों का संयुक्त अध्ययन — "एक भारतीय आत्मा" माखनलाल चतुर्वेदी की अमर देशभक्ति कविता "पुष्प की अभिलाषा" (सुरबाला, प्रेमी-माला, सम्राट व देवों के बजाय मातृभूमि के वीरों के पथ पर बिछने की इच्छा) तथा शैल सिल्वरस्टीन की विश्वप्रसिद्ध कहानी "दानी पेड़" (सेब के पेड़ का बालक के लिए फल, शाखाएँ, तना और ठूँठ तक समर्पित कर देने का निस्वार्थ त्याग)।', 10, 28, true),
  ('bseb-9-sil-nhi-ch3', 'bseb-9-sil-nhi', 3, 'Veer Kunwar Singh (Bihar Pride Biography) & Ganga Stuti (Mahakavi Vidyapati)', 'वीर कुँवर सिंह (जीवनी — बिहार गौरव) एवं गंगा स्तुति (कविता — महाकवि विद्यापति)', 'Celebrates two crowning icons of Bihar’s heritage from Kislay Part-2: Lesson 5 "Veer Kunwar Singh" chronicling the 80-year-old 1857 freedom hero of Jagdishpur (Arrah/Bhojpur), his guerrilla brilliance, communal harmony, and sacrifice of his injured arm to the Ganga; paired with Lesson 6 "Ganga Stuti", Maithil Kokil Mahakavi Vidyapati’s immortal devotional lyric to Mother Ganga.', 'बिहार की गौरवशाली परंपरा के दो अमर रत्नों का संयुक्त अध्ययन — किसलय भाग-2 पाठ 5 "वीर कुँवर सिंह" (जगदीशपुर/भोजपुर के 1857 क्रांति महानायक, 80 वर्ष की आयु में शौर्य, हिंदू-मुस्लिम एकता, गंगा को भुजा समर्पण व 23 अप्रैल 1858 विजयोत्सव) तथा पाठ 6 "गंगा स्तुति" (मिथिला के महाकवि विद्यापति का अमर भक्ति-पद "बड़ सुख सार पाओल तुअ तीरे..." संपूर्ण शब्दार्थ व भावार्थ सहित)।', 10, 28, true),
  ('bseb-9-sil-nhi-ch4', 'bseb-9-sil-nhi', 4, 'Cycle Ki Sawari (Sudarshan), Bachpan Ke Din (Dr. Kalam) & Varsha Bahar (Mukutdhar Pandey)', 'साइकिल की सवारी (सुदर्शन), बचपन के दिन (डॉ. ए.पी.जे. अब्दुल कलाम) एवं वर्षा बहार (मुकुटधर पांडेय)', 'Brings together three delightful lessons of Kislay Part-2: Lesson 7 "Cycle Ki Sawari" (Sudarshan’s hilarious satire on pride and learning to ride a bicycle), Lesson 8 "Bachpan Ke Din" (Dr. A.P.J. Abdul Kalam’s heartwarming Rameswaram memoir of childhood friends, earning his first wages, and secular harmony), and Lesson 9 "Varsha Bahar" (Mukutdhar Pandey’s vibrant monsoon poem).', 'किसलय भाग-2 के तीन रोचक व बहुआयामी पाठों का संयुक्त अध्ययन — पाठ 7 "साइकिल की सवारी" (सुदर्शन का हास्य-व्यंग्य: तिवारी जी, उस्ताद के 20 रुपये, जंभक मलहम और ताँगे की टक्कर), पाठ 8 "बचपन के दिन" (डॉ. ए.पी.जे. अब्दुल कलाम का रामेश्वरम् संस्मरण: जैनुलाबदीन, आशियम्मा, रामानंद शास्त्री, समसुद्दीन व शिवसुब्रह्मण्यम अय्यर) तथा पाठ 9 "वर्षा बहार" (मुकुटधर पांडेय की मनमोहक वर्षा-कविता)।', 10, 30, true),
  ('bseb-9-sil-nhi-ch5', 'bseb-9-sil-nhi', 5, 'Kumbha Ka Atma Balidan, Kabir Ke Dohe (Kabirdas) & Janma-Badha (Sudha)', 'कुंभा का आत्म बलिदान, कबीर के दोहे (संत कबीरदास) एवं जन्म-बाधा (कहानी — सुधा)', 'Unites three morally powerful lessons of Kislay Part-2: Lesson 10 "Kumbha Ka Atma Balidan" (Hada Rajput hero Kumbha laying down his life to defend even a clay replica of his motherland Bundi), Lesson 11 "Kabir Ke Dohe" (Sant Kabirdas’s timeless couplets on time, sweet speech, truth, and humility), and Lesson 12 "Janma-Badha" (Sudha’s moving story of 12-year-old Guddi fighting gender bias for her right to education).', 'किसलय भाग-2 के तीन गहन नैतिक एवं सामाजिक पाठों का संयुक्त अध्ययन — पाठ 10 "कुंभा का आत्म बलिदान" (मेवाड़ के राणा लाखा के नकली बूँदी दुर्ग के अपमान के विरुद्ध हाड़ा राजपूत कुंभा का अमर बलिदान), पाठ 11 "कबीर के दोहे" (संत कबीरदास के कालजयी नीति-दोहे: समय, मीठी वाणी, सत्य, आत्मनिरीक्षण व विनम्रता) तथा पाठ 12 "जन्म-बाधा" (लेखिका सुधा की मर्मस्पर्शी कहानी: 12 वर्षीय गुड्डी का लैंगिक भेदभाव के विरुद्ध शिक्षा-संघर्ष)।', 10, 30, true),
  ('bseb-9-sil-nhi-ch6', 'bseb-9-sil-nhi', 6, 'Shakti Aur Kshama (Dinkar), Himshuk (Shankar) & Aise-Aise (Vishnu Prabhakar)', 'शक्ति और क्षमा (रामधारी सिंह दिनकर), हिमशुक (शंकर) एवं ऐसे-ऐसे (एकांकी — विष्णु प्रभाकर)', 'Unites three unforgettable chapters of Kislay Part-2: Lesson 13 "Shakti Aur Kshama" (Bihar’s Rashtrakavi Ramdhari Singh Dinkar’s stirring Kurukshetra poem proving forgiveness befits only the strong), Lesson 14 "Himshuk" (Shankar’s royal justice tale of the wise parrot Himshuk warning against hasty punishment), and Lesson 15 "Aise-Aise" (Vishnu Prabhakar’s comic one-act play about Mohan’s fake stomach-ache to dodge school homework).', 'किसलय भाग-2 के तीन अत्यंत लोकप्रिय पाठों का संयुक्त अध्ययन — पाठ 13 "शक्ति और क्षमा" (बिहार के राष्ट्रकवि रामधारी सिंह दिनकर की ओजस्वी कविता: भुजंग का गरल, श्रीराम व समुद्र प्रसंग और शक्तिशाली की क्षमा), पाठ 14 "हिमशुक" (लेखक शंकर की न्याय-कथा: अवध के तीन राजकुमार व बुद्धिमान तोते हिमशुक का बलिदान) तथा पाठ 15 "ऐसे-ऐसे" (विष्णु प्रभाकर का हास्य एकांकी: गृहकार्य न करने पर मोहन का पेटदर्द नाटक, वैद्य-डॉक्टर और मास्टर जी का सटीक इलाज)।', 10, 30, true),
  ('bseb-9-sil-nhi-ch7', 'bseb-9-sil-nhi', 7, 'Boodhi Prithvi Ka Dukh (Nirmala Putul), Sona (Mahadevi Verma) & Hiuen Tsang’s India Journey', 'बूढ़ी पृथ्वी का दुख (निर्मला पुतुल), सोना (महादेवी वर्मा) एवं हुएनत्सांग की भारत यात्रा', 'Brings together three deeply sensitive lessons of Kislay Part-2: Lesson 16 "Boodhi Prithvi Ka Dukh" (Nirmala Putul’s moving ecological poem mourning felled trees, weeping rivers, and blasted hills), Lesson 17 "Sona" (Mahadevi Verma’s tender portrait of golden fawn Sona celebrating compassion for animals), and Lesson 18 "Hiuen Tsang Ki Bharat Yatra" (Balinder & Harinder Dhanoa’s travelogue spotlighting 7th-century Chinese scholar Hiuen Tsang and Bihar’s Nalanda University).', 'किसलय भाग-2 के तीन संवेदनशील व ज्ञानवर्धक पाठों का संयुक्त अध्ययन — पाठ 16 "बूढ़ी पृथ्वी का दुख" (निर्मला पुतुल की पर्यावरण-चेतना कविता: कुल्हाड़ियों के भय से पेड़ों की चीत्कार व नदियों का रोना), पाठ 17 "सोना" (महादेवी वर्मा का मर्मस्पर्शी रेखाचित्र: सुनहरी हिरनी सोना, मेरा परिवार व पशु-प्रेम) तथा पाठ 18 "हुएनत्सांग की भारत यात्रा" (बेलिंदर एवं हरिन्दर धनौआ का यात्रा-वृत्तांत: सम्राट हर्षवर्धन, आचार्य शीलभद्र और बिहार का गौरव नालंदा विश्वविद्यालय)।', 10, 30, true),
  ('bseb-9-sil-nhi-ch8', 'bseb-9-sil-nhi', 8, 'Aryabhata (Bihar Scientist), Yashaswini (Baby Rani), Guru Ki Seekh & Samay Ka Mahatva', 'आर्यभट (पाटलिपुत्र वैज्ञानिक जीवनी), यशस्विनी (बेबी रानी), गुरु की सीख एवं समय का महत्व', 'Completes all 22 official chapters of SCERT Kislay Part-2 with four inspiring texts: Lesson 19 "Aryabhata" (Pataliputra/Kusumpur’s immortal mathematician-astronomer who authored Aryabhatiyam, calculated pi, explained Earth’s rotation and eclipses), Lesson 20 "Yashaswini" (Baby Rani’s empowering poem urging women to adorn themselves with knowledge like Teresa, Indira, Kalpana, and Lata), plus wide-reading Lessons 21 "Guru Ki Seekh" and 22 "Samay Ka Mahatva".', 'किसलय भाग-2 के अंतिम चार प्रेरक पाठों का संपूर्ण समापन — पाठ 19 "आर्यभट" (कुसुमपुर/पाटलिपुत्र के महान गणितज्ञ व खगोलशास्त्री, आर्यभटीयम्, शून्य-दशमलव, पृथ्वी का घूर्णन, ग्रहण का विज्ञान व आर्यभट उपग्रह 1975), पाठ 20 "यशस्विनी" (बेबी रानी की नारी-सशक्तिकरण कविता: विद्या से शृंगार, टेरेसा-इंदिरा-कल्पना-लता), तथा पठन पाठ 21 "गुरु की सीख" व पाठ 22 "समय का महत्व"।', 10, 30, true),
  ('bseb-9-sil-nhi-ch9', 'bseb-9-sil-nhi', 9, 'Class 9 Non-Hindi Complete Grammar Mastery (Vyakaran — Code 106)', 'कक्षा 9 अहिन्दी व्याकरण संपूर्ण मास्टरी (वर्ण, शब्द-भेद, संधि, समास, कारक, उपसर्ग-प्रत्यय व वाक्य शुद्धि)', 'Complete, high-scoring Hindi Grammar mastery tailored specifically for BSEB Class 9 Non-Hindi (SIL Code 106) students: Phonetics & articulation places, Noun/Pronoun/Adjective/Verb, Sandhi, all 6 Samas, 8 Karakas, Prefixes & Suffixes, Gender/Number, Idioms, Antonyms/Synonyms, and Sentence Correction.', 'बिहार बोर्ड कक्षा 9 अहिन्दी (कोड 106) के छात्रों के लिए संपूर्ण व्याकरण मास्टरी — वर्ण-विचार व उच्चारण स्थान, संज्ञा-सर्वनाम-विशेषण-क्रिया, संधि, समास के 6 भेद, कारक के 8 भेद, उपसर्ग-प्रत्यय, लिंग-वचन, मुहावरे, विलोम-पर्यायवाची एवं शुद्ध वाक्य संशोधन की सरल ट्रिक-आधारित तैयारी।', 10, 35, true),
  ('bseb-9-sil-nhi-ch10', 'bseb-9-sil-nhi', 10, 'Class 9 Non-Hindi Composition, Unseen Passage, Letters, Essays & Annual Exam Blueprint', 'कक्षा 9 अहिन्दी रचना, अपठित गद्यांश, पत्र-निबंध लेखन एवं वार्षिक परीक्षा मॉडल ब्लूप्रिंट', 'Your complete Section-B writing and 100-mark exam execution handbook for BSEB Class 9 Non-Hindi (Code 106): 5-step Unseen Passage strategy, Formal Application & Informal Letter formats with full models, 10-mark Essay frameworks across 5 top topics, Dialogue Writing, and the exact 100-mark Annual Paper Blueprint.', 'बिहार बोर्ड कक्षा 9 अहिन्दी (कोड 106) के खंड-ब (50 अंक) एवं 100-अंकीय वार्षिक परीक्षा की संपूर्ण रणनीति — अपठित गद्यांश हल करने की 5-चरणीय विधि, औपचारिक आवेदन-पत्र व अनौपचारिक पत्र के पूर्ण मॉडल, 10-अंकीय निबंध लेखन (संकेत-बिंदु सहित 5 प्रमुख विषय), संवाद-लेखन तथा वार्षिक परीक्षा ब्लूप्रिंट व समय-प्रबंधन।', 10, 35, true)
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
-- CHAPTER 1: BSEB-9-SIL-NHI-CH1 — Manav Bano (Shivmangal Singh Suman) & Nachiketa (Kathopanishad Tale)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: मानव बनो एवं नचिकेता (किसलय भाग-2, पाठ 1–2)",
  "title_en": "30-Second Mindmap: Manav Bano & Nachiketa (Kislay Part-2, Ch 1–2)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-1-root",
    "label_hi": "मानव बनो एवं नचिकेता",
    "label_en": "Manav Bano & Nachiketa",
    "subtitle_hi": "किसलय भाग-2, पाठ 1–2 · स्वावलंबन, सत्य व आत्मज्ञान",
    "subtitle_en": "Kislay Part-2, Ch 1–2 · Self-Reliance, Truth & Wisdom"
  },
  "branches": [
    {
      "id": "nhl9-1-b1",
      "label_hi": "1. मानव बनो — कवि व संदेश",
      "label_en": "1. Manav Bano — Poet & Message",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-1-b1a",
          "label_hi": "कवि: शिवमंगल सिंह सुमन | विधा: प्रेरणादायक कविता",
          "label_en": "Poet: Shivmangal Singh Suman | Genre: Motivational Poem"
        },
        {
          "id": "nhl9-1-b1b",
          "label_hi": "सबसे बड़ी भूल: किसी का आसरा करना या हाथ फैलाना",
          "label_en": "Greatest error: depending on others or begging for pity"
        }
      ]
    },
    {
      "id": "nhl9-1-b2",
      "label_hi": "2. मानव बनने के गुण",
      "label_en": "2. Virtues of True Humanity",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-1-b2a",
          "label_hi": "अश्रु न दिखाना, हाथ न मलना, हुंकार से बाधाएँ जीतना",
          "label_en": "Do not weep or wring hands; conquer obstacles with resolve"
        },
        {
          "id": "nhl9-1-b2b",
          "label_hi": "हृदय की भस्म से धरा को उर्वरा (उपजाऊ) बनाना",
          "label_en": "Turn inner sacrifice into fertile service for the earth"
        }
      ]
    },
    {
      "id": "nhl9-1-b3",
      "label_hi": "3. नचिकेता — कथा प्रसंग",
      "label_en": "3. Nachiketa — Narrative Context",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-1-b3a",
          "label_hi": "स्रोत: कठोपनिषद् | पिता: महर्षि वाजश्रवा (सर्वमेध यज्ञ)",
          "label_en": "Source: Kathopanishad | Father: Sage Vajashrava (Sarvamedha Yajna)"
        },
        {
          "id": "nhl9-1-b3b",
          "label_hi": "पिता के वचन की रक्षा हेतु यमपुरी में 3 दिन निराहार प्रतीक्षा",
          "label_en": "Waited 3 days hungry at Yama’s gate to uphold father’s word"
        }
      ]
    },
    {
      "id": "nhl9-1-b4",
      "label_hi": "4. यमराज के तीन वरदान",
      "label_en": "4. Yama’s Three Boons",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-1-b4a",
          "label_hi": "वर 1: पिता का क्रोध शांत हो | वर 2: अग्निविद्या का ज्ञान",
          "label_en": "Boon 1: Father’s peace of mind | Boon 2: Sacred Fire knowledge"
        },
        {
          "id": "nhl9-1-b4b",
          "label_hi": "वर 3: आत्मा व मृत्यु का रहस्य (सच्चा आत्मज्ञान)",
          "label_en": "Boon 3: Mystery of the Soul and Death (Self-Knowledge)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-1-sec1",
    "order": 1,
    "heading_hi": "1. मानव बनो: कवि परिचय, मूल काव्यांश एवं पंक्ति-दर-पंक्ति भावार्थ",
    "heading_en": "1. Manav Bano: Poet Profile, Original Stanzas & Line-by-Line Meaning",
    "analogy_hi": "सोचिए बिहार के किसी ग्रामीण छात्र के सामने बिजली कटौती, संसाधनों की कमी और परीक्षा का डर जैसी चुनौतियाँ हैं। यदि वह दूसरों की दया के भरोसे हाथ फैलाकर बैठ जाए तो कभी सफल नहीं होगा। पर जब वह अपने पसीने और आत्मबल से आगे बढ़ता है, तो पूरा समाज उसका सम्मान करता है — यही **शिवमंगल सिंह सुमन** की कविता **\"मानव बनो\"** का प्राण-संदेश है।",
    "analogy_en": "Imagine a rural Bihar student facing power cuts and scarce resources. Waiting passively for pity brings no success, whereas self-reliant effort commands universal respect — that is the core call of Shivmangal Singh Suman’s poem \"Manav Bano\".",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मानव बनो कविता — कमज़ोरी से सच्चे मानवत्व की यात्रा",
      "title_en": "Manav Bano Poem — Journey from Weakness to True Humanity",
      "caption_hi": "कविता में वर्णित चार प्रमुख वैचारिक चरण",
      "caption_en": "Four progressive stages highlighted in the poem",
      "direction": "LR",
      "steps": [
        {
          "id": "mb1",
          "label_hi": "1. परनिर्भरता का त्याग",
          "label_en": "1. Reject Dependency",
          "detail_hi": "किसी का आसरा न करना और हाथ न फैलाना",
          "detail_en": "Never depend on others or beg for favours",
          "accent": "amber"
        },
        {
          "id": "mb2",
          "label_hi": "2. अश्रु व पलायन पर रोक",
          "label_en": "2. End Tears & Regret",
          "detail_hi": "रोने या हाथ मलने के बजाय साहस दिखाना",
          "detail_en": "Replace weeping and regret with bold courage",
          "accent": "slate"
        },
        {
          "id": "mb3",
          "label_hi": "3. कर्म की हुंकार",
          "label_en": "3. Roar of Action",
          "detail_hi": "अडिग संकल्प से धरती को कंपा देना",
          "detail_en": "Shake obstacles through resolute action",
          "accent": "indigo"
        },
        {
          "id": "mb4",
          "label_hi": "4. सृजनशील त्याग",
          "label_en": "4. Creative Sacrifice",
          "detail_hi": "हृदय की भस्म से धरा को उर्वरा बनाना",
          "detail_en": "Enrich the earth through selfless dedication",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "mb1",
          "to": "mb2",
          "label_hi": "स्वाभिमान",
          "label_en": "Self-respect"
        },
        {
          "from": "mb2",
          "to": "mb3",
          "label_hi": "आत्मबल",
          "label_en": "Inner strength"
        },
        {
          "from": "mb3",
          "to": "mb4",
          "label_hi": "सच्चा मानव",
          "label_en": "True human"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय — शिवमंगल सिंह \"सुमन\"\n- **जन्म:** 5 अगस्त 1915, झगरपुर (उन्नाव, उत्तर प्रदेश); **निधन:** 27 नवंबर 2002।\n- **प्रमुख रचनाएँ:** *हिल्लोल*, *जीवन के गान*, *प्रलय-सृजन*, *मिट्टी की बारात* (साहित्य अकादमी पुरस्कार)।\n- **काव्य-प्रवृत्ति:** प्रगतिशील एवं ओजस्वी मानवतावादी कवि जो मनुष्य को निराशा से निकालकर कर्मपथ पर प्रेरित करते हैं।\n\n### प्रमुख काव्यांश एवं सरल भावार्थ\n1. **अवतरण 1:** *\"है भूल करना प्यार भी, है भूल यह मनुहार भी, पर भूल है सबसे बड़ी करना किसी का आसरा। मानव बनो, मानव ज़रा।\"*\n   - **भावार्थ:** कवि कहते हैं कि जीवन में भावुक होकर किसी के सामने गिड़गिड़ाना (मनुहार करना) या केवल प्रेम के मोह में उलझना भूल हो सकती है, किंतु **सबसे बड़ी भूल किसी दूसरे के भरोसे (आसरा) बैठना है**। सच्चा मनुष्य वही है जो स्वावलंबी बने।\n2. **अवतरण 2:** *\"अब अश्रु दिखलाओ नहीं, अब हाथ फैलाओ नहीं, हुंकार कर दो एक जिससे थरथरा जाए धरा।\"*\n   - **भावार्थ:** संकट आने पर दूसरों के सामने आँसू बहाकर दया की भीख मत माँगो और न किसी के आगे हाथ फैलाओ। अपने आत्मविश्वास की ऐसी प्रबल हुंकार भरो जिससे कठिन से कठिन परिस्थितियाँ भी काँप उठें।\n3. **अवतरण 3:** *\"अब हाथ मत अपने मलो, जलना अगर ऐसे जलो, अपने हृदय की भस्म से कर दो धरा को उर्वरा।\"*\n   - **भावार्थ:** अवसर बीत जाने पर पछतावा (हाथ मलना) व्यर्थ है। यदि संघर्ष की आग में तपना ही है तो ऐसे तपो कि तुम्हारे त्याग की राख (हृदय की भस्म) से भी यह धरती **उर्वरा (उपजाऊ एवं समृद्ध)** बन जाए — अर्थात् तुम्हारा परिश्रम पूरे समाज का कल्याण करे।",
    "concept_md_en": "### Poet Profile — Shivmangal Singh \"Suman\"\n- **Born:** 5 August 1915 (Unnao, UP); renowned humanist poet honored with the Sahitya Akademi Award for *Mitti Ki Baraat*.\n\n### Core Stanzas & Meanings\n1. **Rejecting Dependency:** Pleading helplessly (*manuhar*) is a mistake, yet the **greatest mistake is relying on another’s support (*aasra*)**.\n2. **Courage Over Tears:** Stop shedding helpless tears or stretching out begging palms; let one determined roar (*hunkar*) shake adversity.\n3. **Fruitful Sacrifice:** Do not wring your hands in regret (*haath malna*). Burn in the fire of duty so that even the ashes of your striving make the earth **fertile (*urvara*)** for society.",
    "exam_tip_hi": "अहिन्दी OMR में **\"कवि के अनुसार सबसे बड़ी भूल क्या है?\"** और **\"धरा को उर्वरा किससे करने की बात कही गई है?\"** — ये दो प्रश्न बार-बार पूछे जाते हैं। उत्तर क्रमशः **\"किसी का आसरा करना\"** और **\"अपने हृदय की भस्म से\"** हैं।",
    "exam_tip_en": "Remember two high-frequency OMR answers: greatest mistake = **relying on others (aasra)**; earth made fertile by = **ashes of one’s dedicated heart (hriday ki bhasma)**.",
    "glossary_terms": [
      {
        "term_hi": "मनुहार",
        "term_en": "Pleading / Entreating",
        "pronunciation_hi": "म-नु-हार",
        "definition_hi": "किसी को मनाने के लिए की जाने वाली विनती या आरजू-मिन्नत।",
        "definition_en": "Earnest pleading or coaxing someone for help."
      },
      {
        "term_hi": "उर्वरा",
        "term_en": "Fertile / Productive",
        "pronunciation_hi": "उर्-व-रा",
        "definition_hi": "अधिक उपज देने वाली उपजाऊ भूमि; कविता में समृद्ध व कल्याणकारी समाज का प्रतीक।",
        "definition_en": "Fertile soil; symbolizes a flourishing society enriched by sacrifice."
      },
      {
        "term_hi": "अश्रु",
        "term_en": "Tears",
        "pronunciation_hi": "अश्-रु",
        "definition_hi": "आँसू; यहाँ दुर्बलता और कायरतापूर्ण रोने का सूचक।",
        "definition_en": "Tears; here signifying helplessness or self-pity."
      }
    ],
    "quick_check": {
      "q_hi": "कवि शिवमंगल सिंह सुमन ने कविता \"मानव बनो\" में \"हाथ मलना\" मुहावरे का प्रयोग किस अर्थ में किया है?",
      "q_en": "What does the idiom \"haath malna\" signify in the poem \"Manav Bano\"?",
      "answer_hi": "**पछताना (पश्चाताप करना)** — कवि कहते हैं कि असफलता पर हाथ मलकर पछताने के बजाय कर्मशील बनना चाहिए।",
      "answer_en": "**To feel regret / remorse** — the poet urges active effort instead of vain regret."
    }
  },
  {
    "id": "nhl9-1-sec2",
    "order": 2,
    "heading_hi": "2. नचिकेता: कठोपनिषद् की अमर कथा, पात्र परिचय एवं प्रमुख घटनाक्रम",
    "heading_en": "2. Nachiketa: Immortal Kathopanishad Story, Characters & Plot Sequence",
    "analogy_hi": "कल्पना कीजिए कोई व्यापारी दान देने के नाम पर केवल टूटी-फूटी और बेकार वस्तुएँ गरीबों को दे दे, और उसका ईमानदार बच्चा पूछ बैठे कि \"यह कैसा दान है?\" ठीक यही साहसी प्रश्न प्राचीन काल में बालक **नचिकेता** ने अपने पिता **महर्षि वाजश्रवा** से सर्वमेध यज्ञ में पूछा था।",
    "analogy_en": "Imagine someone claiming to donate generously while giving away only worn-out items, and an honest child questions the sincerity of that charity. Young **Nachiketa** showed that exact moral courage during his father Sage Vajashrava’s Sarvamedha Yajna.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "नचिकेता कथा का क्रमिक घटनाक्रम (कठोपनिषद्)",
      "title_en": "Chronological Flow of the Nachiketa Story (Kathopanishad)",
      "caption_hi": "महर्षि वाजश्रवा के यज्ञ से यमराज द्वारा आत्मज्ञान प्राप्ति तक",
      "caption_en": "From Sage Vajashrava’s Yajna to receiving self-knowledge from Yama",
      "events": [
        {
          "year": "चरण 1",
          "title_hi": "महर्षि वाजश्रवा का सर्वमेध यज्ञ",
          "title_en": "Sage Vajashrava’s Sarvamedha Yajna",
          "detail_hi": "यज्ञ के नियम के अनुसार यजमान को अपना सर्वस्व दान करना था, पर वाजश्रवा ने बूढ़ी व दूध न देने वाली गायें दान में दीं।",
          "detail_en": "Though required to donate everything, Vajashrava gave away old, barren cows.",
          "highlight": true
        },
        {
          "year": "चरण 2",
          "title_hi": "नचिकेता का निर्भीक प्रश्न और पिता का क्रोध",
          "title_en": "Nachiketa’s Question & Father’s Anger",
          "detail_hi": "नचिकेता ने तीन बार पूछा — आप मुझे किसे देंगे? क्रुद्ध पिता ने कह दिया: मैं तुम्हें यमराज (मृत्यु) को देता हूँ।",
          "detail_en": "Asked thrice to whom he would be given, the angry father declared: I give you to Yama."
        },
        {
          "year": "चरण 3",
          "title_hi": "यमपुरी के द्वार पर तीन दिन निराहार प्रतीक्षा",
          "title_en": "Three Days of Fasting at Yama’s Gate",
          "detail_hi": "पिता के वचन की सत्यता के लिए नचिकेता यमपुरी गया और यमराज के न होने पर तीन दिन-रात बिना खाए-पिए बैठा रहा।",
          "detail_en": "To honor his father’s word, Nachiketa waited hungry for three days at Yama’s palace.",
          "highlight": true
        },
        {
          "year": "चरण 4",
          "title_hi": "यमराज द्वारा तीन वरदान एवं आत्मज्ञान",
          "title_en": "Three Boons & Self-Knowledge from Yama",
          "detail_hi": "अतिथि-सत्कार के दोष के प्रायश्चित में यमराज ने तीन वर दिए — अंततः धन-वैभव ठुकराकर नचिकेता ने आत्मज्ञान पाया।",
          "detail_en": "Impressed by his steadfastness, Yama granted three boons, culminating in supreme self-knowledge."
        }
      ]
    },
    "concept_md_hi": "### कथा का मूल स्रोत एवं पात्र-परिचय\n- **स्रोत:** प्राचीन भारतीय दार्शनिक ग्रंथ **कठोपनिषद्** (कृष्ण यजुर्वेद से संबद्ध)।\n- **नचिकेता:** महर्षि वाजश्रवा (गौतम) का एकमात्र, सत्यनिष्ठ, आज्ञाकारी, निर्भीक और जिज्ञासु बालक।\n- **महर्षि वाजश्रवा:** नचिकेता के पिता जिन्होंने **सर्वमेध यज्ञ** का अनुष्ठान किया, किंतु लोभवश बूढ़ी व दुर्बल गायें दान कर बैठे।\n- **यमराज:** मृत्यु के देवता और धर्मराज, जो नचिकेता के धैर्य, संयम और ज्ञान-पिपासा से अत्यंत प्रभावित हुए।\n\n### नचिकेता के चरित्र की प्रमुख विशेषताएँ\n1. **सत्यनिष्ठा और विवेक:** जब नचिकेता ने देखा कि पिताजी बूढ़ी, अंधी और दूध न देने वाली गायें दान कर रहे हैं, तो उसे चिंता हुई कि इस असत्य दान से पिता को अपयश मिलेगा।\n2. **अगाध पितृभक्ति:** पिता के क्रोध में कहे वचन *\"मैं तुम्हें यमराज को देता हूँ\"* को सत्य सिद्ध करने के लिए वह बिना डरे यमलोक की कठिन यात्रा पर निकल पड़ा।\n3. **अद्भुत धैर्य एवं संयम:** यमपुरी के मुख्य द्वार पर तीन दिन-रात भूखे-प्यासे रहकर उसने अनुशासन और अतिथि-मर्यादा का आदर्श प्रस्तुत किया।\n4. **लोभ-त्याग और ज्ञान-पिपासा:** यमराज ने तीसरे वर के बदले उसे दीर्घायु, अपार धन, रथ, राज्य और भोग-विलास देने का प्रलोभन दिया, किंतु नचिकेता ने सभी नश्वर सुखों को ठुकराकर केवल **आत्मा और मृत्यु का रहस्य (आत्मज्ञान)** माँगा।",
    "concept_md_en": "### Source & Characters\n- **Source:** *Kathopanishad*, one of the principal Upanishads of Indian philosophy.\n- **Nachiketa:** The truthful, courageous, obedient, and deeply inquisitive son of Sage Vajashrava.\n- **Sage Vajashrava:** Performed the *Sarvamedha Yajna* but donated frail, unproductive cows.\n- **Yama:** Lord of Death and Dharma, who tested Nachiketa with worldly temptations before revealing the truth of the Soul.\n\n### Key Character Virtues of Nachiketa\n1. **Moral discernment** against hypocritical charity.\n2. **Filial devotion** in upholding his father’s rash vow.\n3. **Patience and self-restraint** through three days of fasting.\n4. **Rejection of material temptations** in pursuit of eternal wisdom.",
    "exam_tip_hi": "परीक्षा में **वाजश्रवा द्वारा किए गए यज्ञ का नाम (सर्वमेध यज्ञ)** और **नचिकेता द्वारा यमपुरी के द्वार पर प्रतीक्षा की अवधि (तीन दिन-रात)** अक्सर 1-अंकीय MCQ में पूछे जाते हैं।",
    "exam_tip_en": "Remember two frequent MCQ facts: name of the yajna (**Sarvamedha Yajna**) and duration of fasting at Yama’s gate (**three days and nights**).",
    "glossary_terms": [
      {
        "term_hi": "सर्वमेध यज्ञ",
        "term_en": "Sarvamedha Yajna",
        "pronunciation_hi": "सर्-व-मेध य-ज्ञ",
        "definition_hi": "ऐसा महायज्ञ जिसमें यजमान अपनी समस्त प्रिय संपत्ति का दान करता है।",
        "definition_en": "A sacred sacrifice requiring the host to donate all prized possessions."
      },
      {
        "term_hi": "कठोपनिषद्",
        "term_en": "Kathopanishad",
        "pronunciation_hi": "क-ठो-प-नि-षद्",
        "definition_hi": "प्राचीन वैदिक उपनिषद् जिसमें यम और नचिकेता का अमर संवाद संकलित है।",
        "definition_en": "Ancient Upanishad recording the philosophical dialogue between Yama and Nachiketa."
      },
      {
        "term_hi": "आत्मज्ञान",
        "term_en": "Self-Knowledge",
        "pronunciation_hi": "आत्-म-ज्ञान",
        "definition_hi": "आत्मा के अमर स्वरूप और जीवन-मृत्यु के वास्तविक सत्य का बोध।",
        "definition_en": "Realization of the immortal nature of the soul and ultimate truth."
      }
    ],
    "quick_check": {
      "q_hi": "महर्षि वाजश्रवा ने सर्वमेध यज्ञ में कैसी गायें दान में दी थीं?",
      "q_en": "What kind of cows did Sage Vajashrava donate in the Sarvamedha Yajna?",
      "answer_hi": "**बूढ़ी, दुर्बल और दूध न देने वाली गायें**, जिसे देखकर नचिकेता को पिता के दान की सार्थकता पर चिंता हुई।",
      "answer_en": "**Old, weak, and barren cows**, which troubled Nachiketa about the integrity of his father’s charity."
    }
  },
  {
    "id": "nhl9-1-sec3",
    "order": 3,
    "heading_hi": "3. यमराज द्वारा प्रदत्त तीन वरदान और आत्मज्ञान का दार्शनिक सार",
    "heading_en": "3. Yama’s Three Boons & The Philosophical Essence of Self-Knowledge",
    "analogy_hi": "सोचिए यदि किसी छात्र को बोर्ड परीक्षा के बजाय तुरंत नया मोबाइल, बाइक या पैसे दे दिए जाएँ तो वे कुछ वर्षों में समाप्त हो जाएँगे, किंतु जो **विद्या और विवेक** वह अर्जित करेगा वह जीवन भर उसका साथ देगा। नचिकेता ने भी यमराज के समस्त नश्वर सुखों को छोड़कर **शाश्वत आत्मज्ञान** को चुना।",
    "analogy_en": "Material gifts like gadgets or cash fade within years, whereas true knowledge lasts a lifetime. Likewise, Nachiketa refused fleeting wealth and chose eternal spiritual wisdom.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "यमराज द्वारा नचिकेता को दिए गए तीन वरदान",
      "title_en": "Three Boons Granted by Yama to Nachiketa",
      "caption_hi": "पितृभक्ति (वर 1) -> कर्म/विद्या (वर 2) -> परम आत्मज्ञान (वर 3)",
      "caption_en": "Filial Peace (Boon 1) -> Sacred Knowledge (Boon 2) -> Self-Knowledge (Boon 3)",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 252,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 195,
          "y": 26,
          "width": 250,
          "height": 40,
          "rx": 10,
          "fill": "#1E3A8A",
          "stroke": "#0F172A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 51,
          "text_hi": "यम-नचिकेता संवाद (तीन वरदान)",
          "text_en": "Yama-Nachiketa Three Boons",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 66,
          "x2": 118,
          "y2": 116,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 66,
          "x2": 320,
          "y2": 116,
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 66,
          "x2": 522,
          "y2": 116,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 32,
          "y": 120,
          "width": 172,
          "height": 124,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 118,
          "y": 146,
          "text_hi": "प्रथम वरदान",
          "text_en": "First Boon",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 118,
          "y": 176,
          "text_hi": "पिता का क्रोध शांत हो",
          "text_en": "Calm father’s anger",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 118,
          "y": 200,
          "text_hi": "और लौटने पर वे मुझे",
          "text_en": "and welcome me back",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 118,
          "y": 224,
          "text_hi": "प्रेमपूर्वक पहचानें।",
          "text_en": "with love and peace.",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 234,
          "y": 120,
          "width": 172,
          "height": 124,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 146,
          "text_hi": "द्वितीय वरदान",
          "text_en": "Second Boon",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 176,
          "text_hi": "अग्निविद्या का ज्ञान",
          "text_en": "Knowledge of Sacred Fire",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 200,
          "text_hi": "जिससे लोककल्याण व",
          "text_en": "bringing fearlessness",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 224,
          "text_hi": "अभय की प्राप्ति हो।",
          "text_en": "and welfare to humanity.",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 436,
          "y": 120,
          "width": 172,
          "height": 124,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 522,
          "y": 146,
          "text_hi": "तृतीय वरदान",
          "text_en": "Third Boon",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 522,
          "y": 176,
          "text_hi": "आत्मा व मृत्यु का रहस्य",
          "text_en": "Mystery of Soul & Death",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 522,
          "y": 200,
          "text_hi": "नश्वर सुख ठुकराकर",
          "text_en": "Refusing fleeting riches",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 522,
          "y": 224,
          "text_hi": "परम आत्मज्ञान की प्राप्ति।",
          "text_en": "for eternal Self-Knowledge.",
          "fill": "#1E293B",
          "fontSize": 12,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### तीनों वरदानों का क्रमबद्ध विवरण\n1. **पहला वरदान (पितृभक्ति):** नचिकेता ने सबसे पहले अपने लिए कुछ नहीं माँगा, बल्कि प्रार्थना की कि जब वह यमपुरी से लौटे तो उसके पिता महर्षि वाजश्रवा का क्रोध शांत हो चुका हो, वे प्रसन्न रहें और उसे अपने पुत्र के रूप में स्नेहपूर्वक पहचान लें।\n2. **दूसरा वरदान (अग्निविद्या / अभय):** उसने उस पावन अग्निविद्या का ज्ञान माँगा जिसके द्वारा मनुष्य भय, शोक और दुख से मुक्त होकर कल्याण का मार्ग पा सके। यमराज ने प्रसन्न होकर उस अग्निविद्या का नाम **नचिकेताग्नि** रखा।\n3. **तीसरा वरदान (आत्मज्ञान / मृत्यु-रहस्य):** नचिकेता ने पूछा कि मृत्यु के बाद आत्मा का क्या होता है? यमराज ने उसकी परीक्षा लेने के लिए धन, राज्य, दीर्घायु और सुंदर रथों का प्रलोभन दिया, पर नचिकेता ने स्पष्ट कहा कि *ये सभी सुख कल तक नष्ट हो जाने वाले हैं; मुझे केवल सत्य और आत्मज्ञान चाहिए।*\n\n### यमराज द्वारा दिया गया आत्मज्ञान\n- **आत्मा अमर है:** शरीर नश्वर है, परंतु आत्मा न कभी जन्मती है और न कभी मरती है।\n- **सच्चा सुख:** बाहरी भोग-विलास क्षणिक हैं; वास्तविक शांति और आनंद **सत्य, संयम और आत्मबोध** में निहित हैं।",
    "concept_md_en": "### The Three Boons Explained\n1. **First Boon (Filial Peace):** Nachiketa asked that his father’s anger subside and that Sage Vajashrava welcome him back joyfully.\n2. **Second Boon (Agnividya):** He requested knowledge of the sacred fire that removes sorrow and fear; delighted, Yama named it *Nachiketagni*.\n3. **Third Boon (Self-Knowledge):** Rejecting Yama’s tempting offers of longevity, kingdoms, and riches as perishable, Nachiketa asked for the mystery of the soul after death.\n\n### Yama’s Final Teaching\n- The physical body is perishable, but the **soul (Atman) is eternal and immortal**.\n- Lasting fulfillment springs from **truth, restraint, and inner knowledge**, never from fleeting pleasures.",
    "exam_tip_hi": "5-अंकीय प्रश्न *\"नचिकेता ने यमराज से कौन-से तीन वरदान माँगे?\"* का उत्तर हमेशा **1, 2, 3 क्रमबद्ध शीर्षकों** में लिखें — पहले पिता का क्रोध शांत होना, दूसरा अग्निविद्या, और तीसरा आत्मज्ञान।",
    "exam_tip_en": "Always list the three boons in exact numbered order (1. Father’s calm, 2. Agnividya, 3. Mystery of the Soul) to score full 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "प्रलोभन",
        "term_en": "Temptation / Lure",
        "pronunciation_hi": "प्र-लो-भन",
        "definition_hi": "किसी को अपने मार्ग से डिगाने के लिए दिया गया लालच।",
        "definition_en": "An enticing offer meant to test or divert someone from a higher goal."
      },
      {
        "term_hi": "नश्वर",
        "term_en": "Perishable / Mortal",
        "pronunciation_hi": "नश्-वर",
        "definition_hi": "जो समय के साथ नष्ट हो जाए (जैसे शरीर और भौतिक धन-वैभव)।",
        "definition_en": "Subject to decay or destruction (such as physical wealth or the body)."
      }
    ],
    "quick_check": {
      "q_hi": "यमराज ने तीसरे वर के बदले नचिकेता को क्या-क्या प्रलोभन दिए और नचिकेता ने क्या उत्तर दिया?",
      "q_en": "What temptations did Yama offer instead of the third boon, and how did Nachiketa respond?",
      "answer_hi": "यमराज ने **दीर्घायु, अपार धन-संपत्ति, रथ व राज्य** का प्रलोभन दिया, पर नचिकेता ने उन्हें **क्षणभंगुर (नश्वर)** बताकर केवल **आत्मज्ञान** माँगा।",
      "answer_en": "Yama offered **long life, wealth, chariots, and kingdoms**, but Nachiketa declined them as **perishable** and insisted on **Self-Knowledge**."
    }
  },
  {
    "id": "nhl9-1-sec4",
    "order": 4,
    "heading_hi": "4. दोनों पाठों का तुलनात्मक सार, मुहावरे एवं व्याकरण अभ्यास",
    "heading_en": "4. Comparative Synthesis, Idioms & Language Practice (Ch 1 & 2)",
    "analogy_hi": "जहाँ **\"मानव बनो\"** हमें सिखाता है कि बाहर के संघर्षों से बिना डरे कैसे लड़ा जाए, वहीं **\"नचिकेता\"** हमें सिखाता है कि भीतर के सत्य, धैर्य और विवेक की रक्षा कैसे की जाए — दोनों मिलकर एक आदर्श विद्यार्थी का निर्माण करते हैं।",
    "analogy_en": "While \"Manav Bano\" teaches fearless action in the outer world, \"Nachiketa\" teaches inner truthfulness and restraint — together building an ideal student character.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मानव बनो बनाम नचिकेता — प्रमुख परीक्षा तथ्य तुलना",
      "title_en": "Manav Bano vs. Nachiketa — Key Exam Facts Comparison",
      "caption_hi": "कक्षा 9 अहिन्दी OMR और लघु उत्तरीय के लिए एक-नज़र तालिका",
      "caption_en": "At-a-glance revision table for Class 9 Non-Hindi exams",
      "headers_hi": [
        "बिंदु",
        "पाठ 1: मानव बनो",
        "पाठ 2: नचिकेता"
      ],
      "headers_en": [
        "Aspect",
        "Ch 1: Manav Bano",
        "Ch 2: Nachiketa"
      ],
      "rows": [
        {
          "cells_hi": [
            "विधा एवं रचनाकार/स्रोत",
            "कविता — शिवमंगल सिंह सुमन",
            "पौराणिक कथा — कठोपनिषद् पर आधारित"
          ],
          "cells_en": [
            "Genre & Author/Source",
            "Poem — Shivmangal Singh Suman",
            "Mythological Tale — Based on Kathopanishad"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय जीवन-मूल्य",
            "स्वावलंबन, साहस, कर्मठता और सृजनशील त्याग",
            "सत्यनिष्ठा, पितृभक्ति, धैर्य और आत्मज्ञान"
          ],
          "cells_en": [
            "Central Value",
            "Self-reliance, courage, and constructive sacrifice",
            "Truthfulness, filial duty, patience, and wisdom"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख प्रतीक / पात्र",
            "अश्रु (दुर्बलता), हुंकार (संकल्प), उर्वरा धरा (कल्याण)",
            "बालक नचिकेता, महर्षि वाजश्रवा, धर्मराज यमराज"
          ],
          "cells_en": [
            "Key Symbols / Characters",
            "Tears (weakness), Hunkar (resolve), Fertile earth",
            "Young Nachiketa, Sage Vajashrava, Lord Yama"
          ]
        },
        {
          "cells_hi": [
            "सबसे प्रमुख शिक्षा",
            "किसी का आसरा न करो और हाथ मलकर न पछताओ",
            "नश्वर धन-वैभव से श्रेष्ठ शाश्वत सत्य व ज्ञान है"
          ],
          "cells_en": [
            "Core Takeaway",
            "Never rely on pity or waste time in regret",
            "Eternal truth and wisdom surpass perishable riches"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित महत्वपूर्ण मुहावरे, विलोम एवं पर्यायवाची\n- **मुहावरे:**\n  1. **हाथ फैलाना** = किसी से कुछ माँगना / याचना करना (*वाक्य:* स्वाभिमानी व्यक्ति संकट में भी किसी के आगे हाथ नहीं फैलाता।)\n  2. **हाथ मलना** = पछताना (*वाक्य:* समय पर पढ़ाई न करने वाले विद्यार्थी परीक्षा के दिन हाथ मलते रह जाते हैं।)\n  3. **थरथरा जाना** = भय या प्रबल प्रभाव से काँप उठना।\n- **विलोम शब्द:** उर्वरा × ऊसर (बंजर), भूल × सुधार, सत्य × असत्य, नश्वर × अमर (शाश्वत), क्रोध × शांति।\n- **पर्यायवाची शब्द:**\n  - **मानव:** मनुष्य, नर, इंसान, मनुज।\n  - **धरा:** पृथ्वी, धरती, वसुधा, भूमि।\n  - **अश्रु:** आँसू, नयनजल, नेत्रनीर।",
    "concept_md_en": "### Textbook Idioms, Antonyms & Synonyms\n- **Idioms:** *Haath phailana* (to beg), *Haath malna* (to regret), *Tharthara jana* (to tremble).\n- **Antonyms:** *Urvara* (fertile) x *Usar* (barren), *Nashvar* (mortal) x *Amar* (immortal), *Krodh* (anger) x *Shanti* (peace).\n- **Synonyms:** *Dhara* = Prithvi, Vasudha, Bhumi; *Ashru* = Aansu, Nayanjal.",
    "exam_tip_hi": "अहिन्दी परीक्षा में **\"उर्वरा\"** का विलोम (**ऊसर/बंजर**) और **\"हाथ मलना\"** मुहावरे का अर्थ (**पछताना**) व्याकरण खण्ड में भी सीधे पूछे जाते हैं।",
    "exam_tip_en": "Remember antonym of *Urvara* (*Usar/Banjar*) and meaning of *Haath malna* (to regret) — both frequently appear in the grammar section too.",
    "glossary_terms": [
      {
        "term_hi": "पितृभक्ति",
        "term_en": "Filial Devotion",
        "pronunciation_hi": "पितृ-भक्-ति",
        "definition_hi": "पिता के प्रति निष्ठा, सम्मान और आज्ञापालन का भाव।",
        "definition_en": "Deep respect, loyalty, and obedience toward one’s father."
      },
      {
        "term_hi": "स्वावलंबन",
        "term_en": "Self-Reliance",
        "pronunciation_hi": "स्वा-व-लं-बन",
        "definition_hi": "दूसरों पर निर्भर न रहकर अपने परिश्रम व सामर्थ्य के बल पर आगे बढ़ना।",
        "definition_en": "Standing on one’s own effort and ability without depending on others."
      }
    ],
    "quick_check": {
      "q_hi": "\"उर्वरा\" और \"नश्वर\" शब्दों के सही विलोम शब्द क्या हैं?",
      "q_en": "What are the exact antonyms of \"Urvara\" and \"Nashvar\"?",
      "answer_hi": "उर्वरा का विलोम **ऊसर (या बंजर)** तथा नश्वर का विलोम **अमर (या शाश्वत)** है।",
      "answer_en": "Antonym of *Urvara* is **Usar (barren)** and of *Nashvar* is **Amar (immortal)**."
    }
  },
  {
    "id": "nhl9-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ पढ़ने के बाद यदि उसके सभी पाठ्यपुस्तक अभ्यास प्रश्नों को सटीक भाषा में हल कर लिया जाए, तो वार्षिक परीक्षा के 70% से अधिक प्रश्न सीधे अपने नोट्स से मिल जाते हैं। नीचे पाठ 1 और पाठ 2 के संपूर्ण अभ्यास समाधान दिए गए हैं।",
    "analogy_en": "Solving every textbook exercise in crisp, exam-ready language secures over 70% of annual exam questions directly. Below are complete solutions for Lessons 1 and 2.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 1 (मानव बनो) व पाठ 2 (नचिकेता) अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Textbook Exercise Solutions (Lessons 1 & 2)",
      "caption_hi": "छात्रों व शिक्षकों के लिए प्रामाणिक लिखित समाधान तालिका",
      "caption_en": "Authentic written solutions for students and teachers",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 1 · प्र. 1",
            "मानव बनो शीर्षक कविता के कवि कौन हैं?",
            "मानव बनो कविता के कवि शिवमंगल सिंह सुमन हैं।"
          ],
          "cells_en": [
            "L1 · Q1",
            "Who is the poet of Manav Bano?",
            "The poet of Manav Bano is Shivmangal Singh Suman."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र. 2",
            "मानव बनने के लिए हमें कौन-कौन से कार्य करने चाहिए?",
            "हमें किसी का आसरा नहीं करना चाहिए, आँसू दिखाकर हाथ नहीं फैलाना चाहिए, पछताना छोड़कर साहस व कर्म से समाज का कल्याण करना चाहिए।"
          ],
          "cells_en": [
            "L1 · Q2",
            "What actions make us truly human?",
            "Refuse dependency, avoid helpless tears or regret, and serve society through fearless action and sacrifice."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र. 3",
            "कवि के अनुसार सबसे बड़ी भूल क्या है?",
            "कवि के अनुसार किसी दूसरे व्यक्ति के भरोसे रहना या किसी का आसरा करना मनुष्य की सबसे बड़ी भूल है।"
          ],
          "cells_en": [
            "L1 · Q3",
            "What is the greatest mistake per the poet?",
            "Depending on someone else (doing aasra) instead of being self-reliant is the greatest mistake."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र. 4",
            "अब अश्रु दिखलाओ नहीं, अब हाथ फैलाओ नहीं — भाव स्पष्ट करें।",
            "कवि कहते हैं कि संकट में आँसू बहाकर दया की भीख न माँगो, बल्कि आत्मबल और स्वाभिमान से संघर्ष करो।"
          ],
          "cells_en": [
            "L1 · Q4",
            "Explain: Show no tears, stretch no hands.",
            "Do not seek pity through weeping or begging in hardship; fight back with self-respect and courage."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र. 1",
            "नचिकेता कौन था और उसके पिता का नाम क्या था?",
            "नचिकेता महर्षि वाजश्रवा का एकमात्र, सत्यनिष्ठ, पितृभक्त और निर्भीक बालक था।"
          ],
          "cells_en": [
            "L2 · Q1",
            "Who was Nachiketa and who was his father?",
            "Nachiketa was the truthful, obedient, and fearless son of Sage Vajashrava."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र. 2",
            "नचिकेता क्यों दुखी हुआ?",
            "जब उसने देखा कि पिताजी सर्वमेध यज्ञ में बूढ़ी और दूध न देने वाली गायें दान कर रहे हैं, तब वह पिता के अपयश की चिंता से दुखी हुआ।"
          ],
          "cells_en": [
            "L2 · Q2",
            "Why did Nachiketa feel sad?",
            "He was saddened seeing his father donate frail, barren cows during the Sarvamedha Yajna."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र. 3",
            "नचिकेता यमपुरी किसलिए गया और वहाँ उसे क्या करना पड़ा?",
            "पिता के क्रोध में कहे वचन की रक्षा के लिए वह यमपुरी गया। यमराज के न होने पर उसने द्वार पर तीन दिन-रात निराहार प्रतीक्षा की।"
          ],
          "cells_en": [
            "L2 · Q3",
            "Why did Nachiketa go to Yamapuri?",
            "To honor his father’s vow, he went to Yamapuri and waited hungry at the gate for three days and nights."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र. 4",
            "यमराज ने नचिकेता को कौन-कौन से तीन वरदान दिए?",
            "पहला: पिता का क्रोध शांत हो; दूसरा: अग्निविद्या का ज्ञान; तीसरा: आत्मा और मृत्यु के रहस्य (आत्मज्ञान) का बोध।"
          ],
          "cells_en": [
            "L2 · Q4",
            "Which three boons did Yama grant Nachiketa?",
            "First: father’s calm mind; second: knowledge of Sacred Fire (Agnividya); third: eternal Self-Knowledge."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ्यपुस्तक भावार्थ व्याख्या (5-अंकीय बोर्ड मॉडल)\n**काव्यांश:** *\"अब हाथ मत अपने मलो, जलना अगर ऐसे जलो, अपने हृदय की भस्म से कर दो धरा को उर्वरा। मानव बनो, मानव ज़रा।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के प्रथम पाठ **\"मानव बनो\"** से ली गई हैं। इसके रचयिता प्रसिद्ध मानवतावादी कवि **शिवमंगल सिंह सुमन** हैं।\n- **प्रसंग:** इन पंक्तियों में कवि मनुष्य को निराशा और पश्चाताप त्यागकर परोपकारी एवं सृजनशील संघर्ष की प्रेरणा देते हैं।\n- **व्याख्या:** कवि कहते हैं कि कठिन समय में हाथ मलकर पछताने से कुछ प्राप्त नहीं होता। यदि तुम्हें दुख या संघर्ष की अग्नि में जलना ही पड़े, तो ऐसे आदर्श रूप में जलो कि तुम्हारे त्याग और परिश्रम की राख (हृदय की भस्म) से भी यह धरती उपजाऊ (उर्वरा) बन जाए। तुम्हारा जीवन दूसरों के सुख और समाज के नवनिर्माण में काम आना चाहिए — तभी तुम सच्चे अर्थों में मानव कहलाओगे।\n- **विशेष:** खड़ी बोली हिंदी में ओज गुण, \"हाथ मलना\" मुहावरे का सुंदर प्रयोग तथा स्वावलंबन का प्रेरक संदेश।",
    "concept_md_en": "### Model Literary Explanation (5-Mark Format)\n**Stanza:** *\"Ab haath mat apne malo, jalna agar aise jalo, apne hriday ki bhasma se kar do dhara ko urvara.\"*\n- **Reference:** From Lesson 1 *\"Manav Bano\"* (*Kislay Part-2*) by Shivmangal Singh Suman.\n- **Explanation:** Regretting missed chances achieves nothing. If life tests you in fire, burn constructively so that even the ashes of your striving enrich and fertilize society — that is the true mark of humanity.",
    "exam_tip_hi": "भावार्थ लिखते समय **संदर्भ -> प्रसंग -> व्याख्या -> विशेष** — ये चार हेडिंग अवश्य डालें। संदर्भ में पुस्तक का नाम (**किसलय भाग-2**) और कवि का नाम स्पष्ट लिखने पर ही पूरा अंक मिलता है।",
    "exam_tip_en": "Always structure verse explanations under four clear headings: Reference (*Kislay Part-2* + Poet), Context, Explanation, and Literary Note.",
    "glossary_terms": [
      {
        "term_hi": "संदर्भ",
        "term_en": "Reference",
        "pronunciation_hi": "सं-दर्भ",
        "definition_hi": "व्याख्या का प्रारंभिक अंश जिसमें पाठ्यपुस्तक, पाठ और लेखक/कवि का नाम बताया जाता है।",
        "definition_en": "Opening section naming the textbook, lesson title, and author/poet."
      },
      {
        "term_hi": "भस्म",
        "term_en": "Ash / Sacred Sacrifice",
        "pronunciation_hi": "भस्-म",
        "definition_hi": "राख; कविता में निस्वार्थ तपस्या और त्याग का प्रतीक।",
        "definition_en": "Ash; symbolizes selfless dedication and sacrifice in the poem."
      }
    ],
    "quick_check": {
      "q_hi": "नचिकेता ने पहला वरदान अपने लिए क्यों नहीं माँगा?",
      "q_en": "Why did Nachiketa not ask for a personal gift in his first boon?",
      "answer_hi": "क्योंकि वह **अत्यंत पितृभक्त** था और सबसे पहले अपने पिता महर्षि वाजश्रवा का क्रोध शांत कर उन्हें सुखी देखना चाहता था।",
      "answer_en": "Because of his **deep filial devotion**, prioritizing his father Sage Vajashrava’s peace of mind above himself."
    }
  },
  {
    "id": "nhl9-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "जैसे परीक्षा से पहले पिछले वर्षों के महत्वपूर्ण प्रश्नों का अभ्यास करने से छात्र का आत्मविश्वास दोगुना हो जाता है, ठीक वैसे ही यह **BSEB कक्षा 9 अहिन्दी प्रश्न बैंक** आपको OMR और विषयनिष्ठ दोनों के लिए तैयार करता है।",
    "analogy_en": "Practicing high-frequency exam questions before the annual test doubles confidence — this Class 9 Non-Hindi Question Bank prepares you for both OMR and written papers.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 1 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 1 Exam Bank",
      "caption_hi": "वार्षिक एवं त्रैमासिक परीक्षाओं में सर्वाधिक पूछे जाने वाले प्रश्न",
      "caption_en": "Most frequently tested annual and terminal exam questions",
      "headers_hi": [
        "प्रकार व अंक",
        "संभावित / विगत परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "मानव बनो कविता के रचयिता कौन हैं?",
            "शिवमंगल सिंह सुमन।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who composed the poem Manav Bano?",
            "Shivmangal Singh Suman."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "कवि के अनुसार मनुष्य की सबसे बड़ी भूल क्या है?",
            "किसी का आसरा करना (परावलंबन)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What is the biggest mistake per the poem?",
            "Depending on others (aasra)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "नचिकेता कथा किस उपनिषद् से संकलित है?",
            "कठोपनिषद् से।"
          ],
          "cells_en": [
            "OMR (1M)",
            "From which Upanishad is Nachiketa taken?",
            "Kathopanishad."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "महर्षि वाजश्रवा ने कौन-सा यज्ञ किया था?",
            "सर्वमेध यज्ञ।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which yajna did Sage Vajashrava perform?",
            "Sarvamedha Yajna."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "नचिकेता को यमपुरी के द्वार पर कितने दिन प्रतीक्षा करनी पड़ी और क्यों?",
            "तीन दिन-रात निराहार प्रतीक्षा करनी पड़ी क्योंकि यमराज उस समय बाहर गए हुए थे।"
          ],
          "cells_en": [
            "Short (2M)",
            "How long did Nachiketa wait at Yama’s gate and why?",
            "Three days and nights without food because Lord Yama was away."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "नचिकेता के चरित्र की प्रमुख विशेषताओं का वर्णन कीजिए।",
            "सत्यनिष्ठा, पितृभक्ति, निर्भीकता, धैर्य और नश्वर सुखों को त्यागकर आत्मज्ञान की खोज।"
          ],
          "cells_en": [
            "Long (5M)",
            "Describe Nachiketa’s key character traits.",
            "Truthfulness, filial devotion, fearlessness, patience, and steadfast quest for Self-Knowledge."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा में पूरे अंक लाने के लिए 2-अंकीय मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *मानव बनो कविता हमें क्या संदेश देती है?*\n   - **मॉडल उत्तर:** शिवमंगल सिंह सुमन रचित कविता *\"मानव बनो\"* हमें यह संदेश देती है कि मनुष्य को किसी के भरोसे बैठकर हाथ नहीं फैलाना चाहिए और न ही संकट में आँसू बहाकर पछताना चाहिए। उसे स्वावलंबन, अदम्य साहस और कर्मशील त्याग के द्वारा इस धरती को समृद्ध बनाकर सच्चा मानव बनना चाहिए।\n2. **प्रश्न (2 अंक):** *नचिकेता ने यमराज से किस प्रकार के सुखों को अस्वीकार कर दिया?*\n   - **मॉडल उत्तर:** नचिकेता ने यमराज द्वारा दिए जाने वाले दीर्घायु, अपार धन-संपत्ति, सुंदर रथ, राज्य और भोग-विलास जैसे सभी नश्वर सुखों को यह कहकर अस्वीकार कर दिया कि वे क्षणिक हैं; उसे केवल अमर आत्मा का ज्ञान (आत्मज्ञान) चाहिए।",
    "concept_md_en": "### Full-Marks 2M Model Answers\n1. **Q (2M):** *What message does \"Manav Bano\" convey?*\n   - **Model Answer:** It urges humans to reject dependency, self-pity, and regret, and instead become self-reliant, courageous, and socially constructive.\n2. **Q (2M):** *Which pleasures did Nachiketa reject?*\n   - **Model Answer:** He declined longevity, vast wealth, chariots, and kingdoms as perishable, insisting solely on eternal Self-Knowledge.",
    "exam_tip_hi": "अहिन्दी परीक्षा में नाम की वर्तनी पर विशेष ध्यान दें: **शिवमंगल सिंह सुमन**, **महर्षि वाजश्रवा**, **सर्वमेध यज्ञ** और **कठोपनिषद्** — शुद्ध वर्तनी से परीक्षक तुरंत प्रभावित होते हैं।",
    "exam_tip_en": "Spell key proper nouns accurately: *Shivmangal Singh Suman*, *Maharshi Vajashrava*, *Sarvamedha Yajna*, and *Kathopanishad*.",
    "glossary_terms": [
      {
        "term_hi": "सत्यनिष्ठा",
        "term_en": "Devotion to Truth",
        "pronunciation_hi": "सत्-य-निष्-ठा",
        "definition_hi": "कठिन से कठिन परिस्थिति में भी सत्य व वचन पर अडिग रहना।",
        "definition_en": "Unwavering commitment to truth even in adversity."
      },
      {
        "term_hi": "ओजस्वी",
        "term_en": "Spirited / Energetic",
        "pronunciation_hi": "ओ-जस्-वी",
        "definition_hi": "उत्साह, वीरता और आत्मविश्वास जगाने वाली प्रभावशाली शैली।",
        "definition_en": "Vigorous and inspiring literary tone that awakens courage."
      }
    ],
    "quick_check": {
      "q_hi": "यमराज द्वारा प्रसन्न होकर नचिकेता को सिखाई गई अग्निविद्या किस नाम से प्रसिद्ध हुई?",
      "q_en": "By what name did the Sacred Fire knowledge taught by Yama become famous?",
      "answer_hi": "**नचिकेताग्नि (नचिकेता अग्निविद्या)** के नाम से।",
      "answer_en": "As **Nachiketagni**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 1: मानव बनो",
      "fact_hi": "कवि: शिवमंगल सिंह सुमन | विधा: कविता | सबसे बड़ी भूल: किसी का आसरा करना।",
      "fact_en": "Poet: Shivmangal Singh Suman | Genre: Poem | Greatest mistake: depending on others."
    },
    {
      "tag": "पाठ 2: नचिकेता",
      "fact_hi": "स्रोत: कठोपनिषद् | पिता: महर्षि वाजश्रवा | यज्ञ: सर्वमेध यज्ञ | प्रतीक्षा: 3 दिन-रात।",
      "fact_en": "Source: Kathopanishad | Father: Sage Vajashrava | Yajna: Sarvamedha | Wait: 3 days."
    },
    {
      "tag": "यमराज के तीन वरदान",
      "fact_hi": "1. पिता का क्रोध शांत हो, 2. अग्निविद्या का ज्ञान, 3. आत्मा व मृत्यु का रहस्य (आत्मज्ञान)।",
      "fact_en": "1. Father’s peace, 2. Knowledge of Sacred Fire, 3. Mystery of the Soul (Self-Knowledge)."
    },
    {
      "tag": "प्रमुख मुहावरे",
      "fact_hi": "हाथ फैलाना = याचना करना | हाथ मलना = पछताना | उर्वरा का विलोम = ऊसर/बंजर।",
      "fact_en": "Haath phailana = beg | Haath malna = regret | Antonym of Urvara = Usar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"मानव बनो\" के कवि के रूप में रामधारी सिंह दिनकर लिख देते हैं।",
      "mistake_en": "Students confuse the poet of Manav Bano with Ramdhari Singh Dinkar.",
      "fix_hi": "स्पष्ट याद रखें: **मानव बनो** = **शिवमंगल सिंह सुमन**; **शक्ति और क्षमा** = **रामधारी सिंह दिनकर**।",
      "fix_en": "Keep clear: *Manav Bano* = **Shivmangal Singh Suman**; *Shakti aur Kshama* = **Dinkar**."
    },
    {
      "mistake_hi": "वाजश्रवा के यज्ञ का नाम अश्वमेध यज्ञ लिख देना।",
      "mistake_en": "Writing Ashwamedha instead of Sarvamedha Yajna.",
      "fix_hi": "सही नाम **सर्वमेध यज्ञ** है, जिसमें अपना सब कुछ दान करना होता है।",
      "fix_en": "The exact name is **Sarvamedha Yajna**, where one donates all possessions."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मानव बनो कविता का मूल संदेश एवं भावार्थ",
      "topic_en": "Core Message & Stanza Explanation of Manav Bano",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "नचिकेता के तीन वरदान एवं चरित्र-चित्रण",
      "topic_en": "Nachiketa’s Three Boons & Character Sketch",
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
  'bseb-9-sil-nhi-ch1',
  2,
  'छात्र "मानव बनो" कविता का सस्वर लयबद्ध पाठ कर सकेंगे, मुहावरों व भावार्थ को स्पष्ट करेंगे तथा "नचिकेता" कथा के तीनों वरदान व चरित्र-गुण लिख सकेंगे।',
  'Students will recite "Manav Bano" rhythmically, explain its idioms and message, and summarize Nachiketa’s three boons and moral qualities.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सस्वर काव्य-पाठ, कवि परिचय एवं मानव बनो भावार्थ",
    "phase_en": "Expressive Recitation, Poet Intro & Meaning of Manav Bano",
    "teacher_action_hi": "शिक्षक ओजस्वी स्वर में \"मानव बनो\" का सस्वर वाचन कराएँ। ब्लैकबोर्ड पर कठिन शब्द (मनुहार, अश्रु, भस्म, उर्वरा) तथा मुहावरे (हाथ फैलाना, हाथ मलना) लिखकर छात्रों से वाक्य बनवाएँ।",
    "teacher_action_en": "Lead an energetic choral reading of \"Manav Bano\". Write key words and idioms on the blackboard and elicit student sentences.",
    "student_check_hi": "तीन छात्रों से पूछें: कवि ने सबसे बड़ी भूल किसे कहा है और धरा को उर्वरा कैसे बनाया जा सकता है?",
    "student_check_en": "Ask three students: What is the greatest error according to the poet, and how can one make the earth fertile?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "नचिकेता कथा वाचन, तीन वरदान चार्ट एवं प्रश्नोत्तर अभ्यास",
    "phase_en": "Nachiketa Storytelling, Three Boons Chart & Exercise Practice",
    "teacher_action_hi": "कठोपनिषद् की कथा को संवाद शैली में सुनाएँ। ब्लैकबोर्ड पर महर्षि वाजश्रवा, सर्वमेध यज्ञ, 3 दिन की प्रतीक्षा और तीनों वरदानों का त्रिकोणीय चार्ट बनाकर 2-अंकीय व 5-अंकीय अभ्यास कराएँ।",
    "teacher_action_en": "Narrate the Kathopanishad story interactively. Draw a three-boon chart on the blackboard and guide 2M/5M answer writing.",
    "student_check_hi": "कक्षा के हर छात्र से यमराज के तीनों वरदान क्रम से कॉपी में लिखवाकर त्वरित जाँच करें।",
    "student_check_en": "Have every student list Yama’s three boons in order in their notebook and spot-check."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 1 व 2 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 1 & 2",
    "points_hi": [
      "पाठ 1: मानव बनो (कविता) — शिवमंगल सिंह सुमन | सबसे बड़ी भूल: किसी का आसरा करना",
      "मुहावरे: हाथ फैलाना = याचना करना | हाथ मलना = पछताना | विलोम: उर्वरा × ऊसर",
      "पाठ 2: नचिकेता (कथा) — कठोपनिषद् | पिता: महर्षि वाजश्रवा | यज्ञ: सर्वमेध यज्ञ",
      "तीन वरदान: (1) पिता का क्रोध शांत हो (2) अग्निविद्या (3) आत्मा व मृत्यु का रहस्य"
    ],
    "points_en": [
      "L1: Manav Bano (Poem) — Shivmangal Singh Suman | Biggest mistake: relying on others",
      "Idioms: Haath phailana = beg | Haath malna = regret | Antonym: Urvara x Usar",
      "L2: Nachiketa (Story) — Kathopanishad | Father: Sage Vajashrava | Yajna: Sarvamedha",
      "3 Boons: (1) Father’s calm (2) Agnividya (3) Mystery of Soul & Death"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "यम-नचिकेता 3-मिनट संवाद मंचन (शून्य-लागत गतिविधि)",
    "title_en": "Yama-Nachiketa 3-Minute Dialogue Roleplay (Zero-Cost Activity)",
    "materials_hi": "केवल कक्षा का खुला स्थान और छात्र-जोड़ी (कोई खर्च नहीं)",
    "materials_en": "Classroom front space and student pairs (zero cost)",
    "steps_hi": "दो छात्र यमराज और नचिकेता की भूमिका निभाएँ। यमराज धन-राज्य का लालच दें और नचिकेता आत्मज्ञान के पक्ष में तर्क दे। इससे संकोची छात्र भी शुद्ध हिंदी बोलने का अभ्यास करेंगे।",
    "steps_en": "Pair two students as Yama and Nachiketa to enact the temptation and refusal scene, building spoken Hindi fluency among shy learners."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मानव बनो कविता की 8 पंक्तियाँ शुद्ध वर्तनी में लिखें तथा पाठ 1–2 के 6 शब्दार्थ याद करें।",
    "task_en": "Copy 8 lines of Manav Bano neatly and memorize 6 glossary meanings from Lessons 1–2."
  },
  {
    "level": "BOARD",
    "task_hi": "नचिकेता को यमराज द्वारा दिए गए तीनों वरदानों का क्रमबद्ध 2-अंकीय और 5-अंकीय उत्तर लिखें।",
    "task_en": "Write structured 2M and 5M answers detailing Yama’s three boons to Nachiketa."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"स्वावलंबन ही सच्चे मानव की पहचान है\" — मानव बनो और नचिकेता दोनों पाठों के उदाहरण देते हुए 120 शब्दों का अनुच्छेद लिखें।",
    "task_en": "Write a 120-word paragraph connecting self-reliance in Manav Bano with Nachiketa’s moral strength."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "अहिन्दी भाषी कई छात्र \"अश्रु\" (आँसू) और \"उर्वरा\" का उच्चारण व वर्तनी गलत लिख देते हैं।",
    "misconception_en": "Non-Hindi students frequently misspell or mispronounce \"Ashru\" and \"Urvara\".",
    "correction_hi": "ब्लैकबोर्ड पर वर्ण-विच्छेद कराकर \"अश्-रु\" और \"उर्-व-रा\" का 3 बार सस्वर अभ्यास कराएँ।",
    "correction_en": "Break the syllables on the board (\"Ash-ru\", \"Ur-va-ra\") and conduct a 3-round choral pronunciation drill."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि नचिकेता पिता से नाराज होकर घर छोड़कर चला गया था।",
    "misconception_en": "Students think Nachiketa ran away out of anger at his father.",
    "correction_hi": "स्पष्ट करें कि नचिकेता पिता के वचन की सत्यता और मर्यादा की रक्षा के लिए पूर्ण पितृभक्ति से यमपुरी गया था।",
    "correction_en": "Clarify that Nachiketa went out of deep filial devotion to keep his father’s spoken word truthful."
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
    '10000026-0001-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'मानव बनो फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'मानव बनो कविता के कवि, सबसे बड़ी भूल और मुख्य मुहावरे याद करें।',
    'Recall the poet, greatest mistake, and key idioms in Manav Bano.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 1: मानव बनो — कवि, विधा, सबसे बड़ी भूल और \"हाथ मलना\" का अर्थ बताएँ।",
  "front_en": "Lesson 1: Manav Bano — Poet, genre, greatest mistake, and meaning of \"haath malna\".",
  "back_hi": "कवि: शिवमंगल सिंह सुमन · विधा: कविता · सबसे बड़ी भूल: किसी का आसरा करना · हाथ मलना = पछताना।",
  "back_en": "Poet: Shivmangal Singh Suman · Genre: Poem · Greatest error: relying on others · Haath malna = regret.",
  "pronunciation_hi": "शि-व-मं-गल सिंह सु-मन · म-नु-हार · उर्-व-रा",
  "mnemonic_hi": "ट्रिक: सुमन का संदेश — आसरा छोड़ो, हुंकार भरो, धरा को उर्वरा बनाओ!",
  "mnemonic_en": "Tip: Suman’s call — drop dependency, act boldly, enrich the earth!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'नचिकेता फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'नचिकेता के पिता, यज्ञ, प्रतीक्षा अवधि और तीन वरदान दोहराएँ।',
    'Review Nachiketa’s father, yajna, wait duration, and three boons.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 2: नचिकेता — स्रोत, पिता, यज्ञ, यमपुरी में प्रतीक्षा और तीनों वरदान बताएँ।",
  "front_en": "Lesson 2: Nachiketa — Source, father, yajna, wait time, and three boons.",
  "back_hi": "स्रोत: कठोपनिषद् · पिता: महर्षि वाजश्रवा · यज्ञ: सर्वमेध यज्ञ · प्रतीक्षा: 3 दिन-रात · 3 वर: (1) पिता की शांति (2) अग्निविद्या (3) आत्मज्ञान।",
  "back_en": "Source: Kathopanishad · Father: Sage Vajashrava · Yajna: Sarvamedha · Wait: 3 days · 3 Boons: Father’s calm, Agnividya, Self-Knowledge.",
  "pronunciation_hi": "क-ठो-प-नि-षद् · वा-ज-श्र-वा · सर्-व-मेध य-ज्ञ",
  "mnemonic_hi": "ट्रिक: 3 दिन प्रतीक्षा = 3 वरदान (पिता + अग्निविद्या + आत्मज्ञान)!",
  "mnemonic_en": "Tip: 3 days wait = 3 boons (Father + Sacred Fire + Self-Knowledge)!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A के शब्दों को स्तंभ B के सही अर्थ या संबंध से मिलाएँ:',
    'Match each item in Column A with its correct counterpart in Column B:',
    NULL, NULL,
    'मानव बनो और नचिकेता दोनों पाठों के मुख्य तथ्यों का मिलान करें।', 'Match key facts across Manav Bano and Nachiketa.',
    'शिवमंगल सिंह सुमन = मानव बनो, कठोपनिषद् = नचिकेता, हाथ मलना = पछताना, सर्वमेध यज्ञ = महर्षि वाजश्रवा।', 'Every pair corresponds directly to Lessons 1 and 2 of Kislay Part-2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 1 व 2 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 1 & 2",
  "pairs": [
    {
      "id": "n1-m1",
      "left_hi": "शिवमंगल सिंह सुमन",
      "left_en": "Shivmangal Singh Suman",
      "right_hi": "मानव बनो कविता के कवि",
      "right_en": "Poet of Manav Bano"
    },
    {
      "id": "n1-m2",
      "left_hi": "कठोपनिषद्",
      "left_en": "Kathopanishad",
      "right_hi": "नचिकेता कथा का मूल स्रोत",
      "right_en": "Original source of Nachiketa"
    },
    {
      "id": "n1-m3",
      "left_hi": "हाथ मलना",
      "left_en": "Haath malna",
      "right_hi": "पछताना (मुहावरा)",
      "right_en": "To regret (idiom)"
    },
    {
      "id": "n1-m4",
      "left_hi": "सर्वमेध यज्ञ",
      "left_en": "Sarvamedha Yajna",
      "right_hi": "महर्षि वाजश्रवा द्वारा किया गया यज्ञ",
      "right_en": "Sacrifice performed by Sage Vajashrava"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'मानव बनो कविता का मुख्य संदेश सही क्रम में सजाएँ:',
    'Arrange the core message of Manav Bano in exact order:',
    NULL, NULL,
    '"किसी का" से शुरू करें और "सबसे बड़ी भूल है" पर समाप्त करें।', 'Start with "किसी का" and finish with "सबसे बड़ी भूल है".',
    'सही वाक्य: "किसी का आसरा करना सबसे बड़ी भूल है"।', 'Exact sentence: "किसी का आसरा करना सबसे बड़ी भूल है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "कविता \"मानव बनो\" का केंद्रीय संदेश जोड़ें",
  "prompt_en": "Assemble the central message of Manav Bano",
  "grammar_formula": "संबंध कारक (किसी का) + क्रियार्थक संज्ञा (आसरा करना) + पूरक (सबसे बड़ी भूल है)",
  "tokens": [
    "किसी",
    "का",
    "आसरा",
    "करना",
    "सबसे",
    "बड़ी",
    "भूल",
    "है"
  ],
  "distractors": [
    "सफलता",
    "आसान"
  ],
  "correct_sentence": "किसी का आसरा करना सबसे बड़ी भूल है",
  "pronunciation_hi": "कि-सी का आ-स-रा कर-ना सब-से ब-ड़ी भूल है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'नचिकेता के तीसरे वरदान से जुड़ा वाक्य सही क्रम में बनाएँ:',
    'Build the sentence stating Nachiketa’s third boon in exact order:',
    NULL, NULL,
    '"नचिकेता ने" से आरंभ करें और "आत्मज्ञान माँगा" पर समाप्त करें।', 'Start with "नचिकेता ने" and finish with "आत्मज्ञान माँगा".',
    'सही क्रम: "नचिकेता ने यमराज से तीसरे वरदान में आत्मज्ञान माँगा"।', 'Exact order: "नचिकेता ने यमराज से तीसरे वरदान में आत्मज्ञान माँगा".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "नचिकेता के तीसरे वरदान का शुद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Nachiketa’s third boon",
  "grammar_formula": "कर्ता (नचिकेता ने) + अपादान (यमराज से) + अधिकरण (तीसरे वरदान में) + कर्म (आत्मज्ञान) + क्रिया",
  "tokens": [
    "नचिकेता",
    "ने",
    "यमराज",
    "से",
    "तीसरे",
    "वरदान",
    "में",
    "आत्मज्ञान",
    "माँगा"
  ],
  "distractors": [
    "सोना",
    "महल"
  ],
  "correct_sentence": "नचिकेता ने यमराज से तीसरे वरदान में आत्मज्ञान माँगा",
  "pronunciation_hi": "न-चि-के-ता ने य-म-राज से ती-स-रे व-र-दान में आत्-म-ज्ञान माँ-गा"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "नचिकेता क्यों दुखी हुआ?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Select the best 2/2 marks response for "Why did Nachiketa feel sad?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें सर्वमेध यज्ञ और बूढ़ी-दुर्बल गायों के दान का स्पष्ट उल्लेख हो।', 'Pick the answer mentioning both Sarvamedha Yajna and the donation of old, barren cows.',
    'सर्वमेध यज्ञ में सर्वस्व दान के नियम के विरुद्ध बूढ़ी व दूध न देने वाली गायों का दान देखकर पिता के अपयश की चिंता से नचिकेता दुखी हुआ।', 'Seeing his father donate old barren cows during Sarvamedha Yajna made Nachiketa worry about his father’s integrity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: नचिकेता की चिंता (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Nachiketa’s Concern (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "सर्वमेध यज्ञ में सर्वस्व दान का नियम था, किंतु पिता महर्षि वाजश्रवा द्वारा बूढ़ी व दूध न देने वाली गायें दान करते देख पिता के अपयश की चिंता से नचिकेता दुखी हुआ।",
      "label_en": "Sarvamedha Yajna required full charity, so seeing Sage Vajashrava donate old barren cows saddened Nachiketa over his father’s honour."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "नचिकेता इसलिए दुखी हुआ क्योंकि उसे यज्ञ में नए वस्त्र और मिठाइयाँ नहीं मिली थीं।",
      "label_en": "Nachiketa felt sad because he did not receive new clothes and sweets at the yajna."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "नचिकेता यमपुरी की यात्रा से बहुत डर गया था इसलिए वह रोने लगा।",
      "label_en": "Nachiketa was terrified of travelling to Yamapuri and started crying."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "वह अपने मित्रों के साथ खेलने जाना चाहता था पर पिता ने मना कर दिया।",
      "label_en": "He wanted to play with friends but his father refused permission."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"मानव बनो" कविता के कवि कौन हैं?',
    'Who is the poet of the poem "Manav Bano"?',
    $json$[{"key":"A","text_hi":"शिवमंगल सिंह सुमन","text_en":"Shivmangal Singh Suman"},{"key":"B","text_hi":"माखनलाल चतुर्वेदी","text_en":"Makhanlal Chaturvedi"},{"key":"C","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"},{"key":"D","text_hi":"मुकुटधर पांडेय","text_en":"Mukutdhar Pandey"}]$json$::jsonb, 'A',
    'प्रसिद्ध मानवतावादी कवि जिनका उपनाम "सुमन" है।', 'Renowned humanist poet with the pen name "Suman".',
    'किसलय भाग-2 के पाठ 1 "मानव बनो" के रचयिता शिवमंगल सिंह सुमन हैं।', 'Shivmangal Singh Suman composed "Manav Bano".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'कविता का मुख्य भाव', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'कविता "मानव बनो" के अनुसार मनुष्य की सबसे बड़ी भूल क्या है?',
    'According to "Manav Bano", what is a human’s greatest mistake?',
    $json$[{"key":"A","text_hi":"परिश्रम करना","text_en":"Working hard"},{"key":"B","text_hi":"किसी का आसरा करना","text_en":"Depending on others (aasra)"},{"key":"C","text_hi":"सत्य बोलना","text_en":"Speaking the truth"},{"key":"D","text_hi":"परोपकार करना","text_en":"Helping others"}]$json$::jsonb, 'B',
    '"पर भूल है सबसे बड़ी करना किसी का..." पंक्ति पूरी करें।', 'Complete the line: "Par bhool hai sabse badi karna kisi ka..."',
    'कवि ने दूसरों पर निर्भर रहने (आसरा करने) को मनुष्य की सबसे बड़ी भूल बताया है।', 'The poet calls relying on others (aasra) the greatest error.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'नचिकेता स्रोत', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"नचिकेता" पाठ किस प्राचीन भारतीय ग्रंथ पर आधारित है?',
    'On which ancient Indian scripture is the story "Nachiketa" based?',
    $json$[{"key":"A","text_hi":"रामायण","text_en":"Ramayana"},{"key":"B","text_hi":"पंचतंत्र","text_en":"Panchatantra"},{"key":"C","text_hi":"कठोपनिषद्","text_en":"Kathopanishad"},{"key":"D","text_hi":"हितोपदेश","text_en":"Hitopadesha"}]$json$::jsonb, 'C',
    'यह यम और नचिकेता के संवाद वाला प्रसिद्ध उपनिषद् है।', 'The celebrated Upanishad recording the Yama-Nachiketa dialogue.',
    'नचिकेता कथा प्रसिद्ध दार्शनिक ग्रंथ कठोपनिषद् से ली गई है।', 'The story of Nachiketa comes from the Kathopanishad.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'पात्र पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'नचिकेता के पिता का नाम क्या था जिन्होंने सर्वमेध यज्ञ किया था?',
    'What was the name of Nachiketa’s father who performed the Sarvamedha Yajna?',
    $json$[{"key":"A","text_hi":"महर्षि वाल्मीकि","text_en":"Sage Valmiki"},{"key":"B","text_hi":"महर्षि विश्वामित्र","text_en":"Sage Vishwamitra"},{"key":"C","text_hi":"महर्षि वशिष्ठ","text_en":"Sage Vashishtha"},{"key":"D","text_hi":"महर्षि वाजश्रवा","text_en":"Sage Vajashrava"}]$json$::jsonb, 'D',
    'कठोपनिषद् में वर्णित ऋषि जिनका नाम "वाज" से शुरू होता है।', 'The sage in Kathopanishad whose name begins with "Vaja".',
    'नचिकेता के पिता महर्षि वाजश्रवा थे जिन्होंने सर्वमेध यज्ञ का आयोजन किया था।', 'Nachiketa’s father was Sage Vajashrava.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'मुहावरा अर्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"अब हाथ मत अपने मलो" पंक्ति में "हाथ मलना" मुहावरे का क्या अर्थ है?',
    'What is the meaning of the idiom "haath malna" in "Ab haath mat apne malo"?',
    $json$[{"key":"A","text_hi":"पछताना","text_en":"To regret / repent"},{"key":"B","text_hi":"हाथ धोना","text_en":"To wash hands"},{"key":"C","text_hi":"युद्ध करना","text_en":"To fight a war"},{"key":"D","text_hi":"प्रसन्न होना","text_en":"To rejoice"}]$json$::jsonb, 'A',
    'अवसर चूक जाने के बाद मन में होने वाला भाव।', 'The feeling one experiences after missing an opportunity.',
    '"हाथ मलना" एक प्रसिद्ध हिंदी मुहावरा है जिसका अर्थ "पछताना" होता है।', '"Haath malna" means to feel regret or remorse.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'यमपुरी प्रतीक्षा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'नचिकेता को यमपुरी के मुख्य द्वार पर कितने दिनों तक निराहार प्रतीक्षा करनी पड़ी?',
    'For how many days did Nachiketa wait hungry at the gate of Yamapuri?',
    $json$[{"key":"A","text_hi":"एक दिन","text_en":"One day"},{"key":"B","text_hi":"तीन दिन","text_en":"Three days"},{"key":"C","text_hi":"सात दिन","text_en":"Seven days"},{"key":"D","text_hi":"दस दिन","text_en":"Ten days"}]$json$::jsonb, 'B',
    'जितने वरदान यमराज ने दिए, ठीक उतने ही दिन प्रतीक्षा की।', 'Equal to the number of boons Lord Yama granted him.',
    'नचिकेता ने तीन दिन-रात बिना खाए-पिए यमराज की प्रतीक्षा की, जिसके बदले यमराज ने उसे तीन वरदान दिए।', 'He fasted for three days and nights, earning three boons from Yama.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'काव्य पंक्ति भाव', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'कवि ने "अपने हृदय की भस्म से कर दो धरा को उर्वरा" द्वारा क्या प्रेरणा दी है?',
    'What does the poet inspire through "make the earth fertile with the ashes of your heart"?',
    $json$[{"key":"A","text_hi":"केवल अपने लिए धन संचय करना","text_en":"Hoarding wealth for oneself"},{"key":"B","text_hi":"खेती-बाड़ी छोड़कर शहर चले जाना","text_en":"Leaving farming for the city"},{"key":"C","text_hi":"अपने त्याग और कर्म से समाज व धरती को समृद्ध बनाना","text_en":"Enriching society and the earth through selfless struggle"},{"key":"D","text_hi":"दुख आने पर निराश होकर बैठ जाना","text_en":"Sitting passively in despair"}]$json$::jsonb, 'C',
    '"उर्वरा" का अर्थ उपजाऊ एवं कल्याणकारी सृजन से है।', '"Urvara" symbolizes fruitful, selfless contribution to society.',
    'कवि का आशय है कि मनुष्य का परिश्रम और त्याग इतना सार्थक हो कि उससे संपूर्ण समाज और धरती का कल्याण हो।', 'The poet calls for constructive sacrifice that enriches humanity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'वरदान क्रम विश्लेषण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'नचिकेता ने यमराज से तीसरे वरदान के रूप में क्या माँगा था?',
    'What did Nachiketa request from Lord Yama as his third boon?',
    $json$[{"key":"A","text_hi":"असीम स्वर्ण और राज्य","text_en":"Limitless gold and kingdom"},{"key":"B","text_hi":"सौ वर्ष की दीर्घायु","text_en":"A hundred-year lifespan"},{"key":"C","text_hi":"दिव्य रथ और सैनिक बल","text_en":"Divine chariots and armies"},{"key":"D","text_hi":"आत्मा और मृत्यु का रहस्य (आत्मज्ञान)","text_en":"The mystery of the Soul and Death (Self-Knowledge)"}]$json$::jsonb, 'D',
    'सभी भौतिक प्रलोभनों को ठुकराकर उसने सबसे श्रेष्ठ आध्यात्मिक सत्य माँगा।', 'Rejecting every material temptation, he sought ultimate spiritual truth.',
    'नचिकेता ने तीसरे वरदान में आत्मा के अमर स्वरूप और मृत्यु के रहस्य (आत्मज्ञान) की जिज्ञासा की।', 'For his third boon, Nachiketa asked for the secret of the soul and death.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'Exam Pool: प्रथम वरदान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'नचिकेता ने यमराज से पहले वरदान में किसकी भलाई माँगी थी?',
    'Whose well-being did Nachiketa seek in his very first boon?',
    $json$[{"key":"A","text_hi":"अपने पिता महर्षि वाजश्रवा का क्रोध शांत होने की","text_en":"Peace of mind for his father Sage Vajashrava"},{"key":"B","text_hi":"अपने लिए स्वर्ग के सिंहासन की","text_en":"A heavenly throne for himself"},{"key":"C","text_hi":"अमर शरीर की","text_en":"An immortal physical body"},{"key":"D","text_hi":"विशाल सेना की","text_en":"A mighty army"}]$json$::jsonb, 'A',
    'यह वरदान नचिकेता की अगाध पितृभक्ति को दर्शाता है।', 'This boon reflects Nachiketa’s profound filial devotion.',
    'पहले वरदान में नचिकेता ने माँगा कि उसके पिता का क्रोध शांत हो जाए और लौटने पर वे उसे प्रेमपूर्वक पहचानें।', 'Nachiketa first wished his father to become calm and recognize him affectionately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'Exam Pool: शब्दार्थ एवं विलोम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'मानव बनो कविता में प्रयुक्त शब्द "उर्वरा" का शुद्ध विलोम शब्द क्या है?',
    'What is the exact antonym of the word "Urvara" used in "Manav Bano"?',
    $json$[{"key":"A","text_hi":"उपजाऊ","text_en":"Fertile"},{"key":"B","text_hi":"ऊसर","text_en":"Barren (Usar)"},{"key":"C","text_hi":"सुंदर","text_en":"Beautiful"},{"key":"D","text_hi":"सफल","text_en":"Successful"}]$json$::jsonb, 'B',
    'जिस भूमि में कोई फसल न उगे उसे क्या कहते हैं?', 'Term for land incapable of growing crops.',
    '"उर्वरा" (उपजाऊ) का सटीक विलोम शब्द "ऊसर" (बंजर) होता है।', 'The exact antonym of *Urvara* (fertile) is *Usar* (barren).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'Exam Pool: यज्ञ का नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'महर्षि वाजश्रवा द्वारा आयोजित उस महायज्ञ का क्या नाम था जिसमें सर्वस्व दान करना था?',
    'What was the name of the grand sacrifice performed by Sage Vajashrava?',
    $json$[{"key":"A","text_hi":"अश्वमेध यज्ञ","text_en":"Ashwamedha Yajna"},{"key":"B","text_hi":"राजसूय यज्ञ","text_en":"Rajasuya Yajna"},{"key":"C","text_hi":"सर्वमेध यज्ञ","text_en":"Sarvamedha Yajna"},{"key":"D","text_hi":"पुत्रेष्टि यज्ञ","text_en":"Putreshti Yajna"}]$json$::jsonb, 'C',
    '"सर्व" (सब कुछ) दान करने से जुड़ा यज्ञ।', 'The sacrifice whose prefix "Sarva" means everything.',
    'महर्षि वाजश्रवा ने सर्वमेध यज्ञ किया था, जिसमें यजमान को अपना सर्वस्व दान करना होता था।', 'Sage Vajashrava performed the Sarvamedha Yajna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'Exam Pool: द्वितीय वरदान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'यमराज से दूसरे वरदान में नचिकेता ने किस विद्या का ज्ञान प्राप्त किया?',
    'Which sacred knowledge did Nachiketa obtain from Yama in his second boon?',
    $json$[{"key":"A","text_hi":"धनुर्विद्या","text_en":"Archery"},{"key":"B","text_hi":"संगीत विद्या","text_en":"Music"},{"key":"C","text_hi":"चिकित्सा विद्या","text_en":"Medicine"},{"key":"D","text_hi":"अग्निविद्या","text_en":"Agnividya (Sacred Fire Knowledge)"}]$json$::jsonb, 'D',
    'यमराज ने प्रसन्न होकर इस विद्या का नाम "नचिकेताग्नि" रखा था।', 'Yama named this sacred discipline "Nachiketagni".',
    'दूसरे वरदान में नचिकेता ने भय और शोक से मुक्ति दिलाने वाली अग्निविद्या का ज्ञान प्राप्त किया।', 'For his second boon, Nachiketa received Agnividya, the sacred knowledge of fire.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"मानव बनो" कविता में कवि ने मनुष्य को किन-किन बातों से बचने और क्या करने की प्रेरणा दी है?',
    'In the poem "Manav Bano", what does the poet warn humans to avoid and what does he urge them to do?',
    NULL, NULL,
    'दो स्पष्ट बिंदु लिखें: (1) आसरा, आँसू व पछतावे से बचना; (2) स्वावलंबन, हुंकार और सृजनशील त्याग।', 'Cover two points: avoiding dependency/regret, and embracing self-reliance/creative sacrifice.',
    NULL, NULL,
    'कवि **शिवमंगल सिंह सुमन** ने *"मानव बनो"* कविता में मनुष्य को निम्नलिखित प्रेरणाएँ दी हैं:
1. **क्या न करें:** किसी दूसरे के भरोसे (आसरा) न बैठें, संकट में आँसू बहाकर हाथ न फैलाएँ और अवसर बीतने पर हाथ मलकर न पछताएँ।
2. **क्या करें:** स्वावलंबी और निर्भीक बनकर कर्म की हुंकार भरें तथा अपने त्याग व परिश्रम से इस धरती को उर्वरा (समृद्ध) बनाएँ।', 'In *"Manav Bano"*, poet **Shivmangal Singh Suman** guides humanity as follows:
1. **What to avoid:** Do not rely on others, beg with helpless tears, or wring hands in vain regret.
2. **What to do:** Stand self-reliant with bold resolve and enrich the earth through constructive sacrifice and hard work.',
    $json$[{"cue_hi":"त्यागें: आसरा, अश्रु, हाथ फैलाना, हाथ मलना","cue_en":"Avoid: dependency, tears, begging, regret"},{"cue_hi":"अपनाएँ: स्वावलंबन, हुंकार, धरा को उर्वरा बनाना","cue_en":"Adopt: self-reliance, resolve, enriching earth"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"परनिर्भरता, आँसू व पछतावे से बचने का स्पष्ट उल्लेख","criterion_en":"Mentioning rejection of dependency, tears, and regret"},{"step_no":2,"marks":1,"criterion_hi":"स्वावलंबन, साहस और सृजनशील कर्म की प्रेरणा का उल्लेख","criterion_en":"Stating self-reliance, courage, and constructive effort"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0001-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch1', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'नचिकेता कौन था? उसने यमराज से कौन-कौन से तीन वरदान माँगे और उसके चरित्र से हमें क्या शिक्षा मिलती है?',
    'Who was Nachiketa? Which three boons did he ask from Yama, and what moral lessons does his character teach us?',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: परिचय, यमपुरी प्रसंग, तीनों वरदान, और चरित्र की शिक्षा।', 'Organize under 4 headings: Introduction, Yamapuri episode, Three Boons, and Moral Lessons.',
    NULL, NULL,
    '**नचिकेता** प्राचीन ग्रंथ *कठोपनिषद्* का अमर बाल-पात्र और महर्षि वाजश्रवा का सत्यनिष्ठ, आज्ञाकारी व जिज्ञासु पुत्र था।
1. **यज्ञ और यमपुरी प्रसंग:** महर्षि वाजश्रवा के *सर्वमेध यज्ञ* में बूढ़ी गायों का दान देखकर नचिकेता ने पिता से पूछा कि वे उसे किसे दान देंगे। क्रुद्ध पिता ने कहा—"तुम्हें यमराज को देता हूँ।" पिता के वचन की रक्षा के लिए नचिकेता यमपुरी गया और द्वार पर तीन दिन-रात निराहार प्रतीक्षा की।
2. **प्रथम व द्वितीय वरदान:** प्रसन्न यमराज से पहले वरदान में नचिकेता ने पिता के क्रोध की शांति व स्नेह माँगा, तथा दूसरे वरदान में लोककल्याणकारी **अग्निविद्या** का ज्ञान माँगा।
3. **तृतीय वरदान:** दीर्घायु, धन-राज्य व भोग-विलास के सभी प्रलोभनों को नश्वर कहकर ठुकराते हुए उसने तीसरे वर में **आत्मा और मृत्यु का रहस्य (आत्मज्ञान)** प्राप्त किया।
4. **चरित्र से शिक्षा:** नचिकेता हमें सिखाता है कि सत्यनिष्ठा, पितृभक्ति, धैर्य और ज्ञान के प्रति निष्ठा किसी भी भौतिक सुख से कहीं अधिक श्रेष्ठ होती है।', '**Nachiketa**, the immortal boy-hero of the *Kathopanishad*, was the truthful and inquisitive son of Sage Vajashrava.
1. **Yajna & Yamapuri:** Troubled by his father donating frail cows in the *Sarvamedha Yajna*, Nachiketa asked whom he would be gifted to. Honoring his father’s angry vow, he travelled to Yamapuri and fasted at the gate for three days.
2. **First & Second Boons:** Pleased with his discipline, Yama granted his first boon—his father’s calm welcome—and his second boon—the sacred fire knowledge (*Agnividya*).
3. **Third Boon:** Declining wealth, longevity, and kingdoms as perishable, he insisted on eternal **Self-Knowledge**.
4. **Lesson:** Nachiketa inspires us to place truth, filial duty, patience, and true wisdom above fleeting material attractions.',
    $json$[{"cue_hi":"परिचय: कठोपनिषद्, महर्षि वाजश्रवा, सर्वमेध यज्ञ","cue_en":"Intro: Kathopanishad, Sage Vajashrava, Sarvamedha Yajna"},{"cue_hi":"3 दिन निराहार प्रतीक्षा -> 3 वरदान","cue_en":"3 days fasting -> 3 boons"},{"cue_hi":"वर 1: पिता की शांति | वर 2: अग्निविद्या | वर 3: आत्मज्ञान","cue_en":"Boon 1: Father’s peace | Boon 2: Agnividya | Boon 3: Self-Knowledge"},{"cue_hi":"शिक्षा: सत्य, पितृभक्ति, धैर्य, लोभ-त्याग","cue_en":"Lessons: truth, filial duty, patience, non-greed"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नचिकेता व महर्षि वाजश्रवा का सटीक परिचय और सर्वमेध यज्ञ प्रसंग","criterion_en":"Accurate intro of Nachiketa, Vajashrava, and Sarvamedha Yajna"},{"step_no":2,"marks":1.5,"criterion_hi":"यमपुरी में तीन दिन प्रतीक्षा तथा प्रथम व द्वितीय वरदान का वर्णन","criterion_en":"3-day wait and explanation of Boons 1 and 2"},{"step_no":3,"marks":1.5,"criterion_hi":"प्रलोभन त्यागकर तृतीय वरदान (आत्मज्ञान) की प्राप्ति","criterion_en":"Refusing temptations and receiving Boon 3 (Self-Knowledge)"},{"step_no":4,"marks":1,"criterion_hi":"सत्यनिष्ठा, पितृभक्ति व ज्ञान-प्रेम का निष्कर्ष","criterion_en":"Concluding moral lessons from Nachiketa’s character"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-9-SIL-NHI-CH2 — Pushp Ki Abhilasha (Makhanlal Chaturvedi) & Dani Ped (Shel Silverstein)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: पुष्प की अभिलाषा एवं दानी पेड़ (पाठ 3–4)",
  "title_en": "30-Second Mindmap: Pushp Ki Abhilasha & Dani Ped (Lessons 3–4)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-2-root",
    "label_hi": "पुष्प की अभिलाषा एवं दानी पेड़",
    "label_en": "Pushp Ki Abhilasha & Dani Ped",
    "subtitle_hi": "किसलय भाग-2, पाठ 3–4 · राष्ट्रभक्ति व निस्वार्थ त्याग",
    "subtitle_en": "Kislay Part-2, Ch 3–4 · Patriotism & Selfless Love"
  },
  "branches": [
    {
      "id": "nhl9-2-b1",
      "label_hi": "1. पुष्प की अभिलाषा — कवि",
      "label_en": "1. Pushp Ki Abhilasha — Poet",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl9-2-b1a",
          "label_hi": "कवि: माखनलाल चतुर्वेदी (उपनाम: एक भारतीय आत्मा)",
          "label_en": "Poet: Makhanlal Chaturvedi (\"Ek Bharatiya Atma\")"
        },
        {
          "id": "nhl9-2-b1b",
          "label_hi": "रचना-भाव: स्वाधीनता संग्राम की अमर देशभक्ति कविता",
          "label_en": "Theme: Immortal patriotic lyric of India’s freedom struggle"
        }
      ]
    },
    {
      "id": "nhl9-2-b2",
      "label_hi": "2. पुष्प की अस्वीकृति व कामना",
      "label_en": "2. What the Flower Rejects & Desires",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-2-b2a",
          "label_hi": "चाह नहीं: सुरबाला के गहने, प्रेमी-माला, सम्राट का शव, देवों का सिर",
          "label_en": "Rejects: maiden’s ornaments, lover’s garland, king’s bier, gods’ heads"
        },
        {
          "id": "nhl9-2-b2b",
          "label_hi": "सच्ची चाह: वनमाली मुझे मातृभूमि के वीरों के पथ पर फेंक देना",
          "label_en": "True wish: scatter me on the path of heroes defending the motherland"
        }
      ]
    },
    {
      "id": "nhl9-2-b3",
      "label_hi": "3. दानी पेड़ — त्याग के चरण",
      "label_en": "3. The Giving Tree — Stages of Sacrifice",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-2-b3a",
          "label_hi": "मूल लेखक: शैल सिल्वरस्टीन (द गिविंग ट्री का हिंदी रूपांतरण)",
          "label_en": "Original Author: Shel Silverstein (Hindi adaptation of The Giving Tree)"
        },
        {
          "id": "nhl9-2-b3b",
          "label_hi": "बचपन: पत्तियाँ/झूला -> युवा: सेब व शाखाएँ -> प्रौढ़: तना -> वृद्ध: ठूँठ",
          "label_en": "Child: leaves/swing -> Youth: apples & branches -> Adult: trunk -> Old: stump"
        }
      ]
    },
    {
      "id": "nhl9-2-b4",
      "label_hi": "4. प्रकृति व कृतज्ञता का संदेश",
      "label_en": "4. Nature & Gratitude Message",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-2-b4a",
          "label_hi": "पेड़ = माता-पिता और प्रकृति के निस्वार्थ प्रेम का प्रतीक",
          "label_en": "Tree = symbol of selfless parental love and nature’s generosity"
        },
        {
          "id": "nhl9-2-b4b",
          "label_hi": "मानव को स्वार्थ त्यागकर वृक्षों व बड़ों का संरक्षण करना चाहिए",
          "label_en": "Humans must shed selfishness and protect trees and elders"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-2-sec1",
    "order": 1,
    "heading_hi": "1. पुष्प की अभिलाषा: माखनलाल चतुर्वेदी एवं संपूर्ण कविता का सप्रसंग भावार्थ",
    "heading_en": "1. Pushp Ki Abhilasha: Makhanlal Chaturvedi & Complete Poem Meaning",
    "analogy_hi": "सोचिए गणतंत्र दिवस पर बिहार के किसी विद्यालय में एक फूल से पूछा जाए कि तुम मंच के गुलदस्ते में सजना चाहोगे या देश की रक्षा में शहीद हुए वीर जवानों के स्मारक-पथ पर बिछना चाहोगे? देशप्रेम की यही सर्वोच्च भावना एक छोटे-से पुष्प के मुख से **माखनलाल चतुर्वेदी** ने व्यक्त की है।",
    "analogy_en": "Imagine asking a flower on Republic Day whether it prefers a VIP bouquet or the pathway walked by brave soldiers defending the motherland. Makhanlal Chaturvedi captures this supreme patriotism through a humble flower’s voice.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पुष्प की अभिलाषा — चार अस्वीकृत सुख बनाम एकमात्र देशभक्ति कामना",
      "title_en": "Pushp Ki Abhilasha — Four Rejected Honours vs. One Patriotic Wish",
      "caption_hi": "सुख-वैभव व सम्मान से ऊपर मातृभूमि के वीरों का पथ",
      "caption_en": "The path of patriots stands above beauty, romance, royalty, and pride",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 252,
          "rx": 14,
          "fill": "#FFF7ED",
          "stroke": "#FDBA74",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 34,
          "width": 250,
          "height": 42,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 155,
          "y": 60,
          "text_hi": "1. सुरबाला के गहनों में गूँथा जाना (चाह नहीं)",
          "text_en": "1. Maiden’s ornaments (Rejected)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 88,
          "width": 250,
          "height": 42,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 155,
          "y": 114,
          "text_hi": "2. प्रेमी-माला में बिंधना (चाह नहीं)",
          "text_en": "2. Lover’s garland (Rejected)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 142,
          "width": 250,
          "height": 42,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 155,
          "y": 168,
          "text_hi": "3. सम्राटों के शव पर डाला जाना (चाह नहीं)",
          "text_en": "3. Emperor’s bier (Rejected)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 196,
          "width": 250,
          "height": 42,
          "rx": 8,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 155,
          "y": 222,
          "text_hi": "4. देवों के सिर पर चढ़ इठलाना (चाह नहीं)",
          "text_en": "4. Gods’ heads & pride (Rejected)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 286,
          "y1": 138,
          "x2": 344,
          "y2": 138,
          "stroke": "#B45309",
          "strokeWidth": 3
        },
        {
          "kind": "rect",
          "x": 350,
          "y": 56,
          "width": 258,
          "height": 164,
          "rx": 14,
          "fill": "#065F46",
          "stroke": "#064E3B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 479,
          "y": 92,
          "text_hi": "पुष्प की एकमात्र अभिलाषा",
          "text_en": "The Flower’s Sole Wish",
          "fill": "#FDE68A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 479,
          "y": 126,
          "text_hi": "हे वनमाली! मुझे तोड़कर",
          "text_en": "O Gardener! Pluck me and",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 479,
          "y": 154,
          "text_hi": "मातृभूमि पर शीश चढ़ाने वाले",
          "text_en": "cast me onto the pathway",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 479,
          "y": 182,
          "text_hi": "वीर सैनिकों के पथ पर फेंक देना।",
          "text_en": "of brave patriots defending India.",
          "fill": "#A7F3D0",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय — माखनलाल चतुर्वेदी (\"एक भारतीय आत्मा\")\n- **जन्म:** 4 अप्रैल 1889, बाबई (होशंगाबाद, मध्य प्रदेश); **निधन:** 30 जनवरी 1968।\n- **उपनाम व सम्मान:** **\"एक भारतीय आत्मा\"** के नाम से विख्यात; *हिमतरंगिणी* के लिए प्रथम साहित्य अकादमी पुरस्कार (1955) एवं पद्म भूषण।\n- **प्रमुख रचनाएँ:** *हिमकिरीटिनी*, *हिमतरंगिणी*, *माता*, *युगचरण*।\n\n### संपूर्ण मूल कविता एवं भावार्थ\n> *\"चाह नहीं मैं सुरबाला के गहनों में गूँथा जाऊँ,*\n> *चाह नहीं प्रेमी-माला में बिंध प्यारी को ललचाऊँ,*\n> *चाह नहीं सम्राटों के शव पर हे हरि डाला जाऊँ,*\n> *चाह नहीं देवों के सिर पर चढ़ूँ भाग्य पर इठलाऊँ।*\n> *मुझे तोड़ लेना वनमाली, उस पथ पर देना तुम फेंक,*\n> *मातृभूमि पर शीश चढ़ाने जिस पथ जावें वीर अनेक॥\"*\n\n- **सरल भावार्थ:** पुष्प अपनी हार्दिक इच्छा प्रकट करते हुए कहता है कि मेरी यह कामना नहीं है कि मुझे किसी देवकन्या (सुरबाला) के आभूषणों में गूँथा जाए, न ही प्रेमी की माला में पिरोकर किसी को आकर्षित करूँ। मुझे बड़े-बड़े राजाओं-सम्राटों के शव पर चढ़ने या देवताओं के मस्तक पर विराजमान होकर अपने भाग्य पर अभिमान (इठलाने) करने की भी इच्छा नहीं है। हे वनमाली! मेरी एकमात्र विनती है कि तुम मुझे डाली से तोड़कर उस पवित्र मार्ग पर फेंक देना, जिस मार्ग से होकर अनेक वीर सैनिक अपनी **मातृभूमि की रक्षा के लिए अपने प्राणों का बलिदान (शीश चढ़ाने)** करने जा रहे हों।",
    "concept_md_en": "### Poet Profile — Makhanlal Chaturvedi (\"Ek Bharatiya Atma\")\n- **Born:** 4 April 1889 (Babai, MP); celebrated nationalist poet and first recipient of the Sahitya Akademi Award (*Himtarangini*, 1955).\n\n### Complete Poem Summary\n- The flower declines four coveted honours: adorning a celestial maiden (*Surbala*), gracing a lover’s garland, resting upon an emperor’s funeral bier, or sitting proudly atop deities’ heads.\n- Its sole plea to the gardener (*Vanmali*) is to be plucked and scattered along the road walked by brave patriots going to sacrifice their lives for the motherland.",
    "exam_tip_hi": "OMR में दो प्रश्न अत्यंत प्रसिद्ध हैं: (1) **\"एक भारतीय आत्मा\" किस कवि को कहा जाता है?** (माखनलाल चतुर्वेदी), (2) **पुष्प किससे प्रार्थना करता है?** (**वनमाली** से)।",
    "exam_tip_en": "Two sure-shot OMR points: **\"Ek Bharatiya Atma\"** = Makhanlal Chaturvedi; the flower addresses the **Vanmali (gardener)**.",
    "glossary_terms": [
      {
        "term_hi": "सुरबाला",
        "term_en": "Celestial Maiden",
        "pronunciation_hi": "सु-र-बा-ला",
        "definition_hi": "देवकन्या या अप्सरा (सुंदर युवती)।",
        "definition_en": "A heavenly maiden or nymph."
      },
      {
        "term_hi": "इठलाना",
        "term_en": "To Boast / Take Pride",
        "pronunciation_hi": "इ-ठ-ला-ना",
        "definition_hi": "घमंड या गर्व के साथ अकड़ दिखाना।",
        "definition_en": "To feel proud, boastful, or vain."
      },
      {
        "term_hi": "वनमाली",
        "term_en": "Gardener / Forest Keeper",
        "pronunciation_hi": "व-न-मा-ली",
        "definition_hi": "उपवन या बाग की देखभाल करने वाला माली।",
        "definition_en": "The gardener who tends the garden or woods."
      }
    ],
    "quick_check": {
      "q_hi": "पुष्प देवों के सिर पर क्यों नहीं चढ़ना चाहता?",
      "q_en": "Why does the flower not wish to be placed on the heads of deities?",
      "answer_hi": "क्योंकि वह अपने **भाग्य पर इठलाना (अभिमान करना)** नहीं चाहता; उसे इससे कहीं अधिक गौरव **मातृभूमि के वीरों के चरणों के पथ** पर बिछने में दिखता है।",
      "answer_en": "Because it does not want to grow **boastful over its luck**; it considers serving the path of patriots far nobler."
    }
  },
  {
    "id": "nhl9-2-sec2",
    "order": 2,
    "heading_hi": "2. दानी पेड़: शैल सिल्वरस्टीन की विश्वप्रसिद्ध कहानी और त्याग के पाँच चरण",
    "heading_en": "2. Dani Ped (The Giving Tree): Shel Silverstein’s Classic & Five Stages of Giving",
    "analogy_hi": "बिहार के गाँवों में घर के आँगन या बगीचे का आम-सेब का पेड़ पीढ़ियों तक हमें छाया, फल, दातुन और लकड़ी देता है, पर कभी बदले में कुछ नहीं माँगता। ठीक वैसे ही **\"दानी पेड़\"** कहानी में एक सेब का पेड़ अपने मित्र लड़के के लिए अपना सर्वस्व देकर भी हर बार संतुष्ट रहता है।",
    "analogy_en": "Like a village orchard tree in Bihar that silently offers shade, fruit, and timber across generations without asking anything in return, the apple tree in \"Dani Ped\" gives everything it owns to make the boy happy.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "दानी पेड़ कहानी — बालक की बढ़ती उम्र और पेड़ का निस्वार्थ समर्पण",
      "title_en": "The Giving Tree — The Boy’s Growing Demands & Tree’s Selfless Sacrifice",
      "caption_hi": "बचपन के निश्छल प्रेम से वृद्धावस्था के शांत ठूँठ तक की मर्मस्पर्शी यात्रा",
      "caption_en": "From innocent childhood joy to the quiet stump of old age",
      "events": [
        {
          "year": "1. बचपन",
          "title_hi": "पत्तियों का ताज, तने पर चढ़ना और सेब खाना",
          "title_en": "Leaf Crown, Swinging & Eating Apples",
          "detail_hi": "छोटा लड़का रोज़ पेड़ के पास आता, पत्तियों का ताज बनाता, शाखाओं पर झूलता, सेब खाता और छाया में सो जाता। पेड़ बहुत खुश था।",
          "detail_en": "The little boy played daily, wore leaf crowns, swung on branches, ate apples, and slept in shade. The tree was joyful.",
          "highlight": true
        },
        {
          "year": "2. युवावस्था",
          "title_hi": "पैसों की माँग -> पेड़ ने अपने सारे सेब दे दिए",
          "title_en": "Need for Money -> Tree Gave All Its Apples",
          "detail_hi": "बड़ा होकर लड़के ने पैसे माँगे। पेड़ ने कहा मेरे पास पैसे नहीं हैं, मेरे सेब ले जाकर बाज़ार में बेच दो।",
          "detail_en": "Seeking money, the boy took and sold all the tree’s apples in the market."
        },
        {
          "year": "3. गृहस्थ जीवन",
          "title_hi": "घर बनाने की माँग -> पेड़ ने अपनी शाखाएँ दे दीं",
          "title_en": "Need for a House -> Tree Gave Its Branches",
          "detail_hi": "विवाह व परिवार के लिए घर चाहिए था। पेड़ ने अपनी सारी हरी-भरी शाखाएँ काटकर घर बनाने के लिए दे दीं।",
          "detail_en": "Needing a home for his family, the man cut off all the tree’s branches."
        },
        {
          "year": "4. प्रौढ़ावस्था",
          "title_hi": "दूर जाने हेतु नाव -> पेड़ ने अपना तना दे दिया",
          "title_en": "Need for a Boat -> Tree Gave Its Trunk",
          "detail_hi": "व्यापार व दूर यात्रा के लिए नाव चाहिए थी। पेड़ ने अपना मजबूत तना काटकर नाव बनाने की अनुमति दे दी।",
          "detail_en": "Wanting a boat to sail away, the man cut down the tree’s sturdy trunk."
        },
        {
          "year": "5. वृद्धावस्था",
          "title_hi": "थककर विश्राम की इच्छा -> पेड़ ने अपना ठूँठ दे दिया",
          "title_en": "Weary Old Age -> Tree Offered Its Stump",
          "detail_hi": "बूढ़े हो चुके व्यक्ति को केवल बैठकर आराम करने की जगह चाहिए थी। पेड़ ने अपना ठूँठ प्रस्तुत किया और फिर खुश हुआ।",
          "detail_en": "Now old and tired, the man needed only a quiet seat; the tree offered its stump and was happy again.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### कहानी का मूल परिचय\n- **मूल लेखक:** प्रसिद्ध अमेरिकी लेखक व चित्रकार **शैल सिल्वरस्टीन (Shel Silverstein)** की विश्वप्रसिद्ध कथा ***The Giving Tree*** का सरल हिंदी रूपांतरण।\n- **मुख्य पात्र:** एक अत्यंत दयालु **सेब का पेड़** और उसका मित्र **लड़का** (जो कहानी के साथ युवा, प्रौढ़ और अंततः वृद्ध हो जाता है)।\n\n### कहानी का भावनात्मक और प्रतीकात्मक अर्थ\n1. **माता-पिता का निस्वार्थ प्रेम:** जिस प्रकार माता-पिता अपनी संतान के सुख के लिए अपना सारा जीवन, श्रम और संसाधन न्यौछावर कर देते हैं और बदले में केवल संतान की खुशी चाहते हैं, ठीक उसी प्रकार दानी पेड़ ने अपने फल, शाखाएँ, तना और अंत में ठूँठ तक समर्पित कर दिया।\n2. **मनुष्य का बढ़ता स्वार्थ:** बचपन में लड़का पेड़ से निश्छल प्रेम करता था, किंतु बड़ा होते ही वह केवल अपनी ज़रूरतों (पैसा, घर, नाव) के समय पेड़ के पास आता है। यह आधुनिक मनुष्य द्वारा **प्रकृति के अंधाधुंध दोहन** का सजीव चित्रण है।\n3. **पेड़ का संतोष:** सब कुछ खोकर केवल एक **ठूँठ** रह जाने पर भी जब बूढ़ा व्यक्ति उस पर बैठकर विश्राम करता है, तब भी पेड़ खुश होता है — यही सच्चे त्याग की पराकाष्ठा है।",
    "concept_md_en": "### Story Overview\n- **Original Author:** Shel Silverstein’s world-famous classic *The Giving Tree*, adapted into Hindi for Kislay Part-2.\n- **Symbolism:** The apple tree embodies both **unconditional parental love** and **Mother Nature’s generosity**, while the boy’s changing demands expose human selfishness and ecological exploitation.\n- **Climax:** Reduced to a mere **stump (thoonth)**, the tree still finds joy when the tired old man sits upon it to rest.",
    "exam_tip_hi": "कहानी के क्रम को ठीक-ठीक याद रखें: **पत्ते/छाया (बचपन) -> सेब (पैसा) -> शाखाएँ (घर) -> तना (नाव) -> ठूँठ (विश्राम)**। इस क्रम से हर OMR प्रश्न हल हो जाएगा।",
    "exam_tip_en": "Memorize the exact gift sequence: **Leaves/Shade -> Apples (Money) -> Branches (House) -> Trunk (Boat) -> Stump (Rest)**.",
    "glossary_terms": [
      {
        "term_hi": "ठूँठ",
        "term_en": "Tree Stump",
        "pronunciation_hi": "ठूँठ",
        "definition_hi": "पेड़ का तना और डालियाँ कट जाने के बाद ज़मीन से लगा हुआ बचा निचला भाग।",
        "definition_en": "The bottom base of a tree remaining in the ground after trunk and branches are cut."
      },
      {
        "term_hi": "निस्वार्थ",
        "term_en": "Selfless / Unconditional",
        "pronunciation_hi": "निस्-वार्थ",
        "definition_hi": "बिना किसी व्यक्तिगत लाभ या बदले की अपेक्षा किए किया गया उपकार।",
        "definition_en": "Acting out of pure care without expecting personal gain in return."
      }
    ],
    "quick_check": {
      "q_hi": "युवक ने नाव बनाने के लिए पेड़ से कौन-सा भाग माँगा था?",
      "q_en": "Which part of the tree did the man take to build a boat?",
      "answer_hi": "उसने नाव बनाने के लिए पेड़ का **तना** काट लिया था।",
      "answer_en": "He cut down the tree’s **trunk (tana)** to build a boat."
    }
  },
  {
    "id": "nhl9-2-sec3",
    "order": 3,
    "heading_hi": "3. दानी पेड़ से पर्यावरण संरक्षण एवं मानवीय संवेदना की सीख",
    "heading_en": "3. Ecological Conservation & Human Empathy Lessons from Dani Ped",
    "analogy_hi": "गर्मी के मौसम में बिहार में जब लू चलती है, तब सड़क किनारे खड़े एक अकेले पेड़ की छाँव राहगीरों के लिए जीवनदान बन जाती है। \"दानी पेड़\" हमें चेताता है कि यदि हम केवल पेड़ काटते रहे और नए पौधे न लगाए, तो एक दिन केवल सूखे ठूँठ ही बचेंगे।",
    "analogy_en": "During scorching Bihar summer winds, a lone roadside tree saves weary travellers. \"Dani Ped\" warns that unchecked felling without replanting leaves only barren stumps behind.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "वृक्षों से हमें क्या मिलता है बनाम हमारा कर्तव्य",
      "title_en": "What Trees Give Us vs. Our Duty Toward Nature",
      "caption_hi": "दानी पेड़ कहानी का व्यावहारिक पर्यावरण संदेश",
      "caption_en": "Practical environmental takeaway from The Giving Tree",
      "direction": "TB",
      "steps": [
        {
          "id": "dp1",
          "label_hi": "प्रकृति का उपहार (सेब, छाया, शाखाएँ, ऑक्सीजन)",
          "label_en": "Gifts of Nature (Fruit, Shade, Wood, Oxygen)",
          "detail_hi": "वृक्ष बिना किसी स्वार्थ के जीवन भर मनुष्य की सेवा करते हैं",
          "detail_en": "Trees sustain humanity selflessly throughout their lives",
          "accent": "emerald"
        },
        {
          "id": "dp2",
          "label_hi": "मानव का अंधाधुंध दोहन (पेड़ का ठूँठ बनना)",
          "label_en": "Unchecked Exploitation (Tree Reduced to a Stump)",
          "detail_hi": "स्वार्थ और लालच में वनों की कटाई से पर्यावरण संकट",
          "detail_en": "Greed and deforestation trigger ecological crisis",
          "accent": "amber"
        },
        {
          "id": "dp3",
          "label_hi": "हमारा संवेदनशील कर्तव्य (वृक्षारोपण व कृतज्ञता)",
          "label_en": "Our Responsible Duty (Planting & Gratitude)",
          "detail_hi": "नए पौधे लगाना, वनों की रक्षा व माता-पिता का सम्मान करना",
          "detail_en": "Planting saplings, protecting forests, and honouring elders",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "dp1",
          "to": "dp2",
          "label_hi": "असंवेदनशील उपयोग",
          "label_en": "Selfish overuse"
        },
        {
          "from": "dp2",
          "to": "dp3",
          "label_hi": "जागरूकता व सुधार",
          "label_en": "Awareness & reform"
        }
      ]
    },
    "concept_md_hi": "### कहानी के दो प्रमुख जीवन-संदेश\n1. **वृक्ष संरक्षण (पर्यावरण चेतना):** पेड़ केवल लकड़ी का स्रोत नहीं, बल्कि जीवित मित्र हैं जो हमें फल, छाया, शुद्ध हवा और वर्षा देते हैं। यदि मनुष्य केवल लेता रहे और वृक्षों की देखभाल न करे, तो जीवन स्वयं संकट में पड़ जाएगा।\n2. **संबंधों में कृतज्ञता:** कहानी का पेड़ उन माता-पिता और बुजुर्गों का भी प्रतीक है जो बच्चों की हर इच्छा पूरी करते हैं। बच्चों का कर्तव्य है कि वे केवल ज़रूरत पड़ने पर नहीं, बल्कि हर अवस्था में अपने माता-पिता का आदर और सेवा करें।",
    "concept_md_en": "### Two Core Life Messages\n1. **Environmental Stewardship:** Trees are living friends supplying fruit, shade, clean air, and rainfall; reckless cutting endangers human survival.\n2. **Gratitude in Relationships:** Just as the tree mirrors selfless parents, children must care for parents and elders out of love rather than convenience.",
    "exam_tip_hi": "दीर्घ उत्तरीय में *\"पेड़ को दानी क्यों कहा गया है?\"* पूछा जाए तो **फल, छाया, शाखाएँ, तना और ठूँठ** — पाँचों का क्रम से उल्लेख करके माता-पिता के त्याग से इसकी तुलना अवश्य करें।",
    "exam_tip_en": "For the 5M question *\"Why is the tree called generous (Dani)?\"*, list all five gifts in sequence and connect them to selfless parental love.",
    "glossary_terms": [
      {
        "term_hi": "कृतज्ञता",
        "term_en": "Gratitude / Thankfulness",
        "pronunciation_hi": "कृ-त-ज्ञ-ता",
        "definition_hi": "किसी के किए हुए उपकार को मानने और सम्मान देने का भाव।",
        "definition_en": "Appreciation and acknowledgment for another’s kindness."
      },
      {
        "term_hi": "पर्यावरण संरक्षण",
        "term_en": "Environmental Conservation",
        "pronunciation_hi": "पर्-या-व-रण सं-र-क्षण",
        "definition_hi": "वृक्षों, जल, वायु और प्रकृति की सुरक्षा व संवर्धन करना।",
        "definition_en": "Protecting and nurturing trees, water, air, and ecosystems."
      }
    ],
    "quick_check": {
      "q_hi": "पेड़ के पास जब कुछ भी नहीं बचा, तब भी वह बूढ़े व्यक्ति के काम कैसे आया?",
      "q_en": "When nothing remained of the tree, how did it still serve the old man?",
      "answer_hi": "पेड़ ने अपना बचा हुआ **ठूँठ** बूढ़े व्यक्ति के **बैठकर विश्राम करने** के लिए दे दिया।",
      "answer_en": "The tree offered its remaining **stump** so the weary old man could **sit and rest**."
    }
  },
  {
    "id": "nhl9-2-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 3 व 4 का तुलनात्मक अध्ययन, पर्यायवाची एवं व्याकरण बिंदु",
    "heading_en": "4. Comparative Study, Synonyms & Grammar Points (Lessons 3 & 4)",
    "analogy_hi": "पुष्प अपनी कोमल पंखुड़ियाँ **मातृभूमि के वीरों** पर न्यौछावर करना चाहता है और सेब का पेड़ अपना पूरा अस्तित्व **मित्र मानव** के सुख के लिए सौंप देता है — दोनों पाठों का केंद्रीय सूत्र **निस्वार्थ त्याग** है।",
    "analogy_en": "The flower longs to offer itself for defenders of the motherland, and the tree sacrifices its entire being for its friend — both lessons unite around **selfless sacrifice**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पुष्प की अभिलाषा बनाम दानी पेड़ — सटीक परीक्षा तुलना",
      "title_en": "Pushp Ki Abhilasha vs. Dani Ped — Exam Comparison",
      "caption_hi": "विधा, रचनाकार, मुख्य प्रतीक व संदेश का त्वरित पुनरावलोकन",
      "caption_en": "Quick revision of genre, author, symbols, and message",
      "headers_hi": [
        "बिंदु",
        "पाठ 3: पुष्प की अभिलाषा",
        "पाठ 4: दानी पेड़"
      ],
      "headers_en": [
        "Aspect",
        "L3: Pushp Ki Abhilasha",
        "L4: Dani Ped"
      ],
      "rows": [
        {
          "cells_hi": [
            "विधा व लेखक/कवि",
            "कविता — माखनलाल चतुर्वेदी",
            "कहानी — शैल सिल्वरस्टीन (हिंदी रूपांतरण)"
          ],
          "cells_en": [
            "Genre & Author",
            "Poem — Makhanlal Chaturvedi",
            "Story — Shel Silverstein (Hindi adaptation)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पात्र / वक्ता",
            "पुष्प (वक्ता) और वनमाली (श्रोता)",
            "सेब का दानी पेड़ और लड़का (बालक से वृद्ध)"
          ],
          "cells_en": [
            "Main Figures",
            "Flower (speaker) and Gardener (listener)",
            "Generous apple tree and the boy (child to old man)"
          ]
        },
        {
          "cells_hi": [
            "त्याग का स्वरूप",
            "सम्मान व वैभव ठुकराकर राष्ट्रवीरों के पथ पर समर्पण",
            "फल, शाखाएँ, तना व ठूँठ तक मित्र के सुख हेतु दान"
          ],
          "cells_en": [
            "Form of Sacrifice",
            "Rejecting prestige to serve freedom fighters’ path",
            "Giving apples, branches, trunk, and stump for a friend"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख संदेश",
            "सच्ची देशभक्ति और मातृभूमि के प्रति सर्वोच्च श्रद्धा",
            "निस्वार्थ प्रेम, कृतज्ञता और वृक्ष-संरक्षण"
          ],
          "cells_en": [
            "Core Message",
            "Supreme patriotism and devotion to the motherland",
            "Selfless love, gratitude, and protecting trees"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित व्याकरण एवं शब्द-संपदा\n- **पर्यायवाची शब्द:**\n  - **पुष्प:** फूल, सुमन, कुसुम, प्रसून।\n  - **पथ:** मार्ग, राह, रास्ता, डगर।\n  - **पेड़:** वृक्ष, तरु, विटप, पादप।\n  - **शीश:** सिर, मस्तक, माथा।\n- **विलोम शब्द:** दानी × कृपण (कंजूस), चाह × अनचाह, वीर × कायर, सुख × दुख, बचपन × बुढ़ापा।\n- **मुहावरा:** **शीश चढ़ाना** = देश या आदर्श के लिए अपने प्राण न्यौछावर करना (*वाक्य:* भारत के अनेक क्रांतिकारियों ने आज़ादी के लिए मातृभूमि पर शीश चढ़ा दिया।)",
    "concept_md_en": "### Key Vocabulary & Grammar\n- **Synonyms:** *Pushp* = Phool, Suman, Kusum; *Path* = Marg, Raah; *Ped* = Vriksha, Taru, Vitap.\n- **Antonyms:** *Dani* (generous) x *Kripan* (miserly), *Veer* x *Kayar*.\n- **Idiom:** *Sheesh chadhana* = to sacrifice one’s life for the motherland.",
    "exam_tip_hi": "**\"शीश चढ़ाना\"** मुहावरे का सही अर्थ **\"प्राणों का बलिदान देना\"** और **\"दानी\"** का विलोम **\"कृपण (कंजूस)\"** परीक्षा के लिए अवश्य कंठस्थ करें।",
    "exam_tip_en": "Memorize *Sheesh chadhana* (sacrifice one’s life) and antonym of *Dani* (*Kripan* / miserly).",
    "glossary_terms": [
      {
        "term_hi": "अभिलाषा",
        "term_en": "Heartfelt Wish / Aspiration",
        "pronunciation_hi": "अ-भि-ला-षा",
        "definition_hi": "मन की प्रबल और पवित्र कामना या इच्छा।",
        "definition_en": "A deep, earnest desire or aspiration."
      },
      {
        "term_hi": "शीश चढ़ाना",
        "term_en": "To Sacrifice One’s Life",
        "pronunciation_hi": "शीश च-ढ़ा-ना",
        "definition_hi": "मातृभूमि या धर्म की रक्षा के लिए अपने प्राण न्यौछावर कर देना।",
        "definition_en": "To lay down one’s life bravely for the motherland."
      }
    ],
    "quick_check": {
      "q_hi": "\"पुष्प\" और \"पेड़\" के दो-दो पर्यायवाची शब्द लिखिए।",
      "q_en": "Give two synonyms each for \"Pushp\" and \"Ped\".",
      "answer_hi": "पुष्प: **सुमन, कुसुम** | पेड़: **वृक्ष, तरु**।",
      "answer_en": "Pushp: **Suman, Kusum** | Ped: **Vriksha, Taru**."
    }
  },
  {
    "id": "nhl9-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "किसलय भाग-2 के पाठ 3 और पाठ 4 के सभी मौखिक व लिखित अभ्यास प्रश्न नीचे एक सुव्यवस्थित तालिका और व्याख्या के रूप में दिए गए हैं ताकि आप सीधे परीक्षा की तैयारी कर सकें।",
    "analogy_en": "All textbook questions from Lessons 3 and 4 of Kislay Part-2 are solved systematically below for direct exam preparation.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 3 (पुष्प की अभिलाषा) व पाठ 4 (दानी पेड़) प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Exercise Solutions (Lessons 3 & 4)",
      "caption_hi": "संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नों के मानक उत्तर",
      "caption_en": "Standard textbook exercise answers",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 3 · प्र. 1",
            "पुष्प की अभिलाषा कविता के कवि कौन हैं?",
            "पुष्प की अभिलाषा कविता के कवि माखनलाल चतुर्वेदी हैं।"
          ],
          "cells_en": [
            "L3 · Q1",
            "Who wrote Pushp Ki Abhilasha?",
            "Makhanlal Chaturvedi wrote Pushp Ki Abhilasha."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र. 2",
            "पुष्प की क्या अभिलाषा है?",
            "पुष्प की अभिलाषा है कि वनमाली उसे तोड़कर उस पथ पर फेंक दे जिस पर मातृभूमि के लिए बलिदान होने वाले वीर सैनिक चलते हैं।"
          ],
          "cells_en": [
            "L3 · Q2",
            "What is the flower’s wish?",
            "It wishes the gardener to scatter it along the path walked by brave soldiers sacrificing for the motherland."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र. 3",
            "पुष्प किन-किन स्थानों पर चढ़ने से मना करता है?",
            "सुरबाला के गहनों में, प्रेमी की माला में, सम्राटों के शव पर और देवताओं के सिर पर चढ़कर इठलाने से।"
          ],
          "cells_en": [
            "L3 · Q3",
            "Which places does the flower refuse?",
            "A maiden’s ornaments, a lover’s garland, an emperor’s funeral bier, and the heads of deities."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र. 4",
            "पुष्प ने वनमाली से क्यों प्रार्थना की?",
            "क्योंकि वनमाली ही उपवन की देखभाल करता है और वही फूल को तोड़कर वीरों के मार्ग पर डाल सकता है।"
          ],
          "cells_en": [
            "L3 · Q4",
            "Why does the flower appeal to the gardener?",
            "Because the gardener tends the garden and can pluck and scatter it on the heroes’ road."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र. 1",
            "पेड़ से कौन प्यार करता था और वह उसके साथ क्या करता था?",
            "एक छोटा लड़का पेड़ से प्यार करता था। वह उसकी पत्तियों का ताज बनाता, शाखाओं पर झूलता, सेब खाता और छाया में सोता था।"
          ],
          "cells_en": [
            "L4 · Q1",
            "Who loved the tree and what did he do?",
            "A little boy loved the tree; he wore leaf crowns, swung on branches, ate apples, and slept under its shade."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र. 2",
            "बड़ा होने पर लड़के ने पेड़ से क्या-क्या माँगा?",
            "बड़ा होने पर उसने पैसों के लिए सेब, घर बनाने के लिए शाखाएँ, नाव बनाने के लिए तना और बुढ़ापे में बैठने के लिए ठूँठ माँगा।"
          ],
          "cells_en": [
            "L4 · Q2",
            "What did the boy ask as he grew up?",
            "He took apples for money, branches for a house, the trunk for a boat, and the stump for rest in old age."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र. 3",
            "पेड़ को दानी क्यों कहा गया है?",
            "क्योंकि पेड़ ने अपने मित्र की खुशी के लिए बिना किसी स्वार्थ के अपने फल, शाखाएँ, तना और ठूँठ तक दान कर दिए।"
          ],
          "cells_en": [
            "L4 · Q3",
            "Why is the tree called generous (Dani)?",
            "Because it selflessly gave away its apples, branches, trunk, and stump solely for its friend’s happiness."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र. 4",
            "दानी पेड़ कहानी से हमें क्या शिक्षा मिलती है?",
            "हमें निस्वार्थ प्रेम व त्याग का मूल्य समझना चाहिए तथा प्रकृति (वृक्षों) और माता-पिता के प्रति कृतज्ञ रहकर उनकी रक्षा करनी चाहिए।"
          ],
          "cells_en": [
            "L4 · Q4",
            "What lesson does Dani Ped teach us?",
            "To cherish selfless love, remain grateful to parents and nature, and protect trees instead of exploiting them."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"मुझे तोड़ लेना वनमाली, उस पथ पर देना तुम फेंक, मातृभूमि पर शीश चढ़ाने जिस पथ जावें वीर अनेक।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 3 **\"पुष्प की अभिलाषा\"** से उद्धृत हैं। इसके कवि **\"एक भारतीय आत्मा\" माखनलाल चतुर्वेदी** हैं।\n- **प्रसंग:** भोग-विलास, सौंदर्य और राजकीय सम्मान के सभी रूपों को अस्वीकार करने के बाद पुष्प वनमाली से अपनी अंतिम एवं सर्वोच्च इच्छा प्रकट करता है।\n- **व्याख्या:** पुष्प वनमाली से अनुरोध करता है कि हे माली! तुम मुझे डाली से तोड़कर किसी शृंगार या पूजा के लिए मत ले जाना, बल्कि उस पावन मार्ग पर फेंक देना जिस पर चलते हुए अनेक देशभक्त वीर अपनी मातृभूमि की स्वतंत्रता और रक्षा के लिए अपने प्राणों का बलिदान देने जा रहे हों। उन वीरों के चरणों की धूल पाकर ही मेरा जीवन सार्थक होगा।\n- **विशेष:** सरल, लयबद्ध और देशप्रेम से ओत-प्रोत खड़ी बोली हिंदी; \"शीश चढ़ाना\" मुहावरे का प्रभावशाली प्रयोग।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Lines:** *\"Mujhe tod lena Vanmali, us path par dena tum phenk, matribhumi par sheesh chadhane jis path javen veer anek.\"*\n- **Reference:** From Lesson 3 *\"Pushp Ki Abhilasha\"* (*Kislay Part-2*) by Makhanlal Chaturvedi.\n- **Explanation:** Rejecting decorative honours, the flower pleads with the gardener to pluck and scatter it beneath the footsteps of patriots marching to sacrifice their lives for the motherland, finding true fulfillment only in serving them.",
    "exam_tip_hi": "यदि परीक्षा में *\"पुष्प की अभिलाषा का भावार्थ अपने शब्दों में लिखें\"* आए, तो पहले चारों *\"चाह नहीं\"* लिखें और अंत में *\"वनमाली व वीरों का पथ\"* लिखकर निष्कर्ष दें।",
    "exam_tip_en": "When summarizing *Pushp Ki Abhilasha*, first list the four rejections and conclude with the gardener and the patriots’ path.",
    "glossary_terms": [
      {
        "term_hi": "मातृभूमि",
        "term_en": "Motherland",
        "pronunciation_hi": "मा-तृ-भू-मि",
        "definition_hi": "अपनी जन्मभूमि या स्वदेश जहाँ हम जन्मे और पले-बढ़े हैं।",
        "definition_en": "One’s native land or mother country."
      },
      {
        "term_hi": "सम्राट",
        "term_en": "Emperor / Monarch",
        "pronunciation_hi": "सम्-राट",
        "definition_hi": "राजाओं का राजा या अत्यंत शक्तिशाली शासक।",
        "definition_en": "A supreme monarch or emperor."
      }
    ],
    "quick_check": {
      "q_hi": "पुष्प ने किन दो पंक्तियों में अपनी वास्तविक कामना व्यक्त की है?",
      "q_en": "In which closing lines does the flower reveal its true desire?",
      "answer_hi": "*\"मुझे तोड़ लेना वनमाली, उस पथ पर देना तुम फेंक, मातृभूमि पर शीश चढ़ाने जिस पथ जावें वीर अनेक।\"*",
      "answer_en": "*\"Pluck me, O Gardener, and scatter me on the path where brave heroes march to sacrifice for the motherland.\"*"
    }
  },
  {
    "id": "nhl9-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "यह प्रश्न बैंक पाठ 3 और पाठ 4 के उन सभी वस्तुनिष्ठ और दीर्घ उत्तरीय प्रश्नों का संकलन है जो बिहार बोर्ड की कक्षा 9 वार्षिक परीक्षा में सर्वाधिक पूछे जाते हैं।",
    "analogy_en": "This question bank compiles the highest-probability objective and subjective exam questions from Lessons 3 and 4 for Bihar Board Class 9 exams.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 2 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 2 Exam Bank",
      "caption_hi": "वस्तुनिष्ठ (OMR) एवं विषयनिष्ठ (2M/5M) उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR and 2M/5M subjective exam questions",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"एक भारतीय आत्मा\" किस कवि का उपनाम है?",
            "माखनलाल चतुर्वेदी।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which poet is known as Ek Bharatiya Atma?",
            "Makhanlal Chaturvedi."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "पुष्प किससे तोड़कर वीरों के पथ पर फेंकने की विनती करता है?",
            "वनमाली से।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Whom does the flower ask to pluck and throw it?",
            "The gardener (Vanmali)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "दानी पेड़ कहानी में कौन-सा पेड़ था?",
            "सेब का पेड़।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which kind of tree featured in Dani Ped?",
            "An apple tree."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "लड़के ने घर बनाने के लिए पेड़ का कौन-सा अंग काटा?",
            "पेड़ की शाखाएँ।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which part did the man cut to build a house?",
            "The tree’s branches."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "पेड़ के तने का उपयोग युवक ने किस कार्य के लिए किया?",
            "युवक ने व्यापार व दूर देश जाने हेतु नाव बनाने के लिए पेड़ का तना काट लिया।"
          ],
          "cells_en": [
            "Short (2M)",
            "How did the man use the tree’s trunk?",
            "He cut down the trunk to build a boat to sail far away."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "दानी पेड़ कहानी का सारांश और संदेश अपने शब्दों में लिखें।",
            "बचपन से बुढ़ापे तक सेब, शाखाएँ, तना व ठूँठ समर्पित करने की कथा और निस्वार्थ त्याग व वृक्ष-संरक्षण का संदेश।"
          ],
          "cells_en": [
            "Long (5M)",
            "Summarize Dani Ped and state its message.",
            "From childhood play to offering apples, branches, trunk, and stump — teaching gratitude and tree conservation."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा हेतु 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *पुष्प सुरबाला के गहनों और देवों के सिर पर क्यों नहीं चढ़ना चाहता?*\n   - **मॉडल उत्तर:** पुष्प सौंदर्य-प्रदर्शन, भोग-विलास और अपने भाग्य पर घमंड (इठलाने) की इच्छा नहीं रखता। उसकी दृष्टि में व्यक्तिगत सम्मान से कहीं अधिक श्रेष्ठ मातृभूमि की रक्षा में बलिदान होने वाले वीर सैनिकों के मार्ग की सेवा करना है।\n2. **प्रश्न (2 अंक):** *कहानी के अंत में पेड़ केवल ठूँठ रह जाने पर भी क्यों खुश हुआ?*\n   - **मॉडल उत्तर:** पेड़ निस्वार्थ प्रेम का प्रतीक है। जब थका हुआ बूढ़ा व्यक्ति उसके ठूँठ पर बैठकर आराम करने लगा, तो पेड़ को यह संतोष हुआ कि वह अंतिम अवस्था में भी अपने मित्र के काम आ सका।",
    "concept_md_en": "### Crisp 2M Exam Model Answers\n1. **Q (2M):** *Why does the flower reject a maiden’s ornaments and gods’ heads?*\n   - **Model Answer:** It rejects vanity and pride, valuing service to patriots defending the motherland far above personal glory.\n2. **Q (2M):** *Why was the tree happy even as a stump?*\n   - **Model Answer:** True love delights in giving; even as a stump, the tree felt fulfilled offering rest to its weary friend.",
    "exam_tip_hi": "**\"दानी पेड़\"** के मूल लेखक का नाम (**शैल सिल्वरस्टीन**) और पेड़ की जाति (**सेब का पेड़**) याद रखने से दो कठिन OMR प्रश्न आसानी से सही हो जाते हैं।",
    "exam_tip_en": "Remember the original author (**Shel Silverstein**) and tree species (**apple tree**) to ace two tricky OMR items.",
    "glossary_terms": [
      {
        "term_hi": "हरि",
        "term_en": "Lord / God",
        "pronunciation_hi": "ह-रि",
        "definition_hi": "ईश्वर या भगवान (कविता में \"हे हरि\" संबोधन रूप में प्रयुक्त)।",
        "definition_en": "God or Lord (used as an invocation in the poem)."
      },
      {
        "term_hi": "समर्पण",
        "term_en": "Dedication / Surrender",
        "pronunciation_hi": "स-मर्-पण",
        "definition_hi": "किसी महान लक्ष्य या प्रियजन के लिए अपना सर्वस्व अर्पित कर देना।",
        "definition_en": "Devoting everything wholeheartedly to a noble cause or loved one."
      }
    ],
    "quick_check": {
      "q_hi": "बचपन में लड़का दानी पेड़ की पत्तियों से क्या बनाता था?",
      "q_en": "What did the little boy make from the giving tree’s leaves in childhood?",
      "answer_hi": "वह पेड़ की पत्तियों को इकट्ठा करके **ताज (मुकुट)** बनाता और जंगल का राजा बनकर खेलता था।",
      "answer_en": "He gathered leaves to weave a **crown** and played king of the forest."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 3: पुष्प की अभिलाषा",
      "fact_hi": "कवि: माखनलाल चतुर्वेदी (\"एक भारतीय आत्मा\") | जन्म: 4 अप्रैल 1889 (बाबई, म.प्र.)।",
      "fact_en": "Poet: Makhanlal Chaturvedi (\"Ek Bharatiya Atma\") | Born 4 April 1889 (MP)."
    },
    {
      "tag": "पुष्प की 4 अस्वीकृतियाँ",
      "fact_hi": "सुरबाला के गहने, प्रेमी-माला, सम्राटों का शव और देवों का सिर — केवल वीरों का पथ स्वीकार।",
      "fact_en": "Rejects maiden’s ornaments, lover’s garland, king’s bier, gods’ heads — chooses heroes’ path."
    },
    {
      "tag": "पाठ 4: दानी पेड़",
      "fact_hi": "मूल लेखक: शैल सिल्वरस्टीन (द गिविंग ट्री) | पेड़: सेब का पेड़।",
      "fact_en": "Original Author: Shel Silverstein (The Giving Tree) | Tree: Apple tree."
    },
    {
      "tag": "पेड़ के दान का क्रम",
      "fact_hi": "बचपन (पत्तियाँ/झूला) -> पैसा (सेब) -> घर (शाखाएँ) -> नाव (तना) -> विश्राम (ठूँठ)।",
      "fact_en": "Child (leaves) -> Money (apples) -> House (branches) -> Boat (trunk) -> Rest (stump)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र दानी पेड़ में \"आम का पेड़\" लिख देते हैं।",
      "mistake_en": "Students mistakenly write mango tree instead of apple tree.",
      "fix_hi": "स्पष्ट याद रखें: पाठ में **सेब का पेड़** है जिसे लड़का बाज़ार में बेचकर पैसे कमाता है।",
      "fix_en": "It is explicitly an **apple tree** whose apples the boy sells for money."
    },
    {
      "mistake_hi": "घर और नाव के लिए काटे गए अंगों (शाखाएँ बनाम तना) को उलट देना।",
      "mistake_en": "Swapping branches (house) and trunk (boat).",
      "fix_hi": "याद रखें: **शाखाएँ = घर**, **तना = नाव**, और **ठूँठ = बैठकर विश्राम**।",
      "fix_en": "Keep exact: **Branches = House**, **Trunk = Boat**, **Stump = Seat to rest**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पुष्प की अभिलाषा — सप्रसंग भावार्थ एवं देशभक्ति संदेश",
      "topic_en": "Pushp Ki Abhilasha — Explanation & Patriotic Theme",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "दानी पेड़ कहानी का त्याग क्रम व पर्यावरण संदेश",
      "topic_en": "Dani Ped Sacrifice Sequence & Ecological Message",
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
  'bseb-9-sil-nhi-ch2',
  2,
  'छात्र "पुष्प की अभिलाषा" कविता का भावपूर्ण पाठ कर उसका सप्रसंग भावार्थ लिख सकेंगे तथा "दानी पेड़" कहानी के माध्यम से निस्वार्थ त्याग और वृक्ष संरक्षण का महत्व समझा सकेंगे।',
  'Students will recite and explain "Pushp Ki Abhilasha" and articulate the themes of selfless love and tree conservation from "Dani Ped".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "देशभक्ति काव्य-वाचन, कठिन शब्द एवं पुष्प की अभिलाषा व्याख्या",
    "phase_en": "Patriotic Recitation, Vocabulary & Explanation of Pushp Ki Abhilasha",
    "teacher_action_hi": "शिक्षक कविता की सभी 6 पंक्तियाँ ब्लैकबोर्ड पर लिखकर सामूहिक लयबद्ध पाठ कराएँ। चारों \"चाह नहीं\" और अंतिम \"वनमाली\" पंक्ति को रेखांकित कर 5-अंकीय सप्रसंग व्याख्या सिखाएँ।",
    "teacher_action_en": "Write all 6 lines on the blackboard, lead choral recitation, highlight the four rejections vs. the final wish, and model a 5M explanation.",
    "student_check_hi": "तीन छात्रों से पूछें: सुरबाला का क्या अर्थ है, \"एक भारतीय आत्मा\" किसे कहते हैं, और पुष्प की एकमात्र कामना क्या है?",
    "student_check_en": "Ask 3 students: meaning of Surbala, who is called Ek Bharatiya Atma, and the flower’s sole wish."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "दानी पेड़ कहानी-वाचन, 5-चरणीय चित्र चार्ट एवं अभ्यास लेखन",
    "phase_en": "Dani Ped Storytelling, 5-Stage Chart & Written Practice",
    "teacher_action_hi": "ब्लैकबोर्ड पर एक सेब के पेड़ से ठूँठ बनने के 5 चरण (पत्तियाँ -> सेब -> शाखाएँ -> तना -> ठूँठ) चॉक से चित्रित करें। बच्चों से माता-पिता और वृक्षों के योगदान पर संवाद कराएँ।",
    "teacher_action_en": "Sketch the 5 stages from leafy apple tree to stump with chalk on the board and discuss gratitude toward parents and trees.",
    "student_check_hi": "प्रत्येक छात्र से पेड़ द्वारा दिए गए 5 उपहारों का क्रम कॉपी में लिखवाकर जाँच करें।",
    "student_check_en": "Check every student’s notebook list of the five sequential gifts offered by the tree."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 3 व 4 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 3 & 4",
    "points_hi": [
      "पाठ 3: पुष्प की अभिलाषा — माखनलाल चतुर्वेदी (\"एक भारतीय आत्मा\")",
      "4 अस्वीकृतियाँ: सुरबाला के गहने, प्रेमी-माला, सम्राट का शव, देवों का सिर",
      "एकमात्र इच्छा: वनमाली मुझे मातृभूमि पर शीश चढ़ाने वाले वीरों के पथ पर फेंक देना",
      "पाठ 4: दानी पेड़ (शैल सिल्वरस्टीन) — सेब (पैसा) -> शाखाएँ (घर) -> तना (नाव) -> ठूँठ (विश्राम)"
    ],
    "points_en": [
      "L3: Pushp Ki Abhilasha — Makhanlal Chaturvedi (\"Ek Bharatiya Atma\")",
      "4 Rejections: maiden’s ornaments, lover’s garland, king’s bier, gods’ heads",
      "Sole Wish: scatter me on the path of heroes sacrificing for the motherland",
      "L4: Dani Ped (Shel Silverstein) — Apples (money) -> Branches (house) -> Trunk (boat) -> Stump (rest)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा एक पेड़, मेरा एक संकल्प — 5-मिनट कक्षा संवाद",
    "title_en": "My Tree, My Pledge — 5-Minute Classroom Reflection",
    "materials_hi": "केवल चॉक, ब्लैकबोर्ड और छात्रों की कॉपी",
    "materials_en": "Chalk, blackboard, and student notebooks",
    "steps_hi": "छात्र अपने घर या विद्यालय के पास के किसी एक पेड़ का नाम बताएँ और लिखें कि वह पेड़ उन्हें क्या देता है तथा वे उसकी रक्षा कैसे करेंगे।",
    "steps_en": "Students name one tree near their home or school, list what it gives them, and write one pledge to protect it."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"पुष्प की अभिलाषा\" कविता कंठस्थ कर कॉपी में लिखें तथा 5 शब्दार्थ याद करें।",
    "task_en": "Memorize and copy \"Pushp Ki Abhilasha\" along with 5 glossary meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक से \"पुष्प की अभिलाषा\" का भावार्थ और \"पेड़ को दानी क्यों कहा गया है?\" का उत्तर लिखें।",
    "task_en": "Write the explanation of \"Pushp Ki Abhilasha\" and answer why the tree is called generous."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"वृक्ष हमारे सच्चे मित्र हैं\" विषय पर दानी पेड़ कहानी का उदाहरण देते हुए 150 शब्दों का लघु निबंध लिखें।",
    "task_en": "Write a 150-word short essay on \"Trees Are Our True Friends\" citing Dani Ped."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि पुष्प देवताओं का अनादर कर रहा है।",
    "misconception_en": "Students think the flower disrespects deities by refusing their heads.",
    "correction_hi": "स्पष्ट करें कि पुष्प देवताओं का अनादर नहीं करता, बल्कि वह \"भाग्य पर इठलाने\" (अहंकार) से बचना चाहता है और मातृभूमि-सेवा को सर्वोच्च पूजा मानता है।",
    "correction_en": "Clarify that the flower avoids pride (\"ithlana\") and treats patriotic service as the highest worship."
  },
  {
    "misconception_hi": "छात्र कहानी में केवल लड़के को दोषी मानकर पर्यावरण संदेश भूल जाते हैं।",
    "misconception_en": "Students focus only on blaming the boy and miss the broader ecological message.",
    "correction_hi": "समझाएँ कि लड़का हम सभी मनुष्यों का प्रतीक है जो प्रकृति से लगातार लेते हैं — इसलिए वृक्षारोपण और कृतज्ञता आवश्यक है।",
    "correction_en": "Show that the boy represents humanity’s endless consumption of nature, highlighting the need for conservation."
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
    '10000026-0002-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'पुष्प की अभिलाषा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'पुष्प की अभिलाषा के कवि, उपनाम और चार अस्वीकृत स्थानों को दोहराएँ।',
    'Review the poet, pen name, and four rejected places in Pushp Ki Abhilasha.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 3: पुष्प की अभिलाषा — कवि, उपनाम, 4 अस्वीकृत स्थान और 1 सच्ची कामना बताएँ।",
  "front_en": "L3: Pushp Ki Abhilasha — Poet, pen name, 4 rejections, and 1 true wish.",
  "back_hi": "कवि: माखनलाल चतुर्वेदी (\"एक भारतीय आत्मा\") · अस्वीकृत: सुरबाला, प्रेमी-माला, सम्राट का शव, देवों का सिर · कामना: वीरों के पथ पर बिछना।",
  "back_en": "Poet: Makhanlal Chaturvedi (\"Ek Bharatiya Atma\") · Rejects: ornaments, garland, king’s bier, gods’ heads · Wish: patriots’ path.",
  "pronunciation_hi": "मा-खन-लाल च-तुर्-वे-दी · सु-र-बा-ला · व-न-मा-ली",
  "mnemonic_hi": "ट्रिक: सुरबाला-प्रेमी-सम्राट-देव (नहीं) -> वनमाली + वीरों का पथ (हाँ)!",
  "mnemonic_en": "Tip: Maiden-Lover-King-Gods (No) -> Gardener + Patriots’ Path (Yes)!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'दानी पेड़ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'दानी पेड़ के मूल लेखक और पेड़ द्वारा दिए गए पाँच उपहारों का क्रम याद करें।',
    'Recall the original author and five gifts of The Giving Tree.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 4: दानी पेड़ — मूल लेखक, पेड़ की जाति और 5 उपहारों का क्रम बताएँ।",
  "front_en": "L4: Dani Ped — Original author, tree species, and sequence of 5 gifts.",
  "back_hi": "मूल लेखक: शैल सिल्वरस्टीन · पेड़: सेब का पेड़ · क्रम: (1) पत्तियाँ/छाया (2) सेब -> पैसा (3) शाखाएँ -> घर (4) तना -> नाव (5) ठूँठ -> विश्राम।",
  "back_en": "Author: Shel Silverstein · Apple tree · Order: Leaves/shade -> Apples (money) -> Branches (house) -> Trunk (boat) -> Stump (rest).",
  "pronunciation_hi": "शैल सिल्-वर्-स्टीन · शा-खा-एँ · ठूँठ",
  "mnemonic_hi": "ट्रिक: पत्ता -> सेब -> शाखा -> तना -> ठूँठ!",
  "mnemonic_en": "Tip: Leaf -> Apple -> Branch -> Trunk -> Stump!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही उपयोग या अर्थ से मिलाएँ:',
    'Match Column A with its exact use or meaning in Column B:',
    NULL, NULL,
    'दानी पेड़ के अंगों के उपयोग और पुष्प की अभिलाषा के शब्दों को मिलाएँ।', 'Pair the tree’s gifts and key literary terms accurately.',
    'सेब = पैसा, शाखाएँ = घर, तना = नाव, वनमाली = उपवन की देखभाल करने वाला।', 'Each match directly reflects Lessons 3 and 4.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 3 व 4 के सटीक जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 3 & 4",
  "pairs": [
    {
      "id": "n2-m1",
      "left_hi": "पेड़ के सेब",
      "left_en": "Tree’s apples",
      "right_hi": "बाज़ार में बेचकर पैसे कमाने के लिए",
      "right_en": "Sold in the market for money"
    },
    {
      "id": "n2-m2",
      "left_hi": "पेड़ की शाखाएँ",
      "left_en": "Tree’s branches",
      "right_hi": "परिवार के लिए घर बनाने हेतु",
      "right_en": "Used to build a family home"
    },
    {
      "id": "n2-m3",
      "left_hi": "पेड़ का तना",
      "left_en": "Tree’s trunk",
      "right_hi": "दूर यात्रा हेतु नाव बनाने के लिए",
      "right_en": "Cut to make a boat for sailing"
    },
    {
      "id": "n2-m4",
      "left_hi": "वनमाली",
      "left_en": "Vanmali",
      "right_hi": "पुष्प की प्रार्थना सुनने वाला माली",
      "right_en": "Gardener addressed by the flower"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'पुष्प की अभिलाषा की मुख्य पंक्ति को सही क्रम में सजाएँ:',
    'Arrange the key line of Pushp Ki Abhilasha in exact order:',
    NULL, NULL,
    '"मुझे तोड़" से शुरू करें और "तुम फेंक" पर समाप्त करें।', 'Begin with "मुझे तोड़" and end with "तुम फेंक".',
    'सही पंक्ति: "मुझे तोड़ लेना वनमाली उस पथ पर देना तुम फेंक"।', 'Exact line: "मुझे तोड़ लेना वनमाली उस पथ पर देना तुम फेंक".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वनमाली से पुष्प की प्रार्थना वाली पंक्ति जोड़ें",
  "prompt_en": "Assemble the flower’s plea to the gardener",
  "grammar_formula": "कर्म (मुझे) + क्रिया (तोड़ लेना) + संबोधन (वनमाली) + अधिकरण (उस पथ पर) + क्रिया",
  "tokens": [
    "मुझे",
    "तोड़",
    "लेना",
    "वनमाली",
    "उस",
    "पथ",
    "पर",
    "देना",
    "तुम",
    "फेंक"
  ],
  "distractors": [
    "राजा",
    "गहने"
  ],
  "correct_sentence": "मुझे तोड़ लेना वनमाली उस पथ पर देना तुम फेंक",
  "pronunciation_hi": "मु-झे तोड़ ले-ना व-न-मा-ली उस पथ पर दे-ना तुम फेंक"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'दानी पेड़ के त्याग को दर्शाने वाला वाक्य सही क्रम में बनाएँ:',
    'Assemble the sentence describing the giving tree’s sacrifice:',
    NULL, NULL,
    '"दानी पेड़ ने" से प्रारंभ करें और "समर्पित कर दिया" पर समाप्त करें।', 'Start with "दानी पेड़ ने" and finish with "समर्पित कर दिया".',
    'सही वाक्य: "दानी पेड़ ने लड़के की खुशी के लिए अपना सब कुछ समर्पित कर दिया"।', 'Exact sentence: "दानी पेड़ ने लड़के की खुशी के लिए अपना सब कुछ समर्पित कर दिया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दानी पेड़ के निस्वार्थ त्याग का वाक्य बनाएँ",
  "prompt_en": "Build the sentence on the giving tree’s selflessness",
  "grammar_formula": "कर्ता (दानी पेड़ ने) + संप्रदान (लड़के की खुशी के लिए) + कर्म (अपना सब कुछ) + क्रिया",
  "tokens": [
    "दानी",
    "पेड़",
    "ने",
    "लड़के",
    "की",
    "खुशी",
    "के",
    "लिए",
    "अपना",
    "सब",
    "कुछ",
    "समर्पित",
    "कर",
    "दिया"
  ],
  "distractors": [
    "स्वार्थ",
    "क्रोध"
  ],
  "correct_sentence": "दानी पेड़ ने लड़के की खुशी के लिए अपना सब कुछ समर्पित कर दिया",
  "pronunciation_hi": "दा-नी पेड़ ने ल-ड़-के की खु-शी के लि-ए अ-प-ना सब कुछ स-मर्-पित कर दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "पेड़ को दानी क्यों कहा गया है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2/2 marks answer for "Why is the tree called generous (Dani)?"',
    NULL, NULL,
    'वह विकल्प चुनें जिसमें पेड़ के सभी निस्वार्थ दानों (फल, शाखाएँ, तना, ठूँठ) का सटीक उल्लेख हो।', 'Select the response detailing all selfless gifts (apples, branches, trunk, stump).',
    'पेड़ ने बदले में कुछ भी माँगे बिना मित्र के सुख हेतु अपने सेब, शाखाएँ, तना और अंत में ठूँठ तक समर्पित कर दिए — यही पूर्ण 2-अंकीय उत्तर है।', 'Detailing how the tree gave fruit, branches, trunk, and stump without expecting anything back earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: दानी पेड़ का त्याग (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Sacrifice of the Giving Tree (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि पेड़ जंगल में सबसे ऊँचा था और उसके पास बहुत सारे पक्षी रहते थे।",
      "label_en": "Because the tree was the tallest in the forest with many birds living on it."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "क्योंकि सेब के पेड़ ने बिना किसी स्वार्थ के लड़के की खुशी के लिए अपने सेब, शाखाएँ, तना और अंत में विश्राम हेतु अपना ठूँठ तक समर्पित कर दिया।",
      "label_en": "Because the apple tree selflessly gave away its apples, branches, trunk, and even its stump to rest on solely for the boy’s happiness."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि लड़के ने पेड़ को हर साल खाद और पैसे दिए थे।",
      "label_en": "Because the boy paid money and gave fertilizer to the tree every year."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि पेड़ ने लड़के को सेब देने से साफ़ मना कर दिया था।",
      "label_en": "Because the tree strictly refused to share its apples with the boy."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"पुष्प की अभिलाषा" कविता के रचयिता कौन हैं?',
    'Who composed the poem "Pushp Ki Abhilasha"?',
    $json$[{"key":"A","text_hi":"माखनलाल चतुर्वेदी","text_en":"Makhanlal Chaturvedi"},{"key":"B","text_hi":"शिवमंगल सिंह सुमन","text_en":"Shivmangal Singh Suman"},{"key":"C","text_hi":"संत कबीरदास","text_en":"Sant Kabirdas"},{"key":"D","text_hi":"विद्यापति","text_en":"Vidyapati"}]$json$::jsonb, 'A',
    'इन्हें "एक भारतीय आत्मा" के नाम से जाना जाता है।', 'Known popularly as "Ek Bharatiya Atma".',
    '"पुष्प की अभिलाषा" के कवि प्रसिद्ध राष्ट्रकवि माखनलाल चतुर्वेदी हैं।', 'Makhanlal Chaturvedi wrote "Pushp Ki Abhilasha".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'पुष्प का संबोधन', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'पुष्प किसे संबोधित करते हुए कहता है — "मुझे तोड़ लेना..., उस पथ पर देना तुम फेंक"?',
    'Whom does the flower address with "Pluck me and cast me onto that path"?',
    $json$[{"key":"A","text_hi":"सम्राट को","text_en":"The Emperor"},{"key":"B","text_hi":"वनमाली को","text_en":"The Gardener (Vanmali)"},{"key":"C","text_hi":"सुरबाला को","text_en":"Surbala"},{"key":"D","text_hi":"देवताओं को","text_en":"The Deities"}]$json$::jsonb, 'B',
    'उपवन और फूलों की रखवाली करने वाला व्यक्ति।', 'The caretaker of the garden.',
    'पुष्प उपवन के रक्षक "वनमाली" से प्रार्थना करता है कि उसे वीरों के पथ पर फेंक दिया जाए।', 'The flower appeals directly to the Vanmali (gardener).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'दानी पेड़ प्रजाति', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"दानी पेड़" कहानी में लड़के का मित्र कौन-सा पेड़ था?',
    'Which tree was the boy’s friend in the story "Dani Ped"?',
    $json$[{"key":"A","text_hi":"बरगद का पेड़","text_en":"Banyan tree"},{"key":"B","text_hi":"नीम का पेड़","text_en":"Neem tree"},{"key":"C","text_hi":"सेब का पेड़","text_en":"Apple tree"},{"key":"D","text_hi":"पीपल का पेड़","text_en":"Peepal tree"}]$json$::jsonb, 'C',
    'लड़के ने इसके लाल-मीठे फल बेचकर पैसे कमाए थे।', 'The boy sold its sweet red fruits in the market for money.',
    'कहानी में सेब का पेड़ था जिसने अपने सेब, शाखाएँ, तना और ठूँठ तक लड़के को दे दिए।', 'It was an apple tree that gave away everything it had.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'दानी पेड़ घटना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'परिवार के लिए घर बनाने हेतु लड़के ने पेड़ का कौन-सा भाग काट लिया?',
    'Which part of the tree did the man cut down to build a house?',
    $json$[{"key":"A","text_hi":"केवल पत्तियाँ","text_en":"Only leaves"},{"key":"B","text_hi":"केवल जड़ें","text_en":"Only roots"},{"key":"C","text_hi":"ठूँठ","text_en":"Stump"},{"key":"D","text_hi":"शाखाएँ","text_en":"Branches"}]$json$::jsonb, 'D',
    'जिन पर वह बचपन में झूला झूलता था।', 'The very parts on which he used to swing as a child.',
    'लड़के ने घर बनाने के लिए पेड़ की सभी शाखाएँ काट ली थीं।', 'He cut off the branches to construct his home.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'शब्दार्थ ज्ञान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'कविता "पुष्प की अभिलाषा" में प्रयुक्त शब्द "सुरबाला" का क्या अर्थ है?',
    'What does "Surbala" mean in the poem "Pushp Ki Abhilasha"?',
    $json$[{"key":"A","text_hi":"देवकन्या / अप्सरा","text_en":"Celestial maiden / nymph"},{"key":"B","text_hi":"सैनिक की तलवार","text_en":"Soldier’s sword"},{"key":"C","text_hi":"बगीचे की मालिन","text_en":"Female gardener"},{"key":"D","text_hi":"राजा का महल","text_en":"Royal palace"}]$json$::jsonb, 'A',
    '"सुर" (देवता) + "बाला" (कन्या) के योग से बना शब्द।', 'Compound of "Sura" (deity) + "Bala" (maiden).',
    '"सुरबाला" का अर्थ देवकन्या या सुंदर अप्सरा होता है।', 'Surbala means a celestial maiden or nymph.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'नाव निर्माण प्रसंग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'दूर देश जाने के लिए नाव बनाने हेतु व्यक्ति ने पेड़ का कौन-सा भाग लिया?',
    'Which part of the tree did the man use to make a boat?',
    $json$[{"key":"A","text_hi":"सेब","text_en":"Apples"},{"key":"B","text_hi":"तना","text_en":"Trunk"},{"key":"C","text_hi":"पत्तियाँ","text_en":"Leaves"},{"key":"D","text_hi":"फूल","text_en":"Blossoms"}]$json$::jsonb, 'B',
    'इसके कटने के बाद पेड़ केवल एक ठूँठ मात्र रह गया।', 'Cutting this left only a stump behind.',
    'व्यक्ति ने नाव बनाने के लिए पेड़ का मजबूत तना काट लिया था।', 'He cut down the trunk to carve a boat.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'मुहावरा एवं भाव', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"मातृभूमि पर शीश चढ़ाने" वाक्यांश में "शीश चढ़ाना" का क्या तात्पर्य है?',
    'What does the expression "sheesh chadhana" signify in the poem?',
    $json$[{"key":"A","text_hi":"मुकुट धारण करना","text_en":"Wearing a crown"},{"key":"B","text_hi":"विदेश की यात्रा करना","text_en":"Travelling abroad"},{"key":"C","text_hi":"देश के लिए अपने प्राणों का बलिदान देना","text_en":"Sacrificing one’s life for the motherland"},{"key":"D","text_hi":"अभिमान से सिर उठाना","text_en":"Raising one’s head in pride"}]$json$::jsonb, 'C',
    'स्वतंत्रता सेनानियों के सर्वोच्च त्याग से जुड़ा मुहावरा।', 'An idiom expressing the supreme sacrifice of patriots.',
    '"शीश चढ़ाना" का अर्थ मातृभूमि की रक्षा के लिए अपने प्राण न्यौछावर करना है।', '"Sheesh chadhana" means laying down one’s life for the nation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'वृद्धावस्था का प्रसंग', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'कहानी "दानी पेड़" के अंत में बूढ़ा हो चुका व्यक्ति पेड़ के पास क्या माँगने आया?',
    'At the end of "Dani Ped", what did the weary old man need from the tree?',
    $json$[{"key":"A","text_hi":"पैसे कमाने के लिए सेब","text_en":"Apples to earn money"},{"key":"B","text_hi":"व्यापार करने के लिए नाव","text_en":"A boat for trade"},{"key":"C","text_hi":"नया मकान बनाने की लकड़ी","text_en":"Timber for a new house"},{"key":"D","text_hi":"बैठकर विश्राम करने के लिए शांत स्थान","text_en":"A quiet place to sit and rest"}]$json$::jsonb, 'D',
    'उसके दाँत कमज़ोर थे और शरीर थका हुआ था; उसे केवल आराम चाहिए था।', 'Too tired to climb or eat apples, he only needed rest.',
    'बुढ़ापे में थके हुए व्यक्ति को केवल बैठकर आराम करने की जगह चाहिए थी, और पेड़ ने अपना ठूँठ दे दिया।', 'He only needed a quiet place to sit and rest, so the tree offered its stump.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'Exam Pool: मूल लेखक पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"दानी पेड़" कहानी किस प्रसिद्ध लेखक की कृति "द गिविंग ट्री" का हिंदी रूपांतरण है?',
    '"Dani Ped" is the Hindi adaptation of "The Giving Tree" by which famous author?',
    $json$[{"key":"A","text_hi":"शैल सिल्वरस्टीन","text_en":"Shel Silverstein"},{"key":"B","text_hi":"सुदर्शन","text_en":"Sudarshan"},{"key":"C","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"D","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"}]$json$::jsonb, 'A',
    'प्रसिद्ध अमेरिकी बाल-साहित्यकार जिन्होंने *The Giving Tree* लिखी।', 'The celebrated American author of *The Giving Tree*.',
    '"दानी पेड़" शैल सिल्वरस्टीन की विश्वप्रसिद्ध कहानी "द गिविंग ट्री" का हिंदी रूपांतरण है।', 'Shel Silverstein wrote the original story *The Giving Tree*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'Exam Pool: कवि उपनाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'हिंदी साहित्य में "एक भारतीय आत्मा" के नाम से कौन-से कवि प्रसिद्ध हैं?',
    'Which Hindi poet is celebrated as "Ek Bharatiya Atma"?',
    $json$[{"key":"A","text_hi":"मुकुटधर पांडेय","text_en":"Mukutdhar Pandey"},{"key":"B","text_hi":"माखनलाल चतुर्वेदी","text_en":"Makhanlal Chaturvedi"},{"key":"C","text_hi":"शिवमंगल सिंह सुमन","text_en":"Shivmangal Singh Suman"},{"key":"D","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"}]$json$::jsonb, 'B',
    '"पुष्प की अभिलाषा" के अमर रचयिता।', 'The immortal composer of "Pushp Ki Abhilasha".',
    'माखनलाल चतुर्वेदी को राष्ट्रीय चेतना के कारण "एक भारतीय आत्मा" कहा जाता है।', 'Makhanlal Chaturvedi is fondly called "Ek Bharatiya Atma".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'Exam Pool: विलोम शब्द', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"दानी" शब्द का सटीक विलोम शब्द क्या होता है?',
    'What is the exact antonym of the word "Dani" (generous)?',
    $json$[{"key":"A","text_hi":"उदार","text_en":"Generous"},{"key":"B","text_hi":"दयालु","text_en":"Kind"},{"key":"C","text_hi":"कृपण","text_en":"Miserly (Kripan)"},{"key":"D","text_hi":"परोपकारी","text_en":"Benevolent"}]$json$::jsonb, 'C',
    'कंजूस व्यक्ति के लिए प्रयुक्त तत्सम शब्द।', 'The Sanskrit-derived Hindi term for a miser.',
    '"दानी" का शुद्ध विलोम शब्द "कृपण" (कंजूस) होता है।', 'The exact antonym of *Dani* is *Kripan*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'Exam Pool: साहित्य अकादमी तथ्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'माखनलाल चतुर्वेदी को उनकी किस कृति पर हिंदी का प्रथम साहित्य अकादमी पुरस्कार मिला था?',
    'For which work did Makhanlal Chaturvedi win the very first Hindi Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"कुरुक्षेत्र","text_en":"Kurukshetra"},{"key":"B","text_hi":"मिट्टी की बारात","text_en":"Mitti Ki Baraat"},{"key":"C","text_hi":"पदावली","text_en":"Padavali"},{"key":"D","text_hi":"हिमतरंगिणी","text_en":"Himtarangini"}]$json$::jsonb, 'D',
    '1955 में पुरस्कृत इस काव्य-संग्रह का नाम "हिम" से शुरू होता है।', 'Awarded in 1955, its title begins with "Him".',
    'माखनलाल चतुर्वेदी को 1955 में "हिमतरंगिणी" पर प्रथम साहित्य अकादमी पुरस्कार मिला था।', 'He won the inaugural 1955 Sahitya Akademi Award for *Himtarangini*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"पुष्प की अभिलाषा" कविता के आधार पर बताइए कि पुष्प क्या चाहता है और क्या नहीं चाहता?',
    'Based on "Pushp Ki Abhilasha", explain what the flower desires and what it rejects.',
    NULL, NULL,
    'चारों अस्वीकृत स्थान संक्षेप में लिखें और फिर वीरों के पथ की कामना बताएँ।', 'Briefly state the four rejections followed by the flower’s patriotic wish.',
    NULL, NULL,
    'माखनलाल चतुर्वेदी की कविता *"पुष्प की अभिलाषा"* के अनुसार:
1. **क्या नहीं चाहता:** पुष्प सुरबाला के गहनों में गूँथा जाना, प्रेमी की माला बनना, सम्राटों के शव पर डाला जाना या देवों के सिर पर चढ़कर इठलाना नहीं चाहता।
2. **क्या चाहता है:** वह चाहता है कि वनमाली उसे तोड़कर उस मार्ग पर फेंक दे जिस पर मातृभूमि के लिए प्राण न्यौछावर करने वाले वीर सैनिक चलते हैं।', 'According to Makhanlal Chaturvedi’s *"Pushp Ki Abhilasha"*:
1. **What it rejects:** Being woven into a maiden’s ornaments, a lover’s garland, an emperor’s funeral bier, or placed proudly on deities’ heads.
2. **What it desires:** To be plucked by the gardener and scattered on the path walked by brave soldiers sacrificing for the motherland.',
    $json$[{"cue_hi":"चाह नहीं: सुरबाला, प्रेमी-माला, सम्राट का शव, देवों का सिर","cue_en":"Rejects: maiden, garland, emperor, deities"},{"cue_hi":"सच्ची चाह: वनमाली द्वारा वीरों के पथ पर फेंका जाना","cue_en":"True wish: scattered on heroes’ path"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पुष्प की चारों अस्वीकृतियों का सटीक उल्लेख","criterion_en":"Listing the flower’s four rejections accurately"},{"step_no":2,"marks":1,"criterion_hi":"वनमाली और मातृभूमि के वीरों के पथ की कामना का उल्लेख","criterion_en":"Stating the plea to the gardener and patriots’ path"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0002-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch2', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    '"दानी पेड़" कहानी का सारांश अपने शब्दों में लिखते हुए स्पष्ट कीजिए कि यह कहानी हमें प्रकृति और रिश्तों के बारे में क्या सिखाती है।',
    'Summarize "Dani Ped" in your own words and explain what it teaches us about nature and human relationships.',
    NULL, NULL,
    'चार अनुच्छेदों में लिखें: बचपन की मित्रता, युवावस्था से प्रौढ़ावस्था तक के दान, बुढ़ापे का ठूँठ और मूल संदेश।', 'Structure in 4 parts: childhood bond, gifts through adulthood, old-age stump, and moral/ecological lesson.',
    NULL, NULL,
    '**"दानी पेड़"** (शैल सिल्वरस्टीन की *द गिविंग ट्री* का रूपांतरण) एक सेब के पेड़ और एक लड़के के आजीवन संबंध की अत्यंत मार्मिक कहानी है।
1. **बचपन का निश्छल प्रेम:** छोटा लड़का रोज़ पेड़ के पास आता, पत्तियों का ताज बनाता, शाखाओं पर झूलता, सेब खाता और छाया में सोता। दोनों एक-दूसरे के साथ बहुत खुश रहते थे।
2. **लगातार त्याग:** बड़ा होने पर लड़का केवल ज़रूरत के समय पेड़ के पास आया। पेड़ ने पैसे के लिए अपने सारे **सेब**, घर बनाने के लिए अपनी **शाखाएँ** और दूर जाने की नाव बनाने के लिए अपना मजबूत **तना** तक खुशी-खुशी दे दिया।
3. **अंतिम समर्पण:** सब कुछ लुटाकर पेड़ केवल एक **ठूँठ** रह गया। वर्षों बाद जब बूढ़ा और थका हुआ व्यक्ति लौटा, तो पेड़ ने उसे बैठकर विश्राम करने के लिए अपना ठूँठ दे दिया और फिर से संतुष्ट हुआ।
4. **प्रमुख संदेश:** यह कहानी माता-पिता और प्रकृति के निस्वार्थ प्रेम का प्रतीक है। यह हमें सिखाती है कि हमें स्वार्थी बनकर केवल लेना नहीं चाहिए, बल्कि वृक्षों का संरक्षण करना और अपने माता-पिता के प्रति सदैव कृतज्ञ रहना चाहिए।', '**"Dani Ped"** (adapted from Shel Silverstein’s *The Giving Tree*) is a poignant tale of lifelong devotion between an apple tree and a boy.
1. **Childhood Joy:** The young boy played daily with the tree—weaving leaf crowns, swinging on branches, eating apples, and resting in its shade.
2. **Selfless Gifts:** As he grew older, he returned only with demands. The tree gladly gave its **apples** for money, **branches** for a home, and **trunk** for a boat.
3. **Final Rest:** Reduced to a bare **stump**, the tree still felt happy offering its stump as a seat when the tired old man returned.
4. **Moral Message:** Symbolizing both parental love and Mother Nature, the story teaches us to abandon selfishness, practice gratitude toward elders, and conserve trees.',
    $json$[{"cue_hi":"बचपन: पत्तियों का ताज, झूला, सेब व छाया","cue_en":"Childhood: leaf crown, swing, apples, shade"},{"cue_hi":"दान क्रम: सेब (पैसा) -> शाखाएँ (घर) -> तना (नाव)","cue_en":"Gifts: apples -> branches -> trunk"},{"cue_hi":"अंत: ठूँठ पर विश्राम और पेड़ का संतोष","cue_en":"Ending: resting on stump, tree still happy"},{"cue_hi":"संदेश: माता-पिता का सम्मान व पर्यावरण संरक्षण","cue_en":"Message: gratitude to parents & tree conservation"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कहानी का परिचय व बचपन की निश्छल मित्रता का वर्णन","criterion_en":"Introduction and childhood friendship"},{"step_no":2,"marks":1.5,"criterion_hi":"सेब, शाखाएँ और तना दान करने के क्रम का सटीक विवरण","criterion_en":"Sequential description of apples, branches, and trunk"},{"step_no":3,"marks":1,"criterion_hi":"बुढ़ापे में ठूँठ पर विश्राम और पेड़ की खुशी का प्रसंग","criterion_en":"Old-age stump episode and the tree’s fulfillment"},{"step_no":4,"marks":1.5,"criterion_hi":"माता-पिता के त्याग व वृक्ष-संरक्षण संदेश का निष्कर्ष","criterion_en":"Concluding lesson on parental love and ecology"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-9-SIL-NHI-CH3 — Veer Kunwar Singh (Bihar Pride Biography) & Ganga Stuti (Mahakavi Vidyapati)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वीर कुँवर सिंह एवं गंगा स्तुति (पाठ 5–6)",
  "title_en": "30-Second Mindmap: Veer Kunwar Singh & Ganga Stuti (Lessons 5–6)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-3-root",
    "label_hi": "वीर कुँवर सिंह एवं गंगा स्तुति",
    "label_en": "Veer Kunwar Singh & Ganga Stuti",
    "subtitle_hi": "किसलय भाग-2, पाठ 5–6 · बिहार का शौर्य व भक्ति",
    "subtitle_en": "Kislay Part-2, Ch 5–6 · Valour & Devotion of Bihar"
  },
  "branches": [
    {
      "id": "nhl9-3-b1",
      "label_hi": "1. बाबू वीर कुँवर सिंह परिचय",
      "label_en": "1. Babu Veer Kunwar Singh Profile",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl9-3-b1a",
          "label_hi": "जन्म: 1777 ई., जगदीशपुर (भोजपुर/शाहाबाद, बिहार)",
          "label_en": "Born: 1777 CE, Jagdishpur (Bhojpur/Shahabad, Bihar)"
        },
        {
          "id": "nhl9-3-b1b",
          "label_hi": "पिता: साहेबजादा सिंह | माता: पंचरतन कुँवर | 1857 महानायक",
          "label_en": "Father: Sahebzada Singh | Mother: Panchratan Kunwar | 1857 Hero"
        }
      ]
    },
    {
      "id": "nhl9-3-b2",
      "label_hi": "2. 1857 शौर्य व सांप्रदायिक एकता",
      "label_en": "2. 1857 Valour & Communal Harmony",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-3-b2a",
          "label_hi": "गंगा पार करते समय घायल बायाँ हाथ तलवार से काटकर गंगा को अर्पित",
          "label_en": "Severed bullet-wounded left arm and offered it to Mother Ganga"
        },
        {
          "id": "nhl9-3-b2b",
          "label_hi": "23 अप्रैल 1858 जगदीशपुर विजय | इब्राहिम खाँ व किफायत हुसैन सेनापति",
          "label_en": "23 April 1858 Jagdishpur Victory | Ibrahim Khan & Kifayat Hussain commanders"
        }
      ]
    },
    {
      "id": "nhl9-3-b3",
      "label_hi": "3. महाकवि विद्यापति (मैथिल कोकिल)",
      "label_en": "3. Mahakavi Vidyapati (Maithil Kokil)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-3-b3a",
          "label_hi": "जन्मस्थान: बिसफी गाँव (मधुबनी, मिथिला — बिहार)",
          "label_en": "Birthplace: Bisfi village (Madhubani, Mithila — Bihar)"
        },
        {
          "id": "nhl9-3-b3b",
          "label_hi": "प्रसिद्ध पद: \"बड़ सुख सार पाओल तुअ तीरे...\" (मैथिली-हिंदी भाव)",
          "label_en": "Iconic Lyric: \"Bad sukh saar paol tua teere...\""
        }
      ]
    },
    {
      "id": "nhl9-3-b4",
      "label_hi": "4. गंगा स्तुति का भक्ति-भाव",
      "label_en": "4. Devotional Essence of Ganga Stuti",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-3-b4a",
          "label_hi": "गंगा तट छोड़ते समय नेत्रों से आँसू व पुनः दर्शन की विनती",
          "label_en": "Tears upon leaving Ganga’s bank and prayer to see her again"
        },
        {
          "id": "nhl9-3-b4b",
          "label_hi": "पैर से जल स्पर्श के अपराध की क्षमा व अंतकाल में न भूलने की प्रार्थना",
          "label_en": "Seeking forgiveness for touching sacred water with feet & grace at life’s end"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-3-sec1",
    "order": 1,
    "heading_hi": "1. वीर कुँवर सिंह: 1857 के अजेय महानायक की जीवनी और ऐतिहासिक अभियान",
    "heading_en": "1. Veer Kunwar Singh: Biography & Historic 1857 Campaigns of Bihar’s Hero",
    "analogy_hi": "आज बिहार में हर वर्ष **23 अप्रैल** को विद्यालयों और आरा-जगदीशपुर में **\"विजयोत्सव दिवस\"** गर्व से मनाया जाता है। सोचिए, जिस उम्र (80 वर्ष) में सामान्य व्यक्ति लाठी के सहारे चलता है, उस उम्र में बाबू **वीर कुँवर सिंह** घोड़े पर सवार होकर अंग्रेज़ी तोपों से लड़े और अपने जीवन के अंतिम दिन तक अजेय रहे।",
    "analogy_en": "Every year on 23 April, schools across Bihar celebrate Vijayotsav Diwas in honour of Babu Veer Kunwar Singh — who at the age of 80 led cavalry charges against British artillery and remained unconquered in spirit till his final breath.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "बाबू वीर कुँवर सिंह — 1857 के प्रथम स्वाधीनता संग्राम का कालक्रम",
      "title_en": "Babu Veer Kunwar Singh — Timeline of the 1857 Freedom Struggle",
      "caption_hi": "जगदीशपुर से आज़मगढ़ और पुनः जगदीशपुर विजय तक की गौरवगाथा",
      "caption_en": "Heroic journey from Jagdishpur to Azamgarh and victorious return",
      "events": [
        {
          "year": "1777 ई.",
          "title_hi": "जगदीशपुर (शाहाबाद/भोजपुर, बिहार) में जन्म",
          "title_en": "Birth in Jagdishpur (Bhojpur, Bihar)",
          "detail_hi": "पिता साहेबजादा सिंह और माता पंचरतन कुँवर के घर जन्म; घुड़सवारी, तलवारबाज़ी व कुश्ती में निपुण।",
          "detail_en": "Born to Sahebzada Singh and Panchratan Kunwar; mastered horsemanship and swordsmanship.",
          "highlight": true
        },
        {
          "year": "जुलाई 1857",
          "title_hi": "दानापुर छावनी विद्रोह व आरा पर अधिकार",
          "title_en": "Danapur Cantt Uprising & Capture of Arrah",
          "detail_hi": "25 जुलाई 1857 को दानापुर के सैनिकों ने विद्रोह किया; 27 जुलाई को कुँवर सिंह ने आरा पर विजय प्राप्त की।",
          "detail_en": "Joined rebellious Danapur sepoys on 25 July and captured Arrah on 27 July 1857."
        },
        {
          "year": "मार्च 1858",
          "title_hi": "आज़मगढ़ विजय एवं छापामार युद्ध कौशल",
          "title_en": "Victory at Azamgarh & Guerrilla Mastery",
          "detail_hi": "रीवा, कालपी, कानपुर और लखनऊ होते हुए 22 मार्च 1858 को आज़मगढ़ पर कब्ज़ा किया।",
          "detail_en": "Marched through Rewa, Kalpi, Kanpur, and Lucknow, capturing Azamgarh on 22 March 1858."
        },
        {
          "year": "21–23 अप्रैल 1858",
          "title_hi": "गंगा पार करते समय भुजा समर्पण व जगदीशपुर विजय",
          "title_en": "Offering Arm to Ganga & Jagdishpur Victory",
          "detail_hi": "अंग्रेज सेनापति डगलस की गोली बाएँ हाथ में लगने पर उन्होंने हाथ काटकर गंगा को अर्पित किया और 23 अप्रैल को जगदीशपुर जीत लिया।",
          "detail_en": "Severed his bullet-hit left arm into the Ganga while crossing, and recaptured Jagdishpur on 23 April.",
          "highlight": true
        },
        {
          "year": "26 अप्रैल 1858",
          "title_hi": "वीरगति (स्वतंत्र जगदीशपुर में अंतिम श्वास)",
          "title_en": "Martyrdom in Liberated Jagdishpur",
          "detail_hi": "यूनियन जैक उतारकर अपना विजय-ध्वज फहराने के तीन दिन बाद स्वतंत्र धरती पर वीरगति प्राप्त की।",
          "detail_en": "Breathed his last three days after pulling down the Union Jack over free Jagdishpur."
        }
      ]
    },
    "concept_md_hi": "### वीर कुँवर सिंह के व्यक्तित्व के अद्वितीय आयाम\n1. **अदम्य साहस और रणनीतिक चातुर्य:** 80 वर्ष की वृद्धावस्था में भी उनमें युवकों जैसा जोश था। सोनपुर के मेले को उन्होंने गुप्त क्रांतिकारी बैठकों के केंद्र के रूप में चुना। अंग्रेज़ी सेना को चकमा देने के लिए वे **छापामार युद्ध (गुरिल्ला युद्ध)** में पारंगत थे।\n2. **गंगा के प्रति अद्भुत बलिदान:** जब वे बलिया के निकट शिवपुर घाट से गंगा नदी पार कर रहे थे, तब अंग्रेज़ सेनापति **कैप्टन डगलस** ने गोलियाँ चलवाईं। एक गोली उनके बाएँ हाथ की कलाई में लगी। ज़हर फैलने के डर से उन्होंने तुरंत अपनी तलवार से वह हाथ काटकर गंगा मैया को भेंट चढ़ा दिया और कहा — *\"हे गंगा मैया! अपने प्यारे की यह अकिंचन भेंट स्वीकार करो।\"*\n3. **सांप्रदायिक सद्भाव और समाजसेवा:** कुँवर सिंह अत्यंत उदार एवं संवेदनशील शासक थे। उनकी सेना में उच्च पदों पर **इब्राहिम खाँ** और **किफायत हुसैन** जैसे मुस्लिम सेनानायक थे। उनके यहाँ **होली और मुहर्रम** दोनों मिलकर मनाए जाते थे। उन्होंने निर्धनों के लिए **पाठशालाएँ, मकतब, कुएँ, तालाब और सड़कें** बनवाईं।",
    "concept_md_en": "### Key Dimensions of Veer Kunwar Singh’s Leadership\n1. **Unmatched Valour & Guerrilla Strategy:** Even at age 80, he used the historic Sonepur Fair for secret revolutionary planning and outmanoeuvred British generals with guerrilla warfare.\n2. **Sacrifice at the Ganga:** Struck in the left wrist by Captain Douglas’s bullet while crossing the Ganga, he severed his wounded arm with his own sword to stop infection, offering it humbly to Mother Ganga.\n3. **Communal Harmony & Public Welfare:** Muslim officers **Ibrahim Khan** and **Kifayat Hussain** held top commands in his army; Hindus and Muslims celebrated Holi and Muharram together. He built schools, maktabs, wells, ponds, and roads for the poor.",
    "exam_tip_hi": "परीक्षा में **जगदीशपुर (भोजपुर जिला)**, **सोनपुर मेला (गुप्त बैठक)**, **इब्राहिम खाँ व किफायत हुसैन (सांप्रदायिक सद्भाव)** तथा **23 अप्रैल 1858 (विजयोत्सव)** — ये चार तथ्य अवश्य याद रखें।",
    "exam_tip_en": "Keep four high-yield facts ready: **Jagdishpur (Bhojpur)**, **Sonepur Fair**, **Ibrahim Khan & Kifayat Hussain**, and **23 April 1858**.",
    "glossary_terms": [
      {
        "term_hi": "छापामार युद्ध",
        "term_en": "Guerrilla Warfare",
        "pronunciation_hi": "छा-पा-मार यु-द्ध",
        "definition_hi": "अचानक आक्रमण कर दुश्मन को चकित करने की रणनीतिक युद्ध-पद्धति।",
        "definition_en": "Tactical surprise-attack warfare used brilliantly against larger armies."
      },
      {
        "term_hi": "सांप्रदायिक सद्भाव",
        "term_en": "Communal Harmony",
        "pronunciation_hi": "सां-प्र-दा-यिक सद्-भाव",
        "definition_hi": "सभी धर्मों और समुदायों के बीच आपसी प्रेम, सम्मान और एकता की भावना।",
        "definition_en": "Mutual respect, brotherhood, and unity across all religious communities."
      },
      {
        "term_hi": "अकिंचन",
        "term_en": "Humble / Modest",
        "pronunciation_hi": "अ-किं-चन",
        "definition_hi": "अत्यंत विनम्र या तुच्छ (भेंट के संदर्भ में विनम्रता का सूचक)।",
        "definition_en": "Humble or modest (used out of devotion when making an offering)."
      }
    ],
    "quick_check": {
      "q_hi": "वीर कुँवर सिंह ने अपनी सेना की गुप्त क्रांतिकारी बैठकें बिहार के किस प्रसिद्ध मेले में की थीं?",
      "q_en": "At which famous Bihar fair did Veer Kunwar Singh hold secret revolutionary meetings?",
      "answer_hi": "**सोनपुर के ऐतिहासिक पशु मेले** में।",
      "answer_en": "At the historic **Sonepur Fair**."
    }
  },
  {
    "id": "nhl9-3-sec2",
    "order": 2,
    "heading_hi": "2. गंगा स्तुति: महाकवि विद्यापति परिचय, संपूर्ण मूल पद एवं शब्दार्थ",
    "heading_en": "2. Ganga Stuti: Mahakavi Vidyapati Profile, Full Original Poem & Word Meanings",
    "analogy_hi": "बिहार के पटना, बक्सर, मुंगेर, भागलपुर और सिमरिया घाटों पर जब लोग छठ या स्नान के बाद माँ गंगा के तट से विदा लेते हैं, तो हाथ जोड़कर मन ही मन प्रार्थना करते हैं — *\"हे माँ गंगे, फिर से दर्शन देना!\"* छह सौ वर्ष पहले मिथिला के **महाकवि विद्यापति** ने इसी असीम श्रद्धा को **\"गंगा स्तुति\"** में अमर कर दिया।",
    "analogy_en": "Whenever devotees depart Bihar’s Ganga ghats at Patna, Buxar, Munger, or Simaria, they fold their hands praying to return again. Six centuries ago, Mithila’s Mahakavi Vidyapati immortalized that exact devotion in \"Ganga Stuti\".",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गंगा स्तुति (विद्यापति) — कठिन मैथिली/हिंदी शब्दों के सटीक अर्थ",
      "title_en": "Ganga Stuti (Vidyapati) — Exact Glossary of Maithili/Hindi Words",
      "caption_hi": "अहिन्दी छात्र इन शब्दार्थों को याद कर लें तो पूरी कविता का भावार्थ स्वतः स्पष्ट हो जाता है",
      "caption_en": "Mastering these key words makes the entire lyric immediately clear",
      "headers_hi": [
        "मूल शब्द",
        "उच्चारण व हिंदी अर्थ",
        "अंग्रेज़ी अर्थ"
      ],
      "headers_en": [
        "Original Word",
        "Hindi Meaning",
        "English Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाओल / तुअ तीरे",
            "पाया / तुम्हारे तट (किनारे) पर",
            "Obtained / On your bank"
          ],
          "cells_en": [
            "Paol / Tua teere",
            "Found / On your riverbank",
            "Obtained / On your bank"
          ]
        },
        {
          "cells_hi": [
            "छोड़इत / नयन बह नीरे",
            "छोड़ते समय / आँखों से आँसू बहते हैं",
            "While leaving / Tears flow from eyes"
          ],
          "cells_en": [
            "Chhodait / Nayan bah neere",
            "While departing / Tears stream",
            "While leaving / Tears flow from eyes"
          ]
        },
        {
          "cells_hi": [
            "कर जोरि / विनमओं",
            "हाथ जोड़कर / विनम्र प्रार्थना करता हूँ",
            "With folded hands / I humbly pray"
          ],
          "cells_en": [
            "Kar jori / Vinamaon",
            "Folding hands / I humbly pray",
            "With folded hands / I humbly pray"
          ]
        },
        {
          "cells_hi": [
            "छेमब / परसल पाय",
            "क्षमा करना / पैर से स्पर्श किया",
            "Forgive / Touched with feet"
          ],
          "cells_en": [
            "Chhemab / Parsal paay",
            "Please forgive / Touched with feet",
            "Forgive / Touched with feet"
          ]
        },
        {
          "cells_hi": [
            "कृतारथ / सनाने",
            "धन्य व सफल / स्नान करने से",
            "Blessed & fulfilled / By a single bath"
          ],
          "cells_en": [
            "Kritarath / Sanane",
            "Fulfilled / Through bathing",
            "Blessed & fulfilled / By a single bath"
          ]
        },
        {
          "cells_hi": [
            "समदओं / बिसरहु मोही",
            "विनती करता हूँ / मुझे मत भूलना",
            "I implore / Do not forget me"
          ],
          "cells_en": [
            "Samadaon / Bisarahu mohi",
            "I beseech / Do not forget me",
            "I implore / Do not forget me"
          ]
        }
      ]
    },
    "concept_md_hi": "### महाकवि विद्यापति परिचय (\"मैथिल कोकिल\")\n- **जन्म:** लगभग 1350 ई., **बिसफी गाँव (मधुबनी जिला, बिहार)**।\n- **उपाधियाँ:** **मैथिल कोकिल**, **अभिनव जयदेव**, कविशेखर।\n- **भाषाएँ व रचनाएँ:** संस्कृत (*पुरुष परीक्षा*), अवहट्ट (*कीर्तिलता*, *कीर्तिपताका*) और मैथिली (*पदावली*)।\n\n### संपूर्ण मूल पद — \"गंगा स्तुति\"\n> *\"बड़ सुख सार पाओल तुअ तीरे। छोड़इत निकट नयन बह नीरे॥*\n> *कर जोरि विनमओं विमल तरंगे। पुन दरसन होए पुनमति गंगे॥*\n> *एक अपराध छेमब मोर जानी। परसल माय पाय तुअ पानी!*\n> *कि करब जप-तप जोग-धेआने? जनम कृतारथ एकहि सनाने॥*\n> *भनई विद्यापति समदओं तोही। अन्तकाल जनु बिसरहु मोही॥\"*",
    "concept_md_en": "### Mahakavi Vidyapati (\"Maithil Kokil\")\n- **Birthplace:** Bisfi village, Madhubani district, Bihar (~1350 CE).\n- **Titles:** *Maithil Kokil* (Cuckoo of Mithila) and *Abhinav Jayadev*.\n- **Masterworks:** *Padavali* (Maithili), *Kirtilata* & *Kirtipataka* (Avahattha), *Purusha Pariksha* (Sanskrit).\n- The 10-line devotional lyric *Ganga Stuti* overflows with filial reverence, tears of parting, humble apology for touching the sacred river with his feet, and a closing prayer for grace at the final hour.",
    "exam_tip_hi": "विद्यापति की उपाधि (**मैथिल कोकिल**), जन्मस्थान (**बिसफी, मधुबनी**) और कविता में *\"अपराध\"* का कारण (**पैरों से गंगाजल का स्पर्श**) — ये तीनों OMR के सुपर-हिट प्रश्न हैं।",
    "exam_tip_en": "Remember Vidyapati’s title (**Maithil Kokil**), birthplace (**Bisfi, Madhubani**), and the \"offence\" mentioned (**touching Ganga’s water with his feet**).",
    "glossary_terms": [
      {
        "term_hi": "पुनमति",
        "term_en": "Sacred / Purifying",
        "pronunciation_hi": "पु-न-म-ती",
        "definition_hi": "पुण्यवती या पापों को नष्ट कर पवित्र करने वाली (माँ गंगा)।",
        "definition_en": "Meritorious and purifying (epithet for Mother Ganga)."
      },
      {
        "term_hi": "विमल तरंगे",
        "term_en": "Pure Waves",
        "pronunciation_hi": "वि-मल त-रं-गे",
        "definition_hi": "निर्मल, स्वच्छ और पावन लहरों वाली गंगा।",
        "definition_en": "She who flows with crystal-clear, sacred waves."
      }
    ],
    "quick_check": {
      "q_hi": "कवि विद्यापति गंगा तट को छोड़ते समय क्यों रोने लगते हैं?",
      "q_en": "Why do tears flow from Vidyapati’s eyes when leaving the banks of the Ganga?",
      "answer_hi": "क्योंकि उन्हें माँ गंगा के तट पर जीवन का **श्रेष्ठतम सुख (बड़ सुख सार)** मिला था, इसलिए उनसे बिछुड़ने की पीड़ा से आँखों में आँसू आ जाते हैं।",
      "answer_en": "Because he experienced **supreme spiritual joy** on her banks, so parting from Mother Ganga brings tears to his eyes."
    }
  },
  {
    "id": "nhl9-3-sec3",
    "order": 3,
    "heading_hi": "3. गंगा स्तुति का पंक्ति-दर-पंक्ति भावार्थ एवं काव्य-सौंदर्य",
    "heading_en": "3. Line-by-Line Meaning & Poetic Beauty of Ganga Stuti",
    "analogy_hi": "जैसे कोई छोटा बच्चा अपनी माँ की गोद से दूर जाते समय रो पड़ता है और यदि गलती से उसका पैर माँ से छू जाए तो तुरंत क्षमा माँगता है, ठीक वैसा ही **वात्सल्य और मातृभक्ति का भाव** विद्यापति ने माँ गंगा के प्रति व्यक्त किया है।",
    "analogy_en": "Just as a child tears up when leaving a mother’s lap and immediately apologizes if their foot accidentally touches her, Vidyapati addresses Mother Ganga with tender filial reverence.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "गंगा स्तुति कविता के पाँच भाव-सोपान (विद्यापति)",
      "title_en": "Five Emotional Movements in Vidyapati’s Ganga Stuti",
      "caption_hi": "सुख-अनुभूति से अंतकाल की प्रार्थना तक का भक्ति-प्रवाह",
      "caption_en": "Devotional progression from joy on the banks to prayer at life’s end",
      "direction": "LR",
      "steps": [
        {
          "id": "gs1",
          "label_hi": "1. तट-सुख व विरह",
          "label_en": "1. Joy & Parting Tears",
          "detail_hi": "तट पर परम सुख, छोड़ते समय आँसू",
          "detail_en": "Supreme bliss on bank, tears at parting",
          "accent": "indigo"
        },
        {
          "id": "gs2",
          "label_hi": "2. पुनः दर्शन विनती",
          "label_en": "2. Prayer to Return",
          "detail_hi": "हाथ जोड़कर विमल तरंगों के फिर दर्शन की कामना",
          "detail_en": "Praying with folded hands for future darshan",
          "accent": "emerald"
        },
        {
          "id": "gs3",
          "label_hi": "3. विनम्र क्षमा-याचना",
          "label_en": "3. Humble Apology",
          "detail_hi": "पैरों से पवित्र जल छूने के अपराध की क्षमा",
          "detail_en": "Seeking pardon for touching holy water with feet",
          "accent": "amber"
        },
        {
          "id": "gs4",
          "label_hi": "4. स्नान महिमा व शरण",
          "label_en": "4. Bath & Final Grace",
          "detail_hi": "एक स्नान से जन्म धन्य; अंतकाल में न भूलना",
          "detail_en": "One bath fulfills life; remember me at death",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "gs1",
          "to": "gs2",
          "label_hi": "श्रद्धा",
          "label_en": "Reverence"
        },
        {
          "from": "gs2",
          "to": "gs3",
          "label_hi": "विनम्रता",
          "label_en": "Humility"
        },
        {
          "from": "gs3",
          "to": "gs4",
          "label_hi": "शरणागति",
          "label_en": "Surrender"
        }
      ]
    },
    "concept_md_hi": "### संपूर्ण पद का क्रमबद्ध भावार्थ\n1. **प्रथम दो पंक्तियाँ:** हे माँ गंगे! तुम्हारे पावन तट पर रहकर मैंने जीवन का सबसे श्रेष्ठ सुख प्राप्त किया है। अब तुम्हारा सान्निध्य छोड़ते समय मेरे नेत्रों से वियोग के आँसू बह रहे हैं।\n2. **तीसरी-चौथी पंक्तियाँ:** हे निर्मल तरंगों वाली पुण्यवती माँ गंगे! मैं दोनों हाथ जोड़कर तुमसे विनम्र प्रार्थना करता हूँ कि मुझे जीवन में पुनः तुम्हारे पावन दर्शन प्राप्त हों।\n3. **पाँचवीं-छठी पंक्तियाँ:** हे माता! मेरा एक अपराध जानकर मुझे क्षमा कर देना — स्नान करते समय मेरे पैरों ने तुम्हारे पवित्र जल को स्पर्श किया है।\n4. **सातवीं-आठवीं पंक्तियाँ:** हे माँ! जब तुम्हारे पावन जल में केवल एक बार स्नान करने मात्र से ही मनुष्य का पूरा जन्म धन्य और सफल (कृतारथ) हो जाता है, तो फिर कठिन जप, तप, योग और ध्यान करने की क्या आवश्यकता है?\n5. **अंतिम दो पंक्तियाँ:** महाकवि विद्यापति कहते हैं कि हे माँ गंगे! मैं तुमसे यही विनती करता हूँ कि मेरे जीवन के अंतिम समय (अंतकाल) में मुझे भूलना मत, अर्थात् अपनी शरण में रखना।\n\n### काव्य-सौंदर्य\n- **भाषा:** मधुर, संगीतात्मक मैथिली (जो बिहार के छात्रों के हृदय से सीधे जुड़ती है)।\n- **अलंकार:** अनुप्रास अलंकार की सुंदर छटा (*\"पुन दरसन होए पुनमति गंगे\"*, *\"परसल माय पाय तुअ पानी\"*)।",
    "concept_md_en": "### Sequential Meaning & Literary Beauty\n1. **Bliss & Farewell:** Having found life’s highest peace on Ganga’s bank, Vidyapati weeps upon departing.\n2. **Prayer for Return:** Folding his hands before her crystal waves, he prays for another sight of her.\n3. **Filial Apology:** He begs pardon as a child for touching her sacred water with his feet while bathing.\n4. **Power of Devotion:** A single sincere dip fulfills human birth, surpassing elaborate rituals.\n5. **Final Refuge:** In his signature closing couplet, Vidyapati pleads never to be forgotten at the final hour.",
    "exam_tip_hi": "यदि परीक्षा में *\"गंगा स्तुति में कवि ने किस अपराध की क्षमा माँगी है?\"* पूछा जाए, तो स्पष्ट लिखें: **स्नान के समय अपने पैरों से माँ गंगा के पवित्र जल का स्पर्श करने के अपराध की क्षमा**।",
    "exam_tip_en": "State clearly: the poet apologizes for **touching Mother Ganga’s sacred water with his feet** during bathing.",
    "glossary_terms": [
      {
        "term_hi": "जोग-धेआने",
        "term_en": "Yoga & Meditation",
        "pronunciation_hi": "जोग-धे-आ-ने",
        "definition_hi": "योग और ध्यान की कठिन साधना (तत्सम: योग-ध्यान)।",
        "definition_en": "Austere practices of yoga and meditation."
      },
      {
        "term_hi": "अन्तकाल",
        "term_en": "Final Hour / Time of Death",
        "pronunciation_hi": "अन्-त-काल",
        "definition_hi": "जीवन का अंतिम समय या मृत्यु की घड़ी।",
        "definition_en": "The closing moment of one’s life."
      }
    ],
    "quick_check": {
      "q_hi": "विद्यापति के अनुसार मनुष्य का जन्म किससे कृतारथ (धन्य) हो जाता है?",
      "q_en": "According to Vidyapati, what makes a human birth completely fulfilled (kritarath)?",
      "answer_hi": "माँ गंगा के पवित्र जल में केवल **एक बार स्नान (एकहि सनाने)** करने से।",
      "answer_en": "Through a **single sacred bath** (*ekahi sanane*) in Mother Ganga."
    }
  },
  {
    "id": "nhl9-3-sec4",
    "order": 4,
    "heading_hi": "4. बिहार गौरव की दो धाराएँ (शौर्य व भक्ति) एवं व्याकरण अभ्यास",
    "heading_en": "4. Two Streams of Bihar’s Glory (Valour & Devotion) & Grammar Practice",
    "analogy_hi": "एक ही माँ गंगा हैं जिन्हें **वीर कुँवर सिंह** ने देशभक्ति के चरम क्षण में अपनी घायल भुजा अर्पित की, और उन्हीं माँ गंगा की स्तुति में **महाकवि विद्यापति** ने अपनी आँखों से प्रेम के आँसू बहाए — यही बिहार की अद्भुत सांस्कृतिक विरासत है।",
    "analogy_en": "The very same Mother Ganga received Veer Kunwar Singh’s brave arm during 1857 and Mahakavi Vidyapati’s tears of devotion — uniting Bihar’s heroism and spirituality.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार की दो गौरव-धाराएँ — भोजपुर (शौर्य) एवं मिथिला (भक्ति)",
      "title_en": "Two Heritage Streams of Bihar — Bhojpur (Valour) & Mithila (Devotion)",
      "caption_hi": "दोनों पाठों को जोड़ने वाला साझा सूत्र: पावन माँ गंगा और बिहार की भूमि",
      "caption_en": "Shared cultural bridge: Sacred River Ganga and the soil of Bihar",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 212,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 36,
          "width": 220,
          "height": 168,
          "rx": 12,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 140,
          "y": 66,
          "text_hi": "वीर कुँवर सिंह (पाठ 5)",
          "text_en": "Veer Kunwar Singh (L5)",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 140,
          "y": 98,
          "text_hi": "क्षेत्र: जगदीशपुर (भोजपुर)",
          "text_en": "Region: Jagdishpur (Bhojpur)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 140,
          "y": 124,
          "text_hi": "1857 क्रांति · 80 वर्ष में शौर्य",
          "text_en": "1857 Revolt · Hero at age 80",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 140,
          "y": 150,
          "text_hi": "घायल भुजा गंगा को अर्पित",
          "text_en": "Offered injured arm to Ganga",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 140,
          "y": 176,
          "text_hi": "23 अप्रैल विजयोत्सव दिवस",
          "text_en": "23 April Vijayotsav Diwas",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 120,
          "r": 44,
          "fill": "#0284C7",
          "stroke": "#0369A1",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 116,
          "text_hi": "पावन गंगा",
          "text_en": "Sacred Ganga",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 134,
          "text_hi": "(बिहार गौरव)",
          "text_en": "(Bihar Pride)",
          "fill": "#E0F2FE",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 390,
          "y": 36,
          "width": 220,
          "height": 168,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 500,
          "y": 66,
          "text_hi": "गंगा स्तुति (पाठ 6)",
          "text_en": "Ganga Stuti (L6)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 500,
          "y": 98,
          "text_hi": "कवि: विद्यापति (मधुबनी)",
          "text_en": "Poet: Vidyapati (Madhubani)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 500,
          "y": 124,
          "text_hi": "उपाधि: मैथिल कोकिल",
          "text_en": "Title: Maithil Kokil",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 500,
          "y": 150,
          "text_hi": "तट पर सुख व विरह के आँसू",
          "text_en": "Bliss on bank & parting tears",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 500,
          "y": 176,
          "text_hi": "अंतकाल में शरण की प्रार्थना",
          "text_en": "Prayer for grace at life’s end",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### व्याकरण एवं शब्द-निर्माण अभ्यास (पाठ 5 व 6 से)\n- **तद्भव से तत्सम रूप (गंगा स्तुति से):**\n  - नयन = नेत्र, नीर = जल, दरसन = दर्शन, पुनमति = पुण्यवती, माय = माता, पाय = पाद (पैर), जोग = योग, धेआने = ध्यान, सनाने = स्नान, कृतारथ = कृतार्थ।\n- **विलोम शब्द:** वीर × कायर, विजय × पराजय, विमल × मलिन, अपराध × निरपराध, सुख × दुख, स्वाधीन × पराधीन।\n- **पर्यायवाची:** **गंगा** = भागीरथी, जाह्नवी, सुरसरि, देवनदी; **तलवार** = खड्ग, असि, कृपाण।",
    "concept_md_en": "### Language & Grammar Drill (Lessons 5 & 6)\n- **Poetic-to-Standard Equivalents:** *Darasan* -> Darshan, *Maay* -> Mata, *Paay* -> Pair, *Sanane* -> Snan, *Kritarath* -> Kritarth.\n- **Antonyms:** *Vijay* x *Parajay*, *Vimal* x *Malin*, *Swadheen* x *Paradheen*.\n- **Synonyms:** *Ganga* = Bhagirathi, Jahnavi, Sursari, Devnadi.",
    "exam_tip_hi": "**\"गंगा\"** के पर्यायवाची (**भागीरथी, सुरसरि, देवनदी**) और **\"विमल\"** का विलोम (**मलिन**) अहिन्दी व्याकरण में बार-बार आते हैं।",
    "exam_tip_en": "Remember synonyms of *Ganga* (*Bhagirathi, Sursari, Devnadi*) and antonym of *Vimal* (*Malin*).",
    "glossary_terms": [
      {
        "term_hi": "विजयोत्सव",
        "term_en": "Victory Festival",
        "pronunciation_hi": "वि-ज-योत्-सव",
        "definition_hi": "विजय की स्मृति में मनाया जाने वाला उत्सव (बिहार में 23 अप्रैल)।",
        "definition_en": "Commemorative victory celebration (observed on 23 April in Bihar)."
      },
      {
        "term_hi": "मैथिल कोकिल",
        "term_en": "Cuckoo of Mithila",
        "pronunciation_hi": "मै-थिल को-किल",
        "definition_hi": "महाकवि विद्यापति की प्रसिद्ध साहित्यिक उपाधि।",
        "definition_en": "Celebrated literary title bestowed upon Mahakavi Vidyapati."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"गंगा स्तुति\" में प्रयुक्त \"सनाने\" और \"छेमब\" शब्दों के शुद्ध हिंदी रूप क्या हैं?",
      "q_en": "What are the standard Hindi forms of \"sanane\" and \"chhemab\" used in Ganga Stuti?",
      "answer_hi": "सनाने = **स्नान (नहाने से)** तथा छेमब = **क्षमा करना**।",
      "answer_en": "Sanane = **Snan (bathing)** and Chhemab = **Kshama karna (to forgive)**."
    }
  },
  {
    "id": "nhl9-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 5 (वीर कुँवर सिंह) और पाठ 6 (गंगा स्तुति) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के मानक उत्तर और सप्रसंग व्याख्या नीचे प्रस्तुत है।",
    "analogy_en": "Complete standard solutions and literary explanations for all textbook exercises in Lessons 5 and 6 follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 5 (वीर कुँवर सिंह) व पाठ 6 (गंगा स्तुति) अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Exercise Solutions (Lessons 5 & 6)",
      "caption_hi": "सभी प्रमुख पाठ्यपुस्तक प्रश्नों के सटीक लिखित उत्तर",
      "caption_en": "Accurate written answers to all core textbook questions",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 5 · प्र. 1",
            "वीर कुँवर सिंह का जन्म कहाँ और कब हुआ था?",
            "उनका जन्म 1777 ई. में बिहार के शाहाबाद (वर्तमान भोजपुर) जिले के जगदीशपुर गाँव में हुआ था।"
          ],
          "cells_en": [
            "L5 · Q1",
            "When and where was Veer Kunwar Singh born?",
            "He was born in 1777 CE at Jagdishpur in Shahabad (present-day Bhojpur) district, Bihar."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र. 2",
            "वीर कुँवर सिंह के व्यक्तित्व की कौन-सी विशेषताएँ आपको प्रभावित करती हैं?",
            "उनकी अदम्य वीरता, 80 वर्ष की उम्र में देशप्रेम, छापामार रणकौशल, सांप्रदायिक सद्भाव और जनकल्याण की भावना।"
          ],
          "cells_en": [
            "L5 · Q2",
            "Which qualities of Veer Kunwar Singh inspire you?",
            "His courage at age 80, guerrilla mastery, communal harmony, and generosity toward the poor."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र. 3",
            "कुँवर सिंह को बचपन में किन कामों में मज़ा आता था?",
            "उन्हें पढ़ने-लिखने से अधिक घुड़सवारी, तलवारबाज़ी और कुश्ती लड़ने में आनंद आता था।"
          ],
          "cells_en": [
            "L5 · Q3",
            "What activities did Kunwar Singh enjoy in childhood?",
            "He enjoyed horsemanship, swordsmanship, and wrestling even more than indoor study."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र. 4",
            "सांप्रदायिक सद्भाव में कुँवर सिंह की गहरी आस्था कैसे सिद्ध होती है?",
            "उनकी सेना में इब्राहिम खाँ व किफायत हुसैन उच्च पदों पर थे, और वे होली व मुहर्रम दोनों मिलकर मनाते थे।"
          ],
          "cells_en": [
            "L5 · Q4",
            "How is his faith in communal harmony proven?",
            "Muslim generals Ibrahim Khan and Kifayat Hussain led his troops, and Holi and Muharram were celebrated together."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र. 1",
            "गंगा स्तुति कविता के कवि कौन हैं?",
            "गंगा स्तुति कविता के रचयिता मिथिला के महाकवि विद्यापति हैं।"
          ],
          "cells_en": [
            "L6 · Q1",
            "Who composed Ganga Stuti?",
            "Mahakavi Vidyapati of Mithila composed Ganga Stuti."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र. 2",
            "कवि गंगा के तट को छोड़ते समय क्यों दुखी हैं?",
            "गंगा तट पर उन्हें असीम शांति व सुख मिला था, इसलिए तट से बिछुड़ने की पीड़ा से उनकी आँखों में आँसू बहते हैं।"
          ],
          "cells_en": [
            "L6 · Q2",
            "Why is the poet sad leaving Ganga’s bank?",
            "Having found supreme bliss on her banks, tears flow from his eyes at parting from her."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र. 3",
            "कवि विद्यापति माँ गंगा से किस अपराध की क्षमा माँगते हैं?",
            "स्नान करते समय अपने पैरों से माँ गंगा के पवित्र जल को स्पर्श करने के अपराध की क्षमा माँगते हैं।"
          ],
          "cells_en": [
            "L6 · Q3",
            "For which offence does Vidyapati seek forgiveness?",
            "For touching Mother Ganga’s sacred water with his feet while bathing."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र. 4",
            "अंतिम पंक्ति में विद्यापति माँ गंगा से क्या प्रार्थना करते हैं?",
            "वे विनती करते हैं कि हे माँ, मेरे जीवन के अंतिम समय (अंतकाल) में मुझे भूलना मत और अपनी शरण देना।"
          ],
          "cells_en": [
            "L6 · Q4",
            "What does Vidyapati pray in the closing line?",
            "He begs Mother Ganga never to forget him at the final hour of his life."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — गंगा स्तुति)\n**अवतरण:** *\"एक अपराध छेमब मोर जानी। परसल माय पाय तुअ पानी! कि करब जप-तप जोग-धेआने? जनम कृतारथ एकहि सनाने॥\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 6 **\"गंगा स्तुति\"** से ली गई हैं। इसके रचयिता **\"मैथिल कोकिल\" महाकवि विद्यापति** हैं।\n- **प्रसंग:** इसमें कवि माँ गंगा के प्रति अपनी अगाध श्रद्धा, विनम्रता और गंगा-स्नान की महिमा का वर्णन करते हैं।\n- **व्याख्या:** कवि विद्यापति माँ गंगा से बालक के समान विनम्र प्रार्थना करते हैं कि हे माता! मुझे अपना पुत्र जानकर मेरा एक अपराध क्षमा कर देना क्योंकि स्नान करते समय मेरे पैरों ने तुम्हारे पवित्र जल को छू लिया है। आगे वे कहते हैं कि जब तुम्हारे निर्मल जल में एक बार स्नान करने मात्र से ही मनुष्य का पूरा जन्म धन्य और सफल (कृतार्थ) हो जाता है, तो फिर कठिन जप, तप, योग और ध्यान करने की क्या आवश्यकता रह जाती है?\n- **विशेष:** मैथिली भाषा की कोमलता, अनुप्रास अलंकार (\"परसल माय पाय तुअ पानी\") और मातृभक्ति का अद्वितीय सौंदर्य।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Ganga Stuti)\n**Excerpt:** *\"Ek apradh chhemab mor jani, parsal maay paay tua pani! Ki karab jap-tap jog-dheaane, janam kritarath ekahi sanane.\"*\n- **Reference:** From Lesson 6 *\"Ganga Stuti\"* (*Kislay Part-2*) by Mahakavi Vidyapati.\n- **Explanation:** Humbly apologizing like a child for touching Mother Ganga’s holy waters with his feet, Vidyapati proclaims that a single reverent bath in her stream fulfills human life beyond all austere rituals.",
    "exam_tip_hi": "पाठ 5 से **\"वीर कुँवर सिंह ने अपना हाथ काटकर गंगा को क्यों अर्पित किया?\"** और पाठ 6 से **\"कवि ने किस अपराध की क्षमा माँगी?\"** — ये दोनों प्रश्न बिहार बोर्ड के सबसे प्रिय 2-अंकीय प्रश्न हैं।",
    "exam_tip_en": "Prepare crisp answers on why Kunwar Singh offered his arm to the Ganga and why Vidyapati sought forgiveness — both are perennial 2M favourites.",
    "glossary_terms": [
      {
        "term_hi": "मकतब",
        "term_en": "Traditional School",
        "pronunciation_hi": "म-क-तब",
        "definition_hi": "पारंपरिक प्राथमिक पाठशाला (जिसे कुँवर सिंह ने सभी वर्गों के लिए बनवाया)।",
        "definition_en": "Traditional primary learning center built alongside pathshalas by Kunwar Singh."
      },
      {
        "term_hi": "वियोग",
        "term_en": "Separation / Parting",
        "pronunciation_hi": "वि-योग",
        "definition_hi": "प्रिय व्यक्ति या पवित्र स्थान से बिछुड़ने की पीड़ा।",
        "definition_en": "The sorrow of parting from a beloved person or sacred place."
      }
    ],
    "quick_check": {
      "q_hi": "वीर कुँवर सिंह ने जगदीशपुर किले पर पुनः विजय किस तिथि को प्राप्त की?",
      "q_en": "On which date did Veer Kunwar Singh recapture Jagdishpur Fort?",
      "answer_hi": "**23 अप्रैल 1858** को, जिसकी स्मृति में बिहार में 23 अप्रैल को विजयोत्सव मनाया जाता है।",
      "answer_en": "On **23 April 1858**, commemorated annually across Bihar as Vijayotsav."
    }
  },
  {
    "id": "nhl9-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "बिहार के गौरव से जुड़े होने के कारण पाठ 5 और पाठ 6 से हर वर्ष सर्वाधिक OMR और दीर्घ उत्तरीय प्रश्न पूछे जाते हैं। नीचे पूरा प्रश्न बैंक दिया गया है।",
    "analogy_en": "Because Lessons 5 and 6 celebrate Bihar’s proudest icons, they yield high-weightage OMR and subjective questions every year.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 3 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 3 Exam Bank",
      "caption_hi": "वार्षिक परीक्षा हेतु सर्वाधिक महत्वपूर्ण प्रश्नोत्तर संग्रह",
      "caption_en": "Highest-yield exam question bank for annual tests",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "वीर कुँवर सिंह किस जिले के जगदीशपुर गाँव के निवासी थे?",
            "शाहाबाद (वर्तमान भोजपुर जिला, बिहार)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which district is Veer Kunwar Singh’s Jagdishpur in?",
            "Shahabad (present-day Bhojpur district, Bihar)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "1857 के संग्राम में वीर कुँवर सिंह की आयु लगभग कितनी थी?",
            "लगभग 80 वर्ष।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Approximately how old was Kunwar Singh in 1857?",
            "About 80 years old."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "गंगा स्तुति कविता के कवि विद्यापति की प्रसिद्ध उपाधि क्या है?",
            "मैथिल कोकिल।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What is Vidyapati’s celebrated literary title?",
            "Maithil Kokil."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"छोड़इत निकट नयन बह नीरे\" में \"नीरे\" का क्या अर्थ है?",
            "आँसू (जल)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What does \"neere\" mean in Ganga Stuti?",
            "Tears (water)."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "कुँवर सिंह ने किस अंग्रेज़ सेनापति की गोली लगने पर अपना हाथ गंगा को समर्पित किया?",
            "कैप्टन डगलस की गोली बाएँ हाथ में लगने पर ज़हर फैलने से बचाने हेतु उन्होंने हाथ काटकर गंगा को अर्पित किया।"
          ],
          "cells_en": [
            "Short (2M)",
            "Whose bullet injured Kunwar Singh’s arm before he offered it to the Ganga?",
            "Captain Douglas’s bullet struck his left wrist; he severed it to prevent poison from spreading."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "वीर कुँवर सिंह के 1857 योगदान व सांप्रदायिक एकता का वर्णन करें।",
            "दानापुर-आरा-आज़मगढ़ अभियान, गंगा बलिदान, 23 अप्रैल विजय, इब्राहिम खाँ व किफायत हुसैन तथा जनकल्याण कार्य।"
          ],
          "cells_en": [
            "Long (5M)",
            "Discuss Kunwar Singh’s 1857 leadership and communal unity.",
            "Danapur-Arrah-Azamgarh campaigns, Ganga sacrifice, 23 April victory, Muslim generals, and public welfare."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा हेतु सटीक 2-अंकीय मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *वीर कुँवर सिंह ने अपनी घायल भुजा काटकर गंगा को क्यों अर्पित कर दी?*\n   - **मॉडल उत्तर:** गंगा नदी पार करते समय अंग्रेज़ सेनापति कैप्टन डगलस की गोली कुँवर सिंह के बाएँ हाथ की कलाई में लग गई। पूरे शरीर में ज़हर फैलने से रोकने के लिए उन्होंने अपनी तलवार से घायल हाथ काटकर *\"हे गंगा मैया! अकिंचन भेंट स्वीकार करो\"* कहते हुए गंगा को समर्पित कर दिया।\n2. **प्रश्न (2 अंक):** *गंगा स्तुति के आधार पर बताइए कि कवि ने जप-तप और योग-ध्यान की आवश्यकता क्यों नहीं मानी है?*\n   - **मॉडल उत्तर:** महाकवि विद्यापति के अनुसार माँ गंगा के पावन जल में श्रद्धापूर्वक एक बार स्नान करने मात्र से ही मनुष्य का पूरा जन्म धन्य (कृतार्थ) हो जाता है, इसलिए कठिन जप-तप और योग-ध्यान की आवश्यकता नहीं रहती।",
    "concept_md_en": "### High-Scoring 2M Model Answers\n1. **Q (2M):** *Why did Veer Kunwar Singh offer his wounded arm to the Ganga?*\n   - **Model Answer:** Shot in the left wrist by Captain Douglas while crossing the Ganga, he severed his arm to stop infection from spreading, offering it humbly to Mother Ganga.\n2. **Q (2M):** *Why does Vidyapati consider austere penance unnecessary?*\n   - **Model Answer:** Because a single devout bath in Mother Ganga’s pure stream fulfills and sanctifies human birth.",
    "exam_tip_hi": "तिथियों का क्रम पक्का रखें: **1777 ई. (जन्म)** -> **25 जुलाई 1857 (दानापुर विद्रोह)** -> **23 अप्रैल 1858 (जगदीशपुर विजय)** -> **26 अप्रैल 1858 (वीरगति)**।",
    "exam_tip_en": "Keep the exact dates straight: **1777 (Birth)** -> **25 July 1857 (Danapur)** -> **23 April 1858 (Victory)** -> **26 April 1858 (Martyrdom)**.",
    "glossary_terms": [
      {
        "term_hi": "वीरगति",
        "term_en": "Heroic Martyrdom",
        "pronunciation_hi": "वीर-ग-ति",
        "definition_hi": "मातृभूमि की रक्षा करते हुए युद्धक्षेत्र में प्राप्त गौरवपूर्ण मृत्यु।",
        "definition_en": "Honourable death earned while defending one’s motherland."
      },
      {
        "term_hi": "स्तुति",
        "term_en": "Hymn of Praise",
        "pronunciation_hi": "स्-तु-ति",
        "definition_hi": "श्रद्धापूर्वक किया गया गुणगान या वंदना।",
        "definition_en": "Reverent hymn of praise and devotion."
      }
    ],
    "quick_check": {
      "q_hi": "वीर कुँवर सिंह के माता-पिता का नाम क्या था?",
      "q_en": "What were the names of Veer Kunwar Singh’s parents?",
      "answer_hi": "पिता का नाम **साहेबजादा सिंह** और माता का नाम **पंचरतन कुँवर** था।",
      "answer_en": "Father: **Sahebzada Singh**; Mother: **Panchratan Kunwar**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "वीर कुँवर सिंह तिथियाँ",
      "fact_hi": "जन्म: 1777 ई. (जगदीशपुर, भोजपुर) | जगदीशपुर विजय: 23 अप्रैल 1858 | वीरगति: 26 अप्रैल 1858।",
      "fact_en": "Born: 1777 (Jagdishpur, Bhojpur) | Victory: 23 April 1858 | Martyrdom: 26 April 1858."
    },
    {
      "tag": "सांप्रदायिक एकता",
      "fact_hi": "सेनानायक: इब्राहिम खाँ व किफायत हुसैन | होली व मुहर्रम मिलकर मनाते थे | पाठशाला व मकतब निर्माण।",
      "fact_en": "Commanders: Ibrahim Khan & Kifayat Hussain | Celebrated Holi & Muharram together."
    },
    {
      "tag": "महाकवि विद्यापति",
      "fact_hi": "उपाधि: मैथिल कोकिल | जन्मस्थान: बिसफी (मधुबनी, बिहार) | पद: गंगा स्तुति (\"बड़ सुख सार...\")।",
      "fact_en": "Title: Maithil Kokil | Birthplace: Bisfi (Madhubani, Bihar) | Lyric: Ganga Stuti."
    },
    {
      "tag": "गंगा स्तुति मुख्य शब्द",
      "fact_hi": "पाओल = पाया | तीरे = तट पर | नीरे = आँसू | छेमब = क्षमा करना | परसल = स्पर्श किया | सनाने = स्नान से।",
      "fact_en": "Paol = found | Teere = bank | Neere = tears | Chhemab = forgive | Parsal = touched."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र 23 अप्रैल (विजय दिवस) और 26 अप्रैल (वीरगति दिवस) की तिथियाँ उलट देते हैं।",
      "mistake_en": "Students swap 23 April (Victory) and 26 April (Martyrdom).",
      "fix_hi": "याद रखें: पहले **23 अप्रैल 1858** को जगदीशपुर जीता, और ठीक तीन दिन बाद **26 अप्रैल 1858** को वीरगति पाई।",
      "fix_en": "First **23 April 1858** (Jagdishpur Victory), then three days later **26 April 1858** (Martyrdom)."
    },
    {
      "mistake_hi": "विद्यापति की भाषा को ब्रजभाषा या अवधी लिख देना।",
      "mistake_en": "Misidentifying Vidyapati’s language in Ganga Stuti as Braj or Awadhi.",
      "fix_hi": "गंगा स्तुति पद **मैथिली** भाषा में रचित है और विद्यापति **मैथिल कोकिल** कहलाते हैं।",
      "fix_en": "Ganga Stuti is composed in **Maithili** by **Maithil Kokil** Vidyapati."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "वीर कुँवर सिंह का 1857 संग्राम, गंगा बलिदान व सांप्रदायिक सद्भाव",
      "topic_en": "Veer Kunwar Singh’s 1857 Leadership & Communal Harmony",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "गंगा स्तुति — विद्यापति का भावार्थ एवं शब्दार्थ",
      "topic_en": "Ganga Stuti — Explanation & Maithili Word Meanings",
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
  'bseb-9-sil-nhi-ch3',
  2,
  'छात्र बाबू वीर कुँवर सिंह के 1857 संग्राम के ऐतिहासिक योगदान व सांप्रदायिक एकता को समझ सकेंगे तथा विद्यापति की "गंगा स्तुति" का शुद्ध उच्चारण और भावार्थ लिख सकेंगे।',
  'Students will explain Veer Kunwar Singh’s 1857 leadership and communal unity, and recite and interpret Vidyapati’s Maithili lyric "Ganga Stuti".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वीर कुँवर सिंह की जीवनी, मानचित्र-रेखा और सांप्रदायिक एकता चर्चा",
    "phase_en": "Veer Kunwar Singh Biography, Route Sketch & Communal Harmony Discussion",
    "teacher_action_hi": "ब्लैकबोर्ड पर जगदीशपुर -> दानापुर -> आरा -> आज़मगढ़ -> शिवपुर घाट (गंगा) -> जगदीशपुर का यात्रा-पथ बनाएँ। इब्राहिम खाँ, किफायत हुसैन और सोनपुर मेले के रोचक प्रसंग सुनाएँ।",
    "teacher_action_en": "Sketch the 1857 campaign route on the board and highlight Ibrahim Khan, Kifayat Hussain, and the Sonepur Fair strategy.",
    "student_check_hi": "तीन छात्रों से पूछें: कुँवर सिंह का जन्म कब-कहाँ हुआ, 23 अप्रैल क्यों मनाया जाता है, और उनके दो मुस्लिम सेनापति कौन थे?",
    "student_check_en": "Ask 3 students: birthplace/year, significance of 23 April, and his two Muslim commanders."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "गंगा स्तुति का मधुर सस्वर गायन, मैथिली शब्दार्थ व सप्रसंग व्याख्या",
    "phase_en": "Melodious Recitation of Ganga Stuti, Maithili Glossary & Explanation",
    "teacher_action_hi": "शिक्षक विद्यापति का पद मधुर लय में गाकर सुनाएँ। ब्लैकबोर्ड पर दो कॉलम बनाकर मैथिली शब्दों (पाओल, छेमब, परसल, सनाने, समदओं) के हिंदी अर्थ लिखवाएँ और सप्रसंग व्याख्या सिखाएँ।",
    "teacher_action_en": "Recite Vidyapati’s lyric rhythmically, build a two-column Maithili-to-Hindi glossary on the board, and model a 5M explanation.",
    "student_check_hi": "छात्रों से पूछें कि कवि ने किस अपराध की क्षमा माँगी है और अंतकाल में क्या प्रार्थना की है।",
    "student_check_en": "Verify students can state the poet’s humble apology and his closing prayer."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 5 व 6 (बिहार गौरव)",
    "heading_en": "Blackboard Master Box — Lessons 5 & 6 (Bihar Pride)",
    "points_hi": [
      "वीर कुँवर सिंह: जन्म 1777 (जगदीशपुर, भोजपुर) | पिता साहेबजादा सिंह | माता पंचरतन कुँवर",
      "23 अप्रैल 1858: जगदीशपुर विजय | 26 अप्रैल 1858: वीरगति | सेनापति: इब्राहिम खाँ, किफायत हुसैन",
      "गंगा स्तुति: महाकवि विद्यापति (मैथिल कोकिल, बिसफी-मधुबनी) | भाषा: मैथिली",
      "शब्दार्थ: तीरे = तट, नीरे = आँसू, छेमब = क्षमा करना, परसल पाय = पैर से स्पर्श, बिसरहु = भूलना"
    ],
    "points_en": [
      "Veer Kunwar Singh: Born 1777 (Jagdishpur, Bhojpur) | Parents: Sahebzada Singh & Panchratan Kunwar",
      "23 April 1858: Victory | 26 April 1858: Martyrdom | Commanders: Ibrahim Khan, Kifayat Hussain",
      "Ganga Stuti: Mahakavi Vidyapati (Maithil Kokil, Bisfi-Madhubani) | Language: Maithili",
      "Glossary: Teere = bank, Neere = tears, Chhemab = forgive, Parsal paay = touched with feet"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मैथिली-हिंदी शब्द-जोड़ी खेल (5-मिनट मौखिक गतिविधि)",
    "title_en": "Maithili-Hindi Word-Pair Game (5-Minute Oral Drill)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड (कोई लागत नहीं)",
    "materials_en": "Chalk and blackboard only (zero cost)",
    "steps_hi": "शिक्षक विद्यापति के पद का एक मैथिली शब्द बोलें (जैसे \"छेमब\", \"पाओल\", \"सनाने\", \"बिसरहु\") और कक्षा के दो दल बारी-बारी से उसका शुद्ध हिंदी अर्थ बताएँ।",
    "steps_en": "Teacher calls out Maithili words from Ganga Stuti while two classroom teams alternate giving the exact standard Hindi meaning."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "वीर कुँवर सिंह की 5 मुख्य तिथियाँ और गंगा स्तुति के 8 मैथिली शब्दार्थ कॉपी में लिखें।",
    "task_en": "Write 5 key dates of Veer Kunwar Singh and 8 Maithili glossary meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "वीर कुँवर सिंह के सांप्रदायिक सद्भाव (2M) तथा गंगा स्तुति की सप्रसंग व्याख्या (5M) तैयार करें।",
    "task_en": "Prepare the 2M answer on Kunwar Singh’s communal unity and 5M explanation of Ganga Stuti."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"1857 के संग्राम में बिहार और वीर कुँवर सिंह का योगदान\" विषय पर 150 शब्दों का ऐतिहासिक लेख लिखें।",
    "task_en": "Write a 150-word historical note on Bihar and Veer Kunwar Singh’s role in 1857."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "कुछ छात्र समझते हैं कि कुँवर सिंह का दायाँ हाथ कटा था।",
    "misconception_en": "Some students believe Kunwar Singh lost his right arm.",
    "correction_hi": "स्पष्ट करें कि गोली उनके **बाएँ हाथ की कलाई** में लगी थी, जिसे उन्होंने दाएँ हाथ की तलवार से काटकर गंगा को अर्पित किया था।",
    "correction_en": "Clarify that the bullet hit his **left wrist**, which he severed using his right hand."
  },
  {
    "misconception_hi": "छात्र \"नीरे\" को केवल नदी का पानी मानकर \"नयन बह नीरे\" का अर्थ गलत लगा लेते हैं।",
    "misconception_en": "Students interpret \"neere\" only as river water instead of tears.",
    "correction_hi": "बताएँ कि \"नयन\" (आँख) के साथ प्रयुक्त \"नीरे\" का अर्थ यहाँ **आँसू** है।",
    "correction_en": "Explain that paired with \"nayan\" (eyes), \"neere\" specifically means **tears**."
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
    '10000026-0003-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'वीर कुँवर सिंह फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'वीर कुँवर सिंह का जन्मस्थान, माता-पिता, विजय तिथि और दो मुस्लिम सेनानायक याद करें।',
    'Recall Veer Kunwar Singh’s birthplace, parents, victory date, and Muslim commanders.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 5: वीर कुँवर सिंह — जन्मस्थान, आयु, विजयोत्सव तिथि और दो मुस्लिम सेनापति बताएँ।",
  "front_en": "L5: Veer Kunwar Singh — Birthplace, age in 1857, victory date, and two Muslim generals.",
  "back_hi": "जन्म: 1777 ई., जगदीशपुर (भोजपुर) · 1857 में आयु: 80 वर्ष · विजय: 23 अप्रैल 1858 · वीरगति: 26 अप्रैल 1858 · सेनापति: इब्राहिम खाँ व किफायत हुसैन।",
  "back_en": "Born 1777, Jagdishpur (Bhojpur) · Age 80 in 1857 · Victory: 23 April 1858 · Commanders: Ibrahim Khan & Kifayat Hussain.",
  "pronunciation_hi": "ज-ग-दीश-पुर · सा-हेब-जा-दा सिंह · कि-फा-यत हु-सैन",
  "mnemonic_hi": "ट्रिक: 23 अप्रैल विजय -> 26 अप्रैल वीरगति (3 दिन का अंतर)!",
  "mnemonic_en": "Tip: 23 April Victory -> 26 April Martyrdom (3 days apart)!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'गंगा स्तुति फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'महाकवि विद्यापति की उपाधि, जन्मस्थान और गंगा स्तुति के प्रमुख शब्दार्थ दोहराएँ।',
    'Review Vidyapati’s title, birthplace, and key glossary words in Ganga Stuti.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 6: गंगा स्तुति — कवि, उपाधि, जन्मस्थान और छेमब, परसल, सनाने, बिसरहु के अर्थ बताएँ।",
  "front_en": "L6: Ganga Stuti — Poet, title, birthplace, and meanings of chhemab, parsal, sanane, bisarahu.",
  "back_hi": "कवि: विद्यापति (\"मैथिल कोकिल\", बिसफी-मधुबनी) · छेमब = क्षमा करना · परसल = स्पर्श किया · सनाने = स्नान से · बिसरहु = भूलना।",
  "back_en": "Poet: Vidyapati (\"Maithil Kokil\", Bisfi-Madhubani) · Chhemab = forgive · Parsal = touched · Sanane = bath · Bisarahu = forget.",
  "pronunciation_hi": "विद्-या-प-ति · मै-थिल को-किल · छे-मब",
  "mnemonic_hi": "ट्रिक: परसल पाय = पैर से स्पर्श | एकहि सनाने = एक स्नान से कृतार्थ!",
  "mnemonic_en": "Tip: Parsal paay = touched with feet | Ekahi sanane = fulfilled by one bath!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही तथ्य या अर्थ से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'वीर कुँवर सिंह और विद्यापति दोनों पाठों के तथ्यों का मिलान करें।', 'Pair historical facts from Lesson 5 and glossary meanings from Lesson 6.',
    'जगदीशपुर = भोजपुर जिला, सोनपुर मेला = गुप्त क्रांतिकारी बैठक, मैथिल कोकिल = विद्यापति, छेमब = क्षमा करना।', 'All four pairs directly match Lessons 5 and 6.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 5 व 6 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 5 & 6",
  "pairs": [
    {
      "id": "n3-m1",
      "left_hi": "जगदीशपुर",
      "left_en": "Jagdishpur",
      "right_hi": "वीर कुँवर सिंह की जन्मभूमि (भोजपुर)",
      "right_en": "Birthplace of Veer Kunwar Singh (Bhojpur)"
    },
    {
      "id": "n3-m2",
      "left_hi": "सोनपुर मेला",
      "left_en": "Sonepur Fair",
      "right_hi": "कुँवर सिंह की गुप्त बैठकों का केंद्र",
      "right_en": "Site of Kunwar Singh’s secret meetings"
    },
    {
      "id": "n3-m3",
      "left_hi": "मैथिल कोकिल",
      "left_en": "Maithil Kokil",
      "right_hi": "महाकवि विद्यापति की उपाधि",
      "right_en": "Title of Mahakavi Vidyapati"
    },
    {
      "id": "n3-m4",
      "left_hi": "छेमब (गंगा स्तुति)",
      "left_en": "Chhemab (Ganga Stuti)",
      "right_hi": "क्षमा करना",
      "right_en": "To forgive"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'वीर कुँवर सिंह के गंगा बलिदान से जुड़ा वाक्य सही क्रम में सजाएँ:',
    'Arrange the sentence on Veer Kunwar Singh’s offering to the Ganga:',
    NULL, NULL,
    '"वीर कुँवर सिंह ने" से शुरू करें और "अर्पित कर दिया" पर समाप्त करें।', 'Start with "वीर कुँवर सिंह ने" and end with "अर्पित कर दिया".',
    'सही वाक्य: "वीर कुँवर सिंह ने अपना घायल बायाँ हाथ गंगा को अर्पित कर दिया"।', 'Exact sentence: "वीर कुँवर सिंह ने अपना घायल बायाँ हाथ गंगा को अर्पित कर दिया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वीर कुँवर सिंह के बलिदान का शुद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Veer Kunwar Singh’s sacrifice",
  "grammar_formula": "कर्ता (वीर कुँवर सिंह ने) + कर्म (अपना घायल बायाँ हाथ) + संप्रदान (गंगा को) + क्रिया",
  "tokens": [
    "वीर",
    "कुँवर",
    "सिंह",
    "ने",
    "अपना",
    "घायल",
    "बायाँ",
    "हाथ",
    "गंगा",
    "को",
    "अर्पित",
    "कर",
    "दिया"
  ],
  "distractors": [
    "दायाँ",
    "पैर"
  ],
  "correct_sentence": "वीर कुँवर सिंह ने अपना घायल बायाँ हाथ गंगा को अर्पित कर दिया",
  "pronunciation_hi": "वीर कुँ-वर सिंह ने अ-प-ना घा-यल बा-याँ हाथ गं-गा को अर्-पित कर दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'गंगा स्तुति के भाव को दर्शाने वाला वाक्य सही क्रम में जोड़ें:',
    'Build the sentence expressing Vidyapati’s closing prayer in Ganga Stuti:',
    NULL, NULL,
    '"कवि विद्यापति" से प्रारंभ करें और "प्रार्थना करते हैं" पर समाप्त करें।', 'Begin with "कवि विद्यापति" and finish with "प्रार्थना करते हैं".',
    'सही वाक्य: "कवि विद्यापति अंतकाल में न भूलने की माँ गंगा से प्रार्थना करते हैं"।', 'Exact sentence: "कवि विद्यापति अंतकाल में न भूलने की माँ गंगा से प्रार्थना करते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "गंगा स्तुति की अंतिम प्रार्थना का वाक्य बनाएँ",
  "prompt_en": "Assemble Vidyapati’s closing prayer sentence",
  "grammar_formula": "कर्ता (कवि विद्यापति) + अधिकरण (अंतकाल में) + संबंध + अपादान (माँ गंगा से) + क्रिया",
  "tokens": [
    "कवि",
    "विद्यापति",
    "अंतकाल",
    "में",
    "न",
    "भूलने",
    "की",
    "माँ",
    "गंगा",
    "से",
    "प्रार्थना",
    "करते",
    "हैं"
  ],
  "distractors": [
    "क्रोध",
    "त्याग"
  ],
  "correct_sentence": "कवि विद्यापति अंतकाल में न भूलने की माँ गंगा से प्रार्थना करते हैं",
  "pronunciation_hi": "क-वि विद्-या-प-ति अं-त-काल में न भू-ल-ने की माँ गं-गा से प्रार्-थ-ना कर-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "वीर कुँवर सिंह के सांप्रदायिक सद्भाव के दो प्रमाण लिखें" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Pick the 2/2 marks response proving Veer Kunwar Singh’s communal harmony:',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें उनके मुस्लिम सेनानायकों और साझा त्योहारों व जनकल्याण का प्रामाणिक उल्लेख हो।', 'Select the response naming his Muslim commanders and shared festivals/schools.',
    'इब्राहिम खाँ व किफायत हुसैन को उच्च सैन्य पद देना तथा होली-मुहर्रम मिलकर मनाना उनके सांप्रदायिक सद्भाव का प्रामाणिक प्रमाण है।', 'Citing Ibrahim Khan, Kifayat Hussain, and shared celebrations of Holi and Muharram earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कुँवर सिंह का सांप्रदायिक सद्भाव (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Kunwar Singh’s Communal Harmony (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "वे केवल अपने गाँव जगदीशपुर में रहते थे और किसी अन्य समुदाय से नहीं मिलते थे।",
      "label_en": "He stayed confined to Jagdishpur and avoided other communities."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "उन्होंने अंग्रेज़ों से संधि करके युद्ध बंद कर दिया था।",
      "label_en": "He signed a peace treaty with the British to end the uprising."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "उनकी सेना में इब्राहिम खाँ और किफायत हुसैन उच्च पदों पर थे, वे होली व मुहर्रम दोनों साथ मनाते थे तथा उन्होंने पाठशाला और मकतब दोनों बनवाए।",
      "label_en": "Muslim officers Ibrahim Khan and Kifayat Hussain held high commands in his army, Holi and Muharram were celebrated together, and he built both pathshalas and maktabs."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "उन्हें केवल घुड़सवारी और कुश्ती पसंद थी, समाज के कार्यों में रुचि नहीं थी।",
      "label_en": "He only liked riding horses and had no interest in public welfare."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'जन्मस्थान पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'वीर कुँवर सिंह का जन्म बिहार के किस प्रसिद्ध गाँव में हुआ था?',
    'In which famous village of Bihar was Veer Kunwar Singh born?',
    $json$[{"key":"A","text_hi":"जगदीशपुर (भोजपुर)","text_en":"Jagdishpur (Bhojpur)"},{"key":"B","text_hi":"बिसफी (मधुबनी)","text_en":"Bisfi (Madhubani)"},{"key":"C","text_hi":"सिमरिया (बेगूसराय)","text_en":"Simaria (Begusarai)"},{"key":"D","text_hi":"डुमराँव (बक्सर)","text_en":"Dumraon (Buxar)"}]$json$::jsonb, 'A',
    'आरा (भोजपुर/शाहाबाद) जिले का ऐतिहासिक क्रांतिकारी केंद्र।', 'Historic 1857 stronghold in Bhojpur (Shahabad) district.',
    'वीर कुँवर सिंह का जन्म 1777 ई. में भोजपुर जिले के जगदीशपुर गाँव में हुआ था।', 'He was born at Jagdishpur in Bhojpur district in 1777 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"गंगा स्तुति" कविता के रचयिता कौन हैं?',
    'Who composed the devotional poem "Ganga Stuti"?',
    $json$[{"key":"A","text_hi":"संत कबीरदास","text_en":"Sant Kabirdas"},{"key":"B","text_hi":"महाकवि विद्यापति","text_en":"Mahakavi Vidyapati"},{"key":"C","text_hi":"माखनलाल चतुर्वेदी","text_en":"Makhanlal Chaturvedi"},{"key":"D","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"}]$json$::jsonb, 'B',
    'इन्हें "मैथिल कोकिल" के नाम से जाना जाता है।', 'Revered across Mithila and Bihar as "Maithil Kokil".',
    '"गंगा स्तुति" के रचनाकार मिथिला के महाकवि विद्यापति हैं।', 'Mahakavi Vidyapati composed "Ganga Stuti".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'गंगा बलिदान प्रसंग', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'गंगा नदी पार करते समय गोली लगने पर वीर कुँवर सिंह ने अपना कौन-सा हाथ काटकर गंगा को अर्पित कर दिया?',
    'Which injured arm did Veer Kunwar Singh sever and offer to Mother Ganga?',
    $json$[{"key":"A","text_hi":"दायाँ हाथ","text_en":"Right arm"},{"key":"B","text_hi":"दोनों हाथ","text_en":"Both arms"},{"key":"C","text_hi":"बायाँ हाथ","text_en":"Left arm"},{"key":"D","text_hi":"दायाँ कंधा","text_en":"Right shoulder"}]$json$::jsonb, 'C',
    'उन्होंने दाएँ हाथ की तलवार से दूसरा हाथ काटा था।', 'He used his sword in the right hand to sever the injured wrist.',
    'कैप्टन डगलस की गोली बाएँ हाथ की कलाई में लगी थी, जिसे उन्होंने काटकर गंगा को अर्पित कर दिया।', 'Shot in the left wrist, he severed his left arm to prevent infection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'शब्दार्थ पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"बड़ सुख सार पाओल तुअ तीरे। छोड़इत निकट नयन बह नीरे॥" में "नीरे" का क्या अर्थ है?',
    'What does "neere" signify in the opening couplet of "Ganga Stuti"?',
    $json$[{"key":"A","text_hi":"समुद्र","text_en":"Ocean"},{"key":"B","text_hi":"कमल का फूल","text_en":"Lotus flower"},{"key":"C","text_hi":"सुगंधित पवन","text_en":"Fragrant breeze"},{"key":"D","text_hi":"आँसू","text_en":"Tears"}]$json$::jsonb, 'D',
    'गंगा तट छोड़ते समय कवि के नेत्रों से क्या बहता है?', 'What streams from the poet’s eyes while departing Ganga’s bank?',
    'यहाँ "नयन बह नीरे" में "नीरे" का अर्थ वियोग के आँसू है।', 'Paired with "nayan" (eyes), "neere" means tears of parting.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'विजयोत्सव तिथि', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'वीर कुँवर सिंह ने जगदीशपुर पर पुनः विजय प्राप्त कर किस तिथि को अपना ध्वज फहराया (विजयोत्सव दिवस)?',
    'On which date did Veer Kunwar Singh recapture Jagdishpur (celebrated as Vijayotsav Diwas)?',
    $json$[{"key":"A","text_hi":"23 अप्रैल 1858","text_en":"23 April 1858"},{"key":"B","text_hi":"15 अगस्त 1857","text_en":"15 August 1857"},{"key":"C","text_hi":"26 जनवरी 1858","text_en":"26 January 1858"},{"key":"D","text_hi":"2 अक्टूबर 1858","text_en":"2 October 1858"}]$json$::jsonb, 'A',
    'उनकी वीरगति (26 अप्रैल 1858) से ठीक तीन दिन पूर्व।', 'Exactly three days prior to his martyrdom on 26 April 1858.',
    '23 अप्रैल 1858 को उन्होंने जगदीशपुर पर पुनः विजय प्राप्त की, जिसे बिहार में विजयोत्सव के रूप में मनाया जाता है।', 'He reclaimed Jagdishpur on 23 April 1858.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'क्षमा-याचना कारण', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'कवि विद्यापति माँ गंगा से किस "अपराध" को क्षमा करने की प्रार्थना करते हैं?',
    'For which "offence" does Vidyapati beg Mother Ganga’s forgiveness?',
    $json$[{"key":"A","text_hi":"काव्य न लिखने का अपराध","text_en":"Not writing enough poetry"},{"key":"B","text_hi":"स्नान करते समय अपने पैरों से गंगाजल का स्पर्श करने का","text_en":"Touching Ganga’s holy water with his feet while bathing"},{"key":"C","text_hi":"नाव से नदी पार करने का","text_en":"Crossing the river by boat"},{"key":"D","text_hi":"पुष्प अर्पित न करने का","text_en":"Forgetting to offer flowers"}]$json$::jsonb, 'B',
    '"परसल माय पाय तुअ पानी" पंक्ति का अर्थ देखें।', 'Recall the line "Parsal maay paay tua pani".',
    'कवि विनम्रता से कहते हैं कि स्नान करते समय उनके पैरों ने माता के पवित्र जल को छुआ — यही उनका अपराध है।', 'He humbly apologizes for touching her sacred water with his feet.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'ऐतिहासिक गुप्त बैठक', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'अंग्रेज़ों के विरुद्ध क्रांति की गुप्त योजना बनाने के लिए वीर कुँवर सिंह ने बिहार के किस मेले को चुना?',
    'Which historic Bihar fair did Veer Kunwar Singh use for secret revolutionary meetings?',
    $json$[{"key":"A","text_hi":"पितृपक्ष मेला (गया)","text_en":"Pitripaksha Mela (Gaya)"},{"key":"B","text_hi":"मकर मेला (राजगीर)","text_en":"Makar Mela (Rajgir)"},{"key":"C","text_hi":"सोनपुर का मेला","text_en":"Sonepur Fair"},{"key":"D","text_hi":"सौराठ सभा (मधुबनी)","text_en":"Saurath Sabha (Madhubani)"}]$json$::jsonb, 'C',
    'एशिया का सबसे बड़ा पारंपरिक पशु मेला जो गंगा-गंडक संगम पर लगता है।', 'Asia’s famous traditional fair near the Ganga-Gandak confluence.',
    'वीर कुँवर सिंह ने सोनपुर मेले की भारी भीड़ का उपयोग क्रांतिकारी बैठकों के लिए किया था।', 'He utilized the huge gathering at the Sonepur Fair for secret planning.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'गंगा स्तुति का सार', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"जनम कृतारथ एकहि सनाने" पंक्ति के माध्यम से महाकवि विद्यापति क्या सिद्ध करते हैं?',
    'What does Vidyapati emphasize through the line "Janam kritarath ekahi sanane"?',
    $json$[{"key":"A","text_hi":"केवल कठिन योग ही मुक्ति देता है","text_en":"Only harsh yoga yields liberation"},{"key":"B","text_hi":"मनुष्य को यात्रा नहीं करनी चाहिए","text_en":"One should avoid travel"},{"key":"C","text_hi":"गंगा केवल राजाओं की नदी है","text_en":"Ganga belongs only to kings"},{"key":"D","text_hi":"गंगा में एक बार श्रद्धापूर्ण स्नान से ही मानव जन्म धन्य हो जाता है","text_en":"A single reverent bath in the Ganga fulfills human life"}]$json$::jsonb, 'D',
    '"कृतारथ" का अर्थ धन्य/सफल और "एकहि सनाने" का अर्थ एक स्नान से है।', '"Kritarath" means fulfilled and "ekahi sanane" means by a single bath.',
    'विद्यापति कहते हैं कि माँ गंगा के जल में एक बार स्नान से ही जन्म सफल हो जाता है।', 'He celebrates that one devout bath in the Ganga makes life blessed and complete.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'Exam Pool: सांप्रदायिक एकता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'वीर कुँवर सिंह की सेना में उच्च पदों पर आसीन दो मुस्लिम सेनानायक कौन थे?',
    'Who were the two senior Muslim commanders in Veer Kunwar Singh’s army?',
    $json$[{"key":"A","text_hi":"इब्राहिम खाँ और किफायत हुसैन","text_en":"Ibrahim Khan and Kifayat Hussain"},{"key":"B","text_hi":"मीर कासिम और अलीवर्दी खाँ","text_en":"Mir Qasim and Alivardi Khan"},{"key":"C","text_hi":"शेरशाह और हुमायूँ","text_en":"Sher Shah and Humayun"},{"key":"D","text_hi":"टीपू सुल्तान और हैदर अली","text_en":"Tipu Sultan and Hyder Ali"}]$json$::jsonb, 'A',
    'पाठ में कुँवर सिंह के सांप्रदायिक सद्भाव के प्रमाण रूप में उद्धृत दो नाम।', 'The two officers cited in Lesson 5 as proof of his communal harmony.',
    'इब्राहिम खाँ और किफायत हुसैन वीर कुँवर सिंह की सेना के प्रमुख सेनानायक थे।', 'Ibrahim Khan and Kifayat Hussain served as high-ranking officers under him.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'Exam Pool: विद्यापति जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"मैथिल कोकिल" महाकवि विद्यापति का जन्म बिहार के किस जिले के बिसफी गाँव में हुआ था?',
    'In which district of Bihar is Bisfi village, the birthplace of Mahakavi Vidyapati?',
    $json$[{"key":"A","text_hi":"भोजपुर","text_en":"Bhojpur"},{"key":"B","text_hi":"मधुबनी","text_en":"Madhubani"},{"key":"C","text_hi":"गया","text_en":"Gaya"},{"key":"D","text_hi":"भागलपुर","text_en":"Bhagalpur"}]$json$::jsonb, 'B',
    'मिथिलांचल का विश्वप्रसिद्ध कला व साहित्य जिला।', 'The heartland district of Mithila art and literature.',
    'महाकवि विद्यापति का जन्म बिहार के मधुबनी जिले के बिसफी गाँव में हुआ था।', 'Vidyapati was born in Bisfi village of Madhubani district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'Exam Pool: गंगा स्तुति भाषा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'पाठ्यपुस्तक किसलय भाग-2 में संकलित "गंगा स्तुति" पद मूलतः किस भाषा में रचित है?',
    'In which language was Vidyapati’s "Ganga Stuti" originally composed?',
    $json$[{"key":"A","text_hi":"बंगला","text_en":"Bengali"},{"key":"B","text_hi":"मराठी","text_en":"Marathi"},{"key":"C","text_hi":"मैथिली","text_en":"Maithili"},{"key":"D","text_hi":"पंजाबी","text_en":"Punjabi"}]$json$::jsonb, 'C',
    'बिहार की समृद्ध साहित्यिक भाषा जो संविधान की 8वीं अनुसूची में शामिल है।', 'Bihar’s classical language included in the Eighth Schedule of India’s Constitution.',
    'विद्यापति रचित "गंगा स्तुति" मधुर मैथिली भाषा का अमर भक्ति-पद है।', 'Vidyapati composed "Ganga Stuti" in Maithili.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'Exam Pool: 1857 अभियान तिथि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    '22 मार्च 1858 को वीर कुँवर सिंह ने अंग्रेज़ों को परास्त कर किस प्रमुख नगर पर अधिकार किया था?',
    'Which major town did Veer Kunwar Singh capture on 22 March 1858?',
    $json$[{"key":"A","text_hi":"मद्रास","text_en":"Madras"},{"key":"B","text_hi":"कलकत्ता","text_en":"Calcutta"},{"key":"C","text_hi":"बंबई","text_en":"Bombay"},{"key":"D","text_hi":"आज़मगढ़","text_en":"Azamgarh"}]$json$::jsonb, 'D',
    'पूर्वी उत्तर प्रदेश का ऐतिहासिक नगर जिसे जीतने के बाद वे जगदीशपुर लौटे।', 'Historic town in eastern Uttar Pradesh captured shortly before his return to Jagdishpur.',
    '22 मार्च 1858 को वीर कुँवर सिंह ने आज़मगढ़ पर विजय प्राप्त की थी।', 'Veer Kunwar Singh captured Azamgarh on 22 March 1858.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    'महाकवि विद्यापति गंगा तट छोड़ते समय क्यों दुखी हैं और वे माँ गंगा से क्या प्रार्थना करते हैं?',
    'Why is Mahakavi Vidyapati sorrowful while leaving Ganga’s bank, and what does he pray for?',
    NULL, NULL,
    'दो बिंदु स्पष्ट करें: (1) तट पर मिले परम सुख से वियोग के आँसू; (2) पुनः दर्शन व अंतकाल में शरण की प्रार्थना।', 'Cover both points: tears of parting after supreme joy, and prayer for return & final grace.',
    NULL, NULL,
    'महाकवि **विद्यापति** रचित *"गंगा स्तुति"* के अनुसार:
1. **दुख का कारण:** माँ गंगा के पावन तट पर रहकर कवि को जीवन का श्रेष्ठतम सुख (बड़ सुख सार) मिला था, इसलिए उस तट को छोड़ते समय वियोग की पीड़ा से उनकी आँखों में आँसू बहने लगते हैं।
2. **प्रार्थना:** वे हाथ जोड़कर प्रार्थना करते हैं कि उन्हें बार-बार माँ गंगा के दर्शन हों, पैरों से जल छूने का अपराध क्षमा हो और अंतकाल (मृत्यु के समय) में माँ उन्हें न भूलें।', 'According to Mahakavi **Vidyapati’s** *"Ganga Stuti"*:
1. **Reason for Sorrow:** Having experienced supreme spiritual joy on Mother Ganga’s bank, parting from her fills his eyes with tears.
2. **Prayer:** Folding his hands, he prays to behold her again, seeks pardon for touching her holy water with his feet, and pleads not to be forgotten at life’s final hour.',
    $json$[{"cue_hi":"तट पर परम सुख -> छोड़ते समय नयन बह नीरे","cue_en":"Bliss on bank -> tears upon parting"},{"cue_hi":"प्रार्थना: पुनः दर्शन, अपराध क्षमा, अंतकाल में शरण","cue_en":"Prayer: return darshan, pardon, grace at death"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तट पर मिले सुख और विछोह के कारण आँसू बहने का उल्लेख","criterion_en":"Explaining bliss on the bank and tears of parting"},{"step_no":2,"marks":1,"criterion_hi":"पुनः दर्शन, क्षमा-याचना व अंतकाल की प्रार्थना का उल्लेख","criterion_en":"Mentioning prayer for return, forgiveness, and final grace"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0003-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch3', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    '1857 के प्रथम स्वाधीनता संग्राम में बाबू वीर कुँवर सिंह के अदम्य साहस, रणकौशल और सांप्रदायिक एकता के योगदान का विस्तार से वर्णन कीजिए।',
    'Describe in detail Babu Veer Kunwar Singh’s valour, military strategy, and communal harmony during the 1857 War of Independence.',
    NULL, NULL,
    'चार शीर्षकों में लिखें: परिचय व 1857 नेतृत्व, छापामार युद्ध व प्रमुख विजय, गंगा बलिदान व विजयोत्सव, तथा सांप्रदायिक सद्भाव।', 'Structure in 4 sections: Intro & 1857 leadership, Guerrilla victories, Ganga sacrifice & 23 April, and Communal harmony.',
    NULL, NULL,
    'बिहार के जगदीशपुर (भोजपुर) में 1777 ई. में जन्मे **बाबू वीर कुँवर सिंह** 1857 के प्रथम स्वाधीनता संग्राम के अद्वितीय महानायक थे।
1. **वृद्धावस्था में अदम्य साहस:** 80 वर्ष की आयु में भी उन्होंने दानापुर सैनिक छावनी के विद्रोह का नेतृत्व संभाला और 27 जुलाई 1857 को आरा पर अधिकार कर लिया। उन्होंने सोनपुर मेले का उपयोग गुप्त क्रांतिकारी बैठकों के लिए किया।
2. **रणकौशल एवं प्रमुख अभियान:** वे छापामार युद्ध में अत्यंत निपुण थे। रीवा, कालपी, कानपुर और लखनऊ में संघर्ष करते हुए उन्होंने 22 मार्च 1858 को आज़मगढ़ पर ऐतिहासिक विजय प्राप्त की।
3. **गंगा को भुजा समर्पण व 23 अप्रैल विजय:** गंगा पार करते समय कैप्टन डगलस की गोली बाएँ हाथ की कलाई में लगी। ज़हर फैलने से रोकने हेतु उन्होंने अपनी तलवार से वह हाथ काटकर माँ गंगा को अर्पित कर दिया और 23 अप्रैल 1858 को जगदीशपुर जीतकर अपना ध्वज फहराया। तीन दिन बाद 26 अप्रैल 1858 को वे वीरगति को प्राप्त हुए।
4. **सांप्रदायिक सद्भाव व समाजसेवा:** उनकी सेना में इब्राहिम खाँ और किफायत हुसैन उच्च सेनानायक थे। वे होली और मुहर्रम मिलकर मनाते थे तथा उन्होंने जनहित में पाठशालाएँ, मकतब, कुएँ, तालाब और सड़कें बनवाईं।', 'Born in 1777 at Jagdishpur (Bhojpur, Bihar), **Babu Veer Kunwar Singh** stands as the immortal hero of the 1857 uprising.
1. **Courage at Age 80:** Leading rebellious Danapur sepoys, he captured Arrah on 27 July 1857 and used the Sonepur Fair for secret planning.
2. **Guerrilla Brilliance:** Fighting across Rewa, Kalpi, Kanpur, and Lucknow, he captured Azamgarh on 22 March 1858.
3. **Sacrifice & Victory:** Shot in the left wrist by Captain Douglas while crossing the Ganga, he severed his wounded arm as an offering to Mother Ganga and recaptured Jagdishpur on 23 April 1858, attaining martyrdom on 26 April 1858.
4. **Communal Harmony:** He appointed Muslim generals Ibrahim Khan and Kifayat Hussain, celebrated Holi and Muharram together, and built pathshalas, maktabs, wells, ponds, and roads.',
    $json$[{"cue_hi":"जन्म 1777 जगदीशपुर · 80 वर्ष में 1857 नेतृत्व","cue_en":"Born 1777 Jagdishpur · Led 1857 at age 80"},{"cue_hi":"सोनपुर मेला बैठक · आरा व आज़मगढ़ (22 मार्च 1858) विजय","cue_en":"Sonepur Fair · Arrah & Azamgarh victories"},{"cue_hi":"बायाँ हाथ गंगा को अर्पित · 23 अप्रैल विजय · 26 अप्रैल वीरगति","cue_en":"Left arm to Ganga · 23 April Victory · 26 April Martyrdom"},{"cue_hi":"इब्राहिम खाँ, किफायत हुसैन · होली-मुहर्रम · पाठशाला-मकतब","cue_en":"Muslim commanders · Holi-Muharram · Schools & maktabs"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जगदीशपुर जन्म व 80 वर्ष की आयु में 1857 नेतृत्व का परिचय","criterion_en":"Introduction with Jagdishpur birth and 1857 leadership"},{"step_no":2,"marks":1.5,"criterion_hi":"दानापुर, आरा, आज़मगढ़ विजय व छापामार युद्ध कौशल का वर्णन","criterion_en":"Danapur, Arrah, Azamgarh campaigns and guerrilla skill"},{"step_no":3,"marks":1.5,"criterion_hi":"गंगा को भुजा अर्पण, 23 अप्रैल विजय व 26 अप्रैल वीरगति","criterion_en":"Offering arm to Ganga, 23 April victory & 26 April martyrdom"},{"step_no":4,"marks":1,"criterion_hi":"इब्राहिम खाँ, किफायत हुसैन व जनकल्याणकारी कार्यों का उल्लेख","criterion_en":"Communal harmony and public welfare works"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-9-SIL-NHI-CH4 — Cycle Ki Sawari (Sudarshan), Bachpan Ke Din (Dr. Kalam) & Varsha Bahar (Mukutdhar Pandey)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: साइकिल की सवारी, बचपन के दिन एवं वर्षा बहार (पाठ 7–9)",
  "title_en": "30-Second Mindmap: Cycle Ki Sawari, Bachpan Ke Din & Varsha Bahar (L7–9)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-4-root",
    "label_hi": "हास्य, संस्मरण एवं प्रकृति-काव्य",
    "label_en": "Humour, Memoir & Nature Poetry",
    "subtitle_hi": "किसलय भाग-2, पाठ 7–9 · सुदर्शन · डॉ. कलाम · मुकुटधर पांडेय",
    "subtitle_en": "Kislay Part-2, Ch 7–9 · Sudarshan · Dr. Kalam · Mukutdhar Pandey"
  },
  "branches": [
    {
      "id": "nhl9-4-b1",
      "label_hi": "1. साइकिल की सवारी (पाठ 7)",
      "label_en": "1. Cycle Ki Sawari (Lesson 7)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-4-b1a",
          "label_hi": "लेखक: सुदर्शन | दो काम नहीं आते थे: साइकिल व हारमोनियम",
          "label_en": "Author: Sudarshan | Could not do: cycling & harmonium"
        },
        {
          "id": "nhl9-4-b1b",
          "label_hi": "पात्र: तिवारी लक्ष्मी नारायण व उस्ताद (20 रु.) | जंभक मलहम व ताँगा टक्कर",
          "label_en": "Tiwariji & Ustad (Rs. 20) | Jambhak ointment & tonga crash"
        }
      ]
    },
    {
      "id": "nhl9-4-b2",
      "label_hi": "2. बचपन के दिन (पाठ 8)",
      "label_en": "2. Bachpan Ke Din (Lesson 8)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-4-b2a",
          "label_hi": "लेखक: डॉ. ए.पी.जे. अब्दुल कलाम (रामेश्वरम्, तमिलनाडु)",
          "label_en": "Author: Dr. A.P.J. Abdul Kalam (Rameswaram, Tamil Nadu)"
        },
        {
          "id": "nhl9-4-b2b",
          "label_hi": "3 मित्र: रामानंद शास्त्री, अरविंदन, शिवप्रकाशन | अखबार: दिनमणि",
          "label_en": "3 Friends: Ramanadha Sastry, Aravindan, Sivaprakasan | Dinamani"
        }
      ]
    },
    {
      "id": "nhl9-4-b3",
      "label_hi": "3. कलाम के प्रेरक गुरु व एकता",
      "label_en": "3. Kalam’s Teachers & Unity",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-4-b3a",
          "label_hi": "पक्षी लक्ष्मण शास्त्री ने भेदभाव करने वाले शिक्षक को सुधारा",
          "label_en": "Pakshi Lakshmana Sastry corrected the biased new teacher"
        },
        {
          "id": "nhl9-4-b3b",
          "label_hi": "विज्ञान शिक्षक शिवसुब्रह्मण्यम अय्यर ने अपने घर भोजन कराया",
          "label_en": "Science teacher Sivasubramania Iyer hosted Kalam for meals"
        }
      ]
    },
    {
      "id": "nhl9-4-b4",
      "label_hi": "4. वर्षा बहार (पाठ 9)",
      "label_en": "4. Varsha Bahar (Lesson 9)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-4-b4a",
          "label_hi": "कवि: मुकुटधर पांडेय | विधा: प्रकृति-चित्रण कविता",
          "label_en": "Poet: Mukutdhar Pandey | Genre: Nature Poem"
        },
        {
          "id": "nhl9-4-b4b",
          "label_hi": "बिजली, बादल, ठंडी हवा, गुलाब, मेंढक, मोर, पपीहा व किसान का उल्लास",
          "label_en": "Lightning, clouds, cool breeze, roses, frogs, peacocks & farmers’ joy"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-4-sec1",
    "order": 1,
    "heading_hi": "1. साइकिल की सवारी (सुदर्शन): हास्य-व्यंग्य कथा का सार व रोचक प्रसंग",
    "heading_en": "1. Cycle Ki Sawari (Sudarshan): Satirical Humour, Plot & Characters",
    "analogy_hi": "बिहार के गाँव-कस्बों में हर बच्चे को याद होगा कि पहली बार साइकिल सीखते समय हैंडल डगमगाता है और कई बार घुटने छिल जाते हैं। प्रसिद्ध कथाकार **सुदर्शन** ने बड़े-बुजुर्ग उम्र में साइकिल सीखने के इसी अनुभव को **\"साइकिल की सवारी\"** में हँसी-ठहाकों से भर दिया है।",
    "analogy_en": "Every student in Bihar remembers wobbly handlebars and scraped knees while learning to ride a bicycle. Celebrated writer Sudarshan turns a grown man’s stubborn attempt to learn cycling into laugh-out-loud satire.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "साइकिल की सवारी — उत्साह से ताँगा दुर्घटना तक का हास्य-क्रम",
      "title_en": "Cycle Ki Sawari — Hilarious Chain of Events",
      "caption_hi": "लेखक का अहंकार, तैयारी, उस्ताद की फीस और मज़ेदार अंत",
      "caption_en": "From proud determination and ointment shopping to the comic crash",
      "direction": "LR",
      "steps": [
        {
          "id": "cs1",
          "label_hi": "1. संकल्प व तैयारी",
          "label_en": "1. Resolve & Prep",
          "detail_hi": "1932 में निश्चय; फटे कपड़े व जंभक मलहम के 2 डिब्बे",
          "detail_en": "1932 resolve; old clothes & 2 tins of Jambhak ointment",
          "accent": "indigo"
        },
        {
          "id": "cs2",
          "label_hi": "2. तिवारी जी व उस्ताद",
          "label_en": "2. Tiwariji & Ustad",
          "detail_hi": "मित्र तिवारी जी ने 20 रु. में उस्ताद से सीखना तय कराया",
          "detail_en": "Friend Tiwariji arranged an instructor for Rs. 20",
          "accent": "amber"
        },
        {
          "id": "cs3",
          "label_hi": "3. लॉरेंस बाग अभ्यास",
          "label_en": "3. Lawrence Bagh Ride",
          "detail_hi": "10 दिन में थोड़ा चलाना सीखा; अकेले सड़क पर उतरे",
          "detail_en": "Basic balance in 10 days; rode solo onto the street",
          "accent": "emerald"
        },
        {
          "id": "cs4",
          "label_hi": "4. ताँगा टक्कर व दोषारोपण",
          "label_en": "4. Tonga Crash & Blame",
          "detail_hi": "ताँगे से टकराकर घायल; तिवारी जी की पत्नी का ताँगा निकला",
          "detail_en": "Crashed into Tiwariji’s family tonga; blamed Tiwariji!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "cs1",
          "to": "cs2",
          "label_hi": "मदद",
          "label_en": "Help"
        },
        {
          "from": "cs2",
          "to": "cs3",
          "label_hi": "अभ्यास",
          "label_en": "Practice"
        },
        {
          "from": "cs3",
          "to": "cs4",
          "label_hi": "हास्य अंत",
          "label_en": "Comic ending"
        }
      ]
    },
    "concept_md_hi": "### लेखक परिचय — सुदर्शन\n- **मूल नाम:** बद्रीनाथ भट्ट (जन्म 1895, सियालकोट); प्रेमचंद परंपरा के सशक्त कहानीकार (*हार की जीत* के प्रसिद्ध लेखक)।\n\n### कहानी के प्रमुख बिंदु\n1. **दो अधूरे शौक:** लेखक को हमेशा लगता था कि वे सब कुछ कर सकते हैं, बस दो काम नहीं आते थे — **हारमोनियम बजाना** और **साइकिल चलाना**। 1932 में अपने छोटे बेटे को साइकिल चलाते देख उन्हें भी साइकिल सीखने की धुन सवार हो गई।\n2. **विचित्र तैयारी:** उन्होंने पत्नी से अपने फटे-पुराने कपड़े सिलवाए ताकि गिरने पर नए कपड़े न फटें, और बाज़ार से चोट पर लगाने के लिए **जंभक मलहम के दो डिब्बे** पहले ही खरीद लिए।\n3. **तिवारी जी और उस्ताद:** मित्र **तिवारी लक्ष्मी नारायण** शतरंज खेलने आए और एक **उस्ताद** से मिलवाया। उस्ताद ने दूसरों से 50 रुपये लेने की बात कहकर लेखक से केवल **20 रुपये** फीस तय की। लेखक ने उन्हें मुफ्त में मिठाई-चाय भी पिलाई।\n4. **हास्यास्पद दुर्घटना:** आठ-दस दिन में थोड़ा चलाना सीखकर लेखक आत्मविश्वास से भर गए। एक दिन सड़क पर अकेले साइकिल चलाते समय सामने से आ रहे एक **ताँगे** से टकरा गए और बुरी तरह गिर पड़े। बाद में पता चला कि वह ताँगा स्वयं **तिवारी जी की पत्नी और बच्चों** का था! लेखक ने अपनी गलती मानने के बजाय हँसते-हँसते सारा दोष तिवारी जी पर मढ़ दिया।",
    "concept_md_en": "### Author — Sudarshan (Badrinath Bhatt)\n- Renowned realist and humourist in the Premchand tradition (also author of *Haar Ki Jeet*).\n\n### Core Story Points\n1. **Two Missing Skills:** The narrator lacked only two skills — playing the **harmonium** and riding a **bicycle**.\n2. **Comic Preparation:** He mended torn old clothes and bought two tins of **Jambhak ointment** in advance.\n3. **Tiwariji & Ustad:** Chess friend Tiwari Lakshmi Narayan fixed lessons with an instructor (*Ustad*) for **Rs. 20**.\n4. **Hilarious Crash:** Overconfident after ten days, the narrator collided with a horse-drawn **tonga** carrying Tiwariji’s own wife and children — yet comically blamed Tiwariji instead of himself!",
    "exam_tip_hi": "OMR के 4 अचूक तथ्य: लेखक को क्या दो काम नहीं आते थे (**साइकिल और हारमोनियम**), कौन-सा मलहम खरीदा (**जंभक मलहम**), उस्ताद की फीस (**20 रुपये**), और टक्कर किससे हुई (**ताँगे से**)।",
    "exam_tip_en": "Four sure-shot OMR points: two missing skills (**cycling & harmonium**), ointment (**Jambhak**), fee (**Rs. 20**), collision (**tonga**).",
    "glossary_terms": [
      {
        "term_hi": "हास्य-व्यंग्य",
        "term_en": "Humour & Satire",
        "pronunciation_hi": "हास्-य व्यं-ग्य",
        "definition_hi": "मनोरंजक हँसी के माध्यम से मानवीय कमज़ोरियों (अहंकार, शेखी) पर हल्का कटाक्ष।",
        "definition_en": "Witty storytelling that gently exposes human vanity and folly through laughter."
      },
      {
        "term_hi": "ताँगा",
        "term_en": "Horse-Drawn Carriage",
        "pronunciation_hi": "ताँ-गा",
        "definition_hi": "घोड़े द्वारा खींची जाने वाली दोपहिया सवारी गाड़ी।",
        "definition_en": "A traditional two-wheeled horse-drawn carriage."
      }
    ],
    "quick_check": {
      "q_hi": "लेखक ने साइकिल सीखने से पहले बाज़ार से कौन-सा मलहम खरीदा था?",
      "q_en": "Which ointment did the narrator buy before starting bicycle lessons?",
      "answer_hi": "चोट लगने की आशंका से उन्होंने **जंभक मलहम के दो डिब्बे** खरीदे थे।",
      "answer_en": "Anticipating falls, he bought **two tins of Jambhak ointment**."
    }
  },
  {
    "id": "nhl9-4-sec2",
    "order": 2,
    "heading_hi": "2. बचपन के दिन (डॉ. ए.पी.जे. अब्दुल कलाम): रामेश्वरम्, मित्रता और सांप्रदायिक एकता",
    "heading_en": "2. Bachpan Ke Din (Dr. A.P.J. Abdul Kalam): Rameswaram, Friendship & Secular Unity",
    "analogy_hi": "सोचिए एक साधारण नाव-निर्माता परिवार का बालक जो बचपन में इमली के बीज बेचकर और अखबार बाँटकर अपनी पहली कमाई करता है, वह एक दिन भारत का **\"मिसाइल मैन\"** और **11वाँ राष्ट्रपति** बन जाता है! डॉ. कलाम का यह संस्मरण हर बिहार के छात्र को बड़े सपने देखने का हौसला देता है।",
    "analogy_en": "A boat-owner’s son who sold tamarind seeds and delivered newspapers to earn his first wages went on to become India’s Missile Man and 11th President — inspiring every Bihar student to dream big.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बचपन के दिन (डॉ. कलाम) — प्रमुख व्यक्ति और उनका प्रभाव",
      "title_en": "Bachpan Ke Din (Dr. Kalam) — Key People & Their Influence",
      "caption_hi": "परीक्षा में बार-बार पूछे जाने वाले नाम और संबंध",
      "caption_en": "High-frequency names and relationships tested in exams",
      "headers_hi": [
        "व्यक्ति का नाम",
        "डॉ. कलाम से संबंध",
        "जीवन पर प्रमुख प्रभाव"
      ],
      "headers_en": [
        "Person",
        "Relation to Dr. Kalam",
        "Key Influence"
      ],
      "rows": [
        {
          "cells_hi": [
            "जैनुलाबदीन (पिता)",
            "नाव बनाने वाले ईमानदार व बुद्धिमान पिता",
            "ईमानदारी, आत्म-अनुशासन और सादगी के संस्कार दिए।"
          ],
          "cells_en": [
            "Jainulabdeen (Father)",
            "Boat-maker, wise and generous",
            "Instilled honesty, self-discipline, and simplicity."
          ]
        },
        {
          "cells_hi": [
            "आशियम्मा (माता)",
            "अत्यंत दयालु व अतिथि-सेवी माता",
            "करुणा, दया और निस्वार्थ सेवा-भाव सिखाया।"
          ],
          "cells_en": [
            "Ashiamma (Mother)",
            "Kind and hospitable mother",
            "Taught compassion and selfless generosity."
          ]
        },
        {
          "cells_hi": [
            "रामानंद शास्त्री, अरविंदन, शिवप्रकाशन",
            "बचपन के तीन घनिष्ठ मित्र (हिंदू ब्राह्मण परिवार से)",
            "धर्म से ऊपर उठकर अटूट बाल-मित्रता और एकता।"
          ],
          "cells_en": [
            "Ramanadha, Aravindan, Sivaprakasan",
            "Three closest childhood friends",
            "Unbreakable childhood friendship beyond religion."
          ]
        },
        {
          "cells_hi": [
            "समसुद्दीन (चचेरे भाई)",
            "रामेश्वरम् में अखबार वितरक",
            "युद्धकाल में अखबार (दिनमणि) बाँटकर पहली कमाई का अवसर दिया।"
          ],
          "cells_en": [
            "Samsuddin (Cousin)",
            "Newspaper distributor in Rameswaram",
            "Helped Kalam earn his first wages distributing Dinamani."
          ]
        },
        {
          "cells_hi": [
            "पक्षी लक्ष्मण शास्त्री",
            "रामेश्वरम् मंदिर के मुख्य पुजारी",
            "जाति-धर्म का भेदभाव करने वाले नए शिक्षक को फटकार कर सुधारा।"
          ],
          "cells_en": [
            "Pakshi Lakshmana Sastry",
            "Head priest of Rameswaram temple",
            "Rebuked and reformed the biased new schoolteacher."
          ]
        },
        {
          "cells_hi": [
            "शिवसुब्रह्मण्यम अय्यर",
            "विज्ञान के उदार व प्रेरक शिक्षक",
            "अपने घर भोजन कराकर सामाजिक बाधाएँ तोड़ने और आगे बढ़ने की प्रेरणा दी।"
          ],
          "cells_en": [
            "Sivasubramania Iyer",
            "Progressive science teacher",
            "Hosted Kalam for meals and inspired him to break social barriers."
          ]
        }
      ]
    },
    "concept_md_hi": "### संस्मरण का सार (\"अग्नि की उड़ान\" से संकलित)\n- **जन्म व परिवेश:** भारत के पूर्व राष्ट्रपति एवं वैज्ञानिक **डॉ. ए.पी.जे. अब्दुल कलाम** का बचपन तमिलनाडु के **रामेश्वरम्** द्वीप कस्बे में बीता। उनके पिता **जैनुलाबदीन** और माता **आशियम्मा** ने उन्हें ईमानदारी, आत्मसंयम और दयालुता की विरासत दी।\n- **पहली कमाई (द्वितीय विश्व युद्ध, 1939):** युद्ध के समय इमली के बीजों की माँग बढ़ी, तो कलाम बीज इकट्ठा कर बेचते (एक आना प्रतिदिन)। जब रामेश्वरम् स्टेशन पर ट्रेन रुकना बंद हुई, तो चचेरे भाई **समसुद्दीन** ने चलती ट्रेन से फेंके गए अखबार के बंडल पकड़ने के लिए कलाम को साथ रखा — यही कलाम की **पहली स्वाभिमान भरी कमाई** थी। वे तमिल अखबार **दिनमणि** में युद्ध के समाचार पढ़ते थे।\n- **दो अविस्मरणीय घटनाएँ (सांप्रदायिक एकता):**\n  1. **नए शिक्षक का भेदभाव:** पाँचवीं कक्षा में एक नए शिक्षक ने मुस्लिम टोपी पहने कलाम को उनके मित्र **रामानंद शास्त्री** (जनेऊधारी पुजारी के बेटे) के साथ पहली बेंच पर बैठा देखकर पीछे भेज दिया। दोनों बच्चों की आँखों में आँसू आ गए। यह जानकर **पक्षी लक्ष्मण शास्त्री** ने शिक्षक को बुलाकर स्पष्ट कहा कि बच्चों के मन में सामाजिक असमानता व सांप्रदायिकता का ज़हर न घोलें। शिक्षक को अपनी भूल का एहसास हुआ।\n  2. **विज्ञान शिक्षक का साहस:** विज्ञान शिक्षक **शिवसुब्रह्मण्यम अय्यर** ने कलाम को अपने घर खाने पर बुलाया। पहली बार उनकी रूढ़िवादी पत्नी ने रसोई में परोसने से मना किया, तो अय्यर जी ने स्वयं कलाम को खाना परोसा और साथ बैठकर खाया। अगली बार उनकी पत्नी का हृदय भी बदल गया और उन्होंने स्वयं अपने हाथों से कलाम को भोजन परोसा।",
    "concept_md_en": "### Memoir Summary (Adapted from *Wings of Fire*)\n- **Roots:** Born in **Rameswaram (Tamil Nadu)** to **Jainulabdeen** and **Ashiamma**, Kalam inherited honesty, self-discipline, and kindness.\n- **First Earnings:** During World War II (1939), young Kalam collected tamarind seeds and later helped cousin **Samsuddin** catch bundles of the Tamil newspaper *Dinamani* thrown from moving trains.\n- **Two Landmark Lessons in Unity:**\n  1. When a new teacher separated Kalam from his friend **Ramanadha Sastry**, temple priest **Pakshi Lakshmana Sastry** firmly corrected the teacher against spreading communal poison.\n  2. Science teacher **Sivasubramania Iyer** invited Kalam for dinner; though his conservative wife initially hesitated, Iyer served Kalam himself—transforming her outlook by the next visit.",
    "exam_tip_hi": "अहिन्दी परीक्षा में डॉ. कलाम के **जन्मस्थान (रामेश्वरम्)**, **तीन मित्रों के नाम (रामानंद शास्त्री, अरविंदन, शिवप्रकाशन)**, **अखबार का नाम (दिनमणि)** और **विज्ञान शिक्षक (शिवसुब्रह्मण्यम अय्यर)** को ज़रूर याद रखें।",
    "exam_tip_en": "Keep exact names ready: **Rameswaram**, three friends (**Ramanadha Sastry, Aravindan, Sivaprakasan**), newspaper (**Dinamani**), and teacher (**Sivasubramania Iyer**).",
    "glossary_terms": [
      {
        "term_hi": "संस्मरण",
        "term_en": "Memoir / Reminiscence",
        "pronunciation_hi": "सं-स्-म-रण",
        "definition_hi": "लेखक द्वारा अपने जीवन की सच्ची और प्रेरणादायक स्मृतियों का साहित्यिक लेखन।",
        "definition_en": "A literary recounting of true, meaningful memories from the author’s life."
      },
      {
        "term_hi": "रूढ़िवादी",
        "term_en": "Orthodox / Conservative",
        "pronunciation_hi": "रू-ढ़ि-वा-दी",
        "definition_hi": "पुरानी परंपराओं और सामाजिक भेदभाव से जकड़ा हुआ विचार।",
        "definition_en": "Rigidly attached to old customs and social divisions."
      }
    ],
    "quick_check": {
      "q_hi": "बचपन में डॉ. कलाम ने किस चचेरे भाई की मदद से अखबार बाँटकर अपनी पहली कमाई की?",
      "q_en": "With which cousin’s help did young Dr. Kalam earn his first wages delivering newspapers?",
      "answer_hi": "अपने चचेरे भाई **समसुद्दीन** के साथ अखबार (*दिनमणि*) के बंडल बाँटकर।",
      "answer_en": "By helping his cousin **Samsuddin** distribute bundles of *Dinamani*."
    }
  },
  {
    "id": "nhl9-4-sec3",
    "order": 3,
    "heading_hi": "3. वर्षा बहार (मुकुटधर पांडेय): प्रकृति का मनोहारी चित्रण एवं भावार्थ",
    "heading_en": "3. Varsha Bahar (Mukutdhar Pandey): Monsoon Beauty & Complete Meaning",
    "analogy_hi": "बिहार में जेठ-आषाढ़ की तपती धूप के बाद जब सावन की पहली फुहार गिरती है, खेतों में धान की रोपनी शुरू होती है, मेंढक टर्राते हैं और आम के बगीचों में ठंडी हवा चलती है — ठीक उसी ग्रामीण उल्लास को कवि **मुकुटधर पांडेय** ने **\"वर्षा बहार\"** कविता में पिरोया है।",
    "analogy_en": "After Bihar’s scorching summer heat, the first monsoon showers spark paddy transplanting, cool breezes, and frogs croaking joyfully — Mukutdhar Pandey captures that exact seasonal delight in \"Varsha Bahar\".",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "वर्षा बहार कविता — मानसून के आगमन पर प्रकृति के छह जीवंत दृश्य",
      "title_en": "Varsha Bahar Poem — Six Vivid Scenes of Monsoon Joy",
      "caption_hi": "मुकुटधर पांडेय द्वारा वर्णित आकाश, वन, उपवन और जीव-जंतुओं का उल्लास",
      "caption_en": "Sky, gardens, rivers, and creatures rejoicing in Mukutdhar Pandey’s verse",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 222,
          "rx": 14,
          "fill": "#F0FDF4",
          "stroke": "#86EFAC",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 195,
          "y": 26,
          "width": 250,
          "height": 36,
          "rx": 10,
          "fill": "#047857",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 49,
          "text_hi": "वर्षा बहार (मुकुटधर पांडेय)",
          "text_en": "Varsha Bahar (Mukutdhar Pandey)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 80,
          "width": 180,
          "height": 64,
          "rx": 8,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 120,
          "y": 106,
          "text_hi": "1. आकाश का सौंदर्य",
          "text_en": "1. Sky & Clouds",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 120,
          "y": 128,
          "text_hi": "घने बादल, बिजली व ठंडी हवा",
          "text_en": "Dark clouds, lightning, cool wind",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 230,
          "y": 80,
          "width": 180,
          "height": 64,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 106,
          "text_hi": "2. धरती व उपवन",
          "text_en": "2. Earth & Gardens",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 128,
          "text_hi": "हरियाली, गुलाब व मालिन का गीत",
          "text_en": "Greenery, roses & gardener’s song",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 430,
          "y": 80,
          "width": 180,
          "height": 64,
          "rx": 8,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 520,
          "y": 106,
          "text_hi": "3. पक्षी व जलचर",
          "text_en": "3. Birds & Creatures",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 520,
          "y": 128,
          "text_hi": "मोर का नाच, मेंढक व पपीहे की तान",
          "text_en": "Dancing peacocks, frogs & cuckoos",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 110,
          "y": 162,
          "width": 420,
          "height": 56,
          "rx": 10,
          "fill": "#1E3A8A",
          "stroke": "#0F172A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 186,
          "text_hi": "कविता का केंद्रीय संदेश: वर्षा ऋतु संपूर्ण जगत में नवजीवन व आनंद भरती है",
          "text_en": "Core Message: Monsoon breathes new life and joy into the whole world",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 206,
          "text_hi": "नदी-तालाब भरते हैं, खेत लहलहाते हैं और हर प्राणी का मन प्रफुल्लित हो उठता है",
          "text_en": "Rivers swell, fields turn lush green, and every living heart rejoices",
          "fill": "#DBEAFE",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय — मुकुटधर पांडेय\n- **जन्म:** 30 सितंबर 1895 (बालपुर, छत्तीसगढ़); हिंदी साहित्य में **छायावाद के प्रारंभिक प्रवर्तकों** में अग्रणी और पद्मश्री से सम्मानित कवि।\n\n### कविता \"वर्षा बहार\" का मुख्य भावार्थ\n1. **मनमोहक दृश्य:** वर्षा ऋतु की सुंदर बहार सबके मन को लुभा रही है। आकाश में काले-घने बादल छाए हुए हैं, बीच-बीच में बिजली चमक रही है और चारों ओर शीतल व सुगंधित हवा बह रही है।\n2. **पेड़-पौधों और बागों में उल्लास:** डालियाँ हवा के झोंकों से झूम रही हैं। बाग में खिले गुलाब के फूलों की सुगंध से मालिनें प्रसन्न होकर मधुर गीत गा रही हैं।\n3. **जीव-जंतुओं का संगीत:** तालाबों में **मेंढक** टर्र-टर्र का मधुर स्वर छेड़ रहे हैं, वन में **मोर** पंख फैलाकर नाच रहे हैं, **पपीहे** पीहू-पीहू पुकार रहे हैं और जल-पक्षी आनंदित हैं।\n4. **समग्र संदेश:** वर्षा ऋतु ग्रीष्म के ताप को हरकर धरती को हरी-भरी बना देती है और किसानों सहित समस्त प्राणियों के मन में आशा व आनंद का संचार करती है।",
    "concept_md_en": "### Poet — Mukutdhar Pandey\n- Born 1895; pioneer of Hindi Chhayavad poetry and Padma Shri awardee.\n\n### Essence of \"Varsha Bahar\"\n- Monsoon enchants every heart: dark clouds gather, lightning flashes, and cool fragrant breezes sway green branches.\n- Roses bloom in gardens, frogs sing in brimming ponds, peacocks dance in delight, and *papiha* birds call out across refreshed skies — bringing relief and hope to all living beings.",
    "exam_tip_hi": "**\"वर्षा बहार\"** कविता के कवि का नाम (**मुकुटधर पांडेय**) और कविता में उल्लिखित पक्षियों/प्राणियों (**मोर, मेंढक, पपीहा, हंस**) को याद रखें।",
    "exam_tip_en": "Remember poet **Mukutdhar Pandey** and the creatures depicted rejoicing in the rain (**peacocks, frogs, papiha, swans**).",
    "glossary_terms": [
      {
        "term_hi": "बहार",
        "term_en": "Splendour / Springtime Joy",
        "pronunciation_hi": "ब-हार",
        "definition_hi": "मनोहारी शोभा, रौनक और उल्लास से भरा मौसम।",
        "definition_en": "Vibrant beauty, freshness, and seasonal delight."
      },
      {
        "term_hi": "पपीहा",
        "term_en": "Pied Cuckoo (Rainbird)",
        "pronunciation_hi": "प-पी-हा",
        "definition_hi": "वर्षा ऋतु में मधुर स्वर बोलने वाला प्रसिद्ध पक्षी (चातक)।",
        "definition_en": "A songbird famous in Indian poetry for calling joyfully in the monsoon."
      }
    ],
    "quick_check": {
      "q_hi": "\"वर्षा बहार\" कविता में वर्षा होने पर कौन-से जीव-जंतु अपनी प्रसन्नता व्यक्त करते हैं?",
      "q_en": "Which creatures express their joy when rain falls in \"Varsha Bahar\"?",
      "answer_hi": "**मेंढक** टर्राकर, **मोर** नाचकर तथा **पपीहा** और जल-पक्षी मधुर गीत गाकर प्रसन्नता व्यक्त करते हैं।",
      "answer_en": "**Frogs** croak, **peacocks** dance, and **papiha** and waterbirds sing joyfully."
    }
  },
  {
    "id": "nhl9-4-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 7, 8 और 9 का तुलनात्मक सार एवं भाषा-व्याकरण अभ्यास",
    "heading_en": "4. Comparative Overview & Language Practice (Lessons 7, 8 & 9)",
    "analogy_hi": "अध्याय 4 एक ही थाली में तीन अलग-अलग स्वादों जैसा है — **साइकिल की सवारी** की हँसी, **डॉ. कलाम के बचपन** की प्रेरणा, और **वर्षा बहार** की शीतल ताज़गी।",
    "analogy_en": "Chapter 4 offers three distinct literary flavours: Sudarshan’s laughter, Dr. Kalam’s inspiration, and Mukutdhar Pandey’s monsoon freshness.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 7, 8 और 9 — विधा, लेखक व मुख्य परीक्षा तथ्य तुलना",
      "title_en": "Lessons 7, 8 & 9 — Genre, Author & Exam Highlights",
      "caption_hi": "एक ही तालिका में तीनों पाठों का संपूर्ण पुनरावलोकन",
      "caption_en": "Unified revision matrix for all three lessons",
      "headers_hi": [
        "पाठ संख्या व शीर्षक",
        "विधा एवं लेखक/कवि",
        "प्रमुख परीक्षा बिंदु"
      ],
      "headers_en": [
        "Lesson Title",
        "Genre & Author",
        "Key Exam Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 7: साइकिल की सवारी",
            "हास्य-व्यंग्य कथा — सुदर्शन",
            "हारमोनियम व साइकिल, जंभक मलहम, तिवारी जी, उस्ताद (20 रु.), ताँगा टक्कर।"
          ],
          "cells_en": [
            "L7: Cycle Ki Sawari",
            "Humorous Story — Sudarshan",
            "Harmonium & bicycle, Jambhak ointment, Tiwariji, Ustad (Rs. 20), tonga crash."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8: बचपन के दिन",
            "संस्मरण — डॉ. ए.पी.जे. अब्दुल कलाम",
            "रामेश्वरम्, जैनुलाबदीन, आशियम्मा, 3 मित्र, समसुद्दीन (दिनमणि), लक्ष्मण शास्त्री, अय्यर जी।"
          ],
          "cells_en": [
            "L8: Bachpan Ke Din",
            "Memoir — Dr. A.P.J. Abdul Kalam",
            "Rameswaram, parents, 3 friends, Samsuddin (Dinamani), Lakshmana Sastry, Iyer."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9: वर्षा बहार",
            "कविता — मुकुटधर पांडेय",
            "बादल, बिजली, शीतल हवा, गुलाब, मालिन, मेंढक, मोर, पपीहा व हरियाली।"
          ],
          "cells_en": [
            "L9: Varsha Bahar",
            "Poem — Mukutdhar Pandey",
            "Clouds, lightning, cool breeze, roses, frogs, peacocks, papiha, greenery."
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण एवं शब्द-निर्माण (पाठ 7–9 से)\n- **पर्यायवाची:** **वर्षा** = बारिश, बरसात, वृष्टि, मेह; **बादल** = मेघ, घन, जलद, नीरद; **बिजली** = दामिनी, चपला, विद्युत, तड़ित्; **मोर** = मयूर, केकी, शिखी।\n- **मुहावरे (साइकिल की सवारी से):**\n  - **धुन सवार होना** = किसी काम को करने की प्रबल इच्छा जागना।\n  - **चक्कर खाना** = घबरा जाना या सिर घूम जाना।\n- **विशेषण-विशेष्य उदाहरण:** शीतल हवा (शीतल = विशेषण, हवा = विशेष्य), सच्चे मित्र, पुरानी साइकिल।",
    "concept_md_en": "### Vocabulary & Grammar (Lessons 7–9)\n- **Synonyms:** *Varsha* = Barish, Vrishti; *Badal* = Megh, Ghan, Jalad; *Bijli* = Damini, Vidyut; *Mor* = Mayur.\n- **Idioms:** *Dhun sawar hona* (to become obsessed with doing something).",
    "exam_tip_hi": "**\"बादल\"** के पर्यायवाची (**मेघ, जलद, नीरद**) और **\"कमल\"** के पर्यायवाची (**जलज, नीरज**) में अंतर याद रखें: अंत में **\"द\"** (देने वाला) = बादल, **\"ज\"** (जन्म लेने वाला) = कमल!",
    "exam_tip_en": "Smart Hindi trick: suffix **-da** (giver) = cloud (*Jalad, Neerad*); suffix **-ja** (born in) = lotus (*Jalaj, Neeraj*)!",
    "glossary_terms": [
      {
        "term_hi": "वृष्टि",
        "term_en": "Rainfall",
        "pronunciation_hi": "वृष्-टि",
        "definition_hi": "वर्षा या बारिश (तत्सम शब्द)।",
        "definition_en": "Rain or precipitation (Sanskrit-derived Hindi term)."
      },
      {
        "term_hi": "आत्मनिर्भरता",
        "term_en": "Self-Dependence",
        "pronunciation_hi": "आत्-म-निर्-भ-र-ता",
        "definition_hi": "अपने परिश्रम से स्वयं धन व योग्यता अर्जित करना (जैसे बालक कलाम की पहली कमाई)।",
        "definition_en": "Earning and succeeding through one’s own effort (like young Kalam)."
      }
    ],
    "quick_check": {
      "q_hi": "\"बादल\" और \"बिजली\" के दो-दो पर्यायवाची शब्द बताइए।",
      "q_en": "Give two synonyms each for \"Badal\" (cloud) and \"Bijli\" (lightning).",
      "answer_hi": "बादल: **मेघ, जलद** | बिजली: **दामिनी, विद्युत**।",
      "answer_en": "Badal: **Megh, Jalad** | Bijli: **Damini, Vidyut**."
    }
  },
  {
    "id": "nhl9-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "नीचे पाठ 7 (साइकिल की सवारी), पाठ 8 (बचपन के दिन) और पाठ 9 (वर्षा बहार) के सभी महत्वपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नों के आदर्श समाधान दिए गए हैं।",
    "analogy_en": "Complete textbook solutions for Lessons 7, 8, and 9 are compiled below in crisp exam format.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 7, 8 व 9 के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Complete Exercise Solutions (Lessons 7, 8 & 9)",
      "caption_hi": "बोर्ड परीक्षा शैली में सटीक एवं संक्षिप्त समाधान",
      "caption_en": "Concise exam-ready textbook answers",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 7 · प्र. 1",
            "लेखक ने साइकिल सीखने के लिए कौन-कौन-सी तैयारियाँ कीं?",
            "उन्होंने पत्नी से पुराने फटे कपड़े सिलवाए, जंभक मलहम के दो डिब्बे खरीदे और तिवारी जी की मदद से 20 रुपये में उस्ताद तय किया।"
          ],
          "cells_en": [
            "L7 · Q1",
            "How did the narrator prepare to learn cycling?",
            "He had old clothes mended, bought two tins of Jambhak ointment, and hired an Ustad for Rs. 20 via Tiwariji."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र. 2",
            "लेखक को कौन-से दो काम नहीं आते थे?",
            "लेखक को हारमोनियम बजाना और साइकिल चलाना — ये दो काम नहीं आते थे।"
          ],
          "cells_en": [
            "L7 · Q2",
            "Which two skills did the narrator lack?",
            "He could neither play the harmonium nor ride a bicycle."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र. 3",
            "साइकिल की सवारी का अंत कैसे हुआ?",
            "अकेले साइकिल चलाते समय लेखक तिवारी जी की पत्नी के ताँगे से टकराकर घायल हो गए और सारा दोष तिवारी जी पर मढ़ दिया।"
          ],
          "cells_en": [
            "L7 · Q3",
            "How did the bicycle ride end?",
            "Riding alone, he collided with Tiwariji’s family tonga, got bruised, and hilariously blamed Tiwariji."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र. 1",
            "डॉ. कलाम के बचपन के तीन पक्के मित्र कौन थे?",
            "रामानंद शास्त्री, अरविंदन और शिवप्रकाशन — ये तीनों उनके घनिष्ठ मित्र थे।"
          ],
          "cells_en": [
            "L8 · Q1",
            "Who were Dr. Kalam’s three close childhood friends?",
            "Ramanadha Sastry, Aravindan, and Sivaprakasan."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र. 2",
            "लक्ष्मण शास्त्री ने नए शिक्षक को क्या समझाइश दी?",
            "उन्होंने शिक्षक से कहा कि वे मासूम बच्चों के मन में सामाजिक असमानता और सांप्रदायिकता का ज़हर न घोलें।"
          ],
          "cells_en": [
            "L8 · Q2",
            "What did Lakshmana Sastry tell the new teacher?",
            "He warned him not to sow the poison of social inequality and communal intolerance in children’s minds."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र. 3",
            "कलाम ने अपनी पहली कमाई कैसे की?",
            "द्वितीय विश्व युद्ध के समय चचेरे भाई समसुद्दीन के साथ चलती ट्रेन से फेंके गए अखबार के बंडल बाँटकर पहली कमाई की।"
          ],
          "cells_en": [
            "L8 · Q3",
            "How did Kalam earn his first wages?",
            "By helping his cousin Samsuddin catch and distribute newspaper bundles during WWII."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र. 1",
            "वर्षा बहार कविता के कवि कौन हैं और इसमें किस ऋतु का वर्णन है?",
            "कवि मुकुटधर पांडेय हैं और इसमें वर्षा ऋतु के मनमोहक सौंदर्य का वर्णन है।"
          ],
          "cells_en": [
            "L9 · Q1",
            "Who wrote Varsha Bahar and which season is depicted?",
            "Mukutdhar Pandey wrote it to celebrate the monsoon season."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र. 2",
            "वर्षा ऋतु में प्रकृति में कौन-कौन से परिवर्तन दिखाई देते हैं?",
            "आकाश में बादल व बिजली चमकती है, ठंडी हवा चलती है, चारों ओर हरियाली छा जाती है और मोर, मेंढक व पपीहा आनंद से झूम उठते हैं।"
          ],
          "cells_en": [
            "L9 · Q2",
            "What changes appear in nature during monsoon?",
            "Clouds and lightning fill the sky, cool breezes blow, greenery blooms, and peacocks, frogs, and papihas rejoice."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — वर्षा बहार)\n**काव्यांश:** *\"वर्षा बहार सबके मन को लुभा रही है, नभ में छटा अनूठी घनघोर छा रही है। बिजली चमक रही है, बादल गरज रहे हैं, पानी बरस रहा है, झरने भी यह बहे हैं।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 9 **\"वर्षा बहार\"** से ली गई हैं। इसके कवि **मुकुटधर पांडेय** हैं।\n- **प्रसंग:** इसमें कवि ने वर्षा ऋतु के आगमन पर आकाश और धरती की मनोहारी छटा का सजीव चित्रण किया है।\n- **व्याख्या:** कवि कहते हैं कि वर्षा ऋतु की सुंदर बहार सभी प्राणियों के मन को आकर्षित कर रही है। आकाश में काले-घने बादलों की अद्भुत शोभा छाई हुई है। बादलों के बीच बिजली कौंध रही है, मेघ गंभीर गर्जना कर रहे हैं, मूसलाधार बारिश हो रही है और पहाड़ों व मैदानों में जल-झरने बह निकले हैं।\n- **विशेष:** सरल, लयबद्ध और चित्रात्मक खड़ी बोली हिंदी; प्रकृति-प्रेम की सुंदर अभिव्यक्ति।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Varsha Bahar)\n**Lines:** *\"Varsha bahar sabke man ko lubha rahi hai, nabh mein chhata anoothi ghanghor chha rahi hai...\"*\n- **Reference:** From Lesson 9 *\"Varsha Bahar\"* (*Kislay Part-2*) by Mukutdhar Pandey.\n- **Explanation:** Monsoon’s arrival captivates every heart as dense clouds drape the sky, lightning flashes, thunder rolls, rain pours generously, and fresh streams spring to life.",
    "exam_tip_hi": "डॉ. कलाम के संस्मरण से **लक्ष्मण शास्त्री** और **शिवसुब्रह्मण्यम अय्यर** — इन दोनों प्रसंगों का अंतर स्पष्ट याद रखें; दोनों अलग-अलग 2M व 5M प्रश्नों में पूछे जाते हैं।",
    "exam_tip_en": "Keep the **Lakshmana Sastry** (classroom seating) and **Sivasubramania Iyer** (dinner invitation) episodes distinct for 2M and 5M answers.",
    "glossary_terms": [
      {
        "term_hi": "घनघोर",
        "term_en": "Dense / Intense",
        "pronunciation_hi": "घ-न-घोर",
        "definition_hi": "बहुत घने और गहरे (जैसे वर्षा के काले बादल)।",
        "definition_en": "Thick, dense, and dramatic (as in heavy monsoon clouds)."
      },
      {
        "term_hi": "छटा",
        "term_en": "Splendour / Beauty",
        "pronunciation_hi": "छ-टा",
        "definition_hi": "अद्भुत प्राकृतिक सौंदर्य या शोभा।",
        "definition_en": "Captivating natural radiance or visual splendour."
      }
    ],
    "quick_check": {
      "q_hi": "विज्ञान शिक्षक शिवसुब्रह्मण्यम अय्यर की पत्नी के व्यवहार में दूसरी बार क्या परिवर्तन आया?",
      "q_en": "What change occurred in science teacher Sivasubramania Iyer’s wife during Kalam’s second visit?",
      "answer_hi": "दूसरी बार उन्होंने रूढ़िवादिता त्यागकर स्वयं अपनी रसोई में बैठाकर **अपने हाथों से बालक कलाम को भोजन परोसा**।",
      "answer_en": "She overcame her orthodoxy and warmly **served Kalam food with her own hands** inside her kitchen."
    }
  },
  {
    "id": "nhl9-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "पाठ 7, 8 और 9 से पूछे जाने वाले सर्वाधिक महत्वपूर्ण वस्तुनिष्ठ और विषयनिष्ठ परीक्षा प्रश्नों का संग्रह नीचे दिया गया है।",
    "analogy_en": "Below is the high-yield exam question bank for Lessons 7, 8, and 9.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 4 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 4 Exam Bank",
      "caption_hi": "OMR एवं लिखित परीक्षा हेतु चयनित महत्वपूर्ण प्रश्न",
      "caption_en": "Selected high-yield OMR and subjective questions",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"साइकिल की सवारी\" पाठ के लेखक कौन हैं?",
            "सुदर्शन।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who is the author of Cycle Ki Sawari?",
            "Sudarshan."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "उस्ताद ने लेखक को साइकिल सिखाने की कितनी फीस तय की थी?",
            "20 रुपये।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What fee did the Ustad fix for teaching cycling?",
            "Rs. 20."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "डॉ. ए.पी.जे. अब्दुल कलाम का बचपन किस स्थान पर बीता?",
            "रामेश्वरम् (तमिलनाडु)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Where did Dr. A.P.J. Abdul Kalam spend his childhood?",
            "Rameswaram (Tamil Nadu)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"वर्षा बहार\" कविता के रचनाकार कौन हैं?",
            "मुकुटधर पांडेय।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who composed the poem Varsha Bahar?",
            "Mukutdhar Pandey."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "कलाम को अपने माता-पिता से विरासत में कौन-से गुण मिले?",
            "पिता जैनुलाबदीन से ईमानदारी व आत्म-अनुशासन तथा माता आशियम्मा से दयालुता व निस्वार्थ सेवा का गुण मिला।"
          ],
          "cells_en": [
            "Short (2M)",
            "What qualities did Kalam inherit from his parents?",
            "Honesty and self-discipline from father Jainulabdeen; kindness and compassion from mother Ashiamma."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "बचपन के दिन पाठ के आधार पर कलाम के जीवन में सांप्रदायिक सद्भाव की घटनाओं का वर्णन करें।",
            "रामानंद शास्त्री से मित्रता, पक्षी लक्ष्मण शास्त्री द्वारा शिक्षक को सुधारना और शिवसुब्रह्मण्यम अय्यर के घर भोजन प्रसंग।"
          ],
          "cells_en": [
            "Long (5M)",
            "Describe the communal harmony episodes in Bachpan Ke Din.",
            "Friendship with Ramanadha Sastry, Lakshmana Sastry’s rebuke, and Sivasubramania Iyer’s dinner."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *साइकिल सीखने से पहले लेखक ने फटे कपड़े और जंभक मलहम की व्यवस्था क्यों की?*\n   - **मॉडल उत्तर:** लेखक को आशंका थी कि साइकिल सीखते समय वे कई बार गिरेंगे जिससे उनके कपड़े फट सकते हैं और शरीर में चोटें लग सकती हैं। इसलिए दूरदर्शिता दिखाते हुए उन्होंने पहले से फटे कपड़े सिलवा लिए और जंभक मलहम के दो डिब्बे खरीद रखे थे।\n2. **प्रश्न (2 अंक):** *डॉ. कलाम के विज्ञान शिक्षक शिवसुब्रह्मण्यम अय्यर ने उन्हें क्या संदेश दिया?*\n   - **मॉडल उत्तर:** अय्यर जी ने कलाम से कहा कि यदि हम सामाजिक व्यवस्था की पुरानी दीवारें बदलना चाहते हैं तो प्रारंभिक विरोध से घबराना नहीं चाहिए, बल्कि धैर्य और दृढ़ता से आगे बढ़कर बड़े शहरों के शिक्षित लोगों के बराबर योग्यता हासिल करनी चाहिए।",
    "concept_md_en": "### Crisp 2M Model Answers\n1. **Q (2M):** *Why did the narrator prepare torn clothes and Jambhak ointment?*\n   - **Model Answer:** Expecting frequent falls while learning to cycle, he mended old clothes to protect new ones and bought ointment in advance for bruises.\n2. **Q (2M):** *What message did Sivasubramania Iyer give Kalam?*\n   - **Model Answer:** He urged Kalam not to get upset by resistance when changing old social barriers, and to develop his abilities to stand equal with the best in big cities.",
    "exam_tip_hi": "अखबार का नाम (**दिनमणि**) और चचेरे भाई का नाम (**समसुद्दीन**) एक साथ याद रखें — यह कक्षा 9 के कठिन OMR प्रश्नों में आता है।",
    "exam_tip_en": "Pair newspaper (**Dinamani**) with cousin (**Samsuddin**) to nail tricky OMR questions.",
    "glossary_terms": [
      {
        "term_hi": "दूरदर्शिता",
        "term_en": "Foresight",
        "pronunciation_hi": "दूर-दर्-शि-ता",
        "definition_hi": "आगे घटने वाली परिस्थिति का पहले से अनुमान लगा लेना।",
        "definition_en": "Anticipating future situations in advance."
      },
      {
        "term_hi": "प्रफुल्लित",
        "term_en": "Overjoyed / Blooming",
        "pronunciation_hi": "प्र-फुल्-लित",
        "definition_hi": "अत्यंत प्रसन्न और उमंग से भरा हुआ।",
        "definition_en": "Radiantly happy and refreshed."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. कलाम बचपन में युद्ध के समाचार किस तमिल अखबार में पढ़ते थे?",
      "q_en": "Which Tamil newspaper did young Dr. Kalam read for war news?",
      "answer_hi": "**दिनमणि (Dinamani)** नामक तमिल अखबार में।",
      "answer_en": "The Tamil newspaper **Dinamani**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 7: साइकिल की सवारी",
      "fact_hi": "लेखक: सुदर्शन | दो काम नहीं आते थे: साइकिल व हारमोनियम | मलहम: जंभक | फीस: 20 रुपये | टक्कर: ताँगे से।",
      "fact_en": "Author: Sudarshan | Missing: cycling & harmonium | Ointment: Jambhak | Fee: Rs. 20 | Crash: Tonga."
    },
    {
      "tag": "पाठ 8: बचपन के दिन",
      "fact_hi": "लेखक: डॉ. ए.पी.जे. अब्दुल कलाम (रामेश्वरम्) | माता-पिता: आशियम्मा व जैनुलाबदीन | अखबार: दिनमणि।",
      "fact_en": "Author: Dr. Kalam (Rameswaram) | Parents: Ashiamma & Jainulabdeen | Paper: Dinamani."
    },
    {
      "tag": "कलाम के मित्र व गुरु",
      "fact_hi": "मित्र: रामानंद शास्त्री, अरविंदन, शिवप्रकाशन | गुरु: पक्षी लक्ष्मण शास्त्री व शिवसुब्रह्मण्यम अय्यर।",
      "fact_en": "Friends: Ramanadha Sastry, Aravindan, Sivaprakasan | Mentors: Lakshmana Sastry & Sivasubramania Iyer."
    },
    {
      "tag": "पाठ 9: वर्षा बहार",
      "fact_hi": "कवि: मुकुटधर पांडेय | प्रकृति-चित्रण: बादल, बिजली, गुलाब, मेंढक, मोर, पपीहा व हरियाली।",
      "fact_en": "Poet: Mukutdhar Pandey | Monsoon imagery: clouds, lightning, roses, frogs, peacocks, papiha."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र उस्ताद की तय फीस 20 रुपये के बजाय 50 रुपये टिक कर देते हैं।",
      "mistake_en": "Students pick Rs. 50 instead of Rs. 20 as the Ustad’s fee.",
      "fix_hi": "याद रखें: उस्ताद ने कहा था वे दूसरों से 50 रुपये लेते हैं, पर तिवारी जी के कहने पर लेखक से **20 रुपये** तय किए।",
      "fix_en": "He claimed he charged others Rs. 50, but fixed **Rs. 20** for the narrator."
    },
    {
      "mistake_hi": "लक्ष्मण शास्त्री और शिवसुब्रह्मण्यम अय्यर की भूमिकाओं को आपस में मिला देना।",
      "mistake_en": "Mixing up the roles of Lakshmana Sastry and Sivasubramania Iyer.",
      "fix_hi": "**पक्षी लक्ष्मण शास्त्री** = मंदिर के पुजारी (रामानंद के पिता); **शिवसुब्रह्मण्यम अय्यर** = विज्ञान के शिक्षक।",
      "fix_en": "**Pakshi Lakshmana Sastry** = Temple priest; **Sivasubramania Iyer** = Science teacher."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "साइकिल की सवारी — हास्य-प्रसंग एवं लेखक की तैयारियाँ",
      "topic_en": "Cycle Ki Sawari — Comic Preparations & Climax",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बचपन के दिन — डॉ. कलाम की पहली कमाई एवं सांप्रदायिक सद्भाव",
      "topic_en": "Bachpan Ke Din — First Earnings & Communal Unity",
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
  'bseb-9-sil-nhi-ch4',
  2,
  'छात्र "साइकिल की सवारी" के हास्य-व्यंग्य का आनंद ले सकेंगे, डॉ. कलाम के "बचपन के दिन" से एकता व परिश्रम की सीख लेंगे और "वर्षा बहार" कविता का भावार्थ लिख सकेंगे।',
  'Students will appreciate Sudarshan’s humour, draw unity and perseverance lessons from Dr. Kalam’s memoir, and interpret Mukutdhar Pandey’s monsoon poem.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "साइकिल की सवारी (हास्य वाचन) एवं बचपन के दिन (संस्मरण चर्चा)",
    "phase_en": "Cycle Ki Sawari (Humorous Reading) & Bachpan Ke Din (Memoir Discussion)",
    "teacher_action_hi": "शिक्षक हाव-भाव के साथ \"साइकिल की सवारी\" के मज़ेदार संवाद पढ़ें। इसके बाद डॉ. कलाम के रामेश्वरम्, तीन मित्रों, पहली कमाई और दोनों शिक्षकों के प्रसंग ब्लैकबोर्ड पर सूचीबद्ध करें।",
    "teacher_action_en": "Read comic dialogues from Cycle Ki Sawari expressively, then map Dr. Kalam’s Rameswaram friends, first earnings, and teachers on the board.",
    "student_check_hi": "छात्रों से पूछें: लेखक को कौन-से दो काम नहीं आते थे, और कलाम के तीन बचपन के मित्र कौन थे?",
    "student_check_en": "Ask students: Which two skills did Sudarshan’s narrator lack, and who were Kalam’s three friends?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "वर्षा बहार का सस्वर गायन, पर्यायवाची खेल एवं प्रश्नोत्तर लेखन",
    "phase_en": "Varsha Bahar Choral Reading, Synonym Game & Written Practice",
    "teacher_action_hi": "\"वर्षा बहार\" कविता का सामूहिक वाचन कराएँ। ब्लैकबोर्ड पर वर्षा, बादल, बिजली व मोर के पर्यायवाची लिखकर तीनों पाठों के 2M व 5M उत्तर लिखने का अभ्यास कराएँ।",
    "teacher_action_en": "Lead choral recitation of Varsha Bahar, drill monsoon synonyms on the board, and guide 2M/5M writing across all three lessons.",
    "student_check_hi": "छात्रों से \"जलद\" बनाम \"जलज\" का अंतर और वर्षा ऋतु में आनंदित जीवों के नाम कॉपी में लिखवाकर जाँचें।",
    "student_check_en": "Check notebook entries on Jalad vs. Jalaj and the creatures rejoicing in Varsha Bahar."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 7, 8 व 9 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 7, 8 & 9",
    "points_hi": [
      "पाठ 7: साइकिल की सवारी (सुदर्शन) — हारमोनियम/साइकिल, जंभक मलहम, उस्ताद (20 रु.), ताँगा टक्कर",
      "पाठ 8: बचपन के दिन (डॉ. कलाम, रामेश्वरम्) — जैनुलाबदीन, आशियम्मा, समसुद्दीन (दिनमणि)",
      "मित्र: रामानंद शास्त्री, अरविंदन, शिवप्रकाशन | प्रेरणा: लक्ष्मण शास्त्री व शिवसुब्रह्मण्यम अय्यर",
      "पाठ 9: वर्षा बहार (मुकुटधर पांडेय) — बादल (मेघ/जलद), बिजली (दामिनी), मोर (मयूर), मेंढक, पपीहा"
    ],
    "points_en": [
      "L7: Cycle Ki Sawari (Sudarshan) — Harmonium/bicycle, Jambhak ointment, Ustad (Rs. 20), tonga crash",
      "L8: Bachpan Ke Din (Dr. Kalam, Rameswaram) — Parents, Samsuddin (Dinamani)",
      "Friends: Ramanadha, Aravindan, Sivaprakasan | Mentors: Lakshmana Sastry & Sivasubramania Iyer",
      "L9: Varsha Bahar (Mukutdhar Pandey) — Clouds, lightning, peacocks, frogs, papiha"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरे बचपन की सबसे मज़ेदार या प्रेरक याद — 5-मिनट मौखिक साझा",
    "title_en": "My Funniest or Most Inspiring Childhood Memory — 5-Min Sharing",
    "materials_hi": "केवल कक्षा संवाद (कोई सामग्री नहीं)",
    "materials_en": "Oral classroom sharing (no materials needed)",
    "steps_hi": "4–5 छात्रों को अपनी साइकिल सीखने की मज़ेदार घटना या अपने सबसे अच्छे मित्र की प्रेरक बात शुद्ध हिंदी में 1 मिनट सुनाने को कहें।",
    "steps_en": "Invite 4–5 students to share a 1-minute story in Hindi about learning to ride a bicycle or a cherished childhood friendship."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "वर्षा बहार की 8 पंक्तियाँ तथा वर्षा, बादल, बिजली व मोर के 3-3 पर्यायवाची लिखें।",
    "task_en": "Copy 8 lines of Varsha Bahar and write 3 synonyms each for rain, cloud, lightning, and peacock."
  },
  {
    "level": "BOARD",
    "task_hi": "साइकिल की सवारी की तैयारियों (2M) और डॉ. कलाम की पहली कमाई (2M) के सटीक उत्तर लिखें।",
    "task_en": "Write crisp 2M answers on cycling preparations and Dr. Kalam’s first earnings."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"बचपन के दिन पाठ हमें सच्ची मित्रता और सांप्रदायिक एकता की शिक्षा देता है\" — 150 शब्दों में विचार लिखें।",
    "task_en": "Write 150 words explaining how Bachpan Ke Din teaches true friendship and communal harmony."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"दिनमणि\" को किसी व्यक्ति या मित्र का नाम समझ बैठते हैं।",
    "misconception_en": "Students mistake \"Dinamani\" for a person’s name.",
    "correction_hi": "स्पष्ट करें कि **दिनमणि** एक प्रसिद्ध **तमिल समाचार-पत्र (अखबार)** है जिसे कलाम पढ़ते और बाँटते थे।",
    "correction_en": "Clarify that **Dinamani** is a renowned **Tamil newspaper** Kalam read and distributed."
  },
  {
    "misconception_hi": "छात्र \"साइकिल की सवारी\" के लेखक सुदर्शन की जगह प्रेमचंद लिख देते हैं।",
    "misconception_en": "Students attribute Cycle Ki Sawari to Premchand instead of Sudarshan.",
    "correction_hi": "याद दिलाएँ: **सुदर्शन** (मूल नाम बद्रीनाथ भट्ट) इस पाठ के लेखक हैं।",
    "correction_en": "Reinforce that **Sudarshan** (Badrinath Bhatt) authored Cycle Ki Sawari."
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
    '10000026-0004-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'साइकिल की सवारी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'साइकिल की सवारी के लेखक, दो अधूरे काम, मलहम और उस्ताद की फीस याद करें।',
    'Recall the author, missing skills, ointment, and Ustad’s fee in Cycle Ki Sawari.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 7: साइकिल की सवारी — लेखक, दो अधूरे काम, मलहम, फीस और दुर्घटना बताएँ।",
  "front_en": "L7: Cycle Ki Sawari — Author, 2 missing skills, ointment, fee, and ending.",
  "back_hi": "लेखक: सुदर्शन · 2 काम: साइकिल व हारमोनियम · मलहम: जंभक (2 डिब्बे) · उस्ताद फीस: 20 रु. (मित्र: तिवारी जी) · अंत: ताँगे से टक्कर।",
  "back_en": "Author: Sudarshan · Missing: cycling & harmonium · Ointment: Jambhak · Fee: Rs. 20 · Ending: Tonga collision.",
  "pronunciation_hi": "सु-दर्-शन · जं-भक म-ल-हम · ताँ-गा",
  "mnemonic_hi": "ट्रिक: 2 काम (साइकिल-हारमोनियम) -> 2 डिब्बे जंभक -> 20 रु. उस्ताद -> ताँगा टक्कर!",
  "mnemonic_en": "Tip: 2 skills -> 2 ointment tins -> Rs. 20 Ustad -> Tonga crash!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'बचपन के दिन व वर्षा बहार फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'डॉ. कलाम के माता-पिता, तीन मित्र, विज्ञान शिक्षक और वर्षा बहार के कवि दोहराएँ।',
    'Review Dr. Kalam’s family, friends, science teacher, and the poet of Varsha Bahar.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 8–9: कलाम का जन्मस्थान, 3 मित्र, विज्ञान शिक्षक + वर्षा बहार के कवि बताएँ।",
  "front_en": "L8–9: Kalam’s birthplace, 3 friends, science teacher + poet of Varsha Bahar.",
  "back_hi": "जन्मस्थान: रामेश्वरम् · 3 मित्र: रामानंद शास्त्री, अरविंदन, शिवप्रकाशन · विज्ञान गुरु: शिवसुब्रह्मण्यम अय्यर · वर्षा बहार कवि: मुकुटधर पांडेय।",
  "back_en": "Rameswaram · 3 friends: Ramanadha, Aravindan, Sivaprakasan · Science teacher: Sivasubramania Iyer · Varsha Bahar: Mukutdhar Pandey.",
  "pronunciation_hi": "रा-मे-श्-वरम् · शि-व-सु-ब्र-ह्म-ण्यम अ-य्यर · मु-कु-ट-धर पां-डेय",
  "mnemonic_hi": "ट्रिक: रामेश्वरम् के 3 मित्र (रा-अ-शि) + वर्षा बहार (मुकुटधर)!",
  "mnemonic_en": "Tip: Rameswaram trio (Ra-A-Si) + Monsoon beauty (Mukutdhar)!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही रचनाकार या संबंध से मिलाएँ:',
    'Match Column A with its exact author or relation in Column B:',
    NULL, NULL,
    'पाठ 7, 8 और 9 के प्रमुख नामों का मिलान करें।', 'Pair the key names across Lessons 7, 8, and 9.',
    'सुदर्शन = साइकिल की सवारी, समसुद्दीन = अखबार वितरण में कलाम के सहायक, शिवसुब्रह्मण्यम अय्यर = विज्ञान शिक्षक, मुकुटधर पांडेय = वर्षा बहार।', 'Each match accurately links Lessons 7–9.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 7, 8 व 9 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 7, 8 & 9",
  "pairs": [
    {
      "id": "n4-m1",
      "left_hi": "सुदर्शन",
      "left_en": "Sudarshan",
      "right_hi": "साइकिल की सवारी के लेखक",
      "right_en": "Author of Cycle Ki Sawari"
    },
    {
      "id": "n4-m2",
      "left_hi": "समसुद्दीन",
      "left_en": "Samsuddin",
      "right_hi": "कलाम को पहली कमाई दिलाने वाले चचेरे भाई",
      "right_en": "Cousin who helped Kalam earn his first wages"
    },
    {
      "id": "n4-m3",
      "left_hi": "शिवसुब्रह्मण्यम अय्यर",
      "left_en": "Sivasubramania Iyer",
      "right_hi": "डॉ. कलाम के उदार विज्ञान शिक्षक",
      "right_en": "Dr. Kalam’s progressive science teacher"
    },
    {
      "id": "n4-m4",
      "left_hi": "मुकुटधर पांडेय",
      "left_en": "Mukutdhar Pandey",
      "right_hi": "वर्षा बहार कविता के कवि",
      "right_en": "Poet of Varsha Bahar"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'डॉ. कलाम के बचपन से जुड़ा शुद्ध वाक्य सही क्रम में बनाएँ:',
    'Arrange the sentence on Dr. Kalam’s childhood in exact order:',
    NULL, NULL,
    '"डॉ. कलाम का" से शुरू करें और "में बीता" पर समाप्त करें।', 'Start with "डॉ. कलाम का" and finish with "में बीता".',
    'सही वाक्य: "डॉ. कलाम का बचपन तमिलनाडु के रामेश्वरम् में बीता"।', 'Exact sentence: "डॉ. कलाम का बचपन तमिलनाडु के रामेश्वरम् में बीता".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "डॉ. कलाम के बचपन के स्थान का शुद्ध वाक्य जोड़ें",
  "prompt_en": "Assemble the sentence on Dr. Kalam’s childhood home",
  "grammar_formula": "संबंध-पद (डॉ. कलाम का बचपन) + अधिकरण (तमिलनाडु के रामेश्वरम् में) + क्रिया",
  "tokens": [
    "डॉ.",
    "कलाम",
    "का",
    "बचपन",
    "तमिलनाडु",
    "के",
    "रामेश्वरम्",
    "में",
    "बीता"
  ],
  "distractors": [
    "दिल्ली",
    "लंदन"
  ],
  "correct_sentence": "डॉ. कलाम का बचपन तमिलनाडु के रामेश्वरम् में बीता",
  "pronunciation_hi": "डॉ. क-लाम का बच-पन त-मि-ल-ना-डु के रा-मे-श्-वरम् में बी-ता"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    '"वर्षा बहार" कविता की प्रथम पंक्ति को सही क्रम में सजाएँ:',
    'Arrange the opening line of "Varsha Bahar" in exact order:',
    NULL, NULL,
    '"वर्षा बहार" से शुरू करें और "रही है" पर समाप्त करें।', 'Begin with "वर्षा बहार" and finish with "रही है".',
    'सही पंक्ति: "वर्षा बहार सबके मन को लुभा रही है"।', 'Exact line: "वर्षा बहार सबके मन को लुभा रही है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वर्षा बहार की प्रारंभिक पंक्ति बनाएँ",
  "prompt_en": "Build the opening verse of Varsha Bahar",
  "grammar_formula": "कर्ता (वर्षा बहार) + कर्म (सबके मन को) + संयुक्त क्रिया (लुभा रही है)",
  "tokens": [
    "वर्षा",
    "बहार",
    "सबके",
    "मन",
    "को",
    "लुभा",
    "रही",
    "है"
  ],
  "distractors": [
    "दुखी",
    "जला"
  ],
  "correct_sentence": "वर्षा बहार सबके मन को लुभा रही है",
  "pronunciation_hi": "वर्-षा ब-हार सब-के मन को लु-भा र-ही है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "लक्ष्मण शास्त्री ने नए शिक्षक को क्यों बुलाया?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2/2 marks response for "Why did Lakshmana Sastry summon the new teacher?"',
    NULL, NULL,
    'वह विकल्प चुनें जिसमें कलाम को पीछे बैठाने की घटना और सांप्रदायिकता का ज़हर न घोलने की चेतावनी स्पष्ट हो।', 'Pick the answer describing the seating incident and warning against communal intolerance.',
    'नए शिक्षक ने धर्म के आधार पर कलाम को रामानंद शास्त्री से अलग पीछे बैठा दिया था; लक्ष्मण शास्त्री ने उन्हें बच्चों में सांप्रदायिकता का ज़हर न घोलने की समझाइश दी।', 'Detailing the discriminatory seating incident and Lakshmana Sastry’s firm admonition earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: लक्ष्मण शास्त्री का संदेश (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Lakshmana Sastry’s Message (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि शिक्षक ने कलाम को गणित का गृहकार्य बहुत कम दिया था।",
      "label_en": "Because the teacher gave Kalam too little math homework."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि वे शिक्षक को रामेश्वरम् मंदिर की पूजा में आमंत्रित करना चाहते थे।",
      "label_en": "Because he wanted to invite the teacher to a temple ceremony."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "क्योंकि रामानंद शास्त्री और कलाम कक्षा में आपस में झगड़ा कर रहे थे।",
      "label_en": "Because Ramanadha Sastry and Kalam were quarrelling in class."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "नए शिक्षक ने धार्मिक भेदभाव कर कलाम को रामानंद शास्त्री के पास से उठाकर पीछे बैठा दिया था, इसलिए लक्ष्मण शास्त्री ने उन्हें बच्चों के मन में सांप्रदायिकता का ज़हर न घोलने की चेतावनी दी।",
      "label_en": "Because the new teacher discriminated by moving Kalam away from Ramanadha Sastry, Lakshmana Sastry warned him not to spread social inequality and communal poison among children."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'लेखक पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"साइकिल की सवारी" हास्य-व्यंग्य कहानी के लेखक कौन हैं?',
    'Who wrote the humorous story "Cycle Ki Sawari"?',
    $json$[{"key":"A","text_hi":"सुदर्शन","text_en":"Sudarshan"},{"key":"B","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"C","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"D","text_hi":"शंकर","text_en":"Shankar"}]$json$::jsonb, 'A',
    'इनका मूल नाम बद्रीनाथ भट्ट था।', 'His real name was Badrinath Bhatt.',
    '"साइकिल की सवारी" प्रसिद्ध कहानीकार सुदर्शन की रचना है।', 'Sudarshan authored "Cycle Ki Sawari".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'कलाम जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'डॉ. ए.पी.जे. अब्दुल कलाम का जन्म और बचपन किस स्थान पर बीता था?',
    'Where was Dr. A.P.J. Abdul Kalam born and raised?',
    $json$[{"key":"A","text_hi":"मदुरै","text_en":"Madurai"},{"key":"B","text_hi":"रामेश्वरम्","text_en":"Rameswaram"},{"key":"C","text_hi":"मैसूर","text_en":"Mysore"},{"key":"D","text_hi":"कोचीन","text_en":"Cochin"}]$json$::jsonb, 'B',
    'तमिलनाडु का प्रसिद्ध द्वीप तीर्थनगर।', 'The celebrated island pilgrimage town of Tamil Nadu.',
    'डॉ. कलाम का बचपन तमिलनाडु के रामेश्वरम् में बीता था।', 'Dr. Kalam grew up in Rameswaram, Tamil Nadu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"वर्षा बहार" कविता के कवि कौन हैं?',
    'Who composed the poem "Varsha Bahar"?',
    $json$[{"key":"A","text_hi":"निर्मला पुतुल","text_en":"Nirmala Putul"},{"key":"B","text_hi":"विद्यापति","text_en":"Vidyapati"},{"key":"C","text_hi":"मुकुटधर पांडेय","text_en":"Mukutdhar Pandey"},{"key":"D","text_hi":"बेबी रानी","text_en":"Baby Rani"}]$json$::jsonb, 'C',
    'छायावाद के प्रारंभिक प्रवर्तक कवियों में प्रसिद्ध।', 'A pioneering poet of Hindi Chhayavad.',
    '"वर्षा बहार" कविता के कवि मुकुटधर पांडेय हैं।', 'Mukutdhar Pandey wrote "Varsha Bahar".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'साइकिल की सवारी तथ्य', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"साइकिल की सवारी" के लेखक को कौन-से दो काम नहीं आते थे?',
    'Which two things could the narrator of "Cycle Ki Sawari" not do?',
    $json$[{"key":"A","text_hi":"तैरना और चित्र बनाना","text_en":"Swimming and painting"},{"key":"B","text_hi":"खाना बनाना और सिलाई करना","text_en":"Cooking and stitching"},{"key":"C","text_hi":"शतरंज खेलना और दौड़ना","text_en":"Playing chess and running"},{"key":"D","text_hi":"साइकिल चलाना और हारमोनियम बजाना","text_en":"Riding a bicycle and playing the harmonium"}]$json$::jsonb, 'D',
    'एक सवारी और एक वाद्ययंत्र का नाम याद करें।', 'Recall one vehicle and one musical instrument.',
    'लेखक को केवल दो काम नहीं आते थे — साइकिल चलाना और हारमोनियम बजाना।', 'He could neither ride a bicycle nor play the harmonium.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'उस्ताद की फीस', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'तिवारी जी के कहने पर उस्ताद ने लेखक को साइकिल सिखाने की कितनी फीस तय की?',
    'How much fee did the Ustad settle on for teaching the narrator cycling?',
    $json$[{"key":"A","text_hi":"20 रुपये","text_en":"Rs. 20"},{"key":"B","text_hi":"50 रुपये","text_en":"Rs. 50"},{"key":"C","text_hi":"100 रुपये","text_en":"Rs. 100"},{"key":"D","text_hi":"5 रुपये","text_en":"Rs. 5"}]$json$::jsonb, 'A',
    'उस्ताद ने दूसरों के 50 रुपये से कम करके मित्रता में यह राशि तय की।', 'Reduced from the claimed Rs. 50 as a favour to Tiwariji.',
    'उस्ताद ने तिवारी जी की सिफारिश पर लेखक से 20 रुपये फीस तय की थी।', 'The Ustad agreed on Rs. 20 at Tiwariji’s request.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'कलाम के विज्ञान शिक्षक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'डॉ. कलाम को अपने घर भोजन पर आमंत्रित करने वाले उदार विज्ञान शिक्षक का नाम क्या था?',
    'What was the name of Dr. Kalam’s progressive science teacher who invited him to dinner?',
    $json$[{"key":"A","text_hi":"पक्षी लक्ष्मण शास्त्री","text_en":"Pakshi Lakshmana Sastry"},{"key":"B","text_hi":"शिवसुब्रह्मण्यम अय्यर","text_en":"Sivasubramania Iyer"},{"key":"C","text_hi":"रामानंद शास्त्री","text_en":"Ramanadha Sastry"},{"key":"D","text_hi":"जैनुलाबदीन","text_en":"Jainulabdeen"}]$json$::jsonb, 'B',
    'इन्होंने पहली बार स्वयं कलाम को खाना परोसा और साथ बैठकर खाया।', 'He served Kalam with his own hands and dined beside him.',
    'शिवसुब्रह्मण्यम अय्यर कलाम के विज्ञान शिक्षक थे जिन्होंने सामाजिक दीवारें तोड़ने की प्रेरणा दी।', 'Sivasubramania Iyer was Kalam’s progressive science teacher.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'पर्यायवाची ज्ञान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"वर्षा बहार" के संदर्भ में निम्नलिखित में से कौन-सा शब्द "बादल" का पर्यायवाची है?',
    'Which of the following is a synonym for "Badal" (cloud)?',
    $json$[{"key":"A","text_hi":"जलज","text_en":"Jalaj"},{"key":"B","text_hi":"पंकज","text_en":"Pankaj"},{"key":"C","text_hi":"जलद","text_en":"Jalad"},{"key":"D","text_hi":"नीरज","text_en":"Neeraj"}]$json$::jsonb, 'C',
    'जिस शब्द के अंत में "द" (जल देने वाला) लगा हो।', 'The word ending in "-da" (giver of water).',
    '"जलद" (जल देने वाला) बादल का पर्यायवाची है, जबकि जलज, पंकज व नीरज कमल के पर्यायवाची हैं।', '"Jalad" means cloud, whereas Jalaj, Pankaj, and Neeraj mean lotus.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'अखबार का नाम', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'बचपन में डॉ. कलाम द्वितीय विश्व युद्ध के समाचार किस तमिल अखबार में पढ़ते थे?',
    'Which Tamil newspaper did young Kalam read for World War II news?',
    $json$[{"key":"A","text_hi":"आर्यावर्त","text_en":"Aryavarta"},{"key":"B","text_hi":"केसरी","text_en":"Kesari"},{"key":"C","text_hi":"हिंदुस्तान","text_en":"Hindustan"},{"key":"D","text_hi":"दिनमणि","text_en":"Dinamani"}]$json$::jsonb, 'D',
    'चचेरे भाई समसुद्दीन इसी तमिल अखबार के रामेश्वरम् वितरक थे।', 'Cousin Samsuddin distributed this Tamil daily in Rameswaram.',
    'कलाम "दिनमणि" अखबार में द्वितीय विश्व युद्ध की खबरें पढ़ते थे।', 'Young Kalam followed war updates in the Tamil daily *Dinamani*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'Exam Pool: जंभक मलहम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'साइकिल सीखते समय चोट लगने के डर से लेखक ने किस मलहम के दो डिब्बे खरीदे थे?',
    'Which ointment did the narrator buy two tins of in "Cycle Ki Sawari"?',
    $json$[{"key":"A","text_hi":"जंभक मलहम","text_en":"Jambhak ointment"},{"key":"B","text_hi":"चंदन लेप","text_en":"Sandalwood paste"},{"key":"C","text_hi":"कपूर तेल","text_en":"Camphor oil"},{"key":"D","text_hi":"हल्दी चूर्ण","text_en":"Turmeric powder"}]$json$::jsonb, 'A',
    'पाठ में उल्लिखित उस प्रसिद्ध पुराने मलहम का नाम।', 'The famous vintage ointment named in Lesson 7.',
    'लेखक ने बाज़ार से जंभक मलहम के दो डिब्बे पहले ही खरीद लिए थे।', 'He bought two tins of Jambhak ointment before starting lessons.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'Exam Pool: कलाम के माता-पिता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'डॉ. ए.पी.जे. अब्दुल कलाम के पिता और माता का नाम क्या था?',
    'What were the names of Dr. A.P.J. Abdul Kalam’s father and mother?',
    $json$[{"key":"A","text_hi":"समसुद्दीन और ज़ीनत","text_en":"Samsuddin and Zeenat"},{"key":"B","text_hi":"जैनुलाबदीन और आशियम्मा","text_en":"Jainulabdeen and Ashiamma"},{"key":"C","text_hi":"इब्राहिम खाँ और फातिमा","text_en":"Ibrahim Khan and Fatima"},{"key":"D","text_hi":"अमीरुद्दीन और रजिया","text_en":"Amiruddin and Razia"}]$json$::jsonb, 'B',
    'पिता का नाम "जैनु..." और माता का नाम "आशि..." से शुरू होता है।', 'Father’s name begins with "Jainu-" and mother’s with "Ashi-".',
    'डॉ. कलाम के पिता जैनुलाबदीन और माता आशियम्मा थीं।', 'His father was Jainulabdeen and his mother was Ashiamma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'Exam Pool: ताँगा प्रसंग', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'सड़क पर साइकिल चलाते समय लेखक जिस ताँगे से टकराए, उसमें कौन सवार था?',
    'Who was riding in the tonga that the narrator crashed into?',
    $json$[{"key":"A","text_hi":"स्वयं उस्ताद जी","text_en":"The Ustad himself"},{"key":"B","text_hi":"लेखक का छोटा बेटा","text_en":"The narrator’s young son"},{"key":"C","text_hi":"तिवारी जी की पत्नी और बच्चे","text_en":"Tiwariji’s wife and children"},{"key":"D","text_hi":"शहर का कोतवाल","text_en":"The town police officer"}]$json$::jsonb, 'C',
    'यह ताँगा लेखक के शतरंज मित्र के परिवार का ही था।', 'The tonga belonged to the family of his chess-playing friend.',
    'जिस ताँगे से लेखक टकराए, उसमें मित्र तिवारी जी की पत्नी और बच्चे बैठे थे।', 'Tiwariji’s wife and children were seated inside that tonga.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'Exam Pool: कलाम की आत्मकथा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    '"बचपन के दिन" संस्मरण डॉ. ए.पी.जे. अब्दुल कलाम की किस प्रसिद्ध आत्मकथा का अंश है?',
    '"Bachpan Ke Din" is adapted from which celebrated autobiography of Dr. Kalam?',
    $json$[{"key":"A","text_hi":"भारत की खोज","text_en":"Discovery of India"},{"key":"B","text_hi":"सत्य के प्रयोग","text_en":"My Experiments with Truth"},{"key":"C","text_hi":"आवारा मसीहा","text_en":"Awara Masiha"},{"key":"D","text_hi":"अग्नि की उड़ान (विंग्स ऑफ फायर)","text_en":"Agni Ki Udaan (Wings of Fire)"}]$json$::jsonb, 'D',
    'इस पुस्तक के नाम में "अग्नि" (मिसाइल) और "उड़ान" शब्द आते हैं।', 'Its Hindi title translates "Wings of Fire".',
    '"बचपन के दिन" डॉ. कलाम की विश्वप्रसिद्ध आत्मकथा "अग्नि की उड़ान" (Wings of Fire) का अंश है।', 'It is drawn from Dr. Kalam’s autobiography *Wings of Fire* (*Agni Ki Udaan*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"वर्षा बहार" कविता के आधार पर वर्षा ऋतु में प्रकृति के सौंदर्य का संक्षिप्त वर्णन कीजिए।',
    'Briefly describe the beauty of nature during the monsoon based on "Varsha Bahar".',
    NULL, NULL,
    'आकाश के दृश्य (बादल-बिजली-हवा) और धरती/जीव-जंतुओं (हरियाली-मोर-मेंढक) का उल्लेख करें।', 'Mention both sky imagery (clouds, lightning, breeze) and earth/creatures (greenery, peacocks, frogs).',
    NULL, NULL,
    'कवि **मुकुटधर पांडेय** की कविता *"वर्षा बहार"* के अनुसार वर्षा ऋतु संपूर्ण प्रकृति को अनुपम सौंदर्य से भर देती है:
1. **आकाश व धरती:** नभ में काले-घने बादल छा जाते हैं, बिजली चमकती है, शीतल हवा बहती है और चारों ओर हरियाली व गुलाब की सुगंध फैल जाती है।
2. **जीव-जंतुओं का उल्लास:** तालाबों में मेंढक टर्राते हैं, वन में मोर नाचते हैं तथा पपीहा मधुर स्वर में गाकर सबके मन को प्रफुल्लित कर देते हैं।', 'According to **Mukutdhar Pandey’s** *"Varsha Bahar"*, the monsoon transforms nature with enchanting beauty:
1. **Sky & Earth:** Dark clouds gather, lightning flashes, cool breezes blow, and fresh greenery and fragrant roses fill the land.
2. **Joy of Creatures:** Frogs croak in ponds, peacocks dance in delight, and *papihas* sing melodiously, uplifting every heart.',
    $json$[{"cue_hi":"आकाश: काले बादल, बिजली, शीतल हवा, झरने","cue_en":"Sky: dark clouds, lightning, cool wind, streams"},{"cue_hi":"जीव-जंतु: मेंढक, मोर, पपीहा व हरियाली","cue_en":"Creatures: frogs, peacocks, papiha & greenery"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"आकाश में बादल, बिजली, शीतल हवा व हरियाली का वर्णन","criterion_en":"Describing clouds, lightning, cool breeze, and greenery"},{"step_no":2,"marks":1,"criterion_hi":"मोर, मेंढक, पपीहा आदि जीवों के उल्लास का उल्लेख","criterion_en":"Mentioning rejoicing peacocks, frogs, and papiha"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0004-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch4', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    '"बचपन के दिन" पाठ के आधार पर डॉ. ए.पी.जे. अब्दुल कलाम के बचपन, पहली कमाई और सांप्रदायिक सद्भाव की घटनाओं का विस्तृत वर्णन कीजिए।',
    'Based on "Bachpan Ke Din", describe Dr. A.P.J. Abdul Kalam’s childhood, first earnings, and experiences of communal harmony in detail.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: पारिवारिक संस्कार, पहली कमाई, लक्ष्मण शास्त्री प्रसंग, और शिवसुब्रह्मण्यम अय्यर प्रसंग।', 'Write in 4 parts: Family values, First wages, Lakshmana Sastry episode, and Sivasubramania Iyer episode.',
    NULL, NULL,
    '**"बचपन के दिन"** भारत के पूर्व राष्ट्रपति **डॉ. ए.पी.जे. अब्दुल कलाम** के रामेश्वरम् (तमिलनाडु) में बीते बचपन का अत्यंत प्रेरक संस्मरण है।
1. **पारिवारिक संस्कार:** कलाम को अपने पिता **जैनुलाबदीन** से ईमानदारी व आत्म-अनुशासन तथा माता **आशियम्मा** से दयालुता और अतिथि-सेवा के संस्कार मिले। रामानंद शास्त्री, अरविंदन और शिवप्रकाशन उनके घनिष्ठ बाल-मित्र थे।
2. **पहली स्वाभिमानी कमाई:** द्वितीय विश्व युद्ध (1939) के दौरान उन्होंने इमली के बीज बेचे और चचेरे भाई **समसुद्दीन** के साथ चलती ट्रेन से फेंके गए तमिल अखबार **दिनमणि** के बंडल बाँटकर अपनी पहली कमाई की।
3. **लक्ष्मण शास्त्री की फटकार:** पाँचवीं कक्षा में एक नए शिक्षक ने धर्म के आधार पर कलाम को रामानंद शास्त्री से अलग पीछे बैठा दिया। यह जानकर रामेश्वरम् मंदिर के मुख्य पुजारी **पक्षी लक्ष्मण शास्त्री** ने शिक्षक को बुलाकर बच्चों में सांप्रदायिकता का ज़हर न घोलने की कड़ी समझाइश दी।
4. **विज्ञान शिक्षक अय्यर का आदर्श:** विज्ञान शिक्षक **शिवसुब्रह्मण्यम अय्यर** ने कलाम को अपने घर भोजन पर बुलाया। पहली बार पत्नी के संकोच करने पर उन्होंने स्वयं कलाम को भोजन परोसा; परिणामस्वरूप अगली बार उनकी पत्नी ने स्वयं अपने हाथों से कलाम को खाना खिलाया। यह पाठ हमें सच्ची मित्रता, परिश्रम और भारतीय एकता का संदेश देता है।', '**"Bachpan Ke Din"** is an inspiring memoir of **Dr. A.P.J. Abdul Kalam’s** childhood in Rameswaram, Tamil Nadu.
1. **Family Values:** Kalam inherited honesty and discipline from his father **Jainulabdeen**, and compassion from his mother **Ashiamma**. His closest friends were Ramanadha Sastry, Aravindan, and Sivaprakasan.
2. **First Earnings:** During World War II (1939), he sold tamarind seeds and assisted cousin **Samsuddin** in catching and distributing bundles of the Tamil daily **Dinamani**.
3. **Lakshmana Sastry’s Stand:** When a new teacher separated Kalam from Ramanadha Sastry, temple priest **Pakshi Lakshmana Sastry** firmly admonished the teacher not to poison young minds with communal intolerance.
4. **Sivasubramania Iyer’s Example:** Science teacher **Sivasubramania Iyer** invited Kalam for dinner and served him personally when his orthodox wife hesitated, inspiring a change of heart by the next visit. The lesson celebrates hard work, friendship, and India’s secular unity.',
    $json$[{"cue_hi":"रामेश्वरम् · जैनुलाबदीन व आशियम्मा · 3 मित्र","cue_en":"Rameswaram · Parents · 3 close friends"},{"cue_hi":"पहली कमाई: समसुद्दीन + दिनमणि अखबार","cue_en":"First wages: Samsuddin + Dinamani newspaper"},{"cue_hi":"पक्षी लक्ष्मण शास्त्री -> नए शिक्षक को सुधारना","cue_en":"Pakshi Lakshmana Sastry -> reformed biased teacher"},{"cue_hi":"शिवसुब्रह्मण्यम अय्यर -> घर पर भोजन व सामाजिक बदलाव","cue_en":"Sivasubramania Iyer -> dinner & breaking barriers"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"रामेश्वरम्, माता-पिता के संस्कार व तीन मित्रों का परिचय","criterion_en":"Rameswaram background, parents, and three friends"},{"step_no":2,"marks":1,"criterion_hi":"समसुद्दीन के साथ दिनमणि अखबार बाँटकर पहली कमाई का प्रसंग","criterion_en":"First earnings distributing Dinamani with Samsuddin"},{"step_no":3,"marks":1.5,"criterion_hi":"पक्षी लक्ष्मण शास्त्री द्वारा नए शिक्षक को सुधारने की घटना","criterion_en":"Pakshi Lakshmana Sastry correcting the new teacher"},{"step_no":4,"marks":1.5,"criterion_hi":"शिवसुब्रह्मण्यम अय्यर के घर भोजन प्रसंग व एकता का निष्कर्ष","criterion_en":"Sivasubramania Iyer’s dinner episode and unity takeaway"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-9-SIL-NHI-CH5 — Kumbha Ka Atma Balidan, Kabir Ke Dohe (Kabirdas) & Janma-Badha (Sudha)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कुंभा का बलिदान, कबीर के दोहे एवं जन्म-बाधा (पाठ 10–12)",
  "title_en": "30-Second Mindmap: Kumbha, Kabir Ke Dohe & Janma-Badha (Lessons 10–12)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-5-root",
    "label_hi": "स्वाभिमान, नीति-काव्य एवं बालिका शिक्षा",
    "label_en": "Self-Respect, Ethics & Girls’ Education",
    "subtitle_hi": "किसलय भाग-2, पाठ 10–12 · कुंभा · कबीरदास · सुधा",
    "subtitle_en": "Kislay Part-2, Ch 10–12 · Kumbha · Kabirdas · Sudha"
  },
  "branches": [
    {
      "id": "nhl9-5-b1",
      "label_hi": "1. कुंभा का आत्म बलिदान (पाठ 10)",
      "label_en": "1. Kumbha’s Sacrifice (Lesson 10)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl9-5-b1a",
          "label_hi": "मेवाड़ के राणा लाखा की प्रतिज्ञा व मिट्टी का नकली बूँदी दुर्ग",
          "label_en": "Rana Lakha’s vow & mock clay fort of Bundi"
        },
        {
          "id": "nhl9-5-b1b",
          "label_hi": "बूँदी के हाड़ा राजपूत कुंभा ने मातृभूमि के सम्मान हेतु प्राण दिए",
          "label_en": "Hada Rajput Kumbha died defending even the replica of Bundi"
        }
      ]
    },
    {
      "id": "nhl9-5-b2",
      "label_hi": "2. संत कबीरदास परिचय (पाठ 11)",
      "label_en": "2. Sant Kabirdas Profile (Lesson 11)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-5-b2a",
          "label_hi": "भक्तिकाल के निर्गुण ज्ञानमार्गी संत | भाषा: सधुक्खड़ी (पंचमेल खिचड़ी)",
          "label_en": "Nirguna Bhakti poet | Language: Sadhukkadi (Panchmel Khichdi)"
        },
        {
          "id": "nhl9-5-b2b",
          "label_hi": "मुख्य ग्रंथ: बीजक (साखी, सबद, रमैनी)",
          "label_en": "Principal anthology: Bijak (Sakhi, Sabad, Ramaini)"
        }
      ]
    },
    {
      "id": "nhl9-5-b3",
      "label_hi": "3. कबीर के नीति-दोहों के सूत्र",
      "label_en": "3. Core Lessons of Kabir’s Dohe",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-5-b3a",
          "label_hi": "काल्ह करे सो आज कर (समय) | ऐसी वाणी बोलिए (मीठी वाणी)",
          "label_en": "Act today, not tomorrow (time) | Speak gently without ego"
        },
        {
          "id": "nhl9-5-b3b",
          "label_hi": "साँच बराबर तप नहीं (सत्य) | बुरा जो देखन मैं चला (आत्मसुधार)",
          "label_en": "Truth equals highest penance | Look inward before judging others"
        }
      ]
    },
    {
      "id": "nhl9-5-b4",
      "label_hi": "4. जन्म-बाधा — सुधा (पाठ 12)",
      "label_en": "4. Janma-Badha — Sudha (Lesson 12)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-5-b4a",
          "label_hi": "मुख्य पात्र: 12 वर्षीय बालिका गुड्डी (पढ़ने की तीव्र ललक)",
          "label_en": "Protagonist: 12-year-old Guddi longing to attend school"
        },
        {
          "id": "nhl9-5-b4b",
          "label_hi": "संदेश: लड़का-लड़की भेदभाव (जन्म-बाधा) मिटाकर बेटियों को पढ़ाएँ",
          "label_en": "Message: abolish gender bias and ensure equal education for girls"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-5-sec1",
    "order": 1,
    "heading_hi": "1. कुंभा का आत्म बलिदान: मातृभूमि के स्वाभिमान की अमर ऐतिहासिक गाथा",
    "heading_en": "1. Kumbha Ka Atma Balidan: Immortal Saga of Patriotic Honour",
    "analogy_hi": "सोचिए यदि कोई हमारे राष्ट्रध्वज तिरंगे के कागज़ के बने छोटे-से चित्र का भी अपमान करे, तो क्या कोई सच्चा देशभक्त उसे सहन करेगा? कदापि नहीं! ठीक इसी प्रकार राजस्थान के वीर **हाड़ा राजपूत कुंभा** ने अपनी जन्मभूमि **बूँदी** के मिट्टी से बने नकली किले का अपमान रोकने के लिए अपने असली प्राण न्यौछावर कर दिए।",
    "analogy_en": "No true patriot tolerates disrespect even toward a paper image of the national flag. Likewise, Hada Rajput hero Kumbha laid down his real life to defend even a clay replica of his beloved homeland Bundi.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कुंभा का आत्म बलिदान — ऐतिहासिक घटनाक्रम",
      "title_en": "Kumbha’s Self-Sacrifice — Historical Sequence",
      "caption_hi": "मेवाड़ के राणा लाखा की प्रतिज्ञा से कुंभा की अमर वीरगति तक",
      "caption_en": "From Rana Lakha’s vow to Kumbha’s immortal sacrifice",
      "events": [
        {
          "year": "प्रसंग 1",
          "title_hi": "राणा लाखा की हार और कठोर प्रतिज्ञा",
          "title_en": "Rana Lakha’s Defeat & Vow",
          "detail_hi": "बूँदी के हाड़ा राजपूतों से युद्ध में हारने पर मेवाड़ के राणा लाखा ने प्रण किया कि बूँदी दुर्ग जीते बिना अन्न-जल नहीं लेंगे।",
          "detail_en": "Defeated by Bundi’s Hadas, Mewar’s Rana Lakha vowed neither food nor water until Bundi fort was conquered.",
          "highlight": true
        },
        {
          "year": "प्रसंग 2",
          "title_hi": "मिट्टी का नकली बूँदी दुर्ग निर्माण",
          "title_en": "Construction of Mock Clay Fort",
          "detail_hi": "राणा के प्राण बचाने हेतु मंत्रियों ने चित्तौड़ के पास मिट्टी का नकली बूँदी किला बनवाया ताकि राणा उसे जीतकर प्रण पूरा करें।",
          "detail_en": "To save the Rana’s life, ministers built a mock clay fort of Bundi outside Chittor for a symbolic victory."
        },
        {
          "year": "प्रसंग 3",
          "title_hi": "हाड़ा वीर कुंभा का स्वाभिमान जागरण",
          "title_en": "Kumbha’s Patriotic Defiance",
          "detail_hi": "मेवाड़ की सेना में कार्यरत बूँदी निवासी कुंभा ने कहा — नकली किला भी मेरी मातृभूमि का प्रतीक है, मैं इसका अपमान नहीं होने दूँगा।",
          "detail_en": "Serving in Mewar’s army, Bundi-born Kumbha declared that even a mock fort symbolized his motherland and must be defended.",
          "highlight": true
        },
        {
          "year": "प्रसंग 4",
          "title_hi": "नकली किले पर असली युद्ध और वीरगति",
          "title_en": "Real Battle at the Clay Fort & Martyrdom",
          "detail_hi": "कुंभा और उनके साथियों ने अंतिम श्वास तक युद्ध किया और प्राण त्याग दिए; राणा लाखा उनके देशप्रेम के आगे नतमस्तक हो गए।",
          "detail_en": "Kumbha and his companions fought to the death; even Rana Lakha bowed in awe before his devotion."
        }
      ]
    },
    "concept_md_hi": "### कथा का केंद्रीय भाव एवं चरित्र-विश्लेषण\n- **ऐतिहासिक पृष्ठभूमि:** राजस्थान के दो गौरवशाली राजपूत वंश — **मेवाड़ (चित्तौड़)** और **बूँदी (हाड़ा राजपूत)**। मेवाड़ के **राणा लाखा** बूँदी से पराजित होकर क्रोध में प्रतिज्ञा कर बैठे कि जब तक बूँदी दुर्ग को जीतकर ध्वस्त न कर दूँ, अन्न-जल ग्रहण नहीं करूँगा।\n- **नकली किले का उपाय:** राणा के मंत्रियों ने सोचा कि असली बूँदी दुर्ग तुरंत जीतना असंभव है, अतः उन्होंने चित्तौड़ के मैदान में **मिट्टी का नकली बूँदी दुर्ग** खड़ा कराया।\n- **कुंभा का अद्वितीय राष्ट्रप्रेम:** राणा की सेना में ही बूँदी का एक स्वाभिमानी सैनिक **कुंभा हाड़ा** था। उसने अपने साथियों के साथ नकली किले के भीतर मोर्चा संभाल लिया। जब मेवाड़ के सैनिक किले को ढहाने पहुँचे, तो कुंभा ने ललकार कर कहा — *जब तक एक भी हाड़ा जीवित है, बूँदी का नकली किला भी बिना रक्त बहाए नहीं जीता जा सकता!*\n- **अमर संदेश:** कुंभा ने सिद्ध कर दिया कि **मातृभूमि का सम्मान किसी भी पद, वेतन या प्राण से बढ़कर है**।",
    "concept_md_en": "### Core Essence & Character Analysis\n- **Context:** After suffering defeat against Bundi’s Hada Rajputs, Mewar’s **Rana Lakha** vowed to fast until Bundi fort fell. Ministers constructed a clay replica fort for a symbolic conquest.\n- **Kumbha’s Stand:** Though serving in Mewar’s army, Bundi-born warrior **Kumbha Hada** refused to let even a clay symbol of his homeland be humiliated. Defending the mock fort with real blood, he and his men attained martyrdom—humbled, Rana Lakha saluted Kumbha’s peerless love for his motherland.",
    "exam_tip_hi": "परीक्षा में **मेवाड़ के राणा लाखा**, **बूँदी का नकली किला**, और **हाड़ा राजपूत वीर कुंभा** — इन तीनों का संबंध स्पष्ट याद रखें।",
    "exam_tip_en": "Keep exact names clear: **Rana Lakha of Mewar**, **mock clay fort of Bundi**, and **Hada Rajput hero Kumbha**.",
    "glossary_terms": [
      {
        "term_hi": "आत्म बलिदान",
        "term_en": "Self-Sacrifice",
        "pronunciation_hi": "आत्-म ब-लि-दान",
        "definition_hi": "मातृभूमि या उच्च आदर्श की रक्षा के लिए स्वेच्छा से अपने प्राण न्यौछावर करना।",
        "definition_en": "Voluntarily laying down one’s life for homeland or honour."
      },
      {
        "term_hi": "प्रतिज्ञा",
        "term_en": "Solemn Vow",
        "pronunciation_hi": "प्र-ति-ज्ञा",
        "definition_hi": "दृढ़ संकल्प या प्रण (जैसे राणा लाखा की बूँदी जीतने की प्रतिज्ञा)।",
        "definition_en": "A firm, binding oath or resolution."
      }
    ],
    "quick_check": {
      "q_hi": "कुंभा ने मिट्टी के नकली किले की रक्षा के लिए अपने असली प्राण क्यों दे दिए?",
      "q_en": "Why did Kumbha sacrifice his real life to defend a clay replica fort?",
      "answer_hi": "क्योंकि वह नकली किला भी उनकी **मातृभूमि बूँदी के सम्मान का प्रतीक** था और वे जीते-जी उसका अपमान नहीं देख सकते थे।",
      "answer_en": "Because even the clay fort symbolized the **honour of his motherland Bundi**, which he refused to see humiliated."
    }
  },
  {
    "id": "nhl9-5-sec2",
    "order": 2,
    "heading_hi": "2. कबीर के दोहे: संत कबीरदास परिचय, प्रमुख दोहे एवं सरल भावार्थ",
    "heading_en": "2. Kabir Ke Dohe: Sant Kabirdas Profile, Key Couplets & Meanings",
    "analogy_hi": "बिहार के गाँव-गाँव में आज भी बड़े-बुजुर्ग बच्चों को सुबह जल्दी पढ़ने के लिए प्रेरित करते हुए कहते हैं — *\"काल्ह करे सो आज कर, आज करे सो अब!\"* छह सौ वर्ष बाद भी **संत कबीरदास** के दोहे जीवन के हर मोड़ पर सच्चे मार्गदर्शक बने हुए हैं।",
    "analogy_en": "Across Bihar’s homes and schools, elders still quote *\"Kaalh kare so aaj kar, aaj kare so ab\"* to inspire timely effort. Six centuries later, Sant Kabirdas’s couplets remain timeless life guides.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कबीर के प्रमुख दोहे (किसलय भाग-2, पाठ 11) — पंक्ति व जीवन-संदेश",
      "title_en": "Key Couplets of Kabirdas (Kislay Part-2, Lesson 11) — Meaning & Message",
      "caption_hi": "दोहे के मुख्य भाव और नैतिक शिक्षा का त्वरित रिवीजन",
      "caption_en": "Quick revision of each couplet’s core moral teaching",
      "headers_hi": [
        "कबीर का दोहा",
        "केंद्रीय विषय",
        "सरल भावार्थ एवं शिक्षा"
      ],
      "headers_en": [
        "Kabir’s Couplet",
        "Core Theme",
        "Simple Meaning & Lesson"
      ],
      "rows": [
        {
          "cells_hi": [
            "काल्ह करे सो आज कर, आज करे सो अब। पल में परलै होयगी, बहुरि करेगा कब॥",
            "समय का सदुपयोग",
            "कल का काम आज और आज का काम अभी कर लो; जीवन क्षणभंगुर है, टालमटोल मत करो।"
          ],
          "cells_en": [
            "Kaalh kare so aaj kar...",
            "Value of Time",
            "Do tomorrow’s task today and today’s task right now; never procrastinate."
          ]
        },
        {
          "cells_hi": [
            "ऐसी वाणी बोलिए, मन का आपा खोय। औरन को शीतल करे, आपहु शीतल होय॥",
            "मीठी वाणी व विनय",
            "अहंकार (आपा) छोड़कर मधुर वाणी बोलो, जिससे सुनने वाले और स्वयं दोनों को शांति मिले।"
          ],
          "cells_en": [
            "Aisi vaani boliye...",
            "Sweet Speech",
            "Shed ego and speak gently so both listener and speaker feel peace."
          ]
        },
        {
          "cells_hi": [
            "साँच बराबर तप नहीं, झूठ बराबर पाप। जाके हिरदै साँच है, ताके हिरदै आप॥",
            "सत्य की महिमा",
            "सत्य से बड़ी कोई तपस्या नहीं और झूठ से बड़ा पाप नहीं; सच्चे हृदय में ईश्वर वास करते हैं।"
          ],
          "cells_en": [
            "Saanch barabar tap nahin...",
            "Power of Truth",
            "No penance equals truth and no sin equals falsehood; God dwells in a truthful heart."
          ]
        },
        {
          "cells_hi": [
            "बुरा जो देखन मैं चला, बुरा न मिलिया कोय। जो दिल खोजा आपना, मुझसे बुरा न कोय॥",
            "आत्मनिरीक्षण",
            "दूसरों में दोष खोजने के बजाय अपने मन के भीतर झाँककर अपनी कमियाँ सुधारनी चाहिए।"
          ],
          "cells_en": [
            "Bura jo dekhan main chala...",
            "Self-Reflection",
            "Instead of faulting others, examine and reform your own flaws first."
          ]
        },
        {
          "cells_hi": [
            "बड़ा हुआ तो क्या हुआ, जैसे पेड़ खजूर। पंथी को छाया नहीं, फल लागै अति दूर॥",
            "परोपकार का महत्व",
            "खजूर के पेड़ की तरह केवल बड़ा होने से लाभ नहीं; सच्ची महानता दूसरों के काम आने में है।"
          ],
          "cells_en": [
            "Bada hua to kya hua...",
            "True Greatness",
            "Mere height like a date palm gives neither shade nor reachable fruit; serve others to be truly great."
          ]
        }
      ]
    },
    "concept_md_hi": "### संत कबीरदास का संक्षिप्त परिचय\n- **जन्म व काल:** लगभग 1398 ई., काशी (वाराणसी); पालन-पोषण जुलाहा दंपती **नीरू और नीमा** ने किया। गुरु: **स्वामी रामानंद**।\n- **काव्यधारा:** हिंदी साहित्य के **भक्तिकाल** की **निर्गुण ज्ञानमार्गी शाखा** के सर्वश्रेष्ठ संत कवि।\n- **भाषा:** **सधुक्खड़ी** (जिसे आचार्य रामचंद्र शुक्ल ने *\"पंचमेल खिचड़ी\"* भी कहा है — अवधी, ब्रज, भोजपुरी, राजस्थानी, पंजाबी व खड़ी बोली का सहज मेल)।\n- **प्रमुख ग्रंथ:** **बीजक** (जिसके तीन भाग हैं — **साखी, सबद, रमैनी**)।\n\n### कबीर के दोहों की प्रासंगिकता\n- कबीर ने बाह्य आडंबर, अहंकार, झूठ और आलस्य का प्रबल विरोध किया तथा **समय-पालन, मधुर वाणी, सत्यनिष्ठा, आत्मसुधार और परोपकार** को सच्चे मानव धर्म के रूप में स्थापित किया।",
    "concept_md_en": "### About Sant Kabirdas\n- Born around 1398 CE in Kashi; raised by weavers Neeru and Neema; disciple of Swami Ramanand.\n- Foremost saint-poet of the **Nirguna Gyanmargi** Bhakti stream; language called **Sadhukkadi (Panchmel Khichdi)**; collected works titled **Bijak** (*Sakhi, Sabad, Ramaini*).\n- His dohas reject ego, hypocrisy, and procrastination while championing timely action, sweet speech, truth, self-examination, and service.",
    "exam_tip_hi": "OMR के 3 पक्के प्रश्न: कबीर की भाषा = **सधुक्खड़ी / पंचमेल खिचड़ी**, कबीर का ग्रंथ = **बीजक**, और *\"मन का आपा खोय\"* में **\"आपा\"** का अर्थ = **अहंकार (घमंड)**।",
    "exam_tip_en": "Three guaranteed OMR facts: language = **Sadhukkadi**, book = **Bijak**, and *\"aapa\"* in *\"man ka aapa khoy\"* = **ego/pride**.",
    "glossary_terms": [
      {
        "term_hi": "आपा",
        "term_en": "Ego / Arrogance",
        "pronunciation_hi": "आ-पा",
        "definition_hi": "अहंकार या घमंड (\"मन का आपा खोय\" = मन का अहंकार त्यागकर)।",
        "definition_en": "Ego or vanity (\"shedding one’s ego\")."
      },
      {
        "term_hi": "परलै",
        "term_en": "Destruction / Uncertainty of Time",
        "pronunciation_hi": "प-र-लै",
        "definition_hi": "प्रलय, विनाश या जीवन का अचानक अंत।",
        "definition_en": "Sudden deluge, end, or unpredictability of life."
      },
      {
        "term_hi": "सधुक्खड़ी",
        "term_en": "Sadhukkadi Language",
        "pronunciation_hi": "स-धुक्-ख-ड़ी",
        "definition_hi": "साधु-संतों की बोलचाल वाली अनेक बोलियों के मिश्रण से बनी कबीर की भाषा।",
        "definition_en": "Kabir’s vibrant mixed vernacular drawn from wandering saints’ speech."
      }
    ],
    "quick_check": {
      "q_hi": "कबीर ने खजूर के पेड़ का उदाहरण किस बात को समझाने के लिए दिया है?",
      "q_en": "Why does Kabir give the example of a tall date-palm tree?",
      "answer_hi": "यह समझाने के लिए कि केवल धन या पद में **बड़ा होने से कोई महान नहीं होता**; यदि उससे दूसरों को छाया या लाभ (परोपकार) न मिले तो बड़प्पन व्यर्थ है।",
      "answer_en": "To teach that **wealth or status alone does not make one great** unless one serves and benefits others."
    }
  },
  {
    "id": "nhl9-5-sec3",
    "order": 3,
    "heading_hi": "3. जन्म-बाधा (सुधा): बालिका गुड्डी का संघर्ष और लैंगिक समानता का संदेश",
    "heading_en": "3. Janma-Badha (Sudha): Guddi’s Struggle & Message of Gender Equality",
    "analogy_hi": "आज बिहार सरकार की **मुख्यमंत्री बालिका साइकिल योजना** और **कन्या उत्थान योजना** के कारण गाँव-गाँव की बेटियाँ स्कूल और कॉलेज में टॉप कर रही हैं। पर कुछ समय पहले तक अनेक घरों में बेटियों को केवल घर के कामों में रोककर स्कूल से वंचित कर दिया जाता था — लेखिका **सुधा** की कहानी **\"जन्म-बाधा\"** इसी पीड़ा को आवाज़ देती है।",
    "analogy_en": "Today girls across Bihar ride bicycles to schools and top board exams, yet for generations daughters were kept home for chores while brothers went to school — Sudha’s story \"Janma-Badha\" voices that exact pain.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "जन्म-बाधा कहानी — सामाजिक भेदभाव बनाम बालिका शिक्षा का अधिकार",
      "title_en": "Janma-Badha Story — Gender Bias vs. Right to Girls’ Education",
      "caption_hi": "12 वर्षीय गुड्डी की पीड़ा से समाज में सकारात्मक बदलाव का आह्वान",
      "caption_en": "From 12-year-old Guddi’s longing to society’s call for equality",
      "direction": "LR",
      "steps": [
        {
          "id": "jb1",
          "label_hi": "1. गुड्डी की ललक",
          "label_en": "1. Guddi’s Dream",
          "detail_hi": "12 वर्षीय गुड्डी किताबें और स्कूल जाने का सपना देखती है",
          "detail_en": "12-year-old Guddi longs to read books and attend school",
          "accent": "indigo"
        },
        {
          "id": "jb2",
          "label_hi": "2. घर में भेदभाव",
          "label_en": "2. Gender Bias at Home",
          "detail_hi": "सभी भाई स्कूल जाते हैं, गुड्डी पर चौका-बर्तन व काम का बोझ",
          "detail_en": "Brothers go to school while Guddi shoulders domestic chores",
          "accent": "amber"
        },
        {
          "id": "jb3",
          "label_hi": "3. \"जन्म-बाधा\" का अर्थ",
          "label_en": "3. Meaning of Janma-Badha",
          "detail_hi": "लड़की के रूप में जन्म लेना ही शिक्षा के मार्ग में बाधा बना दिया गया",
          "detail_en": "Being born a girl was turned into a barrier against learning",
          "accent": "slate"
        },
        {
          "id": "jb4",
          "label_hi": "4. कहानी का संदेश",
          "label_en": "4. Core Social Message",
          "detail_hi": "बेटा-बेटी एक समान; हर बालिका को शिक्षा का पूर्ण अवसर मिले",
          "detail_en": "Equal rights for sons and daughters; educate every girl",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "jb1",
          "to": "jb2",
          "label_hi": "अन्याय",
          "label_en": "Injustice"
        },
        {
          "from": "jb2",
          "to": "jb3",
          "label_hi": "शीर्षक अर्थ",
          "label_en": "Title meaning"
        },
        {
          "from": "jb3",
          "to": "jb4",
          "label_hi": "सामाजिक सुधार",
          "label_en": "Social reform"
        }
      ]
    },
    "concept_md_hi": "### कहानी \"जन्म-बाधा\" का सार (लेखिका: सुधा)\n- **केंद्रीय पात्र:** **गुड्डी**, एक संवेदनशील और बुद्धिमान **12 वर्षीय बालिका** जिसके मन में पढ़ने-लिखने और आगे बढ़ने की गहरी आकांक्षा है।\n- **शीर्षक की सार्थकता (\"जन्म-बाधा\"):** गुड्डी के घर के सभी लड़के (भाई) प्रतिदिन बस्ता लेकर स्कूल जाते हैं, उन्हें खेलने और पढ़ने की पूरी छूट मिलती है। इसके विपरीत, गुड्डी को केवल **बेटी के रूप में जन्म लेने के कारण** चूल्हा-चौका, बर्तन मांजना, पानी भरना और छोटे बच्चों की देखभाल में लगा दिया जाता है। जब वह पढ़ने की इच्छा जताती है तो उसे डपट दिया जाता है। इस प्रकार समाज की संकीर्ण सोच ने उसके **जन्म (स्त्री होने)** को ही उसके विकास की **बाधा** बना दिया है।\n- **मानवीय एवं सामाजिक संदेश:** लेखिका **सुधा** इस कहानी के माध्यम से माता-पिता और समाज को झकझोरती हैं कि बेटियाँ बोझ नहीं बल्कि समाज की शक्ति हैं। लड़का और लड़की दोनों को शिक्षा और विकास के समान अवसर मिलना उनका मौलिक अधिकार है।",
    "concept_md_en": "### Story Summary — \"Janma-Badha\" (Author: Sudha)\n- **Protagonist:** **Guddi**, a bright 12-year-old girl yearning to go to school.\n- **Meaning of the Title:** While her brothers attend school freely, Guddi is confined to cooking, cleaning, and childcare simply because she was born a girl—turning her very birth into a barrier (*Janma-Badha*).\n- **Social Message:** Author Sudha urges families to dismantle gender discrimination and grant daughters equal access to education and dignity.",
    "exam_tip_hi": "**\"जन्म-बाधा\" की लेखिका (सुधा)** और **मुख्य पात्र बालिका का नाम व आयु (गुड्डी, 12 वर्ष)** परीक्षा में बार-बार पूछे जाते हैं।",
    "exam_tip_en": "Remember author **Sudha** and protagonist **Guddi (12 years old)** — key OMR and 2M items.",
    "glossary_terms": [
      {
        "term_hi": "लैंगिक भेदभाव",
        "term_en": "Gender Discrimination",
        "pronunciation_hi": "लैं-गिक भेद-भाव",
        "definition_hi": "लड़का और लड़की के बीच शिक्षा, अवसर या सम्मान में किया जाने वाला अन्यायपूर्ण अंतर।",
        "definition_en": "Unfair disparity in education, care, or opportunity between boys and girls."
      },
      {
        "term_hi": "आकांक्षा",
        "term_en": "Aspiration / Longing",
        "pronunciation_hi": "आ-कां-क्षा",
        "definition_hi": "कुछ श्रेष्ठ प्राप्त करने की प्रबल आंतरिक इच्छा (जैसे गुड्डी की पढ़ाई की आकांक्षा)।",
        "definition_en": "A heartfelt ambition or longing (such as Guddi’s desire to study)."
      }
    ],
    "quick_check": {
      "q_hi": "कहानी का शीर्षक \"जन्म-बाधा\" क्यों रखा गया है?",
      "q_en": "Why is Lesson 12 titled \"Janma-Badha\"?",
      "answer_hi": "क्योंकि सामाजिक भेदभाव के कारण गुड्डी का **लड़की के रूप में जन्म लेना** ही उसकी पढ़ाई और आगे बढ़ने के मार्ग में सबसे बड़ी **बाधा** बना दिया गया था।",
      "answer_en": "Because social bias turned Guddi’s very **birth as a girl** into the biggest **barrier** to her schooling."
    }
  },
  {
    "id": "nhl9-5-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 10, 11 व 12 का तुलनात्मक सार और व्याकरण अभ्यास",
    "heading_en": "4. Comparative Matrix & Grammar Practice (Lessons 10, 11 & 12)",
    "analogy_hi": "देश का स्वाभिमान (**कुंभा**), चरित्र की शुद्धि (**कबीरदास**) और बेटियों का अधिकार (**गुड्डी**) — ये तीनों स्तंभ एक आदर्श भारत के निर्माण की नींव हैं।",
    "analogy_en": "National honour (Kumbha), personal character (Kabirdas), and girls’ rights (Guddi) form three pillars of an ideal India.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 10, 11 और 12 — त्वरित तुलनात्मक पुनरावलोकन",
      "title_en": "Lessons 10, 11 & 12 — Quick Comparative Revision",
      "caption_hi": "तीनों पाठों के प्रमुख पात्र, लेखक व केंद्रीय संदेश",
      "caption_en": "Authors, protagonists, and core messages across all three lessons",
      "headers_hi": [
        "पाठ संख्या व नाम",
        "विधा व रचनाकार",
        "प्रमुख पात्र व संदेश"
      ],
      "headers_en": [
        "Lesson Title",
        "Genre & Author",
        "Key Figures & Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 10: कुंभा का आत्म बलिदान",
            "ऐतिहासिक कथा (संकलित)",
            "राणा लाखा व हाड़ा वीर कुंभा — मातृभूमि का सम्मान प्राणों से बढ़कर है।"
          ],
          "cells_en": [
            "L10: Kumbha Ka Atma Balidan",
            "Historical Story",
            "Rana Lakha & Kumbha Hada — homeland’s honour surpasses life itself."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11: कबीर के दोहे",
            "दोहे / संत काव्य — संत कबीरदास",
            "सधुक्खड़ी भाषा — समय-पालन, मीठी वाणी, सत्य, आत्मनिरीक्षण व परोपकार।"
          ],
          "cells_en": [
            "L11: Kabir Ke Dohe",
            "Devotional Couplets — Kabirdas",
            "Sadhukkadi language — punctuality, sweet speech, truth, and humility."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12: जन्म-बाधा",
            "कहानी — सुधा",
            "12 वर्षीय गुड्डी — लैंगिक भेदभाव का विरोध और बालिका शिक्षा का समर्थन।"
          ],
          "cells_en": [
            "L12: Janma-Badha",
            "Short Story — Sudha",
            "12-year-old Guddi — ending gender bias and championing girls’ education."
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण एवं शब्द-निर्माण अभ्यास (पाठ 10–12 से)\n- **विलोम शब्द:** सत्य × असत्य (साँच × झूठ), शीतल × उष्ण (गर्म), बड़ा × छोटा, सम्मान × अपमान, बाधा × सुविधा, जन्म × मृत्यु।\n- **तद्भव से तत्सम (कबीर के दोहों से):** काल्ह = कल, साँच = सत्य, हिरदै = हृदय, परलै = प्रलय, आपहु = स्वयं (आप भी), पंथी = पथिक (राहगीर)।\n- **संधि-विच्छेद उदाहरण:** आत्म + बलिदान, स्वाभिमान = स्व + अभिमान (दीर्घ स्वर संधि), सत्याग्रह = सत्य + आग्रह।",
    "concept_md_en": "### Grammar & Vocabulary Drill (Lessons 10–12)\n- **Antonyms:** *Saanch* x *Jhooth*, *Sheetal* x *Ushna*, *Samman* x *Apman*, *Janma* x *Mrityu*.\n- **Tadbhava to Tatsama:** *Saanch* -> Satya, *Hiradai* -> Hriday, *Paralai* -> Pralay, *Panthi* -> Pathik.\n- **Sandhi:** *Swabhiman* = Swa + Abhiman (Dirgha Swara Sandhi).",
    "exam_tip_hi": "**\"स्वाभिमान\"** का सही संधि-विच्छेद (**स्व + अभिमान**) और **\"शीतल\"** का विलोम (**उष्ण**) व्याकरण खण्ड के लोकप्रिय प्रश्न हैं।",
    "exam_tip_en": "Remember *Swabhiman = Swa + Abhiman* and antonym of *Sheetal = Ushna*.",
    "glossary_terms": [
      {
        "term_hi": "पंथी",
        "term_en": "Traveller / Wayfarer",
        "pronunciation_hi": "पं-थी",
        "definition_hi": "रास्ते पर चलने वाला राहगीर या पथिक।",
        "definition_en": "A traveller walking along a road."
      },
      {
        "term_hi": "नतमस्तक",
        "term_en": "Bowed in Respect",
        "pronunciation_hi": "न-त-मस्-तक",
        "definition_hi": "श्रद्धा या सम्मान के कारण सिर झुकाना।",
        "definition_en": "Bowing one’s head in deep reverence or admiration."
      }
    ],
    "quick_check": {
      "q_hi": "कबीर के दोहे में प्रयुक्त \"हिरदै\" और \"पंथी\" शब्दों के शुद्ध हिंदी रूप क्या हैं?",
      "q_en": "What are the standard Hindi equivalents of \"hiradai\" and \"panthi\" in Kabir’s dohas?",
      "answer_hi": "हिरदै = **हृदय (दिल)** तथा पंथी = **पथिक (राहगीर)**।",
      "answer_en": "Hiradai = **Hriday (heart)** and Panthi = **Pathik (traveller)**."
    }
  },
  {
    "id": "nhl9-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 10, 11 और 12 के सभी पाठ्यपुस्तक प्रश्नों के प्रामाणिक उत्तर और कबीर के दोहे की सप्रसंग व्याख्या नीचे प्रस्तुत है।",
    "analogy_en": "Complete textbook exercise answers and a model couplet explanation for Lessons 10, 11, and 12 follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 10, 11 व 12 के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Complete Exercise Solutions (Lessons 10, 11 & 12)",
      "caption_hi": "परीक्षा-उपयोगी सटीक लिखित उत्तर तालिका",
      "caption_en": "Exam-ready written answers table",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 10 · प्र. 1",
            "मेवाड़ के राणा लाखा ने क्या प्रतिज्ञा की थी?",
            "बूँदी से हारने पर उन्होंने प्रतिज्ञा की थी कि जब तक बूँदी के किले को मिट्टी में नहीं मिला दूँगा, अन्न-जल ग्रहण नहीं करूँगा।"
          ],
          "cells_en": [
            "L10 · Q1",
            "What vow did Rana Lakha of Mewar take?",
            "He vowed neither food nor water until he captured and razed the fort of Bundi."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र. 2",
            "चित्तौड़ के बाहर बूँदी का नकली किला क्यों बनवाया गया?",
            "राणा की कठोर प्रतिज्ञा पूरी कराकर उनके प्राण बचाने के लिए मंत्रियों ने मिट्टी का नकली बूँदी दुर्ग बनवाया।"
          ],
          "cells_en": [
            "L10 · Q2",
            "Why was a mock fort of Bundi built outside Chittor?",
            "Ministers built a clay fort so Rana Lakha could fulfill his vow symbolically and eat again."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र. 3",
            "कुंभा के आत्म बलिदान का राणा लाखा पर क्या प्रभाव पड़ा?",
            "कुंभा के अद्भुत देशप्रेम और स्वाभिमान को देखकर राणा लाखा अत्यंत प्रभावित और नतमस्तक हो गए।"
          ],
          "cells_en": [
            "L10 · Q3",
            "How did Kumbha’s sacrifice affect Rana Lakha?",
            "Rana Lakha was deeply moved and bowed in respect before Kumbha’s patriotism and honour."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 · प्र. 1",
            "कबीर ने किस काम को आज और अभी करने की सलाह दी है?",
            "कल करने वाले काम को आज और आज करने वाले काम को अभी इसी क्षण कर लेने की सलाह दी है।"
          ],
          "cells_en": [
            "L11 · Q1",
            "What does Kabir advise doing today and right now?",
            "Do tomorrow’s work today and today’s work immediately, because life is uncertain."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 · प्र. 2",
            "मीठी वाणी बोलने से क्या लाभ होता है?",
            "अहंकार त्यागकर मीठी वाणी बोलने से सुनने वाले को भी शीतलता (सुख) मिलती है और बोलने वाले का मन भी शांत रहता है।"
          ],
          "cells_en": [
            "L11 · Q2",
            "What is the benefit of speaking sweetly?",
            "Sweet, ego-free speech brings peace to listeners and keeps the speaker’s own heart calm."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 · प्र. 3",
            "कबीर ने सच्चा तप और सच्चा पाप किसे कहा है?",
            "कबीर ने सत्य बोलने को सबसे बड़ी तपस्या और झूठ बोलने को सबसे बड़ा पाप कहा है।"
          ],
          "cells_en": [
            "L11 · Q3",
            "What does Kabir call true penance and greatest sin?",
            "Truth is the highest penance and falsehood is the greatest sin."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र. 1",
            "\"जन्म-बाधा\" कहानी की मुख्य पात्र कौन है और उसकी क्या इच्छा है?",
            "मुख्य पात्र 12 वर्षीय बालिका गुड्डी है, जिसकी प्रबल इच्छा अपने भाइयों की तरह स्कूल जाकर पढ़ने की है।"
          ],
          "cells_en": [
            "L12 · Q1",
            "Who is the protagonist of Janma-Badha and what is her wish?",
            "12-year-old Guddi, whose deepest desire is to attend school just like her brothers."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र. 2",
            "गुड्डी को स्कूल क्यों नहीं भेजा जाता था?",
            "केवल लड़की होने के कारण उसे घर के कामकाज और छोटे बच्चों की देखभाल में लगाकर शिक्षा से वंचित रखा गया था।"
          ],
          "cells_en": [
            "L12 · Q2",
            "Why was Guddi not sent to school?",
            "Due to gender bias, she was burdened with household chores and childcare instead of schooling."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — कबीर के दोहे)\n**दोहा:** *\"ऐसी वाणी बोलिए, मन का आपा खोय। औरन को शीतल करे, आपहु शीतल होय॥\"*\n- **संदर्भ:** प्रस्तुत दोहा हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 11 **\"कबीर के दोहे\"** से लिया गया है। इसके रचयिता भक्तिकाल के महान संत कवि **कबीरदास** हैं।\n- **प्रसंग:** इस दोहे में कबीरदास ने अहंकार त्यागकर मधुर व विनम्र वाणी बोलने के महत्व को स्पष्ट किया है।\n- **व्याख्या:** संत कबीर कहते हैं कि मनुष्य को अपने मन का अहंकार (आपा) छोड़कर ऐसी मीठी, विनम्र और प्रेमपूर्ण वाणी बोलनी चाहिए, जिसे सुनकर दूसरों के हृदय को शीतलता और प्रसन्नता प्राप्त हो तथा स्वयं बोलने वाले का मन भी शांत व सुखी रहे। कटु वचन शत्रुता बढ़ाते हैं, जबकि मधुर वचन सबको अपना बना लेते हैं।\n- **विशेष:** सहज सधुक्खड़ी भाषा, दोहा छंद और जीवनोपयोगी व्यावहारिक उपदेश।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Kabir’s Couplet)\n**Couplet:** *\"Aisi vaani boliye, man ka aapa khoy. Auran ko sheetal kare, aapahu sheetal hoy.\"*\n- **Reference:** From Lesson 11 *\"Kabir Ke Dohe\"* (*Kislay Part-2*) by Sant Kabirdas.\n- **Explanation:** Kabir advises shedding ego (*aapa*) and speaking gently and respectfully, because kind words soothe listeners while bringing inner calm to the speaker as well.",
    "exam_tip_hi": "कबीर के किसी भी दोहे की व्याख्या में **संत कबीरदास (भक्तिकाल, निर्गुण शाखा)** और **सधुक्खड़ी भाषा** का उल्लेख करने से परीक्षक अतिरिक्त अंक देते हैं।",
    "exam_tip_en": "Citing **Sant Kabirdas (Nirguna Bhakti)** and **Sadhukkadi language** in your literary note boosts subjective scores.",
    "glossary_terms": [
      {
        "term_hi": "दोहा",
        "term_en": "Two-Line Poetic Couplet",
        "pronunciation_hi": "दो-हा",
        "definition_hi": "दो पंक्तियों वाला हिंदी का प्रसिद्ध मात्रिक छंद (प्रथम-तृतीय चरण 13 व द्वितीय-चतुर्थ 11 मात्राएँ)।",
        "definition_en": "A classic two-line rhyming Indian verse metre (13-11-13-11 matras)."
      },
      {
        "term_hi": "दुर्ग",
        "term_en": "Fortress / Citadel",
        "pronunciation_hi": "दुर्-ग",
        "definition_hi": "किला या गढ़ (जैसे बूँदी का दुर्ग)।",
        "definition_en": "A fortified castle or stronghold (such as Bundi Fort)."
      }
    ],
    "quick_check": {
      "q_hi": "\"साँच बराबर तप नहीं\" दोहे के अनुसार ईश्वर किसके हृदय में निवास करते हैं?",
      "q_en": "According to Kabir’s couplet on truth, in whose heart does God dwell?",
      "answer_hi": "जिस व्यक्ति के हृदय में **सत्य (साँच)** निवास करता है, उसी के हृदय में ईश्वर का वास होता है।",
      "answer_en": "God dwells directly in the heart of the person who holds **truth (saanch)**."
    }
  },
  {
    "id": "nhl9-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "पाठ 10, 11 और 12 से कक्षा 9 वार्षिक परीक्षा में सर्वाधिक पूछे जाने वाले OMR व लिखित प्रश्नों का संग्रह नीचे दिया गया है।",
    "analogy_en": "Below are the highest-yield OMR and written exam questions from Lessons 10, 11, and 12.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 5 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 5 Exam Bank",
      "caption_hi": "OMR एवं 2M/5M लिखित परीक्षा हेतु उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR and 2M/5M subjective questions",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "वीर कुंभा किस राजपूत वंश और किस राज्य के निवासी थे?",
            "हाड़ा राजपूत वंश, बूँदी (राजस्थान)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which Rajput clan and homeland did Kumbha belong to?",
            "Hada Rajput clan of Bundi (Rajasthan)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "संत कबीरदास की भाषा को क्या कहा जाता है?",
            "सधुक्खड़ी (पंचमेल खिचड़ी)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What is Sant Kabirdas’s language called?",
            "Sadhukkadi (Panchmel Khichdi)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"जन्म-बाधा\" कहानी की लेखिका कौन हैं?",
            "सुधा।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who is the author of the story Janma-Badha?",
            "Sudha."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"जन्म-बाधा\" कहानी की मुख्य बालिका गुड्डी की उम्र कितनी है?",
            "12 वर्ष।"
          ],
          "cells_en": [
            "OMR (1M)",
            "How old is Guddi in the story Janma-Badha?",
            "12 years old."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "\"बुरा जो देखन मैं चला\" दोहे से कबीर क्या शिक्षा देते हैं?",
            "दूसरों में कमियाँ ढूँढ़ने के बजाय मनुष्य को अपने भीतर झाँककर अपने अवगुण सुधारने चाहिए।"
          ],
          "cells_en": [
            "Short (2M)",
            "What lesson does \"Bura jo dekhan main chala\" teach?",
            "Instead of hunting faults in others, look inward and correct your own shortcomings."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "कुंभा के आत्म बलिदान की कथा अपने शब्दों में लिखिए।",
            "राणा लाखा की प्रतिज्ञा, मिट्टी का नकली बूँदी दुर्ग, कुंभा का स्वाभिमान और प्राणों की आहुति।"
          ],
          "cells_en": [
            "Long (5M)",
            "Narrate the story of Kumbha’s self-sacrifice.",
            "Rana Lakha’s vow, clay Bundi fort, Kumbha’s honour, and heroic martyrdom."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *कबीरदास ने काम को कल पर न टालने के लिए क्यों कहा है?*\n   - **मॉडल उत्तर:** कबीरदास के अनुसार जीवन अनिश्चित और क्षणभंगुर है — पल भर में कब प्रलय या कोई बाधा आ जाए, कोई नहीं जानता। इसलिए जो काम कल करना है उसे आज और जो आज करना है उसे अभी कर लेना चाहिए।\n2. **प्रश्न (2 अंक):** *\"जन्म-बाधा\" कहानी समाज की किस बुराई पर चोट करती है?*\n   - **मॉडल उत्तर:** लेखिका सुधा की कहानी *\"जन्म-बाधा\"* समाज में व्याप्त लैंगिक भेदभाव (लड़का-लड़की में अंतर) और बालिकाओं को शिक्षा से वंचित कर घरेलू कामों में झोंक देने की कुप्रथा पर करारी चोट करती है।",
    "concept_md_en": "### Crisp 2M Model Answers\n1. **Q (2M):** *Why does Kabir warn against postponing tasks?*\n   - **Model Answer:** Because life is unpredictable and a sudden crisis (*pralay*) may strike any instant, one must do tomorrow’s task today and today’s task now.\n2. **Q (2M):** *Which social evil does \"Janma-Badha\" expose?*\n   - **Model Answer:** It exposes gender discrimination that sends boys to school while trapping daughters like Guddi in domestic labour.",
    "exam_tip_hi": "कबीर के ग्रंथ का नाम (**बीजक**) और उसके तीन भाग (**साखी, सबद, रमैनी**) याद रखें — यह हर कक्षा की हिंदी परीक्षा में पूछा जाता है।",
    "exam_tip_en": "Remember Kabir’s collection (**Bijak**) and its three parts (**Sakhi, Sabad, Ramaini**).",
    "glossary_terms": [
      {
        "term_hi": "कुप्रथा",
        "term_en": "Social Evil / Bad Custom",
        "pronunciation_hi": "कु-प्र-था",
        "definition_hi": "समाज में प्रचलित अन्यायपूर्ण व हानिकारक पुरानी परंपरा (जैसे बालिका शिक्षा पर रोक)।",
        "definition_en": "A harmful, unjust social custom such as denying schooling to girls."
      },
      {
        "term_hi": "निर्गुण भक्ति",
        "term_en": "Formless Devotion",
        "pronunciation_hi": "निर्-गुण भक्-ति",
        "definition_hi": "निराकार, सर्वव्यापी ईश्वर की उपासना (कबीर की काव्यधारा)।",
        "definition_en": "Devotion to the formless, omnipresent Divine (Kabir’s tradition)."
      }
    ],
    "quick_check": {
      "q_hi": "संत कबीरदास की रचनाओं का प्रसिद्ध संग्रह किस नाम से जाना जाता है?",
      "q_en": "By what name is the famous collection of Sant Kabirdas’s works known?",
      "answer_hi": "**बीजक** (जिसके तीन अंग हैं — साखी, सबद और रमैनी)।",
      "answer_en": "**Bijak** (comprising Sakhi, Sabad, and Ramaini)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 10: कुंभा का बलिदान",
      "fact_hi": "मेवाड़ के राणा लाखा बनाम बूँदी के हाड़ा राजपूत कुंभा | मिट्टी के नकली किले की रक्षा में प्राणोत्सर्ग।",
      "fact_en": "Rana Lakha of Mewar vs. Kumbha Hada of Bundi | Died defending even a clay replica fort."
    },
    {
      "tag": "पाठ 11: कबीर के दोहे",
      "fact_hi": "संत कबीरदास | निर्गुण ज्ञानमार्गी शाखा | भाषा: सधुक्खड़ी (पंचमेल खिचड़ी) | ग्रंथ: बीजक।",
      "fact_en": "Sant Kabirdas | Nirguna Bhakti | Language: Sadhukkadi | Anthology: Bijak."
    },
    {
      "tag": "कबीर दोहा शब्दार्थ",
      "fact_hi": "आपा = अहंकार | परलै = प्रलय | साँच = सत्य | हिरदै = हृदय | पंथी = राहगीर।",
      "fact_en": "Aapa = ego | Paralai = deluge | Saanch = truth | Hiradai = heart | Panthi = traveller."
    },
    {
      "tag": "पाठ 12: जन्म-बाधा",
      "fact_hi": "लेखिका: सुधा | मुख्य पात्र: 12 वर्षीय गुड्डी | विषय: लैंगिक भेदभाव विरोध व बालिका शिक्षा।",
      "fact_en": "Author: Sudha | Protagonist: 12-year-old Guddi | Theme: Ending gender bias & girls’ education."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"आपा\" (मन का आपा खोय) का अर्थ \"होश खोना\" या \"क्रोध\" लिख देते हैं।",
      "mistake_en": "Students write \"losing senses\" instead of \"shedding ego\" for \"aapa khoy\".",
      "fix_hi": "कबीर के दोहे में **\"मन का आपा खोय\"** का शुद्ध अर्थ **\"मन का अहंकार (घमंड) त्यागकर\"** है।",
      "fix_en": "In Kabir’s couplet, **\"aapa khoy\"** strictly means **\"shedding one’s ego/arrogance\"**."
    },
    {
      "mistake_hi": "वीर कुंभा को मेवाड़ का निवासी समझ लेना।",
      "mistake_en": "Thinking Kumbha was a native of Mewar.",
      "fix_hi": "कुंभा नौकरी मेवाड़ की सेना में करते थे, पर वे **बूँदी के हाड़ा राजपूत** थे।",
      "fix_en": "Though serving in Mewar’s army, Kumbha was a **Hada Rajput from Bundi**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "कबीर के दोहों का सप्रसंग भावार्थ (समय, वाणी, सत्य)",
      "topic_en": "Contextual Explanations of Kabir’s Couplets",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "कुंभा का आत्म बलिदान एवं जन्म-बाधा में बालिका शिक्षा",
      "topic_en": "Kumbha’s Sacrifice & Girls’ Education in Janma-Badha",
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
  'bseb-9-sil-nhi-ch5',
  2,
  'छात्र कुंभा के स्वाभिमान-बलिदान की कथा सुना सकेंगे, कबीर के दोहों का शुद्ध पाठ व भावार्थ लिख सकेंगे और "जन्म-बाधा" से बालिका शिक्षा के महत्व पर अपने विचार रख सकेंगे।',
  'Students will narrate Kumbha’s sacrifice, recite and interpret Kabir’s dohas, and articulate the value of girls’ education from Janma-Badha.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कुंभा का आत्म बलिदान (कथा वाचन) एवं कबीर के दोहों का सस्वर गायन",
    "phase_en": "Kumbha’s Story & Rhythmic Recitation of Kabir’s Couplets",
    "teacher_action_hi": "राणा लाखा व कुंभा का प्रसंग संवाद शैली में सुनाएँ। फिर कबीर के पाँच प्रमुख दोहे ब्लैकबोर्ड पर लिखकर सामूहिक लयबद्ध गायन और शब्दार्थ (आपा, परलै, साँच, पंथी) समझाएँ।",
    "teacher_action_en": "Narrate Kumbha’s stand interactively, then write 5 key dohas of Kabir on the board for choral recitation and glossary decoding.",
    "student_check_hi": "छात्रों से पूछें: बूँदी का नकली किला क्यों बना और \"आपा खोय\" का क्या अर्थ है?",
    "student_check_en": "Ask students: Why was the mock fort built, and what does \"aapa khoy\" mean?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "जन्म-बाधा पठन, लैंगिक समानता संवाद एवं 2M/5M उत्तर अभ्यास",
    "phase_en": "Janma-Badha Reading, Gender Equality Discussion & Exam Practice",
    "teacher_action_hi": "गुड्डी की कहानी पढ़कर कक्षा में चर्चा करें कि बिहार में आज बेटियाँ हर क्षेत्र में कैसे आगे बढ़ रही हैं। अंत में तीनों पाठों के 2-अंकीय व 5-अंकीय मॉडल उत्तरों का अभ्यास कराएँ।",
    "teacher_action_en": "Read Guddi’s story, discuss girls’ empowerment in modern Bihar, and practice 2M/5M written answers.",
    "student_check_hi": "प्रत्येक छात्र से कबीर के किसी एक दोहे का भावार्थ और \"जन्म-बाधा\" शीर्षक का अर्थ कॉपी में लिखवाएँ।",
    "student_check_en": "Check every student’s written explanation of one Kabir doha and the title \"Janma-Badha\"."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 10, 11 व 12 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 10, 11 & 12",
    "points_hi": [
      "पाठ 10: कुंभा का आत्म बलिदान — राणा लाखा (मेवाड़) vs वीर कुंभा (हाड़ा राजपूत, बूँदी)",
      "पाठ 11: कबीर के दोहे — निर्गुण संत, भाषा: सधुक्खड़ी, ग्रंथ: बीजक (साखी, सबद, रमैनी)",
      "शब्दार्थ: आपा = अहंकार | परलै = प्रलय | साँच = सत्य | हिरदै = हृदय | पंथी = राहगीर",
      "पाठ 12: जन्म-बाधा (लेखिका: सुधा) — 12 वर्षीय गुड्डी | संदेश: लैंगिक समानता व बालिका शिक्षा"
    ],
    "points_en": [
      "L10: Kumbha’s Sacrifice — Rana Lakha (Mewar) vs. Kumbha Hada (Bundi)",
      "L11: Kabir Ke Dohe — Nirguna saint, Sadhukkadi language, Bijak",
      "Glossary: Aapa = ego | Paralai = deluge | Saanch = truth | Panthi = traveller",
      "L12: Janma-Badha (Sudha) — 12-year-old Guddi | Message: Gender equality & girls’ education"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "दोहा-अंताक्षरी एवं अर्थ प्रतियोगिता (5-मिनट गतिविधि)",
    "title_en": "Kabir Doha Recitation & Meaning Challenge (5-Min Activity)",
    "materials_hi": "केवल कक्षा के दो समूह (कोई लागत नहीं)",
    "materials_en": "Two student teams (zero cost)",
    "steps_hi": "दल A कबीर का एक दोहा लय में सुनाए और दल B उसका 2-वाक्य भावार्थ व जीवन-संदेश बताए। अगली बारी में भूमिका बदल दें।",
    "steps_en": "Team A recites a couplet of Kabir while Team B explains its meaning and life lesson in two crisp sentences, then swap roles."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "कबीर के 4 दोहे शुद्ध वर्तनी में लिखकर याद करें और उनके शब्दार्थ लिखें।",
    "task_en": "Memorize and write 4 couplets of Kabir neatly along with key word meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "\"बूँदी का नकली किला क्यों बनवाया गया?\" (2M) तथा \"ऐसी वाणी बोलिए...\" की सप्रसंग व्याख्या (5M) लिखें।",
    "task_en": "Write the 2M answer on the mock Bundi fort and 5M explanation of \"Aisi vaani boliye\"."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"बेटी पढ़ाओ, समाज बढ़ाओ\" विषय पर गुड्डी (जन्म-बाधा) का संदर्भ देते हुए 150 शब्दों का अनुच्छेद लिखें।",
    "task_en": "Write a 150-word paragraph on educating girls referencing Guddi from Janma-Badha."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि कुंभा ने मेवाड़ के विरुद्ध विद्रोह किया था।",
    "misconception_en": "Students think Kumbha rebelled out of disloyalty to Mewar.",
    "correction_hi": "स्पष्ट करें कि कुंभा ने व्यक्तिगत स्वार्थ के लिए नहीं, बल्कि अपनी मातृभूमि बूँदी के अपमान की रक्षा हेतु स्वाभिमानपूर्वक प्राण दिए थे।",
    "correction_en": "Clarify that Kumbha acted not out of malice, but out of pure devotion to his homeland Bundi’s dignity."
  },
  {
    "misconception_hi": "छात्र \"जन्म-बाधा\" का अर्थ किसी शारीरिक बीमारी से जोड़ लेते हैं।",
    "misconception_en": "Students misinterpret \"Janma-Badha\" as a medical disability at birth.",
    "correction_hi": "बताएँ कि यहाँ \"जन्म-बाधा\" का अर्थ **लड़की के रूप में जन्म लेने पर समाज द्वारा थोपा गया भेदभाव** है।",
    "correction_en": "Explain that \"Janma-Badha\" means **social barriers imposed solely for being born a girl**."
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
    '10000026-0005-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'कुंभा व जन्म-बाधा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'कुंभा का आत्म बलिदान और जन्म-बाधा पाठ के मुख्य पात्र व लेखक याद करें।',
    'Recall key characters and authors of Kumbha Ka Atma Balidan and Janma-Badha.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 10 (कुंभा) व पाठ 12 (जन्म-बाधा) के मुख्य पात्र, स्थान व लेखिका बताएँ।",
  "front_en": "L10 (Kumbha) & L12 (Janma-Badha) — Key characters, place, and author.",
  "back_hi": "पाठ 10: मेवाड़ के राणा लाखा व बूँदी के हाड़ा वीर कुंभा (मिट्टी का नकली दुर्ग) · पाठ 12: लेखिका सुधा, पात्र 12 वर्षीय बालिका गुड्डी (लैंगिक भेदभाव विरोध)।",
  "back_en": "L10: Rana Lakha (Mewar) & Kumbha Hada (Bundi mock fort) · L12: Author Sudha, 12-year-old Guddi (girls’ education).",
  "pronunciation_hi": "हा-ड़ा राज-पूत कुं-भा · ज-न्म-बा-धा · गु-ड्डी",
  "mnemonic_hi": "ट्रिक: बूँदी का स्वाभिमान = कुंभा | बेटी की पढ़ाई = गुड्डी (सुधा)!",
  "mnemonic_en": "Tip: Bundi’s honour = Kumbha | Girl’s education = Guddi (Sudha)!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'कबीर के दोहे फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'संत कबीरदास की काव्यधारा, भाषा, ग्रंथ और प्रमुख शब्दार्थ दोहराएँ।',
    'Review Sant Kabirdas’s Bhakti stream, language, book, and key meanings.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 11: कबीरदास — शाखा, भाषा, ग्रंथ तथा आपा, साँच, परलै, पंथी के अर्थ बताएँ।",
  "front_en": "L11: Kabirdas — Stream, language, book, and meanings of aapa, saanch, paralai, panthi.",
  "back_hi": "शाखा: निर्गुण ज्ञानमार्गी · भाषा: सधुक्खड़ी (पंचमेल खिचड़ी) · ग्रंथ: बीजक · आपा = अहंकार · साँच = सत्य · परलै = प्रलय · पंथी = राहगीर।",
  "back_en": "Nirguna Bhakti · Language: Sadhukkadi · Book: Bijak · Aapa = ego · Saanch = truth · Paralai = deluge · Panthi = traveller.",
  "pronunciation_hi": "स-धुक्-ख-ड़ी · बी-जक · प-र-लै",
  "mnemonic_hi": "ट्रिक: बीजक के 3 अंग — साखी, सबद, रमैनी!",
  "mnemonic_en": "Tip: 3 parts of Bijak — Sakhi, Sabad, Ramaini!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही तथ्य या अर्थ से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'पाठ 10, 11 और 12 के मुख्य नामों व शब्दों का मिलान करें।', 'Pair historical names, literary terms, and characters from Lessons 10–12.',
    'वीर कुंभा = बूँदी का हाड़ा राजपूत, बीजक = कबीर की रचनाएँ, आपा = अहंकार, गुड्डी = जन्म-बाधा की बालिका।', 'Each match accurately links Lessons 10–12.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 10, 11 व 12 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 10, 11 & 12",
  "pairs": [
    {
      "id": "n5-m1",
      "left_hi": "वीर कुंभा",
      "left_en": "Veer Kumbha",
      "right_hi": "बूँदी के नकली दुर्ग हेतु बलिदानी हाड़ा राजपूत",
      "right_en": "Hada Rajput martyr defending Bundi’s mock fort"
    },
    {
      "id": "n5-m2",
      "left_hi": "बीजक",
      "left_en": "Bijak",
      "right_hi": "संत कबीरदास की वाणियों का संग्रह",
      "right_en": "Anthology of Sant Kabirdas’s verses"
    },
    {
      "id": "n5-m3",
      "left_hi": "आपा (कबीर दोहा)",
      "left_en": "Aapa (Kabir’s Doha)",
      "right_hi": "मन का अहंकार / घमंड",
      "right_en": "Ego / arrogance of the mind"
    },
    {
      "id": "n5-m4",
      "left_hi": "गुड्डी (12 वर्ष)",
      "left_en": "Guddi (12 years)",
      "right_hi": "जन्म-बाधा कहानी की शिक्षा-इच्छुक बालिका",
      "right_en": "Girl yearning for schooling in Janma-Badha"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'कबीर के प्रसिद्ध समय-संदेश वाले दोहे की पहली पंक्ति सजाएँ:',
    'Arrange the first line of Kabir’s famous couplet on time:',
    NULL, NULL,
    '"काल्ह करे" से शुरू करें और "सो अब" पर समाप्त करें।', 'Start with "काल्ह करे" and end with "सो अब".',
    'सही पंक्ति: "काल्ह करे सो आज कर आज करे सो अब"।', 'Exact line: "काल्ह करे सो आज कर आज करे सो अब".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समय के महत्व वाली कबीर की पंक्ति बनाएँ",
  "prompt_en": "Assemble Kabir’s verse on punctuality",
  "grammar_formula": "काल-बोधक उपवाक्य (काल्ह करे सो आज कर) + (आज करे सो अब)",
  "tokens": [
    "काल्ह",
    "करे",
    "सो",
    "आज",
    "कर",
    "आज",
    "करे",
    "सो",
    "अब"
  ],
  "distractors": [
    "परसों",
    "कभी"
  ],
  "correct_sentence": "काल्ह करे सो आज कर आज करे सो अब",
  "pronunciation_hi": "काल्ह क-रे सो आज कर आज क-रे सो अब"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'लैंगिक समानता और बालिका शिक्षा का शुद्ध वाक्य बनाएँ:',
    'Assemble the sentence expressing the core message of Janma-Badha:',
    NULL, NULL,
    '"लड़का और" से शुरू करें और "अधिकार है" पर समाप्त करें।', 'Start with "लड़का और" and finish with "अधिकार है".',
    'सही वाक्य: "लड़का और लड़की दोनों को शिक्षा का समान अधिकार है"।', 'Exact sentence: "लड़का और लड़की दोनों को शिक्षा का समान अधिकार है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जन्म-बाधा पाठ का सामाजिक संदेश जोड़ें",
  "prompt_en": "Build the social equality message of Janma-Badha",
  "grammar_formula": "संयुक्त पद (लड़का और लड़की दोनों को) + संबंध (शिक्षा का) + पूरक (समान अधिकार है)",
  "tokens": [
    "लड़का",
    "और",
    "लड़की",
    "दोनों",
    "को",
    "शिक्षा",
    "का",
    "समान",
    "अधिकार",
    "है"
  ],
  "distractors": [
    "केवल",
    "मना"
  ],
  "correct_sentence": "लड़का और लड़की दोनों को शिक्षा का समान अधिकार है",
  "pronunciation_hi": "ल-ड़-का औ-र ल-ड़-की दो-नों को शि-क्षा का स-मान अ-धि-कार है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "कबीर ने खजूर के पेड़ का उदाहरण क्यों दिया है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2/2 marks answer for "Why did Kabir cite the date-palm tree?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें छाया न मिलने, फल दूर लगने और परोपकार के अभाव का स्पष्ट उल्लेख हो।', 'Pick the answer explaining lack of shade, unreachable fruit, and true greatness through service.',
    'खजूर का पेड़ बहुत ऊँचा होकर भी राहगीर को छाया नहीं देता और फल दूर लगते हैं — ठीक वैसे ही परोपकार के बिना केवल धन/पद का बड़प्पन व्यर्थ है।', 'Connecting the date palm’s useless height to empty greatness without charity earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कबीर का खजूर दृष्टांत (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Kabir’s Date-Palm Simile (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "खजूर का पेड़ अत्यंत ऊँचा होकर भी न राहगीर को छाया देता है और न उसके फल आसानी से मिलते हैं; उसी प्रकार परोपकार के बिना व्यक्ति का केवल बड़ा होना व्यर्थ है।",
      "label_en": "Though tall, a date palm gives travellers neither shade nor easy fruit; similarly, status or wealth without helping others is meaningless."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि कबीरदास को खजूर के फल खाना बहुत अधिक पसंद था।",
      "label_en": "Because Sant Kabirdas was very fond of eating dates."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "कबीर कहते हैं कि सभी लोगों को खजूर की तरह ऊँचा और घमंडी बनना चाहिए।",
      "label_en": "Kabir advises everyone to grow tall and proud like a date palm."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "खजूर के पेड़ केवल रेगिस्तान में उगते हैं इसलिए उनका वर्णन किया गया है।",
      "label_en": "Date palms grow only in deserts, so they were mentioned."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'ऐतिहासिक पात्र पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"कुंभा का आत्म बलिदान" पाठ में वीर कुंभा किस स्थान के हाड़ा राजपूत थे?',
    'Which homeland did Hada Rajput hero Kumbha belong to?',
    $json$[{"key":"A","text_hi":"बूँदी","text_en":"Bundi"},{"key":"B","text_hi":"अजमेर","text_en":"Ajmer"},{"key":"C","text_hi":"जोधपुर","text_en":"Jodhpur"},{"key":"D","text_hi":"बीकानेर","text_en":"Bikaner"}]$json$::jsonb, 'A',
    'उसी स्थान का मिट्टी का नकली किला चित्तौड़ के बाहर बनवाया गया था।', 'The very state whose clay replica fort was built near Chittor.',
    'वीर कुंभा बूँदी के स्वाभिमानी हाड़ा राजपूत थे।', 'Kumbha was a proud Hada Rajput from Bundi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'कबीर की भाषा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'संत कबीरदास के दोहों की भाषा को हिंदी साहित्य में क्या कहा जाता है?',
    'What is the language of Sant Kabirdas’s couplets called in Hindi literature?',
    $json$[{"key":"A","text_hi":"संस्कृतनिष्ठ खड़ी बोली","text_en":"Sanskritized Khari Boli"},{"key":"B","text_hi":"सधुक्खड़ी (पंचमेल खिचड़ी)","text_en":"Sadhukkadi (Panchmel Khichdi)"},{"key":"C","text_hi":"शुद्ध मैथिली","text_en":"Pure Maithili"},{"key":"D","text_hi":"अंग्रेज़ी मिश्रित हिंदी","text_en":"English-mixed Hindi"}]$json$::jsonb, 'B',
    'अनेक प्रांतीय बोलियों के मेल से बनी साधु-संतों की भाषा।', 'The composite vernacular of wandering saints.',
    'कबीरदास की भाषा को सधुक्खड़ी या पंचमेल खिचड़ी कहा जाता है।', 'Kabir’s language is famously known as Sadhukkadi (Panchmel Khichdi).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'जन्म-बाधा लेखिका', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"जन्म-बाधा" कहानी की लेखिका कौन हैं?',
    'Who is the author of the story "Janma-Badha"?',
    $json$[{"key":"A","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"B","text_hi":"निर्मला पुतुल","text_en":"Nirmala Putul"},{"key":"C","text_hi":"सुधा","text_en":"Sudha"},{"key":"D","text_hi":"बेबी रानी","text_en":"Baby Rani"}]$json$::jsonb, 'C',
    'पाठ 12 में 12 वर्षीय बालिका गुड्डी की कथा लिखने वाली लेखिका।', 'The author of 12-year-old Guddi’s story in Lesson 12.',
    '"जन्म-बाधा" कहानी की लेखिका सुधा हैं।', 'Sudha authored the story "Janma-Badha".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'शब्दार्थ पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"ऐसी वाणी बोलिए, मन का आपा खोय" में "आपा" शब्द का क्या अर्थ है?',
    'What does "aapa" mean in Kabir’s line "Aisi vaani boliye, man ka aapa khoy"?',
    $json$[{"key":"A","text_hi":"धन-संपत्ति","text_en":"Wealth"},{"key":"B","text_hi":"समय","text_en":"Time"},{"key":"C","text_hi":"भोजन","text_en":"Food"},{"key":"D","text_hi":"अहंकार / घमंड","text_en":"Ego / arrogance"}]$json$::jsonb, 'D',
    'जिसे त्यागने पर वाणी मधुर और विनम्र बन जाती है।', 'What one must drop to speak humbly and gently.',
    'यहाँ "आपा" का अर्थ मन का अहंकार या घमंड है।', '"Aapa" refers to ego or pride.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'जन्म-बाधा पात्र', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"जन्म-बाधा" कहानी की मुख्य पात्र 12 वर्षीय बालिका का नाम क्या है?',
    'What is the name of the 12-year-old girl protagonist in "Janma-Badha"?',
    $json$[{"key":"A","text_hi":"गुड्डी","text_en":"Guddi"},{"key":"B","text_hi":"सोना","text_en":"Sona"},{"key":"C","text_hi":"लक्ष्मी","text_en":"Lakshmi"},{"key":"D","text_hi":"मीरा","text_en":"Meera"}]$json$::jsonb, 'A',
    'उसके सभी भाई स्कूल जाते थे, पर उसे घर के काम करने पड़ते थे।', 'Her brothers attended school while she was kept home for chores.',
    '"जन्म-बाधा" कहानी की मुख्य बालिका पात्र का नाम गुड्डी है।', 'The 12-year-old girl in "Janma-Badha" is named Guddi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'मेवाड़ के शासक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'बूँदी का किला जीते बिना अन्न-जल ग्रहण न करने की प्रतिज्ञा किसने की थी?',
    'Who vowed not to eat or drink until capturing the fort of Bundi?',
    $json$[{"key":"A","text_hi":"अवध के राजा ने","text_en":"The King of Awadh"},{"key":"B","text_hi":"मेवाड़ के राणा लाखा ने","text_en":"Rana Lakha of Mewar"},{"key":"C","text_hi":"राजा हर्षवर्धन ने","text_en":"Emperor Harshavardhana"},{"key":"D","text_hi":"विदर्भ के राजा ने","text_en":"The King of Vidarbha"}]$json$::jsonb, 'B',
    'चित्तौड़ (मेवाड़) के शासक जिनके मंत्रियों ने मिट्टी का नकली किला बनवाया।', 'The ruler of Mewar (Chittor) whose ministers built the clay fort.',
    'मेवाड़ के राणा लाखा ने बूँदी दुर्ग जीते बिना अन्न-जल न लेने की प्रतिज्ञा की थी।', 'Rana Lakha of Mewar made that solemn vow.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'कबीर दोहा भाव', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"बुरा जो देखन मैं चला, बुरा न मिलिया कोय" दोहे का मुख्य दार्शनिक संदेश क्या है?',
    'What is the core philosophical message of "Bura jo dekhan main chala, bura na miliya koy"?',
    $json$[{"key":"A","text_hi":"संसार में कोई बुराई नहीं है","text_en":"There is no evil in the world"},{"key":"B","text_hi":"दूसरों की हमेशा आलोचना करनी चाहिए","text_en":"One should constantly criticize others"},{"key":"C","text_hi":"दूसरों के दोष देखने से पहले आत्मनिरीक्षण कर स्वयं को सुधारें","text_en":"Examine and reform your own flaws before judging others"},{"key":"D","text_hi":"यात्रा करना व्यर्थ है","text_en":"Travelling is pointless"}]$json$::jsonb, 'C',
    '"जो दिल खोजा आपना, मुझसे बुरा न कोय" पंक्ति पर ध्यान दें।', 'Reflect on "Jo dil khoja aapna, mujhse bura na koy".',
    'कबीर कहते हैं कि दूसरों में बुराई ढूँढ़ने के बजाय अपने मन के अवगुणों को पहचानकर आत्मसुधार करना चाहिए।', 'Kabir emphasizes introspection and self-reform over fault-finding.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'संधि विच्छेद व्याकरण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'वीर कुंभा के चरित्र से जुड़े शब्द "स्वाभिमान" का शुद्ध संधि-विच्छेद क्या है?',
    'What is the exact Sandhi-Vichchhed of the word "Swabhiman"?',
    $json$[{"key":"A","text_hi":"स्वा + भिमान","text_en":"Swaa + Bhiman"},{"key":"B","text_hi":"सु + अभिमान","text_en":"Su + Abhiman"},{"key":"C","text_hi":"स्व + भिमान","text_en":"Swa + Bhiman"},{"key":"D","text_hi":"स्व + अभिमान","text_en":"Swa + Abhiman"}]$json$::jsonb, 'D',
    'दीर्घ स्वर संधि (अ + अ = आ) का सटीक नियम लागू करें।', 'Apply Dirgha Swara Sandhi (a + a = aa).',
    '"स्व + अभिमान = स्वाभिमान" (अ + अ = आ, दीर्घ स्वर संधि)।', '"Swa + Abhiman = Swabhiman" by Dirgha Swara Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'Exam Pool: कबीर का ग्रंथ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'संत कबीरदास की रचनाओं (साखी, सबद, रमैनी) के प्रामाणिक संग्रह का क्या नाम है?',
    'What is the canonical collection of Sant Kabirdas’s works called?',
    $json$[{"key":"A","text_hi":"बीजक","text_en":"Bijak"},{"key":"B","text_hi":"पदावली","text_en":"Padavali"},{"key":"C","text_hi":"कुरुक्षेत्र","text_en":"Kurukshetra"},{"key":"D","text_hi":"हिमतरंगिणी","text_en":"Himtarangini"}]$json$::jsonb, 'A',
    'इसमें साखी, सबद और रमैनी तीन भाग संकलित हैं।', 'It compiles Sakhi, Sabad, and Ramaini.',
    'कबीर की वाणियों का प्रसिद्ध संग्रह "बीजक" कहलाता है।', 'Kabir’s teachings are collected in the *Bijak*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'Exam Pool: सत्य का दोहा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'कबीरदास के अनुसार किसके बराबर कोई तप नहीं और किसके बराबर कोई पाप नहीं है?',
    'According to Kabir, nothing equals which virtue as penance and which vice as sin?',
    $json$[{"key":"A","text_hi":"धन के बराबर तप और गरीबी के बराबर पाप","text_en":"Wealth as penance, poverty as sin"},{"key":"B","text_hi":"सत्य के बराबर तप और झूठ के बराबर पाप","text_en":"Truth as penance, falsehood as sin"},{"key":"C","text_hi":"क्रोध के बराबर तप और क्षमा के बराबर पाप","text_en":"Anger as penance, forgiveness as sin"},{"key":"D","text_hi":"आलस्य के बराबर तप और परिश्रम के बराबर पाप","text_en":"Laziness as penance, work as sin"}]$json$::jsonb, 'B',
    '"साँच बराबर तप नहीं, झूठ बराबर पाप" पंक्ति याद करें।', 'Recall "Saanch barabar tap nahin, jhooth barabar paap".',
    'कबीर के अनुसार सत्य (साँच) से बड़ा कोई तप नहीं और झूठ से बड़ा कोई पाप नहीं।', 'Kabir declares truth the supreme penance and falsehood the greatest sin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'Exam Pool: नकली किला निर्माण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'मेवाड़ के मंत्रियों ने राणा की प्रतिज्ञा पूरी करने के लिए बूँदी का नकली किला किस चीज़ से बनवाया था?',
    'What material did Mewar’s ministers use to build the mock fort of Bundi?',
    $json$[{"key":"A","text_hi":"सोने और चाँदी से","text_en":"Gold and silver"},{"key":"B","text_hi":"लोहे की चादरों से","text_en":"Iron sheets"},{"key":"C","text_hi":"मिट्टी से","text_en":"Clay / mud"},{"key":"D","text_hi":"संगमरमर के पत्थरों से","text_en":"Marble blocks"}]$json$::jsonb, 'C',
    'जिसे तुरंत तैयार कर आसानी से गिराया जा सके।', 'Material quickly shaped so it could be symbolically demolished.',
    'मंत्रियों ने चित्तौड़ के बाहर मिट्टी का नकली बूँदी दुर्ग बनवाया था।', 'The mock fort of Bundi was built out of clay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'Exam Pool: जन्म-बाधा मूल विषय', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'लेखिका सुधा की कहानी "जन्म-बाधा" मुख्य रूप से किस सामाजिक समस्या को उजागर करती है?',
    'Which major social issue does Sudha’s story "Janma-Badha" primarily highlight?',
    $json$[{"key":"A","text_hi":"यातायात की समस्या","text_en":"Traffic congestion"},{"key":"B","text_hi":"विदेश व्यापार का संकट","text_en":"Foreign trade crisis"},{"key":"C","text_hi":"बाढ़ और सूखे की आपदा","text_en":"Floods and drought"},{"key":"D","text_hi":"लैंगिक भेदभाव और बालिकाओं को शिक्षा से वंचित रखना","text_en":"Gender discrimination and denying girls education"}]$json$::jsonb, 'D',
    '12 वर्षीय गुड्डी के स्कूल न जा पाने का मूल कारण सोचें।', 'Recall the root cause keeping 12-year-old Guddi out of school.',
    '"जन्म-बाधा" लैंगिक असमानता और बेटियों को शिक्षा से वंचित करने की सामाजिक समस्या को उजागर करती है।', 'The story confronts gender discrimination and denial of schooling to girls.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"जन्म-बाधा" शीर्षक की सार्थकता स्पष्ट करते हुए बताइए कि गुड्डी के साथ घर में कैसा व्यवहार होता था?',
    'Explain the significance of the title "Janma-Badha" and describe how Guddi was treated at home.',
    NULL, NULL,
    'लड़का-लड़की भेदभाव (भाई स्कूल जाते, गुड्डी घरेलू काम करती) और शीर्षक का सीधा अर्थ लिखें।', 'Contrast her brothers’ schooling with Guddi’s chores and link directly to the title.',
    NULL, NULL,
    'लेखिका **सुधा** की कहानी *"जन्म-बाधा"* का शीर्षक अत्यंत सार्थक है:
1. **घर में भेदभाव:** 12 वर्षीय गुड्डी के सभी भाई स्कूल पढ़ने जाते हैं, जबकि उसे केवल लड़की होने के कारण चूल्हा-चौका, सफाई और छोटे बच्चों की देखभाल में लगा दिया जाता है।
2. **शीर्षक का अर्थ:** गुड्डी की पढ़ाई की राह में उसकी अयोग्यता नहीं, बल्कि **लड़की के रूप में उसका जन्म** ही समाज द्वारा सबसे बड़ी बाधा बना दिया गया है — इसलिए यह शीर्षक पूर्णतः सटीक है।', 'The title of **Sudha’s** story *"Janma-Badha"* is deeply meaningful:
1. **Discrimination at Home:** While 12-year-old Guddi’s brothers attend school freely, she is confined to cooking, cleaning, and childcare.
2. **Meaning of the Title:** Her barrier to education is not lack of talent, but **being born a girl** in a biased household—making *Janma-Badha* (Barrier of Birth) completely apt.',
    $json$[{"cue_hi":"भाई स्कूल जाते, 12 वर्षीय गुड्डी घरेलू काम करती","cue_en":"Brothers attend school, 12-year-old Guddi does chores"},{"cue_hi":"लड़की के रूप में जन्म ही शिक्षा में बाधा (शीर्षक अर्थ)","cue_en":"Being born a girl turned into a barrier to schooling"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"गुड्डी व उसके भाइयों के बीच घरेलू भेदभाव का वर्णन","criterion_en":"Describing the discriminatory treatment between Guddi and her brothers"},{"step_no":2,"marks":1,"criterion_hi":"\"जन्म-बाधा\" शीर्षक के सटीक अर्थ की व्याख्या","criterion_en":"Explaining the exact significance of the title Janma-Badha"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0005-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch5', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'कुंभा का आत्म बलिदान की कथा का वर्णन करते हुए स्पष्ट कीजिए कि इस पाठ से हमें मातृभूमि के सम्मान के विषय में क्या प्रेरणा मिलती है।',
    'Narrate the story of "Kumbha Ka Atma Balidan" and explain what it inspires regarding the honour of one’s motherland.',
    NULL, NULL,
    'चार चरणों में लिखें: राणा लाखा की प्रतिज्ञा, मिट्टी का नकली दुर्ग, कुंभा का संकल्प व वीरगति, और प्रेरणादायक निष्कर्ष।', 'Write in 4 steps: Rana Lakha’s vow, mock clay fort, Kumbha’s stand & martyrdom, and patriotic conclusion.',
    NULL, NULL,
    '**"कुंभा का आत्म बलिदान"** राजस्थान के इतिहास से ली गई स्वाभिमान और देशभक्ति की अमर गाथा है।
1. **राणा लाखा की प्रतिज्ञा:** बूँदी के हाड़ा राजपूतों से युद्ध में पराजित होने के बाद मेवाड़ के राणा लाखा ने प्रण किया कि जब तक बूँदी दुर्ग को जीतकर मिट्टी में न मिला दूँ, अन्न-जल ग्रहण नहीं करूँगा।
2. **नकली बूँदी दुर्ग का निर्माण:** राणा का स्वास्थ्य बिगड़ता देख मंत्रियों ने चित्तौड़ के बाहर मिट्टी का नकली बूँदी दुर्ग बनवाया ताकि राणा उसे जीतकर अपनी प्रतिज्ञा पूर्ण कर सकें।
3. **कुंभा का अडिग संकल्प एवं बलिदान:** मेवाड़ की सेना में ही सेवारत बूँदी निवासी **वीर कुंभा हाड़ा** को जब यह ज्ञात हुआ, तो उन्होंने कहा कि नकली किला भी मेरी मातृभूमि बूँदी का प्रतीक है। उन्होंने अपने मुट्ठी भर हाड़ा साथियों के साथ नकली किले की रक्षा करते हुए असली युद्ध लड़ा और वीरगति प्राप्त की। स्वयं राणा लाखा उनके देशप्रेम के आगे नतमस्तक हो गए।
4. **प्रेरणा:** यह कथा हमें सिखाती है कि सच्चा देशभक्त अपनी मातृभूमि के छोटे-से प्रतीक का भी अपमान सहन नहीं करता और राष्ट्र का सम्मान प्राणों से भी अधिक प्रिय होता है।', '**"Kumbha Ka Atma Balidan"** is an immortal Rajput saga of patriotic honour.
1. **Rana Lakha’s Vow:** Defeated by Bundi’s Hada Rajputs, Mewar’s Rana Lakha vowed not to eat or drink until Bundi fort fell.
2. **The Clay Replica:** Worried for the king’s health, ministers erected a clay replica of Bundi fort near Chittor for a symbolic victory.
3. **Kumbha’s Sacrifice:** Serving in Mewar’s army, Bundi-born **Kumbha Hada** declared that even a clay fort symbolized his homeland. Defending it heroically with a handful of comrades, he laid down his life, moving even Rana Lakha to bow in reverence.
4. **Inspiration:** The story teaches that a true patriot protects even the smallest symbol of the motherland, valuing national dignity above life itself.',
    $json$[{"cue_hi":"राणा लाखा की हार व अन्न-जल त्याग की प्रतिज्ञा","cue_en":"Rana Lakha’s defeat and fasting vow"},{"cue_hi":"मंत्रियों द्वारा मिट्टी का नकली बूँदी दुर्ग निर्माण","cue_en":"Ministers’ clay replica of Bundi fort"},{"cue_hi":"कुंभा हाड़ा का स्वाभिमान युद्ध व वीरगति","cue_en":"Kumbha Hada’s real battle and martyrdom"},{"cue_hi":"संदेश: मातृभूमि का सम्मान प्राणों से श्रेष्ठ","cue_en":"Message: Homeland’s honour above life"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मेवाड़ के राणा लाखा की प्रतिज्ञा की पृष्ठभूमि","criterion_en":"Background of Rana Lakha’s vow"},{"step_no":2,"marks":1,"criterion_hi":"मिट्टी के नकली बूँदी दुर्ग के निर्माण का कारण","criterion_en":"Reason for constructing the clay mock fort"},{"step_no":3,"marks":2,"criterion_hi":"वीर कुंभा का स्वाभिमानपूर्ण प्रतिरोध, बलिदान व राणा का नतमस्तक होना","criterion_en":"Kumbha’s brave resistance, martyrdom, and Rana’s respect"},{"step_no":4,"marks":1,"criterion_hi":"मातृभूमि के सम्मान की प्रेरणा का स्पष्ट निष्कर्ष","criterion_en":"Concluding patriotic lesson"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-9-SIL-NHI-CH6 — Shakti Aur Kshama (Dinkar), Himshuk (Shankar) & Aise-Aise (Vishnu Prabhakar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: शक्ति और क्षमा, हिमशुक एवं ऐसे-ऐसे (पाठ 13–15)",
  "title_en": "30-Second Mindmap: Shakti Aur Kshama, Himshuk & Aise-Aise (Lessons 13–15)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-6-root",
    "label_hi": "शक्ति-क्षमा, विवेकपूर्ण न्याय व बाल-हास्य",
    "label_en": "Power & Mercy, Wise Justice & Playful Satire",
    "subtitle_hi": "किसलय भाग-2, पाठ 13–15 · दिनकर · शंकर · विष्णु प्रभाकर",
    "subtitle_en": "Kislay Part-2, Ch 13–15 · Dinkar · Shankar · Vishnu Prabhakar"
  },
  "branches": [
    {
      "id": "nhl9-6-b1",
      "label_hi": "1. शक्ति और क्षमा — दिनकर (पाठ 13)",
      "label_en": "1. Shakti Aur Kshama — Dinkar (L13)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl9-6-b1a",
          "label_hi": "कवि: राष्ट्रकवि रामधारी सिंह दिनकर (सिमरिया, बेगूसराय — बिहार)",
          "label_en": "Poet: Rashtrakavi Dinkar (Simaria, Begusarai — Bihar)"
        },
        {
          "id": "nhl9-6-b1b",
          "label_hi": "स्रोत: कुरुक्षेत्र | क्षमा उसी भुजंग को शोभती जिसके पास गरल (विष) हो",
          "label_en": "Source: Kurukshetra | Forgiveness suits only the serpent with venom"
        }
      ]
    },
    {
      "id": "nhl9-6-b2",
      "label_hi": "2. श्रीराम व समुद्र का दृष्टांत",
      "label_en": "2. Lord Rama & The Ocean Episode",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-6-b2a",
          "label_hi": "तीन दिन अनुनय-विनय पर भी समुद्र ने मार्ग नहीं दिया",
          "label_en": "Three days of humble prayer failed to move the ocean"
        },
        {
          "id": "nhl9-6-b2b",
          "label_hi": "अग्निबाण तानते ही समुद्र चरणों में आ गिरा — शक्ति बिना विनय व्यर्थ",
          "label_en": "Once Rama raised his fiery arrow, the ocean surrendered immediately"
        }
      ]
    },
    {
      "id": "nhl9-6-b3",
      "label_hi": "3. हिमशुक — शंकर (पाठ 14)",
      "label_en": "3. Himshuk — Shankar (Lesson 14)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-6-b3a",
          "label_hi": "अवध के राजा द्वारा तीन राजकुमारों की न्याय-परीक्षा",
          "label_en": "King of Awadh testing his three princes on justice"
        },
        {
          "id": "nhl9-6-b3b",
          "label_hi": "विदर्भ के तोते हिमशुक की कथा: बिना जाँच दंड देना घोर अन्याय",
          "label_en": "Vidarbha’s wise parrot Himshuk: never punish without full proof"
        }
      ]
    },
    {
      "id": "nhl9-6-b4",
      "label_hi": "4. ऐसे-ऐसे — विष्णु प्रभाकर (पाठ 15)",
      "label_en": "4. Aise-Aise — Vishnu Prabhakar (L15)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-6-b4a",
          "label_hi": "विधा: एकांकी | पात्र: मोहन (कक्षा 3), माँ, पिता, दीनानाथ, वैद्य, डॉक्टर",
          "label_en": "Genre: One-act play | Mohan (Class 3), parents, Dinanath, Vaidya, Doctor"
        },
        {
          "id": "nhl9-6-b4b",
          "label_hi": "मास्टर जी ने असली रोग (होमवर्क का डर) पकड़ा और 2 दिन की छुट्टी दी",
          "label_en": "Masterji caught the real ailment (unfinished homework) & gave 2 days"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-6-sec1",
    "order": 1,
    "heading_hi": "1. शक्ति और क्षमा (राष्ट्रकवि दिनकर): मूल काव्यांश एवं ओजस्वी भावार्थ",
    "heading_en": "1. Shakti Aur Kshama (Rashtrakavi Dinkar): Original Stanzas & Meaning",
    "analogy_hi": "बिहार की धरती **सिमरिया (बेगूसराय)** में जन्मे राष्ट्रकवि **रामधारी सिंह दिनकर** एक सीधी-सच्ची बात समझाते हैं — यदि किसी के पास कोई ताक़त न हो और वह कहे \"मैंने तुम्हें माफ़ किया\", तो दुनिया उस पर हँसती है; पर जब एक शक्तिशाली व्यक्ति किसी को क्षमा करता है, तब सारा संसार उसका सम्मान करता है!",
    "analogy_en": "Born in Simaria (Begusarai, Bihar), Rashtrakavi Dinkar teaches a clear truth: when the powerless claim to forgive, the world laughs at their weakness; when the strong choose mercy, the whole world bows in respect.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "शक्ति और क्षमा (दिनकर) — कविता के तीन ऐतिहासिक प्रमाण",
      "title_en": "Shakti Aur Kshama (Dinkar) — Three Classical Proofs in the Poem",
      "caption_hi": "कुरुक्षेत्र में भीष्म पितामह द्वारा युधिष्ठिर को दिया गया कालजयी संदेश",
      "caption_en": "Bhishma’s timeless counsel to Yudhishthira from Kurukshetra",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 222,
          "rx": 14,
          "fill": "#FEF2F2",
          "stroke": "#FCA5A5",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 170,
          "y": 26,
          "width": 300,
          "height": 36,
          "rx": 10,
          "fill": "#991B1B",
          "stroke": "#7F1D1D",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 49,
          "text_hi": "शक्ति बिना क्षमा कायरता है (दिनकर)",
          "text_en": "Mercy Without Strength Is Weakness",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 28,
          "y": 80,
          "width": 184,
          "height": 136,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 120,
          "y": 106,
          "text_hi": "1. पांडव व कौरव प्रसंग",
          "text_en": "1. Pandavas & Kauravas",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 120,
          "y": 134,
          "text_hi": "क्षमा-दया-तप-त्याग से भी",
          "text_en": "Patience and mercy failed",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 120,
          "y": 156,
          "text_hi": "दुर्योधन नहीं माना; उसने",
          "text_en": "to soften Duryodhana;",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 120,
          "y": 178,
          "text_hi": "विनम्रता को कायरता समझा।",
          "text_en": "he mistook it for cowardice.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 228,
          "y": 80,
          "width": 184,
          "height": 136,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 106,
          "text_hi": "2. विषधर भुजंग का उदाहरण",
          "text_en": "2. Venomous Serpent",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 134,
          "text_hi": "क्षमा उसी साँप को शोभती",
          "text_en": "Forgiveness suits only",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 156,
          "text_hi": "जिसके पास गरल (विष) हो;",
          "text_en": "the snake with venom;",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 178,
          "text_hi": "दंतहीन साँप की क्षमा व्यर्थ।",
          "text_en": "toothless mercy means nothing.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 428,
          "y": 80,
          "width": 184,
          "height": 136,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 520,
          "y": 106,
          "text_hi": "3. श्रीराम व समुद्र प्रसंग",
          "text_en": "3. Rama & The Ocean",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 520,
          "y": 134,
          "text_hi": "3 दिन अनुनय पर मार्ग न मिला;",
          "text_en": "3 days of prayer failed;",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 520,
          "y": 156,
          "text_hi": "अग्निबाण चढ़ाते ही समुद्र",
          "text_en": "raising his fiery arrow made",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 520,
          "y": 178,
          "text_hi": "स्वयं चरणों में नतमस्तक हुआ।",
          "text_en": "the ocean bow immediately.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय — राष्ट्रकवि रामधारी सिंह \"दिनकर\" (बिहार गौरव)\n- **जन्म:** 23 सितंबर 1908, **सिमरिया गाँव (बेगूसराय जिला, बिहार)**; **निधन:** 24 अप्रैल 1974।\n- **प्रमुख रचनाएँ:** *कुरुक्षेत्र*, *रश्मिरथी*, *उर्वशी* (ज्ञानपीठ पुरस्कार), *संस्कृति के चार अध्याय* (साहित्य अकादमी पुरस्कार), *हुंकार*।\n\n### प्रमुख काव्यांश एवं सरल भावार्थ (*कुरुक्षेत्र* से संकलित)\n1. **दंतहीन बनाम विषधर भुजंग:**\n   > *\"क्षमा शोभती उस भुजंग को जिसके पास गरल हो।*\n   > *उसको क्या जो दंतहीन, विषरहित, विनीत, सरल हो॥\"*\n   - **भावार्थ:** क्षमा और सहनशीलता उसी साँप (भुजंग) को शोभा देती है जिसके भीतर विष (गरल) अर्थात् पराक्रम हो। जो साँप बिना दाँत और बिना ज़हर वाला हो, उसकी विनम्रता और क्षमा का कोई मूल्य नहीं होता — दुनिया उसे उसकी मजबूरी मानती है।\n2. **श्रीराम और समुद्र का उदाहरण:**\n   > *\"तीन दिवस तक पंथ माँगते रघुपति सिंधु किनारे।*\n   > *बैठे पढ़ते रहे छंद अनुनय के प्यारे-प्यारे॥\"*\n   - **भावार्थ:** भगवान श्रीराम तीन दिनों तक समुद्र के किनारे बैठकर अत्यंत विनम्रता से लंका जाने का मार्ग माँगते रहे, किंतु समुद्र नहीं पसीजा। जब चौथे दिन श्रीराम ने क्रोधित होकर धनुष पर अग्निबाण चढ़ाया, तब समुद्र स्वयं देह धरकर उनके चरणों में आ गिरा।\n3. **निष्कर्ष संदेश:** *\"सच पूछो तो शर में ही बसती है दीप्ति विनय की, संधि-वचन संपूज्य उसी का जिसमें शक्ति विजय की।\"* — अर्थात् संसार उसी के शांति-प्रस्ताव का सम्मान करता है जिसमें विजय प्राप्त करने की शक्ति हो।",
    "concept_md_en": "### Poet — Rashtrakavi Ramdhari Singh \"Dinkar\" (Pride of Bihar)\n- Born 23 September 1908 in **Simaria, Begusarai (Bihar)**; Jnanpith (*Urvashi*) and Sahitya Akademi awardee.\n\n### Core Stanzas & Meaning (from *Kurukshetra*)\n- Forgiveness adorns only the serpent (*bhujang*) possessing venom (*garal*); a toothless, venomless snake’s meekness earns no respect.\n- Lord Rama prayed humbly beside the ocean for three days with no reply; the moment he raised his fiery arrow (*agnibaan*), the ocean surrendered.\n- **Conclusion:** Peace proposals and humility carry true dignity only when backed by the power to triumph.",
    "exam_tip_hi": "OMR में बार-बार पूछे जाने वाले 4 बिंदु: दिनकर का जन्मस्थान (**सिमरिया, बेगूसराय**), *\"भुजंग\"* का अर्थ (**साँप**), *\"गरल\"* का अर्थ (**विष/ज़हर**), और श्रीराम ने समुद्र से कितने दिन मार्ग माँगा (**तीन दिवस**)।",
    "exam_tip_en": "Remember 4 sure-shot OMR points: birthplace (**Simaria, Begusarai**), *bhujang* (**serpent**), *garal* (**venom**), and Rama’s wait (**3 days**).",
    "glossary_terms": [
      {
        "term_hi": "भुजंग",
        "term_en": "Serpent / Snake",
        "pronunciation_hi": "भु-जंग",
        "definition_hi": "साँप या सर्प (कविता में शक्तिशाली पुरुष का प्रतीक)।",
        "definition_en": "Serpent or snake (symbolizing a capable, powerful person)."
      },
      {
        "term_hi": "गरल",
        "term_en": "Venom / Poison",
        "pronunciation_hi": "ग-रल",
        "definition_hi": "विष या ज़हर (कविता में सामर्थ्य व पराक्रम का प्रतीक)।",
        "definition_en": "Poison or venom (symbolizing strength and capability)."
      },
      {
        "term_hi": "अनुनय",
        "term_en": "Humble Entreaty",
        "pronunciation_hi": "अ-नु-नय",
        "definition_hi": "विनम्र प्रार्थना या विनती।",
        "definition_en": "Humble supplication or respectful request."
      }
    ],
    "quick_check": {
      "q_hi": "कवि दिनकर के अनुसार किस प्रकार के भुजंग को क्षमा शोभा देती है?",
      "q_en": "According to Dinkar, which kind of serpent does forgiveness suit?",
      "answer_hi": "उसी भुजंग (साँप) को क्षमा शोभा देती है **जिसके पास गरल (विष / शक्ति)** हो, न कि दंतहीन और विषरहित साँप को।",
      "answer_en": "Only the serpent **that possesses venom (garal / strength)**, never a toothless, powerless one."
    }
  },
  {
    "id": "nhl9-6-sec2",
    "order": 2,
    "heading_hi": "2. हिमशुक (शंकर): अवध के तीन राजकुमार और बुद्धिमान तोते की न्याय-कथा",
    "heading_en": "2. Himshuk (Shankar): Three Princes of Awadh & The Wise Parrot’s Justice Tale",
    "analogy_hi": "कई बार स्कूल या घर में किसी की एकतरफा शिकायत सुनकर बिना पूरी बात जाने किसी निर्दोष बच्चे को डाँट पड़ जाती है, और बाद में सच पता चलने पर बहुत दुख होता है। लेखक **शंकर** की कहानी **\"हिमशुक\"** सिखाती है कि सच्चा न्याय हमेशा **ठंडे दिमाग और पक्के प्रमाण** के बाद ही किया जाना चाहिए।",
    "analogy_en": "Scolding an innocent student on a one-sided complaint without checking facts leads to deep regret. Shankar’s tale \"Himshuk\" teaches that true justice demands calm inquiry and solid proof.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "हिमशुक कहानी — न्याय-परीक्षा और बिना जाँच दंड का दुष्परिणाम",
      "title_en": "Himshuk Story — The Royal Justice Test & Danger of Hasty Punishment",
      "caption_hi": "तीसरे राजकुमार द्वारा सुनाई गई विदर्भ के राजा व तोते हिमशुक की कथा",
      "caption_en": "The third prince’s parable of Vidarbha’s king and faithful parrot Himshuk",
      "direction": "TB",
      "steps": [
        {
          "id": "hm1",
          "label_hi": "1. अवध के राजा की उत्तराधिकार परीक्षा",
          "label_en": "1. King of Awadh’s Succession Test",
          "detail_hi": "राजा ने तीनों राजकुमारों से पूछा: किसी अपराधी को दंड देते समय किन नियमों का पालन हो?",
          "detail_en": "The king asked his three sons what rules must govern punishing an offender.",
          "accent": "indigo"
        },
        {
          "id": "hm2",
          "label_hi": "2. तीसरे राजकुमार की \"हिमशुक\" कथा",
          "label_en": "2. Third Prince’s Parable of Himshuk",
          "detail_hi": "विदर्भ के राजा का वफादार तोता हिमशुक अपने माता-पिता के लिए अमृतफल लाकर राजा को भेंट करता है",
          "detail_en": "Vidarbha’s loyal parrot Himshuk brings a rejuvenating fruit for the king; a snake’s venom secretly touches it",
          "accent": "amber"
        },
        {
          "id": "hm3",
          "label_hi": "3. बिना जाँच क्रोध में निर्दोष का वध",
          "label_en": "3. Blind Anger Kills the Innocent Parrot",
          "detail_hi": "विषैले फल से कौए की मृत्यु देख राजा ने बिना सत्य जाने क्रोध में वफादार हिमशुक को मार डाला",
          "detail_en": "Seeing a crow die from the poisoned fruit, the enraged king kills loyal Himshuk without investigation",
          "accent": "slate"
        },
        {
          "id": "hm4",
          "label_hi": "4. पश्चाताप व सच्चे न्याय का सिद्धांत",
          "label_en": "4. Remorse & Principle of True Justice",
          "detail_hi": "सत्य ज्ञात होने पर राजा पछताया — निष्कर्ष: बिना पूर्ण प्रमाण के दंड देना महापाप है",
          "detail_en": "Truth revealed too late — moral: never punish without thorough verification",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "hm1",
          "to": "hm2",
          "label_hi": "विवेकपूर्ण उत्तर",
          "label_en": "Wise response"
        },
        {
          "from": "hm2",
          "to": "hm3",
          "label_hi": "अविवेक व क्रोध",
          "label_en": "Hasty wrath"
        },
        {
          "from": "hm3",
          "to": "hm4",
          "label_hi": "न्याय की सीख",
          "label_en": "Lesson of justice"
        }
      ]
    },
    "concept_md_hi": "### कहानी का सारांश (लेखक: शंकर)\n- **कथा की शुरुआत:** **अवध के राजा** अपने तीनों राजकुमारों में से योग्यतम उत्तराधिकारी चुनने के लिए परीक्षा लेते हैं कि किसी दोषी को दंड देते समय शासक को किन बातों का ध्यान रखना चाहिए।\n- **तीसरे राजकुमार की बुद्धिमत्ता:** पहले दो राजकुमारों की तुलना में तीसरे राजकुमार ने एक मार्मिक कथा सुनाई — **विदर्भ के राजा** और उसके अत्यंत बुद्धिमान, वफादार तोते **हिमशुक** की कथा।\n- **हिमशुक की घटना:** हिमशुक एक बार उड़कर हिमालय से एक दुर्लभ फल ले आया, जो वृद्ध को युवा बना देता था। संयोगवश मार्ग में विश्राम करते समय एक विषधर साँप का विष उस फल में लग गया, जिसका पता हिमशुक को नहीं था। राजा ने परीक्षण हेतु फल का एक टुकड़ा कौए को खिलाया और कौआ तुरंत मर गया। क्रोध से अंधे राजा ने बिना पूरी जांच किए हिमशुक को विश्वासघाती समझकर मार डाला। बाद में जब फल के बीज से उगे वृक्ष के फल खाकर एक वृद्ध दंपती युवा हो गए, तब राजा को हिमशुक की निर्दोषता और वफादारी का सत्य पता चला, पर तब तक बहुत देर हो चुकी थी।\n- **केंद्रीय शिक्षा:** किसी भी व्यक्ति को **बिना पूरी छानबीन और ठोस प्रमाण के दोषी नहीं ठहराना चाहिए**; क्रोध और जल्दबाज़ी में किया गया निर्णय निर्दोष के प्राण ले सकता है।",
    "concept_md_en": "### Story Summary (Author: Shankar)\n- To choose his worthiest heir, the **King of Awadh** asks his three princes how a ruler should punish offenders.\n- The **third prince** narrates the tragedy of **Vidarbha’s king** and his devoted parrot **Himshuk**, who brought a miraculous rejuvenating fruit unknowingly tainted by a passing serpent’s venom. When a crow died testing it, the king slew loyal Himshuk in blind fury—discovering his innocence only when a tree sprouted from that seed restored youth to an elderly couple.\n- **Moral:** Never pass judgment or punishment in anger without full investigation and evidence.",
    "exam_tip_hi": "याद रखें: **परीक्षा लेने वाले राजा = अवध के राजा**, **तोते हिमशुक के स्वामी = विदर्भ के राजा**, और **लेखक = शंकर**। इन दोनों राज्यों (अवध व विदर्भ) को उलटें नहीं!",
    "exam_tip_en": "Keep both kingdoms clear: **Awadh** (king testing his 3 princes) vs. **Vidarbha** (king who owned parrot Himshuk); author = **Shankar**.",
    "glossary_terms": [
      {
        "term_hi": "हिमशुक",
        "term_en": "Snow-Parrot (Himshuk)",
        "pronunciation_hi": "हि-म-शुक",
        "definition_hi": "हिमालय के क्षेत्र का बुद्धिमान व वफादार तोता (\"शुक\" = तोता)।",
        "definition_en": "Wise, loyal Himalayan parrot (\"shuk\" means parrot)."
      },
      {
        "term_hi": "विवेक",
        "term_en": "Discernment / Sound Judgment",
        "pronunciation_hi": "वि-वेक",
        "definition_hi": "सत्य और असत्य, उचित और अनुचित का निष्पक्ष विचार करने की बुद्धि।",
        "definition_en": "Calm wisdom to distinguish truth from falsehood before acting."
      }
    ],
    "quick_check": {
      "q_hi": "कहानी \"हिमशुक\" में तीसरे राजकुमार ने न्याय का कौन-सा प्रमुख सिद्धांत बताया?",
      "q_en": "Which key principle of justice did the third prince illustrate in \"Himshuk\"?",
      "answer_hi": "**बिना पूरी जाँच-पड़ताल और पक्के प्रमाण के क्रोध में आकर किसी को दंड नहीं देना चाहिए**, वरना किसी निर्दोष की जान जा सकती है।",
      "answer_en": "**Never punish anyone in anger without thorough investigation and proof**, lest an innocent suffer."
    }
  },
  {
    "id": "nhl9-6-sec3",
    "order": 3,
    "heading_hi": "3. ऐसे-ऐसे (विष्णु प्रभाकर): बाल-मनोविज्ञान पर आधारित हास्य एकांकी",
    "heading_en": "3. Aise-Aise (Vishnu Prabhakar): Comic One-Act Play on Child Psychology",
    "analogy_hi": "अक्सर गर्मी की लंबी छुट्टियाँ खत्म होने के बाद स्कूल खुलने से एक रात पहले कई बच्चों को याद आता है कि उनका होमवर्क तो अधूरा रह गया — और अचानक \"पेट में अजीब-सा दर्द\" शुरू हो जाता है! प्रसिद्ध नाटककार **विष्णु प्रभाकर** ने इसी बाल-मनोविज्ञान पर **\"ऐसे-ऐसे\"** एकांकी लिखा है।",
    "analogy_en": "On the night before school reopens after long holidays, unfinished homework often triggers a sudden \"mysterious stomach-ache\"! Playwright Vishnu Prabhakar turns this universal childhood trick into the hilarious one-act play \"Aise-Aise\".",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "एकांकी \"ऐसे-ऐसे\" (विष्णु प्रभाकर) — प्रमुख पात्र और उनकी हास्यास्पद प्रतिक्रिया",
      "title_en": "One-Act Play \"Aise-Aise\" — Characters & Their Hilarious Reactions",
      "caption_hi": "मोहन के एक बहाने ने पूरे घर और मोहल्ले को कैसे परेशान कर दिया",
      "caption_en": "How Mohan’s single excuse threw his household and neighbourhood into chaos",
      "headers_hi": [
        "पात्र का नाम",
        "भूमिका",
        "मोहन के \"ऐसे-ऐसे\" पर प्रतिक्रिया"
      ],
      "headers_en": [
        "Character",
        "Role",
        "Reaction to Mohan’s \"Aise-Aise\""
      ],
      "rows": [
        {
          "cells_hi": [
            "मोहन (8–9 वर्ष)",
            "तीसरी कक्षा का छात्र",
            "स्कूल का गृहकार्य न करने के डर से पेट में \"ऐसे-ऐसे\" होने का नाटक करता है।"
          ],
          "cells_en": [
            "Mohan (8–9 yrs)",
            "Class 3 student",
            "Fakes a vague \"aise-aise\" stomach-ache to dodge unfinished school homework."
          ]
        },
        {
          "cells_hi": [
            "माँ और पिताजी",
            "मोहन के चिंतित माता-पिता",
            "माँ हींग-चूर्ण-पिपरमेंट देती हैं; पिताजी दफ्तर से लौटकर डॉक्टर व वैद्य बुलाते हैं।"
          ],
          "cells_en": [
            "Mother & Father",
            "Anxious parents",
            "Mother tries home remedies; father rushes to summon both Vaidya and Doctor."
          ]
        },
        {
          "cells_hi": [
            "पड़ोसी दीनानाथ",
            "खबर फैलाने वाले पड़ोसी",
            "मोहल्ले में नई बीमारी की चर्चा करते हैं और वैद्य जी को बुला लाते हैं।"
          ],
          "cells_en": [
            "Dinanath",
            "Neighbour",
            "Spreads alarm about a \"new disease\" and fetches the Vaidya."
          ]
        },
        {
          "cells_hi": [
            "वैद्य जी व डॉक्टर साहब",
            "पारंपरिक वैद्य व एलोपैथिक डॉक्टर",
            "वैद्य जी वात-प्रकोप की पुड़िया देते हैं; डॉक्टर बदहजमी-कब्ज बताकर दवा लिखते हैं।"
          ],
          "cells_en": [
            "Vaidya & Doctor",
            "Healer & Physician",
            "Vaidya diagnoses wind imbalance; Doctor diagnoses indigestion and prescribes pills."
          ]
        },
        {
          "cells_hi": [
            "मास्टर जी",
            "मोहन के समझदार शिक्षक",
            "तुरंत असली रोग (\"काम न करने का डर\") पहचानते हैं और 2 दिन की छुट्टी देकर मोहन को चंगा कर देते हैं।"
          ],
          "cells_en": [
            "Masterji",
            "Mohan’s wise teacher",
            "Instantly spots the true ailment (unfinished homework) and cures him by granting 2 extra days!"
          ]
        }
      ]
    },
    "concept_md_hi": "### एकांकी परिचय — विष्णु प्रभाकर\n- **जन्म:** 21 जून 1912 (मीरानपुर, मुजफ्फरनगर, उ.प्र.); प्रसिद्ध उपन्यासकार, कहानीकार व नाटककार (*आवारा मसीहा*, *अर्धनारीश्वर*)।\n- **विधा:** **एकांकी** (एक अंक वाला संक्षिप्त एवं रोचक नाटक)।\n\n### कथानक एवं बाल-मनोविज्ञान का सौंदर्य\n- **समस्या:** एक महीने की छुट्टियाँ बीत चुकी हैं और कल स्कूल खुलने वाला है। तीसरी कक्षा के छात्र **मोहन** ने मौज-मस्ती में सारा समय बिता दिया और स्कूल का **गृहकार्य (सवाल)** पूरा नहीं किया।\n- **बहाना और भ्रम:** स्कूल की पिटाई व डाँट के डर से वह बिस्तर पर लेटकर कराहता है कि पेट में कुछ *\"ऐसे-ऐसे\"* हो रहा है। माँ ने हींग, चूर्ण और पिपरमेंट खिलाए; पिताजी ने डॉक्टर को फोन किया; पड़ोसी दीनानाथ वैद्य जी को ले आए। वैद्य जी ने इसे **वात का प्रकोप** बताया और डॉक्टर ने **कब्ज व बदहजमी**। माँ के हाथ से दवा की शीशी छूटकर टूटने की नौबत आ गई!\n- **मास्टर जी का अचूक इलाज:** तभी मोहन के **मास्टर जी** हालचाल लेने आते हैं। वे अनुभवी शिक्षक थे; मोहन का चेहरा देखते ही समझ गए कि यह बीमारी पेट की नहीं बल्कि **होमवर्क न करने के डर** की है। उन्होंने हँसते हुए कहा कि स्कूल से दो दिन की छुट्टी मिल जाएगी, तब तक काम पूरा कर लेना। इतना सुनते ही मोहन का सारा *\"ऐसे-ऐसे\"* गायब हो गया और सब हँस पड़े!",
    "concept_md_en": "### Playwright — Vishnu Prabhakar\n- Celebrated Hindi author (*Awara Masiha*, *Ardhanarishwar*); genre = **Ekanki (One-Act Play)**.\n\n### Plot & Child Psychology\n- Class 3 student **Mohan** wastes his vacation and panics over unfinished homework the evening before school reopens, faking an *\"aise-aise\"* pain.\n- Parents panic, neighbour Dinanath calls the Vaidya (who blames wind imbalance), and the Doctor blames indigestion—until wise **Masterji** immediately diagnoses \"homework fear\" and cures Mohan effortlessly by granting two days to complete the work!",
    "exam_tip_hi": "**\"ऐसे-ऐसे\" की विधा (एकांकी)**, **लेखक (विष्णु प्रभाकर)**, **मुख्य पात्र (मोहन)** और **असली बीमारी पकड़ने वाले पात्र (मास्टर जी)** — ये चार तथ्य OMR के लिए पक्के कर लें।",
    "exam_tip_en": "Lock in 4 key OMR facts: genre (**Ekanki**), author (**Vishnu Prabhakar**), boy (**Mohan**), and true diagnostician (**Masterji**).",
    "glossary_terms": [
      {
        "term_hi": "एकांकी",
        "term_en": "One-Act Play",
        "pronunciation_hi": "ए-कां-की",
        "definition_hi": "एक ही अंक में पूर्ण होने वाला संक्षिप्त, रोचक व मंचीय नाटक।",
        "definition_en": "A concise, dramatic stage play complete in a single act."
      },
      {
        "term_hi": "वात-प्रकोप",
        "term_en": "Wind / Gas Imbalance (Ayurveda)",
        "pronunciation_hi": "वात-प्र-कोप",
        "definition_hi": "आयुर्वेद में शरीर की वायु का असंतुलित होकर दर्द उत्पन्न करना।",
        "definition_en": "Ayurvedic diagnosis of bodily wind/gas disturbance."
      }
    ],
    "quick_check": {
      "q_hi": "वैद्य जी और डॉक्टर के विपरीत मास्टर जी ने मोहन की असली बीमारी क्या पहचानी?",
      "q_en": "Unlike the Vaidya and Doctor, what did Masterji recognize as Mohan’s true ailment?",
      "answer_hi": "मास्टर जी ने तुरंत पहचान लिया कि मोहन को कोई शारीरिक रोग नहीं, बल्कि **छुट्टियों का गृहकार्य (होमवर्क) पूरा न करने का डर** है।",
      "answer_en": "Masterji instantly realized Mohan had no physical illness, only **fear over unfinished holiday homework**."
    }
  },
  {
    "id": "nhl9-6-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 13, 14 व 15 का तुलनात्मक अध्ययन और भाषा-व्याकरण बिंदु",
    "heading_en": "4. Comparative Study & Language Points (Lessons 13, 14 & 15)",
    "analogy_hi": "अध्याय 6 में तीन जीवन-कौशल एक साथ सीखने को मिलते हैं — **शक्ति के साथ विनय (दिनकर)**, **बिना जाँच दंड न देना (हिमशुक)**, और **समय पर गृहकार्य करना (ऐसे-ऐसे)**!",
    "analogy_en": "Chapter 6 builds three vital life skills together: strength paired with mercy (Dinkar), fair judgment with proof (Himshuk), and timely responsibility (Aise-Aise).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 13, 14 व 15 — एक-नज़र तुलनात्मक तालिका",
      "title_en": "Lessons 13, 14 & 15 — At-a-Glance Comparison",
      "caption_hi": "रचनाकार, विधा और मुख्य परीक्षा तथ्यों का संकलन",
      "caption_en": "Summary of authors, genres, and exam highlights",
      "headers_hi": [
        "पाठ संख्या व शीर्षक",
        "विधा एवं रचनाकार",
        "प्रमुख परीक्षा तथ्य"
      ],
      "headers_en": [
        "Lesson Title",
        "Genre & Author",
        "Key Exam Facts"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 13: शक्ति और क्षमा",
            "कविता (कुरुक्षेत्र से) — रामधारी सिंह दिनकर",
            "भुजंग का गरल, श्रीराम की 3 दिन प्रार्थना, अग्निबाण और शक्तिशाली की क्षमा।"
          ],
          "cells_en": [
            "L13: Shakti Aur Kshama",
            "Poem (Kurukshetra) — R.S. Dinkar",
            "Serpent’s venom, Rama’s 3-day plea, fiery arrow, strength backing mercy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 14: हिमशुक",
            "कहानी — शंकर",
            "अवध के राजा, तीन राजकुमार, विदर्भ का तोता हिमशुक व बिना प्रमाण दंड का अन्याय।"
          ],
          "cells_en": [
            "L14: Himshuk",
            "Story — Shankar",
            "King of Awadh, 3 princes, Vidarbha’s parrot Himshuk, fair justice."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15: ऐसे-ऐसे",
            "एकांकी — विष्णु प्रभाकर",
            "मोहन (कक्षा 3), माँ-पिता, दीनानाथ, वैद्य-डॉक्टर और मास्टर जी द्वारा असली रोग की पहचान।"
          ],
          "cells_en": [
            "L15: Aise-Aise",
            "One-Act Play — Vishnu Prabhakar",
            "Mohan, parents, Dinanath, Vaidya, Doctor, and Masterji spotting homework fear."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित व्याकरण अभ्यास (पाठ 13–15)\n- **पर्यायवाची शब्द:**\n  - **साँप (भुजंग):** सर्प, नाग, विषधर, अहि।\n  - **समुद्र (सिंधु):** सागर, जलधि, रत्नाकर, उदधि।\n  - **बाण (शर):** तीर, सायक, विशिख।\n  - **तोता (शुक):** कीर, सुग्गा, सुआ।\n- **विलोम शब्द:** शक्ति × अशक्ति (दुर्बलता), क्षमा × दंड, न्याय × अन्याय, विष × अमृत, विजय × पराजय।\n- **उपसर्ग पहचान:** **वि**नीत (वि + नीत), **अ**न्याय (अ + न्याय), **प्र**कोप (प्र + कोप), **निर्**दोष (निर् + दोष)।",
    "concept_md_en": "### Grammar & Vocabulary Practice (Lessons 13–15)\n- **Synonyms:** *Bhujang* = Sarpa, Naag; *Sindhu* = Sagar, Jaladhi; *Shar* = Teer; *Shuk* = Tota, Keer.\n- **Antonyms:** *Kshama* x *Dand*, *Nyay* x *Anyay*, *Vish* x *Amrit*.\n- **Prefixes:** *Vi-neet*, *A-nyay*, *Pra-kop*, *Nir-dosh*.",
    "exam_tip_hi": "**\"सिंधु\" (समुद्र)**, **\"भुजंग\" (साँप)** और **\"शुक\" (तोता)** — इन तीनों तत्सम शब्दों के अर्थ व पर्यायवाची परीक्षा में बहुत बार पूछे जाते हैं।",
    "exam_tip_en": "Remember exact meanings of three Sanskrit-root words: *Sindhu* (ocean), *Bhujang* (snake), and *Shuk* (parrot).",
    "glossary_terms": [
      {
        "term_hi": "दीप्ति",
        "term_en": "Radiance / Brilliance",
        "pronunciation_hi": "दीप्-ति",
        "definition_hi": "चमक, तेज या शोभा (\"शर में ही बसती है दीप्ति विनय की\")।",
        "definition_en": "Glow, dignity, or radiance (of humility backed by strength)."
      },
      {
        "term_hi": "संधि-वचन",
        "term_en": "Peace Proposal / Treaty Words",
        "pronunciation_hi": "सं-धि व-चन",
        "definition_hi": "मित्रता या शांति-समझौते के शब्द।",
        "definition_en": "Words offering peace or truce."
      }
    ],
    "quick_check": {
      "q_hi": "\"शर\" और \"सिंधु\" शब्दों के क्या अर्थ हैं?",
      "q_en": "What do the words \"shar\" and \"sindhu\" mean in Dinkar’s poem?",
      "answer_hi": "शर = **बाण (तीर)** तथा सिंधु = **समुद्र (सागर)**।",
      "answer_en": "Shar = **arrow** and Sindhu = **ocean**."
    }
  },
  {
    "id": "nhl9-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 13 (शक्ति और क्षमा), पाठ 14 (हिमशुक) और पाठ 15 (ऐसे-ऐसे) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के मानक समाधान नीचे दिए गए हैं।",
    "analogy_en": "Standard textbook solutions for Lessons 13, 14, and 15 are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 13, 14 व 15 के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Complete Exercise Solutions (Lessons 13, 14 & 15)",
      "caption_hi": "सभी प्रमुख पाठ्यपुस्तक प्रश्नों के आदर्श उत्तर",
      "caption_en": "Model answers for all core textbook exercises",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 13 · प्र. 1",
            "\"शक्ति और क्षमा\" कविता के कवि कौन हैं?",
            "राष्ट्रकवि रामधारी सिंह दिनकर (यह कविता उनके काव्य \"कुरुक्षेत्र\" से ली गई है)।"
          ],
          "cells_en": [
            "L13 · Q1",
            "Who wrote Shakti Aur Kshama?",
            "Rashtrakavi Ramdhari Singh Dinkar (excerpted from Kurukshetra)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 13 · प्र. 2",
            "क्षमा किसको शोभा देती है और किसको नहीं?",
            "क्षमा उसी शक्तिशाली (विषधर भुजंग) को शोभा देती है जिसमें प्रतिकार की शक्ति हो; निर्बल या दंतहीन की क्षमा व्यर्थ है।"
          ],
          "cells_en": [
            "L13 · Q2",
            "Whom does forgiveness suit and whom does it not?",
            "It suits the strong (like a venomous serpent), never the weak or toothless who have no choice."
          ]
        },
        {
          "cells_hi": [
            "पाठ 13 · प्र. 3",
            "समुद्र ने श्रीराम को मार्ग कब दिया?",
            "जब तीन दिन की विनम्र प्रार्थना के बाद चौथे दिन श्रीराम ने क्रोधित होकर अग्निबाण तान दिया, तब समुद्र ने मार्ग दिया।"
          ],
          "cells_en": [
            "L13 · Q3",
            "When did the ocean grant passage to Lord Rama?",
            "Only when Rama raised his fiery arrow after three days of humble prayer went unheeded."
          ]
        },
        {
          "cells_hi": [
            "पाठ 14 · प्र. 1",
            "अवध के राजा ने तीनों राजकुमारों से कौन-सा प्रश्न पूछा?",
            "राजा ने पूछा कि किसी अपराधी को दंड देते समय किन नियमों और सावधानियों का पालन करना चाहिए।"
          ],
          "cells_en": [
            "L14 · Q1",
            "What question did the King of Awadh ask his three princes?",
            "He asked what rules and care a king must follow before punishing an accused person."
          ]
        },
        {
          "cells_hi": [
            "पाठ 14 · प्र. 2",
            "विदर्भ के राजा को हिमशुक को मारने के बाद क्यों पछताना पड़ा?",
            "क्योंकि फल के बीज से उगे पेड़ का फल खाकर वृद्ध दंपती युवा हो गए, जिससे सिद्ध हुआ कि हिमशुक निर्दोष व वफादार था।"
          ],
          "cells_en": [
            "L14 · Q2",
            "Why did the King of Vidarbha regret killing Himshuk?",
            "When a tree from that seed rejuvenated an old couple, proving Himshuk was innocent and loyal."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15 · प्र. 1",
            "मोहन ने पेट में \"ऐसे-ऐसे\" होने का बहाना क्यों बनाया?",
            "क्योंकि उसने छुट्टियों में स्कूल का गृहकार्य पूरा नहीं किया था और वह स्कूल जाने से बचना चाहता था।"
          ],
          "cells_en": [
            "L15 · Q1",
            "Why did Mohan pretend to have an \"aise-aise\" pain?",
            "Because he had not finished his holiday homework and feared going to school."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15 · प्र. 2",
            "वैद्य जी और डॉक्टर साहब ने मोहन की बीमारी के बारे में क्या कहा?",
            "वैद्य जी ने वात का प्रकोप बताकर पुड़िया दी, जबकि डॉक्टर साहब ने कब्ज और बदहजमी बताकर दवा लिखी।"
          ],
          "cells_en": [
            "L15 · Q2",
            "What did the Vaidya and Doctor diagnose?",
            "The Vaidya blamed wind imbalance (vaat), while the Doctor diagnosed indigestion and constipation."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15 · प्र. 3",
            "मास्टर जी ने मोहन का \"ऐसे-ऐसे\" दर्द कैसे ठीक कर दिया?",
            "उन्होंने असली कारण (अधूरा गृहकार्य) पहचान लिया और दो दिन की छुट्टी देकर काम पूरा करने को कहा, जिससे मोहन तुरंत ठीक हो गया।"
          ],
          "cells_en": [
            "L15 · Q3",
            "How did Masterji cure Mohan’s \"aise-aise\"?",
            "Recognizing homework anxiety, he smiled and gave Mohan two days to finish it, curing him instantly."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — शक्ति और क्षमा)\n**काव्यांश:** *\"क्षमा शोभती उस भुजंग को जिसके पास गरल हो। उसको क्या जो दंतहीन, विषरहित, विनीत, सरल हो॥\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 13 **\"शक्ति और क्षमा\"** से ली गई हैं। इसके रचयिता बिहार के गौरव राष्ट्रकवि **रामधारी सिंह दिनकर** हैं।\n- **प्रसंग:** इन पंक्तियों में कवि ने साँप के उदाहरण से यह सत्य उद्घाटित किया है कि क्षमा और विनम्रता तभी सार्थक होती है जब मनुष्य के पास शक्ति हो।\n- **व्याख्या:** दिनकर जी कहते हैं कि क्षमाशीलता उसी विषधर साँप (भुजंग) को शोभा देती है जिसके भीतर विष (गरल) मौजूद हो। यदि कोई साँप बिना दाँत और बिना विष का हो, तो उसका शांत और विनीत रहना उसकी दयालुता नहीं बल्कि उसकी विवशता मानी जाती है। इसी प्रकार समाज में उसी व्यक्ति या राष्ट्र की क्षमा का सम्मान होता है जो अन्याय का प्रतिकार करने में सक्षम हो।\n- **विशेष:** ओज गुण से पूर्ण खड़ी बोली हिंदी, दृष्टांत अलंकार और प्रभावशाली तत्सम शब्दावली।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Shakti Aur Kshama)\n**Lines:** *\"Kshama shobhti us bhujang ko jiske paas garal ho; usko kya jo dantheen, vishrahit, vineet, saral ho.\"*\n- **Reference:** From Lesson 13 *\"Shakti Aur Kshama\"* (*Kislay Part-2*) by Rashtrakavi Ramdhari Singh Dinkar.\n- **Explanation:** Forgiveness honours only the venomous serpent capable of striking; a toothless, venomless snake’s meekness is mere helplessness. Likewise, mercy commands respect only when backed by genuine strength.",
    "exam_tip_hi": "यदि एकांकी \"ऐसे-ऐसे\" से 5-अंकीय प्रश्न आए, तो **माँ, पिता, वैद्य जी, डॉक्टर और मास्टर जी** — पाँचों पात्रों की प्रतिक्रियाएँ क्रम से लिखने पर पूरे अंक मिलते हैं।",
    "exam_tip_en": "For a 5M answer on \"Aise-Aise\", cover all five reactions in order: Mother, Father, Vaidya, Doctor, and Masterji.",
    "glossary_terms": [
      {
        "term_hi": "दंतहीन",
        "term_en": "Toothless / Powerless",
        "pronunciation_hi": "दं-त-हीन",
        "definition_hi": "जिसके दाँत न हों (कविता में असमर्थ व दुर्बल का प्रतीक)।",
        "definition_en": "Without teeth (metaphor for powerlessness in Dinkar’s verse)."
      },
      {
        "term_hi": "विश्वासघाती",
        "term_en": "Traitor / Betrayer",
        "pronunciation_hi": "विश्-वास-घा-ती",
        "definition_hi": "भरोसा तोड़कर धोखा देने वाला (राजा ने हिमशुक को भूलवश ऐसा समझ लिया था)।",
        "definition_en": "One who betrays trust (what Vidarbha’s king wrongly assumed of Himshuk)."
      }
    ],
    "quick_check": {
      "q_hi": "मोहन किस कक्षा का विद्यार्थी था और उसकी छुट्टियाँ कितने समय की थीं?",
      "q_en": "Which class was Mohan in, and how long had his school holidays been?",
      "answer_hi": "मोहन **तीसरी कक्षा** का विद्यार्थी था और उसकी छुट्टियाँ **एक महीने** की थीं।",
      "answer_en": "Mohan was a **Class 3** student coming off a **one-month** vacation."
    }
  },
  {
    "id": "nhl9-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "अध्याय 6 (पाठ 13, 14, 15) के सर्वाधिक पूछे जाने वाले OMR व लिखित प्रश्न नीचे संकलित हैं।",
    "analogy_en": "High-yield OMR and subjective exam questions for Lessons 13, 14, and 15 follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 6 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 6 Exam Bank",
      "caption_hi": "वार्षिक परीक्षा हेतु महत्वपूर्ण प्रश्नोत्तर संकलन",
      "caption_en": "High-frequency annual exam question bank",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "राष्ट्रकवि रामधारी सिंह दिनकर का जन्म बिहार के किस जिले में हुआ था?",
            "बेगूसराय (सिमरिया गाँव)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "In which district of Bihar was Rashtrakavi Dinkar born?",
            "Begusarai (Simaria village)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "श्रीराम कितने दिनों तक समुद्र से विनम्रतापूर्वक मार्ग माँगते रहे?",
            "तीन दिनों तक।"
          ],
          "cells_en": [
            "OMR (1M)",
            "For how many days did Rama politely ask the ocean for passage?",
            "Three days."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"हिमशुक\" कहानी के लेखक कौन हैं?",
            "शंकर।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who is the author of the story Himshuk?",
            "Shankar."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"ऐसे-ऐसे\" एकांकी के लेखक कौन हैं?",
            "विष्णु प्रभाकर।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who wrote the one-act play Aise-Aise?",
            "Vishnu Prabhakar."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "मास्टर जी ने मोहन के पेटदर्द का क्या निदान किया?",
            "मास्टर जी ने पहचान लिया कि मोहन को पेटदर्द नहीं बल्कि अधूरे गृहकार्य का डर है और दो दिन की छुट्टी देकर उसे ठीक कर दिया।"
          ],
          "cells_en": [
            "Short (2M)",
            "What was Masterji’s diagnosis for Mohan?",
            "He recognized homework fear rather than illness and cured Mohan by giving two extra days."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "\"शक्ति और क्षमा\" कविता का सारांश और मूल संदेश लिखें।",
            "पांडव-दुर्योधन प्रसंग, विषधर भुजंग, श्रीराम-समुद्र दृष्टांत तथा शक्ति के बिना क्षमा व्यर्थ होने का संदेश।"
          ],
          "cells_en": [
            "Long (5M)",
            "Summarize Shakti Aur Kshama and explain its core message.",
            "Pandava-Kaurava context, venomous serpent, Rama-ocean episode, and strength backing mercy."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *\"संधि-वचन संपूज्य उसी का जिसमें शक्ति विजय की\" — इस पंक्ति का भाव स्पष्ट कीजिए।*\n   - **मॉडल उत्तर:** राष्ट्रकवि दिनकर के अनुसार संसार में शांति और समझौते (संधि-वचन) का प्रस्ताव उसी व्यक्ति या राष्ट्र का स्वीकार और सम्मान किया जाता है, जिसके पास युद्ध में विजय प्राप्त करने की शक्ति हो। निर्बल के शांति-प्रस्ताव को लोग कमज़ोरी समझते हैं।\n2. **प्रश्न (2 अंक):** *अवध के राजा ने किस राजकुमार के उत्तर को सर्वश्रेष्ठ माना और क्यों?*\n   - **मॉडल उत्तर:** अवध के राजा ने तीसरे राजकुमार के उत्तर को सर्वश्रेष्ठ माना, क्योंकि उसने हिमशुक तोते की कथा से सिद्ध किया कि बिना पूर्ण जाँच व प्रमाण के क्रोध में दंड देना अन्याय है।",
    "concept_md_en": "### Crisp 2M Model Answers\n1. **Q (2M):** *Explain \"Sandhi-vachan sampujya usi ka jismein shakti vijay ki.\"*\n   - **Model Answer:** Peace offers are honoured only when made by someone capable of winning a battle; a weak person’s plea for peace is dismissed as helplessness.\n2. **Q (2M):** *Why did the King of Awadh prefer the third prince’s answer?*\n   - **Model Answer:** Through the story of Himshuk, the third prince proved that fair justice demands thorough inquiry before punishment.",
    "exam_tip_hi": "दिनकर के जन्मस्थान **सिमरिया (बेगूसराय)** और महाकाव्य स्रोत **कुरुक्षेत्र** को ज़रूर याद रखें — ये बिहार बोर्ड के सबसे प्रिय प्रश्न हैं।",
    "exam_tip_en": "Keep **Simaria (Begusarai)** and **Kurukshetra** firmly memorized — they are perennial BSEB favourites.",
    "glossary_terms": [
      {
        "term_hi": "निदान",
        "term_en": "Diagnosis / Root Cure",
        "pronunciation_hi": "नि-दान",
        "definition_hi": "रोग या समस्या के वास्तविक कारण की पहचान करना।",
        "definition_en": "Identifying the genuine root cause of an illness or problem."
      },
      {
        "term_hi": "संपूज्य",
        "term_en": "Worthy of Respect",
        "pronunciation_hi": "सं-पूज्-य",
        "definition_hi": "आदर और सम्मान के योग्य।",
        "definition_en": "Deserving deep honour and acceptance."
      }
    ],
    "quick_check": {
      "q_hi": "\"ऐसे-ऐसे\" एकांकी में मोहन की माँ ने डॉक्टर आने से पहले उसे घरेलू इलाज में क्या-क्या दिया था?",
      "q_en": "What home remedies did Mohan’s mother give him before the doctor arrived?",
      "answer_hi": "माँ ने मोहन को **हींग, चूर्ण और पिपरमेंट** दिया था।",
      "answer_en": "She gave him **asafoetida (hing), digestive powder (churna), and peppermint**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 13: शक्ति और क्षमा",
      "fact_hi": "कवि: रामधारी सिंह दिनकर (जन्म: 23 सितंबर 1908, सिमरिया, बेगूसराय) | स्रोत: कुरुक्षेत्र।",
      "fact_en": "Poet: Ramdhari Singh Dinkar (Born 1908, Simaria, Begusarai) | Source: Kurukshetra."
    },
    {
      "tag": "दिनकर के प्रमुख शब्द",
      "fact_hi": "भुजंग = साँप | गरल = विष | सिंधु = समुद्र | शर = बाण | श्रीराम की प्रार्थना = 3 दिवस।",
      "fact_en": "Bhujang = snake | Garal = venom | Sindhu = ocean | Shar = arrow | Rama’s plea = 3 days."
    },
    {
      "tag": "पाठ 14: हिमशुक",
      "fact_hi": "लेखक: शंकर | अवध के राजा (3 राजकुमार) | विदर्भ का राजा व बुद्धिमान तोता हिमशुक।",
      "fact_en": "Author: Shankar | King of Awadh (3 princes) | King of Vidarbha & loyal parrot Himshuk."
    },
    {
      "tag": "पाठ 15: ऐसे-ऐसे",
      "fact_hi": "विधा: एकांकी | लेखक: विष्णु प्रभाकर | पात्र: मोहन (कक्षा 3), माँ-पिता, दीनानाथ, वैद्य, डॉक्टर, मास्टर जी।",
      "fact_en": "Genre: One-act play | Author: Vishnu Prabhakar | Mohan, parents, Dinanath, Vaidya, Doctor, Masterji."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"ऐसे-ऐसे\" की विधा को कहानी लिख देते हैं।",
      "mistake_en": "Students classify Aise-Aise as a short story.",
      "fix_hi": "सही विधा **एकांकी (एक अंक का नाटक)** है क्योंकि यह पात्रों के संवादों में लिखा गया है।",
      "fix_en": "Its exact genre is **Ekanki (One-Act Play)** written in dramatic dialogue."
    },
    {
      "mistake_hi": "\"गरल\" का अर्थ अमृत या जल समझ लेना।",
      "mistake_en": "Mistaking \"garal\" for nectar or water.",
      "fix_hi": "**गरल = विष (ज़हर)** होता है; इसका विलोम **अमृत (सुधा)** है।",
      "fix_en": "**Garal = venom/poison**; its antonym is **Amrit (nectar)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "शक्ति और क्षमा — भुजंग व श्रीराम-समुद्र प्रसंग की व्याख्या",
      "topic_en": "Shakti Aur Kshama — Serpent & Rama-Ocean Explanations",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "हिमशुक से न्याय की सीख एवं ऐसे-ऐसे में मास्टर जी का निदान",
      "topic_en": "Justice Principle in Himshuk & Masterji’s Diagnosis in Aise-Aise",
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
  'bseb-9-sil-nhi-ch6',
  2,
  'छात्र दिनकर की "शक्ति और क्षमा" का ओजस्वी पाठ व भावार्थ लिख सकेंगे, "हिमशुक" से निष्पक्ष न्याय की सीख समझेंगे और "ऐसे-ऐसे" एकांकी का मंचन कर सकेंगे।',
  'Students will recite and explain Dinkar’s "Shakti Aur Kshama", extract the justice lesson from "Himshuk", and enact "Aise-Aise".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "शक्ति और क्षमा (ओजस्वी काव्य-पाठ) एवं हिमशुक न्याय-कथा चर्चा",
    "phase_en": "Shakti Aur Kshama Recitation & Himshuk Justice Parable",
    "teacher_action_hi": "सिमरिया (बिहार) के राष्ट्रकवि दिनकर का परिचय देकर कविता का सस्वर ओजस्वी पाठ कराएँ। फिर अवध व विदर्भ के राजा तथा तोते हिमशुक की कथा सुनाकर बिना प्रमाण दंड के खतरों पर चर्चा करें।",
    "teacher_action_en": "Introduce Bihar’s Rashtrakavi Dinkar and recite his poem energetically; then narrate the Himshuk tale and discuss fair justice.",
    "student_check_hi": "छात्रों से पूछें: भुजंग व गरल का अर्थ क्या है, श्रीराम ने कितने दिन समुद्र से विनती की, और हिमशुक किस राजा का तोता था?",
    "student_check_en": "Check meanings of bhujang/garal, Rama’s 3-day prayer, and which king owned Himshuk."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ऐसे-ऐसे एकांकी का कक्षा-मंचन एवं 2M/5M प्रश्नोत्तर अभ्यास",
    "phase_en": "Classroom Roleplay of Aise-Aise & Written Exam Drill",
    "teacher_action_hi": "कक्षा के 6 छात्रों को मोहन, माँ, पिता, वैद्य जी, डॉक्टर और मास्टर जी की भूमिका देकर 8 मिनट का जीवंत मंचन कराएँ। अंत में तीनों पाठों के 2M व 5M प्रश्नों का लेखन अभ्यास कराएँ।",
    "teacher_action_en": "Cast 6 students for a lively 8-minute classroom enactment of Aise-Aise, followed by 2M/5M answer practice.",
    "student_check_hi": "प्रत्येक छात्र से पूछें कि मास्टर जी ने मोहन की बीमारी कैसे पकड़ी और समय पर गृहकार्य क्यों आवश्यक है।",
    "student_check_en": "Ask students how Masterji spotted the real cause and why timely homework prevents stress."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 13, 14 व 15 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 13, 14 & 15",
    "points_hi": [
      "पाठ 13: शक्ति और क्षमा (रामधारी सिंह दिनकर, सिमरिया-बेगूसराय) | स्रोत: कुरुक्षेत्र",
      "शब्दार्थ: भुजंग = साँप | गरल = विष | सिंधु = समुद्र | शर = बाण | 3 दिन अनुनय -> अग्निबाण",
      "पाठ 14: हिमशुक (शंकर) — अवध के 3 राजकुमार + विदर्भ का तोता हिमशुक (बिना प्रमाण दंड अन्याय)",
      "पाठ 15: ऐसे-ऐसे (एकांकी — विष्णु प्रभाकर) — मोहन का गृहकार्य बहाना व मास्टर जी का निदान"
    ],
    "points_en": [
      "L13: Shakti Aur Kshama (Dinkar, Simaria-Begusarai) | Source: Kurukshetra",
      "Glossary: Bhujang = snake | Garal = venom | Sindhu = ocean | Shar = arrow",
      "L14: Himshuk (Shankar) — Awadh’s 3 princes + Vidarbha’s parrot (verify before punishing)",
      "L15: Aise-Aise (Ekanki — Vishnu Prabhakar) — Mohan’s homework excuse & Masterji’s cure"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "\"ऐसे-ऐसे\" लघु एकांकी मंचन (शून्य-लागत गतिविधि)",
    "title_en": "Mini Stage Enactment of \"Aise-Aise\" (Zero-Cost Activity)",
    "materials_hi": "केवल कक्षा की कुर्सी-मेज़ और छात्रों की संवाद-अदायगी",
    "materials_en": "Classroom desk/chair and expressive dialogue delivery",
    "steps_hi": "मोहन, माँ, वैद्य जी, डॉक्टर और मास्टर जी के संवाद 5 छात्रों द्वारा अभिनीत कराएँ। इससे अहिन्दी छात्रों में हिंदी संवाद बोलने का आत्मविश्वास तेजी से बढ़ता है।",
    "steps_en": "Have 5 students enact Mohan, Mother, Vaidya, Doctor, and Masterji to build natural spoken Hindi fluency."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"शक्ति और क्षमा\" की 8 मुख्य पंक्तियाँ और पाठ 13–15 के 6 शब्दार्थ लिखें।",
    "task_en": "Write 8 key lines of Shakti Aur Kshama and 6 glossary meanings from Lessons 13–15."
  },
  {
    "level": "BOARD",
    "task_hi": "\"क्षमा शोभती उस भुजंग को...\" का भावार्थ (5M) तथा \"मास्टर जी ने मोहन को कैसे ठीक किया?\" (2M) लिखें।",
    "task_en": "Write the 5M explanation of the serpent stanza and 2M answer on Masterji’s cure."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "हिमशुक कहानी के आधार पर \"न्याय में विवेक और प्रमाण का महत्व\" विषय पर 120 शब्दों का लेख लिखें।",
    "task_en": "Write 120 words on the importance of proof and calm wisdom in justice based on Himshuk."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि दिनकर क्षमा और अहिंसा के विरोधी हैं।",
    "misconception_en": "Students think Dinkar opposes forgiveness and peace.",
    "correction_hi": "स्पष्ट करें कि दिनकर क्षमा को महान गुण मानते हैं, परंतु उनका संदेश है कि कायर बनकर नहीं, बल्कि शक्तिशाली बनकर क्षमा करना ही सच्चा गुण है।",
    "correction_en": "Clarify that Dinkar honours mercy, insisting only that true forgiveness flows from strength rather than helplessness."
  },
  {
    "misconception_hi": "छात्र अवध के राजा और विदर्भ के राजा को एक ही राजा समझ लेते हैं।",
    "misconception_en": "Students confuse the King of Awadh and the King of Vidarbha as the same person.",
    "correction_hi": "बताएँ कि अवध के राजा अपने तीन राजकुमारों की परीक्षा ले रहे थे, और तीसरे राजकुमार ने विदर्भ के राजा व हिमशुक की कहानी सुनाई थी।",
    "correction_en": "Distinguish clearly: Awadh’s king tested his three sons; the third prince told the story of Vidarbha’s king and Himshuk."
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
    '10000026-0006-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'शक्ति और क्षमा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'राष्ट्रकवि दिनकर का जन्मस्थान, स्रोत-ग्रंथ और मुख्य शब्दार्थ दोहराएँ।',
    'Review Rashtrakavi Dinkar’s birthplace, source epic, and key words.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 13: शक्ति और क्षमा — कवि, जन्मस्थान, स्रोत और भुजंग, गरल, सिंधु, शर के अर्थ बताएँ।",
  "front_en": "L13: Shakti Aur Kshama — Poet, birthplace, source, and meanings of bhujang, garal, sindhu, shar.",
  "back_hi": "कवि: रामधारी सिंह दिनकर (सिमरिया, बेगूसराय — बिहार) · स्रोत: कुरुक्षेत्र · भुजंग = साँप · गरल = विष · सिंधु = समुद्र · शर = बाण।",
  "back_en": "Poet: R.S. Dinkar (Simaria, Begusarai) · Source: Kurukshetra · Bhujang = snake · Garal = venom · Sindhu = ocean · Shar = arrow.",
  "pronunciation_hi": "सि-म-रि-या बे-गू-स-राय · भु-जंग · ग-रल",
  "mnemonic_hi": "ट्रिक: गरल वाला भुजंग + 3 दिन अनुनय + अग्निबाण = शक्ति और क्षमा!",
  "mnemonic_en": "Tip: Venomous serpent + 3-day plea + fiery arrow = Shakti Aur Kshama!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'हिमशुक व ऐसे-ऐसे फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'हिमशुक और ऐसे-ऐसे पाठ के लेखक, विधा और मुख्य पात्र याद करें।',
    'Recall the authors, genres, and characters of Himshuk and Aise-Aise.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 14 (हिमशुक) व पाठ 15 (ऐसे-ऐसे) के लेखक, विधा व मुख्य पात्र बताएँ।",
  "front_en": "L14 (Himshuk) & L15 (Aise-Aise) — Authors, genres, and key characters.",
  "back_hi": "हिमशुक (कहानी — शंकर): अवध के 3 राजकुमार + विदर्भ का तोता हिमशुक · ऐसे-ऐसे (एकांकी — विष्णु प्रभाकर): मोहन (कक्षा 3), वैद्य, डॉक्टर, मास्टर जी।",
  "back_en": "Himshuk (Story — Shankar): Awadh’s 3 princes & Vidarbha’s parrot · Aise-Aise (Ekanki — Vishnu Prabhakar): Mohan, Vaidya, Doctor, Masterji.",
  "pronunciation_hi": "हि-म-शुक · वि-दर्भ · विष्-णु प्र-भा-कर · ए-कां-की",
  "mnemonic_hi": "ट्रिक: हिमशुक = बिना जाँच दंड नहीं | ऐसे-ऐसे = अधूरे होमवर्क का बहाना!",
  "mnemonic_en": "Tip: Himshuk = verify before punishing | Aise-Aise = homework excuse!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही अर्थ या रचनाकार से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'पाठ 13, 14 और 15 के प्रमुख शब्दों और लेखकों को मिलाएँ।', 'Pair words and authors across Lessons 13, 14, and 15.',
    'रामधारी सिंह दिनकर = शक्ति और क्षमा, शंकर = हिमशुक, विष्णु प्रभाकर = ऐसे-ऐसे (एकांकी), गरल = विष।', 'All four pairs match Lessons 13–15 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 13, 14 व 15 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 13, 14 & 15",
  "pairs": [
    {
      "id": "n6-m1",
      "left_hi": "रामधारी सिंह दिनकर",
      "left_en": "Ramdhari Singh Dinkar",
      "right_hi": "शक्ति और क्षमा के कवि (सिमरिया)",
      "right_en": "Poet of Shakti Aur Kshama (Simaria)"
    },
    {
      "id": "n6-m2",
      "left_hi": "शंकर",
      "left_en": "Shankar",
      "right_hi": "हिमशुक कहानी के लेखक",
      "right_en": "Author of Himshuk"
    },
    {
      "id": "n6-m3",
      "left_hi": "विष्णु प्रभाकर",
      "left_en": "Vishnu Prabhakar",
      "right_hi": "ऐसे-ऐसे एकांकी के रचनाकार",
      "right_en": "Author of one-act play Aise-Aise"
    },
    {
      "id": "n6-m4",
      "left_hi": "भुजंग और गरल",
      "left_en": "Bhujang & Garal",
      "right_hi": "क्रमशः साँप और विष",
      "right_en": "Serpent and venom respectively"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    '"शक्ति और क्षमा" की प्रसिद्ध पंक्ति को सही क्रम में सजाएँ:',
    'Arrange the iconic line of "Shakti Aur Kshama" in exact order:',
    NULL, NULL,
    '"क्षमा शोभती" से शुरू करें और "गरल हो" पर समाप्त करें।', 'Start with "क्षमा शोभती" and end with "गरल हो".',
    'सही पंक्ति: "क्षमा शोभती उस भुजंग को जिसके पास गरल हो"।', 'Exact line: "क्षमा शोभती उस भुजंग को जिसके पास गरल हो".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दिनकर की प्रसिद्ध पंक्ति सही क्रम में जोड़ें",
  "prompt_en": "Assemble Dinkar’s famous verse line",
  "grammar_formula": "कर्ता (क्षमा) + क्रिया (शोभती) + संप्रदान (उस भुजंग को) + आश्रित उपवाक्य",
  "tokens": [
    "क्षमा",
    "शोभती",
    "उस",
    "भुजंग",
    "को",
    "जिसके",
    "पास",
    "गरल",
    "हो"
  ],
  "distractors": [
    "कायर",
    "दंतहीन"
  ],
  "correct_sentence": "क्षमा शोभती उस भुजंग को जिसके पास गरल हो",
  "pronunciation_hi": "क्ष-मा शो-भ-ती उस भु-जंग को जि-स-के पास ग-रल हो"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'हिमशुक कहानी के न्याय-सिद्धांत का वाक्य सही क्रम में बनाएँ:',
    'Assemble the core justice principle from "Himshuk":',
    NULL, NULL,
    '"बिना पूरी" से प्रारंभ करें और "अन्याय है" पर समाप्त करें।', 'Start with "बिना पूरी" and finish with "अन्याय है".',
    'सही वाक्य: "बिना पूरी जाँच के किसी को दंड देना घोर अन्याय है"।', 'Exact sentence: "बिना पूरी जाँच के किसी को दंड देना घोर अन्याय है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हिमशुक पाठ का न्याय-संदेश बनाएँ",
  "prompt_en": "Build the justice lesson of Himshuk",
  "grammar_formula": "अव्यय-पद (बिना पूरी जाँच के) + क्रियार्थक संज्ञा (दंड देना) + पूरक (घोर अन्याय है)",
  "tokens": [
    "बिना",
    "पूरी",
    "जाँच",
    "के",
    "किसी",
    "को",
    "दंड",
    "देना",
    "घोर",
    "अन्याय",
    "है"
  ],
  "distractors": [
    "उचित",
    "जल्दी"
  ],
  "correct_sentence": "बिना पूरी जाँच के किसी को दंड देना घोर अन्याय है",
  "pronunciation_hi": "बि-ना पू-री जाँच के कि-सी को दंड दे-ना घोर अ-न्याय है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "मास्टर जी ने मोहन के पेटदर्द का असली कारण कैसे समझा?" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the 2/2 marks response for "How did Masterji understand Mohan’s real problem?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें अधूरे गृहकार्य के डर और दो दिन की छुट्टी देकर मोहन के ठीक होने का उल्लेख हो।', 'Pick the answer mentioning fear of unfinished homework and Masterji granting two days.',
    'मास्टर जी ने अनुभव से जान लिया कि मोहन का "ऐसे-ऐसे" पेटदर्द नहीं बल्कि अधूरे गृहकार्य का डर है, और दो दिन की मोहलत देते ही वह ठीक हो गया।', 'Explaining Masterji’s insight into unfinished homework and his 2-day cure earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: मास्टर जी का सटीक निदान (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Masterji’s Exact Diagnosis (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "मास्टर जी ने मोहन को कड़वी आयुर्वेदिक पुड़िया और गरम पानी पिलाकर ठीक किया।",
      "label_en": "Masterji cured Mohan with a bitter herbal powder and warm water."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "अनुभवी मास्टर जी ने तुरंत पहचान लिया कि मोहन को पेट की बीमारी नहीं बल्कि छुट्टियों का गृहकार्य पूरा न करने का डर है; दो दिन की छुट्टी देते ही मोहन का दर्द गायब हो गया।",
      "label_en": "Wise Masterji immediately spotted that Mohan had homework fear, not stomach illness; granting two extra days made his pain vanish instantly."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "मास्टर जी ने डॉक्टर साहब के साथ मिलकर मोहन को अस्पताल में भर्ती करा दिया।",
      "label_en": "Masterji worked with the doctor to admit Mohan to a hospital."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "मास्टर जी ने मोहन को गणित के सौ अतिरिक्त सवाल उसी समय हल करने को दिए।",
      "label_en": "Masterji forced Mohan to solve a hundred extra math problems on the spot."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"शक्ति और क्षमा" कविता के रचनाकार कौन हैं?',
    'Who composed the poem "Shakti Aur Kshama"?',
    $json$[{"key":"A","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"},{"key":"B","text_hi":"शिवमंगल सिंह सुमन","text_en":"Shivmangal Singh Suman"},{"key":"C","text_hi":"मुकुटधर पांडेय","text_en":"Mukutdhar Pandey"},{"key":"D","text_hi":"माखनलाल चतुर्वेदी","text_en":"Makhanlal Chaturvedi"}]$json$::jsonb, 'A',
    'बिहार के बेगूसराय जिले के सिमरिया गाँव में जन्मे राष्ट्रकवि।', 'Rashtrakavi born in Simaria village of Begusarai, Bihar.',
    '"शक्ति और क्षमा" राष्ट्रकवि रामधारी सिंह दिनकर की रचना है।', 'Ramdhari Singh Dinkar wrote "Shakti Aur Kshama".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'हिमशुक पात्र पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'पाठ "हिमशुक" में हिमशुक कौन था?',
    'Who was Himshuk in Lesson 14?',
    $json$[{"key":"A","text_hi":"एक राजकुमार","text_en":"A prince"},{"key":"B","text_hi":"एक बुद्धिमान व वफादार तोता","text_en":"A wise and loyal parrot"},{"key":"C","text_hi":"एक सेनापति","text_en":"A commander"},{"key":"D","text_hi":"एक शिकारी हिरन","text_en":"A deer"}]$json$::jsonb, 'B',
    '"शुक" शब्द का हिंदी अर्थ याद करें।', 'Recall the Hindi meaning of the word "shuk".',
    'हिमशुक विदर्भ के राजा का एक अत्यंत बुद्धिमान और स्वामीभक्त तोता था।', 'Himshuk was the wise, loyal parrot of the King of Vidarbha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'ऐसे-ऐसे लेखक व विधा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'विष्णु प्रभाकर द्वारा रचित "ऐसे-ऐसे" पाठ की साहित्यिक विधा क्या है?',
    'What is the literary genre of Vishnu Prabhakar’s "Aise-Aise"?',
    $json$[{"key":"A","text_hi":"जीवनी","text_en":"Biography"},{"key":"B","text_hi":"कविता","text_en":"Poem"},{"key":"C","text_hi":"एकांकी","text_en":"One-Act Play (Ekanki)"},{"key":"D","text_hi":"यात्रा-वृत्तांत","text_en":"Travelogue"}]$json$::jsonb, 'C',
    'संवाद-शैली में रचा गया एक अंक वाला लघु नाटक।', 'A short dialogue-driven play in one act.',
    '"ऐसे-ऐसे" विष्णु प्रभाकर द्वारा लिखित एक प्रसिद्ध हास्य एकांकी है।', '"Aise-Aise" is a celebrated one-act play (Ekanki).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'शब्दार्थ पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"क्षमा शोभती उस भुजंग को जिसके पास गरल हो" पंक्ति में "गरल" का क्या अर्थ है?',
    'What does "garal" mean in Dinkar’s verse "Kshama shobhti us bhujang ko..."?',
    $json$[{"key":"A","text_hi":"अमृत","text_en":"Nectar"},{"key":"B","text_hi":"मणि","text_en":"Gem"},{"key":"C","text_hi":"जल","text_en":"Water"},{"key":"D","text_hi":"विष (ज़हर)","text_en":"Venom / poison"}]$json$::jsonb, 'D',
    'साँप (भुजंग) की असली शक्ति किसमें होती है?', 'What gives a serpent its real power?',
    '"गरल" का अर्थ विष या ज़हर होता है, जो कविता में शक्ति का प्रतीक है।', '"Garal" means venom, symbolizing strength.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'मोहन के बहाने का कारण', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'एकांकी "ऐसे-ऐसे" में मोहन ने पेटदर्द का झूठा नाटक क्यों किया?',
    'Why did Mohan fake a stomach-ache in "Aise-Aise"?',
    $json$[{"key":"A","text_hi":"छुट्टियों का स्कूल का गृहकार्य पूरा न करने के कारण","text_en":"Because he had not completed his holiday school homework"},{"key":"B","text_hi":"मिठाई ज़्यादा खा लेने के कारण","text_en":"Because he ate too many sweets"},{"key":"C","text_hi":"सर्कस देखने जाने के लिए","text_en":"To go watch a circus"},{"key":"D","text_hi":"नए कपड़े माँगने के लिए","text_en":"To demand new clothes"}]$json$::jsonb, 'A',
    'कल स्कूल खुलने वाला था और मोहन ने महीने भर केवल मौज-मस्ती की थी।', 'School was reopening the next morning after a month of play.',
    'मोहन ने छुट्टियों का गृहकार्य पूरा नहीं किया था, इसलिए स्कूल से बचने के लिए पेटदर्द का बहाना किया।', 'Mohan feigned illness to avoid facing his teacher with unfinished homework.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'श्रीराम-समुद्र प्रसंग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'भगवान श्रीराम कितने दिनों तक समुद्र के किनारे बैठकर विनम्रता से मार्ग माँगते रहे?',
    'For how many days did Lord Rama humbly request passage from the ocean?',
    $json$[{"key":"A","text_hi":"एक दिन","text_en":"One day"},{"key":"B","text_hi":"तीन दिन","text_en":"Three days"},{"key":"C","text_hi":"पाँच दिन","text_en":"Five days"},{"key":"D","text_hi":"दस दिन","text_en":"Ten days"}]$json$::jsonb, 'B',
    '"तीन दिवस तक पंथ माँगते रघुपति सिंधु किनारे" पंक्ति देखें।', 'Recall the verse "Teen divas tak panth maangte Raghupati sindhu kinare".',
    'श्रीराम तीन दिनों तक समुद्र से अनुनय-विनय करते रहे।', 'Rama prayed politely to the ocean for three days.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'हिमशुक न्याय-परीक्षा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"हिमशुक" कहानी में किस राजकुमार ने विदर्भ के राजा व तोते की कथा सुनाकर परीक्षा जीती?',
    'Which prince narrated the story of Vidarbha’s king and Himshuk to win the justice test?',
    $json$[{"key":"A","text_hi":"प्रथम राजकुमार ने","text_en":"The first prince"},{"key":"B","text_hi":"द्वितीय राजकुमार ने","text_en":"The second prince"},{"key":"C","text_hi":"तृतीय (तीसरे) राजकुमार ने","text_en":"The third prince"},{"key":"D","text_hi":"महामंत्री के पुत्र ने","text_en":"The chief minister’s son"}]$json$::jsonb, 'C',
    'अवध के राजा के सबसे छोटे और सबसे विवेकशील पुत्र।', 'The youngest and wisest son of the King of Awadh.',
    'तीसरे राजकुमार ने हिमशुक की कथा सुनाकर निष्पक्ष न्याय का सिद्धांत समझाया।', 'The third prince won the test with the parable of Himshuk.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'ऐसे-ऐसे असली निदान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'एकांकी "ऐसे-ऐसे" में मोहन की वास्तविक बीमारी को किसने सही-सही पहचान लिया?',
    'Who accurately identified Mohan’s true condition in "Aise-Aise"?',
    $json$[{"key":"A","text_hi":"वैद्य जी ने","text_en":"The Vaidya"},{"key":"B","text_hi":"डॉक्टर साहब ने","text_en":"The Doctor"},{"key":"C","text_hi":"पड़ोसी दीनानाथ ने","text_en":"Neighbour Dinanath"},{"key":"D","text_hi":"मास्टर जी ने","text_en":"Masterji"}]$json$::jsonb, 'D',
    'वे मोहन के विद्यालय से हालचाल जानने आए थे।', 'He came from Mohan’s school to check on him.',
    'मास्टर जी ने तुरंत समझ लिया कि मोहन को पेटदर्द नहीं बल्कि गृहकार्य न करने का डर है।', 'Masterji saw right through Mohan’s homework excuse.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'Exam Pool: दिनकर स्रोत ग्रंथ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"शक्ति और क्षमा" कविता राष्ट्रकवि दिनकर के किस प्रसिद्ध काव्य-ग्रंथ से संकलित है?',
    '"Shakti Aur Kshama" is excerpted from which famous poetic work of Dinkar?',
    $json$[{"key":"A","text_hi":"कुरुक्षेत्र","text_en":"Kurukshetra"},{"key":"B","text_hi":"पदावली","text_en":"Padavali"},{"key":"C","text_hi":"बीजक","text_en":"Bijak"},{"key":"D","text_hi":"मेरा परिवार","text_en":"Mera Parivar"}]$json$::jsonb, 'A',
    'महाभारत युद्ध के उपरांत भीष्म-युधिष्ठिर संवाद पर आधारित प्रबंधकाव्य।', 'The epic dialogue between Bhishma and Yudhishthira after Mahabharata.',
    '"शक्ति और क्षमा" दिनकर के प्रसिद्ध प्रबंधकाव्य "कुरुक्षेत्र" का अंश है।', 'It is taken from Dinkar’s renowned work *Kurukshetra*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'Exam Pool: हिमशुक लेखक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'किसलय भाग-2 के पाठ 14 "हिमशुक" कहानी के लेखक कौन हैं?',
    'Who is the author of Lesson 14 "Himshuk" in Kislay Part-2?',
    $json$[{"key":"A","text_hi":"सुदर्शन","text_en":"Sudarshan"},{"key":"B","text_hi":"शंकर","text_en":"Shankar"},{"key":"C","text_hi":"सुधा","text_en":"Sudha"},{"key":"D","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"}]$json$::jsonb, 'B',
    'अवध के तीन राजकुमारों और तोते की कथा के लेखक।', 'The writer of the royal parrot justice story.',
    '"हिमशुक" कहानी के लेखक शंकर हैं।', 'Shankar wrote the story "Himshuk".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'Exam Pool: वैद्य जी का निदान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'एकांकी "ऐसे-ऐसे" में वैद्य जी ने मोहन की नाड़ी देखकर क्या बीमारी बताई थी?',
    'In "Aise-Aise", what ailment did the Vaidya diagnose after checking Mohan’s pulse?',
    $json$[{"key":"A","text_hi":"मलेरिया बुखार","text_en":"Malaria fever"},{"key":"B","text_hi":"आँखों की कमज़ोरी","text_en":"Weak eyesight"},{"key":"C","text_hi":"वात का प्रकोप","text_en":"Vaat imbalance (wind disorder)"},{"key":"D","text_hi":"पैर की मोच","text_en":"Sprained foot"}]$json$::jsonb, 'C',
    'उन्होंने इसके लिए गरम पानी के साथ आयुर्वेदिक पुड़िया दी थी।', 'He prescribed herbal powder with warm water for this Ayurvedic condition.',
    'वैद्य जी ने मोहन के पेटदर्द को "वात का प्रकोप" बताया था।', 'The Vaidya diagnosed Mohan’s condition as "vaat ka prakop".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'Exam Pool: दिनकर जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'राष्ट्रकवि रामधारी सिंह दिनकर का जन्म बिहार के किस गाँव एवं जिले में हुआ था?',
    'In which village and district of Bihar was Rashtrakavi Ramdhari Singh Dinkar born?',
    $json$[{"key":"A","text_hi":"जगदीशपुर, भोजपुर","text_en":"Jagdishpur, Bhojpur"},{"key":"B","text_hi":"बिसफी, मधुबनी","text_en":"Bisfi, Madhubani"},{"key":"C","text_hi":"तारेगना, पटना","text_en":"Taregna, Patna"},{"key":"D","text_hi":"सिमरिया, बेगूसराय","text_en":"Simaria, Begusarai"}]$json$::jsonb, 'D',
    'गंगा तट के निकट स्थित बेगूसराय जिले का प्रसिद्ध ग्राम।', 'Famous village on the Ganga bank in Begusarai district.',
    'रामधारी सिंह दिनकर का जन्म 23 सितंबर 1908 को बिहार के बेगूसराय जिले के सिमरिया गाँव में हुआ था।', 'Dinkar was born in Simaria, Begusarai district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    'कहानी "हिमशुक" से हमें न्याय और निर्णय के विषय में क्या महत्वपूर्ण शिक्षा मिलती है?',
    'What crucial lesson about justice and decision-making does the story "Himshuk" teach us?',
    NULL, NULL,
    'विदर्भ के राजा की भूल (बिना जाँच हिमशुक का वध) और निष्पक्ष जाँच का सिद्धांत लिखें।', 'Cite the King of Vidarbha’s hasty mistake and the principle of thorough proof.',
    NULL, NULL,
    'लेखक **शंकर** की कहानी *"हिमशुक"* हमें न्याय का अत्यंत महत्वपूर्ण सिद्धांत सिखाती है:
1. **जल्दबाज़ी का दुष्परिणाम:** विदर्भ के राजा ने बिना सच्चाई जाने क्रोध में अपने वफादार तोते हिमशुक को मार डाला और बाद में सत्य जानने पर जीवन भर पछताते रहे।
2. **न्याय का नियम:** किसी भी व्यक्ति को **बिना पूरी छानबीन और ठोस प्रमाण के दोषी नहीं ठहराना चाहिए**; शांत विवेक से ही सच्चा न्याय संभव है।', '**Shankar’s** story *"Himshuk"* imparts a vital rule of justice:
1. **Danger of Haste:** The King of Vidarbha slew his faithful parrot Himshuk in blind fury without knowing a snake had poisoned the fruit, leading to lifelong remorse.
2. **True Justice:** No one should ever be blamed or punished without **calm inquiry and solid proof**.',
    $json$[{"cue_hi":"विदर्भ के राजा ने क्रोध में निर्दोष हिमशुक को मारा","cue_en":"Vidarbha’s king killed innocent Himshuk in anger"},{"cue_hi":"सिद्धांत: बिना पूर्ण जाँच व प्रमाण के दंड न दें","cue_en":"Rule: Never punish without complete proof"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विदर्भ के राजा द्वारा बिना जाँच हिमशुक को दंड देने के प्रसंग का उल्लेख","criterion_en":"Referring to Vidarbha king’s hasty punishment of Himshuk"},{"step_no":2,"marks":1,"criterion_hi":"पूर्ण जाँच, विवेक और प्रमाण के बाद ही न्याय करने की शिक्षा","criterion_en":"Stating the moral of calm verification before judgment"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0006-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch6', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    '"शक्ति और क्षमा" कविता का सारांश अपने शब्दों में लिखते हुए स्पष्ट कीजिए कि कवि ने क्षमा के साथ शक्ति को क्यों अनिवार्य माना है।',
    'Summarize "Shakti Aur Kshama" in your own words and explain why the poet deems strength indispensable alongside forgiveness.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: कवि व संदर्भ, पांडव-कौरव प्रसंग, भुजंग का गरल दृष्टांत, तथा श्रीराम-समुद्र प्रसंग व निष्कर्ष।', 'Organize in 4 parts: Poet & context, Pandava-Kaurava lesson, venomous serpent simile, and Rama-ocean episode + conclusion.',
    NULL, NULL,
    'बिहार के गौरव राष्ट्रकवि **रामधारी सिंह दिनकर** द्वारा रचित *"शक्ति और क्षमा"* (*कुरुक्षेत्र* से संकलित) ओजस्वी विचारप्रधान कविता है।
1. **कौरव-पांडव प्रसंग:** कवि बताते हैं कि पांडवों ने क्षमा, दया, तप और त्याग का पूरा सहारा लिया, फिर भी अहंकारी दुर्योधन ने उनकी विनम्रता को कायरता समझा और शांति-प्रस्ताव ठुकरा दिया।
2. **विषधर भुजंग का दृष्टांत:** दिनकर जी स्पष्ट करते हैं कि *"क्षमा शोभती उस भुजंग को जिसके पास गरल हो।"* जो साँप बिना दाँत और बिना विष का है, उसकी सरलता का कोई महत्व नहीं। शक्तिशाली द्वारा की गई क्षमा ही पूजनीय होती है।
3. **श्रीराम और समुद्र प्रसंग:** लंका जाने के लिए भगवान श्रीराम तीन दिनों तक समुद्र के किनारे विनम्र प्रार्थना करते रहे, किंतु समुद्र ने मार्ग नहीं दिया। जब श्रीराम ने क्रोधित होकर अग्निबाण चढ़ाया, तब समुद्र स्वयं चरणों में आ गिरा।
4. **केंद्रीय संदेश:** इस प्रकार कवि सिद्ध करते हैं कि विनम्रता और संधि-वचन का सम्मान तभी होता है जब उसके पीछे विजय की शक्ति हो। अतः आत्मसम्मान और शांति की रक्षा हेतु शक्ति और क्षमा दोनों का संतुलन आवश्यक है।', 'Composed by Bihar’s Rashtrakavi **Ramdhari Singh Dinkar** (from *Kurukshetra*), *"Shakti Aur Kshama"* is a stirring philosophical poem.
1. **Pandava-Kaurava Context:** Despite the Pandavas’ patience, mercy, and restraint, arrogant Duryodhana mistook their humility for cowardice.
2. **The Venomous Serpent:** Forgiveness honours only the serpent possessing venom (*garal*); a toothless snake’s meekness commands no respect.
3. **Rama & The Ocean:** Lord Rama prayed humbly to the ocean for three days without success; only when he raised his fiery arrow did the ocean bow at his feet.
4. **Conclusion:** Peace treaties and humility carry dignity only when backed by the power to win. Thus strength and mercy must go hand in hand.',
    $json$[{"cue_hi":"कवि: दिनकर (कुरुक्षेत्र) | दुर्योधन ने क्षमा को कायरता समझा","cue_en":"Dinkar (Kurukshetra) | Duryodhana mistook mercy for weakness"},{"cue_hi":"गरल वाला भुजंग बनाम दंतहीन साँप","cue_en":"Venomous serpent vs. toothless snake"},{"cue_hi":"श्रीराम: 3 दिन अनुनय -> चौथे दिन अग्निबाण -> समुद्र नतमस्तक","cue_en":"Rama: 3-day plea -> fiery arrow -> ocean bows"},{"cue_hi":"निष्कर्ष: शक्ति के साथ ही क्षमा व संधि-वचन पूजनीय","cue_en":"Conclusion: Mercy & peace are respected when backed by strength"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि, कुरुक्षेत्र संदर्भ और कौरव-पांडव प्रसंग का परिचय","criterion_en":"Poet, Kurukshetra context, and Pandava-Kaurava reference"},{"step_no":2,"marks":1.5,"criterion_hi":"विषधर भुजंग और दंतहीन साँप के दृष्टांत की सटीक व्याख्या","criterion_en":"Accurate explanation of the venomous vs. toothless serpent simile"},{"step_no":3,"marks":1.5,"criterion_hi":"श्रीराम द्वारा 3 दिन अनुनय और अग्निबाण से समुद्र के झुकने का वर्णन","criterion_en":"Rama’s 3-day prayer and ocean’s surrender before the fiery arrow"},{"step_no":4,"marks":1,"criterion_hi":"शांति व क्षमा हेतु शक्ति की अनिवार्यता का स्पष्ट निष्कर्ष","criterion_en":"Concluding synthesis on strength sustaining peace and mercy"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-9-SIL-NHI-CH7 — Boodhi Prithvi Ka Dukh (Nirmala Putul), Sona (Mahadevi Verma) & Hiuen Tsang’s India Journey
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: बूढ़ी पृथ्वी का दुख, सोना एवं हुएनत्सांग की यात्रा (पाठ 16–18)",
  "title_en": "30-Second Mindmap: Boodhi Prithvi Ka Dukh, Sona & Hiuen Tsang (Lessons 16–18)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-7-root",
    "label_hi": "प्रकृति, प्राणी-प्रेम व नालंदा का गौरव",
    "label_en": "Ecology, Animal Compassion & Nalanda’s Glory",
    "subtitle_hi": "किसलय भाग-2, पाठ 16–18 · निर्मला पुतुल · महादेवी वर्मा · हुएनत्सांग",
    "subtitle_en": "Kislay Part-2, Ch 16–18 · Nirmala Putul · Mahadevi Verma · Hiuen Tsang"
  },
  "branches": [
    {
      "id": "nhl9-7-b1",
      "label_hi": "1. बूढ़ी पृथ्वी का दुख (पाठ 16)",
      "label_en": "1. Boodhi Prithvi Ka Dukh (L16)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-7-b1a",
          "label_hi": "कवयित्री: निर्मला पुतुल (संताली व हिंदी की आदिवासी कवयित्री)",
          "label_en": "Poetess: Nirmala Putul (Santhali & Hindi poetess)"
        },
        {
          "id": "nhl9-7-b1b",
          "label_hi": "पीड़ा: कुल्हाड़ियों से पेड़ों की चीत्कार, प्रदूषित नदियाँ व टूटते पहाड़",
          "label_en": "Sorrow: weeping trees, polluted rivers & blasted mountains"
        }
      ]
    },
    {
      "id": "nhl9-7-b2",
      "label_hi": "2. सोना — महादेवी वर्मा (पाठ 17)",
      "label_en": "2. Sona — Mahadevi Verma (L17)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-7-b2a",
          "label_hi": "विधा: रेखाचित्र / संस्मरण (\"मेरा परिवार\" से संकलित)",
          "label_en": "Genre: Literary Sketch (from \"Mera Parivar\")"
        },
        {
          "id": "nhl9-7-b2b",
          "label_hi": "सुनहरी हिरनी सोना: सुस्मिता द्वारा भेंट, छात्रावास-प्रेम व करुण अंत",
          "label_en": "Golden fawn Sona: gifted by Susmita, loved by students, tragic end"
        }
      ]
    },
    {
      "id": "nhl9-7-b3",
      "label_hi": "3. हुएनत्सांग की भारत यात्रा (पाठ 18)",
      "label_en": "3. Hiuen Tsang’s Journey (L18)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-7-b3a",
          "label_hi": "लेखक: बेलिंदर एवं हरिन्दर धनौआ | यात्री: चीनी बौद्ध विद्वान हुएनत्सांग",
          "label_en": "Authors: Balinder & Harinder Dhanoa | Traveller: Chinese scholar Hiuen Tsang"
        },
        {
          "id": "nhl9-7-b3b",
          "label_hi": "काल: 7वीं सदी (सम्राट हर्षवर्धन) | यात्रा-ग्रंथ: सी-यू-की",
          "label_en": "Era: 7th century (Emperor Harshavardhana) | Book: Si-Yu-Ki"
        }
      ]
    },
    {
      "id": "nhl9-7-b4",
      "label_hi": "4. बिहार का गौरव — नालंदा विश्वविद्यालय",
      "label_en": "4. Pride of Bihar — Nalanda University",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-7-b4a",
          "label_hi": "कुलपति आचार्य शीलभद्र के सान्निध्य में हुएनत्सांग ने अध्ययन किया",
          "label_en": "Studied under Vice-Chancellor Acharya Shilbhadra at Nalanda"
        },
        {
          "id": "nhl9-7-b4b",
          "label_hi": "हज़ारों छात्र, विशाल पुस्तकालय और कठोर प्रवेश परीक्षा की प्रशंसा",
          "label_en": "Praised Nalanda’s thousands of scholars, vast libraries & strict entry"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-7-sec1",
    "order": 1,
    "heading_hi": "1. बूढ़ी पृथ्वी का दुख (निर्मला पुतुल): पर्यावरण पीड़ा एवं कविता का भावार्थ",
    "heading_en": "1. Boodhi Prithvi Ka Dukh (Nirmala Putul): Ecological Grief & Meaning",
    "analogy_hi": "सोचिए यदि कोई हमारे घर की बुज़ुर्ग दादी के हरे-भरे आँगन को उजाड़ दे और उनके पीने के कुएँ में कूड़ा डाल दे, तो उन्हें कितना दुख होगा! संताल परगना (झारखंड-बिहार सीमा) की कवयित्री **निर्मला पुतुल** ने हमारी इस धरती को **\"बूढ़ी पृथ्वी\"** के रूप में देखा है जो पेड़ों की कटाई और नदियों के प्रदूषण पर रात के सन्नाटे में सिसकती है।",
    "analogy_en": "Just as an elderly grandmother aches if her courtyard trees are chopped down and her well polluted, poetess Nirmala Putul imagines Mother Earth as an ageing mother weeping silently over felled forests and dying rivers.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बूढ़ी पृथ्वी का दुख — मानव लोभ से पृथ्वी की पीड़ा तक",
      "title_en": "Boodhi Prithvi Ka Dukh — From Human Greed to Earth’s Suffering",
      "caption_hi": "निर्मला पुतुल की कविता में वर्णित चार प्रमुख पर्यावरणीय संकट",
      "caption_en": "Four ecological crises mourned in Nirmala Putul’s poem",
      "direction": "LR",
      "steps": [
        {
          "id": "bp1",
          "label_hi": "1. पेड़ों की कटाई",
          "label_en": "1. Felling of Trees",
          "detail_hi": "सपनों में चमकती कुल्हाड़ियों से भयभीत वृक्षों की चीत्कार",
          "detail_en": "Trees screaming in fear of gleaming axes",
          "accent": "amber"
        },
        {
          "id": "bp2",
          "label_hi": "2. नदियों का रोना",
          "label_en": "2. Weeping Rivers",
          "detail_hi": "कचरे, रसायन और बाँधों से सूखती-प्रदूषित नदियाँ",
          "detail_en": "Rivers choked and polluted by human waste",
          "accent": "indigo"
        },
        {
          "id": "bp3",
          "label_hi": "3. पहाड़ों का विस्फोट",
          "label_en": "3. Blasted Mountains",
          "detail_hi": "खनन व बारूद से टूटकर बिखरते पर्वतों की पीड़ा",
          "detail_en": "Hills shattered into dust by mining blasts",
          "accent": "slate"
        },
        {
          "id": "bp4",
          "label_hi": "4. हमारा संवेदनशील संकल्प",
          "label_en": "4. Call to Conscience",
          "detail_hi": "पृथ्वी का दुख सुनें, वन-नदी बचाएँ और संतुलित जीवन अपनाएँ",
          "detail_en": "Hear Earth’s pain, protect forests & rivers",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "bp1",
          "to": "bp2",
          "label_hi": "असंतुलन",
          "label_en": "Imbalance"
        },
        {
          "from": "bp2",
          "to": "bp3",
          "label_hi": "विनाश",
          "label_en": "Destruction"
        },
        {
          "from": "bp3",
          "to": "bp4",
          "label_hi": "जागरूकता",
          "label_en": "Awakening"
        }
      ]
    },
    "concept_md_hi": "### कवयित्री परिचय — निर्मला पुतुल\n- **जन्म:** 6 मार्च 1972, दुमका (संताल परगना); संताली और हिंदी की सशक्त आदिवासी कवयित्री जो प्रकृति, पर्यावरण और आदिवासी समाज की संवेदना को गहराई से व्यक्त करती हैं।\n\n### कविता \"बूढ़ी पृथ्वी का दुख\" का मूल भावार्थ\n1. **मनुष्य से मार्मिक प्रश्न:** कवयित्री पाठक से सीधे पूछती हैं — क्या तुमने कभी ध्यान से सुना है कि रात के सन्नाटे में हमारी यह करोड़ों वर्ष पुरानी **बूढ़ी पृथ्वी** कितनी व्यथित होकर सिसक रही है?\n2. **प्रकृति के जीवंत रूपक:**\n   - **पेड़ों की चीत्कार:** जंगल के पेड़ मानो अपनी बाहें फैलाकर प्रार्थना कर रहे हैं; उनके सपनों में चमकती **कुल्हाड़ियों** का भय मंडराता है।\n   - **नदियों की उदासी:** जिन नदियों ने सभ्यताओं को पाला, उन्हें मनुष्य ने गंदा और उथला कर दिया है; मानो कोई नदी अपनी व्यथा सुनाते हुए रो रही हो।\n   - **पहाड़ों का मौन दर्द:** खनन के बारूद से टूटकर बिखरते पत्थर और पहाड़ अपनी पीड़ा किसे सुनाएँ?\n3. **केंद्रीय संदेश:** यदि मनुष्य ने समय रहते अपनी असंवेदनशीलता छोड़कर प्रकृति के इस मौन दुख को नहीं समझा, तो पृथ्वी का विनाश स्वयं मानव जाति के अस्तित्व को संकट में डाल देगा।",
    "concept_md_en": "### Poetess — Nirmala Putul\n- Born 1972 in Dumka (Santhal Pargana); acclaimed Santhali and Hindi poetess voicing tribal ecological wisdom.\n\n### Core Meaning of \"Boodhi Prithvi Ka Dukh\"\n- Through piercing questions, she asks whether humans ever pause to hear ancient Mother Earth weeping in the quiet night: trees trembling at the flash of axes, rivers sobbing under pollution, and hills crumbling beneath explosives.\n- **Takeaway:** Protecting forests, water, and mountains is essential for humanity’s own survival.",
    "exam_tip_hi": "**\"बूढ़ी पृथ्वी का दुख\" की कवयित्री (निर्मला पुतुल)** और कविता में **\"पृथ्वी को बूढ़ी क्यों कहा गया है?\"** (करोड़ों वर्ष प्राचीन होने तथा मानव के दोहन से जर्जर-थकित होने के कारण) — ये दो सबसे महत्वपूर्ण प्रश्न हैं।",
    "exam_tip_en": "Remember poetess **Nirmala Putul** and why Earth is called \"ageing/old\" (ancient yet exhausted by relentless human exploitation).",
    "glossary_terms": [
      {
        "term_hi": "चीत्कार",
        "term_en": "Agonized Cry / Scream",
        "pronunciation_hi": "चीत्-कार",
        "definition_hi": "अत्यधिक पीड़ा या भय से निकली करुण चीख।",
        "definition_en": "A piercing cry of pain or terror."
      },
      {
        "term_hi": "दोहन",
        "term_en": "Exploitation / Overuse",
        "pronunciation_hi": "दो-हन",
        "definition_hi": "प्रकृति के संसाधनों का स्वार्थपूर्ण व अनियंत्रित उपयोग।",
        "definition_en": "Selfish, unchecked extraction of natural resources."
      }
    ],
    "quick_check": {
      "q_hi": "निर्मला पुतुल के अनुसार पेड़ों को सपनों में किसका भय सताता है?",
      "q_en": "According to Nirmala Putul, what terrifies trees in their dreams?",
      "answer_hi": "पेड़ों को सपनों में **चमकती हुई कुल्हाड़ियों** (काटे जाने) का भय सताता है।",
      "answer_en": "Trees are haunted by the fear of **gleaming axes** cutting them down."
    }
  },
  {
    "id": "nhl9-7-sec2",
    "order": 2,
    "heading_hi": "2. सोना (महादेवी वर्मा): सुनहरी हिरनी का मर्मस्पर्शी रेखाचित्र",
    "heading_en": "2. Sona (Mahadevi Verma): Tender Literary Sketch of the Golden Fawn",
    "analogy_hi": "बिहार के गाँवों में जब किसी घर में बछड़ा या बकरी का छोटा बच्चा जन्म लेता है, तो बच्चे उसे बड़े लाड़-प्यार से चारा खिलाते हैं और नाम रखते हैं। ठीक उसी कोमल ममत्व के साथ **\"आधुनिक मीरा\" महादेवी वर्मा** ने **\"सोना\"** नाम की अनाथ हिरनी को पाला और उसकी कहानी को साहित्य में अमर बना दिया।",
    "analogy_en": "With the same affection rural families shower on a newborn calf or kid, Mahadevi Verma (\"Modern Meera\") raised an orphaned golden fawn named Sona and immortalized her grace in Hindi literature.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "रेखाचित्र \"सोना\" (महादेवी वर्मा) — आगमन से करुण विदाई तक",
      "title_en": "Literary Sketch \"Sona\" — From Arrival to Tragic Farewell",
      "caption_hi": "महादेवी वर्मा के प्रसिद्ध संग्रह \"मेरा परिवार\" का अविस्मरणीय अंश",
      "caption_en": "Unforgettable sketch from Mahadevi Verma’s collection \"Mera Parivar\"",
      "events": [
        {
          "year": "1. आगमन",
          "title_hi": "सुस्मिता द्वारा अनाथ हिरन-शावक की भेंट",
          "title_en": "Orphaned Fawn Brought by Susmita",
          "detail_hi": "शिकारियों ने जंगल में हिरनी माँ को मार डाला; डॉ. धीरेंद्रनाथ बसु की पौत्री सुस्मिता ने उस कोमल शावक को महादेवी जी को सौंपा।",
          "detail_en": "After hunters killed her mother, Susmita entrusted the tiny golden fawn to Mahadevi Verma.",
          "highlight": true
        },
        {
          "year": "2. नामकरण व सौंदर्य",
          "title_hi": "सुनहरे रंग के कारण \"सोना\" नाम",
          "title_en": "Named \"Sona\" for Her Golden Coat",
          "detail_hi": "सुनहले रेशमी रोएँ, बड़ी-बड़ी काली कजरारी आँखें, पतली सुडौल टाँगें और लंबी ग्रीवा ने सबका मन मोह लिया।",
          "detail_en": "Her golden fur, large dark eyes, slender legs, and graceful neck enchanted everyone."
        },
        {
          "year": "3. स्नेह व चंचलता",
          "title_hi": "छात्रावास की छात्राओं व अन्य पालतू जीवों से प्रेम",
          "title_en": "Bond with Hostel Students & Other Pets",
          "detail_hi": "सोना कच्चे चने, भीगी दाल व दूध-रोटी खाती; छात्राओं के साथ खेलती और कुत्ते हेमंत व बिल्ली गोधूलि से घुलमिल गई।",
          "detail_en": "She relished soaked gram and milk-roti, played with students, and befriended dog Hemant and cat Godhuli."
        },
        {
          "year": "4. करुण अंत",
          "title_hi": "बद्रीनाथ यात्रा के दौरान रस्सी में उलझकर मृत्यु",
          "title_en": "Tragic Death During Badrinath Pilgrimage",
          "detail_hi": "महादेवी जी की अनुपस्थिति में माली द्वारा बाँधी गई लंबी रस्सी में छलाँग लगाते समय उलझकर सोना ने प्राण त्याग दिए।",
          "detail_en": "While Mahadevi was away in Badrinath, Sona tragically entangled herself in her tether while leaping.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### लेखिका परिचय — महादेवी वर्मा (\"आधुनिक युग की मीरा\")\n- **जन्म:** 26 मार्च 1907, फर्रुखाबाद (उ.प्र.); छायावाद के चार प्रमुख स्तंभों में एक; **ज्ञानपीठ पुरस्कार** (*यामा*) एवं पद्म विभूषण से सम्मानित।\n- **स्रोत-संग्रह:** *मेरा परिवार* (जिसमें गिल्लू, नीलकंठ, गौरा और सोना जैसे मूक प्राणियों के रेखाचित्र संकलित हैं)।\n\n### \"सोना\" रेखाचित्र के प्रमुख आकर्षण\n1. **मानव की क्रूरता बनाम करुणा:** एक ओर शिकारी अपने मनोरंजन के लिए निर्दोष हिरनी का वध कर देते हैं, तो दूसरी ओर सुस्मिता और महादेवी वर्मा अनाथ हिरन-शावक को माँ जैसा स्नेह देकर बचाते हैं।\n2. **सोना का व्यवहार:** उसे **दूध-रोटी, भीगे चने और हरी पत्तियाँ** बहुत प्रिय थीं। उसे महादेवी जी के प्रति इतना लगाव था कि वह उनके पैरों के पास बैठ जाती और सिर सहलाने पर आँखें मूँद लेती। छात्रावास की बालिकाओं को वह बहुत प्यारी थी।\n3. **करुण विदाई और संकल्प:** महादेवी जी जब बद्रीनाथ की यात्रा पर गईं, तब माली ने सोना को भागने से रोकने के लिए लंबी रस्सी से बाँध दिया। एक दिन उछाल भरने के प्रयास में वह रस्सी में फँसकर गिर पड़ी और उसकी मृत्यु हो गई। महादेवी जी ने निश्चय किया कि वे अब कभी हिरन नहीं पालेंगी क्योंकि बंधन स्वतंत्र वन्य जीवों के प्राण ले लेता है।",
    "concept_md_en": "### Author — Mahadevi Verma (\"Modern Meera\")\n- Born 1907; Jnanpith Awardee and pillar of Chhayavad. *\"Sona\"* comes from her celebrated collection *Mera Parivar*.\n- Contrasting hunters’ cruelty with boundless empathy, Mahadevi captures Sona’s golden beauty, love for soaked gram and hostel girls, and her heartbreaking death tangled in a rope while Mahadevi was away in Badrinath—proving that wild creatures suffer in captivity.",
    "exam_tip_hi": "**\"सोना\" की लेखिका (महादेवी वर्मा)**, **विधा (रेखाचित्र / संस्मरण)**, **सोना किस प्राणी का नाम है (हिरनी)** और **लेखिका किस यात्रा पर गई थीं (बद्रीनाथ यात्रा)** — ये चारों OMR प्रश्न पक्के याद करें।",
    "exam_tip_en": "Remember: author **Mahadevi Verma**, genre **Rekhachitra (sketch)**, animal **fawn/deer (hirni)**, and trip **Badrinath**.",
    "glossary_terms": [
      {
        "term_hi": "रेखाचित्र",
        "term_en": "Literary Portrait / Sketch",
        "pronunciation_hi": "रे-खा-चि-त्र",
        "definition_hi": "शब्दों के माध्यम से किसी व्यक्ति या प्राणी का सजीव, संवेदनशील चित्रण।",
        "definition_en": "A vivid, compassionate word-portrait of a person or creature."
      },
      {
        "term_hi": "शावक",
        "term_en": "Young One / Fawn",
        "pronunciation_hi": "शा-वक",
        "definition_hi": "किसी वन्य पशु (जैसे हिरन या सिंह) का छोटा बच्चा।",
        "definition_en": "The young offspring of a wild animal such as a deer."
      }
    ],
    "quick_check": {
      "q_hi": "अनाथ हिरन-शावक \"सोना\" को महादेवी वर्मा के पास किसने पहुँचाया था?",
      "q_en": "Who brought the orphaned fawn \"Sona\" to Mahadevi Verma?",
      "answer_hi": "डॉ. धीरेंद्रनाथ बसु की पौत्री **सुस्मिता** ने (जब शिकारियों ने सोना की माँ को मार डाला था)।",
      "answer_en": "**Susmita** (granddaughter of Dr. Dhirendranath Basu), after hunters killed Sona’s mother."
    }
  },
  {
    "id": "nhl9-7-sec3",
    "order": 3,
    "heading_hi": "3. हुएनत्सांग की भारत यात्रा: चीनी यात्री की साधना और नालंदा विश्वविद्यालय का गौरव",
    "heading_en": "3. Hiuen Tsang’s Journey to India: Scholarly Quest & Glory of Nalanda University",
    "analogy_hi": "आज भी बिहार के **नालंदा** के विशाल प्राचीन खंडहरों को देखकर दुनिया भर से पर्यटक चकित रह जाते हैं। सोचिए 1400 साल पहले, जब न ट्रेन थी न हवाई जहाज, तब चीन का एक युवा विद्वान **हुएनत्सांग** हज़ारों किलोमीटर रेगिस्तान और बर्फीले पहाड़ पैदल पार करके केवल बिहार के **नालंदा विश्वविद्यालय** में पढ़ने भारत आया था!",
    "analogy_en": "Fourteen centuries ago—without trains or planes—Chinese scholar Hiuen Tsang trekked thousands of kilometres across deserts and snowy passes solely to study at Bihar’s legendary **Nalanda University**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "हुएनत्सांग की ऐतिहासिक भारत यात्रा (629–645 ई.) और नालंदा प्रवास",
      "title_en": "Hiuen Tsang’s Historic Journey to India (629–645 CE) & Nalanda Stay",
      "caption_hi": "चीन से गोबी मरुस्थल, कन्नौज (सम्राट हर्षवर्धन) होते हुए नालंदा (बिहार) तक ज्ञान-यात्रा",
      "caption_en": "Scholarly trek from China via Gobi Desert & Kannauj to Nalanda (Bihar)",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 212,
          "rx": 14,
          "fill": "#EFF6FF",
          "stroke": "#93C5FD",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 28,
          "y": 74,
          "width": 128,
          "height": 92,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 92,
          "y": 102,
          "text_hi": "1. चीन से प्रस्थान",
          "text_en": "1. Left China",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 92,
          "y": 126,
          "text_hi": "629 ई. · गोबी",
          "text_en": "629 CE · Gobi",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 92,
          "y": 146,
          "text_hi": "मरुस्थल व पहाड़",
          "text_en": "Desert & passes",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 158,
          "y1": 120,
          "x2": 184,
          "y2": 120,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 188,
          "y": 74,
          "width": 132,
          "height": 92,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 254,
          "y": 102,
          "text_hi": "2. सम्राट हर्षवर्धन",
          "text_en": "2. King Harsha",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 254,
          "y": 126,
          "text_hi": "कन्नौज व प्रयाग",
          "text_en": "Kannauj & Prayag",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 254,
          "y": 146,
          "text_hi": "धर्मसभा सम्मान",
          "text_en": "Royal honours",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 322,
          "y1": 120,
          "x2": 348,
          "y2": 120,
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 352,
          "y": 58,
          "width": 144,
          "height": 124,
          "rx": 12,
          "fill": "#065F46",
          "stroke": "#064E3B",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 424,
          "y": 88,
          "text_hi": "3. नालंदा (बिहार)",
          "text_en": "3. Nalanda (Bihar)",
          "fill": "#FDE68A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 424,
          "y": 114,
          "text_hi": "आचार्य शीलभद्र",
          "text_en": "Acharya Shilbhadra",
          "fill": "#FFFFFF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 424,
          "y": 136,
          "text_hi": "10,000 छात्र व",
          "text_en": "10,000 scholars &",
          "fill": "#FFFFFF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 424,
          "y": 158,
          "text_hi": "विश्वस्तरीय शिक्षा",
          "text_en": "global university",
          "fill": "#A7F3D0",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 498,
          "y1": 120,
          "x2": 520,
          "y2": 120,
          "stroke": "#065F46",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 524,
          "y": 74,
          "width": 88,
          "height": 92,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 568,
          "y": 104,
          "text_hi": "4. वापसी",
          "text_en": "4. Return",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 568,
          "y": 128,
          "text_hi": "645 ई.",
          "text_en": "645 CE",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 568,
          "y": 148,
          "text_hi": "सी-यू-की",
          "text_en": "Si-Yu-Ki",
          "fill": "#5B21B6",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### यात्रा-वृत्तांत का सार (लेखक: बेलिंदर एवं हरिन्दर धनौआ)\n- **हुएनत्सांग कौन थे?** 7वीं शताब्दी में चीन से भारत आए महान बौद्ध भिक्षु, दार्शनिक और यात्री (इन्हें **यात्रियों का राजकुमार** भी कहा जाता है)। उन्होंने लगभग **16 वर्ष (629–645 ई.)** भारत-यात्रा और बौद्ध ग्रंथों के अध्ययन में बिताए।\n- **दुर्गम यात्रा का साहस:** चीन के सम्राट की अनुमति के बिना भी वे ज्ञान की प्यास के कारण दुर्गम **गोबी मरुस्थल**, बर्फीले दर्रों, डाकुओं और भूख-प्यास का सामना करते हुए भारत पहुँचे।\n- **नालंदा विश्वविद्यालय (बिहार) का स्वर्णिम वर्णन:**\n  - हुएनत्सांग बिहार के **नालंदा विश्वविद्यालय** में वर्षों तक रहे और महान कुलपति **आचार्य शीलभद्र** से योगशास्त्र, न्याय और संस्कृत का अध्ययन किया।\n  - उन्होंने लिखा कि नालंदा में लगभग **10,000 विद्यार्थी** और **1,500–2,000 आचार्य** थे; शिक्षा, भोजन और आवास पूर्णतः **निःशुल्क** था तथा प्रवेश-द्वार पर द्वार-पंडित अत्यंत कठिन मौखिक परीक्षा लेते थे।\n- **भारत-वर्णन (*सी-यू-की*):** सम्राट **हर्षवर्धन** के समय भारत अत्यंत समृद्ध, शांत और सत्यनिष्ठ था। लौटते समय हुएनत्सांग अपने साथ सैकड़ों बौद्ध पांडुलिपियाँ व बुद्ध प्रतिमाएँ चीन ले गए और अपना अमर यात्रा-वृत्तांत ***सी-यू-की*** लिखा।",
    "concept_md_en": "### Travelogue Summary (Authors: Balinder & Harinder Dhanoa)\n- **Hiuen Tsang (Xuanzang):** Famous 7th-century Chinese Buddhist scholar (\"Prince of Pilgrims\") who spent ~16 years (629–645 CE) travelling and studying in India during **Emperor Harshavardhana’s** reign.\n- **Nalanda University (Bihar):** Studied under Vice-Chancellor **Acharya Shilbhadra**; vividly documented Nalanda’s free tuition, 10,000 students, vast libraries, and rigorous entrance interviews.\n- **Legacy:** Returned to China in 645 CE with hundreds of Sanskrit manuscripts and composed his famous travelogue ***Si-Yu-Ki***.",
    "exam_tip_hi": "अहिन्दी OMR में बार-बार पूछे जाने वाले 4 तथ्य: हुएनत्सांग किस देश के यात्री थे (**चीन**), किस सम्राट के काल में आए (**हर्षवर्धन**), बिहार के किस विश्वविद्यालय में पढ़े (**नालंदा विश्वविद्यालय, आचार्य शीलभद्र**), और यात्रा-ग्रंथ का नाम (**सी-यू-की**)।",
    "exam_tip_en": "Four sure-shot OMR points: country (**China**), emperor (**Harshavardhana**), Bihar university (**Nalanda under Acharya Shilbhadra**), book (**Si-Yu-Ki**).",
    "glossary_terms": [
      {
        "term_hi": "यात्रा-वृत्तांत",
        "term_en": "Travelogue",
        "pronunciation_hi": "या-त्रा वृ-त्तां-त",
        "definition_hi": "किसी यात्रा के दौरान देखे गए स्थानों, संस्कृति व अनुभवों का रोचक साहित्यिक विवरण।",
        "definition_en": "A literary narrative chronicling places, culture, and experiences from a journey."
      },
      {
        "term_hi": "पांडुलिपि",
        "term_en": "Manuscript",
        "pronunciation_hi": "पां-डु-लि-पि",
        "definition_hi": "प्राचीन काल में ताड़पत्र या भोजपत्र पर हाथ से लिखा गया ग्रंथ।",
        "definition_en": "An ancient handwritten text on palm leaf or birch bark."
      }
    ],
    "quick_check": {
      "q_hi": "हुएनत्सांग ने बिहार के नालंदा विश्वविद्यालय में किस प्रसिद्ध कुलपति से शिक्षा ग्रहण की थी?",
      "q_en": "Under which renowned Vice-Chancellor did Hiuen Tsang study at Nalanda University?",
      "answer_hi": "महान विद्वान और कुलपति **आचार्य शीलभद्र** से।",
      "answer_en": "Under the great scholar **Acharya Shilbhadra**."
    }
  },
  {
    "id": "nhl9-7-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 16, 17 व 18 का तुलनात्मक सार और व्याकरण अभ्यास",
    "heading_en": "4. Comparative Revision & Grammar Practice (Lessons 16, 17 & 18)",
    "analogy_hi": "पेड़-नदी की रक्षा (**बूढ़ी पृथ्वी का दुख**), मूक हिरनी से प्रेम (**सोना**), और ज्ञान की वैश्विक परंपरा (**हुएनत्सांग व नालंदा**) — तीनों पाठ हमारी भारतीय संवेदना और गौरव को जोड़ते हैं।",
    "analogy_en": "Protecting nature (Lesson 16), loving speechless creatures (Lesson 17), and honouring Bihar’s global scholarship at Nalanda (Lesson 18) unite compassion with heritage.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 16, 17 व 18 — एक-नज़र परीक्षा पुनरावलोकन",
      "title_en": "Lessons 16, 17 & 18 — Quick Exam Revision Matrix",
      "caption_hi": "विधा, रचनाकार और मुख्य तथ्यों की तुलना",
      "caption_en": "Comparison of genres, authors, and core facts",
      "headers_hi": [
        "पाठ संख्या व शीर्षक",
        "विधा एवं रचनाकार",
        "प्रमुख परीक्षा बिंदु"
      ],
      "headers_en": [
        "Lesson Title",
        "Genre & Author",
        "Key Exam Points"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 16: बूढ़ी पृथ्वी का दुख",
            "कविता — निर्मला पुतुल",
            "पेड़ों की चीत्कार, चमकती कुल्हाड़ियाँ, रोती नदियाँ व पर्यावरण संरक्षण।"
          ],
          "cells_en": [
            "L16: Boodhi Prithvi Ka Dukh",
            "Poem — Nirmala Putul",
            "Weeping trees, gleaming axes, polluted rivers, environmental protection."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17: सोना",
            "रेखाचित्र — महादेवी वर्मा",
            "मेरा परिवार संग्रह, सुनहरी हिरनी सोना, सुस्मिता, बद्रीनाथ यात्रा व पशु-प्रेम।"
          ],
          "cells_en": [
            "L17: Sona",
            "Literary Sketch — Mahadevi Verma",
            "Mera Parivar, golden fawn Sona, Susmita, Badrinath trip, animal empathy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 18: हुएनत्सांग की भारत यात्रा",
            "यात्रा-वृत्तांत — बेलिंदर एवं हरिन्दर धनौआ",
            "चीनी यात्री हुएनत्सांग, हर्षवर्धन, नालंदा विश्वविद्यालय, आचार्य शीलभद्र व सी-यू-की।"
          ],
          "cells_en": [
            "L18: Hiuen Tsang’s Journey",
            "Travelogue — Balinder & Harinder Dhanoa",
            "Chinese scholar Hiuen Tsang, Harsha, Nalanda University, Shilbhadra & Si-Yu-Ki."
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण एवं शब्द-निर्माण अभ्यास (पाठ 16–18 से)\n- **पर्यायवाची:** **पृथ्वी** = धरा, वसुधा, अवनि, धरती; **नदी** = सरिता, तटिनी, तरंगिणी; **पहाड़** = पर्वत, गिरि, नग, अचल; **हिरन** = मृग, कुरंग, सारंग।\n- **विलोम शब्द:** दुख × सुख, बूढ़ी × जवान (युवा), दया × निर्दयता, प्राचीन × नवीन (अर्वाचीन), स्वदेश × विदेश।\n- **समास पहचान:** **विश्वविद्यालय** = विश्व का विद्यालय (तत्पुरुष समास), **पशु-प्रेम** = पशुओं के प्रति प्रेम (तत्पुरुष समास), **वन-संपदा** = वन की संपदा।",
    "concept_md_en": "### Grammar & Vocabulary Drill (Lessons 16–18)\n- **Synonyms:** *Prithvi* = Dhara, Vasudha; *Nadi* = Sarita, Tatini; *Pahad* = Parvat, Giri; *Hiran* = Mrig, Sarang.\n- **Antonyms:** *Pracheen* x *Naveen*, *Swadesh* x *Videsh*.\n- **Samas:** *Vishwavidyalaya* (Tatpurush Samas).",
    "exam_tip_hi": "**\"हिरन\"** का पर्यायवाची (**मृग / कुरंग**) और **\"प्राचीन\"** का विलोम (**नवीन / अर्वाचीन**) परीक्षा के लिए ज़रूर दोहराएँ।",
    "exam_tip_en": "Revise synonym of *Hiran* (*Mrig*) and antonym of *Pracheen* (*Naveen / Arvacheen*).",
    "glossary_terms": [
      {
        "term_hi": "कुलपति",
        "term_en": "Vice-Chancellor / Chancellor",
        "pronunciation_hi": "कु-ल-प-ति",
        "definition_hi": "किसी विश्वविद्यालय का सर्वोच्च शैक्षणिक प्रमुख (नालंदा के कुलपति आचार्य शीलभद्र)।",
        "definition_en": "Chief academic head of a university (Acharya Shilbhadra at Nalanda)."
      },
      {
        "term_hi": "कजरारी",
        "term_en": "Kohl-Dark / Expressive",
        "pronunciation_hi": "क-ज-रा-री",
        "definition_hi": "काजल-सी काली और अत्यंत सुंदर (हिरनी सोना की आँखें)।",
        "definition_en": "Deep dark and captivating (describing Sona’s eyes)."
      }
    ],
    "quick_check": {
      "q_hi": "\"नदी\" और \"पहाड़\" के दो-दो पर्यायवाची शब्द लिखिए।",
      "q_en": "Write two synonyms each for \"Nadi\" (river) and \"Pahad\" (mountain).",
      "answer_hi": "नदी: **सरिता, तटिनी** | पहाड़: **पर्वत, गिरि**।",
      "answer_en": "Nadi: **Sarita, Tatini** | Pahad: **Parvat, Giri**."
    }
  },
  {
    "id": "nhl9-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 16 (बूढ़ी पृथ्वी का दुख), पाठ 17 (सोना) और पाठ 18 (हुएनत्सांग की भारत यात्रा) के संपूर्ण अभ्यास प्रश्नों के आदर्श समाधान नीचे प्रस्तुत हैं।",
    "analogy_en": "Complete model textbook solutions for Lessons 16, 17, and 18 follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 16, 17 व 18 के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Complete Exercise Solutions (Lessons 16, 17 & 18)",
      "caption_hi": "बोर्ड परीक्षा शैली में सटीक लिखित उत्तर",
      "caption_en": "Concise exam-ready written solutions",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 16 · प्र. 1",
            "\"बूढ़ी पृथ्वी का दुख\" कविता की कवयित्री कौन हैं?",
            "प्रसिद्ध संवेदनशील आदिवासी कवयित्री निर्मला पुतुल।"
          ],
          "cells_en": [
            "L16 · Q1",
            "Who composed Boodhi Prithvi Ka Dukh?",
            "Acclaimed tribal poetess Nirmala Putul."
          ]
        },
        {
          "cells_hi": [
            "पाठ 16 · प्र. 2",
            "कविता में पृथ्वी के दुखी होने के मुख्य कारण क्या बताए गए हैं?",
            "वनों की अंधाधुंध कटाई, नदियों का प्रदूषण, पहाड़ों को बारूद से तोड़ना और मनुष्य की असंवेदनशीलता।"
          ],
          "cells_en": [
            "L16 · Q2",
            "What causes Earth’s sorrow in the poem?",
            "Unchecked deforestation, river pollution, blasting of mountains, and human apathy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17 · प्र. 1",
            "हिरनी का नाम \"सोना\" क्यों रखा गया?",
            "उसका रंग सोने जैसा सुनहरा और अत्यंत कोमल-चमकीला होने के कारण महादेवी वर्मा ने उसका नाम \"सोना\" रखा।"
          ],
          "cells_en": [
            "L17 · Q1",
            "Why was the fawn named \"Sona\"?",
            "Because of her shimmering golden coat, Mahadevi Verma named her \"Sona\" (Gold)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17 · प्र. 2",
            "सोना की मृत्यु कैसे हुई और महादेवी जी ने क्या निश्चय किया?",
            "बद्रीनाथ यात्रा के दौरान माली द्वारा बाँधी रस्सी में उलझकर सोना की मृत्यु हो गई; तब महादेवी जी ने फिर कभी हिरन न पालने का निश्चय किया।"
          ],
          "cells_en": [
            "L17 · Q2",
            "How did Sona die and what did Mahadevi resolve?",
            "Tangled in her tether while Mahadevi was in Badrinath, Sona died; Mahadevi resolved never to keep a deer again."
          ]
        },
        {
          "cells_hi": [
            "पाठ 18 · प्र. 1",
            "हुएनत्सांग कौन थे और वे भारत क्यों आए थे?",
            "वे 7वीं सदी के चीनी बौद्ध विद्वान थे जो बौद्ध धर्म के मूल ग्रंथों के अध्ययन और पवित्र स्थलों के दर्शन हेतु भारत आए थे।"
          ],
          "cells_en": [
            "L18 · Q1",
            "Who was Hiuen Tsang and why did he visit India?",
            "A 7th-century Chinese Buddhist scholar who came to study original Buddhist scriptures and visit sacred sites."
          ]
        },
        {
          "cells_hi": [
            "पाठ 18 · प्र. 2",
            "हुएनत्सांग ने नालंदा विश्वविद्यालय की किन विशेषताओं का वर्णन किया?",
            "विशाल परिसर, आचार्य शीलभद्र का मार्गदर्शन, 10,000 छात्र, निःशुल्क शिक्षा-आवास और कठिन प्रवेश परीक्षा।"
          ],
          "cells_en": [
            "L18 · Q2",
            "What features of Nalanda University did Hiuen Tsang praise?",
            "Vast campus, Acharya Shilbhadra’s leadership, 10,000 students, free boarding/tuition, and tough entrance interviews."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — बूढ़ी पृथ्वी का दुख)\n**भाव-अवतरण:** *\"क्या तुमने कभी सुना है सपनों में चमकती कुल्हाड़ियों के भय से पेड़ों की चीत्कार? ... सुना है कभी रात के सन्नाटे में अँधेरे से मुँह ढाँप किस कदर रोती हैं नदियाँ?\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 16 **\"बूढ़ी पृथ्वी का दुख\"** से उद्धृत हैं। इसकी कवयित्री **निर्मला पुतुल** हैं।\n- **प्रसंग:** इसमें कवयित्री आधुनिक मनुष्य के स्वार्थ से घायल पेड़ों और नदियों की मौन वेदना को मानवीय रूप में चित्रित करती हैं।\n- **व्याख्या:** कवयित्री पूछती हैं कि क्या हमने कभी संवेदनशील मन से उन पेड़ों की चीख सुनी है जो दिन-रात कुल्हाड़ियों से कटने के भय में जीते हैं? क्या हमने रात के एकांत में उन प्रदूषित और सूखती नदियों का रुदन सुना है जिन्हें मनुष्य ने अपने लाभ के लिए मैला कर दिया है? वास्तव में पूरी पृथ्वी अपने प्राकृतिक अंगों के विनाश से पीड़ित है।\n- **विशेष:** मानवीकरण अलंकार का अत्यंत मार्मिक प्रयोग तथा पर्यावरण संरक्षण का प्रबल संदेश।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Boodhi Prithvi Ka Dukh)\n- **Reference:** From Lesson 16 *\"Boodhi Prithvi Ka Dukh\"* (*Kislay Part-2*) by Nirmala Putul.\n- **Explanation:** Using vivid personification, the poetess asks if humans ever pause to hear trees screaming at the sight of axes or polluted rivers weeping in the dark, calling urgently for ecological empathy.",
    "exam_tip_hi": "पर्यावरण आधारित व्याख्या में **\"मानवीकरण अलंकार\"** (पेड़ों का चीखना, नदियों का रोना, पृथ्वी का दुख) का उल्लेख अवश्य करें।",
    "exam_tip_en": "Always mention **personification (*Maanvikaran Alankar*)** in the literary note of *Boodhi Prithvi Ka Dukh*.",
    "glossary_terms": [
      {
        "term_hi": "मानवीकरण",
        "term_en": "Personification",
        "pronunciation_hi": "मा-न-वी-क-रण",
        "definition_hi": "प्रकृति (पेड़, नदी, पृथ्वी) को मनुष्य की तरह सुख-दुख अनुभव करते दिखाना।",
        "definition_en": "Portraying nature (trees, rivers, Earth) with human feelings and voices."
      },
      {
        "term_hi": "निःशुल्क",
        "term_en": "Free of Cost",
        "pronunciation_hi": "निः-शुल्-क",
        "definition_hi": "बिना किसी शुल्क या फीस के (नालंदा विश्वविद्यालय की शिक्षा-व्यवस्था)।",
        "definition_en": "Provided completely free of charge (Nalanda’s education and lodging)."
      }
    ],
    "quick_check": {
      "q_hi": "हुएनत्सांग के भारत यात्रा-वृत्तांत का प्रसिद्ध नाम क्या है?",
      "q_en": "What is the famous title of Hiuen Tsang’s travel account of India?",
      "answer_hi": "**सी-यू-की (Si-Yu-Ki)**, जिसका अर्थ \"पश्चिमी देशों का विवरण\" है।",
      "answer_en": "***Si-Yu-Ki*** (Records of the Western Regions)."
    }
  },
  {
    "id": "nhl9-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "अध्याय 7 (पाठ 16, 17, 18) के सर्वाधिक पूछे जाने वाले OMR व लिखित परीक्षा प्रश्न नीचे संकलित हैं।",
    "analogy_en": "High-frequency OMR and written exam questions for Lessons 16, 17, and 18 are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 7 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 7 Exam Bank",
      "caption_hi": "वार्षिक परीक्षा हेतु उच्च-आवृत्ति प्रश्नोत्तर संकलन",
      "caption_en": "High-yield annual exam question bank",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"बूढ़ी पृथ्वी का दुख\" कविता किसकी रचना है?",
            "निर्मला पुतुल।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who wrote Boodhi Prithvi Ka Dukh?",
            "Nirmala Putul."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"सोना\" रेखाचित्र की लेखिका और मुख्य प्राणी क्या हैं?",
            "महादेवी वर्मा | मुख्य प्राणी: हिरनी (सोना)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Name the author and animal in Sona.",
            "Mahadevi Verma | Golden fawn/deer (Sona)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "हुएनत्सांग किस सम्राट के शासनकाल में भारत आए थे?",
            "सम्राट हर्षवर्धन।"
          ],
          "cells_en": [
            "OMR (1M)",
            "During whose reign did Hiuen Tsang visit India?",
            "Emperor Harshavardhana."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "नालंदा विश्वविद्यालय के कुलपति जिनसे हुएनत्सांग ने शिक्षा ली?",
            "आचार्य शीलभद्र।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Which Nalanda Vice-Chancellor taught Hiuen Tsang?",
            "Acharya Shilbhadra."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "महादेवी वर्मा ने फिर कभी हिरन न पालने का निश्चय क्यों किया?",
            "बद्रीनाथ यात्रा में रस्सी से उलझकर सोना की करुण मृत्यु से दुखी होकर वे समझ गईं कि स्वतंत्र वन्य जीव बंधन में नहीं रह सकते।"
          ],
          "cells_en": [
            "Short (2M)",
            "Why did Mahadevi vow never to keep a deer again?",
            "Heartbroken by Sona’s death in a rope, she realized wild deer belong in freedom, not tethers."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "हुएनत्सांग की भारत यात्रा और नालंदा विश्वविद्यालय के गौरव का वर्णन करें।",
            "चीन से दुर्गम यात्रा, हर्षवर्धन काल, नालंदा में आचार्य शीलभद्र, 10,000 छात्र व सी-यू-की का महत्व।"
          ],
          "cells_en": [
            "Long (5M)",
            "Describe Hiuen Tsang’s journey and the glory of Nalanda.",
            "Trek from China, Harsha’s era, Nalanda under Shilbhadra, 10,000 scholars & Si-Yu-Ki."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *हम बूढ़ी पृथ्वी का दुख कैसे कम कर सकते हैं?*\n   - **मॉडल उत्तर:** हम अधिक से अधिक नए पेड़ लगाकर, हरे वृक्षों की कटाई रोककर, नदियों में कचरा न डालकर तथा प्राकृतिक संसाधनों का संयमित उपयोग करके बूढ़ी पृथ्वी का दुख कम कर सकते हैं।\n2. **प्रश्न (2 अंक):** *हुएनत्सांग ने तत्कालीन भारतवासियों के चरित्र के बारे में क्या लिखा?*\n   - **मॉडल उत्तर:** हुएनत्सांग ने अपने यात्रा-वृत्तांत में भारतवासियों की अत्यंत प्रशंसा करते हुए लिखा कि यहाँ के लोग सत्यनिष्ठ, ईमानदार, अतिथि-सेवी, स्वच्छताप्रिय और विद्या के प्रति समर्पित थे।",
    "concept_md_en": "### Crisp 2M Model Answers\n1. **Q (2M):** *How can we reduce Mother Earth’s sorrow?*\n   - **Model Answer:** By planting saplings, halting deforestation, keeping rivers clean, and using natural resources responsibly.\n2. **Q (2M):** *How did Hiuen Tsang describe Indian citizens?*\n   - **Model Answer:** He praised Indians as truthful, honest, hospitable, clean, and deeply devoted to learning.",
    "exam_tip_hi": "महादेवी वर्मा की उपाधि (**आधुनिक युग की मीरा**) और संग्रह (**मेरा परिवार**) तथा हुएनत्सांग के पाठ के लेखक (**बेलिंदर एवं हरिन्दर धनौआ**) याद रखें।",
    "exam_tip_en": "Keep handy: Mahadevi’s title (**Modern Meera**), collection (**Mera Parivar**), and Lesson 18 authors (**Balinder & Harinder Dhanoa**).",
    "glossary_terms": [
      {
        "term_hi": "रुदन",
        "term_en": "Weeping / Lamentation",
        "pronunciation_hi": "रु-दन",
        "definition_hi": "दुख और पीड़ा में रोना (नदियों और पृथ्वी का मौन रुदन)।",
        "definition_en": "Quiet weeping or sorrowful lamentation."
      },
      {
        "term_hi": "अतिथि-सत्कार",
        "term_en": "Hospitality",
        "pronunciation_hi": "अ-ति-थि सत्-कार",
        "definition_hi": "घर आए मेहमान का प्रेम और सम्मानपूर्वक स्वागत करना।",
        "definition_en": "Warm, respectful welcome extended to guests."
      }
    ],
    "quick_check": {
      "q_hi": "हुएनत्सांग लगभग कितने वर्षों तक भारत में रहे और किस वर्ष चीन लौटे?",
      "q_en": "Roughly how many years did Hiuen Tsang spend on his India journey, and when did he return?",
      "answer_hi": "लगभग **16 वर्ष (629 ई. से 645 ई.)** तक; वे 645 ई. में चीन लौटे।",
      "answer_en": "About **16 years (629–645 CE)**, returning to China in 645 CE."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 16: बूढ़ी पृथ्वी का दुख",
      "fact_hi": "कवयित्री: निर्मला पुतुल (दुमका, संताल परगना) | विषय: वनों की कटाई, नदी प्रदूषण व पर्यावरण संरक्षण।",
      "fact_en": "Poetess: Nirmala Putul | Theme: Deforestation, river pollution & ecological stewardship."
    },
    {
      "tag": "पाठ 17: सोना",
      "fact_hi": "लेखिका: महादेवी वर्मा (\"आधुनिक मीरा\") | विधा: रेखाचित्र (मेरा परिवार) | प्राणी: सुनहरी हिरनी सोना।",
      "fact_en": "Author: Mahadevi Verma | Genre: Literary Sketch (Mera Parivar) | Golden fawn Sona."
    },
    {
      "tag": "पाठ 18: हुएनत्सांग",
      "fact_hi": "लेखक: बेलिंदर एवं हरिन्दर धनौआ | यात्री: चीन (629–645 ई.) | सम्राट: हर्षवर्धन | ग्रंथ: सी-यू-की।",
      "fact_en": "Authors: Balinder & Harinder Dhanoa | Chinese traveller (629–645 CE) | Harsha | Si-Yu-Ki."
    },
    {
      "tag": "नालंदा विश्वविद्यालय (बिहार)",
      "fact_hi": "कुलपति: आचार्य शीलभद्र | लगभग 10,000 छात्र | निःशुल्क शिक्षा-आवास व कठिन प्रवेश परीक्षा।",
      "fact_en": "VC: Acharya Shilbhadra | ~10,000 scholars | Free education & tough entrance."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"सोना\" को सोने (धातु/Gold) पर आधारित निबंध समझ बैठते हैं।",
      "mistake_en": "Students mistake \"Sona\" for an essay about gold metal.",
      "fix_hi": "**सोना** एक **सुनहरे रंग की हिरनी (हिरन-शावक)** का नाम है जिस पर महादेवी वर्मा ने रेखाचित्र लिखा है।",
      "fix_en": "**Sona** is the name of a **golden fawn/deer** portrayed by Mahadevi Verma."
    },
    {
      "mistake_hi": "हुएनत्सांग को चंद्रगुप्त द्वितीय के काल का यात्री (फाहियान से भ्रमित होकर) लिख देना।",
      "mistake_en": "Confusing Hiuen Tsang with Fa-Hien (Chandragupta II’s reign).",
      "fix_hi": "स्पष्ट याद रखें: **हुएनत्सांग = सम्राट हर्षवर्धन** (दोनों \"ह\" से शुरू होते हैं — ह से हुएनत्सांग, ह से हर्षवर्धन!)।",
      "fix_en": "Easy trick: **H for Hiuen Tsang = H for Harshavardhana**!"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बूढ़ी पृथ्वी का दुख — पर्यावरण संकट व मानवीकरण व्याख्या",
      "topic_en": "Boodhi Prithvi Ka Dukh — Ecological Crisis & Personification",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "सोना रेखाचित्र का पशु-प्रेम एवं नालंदा विश्वविद्यालय का गौरव",
      "topic_en": "Animal Compassion in Sona & Nalanda’s Glory under Hiuen Tsang",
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
  'bseb-9-sil-nhi-ch7',
  2,
  'छात्र "बूढ़ी पृथ्वी का दुख" से पर्यावरण संरक्षण के उपाय लिख सकेंगे, "सोना" रेखाचित्र में मूक प्राणी-प्रेम को समझेंगे और हुएनत्सांग द्वारा वर्णित नालंदा विश्वविद्यालय के गौरव को प्रस्तुत कर सकेंगे।',
  'Students will articulate conservation measures from Nirmala Putul’s poem, appreciate Mahadevi Verma’s compassion in Sona, and describe Nalanda’s glory from Hiuen Tsang’s travelogue.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बूढ़ी पृथ्वी का दुख (काव्य-पाठ) एवं सोना (संवेदनशील कथा-वाचन)",
    "phase_en": "Boodhi Prithvi Ka Dukh Recitation & Sona Storytelling",
    "teacher_action_hi": "निर्मला पुतुल की कविता का संवेदनशील पाठ कराएँ और मानवीकरण अलंकार समझाएँ। फिर महादेवी वर्मा के \"मेरा परिवार\" से हिरनी सोना के जीवन और करुण अंत की कहानी सुनाएँ।",
    "teacher_action_en": "Recite Nirmala Putul’s poem expressively, explain personification, and narrate Sona’s affectionate life and tragic end.",
    "student_check_hi": "छात्रों से पूछें: पेड़ों को किसका भय सताता है, सोना कौन थी, और महादेवी जी ने फिर हिरन न पालने का प्रण क्यों लिया?",
    "student_check_en": "Check: what scares trees, who Sona was, and why Mahadevi resolved never to keep a deer again."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "हुएनत्सांग की भारत यात्रा, नालंदा गौरव चार्ट व प्रश्नोत्तर अभ्यास",
    "phase_en": "Hiuen Tsang’s Travelogue, Nalanda Glory Chart & Exam Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"ह से हुएनत्सांग — ह से हर्षवर्धन\" ट्रिक तथा नालंदा विश्वविद्यालय (आचार्य शीलभद्र, 10,000 छात्र, निःशुल्क शिक्षा, सी-यू-की) का चार्ट बनाकर 2M/5M लेखन कराएँ।",
    "teacher_action_en": "Present the H-for-H memory cue and Nalanda facts on the board, followed by 2M/5M written practice.",
    "student_check_hi": "प्रत्येक छात्र से नालंदा विश्वविद्यालय की 3 विशेषताएँ और हुएनत्सांग के ग्रंथ का नाम कॉपी में लिखवाकर जाँचें।",
    "student_check_en": "Verify every student lists 3 features of Nalanda and the title *Si-Yu-Ki* in their notebook."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 16, 17 व 18 (किसलय भाग-2)",
    "heading_en": "Blackboard Master Box — Lessons 16, 17 & 18",
    "points_hi": [
      "पाठ 16: बूढ़ी पृथ्वी का दुख (निर्मला पुतुल) — कुल्हाड़ियाँ, रोती नदियाँ, टूटते पहाड़, मानवीकरण",
      "पाठ 17: सोना (रेखाचित्र — महादेवी वर्मा, मेरा परिवार) — सुनहरी हिरनी, सुस्मिता, बद्रीनाथ यात्रा",
      "पाठ 18: हुएनत्सांग की भारत यात्रा (बेलिंदर व हरिन्दर धनौआ) — चीनी यात्री (629–645 ई.)",
      "ट्रिक: ह से हुएनत्सांग = ह से हर्षवर्धन | नालंदा कुलपति: आचार्य शीलभद्र | ग्रंथ: सी-यू-की"
    ],
    "points_en": [
      "L16: Boodhi Prithvi Ka Dukh (Nirmala Putul) — axes, weeping rivers, blasted hills",
      "L17: Sona (Sketch — Mahadevi Verma, Mera Parivar) — golden fawn, Susmita, Badrinath",
      "L18: Hiuen Tsang’s Journey (Balinder & Harinder Dhanoa) — Chinese scholar (629–645 CE)",
      "Cue: H for Hiuen Tsang = H for Harsha | Nalanda VC: Acharya Shilbhadra | Book: Si-Yu-Ki"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा गाँव — हरा-भरा और दयालु (5-मिनट विचार-मंथन)",
    "title_en": "My Village — Green & Compassionate (5-Minute Brainstorm)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड (दो कॉलम: \"प्रकृति की रक्षा\" व \"जीव-दया\")",
    "materials_en": "Chalkboard with two columns: Protecting Nature & Animal Kindness",
    "steps_hi": "छात्र बारी-बारी से एक उपाय प्रकृति-संरक्षण (जैसे नदी साफ रखना, पौधे लगाना) और एक उपाय जीव-दया (जैसे गर्मियों में पक्षियों के लिए पानी रखना) बोर्ड पर लिखवाएँ।",
    "steps_en": "Students take turns proposing one eco-action and one act of animal kindness to list on the chalkboard."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पाठ 16–18 के तीनों रचनाकारों के नाम, विधा और 6 शब्दार्थ कॉपी में लिखें।",
    "task_en": "Write the authors, genres, and 6 glossary words from Lessons 16–18."
  },
  {
    "level": "BOARD",
    "task_hi": "\"सोना का नाम सोना क्यों पड़ा?\" (2M) तथा \"नालंदा विश्वविद्यालय की विशेषताएँ\" (2M) लिखें।",
    "task_en": "Write 2M answers on how Sona got her name and key features of Nalanda University."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"पर्यावरण संरक्षण में विद्यार्थियों की भूमिका\" विषय पर बूढ़ी पृथ्वी का दुख का संदर्भ देते हुए 150 शब्दों का निबंध लिखें।",
    "task_en": "Write a 150-word essay on students’ role in protecting the environment referencing Lesson 16."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"हुएनत्सांग\" को नालंदा का संस्थापक समझ लेते हैं।",
    "misconception_en": "Students mistakenly think Hiuen Tsang founded Nalanda University.",
    "correction_hi": "स्पष्ट करें कि नालंदा विश्वविद्यालय की स्थापना गुप्त शासक **कुमारगुप्त प्रथम** ने की थी; हुएनत्सांग वहाँ के प्रसिद्ध चीनी विद्यार्थी व विद्वान यात्री थे।",
    "correction_en": "Clarify that Gupta emperor **Kumaragupta I** founded Nalanda; Hiuen Tsang was its celebrated Chinese scholar-visitor."
  },
  {
    "misconception_hi": "छात्र \"सोना\" की मृत्यु का कारण किसी जंगली जानवर का हमला मान लेते हैं।",
    "misconception_en": "Students assume a wild predator killed Sona.",
    "correction_hi": "बताएँ कि माली द्वारा बाँधी गई लंबी रस्सी में छलाँग लगाते समय उलझकर गिरने से सोना की मृत्यु हुई थी।",
    "correction_en": "Clarify that Sona died after getting entangled in the long tether tied by the gardener."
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
    '10000026-0007-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'पृथ्वी का दुख व सोना फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'बूढ़ी पृथ्वी का दुख और सोना पाठ के रचनाकार, विधा और मुख्य प्रतीक याद करें।',
    'Recall the authors, genres, and symbols of Boodhi Prithvi Ka Dukh and Sona.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 16 (बूढ़ी पृथ्वी का दुख) व पाठ 17 (सोना) — रचनाकार, विधा व मुख्य विषय बताएँ।",
  "front_en": "L16 (Boodhi Prithvi Ka Dukh) & L17 (Sona) — Authors, genres, and themes.",
  "back_hi": "पाठ 16: कविता — निर्मला पुतुल (पेड़ों की चीत्कार, रोती नदियाँ, पर्यावरण रक्षा) · पाठ 17: रेखाचित्र — महादेवी वर्मा (मेरा परिवार, सुनहरी हिरनी सोना, पशु-प्रेम)।",
  "back_en": "L16: Poem — Nirmala Putul (ecology, weeping trees/rivers) · L17: Sketch — Mahadevi Verma (Mera Parivar, golden fawn Sona).",
  "pronunciation_hi": "निर्-म-ला पु-तुल · म-हा-दे-वी वर्-मा · रे-खा-चि-त्र",
  "mnemonic_hi": "ट्रिक: निर्मला पुतुल = पृथ्वी की पुकार | महादेवी वर्मा = हिरनी सोना (मेरा परिवार)!",
  "mnemonic_en": "Tip: Nirmala Putul = Earth’s plea | Mahadevi Verma = Fawn Sona!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'हुएनत्सांग व नालंदा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'हुएनत्सांग का देश, सम्राट, नालंदा कुलपति और यात्रा-ग्रंथ दोहराएँ।',
    'Review Hiuen Tsang’s homeland, Indian emperor, Nalanda VC, and travelogue.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 18: हुएनत्सांग की भारत यात्रा — लेखक, देश, सम्राट, नालंदा गुरु और ग्रंथ बताएँ।",
  "front_en": "L18: Hiuen Tsang — Authors, country, emperor, Nalanda guru, and book.",
  "back_hi": "लेखक: बेलिंदर एवं हरिन्दर धनौआ · देश: चीन (629–645 ई.) · सम्राट: हर्षवर्धन · नालंदा कुलपति: आचार्य शीलभद्र · ग्रंथ: सी-यू-की।",
  "back_en": "Authors: Balinder & Harinder Dhanoa · China (629–645 CE) · Emperor Harsha · VC Acharya Shilbhadra · Book: Si-Yu-Ki.",
  "pronunciation_hi": "हु-ए-नत्-सांग · शी-ल-भ-द्र · सी-यू-की",
  "mnemonic_hi": "ट्रिक: ह से हुएनत्सांग = ह से हर्षवर्धन -> नालंदा (शीलभद्र) -> सी-यू-की!",
  "mnemonic_en": "Tip: H for Hiuen Tsang = H for Harsha -> Nalanda (Shilbhadra) -> Si-Yu-Ki!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही रचनाकार या तथ्य से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'पाठ 16, 17 और 18 के रचनाकारों व ऐतिहासिक तथ्यों का मिलान करें।', 'Pair authors and historical facts from Lessons 16–18.',
    'निर्मला पुतुल = बूढ़ी पृथ्वी का दुख, महादेवी वर्मा = सोना (मेरा परिवार), आचार्य शीलभद्र = नालंदा के कुलपति, सी-यू-की = हुएनत्सांग का यात्रा-वृत्तांत।', 'All four matches correspond directly to Lessons 16–18.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 16, 17 व 18 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 16, 17 & 18",
  "pairs": [
    {
      "id": "n7-m1",
      "left_hi": "निर्मला पुतुल",
      "left_en": "Nirmala Putul",
      "right_hi": "बूढ़ी पृथ्वी का दुख की कवयित्री",
      "right_en": "Poetess of Boodhi Prithvi Ka Dukh"
    },
    {
      "id": "n7-m2",
      "left_hi": "महादेवी वर्मा",
      "left_en": "Mahadevi Verma",
      "right_hi": "सोना रेखाचित्र की लेखिका",
      "right_en": "Author of Sona (literary sketch)"
    },
    {
      "id": "n7-m3",
      "left_hi": "आचार्य शीलभद्र",
      "left_en": "Acharya Shilbhadra",
      "right_hi": "नालंदा विश्वविद्यालय के महान कुलपति",
      "right_en": "Great Vice-Chancellor of Nalanda University"
    },
    {
      "id": "n7-m4",
      "left_hi": "सी-यू-की",
      "left_en": "Si-Yu-Ki",
      "right_hi": "हुएनत्सांग का प्रसिद्ध भारत यात्रा-ग्रंथ",
      "right_en": "Hiuen Tsang’s famous India travelogue"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'हुएनत्सांग और नालंदा विश्वविद्यालय से जुड़ा वाक्य सही क्रम में बनाएँ:',
    'Arrange the sentence on Hiuen Tsang’s studies at Nalanda University:',
    NULL, NULL,
    '"चीनी यात्री" से शुरू करें और "अध्ययन किया" पर समाप्त करें।', 'Start with "चीनी यात्री" and end with "अध्ययन किया".',
    'सही वाक्य: "चीनी यात्री हुएनत्सांग ने नालंदा विश्वविद्यालय में वर्षों तक अध्ययन किया"।', 'Exact sentence: "चीनी यात्री हुएनत्सांग ने नालंदा विश्वविद्यालय में वर्षों तक अध्ययन किया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हुएनत्सांग के नालंदा अध्ययन का शुद्ध वाक्य जोड़ें",
  "prompt_en": "Assemble the sentence on Hiuen Tsang studying at Nalanda",
  "grammar_formula": "कर्ता (चीनी यात्री हुएनत्सांग ने) + अधिकरण (नालंदा विश्वविद्यालय में) + काल + क्रिया",
  "tokens": [
    "चीनी",
    "यात्री",
    "हुएनत्सांग",
    "ने",
    "नालंदा",
    "विश्वविद्यालय",
    "में",
    "वर्षों",
    "तक",
    "अध्ययन",
    "किया"
  ],
  "distractors": [
    "लंदन",
    "युद्ध"
  ],
  "correct_sentence": "चीनी यात्री हुएनत्सांग ने नालंदा विश्वविद्यालय में वर्षों तक अध्ययन किया",
  "pronunciation_hi": "ची-नी या-त्री हु-ए-नत्-सांग ने ना-लं-दा विश्-व-विद्-या-लय में वर्-षों तक अ-ध्य-यन कि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'पर्यावरण संरक्षण का संदेश देने वाला वाक्य सही क्रम में सजाएँ:',
    'Build the ecological conservation sentence from Lesson 16:',
    NULL, NULL,
    '"पृथ्वी का" से शुरू करें और "बचाना होगा" पर समाप्त करें।', 'Start with "पृथ्वी का" and end with "बचाना होगा".',
    'सही वाक्य: "पृथ्वी का दुख कम करने के लिए वन और नदियों को बचाना होगा"।', 'Exact sentence: "पृथ्वी का दुख कम करने के लिए वन और नदियों को बचाना होगा".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पर्यावरण संरक्षण का सटीक वाक्य बनाएँ",
  "prompt_en": "Assemble the environmental protection sentence",
  "grammar_formula": "उद्देश्य-पद (पृथ्वी का दुख कम करने के लिए) + कर्म (वन और नदियों को) + क्रिया",
  "tokens": [
    "पृथ्वी",
    "का",
    "दुख",
    "कम",
    "करने",
    "के",
    "लिए",
    "वन",
    "और",
    "नदियों",
    "को",
    "बचाना",
    "होगा"
  ],
  "distractors": [
    "काटना",
    "गंदा"
  ],
  "correct_sentence": "पृथ्वी का दुख कम करने के लिए वन और नदियों को बचाना होगा",
  "pronunciation_hi": "पृथ्-वी का दुख कम कर-ने के लि-ए वन औ-र न-दि-यों को ब-चा-ना हो-गा"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "हुएनत्सांग ने नालंदा विश्वविद्यालय के बारे में क्या लिखा?" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Pick the 2/2 marks answer for "What did Hiuen Tsang write about Nalanda University?"',
    NULL, NULL,
    'वह विकल्प चुनें जिसमें आचार्य शीलभद्र, 10,000 छात्र, निःशुल्क शिक्षा और कठिन प्रवेश परीक्षा का उल्लेख हो।', 'Select the answer citing Acharya Shilbhadra, 10,000 scholars, free tuition, and entrance exams.',
    'नालंदा में आचार्य शीलभद्र के नेतृत्व में लगभग 10,000 छात्रों को निःशुल्क शिक्षा-आवास मिलता था और प्रवेश अत्यंत कठिन था — यही पूर्ण 2/2 अंक उत्तर है।', 'Highlighting Acharya Shilbhadra, 10,000 students, free boarding/tuition, and strict admissions earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: नालंदा विश्वविद्यालय का गौरव (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Glory of Nalanda University (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "नालंदा में केवल चीन के विद्यार्थियों को ही भारी शुल्क देकर प्रवेश मिलता था।",
      "label_en": "Only Chinese students could enter Nalanda after paying heavy tuition fees."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "हुएनत्सांग नालंदा कभी नहीं गए, उन्होंने केवल कन्नौज से इसका नाम सुना था।",
      "label_en": "Hiuen Tsang never visited Nalanda and only heard of it in Kannauj."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "नालंदा विश्वविद्यालय में आचार्य शीलभद्र के मार्गदर्शन में लगभग 10,000 छात्रों को निःशुल्क शिक्षा, भोजन व आवास मिलता था और प्रवेश हेतु कठिन मौखिक परीक्षा होती थी।",
      "label_en": "Under Vice-Chancellor Acharya Shilbhadra, around 10,000 students received free education, food, and lodging at Nalanda after passing tough entrance interviews."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "नालंदा एक छोटा प्राथमिक विद्यालय था जिसमें कोई पुस्तकालय नहीं था।",
      "label_en": "Nalanda was a tiny primary school with no library."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'कवयित्री पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"बूढ़ी पृथ्वी का दुख" पर्यावरण-संवेदनशील कविता की कवयित्री कौन हैं?',
    'Who composed the ecological poem "Boodhi Prithvi Ka Dukh"?',
    $json$[{"key":"A","text_hi":"निर्मला पुतुल","text_en":"Nirmala Putul"},{"key":"B","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"C","text_hi":"सुधा","text_en":"Sudha"},{"key":"D","text_hi":"बेबी रानी","text_en":"Baby Rani"}]$json$::jsonb, 'A',
    'संताल परगना (दुमका) की प्रसिद्ध आदिवासी कवयित्री।', 'Celebrated tribal poetess from Dumka (Santhal Pargana).',
    '"बूढ़ी पृथ्वी का दुख" कविता की कवयित्री निर्मला पुतुल हैं।', 'Nirmala Putul wrote "Boodhi Prithvi Ka Dukh".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'सोना प्राणी पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'महादेवी वर्मा के रेखाचित्र "सोना" में "सोना" किसका नाम है?',
    'In Mahadevi Verma’s sketch "Sona", who is "Sona"?',
    $json$[{"key":"A","text_hi":"एक गिलहरी का","text_en":"A squirrel"},{"key":"B","text_hi":"एक सुनहरी हिरनी का","text_en":"A golden fawn / deer"},{"key":"C","text_hi":"एक मोर का","text_en":"A peacock"},{"key":"D","text_hi":"एक गाय का","text_en":"A cow"}]$json$::jsonb, 'B',
    'सुनहरे रोएँ और बड़ी कजरारी आँखों वाला वन्य प्राणी।', 'A graceful woodland creature with golden fur and dark eyes.',
    'महादेवी वर्मा के इस पाठ में "सोना" एक सुनहरी हिरनी का नाम है।', '"Sona" is the name of an orphaned golden fawn (hirni).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'हुएनत्सांग का देश', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '7वीं शताब्दी के प्रसिद्ध बौद्ध यात्री हुएनत्सांग किस देश से भारत आए थे?',
    'From which country did the 7th-century Buddhist traveller Hiuen Tsang come to India?',
    $json$[{"key":"A","text_hi":"जापान","text_en":"Japan"},{"key":"B","text_hi":"यूनान","text_en":"Greece"},{"key":"C","text_hi":"चीन","text_en":"China"},{"key":"D","text_hi":"मिस्र","text_en":"Egypt"}]$json$::jsonb, 'C',
    'गोबी मरुस्थल पार कर भारत आने वाले विद्वान।', 'He crossed the Gobi Desert to reach India.',
    'हुएनत्सांग चीन से आए महान बौद्ध भिक्षु और विद्वान यात्री थे।', 'Hiuen Tsang came to India from China.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'नालंदा कुलपति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'हुएनत्सांग के आगमन के समय बिहार के नालंदा विश्वविद्यालय के कुलपति कौन थे?',
    'Who was the Vice-Chancellor of Nalanda University when Hiuen Tsang studied there?',
    $json$[{"key":"A","text_hi":"चाणक्य","text_en":"Chanakya"},{"key":"B","text_hi":"आर्यभट","text_en":"Aryabhata"},{"key":"C","text_hi":"पाणिनि","text_en":"Panini"},{"key":"D","text_hi":"आचार्य शीलभद्र","text_en":"Acharya Shilbhadra"}]$json$::jsonb, 'D',
    'महान बौद्ध आचार्य जिनके सान्निध्य में हुएनत्सांग ने योगशास्त्र पढ़ा।', 'Great Buddhist scholar who mentored Hiuen Tsang in Yogashastra.',
    'आचार्य शीलभद्र उस समय नालंदा विश्वविद्यालय के कुलपति थे।', 'Acharya Shilbhadra headed Nalanda University during Hiuen Tsang’s stay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'सम्राट पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'चीनी यात्री हुएनत्सांग किस भारतीय सम्राट के शासनकाल में भारत आए थे?',
    'During which Indian emperor’s reign did Hiuen Tsang visit India?',
    $json$[{"key":"A","text_hi":"सम्राट हर्षवर्धन","text_en":"Emperor Harshavardhana"},{"key":"B","text_hi":"सम्राट अशोक","text_en":"Emperor Ashoka"},{"key":"C","text_hi":"चंद्रगुप्त मौर्य","text_en":"Chandragupta Maurya"},{"key":"D","text_hi":"सम्राट अकबर","text_en":"Emperor Akbar"}]$json$::jsonb, 'A',
    'ट्रिक याद करें: "ह" से हुएनत्सांग और "ह" से सम्राट का नाम!', 'Recall the mnemonic: H for Hiuen Tsang and H for the Emperor.',
    'हुएनत्सांग 7वीं सदी में सम्राट हर्षवर्धन के शासनकाल में भारत आए थे।', 'Hiuen Tsang visited India during Emperor Harshavardhana’s reign.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'सोना की मृत्यु प्रसंग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'हिरनी "सोना" की करुण मृत्यु उस समय हुई जब महादेवी वर्मा किस तीर्थ-यात्रा पर गई हुई थीं?',
    'Which pilgrimage was Mahadevi Verma away on when Sona tragically died?',
    $json$[{"key":"A","text_hi":"रामेश्वरम् यात्रा","text_en":"Rameswaram"},{"key":"B","text_hi":"बद्रीनाथ यात्रा","text_en":"Badrinath"},{"key":"C","text_hi":"द्वारका यात्रा","text_en":"Dwarka"},{"key":"D","text_hi":"पुरी यात्रा","text_en":"Puri"}]$json$::jsonb, 'B',
    'उत्तराखंड स्थित प्रसिद्ध हिमालयी धाम।', 'Famous Himalayan pilgrimage shrine in Uttarakhand.',
    'महादेवी वर्मा के बद्रीनाथ यात्रा पर जाने के दौरान रस्सी में उलझकर सोना की मृत्यु हो गई थी।', 'Sona died tangled in her rope while Mahadevi was away at Badrinath.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'काव्य-सौंदर्य विश्लेषण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"बूढ़ी पृथ्वी का दुख" कविता में पेड़ों की चीत्कार और नदियों के रोने में कौन-सा अलंकार प्रमुख है?',
    'Which figure of speech dominates the weeping rivers and crying trees in "Boodhi Prithvi Ka Dukh"?',
    $json$[{"key":"A","text_hi":"यमक अलंकार","text_en":"Yamaka"},{"key":"B","text_hi":"श्लेष अलंकार","text_en":"Shlesha"},{"key":"C","text_hi":"मानवीकरण अलंकार","text_en":"Personification (Maanvikaran)"},{"key":"D","text_hi":"अतिशयोक्ति अलंकार","text_en":"Hyperbole"}]$json$::jsonb, 'C',
    'जड़ प्रकृति पर मानवीय भावनाओं (दुख, भय, रोना) का आरोपण।', 'Attributing human emotions like fear and weeping to nature.',
    'पृथ्वी, वृक्षों और नदियों को मनुष्य की तरह पीड़ित व रोते दिखाने में मानवीकरण अलंकार है।', 'Portraying Earth, trees, and rivers feeling grief is classic personification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'यात्रा-ग्रंथ पहचान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'चीन लौटकर हुएनत्सांग ने अपने भारत-भ्रमण के अनुभव किस प्रसिद्ध ग्रंथ में लिखे?',
    'In which famous work did Hiuen Tsang record his experiences of India upon returning to China?',
    $json$[{"key":"A","text_hi":"इंडिका","text_en":"Indica"},{"key":"B","text_hi":"अर्थशास्त्र","text_en":"Arthashastra"},{"key":"C","text_hi":"हर्षचरित","text_en":"Harshacharita"},{"key":"D","text_hi":"सी-यू-की","text_en":"Si-Yu-Ki"}]$json$::jsonb, 'D',
    'चीनी भाषा के इस ग्रंथ का अर्थ "पश्चिमी देशों का विवरण" है।', 'Chinese title meaning "Records of the Western Regions".',
    'हुएनत्सांग का विश्वप्रसिद्ध यात्रा-वृत्तांत "सी-यू-की" कहलाता है।', 'Hiuen Tsang authored the famous travel record *Si-Yu-Ki*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'Exam Pool: सोना संग्रह स्रोत', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'महादेवी वर्मा का रेखाचित्र "सोना" उनके किस प्रसिद्ध संस्मरण-संग्रह से संकलित है?',
    'Mahadevi Verma’s sketch "Sona" is included in which famous collection?',
    $json$[{"key":"A","text_hi":"मेरा परिवार","text_en":"Mera Parivar"},{"key":"B","text_hi":"अग्नि की उड़ान","text_en":"Agni Ki Udaan"},{"key":"C","text_hi":"कुरुक्षेत्र","text_en":"Kurukshetra"},{"key":"D","text_hi":"बीजक","text_en":"Bijak"}]$json$::jsonb, 'A',
    'इस संग्रह में गिल्लू, नीलकंठ, गौरा और सोना जैसे पालतू प्राणियों का वर्णन है।', 'Collection portraying pets like Gillu, Neelkanth, Gaura, and Sona.',
    '"सोना" महादेवी वर्मा के प्रसिद्ध संग्रह "मेरा परिवार" से संकलित है।', '"Sona" belongs to Mahadevi Verma’s collection *Mera Parivar*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'Exam Pool: पाठ 18 लेखक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'किसलय भाग-2 के पाठ 18 "हुएनत्सांग की भारत यात्रा" के रचनाकार कौन हैं?',
    'Who authored Lesson 18 "Hiuen Tsang Ki Bharat Yatra" in Kislay Part-2?',
    $json$[{"key":"A","text_hi":"सुदर्शन","text_en":"Sudarshan"},{"key":"B","text_hi":"बेलिंदर एवं हरिन्दर धनौआ","text_en":"Balinder and Harinder Dhanoa"},{"key":"C","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"D","text_hi":"शिवमंगल सिंह सुमन","text_en":"Shivmangal Singh Suman"}]$json$::jsonb, 'B',
    'दो सह-लेखक जिनका उपनाम "धनौआ" है।', 'Two co-authors sharing the surname Dhanoa.',
    '"हुएनत्सांग की भारत यात्रा" पाठ के लेखक बेलिंदर एवं हरिन्दर धनौआ हैं।', 'Balinder and Harinder Dhanoa authored Lesson 18.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'Exam Pool: सोना को लाने वाली', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'अनाथ हिरन-शावक "सोना" को महादेवी वर्मा के पास पालन-पोषण के लिए किसने सौंपा था?',
    'Who entrusted the orphaned fawn "Sona" to Mahadevi Verma?',
    $json$[{"key":"A","text_hi":"गुड्डी ने","text_en":"Guddi"},{"key":"B","text_hi":"गोधूलि ने","text_en":"Godhuli"},{"key":"C","text_hi":"सुस्मिता ने","text_en":"Susmita"},{"key":"D","text_hi":"आशियम्मा ने","text_en":"Ashiamma"}]$json$::jsonb, 'C',
    'डॉ. धीरेंद्रनाथ बसु की संवेदनशील पौत्री।', 'The kind-hearted granddaughter of Dr. Dhirendranath Basu.',
    'सुस्मिता ने अनाथ हिरनी सोना को सुरक्षित देखभाल के लिए महादेवी वर्मा को सौंपा था।', 'Susmita brought the orphaned fawn to Mahadevi Verma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'Exam Pool: महादेवी की उपाधि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'हिंदी साहित्य में कवयित्री एवं रेखाचित्रकार महादेवी वर्मा को किस प्रसिद्ध उपनाम से जाना जाता है?',
    'By what celebrated literary title is Mahadevi Verma known in Hindi literature?',
    $json$[{"key":"A","text_hi":"एक भारतीय आत्मा","text_en":"Ek Bharatiya Atma"},{"key":"B","text_hi":"मैथिल कोकिल","text_en":"Maithil Kokil"},{"key":"C","text_hi":"राष्ट्रकवि","text_en":"Rashtrakavi"},{"key":"D","text_hi":"आधुनिक युग की मीरा","text_en":"Modern Meera (Adhunik Yug Ki Meera)"}]$json$::jsonb, 'D',
    'भक्तिकाल की प्रसिद्ध कवयित्री मीराबाई से तुलना पर आधारित उपाधि।', 'Title comparing her devotional sensitivity to Mirabai.',
    'महादेवी वर्मा को "आधुनिक युग की मीरा" कहा जाता है।', 'Mahadevi Verma is hailed as the "Modern Meera".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"बूढ़ी पृथ्वी का दुख" कविता में कवयित्री ने पृथ्वी की किन पीड़ाओं का चित्रण किया है?',
    'Which sorrows of the Earth does Nirmala Putul depict in "Boodhi Prithvi Ka Dukh"?',
    NULL, NULL,
    'पेड़ों की कटाई, नदियों का प्रदूषण और पहाड़ों के टूटने का संक्षिप्त उल्लेख करें।', 'Briefly mention felled trees, weeping polluted rivers, and shattered hills.',
    NULL, NULL,
    'कवयित्री **निर्मला पुतुल** ने *"बूढ़ी पृथ्वी का दुख"* कविता में मानव के स्वार्थ से उत्पन्न पृथ्वी की गहन पीड़ाओं को दर्शाया है:
1. **वन व नदियों की व्यथा:** सपनों में चमकती कुल्हाड़ियों के भय से पेड़ चीत्कार कर रहे हैं और प्रदूषण व दोहन से घायल नदियाँ रात के सन्नाटे में रो रही हैं।
2. **पर्वतों का विनाश:** खनन और बारूद के विस्फोट से पहाड़ टूटकर बिखर रहे हैं, जिससे पूरी धरती व्यथित है।', 'In *"Boodhi Prithvi Ka Dukh"*, **Nirmala Putul** portrays Earth’s deep anguish caused by human greed:
1. **Forests & Rivers:** Trees cry out in terror of gleaming axes, while polluted, shrinking rivers weep in the quiet night.
2. **Mountains:** Mining blasts shatter ancient hills, leaving our ageing planet exhausted and grieving.',
    $json$[{"cue_hi":"चमकती कुल्हाड़ियों से पेड़ों की चीत्कार","cue_en":"Trees screaming in fear of gleaming axes"},{"cue_hi":"प्रदूषित नदियों का रोना व पहाड़ों का बिखरना","cue_en":"Weeping polluted rivers & blasted mountains"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पेड़ों की कटाई (कुल्हाड़ियों का भय) व नदियों के प्रदूषण का उल्लेख","criterion_en":"Mentioning felled trees and polluted rivers"},{"step_no":2,"marks":1,"criterion_hi":"पहाड़ों के टूटने व पर्यावरण संरक्षण संदेश का निष्कर्ष","criterion_en":"Mentioning blasted mountains and conservation message"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0007-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch7', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'हुएनत्सांग कौन थे? उनकी भारत यात्रा के उद्देश्यों तथा उनके द्वारा वर्णित नालंदा विश्वविद्यालय के गौरव का विस्तार से वर्णन कीजिए।',
    'Who was Hiuen Tsang? Describe the goals of his India journey and his vivid account of Nalanda University in detail.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: परिचय व उद्देश्य, दुर्गम यात्रा, नालंदा विश्वविद्यालय का वर्णन, और भारत-वर्णन (*सी-यू-की*)।', 'Organize in 4 parts: Intro & purpose, Difficult trek, Nalanda University glory, and Si-Yu-Ki legacy.',
    NULL, NULL,
    '**हुएनत्सांग** 7वीं शताब्दी के महान चीनी बौद्ध विद्वान, भिक्षु और यात्री थे जो सम्राट **हर्षवर्धन** के काल में 629 से 645 ई. तक भारत में रहे।
1. **यात्रा का उद्देश्य व साहस:** वे बौद्ध धर्म के मूल संस्कृत ग्रंथों का अध्ययन करने और भगवान बुद्ध से जुड़े पवित्र स्थलों के दर्शन के लिए चीन से निकले। दुर्गम गोबी मरुस्थल, बर्फीले दर्रों और डाकुओं की बाधाएँ पार कर वे भारत पहुँचे।
2. **नालंदा विश्वविद्यालय (बिहार) का गौरव:** हुएनत्सांग ने बिहार के विश्वप्रसिद्ध **नालंदा विश्वविद्यालय** में कुलपति **आचार्य शीलभद्र** के मार्गदर्शन में वर्षों तक योगशास्त्र और बौद्ध दर्शन पढ़ा। उन्होंने लिखा कि वहाँ लगभग **10,000 विद्यार्थी** और सैकड़ों आचार्य थे। शिक्षा, भोजन और आवास पूर्णतः **निःशुल्क** था तथा प्रवेश के लिए कठिन मौखिक परीक्षा उत्तीर्ण करनी पड़ती थी।
3. **तत्कालीन भारत का चित्रण:** हुएनत्सांग ने भारतवासियों की सत्यनिष्ठा, ईमानदारी, स्वच्छता और अतिथि-सत्कार की भूरि-भूरि प्रशंसा की।
4. **अमर विरासत:** 645 ई. में वे सैकड़ों बौद्ध पांडुलिपियाँ लेकर चीन लौटे और अपना विश्वप्रसिद्ध यात्रा-ग्रंथ ***सी-यू-की*** लिखा, जो आज भी बिहार और भारत के स्वर्णिम अतीत का प्रामाणिक प्रमाण है।', '**Hiuen Tsang** was a renowned 7th-century Chinese Buddhist scholar who travelled across India (629–645 CE) during **Emperor Harshavardhana’s** reign.
1. **Purpose & Courage:** Driven to study authentic Buddhist texts and visit sacred sites, he braved the Gobi Desert, icy mountain passes, and bandits to reach India.
2. **Glory of Nalanda (Bihar):** At **Nalanda University**, he studied for years under Vice-Chancellor **Acharya Shilbhadra**. He documented roughly **10,000 scholars**, vast libraries, completely **free tuition, food, and lodging**, and rigorous entrance interviews.
3. **Portrait of India:** He praised Indians for honesty, cleanliness, hospitality, and reverence for knowledge.
4. **Legacy:** Returning to China in 645 CE with hundreds of manuscripts, he authored ***Si-Yu-Ki***, forever preserving Bihar’s ancient academic brilliance.',
    $json$[{"cue_hi":"चीनी यात्री (629–645 ई.) · सम्राट हर्षवर्धन · गोबी मरुस्थल","cue_en":"Chinese scholar (629–645 CE) · Harsha · Gobi Desert"},{"cue_hi":"नालंदा (बिहार): कुलपति आचार्य शीलभद्र · 10,000 छात्र","cue_en":"Nalanda (Bihar): VC Acharya Shilbhadra · 10,000 scholars"},{"cue_hi":"निःशुल्क शिक्षा-आवास व कठिन प्रवेश परीक्षा","cue_en":"Free education/lodging & strict entrance test"},{"cue_hi":"पांडुलिपियाँ व अमर ग्रंथ सी-यू-की","cue_en":"Manuscripts & immortal travelogue Si-Yu-Ki"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"हुएनत्सांग का परिचय, यात्रा अवधि (629–645 ई.) व हर्षवर्धन काल","criterion_en":"Intro of Hiuen Tsang, period, and Harshavardhana’s reign"},{"step_no":2,"marks":1,"criterion_hi":"बौद्ध ग्रंथ अध्ययन के उद्देश्य और दुर्गम यात्रा का विवरण","criterion_en":"Purpose of study and arduous trek across Gobi Desert"},{"step_no":3,"marks":2,"criterion_hi":"नालंदा विश्वविद्यालय, आचार्य शीलभद्र, 10,000 छात्र व निःशुल्क व्यवस्था का वर्णन","criterion_en":"Detailed description of Nalanda, Acharya Shilbhadra, and free schooling"},{"step_no":4,"marks":1,"criterion_hi":"भारतवासियों के गुण और सी-यू-की ग्रंथ का निष्कर्ष","criterion_en":"Praise of Indian character and legacy of Si-Yu-Ki"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-9-SIL-NHI-CH8 — Aryabhata (Bihar Scientist), Yashaswini (Baby Rani), Guru Ki Seekh & Samay Ka Mahatva
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: आर्यभट, यशस्विनी, गुरु की सीख एवं समय का महत्व (पाठ 19–22)",
  "title_en": "30-Second Mindmap: Aryabhata, Yashaswini, Guru Ki Seekh & Time (Lessons 19–22)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-8-root",
    "label_hi": "विज्ञान, नारी-शक्ति, गुरु-भक्ति व समय",
    "label_en": "Science, Women’s Power, Mentorship & Time",
    "subtitle_hi": "किसलय भाग-2, पाठ 19–22 · संपूर्ण पाठ्यपुस्तक समापन",
    "subtitle_en": "Kislay Part-2, Ch 19–22 · Complete Textbook Finale"
  },
  "branches": [
    {
      "id": "nhl9-8-b1",
      "label_hi": "1. आर्यभट — बिहार का वैज्ञानिक गौरव (पाठ 19)",
      "label_en": "1. Aryabhata — Bihar’s Scientific Pride (L19)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-8-b1a",
          "label_hi": "जन्म: 476 ई., कुसुमपुर/पाटलिपुत्र (पटना) | ग्रंथ: आर्यभटीयम् (23 वर्ष में)",
          "label_en": "Born 476 CE, Kusumpur/Pataliputra | Book: Aryabhatiyam (age 23)"
        },
        {
          "id": "nhl9-8-b1b",
          "label_hi": "खोजें: शून्य-दशमलव, पाई (3.1416), पृथ्वी का घूर्णन, ग्रहण का विज्ञान",
          "label_en": "Zero/decimal, pi (3.1416), Earth’s rotation, true cause of eclipses"
        }
      ]
    },
    {
      "id": "nhl9-8-b2",
      "label_hi": "2. यशस्विनी — बेबी रानी (पाठ 20)",
      "label_en": "2. Yashaswini — Baby Rani (L20)",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-8-b2a",
          "label_hi": "नारी दया की वस्तु नहीं; उसे टेरेसा, इंदिरा, कल्पना, लता बन जीने दो",
          "label_en": "Woman is not an object of pity; let her shine like Teresa, Indira, Kalpana, Lata"
        },
        {
          "id": "nhl9-8-b2b",
          "label_hi": "संदेश: \"पग-नुपूर कंगन हार नहीं तुम विद्या से शृंगार करो\"",
          "label_en": "Call: Adorn yourself with knowledge (Vidya), not just ornaments"
        }
      ]
    },
    {
      "id": "nhl9-8-b3",
      "label_hi": "3. गुरु की सीख (पाठ 21)",
      "label_en": "3. Guru Ki Seekh (Lesson 21)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-8-b3a",
          "label_hi": "पठन पाठ: गुरु के मार्गदर्शन, विनम्रता और व्यवहारिक विवेक का महत्व",
          "label_en": "Wide reading: value of guru’s guidance, humility, and practical wisdom"
        },
        {
          "id": "nhl9-8-b3b",
          "label_hi": "अहंकार त्यागकर सीखने वाला शिष्य ही सच्ची सफलता पाता है",
          "label_en": "Only a humble, attentive disciple attains lasting wisdom"
        }
      ]
    },
    {
      "id": "nhl9-8-b4",
      "label_hi": "4. समय का महत्व (पाठ 22)",
      "label_en": "4. Samay Ka Mahatva (Lesson 22)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-8-b4a",
          "label_hi": "पठन पाठ: समय सबसे अमूल्य धन है; बीता क्षण कभी लौटकर नहीं आता",
          "label_en": "Time is our most priceless treasure; a lost moment never returns"
        },
        {
          "id": "nhl9-8-b4b",
          "label_hi": "समय-सारणी और अनुशासन ही विद्यार्थी की विजय की कुंजी है",
          "label_en": "Routine and discipline unlock every student’s triumph"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-8-sec1",
    "order": 1,
    "heading_hi": "1. आर्यभट (पाठ 19): पाटलिपुत्र के महान गणितज्ञ व खगोलशास्त्री का विश्व-योगदान",
    "heading_en": "1. Aryabhata (Lesson 19): Pataliputra’s Immortal Mathematician & Astronomer",
    "analogy_hi": "पटना से मात्र 30 किलोमीटर दक्षिण **तारेगना (मसौढ़ी)** नामक स्थान का नाम ही *\"तारों की गणना\"* से पड़ा है, जहाँ डेढ़ हज़ार साल पहले बिहार के महान वैज्ञानिक **आर्यभट** ने रात के आकाश को देखकर बता दिया था कि सूर्य नहीं बल्कि **हमारी पृथ्वी अपनी धुरी पर घूमती है**!",
    "analogy_en": "Just 30 km south of Patna lies Taregna (\"Counting Stars\"), where 1,500 years ago Bihar’s legendary scientist **Aryabhata** proved that Earth rotates on its axis long before modern European astronomy!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "महान वैज्ञानिक आर्यभट — जीवन एवं क्रांतिकारी खोजों का कालक्रम",
      "title_en": "Great Scientist Aryabhata — Timeline of Life & Discoveries",
      "caption_hi": "पाटलिपुत्र (बिहार) से भारत के प्रथम उपग्रह \"आर्यभट\" (1975) तक की वैज्ञानिक विरासत",
      "caption_en": "Scientific legacy from ancient Pataliputra to India’s first satellite (1975)",
      "events": [
        {
          "year": "476 ई.",
          "title_hi": "कुसुमपुर / पाटलिपुत्र (पटना, बिहार) में जन्म",
          "title_en": "Birth in Kusumpur / Pataliputra (Patna, Bihar)",
          "detail_hi": "प्राचीन बिहार की ज्ञान-राजधानी पाटलिपुत्र में जन्म और नालंदा-कुसुमपुर की वैज्ञानिक परंपरा में शिक्षा।",
          "detail_en": "Born in Kusumpur (ancient Patna, Bihar), thriving in Bihar’s golden Gupta-era scholarship.",
          "highlight": true
        },
        {
          "year": "499 ई. (आयु 23 वर्ष)",
          "title_hi": "अमर ग्रंथ \"आर्यभटीयम्\" की रचना",
          "title_en": "Composition of Masterpiece \"Aryabhatiyam\"",
          "detail_hi": "मात्र 23 वर्ष की युवावस्था में गणित, कालक्रिया व खगोलशास्त्र का 121 श्लोकों वाला अद्भुत ग्रंथ लिखा।",
          "detail_en": "At just 23 years of age, authored the landmark treatise covering arithmetic, algebra, and astronomy.",
          "highlight": true
        },
        {
          "year": "5वीं–6ठी सदी",
          "title_hi": "पृथ्वी का घूर्णन, ग्रहण का विज्ञान और पाई का मान",
          "title_en": "Earth’s Rotation, Eclipse Science & Value of Pi",
          "detail_hi": "सिद्ध किया कि दिन-रात पृथ्वी के घूमने से होते हैं और ग्रहण छाया का वैज्ञानिक खेल है (राहु-केतु अंधविश्वास का खंडन)।",
          "detail_en": "Proved Earth’s axial rotation, explained eclipses via shadows (refuting superstition), and gave pi ≈ 3.1416."
        },
        {
          "year": "19 अप्रैल 1975",
          "title_hi": "भारत का प्रथम कृत्रिम उपग्रह \"आर्यभट\"",
          "title_en": "India’s First Artificial Satellite \"Aryabhata\"",
          "detail_hi": "आर्यभट के अद्वितीय सम्मान में भारत ने अपने पहले अंतरिक्ष उपग्रह का नाम \"आर्यभट\" रखा।",
          "detail_en": "Honouring his genius, India named its very first space satellite \"Aryabhata\".",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### आर्यभट की पाँच क्रांतिकारी वैज्ञानिक खोजें\n1. **शून्य (0) और दशमलव स्थान-मान प्रणाली:** आर्यभट ने स्थान-मान पद्धति और शून्य की अवधारणा को सुदृढ़ किया, जिसके बिना आज का आधुनिक गणित, विज्ञान और कंप्यूटर संभव ही नहीं होता।\n2. **पाई (pi) का सटीक मान:** उन्होंने वृत्त की परिधि और व्यास का अनुपात **62832 / 20000 = 3.1416** बताया जो आज के आधुनिक मान के लगभग पूर्णतः बराबर है।\n3. **पृथ्वी का अपनी धुरी पर घूमना:** आर्यभट ने नाव में बैठे यात्री का सुंदर उदाहरण दिया — जैसे चलती नाव से किनारे के स्थिर पेड़ पीछे जाते दिखते हैं, वैसे ही **पृथ्वी के पश्चिम से पूर्व घूमने** के कारण आकाश के तारे व सूर्य पूर्व से पश्चिम चलते दिखाई देते हैं।\n4. **सूर्यग्रहण और चंद्रग्रहण का वास्तविक कारण:** उस युग के प्रचलित अंधविश्वास (राहु-केतु द्वारा सूर्य-चंद्र को निगलना) का निर्भीकता से खंडन करते हुए आर्यभट ने बताया कि जब पृथ्वी की छाया चंद्रमा पर पड़ती है तो **चंद्रग्रहण** और जब चंद्रमा पृथ्वी व सूर्य के बीच आकर सूर्य को ढक लेता है तो **सूर्यग्रहण** होता है।\n5. **सौर वर्ष की सटीक लंबाई:** उन्होंने एक वर्ष की अवधि **365 दिन, 6 घंटे, 12 मिनट, 30 सेकंड** गणना की। उनके सम्मान में भारत का पहला उपग्रह **19 अप्रैल 1975** को **\"आर्यभट\"** नाम से अंतरिक्ष में भेजा गया।",
    "concept_md_en": "### Five Revolutionary Discoveries of Aryabhata\n1. **Zero & Place-Value System:** Formalized decimal place value and zero’s mathematical foundation.\n2. **Value of Pi:** Calculated pi as **3.1416** (62832 / 20000), astonishingly accurate.\n3. **Earth’s Rotation:** Using the boat-passenger analogy, proved Earth spins on its axis causing day and night.\n4. **Scientific Cause of Eclipses:** Fearlessly refuted the Rahu-Ketu myth, showing eclipses are shadows of Earth and the Moon.\n5. **National Honour:** India named its first satellite **Aryabhata** (launched **19 April 1975**).",
    "exam_tip_hi": "आर्यभट के 5 सुपर-हिट OMR तथ्य: जन्म = **476 ई., कुसुमपुर/पाटलिपुत्र (पटना)**, ग्रंथ = **आर्यभटीयम् (23 वर्ष की आयु में)**, वेधशाला = **तारेगना**, पाई मान = **3.1416**, तथा भारत का प्रथम उपग्रह = **आर्यभट (19 अप्रैल 1975)**।",
    "exam_tip_en": "Five top OMR facts: **476 CE Pataliputra**, ***Aryabhatiyam* (age 23)**, **Taregna**, **pi = 3.1416**, and **first satellite (19 April 1975)**.",
    "glossary_terms": [
      {
        "term_hi": "खगोलशास्त्र",
        "term_en": "Astronomy",
        "pronunciation_hi": "ख-गोल-शास्-त्र",
        "definition_hi": "सूर्य, चंद्रमा, ग्रहों और नक्षत्रों की गति व प्रकृति का वैज्ञानिक अध्ययन।",
        "definition_en": "The scientific study of stars, planets, eclipses, and celestial bodies."
      },
      {
        "term_hi": "घूर्णन",
        "term_en": "Axial Rotation",
        "pronunciation_hi": "घूर्-णन",
        "definition_hi": "पृथ्वी का अपनी धुरी (अक्ष) पर लट्टू की तरह घूमना, जिससे दिन-रात होते हैं।",
        "definition_en": "Spinning of Earth on its own axis, causing day and night."
      },
      {
        "term_hi": "वेधशाला",
        "term_en": "Observatory",
        "pronunciation_hi": "वे-ध-शा-ला",
        "definition_hi": "आकाश के ग्रहों-नक्षत्रों का निरीक्षण करने का स्थान (जैसे पटना के पास तारेगना)।",
        "definition_en": "An astronomical station for observing stars and eclipses (such as Taregna near Patna)."
      }
    ],
    "quick_check": {
      "q_hi": "आर्यभट ने पृथ्वी के घूमने को समझाने के लिए किस सरल दैनिक उदाहरण का प्रयोग किया था?",
      "q_en": "Which everyday analogy did Aryabhata use to explain Earth’s rotation?",
      "answer_hi": "**चलती हुई नाव** का उदाहरण — जैसे नाव में बैठे यात्री को किनारे के स्थिर पेड़ पीछे जाते दिखते हैं, वैसे ही घूमती पृथ्वी से स्थिर तारे चलते प्रतीत होते हैं।",
      "answer_en": "The **moving boat** analogy — just as stationary riverbank trees seem to move backward from a sailing boat, fixed stars appear to move as Earth spins."
    }
  },
  {
    "id": "nhl9-8-sec2",
    "order": 2,
    "heading_hi": "2. यशस्विनी (बेबी रानी): नारी-स्वाभिमान और \"विद्या से शृंगार\" का संदेश",
    "heading_en": "2. Yashaswini (Baby Rani): Women’s Dignity & Adornment Through Knowledge",
    "analogy_hi": "सोचिए जब कोई बेटी पायल-कंगन के बजाय हाथों में किताब और कलम थामकर डॉक्टर, वैज्ञानिक, शिक्षक या पायलट बनती है, तो पूरे गाँव का सिर गर्व से ऊँचा हो जाता है। कवयित्री **बेबी रानी** की कविता **\"यशस्विनी\"** हर बेटी को यही आत्मविश्वास और सम्मान दिलाने की हुंकार है।",
    "analogy_en": "When a daughter chooses books and knowledge to become a scientist, teacher, doctor, or pilot, the entire village beams with pride. Poetess Baby Rani’s \"Yashaswini\" champions this fearless empowerment.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "यशस्विनी कविता (बेबी रानी) — नारी शक्ति के चार महान आदर्श",
      "title_en": "Yashaswini Poem (Baby Rani) — Four Role Models of Women’s Power",
      "caption_hi": "आभूषण नहीं, बल्कि \"विद्या से शृंगार\" और आत्मसम्मान का आह्वान",
      "caption_en": "Call to adorn oneself with Knowledge (Vidya) and self-respect",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 212,
          "rx": 14,
          "fill": "#F5F3FF",
          "stroke": "#C4B5FD",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 170,
          "y": 26,
          "width": 300,
          "height": 38,
          "rx": 10,
          "fill": "#6D28D9",
          "stroke": "#4C1D95",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 50,
          "text_hi": "यशस्विनी: \"तुम विद्या से शृंगार करो\"",
          "text_en": "Yashaswini: \"Adorn Yourself With Vidya\"",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 28,
          "y": 86,
          "width": 136,
          "height": 118,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#7C3AED",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 96,
          "y": 118,
          "text_hi": "मदर टेरेसा",
          "text_en": "Mother Teresa",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 96,
          "y": 148,
          "text_hi": "करुणा और",
          "text_en": "Compassion &",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 96,
          "y": 170,
          "text_hi": "मानव सेवा",
          "text_en": "Human Service",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 178,
          "y": 86,
          "width": 136,
          "height": 118,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#2563EB",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 246,
          "y": 118,
          "text_hi": "इंदिरा गांधी",
          "text_en": "Indira Gandhi",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 246,
          "y": 148,
          "text_hi": "दृढ़ नेतृत्व व",
          "text_en": "Bold Leadership",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 246,
          "y": 170,
          "text_hi": "राष्ट्र निर्माण",
          "text_en": "& Nation Building",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 328,
          "y": 86,
          "width": 136,
          "height": 118,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 396,
          "y": 118,
          "text_hi": "कल्पना चावला",
          "text_en": "Kalpana Chawla",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 396,
          "y": 148,
          "text_hi": "विज्ञान और",
          "text_en": "Science &",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 396,
          "y": 170,
          "text_hi": "अंतरिक्ष उड़ान",
          "text_en": "Space Flight",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 478,
          "y": 86,
          "width": 134,
          "height": 118,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#D97706",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 545,
          "y": 118,
          "text_hi": "लता मंगेशकर",
          "text_en": "Lata Mangeshkar",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 545,
          "y": 148,
          "text_hi": "कला व संगीत",
          "text_en": "Art & Immortal",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 545,
          "y": 170,
          "text_hi": "की स्वर-साधना",
          "text_en": "Musical Genius",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कविता \"यशस्विनी\" (कवयित्री: बेबी रानी) — प्रमुख पंक्तियाँ व भावार्थ\n> *\"मत उसके नभ को छीनो तुम, मत तोड़ो उसके सपनों को।*\n> *वह दान दया की वस्तु नहीं, वह जीव नहीं वह नारी है...*\n> *निर्जीव नहीं, वह नारी है उसे टेरेसा बन जीने दो, उसे इंदिरा बन जीने दो।*\n> *फिर पंखों को खुल जाने दो उसे कल्पना बन जीने दो, उसे लता बन जीने दो...*\n> *पग-नुपूर कंगन हार नहीं तुम विद्या से शृंगार करो,*\n> *तुम खुद अपना सम्मान करो अपना नारीत्व स्वीकार करो॥\"*\n\n### कविता का मुख्य संदेश\n1. **सपनों की आज़ादी:** समाज से आग्रह है कि बेटियों का आकाश (नभ) और उनके सपने मत छीनो। नारी कोई दान या दया की वस्तु नहीं, बल्कि जीवंत शक्ति है।\n2. **महान आदर्श:** बेटियों को केवल चारदीवारी तक सीमित न रखकर उन्हें **मदर टेरेसा** (सेवा), **इंदिरा गांधी** (नेतृत्व), **कल्पना चावला** (अंतरिक्ष विज्ञान) और **लता मंगेशकर** (संगीत-कला) बनने की पूरी उड़ान दो।\n3. **सच्चा आभूषण = विद्या:** कवयित्री नारियों का आह्वान करती हैं कि पायल (पग-नुपूर), कंगन और हार के बजाय **विद्या (शिक्षा) से अपना शृंगार करो** और स्वयं अपना आत्मसम्मान जगाओ।",
    "concept_md_en": "### Poem \"Yashaswini\" (Poetess: Baby Rani)\n- Urges society never to clip a girl’s wings or treat womanhood as an object of charity.\n- Calls on families to let daughters soar like **Mother Teresa** (compassion), **Indira Gandhi** (leadership), **Kalpana Chawla** (space science), and **Lata Mangeshkar** (music).\n- **Climax:** Tells every woman to adorn herself not merely with anklets, bangles, and necklaces, but with **Knowledge (*Vidya*)** and self-respect.",
    "exam_tip_hi": "**\"यशस्विनी\" की कवयित्री (बेबी रानी)**, कविता में उल्लिखित **चार महान महिलाएँ (टेरेसा, इंदिरा, कल्पना, लता)** और **\"किससे शृंगार करने की प्रेरणा दी गई है?\" (विद्या से)** — ये तीनों प्रमुख परीक्षा बिंदु हैं।",
    "exam_tip_en": "Keep clear: poetess **Baby Rani**, four icons (**Teresa, Indira, Kalpana, Lata**), and true adornment (**Vidya / knowledge**).",
    "glossary_terms": [
      {
        "term_hi": "यशस्विनी",
        "term_en": "Glorious / Accomplished Woman",
        "pronunciation_hi": "य-शस्-वि-नी",
        "definition_hi": "अपने गुणों, विद्या और कर्मों से यश व सम्मान प्राप्त करने वाली नारी।",
        "definition_en": "An accomplished woman earning honour through wisdom and deeds."
      },
      {
        "term_hi": "पग-नुपूर",
        "term_en": "Anklets",
        "pronunciation_hi": "पग-नु-पूर",
        "definition_hi": "पैरों में पहनी जाने वाली पायल या घुँघरू।",
        "definition_en": "Anklets worn on the feet."
      }
    ],
    "quick_check": {
      "q_hi": "कवयित्री बेबी रानी ने नारियों को पायल-कंगन के स्थान पर किस चीज़ से शृंगार करने को कहा है?",
      "q_en": "Instead of anklets and bangles, with what does Baby Rani urge women to adorn themselves?",
      "answer_hi": "**विद्या (शिक्षा और ज्ञान)** से शृंगार करने को कहा है।",
      "answer_en": "With **Vidya (education and knowledge)**."
    }
  },
  {
    "id": "nhl9-8-sec3",
    "order": 3,
    "heading_hi": "3. गुरु की सीख (पाठ 21) एवं समय का महत्व (पाठ 22): व्यापक पठन व जीवन-मूल्य",
    "heading_en": "3. Guru Ki Seekh (Lesson 21) & Samay Ka Mahatva (Lesson 22): Life Values & Time Mastery",
    "analogy_hi": "बिहार के किसी भी टॉपर विद्यार्थी से पूछिए कि उसकी सफलता का रहस्य क्या है, तो वह दो ही बातें बताएगा — **गुरुजनों के मार्गदर्शन का आदर** और **समय का अनुशासित सदुपयोग**! यही किसलय भाग-2 के अंतिम दो पठन पाठों (पाठ 21 और पाठ 22) का अमृत-सार है।",
    "analogy_en": "Ask any Bihar Board topper the secret of success, and they will name two habits: **respecting teachers’ wisdom** and **disciplined time management** — the exact essence of Lessons 21 and 22.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "गुरु की सीख (पाठ 21) + समय का महत्व (पाठ 22) = विद्यार्थी सफलता सूत्र",
      "title_en": "Guru Ki Seekh (L21) + Samay Ka Mahatva (L22) = Student Success Formula",
      "caption_hi": "विनम्रता, समय-पालन और अनुशासन से महान लक्ष्य की प्राप्ति",
      "caption_en": "Achieving excellence through humility, punctuality, and discipline",
      "direction": "LR",
      "steps": [
        {
          "id": "gs81",
          "label_hi": "1. गुरु की सीख (पाठ 21)",
          "label_en": "1. Guru’s Guidance (L21)",
          "detail_hi": "अहंकार त्यागकर गुरु के अनुभव व सही मार्ग को अपनाना",
          "detail_en": "Shedding pride to follow a teacher’s wise counsel",
          "accent": "indigo"
        },
        {
          "id": "gs82",
          "label_hi": "2. समय की अमूल्यता (पाठ 22)",
          "label_en": "2. Priceless Time (L22)",
          "detail_hi": "धन वापस कमाया जा सकता है, पर बीता क्षण कभी नहीं लौटता",
          "detail_en": "Lost money can be re-earned, never a wasted moment",
          "accent": "amber"
        },
        {
          "id": "gs83",
          "label_hi": "3. आलस्य का त्याग",
          "label_en": "3. Defeating Laziness",
          "detail_hi": "आज का काम कल पर न टालना और समय-सारणी बनाना",
          "detail_en": "Eliminating procrastination via a daily study timetable",
          "accent": "slate"
        },
        {
          "id": "gs84",
          "label_hi": "4. निश्चित जीवन-सफलता",
          "label_en": "4. Guaranteed Success",
          "detail_hi": "बोर्ड परीक्षा में उत्कृष्ट अंक व चरित्र निर्माण",
          "detail_en": "Top exam marks and strong moral character",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "gs81",
          "to": "gs82",
          "label_hi": "विवेक",
          "label_en": "Wisdom"
        },
        {
          "from": "gs82",
          "to": "gs83",
          "label_hi": "अनुशासन",
          "label_en": "Discipline"
        },
        {
          "from": "gs83",
          "to": "gs84",
          "label_hi": "सफलता",
          "label_en": "Success"
        }
      ]
    },
    "concept_md_hi": "### पाठ 21: गुरु की सीख (प्रेरक पठन कथा)\n- **केंद्रीय भाव:** सच्चा गुरु केवल किताबी अक्षर नहीं पढ़ाता, बल्कि जीवन के कठिन मोड़ों पर शिष्य को विनम्रता, संयम और विवेक की राह दिखाता है। जो शिष्य अहंकार छोड़कर गुरु की सीख को व्यवहार में उतारता है, वह हर संकट से पार पा जाता है।\n- **व्यावहारिक संदेश:** माता-पिता और शिक्षकों के प्रति श्रद्धा, नियमित स्वाध्याय और गलती से सीखने की प्रवृत्ति ही सच्चे विद्यार्थी का लक्षण है।\n\n### पाठ 22: समय का महत्व (प्रेरक निबंध — परीक्षा निबंध लेखन में भी उपयोगी!)\n- **समय सबसे बड़ा धन:** संसार में खोया हुआ धन परिश्रम से, खोया हुआ स्वास्थ्य उपचार से और खोया हुआ ज्ञान अभ्यास से पुनः मिल सकता है, किंतु **खोया हुआ समय कभी वापस नहीं आता**।\n- **आलस्य सबसे बड़ा शत्रु:** जो विद्यार्थी आज का काम कल पर टालते हैं, वे परीक्षा के समय केवल पछताते रह जाते हैं। प्रकृति के सूर्य, चंद्रमा और ऋतुएँ भी समय के कठोर नियम का पालन करती हैं।\n- **निबंध-सूत्र:** *\"समय का महत्व\"* विषय बिहार बोर्ड की कक्षा 9 और 10 दोनों परीक्षाओं में **10-अंकीय निबंध** के रूप में भी अत्यंत लोकप्रिय है।",
    "concept_md_en": "### Lesson 21: Guru Ki Seekh & Lesson 22: Samay Ka Mahatva\n- **Guru Ki Seekh:** Highlights humility, attentiveness, and putting a teacher’s practical wisdom into daily action.\n- **Samay Ka Mahatva:** Lost wealth, health, or knowledge can be regained through effort, but **lost time never returns**. Even the sun, moon, and seasons follow strict punctuality — making time management both a life principle and a top-scoring board essay topic.",
    "exam_tip_hi": "पाठ 21 और 22 यद्यपि व्यापक पठन (विस्तृत अध्ययन) हेतु हैं, किंतु **\"समय का महत्व\"** और **\"गुरु का महत्व\"** विषय सीधे **निबंध लेखन (10 अंक)** तथा **अपठित गद्यांश** में पूछे जाते हैं!",
    "exam_tip_en": "Though Lessons 21–22 are wide-reading texts, **\"Samay Ka Mahatva\"** is one of the highest-frequency **essay topics** in BSEB exams!",
    "glossary_terms": [
      {
        "term_hi": "समय-सारणी",
        "term_en": "Timetable / Schedule",
        "pronunciation_hi": "स-मय सा-र-णी",
        "definition_hi": "दैनिक अध्ययन, विश्राम और कार्यों को समयबद्ध करने की योजना।",
        "definition_en": "A structured daily plan organizing study, rest, and activities."
      },
      {
        "term_hi": "स्वाध्याय",
        "term_en": "Self-Study",
        "pronunciation_hi": "स्वा-ध्-याय",
        "definition_hi": "स्वयं अनुशासनपूर्वक नियमित अध्ययन और चिंतन करना।",
        "definition_en": "Disciplined, regular self-study and reflection."
      }
    ],
    "quick_check": {
      "q_hi": "पाठ \"समय का महत्व\" के अनुसार संसार की कौन-सी वस्तु एक बार खो जाने पर कभी वापस नहीं मिलती?",
      "q_en": "According to \"Samay Ka Mahatva\", what treasure never returns once lost?",
      "answer_hi": "**बीता हुआ समय** — धन व ज्ञान पुनः अर्जित किए जा सकते हैं, पर गया समय कभी नहीं लौटता।",
      "answer_en": "**Lost time** — unlike money or skills, a spent moment never comes back."
    }
  },
  {
    "id": "nhl9-8-sec4",
    "order": 4,
    "heading_hi": "4. संपूर्ण किसलय भाग-2 (पाठ 1–22) का महा-संश्लेषण एवं व्याकरण अभ्यास",
    "heading_en": "4. Complete Kislay Part-2 (Lessons 1–22) Master Synthesis & Grammar Drill",
    "analogy_hi": "आज आपने किसलय भाग-2 के **सभी 22 आधिकारिक पाठ** पूरे कर लिए हैं! नीचे पाठ 19–22 की तुलनात्मक तालिका और महत्वपूर्ण व्याकरण अभ्यास दिया गया है।",
    "analogy_en": "You have now mastered all **22 official chapters** of SCERT Kislay Part-2! Below is the comparative summary of Lessons 19–22 with key grammar practice.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 19, 20, 21 व 22 — एक-नज़र तुलनात्मक तालिका",
      "title_en": "Lessons 19, 20, 21 & 22 — At-a-Glance Comparison",
      "caption_hi": "किसलय भाग-2 के अंतिम खंड का त्वरित पुनरावलोकन",
      "caption_en": "Quick revision of the final quartet of Kislay Part-2",
      "headers_hi": [
        "पाठ संख्या व शीर्षक",
        "विधा एवं रचनाकार",
        "प्रमुख परीक्षा बिंदु"
      ],
      "headers_en": [
        "Lesson Title",
        "Genre & Author",
        "Key Exam Highlights"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 19: आर्यभट",
            "वैज्ञानिक जीवनी (पाठ्यपुस्तक समिति)",
            "476 ई. कुसुमपुर/पाटलिपुत्र, आर्यभटीयम्, शून्य-पाई (3.1416), पृथ्वी घूर्णन, उपग्रह 1975।"
          ],
          "cells_en": [
            "L19: Aryabhata",
            "Scientific Biography",
            "476 CE Pataliputra, Aryabhatiyam, zero & pi (3.1416), Earth’s rotation, 1975 satellite."
          ]
        },
        {
          "cells_hi": [
            "पाठ 20: यशस्विनी",
            "कविता — बेबी रानी",
            "नारी-स्वाभिमान, टेरेसा-इंदिरा-कल्पना-लता, \"विद्या से शृंगार करो\"।"
          ],
          "cells_en": [
            "L20: Yashaswini",
            "Poem — Baby Rani",
            "Women’s empowerment, Teresa-Indira-Kalpana-Lata, adorn with knowledge (Vidya)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 21: गुरु की सीख",
            "प्रेरक पठन कथा (संकलित)",
            "गुरु-आदर, विनम्रता, अनुशासन और व्यावहारिक विवेक का महत्व।"
          ],
          "cells_en": [
            "L21: Guru Ki Seekh",
            "Wide-Reading Story",
            "Respect for teachers, humility, discipline, and practical wisdom."
          ]
        },
        {
          "cells_hi": [
            "पाठ 22: समय का महत्व",
            "प्रेरक पठन निबंध (संकलित)",
            "समय सबसे अमूल्य धन; आलस्य त्याग व समय-सारणी से सफलता।"
          ],
          "cells_en": [
            "L22: Samay Ka Mahatva",
            "Wide-Reading Essay",
            "Time is priceless; defeating procrastination unlocks top success."
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित व्याकरण अभ्यास (पाठ 19–22 से)\n- **स्त्रीलिंग-पुल्लिंग जोड़े:** यशस्वी — यशस्विनी, विद्वान — विदुषी, कवि — कवयित्री, बालक — बालिका, नर — नारी।\n- **विलोम शब्द:** अंधविश्वास × वैज्ञानिक दृष्टि, सजीव × निर्जीव, सम्मान × अपमान, आलस्य × स्फूर्ति (परिश्रम), सदुपयोग × दुरुपयोग।\n- **अनेक शब्दों के लिए एक शब्द:**\n  - जो आकाश के ग्रह-नक्षत्रों का अध्ययन करे = **खगोलशास्त्री**।\n  - जो गणित का विशेषज्ञ हो = **गणितज्ञ**।\n  - जिसका कोई मूल्य न आँका जा सके = **अमूल्य**।",
    "concept_md_en": "### Grammar & Vocabulary Practice (Lessons 19–22)\n- **Gender Pairs:** *Yashaswi — Yashaswini*, *Vidwan — Vidushi*, *Kavi — Kavayitri*.\n- **Antonyms:** *Sajeev* x *Nirjeev*, *Aalasya* x *Sfurti*, *Sadupyog* x *Durupyog*.\n- **One-Word Substitutions:** Astronomer (*Khagolshastri*), Mathematician (*Ganitagya*), Priceless (*Amulya*).",
    "exam_tip_hi": "**\"कवयित्री\"** की शुद्ध वर्तनी (न कि \"कवियित्री\") और **\"यशस्वी\"** का स्त्रीलिंग (**यशस्विनी**) व्याकरण के बहुत लोकप्रिय OMR प्रश्न हैं!",
    "exam_tip_en": "Watch the exact spelling **कवयित्री** (Kavayitri) and feminine form **यशस्विनी** (Yashaswini) — frequent grammar traps!",
    "glossary_terms": [
      {
        "term_hi": "अमूल्य",
        "term_en": "Priceless / Invaluable",
        "pronunciation_hi": "अ-मूल्य",
        "definition_hi": "जिसका मूल्य पैसों में न आँका जा सके (जैसे समय और विद्या)।",
        "definition_en": "Beyond any monetary price (such as time and true education)."
      },
      {
        "term_hi": "नारीत्व",
        "term_en": "Womanhood / Feminine Dignity",
        "pronunciation_hi": "ना-री-त्व",
        "definition_hi": "नारी की गरिमा, शक्ति और स्वाभिमानपूर्ण पहचान।",
        "definition_en": "The inherent dignity, strength, and self-respect of womanhood."
      }
    ],
    "quick_check": {
      "q_hi": "\"कवि\" और \"विद्वान\" शब्दों के शुद्ध स्त्रीलिंग रूप क्या हैं?",
      "q_en": "What are the exact feminine forms of \"Kavi\" and \"Vidwan\"?",
      "answer_hi": "कवि का स्त्रीलिंग **कवयित्री** तथा विद्वान का स्त्रीलिंग **विदुषी** है।",
      "answer_en": "Feminine of *Kavi* is **Kavayitri** and of *Vidwan* is **Vidushi**."
    }
  },
  {
    "id": "nhl9-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Kislay Part-2) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 19 (आर्यभट), पाठ 20 (यशस्विनी) तथा पाठ 21–22 के सभी महत्वपूर्ण अभ्यास प्रश्नों के मानक समाधान नीचे दिए गए हैं।",
    "analogy_en": "Standard textbook solutions and explanations for Lessons 19, 20, 21, and 22 follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-2 — पाठ 19, 20, 21 व 22 के संपूर्ण अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-2 — Complete Exercise Solutions (Lessons 19–22)",
      "caption_hi": "वार्षिक परीक्षा हेतु सटीक लिखित उत्तर तालिका",
      "caption_en": "Exam-ready written solutions table",
      "headers_hi": [
        "पाठ व प्रश्न",
        "पाठ्यपुस्तक का प्रश्न",
        "सटीक आदर्श उत्तर"
      ],
      "headers_en": [
        "Lesson & Q",
        "Textbook Question",
        "Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 19 · प्र. 1",
            "आर्यभट का जन्म कब और कहाँ हुआ था?",
            "आर्यभट का जन्म 476 ई. में बिहार के प्राचीन कुसुमपुर (पाटलिपुत्र / वर्तमान पटना) में हुआ था।"
          ],
          "cells_en": [
            "L19 · Q1",
            "When and where was Aryabhata born?",
            "He was born in 476 CE in Kusumpur / Pataliputra (present-day Patna, Bihar)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र. 2",
            "आर्यभट द्वारा रचित प्रसिद्ध ग्रंथ का नाम क्या है और उन्होंने इसे किस आयु में लिखा?",
            "उनके प्रसिद्ध ग्रंथ का नाम \"आर्यभटीयम्\" है, जिसकी रचना उन्होंने मात्र 23 वर्ष की आयु (499 ई.) में की।"
          ],
          "cells_en": [
            "L19 · Q2",
            "Name Aryabhata’s famous treatise and his age when writing it.",
            "His treatise is \"Aryabhatiyam\", composed at just 23 years of age (499 CE)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र. 3",
            "आर्यभट ने सूर्यग्रहण और चंद्रग्रहण का क्या वैज्ञानिक कारण बताया?",
            "उन्होंने राहु-केतु अंधविश्वास का खंडन कर सिद्ध किया कि ग्रहण पृथ्वी और चंद्रमा की छाया पड़ने की प्राकृतिक खगोलीय घटना है।"
          ],
          "cells_en": [
            "L19 · Q3",
            "What scientific cause of eclipses did Aryabhata explain?",
            "Refuting Rahu-Ketu myths, he proved eclipses are shadows cast by Earth and the Moon."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र. 4",
            "भारत सरकार ने आर्यभट को किस ऐतिहासिक रूप में सम्मानित किया?",
            "19 अप्रैल 1975 को प्रक्षेपित भारत के प्रथम कृत्रिम अंतरिक्ष उपग्रह का नाम \"आर्यभट\" रखकर।"
          ],
          "cells_en": [
            "L19 · Q4",
            "How did India historically honour Aryabhata?",
            "By naming India’s first artificial satellite \"Aryabhata\" (launched 19 April 1975)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 20 · प्र. 1",
            "\"यशस्विनी\" कविता की कवयित्री कौन हैं और इसका मुख्य भाव क्या है?",
            "कवयित्री बेबी रानी हैं; यह कविता नारी को दया की वस्तु न मानकर शिक्षित, आत्मनिर्भर व स्वाभिमानी बनाने का आह्वान करती है।"
          ],
          "cells_en": [
            "L20 · Q1",
            "Who wrote Yashaswini and what is its central message?",
            "Baby Rani wrote it to champion women’s education, dignity, and self-reliance."
          ]
        },
        {
          "cells_hi": [
            "पाठ 20 · प्र. 2",
            "कविता में किन चार महान महिलाओं का उदाहरण दिया गया है?",
            "मदर टेरेसा, इंदिरा गांधी, कल्पना चावला और लता मंगेशकर का।"
          ],
          "cells_en": [
            "L20 · Q2",
            "Which four iconic women are named in the poem?",
            "Mother Teresa, Indira Gandhi, Kalpana Chawla, and Lata Mangeshkar."
          ]
        },
        {
          "cells_hi": [
            "पाठ 21–22 · प्र.",
            "गुरु की सीख और समय का महत्व पाठों का संयुक्त जीवन-संदेश क्या है?",
            "विनम्रतापूर्वक गुरु का मार्गदर्शन अपनाना और आलस्य त्यागकर अमूल्य समय का सदुपयोग करना ही सफलता की कुंजी है।"
          ],
          "cells_en": [
            "L21–22 · Q",
            "What combined life lesson do Lessons 21 and 22 impart?",
            "Combining humble respect for teachers’ counsel with disciplined time management unlocks success."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल — यशस्विनी)\n**काव्यांश:** *\"पग-नुपूर कंगन हार नहीं तुम विद्या से शृंगार करो, तुम खुद अपना सम्मान करो अपना नारीत्व स्वीकार करो॥\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-2** के पाठ 20 **\"यशस्विनी\"** से उद्धृत हैं। इसकी कवयित्री **बेबी रानी** हैं।\n- **प्रसंग:** इसमें कवयित्री नारियों को बाहरी आभूषणों के मोह से ऊपर उठकर शिक्षा और आत्मसम्मान को अपना सच्चा सौंदर्य बनाने की प्रेरणा देती हैं।\n- **व्याख्या:** कवयित्री कहती हैं कि हे नारी! पैरों की पायल (पग-नुपूर), हाथों के कंगन और गले के हार तुम्हारे वास्तविक आभूषण नहीं हैं। तुम्हें **विद्या (ज्ञान और शिक्षा)** से अपना शृंगार करना चाहिए, क्योंकि शिक्षा ही तुम्हें आत्मनिर्भर और शक्तिशाली बनाएगी। तुम स्वयं अपने महत्व को पहचानो, अपना सम्मान करो और गर्व के साथ अपने नारीत्व की शक्ति को स्वीकार करो।\n- **विशेष:** ओजस्वी एवं प्रेरक खड़ी बोली हिंदी; नारी-सशक्तिकरण का सशक्त उद्घोष।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model — Yashaswini)\n**Lines:** *\"Pag-nupoor kangan haar nahin tum vidya se shringar karo, tum khud apna samman karo apna naritva sweekar karo.\"*\n- **Reference:** From Lesson 20 *\"Yashaswini\"* (*Kislay Part-2*) by Baby Rani.\n- **Explanation:** Jewellery like anklets, bangles, and necklaces is not a woman’s truest ornament; adorning herself with **education (*Vidya*)** and embracing self-respect unlocks her true empowerment.",
    "exam_tip_hi": "आर्यभट के पाठ से **\"तारेगना (पटना)\"** और **\"नाव के यात्री का उदाहरण\"** लिखने से परीक्षक तुरंत पूरे 5/5 अंक देते हैं।",
    "exam_tip_en": "Including **Taregna (Patna)** and the **moving boat analogy** in Aryabhata answers earns full 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "कृत्रिम उपग्रह",
        "term_en": "Artificial Satellite",
        "pronunciation_hi": "कृ-त्रि-म उ-प-ग्र-ह",
        "definition_hi": "मानव निर्मित अंतरिक्ष यान जो पृथ्वी की परिक्रमा करता है (भारत का पहला उपग्रह: आर्यभट)।",
        "definition_en": "A human-made spacecraft orbiting Earth (India’s first: Aryabhata, 1975)."
      },
      {
        "term_hi": "अंधविश्वास",
        "term_en": "Superstition",
        "pronunciation_hi": "अं-ध-विश्-वास",
        "definition_hi": "बिना वैज्ञानिक तर्क या प्रमाण के किसी झूठी धारणा पर विश्वास करना।",
        "definition_en": "Blind belief in myths lacking scientific proof (refuted by Aryabhata)."
      }
    ],
    "quick_check": {
      "q_hi": "आर्यभट ने वृत्त की परिधि और व्यास के अनुपात (पाई) का लगभग कितना मान बताया था?",
      "q_en": "What approximate value of pi did Aryabhata compute?",
      "answer_hi": "**3.1416** (62832 को 20000 से भाग देने पर प्राप्त मान)।",
      "answer_en": "**3.1416** (ratio 62832 / 20000)."
    }
  },
  {
    "id": "nhl9-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Exam Question Bank & Model Answers",
    "analogy_hi": "बिहार के गौरव आर्यभट और प्रेरक कविता यशस्विनी से वार्षिक परीक्षा में सर्वाधिक पूछे जाने वाले OMR व लिखित प्रश्न नीचे दिए गए हैं।",
    "analogy_en": "High-frequency OMR and written exam questions from Lessons 19–22 are compiled below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — अध्याय 8 परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Chapter 8 Exam Bank",
      "caption_hi": "OMR एवं लिखित परीक्षा हेतु उच्च-आवृत्ति प्रश्नोत्तर",
      "caption_en": "High-yield OMR and subjective exam questions",
      "headers_hi": [
        "प्रकार व अंक",
        "परीक्षा प्रश्न",
        "सटीक मॉडल उत्तर"
      ],
      "headers_en": [
        "Type & Marks",
        "Exam Question",
        "Exact Model Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "आर्यभट का जन्म प्राचीन बिहार के किस नगर में हुआ था?",
            "कुसुमपुर / पाटलिपुत्र (वर्तमान पटना)।"
          ],
          "cells_en": [
            "OMR (1M)",
            "In which ancient city of Bihar was Aryabhata born?",
            "Kusumpur / Pataliputra (modern Patna)."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "आर्यभट के प्रसिद्ध गणितीय व खगोल ग्रंथ का नाम क्या है?",
            "आर्यभटीयम्।"
          ],
          "cells_en": [
            "OMR (1M)",
            "What is Aryabhata’s renowned treatise called?",
            "Aryabhatiyam."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "भारत का प्रथम कृत्रिम उपग्रह \"आर्यभट\" कब प्रक्षेपित किया गया?",
            "19 अप्रैल 1975 को।"
          ],
          "cells_en": [
            "OMR (1M)",
            "When was India’s first satellite Aryabhata launched?",
            "19 April 1975."
          ]
        },
        {
          "cells_hi": [
            "OMR (1 अंक)",
            "\"यशस्विनी\" कविता की कवयित्री कौन हैं?",
            "बेबी रानी।"
          ],
          "cells_en": [
            "OMR (1M)",
            "Who composed the poem Yashaswini?",
            "Baby Rani."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "आर्यभट ने पृथ्वी के घूर्णन को कैसे सिद्ध किया?",
            "चलती नाव में बैठे यात्री के उदाहरण से सिद्ध किया कि पृथ्वी अपनी धुरी पर घूमती है जिससे दिन-रात होते हैं।"
          ],
          "cells_en": [
            "Short (2M)",
            "How did Aryabhata illustrate Earth’s rotation?",
            "Via the moving boat analogy, showing Earth’s spin causes day and night."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "गणित और खगोलशास्त्र में आर्यभट के योगदान पर प्रकाश डालें।",
            "कुसुमपुर जन्म, आर्यभटीयम्, शून्य-दशमलव, पाई (3.1416), पृथ्वी घूर्णन, ग्रहण विज्ञान व 1975 उपग्रह।"
          ],
          "cells_en": [
            "Long (5M)",
            "Highlight Aryabhata’s contributions to math and astronomy.",
            "Pataliputra birth, Aryabhatiyam, zero/pi, Earth’s rotation, eclipses, and 1975 satellite."
          ]
        }
      ]
    },
    "concept_md_hi": "### 2-अंकीय सटीक मॉडल उत्तर\n1. **प्रश्न (2 अंक):** *\"यशस्विनी\" कविता में कवयित्री ने बेटियों के संदर्भ में समाज से क्या आग्रह किया है?*\n   - **मॉडल उत्तर:** कवयित्री बेबी रानी समाज से आग्रह करती हैं कि बेटियों के सपने और स्वतंत्रता न छीनी जाए। उन्हें दान या दया की वस्तु न समझकर मदर टेरेसा, इंदिरा गांधी, कल्पना चावला और लता मंगेशकर की तरह आगे बढ़ने का अवसर दिया जाए।\n2. **प्रश्न (2 अंक):** *आर्यभट ने ग्रहण से जुड़े किस अंधविश्वास का खंडन किया?*\n   - **मॉडल उत्तर:** आर्यभट ने राहु-केतु द्वारा सूर्य या चंद्रमा को निगलने के प्रचलित अंधविश्वास का खंडन किया और वैज्ञानिक रूप से सिद्ध किया कि ग्रहण पृथ्वी और चंद्रमा की छाया के कारण लगते हैं।",
    "concept_md_en": "### Crisp 2M Model Answers\n1. **Q (2M):** *What appeal does Baby Rani make to society in \"Yashaswini\"?*\n   - **Model Answer:** She appeals to society never to crush daughters’ dreams or treat them as objects of charity, letting them soar like Teresa, Indira, Kalpana, and Lata.\n2. **Q (2M):** *Which eclipse myth did Aryabhata refute?*\n   - **Model Answer:** He refuted the myth of Rahu-Ketu swallowing the sun or moon, proving eclipses are caused by shadows of Earth and the Moon.",
    "exam_tip_hi": "आर्यभट का जन्म वर्ष (**476 ई.**), ग्रंथ-रचना वर्ष (**499 ई., आयु 23 वर्ष**) और उपग्रह वर्ष (**1975 ई.**) — ये तीनों वर्ष एकदम स्पष्ट याद रखें!",
    "exam_tip_en": "Keep the three landmark years straight: **476 CE** (birth), **499 CE** (*Aryabhatiyam*), and **1975** (first Indian satellite).",
    "glossary_terms": [
      {
        "term_hi": "प्रक्षेपण",
        "term_en": "Launch (Spacecraft)",
        "pronunciation_hi": "प्र-क्षे-पण",
        "definition_hi": "उपग्रह या रॉकेट को अंतरिक्ष की कक्षा में भेजना।",
        "definition_en": "Sending a satellite or rocket into space orbit."
      },
      {
        "term_hi": "सौर वर्ष",
        "term_en": "Solar Year",
        "pronunciation_hi": "सौर वर्-ष",
        "definition_hi": "पृथ्वी द्वारा सूर्य की एक पूर्ण परिक्रमा में लगने वाला समय (लगभग 365 दिन 6 घंटे)।",
        "definition_en": "Time taken by Earth to complete one orbit around the Sun (~365.25 days)."
      }
    ],
    "quick_check": {
      "q_hi": "पटना के पास स्थित किस स्थान का संबंध आर्यभट की प्राचीन खगोलीय वेधशाला से माना जाता है?",
      "q_en": "Which place near Patna is famously linked to Aryabhata’s ancient astronomical observatory?",
      "answer_hi": "**तारेगना (मसौढ़ी, पटना)** — जिसका अर्थ ही \"तारों की गणना\" है।",
      "answer_en": "**Taregna (Masaurhi, Patna)** — literally meaning \"counting stars\"."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 19: आर्यभट",
      "fact_hi": "जन्म: 476 ई., कुसुमपुर/पाटलिपुत्र (पटना) | ग्रंथ: आर्यभटीयम् (499 ई., 23 वर्ष में) | वेधशाला: तारेगना।",
      "fact_en": "Born: 476 CE, Pataliputra (Patna) | Book: Aryabhatiyam (499 CE, age 23) | Taregna."
    },
    {
      "tag": "वैज्ञानिक खोजें व उपग्रह",
      "fact_hi": "शून्य-दशमलव, पाई = 3.1416, पृथ्वी का घूर्णन, ग्रहण का छाया सिद्धांत | उपग्रह: आर्यभट (19 अप्रैल 1975)।",
      "fact_en": "Zero/decimal, pi = 3.1416, Earth’s rotation, eclipse shadows | Satellite: 19 April 1975."
    },
    {
      "tag": "पाठ 20: यशस्विनी",
      "fact_hi": "कवयित्री: बेबी रानी | 4 आदर्श: टेरेसा, इंदिरा, कल्पना, लता | संदेश: विद्या से शृंगार करो।",
      "fact_en": "Poetess: Baby Rani | 4 Icons: Teresa, Indira, Kalpana, Lata | Adorn with Vidya."
    },
    {
      "tag": "पाठ 21–22 (पठन पाठ)",
      "fact_hi": "गुरु की सीख (विनम्रता व मार्गदर्शन) एवं समय का महत्व (बीता समय कभी नहीं लौटता)।",
      "fact_en": "Guru Ki Seekh (humility & mentorship) & Samay Ka Mahatva (lost time never returns)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"कवयित्री\" को गलत वर्तनी में \"कवियित्री\" लिख देते हैं।",
      "mistake_en": "Students misspell \"Kavayitri\" as \"Kaviyitri\".",
      "fix_hi": "शुद्ध वर्तनी हमेशा **कवयित्री** होती है (\"व\" पर कोई मात्रा नहीं, \"य\" पर छोटी इ की मात्रा)।",
      "fix_en": "Exact spelling is **कवयित्री** (no matra on व, short ि on य)."
    },
    {
      "mistake_hi": "भारत के प्रथम उपग्रह आर्यभट का प्रक्षेपण वर्ष 1975 के बजाय 1985 लिख देना।",
      "mistake_en": "Writing 1985 instead of 1975 for the Aryabhata satellite.",
      "fix_hi": "पक्का याद रखें: **19 अप्रैल 1975** को भारत का पहला उपग्रह \"आर्यभट\" प्रक्षेपित हुआ था।",
      "fix_en": "Exact date: **19 April 1975**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "आर्यभट की वैज्ञानिक खोजें (पृथ्वी का घूर्णन, ग्रहण, पाई, शून्य)",
      "topic_en": "Aryabhata’s Scientific Discoveries & Satellite Honour",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "यशस्विनी कविता का नारी-सशक्तिकरण संदेश एवं समय का महत्व निबंध",
      "topic_en": "Women’s Empowerment in Yashaswini & Value of Time Essay",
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
  'bseb-9-sil-nhi-ch8',
  2,
  'छात्र पाटलिपुत्र के महान वैज्ञानिक आर्यभट की खोजों का वर्णन कर सकेंगे, "यशस्विनी" कविता से नारी-शिक्षा का संदेश लिख सकेंगे तथा गुरु-आदर और समय-पालन का अभ्यास करेंगे।',
  'Students will explain Aryabhata’s discoveries, interpret Baby Rani’s empowerment message in Yashaswini, and apply mentorship and time discipline.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "आर्यभट की जीवनी, चलती नाव प्रयोग एवं खगोलीय खोजें",
    "phase_en": "Aryabhata’s Biography, Boat Analogy & Astronomical Discoveries",
    "teacher_action_hi": "ब्लैकबोर्ड पर एक गोला बनाकर पृथ्वी का घूर्णन और सूर्य/चंद्र ग्रहण में छाया का खेल समझाएँ। 476 ई. कुसुमपुर, तारेगना, आर्यभटीयम्, पाई (3.1416) और 1975 उपग्रह के तथ्य लिखवाएँ।",
    "teacher_action_en": "Sketch Earth’s rotation and eclipse shadows on the board; list Pataliputra 476 CE, Taregna, Aryabhatiyam, pi, and the 1975 satellite.",
    "student_check_hi": "छात्रों से पूछें: आर्यभट ने किस आयु में आर्यभटीयम् लिखा और ग्रहण का वास्तविक कारण क्या बताया?",
    "student_check_en": "Check: Aryabhata’s age when composing Aryabhatiyam and the scientific cause of eclipses."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "यशस्विनी का ओजस्वी पाठ, पाठ 21–22 सार व प्रश्नोत्तर लेखन",
    "phase_en": "Yashaswini Recitation, Lessons 21–22 Synthesis & Written Practice",
    "teacher_action_hi": "\"यशस्विनी\" कविता का सामूहिक वाचन कराकर चारों आदर्श महिलाओं (टेरेसा, इंदिरा, कल्पना, लता) पर चर्चा करें। अंत में पाठ 21–22 (गुरु की सीख व समय का महत्व) जोड़कर 2M/5M उत्तर अभ्यास कराएँ।",
    "teacher_action_en": "Recite Yashaswini together, discuss its four female role models, summarize Lessons 21–22, and guide 2M/5M answer writing.",
    "student_check_hi": "छात्रों से पूछें कि नारी का सच्चा शृंगार क्या है और बीता समय क्यों अमूल्य है।",
    "student_check_en": "Ask students what a woman’s truest adornment is and why time is priceless."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 19, 20, 21 व 22 (किसलय समापन)",
    "heading_en": "Blackboard Master Box — Lessons 19–22 (Kislay Finale)",
    "points_hi": [
      "पाठ 19: आर्यभट — जन्म 476 ई., कुसुमपुर/पाटलिपुत्र (पटना) | ग्रंथ: आर्यभटीयम् (23 वर्ष में)",
      "खोजें: शून्य-दशमलव, पाई (3.1416), पृथ्वी का घूर्णन, ग्रहण = छाया | उपग्रह: 19 अप्रैल 1975",
      "पाठ 20: यशस्विनी (बेबी रानी) — टेरेसा, इंदिरा, कल्पना, लता | \"तुम विद्या से शृंगार करो\"",
      "पाठ 21–22: गुरु की सीख (विनम्रता) + समय का महत्व (बीता समय कभी लौटकर नहीं आता)"
    ],
    "points_en": [
      "L19: Aryabhata — Born 476 CE, Pataliputra | Book: Aryabhatiyam (age 23)",
      "Discoveries: Zero, pi (3.1416), Earth’s spin, eclipse shadows | Satellite: 19 April 1975",
      "L20: Yashaswini (Baby Rani) — Teresa, Indira, Kalpana, Lata | Adorn with Vidya",
      "L21–22: Guru Ki Seekh & Samay Ka Mahatva (lost time never returns)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरी दैनिक समय-सारणी निर्माण (5-मिनट व्यावहारिक अभ्यास)",
    "title_en": "Build My Daily Timetable (5-Minute Practical Activity)",
    "materials_hi": "केवल छात्र की कॉपी और कलम",
    "materials_en": "Student notebook and pen only",
    "steps_hi": "प्रत्येक छात्र पाठ 22 (\"समय का महत्व\") से प्रेरित होकर अपनी 24 घंटे की संतुलित समय-सारणी (पढ़ाई, विद्यालय, खेल, नींद) कॉपी के अंतिम पृष्ठ पर बनाए।",
    "steps_en": "Inspired by Lesson 22, every student drafts a balanced 24-hour timetable covering study, school, play, and rest."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "आर्यभट की 5 वैज्ञानिक खोजें तथा यशस्विनी कविता की 6 प्रमुख पंक्तियाँ कॉपी में लिखें।",
    "task_en": "List Aryabhata’s 5 discoveries and copy 6 key lines of Yashaswini."
  },
  {
    "level": "BOARD",
    "task_hi": "आर्यभट का ग्रहण-सिद्धांत (2M) और \"यशस्विनी\" कविता का भावार्थ (5M) तैयार करें।",
    "task_en": "Write the 2M answer on Aryabhata’s eclipse theory and 5M explanation of Yashaswini."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"समय का महत्व\" विषय पर 200 शब्दों का एक आकर्षक बोर्ड-स्तरीय निबंध लिखें।",
    "task_en": "Write a 200-word board-standard essay on \"Samay Ka Mahatva\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि पृथ्वी के घूमने की खोज सबसे पहले यूरोप के वैज्ञानिकों ने की थी।",
    "misconception_en": "Students assume Earth’s rotation was discovered first in Europe.",
    "correction_hi": "गर्व के साथ बताएँ कि यूरोपीय वैज्ञानिक कोपरनिकस से लगभग **एक हज़ार वर्ष पूर्व (499 ई.)** बिहार के पाटलिपुत्र में आर्यभट ने इसे सिद्ध कर दिया था।",
    "correction_en": "Highlight proudly that Aryabhata in Pataliputra proved Earth’s rotation over **1,000 years before Copernicus**."
  },
  {
    "misconception_hi": "छात्र \"यशस्विनी\" को किसी एक व्यक्ति का नाम समझ लेते हैं।",
    "misconception_en": "Students mistake \"Yashaswini\" for a specific character’s name.",
    "correction_hi": "स्पष्ट करें कि **यशस्विनी** एक सम्मानजनक विशेषण है, जिसका अर्थ **यश और गौरव प्राप्त करने वाली प्रत्येक शिक्षित नारी** है।",
    "correction_en": "Explain that **Yashaswini** means every accomplished, respected woman shining through education."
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
    '10000026-0008-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'आर्यभट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'आर्यभट का जन्मस्थान, अमर ग्रंथ, प्रमुख खोजें और उपग्रह तिथि दोहराएँ।',
    'Review Aryabhata’s birthplace, treatise, key discoveries, and satellite date.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 19: आर्यभट — जन्म, ग्रंथ, वेधशाला, पाई का मान और उपग्रह तिथि बताएँ।",
  "front_en": "L19: Aryabhata — Birth, book, observatory, pi value, and satellite launch date.",
  "back_hi": "जन्म: 476 ई., कुसुमपुर/पाटलिपुत्र (पटना) · ग्रंथ: आर्यभटीयम् (23 वर्ष में) · वेधशाला: तारेगना · पाई: 3.1416 · भारत का पहला उपग्रह: 19 अप्रैल 1975।",
  "back_en": "Born 476 CE, Pataliputra · Book: Aryabhatiyam (age 23) · Taregna · Pi: 3.1416 · First satellite: 19 April 1975.",
  "pronunciation_hi": "आर्-य-भ-टी-यम् · कु-सु-म-पुर · ता-रे-ग-ना",
  "mnemonic_hi": "ट्रिक: 476 जन्म -> 499 आर्यभटीयम् (23 वर्ष) -> 1975 उपग्रह!",
  "mnemonic_en": "Tip: 476 birth -> 499 Aryabhatiyam (age 23) -> 1975 satellite!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'यशस्विनी व समय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'यशस्विनी कविता की कवयित्री, चार आदर्श महिलाएँ और पाठ 21–22 का सार याद करें।',
    'Recall the poetess and 4 icons of Yashaswini plus the core message of Lessons 21–22.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पाठ 20–22: यशस्विनी की कवयित्री, 4 आदर्श महिलाएँ, सच्चा शृंगार + समय का महत्व बताएँ।",
  "front_en": "L20–22: Yashaswini poetess, 4 icons, true ornament + value of time.",
  "back_hi": "कवयित्री: बेबी रानी · 4 आदर्श: मदर टेरेसा, इंदिरा गांधी, कल्पना चावला, लता मंगेशकर · सच्चा शृंगार: विद्या · समय का महत्व: बीता समय कभी नहीं लौटता।",
  "back_en": "Baby Rani · 4 icons: Teresa, Indira, Kalpana, Lata · True ornament: Vidya · Time: once lost, never returns.",
  "pronunciation_hi": "य-शस्-वि-नी · पग-नु-पूर · विद्-या शृं-गार",
  "mnemonic_hi": "ट्रिक: टेरेसा-इंदिरा-कल्पना-लता + विद्या का शृंगार = यशस्विनी!",
  "mnemonic_en": "Tip: Teresa-Indira-Kalpana-Lata + Knowledge = Yashaswini!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'आर्यभट और यशस्विनी पाठों के प्रमुख तथ्यों का मिलान करें।', 'Pair scientific milestones and literary facts from Lessons 19–22.',
    'आर्यभटीयम् = 23 वर्ष की आयु में रचित ग्रंथ, तारेगना = खगोलीय वेधशाला, बेबी रानी = यशस्विनी कवयित्री, 19 अप्रैल 1975 = आर्यभट उपग्रह।', 'Each match corresponds accurately to Lessons 19–22.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 19 से 22 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Lessons 19–22",
  "pairs": [
    {
      "id": "n8-m1",
      "left_hi": "आर्यभटीयम् (499 ई.)",
      "left_en": "Aryabhatiyam (499 CE)",
      "right_hi": "23 वर्ष की आयु में आर्यभट द्वारा रचित ग्रंथ",
      "right_en": "Treatise authored by Aryabhata at age 23"
    },
    {
      "id": "n8-m2",
      "left_hi": "तारेगना (पटना)",
      "left_en": "Taregna (Patna)",
      "right_hi": "आर्यभट की प्राचीन खगोलीय वेधशाला",
      "right_en": "Aryabhata’s ancient astronomical observatory"
    },
    {
      "id": "n8-m3",
      "left_hi": "बेबी रानी",
      "left_en": "Baby Rani",
      "right_hi": "यशस्विनी कविता की कवयित्री",
      "right_en": "Poetess of Yashaswini"
    },
    {
      "id": "n8-m4",
      "left_hi": "19 अप्रैल 1975",
      "left_en": "19 April 1975",
      "right_hi": "भारत के प्रथम उपग्रह आर्यभट का प्रक्षेपण",
      "right_en": "Launch of India’s first satellite Aryabhata"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'आर्यभट की प्रमुख खगोलीय खोज से जुड़ा वाक्य सही क्रम में सजाएँ:',
    'Arrange the sentence on Aryabhata’s key astronomical discovery:',
    NULL, NULL,
    '"आर्यभट ने" से शुरू करें और "घूमती है" पर समाप्त करें।', 'Start with "आर्यभट ने" and end with "घूमती है".',
    'सही वाक्य: "आर्यभट ने सिद्ध किया कि पृथ्वी अपनी धुरी पर घूमती है"।', 'Exact sentence: "आर्यभट ने सिद्ध किया कि पृथ्वी अपनी धुरी पर घूमती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पृथ्वी के घूर्णन से जुड़ा शुद्ध वाक्य जोड़ें",
  "prompt_en": "Assemble the sentence on Earth’s rotation",
  "grammar_formula": "मुख्य उपवाक्य (आर्यभट ने सिद्ध किया) + योजक (कि) + आश्रित उपवाक्य",
  "tokens": [
    "आर्यभट",
    "ने",
    "सिद्ध",
    "किया",
    "कि",
    "पृथ्वी",
    "अपनी",
    "धुरी",
    "पर",
    "घूमती",
    "है"
  ],
  "distractors": [
    "स्थिर",
    "चपटी"
  ],
  "correct_sentence": "आर्यभट ने सिद्ध किया कि पृथ्वी अपनी धुरी पर घूमती है",
  "pronunciation_hi": "आर्-य-भट ने सि-द्ध कि-या कि पृथ्-वी अ-प-नी धु-री पर घू-म-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    '"यशस्विनी" कविता की प्रेरक पंक्ति को सही क्रम में बनाएँ:',
    'Arrange the empowering verse line from "Yashaswini":',
    NULL, NULL,
    '"कंगन हार" से शुरू करें और "शृंगार करो" पर समाप्त करें।', 'Begin with "कंगन हार" and end with "शृंगार करो".',
    'सही पंक्ति: "कंगन हार नहीं तुम विद्या से शृंगार करो"।', 'Exact line: "कंगन हार नहीं तुम विद्या से शृंगार करो".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "विद्या के शृंगार वाली कविता पंक्ति जोड़ें",
  "prompt_en": "Assemble the verse on adorning oneself with knowledge",
  "grammar_formula": "निषेध-पद (कंगन हार नहीं) + कर्ता (तुम) + करण (विद्या से) + क्रिया (शृंगार करो)",
  "tokens": [
    "कंगन",
    "हार",
    "नहीं",
    "तुम",
    "विद्या",
    "से",
    "शृंगार",
    "करो"
  ],
  "distractors": [
    "आलस्य",
    "भय"
  ],
  "correct_sentence": "कंगन हार नहीं तुम विद्या से शृंगार करो",
  "pronunciation_hi": "कं-गन हार न-हीं तुम विद्-या से शृं-गार क-रो"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    '2-अंकीय प्रश्न "आर्यभट ने ग्रहण के विषय में किस अंधविश्वास का खंडन किया?" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2 marks answer for "Which superstition did Aryabhata refute regarding eclipses?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें राहु-केतु मान्यता के खंडन और पृथ्वी-चंद्रमा की छाया के वैज्ञानिक कारण का उल्लेख हो।', 'Select the response refuting Rahu-Ketu and explaining shadows of Earth and Moon.',
    'राहु-केतु द्वारा सूर्य-चंद्र निगलने की धारणा का खंडन कर पृथ्वी व चंद्रमा की छाया को ग्रहण का कारण बताना पूर्ण 2/2 अंक दिलाता है।', 'Refuting Rahu-Ketu and stating the shadow mechanism earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: आर्यभट का ग्रहण-विज्ञान (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Aryabhata’s Eclipse Science (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "आर्यभट ने कहा कि ग्रहण केवल समुद्र में ज्वार आने के कारण लगते हैं।",
      "label_en": "Aryabhata said eclipses happen solely due to ocean tides."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "आर्यभट ने ग्रहण के विषय में कोई भी वैज्ञानिक सिद्धांत नहीं दिया था।",
      "label_en": "Aryabhata did not propose any theory about eclipses."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "आर्यभट ने माना कि राहु और केतु ही सूर्य व चंद्रमा को निगल लेते हैं।",
      "label_en": "Aryabhata agreed that Rahu and Ketu swallow the Sun and Moon."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "आर्यभट ने राहु-केतु द्वारा सूर्य-चंद्र निगलने के अंधविश्वास का खंडन किया और वैज्ञानिक रूप से सिद्ध किया कि ग्रहण पृथ्वी और चंद्रमा की छाया पड़ने से होते हैं।",
      "label_en": "Aryabhata refuted the Rahu-Ketu myth and scientifically proved that eclipses occur due to shadows cast by the Earth and the Moon."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'आर्यभट जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'महान गणितज्ञ एवं खगोलशास्त्री आर्यभट का जन्म प्राचीन बिहार के किस नगर में हुआ था?',
    'In which ancient city of Bihar was mathematician-astronomer Aryabhata born?',
    $json$[{"key":"A","text_hi":"कुसुमपुर / पाटलिपुत्र (पटना)","text_en":"Kusumpur / Pataliputra (Patna)"},{"key":"B","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"C","text_hi":"मधुबनी","text_en":"Madhubani"},{"key":"D","text_hi":"बक्सर","text_en":"Buxar"}]$json$::jsonb, 'A',
    'वर्तमान बिहार की राजधानी का प्राचीन ऐतिहासिक नाम।', 'Ancient historic name of Bihar’s modern capital.',
    'आर्यभट का जन्म 476 ई. में कुसुमपुर / पाटलिपुत्र (वर्तमान पटना) में हुआ था।', 'Aryabhata was born in Kusumpur/Pataliputra (Patna) in 476 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'आर्यभट का ग्रंथ', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'मात्र 23 वर्ष की आयु में आर्यभट द्वारा रचित विश्वप्रसिद्ध ग्रंथ का नाम क्या है?',
    'What is the name of the world-famous treatise written by Aryabhata at age 23?',
    $json$[{"key":"A","text_hi":"सी-यू-की","text_en":"Si-Yu-Ki"},{"key":"B","text_hi":"आर्यभटीयम्","text_en":"Aryabhatiyam"},{"key":"C","text_hi":"अर्थशास्त्र","text_en":"Arthashastra"},{"key":"D","text_hi":"काव्यमीमांसा","text_en":"Kavyamimamsa"}]$json$::jsonb, 'B',
    'यह ग्रंथ स्वयं उनके नाम पर आधारित है (499 ई.)।', 'Named directly after Aryabhata himself (composed 499 CE).',
    'आर्यभट ने 499 ई. में 23 वर्ष की उम्र में "आर्यभटीयम्" की रचना की।', 'Aryabhata wrote *Aryabhatiyam* at the age of 23.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'यशस्विनी कवयित्री', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"यशस्विनी" कविता की रचना किस कवयित्री ने की है?',
    'Which poetess composed the poem "Yashaswini"?',
    $json$[{"key":"A","text_hi":"निर्मला पुतुल","text_en":"Nirmala Putul"},{"key":"B","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"C","text_hi":"बेबी रानी","text_en":"Baby Rani"},{"key":"D","text_hi":"सुधा","text_en":"Sudha"}]$json$::jsonb, 'C',
    'किसलय भाग-2 के पाठ 20 की रचनाकार।', 'Poetess of Lesson 20 in Kislay Part-2.',
    '"यशस्विनी" कविता की कवयित्री बेबी रानी हैं।', 'Baby Rani wrote "Yashaswini".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'उपग्रह प्रक्षेपण वर्ष', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'भारत का प्रथम कृत्रिम अंतरिक्ष उपग्रह "आर्यभट" किस वर्ष प्रक्षेपित किया गया था?',
    'In which year was India’s first artificial satellite "Aryabhata" launched?',
    $json$[{"key":"A","text_hi":"1950 ई.","text_en":"1950"},{"key":"B","text_hi":"1965 ई.","text_en":"1965"},{"key":"C","text_hi":"1985 ई.","text_en":"1985"},{"key":"D","text_hi":"1975 ई.","text_en":"1975"}]$json$::jsonb, 'D',
    '19 अप्रैल को अंतरिक्ष में भेजा गया भारत का पहला उपग्रह।', 'Launched on 19 April during the mid-1970s.',
    '19 अप्रैल 1975 को भारत का पहला उपग्रह "आर्यभट" प्रक्षेपित किया गया।', 'India’s first satellite *Aryabhata* launched on 19 April 1975.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'यशस्विनी का संदेश', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"यशस्विनी" कविता में नारियों को पग-नुपूर, कंगन व हार के स्थान पर किससे शृंगार करने को कहा गया है?',
    'In "Yashaswini", with what are women urged to adorn themselves instead of ornaments?',
    $json$[{"key":"A","text_hi":"विद्या (शिक्षा) से","text_en":"With Vidya (education/knowledge)"},{"key":"B","text_hi":"सोने के मुकुट से","text_en":"With a gold crown"},{"key":"C","text_hi":"रेशमी वस्त्रों से","text_en":"With silk robes"},{"key":"D","text_hi":"फूलों की माला से","text_en":"With flower garlands"}]$json$::jsonb, 'A',
    '"तुम ... से शृंगार करो" पंक्ति को पूर्ण करें।', 'Complete the verse: "Tum ... se shringar karo".',
    'कवयित्री ने नारियों को बाहरी आभूषणों के बजाय "विद्या से शृंगार" करने की प्रेरणा दी है।', 'Women are urged to adorn themselves with Vidya (knowledge).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'आर्यभट का पाई मान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'आर्यभट ने वृत्त की परिधि और व्यास के अनुपात (पाई) का लगभग कितना मान निकाला था?',
    'What approximate value of pi did Aryabhata calculate?',
    $json$[{"key":"A","text_hi":"2.1416","text_en":"2.1416"},{"key":"B","text_hi":"3.1416","text_en":"3.1416"},{"key":"C","text_hi":"4.1416","text_en":"4.1416"},{"key":"D","text_hi":"1.4142","text_en":"1.4142"}]$json$::jsonb, 'B',
    '62832 को 20000 से विभाजित करने पर प्राप्त मान।', 'Exact quotient of 62832 divided by 20000.',
    'आर्यभट ने पाई का सटीक मान 3.1416 बताया था।', 'Aryabhata accurately computed pi as 3.1416.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'वर्तनी शुद्धि व्याकरण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"कवि" शब्द का शुद्ध वर्तनी वाला स्त्रीलिंग रूप निम्नलिखित में से कौन-सा है?',
    'Which of the following is the correctly spelled feminine form of "Kavi"?',
    $json$[{"key":"A","text_hi":"कवियित्री","text_en":"Kaviyitri"},{"key":"B","text_hi":"कवीयत्री","text_en":"Kaveeyatri"},{"key":"C","text_hi":"कवयित्री","text_en":"Kavayitri"},{"key":"D","text_hi":"कवियत्री","text_en":"Kaviyatri"}]$json$::jsonb, 'C',
    '"व" पर कोई मात्रा नहीं और "य" पर छोटी इ की मात्रा लगती है।', 'No vowel sign on व, short ि on य.',
    'हिंदी वर्तनी के अनुसार "कवि" का शुद्ध स्त्रीलिंग रूप "कवयित्री" है।', 'The standard feminine spelling in Hindi is कवयित्री.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'समय का महत्व सार', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'पाठ "समय का महत्व" के अनुसार निम्नलिखित में से कौन-सा कथन पूर्णतः सत्य है?',
    'Which statement best captures the message of "Samay Ka Mahatva"?',
    $json$[{"key":"A","text_hi":"खोया हुआ समय पैसों से खरीदा जा सकता है","text_en":"Lost time can be bought with money"},{"key":"B","text_hi":"आज का काम हमेशा कल पर टालना चाहिए","text_en":"Today’s work should be put off till tomorrow"},{"key":"C","text_hi":"प्रकृति में समय का कोई नियम नहीं होता","text_en":"Nature follows no rule of time"},{"key":"D","text_hi":"खोया धन व ज्ञान पुनः मिल सकता है, किंतु बीता समय कभी नहीं लौटता","text_en":"Lost wealth or knowledge may return, but lost time never comes back"}]$json$::jsonb, 'D',
    'समय की अमूल्यता को दर्शाने वाला सर्वमान्य सत्य।', 'The universal truth proving why time is priceless.',
    'धन, स्वास्थ्य व ज्ञान परिश्रम से लौट सकते हैं, पर बीता हुआ समय कभी लौटकर नहीं आता।', 'Lost wealth or knowledge can be regained, never a wasted moment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'Exam Pool: तारेगना वेधशाला', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'पटना के निकट स्थित किस स्थान को आर्यभट की खगोलीय वेधशाला के रूप में जाना जाता है?',
    'Which site near Patna is renowned as Aryabhata’s astronomical observatory?',
    $json$[{"key":"A","text_hi":"तारेगना","text_en":"Taregna"},{"key":"B","text_hi":"सोनपुर","text_en":"Sonepur"},{"key":"C","text_hi":"सिमरिया","text_en":"Simaria"},{"key":"D","text_hi":"जगदीशपुर","text_en":"Jagdishpur"}]$json$::jsonb, 'A',
    'इस स्थान के नाम का अर्थ ही "तारों की गणना" है।', 'Its very name means "counting stars".',
    'पटना के पास मसौढ़ी स्थित "तारेगना" आर्यभट की प्रसिद्ध खगोलीय वेधशाला रहा है।', 'Taregna near Patna is famed as Aryabhata’s observatory.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'Exam Pool: यशस्विनी के चार आदर्श', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"यशस्विनी" कविता में बेटियों को किन चार महान महिलाओं जैसा बनने की प्रेरणा दी गई है?',
    'Which four iconic women are cited as role models in "Yashaswini"?',
    $json$[{"key":"A","text_hi":"मीरा, सुधा, सुस्मिता और गुड्डी","text_en":"Meera, Sudha, Susmita, and Guddi"},{"key":"B","text_hi":"टेरेसा, इंदिरा, कल्पना और लता","text_en":"Teresa, Indira, Kalpana, and Lata"},{"key":"C","text_hi":"लक्ष्मीबाई, अहिल्या, गार्गी और मैत्रेयी","text_en":"Lakshmibai, Ahilya, Gargi, and Maitreyi"},{"key":"D","text_hi":"आशियम्मा, सोना, निर्मला और महादेवी","text_en":"Ashiamma, Sona, Nirmala, and Mahadevi"}]$json$::jsonb, 'B',
    'सेवा (मदर टेरेसा), नेतृत्व (इंदिरा), अंतरिक्ष (कल्पना) और संगीत (लता) के प्रतीक।', 'Icons of service, leadership, space flight, and music.',
    'कविता में मदर टेरेसा, इंदिरा गांधी, कल्पना चावला और लता मंगेशकर का नाम लिया गया है।', 'The poem names Mother Teresa, Indira Gandhi, Kalpana Chawla, and Lata Mangeshkar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'Exam Pool: आर्यभट जन्म वर्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'महान गणितज्ञ आर्यभट का जन्म किस ईसवी वर्ष में हुआ था?',
    'In which year CE was the great mathematician Aryabhata born?',
    $json$[{"key":"A","text_hi":"629 ई.","text_en":"629 CE"},{"key":"B","text_hi":"1398 ई.","text_en":"1398 CE"},{"key":"C","text_hi":"476 ई.","text_en":"476 CE"},{"key":"D","text_hi":"1777 ई.","text_en":"1777 CE"}]$json$::jsonb, 'C',
    '499 ई. में 23 वर्ष की आयु में आर्यभटीयम् लिखने से ठीक 23 वर्ष पूर्व।', 'Exactly 23 years before composing Aryabhatiyam in 499 CE.',
    'आर्यभट का जन्म 476 ई. में पाटलिपुत्र (कुसुमपुर) में हुआ था।', 'Aryabhata was born in 476 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'Exam Pool: एक शब्द प्रतिस्थापन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'आकाश के ग्रहों, तारों और नक्षत्रों का वैज्ञानिक अध्ययन करने वाले विद्वान को एक शब्द में क्या कहते हैं?',
    'What is the single Hindi word for a scientist who studies stars, planets, and celestial bodies?',
    $json$[{"key":"A","text_hi":"भूगर्भशास्त्री","text_en":"Geologist"},{"key":"B","text_hi":"वनस्पतिशास्त्री","text_en":"Botanist"},{"key":"C","text_hi":"समाजशास्त्री","text_en":"Sociologist"},{"key":"D","text_hi":"खगोलशास्त्री","text_en":"Astronomer (Khagolshastri)"}]$json$::jsonb, 'D',
    '"खगोल" (आकाश-मंडल) से निर्मित शब्द।', 'Derived from "Khagol" (celestial sphere).',
    'ग्रह-नक्षत्रों का अध्ययन करने वाले वैज्ञानिक को "खगोलशास्त्री" कहा जाता है।', 'An astronomer is called a *Khagolshastri* in Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    '"यशस्विनी" कविता का मूल संदेश अपने शब्दों में संक्षेप में लिखिए।',
    'Summarize the core message of the poem "Yashaswini" in your own words.',
    NULL, NULL,
    'बेटियों के सपनों की आज़ादी, चारों आदर्श महिलाओं और "विद्या से शृंगार" का उल्लेख करें।', 'Mention freedom for daughters’ dreams, the 4 role models, and adorning with knowledge.',
    NULL, NULL,
    'कवयित्री **बेबी रानी** की कविता *"यशस्विनी"* नारी-स्वाभिमान और शिक्षा का सशक्त संदेश देती है:
1. **समान अवसर:** नारी दान या दया की वस्तु नहीं है; उसके सपने न छीनकर उसे मदर टेरेसा, इंदिरा गांधी, कल्पना चावला और लता मंगेशकर की तरह उड़ान भरने देनी चाहिए।
2. **विद्या का शृंगार:** कवयित्री नारियों को पायल-कंगन के बजाय **विद्या से शृंगार** करने और आत्मसम्मान से जीने की प्रेरणा देती हैं।', '**Baby Rani’s** poem *"Yashaswini"* delivers a powerful message of women’s empowerment:
1. **Equal Opportunity:** Women are not objects of pity; society must let daughters soar like Mother Teresa, Indira Gandhi, Kalpana Chawla, and Lata Mangeshkar.
2. **True Adornment:** Rather than jewellery, women should adorn themselves with **Vidya (education)** and embrace self-respect.',
    $json$[{"cue_hi":"नारी दया की वस्तु नहीं; सपनों की आज़ादी","cue_en":"Not object of pity; freedom for dreams"},{"cue_hi":"टेरेसा-इंदिरा-कल्पना-लता व विद्या से शृंगार","cue_en":"Four icons & adornment with Vidya"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बेटियों के सपनों की आज़ादी व चारों आदर्श महिलाओं का उल्लेख","criterion_en":"Mentioning daughters’ freedom and the four iconic women"},{"step_no":2,"marks":1,"criterion_hi":"\"विद्या से शृंगार\" और आत्मसम्मान के संदेश की व्याख्या","criterion_en":"Explaining adornment through knowledge and self-respect"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0008-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch8', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'महान गणितज्ञ एवं खगोलशास्त्री आर्यभट के जीवन और विश्व-विज्ञान में उनके अमूल्य योगदान का विस्तार से वर्णन कीजिए।',
    'Describe in detail the life of great mathematician-astronomer Aryabhata and his priceless contributions to world science.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: जन्म व आर्यभटीयम्, गणितीय योगदान (शून्य-पाई), खगोलीय खोजें (घूर्णन व ग्रहण), और राष्ट्रीय सम्मान (1975 उपग्रह)।', 'Organize in 4 parts: Birth & Aryabhatiyam, Math breakthroughs, Astronomy discoveries, and 1975 satellite honour.',
    NULL, NULL,
    '**आर्यभट** प्राचीन बिहार और संपूर्ण भारत के विश्वविख्यात गणितज्ञ एवं खगोलशास्त्री थे।
1. **जन्म और अमर ग्रंथ:** उनका जन्म **476 ई.** में प्राचीन बिहार के **कुसुमपुर / पाटलिपुत्र (वर्तमान पटना)** में हुआ था। मात्र 23 वर्ष की आयु (499 ई.) में उन्होंने ***आर्यभटीयम्*** नामक महान ग्रंथ की रचना की। पटना के निकट **तारेगना** उनकी प्रसिद्ध वेधशाला रहा है।
2. **गणित में क्रांतिकारी योगदान:** आर्यभट ने **शून्य (0)** और दशमलव स्थान-मान प्रणाली को सुदृढ़ किया तथा वृत्त की परिधि-व्यास अनुपात **पाई** का सटीक मान **3.1416** निकाला।
3. **खगोलशास्त्र और अंधविश्वास खंडन:** उन्होंने चलती नाव के उदाहरण से सिद्ध किया कि **पृथ्वी अपनी धुरी पर घूमती है**, जिससे दिन-रात होते हैं। उन्होंने राहु-केतु अंधविश्वास का खंडन कर बताया कि सूर्यग्रहण और चंद्रग्रहण पृथ्वी व चंद्रमा की छाया पड़ने की वैज्ञानिक घटनाएँ हैं।
4. **अमर राष्ट्रीय सम्मान:** आर्यभट के ऐतिहासिक योगदान के सम्मान में भारत ने **19 अप्रैल 1975** को अपने प्रथम कृत्रिम अंतरिक्ष उपग्रह का नाम **"आर्यभट"** रखा। उनका जीवन हर विद्यार्थी को तर्कशील और वैज्ञानिक दृष्टिकोण अपनाने की प्रेरणा देता है।', '**Aryabhata** was ancient Bihar’s world-renowned mathematician and astronomer.
1. **Birth & Masterpiece:** Born in **476 CE** at **Kusumpur/Pataliputra (Patna)**, he authored ***Aryabhatiyam*** in 499 CE at age 23 and observed skies from **Taregna**.
2. **Mathematical Genius:** He strengthened the **zero** and decimal place-value system and computed **pi ≈ 3.1416**.
3. **Astronomical Breakthroughs:** Using the moving boat analogy, he proved **Earth rotates on its axis** (causing day and night) and refuted the Rahu-Ketu myth by explaining eclipses through shadows.
4. **National Honour:** On **19 April 1975**, India honoured him by naming its first artificial satellite **"Aryabhata"**, inspiring generations to embrace scientific thinking.',
    $json$[{"cue_hi":"476 ई. कुसुमपुर/पाटलिपुत्र · तारेगना · आर्यभटीयम् (23 वर्ष)","cue_en":"476 CE Pataliputra · Taregna · Aryabhatiyam (age 23)"},{"cue_hi":"गणित: शून्य-दशमलव व पाई = 3.1416","cue_en":"Math: zero/decimal & pi = 3.1416"},{"cue_hi":"खगोल: पृथ्वी घूर्णन (नाव उदाहरण) व ग्रहण = छाया","cue_en":"Astronomy: Earth’s spin & eclipse shadows"},{"cue_hi":"सम्मान: प्रथम भारतीय उपग्रह आर्यभट (19 अप्रैल 1975)","cue_en":"Honour: India’s first satellite (19 April 1975)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"476 ई. पाटलिपुत्र जन्म, तारेगना व आर्यभटीयम् (23 वर्ष) का उल्लेख","criterion_en":"Mentioning 476 CE Pataliputra birth, Taregna, and Aryabhatiyam"},{"step_no":2,"marks":1.5,"criterion_hi":"शून्य, दशमलव प्रणाली और पाई (3.1416) के गणितीय योगदान का वर्णन","criterion_en":"Explaining zero, decimal place value, and pi (3.1416)"},{"step_no":3,"marks":1.5,"criterion_hi":"पृथ्वी के घूर्णन (नाव उदाहरण) और ग्रहण के वैज्ञानिक कारण का स्पष्टीकरण","criterion_en":"Explaining Earth’s rotation and eclipse shadow science"},{"step_no":4,"marks":1,"criterion_hi":"19 अप्रैल 1975 के प्रथम उपग्रह \"आर्यभट\" व वैज्ञानिक प्रेरणा का निष्कर्ष","criterion_en":"Concluding with the 1975 Aryabhata satellite honour"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-9-SIL-NHI-CH9 — Class 9 Non-Hindi Complete Grammar Mastery (Vyakaran — Code 106)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कक्षा 9 अहिन्दी व्याकरण संपूर्ण मास्टरी",
  "title_en": "30-Second Mindmap: Class 9 Non-Hindi Grammar Mastery",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-9-root",
    "label_hi": "अहिन्दी व्याकरण मास्टरी",
    "label_en": "Non-Hindi Grammar Mastery",
    "subtitle_hi": "BSEB कक्षा 9 (कोड 106) · OMR के ~55% अंक व्याकरण से",
    "subtitle_en": "BSEB Class 9 (Code 106) · ~55% of OMR from Grammar"
  },
  "branches": [
    {
      "id": "nhl9-9-b1",
      "label_hi": "1. वर्ण एवं विकारी शब्द",
      "label_en": "1. Phonetics & Parts of Speech",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-9-b1a",
          "label_hi": "स्वर: 11 | व्यंजन: 33 | उच्चारण स्थान: कंठ, तालु, मूर्धा, दंत, ओष्ठ",
          "label_en": "Vowels: 11 | Consonants: 33 | 5 Articulation Places"
        },
        {
          "id": "nhl9-9-b1b",
          "label_hi": "संज्ञा (5 भेद), सर्वनाम (6 भेद), विशेषण (4 भेद), क्रिया (2 भेद)",
          "label_en": "Noun (5), Pronoun (6), Adjective (4), Verb (2 types)"
        }
      ]
    },
    {
      "id": "nhl9-9-b2",
      "label_hi": "2. संधि एवं समास",
      "label_en": "2. Sandhi & Samas (Compounds)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-9-b2a",
          "label_hi": "संधि (3 भेद): स्वर (दीर्घ, गुण, वृद्धि, यण, अयादि), व्यंजन, विसर्ग",
          "label_en": "Sandhi (3): Swara (5 subtypes), Vyanjana, Visarga"
        },
        {
          "id": "nhl9-9-b2b",
          "label_hi": "समास (6 भेद): अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि",
          "label_en": "Samas (6): Avyayibhav, Tatpurush, Karmadharaya, Dvigu, Dvandva, Bahuvrihi"
        }
      ]
    },
    {
      "id": "nhl9-9-b3",
      "label_hi": "3. कारक, उपसर्ग-प्रत्यय व लिंग-वचन",
      "label_en": "3. Karaka, Affixes & Gender/Number",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-9-b3a",
          "label_hi": "कारक (8 भेद): कर्ता (ने) से संबोधन (हे/अरे) तक | करण बनाम अपादान",
          "label_en": "8 Cases: Karta to Sambodhan | Karan (means) vs Apadan (separation)"
        },
        {
          "id": "nhl9-9-b3b",
          "label_hi": "उपसर्ग (आगे जुड़े) | प्रत्यय (पीछे जुड़े) | लिंग (2) व वचन (2)",
          "label_en": "Prefix (before) | Suffix (after) | 2 Genders & 2 Numbers"
        }
      ]
    },
    {
      "id": "nhl9-9-b4",
      "label_hi": "4. शब्द-भंडार व वाक्य शुद्धि",
      "label_en": "4. Vocabulary & Sentence Correction",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-9-b4a",
          "label_hi": "मुहावरे-लोकोक्तियाँ, विलोम, पर्यायवाची व अनेक शब्दों के एक शब्द",
          "label_en": "Idioms, Antonyms, Synonyms & One-word substitutions"
        },
        {
          "id": "nhl9-9-b4b",
          "label_hi": "अहिन्दी छात्रों हेतु शुद्ध लिंग-क्रिया व वर्तनी सुधार ट्रिक्स",
          "label_en": "Gender-verb agreement & spelling correction tricks"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-9-sec1",
    "order": 1,
    "heading_hi": "1. वर्ण-विचार, उच्चारण स्थान एवं विकारी शब्द (संज्ञा, सर्वनाम, विशेषण, क्रिया)",
    "heading_en": "1. Phonetics, Places of Articulation & Parts of Speech",
    "analogy_hi": "जैसे मकान बनाने के लिए पहले ईंट (वर्ण), फिर दीवार (शब्द) और फिर कमरा (वाक्य) बनता है, ठीक वैसे ही हिंदी व्याकरण की नींव **वर्ण-विचार** और **संज्ञा-सर्वनाम-विशेषण-क्रिया** से बनती है। अहिन्दी (उर्दू/मैथिली/बांग्ला मातृभाषी) छात्रों के लिए यह अनुभाग 25+ अंक सीधे पक्का करता है।",
    "analogy_en": "Just as bricks build walls and rooms, Hindi letters (Varna) build words and sentences. Mastering phonetics and parts of speech secures 25+ OMR marks effortlessly.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "स्पर्श व्यंजनों के 5 उच्चारण स्थान एवं प्रमुख विकारी शब्द-भेद",
      "title_en": "5 Places of Articulation & Core Parts of Speech",
      "caption_hi": "क-च-ट-त-प = क-ता-मू-दं-ओ (एक सेकंड की अचूक OMR ट्रिक!)",
      "caption_en": "Instant 1-second trick: Ka-Cha-Ta-Ta-Pa = Throat-Palate-Roof-Teeth-Lips",
      "headers_hi": [
        "वर्ग / व्याकरण इकाई",
        "उच्चारण स्थान / कुल भेद",
        "उदाहरण एवं पहचान"
      ],
      "headers_en": [
        "Group / Grammar Unit",
        "Articulation / Subtypes",
        "Examples & Identification"
      ],
      "rows": [
        {
          "cells_hi": [
            "क-वर्ग (क, ख, ग, घ, ङ) + अ, आ, ह",
            "कंठ (कंठ्य)",
            "गले के भीतर से उच्चारित ध्वनियाँ।"
          ],
          "cells_en": [
            "Ka-varga + a, aa, ha",
            "Kanthya (Velar/Throat)",
            "Pronounced from the throat."
          ]
        },
        {
          "cells_hi": [
            "च-वर्ग (च, छ, ज, झ, ञ) + इ, ई, य, श",
            "तालु (तालव्य)",
            "जीभ के तालु से स्पर्श से उच्चारित।"
          ],
          "cells_en": [
            "Cha-varga + i, ee, ya, sha",
            "Talavya (Palatal)",
            "Tongue touching the hard palate."
          ]
        },
        {
          "cells_hi": [
            "ट-वर्ग (ट, ठ, ड, ढ, ण) + ऋ, र, ष",
            "मूर्धा (मूर्धन्य)",
            "जीभ उलटकर ऊपर मूर्धा को छूती है।"
          ],
          "cells_en": [
            "Ta-varga + ri, ra, sha",
            "Murdhanya (Retroflex)",
            "Tongue curled back to roof of mouth."
          ]
        },
        {
          "cells_hi": [
            "त-वर्ग (त, थ, द, ध, न) + ल, स",
            "दंत (दंत्य)",
            "जीभ ऊपर के दाँतों से टकराती है।"
          ],
          "cells_en": [
            "Ta-varga (dental) + la, sa",
            "Dantya (Dental)",
            "Tongue touching upper teeth."
          ]
        },
        {
          "cells_hi": [
            "प-वर्ग (प, फ, ब, भ, म) + उ, ऊ",
            "ओष्ठ (ओष्ठ्य)",
            "दोनों होंठ आपस में मिलते हैं।"
          ],
          "cells_en": [
            "Pa-varga + u, oo",
            "Oshthya (Labial)",
            "Pronounced using both lips."
          ]
        },
        {
          "cells_hi": [
            "संज्ञा (5 भेद) व सर्वनाम (6 भेद)",
            "व्यक्ति, जाति, भाव, समूह, द्रव्य | पुरुष, निश्चय, अनिश्चय, संबंध, प्रश्न, निज",
            "पटना (व्यक्तिवाचक), नदी (जातिवाचक), मिठास (भाववाचक), सेना (समूह), दूध (द्रव्य)।"
          ],
          "cells_en": [
            "Noun (5) & Pronoun (6)",
            "Proper, Common, Abstract, Collective, Material | 6 Pronoun types",
            "Patna (Proper), River (Common), Sweetness (Abstract), Army (Collective)."
          ]
        }
      ]
    },
    "concept_md_hi": "### मुख्य व्याकरण नियम (सटीक बोर्ड नोट्स)\n1. **वर्ण-विचार:** हिंदी में कुल **11 स्वर** (अ से औ तक; ह्रस्व 4: अ, इ, उ, ऋ तथा दीर्घ 7) और **33 मूल व्यंजन** (25 स्पर्श + 4 अंतःस्थ य-र-ल-व + 4 ऊष्म श-ष-स-ह) होते हैं। **क्ष, त्र, ज्ञ, श्र** चार संयुक्त व्यंजन हैं।\n2. **संज्ञा के 5 भेद:** व्यक्तिवाचक (गंगा, पटना), जातिवाचक (नदी, छात्र), भाववाचक (बचपन, ईमानदारी), समूहवाचक (सभा, मेला), द्रव्यवाचक (सोना, पानी)।\n3. **सर्वनाम के 6 भेद:** पुरुषवाचक (मैं, तुम, वह), निश्चयवाचक (यह, वह), अनिश्चयवाचक (कोई, कुछ), संबंधवाचक (जो-सो), प्रश्नवाचक (कौन, क्या), निजवाचक (आप, स्वयं)।\n4. **विशेषण के 4 भेद:** गुणवाचक (मीठा आम), संख्यावाचक (चार पुस्तकें), परिमाणवाचक (दो लीटर दूध), सार्वनामिक (यह घर)।\n5. **क्रिया के 2 मुख्य भेद (कर्म के आधार पर):**\n   - **सकर्मक क्रिया** (जिसमें कर्म हो — *\"मोहन पुस्तक पढ़ता है\"*)।\n   - **अकर्मक क्रिया** (जिसमें कर्म न हो — *\"बालक हँसता है\"*, *\"पक्षी उड़ते हैं\"*)।",
    "concept_md_en": "### Core Grammar Rules\n1. **Phonetics:** 11 vowels (*Swara*), 33 core consonants (*Vyanjana*), and 4 conjuncts (*Ksha, Tra, Gya, Shra*). Memorize **Ka-Cha-Ta-Ta-Pa -> Kanthya-Talavya-Murdhanya-Dantya-Oshthya**.\n2. **Nouns (5):** Proper, Common, Abstract (*Bhavavachak*), Collective (*Samoohavachak*), Material (*Dravyavachak*).\n3. **Pronouns (6):** Personal, Demonstrative, Indefinite, Relative, Interrogative, Reflexive.\n4. **Adjectives (4):** Quality, Number, Quantity, Pronominal.\n5. **Verbs (2):** Transitive (*Sakarmak* — takes object) vs. Intransitive (*Akarmak* — no object).",
    "exam_tip_hi": "सकर्मक और अकर्मक पहचानने की 2-सेकंड ट्रिक: क्रिया के पहले **\"क्या\"** या **\"किसे\"** लगाकर प्रश्न पूछें — यदि सार्थक उत्तर मिले तो **सकर्मक**, न मिले तो **अकर्मक**!",
    "exam_tip_en": "2-second verb test: Ask **\"what?\" (kya)** before the verb — if an object answers it, the verb is **Sakarmak (transitive)**; otherwise **Akarmak (intransitive)**!",
    "glossary_terms": [
      {
        "term_hi": "भाववाचक संज्ञा",
        "term_en": "Abstract Noun",
        "pronunciation_hi": "भाव-वा-चक सं-ज्ञा",
        "definition_hi": "गुण, दोष, अवस्था या भाव को बताने वाली संज्ञा (जैसे बचपन, बुढ़ापा, मिठास, मित्रता)।",
        "definition_en": "Noun expressing a quality, state, or feeling (e.g., childhood, honesty, sweetness)."
      },
      {
        "term_hi": "सकर्मक क्रिया",
        "term_en": "Transitive Verb",
        "pronunciation_hi": "स-कर्-मक क्रि-या",
        "definition_hi": "वह क्रिया जिसका फल कर्म पर पड़े (जैसे \"राम आम खाता है\" में \"आम\" कर्म है)।",
        "definition_en": "A verb whose action transfers onto a direct object."
      }
    ],
    "quick_check": {
      "q_hi": "\"प\" और \"फ\" व्यंजनों का उच्चारण स्थान क्या है, तथा \"बचपन\" किस प्रकार की संज्ञा है?",
      "q_en": "What is the place of articulation for \"प/फ\", and what type of noun is \"बचपन\"?",
      "answer_hi": "प-फ का उच्चारण स्थान **ओष्ठ (ओष्ठ्य)** है, तथा \"बचपन\" **भाववाचक संज्ञा** है।",
      "answer_en": "प/फ are **Oshthya (labial)**, and \"बचपन\" is an **Abstract Noun (Bhavavachak Sangya)**."
    }
  },
  {
    "id": "nhl9-9-sec2",
    "order": 2,
    "heading_hi": "2. संधि एवं समास के 6 भेद — उदाहरण व अचूक पहचान ट्रिक्स",
    "heading_en": "2. Sandhi & All 6 Types of Samas — Examples & Instant Identification Tricks",
    "analogy_hi": "संधि और समास में अंतर ऐसे समझें: **संधि में दो पास वाले वर्ण (ध्वनियाँ) जुड़ते हैं** (जैसे विद्या + आलय = विद्यालय), जबकि **समास में दो या अधिक शब्द जुड़कर छोटा रूप बनाते हैं** (जैसे राजा का पुत्र = राजपुत्र)।",
    "analogy_en": "Remember the crisp distinction: **Sandhi joins two adjacent sounds/letters** (*Vidya + Alaya*), whereas **Samas joins two or more words** into a compact compound (*Raja ka Putra -> Rajputra*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिंदी समास के 6 भेद — अचूक पहचान ट्रिक एवं परीक्षा उदाहरण",
      "title_en": "All 6 Types of Hindi Samas — Identification Tricks & Exam Examples",
      "caption_hi": "बिहार बोर्ड OMR में हर वर्ष समास से 4–6 प्रश्न अवश्य पूछे जाते हैं",
      "caption_en": "4–6 OMR questions come directly from Samas every year in BSEB exams",
      "headers_hi": [
        "समास का नाम",
        "प्रधान पद व अचूक पहचान ट्रिक",
        "प्रमुख परीक्षा उदाहरण"
      ],
      "headers_en": [
        "Samas Type",
        "Dominant Term & Quick Trick",
        "High-Yield Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. अव्ययीभाव समास",
            "प्रथम पद अव्यय/उपसर्ग (यथा, प्रति, आ, भर, बे)",
            "यथाशक्ति, प्रतिदिन, आजन्म, भरपेट।"
          ],
          "cells_en": [
            "1. Avyayibhav",
            "First term is an indeclinable/prefix (yatha, prati, aa)",
            "Yathashakti, Pratidin, Aajanma."
          ]
        },
        {
          "cells_hi": [
            "2. तत्पुरुष समास",
            "उत्तर पद प्रधान; विग्रह में कारक चिह्न (का, को, से, में) लुप्त",
            "राजपुत्र, विद्यालय, देशभक्ति, गंगाजल।"
          ],
          "cells_en": [
            "2. Tatpurush",
            "Second term dominant; case marker hidden between words",
            "Rajputra, Vidyalaya, Deshbhakti."
          ]
        },
        {
          "cells_hi": [
            "3. कर्मधारय समास",
            "विशेषण-विशेष्य या उपमान-उपमेय (\"है जो\" / \"के समान\")",
            "नीलकमल, महादेव, चंद्रमुख, पीतांबर (पीला वस्त्र)।"
          ],
          "cells_en": [
            "3. Karmadharaya",
            "Adjective-noun or simile (\"which is\" / \"like\")",
            "Neelkamal, Mahadev, Chandramukh."
          ]
        },
        {
          "cells_hi": [
            "4. द्विगु समास",
            "प्रथम पद संख्यावाची (गिनती) और समूह का बोध",
            "त्रिलोक, चौराहा, पंचवटी, नवग्रह, सप्ताह।"
          ],
          "cells_en": [
            "4. Dvigu",
            "First term is a number denoting a group",
            "Trilok, Chauraha, Panchavati, Navagraha."
          ]
        },
        {
          "cells_hi": [
            "5. द्वंद्व समास",
            "दोनों पद प्रधान; बीच में योजक (-) या \"और/या\" छुपा हो",
            "माता-पिता, दिन-रात, भाई-बहन, सुख-दुख।"
          ],
          "cells_en": [
            "5. Dvandva",
            "Both terms equal; hyphenated (\"and/or\" implied)",
            "Mata-Pita, Din-Raat, Sukh-Dukh."
          ]
        },
        {
          "cells_hi": [
            "6. बहुव्रीहि समास",
            "दोनों पद मिलकर कोई तीसरा विशेष अर्थ (अधिकतर देवनाम) दें",
            "दशानन (रावण), लंबोदर (गणेश), नीलकंठ (शिव), वीणापाणि (सरस्वती)।"
          ],
          "cells_en": [
            "6. Bahuvrihi",
            "Combined words point to a third distinct entity",
            "Dashanan (Ravana), Lambodar (Ganesh), Neelkanth (Shiva)."
          ]
        }
      ]
    },
    "concept_md_hi": "### संधि के 3 मुख्य भेद एवं स्वर संधि के 5 सूत्र\n1. **स्वर संधि (स्वर + स्वर):**\n   - **दीर्घ संधि (आ, ई, ऊ):** विद्या + आलय = विद्यालय, रवि + इंद्र = रवींद्र, भानु + उदय = भानूदय।\n   - **गुण संधि (ए, ओ, अर्):** देव + इंद्र = देवेंद्र, सूर्य + उदय = सूर्योदय, महा + ऋषि = महर्षि।\n   - **वृद्धि संधि (ऐ, औ):** एक + एक = एकैक, सदा + एव = सदैव, वन + औषधि = वनौषधि।\n   - **यण संधि (य्, व्, र्):** यदि + अपि = यद्यपि, अति + अधिक = अत्यधिक, सु + आगत = स्वागत।\n   - **अयादि संधि (अय्, आय्, अव्, आव्):** ने + अन = नयन, पो + अन = पवन, पौ + अक = पावक।\n2. **व्यंजन संधि:** जगत् + नाथ = जगन्नाथ, सत् + जन = सज्जन, उत् + चारण = उच्चारण, दिक् + गज = दिग्गज।\n3. **विसर्ग संधि:** मनः + रथ = मनोरथ, निः + बल = निर्बल, नमः + ते = नमस्ते, तपः + वन = तपोवन।",
    "concept_md_en": "### 3 Types of Sandhi & 5 Swara Sandhi Patterns\n1. **Swara Sandhi:** Dirgha (*Vidya+Alaya*), Guna (*Surya+Udaya = Suryodaya*), Vriddhi (*Sada+Eva = Sadaiva*), Yana (*Su+Agat = Swagat*), Ayadi (*Po+An = Pavan*).\n2. **Vyanjana Sandhi:** *Sat+Jan = Sajjan*, *Ut+Charan = Uchcharan*, *Jagat+Nath = Jagannath*.\n3. **Visarga Sandhi:** *Namah+Te = Namaste*, *Manah+Rath = Manorath*, *Nih+Bal = Nirbal*.",
    "exam_tip_hi": "ट्रिक याद रखें: **सदैव / एकैक** (ऊपर दो मात्राएँ ऐ/औ) = **वृद्धि संधि**; **स्वागत / अत्यधिक** (आधे व्यंजन के बाद य/व) = **यण संधि**; **चौराहा / त्रिभुज** (गिनती से शुरू) = **द्विगु समास**!",
    "exam_tip_en": "Instant recognition cues: double vowel sign (*Sadaiva*) = **Vriddhi**; half-consonant + y/v (*Swagat*) = **Yana**; starting with a number (*Chauraha*) = **Dvigu Samas**!",
    "glossary_terms": [
      {
        "term_hi": "संधि-विच्छेद",
        "term_en": "Phonetic Splitting (Sandhi Split)",
        "pronunciation_hi": "सं-धि वि-च्छेद",
        "definition_hi": "संधि से बने शब्द को उसके मूल दो वर्ण-खंडों में अलग करना (जैसे स्वागत = सु + आगत)।",
        "definition_en": "Breaking a sandhi-joined word back into its two original constituent parts."
      },
      {
        "term_hi": "समास-विग्रह",
        "term_en": "Compound Expansion",
        "pronunciation_hi": "स-मास वि-ग्र-ह",
        "definition_hi": "समस्तपद के शब्दों के बीच का संबंध स्पष्ट करके अलग लिखना (जैसे राजपुत्र = राजा का पुत्र)।",
        "definition_en": "Expanding a compound word to show the relationship between its parts."
      }
    ],
    "quick_check": {
      "q_hi": "\"स्वागत\" का शुद्ध संधि-विच्छेद क्या है, तथा \"माता-पिता\" और \"लंबोदर\" में कौन-सा समास है?",
      "q_en": "Split \"स्वागत\" and identify the Samas in \"माता-पिता\" and \"लंबोदर\".",
      "answer_hi": "स्वागत = **सु + आगत** (यण संधि) | माता-पिता = **द्वंद्व समास** | लंबोदर = **बहुव्रीहि समास** (गणेश)।",
      "answer_en": "Swagat = **Su + Agat** (Yana) | Mata-Pita = **Dvandva** | Lambodar = **Bahuvrihi**."
    }
  },
  {
    "id": "nhl9-9-sec3",
    "order": 3,
    "heading_hi": "3. कारक के 8 भेद, उपसर्ग-प्रत्यय एवं लिंग-वचन निर्णय",
    "heading_en": "3. All 8 Cases (Karaka), Prefixes/Suffixes & Gender/Number Mastery",
    "analogy_hi": "एक माला में मोतियों को जोड़ने का काम धागा करता है; वैसे ही हिंदी वाक्य में शब्दों को आपस में जोड़ने का काम **कारक के विभक्ति-चिह्न (ने, को, से, के लिए, का, में, पर)** करते हैं।",
    "analogy_en": "Just as a thread strings beads into a necklace, Hindi case markers (*ne, ko, se, ke liye, ka, mein, par*) weave words into meaningful sentences.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उपसर्ग (आगे) + मूल शब्द + प्रत्यय (पीछे) एवं करण बनाम अपादान अंतर",
      "title_en": "Prefix (Front) + Root Word + Suffix (End) & Karan vs. Apadan Distinction",
      "caption_hi": "अहिन्दी परीक्षा के दो सबसे अधिक भ्रमित करने वाले व्याकरण बिंदुओं की सरल दृश्य कुंजी",
      "caption_en": "Visual key solving two top exam traps in Class 9 Non-Hindi grammar",
      "viewBox": "0 0 640 245",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 217,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 30,
          "width": 150,
          "height": 58,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 109,
          "y": 55,
          "text_hi": "उपसर्ग (आगे)",
          "text_en": "Prefix (Front)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 109,
          "y": 75,
          "text_hi": "अभि / उप / प्र / सु",
          "text_en": "abhi / upa / pra / su",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 188,
          "y1": 59,
          "x2": 230,
          "y2": 59,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 234,
          "y": 30,
          "width": 172,
          "height": 58,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 55,
          "text_hi": "मूल शब्द (जड़)",
          "text_en": "Root Word",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 75,
          "text_hi": "मान / हार / पढ़ / लिख",
          "text_en": "maan / haar / padh",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 59,
          "x2": 452,
          "y2": 59,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 456,
          "y": 30,
          "width": 150,
          "height": 58,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 531,
          "y": 55,
          "text_hi": "प्रत्यय (पीछे)",
          "text_en": "Suffix (End)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 531,
          "y": 75,
          "text_hi": "ई / ता / आई / आवट",
          "text_en": "ee / ta / aai / aavat",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 114,
          "width": 274,
          "height": 96,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 171,
          "y": 140,
          "text_hi": "करण कारक (\"से\" = साधन / जुड़ाव)",
          "text_en": "Karan Karaka (\"se\" = Instrument)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 171,
          "y": 166,
          "text_hi": "उदाहरण: वह कलम से लिखता है।",
          "text_en": "Ex: He writes with a pen.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 171,
          "y": 190,
          "text_hi": "(कलम लिखने का साधन है)",
          "text_en": "(Pen is the tool used)",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 332,
          "y": 114,
          "width": 274,
          "height": 96,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 469,
          "y": 140,
          "text_hi": "अपादान कारक (\"से\" = अलगाव / दूरी)",
          "text_en": "Apadan Karaka (\"se\" = Separation)",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 469,
          "y": 166,
          "text_hi": "उदाहरण: पेड़ से पत्ता गिरा।",
          "text_en": "Ex: A leaf fell from the tree.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 469,
          "y": 190,
          "text_hi": "(पत्ता पेड़ से अलग हुआ)",
          "text_en": "(Leaf separated from tree)",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कारक के 8 भेद और विभक्ति चिह्न (कंठस्थ तालिका)\n1. **कर्ता कारक (ने)** — राम ने रावण को मारा।\n2. **कर्म कारक (को)** — शिक्षक छात्रों को पढ़ाते हैं।\n3. **करण कारक (से, के द्वारा — साधन)** — बच्चा चाकू से फल काटता है।\n4. **संप्रदान कारक (को, के लिए — दान/उद्देश्य)** — राजा ने गरीब को कंबल दिया।\n5. **अपादान कारक (से — अलगाव/भय/तुलना)** — गंगा हिमालय से निकलती है; पेड़ से पत्ता गिरा।\n6. **संबंध कारक (का, के, की, रा, रे, री)** — यह मोहन की पुस्तक है।\n7. **अधिकरण कारक (में, पर — स्थान/आधार)** — मेज़ पर किताब रखी है; पक्षी पेड़ पर हैं।\n8. **संबोधन कारक (हे!, अरे!)** — हे ईश्वर! हमारी रक्षा करो।\n\n### उपसर्ग, प्रत्यय एवं लिंग-वचन\n- **उपसर्ग (शब्द से पहले):** **अभि**मान, **प्र**गति, **अप**मान, **उप**कार, **निर्**दोष, **सु**पुत्र।\n- **प्रत्यय (शब्द के बाद):** लिख + **आवट** = लिखावट, पढ़ + **आई** = पढ़ाई, मिठा + **आस** = मिठास, मानव + **ता** = मानवता, समाज + **इक** = सामाजिक।\n- **लिंग निर्णय (अहिन्दी छात्रों के लिए विशेष ध्यान):** **पुल्लिंग:** दही, घी, पानी, मोती, हाथी, सूर्य, दिन | **स्त्रीलिंग:** नदी, पुस्तक, हवा, रात, चाय, पृथ्वी, सफलता।",
    "concept_md_en": "### 8 Cases (Karaka), Affixes & Gender\n- Memorize the classic chant: *Karta ne, Karma ko, Karan se (tool), Sampradan ke liye, Apadan se (separation), Sambandh ka-ke-ki, Adhikaran mein-par, Sambodhan he-are.*\n- **Prefixes (Upsarga):** precede the root (*Pra-gati, Upa-kar, Nir-dosh*). **Suffixes (Pratyaya):** follow the root (*Likh-aavat, Padh-aai, Samaj-ik*).\n- **Common Gender Traps:** *Dahi, Ghee, Pani, Moti* are **Masculine**; *Hawa, Chai, Pustak, Nadi* are **Feminine**.",
    "exam_tip_hi": "**\"पेड़ से पत्ता गिरा\"** या **\"गंगा हिमालय से निकलती है\"** — इनमें **\"से\"** अलगाव दर्शाता है, इसलिए हमेशा **अपादान कारक** होगा। साथ ही **\"दही खट्टा है\"** (पुल्लिंग) न कि \"दही खट्टी है\"!",
    "exam_tip_en": "*\"Ped se patta gira\"* is always **Apadan Karaka** (separation). Also note: **\"दही\" (curd)** is strictly **Masculine** in Hindi (\"दही खट्टा है\")!",
    "glossary_terms": [
      {
        "term_hi": "उपसर्ग",
        "term_en": "Prefix",
        "pronunciation_hi": "उ-प-सर्-ग",
        "definition_hi": "वह शब्दांश जो किसी मूल शब्द के आगे जुड़कर नया अर्थ बनाता है (जैसे \"प्र\" + हार = प्रहार)।",
        "definition_en": "A morpheme attached before a root word to alter its meaning."
      },
      {
        "term_hi": "प्रत्यय",
        "term_en": "Suffix",
        "pronunciation_hi": "प्रत्-यय",
        "definition_hi": "वह शब्दांश जो किसी मूल शब्द के अंत में जुड़कर नया शब्द बनाता है (जैसे पढ़ + आई = पढ़ाई)।",
        "definition_en": "A morpheme attached after a root word to form a derived word."
      }
    ],
    "quick_check": {
      "q_hi": "\"हिमालय से गंगा निकलती है\" में कौन-सा कारक है, और \"लिखावट\" शब्द में कौन-सा प्रत्यय है?",
      "q_en": "Identify the Karaka in \"हिमालय से गंगा निकलती है\" and the suffix in \"लिखावट\".",
      "answer_hi": "वाक्य में **अपादान कारक** (अलगाव) है, तथा \"लिखावट\" (लिख + आवट) में **आवट** प्रत्यय है।",
      "answer_en": "**Apadan Karaka** (separation) and suffix **आवट (aavat)**."
    }
  },
  {
    "id": "nhl9-9-sec4",
    "order": 4,
    "heading_hi": "4. मुहावरे, विलोम-पर्यायवाची, एक शब्द एवं अशुद्ध-शुद्ध वाक्य सुधार",
    "heading_en": "4. Idioms, Antonyms, Synonyms & Common Sentence-Correction Rules",
    "analogy_hi": "अहिन्दी भाषी छात्र अक्सर *\"मेरे को जाना है\"* या *\"दही खट्टी है\"* जैसी छोटी बोलचाल की अशुद्धियाँ लिख देते हैं। नीचे दिए गए शुद्ध वाक्य-नियम और मुहावरे सीखते ही आपकी हिंदी एकदम निखर जाएगी!",
    "analogy_en": "Non-Hindi learners often carry over colloquial habits like \"mere ko\" or feminine \"dahi\". Mastering these crisp correction rules polishes your Hindi to topper quality!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अशुद्ध बनाम शुद्ध हिंदी वाक्य — अहिन्दी छात्रों के लिए मास्टर सुधार तालिका",
      "title_en": "Incorrect vs. Correct Hindi Sentences — Master Correction Table",
      "caption_hi": "बोर्ड परीक्षा में बार-बार पूछे जाने वाले वाक्य-शुद्धि उदाहरण",
      "caption_en": "Most frequently tested sentence-correction examples in BSEB exams",
      "headers_hi": [
        "अशुद्ध वाक्य (बचें)",
        "शुद्ध वाक्य (सही लिखें)",
        "सुधार का व्याकरण नियम"
      ],
      "headers_en": [
        "Incorrect Sentence",
        "Correct Sentence",
        "Grammar Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "मेरे को बाज़ार जाना है।",
            "मुझे बाज़ार जाना है।",
            "सर्वनाम का शुद्ध कर्म/संप्रदान रूप \"मुझे\" होता है।"
          ],
          "cells_en": [
            "Mere ko bazaar jana hai.",
            "Mujhe bazaar jana hai.",
            "Standard Hindi pronoun is \"Mujhe\"."
          ]
        },
        {
          "cells_hi": [
            "दही बहुत खट्टी है।",
            "दही बहुत खट्टा है।",
            "\"दही\" हिंदी में सदैव पुल्लिंग शब्द है।"
          ],
          "cells_en": [
            "Dahi bahut khatti hai.",
            "Dahi bahut khatta hai.",
            "\"Dahi\" is always masculine in Hindi."
          ]
        },
        {
          "cells_hi": [
            "पेड़ में पक्षी बैठा है।",
            "पेड़ पर पक्षी बैठा है।",
            "ऊपरी आधार हेतु अधिकरण विभक्ति \"पर\" लगती है।"
          ],
          "cells_en": [
            "Ped mein pakshi baitha hai.",
            "Ped par pakshi baitha hai.",
            "Use \"par\" (on) rather than \"mein\" (inside)."
          ]
        },
        {
          "cells_hi": [
            "उसका प्राण निकल गया।",
            "उसके प्राण निकल गए।",
            "\"प्राण\", \"आँसू\" और \"दर्शन\" सदैव बहुवचन होते हैं।"
          ],
          "cells_en": [
            "Uska praan nikal gaya.",
            "Uske praan nikal gaye.",
            "Praan, Aansu, Darshan are always plural."
          ]
        },
        {
          "cells_hi": [
            "वह एक विदुषी पुरुष है।",
            "वह एक विद्वान पुरुष है।",
            "पुरुष हेतु \"विद्वान\" और स्त्री हेतु \"विदुषी\" प्रयुक्त होता है।"
          ],
          "cells_en": [
            "Vah ek vidushi purush hai.",
            "Vah ek vidwan purush hai.",
            "Vidwan for male, Vidushi for female."
          ]
        }
      ]
    },
    "concept_md_hi": "### 10 अति-महत्वपूर्ण मुहावरे (अर्थ सहित)\n1. **नौ दो ग्यारह होना** = भाग जाना।\n2. **आँखों का तारा** = अत्यंत प्रिय।\n3. **ईद का चाँद होना** = बहुत दिनों बाद दिखाई देना।\n4. **लोहे के चने चबाना** = अत्यंत कठिन कार्य करना।\n5. **अंगूठा दिखाना** = साफ़ मना कर देना।\n6. **कमर कसना** = दृढ़ निश्चय कर तैयार होना।\n7. **हाथ मलना** = पछताना।\n8. **नाकों चने चबवाना** = बहुत तंग या परास्त करना।\n9. **कान भरना** = चुगली करना।\n10. **घी के दीये जलाना** = अत्यधिक प्रसन्नता मनाना।\n\n### अति-महत्वपूर्ण विलोम व एक शब्द\n- **विलोम:** अनुराग × विराग, अनुकूल × प्रतिकूल, उत्थान × पतन, कृतज्ञ × कृतघ्न, आस्तिक × नास्तिक, सजीव × निर्जीव।\n- **अनेक शब्दों के लिए एक शब्द:** जो सब कुछ जानता हो = **सर्वज्ञ**; जो ईश्वर में विश्वास रखे = **आस्तिक**; जो किए उपकार को माने = **कृतज्ञ**; जिसके समान दूसरा न हो = **अद्वितीय**।",
    "concept_md_en": "### Top Idioms, Antonyms & One-Word Substitutions\n- **Idioms:** *Nau do gyarah hona* (flee), *Aankhon ka tara* (very dear), *Eid ka chaand* (rarely seen), *Kamar kasna* (prepare firmly), *Kaan bharna* (backbite).\n- **Antonyms:** *Anukool x Pratikool*, *Utthan x Patan*, *Kritagya x Kritaghna*, *Aastik x Nastik*.\n- **One Word:** *Sarvagya* (all-knowing), *Aastik* (believer), *Advitiya* (matchless).",
    "exam_tip_hi": "सदैव बहुवचन रहने वाले चार हिंदी शब्द — **प्राण, आँसू, दर्शन, हस्ताक्षर** — याद कर लें! (\"उसके आँसू बह निकले\", \"मैंने हस्ताक्षर कर दिए\")।",
    "exam_tip_en": "Memorize the four always-plural Hindi nouns: **Praan, Aansu, Darshan, Hastakshar**!",
    "glossary_terms": [
      {
        "term_hi": "मुहावरा",
        "term_en": "Idiom",
        "pronunciation_hi": "मु-हा-व-रा",
        "definition_hi": "ऐसा वाक्यांश जो सामान्य अर्थ के बजाय विशेष और प्रभावशाली अर्थ प्रकट करे।",
        "definition_en": "A fixed phrase expressing a figurative meaning beyond its literal words."
      },
      {
        "term_hi": "कृतज्ञ",
        "term_en": "Grateful",
        "pronunciation_hi": "कृ-त-ज्ञ",
        "definition_hi": "किए हुए उपकार को मानने वाला (इसका विलोम: कृतघ्न = उपकार न मानने वाला)।",
        "definition_en": "One who remembers and honours kindness (antonym: *Kritaghna*)."
      }
    ],
    "quick_check": {
      "q_hi": "\"ईद का चाँद होना\" मुहावरे का क्या अर्थ है, और \"उत्थान\" का विलोम शब्द क्या होगा?",
      "q_en": "What does \"Eid ka chaand hona\" mean, and what is the antonym of \"Utthan\"?",
      "answer_hi": "\"ईद का चाँद होना\" = **बहुत दिनों बाद दिखाई देना**, तथा \"उत्थान\" का विलोम = **पतन** है।",
      "answer_en": "\"Eid ka chaand hona\" = **seen after a very long time**; antonym of *Utthan* = **Patan**."
    }
  },
  {
    "id": "nhl9-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. कक्षा 9 अहिन्दी व्याकरण संपूर्ण अभ्यास प्रश्नोत्तर एवं हल किए गए उदाहरण",
    "heading_en": "5. Complete Class 9 Non-Hindi Grammar Practice Exercises & Worked Solutions",
    "analogy_hi": "व्याकरण गणित जैसा विषय है — जितने अधिक उदाहरण आप हल करेंगे, परीक्षा में उतने ही तेज़ और 100% सटीक उत्तर दे पाएँगे। नीचे सभी 10 व्याकरण इकाइयों का संयुक्त अभ्यास सेट दिया गया है।",
    "analogy_en": "Grammar works just like mathematics — active drills guarantee 100% accuracy. Below is a unified worked practice set across all 10 grammar topics.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कक्षा 9 अहिन्दी व्याकरण — 8 प्रमुख इकाइयों के हल किए गए अभ्यास प्रश्न",
      "title_en": "Class 9 Non-Hindi Grammar — Worked Practice Set Across 8 Units",
      "caption_hi": "सीधे OMR और लघु उत्तरीय व्याकरण अभ्यास हेतु मानक उत्तर",
      "caption_en": "Standard worked answers for OMR and written grammar drills",
      "headers_hi": [
        "व्याकरण इकाई",
        "अभ्यास प्रश्न",
        "सटीक हल एवं कारण"
      ],
      "headers_en": [
        "Grammar Unit",
        "Practice Question",
        "Worked Solution & Reason"
      ],
      "rows": [
        {
          "cells_hi": [
            "वर्ण व उच्चारण",
            "\"च\" और \"त\" का उच्चारण स्थान बताएँ।",
            "\"च\" = तालु (तालव्य) तथा \"त\" = दंत (दंत्य)।"
          ],
          "cells_en": [
            "Phonetics",
            "Place of articulation of च and त.",
            "च = Talavya (palatal); त = Dantya (dental)."
          ]
        },
        {
          "cells_hi": [
            "संज्ञा-सर्वनाम",
            "\"मिठास\" कौन-सी संज्ञा है और \"कोई\" कौन-सा सर्वनाम?",
            "\"मिठास\" = भाववाचक संज्ञा; \"कोई\" = अनिश्चयवाचक सर्वनाम।"
          ],
          "cells_en": [
            "Noun/Pronoun",
            "Classify मिठास and कोई.",
            "मिठास = Abstract Noun; कोई = Indefinite Pronoun."
          ]
        },
        {
          "cells_hi": [
            "संधि-विच्छेद",
            "विद्यालय, सदैव और नमस्ते का संधि-विच्छेद करें।",
            "विद्या + आलय (दीर्घ), सदा + एव (वृद्धि), नमः + ते (विसर्ग)।"
          ],
          "cells_en": [
            "Sandhi Split",
            "Split विद्यालय, सदैव, नमस्ते.",
            "Vidya+Alaya (Dirgha), Sada+Eva (Vriddhi), Namah+Te (Visarga)."
          ]
        },
        {
          "cells_hi": [
            "समास पहचान",
            "यथाशक्ति, त्रिभुज, दिन-रात व दशानन में समास बताएँ।",
            "यथाशक्ति = अव्ययीभाव, त्रिभुज = द्विगु, दिन-रात = द्वंद्व, दशानन = बहुव्रीहि।"
          ],
          "cells_en": [
            "Samas",
            "Identify Samas in Yathashakti, Tribhuj, Din-Raat, Dashanan.",
            "Avyayibhav, Dvigu, Dvandva, Bahuvrihi respectively."
          ]
        },
        {
          "cells_hi": [
            "कारक भेद",
            "\"वह बस से स्कूल गया\" व \"बिल्ली छत से कूदी\" में कारक बताएँ।",
            "पहला = करण कारक (साधन); दूसरा = अपादान कारक (अलगाव)।"
          ],
          "cells_en": [
            "Karaka",
            "Case in \"bus se gaya\" vs \"chhat se koodi\".",
            "First is Karan (means); the other is Apadan (separation)."
          ]
        },
        {
          "cells_hi": [
            "उपसर्ग व प्रत्यय",
            "\"प्रगति\" में उपसर्ग तथा \"पढ़ाई\" में प्रत्यय अलग करें।",
            "\"प्रगति\" = प्र (उपसर्ग) + गति; \"पढ़ाई\" = पढ़ + आई (प्रत्यय)।"
          ],
          "cells_en": [
            "Affixes",
            "Extract prefix in प्रगति and suffix in पढ़ाई.",
            "Prefix = प्र (pra); Suffix = आई (aai)."
          ]
        },
        {
          "cells_hi": [
            "मुहावरा व विलोम",
            "\"लोहे के चने चबाना\" का अर्थ व \"अनुकूल\" का विलोम लिखें।",
            "अर्थ = बहुत कठिन कार्य करना; अनुकूल का विलोम = प्रतिकूल।"
          ],
          "cells_en": [
            "Idiom/Antonym",
            "Meaning of लोहे के चने चबाना & antonym of अनुकूल.",
            "Very tough task; antonym of Anukool = Pratikool."
          ]
        },
        {
          "cells_hi": [
            "वाक्य शुद्धि",
            "\"मैंने हस्ताक्षर कर दिया\" को शुद्ध कीजिए।",
            "शुद्ध वाक्य: \"मैंने हस्ताक्षर कर दिए।\" (हस्ताक्षर बहुवचन है)।"
          ],
          "cells_en": [
            "Correction",
            "Correct \"Maine hastakshar kar diya.\"",
            "\"Maine hastakshar kar diye.\" (Hastakshar is plural)."
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण के दो गोल्डन व्याख्या मॉडल (लघु/दीर्घ उत्तरीय)\n1. **संधि और समास में तीन स्पष्ट अंतर:**\n   - **इकाई का अंतर:** संधि में दो **वर्णों (ध्वनियों)** का मेल होता है, जबकि समास में दो या अधिक **शब्दों (पदों)** का मेल होता है।\n   - **परिवर्तन:** संधि में वर्ण-परिवर्तन (विकार) अनिवार्य है (*सूर्य + उदय = सूर्योदय*), जबकि समास में बीच के विभक्ति-चिह्नों का लोप होता है (*राजा का पुत्र = राजपुत्र*)।\n   - **अलग करने की क्रिया:** संधि को तोड़ना **संधि-विच्छेद** कहलाता है, जबकि समास को खोलना **समास-विग्रह** कहलाता है।\n2. **करण कारक और अपादान कारक में अंतर:**\n   - दोनों का विभक्ति-चिह्न **\"से\"** होता है, किंतु **करण कारक** में \"से\" कार्य करने के **साधन/जुड़ाव** को बताता है (*\"कलम से लिखना\"*), जबकि **अपादान कारक** में \"से\" **अलगाव, भय या दूरी** को दर्शाता है (*\"पेड़ से फल गिरा\"* / *\"बच्चा साँप से डरता है\"*)।",
    "concept_md_en": "### Two Golden Conceptual Distinctions\n1. **Sandhi vs. Samas:** Sandhi joins **letters/sounds** with phonetic change (*Sandhi-Vichchhed*), while Samas joins **words** by dropping connecting case markers (*Samas-Vigraha*).\n2. **Karan vs. Apadan:** Both use **\"se\"**, yet Karan indicates **instrument/means** (*writing with a pen*) whereas Apadan signals **separation or fear** (*leaf falling from a tree*).",
    "exam_tip_hi": "**\"भय\" (डर) और \"तुलना\"** वाले वाक्यों में भी हमेशा **अपादान कारक** होता है — जैसे *\"बच्चा कुत्ते से डरता है\"* या *\"राम श्याम से बड़ा है\"*!",
    "exam_tip_en": "Expressions of **fear** (*saanp se darta hai*) and **comparison** (*Ram Shyam se bada hai*) also take **Apadan Karaka**!",
    "glossary_terms": [
      {
        "term_hi": "विभक्ति चिह्न",
        "term_en": "Case Marker / Postposition",
        "pronunciation_hi": "वि-भक्-ति चि-ह्न",
        "definition_hi": "कारक को प्रकट करने वाले परसर्ग चिह्न (ने, को, से, के लिए, का, में, पर)।",
        "definition_en": "Postpositional markers indicating grammatical case in Hindi."
      },
      {
        "term_hi": "अव्यय",
        "term_en": "Indeclinable Word",
        "pronunciation_hi": "अव्-यय",
        "definition_hi": "वे शब्द जिनके रूप में लिंग, वचन या काल के कारण कभी बदलाव नहीं होता (जैसे यथा, प्रति, आज)।",
        "definition_en": "Invariant words unaffected by gender, number, or tense."
      }
    ],
    "quick_check": {
      "q_hi": "संधि को अलग करने और समास को अलग करने की प्रक्रिया को क्रमशः क्या कहते हैं?",
      "q_en": "What are the processes of splitting Sandhi and expanding Samas called respectively?",
      "answer_hi": "संधि को अलग करना **संधि-विच्छेद** तथा समास को खोलना **समास-विग्रह** कहलाता है।",
      "answer_en": "Splitting Sandhi is **Sandhi-Vichchhed**; expanding Samas is **Samas-Vigraha**."
    }
  },
  {
    "id": "nhl9-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी व्याकरण परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Grammar Exam Question Bank & Model Answers",
    "analogy_hi": "बिहार बोर्ड अहिन्दी पेपर के OMR में आधे से अधिक प्रश्न सीधे व्याकरण के इन्हीं पैटर्न पर आते हैं। नीचे सर्वाधिक पुनरावृत्त प्रश्नों का मास्टर बैंक दिया गया है।",
    "analogy_en": "Over half of the Non-Hindi OMR paper comes directly from these exact grammar patterns. Master the bank below to score 95+!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — व्याकरण परीक्षा प्रश्न बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Grammar Exam Bank",
      "caption_hi": "हर वर्ष पूछे जाने वाले उच्च-आवृत्ति व्याकरण प्रश्न",
      "caption_en": "Annually recurring high-frequency grammar items",
      "headers_hi": [
        "व्याकरण विषय",
        "बोर्ड मॉडल प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Topic",
        "Board Model Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "उच्चारण स्थान",
            "\"क\" और \"म\" का उच्चारण स्थान क्या है?",
            "क = कंठ (कंठ्य) | म = ओष्ठ (ओष्ठ्य) व नासिका।"
          ],
          "cells_en": [
            "Articulation",
            "Articulation place of क and म?",
            "क = Kanthya; म = Oshthya (nasal)."
          ]
        },
        {
          "cells_hi": [
            "संज्ञा-विशेषण",
            "\"सेना\" कौन-सी संज्ञा है और \"मीठा\" कौन-सा विशेषण?",
            "सेना = समूहवाचक संज्ञा | मीठा = गुणवाचक विशेषण।"
          ],
          "cells_en": [
            "Noun/Adj",
            "Classify सेना and मीठा.",
            "सेना = Collective Noun; मीठा = Adjective of Quality."
          ]
        },
        {
          "cells_hi": [
            "संधि",
            "\"सूर्योदय\" तथा \"सज्जन\" का शुद्ध संधि-विच्छेद क्या है?",
            "सूर्य + उदय (गुण स्वर संधि) | सत् + जन (व्यंजन संधि)।"
          ],
          "cells_en": [
            "Sandhi",
            "Split सूर्योदय and सज्जन.",
            "Surya+Udaya (Guna); Sat+Jan (Vyanjana)."
          ]
        },
        {
          "cells_hi": [
            "समास",
            "\"चौराहा\", \"प्रतिदिन\" तथा \"नीलकंठ\" में कौन-सा समास है?",
            "चौराहा = द्विगु | प्रतिदिन = अव्ययीभाव | नीलकंठ = बहुव्रीहि।"
          ],
          "cells_en": [
            "Samas",
            "Samas in चौराहा, प्रतिदिन, नीलकंठ.",
            "Dvigu, Avyayibhav, Bahuvrihi."
          ]
        },
        {
          "cells_hi": [
            "कारक व लिंग",
            "\"मेज़ पर किताब है\" में कारक और \"दही\" का लिंग बताएँ।",
            "अधिकरण कारक (\"पर\") | दही = पुल्लिंग।"
          ],
          "cells_en": [
            "Karaka/Gender",
            "Case in \"मेज़ पर किताब है\" & gender of \"दही\".",
            "Adhikaran Karaka | Dahi = Masculine."
          ]
        },
        {
          "cells_hi": [
            "उपसर्ग-प्रत्यय",
            "\"अभिमान\" में उपसर्ग और \"मानवता\" में प्रत्यय क्या है?",
            "अभिमान = \"अभि\" उपसर्ग | मानवता = \"ता\" प्रत्यय।"
          ],
          "cells_en": [
            "Affixes",
            "Prefix in अभिमान & suffix in मानवता.",
            "Prefix = अभि | Suffix = ता."
          ]
        }
      ]
    },
    "concept_md_hi": "### व्याकरण से पूरे अंक पाने के 3 अचूक सूत्र\n1. **विग्रह करके ही समास चुनें:** यदि शब्द का अर्थ सीधे भगवान या किसी तीसरे व्यक्ति की ओर जाए (दशानन, लंबोदर, वीणापाणि) तो **बहुव्रीहि** चुनें; यदि केवल संख्या-समूह हो (चौराहा, सप्ताह) तो **द्विगु** चुनें।\n2. **संधि में मूल अर्थपूर्ण शब्द देखें:** \"स्वागत\" में \"स्व + आगत\" गलत है क्योंकि सही मूल उपसर्ग **\"सु\"** (अच्छा) + **\"आगत\"** (आया हुआ) है।\n3. **उपसर्ग-प्रत्यय में बचा हुआ मूल शब्द सार्थक होना चाहिए:** जैसे \"सामाजिक\" = **समाज + इक** (यहाँ \"समाज\" एक पूर्ण सार्थक मूल शब्द है)।",
    "concept_md_en": "### 3 Golden Rules for 100% Grammar Accuracy\n1. **Always expand Samas first:** Third-party reference = *Bahuvrihi*; pure number group = *Dvigu*.\n2. **Verify meaningful roots in Sandhi:** *Swagat = Su + Agat* (well + come), never *Swa + Agat*.\n3. **Check meaningful stems in Affixes:** *Samajik = Samaj + Ik*.",
    "exam_tip_hi": "**\"अत्यधिक\" (अति + अधिक)** और **\"पवन\" (पो + अन)** — इन दो संधि-विच्छेदों को रट लें; कक्षा 9 और 10 दोनों बोर्ड में बार-बार पूछे जाते हैं!",
    "exam_tip_en": "Lock in **अत्यधिक = अति + अधिक** (Yana) and **पवन = पो + अन** (Ayadi) — tested repeatedly in Classes 9 and 10!",
    "glossary_terms": [
      {
        "term_hi": "समस्तपद",
        "term_en": "Compound Word",
        "pronunciation_hi": "स-मस्-त-पद",
        "definition_hi": "समास की प्रक्रिया से बना संक्षिप्त नया शब्द (जैसे राजपुत्र, यथाशक्ति)।",
        "definition_en": "The compact combined word produced by Samas."
      },
      {
        "term_hi": "तत्सम",
        "term_en": "Direct Sanskrit Loanword",
        "pronunciation_hi": "तत्-सम",
        "definition_hi": "संस्कृत के वे शब्द जो बिना किसी बदलाव के हिंदी में प्रयुक्त होते हैं (जैसे अग्नि, सूर्य, दुग्ध)।",
        "definition_en": "Sanskrit words used unchanged in Hindi (e.g., Agni, Surya, Dugdha)."
      }
    ],
    "quick_check": {
      "q_hi": "\"समाज + इक\" के योग से कौन-सा शुद्ध शब्द बनता है, और \"पवन\" का संधि-विच्छेद क्या है?",
      "q_en": "What word forms from \"समाज + इक\", and what is the Sandhi split of \"पवन\"?",
      "answer_hi": "समाज + इक = **सामाजिक** तथा पवन = **पो + अन** (अयादि स्वर संधि)।",
      "answer_en": "Samaj + Ik = **सामाजिक (Samajik)**; Pavan = **पो + अन (Ayadi Sandhi)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "वर्ण व शब्द संख्या",
      "fact_hi": "स्वर: 11 | मूल व्यंजन: 33 | संज्ञा: 5 भेद | सर्वनाम: 6 भेद | विशेषण: 4 भेद | कारक: 8 | समास: 6।",
      "fact_en": "Vowels: 11 | Consonants: 33 | Nouns: 5 | Pronouns: 6 | Adj: 4 | Karaka: 8 | Samas: 6."
    },
    {
      "tag": "उच्चारण स्थान ट्रिक",
      "fact_hi": "क-वर्ग = कंठ्य | च-वर्ग = तालव्य | ट-वर्ग = मूर्धन्य | त-वर्ग = दंत्य | प-वर्ग = ओष्ठ्य।",
      "fact_en": "Ka = Throat | Cha = Palate | Ta = Retroflex | Ta = Dental | Pa = Labial."
    },
    {
      "tag": "प्रमुख संधि व समास",
      "fact_hi": "स्वागत = सु + आगत (यण) | सदैव = सदा + एव (वृद्धि) | चौराहा = द्विगु | दशानन = बहुव्रीहि।",
      "fact_en": "Swagat = Su+Agat (Yana) | Sadaiva = Sada+Eva (Vriddhi) | Chauraha = Dvigu | Dashanan = Bahuvrihi."
    },
    {
      "tag": "लिंग व वचन ट्रिक",
      "fact_hi": "पुल्लिंग: दही, घी, पानी, मोती | सदैव बहुवचन: प्राण, आँसू, दर्शन, हस्ताक्षर।",
      "fact_en": "Masculine: Dahi, Ghee, Pani, Moti | Always plural: Praan, Aansu, Darshan, Hastakshar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"पेड़ से पत्ता गिरा\" में \"से\" देखकर करण कारक टिक कर देते हैं।",
      "mistake_en": "Students pick Karan Karaka for \"Ped se patta gira\" upon seeing \"se\".",
      "fix_hi": "जहाँ **\"से\"** अलग होने (अलगाव) का भाव दे, वहाँ सदैव **अपादान कारक** होता है; साधन होने पर करण कारक।",
      "fix_en": "Whenever **\"se\"** shows separation, it is strictly **Apadan Karaka**; Karan is for tools."
    },
    {
      "mistake_hi": "\"स्वागत\" का संधि-विच्छेद \"स्व + आगत\" लिख देना।",
      "mistake_en": "Splitting Swagat as \"Swa + Agat\".",
      "fix_hi": "सही यण स्वर संधि विच्छेद **सु + आगत** (उ + आ = वा) होता है।",
      "fix_en": "Exact Yana Sandhi split is **Su + Agat** (u + aa = vaa)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संधि-विच्छेद एवं समास के 6 भेद (उदाहरण सहित)",
      "topic_en": "Sandhi Splits & 6 Types of Samas",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "कारक के 8 भेद, उपसर्ग-प्रत्यय, लिंग व वाक्य शुद्धि",
      "topic_en": "8 Cases, Affixes, Gender & Sentence Correction",
      "years": [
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
  'bseb-9-sil-nhi-ch9',
  3,
  'छात्र हिंदी वर्ण-उच्चारण स्थान, संज्ञा-सर्वनाम-विशेषण-क्रिया, संधि, समास, कारक, उपसर्ग-प्रत्यय, लिंग-वचन, मुहावरे व वाक्य-शुद्धि को 100% सटीकता से हल कर सकेंगे।',
  'Students will master Hindi phonetics, parts of speech, Sandhi, Samas, Karaka, affixes, gender/number, idioms, and sentence correction for OMR excellence.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्ण-उच्चारण स्थान एवं संज्ञा-सर्वनाम-विशेषण-क्रिया अभ्यास",
    "phase_en": "Phonetics & Parts of Speech Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"क-च-ट-त-प = क-ता-मू-दं-ओ\" चार्ट बनवाएँ और छात्रों से प्रत्येक वर्ण बोलकर जीभ व होंठ का स्पर्श महसूस कराएँ। फिर सकर्मक-अकर्मक की \"क्या/किसे\" ट्रिक का अभ्यास कराएँ।",
    "teacher_action_en": "Draw the Ka-Cha-Ta-Ta-Pa articulation chart and have students feel tongue/lip positions; drill the \"kya/kise\" test for transitive verbs.",
    "student_check_hi": "10 त्वरित शब्दों (पटना, मिठास, सेना, हँसना, लिखना आदि) के भेद कक्षा में मौखिक पूछें।",
    "student_check_en": "Rapid-fire oral check on 10 nouns, pronouns, and verbs."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "संधि के सूत्र एवं समास के 6 भेदों की ट्रिक कार्यशाला",
    "phase_en": "Sandhi Formulas & 6 Samas Recognition Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर स्वर संधि के 5 उदाहरण (विद्यालय, सूर्योदय, सदैव, स्वागत, पवन) तथा समास के 6 भेद (यथाशक्ति, राजपुत्र, नीलकमल, चौराहा, माता-पिता, दशानन) लिखकर तुलनात्मक अभ्यास कराएँ।",
    "teacher_action_en": "Teach the 5 Swara Sandhi prototypes and 6 Samas benchmarks side by side on the board.",
    "student_check_hi": "प्रत्येक छात्र से 5 नए शब्दों का संधि-विच्छेद और 5 समस्तपदों का समास-विग्रह कॉपी में हल कराएँ।",
    "student_check_en": "Check students’ written Sandhi splits and Samas expansions."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "कारक, उपसर्ग-प्रत्यय, लिंग-वचन, मुहावरे एवं वाक्य शुद्धि",
    "phase_en": "Karaka, Affixes, Gender/Number, Idioms & Sentence Correction",
    "teacher_action_hi": "करण बनाम अपादान (\"कलम से\" बनाम \"पेड़ से\") का जीवंत प्रदर्शन करें। अहिन्दी छात्रों की सामान्य वाक्य-त्रुटियाँ (\"दही खट्टा है\", \"मुझे जाना है\", \"प्राण निकल गए\") ब्लैकबोर्ड पर सुधारवाएँ।",
    "teacher_action_en": "Demonstrate Karan vs. Apadan with a pen and falling chalk; drill common Non-Hindi sentence corrections on the board.",
    "student_check_hi": "10-प्रश्नीय मिनी OMR व्याकरण क्विज़ लेकर तुरंत उत्तरों का मिलान कराएँ।",
    "student_check_en": "Run a 10-question mini OMR grammar quiz and review answers immediately."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — अहिन्दी व्याकरण संपूर्ण कुंजी",
    "heading_en": "Blackboard Master Box — Complete Grammar Key",
    "points_hi": [
      "उच्चारण स्थान: क(कंठ) · च(तालु) · ट(मूर्धा) · त(दंत) · प(ओष्ठ) | स्वर 11, व्यंजन 33",
      "संधि: विद्या+आलय (दीर्घ) · सूर्य+उदय (गुण) · सदा+एव (वृद्धि) · सु+आगत (यण) · पो+अन (अयादि)",
      "समास 6: यथाशक्ति (अव्ययीभाव), राजपुत्र (तत्पुरुष), नीलकमल (कर्मधारय), चौराहा (द्विगु), दिन-रात (द्वंद्व), दशानन (बहुव्रीहि)",
      "कारक: कलम से (करण-साधन) vs पेड़ से (अपादान-अलगाव) | पुल्लिंग: दही, घी, पानी | बहुवचन: प्राण, आँसू, हस्ताक्षर"
    ],
    "points_en": [
      "Articulation: Ka(Throat), Cha(Palate), Ta(Retroflex), Ta(Dental), Pa(Labial) | 11 Vowels, 33 Consonants",
      "Sandhi: Vidyalaya (Dirgha), Suryodaya (Guna), Sadaiva (Vriddhi), Swagat (Yana), Pavan (Ayadi)",
      "6 Samas: Avyayibhav, Tatpurush, Karmadharaya, Dvigu, Dvandva, Bahuvrihi",
      "Cases: Pen (Karan) vs Tree fall (Apadan) | Masculine: Dahi/Ghee | Plural: Praan/Aansu/Hastakshar"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "व्याकरण त्वरित बज़र खेल (5-मिनट टीम अभ्यास)",
    "title_en": "Grammar Rapid-Fire Challenge (5-Minute Team Drill)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड स्कोर तालिका",
    "materials_en": "Chalk and blackboard scoreboard only",
    "steps_hi": "कक्षा को दो दलों में बाँटें। शिक्षक एक शब्द बोलें (जैसे \"त्रिभुज\", \"सदैव\", \"दही\", \"नौ दो ग्यारह होना\") और दल 5 सेकंड में उसका सही व्याकरण भेद या अर्थ बताएँ।",
    "steps_en": "Split the class into two teams; call out words/idioms and award points for accurate classification within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "कारक के सभी 8 भेद विभक्ति-चिह्न सहित तथा 5-5 उपसर्ग व प्रत्यय के उदाहरण कॉपी में लिखें।",
    "task_en": "Write all 8 Karakas with markers plus 5 prefix and 5 suffix examples."
  },
  {
    "level": "BOARD",
    "task_hi": "10 शब्दों का संधि-विच्छेद, 6 समास के 2-2 उदाहरण तथा 5 अशुद्ध वाक्यों को शुद्ध करके लिखें।",
    "task_en": "Solve 10 Sandhi splits, 2 examples each of 6 Samas, and correct 5 erroneous sentences."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "संधि और समास में अंतर तथा करण व अपादान कारक में अंतर उदाहरण सहित स्पष्ट करें।",
    "task_en": "Write full comparative notes distinguishing Sandhi vs. Samas and Karan vs. Apadan."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "अहिन्दी छात्र हिंदी में \"दही\", \"घी\" और \"पानी\" को स्त्रीलिंग मानकर \"दही खट्टी है\" लिख देते हैं।",
    "misconception_en": "Non-Hindi students often treat Dahi, Ghee, and Pani as feminine.",
    "correction_hi": "बोलकर अभ्यास कराएँ: **दही खट्टा है**, **घी शुद्ध है**, **पानी ठंडा है** — ईकारांत होते हुए भी ये अपवादस्वरूप पुल्लिंग हैं।",
    "correction_en": "Drill aloud: *Dahi khatta hai, Ghee shuddha hai, Pani thanda hai* — classic masculine exceptions ending in \"ee\"."
  },
  {
    "misconception_hi": "छात्र \"दशानन\" में \"दश\" (10) संख्या देखकर इसे द्विगु समास मान लेते हैं।",
    "misconception_en": "Students classify \"Dashanan\" as Dvigu Samas because of the number ten.",
    "correction_hi": "स्पष्ट करें कि दशानन (दस हैं आनन जिसके अर्थात् **रावण**) तीसरे विशेष व्यक्ति का बोध कराता है, अतः प्रधानतः **बहुव्रीहि समास** है।",
    "correction_en": "Clarify that *Dashanan* specifically denotes **Ravana** (a third person), making it primarily **Bahuvrihi Samas**."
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
    '10000026-0009-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'संधि व उच्चारण फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    '5 उच्चारण स्थान और स्वर संधि के 5 प्रमुख उदाहरण दोहराएँ।',
    'Review the 5 places of articulation and 5 Swara Sandhi benchmarks.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "क-च-ट-त-प के 5 उच्चारण स्थान तथा दीर्घ, गुण, वृद्धि, यण, अयादि का 1-1 उदाहरण बताएँ।",
  "front_en": "5 articulation places of Ka-Cha-Ta-Ta-Pa + 1 example each of 5 Swara Sandhis.",
  "back_hi": "क(कंठ), च(तालु), ट(मूर्धा), त(दंत), प(ओष्ठ) · दीर्घ: विद्यालय, गुण: सूर्योदय, वृद्धि: सदैव, यण: स्वागत (सु+आगत), अयादि: पवन (पो+अन)।",
  "back_en": "Throat, Palate, Retroflex, Dental, Labial · Dirgha: Vidyalaya, Guna: Suryodaya, Vriddhi: Sadaiva, Yana: Swagat, Ayadi: Pavan.",
  "pronunciation_hi": "कं-ठ्य · ता-लव्य · मूर्-धन्य · दं-त्य · ओष्-ठ्य",
  "mnemonic_hi": "ट्रिक: क-च-ट-त-प = क-ता-मू-दं-ओ!",
  "mnemonic_en": "Tip: Ka-Cha-Ta-Ta-Pa = Throat-Palate-Roof-Teeth-Lips!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'समास व कारक फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'समास के 6 भेद और करण बनाम अपादान कारक का अंतर याद करें।',
    'Recall all 6 Samas types and the Karan vs. Apadan distinction.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "समास के 6 भेद उदाहरण सहित तथा करण बनाम अपादान कारक का अंतर बताएँ।",
  "front_en": "6 Samas types with examples + Karan vs. Apadan Karaka.",
  "back_hi": "6 समास: यथाशक्ति (अव्ययीभाव), राजपुत्र (तत्पुरुष), नीलकमल (कर्मधारय), चौराहा (द्विगु), दिन-रात (द्वंद्व), दशानन (बहुव्रीहि) · करण = साधन (कलम से) | अपादान = अलगाव (पेड़ से)।",
  "back_en": "Avyayibhav, Tatpurush, Karmadharaya, Dvigu, Dvandva, Bahuvrihi · Karan = tool | Apadan = separation.",
  "pronunciation_hi": "अ-व्य-यी-भाव · तत्-पु-रुष · ब-हु-व्री-हि · अ-पा-दान",
  "mnemonic_hi": "ट्रिक: साधन = करण | अलगाव या डर = अपादान!",
  "mnemonic_en": "Tip: Tool = Karan | Separation or fear = Apadan!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'व्याकरण मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'स्तंभ A के व्याकरण शब्दों को स्तंभ B के सही भेद से मिलाएँ:',
    'Match each Hindi word in Column A with its exact grammar category in Column B:',
    NULL, NULL,
    'समास और संधि के मुख्य उदाहरणों को सही श्रेणी से मिलाएँ।', 'Match key Samas and Sandhi examples accurately.',
    'चौराहा = द्विगु समास, माता-पिता = द्वंद्व समास, लंबोदर = बहुव्रीहि समास, स्वागत = यण स्वर संधि।', 'All four grammatical matches are 100% standard.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "शब्दों को उनके सही समास या संधि भेद से मिलाएँ",
  "instruction_en": "Match each word to its exact Samas or Sandhi type",
  "pairs": [
    {
      "id": "n9-m1",
      "left_hi": "चौराहा (चार राहों का समूह)",
      "left_en": "Chauraha (four roads)",
      "right_hi": "द्विगु समास",
      "right_en": "Dvigu Samas"
    },
    {
      "id": "n9-m2",
      "left_hi": "माता-पिता (माता और पिता)",
      "left_en": "Mata-Pita",
      "right_hi": "द्वंद्व समास",
      "right_en": "Dvandva Samas"
    },
    {
      "id": "n9-m3",
      "left_hi": "लंबोदर (गणेश जी)",
      "left_en": "Lambodar (Lord Ganesh)",
      "right_hi": "बहुव्रीहि समास",
      "right_en": "Bahuvrihi Samas"
    },
    {
      "id": "n9-m4",
      "left_hi": "स्वागत (सु + आगत)",
      "left_en": "Swagat (Su + Agat)",
      "right_hi": "यण स्वर संधि",
      "right_en": "Yana Swara Sandhi"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'शुद्ध वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'अपादान कारक का शुद्ध उदाहरण वाक्य सही क्रम में सजाएँ:',
    'Arrange the classic Apadan Karaka sentence in exact order:',
    NULL, NULL,
    '"हिमालय से" से शुरू करें और "निकलती है" पर समाप्त करें।', 'Begin with "हिमालय से" and finish with "निकलती है".',
    'सही वाक्य: "हिमालय से पवित्र गंगा नदी निकलती है"।', 'Exact sentence: "हिमालय से पवित्र गंगा नदी निकलती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अपादान कारक का शुद्ध हिंदी वाक्य बनाएँ",
  "prompt_en": "Build the standard Apadan Karaka sentence",
  "grammar_formula": "अपादान (हिमालय से) + विशेषण (पवित्र) + कर्ता (गंगा नदी) + क्रिया",
  "tokens": [
    "हिमालय",
    "से",
    "पवित्र",
    "गंगा",
    "नदी",
    "निकलती",
    "है"
  ],
  "distractors": [
    "गिरता",
    "खट्टा"
  ],
  "correct_sentence": "हिमालय से पवित्र गंगा नदी निकलती है",
  "pronunciation_hi": "हि-मा-लय से प-वि-त्र गं-गा न-दी नि-क-ल-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'शुद्ध वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'शुद्ध लिंग और बहुवचन प्रयोग वाला हिंदी वाक्य सही क्रम में जोड़ें:',
    'Assemble the grammatically correct Hindi sentence with accurate plural agreement:',
    NULL, NULL,
    '"प्रसन्नता के" से प्रारंभ करें और "छलक पड़े" पर समाप्त करें।', 'Start with "प्रसन्नता के" and end with "छलक पड़े".',
    'सही वाक्य: "प्रसन्नता के कारण उसकी आँखों से आँसू छलक पड़े" ("आँसू" सदैव बहुवचन है)।', 'Exact sentence: "प्रसन्नता के कारण उसकी आँखों से आँसू छलक पड़े" (Aansu is always plural).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सदैव बहुवचन शब्द \"आँसू\" वाला शुद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence with always-plural \"Aansu\"",
  "grammar_formula": "कारण-पद (प्रसन्नता के कारण) + अपादान (उसकी आँखों से) + कर्ता (आँसू) + बहुवचन क्रिया",
  "tokens": [
    "प्रसन्नता",
    "के",
    "कारण",
    "उसकी",
    "आँखों",
    "से",
    "आँसू",
    "छलक",
    "पड़े"
  ],
  "distractors": [
    "पड़ा",
    "गई"
  ],
  "correct_sentence": "प्रसन्नता के कारण उसकी आँखों से आँसू छलक पड़े",
  "pronunciation_hi": "प्र-सन्न-ता के का-रण उ-स-की आँ-खों से आँ-सू छ-लक प-ड़े"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'व्याकरण मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    'व्याकरण के 2-अंकीय प्रश्न "करण कारक और अपादान कारक में क्या अंतर है?" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2 marks answer for "What is the difference between Karan and Apadan Karaka?"',
    NULL, NULL,
    'वह विकल्प चुनें जिसमें साधन (करण) और अलगाव (अपादान) दोनों सटीक उदाहरणों सहित स्पष्ट हों।', 'Pick the answer defining both tool (Karan) and separation (Apadan) with clear examples.',
    'करण कारक में "से" कार्य का साधन दर्शाता है (कलम से लिखना), जबकि अपादान कारक में "से" अलगाव दर्शाता है (पेड़ से पत्ता गिरा)।', 'Contrasting instrument (Karan) vs. separation (Apadan) with clear examples earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB व्याकरण जाँच: करण बनाम अपादान कारक (2 अंक)",
  "scene_title_en": "BSEB Grammar Check: Karan vs. Apadan Karaka (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "दोनों का चिह्न \"से\" है, किंतु करण कारक में \"से\" कार्य का साधन बताता है (जैसे — कलम से लिखना), जबकि अपादान कारक में \"से\" अलगाव या दूरी बताता है (जैसे — पेड़ से पत्ता गिरा)।",
      "label_en": "Both use \"se\", but Karan indicates the instrument/means (writing with a pen) whereas Apadan indicates separation (a leaf falling from a tree)."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "करण कारक और अपादान कारक में कोई अंतर नहीं होता, दोनों एक ही हैं।",
      "label_en": "There is no difference at all between Karan and Apadan Karaka."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "करण कारक का चिह्न \"ने\" होता है और अपादान कारक का चिह्न \"में-पर\" होता है।",
      "label_en": "Karan uses \"ne\" and Apadan uses \"mein-par\"."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "करण कारक केवल बहुवचन में लगता है और अपादान केवल स्त्रीलिंग शब्दों में।",
      "label_en": "Karan applies only to plurals and Apadan only to feminine nouns."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'उच्चारण स्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'हिंदी वर्णमाला में "प" और "ब" व्यंजनों का उच्चारण स्थान क्या है?',
    'What is the place of articulation of consonants "प" and "ब"?',
    $json$[{"key":"A","text_hi":"ओष्ठ (ओष्ठ्य)","text_en":"Lips (Oshthya)"},{"key":"B","text_hi":"कंठ (कंठ्य)","text_en":"Throat (Kanthya)"},{"key":"C","text_hi":"तालु (तालव्य)","text_en":"Palate (Talavya)"},{"key":"D","text_hi":"दंत (दंत्य)","text_en":"Teeth (Dantya)"}]$json$::jsonb, 'A',
    'इन्हें बोलकर देखें — आपके कौन-से अंग आपस में मिलते हैं?', 'Pronounce them aloud and feel which parts touch.',
    'प-वर्ग (प, फ, ब, भ, म) के सभी व्यंजनों का उच्चारण स्थान ओष्ठ है।', 'All Pa-varga consonants are labial (Oshthya).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'संज्ञा भेद', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"ईमानदारी" और "बचपन" किस प्रकार की संज्ञा के उदाहरण हैं?',
    'Which type of noun are "ईमानदारी" (honesty) and "बचपन" (childhood)?',
    $json$[{"key":"A","text_hi":"व्यक्तिवाचक संज्ञा","text_en":"Proper Noun"},{"key":"B","text_hi":"भाववाचक संज्ञा","text_en":"Abstract Noun (Bhavavachak)"},{"key":"C","text_hi":"द्रव्यवाचक संज्ञा","text_en":"Material Noun"},{"key":"D","text_hi":"समूहवाचक संज्ञा","text_en":"Collective Noun"}]$json$::jsonb, 'B',
    'ये गुण और जीवन की अवस्था का बोध कराते हैं जिन्हें छू नहीं सकते, केवल अनुभव कर सकते हैं।', 'They denote qualities and states felt rather than touched.',
    'ईमानदारी और बचपन गुण व अवस्था के सूचक होने से भाववाचक संज्ञा हैं।', 'Both are Abstract Nouns (*Bhavavachak Sangya*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'समास पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    '"पंचवटी" और "चौराहा" शब्दों में कौन-सा समास है?',
    'Which Samas is present in "पंचवटी" and "चौराहा"?',
    $json$[{"key":"A","text_hi":"द्वंद्व समास","text_en":"Dvandva Samas"},{"key":"B","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhav Samas"},{"key":"C","text_hi":"द्विगु समास","text_en":"Dvigu Samas"},{"key":"D","text_hi":"तत्पुरुष समास","text_en":"Tatpurush Samas"}]$json$::jsonb, 'C',
    'जिन समस्तपदों का प्रथम पद संख्यावाची (पाँच, चार) होकर समूह का बोध कराए।', 'Compounds beginning with a number denoting a group.',
    'प्रथम पद संख्यावाची होने के कारण पंचवटी व चौराहा में द्विगु समास है।', 'Both begin with numerals forming a group — classic Dvigu Samas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'कारक पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"पेड़ से पत्ता गिरा" वाक्य में रेखांकित "पेड़ से" में कौन-सा कारक है?',
    'Which Karaka is used in "पेड़ से" in "पेड़ से पत्ता गिरा"?',
    $json$[{"key":"A","text_hi":"करण कारक","text_en":"Karan Karaka"},{"key":"B","text_hi":"कर्म कारक","text_en":"Karma Karaka"},{"key":"C","text_hi":"अधिकरण कारक","text_en":"Adhikaran Karaka"},{"key":"D","text_hi":"अपादान कारक","text_en":"Apadan Karaka"}]$json$::jsonb, 'D',
    'यहाँ पत्ता पेड़ से अलग हो रहा है (अलगाव का भाव)।', 'Here the leaf separates from the tree.',
    'अलग होने के अर्थ में "से" विभक्ति आने पर अपादान कारक होता है।', 'Separation expressed by "se" is always Apadan Karaka.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'संधि विच्छेद', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"स्वागत" शब्द का शुद्ध संधि-विच्छेद निम्नलिखित में से कौन-सा है?',
    'Which of the following is the exact Sandhi split of "स्वागत"?',
    $json$[{"key":"A","text_hi":"सु + आगत","text_en":"Su + Agat"},{"key":"B","text_hi":"स्व + आगत","text_en":"Swa + Agat"},{"key":"C","text_hi":"स्वा + गत","text_en":"Swaa + Gat"},{"key":"D","text_hi":"स + आगत","text_en":"Sa + Agat"}]$json$::jsonb, 'A',
    'यण स्वर संधि (उ + आ = वा) का नियम लगाएँ।', 'Apply Yana Swara Sandhi (u + aa = vaa).',
    '"सु + आगत = स्वागत" यण स्वर संधि का प्रामाणिक उदाहरण है।', '"Su + Agat = Swagat" by Yana Swara Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'प्रत्यय पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '"लिखावट" शब्द में कौन-सा प्रत्यय जुड़ा हुआ है?',
    'Which suffix (Pratyaya) is attached in the word "लिखावट"?',
    $json$[{"key":"A","text_hi":"वट","text_en":"vat"},{"key":"B","text_hi":"आवट","text_en":"aavat"},{"key":"C","text_hi":"लिख","text_en":"likh"},{"key":"D","text_hi":"ट","text_en":"ta"}]$json$::jsonb, 'B',
    'मूल धातु "लिख" को अलग करने पर शेष शब्दांश देखें।', 'Separate the root verb "लिख" to reveal the suffix.',
    '"लिख + आवट = लिखावट" — अतः इसमें "आवट" प्रत्यय है।', 'Likh + aavat = Likhaavat, so the suffix is आवट.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'लिंग निर्णय', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'हिंदी व्याकरण के अनुसार निम्नलिखित में से कौन-सा वाक्य लिंग-प्रयोग की दृष्टि से पूर्णतः शुद्ध है?',
    'Which of the following Hindi sentences uses grammatical gender correctly?',
    $json$[{"key":"A","text_hi":"दही बहुत खट्टी है।","text_en":"Dahi bahut khatti hai."},{"key":"B","text_hi":"शुद्ध घी अच्छी होती है।","text_en":"Shuddha ghee achchhi hoti hai."},{"key":"C","text_hi":"दही बहुत खट्टा है।","text_en":"Dahi bahut khatta hai."},{"key":"D","text_hi":"नदी बहुत गहरा है।","text_en":"Nadi bahut gahra hai."}]$json$::jsonb, 'C',
    'याद रखें: "दही" और "घी" पुल्लिंग हैं, जबकि "नदी" स्त्रीलिंग है।', 'Remember: Dahi and Ghee are masculine, whereas Nadi is feminine.',
    'हिंदी में "दही" सदैव पुल्लिंग होता है, इसलिए "दही बहुत खट्टा है" पूर्णतः शुद्ध है।', '"Dahi" is strictly masculine in Hindi, making "दही बहुत खट्टा है" correct.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'बहुव्रीहि समास पहचान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    '"वीणापाणि" (वीणा है पाणि/हाथ में जिसके अर्थात् सरस्वती) में कौन-सा समास है?',
    'Which Samas is illustrated by "वीणापाणि" (Goddess Saraswati)?',
    $json$[{"key":"A","text_hi":"द्विगु समास","text_en":"Dvigu Samas"},{"key":"B","text_hi":"द्वंद्व समास","text_en":"Dvandva Samas"},{"key":"C","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhav Samas"},{"key":"D","text_hi":"बहुव्रीहि समास","text_en":"Bahuvrihi Samas"}]$json$::jsonb, 'D',
    'दोनों पद मिलकर किसी तीसरे विशेष (देवी सरस्वती) का बोध करा रहे हैं।', 'Both terms together point to a third distinct entity (Saraswati).',
    'अन्य पद (सरस्वती) प्रधान होने के कारण "वीणापाणि" में बहुव्रीहि समास है।', 'Referring to a third entity makes "Veenapani" Bahuvrihi Samas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'Exam Pool: अयादि संधि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"पवन" शब्द का शुद्ध संधि-विच्छेद क्या है?',
    'What is the exact Sandhi-Vichchhed of "पवन"?',
    $json$[{"key":"A","text_hi":"पो + अन","text_en":"Po + An"},{"key":"B","text_hi":"पौ + अन","text_en":"Pau + An"},{"key":"C","text_hi":"प + वन","text_en":"Pa + Van"},{"key":"D","text_hi":"पव + न","text_en":"Pava + Na"}]$json$::jsonb, 'A',
    'अयादि स्वर संधि (ओ + अ = अव्) का नियम देखें; "पौ + अक = पावक" होता है।', 'By Ayadi Sandhi, o + a = av (whereas au + a = aav in Paavak).',
    '"पो + अन = पवन" अयादि स्वर संधि का प्रसिद्ध उदाहरण है।', '"Po + An = Pavan" by Ayadi Swara Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'Exam Pool: उपसर्ग पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"अभिमान" शब्द में कौन-सा उपसर्ग प्रयुक्त हुआ है?',
    'Which prefix (Upsarga) is used in the word "अभिमान"?',
    $json$[{"key":"A","text_hi":"अ","text_en":"a"},{"key":"B","text_hi":"अभि","text_en":"abhi"},{"key":"C","text_hi":"मान","text_en":"maan"},{"key":"D","text_hi":"अभ","text_en":"abha"}]$json$::jsonb, 'B',
    'मूल शब्द "मान" के आगे जुड़ा हुआ शब्दांश पहचानें।', 'Identify the prefix attached before the root word "मान".',
    '"अभि + मान = अभिमान" — इसमें "अभि" उपसर्ग है।', '"Abhi" is the prefix attached to root "Maan".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'Exam Pool: मुहावरा अर्थ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    '"लोहे के चने चबाना" मुहावरे का सटीक अर्थ क्या होता है?',
    'What is the exact meaning of the idiom "लोहे के चने चबाना"?',
    $json$[{"key":"A","text_hi":"बहुत स्वादिष्ट भोजन करना","text_en":"Eating delicious food"},{"key":"B","text_hi":"आसानी से जीत जाना","text_en":"Winning effortlessly"},{"key":"C","text_hi":"अत्यंत कठिन कार्य करना","text_en":"Doing an extremely difficult task"},{"key":"D","text_hi":"डरकर भाग जाना","text_en":"Running away in fear"}]$json$::jsonb, 'C',
    'लोहे के चने चबाना सरल नहीं बल्कि बेहद मुश्किल होता है।', 'Chewing iron chickpeas represents extreme difficulty.',
    '"लोहे के चने चबाना" का अर्थ अत्यंत कठिन परिश्रम या दुष्कर कार्य करना है।', 'It means accomplishing a very tough, demanding task.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'Exam Pool: नित्य बहुवचन', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'निम्नलिखित में से किस शब्द का प्रयोग हिंदी में सदैव बहुवचन रूप में किया जाता है?',
    'Which of the following Hindi nouns is always used in the plural form?',
    $json$[{"key":"A","text_hi":"दही","text_en":"Dahi"},{"key":"B","text_hi":"पानी","text_en":"Pani"},{"key":"C","text_hi":"आकाश","text_en":"Aakash"},{"key":"D","text_hi":"हस्ताक्षर","text_en":"Hastakshar (signature)"}]$json$::jsonb, 'D',
    'प्राण, आँसू, दर्शन के साथ सदैव बहुवचन रहने वाला चौथा प्रसिद्ध शब्द।', 'The fourth always-plural noun alongside Praan, Aansu, and Darshan.',
    'हिंदी में "हस्ताक्षर" सदैव बहुवचन होता है (जैसे — "मैंने हस्ताक्षर कर दिए")।', '"Hastakshar" always takes plural agreement in Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    'संधि और समास में दो मुख्य अंतर उदाहरण सहित स्पष्ट कीजिए।',
    'Explain two key differences between Sandhi and Samas with examples.',
    NULL, NULL,
    'वर्णों का मेल बनाम शब्दों का मेल, तथा संधि-विच्छेद बनाम समास-विग्रह स्पष्ट करें।', 'Contrast joining of sounds vs. words, and Sandhi-Vichchhed vs. Samas-Vigraha.',
    NULL, NULL,
    '**संधि** और **समास** में दो प्रमुख अंतर निम्नलिखित हैं:
1. **मेल का आधार:** संधि में दो समीपवर्ती **वर्णों (ध्वनियों)** का मेल होता है और उनमें विकार (परिवर्तन) आता है (जैसे — विद्या + आलय = विद्यालय), जबकि समास में दो या अधिक **शब्दों (पदों)** का मेल होता है और बीच के विभक्ति-चिह्नों का लोप होता है (जैसे — राजा का पुत्र = राजपुत्र)।
2. **अलग करने की क्रिया:** संधि को अलग करना **संधि-विच्छेद** कहलाता है, जबकि समास के पदों को अलग करना **समास-विग्रह** कहलाता है।', 'Two key differences between **Sandhi** and **Samas**:
1. **Units Joined:** Sandhi joins two adjacent **sounds/letters** causing phonetic change (*Vidya + Alaya = Vidyalaya*), whereas Samas joins two or more **words** by dropping case markers (*Raja ka Putra = Rajputra*).
2. **Separation Process:** Splitting Sandhi is called **Sandhi-Vichchhed**, while expanding Samas is called **Samas-Vigraha**.',
    $json$[{"cue_hi":"संधि = वर्णों का मेल (विद्या + आलय)","cue_en":"Sandhi = letters joined"},{"cue_hi":"समास = शब्दों का मेल (राजपुत्र) + विग्रह","cue_en":"Samas = words joined + Vigraha"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वर्ण-मेल बनाम शब्द-मेल का अंतर व सटीक उदाहरण","criterion_en":"Distinction of letter vs. word joining with examples"},{"step_no":2,"marks":1,"criterion_hi":"संधि-विच्छेद व समास-विग्रह के अंतर का उल्लेख","criterion_en":"Distinguishing Sandhi-Vichchhed from Samas-Vigraha"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0009-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch9', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'समास किसे कहते हैं? हिंदी में समास के सभी छह भेदों की परिभाषा एक-एक सटीक उदाहरण एवं विग्रह सहित लिखिए।',
    'Define Samas and explain all six types of Hindi Samas with one accurate example and expansion each.',
    NULL, NULL,
    'परिभाषा के बाद सभी 6 भेद (अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि) उदाहरण व विग्रह सहित लिखें।', 'Define Samas, then list all 6 types with clear examples and Vigraha.',
    NULL, NULL,
    '**समास की परिभाषा:** दो या दो से अधिक शब्दों के मेल से नया संक्षिप्त सार्थक शब्द (समस्तपद) बनने की प्रक्रिया को **समास** कहते हैं। हिंदी में समास के **छह भेद** हैं:
1. **अव्ययीभाव समास:** जिसमें प्रथम पद अव्यय और प्रधान हो — जैसे **यथाशक्ति** (शक्ति के अनुसार), **प्रतिदिन**।
2. **तत्पुरुष समास:** जिसमें उत्तर पद प्रधान हो और बीच के कारक-चिह्न लुप्त हों — जैसे **राजपुत्र** (राजा का पुत्र), **देशभक्ति**।
3. **कर्मधारय समास:** जिसमें विशेषण-विशेष्य या उपमान-उपमेय संबंध हो — जैसे **नीलकमल** (नीला है जो कमल), **चंद्रमुख**।
4. **द्विगु समास:** जिसमें प्रथम पद संख्यावाची होकर समूह का बोध कराए — जैसे **चौराहा** (चार राहों का समूह), **त्रिलोक**।
5. **द्वंद्व समास:** जिसमें दोनों पद प्रधान हों और "और/या" छुपा हो — जैसे **माता-पिता** (माता और पिता), **दिन-रात**।
6. **बहुव्रीहि समास:** जिसमें दोनों पद मिलकर किसी तीसरे विशेष अर्थ की ओर संकेत करें — जैसे **दशानन** (दस हैं आनन जिसके अर्थात् रावण), **लंबोदर** (गणेश)।', '**Definition of Samas:** Combining two or more words into a single compact meaningful word (*Samastapad*) is called **Samas**. Its **six types** in Hindi are:
1. **Avyayibhav:** First term indeclinable — *Yathashakti* (according to strength).
2. **Tatpurush:** Second term dominant, hidden case marker — *Rajputra* (king’s son).
3. **Karmadharaya:** Adjective-noun / simile — *Neelkamal* (blue lotus).
4. **Dvigu:** First term numeral forming a group — *Chauraha* (four roads).
5. **Dvandva:** Both terms equal — *Mata-Pita* (mother and father).
6. **Bahuvrihi:** Points to a third distinct entity — *Dashanan* (Ravana).',
    $json$[{"cue_hi":"परिभाषा: दो या अधिक शब्दों का संक्षिप्त मेल","cue_en":"Definition: compact joining of words"},{"cue_hi":"अव्ययीभाव (यथाशक्ति) · तत्पुरुष (राजपुत्र)","cue_en":"Avyayibhav & Tatpurush"},{"cue_hi":"कर्मधारय (नीलकमल) · द्विगु (चौराहा)","cue_en":"Karmadharaya & Dvigu"},{"cue_hi":"द्वंद्व (माता-पिता) · बहुव्रीहि (दशानन)","cue_en":"Dvandva & Bahuvrihi"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समास की शुद्ध परिभाषा व 6 भेदों की संख्या का उल्लेख","criterion_en":"Clear definition of Samas and naming 6 types"},{"step_no":2,"marks":1.5,"criterion_hi":"अव्ययीभाव व तत्पुरुष समास के उदाहरण व विग्रह","criterion_en":"Avyayibhav and Tatpurush with examples & Vigraha"},{"step_no":3,"marks":1.5,"criterion_hi":"कर्मधारय व द्विगु समास के उदाहरण व विग्रह","criterion_en":"Karmadharaya and Dvigu with examples & Vigraha"},{"step_no":4,"marks":1,"criterion_hi":"द्वंद्व व बहुव्रीहि समास के उदाहरण व विग्रह","criterion_en":"Dvandva and Bahuvrihi with examples & Vigraha"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-9-SIL-NHI-CH10 — Class 9 Non-Hindi Composition, Unseen Passage, Letters, Essays & Annual Exam Blueprint
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sil-nhi-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रचना, पत्र-निबंध एवं वार्षिक परीक्षा ब्लूप्रिंट (कोड 106)",
  "title_en": "30-Second Mindmap: Composition, Letters, Essays & Exam Blueprint (Code 106)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-10-root",
    "label_hi": "रचना एवं वार्षिक परीक्षा ब्लूप्रिंट",
    "label_en": "Composition & Exam Blueprint",
    "subtitle_hi": "BSEB कक्षा 9 अहिन्दी · 100 अंक (50 OMR + 50 विषयनिष्ठ)",
    "subtitle_en": "BSEB Class 9 Non-Hindi · 100 Marks (50 OMR + 50 Written)"
  },
  "branches": [
    {
      "id": "nhl9-10-b1",
      "label_hi": "1. अपठित गद्यांश (20 अंक)",
      "label_en": "1. Unseen Passages (20 Marks)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-10-b1a",
          "label_hi": "दो गद्यांश (10 + 10 अंक) — पहले प्रश्न पढ़ें, फिर गद्यांश में रेखांकित करें",
          "label_en": "Two passages (10+10M) — read questions first, then underline answers"
        },
        {
          "id": "nhl9-10-b1b",
          "label_hi": "शीर्षक 2–4 शब्दों में संक्षिप्त व केंद्रीय भाव पर आधारित हो",
          "label_en": "Keep the title crisp (2–4 words) capturing the central theme"
        }
      ]
    },
    {
      "id": "nhl9-10-b2",
      "label_hi": "2. निबंध लेखन (10 अंक)",
      "label_en": "2. Essay Writing (10 Marks)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-10-b2a",
          "label_hi": "4–5 संकेत-बिंदु अनिवार्य: भूमिका, कारण/महत्व, लाभ-हानि, उपसंहार",
          "label_en": "Mandatory 4–5 headings: Intro, Importance, Impact, Conclusion"
        },
        {
          "id": "nhl9-10-b2b",
          "label_hi": "प्रमुख विषय: समय का महत्व, पर्यावरण, अनुशासन, प्रिय पर्व, विज्ञान",
          "label_en": "Top topics: Time, Environment, Discipline, Festival, Science"
        }
      ]
    },
    {
      "id": "nhl9-10-b3",
      "label_hi": "3. पत्र / संवाद लेखन (5 अंक)",
      "label_en": "3. Letter / Dialogue Writing (5 Marks)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-10-b3a",
          "label_hi": "आवेदन-पत्र: सेवा में, प्रधानाध्यापक, विषय, महाशय, आपका आज्ञाकारी छात्र",
          "label_en": "Formal Application: Seva mein, Principal, Subject, Body, Sign-off"
        },
        {
          "id": "nhl9-10-b3b",
          "label_hi": "घरेलू पत्र: परीक्षा भवन, तिथि, पूज्य पिताजी, सादर प्रणाम, आपका प्रिय पुत्र/पुत्री",
          "label_en": "Personal Letter: Exam Hall, Date, Salutation, Body, Closing"
        }
      ]
    },
    {
      "id": "nhl9-10-b4",
      "label_hi": "4. 100-अंकीय पेपर रणनीति",
      "label_en": "4. 100-Mark Paper Strategy",
      "color": "#7C3AED",
      "children": [
        {
          "id": "nhl9-10-b4a",
          "label_hi": "खंड-अ: 50 OMR (100 में से कोई 50) | खंड-ब: 50 अंक विषयनिष्ठ",
          "label_en": "Sec-A: 50 OMR (any 50 of 100) | Sec-B: 50 Marks Written"
        },
        {
          "id": "nhl9-10-b4b",
          "label_hi": "किसलय 2M (5×2=10M) + 5M दीर्घ/व्याख्या (5M) + गद्यांश-निबंध-पत्र (35M)",
          "label_en": "Kislay 2M (10M) + 5M Long (5M) + Passages/Essay/Letter (35M)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl9-10-sec1",
    "order": 1,
    "heading_hi": "1. अपठित गद्यांश (20 अंक): 5-चरणीय सुपर-ट्रिक एवं हल मॉडल गद्यांश",
    "heading_en": "1. Unseen Passage (20 Marks): 5-Step Strategy & Solved Model Passage",
    "analogy_hi": "अपठित गद्यांश परीक्षा का सबसे आसान \"बोनस खज़ाना\" है — क्योंकि सारे उत्तर आपके सामने प्रश्न-पत्र में ही छिपे रहते हैं! बस सही तरीके से पढ़कर अपनी साफ़ भाषा में लिखने से **20 में से 20 अंक** मिल जाते हैं।",
    "analogy_en": "Unseen passages are the easiest 20-mark bonus in the paper — every answer is right in front of you! Following a clear 5-step method earns full 20/20 marks.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अपठित गद्यांश में 20/20 अंक लाने की 5-चरणीय कार्यविधि",
      "title_en": "5-Step Workflow to Score 20/20 in Unseen Passages",
      "caption_hi": "कम समय में सटीक उत्तर और शीर्षक चुनने का सिद्ध तरीका",
      "caption_en": "Proven rapid workflow for accurate answers and titles",
      "direction": "LR",
      "steps": [
        {
          "id": "up1",
          "label_hi": "1. पहले प्रश्न पढ़ें",
          "label_en": "1. Read Questions First",
          "detail_hi": "30 सेकंड में सभी 5 प्रश्नों के मुख्य शब्द पहचान लें",
          "detail_en": "Scan keywords of all 5 questions in 30 seconds",
          "accent": "indigo"
        },
        {
          "id": "up2",
          "label_hi": "2. गद्यांश ध्यान से पढ़ें",
          "label_en": "2. Read Passage Carefully",
          "detail_hi": "जहाँ उत्तर मिले वहाँ हल्की पेंसिल से निशान लगाएँ",
          "detail_en": "Spot and underline matching facts lightly",
          "accent": "amber"
        },
        {
          "id": "up3",
          "label_hi": "3. सरल पूर्ण वाक्य लिखें",
          "label_en": "3. Write Full Sentences",
          "detail_hi": "पूरा अनुच्छेद न उतारें; सटीक 1–2 वाक्य लिखें",
          "detail_en": "Avoid blind copying; write crisp 1–2 sentence answers",
          "accent": "emerald"
        },
        {
          "id": "up4",
          "label_hi": "4. संक्षिप्त शीर्षक चुनें",
          "label_en": "4. Craft Short Title",
          "detail_hi": "शीर्षक 2–4 शब्दों में प्रथम व अंतिम पंक्ति से तय करें",
          "detail_en": "Form a 2–4 word title from the opening/closing theme",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "up1",
          "to": "up2",
          "label_hi": "फोकस",
          "label_en": "Focus"
        },
        {
          "from": "up2",
          "to": "up3",
          "label_hi": "सटीकता",
          "label_en": "Precision"
        },
        {
          "from": "up3",
          "to": "up4",
          "label_hi": "पूर्ण अंक",
          "label_en": "Full marks"
        }
      ]
    },
    "concept_md_hi": "### हल किया गया बोर्ड मॉडल अपठित गद्यांश (10 अंक)\n**गद्यांश:** *\"विद्यार्थी जीवन मानव जीवन की सबसे महत्वपूर्ण नींव है। इसी अवस्था में मनुष्य परिश्रम, अनुशासन, सत्यनिष्ठा और समय-पालन जैसे सद्गुण सीखता है। जो विद्यार्थी आलस्य छोड़कर नियमित स्वाध्याय करता है और गुरुजनों का आदर करता है, वह भविष्य में डॉक्टर, शिक्षक, वैज्ञानिक या आदर्श नागरिक बनकर समाज का नेतृत्व करता है। इसके विपरीत, समय व्यर्थ गँवाने वाला विद्यार्थी जीवन भर पछताता रह जाता है। अतः विद्यार्थियों को सदा अपने लक्ष्य के प्रति समर्पित रहना चाहिए।\"*\n\n- **प्र. 1:** मानव जीवन की सबसे महत्वपूर्ण नींव किसे कहा गया है? (2 अंक)\n  - **उत्तर:** विद्यार्थी जीवन को मानव जीवन की सबसे महत्वपूर्ण नींव कहा गया है।\n- **प्र. 2:** विद्यार्थी जीवन में मनुष्य कौन-कौन से सद्गुण सीखता है? (2 अंक)\n  - **उत्तर:** इस अवस्था में मनुष्य परिश्रम, अनुशासन, सत्यनिष्ठा और समय-पालन जैसे सद्गुण सीखता है।\n- **प्र. 3:** समाज का नेतृत्व कैसा विद्यार्थी करता है? (2 अंक)\n  - **उत्तर:** जो विद्यार्थी आलस्य छोड़कर नियमित स्वाध्याय करता है और गुरुजनों का आदर करता है, वह समाज का नेतृत्व करता है।\n- **प्र. 4:** कौन-सा विद्यार्थी जीवन भर पछताता है? (2 अंक)\n  - **उत्तर:** समय व्यर्थ गँवाने वाला विद्यार्थी जीवन भर पछताता रह जाता है।\n- **प्र. 5:** उपर्युक्त गद्यांश का उपयुक्त शीर्षक लिखिए। (2 अंक)\n  - **उत्तर:** **विद्यार्थी जीवन का महत्व** (या *आदर्श विद्यार्थी जीवन*)।",
    "concept_md_en": "### Solved Model Unseen Passage (10 Marks)\n- Always write concise, complete sentences directly answering each 2-mark question.\n- Keep the title (**Vidyarthi Jeevan Ka Mahatva**) within 2–4 words reflecting the opening and closing sentences.",
    "exam_tip_hi": "गद्यांश का शीर्षक कभी भी पूरे एक वाक्य में न लिखें — हमेशा **2 से 4 शब्दों का छोटा नाम** (जैसे *\"समय का महत्व\"*, *\"विद्यार्थी जीवन\"*, *\"पर्यावरण रक्षा\"*) लिखें।",
    "exam_tip_en": "Never write a full sentence as the passage title — keep it crisp within **2 to 4 words**!",
    "glossary_terms": [
      {
        "term_hi": "अपठित गद्यांश",
        "term_en": "Unseen Prose Passage",
        "pronunciation_hi": "अ-प-ठित गद्-यां-श",
        "definition_hi": "ऐसा गद्य अनुच्छेद जो पहले पाठ्यपुस्तक में न पढ़ा गया हो, जिस पर बोध-प्रश्न पूछे जाते हैं।",
        "definition_en": "A prose comprehension passage from outside the textbook."
      },
      {
        "term_hi": "शीर्षक",
        "term_en": "Title / Heading",
        "pronunciation_hi": "शीर्-षक",
        "definition_hi": "किसी गद्यांश या लेख के मुख्य भाव को बताने वाला संक्षिप्त नाम।",
        "definition_en": "A concise heading summarizing a passage’s central theme."
      }
    ],
    "quick_check": {
      "q_hi": "अपठित गद्यांश का उपयुक्त शीर्षक चुनने के लिए गद्यांश की किन पंक्तियों पर सबसे अधिक ध्यान देना चाहिए?",
      "q_en": "Which lines of an unseen passage best reveal its ideal title?",
      "answer_hi": "गद्यांश की **प्रथम पंक्ति और अंतिम पंक्ति** पर, क्योंकि वहीं मुख्य विषय स्पष्ट होता है।",
      "answer_en": "The **opening and closing sentences**, where the core theme is anchored."
    }
  },
  {
    "id": "nhl9-10-sec2",
    "order": 2,
    "heading_hi": "2. पत्र-लेखन एवं संवाद-लेखन (5 अंक): औपचारिक व अनौपचारिक सटीक प्रारूप",
    "heading_en": "2. Letter & Dialogue Writing (5 Marks): Exact Formal & Informal Formats",
    "analogy_hi": "पत्र-लेखन में परीक्षक सबसे पहले **प्रारूप (Format)** देखते हैं — जैसे सही जगह पर *\"सेवा में\"*, *\"विषय\"*, *\"महाशय\"* और *\"आपका आज्ञाकारी छात्र\"* लिखा है या नहीं। यदि प्रारूप सुंदर और शुद्ध है, तो **5 में से 5 अंक** पक्के हैं!",
    "analogy_en": "Examiners award marks in letter writing first for **clean layout & format** (*Seva mein*, *Vishay*, *Mahashay*, and proper sign-off) — mastering the exact template locks in 5/5 marks!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "औपचारिक आवेदन-पत्र बनाम अनौपचारिक घरेलू पत्र — 5-अंकीय प्रारूप कुंजी",
      "title_en": "Formal Application vs. Informal Letter — 5-Mark Format Blueprint",
      "caption_hi": "दोनों प्रारूपों के अनिवार्य अंग और अंक विभाजन (1 + 1 + 2 + 1 = 5 अंक)",
      "caption_en": "Mandatory sections and mark split (1 + 1 + 2 + 1 = 5 Marks)",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 14,
          "y": 14,
          "width": 612,
          "height": 237,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 28,
          "y": 28,
          "width": 282,
          "height": 208,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 169,
          "y": 54,
          "text_hi": "औपचारिक आवेदन-पत्र (प्रधानाध्यापक को)",
          "text_en": "Formal Application (To Principal)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 42,
          "y": 82,
          "text_hi": "1. सेवा में, श्रीमान् प्रधानाध्यापक महोदय (+1M)",
          "text_en": "1. To, The Principal + School Name (+1M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 108,
          "text_hi": "2. विषय: 2 दिन अवकाश / शुल्क माफी हेतु (+1M)",
          "text_en": "2. Subject: Crisp 1-line purpose (+1M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 134,
          "text_hi": "3. महाशय, सविनय निवेदन है कि... (+2M)",
          "text_en": "3. Salutation + clear 2-para body (+2M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 160,
          "text_hi": "   अतः प्रार्थना है कि... सधन्यवाद।",
          "text_en": "   Polite request + Thanking you.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 42,
          "y": 188,
          "text_hi": "4. आपका आज्ञाकारी छात्र/छात्रा (+1M)",
          "text_en": "4. Your obedient student (+1M)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 42,
          "y": 212,
          "text_hi": "   नाम: क.ख.ग., वर्ग-9, क्रमांक, तिथि",
          "text_en": "   Name: K.Kh.G., Class 9, Date",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 28,
          "width": 282,
          "height": 208,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 471,
          "y": 54,
          "text_hi": "अनौपचारिक पत्र (पिताजी / मित्र को)",
          "text_en": "Informal Letter (To Father / Friend)",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 344,
          "y": 82,
          "text_hi": "1. परीक्षा भवन, बिहार + दिनांक (+1M)",
          "text_en": "1. Examination Hall + Date (+1M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 344,
          "y": 108,
          "text_hi": "2. पूज्य पिताजी, सादर चरण-स्पर्श (+1M)",
          "text_en": "2. Respected Father, Pranam (+1M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 344,
          "y": 134,
          "text_hi": "3. कुशल-क्षेम + परीक्षा तैयारी विवरण (+2M)",
          "text_en": "3. Well-being + exam prep details (+2M)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 344,
          "y": 160,
          "text_hi": "   माताजी को प्रणाम, छोटों को स्नेह।",
          "text_en": "   Regards to elders, love to youngers.",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 344,
          "y": 188,
          "text_hi": "4. आपका प्रिय पुत्र/पुत्री (+1M)",
          "text_en": "4. Your loving son/daughter (+1M)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 344,
          "y": 212,
          "text_hi": "   नाम: क.ख.ग. (असली नाम न लिखें)",
          "text_en": "   Name: K.Kh.G. (avoid real name)",
          "fill": "#1E293B",
          "fontSize": 11,
          "anchor": "start"
        }
      ]
    },
    "concept_md_hi": "### पूर्ण हल मॉडल 1: प्रधानाध्यापक को शुल्क-माफी (निर्धन छात्र कोष) हेतु आवेदन-पत्र\n> **सेवा में,**\n> श्रीमान् प्रधानाध्यापक महोदय,\n> उत्क्रमित उच्च विद्यालय, बिहार।\n> **विषय:** शिक्षण-शुल्क माफ करने के संबंध में।\n> **महाशय,**\n> सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 9 का एक नियमित एवं परिश्रमी छात्र हूँ। मेरे पिताजी एक साधारण किसान हैं और परिवार की आर्थिक स्थिति कमज़ोर होने के कारण वे मेरा मासिक शुल्क देने में असमर्थ हैं। मैं अपनी कक्षा में सदैव प्रथम श्रेणी के अंक लाता हूँ।\n> अतः श्रीमान् से नम्र प्रार्थना है कि मेरी पारिवारिक स्थिति पर विचार करते हुए मेरा शिक्षण-शुल्क माफ करने की कृपा करें। इसके लिए मैं सदा आपका आभारी रहूँगा।\n> **सधन्यवाद।**\n> **आपका आज्ञाकारी छात्र,**\n> नाम: क. ख. ग. | वर्ग: 9 | क्रमांक: 12 | दिनांक: 10 फरवरी 2026।\n\n### संवाद-लेखन टिप (विकल्प में आने पर)\n- यदि पत्र के विकल्प में **संवाद-लेखन** (जैसे *\"परीक्षा की तैयारी पर दो मित्रों के बीच संवाद\"*) आए, तो दोनों मित्रों के नाम के साथ कम-से-कम **8–10 छोटे, स्वाभाविक और शुद्ध वाक्य** लिखें।",
    "concept_md_en": "### Model Formal Application & Dialogue Tip\n- Never write your real name or roll number in board letters; write **\"क. ख. ग.\"** and **\"परीक्षा भवन\"**.\n- Always include a crisp 1-line **Subject (विषय)** in formal applications, and skip Subject in personal letters.\n- For **Dialogue Writing (*Samvad Lekhan*)**, write 8–10 natural, balanced exchanges between the two speakers.",
    "exam_tip_hi": "औपचारिक आवेदन-पत्र में **\"विषय\"** लिखना अनिवार्य है (1 अंक इसी पर मिलता है!), जबकि पिताजी या मित्र को लिखे अनौपचारिक पत्र में **\"विषय\" कभी नहीं लिखा जाता**!",
    "exam_tip_en": "Mandatory rule: Include **Subject (विषय)** in formal applications, and **NEVER** write Subject in personal letters!",
    "glossary_terms": [
      {
        "term_hi": "औपचारिक पत्र",
        "term_en": "Formal Letter / Application",
        "pronunciation_hi": "औ-प-चा-रिक प-त्र",
        "definition_hi": "प्रधानाध्यापक, अधिकारी या संपादक को नियमबद्ध प्रारूप में लिखा गया आवेदन या कार्यालयी पत्र।",
        "definition_en": "Official letter or application addressed to a principal, officer, or editor."
      },
      {
        "term_hi": "अनौपचारिक पत्र",
        "term_en": "Informal / Personal Letter",
        "pronunciation_hi": "अ-नौ-प-चा-रिक प-त्र",
        "definition_hi": "माता-पिता, भाई-बहन या मित्रों को आत्मीय भाषा में लिखा गया पारिवारिक पत्र।",
        "definition_en": "Warm personal letter written to family members or friends."
      }
    ],
    "quick_check": {
      "q_hi": "बोर्ड परीक्षा में पत्र लिखते समय अपने वास्तविक नाम और घर के पते के स्थान पर क्या लिखना चाहिए?",
      "q_en": "What should you write in place of your real name and home address in a board exam letter?",
      "answer_hi": "पते के स्थान पर **\"परीक्षा भवन\"** तथा अपने नाम के स्थान पर **\"क. ख. ग.\"** लिखना चाहिए।",
      "answer_en": "Write **\"परीक्षा भवन\" (Examination Hall)** for the address and **\"क. ख. ग.\"** for your name."
    }
  },
  {
    "id": "nhl9-10-sec3",
    "order": 3,
    "heading_hi": "3. 10-अंकीय निबंध लेखन मास्टरी: संकेत-बिंदु एवं 5 उच्च-आवृत्ति विषय",
    "heading_en": "3. 10-Mark Essay Writing Mastery: Sub-Headings & 5 High-Frequency Topics",
    "analogy_hi": "यदि आप 250 शब्दों का निबंध एक ही लंबे अनुच्छेद में बिना हेडिंग के लिखेंगे, तो परीक्षक केवल 6–7 अंक देंगे। पर यदि आप वही निबंध **4–5 स्पष्ट संकेत-बिंदुओं (भूमिका -> मुख्य बिंदु -> उपसंहार)** और एक सुंदर सूक्ति (जैसे कबीर का दोहा) के साथ लिखें, तो **9 से 10 अंक** मिलना तय है!",
    "analogy_en": "Writing a 250-word essay as one unbroken wall earns average marks, whereas dividing it into **4–5 clear sub-headings** with a relevant quote (like a Kabir couplet) secures 9–10/10 marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 अहिन्दी — 5 सर्वाधिक संभावित 10-अंकीय निबंधों की रूपरेखा",
      "title_en": "BSEB Class 9 Non-Hindi — Blueprint of Top 5 High-Yield 10M Essays",
      "caption_hi": "प्रत्येक निबंध के 4–5 संकेत-बिंदु और प्रभावशाली प्रारंभिक सूक्ति",
      "caption_en": "Structured sub-headings and opening quotes for each essay",
      "headers_hi": [
        "निबंध का विषय",
        "4–5 अनिवार्य संकेत-बिंदु",
        "अंक बढ़ाने वाली प्रारंभिक सूक्ति"
      ],
      "headers_en": [
        "Essay Topic",
        "4–5 Mandatory Sub-Headings",
        "Score-Boosting Opening Quote"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. समय का महत्व",
            "भूमिका, समय की अमूल्यता, विद्यार्थी जीवन में महत्व, दुरुपयोग की हानि, उपसंहार",
            "काल्ह करे सो आज कर, आज करे सो अब। (संत कबीर)"
          ],
          "cells_en": [
            "1. Value of Time",
            "Intro, Pricelessness, Role for Students, Harm of Wasting, Conclusion",
            "Do tomorrow’s work today, today’s right now. (Kabir)"
          ]
        },
        {
          "cells_hi": [
            "2. पर्यावरण संरक्षण",
            "भूमिका, प्रदूषण के कारण, वनों-नदियों का महत्व, संरक्षण के उपाय, उपसंहार",
            "पेड़ लगाओ, जीवन बचाओ — प्रकृति है तो हम हैं।"
          ],
          "cells_en": [
            "2. Environment",
            "Intro, Pollution Causes, Forests & Rivers, Solutions, Conclusion",
            "Plant trees, save life — nature sustains us."
          ]
        },
        {
          "cells_hi": [
            "3. विद्यार्थी जीवन और अनुशासन",
            "भूमिका, अनुशासन का अर्थ, विद्यालय में अनुशासन, सफलता की कुंजी, उपसंहार",
            "अनुशासन ही राष्ट्र और विद्यार्थी को महान बनाता है।"
          ],
          "cells_en": [
            "3. Student Discipline",
            "Intro, Meaning, School Discipline, Key to Success, Conclusion",
            "Discipline makes both students and nations great."
          ]
        },
        {
          "cells_hi": [
            "4. मेरा प्रिय पर्व (छठ / ईद / होली)",
            "भूमिका, मनाने का समय, तैयारी व परंपरा, सामाजिक एकता का संदेश, उपसंहार",
            "त्योहार हमारे जीवन में प्रेम और भाईचारे का रंग भरते हैं।"
          ],
          "cells_en": [
            "4. My Favourite Festival",
            "Intro, Timing, Rituals & Joy, Social Unity, Conclusion",
            "Festivals fill life with love and brotherhood."
          ]
        },
        {
          "cells_hi": [
            "5. विज्ञान: वरदान या अभिशाप",
            "भूमिका, दैनिक जीवन में वरदान, शिक्षा-चिकित्सा में लाभ, दुरुपयोग से हानि, उपसंहार",
            "विज्ञान एक उत्तम सेवक है, पर बुरा स्वामी बन सकता है।"
          ],
          "cells_en": [
            "5. Science: Boon or Bane",
            "Intro, Daily Boons, Health/Education Gains, Misuse Risks, Conclusion",
            "Science is a wonderful servant but a dangerous master."
          ]
        }
      ]
    },
    "concept_md_hi": "### 10-अंकीय आदर्श निबंध मॉडल: \"समय का महत्व\" (250 शब्द)\n- **1. भूमिका:** *\"काल्ह करे सो आज कर, आज करे सो अब।\"* — संत कबीर का यह दोहा समय की महत्ता को स्पष्ट करता है। समय संसार की सबसे अमूल्य निधि है। खोया धन परिश्रम से लौट सकता है, किंतु बीता हुआ एक क्षण भी कभी वापस नहीं आता।\n- **2. प्रकृति और समय का नियम:** संपूर्ण प्रकृति समय के कठोर अनुशासन में बँधी है। सूर्य समय पर उगता और अस्त होता है, ऋतुएँ समय पर बदलती हैं और फसलें समय पर पकती हैं।\n- **3. विद्यार्थी जीवन में समय का महत्व:** विद्यार्थी जीवन भविष्य निर्माण का स्वर्णिम काल है। जो छात्र नियमित समय-सारणी बनाकर स्वाध्याय करते हैं, वे परीक्षा में शीर्ष स्थान प्राप्त करते हैं। इसके विपरीत आलस्य करने वाले परीक्षा के दिन हाथ मलते रह जाते हैं।\n- **4. समय के दुरुपयोग की हानि:** मोबाइल पर व्यर्थ समय गँवाना और आज का काम कल पर टालना असफलता की जड़ है। समय को नष्ट करने वाले को समय स्वयं नष्ट कर देता है।\n- **5. उपसंहार:** अतः हम सभी विद्यार्थियों को आज ही संकल्प लेना चाहिए कि हम प्रत्येक क्षण का सदुपयोग कर अपने परिवार, बिहार और भारत का नाम रोशन करेंगे।",
    "concept_md_en": "### 10-Mark Model Essay: \"Samay Ka Mahatva\"\n- Structured cleanly across 5 bold headings (Introduction with Kabir’s couplet -> Nature’s punctuality -> Student life -> Harm of wasting time -> Inspiring Conclusion), totaling ~250 crisp Hindi words.",
    "exam_tip_hi": "परीक्षा में **प्रत्येक संकेत-बिंदु (1. भूमिका, 2. ..., 5. उपसंहार)** को रेखांकित (underline) करें और लगभग **200–250 शब्दों** (2 से 2.5 पृष्ठ) में साफ़ लिखावट में लिखें।",
    "exam_tip_en": "Underline every numbered sub-heading and target **200–250 clean words** across 2–2.5 neat pages.",
    "glossary_terms": [
      {
        "term_hi": "संकेत-बिंदु",
        "term_en": "Essay Outline Headings",
        "pronunciation_hi": "सं-केत बिं-दु",
        "definition_hi": "निबंध को व्यवस्थित भागों में बाँटने वाले मुख्य शीर्षक (भूमिका, महत्व, उपाय, उपसंहार)।",
        "definition_en": "Structured sub-headings guiding an organized essay."
      },
      {
        "term_hi": "उपसंहार",
        "term_en": "Conclusion",
        "pronunciation_hi": "उ-प-सं-हार",
        "definition_hi": "निबंध का अंतिम अनुच्छेद जिसमें संपूर्ण विचार का सकारात्मक निचोड़ लिखा जाता है।",
        "definition_en": "The closing paragraph summarizing the essay’s final takeaway."
      }
    ],
    "quick_check": {
      "q_hi": "10-अंकीय निबंध का पहला और अंतिम संकेत-बिंदु सदैव क्या होता है?",
      "q_en": "What are always the opening and closing sub-headings of a 10-mark Hindi essay?",
      "answer_hi": "पहला संकेत-बिंदु **भूमिका (प्रस्तावना)** तथा अंतिम संकेत-बिंदु **उपसंहार (निष्कर्ष)** होता है।",
      "answer_en": "Opening = **भूमिका (Introduction)** and closing = **उपसंहार (Conclusion)**."
    }
  },
  {
    "id": "nhl9-10-sec4",
    "order": 4,
    "heading_hi": "4. BSEB कक्षा 9 अहिन्दी (कोड 106) 100-अंकीय वार्षिक परीक्षा ब्लूप्रिंट व समय-प्रबंधन",
    "heading_en": "4. BSEB Class 9 Non-Hindi (Code 106) 100-Mark Annual Paper Blueprint & Time Plan",
    "analogy_hi": "जैसे कोई बल्लेबाज पिच और ओवरों की संख्या जानकर खेलता है तो शतक बनाना आसान हो जाता है, ठीक वैसे ही **100-अंकीय ब्लूप्रिंट** और **3 घंटे 15 मिनट** का सही समय-विभाजन जानने वाला छात्र अहिन्दी में आसानी से **90+ अंक** लाता है!",
    "analogy_en": "Knowing the exact **100-mark exam blueprint** and dividing your **3 hours 15 minutes** wisely turns a 90+ score in Non-Hindi into an achievable reality!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 अहिन्दी (कोड 106) — 100-अंकीय वार्षिक पेपर ब्लूप्रिंट",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — 100-Mark Annual Blueprint",
      "caption_hi": "कुल समय: 3 घंटे 15 मिनट (15 मिनट प्रश्न-पत्र पढ़ने हेतु अतिरिक्त)",
      "caption_en": "Total Time: 3 Hours 15 Minutes (15 mins cool-off reading time)",
      "headers_hi": [
        "खंड व प्रश्न प्रकार",
        "प्रश्नों की संख्या व विकल्प",
        "कुल अंक व समय लक्ष्य"
      ],
      "headers_en": [
        "Section & Question Type",
        "Questions & Choices",
        "Marks & Time Budget"
      ],
      "rows": [
        {
          "cells_hi": [
            "खंड-अ: वस्तुनिष्ठ (OMR)",
            "100 MCQ पूछे जाते हैं — कोई 50 हल करने हैं (किसलय ~45% + व्याकरण ~55%)",
            "50 × 1 = 50 अंक | 50 मिनट"
          ],
          "cells_en": [
            "Sec-A: Objective OMR",
            "100 MCQs asked — answer any 50 (Kislay ~45% + Grammar ~55%)",
            "50 × 1 = 50M | 50 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र. 1–2): अपठित गद्यांश",
            "दो अपठित गद्यांश (प्रत्येक में 5 प्रश्न × 2 अंक)",
            "10 + 10 = 20 अंक | 30 मिनट"
          ],
          "cells_en": [
            "Sec-B (Q1–2): Unseen Passages",
            "Two unseen passages (5 × 2M questions each)",
            "10 + 10 = 20M | 30 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र. 3): निबंध लेखन",
            "5 विषयों में से किसी 1 विषय पर 200–250 शब्दों में निबंध",
            "1 × 10 = 10 अंक | 25 मिनट"
          ],
          "cells_en": [
            "Sec-B (Q3): Essay Writing",
            "Any 1 of 5 topics in 200–250 words with sub-headings",
            "1 × 10 = 10M | 25 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र. 4): पत्र या संवाद लेखन",
            "2 विकल्पों (पत्र अथवा संवाद) में से कोई 1",
            "1 × 5 = 5 अंक | 15 मिनट"
          ],
          "cells_en": [
            "Sec-B (Q4): Letter / Dialogue",
            "Any 1 of 2 choices (Formal/Informal Letter or Dialogue)",
            "1 × 5 = 5M | 15 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र. 5): किसलय लघु उत्तरीय",
            "10 प्रश्नों में से कोई 5 प्रश्न (20–30 शब्दों में)",
            "5 × 2 = 10 अंक | 25 मिनट"
          ],
          "cells_en": [
            "Sec-B (Q5): Kislay Short (2M)",
            "Any 5 of 10 textbook questions (20–30 words each)",
            "5 × 2 = 10M | 25 mins"
          ]
        },
        {
          "cells_hi": [
            "खंड-ब (प्र. 6): किसलय दीर्घ / व्याख्या",
            "2 प्रश्नों (सप्रसंग व्याख्या / सारांश) में से कोई 1",
            "1 × 5 = 5 अंक | 20 मिनट (+15 मिनट पुनरीक्षण)"
          ],
          "cells_en": [
            "Sec-B (Q6): Kislay Long (5M)",
            "Any 1 of 2 (Verse explanation / summary)",
            "1 × 5 = 5M | 20 mins (+15m review)"
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा हॉल में 95+ अंक लाने के 5 गोल्डन नियम\n1. **OMR में केवल 50 गोले ही भरें:** यदि आपने 50 से अधिक गोले भर दिए, तो बोर्ड कंप्यूटर केवल **शुरू के 50 उत्तरों** की ही जाँच करेगा। पहले वही 50 प्रश्न चुनें जिन पर आपको 100% विश्वास हो!\n2. **काला या नीला बॉल पेन:** OMR गोले पूरी तरह गहरे भरें; व्हाइटनर या ब्लेड का प्रयोग कदापि न करें।\n3. **हैंडराइटिंग व अनुच्छेद स्पष्टता:** खंड-ब में प्रत्येक प्रश्न के बाद दो पंक्तियाँ खाली छोड़ें और प्रश्न संख्या स्पष्ट रूप से बाईं ओर लिखें।\n4. **अहिन्दी विशेष वर्तनी जाँच:** अंतिम 15 मिनट में **कवयित्री, शृंगार, उज्ज्वल, आशीर्वाद, प्रधानाध्यापक, सविनय** और पूर्णविराम (`।`) की जाँच अवश्य करें।\n5. **कोई प्रश्न खाली न छोड़ें:** सही विकल्प चुनकर सभी 6 प्रश्न खंड समय के भीतर पूरे करें।",
    "concept_md_en": "### 5 Golden Exam-Hall Rules for 95+ Marks\n1. **Bubble exactly 50 OMR answers** (BSEB evaluates only the first 50 attempted if you exceed 50).\n2. Use blue/black ballpoint pen cleanly — never use whitener or blades on OMR.\n3. Leave 2 blank lines between Section-B answers and number every question neatly.\n4. Use the final 15 minutes to check key spellings and Hindi full stops (`।`).\n5. Never leave any compulsory block unanswered.",
    "exam_tip_hi": "OMR में **50 से अधिक प्रश्न हल करने की भूल कभी न करें** — पहले 100 प्रश्न पढ़कर अपने सबसे पक्के 50 प्रश्नों पर छोटा निशान लगाएँ और फिर सावधानी से गोले भरें।",
    "exam_tip_en": "Never shade more than 50 OMR bubbles — shortlist your 50 most confident questions first before bubbling.",
    "glossary_terms": [
      {
        "term_hi": "पुनरीक्षण",
        "term_en": "Final Revision / Review",
        "pronunciation_hi": "पु-न-री-क्षण",
        "definition_hi": "उत्तर-पुस्तिका जमा करने से पहले अंतिम 15 मिनट में वर्तनी व छूटे प्रश्नों की जाँच।",
        "definition_en": "Checking spelling, question numbers, and completeness in the final 15 minutes."
      },
      {
        "term_hi": "ओएमआर पत्रक",
        "term_en": "OMR Answer Sheet",
        "pronunciation_hi": "ओ-ए-म-आर प-त्रक",
        "definition_hi": "वस्तुनिष्ठ (MCQ) प्रश्नों के गोले भरने वाला विशेष उत्तर-पत्रक।",
        "definition_en": "Optical Mark Recognition bubble sheet for Section-A MCQs."
      }
    ],
    "quick_check": {
      "q_hi": "यदि कोई छात्र OMR शीट में 50 के बजाय 60 गोले भर दे, तो बिहार बोर्ड में कितने उत्तरों का मूल्यांकन होता है?",
      "q_en": "If a student shades 60 bubbles instead of 50 on the BSEB OMR sheet, how many are evaluated?",
      "answer_hi": "केवल **प्रारंभ के 50 उत्तरों** का ही मूल्यांकन होता है (अंतिम 10 उत्तर नहीं गिने जाते)।",
      "answer_en": "Only the **first 50 attempted answers** are evaluated (the extra 10 are ignored)."
    }
  },
  {
    "id": "nhl9-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. संपूर्ण रचना अभ्यास — हल मॉडल अनौपचारिक पत्र, संवाद एवं सप्रसंग व्याख्या चेकलिस्ट",
    "heading_en": "5. Complete Composition Practice — Solved Informal Letter, Dialogue & Revision Checklist",
    "analogy_hi": "सिर्फ नियम पढ़ना काफी नहीं — आइए एक पूर्ण **अनौपचारिक पत्र (पिताजी को)** और एक **संवाद-लेखन** तथा **रचना अभ्यास तालिका** देखें ताकि आप परीक्षा में बिना हिचकिचाहट लिख सकें।",
    "analogy_en": "Rules come alive through real examples — study this complete personal letter, dialogue sample, and practice checklist to write confidently in the exam.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कक्षा 9 अहिन्दी रचना अभ्यास — मॉडल उत्तर चेकलिस्ट (खंड-ब: 50 अंक)",
      "title_en": "Class 9 Non-Hindi Composition Practice — Section-B Model Checklist",
      "caption_hi": "हर रचना प्रश्न में पूरे अंक दिलाने वाले अनिवार्य तत्व",
      "caption_en": "Must-have scoring elements for every Section-B question",
      "headers_hi": [
        "रचना कार्य",
        "अनिवार्य तत्व",
        "अंक कटने का सामान्य कारण (बचें)"
      ],
      "headers_en": [
        "Writing Task",
        "Mandatory Elements",
        "Common Mistake to Avoid"
      ],
      "rows": [
        {
          "cells_hi": [
            "अपठित गद्यांश (20M)",
            "सटीक 1–2 वाक्य उत्तर + 2–4 शब्द का शीर्षक",
            "पूरा पैराग्राफ ज्यों-का-त्यों नकल कर देना।"
          ],
          "cells_en": [
            "Unseen Passage (20M)",
            "Crisp 1–2 line answers + 2–4 word title",
            "Blindly copying entire paragraphs."
          ]
        },
        {
          "cells_hi": [
            "निबंध लेखन (10M)",
            "4–5 रेखांकित संकेत-बिंदु + सूक्ति + 200–250 शब्द",
            "बिना भूमिका या उपसंहार के एक ही पैराग्राफ लिखना।"
          ],
          "cells_en": [
            "Essay (10M)",
            "4–5 underlined headings + quote + 200–250 words",
            "Writing one unbroken paragraph without headings."
          ]
        },
        {
          "cells_hi": [
            "आवेदन-पत्र (5M)",
            "सेवा में + विषय + महाशय + सधन्यवाद + आज्ञाकारी छात्र",
            "\"विषय\" लिखना भूल जाना या वास्तविक नाम लिखना।"
          ],
          "cells_en": [
            "Application (5M)",
            "To + Subject + Salutation + Body + Obedient student",
            "Omitting Subject or writing real personal identity."
          ]
        },
        {
          "cells_hi": [
            "घरेलू पत्र (5M)",
            "परीक्षा भवन + दिनांक + पूज्य पिताजी + प्रणाम + प्रिय पुत्र",
            "घरेलू पत्र में गलती से \"विषय\" लिख देना।"
          ],
          "cells_en": [
            "Personal Letter (5M)",
            "Exam Hall + Date + Salutation + Body + Closing",
            "Mistakenly adding a formal Subject line."
          ]
        },
        {
          "cells_hi": [
            "संवाद लेखन (5M)",
            "दोनों पात्रों के 8–10 छोटे, स्वाभाविक व सार्थक संवाद",
            "केवल 2–3 लाइन लिखकर अधूरा छोड़ देना।"
          ],
          "cells_en": [
            "Dialogue (5M)",
            "8–10 lively, balanced exchanges between speakers",
            "Ending abruptly after 2–3 lines."
          ]
        },
        {
          "cells_hi": [
            "सप्रसंग व्याख्या (5M)",
            "संदर्भ (किसलय भाग-2 + पाठ + रचनाकार) + प्रसंग + व्याख्या + विशेष",
            "लेखक या पुस्तक का नाम गलत लिख देना।"
          ],
          "cells_en": [
            "Explanation (5M)",
            "Reference (Kislay-2 + Lesson + Author) + Context + Meaning + Note",
            "Getting author or book name wrong."
          ]
        }
      ]
    },
    "concept_md_hi": "### पूर्ण हल मॉडल 2: वार्षिक परीक्षा की तैयारी बताते हुए पिताजी को पत्र (5 अंक)\n> **परीक्षा भवन, बिहार**\n> दिनांक: 15 फरवरी 2026\n> **पूज्य पिताजी,**\n> सादर चरण-स्पर्श।\n> मैं यहाँ छात्रावास में सकुशल हूँ और आशा करता हूँ कि आप, माताजी एवं घर के सभी सदस्य स्वस्थ एवं प्रसन्न होंगे। आपको यह जानकर प्रसन्नता होगी कि मेरी कक्षा 9 की वार्षिक परीक्षा की तैयारी अत्यंत सुचारू रूप से चल रही है। मैंने अहिन्दी की पाठ्यपुस्तक **किसलय भाग-2** के सभी 22 पाठों, व्याकरण और निबंध का पूरा अभ्यास कर लिया है। मैं प्रतिदिन समय-सारणी के अनुसार स्वाध्याय कर रहा हूँ और मुझे विश्वास है कि इस वर्ष मैं विद्यालय में प्रथम स्थान प्राप्त करूँगा।\n> माताजी को मेरा सादर प्रणाम तथा छोटे भाई को स्नेह कहिएगा। शेष बातें घर आने पर।\n> **आपका प्रिय पुत्र,**\n> क. ख. ग.\n\n### पूर्ण हल मॉडल 3: परीक्षा की तैयारी पर दो मित्रों के बीच संवाद (5 अंक)\n- **रहीम:** नमस्ते अमन! वार्षिक परीक्षा बस दो सप्ताह दूर है, तुम्हारी तैयारी कैसी चल रही है?\n- **अमन:** नमस्ते रहीम! तैयारी अच्छी है। मैंने गणित और विज्ञान दोहरा लिया है, अब अहिन्दी का अभ्यास कर रहा हूँ।\n- **रहीम:** बहुत बढ़िया! अहिन्दी में किसलय भाग-2 के सभी कवियों के नाम और व्याकरण के समास-संधि ज़रूर पक्के कर लेना।\n- **अमन:** हाँ दोस्त, मैंने रोज़ 10 OMR प्रश्न और एक पत्र या निबंध लिखने का नियम बनाया है।\n- **रहीम:** यही सही तरीका है! चलो आज शाम हम दोनों मिलकर एक मॉडल पेपर हल करते हैं।\n- **अमन:** ज़रूर! मिलकर अभ्यास करने से हम दोनों के 90 से अधिक अंक आएँगे।",
    "concept_md_en": "### Solved Models: Informal Letter & Dialogue Writing\n- Study how the personal letter opens with **परीक्षा भवन + दिनांक**, uses warm respectful tone (**पूज्य पिताजी, सादर चरण-स्पर्श**), avoids a Subject line, and closes with **क. ख. ग.**\n- Study how the dialogue between **Rahim and Aman** flows naturally with clear punctuation and practical exam content.",
    "exam_tip_hi": "पत्र और संवाद में से उस विकल्प को चुनें जिसमें आपकी वर्तनी सबसे शुद्ध हो — सामान्यतः **आवेदन-पत्र** में निश्चित प्रारूप के कारण 5/5 अंक पाना सबसे सरल होता है।",
    "exam_tip_en": "Between letter and dialogue, **Formal Application** is usually the safest 5/5 choice because its fixed layout guarantees format marks.",
    "glossary_terms": [
      {
        "term_hi": "संवाद-लेखन",
        "term_en": "Dialogue Writing",
        "pronunciation_hi": "सं-वाद ले-खन",
        "definition_hi": "किसी विषय पर दो व्यक्तियों के बीच होने वाली स्वाभाविक बातचीत का लिखित रूप।",
        "definition_en": "A written natural conversation between two people on a given topic."
      },
      {
        "term_hi": "प्रशस्ति / अभिवादन",
        "term_en": "Salutation / Greeting",
        "pronunciation_hi": "अ-भि-वा-दन",
        "definition_hi": "पत्र के आरंभ में बड़ों को प्रणाम व छोटों को स्नेह व्यक्त करने वाला आदर-शब्द।",
        "definition_en": "Respectful opening greeting in a letter (e.g., Sadar Charan-Sparsh)."
      }
    ],
    "quick_check": {
      "q_hi": "छोटे भाई या बहन को पत्र लिखते समय अभिवादन में क्या लिखा जाता है?",
      "q_en": "What greeting is used when writing a personal letter to a younger brother or sister?",
      "answer_hi": "**\"प्रिय अनुज / प्रिय बहन, शुभाशीष (या मधुर स्नेह)\"** लिखा जाता है।",
      "answer_en": "**\"Priya Anuj / Priya Bahan, Shubhashish (or Madhur Sneh)\"**."
    }
  },
  {
    "id": "nhl9-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 अहिन्दी वार्षिक परीक्षा मॉडल पेपर प्रश्न बैंक (संपूर्ण रिवीजन)",
    "heading_en": "6. Bihar Board Class 9 Non-Hindi Annual Model Paper Bank (Full Syllabus Review)",
    "analogy_hi": "यहाँ संपूर्ण **कक्षा 9 अहिन्दी (कोड 106)** पाठ्यक्रम — किसलय भाग-2 (पाठ 1–22), व्याकरण और रचना — का महा-रिवीजन प्रश्न बैंक दिया गया है ताकि परीक्षा की सुबह 10 मिनट में पूरा सिलेबस दोहराया जा सके!",
    "analogy_en": "This grand revision bank spans the entire Class 9 Non-Hindi (Code 106) curriculum — Kislay Part-2 (Lessons 1–22), Grammar, and Composition — ideal for exam-morning recall!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 अहिन्दी (कोड 106) — संपूर्ण सिलेबस महा-रिवीजन बैंक",
      "title_en": "BSEB Class 9 Non-Hindi (Code 106) — Full Syllabus Grand Revision Bank",
      "caption_hi": "वार्षिक परीक्षा की सुबह 10-मिनट अंतिम रिवीजन तालिका",
      "caption_en": "10-minute exam-morning grand revision table",
      "headers_hi": [
        "खंड",
        "अति-महत्वपूर्ण मॉडल प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Section",
        "Must-Know Model Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "ब्लूप्रिंट (OMR)",
            "कक्षा 9 अहिन्दी (कोड 106) की मुख्य पाठ्यपुस्तक और पूर्णांक क्या हैं?",
            "पाठ्यपुस्तक: किसलय भाग-2 | पूर्णांक: 100 अंक (50 OMR + 50 विषयनिष्ठ)।"
          ],
          "cells_en": [
            "Blueprint",
            "Name the textbook and total marks for Class 9 Non-Hindi (106).",
            "Textbook: Kislay Part-2 | 100 Marks (50 OMR + 50 Subjective)."
          ]
        },
        {
          "cells_hi": [
            "रचना (गद्यांश)",
            "खंड-ब में अपठित गद्यांश कितने अंकों का पूछा जाता है?",
            "कुल 20 अंक (10 + 10 अंकों के दो अपठित गद्यांश)।"
          ],
          "cells_en": [
            "Passages",
            "How many marks do Unseen Passages carry in Section-B?",
            "20 Marks total (two passages of 10 marks each)."
          ]
        },
        {
          "cells_hi": [
            "रचना (निबंध)",
            "10-अंकीय निबंध की आदर्श शब्द-सीमा और संरचना क्या है?",
            "200–250 शब्द तथा 4–5 संकेत-बिंदु (भूमिका से उपसंहार तक)।"
          ],
          "cells_en": [
            "Essay",
            "What is the ideal word limit and structure for a 10M essay?",
            "200–250 words structured under 4–5 sub-headings."
          ]
        },
        {
          "cells_hi": [
            "रचना (पत्र)",
            "औपचारिक आवेदन-पत्र और घरेलू पत्र में प्रमुख प्रारूप अंतर क्या है?",
            "आवेदन-पत्र में \"सेवा में\" और \"विषय\" अनिवार्य हैं; घरेलू पत्र में \"विषय\" नहीं लिखा जाता।"
          ],
          "cells_en": [
            "Letter",
            "Key layout difference between formal and personal letters?",
            "Formal applications require \"Seva mein\" & \"Subject\"; personal letters omit Subject."
          ]
        },
        {
          "cells_hi": [
            "किसलय संश्लेषण",
            "बिहार से जुड़े किसलय भाग-2 के 4 प्रमुख पाठ कौन-से हैं?",
            "वीर कुँवर सिंह (भोजपुर), गंगा स्तुति (विद्यापति-मधुबनी), शक्ति और क्षमा (दिनकर-बेगूसराय), आर्यभट (पटना) व नालंदा (हुएनत्सांग)।"
          ],
          "cells_en": [
            "Bihar Icons",
            "Name Bihar-linked icons in Kislay Part-2.",
            "Kunwar Singh (Bhojpur), Vidyapati (Madhubani), Dinkar (Begusarai), Aryabhata (Patna), Nalanda."
          ]
        },
        {
          "cells_hi": [
            "व्याकरण संश्लेषण",
            "OMR में 100 में से कितने प्रश्न हल करने की अनुमति होती है?",
            "केवल कोई 50 प्रश्न (50 से अधिक करने पर शुरू के 50 ही जाँचे जाते हैं)।"
          ],
          "cells_en": [
            "OMR Rule",
            "How many of the 100 OMR questions should be answered?",
            "Exactly any 50 questions (only the first 50 shaded are scored)."
          ]
        }
      ]
    },
    "concept_md_hi": "### वार्षिक परीक्षा से एक रात पहले का 5-बिंदु संकल्प\n1. **सभी 22 पाठों के रचनाकार-विधा तालिका** एक बार दोहराएँ (मानव बनो -> शिवमंगल सिंह सुमन से यशस्विनी -> बेबी रानी तक)।\n2. **व्याकरण की 6 कुंजियाँ** दोहराएँ: उच्चारण स्थान, संधि, समास, कारक, उपसर्ग-प्रत्यय और वाक्य-शुद्धि।\n3. **एक आवेदन-पत्र और एक घरेलू पत्र** का प्रारूप मन में चित्रित कर लें।\n4. **समय का महत्व** और **पर्यावरण संरक्षण** निबंध के संकेत-बिंदु याद रखें।\n5. **प्रवेश-पत्र, दो नीले/काले बॉल पेन और शांत आत्मविश्वास** के साथ परीक्षा हॉल पहुँचें — आपकी विजय निश्चित है!",
    "concept_md_en": "### Eve-of-Exam 5-Point Checklist\n1. Revise the author-genre table of all 22 *Kislay Part-2* lessons.\n2. Brush up the 6 grammar pillars (articulation, Sandhi, Samas, Karaka, affixes, sentence correction).\n3. Visualize both formal and personal letter templates.\n4. Review sub-headings for *Samay Ka Mahatva* and *Paryavaran Sanrakshan*.\n5. Carry your admit card, two reliable ballpoint pens, and calm confidence!",
    "exam_tip_hi": "सप्रसंग व्याख्या (5 अंक) में यदि कवि का नाम याद न आ रहा हो तो गलत नाम न लिखें — पाठ का सही नाम और **किसलय भाग-2** लिखकर भावार्थ स्पष्ट करें, फिर भी 4 अंक मिल जाते हैं।",
    "exam_tip_en": "Never guess a wrong poet’s name in *Saprasang Vyakhya*; always confirm *Kislay Part-2* + lesson title + accurate meaning.",
    "glossary_terms": [
      {
        "term_hi": "ब्लूप्रिंट",
        "term_en": "Exam Paper Blueprint",
        "pronunciation_hi": "ब्लू-प्रिं-ट",
        "definition_hi": "प्रश्न-पत्र के खंडों, प्रश्न संख्या और अंक विभाजन की आधिकारिक रूपरेखा।",
        "definition_en": "Official structural map of exam sections, question counts, and marks."
      },
      {
        "term_hi": "विषयनिष्ठ",
        "term_en": "Subjective / Descriptive",
        "pronunciation_hi": "वि-षय-निष्-ठ",
        "definition_hi": "लिखित उत्तर वाले प्रश्न (गद्यांश, निबंध, पत्र, लघु व दीर्घ उत्तरीय)।",
        "definition_en": "Written descriptive section covering passages, essays, letters, and textbook answers."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड कक्षा 9 अहिन्दी (कोड 106) की वार्षिक परीक्षा में कुल कितना समय मिलता है?",
      "q_en": "What is the total duration of the BSEB Class 9 Non-Hindi (Code 106) annual exam?",
      "answer_hi": "**3 घंटे 15 मिनट** (जिसमें प्रारंभ के 15 मिनट प्रश्न-पत्र पढ़ने के लिए दिए जाते हैं)।",
      "answer_en": "**3 hours 15 minutes** (including 15 minutes of reading time)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कोड 106 पेपर संरचना",
      "fact_hi": "पूर्णांक: 100 अंक | खंड-अ: 50 OMR (100 में से 50) | खंड-ब: 50 विषयनिष्ठ | समय: 3 घंटे 15 मिनट।",
      "fact_en": "Total: 100M | Sec-A: 50 OMR (any 50 of 100) | Sec-B: 50 Written | Time: 3h 15m."
    },
    {
      "tag": "खंड-ब अंक विभाजन (50M)",
      "fact_hi": "अपठित गद्यांश (20M) + निबंध (10M) + पत्र/संवाद (5M) + किसलय 2M (10M) + किसलय 5M (5M)।",
      "fact_en": "Passages (20M) + Essay (10M) + Letter/Dialogue (5M) + Kislay 2M (10M) + Kislay 5M (5M)."
    },
    {
      "tag": "पत्र-लेखन नियम",
      "fact_hi": "औपचारिक आवेदन में \"सेवा में\" व \"विषय\" अनिवार्य | अनौपचारिक पत्र में \"परीक्षा भवन\", \"विषय\" नहीं, नाम: \"क.ख.ग.\"।",
      "fact_en": "Formal needs \"Seva mein\" & Subject; personal uses \"Pariksha Bhavan\", no Subject, name \"K.Kh.G.\"."
    },
    {
      "tag": "निबंध व गद्यांश सूत्र",
      "fact_hi": "निबंध: 200–250 शब्द, 4–5 संकेत-बिंदु (भूमिका से उपसंहार) | गद्यांश शीर्षक: 2–4 शब्द।",
      "fact_en": "Essay: 200–250 words, 4–5 headings | Passage title: crisp 2–4 words."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र पिताजी या मित्र को लिखे अनौपचारिक पत्र में भी \"विषय\" लिख देते हैं।",
      "mistake_en": "Students add a formal \"Subject\" line to personal letters to parents/friends.",
      "fix_hi": "**\"विषय\" केवल औपचारिक आवेदन-पत्र** (प्रधानाध्यापक/अधिकारी) में लिखा जाता है, घरेलू पत्र में नहीं।",
      "fix_en": "Use **Subject (विषय)** strictly in **formal applications**, never in personal letters."
    },
    {
      "mistake_hi": "OMR में 50 से अधिक गोले भर देना या निबंध बिना संकेत-बिंदु के लिखना।",
      "mistake_en": "Bubbling over 50 OMR items or writing an essay without sub-headings.",
      "fix_hi": "OMR में ठीक **50 गोले** भरें और निबंध में **4–5 स्पष्ट रेखांकित संकेत-बिंदु** अवश्य दें।",
      "fix_en": "Shade exactly **50 OMR items** and structure every essay with **4–5 underlined sub-headings**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रधानाध्यापक को शुल्क-माफी / अवकाश हेतु आवेदन-पत्र एवं पिताजी को पत्र",
      "topic_en": "Fee-Concession/Leave Application & Personal Letter to Father",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "10-अंकीय निबंध (समय का महत्व, पर्यावरण संरक्षण, अनुशासन)",
      "topic_en": "10-Mark Essays (Time, Environment, Discipline)",
      "years": [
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
  'bseb-9-sil-nhi-ch10',
  3,
  'छात्र अपठित गद्यांश के सटीक उत्तर व शीर्षक लिख सकेंगे, औपचारिक-अनौपचारिक पत्र व संवाद का शुद्ध प्रारूप तैयार करेंगे, 10-अंकीय निबंध लिखेंगे और 100-अंकीय पेपर समय-सीमा में पूरा कर सकेंगे।',
  'Students will solve unseen passages accurately, draft error-free formal/informal letters and dialogues, compose 10-mark essays, and execute the 100-mark paper on time.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अपठित गद्यांश 5-चरणीय अभ्यास एवं शीर्षक-निर्धारण कार्यशाला",
    "phase_en": "Unseen Passage 5-Step Drill & Title-Selection Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर एक संक्षिप्त गद्यांश लिखकर छात्रों से पहले प्रश्न पढ़वाएँ, फिर पेंसिल से उत्तर खोजवाकर 2–4 शब्दों में शीर्षक चुनने का अभ्यास कराएँ।",
    "teacher_action_en": "Present a short passage on the board, practice scanning questions first, and craft crisp 2–4 word titles together.",
    "student_check_hi": "तीन छात्रों से अलग-अलग शीर्षक सुनकर सबसे उपयुक्त संक्षिप्त शीर्षक का चयन कराएँ।",
    "student_check_en": "Compare titles from three students to highlight why concise titles score best."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आवेदन-पत्र, घरेलू पत्र एवं संवाद-लेखन का प्रारूप अभ्यास",
    "phase_en": "Formal Application, Informal Letter & Dialogue Format Practice",
    "teacher_action_hi": "ब्लैकबोर्ड को दो भागों में बाँटकर बाएँ ओर प्रधानाध्यापक को आवेदन-पत्र (विषय सहित) और दाएँ ओर पिताजी को पत्र (बिना विषय, परीक्षा भवन व क.ख.ग.) का प्रारूप लिखवाएँ।",
    "teacher_action_en": "Split the board to contrast Formal Application (with Subject) and Personal Letter (without Subject, using K.Kh.G.).",
    "student_check_hi": "हर छात्र की कॉपी में \"सेवा में\", \"विषय\" और \"परीक्षा भवन\" की सही स्थिति जाँचें।",
    "student_check_en": "Spot-check exact placement of format elements in every student’s notebook."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "10-अंकीय निबंध रूपरेखा एवं 100-अंकीय वार्षिक पेपर रणनीति",
    "phase_en": "10-Mark Essay Outlining & 100-Mark Exam Strategy",
    "teacher_action_hi": "\"समय का महत्व\" और \"पर्यावरण संरक्षण\" के 5 संकेत-बिंदु ब्लैकबोर्ड पर बनवाएँ। अंत में 100-अंकीय पेपर ब्लूप्रिंट (50 OMR + 50 विषयनिष्ठ) और 3 घंटे 15 मिनट के समय-प्रबंधन की रणनीति समझाएँ।",
    "teacher_action_en": "Outline 5 sub-headings for top essays and walk through the 100-mark paper blueprint and time budget.",
    "student_check_hi": "छात्रों से पूछें: OMR में अधिकतम कितने गोले भरने हैं और खंड-ब के चारों भागों के अंक कितने हैं?",
    "student_check_en": "Verify students know the exact 50-bubble OMR cap and Section-B mark breakdown."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — अहिन्दी रचना एवं 100-अंकीय ब्लूप्रिंट",
    "heading_en": "Blackboard Master Box — Composition & 100-Mark Blueprint",
    "points_hi": [
      "BSEB कक्षा 9 अहिन्दी (कोड 106): 100 अंक = 50 OMR (100 में से 50) + 50 विषयनिष्ठ | समय: 3h 15m",
      "खंड-ब: अपठित गद्यांश (20M) + निबंध (10M) + पत्र/संवाद (5M) + किसलय 2M (10M) + 5M (5M)",
      "आवेदन-पत्र: सेवा में -> प्रधानाध्यापक -> विषय (अनिवार्य) -> महाशय -> आपका आज्ञाकारी छात्र (क.ख.ग.)",
      "निबंध (10M): 200–250 शब्द + 4–5 रेखांकित संकेत-बिंदु (1. भूमिका ... 5. उपसंहार) + सूक्ति"
    ],
    "points_en": [
      "BSEB Class 9 Non-Hindi (106): 100M = 50 OMR (any 50 of 100) + 50 Written | 3h 15m",
      "Sec-B: Passages (20M) + Essay (10M) + Letter/Dialogue (5M) + Kislay 2M (10M) + 5M (5M)",
      "Formal Application: To -> Principal -> Subject (mandatory) -> Salutation -> Sign-off (K.Kh.G.)",
      "Essay (10M): 200–250 words + 4–5 underlined headings + opening quote"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "5-मिनट \"संकेत-बिंदु निर्माण\" टीम चुनौती",
    "title_en": "5-Minute Essay Sub-Heading Builder Challenge",
    "materials_hi": "केवल चॉक, ब्लैकबोर्ड और छात्र-समूह",
    "materials_en": "Chalkboard and student groups only",
    "steps_hi": "शिक्षक एक निबंध विषय दें (जैसे \"पर्यावरण संरक्षण\" या \"मेरा प्रिय पर्व\")। प्रत्येक समूह 3 मिनट में 5 आकर्षक संकेत-बिंदु और एक उपयुक्त सूक्ति तैयार कर बोर्ड पर प्रस्तुत करे।",
    "steps_en": "Assign an essay topic; each group builds 5 strong sub-headings and one opening quote within 3 minutes and presents them."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "प्रधानाध्यापक को 2 दिन के अवकाश हेतु आवेदन-पत्र शुद्ध प्रारूप में कॉपी में लिखें।",
    "task_en": "Write a 2-day leave application to the Principal in exact formal format."
  },
  {
    "level": "BOARD",
    "task_hi": "\"समय का महत्व\" या \"पर्यावरण संरक्षण\" विषय पर 5 संकेत-बिंदुओं सहित 220 शब्दों का निबंध लिखें।",
    "task_en": "Write a 220-word essay with 5 headings on either Value of Time or Environment Protection."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "अपनी वार्षिक परीक्षा की तैयारी बताते हुए पिताजी को पत्र तथा परीक्षा की तैयारी पर दो मित्रों का संवाद लिखें।",
    "task_en": "Draft both a personal letter to your father on exam prep and an 8-line dialogue between two friends."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि OMR में 100 में से 70–80 गोले भरने से सही उत्तर अपने-आप चुन लिए जाएँगे।",
    "misconception_en": "Students think shading 70–80 OMR bubbles lets the scanner pick their best 50.",
    "correction_hi": "कड़ी चेतावनी दें: बिहार बोर्ड का OMR स्कैनर केवल **प्रथम 50 भरे गए उत्तरों** की ही जाँच करता है; 51वें से आगे के सही उत्तर भी शून्य गिने जाते हैं।",
    "correction_en": "Warn firmly: BSEB’s OMR scanner evaluates ONLY the **first 50 shaded responses** sequentially; extras are ignored."
  },
  {
    "misconception_hi": "छात्र परीक्षा में लिखे पत्र में अपना असली नाम, गाँव और रोल नंबर लिख देते हैं।",
    "misconception_en": "Students write their real name, village, and roll number inside exam letters.",
    "correction_hi": "स्पष्ट सिखाएँ कि गोपनीयता नियम के तहत सदैव **\"परीक्षा भवन\"** और **\"क. ख. ग.\"** का प्रयोग करना चाहिए।",
    "correction_en": "Teach clearly that under exam anonymity rules, always write **\"परीक्षा भवन\"** and **\"क. ख. ग.\"**."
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
    '10000026-0010-4000-8000-000000000001', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'वार्षिक ब्लूप्रिंट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'BSEB कक्षा 9 अहिन्दी (कोड 106) का 100-अंकीय ब्लूप्रिंट और समय-सीमा दोहराएँ।',
    'Review the 100-mark blueprint and timing of BSEB Class 9 Non-Hindi (Code 106).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कक्षा 9 अहिन्दी (कोड 106) — कुल अंक, समय, खंड-अ (OMR) व खंड-ब के 5 भागों का अंक विभाजन बताएँ।",
  "front_en": "Class 9 Non-Hindi (Code 106) — Total marks, time, Sec-A OMR, and Sec-B breakdown.",
  "back_hi": "कुल 100 अंक (3 घंटे 15 मिनट) · खंड-अ: 50 OMR (100 में से 50) · खंड-ब (50M): अपठित गद्यांश (20) + निबंध (10) + पत्र/संवाद (5) + किसलय 2M (10) + किसलय 5M (5)।",
  "back_en": "100 Marks (3h 15m) · Sec-A: 50 OMR · Sec-B (50M): Passages (20) + Essay (10) + Letter (5) + Kislay 2M (10) + 5M (5).",
  "pronunciation_hi": "वस्-तु-निष्-ठ · वि-षय-निष्-ठ · अ-प-ठित गद्-यां-श",
  "mnemonic_hi": "ट्रिक: खंड-ब = 20 + 10 + 5 + 10 + 5 = 50 अंक!",
  "mnemonic_en": "Tip: Section-B = 20 + 10 + 5 + 10 + 5 = 50 Marks!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000002', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'पत्र व निबंध फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Model',
    'औपचारिक-अनौपचारिक पत्र का अंतर और 10-अंकीय निबंध के अनिवार्य नियम याद करें।',
    'Recall formal vs. informal letter rules and 10-mark essay structure.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "औपचारिक बनाम अनौपचारिक पत्र का अंतर तथा 10-अंकीय निबंध के मुख्य नियम बताएँ।",
  "front_en": "Formal vs. personal letter differences + key rules for 10M essays.",
  "back_hi": "औपचारिक (प्रधानाध्यापक): सेवा में + विषय (अनिवार्य) + आज्ञाकारी छात्र · अनौपचारिक (पिताजी): परीक्षा भवन + पूज्य पिताजी (विषय नहीं) + क.ख.ग. · निबंध: 200–250 शब्द, 4–5 संकेत-बिंदु।",
  "back_en": "Formal: To + Subject (must) + Obedient student · Personal: Exam Hall + No Subject + K.Kh.G. · Essay: 200–250 words, 4–5 headings.",
  "pronunciation_hi": "औ-प-चा-रिक · अ-नौ-प-चा-रिक · सं-केत बिं-दु",
  "mnemonic_hi": "ट्रिक: आवेदन में विषय हाँ, घरेलू पत्र में विषय ना!",
  "mnemonic_en": "Tip: Subject YES in formal applications, NO in personal letters!"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000003', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'ब्लूप्रिंट मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Model',
    'खंड-ब के प्रत्येक रचना/पाठ्यपुस्तक भाग को उसके सही अंकभार से मिलाएँ:',
    'Match each Section-B component with its exact mark allocation:',
    NULL, NULL,
    'गद्यांश (20), निबंध (10), पत्र/संवाद (5) और किसलय लघु उत्तरीय (10) के अंक मिलाएँ।', 'Pair unseen passages, essay, letter/dialogue, and short answers with their marks.',
    'अपठित गद्यांश = 20 अंक, निबंध = 10 अंक, पत्र/संवाद = 5 अंक, OMR वस्तुनिष्ठ = 50 अंक।', 'All four mark allocations match the official BSEB blueprint.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "परीक्षा खंडों को उनके सही अंकों से मिलाएँ",
  "instruction_en": "Match exam components with their exact marks",
  "pairs": [
    {
      "id": "n10-m1",
      "left_hi": "खंड-अ: वस्तुनिष्ठ (OMR)",
      "left_en": "Sec-A: Objective OMR",
      "right_hi": "50 अंक (100 में से कोई 50)",
      "right_en": "50 Marks (any 50 of 100)"
    },
    {
      "id": "n10-m2",
      "left_hi": "दो अपठित गद्यांश",
      "left_en": "Two Unseen Passages",
      "right_hi": "20 अंक (10 + 10)",
      "right_en": "20 Marks (10 + 10)"
    },
    {
      "id": "n10-m3",
      "left_hi": "निबंध लेखन (संकेत-बिंदु सहित)",
      "left_en": "Essay Writing",
      "right_hi": "10 अंक (200–250 शब्द)",
      "right_en": "10 Marks (200–250 words)"
    },
    {
      "id": "n10-m4",
      "left_hi": "पत्र अथवा संवाद लेखन",
      "left_en": "Letter or Dialogue Writing",
      "right_hi": "5 अंक",
      "right_en": "5 Marks"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000004', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'आवेदन वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Model',
    'आवेदन-पत्र के आरंभ का मानक शिष्ट वाक्य सही क्रम में सजाएँ:',
    'Arrange the standard polite opening sentence of a formal Hindi application:',
    NULL, NULL,
    '"सविनय निवेदन" से शुरू करें और "छात्र हूँ" पर समाप्त करें।', 'Start with "सविनय निवेदन" and finish with "छात्र हूँ".',
    'सही वाक्य: "सविनय निवेदन है कि मैं कक्षा नौ का नियमित छात्र हूँ"।', 'Exact sentence: "सविनय निवेदन है कि मैं कक्षा नौ का नियमित छात्र हूँ".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आवेदन-पत्र की मानक प्रारंभिक पंक्ति बनाएँ",
  "prompt_en": "Assemble the standard opening line of an application",
  "grammar_formula": "शिष्ट आरंभ (सविनय निवेदन है कि) + कर्ता (मैं) + परिचय (कक्षा नौ का नियमित छात्र) + क्रिया",
  "tokens": [
    "सविनय",
    "निवेदन",
    "है",
    "कि",
    "मैं",
    "कक्षा",
    "नौ",
    "का",
    "नियमित",
    "छात्र",
    "हूँ"
  ],
  "distractors": [
    "आदेश",
    "नहीं"
  ],
  "correct_sentence": "सविनय निवेदन है कि मैं कक्षा नौ का नियमित छात्र हूँ",
  "pronunciation_hi": "स-वि-नय नि-वे-दन है कि मैं क-क्षा नौ का नि-य-मित छा-त्र हूँ"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000005', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'निबंध सूक्ति संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Model',
    'पर्यावरण व अनुशासन निबंध में उपयोगी शुद्ध वाक्य सही क्रम में जोड़ें:',
    'Arrange the impactful closing sentence suitable for a Hindi essay:',
    NULL, NULL,
    '"समय और" से शुरू करें और "कुंजी है" पर समाप्त करें।', 'Start with "समय और" and end with "कुंजी है".',
    'सही वाक्य: "समय और अनुशासन का पालन ही विद्यार्थी की सफलता की कुंजी है"।', 'Exact sentence: "समय और अनुशासन का पालन ही विद्यार्थी की सफलता की कुंजी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "निबंध के उपसंहार का प्रभावशाली वाक्य बनाएँ",
  "prompt_en": "Assemble a strong concluding sentence for a board essay",
  "grammar_formula": "संयुक्त पद (समय और अनुशासन का पालन ही) + पूरक (विद्यार्थी की सफलता की कुंजी है)",
  "tokens": [
    "समय",
    "और",
    "अनुशासन",
    "का",
    "पालन",
    "ही",
    "विद्यार्थी",
    "की",
    "सफलता",
    "की",
    "कुंजी",
    "है"
  ],
  "distractors": [
    "आलस्य",
    "हार"
  ],
  "correct_sentence": "समय और अनुशासन का पालन ही विद्यार्थी की सफलता की कुंजी है",
  "pronunciation_hi": "स-मय औ-र अ-नु-शा-सन का पा-लन ही विद्-यार्-थी की स-फ-ल-ता की कुं-जी है"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000006', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'पत्र प्रारूप मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Model',
    'प्रधानाध्यापक को अवकाश हेतु आवेदन-पत्र (5 अंक) लिखते समय किस प्रारूप को पूरे 5/5 अंक मिलेंगे?',
    'Which layout earns full 5/5 marks when writing a leave application to the Principal?',
    NULL, NULL,
    'वह प्रारूप चुनें जिसमें "सेवा में", "विषय", "महाशय", "सधन्यवाद" और "क.ख.ग." सभी सही क्रम में हों।', 'Select the layout containing "Seva mein", mandatory "Subject", polite body, and "K.Kh.G." sign-off.',
    'औपचारिक आवेदन-पत्र में "सेवा में", प्रधानाध्यापक संबोधन, 1-पंक्ति का स्पष्ट "विषय", "महाशय" सहित विनम्र निवेदन और "आपका आज्ञाकारी छात्र (क.ख.ग.)" पूरे 5/5 अंक दिलाते हैं।', 'Complete formal layout including To, Principal, Subject, polite body, and anonymous sign-off earns 5/5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB रचना जाँच: औपचारिक आवेदन-पत्र प्रारूप (5 अंक)",
  "scene_title_en": "BSEB Composition Check: Formal Application Format (5 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस आवेदन प्रारूप को पूरे 5/5 अंक देंगे?",
  "prompt_en": "Which application format earns full 5/5 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "सीधे \"पूज्य प्रधानाध्यापक जी, सादर प्रणाम\" लिखकर बिना \"विषय\" के छुट्टी माँग लेना और अंत में अपना असली फोन नंबर लिखना।",
      "label_en": "Opening with informal greeting, omitting Subject, and signing with your real phone number."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "\"सेवा में, श्रीमान् प्रधानाध्यापक महोदय\" -> स्पष्ट 1-पंक्ति का \"विषय\" -> \"महाशय, सविनय निवेदन है...\" -> सधन्यवाद -> \"आपका आज्ञाकारी छात्र, क.ख.ग., वर्ग-9, दिनांक\"।",
      "label_en": "\"To, The Principal\" -> crisp 1-line Subject -> polite \"Mahashay, Savinay nivedan...\" -> Thanking you -> \"Your obedient student, K.Kh.G., Class 9, Date\"."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "आवेदन को कहानी की तरह एक ही बड़े अनुच्छेद में लिख देना और न तो तिथि लिखना न ही हस्ताक्षर।",
      "label_en": "Writing the application as one big story paragraph with no date or closing."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "केवल \"मुझे कल छुट्टी चाहिए\" एक वाक्य लिखकर पृष्ठ खाली छोड़ देना।",
      "label_en": "Writing just a single sentence \"I want leave tomorrow\" and leaving the page blank."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000007', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'विषय कोड व पाठ्यपुस्तक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'बिहार बोर्ड कक्षा 9 अहिन्दी (द्वितीय भाषा — कोड 106) के लिए निर्धारित मुख्य पाठ्यपुस्तक का नाम क्या है?',
    'What is the official textbook prescribed for BSEB Class 9 Non-Hindi (Code 106)?',
    $json$[{"key":"A","text_hi":"किसलय भाग-2","text_en":"Kislay Part-2"},{"key":"B","text_hi":"गोधूलि भाग-2","text_en":"Godhuli Part-2"},{"key":"C","text_hi":"पीयूषम् भाग-2","text_en":"Piyusham Part-2"},{"key":"D","text_hi":"दिगंत भाग-1","text_en":"Digant Part-1"}]$json$::jsonb, 'A',
    'SCERT बिहार की 22 पाठों वाली पुस्तक जिसमें मानव बनो से समय का महत्व तक पाठ हैं।', 'The 22-lesson SCERT Bihar textbook spanning Manav Bano to Samay Ka Mahatva.',
    'बिहार बोर्ड कक्षा 9 अहिन्दी (कोड 106) की आधिकारिक पाठ्यपुस्तक "किसलय भाग-2" है।', '*Kislay Part-2* is the official textbook for Class 9 Non-Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000008', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'OMR मूल्यांकन नियम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'वार्षिक परीक्षा के खंड-अ (OMR) में 100 वस्तुनिष्ठ प्रश्नों में से छात्र को अधिकतम कितने प्रश्न हल करने होते हैं?',
    'Out of 100 objective questions in Section-A (OMR), how many should a student answer?',
    $json$[{"key":"A","text_hi":"100 प्रश्न","text_en":"100 questions"},{"key":"B","text_hi":"50 प्रश्न","text_en":"50 questions"},{"key":"C","text_hi":"25 प्रश्न","text_en":"25 questions"},{"key":"D","text_hi":"75 प्रश्न","text_en":"75 questions"}]$json$::jsonb, 'B',
    'खंड-अ का कुल अंकभार 50 अंक है (प्रत्येक प्रश्न 1 अंक)।', 'Section-A carries 50 marks total (1 mark each).',
    'छात्र को 100 में से कोई भी 50 प्रश्न हल करने होते हैं।', 'Students answer any 50 out of 100 MCQs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000009', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'पत्र-लेखन नियम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Model',
    'प्रधानाध्यापक को लिखे जाने वाले आवेदन-पत्र को किस श्रेणी का पत्र कहा जाता है?',
    'Which category does an application written to the school Principal belong to?',
    $json$[{"key":"A","text_hi":"अनौपचारिक पत्र","text_en":"Informal letter"},{"key":"B","text_hi":"पारिवारिक पत्र","text_en":"Family letter"},{"key":"C","text_hi":"औपचारिक पत्र","text_en":"Formal letter"},{"key":"D","text_hi":"निमंत्रण पत्र","text_en":"Invitation letter"}]$json$::jsonb, 'C',
    'कार्यालयों और विद्यालय के प्रधानाध्यापक को नियमबद्ध प्रारूप में लिखा जाने वाला पत्र।', 'Structured official letter addressed to an institutional head.',
    'प्रधानाध्यापक को लिखा जाने वाला आवेदन-पत्र औपचारिक पत्र होता है।', 'An application to the Principal is a formal letter (*Aupcharik Patra*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000010', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'निबंध संरचना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    '10-अंकीय निबंध का अंतिम संकेत-बिंदु जिसमें संपूर्ण विचारों का निष्कर्ष लिखा जाता है, क्या कहलाता है?',
    'What is the final concluding sub-heading of a 10-mark Hindi essay called?',
    $json$[{"key":"A","text_hi":"प्रस्तावना","text_en":"Introduction"},{"key":"B","text_hi":"भूमिका","text_en":"Preface"},{"key":"C","text_hi":"अभिवादन","text_en":"Salutation"},{"key":"D","text_hi":"उपसंहार","text_en":"Conclusion (Upsanhar)"}]$json$::jsonb, 'D',
    'निबंध के अंत में सकारात्मक निचोड़ प्रस्तुत करने वाला शीर्षक।', 'Hindi term for the closing synthesis of an essay.',
    'निबंध का अंतिम निष्कर्ष अनुच्छेद "उपसंहार" कहलाता है।', 'The closing paragraph of a Hindi essay is titled "उपसंहार".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000011', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'अपठित गद्यांश अंकभार', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'वार्षिक परीक्षा के खंड-ब में दो अपठित गद्यांश मिलाकर कुल कितने अंकों के पूछे जाते हैं?',
    'How many total marks do the two unseen passages carry in Section-B?',
    $json$[{"key":"A","text_hi":"20 अंक (10 + 10)","text_en":"20 Marks (10 + 10)"},{"key":"B","text_hi":"5 अंक","text_en":"5 Marks"},{"key":"C","text_hi":"50 अंक","text_en":"50 Marks"},{"key":"D","text_hi":"8 अंक","text_en":"8 Marks"}]$json$::jsonb, 'A',
    'प्रत्येक गद्यांश में 2-2 अंकों के पाँच प्रश्न होते हैं (5×2 = 10; दो गद्यांश = ?)।', 'Each passage has 5 two-mark questions (10 marks each).',
    'खंड-ब में 10 + 10 = 20 अंकों के दो अपठित गद्यांश पूछे जाते हैं।', 'Two unseen passages carry 10 + 10 = 20 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000012', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'अनौपचारिक पत्र नियम', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Model',
    'पिताजी या मित्र को अनौपचारिक पत्र लिखते समय निम्नलिखित में से क्या नहीं लिखा जाता है?',
    'Which element is NOT included when writing an informal letter to one’s father or friend?',
    $json$[{"key":"A","text_hi":"दिनांक","text_en":"Date"},{"key":"B","text_hi":"विषय (Subject)","text_en":"Subject line (Vishay)"},{"key":"C","text_hi":"परीक्षा भवन","text_en":"Examination Hall"},{"key":"D","text_hi":"अभिवादन (सादर प्रणाम)","text_en":"Salutation"}]$json$::jsonb, 'B',
    'यह पंक्ति केवल प्रधानाध्यापक या सरकारी अधिकारी के आवेदन-पत्र में अनिवार्य होती है।', 'Mandatory only in formal applications to officials or principals.',
    'अनौपचारिक (घरेलू) पत्र में "विषय" नहीं लिखा जाता है।', 'Personal letters omit the formal Subject (*Vishay*) line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000013', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'अपठित गद्यांश शीर्षक', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'अपठित गद्यांश का आदर्श शीर्षक कैसा होना चाहिए?',
    'What makes an ideal title for an unseen passage?',
    $json$[{"key":"A","text_hi":"तीन लंबे वाक्यों का अनुच्छेद","text_en":"A paragraph of three long sentences"},{"key":"B","text_hi":"गद्यांश से बाहर का कोई काल्पनिक नाम","text_en":"An unrelated imaginary phrase"},{"key":"C","text_hi":"2 से 4 शब्दों में संक्षिप्त और केंद्रीय भाव पर आधारित","text_en":"Concise (2–4 words) reflecting the central theme"},{"key":"D","text_hi":"केवल एक संख्या या दिनांक","text_en":"Just a number or date"}]$json$::jsonb, 'C',
    'शीर्षक छोटा, आकर्षक और पूरे अनुच्छेद के सार को दर्शाने वाला हो।', 'Short, crisp, and anchored in the core topic.',
    'गद्यांश का आदर्श शीर्षक 2–4 शब्दों में संक्षिप्त और मुख्य विषय पर आधारित होता है।', 'An ideal title captures the central message in 2–4 words.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000014', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'गोपनीयता नियम', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Model',
    'बोर्ड परीक्षा में पत्र लिखते समय छात्र को अपने वास्तविक नाम और पते के स्थान पर क्या लिखना चाहिए?',
    'What should a student write instead of their real name and address in an exam letter?',
    $json$[{"key":"A","text_hi":"अपना पूरा आधार नंबर","text_en":"Full Aadhaar number"},{"key":"B","text_hi":"अपने गाँव और पिता का पूरा मोबाइल नंबर","text_en":"Village and mobile number"},{"key":"C","text_hi":"केवल रोल कोड","text_en":"Only roll code"},{"key":"D","text_hi":"\"परीक्षा भवन\" तथा नाम के स्थान पर \"क. ख. ग.\"","text_en":"\"Pariksha Bhavan\" and \"K. Kh. G.\" for name"}]$json$::jsonb, 'D',
    'परीक्षा की गोपनीयता बनाए रखने का मानक हिंदी नियम।', 'Standard anonymity convention for BSEB written letters.',
    'परीक्षा में वास्तविक पहचान छिपाने हेतु "परीक्षा भवन" और "क. ख. ग." लिखा जाता है।', 'Use "Pariksha Bhavan" and "K. Kh. G." to protect exam anonymity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000015', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'Exam Pool: समय अवधि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'बिहार बोर्ड कक्षा 9 अहिन्दी (100 अंक) की वार्षिक परीक्षा के लिए कुल कितना समय निर्धारित है?',
    'What is the official duration of the 100-mark BSEB Class 9 Non-Hindi exam?',
    $json$[{"key":"A","text_hi":"3 घंटे 15 मिनट","text_en":"3 hours 15 minutes"},{"key":"B","text_hi":"1 घंटा 30 मिनट","text_en":"1 hour 30 minutes"},{"key":"C","text_hi":"2 घंटे","text_en":"2 hours"},{"key":"D","text_hi":"4 घंटे 30 मिनट","text_en":"4 hours 30 minutes"}]$json$::jsonb, 'A',
    '3 घंटे लेखन के साथ 15 मिनट प्रश्न-पत्र पढ़ने का अतिरिक्त समय।', '3 hours writing plus 15 minutes cool-off reading time.',
    '100-अंकीय भाषा परीक्षा की कुल अवधि 3 घंटे 15 मिनट होती है।', 'Total exam duration is 3 hours 15 minutes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000016', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'Exam Pool: निबंध अंकभार', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'खंड-ब में संकेत-बिंदुओं के आधार पर निबंध लेखन (200–250 शब्द) कितने अंकों का होता है?',
    'How many marks does the structured 200–250 word essay carry in Section-B?',
    $json$[{"key":"A","text_hi":"2 अंक","text_en":"2 Marks"},{"key":"B","text_hi":"10 अंक","text_en":"10 Marks"},{"key":"C","text_hi":"25 अंक","text_en":"25 Marks"},{"key":"D","text_hi":"4 अंक","text_en":"4 Marks"}]$json$::jsonb, 'B',
    'गद्यांश (20M) के बाद खंड-ब का दूसरा सबसे बड़ा एकल प्रश्न।', 'Second largest single block in Section-B after unseen passages.',
    'निबंध लेखन 10 अंकों का पूछा जाता है।', 'Essay writing carries 10 marks in Section-B.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000017', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'Exam Pool: सप्रसंग व्याख्या अंग', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Exam Pool',
    'सप्रसंग व्याख्या (5 अंक) के "संदर्भ" भाग में किन तीन बातों का उल्लेख अनिवार्य है?',
    'Which three details are mandatory in the "Sandarbha" (Reference) of a 5-mark explanation?',
    $json$[{"key":"A","text_hi":"छात्र का नाम, स्कूल और जिला","text_en":"Student name, school, and district"},{"key":"B","text_hi":"केवल कठिन शब्दों की संख्या","text_en":"Only count of difficult words"},{"key":"C","text_hi":"पाठ्यपुस्तक का नाम, पाठ का नाम और रचनाकार का नाम","text_en":"Textbook name, lesson title, and author/poet name"},{"key":"D","text_hi":"केवल परीक्षा की तिथि","text_en":"Only the exam date"}]$json$::jsonb, 'C',
    '"प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक किसलय भाग-2 के पाठ ... से ली गई हैं, इसके कवि ... हैं।"', 'Recall the classic opening sentence citing book, lesson, and author.',
    'संदर्भ में पाठ्यपुस्तक (किसलय भाग-2), पाठ का नाम और लेखक/कवि का नाम अनिवार्य है।', 'Book title, lesson name, and author/poet name are mandatory in Sandarbha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000018', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'Exam Pool: OMR सावधानी', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Exam Pool',
    'यदि कोई परीक्षार्थी OMR शीट में 50 के बजाय 65 प्रश्नों के गोले भर दे, तो जाँच में क्या होगा?',
    'What happens if an examinee shades 65 OMR bubbles instead of 50?',
    $json$[{"key":"A","text_hi":"सभी 65 प्रश्नों के अंक जुड़ जाएँगे","text_en":"All 65 marks are added"},{"key":"B","text_hi":"सबसे अधिक सही वाले कोई 50 चुने जाएँगे","text_en":"Best 50 correct ones are picked"},{"key":"C","text_hi":"अंतिम 50 प्रश्नों की जाँच होगी","text_en":"Last 50 responses are graded"},{"key":"D","text_hi":"केवल प्रारंभ से गिने गए प्रथम 50 उत्तरों का ही मूल्यांकन होगा","text_en":"Only the first 50 shaded responses sequentially are evaluated"}]$json$::jsonb, 'D',
    'बिहार बोर्ड का आधिकारिक OMR मूल्यांकन नियम।', 'Official BSEB OMR scanning rule.',
    '50 से अधिक गोले भरने पर बोर्ड केवल शुरू के 50 उत्तरों का ही मूल्यांकन करता है।', 'BSEB evaluates strictly the first 50 shaded responses in order.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000019', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Model',
    'अपठित गद्यांश को हल करते समय किन दो महत्वपूर्ण सावधानियों का पालन करना चाहिए?',
    'State two essential precautions to follow while solving an unseen passage.',
    NULL, NULL,
    'पहले प्रश्न पढ़ना + सरल पूर्ण वाक्यों में सटीक उत्तर तथा 2–4 शब्दों में संक्षिप्त शीर्षक लिखना।', 'Mention reading questions first + concise own-sentence answers and a 2–4 word title.',
    NULL, NULL,
    'अपठित गद्यांश में पूरे अंक (20/20) पाने हेतु दो प्रमुख सावधानियाँ आवश्यक हैं:
1. **सटीक व संक्षिप्त उत्तर:** पहले प्रश्नों को पढ़कर गद्यांश में उत्तर पहचानें और पूरा अनुच्छेद नकल करने के बजाय सरल, शुद्ध 1–2 पूर्ण वाक्यों में सटीक उत्तर लिखें।
2. **उपयुक्त शीर्षक:** गद्यांश की पहली और अंतिम पंक्ति के मूल भाव के आधार पर **2 से 4 शब्दों का छोटा शीर्षक** चुनें।', 'Two essential rules for scoring full marks in unseen passages:
1. **Concise Answers:** Read questions first, locate exact ideas in the passage, and write crisp 1–2 sentence answers instead of copying whole paragraphs.
2. **Crisp Title:** Base the title on the opening/closing theme within **2 to 4 words**.',
    $json$[{"cue_hi":"पहले प्रश्न पढ़ें -> सटीक 1–2 वाक्य उत्तर लिखें","cue_en":"Questions first -> crisp 1–2 line answers"},{"cue_hi":"शीर्षक 2–4 शब्दों में केंद्रीय भाव पर आधारित हो","cue_en":"Title in 2–4 words reflecting central theme"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रश्न पहले पढ़ने व नकल से बचकर सटीक पूर्ण वाक्य लिखने का उल्लेख","criterion_en":"Scanning questions first and writing concise own sentences"},{"step_no":2,"marks":1,"criterion_hi":"2–4 शब्दों में केंद्रीय भाव आधारित उपयुक्त शीर्षक चुनने का नियम","criterion_en":"Rule for crafting a crisp 2–4 word title"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000026-0010-4000-8000-000000000020', 'bseb-9-sil-nhi', 'bseb-9-sil-nhi-ch10', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Model',
    'विद्यालय में शिक्षण-शुल्क माफी (निर्धन छात्र कोष से सहायता) हेतु अपने प्रधानाध्यापक को एक आदर्श औपचारिक आवेदन-पत्र लिखिए।',
    'Write an ideal formal application to your school Principal requesting tuition fee concession.',
    NULL, NULL,
    'चार स्पष्ट अंगों में लिखें: सेवा में व पता, विषय, महाशय सहित दो अनुच्छेद, तथा सधन्यवाद व आपका आज्ञाकारी छात्र (क.ख.ग.)।', 'Include all 4 formal parts: To/Address, Subject, 2-para polite body, and anonymous sign-off (K.Kh.G.).',
    NULL, NULL,
    '**सेवा में,**
श्रीमान् प्रधानाध्यापक महोदय,
उत्क्रमित उच्च विद्यालय, बिहार।

**विषय:** शिक्षण-शुल्क माफ करने के संबंध में आवेदन-पत्र।

**महाशय,**
सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 9 का एक नियमित एवं अनुशासित छात्र हूँ। मेरे पिताजी एक साधारण किसान हैं और परिवार की आर्थिक स्थिति अत्यंत कमज़ोर है, जिस कारण वे मेरा विद्यालय-शुल्क जमा करने में असमर्थ हैं। मैं पढ़ाई में अत्यंत परिश्रमी हूँ और विगत परीक्षा में प्रथम श्रेणी प्राप्त की थी।

अतः श्रीमान् से विनम्र प्रार्थना है कि मेरी पारिवारिक स्थिति पर सहानुभूतिपूर्वक विचार करते हुए मेरा शिक्षण-शुल्क माफ करने की कृपा करें। इस कृपा के लिए मैं सदैव आपका आभारी रहूँगा।

**सधन्यवाद।**
**आपका आज्ञाकारी छात्र,**
नाम: क. ख. ग. | वर्ग: 9 | क्रमांक: 15 | दिनांक: 12 फरवरी 2026।', '**To,**
The Principal,
Upgraded High School, Bihar.

**Subject:** Application for tuition fee concession.

**Respected Sir,**
With due respect, I beg to state that I am a regular and disciplined student of Class 9 in your school. My father is a modest farmer whose limited income makes it difficult to pay my school fees. I study diligently and secured First Division in my previous exam.

I therefore kindly request you to consider my family’s condition sympathetically and grant me a full tuition fee waiver. I shall remain deeply grateful for your kindness.

**Thanking you.**
**Your obedient student,**
Name: K. Kh. G. | Class: 9 | Roll No.: 15 | Date: 12 February 2026.',
    $json$[{"cue_hi":"प्रारंभ: सेवा में, श्रीमान् प्रधानाध्यापक महोदय","cue_en":"Opening: To, The Principal"},{"cue_hi":"विषय: शिक्षण-शुल्क माफ करने के संबंध में (अनिवार्य)","cue_en":"Subject: Crisp 1-line purpose"},{"cue_hi":"मुख्य भाग: आर्थिक स्थिति + पढ़ाई में निष्ठा + विनम्र प्रार्थना","cue_en":"Body: family condition + merit + polite request"},{"cue_hi":"समापन: सधन्यवाद + आपका आज्ञाकारी छात्र + क.ख.ग. + दिनांक","cue_en":"Closing: Thanking you + obedient student + K.Kh.G. + Date"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सही औपचारिक संबोधन (सेवा में, प्रधानाध्यापक महोदय व विद्यालय)","criterion_en":"Accurate formal addressee block"},{"step_no":2,"marks":1,"criterion_hi":"संक्षिप्त एवं स्पष्ट 1-पंक्ति का \"विषय\" लेखन","criterion_en":"Clear, concise 1-line Subject"},{"step_no":3,"marks":2,"criterion_hi":"महाशय सहित दो अनुच्छेदों में शिष्ट, शुद्ध एवं तर्कसंगत निवेदन","criterion_en":"Polite, error-free two-paragraph body"},{"step_no":4,"marks":1,"criterion_hi":"सधन्यवाद, आपका आज्ञाकारी छात्र, क.ख.ग., वर्ग व दिनांक का शुद्ध समापन","criterion_en":"Proper formal closing with anonymous K.Kh.G. & date"}]$json$::jsonb,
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
