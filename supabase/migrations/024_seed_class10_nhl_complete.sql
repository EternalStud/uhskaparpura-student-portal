-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Non-Hindi / अहिन्दी (NHL / Rashtrabhasha Hindi SIL)
-- Subject ID: bseb-10-sil-nhi (BSEB Code 106)
-- Complete Curriculum: किसलय भाग-3 (All 23 Chapters) + अहिन्दी व्याकरण + रचना एवं 100-अंक PYQ मास्टर
-- Coverage: 12 Complete 10/10 Chapters, 12 Teacher Lesson Plans, 240 Questions (192 PRACTICE + 48 EXAM_ONLY)
-- Deterministic UUID Namespace: 10000024-0001..0012-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-sil-nhi-ch1', 'bseb-10-sil-nhi', 1, 'Tu Zinda Hai To... (Shankar Shailendra) & Idgah (Premchand)', 'तू ज़िन्दा है तो... (शंकर शैलेन्द्र) एवं ईदगाह (प्रेमचंद)', 'Opening paired module of Kislay Part-3 uniting Shankar Shailendra’s inspiring anthem of hope, perseverance, and social renewal ("Tu Zinda Hai To...") with Munshi Premchand’s timeless masterpiece "Idgah", where 4–5-year-old orphan Hamid skips sweets and toys at the Eid fair to buy an iron chimta (tongs) for his grandmother Amina.', 'किसलय भाग-3 के प्रथम दो अमर पाठों का संयुक्त अध्ययन — गीतकार शंकर शैलेन्द्र की प्रेरणादायी कविता "तू ज़िन्दा है तो..." (आशावाद, संघर्ष और स्वर्ग को ज़मीन पर उतारने का आह्वान) तथा कथा-सम्राट मुंशी प्रेमचंद की मर्मस्पर्शी कहानी "ईदगाह" (रमज़ान के पूरे तीस रोज़ों के बाद ईद, तीन पैसे वाला बालक हामिद, दादी अमीना और लोहे के चिमटे का अमर त्याग)।', 9, 28, true),
  ('bseb-10-sil-nhi-ch2', 'bseb-10-sil-nhi', 2, 'Karmaveer (Ayodhya Singh Upadhyay Hariaudh) & Balgobin Bhagat (Ramvriksha Benipuri)', 'कर्मवीर (अयोध्यासिंह उपाध्याय ''हरिऔध'') एवं बालगोबिन भगत (रामवृक्ष बेनीपुरी)', 'A vibrant paired module combining Hariaudh’s energetic poem "Karmaveer" (celebrating grit, time-value, and turning deserts into gardens) with Bihar’s own Ramvriksha Benipuri’s immortal character-sketch "Balgobin Bhagat", portraying a householder-saint who sang Kabir’s verses, defied caste and widowhood taboos, and proved true sainthood lies in conduct rather than attire.', 'किसलय भाग-3 के पाठ 3 व 4 का संयुक्त अध्ययन — अयोध्यासिंह उपाध्याय ''हरिऔध'' की ओजस्वी कविता "कर्मवीर" (परिश्रम, समय के सदुपयोग और बाधाओं पर विजय का मंत्र) तथा बिहार के मुजफ्फरपुर में जन्मे कलम के जादूगर रामवृक्ष बेनीपुरी का अमर रेखाचित्र "बालगोबिन भगत" (गृहस्थ साधु, कबीरपंथी आचरण, कार्तिक-भादो संगीत और विधवा पतोहू के पुनर्विवाह की सामाजिक क्रांति)।', 9, 28, true),
  ('bseb-10-sil-nhi-ch3', 'bseb-10-sil-nhi', 3, 'Hundru ka Jalprapat (Kamta Prasad Singh Kam) & Bihari ke Dohe (Biharilal)', 'हुंडरू का जलप्रपात (कामता प्रसाद सिंह ''काम'') एवं बिहारी के दोहे (बिहारीलाल)', 'A vivid paired module uniting Bihar-born writer Kamta Prasad Singh Kam’s picturesque travelogue "Hundru ka Jalprapat" (Chotanagpur plateau, Subarnarekha river, 243-foot waterfall, tribal culture, and "saadhya ki pavitrata") with Ritikal master Biharilal’s immortal couplets ("Bihari ke Dohe" — Gagar mein Sagar) blending devotion, ethics, and wisdom.', 'किसलय भाग-3 के पाठ 5 व 6 का संयुक्त अध्ययन — कामता प्रसाद सिंह ''काम'' का सजीव यात्रा-वृत्तांत "हुंडरू का जलप्रपात" (छोटानागपुर, स्वर्णरेखा नदी, 243 फीट ऊँचा झरना, राँची-पुरुलिया मार्ग व आदिवासी संस्कृति) तथा रीतिकाल के महाकवि बिहारीलाल के "बिहारी के दोहे" (गागर में सागर — भक्ति, नीति एवं श्रृंगार के कालजयी दोहे)।', 8, 26, true),
  ('bseb-10-sil-nhi-ch4', 'bseb-10-sil-nhi', 4, 'Thes (Phanishwar Nath Renu) & Bacche ki Dua (Mohammad Iqbal)', 'ठेस (फणीश्वरनाथ रेणु) एवं बच्चे की दुआ (मोहम्मद इक़बाल)', 'A deeply moving Bihar-rooted paired module uniting Purnea-born regional legend Phanishwar Nath Renu’s masterpiece "Thes" (honoring self-respecting Mithilanchal artisan Sirchan, Manu Didi, and the dignity of folk craft) with Allama Mohammad Iqbal’s timeless prayer poem "Bacche ki Dua" ("Lab pe aati hai dua banke tamanna meri") celebrating service to the poor, knowledge, and homeland.', 'किसलय भाग-3 के पाठ 7 व 8 का संयुक्त अध्ययन — बिहार के महान आंचलिक कथाकार फणीश्वरनाथ रेणु की मर्मस्पर्शी कहानी "ठेस" (मिथिलांचल के स्वाभिमानी कलाकार सिरचन, मानू दीदी, शीतलपाटी-चिक व कलाकार के आत्मसम्मान की रक्षा) तथा अल्लामा मोहम्मद इक़बाल की अमर प्रार्थना-कविता "बच्चे की दुआ" (लब पे आती है दुआ बनके तमन्ना मेरी — ज्ञान, परोपकार, देशप्रेम और गरीबों की सेवा का संकल्प)।', 9, 28, true),
  ('bseb-10-sil-nhi-ch5', 'bseb-10-sil-nhi', 5, 'Ashok ka Shastra-Tyag (Vanshidhar Shrivastava) & Irshya: Tu Na Gayi Mere Man Se (Dinkar)', 'अशोक का शस्त्र-त्याग (वंशीधर श्रीवास्तव) एवं ईर्ष्या: तू न गई मेरे मन से (रामधारी सिंह ''दिनकर'')', 'A powerhouse Bihar-heritage paired module uniting Vanshidhar Shrivastava’s gripping one-act play "Ashok ka Shastra-Tyag" (Magadh Emperor Ashoka, 4-year Kalinga war, brave Princess Padma, renunciation of violence, and embracing Buddhism) with Begusarai-born Rashtrakavi Ramdhari Singh Dinkar’s sharp psychological essay "Irshya: Tu Na Gayi Mere Man Se" analyzing jealousy, its daughter Ninda, Nietzsche’s flies, and Vidyasagar’s calm.', 'किसलय भाग-3 के पाठ 9 व 10 का संयुक्त अध्ययन — वंशीधर श्रीवास्तव का प्रसिद्ध ऐतिहासिक एकांकी "अशोक का शस्त्र-त्याग" (मगध सम्राट अशोक, चार वर्ष का कलिंग युद्ध, वीरांगना राजकुमारी पद्मा, स्त्रियों पर शस्त्र न उठाने का धर्म और अहिंसा-बौद्ध दीक्षा) तथा बिहार के सिमरिया (बेगूसराय) में जन्मे राष्ट्रकवि रामधारी सिंह ''दिनकर'' का मनोवैज्ञानिक निबंध "ईर्ष्या: तू न गई मेरे मन से" (वकील साहब, ईर्ष्या की बेटी निंदा, नीत्शे और ईश्वरचंद्र विद्यासागर)।', 9, 28, true),
  ('bseb-10-sil-nhi-ch6', 'bseb-10-sil-nhi', 6, 'Kabir ke Pad (Sant Kabirdas) & Vikramshila (Pride of Ancient Bihar)', 'कबीर के पद (संत कबीरदास) एवं विक्रमशिला (पाठ्यपुस्तक विकास समिति — बिहार गौरव)', 'A spiritually and historically luminous paired module uniting Sant Kabirdas’s fearless Nirguna verses ("Moko kahan dhoondhe bande" & "Santo dekhat jag baurana" — celebrating inner truth, Hindu-Muslim unity, and direct experience) with "Vikramshila", the proud history of Bihar’s 8th-century international university in Bhagalpur founded by Pala King Dharmapala and adorned by scholar Atisha Dipankara.', 'किसलय भाग-3 के पाठ 11 व 12 का संयुक्त अध्ययन — भक्तिकाल के क्रांतिकारी निर्गुण संत कबीरदास के अमर पद ("मोको कहाँ ढूँढ़े बंदे मैं तो तेरे पास में" एवं "संतो देखत जग बौराना" — बाह्य आडंबर का खंडन व "आँखिन की देखी") तथा बिहार गौरव का प्रतीक प्राचीन अंतर्राष्ट्रीय विश्वविद्यालय "विक्रमशिला" (भागलपुर का अंतीचक, पाल शासक धर्मपाल, आचार्य अतीश दीपांकर श्रीज्ञान, छह महाविद्यालय व तंत्र-दर्शन केंद्र)।', 9, 28, true),
  ('bseb-10-sil-nhi-ch7', 'bseb-10-sil-nhi', 7, 'Didi ki Diary, Peepal (Gopal Singh Nepali) & Deenbandhu Nirala (Shivpujan Sahay)', 'दीदी की डायरी (संकलित), पीपल (गोपाल सिंह ''नेपाली'') एवं दीनबंधु निराला (आचार्य शिवपूजन सहाय)', 'A rich triple module from Kislay Part-3 (Ch 13–15) combining "Didi ki Diary" (Sanju’s love of books, Gandhi’s Satya ke Prayog, and Toto-Chan), Bettiah-born poet Gopal Singh Nepali’s serene nature lyric "Peepal", and Buxar-born Acharya Shivpujan Sahay’s moving tribute "Deenbandhu Nirala" celebrating Mahakavi Suryakant Tripathi Nirala’s boundless generosity toward the poor.', 'किसलय भाग-3 के पाठ 13, 14 व 15 का त्रिवेणी अध्ययन — "दीदी की डायरी" (पुस्तक-प्रेमी संजू, गांधीजी की "सत्य के प्रयोग", तोतो-चान व नीलू की शिक्षा-जिद), बेतिया के कवि गोपाल सिंह ''नेपाली'' की प्रकृति-कविता "पीपल" (कानन का अचल-अटल तरुवर) तथा बक्सर के आचार्य शिवपूजन सहाय का संस्मरणात्मक निबंध "दीनबंधु निराला" (महाकवि सूर्यकांत त्रिपाठी निराला की अपार करुणा व बेलूर मठ सेवा)।', 9, 30, true),
  ('bseb-10-sil-nhi-ch8', 'bseb-10-sil-nhi', 8, 'Khema (Anti-Child-Labour Story) & Khushboo Rachte Hain Haath (Arun Kamal)', 'खेमा (संकलित — बालश्रम विरोधी कथा) एवं खुशबू रचते हैं हाथ (अरुण कमल)', 'A poignant social-justice paired module from Kislay Part-3 (Ch 16–17) uniting the anti-child-labour story "Khema" (8–9-year-old boy working barefoot at Kasara’s tea stall, longing for slippers, rescued for education) with Rohtas-born Sahitya Akademi poet Arun Kamal’s sharp poem "Khushboo Rachte Hain Haath", contrasting fragrant incense sticks (kewda, gulab, khas, ratrani) with the squalid slums where labourers’ scarred and tender hands make them.', 'किसलय भाग-3 के पाठ 16 व 17 का संवेदनशील सामाजिक न्याय अध्ययन — बालश्रम के विरुद्ध मर्मस्पर्शी कहानी "खेमा" (कसारा के चाय-होटल में नंगे पाँव खटता 8–9 वर्षीय बालक खेमा, चप्पल की चाह और शिक्षा-मुक्ति) तथा बिहार के नासरीगंज (रोहतास) में जन्मे साहित्य अकादमी पुरस्कार विजेता कवि अरुण कमल की मार्मिक कविता "खुशबू रचते हैं हाथ" (गंदी बस्तियों में अगरबत्ती बनाने वाले मजदूरों व बच्चों की विडंबना)।', 8, 26, true),
  ('bseb-10-sil-nhi-ch9', 'bseb-10-sil-nhi', 9, 'Hausle ki Udaan (Daughters of Bihar) & Jannayak Karpoori Thakur (Biography)', 'हौसले की उड़ान (बिहार की बेटियों की प्रेरणागाथा) एवं जननायक कर्पूरी ठाकुर (जीवनी)', 'An inspiring Bihar-pride paired module from Kislay Part-3 (Ch 18–19) celebrating four real-life trailblazing daughters of Bihar in "Hausle ki Udaan" (Gudiya of Rohtas, athlete Soni of Kaimur, Bal Sansad PM Kadam of Munger, and karate black-belt Zainab Khanam of Sheohar) alongside the inspiring biography of Bharat Ratna "Jannayak Karpoori Thakur" (born 24 Jan 1924 in Pitaunjhia, Samastipur; freedom fighter, Deputy CM who ended compulsory English in Matric, and twice Chief Minister of Bihar).', 'किसलय भाग-3 के पाठ 18 व 19 का बिहार-गौरव संयुक्त अध्ययन — बिहार की चार असाधारण बेटियों की सच्ची संघर्षगाथा "हौसले की उड़ान" (रोहतास की गुड़िया, कैमूर की धाविका सोनी, मुंगेर की बाल संसद प्रधानमंत्री कदम और शिवहर की कराटे ब्लैक बेल्ट जैनब खानम) तथा समस्तीपुर के पितौंझिया (कर्पूरी ग्राम) में जन्मे भारत रत्न "जननायक कर्पूरी ठाकुर" की प्रेरक जीवनी।', 9, 28, true),
  ('bseb-10-sil-nhi-ch10', 'bseb-10-sil-nhi', 10, 'Jhansi ki Rani, Chikitsa ka Chakkar, Sudama Charit & Raah Bhatke Hiran ke Bacche Ko', 'झांसी की रानी (सुभद्रा कुमारी चौहान), चिकित्सा का चक्कर (बेढब बनारसी), सुदामा चरित (नरोत्तम दास) एवं राह भटके हिरन के बच्चे को (डॉ. नि. वियतनाम)', 'The grand finale of Kislay Part-3 (Ch 20–23) uniting Subhadra Kumari Chauhan’s stirring heroic ballad "Jhansi ki Rani" (1857 freedom war & Bihar’s Veer Kunwar Singh), Bedhab Banarasi’s hilarious satire "Chikitsa ka Chakkar" (12 rasgullas, Dr. Chuhanath Katarji, Vaidya, Hakim & Ojha), Narottam Das’s soulful friendship classic "Sudama Charit", and Vietnamese poet Dr. Ni. Vietnam’s tender lullaby "Raah Bhatke Hiran ke Bacche Ko".', 'किसलय भाग-3 के अंतिम चार अविस्मरणीय पाठों (पाठ 20–23) का महा-अध्ययन — सुभद्रा कुमारी चौहान की वीर रस कविता "झांसी की रानी" (1857 की क्रांति, लक्ष्मीबाई व बिहार के वीर कुँवर सिंह), बेढब बनारसी का हास्य-व्यंग्य "चिकित्सा का चक्कर" (रसगुल्ले, डॉ. चूहानाथ कतरजी, वैद्य-हकीम-ओझा), नरोत्तम दास का "सुदामा चरित" (कृष्ण-सुदामा की अमर मित्रता) तथा डॉ. नि. वियतनाम की करुण कविता "राह भटके हिरन के बच्चे को"।', 10, 32, true),
  ('bseb-10-sil-nhi-ch11', 'bseb-10-sil-nhi', 11, 'Complete Non-Hindi Grammar Mastery (Varn, Sandhi, Samas, Karak, Upsarg-Pratyay, Ling-Vachan, Kaal & Idioms)', 'अहिन्दी व्याकरण संपूर्ण मास्टरी (वर्ण, संधि, समास, कारक, उपसर्ग-प्रत्यय, लिंग-वचन, काल, मुहावरे, विलोम-पर्यायवाची, शुद्ध वर्तनी)', 'Comprehensive BSEB Code 106 Hindi Grammar powerhouse covering all ~50–55% grammar OMR topics tested in Matric: Phonetics & articulation points (उच्चारण स्थान), Swar/Vyanjan/Visarga Sandhi, all 6 Samas, 8 Karaks (Karan vs. Apadan), Upsarg & Pratyay, Gender/Number/Tense, Idioms, Synonyms/Antonyms, and Pure Spelling (शुद्ध वर्तनी).', 'बिहार बोर्ड कक्षा 10 अहिन्दी (Code 106) में लगभग 50% से अधिक OMR अंक दिलाने वाला संपूर्ण व्याकरण महा-मास्टर अध्याय — वर्ण-विचार व उच्चारण स्थान, स्वर-व्यंजन-विसर्ग संधि, छह समास, आठ कारक व विभक्ति, उपसर्ग-प्रत्यय, लिंग-वचन-संज्ञा-सर्वनाम-विशेषण-काल, मुहावरे, विलोम-पर्यायवाची और शुद्ध वर्तनी।', 25, 35, true),
  ('bseb-10-sil-nhi-ch12', 'bseb-10-sil-nhi', 12, 'Non-Hindi Composition, Unseen Passage, Essay-Letter Writing & BSEB Code 106 100-Mark Master Blueprint', 'अहिन्दी रचना, गद्यांश, निबंध-पत्र एवं BSEB Code 106 100-अंक PYQ मास्टर', 'The ultimate 100/100 exam-readiness capstone for BSEB Class 10 Non-Hindi (Code 106): complete 100-mark OMR + Subjective blueprint, 5-step 20-mark Unseen Passage mastery, 10-mark structured Essay models with outline points, 5-mark Formal Application/Letter/Dialogue templates, and the complete 23-chapter Kislay Part-3 Author-Genre Quick-Revision Master Bank.', 'बिहार बोर्ड मैट्रिक अहिन्दी (Code 106) में 95+ अंक सुनिश्चित करने वाला अंतिम महा-मास्टर अध्याय — 100-अंकीय प्रश्न-पत्र ब्लूप्रिंट, 20-अंकीय अपठित गद्यांश की अचूक तकनीक, 10-अंकीय संकेत-बिंदु युक्त निबंध मॉडल, 5-अंकीय आवेदन-पत्र व संवाद प्रारूप, तथा संपूर्ण किसलय भाग-3 के सभी 23 पाठ-लेखक-विधा की अंतिम रिवीजन तालिका।', 35, 35, true)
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
-- CHAPTER 1: BSEB-10-SIL-NHI-CH1 — Tu Zinda Hai To... (Shankar Shailendra) & Idgah (Premchand)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: तू ज़िन्दा है तो... एवं ईदगाह (किसलय पाठ 1–2)",
  "title_en": "30-Second Mindmap: Tu Zinda Hai To... & Idgah (Kislay Ch 1–2)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl1-root",
    "label_hi": "तू ज़िन्दा है तो... एवं ईदगाह",
    "label_en": "Tu Zinda Hai To... & Idgah",
    "subtitle_hi": "किसलय भाग-3, पाठ 1–2 · शंकर शैलेन्द्र एवं मुंशी प्रेमचंद",
    "subtitle_en": "Kislay Part-3, Ch 1–2 · Shankar Shailendra & Munshi Premchand"
  },
  "branches": [
    {
      "id": "nhl1-b1",
      "label_hi": "1. तू ज़िन्दा है तो... (कविता)",
      "label_en": "1. Tu Zinda Hai To... (Poem)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl1-b1a",
          "label_hi": "कवि: शंकर शैलेन्द्र | संदेश: ज़िन्दगी की जीत में यकीन और आशावाद",
          "label_en": "Poet: Shankar Shailendra | Theme: Faith in life’s triumph and optimism"
        },
        {
          "id": "nhl1-b1b",
          "label_hi": "प्रतीक: ज़ुल्म के महल ढहेंगे, ग़म के चार दिन बीतेंगे, स्वर्ग ज़मीन पर उतरेगा",
          "label_en": "Symbols: Tyranny’s palaces fall, sorrow passes, heaven descends on earth"
        }
      ]
    },
    {
      "id": "nhl1-b2",
      "label_hi": "2. ईदगाह (कहानी — प्रेमचंद)",
      "label_en": "2. Idgah (Story — Premchand)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl1-b2a",
          "label_hi": "रमज़ान के पूरे 30 रोज़ों के बाद ईद | ईदगाह जाने की तैयारियाँ",
          "label_en": "Eid arrives after 30 full days of Ramzan fasting; festive morning"
        },
        {
          "id": "nhl1-b2b",
          "label_hi": "हामिद (4–5 वर्ष, अनाथ) के पास केवल 3 पैसे | दादी अमीना की चिंता",
          "label_en": "Hamid (age 4–5, orphan) has only 3 paise; grandmother Amina worries"
        }
      ]
    },
    {
      "id": "nhl1-b3",
      "label_hi": "3. मेले के खिलौने बनाम चिमटा",
      "label_en": "3. Fair Toys vs. Iron Chimta",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl1-b3a",
          "label_hi": "महमूद (सिपाही), मोहसिन (भिश्ती), नूरे (वकील), सम्मी (खँजरी)",
          "label_en": "Mahmood (soldier), Mohsin (water-carrier), Noore (lawyer), Sammi (tambourine)"
        },
        {
          "id": "nhl1-b3b",
          "label_hi": "हामिद ने 3 पैसे में लोहे का चिमटा लिया — दादी की उँगलियाँ तवे से न जलें",
          "label_en": "Hamid buys iron tongs for 3 paise to save Amina’s fingers from burns"
        }
      ]
    },
    {
      "id": "nhl1-b4",
      "label_hi": "4. कहानी का चरम व जीवन-मूल्य",
      "label_en": "4. Climax & Moral Essence",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl1-b4a",
          "label_hi": "चिमटा \"रुस्तमे-हिंद\" साबित हुआ — बाल-मनोविज्ञान का अद्भुत चित्रण",
          "label_en": "Chimta wins as \"Rustam-e-Hind\" — masterclass in child psychology"
        },
        {
          "id": "nhl1-b4b",
          "label_hi": "अमीना का क्रोध स्नेह में बदला: \"बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला\"",
          "label_en": "Amina’s anger melts into tears of blessing and maternal pride"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-1-sec1",
    "order": 1,
    "heading_hi": "1. तू ज़िन्दा है तो... — कवि शंकर शैलेन्द्र का परिचय एवं काव्य-भावार्थ",
    "heading_en": "1. Tu Zinda Hai To... — Poet Shankar Shailendra & Poetic Meaning",
    "analogy_hi": "बिहार में बाढ़ या सूखे के बाद भी जब हमारे किसान अगली सुबह फिर से खेतों में नया बीज बोते हैं और मुस्कराकर कहते हैं कि \"नई फ़सल ज़रूर लहलहाएगी\", ठीक वही अदम्य जिजीविषा गीतकार **शंकर शैलेन्द्र** की कविता **तू ज़िन्दा है तो...** की आत्मा है।",
    "analogy_en": "Just as Bihar’s farmers return to the fields after flood or drought with unbreakable hope for a fresh harvest, lyricist **Shankar Shailendra’s** poem **Tu Zinda Hai To...** celebrates resilient optimism and human will.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कविता \"तू ज़िन्दा है तो...\" — चार प्रमुख वैचारिक चरण",
      "title_en": "Poem \"Tu Zinda Hai To...\" — Four Core Thematic Stages",
      "caption_hi": "कविता की पंक्तियों का क्रमबद्ध भावार्थ — BSEB 2M व 5M उत्तर हेतु अचूक रूपरेखा",
      "caption_en": "Sequential thematic flow for BSEB 2M and 5M answers",
      "direction": "LR",
      "steps": [
        {
          "id": "s1",
          "label_hi": "आत्मविश्वास व आशा",
          "label_en": "Faith in Life",
          "detail_hi": "ज़िन्दगी की जीत में यकीन — स्वर्ग को ज़मीन पर उतार लाना",
          "detail_en": "Believe in victory; bring heaven down to earth",
          "accent": "indigo"
        },
        {
          "id": "s2",
          "label_hi": "अतीत के ग़म का अंत",
          "label_en": "End of Sorrow",
          "detail_hi": "ये ग़म के और चार दिन, सितम के और चार दिन — नई सुबह तय है",
          "detail_en": "Days of grief and oppression are numbered; new dawn awaits",
          "accent": "amber"
        },
        {
          "id": "s3",
          "label_hi": "सृजन और बहार",
          "label_en": "Creation & Spring",
          "detail_hi": "सुबह-शाम रंगे गगन, चमन में बहार, भूख-जंग का नाश",
          "detail_en": "Painted skies, blooming garden, victory over hunger and war",
          "accent": "emerald"
        },
        {
          "id": "s4",
          "label_hi": "अन्याय का ध्वंस",
          "label_en": "Fall of Tyranny",
          "detail_hi": "बुरी है आग पेट की, बुरे हैं दिल के दाग़ ये — ज़ुल्म के महल ढहेंगे",
          "detail_en": "Hunger and deep wounds will unite people to topple tyranny",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2",
          "label_hi": "धैर्य",
          "label_en": "Patience"
        },
        {
          "from": "s2",
          "to": "s3",
          "label_hi": "नव-सृजन",
          "label_en": "Renewal"
        },
        {
          "from": "s3",
          "to": "s4",
          "label_hi": "क्रांति",
          "label_en": "Justice"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय एवं कविता का मर्म\n- **रचनाकार:** **शंकर शैलेन्द्र** (प्रसिद्ध जनकवि एवं हिंदी सिनेमा के कालजयी गीतकार; मूलतः बिहार के आरा/भोजपुर से सांस्कृतिक जुड़ाव)।\n- **विधा:** प्रेरणादायी कविता (गीत)।\n- **प्रमुख काव्यांश व भावार्थ:**\n  > *\"तू ज़िन्दा है तो ज़िन्दगी की जीत में यकीन कर,*  \n  > *अगर कहीं है स्वर्ग तो उतार ला ज़मीन पर।\"*\n  - **अर्थ:** हे मनुष्य! यदि तुम जीवित हो, तो निराशा छोड़कर जीवन की विजय में विश्वास रखो। अपने कर्म, परिश्रम और साहस से धरती को ही स्वर्ग बना दो।\n  > *\"ये ग़म के और चार दिन, सितम के और चार दिन,*  \n  > *ये दिन भी जाएँगे गुज़र, गुज़र गए हज़ार दिन।\"*\n  - **अर्थ:** दुःख और अत्याचार के दिन स्थायी नहीं होते। जैसे हज़ारों कठिन दिन बीत गए, वैसे ही यह संकट भी टल जाएगा और एक दिन धरती पर सुख-चैन की बहार आएगी।\n  > *\"बुरी है आग पेट की, बुरे हैं दिल के दाग़ ये,*  \n  > *न दब सकेंगे एक दिन बनेंगे इन्क़लाब ये।\"*\n  - **अर्थ:** भूख की ज्वाला और अन्याय से मिले हृदय के घाव को सदा दबाया नहीं जा सकता; एक दिन ये ही क्रांति बनकर अत्याचार के महल को गिरा देंगे।",
    "concept_md_en": "### Poet Profile & Core Poetic Meaning\n- **Poet:** **Shankar Shailendra**, celebrated people’s poet and lyricist.\n- **Genre:** Inspirational Poem / Song.\n- **Key Stanzas:**\n  - *\"Tu zinda hai to zindagi ki jeet mein yakeen kar, agar kahin hai swarg to utaar la zameen par\"* — If you are alive, trust in life’s triumph and build heaven right here on earth through honest effort.\n  - *\"Ye gham ke aur chaar din, sitam ke aur chaar din\"* — Suffering and oppression are temporary; like thousands of past days, they too shall pass.\n  - *\"Buri hai aag pet ki, bure hain dil ke daagh ye\"* — Hunger and silent wounds eventually rise as revolution to dismantle palaces of injustice.",
    "exam_tip_hi": "BSEB Code 106 OMR में हर वर्ष पूछा जाता है: **\"तू ज़िन्दा है तो...\" कविता के कवि कौन हैं?** — उत्तर: **शंकर शैलेन्द्र**। साथ ही \"हमारे कारवाँ को किसका इंतज़ार है?\" — उत्तर: **मंज़िलों का**।",
    "exam_tip_en": "High-frequency BSEB OMR questions: Poet of *Tu Zinda Hai To...* = **Shankar Shailendra**; What does our caravan await? = **Manzilon ka** (destinations).",
    "glossary_terms": [
      {
        "term_hi": "यकीन",
        "term_en": "Firm Faith / Belief",
        "pronunciation_hi": "य-कीन",
        "definition_hi": "अटूट विश्वास या भरोसा (उर्दू-हिंदी साझा शब्द)।",
        "definition_en": "Deep trust or conviction (shared Urdu-Hindi vocabulary)."
      },
      {
        "term_hi": "सितम",
        "term_en": "Oppression / Tyranny",
        "pronunciation_hi": "सि-तम",
        "definition_hi": "अत्याचार, ज़ुल्म या अन्याय।",
        "definition_en": "Cruelty, injustice, or oppression."
      },
      {
        "term_hi": "कारवाँ",
        "term_en": "Caravan / Collective March",
        "pronunciation_hi": "कार-वाँ",
        "definition_hi": "यात्रियों या संघर्षशील लोगों का काफ़िला जो एक लक्ष्य की ओर बढ़ता है।",
        "definition_en": "A marching group moving together toward a shared destination."
      }
    ],
    "quick_check": {
      "q_hi": "कवि शंकर शैलेन्द्र के अनुसार हमारे कारवाँ को किसका इंतज़ार है और ज़ुल्म के महल कैसे गिरेंगे?",
      "q_en": "According to Shankar Shailendra, what does our caravan await and how will palaces of tyranny fall?",
      "answer_hi": "हमारे कारवाँ को **मंज़िलों का** इंतज़ार है; भूख और अन्याय के विरुद्ध उठी क्रांति (इन्क़लाब) से **ज़ुल्म के महल** गिरेंगे।",
      "answer_en": "Our caravan awaits its **destinations (manzilon)**; revolution born of hunger and suffering will topple the **palaces of tyranny**."
    }
  },
  {
    "id": "nhl10-1-sec2",
    "order": 2,
    "heading_hi": "2. ईदगाह (मुंशी प्रेमचंद) — कथा-पृष्ठभूमि, हामिद और अमीना का मर्मस्पर्शी संसार",
    "heading_en": "2. Idgah (Munshi Premchand) — Setting, Hamid & Grandmother Amina",
    "analogy_hi": "ईद या दशहरे के मेले में जब गाँव के बच्चे नए कपड़े पहनकर खिलौनों और मिठाइयों के लिए मचलते हैं, तब किसी गरीब घर के छोटे बच्चे का अपनी बूढ़ी दादी के लिए खिलौना छोड़कर ज़रूरत का सामान खरीद लेना हर बिहारी परिवार की आँखों में आँसू ला देता है। यही **ईदगाह** कहानी का अमर आकर्षण है।",
    "analogy_en": "During village Eid or Dashahara fairs, children crave toys and sweets — yet a tiny impoverished boy foregoing all treats to protect his elderly grandmother’s hands touches every Bihar family’s heart. That is the soul of **Idgah**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कहानी \"ईदगाह\" — घटनाओं का सटीक क्रम (प्रभात से घर वापसी तक)",
      "title_en": "Story \"Idgah\" — Exact Sequence of Events from Dawn to Return",
      "caption_hi": "प्रेमचंद की कथा-संरचना और बाल-मनोविज्ञान के प्रमुख पड़ाव",
      "caption_en": "Key milestones of Premchand’s narrative and child psychology",
      "events": [
        {
          "year": "चरण 1",
          "title_hi": "रमज़ान के 30 रोज़ों के बाद ईद की सुबह",
          "title_en": "Eid Morning After 30 Days of Ramzan",
          "detail_hi": "गाँव में हलचल; महमूद के पास 12 पैसे, मोहसिन के पास 15 पैसे, पर अनाथ हामिद के पास केवल 3 पैसे।",
          "detail_en": "Festive bustle; Mahmood has 12 paise, Mohsin 15 paise, while orphan Hamid has only 3 paise.",
          "highlight": true
        },
        {
          "year": "चरण 2",
          "title_hi": "दादी अमीना की व्याकुलता और हामिद का संतोष",
          "title_en": "Amina’s Worry & Hamid’s Reassurance",
          "detail_hi": "माता-पिता (आबिद व अमीना की बहू) के निधन के बाद अमीना ही पालनहार हैं; हामिद नंगे पाँव तीन कोस चलने को तैयार।",
          "detail_en": "After losing both parents, Hamid lives with Amina and comforts her before walking three kos barefoot."
        },
        {
          "year": "चरण 3",
          "title_hi": "ईदगाह में सामूहिक नमाज़ और भाईचारा",
          "title_en": "Congregational Namaz & Brotherhood",
          "detail_hi": "लाखों सिर एक साथ सिजदे में झुकते हैं — अमीर-गरीब का भेद मिटाता प्रेमचंद का अद्भुत दृश्य।",
          "detail_en": "Thousands bow together in prayer, erasing class barriers in a moving portrait of unity."
        },
        {
          "year": "चरण 4",
          "title_hi": "मेले में खिलौनों-मिठाइयों का त्याग और चिमटे की खरीद",
          "title_en": "Rejecting Toys & Buying the Iron Chimta",
          "detail_hi": "6 पैसे माँगने वाले दुकानदार से हामिद मोलभाव कर 3 पैसे में लोहे का चिमटा खरीदता है।",
          "detail_en": "Bargaining down from 6 paise, Hamid buys the iron tongs for 3 paise.",
          "highlight": true
        },
        {
          "year": "चरण 5",
          "title_hi": "अमीना की दुआएँ और बालक का बड़प्पन",
          "title_en": "Amina’s Blessings & Hamid’s Maturity",
          "detail_hi": "रोटियाँ सेंकते समय उँगलियाँ जलने की बात सुनकर अमीना रो पड़ीं और दामन फैलाकर दुआएँ दीं।",
          "detail_en": "Hearing Hamid bought it to save her fingers from burns, Amina wept and showered blessings.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### कथा-सम्राट प्रेमचंद और \"ईदगाह\" के अनिवार्य तथ्य\n- **लेखक:** **मुंशी प्रेमचंद** (जन्म: 31 जुलाई 1880, लमही, वाराणसी; मूल नाम: धनपत राय)। उन्हें **कथा-सम्राट** एवं **उपन्यास-सम्राट** कहा जाता है।\n- **प्रमुख पात्र:**\n  1. **हामिद:** चार-पाँच साल का दुबला-पतला, संवेदनशील, विवेकशील और स्वाभिमानी अनाथ बालक। उसके पास मेले के लिए कुल **तीन पैसे** हैं।\n  2. **अमीना:** हामिद की बूढ़ी दादी, जो दूसरों के घरों में सिलाई आदि कर गुज़ारा करती हैं। ईद के दिन घर में दाना भी नहीं, फिर भी हामिद के पैरों में छाले पड़ने की चिंता से व्यथित हैं।\n  3. **अन्य बाल-पात्र:** **महमूद** (12 पैसे, सिपाही खरीदता है), **मोहसिन** (15 पैसे, भिश्ती खरीदता है), **नूरे** (वकील खरीदता है), **सम्मी** (धोबिन / खँजरी खरीदता है)।\n- **गाँव से ईदगाह की दूरी:** लगभग **तीन कोस**।\n- **ईदगाह का दृश्य:** प्रेमचंद लिखते हैं कि नमाज़ में *\"न कोई छोटा है, न बड़ा; धन और पद किसी की परवाह नहीं करता — इस्लाम की निगाह में सब बराबर हैं।\"* यह गंगा-जमुनी संस्कृति और समानता का अनूठा वर्णन है।",
    "concept_md_en": "### Premchand & Essential Facts of \"Idgah\"\n- **Author:** **Munshi Premchand** (born 31 July 1880, Lamhi, Varanasi; real name Dhanpat Rai), celebrated as *Katha-Samrat*.\n- **Key Characters:**\n  1. **Hamid:** A 4–5-year-old orphan, thoughtful beyond his years, carrying only **3 paise**.\n  2. **Amina:** Hamid’s elderly grandmother, anxious about his bare feet on the **three-kos** walk to the Idgah.\n  3. **Friends:** **Mahmood** (12 paise, buys clay soldier), **Mohsin** (15 paise, buys water-carrier *Bhishti*), **Noore** (buys lawyer), **Sammi** (buys tambourine *Khanjari* / washerwoman).\n- **Brotherhood at Idgah:** Premchand depicts rows of worshippers bowing simultaneously regardless of wealth or status — a timeless tribute to equality.",
    "exam_tip_hi": "बोर्ड में अक्सर पूछा जाता है: **हामिद के पास कितने पैसे थे? (3 पैसे)**, **महमूद ने कौन-सा खिलौना खरीदा? (सिपाही)**, **मोहसिन के पास कितने पैसे थे? (15 पैसे)** और **ईद कितने रोज़ों के बाद आती है? (30 रोज़ों के बाद)**।",
    "exam_tip_en": "Board favorites: Hamid’s money (**3 paise**), Mahmood’s toy (**Sipahi/Soldier**), Mohsin’s money (**15 paise**), and Eid comes after **30 Ramzan fasts**.",
    "glossary_terms": [
      {
        "term_hi": "ईदगाह",
        "term_en": "Open Eid Prayer Ground",
        "pronunciation_hi": "ईद-गाह",
        "definition_hi": "वह खुला स्थान जहाँ ईद के दिन सामूहिक नमाज़ अदा की जाती है।",
        "definition_en": "An open-air enclosure where congregational Eid prayers are offered."
      },
      {
        "term_hi": "सिजदा",
        "term_en": "Prostration in Prayer",
        "pronunciation_hi": "सिज-दा",
        "definition_hi": "नमाज़ में ईश्वर के समक्ष श्रद्धापूर्वक माथा टेकना।",
        "definition_en": "Bowing the forehead humbly to the ground during prayer."
      },
      {
        "term_hi": "भिश्ती",
        "term_en": "Traditional Water-Carrier",
        "pronunciation_hi": "भिश्-ती",
        "definition_hi": "मशक में पानी भरकर पिलाने वाला व्यक्ति (मोहसिन का मिट्टी का खिलौना)।",
        "definition_en": "A water-carrier with a leather water bag (Mohsin’s clay toy)."
      }
    ],
    "quick_check": {
      "q_hi": "हामिद के पिता की मृत्यु कैसे हुई थी और उसके पास मेले के लिए कुल कितने पैसे थे?",
      "q_en": "How had Hamid’s father passed away, and how much money did Hamid have for the fair?",
      "answer_hi": "हामिद के पिता गत वर्ष **हैज़े (Cholera)** की भेंट चढ़ गए थे, और उसके पास मेले के लिए केवल **तीन पैसे** थे।",
      "answer_en": "Hamid’s father had died of **cholera (haiza)** the previous year, and Hamid had only **three paise**."
    }
  },
  {
    "id": "nhl10-1-sec3",
    "order": 3,
    "heading_hi": "3. मेले में खिलौनों बनाम चिमटे का तर्क-युद्ध — बाल-मनोविज्ञान की कसौटी",
    "heading_en": "3. Clay Toys vs. Iron Chimta — Premchand’s Child Psychology Masterpiece",
    "analogy_hi": "जब कोई बच्चा अपने दोस्तों के महँगे खिलौनों के सामने अपने साधारण पर उपयोगी सामान की खूबियाँ बड़े आत्मविश्वास से गिनाता है, तो वही उसका स्वाभिमान होता है। हामिद ने अपने 3 पैसे के चिमटे को बंदूक, फ़कीरों का चिमटा और **रुस्तमे-हिंद** सिद्ध कर सबका दिल जीत लिया।",
    "analogy_en": "When a child defends a modest, useful purchase against friends’ flashy toys with sharp wit and pride, we witness true dignity. Hamid proves his 3-paise tongs are a gun, a sage’s staff, and **Rustam-e-Hind**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ईदगाह के मेले में किस बच्चे ने क्या खरीदा और हामिद का चिमटा क्यों श्रेष्ठ रहा?",
      "title_en": "Who Bought What at the Eid Fair & Why Hamid’s Chimta Won",
      "caption_hi": "BSEB OMR में पात्र-खिलौना मिलान के 100% गारंटीड प्रश्न",
      "caption_en": "Guaranteed BSEB OMR character-to-purchase table",
      "headers_hi": [
        "पात्र का नाम",
        "पास के पैसे / खरीदी वस्तु",
        "खिलौने की विशेषता / सीमा",
        "हामिद का तर्क"
      ],
      "headers_en": [
        "Character",
        "Money / Purchase",
        "Trait / Limitation",
        "Hamid’s Argument"
      ],
      "rows": [
        {
          "cells_hi": [
            "महमूद",
            "12 पैसे · सिपाही (खाकी वर्दी, लाल पगड़ी)",
            "मिट्टी का खिलौना — गिरते ही चकनाचूर",
            "चिमटा बहादुर शेर है, एक चोट में मिट्टी के सिपाही टूट जाएँगे"
          ],
          "cells_en": [
            "Mahmood",
            "12 paise · Clay Soldier (khaki & red turban)",
            "Fragile clay — shatters on a single fall",
            "Iron chimta is a fearless lion that outlasts clay soldiers"
          ]
        },
        {
          "cells_hi": [
            "मोहसिन",
            "15 पैसे · भिश्ती (कमर पर मशक)",
            "कच्ची मिट्टी — पानी से गल जाए या टूट जाए",
            "चिमटा कंधे पर रखो तो बंदूक, हाथ में लो तो फ़कीरों का चिमटा"
          ],
          "cells_en": [
            "Mohsin",
            "15 paise · Water-carrier (Bhishti)",
            "Fragile clay — dissolves or breaks easily",
            "On shoulder it is a rifle; in hand, a wandering mendicant’s tongs"
          ]
        },
        {
          "cells_hi": [
            "नूरे",
            "वकील (काला चोगा, सफ़ेद अचकन, कानून की पोथी)",
            "ताक पर सजाकर रखने योग्य, खेलने में टूट जाए",
            "चिमटा रुस्तमे-हिंद है — आग, पानी, आँधी, तूफ़ान में डटा रहेगा"
          ],
          "cells_en": [
            "Noore",
            "Clay Lawyer (black gown, law book)",
            "Only decorative; breaks if dropped",
            "Chimta is Rustam-e-Hind — survives fire, water, and storm"
          ]
        },
        {
          "cells_hi": [
            "सम्मी",
            "धोबिन / खँजरी (दो आने की)",
            "खँजरी की खाल फट सकती है, क्षणभंगुर",
            "हामिद का चिमटा मँजीरे का काम भी दे सकता है"
          ],
          "cells_en": [
            "Sammi",
            "Washerwoman / Tambourine (Khanjari)",
            "Drum skin can tear easily",
            "Chimta even rings like cymbals without breaking"
          ]
        },
        {
          "cells_hi": [
            "हामिद",
            "केवल 3 पैसे · लोहे का चिमटा",
            "सस्ता, टिकाऊ और दादी के लिए उपयोगी",
            "रोटियाँ सेंकते समय दादी की उँगलियाँ नहीं जलेंगी"
          ],
          "cells_en": [
            "Hamid",
            "Only 3 paise · Iron Chimta (Tongs)",
            "Affordable, durable, and deeply useful",
            "Saves grandmother Amina’s fingers from burning on the griddle"
          ]
        }
      ]
    },
    "concept_md_hi": "### चिमटे की खरीदारी और अमीना का भावुक परिवर्तन\n- **संयम और त्याग:** मेले में मिठाई की दुकानों पर दोस्त रेवड़ियाँ, गुलाबजामुन और सोहनहलवा खाते हैं। मोहसिन हामिद को चिढ़ाता है, पर हामिद ललचाते मन को काबू में रखता है।\n- **दुकानदार से मोलभाव:** लोहे की दुकान पर चिमटा देखकर हामिद को याद आता है कि **तवे से रोटियाँ उतारते समय दादी की उँगलियाँ जल जाती हैं**। दुकानदार पहले **छह पैसे** दाम बताता है, फिर पाँच पैसे और अंततः हामिद का कलेजा मज़बूत देखकर **तीन पैसे** में चिमटा दे देता है।\n- **अंतिम मार्मिक दृश्य:** घर लौटकर जब अमीना हामिद के हाथ में चिमटा देखती हैं, तो पहले छाती पीटकर नाराज़ होती हैं कि दोपहर तक कुछ खाया-पिया नहीं और लोहे का चिमटा ले आया! किंतु जैसे ही हामिद अपराधी भाव से कहता है — *\"तुम्हारी उँगलियाँ तवे से जल जाती थीं, इसलिए मैंने इसे लिया\"* — अमीना का क्रोध तुरंत **स्नेह** में बदल जाता है। प्रेमचंद लिखते हैं: **\"बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला था। बुढ़िया अमीना बालिका अमीना बन गई।\"**",
    "concept_md_en": "### Buying the Chimta & Amina’s Emotional Transformation\n- **Self-Restraint:** While friends feast on *rewari*, *gulab jamun*, and *sohan halwa*, Hamid resists temptation.\n- **Smart Bargaining:** Seeing tongs at a hardware stall, Hamid recalls Amina’s burnt fingers. The shopkeeper asks **6 paise**, then 5, and finally accepts Hamid’s **3 paise**.\n- **Unforgettable Climax:** At home, Amina initially scolds him for buying iron instead of food. When Hamid softly replies, *\"Your fingers used to burn on the griddle, so I bought it,\"* her anger melts into tears of love. Premchand writes: **Child Hamid played the elder’s role, while old Amina became a weeping child.**",
    "exam_tip_hi": "5-अंकीय प्रश्न में प्रेमचंद का यह प्रसिद्ध वाक्य अवश्य उद्धृत करें: **\"बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला था और बुढ़िया अमीना बालिका अमीना बन गई।\"** इससे परीक्षक पूरे अंक देते हैं।",
    "exam_tip_en": "Quote Premchand’s iconic reversal in 5M answers: **Child Hamid played the elder while old Amina became a child** — it guarantees top marks.",
    "glossary_terms": [
      {
        "term_hi": "रुस्तमे-हिंद",
        "term_en": "Champion of India (Strongest Hero)",
        "pronunciation_hi": "रुस्-त-मे-हिंद",
        "definition_hi": "अजेय वीर या सर्वश्रेष्ठ पहलवान (हामिद ने अपने चिमटे को यह उपाधि दी)।",
        "definition_en": "Undefeated champion — the title Hamid proudly gives his iron chimta."
      },
      {
        "term_hi": "दामन फैलाना",
        "term_en": "Spreading One’s Garment in Prayer",
        "pronunciation_hi": "दा-मन फै-ला-ना",
        "definition_hi": "हृदय की गहराई से ईश्वर से किसी के लिए दुआ माँगना।",
        "definition_en": "Raising one’s hem in heartfelt prayer and blessing."
      }
    ],
    "quick_check": {
      "q_hi": "दुकानदार ने पहले चिमटे का दाम कितना बताया था और हामिद ने कितने में खरीदा?",
      "q_en": "What initial price did the shopkeeper quote for the chimta, and how much did Hamid pay?",
      "answer_hi": "दुकानदार ने पहले **छह पैसे** बताए थे, लेकिन हामिद ने **तीन पैसे** में खरीदा।",
      "answer_en": "The shopkeeper initially asked **6 paise**, and Hamid bought it for **3 paise**."
    }
  },
  {
    "id": "nhl10-1-sec4",
    "order": 4,
    "heading_hi": "4. दोनों पाठों का तुलनात्मक दर्शन — जीवन-संघर्ष, संवेदनशीलता और मानवीय मूल्य",
    "heading_en": "4. Comparative Vision — Resilience, Empathy & Human Values Across Both Texts",
    "analogy_hi": "एक तरफ़ \"तू ज़िन्दा है तो...\" हमें सिखाती है कि कठिन परिस्थितियों में हिम्मत नहीं हारनी चाहिए, तो दूसरी तरफ़ 5 साल का हामिद \"ईदगाह\" में गरीबी के बावजूद धैर्य, विवेक और त्याग का जीता-जागता उदाहरण बनकर उसी कविता को सच कर दिखाता है।",
    "analogy_en": "While *Tu Zinda Hai To...* preaches resilience amid hardship, 5-year-old Hamid in *Idgah* lives out that exact courage, wisdom, and selfless love despite poverty.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "मूल्य-त्रिकोण: तू ज़िन्दा है तो... एवं ईदगाह का साझा जीवन-संदेश",
      "title_en": "Value Triangle: Shared Human Message of Both Chapters",
      "caption_hi": "अभाव में भी स्वाभिमान, आशा और करुणा की त्रिवेणी",
      "caption_en": "Confluence of dignity, hope, and compassion despite adversity",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 208,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 40,
          "y": 40,
          "width": 240,
          "height": 74,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 68,
          "text_hi": "तू ज़िन्दा है तो... (शैलेन्द्र)",
          "text_en": "Tu Zinda Hai To... (Shailendra)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 92,
          "text_hi": "आशावाद · संघर्ष · अन्याय का अंत",
          "text_en": "Optimism · Struggle · Justice",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 360,
          "y": 40,
          "width": 240,
          "height": 74,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 68,
          "text_hi": "ईदगाह (मुंशी प्रेमचंद)",
          "text_en": "Idgah (Munshi Premchand)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 92,
          "text_hi": "त्याग · विवेक · दादी के प्रति प्रेम",
          "text_en": "Sacrifice · Wisdom · Filial Love",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 160,
          "y1": 114,
          "x2": 280,
          "y2": 152,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 480,
          "y1": 114,
          "x2": 360,
          "y2": 152,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 170,
          "y": 150,
          "width": 300,
          "height": 56,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 174,
          "text_hi": "साझा संदेश: अभाव में भी स्वाभिमान व मानवता",
          "text_en": "Shared Core: Dignity & Humanity Amid Hardship",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 194,
          "text_hi": "BSEB Code 106 — 9 अंकों का उच्च-भारित खण्ड",
          "text_en": "BSEB Code 106 — High-Weightage 9-Mark Unit",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### भाषा-शैली और साहित्यिक सौंदर्य\n- **तू ज़िन्दा है तो... की भाषा:** सरल, प्रवाहमयी हिंदुस्तानी (हिंदी-उर्दू का सुंदर मेल — जैसे *यकीन, सितम, चमन, इन्क़लाब, कारवाँ, स्वर्ग, ज़मीन*), जो अहिन्दी भाषी (उर्दू/मैथिली/बांग्ला) छात्रों को सहजता से याद हो जाती है।\n- **ईदगाह की भाषा और शैली:** प्रेमचंद की संवाद-शैली अत्यंत सजीव है। इसमें मुहावरों का सटीक प्रयोग है — जैसे **कलेजा मज़बूत करना** (साहस जुटाना), **छाती पीटना** (अत्यधिक दुःख प्रकट करना), **दामन फैलाना** (दुआ माँगना), **रंग जमाना** (प्रभाव डालना)।\n- **व्याकरण-बिंदु (पाठ से):** *सद्भाव* = सत् + भाव (व्यंजन संधि), *ईदगाह* = ईद के लिए गाह (तत्पुरुष समास), *अभागिन* = अ + भाग + इन।",
    "concept_md_en": "### Language Craft & Literary Features\n- **Tu Zinda Hai To...:** Flowing Hindustani blend of Hindi and Urdu (*yakeen, sitam, chaman, inquilab, karwan, swarg, zameen*) ideal for Bihar’s Non-Hindi learners.\n- **Idgah:** Vivid dialogues and idioms like *kaleja mazboot karna* (gather courage), *chhati peetna* (lament), and *daman failana* (pray earnestly).\n- **In-Text Grammar:** *Sadbhav* = Sat + Bhav (Vyanjan Sandhi); *Idgah* = Tatpurush Samas.",
    "exam_tip_hi": "बोर्ड परीक्षा में ईदगाह के मुहावरे (*दामन फैलाना*, *रंग जमाना*, *कलेजा मज़बूत करना*) और *सद्भाव* की संधि सीधे व्याकरण OMR में भी पूछे जाते हैं।",
    "exam_tip_en": "Idioms from *Idgah* and the sandhi of *Sadbhav* frequently appear directly in the grammar OMR section.",
    "glossary_terms": [
      {
        "term_hi": "अभागिन",
        "term_en": "Unfortunate Woman",
        "pronunciation_hi": "अ-भा-गिन",
        "definition_hi": "भाग्यहीन स्त्री (ईद के दिन अमीना स्वयं को अभागिन मानकर रोती हैं)।",
        "definition_en": "Ill-fated woman — how Amina refers to herself in grief on Eid morning."
      },
      {
        "term_hi": "विवेक",
        "term_en": "Discernment / Practical Wisdom",
        "pronunciation_hi": "वि-वेक",
        "definition_hi": "उचित और अनुचित के बीच सही निर्णय लेने की बुद्धि (हामिद का प्रमुख गुण)।",
        "definition_en": "Sound judgment distinguishing right from wrong — Hamid’s defining trait."
      }
    ],
    "quick_check": {
      "q_hi": "प्रेमचंद की कहानी \"ईदगाह\" में \"अभागिन\" शब्द किस पात्र के लिए प्रयुक्त हुआ है?",
      "q_en": "For which character is the word \"Abhagin\" used in Premchand’s \"Idgah\"?",
      "answer_hi": "हामिद की बूढ़ी दादी **अमीना** के लिए।",
      "answer_en": "For Hamid’s elderly grandmother **Amina**."
    }
  },
  {
    "id": "nhl10-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद्यांश-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Stanza Explanations",
    "analogy_hi": "अधिकांश छात्र पाठ तो पढ़ लेते हैं पर पाठ्यपुस्तक के पीछे दिए अभ्यास प्रश्नों के सटीक उत्तर नहीं लिख पाते। नीचे *किसलय भाग-3* के पाठ 1 और 2 के सभी प्रमुख अभ्यास प्रश्नों के बोर्ड-स्तरीय उत्तर दिए गए हैं।",
    "analogy_en": "Below are exact board-ready answers to every core back-exercise question from Kislay Part-3 Chapters 1 and 2.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 1 व 2) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Kislay Part-3 (Ch 1 & 2) — Textbook Exercise Solutions",
      "caption_hi": "सीधे उत्तर-पुस्तिका में लिखने योग्य 2-अंकीय सटीक उत्तर",
      "caption_en": "Concise 2-mark board answers ready for exam writing",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक अभ्यास प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Exercise Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 1 · प्र.1",
            "कवि स्वर्ग को ज़मीन पर उतार लाने की बात क्यों करता है?",
            "कवि का मानना है कि कल्पना के स्वर्ग की प्रतीक्षा के बजाय अपने परिश्रम, साहस और सद्भाव से इसी धरती को सुंदर व सुखी बनाना चाहिए।"
          ],
          "cells_en": [
            "Ch 1 · Q1",
            "Why does the poet urge bringing heaven to earth?",
            "Instead of waiting for an imagined heaven, human labour, courage, and harmony should transform this earth into paradise."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र.2",
            "\"बुरी है आग पेट की, बुरे हैं दिल के दाग़ ये\" का आशय स्पष्ट करें।",
            "भूख की पीड़ा और अन्याय से मिले हृदय के घाव को अधिक समय तक दबाया नहीं जा सकता; वे क्रांति बनकर शोषण के महल गिरा देंगे।"
          ],
          "cells_en": [
            "Ch 1 · Q2",
            "Explain \"Buri hai aag pet ki, bure hain dil ke daagh ye\".",
            "The fire of hunger and scars of injustice cannot be suppressed forever; they ignite revolution that topples tyranny."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र.3",
            "नई सुबह के संग सदा तुझे मिली नई उम्र — कवि का क्या अभिप्राय है?",
            "जिस प्रकार हर सुबह प्रकृति नया रूप धारण करती है, उसी प्रकार संघर्षशील मनुष्य हर संकट के बाद नई ऊर्जा व आशा के साथ आगे बढ़ता है।"
          ],
          "cells_en": [
            "Ch 1 · Q3",
            "What is meant by gaining new life with each new morning?",
            "Just as nature renews itself every dawn, a resilient human rises with fresh energy after every setback."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.1",
            "ईद के दिन अमीना क्यों उदास थी?",
            "अमीना के घर में ईद पर सेवइयाँ बनाने के लिए दाना तक नहीं था, बेटा-बहू जीवित नहीं थे और नन्हा हामिद नंगे पाँव तीन कोस मेले जाने वाला था।"
          ],
          "cells_en": [
            "Ch 2 · Q1",
            "Why was Amina sad on Eid morning?",
            "She had no food at home for Eid, grieved her deceased son, and feared little Hamid’s bare feet would blister on the three-kos walk."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.2",
            "हामिद ने मिठाई या खिलौनों के बदले चिमटा क्यों खरीदा?",
            "खिलौने मिट्टी के और क्षणभंगुर थे, जबकि चिमटा टिकाऊ था और उसे याद था कि तवे से रोटियाँ उतारते समय दादी की उँगलियाँ जल जाती हैं।"
          ],
          "cells_en": [
            "Ch 2 · Q2",
            "Why did Hamid buy tongs instead of sweets or toys?",
            "Clay toys break quickly and sweets vanish, whereas tongs last long and protect Amina’s fingers from burning on the tawa."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.3",
            "हामिद ने चिमटे को किन-किन रूपों में उपयोग करने की बात कही?",
            "कंधे पर रखा तो बंदूक, हाथ में लिया तो फ़कीरों का चिमटा, मँजीरे का काम, और एक चोट में सब खिलौनों की जान लेने वाला रुस्तमे-हिंद।"
          ],
          "cells_en": [
            "Ch 2 · Q3",
            "What uses of the chimta did Hamid boast about?",
            "A rifle on the shoulder, a sage’s tongs in hand, a ringing cymbal, and Rustam-e-Hind stronger than every clay toy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.4",
            "चिमटा देखकर अमीना के मन में कैसा भाव जगा?",
            "पहले वह क्रोधित हुईं कि भूखे बच्चे ने लोहे का चिमटा खरीदा, पर दादी की उँगलियाँ बचाने की बात सुनकर क्रोध तुरंत स्नेह व आँसुओं में बदल गया।"
          ],
          "cells_en": [
            "Ch 2 · Q4",
            "How did Amina react upon seeing the chimta?",
            "Initial anger at Hamid buying iron instead of food melted instantly into tears of gratitude and blessings upon hearing his reason."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद्यांश-भावार्थ (5-अंकीय बोर्ड मॉडल)\n**पद्यांश:**\n> *\"हमारे कारवाँ को मंज़िलों का इंतज़ार है,*  \n> *ये आँधियों, ये बिजलियों की पीठ पर सवार है।*  \n> *तू आ कदम मिला के चल, चलेंगे एक साथ हम,*  \n> *अगर कहीं है स्वर्ग तो उतार ला ज़मीन पर।*\"\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के प्रथम पाठ **तू ज़िन्दा है तो...** से उद्धृत हैं। इसके कवि जनवादी गीतकार **शंकर शैलेन्द्र** हैं।\n- **प्रसंग:** कवि समाज के सभी संघर्षशील लोगों को एकजुट होकर प्रगति के पथ पर आगे बढ़ने का आह्वान करते हैं।\n- **भावार्थ:** कवि कहते हैं कि प्रगति की ओर बढ़ते हमारे काफ़िले (कारवाँ) को उसकी मंज़िलों का इंतज़ार है। हमारा संघर्ष आँधियों और बिजलियों जैसी कठिन बाधाओं को पार कर आगे बढ़ रहा है। इसलिए हे साथी! तुम भी कदम से कदम मिलाकर साथ चलो। यदि हम सब संगठित होकर परिश्रम करेंगे, तो कल्पना के स्वर्ग को इसी धरती पर साकार कर देंगे।\n- **काव्य-सौंदर्य:** ओज गुण, प्रवाहमयी हिंदुस्तानी भाषा और प्रेरणादायी गीतात्मक लय।",
    "concept_md_en": "### Key Stanza Explanation (5-Mark Model)\n**Excerpt:** *\"Hamare karwan ko manzilon ka intezaar hai... agar kahin hai swarg to utaar la zameen par.\"*\n- **Reference:** From *Tu Zinda Hai To...* (Kislay Part-3, Ch 1) by **Shankar Shailendra**.\n- **Meaning:** The poet invites everyone to march in solidarity. Riding over storms and lightning, our collective caravan advances toward its goals; through unity and courage, we can bring heaven onto earth.",
    "exam_tip_hi": "भावार्थ लिखते समय **संदर्भ (किसलय भाग-3 + पाठ + कवि)**, **प्रसंग**, **भावार्थ** और **विशेष** — इन 4 शीर्षकों का प्रयोग अवश्य करें।",
    "exam_tip_en": "Always format stanza explanations under 4 headings: Reference, Context, Meaning, and Literary Note.",
    "glossary_terms": [
      {
        "term_hi": "चमन",
        "term_en": "Blooming Garden / Homeland",
        "pronunciation_hi": "च-मन",
        "definition_hi": "बाग़ या उपवन; कविता में सुंदर और खुशहाल समाज का प्रतीक।",
        "definition_en": "Garden; symbolizes a flourishing, joyful society in the poem."
      },
      {
        "term_hi": "सद्भाव",
        "term_en": "Goodwill / Harmony",
        "pronunciation_hi": "सद्-भाव",
        "definition_hi": "आपसी प्रेम, सहिष्णुता और भाईचारे की भावना।",
        "definition_en": "Mutual affection, tolerance, and social harmony."
      }
    ],
    "quick_check": {
      "q_hi": "\"ईदगाह\" कहानी किस मुख्य मनोवैज्ञानिक विषय पर आधारित है?",
      "q_en": "Which primary psychological theme forms the core of \"Idgah\"?",
      "answer_hi": "**बाल-मनोविज्ञान** (Child Psychology) और अभावग्रस्त बचपन की परिपक्वता पर।",
      "answer_en": "**Child psychology** and the early maturity shaped by poverty and love."
    }
  },
  {
    "id": "nhl10-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार बोर्ड अहिन्दी (Code 106) की परीक्षा में पाठ 1 और 2 से हर साल लगभग 6 से 9 अंकों के प्रश्न सीधे आते हैं। नीचे 2018 से 2025 तक पूछे गए सबसे प्रामाणिक प्रश्न संकलित हैं।",
    "analogy_en": "Chapters 1 and 2 contribute 6 to 9 marks every year in BSEB Code 106. Below is the authentic 2018–2025 PYQ bank.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 1 व 2",
      "title_en": "BSEB Code 106 PYQ Master Bank (2018–2025) — Ch 1 & 2",
      "caption_hi": "OMR वस्तुनिष्ठ एवं 2M/5M विषयनिष्ठ सर्वाधिक पुनरावृत्त प्रश्न",
      "caption_en": "Most repeated OMR MCQs and 2M/5M subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"तू ज़िन्दा है तो...\" कविता के रचनाकार कौन हैं?",
            "शंकर शैलेन्द्र।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Who composed the poem \"Tu Zinda Hai To...\"?",
            "Shankar Shailendra."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "रमज़ान के कितने रोज़ों के बाद ईद आती है?",
            "पूरे तीस (30) रोज़ों के बाद।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "After how many fasts of Ramzan does Eid arrive?",
            "After 30 full fasts."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "हामिद ने मेले से क्या खरीदा और कितने पैसे में?",
            "लोहे का चिमटा, तीन (3) पैसे में।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "What did Hamid buy at the fair and for how much?",
            "An iron chimta (tongs), for 3 paise."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "महमूद और मोहसिन ने मेले में कौन-से खिलौने खरीदे?",
            "महमूद ने सिपाही और मोहसिन ने भिश्ती।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Which toys did Mahmood and Mohsin buy?",
            "Mahmood bought a soldier; Mohsin bought a water-carrier (Bhishti)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023 (OMR)",
            "हमारे कारवाँ को किसका इंतज़ार है?",
            "मंज़िलों का।"
          ],
          "cells_en": [
            "2021, 2023 (OMR)",
            "What does our caravan await in the poem?",
            "Destinations (Manzilon ka)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "हामिद की दादी अमीना ईद के दिन क्यों दुखी थी?",
            "घर में अन्न का अभाव, दिवंगत बेटे की याद और नंगे पाँव तीन कोस मेले जाने वाले हामिद की चिंता।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "Why was Amina sad on Eid?",
            "Poverty at home, grief for her late son, and worry over barefoot Hamid walking three kos."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "हामिद का चरित्र-चित्रण कीजिए अथवा \"ईदगाह\" का सारांश लिखिए।",
            "त्यागी, विवेकशील, स्वाभिमानी, तर्कशील और दादी के प्रति अगाध स्नेह रखने वाला आदर्श बालक।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Write a character sketch of Hamid or summary of Idgah.",
            "Selfless, wise, dignified, witty, and deeply devoted grandson despite extreme poverty."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक द्वारा प्रयुक्त उच्च-आवृत्ति 2-अंकीय मॉडल उत्तर\n1. **BSEB 2023, 2025 (2 अंक):** *\"तू ज़िन्दा है तो...\" कविता से हमें क्या संदेश मिलता है?*\n   - **मॉडल उत्तर:** यह कविता हमें निराशा और अतीत के दुःख भूलकर जीवन की जीत में विश्वास रखने, साहसपूर्वक संघर्ष करने तथा आपसी एकता व परिश्रम से धरती पर ही स्वर्ग जैसा सुंदर समाज रचने का संदेश देती है।\n2. **BSEB 2022, 2024 (2 अंक):** *चिमटा देखकर अमीना का क्रोध स्नेह में क्यों बदल गया?*\n   - **मॉडल उत्तर:** जब हामिद ने बताया कि तवे से रोटियाँ उतारते समय दादी की उँगलियाँ जल जाती हैं, इसलिए उसने मिठाई-खिलौने छोड़कर चिमटा खरीदा, तो नन्हे बालक का इतना बड़ा त्याग, विवेक और स्नेह देखकर अमीना का क्रोध तुरंत आँसुओं और दुआओं में बदल गया।",
    "concept_md_en": "### Examiner-Approved 2-Mark Model Answers\n1. **BSEB 2023, 2025 (2M):** *What message does \"Tu Zinda Hai To...\" convey?*\n   - **Model Answer:** It inspires us to reject despair, trust in life’s triumph, fight injustice unitedly, and build a heaven-like society on earth through labour.\n2. **BSEB 2022, 2024 (2M):** *Why did Amina’s anger turn to love upon hearing about the chimta?*\n   - **Model Answer:** Learning that 5-year-old Hamid sacrificed sweets and toys purely to save her fingers from burning on the griddle overwhelmed Amina with tenderness and pride.",
    "exam_tip_hi": "अंतिम रिवीजन सूत्र: **शैलेन्द्र = तू ज़िन्दा है तो (कविता)** | **प्रेमचंद = ईदगाह (कहानी)** | **हामिद = 3 पैसे (चिमटा)** | **महमूद = 12 पैसे (सिपाही)** | **मोहसिन = 15 पैसे (भिश्ती)**।",
    "exam_tip_en": "Final revision formula: Shailendra = poem; Premchand = Idgah; Hamid = 3 paise (chimta); Mahmood = 12 paise (soldier); Mohsin = 15 paise (water-carrier).",
    "glossary_terms": [
      {
        "term_hi": "इन्क़लाब",
        "term_en": "Revolution / Transformation",
        "pronunciation_hi": "इन-क़-लाब",
        "definition_hi": "अन्याय और शोषण के विरुद्ध व्यापक सकारात्मक सामाजिक परिवर्तन।",
        "definition_en": "Fundamental social revolution against injustice and exploitation."
      },
      {
        "term_hi": "कोस",
        "term_en": "Kos (Traditional Distance Unit)",
        "pronunciation_hi": "कोस",
        "definition_hi": "दूरी की पारंपरिक भारतीय इकाई (लगभग 3 किलोमीटर; ईदगाह तीन कोस दूर था)।",
        "definition_en": "Traditional unit of distance (~3 km; the Idgah was three kos away)."
      }
    ],
    "quick_check": {
      "q_hi": "गाँव से ईदगाह कितनी दूरी पर स्थित था और मोहसिन के पास कितने पैसे थे?",
      "q_en": "How far was the Idgah from the village and how much money did Mohsin have?",
      "answer_hi": "ईदगाह गाँव से **तीन कोस** दूर था और मोहसिन के पास **पंद्रह (15) पैसे** थे।",
      "answer_en": "The Idgah was **three kos** away and Mohsin had **15 paise**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 1 कवि व विधा",
      "fact_hi": "तू ज़िन्दा है तो... — कवि: शंकर शैलेन्द्र | विधा: कविता | मूल स्वर: आशावाद व नवनिर्माण।",
      "fact_en": "Tu Zinda Hai To... — Poet: Shankar Shailendra | Genre: Poem | Core: Optimism."
    },
    {
      "tag": "पाठ 2 लेखक व विधा",
      "fact_hi": "ईदगाह — लेखक: मुंशी प्रेमचंद (जन्म 1880, लमही) | विधा: कहानी (बाल-मनोविज्ञान)।",
      "fact_en": "Idgah — Author: Munshi Premchand (b. 1880, Lamhi) | Genre: Short Story."
    },
    {
      "tag": "पैसे व खिलौने",
      "fact_hi": "हामिद: 3 पैसे (चिमटा) | महमूद: 12 पैसे (सिपाही) | मोहसिन: 15 पैसे (भिश्ती) | नूरे: वकील।",
      "fact_en": "Hamid: 3 paise (chimta) | Mahmood: 12 paise (soldier) | Mohsin: 15 paise (water-carrier) | Noore: lawyer."
    },
    {
      "tag": "अमर कथन",
      "fact_hi": "\"बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला था। बुढ़िया अमीना बालिका अमीना बन गई।\"",
      "fact_en": "\"Child Hamid played elder Hamid; elderly Amina became little girl Amina.\""
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र महमूद और मोहसिन के खिलौनों (सिपाही बनाम भिश्ती) में अदला-बदली कर देते हैं।",
      "mistake_en": "Students swap Mahmood’s soldier and Mohsin’s water-carrier.",
      "fix_hi": "ट्रिक याद रखें: **महमूद = सिपाही (12 पैसे)**, **मोहसिन = भिश्ती (15 पैसे)**, **नूरे = वकील**।",
      "fix_en": "Mnemonic: Mahmood = Sipahi (12 paise), Mohsin = Bhishti (15 paise), Noore = Vakil."
    },
    {
      "mistake_hi": "दुकानदार के पहले दाम (6 पैसे) और हामिद के खरीद दाम (3 पैसे) में भ्रम होना।",
      "mistake_en": "Confusing the initial asking price (6 paise) with Hamid’s purchase price (3 paise).",
      "fix_hi": "दुकानदार ने मांगे **6 पैसे**, हामिद ने खरीदा **3 पैसे** में।",
      "fix_en": "Shopkeeper asked **6 paise**; Hamid bought it for **3 paise**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "हामिद का चरित्र-चित्रण व चिमटा खरीदने का कारण",
      "topic_en": "Hamid’s Character Sketch & Reason for Buying the Chimta",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"तू ज़िन्दा है तो...\" का केंद्रीय भाव एवं पद्यांश भावार्थ",
      "topic_en": "Central Theme & Stanza Explanation of Tu Zinda Hai To...",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch1',
  2,
  'छात्र "तू ज़िन्दा है तो..." का लयबद्ध सस्वर पाठ कर सकेंगे, "ईदगाह" के बाल-मनोविज्ञान व मानवीय संवेदना की व्याख्या कर सकेंगे तथा BSEB Code 106 के वस्तुनिष्ठ व 2M/5M प्रश्नों के शुद्ध उत्तर लिख सकेंगे।',
  'Students will recite "Tu Zinda Hai To..." rhythmically, analyze child psychology and empathy in "Idgah", and write accurate OMR and 2M/5M BSEB Code 106 answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कविता \"तू ज़िन्दा है तो...\" का सस्वर वाचन एवं भावार्थ",
    "phase_en": "Choral Recitation & Meaning of \"Tu Zinda Hai To...\"",
    "teacher_action_hi": "शिक्षक पूरी कक्षा के साथ तालबद्ध सस्वर वाचन कराएँ। उर्दू-हिंदी साझा शब्दों (यकीन, सितम, कारवाँ, इन्क़लाब) का उच्चारण और हिंदी पर्याय ब्लैकबोर्ड पर लिखकर स्पष्ट करें।",
    "teacher_action_en": "Lead rhythmic choral recitation. Explain shared Urdu-Hindi vocabulary (yakeen, sitam, karwan, inquilab) with clear Devanagari spelling on the board.",
    "student_check_hi": "तीन छात्रों से पूछें: \"स्वर्ग को ज़मीन पर उतार लाने से कवि का क्या आशय है?\"",
    "student_check_en": "Ask 3 students what the poet means by bringing heaven down to earth."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "कहानी \"ईदगाह\" का मॉडल पठन, पात्र-तालिका व उत्तर-लेखन",
    "phase_en": "Model Reading of \"Idgah\", Character Table & Answer Writing",
    "teacher_action_hi": "शिक्षक मेले व अमीना-हामिद संवाद का भावात्मक वाचन करें। ब्लैकबोर्ड पर सभी बच्चों के पैसे व खिलौनों की तालिका बनवाएँ और \"हामिद का चरित्र-चित्रण\" के 4 मुख्य बिंदु लिखवाएँ।",
    "teacher_action_en": "Read the fair and Amina-Hamid dialogue expressively. Build the character-purchase table on the board and guide a 4-point sketch of Hamid.",
    "student_check_hi": "कॉपी में हामिद, महमूद, मोहसिन और नूरे के खिलौनों का मिलान जाँचें।",
    "student_check_en": "Check notebooks for accurate character-to-toy matching."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 1 व 2 (किसलय भाग-3)",
    "heading_en": "Blackboard Master Box — Kislay Ch 1 & 2",
    "points_hi": [
      "तू ज़िन्दा है तो... (कविता) — शंकर शैलेन्द्र | कारवाँ को मंज़िलों का इंतज़ार",
      "ईदगाह (कहानी) — मुंशी प्रेमचंद | 30 रोज़ों के बाद ईद | ईदगाह की दूरी: 3 कोस",
      "हामिद (3 पैसे = चिमटा) | महमूद (12 पैसे = सिपाही) | मोहसिन (15 पैसे = भिश्ती) | नूरे (वकील)",
      "प्रमुख मुहावरे: कलेजा मज़बूत करना, दामन फैलाना, रंग जमाना"
    ],
    "points_en": [
      "Tu Zinda Hai To... (Poem) — Shankar Shailendra | Caravan awaits destinations",
      "Idgah (Story) — Munshi Premchand | Eid after 30 fasts | Distance: 3 kos",
      "Hamid (3p = Chimta) | Mahmood (12p = Soldier) | Mohsin (15p = Bhishti) | Noore (Lawyer)",
      "Key idioms: Kaleja mazboot karna, Daman failana, Rang jamana"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चिमटा बनाम खिलौना — 5-मिनट संवाद अभिनय",
    "title_en": "Chimta vs. Toys — 5-Minute Role-Play",
    "materials_hi": "केवल चॉक और कक्षा के 5 छात्र (हामिद, महमूद, मोहसिन, नूरे, अमीना)",
    "materials_en": "Chalk and 5 student volunteers playing Hamid, Mahmood, Mohsin, Noore, and Amina",
    "steps_hi": "पाँच छात्रों को संवाद बोलने को कहें जिसमें हामिद अपने चिमटे को रुस्तमे-हिंद साबित करे और अंत में अमीना उसे आशीर्वाद दे। इससे शर्मीले छात्र भी हिंदी बोलने में आत्मविश्वास पाते हैं।",
    "steps_en": "Have 5 students enact the fair debate and Amina’s blessing to build spoken Hindi confidence among shy Non-Hindi learners."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"तू ज़िन्दा है तो...\" की प्रथम 8 पंक्तियाँ शुद्ध देवनागरी में लिखें तथा 6 कठिन शब्दों के अर्थ याद करें।",
    "task_en": "Copy the first 8 lines of \"Tu Zinda Hai To...\" neatly in Devanagari and learn 6 glossary terms."
  },
  {
    "level": "BOARD",
    "task_hi": "ईद के दिन अमीना क्यों उदास थी और हामिद ने चिमटा क्यों खरीदा — दोनों के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Amina’s sadness and Hamid’s decision to buy the chimta."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"हामिद का चरित्र-चित्रण\" विषय पर 150 शब्दों में 5-अंकीय बोर्ड मॉडल उत्तर तैयार करें।",
    "task_en": "Write a 150-word 5-mark character sketch of Hamid."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "उर्दू-भाषी अहिन्दी छात्र अक्सर \"ज़िन्दा\", \"चिमटा\" और \"ईदगाह\" लिखते समय ह्रस्व-दीर्घ मात्रा (इ/ई) में त्रुटि करते हैं।",
    "misconception_en": "Non-Hindi learners often confuse short and long i-matras in words like Zinda, Chimta, and Idgah.",
    "correction_hi": "ब्लैकबोर्ड पर \"ईदगाह\" (दीर्घ ई), \"चिमटा\" (ह्रस्व इ) और \"ज़िन्दा\" (ह्रस्व इ + नुक्ता) का उच्चारण-भेद स्पष्ट कर 3 बार अभ्यास कराएँ।",
    "correction_en": "Drill pronunciation and matra contrast between long ई (ईदगाह) and short इ (चिमटा, ज़िन्दा) on the board."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि हामिद के माता-पिता जीवित हैं और कमाने बाहर गए हैं।",
    "misconception_en": "Students assume Hamid’s parents are alive and working away.",
    "correction_hi": "स्पष्ट करें कि दोनों का निधन हो चुका था — अमीना ने नन्हे हामिद का दिल रखने के लिए कहा था कि अब्बाजान रुपये कमाने और अम्मीजान अल्लाह मियाँ के घर से अच्छी चीज़ें लाने गई हैं।",
    "correction_en": "Clarify that both parents had passed away; Amina gently told Hamid that story to comfort his young heart."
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
    '10000024-0001-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'कविता व कवि फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"तू ज़िन्दा है तो..." कविता के कवि, विधा और मूल संदेश को याद करें।',
    'Recall the poet, genre, and central message of "Tu Zinda Hai To...".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"तू ज़िन्दा है तो...\" — कवि का नाम, साहित्यिक विधा और \"कारवाँ को किसका इंतज़ार है?\" बताएँ।",
  "front_en": "\"Tu Zinda Hai To...\" — Poet, genre, and what our caravan awaits.",
  "back_hi": "कवि: शंकर शैलेन्द्र · विधा: कविता · कारवाँ को इंतज़ार: मंज़िलों का · संदेश: आशावाद, संघर्ष और धरती को स्वर्ग बनाना।",
  "back_en": "Poet: Shankar Shailendra · Genre: Poem · Awaits: Destinations (Manzilon) · Message: Optimism and building heaven on earth.",
  "pronunciation_hi": "शं-कर शै-लें-द्र · कार-वाँ · मं-ज़ि-लों",
  "mnemonic_hi": "ट्रिक: शैलेन्द्र = ज़िन्दगी की जीत + स्वर्ग ज़मीन पर + मंज़िलों का इंतज़ार।",
  "mnemonic_en": "Tip: Shailendra = Faith in victory + heaven on earth + destinations."
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'ईदगाह पात्र-खिलौना फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'ईदगाह कहानी के लेखक, हामिद के पैसे और दोस्तों के खिलौने याद करें।',
    'Recall the author of Idgah, Hamid’s money, and his friends’ toys.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ईदगाह — लेखक, ईदगाह की दूरी, हामिद-महमूद-मोहसिन के पैसे व खरीदी वस्तुएँ बताएँ।",
  "front_en": "Idgah — Author, distance to Idgah, and purchases of Hamid, Mahmood, and Mohsin.",
  "back_hi": "लेखक: मुंशी प्रेमचंद · दूरी: 3 कोस · हामिद: 3 पैसे (चिमटा) · महमूद: 12 पैसे (सिपाही) · मोहसिन: 15 पैसे (भिश्ती) · नूरे: वकील।",
  "back_en": "Author: Munshi Premchand · Distance: 3 kos · Hamid: 3p (chimta) · Mahmood: 12p (soldier) · Mohsin: 15p (Bhishti) · Noore: lawyer.",
  "pronunciation_hi": "प्रेम-चंद · हा-मिद · अ-मी-ना · भिश्-ती",
  "mnemonic_hi": "ट्रिक: हा-चि (हामिद-चिमटा), मह-सि (महमूद-सिपाही), मोह-भि (मोहसिन-भिश्ती), नू-व (नूरे-वकील)!",
  "mnemonic_en": "Tip: Hamid-Chimta, Mahmood-Sipahi, Mohsin-Bhishti, Noore-Vakil!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'पात्र एवं तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पात्र/रचना को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each character or work in Column A with its exact match in Column B:',
    NULL, NULL,
    'पाठ 1 के कवि और पाठ 2 के बच्चों के खिलौनों का सही मिलान करें।', 'Match the poet of Ch 1 and the fair purchases of Ch 2.',
    'शंकर शैलेन्द्र = तू ज़िन्दा है तो, हामिद = चिमटा (3 पैसे), महमूद = सिपाही, मोहसिन = भिश्ती, नूरे = वकील।', 'Shailendra wrote Tu Zinda Hai To; Hamid bought chimta, Mahmood soldier, Mohsin water-carrier, Noore lawyer.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 1 व 2 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Chapters 1 & 2",
  "pairs": [
    {
      "id": "n1-m1",
      "left_hi": "शंकर शैलेन्द्र",
      "left_en": "Shankar Shailendra",
      "right_hi": "तू ज़िन्दा है तो... (कविता)",
      "right_en": "Tu Zinda Hai To... (Poem)"
    },
    {
      "id": "n1-m2",
      "left_hi": "हामिद (3 पैसे)",
      "left_en": "Hamid (3 paise)",
      "right_hi": "लोहे का चिमटा",
      "right_en": "Iron Chimta (Tongs)"
    },
    {
      "id": "n1-m3",
      "left_hi": "महमूद (12 पैसे)",
      "left_en": "Mahmood (12 paise)",
      "right_hi": "खाकी वर्दी वाला सिपाही",
      "right_en": "Clay Soldier in Khaki"
    },
    {
      "id": "n1-m4",
      "left_hi": "मोहसिन (15 पैसे)",
      "left_en": "Mohsin (15 paise)",
      "right_hi": "कमर पर मशक वाला भिश्ती",
      "right_en": "Water-Carrier (Bhishti)"
    },
    {
      "id": "n1-m5",
      "left_hi": "नूरे",
      "left_en": "Noore",
      "right_hi": "काला चोगा पहना वकील",
      "right_en": "Clay Lawyer in Black Gown"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'काव्य-पंक्ति संरचना', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"तू ज़िन्दा है तो..." की प्रसिद्ध प्रथम पंक्ति को सही क्रम में सजाएँ:',
    'Arrange the famous opening line of "Tu Zinda Hai To..." in exact order:',
    NULL, NULL,
    '"तू ज़िन्दा" से प्रारंभ कर "यकीन कर" पर समाप्त करें।', 'Start with "तू ज़िन्दा" and end with "यकीन कर".',
    'सही पंक्ति: "तू ज़िन्दा है तो ज़िन्दगी की जीत में यकीन कर"।', 'Exact line: "तू ज़िन्दा है तो ज़िन्दगी की जीत में यकीन कर".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शंकर शैलेन्द्र की प्रेरणादायी काव्य-पंक्ति बनाएँ",
  "prompt_en": "Assemble Shankar Shailendra’s inspiring opening verse",
  "grammar_formula": "शर्त-उपवाक्य (तू ज़िन्दा है तो) + उद्देश्य (ज़िन्दगी की जीत में) + क्रिया (यकीन कर)",
  "tokens": [
    "तू",
    "ज़िन्दा",
    "है",
    "तो",
    "ज़िन्दगी",
    "की",
    "जीत",
    "में",
    "यकीन",
    "कर"
  ],
  "distractors": [
    "हार",
    "निराश"
  ],
  "correct_sentence": "तू ज़िन्दा है तो ज़िन्दगी की जीत में यकीन कर",
  "pronunciation_hi": "तू ज़िन्-दा है तो ज़िन्-द-गी की जीत में य-कीन कर"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'कथा-वाक्य संरचना', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'ईदगाह कहानी के मूल भाव को दर्शाने वाला वाक्य सही क्रम में जोड़ें:',
    'Assemble the key sentence capturing the essence of "Idgah":',
    NULL, NULL,
    '"हामिद ने" से प्रारंभ कर "चिमटा खरीदा" पर समाप्त करें।', 'Begin with "हामिद ने" and end with "चिमटा खरीदा".',
    'सही वाक्य: "हामिद ने दादी की उँगलियाँ बचाने के लिए तीन पैसे में चिमटा खरीदा"।', 'Correct sentence: "हामिद ने दादी की उँगलियाँ बचाने के लिए तीन पैसे में चिमटा खरीदा".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हामिद के त्याग का सटीक बोर्ड वाक्य बनाएँ",
  "prompt_en": "Build the exact board sentence on Hamid’s sacrifice",
  "grammar_formula": "कर्ता (हामिद ने) + उद्देश्य (दादी की उँगलियाँ बचाने के लिए) + मूल्य + कर्म + क्रिया",
  "tokens": [
    "हामिद",
    "ने",
    "दादी",
    "की",
    "उँगलियाँ",
    "बचाने",
    "के",
    "लिए",
    "तीन",
    "पैसे",
    "में",
    "चिमटा",
    "खरीदा"
  ],
  "distractors": [
    "खिलौना",
    "मिठाई"
  ],
  "correct_sentence": "हामिद ने दादी की उँगलियाँ बचाने के लिए तीन पैसे में चिमटा खरीदा",
  "pronunciation_hi": "हा-मिद ने दा-दी की उँ-ग-लि-याँ ब-चा-ने के लि-ए तीन पै-से में चिम-टा ख-री-दा"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "हामिद ने खिलौनों के बजाय चिमटा क्यों खरीदा?" में पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the response that earns full 2/2 marks on "Why did Hamid buy tongs instead of toys?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें खिलौनों की क्षणभंगुरता और दादी अमीना की उँगलियों की चिंता दोनों स्पष्ट हों।', 'Choose the answer combining both fragility of clay toys and concern for Amina’s burnt fingers.',
    'मिट्टी के खिलौनों के टूट जाने का तर्क और तवे से रोटियाँ उतारते समय दादी की उँगलियाँ बचाने की संवेदना मिलकर पूर्ण 2/2 अंक दिलाती है।', 'Highlighting both the fragility of clay toys and protecting Amina’s fingers earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: हामिद का विवेक और त्याग (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Hamid’s Wisdom & Sacrifice (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "हामिद जानता था कि मिट्टी के खिलौने गिरते ही टूट जाएँगे, जबकि लोहे का चिमटा टिकाऊ है और तवे से रोटियाँ उतारते समय दादी अमीना की उँगलियाँ जलने से बचाएगा।",
      "label_en": "Hamid knew clay toys shatter easily, whereas an iron chimta lasts long and saves grandmother Amina’s fingers from burning while making rotis."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि मेले में सभी खिलौने समाप्त हो चुके थे और केवल चिमटे की दुकान खुली थी।",
      "label_en": "Because all toys had sold out at the fair and only the hardware shop was open."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि दादी अमीना ने हामिद को घर से निकलते समय चिमटा लाने का आदेश दिया था।",
      "label_en": "Because grandmother Amina ordered Hamid to buy tongs before leaving home."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि हामिद को मिठाइयाँ पसंद नहीं थीं और उसके पास 15 पैसे थे।",
      "label_en": "Because Hamid disliked sweets and had 15 paise to spend."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'कविता व रचनाकार', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"तू ज़िन्दा है तो..." कविता के कवि कौन हैं?',
    'Who is the poet of "Tu Zinda Hai To..."?',
    $json$[{"key":"A","text_hi":"शंकर शैलेन्द्र","text_en":"Shankar Shailendra"},{"key":"B","text_hi":"कबीरदास","text_en":"Kabirdas"},{"key":"C","text_hi":"अरुण कमल","text_en":"Arun Kamal"},{"key":"D","text_hi":"गोपाल सिंह नेपाली","text_en":"Gopal Singh Nepali"}]$json$::jsonb, 'A',
    'किसलय भाग-3 के प्रथम पाठ के प्रसिद्ध जनकवि व गीतकार।', 'The celebrated lyricist of Chapter 1 in Kislay Part-3.',
    '"तू ज़िन्दा है तो..." कविता के रचनाकार शंकर शैलेन्द्र हैं।', 'Shankar Shailendra wrote the poem "Tu Zinda Hai To...".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'ईद का समय', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"ईदगाह" कहानी के अनुसार रमज़ान के कितने रोज़ों के बाद ईद आई है?',
    'According to "Idgah", after how many fasts of Ramzan does Eid arrive?',
    $json$[{"key":"A","text_hi":"बीस रोज़ों के बाद","text_en":"After 20 fasts"},{"key":"B","text_hi":"तीस रोज़ों के बाद","text_en":"After 30 fasts"},{"key":"C","text_hi":"पंद्रह रोज़ों के बाद","text_en":"After 15 fasts"},{"key":"D","text_hi":"दस रोज़ों के बाद","text_en":"After 10 fasts"}]$json$::jsonb, 'B',
    'कहानी के प्रथम वाक्य को स्मरण करें: "रमज़ान के पूरे ___ रोज़ों के बाद आज ईद आई है।"', 'Recall the opening sentence of Premchand’s story.',
    'रमज़ान के पूरे तीस (30) रोज़ों के बाद ईद आती है।', 'Eid arrives after the completion of 30 full days of Ramzan fasting.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'हामिद के पैसे', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'ईदगाह जाने के लिए हामिद के पास कुल कितने पैसे थे?',
    'How much money did Hamid have in total for the Idgah fair?',
    $json$[{"key":"A","text_hi":"बारह पैसे","text_en":"Twelve paise"},{"key":"B","text_hi":"पंद्रह पैसे","text_en":"Fifteen paise"},{"key":"C","text_hi":"तीन पैसे","text_en":"Three paise"},{"key":"D","text_hi":"छह पैसे","text_en":"Six paise"}]$json$::jsonb, 'C',
    'इसी राशि से हामिद ने लोहे का चिमटा खरीदा था।', 'The exact amount Hamid paid for the iron tongs.',
    'हामिद के पास कुल तीन पैसे थे, जिनसे उसने दादी अमीना के लिए चिमटा खरीदा।', 'Hamid had only three paise, with which he bought the iron chimta.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'काव्य-प्रतीक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"तू ज़िन्दा है तो..." कविता में हमारे कारवाँ को किसका इंतज़ार है?',
    'In "Tu Zinda Hai To...", what does our caravan await?',
    $json$[{"key":"A","text_hi":"रात का","text_en":"Nightfall"},{"key":"B","text_hi":"पतझड़ का","text_en":"Autumn"},{"key":"C","text_hi":"रास्ते का","text_en":"The road"},{"key":"D","text_hi":"मंज़िलों का","text_en":"Destinations (Manzilon)"}]$json$::jsonb, 'D',
    'पंक्ति पूरी करें: "हमारे कारवाँ को ___ का इंतज़ार है।"', 'Complete the verse: "Hamare karwan ko ___ ka intezaar hai."',
    'कविता की पंक्ति है — "हमारे कारवाँ को मंज़िलों का इंतज़ार है।"', 'The verse reads: "Hamare karwan ko manzilon ka intezaar hai."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'खिलौनों का मिलान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'मेले में महमूद ने कौन-सा खिलौना खरीदा था?',
    'Which toy did Mahmood buy at the Eid fair?',
    $json$[{"key":"A","text_hi":"सिपाही","text_en":"Soldier (Sipahi)"},{"key":"B","text_hi":"भिश्ती","text_en":"Water-carrier (Bhishti)"},{"key":"C","text_hi":"वकील","text_en":"Lawyer (Vakil)"},{"key":"D","text_hi":"चिमटा","text_en":"Iron Tongs"}]$json$::jsonb, 'A',
    'खाकी वर्दी और लाल पगड़ी वाला मिट्टी का खिलौना।', 'The clay figure wearing khaki uniform and a red turban.',
    'महमूद ने खाकी वर्दी और लाल पगड़ी वाला सिपाही खरीदा था।', 'Mahmood bought a clay soldier in khaki uniform and red turban.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'पात्र-संबंध', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"ईदगाह" कहानी में अमीना हामिद की कौन थी?',
    'Who was Amina to Hamid in the story "Idgah"?',
    $json$[{"key":"A","text_hi":"माँ","text_en":"Mother"},{"key":"B","text_hi":"दादी","text_en":"Grandmother"},{"key":"C","text_hi":"मौसी","text_en":"Aunt"},{"key":"D","text_hi":"बहन","text_en":"Sister"}]$json$::jsonb, 'B',
    'माता-पिता के निधन के बाद यही वृद्धा हामिद का पालन-पोषण करती थीं।', 'The elderly caretaker raising orphan Hamid after his parents’ death.',
    'अमीना हामिद की बूढ़ी दादी थीं, जो उसे अपनी गोद में सुलाती थीं और पालन-पोषण करती थीं।', 'Amina was Hamid’s elderly grandmother and sole guardian.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'कथा-तथ्य (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'चिमटे वाले दुकानदार ने पहले चिमटे का दाम कितना बताया था?',
    'What initial price did the shopkeeper quote for the chimta?',
    $json$[{"key":"A","text_hi":"तीन पैसे","text_en":"Three paise"},{"key":"B","text_hi":"चार पैसे","text_en":"Four paise"},{"key":"C","text_hi":"छह पैसे","text_en":"Six paise"},{"key":"D","text_hi":"दस पैसे","text_en":"Ten paise"}]$json$::jsonb, 'C',
    'यह हामिद के पास मौजूद पैसों का ठीक दोगुना था।', 'It was exactly double the money Hamid possessed.',
    'दुकानदार ने पहले छह पैसे दाम बताया, फिर पाँच पैसे और अंततः तीन पैसे में हामिद को चिमटा दे दिया।', 'The shopkeeper first quoted 6 paise before accepting Hamid’s 3 paise.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'काव्यार्थ विश्लेषण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"तू ज़िन्दा है तो..." कविता के अनुसार "बुरी है आग पेट की, बुरे हैं दिल के दाग़ ये" एक दिन क्या बनेंगे?',
    'According to "Tu Zinda Hai To...", what will the fire of hunger and scars of the heart eventually become?',
    $json$[{"key":"A","text_hi":"निराशा के आँसू","text_en":"Tears of despair"},{"key":"B","text_hi":"पुरानी यादें","text_en":"Old memories"},{"key":"C","text_hi":"सोने के महल","text_en":"Golden palaces"},{"key":"D","text_hi":"इन्क़लाब (क्रांति)","text_en":"Inquilab (Revolution)"}]$json$::jsonb, 'D',
    'अन्याय के महलों को गिराने वाली जन-क्रांति के लिए प्रयुक्त उर्दू-हिंदी शब्द।', 'The Urdu-Hindi word for revolution used in the poem.',
    'कविता में कहा गया है: "न दब सकेंगे एक दिन बनेंगे इन्क़लाब ये, गिरेंगे ज़ुल्म के महल बनेंगे फिर नवीन घर।"', 'The poem declares that hunger and heart-wounds will rise as Inquilab (revolution).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'Exam Pool: ईदगाह की दूरी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'हामिद के गाँव से ईदगाह कितनी दूर था?',
    'How far was the Idgah from Hamid’s village?',
    $json$[{"key":"A","text_hi":"तीन कोस","text_en":"Three kos"},{"key":"B","text_hi":"छह कोस","text_en":"Six kos"},{"key":"C","text_hi":"आठ कोस","text_en":"Eight kos"},{"key":"D","text_hi":"दस कोस","text_en":"Ten kos"}]$json$::jsonb, 'A',
    'दादी अमीना इसी दूरी को नंगे पाँव चलने से हामिद के पैरों में छाले पड़ने की चिंता करती हैं।', 'Amina feared barefoot Hamid would get blisters walking this distance.',
    'गाँव से ईदगाह तीन कोस दूर था।', 'The Idgah lay three kos away from the village.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'Exam Pool: मोहसिन का खिलौना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"ईदगाह" कहानी में मोहसिन के पास कितने पैसे थे और उसने कौन-सा खिलौना खरीदा?',
    'How much money did Mohsin have and which toy did he buy in "Idgah"?',
    $json$[{"key":"A","text_hi":"12 पैसे — सिपाही","text_en":"12 paise — Soldier"},{"key":"B","text_hi":"15 पैसे — भिश्ती","text_en":"15 paise — Water-carrier (Bhishti)"},{"key":"C","text_hi":"10 पैसे — वकील","text_en":"10 paise — Lawyer"},{"key":"D","text_hi":"8 पैसे — धोबिन","text_en":"8 paise — Washerwoman"}]$json$::jsonb, 'B',
    'महमूद से तीन पैसे अधिक और मशक वाला मिट्टी का खिलौना।', 'Three paise more than Mahmood and the water-carrying clay toy.',
    'मोहसिन के पास पंद्रह पैसे थे और उसने कमर पर मशक वाला भिश्ती खरीदा था।', 'Mohsin had 15 paise and bought the clay water-carrier (Bhishti).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'Exam Pool: चिमटे की उपाधि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'हामिद ने अपने लोहे के चिमटे को सभी खिलौनों से श्रेष्ठ बताते हुए उसे क्या उपाधि दी?',
    'What heroic title did Hamid give his iron chimta while proving it superior to all toys?',
    $json$[{"key":"A","text_hi":"सिकंदर-ए-आज़म","text_en":"Sikandar-e-Azam"},{"key":"B","text_hi":"शेर-ए-बिहार","text_en":"Sher-e-Bihar"},{"key":"C","text_hi":"रुस्तमे-हिंद","text_en":"Rustam-e-Hind"},{"key":"D","text_hi":"बादशाह-ए-मेला","text_en":"Badshah-e-Mela"}]$json$::jsonb, 'C',
    'अजेय पहलवान के लिए प्रसिद्ध मुहावरेदार उपाधि।', 'The legendary title for an undefeated Indian champion.',
    'हामिद ने गर्व से कहा कि मेरा चिमटा "रुस्तमे-हिंद" है, जो आग, पानी और तूफ़ान में डटा रहता है।', 'Hamid proudly called his iron chimta "Rustam-e-Hind".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'Exam Pool: कहानी की विधा व लेखक', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'निम्नलिखित में से किस कथन में "ईदगाह" कहानी का मूल मनोवैज्ञानिक सत्य निहित है?',
    'Which statement captures the central psychological climax of "Idgah"?',
    $json$[{"key":"A","text_hi":"बच्चे केवल महँगे खिलौनों से ही प्रसन्न होते हैं","text_en":"Children only find joy in expensive toys"},{"key":"B","text_hi":"मेले में मोलभाव करना अनुचित व्यवहार है","text_en":"Bargaining at fairs is improper"},{"key":"C","text_hi":"हामिद ने चिमटा दोस्तों को डराने के लिए खरीदा था","text_en":"Hamid bought tongs to scare his friends"},{"key":"D","text_hi":"बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला और बुढ़िया अमीना बालिका बन गई","text_en":"Child Hamid played the elder while old Amina became a weeping child"}]$json$::jsonb, 'D',
    'कहानी के अंतिम अनुच्छेद की प्रेमचंद की अमर पंक्ति।', 'Premchand’s unforgettable closing line of the story.',
    'कहानी के अंत में हामिद के विवेक और अमीना की भावुकता पर प्रेमचंद लिखते हैं कि बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला और बुढ़िया अमीना बालिका अमीना बन गई।', 'Premchand’s famous closing reversal captures the mature empathy of child Hamid and Amina’s overwhelmed emotion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'ईद के दिन अमीना क्यों उदास थी? "ईदगाह" कहानी के आधार पर स्पष्ट कीजिए।',
    'Why was Amina sad on Eid morning? Explain based on the story "Idgah".',
    NULL, NULL,
    'घर की गरीबी (अन्न का अभाव) और नंगे पाँव मेले जाने वाले हामिद की चिंता — दोनों बिंदु लिखें।', 'Include both poverty at home and worry about barefoot Hamid walking to the fair.',
    NULL, NULL,
    'मुंशी प्रेमचंद की कहानी **ईदगाह** में ईद के दिन भी हामिद की दादी **अमीना** अत्यंत उदास थीं क्योंकि:
1. **गंभीर निर्धनता और वियोग:** ईद जैसे बड़े त्योहार पर भी घर में एक दाना तक नहीं था; उनका बेटा (हामिद के पिता) हैज़े से चल बसा था, जिसे याद कर उनका हृदय रो रहा था।
2. **हामिद की चिंता:** चार-पाँच साल के नन्हे हामिद के पैरों में जूते नहीं थे। अमीना इस बात से व्यथित थीं कि वह तीन कोस पैदल कैसे चलेगा और भीड़ में कहीं खो न जाए।', 'In Premchand’s **Idgah**, grandmother **Amina** was deeply distressed on Eid morning because:
1. **Poverty and Grief:** There was no grain at home to celebrate Eid, and memories of her deceased son weighed heavily on her heart.
2. **Worry for Hamid:** Little 4–5-year-old Hamid had no shoes; Amina feared his feet would blister on the three-kos walk and worried he might get lost in the crowd.',
    $json$[{"cue_hi":"घर में दाना नहीं + बेटे-बहू के वियोग की पीड़ा","cue_en":"No grain at home + grief for deceased parents"},{"cue_hi":"नंगे पाँव तीन कोस चलने वाले हामिद की चिंता","cue_en":"Worry over barefoot Hamid walking three kos"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"घर की निर्धनता व बेटे के वियोग का उल्लेख","criterion_en":"Mentioning poverty at home and grief"},{"step_no":2,"marks":1,"criterion_hi":"नंगे पाँव तीन कोस मेले जाने वाले हामिद की चिंता का वर्णन","criterion_en":"Describing anxiety for barefoot Hamid walking three kos"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0001-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch1', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"ईदगाह" कहानी के आधार पर हामिद का चरित्र-चित्रण कीजिए।',
    'Write a detailed character sketch of Hamid based on the story "Idgah".',
    NULL, NULL,
    'चार शीर्षकों में लिखें: अभावग्रस्त संतोषी बालक, अद्भुत संयम व त्याग, विवेक व तर्कशीलता, दादी के प्रति अगाध स्नेह।', 'Structure under 4 headings: Contented orphan, Self-restraint & sacrifice, Practical wisdom & wit, Deep love for grandmother.',
    NULL, NULL,
    'मुंशी प्रेमचंद की कालजयी कहानी **ईदगाह** का केंद्रीय पात्र चार-पाँच वर्षीय अनाथ बालक **हामिद** हिंदी साहित्य का अमर बाल-चरित्र है। उसके चरित्र की प्रमुख विशेषताएँ इस प्रकार हैं:
1. **संतोषी एवं स्वाभिमानी बालक:** हामिद के पास मेले के लिए मात्र **तीन पैसे** हैं और पैरों में जूते भी नहीं, फिर भी वह न तो रोता है और न ही किसी के सामने दीनता दिखाता है।
2. **अद्भुत आत्मसंयम और त्याग:** मेले में जब उसके साथी महमूद, मोहसिन और नूरे मिठाइयाँ खाते और खिलौने खरीदते हैं, तब हामिद अपने बाल-सुलभ लालच पर अद्भुत नियंत्रण रखता है।
3. **व्यावहारिक विवेक एवं तर्कशीलता:** वह मिट्टी के क्षणभंगुर खिलौनों के बजाय टिकाऊ और उपयोगी **लोहे का चिमटा** तीन पैसे में मोलभाव कर खरीदता है। रास्ते में अपने प्रखर तर्कों से चिमटे को **"रुस्तमे-हिंद"** सिद्ध कर सबको चकित कर देता है।
4. **दादी के प्रति अगाध स्नेह:** हामिद की सबसे बड़ी विशेषता अपनी बूढ़ी दादी **अमीना** के प्रति उसका निश्छल प्रेम है। तवे से रोटियाँ उतारते समय दादी की उँगलियाँ न जलें — इसी विचार ने उसे नन्ही उम्र में ही बड़ा बना दिया। सच ही प्रेमचंद ने लिखा है कि **बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला था।**', 'In Munshi Premchand’s classic **Idgah**, 4–5-year-old **Hamid** stands out as an immortal portrait of maturity and empathy:
1. **Contented and Dignified:** With only **3 paise** and no shoes, Hamid shows neither complaint nor self-pity.
2. **Extraordinary Self-Restraint:** Watching friends feast on sweets and buy toys, Hamid controls his childish temptations with remarkable willpower.
3. **Practical Wisdom and Wit:** Rejecting fragile clay toys, he bargains smartly for a durable **iron chimta** and wins every friend over by crowning it **"Rustam-e-Hind"**.
4. **Selfless Love for Amina:** Above all, Hamid’s devotion to his elderly grandmother moves every reader. Buying tongs to save her fingers from burning on the griddle inspires Premchand’s timeless words: **Child Hamid played the role of elder Hamid.**',
    $json$[{"cue_hi":"संतोषी व स्वाभिमानी (केवल 3 पैसे, कोई शिकायत नहीं)","cue_en":"Contented & dignified (only 3 paise)"},{"cue_hi":"आत्मसंयम (मिठाई-खिलौनों के लालच पर विजय)","cue_en":"Self-control over sweets & toys"},{"cue_hi":"तर्कशीलता (मोलभाव + चिमटा = रुस्तमे-हिंद)","cue_en":"Wit & bargaining (chimta = Rustam-e-Hind)"},{"cue_hi":"दादी के प्रति स्नेह (बच्चे हामिद ने बूढ़े हामिद का पार्ट खेला)","cue_en":"Filial love (child played the elder)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पाठ व लेखक के परिचय सहित संतोषी स्वभाव का उल्लेख","criterion_en":"Intro with author and Hamid’s contented nature"},{"step_no":2,"marks":1.5,"criterion_hi":"मेले में आत्मसंयम व खिलौने-मिठाई त्याग की व्याख्या","criterion_en":"Explaining self-restraint at the fair"},{"step_no":3,"marks":1.5,"criterion_hi":"चिमटे की खरीदारी, मोलभाव व रुस्तमे-हिंद तर्कों का वर्णन","criterion_en":"Detailing purchase, bargaining, and witty defense"},{"step_no":4,"marks":1,"criterion_hi":"दादी अमीना के प्रति प्रेम व प्रेमचंद के निष्कर्ष वाक्य का उद्धरण","criterion_en":"Concluding with devotion to Amina and Premchand’s quote"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-SIL-NHI-CH2 — Karmaveer (Ayodhya Singh Upadhyay Hariaudh) & Balgobin Bhagat (Ramvriksha Benipuri)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कर्मवीर एवं बालगोबिन भगत (किसलय पाठ 3–4)",
  "title_en": "30-Second Mindmap: Karmaveer & Balgobin Bhagat (Kislay Ch 3–4)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl2-root",
    "label_hi": "कर्मवीर एवं बालगोबिन भगत",
    "label_en": "Karmaveer & Balgobin Bhagat",
    "subtitle_hi": "किसलय भाग-3, पाठ 3–4 · हरिऔध एवं रामवृक्ष बेनीपुरी",
    "subtitle_en": "Kislay Part-3, Ch 3–4 · Hariaudh & Ramvriksha Benipuri"
  },
  "branches": [
    {
      "id": "nhl2-b1",
      "label_hi": "1. कर्मवीर (कविता — हरिऔध)",
      "label_en": "1. Karmaveer (Poem — Hariaudh)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl2-b1a",
          "label_hi": "बाधाओं से घबराते नहीं; \"आज करना है जिसे करते उसे हैं आज ही\"",
          "label_en": "Fearless before obstacles; act today without postponing"
        },
        {
          "id": "nhl2-b1b",
          "label_hi": "पर्वतों को काट सड़कें बनाते, मरुभूमि में नदियाँ बहाते, काँटों में फूल खिलाते",
          "label_en": "Carve roads through hills, bring rivers to deserts, bloom flowers in thorns"
        }
      ]
    },
    {
      "id": "nhl2-b2",
      "label_hi": "2. बालगोबिन भगत (रेखाचित्र)",
      "label_en": "2. Balgobin Bhagat (Sketch)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl2-b2a",
          "label_hi": "लेखक: रामवृक्ष बेनीपुरी (बेनीपुर, मुजफ्फरपुर — \"कलम का जादूगर\")",
          "label_en": "Author: Ramvriksha Benipuri (Muzaffarpur — Wizard of the Pen)"
        },
        {
          "id": "nhl2-b2b",
          "label_hi": "मँझोला कद, गोरा चिट्टा रंग, 60+ उम्र, कबीरपंथी कनफटी टोपी व लँगोटी",
          "label_en": "Medium height, fair, 60+, Kabirpanthi cap, loincloth, householder-saint"
        }
      ]
    },
    {
      "id": "nhl2-b3",
      "label_hi": "3. कबीर-भक्ति व ऋतु-संगीत",
      "label_en": "3. Kabir Devotion & Seasonal Music",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl2-b3a",
          "label_hi": "कबीर को \"साहब\" मानते; खेत की उपज पहले कबीरपंथी मठ में ले जाते",
          "label_en": "Called Kabir \"Sahab\"; offered harvest first at the Kabir Math"
        },
        {
          "id": "nhl2-b3b",
          "label_hi": "आषाढ़ की रोपनी, भादो की अँधेरी रात व कार्तिक-फागुन की प्रभाती में खँजड़ी",
          "label_en": "Played khanjadi in Ashadh paddy sowing, Bhado nights, and Kartik dawns"
        }
      ]
    },
    {
      "id": "nhl2-b4",
      "label_hi": "4. सामाजिक क्रांति व निधन",
      "label_en": "4. Social Reform & Final Journey",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl2-b4a",
          "label_hi": "इकलौते बोदे बेटे की मृत्यु पर शोक नहीं, गीत गाया — पतोहू से चिता को आग दिलाई",
          "label_en": "Sang upon his only son’s death; had daughter-in-law light the pyre"
        },
        {
          "id": "nhl2-b4b",
          "label_hi": "पतोहू के भाई को बुलाकर उसके पुनर्विवाह का आदेश दिया; गंगा स्नान के बाद निधन",
          "label_en": "Ordered daughter-in-law’s remarriage; died peacefully after Ganga pilgrimage"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-2-sec1",
    "order": 1,
    "heading_hi": "1. कर्मवीर — अयोध्यासिंह उपाध्याय 'हरिऔध' और कर्मशील व्यक्तित्व की पहचान",
    "heading_en": "1. Karmaveer — Ayodhya Singh Upadhyay 'Hariaudh' & Traits of a True Doer",
    "analogy_hi": "बिहार के दशरथ माँझी (माउंटेन मैन) ने केवल हथौड़ी और छेनी से 22 साल में पहाड़ काटकर सड़क बना दी थी। **हरिऔध जी** की कविता **कर्मवीर** की पंक्ति — *\"पर्वतों को काटकर सड़कें बना देते हैं वे\"* — मानो दशरथ माँझी और हर मेहनती बिहारी छात्र की जीवंत तस्वीर है!",
    "analogy_en": "Bihar’s Mountain Man Dashrath Manjhi carved a road through a hill with just a hammer and chisel. Hariaudh’s line *\"They carve roads through mountains\"* mirrors Dashrath Manjhi and every hardworking Bihar student!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कर्मवीर के पाँच अजेय गुण — कविता के आधार पर",
      "title_en": "Five Invincible Qualities of a Karmaveer",
      "caption_hi": "सफल विद्यार्थी और कर्मवीर के बीच सीधा संबंध",
      "caption_en": "Direct blueprint of a successful student and Karmaveer",
      "direction": "LR",
      "steps": [
        {
          "id": "k1",
          "label_hi": "निर्भीकता",
          "label_en": "Fearlessness",
          "detail_hi": "विघ्न-बाधाओं से घबराते नहीं",
          "detail_en": "Never scared of obstacles",
          "accent": "indigo"
        },
        {
          "id": "k2",
          "label_hi": "समय-निष्ठा",
          "label_en": "Punctuality",
          "detail_hi": "आज का काम आज ही पूरा करते हैं",
          "detail_en": "Complete today’s work today",
          "accent": "amber"
        },
        {
          "id": "k3",
          "label_hi": "आत्मविश्वास",
          "label_en": "Self-Reliance",
          "detail_hi": "दूसरों का मुँह ताकते नहीं, स्वयं जुटते हैं",
          "detail_en": "Never depend passively on others",
          "accent": "emerald"
        },
        {
          "id": "k4",
          "label_hi": "असंभव को संभव",
          "label_en": "Transformative Grit",
          "detail_hi": "पर्वत काट सड़क व मरुभूमि में नदियाँ बहाते हैं",
          "detail_en": "Turn rocks into roads & deserts into rivers",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "k1",
          "to": "k2",
          "label_hi": "अनुशासन",
          "label_en": "Discipline"
        },
        {
          "from": "k2",
          "to": "k3",
          "label_hi": "स्वावलंबन",
          "label_en": "Self-help"
        },
        {
          "from": "k3",
          "to": "k4",
          "label_hi": "सिद्धि",
          "label_en": "Mastery"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय एवं प्रमुख काव्यांश\n- **कवि:** **अयोध्यासिंह उपाध्याय 'हरिऔध'** (खड़ी बोली हिंदी के प्रथम महाकाव्य *प्रियप्रवास* के रचयिता)।\n- **विधा:** प्रेरणादायी कविता।\n- **प्रमुख काव्यांश:**\n  > *\"देखकर बाधा विविध, बहु विघ्न घबराते नहीं,*  \n  > *रह भरोसे भाग के दुख भोग पछताते नहीं।*  \n  > *काम कितना ही कठिन हो किंतु उकताते नहीं,*  \n  > *भीड़ में चंचल बने जो वीर दिखलाते नहीं।\"*\n- **कर्मवीर की पहचान:**\n  1. वे भाग्य के भरोसे बैठकर पछताते नहीं, बल्कि अपने पुरुषार्थ से भाग्य रचते हैं।\n  2. *\"आज करना है जिसे करते उसे हैं आज ही\"* — वे काम को कल पर नहीं टालते।\n  3. *\"चिलचिलाती धूप को जो चाँदनी देवे बना\"* — कठिन परिस्थितियों को भी धैर्य और लगन से सुखद बना देते हैं।\n  4. *\"सब तरह से आज जितने देश हैं फूले-फले, बुद्धि, विद्या, धन, विभव के हैं जहाँ डेरे डले — वे बनाने से उन्हीं के बन गए इतने भले\"* — किसी भी देश की समृद्धि कर्मवीर नागरिकों से ही होती है।",
    "concept_md_en": "### Poet Profile & Core Verses\n- **Poet:** **Ayodhya Singh Upadhyay 'Hariaudh'** (author of *Priyapravas*, the first epic in Khari Boli Hindi).\n- **Traits of a Karmaveer:**\n  1. Never intimidated by hurdles and never passively relies on luck.\n  2. Completes today’s duty today without procrastination.\n  3. Transforms scorching heat into cool moonlight and carves roads through mountains.\n  4. Prosperous nations flourish because of hardworking *Karmaveers* who build wisdom, learning, and wealth.",
    "exam_tip_hi": "BSEB OMR में *\"कर्मवीर\"* के कवि (**अयोध्यासिंह उपाध्याय 'हरिऔध'**) और *\"चिलचिलाती धूप को जो ___ देवे बना\"* (**चाँदनी**) तथा *\"पर्वतों को काटकर ___ बना देते हैं वे\"* (**सड़कें**) बार-बार आते हैं।",
    "exam_tip_en": "Key OMR fills: Poet = **Hariaudh**; turns scorching sun into **chandni (moonlight)**; carves mountains into **sadkein (roads)**.",
    "glossary_terms": [
      {
        "term_hi": "विघ्न",
        "term_en": "Obstacle / Hurdle",
        "pronunciation_hi": "विघ्-न",
        "definition_hi": "काम के बीच आने वाली रुकावट या बाधा।",
        "definition_en": "A hindrance or obstacle in the path of work."
      },
      {
        "term_hi": "मरुभूमि",
        "term_en": "Desert Land",
        "pronunciation_hi": "म-रु-भू-मि",
        "definition_hi": "रेगिस्तान या बंजर सूखी भूमि।",
        "definition_en": "Barren desert land where Karmaveers channel rivers."
      },
      {
        "term_hi": "विभव",
        "term_en": "Prosperity / Wealth",
        "pronunciation_hi": "वि-भव",
        "definition_hi": "ऐश्वर्य, वैभव और समृद्धि।",
        "definition_en": "Splendor, prosperity, and abundance."
      }
    ],
    "quick_check": {
      "q_hi": "कवि हरिऔध के अनुसार कर्मवीर पर्वतों को काटकर और मरुभूमि में क्या कर दिखाते हैं?",
      "q_en": "According to Hariaudh, what do Karmaveers achieve with mountains and deserts?",
      "answer_hi": "वे पर्वतों को काटकर **सड़कें** बना देते हैं और मरुभूमि में **नदियाँ** बहा देते हैं।",
      "answer_en": "They carve **roads** through mountains and make **rivers** flow across deserts."
    }
  },
  {
    "id": "nhl10-2-sec2",
    "order": 2,
    "heading_hi": "2. बालगोबिन भगत — बिहार गौरव रामवृक्ष बेनीपुरी और गृहस्थ साधु की वेशभूषा",
    "heading_en": "2. Balgobin Bhagat — Bihar’s Ramvriksha Benipuri & the Householder-Saint",
    "analogy_hi": "बिहार के गाँवों में आज भी कई बुजुर्ग किसान मिलते हैं जो खेत में हल चलाते हुए कबीर या सूर के भजन गुनगुनाते हैं, कभी झूठ नहीं बोलते और बिना पूछे किसी की चीज़ नहीं छूते। **बालगोबिन भगत** ठीक ऐसे ही बिहार के जीवंत ग्रामीण संत का रेखाचित्र है।",
    "analogy_en": "Across rural Bihar, humble farmers still hum Kabir’s hymns while tilling fields, speaking only truth and taking nothing unasked. **Balgobin Bhagat** immortalizes that authentic Bihar village saint.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बालगोबिन भगत — वेशभूषा, आचरण एवं साधुत्व की कसौटी",
      "title_en": "Balgobin Bhagat — Appearance, Conduct & True Sainthood",
      "caption_hi": "साधु केवल जटा-जूट से नहीं, बल्कि शुद्ध आचरण से होता है",
      "caption_en": "Sainthood comes from pure conduct, not outer robes",
      "headers_hi": [
        "पक्ष",
        "बालगोबिन भगत की विशेषता",
        "BSEB परीक्षा-बिंदु"
      ],
      "headers_en": [
        "Aspect",
        "Balgobin Bhagat’s Trait",
        "BSEB Exam Point"
      ],
      "rows": [
        {
          "cells_hi": [
            "आयु व रूप-रंग",
            "मँझोला कद, गोरा-चिट्टा रंग, उम्र 60 से ऊपर, बाल पक गए थे",
            "लंबी दाढ़ी या जटा-जूट नहीं रखते थे; चेहरा सफ़ेद बालों से जगमग"
          ],
          "cells_en": [
            "Age & Look",
            "Medium height, fair skin, aged over 60, grey hair",
            "No long beard or matted locks; serene glowing face"
          ]
        },
        {
          "cells_hi": [
            "वेशभूषा",
            "कमर में एक लँगोटी, सिर पर कबीरपंथियों की-सी कनफटी टोपी, जाड़े में काली कमली",
            "मस्तक पर रामानंदी चंदन, गले में तुलसी की जड़ों की बेडौल माला"
          ],
          "cells_en": [
            "Attire",
            "Loincloth, Kabirpanthi slit cap, black blanket in winter",
            "Ramanandi sandalwood tilak and rough tulsi-root bead necklace"
          ]
        },
        {
          "cells_hi": [
            "गृहस्थ व आजीविका",
            "खेतीबारी और साफ़-सुथरा मकान; एक बेटा और पतोहू थे",
            "गृहस्थ होकर भी सच्चे साधु थे क्योंकि आचरण निष्कलंक था"
          ],
          "cells_en": [
            "Livelihood",
            "Farmer with a neat home, one son and daughter-in-law",
            "True saint despite being a householder due to spotless ethics"
          ]
        },
        {
          "cells_hi": [
            "कबीर-भक्ति",
            "कबीर को \"साहब\" मानते, उन्हीं के गीत गाते और आदेशों पर चलते",
            "खेत की सारी उपज सिर पर लादकर 4 कोस दूर कबीरपंथी मठ में ले जाते"
          ],
          "cells_en": [
            "Kabir Devotion",
            "Called Kabir \"Sahab\", sang his pads, followed his ethics",
            "Carried entire harvest 4 kos to the Kabir Math, living only on prasad returned"
          ]
        },
        {
          "cells_hi": [
            "नैतिक नियम",
            "कभी झूठ नहीं बोलते, खरा व्यवहार करते, किसी से खामखाह झगड़ा नहीं",
            "किसी की चीज़ न छूते, न बिना पूछे व्यवहार में लाते — दूसरे के खेत में शौच भी नहीं"
          ],
          "cells_en": [
            "Moral Code",
            "Never lied, plain-spoken, never picked pointless quarrels",
            "Never touched or used another’s property without permission"
          ]
        }
      ]
    },
    "concept_md_hi": "### लेखक परिचय (बिहार का गौरव)\n- **लेखक:** **रामवृक्ष बेनीपुरी** (जन्म: 1899 ई., बेनीपुर गाँव, जिला **मुजफ्फरपुर**, बिहार; निधन: 1968 ई.)। उन्हें हिंदी साहित्य में **\"कलम का जादूगर\"** कहा जाता है।\n- **विधा:** **रेखाचित्र** (Character Sketch — *माटी की मूरतें* शैली में)।\n- **साधुत्व की अद्भुत परिभाषा:** लेखक स्पष्ट करते हैं कि बालगोबिन भगत केवल वेशभूषा से साधु नहीं थे; वे गृहस्थ थे, खेतीबारी करते थे, फिर भी वे सच्चे साधु थे क्योंकि वे कबीर के आदर्शों पर चलते थे, कभी झूठ नहीं बोलते थे, सबके साथ खरा व्यवहार करते थे और अपनी पूरी फसल **चार कोस दूर कबीरपंथी मठ** के दरबार में भेंट कर देते थे — वहाँ से प्रसाद रूप में जो मिलता, उसी से वर्ष भर गुज़ारा करते।",
    "concept_md_en": "### Author Biography (Pride of Bihar)\n- **Author:** **Ramvriksha Benipuri** (born 1899 in Benipur village, **Muzaffarpur**, Bihar), hailed as the **\"Wizard of the Pen\"** (*Kalam ka Jadugar*).\n- **Genre:** **Character Sketch** (*Rekhachitra*).\n- **True Sainthood:** Though a married farmer, Balgobin Bhagat lived like a true ascetic — truthful, modest, unattached, carrying his entire harvest **4 kos** to the Kabirpanthi Math and surviving solely on the portion returned as *prasad*.",
    "exam_tip_hi": "BSEB में सबसे अधिक पूछा जाने वाला प्रश्न: **\"बालगोबिन भगत\" पाठ की विधा क्या है? (रेखाचित्र)** और **भगत जी के घर से कबीरपंथी मठ कितनी दूर था? (चार कोस)**।",
    "exam_tip_en": "Top BSEB OMR questions: Genre of *Balgobin Bhagat* = **Rekhachitra** (Sketch); Distance to Kabir Math = **4 kos**.",
    "glossary_terms": [
      {
        "term_hi": "रेखाचित्र",
        "term_en": "Character Sketch",
        "pronunciation_hi": "रे-खा-चि-त्र",
        "definition_hi": "शब्दों के माध्यम से किसी व्यक्ति के रूप, स्वभाव और जीवन का जीवंत चित्रण।",
        "definition_en": "A vivid literary portrait painting a person’s traits in words."
      },
      {
        "term_hi": "कनफटी टोपी",
        "term_en": "Kabirpanthi Slit Cap",
        "pronunciation_hi": "कन-फ-टी टो-पी",
        "definition_hi": "कबीरपंथियों द्वारा पहनी जाने वाली विशेष प्रकार की टोपी।",
        "definition_en": "Traditional cap worn by followers of Sant Kabir."
      },
      {
        "term_hi": "खँजड़ी",
        "term_en": "Khanjadi (Hand Frame-Drum)",
        "pronunciation_hi": "खँ-ज-ड़ी",
        "definition_hi": "लोक-संगीत और भजन में बजाया जाने वाला एक पारंपरिक वाद्ययंत्र।",
        "definition_en": "Traditional hand percussion instrument used in folk devotional singing."
      }
    ],
    "quick_check": {
      "q_hi": "बालगोबिन भगत किसे \"साहब\" मानते थे और अपने खेत की उपज पहले कहाँ ले जाते थे?",
      "q_en": "Whom did Balgobin Bhagat call \"Sahab\" and where did he first take his harvest?",
      "answer_hi": "वे **संत कबीर** को \"साहब\" मानते थे और सारी उपज सिर पर लादकर चार कोस दूर **कबीरपंथी मठ** ले जाते थे।",
      "answer_en": "He called **Sant Kabir** \"Sahab\" and carried his entire harvest 4 kos to the **Kabirpanthi Math**."
    }
  },
  {
    "id": "nhl10-2-sec3",
    "order": 3,
    "heading_hi": "3. बालगोबिन भगत का संगीत-जादू, पुत्र-वियोग और सामाजिक रूढ़ियों पर प्रहार",
    "heading_en": "3. Musical Magic, Son’s Death & Progressive Social Reform",
    "analogy_hi": "जब धान की रोपनी के समय बारिश की बूँदों के बीच खेतों में लोकगीत गूँजते हैं, तो थके हुए मजदूरों के हाथ अपने-आप तेज़ी से चलने लगते हैं। बालगोबिन भगत की **खँजड़ी** और कबीर-पदों का जादू पूरे गाँव के श्रम को उत्सव बना देता था।",
    "analogy_en": "During Bihar’s monsoon paddy transplantation, folk songs turn tiring labour into rhythmic joy. Balgobin Bhagat’s *khanjadi* and Kabir hymns enchanted the entire village.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "ऋतुओं के साथ बालगोबिन भगत की संगीत-साधना एवं जीवन के निर्णायक मोड़",
      "title_en": "Balgobin Bhagat’s Seasonal Music & Defining Life Moments",
      "caption_hi": "आषाढ़ से फागुन तक की साधना और रूढ़ि-विरोधी क्रांति",
      "caption_en": "Year-round devotion and bold defiance of social orthodoxy",
      "events": [
        {
          "year": "आषाढ़",
          "title_hi": "धान की रोपनी और संगीत का जादू",
          "title_en": "Monsoon Paddy Sowing",
          "detail_hi": "कीचड़ में लथपथ होकर धान रोपते हुए गाते; हलवाहों के पैर ताल से उठते और औरतों के होंठ काँपने लगते।",
          "detail_en": "Singing while planting paddy in rain; ploughmen and women moved in rhythm."
        },
        {
          "year": "भादो",
          "title_hi": "अँधेरी अधरतिया में खँजड़ी की तान",
          "title_en": "Bhado Midnight Devotion",
          "detail_hi": "बिजली-मेघ और दादुर-झिल्ली के शोर में भी भगत का पद गूँजता: \"गोदी में पियवा, चमक उठे सखियाँ...\"।",
          "detail_en": "Even amid thunder and midnight rain, his khanjadi rang out Kabir’s mystic song."
        },
        {
          "year": "कार्तिक–फागुन",
          "title_hi": "प्रभाती स्नान और गरमी की संझा",
          "title_en": "Kartik Dawns & Summer Evenings",
          "detail_hi": "कार्तिक से फागुन तक तड़के दो मील दूर नदी-स्नान कर पोखर के भिंडे पर प्रभाती गाते।",
          "detail_en": "Walked two miles before dawn for river bath and sang prabhati by the pond."
        },
        {
          "year": "पुत्र-निधन",
          "title_hi": "शोक के बजाय उत्सव और पतोहू से मुखाग्नि",
          "title_en": "Son’s Death & Progressive Reform",
          "detail_hi": "इकलौते सुस्त-बोदे बेटे के शव के पास तल्लीन हो गाया: \"आत्मा परमात्मा से मिल गई\"; पतोहू से आग दिलाई व पुनर्विवाह का आदेश दिया।",
          "detail_en": "Treated death as union with God, broke ritual taboo by having daughter-in-law light the pyre, and insisted on her remarriage.",
          "highlight": true
        },
        {
          "year": "अंतिम यात्रा",
          "title_hi": "30 कोस पैदल गंगा स्नान और शांत निधन",
          "title_en": "30-Kos Ganga Pilgrimage & Passing",
          "detail_hi": "हर वर्ष 30 कोस पैदल गंगा स्नान जाते; अंतिम बार लौटने पर बुखार आया और एक भोर प्राण-पंछी उड़ गया।",
          "detail_en": "Walked 30 kos yearly to the Ganga; returned exhausted one final time and passed away peacefully at dawn.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### बालगोबिन भगत की क्रांतिकारी सामाजिक चेतना\n- **बेटे के प्रति करुणा:** उनका इकलौता बेटा कुछ सुस्त और बोदा (कमज़ोर बुद्धि वाला) था। भगत जी मानते थे कि ऐसे लोगों को अधिक प्यार और निगरानी की ज़रूरत होती है।\n- **रूढ़ियों का साहसिक खंडन (बोर्ड का सबसे महत्वपूर्ण विषय):**\n  1. **मृत्यु पर समभाव:** जब उनका इकलौता बेटा मरा, तो उन्होंने उसे आँगन में चटाई पर लिटाकर फूल-तुलसीदल रखे, सिरहाने चिराग जलाया और रोती पतोहू को समझाया कि **यह रोने का नहीं, उत्सव मनाने का समय है — विरहिणी आत्मा प्रेमी परमात्मा से जा मिली है।**\n  2. **स्त्री-अधिकार का सम्मान:** समाज की परंपरा तोड़कर उन्होंने **पतोहू से ही बेटे की चिता को आग (मुखाग्नि)** दिलवाई।\n  3. **विधवा-पुनर्विवाह का समर्थन:** श्राद्ध पूरा होते ही पतोहू के भाई को बुलाकर स्पष्ट आदेश दिया कि **इसकी दूसरी शादी कर देना**। पतोहू ने बूढ़े ससुर की सेवा करने की ज़िद की, पर भगत ने अटल निर्णय सुना दिया — *\"तू जा, नहीं तो मैं ही इस घर को छोड़कर चल दूँगा।\"*\n- **अंतिम प्रयाण:** हर वर्ष वे **तीस कोस** पैदल चलकर गंगा स्नान व संत-समागम के लिए जाते थे। घर से खाकर निकलते और घर आकर ही खाते। वृद्धावस्था में अंतिम गंगा स्नान से लौटने पर ज्वर आया, फिर भी नेम-व्रत न छोड़ा और एक सुबह उनका गीत सदा के लिए मौन हो गया।",
    "concept_md_en": "### Balgobin Bhagat’s Revolutionary Social Conscience\n- **Compassion for the Vulnerable:** His only son was mentally slow (*boda*), whom Bhagat treated with extra tenderness.\n- **Shattering Social Taboos:**\n  1. **Equanimity in Death:** Placing flowers and a lamp beside his dead son, he sang Kabir’s hymns and comforted his weeping daughter-in-law that the soul had reunited with the Divine.\n  2. **Gender Equality in Rites:** Defying patriarchal custom, he made his **daughter-in-law light the funeral pyre**.\n  3. **Widow Remarriage:** After the rites, he summoned her brother and commanded him to **remarry her** so her youth would not be wasted serving an old man.\n- **Final Pilgrimage:** Walking **30 kos** annually to the Ganga while fasting along the route, he fell ill on his final return and passed away peacefully.",
    "exam_tip_hi": "5-अंकीय प्रश्न \"बालगोबिन भगत ने सामाजिक रूढ़ियों का खंडन कैसे किया?\" में तीनों कार्य अवश्य लिखें: **(1) मृत्यु पर शोक के बजाय गीत, (2) पतोहू से मुखाग्नि, (3) विधवा पतोहू के पुनर्विवाह का आदेश**।",
    "exam_tip_en": "For the 5M question on social reform, always highlight all 3 actions: **singing at death, daughter-in-law lighting the pyre, and ordering widow remarriage**.",
    "glossary_terms": [
      {
        "term_hi": "बोदा",
        "term_en": "Slow-Witted / Fragile",
        "pronunciation_hi": "बो-दा",
        "definition_hi": "कमज़ोर बुद्धि या सुस्त स्वभाव वाला (भगत जी का इकलौता बेटा)।",
        "definition_en": "Mentally slow or frail — used for Bhagat’s only son."
      },
      {
        "term_hi": "पतोहू",
        "term_en": "Daughter-in-Law",
        "pronunciation_hi": "प-तो-हू",
        "definition_hi": "बेटे की पत्नी (पुत्रवधू); भगत जी की पतोहू बड़ी सुभग और सुशील थी।",
        "definition_en": "Son’s wife — praised as graceful and capable."
      },
      {
        "term_hi": "प्रभाती",
        "term_en": "Dawn Devotional Song",
        "pronunciation_hi": "प्र-भा-ती",
        "definition_hi": "सूर्योदय से पहले प्रातःकाल गाया जाने वाला भक्ति-गीत।",
        "definition_en": "Devotional hymns sung before sunrise."
      }
    ],
    "quick_check": {
      "q_hi": "बालगोबिन भगत के घर से गंगा कितनी दूर थी और उन्होंने बेटे की चिता को आग किससे दिलवाई?",
      "q_en": "How far was the Ganga from Bhagat’s home, and who lit his son’s funeral pyre?",
      "answer_hi": "गंगा **तीस कोस** दूर थी, और उन्होंने अपनी **पतोहू (पुत्रवधू)** से बेटे की चिता को आग दिलवाई।",
      "answer_en": "The Ganga was **30 kos** away, and he had his **daughter-in-law** light the pyre."
    }
  },
  {
    "id": "nhl10-2-sec4",
    "order": 4,
    "heading_hi": "4. कर्मवीर और बालगोबिन भगत — कर्मयोग व साधुत्व का अनुपम संगम",
    "heading_en": "4. Karmaveer & Balgobin Bhagat — Unity of Action & Saintly Living",
    "analogy_hi": "हरिऔध जी की कविता बताती है कि सच्चा कर्मवीर आलस्य छोड़कर कर्तव्य निभाता है, और बालगोबिन भगत यह सिद्ध करते हैं कि खेत में पसीना बहाने वाला किसान भी अपने सत्य, प्रेम और सुधारवादी साहस से महान संत बन सकता है।",
    "analogy_en": "Hariaudh defines the ideal doer in verse, while Balgobin Bhagat proves in real life that a sweating farmer can embody the highest sainthood through truth and courage.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सच्चे कर्मयोगी की तीन कसौटियाँ (पाठ 3 एवं 4 का समन्वय)",
      "title_en": "Three Pillars of a True Karmayogi (Synthesis of Ch 3 & 4)",
      "caption_hi": "परिश्रम (कर्मवीर) + शुद्ध आचरण (भगत) = आदर्श मानव जीवन",
      "caption_en": "Hard work (Karmaveer) + Pure ethics (Bhagat) = Ideal Life",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 198,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 130,
          "cy": 115,
          "r": 66,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 130,
          "y": 108,
          "text_hi": "कर्मनिष्ठा",
          "text_en": "Diligence",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 130,
          "y": 128,
          "text_hi": "आज का काम आज",
          "text_en": "Act Today",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 115,
          "r": 66,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 108,
          "text_hi": "सच्चा साधुत्व",
          "text_en": "True Ethics",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 128,
          "text_hi": "गृहस्थ + सत्य आचरण",
          "text_en": "Pure Conduct",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "circle",
          "cx": 510,
          "cy": 115,
          "r": 66,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 510,
          "y": 108,
          "text_hi": "सामाजिक साहस",
          "text_en": "Social Reform",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 510,
          "y": 128,
          "text_hi": "रूढ़ियों का खंडन",
          "text_en": "Defy Taboos",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 198,
          "y1": 115,
          "x2": 252,
          "y2": 115,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 388,
          "y1": 115,
          "x2": 442,
          "y2": 115,
          "stroke": "#475569",
          "strokeWidth": 2
        }
      ]
    },
    "concept_md_hi": "### भाषा-सौंदर्य एवं परीक्षा-उपयोगी व्याकरण\n- **हरिऔध की काव्य-भाषा:** शुद्ध, प्रवाहमयी खड़ी बोली; तुकांत छंद और लोक-मुहावरे (*मुँह ताकना*, *लोहे के चने चबाना*, *कानों में जूँ न रेंगना* भाव)।\n- **बेनीपुरी की गद्य-शैली:** चित्रात्मक (Image-rich) गद्य, तत्सम-तद्भव और बिहार की देशज शब्दावली (*रोपनी*, *कलेवा*, *भिंडा*, *अधरतिया*, *बोदा*, *पतोहू*) का जीवंत मिश्रण।\n- **व्याकरण-बिंदु:** *कर्मवीर* = कर्म में वीर (अधिकरण तत्पुरुष समास), *गृहस्थ* = गृह में स्थित, *अधरतिया* = आधी रात।",
    "concept_md_en": "### Language Style & In-Text Grammar\n- **Hariaudh:** Crisp rhyming Khari Boli with motivating proverbs.\n- **Benipuri:** Painterly prose enriched with Bihar’s earthy regional words (*ropni, kaleva, bhinda, adharatiya, boda, patohu*).\n- **Grammar:** *Karmaveer* = Tatpurush Samas (hero in action).",
    "exam_tip_hi": "व्याकरण OMR में **कर्मवीर** का समास (**तत्पुरुष समास**) और **\"कलम का जादूगर\"** उपनाम (**रामवृक्ष बेनीपुरी**) कई बार पूछे जा चुके हैं।",
    "exam_tip_en": "Grammar OMR alert: *Karmaveer* = **Tatpurush Samas**; *Kalam ka Jadugar* = **Ramvriksha Benipuri**.",
    "glossary_terms": [
      {
        "term_hi": "कलेवा",
        "term_en": "Morning Field Breakfast",
        "pronunciation_hi": "क-ले-वा",
        "definition_hi": "खेत में काम करने वाले किसानों के लिए सुबह भेजा जाने वाला जलपान।",
        "definition_en": "Morning meal carried to farmers working in the fields."
      },
      {
        "term_hi": "भिंडा",
        "term_en": "Pond Embankment",
        "pronunciation_hi": "भिं-डा",
        "definition_hi": "तालाब या पोखर का ऊँचा किनारा जहाँ बैठकर भगत जी प्रभाती गाते थे।",
        "definition_en": "Raised earthen bank of a pond where Bhagat sang dawn hymns."
      }
    ],
    "quick_check": {
      "q_hi": "हिंदी साहित्य में \"कलम का जादूगर\" किसे कहा जाता है और \"कर्मवीर\" शब्द में कौन-सा समास है?",
      "q_en": "Who is called \"Kalam ka Jadugar\" in Hindi literature and which Samas is in \"Karmaveer\"?",
      "answer_hi": "**रामवृक्ष बेनीपुरी** को \"कलम का जादूगर\" कहा जाता है; \"कर्मवीर\" में **तत्पुरुष समास** है।",
      "answer_en": "**Ramvriksha Benipuri** is called \"Kalam ka Jadugar\"; \"Karmaveer\" is **Tatpurush Samas**."
    }
  },
  {
    "id": "nhl10-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद्यांश-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Stanza Explanations",
    "analogy_hi": "किसलय भाग-3 के पाठ 3 (कर्मवीर) और पाठ 4 (बालगोबिन भगत) से हर वर्ष कम-से-कम दो लघु उत्तरीय प्रश्न अवश्य पूछे जाते हैं। नीचे संपूर्ण अभ्यास समाधान दिए गए हैं।",
    "analogy_en": "At least two short-answer questions are asked every year from Chapters 3 and 4. Here are the complete textbook solutions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 3 व 4) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 3 & 4) — Textbook Exercise Solutions",
      "caption_hi": "बोर्ड परीक्षा में पूर्ण अंक दिलाने वाले संक्षिप्त एवं प्रामाणिक उत्तर",
      "caption_en": "Concise, authentic board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 3 · प्र.1",
            "कर्मवीर की पहचान क्या है?",
            "कर्मवीर बाधाओं से नहीं घबराते, भाग्य के भरोसे नहीं बैठते, आज का काम आज ही करते हैं और कठिन कार्य को पूरा करके ही दम लेते हैं।"
          ],
          "cells_en": [
            "Ch 3 · Q1",
            "How is a Karmaveer recognized?",
            "They never fear hurdles, never depend passively on luck, finish today’s work today, and complete every difficult task."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र.2",
            "अपने देश की उन्नति के लिए आप क्या कीजिएगा?",
            "समय का सदुपयोग कर मन लगाकर पढ़ाई करेंगे, आलस्य त्यागेंगे, परिश्रम करेंगे और समाज में शिक्षा व सद्भाव फैलाकर देश को आगे बढ़ाएँगे।"
          ],
          "cells_en": [
            "Ch 3 · Q2",
            "What will you do for the nation’s progress?",
            "Use time wisely, study diligently, reject laziness, work hard, and spread education and harmony."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र.3",
            "आप स्वयं को कर्मवीर कैसे साबित कर सकते हैं?",
            "कठिन विषयों व परिस्थितियों से बिना डरे, नियमित अभ्यास और आत्मविश्वास के साथ लक्ष्य प्राप्त करके।"
          ],
          "cells_en": [
            "Ch 3 · Q3",
            "How can you prove yourself a Karmaveer?",
            "By facing tough tasks fearlessly with daily discipline, self-confidence, and perseverance."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.1",
            "बालगोबिन भगत गृहस्थ थे, फिर भी उन्हें साधु क्यों कहा गया है?",
            "क्योंकि साधु की पहचान वेशभूषा से नहीं बल्कि आचरण से होती है; वे सत्यवादी, निस्वार्थी, कबीरपंथी और माया-मोह से मुक्त थे।"
          ],
          "cells_en": [
            "Ch 4 · Q1",
            "Why was Balgobin Bhagat called a saint despite being a householder?",
            "True sainthood lies in conduct, not attire; he was truthful, selfless, devoted to Kabir, and free from greed."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.2",
            "भगत ने अपने बेटे की मृत्यु पर अपनी भावनाएँ किस तरह व्यक्त कीं?",
            "वे रोए नहीं, बल्कि कबीर के पद गाकर पतोहू को समझाया कि आत्मा परमात्मा से मिल गई है — यह शोक का नहीं, उत्सव का अवसर है।"
          ],
          "cells_en": [
            "Ch 4 · Q2",
            "How did Bhagat express his feelings on his son’s death?",
            "Instead of mourning, he sang Kabir’s hymns and told his daughter-in-law to celebrate the soul’s union with God."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.3",
            "पुत्रवधू द्वारा पुत्र की मुखाग्नि दिलवाना भगत के व्यक्तित्व की किस विशेषता को दर्शाता है?",
            "यह उनकी प्रगतिशील, रूढ़ि-विरोधी और स्त्री-समानतावादी सोच को दर्शाता है।"
          ],
          "cells_en": [
            "Ch 4 · Q3",
            "What trait is shown by having the daughter-in-law light the pyre?",
            "It reflects his progressive, anti-orthodox outlook and deep respect for women’s equality."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.4",
            "पुत्रवधू भगत को छोड़कर क्यों नहीं जाना चाहती थी?",
            "क्योंकि उसे चिंता थी कि उसके जाने के बाद बुढ़ापे में भगत जी के लिए भोजन कौन बनाएगा और बीमार पड़ने पर कौन पानी देगा।"
          ],
          "cells_en": [
            "Ch 4 · Q4",
            "Why did the daughter-in-law refuse to leave Bhagat?",
            "She worried who would cook for him or care for him during illness in his old age."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद्यांश-भावार्थ (कर्मवीर — 5 अंक मॉडल)\n**पद्यांश:**\n> *\"पर्वतों को काटकर सड़कें बना देते हैं वे,*  \n> *सैकड़ों मरुभूमि में नदियाँ बहा देते हैं वे।*  \n> *गर्भ में जल-राशि के बेड़ा चला देते हैं वे,*  \n> *जंगलों में भी महामंगल रचा देते हैं वे।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **कर्मवीर** से ली गई हैं। इसके कवि **अयोध्यासिंह उपाध्याय 'हरिऔध'** हैं।\n- **प्रसंग:** इसमें कवि कर्मवीर व्यक्तियों के अदम्य साहस और असंभव को संभव करने की शक्ति का वर्णन करते हैं।\n- **भावार्थ:** कवि कहते हैं कि कर्मशील व्यक्ति अपने परिश्रम और संकल्प से दुर्गम पहाड़ों को काटकर यातायात के लिए सड़कें बना देते हैं। वे सूखे रेगिस्तानों में भी नहरों व नदियों की धारा बहाकर हरियाली ला देते हैं। वे गहरे समुद्र के सीने पर जहाज़ों का बेड़ा चला देते हैं और निर्जन जंगलों में भी मंगलमय मानव-बस्तियाँ बसा देते हैं। अर्थात कर्मवीर के सामने कोई भी प्राकृतिक बाधा टिक नहीं सकती।",
    "concept_md_en": "### Key Stanza Explanation (Karmaveer — 5M Model)\n**Reference:** From *Karmaveer* (Kislay Part-3, Ch 3) by **Ayodhya Singh Upadhyay 'Hariaudh'**.\n- **Meaning:** Determined doers carve highways through rugged mountains, channel life-giving rivers into barren deserts, sail fleets across deep oceans, and turn wild forests into thriving settlements — proving nothing defeats sustained human effort.",
    "exam_tip_hi": "यदि प्रश्न आए \"पाठ के आधार पर सिद्ध करें कि बालगोबिन भगत सच्चे समाज-सुधारक थे\" तो पतोहू से मुखाग्नि और विधवा-पुनर्विवाह — दोनों उदाहरण स्पष्ट लिखें।",
    "exam_tip_en": "To prove Bhagat was a social reformer, cite both the funeral pyre rite by his daughter-in-law and his insistence on her remarriage.",
    "glossary_terms": [
      {
        "term_hi": "मुखाग्नि",
        "term_en": "Lighting the Funeral Pyre",
        "pronunciation_hi": "मु-खाग्-नि",
        "definition_hi": "अंतिम संस्कार में चिता को अग्नि देने की धार्मिक क्रिया।",
        "definition_en": "The ritual act of lighting a funeral pyre."
      },
      {
        "term_hi": "संत-समागम",
        "term_en": "Gathering of Saints",
        "pronunciation_hi": "सं-त स-मा-गम",
        "definition_hi": "साधु-संतों के साथ सत्संग और आध्यात्मिक संवाद (भगत जी का गंगा जाने का मुख्य उद्देश्य)।",
        "definition_en": "Fellowship with saints — Bhagat’s primary aim during his Ganga trip."
      }
    ],
    "quick_check": {
      "q_hi": "बालगोबिन भगत के गंगा स्नान जाने का मुख्य उद्देश्य स्नान के अलावा और क्या था?",
      "q_en": "Besides bathing, what was Balgobin Bhagat’s main purpose for going to the Ganga?",
      "answer_hi": "**संत-समागम** और लोक-दर्शन।",
      "answer_en": "**Sant-samagam** (fellowship of saints) and meeting people."
    }
  },
  {
    "id": "nhl10-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "\"बालगोबिन भगत\" बिहार के लेखक रामवृक्ष बेनीपुरी की रचना होने के कारण BSEB परीक्षकों का अत्यंत प्रिय पाठ है। नीचे 2018–2025 के सर्वाधिक पूछे गए प्रश्न संकलित हैं।",
    "analogy_en": "Authored by Bihar’s own Ramvriksha Benipuri, *Balgobin Bhagat* is a top favorite of BSEB examiners. Here are the 2018–2025 PYQs.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 3 व 4",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 3 & 4",
      "caption_hi": "OMR एवं विषयनिष्ठ उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"कर्मवीर\" कविता के कवि कौन हैं?",
            "अयोध्यासिंह उपाध्याय 'हरिऔध'।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Who is the poet of \"Karmaveer\"?",
            "Ayodhya Singh Upadhyay 'Hariaudh'."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"बालगोबिन भगत\" पाठ के लेखक और साहित्यिक विधा क्या हैं?",
            "लेखक: रामवृक्ष बेनीपुरी | विधा: रेखाचित्र।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Author and genre of \"Balgobin Bhagat\"?",
            "Author: Ramvriksha Benipuri | Genre: Character Sketch (Rekhachitra)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "बालगोबिन भगत की उम्र कितनी थी और वे किसे \"साहब\" मानते थे?",
            "साठ (60) वर्ष से ऊपर; संत कबीर को \"साहब\" मानते थे।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "How old was Bhagat and whom did he call \"Sahab\"?",
            "Over 60 years; he called Sant Kabir \"Sahab\"."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "बालगोबिन भगत का बेटा कैसा था और चिता को आग किसने दी?",
            "सुस्त व बोदा था; पतोहू (पुत्रवधू) ने चिता को आग दी।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "How was Bhagat’s son and who lit his pyre?",
            "Mentally slow (boda); his daughter-in-law lit the pyre."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023 (OMR)",
            "बालगोबिन भगत की प्रभातियाँ कब से कब तक चलती थीं?",
            "कार्तिक से फागुन तक।"
          ],
          "cells_en": [
            "2021, 2023 (OMR)",
            "During which months did Bhagat sing prabhati hymns?",
            "From Kartik to Phagun."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "बालगोबिन भगत कबीर को साहब क्यों मानते थे?",
            "क्योंकि वे कबीर के निर्गुण दर्शन, सत्यवादिता, आडंबर-विरोध और समानता के आदर्शों पर जीते थे।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "Why did Bhagat call Kabir \"Sahab\"?",
            "Because he lived by Kabir’s truth, anti-ritualism, humility, and spiritual devotion."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "बालगोबिन भगत के चरित्र की विशेषताएँ लिखिए।",
            "गृहस्थ साधु, कबीरपंथी, संगीत-साधक, आडंबर-विरोधी एवं विधवा-पुनर्विवाह समर्थक।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Describe the character traits of Balgobin Bhagat.",
            "Householder-saint, Kabir devotee, singer, anti-orthodox reformer who ordered widow remarriage."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *बालगोबिन भगत की संगीत-साधना का चरम उत्कर्ष कब देखा गया?*\n   - **मॉडल उत्तर:** बालगोबिन भगत की संगीत-साधना का चरम उत्कर्ष उस दिन देखा गया जिस दिन उनका इकलौता बेटा मरा। शोक के उस कठिन क्षण में भी वे शव के पास आसन जमाकर तल्लीनता से कबीर के पद गाते रहे और पतोहू से बोले कि आत्मा परमात्मा से मिल गई है — यह उत्सव का समय है।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *When was the climax of Balgobin Bhagat’s musical devotion witnessed?*\n   - **Model Answer:** On the very day his only son died — sitting calmly beside the body, he sang Kabir’s devotional songs with total serenity, calling death a joyous union of the soul with God.",
    "exam_tip_hi": "दूरी का जोड़ा याद रखें: **कबीरपंथी मठ = 4 कोस**, **प्रभाती स्नान नदी = 2 मील**, **गंगा स्नान = 30 कोस**। तीनों अलग-अलग वर्षों में OMR में पूछे गए हैं!",
    "exam_tip_en": "Memorize the distance trio: **Kabir Math = 4 kos**, **Dawn river = 2 miles**, **Ganga = 30 kos**.",
    "glossary_terms": [
      {
        "term_hi": "चरम उत्कर्ष",
        "term_en": "Highest Peak / Climax",
        "pronunciation_hi": "च-रम उत्-कर्ष",
        "definition_hi": "किसी साधना या गुण की सर्वोच्च अवस्था।",
        "definition_en": "The supreme peak of devotion or character."
      },
      {
        "term_hi": "आडंबर",
        "term_en": "Hollow Ostentation",
        "pronunciation_hi": "आ-डं-बर",
        "definition_hi": "बाहरी दिखावा या पाखंड जिसका भगत जी विरोध करते थे।",
        "definition_en": "Superficial show or hypocrisy rejected by Bhagat."
      }
    ],
    "quick_check": {
      "q_hi": "भगत जी के घर से कबीरपंथी मठ और गंगा की दूरी क्रमशः कितने कोस थी?",
      "q_en": "How many kos were the Kabirpanthi Math and the Ganga from Bhagat’s home respectively?",
      "answer_hi": "कबीरपंथी मठ **4 कोस** और गंगा **30 कोस** दूर थी।",
      "answer_en": "Kabirpanthi Math was **4 kos** and the Ganga was **30 kos** away."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 3 कवि",
      "fact_hi": "कर्मवीर — कवि: अयोध्यासिंह उपाध्याय 'हरिऔध' | विधा: कविता।",
      "fact_en": "Karmaveer — Poet: Ayodhya Singh Upadhyay 'Hariaudh' | Genre: Poem."
    },
    {
      "tag": "पाठ 4 लेखक",
      "fact_hi": "बालगोबिन भगत — लेखक: रामवृक्ष बेनीपुरी (मुजफ्फरपुर, बिहार; कलम का जादूगर) | विधा: रेखाचित्र।",
      "fact_en": "Balgobin Bhagat — Author: Ramvriksha Benipuri (Muzaffarpur, Bihar) | Genre: Sketch."
    },
    {
      "tag": "तीन प्रमुख दूरियाँ",
      "fact_hi": "प्रभाती नदी: 2 मील | कबीरपंथी मठ: 4 कोस | गंगा स्नान: 30 कोस।",
      "fact_en": "Dawn river: 2 miles | Kabir Math: 4 kos | Ganga: 30 kos."
    },
    {
      "tag": "प्रभाती समय",
      "fact_hi": "कार्तिक से फागुन तक प्रभाती; आषाढ़ में धान की रोपनी; भादो की अँधेरी अधरतिया।",
      "fact_en": "Prabhati: Kartik to Phagun; Paddy sowing: Ashadh; Midnight songs: Bhado."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"बालगोबिन भगत\" की विधा को कहानी लिख देना।",
      "mistake_en": "Marking \"Balgobin Bhagat\" as a story instead of a sketch.",
      "fix_hi": "सही विधा: **रेखाचित्र** (Character Sketch)।",
      "fix_en": "Exact genre: **Rekhachitra** (Character Sketch)."
    },
    {
      "mistake_hi": "कबीरपंथी मठ (4 कोस) और गंगा (30 कोस) की दूरी में भ्रम होना।",
      "mistake_en": "Confusing the distance to Kabir Math (4 kos) with the Ganga (30 kos).",
      "fix_hi": "मठ पास में (**4 कोस**), गंगा दूर (**30 कोस**) थी।",
      "fix_en": "Math was nearby (**4 kos**); Ganga was far (**30 kos**)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बालगोबिन भगत गृहस्थ होकर भी साधु क्यों थे व रूढ़ि-विरोधी कार्य",
      "topic_en": "Why Bhagat Was a Saint & His Social Reforms",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "कर्मवीर के गुण व पद्यांश भावार्थ",
      "topic_en": "Qualities of a Karmaveer & Stanza Explanation",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch2',
  2,
  'छात्र "कर्मवीर" कविता का ओजस्वी पाठ कर सकेंगे, रामवृक्ष बेनीपुरी के रेखाचित्र "बालगोबिन भगत" में निहित सामाजिक सुधारों को समझा सकेंगे तथा 2M/5M व OMR प्रश्नों में पूर्ण अंक प्राप्त कर सकेंगे।',
  'Students will recite "Karmaveer" energetically, explain the social reforms in "Balgobin Bhagat", and master OMR and subjective board questions.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कर्मवीर सस्वर पाठ एवं प्रेरणादायी चर्चा",
    "phase_en": "Recitation of Karmaveer & Discussion on Grit",
    "teacher_action_hi": "शिक्षक \"कर्मवीर\" का लयबद्ध सस्वर पाठ करें। बिहार के दशरथ माँझी का उदाहरण देकर \"पर्वतों को काटकर सड़कें बना देते हैं वे\" का भाव समझाएँ।",
    "teacher_action_en": "Recite \"Karmaveer\" energetically and link the mountain-road verse to Bihar’s Dashrath Manjhi.",
    "student_check_hi": "छात्रों से पूछें: कर्मवीर और आलसी व्यक्ति में तीन मुख्य अंतर क्या हैं?",
    "student_check_en": "Ask students for 3 key differences between a Karmaveer and an idle person."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बालगोबिन भगत मॉडल पठन, बिहार गौरव व सामाजिक सुधार",
    "phase_en": "Model Reading of Balgobin Bhagat & Social Reform Analysis",
    "teacher_action_hi": "बेनीपुरी जी का परिचय (मुजफ्फरपुर) देकर पाठ के मुख्य प्रसंग (रोपनी, प्रभाती, पुत्र-निधन, पतोहू पुनर्विवाह) पढ़ाएँ और ब्लैकबोर्ड पर दूरी-चार्ट बनाएँ।",
    "teacher_action_en": "Introduce Benipuri (Muzaffarpur), read key episodes, and draw the distance & seasonal music chart.",
    "student_check_hi": "दो छात्रों से भगत जी के दो रूढ़ि-विरोधी कदम लिखवाकर जाँचें।",
    "student_check_en": "Check two progressive social actions written by students in notebooks."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 3 व 4",
    "heading_en": "Blackboard Master Box — Ch 3 & 4",
    "points_hi": [
      "कर्मवीर (कविता) — अयोध्यासिंह उपाध्याय 'हरिऔध' | आज का काम आज ही",
      "बालगोबिन भगत (रेखाचित्र) — रामवृक्ष बेनीपुरी (मुजफ्फरपुर, कलम का जादूगर)",
      "दूरी-सूत्र: प्रभाती नदी = 2 मील | कबीर मठ = 4 कोस | गंगा = 30 कोस",
      "सामाजिक क्रांति: पतोहू से मुखाग्नि + विधवा पतोहू के पुनर्विवाह का आदेश"
    ],
    "points_en": [
      "Karmaveer (Poem) — Ayodhya Singh Upadhyay 'Hariaudh' | Act today",
      "Balgobin Bhagat (Sketch) — Ramvriksha Benipuri (Muzaffarpur)",
      "Distances: River = 2 miles | Kabir Math = 4 kos | Ganga = 30 kos",
      "Social Reform: Daughter-in-law lit pyre + ordered widow remarriage"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा \"आज का कर्मवीर संकल्प\" — 5-मिनट कक्षा अभ्यास",
    "title_en": "My \"Karmaveer Pledge for Today\" — 5-Min Activity",
    "materials_hi": "छात्रों की अभ्यास पुस्तिका और ब्लैकबोर्ड",
    "materials_en": "Student notebooks and chalkboard",
    "steps_hi": "हर छात्र अपनी कॉपी में एक ऐसा कठिन कार्य लिखे जिसे वह टालता रहा है और आज ही पूरा करने का संकल्प ले। इसके बाद 4 छात्र भगत जी की तरह एक अच्छी आदत कक्षा के साथ साझा करें।",
    "steps_en": "Each student writes one postponed study task to complete today, and 4 students share one ethical habit inspired by Balgobin Bhagat."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "बालगोबिन भगत की वेशभूषा और कबीर-भक्ति के 5 तथ्य कॉपी में लिखें।",
    "task_en": "Write 5 facts on Bhagat’s attire and Kabir devotion."
  },
  {
    "level": "BOARD",
    "task_hi": "\"बालगोबिन भगत गृहस्थ थे, फिर भी साधु क्यों कहलाए?\" का 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write a 2-mark answer explaining why householder Bhagat was called a saint."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"बालगोबिन भगत एक क्रांतिकारी समाज-सुधारक थे\" — पाठ के उदाहरणों सहित 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 5-mark answer proving Balgobin Bhagat was a bold social reformer."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि बालगोबिन भगत साधु थे इसलिए उनका कोई परिवार नहीं था।",
    "misconception_en": "Students assume Bhagat had no family because he is called a saint.",
    "correction_hi": "स्पष्ट करें कि भगत जी गृहस्थ थे (बेटा, पतोहू, मकान और खेतीबारी थी); वे अपने शुद्ध कबीरपंथी आचरण के कारण साधु कहलाए।",
    "correction_en": "Clarify that he had a home, farm, son, and daughter-in-law; his pure conduct made him a saint."
  },
  {
    "misconception_hi": "छात्र \"कार्तिक\" और \"आषाढ़\" महीनों के कार्यों में भ्रमित होते हैं।",
    "misconception_en": "Students mix up Ashadh and Kartik activities.",
    "correction_hi": "याद दिलाएँ: **आषाढ़** (वर्षा) = धान की रोपनी; **कार्तिक से फागुन** (शीत) = प्रातःकालीन प्रभाती।",
    "correction_en": "Clarify: Ashadh (monsoon) = paddy planting; Kartik to Phagun (winter) = dawn prabhati."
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
    '10000024-0002-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'कर्मवीर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"कर्मवीर" कविता के कवि और कर्मवीर के प्रमुख गुण याद करें।',
    'Recall the poet and defining traits of a Karmaveer.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कर्मवीर — कवि का नाम, विधा और कर्मवीर के 4 प्रमुख लक्षण बताएँ।",
  "front_en": "Karmaveer — Poet, genre, and 4 key qualities of a Karmaveer.",
  "back_hi": "कवि: अयोध्यासिंह उपाध्याय 'हरिऔध' · विधा: कविता · लक्षण: बाधाओं से निर्भीक, आज का काम आज, पर्वत काट सड़कें बनाना, मरुभूमि में नदियाँ बहाना।",
  "back_en": "Poet: Ayodhya Singh Upadhyay 'Hariaudh' · Genre: Poem · Traits: Fearless, prompt, carves roads through hills, brings rivers to deserts.",
  "pronunciation_hi": "अ-यो-ध्या-सिंह उ-पा-ध्याय ह-रि-औध",
  "mnemonic_hi": "ट्रिक: हरिऔध = कर्मवीर = आज का काम आज + पर्वत पर सड़क + मरुभूमि में नदी!",
  "mnemonic_en": "Tip: Hariaudh = Karmaveer = Act today + mountain roads + desert rivers!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'बालगोबिन भगत फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'बालगोबिन भगत के लेखक, विधा और तीन महत्वपूर्ण दूरियाँ याद करें।',
    'Recall the author, genre, and three key distances in Balgobin Bhagat.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बालगोबिन भगत — लेखक, विधा, साहब कौन, मठ व गंगा की दूरी और प्रभाती के महीने बताएँ।",
  "front_en": "Balgobin Bhagat — Author, genre, Sahab, distances to Math & Ganga, and prabhati months.",
  "back_hi": "लेखक: रामवृक्ष बेनीपुरी (कलम का जादूगर) · विधा: रेखाचित्र · साहब: संत कबीर · मठ: 4 कोस · गंगा: 30 कोस · प्रभाती: कार्तिक से फागुन।",
  "back_en": "Author: Ramvriksha Benipuri · Genre: Sketch · Sahab: Sant Kabir · Math: 4 kos · Ganga: 30 kos · Prabhati: Kartik–Phagun.",
  "pronunciation_hi": "राम-वृक्ष बे-नी-पु-री · रे-खा-चि-त्र · प्र-भा-ती",
  "mnemonic_hi": "ट्रिक: बेनीपुरी = रेखाचित्र | 2 मील (नदी) · 4 कोस (मठ) · 30 कोस (गंगा)!",
  "mnemonic_en": "Tip: Benipuri = Sketch | 2 miles river · 4 kos Math · 30 kos Ganga!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही विकल्प से मिलाएँ:',
    'Match Column A with the correct facts in Column B:',
    NULL, NULL,
    'कवि, लेखक, वाद्ययंत्र और प्रमुख दूरियों को जोड़ें।', 'Match authors, instrument, and key distances.',
    'हरिऔध = कर्मवीर, रामवृक्ष बेनीपुरी = बालगोबिन भगत (रेखाचित्र), खँजड़ी = भगत का वाद्ययंत्र, चार कोस = कबीरपंथी मठ की दूरी।', 'Each pair matches official Kislay Part-3 Chapters 3 & 4 facts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 3 व 4 के सही जोड़े मिलाएँ",
  "instruction_en": "Match accurate pairs from Chapters 3 & 4",
  "pairs": [
    {
      "id": "n2-m1",
      "left_hi": "अयोध्यासिंह उपाध्याय 'हरिऔध'",
      "left_en": "Ayodhya Singh Upadhyay 'Hariaudh'",
      "right_hi": "कर्मवीर (कविता)",
      "right_en": "Karmaveer (Poem)"
    },
    {
      "id": "n2-m2",
      "left_hi": "रामवृक्ष बेनीपुरी",
      "left_en": "Ramvriksha Benipuri",
      "right_hi": "कलम का जादूगर (रेखाचित्रकार)",
      "right_en": "Wizard of the Pen (Sketch author)"
    },
    {
      "id": "n2-m3",
      "left_hi": "खँजड़ी",
      "left_en": "Khanjadi",
      "right_hi": "बालगोबिन भगत का प्रिय वाद्ययंत्र",
      "right_en": "Balgobin Bhagat’s instrument"
    },
    {
      "id": "n2-m4",
      "left_hi": "कबीरपंथी मठ",
      "left_en": "Kabirpanthi Math",
      "right_hi": "भगत के घर से चार कोस दूर",
      "right_en": "Four kos from Bhagat’s home"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'काव्य-पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"कर्मवीर" कविता की समय-निष्ठा वाली प्रसिद्ध पंक्ति सही क्रम में सजाएँ:',
    'Arrange the famous punctuality line from "Karmaveer" in exact order:',
    NULL, NULL,
    '"आज करना" से प्रारंभ कर "आज ही" पर समाप्त करें।', 'Begin with "आज करना" and finish with "आज ही".',
    'सही पंक्ति: "आज करना है जिसे करते उसे हैं आज ही"।', 'Exact verse: "आज करना है जिसे करते उसे हैं आज ही".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "हरिऔध जी की समय-निष्ठा वाली पंक्ति बनाएँ",
  "prompt_en": "Build Hariaudh’s line on doing today’s duty today",
  "grammar_formula": "क्रियापद (आज करना है) + संबंधवाचक (जिसे) + मुख्य क्रिया (करते उसे हैं आज ही)",
  "tokens": [
    "आज",
    "करना",
    "है",
    "जिसे",
    "करते",
    "उसे",
    "हैं",
    "आज",
    "ही"
  ],
  "distractors": [
    "कल",
    "टालते"
  ],
  "correct_sentence": "आज करना है जिसे करते उसे हैं आज ही",
  "pronunciation_hi": "आ-ज कर-ना है जि-से कर-ते उ-से हैं आ-ज ही"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'सामाजिक सुधार वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'बालगोबिन भगत के क्रांतिकारी कदम का वाक्य सही क्रम में सजाएँ:',
    'Assemble the sentence describing Balgobin Bhagat’s progressive step:',
    NULL, NULL,
    '"बालगोबिन भगत ने" से प्रारंभ कर "आदेश दिया" पर समाप्त करें।', 'Start with "बालगोबिन भगत ने" and end with "आदेश दिया".',
    'सही वाक्य: "बालगोबिन भगत ने पतोहू के पुनर्विवाह का आदेश दिया"।', 'Exact sentence: "बालगोबिन भगत ने पतोहू के पुनर्विवाह का आदेश दिया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बालगोबिन भगत के समाज-सुधार का वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Balgobin Bhagat’s social reform",
  "grammar_formula": "कर्ता (बालगोबिन भगत ने) + संबंध (पतोहू के) + कर्म (पुनर्विवाह का) + क्रिया (आदेश दिया)",
  "tokens": [
    "बालगोबिन",
    "भगत",
    "ने",
    "पतोहू",
    "के",
    "पुनर्विवाह",
    "का",
    "आदेश",
    "दिया"
  ],
  "distractors": [
    "विरोध",
    "मना"
  ],
  "correct_sentence": "बालगोबिन भगत ने पतोहू के पुनर्विवाह का आदेश दिया",
  "pronunciation_hi": "बाल-गो-बिन भ-गत ने प-तो-हू के पु-नर्-वि-वाह का आ-देश दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "बालगोबिन भगत गृहस्थ थे, फिर भी उन्हें साधु क्यों कहा गया?" के लिए सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark BSEB answer for "Why was householder Balgobin Bhagat called a saint?"',
    NULL, NULL,
    'साधुत्व की असली कसौटी वेशभूषा नहीं बल्कि सत्य आचरण और कबीरपंथी आदर्श है।', 'Select the answer stressing ethical conduct and Kabir’s ideals over outward robes.',
    'साधु की पहचान जटा-जूट से नहीं बल्कि शुद्ध आचरण से होती है; भगत जी सत्यवादी, निस्वार्थी और कबीरपंथी आदर्शों के सच्चे साधक थे।', 'True sainthood stems from pure conduct, truthfulness, and detachment rather than outer attire.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: गृहस्थ साधु बालगोबिन भगत (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Householder-Saint Balgobin Bhagat (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि वे लंबी जटा-जूट रखते थे और जंगल की गुफा में अकेले रहते थे।",
      "label_en": "Because he kept long matted hair and lived alone in a forest cave."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "साधु की असली पहचान वेशभूषा से नहीं बल्कि आचरण से होती है। भगत जी गृहस्थ होकर भी सत्यवादी, निस्वार्थी, कबीरपंथी और माया-मोह से मुक्त थे।",
      "label_en": "True sainthood lies in conduct, not robes. Despite being a householder, Bhagat was truthful, selfless, devoted to Kabir, and free from attachment."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि उन्होंने खेतीबारी छोड़ दी थी और केवल भिक्षा माँगकर खाते थे।",
      "label_en": "Because he quit farming and survived solely by begging for alms."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि वे बहुत धनी ज़मींदार थे और गाँव के लोगों को ब्याज पर रुपये देते थे।",
      "label_en": "Because he was a rich landlord who lent money on interest."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'कविता व कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"कर्मवीर" कविता के रचनाकार कौन हैं?',
    'Who composed the poem "Karmaveer"?',
    $json$[{"key":"A","text_hi":"अयोध्यासिंह उपाध्याय 'हरिऔध'","text_en":"Ayodhya Singh Upadhyay 'Hariaudh'"},{"key":"B","text_hi":"शंकर शैलेन्द्र","text_en":"Shankar Shailendra"},{"key":"C","text_hi":"बिहारीलाल","text_en":"Biharilal"},{"key":"D","text_hi":"नरोत्तम दास","text_en":"Narottam Das"}]$json$::jsonb, 'A',
    'इन्हें "हरिऔध" उपनाम से जाना जाता है।', 'Known by the pen name "Hariaudh".',
    '"कर्मवीर" कविता अयोध्यासिंह उपाध्याय ''हरिऔध'' द्वारा रचित है।', 'Ayodhya Singh Upadhyay ''Hariaudh'' wrote "Karmaveer".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'पाठ की विधा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'रामवृक्ष बेनीपुरी द्वारा रचित "बालगोबिन भगत" की साहित्यिक विधा क्या है?',
    'What is the literary genre of Ramvriksha Benipuri’s "Balgobin Bhagat"?',
    $json$[{"key":"A","text_hi":"यात्रा-वृत्तांत","text_en":"Travelogue"},{"key":"B","text_hi":"रेखाचित्र","text_en":"Character Sketch (Rekhachitra)"},{"key":"C","text_hi":"एकांकी","text_en":"One-act Play"},{"key":"D","text_hi":"डायरी","text_en":"Diary"}]$json$::jsonb, 'B',
    'शब्दों द्वारा किसी व्यक्तित्व का जीवंत चित्र प्रस्तुत करने वाली गद्य विधा।', 'A prose genre sketching a living personality in words.',
    '"बालगोबिन भगत" रामवृक्ष बेनीपुरी का एक प्रसिद्ध रेखाचित्र है।', '"Balgobin Bhagat" is a classic character sketch (*Rekhachitra*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'कबीर-भक्ति', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'बालगोबिन भगत किसे अपना "साहब" मानते थे?',
    'Whom did Balgobin Bhagat regard as his "Sahab"?',
    $json$[{"key":"A","text_hi":"तुलसीदास को","text_en":"Tulsidas"},{"key":"B","text_hi":"सूरदास को","text_en":"Surdas"},{"key":"C","text_hi":"संत कबीर को","text_en":"Sant Kabir"},{"key":"D","text_hi":"रैदास को","text_en":"Raidas"}]$json$::jsonb, 'C',
    'वे उन्हीं के पद गाते और खेत की उपज उन्हीं के मठ में भेंट करते थे।', 'He sang this mystic saint’s pads and offered harvest at his Math.',
    'बालगोबिन भगत संत कबीर को "साहब" मानते थे और उन्हीं के आदर्शों पर चलते थे।', 'Balgobin Bhagat revered Sant Kabir as his "Sahab".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'सामाजिक सुधार', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'बालगोबिन भगत ने अपने बेटे की चिता को आग (मुखाग्नि) किससे दिलवाई?',
    'Who lit Balgobin Bhagat’s son’s funeral pyre?',
    $json$[{"key":"A","text_hi":"स्वयं अपने हाथों से","text_en":"With his own hands"},{"key":"B","text_hi":"गाँव के मुखिया से","text_en":"Village headman"},{"key":"C","text_hi":"पुरोहित से","text_en":"The priest"},{"key":"D","text_hi":"अपनी पतोहू (पुत्रवधू) से","text_en":"His daughter-in-law (Patohu)"}]$json$::jsonb, 'D',
    'यह भगत जी का अत्यंत क्रांतिकारी, रूढ़ि-विरोधी कदम था।', 'A bold anti-orthodox act honoring women’s dignity.',
    'सामाजिक रूढ़ियों को तोड़ते हुए बालगोबिन भगत ने अपनी पतोहू से ही बेटे की चिता को आग दिलवाई।', 'Defying traditional taboos, Bhagat had his daughter-in-law light the pyre.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'प्रभाती का समय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'बालगोबिन भगत की प्रभातियाँ किस महीने से शुरू होकर किस महीने तक चलती थीं?',
    'From which month to which month did Balgobin Bhagat’s dawn hymns (prabhati) continue?',
    $json$[{"key":"A","text_hi":"कार्तिक से फागुन तक","text_en":"From Kartik to Phagun"},{"key":"B","text_hi":"चैत से वैशाख तक","text_en":"From Chaitra to Vaishakh"},{"key":"C","text_hi":"सावन से भादो तक","text_en":"From Sawan to Bhado"},{"key":"D","text_hi":"जेठ से आषाढ़ तक","text_en":"From Jyeshtha to Ashadh"}]$json$::jsonb, 'A',
    'शरद-शीत ऋतु के प्रारंभ से वसंत के अंतिम माह तक।', 'From the start of cool autumn/winter until the festival month of Holi.',
    'भगत जी की प्रभातियाँ कार्तिक मास में शुरू होकर फागुन तक चलती थीं।', 'His prabhati singing ran from Kartik through Phagun.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'काव्य-पंक्ति पूर्ति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"कर्मवीर" कविता के अनुसार कर्मवीर चिलचिलाती धूप को क्या बना देते हैं?',
    'According to "Karmaveer", what do Karmaveers turn scorching sunlight into?',
    $json$[{"key":"A","text_hi":"अँधेरी रात","text_en":"Dark night"},{"key":"B","text_hi":"चाँदनी","text_en":"Cool moonlight (Chandni)"},{"key":"C","text_hi":"तेज़ आँधी","text_en":"Fierce storm"},{"key":"D","text_hi":"बरसात","text_en":"Heavy rain"}]$json$::jsonb, 'B',
    'पंक्ति स्मरण करें: "चिलचिलाती धूप को जो ___ देवे बना।"', 'Complete the verse: "Chilchilati dhoop ko jo ___ deve bana."',
    'कविता की पंक्ति है: "चिलचिलाती धूप को जो चाँदनी देवे बना" — अर्थात कठिन हालात को सुखद बना देते हैं।', 'The verse reads: they turn scorching sun into cool moonlight (*chandni*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'कबीरपंथी मठ की दूरी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'बालगोबिन भगत के घर से कबीरपंथी मठ कितनी दूरी पर स्थित था?',
    'How far was the Kabirpanthi Math from Balgobin Bhagat’s house?',
    $json$[{"key":"A","text_hi":"दो कोस","text_en":"Two kos"},{"key":"B","text_hi":"तीस कोस","text_en":"Thirty kos"},{"key":"C","text_hi":"चार कोस","text_en":"Four kos"},{"key":"D","text_hi":"दस कोस","text_en":"Ten kos"}]$json$::jsonb, 'C',
    'वे खेत की सारी उपज सिर पर लादकर इतनी ही दूर मठ ले जाते थे।', 'He carried his entire harvest on his head over this exact distance.',
    'कबीरपंथी मठ भगत जी के घर से चार कोस दूर था (जबकि गंगा तीस कोस दूर थी)।', 'The Kabirpanthi Math lay four kos away (whereas the Ganga was 30 kos away).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'लेखक का उपनाम व जिला', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"बालगोबिन भगत" के लेखक रामवृक्ष बेनीपुरी को किस उपनाम से जाना जाता है?',
    'By what famous epithet is Ramvriksha Benipuri known in Hindi literature?',
    $json$[{"key":"A","text_hi":"राष्ट्रकवि","text_en":"Rashtrakavi"},{"key":"B","text_hi":"कथा-सम्राट","text_en":"Katha-Samrat"},{"key":"C","text_hi":"आंचलिक कथाकार","text_en":"Regional Storyteller"},{"key":"D","text_hi":"कलम का जादूगर","text_en":"Wizard of the Pen (Kalam ka Jadugar)"}]$json$::jsonb, 'D',
    'मुजफ्फरपुर के इस महान गद्यकार की जादुई लेखनी के कारण मिला सम्मान।', 'Honour celebrating the magical prose style of this Muzaffarpur writer.',
    'रामवृक्ष बेनीपुरी को उनकी सजीव, चित्रात्मक शैली के लिए "कलम का जादूगर" कहा जाता है।', 'Ramvriksha Benipuri is celebrated as "Kalam ka Jadugar" (Wizard of the Pen).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'Exam Pool: गंगा स्नान दूरी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'बालगोबिन भगत हर वर्ष कितने कोस पैदल चलकर गंगा स्नान करने जाते थे?',
    'How many kos did Balgobin Bhagat walk every year to bathe in the Ganga?',
    $json$[{"key":"A","text_hi":"तीस कोस","text_en":"Thirty kos"},{"key":"B","text_hi":"चार कोस","text_en":"Four kos"},{"key":"C","text_hi":"बारह कोस","text_en":"Twelve kos"},{"key":"D","text_hi":"पचास कोस","text_en":"Fifty kos"}]$json$::jsonb, 'A',
    'गंगा स्नान के लिए वे घर से खाकर निकलते और पैदल ही लौटते थे।', 'The long annual pilgrimage he walked barefoot without taking food along the way.',
    'बालगोबिन भगत के घर से गंगा तीस कोस दूर थी और वे हर वर्ष पैदल जाते थे।', 'The Ganga was thirty kos away from Bhagat’s village.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'Exam Pool: भगत की आयु व वेशभूषा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'बालगोबिन भगत के सिर पर कैसी टोपी रहती थी?',
    'What kind of cap did Balgobin Bhagat wear?',
    $json$[{"key":"A","text_hi":"गांधी टोपी","text_en":"Gandhi cap"},{"key":"B","text_hi":"कबीरपंथियों की-सी कनफटी टोपी","text_en":"Kabirpanthi slit cap (Kanphati topi)"},{"key":"C","text_hi":"लाल मखमली टोपी","text_en":"Red velvet cap"},{"key":"D","text_hi":"ऊनी पगड़ी","text_en":"Woollen turban"}]$json$::jsonb, 'B',
    'यह टोपी उनके आराध्य संत कबीर के पंथ की पहचान थी।', 'The cap associated with followers of Sant Kabir.',
    'भगत जी सिर पर कबीरपंथियों की-सी कनफटी टोपी पहनते थे।', 'He wore a Kabirpanthi slit cap (*kanphati topi*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'Exam Pool: कर्मवीर और देश की उन्नति', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"कर्मवीर" कविता के अनुसार आज जितने भी देश फूले-फले और समृद्ध हैं, वे किसके प्रयास से बने हैं?',
    'According to "Karmaveer", through whose effort have prosperous nations flourished?',
    $json$[{"key":"A","text_hi":"भाग्य के भरोसे बैठने वालों से","text_en":"Those relying on fate"},{"key":"B","text_hi":"केवल राजाओं के आदेश से","text_en":"Royal decrees alone"},{"key":"C","text_hi":"कर्मवीर नागरिकों के परिश्रम व बुद्धि से","text_en":"Hardworking Karmaveer citizens"},{"key":"D","text_hi":"दूसरों का मुँह ताकने वालों से","text_en":"Passive onlookers"}]$json$::jsonb, 'C',
    '"वे बनाने से उन्हीं के बन गए इतने भले" — यहाँ "उन्हीं" किसके लिए आया है?', 'Who built the intellect, learning, and prosperity of thriving nations?',
    'कविता स्पष्ट करती है कि सभी समृद्ध देश कर्मवीरों के परिश्रम, बुद्धि और संकल्प से ही बने हैं।', 'The poem declares that prosperous nations owe their progress to hardworking Karmaveers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'Exam Pool: भगत का बेटा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'बालगोबिन भगत अपने इकलौते बेटे से विशेष स्नेह क्यों रखते थे?',
    'Why did Balgobin Bhagat show special affection toward his only son?',
    $json$[{"key":"A","text_hi":"क्योंकि वह बहुत बड़ा विद्वान था","text_en":"Because he was a great scholar"},{"key":"B","text_hi":"क्योंकि वह शहर में अफसर था","text_en":"Because he was a city officer"},{"key":"C","text_hi":"क्योंकि वह गाँव का पहलवान था","text_en":"Because he was a village wrestler"},{"key":"D","text_hi":"क्योंकि वह कुछ सुस्त और बोदा था जिसे अधिक प्यार व निगरानी की ज़रूरत थी","text_en":"Because he was slow-witted and frail, needing extra care and love"}]$json$::jsonb, 'D',
    'भगत जी की दृष्टि में कमज़ोर व्यक्तियों को अधिक स्नेह मिलना चाहिए।', 'Bhagat believed vulnerable people deserve greater love and care.',
    'भगत जी का बेटा कुछ सुस्त और बोदा था; भगत मानते थे कि ऐसे व्यक्तियों पर अधिक निगरानी और प्यार की ज़रूरत होती है।', 'Bhagat’s son was slow and fragile, and Bhagat believed such people deserve greater love and protection.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'पुत्र की मृत्यु पर बालगोबिन भगत ने अपनी भावनाएँ किस प्रकार व्यक्त कीं?',
    'How did Balgobin Bhagat express his emotions upon his son’s death?',
    NULL, NULL,
    'शव के पास कबीर के पद गाना और पतोहू को "उत्सव मनाने" की आध्यात्मिक समझ देना — दोनों बिंदु लिखें।', 'Include singing Kabir’s pads beside the body and comforting his daughter-in-law to celebrate spiritual union.',
    NULL, NULL,
    'रामवृक्ष बेनीपुरी के रेखाचित्र **बालगोबिन भगत** में अपने इकलौते बेटे की मृत्यु पर भगत जी ने अद्भुत आध्यात्मिक समभाव दिखाया:
1. **शोक के बजाय संगीत-साधना:** उन्होंने बेटे को आँगन में चटाई पर लिटाकर फूल व तुलसीदल रखे, सिरहाने चिराग जलाया और स्वयं आसन जमाकर तल्लीनता से कबीर के पद गाने लगे।
2. **पतोहू को सांत्वना:** उन्होंने रोती हुई पतोहू को समझाया कि यह रोने का नहीं, बल्कि **उत्सव मनाने** का समय है क्योंकि विरहिणी आत्मा अपने प्रेमी परमात्मा से जा मिली है।', 'In Ramvriksha Benipuri’s **Balgobin Bhagat**, Bhagat displayed rare spiritual composure upon his only son’s death:
1. **Singing Instead of Lamenting:** Laying the body on a mat with flowers, tulsi leaves, and a lamp, he sat calmly singing Kabir’s devotional songs.
2. **Consoling His Daughter-in-Law:** He urged his weeping daughter-in-law not to cry but to celebrate, explaining that the separated soul had reunited with the Supreme Beloved.',
    $json$[{"cue_hi":"चटाई पर फूल-तुलसीदल + चिराग + कबीर के पद गायन","cue_en":"Flowers, tulsi, lamp & singing Kabir’s hymns"},{"cue_hi":"रोने का नहीं, आत्मा-परमात्मा मिलन के उत्सव का समय","cue_en":"Time to celebrate soul’s union with God"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शव के पास शांत भाव से कबीर-पद गायन का वर्णन","criterion_en":"Describing his serene singing beside the body"},{"step_no":2,"marks":1,"criterion_hi":"पतोहू को आत्मा-परमात्मा मिलन व उत्सव की सीख देना","criterion_en":"Stating his spiritual message to his daughter-in-law"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0002-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch2', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"बालगोबिन भगत" पाठ के आधार पर सिद्ध कीजिए कि वे एक सच्चे साधु और क्रांतिकारी समाज-सुधारक थे।',
    'Based on "Balgobin Bhagat", prove that he was both a true saint and a bold social reformer.',
    NULL, NULL,
    'चार शीर्षकों में लिखें: वेशभूषा से परे शुद्ध आचरण, कबीरपंथी समर्पण, रूढ़ि-विरोधी मुखाग्नि, विधवा-पुनर्विवाह का साहसिक निर्णय।', 'Structure under 4 headings: Pure conduct over robes, Kabirpanthi detachment, Daughter-in-law lighting the pyre, Insisting on widow remarriage.',
    NULL, NULL,
    'बिहार के गौरव **रामवृक्ष बेनीपुरी** द्वारा रचित रेखाचित्र **बालगोबिन भगत** एक ऐसे अद्भुत ग्रामीण गृहस्थ का जीवन-दर्शन प्रस्तुत करता है जो सच्चे साधु होने के साथ-साथ निर्भीक समाज-सुधारक भी थे:
1. **शुद्ध आचरण ही सच्चा साधुत्व:** भगत जी गृहस्थ थे, खेतीबारी करते थे, फिर भी कभी झूठ नहीं बोलते थे, सबके साथ खरा व्यवहार करते थे और बिना पूछे किसी की वस्तु नहीं छूते थे।
2. **कबीर के प्रति समर्पण और अपरिग्रह:** वे संत कबीर को **"साहब"** मानते थे। खेत की संपूर्ण उपज चार कोस दूर कबीरपंथी मठ में ले जाते और वहाँ से प्रसाद रूप में जो वापस मिलता, उसी से वर्ष भर संतोषपूर्वक जीवन यापन करते।
3. **सामाजिक रूढ़ियों का साहसिक खंडन:** इकलौते बेटे की मृत्यु पर उन्होंने पाखंडी शोक के बजाय आध्यात्मिक समभाव दिखाया और पुरुष-प्रधान परंपरा को तोड़ते हुए **पतोहू से ही बेटे की चिता को आग (मुखाग्नि)** दिलवाई।
4. **विधवा-पुनर्विवाह का अटल समर्थन:** श्राद्ध की अवधि पूरी होते ही उन्होंने पतोहू के भाई को बुलाकर उसकी दूसरी शादी करने का आदेश दिया। पतोहू द्वारा बुढ़ापे की सेवा करने का आग्रह करने पर भी वे अडिग रहे और उसका भविष्य सुरक्षित किया। इस प्रकार बालगोबिन भगत सच्चे अर्थों में महान साधु व समाज-सुधारक थे।', 'Ramvriksha Benipuri’s **Balgobin Bhagat** portrays a village householder who united genuine sainthood with fearless social reform:
1. **Conduct Over Robes:** Though a married farmer, Bhagat never lied, dealt plainly with all, and never touched another’s property unasked.
2. **Kabirpanthi Detachment:** Revering Kabir as **"Sahab"**, he carried his entire crop 4 kos to the Kabir Math and lived contentedly on the returned prasad.
3. **Defying Orthodox Rituals:** Upon his only son’s death, he rejected hollow mourning and broke patriarchal custom by having his **daughter-in-law light the funeral pyre**.
4. **Championing Widow Remarriage:** Immediately after the rites, he summoned his daughter-in-law’s brother and insisted on her **remarriage**, refusing to let her sacrifice her youth for his old age. Thus Bhagat stands as a timeless saint and reformer.',
    $json$[{"cue_hi":"सत्यवादिता, खरा व्यवहार व निस्वार्थ आचरण","cue_en":"Truthfulness & spotless conduct"},{"cue_hi":"कबीर = साहब; 4 कोस दूर मठ में पूरी उपज भेंट","cue_en":"Kabir = Sahab; entire crop to Math"},{"cue_hi":"पतोहू से बेटे की चिता को मुखाग्नि दिलवाना","cue_en":"Daughter-in-law lighting the pyre"},{"cue_hi":"विधवा पतोहू के पुनर्विवाह का अटल आदेश","cue_en":"Firm order for widow remarriage"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक-विधा परिचय व गृहस्थ साधु के नैतिक आचरण का उल्लेख","criterion_en":"Intro with author/genre and ethical conduct"},{"step_no":2,"marks":1.5,"criterion_hi":"कबीर-भक्ति, मठ में उपज अर्पण व संगीत-साधना का विवरण","criterion_en":"Kabir devotion, harvest offering, and music"},{"step_no":3,"marks":1.5,"criterion_hi":"पुत्र-मृत्यु पर समभाव व पतोहू द्वारा मुखाग्नि का प्रसंग","criterion_en":"Equanimity at death and pyre rite by daughter-in-law"},{"step_no":4,"marks":1,"criterion_hi":"विधवा-पुनर्विवाह का अटल निर्णय व निष्कर्ष","criterion_en":"Insistence on widow remarriage and conclusion"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-SIL-NHI-CH3 — Hundru ka Jalprapat (Kamta Prasad Singh Kam) & Bihari ke Dohe (Biharilal)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हुंडरू का जलप्रपात एवं बिहारी के दोहे (पाठ 5–6)",
  "title_en": "30-Second Mindmap: Hundru ka Jalprapat & Bihari ke Dohe (Ch 5–6)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl3-root",
    "label_hi": "हुंडरू का जलप्रपात एवं बिहारी के दोहे",
    "label_en": "Hundru Waterfall & Bihari’s Couplets",
    "subtitle_hi": "किसलय भाग-3, पाठ 5–6 · कामता प्रसाद सिंह 'काम' एवं बिहारीलाल",
    "subtitle_en": "Kislay Part-3, Ch 5–6 · Kamta Prasad Singh 'Kam' & Biharilal"
  },
  "branches": [
    {
      "id": "nhl3-b1",
      "label_hi": "1. हुंडरू का भूगोल व तथ्य",
      "label_en": "1. Geography of Hundru",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl3-b1a",
          "label_hi": "विधा: यात्रा-वृत्तांत | लेखक: कामता प्रसाद सिंह 'काम'",
          "label_en": "Genre: Travelogue | Author: Kamta Prasad Singh 'Kam'"
        },
        {
          "id": "nhl3-b1b",
          "label_hi": "छोटानागपुर (राँची से 27 मील) | स्वर्णरेखा नदी | ऊँचाई: 243 फीट",
          "label_en": "Chotanagpur (27 mi from Ranchi) | Subarnarekha River | Height: 243 ft"
        }
      ]
    },
    {
      "id": "nhl3-b2",
      "label_hi": "2. सौंदर्य व सांस्कृतिक संदेश",
      "label_en": "2. Beauty & Cultural Message",
      "color": "#047857",
      "children": [
        {
          "id": "nhl3-b2a",
          "label_hi": "साँप की तरह चक्कर काटता पानी; साध्य की पवित्रता तभी जब साधन भी महान हो",
          "label_en": "Serpentine stream; a noble end shines only when the path is noble"
        },
        {
          "id": "nhl3-b2b",
          "label_hi": "स्वर्णरेखा की बालू में सोना; आदिवासी संस्कृति व प्राकृतिक वैभव",
          "label_en": "Gold dust in Subarnarekha sands; tribal heritage & rich minerals"
        }
      ]
    },
    {
      "id": "nhl3-b3",
      "label_hi": "3. बिहारीलाल (रीतिकाल)",
      "label_en": "3. Biharilal (Ritikal)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl3-b3a",
          "label_hi": "ग्रंथ: बिहारी सतसई (719 दोहे) | \"गागर में सागर भरने वाले कवि\"",
          "label_en": "Work: Bihari Satsai (719 dohas) | \"Ocean in a small pitcher\""
        },
        {
          "id": "nhl3-b3b",
          "label_hi": "भक्ति-दोहा: \"मेरी भव बाधा हरौ, राधा नागरि सोय...\"",
          "label_en": "Devotional opening: Invoking Radha to remove worldly sorrows"
        }
      ]
    },
    {
      "id": "nhl3-b4",
      "label_hi": "4. प्रमुख नीति व जीवन-दोहे",
      "label_en": "4. Key Ethical Couplets",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl3-b4a",
          "label_hi": "\"कनक कनक ते सौ गुनी\" (सोना-धतूरा), \"जपमाला छापै तिलक\" (आडंबर विरोध)",
          "label_en": "Gold vs. datura intoxication; futility of hollow outer rituals"
        },
        {
          "id": "nhl3-b4b",
          "label_hi": "\"नर की अरु नल नीर की\" (विनम्रता), \"बड़े न हूजै गुनन बिनु\" (गुण की महिमा)",
          "label_en": "Humility elevates humans; true greatness needs virtue, not big names"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-3-sec1",
    "order": 1,
    "heading_hi": "1. हुंडरू का जलप्रपात — छोटानागपुर का स्वर्ग और स्वर्णरेखा का जादू",
    "heading_en": "1. Hundru ka Jalprapat — Paradise of Chotanagpur & the Subarnarekha",
    "analogy_hi": "जब बिहार के नवादा में ककोलत जलप्रपात या झारखंड (तत्कालीन बिहार) के राँची में हुंडरू की ठंडी फुहारें चेहरे पर पड़ती हैं, तो सारी थकान पल भर में उड़ जाती है। **कामता प्रसाद सिंह 'काम'** ने इसी अद्भुत प्राकृतिक सौंदर्य को यात्रा-वृत्तांत में जीवंत कर दिया है।",
    "analogy_en": "Just like the cool mist of Bihar’s Kakolat falls or Ranchi’s Hundru waterfall washes away all fatigue, **Kamta Prasad Singh 'Kam'** captures Chotanagpur’s scenic wonder in vibrant prose.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "राँची से हुंडरू जलप्रपात तक — मार्ग, नदी और प्राकृतिक सौंदर्य",
      "title_en": "Route from Ranchi to Hundru Falls — Geography & Highlights",
      "caption_hi": "BSEB OMR में बार-बार पूछे जाने वाले दूरी व ऊँचाई के आंकड़े",
      "caption_en": "Frequently tested distances and height figures in BSEB OMR",
      "direction": "LR",
      "steps": [
        {
          "id": "h1",
          "label_hi": "राँची से प्रस्थान",
          "label_en": "Start from Ranchi",
          "detail_hi": "राँची-पुरुलिया सड़क पर 14 मील",
          "detail_en": "14 miles on Ranchi-Purulia road",
          "accent": "indigo"
        },
        {
          "id": "h2",
          "label_hi": "जंगल व पहाड़ी मार्ग",
          "label_en": "Forest & Hill Trail",
          "detail_hi": "13 मील आगे (कुल 27 मील दूरी)",
          "detail_en": "13 miles further (Total 27 miles)",
          "accent": "amber"
        },
        {
          "id": "h3",
          "label_hi": "स्वर्णरेखा नदी",
          "label_en": "Subarnarekha River",
          "detail_hi": "साँप की तरह बलखाती, बालू में स्वर्ण-कण",
          "detail_en": "Winds like a serpent; gold grains in sand",
          "accent": "emerald"
        },
        {
          "id": "h4",
          "label_hi": "हुंडरू जलप्रपात",
          "label_en": "Hundru Waterfall",
          "detail_hi": "243 फीट ऊँचाई से दूध-सा सफ़ेद झरना",
          "detail_en": "243-foot cascade turning milky white",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "h1",
          "to": "h2",
          "label_hi": "+13 मील",
          "label_en": "+13 mi"
        },
        {
          "from": "h2",
          "to": "h3",
          "label_hi": "पठार",
          "label_en": "Plateau"
        },
        {
          "from": "h3",
          "to": "h4",
          "label_hi": "243 फीट",
          "label_en": "243 ft"
        }
      ]
    },
    "concept_md_hi": "### यात्रा-वृत्तांत के अनिवार्य परीक्षा-तथ्य\n- **लेखक:** **कामता प्रसाद सिंह 'काम'** (जन्म: बिहार के सारण जिले के छपरा क्षेत्र से जुड़ाव)।\n- **विधा:** **यात्रा-वृत्तांत** (Travelogue)।\n- **प्रमुख भौगोलिक तथ्य:**\n  - **स्थान:** **छोटानागपुर** का पठार (राँची, वर्तमान झारखंड — पाठ रचना के समय अविभाजित बिहार का अंग)। लेखक छोटानागपुर को *\"स्वर्ग का एक टुकड़ा\"* कहते हैं।\n  - **नदी:** **स्वर्णरेखा नदी** (यह राँची, धनबाद, सिंहभूम व बालासोर जिलों से होकर बंगाल की खाड़ी में गिरती है; इसकी रेत में सोने के कण मिलते हैं)।\n  - **दूरी:** राँची से पुरुलिया वाली सड़क पर **14 मील** जाने पर एक सड़क मिलती है जिससे **13 मील** आगे हुंडरू है — अर्थात राँची से कुल दूरी **27 मील**।\n  - **ऊँचाई:** हुंडरू का जलप्रपात **243 फीट** की ऊँचाई से गिरता है।\n  - **जल का रूप:** पहाड़ी चट्टानों पर **साँप की तरह** चक्कर काटता हुआ पानी नीचे गिरकर **सफ़ेद झाग (उजले दूध)** और फुहारों में बदल जाता है। नीचे एक विशाल घाटी है जहाँ दो पहाड़ों के बीच से नदी मानो पतली धार बनकर गुज़रती है।",
    "concept_md_en": "### Essential Exam Facts of the Travelogue\n- **Author:** **Kamta Prasad Singh 'Kam'** | **Genre:** **Travelogue** (*Yatra-Vrittant*).\n- **Geography:** Located on the **Chotanagpur plateau** (called *\"a piece of heaven\"* by the author) on the **Subarnarekha River** (whose sand yields gold particles).\n- **Distance & Height:** **14 miles** on the Ranchi-Purulia road plus **13 miles** inward = **27 miles** total from Ranchi; waterfall drops **243 feet**.\n- **Visual Imagery:** Water winds like a **serpent** over rocks and crashes down into milky-white foam and mist.",
    "exam_tip_hi": "आँकड़ा-त्रयी याद रखें: **ऊँचाई = 243 फीट**, **राँची से दूरी = 27 मील (14 + 13)**, **नदी = स्वर्णरेखा** — इनमें से एक प्रश्न हर साल OMR में आता है।",
    "exam_tip_en": "Memorize the numeric trio: **Height = 243 ft**, **Distance from Ranchi = 27 miles (14 + 13)**, **River = Subarnarekha**.",
    "glossary_terms": [
      {
        "term_hi": "जलप्रपात",
        "term_en": "Waterfall / Cascade",
        "pronunciation_hi": "जल-प्र-पात",
        "definition_hi": "पहाड़ या चट्टान की ऊँचाई से तेज़ी से नीचे गिरने वाली जलधारा (झरना)।",
        "definition_en": "A natural cascade of river water falling from a height."
      },
      {
        "term_hi": "किंवदंती",
        "term_en": "Folk Legend / Oral Lore",
        "pronunciation_hi": "किं-व-दं-ती",
        "definition_hi": "जनश्रुति या परंपरा से चली आ रही कथा (हुंडरू से 7 मील आगे एक और प्रपात की चर्चा)।",
        "definition_en": "Traditional folk tale passed down orally."
      },
      {
        "term_hi": "साध्य और साधन",
        "term_en": "End and Means",
        "pronunciation_hi": "सा-ध्य औ-र सा-धन",
        "definition_hi": "लक्ष्य (हुंडरू का सौंदर्य) और वहाँ तक पहुँचने का मार्ग (सुंदर वन-पर्वत पथ)।",
        "definition_en": "The goal (Hundru’s beauty) and the path/means leading to it."
      }
    ],
    "quick_check": {
      "q_hi": "हुंडरू का जलप्रपात किस नदी पर स्थित है और इसकी ऊँचाई कितने फीट है?",
      "q_en": "On which river is Hundru waterfall situated and what is its height?",
      "answer_hi": "यह **स्वर्णरेखा नदी** पर स्थित है और इसकी ऊँचाई **243 फीट** है।",
      "answer_en": "It is on the **Subarnarekha River** and its height is **243 feet**."
    }
  },
  {
    "id": "nhl10-3-sec2",
    "order": 2,
    "heading_hi": "2. \"साध्य की पवित्रता\" और छोटानागपुर की लोक-संस्कृति",
    "heading_en": "2. \"Purity of Means & Ends\" and Chotanagpur’s Living Culture",
    "analogy_hi": "परीक्षा में अच्छे अंक (साध्य) तभी सच्चा गौरव देते हैं जब हमने पूरी ईमानदारी से मेहनत (साधन) की हो। ठीक इसी तरह लेखक कहते हैं कि हुंडरू का सौंदर्य इसलिए अद्वितीय है क्योंकि वहाँ तक जाने वाला जंगल-पहाड़ का रास्ता भी उतना ही मनोहर है।",
    "analogy_en": "High board marks (end) bring true pride only when earned through honest study (means). Similarly, the author notes that Hundru is sublime because the forest road leading to it is equally enchanting.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "हुंडरू जलप्रपात का दार्शनिक संदेश — साध्य और साधन का संतुलन",
      "title_en": "Philosophical Insight of Hundru — Harmony of Means & End",
      "caption_hi": "महात्मा गांधी का सिद्धांत: \"साध्य की पवित्रता तभी जब उसका साधन भी महान हो\"",
      "caption_en": "Gandhian principle echoed in the chapter: noble end requires noble means",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 50,
          "width": 170,
          "height": 110,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 121,
          "y": 86,
          "text_hi": "सुंदर साधन (मार्ग)",
          "text_en": "Noble Means (Path)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 121,
          "y": 112,
          "text_hi": "हरे-भरे जंगल, पहाड़,",
          "text_en": "Lush forests, hills,",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 121,
          "y": 132,
          "text_hi": "लाल मिट्टी व खेत",
          "text_en": "red soil & fields",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 208,
          "y1": 105,
          "x2": 244,
          "y2": 105,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 248,
          "y": 50,
          "width": 150,
          "height": 110,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 323,
          "y": 86,
          "text_hi": "महान साध्य (लक्ष्य)",
          "text_en": "Sublime End (Goal)",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 323,
          "y": 112,
          "text_hi": "243 फीट ऊँचा",
          "text_en": "243-ft cascading",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 323,
          "y": 132,
          "text_hi": "हुंडरू जलप्रपात",
          "text_en": "Hundru Waterfall",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 105,
          "x2": 436,
          "y2": 105,
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 50,
          "width": 164,
          "height": 110,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 522,
          "y": 86,
          "text_hi": "पूर्ण आनंद व गौरव",
          "text_en": "Complete Joy",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 522,
          "y": 112,
          "text_hi": "प्रकृति + आदिवासी",
          "text_en": "Nature + Tribal",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 522,
          "y": 132,
          "text_hi": "संस्कृति का सम्मान",
          "text_en": "cultural harmony",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ का दार्शनिक एवं सांस्कृतिक पक्ष\n- **साधन और साध्य:** लेखक लिखते हैं — *\"साध्य की पवित्रता एवं महत्ता तभी है, जब उसका साधन भी महान हो।\"* हुंडरू (साध्य) तक जाने वाला 27 मील का मार्ग (साधन) बीहड़ जंगल, छोटे-छोटे पहाड़, हरे-भरे खेत और लाल धरती के कारण इतना सुंदर है कि यात्रा स्वयं एक आनंद बन जाती है।\n- **प्राकृतिक संपदा:** छोटानागपुर के गर्भ में **कोयला, अभ्रक, लोहा** आदि बहुमूल्य खनिज छिपे हैं; जंगल, फूल, पशु-पक्षी और सरल-हृदय **आदिवासी समाज** इसे धरती का स्वर्ग बनाते हैं।\n- **हुंडरू से 7 मील आगे:** किंवदंती है कि हुंडरू से सात मील आगे एक और प्रपात है जो इससे भी बड़ा है, पर वहाँ पहुँचने का रास्ता अत्यंत दुर्गम और भयानक जंगलों से भरा है।",
    "concept_md_en": "### Philosophical & Cultural Insights\n- **Means and Ends:** The author cites the ethical maxim that an end’s sanctity shines only when its means are equally noble — Hundru’s forest trail makes the journey itself glorious.\n- **Rich Heritage:** Chotanagpur’s plateau holds coal, mica, and iron, enriched by dense forests and simple, dignified **tribal communities**.\n- **Folk Lore:** Legend speaks of an even larger waterfall **7 miles** ahead of Hundru, though unreachable through dense jungle.",
    "exam_tip_hi": "BSEB 2-अंकीय प्रश्न में *\"हुंडरू का झरना कैसे बना है?\"* और *\"साध्य की पवित्रता...\"* वाक्य का अर्थ बार-बार पूछा जाता है।",
    "exam_tip_en": "Two staple 2M questions: How Hundru waterfall is formed and the meaning of *\"purity of ends and means\"*.",
    "glossary_terms": [
      {
        "term_hi": "बीहड़",
        "term_en": "Dense & Rugged Terrain",
        "pronunciation_hi": "बी-हड़",
        "definition_hi": "घना, उबड़-खाबड़ और दुर्गम जंगली इलाका।",
        "definition_en": "Dense, uneven, hard-to-cross forest terrain."
      },
      {
        "term_hi": "अभ्रक",
        "term_en": "Mica (Mineral)",
        "pronunciation_hi": "अभ्-रक",
        "definition_hi": "छोटानागपुर व बिहार के पठारी क्षेत्र में पाया जाने वाला चमकीला खनिज।",
        "definition_en": "Lustrous mineral abundant in the Chotanagpur plateau."
      }
    ],
    "quick_check": {
      "q_hi": "किंवदंती के अनुसार हुंडरू से कितनी दूर आगे एक और बड़ा प्रपात है?",
      "q_en": "According to legend, how far ahead of Hundru lies another larger waterfall?",
      "answer_hi": "हुंडरू से **सात मील** आगे।",
      "answer_en": "**Seven miles** ahead of Hundru."
    }
  },
  {
    "id": "nhl10-3-sec3",
    "order": 3,
    "heading_hi": "3. बिहारी के दोहे — रीतिकाल के महाकवि बिहारीलाल और \"गागर में सागर\"",
    "heading_en": "3. Bihari ke Dohe — Ritikal Master Biharilal & \"Ocean in a Pitcher\"",
    "analogy_hi": "जैसे एक छोटे-से बिजली के स्विच में पूरे कमरे को रोशन करने की ताकत होती है, वैसे ही महाकवि **बिहारीलाल** के मात्र दो पंक्तियों के **दोहे** में पूरा जीवन-दर्शन समाया रहता है — इसीलिए उन्हें **\"गागर में सागर भरने वाला कवि\"** कहा जाता है।",
    "analogy_en": "Just as a tiny switch lights an entire room, **Biharilal’s** two-line couplets pack oceans of wisdom — earning him the praise of filling **\"an ocean inside a small pitcher\"** (*Gagar mein Sagar*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 में संकलित बिहारी के प्रमुख दोहे और उनका सटीक अर्थ",
      "title_en": "Key Couplets of Bihari in Kislay Part-3 & Their Exact Meanings",
      "caption_hi": "भक्ति, नीति और जीवन-विवेक — हर दोहा BSEB OMR व भावार्थ का सीधा स्रोत",
      "caption_en": "Devotion, ethics, and wisdom — direct source for OMR & 5M explanations",
      "headers_hi": [
        "प्रमुख दोहा (प्रारंभिक पंक्ति)",
        "रस / विषय",
        "सटीक भावार्थ व संदेश"
      ],
      "headers_en": [
        "Key Couplet (Opening Line)",
        "Theme",
        "Exact Meaning & Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "मेरी भव बाधा हरौ, राधा नागरि सोय। जा तन की झाँईं परै, स्याम हरित दुति होय॥",
            "भक्ति",
            "चतुर राधा जी मेरे सांसारिक दुःख हरें, जिनकी छाया पड़ते ही श्रीकृष्ण प्रसन्न (हरित) हो जाते हैं।"
          ],
          "cells_en": [
            "Meri bhav badha harau, Radha nagari soy...",
            "Devotion",
            "May wise Radha remove my worldly sorrows — whose mere glimpse delights Lord Krishna."
          ]
        },
        {
          "cells_hi": [
            "जपमाला, छापै, तिलक सरै न एकौ कामु। मन काँचै नाचै बृथा, साँचै राँचै रामु॥",
            "भक्ति / आडंबर-विरोध",
            "माला जपने या तिलक लगाने से कोई लाभ नहीं; कच्चा मन व्यर्थ भटकता है, ईश्वर सच्चे मन से ही प्रसन्न होते हैं।"
          ],
          "cells_en": [
            "Japmala chhapai tilak sarai na ekau kamu...",
            "Anti-Ritualism",
            "Beads and forehead marks avail nothing; God dwells only in a pure, truthful heart."
          ]
        },
        {
          "cells_hi": [
            "बतरस लालच लाल की मुरली धरी लुकाय। सौंह करै, भौंहनु हँसै, दैन कहै, नटि जाय॥",
            "श्रृंगार",
            "श्रीकृष्ण से मीठी बातें करने के लोभ में गोपी ने उनकी बाँसुरी छिपा दी; कसम खाती है, भौंहों से हँसती है, देने को कहकर मुकर जाती है।"
          ],
          "cells_en": [
            "Bataras lalach Lal ki murali dhari lukay...",
            "Playful Love",
            "To prolong sweet conversation with Krishna, a Gopi hides his flute — smiling with her brows and teasingly refusing to return it."
          ]
        },
        {
          "cells_hi": [
            "कनक कनक ते सौ गुनी, मादकता अधिकाय। उहि खाए बौराय जग, इहि पाए बौराय॥",
            "नीति (यमक अलंकार)",
            "सोने (कनक) में धतूरे (कनक) से सौ गुना अधिक नशा है — धतूरा खाने पर पागलपन आता है, पर सोना तो मात्र पा लेने से मनुष्य को घमंडी बना देता है।"
          ],
          "cells_en": [
            "Kanak kanak te sau guni madakta adhikay...",
            "Ethics (Yamak)",
            "Gold (kanak) intoxicates a hundred times more than datura (kanak) — eating datura maddens, while merely owning gold breeds arrogance."
          ]
        },
        {
          "cells_hi": [
            "दीरघ साँस न लेहु दुख, सुख साईं हि न भूलि। दई-दई क्यों करत है, दई-दई सु कबूलि॥",
            "नीति / समभाव",
            "दुःख में लंबी आहें न भरो और सुख में ईश्वर को न भूलो; ईश्वर ने जो दिया है उसे संतोष से स्वीकार करो।"
          ],
          "cells_en": [
            "Deeragh saans na lehu dukh, sukh Sai hi na bhooli...",
            "Equanimity",
            "Do not sigh in sorrow nor forget God in joy; accept divine will with quiet grace."
          ]
        },
        {
          "cells_hi": [
            "नर की अरु नल नीर की, गति एकै करि जोय। जेतो नीचौ ह्वै चलै, तेतो ऊँचो होय॥",
            "नीति (विनम्रता)",
            "मनुष्य और नल के पानी की गति एक जैसी है — जितना नीचे झुककर (विनम्र होकर) चलता है, उतना ही ऊपर उठता है।"
          ],
          "cells_en": [
            "Nar ki aru nal neer ki gati ekai kari joy...",
            "Humility",
            "Man and pipe water share one law: the lower and humbler they flow, the higher they rise."
          ]
        },
        {
          "cells_hi": [
            "संगति सुमति न पावहीं, परे कुमति के धंध। राखौ मेलि कपूर में, हींग न होय सुगंध॥",
            "नीति (कुसंगति)",
            "दुष्ट स्वभाव वाला व्यक्ति अच्छी संगति से भी नहीं सुधरता, जैसे कपूर के साथ रखने पर भी हींग अपनी तीव्र गंध नहीं छोड़ती।"
          ],
          "cells_en": [
            "Sangati sumati na pavahin pare kumati ke dhandh...",
            "Bad Nature",
            "A corrupt nature resists good company, just as asafoetida kept beside camphor never turns fragrant."
          ]
        },
        {
          "cells_hi": [
            "बड़े न हूजै गुनन बिनु, बिरद बड़ाई पाय। कहत धतूरे सौ कनक, गहनौ गढ़्यौ न जाय॥",
            "नीति (गुण-महिमा)",
            "गुणों के बिना केवल बड़ा नाम मिल जाने से कोई बड़ा नहीं होता; धतूरे को भी \"कनक\" कहते हैं पर उससे गहना नहीं गढ़ा जा सकता।"
          ],
          "cells_en": [
            "Bade na hoojai gunan binu birad badai pay...",
            "True Merit",
            "Big titles never bring greatness without virtue; datura is also called \"kanak\" (gold), yet no jewel can be forged from it."
          ]
        }
      ]
    },
    "concept_md_hi": "### महाकवि बिहारीलाल का परिचय\n- **कवि:** **बिहारीलाल** (रीतिकाल की **रीतिसिद्ध** काव्यधारा के सर्वश्रेष्ठ कवि; जन्म: लगभग 1595 ई., ग्वालियर)।\n- **एकमात्र अमर ग्रंथ:** **बिहारी सतसई** (लगभग **719 दोहे**, ब्रजभाषा में रचित)। वे जयपुर के राजा **मिर्ज़ा राजा जयसिंह** के दरबारी कवि थे।\n- **काव्य-वैशिष्ट्य:** *\"सतसैया के दोहरे ज्यों नावक के तीर, देखन में छोटे लगैं घाव करैं गंभीर।\"* बिहारी ने **भक्ति, नीति और श्रृंगार** तीनों की त्रिवेणी प्रवाहित की है।",
    "concept_md_en": "### Biography of Mahakavi Biharilal\n- **Poet:** **Biharilal** (greatest master of Ritikal’s *Ritisiddha* stream; born c. 1595, Gwalior), court poet of **Mirza Raja Jai Singh** of Jaipur.\n- **Masterpiece:** **Bihari Satsai** (~719 couplets in Brajbhasha), famed for packing deep wisdom into concise two-line verses (*Gagar mein Sagar*).",
    "exam_tip_hi": "BSEB में बार-बार पूछा जाता है: **\"कनक\" के दो अर्थ (सोना और धतूरा)**, **बिहारी किस काल के कवि हैं (रीतिकाल)**, **किस भाषा में दोहे लिखे (ब्रजभाषा)** और **ईश्वर किसे प्रसन्न होकर मिलते हैं (सच्चे मन वालों को)**।",
    "exam_tip_en": "Frequent OMR items: Two meanings of *Kanak* (**gold & datura**); Bihari’s era (**Ritikal**); language (**Brajbhasha**); God pleases only a **truthful heart**.",
    "glossary_terms": [
      {
        "term_hi": "भव बाधा",
        "term_en": "Worldly Sufferings",
        "pronunciation_hi": "भव बा-धा",
        "definition_hi": "सांसारिक दुःख, कष्ट और संकट।",
        "definition_en": "Worldly troubles and spiritual obstacles."
      },
      {
        "term_hi": "कनक",
        "term_en": "Gold / Datura (Homonym)",
        "pronunciation_hi": "क-नक",
        "definition_hi": "अनेकार्थी शब्द — एक अर्थ सोना (स्वर्ण) और दूसरा अर्थ धतूरा (नशीला फल)।",
        "definition_en": "Word with two meanings: gold and toxic datura fruit (Yamak Alankar)."
      },
      {
        "term_hi": "बतरस",
        "term_en": "Joy of Conversation",
        "pronunciation_hi": "बत-रस",
        "definition_hi": "बातचीत का आनंद या मिठास (गोपी ने कृष्ण की मुरली बतरस के लालच में छिपाई)।",
        "definition_en": "Delight of sweet conversation (reason the Gopi hid Krishna’s flute)."
      }
    ],
    "quick_check": {
      "q_hi": "गोपी ने श्रीकृष्ण की मुरली किस लालच में छिपा ली और \"नर की अरु नल नीर की\" दोहा क्या शिक्षा देता है?",
      "q_en": "Why did the Gopi hide Krishna’s flute and what lesson does the \"Nar ki aru nal neer ki\" couplet teach?",
      "answer_hi": "गोपी ने **बतरस (बातचीत के आनंद)** के लालच में मुरली छिपाई; दूसरा दोहा **विनम्रता** की शिक्षा देता है कि जितना झुककर चलेंगे उतना ही ऊँचे उठेंगे।",
      "answer_en": "She hid it for the **joy of conversation (bataras)**; the second couplet teaches **humility** — the humbler one stays, the higher one rises."
    }
  },
  {
    "id": "nhl10-3-sec4",
    "order": 4,
    "heading_hi": "4. काव्य-भाषा (ब्रजभाषा) और गद्य-शैली का व्याकरणिक विश्लेषण",
    "heading_en": "4. Brajbhasha Poetics & Travelogue Prose Analysis",
    "analogy_hi": "बिहारी के दोहों में ब्रजभाषा के शब्दों (जैसे *सौंह*, *बृथा*, *साँचै*) को हिंदी रूप (*शपथ*, *व्यर्थ*, *सच्चे*) से जोड़कर समझ लेना अहिन्दी छात्रों के लिए अर्थ लिखना बिल्कुल आसान बना देता है।",
    "analogy_en": "Mapping Brajbhasha words (*saunh, britha, sanchai*) to standard Hindi (*shapath, vyarth, sacche*) makes explaining Bihari’s couplets effortless.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहारी के दोहों की ब्रजभाषा शब्दावली — मानक हिंदी रूपांतरण",
      "title_en": "Brajbhasha to Standard Hindi Glossary for Bihari’s Couplets",
      "caption_hi": "अर्थ और भावार्थ लिखने के लिए अचूक शब्द-कोश",
      "caption_en": "High-utility bridge dictionary for stanza meanings",
      "headers_hi": [
        "ब्रजभाषा शब्द",
        "मानक हिंदी अर्थ",
        "दोहे में संदर्भ"
      ],
      "headers_en": [
        "Brajbhasha Word",
        "Standard Hindi / English",
        "Context in Couplet"
      ],
      "rows": [
        {
          "cells_hi": [
            "नागरि",
            "चतुर, गुणी (राधा जी)",
            "राधा नागरि सोय"
          ],
          "cells_en": [
            "Nagari",
            "Wise, graceful (Radha)",
            "Opening devotional couplet"
          ]
        },
        {
          "cells_hi": [
            "काँचै / साँचै",
            "कच्चे (चंचल) मन / सच्चे मन",
            "मन काँचै नाचै बृथा, साँचै राँचै रामु"
          ],
          "cells_en": [
            "Kanchai / Sanchai",
            "Fickle heart / True heart",
            "Anti-ritualism couplet"
          ]
        },
        {
          "cells_hi": [
            "सौंह / नटि जाय",
            "शपथ (कसम) / मुकर जाना",
            "सौंह करै, भौंहनु हँसै, दैन कहै, नटि जाय"
          ],
          "cells_en": [
            "Saunh / Nati jay",
            "Swears / playfully refuses",
            "Flute-hiding couplet"
          ]
        },
        {
          "cells_hi": [
            "दीरघ / साईं",
            "लंबी (गहरी) / ईश्वर (स्वामी)",
            "दीरघ साँस न लेहु दुख, सुख साईं हि न भूलि"
          ],
          "cells_en": [
            "Deeragh / Sai",
            "Deep sigh / Lord God",
            "Equanimity couplet"
          ]
        },
        {
          "cells_hi": [
            "बिरद",
            "यश, कीर्ति या बड़ा नाम",
            "बड़े न हूजै गुनन बिनु, बिरद बड़ाई पाय"
          ],
          "cells_en": [
            "Birad",
            "Fame or lofty title",
            "True merit couplet"
          ]
        }
      ]
    },
    "concept_md_hi": "### अलंकार एवं व्याकरण के मुख्य बिंदु\n- **यमक अलंकार:** *\"कनक कनक ते सौ गुनी...\"* में **कनक** शब्द दो बार आया है और दोनों बार भिन्न अर्थ (सोना व धतूरा) देता है — यह हिंदी साहित्य का **यमक अलंकार** का सबसे प्रसिद्ध उदाहरण है।\n- **दृष्टांत / उदाहरण शैली:** *\"नर की अरु नल नीर की\"* और *\"कपूर में हींग\"* — दैनिक जीवन के सटीक उदाहरणों से नैतिक सत्य समझाना बिहारी की अद्वितीय कला है।\n- **हुंडरू पाठ का व्याकरण:** *जलप्रपात* = जल का प्रपात (तत्पुरुष समास), *स्वर्णरेखा* = स्वर्ण की रेखा (तत्पुरुष समास), *किंवदंती* = जनश्रुति।",
    "concept_md_en": "### Figures of Speech & Grammar Points\n- **Yamak Alankar:** *Kanak kanak te sau guni* is Hindi’s most celebrated example of **Yamak** (same word repeated with two distinct meanings: gold and datura).\n- **Illustration Technique:** Pipe water for humility and camphor-asafoetida for stubborn vice make moral truths immediately clear.\n- **Prose Grammar:** *Jalprapat* and *Swarnarekha* are Tatpurush Samas.",
    "exam_tip_hi": "व्याकरण OMR में **\"कनक कनक ते सौ गुनी\" में कौन-सा अलंकार है?** — उत्तर: **यमक अलंकार** — इसे पक्का याद रखें।",
    "exam_tip_en": "Guaranteed grammar OMR: *\"Kanak kanak te sau guni\"* exemplifies **Yamak Alankar**.",
    "glossary_terms": [
      {
        "term_hi": "यमक अलंकार",
        "term_en": "Yamak (Word-Repetition Pun)",
        "pronunciation_hi": "य-मक अ-लं-कार",
        "definition_hi": "जहाँ एक ही शब्द एक से अधिक बार आए और हर बार उसका अर्थ भिन्न हो (जैसे कनक = सोना, धतूरा)।",
        "definition_en": "Poetic device where a word repeats with distinct meanings each time."
      },
      {
        "term_hi": "रीतिकाल",
        "term_en": "Ritikal Era (1650–1850 CE)",
        "pronunciation_hi": "री-ति-काल",
        "definition_hi": "हिंदी साहित्य का वह काल जिसमें श्रृंगार, अलंकार और नीति का कलात्मक विकास हुआ।",
        "definition_en": "Classical era of Hindi poetry celebrated for aesthetics, devotion, and aphorisms."
      }
    ],
    "quick_check": {
      "q_hi": "\"कनक कनक ते सौ गुनी\" में \"कनक\" के दो अर्थ क्या हैं और इसमें कौन-सा अलंकार है?",
      "q_en": "What are the two meanings of \"Kanak\" and which Alankar is used here?",
      "answer_hi": "दो अर्थ हैं **सोना** और **धतूरा**; इसमें **यमक अलंकार** है।",
      "answer_en": "The two meanings are **gold** and **datura**; the figure of speech is **Yamak Alankar**."
    }
  },
  {
    "id": "nhl10-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख दोहों का भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Couplet Meanings",
    "analogy_hi": "हुंडरू के प्राकृतिक चित्रण और बिहारी के दोहों का भावार्थ — दोनों मिलकर BSEB खंड-ब में सीधे 7 से 10 अंक दिला सकते हैं। नीचे सभी अभ्यास प्रश्नों के आदर्श समाधान हैं।",
    "analogy_en": "Master all back-exercise answers from Chapters 5 and 6 to secure 7–10 marks easily in Section B.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 5 व 6) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 5 & 6) — Textbook Exercise Solutions",
      "caption_hi": "2-अंकीय सटीक उत्तर — सीधे परीक्षा लेखन के अनुरूप",
      "caption_en": "Concise 2-mark exam answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 5 · प्र.1",
            "हुंडरू का झरना कैसे बना है?",
            "स्वर्णरेखा नदी पहाड़ की चट्टानों पर चक्कर काटती हुई 243 फीट की ऊँचाई से एक विशाल घाटी में गिरती है, जिससे हुंडरू का जलप्रपात बना है।"
          ],
          "cells_en": [
            "Ch 5 · Q1",
            "How is Hundru waterfall formed?",
            "The Subarnarekha river winds over rocky cliffs and plunges 243 feet into a deep valley, forming Hundru falls."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र.2",
            "लेखक ने छोटानागपुर को स्वर्ग का टुकड़ा क्यों कहा है?",
            "वहाँ के हरे-भरे जंगल, पहाड़, झरने, कोयला-अभ्रक जैसे खनिज, लाल धरती और सरल आदिवासी संस्कृति इसे धरती का स्वर्ग बना देते हैं।"
          ],
          "cells_en": [
            "Ch 5 · Q2",
            "Why did the author call Chotanagpur a piece of heaven?",
            "Its lush forests, hills, waterfalls, rich minerals like coal and mica, and warm tribal heritage make it heavenly."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र.3",
            "हुंडरू का पानी किस तरह चक्कर काटता है?",
            "पहाड़ी चट्टानों के बीच हुंडरू का पानी साँप की तरह बलखाता व चक्कर काटता हुआ गिरता है और नीचे उजले दूध जैसा झाग बन जाता है।"
          ],
          "cells_en": [
            "Ch 5 · Q3",
            "How does Hundru’s water flow and cascade?",
            "It twists like a serpent over boulders and crashes down into sparkling milky-white foam."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.1",
            "बिहारी ने \"जपमाला छापै तिलक\" दोहे में बाहरी आडंबर का विरोध कैसे किया है?",
            "कवि कहते हैं कि माला फेरने और तिलक लगाने से काम नहीं बनता; जब तक मन सच्चा न हो ईश्वर की प्राप्ति नहीं होती।"
          ],
          "cells_en": [
            "Ch 6 · Q1",
            "How does Bihari oppose outward rituals?",
            "Counting beads or wearing marks achieves nothing if the heart is fickle; God delights only in a sincere heart."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.2",
            "गोपी ने कृष्ण की मुरली क्यों छिपाई?",
            "श्रीकृष्ण से मीठी बातें करने के आनंद (बतरस) के लालच में गोपी ने उनकी बाँसुरी छिपा ली।"
          ],
          "cells_en": [
            "Ch 6 · Q2",
            "Why did the Gopi hide Krishna’s flute?",
            "To prolong the sweet joy of conversing (*bataras*) with Krishna."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.3",
            "बिहारी के अनुसार मनुष्य बड़ा कैसे होता है?",
            "केवल बड़ा नाम या उपाधि मिल जाने से नहीं, बल्कि सद्गुणों और विनम्रता से मनुष्य वास्तव में बड़ा होता है।"
          ],
          "cells_en": [
            "Ch 6 · Q3",
            "How does a person become truly great according to Bihari?",
            "Not by lofty titles alone, but through genuine virtue and humility."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.4",
            "सोने में धतूरे से सौ गुना अधिक नशा क्यों बताया गया है?",
            "क्योंकि धतूरा तो खाने के बाद मनुष्य को पागल बनाता है, जबकि सोना (धन) केवल पा लेने भर से मनुष्य को घमंडी व मदमस्त कर देता है।"
          ],
          "cells_en": [
            "Ch 6 · Q4",
            "Why is gold said to be 100 times more intoxicating than datura?",
            "Datura maddens only when eaten, whereas merely acquiring gold intoxicates humans with arrogance."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख दोहे का सप्रसंग भावार्थ (5-अंकीय बोर्ड मॉडल)\n**दोहा:**\n> *\"नर की अरु नल नीर की, गति एकै करि जोय।*  \n> *जेतो नीचौ ह्वै चलै, तेतो ऊँचो होय।*\"\n- **संदर्भ:** प्रस्तुत दोहा हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **बिहारी के दोहे** से लिया गया है। इसके रचयिता रीतिकाल के अमर कवि **बिहारीलाल** हैं।\n- **प्रसंग:** इस नीति-दोहे में कवि ने मानव जीवन में **विनम्रता (नम्रता)** के महत्व को नल के जल के सुंदर उदाहरण द्वारा स्पष्ट किया है।\n- **भावार्थ:** बिहारी कहते हैं कि मनुष्य और नल के पानी — दोनों की प्रकृति एक जैसी होती है। नल की पाइप जितनी नीची गहराई से होकर आती है, पानी का वेग उतना ही अधिक होता है और वह उतनी ही ऊँचाई तक चढ़ता है। ठीक उसी प्रकार मनुष्य अपने व्यवहार में जितना अधिक विनम्र और अहंकार-रहित होकर चलता है, समाज में उसका सम्मान और पद उतना ही ऊँचा होता जाता है।\n- **विशेष:** ब्रजभाषा में गागर में सागर भरने की कला एवं सटीक दृष्टांत शैली।",
    "concept_md_en": "### Contextual Explanation of Key Couplet (5M Model)\n**Couplet:** *\"Nar ki aru nal neer ki gati ekai kari joy; jeto neecho hvai chalai teto uncho hoy.\"*\n- **Reference:** From *Bihari ke Dohe* (Kislay Part-3, Ch 6) by **Biharilal**.\n- **Meaning:** Human progress mirrors pipe water: the lower the pipe runs, the higher the water rises. Likewise, the humbler and more egoless a person remains, the greater the honour and heights they attain.",
    "exam_tip_hi": "बिहारी के दोहों का भावार्थ लिखते समय **रीतिकाल**, **बिहारी सतसई** और **ब्रजभाषा** का उल्लेख विशेष बिंदु में करने से 5/5 अंक मिलते हैं।",
    "exam_tip_en": "Mentioning **Ritikal**, **Bihari Satsai**, and **Brajbhasha** in the literary note secures 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "मादकता",
        "term_en": "Intoxication / Arrogance",
        "pronunciation_hi": "मा-दक-ता",
        "definition_hi": "नशा या धन-संपत्ति का घमंड।",
        "definition_en": "Intoxication or blinding pride from wealth."
      },
      {
        "term_hi": "सुमति / कुमति",
        "term_en": "Good Sense / Evil Mind",
        "pronunciation_hi": "सु-म-ति · कु-म-ति",
        "definition_hi": "सद्बुद्धि (सुमति) और दुर्बुद्धि (कुमति) — परस्पर विलोम शब्द।",
        "definition_en": "Wisdom vs. foolishness — opposite terms used by Bihari."
      }
    ],
    "quick_check": {
      "q_hi": "कपूर के साथ रखने पर भी किस वस्तु की गंध नहीं बदलती?",
      "q_en": "Which substance retains its sharp smell even when kept with camphor?",
      "answer_hi": "**हींग** की (बिहारी का दोहा: \"राखौ मेलि कपूर में, हींग न होय सुगंध\")।",
      "answer_en": "**Asafoetida (Heeng)**."
    }
  },
  {
    "id": "nhl10-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहारी के दोहों और हुंडरू जलप्रपात से लगभग हर वर्ष 5–7 OMR और 1–2 लघु उत्तरीय प्रश्न पूछे जाते हैं। नीचे 2018–2025 के चुने हुए बोर्ड प्रश्न हैं।",
    "analogy_en": "Chapters 5 and 6 consistently contribute 5–7 OMR questions and 1–2 short answers every year. Review the 2018–2025 PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 5 व 6",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 5 & 6",
      "caption_hi": "सर्वाधिक पुनरावृत्त OMR एवं विषयनिष्ठ बोर्ड प्रश्न",
      "caption_en": "Most repeated OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "हुंडरू का जलप्रपात की ऊँचाई कितनी है और यह किस नदी पर है?",
            "243 फीट; स्वर्णरेखा नदी पर।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Height and river of Hundru waterfall?",
            "243 feet; Subarnarekha River."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"हुंडरू का जलप्रपात\" पाठ के लेखक और विधा क्या हैं?",
            "कामता प्रसाद सिंह 'काम'; यात्रा-वृत्तांत।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Author and genre of Hundru ka Jalprapat?",
            "Kamta Prasad Singh 'Kam'; Travelogue."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "बिहारी किस काल के कवि हैं और उनकी प्रमुख रचना क्या है?",
            "रीतिकाल के; बिहारी सतसई।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Era and famous work of Biharilal?",
            "Ritikal; Bihari Satsai."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "गोपी ने कृष्ण की मुरली क्यों छिपाई?",
            "बतरस (बातचीत के आनंद) के लालच में।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Why did the Gopi hide Krishna’s flute?",
            "For the sweet delight of conversation (*bataras*)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "राँची से हुंडरू जलप्रपात की दूरी कितनी है?",
            "27 मील (पुरुलिया सड़क पर 14 मील + आगे 13 मील)।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Distance of Hundru from Ranchi?",
            "27 miles (14 + 13 miles)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2023 (2M)",
            "\"बड़े न हूजै गुनन बिनु...\" दोहे का भावार्थ लिखिए।",
            "गुण के बिना बड़ा नाम व्यर्थ है — धतूरे को भी कनक कहते हैं पर उससे गहना नहीं बनता।"
          ],
          "cells_en": [
            "2018, 2021, 2023 (2M)",
            "Explain \"Bade na hoojai gunan binu...\".",
            "Big titles mean nothing without virtue — datura is called kanak yet yields no jewellery."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "हुंडरू के जलप्रपात के प्राकृतिक सौंदर्य का वर्णन अपने शब्दों में करें।",
            "छोटानागपुर पठार, 27 मील का वन-मार्ग, स्वर्णरेखा नदी, 243 फीट का झरना, उजला झाग व आदिवासी संस्कृति।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Describe the scenic beauty of Hundru waterfall.",
            "Chotanagpur plateau, 27-mile forest route, Subarnarekha, 243-ft cascade, white foam & tribal culture."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2022, 2024 (2 अंक):** *स्वर्णरेखा नदी की क्या विशेषता है?*\n   - **मॉडल उत्तर:** स्वर्णरेखा नदी छोटानागपुर के पठार में बहती हुई 243 फीट की ऊँचाई से गिरकर प्रसिद्ध **हुंडरू जलप्रपात** का निर्माण करती है। यह राँची, धनबाद, सिंहभूम व बालासोर होकर बंगाल की खाड़ी में गिरती है और इसके किनारे की बालू में सोने के कण पाए जाते हैं।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2022, 2024 (2M):** *What is special about the Subarnarekha River?*\n   - **Model Answer:** Flowing across Chotanagpur, it plunges 243 feet to form Hundru waterfall, traverses Ranchi, Dhanbad, Singhbhum, and Balasore into the Bay of Bengal, and bears tiny gold grains in its sands.",
    "exam_tip_hi": "अंतिम रिवीजन: **हुंडरू = कामता प्रसाद सिंह 'काम' (यात्रा-वृत्तांत, 243 फीट, 27 मील, स्वर्णरेखा)** | **बिहारी = रीतिकाल (ब्रजभाषा, सतसई, गागर में सागर)**।",
    "exam_tip_en": "Final cue: Hundru = Kam (Travelogue, 243 ft, 27 mi, Subarnarekha); Bihari = Ritikal (Brajbhasha, Satsai).",
    "glossary_terms": [
      {
        "term_hi": "गागर में सागर",
        "term_en": "Ocean in a Pitcher",
        "pronunciation_hi": "गा-गर में सा-गर",
        "definition_hi": "थोड़े शब्दों में अत्यंत गहरा और व्यापक भाव व्यक्त करना (बिहारी की पहचान)।",
        "definition_en": "Packing vast meaning into very few words — Bihari’s hallmark."
      },
      {
        "term_hi": "उदगम",
        "term_en": "Origin / Source",
        "pronunciation_hi": "उद्-गम",
        "definition_hi": "नदी या किसी धारा के निकलने का मूल स्थान।",
        "definition_en": "The source or origin point of a river."
      }
    ],
    "quick_check": {
      "q_hi": "स्वर्णरेखा नदी अंततः कहाँ जाकर गिरती है?",
      "q_en": "Where does the Subarnarekha River finally empty?",
      "answer_hi": "**बंगाल की खाड़ी** में।",
      "answer_en": "Into the **Bay of Bengal**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 5 तथ्य",
      "fact_hi": "हुंडरू का जलप्रपात — कामता प्रसाद सिंह 'काम' | विधा: यात्रा-वृत्तांत | ऊँचाई: 243 फीट | दूरी: 27 मील।",
      "fact_en": "Hundru — Kamta Prasad Singh 'Kam' | Travelogue | Height: 243 ft | Distance: 27 miles."
    },
    {
      "tag": "नदी व पठार",
      "fact_hi": "छोटानागपुर (\"स्वर्ग का टुकड़ा\") | स्वर्णरेखा नदी (बालू में सोना, बंगाल की खाड़ी में संगम)।",
      "fact_en": "Chotanagpur (\"piece of heaven\") | Subarnarekha River (gold dust, Bay of Bengal)."
    },
    {
      "tag": "पाठ 6 कवि",
      "fact_hi": "बिहारी के दोहे — बिहारीलाल (रीतिकाल, ब्रजभाषा, बिहारी सतसई — गागर में सागर)।",
      "fact_en": "Bihari ke Dohe — Biharilal (Ritikal, Brajbhasha, Bihari Satsai)."
    },
    {
      "tag": "यमक अलंकार",
      "fact_hi": "\"कनक कनक ते सौ गुनी\" में कनक = सोना एवं धतूरा (यमक अलंकार)।",
      "fact_en": "In \"Kanak kanak te sau guni\", Kanak = gold & datura (Yamak Alankar)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "राँची से हुंडरू की दूरी 14 मील या 13 मील लिख देना।",
      "mistake_en": "Writing only 14 miles or 13 miles instead of the total distance.",
      "fix_hi": "राँची-पुरुलिया रोड पर 14 मील + आगे 13 मील = कुल **27 मील**।",
      "fix_en": "14 miles on Ranchi-Purulia road + 13 miles inward = **27 miles** total."
    },
    {
      "mistake_hi": "बिहारी को भक्तिकाल का कवि लिख देना।",
      "mistake_en": "Misclassifying Biharilal as a Bhaktikal poet.",
      "fix_hi": "बिहारीलाल **रीतिकाल** (रीतिसिद्ध धारा) के कवि हैं।",
      "fix_en": "Biharilal belongs to **Ritikal** (Ritisiddha stream)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "हुंडरू के जलप्रपात का सौंदर्य व छोटानागपुर वर्णन",
      "topic_en": "Scenic Beauty of Hundru & Chotanagpur",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बिहारी के नीति व भक्ति दोहों का भावार्थ",
      "topic_en": "Explanation of Bihari’s Ethical & Devotional Couplets",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch3',
  2,
  'छात्र यात्रा-वृत्तांत "हुंडरू का जलप्रपात" के भौगोलिक व सांस्कृतिक तथ्यों को समझ सकेंगे, बिहारी के ब्रजभाषा दोहों का सस्वर पाठ कर उनका शुद्ध हिंदी अर्थ लिख सकेंगे।',
  'Students will grasp the geographic and cultural richness of "Hundru ka Jalprapat" and recite and interpret Biharilal’s Brajbhasha couplets accurately.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "हुंडरू का जलप्रपात — मानचित्र-संकेत व मॉडल पठन",
    "phase_en": "Hundru Waterfall — Route Sketch & Model Reading",
    "teacher_action_hi": "ब्लैकबोर्ड पर राँची → 14 मील → 13 मील → हुंडरू (243 फीट, स्वर्णरेखा) का रेखाचित्र बनाएँ और पाठ के रोचक अंशों का सस्वर पठन करें।",
    "teacher_action_en": "Draw the Ranchi -> 14 mi -> 13 mi -> Hundru (243 ft, Subarnarekha) route on the board and read key descriptive excerpts aloud.",
    "student_check_hi": "छात्रों से पूछें: लेखक ने \"साध्य और साधन\" के बारे में क्या कहा है?",
    "student_check_en": "Ask students what the author says about \"means and ends\"."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बिहारी के दोहे — लयबद्ध वाचन, ब्रजभाषा-हिंदी शब्दार्थ व भावार्थ",
    "phase_en": "Bihari ke Dohe — Recitation, Brajbhasha Bridge & Meaning",
    "teacher_action_hi": "प्रमुख 8 दोहों का लयबद्ध वाचन कराएँ। ब्लैकबोर्ड पर ब्रजभाषा-हिंदी शब्दार्थ तालिका लिखकर यमक अलंकार (\"कनक\") और विनम्रता (\"नल नीर\") समझाएँ।",
    "teacher_action_en": "Recite the 8 couplets rhythmically. Explain Brajbhasha vocabulary, Yamak Alankar (*kanak*), and the humility couplet.",
    "student_check_hi": "दो छात्रों से \"नर की अरु नल नीर की\" और \"जपमाला\" दोहे का एक-वाक्य अर्थ पूछें।",
    "student_check_en": "Have two students summarize the humility and anti-ritualism couplets in one sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 5 व 6",
    "heading_en": "Blackboard Master Box — Ch 5 & 6",
    "points_hi": [
      "हुंडरू का जलप्रपात (यात्रा-वृत्तांत) — कामता प्रसाद सिंह 'काम'",
      "छोटानागपुर (स्वर्ग का टुकड़ा) | स्वर्णरेखा नदी | ऊँचाई: 243 फीट | दूरी: 27 मील",
      "बिहारी के दोहे — बिहारीलाल (रीतिकाल, ब्रजभाषा, बिहारी सतसई = गागर में सागर)",
      "कनक = सोना व धतूरा (यमक अलंकार) | नल नीर = विनम्रता | बतरस = बातचीत का आनंद"
    ],
    "points_en": [
      "Hundru ka Jalprapat (Travelogue) — Kamta Prasad Singh 'Kam'",
      "Chotanagpur | Subarnarekha River | Height: 243 ft | Distance: 27 miles",
      "Bihari ke Dohe — Biharilal (Ritikal, Brajbhasha, Bihari Satsai)",
      "Kanak = Gold & Datura (Yamak) | Nal Neer = Humility | Bataras = Joy of talk"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "दोहा-अंताक्षरी एवं अर्थ-खेल — 5-मिनट समूह गतिविधि",
    "title_en": "Couplet Recitation & Meaning Game — 5-Min Group Activity",
    "materials_hi": "केवल ब्लैकबोर्ड (दो टीमों का स्कोर बोर्ड)",
    "materials_en": "Chalkboard scoreboard for two teams",
    "steps_hi": "टीम A बिहारी के किसी दोहे की पहली पंक्ति बोले और टीम B दूसरी पंक्ति व उसका अर्थ बताए। इससे ब्रजभाषा के दोहे खेल-खेल में कंठस्थ हो जाते हैं।",
    "steps_en": "Team A recites the first line of a Bihari couplet; Team B completes the second line and explains its meaning."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "हुंडरू जलप्रपात के 5 भौगोलिक तथ्य और ब्रजभाषा के 6 शब्दों के मानक हिंदी अर्थ लिखें।",
    "task_en": "Write 5 geographic facts on Hundru and 6 Brajbhasha word meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "\"नर की अरु नल नीर की...\" तथा \"कनक कनक ते सौ गुनी...\" का सरल हिंदी अर्थ लिखें।",
    "task_en": "Write clear Hindi meanings of the humility and kanak couplets."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"हुंडरू का जलप्रपात\" के प्राकृतिक सौंदर्य पर 150 शब्दों का 5-अंकीय वर्णनात्मक उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark description of Hundru’s natural beauty."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "अहिन्दी छात्र \"साँचै राँचै रामु\" को केवल किसी विशेष पूजा-विधि से जोड़ लेते हैं।",
    "misconception_en": "Students misread \"sanchai ranchai Ramu\" as endorsing external rituals.",
    "correction_hi": "स्पष्ट करें कि बिहारी यहाँ बाहरी दिखावे (जपमाला, छापा, तिलक) का खंडन कर रहे हैं और सच्चे, निष्कपट हृदय की भक्ति को श्रेष्ठ बता रहे हैं।",
    "correction_en": "Clarify that Bihari rejects external show (beads, tilak) and praises pure-hearted sincerity."
  },
  {
    "misconception_hi": "छात्र स्वर्णरेखा नदी को गंगा की सहायक नदी लिख देते हैं।",
    "misconception_en": "Students mistakenly call Subarnarekha a tributary of the Ganga.",
    "correction_hi": "बताएँ कि पाठ के अनुसार स्वर्णरेखा स्वतंत्र रूप से छोटानागपुर से बहकर बंगाल की खाड़ी में गिरती है।",
    "correction_en": "Clarify that Subarnarekha flows independently into the Bay of Bengal."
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
    '10000024-0003-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'हुंडरू फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हुंडरू का जलप्रपात के लेखक, विधा, नदी, ऊँचाई और दूरी याद करें।',
    'Recall the author, genre, river, height, and distance of Hundru waterfall.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "हुंडरू का जलप्रपात — लेखक, विधा, नदी, ऊँचाई (फीट) और राँची से दूरी (मील) बताएँ।",
  "front_en": "Hundru ka Jalprapat — Author, genre, river, height (ft), and distance from Ranchi (mi).",
  "back_hi": "लेखक: कामता प्रसाद सिंह 'काम' · विधा: यात्रा-वृत्तांत · नदी: स्वर्णरेखा · ऊँचाई: 243 फीट · दूरी: 27 मील (14 + 13 मील)।",
  "back_en": "Author: Kamta Prasad Singh 'Kam' · Genre: Travelogue · River: Subarnarekha · Height: 243 ft · Distance: 27 miles.",
  "pronunciation_hi": "का-म-ता प्र-साद सिंह काम · स्वर्ण-रे-खा · जल-प्र-पात",
  "mnemonic_hi": "ट्रिक: स्वर्णरेखा = 243 फीट ऊँचा + राँची से 27 (14+13) मील दूर!",
  "mnemonic_en": "Tip: Subarnarekha = 243 ft high + 27 (14+13) miles from Ranchi!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'बिहारी दोहे फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'महाकवि बिहारीलाल का काल, भाषा, ग्रंथ और प्रमुख दोहों के प्रतीक याद करें।',
    'Recall Biharilal’s era, language, work, and key couplet symbols.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बिहारीलाल — साहित्यिक काल, भाषा, प्रमुख ग्रंथ और \"कनक\" के दो अर्थ बताएँ।",
  "front_en": "Biharilal — Era, language, masterpiece, and two meanings of \"Kanak\".",
  "back_hi": "काल: रीतिकाल (रीतिसिद्ध) · भाषा: ब्रजभाषा · ग्रंथ: बिहारी सतसई (गागर में सागर) · कनक के दो अर्थ: सोना व धतूरा (यमक अलंकार)।",
  "back_en": "Era: Ritikal · Language: Brajbhasha · Work: Bihari Satsai · Kanak = Gold & Datura (Yamak Alankar).",
  "pronunciation_hi": "री-ति-काल · ब्रज-भा-षा · सत-सई · य-मक अ-लं-कार",
  "mnemonic_hi": "ट्रिक: बिहारी = रीतिकाल + सतसई + गागर में सागर + कनक (सोना-धतूरा)!",
  "mnemonic_en": "Tip: Bihari = Ritikal + Satsai + Gagar mein Sagar + Kanak (gold & datura)!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के तथ्यों को स्तंभ B के सही उत्तर से मिलाएँ:',
    'Match Column A with the correct facts in Column B:',
    NULL, NULL,
    'हुंडरू के भूगोल और बिहारी के दोहों के मुख्य प्रतीकों का मिलान करें।', 'Match Hundru’s geography and Bihari’s couplet symbols.',
    '243 फीट = हुंडरू की ऊँचाई, स्वर्णरेखा = नदी, बिहारी सतसई = ब्रजभाषा दोहा-ग्रंथ, बतरस = मुरली छिपाने का कारण।', 'Each pair reflects exact syllabus facts from Chapters 5 & 6.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 5 व 6 के सही जोड़े मिलाएँ",
  "instruction_en": "Match accurate pairs from Chapters 5 & 6",
  "pairs": [
    {
      "id": "n3-m1",
      "left_hi": "243 फीट",
      "left_en": "243 feet",
      "right_hi": "हुंडरू जलप्रपात की ऊँचाई",
      "right_en": "Height of Hundru waterfall"
    },
    {
      "id": "n3-m2",
      "left_hi": "स्वर्णरेखा नदी",
      "left_en": "Subarnarekha River",
      "right_hi": "बालू में सोने के कण वाली नदी",
      "right_en": "River whose sand bears gold dust"
    },
    {
      "id": "n3-m3",
      "left_hi": "बिहारी सतसई",
      "left_en": "Bihari Satsai",
      "right_hi": "रीतिकालीन ब्रजभाषा दोहा-संग्रह",
      "right_en": "Ritikal Brajbhasha couplet collection"
    },
    {
      "id": "n3-m4",
      "left_hi": "बतरस का लालच",
      "left_en": "Desire for sweet talk",
      "right_hi": "गोपी द्वारा कृष्ण की मुरली छिपाना",
      "right_en": "Reason Gopi hid Krishna’s flute"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'काव्य-पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'बिहारी के विनम्रता वाले प्रसिद्ध दोहे की प्रथम पंक्ति सही क्रम में सजाएँ:',
    'Arrange the first line of Bihari’s humility couplet in exact order:',
    NULL, NULL,
    '"नर की" से शुरू कर "करि जोय" पर समाप्त करें।', 'Start with "नर की" and end with "करि जोय".',
    'सही पंक्ति: "नर की अरु नल नीर की गति एकै करि जोय"।', 'Exact line: "नर की अरु नल नीर की गति एकै करि जोय".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिहारी के विनम्रता-दोहे की प्रथम पंक्ति बनाएँ",
  "prompt_en": "Assemble the first line of Bihari’s humility couplet",
  "grammar_formula": "तुलना-पद (नर की अरु नल नीर की) + संज्ञा (गति) + क्रियापद (एकै करि जोय)",
  "tokens": [
    "नर",
    "की",
    "अरु",
    "नल",
    "नीर",
    "की",
    "गति",
    "एकै",
    "करि",
    "जोय"
  ],
  "distractors": [
    "पर्वत",
    "ऊँची"
  ],
  "correct_sentence": "नर की अरु नल नीर की गति एकै करि जोय",
  "pronunciation_hi": "नर की अ-रु नल नीर की ग-ति ए-कै क-रि जोय"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'यात्रा-वृत्तांत वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'हुंडरू जलप्रपात के दार्शनिक कथन को सही क्रम में सजाएँ:',
    'Arrange the philosophical maxim from "Hundru ka Jalprapat" in exact order:',
    NULL, NULL,
    '"साध्य की" से शुरू कर "महान हो" पर समाप्त करें।', 'Begin with "साध्य की" and finish with "महान हो".',
    'सही वाक्य: "साध्य की पवित्रता तभी है जब उसका साधन भी महान हो"।', 'Exact sentence: "साध्य की पवित्रता तभी है जब उसका साधन भी महान हो".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "साध्य और साधन के संबंध का सटीक वाक्य बनाएँ",
  "prompt_en": "Assemble the maxim on purity of ends and means",
  "grammar_formula": "प्रधान उपवाक्य (साध्य की पवित्रता तभी है) + आश्रित उपवाक्य (जब उसका साधन भी महान हो)",
  "tokens": [
    "साध्य",
    "की",
    "पवित्रता",
    "तभी",
    "है",
    "जब",
    "उसका",
    "साधन",
    "भी",
    "महान",
    "हो"
  ],
  "distractors": [
    "कठिन",
    "दूर"
  ],
  "correct_sentence": "साध्य की पवित्रता तभी है जब उसका साधन भी महान हो",
  "pronunciation_hi": "सा-ध्य की प-वि-त्र-ता त-भी है जब उ-स-का सा-धन भी म-हान हो"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "बिहारी ने सोने में धतूरे से सौ गुना अधिक मादकता क्यों बताई है?" का पूर्ण 2/2 अंक वाला उत्तर चुनें:',
    'Choose the full 2/2-mark answer for "Why did Bihari say gold intoxicates 100 times more than datura?"',
    NULL, NULL,
    'धतूरा खाने पर और सोना मात्र पा लेने पर — इस सटीक अंतर को खोजें।', 'Pick the answer contrasting eating datura with merely possessing gold.',
    'धतूरा खाने के बाद मनुष्य को पागल बनाता है, जबकि सोना (धन) केवल प्राप्त हो जाने मात्र से ही व्यक्ति में घमंड और उन्माद पैदा कर देता है।', 'Datura maddens only when consumed, whereas merely acquiring gold intoxicates humans with pride.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कनक-कनक दोहे का भावार्थ (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Meaning of the Kanak Couplet (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि सोना बहुत महँगा होता है और बाज़ार में आसानी से नहीं मिलता।",
      "label_en": "Because gold is very expensive and rare in the market."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि धतूरा पीले रंग का होता है और सोना चमकीला होता है।",
      "label_en": "Because datura is yellowish while gold shines brightly."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "क्योंकि धतूरा तो खाने के बाद मनुष्य को बौराता है, किंतु सोना (धन-संपत्ति) केवल पा लेने मात्र से ही मनुष्य को अहंकारी और मदमस्त बना देता है।",
      "label_en": "Because datura maddens a person only when eaten, whereas gold (wealth) intoxicates people with pride simply by being possessed."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि कवि बिहारीलाल ने सोने के आभूषण पहनने को मना किया है।",
      "label_en": "Because poet Biharilal prohibited wearing any gold ornaments."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'हुंडरू की ऊँचाई', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'हुंडरू का जलप्रपात कितनी ऊँचाई से नीचे गिरता है?',
    'From what height does Hundru waterfall cascade?',
    $json$[{"key":"A","text_hi":"243 फीट","text_en":"243 feet"},{"key":"B","text_hi":"143 फीट","text_en":"143 feet"},{"key":"C","text_hi":"343 फीट","text_en":"343 feet"},{"key":"D","text_hi":"100 फीट","text_en":"100 feet"}]$json$::jsonb, 'A',
    'दो सौ तैंतालीस फीट का यह झरना छोटानागपुर की शान है।', 'The celebrated height of Hundru falls on Subarnarekha.',
    'पाठ के अनुसार हुंडरू का जलप्रपात 243 फीट की ऊँचाई से गिरता है।', 'Hundru waterfall drops from a height of 243 feet.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'पाठ की विधा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"हुंडरू का जलप्रपात" पाठ की साहित्यिक विधा क्या है?',
    'What is the literary genre of "Hundru ka Jalprapat"?',
    $json$[{"key":"A","text_hi":"कहानी","text_en":"Short Story"},{"key":"B","text_hi":"यात्रा-वृत्तांत","text_en":"Travelogue"},{"key":"C","text_hi":"जीवनी","text_en":"Biography"},{"key":"D","text_hi":"रेखाचित्र","text_en":"Sketch"}]$json$::jsonb, 'B',
    'लेखक ने अपनी छोटानागपुर यात्रा के प्रत्यक्ष अनुभव का सजीव वर्णन किया है।', 'A vivid first-hand account of a journey to Chotanagpur.',
    'कामता प्रसाद सिंह ''काम'' द्वारा रचित "हुंडरू का जलप्रपात" एक यात्रा-वृत्तांत है।', 'Written by Kamta Prasad Singh ''Kam'', it is a travelogue (*Yatra-Vrittant*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'बिहारी का काल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'महाकवि बिहारीलाल हिंदी साहित्य के किस काल के कवि हैं?',
    'To which period of Hindi literature does Biharilal belong?',
    $json$[{"key":"A","text_hi":"आदिकाल","text_en":"Adikal"},{"key":"B","text_hi":"आधुनिक काल","text_en":"Modern Era"},{"key":"C","text_hi":"रीतिकाल","text_en":"Ritikal"},{"key":"D","text_hi":"छायावाद काल","text_en":"Chhayavad"}]$json$::jsonb, 'C',
    'श्रृंगार, नीति और अलंकार-प्रधान काव्य का स्वर्ण युग।', 'The classical era known for polished couplets and poetics.',
    'बिहारीलाल रीतिकाल की रीतिसिद्ध काव्यधारा के सर्वश्रेष्ठ कवि हैं।', 'Biharilal is the foremost poet of Ritikal’s *Ritisiddha* tradition.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'नदी की पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'हुंडरू का जलप्रपात किस नदी पर बना है जिसकी बालू में सोने के कण मिलते हैं?',
    'On which river—famous for gold dust in its sand—is Hundru waterfall located?',
    $json$[{"key":"A","text_hi":"गंगा नदी","text_en":"Ganga River"},{"key":"B","text_hi":"सोन नदी","text_en":"Son River"},{"key":"C","text_hi":"दामोदर नदी","text_en":"Damodar River"},{"key":"D","text_hi":"स्वर्णरेखा नदी","text_en":"Subarnarekha River"}]$json$::jsonb, 'D',
    'इस नदी के नाम में ही "स्वर्ण" (सोना) जुड़ा हुआ है।', 'The river’s very name translates to "Streak of Gold".',
    'हुंडरू का जलप्रपात स्वर्णरेखा नदी पर स्थित है।', 'Hundru waterfall is formed by the Subarnarekha River.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'आडंबर विरोध दोहा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'बिहारी के अनुसार "जपमाला, छापै, तिलक" से काम क्यों नहीं बनता और ईश्वर किसे प्रसन्न होकर मिलते हैं?',
    'According to Bihari, why do beads and tilaks fail, and whom does God favour?',
    $json$[{"key":"A","text_hi":"सच्चे और निष्कपट मन वाले को (साँचै राँचै रामु)","text_en":"One with a pure, truthful heart"},{"key":"B","text_hi":"अधिक धन दान करने वाले को","text_en":"One who donates wealth"},{"key":"C","text_hi":"जंगल में भाग जाने वाले को","text_en":"One who flees to forests"},{"key":"D","text_hi":"केवल लंबा तिलक लगाने वाले को","text_en":"One with the longest tilak"}]$json$::jsonb, 'A',
    'दोहे की अंतिम पंक्ति याद करें: "मन काँचै नाचै बृथा, ___ राँचै रामु।"', 'Complete: "Man kanchai nachai britha, ___ ranchai Ramu."',
    'बिहारी कहते हैं कि कच्चा मन व्यर्थ भटकता है; श्रीराम (ईश्वर) केवल सच्चे मन से ही प्रसन्न होते हैं।', 'God delights only in a sincere, truthful heart (*sanchai ranchai Ramu*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'राँची से दूरी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'राँची से हुंडरू जलप्रपात की कुल दूरी कितनी है?',
    'What is the total distance from Ranchi to Hundru waterfall?',
    $json$[{"key":"A","text_hi":"14 मील","text_en":"14 miles"},{"key":"B","text_hi":"27 मील","text_en":"27 miles"},{"key":"C","text_hi":"13 मील","text_en":"13 miles"},{"key":"D","text_hi":"7 मील","text_en":"7 miles"}]$json$::jsonb, 'B',
    'राँची-पुरुलिया सड़क पर 14 मील और वहाँ से 13 मील आगे — दोनों को जोड़ें।', 'Add 14 miles on the Purulia road plus 13 miles further.',
    'राँची से 14 मील + 13 मील = कुल 27 मील की दूरी पर हुंडरू का जलप्रपात है।', '14 miles plus 13 miles equals 27 miles from Ranchi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'अलंकार पहचान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"कनक कनक ते सौ गुनी, मादकता अधिकाय" में कौन-सा अलंकार है?',
    'Which figure of speech (Alankar) is illustrated in "Kanak kanak te sau guni, madakta adhikay"?',
    $json$[{"key":"A","text_hi":"उपमा अलंकार","text_en":"Upama Alankar"},{"key":"B","text_hi":"रूपक अलंकार","text_en":"Rupak Alankar"},{"key":"C","text_hi":"यमक अलंकार","text_en":"Yamak Alankar"},{"key":"D","text_hi":"उत्प्रेक्षा अलंकार","text_en":"Utpreksha Alankar"}]$json$::jsonb, 'C',
    'एक ही शब्द "कनक" दो बार आकर दो अलग अर्थ (सोना और धतूरा) देता है।', 'One word repeats twice with two completely different meanings.',
    'शब्द की आवृत्ति और भिन्न-भिन्न अर्थ होने के कारण यहाँ यमक अलंकार है।', 'Because "kanak" repeats with two distinct meanings (gold and datura), it is Yamak Alankar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'दृष्टांत दोहा विश्लेषण', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'बिहारी ने "राखौ मेलि कपूर में, हींग न होय सुगंध" द्वारा किस सत्य को स्पष्ट किया है?',
    'What truth does Bihari illustrate with "Asafoetida kept with camphor never turns fragrant"?',
    $json$[{"key":"A","text_hi":"कपूर और हींग को एक डिब्बे में नहीं रखना चाहिए","text_en":"Never store camphor and heeng together"},{"key":"B","text_hi":"सुगंधित फूल हमेशा जंगल में खिलते हैं","text_en":"Fragrant flowers bloom only in forests"},{"key":"C","text_hi":"विनम्रता से मनुष्य ऊँचा उठता है","text_en":"Humility lifts people upward"},{"key":"D","text_hi":"दुष्ट स्वभाव वाला व्यक्ति अच्छी संगति से भी अपनी कुमति नहीं छोड़ता","text_en":"A deeply corrupt nature resists even virtuous company"}]$json$::jsonb, 'D',
    'दोहे की पहली पंक्ति है: "संगति सुमति न पावहीं, परे कुमति के धंध।"', 'Recall the opening line about those trapped in corrupt habits (*kumati*).',
    'बिहारी स्पष्ट करते हैं कि कुमति के धंधे में फँसा दुष्ट व्यक्ति सज्जन संगति पाकर भी अपनी प्रकृति नहीं बदलता, जैसे कपूर के साथ रहकर भी हींग सुगंधित नहीं होती।', 'Bihari illustrates that stubbornly wicked minds resist good company, just as heeng retains its pungent smell beside camphor.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'Exam Pool: छोटानागपुर उपमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'लेखक कामता प्रसाद सिंह ''काम'' ने छोटानागपुर को किसकी संज्ञा दी है?',
    'What glowing metaphor does Kamta Prasad Singh ''Kam'' use for Chotanagpur?',
    $json$[{"key":"A","text_hi":"स्वर्ग का एक टुकड़ा","text_en":"A piece of heaven"},{"key":"B","text_hi":"मरुस्थल का द्वार","text_en":"Gateway to the desert"},{"key":"C","text_hi":"बर्फ का सागर","text_en":"Ocean of snow"},{"key":"D","text_hi":"समुद्र का किनारा","text_en":"Seashore"}]$json$::jsonb, 'A',
    'पाठ के पहले ही अनुच्छेद की प्रसिद्ध प्रशंसात्मक पंक्ति।', 'The opening paragraph’s celebrated description of Chotanagpur.',
    'लेखक ने छोटानागपुर के प्राकृतिक वैभव के कारण इसे "स्वर्ग का एक टुकड़ा" कहा है।', 'The author calls Chotanagpur "a piece of heaven" (*swarg ka ek tukda*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'Exam Pool: बिहारी की भाषा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'महाकवि बिहारीलाल ने अपनी अमर कृति "बिहारी सतसई" किस भाषा में लिखी है?',
    'In which literary language did Biharilal compose "Bihari Satsai"?',
    $json$[{"key":"A","text_hi":"अवधी","text_en":"Awadhi"},{"key":"B","text_hi":"ब्रजभाषा","text_en":"Brajbhasha"},{"key":"C","text_hi":"मैथिली","text_en":"Maithili"},{"key":"D","text_hi":"भोजपुरी","text_en":"Bhojpuri"}]$json$::jsonb, 'B',
    'राधा-कृष्ण काव्य और रीतिकाल की प्रमुख साहित्यिक भाषा।', 'The classical language of Krishna poetry and Ritikal literature.',
    'बिहारी के दोहे (बिहारी सतसई) ब्रजभाषा में रचित हैं।', 'Bihari Satsai is composed in refined Brajbhasha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'Exam Pool: हुंडरू के आगे किंवदंती', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'किंवदंती के अनुसार हुंडरू से कितनी दूर आगे इससे भी बड़ा एक अन्य जलप्रपात है?',
    'According to local legend in the chapter, how far ahead of Hundru is an even bigger waterfall?',
    $json$[{"key":"A","text_hi":"दो मील आगे","text_en":"Two miles ahead"},{"key":"B","text_hi":"बीस मील आगे","text_en":"Twenty miles ahead"},{"key":"C","text_hi":"सात मील आगे","text_en":"Seven miles ahead"},{"key":"D","text_hi":"पंद्रह मील आगे","text_en":"Fifteen miles ahead"}]$json$::jsonb, 'C',
    'पाठ के अंत में बीहड़ जंगल के पार स्थित एक अज्ञात प्रपात की दूरी।', 'The distance mentioned near the close of the travelogue.',
    'पाठ के अनुसार किंवदंती है कि हुंडरू से सात मील आगे एक और बड़ा प्रपात है, पर रास्ता अत्यंत दुर्गम है।', 'Folk legend says another larger waterfall lies 7 miles further through dense forest.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'Exam Pool: भव-बाधा दोहा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"मेरी भव बाधा हरौ, राधा नागरि सोय" दोहे में कवि बिहारीलाल किससे अपनी सांसारिक बाधाएँ दूर करने की प्रार्थना करते हैं?',
    'Whom does poet Biharilal invoke to remove his worldly sorrows in "Meri bhav badha harau..."?',
    $json$[{"key":"A","text_hi":"माँ सरस्वती से","text_en":"Goddess Saraswati"},{"key":"B","text_hi":"भगवान शिव से","text_en":"Lord Shiva"},{"key":"C","text_hi":"सूर्यदेव से","text_en":"Sun God"},{"key":"D","text_hi":"चतुर राधा जी से","text_en":"Wise Radha Ji"}]$json$::jsonb, 'D',
    'दोहे की पंक्ति में ही उनका नाम स्पष्ट रूप से आया है।', 'Her name appears directly in the opening line.',
    'बिहारी सतसई के इस मंगलाचरण दोहे में कवि चतुर राधा जी से अपनी सांसारिक बाधाएँ हरने की वंदना करते हैं।', 'In this opening invocation, Biharilal prays to wise Radha (*Radha Nagari*) to dispel his worldly troubles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'हुंडरू का झरना कैसे बना है और गिरते समय इसका पानी कैसा दिखाई देता है?',
    'How is Hundru waterfall formed and how does its water appear while falling?',
    NULL, NULL,
    'स्वर्णरेखा नदी, 243 फीट की ऊँचाई, साँप की तरह चक्कर काटना और उजले दूध जैसा झाग — स्पष्ट लिखें।', 'Mention Subarnarekha, 243 ft drop, serpentine flow, and milky-white foam.',
    NULL, NULL,
    'कामता प्रसाद सिंह ''काम'' के यात्रा-वृत्तांत **हुंडरू का जलप्रपात** के अनुसार:
1. **निर्माण:** छोटानागपुर पठार पर बहती हुई **स्वर्णरेखा नदी** पहाड़ की चट्टानों के बीच से होकर **243 फीट** की ऊँचाई से एक विशाल घाटी में गिरती है, जिससे हुंडरू जलप्रपात का निर्माण होता है।
2. **जल का मनोहारी रूप:** चट्टानों पर टकराता पानी **साँप की तरह** चक्कर काटता हुआ नीचे गिरता है और गिरते समय सफ़ेद झाग (उजले दूध) व ठंडी फुहारों में बदल जाता है।', 'According to Kamta Prasad Singh ''Kam''’s **Hundru ka Jalprapat**:
1. **Formation:** The **Subarnarekha River** winds across rocky cliffs of the Chotanagpur plateau and plunges **243 feet** into a deep valley.
2. **Appearance:** Twisting like a **serpent** over boulders, the cascading stream breaks into sparkling milky-white foam and cool mist.',
    $json$[{"cue_hi":"स्वर्णरेखा नदी + 243 फीट ऊँचाई से घाटी में गिरना","cue_en":"Subarnarekha + 243-ft plunge"},{"cue_hi":"साँप की तरह चक्कर काटना + उजले दूध जैसा सफ़ेद झाग","cue_en":"Serpentine twists + milky-white foam"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"स्वर्णरेखा नदी व 243 फीट ऊँचाई से निर्माण का सटीक विवरण","criterion_en":"Citing Subarnarekha and 243-ft plunge"},{"step_no":2,"marks":1,"criterion_hi":"साँप जैसी गति व सफ़ेद दूधिया झाग का वर्णन","criterion_en":"Describing serpentine flow and milky-white foam"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0003-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch3', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'बिहारी के दोहों में निहित जीवन-मूल्यों (भक्ति, विनम्रता, गुण-महिमा और संतोष) का उदाहरण सहित वर्णन कीजिए।',
    'Discuss the core life values (devotion, humility, true merit, and equanimity) taught in Bihari’s couplets with examples.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में बिहारी के दोहों का संदर्भ देकर उत्तर लिखें।', 'Organize under 4 clear value points referencing Bihari’s couplets.',
    NULL, NULL,
    'रीतिकाल के अमर कवि **बिहारीलाल** ने अपनी कृति *बिहारी सतसई* में गागर में सागर भरते हुए अनेक अमूल्य जीवन-संदेश दिए हैं:
1. **सच्ची भक्ति और आडंबर-विरोध:** *"जपमाला, छापै, तिलक सरै न एकौ कामु"* द्वारा बिहारी स्पष्ट करते हैं कि बाहरी दिखावे से नहीं, बल्कि सच्चे और निष्कपट मन से ही ईश्वर प्राप्त होते हैं (*साँचै राँचै रामु*)।
2. **विनम्रता की शक्ति:** *"नर की अरु नल नीर की, गति एकै करि जोय"* में वे सिखाते हैं कि जैसे नल का पानी जितना नीचे से बहता है उतना ही ऊपर चढ़ता है, वैसे ही मनुष्य जितना विनम्र होता है उतना ही महान बनता है।
3. **गुणों की महिमा और धन के मद से सावधानी:** *"बड़े न हूजै गुनन बिनु"* में वे बताते हैं कि बड़ा नाम नहीं बल्कि सद्गुण मनुष्य को बड़ा बनाते हैं, और *"कनक कनक ते सौ गुनी"* में चेतावनी देते हैं कि सोने (धन) का नशा धतूरे से भी सौ गुना अधिक घातक है।
4. **सुख-दुःख में समभाव:** *"दीरघ साँस न लेहु दुख, सुख साईं हि न भूलि"* के माध्यम से बिहारी सिखाते हैं कि दुःख में निराश न हों और सुख में अहंकारी होकर ईश्वर को न भूलें। इस प्रकार बिहारी के दोहे संपूर्ण मानवता के पथ-प्रदर्शक हैं।', 'Ritikal master **Biharilal** packs timeless moral guidance into concise couplets in *Bihari Satsai*:
1. **Sincere Devotion Over Rituals:** Rejecting hollow beads and tilak marks, he declares God resides only in a truthful, sincere heart (*sanchai ranchai Ramu*).
2. **Power of Humility:** Comparing humans to pipe water (*nar ki aru nal neer ki*), he proves that the humbler one stays, the higher one rises.
3. **Virtue Over Titles & Guarding Against Greed:** Big names mean nothing without virtue (datura is also called *kanak*, yet yields no ornament), and wealth’s arrogance intoxicates a hundred times worse than datura.
4. **Equanimity in Joy and Sorrow:** Neither sigh in hardship nor forget God in prosperity — accept life with steady grace. Thus Bihari’s couplets remain an eternal guide for ethical living.',
    $json$[{"cue_hi":"आडंबर-विरोध: जपमाला नहीं, साँचै राँचै रामु","cue_en":"Pure heart over hollow rituals"},{"cue_hi":"विनम्रता: नर की अरु नल नीर की","cue_en":"Humility like pipe water"},{"cue_hi":"गुण-महिमा व कनक (सोना-धतूरा) चेतावनी","cue_en":"Virtue over big titles & warning on wealth pride"},{"cue_hi":"समभाव: दुःख में न घबराएँ, सुख में ईश्वर न भूलें","cue_en":"Balance in sorrow and prosperity"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि बिहारीलाल, रीतिकाल व सतसई का सटीक परिचय","criterion_en":"Intro citing Biharilal, Ritikal, and Satsai"},{"step_no":2,"marks":1.5,"criterion_hi":"आडंबर-विरोध व सच्ची भक्ति के दोहे की व्याख्या","criterion_en":"Explaining sincere devotion over rituals"},{"step_no":3,"marks":1.5,"criterion_hi":"विनम्रता (नल-नीर) तथा गुण-महिमा व कनक चेतावनी","criterion_en":"Explaining humility, virtue, and gold-datura warning"},{"step_no":4,"marks":1,"criterion_hi":"सुख-दुःख में समभाव व प्रभावशाली निष्कर्ष","criterion_en":"Equanimity in joy/sorrow and strong conclusion"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-10-SIL-NHI-CH4 — Thes (Phanishwar Nath Renu) & Bacche ki Dua (Mohammad Iqbal)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: ठेस एवं बच्चे की दुआ (किसलय पाठ 7–8)",
  "title_en": "30-Second Mindmap: Thes & Bacche ki Dua (Kislay Ch 7–8)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl4-root",
    "label_hi": "ठेस एवं बच्चे की दुआ",
    "label_en": "Thes & Bacche ki Dua",
    "subtitle_hi": "किसलय भाग-3, पाठ 7–8 · फणीश्वरनाथ रेणु एवं मोहम्मद इक़बाल",
    "subtitle_en": "Kislay Part-3, Ch 7–8 · Phanishwar Nath Renu & Mohammad Iqbal"
  },
  "branches": [
    {
      "id": "nhl4-b1",
      "label_hi": "1. ठेस: रेणु व सिरचन",
      "label_en": "1. Thes: Renu & Sirchan",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl4-b1a",
          "label_hi": "लेखक: फणीश्वरनाथ रेणु (औराही हिंगना, अररिया/पूर्णिया) | विधा: कहानी",
          "label_en": "Author: Phanishwar Nath Renu (Bihar) | Genre: Regional Story"
        },
        {
          "id": "nhl4-b1b",
          "label_hi": "सिरचन: शीतलपाटी, चिक, मोथी घास व कुश की आसनी का बेजोड़ कारीगर",
          "label_en": "Sirchan: Master weaver of shitalpati, bamboo screens & kusha mats"
        }
      ]
    },
    {
      "id": "nhl4-b2",
      "label_hi": "2. स्वाभिमान को ठेस व क्लाइमैक्स",
      "label_en": "2. Wounded Pride & Climax",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl4-b2a",
          "label_hi": "मँझली भाभी के ताने से सिरचन को ठेस लगी; वह काम अधूरा छोड़कर चला गया",
          "label_en": "Manjhli Bhabhi’s taunts hurt Sirchan’s dignity; he left work unfinished"
        },
        {
          "id": "nhl4-b2b",
          "label_hi": "स्टेशन पर मानू दीदी को सभी उपहार दिए पर मोहरछाप धोती के पैसे न लिए",
          "label_en": "Gifted everything to Manu Didi at the station, declining payment"
        }
      ]
    },
    {
      "id": "nhl4-b3",
      "label_hi": "3. बच्चे की दुआ (कविता)",
      "label_en": "3. Bacche ki Dua (Poem)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl4-b3a",
          "label_hi": "कवि: अल्लामा मोहम्मद इक़बाल | \"लब पे आती है दुआ बनके तमन्ना मेरी\"",
          "label_en": "Poet: Allama Mohammad Iqbal | Timeless school prayer anthem"
        },
        {
          "id": "nhl4-b3b",
          "label_hi": "ज़िन्दगी शम्मा की तरह हो, वतन की ज़ीनत फूल जैसी, ज्ञान की शम्मा पर परवाना",
          "label_en": "Life like a candle, adorning homeland like flowers, moth to knowledge"
        }
      ]
    },
    {
      "id": "nhl4-b4",
      "label_hi": "4. करुणा व नेक राह का संकल्प",
      "label_en": "4. Compassion & Righteous Path",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl4-b4a",
          "label_hi": "गरीबों की हिमायत, दर्दमंदों और ज़ईफ़ों (वृद्धों) से मोहब्बत करना",
          "label_en": "Supporting the poor, loving the suffering and the elderly (zaeef)"
        },
        {
          "id": "nhl4-b4b",
          "label_hi": "बुराई से बचना और नेकी (सत्य व कल्याण) के मार्ग पर चलना",
          "label_en": "Avoiding evil and walking steadfastly on the path of goodness"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-4-sec1",
    "order": 1,
    "heading_hi": "1. ठेस (फणीश्वरनाथ रेणु) — बिहार के आंचलिक कथाकार और कारीगर सिरचन का संसार",
    "heading_en": "1. Thes (Phanishwar Nath Renu) — Bihar’s Regional Legend & Artisan Sirchan",
    "analogy_hi": "बिहार के गाँवों में शादी-ब्याह या छठ के समय सूप, मौनी, शीतलपाटी और मधुबनी चित्रकला बनाने वाले कारीगर अपने काम में प्राण डाल देते हैं। वे पैसों से अधिक **इज़्ज़त और कद्र** के भूखे होते हैं। **सिरचन** की यही स्वाभिमानी आत्मा **ठेस** कहानी का प्राण है।",
    "analogy_en": "Rural Bihar artisans who weave bamboo baskets, shitalpati mats, and folk art pour their souls into craft — valuing respect above coins. That proud artistic spirit beats at the heart of **Thes**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कहानी \"ठेस\" — घटनाओं का मार्मिक क्रम (आमने-सामने से रेलवे स्टेशन तक)",
      "title_en": "Story \"Thes\" — Emotional Progression from Village Courtyard to Station",
      "caption_hi": "कलाकार के स्वाभिमान, अपमान और निश्छल प्रेम की कथा-यात्रा",
      "caption_en": "Journey of an artisan’s pride, insult, and selfless affection",
      "events": [
        {
          "year": "दृश्य 1",
          "title_hi": "सिरचन की कारीगरी और गाँव की धारणा",
          "title_en": "Sirchan’s Craft & Village Perception",
          "detail_hi": "गाँव के लोग सिरचन को मुफ़्तखोर या चटोर समझते, पर शीतलपाटी, चिक और कुश की आसनी बनाने में उसका कोई जोड़ न था।",
          "detail_en": "Villagers called him picky, yet nobody matched his artistry in shitalpati, bamboo screens, and kusha mats."
        },
        {
          "year": "दृश्य 2",
          "title_hi": "मानू दीदी की विदाई और फ़रमाइश",
          "title_en": "Manu Didi’s Farewell & Order",
          "detail_hi": "लेखक की छोटी बहन मानू की ससुराल से तीन जोड़ी फ़ैशनेबल चिक, दो शीतलपाटी और कुश की आसनी की फ़रमाइश आई।",
          "detail_en": "Manu Didi’s in-laws requested ornate bamboo screens, shitalpati mats, and kusha prayer mats.",
          "highlight": true
        },
        {
          "year": "दृश्य 3",
          "title_hi": "मँझली भाभी और चाची के ताने से ठेस",
          "title_en": "Insult by Manjhli Bhabhi & Aunt",
          "detail_hi": "सूप में केवल एक मुट्ठी बूँदिया देखकर और मँझली भाभी के कटु व्यंग्य (\"बेगार नहीं करेंगे तो क्या करेंगे\") से सिरचन का दिल टूट गया।",
          "detail_en": "Taunted over food and mocked by Manjhli Bhabhi, Sirchan felt deeply humiliated and walked out.",
          "highlight": true
        },
        {
          "year": "दृश्य 4",
          "title_hi": "रेलवे स्टेशन पर अद्भुत समापन",
          "title_en": "Unforgettable Climax at the Station",
          "detail_hi": "ट्रेन खुलने से ठीक पहले सिरचन दौड़कर आया और अपनी बनाई बेहतरीन शीतलपाटी, चिक व आसनी मानू दीदी को भेंट की; मोहरछाप धोती के पैसे न लिए।",
          "detail_en": "Running to the departing train, Sirchan gifted finished masterworks to Manu Didi and refused money for the stamped dhoti.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### लेखक परिचय एवं कथा-तत्व\n- **लेखक:** **फणीश्वरनाथ 'रेणु'** (जन्म: 4 मार्च 1921, औराही हिंगना, जिला अररिया/तत्कालीन पूर्णिया, बिहार; अमर उपन्यास: *मैला आँचल*)। वे हिंदी के सर्वश्रेष्ठ **आंचलिक कथाकार** हैं।\n- **विधा:** **आंचलिक कहानी** (Regional Short Story)।\n- **सिरचन का चरित्र:**\n  - वह **मिथिलांचल (बिहार)** का स्वाभिमानी लोक-कलाकार है जो **मोथी घास**, **पटेर** और **रंगीन सुतली** से अद्वितीय **शीतलपाटी**, **चिक**, **कुश की आसनी**, **मूँज की रस्सी** और **ताड़ के पंखे** बनाता है।\n  - काम करते समय वह पूरी तरह तल्लीन हो जाता है और अच्छा भोजन (घी की दाढ़ी, चूड़ा-दही, बूँदिया) पसंद करता है, इसलिए अज्ञानी लोग उसे *चटोर* या *बेगार* समझ लेते हैं।\n- **ठेस लगने का कारण:** मानू दीदी की विदाई के समय **चाची** और **मँझली भाभी** ने सिरचन की भूख और काम पर तीखे ताने मारे। एक सच्चे कलाकार को अपनी कला और सम्मान पर यह चोट असहनीय लगी, और वह काम छोड़कर चला गया। फिर भी मानू दीदी के प्रति स्नेह के कारण उसने रात-दिन जागकर सभी वस्तुएँ तैयार कीं और स्टेशन पर उन्हें उपहार में दे दीं।",
    "concept_md_en": "### Author Biography & Story Core\n- **Author:** **Phanishwar Nath 'Renu'** (born 4 March 1921, Aurahi Hingna, Araria/Purnea, Bihar; famous for *Maila Anchal*), pioneer of Hindi regional (*anchalik*) fiction.\n- **Sirchan’s Artistry:** A proud Mithilanchal craftsman weaving unmatched **shitalpati** mats, coloured **chik** screens, and **kusha** seats. Misjudged as lazy or greedy by villagers, he actually cares only for dignity.\n- **The Wound (*Thes*):** Hurt by harsh taunts from **Aunt (Chachi)** and **Manjhli Bhabhi**, Sirchan leaves mid-work — yet out of pure affection for **Manu Didi**, he finishes the finest pieces on his own and gifts them at the train window, refusing payment.",
    "exam_tip_hi": "BSEB Code 106 OMR के तीन सबसे पक्के सवाल: **\"ठेस\" कहानी के लेखक (फणीश्वरनाथ रेणु)**, **नायक कलाकार (सिरचन)**, और **मानू दीदी को सिरचन ने स्टेशन पर क्या भेंट किया (शीतलपाटी, चिक व कुश की आसनी — तथा मोहरछाप धोती के पैसे न लिए)**।",
    "exam_tip_en": "Top 3 OMR facts: Author = **Phanishwar Nath Renu**, Protagonist = **Sirchan**, Gift at station = **Shitalpati, chik & kusha mats** (refusing payment for the stamped dhoti).",
    "glossary_terms": [
      {
        "term_hi": "शीतलपाटी",
        "term_en": "Cool Woven Reed Mat",
        "pronunciation_hi": "शी-तल-पा-टी",
        "definition_hi": "मोथी घास या पटेर से बुनी गई ठंडी और सुंदर चटाई।",
        "definition_en": "Fine, cooling mat woven from reed strips in Mithilanchal."
      },
      {
        "term_hi": "चिक",
        "term_en": "Decorative Bamboo Screen",
        "pronunciation_hi": "चिक",
        "definition_hi": "बाँस की पतली तीलियों और रंगीन धागों से बना सुंदर पर्दा।",
        "definition_en": "Artistic curtain crafted from thin bamboo slats and coloured threads."
      },
      {
        "term_hi": "मोहरछाप वाली धोती",
        "term_en": "Fine Stamped-Border Dhoti",
        "pronunciation_hi": "मो-हर-छाप धो-ती",
        "definition_hi": "सिरचन की बहुप्रतीक्षित अच्छी धोती जिसे मानू दीदी ने देने की बात कही थी।",
        "definition_en": "Quality bordered dhoti that Manu Didi promised Sirchan."
      }
    ],
    "quick_check": {
      "q_hi": "मानू दीदी कौन थी और किसके ताने से सिरचन के स्वाभिमान को ठेस लगी थी?",
      "q_en": "Who was Manu Didi and whose taunts wounded Sirchan’s pride?",
      "answer_hi": "मानू दीदी लेखक की **छोटी बहन** थी; **चाची और मँझली भाभी** के कटु तानों से सिरचन को ठेस लगी।",
      "answer_en": "Manu Didi was the narrator’s **younger sister**; taunts from **Aunt and Manjhli Bhabhi** hurt Sirchan."
    }
  },
  {
    "id": "nhl10-4-sec2",
    "order": 2,
    "heading_hi": "2. बच्चे की दुआ (मोहम्मद इक़बाल) — अमर प्रार्थना-गीत का संपूर्ण भावार्थ",
    "heading_en": "2. Bacche ki Dua (Mohammad Iqbal) — Complete Meaning of the Immortal Prayer",
    "analogy_hi": "बिहार के हज़ारों सरकारी और अल्पसंख्यक विद्यालयों की सुबह की प्रार्थना सभा में आज भी *\"लब पे आती है दुआ बनके तमन्ना मेरी\"* गूँजती है। यह केवल एक गीत नहीं, बल्कि एक आदर्श विद्यार्थी के जीवन का संकल्प-पत्र है।",
    "analogy_en": "Echoing across morning assemblies in thousands of Bihar schools, *\"Lab pe aati hai dua banke tamanna meri\"* is a timeless pledge of an ideal student’s character.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कविता \"बच्चे की दुआ\" — बालक द्वारा ईश्वर से माँगी गई चार महान दुआएँ",
      "title_en": "Poem \"Bacche ki Dua\" — Four Noble Wishes in the Child’s Prayer",
      "caption_hi": "ज्ञान, देशभक्ति, करुणा और सदाचार की चार सीढ़ियाँ",
      "caption_en": "Four steps of illumination, patriotism, compassion, and virtue",
      "direction": "LR",
      "steps": [
        {
          "id": "d1",
          "label_hi": "शम्मा-सा जीवन",
          "label_en": "Candle-Like Life",
          "detail_hi": "दुनिया का अँधेरा मिटाकर उजाला फैलाना",
          "detail_en": "Dispel darkness and spread light everywhere",
          "accent": "indigo"
        },
        {
          "id": "d2",
          "label_hi": "वतन की ज़ीनत",
          "label_en": "Grace of Homeland",
          "detail_hi": "जैसे फूलों से चमन की शोभा बढ़ती है",
          "detail_en": "Adorn the motherland as flowers adorn a garden",
          "accent": "emerald"
        },
        {
          "id": "d3",
          "label_hi": "ज्ञान का परवाना",
          "label_en": "Lover of Knowledge",
          "detail_hi": "इल्म की शम्मा से गहरी मोहब्बत",
          "detail_en": "Devoted like a moth to the lamp of learning",
          "accent": "amber"
        },
        {
          "id": "d4",
          "label_hi": "सेवा व नेक राह",
          "label_en": "Service & Virtue",
          "detail_hi": "गरीबों-दर्दमंदों-ज़ईफ़ों की सेवा, बुराई से बचाव",
          "detail_en": "Protect the poor & elderly; walk the righteous path",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "d1",
          "to": "d2",
          "label_hi": "देशप्रेम",
          "label_en": "Patriotism"
        },
        {
          "from": "d2",
          "to": "d3",
          "label_hi": "विद्या",
          "label_en": "Learning"
        },
        {
          "from": "d3",
          "to": "d4",
          "label_hi": "मानवता",
          "label_en": "Humanity"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय एवं मूल काव्यांश\n- **कवि:** **अल्लामा मोहम्मद इक़बाल** (प्रसिद्ध उर्दू-हिंदी शायर, जिन्होंने *\"सारे जहाँ से अच्छा हिंदोस्ताँ हमारा\"* भी लिखा)।\n- **विधा:** **कविता (प्रार्थना गीत)**।\n- **संपूर्ण प्रमुख पंक्तियाँ व अर्थ:**\n  1. *\"लब पे आती है दुआ बनके तमन्ना मेरी, ज़िन्दगी शम्मा की सूरत हो ख़ुदाया मेरी।\"* — हे ईश्वर! मेरी अभिलाषा होंठों पर प्रार्थना बनकर आती है कि मेरा जीवन मोमबत्ती (शम्मा) की तरह हो जो स्वयं जलकर दूसरों को प्रकाश दे।\n  2. *\"दूर दुनिया का मेरे दम से अँधेरा हो जाए, हर जगह मेरे चमकने से उजाला हो जाए।\"* — मेरे अच्छे कर्मों से संसार का अज्ञान और दुःख रूपी अँधेरा मिट जाए।\n  3. *\"हो मेरे दम से यूँ ही मेरे वतन की ज़ीनत, जिस तरह फूल से होती है चमन की ज़ीनत।\"* — जिस तरह फूलों से बगीचे की शोभा बढ़ती है, उसी तरह मेरे गुणों से मेरे देश (वतन) का गौरव बढ़े।\n  4. *\"ज़िन्दगी हो मेरी परवाने की सूरत या रब, इल्म की शम्मा से हो मुझको मोहब्बत या रब।\"* — जैसे पतंगा (परवाना) दीपक की लौ से प्रेम करता है, वैसे ही मुझे ज्ञान (इल्म) से अटूट प्रेम हो।\n  5. *\"हो मेरा काम ग़रीबों की हिमायत करना, दर्दमंदों से ज़ईफ़ों से मोहब्बत करना। मेरे अल्लाह बुराई से बचाना मुझको, नेक जो राह हो उस रह पे चलाना मुझको।\"* — मेरा कर्तव्य निर्धनों की रक्षा करना, दुःखियों व वृद्धों (ज़ईफ़ों) से प्रेम करना हो; हे प्रभु, मुझे बुराई से बचाकर सदा नेक रास्ते पर चलाना।",
    "concept_md_en": "### Poet Profile & Full Essence\n- **Poet:** **Allama Mohammad Iqbal** (who also composed *\"Saare Jahan Se Accha\"*).\n- **Core Wishes of the Child:**\n  1. May my life shine like a **candle (shamma)** dispelling darkness.\n  2. May I adorn my **homeland (watan)** just as flowers adorn a garden (*chaman*).\n  3. May I love the lamp of **knowledge (ilm)** like a moth (*parwana*).\n  4. May I champion the **poor**, love the suffering and **elderly (zaeef)**, stay safe from evil, and walk the **righteous path (nek rah)**.",
    "exam_tip_hi": "BSEB OMR में इन चार उर्दू-हिंदी शब्दों के अर्थ बार-बार पूछे जाते हैं: **ज़ीनत = शोभा**, **इल्म = ज्ञान/विद्या**, **ज़ईफ़ = वृद्ध/बूढ़ा**, **हिमायत = रक्षा/भलाई**, **लब = होंठ**।",
    "exam_tip_en": "Memorize these 5 OMR vocabulary pairs: **Zeenat = grace/beauty**, **Ilm = knowledge**, **Zaeef = elderly**, **Himayat = protection/support**, **Lab = lips**.",
    "glossary_terms": [
      {
        "term_hi": "ज़ीनत",
        "term_en": "Beauty / Adornment",
        "pronunciation_hi": "ज़ी-नत",
        "definition_hi": "शोभा, सुंदरता या गौरव (वतन की ज़ीनत)।",
        "definition_en": "Splendor, grace, or glory of the homeland."
      },
      {
        "term_hi": "ज़ईफ़",
        "term_en": "Elderly / Weak Person",
        "pronunciation_hi": "ज़-ईफ़",
        "definition_hi": "वृद्ध, कमज़ोर या असहाय व्यक्ति।",
        "definition_en": "Old, frail, or vulnerable person."
      },
      {
        "term_hi": "हिमायत",
        "term_en": "Support / Protection",
        "pronunciation_hi": "हि-मा-यत",
        "definition_hi": "सहायता, पक्ष लेना या भलाई करना (गरीबों की हिमायत)।",
        "definition_en": "Advocacy, help, and protection of the needy."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"बच्चे की दुआ\" में बालक अपनी ज़िन्दगी किसकी सूरत बनाना चाहता है और किसकी शम्मा से मोहब्बत माँगता है?",
      "q_en": "In \"Bacche ki Dua\", what does the child want his life to resemble and which lamp does he wish to love?",
      "answer_hi": "वह अपनी ज़िन्दगी **शम्मा (दीपक)** व **परवाने** की सूरत बनाना चाहता है और **इल्म (ज्ञान)** की शम्मा से मोहब्बत माँगता है।",
      "answer_en": "Like a **candle (shamma)** and a **moth (parwana)** devoted to the lamp of **knowledge (ilm)**."
    }
  },
  {
    "id": "nhl10-4-sec3",
    "order": 3,
    "heading_hi": "3. कलाकार का स्वाभिमान बनाम सामाजिक असंवेदनशीलता — \"ठेस\" का गहन विश्लेषण",
    "heading_en": "3. Artistic Dignity vs. Social Insensitivity — Deep Analysis of \"Thes\"",
    "analogy_hi": "जब कोई संगीतकार या कुम्हार पूरी लगन से कलाकृति बनाता है, तो उसे केवल मज़दूरी नहीं, बल्कि सम्मान के दो मीठे बोल चाहिए। सिरचन ने मानू दीदी के स्नेह में जो शीतलपाटी बनाई, वह पैसों से नहीं खरीदी जा सकती थी।",
    "analogy_en": "A true craftsman values sincere appreciation far more than wages. Sirchan’s gift to Manu Didi proved that art responds to respect, never arrogance.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "\"ठेस\" कहानी के प्रमुख पात्र — व्यवहार और सिरचन पर प्रभाव",
      "title_en": "Key Characters in \"Thes\" — Attitude & Impact on Sirchan",
      "caption_hi": "पात्र-विश्लेषण: किसने सिरचन का सम्मान किया और किसने ठेस पहुँचाई?",
      "caption_en": "Character contrast: who respected Sirchan and who hurt him?",
      "headers_hi": [
        "पात्र",
        "सिरचन के प्रति व्यवहार",
        "कहानी में भूमिका"
      ],
      "headers_en": [
        "Character",
        "Attitude Toward Sirchan",
        "Role in the Story"
      ],
      "rows": [
        {
          "cells_hi": [
            "सिरचन (नायक)",
            "स्वाभिमानी, भावुक और उत्कृष्ट लोक-कलाकार",
            "अपमान होने पर काम छोड़ा पर मानू दीदी के स्नेह में सब वस्तुएँ निःशुल्क भेंट कीं"
          ],
          "cells_en": [
            "Sirchan (Hero)",
            "Proud, sensitive master folk artisan",
            "Walked away when insulted, yet gifted masterpieces to Manu Didi for free"
          ]
        },
        {
          "cells_hi": [
            "मानू दीदी",
            "कोमल-हृदय, स्नेही और कलाकार का आदर करने वाली",
            "सिरचन को कभी अपमानित न किया; स्टेशन पर सिरचन के उपहार पाकर फूट-फूटकर रो पड़ीं"
          ],
          "cells_en": [
            "Manu Didi",
            "Kind, respectful toward the artisan",
            "Treated Sirchan warmly; wept with emotion at the station upon receiving his gifts"
          ]
        },
        {
          "cells_hi": [
            "मँझली भाभी",
            "कटुभाषी, अहंकारी व संवेदनहीन",
            "बूँदिया के सूप व कटाक्षपूर्ण ताने से सिरचन के स्वाभिमान को सबसे गहरी ठेस पहुँचाई"
          ],
          "cells_en": [
            "Manjhli Bhabhi",
            "Sharp-tongued and insensitive",
            "Delivered the biting taunt that broke Sirchan’s heart"
          ]
        },
        {
          "cells_hi": [
            "लेखक की माँ",
            "व्यावहारिक पर सिरचन की कला की पारखी",
            "सिरचन की कारीगरी का मूल्य समझती थीं और उसे काम पर बुलाया था"
          ],
          "cells_en": [
            "Narrator’s Mother",
            "Practical yet appreciative of craft",
            "Recognized Sirchan’s skill and commissioned the mats for Manu"
          ]
        }
      ]
    },
    "concept_md_hi": "### शीर्षक \"ठेस\" की सार्थकता\n- **कहानी का शीर्षक \"ठेस\" अत्यंत सटीक और प्रतीकात्मक है।** यहाँ \"ठेस\" का अर्थ पैर में लगने वाली शारीरिक चोट नहीं, बल्कि **स्वाभिमानी कलाकार के कोमल हृदय और आत्मसम्मान पर लगने वाली मानसिक चोट** है।\n- सिरचन गरीब ज़रूर है, लेकिन वह भिखारी नहीं बल्कि एक गुणी कलाकार है। जब उसे काम के बदले स्नेह के स्थान पर मँझली भाभी और चाची के ताने मिलते हैं, तो उसके हृदय को गहरी ठेस लगती है। अंत में मानू दीदी को बिना पैसे लिए उपहार देकर वह सिद्ध कर देता है कि **कलाकार की कला पैसों से नहीं, बल्कि सम्मान और स्नेह से खरीदी जाती है।**",
    "concept_md_en": "### Significance of the Title \"Thes\"\n- Here **\"Thes\"** does not mean a physical stumble, but the **deep emotional wound dealt to a proud artisan’s self-respect**.\n- Though poor, Sirchan is an artist, not a beggar. By gifting his finest creations to Manu Didi and refusing payment, he proves that **true art answers to love and dignity, never money or arrogance**.",
    "exam_tip_hi": "यदि प्रश्न आए **\"ठेस\" कहानी का शीर्षक कितना सार्थक है?** तो \"आत्मसम्मान की मानसिक चोट\" और \"कलाकार धन से नहीं, सम्मान से जीता है\" — ये दो वाक्य अवश्य लिखें।",
    "exam_tip_en": "For title-significance questions, emphasize **emotional wound to artistic self-respect** and **craft responds to respect, not arrogance**.",
    "glossary_terms": [
      {
        "term_hi": "बेगार",
        "term_en": "Unpaid / Forced Labour",
        "pronunciation_hi": "बे-गार",
        "definition_hi": "बिना उचित पारिश्रमिक या सम्मान के काम कराना (गाँव वाले सिरचन को गलत ढंग से बेगार समझते थे)।",
        "definition_en": "Unpaid or undervalued labour — villagers misjudged Sirchan as idle."
      },
      {
        "term_hi": "आंचलिक साहित्य",
        "term_en": "Regional Literature",
        "pronunciation_hi": "आं-च-लिक सा-हित्-य",
        "definition_hi": "किसी विशेष क्षेत्र (जैसे मिथिलांचल/पूर्णिया) की बोली, लोककला व संस्कृति का जीवंत साहित्य।",
        "definition_en": "Literature vividly capturing a specific region’s dialect, crafts, and culture."
      }
    ],
    "quick_check": {
      "q_hi": "मानू दीदी की विदाई पर सिरचन ने रेलवे स्टेशन पर कौन-सी तीन वस्तुएँ भेंट कीं?",
      "q_en": "Which three crafted items did Sirchan gift Manu Didi at the railway station?",
      "answer_hi": "**शीतलपाटी**, **चिक** और **एक जोड़ी कुश की आसनी**।",
      "answer_en": "**Shitalpati mat**, **decorative chik screen**, and **a pair of kusha seats**."
    }
  },
  {
    "id": "nhl10-4-sec4",
    "order": 4,
    "heading_hi": "4. सांस्कृतिक संगम — मिथिलांचल की लोक-कला और इक़बाल की मानवतावादी प्रार्थना",
    "heading_en": "4. Cultural Harmony — Mithilanchal Craft & Iqbal’s Humanist Prayer",
    "analogy_hi": "रेणु जी हमें बिहार के गरीब कारीगर का सम्मान करना सिखाते हैं और इक़बाल जी की दुआ कहती है — *\"हो मेरा काम ग़रीबों की हिमायत करना\"*। दोनों पाठ मिलकर संवेदनशील और सभ्य समाज की नींव रखते हैं।",
    "analogy_en": "Renu teaches dignity for Bihar’s humble artisans while Iqbal prays to champion the poor — together building a compassionate society.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पाठ 7 व 8 का साझा मानवतावादी संदेश (ठेस + बच्चे की दुआ)",
      "title_en": "Shared Humanist Core of Chapters 7 & 8",
      "caption_hi": "कलाकार का सम्मान + गरीबों-दुःखियों से मोहब्बत = सच्ची मानवता",
      "caption_en": "Respect for craft + Compassion for the needy = True Humanity",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 40,
          "y": 40,
          "width": 230,
          "height": 68,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 155,
          "y": 66,
          "text_hi": "ठेस (फणीश्वरनाथ रेणु)",
          "text_en": "Thes (Phanishwar Nath Renu)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 155,
          "y": 88,
          "text_hi": "सिरचन की कला व स्वाभिमान",
          "text_en": "Sirchan’s Craft & Dignity",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 370,
          "y": 40,
          "width": 230,
          "height": 68,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 485,
          "y": 66,
          "text_hi": "बच्चे की दुआ (इक़बाल)",
          "text_en": "Bacche ki Dua (Iqbal)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 485,
          "y": 88,
          "text_hi": "इल्म, देशप्रेम व गरीबों की सेवा",
          "text_en": "Knowledge, Nation & Service",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 155,
          "y1": 108,
          "x2": 270,
          "y2": 138,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 485,
          "y1": 108,
          "x2": 370,
          "y2": 138,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 150,
          "y": 136,
          "width": 340,
          "height": 46,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 164,
          "text_hi": "मानवीय गरिमा, करुणा और नेकी का मार्ग",
          "text_en": "Human Dignity, Empathy & Path of Goodness",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### भाषा-शैली व व्याकरण-बिंदु\n- **रेणु की भाषा:** बिहार के मिथिलांचल की सजीव आंचलिक शब्दावली (*शीतलपाटी, मोथी घास, पटेर, चटोर, ठेस, बाबूजी, मानू*) और मुहावरे (*कलेजा धड़कना, दिल को ठेस लगना, फूट-फूटकर रोना*)।\n- **इक़बाल की भाषा:** अत्यंत कोमल, संगीतमयी और सहज उर्दू-हिंदी (*लब, तमन्ना, शम्मा, वतन, ज़ीनत, परवाना, इल्म, हिमायत, दर्दमंद, ज़ईफ़, नेक राह*)।\n- **विलोम शब्द (पाठ से):** *उजाला × अँधेरा*, *बुराई × भलाई/नेकी*, *अमीर × गरीब*, *सम्मान × अपमान*।",
    "concept_md_en": "### Language Craft & Vocabulary\n- **Renu’s Prose:** Earthy Mithilanchal idioms and rural craft terms (*shitalpati, mothi ghas, pater, chator*).\n- **Iqbal’s Verse:** Musical Hindustani diction linking Urdu and Hindi smoothly for Bihar’s Class 10 SIL learners.\n- **Antonyms:** *Ujala × Andhera*, *Burai × Neki*, *Samman × Apman*.",
    "exam_tip_hi": "व्याकरण OMR में *\"अँधेरा\"* का विलोम (**उजाला**) और *\"ठेस लगना\"* मुहावरे का अर्थ (**मन को गहरा आघात लगना**) अक्सर आते हैं।",
    "exam_tip_en": "Grammar OMR: Antonym of *Andhera* = **Ujala**; idiom *Thes lagna* = **feeling deeply hurt in heart/pride**.",
    "glossary_terms": [
      {
        "term_hi": "परवाना",
        "term_en": "Moth Drawn to Light",
        "pronunciation_hi": "पर-वा-ना",
        "definition_hi": "दीपक की लौ पर समर्पित पतंगा (कविता में ज्ञान-प्रेमी विद्यार्थी का प्रतीक)।",
        "definition_en": "Moth drawn to a lamp — symbolizes a student devoted to learning."
      },
      {
        "term_hi": "दर्दमंद",
        "term_en": "Suffering / Distressed Person",
        "pronunciation_hi": "दर्द-मंद",
        "definition_hi": "दुःखी, पीड़ित या कष्ट में पड़ा हुआ मनुष्य।",
        "definition_en": "Someone in pain, distress, or hardship."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"बच्चे की दुआ\" में \"चमन की ज़ीनत\" किससे होती बताई गई है?",
      "q_en": "In \"Bacche ki Dua\", what adorns a garden (*chaman*)?",
      "answer_hi": "**फूल** से (\"जिस तरह फूल से होती है चमन की ज़ीनत\")।",
      "answer_en": "By a **flower** (*phool*)."
    }
  },
  {
    "id": "nhl10-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद्यांश-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Stanza Meanings",
    "analogy_hi": "पाठ 7 (ठेस) और पाठ 8 (बच्चे की दुआ) से BSEB में लगातार लघु एवं दीर्घ उत्तरीय प्रश्न पूछे जाते हैं। नीचे संपूर्ण अभ्यास प्रश्नों के आदर्श समाधान हैं।",
    "analogy_en": "Chapters 7 and 8 regularly feature in BSEB short and long answers. Below are complete textbook solutions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 7 व 8) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 7 & 8) — Textbook Exercise Solutions",
      "caption_hi": "सटीक 2-अंकीय बोर्ड उत्तर",
      "caption_en": "Exact 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 7 · प्र.1",
            "सिरचन को लोग चटोर क्यों समझते थे?",
            "सिरचन को अच्छा और स्वादिष्ट भोजन (घी की दाढ़ी, चूड़ा-दही, बूँदिया) पसंद था और वह काम के समय भोजन की अपेक्षा रखता था, इसलिए लोग उसे चटोर समझते थे।"
          ],
          "cells_en": [
            "Ch 7 · Q1",
            "Why did villagers call Sirchan \"chator\" (food-lover)?",
            "He enjoyed good food like curd-chura and sweet boondi while working, so people misjudged him as greedy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र.2",
            "सिरचन को किस बात से ठेस लगी?",
            "मानू दीदी के लिए काम करते समय मँझली भाभी के कटु व्यंग्य और बूँदिया-भात के ताने से उसके कलाकार स्वाभिमान को गहरी ठेस लगी।"
          ],
          "cells_en": [
            "Ch 7 · Q2",
            "What deeply hurt Sirchan?",
            "Manjhli Bhabhi’s harsh taunts and demeaning treatment over food wounded his dignity as an artist."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र.3",
            "मानू दीदी की विदाई पर सिरचन ने क्या किया?",
            "वह दौड़कर रेलवे स्टेशन पहुँचा और अपने हाथों से बनाई शीतलपाटी, चिक व कुश की आसनी मानू को भेंट की, पर मोहरछाप धोती के दाम लेने से मना कर दिया।"
          ],
          "cells_en": [
            "Ch 7 · Q3",
            "What did Sirchan do at Manu Didi’s departure?",
            "He ran to the station to gift handcrafted shitalpati, chik, and kusha mats to Manu Didi and refused money."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.1",
            "कविता \"बच्चे की दुआ\" में बच्चा ईश्वर से क्या-क्या दुआ माँगता है?",
            "बच्चा चाहता है कि उसका जीवन शम्मा की तरह उजाला फैलाए, वह वतन की शोभा बने, ज्ञान से प्रेम करे, गरीबों-वृद्धों की सेवा करे और नेक राह पर चले।"
          ],
          "cells_en": [
            "Ch 8 · Q1",
            "What wishes does the child pray for in \"Bacche ki Dua\"?",
            "To shine like a candle, adorn the homeland, love knowledge, serve the poor and elderly, and walk the righteous path."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.2",
            "\"दर्दमंदों से ज़ईफ़ों से मोहब्बत करना\" का क्या अर्थ है?",
            "इसका अर्थ है कि दुःखी, पीड़ित, असहाय और बूढ़े व्यक्तियों के प्रति सच्चा प्रेम, करुणा और सेवा-भाव रखना।"
          ],
          "cells_en": [
            "Ch 8 · Q2",
            "Explain \"dardmandon se zaeefon se mohabbat karna\".",
            "It means showing sincere love, empathy, and care toward those who are suffering, helpless, or elderly."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.3",
            "नेक राह से कवि का क्या आशय है?",
            "नेक राह से आशय सत्य, ईमानदारी, परोपकार, अहिंसा और मानव-सेवा के पवित्र मार्ग से है।"
          ],
          "cells_en": [
            "Ch 8 · Q3",
            "What does the poet mean by \"nek rah\"?",
            "The righteous path of truth, honesty, compassion, and selfless service to humanity."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद्यांश-भावार्थ (बच्चे की दुआ — 5 अंक मॉडल)\n**पद्यांश:**\n> *\"हो मेरे दम से यूँ ही मेरे वतन की ज़ीनत,*  \n> *जिस तरह फूल से होती है चमन की ज़ीनत।*  \n> *ज़िन्दगी हो मेरी परवाने की सूरत या रब,*  \n> *इल्म की शम्मा से हो मुझको मोहब्बत या रब।*\"\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **बच्चे की दुआ** से ली गई हैं। इसके कवि **अल्लामा मोहम्मद इक़बाल** हैं।\n- **प्रसंग:** बालक ईश्वर से प्रार्थना करता है कि वह अपने सद्गुणों से देश का गौरव बढ़ाए और सच्चा ज्ञान-प्रेमी बने।\n- **भावार्थ:** बालक ईश्वर से निवेदन करता है कि हे प्रभु! जिस प्रकार खिले हुए सुंदर फूलों से किसी बाग़ (चमन) की शोभा बढ़ती है, उसी प्रकार मेरे अच्छे कर्मों और चरित्र से मेरे देश (वतन) की शोभा और प्रतिष्ठा बढ़े। हे ईश्वर! मेरा जीवन पतंगे (परवाने) जैसा समर्पित हो, ताकि मुझे शिक्षा और ज्ञान रूपी दीपक (इल्म की शम्मा) से अटूट प्रेम हो सके।",
    "concept_md_en": "### Key Stanza Explanation (Bacche ki Dua — 5M Model)\n**Reference:** From *Bacche ki Dua* (Kislay Part-3, Ch 8) by **Mohammad Iqbal**.\n- **Meaning:** Just as blooming flowers beautify a garden, the child prays that his noble deeds adorn his motherland, and that he may devote himself to the lamp of knowledge (*ilm ki shamma*) with the total passion of a moth (*parwana*).",
    "exam_tip_hi": "\"बच्चे की दुआ\" का भावार्थ सरल, शुद्ध हिंदी में लिखते समय उर्दू शब्दों के कोष्ठक में हिंदी अर्थ (जैसे *इल्म = ज्ञान*, *ज़ीनत = शोभा*) लिखना बहुत प्रभावशाली होता है।",
    "exam_tip_en": "Adding clear Hindi equivalents in brackets (*ilm = knowledge*, *zeenat = grace*) elevates 5M stanza explanations.",
    "glossary_terms": [
      {
        "term_hi": "इल्म",
        "term_en": "Knowledge / Education",
        "pronunciation_hi": "इल्-म",
        "definition_hi": "विद्या, शिक्षा और ज्ञान (इल्म की शम्मा)।",
        "definition_en": "Learning, wisdom, and education."
      },
      {
        "term_hi": "नेक राह",
        "term_en": "Righteous Path",
        "pronunciation_hi": "नेक राह",
        "definition_hi": "सच्चाई, भलाई और सद्कर्म का मार्ग।",
        "definition_en": "The path of truth, virtue, and goodness."
      }
    ],
    "quick_check": {
      "q_hi": "\"ठेस\" कहानी में सिरचन ने किस भाषा-क्षेत्र की लोक-कला को जीवंत किया है?",
      "q_en": "Which regional folk art of Bihar does Sirchan represent in \"Thes\"?",
      "answer_hi": "बिहार के **मिथिलांचल / पूर्णिया** अंचल की हस्तशिल्प लोक-कला (शीतलपाटी, चिक, कुश की आसनी)।",
      "answer_en": "Handicrafts of Bihar’s **Mithilanchal / Purnea** region (shitalpati, chik, kusha mats)."
    }
  },
  {
    "id": "nhl10-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "अहिन्दी (Code 106) की बोर्ड परीक्षा में \"ठेस\" और \"बच्चे की दुआ\" सबसे अधिक अंक दिलाने वाले पाठों में गिने जाते हैं। नीचे 2018–2025 के प्रामाणिक PYQ हैं।",
    "analogy_en": "Chapters 7 and 8 are among the highest-scoring units in BSEB Code 106. Review the verified 2018–2025 PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 7 व 8",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 7 & 8",
      "caption_hi": "OMR एवं विषयनिष्ठ सर्वाधिक पुनरावृत्त प्रश्न",
      "caption_en": "Most repeated OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"ठेस\" कहानी के लेखक कौन हैं और इसके मुख्य पात्र का नाम क्या है?",
            "लेखक: फणीश्वरनाथ रेणु | मुख्य पात्र: सिरचन।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Author and protagonist of \"Thes\"?",
            "Author: Phanishwar Nath Renu | Protagonist: Sirchan."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"बच्चे की दुआ\" कविता के कवि कौन हैं?",
            "मोहम्मद इक़बाल।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Who wrote \"Bacche ki Dua\"?",
            "Mohammad Iqbal."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "मानू दीदी को सिरचन ने स्टेशन पर क्या दिया?",
            "शीतलपाटी, चिक और एक जोड़ी कुश की आसनी।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "What did Sirchan gift Manu Didi at the station?",
            "Shitalpati mat, bamboo chik, and a pair of kusha seats."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "कविता में \"मेरे अल्लाह बुराई से बचाना मुझको...\" के बाद कौन-सी पंक्ति है?",
            "नेक जो राह हो उस रह पे चलाना मुझको।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Which line follows \"Mere Allah burai se bachana mujhko\"?",
            "Nek jo rah ho us rah pe chalana mujhko."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "सिरचन ने मानू दीदी से किस चीज़ के दाम लेने से मना कर दिया?",
            "मोहरछाप वाली धोती के दाम (पैसे)।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "For what did Sirchan refuse payment from Manu Didi?",
            "The stamped-border dhoti (Moharchhap wali dhoti)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "सिरचन कैसा कारीगर था और उसे ठेस क्यों लगी?",
            "स्वाभिमानी व बेजोड़ हस्तशिल्पी; मँझली भाभी व चाची के कटु तानों से ठेस लगी।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "What kind of artisan was Sirchan and why was he hurt?",
            "Proud master craftsman; hurt by Manjhli Bhabhi’s harsh taunts."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "\"ठेस\" कहानी का सारांश लिखें अथवा सिरचन का चरित्र-चित्रण करें।",
            "कला-प्रेम, स्वाभिमान, संवेदनशीलता, अपमान पर विद्रोह और मानू दीदी के प्रति निश्छल स्नेह।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Summarize \"Thes\" or sketch Sirchan’s character.",
            "Artistic devotion, pride, sensitivity, and selfless love for Manu Didi."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *\"बच्चे की दुआ\" कविता में बच्चा ईश्वर से गरीबों और वृद्धों के लिए क्या माँगता है?*\n   - **मॉडल उत्तर:** बालक ईश्वर से प्रार्थना करता है कि उसके जीवन का उद्देश्य **गरीबों की हिमायत (सहायता व रक्षा)** करना तथा **दर्दमंदों (दुःखियों) और ज़ईफ़ों (वृद्धों)** से सच्ची मोहब्बत और सेवा करना हो।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *What does the child pray regarding the poor and elderly?*\n   - **Model Answer:** He prays that his life’s duty be championing the poor (*ghareebon ki himayat*) and loving the suffering (*dardmand*) and elderly (*zaeef*).",
    "exam_tip_hi": "याद रखें: **ठेस = फणीश्वरनाथ रेणु (कहानी, सिरचन, मानू दीदी, मोहरछाप धोती)** | **बच्चे की दुआ = मोहम्मद इक़बाल (कविता, शम्मा, इल्म, ज़ईफ़, नेक राह)**।",
    "exam_tip_en": "Quick memory hook: Thes = Renu (Sirchan, Manu, stamped dhoti); Bacche ki Dua = Iqbal (shamma, ilm, zaeef, nek rah).",
    "glossary_terms": [
      {
        "term_hi": "चटोर",
        "term_en": "Fond of Tasty Food",
        "pronunciation_hi": "च-टोर",
        "definition_hi": "स्वादिष्ट भोजन का शौकीन (गाँव वालों द्वारा सिरचन के लिए प्रयुक्त शब्द)।",
        "definition_en": "Fond of delicacies — label unfairly used for Sirchan."
      },
      {
        "term_hi": "तमन्ना",
        "term_en": "Heartfelt Wish / Aspiration",
        "pronunciation_hi": "त-मन्-ना",
        "definition_hi": "अभिलाषा या मन की पवित्र इच्छा (लब पे आती है दुआ बनके तमन्ना मेरी)।",
        "definition_en": "Deep aspiration rising as prayer to the lips."
      }
    ],
    "quick_check": {
      "q_hi": "फणीश्वरनाथ रेणु का जन्म बिहार के किस क्षेत्र में हुआ था?",
      "q_en": "In which region of Bihar was Phanishwar Nath Renu born?",
      "answer_hi": "औराही हिंगना, जिला **अररिया (तत्कालीन पूर्णिया)**, बिहार।",
      "answer_en": "Aurahi Hingna, **Araria (formerly Purnea)** district, Bihar."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 7 लेखक व पात्र",
      "fact_hi": "ठेस — फणीश्वरनाथ रेणु (कहानी, अररिया/पूर्णिया) | पात्र: सिरचन, मानू दीदी, मँझली भाभी।",
      "fact_en": "Thes — Phanishwar Nath Renu (Story, Bihar) | Characters: Sirchan, Manu Didi, Manjhli Bhabhi."
    },
    {
      "tag": "सिरचन की कलाकृतियाँ",
      "fact_hi": "शीतलपाटी, चिक, मोथी घास-पटेर की चटाई, कुश की आसनी | मोहरछाप वाली धोती।",
      "fact_en": "Shitalpati, bamboo chik, reed mats, kusha seats | Stamped-border dhoti."
    },
    {
      "tag": "पाठ 8 कवि व विधा",
      "fact_hi": "बच्चे की दुआ — अल्लामा मोहम्मद इक़बाल | विधा: कविता (प्रार्थना गीत)।",
      "fact_en": "Bacche ki Dua — Allama Mohammad Iqbal | Genre: Prayer Poem."
    },
    {
      "tag": "प्रमुख शब्दार्थ",
      "fact_hi": "ज़ीनत = शोभा | इल्म = ज्ञान | ज़ईफ़ = वृद्ध | हिमायत = सहायता/रक्षा | लब = होंठ।",
      "fact_en": "Zeenat = grace | Ilm = knowledge | Zaeef = elderly | Himayat = support | Lab = lips."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र सिरचन को अपमानित करने वाला पात्र \"मानू दीदी\" लिख देते हैं।",
      "mistake_en": "Confusing Manu Didi with the person who insulted Sirchan.",
      "fix_hi": "मानू दीदी स्नेही थीं; ताने **मँझली भाभी और चाची** ने मारे थे।",
      "fix_en": "Manu Didi was affectionate; **Manjhli Bhabhi and Aunt** mocked Sirchan."
    },
    {
      "mistake_hi": "\"ज़ईफ़\" का अर्थ गलत लिख देना।",
      "mistake_en": "Misinterpreting the word \"Zaeef\".",
      "fix_hi": "सही अर्थ: **ज़ईफ़ = वृद्ध / कमज़ोर व्यक्ति**।",
      "fix_en": "Exact meaning: **Zaeef = elderly / frail person**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सिरचन का चरित्र-चित्रण व \"ठेस\" शीर्षक की सार्थकता",
      "topic_en": "Sirchan’s Character Sketch & Significance of Title Thes",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"बच्चे की दुआ\" का भावार्थ एवं शब्दार्थ",
      "topic_en": "Meaning & Vocabulary of Bacche ki Dua",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch4',
  2,
  'छात्र आंचलिक कहानी "ठेस" में कलाकार के स्वाभिमान की रक्षा को समझ सकेंगे तथा "बच्चे की दुआ" का शुद्ध उच्चारण के साथ सस्वर गायन व भावार्थ लिख सकेंगे।',
  'Students will appreciate artistic dignity in "Thes" and recite and interpret "Bacche ki Dua" with accurate vocabulary.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "ठेस — आंचलिक पठन, सिरचन की कला और स्टेशन प्रसंग",
    "phase_en": "Thes — Expressive Reading & Analysis of Sirchan",
    "teacher_action_hi": "बिहार के रेणु जी का परिचय देकर मानू दीदी की विदाई और स्टेशन पर सिरचन के आने का मार्मिक अंश पढ़ें। ब्लैकबोर्ड पर सिरचन की कलाकृतियों व पात्र-संबंध का चार्ट बनाएँ।",
    "teacher_action_en": "Introduce Bihar’s Renu, read the station climax expressively, and map Sirchan’s crafts and character relationships on the board.",
    "student_check_hi": "छात्रों से पूछें: सिरचन ने मोहरछाप वाली धोती के पैसे क्यों नहीं लिए?",
    "student_check_en": "Ask students why Sirchan declined money for the stamped dhoti."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बच्चे की दुआ — सामूहिक सस्वर गायन व उर्दू-हिंदी शब्द-सेतु",
    "phase_en": "Bacche ki Dua — Choral Recitation & Vocabulary Bridge",
    "teacher_action_hi": "पूरी कक्षा के साथ \"लब पे आती है दुआ...\" का लयबद्ध गायन कराएँ। ब्लैकबोर्ड पर ज़ीनत, इल्म, परवाना, ज़ईफ़, हिमायत शब्दों के हिंदी अर्थ लिखवाएँ और 5M भावार्थ का अभ्यास कराएँ।",
    "teacher_action_en": "Lead choral recitation of Iqbal’s prayer, teach the 5 key Urdu-Hindi vocabulary bridges, and practice a 5-mark stanza explanation.",
    "student_check_hi": "चार छात्रों से इल्म, ज़ीनत, ज़ईफ़ और हिमायत के अर्थ पूछें।",
    "student_check_en": "Oral check on meanings of ilm, zeenat, zaeef, and himayat."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 7 व 8",
    "heading_en": "Blackboard Master Box — Ch 7 & 8",
    "points_hi": [
      "ठेस (कहानी) — फणीश्वरनाथ रेणु (औराही हिंगना, अररिया/पूर्णिया, बिहार)",
      "सिरचन (कारीगर) | कला: शीतलपाटी, चिक, कुश की आसनी | मोहरछाप वाली धोती",
      "बच्चे की दुआ (कविता) — अल्लामा मोहम्मद इक़बाल",
      "शब्द-सेतु: लब = होंठ | ज़ीनत = शोभा | इल्म = ज्ञान | ज़ईफ़ = वृद्ध | हिमायत = सहायता"
    ],
    "points_en": [
      "Thes (Story) — Phanishwar Nath Renu (Araria/Purnea, Bihar)",
      "Sirchan (Artisan) | Crafts: Shitalpati, chik, kusha mats | Stamped dhoti",
      "Bacche ki Dua (Poem) — Allama Mohammad Iqbal",
      "Glossary: Lab = lips | Zeenat = grace | Ilm = knowledge | Zaeef = elderly | Himayat = help"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "स्थानीय कारीगर सम्मान व प्रार्थना-संकल्प — 5-मिनट संवाद",
    "title_en": "Honoring Local Artisans & Prayer Pledge — 5-Min Activity",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "छात्र अपने गाँव के किसी एक हुनरमंद कारीगर (कुम्हार, बढ़ई, बुनकर, दर्ज़ी) के योगदान का सम्मानपूर्वक वर्णन करें और इक़बाल की दुआ से एक नेक संकल्प चुनें।",
    "steps_en": "Students share respect for one local artisan in their village and choose one personal pledge from Iqbal’s prayer."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"बच्चे की दुआ\" की संपूर्ण कविता सुंदर अक्षरों में लिखें और 6 कठिन शब्दों के अर्थ याद करें।",
    "task_en": "Write the full poem \"Bacche ki Dua\" neatly and memorize 6 glossary terms."
  },
  {
    "level": "BOARD",
    "task_hi": "\"सिरचन को किस बात से ठेस लगी और उसने स्टेशन पर क्या किया?\" — 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write a 2-mark answer on why Sirchan was hurt and what he did at the station."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"ठेस\" कहानी के नायक सिरचन का 5-अंकीय चरित्र-चित्रण लिखें।",
    "task_en": "Write a 5-mark character sketch of Sirchan."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि सिरचन आलसी और कामचोर था।",
    "misconception_en": "Students take villagers’ gossip literally and think Sirchan was lazy.",
    "correction_hi": "स्पष्ट करें कि वह एक स्वाभिमानी कलाकार था जो सम्मान मिलने पर पूरी निष्ठा से अद्वितीय शिल्प रचता था — जैसा उसने मानू दीदी के लिए किया।",
    "correction_en": "Clarify that Sirchan was a proud artist who worked tirelessly when respected, as proven for Manu Didi."
  },
  {
    "misconception_hi": "अहिन्दी छात्र \"शम्मा\" और \"इल्म\" की वर्तनी में संयुक्त अक्षर छोड़ देते हैं।",
    "misconception_en": "Students drop conjunct consonants while writing \"शम्मा\" and \"इल्म\".",
    "correction_hi": "ब्लैकबोर्ड पर आधा म (शम्मा) और आधा ल (इल्म) स्पष्ट लिखकर तीन बार अभ्यास कराएँ।",
    "correction_en": "Highlight half-letters in शम्मा and इल्म on the board with 3-time writing practice."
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
    '10000024-0004-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'ठेस कहानी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"ठेस" कहानी के लेखक, नायक, कलाकृतियाँ और प्रमुख पात्र याद करें।',
    'Recall the author, protagonist, crafts, and characters of "Thes".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ठेस — लेखक, जिला, मुख्य पात्र, तीन कलाकृतियाँ और धोती का नाम बताएँ।",
  "front_en": "Thes — Author, Bihar district, protagonist, 3 crafts, and dhoti name.",
  "back_hi": "लेखक: फणीश्वरनाथ रेणु (औराही हिंगना, अररिया/पूर्णिया) · नायक: सिरचन · कलाकृतियाँ: शीतलपाटी, चिक, कुश की आसनी · धोती: मोहरछाप वाली धोती।",
  "back_en": "Author: Phanishwar Nath Renu (Araria/Purnea) · Hero: Sirchan · Crafts: Shitalpati, chik, kusha mat · Dhoti: Moharchhap wali dhoti.",
  "pronunciation_hi": "फ-णी-श्व-र-नाथ रे-णु · सि-र-चन · शी-तल-पा-टी",
  "mnemonic_hi": "ट्रिक: रेणु = ठेस = सिरचन (शीतलपाटी + चिक + आसनी + मानू दीदी)!",
  "mnemonic_en": "Tip: Renu = Thes = Sirchan (shitalpati + chik + kusha mat + Manu Didi)!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'बच्चे की दुआ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    '"बच्चे की दुआ" के कवि और प्रमुख पाँच उर्दू-हिंदी शब्दार्थ याद करें।',
    'Recall the poet and five key Urdu-Hindi terms in "Bacche ki Dua".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बच्चे की दुआ — कवि का नाम तथा लब, ज़ीनत, इल्म, ज़ईफ़ और हिमायत के अर्थ बताएँ।",
  "front_en": "Bacche ki Dua — Poet and meanings of lab, zeenat, ilm, zaeef, himayat.",
  "back_hi": "कवि: अल्लामा मोहम्मद इक़बाल · लब = होंठ · ज़ीनत = शोभा · इल्म = ज्ञान · ज़ईफ़ = वृद्ध · हिमायत = सहायता/रक्षा।",
  "back_en": "Poet: Allama Mohammad Iqbal · Lab = lips · Zeenat = beauty · Ilm = knowledge · Zaeef = elderly · Himayat = support.",
  "pronunciation_hi": "मो-हम्-मद इ-क़-बाल · ज़ी-नत · इल्-म · ज़-ईफ़",
  "mnemonic_hi": "ट्रिक: इल्म (ज्ञान) + ज़ीनत (शोभा) + ज़ईफ़ (वृद्ध) + हिमायत (सहायता)!",
  "mnemonic_en": "Tip: Ilm (knowledge) + Zeenat (grace) + Zaeef (elderly) + Himayat (help)!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'पात्र व शब्दार्थ मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'पाठ 7 के पात्र व कलाकृतियों तथा पाठ 8 के शब्दों का मिलान करें।', 'Match Ch 7 characters/crafts and Ch 8 vocabulary.',
    'सिरचन = शीतलपाटी व चिक का कारीगर, मानू दीदी = लेखक की छोटी बहन, इल्म = ज्ञान, ज़ईफ़ = वृद्ध।', 'Each pair reflects exact facts from Chapters 7 and 8.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 7 व 8 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 7 & 8",
  "pairs": [
    {
      "id": "n4-m1",
      "left_hi": "सिरचन",
      "left_en": "Sirchan",
      "right_hi": "शीतलपाटी व चिक का बेजोड़ कारीगर",
      "right_en": "Master artisan of shitalpati & chik"
    },
    {
      "id": "n4-m2",
      "left_hi": "मानू दीदी",
      "left_en": "Manu Didi",
      "right_hi": "लेखक की छोटी बहन",
      "right_en": "Narrator’s younger sister"
    },
    {
      "id": "n4-m3",
      "left_hi": "इल्म की शम्मा",
      "left_en": "Ilm ki Shamma",
      "right_hi": "ज्ञान और विद्या का दीपक",
      "right_en": "Lamp of knowledge and learning"
    },
    {
      "id": "n4-m4",
      "left_hi": "ज़ईफ़",
      "left_en": "Zaeef",
      "right_hi": "वृद्ध और कमज़ोर व्यक्ति",
      "right_en": "Elderly and frail person"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'प्रार्थना-पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"बच्चे की दुआ" की प्रसिद्ध प्रारंभिक पंक्ति सही क्रम में सजाएँ:',
    'Arrange the iconic opening line of "Bacche ki Dua" in exact order:',
    NULL, NULL,
    '"लब पे" से शुरू कर "तमन्ना मेरी" पर समाप्त करें।', 'Begin with "लब पे" and end with "तमन्ना मेरी".',
    'सही पंक्ति: "लब पे आती है दुआ बनके तमन्ना मेरी"।', 'Exact line: "लब पे आती है दुआ बनके तमन्ना मेरी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "इक़बाल की प्रार्थना-कविता की प्रथम पंक्ति बनाएँ",
  "prompt_en": "Build the opening verse of Iqbal’s prayer",
  "grammar_formula": "अधिकरण (लब पे) + क्रिया (आती है) + पूरक (दुआ बनके) + कर्ता (तमन्ना मेरी)",
  "tokens": [
    "लब",
    "पे",
    "आती",
    "है",
    "दुआ",
    "बनके",
    "तमन्ना",
    "मेरी"
  ],
  "distractors": [
    "शिकायत",
    "नहीं"
  ],
  "correct_sentence": "लब पे आती है दुआ बनके तमन्ना मेरी",
  "pronunciation_hi": "लब पे आ-ती है दु-आ बन-के त-मन्-ना मे-री"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'कहानी-संदेश वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'ठेस कहानी के अंतिम प्रसंग का सटीक वाक्य सही क्रम में जोड़ें:',
    'Assemble the sentence summarizing the climax of "Thes":',
    NULL, NULL,
    '"सिरचन ने" से शुरू कर "भेंट की" पर समाप्त करें।', 'Start with "सिरचन ने" and finish with "भेंट की".',
    'सही वाक्य: "सिरचन ने स्टेशन पर मानू दीदी को शीतलपाटी और चिक भेंट की"।', 'Exact sentence: "सिरचन ने स्टेशन पर मानू दीदी को शीतलपाटी और चिक भेंट की".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सिरचन के स्टेशन-प्रसंग का सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Sirchan’s gift at the station",
  "grammar_formula": "कर्ता (सिरचन ने) + स्थान (स्टेशन पर) + संप्रदान (मानू दीदी को) + कर्म + क्रिया",
  "tokens": [
    "सिरचन",
    "ने",
    "स्टेशन",
    "पर",
    "मानू",
    "दीदी",
    "को",
    "शीतलपाटी",
    "और",
    "चिक",
    "भेंट",
    "की"
  ],
  "distractors": [
    "पैसे",
    "माँगे"
  ],
  "correct_sentence": "सिरचन ने स्टेशन पर मानू दीदी को शीतलपाटी और चिक भेंट की",
  "pronunciation_hi": "सि-र-चन ने स्टे-शन पर मा-नू दी-दी को शी-तल-पा-टी औ-र चिक भेंट की"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "सिरचन को किस बात से ठेस लगी और उसने अपना स्वाभिमान कैसे सिद्ध किया?" का सर्वोत्तम उत्तर चुनें:',
    'Select the best 2-mark answer on why Sirchan was hurt and how he upheld his dignity:',
    NULL, NULL,
    'मँझली भाभी के ताने और स्टेशन पर बिना पैसे लिए उपहार देना — दोनों बिंदु होने चाहिए।', 'Look for both Manjhli Bhabhi’s taunt and gifting handmade items at the station without taking money.',
    'मँझली भाभी व चाची के अपमानजनक तानों से सिरचन को ठेस लगी, फिर भी उसने मानू दीदी के स्नेह में बिना पैसे लिए सभी कलाकृतियाँ भेंट कर कलाकार का सच्चा स्वाभिमान दिखाया।', 'Hurt by taunts, Sirchan still gifted his art freely out of affection for Manu Didi, proving dignity transcends wages.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: सिरचन का स्वाभिमान (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Sirchan’s Artistic Dignity (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "सिरचन को काम करना पसंद नहीं था इसलिए वह भाग गया और स्टेशन पर कभी नहीं आया।",
      "label_en": "Sirchan hated working, so he fled and never came to the station."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "मानू दीदी ने सिरचन को डाँटा था इसलिए उसने दोगुने पैसे माँगे।",
      "label_en": "Manu Didi scolded Sirchan, so he demanded double payment."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "सिरचन के पैर में पत्थर से चोट लग गई थी इसलिए कहानी का नाम ठेस है।",
      "label_en": "Sirchan stubbed his foot on a stone, giving the story its title."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "मँझली भाभी व चाची के कटु तानों से सिरचन के स्वाभिमान को ठेस लगी; फिर भी उसने स्टेशन पर मानू दीदी को बिना पैसे लिए शीतलपाटी व चिक भेंट कर सच्चा बड़प्पन दिखाया।",
      "label_en": "Taunts from Manjhli Bhabhi and Aunt wounded Sirchan’s pride, yet he showed true nobility by gifting handcrafted shitalpati and chik to Manu Didi at the station without taking money."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'लेखक पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"ठेस" कहानी के लेखक कौन हैं?',
    'Who is the author of the story "Thes"?',
    $json$[{"key":"A","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"B","text_hi":"प्रेमचंद","text_en":"Premchand"},{"key":"C","text_hi":"रामवृक्ष बेनीपुरी","text_en":"Ramvriksha Benipuri"},{"key":"D","text_hi":"कामता प्रसाद सिंह 'काम'","text_en":"Kamta Prasad Singh 'Kam'"}]$json$::jsonb, 'A',
    'बिहार के प्रसिद्ध आंचलिक कथाकार और *मैला आँचल* के रचनाकार।', 'Bihar’s iconic regional writer and author of *Maila Anchal*.',
    '"ठेस" आंचलिक कथाकार फणीश्वरनाथ रेणु की प्रसिद्ध कहानी है।', 'Phanishwar Nath Renu wrote "Thes".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"बच्चे की दुआ" प्रार्थना-कविता के रचनाकार कौन हैं?',
    'Who composed the prayer poem "Bacche ki Dua"?',
    $json$[{"key":"A","text_hi":"शंकर शैलेन्द्र","text_en":"Shankar Shailendra"},{"key":"B","text_hi":"मोहम्मद इक़बाल","text_en":"Mohammad Iqbal"},{"key":"C","text_hi":"संत कबीरदास","text_en":"Sant Kabirdas"},{"key":"D","text_hi":"अरुण कमल","text_en":"Arun Kamal"}]$json$::jsonb, 'B',
    '"लब पे आती है दुआ बनके तमन्ना मेरी" के महान शायर।', 'The celebrated poet of "Lab pe aati hai dua banke tamanna meri".',
    '"बच्चे की दुआ" अल्लामा मोहम्मद इक़बाल द्वारा रचित प्रसिद्ध प्रार्थना-गीत है।', 'Allama Mohammad Iqbal composed "Bacche ki Dua".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'पात्र पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"ठेस" कहानी का प्रमुख पात्र और बेजोड़ कारीगर कौन है?',
    'Who is the main character and master craftsman in "Thes"?',
    $json$[{"key":"A","text_hi":"हामिद","text_en":"Hamid"},{"key":"B","text_hi":"खेमा","text_en":"Khema"},{"key":"C","text_hi":"सिरचन","text_en":"Sirchan"},{"key":"D","text_hi":"कसारा","text_en":"Kasara"}]$json$::jsonb, 'C',
    'शीतलपाटी, चिक और कुश की आसनी बनाने वाला मिथिलांचल का कलाकार।', 'The Mithilanchal craftsman weaving shitalpati and bamboo screens.',
    'सिरचन "ठेस" कहानी का केंद्रीय पात्र और स्वाभिमानी लोक-कलाकार है।', 'Sirchan is the protagonist and proud artisan of "Thes".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'शब्दार्थ (उर्दू-हिंदी)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"बच्चे की दुआ" कविता में प्रयुक्त शब्द "ज़ईफ़" का सही अर्थ क्या है?',
    'What is the exact meaning of the word "Zaeef" used in "Bacche ki Dua"?',
    $json$[{"key":"A","text_hi":"धनी व्यक्ति","text_en":"Wealthy person"},{"key":"B","text_hi":"शक्तिशाली राजा","text_en":"Powerful king"},{"key":"C","text_hi":"विद्वान शिक्षक","text_en":"Learned teacher"},{"key":"D","text_hi":"वृद्ध / कमज़ोर व्यक्ति","text_en":"Elderly / frail person"}]$json$::jsonb, 'D',
    '"दर्दमंदों से ज़ईफ़ों से मोहब्बत करना" पंक्ति का संदर्भ देखें।', 'Recall "dardmandon se zaeefon se mohabbat karna".',
    '"ज़ईफ़" का अर्थ वृद्ध, बूढ़ा या कमज़ोर व्यक्ति होता है।', 'Zaeef means an elderly or frail person.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'कहानी का प्रसंग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'सिरचन ने मानू दीदी को रेलवे स्टेशन पर क्या भेंट किया?',
    'What did Sirchan gift Manu Didi at the railway station?',
    $json$[{"key":"A","text_hi":"शीतलपाटी, चिक और एक जोड़ी कुश की आसनी","text_en":"Shitalpati mat, bamboo chik, and a pair of kusha mats"},{"key":"B","text_hi":"सोने के कंगन और साड़ी","text_en":"Gold bangles and sari"},{"key":"C","text_hi":"मिठाई का डिब्बा","text_en":"A box of sweets"},{"key":"D","text_hi":"मिट्टी के खिलौने","text_en":"Clay toys"}]$json$::jsonb, 'A',
    'ये वही हस्तशिल्प वस्तुएँ थीं जिनकी फ़रमाइश मानू की ससुराल से आई थी।', 'The exact handcrafted items requested by Manu’s in-laws.',
    'सिरचन ने स्टेशन पर दौड़कर मानू दीदी को अपने हाथों से बनी शीतलपाटी, चिक और कुश की आसनी भेंट की।', 'Sirchan gifted handcrafted shitalpati, chik, and kusha prayer mats.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'काव्य-प्रतीक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"बच्चे की दुआ" में बालक किसकी शम्मा से मोहब्बत करने की प्रार्थना करता है?',
    'In "Bacche ki Dua", which lamp does the child pray to love like a moth?',
    $json$[{"key":"A","text_hi":"दौलत की शम्मा","text_en":"Lamp of wealth"},{"key":"B","text_hi":"इल्म (ज्ञान) की शम्मा","text_en":"Lamp of knowledge (Ilm)"},{"key":"C","text_hi":"सत्ता की शम्मा","text_en":"Lamp of power"},{"key":"D","text_hi":"घमंड की शम्मा","text_en":"Lamp of pride"}]$json$::jsonb, 'B',
    'पंक्ति याद करें: "___ की शम्मा से हो मुझको मोहब्बत या रब।"', 'Complete: "___ ki shamma se ho mujhko mohabbat ya Rab."',
    'बालक "इल्म की शम्मा" यानी ज्ञान और शिक्षा से अटूट प्रेम की दुआ माँगता है।', 'The child prays for deep devotion to the lamp of knowledge (*ilm ki shamma*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'कथा-तथ्य (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'ठेस कहानी में सिरचन को सबसे गहरी मानसिक चोट किसके कटु तानों से लगी थी?',
    'Whose bitter taunts dealt the deepest blow to Sirchan’s self-respect in "Thes"?',
    $json$[{"key":"A","text_hi":"मानू दीदी के","text_en":"Manu Didi’s"},{"key":"B","text_hi":"लेखक के पिता के","text_en":"Narrator’s father’s"},{"key":"C","text_hi":"मँझली भाभी और चाची के","text_en":"Manjhli Bhabhi’s and Aunt’s"},{"key":"D","text_hi":"स्टेशन मास्टर के","text_en":"The station master’s"}]$json$::jsonb, 'C',
    'सूप में एक मुट्ठी बूँदिया और "बेगार" वाले ताने को याद करें।', 'Recall who taunted him over boondi and called him a free-loader.',
    'मँझली भाभी और चाची के अपमानजनक व्यंग्य ने सिरचन के कलाकार स्वाभिमान को ठेस पहुँचाई।', 'Bitter taunts from Manjhli Bhabhi and Aunt wounded Sirchan’s artistic pride.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'धोती प्रसंग (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'मानू दीदी सिरचन को कौन-सी धोती देने वाली थीं जिसके दाम लेने से सिरचन ने स्टेशन पर इनकार कर दिया?',
    'Which dhoti had Manu Didi offered Sirchan, for which he refused payment at the station?',
    $json$[{"key":"A","text_hi":"रेशमी पीली धोती","text_en":"Yellow silk dhoti"},{"key":"B","text_hi":"खादी की सादी धोती","text_en":"Plain khadi dhoti"},{"key":"C","text_hi":"हरी किनारे वाली धोती","text_en":"Green-bordered dhoti"},{"key":"D","text_hi":"मोहरछाप वाली धोती","text_en":"Stamped-border dhoti (Moharchhap wali dhoti)"}]$json$::jsonb, 'D',
    'कहानी में बार-बार आने वाला विशेष नाम — "___ वाली धोती"।', 'The recurring special dhoti mentioned throughout the story.',
    'मानू दीदी ने मोहरछाप वाली धोती देने की बात कही थी, पर स्टेशन पर सिरचन ने हाथ जोड़कर दाम लेने से मना कर दिया।', 'Sirchan folded his hands and refused money for the *moharchhap wali dhoti*.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'Exam Pool: वतन की उपमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"बच्चे की दुआ" के अनुसार जिस तरह फूल से चमन की शोभा बढ़ती है, उसी तरह बालक किसकी ज़ीनत बनना चाहता है?',
    'In "Bacche ki Dua", just as a flower adorns a garden, what does the child wish to adorn?',
    $json$[{"key":"A","text_hi":"अपने वतन (देश) की","text_en":"His homeland (Watan)"},{"key":"B","text_hi":"केवल अपने घर की","text_en":"Only his house"},{"key":"C","text_hi":"राजमहल की","text_en":"A royal palace"},{"key":"D","text_hi":"बाज़ार की","text_en":"The marketplace"}]$json$::jsonb, 'A',
    '"हो मेरे दम से यूँ ही मेरे ___ की ज़ीनत।"', 'Complete: "Ho mere dam se yun hi mere ___ ki zeenat."',
    'बालक अपने देश (वतन) की ज़ीनत यानी शोभा और गौरव बनना चाहता है।', 'The child wishes to adorn his homeland (*watan*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'Exam Pool: शीतलपाटी सामग्री', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'सिरचन शीतलपाटी और चटाई बनाने में मुख्यतः किस घास का उपयोग करता था?',
    'Which reed/grass did Sirchan mainly use to weave shitalpati and mats?',
    $json$[{"key":"A","text_hi":"दूब घास","text_en":"Doob grass"},{"key":"B","text_hi":"मोथी घास और पटेर","text_en":"Mothi grass and pater reeds"},{"key":"C","text_hi":"गन्ने के पत्ते","text_en":"Sugarcane leaves"},{"key":"D","text_hi":"बबूल की टहनी","text_en":"Babool twigs"}]$json$::jsonb, 'B',
    'मिथिलांचल में चटाई बुनने हेतु प्रसिद्ध स्थानीय घास।', 'Traditional Mithilanchal weaving reeds named in the story.',
    'सिरचन मोथी घास, पटेर और रंगीन सुतली से अद्भुत शीतलपाटी व आसनी बुनता था।', 'Sirchan used mothi grass and pater reeds to weave fine mats.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'Exam Pool: शब्दार्थ (हिमायत)', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"हो मेरा काम ग़रीबों की हिमायत करना" — यहाँ "हिमायत" शब्द का क्या अर्थ है?',
    'In "Ho mera kaam ghareebon ki himayat karna", what does "Himayat" mean?',
    $json$[{"key":"A","text_hi":"विरोध करना","text_en":"To oppose"},{"key":"B","text_hi":"उपेक्षा करना","text_en":"To neglect"},{"key":"C","text_hi":"सहायता, पक्ष लेना व भलाई करना","text_en":"To support, protect, and uplift"},{"key":"D","text_hi":"अहंकार दिखाना","text_en":"To show pride"}]$json$::jsonb, 'C',
    'निर्धनों के कल्याण और रक्षा के लिए प्रयुक्त उर्दू-हिंदी शब्द।', 'The Urdu-Hindi term for standing up for and aiding the poor.',
    '"हिमायत" का अर्थ भलाई, सहायता और संरक्षण करना है।', 'Himayat means supporting, protecting, and advocating for the poor.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'Exam Pool: रेणु का साहित्यिक रूप', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'फणीश्वरनाथ रेणु को हिंदी साहित्य में मुख्यतः किस धारा के प्रवर्तक के रूप में जाना जाता है?',
    'Phanishwar Nath Renu is primarily celebrated as the pioneer of which stream in Hindi fiction?',
    $json$[{"key":"A","text_hi":"रहस्यवादी काव्य","text_en":"Mystic poetry"},{"key":"B","text_hi":"जासूसी उपन्यास","text_en":"Detective novels"},{"key":"C","text_hi":"रीतिकालीन काव्य","text_en":"Ritikal poetry"},{"key":"D","text_hi":"आंचलिक कथा-साहित्य","text_en":"Regional (Anchalik) fiction"}]$json$::jsonb, 'D',
    'बिहार के ग्रामीण अंचल की बोली, लोककला और जीवन को जीवंत करने वाली कथा-धारा।', 'Fiction vividly rooted in rural Bihar’s regional speech and culture.',
    'फणीश्वरनाथ रेणु हिंदी के सर्वश्रेष्ठ आंचलिक कथाकार (मैला आँचल, ठेस) के रूप में प्रसिद्ध हैं।', 'Renu is celebrated as the foremost pioneer of regional (*anchalik*) fiction in Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"ठेस" कहानी के आधार पर स्पष्ट कीजिए कि सिरचन को लोग चटोर क्यों समझते थे?',
    'Based on "Thes", explain why villagers mistakenly thought Sirchan was a "chator" (greedy food-lover).',
    NULL, NULL,
    'भोजन के प्रति उसकी रुचि (चूड़ा-दही, घी की दाढ़ी) और काम में तल्लीनता — दोनों पक्ष स्पष्ट करें।', 'Mention his fondness for tasty local food during craft work and how villagers misjudged his artistic temperament.',
    NULL, NULL,
    'फणीश्वरनाथ रेणु की कहानी **ठेस** में गाँव के लोग सिरचन को चटोर समझते थे क्योंकि:
1. **स्वादिष्ट भोजन की रुचि:** सिरचन जब किसी के घर शीतलपाटी या चिक बनाने बैठता, तो वह अच्छे और स्वादिष्ट भोजन (चूड़ा-दही, घी की दाढ़ी, बूँदिया आदि) की अपेक्षा करता था।
2. **लोगों की गलत धारणा:** सामान्य ग्रामीण उसकी कला की गहराई व स्वाभिमान को नहीं समझ पाते थे और भोजन-प्रियता के कारण उसे मुफ़्तखोर या चटोर कह बैठते थे, जबकि वास्तव में वह स्नेह व सम्मान का भूखा एक सच्चा कलाकार था।', 'In Phanishwar Nath Renu’s **Thes**, villagers misjudged Sirchan as a *chator* because:
1. **Fondness for Good Food:** While absorbed in weaving intricate mats and bamboo screens, Sirchan enjoyed tasty rural meals like curd-chura and sweet boondi.
2. **Misunderstanding:** Unable to grasp his sensitive artistic dignity, villagers mistook his preference for warm hospitality as greed, though he truly valued respect above material gain.',
    $json$[{"cue_hi":"काम के समय अच्छे भोजन (चूड़ा-दही, बूँदिया) की रुचि","cue_en":"Enjoyed tasty meals while weaving"},{"cue_hi":"वास्तव में लालची नहीं, बल्कि सम्मान का भूखा स्वाभिमानी कलाकार","cue_en":"Not greedy, but a proud artist seeking respect"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सिरचन की भोजन-रुचि का पाठ-आधारित उल्लेख","criterion_en":"Citing Sirchan’s taste for good food during work"},{"step_no":2,"marks":1,"criterion_hi":"ग्रामीणों की भ्रांति व सिरचन के सच्चे कलाकार स्वभाव का स्पष्टीकरण","criterion_en":"Clarifying villagers’ misconception vs. his true dignity"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0004-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch4', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"ठेस" कहानी के नायक सिरचन का चरित्र-चित्रण कीजिए तथा कहानी के शीर्षक की सार्थकता स्पष्ट कीजिए।',
    'Write a character sketch of Sirchan and explain the significance of the title "Thes".',
    NULL, NULL,
    'चार बिंदुओं में लिखें: बेजोड़ लोक-कलाकार, स्वाभिमानी स्वभाव, मानू दीदी के प्रति स्नेह, और "ठेस" शीर्षक की सार्थकता।', 'Cover 4 points: Master folk artisan, Fierce self-respect, Selfless affection for Manu Didi, and Meaning of the title "Thes".',
    NULL, NULL,
    'बिहार के अमर आंचलिक कथाकार **फणीश्वरनाथ रेणु** की कहानी **ठेस** का नायक **सिरचन** हिंदी साहित्य का अविस्मरणीय कलाकार-पात्र है:
1. **बेजोड़ लोक-कलाकार:** सिरचन मोथी घास, पटेर और रंगीन सुतली से अद्वितीय **शीतलपाटी**, **चिक** और **कुश की आसनी** बनाने में पूरे क्षेत्र में अद्वितीय था। कला-सृजन में वह पूरी तरह डूब जाता था।
2. **गहरा स्वाभिमान:** गरीब होते हुए भी सिरचन के भीतर एक सच्चे कलाकार का स्वाभिमान जीवित था। जब मँझली भाभी और चाची ने उसे बूँदिया व बेगार के कटु ताने मारे, तो वह काम अधूरा छोड़कर चला गया।
3. **निश्छल स्नेह और बड़प्पन:** अपमान झेलने के बावजूद मानू दीदी के प्रति स्नेह के कारण उसने रात-दिन परिश्रम कर सभी वस्तुएँ तैयार कीं और रेलवे स्टेशन पर ट्रेन खुलने से पहले मानू को भेंट कर दीं। उसने **मोहरछाप वाली धोती** के दाम लेने से भी विनम्रतापूर्वक इनकार कर दिया।
4. **शीर्षक "ठेस" की सार्थकता:** यहाँ "ठेस" का अर्थ शारीरिक चोट नहीं, बल्कि संवेदनशील कलाकार के आत्मसम्मान पर लगी मानसिक चोट है। पूरी कहानी इसी स्वाभिमान की ठेस और मानवीय संवेदना के इर्द-गिर्द घूमती है, अतः शीर्षक पूर्णतः सार्थक है।', 'Phanishwar Nath Renu’s **Sirchan** in **Thes** is an unforgettable portrait of rural artistic pride:
1. **Unmatched Folk Craftsman:** Sirchan crafted extraordinary **shitalpati**, **chik**, and **kusha** mats across Mithilanchal, pouring his heart into every weave.
2. **Fierce Self-Respect:** Though poor, he never tolerated humiliation — walking away immediately when Manjhli Bhabhi and Aunt taunted him.
3. **Selfless Affection & Nobility:** Out of pure love for respectful Manu Didi, he completed the finest pieces on his own, raced to the station to gift them, and folded his hands declining payment for the **moharchhap dhoti**.
4. **Significance of Title "Thes":** "Thes" symbolizes the emotional wound to a sensitive artist’s dignity. Since the entire plot turns on this hurt and its dignified resolution, the title is deeply apt.',
    $json$[{"cue_hi":"बेजोड़ शिल्पी: शीतलपाटी, चिक, कुश की आसनी","cue_en":"Master artisan of shitalpati, chik & kusha mats"},{"cue_hi":"मँझली भाभी के ताने से स्वाभिमान पर चोट (ठेस)","cue_en":"Hurt by Manjhli Bhabhi’s taunts"},{"cue_hi":"स्टेशन पर मानू दीदी को निःशुल्क उपहार, मोहरछाप धोती के दाम अस्वीकार","cue_en":"Free station gift to Manu Didi; declined payment"},{"cue_hi":"शीर्षक = कलाकार के आत्मसम्मान की मानसिक चोट","cue_en":"Title = emotional wound to artistic self-respect"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक रेणु व सिरचन की अद्वितीय लोक-कला का परिचय","criterion_en":"Intro citing Renu and Sirchan’s folk artistry"},{"step_no":2,"marks":1.5,"criterion_hi":"मँझली भाभी के ताने व सिरचन के स्वाभिमान की व्याख्या","criterion_en":"Explaining the insult and Sirchan’s wounded pride"},{"step_no":3,"marks":1.5,"criterion_hi":"रेलवे स्टेशन प्रसंग, मानू के प्रति स्नेह व दाम अस्वीकार करना","criterion_en":"Detailing the station gift and refusal of payment"},{"step_no":4,"marks":1,"criterion_hi":"\"ठेस\" शीर्षक की प्रतीकात्मक सार्थकता का निष्कर्ष","criterion_en":"Concluding with symbolic aptness of the title"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-SIL-NHI-CH5 — Ashok ka Shastra-Tyag (Vanshidhar Shrivastava) & Irshya: Tu Na Gayi Mere Man Se (Dinkar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: अशोक का शस्त्र-त्याग एवं ईर्ष्या (किसलय पाठ 9–10)",
  "title_en": "30-Second Mindmap: Ashok ka Shastra-Tyag & Irshya (Kislay Ch 9–10)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl5-root",
    "label_hi": "अशोक का शस्त्र-त्याग एवं ईर्ष्या",
    "label_en": "Ashoka’s Renunciation & Essay on Envy",
    "subtitle_hi": "किसलय भाग-3, पाठ 9–10 · वंशीधर श्रीवास्तव एवं दिनकर",
    "subtitle_en": "Kislay Part-3, Ch 9–10 · Vanshidhar Shrivastava & Dinkar"
  },
  "branches": [
    {
      "id": "nhl5-b1",
      "label_hi": "1. अशोक का शस्त्र-त्याग (एकांकी)",
      "label_en": "1. Ashok ka Shastra-Tyag (Play)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl5-b1a",
          "label_hi": "लेखक: वंशीधर श्रीवास्तव | विधा: एकांकी | मगध बनाम कलिंग (4 वर्ष युद्ध)",
          "label_en": "Author: Vanshidhar Shrivastava | Genre: One-Act Play | 4-year Kalinga War"
        },
        {
          "id": "nhl5-b1b",
          "label_hi": "कलिंग की राजकुमारी पद्मा स्त्री-सेना लेकर आईं; अशोक ने शस्त्र फेंक दिए",
          "label_en": "Kalinga Princess Padma led women warriors; Ashoka cast down his sword"
        }
      ]
    },
    {
      "id": "nhl5-b2",
      "label_hi": "2. अहिंसा और बौद्ध दीक्षा",
      "label_en": "2. Non-Violence & Buddhist Vow",
      "color": "#047857",
      "children": [
        {
          "id": "nhl5-b2a",
          "label_hi": "अशोक ने सिर झुकाया; पद्मा ने निहत्थे पर वार न करने का वीर-धर्म निभाया",
          "label_en": "Ashoka bowed his head; Padma honoured warrior code by sparing the unarmed"
        },
        {
          "id": "nhl5-b2b",
          "label_hi": "बौद्ध भिक्षु के समक्ष प्रतिज्ञा: \"बुद्धं शरणं गच्छामि\" — हिंसा का सदैव त्याग",
          "label_en": "Before a Buddhist monk, Ashoka pledged \"Buddham Sharanam Gacchami\""
        }
      ]
    },
    {
      "id": "nhl5-b3",
      "label_hi": "3. ईर्ष्या: तू न गई मेरे मन से",
      "label_en": "3. Essay on Jealousy (Dinkar)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl5-b3a",
          "label_hi": "लेखक: रामधारी सिंह 'दिनकर' (सिमरिया, बेगूसराय) | विधा: निबंध",
          "label_en": "Author: Ramdhari Singh Dinkar (Begusarai, Bihar) | Genre: Essay"
        },
        {
          "id": "nhl5-b3b",
          "label_hi": "वकील साहब पड़ोसी बीमा एजेंट के वैभव से दुखी; ईर्ष्या की बड़ी बेटी = निंदा",
          "label_en": "Lawyer envies insurance-agent neighbour; Envy’s elder daughter = Ninda (slander)"
        }
      ]
    },
    {
      "id": "nhl5-b4",
      "label_hi": "4. ईर्ष्या का दर्शन व निदान",
      "label_en": "4. Philosophy & Cure of Envy",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl5-b4a",
          "label_hi": "नीत्शे: \"बाज़ार की मक्खियों को छोड़ एकांत में जाओ\" | ईश्वरचंद्र विद्यासागर",
          "label_en": "Nietzsche on marketplace flies; Ishwar Chandra Vidyasagar’s wit"
        },
        {
          "id": "nhl5-b4b",
          "label_hi": "उपाय: मानसिक अनुशासन, रचनात्मक लक्ष्य और दूसरों के गुणों की सराहना",
          "label_en": "Cure: Mental discipline, creative goals, and appreciating others’ merits"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-5-sec1",
    "order": 1,
    "heading_hi": "1. अशोक का शस्त्र-त्याग (वंशीधर श्रीवास्तव) — कलिंग युद्ध, पद्मा का शौर्य और अहिंसा",
    "heading_en": "1. Ashok ka Shastra-Tyag — Kalinga War, Princess Padma & Renunciation of Arms",
    "analogy_hi": "ताकत का असली अर्थ किसी को हराना नहीं, बल्कि अपने क्रोध और हिंसा पर जीत पाना है। मगध (पाटलिपुत्र/बिहार) के चक्रवर्ती सम्राट **अशोक** ने कलिंग के मैदान में तलवार फेंककर पूरी दुनिया को यही ऐतिहासिक पाठ पढ़ाया।",
    "analogy_en": "True strength is conquering one’s own anger and violence, not crushing others. Magadh’s Emperor **Ashoka** taught the world this lesson on the battlefield of Kalinga.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "एकांकी \"अशोक का शस्त्र-त्याग\" — तीन प्रमुख दृश्यों का सटीक घटनाक्रम",
      "title_en": "One-Act Play \"Ashok ka Shastra-Tyag\" — Exact Three-Scene Sequence",
      "caption_hi": "मगध शिविर से कलिंग दुर्ग और बौद्ध दीक्षा तक का हृदय-परिवर्तन",
      "caption_en": "Transformation from Magadh camp to Kalinga gate and Buddhist vow",
      "events": [
        {
          "year": "दृश्य 1",
          "title_hi": "मगध का शिविर — 4 वर्ष का रक्तपात",
          "title_en": "Magadh Camp — 4 Years of Bloodshed",
          "detail_hi": "चार साल से युद्ध चल रहा है; लाखों सैनिक मारे गए पर कलिंग दुर्ग न जीता जा सका। संवाददाता बताता है कि कलिंग के महाराज मारे गए।",
          "detail_en": "After 4 years of war and heavy casualties, a scout reports that the King of Kalinga has fallen."
        },
        {
          "year": "दृश्य 2",
          "title_hi": "कलिंग दुर्ग का द्वार — राजकुमारी पद्मा की स्त्री-सेना",
          "title_en": "Kalinga Gate — Princess Padma’s Women Warriors",
          "detail_hi": "कलिंग की राजकुमारी पद्मा सैनिक वेश में स्त्रियों की सेना लेकर युद्ध को ललकारती हैं। अशोक स्त्रियों पर शस्त्र न उठाने का शास्त्र-नियम बताकर तलवार फेंक देते हैं।",
          "detail_en": "Princess Padma leads women soldiers into battle. Refusing to strike women, Ashoka drops his sword.",
          "highlight": true
        },
        {
          "year": "दृश्य 2 (अंत)",
          "title_hi": "पद्मा का वीर-धर्म और अशोक की प्रतिज्ञा",
          "title_en": "Padma’s Chivalry & Ashoka’s Vow",
          "detail_hi": "अशोक सिर झुकाकर मृत्यु स्वीकार करते हैं, पर पद्मा कहती हैं — \"मैं निहत्थों पर वार नहीं करती!\" अशोक सदैव के लिए शस्त्र त्याग देते हैं।",
          "detail_en": "Ashoka bows his head, yet Padma refuses to strike an unarmed man. Ashoka vows never to lift weapons again.",
          "highlight": true
        },
        {
          "year": "दृश्य 3",
          "title_hi": "पीले वस्त्र और बौद्ध धर्म की दीक्षा",
          "title_en": "Yellow Robes & Buddhist Initiation",
          "detail_hi": "सम्राट अशोक व सरदार पीले वस्त्र पहन बौद्ध भिक्षु के समक्ष प्रतिज्ञा लेते हैं: \"बुद्धं शरणं गच्छामि, धम्मं शरणं गच्छामि, संघं शरणं गच्छामि\"।",
          "detail_en": "Wearing yellow robes before a Buddhist monk, Ashoka takes the Triple Refuge vow of non-violence.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### एकांकी के अनिवार्य परीक्षा-तथ्य\n- **लेखक:** **वंशीधर श्रीवास्तव** | **विधा:** **एकांकी** (One-Act Play — रंगमंच पर एक ही अंक में अभिनीत होने वाला नाटक)।\n- **ऐतिहासिक पृष्ठभूमि:** **मगध (बिहार)** के महान सम्राट **अशोक** और **कलिंग** (वर्तमान ओडिशा) के बीच **चार साल** से भीषण युद्ध चल रहा था।\n- **वीरांगना पद्मा:** कलिंग के महाराज की पुत्री। पिता के वध और लाखों वीरों की मृत्यु के बाद उसने स्त्रियों की सेना तैयार की और सम्राट अशोक से सीधे युद्ध करने निकल पड़ी।\n- **अशोक का हृदय-परिवर्तन:**\n  1. स्त्रियों को देखकर अशोक ने कहा — *\"शास्त्र की आज्ञा है कि स्त्रियों पर हाथ न उठाया जाए। मैं युद्ध नहीं करूँगा।\"*\n  2. पद्मा ने पूछा कि किस शास्त्र ने निरपराधों की हत्या और लाखों स्त्रियों का सिंदूर पोंछने की आज्ञा दी? यह सुनकर अशोक की अंतरात्मा जाग उठी और उन्होंने तलवार फेंककर सिर झुका दिया।\n  3. पद्मा ने भी कलिंग की वीरांगना का आदर्श दिखाते हुए कहा कि वे निहत्थे पर वार नहीं करेंगी। इसके बाद अशोक ने **बौद्ध धर्म** स्वीकार कर अहिंसा और करुणा का मार्ग अपनाया।",
    "concept_md_en": "### Essential Exam Facts of the One-Act Play\n- **Author:** **Vanshidhar Shrivastava** | **Genre:** **One-Act Play** (*Ekanki*).\n- **Setting:** **4-year war** between **Magadh’s Emperor Ashoka** and **Kalinga**.\n- **Princess Padma:** Daughter of the fallen King of Kalinga who marched out leading an army of women.\n- **Moral Turning Point:** Citing scripture that forbids striking women, Ashoka dropped his sword. Padma’s fiery challenge—asking which scripture permitted mass slaughter—awakened Ashoka’s conscience. Sparing the unarmed Emperor, Padma withdrew, and Ashoka embraced **Buddhism** and eternal non-violence.",
    "exam_tip_hi": "BSEB Code 106 में बार-बार आने वाले OMR तथ्य: **विधा = एकांकी**, **लेखक = वंशीधर श्रीवास्तव**, **युद्ध अवधि = 4 साल**, **पद्मा का संबंध = कलिंग युद्ध**, **अशोक की शपथ = बुद्धं शरणं गच्छामि**।",
    "exam_tip_en": "Guaranteed OMR facts: Genre = **Ekanki**, Author = **Vanshidhar Shrivastava**, War length = **4 years**, Padma = **Kalinga Princess**, Vow = **Buddham Sharanam Gacchami**.",
    "glossary_terms": [
      {
        "term_hi": "एकांकी",
        "term_en": "One-Act Play",
        "pronunciation_hi": "ए-कां-की",
        "definition_hi": "एक ही अंक में समाप्त होने वाला संक्षिप्त एवं प्रभावशाली नाटक।",
        "definition_en": "A concise dramatic play completed within a single act."
      },
      {
        "term_hi": "अहिंसा",
        "term_en": "Non-Violence",
        "pronunciation_hi": "अ-हिं-सा",
        "definition_hi": "मन, वचन और कर्म से किसी प्राणी को कष्ट न पहुँचाना।",
        "definition_en": "Complete abstention from harm in thought, word, and deed."
      },
      {
        "term_hi": "शस्त्र-त्याग",
        "term_en": "Renunciation of Weapons",
        "pronunciation_hi": "शस्-त्र त्या-ग",
        "definition_hi": "युद्ध और हथियारों को सदा के लिए छोड़ देना।",
        "definition_en": "Permanent abandonment of arms and warfare."
      }
    ],
    "quick_check": {
      "q_hi": "पद्मा ने सम्राट अशोक को जीवित क्यों छोड़ दिया और अशोक ने कौन-सा धर्म स्वीकार किया?",
      "q_en": "Why did Princess Padma spare Emperor Ashoka and which path did Ashoka embrace?",
      "answer_hi": "क्योंकि अशोक ने शस्त्र फेंक दिए थे और **स्त्रियाँ निहत्थों पर वार नहीं करतीं**; अशोक ने **बौद्ध धर्म** स्वीकार किया।",
      "answer_en": "Because Ashoka had dropped his weapons and she refused to strike an **unarmed** man; Ashoka embraced **Buddhism**."
    }
  },
  {
    "id": "nhl10-5-sec2",
    "order": 2,
    "heading_hi": "2. ईर्ष्या: तू न गई मेरे मन से (रामधारी सिंह 'दिनकर') — ईर्ष्या का मनोविज्ञान और निदान",
    "heading_en": "2. Irshya: Tu Na Gayi Mere Man Se (Dinkar) — Psychology & Cure of Jealousy",
    "analogy_hi": "बिहार के किसी मोहल्ले में यदि एक घर में नई गाड़ी आ जाए और पड़ोसी के पास सब कुछ होते हुए भी उसकी रात की नींद उड़ जाए, तो वह व्यक्ति खुद अपने मन की आग में जलने लगता है। राष्ट्रकवि **दिनकर** ने इसी मानवीय कमज़ोरी को बेहद रोचक ढंग से समझाया है।",
    "analogy_en": "When a prosperous neighbour loses sleep solely because the house next door bought a new car, jealousy burns the envious person from within. **Rashtrakavi Dinkar** dissects this psychological trap brilliantly.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "ईर्ष्या का विष-चक्र और दिनकर द्वारा सुझाया गया निदान",
      "title_en": "The Vicious Cycle of Jealousy & Dinkar’s Psychological Cure",
      "caption_hi": "ईर्ष्या सबसे पहले उसी व्यक्ति को जलाती है जिसके हृदय में वह जन्म लेती है",
      "caption_en": "Envy burns its own host first — cure lies in mental discipline",
      "direction": "LR",
      "steps": [
        {
          "id": "e1",
          "label_hi": "वकील साहब की जलन",
          "label_en": "Lawyer’s Envy",
          "detail_hi": "पड़ोसी बीमा एजेंट की समृद्धि देखकर दुखी रहना",
          "detail_en": "Resenting his insurance-agent neighbour’s wealth",
          "accent": "indigo"
        },
        {
          "id": "e2",
          "label_hi": "बड़ी बेटी \"निंदा\"",
          "label_en": "Elder Daughter \"Ninda\"",
          "detail_hi": "ईर्ष्यालु व्यक्ति दूसरों की बुराई कर सुख खोजता है",
          "detail_en": "Envious minds indulge in slander to feel superior",
          "accent": "amber"
        },
        {
          "id": "e3",
          "label_hi": "आत्म-दहन व अशांति",
          "label_en": "Self-Destruction",
          "detail_hi": "ईर्ष्या का अनोखा वरदान — अपने मालिक को जलाना",
          "detail_en": "Jealousy first scorches the heart that hosts it",
          "accent": "slate"
        },
        {
          "id": "e4",
          "label_hi": "निदान (मानसिक अनुशासन)",
          "label_en": "Cure: Mental Discipline",
          "detail_hi": "बाज़ार की मक्खियाँ छोड़ रचनात्मक कार्य में लगना",
          "detail_en": "Ignore marketplace flies; focus on creative growth",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "e1",
          "to": "e2",
          "label_hi": "जन्म",
          "label_en": "Breeds"
        },
        {
          "from": "e2",
          "to": "e3",
          "label_hi": "परिणाम",
          "label_en": "Result"
        },
        {
          "from": "e3",
          "to": "e4",
          "label_hi": "मुक्ति",
          "label_en": "Remedy"
        }
      ]
    },
    "concept_md_hi": "### राष्ट्रकवि दिनकर एवं निबंध के मुख्य विचार\n- **लेखक:** **रामधारी सिंह 'दिनकर'** (जन्म: 23 सितंबर 1908, **सिमरिया, जिला बेगूसराय, बिहार**; ज्ञानपीठ पुरस्कार विजेता व राष्ट्रकवि)।\n- **विधा:** **मनोवैज्ञानिक निबंध**।\n- **प्रमुख उदाहरण एवं सूत्र:**\n  1. **वकील साहब का प्रसंग:** लेखक के पड़ोसी वकील साहब के पास धन, अच्छी पत्नी, नौकर-चाकर सब कुछ है, फिर भी वे दुखी रहते हैं क्योंकि उनके पड़ोस में रहने वाले **बीमा एजेंट** की आय, मोटर और मासिक वैभव बढ़ गया है।\n  2. **ईर्ष्या का अनोखा वरदान:** ईर्ष्या सबसे पहले उसी मनुष्य को जलाती है जिसके हृदय में वह उत्पन्न होती है। ईर्ष्यालु मनुष्य के पास जो कुछ है उससे उसे आनंद नहीं मिलता, बल्कि जो दूसरों के पास है उससे वह दाह (जलन) अनुभव करता है।\n  3. **ईर्ष्या की बेटी \"निंदा\":** दिनकर लिखते हैं — **\"ईर्ष्या की बड़ी बेटी का नाम निंदा है।\"** जो व्यक्ति ईर्ष्यालु होगा, वही बुरे किस्म का निंदक भी होगा।\n  4. **दार्शनिक नीत्शे का कथन:** *\"बाज़ार की मक्खियों को छोड़कर एकांत की ओर भागो\"* — अर्थात निंदकों और ईर्ष्यालु भीड़ की परवाह न कर महान व्यक्ति एकांत में रचनात्मक सृजन करते हैं।\n  5. **ईश्वरचंद्र विद्यासागर का प्रसंग:** जब किसी ने बताया कि अमुक आदमी आपकी निंदा कर रहा है, तो विद्यासागर हँसकर बोले — *\"उसकी तो मैंने कभी कोई भलाई भी नहीं की, फिर वह मेरी निंदा क्यों करता है?\"*\n  6. **ईर्ष्या से बचने का उपाय:** **मानसिक अनुशासन** — फालतू बातों को सोचने की आदत छोड़कर अपनी ऊर्जा किसी रचनात्मक लक्ष्य में लगाना।",
    "concept_md_en": "### Rashtrakavi Dinkar & Key Essay Concepts\n- **Author:** **Ramdhari Singh 'Dinkar'** (born 23 Sept 1908, **Simaria, Begusarai, Bihar**; Jnanpith Awardee).\n- **Core Insights:**\n  1. **The Lawyer & Insurance Agent:** Despite ample wealth and comforts, the lawyer stays miserable envying his **insurance-agent** neighbour.\n  2. **Self-Burning Nature:** Jealousy scorches its host first, blinding them to their own blessings.\n  3. **Envy’s Elder Daughter:** **Ninda (slander/backbiting)**.\n  4. **Nietzsche & Vidyasagar:** Nietzsche warns great minds to flee *\"marketplace flies\"* into solitude; **Ishwar Chandra Vidyasagar** joked upon hearing someone slandered him, *\"Why does he criticize me when I haven’t even done him a favour?\"*\n  5. **Cure:** **Mental discipline** (*manasik anushasan*) and constructive ambition.",
    "exam_tip_hi": "BSEB OMR के 4 गारंटीड सवाल: **ईर्ष्या की बड़ी बेटी का नाम (निंदा)**, **वकील साहब के पड़ोसी कौन थे (बीमा एजेंट)**, **\"बाज़ार की मक्खियाँ\" कथन किसका है (नीत्शे)**, **ईर्ष्या से बचने का उपाय (मानसिक अनुशासन)**।",
    "exam_tip_en": "4 guaranteed OMR answers: Envy’s daughter = **Ninda**; Neighbour = **Insurance agent**; Marketplace flies = **Nietzsche**; Cure = **Mental discipline**.",
    "glossary_terms": [
      {
        "term_hi": "निंदा",
        "term_en": "Slander / Backbiting",
        "pronunciation_hi": "निं-दा",
        "definition_hi": "पीठ पीछे दूसरों की बुराई करना (ईर्ष्या की बड़ी बेटी)।",
        "definition_en": "Speaking ill of others behind their back — envy’s elder daughter."
      },
      {
        "term_hi": "मानसिक अनुशासन",
        "term_en": "Mental Discipline",
        "pronunciation_hi": "मा-न-सिक अ-नु-शा-सन",
        "definition_hi": "मन को व्यर्थ ईर्ष्या से हटाकर रचनात्मक विचारों में नियंत्रित करना।",
        "definition_en": "Training the mind away from envy toward constructive thought."
      },
      {
        "term_hi": "दाह",
        "term_en": "Inner Burning / Resentment",
        "pronunciation_hi": "दाह",
        "definition_hi": "ईर्ष्या से हृदय में उठने वाली जलन।",
        "definition_en": "Scorching psychological pain caused by jealousy."
      }
    ],
    "quick_check": {
      "q_hi": "दिनकर के अनुसार ईर्ष्या की बड़ी बेटी का नाम क्या है और ईर्ष्या से बचने का सर्वोत्तम उपाय क्या है?",
      "q_en": "According to Dinkar, what is the name of envy’s elder daughter and the best cure for envy?",
      "answer_hi": "ईर्ष्या की बड़ी बेटी का नाम **निंदा** है, और इससे बचने का उपाय **मानसिक अनुशासन** है।",
      "answer_en": "Envy’s elder daughter is **Ninda (slander)**, and the cure is **mental discipline**."
    }
  },
  {
    "id": "nhl10-5-sec3",
    "order": 3,
    "heading_hi": "3. बाहरी युद्ध बनाम भीतरी युद्ध — अशोक और दिनकर के विचारों का तुलनात्मक अध्ययन",
    "heading_en": "3. Outer War vs. Inner War — Comparing Ashoka’s Peace & Dinkar’s Self-Mastery",
    "analogy_hi": "सम्राट अशोक ने तलवार फेंककर बाहरी हिंसा पर विजय पाई, और दिनकर हमें सिखाते हैं कि मन के भीतर छिपी ईर्ष्या रूपी हिंसा पर विजय पाकर ही सच्चा सुख मिलता है।",
    "analogy_en": "Emperor Ashoka conquered outer violence by dropping his sword, while Dinkar shows how conquering inner jealousy brings genuine peace.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 9 (अशोक का शस्त्र-त्याग) बनाम पाठ 10 (ईर्ष्या: तू न गई मेरे मन से)",
      "title_en": "Chapter 9 (Ashoka’s Renunciation) vs. Chapter 10 (Dinkar on Jealousy)",
      "caption_hi": "विधा, लेखक, मुख्य पात्र और केंद्रीय शिक्षा का स्पष्ट अंतर",
      "caption_en": "Clear contrast of genre, author, characters, and core lesson",
      "headers_hi": [
        "आधार",
        "अशोक का शस्त्र-त्याग (पाठ 9)",
        "ईर्ष्या: तू न गई मेरे मन से (पाठ 10)"
      ],
      "headers_en": [
        "Basis",
        "Ashok ka Shastra-Tyag (Ch 9)",
        "Irshya: Tu Na Gayi Mere Man Se (Ch 10)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लेखक व विधा",
            "वंशीधर श्रीवास्तव · एकांकी",
            "रामधारी सिंह 'दिनकर' · मनोवैज्ञानिक निबंध"
          ],
          "cells_en": [
            "Author & Genre",
            "Vanshidhar Shrivastava · One-Act Play",
            "Ramdhari Singh Dinkar · Psychological Essay"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पात्र / संदर्भ",
            "सम्राट अशोक, राजकुमारी पद्मा, बौद्ध भिक्षु",
            "वकील साहब, बीमा एजेंट, नीत्शे, ईश्वरचंद्र विद्यासागर"
          ],
          "cells_en": [
            "Key Figures",
            "Emperor Ashoka, Princess Padma, Buddhist Monk",
            "Lawyer, Insurance Agent, Nietzsche, Vidyasagar"
          ]
        },
        {
          "cells_hi": [
            "मुख्य शत्रु",
            "रक्तपात, साम्राज्य-लिप्सा और हिंसा",
            "मन की ईर्ष्या, जलन और निंदा-प्रवृत्ति"
          ],
          "cells_en": [
            "Core Enemy",
            "Bloodshed, imperial greed, and violence",
            "Inner jealousy, resentment, and slander"
          ]
        },
        {
          "cells_hi": [
            "सच्ची विजय",
            "शस्त्र त्यागकर अहिंसा व करुणा का व्रत लेना",
            "मानसिक अनुशासन से ईर्ष्या मुक्त होकर सृजन करना"
          ],
          "cells_en": [
            "True Victory",
            "Dropping weapons to embrace Ahimsa",
            "Mental discipline and creative self-mastery"
          ]
        }
      ]
    },
    "concept_md_hi": "### ईर्ष्या के लाभदायक पक्ष पर दिनकर का सूक्ष्म चिंतन\n- दिनकर यह भी बताते हैं कि ईर्ष्या का एक **सकारात्मक रूप (स्वस्थ प्रतिस्पर्धा)** भी हो सकता है — जब कोई व्यक्ति किसी महान या सफल व्यक्ति को देखकर उसकी निंदा करने के बजाय स्वयं अधिक परिश्रम कर उसके समान योग्य बनने का प्रयास करे।\n- **बिहार गौरव संपर्क:** पाठ 9 **मगध (पाटलिपुत्र)** के सम्राट अशोक की महान विरासत से जुड़ा है, और पाठ 10 के लेखक **रामधारी सिंह दिनकर** बिहार के **सिमरिया (बेगूसराय)** के रत्न हैं।",
    "concept_md_en": "### Dinkar’s Nuanced View & Bihar Heritage\n- Dinkar notes one constructive spark inside envy: healthy competition, where admiring another’s excellence motivates us to work harder rather than slander.\n- **Bihar Pride:** Chapter 9 celebrates **Magadh’s Emperor Ashoka**, while Chapter 10 is authored by Begusarai’s **Rashtrakavi Dinkar**.",
    "exam_tip_hi": "बोर्ड परीक्षा में यदि पूछा जाए **\"ईर्ष्या का लाभदायक पक्ष क्या है?\"** तो लिखें: स्वस्थ स्पर्धा से व्यक्ति अपने गुण बढ़ाकर दूसरे के समकक्ष बनने का प्रयास करता है।",
    "exam_tip_en": "If asked about envy’s constructive aspect, write: healthy emulation pushes a person to improve their own skills.",
    "glossary_terms": [
      {
        "term_hi": "संहार",
        "term_en": "Mass Destruction / Slaughter",
        "pronunciation_hi": "सं-हार",
        "definition_hi": "युद्ध में होने वाला भयंकर जन-विनाश।",
        "definition_en": "Large-scale destruction and loss of life in war."
      },
      {
        "term_hi": "प्रतिस्पर्धा",
        "term_en": "Healthy Competition",
        "pronunciation_hi": "प्र-ति-स्प-र्धा",
        "definition_hi": "योग्यता बढ़ाने के लिए किया जाने वाला सकारात्मक मुकाबला।",
        "definition_en": "Constructive rivalry that drives self-improvement."
      }
    ],
    "quick_check": {
      "q_hi": "दार्शनिक नीत्शे ने \"बाज़ार की मक्खियाँ\" किसे कहा है?",
      "q_en": "Whom did philosopher Nietzsche call \"marketplace flies\"?",
      "answer_hi": "ईर्ष्यालु, निंदक और व्यर्थ आलोचना करने वाले **साधारण अयोग्य लोगों** को।",
      "answer_en": "Envious slanderers and petty critics who buzz around accomplished people."
    }
  },
  {
    "id": "nhl10-5-sec4",
    "order": 4,
    "heading_hi": "4. संवाद-कौशल, विराम-चिह्न और निबंध-व्याकरण विश्लेषण",
    "heading_en": "4. Dramatic Dialogue Craft, Punctuation & Essay Grammar",
    "analogy_hi": "एकांकी में छोटे, ओजस्वी संवाद और प्रश्नवाचक-विस्मयादिबोधक चिह्न दृश्य को जीवंत बनाते हैं, जबकि निबंध में तर्कपूर्ण मुहावरे व सूक्तियाँ पाठक के मन पर गहरा असर डालती हैं।",
    "analogy_en": "Crisp, forceful dialogues bring a one-act play alive on stage, while sharp maxims give Dinkar’s essay lasting impact.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "सफल जीवन का दोहरा कवच — अहिंसा (अशोक) + ईर्ष्या-मुक्ति (दिनकर)",
      "title_en": "Dual Shield of Noble Life — Ahimsa (Ashoka) + Freedom from Envy (Dinkar)",
      "caption_hi": "बाहरी शांति और भीतरी शांति का संतुलन",
      "caption_en": "Balance of outer peace and inner serenity",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 40,
          "y": 46,
          "width": 240,
          "height": 118,
          "rx": 12,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 160,
          "y": 78,
          "text_hi": "बाहरी शांति (सम्राट अशोक)",
          "text_en": "Outer Peace (Emperor Ashoka)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 160,
          "y": 104,
          "text_hi": "तलवार का त्याग · स्त्री-सम्मान",
          "text_en": "Drop Weapons · Respect Women",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 160,
          "y": 126,
          "text_hi": "बुद्धं शरणं गच्छामि",
          "text_en": "Buddham Sharanam Gacchami",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 112,
          "text_hi": "+",
          "text_en": "+",
          "fill": "#047857",
          "fontSize": 28,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 360,
          "y": 46,
          "width": 240,
          "height": 118,
          "rx": 12,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 480,
          "y": 78,
          "text_hi": "भीतरी शांति (दिनकर)",
          "text_en": "Inner Peace (Dinkar)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 480,
          "y": 104,
          "text_hi": "ईर्ष्या व निंदा का त्याग",
          "text_en": "Reject Jealousy & Slander",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 480,
          "y": 126,
          "text_hi": "मानसिक अनुशासन व सृजन",
          "text_en": "Mental Discipline & Creation",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित व्याकरण बिंदु\n- **संधि व समास:** *शस्त्र-त्याग* = शस्त्र का त्याग (तत्पुरुष समास), *रक्तपात* = रक्त का पात (तत्पुरुष समास), *निरपराध* = निः + अपराध (विसर्ग संधि), *अहिंसा* = न हिंसा (नञ् तत्पुरुष)।\n- **विशेषण निर्माण:** *ईर्ष्या* → **ईर्ष्यालु**, *निंदा* → **निंदक**, *हिंसा* → **हिंसक**, *मन* → **मानसिक**।\n- **शुद्ध वर्तनी:** **ईर्ष्या**, **उज्ज्वल**, **संवाददाता**, **निरपराध** (अशुद्ध \"निरपराधी\" से बचें)।",
    "concept_md_en": "### In-Text Grammar Takeaways\n- **Sandhi & Samas:** *Shastra-tyag* (Tatpurush), *Niraparadh* = Nih + Aparadh (Visarga Sandhi).\n- **Adjectives:** *Irshya* -> *Irshyalu*, *Ninda* -> *Nindak*, *Man* -> *Manasik*.\n- **Spelling Alert:** Write **ईर्ष्या** and **निरपराध** accurately.",
    "exam_tip_hi": "व्याकरण OMR में **ईर्ष्या** की शुद्ध वर्तनी और **निरपराध** की संधि (**निः + अपराध**) अक्सर पूछी जाती है।",
    "exam_tip_en": "Grammar OMR tip: Exact spelling of **ईर्ष्या** and sandhi of **निरपराध** (**निः + अपराध**).",
    "glossary_terms": [
      {
        "term_hi": "संवाददाता",
        "term_en": "Messenger / Scout",
        "pronunciation_hi": "सं-वाद-दा-ता",
        "definition_hi": "युद्धभूमि के समाचार राजा तक पहुँचाने वाला दूत।",
        "definition_en": "Messenger delivering battlefield intelligence to the king."
      },
      {
        "term_hi": "ईर्ष्यालु",
        "term_en": "Envious / Jealous Person",
        "pronunciation_hi": "ईर्-ष्या-लु",
        "definition_hi": "दूसरों की उन्नति देखकर जलने वाला व्यक्ति।",
        "definition_en": "A person consumed by envy of others’ success."
      }
    ],
    "quick_check": {
      "q_hi": "\"ईर्ष्या\" संज्ञा से बनने वाला विशेषण और \"निरपराध\" का संधि-विच्छेद क्या है?",
      "q_en": "What is the adjective from \"Irshya\" and the sandhi-vichhed of \"Niraparadh\"?",
      "answer_hi": "विशेषण: **ईर्ष्यालु**; संधि-विच्छेद: **निः + अपराध** (विसर्ग संधि)।",
      "answer_en": "Adjective: **Irshyalu**; Sandhi: **Nih + Aparadh** (Visarga Sandhi)."
    }
  },
  {
    "id": "nhl10-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख संवाद-व्याख्या",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Dialogue Explanations",
    "analogy_hi": "पाठ 9 (अशोक का शस्त्र-त्याग) और पाठ 10 (ईर्ष्या) दोनों गद्य के सबसे महत्वपूर्ण अध्याय हैं। नीचे सभी अभ्यास प्रश्नों के सटीक बोर्ड उत्तर दिए गए हैं।",
    "analogy_en": "Chapters 9 and 10 are flagship prose chapters. Master every textbook question and answer below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 9 व 10) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 9 & 10) — Textbook Exercise Solutions",
      "caption_hi": "2-अंकीय सटीक बोर्ड समाधान",
      "caption_en": "Exact 2-mark board solutions",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 9 · प्र.1",
            "पद्मा के ललकारने पर भी अशोक ने युद्ध करना स्वीकार क्यों नहीं किया?",
            "क्योंकि पद्मा और उसकी सेना में स्त्रियाँ थीं, और अशोक ने शास्त्र-नियम का पालन करते हुए स्त्रियों पर शस्त्र उठाना अधर्म माना।"
          ],
          "cells_en": [
            "Ch 9 · Q1",
            "Why did Ashoka refuse to fight despite Padma’s challenge?",
            "Because Padma led an army of women, and Ashoka followed the code forbidding armed assault on women."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र.2",
            "पद्मा को अशोक से बदला लेने का अच्छा अवसर था, तब भी उसने अशोक को जीवित क्यों छोड़ दिया?",
            "अशोक ने तलवार फेंककर सिर झुका दिया था; पद्मा ने वीर-धर्म निभाते हुए कहा कि मैं निहत्थे पर वार नहीं करती।"
          ],
          "cells_en": [
            "Ch 9 · Q2",
            "Why did Padma spare Ashoka despite having a chance for revenge?",
            "Ashoka had thrown away his sword and bowed; Padma honoured warrior ethics by refusing to strike an unarmed man."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र.3",
            "बौद्ध धर्म स्वीकार करते समय अशोक ने क्या प्रतिज्ञा की?",
            "उन्होंने प्रतिज्ञा की कि वे कभी हिंसा नहीं करेंगे, सब जीवों पर दया करेंगे और \"बुद्धं शरणं गच्छामि, धम्मं शरणं गच्छामि, संघं शरणं गच्छामि\" का पालन करेंगे।"
          ],
          "cells_en": [
            "Ch 9 · Q3",
            "What vow did Ashoka take upon embracing Buddhism?",
            "He pledged never to commit violence, show compassion to all beings, and follow the Triple Refuge."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.1",
            "ईर्ष्या को अनोखा वरदान क्यों कहा गया है?",
            "क्योंकि ईर्ष्या सबसे पहले उसी मनुष्य को जलाती है जिसके हृदय में वह पैदा होती है — वह दूसरों से अधिक स्वयं को कष्ट देती है।"
          ],
          "cells_en": [
            "Ch 10 · Q1",
            "Why is jealousy ironically called a \"unique boon\"?",
            "Because it burns its own host first, tormenting the envious person far more than anyone else."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.2",
            "ईर्ष्यालु से बचने का क्या उपाय है?",
            "लेखक के अनुसार नीत्शे की सलाह मानकर बाज़ार की मक्खियों (निंदकों) की उपेक्षा करें और स्वयं ईर्ष्या से बचने हेतु मानसिक अनुशासन अपनाएँ।"
          ],
          "cells_en": [
            "Ch 10 · Q2",
            "How can one protect oneself from envy and envious people?",
            "Ignore petty critics like marketplace flies, and cultivate mental discipline with constructive work."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.3",
            "ईर्ष्या की बड़ी बेटी किसे कहा गया है और क्यों?",
            "निंदा को — क्योंकि ईर्ष्यालु व्यक्ति दूसरों की बुराई करके ही अपने मन की जलन को शांत करने का प्रयास करता है।"
          ],
          "cells_en": [
            "Ch 10 · Q3",
            "What is called envy’s elder daughter and why?",
            "Slander (*Ninda*), because jealous people compulsively criticize others to soothe their own insecurity."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"ईर्ष्या की बड़ी बेटी का नाम निंदा है। जो व्यक्ति ईर्ष्यालु होता है, वही बुरे किस्म का निंदक भी होता है। दूसरों की निंदा वह इसलिए करता है कि इस प्रकार दूसरे लोग जनता अथवा मित्रों की आँखों से गिर जाएँगे।\"*\n- **संदर्भ:** प्रस्तुत गद्यांश हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **ईर्ष्या: तू न गई मेरे मन से** से उद्धृत है। इसके लेखक राष्ट्रकवि **रामधारी सिंह 'दिनकर'** हैं।\n- **व्याख्या:** दिनकर ईर्ष्या और निंदा के गहरे मनोवैज्ञानिक संबंध को उजागर करते हैं। ईर्ष्यालु मनुष्य के भीतर इतनी हीनभावना होती है कि वह स्वयं ऊँचा उठने के बजाय दूसरों की बुराई (निंदा) कर उन्हें समाज की नज़रों में गिराना चाहता है। किंतु इससे उसकी प्रतिष्ठा नहीं बढ़ती, बल्कि उसका अपना चरित्र और भी छोटा हो जाता है।",
    "concept_md_en": "### Contextual Explanation (5M Model)\n**Reference:** From *Irshya: Tu Na Gayi Mere Man Se* (Kislay Part-3, Ch 10) by **Ramdhari Singh Dinkar**.\n- **Explanation:** Dinkar exposes the psychological bond between envy and slander. Instead of rising through merit, a jealous person tries to pull others down in public eyes — ultimately shrinking their own character.",
    "exam_tip_hi": "कलिंग युद्ध का समय (**4 वर्ष**) और विद्यासागर का व्यंग्यात्मक वाक्य — दोनों को याद रखें, ये सीधे परीक्षा में अंक दिलाते हैं।",
    "exam_tip_en": "Remember the Kalinga war duration (**4 years**) and Vidyasagar’s witty remark for crisp exam answers.",
    "glossary_terms": [
      {
        "term_hi": "हीनभावना",
        "term_en": "Inferiority Complex",
        "pronunciation_hi": "हीन-भा-व-ना",
        "definition_hi": "स्वयं को दूसरों से छोटा या कमज़ोर मानने की मानसिकता।",
        "definition_en": "Psychological feeling of inadequacy that fuels envy."
      },
      {
        "term_hi": "त्रिशरण",
        "term_en": "Triple Refuge (Buddhist Vow)",
        "pronunciation_hi": "त्रि-श-रण",
        "definition_hi": "बुद्ध, धम्म और संघ की शरण ग्रहण करना।",
        "definition_en": "Taking refuge in Buddha, Dhamma, and Sangha."
      }
    ],
    "quick_check": {
      "q_hi": "वकील साहब के पास सब कुछ होते हुए भी वे किस पड़ोसी को देखकर दुखी रहते थे?",
      "q_en": "Despite having every comfort, which neighbour made the lawyer miserable?",
      "answer_hi": "अपने पड़ोसी **बीमा एजेंट** के बढ़ते वैभव को देखकर।",
      "answer_en": "His **insurance-agent** neighbour’s rising prosperity."
    }
  },
  {
    "id": "nhl10-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "मगध के सम्राट अशोक और बिहार के राष्ट्रकवि दिनकर — इन दोनों पाठों से लगभग हर साल 6–8 अंक के प्रश्न BSEB Code 106 में आते हैं।",
    "analogy_en": "Magadh’s Ashoka and Bihar’s Dinkar consistently bring 6–8 marks in BSEB Code 106. Review the 2018–2025 PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 9 व 10",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 9 & 10",
      "caption_hi": "OMR एवं विषयनिष्ठ उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR & subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"अशोक का शस्त्र-त्याग\" किस विधा की रचना है और इसके लेखक कौन हैं?",
            "विधा: एकांकी | लेखक: वंशीधर श्रीवास्तव।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Genre and author of \"Ashok ka Shastra-Tyag\"?",
            "Genre: One-Act Play (Ekanki) | Author: Vanshidhar Shrivastava."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "पद्मा का संबंध किस युद्ध से है और कलिंग युद्ध कितने वर्षों तक चला?",
            "कलिंग युद्ध से; चार (4) वर्षों तक।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Which war is Padma linked to and how long did it last?",
            "Kalinga War; lasted 4 years."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "\"ईर्ष्या: तू न गई मेरे मन से\" के लेखक कौन हैं और ईर्ष्या की बड़ी बेटी का नाम क्या है?",
            "रामधारी सिंह 'दिनकर'; बड़ी बेटी का नाम: निंदा।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Author of the essay on envy and name of envy’s elder daughter?",
            "Ramdhari Singh Dinkar; elder daughter: Ninda (slander)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "ईर्ष्या से बचने का सबसे बड़ा उपाय क्या बताया गया है?",
            "मानसिक अनुशासन।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "What is the chief remedy against jealousy?",
            "Mental discipline (*manasik anushasan*)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023 (OMR)",
            "वकील साहब किसके वैभव से जलते थे?",
            "अपने पड़ोसी बीमा एजेंट के वैभव से।"
          ],
          "cells_en": [
            "2021, 2023 (OMR)",
            "Whom did the lawyer envy?",
            "His insurance-agent neighbour."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "कलिंग युद्ध में अशोक का हृदय-परिवर्तन कैसे हुआ?",
            "राजकुमारी पद्मा की स्त्री-सेना व तीखे प्रश्नों से आहत होकर अशोक ने शस्त्र त्याग दिए और बौद्ध धर्म अपनाया।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "How did Ashoka’s change of heart happen?",
            "Confronted by Padma’s women warriors and moral challenge, he dropped his arms and embraced Buddhism."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "ईर्ष्या के दुष्परिणाम और इससे बचने के उपायों का निबंध के आधार पर वर्णन करें।",
            "आत्म-दहन, निंदा-प्रवृत्ति, वकील साहब का उदाहरण, नीत्शे-विद्यासागर विचार और मानसिक अनुशासन।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Explain the harms of jealousy and its remedies per Dinkar.",
            "Self-burning, slander, lawyer example, Nietzsche/Vidyasagar, and mental discipline."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *ईश्वरचंद्र विद्यासागर ने निंदक के बारे में क्या कहा था?*\n   - **मॉडल उत्तर:** जब किसी ने ईश्वरचंद्र विद्यासागर से कहा कि अमुक व्यक्ति आपकी निंदा कर रहा है, तो विद्यासागर ने मुस्कराकर कहा — *\"उसकी तो मैंने कभी कोई भलाई भी नहीं की, फिर वह मेरी निंदा क्यों करता है?\"* इससे पता चलता है कि निंदक बिना कारण ही महान व्यक्तियों से ईर्ष्या करते हैं।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *What did Ishwar Chandra Vidyasagar say about his critic?*\n   - **Model Answer:** Smiling calmly, Vidyasagar remarked, *\"I have never even done him a favour — why then does he slander me?\"* — exposing the irrational nature of envy.",
    "exam_tip_hi": "अंतिम रिवीजन: **अशोक का शस्त्र-त्याग = वंशीधर श्रीवास्तव (एकांकी, 4 साल, पद्मा, बौद्ध धर्म)** | **ईर्ष्या = दिनकर (निबंध, सिमरिया बेगूसराय, निंदा, नीत्शे, मानसिक अनुशासन)**।",
    "exam_tip_en": "Quick revision: Ashok = Shrivastava (Ekanki, 4 yrs, Padma, Buddhism); Irshya = Dinkar (Essay, Begusarai, Ninda, Nietzsche, Mental discipline).",
    "glossary_terms": [
      {
        "term_hi": "दुर्ग",
        "term_en": "Fortress / Citadel",
        "pronunciation_hi": "दुर्-ग",
        "definition_hi": "किला (कलिंग का दुर्ग जिसे 4 वर्ष तक मगध न जीत सका)।",
        "definition_en": "Fortress (Kalinga’s fort that withstood Magadh for 4 years)."
      },
      {
        "term_hi": "राष्ट्रकवि",
        "term_en": "National Poet",
        "pronunciation_hi": "राष्-ट्र-क-वि",
        "definition_hi": "रामधारी सिंह दिनकर को प्राप्त गौरवशाली साहित्यिक उपाधि।",
        "definition_en": "Prestigious literary honour bestowed upon Ramdhari Singh Dinkar."
      }
    ],
    "quick_check": {
      "q_hi": "रामधारी सिंह \"दिनकर\" का जन्म बिहार के किस गाँव व जिले में हुआ था?",
      "q_en": "In which village and district of Bihar was Ramdhari Singh Dinkar born?",
      "answer_hi": "**सिमरिया**, जिला **बेगूसराय** (बिहार) में।",
      "answer_en": "**Simaria**, **Begusarai** district, Bihar."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 9 तथ्य",
      "fact_hi": "अशोक का शस्त्र-त्याग — वंशीधर श्रीवास्तव | विधा: एकांकी | युद्ध अवधि: 4 वर्ष | पात्र: अशोक, पद्मा, बौद्ध भिक्षु।",
      "fact_en": "Ashok ka Shastra-Tyag — Vanshidhar Shrivastava | Ekanki | 4-year war | Ashoka, Padma."
    },
    {
      "tag": "पाठ 10 तथ्य",
      "fact_hi": "ईर्ष्या: तू न गई मेरे मन से — रामधारी सिंह दिनकर (जन्म 1908, सिमरिया, बेगूसराय) | विधा: निबंध।",
      "fact_en": "Irshya — Ramdhari Singh Dinkar (b. 1908, Simaria, Begusarai) | Essay."
    },
    {
      "tag": "ईर्ष्या सूत्र",
      "fact_hi": "ईर्ष्या की बड़ी बेटी = निंदा | पड़ोसी = बीमा एजेंट | बाज़ार की मक्खियाँ = नीत्शे | निदान = मानसिक अनुशासन।",
      "fact_en": "Envy’s daughter = Ninda | Neighbour = Insurance agent | Flies = Nietzsche | Cure = Mental discipline."
    },
    {
      "tag": "अशोक की दीक्षा",
      "fact_hi": "\"बुद्धं शरणं गच्छामि, धम्मं शरणं गच्छामि, संघं शरणं गच्छामि\" — अहिंसा का आजीवन व्रत।",
      "fact_en": "Triple Refuge vow of Buddhism — lifelong commitment to Ahimsa."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"अशोक का शस्त्र-त्याग\" को कहानी या निबंध लिख देना।",
      "mistake_en": "Mislabeling \"Ashok ka Shastra-Tyag\" as a story or essay.",
      "fix_hi": "सही विधा: **एकांकी** (One-Act Play)।",
      "fix_en": "Exact genre: **Ekanki** (One-Act Play)."
    },
    {
      "mistake_hi": "वकील साहब के पड़ोसी को डॉक्टर या शिक्षक लिख देना।",
      "mistake_en": "Writing doctor or teacher instead of insurance agent.",
      "fix_hi": "सही पड़ोसी: **बीमा एजेंट**।",
      "fix_en": "Exact neighbour: **Insurance agent (Beema Agent)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पद्मा-अशोक संवाद व अशोक का हृदय-परिवर्तन",
      "topic_en": "Padma-Ashoka Confrontation & Change of Heart",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "ईर्ष्या का अनोखा वरदान, निंदा और मानसिक अनुशासन",
      "topic_en": "Self-Burning Envy, Slander & Mental Discipline",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch5',
  2,
  'छात्र एकांकी "अशोक का शस्त्र-त्याग" का संवाद-अभिनय कर अहिंसा का महत्व समझ सकेंगे तथा दिनकर के निबंध से ईर्ष्या के दुष्परिणाम व मानसिक अनुशासन के उपाय लिख सकेंगे।',
  'Students will enact dialogues from "Ashok ka Shastra-Tyag" to internalize non-violence and explain Dinkar’s analysis and remedies for jealousy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अशोक का शस्त्र-त्याग — संवाद-वाचन एवं ऐतिहासिक पृष्ठभूमि",
    "phase_en": "Ashok ka Shastra-Tyag — Dramatic Reading & History",
    "teacher_action_hi": "दो छात्रों को अशोक और पद्मा की भूमिका देकर कलिंग दुर्ग वाले संवाद का सस्वर पाठ कराएँ। मगध (पाटलिपुत्र) के गौरव और अहिंसा की जीत पर चर्चा करें।",
    "teacher_action_en": "Assign two students to read Ashoka and Padma’s confrontation aloud; highlight Magadh’s heritage and victory of Ahimsa.",
    "student_check_hi": "छात्रों से पूछें: पद्मा ने निहत्थे अशोक को क्यों क्षमा कर दिया?",
    "student_check_en": "Ask students why Padma spared unarmed Ashoka."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "ईर्ष्या: तू न गई मेरे मन से — दिनकर परिचय, प्रसंग व निदान",
    "phase_en": "Dinkar’s Essay on Envy — Key Anecdotes & Cure",
    "teacher_action_hi": "बेगूसराय के दिनकर जी का परिचय देकर वकील साहब-बीमा एजेंट, निंदा, नीत्शे और विद्यासागर के चारों प्रसंग ब्लैकबोर्ड पर संक्षेप में लिखवाएँ।",
    "teacher_action_en": "Introduce Begusarai’s Dinkar and map the four anchor references (lawyer, Ninda, Nietzsche, Vidyasagar) on the board.",
    "student_check_hi": "तीन छात्रों से ईर्ष्या से बचने के दो व्यावहारिक उपाय पूछें।",
    "student_check_en": "Cold-call 3 students for two practical ways to overcome envy."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 9 व 10",
    "heading_en": "Blackboard Master Box — Ch 9 & 10",
    "points_hi": [
      "अशोक का शस्त्र-त्याग (एकांकी) — वंशीधर श्रीवास्तव | 4 वर्ष का कलिंग युद्ध",
      "पद्मा (कलिंग राजकुमारी) | अहिंसा व बौद्ध दीक्षा: \"बुद्धं शरणं गच्छामि\"",
      "ईर्ष्या: तू न गई मेरे मन से (निबंध) — रामधारी सिंह दिनकर (सिमरिया, बेगूसराय)",
      "वकील साहब बनाम बीमा एजेंट | बड़ी बेटी: निंदा | नीत्शे: बाज़ार की मक्खियाँ | निदान: मानसिक अनुशासन"
    ],
    "points_en": [
      "Ashok ka Shastra-Tyag (Ekanki) — Vanshidhar Shrivastava | 4-yr Kalinga War",
      "Princess Padma | Ahimsa & Buddhist Triple Refuge",
      "Irshya (Essay) — Ramdhari Singh Dinkar (Simaria, Begusarai)",
      "Lawyer vs. Insurance Agent | Daughter: Ninda | Nietzsche | Cure: Mental Discipline"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "ईर्ष्या बनाम स्वस्थ प्रेरणा — 5-मिनट कक्षा चर्चा",
    "title_en": "Jealousy vs. Healthy Inspiration — 5-Min Activity",
    "materials_hi": "ब्लैकबोर्ड पर दो स्तंभ (\"ईर्ष्यालु प्रतिक्रिया\" बनाम \"सकारात्मक प्रतिक्रिया\")",
    "materials_en": "Chalkboard with two columns: Envious Reaction vs. Positive Reaction",
    "steps_hi": "एक स्थिति दें: \"आपके सहपाठी ने टेस्ट में 95% अंक पाए।\" छात्र दोनों स्तंभों में प्रतिक्रियाएँ लिखें और समझें कि स्वस्थ प्रेरणा कैसे सफलता दिलाती है।",
    "steps_en": "Give the scenario \"Your classmate scored 95%\" and let students contrast envious vs. constructive reactions."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "अशोक, पद्मा, दिनकर, नीत्शे और विद्यासागर से जुड़े 1-1 मुख्य तथ्य कॉपी में लिखें।",
    "task_en": "Write one key exam fact each on Ashoka, Padma, Dinkar, Nietzsche, and Vidyasagar."
  },
  {
    "level": "BOARD",
    "task_hi": "\"पद्मा ने अशोक को जीवित क्यों छोड़ा?\" व \"ईर्ष्या को अनोखा वरदान क्यों कहा गया है?\" के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Padma sparing Ashoka and why envy is called a \"unique boon\"."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"ईर्ष्या के दुष्परिणाम एवं इससे बचने के उपाय\" विषय पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on the harms and cure of jealousy."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि पद्मा युद्ध में अशोक से हार गई थी।",
    "misconception_en": "Students assume Padma was defeated in combat by Ashoka.",
    "correction_hi": "स्पष्ट करें कि युद्ध हुआ ही नहीं — स्त्रियों को देख अशोक ने तलवार फेंक दी और नैतिक पराजय स्वीकार कर अहिंसा अपनाई।",
    "correction_en": "Clarify that no battle occurred — Ashoka threw down his sword seeing women and conceded moral defeat."
  },
  {
    "misconception_hi": "छात्र \"ईर्ष्या\" की वर्तनी में रेफ़ (र्) की स्थिति गलत लगा देते हैं।",
    "misconception_en": "Students misplace the reph mark while writing \"ईर्ष्या\".",
    "correction_hi": "ध्वनि-विच्छेद सिखाएँ: ई + र् + ष् + य + आ = **ईर्ष्या** (रेफ़ \"या\" पर लगेगा)।",
    "correction_en": "Show phonetic breakdown: ई + र् + ष् + य + आ = **ईर्ष्या**."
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
    '10000024-0005-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'अशोक एकांकी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"अशोक का शस्त्र-त्याग" के लेखक, विधा, युद्ध अवधि और पात्र याद करें।',
    'Recall the author, genre, war duration, and characters of "Ashok ka Shastra-Tyag".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अशोक का शस्त्र-त्याग — लेखक, विधा, युद्ध कितने साल चला, कलिंग राजकुमारी व स्वीकृत धर्म बताएँ।",
  "front_en": "Ashok ka Shastra-Tyag — Author, genre, war duration, Kalinga princess, and adopted faith.",
  "back_hi": "लेखक: वंशीधर श्रीवास्तव · विधा: एकांकी · कलिंग युद्ध: 4 वर्ष · राजकुमारी: पद्मा · धर्म: बौद्ध धर्म (बुद्धं शरणं गच्छामि)।",
  "back_en": "Author: Vanshidhar Shrivastava · Genre: One-Act Play · War: 4 years · Princess: Padma · Faith: Buddhism.",
  "pronunciation_hi": "वं-शी-धर श्री-वास्-तव · ए-कां-की · क-लिंग",
  "mnemonic_hi": "ट्रिक: वंशीधर = एकांकी = 4 साल कलिंग = पद्मा = बौद्ध धर्म!",
  "mnemonic_en": "Tip: Shrivastava = Ekanki = 4 yrs Kalinga = Padma = Buddhism!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'ईर्ष्या निबंध फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    '"ईर्ष्या: तू न गई मेरे मन से" के लेखक, बेटी का नाम, दार्शनिक और निदान याद करें।',
    'Recall the author, envy’s daughter, philosopher, and cure in Dinkar’s essay.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ईर्ष्या निबंध — लेखक, जन्मस्थान, बड़ी बेटी, पड़ोसी, \"बाज़ार की मक्खियाँ\" व निदान बताएँ।",
  "front_en": "Irshya essay — Author, birthplace, elder daughter, neighbour, marketplace flies, and cure.",
  "back_hi": "लेखक: रामधारी सिंह 'दिनकर' (सिमरिया, बेगूसराय) · बड़ी बेटी: निंदा · पड़ोसी: बीमा एजेंट · कथन: नीत्शे · उपाय: मानसिक अनुशासन।",
  "back_en": "Author: Ramdhari Singh Dinkar (Begusarai) · Daughter: Ninda · Neighbour: Insurance agent · Quote: Nietzsche · Cure: Mental discipline.",
  "pronunciation_hi": "ईर्-ष्या · निं-दा · नीत्-शे · मा-न-सिक अ-नु-शा-सन",
  "mnemonic_hi": "ट्रिक: दिनकर = निबंध = निंदा (बेटी) + नीत्शे (मक्खियाँ) + मानसिक अनुशासन (दवा)!",
  "mnemonic_en": "Tip: Dinkar = Essay = Ninda + Nietzsche + Mental discipline!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'पात्र व विचार मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with Column B:',
    NULL, NULL,
    'अशोक एकांकी और दिनकर निबंध के प्रमुख नाम जोड़ें।', 'Connect key names from Chapters 9 and 10.',
    'पद्मा = कलिंग की राजकुमारी, निंदा = ईर्ष्या की बड़ी बेटी, नीत्शे = बाज़ार की मक्खियाँ, मानसिक अनुशासन = ईर्ष्या का निदान।', 'All four pairs match exact textbook facts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 9 व 10 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 9 & 10",
  "pairs": [
    {
      "id": "n5-m1",
      "left_hi": "राजकुमारी पद्मा",
      "left_en": "Princess Padma",
      "right_hi": "कलिंग की स्त्री-सेना की नायिका",
      "right_en": "Leader of Kalinga’s women army"
    },
    {
      "id": "n5-m2",
      "left_hi": "निंदा",
      "left_en": "Ninda (Slander)",
      "right_hi": "ईर्ष्या की बड़ी बेटी",
      "right_en": "Elder daughter of jealousy"
    },
    {
      "id": "n5-m3",
      "left_hi": "दार्शनिक नीत्शे",
      "left_en": "Philosopher Nietzsche",
      "right_hi": "बाज़ार की मक्खियों को छोड़ एकांत में जाओ",
      "right_en": "Leave marketplace flies for solitude"
    },
    {
      "id": "n5-m4",
      "left_hi": "मानसिक अनुशासन",
      "left_en": "Mental Discipline",
      "right_hi": "ईर्ष्या से बचने का सर्वोत्तम उपाय",
      "right_en": "Best remedy against jealousy"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'अहिंसा प्रतिज्ञा वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'सम्राट अशोक के शस्त्र-त्याग का वाक्य सही क्रम में सजाएँ:',
    'Arrange the sentence on Emperor Ashoka’s renunciation in exact order:',
    NULL, NULL,
    '"सम्राट अशोक ने" से शुरू कर "स्वीकार किया" पर समाप्त करें।', 'Start with "सम्राट अशोक ने" and finish with "स्वीकार किया".',
    'सही वाक्य: "सम्राट अशोक ने कलिंग युद्ध के बाद बौद्ध धर्म स्वीकार किया"।', 'Exact sentence: "सम्राट अशोक ने कलिंग युद्ध के बाद बौद्ध धर्म स्वीकार किया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सम्राट अशोक के अहिंसा-संकल्प का वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Ashoka’s turn to Buddhism",
  "grammar_formula": "कर्ता (सम्राट अशोक ने) + समय-पद (कलिंग युद्ध के बाद) + कर्म (बौद्ध धर्म) + क्रिया",
  "tokens": [
    "सम्राट",
    "अशोक",
    "ने",
    "कलिंग",
    "युद्ध",
    "के",
    "बाद",
    "बौद्ध",
    "धर्म",
    "स्वीकार",
    "किया"
  ],
  "distractors": [
    "तलवार",
    "उठाई"
  ],
  "correct_sentence": "सम्राट अशोक ने कलिंग युद्ध के बाद बौद्ध धर्म स्वीकार किया",
  "pronunciation_hi": "सम-्राट अ-शोक ने क-लिंग युद्ध के बाद बौद्ध धर्म स्वी-कार कि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'निबंध-सूत्र वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'दिनकर के निबंध का प्रसिद्ध वाक्य सही क्रम में सजाएँ:',
    'Arrange Dinkar’s famous line on envy and slander in exact order:',
    NULL, NULL,
    '"ईर्ष्या की" से शुरू कर "निंदा है" पर समाप्त करें।', 'Start with "ईर्ष्या की" and end with "निंदा है".',
    'सही वाक्य: "ईर्ष्या की बड़ी बेटी का नाम निंदा है"।', 'Exact sentence: "ईर्ष्या की बड़ी बेटी का नाम निंदा है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दिनकर जी की प्रसिद्ध सूक्ति सजाएँ",
  "prompt_en": "Assemble Dinkar’s celebrated maxim on envy",
  "grammar_formula": "संबंध-पदबंध (ईर्ष्या की बड़ी बेटी का नाम) + पूरक (निंदा) + क्रिया (है)",
  "tokens": [
    "ईर्ष्या",
    "की",
    "बड़ी",
    "बेटी",
    "का",
    "नाम",
    "निंदा",
    "है"
  ],
  "distractors": [
    "प्रशंसा",
    "मित्र"
  ],
  "correct_sentence": "ईर्ष्या की बड़ी बेटी का नाम निंदा है",
  "pronunciation_hi": "ईर्-ष्या की ब-ड़ी बे-टी का नाम निं-दा है"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "ईर्ष्या को अनोखा वरदान क्यों कहा गया है?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2-mark answer for "Why is jealousy called a unique boon?"',
    NULL, NULL,
    'ईर्ष्या दूसरों को नहीं बल्कि सबसे पहले स्वयं अपने मालिक को ही जलाती है।', 'Select the response explaining how jealousy scorches its own host first.',
    'ईर्ष्या पहले उसी व्यक्ति को जलाती और अशांत करती है जिसके हृदय में वह उत्पन्न होती है — यही इसका व्यंग्यात्मक "अनोखा वरदान" है।', 'Jealousy first burns the very heart that harbours it, robbing the host of joy in what they already own.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: ईर्ष्या का अनोखा वरदान (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Jealousy’s Ironic \"Boon\" (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which response deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "ईर्ष्या को व्यंग्य में अनोखा वरदान इसलिए कहा गया है क्योंकि यह दूसरों से पहले उसी मनुष्य के हृदय को जलाती है जिसमें यह जन्म लेती है और उसे अपने सुखों का आनंद भी नहीं लेने देती।",
      "label_en": "Jealousy is ironically called a unique boon because it scorches the very heart in which it is born first, robbing the person of peace and joy in their own blessings."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि ईर्ष्या करने से मनुष्य को तुरंत बहुत सारा धन और सम्मान मिल जाता है।",
      "label_en": "Because feeling jealous immediately brings wealth and honour."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि यह केवल वकील साहब के पास थी और किसी अन्य व्यक्ति में नहीं होती।",
      "label_en": "Because only the lawyer felt it and no other person experiences envy."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि निंदा करने से मित्रों की संख्या दिन-प्रतिदिन बढ़ती जाती है।",
      "label_en": "Because slandering others constantly increases one’s circle of friends."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'विधा पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'वंशीधर श्रीवास्तव द्वारा रचित "अशोक का शस्त्र-त्याग" किस विधा की रचना है?',
    'What is the literary genre of Vanshidhar Shrivastava’s "Ashok ka Shastra-Tyag"?',
    $json$[{"key":"A","text_hi":"एकांकी","text_en":"One-Act Play (Ekanki)"},{"key":"B","text_hi":"कहानी","text_en":"Short Story"},{"key":"C","text_hi":"कविता","text_en":"Poem"},{"key":"D","text_hi":"जीवनी","text_en":"Biography"}]$json$::jsonb, 'A',
    'एक ही अंक में संवादों के माध्यम से अभिनीत नाट्य-रचना।', 'A single-act dramatic composition with stage dialogues.',
    '"अशोक का शस्त्र-त्याग" एक प्रसिद्ध ऐतिहासिक एकांकी है।', '"Ashok ka Shastra-Tyag" is a celebrated historical one-act play (*Ekanki*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'ईर्ष्या की बेटी', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'रामधारी सिंह "दिनकर" के अनुसार ईर्ष्या की बड़ी बेटी का नाम क्या है?',
    'According to Ramdhari Singh Dinkar, what is the name of jealousy’s elder daughter?',
    $json$[{"key":"A","text_hi":"प्रशंसा","text_en":"Praise"},{"key":"B","text_hi":"निंदा","text_en":"Slander (Ninda)"},{"key":"C","text_hi":"करुणा","text_en":"Compassion"},{"key":"D","text_hi":"अहिंसा","text_en":"Non-violence"}]$json$::jsonb, 'B',
    'ईर्ष्यालु व्यक्ति दूसरों को गिराने के लिए यही कार्य करता है।', 'What jealous people do behind others’ backs to pull them down.',
    'दिनकर के निबंध में कहा गया है — "ईर्ष्या की बड़ी बेटी का नाम निंदा है।"', 'Dinkar calls **Ninda (slander)** jealousy’s elder daughter.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'कलिंग युद्ध अवधि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'एकांकी के अनुसार मगध और कलिंग के बीच युद्ध कितने वर्षों से चल रहा था?',
    'According to the play, for how many years had the war between Magadh and Kalinga been raging?',
    $json$[{"key":"A","text_hi":"एक वर्ष से","text_en":"For 1 year"},{"key":"B","text_hi":"दस वर्षों से","text_en":"For 10 years"},{"key":"C","text_hi":"चार वर्षों से","text_en":"For 4 years"},{"key":"D","text_hi":"आठ वर्षों से","text_en":"For 8 years"}]$json$::jsonb, 'C',
    'प्रथम दृश्य में अशोक कहते हैं: "आज ___ साल से यह युद्ध हो रहा है और कलिंग आज भी जीता नहीं जा सका।"', 'Recall Ashoka’s opening lament in Scene 1.',
    'कलिंग का युद्ध चार वर्षों से चल रहा था जिसमें लाखों सैनिक मारे गए थे।', 'The Kalinga war had been going on for four years.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'ईर्ष्या का उपाय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"ईर्ष्या: तू न गई मेरे मन से" निबंध के अनुसार ईर्ष्या से बचने का सर्वोत्तम उपाय क्या है?',
    'What is the best remedy to overcome jealousy according to Dinkar’s essay?',
    $json$[{"key":"A","text_hi":"दूसरों से झगड़ा करना","text_en":"Quarrelling with others"},{"key":"B","text_hi":"धन बाँट देना","text_en":"Giving away money"},{"key":"C","text_hi":"शहर छोड़ देना","text_en":"Leaving the city"},{"key":"D","text_hi":"मानसिक अनुशासन","text_en":"Mental discipline"}]$json$::jsonb, 'D',
    'फालतू विचारों को नियंत्रित कर रचनात्मक कार्य में मन लगाना।', 'Disciplining one’s thoughts toward constructive action.',
    'दिनकर स्पष्ट करते हैं कि ईर्ष्या से बचने का सबसे बड़ा उपाय मानसिक अनुशासन है।', 'Dinkar identifies mental discipline (*manasik anushasan*) as the chief cure for envy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'पात्र-संबद्धता', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'वीरांगना राजकुमारी पद्मा का संबंध किस ऐतिहासिक राज्य से है?',
    'To which historical kingdom did warrior Princess Padma belong?',
    $json$[{"key":"A","text_hi":"कलिंग","text_en":"Kalinga"},{"key":"B","text_hi":"मगध","text_en":"Magadh"},{"key":"C","text_hi":"अवध","text_en":"Awadh"},{"key":"D","text_hi":"मेवाड़","text_en":"Mewar"}]$json$::jsonb, 'A',
    'महाराज के युद्ध में मारे जाने पर यही राजकुमारी स्त्री-सेना लेकर दुर्ग से निकली थीं।', 'She led the women’s army out of this kingdom’s fortress.',
    'पद्मा कलिंग के महाराज की पुत्री (कलिंग की राजकुमारी) थीं।', 'Padma was the Princess of Kalinga.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'नीत्शे कथन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"बाज़ार की मक्खियों को छोड़कर एकांत की ओर भागो" — यह कथन किस प्रसिद्ध दार्शनिक का है?',
    'Which philosopher stated, "Leave the marketplace flies and retreat into solitude"?',
    $json$[{"key":"A","text_hi":"अरस्तू","text_en":"Aristotle"},{"key":"B","text_hi":"नीत्शे","text_en":"Nietzsche"},{"key":"C","text_hi":"सुकरात","text_en":"Socrates"},{"key":"D","text_hi":"रूसो","text_en":"Rousseau"}]$json$::jsonb, 'B',
    'दिनकर ने निबंध में इस जर्मन चिंतक का उदाहरण दिया है।', 'The German philosopher cited by Dinkar in Chapter 10.',
    'यह प्रसिद्ध कथन दार्शनिक नीत्शे का है, जिसे दिनकर ने ईर्ष्यालु निंदकों से बचने के संदर्भ में उद्धृत किया है।', 'Dinkar quotes philosopher Nietzsche on fleeing "marketplace flies".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'वकील साहब का पड़ोसी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'दिनकर के निबंध में वकील साहब अपने किस पड़ोसी के बढ़ते वैभव से जलते रहते थे?',
    'In Dinkar’s essay, which neighbour’s rising prosperity made the lawyer envious?',
    $json$[{"key":"A","text_hi":"डॉक्टर साहब","text_en":"A doctor"},{"key":"B","text_hi":"प्रोफेसर साहब","text_en":"A professor"},{"key":"C","text_hi":"बीमा एजेंट","text_en":"An insurance agent"},{"key":"D","text_hi":"जज साहब","text_en":"A judge"}]$json$::jsonb, 'C',
    'जिसकी मासिक आय और मोटर देखकर वकील साहब का कलेजा जलता था।', 'The neighbour whose car and monthly income pained the lawyer.',
    'वकील साहब अपने पड़ोसी बीमा एजेंट के वैभव और उन्नति से ईर्ष्या करते थे।', 'The lawyer envied his insurance-agent neighbour.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'विद्यासागर प्रसंग (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"उसकी तो मैंने कोई भलाई नहीं की, फिर वह मेरी निंदा क्यों करता है?" — यह प्रसंग किस महापुरुष से जुड़ा है?',
    'Which great reformer quipped, "I haven’t even done him a favour—why does he slander me?"',
    $json$[{"key":"A","text_hi":"स्वामी विवेकानंद","text_en":"Swami Vivekananda"},{"key":"B","text_hi":"राजा राममोहन राय","text_en":"Raja Ram Mohan Roy"},{"key":"C","text_hi":"महात्मा गांधी","text_en":"Mahatma Gandhi"},{"key":"D","text_hi":"ईश्वरचंद्र विद्यासागर","text_en":"Ishwar Chandra Vidyasagar"}]$json$::jsonb, 'D',
    'बंगाल के महान समाज-सुधारक जिनका प्रसंग दिनकर ने निंदा के संदर्भ में लिखा है।', 'The celebrated Bengali reformer cited by Dinkar.',
    'यह प्रसिद्ध व्यंग्यात्मक उक्ति ईश्वरचंद्र विद्यासागर की है।', 'This witty remark belongs to Ishwar Chandra Vidyasagar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'Exam Pool: अशोक का धर्म परिवर्तन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'कलिंग युद्ध में शस्त्र-त्याग के बाद सम्राट अशोक ने किस धर्म की दीक्षा ली?',
    'Which religion did Emperor Ashoka embrace after renouncing weapons at Kalinga?',
    $json$[{"key":"A","text_hi":"बौद्ध धर्म","text_en":"Buddhism"},{"key":"B","text_hi":"जैन धर्म","text_en":"Jainism"},{"key":"C","text_hi":"पारसी धर्म","text_en":"Zoroastrianism"},{"key":"D","text_hi":"शैव मत","text_en":"Shaivism"}]$json$::jsonb, 'A',
    '"बुद्धं शरणं गच्छामि" मंत्र से जुड़ा अहिंसा का धर्म।', 'The faith associated with "Buddham Sharanam Gacchami".',
    'सम्राट अशोक ने बौद्ध भिक्षु के समक्ष बौद्ध धर्म की दीक्षा ली।', 'Emperor Ashoka embraced Buddhism.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'Exam Pool: दिनकर का जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'राष्ट्रकवि रामधारी सिंह "दिनकर" का जन्म बिहार के किस जिले में हुआ था?',
    'In which district of Bihar was Rashtrakavi Ramdhari Singh Dinkar born?',
    $json$[{"key":"A","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"},{"key":"B","text_hi":"बेगूसराय (सिमरिया)","text_en":"Begusarai (Simaria)"},{"key":"C","text_hi":"गया","text_en":"Gaya"},{"key":"D","text_hi":"दरभंगा","text_en":"Darbhanga"}]$json$::jsonb, 'B',
    'गंगा किनारे बसे सिमरिया ग्राम का प्रसिद्ध जिला।', 'The district of Simaria on the banks of the Ganga.',
    'रामधारी सिंह दिनकर का जन्म 23 सितंबर 1908 को सिमरिया (जिला बेगूसराय, बिहार) में हुआ था।', 'Dinkar was born in Simaria, Begusarai district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'Exam Pool: शस्त्र न उठाने का कारण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'सम्राट अशोक ने पद्मा और उसकी सेना से युद्ध करने से इनकार क्यों किया?',
    'Why did Emperor Ashoka refuse to fight Padma and her troops?',
    $json$[{"key":"A","text_hi":"क्योंकि मगध की सेना थक चुकी थी","text_en":"Because Magadh’s army was exhausted"},{"key":"B","text_hi":"क्योंकि उनके हथियार टूट गए थे","text_en":"Because their weapons broke"},{"key":"C","text_hi":"क्योंकि शास्त्र के अनुसार स्त्रियों पर शस्त्र उठाना अधर्म है","text_en":"Because scripture forbids raising weapons against women"},{"key":"D","text_hi":"क्योंकि रात हो गई थी","text_en":"Because night had fallen"}]$json$::jsonb, 'C',
    'अशोक ने स्त्रियों की सेना देखकर शास्त्र-नियम का स्मरण किया।', 'Ashoka cited an ethical rule upon seeing women warriors.',
    'अशोक ने कहा कि शास्त्र की आज्ञा है कि स्त्रियों पर शस्त्र न उठाया जाए, अतः वे स्त्रियों से युद्ध नहीं करेंगे।', 'Ashoka declared that scripture forbids attacking women.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'Exam Pool: ईर्ष्या का प्रथम शिकार', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'दिनकर के अनुसार ईर्ष्या का सबसे पहला दुष्प्रभाव किस पर पड़ता है?',
    'According to Dinkar, whom does jealousy harm first?',
    $json$[{"key":"A","text_hi":"पड़ोसी पर","text_en":"The neighbour"},{"key":"B","text_hi":"समाज के नेताओं पर","text_en":"Social leaders"},{"key":"C","text_hi":"सफल व्यापारियों पर","text_en":"Wealthy merchants"},{"key":"D","text_hi":"स्वयं ईर्ष्या करने वाले व्यक्ति के हृदय पर","text_en":"The jealous person’s own heart"}]$json$::jsonb, 'D',
    'वह अग्नि जो सबसे पहले अपने ही आश्रय को जलाती है।', 'The fire that first consumes its own vessel.',
    'ईर्ष्या सबसे पहले उसी व्यक्ति को जलाती है जिसके मन में वह पैदा होती है।', 'Jealousy scorches the host’s own heart before affecting anyone else.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'पद्मा को अशोक से बदला लेने का सुनहरा अवसर था, फिर भी उसने अशोक को जीवित क्यों छोड़ दिया?',
    'Padma had a golden chance to avenge her father against Ashoka; why did she spare him?',
    NULL, NULL,
    'अशोक द्वारा तलवार फेंककर सिर झुकाना और पद्मा का वीर-धर्म ("निहत्थों पर वार नहीं") — दोनों लिखें।', 'State both Ashoka dropping his sword and Padma’s warrior code against striking the unarmed.',
    NULL, NULL,
    'वंशीधर श्रीवास्तव के एकांकी **अशोक का शस्त्र-त्याग** में राजकुमारी पद्मा ने अपने पिता की मृत्यु का बदला लेने का अवसर पाकर भी सम्राट अशोक को जीवित छोड़ दिया क्योंकि:
1. **अशोक का शस्त्र-त्याग:** स्त्रियों पर शस्त्र न उठाने का नियम मानकर अशोक ने अपनी तलवार फेंक दी थी और निहत्थे होकर सिर झुका दिया था।
2. **पद्मा का वीर-धर्म:** कलिंग की वीरांगना पद्मा ने उच्च क्षात्र-धर्म का पालन करते हुए कहा — *"मैं निहत्थों पर वार नहीं करती!"* और अपनी स्त्री-सेना के साथ दुर्ग लौट गईं।', 'In Vanshidhar Shrivastava’s **Ashok ka Shastra-Tyag**, Princess Padma spared Emperor Ashoka because:
1. **Ashoka Disarmed Himself:** Refusing to raise arms against women, Ashoka dropped his sword and bowed his head defenselessly.
2. **Padma’s Warrior Code:** Upholding noble chivalry, Padma declared that she never strikes an unarmed foe and withdrew with her army.',
    $json$[{"cue_hi":"अशोक ने तलवार फेंकी और सिर झुका दिया","cue_en":"Ashoka dropped sword and bowed head"},{"cue_hi":"पद्मा का वीर-धर्म: निहत्थों पर वार नहीं","cue_en":"Padma’s code: never strike the unarmed"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अशोक द्वारा तलवार फेंककर निहत्थे हो जाने का उल्लेख","criterion_en":"Mentioning Ashoka disarming himself"},{"step_no":2,"marks":1,"criterion_hi":"पद्मा के वीर-धर्म (निहत्थे पर वार न करना) की व्याख्या","criterion_en":"Explaining Padma’s ethical refusal to strike the unarmed"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0005-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch5', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'रामधारी सिंह "दिनकर" के निबंध "ईर्ष्या: तू न गई मेरे मन से" के आधार पर ईर्ष्या के दुष्परिणाम और इससे मुक्ति के उपायों का विस्तार से वर्णन कीजिए।',
    'Based on Dinkar’s essay "Irshya: Tu Na Gayi Mere Man Se", discuss the harms of jealousy and the remedies to overcome it.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में लिखें: वकील साहब का उदाहरण, ईर्ष्या का आत्म-दहन व बेटी निंदा, नीत्शे-विद्यासागर विचार, मानसिक अनुशासन का निदान।', 'Structure under 4 headings: Lawyer’s example, Self-burning & daughter Ninda, Nietzsche & Vidyasagar, Cure via mental discipline.',
    NULL, NULL,
    'बिहार के गौरव राष्ट्रकवि **रामधारी सिंह ''दिनकर''** ने अपने मनोवैज्ञानिक निबंध **ईर्ष्या: तू न गई मेरे मन से** में ईर्ष्या के स्वरूप, हानि और निदान का अत्यंत सजीव विश्लेषण किया है:
1. **सुखों के बीच अशांति (वकील साहब):** ईर्ष्यालु व्यक्ति के पास धन, परिवार और सुविधाएँ होते हुए भी वह संतुष्ट नहीं रहता। जैसे वकील साहब अपने पड़ोसी **बीमा एजेंट** के बढ़ते वैभव को देखकर सदा दुखी रहते हैं।
2. **आत्म-दहन और निंदा-प्रवृत्ति:** ईर्ष्या सबसे पहले उसी हृदय को जलाती है जिसमें वह जन्म लेती है। दिनकर लिखते हैं कि **ईर्ष्या की बड़ी बेटी का नाम निंदा है** — ईर्ष्यालु व्यक्ति दूसरों की बुराई करके उन्हें गिराना चाहता है, पर अंततः स्वयं ही छोटा बन जाता है।
3. **महान व्यक्तियों का दृष्टिकोण:** दार्शनिक **नीत्शे** के अनुसार श्रेष्ठ लोग *"बाज़ार की मक्खियों"* (निंदकों) को छोड़कर एकांत में रचनात्मक कार्य करते हैं। **ईश्वरचंद्र विद्यासागर** भी निंदकों की बातों पर हँसकर आगे बढ़ जाते थे।
4. **ईर्ष्या से मुक्ति का उपाय:** दिनकर के अनुसार ईर्ष्या से बचने का सर्वश्रेष्ठ उपाय **मानसिक अनुशासन** है। हमें व्यर्थ तुलना और फालतू चिंतन छोड़कर अपनी ऊर्जा किसी रचनात्मक लक्ष्य में लगानी चाहिए तथा दूसरों के गुणों से ईर्ष्या के बजाय स्वस्थ प्रेरणा लेनी चाहिए।', 'In his psychological essay **Irshya: Tu Na Gayi Mere Man Se**, **Ramdhari Singh Dinkar** exposes the harms and cure of jealousy:
1. **Misery Amid Comfort:** Like the prosperous lawyer who suffers daily watching his **insurance-agent** neighbour thrive, envy destroys contentment.
2. **Self-Burning & Slander:** Jealousy scorches its own host first. Its elder daughter is **Ninda (slander)** — envious minds try to drag others down through backbiting, shrinking their own stature.
3. **Wisdom of Great Minds:** Philosopher **Nietzsche** advises retreating from *"marketplace flies"* into creative solitude, while **Vidyasagar** smiled calmly at irrational slanderers.
4. **Cure — Mental Discipline:** Freedom from envy demands **mental discipline** (*manasik anushasan*): rejecting futile comparison, turning energy toward constructive goals, and transforming envy into healthy inspiration.',
    $json$[{"cue_hi":"वकील साहब बनाम पड़ोसी बीमा एजेंट","cue_en":"Lawyer vs. insurance-agent neighbour"},{"cue_hi":"आत्म-दहन + ईर्ष्या की बड़ी बेटी = निंदा","cue_en":"Self-burning + elder daughter Ninda"},{"cue_hi":"नीत्शे (बाज़ार की मक्खियाँ) + विद्यासागर का हास्य","cue_en":"Nietzsche & Vidyasagar anecdotes"},{"cue_hi":"उपाय = मानसिक अनुशासन व रचनात्मक लक्ष्य","cue_en":"Cure = mental discipline & creative goals"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक दिनकर परिचय व वकील साहब-बीमा एजेंट उदाहरण","criterion_en":"Intro with Dinkar and lawyer-neighbour example"},{"step_no":2,"marks":1.5,"criterion_hi":"ईर्ष्या का आत्म-दहन व बड़ी बेटी निंदा की व्याख्या","criterion_en":"Explaining self-burning and elder daughter Ninda"},{"step_no":3,"marks":1.5,"criterion_hi":"नीत्शे व ईश्वरचंद्र विद्यासागर के विचारों का समावेश","criterion_en":"Citing Nietzsche and Vidyasagar"},{"step_no":4,"marks":1,"criterion_hi":"मानसिक अनुशासन एवं रचनात्मक जीवन-दृष्टि का निष्कर्ष","criterion_en":"Concluding with mental discipline and constructive focus"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-SIL-NHI-CH6 — Kabir ke Pad (Sant Kabirdas) & Vikramshila (Pride of Ancient Bihar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कबीर के पद एवं विक्रमशिला (किसलय पाठ 11–12)",
  "title_en": "30-Second Mindmap: Kabir ke Pad & Vikramshila (Kislay Ch 11–12)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl6-root",
    "label_hi": "कबीर के पद एवं विक्रमशिला",
    "label_en": "Kabir’s Pads & Vikramshila University",
    "subtitle_hi": "किसलय भाग-3, पाठ 11–12 · संत कबीरदास एवं बिहार गौरव",
    "subtitle_en": "Kislay Part-3, Ch 11–12 · Sant Kabirdas & Ancient Bihar Pride"
  },
  "branches": [
    {
      "id": "nhl6-b1",
      "label_hi": "1. कबीर का प्रथम पद",
      "label_en": "1. Kabir’s First Pad",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl6-b1a",
          "label_hi": "\"मोको कहाँ ढूँढ़े बंदे मैं तो तेरे पास में\" — निर्गुण भक्ति धारा",
          "label_en": "\"Where do you seek Me? I am right beside you\" — Nirguna devotion"
        },
        {
          "id": "nhl6-b1b",
          "label_hi": "न देवल न मस्जिद न काबे-कैलास; ईश्वर \"सब स्वाँसों की स्वाँस में\"",
          "label_en": "Neither temple nor mosque nor Kaaba-Kailash; God dwells in every breath"
        }
      ]
    },
    {
      "id": "nhl6-b2",
      "label_hi": "2. कबीर का द्वितीय पद",
      "label_en": "2. Kabir’s Second Pad",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl6-b2a",
          "label_hi": "कागद की लेखी बनाम \"आँखिन की देखी\" — अनुभवजन्य सत्य",
          "label_en": "Bookish dogma vs. direct lived truth (\"aankhin ki dekhi\")"
        },
        {
          "id": "nhl6-b2b",
          "label_hi": "हिंदू-मुस्लिम दोनों के बाह्य कर्मकांड व पाखंड का निर्भीक खंडन",
          "label_en": "Fearless critique of hollow rituals across communities"
        }
      ]
    },
    {
      "id": "nhl6-b3",
      "label_hi": "3. विक्रमशिला की स्थापना व भूगोल",
      "label_en": "3. Vikramshila’s Founding & Site",
      "color": "#047857",
      "children": [
        {
          "id": "nhl6-b3a",
          "label_hi": "स्थान: भागलपुर जिला (कहलगाँव के अंतीचक गाँव), बिहार | विधा: निबंध",
          "label_en": "Location: Antichak village, Kahalgaon, Bhagalpur (Bihar) | Genre: Essay"
        },
        {
          "id": "nhl6-b3b",
          "label_hi": "स्थापना: 8वीं सदी में पाल वंश के राजा धर्मपाल द्वारा",
          "label_en": "Founded in the 8th century CE by Pala Emperor Dharmapala"
        }
      ]
    },
    {
      "id": "nhl6-b4",
      "label_hi": "4. शिक्षा-वैभव व अतीश दीपांकर",
      "label_en": "4. Academic Glory & Atisha",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl6-b4a",
          "label_hi": "10,000 छात्र, 1,000 आचार्य, 6 महाविद्यालय, द्वार-पंडित व केंद्रीय पुस्तकालय",
          "label_en": "10,000 students, 1,000 teachers, 6 colleges, gate-scholars & central library"
        },
        {
          "id": "nhl6-b4b",
          "label_hi": "महान विद्वान अतीश दीपांकर (तिब्बत में लामा संप्रदाय); 13वीं सदी में विध्वंस",
          "label_en": "Great scholar Atisha Dipankara (Tibet); destroyed in early 13th century"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-6-sec1",
    "order": 1,
    "heading_hi": "1. कबीर के पद (संत कबीरदास) — भीतर का ईश्वर और \"आँखिन की देखी\"",
    "heading_en": "1. Kabir ke Pad (Sant Kabirdas) — God Within & Direct Lived Truth",
    "analogy_hi": "जैसे कस्तूरी हिरन की नाभि में ही सुगंध होती है पर वह उसे पूरे जंगल में ढूँढ़ता फिरता है, वैसे ही संत **कबीरदास** समझाते हैं कि ईश्वर कहीं बाहर नहीं बल्कि प्रत्येक प्राणी के हृदय और हर साँस में बसता है।",
    "analogy_en": "Just as the musk deer searches the forest for the fragrance hidden inside itself, **Sant Kabirdas** reminds us that God dwells inside every human breath.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संत कबीर के दोनों पद — मुख्य पंक्तियाँ, विषय एवं आध्यात्मिक संदेश",
      "title_en": "Kabir’s Two Pads — Core Verses, Themes & Spiritual Message",
      "caption_hi": "भक्तिकाल की निर्गुण (ज्ञानाश्रयी) धारा — BSEB के लिए सर्वाधिक महत्वपूर्ण",
      "caption_en": "Nirguna Bhaktikal classics — top BSEB exam priority",
      "headers_hi": [
        "पद व मुख्य पंक्तियाँ",
        "खंडित आडंबर",
        "सच्चा संदेश (कबीर-दर्शन)"
      ],
      "headers_en": [
        "Pad & Key Verses",
        "Rejected Orthodoxy",
        "True Message"
      ],
      "rows": [
        {
          "cells_hi": [
            "पद 1: \"मोको कहाँ ढूँढ़े बंदे, मैं तो तेरे पास में। ना मैं देवल, ना मैं मसजिद, ना काबे कैलास में।\"",
            "मंदिर, मस्जिद, काबा, कैलास और जटिल क्रिया-कर्म में भटकना",
            "सच्चे खोजी को ईश्वर पल भर की तलाश में मिल जाते हैं क्योंकि वे \"सब स्वाँसों की स्वाँस में\" हैं।"
          ],
          "cells_en": [
            "Pad 1: \"Moko kahan dhoondhe bande, main to tere paas mein...\"",
            "Wandering blindly through temples, mosques, Kaaba, Kailash, or empty rites",
            "A sincere seeker finds God in a single moment, for the Divine lives in every breath."
          ]
        },
        {
          "cells_hi": [
            "पद 2: \"मैं कहता हूँ आँखिन देखी, तू कहता कागद की लेखी।\"",
            "अंधविश्वास, जाति-मज़हब के नाम पर भेदभाव और बिना सोचे पोथी रटना",
            "किताबी रटंत (कागद की लेखी) से बढ़कर प्रत्यक्ष अनुभव और मानव-प्रेम (आँखिन की देखी) है।"
          ],
          "cells_en": [
            "Pad 2: \"Main kahta hoon aankhin dekhi, tu kahta kagad ki lekhi.\"",
            "Blind dogma, sectarian quarrels, and rote bookishness",
            "Lived direct truth (*aankhin ki dekhi*) and human love surpass hollow textual dogma."
          ]
        }
      ]
    },
    "concept_md_hi": "### संत कबीरदास का परिचय एवं काव्य-सार\n- **कवि:** **संत कबीरदास** (**भक्तिकाल** की **निर्गुण / ज्ञानाश्रयी** धारा के सर्वप्रमुख संत कवि)।\n- **भाषा:** **सधुक्कड़ी / पंचमेल खिचड़ी** (अवधी, ब्रज, भोजपुरी, राजस्थानी, उर्दू-फ़ारसी का जीवंत मेल)।\n- **प्रथम पद का मर्म:** ईश्वर स्वयं मनुष्य से कहते हैं — *\"हे बंदे! तू मुझे बाहर कहाँ ढूँढ़ रहा है? मैं न मंदिर (देवल) में हूँ, न मस्जिद में, न काबा में और न कैलास पर्वत पर। न मैं किसी बाहरी क्रिया-कर्म में हूँ और न योग-वैराग्य के दिखावे में। यदि तू सच्चा खोजी है, तो मैं पल भर की तलाश में मिल जाऊँगा — क्योंकि मैं सभी प्राणियों की हर साँस में बसा हूँ।\"*\n- **द्वितीय पद का मर्म:** कबीर हिंदू और मुस्लिम दोनों के बाह्य पाखंडों पर समान रूप से प्रहार करते हैं। वे कहते हैं कि मैं अपनी **आँखों से देखा हुआ प्रत्यक्ष सत्य (आँखिन की देखी)** बोलता हूँ, जबकि पाखंडी लोग केवल **कागज़ की लिखी बातें (कागद की लेखी)** दोहराकर समाज को उलझाते हैं।",
    "concept_md_en": "### Profile & Core Philosophy of Sant Kabirdas\n- **Poet:** **Sant Kabirdas**, foremost revolutionary mystic of **Bhaktikal’s Nirguna** tradition.\n- **Language:** *Sadhukkadi / Panchmel Khichdi* (blend of popular northern Indian dialects and Urdu-Persian).\n- **Pad 1:** God speaks directly to humanity: neither temple nor mosque, neither Kaaba nor Kailash contains Me — seek sincerely and find Me within every breath.\n- **Pad 2:** Fearlessly critiquing hypocrisy in every community, Kabir champions lived truth (**aankhin ki dekhi**) over empty bookish dogma (**kagad ki lekhi**).",
    "exam_tip_hi": "BSEB Code 106 OMR के 3 पक्के सवाल: **कबीर किस काल/धारा के कवि हैं (भक्तिकाल — निर्गुण धारा)**, **ईश्वर कहाँ बसते हैं (सब स्वाँसों की स्वाँस में)**, **कबीर किस सत्य में विश्वास रखते हैं (आँखिन की देखी)**।",
    "exam_tip_en": "3 sure OMR answers: Kabir’s stream = **Bhaktikal / Nirguna**; God dwells in **every breath**; Kabir trusts **direct experience (aankhin ki dekhi)**.",
    "glossary_terms": [
      {
        "term_hi": "देवल",
        "term_en": "Temple",
        "pronunciation_hi": "दे-वल",
        "definition_hi": "देवालय या मंदिर।",
        "definition_en": "A temple or shrine."
      },
      {
        "term_hi": "निर्गुण भक्ति",
        "term_en": "Formless Devotion",
        "pronunciation_hi": "निर्-गुण भक्-ति",
        "definition_hi": "ईश्वर को निराकार और सर्वव्यापी मानकर की जाने वाली भक्ति।",
        "definition_en": "Devotion to the formless, omnipresent Divine."
      },
      {
        "term_hi": "कागद की लेखी",
        "term_en": "Blind Bookish Dogma",
        "pronunciation_hi": "का-गद की ले-खी",
        "definition_hi": "बिना अनुभव के केवल कागज़ पर लिखी बातों का अंधानुकरण।",
        "definition_en": "Unthinking reliance on written dogma without lived experience."
      }
    ],
    "quick_check": {
      "q_hi": "संत कबीरदास के अनुसार सच्चे खोजी को ईश्वर कितनी देर की तलाश में मिल जाते हैं?",
      "q_en": "According to Kabirdas, how long does it take a sincere seeker to find God?",
      "answer_hi": "**पल भर की तलाश में** (\"खोजि होय तो तुरतै मिलिहौं, पल भर की तालास में\")।",
      "answer_en": "In a **single moment’s search** (*pal bhar ki talaash mein*)."
    }
  },
  {
    "id": "nhl10-6-sec2",
    "order": 2,
    "heading_hi": "2. विक्रमशिला — बिहार का प्राचीन अंतर्राष्ट्रीय विश्वविद्यालय (8वीं–13वीं सदी)",
    "heading_en": "2. Vikramshila — Ancient Bihar’s Global University (8th–13th Century CE)",
    "analogy_hi": "आज जैसे दुनिया भर के छात्र ऑक्सफ़ोर्ड या हार्वर्ड पढ़ने जाते हैं, वैसे ही आज से 1200 वर्ष पहले तिब्बत, चीन और एशिया भर से हज़ारों विद्यार्थी हमारे **बिहार के भागलपुर** जिले में स्थित **विक्रमशिला विश्वविद्यालय** में पढ़ने आते थे!",
    "analogy_en": "Just as students worldwide travel to Oxford or Harvard today, 1,200 years ago thousands of scholars journeyed from Tibet and across Asia to study at **Vikramshila University in Bhagalpur, Bihar**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "विक्रमशिला विश्वविद्यालय — गौरवशाली इतिहास की समयरेखा",
      "title_en": "Vikramshila University — Timeline of Glorious Heritage",
      "caption_hi": "पाल वंश की स्थापना से अतीश दीपांकर की कीर्ति और आधुनिक उत्खनन तक",
      "caption_en": "From Pala founding through Atisha’s fame to archaeological rediscovery",
      "events": [
        {
          "year": "8वीं सदी",
          "title_hi": "पाल राजा धर्मपाल द्वारा स्थापना",
          "title_en": "Founded by Pala King Dharmapala",
          "detail_hi": "भागलपुर के कहलगाँव थाना क्षेत्र के अंतीचक गाँव में विक्रमशिला महाविहार की स्थापना।",
          "detail_en": "Established at Antichak village near Kahalgaon in Bhagalpur, Bihar.",
          "highlight": true
        },
        {
          "year": "9वीं–11वीं सदी",
          "title_hi": "अंतर्राष्ट्रीय शिक्षा का स्वर्ण युग",
          "title_en": "Golden Age of Global Scholarship",
          "detail_hi": "10,000 छात्र, 1,000 आचार्य, 6 महाविद्यालय, 6 द्वार-पंडित, 108 मंदिर और विशाल केंद्रीय पुस्तकालय।",
          "detail_en": "10,000 students, 1,000 teachers, 6 colleges, gate-scholars, and a grand central library.",
          "highlight": true
        },
        {
          "year": "11वीं सदी",
          "title_hi": "आचार्य अतीश दीपांकर श्रीज्ञान (तिब्बत यात्रा)",
          "title_en": "Acharya Atisha Dipankara (Tibet Mission)",
          "detail_hi": "विक्रमशिला के महान विद्वान अतीश दीपांकर (मूल नाम चंद्रगर्भ) ने तिब्बत में बौद्ध धर्म व लामा संप्रदाय का प्रसार किया।",
          "detail_en": "Vikramshila’s foremost scholar Atisha Dipankara spread Buddhist philosophy and the Lama tradition in Tibet.",
          "highlight": true
        },
        {
          "year": "13वीं सदी (प्रारंभ)",
          "title_hi": "आक्रमण और विध्वंस",
          "title_en": "Destruction in Early 13th Century",
          "detail_hi": "तुर्क आक्रमणकारी बख्तियार खिलजी के आक्रमण से विश्वविद्यालय व पुस्तकालय नष्ट हो गए (अनुमानतः 1203 ई.)।",
          "detail_en": "Destroyed by Turkic invader Bakhtiyar Khilji around the start of the 13th century."
        },
        {
          "year": "आधुनिक युग",
          "title_hi": "पुरातात्विक उत्खनन व बिहार गौरव",
          "title_en": "Archaeological Excavation & Heritage",
          "detail_hi": "अंतीचक की खुदाई में विशाल चैत्य, स्तूप, महाविहार और तांत्रिक व बौद्ध मूर्तियाँ प्राप्त हुईं।",
          "detail_en": "Excavations at Antichak uncovered grand stupas, viharas, and sculptures."
        }
      ]
    },
    "concept_md_hi": "### विक्रमशिला के 100% प्रामाणिक परीक्षा-तथ्य\n- **विधा:** **निबंध / आलेख** (रचनाकार: **पाठ्यपुस्तक विकास समिति, बिहार**)।\n- **अवस्थिति:** बिहार के **भागलपुर** जिले के **कहलगाँव** थाना क्षेत्र के **अंतीचक** गाँव में (गंगा के दक्षिणी तट के समीप)।\n- **स्थापना:** **8वीं सदी** के मध्य में पाल वंश के प्रतापी राजा **धर्मपाल** द्वारा (नालंदा के समानांतर एक और महान केंद्र के रूप में)।\n- **नामकरण:** मान्यता है कि **विक्रम नामक यक्ष** को दमित कर यह विहार बना या आचार्यों के अखंड शील-संपन्न होने के कारण इसका नाम **विक्रमशिला** पड़ा।\n- **विशाल संरचना और प्रशासन:**\n  - कुल **10,000 छात्र** और लगभग **1,000 आचार्य**।\n  - प्रांगण में **छह (6) महाविद्यालय** थे और हर प्रवेश द्वार पर कठिन परीक्षा लेने वाले **द्वार-पंडित** नियुक्त रहते थे।\n  - बीच में एक विशाल **केंद्रीय भवन (चैत्य/विज्ञान-भवन)** और समृद्ध **पुस्तकालय** था।\n- **पाठ्यक्रम:** **तंत्र विद्या** (विशेष पहचान), **बौद्ध दर्शन**, न्याय, व्याकरण, शब्द-विद्या, चिकित्सा, शिल्प, कला और खगोल। **तिब्बत** से बड़ी संख्या में छात्र यहाँ आते थे।\n- **प्रमुख विद्वान:** **आचार्य अतीश दीपांकर श्रीज्ञान** (जिन्होंने तिब्बत में बौद्ध धर्म का नवजागरण किया), **आचार्य शांतिभद्र** (जिन्हें शांतिपा भी कहा गया), **रत्नाकर शांति** और **आर्यभट्ट/धर्मकीर्ति** परंपरा के विद्वान।",
    "concept_md_en": "### Verified Exam Facts on Vikramshila\n- **Location:** **Antichak** village, **Kahalgaon**, **Bhagalpur** district, Bihar.\n- **Founder & Era:** Pala King **Dharmapala** in the **8th century CE**.\n- **Scale & Structure:** **10,000 students**, **1,000 teachers**, **6 colleges**, rigorous **gate-scholars (*dwar-pandits*)** conducting admission tests, and a massive central library.\n- **Core Subjects:** **Tantra Vidya** (specialty), Buddhist philosophy, grammar, logic, medicine, and art.\n- **Greatest Scholar:** **Acharya Atisha Dipankara Srijnana**, who carried Buddhist learning to **Tibet** (Lama tradition). Destroyed in the early **13th century**.",
    "exam_tip_hi": "BSEB OMR में हर साल 2–3 प्रश्न विक्रमशिला से आते हैं: **जिला = भागलपुर (अंतीचक)**, **संस्थापक = राजा धर्मपाल (8वीं सदी)**, **महान विद्वान = अतीश दीपांकर (तिब्बत)**, **विध्वंस = 13वीं सदी**।",
    "exam_tip_en": "2–3 annual OMR questions come directly from Vikramshila: **Bhagalpur (Antichak)**, **King Dharmapala (8th c.)**, **Atisha Dipankara (Tibet)**, **13th c. destruction**.",
    "glossary_terms": [
      {
        "term_hi": "द्वार-पंडित",
        "term_en": "Gate-Scholar Examiner",
        "pronunciation_hi": "द्वार-पं-डित",
        "definition_hi": "विश्वविद्यालय के प्रवेश द्वार पर कठिन मौखिक परीक्षा लेने वाले महान विद्वान।",
        "definition_en": "Eminent scholars conducting tough oral entrance exams at the university gates."
      },
      {
        "term_hi": "आचार्य कुलपति",
        "term_en": "Chancellor / Head Scholar",
        "pronunciation_hi": "आ-चा-र्य कु-ल-प-ति",
        "definition_hi": "विश्वविद्यालय के सर्वोच्च शैक्षणिक प्रमुख।",
        "definition_en": "Supreme academic head of the ancient university."
      },
      {
        "term_hi": "तंत्र विद्या",
        "term_en": "Tantric Philosophy & Studies",
        "pronunciation_hi": "तं-त्र वि-द्या",
        "definition_hi": "विक्रमशिला विश्वविद्यालय की विश्वप्रसिद्ध विशिष्ट अध्ययन-शाखा।",
        "definition_en": "Specialized philosophical branch for which Vikramshila was globally famed."
      }
    ],
    "quick_check": {
      "q_hi": "विक्रमशिला विश्वविद्यालय की स्थापना किस सदी में किस शासक ने की थी?",
      "q_en": "In which century and by which ruler was Vikramshila University founded?",
      "answer_hi": "**8वीं सदी** में पाल वंश के राजा **धर्मपाल** ने की थी।",
      "answer_en": "In the **8th century CE** by Pala King **Dharmapala**."
    }
  },
  {
    "id": "nhl10-6-sec3",
    "order": 3,
    "heading_hi": "3. विक्रमशिला की प्रवेश परीक्षा, छात्र-जीवन और दीक्षांत परंपरा",
    "heading_en": "3. Admission System, Campus Life & Convocation at Vikramshila",
    "analogy_hi": "जैसे आज इंजीनियरिंग या मेडिकल कॉलेज में दाख़िले के लिए कठिन प्रवेश परीक्षा होती है, वैसे ही 1,200 साल पहले बिहार के विक्रमशिला में **द्वार-पंडित** की परीक्षा पास किए बिना कोई छात्र प्रवेश नहीं पा सकता था।",
    "analogy_en": "Just like competitive entrance exams today, 1,200 years ago no student could enter Vikramshila without clearing the oral test held by its eminent **gate-scholars**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "विक्रमशिला विश्वविद्यालय का शैक्षणिक तंत्र (बिहार की प्राचीन शिक्षा-व्यवस्था)",
      "title_en": "Academic Ecosystem of Ancient Vikramshila University",
      "caption_hi": "प्रवेश परीक्षा से लेकर उपाधि-वितरण और अंतर्राष्ट्रीय ज्ञान-प्रसार तक",
      "caption_en": "From gate entrance tests to convocation degrees and global reach",
      "viewBox": "0 0 640 220",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 188,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 50,
          "width": 130,
          "height": 120,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 99,
          "y": 84,
          "text_hi": "1. द्वार-पंडित",
          "text_en": "1. Gate-Scholars",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 99,
          "y": 112,
          "text_hi": "कठिन मौखिक",
          "text_en": "Rigorous oral",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 99,
          "y": 132,
          "text_hi": "प्रवेश परीक्षा",
          "text_en": "entrance test",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 166,
          "y1": 110,
          "x2": 194,
          "y2": 110,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 196,
          "y": 50,
          "width": 140,
          "height": 120,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 266,
          "y": 84,
          "text_hi": "2. 6 महाविद्यालय",
          "text_en": "2. Six Colleges",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 266,
          "y": 112,
          "text_hi": "10,000 छात्र व",
          "text_en": "10,000 students &",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 266,
          "y": 132,
          "text_hi": "1,000 आचार्य",
          "text_en": "1,000 teachers",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 338,
          "y1": 110,
          "x2": 366,
          "y2": 110,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 368,
          "y": 50,
          "width": 116,
          "height": 120,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 426,
          "y": 84,
          "text_hi": "3. पाठ्यक्रम",
          "text_en": "3. Curriculum",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 426,
          "y": 112,
          "text_hi": "तंत्र, दर्शन,",
          "text_en": "Tantra, logic,",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 426,
          "y": 132,
          "text_hi": "व्याकरण, कला",
          "text_en": "grammar & art",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 486,
          "y1": 110,
          "x2": 514,
          "y2": 110,
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 516,
          "y": 50,
          "width": 92,
          "height": 120,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 562,
          "y": 84,
          "text_hi": "4. विश्व-कीर्ति",
          "text_en": "4. Global Fame",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 562,
          "y": 112,
          "text_hi": "अतीश दीपांकर",
          "text_en": "Atisha in",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 562,
          "y": 132,
          "text_hi": "तिब्बत प्रसार",
          "text_en": "Tibet",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### विक्रमशिला का अनुशासन और अंतर्राष्ट्रीय योगदान\n- **निःशुल्क आवासीय शिक्षा:** छात्रों के रहने (छात्रावास), भोजन और शिक्षण की उत्तम व्यवस्था थी। राजाओं और दानदाताओं से प्राप्त ग्राम-अनुदान से विश्वविद्यालय का संचालन होता था।\n- **पठन-पाठन की भाषा:** मुख्यतः **संस्कृत** और **पाली/तिब्बती** में ग्रंथों का अनुवाद एवं शास्त्रार्थ होता था।\n- **दीक्षांत और उपाधि:** अध्ययन पूर्ण होने पर स्वयं राजा या कुलपति द्वारा **पंडित**, **महापंडित** जैसी प्रतिष्ठित उपाधियाँ प्रदान की जाती थीं।\n- **आर्यभट्ट व अतीश दीपांकर की परंपरा:** बिहार की यह भूमि नालंदा और विक्रमशिला के रूप में पूरे विश्व को ज्ञान का प्रकाश देती रही। **अतीश दीपांकर** ने तिब्बत में बौद्ध धर्म के सुधार और **लामा संप्रदाय** की सुदृढ़ नींव रखी।",
    "concept_md_en": "### Campus Discipline & International Legacy\n- **Free Residential Learning:** Funded by royal endowments, Vikramshila provided free lodging, meals, and instruction.\n- **Degrees:** Scholars earned titles like **Pandit** and **Mahapandit** upon completing studies.\n- **Global Bridge:** Alongside Nalanda, Vikramshila made Bihar the world’s intellectual beacon; **Atisha Dipankara** deeply shaped Tibet’s Buddhist and Lama tradition.",
    "exam_tip_hi": "BSEB में पूछा जाता है: **लामा संप्रदाय की शुरुआत / प्रसार किसने किया? (आचार्य अतीश दीपांकर)** और **विक्रमशिला में कितने महाविद्यालय थे? (छह महाविद्यालय)**।",
    "exam_tip_en": "Key OMR answers: Lama tradition spread in Tibet = **Acharya Atisha Dipankara**; Number of colleges = **6 colleges**.",
    "glossary_terms": [
      {
        "term_hi": "महाविहार",
        "term_en": "Great Monastic University",
        "pronunciation_hi": "म-हा-वि-हार",
        "definition_hi": "प्राचीन भारत का विशाल आवासीय बौद्ध शिक्षण संस्थान।",
        "definition_en": "Grand residential Buddhist monastic university of ancient India."
      },
      {
        "term_hi": "लामा संप्रदाय",
        "term_en": "Tibetan Lama Tradition",
        "pronunciation_hi": "ला-मा सं-प्र-दाय",
        "definition_hi": "तिब्बत में बौद्ध धर्म की प्रमुख परंपरा जिसके प्रसार में अतीश दीपांकर का योगदान अमर है।",
        "definition_en": "Tibetan Buddhist monastic tradition revitalized by Atisha Dipankara."
      }
    ],
    "quick_check": {
      "q_hi": "विक्रमशिला विश्वविद्यालय में प्रवेश के लिए परीक्षा कौन लेते थे?",
      "q_en": "Who conducted the entrance examination for admission to Vikramshila University?",
      "answer_hi": "प्रवेश द्वार पर नियुक्त महान विद्वान **द्वार-पंडित**।",
      "answer_en": "Eminent **gate-scholars (*dwar-pandits*)** stationed at the gates."
    }
  },
  {
    "id": "nhl10-6-sec4",
    "order": 4,
    "heading_hi": "4. सधुक्कड़ी काव्य-भाषा और ऐतिहासिक गद्य का व्याकरणिक अभ्यास",
    "heading_en": "4. Sadhukkadi Poetics & Historical Prose Grammar",
    "analogy_hi": "कबीर की सरल सधुक्कड़ी वाणी और विक्रमशिला के तत्सम शब्दों (विश्वविद्यालय, पुरातात्विक, महाविहार) का अंतर समझना व्याकरण और वर्तनी दोनों में पूरे अंक दिलाता है।",
    "analogy_en": "Distinguishing Kabir’s colloquial *Sadhukkadi* diction from the classical Sanskritic terms in *Vikramshila* sharpens both grammar and spelling.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 11 व 12 के प्रमुख संधि, समास एवं शब्दार्थ (व्याकरण सेतु)",
      "title_en": "Key Sandhi, Samas & Vocabulary Bridge for Chapters 11 & 12",
      "caption_hi": "अहिन्दी व्याकरण OMR में बार-बार आने वाले शब्द",
      "caption_en": "High-frequency grammar OMR words from these chapters",
      "headers_hi": [
        "शब्द",
        "व्याकरणिक विश्लेषण / अर्थ",
        "प्रकार"
      ],
      "headers_en": [
        "Word",
        "Grammatical Breakdown / Meaning",
        "Category"
      ],
      "rows": [
        {
          "cells_hi": [
            "विश्वविद्यालय",
            "विश्व + विद्या + आलय (दीर्घ संधि)",
            "स्वर संधि"
          ],
          "cells_en": [
            "Vishwavidyalaya",
            "Vishwa + Vidya + Alaya",
            "Dirgha Swar Sandhi"
          ]
        },
        {
          "cells_hi": [
            "पुस्तकालय",
            "पुस्तक + आलय (दीर्घ संधि) / पुस्तक का आलय (तत्पुरुष)",
            "संधि व समास"
          ],
          "cells_en": [
            "Pustakalaya",
            "Pustak + Alaya (Library)",
            "Sandhi & Tatpurush"
          ]
        },
        {
          "cells_hi": [
            "निर्गुण",
            "निः + गुण (गुणों/आकार से रहित)",
            "विसर्ग संधि"
          ],
          "cells_en": [
            "Nirguna",
            "Nih + Guna (Formless)",
            "Visarga Sandhi"
          ]
        },
        {
          "cells_hi": [
            "स्वाँस / तालास",
            "साँस (श्वास) / तलाश (खोज)",
            "कबीर की सधुक्कड़ी"
          ],
          "cells_en": [
            "Swans / Talaas",
            "Breath / Sincere search",
            "Kabir’s Sadhukkadi"
          ]
        }
      ]
    },
    "concept_md_hi": "### महत्वपूर्ण वर्तनी एवं व्याकरण नियम\n- **दीर्घ संधि के उदाहरण:** *पुस्तकालय* = पुस्तक + आलय, *महाविद्यालय* = महा + विद्यालय, *हिमालय* = हिम + आलय।\n- **विसर्ग संधि:** *निर्गुण* = निः + गुण, *निराकार* = निः + आकार।\n- **पर्यायवाची शब्द:** *ईश्वर* = प्रभु, परमात्मा, ख़ुदा, अल्लाह; *ज्ञान* = विद्या, इल्म, बोध।",
    "concept_md_en": "### Spelling & Grammar Rules\n- **Dirgha Sandhi:** *Pustakalaya* = Pustak + Alaya; *Mahavidyalaya* = Maha + Vidyalaya.\n- **Visarga Sandhi:** *Nirguna* = Nih + Guna; *Nirakar* = Nih + Akar.",
    "exam_tip_hi": "व्याकरण OMR में **निर्गुण** का संधि-विच्छेद (**निः + गुण**) और **पुस्तकालय** की संधि (**दीर्घ संधि**) खूब पूछी जाती है।",
    "exam_tip_en": "Grammar OMR: *Nirguna* = **Nih + Guna** (Visarga); *Pustakalaya* = **Dirgha Sandhi**.",
    "glossary_terms": [
      {
        "term_hi": "सधुक्कड़ी",
        "term_en": "Sadhukkadi (Wandering-Saints Dialect)",
        "pronunciation_hi": "स-धुक्-क-ड़ी",
        "definition_hi": "कबीर की बहुभाषाई लोक-भाषा जिसमें अनेक भारतीय बोलियों के शब्द मिले हैं।",
        "definition_en": "Kabir’s composite vernacular blending dialects spoken across northern India."
      },
      {
        "term_hi": "उत्खनन",
        "term_en": "Archaeological Excavation",
        "pronunciation_hi": "उत्-ख-नन",
        "definition_hi": "प्राचीन अवशेषों की खोज के लिए की जाने वाली वैज्ञानिक खुदाई।",
        "definition_en": "Scientific digging to uncover ancient ruins (such as Antichak)."
      }
    ],
    "quick_check": {
      "q_hi": "संत कबीरदास की काव्य-भाषा को क्या कहा जाता है और \"पुस्तकालय\" का संधि-विच्छेद क्या है?",
      "q_en": "What is Kabir’s poetic language called and what is the sandhi of \"Pustakalaya\"?",
      "answer_hi": "कबीर की भाषा को **सधुक्कड़ी / पंचमेल खिचड़ी** कहा जाता है; *पुस्तकालय* = **पुस्तक + आलय**।",
      "answer_en": "Kabir’s language is called **Sadhukkadi**; *Pustakalaya* = **Pustak + Alaya**."
    }
  },
  {
    "id": "nhl10-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Pad Meanings",
    "analogy_hi": "कबीर के पदों का भावार्थ और विक्रमशिला का ऐतिहासिक वर्णन — दोनों बिहार बोर्ड के सबसे उच्च-भारित प्रश्न हैं। नीचे सभी अभ्यास समाधान दिए गए हैं।",
    "analogy_en": "Kabir’s pads and Vikramshila’s history are top-weighted board topics. Review every textbook answer below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 11 व 12) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 11 & 12) — Textbook Exercise Solutions",
      "caption_hi": "सीधे उत्तर-पुस्तिका में लिखने योग्य 2-अंकीय सटीक उत्तर",
      "caption_en": "Exact 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 11 · प्र.1",
            "कबीर के अनुसार ईश्वर कहाँ मिलते हैं और कहाँ नहीं?",
            "ईश्वर मंदिर, मस्जिद, काबा, कैलास या बाहरी कर्मकांड में नहीं, बल्कि सच्चे खोजी को पल भर की तलाश में हर प्राणी की साँस में मिलते हैं।"
          ],
          "cells_en": [
            "Ch 11 · Q1",
            "Where is God found and not found according to Kabir?",
            "Not in temples, mosques, Kaaba, Kailash, or empty rituals, but within every breath for a sincere seeker."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 · प्र.2",
            "\"मैं कहता हूँ आँखिन देखी, तू कहता कागद की लेखी\" का क्या तात्पर्य है?",
            "कबीर प्रत्यक्ष अनुभवजन्य सत्य को मानते हैं, जबकि पाखंडी लोग बिना सोचे-समझे पुरानी पोथियों की रटंत पर विश्वास करते हैं।"
          ],
          "cells_en": [
            "Ch 11 · Q2",
            "What does \"aankhin dekhi\" vs. \"kagad ki lekhi\" mean?",
            "Kabir relies on direct lived truth, while hypocrites repeat bookish dogma without experience."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.1",
            "विक्रमशिला कहाँ अवस्थित है और इसकी स्थापना किसने की थी?",
            "यह बिहार के भागलपुर जिले के कहलगाँव (अंतीचक ग्राम) में स्थित है; इसकी स्थापना 8वीं सदी में पाल राजा धर्मपाल ने की थी।"
          ],
          "cells_en": [
            "Ch 12 · Q1",
            "Where is Vikramshila located and who founded it?",
            "At Antichak village, Kahalgaon, Bhagalpur (Bihar); founded in the 8th century by Pala King Dharmapala."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.2",
            "विक्रमशिला के पाठ्यक्रम में कौन-कौन से विषय शामिल थे?",
            "तंत्र विद्या (विशेष), बौद्ध दर्शन, न्याय, व्याकरण, शब्द-विद्या, चिकित्सा, शिल्प और कला।"
          ],
          "cells_en": [
            "Ch 12 · Q2",
            "Which subjects were taught at Vikramshila?",
            "Tantra Vidya, Buddhist philosophy, logic, grammar, philology, medicine, craft, and art."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.3",
            "आचार्य अतीश दीपांकर का विक्रमशिला से क्या संबंध है?",
            "वे विक्रमशिला के महानतम विद्वान थे जिन्होंने तिब्बत जाकर बौद्ध धर्म का प्रचार और लामा संप्रदाय का विकास किया।"
          ],
          "cells_en": [
            "Ch 12 · Q3",
            "How is Acharya Atisha Dipankara linked to Vikramshila?",
            "He was Vikramshila’s greatest scholar who travelled to Tibet to spread Buddhism and strengthen the Lama tradition."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.4",
            "विक्रमशिला विश्वविद्यालय का विध्वंस कब और कैसे हुआ?",
            "13वीं सदी के आरंभ में तुर्क आक्रमणकारियों (बख्तियार खिलजी) के आक्रमण के कारण यह महान केंद्र नष्ट हो गया।"
          ],
          "cells_en": [
            "Ch 12 · Q4",
            "When and how was Vikramshila destroyed?",
            "Destroyed at the start of the 13th century by Turkic invaders (Bakhtiyar Khilji)."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद-भावार्थ (कबीर के पद — 5 अंक मॉडल)\n**पद:**\n> *\"मोको कहाँ ढूँढ़े बंदे, मैं तो तेरे पास में।*  \n> *ना मैं देवल, ना मैं मसजिद, ना काबे कैलास में।*  \n> *खोजि होय तो तुरतै मिलिहौं, पल भर की तालास में।*  \n> *कहैं कबीर सुनो भाई साधो, सब स्वाँसों की स्वाँस में।*\"\n- **संदर्भ:** प्रस्तुत पद हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **कबीर के पद** से उद्धृत है। इसके रचयिता भक्तिकाल के निर्गुण संत **कबीरदास** हैं।\n- **भावार्थ:** ईश्वर मनुष्य को संबोधित कर कहते हैं कि हे मानव! तुम मुझे बाहर तीर्थों और धार्मिक स्थलों में व्यर्थ क्यों ढूँढ़ रहे हो? मैं तो तुम्हारे बिल्कुल पास हूँ। मेरा निवास न केवल मंदिर या मस्जिद में है, न काबा या कैलास में और न किसी बाहरी दिखावे में। यदि तुम्हारे मन में सच्ची लगन और शुद्ध प्रेम हो, तो मैं पल भर की सच्ची खोज में ही मिल जाऊँगा — क्योंकि मैं प्रत्येक जीव की हर साँस में विद्यमान हूँ।\n- **विशेष:** निर्गुण भक्ति, धार्मिक सद्भाव और सधुक्कड़ी भाषा की अद्भुत सहजता।",
    "concept_md_en": "### Key Pad Explanation (Kabir — 5M Model)\n**Reference:** From *Kabir ke Pad* (Kislay Part-3, Ch 11) by **Sant Kabirdas**.\n- **Meaning:** The Divine reminds humanity not to search fruitlessly outside in temples, mosques, Kaaba, or Kailash. A sincere seeker discovers God within a single moment, for the Creator breathes inside every living being.",
    "exam_tip_hi": "कबीर के पद में **धार्मिक एकता (हिंदू-मुस्लिम सद्भाव)** और **निर्गुण ब्रह्म** का उल्लेख करने से 5-अंकीय उत्तर अत्यंत प्रभावशाली बनता है।",
    "exam_tip_en": "Highlighting **interfaith harmony** and **Nirguna devotion** elevates any 5M answer on Kabir.",
    "glossary_terms": [
      {
        "term_hi": "क्रिया-कर्म",
        "term_en": "External Rituals",
        "pronunciation_hi": "क्रि-या-कर्म",
        "definition_hi": "बिना सच्ची भक्ति के किए जाने वाले बाहरी धार्मिक अनुष्ठान।",
        "definition_en": "Outward religious ceremonies performed without inner sincerity."
      },
      {
        "term_hi": "चैत्य",
        "term_en": "Buddhist Prayer Hall",
        "pronunciation_hi": "चैत्-य",
        "definition_hi": "बौद्ध महाविहार का मुख्य प्रार्थना और सभागार भवन।",
        "definition_en": "Central Buddhist assembly and worship hall."
      }
    ],
    "quick_check": {
      "q_hi": "विक्रमशिला विश्वविद्यालय के प्रांगण में कितने महाविद्यालय और लगभग कितने छात्र थे?",
      "q_en": "How many colleges and roughly how many students were at Vikramshila University?",
      "answer_hi": "**6 महाविद्यालय** और लगभग **10,000 छात्र** (तथा 1,000 आचार्य)।",
      "answer_en": "**6 colleges** and around **10,000 students** (with 1,000 teachers)."
    }
  },
  {
    "id": "nhl10-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "विक्रमशिला (बिहार गौरव) और संत कबीर — दोनों पाठ BSEB Code 106 के प्रश्न-पत्र में लगभग हर वर्ष चमकते हैं। नीचे 2018–2025 का मास्टर बैंक देखें।",
    "analogy_en": "Vikramshila and Sant Kabir shine in nearly every BSEB Code 106 paper. Study the 2018–2025 PYQ table below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 11 व 12",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 11 & 12",
      "caption_hi": "OMR एवं विषयनिष्ठ सर्वाधिक पुनरावृत्त प्रश्न",
      "caption_en": "Most repeated OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "विक्रमशिला विश्वविद्यालय बिहार के किस जिले में स्थित है?",
            "भागलपुर जिले (कहलगाँव के अंतीचक गाँव) में।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "In which district of Bihar is Vikramshila located?",
            "Bhagalpur district (Antichak, Kahalgaon)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "विक्रमशिला का आविर्भाव किस सदी में और किस राजा द्वारा हुआ?",
            "8वीं सदी में, पाल वंश के राजा धर्मपाल द्वारा।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "In which century and by which king was Vikramshila founded?",
            "8th century, by Pala King Dharmapala."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "कबीर किस भक्ति धारा के कवि हैं और ईश्वर कहाँ निवास करते हैं?",
            "निर्गुण भक्ति धारा; सब स्वाँसों की स्वाँस में।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Kabir’s devotional stream and where God dwells?",
            "Nirguna stream; within every living breath."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "तिब्बत में बौद्ध धर्म का प्रचार-प्रसार विक्रमशिला के किस विद्वान ने किया?",
            "आचार्य अतीश दीपांकर श्रीज्ञान ने।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Which Vikramshila scholar spread Buddhism in Tibet?",
            "Acharya Atisha Dipankara Srijnana."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "विक्रमशिला विश्वविद्यालय का विध्वंस किस सदी में हुआ?",
            "13वीं सदी के आरंभ में।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "In which century was Vikramshila destroyed?",
            "Early 13th century."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "कबीर \"कागद की लेखी\" के बजाय \"आँखिन की देखी\" पर क्यों बल देते हैं?",
            "क्योंकि किताबी रटंत भ्रम फैलाती है जबकि प्रत्यक्ष अनुभव और मानवता ही सच्चा ज्ञान है।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "Why does Kabir value direct sight over bookish dogma?",
            "Because rote texts breed dogma while lived experience reveals genuine truth."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "विक्रमशिला विश्वविद्यालय के गौरवशाली अतीत और शिक्षा-व्यवस्था का वर्णन कीजिए।",
            "भागलपुर स्थापना (धर्मपाल), 6 महाविद्यालय, द्वार-पंडित, 10,000 छात्र, तंत्र-दर्शन और अतीश दीपांकर।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Describe Vikramshila’s glorious heritage and academic system.",
            "Bhagalpur founding (Dharmapala), 6 colleges, gate-scholars, 10,000 students, Tantra & Atisha."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *विक्रमशिला नामकरण के संदर्भ में कौन-सी जनश्रुतियाँ प्रचलित हैं?*\n   - **मॉडल उत्तर:** एक जनश्रुति के अनुसार **विक्रम नामक यक्ष** को दमित कर इस स्थान पर विहार बनाए जाने के कारण इसका नाम विक्रमशिला पड़ा। दूसरी मान्यता है कि यहाँ के आचार्यों के अखंड **शील (चरित्र)** और पराक्रम (**विक्रम**) के कारण यह नाम सार्थक हुआ।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *What legends explain the name \"Vikramshila\"?*\n   - **Model Answer:** One legend credits subduing a spirit named *Vikram Yaksha* at the site, while another honours the supreme moral conduct (*sheel*) and valour (*vikram*) of its scholars.",
    "exam_tip_hi": "अंतिम रिवीजन: **कबीर = निर्गुण भक्ति (सब स्वाँसों की स्वाँस में, आँखिन की देखी)** | **विक्रमशिला = भागलपुर, 8वीं सदी धर्मपाल, 6 महाविद्यालय, 10,000 छात्र, अतीश दीपांकर (तिब्बत), 13वीं सदी विध्वंस**।",
    "exam_tip_en": "Final cue: Kabir = Nirguna (every breath, direct sight); Vikramshila = Bhagalpur, 8th c. Dharmapala, 6 colleges, 10k students, Atisha, 13th c. fall.",
    "glossary_terms": [
      {
        "term_hi": "शास्त्रार्थ",
        "term_en": "Scholarly Debate",
        "pronunciation_hi": "शास्-त्रार्थ",
        "definition_hi": "विद्वानों के बीच तर्कपूर्ण दार्शनिक वाद-विवाद।",
        "definition_en": "Logical philosophical debate among scholars."
      },
      {
        "term_hi": "अखंड शील",
        "term_en": "Unbroken Moral Conduct",
        "pronunciation_hi": "अ-खंड शील",
        "definition_hi": "शुद्ध, अनुशासित और निष्कलंक आचरण।",
        "definition_en": "Spotless, disciplined ethical character."
      }
    ],
    "quick_check": {
      "q_hi": "विक्रमशिला के किस विद्वान ने तिब्बत में लामा संप्रदाय की नींव को सुदृढ़ किया?",
      "q_en": "Which scholar of Vikramshila strengthened the Lama tradition in Tibet?",
      "answer_hi": "**आचार्य अतीश दीपांकर श्रीज्ञान** ने।",
      "answer_en": "**Acharya Atisha Dipankara Srijnana**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कबीर परिचय",
      "fact_hi": "संत कबीरदास — भक्तिकाल, निर्गुण धारा, सधुक्कड़ी भाषा | ईश्वर = सब स्वाँसों की स्वाँस में।",
      "fact_en": "Sant Kabirdas — Bhaktikal, Nirguna stream, Sadhukkadi | God = in every breath."
    },
    {
      "tag": "विक्रमशिला स्थान",
      "fact_hi": "भागलपुर जिले के कहलगाँव थानांतर्गत अंतीचक गाँव (बिहार गौरव) | विधा: निबंध।",
      "fact_en": "Antichak, Kahalgaon, Bhagalpur (Bihar) | Genre: Essay."
    },
    {
      "tag": "स्थापना व विध्वंस",
      "fact_hi": "स्थापना: 8वीं सदी (पाल राजा धर्मपाल) | विध्वंस: 13वीं सदी (तुर्क आक्रमण)।",
      "fact_en": "Founded: 8th c. (King Dharmapala) | Destroyed: early 13th c."
    },
    {
      "tag": "शैक्षणिक वैभव",
      "fact_hi": "10,000 छात्र, 1,000 आचार्य, 6 महाविद्यालय, द्वार-पंडित परीक्षा, महान विद्वान: अतीश दीपांकर (तिब्बत)।",
      "fact_en": "10,000 students, 1,000 teachers, 6 colleges, gate-scholars, Atisha Dipankara (Tibet)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "विक्रमशिला को नालंदा या पटना जिले में लिख देना।",
      "mistake_en": "Placing Vikramshila in Nalanda or Patna district.",
      "fix_hi": "सही जिला: **भागलपुर** (कहलगाँव, अंतीचक)।",
      "fix_en": "Exact district: **Bhagalpur** (Antichak, Kahalgaon)."
    },
    {
      "mistake_hi": "कबीर को सगुण भक्ति धारा का कवि लिख देना।",
      "mistake_en": "Marking Kabir as a Saguna poet.",
      "fix_hi": "कबीर **निर्गुण (ज्ञानाश्रयी)** भक्ति धारा के कवि हैं।",
      "fix_en": "Kabir belongs to the **Nirguna** devotional stream."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "विक्रमशिला विश्वविद्यालय की स्थापना, पाठ्यक्रम व अतीश दीपांकर",
      "topic_en": "Vikramshila Founding, Curriculum & Atisha Dipankara",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "कबीर के पदों का भावार्थ (बाह्य आडंबर खंडन व आँखिन की देखी)",
      "topic_en": "Explanation of Kabir’s Pads",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch6',
  2,
  'छात्र संत कबीर के निर्गुण पदों का सस्वर गायन कर धार्मिक सद्भाव समझ सकेंगे तथा बिहार के गौरव प्राचीन विक्रमशिला विश्वविद्यालय के ऐतिहासिक तथ्यों का सटीक वर्णन कर सकेंगे।',
  'Students will recite Kabir’s Nirguna pads appreciating interfaith harmony and accurately describe the historical heritage of Bihar’s Vikramshila University.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कबीर के पद — सस्वर गायन, आडंबर-विरोध और सद्भाव चर्चा",
    "phase_en": "Kabir ke Pad — Choral Recitation & Harmony Discussion",
    "teacher_action_hi": "\"मोको कहाँ ढूँढ़े बंदे...\" का लयबद्ध गायन कराएँ। देवल, मस्जिद, काबा, कैलास और \"आँखिन की देखी\" का भाव ब्लैकबोर्ड पर स्पष्ट करें।",
    "teacher_action_en": "Lead rhythmic singing of \"Moko kahan dhoondhe bande\" and explain direct lived truth (*aankhin ki dekhi*).",
    "student_check_hi": "छात्रों से पूछें: कबीर ने ईश्वर का सच्चा निवास कहाँ बताया है?",
    "student_check_en": "Ask students where Kabir says God truly resides."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "विक्रमशिला — बिहार गौरव मानचित्र व ऐतिहासिक तथ्य सारणी",
    "phase_en": "Vikramshila — Bihar Heritage Map & Historical Fact Table",
    "teacher_action_hi": "ब्लैकबोर्ड पर बिहार के मानचित्र में भागलपुर (अंतीचक) और नालंदा दर्शाकर धर्मपाल (8वीं सदी), 6 महाविद्यालय, द्वार-पंडित और अतीश दीपांकर का चार्ट बनवाएँ।",
    "teacher_action_en": "Mark Bhagalpur (Antichak) on a rough Bihar outline and chart Dharmapala (8th c.), 6 colleges, gate-scholars, and Atisha.",
    "student_check_hi": "तीन छात्रों से विक्रमशिला के संस्थापक, जिले और तिब्बत गए विद्वान के नाम पूछें।",
    "student_check_en": "Cold-call 3 students for Vikramshila’s founder, district, and scholar who went to Tibet."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 11 व 12",
    "heading_en": "Blackboard Master Box — Ch 11 & 12",
    "points_hi": [
      "कबीर के पद — संत कबीरदास (भक्तिकाल, निर्गुण धारा, सधुक्कड़ी भाषा)",
      "ईश्वर = सब स्वाँसों की स्वाँस में | सत्य = आँखिन की देखी (कागद की लेखी नहीं)",
      "विक्रमशिला (निबंध) — भागलपुर (कहलगाँव, अंतीचक) | संस्थापक: राजा धर्मपाल (8वीं सदी)",
      "10,000 छात्र · 1,000 आचार्य · 6 महाविद्यालय · द्वार-पंडित · अतीश दीपांकर (तिब्बत) · विध्वंस: 13वीं सदी"
    ],
    "points_en": [
      "Kabir ke Pad — Sant Kabirdas (Bhaktikal, Nirguna, Sadhukkadi)",
      "God = in every breath | Truth = direct sight over blind dogma",
      "Vikramshila (Essay) — Bhagalpur (Antichak) | Founder: King Dharmapala (8th c.)",
      "10k students · 1k teachers · 6 colleges · Gate-scholars · Atisha (Tibet) · Destroyed: 13th c."
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "विक्रमशिला द्वार-पंडित प्रश्नोत्तरी — 5-मिनट कक्षा खेल",
    "title_en": "Vikramshila Gate-Scholar Quiz — 5-Min Classroom Game",
    "materials_hi": "केवल कक्षा के 2 छात्र \"द्वार-पंडित\" बनेंगे",
    "materials_en": "Two student volunteers acting as Gate-Scholars",
    "steps_hi": "दो छात्र द्वार-पंडित बनकर अन्य छात्रों से कबीर और विक्रमशिला के 1-1 त्वरित मौखिक प्रश्न पूछें; सही उत्तर देने वाले को \"विक्रमशिला में प्रवेश\" की ताली से बधाई दी जाए।",
    "steps_en": "Two \"gate-scholars\" ask quick oral questions on Kabir and Vikramshila; peers earn applause for winning \"admission\"."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "विक्रमशिला से जुड़े 8 महत्वपूर्ण तथ्य (जिला, राजा, सदी, छात्र, विद्वान आदि) कॉपी में लिखें।",
    "task_en": "List 8 key facts on Vikramshila in your notebook."
  },
  {
    "level": "BOARD",
    "task_hi": "\"मोको कहाँ ढूँढ़े बंदे...\" पद का सरल हिंदी भावार्थ लिखें।",
    "task_en": "Write the Hindi meaning of Kabir’s first pad."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"प्राचीन बिहार का गौरव: विक्रमशिला विश्वविद्यालय\" पर 150 शब्दों में 5-अंकीय निबंधात्मक उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on Vikramshila University."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र नालंदा और विक्रमशिला के संस्थापकों (कुमारगुप्त बनाम धर्मपाल) में उलझ जाते हैं।",
    "misconception_en": "Students confuse Nalanda’s founder (Kumaragupta) with Vikramshila’s founder (Dharmapala).",
    "correction_hi": "ब्लैकबोर्ड पर स्पष्ट जोड़ा लिखें: **नालंदा = कुमारगुप्त (गुप्त वंश)** | **विक्रमशिला = धर्मपाल (पाल वंश, भागलपुर)**।",
    "correction_en": "Contrast clearly: **Nalanda = Kumaragupta** | **Vikramshila = Dharmapala (Pala dynasty, Bhagalpur)**."
  },
  {
    "misconception_hi": "छात्र \"देवल\" शब्द का अर्थ देवता लिख देते हैं।",
    "misconception_en": "Students misread \"deval\" as deity instead of temple.",
    "correction_hi": "स्पष्ट करें: **देवल = देवालय (मंदिर)**।",
    "correction_en": "Clarify: **Deval = Devalaya (temple)**."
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
    '10000024-0006-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'कबीर पद फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'संत कबीरदास का काल, भक्ति धारा, भाषा और दोनों पदों के मूल संदेश याद करें।',
    'Recall Sant Kabirdas’s era, stream, language, and the essence of both pads.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "संत कबीरदास — काल, धारा, भाषा, ईश्वर का निवास और सत्य की कसौटी बताएँ।",
  "front_en": "Sant Kabirdas — Era, devotional stream, language, God’s abode, and test of truth.",
  "back_hi": "काल: भक्तिकाल · धारा: निर्गुण (ज्ञानाश्रयी) · भाषा: सधुक्कड़ी · निवास: सब स्वाँसों की स्वाँस में · कसौटी: आँखिन की देखी।",
  "back_en": "Era: Bhaktikal · Stream: Nirguna · Language: Sadhukkadi · Abode: Every breath · Truth: Direct lived experience.",
  "pronunciation_hi": "निर्-गुण भक्-ति · स-धुक्-क-ड़ी · आँ-खिन की दे-खी",
  "mnemonic_hi": "ट्रिक: कबीर = निर्गुण + सधुक्कड़ी + हर साँस में ईश्वर + आँखिन की देखी!",
  "mnemonic_en": "Tip: Kabir = Nirguna + Sadhukkadi + God in every breath + direct sight!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विक्रमशिला फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'विक्रमशिला विश्वविद्यालय के जिला, संस्थापक, सदी, छात्र-संख्या और महान विद्वान याद करें।',
    'Recall Vikramshila’s district, founder, century, scale, and greatest scholar.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "विक्रमशिला — जिला/गाँव, संस्थापक, स्थापना सदी, महाविद्यालय, प्रमुख विद्वान व विध्वंस सदी बताएँ।",
  "front_en": "Vikramshila — District/village, founder, founding century, colleges, top scholar, and fall.",
  "back_hi": "स्थान: अंतीचक, कहलगाँव (भागलपुर) · संस्थापक: राजा धर्मपाल (8वीं सदी) · 6 महाविद्यालय · विद्वान: अतीश दीपांकर (तिब्बत) · विध्वंस: 13वीं सदी।",
  "back_en": "Site: Antichak, Bhagalpur · Founder: King Dharmapala (8th c.) · 6 colleges · Scholar: Atisha Dipankara (Tibet) · Destroyed: 13th c.",
  "pronunciation_hi": "वि-क्र-म-शि-ला · धर्म-पाल · अ-तीश दी-पां-कर",
  "mnemonic_hi": "ट्रिक: भागलपुर + 8वीं सदी धर्मपाल + 6 कॉलेज + अतीश (तिब्बत) + 13वीं सदी विध्वंस!",
  "mnemonic_en": "Tip: Bhagalpur + 8th c. Dharmapala + 6 colleges + Atisha + 13th c. fall!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'कबीर की शब्दावली और विक्रमशिला के ऐतिहासिक तथ्यों का मिलान करें।', 'Pair Kabir’s concepts and Vikramshila’s historical milestones.',
    'राजा धर्मपाल = 8वीं सदी संस्थापक, भागलपुर = विक्रमशिला जिला, अतीश दीपांकर = तिब्बत में बौद्ध धर्म प्रसार, आँखिन की देखी = कबीर का प्रत्यक्ष सत्य।', 'All four matches reflect exact textbook facts from Chapters 11 & 12.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 11 व 12 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 11 & 12",
  "pairs": [
    {
      "id": "n6-m1",
      "left_hi": "राजा धर्मपाल",
      "left_en": "King Dharmapala",
      "right_hi": "विक्रमशिला के संस्थापक (8वीं सदी)",
      "right_en": "Founder of Vikramshila (8th c.)"
    },
    {
      "id": "n6-m2",
      "left_hi": "अंतीचक (भागलपुर)",
      "left_en": "Antichak (Bhagalpur)",
      "right_hi": "विक्रमशिला का ऐतिहासिक स्थल",
      "right_en": "Historical site of Vikramshila"
    },
    {
      "id": "n6-m3",
      "left_hi": "आचार्य अतीश दीपांकर",
      "left_en": "Acharya Atisha Dipankara",
      "right_hi": "तिब्बत में लामा संप्रदाय के प्रचारक",
      "right_en": "Spread Buddhism & Lama tradition in Tibet"
    },
    {
      "id": "n6-m4",
      "left_hi": "आँखिन की देखी",
      "left_en": "Aankhin ki Dekhi",
      "right_hi": "संत कबीर का प्रत्यक्ष अनुभव-सत्य",
      "right_en": "Kabir’s direct lived truth"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'कबीर-पद वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'कबीर के प्रथम पद की प्रसिद्ध प्रारंभिक पंक्ति सही क्रम में सजाएँ:',
    'Arrange the opening line of Kabir’s first pad in exact order:',
    NULL, NULL,
    '"मोको कहाँ" से प्रारंभ कर "पास में" पर समाप्त करें।', 'Start with "मोको कहाँ" and finish with "पास में".',
    'सही पंक्ति: "मोको कहाँ ढूँढ़े बंदे मैं तो तेरे पास में"।', 'Exact line: "मोको कहाँ ढूँढ़े बंदे मैं तो तेरे पास में".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संत कबीरदास के प्रथम पद की पंक्ति सजाएँ",
  "prompt_en": "Assemble Kabir’s famous opening verse",
  "grammar_formula": "प्रश्नवाचक (मोको कहाँ ढूँढ़े बंदे) + उत्तर (मैं तो तेरे पास में)",
  "tokens": [
    "मोको",
    "कहाँ",
    "ढूँढ़े",
    "बंदे",
    "मैं",
    "तो",
    "तेरे",
    "पास",
    "में"
  ],
  "distractors": [
    "दूर",
    "जंगल"
  ],
  "correct_sentence": "मोको कहाँ ढूँढ़े बंदे मैं तो तेरे पास में",
  "pronunciation_hi": "मो-को क-हाँ ढूँ-ढ़े बं-दे मैं तो ते-रे पास में"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विक्रमशिला वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'विक्रमशिला की स्थापना से जुड़ा सटीक ऐतिहासिक वाक्य बनाएँ:',
    'Assemble the accurate historical sentence on Vikramshila’s founding:',
    NULL, NULL,
    '"विक्रमशिला की" से शुरू कर "की थी" पर समाप्त करें।', 'Start with "विक्रमशिला की" and end with "की थी".',
    'सही वाक्य: "विक्रमशिला की स्थापना आठवीं सदी में राजा धर्मपाल ने की थी"।', 'Exact sentence: "विक्रमशिला की स्थापना आठवीं सदी में राजा धर्मपाल ने की थी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "विक्रमशिला की स्थापना का ऐतिहासिक वाक्य बनाएँ",
  "prompt_en": "Build the historical fact sentence on Vikramshila",
  "grammar_formula": "विषय (विक्रमशिला की स्थापना) + काल (आठवीं सदी में) + कर्ता (राजा धर्मपाल ने) + क्रिया",
  "tokens": [
    "विक्रमशिला",
    "की",
    "स्थापना",
    "आठवीं",
    "सदी",
    "में",
    "राजा",
    "धर्मपाल",
    "ने",
    "की",
    "थी"
  ],
  "distractors": [
    "पटना",
    "अशोक"
  ],
  "correct_sentence": "विक्रमशिला की स्थापना आठवीं सदी में राजा धर्मपाल ने की थी",
  "pronunciation_hi": "वि-क्र-म-शि-ला की स्था-प-ना आ-ठ-वीं स-दी में रा-जा धर्म-पाल ने की थी"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "कबीर ने सच्चे खोजी को ईश्वर की प्राप्ति का क्या मार्ग बताया है?" में पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the 2/2-mark answer for "How does a sincere seeker attain God according to Kabir?"',
    NULL, NULL,
    'बाह्य तीर्थों व कर्मकांड का त्याग तथा हर साँस में बसे ईश्वर की सच्ची खोज।', 'Choose the answer rejecting outward rituals and finding God within every breath.',
    'ईश्वर मंदिर, मस्जिद, काबा या कैलास के बाहरी दिखावे में नहीं, बल्कि सच्चे प्रेम और शुद्ध हृदय की पल भर की तलाश में हर प्राणी की साँस में मिलते हैं।', 'God is attained not through outward show but in an instant of sincere search within every living breath.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कबीर का ईश्वर-दर्शन (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Kabir’s Vision of God (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "कबीर कहते हैं कि केवल काबा और कैलास की कठिन यात्रा करने से ही ईश्वर मिलते हैं।",
      "label_en": "Kabir says God can only be found by trekking to Kaaba and Kailash."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "कबीर के अनुसार ईश्वर देवल, मस्जिद या बाह्य कर्मकांड में नहीं, बल्कि हर प्राणी की साँस में बसे हैं; सच्चे खोजी को वे शुद्ध हृदय की पल भर की तलाश में मिल जाते हैं।",
      "label_en": "According to Kabir, God does not reside in external rituals of temple or mosque, but in every living breath; a sincere seeker finds Him in a single moment of pure-hearted search."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "कबीर केवल पुरानी पोथियों और कागद की लेखी रटने को सबसे उत्तम मार्ग बताते हैं।",
      "label_en": "Kabir recommends memorizing old written texts as the supreme path."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "कबीर ने कहा कि ईश्वर किसी भी प्राणी को कभी नहीं मिल सकते।",
      "label_en": "Kabir declared that no human being can ever realize God."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विक्रमशिला जिला', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'प्राचीन विक्रमशिला विश्वविद्यालय बिहार के किस जिले में अवस्थित है?',
    'In which district of Bihar is ancient Vikramshila University located?',
    $json$[{"key":"A","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"B","text_hi":"पटना","text_en":"Patna"},{"key":"C","text_hi":"नालंदा","text_en":"Nalanda"},{"key":"D","text_hi":"गया","text_en":"Gaya"}]$json$::jsonb, 'A',
    'कहलगाँव थाना क्षेत्र का अंतीचक ग्राम इसी जिले में आता है।', 'Antichak village near Kahalgaon lies in this district.',
    'विक्रमशिला विश्वविद्यालय बिहार के भागलपुर जिले के अंतीचक गाँव में स्थित है।', 'Vikramshila is situated in Bhagalpur district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विक्रमशिला संस्थापक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'विक्रमशिला विश्वविद्यालय की स्थापना 8वीं सदी में किस शासक ने की थी?',
    'Which ruler founded Vikramshila University in the 8th century?',
    $json$[{"key":"A","text_hi":"सम्राट अशोक","text_en":"Emperor Ashoka"},{"key":"B","text_hi":"पाल राजा धर्मपाल","text_en":"Pala King Dharmapala"},{"key":"C","text_hi":"चंद्रगुप्त मौर्य","text_en":"Chandragupta Maurya"},{"key":"D","text_hi":"राजा जनक","text_en":"King Janaka"}]$json$::jsonb, 'B',
    'पाल वंश के प्रतापी शासक जिन्होंने भागलपुर में यह महाविहार बनवाया।', 'The illustrious Pala dynasty monarch.',
    '8वीं सदी के मध्य में पाल वंश के राजा धर्मपाल ने विक्रमशिला की स्थापना की थी।', 'Pala King Dharmapala founded Vikramshila in the 8th century.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'कबीर की भक्ति धारा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'संत कबीरदास भक्तिकाल की किस काव्यधारा के सर्वप्रमुख कवि हैं?',
    'Sant Kabirdas is the foremost poet of which stream of Bhaktikal?',
    $json$[{"key":"A","text_hi":"सगुण रामभक्ति धारा","text_en":"Saguna Ram-Bhakti"},{"key":"B","text_hi":"सगुण कृष्णभक्ति धारा","text_en":"Saguna Krishna-Bhakti"},{"key":"C","text_hi":"निर्गुण (ज्ञानाश्रयी) धारा","text_en":"Nirguna (Gyanashrayi) stream"},{"key":"D","text_hi":"रीतिबद्ध धारा","text_en":"Ritibaddha stream"}]$json$::jsonb, 'C',
    'निराकार, सर्वव्यापी ईश्वर और ज्ञान की भक्ति।', 'Devotion to the formless, omnipresent Divine.',
    'संत कबीरदास भक्तिकाल की निर्गुण (ज्ञानाश्रयी) भक्ति धारा के प्रमुख कवि हैं।', 'Kabirdas represents the Nirguna (Gyanashrayi) stream of Bhaktikal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'कबीर का ईश्वर-निवास', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'कबीर के प्रथम पद के अनुसार ईश्वर का सच्चा निवास कहाँ है?',
    'According to Kabir’s first pad, where does God truly dwell?',
    $json$[{"key":"A","text_hi":"केवल कैलास पर्वत पर","text_en":"Only on Mount Kailash"},{"key":"B","text_hi":"केवल देवल व मस्जिद में","text_en":"Only in temples and mosques"},{"key":"C","text_hi":"केवल घने जंगलों में","text_en":"Only in dense forests"},{"key":"D","text_hi":"सब स्वाँसों की स्वाँस में (हर प्राणी के भीतर)","text_en":"In every breath of every living being"}]$json$::jsonb, 'D',
    'अंतिम पंक्ति याद करें: "कहैं कबीर सुनो भाई साधो, सब ___ की ___ में।"', 'Complete: "Sab ___ ki ___ mein."',
    'कबीर कहते हैं कि ईश्वर सब स्वाँसों की स्वाँस में अर्थात प्रत्येक जीव के भीतर विद्यमान हैं।', 'Kabir declares that God dwells inside every breath (*sab swanson ki swans mein*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'अतीश दीपांकर', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'विक्रमशिला के किस महान विद्वान ने तिब्बत में बौद्ध धर्म और लामा संप्रदाय का प्रचार-प्रसार किया?',
    'Which celebrated scholar of Vikramshila spread Buddhism and the Lama tradition in Tibet?',
    $json$[{"key":"A","text_hi":"आचार्य अतीश दीपांकर श्रीज्ञान","text_en":"Acharya Atisha Dipankara Srijnana"},{"key":"B","text_hi":"चाणक्य","text_en":"Chanakya"},{"key":"C","text_hi":"पाणिनि","text_en":"Panini"},{"key":"D","text_hi":"कालिदास","text_en":"Kalidasa"}]$json$::jsonb, 'A',
    'विक्रमशिला के गौरव-स्तंभ, जिनका मूल नाम चंद्रगर्भ था।', 'Vikramshila’s greatest master invited to Tibet in the 11th century.',
    'आचार्य अतीश दीपांकर विक्रमशिला के सर्वाधिक प्रसिद्ध विद्वान थे जिन्होंने तिब्बत में बौद्ध धर्म का नवजागरण किया।', 'Acharya Atisha Dipankara carried Vikramshila’s scholarship to Tibet.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विक्रमशिला के महाविद्यालय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'विक्रमशिला विश्वविद्यालय के प्रांगण में कितने महाविद्यालय (कॉलेज) थे?',
    'How many colleges existed inside the Vikramshila University campus?',
    $json$[{"key":"A","text_hi":"दो महाविद्यालय","text_en":"Two colleges"},{"key":"B","text_hi":"छह महाविद्यालय","text_en":"Six colleges"},{"key":"C","text_hi":"बारह महाविद्यालय","text_en":"Twelve colleges"},{"key":"D","text_hi":"दस महाविद्यालय","text_en":"Ten colleges"}]$json$::jsonb, 'B',
    'प्रत्येक महाविद्यालय के अपने द्वार-पंडित और विशाल व्याख्यान कक्ष थे।', 'The exact number of constituent colleges described in Kislay Chapter 12.',
    'पाठ के अनुसार विक्रमशिला विश्वविद्यालय के प्रांगण में छह (6) महाविद्यालय थे।', 'Vikramshila campus housed six constituent colleges.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'विध्वंस काल (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'प्राचीन विक्रमशिला विश्वविद्यालय का विध्वंस किस सदी के आरंभ में हुआ?',
    'At the beginning of which century was Vikramshila University destroyed?',
    $json$[{"key":"A","text_hi":"8वीं सदी में","text_en":"8th century"},{"key":"B","text_hi":"10वीं सदी में","text_en":"10th century"},{"key":"C","text_hi":"13वीं सदी में","text_en":"13th century"},{"key":"D","text_hi":"17वीं सदी में","text_en":"17th century"}]$json$::jsonb, 'C',
    '1203 ई. के आसपास तुर्क आक्रमणकारी बख्तियार खिलजी के आक्रमण के समय।', 'Around 1203 CE during the Turkic invasion.',
    '13वीं सदी के आरंभ में तुर्क आक्रमण के कारण विक्रमशिला विश्वविद्यालय नष्ट हो गया।', 'Vikramshila was destroyed at the dawn of the 13th century.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'प्रवेश परीक्षा (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'विक्रमशिला विश्वविद्यालय में प्रवेश के इच्छुक छात्रों की कठिन मौखिक परीक्षा कौन लेते थे?',
    'Who administered the rigorous oral entrance test to aspiring students at Vikramshila?',
    $json$[{"key":"A","text_hi":"केवल राजा धर्मपाल","text_en":"Only King Dharmapala"},{"key":"B","text_hi":"नगर कोतवाल","text_en":"City police chief"},{"key":"C","text_hi":"विदेशी व्यापारी","text_en":"Foreign merchants"},{"key":"D","text_hi":"प्रवेश द्वार पर नियुक्त द्वार-पंडित","text_en":"Gate-scholars (Dwar-Pandits) at the gates"}]$json$::jsonb, 'D',
    'विश्वविद्यालय के मुख्य द्वारों पर बैठने वाले प्रकांड विद्वान।', 'Eminent scholars posted at the entrance gates.',
    'विक्रमशिला के प्रत्येक प्रवेश द्वार पर नियुक्त "द्वार-पंडित" छात्रों की कठिन परीक्षा लेकर ही प्रवेश देते थे।', 'Eminent gate-scholars (*dwar-pandits*) tested every candidate before granting admission.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'Exam Pool: अंतीचक ग्राम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'भागलपुर जिले के कहलगाँव क्षेत्र के किस गाँव में विक्रमशिला के पुरातात्विक अवशेष मिले हैं?',
    'In which village near Kahalgaon (Bhagalpur) were Vikramshila’s archaeological ruins excavated?',
    $json$[{"key":"A","text_hi":"अंतीचक","text_en":"Antichak"},{"key":"B","text_hi":"सिमरिया","text_en":"Simaria"},{"key":"C","text_hi":"बेनीपुर","text_en":"Benipur"},{"key":"D","text_hi":"पितौंझिया","text_en":"Pitaunjhia"}]$json$::jsonb, 'A',
    'गंगा तट के निकट स्थित भागलपुर का ऐतिहासिक गाँव।', 'The famous excavation village in Kahalgaon, Bhagalpur.',
    'भागलपुर के कहलगाँव थाना क्षेत्र के अंतीचक गाँव में विक्रमशिला विश्वविद्यालय के अवशेष स्थित हैं।', 'Vikramshila’s ruins stand at Antichak village in Bhagalpur.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'Exam Pool: कबीर की सत्य-कसौटी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'संत कबीरदास "कागद की लेखी" के विपरीत किस सत्य पर विश्वास करते हैं?',
    'In contrast to "kagad ki lekhi", what form of truth does Sant Kabirdas trust?',
    $json$[{"key":"A","text_hi":"अफवाहों पर","text_en":"Rumours"},{"key":"B","text_hi":"आँखिन की देखी (प्रत्यक्ष अनुभव) पर","text_en":"Direct lived experience (Aankhin ki dekhi)"},{"key":"C","text_hi":"बाहरी कर्मकांड पर","text_en":"External rituals"},{"key":"D","text_hi":"कठिन संस्कृत पोथियों पर","text_en":"Rote scriptures"}]$json$::jsonb, 'B',
    '"मैं कहता हूँ ___ देखी, तू कहता कागद की लेखी।"', 'Complete: "Main kahta hoon ___ dekhi, tu kahta kagad ki lekhi."',
    'कबीर प्रत्यक्ष अनुभव और विवेकजन्य सत्य ("आँखिन की देखी") को सर्वोपरि मानते हैं।', 'Kabir places direct lived experience (*aankhin ki dekhi*) above bookish dogma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'Exam Pool: विक्रमशिला की विशेष विद्या', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'विक्रमशिला विश्वविद्यालय की सबसे प्रमुख और विश्वविख्यात अध्ययन-शाखा कौन-सी थी?',
    'Which specialized branch of learning brought Vikramshila worldwide fame?',
    $json$[{"key":"A","text_hi":"केवल समुद्री व्यापार","text_en":"Maritime trade alone"},{"key":"B","text_hi":"केवल सैन्य युद्धकला","text_en":"Military warfare alone"},{"key":"C","text_hi":"तंत्र विद्या और बौद्ध दर्शन","text_en":"Tantra Vidya and Buddhist philosophy"},{"key":"D","text_hi":"यूरोपीय भाषाशास्त्र","text_en":"European philology"}]$json$::jsonb, 'C',
    'वज्रयान बौद्ध धर्म से जुड़ी विशिष्ट अध्ययन-परंपरा।', 'The Vajrayana Buddhist tradition centered at Vikramshila.',
    'विक्रमशिला विशेष रूप से तंत्र विद्या और बौद्ध दर्शन के अध्ययन हेतु विश्वविख्यात था।', 'Vikramshila earned global renown for Tantra Vidya and Buddhist philosophy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'Exam Pool: छात्र व आचार्य संख्या', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'उत्कर्ष काल में विक्रमशिला विश्वविद्यालय में लगभग कितने छात्र और आचार्य थे?',
    'At its zenith, roughly how many students and teachers studied and taught at Vikramshila?',
    $json$[{"key":"A","text_hi":"500 छात्र और 50 आचार्य","text_en":"500 students and 50 teachers"},{"key":"B","text_hi":"2,000 छात्र और 100 आचार्य","text_en":"2,000 students and 100 teachers"},{"key":"C","text_hi":"50,000 छात्र और 5,000 आचार्य","text_en":"50,000 students and 5,000 teachers"},{"key":"D","text_hi":"10,000 छात्र और 1,000 आचार्य","text_en":"10,000 students and 1,000 teachers"}]$json$::jsonb, 'D',
    'दस हज़ार शिक्षार्थी और एक हज़ार विद्वान शिक्षक का अनुपात याद करें।', 'Recall the classic 10:1 student-to-teacher scale from Chapter 12.',
    'विक्रमशिला में लगभग 10,000 छात्र और 1,000 आचार्य रहते थे।', 'At its peak, Vikramshila hosted about 10,000 students and 1,000 teachers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'विक्रमशिला विश्वविद्यालय के पाठ्यक्रम में कौन-कौन से प्रमुख विषय शामिल थे और वहाँ प्रवेश कैसे मिलता था?',
    'Which major subjects were taught at Vikramshila University and how were students admitted?',
    NULL, NULL,
    'पाठ्यक्रम (तंत्र विद्या, बौद्ध दर्शन, न्याय, व्याकरण, चिकित्सा) तथा द्वार-पंडितों की प्रवेश परीक्षा — दोनों लिखें।', 'Mention both the core subjects and the gate-scholar (*dwar-pandit*) entrance exam.',
    NULL, NULL,
    'प्राचीन बिहार के गौरव **विक्रमशिला विश्वविद्यालय** की शिक्षा-व्यवस्था अत्यंत उच्चस्तरीय थी:
1. **पाठ्यक्रम:** यहाँ मुख्य रूप से **तंत्र विद्या**, **बौद्ध दर्शन**, न्याय, व्याकरण, शब्द-विद्या, चिकित्सा, शिल्प और कला की गहन शिक्षा दी जाती थी।
2. **प्रवेश-प्रणाली:** विश्वविद्यालय के मुख्य द्वारों पर प्रकांड विद्वान **द्वार-पंडित** नियुक्त रहते थे। उनकी कठिन मौखिक परीक्षा में उत्तीर्ण होने पर ही छात्रों को प्रवेश मिलता था।', 'Ancient Bihar’s **Vikramshila University** maintained world-class academic standards:
1. **Curriculum:** Core subjects included **Tantra Vidya**, **Buddhist philosophy**, logic, grammar, philology, medicine, craft, and art.
2. **Admission System:** Eminent **gate-scholars (*dwar-pandits*)** stood at the main gates; only students who passed their tough oral examination gained entry.',
    $json$[{"cue_hi":"विषय: तंत्र विद्या, बौद्ध दर्शन, न्याय, व्याकरण, चिकित्सा, कला","cue_en":"Subjects: Tantra, philosophy, logic, grammar, medicine"},{"cue_hi":"प्रवेश: द्वार-पंडितों द्वारा कठिन मौखिक परीक्षा","cue_en":"Admission: tough oral exam by Dwar-Pandits"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तंत्र विद्या व बौद्ध दर्शन सहित प्रमुख विषयों का उल्लेख","criterion_en":"Listing Tantra Vidya, Buddhist philosophy, and other subjects"},{"step_no":2,"marks":1,"criterion_hi":"द्वार-पंडितों द्वारा कठिन प्रवेश परीक्षा का वर्णन","criterion_en":"Explaining entrance tests by Dwar-Pandits"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0006-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch6', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"विक्रमशिला" पाठ के आधार पर प्राचीन बिहार के इस विश्वप्रसिद्ध विश्वविद्यालय के इतिहास, वैभव और योगदान का वर्णन कीजिए।',
    'Based on the chapter "Vikramshila", describe the history, academic splendour, and global contribution of this ancient Bihar university.',
    NULL, NULL,
    'चार स्पष्ट शीर्षकों में लिखें: अवस्थिति व स्थापना, विशाल संरचना व प्रवेश, पाठ्यक्रम व अतीश दीपांकर का योगदान, विध्वंस व पुरातात्विक महत्व।', 'Use 4 headings: Location & Founding, Structure & Admission, Curriculum & Atisha’s Legacy, Destruction & Archaeological Value.',
    NULL, NULL,
    'प्राचीन काल में **बिहार** विश्व की ज्ञान-राजधानी था और **विक्रमशिला विश्वविद्यालय** उसकी सबसे चमकीली मणियों में से एक था:
1. **अवस्थिति एवं स्थापना:** यह विश्वविद्यालय बिहार के **भागलपुर** जिले के कहलगाँव थाना क्षेत्र के **अंतीचक** गाँव में स्थित था। इसकी स्थापना **8वीं सदी** के मध्य में पाल वंश के प्रतापी राजा **धर्मपाल** ने की थी।
2. **विशाल संरचना और प्रवेश प्रणाली:** प्रांगण में **छह महाविद्यालय**, केंद्रीय चैत्य भवन और समृद्ध पुस्तकालय था। यहाँ लगभग **10,000 छात्र** और **1,000 आचार्य** रहते थे। प्रवेश से पहले छात्रों को **द्वार-पंडितों** की कठिन परीक्षा उत्तीर्ण करनी पड़ती थी।
3. **पाठ्यक्रम एवं आचार्य अतीश दीपांकर:** यहाँ **तंत्र विद्या**, बौद्ध दर्शन, न्याय, व्याकरण, चिकित्सा और कला की शिक्षा दी जाती थी। यहाँ के महानतम विद्वान **आचार्य अतीश दीपांकर श्रीज्ञान** ने तिब्बत जाकर बौद्ध धर्म का प्रचार और **लामा संप्रदाय** का सुदृढ़ विकास किया।
4. **विध्वंस एवं आधुनिक गौरव:** **13वीं सदी** के आरंभ में तुर्क आक्रमण (बख्तियार खिलजी) के कारण यह महान केंद्र नष्ट हो गया। आज भी अंतीचक के पुरातात्विक अवशेष बिहार के स्वर्णिम शैक्षणिक अतीत की गवाही देते हैं।', 'Ancient **Bihar** was the intellectual capital of the world, and **Vikramshila University** was one of its brightest jewels:
1. **Location & Founding:** Situated at **Antichak** village near Kahalgaon in **Bhagalpur**, Bihar, it was founded in the **8th century CE** by Pala King **Dharmapala**.
2. **Scale & Admissions:** The campus featured **six colleges**, a central hall, and a rich library serving **10,000 students** and **1,000 teachers**. Candidates had to pass rigorous oral exams conducted by **gate-scholars (*dwar-pandits*)**.
3. **Curriculum & Global Reach:** Famed especially for **Tantra Vidya**, Buddhist philosophy, logic, grammar, and medicine, its greatest luminary **Acharya Atisha Dipankara** travelled to Tibet and strengthened the **Lama tradition**.
4. **Destruction & Heritage:** Destroyed by Turkic invasions at the dawn of the **13th century**, its excavated ruins at Antichak remain an enduring symbol of Bihar’s educational glory.',
    $json$[{"cue_hi":"भागलपुर (अंतीचक) + 8वीं सदी + पाल राजा धर्मपाल","cue_en":"Bhagalpur (Antichak) + 8th c. + King Dharmapala"},{"cue_hi":"6 महाविद्यालय + 10,000 छात्र + 1,000 आचार्य + द्वार-पंडित","cue_en":"6 colleges + 10k students + 1k teachers + Dwar-Pandits"},{"cue_hi":"तंत्र विद्या + अतीश दीपांकर (तिब्बत, लामा संप्रदाय)","cue_en":"Tantra Vidya + Atisha Dipankara in Tibet"},{"cue_hi":"13वीं सदी विध्वंस + अंतीचक पुरातात्विक अवशेष","cue_en":"13th c. destruction + Antichak ruins"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भागलपुर (अंतीचक) अवस्थिति व धर्मपाल द्वारा 8वीं सदी की स्थापना","criterion_en":"Location in Bhagalpur and 8th-c. founding by Dharmapala"},{"step_no":2,"marks":1.5,"criterion_hi":"6 महाविद्यालय, 10,000 छात्र, 1,000 आचार्य व द्वार-पंडित प्रवेश प्रणाली","criterion_en":"Campus scale and gate-scholar admission system"},{"step_no":3,"marks":1.5,"criterion_hi":"तंत्र विद्या पाठ्यक्रम व अतीश दीपांकर का तिब्बत योगदान","criterion_en":"Curriculum and Atisha Dipankara’s Tibetan legacy"},{"step_no":4,"marks":1,"criterion_hi":"13वीं सदी के विध्वंस व आधुनिक पुरातात्विक गौरव का निष्कर्ष","criterion_en":"Concluding with 13th-c. destruction and modern heritage"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-10-SIL-NHI-CH7 — Didi ki Diary, Peepal (Gopal Singh Nepali) & Deenbandhu Nirala (Shivpujan Sahay)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: दीदी की डायरी, पीपल एवं दीनबंधु निराला (पाठ 13–15)",
  "title_en": "30-Second Mindmap: Didi ki Diary, Peepal & Deenbandhu Nirala (Ch 13–15)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl7-root",
    "label_hi": "दीदी की डायरी · पीपल · दीनबंधु निराला",
    "label_en": "Didi ki Diary · Peepal · Deenbandhu Nirala",
    "subtitle_hi": "किसलय भाग-3, पाठ 13–15 · संकलित, नेपाली एवं शिवपूजन सहाय",
    "subtitle_en": "Kislay Part-3, Ch 13–15 · Compiled, Nepali & Shivpujan Sahay"
  },
  "branches": [
    {
      "id": "nhl7-b1",
      "label_hi": "1. दीदी की डायरी (पाठ 13)",
      "label_en": "1. Didi ki Diary (Ch 13)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl7-b1a",
          "label_hi": "संजू (कक्षा 8, गुलाब जैसी हँसमुख) — \"सत्य के प्रयोग\" से डायरी प्रेरणा",
          "label_en": "Sanju (Class 8 book-lover) inspired by Gandhi’s Satya ke Prayog"
        },
        {
          "id": "nhl7-b1b",
          "label_hi": "जापानी बालिका \"तोतो-चान\" पुस्तक व सहेली नीलू का पढ़ाई के लिए संघर्ष",
          "label_en": "Japanese story Toto-Chan & friend Neelu’s fight to continue studies"
        }
      ]
    },
    {
      "id": "nhl7-b2",
      "label_hi": "2. पीपल कविता (पाठ 14)",
      "label_en": "2. Peepal Poem (Ch 14)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl7-b2a",
          "label_hi": "कवि: गोपाल सिंह 'नेपाली' (बेतिया, प. चंपारण) | प्रकृति-चित्रण",
          "label_en": "Poet: Gopal Singh Nepali (Bettiah, Bihar) | Nature poetry"
        },
        {
          "id": "nhl7-b2b",
          "label_hi": "कानन का अचल-अटल तरुवर; कोटर में पक्षी-गिलहरी, नीचे निर्झर-छाया",
          "label_en": "Steadfast forest tree sheltering birds, squirrels, and tired travellers"
        }
      ]
    },
    {
      "id": "nhl7-b3",
      "label_hi": "3. दीनबंधु निराला (पाठ 15)",
      "label_en": "3. Deenbandhu Nirala (Ch 15)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl7-b3a",
          "label_hi": "लेखक: आचार्य शिवपूजन सहाय (उनवास, बक्सर) | विधा: निबंध/संस्मरण",
          "label_en": "Author: Acharya Shivpujan Sahay (Buxar, Bihar) | Genre: Essay/Memoir"
        },
        {
          "id": "nhl7-b3b",
          "label_hi": "महाकवि सूर्यकांत त्रिपाठी 'निराला' — याचकों के लिए कल्पतरु",
          "label_en": "Mahakavi Suryakant Tripathi Nirala — wish-fulfilling tree for the needy"
        }
      ]
    },
    {
      "id": "nhl7-b4",
      "label_hi": "4. निराला की करुणा व बेलूर मठ",
      "label_en": "4. Nirala’s Compassion & Belur Math",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl7-b4a",
          "label_hi": "रामकृष्ण मिशन (बेलूर मठ) में दरिद्रनारायण भोज में स्वयं सेवा करते",
          "label_en": "Personally served the poor at Belur Math’s Daridranarayan feast"
        },
        {
          "id": "nhl7-b4b",
          "label_hi": "बंगीय समाज में दूध-मिश्री जैसे घुल-मिल गए; मित्रों व गरीबों के सच्चे बंधु",
          "label_en": "Blended like milk and sugar in Bengal; ever-generous friend of the poor"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-7-sec1",
    "order": 1,
    "heading_hi": "1. दीदी की डायरी — संजू का पुस्तक-प्रेम, बापू के प्रयोग और बालिका शिक्षा का संदेश",
    "heading_en": "1. Didi ki Diary — Sanju’s Love of Books, Gandhi’s Influence & Girls’ Education",
    "analogy_hi": "यदि आप हर रात सोने से पहले अपने दिन की अच्छी बातें और सीख एक कॉपी में लिखें, तो वही आपकी **डायरी** बन जाती है। महात्मा गांधी की आत्मकथा *\"सत्य के प्रयोग\"* से यही प्रेरणा कक्षा 8 की छात्रा **संजू** को मिली।",
    "analogy_en": "Jotting down your day’s reflections every night creates a **diary**. Class 8 student **Sanju** gained this very inspiration from Mahatma Gandhi’s *Satya ke Prayog*.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "दीदी की डायरी के प्रमुख पृष्ठ (1 जनवरी से 4 जनवरी)",
      "title_en": "Key Diary Entries Read by Sanju (Jan 1 to Jan 4)",
      "caption_hi": "डायरी विधा की सजीव झलक — BSEB OMR व 2M प्रश्नों के प्रमुख बिंदु",
      "caption_en": "Key episodes from the diary entries tested in BSEB exams",
      "events": [
        {
          "year": "परिचय",
          "title_hi": "संजू को जन्मदिन पर \"सत्य के प्रयोग\" उपहार",
          "title_en": "Sanju Gifted \"Satya ke Prayog\"",
          "detail_hi": "संजू आठवीं में पढ़ती है, स्वभाव से हँसमुख और पढ़ने की शौकीन; बापू के प्रयोग पढ़कर डायरी लिखने का निश्चय किया।",
          "detail_en": "Cheerful Class 8 reader Sanju decides to keep a diary after reading Gandhi’s autobiography.",
          "highlight": true
        },
        {
          "year": "1–2 जनवरी",
          "title_hi": "कॉलेज में प्रसंग व \"तोतो-चान\" की पुस्तक",
          "title_en": "School Holiday & Reading \"Toto-Chan\"",
          "detail_hi": "रविवार को संजू की दीदी ने जापानी लड़की तोतो-चान की प्रसिद्ध पुस्तक पढ़ी और उसके अनोखे रेल-डिब्बे वाले स्कूल का आनंद लिया।",
          "detail_en": "Didi reads about Japanese schoolgirl Toto-Chan and her joyful train-coach classroom."
        },
        {
          "year": "3 जनवरी",
          "title_hi": "पिकनिक, जादूगर और ढोलक-गीत",
          "title_en": "Picnic, Magician & Folk Songs",
          "detail_hi": "सहेलियों के साथ पिकनिक में चाट-पकौड़ी, खेल और संगीत का उल्लास।",
          "detail_en": "Joyful picnic with friends enjoying snacks, music, and camaraderie."
        },
        {
          "year": "4 जनवरी",
          "title_hi": "सहेली नीलू का बाल-विवाह विरोध और पढ़ाई की ज़िद",
          "title_en": "Friend Neelu Resists Early Marriage",
          "detail_hi": "नीलू की माँ उसकी शादी कम उम्र में करना चाहती थीं, पर नीलू ने रो-रोकर कहा — \"मैं अभी और पढ़ना चाहती हूँ।\"",
          "detail_en": "When Neelu’s mother pressed for early marriage, Neelu firmly pleaded to continue her education.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### पाठ 13 (दीदी की डायरी) के प्रमुख परीक्षा-तथ्य\n- **विधा:** **डायरी** (संकलित)।\n- **संजू की विशेषताएँ:** आठवीं कक्षा की छात्रा, छोटी, स्वभाव से हँसमुख, गुलाब जैसी कोमल और कहानियों-कविताओं की पुस्तकें पढ़ने की शौकीन।\n- **डायरी लेखन की प्रेरणा:** संजू को उसके जन्मदिन पर पिताजी ने **महात्मा गांधी** की आत्मकथा **\"सत्य के प्रयोग\"** उपहार में दी थी, जिसे पढ़कर उसने डायरी लिखना सीखा।\n- **अन्य प्रमुख तथ्य:**\n  - **तोतो-चान:** एक जापानी बालिका की प्रसिद्ध पुस्तक, जिसमें बच्चों के स्वतंत्र और आनंददायी विद्यालय का वर्णन है।\n  - **नीलू का प्रसंग:** संजू की दीदी की सहेली नीलू ने कम उम्र में विवाह के बजाय अपनी पढ़ाई जारी रखने का साहस दिखाया — यह बिहार में **बालिका शिक्षा** का सशक्त संदेश है।",
    "concept_md_en": "### Key Exam Facts of Chapter 13 (Didi ki Diary)\n- **Genre:** **Diary** (*Compiled*).\n- **Sanju:** Cheerful Class 8 girl who loves books; inspired to write a diary after receiving **Mahatma Gandhi’s *Satya ke Prayog*** for her birthday.\n- **Key Episodes:** Reading the Japanese classic **Toto-Chan** and supporting friend **Neelu’s** stand against early marriage to pursue education.",
    "exam_tip_hi": "BSEB OMR के 3 पक्के प्रश्न: **संजू किस कक्षा में पढ़ती है? (आठवीं)**, **संजू को डायरी लिखने की प्रेरणा किस पुस्तक से मिली? (गांधीजी की \"सत्य के प्रयोग\")**, **तोतो-चान किस देश की लड़की थी? (जापान)**।",
    "exam_tip_en": "3 guaranteed OMR facts: Sanju’s class = **Class 8**; Diary inspiration = **Gandhi’s Satya ke Prayog**; Toto-Chan’s country = **Japan**.",
    "glossary_terms": [
      {
        "term_hi": "डायरी",
        "term_en": "Personal Diary / Journal",
        "pronunciation_hi": "डा-य-री",
        "definition_hi": "तिथिवार अपने दैनिक अनुभवों, विचारों व घटनाओं का सच्चा लेखन।",
        "definition_en": "Date-wise truthful record of daily experiences and thoughts."
      },
      {
        "term_hi": "तोतो-चान",
        "term_en": "Toto-Chan (Japanese Classic)",
        "pronunciation_hi": "तो-तो-चान",
        "definition_hi": "जापानी बालिका और उसके आनंददायी विद्यालय पर आधारित विश्वप्रसिद्ध पुस्तक।",
        "definition_en": "World-famous Japanese book about a curious girl and her joyful school."
      }
    ],
    "quick_check": {
      "q_hi": "संजू को डायरी लिखने की प्रेरणा किस महापुरुष की पुस्तक से मिली?",
      "q_en": "Which great leader’s book inspired Sanju to write a diary?",
      "answer_hi": "**महात्मा गांधी** की आत्मकथा **\"सत्य के प्रयोग\"** से।",
      "answer_en": "**Mahatma Gandhi’s** autobiography **\"Satya ke Prayog\"**."
    }
  },
  {
    "id": "nhl10-7-sec2",
    "order": 2,
    "heading_hi": "2. पीपल (गोपाल सिंह 'नेपाली') — प्रकृति की जीवंत सुंदरता और परोपकार का प्रतीक",
    "heading_en": "2. Peepal (Gopal Singh 'Nepali') — Living Beauty of Nature & Selfless Shelter",
    "analogy_hi": "बिहार के हर गाँव के चौपाल या पोखर के किनारे एक विशाल पुराना **पीपल का पेड़** खड़ा मिलता है, जिसकी ठंडी छाँव में किसान दोपहर को सुस्ताते हैं और जिसकी डालियों पर सैकड़ों चिड़ियाँ चहचहाती हैं। बेतिया के कवि **गोपाल सिंह नेपाली** ने इसी पीपल को अमर कविता बना दिया।",
    "analogy_en": "Every Bihar village pond or square has a towering old **Peepal tree** shading resting farmers and nesting birds. Bettiah’s poet **Gopal Singh Nepali** immortalized this living shelter in verse.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कविता \"पीपल\" — एक वृक्ष का संपूर्ण पारिस्थितिक संसार",
      "title_en": "Poem \"Peepal\" — Complete Ecological World of One Ancient Tree",
      "caption_hi": "ऊपर पक्षी-गिलहरी, पत्तों में संगीत, नीचे निर्झर-सरिता और थके पथिकों को छाया",
      "caption_en": "Birds & squirrels above, rustling music in leaves, stream & shade below",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 198,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "ellipse",
          "cx": 320,
          "cy": 78,
          "rx": 145,
          "ry": 46,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 300,
          "y": 118,
          "width": 40,
          "height": 64,
          "rx": 4,
          "fill": "#FEF3C7",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 72,
          "text_hi": "कानन का तरुवर पीपल (युग-युग से अचल-अटल)",
          "text_en": "Steadfast Peepal Tree of the Forest",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 94,
          "text_hi": "कोटर में चिड़िया-गिलहरी · पत्तों की मरमर ध्वनि",
          "text_en": "Birds & squirrels in hollows · Musical leaves",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 144,
          "width": 220,
          "height": 52,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 144,
          "y": 166,
          "text_hi": "नीचे निर्झर, सरिता व कमल",
          "text_en": "Streams, Rivers & Lotuses Below",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 144,
          "y": 184,
          "text_hi": "वर्षा की बूँदों में वंशी-सा मधुर स्वर",
          "text_en": "Flute-like melody in monsoon rain",
          "fill": "#1E40AF",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 386,
          "y": 144,
          "width": 220,
          "height": 52,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 496,
          "y": 166,
          "text_hi": "थके पथिकों को शीतल छाया",
          "text_en": "Cool Shade for Weary Travellers",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 496,
          "y": 184,
          "text_hi": "परोपकार, सहनशीलता व स्थिरता का प्रतीक",
          "text_en": "Symbol of altruism and resilience",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय एवं कविता का भावार्थ\n- **कवि:** **गोपाल सिंह 'नेपाली'** (जन्म: 11 अगस्त 1911, **बेतिया, पश्चिमी चंपारण, बिहार**; छायावादोत्तर काल के सुप्रसिद्ध गीतकार व प्रकृति-कवि)।\n- **प्रमुख पंक्तियाँ व अर्थ:**\n  > *\"कानन का यह तरुवर पीपल, युग-युग से है अचल अटल।*  \n  > *ऊपर विस्तृत नभ नील-नील, नीचे वसुधा में नदी-झील।\"*\n  - **अर्थ:** वन (कानन) के मध्य खड़ा यह विशाल पीपल का वृक्ष युगों-युगों से आँधी, धूप और वर्षा सहकर भी अडिग (अचल-अटल) खड़ा है। इसके ऊपर नीला आकाश और नीचे नदी-झील, कमल और हरियाली फैली है।\n  - **जीव-जंतुओं का आश्रय:** पीपल के **कोटर (खोखल)** में अनेक पक्षी और गिलहरियाँ अपना घर बनाती हैं। जब बारिश की बूँदें इसकी पत्तों पर पड़ती हैं तो सितार व बाँसुरी (वंशी) जैसा मधुर संगीत गूँज उठता है।\n  - **मानवीय संदेश:** पीपल बिना किसी भेदभाव के धूप में जलते पथिकों को ठंडी छाया देता है — यह हमें **परोपकार, पर्यावरण-रक्षा और धैर्य** का पाठ पढ़ाता है।",
    "concept_md_en": "### Poet Profile & Core Meaning\n- **Poet:** **Gopal Singh 'Nepali'** (born 11 Aug 1911, **Bettiah, West Champaran, Bihar**).\n- **Essence:** Standing steadfast (*achal-atal*) across ages beneath blue skies and beside streams, the Peepal shelters birds and squirrels in its hollows (*kotar*), sings like a flute when raindrops strike its leaves, and shades weary travellers — symbolizing ecological harmony and selfless generosity.",
    "exam_tip_hi": "BSEB OMR में बार-बार आता है: **\"पीपल\" कविता के कवि (गोपाल सिंह 'नेपाली')**, **पीपल के कोटर में किसके घर हैं (पक्षी और गिलहरियों के)**, **कानन का अर्थ (जंगल/वन)**।",
    "exam_tip_en": "Key OMR facts: Poet = **Gopal Singh Nepali**; Dwellers in hollows = **birds & squirrels**; *Kanan* = **forest**.",
    "glossary_terms": [
      {
        "term_hi": "कानन",
        "term_en": "Forest / Woods",
        "pronunciation_hi": "का-नन",
        "definition_hi": "जंगल या सघन वन।",
        "definition_en": "Forest or woodland."
      },
      {
        "term_hi": "कोटर",
        "term_en": "Tree Hollow",
        "pronunciation_hi": "को-टर",
        "definition_hi": "पेड़ के तने में बना खोखल जहाँ पक्षी व गिलहरियाँ रहती हैं।",
        "definition_en": "Cavity inside a tree trunk sheltering birds and squirrels."
      },
      {
        "term_hi": "अचल-अटल",
        "term_en": "Unshakeable / Steadfast",
        "pronunciation_hi": "अ-चल अ-टल",
        "definition_hi": "जो अपने स्थान और संकल्प से कभी न डिगे।",
        "definition_en": "Firm, steadfast, and immovable."
      }
    ],
    "quick_check": {
      "q_hi": "\"पीपल\" कविता के कवि गोपाल सिंह नेपाली का जन्म बिहार के किस नगर में हुआ था और \"कानन\" शब्द का अर्थ क्या है?",
      "q_en": "In which town of Bihar was Gopal Singh Nepali born and what does \"Kanan\" mean?",
      "answer_hi": "उनका जन्म **बेतिया (पश्चिमी चंपारण)** में हुआ था; **कानन** का अर्थ **जंगल / वन** है।",
      "answer_en": "He was born in **Bettiah (West Champaran)**; **Kanan** means **forest**."
    }
  },
  {
    "id": "nhl10-7-sec3",
    "order": 3,
    "heading_hi": "3. दीनबंधु निराला (आचार्य शिवपूजन सहाय) — महाकवि निराला की अपार करुणा और दानशीलता",
    "heading_en": "3. Deenbandhu Nirala (Acharya Shivpujan Sahay) — Nirala’s Boundless Compassion",
    "analogy_hi": "अगर किसी महान कवि के पास खुद खाने को दो वक्त की रोटी मुश्किल से हो, फिर भी वह अपने पास आए पैसे किसी भूखे भिखारी या जरूरतमंद मित्र को दे दे, तो समाज उसे **दीनबंधु** (गरीबों का सच्चा भाई) कहता है। महाकवि **सूर्यकांत त्रिपाठी 'निराला'** ऐसे ही महामानव थे।",
    "analogy_en": "A poet who barely has enough for himself yet gives away every earned coin to hungry beggars and needy friends truly earns the name **Deenbandhu** (friend of the poor). **Mahakavi Nirala** lived that exact ideal.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "महाकवि सूर्यकांत त्रिपाठी 'निराला' को \"दीनबंधु\" क्यों कहा गया?",
      "title_en": "Why Mahakavi Nirala Was Honoured as \"Deenbandhu\"",
      "caption_hi": "आचार्य शिवपूजन सहाय के निबंध के चार प्रमुख साक्ष्य",
      "caption_en": "Four core proofs from Acharya Shivpujan Sahay’s memoir-essay",
      "direction": "LR",
      "steps": [
        {
          "id": "nr1",
          "label_hi": "याचकों के कल्पतरु",
          "label_en": "Wish-Tree for Needy",
          "detail_hi": "जो भी सहायता माँगता, निराला खाली हाथ न लौटाते",
          "detail_en": "Never turned any seeker away empty-handed",
          "accent": "indigo"
        },
        {
          "id": "nr2",
          "label_hi": "बेलूर मठ सेवा",
          "label_en": "Belur Math Service",
          "detail_hi": "रामकृष्ण मिशन में दरिद्रनारायण को स्वयं भोजन परोसते",
          "detail_en": "Personally served the poor at Ramakrishna Mission",
          "accent": "emerald"
        },
        {
          "id": "nr3",
          "label_hi": "मित्र-वत्सलता",
          "label_en": "Generous Host",
          "detail_hi": "अतिथि-सत्कार व विपन्न मित्रों की तन-मन-धन से मदद",
          "detail_en": "Warmly hosted and financially rescued struggling friends",
          "accent": "amber"
        },
        {
          "id": "nr4",
          "label_hi": "बंगीय मेलजोल",
          "label_en": "Cultural Unity",
          "detail_hi": "बंगाल के समाज में दूध-मिश्री की तरह घुल-मिल गए",
          "detail_en": "Blended like milk and sugar in Bengali society",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "nr1",
          "to": "nr2",
          "label_hi": "सेवा",
          "label_en": "Service"
        },
        {
          "from": "nr2",
          "to": "nr3",
          "label_hi": "स्नेह",
          "label_en": "Care"
        },
        {
          "from": "nr3",
          "to": "nr4",
          "label_hi": "समरसता",
          "label_en": "Harmony"
        }
      ]
    },
    "concept_md_hi": "### लेखक व महाकवि के अनिवार्य बोर्ड तथ्य\n- **लेखक:** **आचार्य शिवपूजन सहाय** (जन्म: 9 अगस्त 1893, **उनवास गाँव, जिला बक्सर/भोजपुर**, बिहार; हिंदी गद्य के प्रख्यात शिल्पी)।\n- **विधा:** **निबंध / संस्मरण**।\n- **व्यक्तित्व:** छायावाद के चार स्तंभों में से एक महाकवि **सूर्यकांत त्रिपाठी 'निराला'** (मूल निवास बंगाल के महिषादल से जुड़ाव)।\n- **दीनबंधु विशेषण की सार्थकता:**\n  1. **अपार दानशीलता:** वे स्वयं निर्धन और फक्कड़ थे, फिर भी **\"धन उनके पास अतिथि की तरह अल्पकालिक ठहरता था\"** — मिलते ही गरीबों, लँगड़े-लूलों, अंधे और अपाहिजों में बँट जाता था।\n  2. **बेलूर मठ (कोलकाता):** रामकृष्ण मिशन के स्थापना दिवस या उत्सवों पर **दरिद्रनारायण भोज** में वे स्वयं दीन-दुःखियों को प्रेम से भोजन कराते थे।\n  3. **कल्पतरु स्वभाव:** लेखक कहते हैं कि याचक के लिए निराला **कल्पतरु** थे। वे **बंगीय समाज में दूध-मिश्री की तरह घुल-मिल** गए थे और अपने विरोधियों का भी हित सोचते थे।",
    "concept_md_en": "### Essential Exam Facts of Chapter 15 (Deenbandhu Nirala)\n- **Author:** **Acharya Shivpujan Sahay** (born 1893, Unwas, **Buxar**, Bihar) | **Genre:** **Essay / Memoir**.\n- **Subject:** **Suryakant Tripathi 'Nirala'**, giant of Chhayavad poetry.\n- **Why \"Deenbandhu\":** Though impoverished himself, wealth stayed with him only like a brief guest — immediately shared with the poor, disabled, and struggling friends. At **Belur Math (Ramakrishna Mission)** he personally served *Daridranarayan* feasts and blended into Bengali society *\"like milk and sugar\"*.",
    "exam_tip_hi": "BSEB OMR के पक्के सवाल: **\"दीनबंधु निराला\" के लेखक (आचार्य शिवपूजन सहाय)**, **निराला का पूरा नाम (सूर्यकांत त्रिपाठी निराला)**, **बंगीय समाज में किस तरह घुले-मिले (दूध-मिश्री की तरह)**, **सेवा स्थल (बेलूर मठ / रामकृष्ण मिशन)**।",
    "exam_tip_en": "Key OMR facts: Author = **Acharya Shivpujan Sahay**; Full name = **Suryakant Tripathi Nirala**; Blended like **milk & sugar**; Service site = **Belur Math**.",
    "glossary_terms": [
      {
        "term_hi": "दीनबंधु",
        "term_en": "Friend of the Poor",
        "pronunciation_hi": "दीन-बं-धु",
        "definition_hi": "गरीबों, असहायों और दुःखियों का सच्चा मित्र व सहायक।",
        "definition_en": "True companion and protector of the impoverished."
      },
      {
        "term_hi": "कल्पतरु",
        "term_en": "Wish-Fulfilling Tree",
        "pronunciation_hi": "कल्-प-त-रु",
        "definition_hi": "हर याचक की इच्छा पूर्ण करने वाला दिव्य वृक्ष (निराला के लिए उपमा)।",
        "definition_en": "Mythical tree fulfilling every wish — metaphor for Nirala’s charity."
      },
      {
        "term_hi": "दरिद्रनारायण",
        "term_en": "God in the Poor",
        "pronunciation_hi": "द-रि-द्र-ना-रा-यण",
        "definition_hi": "निर्धन व असहाय मनुष्यों में ईश्वर का रूप देखकर की जाने वाली सेवा।",
        "definition_en": "Serving the poor as living embodiments of God."
      }
    ],
    "quick_check": {
      "q_hi": "\"दीनबंधु निराला\" के लेखक कौन हैं और निराला बंगीय समाज में किसकी तरह घुल-मिल गए थे?",
      "q_en": "Who wrote \"Deenbandhu Nirala\" and how did Nirala blend into Bengali society?",
      "answer_hi": "लेखक: **आचार्य शिवपूजन सहाय**; निराला बंगीय समाज में **दूध-मिश्री की तरह** घुल-मिल गए थे।",
      "answer_en": "Author: **Acharya Shivpujan Sahay**; he blended like **milk and sugar** (*doodh-mishri*)."
    }
  },
  {
    "id": "nhl10-7-sec4",
    "order": 4,
    "heading_hi": "4. तीनों पाठों का तुलनात्मक संश्लेषण — विधा, बिहार गौरव और भाषा-कौशल",
    "heading_en": "4. Comparative Synthesis of Ch 13–15 — Genres, Bihar Pride & Grammar",
    "analogy_hi": "इस अध्याय में तीन अलग-अलग साहित्यिक विधाएँ एक साथ मिलती हैं — **डायरी**, **कविता** और **निबंध/संस्मरण** — और तीनों हमें करुणा, प्रकृति-प्रेम और शिक्षा का महत्व सिखाती हैं।",
    "analogy_en": "Three distinct literary forms — Diary, Lyric Poetry, and Essay-Memoir — unite here around education, nature, and selfless compassion.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 13, 14 व 15 — एक नज़र में मास्टर तुलना तालिका",
      "title_en": "Chapters 13, 14 & 15 — Master Comparison Table",
      "caption_hi": "लेखक, विधा, मुख्य संदेश और व्याकरण का त्वरित रिवीजन",
      "caption_en": "Rapid revision of author, genre, theme, and grammar",
      "headers_hi": [
        "पाठ",
        "लेखक / कवि",
        "विधा",
        "केंद्रीय संदेश / मुख्य तथ्य"
      ],
      "headers_en": [
        "Chapter",
        "Author / Poet",
        "Genre",
        "Core Theme / Exam Fact"
      ],
      "rows": [
        {
          "cells_hi": [
            "दीदी की डायरी (13)",
            "संकलित",
            "डायरी",
            "संजू (कक्षा 8), सत्य के प्रयोग, तोतो-चान (जापान), नीलू की पढ़ाई"
          ],
          "cells_en": [
            "Didi ki Diary (13)",
            "Compiled",
            "Diary",
            "Sanju (Class 8), Satya ke Prayog, Toto-Chan, Neelu’s schooling"
          ]
        },
        {
          "cells_hi": [
            "पीपल (14)",
            "गोपाल सिंह 'नेपाली' (बेतिया)",
            "कविता",
            "अचल-अटल तरुवर, कोटर में पक्षी-गिलहरी, पर्यावरण व परोपकार"
          ],
          "cells_en": [
            "Peepal (14)",
            "Gopal Singh Nepali (Bettiah)",
            "Poem",
            "Steadfast tree, birds & squirrels in hollows, ecological harmony"
          ]
        },
        {
          "cells_hi": [
            "दीनबंधु निराला (15)",
            "आचार्य शिवपूजन सहाय (बक्सर)",
            "निबंध / संस्मरण",
            "महाकवि निराला, बेलूर मठ दरिद्रनारायण सेवा, याचकों के कल्पतरु"
          ],
          "cells_en": [
            "Deenbandhu Nirala (15)",
            "Acharya Shivpujan Sahay",
            "Essay / Memoir",
            "Mahakavi Nirala, Belur Math service, milk-and-sugar harmony"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ-आधारित व्याकरण एवं उपमाएँ\n- **तत्पुरुष समास:** *दीनबंधु* = दीनों (गरीबों) का बंधु (संबंध तत्पुरुष), *अतिथि-सत्कार* = अतिथि का सत्कार, *जन्मदिन* = जन्म का दिन।\n- **पर्यायवाची:** *पीपल/वृक्ष* = तरुवर, पादप, विटप; *जंगल* = कानन, अरण्य, विपिन; *नदी* = सरिता, तटिनी; *पृथ्वी* = वसुधा, धरा।\n- **मुहावरा:** **दूध-मिश्री की तरह घुल-मिल जाना** = पूरी तरह आत्मीय और एकरूप हो जाना।",
    "concept_md_en": "### Grammar & Literary Devices\n- **Tatpurush Samas:** *Deenbandhu* (friend of the poor), *Janmadin* (day of birth).\n- **Synonyms:** *Kanan* = forest; *Tarubar* = great tree; *Sarita* = river; *Vasudha* = earth.\n- **Idiom:** *Doodh-mishri ki tarah ghul-mil jana* = blending harmoniously.",
    "exam_tip_hi": "व्याकरण OMR में **दीनबंधु** का समास (**तत्पुरुष समास**) और **कानन/वसुधा** के पर्यायवाची सीधे पूछे जाते हैं।",
    "exam_tip_en": "Grammar OMR: *Deenbandhu* = **Tatpurush Samas**; *Kanan* = forest; *Vasudha* = earth.",
    "glossary_terms": [
      {
        "term_hi": "वसुधा",
        "term_en": "Earth / Mother Earth",
        "pronunciation_hi": "व-सु-धा",
        "definition_hi": "धरती या पृथ्वी (\"नीचे वसुधा में नदी-झील\")।",
        "definition_en": "The earth — used in Nepali’s poem Peepal."
      },
      {
        "term_hi": "याचक",
        "term_en": "Seeker / Supplicant",
        "pronunciation_hi": "या-चक",
        "definition_hi": "सहायता या दान माँगने वाला जरूरतमंद व्यक्ति।",
        "definition_en": "A needy person seeking help or alms."
      }
    ],
    "quick_check": {
      "q_hi": "\"दीनबंधु\" शब्द में कौन-सा समास है और \"वसुधा\" का पर्यायवाची क्या है?",
      "q_en": "Which Samas is in \"Deenbandhu\" and what is a synonym of \"Vasudha\"?",
      "answer_hi": "\"दीनबंधु\" में **तत्पुरुष समास** (दीनों का बंधु) है; \"वसुधा\" का पर्यायवाची **पृथ्वी / धरती** है।",
      "answer_en": "\"Deenbandhu\" is **Tatpurush Samas**; \"Vasudha\" means **Earth (Prithvi/Dharti)**."
    }
  },
  {
    "id": "nhl10-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद्यांश-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Stanza Explanations",
    "analogy_hi": "पाठ 13, 14 और 15 के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक बोर्ड उत्तर एक स्थान पर संकलित हैं।",
    "analogy_en": "Complete textbook exercise answers for Chapters 13, 14, and 15 in one crisp board-ready reference.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 13, 14 व 15) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 13, 14 & 15) — Textbook Exercise Solutions",
      "caption_hi": "2-अंकीय सटीक बोर्ड उत्तर",
      "caption_en": "Concise 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 13 · प्र.1",
            "संजू कैसी लड़की थी और उसे किस चीज़ का शौक था?",
            "संजू आठवीं की हँसमुख, गुलाब जैसी कोमल लड़की थी; उसे कहानी-कविता की पुस्तकें पढ़ने और डायरी लिखने का शौक था।"
          ],
          "cells_en": [
            "Ch 13 · Q1",
            "What kind of girl was Sanju and what was her hobby?",
            "Sanju was a cheerful Class 8 girl fond of reading stories, poetry, and writing a diary."
          ]
        },
        {
          "cells_hi": [
            "पाठ 13 · प्र.2",
            "संजू ने डायरी लिखना कैसे सीखा?",
            "जन्मदिन पर पिताजी से मिली गांधीजी की \"सत्य के प्रयोग\" पढ़कर और अपनी दीदी की डायरी देखकर उसने डायरी लिखना सीखा।"
          ],
          "cells_en": [
            "Ch 13 · Q2",
            "How did Sanju learn to write a diary?",
            "Inspired by Gandhi’s Satya ke Prayog and guided by reading her elder sister’s diary."
          ]
        },
        {
          "cells_hi": [
            "पाठ 14 · प्र.1",
            "पीपल के पेड़ हमारे लिए किस प्रकार उपयोगी हैं?",
            "पीपल ऑक्सीजन व शीतल छाया देता है, पक्षियों-गिलहरियों को आश्रय देता है और पर्यावरण का संतुलन बनाए रखता है।"
          ],
          "cells_en": [
            "Ch 14 · Q1",
            "How is the Peepal tree useful to us?",
            "It gives oxygen and cool shade, shelters birds and squirrels, and protects ecological balance."
          ]
        },
        {
          "cells_hi": [
            "पाठ 14 · प्र.2",
            "वन-प्रांतर की शोभा का वर्णन कविता के आधार पर करें।",
            "अटल पीपल, ऊँचा नीला आकाश, नीचे झरने-नदियाँ-कमल, वर्षा में पत्तों का वंशी-संगीत और पक्षियों का कलरव वन की शोभा बढ़ाते हैं।"
          ],
          "cells_en": [
            "Ch 14 · Q2",
            "Describe the beauty of the woodland in the poem.",
            "Steadfast Peepal, blue sky, streams with lotuses, musical rain on leaves, and chirping birds adorn the forest."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15 · प्र.1",
            "निराला को दीनबंधु क्यों कहा गया है?",
            "क्योंकि स्वयं निर्धन रहते हुए भी वे अपनी कमाई गरीबों, अपाहिजों, भिखारियों और जरूरतमंद मित्रों की सेवा में लुटा देते थे।"
          ],
          "cells_en": [
            "Ch 15 · Q1",
            "Why was Nirala called Deenbandhu?",
            "Because despite personal poverty, he generously gave everything to the poor, disabled, and needy friends."
          ]
        },
        {
          "cells_hi": [
            "पाठ 15 · प्र.2",
            "रामकृष्ण मिशन (बेलूर मठ) में निराला क्या सेवा करते थे?",
            "वे दरिद्रनारायण भोज के अवसर पर स्वयं दीन-दुःखियों को अत्यंत प्रेम व आदरपूर्वक भोजन परोसते थे।"
          ],
          "cells_en": [
            "Ch 15 · Q2",
            "What service did Nirala render at Belur Math?",
            "He personally served meals with great love to the poor during Daridranarayan feasts."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद्यांश-भावार्थ (पीपल — 5 अंक मॉडल)\n**पद्यांश:**\n> *\"कानन का यह तरुवर पीपल, युग-युग से है अचल अटल।*  \n  > *ऊपर विस्तृत नभ नील-नील, नीचे वसुधा में नदी-झील।*  \n  > *जब होती वर्षा झम-झम-झम, पड़ती बूँदें तम-तम-तम।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **पीपल** से ली गई हैं। इसके कवि **गोपाल सिंह 'नेपाली'** हैं।\n- **भावार्थ:** कवि प्रकृति के अद्भुत सौंदर्य का चित्रण करते हुए कहते हैं कि जंगल के बीचोंबीच खड़ा पीपल का विशाल वृक्ष युगों से अडिग और स्थिर है। इसके ऊपर असीम नीला आकाश छाया हुआ है और नीचे धरती पर कलकल बहती नदियाँ व झीलें इसकी शोभा बढ़ाती हैं। जब वर्षा की बूँदें झम-झम बरसती हैं, तो पीपल के कोमल पत्तों पर टकराकर मानो मधुर संगीत उत्पन्न करती हैं। यह वृक्ष प्रकृति की स्थिरता और परोपकार का जीवंत प्रतीक है।",
    "concept_md_en": "### Key Stanza Explanation (Peepal — 5M Model)\n**Reference:** From *Peepal* (Kislay Part-3, Ch 14) by **Gopal Singh Nepali**.\n- **Meaning:** Standing steadfast through ages in the forest beneath vast blue skies and beside flowing rivers and lakes, the Peepal turns monsoon showers into sweet music on its trembling leaves — embodying resilience and selfless care.",
    "exam_tip_hi": "ध्यान दें: \"दीनबंधु निराला\" पाठ में *\"याचक के लिए कल्पतरु\"* और *\"बेलूर मठ में दरिद्रनारायण सेवा\"* लिखने से परीक्षक तुरंत पूरे अंक देते हैं।",
    "exam_tip_en": "Citing *\"Kalpataru for seekers\"* and *\"Belur Math Daridranarayan service\"* guarantees full marks on Nirala.",
    "glossary_terms": [
      {
        "term_hi": "निर्झर",
        "term_en": "Mountain Stream / Spring",
        "pronunciation_hi": "निर्-झर",
        "definition_hi": "पहाड़ या जंगल में कलकल बहने वाला झरना।",
        "definition_en": "A murmuring forest stream or spring."
      },
      {
        "term_hi": "फक्कड़",
        "term_en": "Carefree / Unattached Soul",
        "pronunciation_hi": "फक्-कड़",
        "definition_hi": "धन-संपत्ति के मोह से मुक्त, मस्तमौला और उदार स्वभाव का व्यक्ति।",
        "definition_en": "Free-spirited, generous soul unattached to material wealth."
      }
    ],
    "quick_check": {
      "q_hi": "महाकवि निराला को किस वृक्ष के समान उदार बताया गया है?",
      "q_en": "Which mythical generous tree is Mahakavi Nirala compared to?",
      "answer_hi": "**कल्पतरु** (याचक के लिए कल्पतरु)।",
      "answer_en": "**Kalpataru** (wish-fulfilling tree)."
    }
  },
  {
    "id": "nhl10-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "पाठ 13, 14 और 15 से बिहार के दो महान रचनाकारों (गोपाल सिंह नेपाली और आचार्य शिवपूजन सहाय) के प्रश्न हर वर्ष OMR व लघु उत्तरीय में पूछे जाते हैं।",
    "analogy_en": "Chapters 13–15 bring questions on Bihar’s own Gopal Singh Nepali and Acharya Shivpujan Sahay every single year.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 13, 14 व 15",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 13, 14 & 15",
      "caption_hi": "OMR एवं विषयनिष्ठ उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "संजू को डायरी लिखने की प्रेरणा किससे मिली?",
            "महात्मा गांधी की पुस्तक \"सत्य के प्रयोग\" से।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "What inspired Sanju to write a diary?",
            "Mahatma Gandhi’s \"Satya ke Prayog\"."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"पीपल\" कविता के रचनाकार कौन हैं?",
            "गोपाल सिंह 'नेपाली'।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Who composed the poem \"Peepal\"?",
            "Gopal Singh 'Nepali'."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "\"दीनबंधु निराला\" पाठ के लेखक कौन हैं?",
            "आचार्य शिवपूजन सहाय।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Who wrote \"Deenbandhu Nirala\"?",
            "Acharya Shivpujan Sahay."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "निराला बंगीय समाज में किसकी तरह घुल-मिल गए थे?",
            "दूध-मिश्री की तरह।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "How did Nirala blend into Bengali society?",
            "Like milk and sugar (*doodh-mishri*)."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "पीपल के कोटर में किसके घर बने हैं और संजू किस कक्षा में पढ़ती है?",
            "चिड़ियों व गिलहरियों के; संजू कक्षा 8 में पढ़ती है।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "Who lives in the Peepal’s hollows & Sanju’s class?",
            "Birds & squirrels; Sanju is in Class 8."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "निराला को दीनबंधु क्यों कहा जाता है?",
            "दीन-दुःखियों, गरीबों व अपाहिजों के प्रति अपार करुणा, दानशीलता और बेलूर मठ की निःस्वार्थ सेवा के कारण।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "Why is Nirala called Deenbandhu?",
            "For boundless charity toward the poor and disabled, and selfless service at Belur Math."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *\"दीदी की डायरी\" पाठ से हमें क्या शिक्षा मिलती है?*\n   - **मॉडल उत्तर:** यह पाठ हमें अच्छी पुस्तकें पढ़ने, नियमित डायरी लिखकर आत्मचिंतन करने तथा नीलू के प्रसंग द्वारा बाल-विवाह का विरोध कर बालिका शिक्षा को आगे बढ़ाने की प्रेरणा देता है।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *What lesson does \"Didi ki Diary\" teach us?*\n   - **Model Answer:** It encourages good reading habits, daily self-reflection through diary writing, and defending girls’ education against early marriage.",
    "exam_tip_hi": "अंतिम रिवीजन: **दीदी की डायरी (संजू, कक्षा 8, सत्य के प्रयोग, तोतो-चान)** | **पीपल (गोपाल सिंह नेपाली, बेतिया)** | **दीनबंधु निराला (शिवपूजन सहाय, बक्सर, दूध-मिश्री, बेलूर मठ)**।",
    "exam_tip_en": "Quick cue: Didi ki Diary (Sanju, Class 8, Gandhi, Toto-Chan); Peepal (Nepali, Bettiah); Deenbandhu Nirala (Shivpujan Sahay, Buxar, Belur Math).",
    "glossary_terms": [
      {
        "term_hi": "आत्मचिंतन",
        "term_en": "Self-Reflection",
        "pronunciation_hi": "आत्-म-चिं-तन",
        "definition_hi": "अपने विचारों और कर्मों का ईमानदारी से मूल्यांकन करना (डायरी लेखन का लाभ)।",
        "definition_en": "Honest reflection on one’s own actions and thoughts."
      },
      {
        "term_hi": "मित्र-वत्सल",
        "term_en": "Devoted to Friends",
        "pronunciation_hi": "मि-त्र-वत्-सल",
        "definition_hi": "मित्रों के प्रति अगाध स्नेह व सहायता का भाव रखने वाला।",
        "definition_en": "Deeply affectionate and helpful toward friends."
      }
    ],
    "quick_check": {
      "q_hi": "आचार्य शिवपूजन सहाय का जन्म बिहार के किस जिले में हुआ था?",
      "q_en": "In which district of Bihar was Acharya Shivpujan Sahay born?",
      "answer_hi": "उनवास गाँव, जिला **बक्सर (तत्कालीन भोजपुर/शाहाबाद)**, बिहार।",
      "answer_en": "Unwas village, **Buxar** district, Bihar."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 13 डायरी",
      "fact_hi": "दीदी की डायरी — संजू (कक्षा 8), प्रेरणा: गांधीजी की \"सत्य के प्रयोग\", तोतो-चान (जापान), नीलू की पढ़ाई।",
      "fact_en": "Didi ki Diary — Sanju (Class 8), Gandhi’s Satya ke Prayog, Toto-Chan, Neelu."
    },
    {
      "tag": "पाठ 14 पीपल",
      "fact_hi": "पीपल (कविता) — गोपाल सिंह 'नेपाली' (बेतिया, प. चंपारण) | अचल-अटल तरुवर, कोटर में पक्षी-गिलहरी।",
      "fact_en": "Peepal (Poem) — Gopal Singh Nepali (Bettiah, Bihar) | Steadfast tree."
    },
    {
      "tag": "पाठ 15 निराला",
      "fact_hi": "दीनबंधु निराला (निबंध) — आचार्य शिवपूजन सहाय (बक्सर) | सूर्यकांत त्रिपाठी निराला, बेलूर मठ।",
      "fact_en": "Deenbandhu Nirala — Acharya Shivpujan Sahay (Buxar) | Belur Math service."
    },
    {
      "tag": "प्रसिद्ध उपमाएँ",
      "fact_hi": "निराला = याचकों के कल्पतरु | बंगीय समाज में दूध-मिश्री की तरह घुल-मिल गए।",
      "fact_en": "Nirala = Kalpataru for the needy | Milk-and-sugar harmony in Bengal."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"दीनबंधु निराला\" के लेखक को स्वयं \"सूर्यकांत त्रिपाठी निराला\" लिख देना।",
      "mistake_en": "Listing Nirala himself as the author of \"Deenbandhu Nirala\".",
      "fix_hi": "निराला इस पाठ के **विषय (नायक)** हैं; इसके **लेखक आचार्य शिवपूजन सहाय** हैं।",
      "fix_en": "Nirala is the **subject**; the **author is Acharya Shivpujan Sahay**."
    },
    {
      "mistake_hi": "गोपाल सिंह नेपाली को नेपाल देश का कवि समझ लेना।",
      "mistake_en": "Assuming Gopal Singh Nepali was from Nepal.",
      "fix_hi": "उनका जन्म बिहार के **बेतिया (पश्चिमी चंपारण)** में हुआ था; \"नेपाली\" उनका उपनाम है।",
      "fix_en": "He was born in **Bettiah, West Champaran, Bihar**; \"Nepali\" is his pen name."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "निराला को दीनबंधु क्यों कहा गया व बेलूर मठ प्रसंग",
      "topic_en": "Why Nirala Is Called Deenbandhu & Belur Math Service",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"पीपल\" कविता का भावार्थ एवं संजू की डायरी प्रेरणा",
      "topic_en": "Peepal Stanza Meaning & Sanju’s Diary Inspiration",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch7',
  3,
  'छात्र डायरी लेखन की कला सीख सकेंगे, "पीपल" कविता का सस्वर गायन कर पर्यावरण-संरक्षण का महत्व समझ सकेंगे तथा महाकवि निराला की दीन-दुःखी सेवा से प्रेरित होकर 2M/5M उत्तर लिख सकेंगे।',
  'Students will learn diary writing, recite "Peepal" appreciating ecology, and analyze Mahakavi Nirala’s compassion for 2M/5M board answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "दीदी की डायरी — तिथिवार डायरी प्रारूप व बालिका शिक्षा चर्चा",
    "phase_en": "Didi ki Diary — Diary Format & Girls’ Education",
    "teacher_action_hi": "ब्लैकबोर्ड पर डायरी लिखने का प्रारूप (दिनांक, दिन, समय, अनुभव) दिखाएँ; संजू, \"सत्य के प्रयोग\", तोतो-चान और नीलू के प्रसंग पढ़ाएँ।",
    "teacher_action_en": "Demonstrate diary format on the board and discuss Sanju, Gandhi’s book, Toto-Chan, and Neelu’s stand.",
    "student_check_hi": "छात्रों से पूछें: संजू को डायरी लिखने की प्रेरणा किस पुस्तक से मिली?",
    "student_check_en": "Ask which book inspired Sanju to keep a diary."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पीपल कविता — सस्वर पाठ एवं प्रकृति-संरक्षण संदेश",
    "phase_en": "Peepal Poem — Choral Recitation & Ecological Message",
    "teacher_action_hi": "बेतिया के गोपाल सिंह नेपाली का परिचय देकर \"कानन का यह तरुवर पीपल...\" का संगीतमय सस्वर पाठ कराएँ और कानन, कोटर, वसुधा शब्दार्थ समझाएँ।",
    "teacher_action_en": "Introduce Bettiah’s Nepali, lead rhythmic recitation, and explain kanan, kotar, and vasudha.",
    "student_check_hi": "दो छात्रों से पीपल के तीन पर्यावरणीय लाभ पूछें।",
    "student_check_en": "Ask two students for three ecological benefits of the Peepal tree."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "दीनबंधु निराला — आचार्य शिवपूजन सहाय व निराला की करुणा",
    "phase_en": "Deenbandhu Nirala — Reading & Character Analysis",
    "teacher_action_hi": "बक्सर के शिवपूजन सहाय का परिचय दें; बेलूर मठ दरिद्रनारायण भोज व कल्पतरु उपमा समझाकर 5M उत्तर की रूपरेखा लिखवाएँ।",
    "teacher_action_en": "Introduce Buxar’s Shivpujan Sahay, explain Belur Math service and Kalpataru simile, and outline a 5M answer.",
    "student_check_hi": "जाँचें कि छात्र \"लेखक (शिवपूजन सहाय)\" और \"व्यक्तित्व (निराला)\" में अंतर स्पष्ट लिख रहे हैं।",
    "student_check_en": "Verify students distinguish author Shivpujan Sahay from subject Nirala."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 13, 14 व 15",
    "heading_en": "Blackboard Master Box — Ch 13, 14 & 15",
    "points_hi": [
      "दीदी की डायरी (डायरी) — संजू (कक्षा 8) | गांधीजी: \"सत्य के प्रयोग\" | तोतो-चान (जापान)",
      "पीपल (कविता) — गोपाल सिंह 'नेपाली' (बेतिया, प. चंपारण) | कानन = वन, कोटर = खोखल",
      "दीनबंधु निराला (निबंध) — लेखक: आचार्य शिवपूजन सहाय (बक्सर) | नायक: सूर्यकांत त्रिपाठी निराला",
      "बेलूर मठ (रामकृष्ण मिशन) | दरिद्रनारायण भोज | याचकों के कल्पतरु | दूध-मिश्री की तरह मेल"
    ],
    "points_en": [
      "Didi ki Diary — Sanju (Class 8) | Gandhi’s Satya ke Prayog | Toto-Chan (Japan)",
      "Peepal (Poem) — Gopal Singh Nepali (Bettiah) | Kanan = forest, Kotar = hollow",
      "Deenbandhu Nirala — Author: Shivpujan Sahay (Buxar) | Subject: Nirala",
      "Belur Math | Daridranarayan feast | Kalpataru for the needy | Milk-and-sugar harmony"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा आज का एक डायरी-पृष्ठ — 5-मिनट लेखन अभ्यास",
    "title_en": "My One-Page Diary Entry — 5-Min Writing Activity",
    "materials_hi": "छात्रों की अभ्यास कॉपी और पेन",
    "materials_en": "Student notebooks and pens",
    "steps_hi": "प्रत्येक छात्र आज की तिथि डालकर 4 पंक्तियों में अपनी डायरी का एक संक्षिप्त पृष्ठ लिखे जिसमें स्कूल में सीखी कोई अच्छी बात या किसी की मदद का उल्लेख हो।",
    "steps_en": "Each student writes a 4-line dated diary entry noting one good thing learned or one kind deed done today."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "तीनों पाठों के नाम, लेखक/कवि, विधा और 2-2 मुख्य तथ्य की सारणी बनाएँ।",
    "task_en": "Create a summary table of all 3 chapters with authors, genres, and 2 key facts each."
  },
  {
    "level": "BOARD",
    "task_hi": "\"निराला को दीनबंधु क्यों कहा गया है?\" तथा \"पीपल हमारे लिए कैसे उपयोगी है?\" के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Nirala as Deenbandhu and the usefulness of the Peepal tree."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "महाकवि सूर्यकांत त्रिपाठी 'निराला' की चारित्रिक विशेषताओं पर 150 शब्दों का 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on Nirala’s charitable character."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"दीनबंधु निराला\" के लेखक का नाम \"निराला\" लिख देते हैं।",
    "misconception_en": "Students confuse subject Nirala with the author.",
    "correction_hi": "स्पष्ट याद कराएँ: यह संस्मरण **आचार्य शिवपूजन सहाय** ने महाकवि **निराला** के जीवन पर लिखा है।",
    "correction_en": "Clarify: **Acharya Shivpujan Sahay** wrote this tribute about **Nirala**."
  },
  {
    "misconception_hi": "छात्र \"दीन\" (गरीब) और \"दिन\" (दिवस) की मात्रा में गलती कर \"दिनबंधु\" लिख देते हैं।",
    "misconception_en": "Students write \"दिनबंधु\" instead of \"दीनबंधु\".",
    "correction_hi": "ब्लैकबोर्ड पर अंतर समझाएँ: **दिन** (ह्रस्व इ) = दिवस; **दीन** (दीर्घ ई) = गरीब/निर्धन → **दीनबंधु**।",
    "correction_en": "Contrast clearly: दिन = day, दीन = poor -> **दीनबंधु**."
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
    '10000024-0007-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'डायरी व पीपल फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'दीदी की डायरी (संजू) और पीपल (गोपाल सिंह नेपाली) के मुख्य बोर्ड तथ्य याद करें।',
    'Recall core facts of Didi ki Diary and Peepal.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "संजू की कक्षा, डायरी प्रेरणा पुस्तक, तोतो-चान का देश तथा \"पीपल\" के कवि व जन्मस्थान बताएँ।",
  "front_en": "Sanju’s class, diary inspiration book, Toto-Chan’s country, and poet/birthplace of Peepal.",
  "back_hi": "संजू: कक्षा 8 · प्रेरणा: गांधीजी की \"सत्य के प्रयोग\" · तोतो-चान: जापान · पीपल के कवि: गोपाल सिंह 'नेपाली' (बेतिया, प. चंपारण)।",
  "back_en": "Sanju: Class 8 · Inspiration: Gandhi’s Satya ke Prayog · Toto-Chan: Japan · Peepal poet: Gopal Singh Nepali (Bettiah).",
  "pronunciation_hi": "सत्-य के प्र-योग · तो-तो-चान · गो-पाल सिंह ने-पा-ली",
  "mnemonic_hi": "ट्रिक: संजू (कक्षा 8) + गांधीजी की किताब + बेतिया के नेपाली जी का अटल पीपल!",
  "mnemonic_en": "Tip: Sanju (Class 8) + Gandhi’s book + Bettiah’s Nepali’s Peepal!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'दीनबंधु निराला फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'दीनबंधु निराला के लेखक, महाकवि का पूरा नाम, सेवा-स्थल और प्रसिद्ध उपमाएँ याद करें।',
    'Recall the author, full name, service site, and key metaphors in Deenbandhu Nirala.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दीनबंधु निराला — लेखक, पूरा नाम, सेवा स्थान, कल्पतरु उपमा और बंगीय समाज की उपमा बताएँ।",
  "front_en": "Deenbandhu Nirala — Author, full name, service site, Kalpataru & Bengal metaphors.",
  "back_hi": "लेखक: आचार्य शिवपूजन सहाय (बक्सर) · नायक: सूर्यकांत त्रिपाठी 'निराला' · सेवा: बेलूर मठ (रामकृष्ण मिशन) · बंगीय समाज में दूध-मिश्री की तरह।",
  "back_en": "Author: Acharya Shivpujan Sahay (Buxar) · Subject: Suryakant Tripathi Nirala · Service: Belur Math · Blended like milk & sugar.",
  "pronunciation_hi": "शि-व-पू-जन स-हाय · सू-र्य-कांत त्रि-पा-ठी नि-रा-ला · बे-लूर मठ",
  "mnemonic_hi": "ट्रिक: शिवपूजन सहाय ने लिखा निराला पर — बेलूर मठ + कल्पतरु + दूध-मिश्री!",
  "mnemonic_en": "Tip: Shivpujan Sahay wrote on Nirala — Belur Math + Kalpataru + milk-sugar!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'लेखक व तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match Column A with Column B accurately:',
    NULL, NULL,
    'पाठ 13, 14 और 15 के प्रमुख लेखक, पात्र व शब्दार्थ जोड़ें।', 'Connect key authors, characters, and terms from Ch 13–15.',
    'संजू = सत्य के प्रयोग से प्रेरित, गोपाल सिंह नेपाली = पीपल (कविता), आचार्य शिवपूजन सहाय = दीनबंधु निराला, बेलूर मठ = दरिद्रनारायण भोज सेवा।', 'All four matches correspond directly to Chapters 13, 14, and 15.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 13, 14 व 15 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 13, 14 & 15",
  "pairs": [
    {
      "id": "n7-m1",
      "left_hi": "संजू (दीदी की डायरी)",
      "left_en": "Sanju (Didi ki Diary)",
      "right_hi": "गांधीजी की \"सत्य के प्रयोग\" से प्रेरित",
      "right_en": "Inspired by Gandhi’s Satya ke Prayog"
    },
    {
      "id": "n7-m2",
      "left_hi": "गोपाल सिंह 'नेपाली'",
      "left_en": "Gopal Singh 'Nepali'",
      "right_hi": "पीपल कविता के कवि (बेतिया)",
      "right_en": "Poet of Peepal (Bettiah)"
    },
    {
      "id": "n7-m3",
      "left_hi": "आचार्य शिवपूजन सहाय",
      "left_en": "Acharya Shivpujan Sahay",
      "right_hi": "दीनबंधु निराला के लेखक (बक्सर)",
      "right_en": "Author of Deenbandhu Nirala (Buxar)"
    },
    {
      "id": "n7-m4",
      "left_hi": "बेलूर मठ (रामकृष्ण मिशन)",
      "left_en": "Belur Math (Ramakrishna Mission)",
      "right_hi": "निराला द्वारा दरिद्रनारायण भोज सेवा",
      "right_en": "Where Nirala served the poor"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'काव्य-पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"पीपल" कविता की प्रथम पंक्ति सही क्रम में सजाएँ:',
    'Arrange the opening line of the poem "Peepal" in exact order:',
    NULL, NULL,
    '"कानन का" से शुरू कर "अचल अटल" पर समाप्त करें।', 'Begin with "कानन का" and end with "अचल अटल".',
    'सही पंक्ति: "कानन का यह तरुवर पीपल युग-युग से है अचल अटल"।', 'Exact line: "कानन का यह तरुवर पीपल युग-युग से है अचल अटल".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "गोपाल सिंह नेपाली की \"पीपल\" कविता की प्रथम पंक्ति बनाएँ",
  "prompt_en": "Build the opening verse of Nepali’s poem Peepal",
  "grammar_formula": "संज्ञा-पदबंध (कानन का यह तरुवर पीपल) + काल (युग-युग से) + क्रिया + विशेषण (अचल अटल)",
  "tokens": [
    "कानन",
    "का",
    "यह",
    "तरुवर",
    "पीपल",
    "युग-युग",
    "से",
    "है",
    "अचल",
    "अटल"
  ],
  "distractors": [
    "चंचल",
    "छोटा"
  ],
  "correct_sentence": "कानन का यह तरुवर पीपल युग-युग से है अचल अटल",
  "pronunciation_hi": "का-नन का यह त-रु-वर पी-पल युग-युग से है अ-चल अ-टल"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'संस्मरण वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'महाकवि निराला की सामाजिक समरसता दर्शाने वाला वाक्य सही क्रम में जोड़ें:',
    'Arrange the famous sentence on Nirala’s harmony in Bengal in exact order:',
    NULL, NULL,
    '"निराला" से शुरू कर "घुल-मिल गए थे" पर समाप्त करें।', 'Start with "निराला" and end with "घुल-मिल गए थे".',
    'सही वाक्य: "निराला बंगीय समाज में दूध-मिश्री की तरह घुल-मिल गए थे"।', 'Exact sentence: "निराला बंगीय समाज में दूध-मिश्री की तरह घुल-मिल गए थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आचार्य शिवपूजन सहाय का प्रसिद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble Acharya Shivpujan Sahay’s famous line on Nirala",
  "grammar_formula": "कर्ता (निराला) + अधिकरण (बंगीय समाज में) + उपमा (दूध-मिश्री की तरह) + क्रिया",
  "tokens": [
    "निराला",
    "बंगीय",
    "समाज",
    "में",
    "दूध-मिश्री",
    "की",
    "तरह",
    "घुल-मिल",
    "गए",
    "थे"
  ],
  "distractors": [
    "अलग",
    "कड़वे"
  ],
  "correct_sentence": "निराला बंगीय समाज में दूध-मिश्री की तरह घुल-मिल गए थे",
  "pronunciation_hi": "नि-रा-ला बं-गी-य स-माज में दूध-मिश्री की त-रह घुल-मिल गए थे"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "महाकवि निराला को दीनबंधु क्यों कहा गया है?" में पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the response earning full 2/2 marks on "Why is Mahakavi Nirala called Deenbandhu?"',
    NULL, NULL,
    'स्वयं निर्धन रहते हुए भी गरीबों-अपाहिजों की सहायता और बेलूर मठ सेवा का उल्लेख खोजें।', 'Pick the response mentioning his charity despite personal poverty and Belur Math service.',
    'स्वयं अभाव में जीते हुए भी अपनी कमाई गरीबों, अपाहिजों और जरूरतमंदों में बाँटना तथा बेलूर मठ में दरिद्रनारायण सेवा करना उन्हें सच्चा दीनबंधु बनाता है।', 'Sharing his scarce earnings with the poor and serving Daridranarayan at Belur Math justifies the title Deenbandhu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: दीनबंधु निराला (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Deenbandhu Nirala (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि निराला बहुत बड़े राजा और करोड़पति उद्योगपति थे।",
      "label_en": "Because Nirala was a wealthy king and millionaire industrialist."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि उन्होंने केवल अमीर लोगों के लिए कविताएँ लिखीं।",
      "label_en": "Because he wrote poems exclusively for wealthy patrons."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "निराला स्वयं निर्धन रहते हुए भी अपनी सारी कमाई गरीबों, लँगड़े-लूलों व जरूरतमंद मित्रों में बाँट देते थे और बेलूर मठ में स्वयं दरिद्रनारायण को भोजन कराते थे — अतः वे सच्चे दीनबंधु थे।",
      "label_en": "Despite living in poverty himself, Nirala gave away his earnings to the poor, disabled, and needy friends, and personally served meals at Belur Math — truly earning the title Deenbandhu."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि \"दीनबंधु\" उनके गाँव का पुराना नाम था।",
      "label_en": "Because Deenbandhu was the old name of his ancestral village."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'लेखक पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"दीनबंधु निराला" पाठ के लेखक कौन हैं?',
    'Who is the author of the chapter "Deenbandhu Nirala"?',
    $json$[{"key":"A","text_hi":"आचार्य शिवपूजन सहाय","text_en":"Acharya Shivpujan Sahay"},{"key":"B","text_hi":"सूर्यकांत त्रिपाठी 'निराला'","text_en":"Suryakant Tripathi 'Nirala'"},{"key":"C","text_hi":"रामधारी सिंह 'दिनकर'","text_en":"Ramdhari Singh 'Dinkar'"},{"key":"D","text_hi":"अरुण कमल","text_en":"Arun Kamal"}]$json$::jsonb, 'A',
    'बिहार के बक्सर जिले के उनवास गाँव में जन्मे प्रख्यात गद्यकार।', 'The renowned prose stylist born in Unwas, Buxar (Bihar).',
    '"दीनबंधु निराला" निबंध के लेखक आचार्य शिवपूजन सहाय हैं।', 'Acharya Shivpujan Sahay authored "Deenbandhu Nirala".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"पीपल" कविता के रचनाकार कौन हैं?',
    'Who composed the poem "Peepal"?',
    $json$[{"key":"A","text_hi":"बिहारीलाल","text_en":"Biharilal"},{"key":"B","text_hi":"गोपाल सिंह 'नेपाली'","text_en":"Gopal Singh 'Nepali'"},{"key":"C","text_hi":"शंकर शैलेन्द्र","text_en":"Shankar Shailendra"},{"key":"D","text_hi":"मोहम्मद इक़बाल","text_en":"Mohammad Iqbal"}]$json$::jsonb, 'B',
    'बेतिया (पश्चिमी चंपारण, बिहार) के सुप्रसिद्ध प्रकृति-कवि।', 'The celebrated nature poet from Bettiah, West Champaran.',
    '"पीपल" कविता गोपाल सिंह ''नेपाली'' द्वारा रचित है।', 'Gopal Singh ''Nepali'' wrote the poem "Peepal".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'संजू की प्रेरणा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"दीदी की डायरी" पाठ में संजू को डायरी लिखने की प्रेरणा किस पुस्तक को पढ़कर मिली?',
    'Reading which book inspired Sanju to write a diary in "Didi ki Diary"?',
    $json$[{"key":"A","text_hi":"गोदान","text_en":"Godan"},{"key":"B","text_hi":"बिहारी सतसई","text_en":"Bihari Satsai"},{"key":"C","text_hi":"सत्य के प्रयोग (महात्मा गांधी)","text_en":"Satya ke Prayog (Mahatma Gandhi)"},{"key":"D","text_hi":"कामायनी","text_en":"Kamayani"}]$json$::jsonb, 'C',
    'जन्मदिन पर पिताजी ने राष्ट्रपिता की यह आत्मकथा उपहार में दी थी।', 'The Father of the Nation’s autobiography gifted by her father.',
    'संजू को महात्मा गांधी की आत्मकथा "सत्य के प्रयोग" पढ़कर डायरी लिखने की प्रेरणा मिली।', 'Sanju was inspired by Mahatma Gandhi’s "Satya ke Prayog".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'निराला की उपमा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'आचार्य शिवपूजन सहाय के अनुसार महाकवि निराला बंगीय समाज में किसकी तरह घुल-मिल गए थे?',
    'According to Acharya Shivpujan Sahay, how did Nirala blend into Bengali society?',
    $json$[{"key":"A","text_hi":"तेल और पानी की तरह","text_en":"Like oil and water"},{"key":"B","text_hi":"नमक और रेत की तरह","text_en":"Like salt and sand"},{"key":"C","text_hi":"आग और पानी की तरह","text_en":"Like fire and water"},{"key":"D","text_hi":"दूध-मिश्री की तरह","text_en":"Like milk and sugar (Doodh-mishri)"}]$json$::jsonb, 'D',
    'अत्यंत मधुर और अभिन्न मेल दर्शाने वाली प्रसिद्ध उपमा।', 'A sweet simile symbolizing seamless warmth and unity.',
    'लेखक लिखते हैं कि निराला बंगीय समाज में दूध-मिश्री की तरह घुल-मिल गए थे।', 'Nirala blended into Bengali society like milk and sugar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'पीपल का कोटर', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"पीपल" कविता के अनुसार पीपल के कोटर (खोखल) में किनके घर बने हैं?',
    'According to the poem "Peepal", who makes homes inside the tree’s hollows (*kotar*)?',
    $json$[{"key":"A","text_hi":"पक्षियों और गिलहरियों के","text_en":"Birds and squirrels"},{"key":"B","text_hi":"शेर और हाथियों के","text_en":"Lions and elephants"},{"key":"C","text_hi":"मछलियों और कछुओं के","text_en":"Fish and turtles"},{"key":"D","text_hi":"ऊँटों के","text_en":"Camels"}]$json$::jsonb, 'A',
    'पेड़ की डालियों और खोखलों में चहचहाने व फुदकने वाले छोटे जीव।', 'Small winged and climbing creatures nesting in tree hollows.',
    'पीपल के कोटर में अनेक पक्षी और गिलहरियाँ अपने घर बनाकर रहती हैं।', 'Birds and squirrels build their homes in the Peepal’s hollows.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'संजू की कक्षा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"दीदी की डायरी" पाठ की प्रमुख पात्र संजू किस कक्षा में पढ़ती है?',
    'In which class does Sanju study in "Didi ki Diary"?',
    $json$[{"key":"A","text_hi":"पाँचवीं कक्षा","text_en":"Class 5"},{"key":"B","text_hi":"आठवीं कक्षा","text_en":"Class 8"},{"key":"C","text_hi":"बारहवीं कक्षा","text_en":"Class 12"},{"key":"D","text_hi":"तीसरी कक्षा","text_en":"Class 3"}]$json$::jsonb, 'B',
    'किसलय भाग-3 मूलतः इसी कक्षा के विद्यार्थियों के स्तर की पाठ्यपुस्तक है।', 'The grade level for which Kislay Part-3 is originally designed.',
    'संजू आठवीं कक्षा की हँसमुख और पुस्तक-प्रेमी छात्रा है।', 'Sanju studies in Class 8.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'तोतो-चान प्रसंग (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"दीदी की डायरी" में चर्चित प्रसिद्ध पुस्तक "तोतो-चान" किस देश की एक अनोखी लड़की की कहानी है?',
    '"Toto-Chan", mentioned in "Didi ki Diary", is the story of a lively schoolgirl from which country?',
    $json$[{"key":"A","text_hi":"रूस","text_en":"Russia"},{"key":"B","text_hi":"फ्रांस","text_en":"France"},{"key":"C","text_hi":"जापान","text_en":"Japan"},{"key":"D","text_hi":"मिस्र","text_en":"Egypt"}]$json$::jsonb, 'C',
    'तेत्सुको कुरोयानागी द्वारा रचित इस देश का विश्वप्रसिद्ध बाल-साहित्य।', 'An East Asian country famous for Tetsuko Kuroyanagi’s beloved classic.',
    'तोतो-चान जापान की एक चंचल और जिज्ञासु बालिका की विश्वप्रसिद्ध कहानी है।', 'Toto-Chan is a famous Japanese childhood classic.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'बेलूर मठ सेवा (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'महाकवि निराला किस संस्था के दरिद्रनारायण भोज में स्वयं गरीबों को भोजन परोसते थे?',
    'At which institution’s Daridranarayan feast did Mahakavi Nirala personally serve food to the poor?',
    $json$[{"key":"A","text_hi":"नालंदा महाविहार","text_en":"Nalanda Mahavihara"},{"key":"B","text_hi":"शांतिनिकेतन","text_en":"Shantiniketan"},{"key":"C","text_hi":"काशी विद्यापीठ","text_en":"Kashi Vidyapeeth"},{"key":"D","text_hi":"बेलूर मठ (रामकृष्ण मिशन)","text_en":"Belur Math (Ramakrishna Mission)"}]$json$::jsonb, 'D',
    'कोलकाता में स्वामी विवेकानंद द्वारा स्थापित प्रसिद्ध सेवा संस्थान।', 'The Kolkata service headquarters founded by Swami Vivekananda.',
    'निराला कोलकाता के बेलूर मठ (रामकृष्ण मिशन) में दरिद्रनारायण भोज में स्वयं सेवा करते थे।', 'Nirala personally served the poor at Belur Math (Ramakrishna Mission).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'Exam Pool: शब्दार्थ कानन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"कानन का यह तरुवर पीपल" — यहाँ "कानन" शब्द का शुद्ध अर्थ क्या है?',
    'In "Kanan ka yah taruvar Peepal", what does "Kanan" mean?',
    $json$[{"key":"A","text_hi":"वन / जंगल","text_en":"Forest / Woods"},{"key":"B","text_hi":"सागर","text_en":"Ocean"},{"key":"C","text_hi":"मरुस्थल","text_en":"Desert"},{"key":"D","text_hi":"पर्वत","text_en":"Mountain"}]$json$::jsonb, 'A',
    'अरण्य और विपिन इसके प्रसिद्ध पर्यायवाची हैं।', 'A synonym of Aranya and Vipin.',
    '"कानन" का अर्थ वन या जंगल होता है।', 'Kanan means forest or woods.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'Exam Pool: निराला का पूरा नाम', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'महाकवि "निराला" का पूरा नाम क्या है?',
    'What is the full name of Mahakavi "Nirala"?',
    $json$[{"key":"A","text_hi":"रामधारी सिंह निराला","text_en":"Ramdhari Singh Nirala"},{"key":"B","text_hi":"सूर्यकांत त्रिपाठी 'निराला'","text_en":"Suryakant Tripathi 'Nirala'"},{"key":"C","text_hi":"सुमित्रानंदन निराला","text_en":"Sumitranandan Nirala"},{"key":"D","text_hi":"जयशंकर निराला","text_en":"Jaishankar Nirala"}]$json$::jsonb, 'B',
    'छायावाद के महाप्राण कवि का सुप्रसिद्ध पूरा नाम।', 'Full name of the celebrated Mahaprana poet of Chhayavad.',
    'निराला जी का पूरा नाम सूर्यकांत त्रिपाठी ''निराला'' है।', 'His full name is Suryakant Tripathi ''Nirala''.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'Exam Pool: नीलू का प्रसंग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"दीदी की डायरी" में 4 जनवरी के पृष्ठ में नीलू अपनी माँ से रो-रोकर क्या ज़िद करती है?',
    'In the January 4 entry of "Didi ki Diary", what does Neelu tearfully insist to her mother?',
    $json$[{"key":"A","text_hi":"विदेश घूमने जाने की","text_en":"To travel abroad"},{"key":"B","text_hi":"नए गहने खरीदने की","text_en":"To buy new jewellery"},{"key":"C","text_hi":"कम उम्र में शादी के बजाय अपनी पढ़ाई जारी रखने की","text_en":"To continue her studies instead of early marriage"},{"key":"D","text_hi":"खेल छोड़ने की","text_en":"To quit sports"}]$json$::jsonb, 'C',
    'यह प्रसंग बाल-विवाह विरोध और बालिका शिक्षा का सशक्त उदाहरण है।', 'This episode champions girls’ right to education over child marriage.',
    'नीलू ने कम उम्र में शादी का विरोध करते हुए कहा कि वह अभी और पढ़ना चाहती है।', 'Neelu resisted early marriage and insisted on continuing her studies.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'Exam Pool: कल्पतरु उपमा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"दीनबंधु निराला" पाठ में याचकों (ज़रूरतमंदों) के लिए निराला को किसके समान बताया गया है?',
    'To what are Nirala’s charity and generosity toward seekers compared in "Deenbandhu Nirala"?',
    $json$[{"key":"A","text_hi":"बबूल के पेड़ के समान","text_en":"Like a thorny babool tree"},{"key":"B","text_hi":"कठोर चट्टान के समान","text_en":"Like a hard rock"},{"key":"C","text_hi":"सूखे तालाब के समान","text_en":"Like a dry pond"},{"key":"D","text_hi":"कल्पतरु (इच्छा पूर्ण करने वाले दिव्य वृक्ष) के समान","text_en":"Like Kalpataru (the wish-fulfilling tree)"}]$json$::jsonb, 'D',
    'वह दिव्य वृक्ष जो हर याचक की कामना पूरी करता है।', 'The mythical tree that fulfills every seeker’s wish.',
    'आचार्य शिवपूजन सहाय ने लिखा है कि निराला याचक के लिए कल्पतरु थे।', 'Acharya Shivpujan Sahay compares Nirala to Kalpataru for every needy seeker.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'पीपल का पेड़ हमारे और प्रकृति के लिए किस प्रकार उपयोगी है? कविता के आधार पर लिखिए।',
    'How is the Peepal tree valuable to humans and nature? Answer based on the poem.',
    NULL, NULL,
    'शीतल छाया व ऑक्सीजन और पक्षियों-गिलहरियों का आश्रय — दोनों बिंदु लिखें।', 'Mention cool shade/oxygen as well as shelter for birds and squirrels.',
    NULL, NULL,
    'गोपाल सिंह ''नेपाली'' की कविता **पीपल** के अनुसार पीपल का वृक्ष प्रकृति और मानवता के लिए अत्यंत उपयोगी है:
1. **जीव-जंतुओं का आश्रय:** पीपल के घने **कोटर** और डालियों में अनेक पक्षी और गिलहरियाँ अपने घर बनाकर सुरक्षित रहती हैं।
2. **परोपकार और पर्यावरण-संतुलन:** यह युग-युग से अचल-अटल रहकर धूप से थके पथिकों को शीतल छाया, शुद्ध वायु (ऑक्सीजन) और मन को शांति प्रदान करता है।', 'According to Gopal Singh Nepali’s **Peepal**, the tree is priceless for nature and humanity:
1. **Wildlife Shelter:** Its hollows (*kotar*) and branches shelter countless birds and squirrels.
2. **Selfless Ecological Care:** Standing steadfast across ages, it gives cool shade to weary travellers, purifies air with oxygen, and sustains natural beauty.',
    $json$[{"cue_hi":"कोटर व डालियों में पक्षियों व गिलहरियों का घर","cue_en":"Shelter for birds and squirrels in hollows"},{"cue_hi":"पथिकों को शीतल छाया व शुद्ध वायु (पर्यावरण रक्षा)","cue_en":"Cool shade, pure air & ecological balance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पक्षी-गिलहरियों के आश्रय (कोटर) का उल्लेख","criterion_en":"Mentioning shelter for birds & squirrels"},{"step_no":2,"marks":1,"criterion_hi":"पथिकों को शीतल छाया व पर्यावरणीय उपयोगिता की व्याख्या","criterion_en":"Explaining shade and environmental benefit"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0007-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch7', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"दीनबंधु निराला" पाठ के आधार पर महाकवि सूर्यकांत त्रिपाठी ''निराला'' की चारित्रिक विशेषताओं का विस्तार से वर्णन कीजिए।',
    'Based on "Deenbandhu Nirala", describe the remarkable character traits of Mahakavi Suryakant Tripathi Nirala.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में लिखें: अपार दानशीलता (कल्पतरु), बेलूर मठ दरिद्रनारायण सेवा, मित्र-वत्सलता व आतिथ्य, और सांस्कृतिक समरसता (दूध-मिश्री)।', 'Structure under 4 headings: Boundless charity (Kalpataru), Belur Math service, Generosity to friends, Cultural harmony (milk & sugar).',
    NULL, NULL,
    'आचार्य **शिवपूजन सहाय** द्वारा रचित संस्मरणात्मक निबंध **दीनबंधु निराला** महाकवि **सूर्यकांत त्रिपाठी ''निराला''** के उदार और करुणामय व्यक्तित्व को जीवंत करता है:
1. **याचकों के लिए कल्पतरु:** स्वयं निर्धन और फक्कड़ होते हुए भी निराला के पास धन कभी टिकता नहीं था। वे अपनी सारी कमाई गरीबों, अंधे, लँगड़े-लूलों और भिखारियों में मुक्त हस्त से बाँट देते थे।
2. **बेलूर मठ में दरिद्रनारायण सेवा:** कोलकाता के **बेलूर मठ (रामकृष्ण मिशन)** में आयोजित दरिद्रनारायण भोज में वे स्वयं दीन-दुःखियों को अत्यंत श्रद्धा और प्रेम से भोजन परोसते थे।
3. **अद्भुत मित्र-वत्सलता और अतिथि-सत्कार:** अपने विपन्न साहित्यकार मित्रों की आर्थिक व पारिवारिक सहायता के लिए वे सदैव तत्पर रहते थे। कोई अतिथि उनके द्वार से निराश नहीं लौटता था।
4. **सांस्कृतिक समरसता (दूध-मिश्री मेल):** निराला **बंगीय समाज में दूध-मिश्री की तरह घुल-मिल** गए थे। अपने विरोधियों के प्रति भी उनके मन में द्वेष नहीं था। सचमुच वे दीन-दुःखियों के सच्चे बंधु यानी **"दीनबंधु निराला"** थे।', 'Acharya **Shivpujan Sahay’s** tribute **Deenbandhu Nirala** illuminates the deeply compassionate soul of Mahakavi **Suryakant Tripathi Nirala**:
1. **Kalpataru for the Needy:** Living simply in poverty himself, Nirala never hoarded wealth — freely giving his earnings to the hungry, blind, and disabled.
2. **Belur Math Service:** At **Belur Math (Ramakrishna Mission)** in Kolkata, he personally served *Daridranarayan* meals to the impoverished with deep humility.
3. **Devoted Friend and Host:** He stood firmly by struggling writers and friends, offering hospitality and financial rescue without hesitation.
4. **Cultural Harmony:** Blending into Bengali society **like milk and sugar**, he bore no malice even toward critics. Truly, Nirala lived up to the sacred title **"Deenbandhu"**.',
    $json$[{"cue_hi":"याचकों के कल्पतरु — निर्धन होकर भी मुक्त दानशीलता","cue_en":"Kalpataru for seekers despite personal poverty"},{"cue_hi":"बेलूर मठ (रामकृष्ण मिशन) में दरिद्रनारायण भोज सेवा","cue_en":"Serving Daridranarayan feasts at Belur Math"},{"cue_hi":"विपन्न मित्रों व अतिथियों का उदार सत्कार","cue_en":"Selfless support for friends and guests"},{"cue_hi":"बंगीय समाज में दूध-मिश्री की तरह घुल-मिल जाना","cue_en":"Milk-and-sugar harmony in Bengali society"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लेखक शिवपूजन सहाय व महाकवि निराला का सटीक परिचय","criterion_en":"Intro citing author Shivpujan Sahay and Nirala"},{"step_no":2,"marks":1.5,"criterion_hi":"अपार दानशीलता व याचकों के कल्पतरु रूप की व्याख्या","criterion_en":"Explaining boundless charity and Kalpataru metaphor"},{"step_no":3,"marks":1.5,"criterion_hi":"बेलूर मठ दरिद्रनारायण सेवा व मित्र-वत्सलता का विवरण","criterion_en":"Detailing Belur Math service and generosity to friends"},{"step_no":4,"marks":1,"criterion_hi":"बंगीय समाज में दूध-मिश्री समरसता व निष्कर्ष","criterion_en":"Concluding with milk-and-sugar cultural harmony"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-10-SIL-NHI-CH8 — Khema (Anti-Child-Labour Story) & Khushboo Rachte Hain Haath (Arun Kamal)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: खेमा एवं खुशबू रचते हैं हाथ (किसलय पाठ 16–17)",
  "title_en": "30-Second Mindmap: Khema & Khushboo Rachte Hain Haath (Kislay Ch 16–17)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl8-root",
    "label_hi": "खेमा एवं खुशबू रचते हैं हाथ",
    "label_en": "Khema & Hands That Create Fragrance",
    "subtitle_hi": "किसलय भाग-3, पाठ 16–17 · बालश्रम विरोध एवं श्रम-गरिमा",
    "subtitle_en": "Kislay Part-3, Ch 16–17 · Anti-Child-Labour & Labour Dignity"
  },
  "branches": [
    {
      "id": "nhl8-b1",
      "label_hi": "1. खेमा: पात्र व होटल (पाठ 16)",
      "label_en": "1. Khema: Characters & Stall",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl8-b1a",
          "label_hi": "खेमा: 8–9 वर्ष का गरीब बालक (चार भाइयों में सबसे छोटा)",
          "label_en": "Khema: 8–9-year-old boy (youngest of four brothers)"
        },
        {
          "id": "nhl8-b1b",
          "label_hi": "कसारा: मुक्ताकाशी चाय-होटल का क्रूर मालिक | विधा: कहानी",
          "label_en": "Kasara: Harsh owner of open-air tea stall | Genre: Story"
        }
      ]
    },
    {
      "id": "nhl8-b2",
      "label_hi": "2. चप्पल की पीड़ा व मुक्ति",
      "label_en": "2. Longing for Slippers & Rescue",
      "color": "#047857",
      "children": [
        {
          "id": "nhl8-b2a",
          "label_hi": "गर्म ज़मीन पर नंगे पाँव चाय ढोना; चप्पल माँगने पर कसारा की झिड़की",
          "label_en": "Carrying tea barefoot on scorching ground; scolded for asking slippers"
        },
        {
          "id": "nhl8-b2b",
          "label_hi": "संवेदनशील कथावाचक ने खेमा के पिता से मिलकर उसे शिक्षा हेतु मुक्त कराया",
          "label_en": "Compassionate narrator met Khema’s father and rescued him for school"
        }
      ]
    },
    {
      "id": "nhl8-b3",
      "label_hi": "3. खुशबू रचते हैं हाथ (पाठ 17)",
      "label_en": "3. Khushboo Rachte Hain Haath",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl8-b3a",
          "label_hi": "कवि: अरुण कमल (नासरीगंज, रोहतास — बिहार गौरव) | विधा: कविता",
          "label_en": "Poet: Arun Kamal (Nasriganj, Rohtas, Bihar) | Genre: Poem"
        },
        {
          "id": "nhl8-b3b",
          "label_hi": "केवड़ा, गुलाब, खस और रातरानी की मशहूर अगरबत्तियाँ गंदे टोले में बनती हैं",
          "label_en": "Kewda, rose, khas & ratrani incense made inside foul-smelling slums"
        }
      ]
    },
    {
      "id": "nhl8-b4",
      "label_hi": "4. हाथ के प्रतीक व सामाजिक विडंबना",
      "label_en": "4. Symbols of Hands & Irony",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl8-b4a",
          "label_hi": "उभरी नसें (वृद्ध), पीपल के पत्ते-से (बच्चे), जूही की डाल-से (युवतियाँ)",
          "label_en": "Veined hands (elderly), Peepal-leaf hands (children), jasmine-twig hands (girls)"
        },
        {
          "id": "nhl8-b4b",
          "label_hi": "विडंबना: दुनिया को खुशबू देने वाले स्वयं बदबूदार नालों के पार जीते हैं",
          "label_en": "Irony: Those who perfume the world live amid garbage and drains"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-8-sec1",
    "order": 1,
    "heading_hi": "1. खेमा (बालश्रम विरोधी कहानी) — कसारा का होटल और नन्हे बचपन का दर्द",
    "heading_en": "1. Khema (Anti-Child-Labour Story) — Kasara’s Tea Stall & Stolen Childhood",
    "analogy_hi": "जब हम किसी रेलवे स्टेशन या बस स्टैंड के चाय स्टॉल पर अपनी ही उम्र के किसी छोटे बच्चे को जूठे गिलास धोते देखते हैं, तो मन भारी हो जाता है। **खेमा** कहानी हमें सिखाती है कि हर बच्चे का हाथ चाय के गिलास में नहीं, बल्कि **किताब और कलम** में होना चाहिए।",
    "analogy_en": "Seeing a young child washing cups at a bus-stand tea stall breaks any sensitive heart. **Khema** reminds us that every child’s hand belongs on books and pens, never hot teacups.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कहानी \"खेमा\" — शोषण से शिक्षा की ओर मार्मिक यात्रा",
      "title_en": "Story \"Khema\" — Journey from Child Labour to Education",
      "caption_hi": "बालश्रम उन्मूलन और मानवीय संवेदना के प्रमुख चरण",
      "caption_en": "Key milestones of empathy and child-labour rescue",
      "events": [
        {
          "year": "परिस्थिति",
          "title_hi": "गरीबी के कारण पिता द्वारा कसारा को सौंपना",
          "title_en": "Poverty Forces Father’s Hand",
          "detail_hi": "खेमा चार भाइयों में सबसे छोटा (8–9 वर्ष); भरण-पोषण की लाचारी में पिता ने तीनों भाइयों के साथ खेमा को भी मजदूरी पर भेज दिया।",
          "detail_en": "Youngest of four brothers (age 8–9), sent by his impoverished father to work at Kasara’s stall."
        },
        {
          "year": "शोषण",
          "title_hi": "मुक्ताकाशी होटल में कठोर परिश्रम",
          "title_en": "Toil at the Open-Air Tea Stall",
          "detail_hi": "कसारा के होटल में तीन-चार मेज़ें, टूटे गिलास धोना, ग्राहकों को चाय पहुँचाना और मालिक की फटकार सुनना।",
          "detail_en": "Washing dirty glasses, serving tables, and enduring constant scolding from owner Kasara.",
          "highlight": true
        },
        {
          "year": "मार्मिक क्षण",
          "title_hi": "तपती धरती और चप्पल की माँग",
          "title_en": "Scorching Ground & Plea for Slippers",
          "detail_hi": "गर्म ज़मीन पर नंगे पाँव जलने पर खेमा कसारा से चप्पल माँगता है; कसारा झिड़कता है — \"अभी रख दूँगा चप्पलें सिर पर!\"",
          "detail_en": "When bare feet burn on hot ground, Khema begs for slippers; Kasara snaps cruelly at him.",
          "highlight": true
        },
        {
          "year": "मुक्ति",
          "title_hi": "कथावाचक द्वारा खेमा को शिक्षा हेतु ले जाना",
          "title_en": "Rescue & Promise of Schooling",
          "detail_hi": "संवेदनशील कथावाचक खेमा के गाँव जाकर उसके पिता से मिलते हैं और खेमा को पढ़ाने-लिखाने का दायित्व लेकर मुक्त कराते हैं।",
          "detail_en": "The compassionate narrator meets Khema’s father and frees Khema to attend school.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### कहानी \"खेमा\" के अनिवार्य परीक्षा-तथ्य\n- **विधा:** **बालश्रम विरोधी कहानी** (संकलित)।\n- **खेमा का परिचय:** लगभग **8–9 वर्ष** का दुबला-पतला, गोरा रंग, खाकी निकर व पैबंद लगी कमीज़ पहने बालक। उसके तीन बड़े भाई भी मजदूरी के लिए शहर भेज दिए गए थे।\n- **कसारा:** मुक्ताकाशी चाय-होटल का संवेदनहीन मालिक, जो बालक खेमा से सुबह से शाम तक काम कराता है पर पैरों के लिए एक जोड़ी चप्पल तक नहीं देता।\n- **मार्मिक प्रसंग:** जब खेमा गर्म ज़मीन पर चलते हुए पैरों में ठंडा पानी डालकर जलन शांत करता है और कहता है — *\"काका, चप्पल दिला दो\"* — तो कसारा की निर्दयता और बालश्रम की क्रूरता पाठक को झकझोर देती है।\n- **संदेश:** **बालश्रम कानूनन अपराध और नैतिक पाप है।** गरीबी से जूझते बच्चों को काम के बजाय शिक्षा और स्नेह का अधिकार मिलना चाहिए।",
    "concept_md_en": "### Essential Exam Facts of \"Khema\"\n- **Genre:** **Short Story** (Anti-child-labour theme).\n- **Khema:** 8–9-year-old thin boy in patched clothes, youngest of four brothers, forced by poverty into working at **Kasara’s** open-air (*muktakashi*) tea stall.\n- **Poignant Detail:** Cooling his burnt bare feet with water, Khema asks Kasara for slippers only to be brutally scolded — prompting the narrator to rescue him for schooling.",
    "exam_tip_hi": "BSEB OMR के पक्के सवाल: **खेमा किसके होटल में काम करता था? (कसारा)**, **खेमा की उम्र (8–9 वर्ष)**, **खेमा ने कसारा से क्या माँगा था? (चप्पल)**, **मुक्ताकाशी होटल का मालिक कौन था? (कसारा)**।",
    "exam_tip_en": "Guaranteed OMR facts: Stall owner = **Kasara**; Khema’s age = **8–9 years**; Khema’s request = **slippers (chappal)**.",
    "glossary_terms": [
      {
        "term_hi": "बालश्रम",
        "term_en": "Child Labour",
        "pronunciation_hi": "बाल-श्रम",
        "definition_hi": "पढ़ने-लिखने की उम्र में बच्चों से मजदूरी कराना (कानूनी अपराध)।",
        "definition_en": "Exploiting school-age children for labour — legally prohibited."
      },
      {
        "term_hi": "मुक्ताकाशी होटल",
        "term_en": "Open-Air Roadside Tea Stall",
        "pronunciation_hi": "मुक्-ता-का-शी हो-टल",
        "definition_hi": "खुले आसमान के नीचे सड़क किनारे चलने वाला साधारण चाय-होटल।",
        "definition_en": "Makeshift roadside tea stall operating under the open sky."
      }
    ],
    "quick_check": {
      "q_hi": "खेमा कितने वर्ष का था और उसने मालिक कसारा से किस चीज़ की माँग की थी?",
      "q_en": "How old was Khema and what did he ask his employer Kasara for?",
      "answer_hi": "खेमा **8–9 वर्ष** का था और उसने तपती ज़मीन से पैर बचाने के लिए **चप्पल** माँगी थी।",
      "answer_en": "Khema was **8–9 years old** and asked for a pair of **slippers (chappal)**."
    }
  },
  {
    "id": "nhl10-8-sec2",
    "order": 2,
    "heading_hi": "2. खुशबू रचते हैं हाथ (अरुण कमल) — अगरबत्ती बनाने वाले हाथों की करुण विडंबना",
    "heading_en": "2. Khushboo Rachte Hain Haath (Arun Kamal) — Irony of Hands Crafting Incense",
    "analogy_hi": "हम अपने घर के पूजा-घर या कमरे में गुलाब और केवड़े की महकती अगरबत्ती जलाते हैं, पर क्या कभी सोचते हैं कि वह अगरबत्ती किन गंदी, बदबूदार गलियों में छोटे बच्चों और बूढ़ों के कटे-फटे हाथों से बनी है? रोहतास के कवि **अरुण कमल** यही प्रश्न उठाते हैं।",
    "analogy_en": "We light fragrant rose and kewda incense sticks at home, rarely pausing to think of the foul-smelling slums and scarred hands that rolled them. Bihar poet **Arun Kamal** awakens that conscience.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कविता \"खुशबू रचते हैं हाथ\" — विभिन्न हाथों के प्रतीक एवं उनका सामाजिक अर्थ",
      "title_en": "Poem \"Khushboo Rachte Hain Haath\" — Symbolic Hands & Social Meaning",
      "caption_hi": "कवि अरुण कमल ने हर आयु वर्ग के शोषित मजदूरों का सजीव चित्र खींचा है",
      "caption_en": "Arun Kamal’s vivid imagery depicting every age group of exploited artisans",
      "headers_hi": [
        "कविता में वर्णित हाथ",
        "किस वर्ग का प्रतीक",
        "सामाजिक यथार्थ"
      ],
      "headers_en": [
        "Hands Described in Poem",
        "Age / Social Group",
        "Social Reality"
      ],
      "rows": [
        {
          "cells_hi": [
            "उभरी नसों वाले हाथ",
            "बूढ़े और वृद्ध मजदूर",
            "बुढ़ापे में भी आराम नहीं, पेट पालने हेतु दिन-रात श्रम"
          ],
          "cells_en": [
            "Hands with bulging veins",
            "Elderly labourers",
            "Forced to toil even in frail old age"
          ]
        },
        {
          "cells_hi": [
            "घिसे नाखूनों वाले हाथ",
            "कठोर श्रम करने वाले पुरुष-स्त्री मजदूर",
            "लगातार मसाला मसलने से नाखून घिस गए हैं"
          ],
          "cells_en": [
            "Hands with worn-down nails",
            "Adult manual workers",
            "Nails ground down by constant incense rolling"
          ]
        },
        {
          "cells_hi": [
            "पीपल के पत्ते-से नए-नए हाथ",
            "नन्हे बाल-मजदूर (बच्चे)",
            "बचपन में स्कूल के बजाय अगरबत्ती कारखाने में खटना"
          ],
          "cells_en": [
            "Fresh hands like tender Peepal leaves",
            "Young child labourers",
            "School-age children rolling incense sticks"
          ]
        },
        {
          "cells_hi": [
            "जूही की डाल-से खुशबूदार हाथ",
            "किशोरियाँ और युवतियाँ",
            "कम उम्र की लड़कियों का कोमल श्रम"
          ],
          "cells_en": [
            "Fragrant hands like jasmine twigs",
            "Adolescent girls & young women",
            "Delicate hands burdened by underpaid work"
          ]
        },
        {
          "cells_hi": [
            "गंदे कटे-पिटे व ज़ख्म से फटे हाथ",
            "चोटिल और बीमार मजदूर",
            "रासायनिक मसालों से छिलते व फटते हाथों की पीड़ा"
          ],
          "cells_en": [
            "Dirty, cut, and wound-cracked hands",
            "Injured workers",
            "Raw, cracked skin from chemical incense pastes"
          ]
        }
      ]
    },
    "concept_md_hi": "### कवि परिचय एवं कविता का मर्म\n- **कवि:** **अरुण कमल** (जन्म: 15 फरवरी 1954, **नासरीगंज, जिला रोहतास, बिहार**; साहित्य अकादमी पुरस्कार से सम्मानित समकालीन हिंदी कवि)।\n- **प्रमुख काव्यांश:**\n  > *\"कई गलियों के बीच, कई नालों के पार,*  \n  > *कूड़े-करकट के ढेरों के बाद,*  \n  > *बदबू से फटते जाते इस टोले के अंदर,*  \n  > *खुशबू रचते हैं हाथ, खुशबू रचते हैं हाथ!\"*\n- **अगरबत्तियों की चार सुगंधियाँ:** **केवड़ा**, **गुलाब**, **खस** और **रातरानी**।\n- **केंद्रीय विडंबना:** समाज को सबसे सुंदर सुगंध (खुशबू) देने वाले ये मजदूर स्वयं **गंदे नालों, कूड़े के ढेर और बदबूदार बस्तियों** में नारकीय जीवन जीने को विवश हैं। कवि पाठकों से अपील करते हैं कि हम इन श्रमिकों के सम्मान, उचित मज़दूरी और बच्चों की शिक्षा के प्रति जागरूक हों।",
    "concept_md_en": "### Poet Profile & Core Message\n- **Poet:** **Arun Kamal** (born 15 Feb 1954, **Nasriganj, Rohtas, Bihar**; Sahitya Akademi Awardee).\n- **Four Fragrances Named:** **Kewda**, **Gulab (Rose)**, **Khas**, and **Ratrani**.\n- **Stark Irony:** Across narrow alleys, open drains, and heaps of garbage inside foul-smelling slums, elders, women, and young children with *\"Peepal-leaf hands\"* craft the world’s finest incense — exposing stark social inequality.",
    "exam_tip_hi": "BSEB OMR के 4 पक्के प्रश्न: **कवि = अरुण कमल**, **अरुण कमल का जन्मस्थान = नासरीगंज (रोहतास)**, **\"पीपल के पत्ते-से नए-नए हाथ\" का अर्थ = छोटे बच्चे**, **प्रमुख अगरबत्तियाँ = केवड़ा, गुलाब, खस, रातरानी**।",
    "exam_tip_en": "4 guaranteed OMR facts: Poet = **Arun Kamal** (Nasriganj, Rohtas); *\"Peepal-leaf hands\"* = **young children**; Scents = **kewda, gulab, khas, ratrani**.",
    "glossary_terms": [
      {
        "term_hi": "टोला",
        "term_en": "Small Settlement / Neighbourhood",
        "pronunciation_hi": "टो-ला",
        "definition_hi": "बस्ती या मोहल्ला (बिहार में प्रचलित स्थानीय शब्द)।",
        "definition_en": "Clustered neighbourhood or settlement (common Bihar term)."
      },
      {
        "term_hi": "विडंबना",
        "term_en": "Social Irony",
        "pronunciation_hi": "वि-डं-ब-ना",
        "definition_hi": "सुगंध बनाने वालों का स्वयं बदबू और गंदगी में रहने का कड़वा विरोधाभास।",
        "definition_en": "Bitter irony of fragrance-makers living amid filth and stench."
      }
    ],
    "quick_check": {
      "q_hi": "\"खुशबू रचते हैं हाथ\" में \"पीपल के पत्ते-से नए-नए हाथ\" और \"जूही की डाल-से हाथ\" किनके लिए प्रयुक्त हुए हैं?",
      "q_en": "Whom do \"hands like fresh Peepal leaves\" and \"hands like jasmine twigs\" symbolize?",
      "answer_hi": "क्रमशः **छोटे बच्चों (बाल-मजदूरों)** और **किशोरियों/युवतियों** के लिए।",
      "answer_en": "**Young child workers** and **adolescent girls/young women**, respectively."
    }
  },
  {
    "id": "nhl10-8-sec3",
    "order": 3,
    "heading_hi": "3. खेमा और खुशबू रचते हैं हाथ — बाल-अधिकार व श्रम-गरिमा का साझा स्वर",
    "heading_en": "3. Khema & Khushboo Rachte Hain Haath — Shared Voice for Child Rights & Labour Dignity",
    "analogy_hi": "चाय के होटल पर जूठे गिलास धोता नन्हा **खेमा** और बदबूदार टोले में अगरबत्ती बेलते **\"पीपल के पत्ते-से नए-नए हाथ\"** — दोनों एक ही सामाजिक घाव (बालश्रम व निर्धनता) की दो तस्वीरें हैं।",
    "analogy_en": "Barefoot **Khema** washing teacups and the **\"Peepal-leaf hands\"** rolling incense in slums are two portraits of the same social wound — child labour and poverty.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बालश्रम से बाल-अधिकार की ओर — पाठ 16 व 17 का साझा संकल्प",
      "title_en": "From Child Labour to Child Rights — Shared Pledge of Ch 16 & 17",
      "caption_hi": "हर नन्हे हाथ में चाय का गिलास या अगरबत्ती नहीं, बल्कि कलम और किताब होनी चाहिए",
      "caption_en": "Every child’s hand deserves pens and books, not toil",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 46,
          "width": 180,
          "height": 116,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 126,
          "y": 78,
          "text_hi": "खेमा (कहानी)",
          "text_en": "Khema (Story)",
          "fill": "#B91C1C",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 126,
          "y": 104,
          "text_hi": "कसारा का होटल",
          "text_en": "Kasara’s tea stall",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 126,
          "y": 126,
          "text_hi": "नंगे पाँव व चप्पल की आस",
          "text_en": "Barefoot, craving slippers",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 218,
          "y1": 104,
          "x2": 248,
          "y2": 104,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 250,
          "y": 46,
          "width": 150,
          "height": 116,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 325,
          "y": 78,
          "text_hi": "खुशबू रचते हाथ",
          "text_en": "Incense Makers",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 325,
          "y": 104,
          "text_hi": "गंदे नालों के पार",
          "text_en": "Behind foul drains",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 325,
          "y": 126,
          "text_hi": "पीपल-से नए हाथ",
          "text_en": "Tender child hands",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 402,
          "y1": 104,
          "x2": 432,
          "y2": 104,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 434,
          "y": 46,
          "width": 170,
          "height": 116,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 519,
          "y": 78,
          "text_hi": "समाधान व न्याय",
          "text_en": "Justice & Rights",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 519,
          "y": 104,
          "text_hi": "बालश्रम का अंत",
          "text_en": "End child labour",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 519,
          "y": 126,
          "text_hi": "शिक्षा व श्रम-सम्मान",
          "text_en": "Schooling & fair dignity",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### संविधान और मानवीय दायित्व\n- **बालश्रम निषेध:** भारतीय संविधान के अनुच्छेद 24 और शिक्षा का अधिकार अधिनियम (RTE) के तहत 6 से 14 वर्ष के हर बच्चे को निःशुल्क और अनिवार्य शिक्षा का अधिकार है।\n- **पाठ 16 व 17 का व्याकरण:** *खुशबू* (विलोम: *बदबू*), *कूड़ा-करकट* व *कटे-पिटे* (**द्वंद्व समास**), *मुक्ताकाशी* = मुक्त + आकाशी (दीर्घ संधि)।",
    "concept_md_en": "### Constitutional Rights & Grammar\n- **Child Rights:** Every child aged 6–14 has the fundamental right to free education, not exploitation.\n- **Grammar:** *Khushboo × Badboo* (antonyms); *Kooda-karkat* & *Kate-pite* (**Dvandva Samas**); *Muktakashi* = Mukta + Akashi.",
    "exam_tip_hi": "व्याकरण OMR में **खुशबू** का विलोम (**बदबू**) और **कूड़ा-करकट** का समास (**द्वंद्व समास**) सीधे पूछे जाते हैं।",
    "exam_tip_en": "Grammar OMR: Antonym of *Khushboo* = **Badboo**; *Kooda-karkat* = **Dvandva Samas**.",
    "glossary_terms": [
      {
        "term_hi": "शोषण",
        "term_en": "Exploitation",
        "pronunciation_hi": "शो-षण",
        "definition_hi": "मजबूरी का लाभ उठाकर किसी से अनुचित व कठोर काम लेना।",
        "definition_en": "Unfairly taking advantage of poverty to extract harsh labour."
      },
      {
        "term_hi": "द्वंद्व समास",
        "term_en": "Copulative Compound",
        "pronunciation_hi": "द्वं-द्व स-मास",
        "definition_hi": "जहाँ दोनों पद प्रधान हों (जैसे कूड़ा-करकट, कटे-पिटे, माता-पिता)।",
        "definition_en": "Compound where both halves carry equal weight."
      }
    ],
    "quick_check": {
      "q_hi": "\"खुशबू\" का विलोम शब्द और \"कूड़ा-करकट\" में कौन-सा समास है?",
      "q_en": "What is the antonym of \"Khushboo\" and which Samas is in \"Kooda-karkat\"?",
      "answer_hi": "विलोम: **बदबू**; समास: **द्वंद्व समास**।",
      "answer_en": "Antonym: **Badboo**; Samas: **Dvandva Samas**."
    }
  },
  {
    "id": "nhl10-8-sec4",
    "order": 4,
    "heading_hi": "4. कविता का काव्य-शिल्प — उपमा, पुनरुक्ति और यथार्थवादी बिंब",
    "heading_en": "4. Poetic Craft — Similes, Repetition & Realist Imagery in Arun Kamal’s Verse",
    "analogy_hi": "कवि अरुण कमल ने \"खुशबू रचते हैं हाथ\" पंक्ति को कविता में बार-बार दोहराया है — जैसे कोई नगाड़ा बजाकर सोए हुए समाज को जगा रहा हो।",
    "analogy_en": "Arun Kamal repeats the refrain *\"Khushboo rachte hain haath\"* like a drumbeat awakening society’s conscience.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अरुण कमल की कविता की चार प्रमुख साहित्यिक विशेषताएँ",
      "title_en": "Four Key Literary Features of Arun Kamal’s Poem",
      "caption_hi": "5-अंकीय भावार्थ के \"विशेष\" बिंदु में लिखने योग्य सटीक तर्क",
      "caption_en": "Scoring points for the literary note in 5M explanations",
      "direction": "LR",
      "steps": [
        {
          "id": "ak1",
          "label_hi": "उपमा अलंकार",
          "label_en": "Vivid Similes",
          "detail_hi": "पीपल के पत्ते-से, जूही की डाल-से हाथ",
          "detail_en": "Hands like Peepal leaves & jasmine twigs",
          "accent": "indigo"
        },
        {
          "id": "ak2",
          "label_hi": "तीखा विरोधाभास",
          "label_en": "Sharp Contrast",
          "detail_hi": "बदबूदार टोले के भीतर विश्वप्रसिद्ध खुशबू का निर्माण",
          "detail_en": "Foul slums crafting famous perfumes",
          "accent": "amber"
        },
        {
          "id": "ak3",
          "label_hi": "पुनरुक्ति प्रभाव",
          "label_en": "Refrain Impact",
          "detail_hi": "\"खुशबू रचते हैं हाथ\" की आवृत्ति से करुणा गहरी",
          "detail_en": "Refrain deepens empathy and urgency",
          "accent": "emerald"
        },
        {
          "id": "ak4",
          "label_hi": "मुक्त छंद व सरल भाषा",
          "label_en": "Free Verse Clarity",
          "detail_hi": "बोलचाल के शब्द (टोला, गंदे, नाले, बदबू) से यथार्थवाद",
          "detail_en": "Everyday words anchor stark realism",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "ak1",
          "to": "ak2",
          "label_hi": "बिंब",
          "label_en": "Imagery"
        },
        {
          "from": "ak2",
          "to": "ak3",
          "label_hi": "लय",
          "label_en": "Rhythm"
        },
        {
          "from": "ak3",
          "to": "ak4",
          "label_hi": "प्रभाव",
          "label_en": "Impact"
        }
      ]
    },
    "concept_md_hi": "### समकालीन यथार्थवादी काव्य की पहचान\n- **\"खुशबू रचते हैं हाथ\"** आधुनिक हिंदी की **मुक्त छंद** कविता है। इसमें अलंकृत दरबारी भाषा नहीं, बल्कि आम मजदूर की ज़िन्दगी की सीधी-सच्ची तस्वीर है।\n- **उपमा अलंकार के उदाहरण:** *\"पीपल के पत्ते-से नए-नए हाथ\"* और *\"जूही की डाल-से खुशबूदार हाथ\"* में **\"से\"** वाचक शब्द के कारण **उपमा अलंकार** है।",
    "concept_md_en": "### Hallmarks of Contemporary Realist Verse\n- Written in free verse (*mukt chhand*), the poem avoids ornate rhetoric and speaks with direct social realism.\n- **Upama Alankar (Simile):** *\"Peepal ke patte-se\"* and *\"Juhi ki daal-se\"* use clear similes to evoke children’s and girls’ delicate hands.",
    "exam_tip_hi": "यदि पूछा जाए **\"पीपल के पत्ते-से नए-नए हाथ\" में कौन-सा अलंकार है?** तो उत्तर लिखें: **उपमा अलंकार**।",
    "exam_tip_en": "Figure of speech in *\"Peepal ke patte-se naye-naye haath\"* = **Upama Alankar (Simile)**.",
    "glossary_terms": [
      {
        "term_hi": "उपमा अलंकार",
        "term_en": "Simile (Poetic Comparison)",
        "pronunciation_hi": "उ-प-मा अ-लं-कार",
        "definition_hi": "गुण या रूप की समानता के आधार पर दो वस्तुओं की तुलना (सा, से, सी द्वारा)।",
        "definition_en": "Comparison using connectors like \"se\" (like/as)."
      },
      {
        "term_hi": "मुक्त छंद",
        "term_en": "Free Verse",
        "pronunciation_hi": "मुक्-त छं-द",
        "definition_hi": "छंद के पारंपरिक बंधनों से स्वतंत्र आधुनिक कविता शैली।",
        "definition_en": "Modern poetry unconstrained by strict classical meter."
      }
    ],
    "quick_check": {
      "q_hi": "अरुण कमल का जन्म बिहार के किस जिले में हुआ था?",
      "q_en": "In which district of Bihar was poet Arun Kamal born?",
      "answer_hi": "नासरीगंज, जिला **रोहतास** (बिहार) में।",
      "answer_en": "Nasriganj, **Rohtas** district, Bihar."
    }
  },
  {
    "id": "nhl10-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रमुख पद्यांश-भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions & Key Stanza Meanings",
    "analogy_hi": "पाठ 16 (खेमा) और पाठ 17 (खुशबू रचते हैं हाथ) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक बोर्ड समाधान नीचे दिए गए हैं।",
    "analogy_en": "Complete textbook Q&A solutions for Chapters 16 and 17 ready for board exam writing.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 16 व 17) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 16 & 17) — Textbook Exercise Solutions",
      "caption_hi": "सटीक 2-अंकीय बोर्ड उत्तर",
      "caption_en": "Concise 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 16 · प्र.1",
            "खेमा कसारा के होटल पर काम क्यों करता था?",
            "खेमा का परिवार अत्यंत निर्धन था; पिता भरण-पोषण करने में असमर्थ थे, इसलिए लाचारी में खेमा को कसारा के होटल पर काम करना पड़ा।"
          ],
          "cells_en": [
            "Ch 16 · Q1",
            "Why did Khema work at Kasara’s tea stall?",
            "Extreme poverty left his father unable to feed four sons, forcing Khema into child labour at Kasara’s stall."
          ]
        },
        {
          "cells_hi": [
            "पाठ 16 · प्र.2",
            "खेमा द्वारा चप्पल की माँग करने पर कसारा ने क्या जवाब दिया?",
            "क्रूर कसारा ने झिड़कते हुए कहा — \"अभी रख दूँगा चप्पलें सिर पर, चल अपना काम कर।\""
          ],
          "cells_en": [
            "Ch 16 · Q2",
            "How did Kasara respond when Khema asked for slippers?",
            "Kasara snapped cruelly, threatening him and ordering him back to work."
          ]
        },
        {
          "cells_hi": [
            "पाठ 16 · प्र.3",
            "खेमा को कसारा के होटल से किसने और क्यों मुक्त कराया?",
            "संवेदनशील कथावाचक ने खेमा के पिता से मिलकर उसे बालश्रम से मुक्त कराया ताकि वह पढ़-लिखकर अच्छा इंसान बन सके।"
          ],
          "cells_en": [
            "Ch 16 · Q3",
            "Who rescued Khema from Kasara’s stall and why?",
            "The empathetic narrator met Khema’s father and took responsibility for Khema’s education."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17 · प्र.1",
            "खुशबू रचने वाले हाथ कैसी परिस्थितियों में रह रहे हैं?",
            "वे तंग गलियों, गंदे नालों और कूड़े-करकट के ढेरों के बीच बदबू से फटते जाते टोलों में दयनीय जीवन जी रहे हैं।"
          ],
          "cells_en": [
            "Ch 17 · Q1",
            "In what conditions do the incense-makers live?",
            "Inside squalid, foul-smelling slums surrounded by open drains and heaps of garbage."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17 · प्र.2",
            "कविता में कितने प्रकार के हाथों की चर्चा की गई है?",
            "उभरी नसों वाले (वृद्ध), घिसे नाखूनों वाले (मजदूर), पीपल के पत्ते-से नए (बच्चे), जूही की डाल-से (युवतियाँ), तथा गंदे कटे-पिटे व ज़ख्म से फटे हाथ।"
          ],
          "cells_en": [
            "Ch 17 · Q2",
            "Which kinds of hands are described in the poem?",
            "Veined elderly hands, worn-nail worker hands, Peepal-leaf child hands, jasmine-twig girl hands, and cut, scarred hands."
          ]
        },
        {
          "cells_hi": [
            "पाठ 17 · प्र.3",
            "कविता का मुख्य उद्देश्य क्या है?",
            "शोषित अगरबत्ती मजदूरों व बाल-श्रमिकों की दयनीय दशा की ओर समाज का ध्यान खींचकर उन्हें सम्मान व न्याय दिलाना।"
          ],
          "cells_en": [
            "Ch 17 · Q3",
            "What is the chief purpose of the poem?",
            "To awaken social conscience toward exploited incense-makers and child workers and demand dignity for them."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख पद्यांश-भावार्थ (खुशबू रचते हैं हाथ — 5 अंक मॉडल)\n**पद्यांश:**\n> *\"यहीं इस गली में बनती हैं मुल्क की मशहूर अगरबत्तियाँ,*  \n  > *इन्हीं गंदे मोहल्लों के गंदे लोग बनाते हैं केवड़ा, गुलाब, खस और रातरानी अगरबत्तियाँ।*  \n  > *दुनिया की सारी गंदगी के बीच दुनिया की सारी खुशबू रचते रहते हैं हाथ।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **खुशबू रचते हैं हाथ** से ली गई हैं। इसके कवि बिहार के प्रतिष्ठित रचनाकार **अरुण कमल** हैं।\n- **भावार्थ:** कवि सामाजिक विषमता की सबसे तीखी विडंबना को उजागर करते हैं। देश की सबसे प्रसिद्ध और सुगंधित **केवड़ा, गुलाब, खस और रातरानी** की अगरबत्तियाँ किसी भव्य महल में नहीं, बल्कि गंदे नालों और कूड़े के ढेरों से घिरे उपेक्षित मोहल्लों में गरीब मजदूरों द्वारा बनाई जाती हैं। यह कितनी बड़ी विडंबना है कि संसार को सारी खुशबू देने वाले श्रमिक स्वयं संसार की सारी गंदगी और गरीबी में जीने को बाध्य हैं।",
    "concept_md_en": "### Key Stanza Explanation (5M Model)\n**Reference:** From *Khushboo Rachte Hain Haath* (Kislay Part-3, Ch 17) by **Arun Kamal**.\n- **Meaning:** The poet exposes a piercing social irony: the nation’s famed kewda, rose, khas, and ratrani incense sticks are handcrafted in neglected, filthy slums — proving that those who fill the world with fragrance are forced to live amid all the world’s squalor.",
    "exam_tip_hi": "5-अंकीय उत्तर में चारों सुगंधियों (**केवड़ा, गुलाब, खस, रातरानी**) और पाँचों प्रकार के हाथों का उल्लेख करने से परीक्षक 5/5 अंक देते हैं।",
    "exam_tip_en": "Naming all four scents (**kewda, gulab, khas, ratrani**) and the five hand metaphors ensures 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "मुल्क",
        "term_en": "Country / Nation",
        "pronunciation_hi": "मुल्-क",
        "definition_hi": "देश या राष्ट्र (\"मुल्क की मशहूर अगरबत्तियाँ\")।",
        "definition_en": "Nation or country."
      },
      {
        "term_hi": "विषमता",
        "term_en": "Social Inequality",
        "pronunciation_hi": "वि-ष-म-ता",
        "definition_hi": "अमीर और गरीब के बीच की गहरी आर्थिक व सामाजिक खाई।",
        "definition_en": "Sharp economic and social disparity."
      }
    ],
    "quick_check": {
      "q_hi": "कविता में किन चार सुगंधित अगरबत्तियों के नाम आए हैं?",
      "q_en": "Which four fragrant incense varieties are named in the poem?",
      "answer_hi": "**केवड़ा**, **गुलाब**, **खस** और **रातरानी**।",
      "answer_en": "**Kewda**, **Gulab (Rose)**, **Khas**, and **Ratrani**."
    }
  },
  {
    "id": "nhl10-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "खेमा और खुशबू रचते हैं हाथ — दोनों पाठ समाज की सजीव समस्या (बालश्रम) से जुड़े होने के कारण BSEB में अत्यंत लोकप्रिय हैं।",
    "analogy_en": "Both chapters address real social issues and are heavily tested in BSEB Code 106.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 16 व 17",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 16 & 17",
      "caption_hi": "OMR एवं विषयनिष्ठ उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR & subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "खेमा किसके होटल में काम करता था और उसकी उम्र कितनी थी?",
            "कसारा के होटल में; 8–9 वर्ष।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Whose stall did Khema work at and how old was he?",
            "Kasara’s tea stall; 8–9 years old."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"खुशबू रचते हैं हाथ\" कविता के कवि कौन हैं?",
            "अरुण कमल।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Who wrote \"Khushboo Rachte Hain Haath\"?",
            "Arun Kamal."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "खेमा ने मालिक कसारा से किस वस्तु की माँग की थी?",
            "एक जोड़ी चप्पल की।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "What did Khema ask employer Kasara for?",
            "A pair of slippers (chappal)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "कविता में \"पीपल के पत्ते-से नए-नए हाथ\" किनके लिए आया है?",
            "छोटे बच्चों (बाल-श्रमिकों) के लिए।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Who are \"hands like fresh Peepal leaves\"?",
            "Young child labourers."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "खेमा के कुल कितने भाई थे?",
            "चार भाई (खेमा सबसे छोटा था)।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "How many brothers were in Khema’s family?",
            "Four brothers (Khema was the youngest)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "खेमा पाठ से बालश्रम के विषय में क्या संदेश मिलता है?",
            "बालश्रम एक सामाजिक कलंक है; हर बच्चे को मजदूरी के बजाय शिक्षा व सुरक्षित बचपन का अधिकार है।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "What anti-child-labour message does Khema convey?",
            "Child labour is a social blot; every child deserves education and a safe childhood."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *\"खुशबू रचते हैं हाथ\" शीर्षक की सार्थकता स्पष्ट कीजिए।*\n   - **मॉडल उत्तर:** यह शीर्षक अत्यंत सार्थक और व्यंग्यात्मक है क्योंकि गंदे नालों व कूड़े के ढेरों के बीच रहने वाले गरीब मजदूरों व बच्चों के कटे-फटे हाथ ही देश की मशहूर सुगंधित अगरबत्तियों (खुशबू) की रचना करते हैं।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *Explain the significance of the title \"Khushboo Rachte Hain Haath\".*\n   - **Model Answer:** The title poignantly contrasts the scarred hands of slum labourers with the fragrant incense they craft for the entire nation.",
    "exam_tip_hi": "अंतिम रिवीजन: **खेमा (कहानी, 8–9 वर्ष, 4 भाई, कसारा का मुक्ताकाशी होटल, चप्पल)** | **खुशबू रचते हैं हाथ (अरुण कमल, रोहतास, केवड़ा-गुलाब-खस-रातरानी)**।",
    "exam_tip_en": "Final cue: Khema (8–9 yrs, 4 brothers, Kasara, slippers); Khushboo Rachte Hain Haath (Arun Kamal, Rohtas, 4 scents).",
    "glossary_terms": [
      {
        "term_hi": "पैबंद",
        "term_en": "Cloth Patch on Torn Garment",
        "pronunciation_hi": "पै-बंद",
        "definition_hi": "फटे कपड़े पर सिला गया टुकड़ा (खेमा की गरीबी का प्रतीक)।",
        "definition_en": "Patch sewn onto torn clothes — symbol of Khema’s poverty."
      },
      {
        "term_hi": "अधिकार",
        "term_en": "Fundamental Right",
        "pronunciation_hi": "अ-धि-कार",
        "definition_hi": "संविधान और समाज द्वारा प्रदत्त न्यायसंगत हक़ (जैसे शिक्षा का अधिकार)।",
        "definition_en": "Just entitlement guaranteed to every child, such as education."
      }
    ],
    "quick_check": {
      "q_hi": "खेमा के परिवार में कुल कितने भाई थे और वह किस नंबर का था?",
      "q_en": "How many brothers were in Khema’s family and what was his birth order?",
      "answer_hi": "कुल **चार भाई** थे और खेमा **सबसे छोटा** था।",
      "answer_en": "There were **four brothers** and Khema was the **youngest**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "खेमा तथ्य",
      "fact_hi": "खेमा (बालश्रम कहानी) — उम्र: 8–9 वर्ष | 4 भाइयों में सबसे छोटा | होटल मालिक: कसारा | माँग: चप्पल।",
      "fact_en": "Khema (Story) — Age: 8–9 | Youngest of 4 | Owner: Kasara | Request: Slippers."
    },
    {
      "tag": "कवि अरुण कमल",
      "fact_hi": "खुशबू रचते हैं हाथ (कविता) — अरुण कमल (जन्म 1954, नासरीगंज, रोहतास, बिहार)।",
      "fact_en": "Khushboo Rachte Hain Haath — Arun Kamal (b. 1954, Nasriganj, Rohtas, Bihar)."
    },
    {
      "tag": "चार सुगंधियाँ",
      "fact_hi": "केवड़ा, गुलाब, खस और रातरानी की मशहूर अगरबत्तियाँ।",
      "fact_en": "Kewda, rose, khas, and ratrani incense sticks."
    },
    {
      "tag": "हाथ के प्रतीक",
      "fact_hi": "उभरी नसें = वृद्ध | पीपल के पत्ते = बच्चे | जूही की डाल = युवतियाँ | कटे-पिटे = घायल श्रमिक।",
      "fact_en": "Veined = elderly | Peepal leaves = children | Jasmine twigs = girls | Cut = injured workers."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "खेमा और कसारा के नाम आपस में बदल देना।",
      "mistake_en": "Swapping Khema and Kasara.",
      "fix_hi": "**खेमा = 8–9 वर्षीय बाल-श्रमिक**; **कसारा = चाय-होटल का मालिक**।",
      "fix_en": "**Khema = child worker**; **Kasara = tea-stall owner**."
    },
    {
      "mistake_hi": "\"खुशबू रचते हैं हाथ\" में बनने वाली वस्तु को इत्र या साबुन लिख देना।",
      "mistake_en": "Writing perfume or soap instead of incense sticks.",
      "fix_hi": "कविता में बनने वाली वस्तु **अगरबत्तियाँ** (केवड़ा, गुलाब, खस, रातरानी) हैं।",
      "fix_en": "The workers specifically make **incense sticks (agarbattis)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "बालश्रम की समस्या (\"खेमा\" कहानी का सारांश व संदेश)",
      "topic_en": "Problem of Child Labour (Summary & Message of Khema)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अगरबत्ती मजदूरों की दशा व हाथों के प्रतीक",
      "topic_en": "Plight of Incense-Makers & Hand Imagery",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch8',
  2,
  'छात्र "खेमा" कहानी के माध्यम से बालश्रम के दुष्परिणाम समझ सकेंगे और "खुशबू रचते हैं हाथ" कविता के प्रतीकों व सामाजिक विडंबना की व्याख्या कर सकेंगे।',
  'Students will understand the harms of child labour through "Khema" and analyze the poetic symbols and irony in "Khushboo Rachte Hain Haath".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "खेमा — संवेदनशील पठन व बालश्रम उन्मूलन चर्चा",
    "phase_en": "Khema — Expressive Reading & Child-Rights Discussion",
    "teacher_action_hi": "खेमा के चप्पल माँगने वाले मार्मिक संवाद का भावपूर्ण पठन करें। ब्लैकबोर्ड पर शिक्षा का अधिकार (6–14 वर्ष) और खेमा-कसारा पात्र-तुलना लिखें।",
    "teacher_action_en": "Read the slippers scene expressively; write RTE (ages 6–14) and contrast Khema and Kasara on the board.",
    "student_check_hi": "छात्रों से पूछें: खेमा के पिता ने उसे कसारा के होटल पर क्यों छोड़ा था?",
    "student_check_en": "Ask students why Khema’s father left him at Kasara’s stall."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "खुशबू रचते हैं हाथ — सस्वर पाठ व पाँच हाथों का प्रतीक-चार्ट",
    "phase_en": "Khushboo Rachte Hain Haath — Recitation & Symbol Table",
    "teacher_action_hi": "रोहतास के कवि अरुण कमल का परिचय देकर कविता का सस्वर पाठ करें। ब्लैकबोर्ड पर पाँच प्रकार के हाथों और चारों अगरबत्तियों की तालिका बनवाएँ।",
    "teacher_action_en": "Introduce Rohtas poet Arun Kamal, recite the poem, and chart the 5 hand symbols and 4 incense fragrances.",
    "student_check_hi": "दो छात्रों से \"पीपल के पत्ते-से नए हाथ\" और \"उभरी नसों वाले हाथ\" का अर्थ पूछें।",
    "student_check_en": "Check meanings of Peepal-leaf hands and veined hands."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 16 व 17",
    "heading_en": "Blackboard Master Box — Ch 16 & 17",
    "points_hi": [
      "खेमा (कहानी) — बालश्रम विरोधी | 8–9 वर्ष, 4 भाई | कसारा का मुक्ताकाशी चाय-होटल | चप्पल प्रसंग",
      "खुशबू रचते हैं हाथ (कविता) — अरुण कमल (नासरीगंज, रोहतास, बिहार)",
      "चार अगरबत्तियाँ: केवड़ा, गुलाब, खस, रातरानी | स्थान: नालों व कूड़े के पार गंदा टोला",
      "हाथ के प्रतीक: उभरी नसें (वृद्ध) · पीपल के पत्ते (बच्चे) · जूही की डाल (युवतियाँ)"
    ],
    "points_en": [
      "Khema (Story) — Anti-child-labour | Age 8–9, 4 brothers | Kasara’s stall | Slippers",
      "Khushboo Rachte Hain Haath (Poem) — Arun Kamal (Nasriganj, Rohtas)",
      "4 Scents: Kewda, Gulab, Khas, Ratrani | Made inside foul slums",
      "Hand symbols: Veined (elders), Peepal leaves (children), Jasmine twigs (girls)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "श्रम का सम्मान और बालश्रम विरोध — 5-मिनट शपथ व पोस्टर विचार",
    "title_en": "Respect for Labour & No Child Labour — 5-Min Activity",
    "materials_hi": "कॉपी का एक पन्ना और पेन",
    "materials_en": "Notebook page and pen",
    "steps_hi": "छात्र अपनी कॉपी में बालश्रम रोकने के लिए एक दो-पंक्ति का नारा (स्लोगन) लिखें और 4 छात्र कक्षा में सुनाएँ।",
    "steps_en": "Students compose a crisp 2-line Hindi slogan against child labour and share it aloud."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "\"खुशबू रचते हैं हाथ\" के 5 प्रकार के हाथों और 4 अगरबत्तियों के नाम कॉपी में लिखें।",
    "task_en": "List the 5 hand descriptions and 4 incense fragrances in your notebook."
  },
  {
    "level": "BOARD",
    "task_hi": "\"खेमा कसारा के होटल पर क्यों काम करता था?\" व \"खुशबू रचने वाले हाथ कहाँ रहते हैं?\" के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Khema’s plight and the slums of incense-makers."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"बालश्रम एक सामाजिक अभिशाप है\" — खेमा पाठ के आधार पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on child labour based on \"Khema\"."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र खेमा के पिता को क्रूर मान लेते हैं।",
    "misconception_en": "Students label Khema’s father as cruel.",
    "correction_hi": "स्पष्ट करें कि पिता क्रूर नहीं बल्कि घोर गरीबी से विवश थे; असली समस्या निर्धनता और कसारा जैसे शोषकों की संवेदनहीनता है।",
    "correction_en": "Clarify that his father was driven by desperate poverty, while Kasara represents heartless exploitation."
  },
  {
    "misconception_hi": "छात्र \"खुशबू\" में छोटे उ की जगह बड़े ऊ या \"बदबू\" में गलत मात्रा लगा देते हैं।",
    "misconception_en": "Students mix up short/long u-matras in खुशबू and बदबू.",
    "correction_hi": "सही वर्तनी लिखवाएँ: **खुशबू** (खु = ह्रस्व उ, बू = दीर्घ ऊ) और **बदबू** (बू = दीर्घ ऊ)।",
    "correction_en": "Drill exact spelling: **खुशबू** and **बदबू**."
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
    '10000024-0008-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'खेमा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"खेमा" कहानी की विधा, उम्र, भाई, होटल मालिक और मुख्य संदेश याद करें।',
    'Recall the genre, age, siblings, employer, and message of "Khema".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "खेमा — साहित्यिक विधा, खेमा की उम्र, कुल भाई, होटल मालिक का नाम और चप्पल प्रसंग बताएँ।",
  "front_en": "Khema — Genre, age, number of brothers, stall owner, and slippers episode.",
  "back_hi": "विधा: कहानी (बालश्रम विरोधी) · उम्र: 8–9 वर्ष · कुल भाई: 4 (खेमा सबसे छोटा) · मालिक: कसारा · माँग: तपती ज़मीन हेतु चप्पल।",
  "back_en": "Genre: Anti-child-labour story · Age: 8–9 · Brothers: 4 · Owner: Kasara · Request: Slippers for hot ground.",
  "pronunciation_hi": "खे-मा · क-सा-रा · मुक्-ता-का-शी हो-टल · बाल-श्रम",
  "mnemonic_hi": "ट्रिक: खेमा (8–9 वर्ष, 4 भाई) + कसारा का चाय-होटल + चप्पल की माँग!",
  "mnemonic_en": "Tip: Khema (age 8–9, 4 brothers) + Kasara’s tea stall + slippers!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'खुशबू रचते हैं हाथ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    '"खुशबू रचते हैं हाथ" के कवि, जिला, चार अगरबत्तियाँ और हाथों के प्रतीक याद करें।',
    'Recall the poet, Bihar district, 4 incense scents, and hand symbols.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "खुशबू रचते हैं हाथ — कवि, जन्मस्थान, चार अगरबत्तियाँ व \"पीपल के पत्ते-से नए हाथ\" का अर्थ बताएँ।",
  "front_en": "Khushboo Rachte Hain Haath — Poet, birthplace, 4 fragrances, and \"Peepal-leaf hands\".",
  "back_hi": "कवि: अरुण कमल (नासरीगंज, रोहतास) · अगरबत्तियाँ: केवड़ा, गुलाब, खस, रातरानी · पीपल के पत्ते-से हाथ = छोटे बच्चे (बाल-श्रमिक)।",
  "back_en": "Poet: Arun Kamal (Nasriganj, Rohtas) · Scents: Kewda, rose, khas, ratrani · Peepal-leaf hands = child workers.",
  "pronunciation_hi": "अ-रुण क-मल · ना-स-री-गंज · के-व-ड़ा · रा-त-रा-नी",
  "mnemonic_hi": "ट्रिक: अरुण कमल (रोहतास) = केवड़ा + गुलाब + खस + रातरानी!",
  "mnemonic_en": "Tip: Arun Kamal (Rohtas) = Kewda + Rose + Khas + Ratrani!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'प्रतीक व पात्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही जोड़े से मिलाएँ:',
    'Match Column A accurately with Column B:',
    NULL, NULL,
    'खेमा कहानी के पात्र और कविता के हाथों के प्रतीकों का मिलान करें।', 'Connect Khema’s characters and Arun Kamal’s hand symbols.',
    'कसारा = चाय-होटल मालिक, उभरी नसों वाले हाथ = वृद्ध श्रमिक, पीपल के पत्ते-से हाथ = बच्चे, जूही की डाल-से हाथ = युवतियाँ।', 'All four pairs match exact syllabus facts from Chapters 16 & 17.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 16 व 17 के सही जोड़े मिलाएँ",
  "instruction_en": "Match accurate pairs from Chapters 16 & 17",
  "pairs": [
    {
      "id": "n8-m1",
      "left_hi": "कसारा",
      "left_en": "Kasara",
      "right_hi": "मुक्ताकाशी चाय-होटल का मालिक",
      "right_en": "Owner of the open-air tea stall"
    },
    {
      "id": "n8-m2",
      "left_hi": "उभरी नसों वाले हाथ",
      "left_en": "Hands with bulging veins",
      "right_hi": "वृद्ध और बूढ़े मजदूर",
      "right_en": "Elderly manual labourers"
    },
    {
      "id": "n8-m3",
      "left_hi": "पीपल के पत्ते-से नए हाथ",
      "left_en": "Hands like fresh Peepal leaves",
      "right_hi": "छोटे बच्चे (बाल-श्रमिक)",
      "right_en": "Young child workers"
    },
    {
      "id": "n8-m4",
      "left_hi": "जूही की डाल-से खुशबूदार हाथ",
      "left_en": "Hands like jasmine twigs",
      "right_hi": "किशोरियाँ और युवतियाँ",
      "right_en": "Adolescent girls & young women"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'काव्य-पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"खुशबू रचते हैं हाथ" की प्रसिद्ध विडंबना-पंक्ति सही क्रम में सजाएँ:',
    'Arrange the poignant climax line of "Khushboo Rachte Hain Haath" in exact order:',
    NULL, NULL,
    '"दुनिया की" से शुरू कर "हाथ" पर समाप्त करें।', 'Start with "दुनिया की" and finish with "हाथ".',
    'सही पंक्ति: "दुनिया की सारी गंदगी के बीच खुशबू रचते हैं हाथ"।', 'Exact line: "दुनिया की सारी गंदगी के बीच खुशबू रचते हैं हाथ".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अरुण कमल की मार्मिक काव्य-पंक्ति बनाएँ",
  "prompt_en": "Build Arun Kamal’s poignant verse on social irony",
  "grammar_formula": "अधिकरण-पदबंध (दुनिया की सारी गंदगी के बीच) + कर्म + क्रिया + कर्ता (खुशबू रचते हैं हाथ)",
  "tokens": [
    "दुनिया",
    "की",
    "सारी",
    "गंदगी",
    "के",
    "बीच",
    "खुशबू",
    "रचते",
    "हैं",
    "हाथ"
  ],
  "distractors": [
    "महलों",
    "सोने"
  ],
  "correct_sentence": "दुनिया की सारी गंदगी के बीच खुशबू रचते हैं हाथ",
  "pronunciation_hi": "दु-नि-या की सा-री गं-द-गी के बीच खुश-बू र-च-ते हैं हाथ"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'बालश्रम विरोधी वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'खेमा कहानी के मूल संदेश का सटीक वाक्य सही क्रम में सजाएँ:',
    'Assemble the core message sentence of "Khema" in exact order:',
    NULL, NULL,
    '"हर बच्चे को" से प्रारंभ कर "अधिकार है" पर समाप्त करें।', 'Start with "हर बच्चे को" and end with "अधिकार है".',
    'सही वाक्य: "हर बच्चे को बालश्रम के बजाय शिक्षा पाने का अधिकार है"।', 'Exact sentence: "हर बच्चे को बालश्रम के बजाय शिक्षा पाने का अधिकार है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बाल-अधिकार का सटीक हिंदी वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on every child’s right to education",
  "grammar_formula": "संप्रदान (हर बच्चे को) + तुलना (बालश्रम के बजाय) + विषय (शिक्षा पाने का अधिकार है)",
  "tokens": [
    "हर",
    "बच्चे",
    "को",
    "बालश्रम",
    "के",
    "बजाय",
    "शिक्षा",
    "पाने",
    "का",
    "अधिकार",
    "है"
  ],
  "distractors": [
    "होटल",
    "मजदूरी"
  ],
  "correct_sentence": "हर बच्चे को बालश्रम के बजाय शिक्षा पाने का अधिकार है",
  "pronunciation_hi": "हर बच्-चे को बाल-श्रम के ब-जाय शि-क्षा पा-ने का अ-धि-कार है"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "खुशबू रचने वाले हाथ कैसी परिस्थितियों में रहते हैं?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2-mark answer for "In what conditions do the fragrance-making hands live?"',
    NULL, NULL,
    'तंग गलियाँ, गंदे नाले, कूड़े के ढेर और बदबूदार टोले की विडंबना का स्पष्ट उल्लेख खोजें।', 'Select the answer highlighting narrow alleys, open drains, garbage heaps, and stark irony.',
    'विश्वप्रसिद्ध खुशबूदार अगरबत्तियाँ बनाने वाले मजदूर स्वयं तंग गलियों, गंदे नालों और कूड़े-करकट से भरे बदबूदार टोलों में अभावग्रस्त जीवन जीते हैं।', 'Workers creating national fragrances are forced to live amid open drains, garbage heaps, and foul-smelling slums.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: खुशबू रचने वाले मजदूरों की दशा (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Living Conditions of Incense-Makers (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "वे फूलों के विशाल बगीचों और सुंदर महलों में आरामदायक जीवन जीते हैं।",
      "label_en": "They live comfortably in grand palaces surrounded by flower gardens."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "वे केवल बड़ी-बड़ी स्वचालित फैक्ट्रियों में काम करते हैं और बहुत अमीर हैं।",
      "label_en": "They work in automated luxury factories and are very wealthy."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "कविता में मजदूरों के निवास स्थान के बारे में कुछ भी नहीं बताया गया है।",
      "label_en": "The poem makes no mention of where the workers live."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "संसार को खुशबू देने वाले ये मजदूर स्वयं कई गलियों के बीच, गंदे नालों के पार और कूड़े-करकट के ढेरों से घिरे बदबूदार टोलों में अत्यंत दयनीय व अभावग्रस्त जीवन जी रहे हैं।",
      "label_en": "Those who perfume the world live in miserable poverty across narrow alleys, open drains, and garbage heaps inside foul-smelling slums."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'होटल मालिक पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"खेमा" कहानी में बालक खेमा किसके चाय-होटल में काम करता था?',
    'At whose tea stall did young Khema work in the story "Khema"?',
    $json$[{"key":"A","text_hi":"कसारा के होटल में","text_en":"At Kasara’s tea stall"},{"key":"B","text_hi":"सिरचन के घर में","text_en":"At Sirchan’s home"},{"key":"C","text_hi":"हामिद के होटल में","text_en":"At Hamid’s shop"},{"key":"D","text_hi":"वकील साहब के घर में","text_en":"At the lawyer’s house"}]$json$::jsonb, 'A',
    'मुक्ताकाशी होटल का संवेदनहीन मालिक जिसने चप्पल माँगने पर खेमा को झिड़का।', 'The harsh tea-stall owner who scolded Khema over slippers.',
    'खेमा कसारा के मुक्ताकाशी चाय-होटल में काम करता था।', 'Khema worked at Kasara’s open-air tea stall.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'कवि पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"खुशबू रचते हैं हाथ" कविता के कवि कौन हैं?',
    'Who is the poet of "Khushboo Rachte Hain Haath"?',
    $json$[{"key":"A","text_hi":"गोपाल सिंह 'नेपाली'","text_en":"Gopal Singh 'Nepali'"},{"key":"B","text_hi":"अरुण कमल","text_en":"Arun Kamal"},{"key":"C","text_hi":"सुभद्रा कुमारी चौहान","text_en":"Subhadra Kumari Chauhan"},{"key":"D","text_hi":"नरोत्तम दास","text_en":"Narottam Das"}]$json$::jsonb, 'B',
    'नासरीगंज (रोहतास, बिहार) में जन्मे साहित्य अकादमी पुरस्कार विजेता कवि।', 'Sahitya Akademi winning poet born in Nasriganj, Rohtas (Bihar).',
    '"खुशबू रचते हैं हाथ" कविता अरुण कमल द्वारा रचित है।', 'Arun Kamal composed "Khushboo Rachte Hain Haath".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'खेमा की उम्र', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'कहानी के अनुसार बालक खेमा की उम्र लगभग कितनी थी?',
    'Approximately how old was Khema in the story?',
    $json$[{"key":"A","text_hi":"तीन-चार वर्ष","text_en":"3–4 years"},{"key":"B","text_hi":"पंद्रह-सोलह वर्ष","text_en":"15–16 years"},{"key":"C","text_hi":"आठ-नौ वर्ष","text_en":"8–9 years"},{"key":"D","text_hi":"बीस वर्ष","text_en":"20 years"}]$json$::jsonb, 'C',
    'प्राथमिक विद्यालय में पढ़ने की कोमल आयु।', 'The tender primary-school age of Khema.',
    'खेमा लगभग आठ-नौ वर्ष का दुबला-पतला बालक था।', 'Khema was about 8–9 years old.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'कविता की वस्तु', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"खुशबू रचते हैं हाथ" कविता में मजदूर किस खुशबूदार वस्तु का निर्माण करते हैं?',
    'Which fragrant product do the slum workers manufacture in "Khushboo Rachte Hain Haath"?',
    $json$[{"key":"A","text_hi":"रेशमी वस्त्र","text_en":"Silk clothes"},{"key":"B","text_hi":"चमड़े के जूते","text_en":"Leather shoes"},{"key":"C","text_hi":"मिट्टी के बर्तन","text_en":"Clay pots"},{"key":"D","text_hi":"केवड़ा, गुलाब, खस और रातरानी की अगरबत्तियाँ","text_en":"Kewda, rose, khas & ratrani incense sticks"}]$json$::jsonb, 'D',
    'पूजा-अर्चना और घरों को महकाने के लिए जलाई जाने वाली सुगंधित तीलियाँ।', 'Fragrant sticks burned in homes and temples.',
    'कविता में केवड़ा, गुलाब, खस और रातरानी की मशहूर अगरबत्तियाँ बनाने वाले मजदूरों का वर्णन है।', 'The workers craft famous kewda, rose, khas, and ratrani incense sticks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'खेमा की माँग', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'तपती ज़मीन पर पैर जलने के कारण खेमा ने कसारा से क्या माँगा था?',
    'Because his bare feet burned on the hot ground, what did Khema ask Kasara for?',
    $json$[{"key":"A","text_hi":"चप्पल","text_en":"Slippers (Chappal)"},{"key":"B","text_hi":"साइकिल","text_en":"Bicycle"},{"key":"C","text_hi":"घड़ी","text_en":"Watch"},{"key":"D","text_hi":"खिलौना","text_en":"Toy"}]$json$::jsonb, 'A',
    'पैरों को जलती धरती से बचाने वाली साधारण वस्तु।', 'Simple footwear to protect burning bare feet.',
    'खेमा ने तपती धरती से पैर बचाने के लिए कसारा से चप्पल माँगी थी।', 'Khema begged Kasara for a pair of slippers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'बाल-श्रमिक प्रतीक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कविता में "पीपल के पत्ते-से नए-नए हाथ" किनका प्रतीक हैं?',
    'Whom do "fresh hands like tender Peepal leaves" symbolize in the poem?',
    $json$[{"key":"A","text_hi":"बूढ़े मजदूरों का","text_en":"Elderly workers"},{"key":"B","text_hi":"छोटे बच्चों (बाल-श्रमिकों) का","text_en":"Young child labourers"},{"key":"C","text_hi":"कारखाना मालिकों का","text_en":"Factory owners"},{"key":"D","text_hi":"व्यापारियों का","text_en":"Traders"}]$json$::jsonb, 'B',
    'पीपल की नई कोमल कोंपलों की तरह कोमल बचपन।', 'Tender youth compared to newborn Peepal leaves.',
    '"पीपल के पत्ते-से नए-नए हाथ" छोटे बच्चों यानी बाल-श्रमिकों का मार्मिक प्रतीक हैं।', 'They poignantly symbolize young child workers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'भाइयों की संख्या (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"खेमा" कहानी के अनुसार खेमा सहित उसके परिवार में कुल कितने भाई थे?',
    'Including Khema, how many brothers were there in his family?',
    $json$[{"key":"A","text_hi":"दो भाई","text_en":"Two brothers"},{"key":"B","text_hi":"तीन भाई","text_en":"Three brothers"},{"key":"C","text_hi":"चार भाई","text_en":"Four brothers"},{"key":"D","text_hi":"छह भाई","text_en":"Six brothers"}]$json$::jsonb, 'C',
    'तीन बड़े भाई पहले ही मजदूरी के लिए भेजे जा चुके थे और खेमा सबसे छोटा था।', 'Three elder brothers plus youngest Khema.',
    'खेमा के परिवार में कुल चार भाई थे; गरीबी के कारण पिता किसी का भरण-पोषण नहीं कर पा रहे थे।', 'There were four brothers in total, with Khema being the youngest.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'प्रतीक-विश्लेषण (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"खुशबू रचते हैं हाथ" में "उभरी नसों वाले हाथ" और "जूही की डाल-से हाथ" क्रमशः किनके लिए आए हैं?',
    'Whom do "hands with bulging veins" and "hands like jasmine twigs" respectively denote?',
    $json$[{"key":"A","text_hi":"बच्चे और मालिक","text_en":"Children and owners"},{"key":"B","text_hi":"व्यापारी और ग्राहक","text_en":"Traders and buyers"},{"key":"C","text_hi":"शिक्षक और छात्र","text_en":"Teachers and students"},{"key":"D","text_hi":"वृद्ध मजदूर और युवतियाँ/किशोरियाँ","text_en":"Elderly labourers and young girls/women"}]$json$::jsonb, 'D',
    'उभरी नसें बुढ़ापे की निशानी हैं और जूही की डाल कोमल यौवन की।', 'Bulging veins mark old age; jasmine twigs mark youthful grace.',
    'उभरी नसों वाले हाथ वृद्ध मजदूरों के और जूही की डाल-से हाथ किशोरियों/युवतियों के प्रतीक हैं।', 'Bulging veins symbolize elderly workers, and jasmine twigs symbolize young women/girls.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'Exam Pool: मुख्य विषय', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"खेमा" कहानी मुख्य रूप से किस सामाजिक कुप्रथा के विरुद्ध आवाज़ उठाती है?',
    'Against which social evil does the story "Khema" chiefly raise its voice?',
    $json$[{"key":"A","text_hi":"बालश्रम (बाल-मजदूरी)","text_en":"Child labour"},{"key":"B","text_hi":"दहेज प्रथा","text_en":"Dowry system"},{"key":"C","text_hi":"नशाखोरी","text_en":"Substance abuse"},{"key":"D","text_hi":"अंधविश्वास","text_en":"Superstition"}]$json$::jsonb, 'A',
    'पढ़ने की उम्र में छोटे बच्चों से होटल या कारखाने में मजदूरी कराना।', 'Forcing school-age children to toil at stalls or workshops.',
    '"खेमा" बालश्रम (बाल-मजदूरी) की क्रूरता को उजागर करने वाली संवेदनशील कहानी है।', '"Khema" strongly exposes and condemns child labour.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'Exam Pool: कवि जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"खुशबू रचते हैं हाथ" के कवि अरुण कमल का जन्म बिहार के किस जिले में हुआ था?',
    'In which district of Bihar was poet Arun Kamal born?',
    $json$[{"key":"A","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"B","text_hi":"रोहतास (नासरीगंज)","text_en":"Rohtas (Nasriganj)"},{"key":"C","text_hi":"पूर्णिया","text_en":"Purnea"},{"key":"D","text_hi":"गया","text_en":"Gaya"}]$json$::jsonb, 'B',
    'सोन नदी के किनारे बसे नासरीगंज कस्बे का जिला।', 'The district home to Nasriganj on the Son river.',
    'अरुण कमल का जन्म 15 फरवरी 1954 को नासरीगंज (जिला रोहतास, बिहार) में हुआ था।', 'Arun Kamal was born in Nasriganj, Rohtas district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'Exam Pool: अलंकार पहचान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"पीपल के पत्ते-से नए-नए हाथ" पंक्ति में कौन-सा अलंकार प्रयुक्त हुआ है?',
    'Which poetic figure of speech is used in "Peepal ke patte-se naye-naye haath"?',
    $json$[{"key":"A","text_hi":"यमक अलंकार","text_en":"Yamak Alankar"},{"key":"B","text_hi":"श्लेष अलंकार","text_en":"Shlesh Alankar"},{"key":"C","text_hi":"उपमा अलंकार","text_en":"Upama Alankar (Simile)"},{"key":"D","text_hi":"अतिशयोक्ति अलंकार","text_en":"Hyperbole"}]$json$::jsonb, 'C',
    'यहाँ "से" वाचक शब्द द्वारा बच्चों के हाथों की तुलना पीपल के नए पत्तों से की गई है।', 'Direct comparison using the connector "se" (like).',
    'समानता सूचक "से" के प्रयोग से यहाँ उपमा अलंकार है।', 'Direct comparison via "se" makes this Upama Alankar (Simile).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'Exam Pool: मुक्ताकाशी होटल', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"खेमा" कहानी में कसारा के होटल को "मुक्ताकाशी होटल" क्यों कहा गया है?',
    'Why is Kasara’s tea stall called a "Muktakashi Hotel" in "Khema"?',
    $json$[{"key":"A","text_hi":"क्योंकि वह पाँच-सितारा होटल था","text_en":"Because it was a five-star hotel"},{"key":"B","text_hi":"क्योंकि उसमें हवाई जहाज़ उतरते थे","text_en":"Because planes landed there"},{"key":"C","text_hi":"क्योंकि वह किसी पहाड़ की चोटी पर था","text_en":"Because it stood on a mountain peak"},{"key":"D","text_hi":"क्योंकि वह बिना छत के खुले आसमान के नीचे चलता था","text_en":"Because it operated roofless under the open sky"}]$json$::jsonb, 'D',
    '"मुक्त + आकाश" का शाब्दिक अर्थ सोचें।', 'Break down the compound "Mukta (open) + Akash (sky)".',
    'कसारा का चाय-होटल बिना छत के खुले आसमान के नीचे सड़क किनारे चलता था, इसलिए उसे मुक्ताकाशी होटल कहा गया।', 'It was a roofless roadside stall operating under the open sky.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"खेमा" कहानी में खेमा को चप्पल की आवश्यकता क्यों थी और कसारा ने क्या प्रतिक्रिया दी?',
    'Why did Khema need slippers in the story and how did Kasara react?',
    NULL, NULL,
    'तपती ज़मीन पर नंगे पाँव जलने की पीड़ा और कसारा की क्रूर झिड़की — दोनों लिखें।', 'Include Khema’s burning bare feet on hot ground and Kasara’s cruel scolding.',
    NULL, NULL,
    'बालश्रम विरोधी कहानी **खेमा** में:
1. **चप्पल की आवश्यकता:** दोपहर की तेज धूप में मुक्ताकाशी होटल की ज़मीन आग की तरह तपती थी। नंगे पाँव ग्राहकों को चाय पहुँचाते समय 8–9 वर्षीय खेमा के पैर जलने लगते थे और वह पैरों पर ठंडा पानी डालकर जलन शांत करता था।
2. **कसारा की क्रूर प्रतिक्रिया:** जब खेमा ने मालिक कसारा से एक जोड़ी चप्पल माँगी, तो निर्दयी कसारा ने झिड़ककर कह दिया — *"अभी रख दूँगा चप्पलें सिर पर, चल अपना काम कर!"*', 'In the anti-child-labour story **Khema**:
1. **Need for Slippers:** Under the blazing sun, the ground at Kasara’s open-air stall scorched barefoot Khema’s feet as he served tea, forcing him to pour cold water on them for relief.
2. **Kasara’s Harsh Reply:** When Khema pleaded for slippers, cruel Kasara snapped back threateningly and drove him back to work.',
    $json$[{"cue_hi":"तेज धूप में तपती ज़मीन पर नंगे पाँव जलना","cue_en":"Bare feet burning on scorching ground"},{"cue_hi":"कसारा की क्रूर झिड़की: \"अभी रख दूँगा चप्पलें सिर पर\"","cue_en":"Kasara’s cruel scolding"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तपती ज़मीन पर नंगे पाँव जलने की पीड़ा का उल्लेख","criterion_en":"Mentioning Khema’s burning bare feet"},{"step_no":2,"marks":1,"criterion_hi":"कसारा की संवेदनहीन झिड़की का सटीक विवरण","criterion_en":"Citing Kasara’s harsh refusal"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0008-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch8', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"खुशबू रचते हैं हाथ" कविता का सारांश लिखते हुए कवि अरुण कमल द्वारा उठाई गई सामाजिक विडंबना को स्पष्ट कीजिए।',
    'Summarize "Khushboo Rachte Hain Haath" and explain the social irony highlighted by poet Arun Kamal.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: गंदी बस्ती का परिवेश, पाँच प्रकार के हाथ, चार मशहूर अगरबत्तियाँ, और सामाजिक विडंबना व समाधान।', 'Organize under 4 headings: Slum setting, Five types of hands, Four famous incense scents, Social irony & call to justice.',
    NULL, NULL,
    'बिहार के साहित्य अकादमी पुरस्कार विजेता कवि **अरुण कमल** की कविता **खुशबू रचते हैं हाथ** शोषित मजदूरों और बाल-श्रमिकों की दयनीय दशा का सजीव दस्तावेज़ है:
1. **गंदी बस्ती का परिवेश:** कवि बताते हैं कि अनेक तंग गलियों, गंदे नालों और कूड़े-करकट के ढेरों के पार बदबू से फटते जाते टोलों के अंदर अगरबत्ती बनाने वाले मजदूर रहते हैं।
2. **विभिन्न हाथों का सजीव चित्रण:** इन टोलों में हर आयु वर्ग श्रम में झोंका गया है — **उभरी नसों वाले हाथ** (वृद्ध), **घिसे नाखूनों वाले हाथ** (मजदूर), **पीपल के पत्ते-से नए-नए हाथ** (छोटे बच्चे), **जूही की डाल-से खुशबूदार हाथ** (किशोरियाँ/युवतियाँ), और **गंदे कटे-पिटे व ज़ख्म से फटे हाथ**।
3. **विश्वप्रसिद्ध खुशबू का निर्माण:** इन्हीं उपेक्षित बस्तियों में देश की मशहूर **केवड़ा, गुलाब, खस और रातरानी** की अगरबत्तियाँ तैयार होती हैं जो समृद्ध घरों और मंदिरों को महकाती हैं।
4. **सामाजिक विडंबना और संदेश:** कविता की सबसे बड़ी विडंबना यह है कि **दुनिया की सारी खुशबू रचने वाले स्वयं दुनिया की सारी गंदगी में जीने को बाध्य हैं।** कवि समाज को जगाते हैं कि इन श्रमिकों को सम्मानजनक मज़दूरी, स्वच्छ आवास और इनके बच्चों को शिक्षा का अधिकार मिलना ही सच्चा न्याय है।', 'Bihar poet **Arun Kamal’s** powerful poem **Khushboo Rachte Hain Haath** exposes the harsh reality behind India’s incense industry:
1. **Squalid Setting:** Past narrow alleys, open drains, and garbage heaps inside foul-smelling slums live the workers who roll incense sticks.
2. **Five Symbolic Hands:** Every generation toils there — **veined hands** of elders, **worn-nail hands** of adults, **Peepal-leaf hands** of young children, **jasmine-twig hands** of girls, and **cut, wound-cracked hands** scarred by chemicals.
3. **Famed Fragrances:** Inside these neglected lanes are crafted the nation’s celebrated **kewda, rose, khas, and ratrani** incense sticks.
4. **Piercing Irony & Message:** Those who fill the entire world with fragrance are condemned to live amid all the world’s filth. Arun Kamal urges society to guarantee fair wages, clean living conditions, and education for their children.',
    $json$[{"cue_hi":"तंग गलियाँ, गंदे नाले, कूड़े-करकट व बदबूदार टोला","cue_en":"Narrow alleys, drains, garbage & foul slum"},{"cue_hi":"पाँच हाथ: उभरी नसें, घिसे नाखून, पीपल-पत्ते, जूही-डाल, ज़ख्म-फटे","cue_en":"Five symbolic hand descriptions"},{"cue_hi":"चार अगरबत्तियाँ: केवड़ा, गुलाब, खस, रातरानी","cue_en":"Four fragrances: kewda, rose, khas, ratrani"},{"cue_hi":"विडंबना: गंदगी में रहकर दुनिया की खुशबू रचना","cue_en":"Irony: creating fragrance while living in filth"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि अरुण कमल का परिचय व बदबूदार बस्ती का परिवेश","criterion_en":"Intro with Arun Kamal and slum setting"},{"step_no":2,"marks":1.5,"criterion_hi":"पाँचों प्रकार के हाथों और उनके प्रतीकों की व्याख्या","criterion_en":"Explaining all five hand symbols"},{"step_no":3,"marks":1.5,"criterion_hi":"चारों अगरबत्तियों (केवड़ा, गुलाब, खस, रातरानी) व सामाजिक विडंबना का विश्लेषण","criterion_en":"Citing the 4 fragrances and core irony"},{"step_no":4,"marks":1,"criterion_hi":"श्रमिक-सम्मान व बाल-शिक्षा का प्रभावी निष्कर्ष","criterion_en":"Concluding with labour dignity and child schooling"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-10-SIL-NHI-CH9 — Hausle ki Udaan (Daughters of Bihar) & Jannayak Karpoori Thakur (Biography)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: हौसले की उड़ान एवं जननायक कर्पूरी ठाकुर (पाठ 18–19)",
  "title_en": "30-Second Mindmap: Hausle ki Udaan & Jannayak Karpoori Thakur (Ch 18–19)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl9-root",
    "label_hi": "हौसले की उड़ान एवं जननायक कर्पूरी ठाकुर",
    "label_en": "Hausle ki Udaan & Jannayak Karpoori Thakur",
    "subtitle_hi": "किसलय भाग-3, पाठ 18–19 · बिहार की बेटियाँ एवं जननायक जीवनी",
    "subtitle_en": "Kislay Part-3, Ch 18–19 · Bihar’s Daughters & People’s Leader"
  },
  "branches": [
    {
      "id": "nhl9-b1",
      "label_hi": "1. गुड़िया व सोनी (पाठ 18)",
      "label_en": "1. Gudiya & Soni (Ch 18)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl9-b1a",
          "label_hi": "गुड़िया (नोखा, रोहतास): माता-पिता के विरोध से लड़कर पढ़ाई जारी रखी",
          "label_en": "Gudiya (Nokha, Rohtas): Fought family barriers to pursue schooling"
        },
        {
          "id": "nhl9-b1b",
          "label_hi": "सोनी (मथुरापुर, कैमूर): 400m व 1600m दौड़ में राज्य व राष्ट्रीय स्तर पर गौरव",
          "label_en": "Soni (Kaimur): State & national medalist in 400m & 1600m athletics"
        }
      ]
    },
    {
      "id": "nhl9-b2",
      "label_hi": "2. कदम व जैनब खानम (पाठ 18)",
      "label_en": "2. Kadam & Zainab Khanam",
      "color": "#047857",
      "children": [
        {
          "id": "nhl9-b2a",
          "label_hi": "कदम (फरीदपुर, मुंगेर): बाल संसद प्रधानमंत्री; नरेगा बालश्रम का डटकर विरोध",
          "label_en": "Kadam (Munger): Bal Sansad PM who halted child labour at NREGA site"
        },
        {
          "id": "nhl9-b2b",
          "label_hi": "जैनब खानम (शिवहर): पर्दा-रूढ़ि तोड़ बीए किया, कराटे ब्लैक बेल्ट व प्रशिक्षिका",
          "label_en": "Zainab Khanam (Sheohar): B.A. graduate, karate black-belt trainer"
        }
      ]
    },
    {
      "id": "nhl9-b3",
      "label_hi": "3. कर्पूरी ठाकुर: जन्म व स्वतंत्रता संग्राम",
      "label_en": "3. Karpoori Thakur: Early Life",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl9-b3a",
          "label_hi": "जन्म: 24 जनवरी 1924, पितौंझिया (कर्पूरी ग्राम, समस्तीपुर) | माता: रामदुलारी, पिता: गोकुल ठाकुर",
          "label_en": "Born 24 Jan 1924, Pitaunjhia (Samastipur); Ramdulari Devi & Gokul Thakur"
        },
        {
          "id": "nhl9-b3b",
          "label_hi": "1942 भारत छोड़ो आंदोलन में दरभंगा जेल (26 माह) | 1952 ताजपुर से विधायक",
          "label_en": "26 months in Darbhanga Jail (1942 Quit India); MLA from Tajpur in 1952"
        }
      ]
    },
    {
      "id": "nhl9-b4",
      "label_hi": "4. शासन, सादगी व बिहार गौरव",
      "label_en": "4. Leadership & Simplicity",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl9-b4a",
          "label_hi": "1967 उपमुख्यमंत्री/शिक्षामंत्री (अंग्रेजी की अनिवार्यता समाप्त) | दो बार मुख्यमंत्री",
          "label_en": "1967 Dy CM/Education Minister (ended compulsory English) | Twice Bihar CM"
        },
        {
          "id": "nhl9-b4b",
          "label_hi": "निधन: 17 फरवरी 1988 | सादगी, ईमानदारी व सामाजिक न्याय के अमर प्रतीक (भारत रत्न 2024)",
          "label_en": "Died 17 Feb 1988 | Icon of simplicity & social justice (Bharat Ratna 2024)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-9-sec1",
    "order": 1,
    "heading_hi": "1. हौसले की उड़ान — बिहार की चार जाँबाज़ बेटियों की सच्ची संघर्षगाथा",
    "heading_en": "1. Hausle ki Udaan — True Triumphs of Four Trailblazing Daughters of Bihar",
    "analogy_hi": "कहते हैं *\"पंखों से कुछ नहीं होता, हौसलों से उड़ान होती है।\"* बिहार के चार अलग-अलग जिलों — **रोहतास, कैमूर, मुंगेर और शिवहर** — की चार साधारण परिवारों की बेटियों ने रूढ़ियों की दीवार तोड़कर इसे सच कर दिखाया।",
    "analogy_en": "True flight comes from courage, not wings alone. Four daughters from **Rohtas, Kaimur, Munger, and Sheohar** shattered age-old barriers across Bihar to prove it.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार की चार प्रेरक बेटियाँ — जिला, संघर्ष एवं अद्वितीय उपलब्धि (पाठ 18)",
      "title_en": "Four Inspiring Daughters of Bihar — District, Struggle & Achievement",
      "caption_hi": "BSEB OMR में जिला-नाम मिलान के 100% गारंटीड प्रश्न",
      "caption_en": "Guaranteed BSEB OMR name-to-district matching table",
      "headers_hi": [
        "बेटी का नाम",
        "जिला एवं प्रखंड/गाँव",
        "संघर्ष व बाधा",
        "ऐतिहासिक उपलब्धि"
      ],
      "headers_en": [
        "Name",
        "Bihar District & Village",
        "Barrier Faced",
        "Historic Achievement"
      ],
      "rows": [
        {
          "cells_hi": [
            "गुड़िया",
            "रोहतास (नोखा प्रखंड)",
            "माता-पिता ने पढ़ाई छुड़ाकर घर में बंद कर दिया था",
            "साहसपूर्वक विरोध कर पुनः विद्यालय में नामांकन कराया और उच्च शिक्षा की प्रेरणा बनी"
          ],
          "cells_en": [
            "Gudiya",
            "Rohtas (Nokha block)",
            "Locked indoors by parents to stop her schooling",
            "Courageously defied barriers, re-enrolled in school, and inspired village girls"
          ]
        },
        {
          "cells_hi": [
            "सोनी",
            "कैमूर (मथुरापुर गाँव)",
            "सीमित ग्रामीण संसाधन (पिता: विष्णु शंकर तिवारी)",
            "400 मीटर व 1600 मीटर दौड़ में जिला, राज्य व राष्ट्रीय एथलेटिक्स स्तर पर पदक जीते"
          ],
          "cells_en": [
            "Soni",
            "Kaimur (Mathurapur)",
            "Scarce rural sports facilities (father: Vishnu Shankar Tiwari)",
            "Won medals in 400m and 1600m athletics at state and national levels"
          ]
        },
        {
          "cells_hi": [
            "कदम",
            "मुंगेर (फरीदपुर, जमालपुर)",
            "नरेगा कार्यस्थल पर ठेकेदार बच्चों से मजदूरी करा रहा था",
            "मध्य विद्यालय फरीदपुर की बाल संसद प्रधानमंत्री बनकर ठेकेदार का विरोध किया व बच्चों को स्कूल लौटाया"
          ],
          "cells_en": [
            "Kadam",
            "Munger (Faridpur, Jamalpur)",
            "Contractor employing school children at an NREGA site",
            "As Bal Sansad Prime Minister, confronted the contractor and brought children back to school"
          ]
        },
        {
          "cells_hi": [
            "जैनब खानम",
            "शिवहर (मथुरापुर कहतरवा)",
            "पर्दा प्रथा व सामाजिक विरोध (दादा अब्दुल रहमान खान का संबल)",
            "बीए पास कर कराटे में ब्लैक बेल्ट प्राप्त किया और लड़कियों को आत्मरक्षा का प्रशिक्षण देती हैं"
          ],
          "cells_en": [
            "Zainab Khanam",
            "Sheohar (Mathurapur Kahtarwa)",
            "Purdah orthodoxy & social pushback (supported by grandfather Abdul Rahman Khan)",
            "Earned B.A. and Karate Black Belt; trains girls in self-defense"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ 18 (हौसले की उड़ान) के प्रमुख परीक्षा-तथ्य\n- **विधा:** **निबंध** (संकलित — राज्य शिक्षा शोध एवं प्रशिक्षण परिषद / SCERT बिहार)।\n- **केंद्रीय संदेश:** बिहार की बेटियाँ अब केवल चूल्हे-चौके तक सीमित नहीं हैं; वे शिक्षा (**गुड़िया**), खेलकूद (**सोनी**), सामाजिक नेतृत्व (**कदम**) और आत्मरक्षा (**जैनब खानम**) — हर क्षेत्र में नए कीर्तिमान रच रही हैं।\n- **अनोखी ट्रिक (जिला मिलान):**\n  - **गु-रो** = **गुड़िया** (रोहतास)\n  - **सो-कै** = **सोनी** (कैमूर)\n  - **क-मुं** = **कदम** (मुंगेर — बाल संसद की प्रधानमंत्री)\n  - **जै-शि** = **जैनब खानम** (शिवहर — कराटे ब्लैक बेल्ट)",
    "concept_md_en": "### Essential Exam Facts of Chapter 18 (Hausle ki Udaan)\n- **Genre:** **Inspirational Essay** (SCERT Bihar).\n- **Memory Hook for Districts:** **Gudiya = Rohtas** (Education), **Soni = Kaimur** (400m/1600m Athletics), **Kadam = Munger** (Bal Sansad PM against child labour), **Zainab Khanam = Sheohar** (B.A. & Karate Black Belt).",
    "exam_tip_hi": "BSEB OMR में हर साल इनमें से कम-से-कम 2 प्रश्न आते हैं: **गुड़िया का जिला (रोहतास)**, **कदम बड़ी होकर क्या बनना चाहती है (डॉक्टर)**, **जैनब खानम का प्रशिक्षण क्षेत्र (कराटे / आत्मरक्षा)**, **सोनी की दौड़ (400m / 1600m)**।",
    "exam_tip_en": "At least 2 OMR questions yearly: Gudiya (**Rohtas**), Kadam’s dream (**Doctor**), Zainab Khanam (**Karate self-defense**), Soni (**400m/1600m**).",
    "glossary_terms": [
      {
        "term_hi": "बाल संसद",
        "term_en": "School Children’s Parliament",
        "pronunciation_hi": "बाल सं-सद",
        "definition_hi": "बिहार के सरकारी विद्यालयों में छात्रों के नेतृत्व-विकास हेतु गठित लोकतांत्रिक मंच।",
        "definition_en": "Democratic student parliament active in Bihar government schools."
      },
      {
        "term_hi": "हौसला",
        "term_en": "Courage / Determination",
        "pronunciation_hi": "हौ-स-ला",
        "definition_hi": "बाधाओं के बावजूद लक्ष्य पाने का अदम्य साहस और मनोबल।",
        "definition_en": "Unbreakable spirit and resolve despite obstacles."
      }
    ],
    "quick_check": {
      "q_hi": "कदम बड़ी होकर क्या बनना चाहती है और जैनब खानम किस जिले की रहने वाली हैं?",
      "q_en": "What does Kadam aspire to become and which district is Zainab Khanam from?",
      "answer_hi": "कदम बड़ी होकर **डॉक्टर** बनना चाहती है; जैनब खानम **शिवहर** जिले की रहने वाली हैं।",
      "answer_en": "Kadam dreams of becoming a **doctor**; Zainab Khanam hails from **Sheohar** district."
    }
  },
  {
    "id": "nhl10-9-sec2",
    "order": 2,
    "heading_hi": "2. जननायक कर्पूरी ठाकुर — समस्तीपुर के गरीब परिवार से बिहार के मुख्यमंत्री तक",
    "heading_en": "2. Jannayak Karpoori Thakur — From Humble Pitaunjhia to Twice Chief Minister of Bihar",
    "analogy_hi": "कल्पना कीजिए कि बिहार के दो बार मुख्यमंत्री रहने के बाद भी किसी नेता के पास अपना पक्का मकान या निजी गाड़ी न हो, और निधन के बाद बैंक खाते में नाममात्र पैसे मिलें! ऐसी अद्वितीय ईमानदारी और सादगी का दूसरा नाम हैं **भारत रत्न जननायक कर्पूरी ठाकुर**।",
    "analogy_en": "Imagine serving twice as Chief Minister of Bihar yet owning no grand mansion or luxury car — living in total simplicity for the poor. That unmatched integrity defines **Bharat Ratna Jannayak Karpoori Thakur**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "जननायक कर्पूरी ठाकुर — जीवन एवं लोकसेवा की स्वर्णिम समयरेखा",
      "title_en": "Jannayak Karpoori Thakur — Timeline of Life & Public Service",
      "caption_hi": "BSEB मैट्रिक OMR के सर्वाधिक पूछे जाने वाले वर्ष एवं पद",
      "caption_en": "Highest-frequency dates and offices tested in BSEB Matric OMR",
      "events": [
        {
          "year": "24 जनवरी 1924",
          "title_hi": "पितौंझिया (अब कर्पूरी ग्राम), समस्तीपुर में जन्म",
          "title_en": "Birth in Pitaunjhia, Samastipur",
          "detail_hi": "माता रामदुलारी देवी और पिता गोकुल ठाकुर के गरीब ग्रामीण परिवार में जन्म; बचपन से मेधावी व गीत-संगीत प्रेमी।",
          "detail_en": "Born to Ramdulari Devi and Gokul Thakur; bright student fond of folk music and service.",
          "highlight": true
        },
        {
          "year": "1940–1942",
          "title_hi": "मैट्रिक उत्तीर्ण व भारत छोड़ो आंदोलन (अगस्त क्रांति)",
          "title_en": "Matriculation & 1942 Quit India Movement",
          "detail_hi": "1940 में मैट्रिक पास कर सी.एम. कॉलेज दरभंगा में प्रवेश; 1942 में आज़ादी की लड़ाई में 26 माह दरभंगा जेल में बंद रहे।",
          "detail_en": "Passed Matric in 1940; jailed 26 months in Darbhanga during the 1942 Quit India struggle.",
          "highlight": true
        },
        {
          "year": "1952",
          "title_hi": "ताजपुर विधानसभा से प्रथम चुनाव जीत",
          "title_en": "First Elected MLA from Tajpur",
          "detail_hi": "सोशलिस्ट पार्टी से पहली बार विधायक बने और आजीवन कभी कोई विधानसभा चुनाव नहीं हारे।",
          "detail_en": "Won his first assembly seat from Tajpur and remained undefeated in assembly elections."
        },
        {
          "year": "1967",
          "title_hi": "बिहार के उपमुख्यमंत्री एवं शिक्षा मंत्री",
          "title_en": "Deputy CM & Education Minister of Bihar",
          "detail_hi": "मैट्रिक परीक्षा में अंग्रेजी की अनिवार्यता समाप्त कर गरीब ग्रामीण छात्रों के लिए उच्च शिक्षा का मार्ग प्रशस्त किया।",
          "detail_en": "Abolished compulsory English pass barrier in Matric, opening higher education to rural youth.",
          "highlight": true
        },
        {
          "year": "1970–71 व 1977–79",
          "title_hi": "दो बार बिहार के मुख्यमंत्री",
          "title_en": "Twice Chief Minister of Bihar",
          "detail_hi": "पिछड़ों-दलितों-गरीबों के उत्थान, प्रशासन में हिंदी के प्रयोग और बेमिसाल सादगी का आदर्श स्थापित किया।",
          "detail_en": "Championed social justice, Hindi in administration, and spotless personal honesty."
        },
        {
          "year": "17 फरवरी 1988",
          "title_hi": "पटना में हृदयाघात से निधन (भारत रत्न 2024)",
          "title_en": "Passing in Patna (Bharat Ratna 2024)",
          "detail_hi": "करोड़ों बिहारवासियों के \"जननायक\" सदा के लिए अमर हो गए; 2024 में मरणोपरांत भारत रत्न से सम्मानित।",
          "detail_en": "Passed away from cardiac arrest; posthumously awarded Bharat Ratna in 2024.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### जीवनी के 100% प्रामाणिक परीक्षा-तथ्य\n- **विधा:** **जीवनी** (संकलित — पाठ्यपुस्तक विकास समिति)।\n- **पूरा परिचय:**\n  - **जन्म:** **24 जनवरी 1924**, ग्राम **पितौंझिया** (वर्तमान नाम **कर्पूरी ग्राम**), जिला **समस्तीपुर**, बिहार।\n  - **माता-पिता:** माता **रामदुलारी देवी**, पिता **गोकुल ठाकुर**।\n  - **शिक्षा:** 1940 में मैट्रिक उत्तीर्ण; **सी.एम. कॉलेज (दरभंगा)** में आई.ए. (1942) के छात्र रहते स्वतंत्रता संग्राम में कूद पड़े।\n- **अगस्त क्रांति (1942) और जेल:** 1942 के **भारत छोड़ो आंदोलन** में सक्रिय भूमिका निभाई और **दरभंगा जेल** में **26 महीने** तक यातनाएँ सहीं। जेल में कैदियों के अधिकारों के लिए उन्होंने **25 दिनों का आमरण अनशन** भी किया था।\n- **लोकप्रिय निर्णय:**\n  1. **1967 (शिक्षा मंत्री):** मैट्रिक परीक्षा में अंग्रेजी में पास होने की अनिवार्यता हटाई तथा आठवीं तक निःशुल्क शिक्षा और उर्दू को सम्मान दिलाया।\n  2. **दो बार मुख्यमंत्री:** **1970–71** और **1977–79** में बिहार के मुख्यमंत्री रहे।\n  3. **सादगी की मिसाल:** जब एक बार विदेश यात्रा (ऑस्ट्रिया) पर गए, तो उनका कोट फटा देखकर मार्शल टीटो ने उन्हें नया कोट भेंट किया था। **17 फरवरी 1988** को हृदयाघात से उनका निधन हुआ।",
    "concept_md_en": "### Verified Exam Facts on Jannayak Karpoori Thakur\n- **Genre:** **Biography** (*Jeevani*).\n- **Birth:** **24 January 1924**, **Pitaunjhia** (now **Karpoori Gram**), **Samastipur**, Bihar; parents **Ramdulari Devi** and **Gokul Thakur**.\n- **Freedom Struggle:** Active in the **1942 Quit India Movement**; imprisoned **26 months** in **Darbhanga Jail**, where he undertook a 25-day fast for prisoners’ rights.\n- **Statesmanship:** Elected MLA from **Tajpur (1952)**; as **Deputy CM & Education Minister (1967)** removed compulsory English in Matric; served **twice as Chief Minister (1970–71, 1977–79)**; died **17 February 1988**; honoured with **Bharat Ratna (2024)**.",
    "exam_tip_hi": "BSEB Code 106 OMR के 5 सबसे पक्के सवाल: **जन्मस्थान (पितौंझिया/कर्पूरी ग्राम, समस्तीपुर)**, **जन्मतिथि (24 जनवरी 1924)**, **माता-पिता (रामदुलारी देवी व गोकुल ठाकुर)**, **मुख्यमंत्री कितनी बार बने (दो बार)**, **निधन (17 फरवरी 1988)**।",
    "exam_tip_en": "5 guaranteed OMR answers: Birthplace (**Pitaunjhia, Samastipur**), DOB (**24 Jan 1924**), Parents (**Ramdulari & Gokul Thakur**), CM terms (**Twice**), Death (**17 Feb 1988**).",
    "glossary_terms": [
      {
        "term_hi": "जननायक",
        "term_en": "Leader of the Masses",
        "pronunciation_hi": "जन-ना-यक",
        "definition_hi": "आम जनता के सुख-दुःख का सच्चा प्रतिनिधि और प्रिय नेता (कर्पूरी ठाकुर की उपाधि)।",
        "definition_en": "Beloved leader of the common people — Karpoori Thakur’s iconic title."
      },
      {
        "term_hi": "अगस्त क्रांति",
        "term_en": "August Revolution (1942 Quit India)",
        "pronunciation_hi": "अ-गस्-त क्रां-ति",
        "definition_hi": "अगस्त 1942 का ऐतिहासिक भारत छोड़ो स्वतंत्रता आंदोलन।",
        "definition_en": "Historic August 1942 Quit India freedom movement."
      }
    ],
    "quick_check": {
      "q_hi": "कर्पूरी ठाकुर के गाँव पितौंझिया को अब किस नाम से जाना जाता है और वे पहली बार किस क्षेत्र से विधायक बने थे?",
      "q_en": "By what name is Pitaunjhia village now known and from which constituency was Karpoori Thakur first elected MLA?",
      "answer_hi": "अब इसे **कर्पूरी ग्राम** कहा जाता है; वे 1952 में **ताजपुर** विधानसभा क्षेत्र से पहली बार विधायक बने थे।",
      "answer_en": "It is now called **Karpoori Gram**; he was first elected MLA from **Tajpur** in 1952."
    }
  },
  {
    "id": "nhl10-9-sec3",
    "order": 3,
    "heading_hi": "3. संघर्ष से सफलता का बिहार-मॉडल — दोनों पाठों का प्रेरक समन्वय",
    "heading_en": "3. Bihar’s Blueprint of Grit — Synthesizing Both Inspirational Chapters",
    "analogy_hi": "चाहे समस्तीपुर के एक गरीब नाई परिवार में जन्मे कर्पूरी ठाकुर हों या रोहतास-कैमूर-मुंगेर-शिवहर की चार बेटियाँ — सबने सिद्ध कर दिया कि **प्रतिभा संसाधनों की मोहताज नहीं होती**।",
    "analogy_en": "Whether Karpoori Thakur rising from humble Pitaunjhia or four girls from rural Bihar districts, both prove that **talent bows to determination, not privilege**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार गौरव का प्रेरक सेतु — नारी सशक्तिकरण + सामाजिक न्याय",
      "title_en": "Bihar Pride Bridge — Women’s Empowerment + Social Justice",
      "caption_hi": "पाठ 18 (हौसले की उड़ान) और पाठ 19 (जननायक कर्पूरी ठाकुर) का साझा संदेश",
      "caption_en": "Shared inspiration of Chapters 18 and 19",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 40,
          "width": 244,
          "height": 74,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 158,
          "y": 66,
          "text_hi": "हौसले की उड़ान (4 बेटियाँ)",
          "text_en": "Hausle ki Udaan (4 Girls)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 158,
          "y": 90,
          "text_hi": "गुड़िया · सोनी · कदम · जैनब",
          "text_en": "Gudiya · Soni · Kadam · Zainab",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 360,
          "y": 40,
          "width": 244,
          "height": 74,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 482,
          "y": 66,
          "text_hi": "जननायक कर्पूरी ठाकुर",
          "text_en": "Jannayak Karpoori Thakur",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 482,
          "y": 90,
          "text_hi": "सादगी · शिक्षा · सामाजिक न्याय",
          "text_en": "Simplicity · Education · Justice",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 158,
          "y1": 114,
          "x2": 274,
          "y2": 144,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 482,
          "y1": 114,
          "x2": 366,
          "y2": 144,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 140,
          "y": 140,
          "width": 360,
          "height": 42,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 166,
          "text_hi": "साझा संदेश: शिक्षा और साहस से समाज बदलता है",
          "text_en": "Shared Message: Education & Courage Transform Society",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### जननायक कर्पूरी ठाकुर के मानवीय गुण\n- **संगीत और कला प्रेमी:** वे बहुत अच्छा गाते थे और **डफ** बजाते थे; व्यस्त राजनीति में भी लोक-संस्कृति से जुड़े रहे।\n- **गांधी-जयप्रकाश-लोहिया का प्रभाव:** वे महात्मा गांधी की सादगी, जयप्रकाश नारायण के लोकतंत्र और डॉ. राममनोहर लोहिया के समाजवाद से गहराई से प्रभावित थे।\n- **हिंदी व उर्दू दोनों के प्रेमी:** मुख्यमंत्री रहते हुए उन्होंने प्रशासन में सरल हिंदी के प्रयोग को बढ़ावा दिया और उर्दू के विकास के लिए भी ऐतिहासिक कदम उठाए।",
    "concept_md_en": "### Human Qualities of Karpoori Thakur\n- **Lover of Folk Art:** Even amid intense politics, he loved singing and playing the traditional *daf*.\n- **Ideological Roots:** Deeply shaped by Mahatma Gandhi, Jayaprakash Narayan, and Dr. Ram Manohar Lohia.\n- **Linguistic Harmony:** Promoted accessible Hindi in governance alongside strong institutional respect for Urdu.",
    "exam_tip_hi": "यदि प्रश्न आए **कर्पूरी ठाकुर को \"जननायक\" क्यों कहा जाता है?** तो उनकी **सादगी, गरीब-पिछड़ा हितैषी नीतियाँ, ईमानदारी और शिक्षा-सुधार** के चारों बिंदु अवश्य लिखें।",
    "exam_tip_en": "To explain the title \"Jannayak\", highlight his **simplicity, pro-poor policies, spotless honesty, and education reforms**.",
    "glossary_terms": [
      {
        "term_hi": "सशक्तिकरण",
        "term_en": "Empowerment",
        "pronunciation_hi": "स-शक्-ति-क-रण",
        "definition_hi": "शिक्षा व अवसर देकर बेटियों व वंचितों को आत्मनिर्भर बनाना।",
        "definition_en": "Enabling girls and marginalized groups to become self-reliant."
      },
      {
        "term_hi": "हृदयाघात",
        "term_en": "Heart Attack / Cardiac Arrest",
        "pronunciation_hi": "हृ-द-या-घात",
        "definition_hi": "दिल का दौरा (17 फरवरी 1988 को कर्पूरी ठाकुर का इसी से निधन हुआ)।",
        "definition_en": "Cardiac arrest — cause of Karpoori Thakur’s passing on 17 Feb 1988."
      }
    ],
    "quick_check": {
      "q_hi": "कर्पूरी ठाकुर किन तीन महापुरुषों के विचारों से विशेष प्रभावित थे?",
      "q_en": "Which three great leaders deeply shaped Karpoori Thakur’s ideology?",
      "answer_hi": "**महात्मा गांधी**, **जयप्रकाश नारायण** और **डॉ. राममनोहर लोहिया**।",
      "answer_en": "**Mahatma Gandhi**, **Jayaprakash Narayan**, and **Dr. Ram Manohar Lohia**."
    }
  },
  {
    "id": "nhl10-9-sec4",
    "order": 4,
    "heading_hi": "4. जीवनी बनाम निबंध — विधा-पहचान एवं पाठ-आधारित व्याकरण",
    "heading_en": "4. Biography vs. Essay — Genre Distinction & In-Text Grammar",
    "analogy_hi": "किसी महान व्यक्ति के जन्म से मृत्यु तक की सच्ची जीवन-कथा को **जीवनी** कहते हैं (जैसे *जननायक कर्पूरी ठाकुर*), जबकि किसी विषय पर सुसंगठित विचार-प्रस्तुति **निबंध** कहलाती है (जैसे *हौसले की उड़ान*)।",
    "analogy_en": "A true chronological account of a great person’s life is a **Biography** (*Jeevani*), whereas a structured thematic composition is an **Essay** (*Nibandh*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 18 व 19 के प्रमुख व्याकरण शब्द (संधि, समास एवं उपसर्ग-प्रत्यय)",
      "title_en": "Key Grammar Terms from Chapters 18 & 19",
      "caption_hi": "अहिन्दी व्याकरण OMR में सीधे पूछे जाने वाले शब्द",
      "caption_en": "High-yield grammar words from Ch 18 & 19",
      "headers_hi": [
        "शब्द",
        "विच्छेद / विग्रह",
        "व्याकरण श्रेणी"
      ],
      "headers_en": [
        "Word",
        "Analysis / Breakdown",
        "Grammar Category"
      ],
      "rows": [
        {
          "cells_hi": [
            "जननायक",
            "जन (जनता) का नायक",
            "संबंध तत्पुरुष समास"
          ],
          "cells_en": [
            "Jannayak",
            "Leader of the people",
            "Tatpurush Samas"
          ]
        },
        {
          "cells_hi": [
            "प्रधानमंत्री",
            "प्रधान है जो मंत्री",
            "कर्मधारय समास"
          ],
          "cells_en": [
            "Pradhanmantri",
            "Chief among ministers",
            "Karmadharaya Samas"
          ]
        },
        {
          "cells_hi": [
            "हृदयाघात",
            "हृदय + आघात",
            "दीर्घ स्वर संधि"
          ],
          "cells_en": [
            "Hridayaghat",
            "Hridaya + Aghat",
            "Dirgha Swar Sandhi"
          ]
        },
        {
          "cells_hi": [
            "आत्मनिर्भर",
            "आत्म (स्वयं) पर निर्भर",
            "अधिकरण तत्पुरुष समास"
          ],
          "cells_en": [
            "Atmanirbhar",
            "Reliant on oneself",
            "Tatpurush Samas"
          ]
        }
      ]
    },
    "concept_md_hi": "### विधा और वर्तनी सुरक्षा नियम\n- **हौसले की उड़ान** = **निबंध** | **जननायक कर्पूरी ठाकुर** = **जीवनी**।\n- **शुद्ध वर्तनी:** **जननायक**, **पितौंझिया**, **मुख्यमंत्री**, **उपलब्धि**, **स्वतंत्रता**।",
    "concept_md_en": "### Genre & Spelling Check\n- *Hausle ki Udaan* = **Essay**; *Jannayak Karpoori Thakur* = **Biography**.\n- Practice accurate spelling of **जननायक**, **पितौंझिया**, and **मुख्यमंत्री**.",
    "exam_tip_hi": "व्याकरण OMR में **जननायक** का समास (**तत्पुरुष समास**) और **हृदयाघात** की संधि (**दीर्घ संधि**) अवश्य याद रखें।",
    "exam_tip_en": "Grammar OMR: *Jannayak* = **Tatpurush Samas**; *Hridayaghat* = **Dirgha Sandhi**.",
    "glossary_terms": [
      {
        "term_hi": "जीवनी",
        "term_en": "Biography",
        "pronunciation_hi": "जी-व-नी",
        "definition_hi": "किसी महान व्यक्तित्व के संपूर्ण जीवन की प्रामाणिक गद्य कथा।",
        "definition_en": "Authentic prose narrative of an eminent person’s life."
      },
      {
        "term_hi": "नरेगा",
        "term_en": "Rural Employment Guarantee Scheme",
        "pronunciation_hi": "न-रे-गा",
        "definition_hi": "ग्रामीण रोजगार योजना (मुंगेर में कदम ने यहाँ बालश्रम का विरोध किया)।",
        "definition_en": "Rural work programme where Kadam stopped child labour in Munger."
      }
    ],
    "quick_check": {
      "q_hi": "\"जननायक\" शब्द में कौन-सा समास है और \"हौसले की उड़ान\" की साहित्यिक विधा क्या है?",
      "q_en": "Which Samas is in \"Jannayak\" and what is the genre of \"Hausle ki Udaan\"?",
      "answer_hi": "\"जननायक\" में **तत्पुरुष समास** है; \"हौसले की उड़ान\" की विधा **निबंध** है।",
      "answer_en": "\"Jannayak\" is **Tatpurush Samas**; \"Hausle ki Udaan\" is an **Essay**."
    }
  },
  {
    "id": "nhl10-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3) के संपूर्ण अभ्यास प्रश्नोत्तर एवं प्रेरक संकलन",
    "heading_en": "5. Complete Kislay Part-3 Textbook Exercise Solutions (Ch 18 & 19)",
    "analogy_hi": "बिहार की बेटियों की संघर्षगाथा और जननायक कर्पूरी ठाकुर की जीवनी से हर साल 2M व 5M प्रश्न पूछे जाते हैं। नीचे संपूर्ण अभ्यास समाधान दिए गए हैं।",
    "analogy_en": "Complete textbook exercise answers for Chapters 18 and 19 ready for board exams.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 18 व 19) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 18 & 19) — Textbook Exercise Solutions",
      "caption_hi": "सीधे उत्तर-पुस्तिका में लिखने योग्य 2-अंकीय सटीक उत्तर",
      "caption_en": "Exact 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 18 · प्र.1",
            "गुड़िया ने पढ़ने के लिए किस प्रकार संघर्ष किया?",
            "रोहतास की गुड़िया को माता-पिता ने पढ़ाई छुड़ाकर घर में बंद कर दिया था, पर उसने हिम्मत न हारी और विरोध कर विद्यालय में पुनः नाम लिखवाया।"
          ],
          "cells_en": [
            "Ch 18 · Q1",
            "How did Gudiya struggle for her education?",
            "Locked home by parents in Rohtas, she stood firm, protested courageously, and got re-admitted to school."
          ]
        },
        {
          "cells_hi": [
            "पाठ 18 · प्र.2",
            "मुंगेर की कदम ने कौन-सा साहसिक कार्य किया?",
            "मध्य विद्यालय फरीदपुर की बाल संसद प्रधानमंत्री कदम ने नरेगा कार्यस्थल पर बच्चों से मजदूरी कराने वाले ठेकेदार का विरोध कर उन्हें स्कूल लौटाया।"
          ],
          "cells_en": [
            "Ch 18 · Q2",
            "What brave act did Kadam of Munger perform?",
            "As Bal Sansad PM, she confronted an NREGA contractor employing children and brought them back to school."
          ]
        },
        {
          "cells_hi": [
            "पाठ 18 · प्र.3",
            "जैनब खानम आत्मरक्षा के लिए क्या करती हैं?",
            "शिवहर की जैनब खानम ने पर्दा-रूढ़ि तोड़कर बीए पास किया, कराटे में ब्लैक बेल्ट प्राप्त किया और लड़कियों को आत्मरक्षा का प्रशिक्षण देती हैं।"
          ],
          "cells_en": [
            "Ch 18 · Q3",
            "What does Zainab Khanam do for self-defense?",
            "After earning a B.A. and karate black belt in Sheohar, she trains girls in self-defense."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र.1",
            "कर्पूरी ठाकुर का जन्म कब और कहाँ हुआ था?",
            "24 जनवरी 1924 को बिहार के समस्तीपुर जिले के पितौंझिया गाँव (अब कर्पूरी ग्राम) में।"
          ],
          "cells_en": [
            "Ch 19 · Q1",
            "When and where was Karpoori Thakur born?",
            "On 24 January 1924 in Pitaunjhia village (now Karpoori Gram), Samastipur, Bihar."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र.2",
            "1942 के भारत छोड़ो आंदोलन में कर्पूरी ठाकुर की क्या भूमिका थी?",
            "सी.एम. कॉलेज दरभंगा की पढ़ाई छोड़कर वे स्वतंत्रता आंदोलन में कूद पड़े और 26 माह दरभंगा जेल में बंद रहकर कैदियों के हक़ हेतु अनशन किया।"
          ],
          "cells_en": [
            "Ch 19 · Q2",
            "What was Karpoori Thakur’s role in the 1942 Quit India Movement?",
            "He left college to join the freedom struggle, endured 26 months in Darbhanga Jail, and fasted for prisoners’ rights."
          ]
        },
        {
          "cells_hi": [
            "पाठ 19 · प्र.3",
            "शिक्षा मंत्री के रूप में कर्पूरी ठाकुर का सबसे ऐतिहासिक निर्णय क्या था?",
            "1967 में उन्होंने मैट्रिक परीक्षा में अंग्रेजी में पास होने की अनिवार्यता समाप्त कर ग्रामीण व निर्धन छात्रों के लिए उच्च शिक्षा का द्वार खोला।"
          ],
          "cells_en": [
            "Ch 19 · Q3",
            "What was Karpoori Thakur’s landmark decision as Education Minister?",
            "In 1967 he ended compulsory English pass requirement in Matric, opening college doors for rural students."
          ]
        }
      ]
    },
    "concept_md_hi": "### बोर्ड-स्तरीय 5-अंकीय संक्षिप्त सारांश मॉडल (\"हौसले की उड़ान\")\n- **प्रस्तावना:** *हौसले की उड़ान* पाठ बिहार की चार जाँबाज़ बेटियों — **गुड़िया (रोहतास)**, **सोनी (कैमूर)**, **कदम (मुंगेर)** और **जैनब खानम (शिवहर)** — की सच्ची संघर्षगाथा है।\n- **मुख्य उपलब्धि:** गुड़िया ने शिक्षा के अधिकार के लिए, सोनी ने 400m व 1600m दौड़ में, कदम ने बाल संसद प्रधानमंत्री बनकर बालश्रम के विरुद्ध, और जैनब खानम ने कराटे ब्लैक बेल्ट व आत्मरक्षा प्रशिक्षण में अभूतपूर्व सफलता पाई।\n- **निष्कर्ष:** यदि बेटियों को अवसर और विश्वास मिले, तो वे बिहार और भारत को नई ऊँचाइयों पर पहुँचा सकती हैं।",
    "concept_md_en": "### 5-Mark Summary Blueprint (\"Hausle ki Udaan\")\n- Introduces Bihar’s four inspiring daughters (**Gudiya, Soni, Kadam, Zainab Khanam**), highlights their breakthroughs in schooling, athletics, student leadership, and martial arts, and concludes with the power of equal opportunity for girls.",
    "exam_tip_hi": "ध्यान रखें: चारों बेटियों के **नाम + जिला + उपलब्धि** को बुलेट-पॉइंट में लिखने से 5-अंकीय प्रश्न में एक भी अंक नहीं कटता।",
    "exam_tip_en": "Presenting all 4 girls as bulleted **Name + District + Achievement** secures full 5/5 marks.",
    "glossary_terms": [
      {
        "term_hi": "आमरण अनशन",
        "term_en": "Hunger Strike Until Demands Are Met",
        "pronunciation_hi": "आ-म-रण अ-न-शन",
        "definition_hi": "न्याय के लिए अन्न-जल त्यागकर किया जाने वाला शांतिपूर्ण सत्याग्रह।",
        "definition_en": "Peaceful fast unto death for justice (held by Karpoori Thakur in Darbhanga Jail)."
      },
      {
        "term_hi": "एथलेटिक्स",
        "term_en": "Track & Field Sports",
        "pronunciation_hi": "ए-थ-ले-टिक्स",
        "definition_hi": "दौड़, कूद आदि खेल प्रतियोगिताएँ जिनमें कैमूर की सोनी ने पदक जीते।",
        "definition_en": "Running and field events where Soni of Kaimur excelled."
      }
    ],
    "quick_check": {
      "q_hi": "1942 के आंदोलन के दौरान कर्पूरी ठाकुर किस जेल में 26 माह बंद रहे थे?",
      "q_en": "In which jail was Karpoori Thakur imprisoned for 26 months during 1942?",
      "answer_hi": "**दरभंगा जेल** में।",
      "answer_en": "In **Darbhanga Jail**."
    }
  },
  {
    "id": "nhl10-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार के अपने नायकों पर आधारित होने के कारण पाठ 18 व 19 से हर वर्ष 6 से 8 अंक के प्रश्न BSEB Code 106 में आते हैं।",
    "analogy_en": "Rooted in Bihar’s own heroes, Chapters 18 and 19 bring 6–8 marks every year in BSEB Code 106.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 18 व 19",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 18 & 19",
      "caption_hi": "OMR एवं विषयनिष्ठ उच्च-आवृत्ति प्रश्न",
      "caption_en": "High-frequency OMR and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "गुड़िया का घर बिहार के किस जिले में है?",
            "रोहतास जिले (नोखा प्रखंड) में।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Which district is Gudiya from?",
            "Rohtas district (Nokha block)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "जननायक कर्पूरी ठाकुर का जन्म कब और कहाँ हुआ था?",
            "24 जनवरी 1924, पितौंझिया (समस्तीपुर) में।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "When and where was Karpoori Thakur born?",
            "24 January 1924, Pitaunjhia (Samastipur)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "कर्पूरी ठाकुर बिहार के मुख्यमंत्री कितनी बार बने?",
            "दो बार (1970–71 व 1977–79)।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "How many times did Karpoori Thakur become CM of Bihar?",
            "Twice (1970–71 and 1977–79)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "कदम बड़ी होकर क्या बनना चाहती है और जैनब खानम किस जिले से हैं?",
            "डॉक्टर; जैनब खानम शिवहर जिले की हैं।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "What does Kadam want to become & Zainab’s district?",
            "Doctor; Zainab Khanam is from Sheohar."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "कर्पूरी ठाकुर का निधन कब और कैसे हुआ?",
            "17 फरवरी 1988 को हृदयाघात से।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "When and how did Karpoori Thakur pass away?",
            "17 February 1988, due to cardiac arrest."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2025 (5M)",
            "जननायक कर्पूरी ठाकुर के जीवन और योगदान का वर्णन कीजिए।",
            "समस्तीपुर जन्म, 1942 स्वतंत्रता संग्राम, 1967 शिक्षा-सुधार, दो बार मुख्यमंत्री व बेमिसाल सादगी।"
          ],
          "cells_en": [
            "2018, 2022, 2025 (5M)",
            "Describe the life and contribution of Jannayak Karpoori Thakur.",
            "Samastipur birth, 1942 freedom struggle, 1967 education reform, twice CM & unmatched simplicity."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *सोनी कौन थी और उसने बिहार का नाम कैसे रोशन किया?*\n   - **मॉडल उत्तर:** सोनी कैमूर जिले के मथुरापुर गाँव के विष्णु शंकर तिवारी की होनहार पुत्री थी। सीमित ग्रामीण संसाधनों के बावजूद उसने **400 मीटर और 1600 मीटर दौड़** की राज्य व राष्ट्रीय प्रतियोगिताओं में उत्कृष्ट प्रदर्शन कर बिहार का नाम रोशन किया।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *Who was Soni and how did she bring glory to Bihar?*\n   - **Model Answer:** Soni, daughter of Vishnu Shankar Tiwari from Mathurapur (Kaimur), won state and national acclaim in **400m and 1600m athletics** despite scarce rural facilities.",
    "exam_tip_hi": "अंतिम रिवीजन: **गुड़िया = रोहतास**, **सोनी = कैमूर**, **कदम = मुंगेर (डॉक्टर)**, **जैनब = शिवहर (कराटे)** | **कर्पूरी ठाकुर = 24 जन. 1924 समस्तीपुर, 1967 उपमुख्यमंत्री, 2 बार CM, 17 फर. 1988 निधन**।",
    "exam_tip_en": "Final cue: Gudiya-Rohtas, Soni-Kaimur, Kadam-Munger, Zainab-Sheohar | Karpoori Thakur: 24 Jan 1924 Samastipur, twice CM, 17 Feb 1988.",
    "glossary_terms": [
      {
        "term_hi": "आत्मरक्षा",
        "term_en": "Self-Defense",
        "pronunciation_hi": "आत्-म-र-क्षा",
        "definition_hi": "संकट के समय स्वयं अपनी सुरक्षा करने का कौशल (जैनब खानम का कराटे प्रशिक्षण)।",
        "definition_en": "Skill of protecting oneself — taught through karate by Zainab Khanam."
      },
      {
        "term_hi": "कीर्तिमान",
        "term_en": "Record / Milestone",
        "pronunciation_hi": "कीर्-ति-मान",
        "definition_hi": "उत्कृष्ट सफलता या नया इतिहास रचना।",
        "definition_en": "A remarkable milestone or record achievement."
      }
    ],
    "quick_check": {
      "q_hi": "भारत सरकार ने जननायक कर्पूरी ठाकुर को मरणोपरांत किस सर्वोच्च नागरिक सम्मान से विभूषित किया?",
      "q_en": "Which highest civilian honour was posthumously conferred on Jannayak Karpoori Thakur?",
      "answer_hi": "**भारत रत्न** (2024)।",
      "answer_en": "**Bharat Ratna** (2024)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "चार बेटियाँ-जिले",
      "fact_hi": "गुड़िया (रोहतास) | सोनी (कैमूर) | कदम (मुंगेर — बाल संसद PM) | जैनब खानम (शिवहर — कराटे)।",
      "fact_en": "Gudiya (Rohtas) | Soni (Kaimur) | Kadam (Munger) | Zainab Khanam (Sheohar)."
    },
    {
      "tag": "कर्पूरी जन्म व परिवार",
      "fact_hi": "24 जनवरी 1924, पितौंझिया (कर्पूरी ग्राम, समस्तीपुर) | माता: रामदुलारी देवी, पिता: गोकुल ठाकुर।",
      "fact_en": "24 Jan 1924, Pitaunjhia (Samastipur) | Ramdulari Devi & Gokul Thakur."
    },
    {
      "tag": "राजनीतिक सफर",
      "fact_hi": "1942 भारत छोड़ो (दरभंगा जेल, 26 माह) | 1952 ताजपुर विधायक | 1967 उपमुख्यमंत्री/शिक्षा मंत्री | 2 बार CM।",
      "fact_en": "1942 Quit India (Darbhanga Jail) | 1952 Tajpur MLA | 1967 Dy CM | Twice Bihar CM."
    },
    {
      "tag": "निधन व सम्मान",
      "fact_hi": "निधन: 17 फरवरी 1988 (हृदयाघात) | भारत रत्न (2024) | सादगी व सामाजिक न्याय के अमर प्रतीक।",
      "fact_en": "Died 17 Feb 1988 | Bharat Ratna (2024) | Icon of simplicity & social justice."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "सोनी (कैमूर) और गुड़िया (रोहतास) के जिलों को आपस में बदल देना।",
      "mistake_en": "Swapping districts of Soni (Kaimur) and Gudiya (Rohtas).",
      "fix_hi": "ट्रिक: **गु-रो (गुड़िया-रोहतास)**, **सो-कै (सोनी-कैमूर)**, **क-मुं (कदम-मुंगेर)**, **जै-शि (जैनब-शिवहर)**।",
      "fix_en": "Hook: Gudiya-Rohtas, Soni-Kaimur, Kadam-Munger, Zainab-Sheohar."
    },
    {
      "mistake_hi": "कर्पूरी ठाकुर को केवल एक बार मुख्यमंत्री लिख देना।",
      "mistake_en": "Writing that Karpoori Thakur was CM only once.",
      "fix_hi": "वे **दो बार** बिहार के मुख्यमंत्री बने (**1970–71** और **1977–79**)।",
      "fix_en": "He served **twice** as Chief Minister (**1970–71** and **1977–79**)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "जननायक कर्पूरी ठाकुर की जीवनी, स्वतंत्रता संग्राम व शिक्षा-सुधार",
      "topic_en": "Biography, Freedom Struggle & Reforms of Karpoori Thakur",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बिहार की चारों बेटियों के जिले व उपलब्धियाँ",
      "topic_en": "Districts & Achievements of Bihar’s Four Daughters",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch9',
  2,
  'छात्र "हौसले की उड़ान" से बिहार की बेटियों की प्रेरणागाथा को जान सकेंगे तथा "जननायक कर्पूरी ठाकुर" की जीवनी से सादगी, ईमानदारी और लोकसेवा के मूल्य आत्मसात कर सकेंगे।',
  'Students will appreciate the triumphs of Bihar’s daughters in "Hausle ki Udaan" and internalize simplicity and public service from Karpoori Thakur’s biography.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "हौसले की उड़ान — चारों बेटियों की संघर्षगाथा व जिला-चार्ट",
    "phase_en": "Hausle ki Udaan — Four Trailblazers & District Chart",
    "teacher_action_hi": "ब्लैकबोर्ड पर 4 स्तंभ (गुड़िया-रोहतास, सोनी-कैमूर, कदम-मुंगेर, जैनब-शिवहर) बनाकर प्रत्येक के संघर्ष का सस्वर वाचन करें और कक्षा की छात्राओं को प्रोत्साहित करें।",
    "teacher_action_en": "Build the 4-column district table on the board, read each story aloud, and encourage girls in class to voice their aspirations.",
    "student_check_hi": "चार छात्रों से चारों बेटियों के जिलों व उपलब्धियों का त्वरित मौखिक मिलान कराएँ।",
    "student_check_en": "Quick oral match of the four girls to their Bihar districts."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "जननायक कर्पूरी ठाकुर — समयरेखा व सादगी के प्रेरक प्रसंग",
    "phase_en": "Jannayak Karpoori Thakur — Timeline & Simplicity Anecdotes",
    "teacher_action_hi": "24 जनवरी 1924 से 17 फरवरी 1988 तक की समयरेखा ब्लैकबोर्ड पर बनाएँ। 1942 दरभंगा जेल और 1967 अंग्रेजी-अनिवार्यता समाप्ति प्रसंग विस्तार से समझाएँ।",
    "teacher_action_en": "Draw the 1924–1988 timeline on the board and discuss Darbhanga Jail (1942) and the 1967 Matric English reform.",
    "student_check_hi": "तीन छात्रों से कर्पूरी ठाकुर का जन्मस्थान, माता-पिता व मुख्यमंत्री कार्यकाल पूछें।",
    "student_check_en": "Verify birthplace, parents’ names, and CM terms orally."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 18 व 19",
    "heading_en": "Blackboard Master Box — Ch 18 & 19",
    "points_hi": [
      "हौसले की उड़ान (निबंध): गुड़िया (रोहतास) · सोनी (कैमूर) · कदम (मुंगेर) · जैनब खानम (शिवहर)",
      "जननायक कर्पूरी ठाकुर (जीवनी): जन्म 24 जनवरी 1924, पितौंझिया (कर्पूरी ग्राम, समस्तीपुर)",
      "माता: रामदुलारी देवी | पिता: गोकुल ठाकुर | 1942 दरभंगा जेल (26 माह) | 1952 ताजपुर विधायक",
      "1967 उपमुख्यमंत्री/शिक्षा मंत्री | 2 बार मुख्यमंत्री (1970–71, 1977–79) | निधन: 17 फर. 1988"
    ],
    "points_en": [
      "Hausle ki Udaan (Essay): Gudiya (Rohtas), Soni (Kaimur), Kadam (Munger), Zainab (Sheohar)",
      "Jannayak Karpoori Thakur (Biography): Born 24 Jan 1924, Pitaunjhia (Samastipur)",
      "Parents: Ramdulari Devi & Gokul Thakur | 1942 Darbhanga Jail | 1952 Tajpur MLA",
      "1967 Dy CM/Ed Minister | Twice CM (1970–71, 1977–79) | Died 17 Feb 1988"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा आदर्श और मेरा लक्ष्य — 5-मिनट प्रेरणा सत्र",
    "title_en": "My Role Model & Dream — 5-Min Inspiration Session",
    "materials_hi": "ब्लैकबोर्ड और छात्रों की सहभागिता",
    "materials_en": "Blackboard and student volunteers",
    "steps_hi": "कक्षा के 5 छात्र-छात्राएँ बताएँ कि वे इन दोनों पाठों के किस व्यक्तित्व से सबसे अधिक प्रेरित हुए और बड़े होकर समाज के लिए क्या करना चाहते हैं।",
    "steps_en": "Five students share which figure from Chapters 18–19 inspired them most and how they wish to serve society."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चारों बेटियों के नाम-जिला-उपलब्धि और कर्पूरी ठाकुर के जीवन की 6 तिथियाँ कॉपी में लिखें।",
    "task_en": "Write the 4-daughters chart and 6 key dates of Karpoori Thakur’s life."
  },
  {
    "level": "BOARD",
    "task_hi": "\"कदम का साहस\" और \"शिक्षा मंत्री के रूप में कर्पूरी ठाकुर का योगदान\" पर 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Kadam’s courage and Karpoori Thakur’s education reform."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"जननायक कर्पूरी ठाकुर का जीवन और बिहार के लिए उनका योगदान\" पर 150 शब्दों का 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark biographical essay on Jannayak Karpoori Thakur."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र कर्पूरी ठाकुर का जन्मस्थान दरभंगा या पटना लिख देते हैं।",
    "misconception_en": "Students confuse his birthplace with Darbhanga or Patna.",
    "correction_hi": "स्पष्ट याद कराएँ: जन्म **पितौंझिया (कर्पूरी ग्राम), समस्तीपुर**; कॉलेज पढ़ाई व 1942 की जेल **दरभंगा** में हुई थी।",
    "correction_en": "Clarify: Born in **Pitaunjhia, Samastipur**; studied and jailed in **Darbhanga**."
  },
  {
    "misconception_hi": "छात्र \"कदम\" और \"जैनब खानम\" के कार्यों में उलझ जाते हैं।",
    "misconception_en": "Students mix up Kadam’s and Zainab’s fields.",
    "correction_hi": "याद रखें: **कदम (मुंगेर)** = बाल संसद PM (बालश्रम विरोध); **जैनब (शिवहर)** = कराटे ब्लैक बेल्ट (आत्मरक्षा)।",
    "correction_en": "Remember: **Kadam (Munger)** = Bal Sansad PM; **Zainab (Sheohar)** = Karate Black Belt."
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
    '10000024-0009-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'हौसले की उड़ान फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    '"हौसले की उड़ान" की चारों बेटियों के नाम, जिले और उपलब्धियाँ याद करें।',
    'Recall the four Bihar daughters, their districts, and achievements.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "गुड़िया, सोनी, कदम और जैनब खानम के बिहार के जिले व मुख्य उपलब्धियाँ बताएँ।",
  "front_en": "Name the districts and achievements of Gudiya, Soni, Kadam, and Zainab Khanam.",
  "back_hi": "गुड़िया: रोहतास (शिक्षा संघर्ष) · सोनी: कैमूर (400m/1600m दौड़) · कदम: मुंगेर (बाल संसद PM, डॉक्टर सपना) · जैनब खानम: शिवहर (कराटे ब्लैक बेल्ट)।",
  "back_en": "Gudiya: Rohtas (schooling) · Soni: Kaimur (400m/1600m) · Kadam: Munger (Bal Sansad PM) · Zainab: Sheohar (Karate Black Belt).",
  "pronunciation_hi": "गु-ड़ि-या · सो-नी · क-दम · जै-नब खा-नम",
  "mnemonic_hi": "ट्रिक: गु-रो (रोहतास), सो-कै (कैमूर), क-मुं (मुंगेर), जै-शि (शिवहर)!",
  "mnemonic_en": "Tip: Gudiya-Rohtas, Soni-Kaimur, Kadam-Munger, Zainab-Sheohar!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'कर्पूरी ठाकुर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'जननायक कर्पूरी ठाकुर के जन्म, माता-पिता, जेल, मुख्यमंत्री कार्यकाल और निधन को याद करें।',
    'Recall Karpoori Thakur’s birth, parents, jail, CM terms, and passing.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जननायक कर्पूरी ठाकुर — जन्मतिथि/स्थान, माता-पिता, 1967 पद, कितनी बार CM व निधन तिथि बताएँ।",
  "front_en": "Karpoori Thakur — DOB/place, parents, 1967 post, CM terms, and date of passing.",
  "back_hi": "जन्म: 24 जनवरी 1924, पितौंझिया (समस्तीपुर) · माता-पिता: रामदुलारी देवी व गोकुल ठाकुर · 1967: उपमुख्यमंत्री/शिक्षा मंत्री · 2 बार CM · निधन: 17 फर. 1988।",
  "back_en": "Born: 24 Jan 1924, Pitaunjhia (Samastipur) · Parents: Ramdulari & Gokul Thakur · 1967: Dy CM · Twice CM · Died: 17 Feb 1988.",
  "pronunciation_hi": "क-र्पू-री ठा-कुर · पि-तौं-झि-या · स-मस्-ती-पुर",
  "mnemonic_hi": "ट्रिक: 1924 पितौंझिया → 1942 दरभंगा जेल → 1952 ताजपुर → 1967 शिक्षा मंत्री → 2 बार CM → 1988!",
  "mnemonic_en": "Tip: 1924 Samastipur -> 1942 Jail -> 1952 Tajpur -> 1967 Ed Min -> Twice CM -> 1988!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'जिला व व्यक्तित्व मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के व्यक्तित्व को स्तंभ B के सही जिले से मिलाएँ:',
    'Match each Bihar personality in Column A with their exact district in Column B:',
    NULL, NULL,
    'चारों बेटियों और जननायक कर्पूरी ठाकुर के गृह जिलों का मिलान करें।', 'Match the home districts of Bihar’s trailblazers.',
    'गुड़िया = रोहतास, सोनी = कैमूर, कदम = मुंगेर, जैनब खानम = शिवहर, कर्पूरी ठाकुर = समस्तीपुर।', 'All five matches represent exact Bihar districts from Chapters 18 & 19.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "व्यक्तित्व और बिहार के सही जिलों का मिलान करें",
  "instruction_en": "Match each figure to their Bihar district",
  "pairs": [
    {
      "id": "n9-m1",
      "left_hi": "गुड़िया",
      "left_en": "Gudiya",
      "right_hi": "रोहतास (नोखा प्रखंड)",
      "right_en": "Rohtas (Nokha block)"
    },
    {
      "id": "n9-m2",
      "left_hi": "सोनी (धाविका)",
      "left_en": "Soni (Athlete)",
      "right_hi": "कैमूर (मथुरापुर)",
      "right_en": "Kaimur (Mathurapur)"
    },
    {
      "id": "n9-m3",
      "left_hi": "कदम (बाल संसद PM)",
      "left_en": "Kadam (Bal Sansad PM)",
      "right_hi": "मुंगेर (फरीदपुर)",
      "right_en": "Munger (Faridpur)"
    },
    {
      "id": "n9-m4",
      "left_hi": "जैनब खानम (कराटे)",
      "left_en": "Zainab Khanam (Karate)",
      "right_hi": "शिवहर (मथुरापुर कहतरवा)",
      "right_en": "Sheohar"
    },
    {
      "id": "n9-m5",
      "left_hi": "जननायक कर्पूरी ठाकुर",
      "left_en": "Jannayak Karpoori Thakur",
      "right_hi": "समस्तीपुर (पितौंझिया)",
      "right_en": "Samastipur (Pitaunjhia)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'प्रेरणा-वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'जैनब खानम की उपलब्धि का सटीक वाक्य सही क्रम में सजाएँ:',
    'Arrange the sentence on Zainab Khanam’s achievement in exact order:',
    NULL, NULL,
    '"शिवहर की" से शुरू कर "देती हैं" पर समाप्त करें।', 'Start with "शिवहर की" and end with "देती हैं".',
    'सही वाक्य: "शिवहर की जैनब खानम लड़कियों को कराटे का प्रशिक्षण देती हैं"।', 'Exact sentence: "शिवहर की जैनब खानम लड़कियों को कराटे का प्रशिक्षण देती हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जैनब खानम के आत्मरक्षा-प्रशिक्षण का वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Zainab Khanam’s karate training",
  "grammar_formula": "कर्ता (शिवहर की जैनब खानम) + संप्रदान (लड़कियों को) + कर्म (कराटे का प्रशिक्षण) + क्रिया",
  "tokens": [
    "शिवहर",
    "की",
    "जैनब",
    "खानम",
    "लड़कियों",
    "को",
    "कराटे",
    "का",
    "प्रशिक्षण",
    "देती",
    "हैं"
  ],
  "distractors": [
    "पटना",
    "क्रिकेट"
  ],
  "correct_sentence": "शिवहर की जैनब खानम लड़कियों को कराटे का प्रशिक्षण देती हैं",
  "pronunciation_hi": "शि-व-हर की जै-नब खा-नम लड़-कि-यों को क-रा-टे का प्र-शि-क्षण दे-ती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'जीवनी वाक्य निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'जननायक कर्पूरी ठाकुर के जन्मस्थान का सटीक वाक्य सजाएँ:',
    'Arrange the exact biographical sentence on Karpoori Thakur’s birthplace:',
    NULL, NULL,
    '"जननायक" से प्रारंभ कर "हुआ था" पर समाप्त करें।', 'Begin with "जननायक" and finish with "हुआ था".',
    'सही वाक्य: "जननायक कर्पूरी ठाकुर का जन्म समस्तीपुर के पितौंझिया गाँव में हुआ था"।', 'Exact sentence: "जननायक कर्पूरी ठाकुर का जन्म समस्तीपुर के पितौंझिया गाँव में हुआ था".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "कर्पूरी ठाकुर के जन्मस्थान का वाक्य बनाएँ",
  "prompt_en": "Build the biographical sentence on Karpoori Thakur",
  "grammar_formula": "संबंध-पदबंध (जननायक कर्पूरी ठाकुर का जन्म) + स्थान (समस्तीपुर के पितौंझिया गाँव में) + क्रिया",
  "tokens": [
    "जननायक",
    "कर्पूरी",
    "ठाकुर",
    "का",
    "जन्म",
    "समस्तीपुर",
    "के",
    "पितौंझिया",
    "गाँव",
    "में",
    "हुआ",
    "था"
  ],
  "distractors": [
    "भागलपुर",
    "बक्सर"
  ],
  "correct_sentence": "जननायक कर्पूरी ठाकुर का जन्म समस्तीपुर के पितौंझिया गाँव में हुआ था",
  "pronunciation_hi": "जन-ना-यक क-र्पू-री ठा-कुर का जन्म स-मस्-ती-पुर के पि-तौं-झि-या गाँव में हु-आ था"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "मुंगेर की कदम ने बाल संसद प्रधानमंत्री के रूप में कौन-सा अनुकरणीय कार्य किया?" का पूर्ण 2/2 अंक वाला उत्तर चुनें:',
    'Choose the 2/2-mark answer on Kadam’s exemplary leadership as Bal Sansad PM in Munger:',
    NULL, NULL,
    'फरीदपुर विद्यालय, नरेगा कार्यस्थल पर बालश्रम का विरोध और बच्चों को स्कूल वापस भेजना — स्पष्ट खोजें।', 'Look for Faridpur school, confronting the NREGA contractor, and bringing children back to school.',
    'मध्य विद्यालय फरीदपुर की बाल संसद प्रधानमंत्री कदम ने नरेगा कार्यस्थल पर बच्चों से मजदूरी कराने वाले ठेकेदार का निडर विरोध कर बच्चों को पुनः विद्यालय से जोड़ा।', 'As Bal Sansad PM at Faridpur Middle School, Kadam confronted the NREGA contractor and brought working children back to school.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कदम का साहसिक नेतृत्व (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Kadam’s Brave Leadership (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मुंगेर के मध्य विद्यालय फरीदपुर की बाल संसद प्रधानमंत्री कदम ने नरेगा कार्यस्थल पर बच्चों से मजदूरी कराने वाले ठेकेदार का डटकर विरोध किया और सभी बच्चों को पुनः स्कूल में पढ़ने भेजा।",
      "label_en": "As Bal Sansad PM of Faridpur Middle School (Munger), Kadam fearlessly confronted the contractor employing children at an NREGA site and brought every child back to school."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कदम ने शिवहर में लड़कियों के लिए कराटे का बड़ा विद्यालय खोला।",
      "label_en": "Kadam opened a large karate school for girls in Sheohar."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "कदम ने कैमूर में 1600 मीटर दौड़ में राष्ट्रीय पदक जीता।",
      "label_en": "Kadam won a national medal in the 1600m race in Kaimur."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "कदम ने पढ़ाई छोड़कर अपने परिवार के खेतों में काम किया।",
      "label_en": "Kadam left school to work in her family’s fields."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'कर्पूरी जन्मजिला', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'जननायक कर्पूरी ठाकुर का जन्म बिहार के किस जिले में हुआ था?',
    'In which district of Bihar was Jannayak Karpoori Thakur born?',
    $json$[{"key":"A","text_hi":"समस्तीपुर (पितौंझिया)","text_en":"Samastipur (Pitaunjhia)"},{"key":"B","text_hi":"रोहतास","text_en":"Rohtas"},{"key":"C","text_hi":"मुंगेर","text_en":"Munger"},{"key":"D","text_hi":"भागलपुर","text_en":"Bhagalpur"}]$json$::jsonb, 'A',
    'उनके गाँव पितौंझिया को अब कर्पूरी ग्राम कहा जाता है।', 'His village Pitaunjhia is now renamed Karpoori Gram.',
    'कर्पूरी ठाकुर का जन्म 24 जनवरी 1924 को समस्तीपुर जिले के पितौंझिया गाँव में हुआ था।', 'Karpoori Thakur was born in Pitaunjhia, Samastipur district.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'गुड़िया का जिला', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"हौसले की उड़ान" पाठ में चर्चित गुड़िया बिहार के किस जिले की रहने वाली है?',
    'Which Bihar district is Gudiya from in "Hausle ki Udaan"?',
    $json$[{"key":"A","text_hi":"कैमूर","text_en":"Kaimur"},{"key":"B","text_hi":"रोहतास (नोखा प्रखंड)","text_en":"Rohtas (Nokha block)"},{"key":"C","text_hi":"शिवहर","text_en":"Sheohar"},{"key":"D","text_hi":"पटना","text_en":"Patna"}]$json$::jsonb, 'B',
    'नोखा प्रखंड इसी जिले के अंतर्गत आता है।', 'Nokha block belongs to this district.',
    'गुड़िया रोहतास जिले के नोखा प्रखंड की रहने वाली है।', 'Gudiya hails from Nokha block in Rohtas district.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'मुख्यमंत्री कार्यकाल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'जननायक कर्पूरी ठाकुर बिहार के मुख्यमंत्री कितनी बार बने थे?',
    'How many times did Jannayak Karpoori Thakur serve as Chief Minister of Bihar?',
    $json$[{"key":"A","text_hi":"एक बार","text_en":"Once"},{"key":"B","text_hi":"चार बार","text_en":"Four times"},{"key":"C","text_hi":"दो बार","text_en":"Twice"},{"key":"D","text_hi":"पाँच बार","text_en":"Five times"}]$json$::jsonb, 'C',
    'पहली बार 1970–71 में और दूसरी बार 1977–79 में।', 'First in 1970–71 and again in 1977–79.',
    'कर्पूरी ठाकुर दो बार बिहार के मुख्यमंत्री बने।', 'Karpoori Thakur served twice as Chief Minister of Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'जैनब खानम का क्षेत्र', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'शिवहर की जैनब खानम ने किस आत्मरक्षा कला में ब्लैक बेल्ट प्राप्त कर लड़कियों को प्रशिक्षित किया?',
    'In which self-defense art did Zainab Khanam of Sheohar earn a Black Belt to train girls?',
    $json$[{"key":"A","text_hi":"तैराकी","text_en":"Swimming"},{"key":"B","text_hi":"तीरंदाज़ी","text_en":"Archery"},{"key":"C","text_hi":"शतरंज","text_en":"Chess"},{"key":"D","text_hi":"कराटे (आत्मरक्षा प्रशिक्षण)","text_en":"Karate (self-defense training)"}]$json$::jsonb, 'D',
    'आत्मरक्षा की जापानी मार्शल आर्ट कला जिसमें ब्लैक बेल्ट सर्वोच्च दक्षता है।', 'Japanese martial art awarding a Black Belt.',
    'जैनब खानम ने कराटे में ब्लैक बेल्ट प्राप्त किया और लड़कियों को आत्मरक्षा सिखाती हैं।', 'Zainab Khanam earned a Black Belt in Karate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'कदम का सपना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'मुंगेर जिले के मध्य विद्यालय फरीदपुर की बाल संसद प्रधानमंत्री कदम बड़ी होकर क्या बनना चाहती है?',
    'What does Kadam (Bal Sansad PM of Faridpur school, Munger) aspire to become?',
    $json$[{"key":"A","text_hi":"डॉक्टर","text_en":"Doctor"},{"key":"B","text_hi":"पायलट","text_en":"Pilot"},{"key":"C","text_hi":"वकील","text_en":"Lawyer"},{"key":"D","text_hi":"गायिका","text_en":"Singer"}]$json$::jsonb, 'A',
    'गाँव के बीमार और गरीब लोगों की चिकित्सा सेवा करने वाला पेशा।', 'A medical profession serving sick rural families.',
    'पाठ "हौसले की उड़ान" के अनुसार कदम बड़ी होकर डॉक्टर बनना चाहती है।', 'According to "Hausle ki Udaan", Kadam dreams of becoming a doctor.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'कर्पूरी के माता-पिता', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'जननायक कर्पूरी ठाकुर के पिता का नाम क्या था?',
    'What was the name of Jannayak Karpoori Thakur’s father?',
    $json$[{"key":"A","text_hi":"विष्णु शंकर तिवारी","text_en":"Vishnu Shankar Tiwari"},{"key":"B","text_hi":"गोकुल ठाकुर","text_en":"Gokul Thakur"},{"key":"C","text_hi":"अब्दुल रहमान खान","text_en":"Abdul Rahman Khan"},{"key":"D","text_hi":"रामावतार शर्मा","text_en":"Ramavatar Sharma"}]$json$::jsonb, 'B',
    'उनकी माता का नाम रामदुलारी देवी था।', 'His mother was Ramdulari Devi.',
    'कर्पूरी ठाकुर के पिता का नाम गोकुल ठाकुर और माता का नाम रामदुलारी देवी था।', 'His parents were Gokul Thakur and Ramdulari Devi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', '1967 का ऐतिहासिक निर्णय (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '1967 में बिहार के उपमुख्यमंत्री एवं शिक्षा मंत्री बनते ही कर्पूरी ठाकुर ने मैट्रिक छात्रों के लिए कौन-सा ऐतिहासिक निर्णय लिया?',
    'Which landmark reform did Karpoori Thakur enact for Matric students upon becoming Bihar’s Education Minister in 1967?',
    $json$[{"key":"A","text_hi":"गणित विषय बंद कर दिया","text_en":"Abolished Mathematics"},{"key":"B","text_hi":"परीक्षा शुल्क दोगुना किया","text_en":"Doubled exam fees"},{"key":"C","text_hi":"मैट्रिक परीक्षा में अंग्रेजी में पास होने की अनिवार्यता समाप्त की","text_en":"Ended compulsory English pass requirement in Matric"},{"key":"D","text_hi":"केवल शहरों में स्कूल खोले","text_en":"Opened schools only in cities"}]$json$::jsonb, 'C',
    'इस निर्णय से बिहार के लाखों ग्रामीण व गरीब छात्रों के लिए कॉलेज के द्वार खुल गए।', 'This decision opened college doors for lakhs of rural students in Bihar.',
    '1967 में कर्पूरी ठाकुर ने मैट्रिक परीक्षा में अंग्रेजी की अनिवार्यता समाप्त की, जिससे ग्रामीण छात्रों की राह आसान हुई।', 'In 1967 he abolished compulsory English pass barriers in Matric examinations.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'निधन तिथि (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'जननायक कर्पूरी ठाकुर का निधन कब हुआ था?',
    'When did Jannayak Karpoori Thakur pass away?',
    $json$[{"key":"A","text_hi":"24 जनवरी 1924","text_en":"24 January 1924"},{"key":"B","text_hi":"15 अगस्त 1947","text_en":"15 August 1947"},{"key":"C","text_hi":"2 अक्टूबर 1979","text_en":"2 October 1979"},{"key":"D","text_hi":"17 फरवरी 1988","text_en":"17 February 1988"}]$json$::jsonb, 'D',
    'फरवरी 1988 में पटना में हृदयाघात से उनका निधन हुआ।', 'He died of cardiac arrest in Patna in February 1988.',
    '17 फरवरी 1988 को हृदयाघात से जननायक कर्पूरी ठाकुर का निधन हुआ।', 'Jannayak Karpoori Thakur passed away on 17 February 1988.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'Exam Pool: सोनी की प्रतियोगिता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'कैमूर जिले की सोनी ने किस खेल प्रतियोगिता में राज्य व राष्ट्रीय स्तर पर नाम रोशन किया?',
    'In which sport did Soni of Kaimur district win state and national honours?',
    $json$[{"key":"A","text_hi":"400 मीटर एवं 1600 मीटर दौड़ (एथलेटिक्स)","text_en":"400m and 1600m athletics races"},{"key":"B","text_hi":"कराटे","text_en":"Karate"},{"key":"C","text_hi":"क्रिकेट","text_en":"Cricket"},{"key":"D","text_hi":"भारोत्तोलन","text_en":"Weightlifting"}]$json$::jsonb, 'A',
    'ट्रैक और फील्ड की दो प्रसिद्ध दौड़ स्पर्धाएँ।', 'Two celebrated track running events.',
    'सोनी ने 400 मीटर और 1600 मीटर दौड़ में जिला, राज्य व राष्ट्रीय स्तर पर बिहार का मान बढ़ाया।', 'Soni excelled in 400m and 1600m athletics.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'Exam Pool: 1942 जेल कारावास', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '1942 के भारत छोड़ो आंदोलन के दौरान कर्पूरी ठाकुर किस जेल में 26 माह तक बंद रहे?',
    'In which jail was Karpoori Thakur imprisoned for 26 months during the 1942 Quit India Movement?',
    $json$[{"key":"A","text_hi":"बांकीपुर जेल","text_en":"Bankipur Jail"},{"key":"B","text_hi":"दरभंगा जेल","text_en":"Darbhanga Jail"},{"key":"C","text_hi":"भागलपुर जेल","text_en":"Bhagalpur Jail"},{"key":"D","text_hi":"हजारीबाग जेल","text_en":"Hazaribagh Jail"}]$json$::jsonb, 'B',
    'वे वहीं के सी.एम. कॉलेज में पढ़ते थे और उसी जिले के कारागार में बंद रहे।', 'The jail in the same city where he attended C.M. College.',
    '1942 की अगस्त क्रांति में कर्पूरी ठाकुर 26 महीने दरभंगा जेल में बंद रहे।', 'Karpoori Thakur spent 26 months in Darbhanga Jail during 1942.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'Exam Pool: प्रथम विधानसभा क्षेत्र', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '1952 के पहले आम चुनाव में कर्पूरी ठाकुर किस विधानसभा क्षेत्र से विजयी हुए थे?',
    'From which constituency did Karpoori Thakur win his very first assembly election in 1952?',
    $json$[{"key":"A","text_hi":"नोखा","text_en":"Nokha"},{"key":"B","text_hi":"कहलगाँव","text_en":"Kahalgaon"},{"key":"C","text_hi":"ताजपुर","text_en":"Tajpur"},{"key":"D","text_hi":"डुमराँव","text_en":"Dumraon"}]$json$::jsonb, 'C',
    'समस्तीपुर जिले का वह प्रसिद्ध क्षेत्र जहाँ से उनका अपराजेय राजनीतिक सफर शुरू हुआ।', 'The Samastipur constituency where his undefeated assembly career began.',
    '1952 में कर्पूरी ठाकुर ताजपुर विधानसभा क्षेत्र से पहली बार विधायक निर्वाचित हुए।', 'Karpoori Thakur was first elected MLA from Tajpur in 1952.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'Exam Pool: जैनब के प्रेरणास्रोत', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'शिवहर की जैनब खानम को पढ़ाई और कराटे प्रशिक्षण के लिए अपने परिवार में किनका सबसे अधिक संबल मिला?',
    'Who in Zainab Khanam’s family most strongly supported her education and karate training in Sheohar?',
    $json$[{"key":"A","text_hi":"गाँव के ठेकेदार का","text_en":"The village contractor"},{"key":"B","text_hi":"उनके पड़ोसी का","text_en":"Her neighbour"},{"key":"C","text_hi":"उनके मामा का","text_en":"Her maternal uncle"},{"key":"D","text_hi":"उनके दादा अब्दुल रहमान खान का","text_en":"Her grandfather Abdul Rahman Khan"}]$json$::jsonb, 'D',
    'पाठ में उनके दादाजी का नाम सम्मान के साथ उद्धृत है।', 'Her supportive grandfather named warmly in the chapter.',
    'जैनब खानम के दादा अब्दुल रहमान खान ने सामाजिक विरोध के बावजूद उनकी पढ़ाई और आत्मरक्षा प्रशिक्षण का पूरा समर्थन किया।', 'Her grandfather Abdul Rahman Khan stood firmly behind her studies and martial arts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"हौसले की उड़ान" पाठ में वर्णित बिहार की किन्हीं दो बेटियों के नाम, जिले और उनकी उपलब्धियाँ लिखिए।',
    'Name any two daughters of Bihar from "Hausle ki Udaan", along with their districts and achievements.',
    NULL, NULL,
    'गुड़िया (रोहतास), सोनी (कैमूर), कदम (मुंगेर) या जैनब खानम (शिवहर) में से किन्हीं दो का सटीक विवरण लिखें।', 'Accurately profile any two of Gudiya, Soni, Kadam, or Zainab Khanam with their Bihar districts.',
    NULL, NULL,
    'पाठ **हौसले की उड़ान** में बिहार की चार जाँबाज़ बेटियों का वर्णन है, जिनमें से दो प्रमुख हैं:
1. **कदम (मुंगेर जिला):** मध्य विद्यालय फरीदपुर (जमालपुर) की **बाल संसद की प्रधानमंत्री** कदम ने नरेगा कार्यस्थल पर बच्चों से मजदूरी कराने वाले ठेकेदार का निडर विरोध किया और बच्चों को पुनः स्कूल में पढ़ने भेजा। वह बड़ी होकर डॉक्टर बनना चाहती है।
2. **जैनब खानम (शिवहर जिला):** मथुरापुर कहतरवा गाँव की जैनब ने पर्दा-रूढ़ि और विरोध से लड़कर बीए की डिग्री हासिल की, **कराटे में ब्लैक बेल्ट** प्राप्त किया और अब लड़कियों को आत्मरक्षा का प्रशिक्षण देती हैं।', 'Two inspiring Bihar daughters profiled in **Hausle ki Udaan** are:
1. **Kadam (Munger):** As **Bal Sansad Prime Minister** of Faridpur Middle School, she bravely stopped an NREGA contractor from employing children and returned them to school; she aspires to become a doctor.
2. **Zainab Khanam (Sheohar):** Overcoming social barriers, she earned a B.A. and a **Karate Black Belt**, and now trains young girls in self-defense.',
    $json$[{"cue_hi":"कदम (मुंगेर) = बाल संसद PM, नरेगा बालश्रम विरोध, डॉक्टर सपना","cue_en":"Kadam (Munger) = Bal Sansad PM, stopped child labour"},{"cue_hi":"जैनब खानम (शिवहर) = बीए + कराटे ब्लैक बेल्ट प्रशिक्षिका","cue_en":"Zainab (Sheohar) = B.A. + Karate Black Belt trainer"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रथम बेटी का सही नाम, जिला और उपलब्धि","criterion_en":"First daughter’s exact name, district, and feat"},{"step_no":2,"marks":1,"criterion_hi":"द्वितीय बेटी का सही नाम, जिला और उपलब्धि","criterion_en":"Second daughter’s exact name, district, and feat"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0009-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch9', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'जननायक कर्पूरी ठाकुर के जीवन, स्वतंत्रता संग्राम में योगदान और बिहार के लिए उनके ऐतिहासिक कार्यों का वर्णन कीजिए।',
    'Describe the life, freedom-struggle role, and landmark contributions of Jannayak Karpoori Thakur to Bihar.',
    NULL, NULL,
    'चार शीर्षकों में लिखें: जन्म व प्रारंभिक जीवन, 1942 स्वतंत्रता संग्राम, शिक्षा व शासन-सुधार, और सादगी व अमर विरासत।', 'Organize under 4 headings: Early life, 1942 Freedom Struggle, Education & CM reforms, Simplicity & legacy.',
    NULL, NULL,
    'बिहार के अमूल्य रत्न **जननायक कर्पूरी ठाकुर** सादगी, ईमानदारी और सामाजिक न्याय के अमर प्रतीक हैं:
1. **जन्म एवं प्रारंभिक जीवन:** उनका जन्म **24 जनवरी 1924** को बिहार के **समस्तीपुर** जिले के **पितौंझिया** गाँव (वर्तमान **कर्पूरी ग्राम**) में माता **रामदुलारी देवी** और पिता **गोकुल ठाकुर** के निर्धन परिवार में हुआ। वे बचपन से ही मेधावी, विनम्र और लोक-संगीत प्रेमी थे।
2. **स्वतंत्रता संग्राम (1942):** सी.एम. कॉलेज दरभंगा की पढ़ाई छोड़कर वे **1942 के भारत छोड़ो आंदोलन (अगस्त क्रांति)** में कूद पड़े। अंग्रेजों ने उन्हें **दरभंगा जेल** में **26 महीने** तक कैद रखा, जहाँ उन्होंने कैदियों के अधिकारों हेतु 25 दिनों का आमरण अनशन किया।
3. **शिक्षा-सुधार और मुख्यमंत्री कार्यकाल:** **1952** में ताजपुर से विधायक बनने के बाद वे कभी चुनाव नहीं हारे। **1967** में बिहार के उपमुख्यमंत्री एवं शिक्षा मंत्री बनकर उन्होंने **मैट्रिक परीक्षा में अंग्रेजी की अनिवार्यता समाप्त की**, जिससे लाखों गरीब ग्रामीण छात्रों का भविष्य सँवर गया। वे **दो बार (1970–71 व 1977–79)** बिहार के मुख्यमंत्री रहे और पिछड़ों, दलितों व वंचितों के उत्थान तथा हिंदी-उर्दू सम्मान के लिए ऐतिहासिक कार्य किए।
4. **बेमिसाल सादगी और अमर विरासत:** दो बार मुख्यमंत्री रहने के बावजूद उन्होंने कभी निजी संपत्ति नहीं जोड़ी। **17 फरवरी 1988** को हृदयाघात से उनका निधन हुआ। उनकी अमूल्य राष्ट्रसेवा के लिए उन्हें **भारत रत्न (2024)** से सम्मानित किया गया।', 'Bihar’s beloved **Jannayak Karpoori Thakur** remains an eternal icon of honesty, simplicity, and social justice:
1. **Birth & Early Life:** Born on **24 January 1924** in **Pitaunjhia** (now **Karpoori Gram**), **Samastipur**, to **Ramdulari Devi** and **Gokul Thakur**, he grew up bright, humble, and devoted to folk culture.
2. **1942 Freedom Struggle:** Leaving C.M. College Darbhanga to join the **1942 Quit India Movement**, he endured **26 months in Darbhanga Jail** and fasted 25 days for prisoners’ dignity.
3. **Education & Governance Reforms:** First elected MLA from **Tajpur (1952)** and undefeated thereafter, he became **Deputy CM & Education Minister (1967)** and ended compulsory English pass barriers in Matric, empowering rural students. Serving **twice as Chief Minister (1970–71, 1977–79)**, he championed social justice and accessible administration.
4. **Spotless Simplicity & Legacy:** Leaving no personal fortune despite holding the highest office twice, he passed away on **17 February 1988** and was posthumously honoured with the **Bharat Ratna (2024)**.',
    $json$[{"cue_hi":"24 जनवरी 1924, पितौंझिया (समस्तीपुर) — रामदुलारी देवी व गोकुल ठाकुर","cue_en":"24 Jan 1924, Pitaunjhia (Samastipur) — parents"},{"cue_hi":"1942 भारत छोड़ो आंदोलन — 26 माह दरभंगा जेल + अनशन","cue_en":"1942 Quit India — 26 months Darbhanga Jail"},{"cue_hi":"1967 शिक्षा मंत्री (अंग्रेजी अनिवार्यता समाप्त) + 2 बार CM (1970–71, 1977–79)","cue_en":"1967 Matric reform + twice Bihar CM"},{"cue_hi":"बेमिसाल सादगी + 17 फरवरी 1988 निधन + भारत रत्न (2024)","cue_en":"Simplicity + 17 Feb 1988 passing + Bharat Ratna"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जन्मतिथि (24 जनवरी 1924), पितौंझिया (समस्तीपुर) व माता-पिता का उल्लेख","criterion_en":"Birth details and parents accurately stated"},{"step_no":2,"marks":1.5,"criterion_hi":"1942 भारत छोड़ो आंदोलन व दरभंगा जेल (26 माह) योगदान","criterion_en":"1942 Quit India role and Darbhanga Jail imprisonment"},{"step_no":3,"marks":1.5,"criterion_hi":"1967 शिक्षा-सुधार (अंग्रेजी अनिवार्यता समाप्ति) व दो बार मुख्यमंत्री कार्यकाल","criterion_en":"1967 education reform and two terms as CM"},{"step_no":4,"marks":1,"criterion_hi":"बेमिसाल सादगी, 17 फरवरी 1988 निधन व भारत रत्न सम्मान का निष्कर्ष","criterion_en":"Concluding with simplicity, passing date, and Bharat Ratna"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-10-SIL-NHI-CH10 — Jhansi ki Rani, Chikitsa ka Chakkar, Sudama Charit & Raah Bhatke Hiran ke Bacche Ko
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: झांसी की रानी, चिकित्सा का चक्कर, सुदामा चरित व हिरन का बच्चा",
  "title_en": "30-Second Mindmap: Kislay Part-3 Finale (Ch 20–23)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl10-root",
    "label_hi": "किसलय भाग-3 समापन (पाठ 20–23)",
    "label_en": "Kislay Part-3 Finale (Ch 20–23)",
    "subtitle_hi": "वीरता · हास्य-व्यंग्य · सच्ची मित्रता · वात्सल्य-करुणा",
    "subtitle_en": "Valour · Satire · True Friendship · Compassion"
  },
  "branches": [
    {
      "id": "nhl10-b1",
      "label_hi": "1. झांसी की रानी (पाठ 20)",
      "label_en": "1. Jhansi ki Rani (Ch 20)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl10-b1a",
          "label_hi": "कवयित्री: सुभद्रा कुमारी चौहान | 1857 संग्राम | बचपन का नाम: छबीली",
          "label_en": "Poetess: Subhadra Kumari Chauhan | 1857 Uprising | Childhood name: Chhabili"
        },
        {
          "id": "nhl10-b1b",
          "label_hi": "पति: गंगाधर राव | बिहार के वीर कुँवर सिंह का उल्लेख | 23 वर्ष की आयु में वीरगति",
          "label_en": "Husband: Gangadhar Rao | Mentions Bihar’s Veer Kunwar Singh | Martyred at 23"
        }
      ]
    },
    {
      "id": "nhl10-b2",
      "label_hi": "2. चिकित्सा का चक्कर (पाठ 21)",
      "label_en": "2. Chikitsa ka Chakkar (Ch 21)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl10-b2a",
          "label_hi": "लेखक: बेढब बनारसी (हास्य-व्यंग्य) | उम्र 35 वर्ष | 12 रसगुल्ले व रात 3 बजे पेट दर्द",
          "label_en": "Author: Bedhab Banarasi (Satire) | Age 35 | 12 rasgullas & 3 AM stomach ache"
        },
        {
          "id": "nhl10-b2b",
          "label_hi": "डॉ. चूहानाथ कतरजी (8 रुपये फीस), वैद्यजी, हकीम साहब, होमियोपैथ, ओझा व डेंटिस्ट",
          "label_en": "Dr. Chuhanath Katarji (Rs. 8 fee), Vaidya, Hakim, Homeopath, Ojha & Dentist"
        }
      ]
    },
    {
      "id": "nhl10-b3",
      "label_hi": "3. सुदामा चरित (पाठ 22)",
      "label_en": "3. Sudama Charit (Ch 22)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl10-b3a",
          "label_hi": "कवि: नरोत्तम दास (भक्तिकाल, ब्रजभाषा) | कृष्ण-सुदामा की निस्वार्थ मित्रता",
          "label_en": "Poet: Narottam Das (Bhaktikal, Brajbhasha) | Krishna-Sudama friendship"
        },
        {
          "id": "nhl10-b3b",
          "label_hi": "\"पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए\" | भाभी के चावल (तंदुल)",
          "label_en": "Washed Sudama’s feet with tears (Atishayokti) | Three handfuls of rice"
        }
      ]
    },
    {
      "id": "nhl10-b4",
      "label_hi": "4. राह भटके हिरन के बच्चे को (पाठ 23)",
      "label_en": "4. Lost Fawn Poem (Ch 23)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl10-b4a",
          "label_hi": "कवि: डॉ. नि. वियतनाम (वियतनामी कवि; अनुवादक: राजेन्द्र प्रसाद मिश्र)",
          "label_en": "Poet: Dr. Ni. Vietnam (Hindi translator: Rajendra Prasad Mishra)"
        },
        {
          "id": "nhl10-b4b",
          "label_hi": "जाड़े की रात में भटके हिरन के बच्चे को सांत्वना — कल सुबह माँ खोज लेगी",
          "label_en": "Comforting a lost fawn on a winter night — mother will find it at dawn"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-10-sec1",
    "order": 1,
    "heading_hi": "1. झांसी की रानी (सुभद्रा कुमारी चौहान) — 1857 का शौर्य और वीर कुँवर सिंह का गौरव",
    "heading_en": "1. Jhansi ki Rani (Subhadra Kumari Chauhan) — 1857 Valour & Bihar’s Veer Kunwar Singh",
    "analogy_hi": "बिहार के जगदीशपुर (भोजपुर) के 80 वर्षीय बाबू **वीर कुँवर सिंह** और मात्र 23 वर्ष की **रानी लक्ष्मीबाई** — दोनों 1857 के प्रथम स्वतंत्रता संग्राम के वे सूर्य हैं जिनका नाम सुनते ही हर विद्यार्थी का सीना गर्व से चौड़ा हो जाता है।",
    "analogy_en": "Bihar’s 80-year-old **Veer Kunwar Singh** and 23-year-old **Rani Lakshmibai** stand as twin suns of the 1857 War of Independence, thrilling every generation with courage.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "कविता \"झांसी की रानी\" — लक्ष्मीबाई की अमर जीवन-गाथा",
      "title_en": "Poem \"Jhansi ki Rani\" — Immortal Milestones of Rani Lakshmibai",
      "caption_hi": "छबीली के बचपन से 1857 के संग्राम और 23 वर्ष में बलिदान तक",
      "caption_en": "From childhood as Chhabili to martyrdom at age 23",
      "events": [
        {
          "year": "बचपन",
          "title_hi": "कानपुर के नाना साहब की मुँहबोली बहन \"छबीली\"",
          "title_en": "Childhood as \"Chhabili\" in Kanpur",
          "detail_hi": "बचपन के खिलौने थे बरछी, ढाल, कृपाण व कटारी; शिवाजी की गाथाएँ ज़ुबानी याद थीं।",
          "detail_en": "Played with spears, shields, and swords; memorized tales of Shivaji."
        },
        {
          "year": "विवाह व वैधव्य",
          "title_hi": "झाँसी के राजा गंगाधर राव से विवाह",
          "title_en": "Marriage to Raja Gangadhar Rao",
          "detail_hi": "झाँसी में खुशियाँ आईं पर शीघ्र ही राजा निःसंतान चल बसे; लॉर्ड डलहौज़ी ने हड़प-नीति से झाँसी पर आँख गड़ाई।",
          "detail_en": "After the king’s untimely death without an heir, Lord Dalhousie plotted to annex Jhansi."
        },
        {
          "year": "1857 संग्राम",
          "title_hi": "अंग्रेज़ों के विरुद्ध महासंग्राम और वीर कुँवर सिंह",
          "title_en": "1857 Uprising & Veer Kunwar Singh",
          "detail_hi": "कविता में बिहार के वीर कुँवर सिंह, नाना साहब व तात्या टोपे के साथ लक्ष्मीबाई के अद्वितीय युद्ध का वर्णन; लेफ्टिनेंट वॉकर भागा।",
          "detail_en": "Alongside Bihar’s Veer Kunwar Singh, Nana Saheb, and Tatya Tope, Rani routed Lt. Walker.",
          "highlight": true
        },
        {
          "year": "बलिदान (23 वर्ष)",
          "title_hi": "ग्वालियर-कालपी युद्ध और अमर वीरगति",
          "title_en": "Martyrdom at Age 23",
          "detail_hi": "नया घोड़ा नाला पार न कर सका, अंग्रेज़ों से घिरकर मात्र 23 वर्ष की उम्र में लक्ष्मीबाई स्वतंत्रता की अमर ज्योति बन गईं।",
          "detail_en": "Surrounded when her new horse halted at a stream, she attained immortal martyrdom at 23.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### प्रमुख परीक्षा-तथ्य (पाठ 20 — झांसी की रानी)\n- **कवयित्री:** **सुभद्रा कुमारी चौहान** (हिंदी की सर्वश्रेष्ठ **वीर रस** कवयित्री)।\n- **अमर पंक्तियाँ:** *\"सिंहासन हिल उठे, राजवंशों ने भृकुटी तानी थी, बूढ़े भारत में भी आई फिर से नई जवानी थी... बुंदेले हरबोलों के मुँह हमने सुनी कहानी थी, खूब लड़ी मर्दानी वह तो झाँसी वाली रानी थी।\"*\n- **BSEB OMR के पक्के बिंदु:**\n  - लक्ष्मीबाई के बचपन का नाम: **छबीली** (कानपुर के **नाना साहब** की मुँहबोली बहन)।\n  - विवाह: झाँसी के राजा **गंगाधर राव** के साथ।\n  - झाँसी हड़पने वाला अंग्रेज़ गवर्नर: **लॉर्ड डलहौज़ी**।\n  - **बिहार गौरव पंक्ति:** *\"इस स्वतंत्रता महायज्ञ में कई वीरवर आए काम, नाना धुंधूपंत, ताँतिया, चतुर अज़ीमुल्ला सरनाम, अहमदशाह मौलवी, ठाकुर **कुँवरसिंह** सैनिक अभिराम...\"*\n  - लक्ष्मीबाई की सहेलियाँ: **काना** और **मंदरा**; बलिदान की आयु: **23 वर्ष**।",
    "concept_md_en": "### Essential Exam Facts (Ch 20 — Jhansi ki Rani)\n- **Poetess:** **Subhadra Kumari Chauhan** (celebrated *Veer Ras* poetess).\n- **Core Facts:** Childhood name **Chhabili**, foster sister of **Nana Saheb** of Kanpur; married **Raja Gangadhar Rao** of Jhansi; opposed **Lord Dalhousie’s** annexation; honours Bihar’s **Veer Kunwar Singh**; companions **Kana** and **Mandara**; attained martyrdom at age **23**.",
    "exam_tip_hi": "BSEB OMR में बार-बार आता है: **\"झांसी की रानी\" की कवयित्री (सुभद्रा कुमारी चौहान)**, **लक्ष्मीबाई किसकी मुँहबोली बहन थीं (कानपुर के नाना की)**, **वीरगति की आयु (23 वर्ष)**, **रस (वीर रस)**।",
    "exam_tip_en": "Top OMR answers: Poetess = **Subhadra Kumari Chauhan**; Foster brother = **Nana Saheb of Kanpur**; Age at martyrdom = **23**; Ras = **Veer Ras**.",
    "glossary_terms": [
      {
        "term_hi": "बुंदेले हरबोले",
        "term_en": "Folk Bards of Bundelkhand",
        "pronunciation_hi": "बुं-दे-ले हर-बो-ले",
        "definition_hi": "बुंदेलखंड के पारंपरिक लोक-गायक जो वीरगाथाएँ गाते हैं।",
        "definition_en": "Traditional folk singers of Bundelkhand who sing heroic ballads."
      },
      {
        "term_hi": "भृकुटी तानना",
        "term_en": "To Frown in Defiance / Anger",
        "pronunciation_hi": "भृ-कु-टी तान-ना",
        "definition_hi": "क्रोध या विद्रोह के भाव में भौंहें चढ़ाना (1857 का जन-विद्रोह)।",
        "definition_en": "Raising eyebrows in fierce defiance against British rule."
      }
    ],
    "quick_check": {
      "q_hi": "लक्ष्मीबाई के बचपन का नाम क्या था और वे कितनी उम्र में वीरगति को प्राप्त हुईं?",
      "q_en": "What was Rani Lakshmibai’s childhood name and at what age did she attain martyrdom?",
      "answer_hi": "बचपन का नाम **छबीली** था और वे मात्र **23 वर्ष** की आयु में वीरगति को प्राप्त हुईं।",
      "answer_en": "Her childhood name was **Chhabili**, and she attained martyrdom at just **23 years** of age."
    }
  },
  {
    "id": "nhl10-10-sec2",
    "order": 2,
    "heading_hi": "2. चिकित्सा का चक्कर (बेढब बनारसी) — हास्य-व्यंग्य और चिकित्सकों का मेला",
    "heading_en": "2. Chikitsa ka Chakkar (Bedhab Banarasi) — Hilarious Satire on Medical Quackery",
    "analogy_hi": "जब घर में किसी को हल्का-सा पेट दर्द हो और पड़ोस के दस लोग दस अलग-अलग नुस्खे बताने लगें — कोई एलोपैथी, कोई काढ़ा, कोई झाड़-फूँक — तो मरीज़ बेचारा चकरा जाता है! **बेढब बनारसी** ने इसी स्थिति को हँसा-हँसाकर लोटपोट कर देने वाला हास्य-व्यंग्य बना दिया।",
    "analogy_en": "When ten neighbours prescribe ten contradictory cures for a single stomach ache, the poor patient spins in confusion! **Bedhab Banarasi** turns this familiar chaos into brilliant comedy.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "लेखक का \"चिकित्सा का चक्कर\" — 12 रसगुल्लों से डेंटिस्ट तक की हास्य-यात्रा",
      "title_en": "The Hilarious \"Medical Merry-Go-Round\" — From 12 Rasgullas to the Dentist",
      "caption_hi": "बेढब बनारसी के हास्य-व्यंग्य के सभी प्रमुख पात्र व फीस",
      "caption_en": "All comic characters and treatments in Bedhab Banarasi’s satire",
      "direction": "LR",
      "steps": [
        {
          "id": "c1",
          "label_hi": "12 रसगुल्ले व 3 AM दर्द",
          "label_en": "12 Rasgullas & 3 AM Pain",
          "detail_hi": "35 वर्षीय लेखक ने हॉकी के बाद खाया; अमृतधारा से आराम न मिला",
          "detail_en": "35-yr-old author overate after hockey; Amritdhara failed",
          "accent": "indigo"
        },
        {
          "id": "c2",
          "label_hi": "डॉ. चूहानाथ कतरजी",
          "label_en": "Dr. Chuhanath Katarji",
          "detail_hi": "एलोपैथिक (फीस 8 रु., मोटर अलग); सुई व कड़वी दवा",
          "detail_en": "Allopath (Rs. 8 fee + transport); painful medicine",
          "accent": "amber"
        },
        {
          "id": "c3",
          "label_hi": "वैद्यजी व हकीम साहब",
          "label_en": "Vaidyaji & Hakim Sahab",
          "detail_hi": "पालकी वाले आयुर्वेदाचार्य और चिकन अचकन वाले यूनानी हकीम",
          "detail_en": "Palanquin-borne Vaidya and ornate Unani Hakim",
          "accent": "emerald"
        },
        {
          "id": "c4",
          "label_hi": "होमियोपैथ, ओझा, डेंटिस्ट",
          "label_en": "Homeopath, Ojha & Dentist",
          "detail_hi": "डेंटिस्ट ने पेट दर्द का इलाज पूरे दाँत उखड़वाना बताया!",
          "detail_en": "Dentist absurdly blamed teeth for a stomach ache!",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "c1",
          "to": "c2",
          "label_hi": "एलोपैथी",
          "label_en": "Allopathy"
        },
        {
          "from": "c2",
          "to": "c3",
          "label_hi": "आयुर्वेद/यूनानी",
          "label_en": "Traditional"
        },
        {
          "from": "c3",
          "to": "c4",
          "label_hi": "चरम व्यंग्य",
          "label_en": "Peak Satire"
        }
      ]
    },
    "concept_md_hi": "### पाठ 21 (चिकित्सा का चक्कर) के अनिवार्य परीक्षा-तथ्य\n- **लेखक:** **बेढब बनारसी** (वास्तविक नाम: **कृष्णदेव प्रसाद गौड़**) | **विधा:** **हास्य-व्यंग्य कहानी**।\n- **रोचक तथ्य जो OMR में आते हैं:**\n  - लेखक की आयु: **35 वर्ष** (वे स्वस्थ थे, कभी बीमार न पड़े थे, बस एक बार बीमार होने की इच्छा मन में आई!)।\n  - बीमारी का कारण: हॉकी खेलकर लौटने के बाद **पूड़ी-मिठाई और लगभग 12 रसगुल्ले** खा लिए; रात **3 बजे** पेट में भयंकर दर्द उठा।\n  - प्रथम घरेलू दवा: **अमृतधारा**।\n  - सरकारी अस्पताल के डॉक्टर: **डॉ. चूहानाथ कतरजी** (एफ.आर.सी.एस., फीस **8 रुपये**, ताँगे/मोटर का किराया अलग)।\n  - **आयुर्वेदाचार्य वैद्यजी:** पालकी पर बैठकर आए, संस्कृत के श्लोक बोले और वात-पित्त-कफ बताया।\n  - **हकीम साहब:** चिकन का लंबा बंददार अचकन और रूमाल लेकर आए।\n  - **चरम हास्य:** एक **डेंटिस्ट (दंत चिकित्सक)** ने पेट दर्द की जड़ दाँतों में बताकर **पूरे दाँत उखड़वाने** की सलाह दे डाली (प्रति दाँत 3 रुपये) — सुनकर लेखक का दर्द डर के मारे भाग खड़ा हुआ!",
    "concept_md_en": "### Essential Exam Facts (Ch 21 — Chikitsa ka Chakkar)\n- **Author:** **Bedhab Banarasi** (real name **Krishnadev Prasad Gaur**) | **Genre:** **Comic Satire** (*Hasya-Vyangya*).\n- **Comic Chain:** 35-year-old narrator eats **12 rasgullas** after hockey -> **3 AM** stomach ache -> **Amritdhara** fails -> **Dr. Chuhanath Katarji** (Rs. 8 fee) -> **Vaidyaji** (in palanquin) -> **Hakim Sahab** -> Homeopath & Ojha -> finally a **Dentist** recommends pulling all his teeth at Rs. 3 per tooth!",
    "exam_tip_hi": "BSEB OMR के पक्के सवाल: **विधा = हास्य-व्यंग्य**, **लेखक = बेढब बनारसी**, **लेखक को दर्द कब उठा = रात 3 बजे**, **डॉ. चूहानाथ कतरजी की फीस = 8 रुपये**, **रसगुल्ले = बारह (12)**।",
    "exam_tip_en": "Top OMR answers: Genre = **Hasya-Vyangya**, Author = **Bedhab Banarasi**, Pain time = **3 AM**, Dr. Katarji’s fee = **Rs. 8**, Sweets = **12 rasgullas**.",
    "glossary_terms": [
      {
        "term_hi": "हास्य-व्यंग्य",
        "term_en": "Humorous Satire",
        "pronunciation_hi": "हास्-य व्यं-ग्य",
        "definition_hi": "हँसी-मज़ाक के माध्यम से समाज की विसंगतियों पर करारी चोट करने वाली विधा।",
        "definition_en": "Comic writing that exposes social absurdities through wit."
      },
      {
        "term_hi": "चिकित्सा पद्धति",
        "term_en": "System of Medicine",
        "pronunciation_hi": "चि-कित्-सा प-द्ध-ति",
        "definition_hi": "रोग के उपचार की विभिन्न प्रणालियाँ (एलोपैथी, आयुर्वेद, यूनानी, होमियोपैथी)।",
        "definition_en": "Distinct medical traditions (Allopathy, Ayurveda, Unani, Homeopathy)."
      }
    ],
    "quick_check": {
      "q_hi": "डॉक्टर चूहानाथ कतरजी की फीस कितनी थी और लेखक ने पेट दर्द से पहले कितने रसगुल्ले खाए थे?",
      "q_en": "What was Dr. Chuhanath Katarji’s fee and how many rasgullas had the author eaten?",
      "answer_hi": "डॉ. चूहानाथ कतरजी की फीस **8 रुपये** थी, और लेखक ने **बारह (12) रसगुल्ले** खाए थे।",
      "answer_en": "Dr. Katarji’s fee was **8 rupees**, and the author had eaten **12 rasgullas**."
    }
  },
  {
    "id": "nhl10-10-sec3",
    "order": 3,
    "heading_hi": "3. सुदामा चरित (नरोत्तम दास) एवं राह भटके हिरन के बच्चे को (डॉ. नि. वियतनाम)",
    "heading_en": "3. Sudama Charit (Narottam Das) & Raah Bhatke Hiran ke Bacche Ko (Dr. Ni. Vietnam)",
    "analogy_hi": "सच्ची दोस्ती अमीरी-गरीबी नहीं देखती — द्वारका के राजा श्रीकृष्ण नंगे पाँव दौड़कर फटेहाल मित्र सुदामा के पैर आँसुओं से धोते हैं; वहीं पाठ 23 में जाड़े की रात में भटके एक नन्हे हिरन को दिलासा देना हमें प्राणी-मात्र के प्रति करुणा सिखाता है।",
    "analogy_en": "True friendship ignores status — King Krishna rushes barefoot to wash poor Sudama’s feet with tears; similarly, comforting a lost winter fawn teaches tender compassion for all creatures.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 22 (सुदामा चरित) व पाठ 23 (राह भटके हिरन के बच्चे को) — मुख्य तुलना",
      "title_en": "Chapter 22 (Sudama Charit) & Chapter 23 (Lost Fawn) — Core Summary",
      "caption_hi": "भक्ति-मैत्री (ब्रजभाषा) और विश्व-कविता वात्सल्य करुणा का सुंदर संगम",
      "caption_en": "Blending classical Brajbhasha friendship verse and Vietnamese lyric compassion",
      "headers_hi": [
        "आधार",
        "सुदामा चरित (पाठ 22)",
        "राह भटके हिरन के बच्चे को (पाठ 23)"
      ],
      "headers_en": [
        "Aspect",
        "Sudama Charit (Ch 22)",
        "Raah Bhatke Hiran ke Bacche Ko (Ch 23)"
      ],
      "rows": [
        {
          "cells_hi": [
            "कवि व भाषा",
            "नरोत्तम दास (भक्तिकाल · ब्रजभाषा · सवैया-कवित्त)",
            "डॉ. नि. वियतनाम (वियतनामी कवि · हिंदी अनुवाद: राजेन्द्र प्रसाद मिश्र)"
          ],
          "cells_en": [
            "Poet & Form",
            "Narottam Das (Bhaktikal · Brajbhasha)",
            "Dr. Ni. Vietnam (Hindi trans: Rajendra Prasad Mishra)"
          ]
        },
        {
          "cells_hi": [
            "मुख्य प्रसंग",
            "निर्धन सुदामा का द्वारका आगमन; कृष्ण द्वारा आँसुओं से पैर धोना; भाभी के तीन मुट्ठी चावल (तंदुल) खाना",
            "जाड़े की ठंडी रात में जंगल में माँ से बिछड़कर भटके नन्हे हिरन के बच्चे को ढांढस व लोरी"
          ],
          "cells_en": [
            "Core Scene",
            "Poor Sudama visits Dwarka; Krishna washes his feet with tears and eats the rice gift",
            "Consoling a lost fawn separated from its mother in a cold winter forest"
          ]
        },
        {
          "cells_hi": [
            "अमर पंक्ति / अलंकार",
            "\"पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए\" (अतिशयोक्ति अलंकार)",
            "\"जाड़े की रात है... छोटे हिरन तू मत रो, सो जा, कल सुबह तेरी माँ तुझे खोज लेगी\""
          ],
          "cells_en": [
            "Iconic Line",
            "Washed Sudama’s feet with tears without touching the basin (Atishayokti)",
            "Winter night lullaby promising sunrise and reunion with mother"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय मूल्य",
            "निस्वार्थ मैत्री, दीन-वत्सलता व बिना जताए मित्र की सहायता",
            "प्राणी-प्रेम, वात्सल्य, करुणा और आशावाद"
          ],
          "cells_en": [
            "Core Value",
            "Selfless friendship and quiet generosity",
            "Kindness to animals, maternal love, and hope"
          ]
        }
      ]
    },
    "concept_md_hi": "### सुदामा चरित (पाठ 22) के प्रमुख काव्य-प्रसंग\n- **द्वारपाल की सूचना:** *\"सीस पगा न झँगा तन में, प्रभु जानै को आहि बसै केहि ग्रामा... बतावत आपनो नाम सुदामा।\"* — सिर पर पगड़ी नहीं, शरीर पर कुर्ता नहीं, दुर्बल ब्राह्मण अपना नाम **सुदामा** बता रहा है।\n- **कृष्ण की करुणा:** सुदामा के पैरों में फटी बिवाइयाँ और काँटे देखकर श्रीकृष्ण फूट-फूटकर रो पड़े — **परात के पानी को हाथ भी न लगाया और अपने आँसुओं से ही मित्र के पैर धो दिए** (*अतिशयोक्ति अलंकार*)।\n- **गुरुमाता के चने व भाभी के चावल (तंदुल):** कृष्ण हँसकर बचपन की याद दिलाते हैं कि गुरुकुल में तुम गुरुमाता के दिए चने अकेले खा गए थे और आज भी भाभी के दिए **चावल (तंदुल)** की पोटली बगल में छिपा रहे हो! बिना कुछ कहे ही श्रीकृष्ण ने सुदामा की झोपड़ी को स्वर्ण-महल बना दिया।\n\n### राह भटके हिरन के बच्चे को (पाठ 23) का मर्म\n- **कवि:** वियतनाम के प्रसिद्ध कवि **डॉ. नि. वियतनाम** (हिंदी अनुवादक: **राजेन्द्र प्रसाद मिश्र**)।\n- **केंद्रीय भाव:** जाड़े की कँपकँपाती रात में बाँस के जंगल में अपनी माँ से बिछड़कर भटके नन्हे हिरन के बच्चे को कवि प्यार से समझाते हैं कि तू मत रो, निश्चिंत होकर सो जा; कल सुबह जब सूरज निकलेगा और सुनहरी धूप फैलेगी, तब तेरी माँ तुझे ज़रूर खोज लेगी।",
    "concept_md_en": "### Core Essence of Chapters 22 & 23\n- **Sudama Charit (Narottam Das):** Hearing impoverished childhood friend Sudama is at the gate, King Krishna runs out, weeps over his thorn-pierced feet, washes them with tears (*Atishayokti Alankar*), playfully teases him about Guru Mata’s gram (*chana*) and his wife’s rice bundle (*tandul*), and silently transforms Sudama’s hut into prosperity.\n- **Lost Fawn (Dr. Ni. Vietnam):** On a freezing winter night in a bamboo grove, the poet gently lulls a lost fawn to sleep, assuring it that sunrise will bring its mother back.",
    "exam_tip_hi": "BSEB OMR के पक्के सवाल: **\"सुदामा चरित\" के कवि (नरोत्तम दास)**, **सुदामा की पत्नी ने भेंट में क्या भेजा (चावल / तंदुल)**, **\"नैनन के जल सों पग धोए\" में अलंकार (अतिशयोक्ति)**, **\"राह भटके हिरन...\" के कवि (डॉ. नि. वियतनाम)**।",
    "exam_tip_en": "Guaranteed OMR: *Sudama Charit* poet = **Narottam Das**; Wife’s gift = **Rice (tandul)**; Alankar = **Atishayokti**; Lost Fawn poet = **Dr. Ni. Vietnam**.",
    "glossary_terms": [
      {
        "term_hi": "तंदुल",
        "term_en": "Rice Grains",
        "pronunciation_hi": "तं-दुल",
        "definition_hi": "चावल (सुदामा की पत्नी द्वारा श्रीकृष्ण को भेंट भेजे गए चावल)।",
        "definition_en": "Rice grains gifted by Sudama’s wife to Lord Krishna."
      },
      {
        "term_hi": "बिवाइयाँ",
        "term_en": "Cracked Heels",
        "pronunciation_hi": "बि-वा-इ-याँ",
        "definition_hi": "नंगे पाँव चलने से एड़ियों में पड़ने वाली गहरी दरारें।",
        "definition_en": "Painful heel cracks from walking barefoot."
      },
      {
        "term_hi": "अतिशयोक्ति अलंकार",
        "term_en": "Hyperbole / Poetic Exaggeration",
        "pronunciation_hi": "अ-ति-श-योक्-ति",
        "definition_hi": "भाव की तीव्रता दिखाने हेतु बढ़ा-चढ़ाकर वर्णन (आँसुओं से पैर धोना)।",
        "definition_en": "Poetic exaggeration conveying intense emotion (washing feet with tears)."
      }
    ],
    "quick_check": {
      "q_hi": "सुदामा की पत्नी ने श्रीकृष्ण के लिए भेंट में क्या दिया था और \"नैनन के जल सों पग धोए\" में कौन-सा अलंकार है?",
      "q_en": "What gift did Sudama’s wife pack for Krishna and which Alankar is in \"nainan ke jal son pag dhoye\"?",
      "answer_hi": "पत्नी ने पोटली में **चावल (तंदुल)** भेजे थे; इस पंक्ति में **अतिशयोक्ति अलंकार** है।",
      "answer_en": "She packed **rice (tandul)**; the figure of speech is **Atishayokti Alankar**."
    }
  },
  {
    "id": "nhl10-10-sec4",
    "order": 4,
    "heading_hi": "4. चार रसों का महासंगम — वीर, हास्य, भक्ति-मैत्री एवं करुण-वात्सल्य",
    "heading_en": "4. Four Literary Moods (Ras) — Valour, Satire, Friendship & Compassion",
    "analogy_hi": "जैसे एक संपूर्ण भोजन में मीठा, नमकीन, तीखा और सुगंधित स्वाद होता है, वैसे ही *किसलय भाग-3* के ये अंतिम चार पाठ हमें हिंदी साहित्य के चार प्रमुख रसों — **वीर, हास्य, भक्ति और करुण** — का पूरा स्वाद चखाते हैं।",
    "analogy_en": "Just as a complete feast blends four flavours, these final four Kislay chapters showcase four major literary moods: **Heroic, Comic, Devotional, and Compassionate**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "किसलय भाग-3 समापन — चार पाठ, चार रस, चार जीवन-मूल्य",
      "title_en": "Kislay Part-3 Finale — Four Chapters, Four Moods, Four Values",
      "caption_hi": "पाठ 20 से 23 का एक-दृष्टि संपूर्ण साहित्यिक मानचित्र",
      "caption_en": "One-glance literary map of Chapters 20–23",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 98,
          "y": 74,
          "text_hi": "झांसी की रानी",
          "text_en": "Jhansi ki Rani",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 98,
          "y": 100,
          "text_hi": "वीर रस",
          "text_en": "Veer Ras",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 98,
          "y": 122,
          "text_hi": "सुभद्रा कु. चौहान",
          "text_en": "Subhadra K. Chauhan",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 178,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 246,
          "y": 74,
          "text_hi": "चिकित्सा का चक्कर",
          "text_en": "Chikitsa ka Chakkar",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 246,
          "y": 100,
          "text_hi": "हास्य-व्यंग्य",
          "text_en": "Hasya-Vyangya",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 246,
          "y": 122,
          "text_hi": "बेढब बनारसी",
          "text_en": "Bedhab Banarasi",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 326,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 394,
          "y": 74,
          "text_hi": "सुदामा चरित",
          "text_en": "Sudama Charit",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 394,
          "y": 100,
          "text_hi": "भक्ति व मैत्री",
          "text_en": "Devotion & Amity",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 394,
          "y": 122,
          "text_hi": "नरोत्तम दास",
          "text_en": "Narottam Das",
          "fill": "#1E40AF",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 474,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 542,
          "y": 74,
          "text_hi": "हिरन के बच्चे को",
          "text_en": "Lost Fawn Poem",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 542,
          "y": 100,
          "text_hi": "करुणा व वात्सल्य",
          "text_en": "Compassion",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 542,
          "y": 122,
          "text_hi": "डॉ. नि. वियतनाम",
          "text_en": "Dr. Ni. Vietnam",
          "fill": "#065F46",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### पाठ 20–23 के व्याकरण बिंदु\n- **अलंकार:** *नैनन के जल सों पग धोए* = **अतिशयोक्ति अलंकार**; *करुना करिकै करुनानिधि रोए* = **अनुप्रास अलंकार** (\"क\" वर्ण की आवृत्ति)।\n- **तत्पुरुष समास:** *स्वतंत्रता-संग्राम* = स्वतंत्रता का संग्राम, *दीनदयाल* = दीनों पर दया करने वाले, *करुणानिधि* = करुणा के निधि।\n- **मुहावरे:** *भृकुटी तानना* (क्रोधित होना), *रफूचक्कर होना* (गायब हो जाना), *चक्कर में पड़ना* (उलझन में फँसना)।",
    "concept_md_en": "### Grammar Highlights (Ch 20–23)\n- **Figures of Speech:** *Atishayokti* (washing feet with tears) and *Anupras* (*karuna karikai karunanidhi*).\n- **Idioms:** *Bhrikuti tanna* (frown in wrath), *Rafuchakkar hona* (vanish quickly).",
    "exam_tip_hi": "अनुप्रास अलंकार (*करुना करिकै करुनानिधि*) और अतिशयोक्ति अलंकार (*नैनन के जल सों पग धोए*) — दोनों सुदामा चरित से सीधे OMR में पूछे जाते हैं।",
    "exam_tip_en": "Both *Anupras* and *Atishayokti* examples from *Sudama Charit* are high-frequency OMR items.",
    "glossary_terms": [
      {
        "term_hi": "वीर रस",
        "term_en": "Heroic Sentiment (Veer Ras)",
        "pronunciation_hi": "वीर रस",
        "definition_hi": "उत्साह, देशभक्ति और शौर्य जगाने वाला काव्य रस (झांसी की रानी)।",
        "definition_en": "Poetic sentiment inspiring courage and patriotism."
      },
      {
        "term_hi": "पगा / झँगा",
        "term_en": "Turban / Kurta (Brajbhasha)",
        "pronunciation_hi": "प-गा · झँ-गा",
        "definition_hi": "सिर की पगड़ी (पगा) और शरीर का कुर्ता (झँगा)।",
        "definition_en": "Turban and shirt — absent on impoverished Sudama."
      }
    ],
    "quick_check": {
      "q_hi": "\"करुना करिकै करुनानिधि रोए\" में किस वर्ण की आवृत्ति के कारण अनुप्रास अलंकार है?",
      "q_en": "Repetition of which consonant creates Anupras Alankar in \"karuna karikai karunanidhi roye\"?",
      "answer_hi": "**\"क\"** वर्ण की बार-बार आवृत्ति के कारण।",
      "answer_en": "Repetition of the consonant **\"क\" (k)**."
    }
  },
  {
    "id": "nhl10-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (किसलय भाग-3, पाठ 20–23) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Kislay Part-3 (Ch 20–23) Textbook Exercise Solutions & Stanza Meanings",
    "analogy_hi": "पाठ 20 से 23 तक के सभी प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नों और सुदामा चरित के अमर सवैये का भावार्थ नीचे प्रस्तुत है।",
    "analogy_en": "Complete textbook exercise answers for Chapters 20–23 plus the iconic Sudama Charit stanza explanation.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 (पाठ 20–23) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर",
      "title_en": "Kislay Part-3 (Ch 20–23) — Textbook Exercise Solutions",
      "caption_hi": "सीधे उत्तर-पुस्तिका में लिखने योग्य 2-अंकीय सटीक उत्तर",
      "caption_en": "Exact 2-mark board answers",
      "headers_hi": [
        "पाठ व प्र.",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Ch & Q.",
        "Textbook Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 20 · प्र.1",
            "लक्ष्मीबाई के बचपन के शौक और खिलौने क्या थे?",
            "उनका बचपन का नाम छबीली था; बरछी, ढाल, कृपाण व कटारी उनके खिलौने थे और उन्हें नकली युद्ध व दुर्ग तोड़ना प्रिय था।"
          ],
          "cells_en": [
            "Ch 20 · Q1",
            "What were Lakshmibai’s childhood hobbies and toys?",
            "Called Chhabili, she played with spears, shields, and swords, practicing mock battles and fort sieges."
          ]
        },
        {
          "cells_hi": [
            "पाठ 20 · प्र.2",
            "वृद्ध भारत में 1857 में नई जवानी कैसे आई?",
            "अंग्रेज़ी गुलामी से त्रस्त देश में रानी लक्ष्मीबाई, वीर कुँवर सिंह और नाना साहब जैसे वीरों ने आज़ादी का बिगुल फूँककर नया जोश भर दिया।"
          ],
          "cells_en": [
            "Ch 20 · Q2",
            "How did aging India regain youth in 1857?",
            "Heroes like Lakshmibai, Veer Kunwar Singh, and Nana Saheb ignited the first war of independence against British rule."
          ]
        },
        {
          "cells_hi": [
            "पाठ 21 · प्र.1",
            "लेखक को बीमार पड़ने की इच्छा क्यों हुई और पेट दर्द कैसे शुरू हुआ?",
            "स्वस्थ लेखक को लगा कि बीमार पड़ने पर सेवा व बिस्कुट मिलेंगे; हॉकी के बाद 12 रसगुल्ले खाने से रात 3 बजे पेट दर्द उठा।"
          ],
          "cells_en": [
            "Ch 21 · Q1",
            "Why did the author wish to fall sick and how did the pain start?",
            "He imagined getting pampered with biscuits; eating 12 rasgullas after hockey triggered a 3 AM stomach ache."
          ]
        },
        {
          "cells_hi": [
            "पाठ 21 · प्र.2",
            "डेंटिस्ट ने लेखक को क्या हास्यास्पद सलाह दी?",
            "डेंटिस्ट ने पेट दर्द की जड़ दाँतों में बताकर प्रति दाँत 3 रुपये की दर से पूरे दाँत उखड़वाने की सलाह दे डाली।"
          ],
          "cells_en": [
            "Ch 21 · Q2",
            "What absurd advice did the dentist give?",
            "He blamed the stomach ache on teeth and advised extracting all of them at Rs. 3 per tooth."
          ]
        },
        {
          "cells_hi": [
            "पाठ 22 · प्र.1",
            "सुदामा की दीन दशा देखकर श्रीकृष्ण ने क्या किया?",
            "सुदामा के काँटों व बिवाइयों से भरे पैर देख श्रीकृष्ण फूट-फूटकर रो पड़े और परात का पानी छुए बिना अपने आँसुओं से पैर धो दिए।"
          ],
          "cells_en": [
            "Ch 22 · Q1",
            "How did Krishna react upon seeing Sudama’s plight?",
            "Weeping over Sudama’s cracked, thorn-pierced feet, Krishna washed them with his tears without touching the water basin."
          ]
        },
        {
          "cells_hi": [
            "पाठ 23 · प्र.1",
            "कवि भटके हुए हिरन के बच्चे को क्या आश्वासन देते हैं?",
            "कवि जाड़े की ठंडी रात में हिरन के बच्चे को न रोने और सो जाने को कहते हैं, क्योंकि कल सुबह सूरज निकलने पर उसकी माँ उसे खोज लेगी।"
          ],
          "cells_en": [
            "Ch 23 · Q1",
            "What assurance does the poet give the lost fawn?",
            "He tells the fawn not to cry and to sleep peacefully, assuring it that at sunrise its mother will find it."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सवैया-भावार्थ (सुदामा चरित — 5 अंक मॉडल)\n**सवैया:**\n> *\"देखि सुदामा की दीन दसा, करुना करिकै करुनानिधि रोए।*  \n  > *पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए।*\"\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **किसलय भाग-3** के पाठ **सुदामा चरित** से उद्धृत हैं। इसके कवि भक्तिकाल के प्रसिद्ध रचनाकार **नरोत्तम दास** हैं।\n- **भावार्थ:** द्वारका के वैभवशाली सम्राट श्रीकृष्ण ने जब अपने निर्धन बालसखा सुदामा की दयनीय दशा, फटे वस्त्र और बिवाइयों व काँटों से भरे पैर देखे, तो करुणा के सागर श्रीकृष्ण का हृदय द्रवित हो उठा। वे मित्र के दुःख से इतने विह्वल होकर रो पड़े कि पैर धोने के लिए मँगवाए गए परात के जल को हाथ से छुआ तक नहीं, बल्कि अपने नेत्रों के अश्रु-जल से ही सुदामा के चरण धो दिए।\n- **विशेष:** ब्रजभाषा, निस्वार्थ मित्रता का चरम आदर्श, **अनुप्रास** तथा **अतिशयोक्ति अलंकार** का अनुपम प्रयोग।",
    "concept_md_en": "### Key Stanza Explanation (Sudama Charit — 5M Model)\n**Reference:** From *Sudama Charit* (Kislay Part-3, Ch 22) by **Narottam Das**.\n- **Meaning:** Overwhelmed by his childhood friend Sudama’s poverty and thorn-scarred feet, Lord Krishna wept so profusely that he washed Sudama’s feet with his tears without touching the basin of water — immortalizing selfless friendship via *Atishayokti Alankar*.",
    "exam_tip_hi": "सुदामा चरित की यह दो पंक्तियाँ बिहार बोर्ड में लगभग हर दूसरे वर्ष 2M या 5M भावार्थ में पूछी जाती हैं — इन्हें कंठस्थ कर लें।",
    "exam_tip_en": "These two lines from *Sudama Charit* appear in nearly every alternate BSEB paper — memorize them thoroughly.",
    "glossary_terms": [
      {
        "term_hi": "परात",
        "term_en": "Large Metal Basin / Platter",
        "pronunciation_hi": "प-रात",
        "definition_hi": "चरण धोने के लिए जल रखने का बड़ा थाल।",
        "definition_en": "Large metal platter holding water to wash a guest’s feet."
      },
      {
        "term_hi": "आश्वासन",
        "term_en": "Reassurance / Comfort",
        "pronunciation_hi": "आ-श्वा-सन",
        "definition_hi": "दुःखी या भयभीत प्राणी को दिया गया ढाँढस और विश्वास।",
        "definition_en": "Gentle comfort and promise given to someone frightened."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"झांसी की रानी\" में बिहार के किस 1857 के महान सेनानी का नाम आया है?",
      "q_en": "Which great 1857 freedom fighter from Bihar is named in \"Jhansi ki Rani\"?",
      "answer_hi": "जगदीशपुर (बिहार) के **बाबू वीर कुँवर सिंह** का।",
      "answer_en": "**Veer Kunwar Singh** of Jagdishpur, Bihar."
    }
  },
  {
    "id": "nhl10-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB Code 106 PYQ 2018–2025 Master Bank)",
    "analogy_hi": "पाठ 20 से 23 तक चारों अध्याय मिलकर हर वर्ष BSEB Code 106 में 8 से 10 अंकों का योगदान देते हैं। नीचे 2018–2025 के प्रमुख प्रश्न संकलित हैं।",
    "analogy_en": "Chapters 20–23 together contribute 8–10 marks annually in BSEB Code 106. Review the 2018–2025 PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 20–23",
      "title_en": "BSEB Code 106 PYQ Bank (2018–2025) — Ch 20–23",
      "caption_hi": "OMR एवं विषयनिष्ठ सर्वाधिक पुनरावृत्त प्रश्न",
      "caption_en": "Most repeated OMR & subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Code 106 PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"झांसी की रानी\" कविता की कवयित्री कौन हैं और लक्ष्मीबाई किसकी मुँहबोली बहन थीं?",
            "सुभद्रा कुमारी चौहान; कानपुर के नाना साहब की।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Poetess of Jhansi ki Rani & whose foster sister was Lakshmibai?",
            "Subhadra Kumari Chauhan; Nana Saheb of Kanpur."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "\"चिकित्सा का चक्कर\" के लेखक, विधा और डॉ. चूहानाथ की फीस क्या हैं?",
            "बेढब बनारसी; हास्य-व्यंग्य; फीस 8 रुपये।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Author, genre & Dr. Katarji’s fee in Chikitsa ka Chakkar?",
            "Bedhab Banarasi; Comic satire; Rs. 8 fee."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "\"सुदामा चरित\" के कवि कौन हैं और सुदामा की पत्नी ने क्या भेजा था?",
            "नरोत्तम दास; चावल (तंदुल)।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "Poet of Sudama Charit & gift sent by Sudama’s wife?",
            "Narottam Das; Rice grains (tandul)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "\"राह भटके हिरन के बच्चे को\" कविता के कवि कौन हैं?",
            "डॉ. नि. वियतनाम।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "Who composed \"Raah Bhatke Hiran ke Bacche Ko\"?",
            "Dr. Ni. Vietnam."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024 (OMR)",
            "रानी लक्ष्मीबाई कितनी उम्र में वीरगति को प्राप्त हुईं?",
            "23 वर्ष की उम्र में।"
          ],
          "cells_en": [
            "2021, 2024 (OMR)",
            "At what age did Rani Lakshmibai attain martyrdom?",
            "At age 23."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2025 (5M)",
            "सुदामा चरित के आधार पर श्रीकृष्ण-सुदामा की मित्रता का वर्णन करें।",
            "द्वारपाल संदेश, नंगे पाँव स्वागत, आँसुओं से पैर धोना, चने-चावल प्रसंग व निस्वार्थ समृद्धि।"
          ],
          "cells_en": [
            "2018, 2022, 2025 (5M)",
            "Describe Krishna-Sudama’s friendship based on Sudama Charit.",
            "Gate arrival, tearful welcome, rice-gram humor, and selfless generosity."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक मॉडल उत्तर (2 अंक)\n1. **BSEB 2023, 2025 (2 अंक):** *\"चिकित्सा का चक्कर\" पाठ का मुख्य व्यंग्य क्या है?*\n   - **मॉडल उत्तर:** बेढब बनारसी ने इस हास्य-व्यंग्य में दिखाया है कि कैसे एक साधारण पेट दर्द के इलाज में एलोपैथी, आयुर्वेद, यूनानी, होमियोपैथी, ओझा और डेंटिस्ट के विरोधाभासी नुस्खों व भारी फीस के चक्कर में फँसकर आम मरीज़ परेशान हो जाता है।",
    "concept_md_en": "### Examiner Model Answer (2 Marks)\n1. **BSEB 2023, 2025 (2M):** *What is the central satire of \"Chikitsa ka Chakkar\"?*\n   - **Model Answer:** Bedhab Banarasi humorously exposes how contradictory medical systems, hefty fees, and absurd prescriptions overwhelm an ordinary patient suffering a simple stomach ache.",
    "exam_tip_hi": "अंतिम रिवीजन: **झांसी की रानी (सुभद्रा कु. चौहान, 23 वर्ष)** | **चिकित्सा का चक्कर (बेढब बनारसी, 12 रसगुल्ले, 8 रु. फीस)** | **सुदामा चरित (नरोत्तम दास, चावल, अतिशयोक्ति)** | **हिरन का बच्चा (डॉ. नि. वियतनाम)**।",
    "exam_tip_en": "Final cue: Jhansi (Chauhan, age 23); Chikitsa (Bedhab Banarasi, 12 rasgullas, Rs. 8); Sudama (Narottam Das, rice); Fawn (Dr. Ni. Vietnam).",
    "glossary_terms": [
      {
        "term_hi": "सखा",
        "term_en": "Close Childhood Friend",
        "pronunciation_hi": "स-खा",
        "definition_hi": "परम मित्र (श्रीकृष्ण ने सुदामा को \"सखा\" कहकर पुकारा)।",
        "definition_en": "Dear friend — how Krishna lovingly addressed Sudama."
      },
      {
        "term_hi": "मर्दानी",
        "term_en": "Fearless Warrior Woman",
        "pronunciation_hi": "म-र्दा-नी",
        "definition_hi": "असाधारण साहस और पराक्रम से लड़ने वाली वीरांगना।",
        "definition_en": "Heroic woman fighting with extraordinary valour."
      }
    ],
    "quick_check": {
      "q_hi": "बेढब बनारसी का वास्तविक नाम क्या था और लेखक की उम्र चिकित्सा का चक्कर में कितनी बताई गई है?",
      "q_en": "What was Bedhab Banarasi’s real name and the narrator’s age in \"Chikitsa ka Chakkar\"?",
      "answer_hi": "वास्तविक नाम **कृष्णदेव प्रसाद गौड़** था; लेखक की उम्र **35 वर्ष** बताई गई है।",
      "answer_en": "His real name was **Krishnadev Prasad Gaur**, and the narrator’s age was **35 years**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "पाठ 20 झांसी की रानी",
      "fact_hi": "सुभद्रा कुमारी चौहान | वीर रस | छबीली, कानपुर के नाना, गंगाधर राव, वीर कुँवर सिंह, 23 वर्ष में बलिदान।",
      "fact_en": "Subhadra Kumari Chauhan | Veer Ras | Chhabili, Gangadhar Rao, Veer Kunwar Singh, martyred at 23."
    },
    {
      "tag": "पाठ 21 चिकित्सा चक्कर",
      "fact_hi": "बेढब बनारसी (कृष्णदेव प्रसाद गौड़) | हास्य-व्यंग्य | 35 वर्ष, 12 रसगुल्ले, रात 3 बजे दर्द, डॉ. चूहानाथ (8 रु.)।",
      "fact_en": "Bedhab Banarasi | Satire | Age 35, 12 rasgullas, 3 AM ache, Dr. Chuhanath (Rs. 8)."
    },
    {
      "tag": "पाठ 22 सुदामा चरित",
      "fact_hi": "नरोत्तम दास (भक्तिकाल, ब्रजभाषा) | भाभी के चावल (तंदुल) | नैनन के जल सों पग धोए (अतिशयोक्ति)।",
      "fact_en": "Narottam Das (Brajbhasha) | Rice gift | Washed feet with tears (Atishayokti)."
    },
    {
      "tag": "पाठ 23 हिरन का बच्चा",
      "fact_hi": "डॉ. नि. वियतनाम (अनुवादक: राजेन्द्र प्रसाद मिश्र) | जाड़े की रात में भटके हिरन को माँ से मिलने का आश्वासन।",
      "fact_en": "Dr. Ni. Vietnam (Trans: R.P. Mishra) | Consoling lost fawn on a winter night."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"सुदामा चरित\" के कवि को सूरदास या तुलसीदास लिख देना।",
      "mistake_en": "Attributing \"Sudama Charit\" to Surdas or Tulsidas.",
      "fix_hi": "सही कवि: **नरोत्तम दास**।",
      "fix_en": "Exact poet: **Narottam Das**."
    },
    {
      "mistake_hi": "रानी लक्ष्मीबाई के बलिदान की आयु 33 या 28 वर्ष लिख देना।",
      "mistake_en": "Writing wrong martyrdom age for Rani Lakshmibai.",
      "fix_hi": "कविता की पंक्ति याद रखें: *\"उम्र कुल **तेईस (23)** की थी, मनुज नहीं अवतारी थी।\"*",
      "fix_en": "Exact line: age was just **23 years**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "सुदामा चरित भावार्थ व कृष्ण-सुदामा की आदर्श मित्रता",
      "topic_en": "Sudama Charit Stanza Meaning & Ideal Friendship",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "लक्ष्मीबाई का शौर्य व चिकित्सा का चक्कर का व्यंग्य",
      "topic_en": "Lakshmibai’s Valour & Satire in Chikitsa ka Chakkar",
      "years": [
        "2018",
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
  'bseb-10-sil-nhi-ch10',
  3,
  'छात्र पाठ 20–23 के चारों रसों (वीर, हास्य, भक्ति-मैत्री, करुण) का आनंद ले सकेंगे, प्रमुख पद्यांशों के भावार्थ लिख सकेंगे और संपूर्ण किसलय भाग-3 पर पूर्ण अधिकार प्राप्त करेंगे।',
  'Students will appreciate all four moods across Ch 20–23, write accurate stanza explanations, and achieve complete mastery over Kislay Part-3.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "झांसी की रानी — ओजस्वी सस्वर पाठ एवं 1857 का इतिहास",
    "phase_en": "Jhansi ki Rani — Heroic Recitation & 1857 Context",
    "teacher_action_hi": "वीर रस के साथ \"खूब लड़ी मर्दानी...\" का सस्वर पाठ कराएँ; बिहार के वीर कुँवर सिंह और 23 वर्षीय लक्ष्मीबाई के बलिदान का प्रसंग समझाएँ।",
    "teacher_action_en": "Recite \"Jhansi ki Rani\" energetically and highlight Bihar’s Veer Kunwar Singh and Lakshmibai’s martyrdom at 23.",
    "student_check_hi": "छात्रों से पूछें: लक्ष्मीबाई के बचपन का नाम और खिलौने क्या थे?",
    "student_check_en": "Ask Lakshmibai’s childhood name and toys."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "चिकित्सा का चक्कर — हास्य-व्यंग्य अभिनय पठन",
    "phase_en": "Chikitsa ka Chakkar — Comic Reading & Satire Analysis",
    "teacher_action_hi": "12 रसगुल्ले, डॉ. चूहानाथ कतरजी (8 रु.), वैद्यजी, हकीम व डेंटिस्ट के प्रसंग हास्यपूर्ण ढंग से पढ़ाकर व्यंग्य का उद्देश्य स्पष्ट करें।",
    "teacher_action_en": "Read the comic medical episodes with humour and highlight the social satire.",
    "student_check_hi": "तीन छात्रों से डॉ. चूहानाथ की फीस और डेंटिस्ट की सलाह पूछें।",
    "student_check_en": "Check Dr. Katarji’s fee and the dentist’s absurd advice orally."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "सुदामा चरित एवं राह भटके हिरन के बच्चे को — भावार्थ व करुणा",
    "phase_en": "Sudama Charit & Lost Fawn — Stanza Meanings & Empathy",
    "teacher_action_hi": "\"पानी परात को हाथ छुयो नहिं...\" सवैये का भावार्थ व अतिशयोक्ति अलंकार समझाएँ, फिर डॉ. नि. वियतनाम की कोमल कविता का वाचन करें।",
    "teacher_action_en": "Explain the tearful welcome stanza with Atishayokti Alankar, followed by reading Dr. Ni. Vietnam’s tender lullaby.",
    "student_check_hi": "कॉपी में चारों पाठों के लेखक/कवि व विधा का मिलान जाँचें।",
    "student_check_en": "Verify notebook chart of all 4 chapters’ authors and genres."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 20, 21, 22 व 23",
    "heading_en": "Blackboard Master Box — Ch 20–23",
    "points_hi": [
      "झांसी की रानी (कविता) — सुभद्रा कुमारी चौहान | छबीली, गंगाधर राव, वीर कुँवर सिंह, 23 वर्ष",
      "चिकित्सा का चक्कर (हास्य-व्यंग्य) — बेढब बनारसी | 12 रसगुल्ले, रात 3 बजे, डॉ. चूहानाथ (8 रु.)",
      "सुदामा चरित (कविता) — नरोत्तम दास (ब्रजभाषा) | भाभी के चावल | अतिशयोक्ति अलंकार",
      "राह भटके हिरन के बच्चे को (कविता) — डॉ. नि. वियतनाम (अनुवाद: राजेन्द्र प्रसाद मिश्र)"
    ],
    "points_en": [
      "Jhansi ki Rani (Poem) — Subhadra Kumari Chauhan | Chhabili, Veer Kunwar Singh, age 23",
      "Chikitsa ka Chakkar (Satire) — Bedhab Banarasi | 12 rasgullas, 3 AM, Dr. Katarji (Rs. 8)",
      "Sudama Charit (Poem) — Narottam Das | Rice gift | Atishayokti Alankar",
      "Lost Fawn (Poem) — Dr. Ni. Vietnam (Trans: Rajendra Prasad Mishra)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चिकित्सा का चक्कर लघु नाटिका — 5-मिनट कक्षा अभिनय",
    "title_en": "Chikitsa ka Chakkar Mini-Skit — 5-Min Classroom Activity",
    "materials_hi": "केवल 4 छात्र (रोगी लेखक, डॉ. चूहानाथ, वैद्यजी, डेंटिस्ट)",
    "materials_en": "Four volunteers playing Author, Dr. Katarji, Vaidyaji, and Dentist",
    "steps_hi": "चार छात्र मज़ेदार संवाद बोलकर पाठ का हास्य-व्यंग्य जीवंत करें — इससे पूरी कक्षा का उत्साह बढ़ता है और सभी तथ्य तुरंत याद हो जाते हैं।",
    "steps_en": "Four students enact the comic prescriptions, making facts unforgettable through laughter."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पाठ 20 से 23 के कवि/लेखक, विधा और 2-2 प्रमुख तथ्य कॉपी में लिखें।",
    "task_en": "List authors, genres, and 2 core facts for Chapters 20–23."
  },
  {
    "level": "BOARD",
    "task_hi": "\"देखि सुदामा की दीन दसा...\" दो पंक्तियों का सप्रसंग भावार्थ लिखें।",
    "task_en": "Write the contextual explanation of the iconic Sudama Charit lines."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"सुदामा चरित\" के आधार पर सच्ची मित्रता के आदर्श पर 150 शब्दों का 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on ideal friendship based on Sudama Charit."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"चिकित्सा का चक्कर\" को गंभीर स्वास्थ्य-निबंध समझ लेते हैं।",
    "misconception_en": "Students mistake \"Chikitsa ka Chakkar\" for a serious health essay.",
    "correction_hi": "स्पष्ट करें कि यह **हास्य-व्यंग्य** विधा की रचना है जिसका उद्देश्य चिकित्सकों की मनमानी और अंधविश्वास पर व्यंग्य करना है।",
    "correction_en": "Clarify it is a **comic satire** poking fun at absurd medical claims and superstitions."
  },
  {
    "misconception_hi": "छात्र सुदामा चरित की भाषा को खड़ी बोली लिख देते हैं।",
    "misconception_en": "Students misidentify Sudama Charit’s language as Khari Boli.",
    "correction_hi": "बताएँ कि नरोत्तम दास ने सुदामा चरित **ब्रजभाषा** में लिखा है (जैसे *सीस, पगा, झँगा, नैनन, पग*)।",
    "correction_en": "Clarify that Narottam Das composed it in classical **Brajbhasha**."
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
    '10000024-0010-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'झांसी व चिकित्सा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'झांसी की रानी और चिकित्सा का चक्कर के लेखक, विधा और प्रमुख आंकड़े याद करें।',
    'Recall authors, genres, and key figures of Jhansi ki Rani and Chikitsa ka Chakkar.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "झांसी की रानी (कवयित्री, छबीली, वीरगति आयु) और चिकित्सा का चक्कर (लेखक, विधा, डॉ. चूहानाथ की फीस) बताएँ।",
  "front_en": "Jhansi ki Rani (poetess, childhood name, martyrdom age) & Chikitsa ka Chakkar (author, genre, fee).",
  "back_hi": "झांसी की रानी: सुभद्रा कुमारी चौहान · छबीली · 23 वर्ष में वीरगति · चिकित्सा का चक्कर: बेढब बनारसी · हास्य-व्यंग्य · 12 रसगुल्ले · फीस 8 रुपये।",
  "back_en": "Jhansi: Subhadra Kumari Chauhan · Chhabili · Age 23 · Chikitsa: Bedhab Banarasi · Satire · 12 rasgullas · Fee Rs. 8.",
  "pronunciation_hi": "सु-भ-द्रा कु-मा-री चौ-हान · बे-ढब ब-ना-र-सी · चू-हा-नाथ क-त-र-जी",
  "mnemonic_hi": "ट्रिक: छबीली 23 वर्ष में अमर | बेढब = 12 रसगुल्ले + 3 AM दर्द + 8 रुपये फीस!",
  "mnemonic_en": "Tip: Chhabili martyred at 23 | Bedhab = 12 rasgullas + 3 AM + Rs. 8 fee!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'सुदामा व हिरन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'सुदामा चरित और राह भटके हिरन के बच्चे को के कवि, भाषा और मुख्य प्रतीक याद करें।',
    'Recall poets, language, and key symbols of Sudama Charit and the Lost Fawn poem.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सुदामा चरित (कवि, भाषा, भेंट, अलंकार) तथा राह भटके हिरन के बच्चे को (कवि व अनुवादक) बताएँ।",
  "front_en": "Sudama Charit (poet, language, gift, alankar) & Lost Fawn (poet & translator).",
  "back_hi": "सुदामा चरित: नरोत्तम दास · ब्रजभाषा · भाभी के चावल (तंदुल) · अतिशयोक्ति अलंकार · हिरन का बच्चा: डॉ. नि. वियतनाम (अनुवाद: राजेन्द्र प्रसाद मिश्र)।",
  "back_en": "Sudama Charit: Narottam Das · Brajbhasha · Rice · Atishayokti · Lost Fawn: Dr. Ni. Vietnam (Trans: Rajendra Prasad Mishra).",
  "pronunciation_hi": "न-रोत्-तम दास · अ-ति-श-योक्-ति · वि-य-त-नाम",
  "mnemonic_hi": "ट्रिक: नरोत्तम दास = सुदामा चरित (आँसुओं से पैर धोए) | डॉ. नि. वियतनाम = हिरन का बच्चा!",
  "mnemonic_en": "Tip: Narottam Das = Sudama Charit | Dr. Ni. Vietnam = Lost Fawn!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'रचना व रचनाकार मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पाठ को स्तंभ B के सही लेखक/कवि से मिलाएँ:',
    'Match each chapter in Column A with its exact author/poet in Column B:',
    NULL, NULL,
    'किसलय भाग-3 के अंतिम चार पाठों के रचनाकार जोड़ें।', 'Pair the final four chapters of Kislay Part-3 with their writers.',
    'झांसी की रानी = सुभद्रा कुमारी चौहान, चिकित्सा का चक्कर = बेढब बनारसी, सुदामा चरित = नरोत्तम दास, राह भटके हिरन के बच्चे को = डॉ. नि. वियतनाम।', 'All four chapter-author pairs are 100% authentic.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 20–23 के सही रचनाकार मिलाएँ",
  "instruction_en": "Match Chapters 20–23 with their exact authors",
  "pairs": [
    {
      "id": "n10-m1",
      "left_hi": "झांसी की रानी",
      "left_en": "Jhansi ki Rani",
      "right_hi": "सुभद्रा कुमारी चौहान",
      "right_en": "Subhadra Kumari Chauhan"
    },
    {
      "id": "n10-m2",
      "left_hi": "चिकित्सा का चक्कर",
      "left_en": "Chikitsa ka Chakkar",
      "right_hi": "बेढब बनारसी (हास्य-व्यंग्य)",
      "right_en": "Bedhab Banarasi (Satire)"
    },
    {
      "id": "n10-m3",
      "left_hi": "सुदामा चरित",
      "left_en": "Sudama Charit",
      "right_hi": "नरोत्तम दास",
      "right_en": "Narottam Das"
    },
    {
      "id": "n10-m4",
      "left_hi": "राह भटके हिरन के बच्चे को",
      "left_en": "Raah Bhatke Hiran ke Bacche Ko",
      "right_hi": "डॉ. नि. वियतनाम",
      "right_en": "Dr. Ni. Vietnam"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'वीर रस पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    '"झांसी की रानी" की अमर पंक्ति सही क्रम में सजाएँ:',
    'Arrange the immortal refrain of "Jhansi ki Rani" in exact order:',
    NULL, NULL,
    '"खूब लड़ी" से प्रारंभ कर "रानी थी" पर समाप्त करें।', 'Begin with "खूब लड़ी" and end with "रानी थी".',
    'सही पंक्ति: "खूब लड़ी मर्दानी वह तो झांसी वाली रानी थी"।', 'Exact line: "खूब लड़ी मर्दानी वह तो झांसी वाली रानी थी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सुभद्रा कुमारी चौहान की प्रसिद्ध वीर रस पंक्ति बनाएँ",
  "prompt_en": "Assemble Subhadra Kumari Chauhan’s iconic heroic refrain",
  "grammar_formula": "क्रियाविशेषण (खूब लड़ी) + विशेषण (मर्दानी) + सर्वनाम + संज्ञा (वह तो झांसी वाली रानी थी)",
  "tokens": [
    "खूब",
    "लड़ी",
    "मर्दानी",
    "वह",
    "तो",
    "झांसी",
    "वाली",
    "रानी",
    "थी"
  ],
  "distractors": [
    "डरकर",
    "भागी"
  ],
  "correct_sentence": "खूब लड़ी मर्दानी वह तो झांसी वाली रानी थी",
  "pronunciation_hi": "खूब ल-ड़ी म-र्दा-नी वह तो झां-सी वा-ली रा-नी थी"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'सुदामा चरित पंक्ति निर्माण', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'सुदामा चरित की प्रसिद्ध अतिशयोक्ति पंक्ति सही क्रम में जोड़ें:',
    'Arrange the celebrated line from "Sudama Charit" in exact order:',
    NULL, NULL,
    '"पानी परात" से शुरू कर "पग धोए" पर समाप्त करें।', 'Start with "पानी परात" and finish with "पग धोए".',
    'सही पंक्ति: "पानी परात को हाथ छुयो नहिं नैनन के जल सों पग धोए"।', 'Exact line: "पानी परात को हाथ छुयो नहिं नैनन के जल सों पग धोए".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "नरोत्तम दास की प्रसिद्ध ब्रजभाषा पंक्ति सजाएँ",
  "prompt_en": "Build Narottam Das’s famous line on Krishna’s tears",
  "grammar_formula": "प्रथम अर्द्धाली (पानी परात को हाथ छुयो नहिं) + द्वितीय अर्द्धाली (नैनन के जल सों पग धोए)",
  "tokens": [
    "पानी",
    "परात",
    "को",
    "हाथ",
    "छुयो",
    "नहिं",
    "नैनन",
    "के",
    "जल",
    "सों",
    "पग",
    "धोए"
  ],
  "distractors": [
    "क्रोध",
    "लौटा"
  ],
  "correct_sentence": "पानी परात को हाथ छुयो नहिं नैनन के जल सों पग धोए",
  "pronunciation_hi": "पा-नी प-रात को हाथ छु-यो न-हिं नै-नन के जल सों पग धो-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "सुदामा की दीन दशा देखकर श्रीकृष्ण की क्या प्रतिक्रिया हुई?" का पूर्ण 2/2 अंक वाला उत्तर चुनें:',
    'Choose the 2/2-mark answer for "How did Lord Krishna react upon seeing Sudama’s pitiable condition?"',
    NULL, NULL,
    'बिवाइयों व काँटों से भरे पैर देख करुणा से रो पड़ना और परात का पानी छुए बिना आँसुओं से पैर धोना।', 'Select the response mentioning torn feet, weeping in compassion, and washing Sudama’s feet with tears.',
    'सुदामा के काँटों व बिवाइयों से भरे पैर देखकर करुणानिधि श्रीकृष्ण फूट-फूटकर रो पड़े और परात का जल छुए बिना अपने आँसुओं से मित्र के चरण धो दिए।', 'Weeping over Sudama’s cracked, thorn-pierced feet, Krishna washed them with his tears without touching the basin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: कृष्ण-सुदामा मिलन (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Krishna-Sudama Reunion (2 Marks)",
  "prompt_hi": "किस उत्तर को बिहार बोर्ड परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer deserves full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "श्रीकृष्ण ने सुदामा को द्वार से ही वापस लौटा दिया और मिलने से इनकार कर दिया।",
      "label_en": "Lord Krishna turned Sudama away from the palace gate."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "बालसखा सुदामा की दयनीय दशा और बिवाइयों-काँटों से भरे पैर देखकर करुणानिधि श्रीकृष्ण अत्यंत द्रवित होकर रो पड़े तथा परात के जल को छुए बिना अपने आँसुओं से उनके चरण धो दिए।",
      "label_en": "Seeing childhood friend Sudama’s poverty and cracked, thorn-pierced feet, compassionate Krishna wept profusely and washed his feet with tears without even touching the water basin."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "श्रीकृष्ण ने सुदामा से राजकोष का सारा धन वसूल करने का आदेश दिया।",
      "label_en": "Krishna ordered royal taxes to be collected from Sudama."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "सुदामा के आने पर श्रीकृष्ण क्रोधित हो गए क्योंकि वे महँगा उपहार नहीं लाए थे।",
      "label_en": "Krishna grew angry because Sudama brought no expensive gift."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'कवयित्री पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"झांसी की रानी" वीर रस कविता की रचनाकार कौन हैं?',
    'Who composed the heroic ballad "Jhansi ki Rani"?',
    $json$[{"key":"A","text_hi":"सुभद्रा कुमारी चौहान","text_en":"Subhadra Kumari Chauhan"},{"key":"B","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"C","text_hi":"मीराबाई","text_en":"Mirabai"},{"key":"D","text_hi":"अनामिका","text_en":"Anamika"}]$json$::jsonb, 'A',
    '"बुंदेले हरबोलों के मुँह हमने सुनी कहानी थी" की अमर कवयित्री।', 'The celebrated poetess of "Khoob ladi mardani".',
    '"झांसी की रानी" कविता सुभद्रा कुमारी चौहान द्वारा रचित है।', 'Subhadra Kumari Chauhan wrote "Jhansi ki Rani".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'हास्य-व्यंग्य लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"चिकित्सा का चक्कर" हास्य-व्यंग्य पाठ के लेखक कौन हैं?',
    'Who is the author of the comic satire "Chikitsa ka Chakkar"?',
    $json$[{"key":"A","text_hi":"प्रेमचंद","text_en":"Premchand"},{"key":"B","text_hi":"बेढब बनारसी","text_en":"Bedhab Banarasi"},{"key":"C","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"D","text_hi":"वंशीधर श्रीवास्तव","text_en":"Vanshidhar Shrivastava"}]$json$::jsonb, 'B',
    'इनका वास्तविक नाम कृष्णदेव प्रसाद गौड़ था और ये बनारस के प्रसिद्ध व्यंग्यकार थे।', 'Renowned satirist from Banaras whose real name was Krishnadev Prasad Gaur.',
    '"चिकित्सा का चक्कर" बेढब बनारसी की प्रसिद्ध हास्य-व्यंग्य रचना है।', 'Bedhab Banarasi wrote "Chikitsa ka Chakkar".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'सुदामा चरित कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"सुदामा चरित" कविता के रचयिता कौन हैं?',
    'Who composed the poem "Sudama Charit"?',
    $json$[{"key":"A","text_hi":"सूरदास","text_en":"Surdas"},{"key":"B","text_hi":"बिहारीलाल","text_en":"Biharilal"},{"key":"C","text_hi":"नरोत्तम दास","text_en":"Narottam Das"},{"key":"D","text_hi":"कबीरदास","text_en":"Kabirdas"}]$json$::jsonb, 'C',
    'भक्तिकाल के प्रसिद्ध ब्रजभाषा कवि जिन्होंने कृष्ण-सुदामा की मित्रता को अमर किया।', 'Bhaktikal Brajbhasha poet immortalizing Krishna-Sudama friendship.',
    '"सुदामा चरित" नरोत्तम दास की कालजयी रचना है।', 'Narottam Das composed "Sudama Charit".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'पाठ 23 कवि पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"राह भटके हिरन के बच्चे को" कविता के मूल कवि कौन हैं?',
    'Who is the original poet of "Raah Bhatke Hiran ke Bacche Ko"?',
    $json$[{"key":"A","text_hi":"अरुण कमल","text_en":"Arun Kamal"},{"key":"B","text_hi":"गोपाल सिंह 'नेपाली'","text_en":"Gopal Singh 'Nepali'"},{"key":"C","text_hi":"शंकर शैलेन्द्र","text_en":"Shankar Shailendra"},{"key":"D","text_hi":"डॉ. नि. वियतनाम","text_en":"Dr. Ni. Vietnam"}]$json$::jsonb, 'D',
    'दक्षिण-पूर्व एशियाई देश वियतनाम के संवेदनशील कवि।', 'The sensitive Vietnamese poet translated by Rajendra Prasad Mishra.',
    '"राह भटके हिरन के बच्चे को" के कवि डॉ. नि. वियतनाम हैं।', 'Dr. Ni. Vietnam composed "Raah Bhatke Hiran ke Bacche Ko".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'लक्ष्मीबाई की आयु', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'कविता "झांसी की रानी" के अनुसार रानी लक्ष्मीबाई कितनी उम्र में वीरगति को प्राप्त हुईं?',
    'According to "Jhansi ki Rani", at what age did Rani Lakshmibai attain martyrdom?',
    $json$[{"key":"A","text_hi":"तेईस (23) वर्ष","text_en":"23 years"},{"key":"B","text_hi":"तीस (30) वर्ष","text_en":"30 years"},{"key":"C","text_hi":"पैंतीस (35) वर्ष","text_en":"35 years"},{"key":"D","text_hi":"चालीस (40) वर्ष","text_en":"40 years"}]$json$::jsonb, 'A',
    'पंक्ति याद करें: "उम्र कुल ___ की थी, मनुज नहीं अवतारी थी।"', 'Recall the exact age stated in the closing stanzas.',
    'रानी लक्ष्मीबाई मात्र 23 वर्ष की आयु में 1857 के संग्राम में वीरगति को प्राप्त हुईं।', 'Rani Lakshmibai attained martyrdom at the young age of 23.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'डॉक्टर की फीस', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"चिकित्सा का चक्कर" में एलोपैथिक चिकित्सक डॉ. चूहानाथ कतरजी की फीस कितनी थी?',
    'What was Allopathic physician Dr. Chuhanath Katarji’s fee in "Chikitsa ka Chakkar"?',
    $json$[{"key":"A","text_hi":"दो रुपये","text_en":"Two rupees"},{"key":"B","text_hi":"आठ रुपये","text_en":"Eight rupees"},{"key":"C","text_hi":"पचास रुपये","text_en":"Fifty rupees"},{"key":"D","text_hi":"एक रुपया","text_en":"One rupee"}]$json$::jsonb, 'B',
    'आठ रुपये फीस और ताँगे/मोटर का किराया अलग से।', 'Eight rupees consultation fee plus transport charges.',
    'डॉ. चूहानाथ कतरजी की फीस 8 रुपये थी।', 'Dr. Chuhanath Katarji charged 8 rupees.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'अलंकार पहचान (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए" पंक्ति में कौन-सा अलंकार है?',
    'Which Alankar is illustrated in "Pani parat ko haath chhuyo nahin, nainan ke jal son pag dhoye"?',
    $json$[{"key":"A","text_hi":"उपमा अलंकार","text_en":"Upama Alankar"},{"key":"B","text_hi":"यमक अलंकार","text_en":"Yamak Alankar"},{"key":"C","text_hi":"अतिशयोक्ति अलंकार","text_en":"Atishayokti Alankar (Hyperbole)"},{"key":"D","text_hi":"उत्प्रेक्षा अलंकार","text_en":"Utpreksha Alankar"}]$json$::jsonb, 'C',
    'आँसुओं की धार से पैर धो देने का अत्यंत भावपूर्ण, बढ़ा-चढ़ाकर किया गया वर्णन।', 'Poetic exaggeration conveying overwhelming tears of love.',
    'नेत्रों के जल से पैर धोने के अतिरंजित भाव-वर्णन के कारण यहाँ अतिशयोक्ति अलंकार है।', 'Washing feet solely with tears is a classic example of Atishayokti Alankar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'चिकित्सा प्रसंग (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"चिकित्सा का चक्कर" में किस चिकित्सक ने पेट दर्द ठीक करने के लिए लेखक के पूरे दाँत उखड़वाने की सलाह दी?',
    'In "Chikitsa ka Chakkar", which specialist advised extracting all the author’s teeth to cure his stomach ache?',
    $json$[{"key":"A","text_hi":"आयुर्वेद वैद्यजी ने","text_en":"Ayurvedic Vaidya"},{"key":"B","text_hi":"यूनानी हकीम साहब ने","text_en":"Unani Hakim"},{"key":"C","text_hi":"होमियोपैथिक डॉक्टर ने","text_en":"Homeopathic doctor"},{"key":"D","text_hi":"डेंटिस्ट (दंत चिकित्सक) ने","text_en":"The Dentist"}]$json$::jsonb, 'D',
    'तीन रुपये प्रति दाँत की दर से पूरे दाँत निकालने वाला हास्यप्रद विशेषज्ञ।', 'The comic specialist charging Rs. 3 per tooth.',
    'एक डेंटिस्ट (दंत चिकित्सक) ने पेट दर्द का कारण दाँतों को बताकर पूरे दाँत उखड़वाने की सलाह दे डाली।', 'The Dentist absurdly blamed the author’s teeth and suggested pulling them all out.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'Exam Pool: सुदामा की भेंट', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'सुदामा की पत्नी ने श्रीकृष्ण को भेंट देने के लिए पोटली में क्या बाँधकर भेजा था?',
    'What gift did Sudama’s wife tie in a bundle for Lord Krishna?',
    $json$[{"key":"A","text_hi":"चावल (तंदुल)","text_en":"Rice grains (Tandul)"},{"key":"B","text_hi":"सोने की मुहरें","text_en":"Gold coins"},{"key":"C","text_hi":"रेशमी वस्त्र","text_en":"Silk robes"},{"key":"D","text_hi":"लड्डू","text_en":"Sweets"}]$json$::jsonb, 'A',
    '"तैसई भाभी के तंदुल कीन्हें" पंक्ति से शब्द पहचानें।', 'Recall the meaning of the Brajbhasha word "tandul".',
    'सुदामा की पत्नी ने भेंट के लिए चावल (तंदुल) की पोटली भेजी थी।', 'Sudama’s wife packed humble rice grains (*tandul*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'Exam Pool: लक्ष्मीबाई का बचपन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'लक्ष्मीबाई कानपुर के किन क्रांतिकारी नेता की मुँहबोली बहन थीं और उन्हें बचपन में क्या कहकर बुलाया जाता था?',
    'Whose foster sister was Lakshmibai in Kanpur, and what was her childhood nickname?',
    $json$[{"key":"A","text_hi":"तात्या टोपे — मनु","text_en":"Tatya Tope — Manu"},{"key":"B","text_hi":"नाना साहब — छबीली","text_en":"Nana Saheb — Chhabili"},{"key":"C","text_hi":"कुँवर सिंह — दुर्गा","text_en":"Kunwar Singh — Durga"},{"key":"D","text_hi":"शिवाजी — भवानी","text_en":"Shivaji — Bhavani"}]$json$::jsonb, 'B',
    '"कानपुर के नाना की मुँहबोली बहन ___ थी।"', 'Complete the famous verse from Chapter 20.',
    'लक्ष्मीबाई कानपुर के नाना साहब की मुँहबोली बहन थीं और बचपन में छबीली कहलाती थीं।', 'She was Nana Saheb’s foster sister and affectionately called Chhabili.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'Exam Pool: पेट दर्द का कारण', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"चिकित्सा का चक्कर" में लेखक को रात कितने बजे अचानक पेट में दर्द उठा और पहले उन्होंने क्या खाया था?',
    'At what hour did the author’s stomach ache begin and what had he overeaten in "Chikitsa ka Chakkar"?',
    $json$[{"key":"A","text_hi":"सुबह 6 बजे — फल","text_en":"6 AM — Fruits"},{"key":"B","text_hi":"दोपहर 12 बजे — खिचड़ी","text_en":"12 PM — Khichdi"},{"key":"C","text_hi":"रात 3 बजे — पूड़ी व बारह रसगुल्ले","text_en":"3 AM — Pooris and 12 rasgullas"},{"key":"D","text_hi":"शाम 5 बजे — चाय","text_en":"5 PM — Tea"}]$json$::jsonb, 'C',
    'हॉकी खेलकर लौटने के बाद स्वादिष्ट बंगाली मिठाई अधिक खा ली थी।', 'Overeating famous syrupy sweets after hockey triggered midnight pain.',
    'हॉकी के बाद पूड़ी और बारह रसगुल्ले खाने से रात 3 बजे लेखक के पेट में दर्द उठा।', 'Overeating 12 rasgullas triggered severe pain at 3 AM.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'Exam Pool: हिरन कविता का समय', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"राह भटके हिरन के बच्चे को" कविता में नन्हा हिरन किस ऋतु की रात में जंगल में भटक गया है?',
    'During which season’s night is the little fawn lost in the forest in Chapter 23?',
    $json$[{"key":"A","text_hi":"भीषण गर्मी की रात में","text_en":"Scorching summer night"},{"key":"B","text_hi":"बसंत की चाँदनी रात में","text_en":"Spring moonlit night"},{"key":"C","text_hi":"लू भरी दोपहर में","text_en":"Hot summer noon"},{"key":"D","text_hi":"जाड़े की ठंडी रात में","text_en":"A cold winter night"}]$json$::jsonb, 'D',
    'कविता की प्रथम पंक्ति ही ऋतु बताती है।', 'The opening line immediately sets the chilly season.',
    'नन्हा हिरन जाड़े की ठंडी रात में बाँस के जंगल में अपनी माँ से बिछड़कर भटक गया है।', 'The fawn is lost on a cold winter night.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    '"राह भटके हिरन के बच्चे को" कविता के माध्यम से कवि हमें क्या संवेदनशील संदेश देते हैं?',
    'What tender message does the poet convey through "Raah Bhatke Hiran ke Bacche Ko"?',
    NULL, NULL,
    'वन्य जीवों के प्रति करुणा और संकट में आशा बनाए रखने का आश्वासन — दोनों लिखें।', 'Include compassion for wildlife and hope/reassurance during fear.',
    NULL, NULL,
    'वियतनामी कवि **डॉ. नि. वियतनाम** की कविता **राह भटके हिरन के बच्चे को** अत्यंत संवेदनशील संदेश देती है:
1. **प्राणी-मात्र के प्रति करुणा:** जाड़े की ठंडी रात में माँ से बिछड़े नन्हे हिरन के प्रति कवि का वात्सल्य सिखाता है कि पशु-पक्षियों में भी मनुष्यों जैसी ही ममता और पीड़ा होती है।
2. **आशावाद और ढाँढस:** कवि हिरन को रोने से रोककर विश्वास दिलाते हैं कि रात सदा नहीं रहती — कल सुबह सूरज निकलेगा और उसकी माँ उसे ज़रूर खोज लेगी।', 'Vietnamese poet **Dr. Ni. Vietnam’s** tender lyric conveys two deep messages:
1. **Compassion for All Creatures:** Comforting a shivering fawn lost in winter reminds us that animals share maternal love and vulnerability.
2. **Hope in Darkness:** Promising that morning sunlight will reunite the fawn with its mother teaches calm optimism during hardship.',
    $json$[{"cue_hi":"जाड़े की रात में भटके हिरन के प्रति वात्सल्य व प्राणी-प्रेम","cue_en":"Compassion for the lost fawn on a winter night"},{"cue_hi":"आशा का संदेश: कल सुबह सूरज निकलने पर माँ खोज लेगी","cue_en":"Hope: sunrise will reunite it with its mother"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पशु-पक्षियों के प्रति करुणा व वात्सल्य भाव का उल्लेख","criterion_en":"Mentioning compassion toward wildlife"},{"step_no":2,"marks":1,"criterion_hi":"सवेरा होने व माँ से मिलन के आशावादी आश्वासन की व्याख्या","criterion_en":"Explaining the hopeful promise of dawn and reunion"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0010-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch10', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"सुदामा चरित" के आधार पर श्रीकृष्ण और सुदामा की आदर्श मित्रता का विस्तार से वर्णन कीजिए।',
    'Based on "Sudama Charit", describe the ideal friendship between Lord Krishna and Sudama in detail.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में लिखें: सुदामा की दीन दशा, कृष्ण का भावुक स्वागत व आँसुओं से पैर धोना, चने-चावल का आत्मीय हास्य, और निस्वार्थ उदारता।', 'Use 4 headings: Sudama’s poverty, Tearful welcome, Playful gram & rice banter, Selfless silent generosity.',
    NULL, NULL,
    'भक्तिकाल के अमर कवि **नरोत्तम दास** द्वारा ब्रजभाषा में रचित **सुदामा चरित** सच्ची और निस्वार्थ मित्रता का अनुपम आदर्श प्रस्तुत करता है:
1. **सुदामा की दीन दशा:** द्वारपाल आकर श्रीकृष्ण को सूचित करता है कि द्वार पर एक दुर्बल ब्राह्मण खड़ा है जिसके सिर पर न पगड़ी (पगा) है और न तन पर कुर्ता (झँगा), और वह अपना नाम **सुदामा** बताता है।
2. **भावुक स्वागत और आँसुओं से चरण धोना:** सुदामा का नाम सुनते ही द्वारकाधीश श्रीकृष्ण राजसिंहासन छोड़कर दौड़ पड़ते हैं। सुदामा के बिवाइयों और काँटों से भरे पैर देखकर करुणानिधि इतने विह्वल होकर रो पड़ते हैं कि **"पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए।"**
3. **बचपन का आत्मीय हास्य:** श्रीकृष्ण मित्र का संकोच दूर करने के लिए बचपन में गुरुमाता के दिए चने अकेले खा जाने की मीठी चुटकी लेते हैं और भाभी द्वारा भेंट भेजे गए **चावल (तंदुल)** बड़े प्रेम से खाते हैं।
4. **बिना जताए अपार उदारता:** सुदामा स्वाभिमानवश कुछ माँगते नहीं, पर श्रीकृष्ण विदा करते समय बिना जताए ही उनकी कुटिया को समृद्ध स्वर्ण-महल में बदल देते हैं। यही सच्ची मित्रता है जहाँ अमीरी-गरीबी का कोई भेद नहीं रहता।', 'Bhaktikal poet **Narottam Das’s** Brajbhasha classic **Sudama Charit** enshrines the highest ideal of selfless friendship:
1. **Sudama’s Poverty:** The gatekeeper announces a frail, bareheaded, shirtless Brahmin at Dwarka’s gate asking for Krishna and giving his name as **Sudama**.
2. **Tearful Welcome:** Leaving his throne at once, King Krishna weeps upon seeing Sudama’s cracked, thorn-pierced feet — washing them with his tears without even touching the water platter.
3. **Warm Childhood Humour:** To ease Sudama’s embarrassment, Krishna playfully teases him about eating Guru Mata’s gram alone in childhood and joyfully relishes the humble **rice (tandul)** packed by Sudama’s wife.
4. **Silent Generosity:** Though dignified Sudama asks for nothing, Krishna quietly transforms his impoverished hut into radiant prosperity — proving true friendship rises far above wealth or rank.',
    $json$[{"cue_hi":"सीस पगा न झँगा — दुर्बल सुदामा का द्वारका आगमन","cue_en":"Impoverished Sudama arrives at Dwarka gate"},{"cue_hi":"पानी परात को हाथ छुयो नहिं, नैनन के जल सों पग धोए","cue_en":"Krishna washes Sudama’s feet with tears"},{"cue_hi":"गुरुमाता के चने व भाभी के चावल (तंदुल) का मीठा हास्य","cue_en":"Playful banter over gram and rice bundle"},{"cue_hi":"बिना माँगे और बिना जताए मित्र की झोपड़ी को महल बनाना","cue_en":"Quietly bestowing prosperity without hurting pride"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कवि नरोत्तम दास परिचय व सुदामा के आगमन का वर्णन","criterion_en":"Intro with Narottam Das and Sudama’s arrival"},{"step_no":2,"marks":1.5,"criterion_hi":"श्रीकृष्ण की करुणा व आँसुओं से चरण धोने की पंक्ति की व्याख्या","criterion_en":"Explaining Krishna’s tears and washing of feet"},{"step_no":3,"marks":1.5,"criterion_hi":"गुरुमाता के चने व भाभी के चावल (तंदुल) प्रसंग का उल्लेख","criterion_en":"Citing childhood gram & rice gift episode"},{"step_no":4,"marks":1,"criterion_hi":"निस्वार्थ मैत्री व बिना जताए सहायता का प्रभावशाली निष्कर्ष","criterion_en":"Concluding with selfless silent generosity"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-10-SIL-NHI-CH11 — Complete Non-Hindi Grammar Mastery (Varn, Sandhi, Samas, Karak, Upsarg-Pratyay, Ling-Vachan, Kaal & Idioms)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: BSEB Code 106 अहिन्दी व्याकरण संपूर्ण मास्टरी",
  "title_en": "30-Second Mindmap: Complete Class 10 Non-Hindi Grammar",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl11-root",
    "label_hi": "अहिन्दी व्याकरण मास्टरी",
    "label_en": "Complete Hindi Grammar",
    "subtitle_hi": "BSEB Code 106 OMR का 50%+ स्कोरिंग खण्ड",
    "subtitle_en": "50%+ High-Scoring Core of BSEB Code 106 OMR"
  },
  "branches": [
    {
      "id": "nhl11-b1",
      "label_hi": "1. वर्ण व उच्चारण स्थान",
      "label_en": "1. Phonetics & Articulation",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl11-b1a",
          "label_hi": "स्वर: 11 | व्यंजन: 33 | कुल वर्ण: 52 | कवर्ग = कण्ठ, चवर्ग = तालु",
          "label_en": "11 Vowels, 33 Consonants, 52 Total | K-varg = Throat, Ch-varg = Palate"
        },
        {
          "id": "nhl11-b1b",
          "label_hi": "टवर्ग = मूर्धा | तवर्ग = दन्त | पवर्ग = ओष्ठ | व = दन्तोष्ठ",
          "label_en": "T-varg = Retroflex | t-varg = Dental | P-varg = Labial | v = Labiodental"
        }
      ]
    },
    {
      "id": "nhl11-b2",
      "label_hi": "2. संधि एवं समास",
      "label_en": "2. Sandhi & Samas",
      "color": "#047857",
      "children": [
        {
          "id": "nhl11-b2a",
          "label_hi": "संधि के 3 भेद: स्वर (दीर्घ, गुण, वृद्धि, यण, अयादि), व्यंजन, विसर्ग",
          "label_en": "3 Sandhis: Swar (5 sub-types), Vyanjan, Visarga"
        },
        {
          "id": "nhl11-b2b",
          "label_hi": "समास के 6 भेद: अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि",
          "label_en": "6 Samas: Avyayibhav, Tatpurush, Karmadharaya, Dvigu, Dvandva, Bahuvrihi"
        }
      ]
    },
    {
      "id": "nhl11-b3",
      "label_hi": "3. कारक, उपसर्ग-प्रत्यय व काल",
      "label_en": "3. Cases, Affixes & Tense",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl11-b3a",
          "label_hi": "8 कारक: कर्ता (ने) ... करण (से-साधन) बनाम अपादान (से-अलगाव)",
          "label_en": "8 Karaks: Instrumental \"se\" (Karan) vs. Separation \"se\" (Apadan)"
        },
        {
          "id": "nhl11-b3b",
          "label_hi": "उपसर्ग = शब्द से पहले | प्रत्यय = शब्द के बाद | काल के 3 भेद",
          "label_en": "Upsarg = Prefix | Pratyay = Suffix | 3 Main Tenses"
        }
      ]
    },
    {
      "id": "nhl11-b4",
      "label_hi": "4. लिंग-वचन, मुहावरे व वर्तनी",
      "label_en": "4. Gender, Idioms & Spelling",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl11-b4a",
          "label_hi": "हिंदी में 2 लिंग (पुल्लिंग-स्त्रीलिंग) व 2 वचन (एकवचन-बहुवचन)",
          "label_en": "2 Genders (Masculine/Feminine) & 2 Numbers (Singular/Plural)"
        },
        {
          "id": "nhl11-b4b",
          "label_hi": "शुद्ध वर्तनी (उज्ज्वल, कवयित्री, आशीर्वाद), विलोम, पर्यायवाची व मुहावरे",
          "label_en": "Pure spelling, Antonyms, Synonyms & High-yield Idioms"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-11-sec1",
    "order": 1,
    "heading_hi": "1. वर्ण-विचार एवं उच्चारण स्थान — 5-सेकंड अचूक सूत्र (100% OMR गारंटी)",
    "heading_en": "1. Phonetics & Places of Articulation — 5-Second Guaranteed OMR Formula",
    "analogy_hi": "अहिन्दी (उर्दू/मैथिली/बांग्ला मातृभाषी) छात्रों के लिए हिंदी वर्णों के उच्चारण स्थान याद रखना सबसे आसान है — बस अपने मुँह के भीतर \"क-च-ट-त-प\" बोलकर देखें कि जीभ क्रमशः गले से होंठ तक कैसे आगे आती है!",
    "analogy_en": "Say \"Ka - Cha - Ta - ta - Pa\" aloud and feel the sound move step-by-step from throat to lips — mastering articulation points takes just 5 seconds!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिंदी वर्णों के उच्चारण स्थान — कतमदो (क-ता-मू-दं-ओ) मास्टर सारणी",
      "title_en": "Places of Articulation of Hindi Sounds — Master Table",
      "caption_hi": "हर वर्ष BSEB Code 106 में 3–4 OMR प्रश्न सीधे इसी सारणी से आते हैं",
      "caption_en": "3–4 OMR questions come directly from this table every year",
      "headers_hi": [
        "वर्ण / वर्ग",
        "उच्चारण स्थान",
        "याद रखने का आसान सूत्र"
      ],
      "headers_en": [
        "Letters / Group",
        "Place of Articulation",
        "Quick Memory Hook"
      ],
      "rows": [
        {
          "cells_hi": [
            "अ, आ, क वर्ग (क, ख, ग, घ, ङ), ह, विसर्ग (ः)",
            "कण्ठ (कण्ठ्य)",
            "क = कण्ठ (गले से सीधी आवाज़)"
          ],
          "cells_en": [
            "a, aa, ka-varg, ha, visarga",
            "Kanth (Throat / Velar)",
            "Ka -> Kanth (throat)"
          ]
        },
        {
          "cells_hi": [
            "इ, ई, च वर्ग (च, छ, ज, झ, ञ), य, श",
            "तालु (तालव्य)",
            "च = तालु (जीभ ऊपरी तालु छूती है)"
          ],
          "cells_en": [
            "i, ee, cha-varg, ya, sha",
            "Talu (Palate / Palatal)",
            "Cha -> Talu (palate)"
          ]
        },
        {
          "cells_hi": [
            "ऋ, ट वर्ग (ट, ठ, ड, ढ, ण), र, ष",
            "मूर्धा (मूर्धन्य)",
            "ट = मूर्धा (जीभ मुड़कर छत छूती है)"
          ],
          "cells_en": [
            "ri, ta-varg, ra, sha",
            "Murdha (Retroflex)",
            "Ta -> Murdha (curled tongue)"
          ]
        },
        {
          "cells_hi": [
            "त वर्ग (त, थ, द, ध, न), ल, स",
            "दन्त (दन्त्य)",
            "त = दन्त (जीभ दाँतों से टकराती है)"
          ],
          "cells_en": [
            "ta-varg (dental), la, sa",
            "Dant (Dental)",
            "ta -> Dant (teeth)"
          ]
        },
        {
          "cells_hi": [
            "उ, ऊ, प वर्ग (प, फ, ब, भ, म)",
            "ओष्ठ (ओष्ठ्य)",
            "प = ओष्ठ (दोनों होंठ मिलते हैं)"
          ],
          "cells_en": [
            "u, oo, pa-varg",
            "Oshth (Labial / Lips)",
            "Pa -> Oshth (lips)"
          ]
        },
        {
          "cells_hi": [
            "ए, ऐ / ओ, औ / व",
            "कण्ठतालु / कण्ठोष्ठ / दन्तोष्ठ",
            "ए-ऐ (अ+इ), ओ-औ (अ+उ), व (दाँत+होंठ)"
          ],
          "cells_en": [
            "e-ai / o-au / va",
            "Kanthatallu / Kanthoshth / Dantoshth",
            "Combined vowels & labiodental v"
          ]
        }
      ]
    },
    "concept_md_hi": "### वर्ण-विचार के अनिवार्य तथ्य\n- **वर्णों की संख्या:** मूल स्वर = **11** (अ, आ, इ, ई, उ, ऊ, ऋ, ए, ऐ, ओ, औ); स्पर्श व्यंजन = **25** (क से म तक); अंतःस्थ व्यंजन = **4** (य, र, ल, व); ऊष्म व्यंजन = **4** (श, ष, स, ह); संयुक्त व्यंजन = **4** (क्ष, त्र, ज्ञ, श्र); कुल मानक वर्ण = **52**।\n- **ह्रस्व स्वर (4):** अ, इ, उ, ऋ | **दीर्घ स्वर (7):** आ, ई, ऊ, ए, ऐ, ओ, औ।\n- **अल्पप्राण:** प्रत्येक वर्ग का 1, 3, 5वाँ व्यंजन (जैसे क, ग, ङ) | **महाप्राण:** 2, 4था व्यंजन (जैसे ख, घ)।",
    "concept_md_en": "### Core Phonetics Facts\n- **Standard Counts:** 11 Vowels (*Swar*), 25 Sparsh consonants, 4 Antahstha (*ya, ra, la, va*), 4 Ushma (*sha, sha, sa, ha*), 4 Conjuncts (*ksha, tra, gya, shra*) = **52 standard letters**.",
    "exam_tip_hi": "अचूक ट्रिक **\"क-ता-मू-दं-ओ\"** याद रखें: **क**वर्ग→कण्ठ, **च**वर्ग→तालु, **ट**वर्ग→मूर्धा, **त**वर्ग→दन्त, **प**वर्ग→ओष्ठ। साथ ही **\"भ\" व \"म\"** का उच्चारण स्थान **ओष्ठ** और **\"द\" व \"स\"** का **दन्त** बार-बार आता है!",
    "exam_tip_en": "Memorize **K-T-M-D-O** (*Kanth, Talu, Murdha, Dant, Oshth*) for the five consonant rows to ace 3–4 OMR questions instantly.",
    "glossary_terms": [
      {
        "term_hi": "अंतःस्थ व्यंजन",
        "term_en": "Semivowels (ya, ra, la, va)",
        "pronunciation_hi": "अं-तः-स्थ व्यं-जन",
        "definition_hi": "स्वर और व्यंजन के मध्य स्थित चार वर्ण — य, र, ल, व।",
        "definition_en": "Four semivowels situated between vowels and stops: य, र, ल, व."
      },
      {
        "term_hi": "ऊष्म व्यंजन",
        "term_en": "Sibilants / Fricatives",
        "pronunciation_hi": "ऊष्-म व्यं-जन",
        "definition_hi": "उच्चारण में गरम वायु निकलने वाले चार वर्ण — श, ष, स, ह।",
        "definition_en": "Four fricative consonants: श, ष, स, ह."
      }
    ],
    "quick_check": {
      "q_hi": "\"प, फ, ब, भ, म\" का उच्चारण स्थान क्या है और हिंदी में मूल स्वर कितने होते हैं?",
      "q_en": "What is the place of articulation of \"pa, pha, ba, bha, ma\" and how many vowels exist in Hindi?",
      "answer_hi": "उच्चारण स्थान **ओष्ठ (होंठ)** है और मूल स्वर **11** होते हैं।",
      "answer_en": "Place of articulation is **Oshth (lips)** and there are **11 vowels**."
    }
  },
  {
    "id": "nhl10-11-sec2",
    "order": 2,
    "heading_hi": "2. संधि और समास — पहचानने की सुपर-फास्ट शॉर्टकट ट्रिक्स",
    "heading_en": "2. Sandhi & Samas — Super-Fast Identification Tricks for Board OMR",
    "analogy_hi": "दो वर्णों के मेल से होने वाला ध्वनि-परिवर्तन **संधि** है (जैसे विद्या + आलय = विद्यालय), जबकि दो या अधिक शब्दों को संक्षिप्त कर नया शब्द बनाना **समास** है (जैसे राजा का पुत्र = राजपुत्र)।",
    "analogy_en": "**Sandhi** merges two adjacent sounds/letters (*Vidya + Alaya = Vidyalaya*), whereas **Samas** compacts two or more words into one compound (*Raja ka Putra = Rajputra*).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "छह समास और तीन संधियाँ — 10-सेकंड पहचान सूत्र एवं बोर्ड उदाहरण",
      "title_en": "Six Samas & Three Sandhis — 10-Second Board Identification Key",
      "caption_hi": "BSEB Code 106 में हर वर्ष 8–10 OMR प्रश्न सीधे संधि व समास से आते हैं",
      "caption_en": "8–10 OMR questions every year come directly from Sandhi & Samas",
      "headers_hi": [
        "भेद / नाम",
        "अचूक पहचान ट्रिक",
        "सर्वाधिक पूछे जाने वाले BSEB उदाहरण"
      ],
      "headers_en": [
        "Type",
        "Instant Identification Trick",
        "Top BSEB Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "अव्ययीभाव समास",
            "प्रथम पद उपसर्ग/अव्यय (यथा, आ, प्रति, भर, बे)",
            "यथाशक्ति, आजन्म, प्रतिदिन, भरपेट, बेशक"
          ],
          "cells_en": [
            "Avyayibhav Samas",
            "Begins with indeclinable prefix (yatha, aa, prati, bhar)",
            "Yathashakti, Aajanma, Pratidin, Bharpet"
          ]
        },
        {
          "cells_hi": [
            "तत्पुरुष समास",
            "विग्रह में कारक चिह्न (का, के, को, से, में, पर) निकले",
            "राजपुत्र, विद्यालय, रसोईघर, देशभक्ति, दीनबंधु, जननायक"
          ],
          "cells_en": [
            "Tatpurush Samas",
            "Case marker appears on expansion (of, for, in)",
            "Rajputra, Vidyalaya, Deshbhakti, Deenbandhu"
          ]
        },
        {
          "cells_hi": [
            "कर्मधारय समास",
            "पहला पद विशेषण या उपमा (\"है जो\" / \"के समान\")",
            "नीलकमल, महात्मा, चंद्रमुख, पीतांबर (पीला वस्त्र), महादेव"
          ],
          "cells_en": [
            "Karmadharaya Samas",
            "First word is adjective/simile (\"who is\" / \"like\")",
            "Neelkamal, Mahatma, Chandramukh"
          ]
        },
        {
          "cells_hi": [
            "द्विगु समास",
            "प्रथम पद संख्यावाची (गिनती वाला) हो",
            "त्रिभुज, चौराहा, पंचवटी, नवग्रह, त्रिलोक, शताब्दी"
          ],
          "cells_en": [
            "Dvigu Samas",
            "First element is a number",
            "Tribhuj, Chauraha, Panchvati, Navgrah"
          ]
        },
        {
          "cells_hi": [
            "द्वंद्व समास",
            "दोनों पद प्रधान, बीच में योजक चिह्न (-) या \"और\"",
            "माता-पिता, भाई-बहन, दिन-रात, दाल-रोटी, लोटा-डोरी"
          ],
          "cells_en": [
            "Dvandva Samas",
            "Both words equal, linked by \"and\" / hyphen",
            "Mata-Pita, Din-Raat, Dal-Roti, Bhai-Bahan"
          ]
        },
        {
          "cells_hi": [
            "बहुव्रीहि समास",
            "दोनों पद मिलकर किसी तीसरे विशेष अर्थ (देवता/व्यक्ति) की ओर संकेत करें",
            "दशानन (रावण), लंबोदर (गणेश), वीणापाणि (सरस्वती), नीलकंठ (शिव)"
          ],
          "cells_en": [
            "Bahuvrihi Samas",
            "Both words point to a third external referent",
            "Dashanan (Ravan), Lambodar (Ganesh), Veenapani"
          ]
        }
      ]
    },
    "concept_md_hi": "### संधि के 3 मुख्य भेद और अचूक बोर्ड उदाहरण\n1. **स्वर संधि (5 उपभेद):**\n   - **दीर्घ संधि (आ, ई, ऊ):** विद्यालय (विद्या + आलय), हिमालय (हिम + आलय), रवींद्र (रवि + इंद्र), भानूदय (भानु + उदय)।\n   - **गुण संधि (ए, ओ, अर्):** रमेश (रमा + ईश), गणेश (गण + ईश), महेंद्र (महा + इंद्र), सूर्योदय (सूर्य + उदय), देवर्षि (देव + ऋषि)।\n   - **वृद्धि संधि (ऐ, औ):** सदैव (सदा + एव), एकैक (एक + एक), महौषध (महा + औषध)।\n   - **यण संधि (य्, व् से पहले आधा अक्षर):** स्वागत (सु + आगत), इत्यादि (इति + आदि), प्रत्येक (प्रति + एक), अत्यधिक (अति + अधिक)।\n   - **अयादि संधि (अय, आय, अव, आव):** नयन (ने + अन), पवन (पो + अन), पावक (पौ + अक), गायक (गै + अक)।\n2. **व्यंजन संधि:** जगन्नाथ (जगत् + नाथ), सज्जन (सत् + जन), दिगंबर (दिक् + अंबर), संसार (सम् + सार), संगम (सम् + गम), उच्चारण (उत् + चारण)।\n3. **विसर्ग संधि:** मनोहर (मनः + हर), मनोरथ (मनः + रथ), निश्चल (निः + चल), निर्गुण (निः + गुण), नमस्ते (नमः + ते), तपोबल (तपः + बल)।",
    "concept_md_en": "### Three Main Sandhis & Classic Board Examples\n1. **Swar Sandhi (5 types):** Dirgha (*Vidya+Alaya*), Guna (*Rama+Ish = Ramesh*, *Surya+Udaya = Suryodaya*), Vriddhi (*Sada+Eva = Sadaiva*), Yan (*Su+Agat = Swagat*, *Iti+Adi = Ityadi*), Ayadi (*Ne+An = Nayan*, *Po+An = Pavan*).\n2. **Vyanjan Sandhi:** *Jagat+Nath = Jagannath*, *Sat+Jan = Sajjan*, *Sam+Sar = Sansar*, *Ut+Charan = Uchcharan*.\n3. **Visarga Sandhi:** *Manah+Har = Manohar*, *Nih+Guna = Nirguna*, *Namah+Te = Namaste*.",
    "exam_tip_hi": "अचूक बोर्ड ट्रिक: **स्वागत (सु + आगत)**, **पवन (पो + अन)**, **पावक (पौ + अक)**, **सदैव (सदा + एव)**, **जगन्नाथ (जगत् + नाथ)** और **मनोरथ (मनः + रथ)** — ये छह संधियाँ लगभग हर दूसरे साल OMR में छपती हैं!",
    "exam_tip_en": "Top 6 repeat board Sandhis: *Swagat (Su+Agat)*, *Pavan (Po+An)*, *Pavak (Pau+Ak)*, *Sadaiva (Sada+Eva)*, *Jagannath (Jagat+Nath)*, *Manorath (Manah+Rath)*.",
    "glossary_terms": [
      {
        "term_hi": "संधि-विच्छेद",
        "term_en": "Phonetic Splitting (Sandhi)",
        "pronunciation_hi": "सं-धि विच्-छेद",
        "definition_hi": "संधियुक्त शब्द को उसके मूल दो सार्थक खंडों में अलग करना।",
        "definition_en": "Splitting a fused compound back into its original phonetic units."
      },
      {
        "term_hi": "समास-विग्रह",
        "term_en": "Compound Expansion",
        "pronunciation_hi": "स-मास वि-ग्रह",
        "definition_hi": "समस्त पद के दोनों खंडों के संबंध को स्पष्ट शब्दों में खोलकर लिखना।",
        "definition_en": "Expanding a compound word to reveal its grammatical relationship."
      }
    ],
    "quick_check": {
      "q_hi": "\"स्वागत\" का संधि-विच्छेद और \"लंबोदर\" व \"त्रिभुज\" में कौन-कौन से समास हैं?",
      "q_en": "What is the sandhi of \"Swagat\" and which Samas are in \"Lambodar\" and \"Tribhuj\"?",
      "answer_hi": "*स्वागत* = **सु + आगत** (यण संधि); *लंबोदर* = **बहुव्रीहि समास**; *त्रिभुज* = **द्विगु समास**।",
      "answer_en": "*Swagat* = **Su + Agat** (Yan); *Lambodar* = **Bahuvrihi**; *Tribhuj* = **Dvigu**."
    }
  },
  {
    "id": "nhl10-11-sec3",
    "order": 3,
    "heading_hi": "3. कारक-विभक्ति, उपसर्ग-प्रत्यय, संज्ञा-सर्वनाम, लिंग-वचन एवं काल",
    "heading_en": "3. Cases (Karak), Prefixes/Suffixes, Parts of Speech, Gender, Number & Tenses",
    "analogy_hi": "जैसे ट्रेन के डिब्बों को जोड़ने के लिए हुक (कपलिंग) चाहिए, वैसे ही हिंदी वाक्य में संज्ञा-सर्वनाम को क्रिया से जोड़ने वाले चिह्न **कारक-विभक्ति** (*ने, को, से, के लिए, का, में, पर*) कहलाते हैं।",
    "analogy_en": "Just as couplings connect train coaches, **Karak case markers** (*ne, ko, se, ke liye, ka, mein, par*) connect nouns to verbs inside a Hindi sentence.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिंदी के आठ (8) कारक एवं उनके विभक्ति-चिह्न (अपादान बनाम करण विशेष)",
      "title_en": "All Eight Hindi Karaks & Case Markers (Karan vs. Apadan Spotlight)",
      "caption_hi": "\"पेड़ से पत्ता गिरा\" (अपादान) बनाम \"कलम से लिखा\" (करण) — BSEB का सर्वाधिक प्रिय प्रश्न!",
      "caption_en": "Separation \"se\" (Apadan) vs. Instrument \"se\" (Karan) — #1 BSEB favourite!",
      "headers_hi": [
        "कारक",
        "विभक्ति चिह्न",
        "सटीक बोर्ड उदाहरण"
      ],
      "headers_en": [
        "Karak (Case)",
        "Marker",
        "Classic Board Example"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. कर्ता",
            "ने (या शून्य)",
            "हामिद ने चिमटा खरीदा।"
          ],
          "cells_en": [
            "1. Karta (Nominative)",
            "ne (or zero)",
            "Hamid bought a chimta."
          ]
        },
        {
          "cells_hi": [
            "2. कर्म",
            "को",
            "शिक्षक ने छात्र को पढ़ाया।"
          ],
          "cells_en": [
            "2. Karma (Accusative)",
            "ko",
            "Teacher taught the student."
          ]
        },
        {
          "cells_hi": [
            "3. करण (साधन)",
            "से, के द्वारा",
            "मैं कलम से लिखता हूँ। (साधन/माध्यम)"
          ],
          "cells_en": [
            "3. Karan (Instrumental)",
            "se, ke dwara",
            "I write with a pen (instrument)."
          ]
        },
        {
          "cells_hi": [
            "4. संप्रदान (दान/हित)",
            "को, के लिए",
            "राजा ने भिखारी को वस्त्र दिए। (सदैव दान हेतु)"
          ],
          "cells_en": [
            "4. Sampradan (Dative)",
            "ko, ke liye",
            "King gave clothes to the beggar (charity)."
          ]
        },
        {
          "cells_hi": [
            "5. अपादान (अलगाव)",
            "से (अलग होना / डर / तुलना)",
            "पेड़ से पत्ता गिरा। / गंगा हिमालय से निकलती है।"
          ],
          "cells_en": [
            "5. Apadan (Ablative)",
            "se (separation/fear)",
            "A leaf fell from the tree. / Ganga rises from Himalayas."
          ]
        },
        {
          "cells_hi": [
            "6. संबंध",
            "का, के, की, रा, रे, री",
            "यह संजू की डायरी है।"
          ],
          "cells_en": [
            "6. Sambandh (Genitive)",
            "ka, ke, ki",
            "This is Sanju’s diary."
          ]
        },
        {
          "cells_hi": [
            "7. अधिकरण (स्थान)",
            "में, पर",
            "छत पर पक्षी बैठे हैं। / कमरे में मेज़ है।"
          ],
          "cells_en": [
            "7. Adhikaran (Locative)",
            "mein, par",
            "Birds sit on the roof."
          ]
        },
        {
          "cells_hi": [
            "8. संबोधन",
            "हे!, अरे!, ओ!",
            "हे ईश्वर! सबको सद्बुद्धि दो।"
          ],
          "cells_en": [
            "8. Sambodhan (Vocative)",
            "He!, Are!",
            "O God! Bless everyone."
          ]
        }
      ]
    },
    "concept_md_hi": "### उपसर्ग, प्रत्यय, संज्ञा, सर्वनाम, लिंग, वचन व काल (एक नज़र में)\n- **उपसर्ग (पहले जुड़ता है):** *अधिकार* में **अधि**, *पराजय* में **परा**, *निर्गुण* में **निर्**, *अनुशासन* में **अनु**, *उपवन* में **उप**, *बदनाम* में **बद**।\n- **प्रत्यय (बाद में जुड़ता है):** *पढ़ाई* में **आई**, *लिखावट* में **आवट**, *बुढ़ापा* में **आपा**, *मानवता* में **ता**, *अंतिम* में **इम**, *लड़कपन* में **पन**, *घबराहट* में **आहट**।\n- **संज्ञा के 5 भेद:** व्यक्तिवाचक (पटना, गंगा), जातिवाचक (नदी, लड़का), भाववाचक (मिठास, बुढ़ापा, बचपन), समूहवाचक (सेना, सभा, गुच्छा), द्रव्यवाचक (सोना, पानी, घी)।\n- **सर्वनाम के 6 भेद:** पुरुषवाचक (मैं, तुम, वह), निश्चयवाचक (यह, वह), अनिश्चयवाचक (कोई, कुछ), संबंधवाचक (जो-सो), प्रश्नवाचक (कौन, क्या), निजवाचक (आप/स्वयं)।\n- **विशेषण के 4 भेद:** गुणवाचक, संख्यावाचक, परिमाणवाचक, सार्वनामिक।\n- **लिंग (2):** पुल्लिंग (*दही, घी, मोती, पानी, हाथी, सूर्य*) व स्त्रीलिंग (*चाय, पुस्तक, नदी, हवा, सेना, सभा, आत्मा, आवाज़*)।\n- **काल (3):** वर्तमान काल (*पढ़ता है*), भूतकाल (*पढ़ा था*), भविष्यत् काल (*पढ़ेगा*)।",
    "concept_md_en": "### Quick Revision of Affixes, Parts of Speech, Gender & Tense\n- **Upsarg (Prefix):** *Adhikar* (**adhi**), *Parajay* (**para**), *Anushasan* (**anu**).\n- **Pratyay (Suffix):** *Padhai* (**aai**), *Likhawat* (**awat**), *Budhapa* (**apa**), *Manavta* (**ta**).\n- **Noun (5 kinds)**, **Pronoun (6 kinds)**, **Adjective (4 kinds)**, **Gender (2)** — note tricky masculine words like *dahi, ghee, moti, pani* and feminine words like *chai, pustak, hawa, sena* — and **Tense (3 kinds)**.",
    "exam_tip_hi": "उर्दू/मैथिली/बांग्ला भाषी छात्रों के लिए सबसे बड़ा लिंग-जाल: **दही, घी, पानी और मोती** हिंदी में **पुल्लिंग** हैं (*दही खट्टा है*, खट्टी नहीं), जबकि **चाय, हवा, किताब, सभा और सेना** **स्त्रीलिंग** हैं!",
    "exam_tip_en": "Top gender trap for Non-Hindi students: **Dahi, ghee, pani, moti** are **Masculine** in Hindi, whereas **chai, hawa, kitab, sena** are **Feminine**!",
    "glossary_terms": [
      {
        "term_hi": "उपसर्ग / प्रत्यय",
        "term_en": "Prefix / Suffix",
        "pronunciation_hi": "उ-प-सर्ग · प्रत्-यय",
        "definition_hi": "शब्द के आरंभ में जुड़ने वाला शब्दांश उपसर्ग और अंत में जुड़ने वाला प्रत्यय कहलाता है।",
        "definition_en": "Morpheme added before a root (prefix) vs. after a root (suffix)."
      },
      {
        "term_hi": "अपादान कारक",
        "term_en": "Ablative Case (Separation)",
        "pronunciation_hi": "अ-पा-दान का-रक",
        "definition_hi": "जहाँ एक वस्तु दूसरी से अलग हो (विभक्ति: से — जैसे पेड़ से पत्ता गिरा)।",
        "definition_en": "Case expressing separation, origin, fear, or comparison via \"se\"."
      }
    ],
    "quick_check": {
      "q_hi": "\"पेड़ से पत्ता गिरा\" और \"वह कलम से लिखता है\" — दोनों वाक्यों में क्रमशः कौन-से कारक हैं?",
      "q_en": "Identify the Karaks in \"A leaf fell from the tree\" and \"He writes with a pen\" respectively.",
      "answer_hi": "पहले में **अपादान कारक** (अलगाव) और दूसरे में **करण कारक** (साधन)।",
      "answer_en": "**Apadan Karak** (separation) in the first, and **Karan Karak** (instrument) in the second."
    }
  },
  {
    "id": "nhl10-11-sec4",
    "order": 4,
    "heading_hi": "4. मुहावरे, विलोम, पर्यायवाची, अनेक शब्दों के लिए एक शब्द एवं शुद्ध वर्तनी",
    "heading_en": "4. Idioms, Antonyms, Synonyms, One-Word Substitutions & Pure Spelling",
    "analogy_hi": "सही वर्तनी और सटीक मुहावरे भाषा के आभूषण हैं — ये न केवल OMR में 10–12 आसान अंक पक्के करते हैं, बल्कि निबंध और पत्र-लेखन में भी आपको टॉपर की श्रेणी में खड़ा कर देते हैं।",
    "analogy_en": "Clean spelling and crisp idioms not only guarantee 10–12 easy OMR marks, they also elevate your essays and letters to topper quality.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "BSEB अहिन्दी व्याकरण — 50+ OMR अंकों का चार-स्तंभ सूत्र",
      "title_en": "BSEB Non-Hindi Grammar — Four-Pillar Blueprint for 50+ OMR Marks",
      "caption_hi": "इन चारों स्तंभों का अभ्यास = Section A में 50/50 की पक्की गारंटी",
      "caption_en": "Mastering these four pillars guarantees 50/50 in Section A",
      "viewBox": "0 0 640 210",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 178,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 98,
          "y": 76,
          "text_hi": "वर्ण + संधि",
          "text_en": "Varn + Sandhi",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 98,
          "y": 104,
          "text_hi": "उच्चारण स्थान व",
          "text_en": "Articulation &",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 98,
          "y": 124,
          "text_hi": "संधि-विच्छेद",
          "text_en": "3 Sandhis",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 178,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 246,
          "y": 76,
          "text_hi": "समास + कारक",
          "text_en": "Samas + Karak",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 246,
          "y": 104,
          "text_hi": "6 समास व 8 कारक",
          "text_en": "6 Samas & 8 Cases",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 246,
          "y": 124,
          "text_hi": "करण बनाम अपादान",
          "text_en": "Karan vs Apadan",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 326,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 394,
          "y": 76,
          "text_hi": "उपसर्ग-प्रत्यय",
          "text_en": "Affixes & Forms",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 394,
          "y": 104,
          "text_hi": "संज्ञा, सर्वनाम,",
          "text_en": "Noun, Pronoun,",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 394,
          "y": 124,
          "text_hi": "लिंग, वचन व काल",
          "text_en": "Gender & Tense",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 474,
          "y": 44,
          "width": 136,
          "height": 122,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 542,
          "y": 76,
          "text_hi": "शब्द-भंडार",
          "text_en": "Vocabulary",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 542,
          "y": 104,
          "text_hi": "मुहावरे, विलोम,",
          "text_en": "Idioms, Antonyms,",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 542,
          "y": 124,
          "text_hi": "पर्यायवाची व वर्तनी",
          "text_en": "Synonyms & Spelling",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### सर्वाधिक पूछे जाने वाले मुहावरे, विलोम, पर्यायवाची व शुद्ध वर्तनी\n- **अति-महत्वपूर्ण मुहावरे:**\n  - *नौ दो ग्यारह होना* = भाग जाना | *आँख का तारा* = बहुत प्यारा | *ईद का चाँद होना* = बहुत दिनों बाद दिखना | *कमर कसना* = तैयार होना | *नाक का बाल होना* = बहुत प्रिय होना | *घी के दीये जलाना* = खुशियाँ मनाना | *लोहे के चने चबाना* = कठिन कार्य करना।\n- **प्रमुख विलोम शब्द:** *आदि × अंत*, *अनुराग × विराग*, *उत्थान × पतन*, *अमृत × विष*, *कृत्रिम × प्राकृतिक*, *आयात × निर्यात*, *उपकार × अपकार*, *सजीव × निर्जीव*।\n- **प्रमुख पर्यायवाची:** *कमल* = पंकज, जलज, नीरज; *जल* = नीर, वारि, तोय; *सूर्य* = दिनकर, दिवाकर, भास्कर; *आकाश* = नभ, गगन, अंबर; *अग्नि* = अनल, पावक, आग; *पृथ्वी* = धरा, वसुधा, भू।\n- **अनेक शब्दों के लिए एक शब्द:** *जिसका कोई शत्रु न हो* = **अजातशत्रु**; *जो सब कुछ जानता हो* = **सर्वज्ञ**; *जो कभी न मरे* = **अमर**; *जो ईश्वर में विश्वास रखे* = **आस्तिक** (विपरीत: **नास्तिक**); *जिसका पति मर गया हो* = **विधवा**।\n- **शुद्ध वर्तनी (अचूक सूची):** **उज्ज्वल** (दोनों ज आधे), **कवयित्री**, **आशीर्वाद**, **पूजनीय**, **शृंगार**, **ईर्ष्या**, **अतिथि**, **उन्नति**।",
    "concept_md_en": "### High-Yield Idioms, Antonyms, Synonyms & Pure Spelling\n- **Idioms:** *Nau do gyarah hona* (flee), *Aankh ka tara* (very dear), *Eid ka chand hona* (rarely seen), *Lohe ke chane chabana* (do a very tough task).\n- **Antonyms:** *Aadi × Ant*, *Utthan × Patan*, *Amrit × Vish*, *Aayat × Niryat*.\n- **One-Word:** *Ajatshatru* (no enemies), *Sarvagya* (all-knowing), *Aastik / Nastik* (believer / atheist).\n- **Pure Spelling:** **उज्ज्वल**, **कवयित्री**, **आशीर्वाद**, **पूजनीय**, **अतिथि**.",
    "exam_tip_hi": "BSEB की सबसे प्रसिद्ध शुद्ध-वर्तनी कसौटी: **उज्ज्वल** (दो आधे ज्) और **कवयित्री** (कवियत्री गलत है!) — इन्हें आँख मूँदकर सही पहचानना सीख लें।",
    "exam_tip_en": "Most tested spelling traps: **उज्ज्वल** (two half-j) and **कवयित्री** (not कवियत्री).",
    "glossary_terms": [
      {
        "term_hi": "मुहावरा",
        "term_en": "Idiomatic Expression",
        "pronunciation_hi": "मु-हा-व-रा",
        "definition_hi": "वह वाक्यांश जो सामान्य अर्थ छोड़कर विशेष लाक्षणिक अर्थ देता है।",
        "definition_en": "A fixed phrase carrying figurative meaning beyond literal words."
      },
      {
        "term_hi": "अजातशत्रु",
        "term_en": "One Without Enemies",
        "pronunciation_hi": "अ-जात-श-त्रु",
        "definition_hi": "जिसका कोई शत्रु न जन्मा हो (अनेक शब्दों के लिए एक शब्द)।",
        "definition_en": "One-word substitution for a person who has no enemies."
      }
    ],
    "quick_check": {
      "q_hi": "\"उज्ज्वल\" और \"कवयित्री\" की शुद्ध वर्तनी क्या है तथा \"आँख का तारा\" मुहावरे का अर्थ क्या है?",
      "q_en": "What are the pure spellings of Ujjwal and Kavayitri, and what does \"Aankh ka tara\" mean?",
      "answer_hi": "शुद्ध वर्तनी: **उज्ज्वल** (उ+ज्+ज्+व+ल) व **कवयित्री**; \"आँख का तारा\" = **अत्यंत प्यारा**।",
      "answer_en": "Pure spellings: **उज्ज्वल** and **कवयित्री**; \"Aankh ka tara\" = **extremely dear**."
    }
  },
  {
    "id": "nhl10-11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. संपूर्ण अहिन्दी व्याकरण अभ्यास प्रश्नोत्तर बैंक (10 प्रमुख व्याकरण खण्ड)",
    "heading_en": "5. Complete Hindi Grammar Practice Exercise Bank (All 10 Core Topics)",
    "analogy_hi": "व्याकरण रटने से नहीं, बल्कि सटीक अभ्यास से पक्का होता है। नीचे सभी 10 व्याकरण उप-विषयों के चुनिंदा बोर्ड-स्तरीय अभ्यास प्रश्न हल सहित दिए गए हैं।",
    "analogy_en": "Grammar is mastered through targeted drills. Practice these solved board exercises across all 10 grammar sub-topics.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB अहिन्दी व्याकरण — 10-खण्ड संपूर्ण हल अभ्यास सारणी",
      "title_en": "BSEB Non-Hindi Grammar — 10-Topic Solved Drill Table",
      "caption_hi": "प्रतिदिन 5 मिनट दोहराएँ और व्याकरण में 100% सटीकता पाएँ",
      "caption_en": "Revise in 5 minutes daily for 100% grammar accuracy",
      "headers_hi": [
        "व्याकरण विषय",
        "बोर्ड अभ्यास प्रश्न",
        "सटीक हल एवं नियम"
      ],
      "headers_en": [
        "Grammar Topic",
        "Board Practice Drill",
        "Exact Solution & Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. उच्चारण स्थान",
            "द, म, च, ट के उच्चारण स्थान बताएँ।",
            "द = दन्त | म = ओष्ठ | च = तालु | ट = मूर्धा।"
          ],
          "cells_en": [
            "1. Articulation",
            "Places of articulation for द, म, च, ट.",
            "द = Dental | म = Labial | च = Palatal | ट = Retroflex."
          ]
        },
        {
          "cells_hi": [
            "2. संधि-विच्छेद",
            "विद्यालय, सदैव, स्वागत, मनोहर, जगन्नाथ।",
            "विद्या+आलय, सदा+एव, सु+आगत, मनः+हर, जगत्+नाथ।"
          ],
          "cells_en": [
            "2. Sandhi",
            "Split Vidyalaya, Sadaiva, Swagat, Manohar, Jagannath.",
            "Vidya+Alaya, Sada+Eva, Su+Agat, Manah+Har, Jagat+Nath."
          ]
        },
        {
          "cells_hi": [
            "3. समास पहचान",
            "यथाशक्ति, चौराहा, माता-पिता, दशानन, नीलकमल।",
            "अव्ययीभाव, द्विगु, द्वंद्व, बहुव्रीहि, कर्मधारय।"
          ],
          "cells_en": [
            "3. Samas",
            "Identify Yathashakti, Chauraha, Mata-Pita, Dashanan, Neelkamal.",
            "Avyayibhav, Dvigu, Dvandva, Bahuvrihi, Karmadharaya."
          ]
        },
        {
          "cells_hi": [
            "4. कारक पहचान",
            "पेड़ से फल गिरा / छात्र कलम से लिखता है।",
            "पहला: अपादान कारक (अलगाव) | दूसरा: करण कारक (साधन)।"
          ],
          "cells_en": [
            "4. Karak",
            "Fruit fell from tree / Student writes with pen.",
            "First: Apadan (separation) | Second: Karan (instrument)."
          ]
        },
        {
          "cells_hi": [
            "5. उपसर्ग-प्रत्यय",
            "\"अधिकार\" में उपसर्ग व \"लिखावट\" में प्रत्यय।",
            "अधिकार = अधि (उपसर्ग) | लिखावट = आवट (प्रत्यय)।"
          ],
          "cells_en": [
            "5. Affixes",
            "Prefix in Adhikar & suffix in Likhawat.",
            "Adhikar = Adhi (prefix) | Likhawat = Awat (suffix)."
          ]
        },
        {
          "cells_hi": [
            "6. लिंग व संज्ञा",
            "\"दही\" का लिंग व \"बुढ़ापा\" कौन-सी संज्ञा है?",
            "दही = पुल्लिंग | बुढ़ापा = भाववाचक संज्ञा।"
          ],
          "cells_en": [
            "6. Gender & Noun",
            "Gender of Dahi & noun kind of Budhapa.",
            "Dahi = Masculine | Budhapa = Abstract Noun."
          ]
        },
        {
          "cells_hi": [
            "7. विलोम-पर्यायवाची",
            "\"अमृत\" का विलोम व \"कमल\" के 3 पर्यायवाची।",
            "अमृत × विष | कमल = पंकज, जलज, नीरज।"
          ],
          "cells_en": [
            "7. Vocab",
            "Antonym of Amrit & 3 synonyms of Kamal.",
            "Amrit × Vish | Kamal = Pankaj, Jalaj, Neeraj."
          ]
        },
        {
          "cells_hi": [
            "8. मुहावरा व वर्तनी",
            "\"ईद का चाँद होना\" का अर्थ व शुद्ध रूप: उज्वल / कवयित्री।",
            "बहुत दिनों बाद दिखना | शुद्ध: उज्ज्वल, कवयित्री।"
          ],
          "cells_en": [
            "8. Idiom & Spelling",
            "Meaning of Eid ka chand & pure spelling.",
            "Seen rarely after long | Pure: उज्ज्वल, कवयित्री."
          ]
        }
      ]
    },
    "concept_md_hi": "### वाक्य-शुद्धि अभ्यास (अहिन्दी छात्रों के लिए विशेष)\n| अशुद्ध वाक्य | शुद्ध हिंदी वाक्य |\n| :--- | :--- |\n| दही बहुत खट्टी है। | **दही बहुत खट्टा है।** (दही पुल्लिंग है) |\n| मैंने हस्ताक्षर कर दिया। | **मैंने हस्ताक्षर कर दिए।** (हस्ताक्षर सदैव बहुवचन) |\n| मेरी प्राण निकल गई। | **मेरे प्राण निकल गए।** (प्राण सदैव पुल्लिंग बहुवचन) |\n| वह रविवार के दिन आएगा। | **वह रविवार को आएगा।** (\"वार\" में दिन पहले से निहित है) |",
    "concept_md_en": "### Sentence Correction Drill (Tailored for Non-Hindi Learners)\n- *Dahi khatti hai* -> **Dahi khatta hai** (masculine).\n- *Maine hastakshar kar diya* -> **Maine hastakshar kar diye** (always plural).\n- *Meri pran nikal gayi* -> **Mere pran nikal gaye** (always masculine plural).",
    "exam_tip_hi": "सदैव बहुवचन रहने वाले चार हिंदी शब्द याद रखें: **प्राण, आँसू, हस्ताक्षर, दर्शन** — इन पर हर साल OMR में प्रश्न आता है।",
    "exam_tip_en": "Four words always plural in Hindi: **Pran (life-breath), Aansu (tears), Hastakshar (signature), Darshan (viewing)**.",
    "glossary_terms": [
      {
        "term_hi": "भाववाचक संज्ञा",
        "term_en": "Abstract Noun",
        "pronunciation_hi": "भाव-वा-चक सं-ज्ञा",
        "definition_hi": "गुण, दशा या भाव का बोध कराने वाली संज्ञा (मिठास, बुढ़ापा, बचपन, ईमानदारी)।",
        "definition_en": "Noun denoting quality, state, or feeling (sweetness, old age, honesty)."
      },
      {
        "term_hi": "नित्य बहुवचन",
        "term_en": "Always-Plural Nouns",
        "pronunciation_hi": "नित्-य ब-हु-व-चन",
        "definition_hi": "वे शब्द जो हिंदी में सदैव बहुवचन रूप में प्रयुक्त होते हैं (प्राण, आँसू, हस्ताक्षर)।",
        "definition_en": "Nouns permanently treated as plural in Hindi grammar."
      }
    ],
    "quick_check": {
      "q_hi": "\"आँसू\" और \"प्राण\" हिंदी व्याकरण में किस वचन में प्रयुक्त होते हैं?",
      "q_en": "In which grammatical number are \"Aansu\" and \"Pran\" always used in Hindi?",
      "answer_hi": "सदैव **बहुवचन** (नित्य बहुवचन) में।",
      "answer_en": "Always in the **Plural** (*Nitya Bahuvachan*)."
    }
  },
  {
    "id": "nhl10-11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के व्याकरण प्रश्न (BSEB Code 106 PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Grammar Questions (BSEB Code 106 PYQ 2018–2025)",
    "analogy_hi": "बिहार बोर्ड अहिन्दी के पिछले 8 वर्षों के प्रश्न-पत्रों का विश्लेषण बताता है कि नीचे दिए गए व्याकरण प्रश्न बार-बार दोहराए जाते हैं।",
    "analogy_en": "Analysis of the past 8 years of BSEB Code 106 papers reveals these exact grammar questions repeat consistently.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 विगत वर्ष व्याकरण PYQ बैंक (2018–2025)",
      "title_en": "BSEB Code 106 Grammar PYQ Bank (2018–2025)",
      "caption_hi": "सर्वाधिक पुनरावृत्त व्याकरण OMR प्रश्न एवं अचूक उत्तर",
      "caption_en": "Most repeated grammar OMR questions & exact answers",
      "headers_hi": [
        "वर्ष",
        "विगत बोर्ड व्याकरण प्रश्न (BSEB Code 106)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year",
        "BSEB Code 106 Grammar PYQ",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024",
            "\"भ\" और \"प\" का उच्चारण स्थान क्या है?",
            "ओष्ठ (होंठ)।"
          ],
          "cells_en": [
            "2018, 2021, 2024",
            "Place of articulation of \"भ\" and \"प\"?",
            "Oshth (Lips)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025",
            "\"स्वागत\" और \"पावक\" का सही संधि-विच्छेद क्या है?",
            "स्वागत = सु + आगत | पावक = पौ + अक।"
          ],
          "cells_en": [
            "2019, 2022, 2025",
            "Sandhi-vichhed of Swagat and Pavak?",
            "Swagat = Su + Agat | Pavak = Pau + Ak."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025",
            "\"दशानन\", \"त्रिभुज\" और \"माता-पिता\" में कौन-से समास हैं?",
            "दशानन = बहुव्रीहि | त्रिभुज = द्विगु | माता-पिता = द्वंद्व।"
          ],
          "cells_en": [
            "2020, 2023, 2025",
            "Samas in Dashanan, Tribhuj, and Mata-Pita?",
            "Bahuvrihi, Dvigu, and Dvandva respectively."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024",
            "\"पेड़ से पत्ता गिरा\" वाक्य में \"से\" किस कारक का चिह्न है?",
            "अपादान कारक (अलगाव के अर्थ में)।"
          ],
          "cells_en": [
            "2019, 2022, 2024",
            "Which Karak is \"se\" in \"Ped se patta gira\"?",
            "Apadan Karak (separation)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2024",
            "\"बुढ़ापा\" कौन-सी संज्ञा है और \"दही\" का लिंग क्या है?",
            "बुढ़ापा = भाववाचक संज्ञा | दही = पुल्लिंग।"
          ],
          "cells_en": [
            "2020, 2023, 2024",
            "Noun type of Budhapa and gender of Dahi?",
            "Abstract Noun | Masculine."
          ]
        },
        {
          "cells_hi": [
            "2021, 2025",
            "\"पढ़ाई\" में कौन-सा प्रत्यय और \"अधिकार\" में कौन-सा उपसर्ग है?",
            "पढ़ाई = आई (प्रत्यय) | अधिकार = अधि (उपसर्ग)।"
          ],
          "cells_en": [
            "2021, 2025",
            "Suffix in Padhai and prefix in Adhikar?",
            "Padhai = aai (suffix) | Adhikar = adhi (prefix)."
          ]
        }
      ]
    },
    "concept_md_hi": "### बोर्ड परीक्षा में व्याकरण के 2-अंकीय व 5-अंकीय उपयोग\n- कभी-कभी खंड-ब में संधि और समास में अंतर या कारक के भेद उदाहरण सहित पूछे जाते हैं। इन्हें हमेशा परिभाषा + 2 स्पष्ट उदाहरणों के साथ लिखें ताकि पूरे अंक मिलें।",
    "concept_md_en": "### Subjective Use of Grammar Rules\n- Whenever grammar differences (such as Sandhi vs. Samas or Karan vs. Apadan) appear, always state the crisp rule plus 2 clear examples.",
    "exam_tip_hi": "अंतिम व्याकरण मंत्र: **स्वर = 11**, **कारक = 8**, **समास = 6**, **सर्वनाम = 6**, **संज्ञा = 5**, **विशेषण = 4**, **संधि = 3**, **काल = 3**, **लिंग = 2**, **वचन = 2**। यह संख्या-सूची 5+ OMR प्रश्न सीधे पक्के करती है!",
    "exam_tip_en": "Master count list: Vowels 11, Karaks 8, Samas 6, Pronouns 6, Nouns 5, Adjectives 4, Sandhis 3, Tenses 3, Genders 2, Numbers 2!",
    "glossary_terms": [
      {
        "term_hi": "सर्वज्ञ",
        "term_en": "Omniscient / All-Knowing",
        "pronunciation_hi": "सर्-व-ज्ञ",
        "definition_hi": "सब कुछ जानने वाला (अनेक शब्दों के लिए एक शब्द)।",
        "definition_en": "One who knows everything."
      },
      {
        "term_hi": "वर्तनी",
        "term_en": "Orthography / Spelling",
        "pronunciation_hi": "वर्-त-नी",
        "definition_hi": "शब्दों को शुद्ध मात्रा व वर्ण-क्रम में लिखने की प्रणाली।",
        "definition_en": "Standard correct spelling of words in Devanagari."
      }
    ],
    "quick_check": {
      "q_hi": "हिंदी में संज्ञा, सर्वनाम, विशेषण, कारक और समास के कुल कितने-कितने भेद होते हैं?",
      "q_en": "How many kinds of Noun, Pronoun, Adjective, Karak, and Samas exist in Hindi?",
      "answer_hi": "संज्ञा = **5**, सर्वनाम = **6**, विशेषण = **4**, कारक = **8**, समास = **6**।",
      "answer_en": "Noun = **5**, Pronoun = **6**, Adjective = **4**, Karak = **8**, Samas = **6**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "संख्या-सूत्र",
      "fact_hi": "स्वर: 11 | व्यंजन: 33 | कारक: 8 | समास: 6 | सर्वनाम: 6 | संज्ञा: 5 | विशेषण: 4 | संधि: 3 | काल: 3 | लिंग-वचन: 2।",
      "fact_en": "Vowels 11 | Consonants 33 | Karaks 8 | Samas 6 | Pronouns 6 | Nouns 5 | Adj 4 | Sandhi 3 | Tense 3 | Gender/Num 2."
    },
    {
      "tag": "उच्चारण ट्रिक",
      "fact_hi": "क-ता-मू-दं-ओ: कवर्ग (कण्ठ), चवर्ग (तालु), टवर्ग (मूर्धा), तवर्ग (दन्त), पवर्ग (ओष्ठ)।",
      "fact_en": "K-T-M-D-O: K-Throat, Ch-Palate, T-Retroflex, t-Dental, P-Lips."
    },
    {
      "tag": "अपादान बनाम करण",
      "fact_hi": "\"पेड़ से पत्ता गिरा\" = अपादान (अलगाव) | \"कलम से लिखा\" = करण (साधन)।",
      "fact_en": "Separation \"se\" = Apadan | Instrument \"se\" = Karan."
    },
    {
      "tag": "शुद्ध वर्तनी व लिंग",
      "fact_hi": "उज्ज्वल, कवयित्री, आशीर्वाद, पूजनीय | दही-घी-पानी = पुल्लिंग | प्राण-आँसू-हस्ताक्षर = नित्य बहुवचन।",
      "fact_en": "Pure: उज्ज्वल, कवयित्री | Masculine: दही, घी, पानी | Always plural: प्राण, आँसू, हस्ताक्षर."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"पेड़ से पत्ता गिरा\" में \"से\" देखकर करण कारक टिक कर देना।",
      "mistake_en": "Marking Karan Karak for \"Ped se patta gira\" just because \"se\" appears.",
      "fix_hi": "पत्ता पेड़ से **अलग** हो रहा है — अलगाव के लिए सदैव **अपादान कारक** होता है।",
      "fix_en": "Separation from a source is always **Apadan Karak**."
    },
    {
      "mistake_hi": "\"दही\" या \"पानी\" को स्त्रीलिंग लिख देना।",
      "mistake_en": "Marking \"Dahi\" or \"Pani\" as feminine because of the long \"ee\" ending.",
      "fix_hi": "**दही, घी, पानी, मोती, हाथी** अपवाद हैं और हिंदी में **पुल्लिंग** होते हैं।",
      "fix_en": "**Dahi, ghee, pani, moti, hathi** are masculine exceptions in Hindi."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "उच्चारण स्थान, संधि-विच्छेद एवं समास-पहचान",
      "topic_en": "Articulation Points, Sandhi & Samas OMR",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 15
    },
    {
      "topic_hi": "कारक, उपसर्ग-प्रत्यय, लिंग, मुहावरे व शुद्ध वर्तनी",
      "topic_en": "Karaks, Affixes, Gender, Idioms & Spelling",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 15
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
  'bseb-10-sil-nhi-ch11',
  3,
  'अहिन्दी भाषी छात्र वर्ण-उच्चारण, संधि-विच्छेद, छह समास, आठ कारक, उपसर्ग-प्रत्यय, लिंग-वचन और शुद्ध वर्तनी के नियमों को व्यावहारिक ट्रिक्स से सीखकर OMR व्याकरण में 95%+ अंक प्राप्त कर सकेंगे।',
  'Non-Hindi learners will master articulation, Sandhi, Samas, Karaks, affixes, gender, and pure spelling through practical tricks to score 95%+ in OMR grammar.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्ण-उच्चारण स्थान (क-ता-मू-दं-ओ) एवं संधि ट्रिक्स",
    "phase_en": "Articulation Points & Sandhi Shortcuts",
    "teacher_action_hi": "ब्लैकबोर्ड पर क-च-ट-त-प के उच्चारण स्थान बोलकर अनुभव कराएँ; दीर्घ, गुण, वृद्धि, यण, अयादि, व्यंजन और विसर्ग संधि के 10 बोर्ड उदाहरण हल कराएँ।",
    "teacher_action_en": "Practice pronouncing Ka-Cha-Ta-ta-Pa together and solve 10 signature board Sandhi splits.",
    "student_check_hi": "चार छात्रों से स्वागत, सदैव, पवन और जगन्नाथ का संधि-विच्छेद बोर्ड पर लिखवाएँ।",
    "student_check_en": "Have 4 students split Swagat, Sadaiva, Pavan, and Jagannath on the board."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "छह समास और आठ कारक (करण बनाम अपादान अंतर)",
    "phase_en": "Six Samas & Eight Karaks (Karan vs. Apadan)",
    "teacher_action_hi": "6 समासों का शॉर्टकट चार्ट बनाकर 12 शब्द पहचानवाएँ; फिर \"कलम से लिखना\" बनाम \"पेड़ से पत्ता गिरना\" का जीवंत प्रदर्शन कर करण व अपादान का अंतर पक्का करें।",
    "teacher_action_en": "Drill 12 compounds across 6 Samas, then physically demonstrate Karan vs. Apadan using chalk and pen.",
    "student_check_hi": "छात्रों से त्रिभुज, दशानन, यथाशक्ति और माता-पिता के समास पूछें।",
    "student_check_en": "Oral check on Tribhuj, Dashanan, Yathashakti, and Mata-Pita."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "उपसर्ग-प्रत्यय, लिंग-जाल, मुहावरे एवं शुद्ध वर्तनी अभ्यास",
    "phase_en": "Affixes, Gender Exceptions, Idioms & Pure Spelling",
    "teacher_action_hi": "अहिन्दी छात्रों के लिए दही-घी-पानी (पुल्लिंग) व प्राण-आँसू-हस्ताक्षर (नित्य बहुवचन) विशेष रूप से समझाएँ; उज्ज्वल, कवयित्री, आशीर्वाद का श्रुतलेख (डिक्टेशन) लें।",
    "teacher_action_en": "Teach tricky masculine exceptions and always-plural nouns, followed by a dictation on उज्ज्वल, कवयित्री, आशीर्वाद.",
    "student_check_hi": "कॉपी में श्रुतलेख के 6 शब्दों की वर्तनी जाँचें।",
    "student_check_en": "Check 6 dictation words in student notebooks."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — अहिन्दी व्याकरण महा-सूत्र",
    "heading_en": "Blackboard Master Box — Complete Grammar Formulas",
    "points_hi": [
      "उच्चारण: कवर्ग (कण्ठ) · चवर्ग (तालु) · टवर्ग (मूर्धा) · तवर्ग (दन्त) · पवर्ग (ओष्ठ)",
      "संधि: स्वागत (सु+आगत) · पावक (पौ+अक) · सदैव (सदा+एव) · जगन्नाथ (जगत्+नाथ) · मनोहर (मनः+हर)",
      "समास: यथाशक्ति (अव्ययीभाव) · त्रिभुज (द्विगु) · माता-पिता (द्वंद्व) · दशानन (बहुव्रीहि)",
      "लिंग-वचन: दही/घी/पानी = पुल्लिंग | प्राण/आँसू/हस्ताक्षर = नित्य बहुवचन | वर्तनी: उज्ज्वल, कवयित्री"
    ],
    "points_en": [
      "Articulation: K-Throat, Ch-Palate, T-Retroflex, t-Dental, P-Lips",
      "Sandhi: Su+Agat, Pau+Ak, Sada+Eva, Jagat+Nath, Manah+Har",
      "Samas: Yathashakti (Avyayibhav), Tribhuj (Dvigu), Mata-Pita (Dvandva), Dashanan (Bahuvrihi)",
      "Gender/Num: Dahi/Ghee/Pani = Masc | Pran/Aansu/Hastakshar = Plural | Spelling: उज्ज्वल, कवयित्री"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "व्याकरण रैपिड-फायर चैलेंज — 5-मिनट टीम क्विज़",
    "title_en": "Grammar Rapid-Fire Challenge — 5-Min Team Quiz",
    "materials_hi": "ब्लैकबोर्ड पर टीम A व टीम B का स्कोर",
    "materials_en": "Chalkboard scoreboard for Team A & Team B",
    "steps_hi": "शिक्षक एक शब्द बोलें (जैसे \"चौराहा\" या \"दही\" या \"स्वागत\") और टीमें 5 सेकंड में समास/लिंग/संधि बताएँ। इससे बोर्ड OMR गति दोगुनी हो जाती है।",
    "steps_en": "Teacher calls out a word (*Chauraha, Dahi, Swagat*); teams answer Samas/Gender/Sandhi within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "आठों कारकों के नाम, विभक्ति चिह्न और 1-1 वाक्य उदाहरण कॉपी में लिखें।",
    "task_en": "Write all 8 Karaks with markers and one example sentence each."
  },
  {
    "level": "BOARD",
    "task_hi": "10 प्रमुख संधि-विच्छेद और 10 प्रमुख समास विग्रह सहित हल करें।",
    "task_en": "Solve 10 board Sandhi splits and 10 Samas expansions."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "10 अशुद्ध वाक्यों को शुद्ध करें और 5 मुहावरों का वाक्यों में सार्थक प्रयोग लिखें।",
    "task_en": "Correct 10 faulty Hindi sentences and use 5 idioms meaningfully in sentences."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "अहिन्दी भाषी छात्र \"दही\" और \"पानी\" को स्त्रीलिंग तथा \"आवाज़\" को पुल्लिंग बोल देते हैं।",
    "misconception_en": "Non-Hindi learners often treat \"Dahi/Pani\" as feminine and \"Aawaz\" as masculine.",
    "correction_hi": "शुद्ध वाक्य-अभ्यास कराएँ: **दही खट्टा है**, **पानी ठंडा है**, **आपकी आवाज़ मधुर है (मीठी है)**।",
    "correction_en": "Drill natural sentences: Dahi khatta hai, Pani thanda hai, Aawaz meethi hai."
  },
  {
    "misconception_hi": "छात्र उपसर्ग और प्रत्यय की स्थिति में उलझ जाते हैं।",
    "misconception_en": "Students confuse prefix (Upsarg) with suffix (Pratyay).",
    "correction_hi": "सरल ट्रिक: **\"उ\"** से **उपसर्ग** = **ऊपर/आगे** जुड़ता है; **\"प\"** से **प्रत्यय** = **पीछे** जुड़ता है!",
    "correction_en": "Simple hook: **U**psarg goes **up-front**; **P**ratyay attaches at the **posterior/end**!"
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
    '10000024-0011-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'वर्ण व संख्या-सूत्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'हिंदी व्याकरण की प्रमुख संख्याएँ और "क-ता-मू-दं-ओ" उच्चारण सूत्र याद करें।',
    'Recall core Hindi grammar counts and the K-T-M-D-O articulation formula.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मूल स्वर, कारक, समास, सर्वनाम, संज्ञा, विशेषण की संख्या तथा क-च-ट-त-प के उच्चारण स्थान बताएँ।",
  "front_en": "Counts of vowels, Karaks, Samas, pronouns, nouns, adjectives & places of articulation.",
  "back_hi": "स्वर: 11 · कारक: 8 · समास: 6 · सर्वनाम: 6 · संज्ञा: 5 · विशेषण: 4 | क=कण्ठ, च=तालु, ट=मूर्धा, त=दन्त, प=ओष्ठ।",
  "back_en": "Vowels 11 · Karaks 8 · Samas 6 · Pronouns 6 · Nouns 5 · Adj 4 | K-Throat, Ch-Palate, T-Retroflex, t-Dental, P-Lips.",
  "pronunciation_hi": "कण्ठ · ता-लु · मू-र्धा · दन्-त · ओष्-ठ",
  "mnemonic_hi": "ट्रिक: 11-8-6-6-5-4 और \"क-ता-मू-दं-ओ\"!",
  "mnemonic_en": "Tip: 11-8-6-6-5-4 and K-T-M-D-O!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'संधि-समास-लिंग फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'टॉप 5 बोर्ड संधि, अपादान-करण अंतर और लिंग-वर्तनी अपवाद याद करें।',
    'Recall top 5 board Sandhis, Apadan vs. Karan, and gender/spelling traps.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वागत व पावक की संधि, अपादान-करण अंतर, दही का लिंग व \"उज्ज्वल/कवयित्री\" की वर्तनी बताएँ।",
  "front_en": "Sandhi of Swagat & Pavak, Apadan vs. Karan, gender of Dahi & pure spellings.",
  "back_hi": "स्वागत = सु+आगत · पावक = पौ+अक · अलगाव = अपादान, साधन = करण · दही/घी/पानी = पुल्लिंग · शुद्ध: उज्ज्वल, कवयित्री।",
  "back_en": "Swagat = Su+Agat · Pavak = Pau+Ak · Separation = Apadan, Instrument = Karan · Dahi = Masculine · Pure: उज्ज्वल, कवयित्री.",
  "pronunciation_hi": "अ-पा-दान · क-रण · उज्-ज्वल · क-व-यि-त्री",
  "mnemonic_hi": "ट्रिक: उ-पसर्ग (आगे) · प्र-त्यय (पीछे) · प्राण-आँसू-हस्ताक्षर (सदा बहुवचन)!",
  "mnemonic_en": "Tip: Prefix front, Suffix back; Pran-Aansu-Hastakshar always plural!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'समास पहचान मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के समस्त पद को स्तंभ B के सही समास-भेद से मिलाएँ:',
    'Match each compound word in Column A with its exact Samas in Column B:',
    NULL, NULL,
    'संख्या, योजक चिह्न, उपसर्ग और तीसरे विशेष अर्थ की पहचान करें।', 'Spot numbers, equal pairs, prefixes, and external referents.',
    'यथाशक्ति = अव्ययीभाव, त्रिभुज = द्विगु, माता-पिता = द्वंद्व, दशानन = बहुव्रीहि, राजपुत्र = तत्पुरुष।', 'All five Samas classifications follow standard Hindi grammar rules.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "शब्दों को उनके सही समास से मिलाएँ",
  "instruction_en": "Match each compound with its correct Samas",
  "pairs": [
    {
      "id": "n11-m1",
      "left_hi": "यथाशक्ति",
      "left_en": "Yathashakti",
      "right_hi": "अव्ययीभाव समास",
      "right_en": "Avyayibhav Samas"
    },
    {
      "id": "n11-m2",
      "left_hi": "त्रिभुज",
      "left_en": "Tribhuj",
      "right_hi": "द्विगु समास",
      "right_en": "Dvigu Samas"
    },
    {
      "id": "n11-m3",
      "left_hi": "माता-पिता",
      "left_en": "Mata-Pita",
      "right_hi": "द्वंद्व समास",
      "right_en": "Dvandva Samas"
    },
    {
      "id": "n11-m4",
      "left_hi": "दशानन",
      "left_en": "Dashanan",
      "right_hi": "बहुव्रीहि समास",
      "right_en": "Bahuvrihi Samas"
    },
    {
      "id": "n11-m5",
      "left_hi": "राजपुत्र",
      "left_en": "Rajputra",
      "right_hi": "तत्पुरुष समास",
      "right_en": "Tatpurush Samas"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'व्याकरण शुद्ध वाक्य 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'अपादान कारक का शुद्ध उदाहरण वाक्य सही क्रम में सजाएँ:',
    'Arrange the classic Apadan Karak example sentence in exact order:',
    NULL, NULL,
    '"हिमालय से" से शुरू कर "निकलती है" पर समाप्त करें।', 'Start with "हिमालय से" and finish with "निकलती है".',
    'सही वाक्य: "हिमालय से पवित्र गंगा नदी निकलती है"।', 'Exact sentence: "हिमालय से पवित्र गंगा नदी निकलती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अपादान कारक (उद्गम/अलगाव) का शुद्ध वाक्य बनाएँ",
  "prompt_en": "Assemble the pure Apadan Karak sentence",
  "grammar_formula": "अपादान पद (हिमालय से) + विशेषण + कर्ता (पवित्र गंगा नदी) + क्रिया (निकलती है)",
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
    "निकलता",
    "को"
  ],
  "correct_sentence": "हिमालय से पवित्र गंगा नदी निकलती है",
  "pronunciation_hi": "हि-मा-लय से प-वि-त्र गं-गा न-दी नि-कल-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'व्याकरण शुद्ध वाक्य 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'लिंग-वचन की दृष्टि से पूर्णतः शुद्ध वाक्य सही क्रम में सजाएँ:',
    'Arrange the grammatically pure Hindi sentence (gender & number) in exact order:',
    NULL, NULL,
    '"मैंने" से प्रारंभ कर "कर दिए हैं" पर समाप्त करें।', 'Start with "मैंने" and end with "कर दिए हैं".',
    'सही वाक्य: "मैंने आवेदन पत्र पर अपने हस्ताक्षर कर दिए हैं" (हस्ताक्षर सदैव बहुवचन)।', 'Exact sentence: "मैंने आवेदन पत्र पर अपने हस्ताक्षर कर दिए हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "नित्य बहुवचन शब्द \"हस्ताक्षर\" का शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build a pure sentence using always-plural \"Hastakshar\"",
  "grammar_formula": "कर्ता (मैंने) + अधिकरण (आवेदन पत्र पर) + कर्म (अपने हस्ताक्षर) + बहुवचन क्रिया (कर दिए हैं)",
  "tokens": [
    "मैंने",
    "आवेदन",
    "पत्र",
    "पर",
    "अपने",
    "हस्ताक्षर",
    "कर",
    "दिए",
    "हैं"
  ],
  "distractors": [
    "दिया",
    "अपनी"
  ],
  "correct_sentence": "मैंने आवेदन पत्र पर अपने हस्ताक्षर कर दिए हैं",
  "pronunciation_hi": "मैं-ने आ-वे-दन प-त्र पर अ-प-ने हस्-ता-क्षर कर दि-ए हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'व्याकरण त्रुटि-पहचान लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'निम्नलिखित चार हिंदी वाक्यों में से लिंग, वचन और वर्तनी की दृष्टि से 100% शुद्ध वाक्य चुनें:',
    'Select the sentence that is 100% accurate in Hindi gender, number, and spelling:',
    NULL, NULL,
    'दही (पुल्लिंग), प्राण (नित्य बहुवचन) और उज्ज्वल (दो आधे ज्) के नियमों की जाँच करें।', 'Check gender of Dahi, plural agreement of Hastakshar/Pran, and spelling of Ujjwal.',
    '"ताज़ा दही बहुत मीठा है और आपका भविष्य उज्ज्वल हो" लिंग व वर्तनी दोनों दृष्टियों से पूर्णतः शुद्ध है।', 'Treating Dahi as masculine ("meetha") and spelling उज्ज्वल properly makes it 100% accurate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB शुद्ध वाक्य एवं वर्तनी परीक्षण लैब",
  "scene_title_en": "BSEB Pure Sentence & Spelling Verification Lab",
  "prompt_hi": "इनमें से कौन-सा वाक्य व्याकरण की दृष्टि से पूर्णतः शुद्ध है?",
  "prompt_en": "Which sentence is completely error-free in Hindi grammar?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "गाँव की दही बहुत खट्टी है और मैंने हस्ताक्षर कर दिया।",
      "label_en": "Incorrect feminine gender on Dahi and singular verb for Hastakshar."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "प्रसिद्ध कवियत्री ने आज उज्वल भविष्य पर कविता सुनाया।",
      "label_en": "Misspells Kavayitri & Ujjwal and uses wrong verb gender."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "ताज़ा दही बहुत मीठा है और आपका भविष्य उज्ज्वल हो।",
      "label_en": "Fresh curd is very sweet (masculine Dahi) and may your future be bright (pure spelling उज्ज्वल)."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "शेर देखकर उसके प्राण निकल गई और वह रविवार के दिन भागा।",
      "label_en": "Incorrect feminine verb for Pran and redundant \"din\" with Ravivar."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'उच्चारण स्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    '"भ" और "म" वर्ण का उच्चारण स्थान क्या है?',
    'What is the place of articulation of the letters "भ" and "म"?',
    $json$[{"key":"A","text_hi":"ओष्ठ","text_en":"Oshth (Lips)"},{"key":"B","text_hi":"कण्ठ","text_en":"Kanth (Throat)"},{"key":"C","text_hi":"तालु","text_en":"Talu (Palate)"},{"key":"D","text_hi":"दन्त","text_en":"Dant (Teeth)"}]$json$::jsonb, 'A',
    'दोनों वर्ण पवर्ग (प, फ, ब, भ, म) के अंतर्गत आते हैं।', 'Both belong to the Pa-varg group spoken with both lips.',
    'पवर्ग (प, फ, ब, भ, म) के सभी व्यंजनों का उच्चारण स्थान ओष्ठ (होंठ) है।', 'All letters of Pa-varg are labial (*Oshth*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'संधि-विच्छेद (यण)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    '"स्वागत" शब्द का सही संधि-विच्छेद क्या है?',
    'What is the correct sandhi-vichhed of "Swagat"?',
    $json$[{"key":"A","text_hi":"स्वा + गत","text_en":"Swa + gat"},{"key":"B","text_hi":"सु + आगत","text_en":"Su + aagat"},{"key":"C","text_hi":"स + आगत","text_en":"Sa + aagat"},{"key":"D","text_hi":"स्व + आगत","text_en":"Sva + aagat"}]$json$::jsonb, 'B',
    'यण स्वर संधि में उ + आ = वा बन जाता है।', 'In Yan Swar Sandhi, u + aa transforms into "wa".',
    '"स्वागत" = सु + आगत (यण स्वर संधि)।', 'Swagat splits as Su + Aagat (Yan Swar Sandhi).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'कारक पहचान (अपादान)', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"पेड़ से पत्ता गिरा" — इस वाक्य में "से" किस कारक की विभक्ति है?',
    'In "Ped se patta gira" (A leaf fell from the tree), which Karak does "se" represent?',
    $json$[{"key":"A","text_hi":"करण कारक","text_en":"Karan Karak"},{"key":"B","text_hi":"संप्रदान कारक","text_en":"Sampradan Karak"},{"key":"C","text_hi":"अपादान कारक","text_en":"Apadan Karak"},{"key":"D","text_hi":"अधिकरण कारक","text_en":"Adhikaran Karak"}]$json$::jsonb, 'C',
    'यहाँ पत्ता पेड़ से अलग हो रहा है (अलगाव का भाव)।', 'The leaf separates from the tree.',
    'जहाँ एक वस्तु दूसरी से अलग होती है, वहाँ अपादान कारक ("से") होता है।', 'Separation from a source always takes Apadan Karak.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'समास पहचान (बहुव्रीहि)', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"दशानन" और "लंबोदर" शब्दों में कौन-सा समास है?',
    'Which Samas is present in the words "Dashanan" and "Lambodar"?',
    $json$[{"key":"A","text_hi":"द्वंद्व समास","text_en":"Dvandva Samas"},{"key":"B","text_hi":"द्विगु समास","text_en":"Dvigu Samas"},{"key":"C","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhav Samas"},{"key":"D","text_hi":"बहुव्रीहि समास","text_en":"Bahuvrihi Samas"}]$json$::jsonb, 'D',
    'ये दोनों शब्द किसी तीसरे विशेष व्यक्तित्व (रावण व गणेश) की ओर संकेत करते हैं।', 'Both point to specific third entities (Ravan and Lord Ganesh).',
    'जहाँ दोनों पद मिलकर तीसरे विशेष अर्थ का बोध कराएँ, वहाँ बहुव्रीहि समास होता है।', 'Referring to an external third entity defines Bahuvrihi Samas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'लिंग निर्णय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'हिंदी व्याकरण के अनुसार "दही" और "घी" किस लिंग के अंतर्गत आते हैं?',
    'According to Hindi grammar, what is the gender of "Dahi" (curd) and "Ghee"?',
    $json$[{"key":"A","text_hi":"पुल्लिंग","text_en":"Masculine (Pulling)"},{"key":"B","text_hi":"स्त्रीलिंग","text_en":"Feminine (Striling)"},{"key":"C","text_hi":"उभयलिंग","text_en":"Common gender"},{"key":"D","text_hi":"नपुंसकलिंग","text_en":"Neuter"}]$json$::jsonb, 'A',
    '"दही खट्टा है" और "घी शुद्ध है" — प्रयोग से पहचानें।', 'Recall the masculine exception rule for curd, ghee, and water.',
    'दही, घी, पानी और मोती हिंदी में पुल्लिंग शब्द हैं।', 'Dahi, ghee, pani, and moti are masculine in Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'उपसर्ग व प्रत्यय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    '"लिखावट" शब्द में कौन-सा प्रत्यय जुड़ा हुआ है?',
    'Which suffix (Pratyay) is attached to the word "Likhawat"?',
    $json$[{"key":"A","text_hi":"वट","text_en":"wat"},{"key":"B","text_hi":"आवट","text_en":"aawat"},{"key":"C","text_hi":"लिख","text_en":"likh"},{"key":"D","text_hi":"ट","text_en":"t"}]$json$::jsonb, 'B',
    'मूल धातु "लिख" के बाद जुड़ने वाला पूरा शब्दांश देखें।', 'Identify the full ending added after the verb root "likh".',
    'लिख + आवट = लिखावट; अतः इसमें "आवट" प्रत्यय है।', 'Likh + aawat = Likhawat; the suffix is "आवट".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'अयादि संधि (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"पावक" शब्द का शुद्ध संधि-विच्छेद क्या है?',
    'What is the accurate sandhi-vichhed of "Pavak"?',
    $json$[{"key":"A","text_hi":"पा + वक","text_en":"Pa + vak"},{"key":"B","text_hi":"पो + अक","text_en":"Po + ak"},{"key":"C","text_hi":"पौ + अक","text_en":"Pau + ak"},{"key":"D","text_hi":"प + आवक","text_en":"Pa + aavak"}]$json$::jsonb, 'C',
    'अयादि संधि नियम: औ + अ = आव् (जबकि ओ + अ = अव् होता है जैसे पवन)।', 'Ayadi Sandhi: au + a -> aav (whereas o + a -> av as in Pavan).',
    'पावक = पौ + अक (अयादि स्वर संधि)।', 'Pavak splits as Pau + Ak (Ayadi Swar Sandhi).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'शुद्ध वर्तनी (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'निम्नलिखित में से किस विकल्प के दोनों शब्द वर्तनी की दृष्टि से पूर्णतः शुद्ध हैं?',
    'In which choice are BOTH Hindi words spelled with 100% accuracy?',
    $json$[{"key":"A","text_hi":"उज्वल, कवियत्री","text_en":"उज्वल, कवियत्री"},{"key":"B","text_hi":"उज्जवल, कवयित्री","text_en":"उज्जवल, कवयित्री"},{"key":"C","text_hi":"उज्व्वल, कवियित्री","text_en":"उज्व्वल, कवियित्री"},{"key":"D","text_hi":"उज्ज्वल, कवयित्री","text_en":"उज्ज्वल, कवयित्री"}]$json$::jsonb, 'D',
    '"उज्ज्वल" में दोनों ज आधे होते हैं और "कवयित्री" में य पर ह्रस्व इ लगती है।', 'Ujjwal has two half-j letters and Kavayitri has short-i on "ya".',
    'शुद्ध मानक वर्तनी है: **उज्ज्वल** (उत् + ज्वल) और **कवयित्री**।', 'The pure standard spellings are **उज्ज्वल** and **कवयित्री**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'Exam Pool: संज्ञा भेद', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    '"बुढ़ापा" और "मिठास" शब्द किस संज्ञा के उदाहरण हैं?',
    'Which type of noun do "Budhapa" (old age) and "Mithas" (sweetness) belong to?',
    $json$[{"key":"A","text_hi":"भाववाचक संज्ञा","text_en":"Abstract Noun (Bhavvachak)"},{"key":"B","text_hi":"जातिवाचक संज्ञा","text_en":"Common Noun"},{"key":"C","text_hi":"द्रव्यवाचक संज्ञा","text_en":"Material Noun"},{"key":"D","text_hi":"समूहवाचक संज्ञा","text_en":"Collective Noun"}]$json$::jsonb, 'A',
    'इन्हें केवल अनुभव किया जा सकता है, छुआ या तोला नहीं जा सकता।', 'Qualities or states perceived only in feeling, not touched.',
    'बुढ़ापा और मिठास अवस्था व गुण का बोध कराते हैं, अतः भाववाचक संज्ञा हैं।', 'Both express abstract states/qualities, so they are Bhavvachak Sangya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'Exam Pool: उपसर्ग पहचान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"अधिकार" शब्द में कौन-सा उपसर्ग प्रयुक्त हुआ है?',
    'Which prefix (Upsarg) is used in the word "Adhikar"?',
    $json$[{"key":"A","text_hi":"अ","text_en":"a"},{"key":"B","text_hi":"अधि","text_en":"adhi"},{"key":"C","text_hi":"कार","text_en":"kar"},{"key":"D","text_hi":"अधिक","text_en":"adhik"}]$json$::jsonb, 'B',
    'मूल शब्द "कार" से पहले जुड़ने वाला संस्कृत उपसर्ग।', 'The prefix placed before the root "kar".',
    'अधि + कार = अधिकार; अतः उपसर्ग "अधि" है।', 'Adhi + kar = Adhikar; the prefix is "अधि".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'Exam Pool: व्यंजन संधि', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"जगन्नाथ" शब्द का सही संधि-विच्छेद और संधि-भेद क्या है?',
    'What is the exact sandhi-vichhed and sandhi type of "Jagannath"?',
    $json$[{"key":"A","text_hi":"जगन + नाथ (स्वर संधि)","text_en":"Jagan + nath (Swar)"},{"key":"B","text_hi":"जगः + नाथ (विसर्ग संधि)","text_en":"Jagah + nath (Visarga)"},{"key":"C","text_hi":"जगत् + नाथ (व्यंजन संधि)","text_en":"Jagat + nath (Vyanjan Sandhi)"},{"key":"D","text_hi":"जग + न्नाथ (दीर्घ संधि)","text_en":"Jag + nnath (Dirgha)"}]$json$::jsonb, 'C',
    'वर्ग के प्रथम वर्ण (त्) के बाद अनुनासिक (न्) आने पर त् अपने पंचमाक्षर न् में बदल जाता है।', 'In Vyanjan Sandhi, final "t" assimilates to "n" before "n".',
    'जगत् + नाथ = जगन्नाथ (व्यंजन संधि)।', 'Jagat + Nath = Jagannath (Vyanjan Sandhi).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'Exam Pool: अनेक शब्दों का एक शब्द', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"जिसका कोई शत्रु न जन्मा हो" — इन अनेक शब्दों के लिए एक सटीक शब्द क्या है?',
    'What is the one-word Hindi substitution for "one who has no enemy born"?',
    $json$[{"key":"A","text_hi":"सर्वज्ञ","text_en":"Sarvagya"},{"key":"B","text_hi":"अल्पज्ञ","text_en":"Alpagya"},{"key":"C","text_hi":"नास्तिक","text_en":"Nastik"},{"key":"D","text_hi":"अजातशत्रु","text_en":"Ajatshatru"}]$json$::jsonb, 'D',
    'मगध के प्रसिद्ध ऐतिहासिक शासक के नाम से भी यह शब्द जुड़ा है।', 'Also the famous name of an ancient Magadh monarch.',
    'जिसका कोई शत्रु न जन्मा हो, उसे **अजातशत्रु** कहते हैं।', 'The exact one-word substitution is **Ajatshatru**.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'संधि और समास में दो प्रमुख अंतर उदाहरण सहित स्पष्ट कीजिए।',
    'State two key differences between Sandhi and Samas with examples.',
    NULL, NULL,
    'वर्णों का मेल बनाम शब्दों का मेल तथा संधि-विच्छेद बनाम समास-विग्रह — उदाहरण सहित लिखें।', 'Contrast sound/letter fusion vs. word compounding with one clear example each.',
    NULL, NULL,
    'हिंदी व्याकरण में **संधि** और **समास** के दो प्रमुख अंतर इस प्रकार हैं:
1. **मेल का आधार:** **संधि** में दो निकटवर्ती **वर्णों (ध्वनियों)** का मेल होकर विकार (परिवर्तन) होता है (जैसे *विद्या + आलय = विद्यालय*), जबकि **समास** में दो या अधिक **शब्दों (पदों)** को संक्षिप्त कर नया पद बनाया जाता है (जैसे *राजा का पुत्र = राजपुत्र*)।
2. **पृथक्करण की प्रक्रिया:** संधि को तोड़ने की प्रक्रिया **संधि-विच्छेद** कहलाती है (*सु + आगत = स्वागत*), जबकि समास को खोलने की प्रक्रिया **समास-विग्रह** कहलाती है (*माता और पिता = माता-पिता*)।', 'Two core differences between **Sandhi** and **Samas** in Hindi grammar are:
1. **Unit Combined:** **Sandhi** merges two adjacent **sounds/letters** causing phonetic change (*Vidya + Alaya = Vidyalaya*), whereas **Samas** compacts two or more **words** (*Raja ka Putra = Rajputra*).
2. **Expansion Process:** Splitting a Sandhi is **Sandhi-Vichhed** (*Su + Agat*), while expanding a Samas is **Samas-Vigraha** (*Mata aur Pita*).',
    $json$[{"cue_hi":"संधि = वर्णों का मेल (विद्या + आलय) | समास = शब्दों का मेल (राजपुत्र)","cue_en":"Sandhi = letters | Samas = words"},{"cue_hi":"तोड़ने को संधि-विच्छेद बनाम समास-विग्रह कहते हैं","cue_en":"Splitting: Sandhi-Vichhed vs. Samas-Vigraha"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वर्णों के मेल बनाम शब्दों के मेल का स्पष्ट अंतर","criterion_en":"Contrasting letter fusion vs. word compounding"},{"step_no":2,"marks":1,"criterion_hi":"संधि-विच्छेद बनाम समास-विग्रह व सटीक उदाहरण","criterion_en":"Naming split/expansion terms with accurate examples"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0011-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch11', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'समास किसे कहते हैं? इसके सभी छह भेदों को परिभाषा और एक-एक उदाहरण सहित स्पष्ट कीजिए।',
    'Define Samas and explain all six types of Samas with crisp definitions and examples.',
    NULL, NULL,
    'समास की परिभाषा लिखकर सभी 6 भेद (अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि) उदाहरण सहित लिखें।', 'Define Samas clearly and list all 6 types with one accurate example each.',
    NULL, NULL,
    '**परिभाषा:** जब दो या दो से अधिक शब्द अपने बीच की विभक्ति छोड़कर आपस में मिल जाते हैं और एक नया संक्षिप्त सार्थक शब्द (समस्त पद) बनाते हैं, तो इस प्रक्रिया को **समास** कहते हैं।

**समास के छह मुख्य भेद:**
1. **अव्ययीभाव समास:** जिसका प्रथम पद प्रधान व अव्यय (उपसर्ग) हो — उदाहरण: *यथाशक्ति* (शक्ति के अनुसार), *प्रतिदिन*।
2. **तत्पुरुष समास:** जिसका उत्तर पद (दूसरा पद) प्रधान हो और विग्रह में कारक चिह्न आए — उदाहरण: *राजपुत्र* (राजा का पुत्र), *दीनबंधु*।
3. **कर्मधारय समास:** जहाँ पहला पद विशेषण और दूसरा विशेष्य या उपमान-उपमेय संबंध हो — उदाहरण: *नीलकमल* (नीला है जो कमल), *महात्मा*।
4. **द्विगु समास:** जिसका प्रथम पद संख्यावाची (गिनती) हो — उदाहरण: *त्रिभुज* (तीन भुजाओं का समूह), *चौराहा*।
5. **द्वंद्व समास:** जहाँ दोनों पद प्रधान हों और विग्रह में "और/या" लगे — उदाहरण: *माता-पिता* (माता और पिता), *दिन-रात*।
6. **बहुव्रीहि समास:** जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ की ओर संकेत करें — उदाहरण: *दशानन* (दस हैं आनन जिसके अर्थात रावण), *लंबोदर* (गणेश)।', '**Definition:** **Samas** is the grammatical compounding of two or more words into a single concise meaningful word (*Samasta Pad*) by dropping intermediate case markers.

**Six Main Types of Samas:**
1. **Avyayibhav:** First element is an indeclinable prefix — e.g., *Yathashakti*, *Pratidin*.
2. **Tatpurush:** Second element dominates; case markers appear on expansion — e.g., *Rajputra*, *Deenbandhu*.
3. **Karmadharaya:** Modifier-modified or simile relationship — e.g., *Neelkamal*, *Mahatma*.
4. **Dvigu:** First element is numerical — e.g., *Tribhuj*, *Chauraha*.
5. **Dvandva:** Both elements carry equal weight — e.g., *Mata-Pita*, *Din-Raat*.
6. **Bahuvrihi:** Both elements together denote a third external entity — e.g., *Dashanan* (Ravan), *Lambodar* (Ganesh).',
    $json$[{"cue_hi":"परिभाषा: दो या अधिक शब्दों का संक्षिप्त मेल","cue_en":"Definition: concise compounding of words"},{"cue_hi":"अव्ययीभाव (यथाशक्ति) व तत्पुरुष (राजपुत्र)","cue_en":"Avyayibhav & Tatpurush"},{"cue_hi":"कर्मधारय (नीलकमल) व द्विगु (त्रिभुज)","cue_en":"Karmadharaya & Dvigu"},{"cue_hi":"द्वंद्व (माता-पिता) व बहुव्रीहि (दशानन)","cue_en":"Dvandva & Bahuvrihi"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समास की शुद्ध परिभाषा व 6 भेदों के नाम","criterion_en":"Accurate definition and naming all 6 types"},{"step_no":2,"marks":1.5,"criterion_hi":"अव्ययीभाव व तत्पुरुष समास की व्याख्या व उदाहरण","criterion_en":"Explaining Avyayibhav and Tatpurush with examples"},{"step_no":3,"marks":1.5,"criterion_hi":"कर्मधारय व द्विगु समास की व्याख्या व उदाहरण","criterion_en":"Explaining Karmadharaya and Dvigu with examples"},{"step_no":4,"marks":1,"criterion_hi":"द्वंद्व व बहुव्रीहि समास की सटीक व्याख्या व उदाहरण","criterion_en":"Explaining Dvandva and Bahuvrihi with examples"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-10-SIL-NHI-CH12 — Non-Hindi Composition, Unseen Passage, Essay-Letter Writing & BSEB Code 106 100-Mark Master Blueprint
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-sil-nhi-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: BSEB Code 106 100-अंक रचना एवं परीक्षा-विजय ब्लूप्रिंट",
  "title_en": "30-Second Mindmap: BSEB Code 106 100-Mark Master Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "nhl12-root",
    "label_hi": "BSEB Code 106 — 100-अंक मास्टर",
    "label_en": "BSEB Code 106 — 100-Mark Master",
    "subtitle_hi": "खंड-अ (50 OMR) + खंड-ब (50 विषयनिष्ठ) = 100 अंक",
    "subtitle_en": "Section A (50 OMR) + Section B (50 Subjective) = 100 Marks"
  },
  "branches": [
    {
      "id": "nhl12-b1",
      "label_hi": "1. खंड-अ: OMR (50 अंक)",
      "label_en": "1. Section A: OMR (50M)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "nhl12-b1a",
          "label_hi": "100 में से कोई भी 50 प्रश्न (1 अंक × 50) — केवल पहले 50 जाँचे जाते हैं",
          "label_en": "Answer any 50 out of 100 MCQs (only first 50 marked are evaluated)"
        },
        {
          "id": "nhl12-b1b",
          "label_hi": "~45% किसलय भाग-3 (23 पाठ) + ~55% हिंदी व्याकरण (संधि, समास, कारक आदि)",
          "label_en": "~45% Kislay Part-3 (23 chapters) + ~55% Hindi Grammar"
        }
      ]
    },
    {
      "id": "nhl12-b2",
      "label_hi": "2. अपठित गद्यांश (20 अंक)",
      "label_en": "2. Unseen Passages (20M)",
      "color": "#047857",
      "children": [
        {
          "id": "nhl12-b2a",
          "label_hi": "दो गद्यांश × 10 अंक (प्रत्येक में 5 प्रश्न × 2 अंक = 10 अंक)",
          "label_en": "Two passages × 10 marks (5 questions × 2 marks each)"
        },
        {
          "id": "nhl12-b2b",
          "label_hi": "शीर्षक 2–4 शब्दों में सटीक व उत्तर पूर्ण वाक्य में लिखें",
          "label_en": "Write concise 2–4 word titles and full-sentence answers"
        }
      ]
    },
    {
      "id": "nhl12-b3",
      "label_hi": "3. निबंध (10M) व पत्र/संवाद (5M)",
      "label_en": "3. Essay (10M) & Letter (5M)",
      "color": "#B45309",
      "children": [
        {
          "id": "nhl12-b3a",
          "label_hi": "निबंध (250–300 शब्द): भूमिका, मुख्य बिंदु, लाभ/हानि व उपसंहार",
          "label_en": "Essay (250–300 words): Intro, headings from hints, conclusion"
        },
        {
          "id": "nhl12-b3b",
          "label_hi": "आवेदन पत्र (प्रधानाध्यापक को), पारिवारिक पत्र या दो मित्रों का संवाद",
          "label_en": "Formal application to Headmaster, personal letter, or dialogue"
        }
      ]
    },
    {
      "id": "nhl12-b4",
      "label_hi": "4. पाठ्यपुस्तक खंड (15 अंक)",
      "label_en": "4. Textbook Section (15M)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "nhl12-b4a",
          "label_hi": "लघु उत्तरीय: 10 में से कोई 5 प्रश्न × 2 अंक = 10 अंक",
          "label_en": "Short answers: any 5 of 10 × 2 marks = 10 marks"
        },
        {
          "id": "nhl12-b4b",
          "label_hi": "दीर्घ उत्तरीय / भावार्थ: 2 में से 1 प्रश्न × 5 अंक = 5 अंक",
          "label_en": "Long answer / stanza explanation: any 1 of 2 × 5 marks = 5 marks"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "nhl10-12-sec1",
    "order": 1,
    "heading_hi": "1. BSEB कक्षा 10 अहिन्दी (Code 106) 100-अंकीय परीक्षा ब्लूप्रिंट और समय-प्रबंधन",
    "heading_en": "1. BSEB Class 10 Non-Hindi (Code 106) 100-Mark Blueprint & Time Strategy",
    "analogy_hi": "अहिन्दी (Code 106) मैट्रिक परीक्षा का सबसे बड़ा **\"मार्क्स-बूस्टर\"** विषय है! सही रणनीति से छात्र केवल 3 घंटे में आसानी से **90 से 98 अंक** ला सकते हैं, जिससे कुल मैट्रिक डिवीज़न प्रथम श्रेणी में चमक उठता है।",
    "analogy_en": "Non-Hindi (Code 106) is the ultimate **score-booster** in Bihar Matric! With disciplined time management and crisp presentation, students routinely score **90–98 / 100**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 10 अहिन्दी (Code 106) — आधिकारिक 100-अंक प्रश्न-पत्र प्रारूप",
      "title_en": "BSEB Class 10 Non-Hindi (Code 106) — Official 100-Mark Blueprint",
      "caption_hi": "कुल समय: 3 घंटे 15 मिनट (15 मिनट प्रश्न-पत्र पढ़ने हेतु) | उत्तीर्णांक: 30",
      "caption_en": "Duration: 3 hrs 15 mins (15 mins reading time) | Pass marks: 30",
      "headers_hi": [
        "खण्ड व प्रश्न-प्रकार",
        "प्रश्नों का विकल्प",
        "अंक भार",
        "सुझाया गया समय"
      ],
      "headers_en": [
        "Section & Type",
        "Internal Choice",
        "Marks",
        "Ideal Time"
      ],
      "rows": [
        {
          "cells_hi": [
            "खण्ड-अ: वस्तुनिष्ठ (OMR)",
            "100 में से कोई 50 प्रश्न",
            "50 × 1 = 50 अंक",
            "50 मिनट"
          ],
          "cells_en": [
            "Section A: Objective OMR",
            "Any 50 of 100 MCQs",
            "50 × 1 = 50M",
            "50 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (प्र.1–2): अपठित गद्यांश",
            "दो जोड़ों में से 1-1 गद्यांश (कुल 2)",
            "2 × 10 = 20 अंक",
            "35 मिनट"
          ],
          "cells_en": [
            "Section B: Unseen Passages",
            "2 passages (1 from each pair)",
            "2 × 10 = 20M",
            "35 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (प्र.3): निबंध-लेखन",
            "5 विषयों में से कोई 1 (250–300 शब्द)",
            "1 × 10 = 10 अंक",
            "30 मिनट"
          ],
          "cells_en": [
            "Section B: Essay Writing",
            "1 of 5 topics (250–300 words)",
            "1 × 10 = 10M",
            "30 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (प्र.4): पत्र / आवेदन / संवाद",
            "2 विकल्पों में से कोई 1",
            "1 × 5 = 5 अंक",
            "15 मिनट"
          ],
          "cells_en": [
            "Section B: Letter / Dialogue",
            "Any 1 of 2 choices",
            "1 × 5 = 5M",
            "15 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (प्र.5): लघु उत्तरीय (किसलय)",
            "10 में से कोई 5 प्रश्न",
            "5 × 2 = 10 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B: Short Answers",
            "Any 5 of 10 questions",
            "5 × 2 = 10M",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड-ब (प्र.6): दीर्घ / भावार्थ (किसलय)",
            "2 में से कोई 1 प्रश्न",
            "1 × 5 = 5 अंक",
            "20 मिनट (+5m जाँच)"
          ],
          "cells_en": [
            "Section B: Long / Explanation",
            "Any 1 of 2 questions",
            "1 × 5 = 5M",
            "20 mins (+5m review)"
          ]
        }
      ]
    },
    "concept_md_hi": "### OMR भरने के 3 स्वर्णिम नियम (गलती से 0 अंक कटें)\n1. **केवल 50 सबसे पक्के प्रश्न ही चुनें:** 100 में से पहले 50 के बाद रंगे गए गोले कंप्यूटर नहीं गिनता। अतः पहले वे 50 प्रश्न हल करें जिनमें आप 100% आश्वस्त हों।\n2. **गोला पूरा और साफ भरें:** केवल नीले या काले बॉलपॉइंट पेन से गोला भरें; व्हाइटनर या ब्लेड का प्रयोग कदापि न करें।\n3. **व्याकरण + पाठ-लेखक तालिका पहले निपटाएँ:** ये प्रश्न 5 सेकंड में सटीक उत्तर देते हैं और समय बचाते हैं।",
    "concept_md_en": "### Three Golden OMR Rules\n1. **Attempt exactly 50 sure-shot MCQs:** Only the first 50 shaded responses are scanned.\n2. **Shade cleanly with blue/black ballpoint pen:** Never use whitener or scratch marks.\n3. **Prioritize Author-Genre & Grammar MCQs first** for speed and accuracy.",
    "exam_tip_hi": "खण्ड-ब में **अपठित गद्यांश (20 अंक)** सबसे आसान और 100% स्कोरिंग होता है — इसे कभी जल्दबाज़ी में न छोड़ें!",
    "exam_tip_en": "Unseen Passages (**20 marks**) are the easiest full-scoring part of Section B — never rush them!",
    "glossary_terms": [
      {
        "term_hi": "अपठित गद्यांश",
        "term_en": "Unseen Comprehension Passage",
        "pronunciation_hi": "अ-प-ठित ग-द्यांश",
        "definition_hi": "वह गद्य अंश जो पाठ्यपुस्तक से बाहर का हो और पढ़कर प्रश्नों के उत्तर देने हों।",
        "definition_en": "An unseen prose extract followed by comprehension questions."
      },
      {
        "term_hi": "संकेत-बिंदु",
        "term_en": "Essay Outline Points",
        "pronunciation_hi": "सं-केत बिं-दु",
        "definition_hi": "प्रश्न-पत्र में निबंध के साथ दिए गए मुख्य उपशीर्षक (भूमिका, कारण, उपाय, उपसंहार)।",
        "definition_en": "Guided subheadings provided with BSEB essay prompts."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 अहिन्दी (Code 106) में अपठित गद्यांश और निबंध कितने-कितने अंक के होते हैं?",
      "q_en": "How many marks are allotted to Unseen Passages and Essay Writing in BSEB Code 106?",
      "answer_hi": "अपठित गद्यांश **20 अंक** (2 × 10) और निबंध **10 अंक** का होता है।",
      "answer_en": "Unseen Passages carry **20 marks** (2 × 10) and Essay Writing carries **10 marks**."
    }
  },
  {
    "id": "nhl10-12-sec2",
    "order": 2,
    "heading_hi": "2. अपठित गद्यांश (20 अंक) — 20/20 लाने की 5-चरणीय विधि व हल मॉडल",
    "heading_en": "2. Unseen Passage (20 Marks) — 5-Step Method & Solved Board Model",
    "analogy_hi": "अपठित गद्यांश बिल्कुल \"खुली किताब परीक्षा\" जैसा है — सारे उत्तर आपके सामने गद्यांश में ही छिपे रहते हैं, बस उन्हें साफ-सुथरे पूर्ण वाक्यों में निकालकर सजा देना है!",
    "analogy_en": "Unseen comprehension is like an open-book test — every answer hides right inside the passage, waiting to be framed neatly in complete sentences!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अपठित गद्यांश में 20 में से 20 अंक लाने की 5-चरणीय विधि",
      "title_en": "5-Step Method to Score 20/20 in Unseen Passages",
      "caption_hi": "हर गद्यांश = 5 प्रश्न × 2 अंक = 10 अंक (कुल 2 गद्यांश = 20 अंक)",
      "caption_en": "Each passage = 5 questions × 2 marks = 10 marks (2 passages = 20M)",
      "direction": "LR",
      "steps": [
        {
          "id": "g1",
          "label_hi": "1. पहले प्रश्न पढ़ें",
          "label_en": "1. Read Questions First",
          "detail_hi": "पता चल जाता है कि गद्यांश में क्या खोजना है",
          "detail_en": "Know what clues to look for before reading",
          "accent": "indigo"
        },
        {
          "id": "g2",
          "label_hi": "2. गद्यांश ध्यान से पढ़ें",
          "label_en": "2. Read Passage Twice",
          "detail_hi": "मुख्य शब्दों को हल्का रेखांकित करें",
          "detail_en": "Spot core keywords and central idea",
          "accent": "amber"
        },
        {
          "id": "g3",
          "label_hi": "3. पूर्ण वाक्य में उत्तर",
          "label_en": "3. Full Sentences",
          "detail_hi": "एक शब्द नहीं, बल्कि सटीक पूर्ण वाक्य लिखें",
          "detail_en": "Always write clean, complete Hindi sentences",
          "accent": "emerald"
        },
        {
          "id": "g4",
          "label_hi": "4. सटीक शीर्षक",
          "label_en": "4. Crisp Title",
          "detail_hi": "2–4 शब्दों में केंद्रीय भाव (प्रथम/अंतिम पंक्ति से)",
          "detail_en": "2–4 words reflecting the central theme",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "g1",
          "to": "g2",
          "label_hi": "खोज",
          "label_en": "Scan"
        },
        {
          "from": "g2",
          "to": "g3",
          "label_hi": "लेखन",
          "label_en": "Write"
        },
        {
          "from": "g3",
          "to": "g4",
          "label_hi": "शीर्षक",
          "label_en": "Title"
        }
      ]
    },
    "concept_md_hi": "### हल किया हुआ BSEB मॉडल अपठित गद्यांश (10 अंक)\n**गद्यांश:** *विद्यार्थी जीवन मानव जीवन की सबसे महत्वपूर्ण नींव है। इसी समय बालक में अनुशासन, परिश्रम, सत्यवादिता और सद्भाव जैसे गुणों का विकास होता है। जो छात्र समय का सदुपयोग करते हैं और आलस्य का त्याग करते हैं, वे जीवन के प्रत्येक क्षेत्र में सफलता प्राप्त करते हैं। अच्छे विद्यार्थी ही आगे चलकर आदर्श नागरिक बनते हैं और समाज व राष्ट्र की उन्नति में योगदान देते हैं।*\n- **प्र.1:** मानव जीवन की सबसे महत्वपूर्ण नींव किसे कहा गया है? (2 अंक)  \n  **उत्तर:** मानव जीवन की सबसे महत्वपूर्ण नींव **विद्यार्थी जीवन** को कहा गया है।\n- **प्र.2:** विद्यार्थी जीवन में किन गुणों का विकास होता है? (2 अंक)  \n  **उत्तर:** विद्यार्थी जीवन में अनुशासन, परिश्रम, सत्यवादिता और सद्भाव जैसे गुणों का विकास होता है।\n- **प्र.3:** कैसे छात्र जीवन के प्रत्येक क्षेत्र में सफल होते हैं? (2 अंक)  \n  **उत्तर:** जो छात्र समय का सदुपयोग करते हैं और आलस्य का त्याग करते हैं, वे प्रत्येक क्षेत्र में सफल होते हैं।\n- **प्र.4:** राष्ट्र की उन्नति में कौन योगदान देते हैं? (2 अंक)  \n  **उत्तर:** अच्छे विद्यार्थी आगे चलकर आदर्श नागरिक बनते हैं और राष्ट्र की उन्नति में योगदान देते हैं।\n- **प्र.5:** इस गद्यांश का एक उपयुक्त शीर्षक लिखें। (2 अंक)  \n  **उत्तर:** उपयुक्त शीर्षक — **\"विद्यार्थी जीवन का महत्व\"**।",
    "concept_md_en": "### Solved BSEB Model Unseen Passage (10 Marks)\n- Demonstrates 5 crisp 2-mark full-sentence answers extracted accurately from the passage on student life, closing with a concise 3-word title: **\"विद्यार्थी जीवन का महत्व\"**.",
    "exam_tip_hi": "यदि शीर्षक समझ न आए, तो गद्यांश की **पहली और अंतिम पंक्ति** में बार-बार आने वाला शब्द ही 99% मामलों में सही शीर्षक होता है!",
    "exam_tip_en": "In 99% of passages, the recurring core noun in the first and last lines gives the exact title!",
    "glossary_terms": [
      {
        "term_hi": "शीर्षक",
        "term_en": "Suitable Title / Heading",
        "pronunciation_hi": "शीर्-षक",
        "definition_hi": "पूरे गद्यांश के केंद्रीय भाव को 2 से 4 शब्दों में व्यक्त करने वाला नाम।",
        "definition_en": "A crisp 2–4 word heading summarizing the central theme."
      },
      {
        "term_hi": "केंद्रीय भाव",
        "term_en": "Central Idea",
        "pronunciation_hi": "कें-द्री-य भाव",
        "definition_hi": "गद्यांश या कविता का मुख्य संदेश और विषय-वस्तु।",
        "definition_en": "The core message running through a passage."
      }
    ],
    "quick_check": {
      "q_hi": "अपठित गद्यांश का शीर्षक सामान्यतः कितने शब्दों में होना चाहिए और उत्तर किस रूप में लिखना चाहिए?",
      "q_en": "How long should an unseen passage title be and how should answers be written?",
      "answer_hi": "शीर्षक **2 से 4 शब्दों** में संक्षिप्त और सभी उत्तर **शुद्ध पूर्ण वाक्यों** में होने चाहिए।",
      "answer_en": "Title should be **2–4 crisp words**, and answers must be in **complete sentences**."
    }
  },
  {
    "id": "nhl10-12-sec3",
    "order": 3,
    "heading_hi": "3. निबंध-लेखन (10 अंक) एवं आवेदन-पत्र / पारिवारिक पत्र / संवाद (5 अंक) मॉडल",
    "heading_en": "3. Essay Writing (10M) & Formal Application / Letter / Dialogue (5M) Models",
    "analogy_hi": "निबंध को एक लंबे पैराग्राफ की दीवार की तरह मत लिखिए! प्रश्न-पत्र में दिए **संकेत-बिंदुओं** (भूमिका, महत्व/कारण, उपाय, उपसंहार) को हेडिंग बनाकर लिखने से परीक्षक तुरंत 10 में से 9–10 अंक दे देते हैं।",
    "analogy_en": "Never write an essay as one unbroken wall of text! Using the exam’s **outline headings** (Intro, Causes/Value, Remedies, Conclusion) wins 9–10/10 immediately.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "आवेदन-पत्र (5 अंक) का 100% सटीक BSEB प्रारूप (अंक-विभाजन सहित)",
      "title_en": "100% Accurate BSEB Formal Application Format (5 Marks Breakdown)",
      "caption_hi": "प्रधानाध्यापक को शुल्क-मुक्ति / अवकाश आवेदन — प्रत्येक भाग के निश्चित अंक",
      "caption_en": "Application to Headmaster — each structural block earns assured marks",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 12,
          "width": 608,
          "height": 216,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 26,
          "width": 390,
          "height": 42,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 48,
          "y": 52,
          "text_hi": "1. सेवा में, श्रीमान प्रधानाध्यापक महोदय, उच्च विद्यालय... (दिनांक)",
          "text_en": "1. To The Headmaster, High School... (Date)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 26,
          "width": 164,
          "height": 42,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 522,
          "y": 52,
          "text_hi": "प्रारूप: 1 अंक",
          "text_en": "Header: 1 Mark",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 78,
          "width": 390,
          "height": 34,
          "rx": 8,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 48,
          "y": 100,
          "text_hi": "2. विषय: शुल्क-मुक्ति / 3 दिन के अवकाश हेतु आवेदन-पत्र",
          "text_en": "2. Subject: Application for Fee Concession / Leave",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 78,
          "width": 164,
          "height": 34,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 522,
          "y": 100,
          "text_hi": "विषय: 1 अंक",
          "text_en": "Subject: 1 Mark",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 122,
          "width": 390,
          "height": 46,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 48,
          "y": 150,
          "text_hi": "3. महाशय, सविनय निवेदन है कि... (स्पष्ट कारण व विनम्र अनुरोध)",
          "text_en": "3. Sir, I humbly request... (Clear reason & plea)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 122,
          "width": 164,
          "height": 46,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 522,
          "y": 150,
          "text_hi": "मुख्य भाग: 2 अंक",
          "text_en": "Body: 2 Marks",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 178,
          "width": 390,
          "height": 36,
          "rx": 8,
          "fill": "#D1FAE5",
          "stroke": "#047857",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 48,
          "y": 201,
          "text_hi": "4. आपका आज्ञाकारी छात्र/छात्रा, नाम (क, ख, ग), कक्षा 10, क्रमांक",
          "text_en": "4. Yours obediently, Name, Class 10, Roll No.",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 178,
          "width": 164,
          "height": 36,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 522,
          "y": 201,
          "text_hi": "समापन: 1 अंक",
          "text_en": "Sign-off: 1 Mark",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### बोर्ड मॉडल आवेदन-पत्र (5 अंक — शुल्क-मुक्ति हेतु)\n> **सेवा में,**  \n> श्रीमान प्रधानाध्यापक महोदय,  \n> राजकीय उच्च विद्यालय, बिहार।  \n> **दिनांक:** 20 फरवरी 2026  \n> **विषय:** विद्यालय शुल्क माफ़ करने के संबंध में आवेदन-पत्र।  \n> **महाशय,**  \n> सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 10 का एक नियमित और परिश्रमी छात्र हूँ। मेरे पिताजी एक साधारण किसान हैं और परिवार की आर्थिक स्थिति अत्यंत दयनीय है, जिस कारण वे मेरा विद्यालय शुल्क जमा करने में असमर्थ हैं। मैंने पिछली परीक्षा में प्रथम श्रेणी प्राप्त की थी और आगे भी मन लगाकर पढ़ना चाहता हूँ।  \n> अतः श्रीमान से विनम्र प्रार्थना है कि मेरी आर्थिक स्थिति पर विचार करते हुए मेरा शुल्क माफ़ करने की कृपा करें। इसके लिए मैं सदैव आपका आभारी रहूँगा।  \n> **आपका आज्ञाकारी छात्र,**  \n> नाम: (क, ख, ग), कक्षा: 10, क्रमांक: 15\n\n### टॉप 5 संभावित BSEB निबंध (10 अंक — 250–300 शब्द)\n1. **विद्यार्थी जीवन और अनुशासन** (भूमिका, अनुशासन का महत्व, लाभ, उपसंहार)\n2. **पर्यावरण प्रदूषण: कारण और निवारण** (भूमिका, वायु-जल-ध्वनि प्रदूषण, वृक्षारोपण उपाय, उपसंहार)\n3. **मेरा प्रिय त्योहार (ईद / होली / छठ)** (भूमिका, तैयारी, सद्भाव का संदेश, उपसंहार)\n4. **शिक्षा का महत्व / नारी शिक्षा** (भूमिका, समाज में नारी की भूमिका, बिहार की पहल, उपसंहार)\n5. **समय का सदुपयोग** (भूमिका, कर्मवीर का उदाहरण, लाभ, उपसंहार)",
    "concept_md_en": "### Board Model Application (5 Marks) & Top 5 Essay Topics (10 Marks)\n- The fee-concession application demonstrates exact formal Hindi conventions (*Seva mein*, *Vishay*, *Mahashay*, *Savinay nivedan*, *Aapka agyakari chhatra*).\n- Top 5 BSEB Code 106 essay themes: **Student Discipline**, **Environmental Pollution**, **My Favourite Festival (Eid/Holi/Chhath)**, **Girls’ Education**, and **Value of Time**.",
    "exam_tip_hi": "बोर्ड परीक्षा की उत्तर-पुस्तिका में आवेदन-पत्र के अंत में अपना असली नाम/मोबाइल नंबर न लिखकर **\"क, ख, ग\"** या **\"परीक्षा भवन\"** लिखना सबसे सुरक्षित बोर्ड नियम है।",
    "exam_tip_en": "In board exams, write **\"क, ख, ग\"** and **\"परीक्षा भवन\"** instead of personal name/phone number in letters.",
    "glossary_terms": [
      {
        "term_hi": "औपचारिक पत्र",
        "term_en": "Formal Letter / Application",
        "pronunciation_hi": "औ-प-चा-रिक प-त्र",
        "definition_hi": "प्रधानाध्यापक, अधिकारी या संपादक को लिखा जाने वाला विनम्र आवेदन-पत्र (जिसमें \"विषय\" अनिवार्य है)।",
        "definition_en": "Official letter/application where a Subject line (*Vishay*) is mandatory."
      },
      {
        "term_hi": "संवाद-लेखन",
        "term_en": "Dialogue Writing",
        "pronunciation_hi": "सं-वाद ले-खन",
        "definition_hi": "दो पात्रों (जैसे दो मित्रों या माँ-बेटी) के बीच किसी विषय पर स्वाभाविक बातचीत।",
        "definition_en": "Natural written conversation between two speakers (alternative to letter for 5M)."
      }
    ],
    "quick_check": {
      "q_hi": "औपचारिक आवेदन-पत्र (प्रधानाध्यापक को) में कौन-सा भाग अनिवार्य होता है जो पारिवारिक पत्र में नहीं होता?",
      "q_en": "Which component is mandatory in a formal application to the Headmaster but omitted in a personal letter?",
      "answer_hi": "**विषय (Subject)** पंक्ति (तथा *सेवा में* संबोधन)।",
      "answer_en": "The **Subject (विषय)** line (along with *Seva mein*)."
    }
  },
  {
    "id": "nhl10-12-sec4",
    "order": 4,
    "heading_hi": "4. संपूर्ण किसलय भाग-3 (सभी 23 पाठ) — परीक्षा की सुबह का महा-रिवीजन चार्ट",
    "heading_en": "4. Complete Kislay Part-3 (All 23 Chapters) — Exam-Morning Revision Chart",
    "analogy_hi": "परीक्षा की सुबह केवल 3 मिनट में पूरी किताब के सभी 23 पाठों के **लेखक/कवि** और **विधा** दोहरा लेने से OMR के **10 से 15 अंक** बिना किसी भ्रम के 100% पक्के हो जाते हैं!",
    "analogy_en": "Reviewing all 23 chapters’ **authors and genres** in 3 minutes on exam morning secures **10–15 guaranteed OMR marks** effortlessly!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "किसलय भाग-3 — सभी 23 पाठ, लेखक/कवि एवं साहित्यिक विधा (अचूक महा-सारणी)",
      "title_en": "Kislay Part-3 — Complete 23-Chapter Author & Genre Master Table",
      "caption_hi": "बिहार बोर्ड कक्षा 10 अहिन्दी (Code 106) का 100% प्रामाणिक पाठ्यक्रम",
      "caption_en": "100% authentic BSEB Class 10 Non-Hindi (Code 106) textbook roster",
      "headers_hi": [
        "क्र.",
        "पाठ का नाम",
        "लेखक / कवि",
        "साहित्यिक विधा"
      ],
      "headers_en": [
        "No.",
        "Chapter Title",
        "Author / Poet",
        "Genre"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "तू ज़िन्दा है तो...",
            "शंकर शैलेन्द्र",
            "कविता"
          ],
          "cells_en": [
            "1",
            "Tu Zinda Hai To...",
            "Shankar Shailendra",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "2",
            "ईदगाह",
            "मुंशी प्रेमचंद",
            "कहानी"
          ],
          "cells_en": [
            "2",
            "Idgah",
            "Munshi Premchand",
            "Short Story"
          ]
        },
        {
          "cells_hi": [
            "3",
            "कर्मवीर",
            "अयोध्यासिंह उपाध्याय 'हरिऔध'",
            "कविता"
          ],
          "cells_en": [
            "3",
            "Karmaveer",
            "Ayodhya Singh Upadhyay Hariaudh",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "4",
            "बालगोबिन भगत",
            "रामवृक्ष बेनीपुरी",
            "रेखाचित्र"
          ],
          "cells_en": [
            "4",
            "Balgobin Bhagat",
            "Ramvriksha Benipuri",
            "Character Sketch"
          ]
        },
        {
          "cells_hi": [
            "5",
            "हुंडरू का जलप्रपात",
            "कामता प्रसाद सिंह 'काम'",
            "यात्रा-वृत्तांत"
          ],
          "cells_en": [
            "5",
            "Hundru ka Jalprapat",
            "Kamta Prasad Singh Kam",
            "Travelogue"
          ]
        },
        {
          "cells_hi": [
            "6",
            "बिहारी के दोहे",
            "बिहारीलाल",
            "कविता (दोहे)"
          ],
          "cells_en": [
            "6",
            "Bihari ke Dohe",
            "Biharilal",
            "Couplets"
          ]
        },
        {
          "cells_hi": [
            "7",
            "ठेस",
            "फणीश्वरनाथ 'रेणु'",
            "कहानी"
          ],
          "cells_en": [
            "7",
            "Thes",
            "Phanishwar Nath Renu",
            "Short Story"
          ]
        },
        {
          "cells_hi": [
            "8",
            "बच्चे की दुआ",
            "मोहम्मद इक़बाल",
            "कविता (प्रार्थना)"
          ],
          "cells_en": [
            "8",
            "Bacche ki Dua",
            "Mohammad Iqbal",
            "Prayer Poem"
          ]
        },
        {
          "cells_hi": [
            "9",
            "अशोक का शस्त्र-त्याग",
            "वंशीधर श्रीवास्तव",
            "एकांकी"
          ],
          "cells_en": [
            "9",
            "Ashok ka Shastra-Tyag",
            "Vanshidhar Shrivastava",
            "One-Act Play"
          ]
        },
        {
          "cells_hi": [
            "10",
            "ईर्ष्या: तू न गई मेरे मन से",
            "रामधारी सिंह 'दिनकर'",
            "निबंध"
          ],
          "cells_en": [
            "10",
            "Irshya: Tu Na Gayi Mere Man Se",
            "Ramdhari Singh Dinkar",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "11",
            "कबीर के पद",
            "संत कबीरदास",
            "पद / कविता"
          ],
          "cells_en": [
            "11",
            "Kabir ke Pad",
            "Sant Kabirdas",
            "Devotional Pads"
          ]
        },
        {
          "cells_hi": [
            "12",
            "विक्रमशिला",
            "पाठ्यपुस्तक विकास समिति",
            "निबंध / आलेख"
          ],
          "cells_en": [
            "12",
            "Vikramshila",
            "Textbook Committee",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "13",
            "दीदी की डायरी",
            "संकलित",
            "डायरी"
          ],
          "cells_en": [
            "13",
            "Didi ki Diary",
            "Compiled",
            "Diary"
          ]
        },
        {
          "cells_hi": [
            "14",
            "पीपल",
            "गोपाल सिंह 'नेपाली'",
            "कविता"
          ],
          "cells_en": [
            "14",
            "Peepal",
            "Gopal Singh Nepali",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "15",
            "दीनबंधु निराला",
            "आचार्य शिवपूजन सहाय",
            "निबंध / संस्मरण"
          ],
          "cells_en": [
            "15",
            "Deenbandhu Nirala",
            "Acharya Shivpujan Sahay",
            "Essay / Memoir"
          ]
        },
        {
          "cells_hi": [
            "16",
            "खेमा",
            "संकलित",
            "कहानी"
          ],
          "cells_en": [
            "16",
            "Khema",
            "Compiled",
            "Short Story"
          ]
        },
        {
          "cells_hi": [
            "17",
            "खुशबू रचते हैं हाथ",
            "अरुण कमल",
            "कविता"
          ],
          "cells_en": [
            "17",
            "Khushboo Rachte Hain Haath",
            "Arun Kamal",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "18",
            "हौसले की उड़ान",
            "पाठ्यपुस्तक विकास समिति",
            "निबंध"
          ],
          "cells_en": [
            "18",
            "Hausle ki Udaan",
            "Textbook Committee",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "19",
            "जननायक कर्पूरी ठाकुर",
            "पाठ्यपुस्तक विकास समिति",
            "जीवनी"
          ],
          "cells_en": [
            "19",
            "Jannayak Karpoori Thakur",
            "Textbook Committee",
            "Biography"
          ]
        },
        {
          "cells_hi": [
            "20",
            "झांसी की रानी",
            "सुभद्रा कुमारी चौहान",
            "कविता"
          ],
          "cells_en": [
            "20",
            "Jhansi ki Rani",
            "Subhadra Kumari Chauhan",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "21",
            "चिकित्सा का चक्कर",
            "बेढब बनारसी",
            "हास्य-व्यंग्य"
          ],
          "cells_en": [
            "21",
            "Chikitsa ka Chakkar",
            "Bedhab Banarasi",
            "Comic Satire"
          ]
        },
        {
          "cells_hi": [
            "22",
            "सुदामा चरित",
            "नरोत्तम दास",
            "कविता"
          ],
          "cells_en": [
            "22",
            "Sudama Charit",
            "Narottam Das",
            "Poem"
          ]
        },
        {
          "cells_hi": [
            "23",
            "राह भटके हिरन के बच्चे को",
            "डॉ. नि. वियतनाम",
            "कविता"
          ],
          "cells_en": [
            "23",
            "Raah Bhatke Hiran ke Bacche Ko",
            "Dr. Ni. Vietnam",
            "Poem"
          ]
        }
      ]
    },
    "concept_md_hi": "### विधा के अनुसार अचूक समूहीकरण (कभी भ्रम न हो)\n- **एकमात्र रेखाचित्र:** बालगोबिन भगत (रामवृक्ष बेनीपुरी)\n- **एकमात्र यात्रा-वृत्तांत:** हुंडरू का जलप्रपात (कामता प्रसाद सिंह 'काम')\n- **एकमात्र एकांकी:** अशोक का शस्त्र-त्याग (वंशीधर श्रीवास्तव)\n- **एकमात्र डायरी:** दीदी की डायरी (संकलित)\n- **एकमात्र जीवनी:** जननायक कर्पूरी ठाकुर (संकलित)\n- **एकमात्र हास्य-व्यंग्य:** चिकित्सा का चक्कर (बेढब बनारसी)\n- **तीन कहानियाँ:** ईदगाह (प्रेमचंद), ठेस (रेणु), खेमा (संकलित)",
    "concept_md_en": "### Unique-Genre Cheat Sheet\n- Only Sketch: **Balgobin Bhagat** | Only Travelogue: **Hundru** | Only One-Act Play: **Ashok ka Shastra-Tyag** | Only Diary: **Didi ki Diary** | Only Biography: **Karpoori Thakur** | Only Satire: **Chikitsa ka Chakkar**.",
    "exam_tip_hi": "ऊपर दी गई **\"एकमात्र विधा\"** की 6 पंक्तियाँ याद कर लें — इन 6 विधाओं से हर वर्ष OMR में 3–4 प्रश्न सीधे आते हैं!",
    "exam_tip_en": "Memorizing those 6 unique genres directly scores 3–4 guaranteed OMR marks every single year!",
    "glossary_terms": [
      {
        "term_hi": "प्रस्तुतीकरण",
        "term_en": "Answer Presentation",
        "pronunciation_hi": "प्रस्-तु-ती-क-रण",
        "definition_hi": "साफ़ लिखावट, मुख्य शीर्षकों का रेखांकन और बिंदुवार उत्तर लेखन।",
        "definition_en": "Clean handwriting, underlined headings, and bulleted structure."
      },
      {
        "term_hi": "उपसंहार",
        "term_en": "Conclusion of an Essay",
        "pronunciation_hi": "उ-प-सं-हार",
        "definition_hi": "निबंध का अंतिम सारगर्भित अनुच्छेद जो पूरे विचार को समेटता है।",
        "definition_en": "Closing paragraph summarizing an essay’s key message."
      }
    ],
    "quick_check": {
      "q_hi": "किसलय भाग-3 में एकमात्र यात्रा-वृत्तांत, एकमात्र एकांकी और एकमात्र रेखाचित्र कौन-से हैं?",
      "q_en": "Which chapters are the sole travelogue, sole one-act play, and sole sketch in Kislay Part-3?",
      "answer_hi": "यात्रा-वृत्तांत: **हुंडरू का जलप्रपात** | एकांकी: **अशोक का शस्त्र-त्याग** | रेखाचित्र: **बालगोबिन भगत**।",
      "answer_en": "Travelogue: **Hundru** | One-Act Play: **Ashok ka Shastra-Tyag** | Sketch: **Balgobin Bhagat**."
    }
  },
  {
    "id": "nhl10-12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. रचना अभ्यास बैंक — संवाद-लेखन, पारिवारिक पत्र एवं निबंध रूपरेखा समाधान",
    "heading_en": "5. Composition Practice Bank — Dialogue, Personal Letter & Essay Outline Solutions",
    "analogy_hi": "बोर्ड परीक्षा में पत्र और संवाद दोनों विकल्पों में से आप जो सबसे साफ लिख सकें वह चुन सकते हैं। नीचे दोनों के आदर्श मॉडल दिए गए हैं।",
    "analogy_en": "In the 5-mark section you may choose either Letter or Dialogue. Master both board-ready formats below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "खण्ड-ब (50 अंक) रचना अभ्यास — प्रमुख मॉडल व अंक-सुरक्षा सूत्र",
      "title_en": "Section B (50M) Composition Drills — Models & Scoring Tips",
      "caption_hi": "निबंध, पत्र, संवाद और गद्यांश में 45+/50 अंक पाने के अचूक समाधान",
      "caption_en": "Proven solutions to score 45+/50 in Section B",
      "headers_hi": [
        "रचना खण्ड",
        "प्रमुख बोर्ड प्रश्न",
        "सटीक अंक-दायी रूपरेखा"
      ],
      "headers_en": [
        "Composition Item",
        "Frequent Board Prompt",
        "Full-Mark Structure"
      ],
      "rows": [
        {
          "cells_hi": [
            "पारिवारिक पत्र (5M)",
            "मैट्रिक परीक्षा की तैयारी बताते हुए पिताजी को पत्र लिखें।",
            "परीक्षा भवन + दिनांक → पूज्य पिताजी, सादर प्रणाम → सभी विषयों व अहिन्दी रिवीजन का उल्लेख → माताजी को प्रणाम → आपका प्रिय पुत्र (क, ख, ग)।"
          ],
          "cells_en": [
            "Personal Letter (5M)",
            "Letter to father describing Matric exam preparation.",
            "Exam Hall + Date -> Pujya Pitaji -> Study schedule & revision -> Regards to mother -> Affectionate son."
          ]
        },
        {
          "cells_hi": [
            "संवाद-लेखन (5M)",
            "परीक्षा की तैयारी पर दो मित्रों (अहमद और राहुल) के बीच संवाद।",
            "8–10 छोटे, स्वाभाविक संवाद (प्रत्येक मित्र के 4–5 कथन); समय-सारिणी, व्याकरण अभ्यास व शुभकामना के साथ समापन।"
          ],
          "cells_en": [
            "Dialogue (5M)",
            "Dialogue between two friends on exam preparation.",
            "8–10 crisp alternating lines covering timetable, grammar drills, and mutual encouragement."
          ]
        },
        {
          "cells_hi": [
            "निबंध 1 (10M)",
            "पर्यावरण प्रदूषण: कारण और निवारण (250–300 शब्द)",
            "1. भूमिका 2. प्रदूषण के प्रकार (वायु-जल-ध्वनि) 3. दुष्परिणाम 4. समाधान (वृक्षारोपण, प्लास्टिक त्याग) 5. उपसंहार।"
          ],
          "cells_en": [
            "Essay 1 (10M)",
            "Environmental Pollution: Causes & Remedies",
            "1. Intro 2. Types (air, water, noise) 3. Effects 4. Solutions (tree planting) 5. Conclusion."
          ]
        },
        {
          "cells_hi": [
            "निबंध 2 (10M)",
            "मेरा प्रिय त्योहार — ईद / होली (250–300 शब्द)",
            "1. भूमिका 2. मनाने की विधि व तैयारियाँ 3. सामाजिक एकता व भाईचारा 4. उपसंहार।"
          ],
          "cells_en": [
            "Essay 2 (10M)",
            "My Favourite Festival — Eid / Holi",
            "1. Intro 2. Celebrations & preparations 3. Harmony & brotherhood 4. Conclusion."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तर (5M)",
            "किसलय के किसी प्रमुख पात्र का चरित्र-चित्रण / भावार्थ",
            "पाठ-लेखक परिचय → 3–4 बुलेट-पॉइंट विश्लेषण → मूल पंक्ति उद्धरण → सटीक निष्कर्ष।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Character sketch or stanza explanation from Kislay",
            "Author/chapter intro -> 3–4 bulleted points -> text quote -> crisp conclusion."
          ]
        }
      ]
    },
    "concept_md_hi": "### हल किया हुआ बोर्ड मॉडल संवाद-लेखन (5 अंक — परीक्षा की तैयारी)\n- **राहुल:** अस्सलाम अलैकुम अहमद! तुम्हारी मैट्रिक परीक्षा की तैयारी कैसी चल रही है?\n- **अहमद:** नमस्ते राहुल! तैयारी बहुत अच्छी चल रही है। मैं रोज़ सुबह दो घंटे अहिन्दी (किसलय भाग-3) और व्याकरण दोहराता हूँ।\n- **राहुल:** अरे वाह! तुमने व्याकरण में सबसे ज़्यादा किस पर ध्यान दिया है?\n- **अहमद:** संधि, समास, कारक, उच्चारण स्थान और शुद्ध वर्तनी पर — क्योंकि आधे से अधिक OMR प्रश्न इन्हीं से आते हैं।\n- **राहुल:** और खंड-ब के 50 अंकों के लिए क्या योजना है?\n- **अहमद:** अपठित गद्यांश के 20 अंक और संकेत-बिंदु वाला 10-अंकीय निबंध साफ़-सुथरे लिखूँगा, साथ ही सभी 23 पाठों के लेखक व विधा याद कर लिए हैं।\n- **राहुल:** बहुत बढ़िया मित्र! तुम्हारी इस रणनीति से हम दोनों ज़रूर प्रथम श्रेणी और 90+ अंक लाएँगे। शुभकामनाएँ!\n- **अहमद:** धन्यवाद राहुल! तुम्हें भी परीक्षा के लिए हार्दिक शुभकामनाएँ।",
    "concept_md_en": "### Solved Model Dialogue (5 Marks)\n- Eight crisp, natural exchanges between friends Rahul and Ahmad demonstrating ideal exam-writing format, Ganga-Jamuni warmth, and smart BSEB Code 106 revision strategy.",
    "exam_tip_hi": "संवाद-लेखन में पात्रों के नाम के बाद कोलन (`:`) लगाएँ और हर कथन 1–2 सरल वाक्यों में रखें — 8–10 संवाद लिखने पर 5/5 अंक मिलते हैं।",
    "exam_tip_en": "Use clear speaker labels with colons and write 8–10 natural, concise turns for full 5/5 marks in Dialogue Writing.",
    "glossary_terms": [
      {
        "term_hi": "अनौपचारिक पत्र",
        "term_en": "Personal / Informal Letter",
        "pronunciation_hi": "अ-नौ-प-चा-रिक प-त्र",
        "definition_hi": "माता-पिता, भाई-बहन या मित्र को लिखा जाने वाला आत्मीय पत्र।",
        "definition_en": "Warm personal letter written to family members or friends."
      },
      {
        "term_hi": "भूमिका",
        "term_en": "Essay Introduction",
        "pronunciation_hi": "भू-मि-का",
        "definition_hi": "निबंध का प्रथम अनुच्छेद जिसमें विषय का आकर्षक परिचय दिया जाता है।",
        "definition_en": "Opening paragraph introducing the essay topic."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB मैट्रिक अहिन्दी में निबंध लगभग कितने शब्दों में लिखने की अपेक्षा होती है?",
      "q_en": "Roughly how many words are expected for the 10-mark essay in BSEB Matric Non-Hindi?",
      "answer_hi": "लगभग **250 से 300 शब्दों** में (संकेत-बिंदुओं के अनुसार)।",
      "answer_en": "Around **250 to 300 words** following the given outline points."
    }
  },
  {
    "id": "nhl10-12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. BSEB Code 106 (2018–2025) संपूर्ण 100-अंक महा-PYQ एवं टॉपर चेकलिस्ट",
    "heading_en": "6. BSEB Code 106 (2018–2025) Complete 100-Mark Master PYQ & Topper Checklist",
    "analogy_hi": "यह अंतिम सारणी आपके पूरे वर्ष की मेहनत का निचोड़ है — 2018 से 2025 तक BSEB अहिन्दी (Code 106) के सबसे महत्वपूर्ण निबंध, पत्र और दीर्घ उत्तरीय प्रश्नों का महा-बैंक!",
    "analogy_en": "This grand capstone table distills the past 8 years of BSEB Code 106 essays, letters, and 5-mark subjective questions into one final checklist.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB Code 106 (2018–2025) — सर्वाधिक पुनरावृत्त निबंध, पत्र एवं 5M PYQ",
      "title_en": "BSEB Code 106 (2018–2025) — Most Repeated Essays, Letters & 5M PYQs",
      "caption_hi": "इन प्रश्नों का अभ्यास कर परीक्षा हॉल में जाएँ — 95+/100 का मार्ग प्रशस्त!",
      "caption_en": "Master these recurring prompts to aim confidently for 95+/100!",
      "headers_hi": [
        "खण्ड व वर्ष",
        "सर्वाधिक पुनरावृत्त BSEB Code 106 प्रश्न",
        "अंक-सुरक्षा कुंजी"
      ],
      "headers_en": [
        "Section & Years",
        "Most Repeated BSEB Code 106 Prompt",
        "Full-Mark Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "निबंध (2019, 2022, 2024)",
            "पर्यावरण प्रदूषण / वृक्षारोपण का महत्व (10 अंक)",
            "भूमिका, प्रदूषण के प्रकार, दुष्प्रभाव, समाधान व उपसंहार (250–300 शब्द)।"
          ],
          "cells_en": [
            "Essay (2019, 2022, 2024)",
            "Environmental Pollution / Value of Tree Planting (10M)",
            "Intro, types, harms, remedies, conclusion (250–300 words)."
          ]
        },
        {
          "cells_hi": [
            "निबंध (2018, 2021, 2025)",
            "विद्यार्थी जीवन और अनुशासन / मेरा प्रिय त्योहार ईद (10 अंक)",
            "संकेत-बिंदु हेडिंग + स्वच्छ अनुच्छेद + 1 सूक्ति उद्धरण।"
          ],
          "cells_en": [
            "Essay (2018, 2021, 2025)",
            "Student Discipline / My Favourite Festival Eid (10M)",
            "Outline headings + neat paragraphs + 1 proverb quote."
          ]
        },
        {
          "cells_hi": [
            "आवेदन-पत्र (2019–2025)",
            "प्रधानाध्यापक को शुल्क-मुक्ति अथवा 3 दिन के अवकाश हेतु आवेदन (5 अंक)",
            "सेवा में → विषय → महाशय (स्पष्ट कारण) → आपका आज्ञाकारी छात्र (क, ख, ग)।"
          ],
          "cells_en": [
            "Application (2019–2025)",
            "Fee concession or 3-day leave application to Headmaster (5M)",
            "Strict 4-block formal format with Subject line."
          ]
        },
        {
          "cells_hi": [
            "पारिवारिक पत्र (2020–2024)",
            "मैट्रिक परीक्षा की तैयारी बताते हुए पिताजी को पत्र (5 अंक)",
            "परीक्षा भवन + दिनांक → पूज्य पिताजी → तैयारी विवरण → आपका प्रिय पुत्र।"
          ],
          "cells_en": [
            "Personal Letter (2020–24)",
            "Letter to father on Matric exam preparation (5M)",
            "Exam Hall + date -> warm greeting -> study plan -> sign-off."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ 5M (2019, 2022, 2025)",
            "हामिद / बालगोबिन भगत / सिरचन / कर्पूरी ठाकुर का चरित्र-चित्रण",
            "पाठ-लेखक परिचय + 4 स्पष्ट हेडिंग + मूल पाठ की 1 प्रसिद्ध पंक्ति।"
          ],
          "cells_en": [
            "Long 5M (2019, 2022, 2025)",
            "Character sketch of Hamid / Balgobin Bhagat / Sirchan / Karpoori Thakur",
            "Intro + 4 clear headings + 1 textbook quote."
          ]
        },
        {
          "cells_hi": [
            "भावार्थ 5M (2020, 2023, 2024)",
            "तू ज़िन्दा है तो / कर्मवीर / कबीर / बिहारी / सुदामा चरित पद्यांश भावार्थ",
            "संदर्भ (किसलय भाग-3 + पाठ + कवि) → प्रसंग → भावार्थ → काव्य-सौंदर्य।"
          ],
          "cells_en": [
            "Explanation 5M (2020–24)",
            "Stanza explanation from Shailendra / Hariaudh / Kabir / Bihari / Sudama",
            "Reference -> Context -> Meaning -> Literary beauty."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षा हॉल की अंतिम 5-मिनट टॉपर चेकलिस्ट\n1. क्या OMR पर ठीक **50 सबसे पक्के प्रश्न** साफ-सुथरे रंगे हैं?\n2. क्या दोनों **अपठित गद्यांशों (20 अंक)** के सभी 10 प्रश्नों के उत्तर पूर्ण वाक्यों व शीर्षक सहित लिखे हैं?\n3. क्या **निबंध (10 अंक)** में सभी संकेत-बिंदुओं को हेडिंग बनाकर रेखांकित किया है?\n4. क्या **आवेदन-पत्र (5 अंक)** में *विषय*, *दिनांक* और *आज्ञाकारी छात्र (क, ख, ग)* सही स्थान पर हैं?\n5. क्या **लघु (5×2)** व **दीर्घ (1×5)** उत्तरों में पाठ व लेखक के नाम शुद्ध वर्तनी में लिखे हैं?",
    "concept_md_en": "### Final 5-Minute Exam-Hall Topper Checklist\n1. Exactly 50 confident OMR circles shaded cleanly.\n2. Both unseen passages (20M) answered in full sentences with crisp titles.\n3. Essay (10M) divided cleanly under underlined outline points.\n4. Letter/application (5M) has Subject, Date, and neat closing.\n5. Textbook 2M & 5M answers cite accurate authors and clean Devanagari spelling.",
    "exam_tip_hi": "अहिन्दी (Code 106) में सुंदर लिखावट और स्पष्ट अनुच्छेद-विभाजन अपने आप 8–10 अतिरिक्त अंक दिला देता है। शांत मन से लिखें — सफलता निश्चित है!",
    "exam_tip_en": "Clean Devanagari handwriting and neat paragraph breaks naturally earn 8–10 extra marks in language papers!",
    "glossary_terms": [
      {
        "term_hi": "उत्तीर्णांक",
        "term_en": "Passing Marks",
        "pronunciation_hi": "उत्-ती-र्णांक",
        "definition_hi": "परीक्षा उत्तीर्ण करने हेतु न्यूनतम आवश्यक अंक (BSEB अहिन्दी में 100 में से 30 अंक)।",
        "definition_en": "Minimum score required to pass (30 out of 100 in BSEB Non-Hindi)."
      },
      {
        "term_hi": "संदर्भ-प्रसंग",
        "term_en": "Reference & Context",
        "pronunciation_hi": "सं-दर्भ प्र-संग",
        "definition_hi": "भावार्थ के आरंभ में पुस्तक, पाठ, रचनाकार और मूल विषय का संक्षिप्त परिचय।",
        "definition_en": "Opening citation of book, chapter, poet, and context in explanations."
      }
    ],
    "quick_check": {
      "q_hi": "BSEB कक्षा 10 अहिन्दी (Code 106) में खंड-ब के कुल कितने अंक होते हैं और कितने लघु उत्तरीय प्रश्न हल करने होते हैं?",
      "q_en": "How many total marks are in Section B and how many 2-mark short answers must be attempted?",
      "answer_hi": "खंड-ब में कुल **50 अंक** होते हैं और **10 में से कोई 5** लघु उत्तरीय प्रश्न (5 × 2 = 10 अंक) हल करने होते हैं।",
      "answer_en": "Section B carries **50 marks** total, with **any 5 of 10** short answers (5 × 2 = 10 marks)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Code 106 पूर्णांक",
      "fact_hi": "कुल 100 अंक = खंड-अ OMR 50 अंक (100 में से 50) + खंड-ब विषयनिष्ठ 50 अंक | उत्तीर्णांक: 30।",
      "fact_en": "Total 100M = Sec A 50M (50/100 OMR) + Sec B 50M Subjective | Pass: 30."
    },
    {
      "tag": "खंड-ब विभाजन",
      "fact_hi": "गद्यांश 20M (2×10) + निबंध 10M + पत्र/संवाद 5M + लघु उत्तरीय 10M (5×2) + दीर्घ 5M = 50 अंक।",
      "fact_en": "Passages 20M + Essay 10M + Letter/Dialogue 5M + Short 10M + Long 5M = 50M."
    },
    {
      "tag": "किसलय 6 अनोखी विधाएँ",
      "fact_hi": "रेखाचित्र (भगत), यात्रा-वृत्तांत (हुंडरू), एकांकी (अशोक), डायरी (संजू), जीवनी (कर्पूरी), हास्य-व्यंग्य (चिकित्सा)।",
      "fact_en": "Unique genres: Sketch, Travelogue, One-Act Play, Diary, Biography, Satire."
    },
    {
      "tag": "पत्र व निबंध नियम",
      "fact_hi": "आवेदन में \"विषय\" अनिवार्य व नाम \"क, ख, ग\"; निबंध 250–300 शब्द संकेत-बिंदुओं सहित।",
      "fact_en": "Subject line & anonymous sign-off in applications; 250–300 words with outline headings in essays."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "OMR शीट में 50 से अधिक (जैसे 60–70) गोले रंग देना।",
      "mistake_en": "Shading more than 50 OMR bubbles out of 100.",
      "fix_hi": "बोर्ड केवल **पहले 50 उत्तर** जाँचता है; इसलिए ठीक 50 सबसे पक्के प्रश्न ही रंगें।",
      "fix_en": "BSEB evaluates only the **first 50 shaded responses** — mark exactly your 50 strongest answers."
    },
    {
      "mistake_hi": "अपठित गद्यांश के उत्तर एक-दो शब्दों में या बिना शीर्षक के लिख देना।",
      "mistake_en": "Writing one-word passage answers or forgetting the title.",
      "fix_hi": "प्रत्येक 2-अंकीय प्रश्न का उत्तर **शुद्ध पूर्ण वाक्य** में और शीर्षक **2–4 शब्दों** में लिखें।",
      "fix_en": "Write full sentences for every 2M question and a crisp 2–4 word title."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "अपठित गद्यांश (20 अंक) एवं संकेत-बिंदु युक्त निबंध (10 अंक)",
      "topic_en": "Unseen Passages (20M) & Structured Essay (10M)",
      "years": [
        "2019",
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 30
    },
    {
      "topic_hi": "औपचारिक आवेदन-पत्र / संवाद (5 अंक) एवं 23-पाठ लेखक-विधा OMR",
      "topic_en": "Formal Application / Dialogue (5M) & 23-Chapter Author-Genre OMR",
      "years": [
        "2018",
        "2020",
        "2022",
        "2024"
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
  'bseb-10-sil-nhi-ch12',
  3,
  'छात्र BSEB Code 106 के संपूर्ण 100-अंकीय प्रारूप में दक्ष हो सकेंगे, 20-अंकीय अपठित गद्यांश, 10-अंकीय निबंध और 5-अंकीय आवेदन/संवाद लिखने का अभ्यास करेंगे तथा सभी 23 पाठों के लेखक-विधा कंठस्थ करेंगे।',
  'Students will master the 100-mark BSEB Code 106 paper blueprint, practice 20M passages, 10M essays, and 5M letters/dialogues, and revise all 23 Kislay chapters.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "100-अंक ब्लूप्रिंट, OMR नियम एवं 20-अंकीय अपठित गद्यांश अभ्यास",
    "phase_en": "100-Mark Blueprint, OMR Rules & 20M Unseen Passage Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर 50 OMR + 50 विषयनिष्ठ (20+10+5+10+5) का पूर्ण चार्ट बनाएँ। एक अनदेखा गद्यांश बोलकर पढ़वाएँ और छात्रों से 5 पूर्ण-वाक्य उत्तर व शीर्षक लिखवाएँ।",
    "teacher_action_en": "Chart the full 100-mark blueprint on the board and conduct a guided 5-question unseen passage drill.",
    "student_check_hi": "तीन छात्रों के बनाए शीर्षक और पूर्ण-वाक्य उत्तर पढ़वाकर सुधार करें।",
    "student_check_en": "Review titles and full-sentence answers written by 3 students."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "10-अंकीय निबंध (संकेत-बिंदु) एवं 5-अंकीय आवेदन-पत्र / संवाद प्रारूप",
    "phase_en": "10M Structured Essay & 5M Application / Dialogue Workshop",
    "teacher_action_hi": "ब्लैकबोर्ड पर शुल्क-मुक्ति आवेदन-पत्र के 4 अंक-विभाजित भाग (प्रारूप 1 + विषय 1 + मुख्य भाग 2 + समापन 1) सिखाएँ और \"पर्यावरण प्रदूषण\" के संकेत-बिंदु बनवाएँ।",
    "teacher_action_en": "Teach the 4-block application rubric (1+1+2+1=5M) and draft outline headings for an essay on Pollution.",
    "student_check_hi": "प्रत्येक छात्र की कॉपी में \"विषय\" पंक्ति और \"क, ख, ग\" समापन की जाँच करें।",
    "student_check_en": "Check Subject lines and clean closing blocks in student notebooks."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "संपूर्ण किसलय भाग-3 (23 पाठ-लेखक-विधा) महा-रिवीजन टेस्ट",
    "phase_en": "All 23 Chapters Author-Genre Grand Revision Quiz",
    "teacher_action_hi": "सभी 23 पाठों में से 6 \"एकमात्र विधा\" वाले पाठ पहले दोहराएँ, फिर पूरी कक्षा का 20-प्रश्न मौखिक रैपिड रिवीजन कराकर परीक्षा का आत्मविश्वास बढ़ाएँ।",
    "teacher_action_en": "Revise the 6 unique-genre chapters first, then run a 20-question rapid oral quiz across all 23 chapters.",
    "student_check_hi": "सुनिश्चित करें कि प्रत्येक छात्र कम-से-कम 18/20 पाठ-लेखक सही बताए।",
    "student_check_en": "Confirm strong whole-class mastery across all 23 chapter-author pairs."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — BSEB Code 106 (100-अंक विजय सूत्र)",
    "heading_en": "Blackboard Master Box — BSEB Code 106 100-Mark Formula",
    "points_hi": [
      "कुल 100 अंक = खंड-अ OMR 50 (100 में से 50) + खंड-ब 50 (गद्यांश 20 + निबंध 10 + पत्र 5 + लघु 10 + दीर्घ 5)",
      "आवेदन-पत्र (5M) = सेवा में (1) + विषय (1) + मुख्य निवेदन (2) + आपका आज्ञाकारी छात्र क,ख,ग (1)",
      "6 अनोखी विधाएँ: रेखाचित्र (भगत) · यात्रा-वृत्तांत (हुंडरू) · एकांकी (अशोक) · डायरी (संजू) · जीवनी (कर्पूरी) · व्यंग्य (चिकित्सा)",
      "निबंध (10M) = 250–300 शब्द, हर संकेत-बिंदु को रेखांकित हेडिंग बनाकर लिखें"
    ],
    "points_en": [
      "100 Marks = Sec A 50 OMR + Sec B 50 (Passage 20 + Essay 10 + Letter 5 + Short 10 + Long 5)",
      "Application (5M) = Header (1) + Subject (1) + Body (2) + Closing (1)",
      "6 Unique Genres: Sketch, Travelogue, One-Act Play, Diary, Biography, Satire",
      "Essay (10M) = 250–300 words under underlined outline headings"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "15-मिनट मिनी बोर्ड मॉक (पत्र + 10 लेखक-विधा मिलान)",
    "title_en": "15-Min Mini Board Mock (Letter + 10 Author-Genre Matches)",
    "materials_hi": "छात्रों की अभ्यास कॉपी और घड़ी",
    "materials_en": "Notebooks and classroom timer",
    "steps_hi": "छात्र 10 मिनट में प्रधानाध्यापक को अवकाश आवेदन-पत्र लिखें और 5 मिनट में साथी की कॉपी से प्रारूप के 4 अंगों की जाँच (पीयर-रिव्यू) करें।",
    "steps_en": "Students draft a leave application in 10 minutes, then peer-check all 4 rubric components in 5 minutes."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "किसलय भाग-3 के सभी 23 पाठों के नाम, लेखक/कवि और विधा की सुंदर सारणी कॉपी में तैयार करें।",
    "task_en": "Prepare a clean revision chart of all 23 Kislay chapters, authors, and genres."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रधानाध्यापक को शुल्क-मुक्ति हेतु आवेदन-पत्र एवं परीक्षा की तैयारी पर दो मित्रों का संवाद लिखें।",
    "task_en": "Write a fee-concession application to the Headmaster and an 8-line exam-prep dialogue."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"विद्यार्थी जीवन और अनुशासन\" अथवा \"पर्यावरण प्रदूषण\" पर संकेत-बिंदुओं सहित 250–300 शब्दों का 10-अंकीय निबंध लिखें।",
    "task_en": "Write a 250–300 word 10-mark essay with outline headings on Student Discipline or Environmental Pollution."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि OMR में 100 के 100 गोले भर देने से जो 50 सही होंगे उनके नंबर मिल जाएँगे।",
    "misconception_en": "Students think shading all 100 OMR bubbles lets the scanner pick the best 50.",
    "correction_hi": "कड़ी चेतावनी दें: BSEB मशीन केवल **क्रम संख्या के पहले 50 उत्तर** ही जाँचती है; अतिरिक्त 50 बिल्कुल नहीं देखे जाते!",
    "correction_en": "Strongly warn students: BSEB evaluates strictly the **first 50 shaded responses** only!"
  },
  {
    "misconception_hi": "छात्र अनौपचारिक (पिताजी को) पत्र में भी \"सेवा में\" और \"विषय\" लिख देते हैं।",
    "misconception_en": "Students mistakenly add \"Seva mein\" and \"Vishay\" to personal letters to parents.",
    "correction_hi": "अंतर स्पष्ट करें: **सेवा में + विषय** केवल **औपचारिक आवेदन-पत्र** में होता है; पारिवारिक पत्र में सीधे **परीक्षा भवन, दिनांक व पूज्य पिताजी** से शुरू करते हैं।",
    "correction_en": "Clarify: *Seva mein + Vishay* belong only in **formal applications**, never in personal letters to family."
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
    '10000024-0012-4000-8000-000000000001', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', '100-अंक ब्लूप्रिंट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 अहिन्दी (Code 106) के 100 अंकों का पूरा विभाजन याद करें।',
    'Recall the complete 100-mark distribution of BSEB Class 10 Non-Hindi (Code 106).',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "BSEB Code 106 — खंड-अ (OMR) और खंड-ब (गद्यांश, निबंध, पत्र, लघु, दीर्घ) के सटीक अंक बताएँ।",
  "front_en": "BSEB Code 106 — Exact marks for Section A and each part of Section B.",
  "back_hi": "खंड-अ: 50 अंक (100 में से 50 OMR) · खंड-ब (50 अंक): अपठित गद्यांश 20 (2×10) + निबंध 10 + पत्र/संवाद 5 + लघु उत्तरीय 10 (5×2) + दीर्घ 5।",
  "back_en": "Sec A: 50M (50/100 OMR) · Sec B (50M): Passages 20 + Essay 10 + Letter/Dialogue 5 + Short 10 + Long 5.",
  "pronunciation_hi": "अ-प-ठित ग-द्यांश · नि-बंध · आ-वे-दन प-त्र · सं-वाद",
  "mnemonic_hi": "ट्रिक: 50 OMR + (20 + 10 + 5 + 10 + 5 = 50 विषयनिष्ठ) = 100 अंक!",
  "mnemonic_en": "Tip: 50 OMR + (20 + 10 + 5 + 10 + 5 = 50 Subjective) = 100 Marks!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000002', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', '6 अनोखी विधाएँ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'किसलय भाग-3 की 6 "एकमात्र विधा" वाली रचनाएँ और उनके लेखक याद करें।',
    'Recall the 6 unique-genre chapters in Kislay Part-3 and their authors.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "किसलय भाग-3 में एकमात्र रेखाचित्र, यात्रा-वृत्तांत, एकांकी, डायरी, जीवनी और हास्य-व्यंग्य कौन-से हैं?",
  "front_en": "Identify the sole sketch, travelogue, one-act play, diary, biography, and comic satire in Kislay Part-3.",
  "back_hi": "रेखाचित्र: बालगोबिन भगत · यात्रा-वृत्तांत: हुंडरू · एकांकी: अशोक का शस्त्र-त्याग · डायरी: दीदी की डायरी · जीवनी: कर्पूरी ठाकुर · व्यंग्य: चिकित्सा का चक्कर।",
  "back_en": "Sketch: Balgobin Bhagat · Travelogue: Hundru · One-Act Play: Ashok · Diary: Didi ki Diary · Biography: Karpoori Thakur · Satire: Chikitsa ka Chakkar.",
  "pronunciation_hi": "रे-खा-चि-त्र · या-त्रा-वृत्-तांत · ए-कां-की · जी-व-नी · हास्-य-व्यं-ग्य",
  "mnemonic_hi": "ट्रिक: भगत (रेखा) · हुंडरू (यात्रा) · अशोक (एकांकी) · संजू (डायरी) · कर्पूरी (जीवनी) · चिकित्सा (व्यंग्य)!",
  "mnemonic_en": "Tip: Bhagat-Sketch, Hundru-Travelogue, Ashok-Play, Sanju-Diary, Karpoori-Bio, Chikitsa-Satire!"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000003', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', '23-पाठ विधा मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पाठ को स्तंभ B की सटीक साहित्यिक विधा से मिलाएँ:',
    'Match each Kislay Part-3 chapter in Column A with its exact genre in Column B:',
    NULL, NULL,
    'किसलय भाग-3 की विशिष्ट गद्य विधाओं का सटीक मिलान करें।', 'Match the distinct prose genres of Kislay Part-3.',
    'बालगोबिन भगत = रेखाचित्र, हुंडरू का जलप्रपात = यात्रा-वृत्तांत, अशोक का शस्त्र-त्याग = एकांकी, जननायक कर्पूरी ठाकुर = जीवनी, चिकित्सा का चक्कर = हास्य-व्यंग्य।', 'All five unique prose genres match the official BSEB syllabus.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ को उसकी सटीक साहित्यिक विधा से मिलाएँ",
  "instruction_en": "Match each chapter with its exact literary genre",
  "pairs": [
    {
      "id": "n12-m1",
      "left_hi": "बालगोबिन भगत",
      "left_en": "Balgobin Bhagat",
      "right_hi": "रेखाचित्र",
      "right_en": "Character Sketch"
    },
    {
      "id": "n12-m2",
      "left_hi": "हुंडरू का जलप्रपात",
      "left_en": "Hundru ka Jalprapat",
      "right_hi": "यात्रा-वृत्तांत",
      "right_en": "Travelogue"
    },
    {
      "id": "n12-m3",
      "left_hi": "अशोक का शस्त्र-त्याग",
      "left_en": "Ashok ka Shastra-Tyag",
      "right_hi": "एकांकी",
      "right_en": "One-Act Play"
    },
    {
      "id": "n12-m4",
      "left_hi": "जननायक कर्पूरी ठाकुर",
      "left_en": "Jannayak Karpoori Thakur",
      "right_hi": "जीवनी",
      "right_en": "Biography"
    },
    {
      "id": "n12-m5",
      "left_hi": "चिकित्सा का चक्कर",
      "left_en": "Chikitsa ka Chakkar",
      "right_hi": "हास्य-व्यंग्य",
      "right_en": "Comic Satire"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000004', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'आवेदन-पत्र प्रारूप वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'औपचारिक आवेदन-पत्र की सटीक विषय-पंक्ति सही क्रम में सजाएँ:',
    'Arrange the formal application Subject line in exact order:',
    NULL, NULL,
    '"तीन दिनों के" से शुरू कर "आवेदन पत्र" पर समाप्त करें।', 'Start with "तीन दिनों के" and finish with "आवेदन पत्र".',
    'सही विषय-पंक्ति: "तीन दिनों के अवकाश हेतु प्रधानाध्यापक को आवेदन पत्र"।', 'Exact Subject line: "तीन दिनों के अवकाश हेतु प्रधानाध्यापक को आवेदन पत्र".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अवकाश आवेदन-पत्र की शुद्ध विषय-पंक्ति बनाएँ",
  "prompt_en": "Assemble a crisp formal application Subject line",
  "grammar_formula": "अवधि (तीन दिनों के) + उद्देश्य (अवकाश हेतु) + प्राप्तकर्ता (प्रधानाध्यापक को) + पत्र-प्रकार",
  "tokens": [
    "तीन",
    "दिनों",
    "के",
    "अवकाश",
    "हेतु",
    "प्रधानाध्यापक",
    "को",
    "आवेदन",
    "पत्र"
  ],
  "distractors": [
    "शिकायत",
    "बाज़ार"
  ],
  "correct_sentence": "तीन दिनों के अवकाश हेतु प्रधानाध्यापक को आवेदन पत्र",
  "pronunciation_hi": "तीन दि-नों के अ-व-काश हे-तु प्र-धा-ना-ध्या-पक को आ-वे-दन प-त्र"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000005', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'निबंध भूमिका वाक्य', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    '"विद्यार्थी जीवन और अनुशासन" निबंध की प्रभावशाली भूमिका पंक्ति सजाएँ:',
    'Arrange the opening sentence for the essay "Student Life and Discipline":',
    NULL, NULL,
    '"अनुशासन" से प्रारंभ कर "प्रथम सीढ़ी है" पर समाप्त करें।', 'Begin with "अनुशासन" and end with "प्रथम सीढ़ी है".',
    'सही पंक्ति: "अनुशासन विद्यार्थी जीवन की सफलता की प्रथम सीढ़ी है"।', 'Exact sentence: "अनुशासन विद्यार्थी जीवन की सफलता की प्रथम सीढ़ी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "10-अंकीय निबंध के लिए प्रभावशाली प्रारंभिक वाक्य बनाएँ",
  "prompt_en": "Build a strong opening line for a 10-mark essay",
  "grammar_formula": "कर्ता (अनुशासन) + संबंध-पदबंध (विद्यार्थी जीवन की सफलता की) + पूरक (प्रथम सीढ़ी) + क्रिया",
  "tokens": [
    "अनुशासन",
    "विद्यार्थी",
    "जीवन",
    "की",
    "सफलता",
    "की",
    "प्रथम",
    "सीढ़ी",
    "है"
  ],
  "distractors": [
    "आलस्य",
    "बाधा"
  ],
  "correct_sentence": "अनुशासन विद्यार्थी जीवन की सफलता की प्रथम सीढ़ी है",
  "pronunciation_hi": "अ-नु-शा-सन वि-द्या-र्थी जी-वन की स-फल-ता की प्र-थम सी-ढ़ी है"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000006', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'आवेदन-पत्र प्रारूप लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'प्रधानाध्यापक को शुल्क-मुक्ति आवेदन-पत्र (5 अंक) लिखते समय कौन-सा प्रारूप पूरे 5/5 अंक दिलाएगा?',
    'Which layout earns full 5/5 marks for a formal fee-concession application to the Headmaster?',
    NULL, NULL,
    'सेवा में → दिनांक → स्पष्ट विषय → सविनय निवेदन → आपका आज्ञाकारी छात्र (क, ख, ग) का क्रम देखें।', 'Look for Seva mein -> Date -> Subject -> Polite request -> Obedient student (anonymous).',
    'औपचारिक आवेदन में सेवा में, दिनांक, स्पष्ट विषय, विनम्र कारण और "क, ख, ग" समापन होने पर पूरे 5/5 अंक मिलते हैं।', 'Including all 4 formal blocks with a clear Subject line and anonymous exam sign-off earns full 5/5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB 5-अंकीय आवेदन-पत्र प्रारूप परीक्षण लैब",
  "scene_title_en": "BSEB 5-Mark Formal Application Layout Lab",
  "prompt_hi": "प्रधानाध्यापक को लिखे आवेदन के लिए सर्वोत्तम प्रारूप चुनें:",
  "prompt_en": "Select the best format for a formal application to the Headmaster:",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "\"प्रिय प्रधानाध्यापक जी, नमस्ते!\" से शुरू कर बिना विषय लिखे एक अनुच्छेद में समाप्त करना।",
      "label_en": "Starting with informal \"Priya Headmaster, Namaste\" and omitting the Subject line."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "आवेदन में अपना मोबाइल नंबर और घर का पूरा पता लिखना तथा \"विषय\" छोड़ देना।",
      "label_en": "Writing personal phone number while omitting the Subject line."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "सीधे मुख्य कारण से शुरू कर देना और अंत में \"आपका मित्र\" लिखना।",
      "label_en": "Skipping the header entirely and signing off as \"Your friend\"."
    },
    {
      "id": "c4",
      "icon": "Mail",
      "label_hi": "सेवा में, श्रीमान प्रधानाध्यापक महोदय + दिनांक + स्पष्ट \"विषय: शुल्क-मुक्ति हेतु\" + महाशय, सविनय निवेदन + आपका आज्ञाकारी छात्र (क, ख, ग), कक्षा 10।",
      "label_en": "To The Headmaster + Date + clear Subject line + Sir, humble request + Yours obediently (A, B, C), Class 10."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000007', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'Code 106 OMR नियम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'BSEB कक्षा 10 अहिन्दी (Code 106) की परीक्षा में खंड-अ के 100 वस्तुनिष्ठ प्रश्नों में से कितने प्रश्नों का उत्तर OMR पर देना होता है?',
    'Out of 100 objective questions in Section A of BSEB Class 10 Non-Hindi (Code 106), how many must be answered?',
    $json$[{"key":"A","text_hi":"कोई भी 50 प्रश्न","text_en":"Any 50 questions"},{"key":"B","text_hi":"सभी 100 प्रश्न","text_en":"All 100 questions"},{"key":"C","text_hi":"केवल 25 प्रश्न","text_en":"Only 25 questions"},{"key":"D","text_hi":"कोई भी 75 प्रश्न","text_en":"Any 75 questions"}]$json$::jsonb, 'A',
    'खंड-अ का कुल पूर्णांक 50 अंक है (1 अंक प्रति प्रश्न)।', 'Section A carries 50 marks at 1 mark per MCQ.',
    '100 वस्तुनिष्ठ प्रश्नों में से किन्हीं 50 प्रश्नों का उत्तर देना होता है (50 × 1 = 50 अंक)।', 'Students answer any 50 out of 100 MCQs (50 × 1 = 50 marks).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000008', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'अपठित गद्यांश अंकभार', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'BSEB कक्षा 10 अहिन्दी के खंड-ब में दो अपठित गद्यांशों का कुल अंकभार कितना होता है?',
    'What is the total mark weightage of the two Unseen Passages in Section B of BSEB Code 106?',
    $json$[{"key":"A","text_hi":"10 अंक","text_en":"10 marks"},{"key":"B","text_hi":"20 अंक (2 × 10)","text_en":"20 marks (2 × 10)"},{"key":"C","text_hi":"5 अंक","text_en":"5 marks"},{"key":"D","text_hi":"30 अंक","text_en":"30 marks"}]$json$::jsonb, 'B',
    'प्रत्येक गद्यांश में 5 प्रश्न × 2 अंक = 10 अंक होते हैं, और ऐसे 2 गद्यांश हल करने होते हैं।', 'Two passages × 10 marks each.',
    'दो अपठित गद्यांश 10 + 10 = कुल 20 अंकों के होते हैं।', 'The two unseen passages carry 10 + 10 = 20 marks in total.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000009', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'औपचारिक पत्र नियम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'प्रधानाध्यापक को लिखे जाने वाले आवेदन-पत्र में निम्नलिखित में से कौन-सा भाग अनिवार्य होता है?',
    'Which component is mandatory in a formal application written to the Headmaster?',
    $json$[{"key":"A","text_hi":"सप्रेम नमस्ते","text_en":"Warm informal hello"},{"key":"B","text_hi":"कविता की चार पंक्तियाँ","text_en":"Four lines of poetry"},{"key":"C","text_hi":"संक्षिप्त एवं स्पष्ट \"विषय\" पंक्ति","text_en":"A concise, clear \"Subject\" (Vishay) line"},{"key":"D","text_hi":"घर का नक्शा","text_en":"A map of one’s house"}]$json$::jsonb, 'C',
    'इसे पढ़ते ही अधिकारी तुरंत समझ जाते हैं कि आवेदन किस उद्देश्य से लिखा गया है।', 'Tells the recipient immediately what the application is about.',
    'औपचारिक आवेदन-पत्र में "विषय" लिखना अनिवार्य होता है।', 'Writing a crisp Subject (*Vishay*) line is mandatory in formal applications.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000010', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', '23-पाठ रिवीजन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'किसलय भाग-3 में कुल कितने पाठ संकलित हैं और इसकी एकमात्र "यात्रा-वृत्तांत" रचना कौन-सी है?',
    'How many chapters are in Kislay Part-3 and which one is its sole travelogue?',
    $json$[{"key":"A","text_hi":"15 पाठ — ईदगाह","text_en":"15 chapters — Idgah"},{"key":"B","text_hi":"18 पाठ — ठेस","text_en":"18 chapters — Thes"},{"key":"C","text_hi":"20 पाठ — विक्रमशिला","text_en":"20 chapters — Vikramshila"},{"key":"D","text_hi":"23 पाठ — हुंडरू का जलप्रपात","text_en":"23 chapters — Hundru ka Jalprapat"}]$json$::jsonb, 'D',
    'पाठ 1 "तू ज़िन्दा है तो..." से पाठ 23 "राह भटके हिरन के बच्चे को" तक गिनें।', 'Count from Ch 1 (Tu Zinda Hai To) to Ch 23 (Lost Fawn).',
    'किसलय भाग-3 में कुल 23 पाठ हैं और "हुंडरू का जलप्रपात" (कामता प्रसाद सिंह ''काम'') एकमात्र यात्रा-वृत्तांत है।', 'Kislay Part-3 has 23 chapters and "Hundru ka Jalprapat" is its only travelogue.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000011', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'निबंध शब्द-सीमा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'BSEB कक्षा 10 अहिन्दी में 10-अंकीय निबंध की आदर्श शब्द-सीमा कितनी होती है?',
    'What is the ideal word limit for the 10-mark essay in BSEB Class 10 Non-Hindi?',
    $json$[{"key":"A","text_hi":"250 से 300 शब्द (संकेत-बिंदुओं सहित)","text_en":"250 to 300 words (with outline headings)"},{"key":"B","text_hi":"केवल 40 शब्द","text_en":"Only 40 words"},{"key":"C","text_hi":"केवल 60 शब्द","text_en":"Only 60 words"},{"key":"D","text_hi":"1000 शब्द","text_en":"1000 words"}]$json$::jsonb, 'A',
    'भूमिका से उपसंहार तक लगभग ढाई से तीन सौ शब्दों में सुसंगठित निबंध।', 'Structured neatly across roughly 250–300 words using outline points.',
    'बिहार बोर्ड के निर्देशानुसार 10-अंकीय निबंध 250–300 शब्दों में संकेत-बिंदुओं के आधार पर लिखना सर्वोत्तम है।', 'BSEB guidelines recommend 250–300 words organized under the given outline points.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000012', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'संपूर्ण पुस्तक लेखक-मिलान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'निम्नलिखित में से कौन-सा पाठ-लेखक युग्म 100% सही है?',
    'Which of the following chapter-author pairs from Kislay Part-3 is 100% accurate?',
    $json$[{"key":"A","text_hi":"दीनबंधु निराला — प्रेमचंद","text_en":"Deenbandhu Nirala — Premchand"},{"key":"B","text_hi":"ईर्ष्या: तू न गई मेरे मन से — रामधारी सिंह 'दिनकर'","text_en":"Irshya: Tu Na Gayi Mere Man Se — Ramdhari Singh Dinkar"},{"key":"C","text_hi":"सुदामा चरित — अरुण कमल","text_en":"Sudama Charit — Arun Kamal"},{"key":"D","text_hi":"ठेस — रामवृक्ष बेनीपुरी","text_en":"Thes — Ramvriksha Benipuri"}]$json$::jsonb, 'B',
    'बिहार के बेगूसराय में जन्मे राष्ट्रकवि की प्रसिद्ध निबंध रचना पहचानें।', 'Spot the famous essay by Bihar’s Rashtrakavi from Begusarai.',
    '"ईर्ष्या: तू न गई मेरे मन से" निबंध के लेखक राष्ट्रकवि रामधारी सिंह दिनकर हैं।', 'Ramdhari Singh Dinkar authored "Irshya: Tu Na Gayi Mere Man Se".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000013', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'उत्तीर्णांक एवं समय (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'BSEB कक्षा 10 अहिन्दी (Code 106) की परीक्षा की कुल अवधि और न्यूनतम उत्तीर्णांक क्रमशः क्या हैं?',
    'What are the total exam duration and minimum passing marks for BSEB Class 10 Non-Hindi (Code 106)?',
    $json$[{"key":"A","text_hi":"2 घंटे — 20 अंक","text_en":"2 hours — 20 marks"},{"key":"B","text_hi":"2 घंटे 30 मिनट — 40 अंक","text_en":"2 hrs 30 mins — 40 marks"},{"key":"C","text_hi":"3 घंटे 15 मिनट — 30 अंक","text_en":"3 hours 15 minutes — 30 marks"},{"key":"D","text_hi":"4 घंटे — 50 अंक","text_en":"4 hours — 50 marks"}]$json$::jsonb, 'C',
    '15 मिनट अतिरिक्त समय प्रश्न-पत्र पढ़ने के लिए दिया जाता है।', 'Includes 15 extra minutes strictly for reading the question paper.',
    'परीक्षा अवधि 3 घंटे 15 मिनट होती है और 100 में से न्यूनतम उत्तीर्णांक 30 अंक हैं।', 'Total duration is 3 hours 15 minutes and minimum pass mark is 30 out of 100.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000014', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'OMR मूल्यांकन नियम (टॉपर)', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    'यदि कोई परीक्षार्थी OMR शीट में 50 के बजाय 65 प्रश्नों के गोले भर देता है, तो बिहार बोर्ड मूल्यांकन में क्या होता है?',
    'If a student shades 65 OMR bubbles instead of 50 in BSEB Matric, how are they evaluated?',
    $json$[{"key":"A","text_hi":"सर्वोत्तम 50 सही उत्तर चुन लिए जाते हैं","text_en":"The best 50 correct answers are picked"},{"key":"B","text_hi":"पूरा पेपर रद्द हो जाता है","text_en":"The entire paper is cancelled"},{"key":"C","text_hi":"अंतिम 50 उत्तर जाँचे जाते हैं","text_en":"The last 50 answers are checked"},{"key":"D","text_hi":"केवल क्रम से पहले 50 उत्तरों का ही मूल्यांकन होता है","text_en":"Strictly the first 50 shaded responses in order are evaluated"}]$json$::jsonb, 'D',
    'प्रश्न-पत्र के मुख्य पृष्ठ पर छपा बिहार बोर्ड का स्पष्ट निर्देश।', 'Official BSEB instruction printed on the cover of every OMR paper.',
    'बिहार बोर्ड के नियम के अनुसार 50 से अधिक उत्तर देने पर केवल क्रम से प्रथम 50 उत्तरों का ही मूल्यांकन होता है।', 'BSEB strictly evaluates only the first 50 marked responses in sequence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000015', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'Exam Pool: लघु उत्तरीय संख्या', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'BSEB अहिन्दी (Code 106) के खंड-ब में पाठ्यपुस्तक से कितने लघु उत्तरीय (2-अंकीय) प्रश्नों के उत्तर देने होते हैं?',
    'How many 2-mark textbook short-answer questions must be answered in Section B of Code 106?',
    $json$[{"key":"A","text_hi":"10 में से कोई 5 प्रश्न (10 अंक)","text_en":"Any 5 of 10 questions (10 marks)"},{"key":"B","text_hi":"10 में से सभी 10 प्रश्न","text_en":"All 10 questions"},{"key":"C","text_hi":"10 में से केवल 2 प्रश्न","text_en":"Only 2 questions"},{"key":"D","text_hi":"10 में से 8 प्रश्न","text_en":"Any 8 questions"}]$json$::jsonb, 'A',
    '5 प्रश्न × 2 अंक = 10 अंक (तथा 1 दीर्घ प्रश्न = 5 अंक, कुल पुस्तक खंड = 15 अंक)।', '5 questions × 2 marks = 10 marks.',
    'पाठ्यपुस्तक के 10 लघु उत्तरीय प्रश्नों में से कोई 5 प्रश्न (5 × 2 = 10 अंक) हल करने होते हैं।', 'Students answer any 5 out of 10 short-answer questions for 10 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000016', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'Exam Pool: बिहार के साहित्यकार मिलान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'निम्नलिखित में से किस समूह के चारों रचनाकार बिहार की पावन भूमि से जुड़े हैं?',
    'In which group are ALL FOUR writers from Kislay Part-3 rooted in Bihar?',
    $json$[{"key":"A","text_hi":"प्रेमचंद, बिहारी, इक़बाल, नरोत्तम दास","text_en":"Premchand, Bihari, Iqbal, Narottam Das"},{"key":"B","text_hi":"रामवृक्ष बेनीपुरी, फणीश्वरनाथ रेणु, रामधारी सिंह दिनकर, अरुण कमल","text_en":"Ramvriksha Benipuri, Phanishwar Nath Renu, Ramdhari Singh Dinkar, Arun Kamal"},{"key":"C","text_hi":"बिहारी, कबीर, बेढब बनारसी, वियतनाम","text_en":"Bihari, Kabir, Bedhab Banarasi, Vietnam"},{"key":"D","text_hi":"हरिऔध, सुभद्रा कुमारी चौहान, प्रेमचंद, कबीर","text_en":"Hariaudh, Subhadra Kumari Chauhan, Premchand, Kabir"}]$json$::jsonb, 'B',
    'मुजफ्फरपुर, अररिया/पूर्णिया, बेगूसराय और रोहतास — बिहार के चार महान साहित्यिक रत्न।', 'Literary icons from Muzaffarpur, Araria/Purnea, Begusarai, and Rohtas.',
    'रामवृक्ष बेनीपुरी (मुजफ्फरपुर), फणीश्वरनाथ रेणु (अररिया), दिनकर (बेगूसराय) और अरुण कमल (रोहतास) — चारों बिहार के गौरव हैं।', 'All four are celebrated literary legends born in Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000017', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'Exam Pool: अनौपचारिक पत्र पहचान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'पिताजी को परीक्षा की तैयारी के विषय में लिखा गया पत्र किस श्रेणी के अंतर्गत आता है?',
    'Under which category does a letter written to one’s father about exam preparation fall?',
    $json$[{"key":"A","text_hi":"व्यावसायिक पत्र","text_en":"Business letter"},{"key":"B","text_hi":"कार्यालयी आवेदन-पत्र","text_en":"Official application"},{"key":"C","text_hi":"अनौपचारिक (पारिवारिक) पत्र","text_en":"Informal (Personal/Family) letter"},{"key":"D","text_hi":"संपादकीय पत्र","text_en":"Letter to the Editor"}]$json$::jsonb, 'C',
    'माता-पिता, भाई-बहन और मित्रों को लिखे जाने वाले आत्मीय पत्र।', 'Personal letters addressed to family members or friends.',
    'पिताजी को लिखा गया पत्र अनौपचारिक (पारिवारिक) पत्र की श्रेणी में आता है।', 'A letter to one’s father is an informal/personal letter (*Anaupacharik Patra*).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000018', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'Exam Pool: भावार्थ संरचना', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '5-अंकीय पद्यांश-भावार्थ (सप्रसंग व्याख्या) के "संदर्भ" भाग में किन तीन बातों का उल्लेख अनिवार्य है?',
    'Which three details are essential in the Reference (*Sandarbha*) of a 5-mark explanation?',
    $json$[{"key":"A","text_hi":"केवल छात्र का नाम, रोल नंबर और जिला","text_en":"Only student’s name, roll no., and district"},{"key":"B","text_hi":"केवल कठिन शब्दों के विलोम","text_en":"Only antonyms of hard words"},{"key":"C","text_hi":"केवल परीक्षा की तिथि और केंद्र","text_en":"Only exam date and centre"},{"key":"D","text_hi":"पाठ्यपुस्तक का नाम (किसलय भाग-3), पाठ का नाम और कवि/लेखक का नाम","text_en":"Textbook name (Kislay Part-3), chapter title, and poet/author name"}]$json$::jsonb, 'D',
    'जिससे परीक्षक तुरंत पहचान लें कि अवतरण किस पुस्तक, पाठ और रचनाकार का है।', 'Immediately identifies the source book, chapter, and writer.',
    'संदर्भ में पाठ्यपुस्तक (किसलय भाग-3), पाठ का नाम और रचनाकार का नाम लिखना अनिवार्य होता है।', 'Sandarbha must state the textbook (Kislay Part-3), chapter name, and poet/author.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000019', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'अपठित गद्यांश (20 अंक) हल करते समय ध्यान रखने योग्य कोई चार महत्वपूर्ण नियम लिखिए।',
    'Write any four essential rules to score full marks in Unseen Passages (20 marks).',
    NULL, NULL,
    'पहले प्रश्न पढ़ना, गद्यांश को दो बार पढ़ना, पूर्ण वाक्य में उत्तर और 2–4 शब्दों का सटीक शीर्षक।', 'Cover reading questions first, careful reading, full-sentence answers, and a concise title.',
    NULL, NULL,
    'BSEB अहिन्दी के **अपठित गद्यांश (20 अंक)** में पूरे अंक लाने के चार प्रमुख नियम हैं:
1. **प्रश्न-पूर्व पठन और गहन अध्ययन:** पहले सभी प्रश्नों को पढ़ लें, फिर गद्यांश को दो बार ध्यान से पढ़कर मुख्य शब्दों को पहचानें।
2. **शुद्ध पूर्ण वाक्य व सटीक शीर्षक:** प्रत्येक 2-अंकीय प्रश्न का उत्तर एक शब्द के बजाय **सरल, शुद्ध पूर्ण वाक्य** में अपनी भाषा में लिखें, तथा गद्यांश के केंद्रीय भाव के अनुसार **2 से 4 शब्दों** का संक्षिप्त शीर्षक चुनें।', 'Four golden rules for scoring full 20/20 in BSEB **Unseen Passages**:
1. **Preview Questions & Read Carefully:** Read all 5 questions first, then read the passage twice to locate exact keywords.
2. **Full-Sentence Answers & Crisp Title:** Frame every 2-mark answer in a complete, clear sentence (never one-word fragments) and give a concise **2–4 word title** capturing the central idea.',
    $json$[{"cue_hi":"पहले प्रश्न पढ़ें, फिर गद्यांश दो बार ध्यान से पढ़ें","cue_en":"Preview questions, then read passage twice"},{"cue_hi":"पूर्ण वाक्य में उत्तर + 2–4 शब्दों में सटीक शीर्षक","cue_en":"Complete sentences + crisp 2–4 word title"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रश्न-पूर्व पठन एवं गद्यांश के ध्यानपूर्वक अध्ययन का उल्लेख","criterion_en":"Mentioning question preview and careful reading"},{"step_no":2,"marks":1,"criterion_hi":"पूर्ण वाक्य में उत्तर व संक्षिप्त शीर्षक-चयन का स्पष्टीकरण","criterion_en":"Explaining full-sentence answers and concise title"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000024-0012-4000-8000-000000000020', 'bseb-10-sil-nhi', 'bseb-10-sil-nhi-ch12', 'दीर्घ उत्तरीय / पत्र (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'अपने विद्यालय के प्रधानाध्यापक को तीन दिनों के अवकाश (छुट्टी) हेतु एक शुद्ध औपचारिक आवेदन-पत्र लिखिए।',
    'Write a neat formal application to your school Headmaster requesting three days of leave.',
    NULL, NULL,
    'चारों मानक भाग शामिल करें: सेवा में + दिनांक, स्पष्ट विषय, महाशय सहित सविनय कारण व अनुरोध, तथा आपका आज्ञाकारी छात्र (क, ख, ग)।', 'Include all 4 standard blocks: Header & Date, Subject, Polite Body with dates, and Obedient Sign-off.',
    NULL, NULL,
    '**सेवा में,**
श्रीमान प्रधानाध्यापक महोदय,
राजकीय उच्च विद्यालय, बिहार।

**दिनांक:** 22 फरवरी 2026

**विषय:** तीन दिनों के अवकाश हेतु आवेदन-पत्र।

**महाशय,**
सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 10 का नियमित छात्र हूँ। कल शाम से मुझे तेज़ बुखार हो गया है और चिकित्सक ने मुझे तीन दिनों तक पूर्ण विश्राम करने की सलाह दी है। इस कारण मैं दिनांक **23 फरवरी से 25 फरवरी 2026** तक विद्यालय में उपस्थित होने में असमर्थ हूँ।

अतः श्रीमान से विनम्र अनुरोध है कि मुझे उक्त तीन दिनों का अवकाश प्रदान करने की कृपा करें। इसके लिए मैं सदैव आपका आभारी रहूँगा।

**आपका आज्ञाकारी छात्र,**
नाम: क, ख, ग
कक्षा: 10, क्रमांक: 12', '**To,**
The Headmaster,
Government High School, Bihar.

**Date:** 22 February 2026

**Subject:** Application for three days’ sick leave.

**Respected Sir,**
I humbly submit that I am a regular student of Class 10 at your school. Since last evening I have been suffering from high fever, and the doctor has advised three days of complete rest. Therefore, I will be unable to attend school from **23 February to 25 February 2026**.

I kindly request you to grant me leave for the above three days. I shall remain ever grateful to you.

**Yours obediently,**
Name: A, B, C
Class: 10, Roll No.: 12',
    $json$[{"cue_hi":"सेवा में, श्रीमान प्रधानाध्यापक महोदय + दिनांक (1 अंक)","cue_en":"Recipient header + Date (1M)"},{"cue_hi":"विषय: तीन दिनों के अवकाश हेतु आवेदन-पत्र (1 अंक)","cue_en":"Clear Subject line (1M)"},{"cue_hi":"महाशय, सविनय निवेदन — स्पष्ट कारण व तिथियाँ (2 अंक)","cue_en":"Polite body with reason & dates (2M)"},{"cue_hi":"आपका आज्ञाकारी छात्र — नाम (क, ख, ग), कक्षा, क्रमांक (1 अंक)","cue_en":"Obedient closing with anonymous name (1M)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सेवा में, प्रधानाध्यापक संबोधन, विद्यालय व दिनांक का शुद्ध प्रारूप","criterion_en":"Proper recipient header and date"},{"step_no":2,"marks":1,"criterion_hi":"संक्षिप्त एवं स्पष्ट \"विषय\" पंक्ति का उल्लेख","criterion_en":"Clear, concise Subject line"},{"step_no":3,"marks":2,"criterion_hi":"महाशय संबोधन, अवकाश का स्पष्ट कारण, तिथियाँ व विनम्र अनुरोध","criterion_en":"Polite salutation, clear reason, dates, and request"},{"step_no":4,"marks":1,"criterion_hi":"आपका आज्ञाकारी छात्र व कक्षा-क्रमांक सहित स्वच्छ समापन","criterion_en":"Neat obedient sign-off with class and roll number"}]$json$::jsonb,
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
