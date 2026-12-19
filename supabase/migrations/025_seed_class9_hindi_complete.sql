-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Hindi (MIL 101) — Complete Curriculum (Ch 1–12)
-- Subject ID: bseb-9-mil-hi (BSEB Code 101 — गोधूलि भाग-1 + वर्णिका भाग-1 + व्याकरण एवं रचना)
-- Covers: 12 Complete Chapters (12 Gadya + 12 Kavya + 7 Varnika + Vyakaran + Rachana)
--         12 Visual Chapter Notes (72 Visual Sections), 12 Lesson Plans, 240 Questions
-- Deterministic UUID Namespace: 10000025-0001..0012-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-mil-hi-ch1', 'bseb-9-mil-hi', 1, 'Gadya 1: Kahani ka Plot (Shivpujan Sahay) & Bharat ka Puratan Vidyapeeth Nalanda (Dr. Rajendra Prasad)', 'गद्य खण्ड 1: कहानी का प्लॉट (शिवपूजन सहाय) एवं भारत का पुरातन विद्यापीठ : नालंदा (डॉ. राजेन्द्र प्रसाद)', 'Opening Bihar-rooted prose module pairing Acharya Shivpujan Sahay’s poignant social story "Kahani ka Plot" (exposing dowry, poverty, and mismatched marriage through Bhagjogani’s tragedy) with Dr. Rajendra Prasad’s proud historical essay on ancient Nalanda University, its global scholars, library Dharmaganj, and timeless ideals of learning.', 'गोधूलि भाग-1 के आरंभिक दो गौरवशाली बिहारी लेखकों के पाठों का संयुक्त अध्ययन — आचार्य शिवपूजन सहाय की मार्मिक कहानी "कहानी का प्लॉट" (मुंशी जी, दारोगा जी, तुर्की घोड़ी और भगजोगनी के माध्यम से तिलक-दहेज व अनमेल विवाह की त्रासदी) तथा देशरत्न डॉ. राजेन्द्र प्रसाद का ऐतिहासिक निबंध "भारत का पुरातन विद्यापीठ : नालंदा" (कुमारगुप्त, ह्वेनसांग, शीलभद्र, 10,000 विद्यार्थी और धर्मगंज पुस्तकालय)।', 8, 28, true),
  ('bseb-9-mil-hi-ch2', 'bseb-9-mil-hi', 2, 'Gadya 2: Gramgeet ka Marm (Lakshminarayan Sudhanshu) & Lal Paan ki Begum (Phanishwar Nath Renu)', 'गद्य खण्ड 2: ग्रामगीत का मर्म (लक्ष्मीनारायण सुधांशु) एवं लाल पान की बेगम (फणीश्वरनाथ रेणु)', 'A vibrant celebration of rural Bihar’s soul pairing Purnia-born critic Lakshminarayan Sudhanshu’s insightful essay "Gramgeet ka Marm" (contrasting heartfelt folk songs with formal art songs) with Araria-born master Phanishwar Nath Renu’s iconic regional story "Lal Paan ki Begum" (Birju’s mother, Champiya, Balrampur dance, and quiet rural dignity).', 'ग्रामीण बिहार की जीवंत आत्मा के दो अमर पाठ — पूर्णिया में जन्मे मनीषी लक्ष्मीनारायण सुधांशु का विचारप्रधान निबंध "ग्रामगीत का मर्म" (ग्रामगीत बनाम कलागीत, हृदय की सहज वाणी, संस्कार-श्रम गीत) तथा अररिया के कथा-शिल्पी फणीश्वरनाथ रेणु की कालजयी आंचलिक कहानी "लाल पान की बेगम" (बिरजू की माँ, चंपिया, बिरजू, बलरामपुर का नाच, बैलगाड़ी व ग्रामीण नारी का स्वाभिमान)।', 8, 28, true),
  ('bseb-9-mil-hi-ch3', 'bseb-9-mil-hi', 3, 'Gadya 3: Bharatiya Chitrapat (Amritlal Nagar) & Ashtavakra (Vishnu Prabhakar)', 'गद्य खण्ड 3: भारतीय चित्रपट : मूक से सवाक् फिल्मों तक (अमृतलाल नागर) एवं अष्टावक्र (विष्णु प्रभाकर)', 'A compelling blend of cultural history and human compassion pairing Amritlal Nagar’s chronicle of Indian cinema from silent films (Raja Harishchandra, 1913) to talkies (Alam Ara, 1931) with Vishnu Prabhakar’s deeply moving sketch "Ashtavakra" portraying a differently-abled chaat-seller boy and his aged mother’s unconditional love.', 'संस्कृति-इतिहास और मानवीय करुणा का अद्भुत संगम — अमृतलाल नागर का सूचनाप्रद लेख "भारतीय चित्रपट : मूक फिल्मों से सवाक् फिल्मों तक" (1896 ल्यूमियर प्रदर्शन, 1913 दादा साहब फाल्के की राजा हरिश्चन्द्र, 1931 अर्देशिर ईरानी की आलमआरा व भारतीय सिनेमा का स्वर्णयुग) तथा विष्णु प्रभाकर का मर्मस्पर्शी रेखाचित्र "अष्टावक्र" (दिव्यांग खोमचेवाला बालक, बूढ़ी माँ की ममता, चार की संख्या व संवेदनहीन समाज)।', 8, 28, true),
  ('bseb-9-mil-hi-ch4', 'bseb-9-mil-hi', 4, 'Gadya 4: Tolstoy ke Ghar Mein (Ramkumar) & Padharo Mhare Desh (Anupam Mishra)', 'गद्य खण्ड 4: टॉलस्टाय के घर में (रामकुमार) एवं पधारो म्हारे देश (अनुपम मिश्र)', 'An inspiring journey from Russia to Rajasthan pairing painter-writer Ramkumar’s travelogue-memoir "Tolstoy ke Ghar Mein" (visiting Leo Tolstoy’s humble Yasnaya Polyana estate, 23,000-book library, hand-stitched boots, and unpretentious grave) with environmentalist Anupam Mishra’s acclaimed feature "Padharo Mhare Desh" celebrating Rajasthan’s genius rainwater harvesting (Kuin, Talab, Rejani water) and hospitality.', 'रूस से राजस्थान तक की प्रेरक सांस्कृतिक यात्रा — चित्रकार-कथाकार रामकुमार का यात्रा-संस्मरण "टॉलस्टाय के घर में" (यास्नाया पोल्याना गाँव, लियो टॉलस्टाय की सादगी, 23,000 पुस्तकों का पुस्तकालय, स्वयं सिले जूते व साधारण समाधि) तथा पर्यावरणविद् अनुपम मिश्र का फीचर "पधारो म्हारे देश" (राजस्थान का अतिथि-सत्कार, कुँई, तालाब, पार्लर-पाताल-रेजाणी जल और भारतीय लोकज्ञान)।', 8, 28, true),
  ('bseb-9-mil-hi-ch5', 'bseb-9-mil-hi', 5, 'Gadya 5: Rail-Yatra (Sharad Joshi) & Nibandh (Jagdish Narayan Chaubey)', 'गद्य खण्ड 5: रेल-यात्रा (शरद जोशी) एवं निबंध (जगदीश नारायण चौबे)', 'Wit meets writing mastery — pairing renowned satirist Sharad Joshi’s hilarious yet sharp critique of Indian train travel ("Rail-Yatra") with Bihar educator Jagdish Narayan Chaubey’s foundational guide "Nibandh" explaining the definition, three-part structure, four types, and qualities of an ideal essay.', 'तीखे व्यंग्य और उत्कृष्ट लेखन-कला का संगम — प्रसिद्ध व्यंग्यकार शरद जोशी का गुदगुदाने वाला किंतु मर्मभेदी व्यंग्य "रेल-यात्रा" (भारतीय रेल की लेटलतीफी, भीड़, अव्यवस्था और यात्री का दार्शनिक धैर्य) तथा बिहार के विद्वान जगदीश नारायण चौबे का व्यावहारिक पाठ "निबंध" (निबंध का अर्थ, तीन अंग, चार प्रकार और श्रेष्ठ निबंध लिखने के अचूक नियम)।', 8, 26, true),
  ('bseb-9-mil-hi-ch6', 'bseb-9-mil-hi', 6, 'Gadya 6: Sookhi Nadi ka Pul (Ramdhari Singh Diwakar) & Shiksha mein Herpher (Rabindranath Tagore)', 'गद्य खण्ड 6: सूखी नदी का पुल (रामधारी सिंह दिवाकर) एवं शिक्षा में हेरफेर (रवीन्द्रनाथ टैगोर)', 'Concluding Godhuli Part-1 Prose by pairing Araria-born writer Ramdhari Singh Diwakar’s nuanced rural-urban story "Sookhi Nadi ka Pul" (Lilavati’s family, emotional gap between village roots and urban middle-class aspirations) with Nobel laureate Rabindranath Tagore’s timeless educational treatise "Shiksha mein Herpher" advocating joyful, creative learning in one’s mother tongue.', 'गोधूलि भाग-1 गद्य खण्ड का प्रभावशाली समापन — अररिया (बिहार) के प्रख्यात कथाकार रामधारी सिंह दिवाकर की संवेदनशील कहानी "सूखी नदी का पुल" (लीलावती, भैया, गाँव-शहर के बीच बदलते रिश्ते व सामाजिक रूपांतरण) तथा नोबेल पुरस्कार विजेता गुरुदेव रवीन्द्रनाथ टैगोर का कालजयी शिक्षाशास्त्र निबंध "शिक्षा में हेरफेर" (विदेशी भाषा की रटंत प्रणाली की आलोचना और मातृभाषा में आनंदपूर्ण, सृजनात्मक शिक्षा का आह्वान)।', 8, 28, true),
  ('bseb-9-mil-hi-ch7', 'bseb-9-mil-hi', 7, 'Kavya 1: Raidas, Manjhan (Kadbak), Guru Gobind Singh & Palak Panwade (Hariaudh)', 'काव्य खण्ड 1: रैदास के पद, मँझन (कड़बक), गुरु गोविन्द सिंह के पद एवं पलक पाँवड़े (हरिऔध)', 'Opening Godhuli Part-1 Poetry with four iconic verses spanning Bhakti to Dwivedi era: Sant Raidas’s devotional humility ("Prabhu ji tum chandan hum pani"), Sufi poet Manjhan’s Kadbak from Madhumalati praising immortal love, Patna-born Guru Gobind Singh’s soulful hymns of human equality, and Hariaudh’s radiant dawn poem "Palak Panwade."', 'गोधूलि भाग-1 काव्य खण्ड के प्रथम चार कालजयी कवि — संत रैदास के अनन्य भक्ति पद ("प्रभु जी तुम चंदन हम पानी"), सूफी कवि मँझन के "मधुमालती" से संकलित प्रेम-प्रधान कड़बक, पटना साहिब में जन्मे गुरु गोविन्द सिंह जी के मानव-समता व त्याग के पद, तथा द्विवेदी युगीन महाकवि अयोध्यासिंह उपाध्याय हरिऔध की उषाकालीन सौंदर्य कविता "पलक पाँवड़े"।', 8, 30, true),
  ('bseb-9-mil-hi-ch8', 'bseb-9-mil-hi', 8, 'Kavya 2: Mahadevi Verma, Harivansh Rai Bachchan, Kedarnath Agarwal & Leeladhar Jagoori', 'काव्य खण्ड 2: मैं नीर भरी दुख की बदली (महादेवी वर्मा), आ रही रवि की सवारी (बच्चन), पूरा हिन्दुस्तान मिलेगा (केदारनाथ अग्रवाल) एवं मेरा ईश्वर (लीलाधर जगूड़ी)', 'Exploring four towering modern Hindi poems from Godhuli Part-1: Mahadevi Verma’s Chhayavadi masterpiece "Main Neer Bhari Dukh ki Badali," Harivansh Rai Bachchan’s regal sunrise allegory "Aa Rahi Ravi ki Sawari," Kedarnath Agarwal’s progressive anthem "Poora Hindustan Milega," and Leeladhar Jagoori’s thought-provoking contemporary poem "Mera Ishwar."', 'गोधूलि भाग-1 काव्य खण्ड के चार आधुनिक शिखर कवि — आधुनिक मीरा महादेवी वर्मा का करुणामय गीत "मैं नीर भरी दुख की बदली", हरिवंशराय बच्चन का तेजस्वी सूर्योदय-रूपक "आ रही रवि की सवारी", प्रगतिवादी कवि केदारनाथ अग्रवाल की जन-चेतना कविता "पूरा हिन्दुस्तान मिलेगा" तथा समकालीन कवि लीलाधर जगूड़ी की मानवीय स्वाभिमान कविता "मेरा ईश्वर"।', 8, 30, true),
  ('bseb-9-mil-hi-ch9', 'bseb-9-mil-hi', 9, 'Kavya 3: Ruko Bachcho (Rajesh Joshi), Nimmo ki Maut par (Vijay Kumar), Samudra (Sitakant Mahapatra) & Kuchh Sawal (Pablo Neruda)', 'काव्य खण्ड 3: रुको बच्चों (राजेश जोशी), निम्मो की मौत पर (विजय कुमार), समुद्र (सीताकांत महापात्र) एवं कुछ सवाल (पाब्लो नेरुदा)', 'Completing Godhuli Part-1 Poetry with four profound contemporary Indian and world poems: Rajesh Joshi’s urgent warning to children against a harsh, speeding system ("Ruko Bachcho"), Vijay Kumar’s heart-rending elegy for an urban domestic worker ("Nimmo ki Maut par"), Jnanpith laureate Sitakant Mahapatra’s philosophical "Samudra," and Nobel laureate Pablo Neruda’s wonder-filled "Kuchh Sawal."', 'गोधूलि भाग-1 काव्य खण्ड का वैचारिक व वैश्विक समापन — राजेश जोशी की संवेदनशील चेतावनी कविता "रुको बच्चों" (अमानवीय तेज रफ्तार व्यवस्था पर व्यंग्य), विजय कुमार की मार्मिक कविता "निम्मो की मौत पर" (महानगरीय घरेलू सहायिका निम्मो की उपेक्षित मृत्यु), ज्ञानपीठ विजेता उड़िया कवि सीताकांत महापात्र की कविता "समुद्र" (प्रकृति की उदारता बनाम उपभोक्तावाद) तथा नोबेल विजेता चिली कवि पाब्लो नेरुदा की दार्शनिक कविता "कुछ सवाल"।', 8, 30, true),
  ('bseb-9-mil-hi-ch10', 'bseb-9-mil-hi', 10, 'Varnika Part-1 (Complete Supplementary Textbook — All 7 Chapters of Bihar’s Folk Culture & Arts)', 'वर्णिका भाग-1 (संपूर्ण द्वितीय पाठ्यपुस्तक — बिहार का लोकगायन, संगीत, नृत्य, चित्रकला, मधुबनी, नाट्यकला एवं सिनेमा)', 'Complete mastery of the entire BSEB Class 9 supplementary reader Varnika Part-1 covering all 7 Bihar heritage chapters: Folk Singing, Classical Music Gharanas (Darbhanga, Dumraon, Bettiah, Gaya), Folk Dances (Jat-Jatin, Jhijhiya, Bidesia), Bihar Painting (Patna Kalam, Manjusha), World-Famous Madhubani Painting, Folk Theatre (Bhikhari Thakur), and Bihar’s Cinema World (Ganga Maiya Tohe Piyari Chadhaibo, 1963).', 'बिहार बोर्ड कक्षा 9 की संपूर्ण पूरक पाठ्यपुस्तक "वर्णिका भाग-1" के सभी 7 सांस्कृतिक अध्यायों का समग्र अध्ययन — (1) बिहार का लोकगायन, (2) बिहार की संगीत साधना, (3) बिहार में नृत्यकला, (4) बिहार की चित्रकला (पटना कलम, मंजूषा), (5) मधुबनी चित्रकला, (6) बिहार में नाट्यकला (भिखारी ठाकुर व विदेशिया), तथा (7) बिहार का सिनेमा संसार (गंगा मैया तोहे पियरी चढ़इबो, 1963)।', 8, 32, true),
  ('bseb-9-mil-hi-ch11', 'bseb-9-mil-hi', 11, 'Class 9 Hindi Grammar Mastery (Varna, Shabd, Pad, Sandhi, Samas, Upsarg-Pratyay, Karak, Kaal & Muhavare)', 'कक्षा 9 हिन्दी व्याकरण मास्टरी (वर्ण-विचार, शब्द-भेद, संज्ञा-सर्वनाम-विशेषण-क्रिया, संधि, समास, उपसर्ग-प्रत्यय, कारक, काल व मुहावरे)', 'Complete BSEB Class 9 Hindi Grammar powerhouse designed to score 30/30 in the grammar half of the 50-mark OMR exam: Phonetics & Pronunciation Places, Word Classification, Parts of Speech, Sandhi, Samas, Prefixes & Suffixes, 8 Cases (Karak), Tenses, Idioms, Synonyms & Antonyms.', 'बिहार बोर्ड कक्षा 9 के 50-अंकीय OMR प्रश्नपत्र में व्याकरण के लगभग 30/30 अंक पक्के करने हेतु संपूर्ण मास्टर अध्याय — वर्ण-विचार व उच्चारण-स्थान, शब्द-भेद (तत्सम-तद्भव-देशज-विदेशज), संज्ञा-सर्वनाम-विशेषण-क्रिया, संधि, समास, उपसर्ग-प्रत्यय, आठ कारक व विभक्ति, काल, मुहावरे तथा विलोम-पर्यायवाची।', 10, 35, true),
  ('bseb-9-mil-hi-ch12', 'bseb-9-mil-hi', 12, 'Class 9 Composition, Unseen Passage, Letter-Essay Writing & Annual Exam Model Blueprint', 'कक्षा 9 रचना, अपठित गद्यांश, पत्र-निबंध लेखन एवं वार्षिक परीक्षा मॉडल ब्लूप्रिंट', 'The ultimate 100/100 BSEB Class 9 Hindi Annual Exam strategy chapter: complete 100-mark paper blueprint (50M OMR + 50M Subjective), 4-step Unseen Passage (20M) mastery with a full Bihar-themed worked passage, Formal Application & Informal Letter formats (5M), Dialogue Writing, 10-Mark Topper Essay blueprints, and a 3-hour time management plan.', 'बिहार बोर्ड कक्षा 9 हिन्दी (कोड 101) वार्षिक परीक्षा में 95+ अंक दिलाने वाला संपूर्ण रचना व परीक्षा-रणनीति अध्याय — 100-अंकीय प्रश्नपत्र ब्लूप्रिंट (50 OMR + 50 विषयनिष्ठ), 20-अंकीय अपठित गद्यांश की 4-चरणीय ट्रिक व हल उदाहरण, प्रधानाध्यापक आवेदन पत्र व मित्र/पिताजी को पत्र (5 अंक), संवाद-लेखन, 10-अंकीय मॉडल निबंध रूपरेखा और 3 घंटे का अचूक समय-प्रबंधन।', 10, 32, true)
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
-- CHAPTER 1: BSEB-9-MIL-HI-CH1 — Gadya 1: Kahani ka Plot (Shivpujan Sahay) & Bharat ka Puratan Vidyapeeth Nalanda (Dr. Rajendra Prasad)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कहानी का प्लॉट एवं नालंदा विद्यापीठ",
  "title_en": "30-Second Mindmap: Kahani ka Plot & Nalanda Vidyapeeth",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-1-root",
    "label_hi": "कहानी का प्लॉट + नालंदा",
    "label_en": "Kahani ka Plot + Nalanda",
    "subtitle_hi": "गोधूलि-1, पाठ 1–2 · शिवपूजन सहाय व डॉ. राजेन्द्र प्रसाद",
    "subtitle_en": "Godhuli-1, Ch 1–2 · Shivpujan Sahay & Dr. Rajendra Prasad"
  },
  "branches": [
    {
      "id": "hin9-1-b1",
      "label_hi": "1. कहानी का प्लॉट (शिवपूजन सहाय)",
      "label_en": "1. Kahani ka Plot (Shivpujan Sahay)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-1-b1a",
          "label_hi": "जन्म: 1893, उनवाँस (भोजपुर/बक्सर, बिहार) · विधा: कहानी",
          "label_en": "Born: 1893, Unwas (Bhojpur/Buxar, Bihar) · Genre: Story"
        },
        {
          "id": "hin9-1-b1b",
          "label_hi": "प्रमुख पात्र: मुंशी जी, पुलिस दारोगा भाई, तुर्की घोड़ी व भगजोगनी",
          "label_en": "Key characters: Munshiji, Daroga brother, Turkish mare & Bhagjogani"
        }
      ]
    },
    {
      "id": "hin9-1-b2",
      "label_hi": "2. भगजोगनी की सामाजिक त्रासदी",
      "label_en": "2. Bhagjogani’s Social Tragedy",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-1-b2a",
          "label_hi": "तिलक-दहेज व गरीबी के कारण कम उम्र में वृद्ध से अनमेल विवाह",
          "label_en": "Mismatched marriage to an old man due to dowry and poverty"
        },
        {
          "id": "hin9-1-b2b",
          "label_hi": "वैधव्य के बाद सौतेले पुत्र की पत्नी बनने की करुण विवशता",
          "label_en": "Heartbreaking compulsion to marry her own stepson after widowhood"
        }
      ]
    },
    {
      "id": "hin9-1-b3",
      "label_hi": "3. नालंदा विद्यापीठ (डॉ. राजेन्द्र प्रसाद)",
      "label_en": "3. Nalanda Vidyapeeth (Dr. Rajendra Prasad)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-1-b3a",
          "label_hi": "जन्म: 3 दिसंबर 1884, जीरादेई (सिवान, बिहार) · प्रथम राष्ट्रपति",
          "label_en": "Born: 3 Dec 1884, Ziradei (Siwan, Bihar) · First President"
        },
        {
          "id": "hin9-1-b3b",
          "label_hi": "विश्व का प्राचीन आवासीय विश्वविद्यालय · 10,000 छात्र व 1,500 आचार्य",
          "label_en": "Ancient residential university · 10,000 students & 1,500 teachers"
        }
      ]
    },
    {
      "id": "hin9-1-b4",
      "label_hi": "4. ज्ञान-परंपरा व पुस्तकालय वैभव",
      "label_en": "4. Knowledge Tradition & Library Glory",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-1-b4a",
          "label_hi": "आचार्य शीलभद्र, ह्वेनसांग (चीन), इत्सिंग व 100 गाँवों का दान",
          "label_en": "Acharya Shilabhadra, Xuanzang, Yijing & 100 endowed villages"
        },
        {
          "id": "hin9-1-b4b",
          "label_hi": "धर्मगंज पुस्तकालय: रत्नसागर (9 मंजिला), रत्नोदधि, रत्नरंजक",
          "label_en": "Dharmaganj library: Ratnasagara, Ratnodadhi, Ratnaranjaka"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-1-sec1",
    "order": 1,
    "heading_hi": "1. कहानी का प्लॉट — आचार्य शिवपूजन सहाय एवं भगजोगनी की मार्मिक कथा",
    "heading_en": "1. Kahani ka Plot — Acharya Shivpujan Sahay & Bhagjogani’s Poignant Story",
    "analogy_hi": "बिहार के गाँवों में आपने अक्सर देखा होगा कि किसी समय संपन्न रहा परिवार एक बड़े सदस्य के जाते ही कर्ज़ और दिखावे के बोझ तले दब जाता है, और उसकी सबसे बड़ी कीमत घर की बेटी को दहेज के कारण चुकानी पड़ती है। शिवपूजन सहाय ने ठीक इसी जीवंत ग्रामीण यथार्थ को **कहानी का प्लॉट** में उतार दिया है।",
    "analogy_en": "In Bihar villages, a once-prosperous household often collapses into debt after its sole earner passes away, and the daughter pays the heaviest price through dowry pressure. Shivpujan Sahay captures this exact rural reality in \"Kahani ka Plot.\"",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कहानी का प्लॉट — घटनाक्रम एवं सामाजिक त्रासदी की श्रृंखला",
      "title_en": "Kahani ka Plot — Narrative Arc & Chain of Social Tragedy",
      "direction": "TB",
      "steps": [
        {
          "id": "kp1",
          "label_hi": "1. दारोगा जी का वैभवकाल",
          "label_en": "1. Daroga’s Era of Affluence",
          "detail_hi": "पुलिस दारोगा की ऊपरी कमाई, ऐश्वर्य और प्रसिद्ध तुर्की घोड़ी",
          "detail_en": "Police Daroga’s wealth, lavish lifestyle, and prized Turkish mare",
          "accent": "indigo"
        },
        {
          "id": "kp2",
          "label_hi": "2. निधन व दिखावे में कंगाली",
          "label_en": "2. Death & Ruin Through Ostentation",
          "detail_hi": "श्राद्ध के खर्च में घोड़ी बिकी; मुंशी जी दो वक्त की रोटी को मोहताज",
          "detail_en": "Mare sold for funeral rites; Munshiji plunges into extreme poverty",
          "accent": "amber"
        },
        {
          "id": "kp3",
          "label_hi": "3. भगजोगनी का अनमेल विवाह",
          "label_en": "3. Bhagjogani’s Mismatched Marriage",
          "detail_hi": "तिलक-दहेज के अभाव में सुंदर युवती का विवाह 42-45 वर्षीय वृद्ध से",
          "detail_en": "Unable to pay dowry, Munshiji marries young Bhagjogani to an aging widower",
          "accent": "slate"
        },
        {
          "id": "kp4",
          "label_hi": "4. करुण वैधव्य व अमानवीय नियति",
          "label_en": "4. Widowhood & Cruel Destiny",
          "detail_hi": "वृद्ध पति की मृत्यु के बाद भगजोगनी अपने ही सौतेले बेटे की पत्नी बनी",
          "detail_en": "Widowed early, Bhagjogani is forced to become her stepson’s wife",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "kp1",
          "to": "kp2",
          "label_hi": "अचानक पतन",
          "label_en": "Sudden fall"
        },
        {
          "from": "kp2",
          "to": "kp3",
          "label_hi": "दहेज का दानव",
          "label_en": "Dowry crisis"
        },
        {
          "from": "kp3",
          "to": "kp4",
          "label_hi": "नारी की विवशता",
          "label_en": "Tragic fate"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: आचार्य शिवपूजन सहाय\n- **जन्म:** सन् 1893 ई., ग्राम **उनवाँस**, जिला **भोजपुर** (वर्तमान बक्सर क्षेत्र, बिहार)।\n- **निधन:** 21 जनवरी 1963 ई., पटना।\n- **सम्पादन व साहित्य:** उन्होंने *मतवाला*, *माधुरी*, *बालक*, *हिमालय* और *साहित्य* जैसी प्रतिष्ठित पत्रिकाओं का संपादन किया। उनका उपन्यास *देहाती दुनिया* हिंदी का प्रथम आंचलिक उपन्यास माना जाता है। भारत सरकार ने उन्हें **पद्मभूषण** (1960) से सम्मानित किया।\n\n### कथा-तत्त्व और मुख्य बिंदु\n- **व्यंग्यात्मक प्रारंभ:** लेखक विनम्रता से कहते हैं कि वे कहानी-लेखक नहीं हैं, बल्कि कुशल कलाकारों के लिए एक सजीव **प्लॉट (कथानक)** दे रहे हैं।\n- **मुंशी जी और दारोगा जी:** मुंशी जी के बड़े भाई पुलिस दारोगा थे। उनके जीवित रहते घर में घी के दीये जलते थे, पर मरते ही उनकी कमाई **बालू की भीत** की तरह ढह गई। उनके पास केवल एक **तुर्की नस्ल की घोड़ी** बची थी जिसे सात रुपये में बेचकर श्राद्ध पूरा किया गया।\n- **भगजोगनी का सौंदर्य और दुर्भाग्य:** मुंशी जी की पुत्री **भगजोगनी** अत्यंत रूपवती और गुणवती थी। लेखक व्यंग्य करते हैं कि उसकी माँ ने यदि थोड़ा घी-दूध खिलाया होता तो वह अप्सरा लगती, पर गरीबी में उसका सौंदर्य भी अभिशाप बन गया।\n- **केंद्रीय संदेश:** कहानी **तिलक-दहेज प्रथा**, **दिखावे के कर्मकांड**, **गरीबी** और **वृद्ध-विवाह** जैसी सामाजिक कुरीतियों पर करारा प्रहार करती है।",
    "concept_md_en": "### Author Profile: Acharya Shivpujan Sahay\n- **Birth & Death:** Born 1893 in **Unwas village**, Bhojpur/Buxar, Bihar; passed away 21 January 1963 in Patna.\n- **Literary Legacy:** Master prose stylist and editor of *Matwala*, *Madhuri*, *Balak*, and *Himalaya*. Author of *Dehati Duniya*; honoured with **Padma Bhushan** (1960).\n\n### Core Narrative & Social Critique\n- **Ironic Opening:** The narrator claims he is not a story writer, only offering a raw **plot** for skilled writers to build upon.\n- **Collapse of Ill-Gotten Wealth:** Munshiji’s elder brother, a police Daroga, lived lavishly, yet his wealth crumbled like a **wall of sand** upon his death. Even his prized **Turkish mare** had to be sold for funeral rituals.\n- **Bhagjogani’s Tragedy:** Munshiji’s lovely daughter **Bhagjogani** cannot find a suitable young groom without dowry. Married to a much older man who soon dies, she suffers the cruel social irony of becoming the wife of her own stepson.\n- **Central Message:** A fierce indictment of **dowry**, wasteful ritual display, and **mismatched marriages** that crush rural women.",
    "exam_tip_hi": "BSEB परीक्षा में **शिवपूजन सहाय का जन्म-स्थान (उनवाँस, बिहार)**, **भगजोगनी किसकी बेटी थी (मुंशी जी की)** और **दारोगा जी की घोड़ी (तुर्की नस्ल)** — ये तीन OMR प्रश्न बार-बार पूछे जाते हैं।",
    "exam_tip_en": "Memorize three staple BSEB OMR facts: Shivpujan Sahay’s birthplace (**Unwas, Bihar**), **Bhagjogani** (Munshiji’s daughter), and the Daroga’s **Turkish mare**.",
    "glossary_terms": [
      {
        "term_hi": "प्लॉट (कथानक)",
        "term_en": "Story Plot",
        "pronunciation_hi": "प्लॉट / क-था-नक",
        "definition_hi": "कहानी की मूल घटना-संरचना या आधारभूमि।",
        "definition_en": "The foundational narrative outline of a story."
      },
      {
        "term_hi": "बालू की भीत",
        "term_en": "Wall of Sand",
        "pronunciation_hi": "बा-लू की भीत",
        "definition_hi": "क्षणभंगुर और अस्थायी वस्तु जो तुरंत ढह जाए (दारोगा जी की ऊपरी कमाई)।",
        "definition_en": "Something fragile and short-lived, like the Daroga’s unstable wealth."
      },
      {
        "term_hi": "तिलक-दहेज",
        "term_en": "Dowry System",
        "pronunciation_hi": "ति-लक द-हेज",
        "definition_hi": "विवाह के समय वर-पक्ष द्वारा माँगा जाने वाला धन-संपत्ति का कुप्रथात्मक लेन-देन।",
        "definition_en": "The social evil of demanding money and goods during marriage."
      }
    ],
    "quick_check": {
      "q_hi": "कहानी के अंत में भगजोगनी को किस त्रासद सामाजिक स्थिति का सामना करना पड़ता है?",
      "q_en": "What tragic social situation does Bhagjogani face at the end of the story?",
      "answer_hi": "वृद्ध पति की मृत्यु के बाद युवती भगजोगनी को **अपने ही सौतेले पुत्र की पत्नी** बनकर रहने की विवशता झेलनी पड़ती है।",
      "answer_en": "After her aging husband dies, young Bhagjogani is forced to live as the **wife of her own stepson**."
    }
  },
  {
    "id": "hin9-1-sec2",
    "order": 2,
    "heading_hi": "2. भारत का पुरातन विद्यापीठ : नालंदा — डॉ. राजेन्द्र प्रसाद का परिचय एवं ऐतिहासिक गौरव",
    "heading_en": "2. Bharat ka Puratan Vidyapeeth: Nalanda — Dr. Rajendra Prasad & Historical Glory",
    "analogy_hi": "आज जब बिहार के विद्यार्थी आईआईटी या विदेशी विश्वविद्यालयों में पढ़ने का सपना देखते हैं, तब यह जानकर सीना गर्व से चौड़ा हो जाता है कि आज से 1,500 साल पहले चीन, तिब्बत, कोरिया और जावा के विद्यार्थी पैदल और समुद्री यात्रा कर **बिहार के नालंदा** में पढ़ने आते थे!",
    "analogy_en": "While Bihar students today dream of studying at premier global universities, 1,500 years ago scholars from China, Tibet, Korea, and Java braved mountains and seas to study right here in **Nalanda, Bihar**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "नालंदा महाविहार का गौरवशाली इतिहास (ई.पू. 5वीं सदी से 12वीं सदी तक)",
      "title_en": "Glorious Timeline of Nalanda Mahavihara (5th Century BCE to 12th Century CE)",
      "caption_hi": "डॉ. राजेन्द्र प्रसाद के निबंध पर आधारित प्रमुख ऐतिहासिक पड़ाव",
      "caption_en": "Key historical milestones from Dr. Rajendra Prasad’s essay",
      "events": [
        {
          "year": "ई.पू. 5वीं सदी",
          "title_hi": "महावीर स्वामी व भगवान बुद्ध का प्रवास",
          "title_en": "Sojourn of Lord Mahavira & Lord Buddha",
          "detail_hi": "महावीर ने 14 चातुर्मास नालंदा में बिताए; बुद्ध के प्रमुख शिष्य सारिपुत्र का जन्म यहीं हुआ।",
          "detail_en": "Mahavira spent 14 rainy retreats here; Buddha’s chief disciple Sariputta was born in Nalanda.",
          "highlight": true
        },
        {
          "year": "ई.पू. 3री सदी",
          "title_hi": "सम्राट अशोक द्वारा विहार एवं स्तूप निर्माण",
          "title_en": "Emperor Ashoka’s Vihara & Stupa",
          "detail_hi": "अशोक ने सारिपुत्र के सम्मान में मंदिर और विहार बनवाकर नालंदा की नींव सुदृढ़ की।",
          "detail_en": "Ashoka built shrines and monasteries honouring Sariputta, strengthening Nalanda."
        },
        {
          "year": "5वीं सदी ई.",
          "title_hi": "गुप्त सम्राट कुमारगुप्त द्वारा विश्वविद्यालय स्थापना",
          "title_en": "Gupta Emperor Kumaragupta Founds University",
          "detail_hi": "नालंदा महाविहार एक अंतर्राष्ट्रीय आवासीय विश्वविद्यालय के रूप में विश्वप्रसिद्ध हुआ।",
          "detail_en": "Nalanda rose as the world’s premier residential international university.",
          "highlight": true
        },
        {
          "year": "7वीं सदी ई.",
          "title_hi": "ह्वेनसांग (युआनच्वांग) व सम्राट हर्षवर्धन का युग",
          "title_en": "Era of Xuanzang & Emperor Harshavardhana",
          "detail_hi": "ह्वेनसांग ने आचार्य शीलभद्र से योगशास्त्र पढ़ा; 100 गाँवों की आय से निःशुल्क शिक्षा चलती थी।",
          "detail_en": "Xuanzang studied Yogashastra under Acharya Shilabhadra; 100 villages funded free education.",
          "highlight": true
        },
        {
          "year": "1951 ई.",
          "title_hi": "नव नालंदा महाविहार की स्थापना",
          "title_en": "Establishment of Nava Nalanda Mahavihara",
          "detail_hi": "स्वतंत्र भारत में पालि और बौद्ध अध्ययन को पुनर्जीवित करने हेतु आधुनिक संस्थान स्थापित।",
          "detail_en": "Modern institute established in independent India to revive Pali and Buddhist scholarship."
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: देशरत्न डॉ. राजेन्द्र प्रसाद\n- **जन्म:** 3 दिसंबर 1884 ई., ग्राम **जीरादेई**, जिला **सिवान (बिहार)**।\n- **निधन:** 28 फरवरी 1963 ई., सदाकत आश्रम (पटना)।\n- **व्यक्तित्व:** स्वतंत्र भारत के **प्रथम राष्ट्रपति**, संविधान सभा के अध्यक्ष, महात्मा गांधी के चंपारण सत्याग्रह (1917) के प्रमुख सहयोगी। प्रमुख रचनाएँ: *आत्मकथा*, *भारतीय शिक्षा*, *गांधी जी की देन*, *साहित्य, शिक्षा और संस्कृति*।\n\n### नालंदा का नामकरण और भौगोलिक महिमा\n- **नालंदा शब्द की व्युत्पत्ति:** चीनी यात्री **ह्वेनसांग (युआनच्वांग)** ने जातक कथा के आधार पर बताया कि यहाँ के निवासियों की दानशीलता की कभी तृप्ति न होने के कारण इसका नाम **ना-अलम-दा (न + अलम् + दा = दान देने में कभी न अघाना)** पड़ा। एक अन्य मत से यहाँ के सरोवरों में खिलने वाले कमल-नाल (*नाल + दा*) से इसका नाम नालंदा पड़ा।\n- **प्राचीन शिक्षा का केंद्र:** नालंदा में केवल भारत ही नहीं, बल्कि **चीन, तिब्बत, मंगोलिया, कोरिया, जापान, जावा और सुमात्रा** से जिज्ञासु विद्यार्थी आते थे।",
    "concept_md_en": "### Author Profile: Deshratna Dr. Rajendra Prasad\n- **Birth & Death:** Born 3 December 1884 in **Ziradei**, Siwan (Bihar); died 28 February 1963 at Sadaqat Ashram, Patna.\n- **Legacy:** **First President of India**, President of the Constituent Assembly, key leader of the Champaran Satyagraha (1917). Key works: *Atmakatha*, *Bharatiya Shiksha*, *Gandhiji ki Den*.\n\n### Etymology & Global Fame of Nalanda\n- **Origin of the Name:** Chinese pilgrim **Xuanzang** explained *Na-alam-da* (\"never ceasing in giving charity\"), while another tradition links it to lotus stalks (*nala-da*) abundant in local ponds.\n- **Global Campus:** Scholars travelled from **China, Tibet, Mongolia, Korea, Japan, Java, and Sumatra** to learn at Nalanda.",
    "exam_tip_hi": "याद रखें: **फाह्यान** चौथी-पाँचवीं सदी में आए थे, जबकि **ह्वेनसांग (युआनच्वांग)** सातवीं सदी में सम्राट **हर्षवर्धन** के समय नालंदा आए और उस समय कुलपति **आचार्य शीलभद्र** थे।",
    "exam_tip_en": "Distinguish carefully: **Faxian** visited earlier (4th–5th c.), while **Xuanzang** studied at Nalanda in the 7th century under Vice-Chancellor **Acharya Shilabhadra** during **Harshavardhana’s** reign.",
    "glossary_terms": [
      {
        "term_hi": "चातुर्मास",
        "term_en": "Four-Month Monsoon Retreat",
        "pronunciation_hi": "चा-तुर्-मास",
        "definition_hi": "वर्षा ऋतु के चार महीने जब साधु-संन्यासी एक स्थान पर रुककर धर्म-उपदेश करते हैं।",
        "definition_en": "Four monsoon months when monks stay in one place for spiritual teaching."
      },
      {
        "term_hi": "कुलपति",
        "term_en": "Chancellor / Head Acharya",
        "pronunciation_hi": "कु-ल-प-ति",
        "definition_hi": "विश्वविद्यालय या महाविहार का सर्वोच्च शैक्षणिक प्रमुख (जैसे आचार्य शीलभद्र)।",
        "definition_en": "Highest academic head of a university or Mahavihara (e.g., Shilabhadra)."
      }
    ],
    "quick_check": {
      "q_hi": "ह्वेनसांग के अनुसार \"नालंदा\" शब्द का क्या अर्थ है?",
      "q_en": "What does the word \"Nalanda\" mean according to Xuanzang?",
      "answer_hi": "**ना-अलम-दा (न + अलम् + दा)** — अर्थात् दान देने में कभी तृप्त न होना या निरंतर ज्ञान-दान करना।",
      "answer_en": "**Na-alam-da** — meaning insatiable in giving charity and knowledge."
    }
  },
  {
    "id": "hin9-1-sec3",
    "order": 3,
    "heading_hi": "3. नालंदा की शिक्षा-प्रणाली, पाठ्यक्रम, धर्मगंज पुस्तकालय एवं अंतर्राष्ट्रीय योगदान",
    "heading_en": "3. Nalanda’s Curriculum, Dharmaganj Library & International Contributions",
    "analogy_hi": "कल्पना कीजिए एक ऐसा कॉलेज जहाँ किसी विद्यार्थी से ट्यूशन फीस, हॉस्टल किराया या मेस का एक पैसा भी न लिया जाए, प्रवेश परीक्षा इतनी कठिन हो कि केवल 20–30 प्रतिशत श्रेष्ठ छात्र चुने जाएँ, और पुस्तकालय नौ मंजिला हो! नालंदा महाविहार ऐसा ही अद्भुत आदर्श संस्थान था।",
    "analogy_en": "Imagine a residential college with zero tuition, hostel, or food fees, an entrance interview so rigorous only 20–30% pass, and a nine-storey library! Ancient Nalanda was that extraordinary institution.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "नालंदा का प्रसिद्ध पुस्तकालय क्षेत्र : धर्मगंज (तीन भव्य भवन)",
      "title_en": "Nalanda’s Famous Library Complex: Dharmaganj (Three Grand Halls)",
      "caption_hi": "धर्मगंज में रत्नसागर (9 मंजिला), रत्नोदधि और रत्नरंजक — विश्व का सबसे विशाल हस्तलिखित ग्रंथ-भंडार",
      "caption_en": "Dharmaganj housed Ratnasagara (9 storeys), Ratnodadhi, and Ratnaranjaka",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 16,
          "width": 600,
          "height": 42,
          "rx": 10,
          "fill": "#1E3A8A",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 42,
          "text_hi": "धर्मगंज — नालंदा महाविहार का विश्वप्रसिद्ध पुस्तकालय क्षेत्र",
          "text_en": "DHARMAGANJ — World-Famous Library Quarter of Nalanda",
          "fill": "#FFFFFF",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 82,
          "width": 175,
          "height": 130,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 117,
          "y": 114,
          "text_hi": "रत्नसागर",
          "text_en": "Ratnasagara",
          "fill": "#1E3A8A",
          "fontSize": 16,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 117,
          "y": 144,
          "text_hi": "9 मंजिला भव्य भवन",
          "text_en": "9-Storey Grand Hall",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 117,
          "y": 174,
          "text_hi": "दुर्लभ दर्शन व विज्ञान ग्रंथ",
          "text_en": "Rare Philosophy & Science",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 232,
          "y": 82,
          "width": 175,
          "height": 130,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 114,
          "text_hi": "रत्नोदधि",
          "text_en": "Ratnodadhi",
          "fill": "#92400E",
          "fontSize": 16,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 144,
          "text_hi": "ज्ञान का महासागर",
          "text_en": "Ocean of Jewels",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 174,
          "text_hi": "प्रज्ञापारमिता व सूत्र ग्रंथ",
          "text_en": "Prajnaparamita & Sutras",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 435,
          "y": 82,
          "width": 175,
          "height": 130,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 522,
          "y": 114,
          "text_hi": "रत्नरंजक",
          "text_en": "Ratnaranjaka",
          "fill": "#065F46",
          "fontSize": 16,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 522,
          "y": 144,
          "text_hi": "रत्नों से सुशोभित भवन",
          "text_en": "Jewel-Adorned Hall",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 522,
          "y": 174,
          "text_hi": "व्याकरण, कला व चिकित्सा",
          "text_en": "Grammar, Art & Medicine",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 242,
          "text_hi": "10,000 विद्यार्थी · 1,500 आचार्य · प्रतिदिन 100 से अधिक व्याख्यान",
          "text_en": "10,000 Students · 1,500 Teachers · Over 100 Daily Lectures",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### नालंदा की अद्वितीय शैक्षणिक व्यवस्था\n- **आर्थिक स्वावलंबन:** सम्राट हर्षवर्धन और तत्कालीन राजाओं ने **100 गाँवों** (इत्सिंग के समय **200 गाँवों**) की आय नालंदा को दान की थी। छात्रों को भोजन, वस्त्र, आवास और औषधि पूर्णतः **निःशुल्क** मिलते थे।\n- **कठोर प्रवेश परीक्षा:** विश्वविद्यालय के प्रवेश-द्वार पर **द्वार-पंडित** कठिन शास्त्रार्थ लेते थे; केवल 20 से 30 प्रतिशत योग्य अभ्यर्थी ही प्रवेश पा सकते थे।\n- **पाँच अनिवार्य विषय (पंचविद्या):**\n  1. **शब्दविद्या (व्याकरण)** — भाषा पर पूर्ण अधिकार।\n  2. **हेतुविद्या (तर्कशास्त्र)** — कसौटी पर सत्य की परख।\n  3. **चिकित्साविद्या** — शरीर-स्वास्थ्य एवं आयुर्वेद।\n  4. **शिल्पविद्या** — व्यावहारिक कौशल व कला।\n  5. **अध्यात्मविद्या (दर्शन)** — अपनी रुचि के अनुसार बौद्ध, वैदिक या अन्य दर्शन।\n- **प्रमुख विद्वान और विदेशी प्रचार:** आचार्य **शीलभद्र**, **धर्मपाल**, **आर्यदेव**, **कमलशील**, **शांतरक्षित** (तिब्बत में बौद्ध धर्म व संस्कृति का प्रसार) और **पद्मसंभव** ने एशिया भर में भारत का गौरव बढ़ाया। **इत्सिंग** यहाँ से 400 संस्कृत ग्रंथों की प्रतिलिपियाँ चीन ले गए थे।",
    "concept_md_en": "### Unique Academic Architecture of Nalanda\n- **Free Residential Education:** Revenues from **100 villages** (later **200 villages** in Yijing’s time) funded free food, robes, lodging, and medicine for all students.\n- **Rigorous Admission:** **Dvara-Panditas** (gatekeeper scholars) interviewed applicants; only 20–30% qualified.\n- **Five Core Disciplines (Panchavidya):**\n  1. **Shabdavidya (Grammar)** — mastery of language.\n  2. **Hetuvidya (Logic)** — testing truth through reason.\n  3. **Chikitsavidya (Medicine)** — health and healing.\n  4. **Shilpavidya (Arts & Crafts)** — practical vocations.\n  5. **Adhyatmavidya (Philosophy)** — deep spiritual inquiry.\n- **Global Impact:** Masters like **Shilabhadra**, **Dharmapala**, **Shantarakshita**, and **Padmasambhava** spread Indian philosophy to Tibet and East Asia. Chinese scholar **Yijing** copied 400 Sanskrit manuscripts here.",
    "exam_tip_hi": "दीर्घ उत्तरीय (5 अंक) में नालंदा के **पाँच अनिवार्य विषय** (शब्दविद्या, हेतुविद्या, चिकित्साविद्या, शिल्पविद्या, अध्यात्मविद्या) और **धर्मगंज की तीन इमारतें** (रत्नसागर, रत्नोदधि, रत्नरंजक) अवश्य लिखें — परीक्षक पूरे 5/5 अंक देते हैं।",
    "exam_tip_en": "Include the **five core disciplines** and the **three Dharmaganj halls** in any 5-mark Nalanda answer to guarantee full marks.",
    "glossary_terms": [
      {
        "term_hi": "हेतुविद्या",
        "term_en": "Logic / Epistemology",
        "pronunciation_hi": "हे-तु-विद्-या",
        "definition_hi": "तर्क और प्रमाण के आधार पर सत्य की कसौटी करने वाला शास्त्र।",
        "definition_en": "The discipline of logic and valid reasoning."
      },
      {
        "term_hi": "द्वार-पंडित",
        "term_en": "Gatekeeper Scholar",
        "pronunciation_hi": "द्वार पं-डित",
        "definition_hi": "नालंदा के प्रवेश द्वार पर छात्रों की मौखिक प्रवेश-परीक्षा लेने वाले महाविद्वान।",
        "definition_en": "Eminent scholars stationed at Nalanda’s gates to conduct oral entrance tests."
      }
    ],
    "quick_check": {
      "q_hi": "नालंदा के प्रसिद्ध पुस्तकालय क्षेत्र का क्या नाम था और उसके तीन भवनों के नाम बताएँ?",
      "q_en": "What was Nalanda’s library quarter called, and what were its three buildings?",
      "answer_hi": "पुस्तकालय क्षेत्र का नाम **धर्मगंज** था; इसके तीन भवन थे — **रत्नसागर**, **रत्नोदधि** और **रत्नरंजक**।",
      "answer_en": "The library quarter was **Dharmaganj**, with three halls: **Ratnasagara**, **Ratnodadhi**, and **Ratnaranjaka**."
    }
  },
  {
    "id": "hin9-1-sec4",
    "order": 4,
    "heading_hi": "4. दोनों पाठों का तुलनात्मक विश्लेषण — बिहार की सामाजिक चेतना और ज्ञान-विरासत",
    "heading_en": "4. Comparative Synthesis — Bihar’s Social Conscience & Knowledge Heritage",
    "analogy_hi": "दोनों पाठ एक ही सिक्के के दो पहलू दिखाते हैं: नालंदा हमें बताता है कि **ज्ञान और विवेक** बिहार की असली पहचान है, और कहानी का प्लॉट चेताता है कि **अशिक्षा, दहेज और रूढ़िवादिता** समाज को कैसे खोखला करती है।",
    "analogy_en": "Both chapters are two sides of one coin: Nalanda proves that **knowledge and wisdom** are Bihar’s true identity, while \"Kahani ka Plot\" warns how **dowry and blind custom** hollow out society.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 1 (कहानी का प्लॉट) बनाम पाठ 2 (नालंदा) — परीक्षा त्वरित तुलना",
      "title_en": "Chapter 1 (Kahani ka Plot) vs. Chapter 2 (Nalanda) — Exam Quick Comparison",
      "headers_hi": [
        "तुलना बिंदु",
        "कहानी का प्लॉट",
        "भारत का पुरातन विद्यापीठ : नालंदा"
      ],
      "headers_en": [
        "Parameter",
        "Kahani ka Plot",
        "Puratan Vidyapeeth: Nalanda"
      ],
      "rows": [
        {
          "cells_hi": [
            "लेखक एवं जन्मभूमि",
            "आचार्य शिवपूजन सहाय (उनवाँस, भोजपुर/बक्सर)",
            "डॉ. राजेन्द्र प्रसाद (जीरादेई, सिवान)"
          ],
          "cells_en": [
            "Author & Birthplace",
            "Acharya Shivpujan Sahay (Unwas, Bhojpur/Buxar)",
            "Dr. Rajendra Prasad (Ziradei, Siwan)"
          ]
        },
        {
          "cells_hi": [
            "साहित्यिक विधा",
            "सामाजिक यथार्थवादी कहानी",
            "ऐतिहासिक एवं सांस्कृतिक निबंध"
          ],
          "cells_en": [
            "Literary Genre",
            "Social realist short story",
            "Historical and cultural essay"
          ]
        },
        {
          "cells_hi": [
            "मुख्य विषय / केंद्र",
            "तिलक-दहेज, गरीबी, अनमेल विवाह और नारी-पीड़ा",
            "प्राचीन भारतीय शिक्षा, नालंदा महाविहार व विश्वबंधुत्व"
          ],
          "cells_en": [
            "Core Theme",
            "Dowry, poverty, mismatched marriage, women’s plight",
            "Ancient Indian education, Nalanda & global harmony"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पात्र / व्यक्तित्व",
            "मुंशी जी, दारोगा जी, भगजोगनी, तुर्की घोड़ी",
            "बुद्ध, महावीर, कुमारगुप्त, शीलभद्र, ह्वेनसांग, इत्सिंग"
          ],
          "cells_en": [
            "Key Characters / Figures",
            "Munshiji, Daroga, Bhagjogani, Turkish mare",
            "Buddha, Mahavira, Kumaragupta, Shilabhadra, Xuanzang"
          ]
        },
        {
          "cells_hi": [
            "छात्रों के लिए संदेश",
            "दहेज व दिखावे के विरुद्ध जागरूक सामाजिक संघर्ष",
            "निःशुल्क, समग्र व अंतरराष्ट्रीय ज्ञान-परंपरा का पुनर्जागरण"
          ],
          "cells_en": [
            "Core Message",
            "Social awareness against dowry and ostentation",
            "Reviving holistic, inclusive, global pursuit of knowledge"
          ]
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों की भाषा-शैली की विशेषताएँ\n- **शिवपूजन सहाय की शैली:** मुहावरेदार, व्यंग्यात्मक और भोजपुरी-बिहारी लोकजीवन की सोंधी सुगंध से युक्त (*बालू की भीत*, *घी के दीये जलना*, *कोल्हू का बैल*)। वे करुणा और व्यंग्य को एक साथ साधते हैं।\n- **डॉ. राजेन्द्र प्रसाद की शैली:** तत्सम-प्रधान, प्रामाणिक, ऐतिहासिक तथ्यों से पुष्ट और राष्ट्रगौरव से ओतप्रोत। उनके निबंध का मूल मंत्र है — **\"विचार की स्वतंत्रता और ज्ञान के प्रति असीम श्रद्धा ही नालंदा की आत्मा थी।\"**",
    "concept_md_en": "### Stylistic Distinctions\n- **Shivpujan Sahay’s Style:** Idiomatic, satirical, steeped in rural Bihar flavour, blending sharp humour with deep compassion.\n- **Dr. Rajendra Prasad’s Style:** Dignified, historically documented, Sanskritized yet lucid prose celebrating intellectual freedom and cultural pride.",
    "exam_tip_hi": "अक्सर छात्र **विधा** में भ्रमित होते हैं: *कहानी का प्लॉट* = **कहानी**, जबकि *भारत का पुरातन विद्यापीठ : नालंदा* = **निबंध**। दोनों ही लेखक **बिहार** की धरती के रत्न हैं।",
    "exam_tip_en": "Never confuse genres: *Kahani ka Plot* is a **Short Story**, whereas *Nalanda* is an **Essay**. Both authors hail proudly from **Bihar**.",
    "glossary_terms": [
      {
        "term_hi": "महाविहार",
        "term_en": "Great Monastic University",
        "pronunciation_hi": "म-हा-वि-हार",
        "definition_hi": "प्राचीन भारत का विशाल आवासीय बौद्ध शिक्षा केंद्र।",
        "definition_en": "A grand ancient residential monastic center of learning."
      },
      {
        "term_hi": "विश्वबंधुत्व",
        "term_en": "Universal Brotherhood",
        "pronunciation_hi": "विश्-व-बं-धु-त्व",
        "definition_hi": "संपूर्ण विश्व को एक परिवार मानकर ज्ञान और शांति का आदान-प्रदान।",
        "definition_en": "Treating the entire world as one family through knowledge and peace."
      }
    ],
    "quick_check": {
      "q_hi": "इत्सिंग के समय नालंदा महाविहार का व्यय कितने गाँवों की आय से चलता था?",
      "q_en": "During Yijing’s visit, how many villages funded Nalanda Mahavihara?",
      "answer_hi": "ह्वेनसांग के समय 100 गाँवों और इत्सिंग के समय लगभग **200 गाँवों** की आय से।",
      "answer_en": "100 villages during Xuanzang’s visit and **200 villages** during Yijing’s stay."
    }
  },
  {
    "id": "hin9-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "परीक्षा में सीधे पाठ्यपुस्तक के पीछे दिए गए अभ्यास प्रश्नों से 70 प्रतिशत से अधिक लघु और दीर्घ प्रश्न आते हैं। नीचे दोनों पाठों के सभी प्रमुख अभ्यास प्रश्नों के सटीक, अंकदायी उत्तर तैयार हैं।",
    "analogy_en": "Over 70% of annual exam subjective questions come directly from textbook exercises. Below are crisp, full-mark solutions for both chapters.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 1 व 2 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 1 & 2 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 1 · प्र.1: लेखक ने अपने को कहानी-लेखक क्यों नहीं माना?",
            "लेखक विनम्रता व व्यंग्य से कहते हैं कि उनमें कलात्मक कहानी गढ़ने की प्रतिभा नहीं, वे तो केवल समाज की सच्ची घटना का प्लॉट प्रस्तुत कर रहे हैं।",
            "With humble irony, the author says he merely supplies a true-to-life social plot for skilled storytellers."
          ],
          "cells_en": [
            "Ch 1 · Q1: Why does the narrator deny being a story writer?",
            "लेखक विनम्रता व व्यंग्य से कहते हैं कि उनमें कलात्मक कहानी गढ़ने की प्रतिभा नहीं, वे तो केवल प्लॉट दे रहे हैं।",
            "With humble irony, he says he lacks artistic craft and merely offers a real social plot."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र.2: दारोगा जी की तरक्की क्यों रुक गई?",
            "दारोगा जी ने अपनी तुर्की घोड़ी अंग्रेज अफसर को बेचने से इनकार कर दिया था, जिससे नाराज अफसर ने उनकी तरक्की रोक दी।",
            "The Daroga refused to sell his prized Turkish mare to a British officer, who halted his promotion."
          ],
          "cells_en": [
            "Ch 1 · Q2: Why was the Daroga’s promotion stopped?",
            "तुर्की घोड़ी अंग्रेज अफसर को न देने के कारण दारोगा जी की तरक्की रुक गई।",
            "Because he refused to sell his prized Turkish mare to a British officer."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 · प्र.3: भगजोगनी का सौंदर्य उसके लिए अभिशाप क्यों बना?",
            "गरीबी और दहेज के अभाव में योग्य वर न मिला; वृद्ध पति से विवाह और फिर वैधव्य ने उसके सौंदर्य को दुखद त्रासदी बना दिया।",
            "Without dowry, her beauty could not secure a young groom; an aging husband and early widowhood turned it into tragedy."
          ],
          "cells_en": [
            "Ch 1 · Q3: Why did Bhagjogani’s beauty become a curse?",
            "गरीबी व दहेज के अभाव में अनमेल विवाह और वैधव्य ने उसका सौंदर्य अभिशाप बना दिया।",
            "Poverty and dowry demands led to a mismatched marriage and tragic widowhood."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.1: नालंदा की प्राचीनता के क्या प्रमाण हैं?",
            "बुद्ध व महावीर का प्रवास, सारिपुत्र का जन्म, अशोक के विहार, फाह्यान-ह्वेनसांग के यात्रा-वृत्तांत तथा खुदाई में मिले अवशेष नालंदा की प्राचीनता सिद्ध करते हैं।",
            "Visits of Buddha and Mahavira, Sariputta’s birth, Ashoka’s shrines, Chinese accounts, and excavations prove Nalanda’s antiquity."
          ],
          "cells_en": [
            "Ch 2 · Q1: What proves Nalanda’s antiquity?",
            "बुद्ध-महावीर का प्रवास, अशोक के विहार, चीनी यात्रियों के विवरण व पुरातत्व अवशेष।",
            "Sojourns of Buddha & Mahavira, Ashoka’s stupas, Chinese travelogues, and archaeological ruins."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.2: नालंदा में प्रवेश की क्या प्रक्रिया थी?",
            "द्वार-पंडित अभ्यर्थियों से कठिन मौखिक प्रश्न पूछते थे; केवल 20–30 प्रतिशत श्रेष्ठ विद्वान छात्र ही प्रवेश पा सकते थे।",
            "Gatekeeper scholars (Dvara-Panditas) held tough oral interviews; only 20–30% qualified."
          ],
          "cells_en": [
            "Ch 2 · Q2: How did students gain admission to Nalanda?",
            "द्वार-पंडित कठिन शास्त्रार्थ लेते थे; केवल 20–30 प्रतिशत छात्र उत्तीर्ण होते थे।",
            "Dvara-Panditas conducted strict oral tests; only 20–30% of candidates succeeded."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 · प्र.3: नालंदा के छात्र और आचार्य किस प्रकार जीवन बिताते थे?",
            "छात्र निःशुल्क आवास-भोजन पाकर सादगी व अनुशासन से पढ़ते थे; 1,500 आचार्य प्रतिदिन 100 से अधिक व्याख्यान देते थे।",
            "Students lived simply with free board and lodging; 1,500 teachers delivered over 100 lectures daily."
          ],
          "cells_en": [
            "Ch 2 · Q3: Describe daily life of Nalanda students and teachers.",
            "निःशुल्क आवासीय शिक्षा, सादगी, अनुशासन व प्रतिदिन 100 से अधिक व्याख्यान।",
            "Free residential education, disciplined simplicity, and over 100 daily lectures by 1,500 teachers."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या (पाठ्यपुस्तक आधारित)\n1. **\"थानेदार की कमाई और फूस का तापना दोनों बराबर हैं।\"** (*कहानी का प्लॉट*)\n   - **संदर्भ:** यह पंक्ति गोधूलि भाग-1 के प्रथम पाठ *कहानी का प्लॉट* (लेखक: आचार्य शिवपूजन सहाय) से उद्धृत है।\n   - **व्याख्या:** जिस प्रकार फूस की आग क्षण भर तेज जलकर तुरंत बुझ जाती है, उसी प्रकार अनुचित या अस्थायी ऊपरी कमाई (दारोगा जी का वैभव) टिकती नहीं। दारोगा जी के मरते ही उनका सारा ऐश्वर्य समाप्त हो गया और घर कंगाल हो गया।\n2. **\"नालंदा हमारी वाणी, हमारे ज्ञान और हमारी संस्कृति का अमर प्रतीक है।\"** (*भारत का पुरातन विद्यापीठ : नालंदा*)\n   - **संदर्भ:** यह वाक्य डॉ. राजेन्द्र प्रसाद के ऐतिहासिक निबंध *भारत का पुरातन विद्यापीठ : नालंदा* से लिया गया है।\n   - **व्याख्या:** लेखक का आशय है कि ईंट-पत्थर के खंडहर भले जीर्ण हो गए हों, परंतु नालंदा का विचार-स्वातंत्र्य, निःशुल्क ज्ञान-दान और विश्वमैत्री का आदर्श भारतीय संस्कृति में सदैव जीवित रहेगा।",
    "concept_md_en": "### Key Contextual Explanations (Textbook)\n1. **\"A police officer’s extra income is like a straw fire.\"** (*Kahani ka Plot*): Just as burning straw flares briefly and turns to ash, ill-gotten wealth vanishes quickly — proved when the Daroga’s family fell into ruin upon his death.\n2. **\"Nalanda is an immortal symbol of our knowledge and culture.\"** (*Nalanda*): Even though the brick structures lie in ruins, Nalanda’s spirit of free inquiry, generous scholarship, and universal friendship lives forever.",
    "exam_tip_hi": "सप्रसंग व्याख्या लिखते समय हमेशा तीन उपशीर्षक बनाएँ — **(1) संदर्भ**, **(2) प्रसंग** और **(3) व्याख्या व विशेष**। इससे परीक्षक तुरंत प्रभावित होते हैं।",
    "exam_tip_en": "Always divide contextual explanations into three headings: Reference, Context, and Detailed Explanation.",
    "glossary_terms": [
      {
        "term_hi": "फूस का तापना",
        "term_en": "Warmth of Burning Straw",
        "pronunciation_hi": "फूस का ताप-ना",
        "definition_hi": "क्षणिक सुख या थोड़े समय तक टिकने वाली समृद्धि।",
        "definition_en": "Momentary comfort or fleeting prosperity."
      },
      {
        "term_hi": "अवशेष",
        "term_en": "Archaeological Ruins",
        "pronunciation_hi": "अ-व-शेष",
        "definition_hi": "प्राचीन भवनों या सभ्यताओं के बचे हुए चिह्न।",
        "definition_en": "Surviving physical remains of ancient monuments."
      }
    ],
    "quick_check": {
      "q_hi": "दारोगा जी की तरक्की किस कारण रुक गई थी?",
      "q_en": "Why was the Daroga’s promotion blocked?",
      "answer_hi": "अपनी **तुर्की घोड़ी** अंग्रेज अफसर को बेचने से इनकार करने के कारण।",
      "answer_en": "Because he refused to sell his prized **Turkish mare** to a British officer."
    }
  },
  {
    "id": "hin9-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "वार्षिक परीक्षा की तैयारी में सबसे स्मार्ट रणनीति है बार-बार आने वाले वस्तुनिष्ठ और वर्णनात्मक प्रश्नों की पक्की सूची। इस प्रश्न बैंक को दो बार दोहराने से इस इकाई के सभी 8 अंक पक्के हो जाते हैं।",
    "analogy_en": "Smart annual exam preparation focuses on high-frequency objective and subjective prompts. Revising this bank twice locks in all 8 marks from this unit.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 1–2)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 1–2)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "शिवपूजन सहाय का जन्म कब और कहाँ हुआ?",
            "1893 ई., उनवाँस गाँव (भोजपुर/बक्सर, बिहार)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "When and where was Shivpujan Sahay born?",
            "1893, Unwas village (Bhojpur/Buxar, Bihar)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "कहानी का प्लॉट में मुंशी जी की बेटी का नाम क्या था?",
            "भगजोगनी।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "What was Munshiji’s daughter’s name in Kahani ka Plot?",
            "Bhagjogani."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "डॉ. राजेन्द्र प्रसाद का जन्म कहाँ हुआ था?",
            "जीरादेई (सिवान, बिहार) — 3 दिसंबर 1884 ई.।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Where was Dr. Rajendra Prasad born?",
            "Ziradei (Siwan, Bihar) — 3 December 1884."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "ह्वेनसांग के समय नालंदा के कुलपति कौन थे?",
            "आचार्य शीलभद्र।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who was Nalanda’s Chancellor during Xuanzang’s visit?",
            "Acharya Shilabhadra."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "नालंदा के पाँच अनिवार्य विषय कौन-कौन से थे?",
            "शब्दविद्या, हेतुविद्या, चिकित्साविद्या, शिल्पविद्या और अध्यात्मविद्या।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Name the five compulsory subjects at Nalanda.",
            "Grammar, Logic, Medicine, Crafts/Arts, and Philosophy."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "कहानी का प्लॉट शीर्षक की सार्थकता या नालंदा के वैभव का वर्णन करें।",
            "शीर्षक में दहेज-पीड़ित भगजोगनी की व्यंग्य-कथा / नालंदा की शिक्षा, 10,000 छात्र व धर्मगंज पुस्तकालय।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Justify title \"Kahani ka Plot\" or describe Nalanda’s glory.",
            "Satirical plot of dowry victim Bhagjogani / Nalanda’s free education, 10,000 students & Dharmaganj."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *भगजोगनी का दूसरा वर्तमान नवयुवक पति वास्तव में कौन था?*\n   - **मॉडल उत्तर:** भगजोगनी का पहला विवाह एक वृद्ध व्यक्ति से हुआ था। उसकी मृत्यु के बाद सामाजिक रूढ़ियों और गरीबी के कारण भगजोगनी का दूसरा पति उसका अपना ही **सौतेला पुत्र** था — यही कहानी की सबसे करुण विडंबना है।\n2. **प्रश्न:** *विदेशों में नालंदा के किन विद्वानों ने भारतीय संस्कृति का प्रसार किया?*\n   - **मॉडल उत्तर:** नालंदा के महान आचार्यों — **शांतरक्षित**, **पद्मसंभव**, **कमलशील** और **प्रभाकरमित्र** — ने तिब्बत, चीन तथा दक्षिण-पूर्व एशिया में बौद्ध दर्शन, योग और भारतीय संस्कृति का प्रचार-प्रसार किया।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Who was Bhagjogani’s second young husband?* **Ans:** After her aging first husband passed away, poverty and rigid custom forced her to live as the wife of her own **stepson** — the story’s deepest tragic irony.\n2. **Q:** *Which Nalanda scholars spread Indian culture abroad?* **Ans:** Masters **Shantarakshita**, **Padmasambhava**, **Kamalashila**, and **Prabhakaramitra** carried Indian philosophy and learning to Tibet, China, and Southeast Asia.",
    "exam_tip_hi": "वार्षिक परीक्षा में **जीरादेई (सिवान)**, **उनवाँस (भोजपुर/बक्सर)**, **शीलभद्र**, **धर्मगंज** और **भगजोगनी** की शुद्ध वर्तनी (हिज्जे) का अभ्यास जरूर करें।",
    "exam_tip_en": "Practice exact Devanagari spellings of **जीरादेई**, **उनवाँस**, **शीलभद्र**, **धर्मगंज**, and **भगजोगनी** before the annual exam.",
    "glossary_terms": [
      {
        "term_hi": "शास्त्रार्थ",
        "term_en": "Scholarly Debate",
        "pronunciation_hi": "शास्-त्रार्थ",
        "definition_hi": "विद्वानों के बीच तर्कपूर्ण और मर्यादित शैक्षणिक संवाद।",
        "definition_en": "Structured philosophical debate among scholars."
      },
      {
        "term_hi": "सौतेला",
        "term_en": "Step-relation",
        "pronunciation_hi": "सौ-ते-ला",
        "definition_hi": "दूसरी पत्नी या दूसरे विवाह से उत्पन्न संतान।",
        "definition_en": "Child from an earlier marriage (stepson)."
      }
    ],
    "quick_check": {
      "q_hi": "नालंदा के किस विद्वान ने तिब्बत में बौद्ध धर्म और संस्कृति की स्थापना में प्रमुख भूमिका निभाई?",
      "q_en": "Which Nalanda scholar played a leading role in establishing Buddhist scholarship in Tibet?",
      "answer_hi": "आचार्य **शांतरक्षित** और **पद्मसंभव**।",
      "answer_en": "Acharya **Shantarakshita** and **Padmasambhava**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "कहानी का प्लॉट",
      "fact_hi": "लेखक: आचार्य शिवपूजन सहाय (जन्म: 1893, उनवाँस, बिहार) · प्रमुख पात्र: मुंशी जी, भगजोगनी, दारोगा जी, तुर्की घोड़ी।",
      "fact_en": "Author: Shivpujan Sahay (b. 1893, Unwas, Bihar) · Characters: Munshiji, Bhagjogani, Daroga, Turkish mare."
    },
    {
      "tag": "नालंदा निबंधकार",
      "fact_hi": "लेखक: डॉ. राजेन्द्र प्रसाद (जन्म: 3 दिसंबर 1884, जीरादेई, सिवान, बिहार) · स्वतंत्र भारत के प्रथम राष्ट्रपति।",
      "fact_en": "Author: Dr. Rajendra Prasad (b. 3 Dec 1884, Ziradei, Siwan, Bihar) · First President of India."
    },
    {
      "tag": "नालंदा आँकड़े",
      "fact_hi": "10,000 विद्यार्थी · 1,500 आचार्य · 100–200 गाँवों का दान · कुलपति: आचार्य शीलभद्र · चीनी यात्री: ह्वेनसांग व इत्सिंग।",
      "fact_en": "10,000 students · 1,500 teachers · 100–200 villages · Chancellor: Shilabhadra · Pilgrims: Xuanzang & Yijing."
    },
    {
      "tag": "धर्मगंज पुस्तकालय",
      "fact_hi": "तीन भव्य भवन: रत्नसागर (9 मंजिला), रत्नोदधि और रत्नरंजक।",
      "fact_en": "Three grand library halls: Ratnasagara (9 storeys), Ratnodadhi, and Ratnaranjaka."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र नालंदा के चीनी यात्री ह्वेनसांग और फाह्यान के काल को आपस में बदल देते हैं।",
      "mistake_en": "Students mix up the periods of Faxian and Xuanzang.",
      "fix_hi": "याद रखें: ह्वेनसांग 7वीं सदी (हर्षवर्धन व आचार्य शीलभद्र के समय) में नालंदा में छात्र रहे।",
      "fix_en": "Remember: Xuanzang studied at Nalanda in the 7th century under Acharya Shilabhadra."
    },
    {
      "mistake_hi": "कहानी का प्लॉट की विधा को निबंध लिख देना।",
      "mistake_en": "Labelling Kahani ka Plot as an essay.",
      "fix_hi": "कहानी का प्लॉट = कहानी (शिवपूजन सहाय); नालंदा = निबंध (डॉ. राजेन्द्र प्रसाद)।",
      "fix_en": "Kahani ka Plot = Short Story; Nalanda = Historical Essay."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भगजोगनी का चरित्र-चित्रण व तिलक-दहेज की त्रासदी",
      "topic_en": "Bhagjogani’s tragedy and critique of dowry",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "नालंदा के पाँच अनिवार्य विषय व धर्मगंज पुस्तकालय",
      "topic_en": "Five disciplines and Dharmaganj library of Nalanda",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch1',
  2,
  'छात्र आचार्य शिवपूजन सहाय की कहानी में निहित दहेज-विरोधी सामाजिक चेतना को समझ सकेंगे तथा डॉ. राजेन्द्र प्रसाद के निबंध से प्राचीन नालंदा विश्वविद्यालय की शिक्षा-व्यवस्था व गौरव को सटीक रूप से लिख सकेंगे।',
  'Students will analyze the anti-dowry social critique in Shivpujan Sahay’s story and accurately explain ancient Nalanda University’s academic glory from Dr. Rajendra Prasad’s essay.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "कहानी का प्लॉट — सस्वर वाचन, पात्र-विश्लेषण एवं दहेज-उन्मूलन संवाद",
    "phase_en": "Kahani ka Plot — Model Reading, Character Analysis & Anti-Dowry Discussion",
    "teacher_action_hi": "शिक्षक पाठ के व्यंग्यात्मक प्रारंभ का सस्वर पठन करें। ब्लैकबोर्ड पर मुंशी जी, दारोगा जी, तुर्की घोड़ी और भगजोगनी का संबंध-चित्र बनाकर तिलक-दहेज व अनमेल विवाह के दुष्परिणाम समझाएँ।",
    "teacher_action_en": "Read the opening irony aloud. Sketch the character web (Munshiji, Daroga, Turkish mare, Bhagjogani) on the blackboard and discuss the harms of dowry.",
    "student_check_hi": "तीन छात्रों से पूछें: \"दारोगा जी की तरक्की क्यों रुकी?\" और \"भगजोगनी का सौंदर्य अभिशाप क्यों बना?\"",
    "student_check_en": "Cold-call 3 students: Why was the Daroga’s promotion stopped? Why did Bhagjogani’s beauty turn tragic?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "नालंदा महाविहार — ऐतिहासिक समयरेखा, पंचविद्या व धर्मगंज पुस्तकालय",
    "phase_en": "Nalanda Mahavihara — Timeline, Five Disciplines & Dharmaganj Library",
    "teacher_action_hi": "ब्लैकबोर्ड पर नालंदा का चार्ट (10,000 छात्र, 1,500 आचार्य, 5 विषय, धर्मगंज के 3 भवन) बनाएँ। बिहार के गौरव से जोड़कर 2M व 5M उत्तर-लेखन अभ्यास कराएँ।",
    "teacher_action_en": "Draw the Nalanda chart (10,000 students, 1,500 teachers, 5 disciplines, 3 Dharmaganj halls) and guide 2M/5M exam writing.",
    "student_check_hi": "सभी छात्रों से कॉपी में नालंदा के पाँच विषय और धर्मगंज के तीनों भवनों के नाम लिखवाकर जाँचें।",
    "student_check_en": "Check every student’s notebook for the five disciplines and three Dharmaganj library halls."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 1 (पाठ 1 व 2)",
    "heading_en": "Blackboard Master Box — Prose Unit 1 (Ch 1 & 2)",
    "points_hi": [
      "कहानी का प्लॉट: शिवपूजन सहाय (उनवाँस, 1893) · पात्र: मुंशी जी, भगजोगनी, दारोगा जी, तुर्की घोड़ी",
      "नालंदा निबंध: डॉ. राजेन्द्र प्रसाद (जीरादेई, सिवान, 1884) · भारत के प्रथम राष्ट्रपति",
      "नालंदा: 10,000 छात्र, 1,500 आचार्य, कुलपति शीलभद्र, चीनी यात्री ह्वेनसांग व इत्सिंग",
      "धर्मगंज पुस्तकालय = रत्नसागर (9 मंजिला) + रत्नोदधि + रत्नरंजक · 5 विषय = पंचविद्या"
    ],
    "points_en": [
      "Kahani ka Plot: Shivpujan Sahay (Unwas, 1893) · Munshiji, Bhagjogani, Daroga, Turkish mare",
      "Nalanda Essay: Dr. Rajendra Prasad (Ziradei, Siwan, 1884) · First President of India",
      "Nalanda: 10,000 students, 1,500 teachers, Acharya Shilabhadra, Xuanzang & Yijing",
      "Dharmaganj Library = Ratnasagara (9 storeys) + Ratnodadhi + Ratnaranjaka · 5 disciplines"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "बिहार गौरव प्रश्नोत्तरी एवं दहेज-मुक्त संकल्प (5 मिनट)",
    "title_en": "Bihar Pride Quiz & Anti-Dowry Pledge (5 Min)",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड (दो टीम: टीम नालंदा व टीम भोजपुर)",
    "materials_en": "Chalk and blackboard (Team Nalanda vs. Team Bhojpur)",
    "steps_hi": "कक्षा को दो टीमों में बाँटकर पाठ 1 व 2 के 10 त्वरित मौखिक प्रश्न पूछें। अंत में सभी छात्र दहेज-विरोध और शिक्षा-सम्मान पर एक-एक वाक्य बोलें।",
    "steps_en": "Split the class into two teams for a 10-question rapid oral quiz on both chapters, concluding with a one-line pledge against dowry."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "शिवपूजन सहाय और डॉ. राजेन्द्र प्रसाद के जन्म-वर्ष, जन्म-स्थान और प्रमुख 3 रचनाओं की तालिका लिखें।",
    "task_en": "Create a table of birth year, birthplace, and 3 works for both authors."
  },
  {
    "level": "BOARD",
    "task_hi": "नालंदा के पाँच अनिवार्य विषय और भगजोगनी की त्रासदी पर 2-अंकीय मॉडल उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Nalanda’s five disciplines and Bhagjogani’s tragedy."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"प्राचीन नालंदा विश्वविद्यालय की शिक्षा-व्यवस्था और विश्व को उसका योगदान\" विषय पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on ancient Nalanda’s educational system and global legacy."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि नालंदा केवल बौद्ध भिक्षुओं के लिए ही था।",
    "misconception_en": "Students assume Nalanda taught only Buddhist monks.",
    "correction_hi": "स्पष्ट करें कि नालंदा में बौद्ध दर्शन के साथ वेद, व्याकरण, तर्कशास्त्र, चिकित्सा और शिल्प — सभी विषयों की स्वतंत्र शिक्षा दी जाती थी।",
    "correction_en": "Clarify that Nalanda taught Vedas, grammar, logic, medicine, and crafts alongside Buddhist philosophy with complete academic freedom."
  },
  {
    "misconception_hi": "छात्र मुंशी जी को ही पुलिस दारोगा समझ लेते हैं।",
    "misconception_en": "Students mistake Munshiji himself for the police Daroga.",
    "correction_hi": "स्पष्ट करें कि पुलिस दारोगा मुंशी जी के बड़े भाई थे; उनकी मृत्यु के बाद मुंशी जी अत्यंत निर्धन हो गए।",
    "correction_en": "Clarify that the Daroga was Munshiji’s elder brother; Munshiji fell into poverty after his brother’s death."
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
    '10000025-0001-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'लेखक व पात्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'कहानी का प्लॉट के लेखक, जन्म-स्थान और प्रमुख पात्रों को दोहराएँ।',
    'Recall the author, birthplace, and key characters of Kahani ka Plot.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "कहानी का प्लॉट — लेखक, जन्म (स्थान/वर्ष), विधा और प्रमुख पात्र बताएँ।",
  "front_en": "Kahani ka Plot — Name the author, birth details, genre, and main characters.",
  "back_hi": "लेखक: आचार्य शिवपूजन सहाय · जन्म: 1893, उनवाँस (भोजपुर/बक्सर, बिहार) · विधा: कहानी · पात्र: मुंशी जी, भगजोगनी, दारोगा जी, तुर्की घोड़ी।",
  "back_en": "Author: Acharya Shivpujan Sahay · Born: 1893, Unwas (Bihar) · Genre: Story · Characters: Munshiji, Bhagjogani, Daroga, Turkish mare.",
  "pronunciation_hi": "शि-व-पू-जन स-हाय · भग-जोग-नी",
  "mnemonic_hi": "ट्रिक: उनवाँस के शिवपूजन ने मुंशी जी व भगजोगनी का प्लॉट लिखा!",
  "mnemonic_en": "Tip: Shivpujan of Unwas wrote the plot of Munshiji and Bhagjogani!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'नालंदा वैभव फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'नालंदा विद्यापीठ के लेखक, कुलपति और धर्मगंज के तीनों भवनों के नाम याद करें।',
    'Recall the author of Nalanda, its Chancellor, and the three Dharmaganj halls.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भारत का पुरातन विद्यापीठ : नालंदा — लेखक, कुलपति (ह्वेनसांग काल) और धर्मगंज पुस्तकालय के 3 भवन बताएँ।",
  "front_en": "Nalanda essay — Author, Chancellor during Xuanzang’s time, and 3 Dharmaganj buildings.",
  "back_hi": "लेखक: डॉ. राजेन्द्र प्रसाद (जीरादेई, सिवान, 1884) · कुलपति: आचार्य शीलभद्र · धर्मगंज के 3 भवन: रत्नसागर (9 मंजिला), रत्नोदधि, रत्नरंजक।",
  "back_en": "Author: Dr. Rajendra Prasad (Ziradei, Siwan, 1884) · Chancellor: Acharya Shilabhadra · 3 Halls: Ratnasagara, Ratnodadhi, Ratnaranjaka.",
  "pronunciation_hi": "रत्-न-सा-गर · रत्-नो-द-धि · रत्-न-रं-जक",
  "mnemonic_hi": "तीनों रत्न याद रखें: सागर + उदधि + रंजक = धर्मगंज!",
  "mnemonic_en": "Three Ratna halls: Sagara + Udadhi + Ranjaka = Dharmaganj!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'पाठ 1–2 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के नामों को स्तंभ B के सही परिचय से मिलाएँ:',
    'Match each name in Column A with its accurate description in Column B:',
    NULL, NULL,
    'दोनों पाठों के प्रमुख पात्र, स्थान और संस्थाओं को जोड़ें।', 'Connect the key characters, birthplaces, and historical institutions.',
    'भगजोगनी = मुंशी जी की पुत्री, जीरादेई = डॉ. राजेन्द्र प्रसाद का जन्म-स्थान, धर्मगंज = नालंदा का पुस्तकालय, आचार्य शीलभद्र = नालंदा के कुलपति।', 'Each pair matches key facts from Chapters 1 and 2 of Godhuli Part-1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 1 व 2 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the pairs from Chapters 1 and 2",
  "pairs": [
    {
      "id": "h9c1-m1",
      "left_hi": "भगजोगनी",
      "left_en": "Bhagjogani",
      "right_hi": "मुंशी जी की रूपवती किंतु अभागी पुत्री",
      "right_en": "Munshiji’s beautiful yet unfortunate daughter"
    },
    {
      "id": "h9c1-m2",
      "left_hi": "जीरादेई (सिवान)",
      "left_en": "Ziradei (Siwan)",
      "right_hi": "डॉ. राजेन्द्र प्रसाद की जन्मभूमि",
      "right_en": "Birthplace of Dr. Rajendra Prasad"
    },
    {
      "id": "h9c1-m3",
      "left_hi": "धर्मगंज",
      "left_en": "Dharmaganj",
      "right_hi": "नालंदा का तीन भवनों वाला पुस्तकालय क्षेत्र",
      "right_en": "Nalanda’s three-hall library quarter"
    },
    {
      "id": "h9c1-m4",
      "left_hi": "आचार्य शीलभद्र",
      "left_en": "Acharya Shilabhadra",
      "right_hi": "ह्वेनसांग के समय नालंदा के कुलपति",
      "right_en": "Chancellor of Nalanda during Xuanzang’s stay"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'कहानी का प्लॉट का केंद्रीय संदेश वाला वाक्य सही क्रम में सजाएँ:',
    'Assemble the central message sentence of Kahani ka Plot in order:',
    NULL, NULL,
    '"तिलक दहेज" से प्रारंभ करें और "डालती है" पर समाप्त करें।', 'Start with "तिलक दहेज" and end with "डालती है".',
    'सही वाक्य: "तिलक दहेज की कुप्रथा भगजोगनी के जीवन को दुखद बना डालती है"।', 'Correct sentence: "तिलक दहेज की कुप्रथा भगजोगनी के जीवन को दुखद बना डालती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "तिलक-दहेज की कुप्रथा पर सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence on the dowry tragedy",
  "grammar_formula": "कर्ता (तिलक दहेज की कुप्रथा) + कर्म (भगजोगनी के जीवन को) + पूरक + क्रिया",
  "tokens": [
    "तिलक",
    "दहेज",
    "की",
    "कुप्रथा",
    "भगजोगनी",
    "के",
    "जीवन",
    "को",
    "दुखद",
    "बना",
    "डालती",
    "है"
  ],
  "distractors": [
    "सुखद",
    "अमीर"
  ],
  "correct_sentence": "तिलक दहेज की कुप्रथा भगजोगनी के जीवन को दुखद बना डालती है",
  "pronunciation_hi": "ति-लक द-हेज की कु-प्र-था भग-जोग-नी के जी-वन को दु-खद ब-ना डाल-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'नालंदा के पुस्तकालय धर्मगंज का तथ्यात्मक वाक्य क्रम में जोड़ें:',
    'Arrange the factual sentence on Nalanda’s Dharmaganj library:',
    NULL, NULL,
    '"नालंदा का" से आरंभ करें और "था" पर समाप्त करें।', 'Begin with "नालंदा का" and conclude with "था".',
    'सही वाक्य: "नालंदा का प्रसिद्ध पुस्तकालय धर्मगंज तीन विशाल भवनों में बसा था"।', 'Correct sentence: "नालंदा का प्रसिद्ध पुस्तकालय धर्मगंज तीन विशाल भवनों में बसा था".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "धर्मगंज पुस्तकालय वाला तथ्यात्मक वाक्य बनाएँ",
  "prompt_en": "Build the factual sentence about Dharmaganj library",
  "grammar_formula": "संबंध कारक + संज्ञा (धर्मगंज) + अधिकरण (तीन विशाल भवनों में) + क्रिया",
  "tokens": [
    "नालंदा",
    "का",
    "प्रसिद्ध",
    "पुस्तकालय",
    "धर्मगंज",
    "तीन",
    "विशाल",
    "भवनों",
    "में",
    "बसा",
    "था"
  ],
  "distractors": [
    "छोटे",
    "गाँव"
  ],
  "correct_sentence": "नालंदा का प्रसिद्ध पुस्तकालय धर्मगंज तीन विशाल भवनों में बसा था",
  "pronunciation_hi": "ना-लं-दा का प्र-सिद्ध पुस्-त-का-लय धर्म-गंज तीन वि-शाल भ-व-नों में ब-सा था"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'वार्षिक परीक्षा के 2-अंकीय प्रश्न "नालंदा महाविहार में छात्रों को निःशुल्क शिक्षा कैसे संभव थी?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "How was free education possible at Nalanda Mahavihara?"',
    NULL, NULL,
    'दान में मिले गाँवों की आय और छात्रों को मिलने वाली पूर्ण आवासीय सुविधाओं का उल्लेख देखें।', 'Look for the answer citing endowed village revenues and free residential facilities.',
    'सम्राटों द्वारा दान किए गए 100 से 200 गाँवों की आय से 10,000 छात्रों के भोजन, वस्त्र, आवास व अध्ययन का संपूर्ण खर्च निःशुल्क चलता था।', 'Revenues from 100–200 endowed villages funded free board, lodging, and tuition for 10,000 students.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: नालंदा की निःशुल्क शिक्षा (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Nalanda’s Free Education (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer earns full 2/2 marks from the examiner?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "तत्कालीन सम्राटों द्वारा दान में दिए गए 100 से 200 गाँवों की आय से नालंदा के विद्यार्थियों के भोजन, वस्त्र, आवास व शिक्षा का सारा व्यय निःशुल्क चलता था।",
      "label_en": "Revenues from 100 to 200 villages endowed by rulers covered free food, clothing, lodging, and tuition for Nalanda’s scholars."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "नालंदा में केवल विदेशी छात्रों से भारी शुल्क लिया जाता था और भारतीय छात्र मुफ्त पढ़ते थे।",
      "label_en": "Only foreign students paid heavy fees while Indian students studied free."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "विद्यार्थी दिन भर खेती करते थे और केवल रात में थोड़ी देर पढ़ाई करते थे।",
      "label_en": "Students farmed all day and studied briefly at night."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "नालंदा एक छोटा ग्रामीण विद्यालय था जिसमें केवल बीस छात्र पढ़ते थे।",
      "label_en": "Nalanda was a tiny village school with only twenty students."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'कहानी का प्लॉट — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"कहानी का प्लॉट" शीर्षक पाठ के रचनाकार कौन हैं?',
    'Who is the author of the story "Kahani ka Plot"?',
    $json$[{"key":"A","text_hi":"आचार्य शिवपूजन सहाय","text_en":"Acharya Shivpujan Sahay"},{"key":"B","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"C","text_hi":"डॉ. राजेन्द्र प्रसाद","text_en":"Dr. Rajendra Prasad"},{"key":"D","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"}]$json$::jsonb, 'A',
    'इनका जन्म बिहार के उनवाँस गाँव (भोजपुर/बक्सर) में 1893 में हुआ था।', 'He was born in Unwas village in Bihar in 1893.',
    'आचार्य शिवपूजन सहाय "कहानी का प्लॉट" के रचनाकार हैं।', 'Acharya Shivpujan Sahay authored "Kahani ka Plot."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'भगजोगनी परिचय', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'कहानी का प्लॉट में मुंशी जी की रूपवती पुत्री का नाम क्या था?',
    'What was the name of Munshiji’s beautiful daughter in Kahani ka Plot?',
    $json$[{"key":"A","text_hi":"चंपिया","text_en":"Champiya"},{"key":"B","text_hi":"भगजोगनी","text_en":"Bhagjogani"},{"key":"C","text_hi":"लीलावती","text_en":"Lilavati"},{"key":"D","text_hi":"निम्मो","text_en":"Nimmo"}]$json$::jsonb, 'B',
    'इस नाम का अर्थ ग्रामीण बोली में "जुगनू" होता है।', 'Her name means "firefly" in rural Bihar speech.',
    'मुंशी जी की पुत्री का नाम भगजोगनी था जो दहेज प्रथा और अनमेल विवाह का शिकार बनी।', 'Munshiji’s daughter was Bhagjogani, a victim of dowry and mismatched marriage.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'दारोगा जी की घोड़ी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पुलिस दारोगा जी के पास किस नस्ल की प्रसिद्ध घोड़ी थी जिसे अंग्रेज अफसर खरीदना चाहता था?',
    'Which breed of mare did the police Daroga own that a British officer wanted to buy?',
    $json$[{"key":"A","text_hi":"अरबी नस्ल","text_en":"Arabian breed"},{"key":"B","text_hi":"काठियावाड़ी नस्ल","text_en":"Kathiawari breed"},{"key":"C","text_hi":"तुर्की नस्ल","text_en":"Turkish breed"},{"key":"D","text_hi":"मारवाड़ी नस्ल","text_en":"Marwari breed"}]$json$::jsonb, 'C',
    'उसी घोड़ी को न बेचने के कारण दारोगा जी की तरक्की रुक गई थी।', 'Refusing to sell this mare blocked the Daroga’s promotion.',
    'दारोगा जी के पास एक अत्यंत तेज और सुंदर तुर्की घोड़ी थी, जिसे अंततः उनके श्राद्ध के लिए बेचना पड़ा।', 'The Daroga owned a fine Turkish mare that was later sold for his funeral rites.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'डॉ. राजेन्द्र प्रसाद जन्मभूमि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'देशरत्न डॉ. राजेन्द्र प्रसाद का जन्म बिहार के किस जिले के जीरादेई गाँव में हुआ था?',
    'In which district of Bihar is Ziradei, the birthplace of Dr. Rajendra Prasad, located?',
    $json$[{"key":"A","text_hi":"नालंदा","text_en":"Nalanda"},{"key":"B","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"C","text_hi":"दरभंगा","text_en":"Darbhanga"},{"key":"D","text_hi":"सिवान","text_en":"Siwan"}]$json$::jsonb, 'D',
    'यह सारण प्रमंडल का प्रसिद्ध जिला है।', 'It is a famous district in Saran division.',
    'डॉ. राजेन्द्र प्रसाद का जन्म 3 दिसंबर 1884 को बिहार के सिवान जिले के जीरादेई गाँव में हुआ था।', 'Dr. Rajendra Prasad was born on 3 December 1884 in Ziradei village, Siwan district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'नालंदा कुलपति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'चीनी यात्री ह्वेनसांग के नालंदा प्रवास के समय वहाँ के कुलपति कौन थे?',
    'Who was the Chancellor of Nalanda during the Chinese pilgrim Xuanzang’s stay?',
    $json$[{"key":"A","text_hi":"आचार्य शीलभद्र","text_en":"Acharya Shilabhadra"},{"key":"B","text_hi":"आचार्य चाणक्य","text_en":"Acharya Chanakya"},{"key":"C","text_hi":"आचार्य पतंजलि","text_en":"Acharya Patanjali"},{"key":"D","text_hi":"आचार्य पाणिनि","text_en":"Acharya Panini"}]$json$::jsonb, 'A',
    'ह्वेनसांग ने उन्हीं से योगशास्त्र का गहन अध्ययन किया था।', 'Xuanzang studied Yogashastra directly under this venerable master.',
    'सातवीं सदी में ह्वेनसांग के प्रवास के समय महाविद्वान आचार्य शीलभद्र नालंदा के कुलपति थे।', 'During the 7th century, Acharya Shilabhadra served as Chancellor of Nalanda.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'धर्मगंज पुस्तकालय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'नालंदा विश्वविद्यालय के प्रसिद्ध पुस्तकालय क्षेत्र का क्या नाम था?',
    'What was the name of Nalanda University’s renowned library quarter?',
    $json$[{"key":"A","text_hi":"विद्याभवन","text_en":"Vidyabhavan"},{"key":"B","text_hi":"धर्मगंज","text_en":"Dharmaganj"},{"key":"C","text_hi":"ज्ञानपीठ","text_en":"Gyanpeeth"},{"key":"D","text_hi":"श्रुतिालय","text_en":"Shrutiyalaya"}]$json$::jsonb, 'B',
    'इसी क्षेत्र में रत्नसागर, रत्नोदधि और रत्नरंजक नामक तीन भवन थे।', 'This quarter contained the three buildings Ratnasagara, Ratnodadhi, and Ratnaranjaka.',
    'नालंदा का पुस्तकालय क्षेत्र "धर्मगंज" कहलाता था, जहाँ असंख्य दुर्लभ पांडुलिपियाँ सुरक्षित थीं।', 'Nalanda’s library complex was known as Dharmaganj.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'भगवान महावीर व नालंदा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निबंध के अनुसार जैन तीर्थंकर भगवान महावीर ने नालंदा में कितने चातुर्मास बिताए थे?',
    'According to the essay, how many monsoon retreats (Chaturmas) did Lord Mahavira spend at Nalanda?',
    $json$[{"key":"A","text_hi":"सात चातुर्मास","text_en":"Seven"},{"key":"B","text_hi":"दस चातुर्मास","text_en":"Ten"},{"key":"C","text_hi":"चौदह चातुर्मास","text_en":"Fourteen"},{"key":"D","text_hi":"बीस चातुर्मास","text_en":"Twenty"}]$json$::jsonb, 'C',
    'यह संख्या एक दर्जन से दो अधिक है।', 'This number is two more than a dozen.',
    'जैन ग्रंथों के अनुसार भगवान महावीर ने नालंदा में चौदह चातुर्मास व्यतीत किए थे।', 'Lord Mahavira spent fourteen rainy retreats (Chaturmas) at Nalanda.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'शिवपूजन सहाय का उपन्यास', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'आचार्य शिवपूजन सहाय द्वारा रचित हिंदी का प्रारंभिक आंचलिक उपन्यास कौन-सा है?',
    'Which early regional Hindi novel was authored by Acharya Shivpujan Sahay?',
    $json$[{"key":"A","text_hi":"गोदान","text_en":"Godan"},{"key":"B","text_hi":"मैला आँचल","text_en":"Maila Aanchal"},{"key":"C","text_hi":"गुनाहों का देवता","text_en":"Gunahon ka Devta"},{"key":"D","text_hi":"देहाती दुनिया","text_en":"Dehati Duniya"}]$json$::jsonb, 'D',
    'इसके शीर्षक में ग्रामीण संसार की झलक सीधे दिखती है।', 'Its title directly means "The Rural World."',
    '"देहाती दुनिया" (1926) आचार्य शिवपूजन सहाय का प्रसिद्ध उपन्यास है।', '"Dehati Duniya" (1926) is Acharya Shivpujan Sahay’s landmark novel.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'Exam Pool: सारिपुत्र का जन्मस्थान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'भगवान बुद्ध के किस प्रमुख शिष्य का जन्म और परिनिर्वाण नालंदा में हुआ था?',
    'Which chief disciple of Lord Buddha was born and attained parinirvana at Nalanda?',
    $json$[{"key":"A","text_hi":"सारिपुत्र","text_en":"Sariputta"},{"key":"B","text_hi":"आनंद","text_en":"Ananda"},{"key":"C","text_hi":"उपालि","text_en":"Upali"},{"key":"D","text_hi":"राहुल","text_en":"Rahula"}]$json$::jsonb, 'A',
    'सम्राट अशोक ने उन्हीं के सम्मान में नालंदा में स्तूप व मंदिर बनवाया था।', 'Emperor Ashoka built a stupa at Nalanda in his honour.',
    'बुद्ध के प्रमुख शिष्य सारिपुत्र का जन्म नालंदा में हुआ था।', 'Sariputta, chief disciple of Buddha, was born in Nalanda.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'Exam Pool: नालंदा के छात्र व आचार्य', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'नालंदा के चरम उत्कर्ष काल में वहाँ लगभग कितने विद्यार्थी और कितने आचार्य थे?',
    'At its peak, approximately how many students and teachers resided at Nalanda?',
    $json$[{"key":"A","text_hi":"2,000 विद्यार्थी और 200 आचार्य","text_en":"2,000 students and 200 teachers"},{"key":"B","text_hi":"10,000 विद्यार्थी और 1,500 आचार्य","text_en":"10,000 students and 1,500 teachers"},{"key":"C","text_hi":"500 विद्यार्थी और 50 आचार्य","text_en":"500 students and 50 teachers"},{"key":"D","text_hi":"25,000 विद्यार्थी और 5,000 आचार्य","text_en":"25,000 students and 5,000 teachers"}]$json$::jsonb, 'B',
    'छात्रों की संख्या दस सहस्र के लगभग थी।', 'The student body numbered around ten thousand.',
    'ह्वेनसांग के विवरण के अनुसार नालंदा में लगभग 10,000 विद्यार्थी और 1,500 आचार्य रहते थे।', 'Nalanda housed about 10,000 students and 1,500 teachers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'Exam Pool: इत्सिंग द्वारा ले जाए गए ग्रंथ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'चीनी यात्री इत्सिंग नालंदा से लगभग कितने संस्कृत ग्रंथों की प्रतिलिपियाँ अपने देश ले गए थे?',
    'Roughly how many copied Sanskrit manuscripts did Chinese scholar Yijing take back from Nalanda?',
    $json$[{"key":"A","text_hi":"50 ग्रंथ","text_en":"50 manuscripts"},{"key":"B","text_hi":"120 ग्रंथ","text_en":"120 manuscripts"},{"key":"C","text_hi":"400 ग्रंथ","text_en":"400 manuscripts"},{"key":"D","text_hi":"1,200 ग्रंथ","text_en":"1,200 manuscripts"}]$json$::jsonb, 'C',
    'यह संख्या चार सौ के बराबर है।', 'The figure equals four hundred.',
    'इत्सिंग ने दस वर्षों तक नालंदा में रहकर लगभग 400 संस्कृत ग्रंथों की प्रतिलिपियाँ तैयार कीं।', 'Yijing stayed a decade at Nalanda and copied around 400 Sanskrit manuscripts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'Exam Pool: भगजोगनी का दूसरा पति', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"कहानी का प्लॉट" के अंत में भगजोगनी का वर्तमान नवयुवक पति रिश्ते में उसका क्या लगता था?',
    'At the end of "Kahani ka Plot," who was Bhagjogani’s young second husband in relation to her?',
    $json$[{"key":"A","text_hi":"उसका चचेरा भाई","text_en":"Her cousin"},{"key":"B","text_hi":"दारोगा जी का पुत्र","text_en":"The Daroga’s son"},{"key":"C","text_hi":"गाँव का जमींदार","text_en":"The village landlord"},{"key":"D","text_hi":"उसका अपना सौतेला पुत्र","text_en":"Her own stepson"}]$json$::jsonb, 'D',
    'वह उसके पहले वृद्ध पति की पहली पत्नी का बेटा था।', 'He was the son from her late elderly husband’s earlier marriage.',
    'यही कहानी की सर्वाधिक मर्मभेदी त्रासदी है कि भगजोगनी को अपने ही सौतेले पुत्र की पत्नी बनना पड़ा।', 'In the story’s bitter irony, Bhagjogani ended up married to her own stepson.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'तिलक-दहेज की कुप्रथा ने भगजोगनी के जीवन को किस प्रकार नष्ट किया? दो बिंदुओं में स्पष्ट करें।',
    'How did the dowry system ruin Bhagjogani’s life? Explain in two points.',
    NULL, NULL,
    'अनमेल वृद्ध विवाह और वैधव्य के बाद की त्रासद स्थिति दोनों का उल्लेख करें।', 'Mention both her mismatched marriage to an old man and her plight after widowhood.',
    NULL, NULL,
    'आचार्य शिवपूजन सहाय की कहानी *कहानी का प्लॉट* में **तिलक-दहेज की कुप्रथा** ने भगजोगनी का जीवन निम्न प्रकार नष्ट कर दिया:
1. **अनमेल विवाह:** दारोगा जी के निधन के बाद मुंशी जी अत्यंत निर्धन हो गए। तिलक-दहेज देने में असमर्थ होने के कारण उन्हें अपनी रूपवती युवती पुत्री भगजोगनी का विवाह एक बुढ़े व्यक्ति से करना पड़ा।
2. **करुण वैधव्य व विवशता:** थोड़े ही समय में वृद्ध पति की मृत्यु हो गई और भगजोगनी युवावस्था में ही विधवा होकर अंततः अपने ही सौतेले पुत्र की पत्नी बनने को विवश हुई।', 'In Shivpujan Sahay’s *Kahani ka Plot*, **dowry** destroyed Bhagjogani’s life in two tragic stages:
1. **Mismatched Marriage:** Reduced to poverty after his brother’s death, Munshiji could not afford dowry and had to marry young Bhagjogani to an aging widower.
2. **Widowhood & Cruel Fate:** The elderly husband soon died, leaving young Bhagjogani trapped into living as the wife of her own stepson.',
    $json$[{"cue_hi":"गरीबी + दहेज असमर्थता -> वृद्ध से अनमेल विवाह","cue_en":"Poverty + no dowry -> mismatched marriage"},{"cue_hi":"वृद्ध पति का निधन -> सौतेले बेटे की पत्नी बनने की विवशता","cue_en":"Husband’s death -> forced marriage to stepson"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"गरीबी व दहेज के कारण अनमेल वृद्ध विवाह का स्पष्ट उल्लेख","criterion_en":"Stating mismatched marriage caused by poverty and dowry"},{"step_no":2,"marks":1,"criterion_hi":"वैधव्य तथा सौतेले पुत्र की पत्नी बनने की त्रासदी की व्याख्या","criterion_en":"Explaining widowhood and the tragic fate with her stepson"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0001-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch1', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'डॉ. राजेन्द्र प्रसाद के निबंध के आधार पर प्राचीन नालंदा विश्वविद्यालय की शिक्षा-व्यवस्था, पुस्तकालय और अंतर्राष्ट्रीय महत्व का वर्णन करें।',
    'Based on Dr. Rajendra Prasad’s essay, describe the academic system, library, and international significance of ancient Nalanda University.',
    NULL, NULL,
    'चार शीर्षकों में लिखें: निःशुल्क आवासीय व्यवस्था, प्रवेश व पंचविद्या, धर्मगंज पुस्तकालय और वैश्विक योगदान।', 'Organize under four headings: Free Residential System, Admission & Five Disciplines, Dharmaganj Library, and Global Impact.',
    NULL, NULL,
    'देशरत्न **डॉ. राजेन्द्र प्रसाद** ने अपने निबंध *भारत का पुरातन विद्यापीठ : नालंदा* में प्राचीन बिहार के गौरवशाली ज्ञान-केंद्र का जीवंत चित्रण किया है:
1. **निःशुल्क आवासीय व्यवस्था:** नालंदा में लगभग **10,000 विद्यार्थी** और **1,500 आचार्य** रहते थे। राजाओं द्वारा दान किए गए 100 से 200 गाँवों की आय से सभी छात्रों के भोजन, वस्त्र, आवास और औषधि का प्रबंध पूर्णतः निःशुल्क होता था।
2. **कठोर प्रवेश और पंचविद्या पाठ्यक्रम:** द्वार-पंडितों की कठिन मौखिक परीक्षा उत्तीर्ण करने वाले 20–30 प्रतिशत मेधावी छात्र ही प्रवेश पाते थे। यहाँ **शब्दविद्या, हेतुविद्या, चिकित्साविद्या, शिल्पविद्या और अध्यात्मविद्या** — ये पाँच विषय अनिवार्य रूप से पढ़ाए जाते थे।
3. **धर्मगंज पुस्तकालय:** नालंदा का विश्वप्रसिद्ध पुस्तकालय क्षेत्र **धर्मगंज** कहलाता था, जिसमें **रत्नसागर (नौ मंजिला)**, **रत्नोदधि** और **रत्नरंजक** नामक तीन भव्य भवन थे।
4. **अंतर्राष्ट्रीय सांस्कृतिक योगदान:** चीन, तिब्बत, कोरिया, जापान और जावा से यात्री (जैसे **ह्वेनसांग** और **इत्सिंग**) यहाँ अध्ययन करने आए। नालंदा के विद्वानों — **शांतरक्षित**, **पद्मसंभव** और **आचार्य शीलभद्र** — ने संपूर्ण एशिया में भारतीय दर्शन और विश्वबंधुत्व का संदेश फैलाया।', 'In *Bharat ka Puratan Vidyapeeth: Nalanda*, **Dr. Rajendra Prasad** vividly portrays ancient Bihar’s premier center of global learning:
1. **Free Residential Education:** Around **10,000 students** and **1,500 teachers** lived on campus. Revenues from 100–200 endowed villages provided completely free food, robes, housing, and healthcare.
2. **Strict Admission & Five Disciplines:** Gatekeeper scholars (*Dvara-Panditas*) admitted only the top 20–30% through oral debate. Every student mastered **Grammar, Logic, Medicine, Crafts/Arts, and Philosophy**.
3. **Dharmaganj Library:** Its legendary library quarter, **Dharmaganj**, comprised three monumental halls — nine-storey **Ratnasagara**, **Ratnodadhi**, and **Ratnaranjaka**.
4. **Global Legacy:** Scholars from China, Tibet, Korea, Japan, and Java (including **Xuanzang** and **Yijing**) studied here, while masters like **Shantarakshita**, **Padmasambhava**, and **Shilabhadra** carried Indian wisdom across Asia.',
    $json$[{"cue_hi":"10,000 छात्र + 1,500 आचार्य + 100–200 गाँवों की आय","cue_en":"10,000 students + 1,500 teachers + 100–200 villages"},{"cue_hi":"द्वार-पंडित परीक्षा + पंचविद्या (5 विषय)","cue_en":"Dvara-Panditas + 5 core disciplines"},{"cue_hi":"धर्मगंज: रत्नसागर, रत्नोदधि, रत्नरंजक","cue_en":"Dharmaganj: Ratnasagara, Ratnodadhi, Ratnaranjaka"},{"cue_hi":"ह्वेनसांग, इत्सिंग, शीलभद्र, शांतरक्षित का वैश्विक योगदान","cue_en":"Global impact via Xuanzang, Yijing, Shilabhadra, Shantarakshita"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"छात्र-आचार्य संख्या व निःशुल्क आवासीय व्यवस्था का सटीक विवरण","criterion_en":"Accurate details on residential scale and free funding"},{"step_no":2,"marks":1.5,"criterion_hi":"द्वार-पंडित प्रवेश परीक्षा एवं पाँच अनिवार्य विषयों का उल्लेख","criterion_en":"Explaining admission test and five core disciplines"},{"step_no":3,"marks":1,"criterion_hi":"धर्मगंज पुस्तकालय के तीनों भवनों के शुद्ध नाम","criterion_en":"Naming Dharmaganj and its three library halls"},{"step_no":4,"marks":1,"criterion_hi":"चीनी यात्रियों व एशिया में सांस्कृतिक योगदान का निष्कर्ष","criterion_en":"Concluding with Chinese pilgrims and pan-Asian cultural legacy"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-9-MIL-HI-CH2 — Gadya 2: Gramgeet ka Marm (Lakshminarayan Sudhanshu) & Lal Paan ki Begum (Phanishwar Nath Renu)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: ग्रामगीत का मर्म एवं लाल पान की बेगम",
  "title_en": "30-Second Mindmap: Gramgeet ka Marm & Lal Paan ki Begum",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-2-root",
    "label_hi": "ग्रामगीत + लाल पान की बेगम",
    "label_en": "Folk Songs + Lal Paan ki Begum",
    "subtitle_hi": "गोधूलि-1, पाठ 3–4 · सुधांशु एवं फणीश्वरनाथ रेणु",
    "subtitle_en": "Godhuli-1, Ch 3–4 · Sudhanshu & Phanishwar Nath Renu"
  },
  "branches": [
    {
      "id": "hin9-2-b1",
      "label_hi": "1. ग्रामगीत का मर्म (सुधांशु)",
      "label_en": "1. Gramgeet ka Marm (Sudhanshu)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-2-b1a",
          "label_hi": "जन्म: 18 जनवरी 1907, रूपसपुर (पूर्णिया, बिहार) · विधा: निबंध",
          "label_en": "Born: 18 Jan 1907, Rupaspur (Purnia, Bihar) · Genre: Essay"
        },
        {
          "id": "hin9-2-b1b",
          "label_hi": "ग्रामगीत = प्रकृति और मानव-हृदय की सहज, अनायास वाणी",
          "label_en": "Folk song = spontaneous voice of nature and human heart"
        }
      ]
    },
    {
      "id": "hin9-2-b2",
      "label_hi": "2. ग्रामगीत बनाम कलागीत",
      "label_en": "2. Folk Song vs. Art Song",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-2-b2a",
          "label_hi": "ग्रामगीत: सामूहिक, स्त्री-हृदय प्रधान, श्रम-संस्कार व करुणा का स्वर",
          "label_en": "Folk: collective, women-centered, tied to labour, rituals & emotion"
        },
        {
          "id": "hin9-2-b2b",
          "label_hi": "कलागीत: व्यक्तिगत कवि, छंद-अलंकार-व्याकरण के नियमों में बँधा",
          "label_en": "Art song: individual poet, bound by formal metre and rhetoric"
        }
      ]
    },
    {
      "id": "hin9-2-b3",
      "label_hi": "3. लाल पान की बेगम (रेणु)",
      "label_en": "3. Lal Paan ki Begum (Renu)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-2-b3a",
          "label_hi": "जन्म: 4 मार्च 1921, औराही हिंगना (अररिया, बिहार) · आंचलिक कथाकार",
          "label_en": "Born: 4 Mar 1921, Aurahi Hingna (Araria, Bihar) · Regionalist"
        },
        {
          "id": "hin9-2-b3b",
          "label_hi": "प्रमुख पात्र: बिरजू की माँ, बिरजू के बप्पा, चंपिया, बिरजू, जंगी की पतोहू, मखनी फुआ",
          "label_en": "Characters: Birju’s mother, father, Champiya, Birju, Jangi’s daughter-in-law, Makhani Fua"
        }
      ]
    },
    {
      "id": "hin9-2-b4",
      "label_hi": "4. बलरामपुर नाच व स्वाभिमान",
      "label_en": "4. Balrampur Dance & Dignity",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-2-b4a",
          "label_hi": "बैलगाड़ी की प्रतीक्षा, शकरकंद, मखनी फुआ के ताने व घरेलू खीज",
          "label_en": "Waiting for bullock cart, sweet potatoes, taunts & domestic tension"
        },
        {
          "id": "hin9-2-b4b",
          "label_hi": "गाड़ी आते ही बिरजू की माँ का उल्लास व पड़ोसियों को भी संग ले जाना",
          "label_en": "Joy when cart arrives — generously inviting neighbours along"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-2-sec1",
    "order": 1,
    "heading_hi": "1. ग्रामगीत का मर्म — लक्ष्मीनारायण सुधांशु एवं लोकगीत की आत्मा",
    "heading_en": "1. Gramgeet ka Marm — Lakshminarayan Sudhanshu & the Soul of Folk Songs",
    "analogy_hi": "बिहार में जब सावन में झूले पड़ते हैं, छठ के घाट पर काँच ही बाँस के बहँगिया गूँजता है या रोपनी करती महिलाएँ खेतों में कजरी गाती हैं — तब किसी किताब या मंच की ज़रूरत नहीं होती। वही सहज, सामूहिक और हृदय से निकला स्वर **ग्रामगीत** है!",
    "analogy_en": "When Bihar women sing Chhath hymns at the river ghat or Kajri while transplanting paddy, they need no textbook or stage. That effortless, collective voice straight from the heart is **Gramgeet**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "ग्रामगीत बनाम कलागीत — सुधांशु जी का मूल सैद्धांतिक अंतर",
      "title_en": "Gramgeet (Folk Song) vs. Kalageet (Art Song) — Sudhanshu’s Core Distinction",
      "headers_hi": [
        "विशेषता",
        "ग्रामगीत (लोकगीत)",
        "कलागीत (साहित्यिक काव्य)"
      ],
      "headers_en": [
        "Dimension",
        "Gramgeet (Folk Song)",
        "Kalageet (Art Poetry)"
      ],
      "rows": [
        {
          "cells_hi": [
            "उत्पत्ति व रचनाकार",
            "सामूहिक लोकजीवन की देन; प्रायः अनाम रचनाकार",
            "व्यक्तिगत कवि की सचेत साहित्यिक रचना"
          ],
          "cells_en": [
            "Origin & Authorship",
            "Collective folk creation; usually anonymous",
            "Conscious creation of an individual poet"
          ]
        },
        {
          "cells_hi": [
            "भाव बनाम शिल्प",
            "हृदय की सरल अनुभूति व करुणा सर्वोपरि",
            "छंद, अलंकार, शब्द-चयन और कलात्मक सौष्ठव प्रमुख"
          ],
          "cells_en": [
            "Emotion vs. Craft",
            "Spontaneous emotion and empathy come first",
            "Metre, figures of speech, and technical polish lead"
          ]
        },
        {
          "cells_hi": [
            "सामाजिक आधार",
            "विवाह, सोहर, जँतसार, रोपनी, कजरी, विरह व पर्व",
            "पुस्तकें, काव्य-सभाएँ और शिक्षित पाठक वर्ग"
          ],
          "cells_en": [
            "Social Grounding",
            "Weddings, Sohar, grinding-mill, paddy planting, festivals",
            "Books, literary circles, and formal readership"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख वाहक",
            "भारतीय ग्रामीण स्त्रियों का कोमल व सहनशील हृदय",
            "प्रशिक्षित कवि व साहित्यकार"
          ],
          "cells_en": [
            "Primary Carriers",
            "Rural Indian women’s tender and resilient hearts",
            "Trained poets and literary scholars"
          ]
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: लक्ष्मीनारायण सुधांशु\n- **जन्म:** 18 जनवरी 1907 ई., ग्राम **रूपसपुर**, जिला **पूर्णिया (बिहार)**। **निधन:** 1974 ई.।\n- **व्यक्तित्व:** प्रख्यात हिंदी आलोचक, स्वतंत्रता सेनानी तथा **बिहार विधानसभा के पूर्व अध्यक्ष**। बिहार राष्ट्रभाषा परिषद् के निर्माण में उनका अतुलनीय योगदान रहा।\n- **प्रमुख रचनाएँ:** *काव्य में अभिव्यंजनावाद*, *जीवन के तत्त्व और काव्य के सिद्धांत*, *व्यक्तित्व की झाँकियाँ*, *भ्रातृप्रेम*।\n\n### निबंध के केंद्रीय विचार\n- **ग्रामगीत क्या है?** सुधांशु जी के अनुसार **ग्रामगीत प्रकृति के उद्गार हैं**। जब मानव-हृदय सुख, दुख, प्रेम, विरह या श्रम की पीड़ा से भर उठता है, तब बिना किसी बनावट के जो स्वर फूट पड़ता है वही ग्रामगीत है।\n- **कलागीत का मूल स्रोत:** साहित्यिक कलागीत का जन्म भी इन्हीं ग्रामगीतों से हुआ है। जैसे वन की लता बाद में बगीचे में सँवारी जाती है, वैसे ही ग्रामगीत परिष्कृत होकर कलागीत बना।\n- **श्रम और संवेदना का संगम:** चक्की पीसते समय (*जँतसार*), धान रोपते समय (*रोपनी*) और नवजात के जन्म पर (*सोहर*) गाए जाने वाले गीत थकान मिटाकर जीवन में रस भरते हैं। इनमें **स्त्रैण (नारी) हृदय** की कोमलता, पारिवारिक प्रेम और विरह-वेदना की गहरी अभिव्यक्ति मिलती है।",
    "concept_md_en": "### Author Profile: Lakshminarayan Sudhanshu\n- **Birth & Death:** Born 18 January 1907 in **Rupaspur**, Purnia (Bihar); died 1974.\n- **Legacy:** Eminent Hindi literary critic, freedom fighter, former **Speaker of the Bihar Legislative Assembly**, and key builder of Bihar Rashtrabhasha Parishad.\n- **Major Works:** *Kavya mein Abhivyanjanavad*, *Jeevan ke Tattva aur Kavya ke Siddhant*.\n\n### Core Insights of the Essay\n- **Essence of Folk Songs:** Folk songs are the **spontaneous outpourings of nature and the human heart**, free from artificial rhetoric.\n- **Mother of Art Poetry:** Formal art songs evolved from folk songs just as garden vines originate in the wild forest.\n- **Labour & Feminine Sensibility:** Grinding-mill (*Jantsar*), paddy-planting (*Ropani*), and childbirth (*Sohar*) songs ease toil and preserve the emotional warmth of rural women.",
    "exam_tip_hi": "परीक्षा में बार-बार पूछा जाता है: **\"ग्रामगीत प्रकृति के उद्गार हैं\"** — यह कथन किसका है? सही उत्तर: **लक्ष्मीनारायण सुधांशु**।",
    "exam_tip_en": "High-frequency OMR line: \"Folk songs are spontaneous expressions of nature\" — authored by **Lakshminarayan Sudhanshu**.",
    "glossary_terms": [
      {
        "term_hi": "मर्म",
        "term_en": "Inner Essence / Soul",
        "pronunciation_hi": "मर्म",
        "definition_hi": "किसी विषय का सबसे गहरा, संवेदनशील और गूढ़ भाव।",
        "definition_en": "The deepest, most sensitive inner core of a subject."
      },
      {
        "term_hi": "उद्गार",
        "term_en": "Spontaneous Expression",
        "pronunciation_hi": "उद्-गार",
        "definition_hi": "हृदय से स्वतः फूट पड़ने वाले भाव या शब्द।",
        "definition_en": "Feelings pouring straight from the heart."
      },
      {
        "term_hi": "जँतसार",
        "term_en": "Grinding-Mill Folk Song",
        "pronunciation_hi": "जँ-त-सार",
        "definition_hi": "बिहार में भोर के समय जाता (चक्की) पीसते हुए महिलाओं द्वारा गाया जाने वाला श्रमगीत।",
        "definition_en": "Bihar dawn folk song sung by women while grinding grain on a stone mill."
      }
    ],
    "quick_check": {
      "q_hi": "सुधांशु जी के अनुसार कलागीत का जन्म किससे हुआ है?",
      "q_en": "According to Sudhanshu, from what did formal art songs originate?",
      "answer_hi": "कलागीत का जन्म **ग्रामगीत (लोकगीत)** के ही परिष्कृत और नियमबद्ध रूप से हुआ है।",
      "answer_en": "Formal art songs evolved from refined and structured **folk songs (Gramgeet)**."
    }
  },
  {
    "id": "hin9-2-sec2",
    "order": 2,
    "heading_hi": "2. लाल पान की बेगम — फणीश्वरनाथ रेणु का परिचय एवं आंचलिक परिवेश",
    "heading_en": "2. Lal Paan ki Begum — Phanishwar Nath Renu & Rural Bihar’s Regional World",
    "analogy_hi": "याद कीजिए जब गाँव के पास किसी मेले या सांस्कृतिक कार्यक्रम में जाने के लिए पूरा परिवार सुबह से तैयार हो, बच्चे बार-बार सड़क की तरफ दौड़कर सवारी देखें और देर होने पर माँ की नाराज़गी भी पल भर में सवारी आते ही मुस्कान में बदल जाए! रेणु जी ने पूर्णिया-अररिया के ऐसे ही एक सजीव घर को *लाल पान की बेगम* में अमर कर दिया है।",
    "analogy_en": "Think of a village family eagerly dressed up for a nearby fair — kids running to the road to watch for the ride, mother growing irritable at the delay, and all tension melting into joy the moment the cart arrives! Renu immortalizes this very moment in \"Lal Paan ki Begum.\"",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "लाल पान की बेगम — बिरजू की माँ की मनोदशा का सजीव परिवर्तन",
      "title_en": "Lal Paan ki Begum — Emotional Journey of Birju’s Mother",
      "direction": "LR",
      "steps": [
        {
          "id": "lp1",
          "label_hi": "1. उत्सुक प्रतीक्षा",
          "label_en": "1. Eager Anticipation",
          "detail_hi": "बलरामपुर के नाच की तैयारी; मीठी रोटी व नए कपड़ों की उमंग",
          "detail_en": "Preparing for Balrampur dance; sweet rotis & festive joy",
          "accent": "indigo"
        },
        {
          "id": "lp2",
          "label_hi": "2. खीझ व तानों की चुभन",
          "label_en": "2. Irritability & Taunts",
          "detail_hi": "बैलगाड़ी में देरी; जंगी की पतोहू व मखनी फुआ के व्यंग्य",
          "detail_en": "Cart delayed; neighbours’ cutting taunts about lacking a cart",
          "accent": "amber"
        },
        {
          "id": "lp3",
          "label_hi": "3. बैलगाड़ी का आगमन",
          "label_en": "3. Arrival of Bullock Cart",
          "detail_hi": "बिरजू के बप्पा टप्पर वाली बैलगाड़ी लेकर आँगन में आए",
          "detail_en": "Birju’s father arrives with a proper covered bullock cart",
          "accent": "emerald"
        },
        {
          "id": "lp4",
          "label_hi": "4. लाल पान की बेगम का गौरव",
          "label_en": "4. Queen of Hearts Pride",
          "detail_hi": "गिला-शिकवा भूलकर सबको गाड़ी में बैठाकर शान से नाच देखने चली",
          "detail_en": "Forgetting grudges, she generously invites neighbours aboard",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "lp1",
          "to": "lp2",
          "label_hi": "शाम ढलने पर",
          "label_en": "As dusk falls"
        },
        {
          "from": "lp2",
          "to": "lp3",
          "label_hi": "आशा की किरण",
          "label_en": "Turning point"
        },
        {
          "from": "lp3",
          "to": "lp4",
          "label_hi": "हृदय की उदारता",
          "label_en": "Generous triumph"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: फणीश्वरनाथ रेणु\n- **जन्म:** 4 मार्च 1921 ई., ग्राम **औराही हिंगना**, जिला **अररिया (तत्कालीन पूर्णिया, बिहार)**। **निधन:** 11 अप्रैल 1977 ई., पटना।\n- **साहित्यिक पहचान:** हिंदी के सर्वश्रेष्ठ **आंचलिक कथाकार**। उन्होंने 1942 के भारत छोड़ो आंदोलन और नेपाल की लोकतांत्रिक क्रांति (1950) में सक्रिय भाग लिया।\n- **प्रमुख रचनाएँ:** उपन्यास — *मैला आँचल* (1954), *परती परिकथा*, *जुलूस*; कहानी-संग्रह — *ठुमरी* (जिसमें *लाल पान की बेगम* और *तीसरी कसम* संकलित हैं), *आदिम रात्रि की महक*, *अग्निखोर*।\n\n### कहानी के प्रमुख पात्र और प्रसंग\n- **बिरजू की माँ:** कहानी की केंद्रीय पात्र। मेहनती, स्वाभिमानी, ऊपर से थोड़ी तुनकमिज़ाज किंतु भीतर से अत्यंत उदार व स्नेहशील। जंगी की पतोहू उसे व्यंग्य से **लाल पान की बेगम** कहती है, पर अंत में वह सचमुच अपने बड़प्पन और गरिमा से बेगम सिद्ध होती है।\n- **बिरजू और चंपिया:** सात वर्षीय नटखट बिरजू (जो शकरकंद के लिए मचलता है) और उसकी समझदार बड़ी बहन चंपिया (जिसने अपनी माँ के साथ मिलकर पूरी तैयारी की है)।\n- **बिरजू के बप्पा:** मेहनती किसान, जिन्होंने नई ज़मीन बसाकर बैल तो खरीद लिए थे पर गाड़ी मँगानी थी। शाम को जब वे **मियाजान** से गाड़ी माँगकर ले आते हैं, तब पूरे आँगन में उत्सव छा जाता है।\n- **गाँव की स्त्रियाँ:** **जंगी की पतोहू** (चंचल व व्यंग्य करने वाली) और **मखनी फुआ** (बुजुर्ग पड़ोसिन) — जिन्हें अंत में बिरजू की माँ स्वयं आवाज देकर अपनी बैलगाड़ी में बैठा लेती है।",
    "concept_md_en": "### Author Profile: Phanishwar Nath Renu\n- **Birth & Death:** Born 4 March 1921 in **Aurahi Hingna**, Araria (then Purnia, Bihar); died 11 April 1977 in Patna.\n- **Literary Stature:** Pioneer of Hindi **regionalist fiction (Aanchalik Sahitya)**; participant in the 1942 Quit India Movement and Nepal’s 1950 democratic struggle.\n- **Major Works:** Novels *Maila Aanchal*, *Parti Parikatha*; story collection *Thumri* (containing *Lal Paan ki Begum* and *Teesri Kasam*).\n\n### Key Characters & Plot Turning Point\n- **Birju’s Mother:** Proud, hardworking, fiery yet deeply generous. Mockingly called **Lal Paan ki Begum** (Queen of Hearts) by Jangi’s daughter-in-law, she proves truly royal in spirit by inviting her very critics onto her bullock cart.\n- **Birju & Champiya:** Playful seven-year-old Birju (craving roasted sweet potato) and his sensible elder sister Champiya.\n- **Birju’s Father:** Honest farmer who brings home a borrowed bullock cart at dusk, turning domestic gloom into a village celebration.",
    "exam_tip_hi": "BSEB में **रेणु जी का जन्म-गाँव (औराही हिंगना)**, **नाच का स्थान (बलरामपुर)**, **लाल पान की बेगम का संग्रह (ठुमरी)** और **बिरजू की बहन (चंपिया)** — ये चार बिंदु अत्यंत महत्वपूर्ण हैं।",
    "exam_tip_en": "Remember four key BSEB facts: Renu’s birthplace (**Aurahi Hingna**), dance venue (**Balrampur**), collection (**Thumri**), and Birju’s sister (**Champiya**).",
    "glossary_terms": [
      {
        "term_hi": "आंचलिक कथा",
        "term_en": "Regional Fiction",
        "pronunciation_hi": "आं-च-लिक क-था",
        "definition_hi": "किसी विशेष अंचल (जैसे पूर्णिया-मिथिला) की बोली, लोकगीत, प्रकृति और जीवन को जीवंत करने वाली कहानी।",
        "definition_en": "Fiction vividly portraying a specific region’s dialect, songs, and rural society."
      },
      {
        "term_hi": "टप्पर",
        "term_en": "Cart Canopy",
        "pronunciation_hi": "टप्-पर",
        "definition_hi": "बैलगाड़ी के ऊपर धूप-ओस से बचाव के लिए बना बाँस-फूस का छप्पर।",
        "definition_en": "Woven bamboo-and-thatch canopy over a bullock cart."
      }
    ],
    "quick_check": {
      "q_hi": "बिरजू की माँ और उसका परिवार कहाँ का नाच देखने जाने की तैयारी कर रहा था?",
      "q_en": "Where was Birju’s family preparing to go to watch the traditional dance?",
      "answer_hi": "**बलरामपुर** का नाच देखने।",
      "answer_en": "To watch the dance at **Balrampur**."
    }
  },
  {
    "id": "hin9-2-sec3",
    "order": 3,
    "heading_hi": "3. शीर्षक \"लाल पान की बेगम\" की सार्थकता एवं ग्रामीण नारी-मनोविज्ञान",
    "heading_en": "3. Significance of the Title \"Lal Paan ki Begum\" & Rural Female Psychology",
    "analogy_hi": "ताश की गड्डी में \"लाल पान की बेगम\" (Queen of Hearts) रंग, सौंदर्य और प्रेम की रानी मानी जाती है। पहले यह नाम बिरजू की माँ पर ताने की तरह उछाला जाता है, पर कहानी के अंत में उसका बड़ा दिल और आत्मसम्मान इस नाम को सचमुच सार्थक कर देता है!",
    "analogy_en": "In a deck of cards, the Queen of Hearts symbolizes beauty, warmth, and grace. First hurled at Birju’s mother as a taunt, her magnanimous heart and self-respect make the title genuinely come alive by the end!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिरजू की माँ के व्यक्तित्व के चार जीवंत आयाम",
      "title_en": "Four Vibrant Dimensions of Birju’s Mother’s Character",
      "caption_hi": "कठोर ऊपर से, कोमल भीतर से — रेणु की कालजयी ग्रामीण नायिका",
      "caption_en": "Fiery outside, tender inside — Renu’s timeless rural heroine",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "circle",
          "cx": 320,
          "cy": 125,
          "r": 58,
          "fill": "#B91C1C",
          "stroke": "#7F1D1D",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "बिरजू की माँ",
          "text_en": "Birju’s Mother",
          "fill": "#FFFFFF",
          "fontSize": 15,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 140,
          "text_hi": "लाल पान की बेगम",
          "text_en": "Queen of Hearts",
          "fill": "#FEE2E2",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 24,
          "width": 195,
          "height": 70,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 121,
          "y": 50,
          "text_hi": "1. स्वाभिमानी नारी",
          "text_en": "1. Self-Respecting Woman",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 121,
          "y": 74,
          "text_hi": "दूसरों के तानों के सामने झुकती नहीं",
          "text_en": "Refuses to bow to taunts",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 421,
          "y": 24,
          "width": 195,
          "height": 70,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 518,
          "y": 50,
          "text_hi": "2. ममतामयी जननी",
          "text_en": "2. Loving Mother",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 518,
          "y": 74,
          "text_hi": "बिरजू व चंपिया की हर खुशी का ध्यान",
          "text_en": "Cares deeply for Birju & Champiya",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 156,
          "width": 195,
          "height": 70,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 121,
          "y": 182,
          "text_hi": "3. कर्मठ गृहस्थिन",
          "text_en": "3. Hardworking Homemaker",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 121,
          "y": 206,
          "text_hi": "खेत-घर संभालकर नया जीवन रचती है",
          "text_en": "Builds new prosperity with toil",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 421,
          "y": 156,
          "width": 195,
          "height": 70,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#6D28D9",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 518,
          "y": 182,
          "text_hi": "4. उदार पड़ोसिन",
          "text_en": "4. Magnanimous Neighbour",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 518,
          "y": 206,
          "text_hi": "जंगी की पतोहू व मखनी फुआ को संग लिया",
          "text_en": "Invites even her critics aboard",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 219,
          "y1": 68,
          "x2": 268,
          "y2": 100,
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 421,
          "y1": 68,
          "x2": 372,
          "y2": 100,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 219,
          "y1": 182,
          "x2": 268,
          "y2": 150,
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 421,
          "y1": 182,
          "x2": 372,
          "y2": 150,
          "stroke": "#6D28D9",
          "strokeWidth": 2
        }
      ]
    },
    "concept_md_hi": "### शीर्षक की सार्थकता (परीक्षा का सर्वाधिक लोकप्रिय दीर्घ प्रश्न)\n1. **व्यंग्य से सम्मान तक की यात्रा:** जंगी की पतोहू ईर्ष्यावश बिरजू की माँ को \"लाल पान की बेगम\" कहकर चिढ़ाती है क्योंकि बिरजू की माँ के पास नई ज़मीन और लाल साड़ी है। परंतु जब बैलगाड़ी आँगन में आती है, तब वह स्वयं मखनी फुआ, सुनरी की माँ और जंगी की पतोहू को बुलाकर गाड़ी में बैठाती है।\n2. **ग्रामीण लोक-संस्कृति की झलक:** कहानी में **धान की गंध**, **शकरकंद**, **डिबिया की रोशनी**, **मीठी रोटी**, **अंगिका-मैथिली मिश्रित संवाद** और बैलगाड़ी पर गूँजते **लोकगीत** बिहार के गाँव को आँखों के सामने जीवंत कर देते हैं।\n3. **मनोवैज्ञानिक गहराई:** रेणु दिखाते हैं कि अभाव और प्रतीक्षा मनुष्य को अस्थायी रूप से चिड़चिड़ा बना देते हैं, किंतु सम्मान व सुख मिलते ही ग्रामीण हृदय फिर से प्रेम और उदारता से भर उठता है।",
    "concept_md_en": "### Why the Title \"Lal Paan ki Begum\" Succeeds\n1. **From Taunt to Tribute:** Neighbours mock Birju’s mother as \"Queen of Hearts\" out of jealousy, yet when her cart arrives, she rises above petty bitterness and invites everyone aboard.\n2. **Sensory Rural Realism:** Fragrance of fresh paddy, roasted sweet potatoes, oil lamps, sweet rotis, local dialect, and chorus folk songs bring Purnia’s countryside vividly to life.\n3. **Psychological Depth:** Renu shows that scarcity and delay breed brief irritability, while dignity immediately restores generosity and community warmth.",
    "exam_tip_hi": "जब बिरजू की माँ का चरित्र-चित्रण (5 अंक) लिखें, तो उसके **अंतिम उदार व्यवहार** (जंगी की पतोहू और मखनी फुआ को गाड़ी में बुलाना) को अवश्य रेखांकित करें।",
    "exam_tip_en": "In any 5-mark character sketch of Birju’s mother, highlight her **final act of generosity** in inviting her critics onto the cart.",
    "glossary_terms": [
      {
        "term_hi": "मीठी रोटी",
        "term_en": "Sweet Flatbread",
        "pronunciation_hi": "मी-ठी रो-टी",
        "definition_hi": "गुड़ या चीनी के साथ बनाई गई पारंपरिक ग्रामीण रोटी जिसे बिरजू की माँ ने नाच के लिए पकाया था।",
        "definition_en": "Traditional jaggery flatbread prepared by Birju’s mother for the outing."
      },
      {
        "term_hi": "कोइरी टोला",
        "term_en": "Village Hamlet",
        "pronunciation_hi": "को-इ-री टो-ला",
        "definition_hi": "बिहार के गाँवों का पारंपरिक आवासीय मोहल्ला जिसका उल्लेख कहानी के परिवेश में है।",
        "definition_en": "Traditional village neighbourhood referenced in Renu’s rural setting."
      }
    ],
    "quick_check": {
      "q_hi": "बिरजू की माँ को व्यंग्य से \"लाल पान की बेगम\" किसने कहा था?",
      "q_en": "Who sarcastically called Birju’s mother \"Lal Paan ki Begum\"?",
      "answer_hi": "**जंगी की पतोहू** ने (जिसे बाद में बिरजू की माँ ने बड़े मन से अपनी बैलगाड़ी में बैठाया)।",
      "answer_en": "**Jangi’s daughter-in-law** (whom Birju’s mother later warmly invited onto the cart)."
    }
  },
  {
    "id": "hin9-2-sec4",
    "order": 4,
    "heading_hi": "4. बिहार के दोनों सपूत — पूर्णिया-अररिया की साहित्यिक धारा का संगम",
    "heading_en": "4. Two Sons of Koshi-Purnia — Convergence of Rural Literary Heritage",
    "analogy_hi": "कितना सुंदर संयोग है कि *ग्रामगीत का मर्म* में **लक्ष्मीनारायण सुधांशु** ग्रामीण लोकगीतों का सिद्धांत समझाते हैं, और अगले ही पाठ *लाल पान की बेगम* में **फणीश्वरनाथ रेणु** बैलगाड़ी पर बैठी गाँव की स्त्रियों के मुँह से वही जीवंत लोकगीत गवाते हैं!",
    "analogy_en": "What a remarkable pairing: **Lakshminarayan Sudhanshu** explains the philosophy of folk songs in Ch 3, and **Phanishwar Nath Renu** makes village women sing those very folk songs aboard the bullock cart in Ch 4!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "पूर्णिया-अररिया की साहित्यिक परंपरा के प्रमुख मील के पत्थर",
      "title_en": "Literary Milestones of the Purnia-Araria Tradition",
      "events": [
        {
          "year": "18 जनवरी 1907",
          "title_hi": "लक्ष्मीनारायण सुधांशु का जन्म",
          "title_en": "Birth of Lakshminarayan Sudhanshu",
          "detail_hi": "रूपसपुर (पूर्णिया) में जन्म; हिंदी आलोचना और लोक-साहित्य के स्तंभ।",
          "detail_en": "Born in Rupaspur, Purnia; pillar of Hindi criticism and folk studies.",
          "highlight": true
        },
        {
          "year": "4 मार्च 1921",
          "title_hi": "फणीश्वरनाथ रेणु का जन्म",
          "title_en": "Birth of Phanishwar Nath Renu",
          "detail_hi": "औराही हिंगना (अररिया) में जन्म; भारतीय आंचलिक उपन्यास के जनक।",
          "detail_en": "Born in Aurahi Hingna, Araria; pioneer of Indian regionalist fiction.",
          "highlight": true
        },
        {
          "year": "1954 ई.",
          "title_hi": "मैला आँचल का प्रकाशन",
          "title_en": "Publication of Maila Aanchal",
          "detail_hi": "पूर्णिया के मेरीगंज गाँव पर आधारित अमर आंचलिक उपन्यास।",
          "detail_en": "Landmark regional novel set in Maryganj, Purnia."
        },
        {
          "year": "1959 ई.",
          "title_hi": "ठुमरी कहानी-संग्रह का प्रकाशन",
          "title_en": "Publication of Thumri Collection",
          "detail_hi": "लाल पान की बेगम और तीसरी कसम जैसी कालजयी कहानियों का संग्रह।",
          "detail_en": "Celebrated collection featuring Lal Paan ki Begum and Teesri Kasam.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### लोकजीवन के दो पूरक दृष्टिकोण\n- **सैद्धांतिक दृष्टि (सुधांशु):** ग्रामगीत में बनावट नहीं होती; उसमें प्रेम, विरह, संस्कार और श्रम की सच्ची धड़कन है। यदि आधुनिक साहित्य को जीवंत रहना है तो उसे लोकजीवन की जड़ों से जुड़े रहना होगा।\n- **सृजनात्मक दृष्टि (रेणु):** *लाल पान की बेगम* में जब बिरजू की माँ, मखनी फुआ और जंगी की पतोहू गाड़ी में बैठकर **समदाउन** और ग्रामीण गीत गाती हैं, तब सुधांशु जी का सिद्धांत जीवंत दृश्य बन जाता है।\n- **परीक्षा-उपयोगी संबंध:** दोनों पाठों में **स्त्री-मन की संवेदना** और **ग्रामीण लोकगीत की एकता-शक्ति** साझा केंद्र हैं।",
    "concept_md_en": "### Two Complementary Perspectives on Rural Life\n- **Theoretical Lens (Sudhanshu):** Folk songs breathe genuine love, separation, ritual, and toil; modern literature stays alive only by staying rooted in folk life.\n- **Creative Lens (Renu):** When village women burst into folk melodies on the cart to Balrampur, Sudhanshu’s theory transforms into living cinema.\n- **Exam Link:** Both texts center on **women’s emotional resilience** and the **unifying power of folk culture**.",
    "exam_tip_hi": "याद रखें: **लक्ष्मीनारायण सुधांशु** (पूर्णिया) और **फणीश्वरनाथ रेणु** (अररिया, पूर्व पूर्णिया) — दोनों बिहार के कोसी-सीमांचल अंचल की महान विभूतियाँ हैं।",
    "exam_tip_en": "Remember: Both **Sudhanshu** (Purnia) and **Renu** (Araria, erstwhile Purnia) belong to Bihar’s Koshi-Seemanchal region.",
    "glossary_terms": [
      {
        "term_hi": "समदाउन",
        "term_en": "Bidai / Parting Folk Song",
        "pronunciation_hi": "सम-दा-उन",
        "definition_hi": "मिथिला व पूर्णिया अंचल में विदाई या भावुक अवसरों पर गाया जाने वाला करुण लोकगीत।",
        "definition_en": "Poignant farewell folk song sung across Mithila and Purnia."
      },
      {
        "term_hi": "कोसी-सीमांचल",
        "term_en": "Koshi-Seemanchal Region",
        "pronunciation_hi": "को-सी सी-मां-चल",
        "definition_hi": "पूर्वोत्तर बिहार का सांस्कृतिक अंचल जिसमें पूर्णिया और अररिया शामिल हैं।",
        "definition_en": "Northeastern Bihar cultural belt encompassing Purnia and Araria."
      }
    ],
    "quick_check": {
      "q_hi": "फणीश्वरनाथ रेणु की कहानी \"लाल पान की बेगम\" किस कहानी-संग्रह में संकलित है?",
      "q_en": "In which story collection is Renu’s \"Lal Paan ki Begum\" included?",
      "answer_hi": "**ठुमरी** कहानी-संग्रह में।",
      "answer_en": "In the collection **Thumri**."
    }
  },
  {
    "id": "hin9-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "इन दोनों पाठों के पाठ्यपुस्तक अभ्यास प्रश्न लगभग हर वर्ष विद्यालयी एवं वार्षिक परीक्षा में पूछे जाते हैं। नीचे सभी प्रमुख प्रश्नों के बिंदुवार मॉडल उत्तर संकलित हैं।",
    "analogy_en": "Textbook back-exercises from Chapters 3 and 4 appear almost every year in annual exams. Here are crisp point-wise solutions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 3 व 4 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 3 & 4 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 3 · प्र.1: ग्रामगीत का मर्म क्या है?",
            "ग्रामगीत मानव-हृदय के सहज, निश्छल और प्राकृतिक उद्गार हैं जिनमें श्रम, प्रेम, करुणा और लोक-संस्कृति की सजीव अभिव्यक्ति होती है।",
            "Folk songs are spontaneous, heartfelt outpourings capturing labour, love, sorrow, and rural culture."
          ],
          "cells_en": [
            "Ch 3 · Q1: What is the essence of Gramgeet?",
            "ग्रामगीत मानव-हृदय के सहज, निश्छल और प्राकृतिक उद्गार हैं।",
            "Spontaneous, heartfelt voices of rural labour, love, sorrow, and culture."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र.2: ग्रामगीत की प्रकृति कैसी होती है?",
            "ग्रामगीत स्त्रैण (कोमल), सामूहिक, संगीतमय और आडंबर-रहित होते हैं; वे हृदय की सीधी भाषा बोलते हैं।",
            "Folk songs are tender, collective, musical, and free of artificial ornament."
          ],
          "cells_en": [
            "Ch 3 · Q2: What is the nature of folk songs?",
            "ग्रामगीत कोमल, सामूहिक, संगीतमय और बनावट से मुक्त होते हैं।",
            "Tender, collective, musical, and free of artificiality."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 · प्र.3: ग्रामगीत और कलागीत में मुख्य अंतर क्या है?",
            "ग्रामगीत अनाम, सामूहिक और सहज अनुभूति प्रधान हैं; कलागीत व्यक्ति-रचित और छंद-अलंकार के नियमों में बँधे होते हैं।",
            "Folk songs are collective and spontaneous; art songs are individual and bound by formal metre."
          ],
          "cells_en": [
            "Ch 3 · Q3: Key difference between folk and art songs?",
            "ग्रामगीत सामूहिक व सहज; कलागीत व्यक्तिगत व नियमबद्ध।",
            "Folk songs are collective and natural; art songs are individual and rule-bound."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.1: बिरजू की माँ आँगन में क्यों झुँझला रही थी?",
            "बलरामपुर के नाच का समय होने पर भी बिरजू के बप्पा बैलगाड़ी लेकर नहीं लौटे थे और पड़ोसिनें ताने मार रही थीं।",
            "Dusk fell without the bullock cart for Balrampur’s dance while neighbours taunted her."
          ],
          "cells_en": [
            "Ch 4 · Q1: Why was Birju’s mother irritated in the courtyard?",
            "बैलगाड़ी में देरी और पड़ोसिनों के तानों के कारण वह झुँझला रही थी।",
            "Delay of the bullock cart and neighbours’ taunts upset her."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.2: बिरजू के बप्पा गाड़ी लेकर आए तो घर का माहौल कैसा बदला?",
            "सारी खीज व निराशा तुरंत उल्लास में बदल गई; चंपिया-बिरजू खुश हो उठे और बिरजू की माँ ने पड़ोसिनों को भी साथ बुला लिया।",
            "Gloom turned instantly into joy; the children cheered and she invited her neighbours along."
          ],
          "cells_en": [
            "Ch 4 · Q2: How did the mood change when the cart arrived?",
            "निराशा तुरंत उल्लास और उदारता में बदल गई।",
            "Gloom turned into joy and generous community spirit."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 · प्र.3: चंपिया का स्वभाव कैसा था?",
            "चंपिया समझदार, आज्ञाकारी और माँ के दुख-सुख को समझने वाली संवेदनशील ग्रामीण बालिका थी।",
            "Champiya was sensible, obedient, and deeply empathetic toward her mother."
          ],
          "cells_en": [
            "Ch 4 · Q3: Describe Champiya’s character.",
            "समझदार, आज्ञाकारी और माँ का हाथ बँटाने वाली संवेदनशील बालिका।",
            "Sensible, obedient, and deeply supportive rural girl."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या\n1. **\"ग्रामगीत प्रकृति के उद्गार हैं; इनमें बनावट नहीं, हृदय की सच्चाई है।\"** (*ग्रामगीत का मर्म*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 3 *ग्रामगीत का मर्म* (लक्ष्मीनारायण सुधांशु)।\n   - **व्याख्या:** जिस प्रकार झरने का जल स्वतः बहता है, उसी प्रकार लोकगीत ग्रामीण जनों के सुख-दुख से स्वतः प्रवाहित होते हैं। इनमें पांडित्य-प्रदर्शन नहीं बल्कि सीधी मानवीय संवेदना होती है।\n2. **\"हाँ, लाल पान की बेगम! बिरजू की माँ ने मन-ही-मन मुस्कुराकर सोचा।\"** (*लाल पान की बेगम*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 4 *लाल पान की बेगम* (फणीश्वरनाथ रेणु)।\n   - **व्याख्या:** जब बैलगाड़ी में बैठकर बिरजू की माँ पड़ोसिनों के साथ हँसती-गाती बलरामपुर की ओर चली, तब व्यंग्य के रूप में मिला यह संबोधन उसके लिए स्वाभिमान और आनंद का प्रतीक बन गया।",
    "concept_md_en": "### Key Contextual Explanations\n1. **\"Folk songs are spontaneous expressions of nature\"** (*Gramgeet ka Marm*): Like a mountain stream flowing naturally, folk songs flow without scholarly artifice directly from rural joy and sorrow.\n2. **\"Yes, the Queen of Hearts!\"** (*Lal Paan ki Begum*): Seated proudly in the cart with her smiling neighbours, Birju’s mother reclaims the taunt as a badge of dignity and big-heartedness.",
    "exam_tip_hi": "कहानी के उत्तर में **बिरजू, चंपिया, जंगी की पतोहू और मखनी फुआ** जैसे पात्रों का नाम सही संदर्भ में लिखने से उत्तर अत्यंत प्रामाणिक दिखता है।",
    "exam_tip_en": "Citing exact character names (**Birju, Champiya, Jangi’s daughter-in-law, Makhani Fua**) makes subjective answers stand out.",
    "glossary_terms": [
      {
        "term_hi": "सप्रसंग व्याख्या",
        "term_en": "Contextual Explanation",
        "pronunciation_hi": "स-प्र-संग व्‍याख्‍या",
        "definition_hi": "किसी उद्धृत पंक्ति के पाठ, लेखक, प्रसंग और गहरे भावार्थ का व्यवस्थित स्पष्टीकरण।",
        "definition_en": "Structured explanation giving text, author, context, and deeper meaning."
      },
      {
        "term_hi": "पांडित्य-प्रदर्शन",
        "term_en": "Display of Pedantry",
        "pronunciation_hi": "पां-दित्-य प्र-दर-शन",
        "definition_hi": "कठिन शब्दों या नियमों के द्वारा केवल विद्वत्ता दिखाने की प्रवृत्ति।",
        "definition_en": "Showing off heavy scholarship instead of natural emotion."
      }
    ],
    "quick_check": {
      "q_hi": "बिरजू की माँ ने नाच देखने जाने के लिए कौन-सा पकवान बनाया था?",
      "q_en": "What dish did Birju’s mother prepare for the outing to the dance?",
      "answer_hi": "**मीठी रोटी** और भुना हुआ **शकरकंद** (बिरजू को शकरकंद बहुत प्रिय था)।",
      "answer_en": "**Sweet rotis** and roasted **sweet potatoes** (Birju’s favourite)."
    }
  },
  {
    "id": "hin9-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "इन दो पाठों से हर वर्ष OMR और 2M/5M खंड में सीधे प्रश्न आते हैं। नीचे सर्वाधिक संभावित प्रश्नों का सटीक संकलन दिया गया है।",
    "analogy_en": "These two chapters reliably contribute OMR and 2M/5M questions every year. Revise this high-yield question bank carefully.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 3–4)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 3–4)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "ग्रामगीत का मर्म निबंध के लेखक कौन हैं?",
            "लक्ष्मीनारायण सुधांशु।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote Gramgeet ka Marm?",
            "Lakshminarayan Sudhanshu."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "लक्ष्मीनारायण सुधांशु का जन्म बिहार के किस जिले में हुआ?",
            "पूर्णिया (रूपसपुर गाँव, 1907)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "In which Bihar district was Sudhanshu born?",
            "Purnia (Rupaspur, 1907)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "फणीश्वरनाथ रेणु का प्रसिद्ध आंचलिक उपन्यास कौन-सा है?",
            "मैला आँचल।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which is Renu’s most famous regional novel?",
            "Maila Aanchal."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "लाल पान की बेगम कहानी में नाच कहाँ होने वाला था?",
            "बलरामपुर में।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Where was the dance scheduled in Lal Paan ki Begum?",
            "In Balrampur."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "ग्रामगीतों में स्त्रियों की क्या भूमिका है?",
            "संस्कार, पर्व, श्रम और विरह के अधिकांश ग्रामगीत स्त्रियों के कोमल हृदय से जन्मे व सुरक्षित रहे हैं।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "What is women’s role in folk songs?",
            "Women’s tender hearts created and preserved ritual, festival, work, and longing folk songs."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "बिरजू की माँ का चरित्र-चित्रण करें या ग्रामगीत व कलागीत का अंतर स्पष्ट करें।",
            "स्वाभिमान, ममता, कर्मठता व उदारता / सहज सामूहिक ग्रामगीत बनाम नियमबद्ध कलागीत।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Character sketch of Birju’s mother OR Folk vs. Art song.",
            "Pride, maternal love, toil & generosity / spontaneous collective folk vs. formal art song."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *सुधांशु जी ने ग्रामगीत को कलागीत से अधिक मर्मस्पर्शी क्यों माना है?*\n   - **मॉडल उत्तर:** ग्रामगीत में किसी बनावटी नियम या पांडित्य का बोझ नहीं होता। वे ग्रामीण जीवन के सीधे सुख-दुख, प्रेम, विरह और श्रम से फूटते हैं, इसलिए वे सीधे श्रोता के हृदय को छू लेते हैं।\n2. **प्रश्न:** *बिरजू की माँ ने अंत में मखनी फुआ और जंगी की पतोहू को गाड़ी में क्यों बुलाया?*\n   - **मॉडल उत्तर:** बैलगाड़ी आते ही बिरजू की माँ का सारा क्रोध शांत हो गया। अपने उदार, स्नेही और मिलनसार ग्रामीण स्वभाव के कारण उसने पुराने ताने भुलाकर पड़ोस की सभी स्त्रियों को सम्मानपूर्वक अपनी गाड़ी में बैठा लिया।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Why does Sudhanshu consider folk songs more touching than art songs?* **Ans:** Free of rigid artificial rules, folk songs spring straight from everyday joy, sorrow, and labour, touching the listener’s heart immediately.\n2. **Q:** *Why did Birju’s mother invite Makhani Fua and Jangi’s daughter-in-law onto her cart?* **Ans:** Once the cart arrived, her momentary frustration melted away, and her naturally warm, generous rural spirit moved her to share her joy with every neighbour.",
    "exam_tip_hi": "रेणु जी का पूरा नाम शुद्ध लिखें — **फणीश्वरनाथ रेणु** (न कि \"फनिश्वर\" या \"रैनू\")। शुद्ध वर्तनी से बोर्ड कॉपी का प्रभाव बढ़ता है।",
    "exam_tip_en": "Spell **फणीश्वरनाथ रेणु** and **लक्ष्मीनारायण सुधांशु** accurately in Devanagari for clean presentation marks.",
    "glossary_terms": [
      {
        "term_hi": "सहानुभूति",
        "term_en": "Empathy / Compassion",
        "pronunciation_hi": "स-हा-नु-भू-ति",
        "definition_hi": "दूसरों के सुख-दुख को अपने हृदय से अनुभव करने की क्षमता।",
        "definition_en": "Capacity to share and feel another person’s joy or sorrow."
      },
      {
        "term_hi": "विरह",
        "term_en": "Longing in Separation",
        "pronunciation_hi": "वि-रह",
        "definition_hi": "प्रियजन से दूर रहने की मार्मिक पीड़ा जो अनेक ग्रामगीतों का मूल भाव है।",
        "definition_en": "Poignant ache of separation, central to many folk songs."
      }
    ],
    "quick_check": {
      "q_hi": "लक्ष्मीनारायण सुधांशु बिहार के किस संवैधानिक पद पर आसीन रहे थे?",
      "q_en": "Which constitutional office in Bihar did Lakshminarayan Sudhanshu hold?",
      "answer_hi": "वे **बिहार विधानसभा के अध्यक्ष** रहे थे।",
      "answer_en": "He served as **Speaker of the Bihar Legislative Assembly**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "ग्रामगीत का मर्म",
      "fact_hi": "लेखक: लक्ष्मीनारायण सुधांशु (जन्म: 18 जनवरी 1907, रूपसपुर, पूर्णिया) · विधा: निबंध · \"ग्रामगीत प्रकृति के उद्गार हैं\"।",
      "fact_en": "Author: Lakshminarayan Sudhanshu (b. 1907, Rupaspur, Purnia) · Genre: Essay · Folk songs as voice of nature."
    },
    {
      "tag": "लाल पान की बेगम",
      "fact_hi": "लेखक: फणीश्वरनाथ रेणु (जन्म: 4 मार्च 1921, औराही हिंगना, अररिया) · संग्रह: ठुमरी · विधा: आंचलिक कहानी।",
      "fact_en": "Author: Phanishwar Nath Renu (b. 1921, Aurahi Hingna, Araria) · Collection: Thumri · Regional story."
    },
    {
      "tag": "प्रमुख पात्र व स्थल",
      "fact_hi": "बिरजू की माँ, बिरजू, चंपिया, जंगी की पतोहू, मखनी फुआ · नाच का स्थल: बलरामपुर।",
      "fact_en": "Birju’s mother, Birju, Champiya, Jangi’s daughter-in-law, Makhani Fua · Dance venue: Balrampur."
    },
    {
      "tag": "प्रमुख लोकगीत रूप",
      "fact_hi": "सोहर (जन्म), जँतसार (चक्की), रोपनी (खेती), कजरी व बारहमासा (ऋतु), समदाउन (विदाई)।",
      "fact_en": "Sohar (birth), Jantsar (mill), Ropani (farming), Kajri (season), Samdaun (farewell)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र ग्रामगीत का मर्म के लेखक को आचार्य रामचंद्र शुक्ल लिख देते हैं।",
      "mistake_en": "Confusing Sudhanshu with Acharya Ramchandra Shukla.",
      "fix_hi": "गोधूलि भाग-1 में *ग्रामगीत का मर्म* के लेखक **लक्ष्मीनारायण सुधांशु** हैं।",
      "fix_en": "The authentic author of *Gramgeet ka Marm* in Godhuli-1 is **Lakshminarayan Sudhanshu**."
    },
    {
      "mistake_hi": "बिरजू की बहन चंपिया और जंगी की पतोहू की भूमिका मिला देना।",
      "mistake_en": "Mixing up Champiya and Jangi’s daughter-in-law.",
      "fix_hi": "चंपिया = बिरजू की बड़ी बहन; जंगी की पतोहू = पड़ोस की स्त्री जिसने \"लाल पान की बेगम\" कहा।",
      "fix_en": "Champiya = Birju’s sister; Jangi’s daughter-in-law = the teasing neighbour."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ग्रामगीत और कलागीत में अंतर",
      "topic_en": "Difference between Folk Song and Art Song",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बिरजू की माँ का चरित्र-चित्रण व शीर्षक की सार्थकता",
      "topic_en": "Character sketch of Birju’s mother & title justification",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch2',
  2,
  'छात्र ग्रामगीत व कलागीत के अंतर को बिहार के लोकगीतों के उदाहरण से समझ सकेंगे तथा रेणु की कहानी में ग्रामीण नारी के स्वाभिमान व उदारता का विश्लेषण कर सकेंगे।',
  'Students will distinguish folk songs from art songs using Bihar examples and analyze rural female dignity and generosity in Renu’s story.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "ग्रामगीत का मर्म — लोकगीत गायन से प्रवेश व कलागीत तुलना",
    "phase_en": "Gramgeet ka Marm — Folk Song Entry & Art Song Comparison",
    "teacher_action_hi": "किसी परिचित बिहार लोकगीत (सोहर या छठ गीत) की दो पंक्तियों से कक्षा आरंभ करें। ब्लैकबोर्ड पर ग्रामगीत बनाम कलागीत की तालिका बनाकर सुधांशु जी का जीवन-परिचय समझाएँ।",
    "teacher_action_en": "Open with two lines of a familiar Bihar folk song. Draw the Gramgeet vs. Kalageet table on the board and introduce Sudhanshu.",
    "student_check_hi": "छात्रों से अपने घर में गाए जाने वाले दो संस्कार या श्रम गीतों के नाम पूछें।",
    "student_check_en": "Ask students to name two ritual or work folk songs sung in their families."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "लाल पान की बेगम — संवादात्मक पठन व चरित्र-चित्रण अभ्यास",
    "phase_en": "Lal Paan ki Begum — Dramatic Reading & Character Sketch Practice",
    "teacher_action_hi": "बिरजू की माँ, चंपिया और जंगी की पतोहू के संवादों को भावपूर्ण स्वर में पढ़वाएँ। शीर्षक \"लाल पान की बेगम\" की सार्थकता पर 5-अंकीय रूपरेखा लिखवाएँ।",
    "teacher_action_en": "Conduct expressive reading of dialogues among Birju’s mother, Champiya, and neighbours; outline a 5-mark answer on the title.",
    "student_check_hi": "दो छात्रों से पूछें कि गाड़ी आते ही बिरजू की माँ का व्यवहार क्यों बदल गया?",
    "student_check_en": "Ask two students why Birju’s mother’s attitude transformed the moment the cart arrived."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 2 (पाठ 3 व 4)",
    "heading_en": "Blackboard Master Box — Prose Unit 2 (Ch 3 & 4)",
    "points_hi": [
      "ग्रामगीत का मर्म: लक्ष्मीनारायण सुधांशु (पूर्णिया, 1907) · ग्रामगीत = प्रकृति के सहज उद्गार",
      "ग्रामगीत (सामूहिक, अनाम, भाव-प्रधान) बनाम कलागीत (व्यक्तिगत, छंद-अलंकार प्रधान)",
      "लाल पान की बेगम: फणीश्वरनाथ रेणु (औराही हिंगना, अररिया, 1921) · संग्रह: ठुमरी",
      "पात्र: बिरजू की माँ, चंपिया, बिरजू, मखनी फुआ, जंगी की पतोहू · स्थल: बलरामपुर का नाच"
    ],
    "points_en": [
      "Gramgeet ka Marm: Lakshminarayan Sudhanshu (Purnia, 1907) · Folk songs = natural outpourings",
      "Gramgeet (collective, spontaneous) vs. Kalageet (individual, formal metre)",
      "Lal Paan ki Begum: Phanishwar Nath Renu (Aurahi Hingna, Araria, 1921) · Collection: Thumri",
      "Characters: Birju’s mother, Champiya, Birju, Makhani Fua, Jangi’s bahu · Venue: Balrampur"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "अपना लोकगीत पहचानो — 5-मिनट सांस्कृतिक चक्र",
    "title_en": "Name Your Folk Song — 5-Min Cultural Circle",
    "materials_hi": "चॉक व ब्लैकबोर्ड (4 श्रेणियाँ: संस्कार, पर्व, श्रम, ऋतु)",
    "materials_en": "Chalkboard with 4 categories: Ritual, Festival, Work, Season",
    "steps_hi": "चार समूह बनाएँ; प्रत्येक समूह अपनी श्रेणी के 2–2 बिहार लोकगीत (जैसे सोहर, छठ, रोपनी, कजरी) बताए और उसका भाव एक वाक्य में समझाए।",
    "steps_en": "Form four groups; each group lists two Bihar folk songs in its category and explains their emotion in one sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "ग्रामगीत और कलागीत के 4 अंतर तथा लाल पान की बेगम के 5 पात्रों के नाम कॉपी में लिखें।",
    "task_en": "Write 4 differences between folk and art songs plus 5 characters from Lal Paan ki Begum."
  },
  {
    "level": "BOARD",
    "task_hi": "बिरजू की माँ आँगन में क्यों झुँझला रही थी और बाद में खुश कैसे हुई? 2-अंकीय उत्तर लिखें।",
    "task_en": "Write a 2-mark answer explaining why Birju’s mother was upset and how she cheered up."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"लाल पान की बेगम शीर्षक की सार्थकता\" पर 150 शब्दों में 5-अंकीय मॉडल उत्तर तैयार करें।",
    "task_en": "Write a 150-word 5-mark answer justifying the title \"Lal Paan ki Begum.\""
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि बिरजू की माँ झगड़ालू और ईर्ष्यालु स्त्री थी।",
    "misconception_en": "Students think Birju’s mother was quarrelsome and jealous.",
    "correction_hi": "बताएँ कि उसकी खीज केवल विलंब और तानों की तात्कालिक प्रतिक्रिया थी; वास्तव में वह स्वाभिमानी, ममतामयी और सबको साथ लेकर चलने वाली उदार नारी थी।",
    "correction_en": "Clarify that her irritation was brief; at heart she was dignified, affectionate, and deeply generous."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि ग्रामगीत में कोई साहित्यिक मूल्य नहीं होता।",
    "misconception_en": "Students assume folk songs lack literary value.",
    "correction_hi": "सुधांशु जी के अनुसार ग्रामगीत ही कलागीत और संपूर्ण साहित्यिक काव्य की मूल जननी हैं।",
    "correction_en": "Emphasize Sudhanshu’s thesis that folk songs are the very fountainhead of literary poetry."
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
    '10000025-0002-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'सुधांशु परिचय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'ग्रामगीत का मर्म के लेखक, जन्म-स्थान और मूल सिद्धांत को याद करें।',
    'Recall the author, birthplace, and core principle of Gramgeet ka Marm.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "ग्रामगीत का मर्म — लेखक, जन्म (स्थान/वर्ष), पद और मुख्य सिद्धांत बताएँ।",
  "front_en": "Gramgeet ka Marm — Author, birth details, public role, and central thesis.",
  "back_hi": "लेखक: लक्ष्मीनारायण सुधांशु · जन्म: 18 जनवरी 1907, रूपसपुर (पूर्णिया, बिहार) · पूर्व अध्यक्ष, बिहार विधानसभा · सिद्धांत: ग्रामगीत प्रकृति के सहज उद्गार हैं और कलागीत के जनक हैं।",
  "back_en": "Author: Lakshminarayan Sudhanshu · Born: 1907, Rupaspur (Purnia) · Former Bihar Assembly Speaker · Thesis: Folk songs are nature’s spontaneous voice and source of art poetry.",
  "pronunciation_hi": "लक्-ष्मी-ना-रा-यण सु-धां-शु · ग्राम-गीत",
  "mnemonic_hi": "ट्रिक: पूर्णिया के सुधांशु = ग्रामगीत (प्रकृति का सहज स्वर)!",
  "mnemonic_en": "Tip: Sudhanshu of Purnia = Folk song as nature’s voice!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'रेणु व पात्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'लाल पान की बेगम के रचनाकार, संग्रह और प्रमुख पात्रों को दोहराएँ।',
    'Recall the author, collection, and key characters of Lal Paan ki Begum.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "लाल पान की बेगम — लेखक, जन्म-स्थान, कहानी-संग्रह, नाच का स्थान और प्रमुख पात्र बताएँ।",
  "front_en": "Lal Paan ki Begum — Author, birthplace, collection, dance venue, and main characters.",
  "back_hi": "लेखक: फणीश्वरनाथ रेणु (औराही हिंगना, अररिया, 1921) · संग्रह: ठुमरी · स्थल: बलरामपुर का नाच · पात्र: बिरजू की माँ, चंपिया, बिरजू, मखनी फुआ, जंगी की पतोहू।",
  "back_en": "Author: Phanishwar Nath Renu (Aurahi Hingna, Araria, 1921) · Collection: Thumri · Venue: Balrampur · Characters: Birju’s mother, Champiya, Birju, Makhani Fua, Jangi’s bahu.",
  "pronunciation_hi": "फ-णीश्-वर-नाथ रे-णु · बल-राम-पुर",
  "mnemonic_hi": "ट्रिक: ठुमरी की बेगम = बलरामपुर के नाच पर बिरजू की माँ!",
  "mnemonic_en": "Tip: Queen from Thumri = Birju’s mother heading to Balrampur!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'पाठ 3–4 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match Column A with its correct counterpart in Column B:',
    NULL, NULL,
    'लेखकों की जन्मभूमि, कहानी-संग्रह और मुख्य अवधारणाएँ जोड़ें।', 'Pair birthplaces, collections, and core concepts accurately.',
    'रूपसपुर (पूर्णिया) = सुधांशु, औराही हिंगना = रेणु, ठुमरी = लाल पान की बेगम का संग्रह, जँतसार = चक्की का श्रमगीत।', 'All four pairs accurately reflect Chapters 3 and 4.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 3 व 4 के सटीक जोड़े मिलाएँ",
  "instruction_en": "Match exact pairs for Chapters 3 and 4",
  "pairs": [
    {
      "id": "h9c2-m1",
      "left_hi": "रूपसपुर (पूर्णिया)",
      "left_en": "Rupaspur (Purnia)",
      "right_hi": "लक्ष्मीनारायण सुधांशु का जन्म-स्थान",
      "right_en": "Birthplace of Lakshminarayan Sudhanshu"
    },
    {
      "id": "h9c2-m2",
      "left_hi": "औराही हिंगना (अररिया)",
      "left_en": "Aurahi Hingna (Araria)",
      "right_hi": "फणीश्वरनाथ रेणु का जन्म-स्थान",
      "right_en": "Birthplace of Phanishwar Nath Renu"
    },
    {
      "id": "h9c2-m3",
      "left_hi": "ठुमरी",
      "left_en": "Thumri",
      "right_hi": "लाल पान की बेगम का कहानी-संग्रह",
      "right_en": "Story collection containing Lal Paan ki Begum"
    },
    {
      "id": "h9c2-m4",
      "left_hi": "चंपिया",
      "left_en": "Champiya",
      "right_hi": "बिरजू की समझदार बड़ी बहन",
      "right_en": "Birju’s sensible elder sister"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'ग्रामगीत की परिभाषा वाला सटीक वाक्य क्रम में सजाएँ:',
    'Arrange the sentence defining folk songs in exact order:',
    NULL, NULL,
    '"ग्रामगीत" से शुरू कर "हैं" पर समाप्त करें।', 'Begin with "ग्रामगीत" and end with "हैं".',
    'सही वाक्य: "ग्रामगीत ग्रामीण जीवन और मानव हृदय के सहज उद्गार हैं"।', 'Correct sentence: "ग्रामगीत ग्रामीण जीवन और मानव हृदय के सहज उद्गार हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "ग्रामगीत के मर्म का मूल वाक्य जोड़ें",
  "prompt_en": "Assemble the core definition of Gramgeet",
  "grammar_formula": "कर्ता (ग्रामगीत) + संबंध पदबंध + विशेषण (सहज) + पूरक (उद्गार) + क्रिया",
  "tokens": [
    "ग्रामगीत",
    "ग्रामीण",
    "जीवन",
    "और",
    "मानव",
    "हृदय",
    "के",
    "सहज",
    "उद्गार",
    "हैं"
  ],
  "distractors": [
    "कृत्रिम",
    "कठिन"
  ],
  "correct_sentence": "ग्रामगीत ग्रामीण जीवन और मानव हृदय के सहज उद्गार हैं",
  "pronunciation_hi": "ग्राम-गीत ग्रा-मीण जी-वन और मा-नव हृ-दय के स-हज उद्-गार हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'लाल पान की बेगम के चरमोत्कर्ष का वाक्य सही क्रम में बनाएँ:',
    'Build the climax sentence of Lal Paan ki Begum in order:',
    NULL, NULL,
    '"बैलगाड़ी आते" से आरंभ करें और "बैठा लिया" पर समाप्त करें।', 'Start with "बैलगाड़ी आते" and finish with "बैठा लिया".',
    'सही वाक्य: "बैलगाड़ी आते ही बिरजू की माँ ने पड़ोसिनों को साथ बैठा लिया"।', 'Correct sentence: "बैलगाड़ी आते ही बिरजू की माँ ने पड़ोसिनों को साथ बैठा लिया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिरजू की माँ की उदारता का वाक्य बनाएँ",
  "prompt_en": "Build the sentence showing Birju’s mother’s generosity",
  "grammar_formula": "कालवाचक पदबंध + कर्ता (बिरजू की माँ ने) + कर्म (पड़ोसिनों को) + संयुक्त क्रिया",
  "tokens": [
    "बैलगाड़ी",
    "आते",
    "ही",
    "बिरजू",
    "की",
    "माँ",
    "ने",
    "पड़ोसिनों",
    "को",
    "साथ",
    "बैठा",
    "लिया"
  ],
  "distractors": [
    "भगा",
    "अकेले"
  ],
  "correct_sentence": "बैलगाड़ी आते ही बिरजू की माँ ने पड़ोसिनों को साथ बैठा लिया",
  "pronunciation_hi": "बैल-गा-ड़ी आ-ते ही बिर-जू की माँ ने प-ड़ो-सि-नों को साथ बै-ठा लि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "ग्रामगीत और कलागीत में दो प्रमुख अंतर लिखें" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "State two key differences between Gramgeet and Kalageet."',
    NULL, NULL,
    'सामूहिक-सहज अनुभूति बनाम व्यक्तिगत-नियमबद्ध शिल्प वाला उत्तर चुनें।', 'Select the response contrasting collective spontaneity with individual formal craft.',
    'ग्रामगीत अनाम, सामूहिक और सहज हृदय-भाव प्रधान होते हैं, जबकि कलागीत व्यक्तिगत कवि की छंद-अलंकार युक्त रचना होते हैं।', 'Folk songs are collective, anonymous, and emotion-led; art songs are individually authored and bound by formal poetic rules.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: ग्रामगीत बनाम कलागीत (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Folk Song vs. Art Song (2 Marks)",
  "prompt_hi": "किस उत्तर को परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "ग्रामगीत केवल पुरुष गाते हैं और कलागीत केवल शहरों के स्कूलों में गाए जाते हैं।",
      "label_en": "Folk songs are sung only by men and art songs only in city schools."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "ग्रामगीत सामूहिक, अनाम और हृदय की सहज अनुभूति पर आधारित होते हैं, जबकि कलागीत व्यक्तिगत कवि द्वारा छंद-अलंकार के नियमों से रचे जाते हैं।",
      "label_en": "Folk songs are collective, anonymous, and spontaneously heartfelt, whereas art songs are individually composed within formal rules of metre and rhetoric."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "ग्रामगीत और कलागीत में कोई अंतर नहीं होता, दोनों एक ही कविता के दो नाम हैं।",
      "label_en": "There is no difference; both are two names for the same poem."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "कलागीत पहले बने और बाद में गाँव वालों ने उनकी नकल कर ग्रामगीत बनाए।",
      "label_en": "Art songs came first and villagers copied them to make folk songs."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'ग्रामगीत का मर्म — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"ग्रामगीत का मर्म" शीर्षक निबंध के लेखक कौन हैं?',
    'Who is the author of the essay "Gramgeet ka Marm"?',
    $json$[{"key":"A","text_hi":"लक्ष्मीनारायण सुधांशु","text_en":"Lakshminarayan Sudhanshu"},{"key":"B","text_hi":"आचार्य शिवपूजन सहाय","text_en":"Acharya Shivpujan Sahay"},{"key":"C","text_hi":"अमृतलाल नागर","text_en":"Amritlal Nagar"},{"key":"D","text_hi":"शरद जोशी","text_en":"Sharad Joshi"}]$json$::jsonb, 'A',
    'इनका जन्म बिहार के पूर्णिया जिले में हुआ था।', 'He was born in Purnia district of Bihar.',
    'लक्ष्मीनारायण सुधांशु ने "ग्रामगीत का मर्म" निबंध लिखा है।', 'Lakshminarayan Sudhanshu authored "Gramgeet ka Marm."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'लाल पान की बेगम — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"लाल पान की बेगम" किस प्रसिद्ध आंचलिक कथाकार की रचना है?',
    'Which celebrated regionalist writer authored "Lal Paan ki Begum"?',
    $json$[{"key":"A","text_hi":"मुंशी प्रेमचंद","text_en":"Munshi Premchand"},{"key":"B","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"C","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"D","text_hi":"रामधारी सिंह दिवाकर","text_en":"Ramdhari Singh Diwakar"}]$json$::jsonb, 'B',
    'वे "मैला आँचल" के अमर लेखक हैं।', 'He is the immortal author of "Maila Aanchal."',
    '"लाल पान की बेगम" फणीश्वरनाथ रेणु की सुप्रसिद्ध आंचलिक कहानी है।', '"Lal Paan ki Begum" is a classic regional story by Phanishwar Nath Renu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'नाच का स्थल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'कहानी में बिरजू की माँ और उसका परिवार कहाँ का नाच देखने जा रहे थे?',
    'Where were Birju’s mother and her family going to watch the dance?',
    $json$[{"key":"A","text_hi":"फारबिसगंज का नाच","text_en":"Forbesganj dance"},{"key":"B","text_hi":"पूर्णिया का नाच","text_en":"Purnia dance"},{"key":"C","text_hi":"बलरामपुर का नाच","text_en":"Balrampur dance"},{"key":"D","text_hi":"अररिया का नाच","text_en":"Araria dance"}]$json$::jsonb, 'C',
    'यह स्थान बलराम के नाम से जुड़ा है।', 'The place name begins with Balram.',
    'कहानी में पूरा गाँव बलरामपुर का नाच देखने जाने को उत्साहित था।', 'The village families were excited to visit Balrampur for the dance.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'बिरजू की बहन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'लाल पान की बेगम में बिरजू की बड़ी बहन का क्या नाम था?',
    'What was the name of Birju’s elder sister in Lal Paan ki Begum?',
    $json$[{"key":"A","text_hi":"सुनरी","text_en":"Sunari"},{"key":"B","text_hi":"भगजोगनी","text_en":"Bhagjogani"},{"key":"C","text_hi":"लरेना","text_en":"Larena"},{"key":"D","text_hi":"चंपिया","text_en":"Champiya"}]$json$::jsonb, 'D',
    'यह नाम चंपा फूल से मिलता-जुलता है।', 'Her name resembles the champa flower.',
    'चंपिया बिरजू की समझदार बड़ी बहन थी जो घर के कामों में माँ की मदद करती थी।', 'Champiya was Birju’s sensible elder sister.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'कलागीत का उद्गम', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'लक्ष्मीनारायण सुधांशु के अनुसार "कलागीत" का विकास मूलतः किससे हुआ है?',
    'According to Sudhanshu, from what did "Kalageet" originally develop?',
    $json$[{"key":"A","text_hi":"ग्रामगीतों से","text_en":"From folk songs (Gramgeet)"},{"key":"B","text_hi":"विदेशी नाटकों से","text_en":"From foreign plays"},{"key":"C","text_hi":"केवल गद्य निबंधों से","text_en":"Only from prose essays"},{"key":"D","text_hi":"व्याकरण के सूत्रों से","text_en":"From grammar aphorisms"}]$json$::jsonb, 'A',
    'जैसे वन की लता उद्यान में पहुँचती है, वैसे ही लोक का गीत साहित्य बना।', 'Just as wild vines enter a garden, folk music matured into art poetry.',
    'सुधांशु जी सिद्ध करते हैं कि ग्रामगीत ही परिष्कृत होकर कलागीत का रूप धारण करते हैं।', 'Sudhanshu explains that art songs evolved directly from folk songs.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'व्यंग्य संबोधन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'कहानी में बिरजू की माँ को व्यंग्य से "लाल पान की बेगम" किसने कहा था?',
    'Who sarcastically called Birju’s mother "Lal Paan ki Begum"?',
    $json$[{"key":"A","text_hi":"चंपिया ने","text_en":"Champiya"},{"key":"B","text_hi":"जंगी की पतोहू ने","text_en":"Jangi’s daughter-in-law"},{"key":"C","text_hi":"बिरजू के बप्पा ने","text_en":"Birju’s father"},{"key":"D","text_hi":"बिरजू ने","text_en":"Birju"}]$json$::jsonb, 'B',
    'वह पड़ोस की वाचाल और व्यंग्य करने वाली बहू थी।', 'She was the sharp-tongued young neighbour.',
    'जंगी की पतोहू ने बिरजू की माँ को चिढ़ाते हुए "लाल पान की बेगम" कहा था।', 'Jangi’s daughter-in-law teased Birju’s mother with that nickname.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'सुधांशु जी की प्रमुख कृति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"काव्य में अभिव्यंजनावाद" किस प्रसिद्ध हिंदी आलोचक की कृति है?',
    'Who authored the renowned critical work "Kavya mein Abhivyanjanavad"?',
    $json$[{"key":"A","text_hi":"डॉ. राजेन्द्र प्रसाद","text_en":"Dr. Rajendra Prasad"},{"key":"B","text_hi":"शिवपूजन सहाय","text_en":"Shivpujan Sahay"},{"key":"C","text_hi":"लक्ष्मीनारायण सुधांशु","text_en":"Lakshminarayan Sudhanshu"},{"key":"D","text_hi":"रामकुमार","text_en":"Ramkumar"}]$json$::jsonb, 'C',
    'वे "ग्रामगीत का मर्म" के लेखक हैं।', 'He is the author of "Gramgeet ka Marm."',
    '"काव्य में अभिव्यंजनावाद" लक्ष्मीनारायण सुधांशु की प्रख्यात आलोचनात्मक कृति है।', '"Kavya mein Abhivyanjanavad" is a landmark critical book by Sudhanshu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'कहानी-संग्रह पहचान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'फणीश्वरनाथ रेणु की कहानी "लाल पान की बेगम" किस कहानी-संग्रह से ली गई है?',
    'From which story collection by Phanishwar Nath Renu is "Lal Paan ki Begum" taken?',
    $json$[{"key":"A","text_hi":"मानसरोवर","text_en":"Mansarovar"},{"key":"B","text_hi":"अग्निखोर","text_en":"Agnikhor"},{"key":"C","text_hi":"एक श्रावणी दोपहरी की धूप","text_en":"Ek Shravani Dopahari ki Dhoop"},{"key":"D","text_hi":"ठुमरी","text_en":"Thumri"}]$json$::jsonb, 'D',
    'इस संग्रह का नाम एक प्रसिद्ध उपशास्त्रीय गायन शैली पर है।', 'The collection shares its name with a famous semi-classical Indian vocal form.',
    '"लाल पान की बेगम" रेणु जी के प्रसिद्ध कहानी-संग्रह "ठुमरी" (1959) में संकलित है।', '"Lal Paan ki Begum" appears in Renu’s famous collection "Thumri."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'Exam Pool: ग्रामगीत की प्रकृति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'सुधांशु जी के अनुसार ग्रामगीत की मूल प्रकृति कैसी होती है?',
    'According to Sudhanshu, what is the fundamental nature of folk songs?',
    $json$[{"key":"A","text_hi":"स्त्रैण, कोमल एवं हृदय की सहज वाणी","text_en":"Tender, feminine, and spontaneous voice of the heart"},{"key":"B","text_hi":"कठोर, तर्कप्रधान और वैज्ञानिक","text_en":"Rigid, logical, and technical"},{"key":"C","text_hi":"दरबारी और राजस्तुति प्रधान","text_en":"Courtly praise of kings"},{"key":"D","text_hi":"केवल छंद-शास्त्र पर आधारित","text_en":"Strictly based on metrical textbooks"}]$json$::jsonb, 'A',
    'ग्रामगीत मुख्यतः ग्रामीण स्त्रियों के भावपूर्ण हृदय से फूटते हैं।', 'Folk songs arise primarily from the sensitive hearts of rural women.',
    'निबंध में सुधांशु जी ने ग्रामगीत को स्त्रैण, कोमल और प्रकृति के सहज उद्गार बताया है।', 'Sudhanshu characterizes folk songs as tender, feminine, and naturally heartfelt.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'Exam Pool: रेणु का जन्म-गाँव', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'फणीश्वरनाथ रेणु का जन्म बिहार के किस गाँव में हुआ था?',
    'In which Bihar village was Phanishwar Nath Renu born?',
    $json$[{"key":"A","text_hi":"जीरादेई","text_en":"Ziradei"},{"key":"B","text_hi":"औराही हिंगना","text_en":"Aurahi Hingna"},{"key":"C","text_hi":"उनवाँस","text_en":"Unwas"},{"key":"D","text_hi":"सिमरिया","text_en":"Simaria"}]$json$::jsonb, 'B',
    'यह गाँव वर्तमान अररिया जिले में स्थित है।', 'This village lies in today’s Araria district.',
    'रेणु जी का जन्म 4 मार्च 1921 को औराही हिंगना (अररिया, बिहार) में हुआ था।', 'Renu was born on 4 March 1921 in Aurahi Hingna, Araria.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'Exam Pool: बिरजू की पसंद', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'कहानी के प्रारंभ में बिरजू अपनी माँ से किस भुनी हुई चीज़ के लिए बार-बार मचल रहा था?',
    'At the opening of the story, what roasted snack does young Birju repeatedly ask his mother for?',
    $json$[{"key":"A","text_hi":"भुना मक्का","text_en":"Roasted corn"},{"key":"B","text_hi":"भुना चना","text_en":"Roasted gram"},{"key":"C","text_hi":"शकरकंद (सकरकंद)","text_en":"Sweet potato"},{"key":"D","text_hi":"मूँगफली","text_en":"Peanuts"}]$json$::jsonb, 'C',
    'इसे बिहार के गाँवों में अलुआ या शकरकंद कहा जाता है।', 'Known locally in rural Bihar as sweet potato.',
    'बिरजू चूल्हे में भुने शकरकंद और मीठी रोटी के लिए मचलता है।', 'Birju craves roasted sweet potatoes from the hearth.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'Exam Pool: सुधांशु जी का सार्वजनिक पद', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'लक्ष्मीनारायण सुधांशु साहित्यकार होने के साथ-साथ बिहार में किस उच्च पद पर रहे?',
    'Besides being a critic, which high office in Bihar did Lakshminarayan Sudhanshu hold?',
    $json$[{"key":"A","text_hi":"बिहार के राज्यपाल","text_en":"Governor of Bihar"},{"key":"B","text_hi":"उच्च न्यायालय के मुख्य न्यायाधीश","text_en":"Chief Justice of High Court"},{"key":"C","text_hi":"बिहार के मुख्यमंत्री","text_en":"Chief Minister of Bihar"},{"key":"D","text_hi":"बिहार विधानसभा के अध्यक्ष","text_en":"Speaker of the Bihar Legislative Assembly"}]$json$::jsonb, 'D',
    'वे राज्य की विधायिका (विधानसभा) के पीठासीन प्रमुख थे।', 'He presided over the state legislative assembly.',
    'लक्ष्मीनारायण सुधांशु 1962 से 1967 तक बिहार विधानसभा के अध्यक्ष रहे।', 'He served as Speaker of the Bihar Legislative Assembly from 1962 to 1967.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'ग्रामगीत श्रम की थकान को किस प्रकार दूर करते हैं? "ग्रामगीत का मर्म" पाठ के आधार पर लिखें।',
    'How do folk songs relieve the fatigue of physical labour? Explain based on "Gramgeet ka Marm."',
    NULL, NULL,
    'रोपनी, जँतसार जैसे श्रमगीतों और उनके संगीतमय सामूहिक उल्लास का उल्लेख करें।', 'Refer to work songs like Ropani and Jantsar and their collective rhythm.',
    NULL, NULL,
    'लक्ष्मीनारायण सुधांशु के अनुसार **ग्रामगीत** ग्रामीण श्रमजीवियों के जीवन में औषधि का कार्य करते हैं:
1. **श्रम में लय और आनंद:** खेतों में धान रोपते समय (*रोपनी गीत*) और भोर में चक्की पीसते समय (*जँतसार गीत*) गाए जाने वाले लोकगीत कठिन परिश्रम को लयबद्ध और सरस बना देते हैं।
2. **थकान से मुक्ति:** सामूहिक स्वर में प्रेम, प्रकृति और पारिवारिक भावों के जुड़ने से मन उल्लसित रहता है और शारीरिक थकान का अनुभव नहीं होता।', 'According to Lakshminarayan Sudhanshu, **folk songs** act as balm during hard rural labour:
1. **Rhythm in Toil:** Work songs like *Ropani* (paddy planting) and *Jantsar* (stone-mill grinding) turn heavy chores into rhythmic joy.
2. **Relief from Fatigue:** Collective melody filled with love and everyday emotion uplifts the mind so bodily exhaustion fades away.',
    $json$[{"cue_hi":"जँतसार (चक्की) व रोपनी (खेत) जैसे श्रमगीत","cue_en":"Work songs: Jantsar & Ropani"},{"cue_hi":"सामूहिक लय और रस से शारीरिक थकान दूर","cue_en":"Collective rhythm relieves physical fatigue"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"श्रमगीतों (जँतसार, रोपनी आदि) के सटीक उदाहरण का उल्लेख","criterion_en":"Citing authentic work-song examples like Jantsar/Ropani"},{"step_no":2,"marks":1,"criterion_hi":"सामूहिक संगीत द्वारा थकान मिटने के मनोवैज्ञानिक प्रभाव की व्याख्या","criterion_en":"Explaining how collective melody lifts mood and removes fatigue"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0002-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch2', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '"लाल पान की बेगम" कहानी की प्रमुख पात्र बिरजू की माँ का चरित्र-चित्रण करें और शीर्षक की सार्थकता स्पष्ट करें।',
    'Write a character sketch of Birju’s mother from "Lal Paan ki Begum" and justify the appropriateness of the title.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: स्वाभिमानी स्वभाव, ममतामयी माँ, उदार पड़ोसिन और शीर्षक की सार्थकता।', 'Structure in four points: Self-respect, Maternal Love, Generosity, and Title Justification.',
    NULL, NULL,
    'फणीश्वरनाथ रेणु की कालजयी आंचलिक कहानी *लाल पान की बेगम* की केंद्रीय पात्र **बिरजू की माँ** ग्रामीण बिहार की जीवंत प्रतिनिधि है:
1. **स्वाभिमानी एवं कर्मठ नारी:** वह अत्यंत परिश्रमी गृहस्थिन है जिसने पति के साथ मेहनत कर नई ज़मीन बसाई है। पड़ोसिनों के तानों से वह आहत होती है, पर अपना आत्मसम्मान नहीं खोती।
2. **ममतामयी और संवेदनशील माँ:** बिरजू और चंपिया के लिए मीठी रोटी पकाना, नए कपड़ों का प्रबंध करना और शाम ढलते ही बच्चों की निराशा देखकर व्यथित होना उसके गहरे मातृत्व को दर्शाता है।
3. **विशाल हृदय और उदार पड़ोसिन:** जैसे ही बिरजू के बप्पा बैलगाड़ी लेकर आते हैं, वह सारा क्रोध और पुराने ताने भूलकर **मखनी फुआ**, **सुनरी की माँ** और स्वयं ताना मारने वाली **जंगी की पतोहू** को प्रेमपूर्वक अपनी गाड़ी में बैठा लेती है।
4. **शीर्षक की सार्थकता:** प्रारंभ में जंगी की पतोहू उसे व्यंग्य से "लाल पान की बेगम" कहती है, किंतु कहानी के अंत में वह अपने स्वाभिमान, सौंदर्य और बड़े दिल से सचमुच गाँव की **लाल पान की बेगम (हृदय की रानी)** सिद्ध हो जाती है।', '**Birju’s mother**, the unforgettable protagonist of Phanishwar Nath Renu’s *Lal Paan ki Begum*, embodies rural Bihar’s resilience:
1. **Dignified & Hardworking:** Together with her husband, she has built modest prosperity through honest toil and refuses to compromise her self-respect.
2. **Tender Mother:** Preparing sweet rotis, dressing Champiya and Birju for the Balrampur dance, and feeling their disappointment deeply show her warm motherhood.
3. **Magnanimous Neighbour:** The moment the bullock cart arrives, she forgives every sharp remark and warmly invites **Makhani Fua**, **Sunari’s mother**, and even **Jangi’s daughter-in-law** aboard.
4. **Title Justification:** First tossed at her as a jealous taunt, "Lal Paan ki Begum" (Queen of Hearts) becomes a true tribute to her generous, regal spirit by the story’s joyful close.',
    $json$[{"cue_hi":"स्वाभिमानी व कर्मठ गृहस्थिन","cue_en":"Proud, hardworking homemaker"},{"cue_hi":"बिरजू व चंपिया के प्रति गहरी ममता","cue_en":"Deep love for Birju & Champiya"},{"cue_hi":"गाड़ी आते ही मखनी फुआ व जंगी की पतोहू को बुलाना","cue_en":"Inviting Makhani Fua & Jangi’s bahu aboard"},{"cue_hi":"व्यंग्य से हृदय की रानी बनने तक शीर्षक की सार्थकता","cue_en":"Title shifts from taunt to genuine royal grace"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"स्वाभिमानी व परिश्रमी व्यक्तित्व का सटीक चित्रण","criterion_en":"Portraying her self-respect and industrious nature"},{"step_no":2,"marks":1,"criterion_hi":"बिरजू व चंपिया के प्रति मातृ-स्नेह का उल्लेख","criterion_en":"Highlighting her maternal affection for Birju and Champiya"},{"step_no":3,"marks":1.5,"criterion_hi":"अंतिम दृश्य में पड़ोसिनों के प्रति उदारता की व्याख्या","criterion_en":"Explaining her generosity toward neighbours in the climax"},{"step_no":4,"marks":1,"criterion_hi":"शीर्षक \"लाल पान की बेगम\" की पूर्ण सार्थकता का निष्कर्ष","criterion_en":"Concluding with full justification of the title"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-9-MIL-HI-CH3 — Gadya 3: Bharatiya Chitrapat (Amritlal Nagar) & Ashtavakra (Vishnu Prabhakar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारतीय चित्रपट एवं अष्टावक्र",
  "title_en": "30-Second Mindmap: Indian Cinema & Ashtavakra",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-3-root",
    "label_hi": "भारतीय चित्रपट + अष्टावक्र",
    "label_en": "Indian Cinema + Ashtavakra",
    "subtitle_hi": "गोधूलि-1, पाठ 5–6 · अमृतलाल नागर व विष्णु प्रभाकर",
    "subtitle_en": "Godhuli-1, Ch 5–6 · Amritlal Nagar & Vishnu Prabhakar"
  },
  "branches": [
    {
      "id": "hin9-3-b1",
      "label_hi": "1. मूक फिल्मों का आरंभ (नागर)",
      "label_en": "1. Birth of Silent Cinema (Nagar)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-3-b1a",
          "label_hi": "7 जुलाई 1896: बंबई के वाटसन होटल में ल्यूमियर ब्रदर्स का प्रदर्शन",
          "label_en": "7 July 1896: Lumiere Brothers screening at Watson’s Hotel, Bombay"
        },
        {
          "id": "hin9-3-b1b",
          "label_hi": "1913: दादा साहब फाल्के की पहली भारतीय मूक फिल्म \"राजा हरिश्चन्द्र\"",
          "label_en": "1913: Dadasaheb Phalke’s first Indian silent feature \"Raja Harishchandra\""
        }
      ]
    },
    {
      "id": "hin9-3-b2",
      "label_hi": "2. सवाक् (बोलती) फिल्मों का युग",
      "label_en": "2. Dawn of Talkies (Sound Era)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-3-b2a",
          "label_hi": "14 मार्च 1931: अर्देशिर ईरानी की पहली सवाक् फिल्म \"आलमआरा\"",
          "label_en": "14 March 1931: Ardeshir Irani’s first Indian talkie \"Alam Ara\""
        },
        {
          "id": "hin9-3-b2b",
          "label_hi": "प्रभात, न्यू थिएटर्स, बॉम्बे टॉकीज, कुंदनलाल सहगल व सामाजिक फिल्में",
          "label_en": "Prabhat, New Theatres, Bombay Talkies, K.L. Saigal & social cinema"
        }
      ]
    },
    {
      "id": "hin9-3-b3",
      "label_hi": "3. अष्टावक्र रेखाचित्र (विष्णु प्रभाकर)",
      "label_en": "3. Ashtavakra Sketch (Vishnu Prabhakar)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-3-b3a",
          "label_hi": "जन्म: 21 जून 1912, मीरापुर (उ.प्र.) · विधा: रेखाचित्र · प्रसिद्ध कृति: आवारा मसीहा",
          "label_en": "Born: 21 June 1912, Mirapur (UP) · Genre: Sketch · Famous work: Awara Masiha"
        },
        {
          "id": "hin9-3-b3b",
          "label_hi": "आठ जगह से टेढ़ा-मेढ़ा दिव्यांग बालक, खोमचा (चाट-पकौड़ी-बतासे) व बूढ़ी माँ",
          "label_en": "Physically curved differently-abled boy selling chaat-pakodi with aged mother"
        }
      ]
    },
    {
      "id": "hin9-3-b4",
      "label_hi": "4. करुणा, \"चार\" की संख्या व करुण अंत",
      "label_en": "4. Compassion, Number Four & Tragic End",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-3-b4a",
          "label_hi": "हिसाब न जानने से केवल \"चार\" याद रखना; असीम भोलापन व मातृ-प्रेम",
          "label_en": "Knew only the count \"four\"; pure innocence and mother’s devotion"
        },
        {
          "id": "hin9-3-b4b",
          "label_hi": "कुल्फी वाले की आवाज़ पर भटकना, माँ की चिंता व अष्टावक्र का करुण अंत",
          "label_en": "Wandering behind kulfi vendor, mother’s grief & tragic passing"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-3-sec1",
    "order": 1,
    "heading_hi": "1. भारतीय चित्रपट : मूक फिल्मों से सवाक् फिल्मों तक — अमृतलाल नागर एवं सिनेमा का इतिहास",
    "heading_en": "1. Indian Cinema: Silent Films to Talkies — Amritlal Nagar & Cinema History",
    "analogy_hi": "आज आपके मोबाइल पर रंगीन, बोलती हुई फिल्में एक क्लिक में चल जाती हैं। पर सोचिए 110 साल पहले जब पहली बार परदे पर ट्रेन चलती दिखी या 1931 में *आलमआरा* के पात्रों ने पहली बार हिंदी में बोला, तो दर्शकों को कितना बड़ा चमत्कार लगा होगा! अमृतलाल नागर इसी रोमांचक इतिहास को सुनाते हैं।",
    "analogy_en": "Today crisp colour talkies play on our phones in one tap. Imagine the sheer wonder audiences felt over a century ago when moving images first appeared on screen, and in 1931 when characters spoke Hindi for the very first time in \"Alam Ara\"!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "भारतीय सिनेमा का विकासक्रम (1896 से 1940 के दशक तक)",
      "title_en": "Evolution of Indian Cinema (1896 to the 1940s)",
      "caption_hi": "BSEB कक्षा 9 OMR परीक्षा के लिए सर्वाधिक महत्वपूर्ण वर्ष और नाम",
      "caption_en": "Highest-yield years and pioneers for BSEB Class 9 OMR",
      "events": [
        {
          "year": "7 जुलाई 1896",
          "title_hi": "भारत में प्रथम चलचित्र प्रदर्शन",
          "title_en": "First Film Screening in India",
          "detail_hi": "फ्रांस के ल्यूमियर बंधुओं ने बंबई के वाटसन होटल में 6 लघु मूक फिल्में दिखाईं।",
          "detail_en": "Lumiere Brothers screened 6 short silent films at Watson’s Hotel, Bombay.",
          "highlight": true
        },
        {
          "year": "1912 ई.",
          "title_hi": "पुंडलिक का निर्माण",
          "title_en": "Production of Pundalik",
          "detail_hi": "दादा साहब तोरणे और एन.जी. चित्रे ने धार्मिक नाटक पर आधारित मूक फिल्म बनाई।",
          "detail_en": "Dadasaheb Torne and N.G. Chitre created an early staged silent film."
        },
        {
          "year": "3 मई 1913",
          "title_hi": "राजा हरिश्चन्द्र — पहली पूर्ण भारतीय मूक फीचर फिल्म",
          "title_en": "Raja Harishchandra — First Indian Silent Feature",
          "detail_hi": "भारतीय सिनेमा के जनक दादा साहब फाल्के द्वारा निर्मित; कोरोनेशन थियेटर में प्रदर्शित।",
          "detail_en": "Made by Father of Indian Cinema Dadasaheb Phalke; screened at Coronation Theatre.",
          "highlight": true
        },
        {
          "year": "14 मार्च 1931",
          "title_hi": "आलमआरा — भारत की पहली सवाक् (बोलती) फिल्म",
          "title_en": "Alam Ara — India’s First Talkie Film",
          "detail_hi": "इंपीरियल फिल्म कंपनी के अर्देशिर ईरानी द्वारा निर्देशित; मैजेस्टिक सिनेमा (बंबई) में प्रदर्शित।",
          "detail_en": "Directed by Ardeshir Irani (Imperial Film Co.); released at Majestic Cinema, Bombay.",
          "highlight": true
        },
        {
          "year": "1930–40 का दशक",
          "title_hi": "स्टूडियो युग और सामाजिक सिनेमा",
          "title_en": "Studio Era & Social Realism",
          "detail_hi": "न्यू थिएटर्स (कलकत्ता), प्रभात (पूना), बॉम्बे टॉकीज; \"अछूत कन्या\", \"देवदास\" व \"पड़ोसी\" जैसी फिल्में।",
          "detail_en": "New Theatres, Prabhat, Bombay Talkies; classics like Achhut Kanya and Devdas."
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: अमृतलाल नागर\n- **जन्म:** 17 अगस्त 1916 ई., गोकुलपुरा (आगरा, उत्तर प्रदेश)। **निधन:** 23 फरवरी 1990 ई., लखनऊ।\n- **व्यक्तित्व:** प्रख्यात उपन्यासकार, व्यंग्यकार, रेडियो-फिल्म लेखक और सांस्कृतिक इतिहासकार। प्रमुख रचनाएँ: *अमृत और विष* (साहित्य अकादमी), *बूँद और समुद्र*, *मानस का हंस* (तुलसीदास पर), *खंजन नयन* (सूरदास पर)।\n\n### पाठ के प्रमुख ऐतिहासिक तथ्य\n- **दादा साहब फाल्के का संघर्ष:** *लाइफ ऑफ क्राइस्ट* फिल्म देखकर **धुंडिराज गोविन्द फाल्के** के मन में भारतीय पौराणिक कथा पर फिल्म बनाने का संकल्प जगा। पत्नी के गहने बेचकर व लंदन से उपकरण लाकर उन्होंने **राजा हरिश्चन्द्र (1913)** बनाई। उस समय स्त्रियाँ अभिनय नहीं करती थीं, अतः तारामती की भूमिका पुरुष कलाकार **सालुंके** ने निभाई।\n- **आलमआरा और सवाक् क्रांति:** **14 मार्च 1931** को **अर्देशिर ईरानी** की फिल्म **आलमआरा** ने भारतीय परदे को वाणी और संगीत दिया। इसका पहला गाना **\"दे दे खुदा के नाम पे प्यारे\"** (गायक: डब्ल्यू.एम. खान) भारतीय सिनेमा का पहला गीत था।\n- **सामाजिक व राष्ट्रीय चेतना:** धीरे-धीरे पौराणिक कथाओं से आगे बढ़कर सिनेमा ने छुआछूत (*अछूत कन्या*), हिंदू-मुस्लिम एकता (*पड़ोसी*) और दहेज जैसी सामाजिक समस्याओं को प्रभावशाली ढंग से उठाया।",
    "concept_md_en": "### Author Profile: Amritlal Nagar\n- **Birth & Death:** Born 17 August 1916 in Agra; died 23 February 1990 in Lucknow.\n- **Works:** *Amrit aur Vish* (Sahitya Akademi Award), *Boond aur Samudra*, *Manas ka Hans*, *Khanjan Nayan*.\n\n### Milestones Highlighted in the Essay\n- **Dadasaheb Phalke’s Determination:** Inspired by *Life of Christ*, Dhundiraj Govind Phalke pledged his wife’s ornaments, imported gear from London, and crafted **Raja Harishchandra (1913)**. Since women did not act on screen then, a male actor (**Salunke**) played Queen Taramati.\n- **Alam Ara’s Sound Revolution:** Released on **14 March 1931** by **Ardeshir Irani**, *Alam Ara* gave Indian cinema speech and song, beginning with *\"De de khuda ke naam pe pyare.\"* \n- **Social Conscience:** Iconic studios like **Prabhat**, **New Theatres**, and **Bombay Talkies** shifted cinema toward social reform and national unity.",
    "exam_tip_hi": "दो तिथियाँ रट लें — **राजा हरिश्चन्द्र (1913, दादा साहब फाल्के — मूक)** और **आलमआरा (1931, अर्देशिर ईरानी — सवाक्)**। ये दोनों प्रश्न लगभग हर परीक्षा में आते हैं।",
    "exam_tip_en": "Lock in two exact dates: **Raja Harishchandra (1913, Phalke — Silent)** and **Alam Ara (1931, Ardeshir Irani — Talkie)**.",
    "glossary_terms": [
      {
        "term_hi": "मूक फिल्म",
        "term_en": "Silent Film",
        "pronunciation_hi": "मूक फ़िल्म",
        "definition_hi": "ऐसी चलचित्र फिल्म जिसमें संवाद या ध्वनि नहीं होती, केवल दृश्य व अभिनय होता है।",
        "definition_en": "Motion picture without synchronized spoken dialogue."
      },
      {
        "term_hi": "सवाक् फिल्म",
        "term_en": "Talkie / Sound Film",
        "pronunciation_hi": "स-वाक् फ़िल्म",
        "definition_hi": "वाक् (आवाज़ व संवाद) से युक्त बोलती हुई फिल्म (जैसे 1931 की आलमआरा)।",
        "definition_en": "Film with synchronized speech and music (such as 1931’s Alam Ara)."
      }
    ],
    "quick_check": {
      "q_hi": "भारतीय सिनेमा का जनक किसे कहा जाता है और उनकी पहली फिल्म कौन-सी थी?",
      "q_en": "Who is called the Father of Indian Cinema and what was his first feature film?",
      "answer_hi": "**दादा साहब फाल्के** — उनकी पहली पूर्ण मूक फीचर फिल्म **राजा हरिश्चन्द्र (1913)** थी।",
      "answer_en": "**Dadasaheb Phalke** — his first full silent feature was **Raja Harishchandra (1913)**."
    }
  },
  {
    "id": "hin9-3-sec2",
    "order": 2,
    "heading_hi": "2. अष्टावक्र — विष्णु प्रभाकर का संवेदनशील रेखाचित्र एवं बाल-मन की करुणा",
    "heading_en": "2. Ashtavakra — Vishnu Prabhakar’s Compassionate Sketch of a Differently-Abled Boy",
    "analogy_hi": "बिहार के किसी कस्बे या बाज़ार में जब आप किसी दिव्यांग या सीधे-सादे खोमचेवाले को देखते हैं, तो कुछ लोग उसका मज़ाक उड़ाते हैं जबकि एक संवेदनशील व्यक्ति उसके भीतर के कोमल मन को देख पाता है। विष्णु प्रभाकर ने *अष्टावक्र* में उसी दिव्यांग बालक के प्रति समाज की संवेदनहीनता और माँ की असीम ममता को जीवंत किया है।",
    "analogy_en": "In any town bazaar, insensitive passers-by may mock a simple, differently-abled street vendor, while a compassionate eye sees his pure heart. Vishnu Prabhakar captures this exact contrast in \"Ashtavakra.\"",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अष्टावक्र रेखाचित्र — संवेदना व सामाजिक यथार्थ का प्रवाह",
      "title_en": "Ashtavakra Sketch — Flow of Innocence, Maternal Love & Social Neglect",
      "direction": "TB",
      "steps": [
        {
          "id": "av1",
          "label_hi": "1. अंधेरी कोठरी और शारीरिक विकलांगता",
          "label_en": "1. Dark Room & Physical Disability",
          "detail_hi": "खजांचियों की हवेलियों के पीछे कोठरी; आठ जगह से टेढ़ा-मेढ़ा शरीर — नाम अष्टावक्र",
          "detail_en": "Cramped room behind wealthy mansions; curved limbs earned him the name Ashtavakra",
          "accent": "indigo"
        },
        {
          "id": "av2",
          "label_hi": "2. माँ की असीम ममता व भोलापन",
          "label_en": "2. Mother’s Boundless Love & Innocence",
          "detail_hi": "बचपन में पिता का निधन; बूढ़ी माँ के अत्यधिक लाड़ से दुनियादारी से अनजान",
          "detail_en": "Father died early; overprotective aged mother kept him innocent of worldly guile",
          "accent": "emerald"
        },
        {
          "id": "av3",
          "label_hi": "3. खोमचा व \"चार\" की संख्या",
          "label_en": "3. Street Vending & the Number Four",
          "detail_hi": "कचालू, मूँग की पकौड़ी, दही-आलू व बतासे बेचता; केवल \"चार\" का हिसाब जानता था",
          "detail_en": "Sold chaat, pakodis, and batasas; only the number \"four\" stayed fixed in his mind",
          "accent": "amber"
        },
        {
          "id": "av4",
          "label_hi": "4. कुल्फी की चाह व करुण अंत",
          "label_en": "4. Kulfi Incident & Tragic End",
          "detail_hi": "माँ की बीमारी, कुल्फी वाले के पीछे भटकना व संवेदनहीन समाज में करुण मृत्यु",
          "detail_en": "Mother’s failing health, wandering for kulfi, and tragic end amid social apathy",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "av1",
          "to": "av2",
          "label_hi": "अभाव व स्नेह",
          "label_en": "Poverty & love"
        },
        {
          "from": "av2",
          "to": "av3",
          "label_hi": "आजीविका संघर्ष",
          "label_en": "Daily livelihood"
        },
        {
          "from": "av3",
          "to": "av4",
          "label_hi": "मार्मिक त्रासदी",
          "label_en": "Heartbreaking climax"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: विष्णु प्रभाकर\n- **जन्म:** 21 जून 1912 ई., ग्राम **मीरापुर**, जिला मुजफ्फरनगर (उ.प्र.)। **निधन:** 11 अप्रैल 2009 ई., नई दिल्ली।\n- **प्रसिद्ध कृतियाँ:** *आवारा मसीहा* (शरतचंद्र चट्टोपाध्याय की विश्वप्रसिद्ध जीवनी), *अर्धनारीश्वर* (साहित्य अकादमी पुरस्कार), *ढलती रात*, *धरती अब भी घूम रही है*, *अष्टावक्र*।\n\n### अष्टावक्र रेखाचित्र की प्रमुख विशेषताएँ\n- **नामकरण:** प्राचीन ऋषि अष्टावक्र का शरीर आठ स्थानों से टेढ़ा था। इस बालक का शरीर भी जन्म से टेढ़ा-मेढ़ा था, चलते समय हिंडोले की तरह झूलता था और पैर बल खाते थे — इसलिए लेखक ने उसे **अष्टावक्र** नाम दिया।\n- **परिवेश का विरोधाभास:** एक ओर धनी खजांचियों की ऊँची अट्टालिकाएँ हैं, तो ठीक पीछे अंधेरी-बदबूदार कोठरी में अष्टावक्र और उसकी बूढ़ी माँ रहती है — यह आर्थिक विषमता का तीखा प्रतीक है।\n- **निश्छल बाल-स्वभाव:** अष्टावक्र कचालू की चाट, मूँग की दाल की पकौड़ियाँ, दही के आलू और पानी के बतासे बेचता था। गणित न समझने के कारण उसके मन पर केवल **चार** की संख्या अंकित थी (चार बतासे, चार पकौड़ियाँ)।\n- **करुणा का संदेश:** यह रेखाचित्र हमें सिखाता है कि दिव्यांग और निर्धन व्यक्तियों के प्रति उपहास नहीं, बल्कि **करुणा, सम्मान और सहयोग** का भाव होना चाहिए।",
    "concept_md_en": "### Author Profile: Vishnu Prabhakar\n- **Birth & Death:** Born 21 June 1912 in Mirapur, Muzaffarnagar (UP); passed away 11 April 2009 in New Delhi.\n- **Landmark Works:** *Awara Masiha* (biography of Sarat Chandra), *Ardhanarishwar* (Sahitya Akademi Award), *Dharti Ab Bhi Ghoom Rahi Hai*.\n\n### Core Elements of the Sketch\n- **Meaning of the Name:** Like the ancient sage curved in eight places, the boy’s swaying gait and crooked limbs prompted the author to call him **Ashtavakra**.\n- **Stark Contrast:** Towering mansions of rich treasurers stand right beside the damp, dark tenement where Ashtavakra lives with his frail mother — highlighting harsh class disparity.\n- **Pure Simplicity:** Selling chaat, moong pakodis, and batasas, Ashtavakra lacked arithmetic skill and remembered only the count **\"four.\"**\n- **Moral Appeal:** The sketch calls on society to replace ridicule of differently-abled and poor citizens with **empathy, inclusion, and dignity**.",
    "exam_tip_hi": "परीक्षा में *अष्टावक्र* की विधा (**रेखाचित्र**), लेखक (**विष्णु प्रभाकर**), प्रमुख संख्या (**चार**) और लेखक की विश्वप्रसिद्ध जीवनी (**आवारा मसीहा**) — ये चारों बिंदु अवश्य याद रखें।",
    "exam_tip_en": "Remember four high-frequency facts: genre (**Character Sketch / Rekhachitra**), author (**Vishnu Prabhakar**), fixed count (**four**), and biography (**Awara Masiha**).",
    "glossary_terms": [
      {
        "term_hi": "रेखाचित्र",
        "term_en": "Literary Character Sketch",
        "pronunciation_hi": "रे-खा-चि-त्र",
        "definition_hi": "शब्दों की सजीव रेखाओं से किसी वास्तविक व्यक्ति के रूप, स्वभाव और संवेदना का चित्रण।",
        "definition_en": "Vivid prose portrait sketching a real person’s appearance, traits, and emotional world."
      },
      {
        "term_hi": "खोमचा",
        "term_en": "Vendor’s Tray",
        "pronunciation_hi": "खोम-चा",
        "definition_hi": "सिर या कंधे पर रखकर चाट-पकौड़ी आदि बेचने का बड़ा थाल या टोकरा।",
        "definition_en": "Portable tray used by street vendors to sell snacks."
      },
      {
        "term_hi": "अट्टालिका",
        "term_en": "Grand Mansion",
        "pronunciation_hi": "अट्-टा-लि-का",
        "definition_hi": "ऊँची, भव्य बहुमंजिली हवेली।",
        "definition_en": "Tall, imposing multi-storey mansion."
      }
    ],
    "quick_check": {
      "q_hi": "अष्टावक्र के कोमल मन पर कौन-सी संख्या पत्थर की लकीर की तरह अंकित थी?",
      "q_en": "Which single number remained permanently imprinted on Ashtavakra’s simple mind?",
      "answer_hi": "**चार (4)** की संख्या — जैसे चार बतासे, चार पकौड़ियाँ।",
      "answer_en": "The number **four (4)** — e.g., four batasas, four pakodis."
    }
  },
  {
    "id": "hin9-3-sec3",
    "order": 3,
    "heading_hi": "3. भारतीय सिनेमा का सामाजिक दायित्व बनाम अष्टावक्र की मानवीय संवेदना",
    "heading_en": "3. Social Responsibility of Cinema & Human Empathy in Ashtavakra",
    "analogy_hi": "अच्छी फिल्म हो या अच्छा रेखाचित्र — दोनों का उद्देश्य केवल मनोरंजन नहीं बल्कि समाज को संवेदनशील बनाना है। जहाँ *अछूत कन्या* जैसी शुरुआती भारतीय फिल्मों ने सामाजिक भेदभाव पर प्रहार किया, वहीं *अष्टावक्र* हमें दिव्यांग बच्चों के प्रति करुणा सिखाता है।",
    "analogy_en": "Great cinema and great literature share one mission: awakening social empathy. Early classics like *Achhut Kanya* challenged caste exclusion, just as *Ashtavakra* urges compassion toward differently-abled children.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय चित्रपट के तीन प्रमुख ऐतिहासिक स्तंभ (1913–1940)",
      "title_en": "Three Foundational Studios & Milestones of Indian Cinema (1913–1940)",
      "caption_hi": "मूक युग से सवाक् और सामाजिक यथार्थ तक की गौरवशाली यात्रा",
      "caption_en": "Journey from silent pioneers to talkies and social realism",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 30,
          "width": 175,
          "height": 150,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 62,
          "text_hi": "1. मूक युग (1913)",
          "text_en": "1. Silent Era (1913)",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 94,
          "text_hi": "दादा साहब फाल्के",
          "text_en": "Dadasaheb Phalke",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 122,
          "text_hi": "राजा हरिश्चन्द्र",
          "text_en": "Raja Harishchandra",
          "fill": "#1D4ED8",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 152,
          "text_hi": "स्वदेशी सिनेमा की नींव",
          "text_en": "Swadeshi cinema birth",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 204,
          "y1": 105,
          "x2": 228,
          "y2": 105,
          "stroke": "#1E3A8A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 232,
          "y": 30,
          "width": 175,
          "height": 150,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 62,
          "text_hi": "2. सवाक् क्रांति (1931)",
          "text_en": "2. Talkie Era (1931)",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 94,
          "text_hi": "अर्देशिर ईरानी",
          "text_en": "Ardeshir Irani",
          "fill": "#334155",
          "fontSize": 13,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 122,
          "text_hi": "आलमआरा (14 मार्च)",
          "text_en": "Alam Ara (14 March)",
          "fill": "#047857",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 152,
          "text_hi": "संवाद व संगीत का आगमन",
          "text_en": "Speech & music arrive",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 411,
          "y1": 105,
          "x2": 435,
          "y2": 105,
          "stroke": "#047857",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 439,
          "y": 30,
          "width": 175,
          "height": 150,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 62,
          "text_hi": "3. स्वर्ण स्टूडियो युग",
          "text_en": "3. Golden Studio Era",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 94,
          "text_hi": "प्रभात · न्यू थिएटर्स",
          "text_en": "Prabhat · New Theatres",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 122,
          "text_hi": "अछूत कन्या · देवदास",
          "text_en": "Achhut Kanya · Devdas",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 152,
          "text_hi": "सामाजिक सुधार व कला",
          "text_en": "Social reform & art",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 215,
          "text_hi": "सिनेमा केवल मनोरंजन नहीं, राष्ट्रीय व सामाजिक जागरूकता का सशक्त माध्यम है।",
          "text_en": "Cinema is not mere entertainment, but a powerful medium of social awareness.",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से मिलने वाले जीवंत मूल्य\n- **संकल्प और स्वदेशी सृजन (*भारतीय चित्रपट*):** दादा साहब फाल्के ने सीमित संसाधनों के बावजूद भारत में आत्मनिर्भर फिल्म उद्योग की नींव रखी। उन्होंने सिद्ध किया कि भारतीय कथाएँ और कलाकार विश्व-स्तर पर चमक सकते हैं।\n- **दिव्यांग-संवेदनशीलता (*अष्टावक्र*):** अष्टावक्र की माँ अपने विकलांग बेटे को बोझ नहीं, बल्कि कलेजे का टुकड़ा मानती थी। विष्णु प्रभाकर पाठक की अंतरात्मा को झकझोरते हैं कि समाज को ऐसे कमजोर बच्चों का सहारा बनना चाहिए, न कि तमाशबीन।",
    "concept_md_en": "### Core Human Values from Both Chapters\n- **Self-Reliant Creativity (*Indian Cinema*):** Despite scarce funds, Dadasaheb Phalke proved Indian stories and artists could shine on the global silver screen.\n- **Empathy & Inclusion (*Ashtavakra*):** Ashtavakra’s mother never treated her differently-abled son as a burden; Vishnu Prabhakar challenges readers to become allies, not indifferent onlookers.",
    "exam_tip_hi": "दोनों पाठों की विधा स्पष्ट याद रखें: *भारतीय चित्रपट* = **ऐतिहासिक निबंध/लेख** (अमृतलाल नागर), और *अष्टावक्र* = **रेखाचित्र** (विष्णु प्रभाकर)।",
    "exam_tip_en": "Keep genres distinct: *Indian Cinema* = **Historical Essay** (Amritlal Nagar); *Ashtavakra* = **Character Sketch** (Vishnu Prabhakar).",
    "glossary_terms": [
      {
        "term_hi": "चित्रपट",
        "term_en": "Cinema / Silver Screen",
        "pronunciation_hi": "चि-त्र-पट",
        "definition_hi": "चलचित्र या सिनेमा का शुद्ध हिंदी शब्द।",
        "definition_en": "Formal Hindi term for motion pictures / cinema."
      },
      {
        "term_hi": "निरीह",
        "term_en": "Helpless / Innocent",
        "pronunciation_hi": "नि-रीह",
        "definition_hi": "अत्यंत सीधा, निर्दोष और असहाय प्राणी (अष्टावक्र की आँखें)।",
        "definition_en": "Utterly innocent, gentle, and defenceless."
      }
    ],
    "quick_check": {
      "q_hi": "फिल्म \"राजा हरिश्चन्द्र\" में रानी तारामती की भूमिका किसने निभाई थी?",
      "q_en": "Who played the role of Queen Taramati in the 1913 film \"Raja Harishchandra\"?",
      "answer_hi": "एक पुरुष कलाकार **सालुंके** ने (क्योंकि तब महिलाएँ फिल्मों में अभिनय नहीं करती थीं)।",
      "answer_en": "A male actor named **Salunke** (as women did not act in films then)."
    }
  },
  {
    "id": "hin9-3-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 5 व 6 का तुलनात्मक चार्ट — त्वरित बोर्ड रिवीजन",
    "heading_en": "4. Comparative Chart of Chapters 5 & 6 — Rapid Exam Revision",
    "analogy_hi": "एक पाठ आपको **परदे की चकाचौंध और इतिहास** दिखाता है, तो दूसरा पाठ **गली की अंधेरी कोठरी की सच्चाई**। दोनों की तुलना से हर तथ्य लंबे समय तक याद रहता है।",
    "analogy_en": "One chapter reveals the **glamour and history of cinema**, while the other illuminates a **humble street-corner reality**. Comparing them anchors every fact cleanly.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारतीय चित्रपट (पाठ 5) बनाम अष्टावक्र (पाठ 6) — त्वरित तुलना",
      "title_en": "Indian Cinema (Ch 5) vs. Ashtavakra (Ch 6) — Quick Comparison",
      "headers_hi": [
        "बिंदु",
        "भारतीय चित्रपट (अमृतलाल नागर)",
        "अष्टावक्र (विष्णु प्रभाकर)"
      ],
      "headers_en": [
        "Aspect",
        "Indian Cinema (Amritlal Nagar)",
        "Ashtavakra (Vishnu Prabhakar)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लेखक व जन्म",
            "अमृतलाल नागर (1916, आगरा)",
            "विष्णु प्रभाकर (1912, मीरापुर, मुजफ्फरनगर)"
          ],
          "cells_en": [
            "Author & Birth",
            "Amritlal Nagar (1916, Agra)",
            "Vishnu Prabhakar (1912, Mirapur, UP)"
          ]
        },
        {
          "cells_hi": [
            "साहित्यिक विधा",
            "ऐतिहासिक लेख / निबंध",
            "मर्मस्पर्शी रेखाचित्र"
          ],
          "cells_en": [
            "Genre",
            "Historical essay / article",
            "Poignant character sketch"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय विषय",
            "मूक फिल्मों से सवाक् फिल्मों तक भारतीय सिनेमा का विकास",
            "दिव्यांग खोमचेवाले बालक का जीवन-संघर्ष व मातृ-ममता"
          ],
          "cells_en": [
            "Core Theme",
            "Evolution from silent films to talkies in India",
            "Struggle of a differently-abled boy & maternal love"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख नाम/पात्र",
            "ल्यूमियर बंधु, दादा साहब फाल्के, अर्देशिर ईरानी, सहगल",
            "अष्टावक्र, बूढ़ी माँ, कुल्फी वाला, लेखक"
          ],
          "cells_en": [
            "Key Figures",
            "Lumiere Bros, Phalke, Ardeshir Irani, K.L. Saigal",
            "Ashtavakra, aged mother, kulfi vendor, narrator"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख शब्द/तिथि",
            "1896 (वाटसन होटल), 1913 (राजा हरिश्चन्द्र), 1931 (आलमआरा)",
            "आठ स्थानों से टेढ़ा शरीर, चार की संख्या, कचालू-बतासे"
          ],
          "cells_en": [
            "Key Dates/Motifs",
            "1896 (Watson’s), 1913 (Harishchandra), 1931 (Alam Ara)",
            "Eight bends, count of four, chaat-pakodi tray"
          ]
        }
      ]
    },
    "concept_md_hi": "### भाषा और शिल्प की विशेषताएँ\n- **अमृतलाल नागर:** तथ्यात्मक, रोचक, सुबोध और इतिहास-संपन्न गद्य, जो जटिल तकनीकी विकास (मूक से सवाक्) को कहानी की तरह पठनीय बना देता है।\n- **विष्णु प्रभाकर:** करुणा से भीगी, चित्रात्मक और कोमल भाषा। अष्टावक्र की चाल का वर्णन (\"हिंडोले की तरह झूलता शरीर\") पाठक की आँखों के सामने जीवंत चित्र खींच देता है।",
    "concept_md_en": "### Prose Craft\n- **Amritlal Nagar:** Engaging, well-documented, lucid historical prose making cinema’s technical transition read like a story.\n- **Vishnu Prabhakar:** Tender, pictorial, deeply humane prose whose visual details evoke immediate compassion.",
    "exam_tip_hi": "सवाक् फिल्म **आलमआरा** के निर्देशक **अर्देशिर ईरानी** और मूक फिल्म **राजा हरिश्चन्द्र** के निर्माता **दादा साहब फाल्के** — दोनों नामों में कभी उलझन न रखें।",
    "exam_tip_en": "Never mix up the two pioneers: **Dadasaheb Phalke** = *Raja Harishchandra* (1913, Silent); **Ardeshir Irani** = *Alam Ara* (1931, Talkie).",
    "glossary_terms": [
      {
        "term_hi": "सवाक् क्रांति",
        "term_en": "Talkie Revolution",
        "pronunciation_hi": "स-वाक् क्रां-ति",
        "definition_hi": "1931 में बोलती फिल्मों के आगमन से भारतीय सिनेमा में आया ऐतिहासिक बदलाव।",
        "definition_en": "Historic shift brought to Indian cinema by sound films in 1931."
      },
      {
        "term_hi": "हिंडोला",
        "term_en": "Cradle / Swing",
        "pronunciation_hi": "हिं-डो-ला",
        "definition_hi": "झूला (लेखक ने अष्टावक्र की झूलती चाल की उपमा हिंडोले से दी है)।",
        "definition_en": "Swing — simile used for Ashtavakra’s swaying walk."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में पहली बार चलचित्र का प्रदर्शन कहाँ और कब हुआ था?",
      "q_en": "Where and when was the first film screening held in India?",
      "answer_hi": "**7 जुलाई 1896** को बंबई के **वाटसन होटल** में (ल्यूमियर ब्रदर्स द्वारा)।",
      "answer_en": "On **7 July 1896** at **Watson’s Hotel, Bombay** (by the Lumiere Brothers)."
    }
  },
  {
    "id": "hin9-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 5 और 6 के अभ्यास प्रश्नों के सटीक उत्तर नीचे सारणी व व्याख्या के रूप में दिए गए हैं ताकि आप बिना भटके पूरे अंक प्राप्त कर सकें।",
    "analogy_en": "Structured textbook exercise solutions and contextual explanations for Chapters 5 and 6 to maximize your exam score.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 5 व 6 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 5 & 6 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 5 · प्र.1: भारत में फिल्म निर्माण की प्रेरणा दादा साहब फाल्के को कैसे मिली?",
            "अंग्रेजी मूक फिल्म \"लाइफ ऑफ क्राइस्ट\" देखकर फाल्के के मन में भारतीय कथाओं को परदे पर लाने का स्वदेशी संकल्प जगा।",
            "Watching \"Life of Christ\" inspired Phalke to bring Indian stories to the screen."
          ],
          "cells_en": [
            "Ch 5 · Q1: What inspired Dadasaheb Phalke?",
            "\"लाइफ ऑफ क्राइस्ट\" देखकर भारतीय कथाओं पर फिल्म बनाने की प्रेरणा मिली।",
            "Watching \"Life of Christ\" sparked his dream of Swadeshi Indian cinema."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र.2: मूक फिल्मों के समय संगीत की व्यवस्था कैसे होती थी?",
            "सिनेमा हॉल में परदे के नीचे वाद्ययंत्र (हारमोनियम, तबला, वायलिन) बजाकर दृश्य के अनुकूल ध्वनि दी जाती थी।",
            "Live musicians played harmonium, tabla, and violin below the screen to match each scene."
          ],
          "cells_en": [
            "Ch 5 · Q2: How was music provided during silent films?",
            "हॉल में परदे के नीचे लाइव वाद्ययंत्र बजाए जाते थे।",
            "Live musicians played instruments below the screen during screenings."
          ]
        },
        {
          "cells_hi": [
            "पाठ 5 · प्र.3: सवाक् फिल्मों के आने से क्या परिवर्तन आया?",
            "सिनेमा को संवाद, गायन और लोकभाषाओं की शक्ति मिली; सामाजिक-राष्ट्रीय विषयों का प्रभाव कई गुना बढ़ गया।",
            "Talkies brought dialogue, music, and Indian languages, hugely widening cinema’s social reach."
          ],
          "cells_en": [
            "Ch 5 · Q3: What changed with the arrival of talkies?",
            "संवाद, गीत और भारतीय भाषाओं के प्रवेश से सिनेमा अत्यंत लोकप्रिय व प्रभावशाली हुआ।",
            "Dialogue, music, and Indian languages multiplied cinema’s popularity and social impact."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.1: बालक का नाम अष्टावक्र क्यों पड़ा?",
            "उसका शरीर जन्म से आठ स्थानों पर टेढ़ा-मेढ़ा था और चलते समय हिंडोले की तरह झूलता था, इसलिए लेखक ने उसे अष्टावक्र कहा।",
            "Because his limbs were curved in multiple places and his body swayed as he walked."
          ],
          "cells_en": [
            "Ch 6 · Q1: Why was the boy called Ashtavakra?",
            "टेढ़े-मेढ़े शरीर और झूलती चाल के कारण उसे अष्टावक्र कहा गया।",
            "His curved posture and swaying gait recalled the ancient sage Ashtavakra."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.2: अष्टावक्र अपनी जीविका कैसे चलाता था?",
            "वह गली-मोहल्लों में खोमचा लगाकर कचालू की चाट, मूँग की पकौड़ियाँ, दही के आलू और पानी के बतासे बेचता था।",
            "He carried a tray selling kachalu chaat, moong pakodis, dahi-aloo, and batasas."
          ],
          "cells_en": [
            "Ch 6 · Q2: How did Ashtavakra earn his living?",
            "खोमचे पर कचालू चाट, पकौड़ी, दही-आलू व बतासे बेचकर।",
            "By hawking chaat, pakodis, dahi-aloo, and batasas on a tray."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 · प्र.3: अष्टावक्र की माँ अपने बेटे के प्रति कैसी थी?",
            "वह अत्यंत गरीब व बूढ़ी होकर भी अष्टावक्र से अगाध प्रेम करती थी और उसके भविष्य की चिंता में सदैव घुलती रहती थी।",
            "Despite old age and poverty, she loved him deeply and worried constantly for his future."
          ],
          "cells_en": [
            "Ch 6 · Q3: Describe Ashtavakra’s mother.",
            "गरीब व वृद्ध होकर भी असीम ममतामयी और बेटे के भविष्य को लेकर चिंतित।",
            "Frail and poor, yet boundlessly loving and anxious for his well-being."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या\n1. **\"आलमआरा ने भारतीय चित्रपट को पहली बार वाणी दी और गीत-संगीत का नया द्वार खोला।\"** (*भारतीय चित्रपट*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 5 (अमृतलाल नागर)।\n   - **व्याख्या:** 14 मार्च 1931 को प्रदर्शित अर्देशिर ईरानी की *आलमआरा* ने मूक सिनेमा के युग को समाप्त कर संवाद और संगीत से समृद्ध आधुनिक भारतीय सिनेमा का श्रीगणेश किया।\n2. **\"उसके कोमल मन पर केवल चार की संख्या पत्थर की लकीर की तरह अंकित थी।\"** (*अष्टावक्र*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 6 (विष्णु प्रभाकर)।\n   - **व्याख्या:** अष्टावक्र का मानसिक विकास रुक गया था। उसे दुनियादारी या लाभ-हानि के जटिल गणित की समझ नहीं थी; वह अपनी निष्कपट सरलता में हर ग्राहक से केवल चार के हिसाब की बात करता था।",
    "concept_md_en": "### Key Contextual Explanations\n1. **\"Alam Ara gave voice to Indian cinema\"** (*Indian Cinema*): Released on 14 March 1931, Ardeshir Irani’s talkie ended the silent era and ushered in dialogue and iconic film music.\n2. **\"Only the number four was etched on his tender mind\"** (*Ashtavakra*): Innocent of shrewd commerce or arithmetic, Ashtavakra dealt with customers through childlike simplicity anchored around the number four.",
    "exam_tip_hi": "अष्टावक्र के उत्तर में यह अवश्य लिखें कि माँ के अत्यधिक लाड़ और गरीबी के कारण उसका मानसिक विकास रुक-सा गया था, जिससे उसका भोलापन और भी करुण हो गया।",
    "exam_tip_en": "Note in Ashtavakra answers that poverty plus overprotective maternal affection left him completely guileless.",
    "glossary_terms": [
      {
        "term_hi": "वाद्ययंत्र",
        "term_en": "Musical Instruments",
        "pronunciation_hi": "वाद्-य-यं-त्र",
        "definition_hi": "संगीत उत्पन्न करने वाले उपकरण (हारमोनियम, तबला, वायलिन आदि)।",
        "definition_en": "Instruments such as harmonium, tabla, and violin."
      },
      {
        "term_hi": "पत्थर की लकीर",
        "term_en": "Etched in Stone",
        "pronunciation_hi": "पत्-थर की ल-कीर",
        "definition_hi": "अमिट और पक्की बात जिसे बदला न जा सके।",
        "definition_en": "Something permanently fixed and unchangeable."
      }
    ],
    "quick_check": {
      "q_hi": "भारत की पहली सवाक् फिल्म \"आलमआरा\" का पहला गीत कौन-सा था?",
      "q_en": "What was the first song of India’s first talkie \"Alam Ara\"?",
      "answer_hi": "**\"दे दे खुदा के नाम पे प्यारे\"** (गायक: डब्ल्यू.एम. खान)।",
      "answer_en": "**\"De de khuda ke naam pe pyare\"** (sung by W.M. Khan)."
    }
  },
  {
    "id": "hin9-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "सिनेमा की तिथियों और अष्टावक्र के संवेदनशील प्रसंगों से प्रत्येक वार्षिक परीक्षा में निश्चित प्रश्न पूछे जाते हैं। नीचे पूरा प्रश्न बैंक है।",
    "analogy_en": "Cinema dates and Ashtavakra’s poignant moments are guaranteed exam questions. Master every row of this bank.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 5–6)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 5–6)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "भारत की पहली मूक फीचर फिल्म कौन-सी थी?",
            "राजा हरिश्चन्द्र (1913, दादा साहब फाल्के)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which was India’s first silent feature film?",
            "Raja Harishchandra (1913, Dadasaheb Phalke)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "भारत की पहली सवाक् (बोलती) फिल्म कौन-सी थी?",
            "आलमआरा (14 मार्च 1931, अर्देशिर ईरानी)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which was India’s first talkie film?",
            "Alam Ara (14 March 1931, Ardeshir Irani)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "भारतीय चित्रपट पाठ के लेखक कौन हैं?",
            "अमृतलाल नागर।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who authored the chapter Bharatiya Chitrapat?",
            "Amritlal Nagar."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "अष्टावक्र पाठ के लेखक व विधा क्या हैं?",
            "विष्णु प्रभाकर · विधा: रेखाचित्र।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Author and genre of Ashtavakra?",
            "Vishnu Prabhakar · Genre: Character Sketch."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "अष्टावक्र क्या-क्या बेचकर पेट पालता था?",
            "खोमचे पर कचालू की चाट, मूँग की पकौड़ियाँ, दही के आलू और पानी के बतासे।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "What did Ashtavakra sell for a living?",
            "Kachalu chaat, moong pakodis, dahi-aloo, and batasas on a tray."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "भारतीय सिनेमा के विकास या अष्टावक्र का चरित्र-चित्रण लिखें।",
            "1896–1913–1931–स्टूडियो युग / अष्टावक्र की दिव्यांगता, भोलापन, माँ का स्नेह व सामाजिक करुणा।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Evolution of Indian cinema OR Character sketch of Ashtavakra.",
            "1896–1913–1931–Studios / Ashtavakra’s disability, innocence, mother’s love & social empathy."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *दादा साहब फाल्के को भारतीय सिनेमा का जनक क्यों कहा जाता है?*\n   - **मॉडल उत्तर:** धुंडिराज गोविन्द (दादा साहब) फाल्के ने विपरीत आर्थिक परिस्थितियों में पत्नी के गहने बेचकर, स्वयं निर्देशन-निर्माण सीखकर 1913 में भारत की पहली पूर्ण मूक फीचर फिल्म **राजा हरिश्चन्द्र** बनाई और भारतीय फिल्म उद्योग की नींव रखी।\n2. **प्रश्न:** *अष्टावक्र पाठ से समाज को क्या संदेश मिलता है?*\n   - **मॉडल उत्तर:** यह पाठ समाज की संवेदनहीनता पर प्रहार करते हुए संदेश देता है कि दिव्यांग, निर्धन और असहाय व्यक्तियों का उपहास नहीं करना चाहिए, बल्कि उन्हें प्रेम, सम्मान और सुरक्षा प्रदान करनी चाहिए।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Why is Dadasaheb Phalke called the Father of Indian Cinema?* **Ans:** Overcoming immense financial hurdles, he pioneered indigenous filmmaking by creating India’s first full-length feature *Raja Harishchandra* (1913) and laying the foundation of the Indian film industry.\n2. **Q:** *What social message does Ashtavakra convey?* **Ans:** It critiques societal apathy and urges empathy, dignity, and active care for differently-abled and underprivileged individuals.",
    "exam_tip_hi": "OMR में **1896 (ल्यूमियर ब्रदर्स)**, **1913 (राजा हरिश्चन्द्र)** और **1931 (आलमआरा)** — इन तीन वर्षों का क्रम कभी न भूलें।",
    "exam_tip_en": "Never forget the chronological trio: **1896 (Lumiere)** -> **1913 (Raja Harishchandra)** -> **1931 (Alam Ara)**.",
    "glossary_terms": [
      {
        "term_hi": "प्रदर्शन",
        "term_en": "Public Screening",
        "pronunciation_hi": "प्र-दर-शन",
        "definition_hi": "दर्शकों के समक्ष फिल्म का पहला सार्वजनिक शो।",
        "definition_en": "Public exhibition of a motion picture."
      },
      {
        "term_hi": "संवेदनहीनता",
        "term_en": "Insensitivity / Apathy",
        "pronunciation_hi": "सं-वे-दन-हीन-ता",
        "definition_hi": "दूसरों की पीड़ा देखकर भी उदासीन बने रहने की वृत्ति।",
        "definition_en": "Indifference toward the suffering of others."
      }
    ],
    "quick_check": {
      "q_hi": "विष्णु प्रभाकर की किस प्रसिद्ध जीवनी को हिंदी साहित्य में अमर स्थान प्राप्त है?",
      "q_en": "Which famous biography by Vishnu Prabhakar holds an immortal place in Hindi literature?",
      "answer_hi": "**आवारा मसीहा** (बांग्ला कथाकार शरतचंद्र चट्टोपाध्याय की जीवनी)।",
      "answer_en": "**Awara Masiha** (biography of Bengali novelist Sarat Chandra Chattopadhyay)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "प्रथम प्रदर्शन",
      "fact_hi": "7 जुलाई 1896 — ल्यूमियर ब्रदर्स द्वारा बंबई के वाटसन होटल में भारत का पहला चलचित्र प्रदर्शन।",
      "fact_en": "7 July 1896 — First film screening in India by Lumiere Brothers at Watson’s Hotel, Bombay."
    },
    {
      "tag": "मूक से सवाक्",
      "fact_hi": "राजा हरिश्चन्द्र (1913, दादा साहब फाल्के — मूक) · आलमआरा (14 मार्च 1931, अर्देशिर ईरानी — सवाक्)।",
      "fact_en": "Raja Harishchandra (1913, Phalke — Silent) · Alam Ara (14 March 1931, Ardeshir Irani — Talkie)."
    },
    {
      "tag": "अष्टावक्र लेखक",
      "fact_hi": "विष्णु प्रभाकर (जन्म: 21 जून 1912, मीरापुर) · विधा: रेखाचित्र · प्रमुख कृति: आवारा मसीहा।",
      "fact_en": "Vishnu Prabhakar (b. 21 June 1912, Mirapur) · Genre: Sketch · Major work: Awara Masiha."
    },
    {
      "tag": "अष्टावक्र मुख्य तथ्य",
      "fact_hi": "खोमचे पर कचालू चाट-पकौड़ी-बतासे बेचना · केवल \"चार\" की संख्या का ज्ञान · माँ की असीम ममता।",
      "fact_en": "Hawked chaat-pakodi-batasa · Fixed on count \"four\" · Aged mother’s unconditional love."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र आलमआरा (1931) और राजा हरिश्चन्द्र (1913) के निर्माता को आपस में बदल देते हैं।",
      "mistake_en": "Swapping creators of Alam Ara and Raja Harishchandra.",
      "fix_hi": "राजा हरिश्चन्द्र = दादा साहब फाल्के (1913); आलमआरा = अर्देशिर ईरानी (1931)।",
      "fix_en": "Raja Harishchandra = Phalke (1913); Alam Ara = Ardeshir Irani (1931)."
    },
    {
      "mistake_hi": "अष्टावक्र पाठ की विधा को निबंध लिख देना।",
      "mistake_en": "Labelling Ashtavakra as an essay.",
      "fix_hi": "अष्टावक्र एक मर्मस्पर्शी **रेखाचित्र** है।",
      "fix_en": "Ashtavakra is a poignant **Character Sketch (Rekhachitra)**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मूक फिल्मों से सवाक् फिल्मों तक भारतीय सिनेमा का विकास",
      "topic_en": "Evolution of Indian cinema from silent era to talkies",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "अष्टावक्र का चरित्र-चित्रण व माँ की ममता",
      "topic_en": "Character sketch of Ashtavakra & maternal compassion",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch3',
  2,
  'छात्र भारतीय सिनेमा के ऐतिहासिक पड़ावों (1896, 1913, 1931) को क्रमबद्ध बता सकेंगे तथा अष्टावक्र रेखाचित्र के माध्यम से दिव्यांग व्यक्तियों के प्रति करुणा और समावेशी दृष्टि विकसित करेंगे।',
  'Students will chronologically trace Indian cinema’s milestones (1896, 1913, 1931) and cultivate empathy and inclusion toward differently-abled people through Ashtavakra.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "भारतीय चित्रपट — 1896 से 1931 तक समयरेखा व सामाजिक भूमिका",
    "phase_en": "Indian Cinema — 1896–1931 Timeline & Social Role",
    "teacher_action_hi": "ब्लैकबोर्ड पर तीन बॉक्स बनाएँ: 1896 (ल्यूमियर), 1913 (फाल्के — राजा हरिश्चन्द्र), 1931 (ईरानी — आलमआरा)। अमृतलाल नागर के लेख से दादा साहब फाल्के का संघर्ष कहानी की तरह सुनाएँ।",
    "teacher_action_en": "Draw three boxes on the board: 1896, 1913, and 1931. Narrate Dadasaheb Phalke’s inspiring struggle from Amritlal Nagar’s essay.",
    "student_check_hi": "तीन छात्रों से मूक व सवाक् की पहली फिल्मों और उनके वर्षों के नाम पूछें।",
    "student_check_en": "Cold-call three students for the first silent and first talkie films and their years."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "अष्टावक्र — संवेदनशील पठन व समावेशी समाज पर चर्चा",
    "phase_en": "Ashtavakra — Empathetic Reading & Inclusive Society Discussion",
    "teacher_action_hi": "अष्टावक्र और उसकी बूढ़ी माँ के अंशों का भावपूर्ण पठन करें। ब्लैकबोर्ड पर अष्टावक्र की चार प्रमुख विशेषताएँ लिखें और 2M व 5M उत्तर का अभ्यास कराएँ।",
    "teacher_action_en": "Read key passages on Ashtavakra and his mother expressively. List four character traits on the board and guide 2M/5M practice.",
    "student_check_hi": "छात्रों से पूछें: \"अष्टावक्र को केवल चार की संख्या क्यों याद थी?\" और \"दिव्यांग मित्रों के प्रति हमारा व्यवहार कैसा हो?\"",
    "student_check_en": "Ask students why Ashtavakra remembered only four and how we should support differently-abled peers."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 3 (पाठ 5 व 6)",
    "heading_en": "Blackboard Master Box — Prose Unit 3 (Ch 5 & 6)",
    "points_hi": [
      "भारतीय चित्रपट: अमृतलाल नागर (1916, आगरा) · विधा: ऐतिहासिक लेख",
      "7 जुलाई 1896: वाटसन होटल (ल्यूमियर) · 1913: राजा हरिश्चन्द्र (फाल्के) · 14 मार्च 1931: आलमआरा (अर्देशिर ईरानी)",
      "अष्टावक्र: विष्णु प्रभाकर (1912, मीरापुर) · विधा: रेखाचित्र · प्रसिद्ध कृति: आवारा मसीहा",
      "अष्टावक्र: खोमचे पर चाट-पकौड़ी-बतासे, संख्या \"चार\", बूढ़ी माँ की ममता व करुणा का संदेश"
    ],
    "points_en": [
      "Bharatiya Chitrapat: Amritlal Nagar (1916, Agra) · Historical essay",
      "1896: Watson’s Hotel (Lumiere) · 1913: Raja Harishchandra (Phalke) · 1931: Alam Ara (Irani)",
      "Ashtavakra: Vishnu Prabhakar (1912, Mirapur) · Character sketch · Famous work: Awara Masiha",
      "Ashtavakra: Chaat-pakodi tray, number \"four\", aged mother’s love & social empathy"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मूक अभिनय बनाम सवाक् संवाद — 5-मिनट कक्षा प्रयोग",
    "title_en": "Silent Mime vs. Talkie Dialogue — 5-Min Classroom Demo",
    "materials_hi": "शून्य लागत — केवल कक्षा का मंच",
    "materials_en": "Zero cost — open classroom space",
    "steps_hi": "दो छात्रों से एक छोटा दृश्य (जैसे स्कूल में मित्र की मदद करना) पहले बिना बोले (मूक) और फिर संवाद के साथ (सवाक्) प्रस्तुत कराएँ। इससे मूक से सवाक् सिनेमा का अंतर तुरंत स्पष्ट हो जाएगा।",
    "steps_en": "Have two students act a short helping scene first silently (mime) and then with dialogue (talkie) to feel the 1931 cinematic shift firsthand."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारतीय सिनेमा की 5 प्रमुख तिथियाँ (1896, 1912, 1913, 1931, 1930-40) और उनके महत्व की सूची बनाएँ।",
    "task_en": "List 5 key cinema milestones and their significance."
  },
  {
    "level": "BOARD",
    "task_hi": "\"बालक का नाम अष्टावक्र क्यों पड़ा?\" और \"मूक फिल्मों में संगीत कैसे बजता था?\" — दोनों के 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Ashtavakra’s name and live music in silent cinema."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"अष्टावक्र रेखाचित्र में निहित मानवीय करुणा और समाज की संवेदनहीनता\" पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark answer on human compassion vs. social apathy in Ashtavakra."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि \"आलमआरा\" भारत की पहली फिल्म थी।",
    "misconception_en": "Students assume Alam Ara was India’s very first film.",
    "correction_hi": "स्पष्ट करें: पहली मूक फीचर फिल्म **राजा हरिश्चन्द्र (1913)** थी, जबकि **आलमआरा (1931)** पहली **सवाक् (बोलती)** फिल्म थी।",
    "correction_en": "Clarify: *Raja Harishchandra* (1913) was the first silent feature; *Alam Ara* (1931) was the first talkie."
  },
  {
    "misconception_hi": "छात्र अष्टावक्र को पौराणिक ऋषि समझकर उत्तर लिख देते हैं।",
    "misconception_en": "Students write about the ancient sage instead of the boy in the chapter.",
    "correction_hi": "बताएँ कि पाठ का अष्टावक्र एक गरीब, दिव्यांग खोमचेवाला बालक है जिसकी टेढ़ी शारीरिक बनावट के कारण लेखक ने उसे यह नाम दिया।",
    "correction_en": "Clarify that the chapter depicts a poor, differently-abled street-vendor boy named after the sage due to his curved limbs."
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
    '10000025-0003-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'भारतीय सिनेमा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'भारतीय चित्रपट की तीन सबसे प्रमुख तिथियाँ और निर्माता दोहराएँ।',
    'Recall the three key dates and pioneers of Indian cinema.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1896, 1913 और 1931 — भारतीय सिनेमा के इन तीनों वर्षों का ऐतिहासिक महत्व बताएँ।",
  "front_en": "State the significance of 1896, 1913, and 1931 in Indian cinema.",
  "back_hi": "1896: वाटसन होटल में ल्यूमियर ब्रदर्स का प्रथम प्रदर्शन · 1913: दादा साहब फाल्के की पहली मूक फिल्म \"राजा हरिश्चन्द्र\" · 14 मार्च 1931: अर्देशिर ईरानी की पहली सवाक् फिल्म \"आलमआरा\"।",
  "back_en": "1896: Lumiere screening at Watson’s Hotel · 1913: Phalke’s silent \"Raja Harishchandra\" · 14 March 1931: Ardeshir Irani’s talkie \"Alam Ara.\"",
  "pronunciation_hi": "दा-दा सा-हब फाल्-के · अर्-दे-शिर ई-रा-नी",
  "mnemonic_hi": "ट्रिक: 13 में राजा मूक, 31 में आलम बोला (1913 ↔ 1931 अंक पलटें)!",
  "mnemonic_en": "Tip: Flip digits 13 -> 31: 1913 Raja silent, 1931 Alam Ara spoke!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'अष्टावक्र फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'अष्टावक्र के लेखक, विधा, पेशा और प्रमुख संख्या को याद करें।',
    'Recall the author, genre, trade, and key number of Ashtavakra.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "अष्टावक्र — लेखक, विधा, खोमचे का सामान और उसके मन पर अंकित संख्या बताएँ।",
  "front_en": "Ashtavakra — Author, genre, items sold on his tray, and fixed number.",
  "back_hi": "लेखक: विष्णु प्रभाकर (जन्म 1912) · विधा: रेखाचित्र · खोमचा: कचालू चाट, मूँग की पकौड़ी, दही-आलू, बतासे · अंकित संख्या: चार (4)।",
  "back_en": "Author: Vishnu Prabhakar (b. 1912) · Genre: Sketch · Sold: Kachalu chaat, moong pakodi, dahi-aloo, batasas · Fixed number: Four (4).",
  "pronunciation_hi": "विष्-णु प्र-भा-कर · अष्-टा-व-क्र",
  "mnemonic_hi": "ट्रिक: विष्णु प्रभाकर का रेखाचित्र — आठ मोड़ वाला शरीर, चार बतासे का हिसाब!",
  "mnemonic_en": "Tip: Eight bends in body, count of four on his mind!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'पाठ 5–6 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each item in Column A with its correct match in Column B:',
    NULL, NULL,
    'फिल्म इतिहास के प्रमुख नामों और अष्टावक्र के लेखक को सही जोड़ें।', 'Pair cinema milestones and Ashtavakra facts accurately.',
    'दादा साहब फाल्के = राजा हरिश्चन्द्र (1913), अर्देशिर ईरानी = आलमआरा (1931), अमृतलाल नागर = भारतीय चित्रपट, विष्णु प्रभाकर = अष्टावक्र।', 'Each pair matches Chapters 5 and 6 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 5 व 6 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 5 and 6",
  "pairs": [
    {
      "id": "h9c3-m1",
      "left_hi": "दादा साहब फाल्के",
      "left_en": "Dadasaheb Phalke",
      "right_hi": "राजा हरिश्चन्द्र (1913, प्रथम मूक फिल्म)",
      "right_en": "Raja Harishchandra (1913, first silent feature)"
    },
    {
      "id": "h9c3-m2",
      "left_hi": "अर्देशिर ईरानी",
      "left_en": "Ardeshir Irani",
      "right_hi": "आलमआरा (1931, प्रथम सवाक् फिल्म)",
      "right_en": "Alam Ara (1931, first talkie film)"
    },
    {
      "id": "h9c3-m3",
      "left_hi": "अमृतलाल नागर",
      "left_en": "Amritlal Nagar",
      "right_hi": "भारतीय चित्रपट पाठ के लेखक",
      "right_en": "Author of Bharatiya Chitrapat"
    },
    {
      "id": "h9c3-m4",
      "left_hi": "विष्णु प्रभाकर",
      "left_en": "Vishnu Prabhakar",
      "right_hi": "अष्टावक्र रेखाचित्र व आवारा मसीहा के लेखक",
      "right_en": "Author of Ashtavakra and Awara Masiha"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'आलमआरा से जुड़ा ऐतिहासिक वाक्य सही क्रम में जोड़ें:',
    'Arrange the historical sentence on Alam Ara in exact order:',
    NULL, NULL,
    '"आलमआरा भारत" से आरंभ कर "थी" पर समाप्त करें।', 'Start with "आलमआरा भारत" and finish with "थी".',
    'सही वाक्य: "आलमआरा भारत की पहली बोलती हुई सवाक् फिल्म थी"।', 'Correct sentence: "आलमआरा भारत की पहली बोलती हुई सवाक् फिल्म थी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रथम सवाक् फिल्म का ऐतिहासिक वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence about India’s first talkie",
  "grammar_formula": "कर्ता (आलमआरा) + संबंध पदबंध (भारत की पहली) + विशेषण + संज्ञा + क्रिया",
  "tokens": [
    "आलमआरा",
    "भारत",
    "की",
    "पहली",
    "बोलती",
    "हुई",
    "सवाक्",
    "फिल्म",
    "थी"
  ],
  "distractors": [
    "मूक",
    "अंतिम"
  ],
  "correct_sentence": "आलमआरा भारत की पहली बोलती हुई सवाक् फिल्म थी",
  "pronunciation_hi": "आ-लम-आ-रा भा-रत की पह-ली बोल-ती हु-ई स-वाक् फ़िल्म थी"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'अष्टावक्र पाठ का मानवीय संदेश वाला वाक्य क्रमबद्ध बनाएँ:',
    'Assemble the human empathy sentence from Ashtavakra in order:',
    NULL, NULL,
    '"हमें दिव्यांग" से शुरू करें और "करना चाहिए" पर समाप्त करें।', 'Begin with "हमें दिव्यांग" and end with "करना चाहिए".',
    'सही वाक्य: "हमें दिव्यांग और निर्धन व्यक्तियों के प्रति करुणा का व्यवहार करना चाहिए"।', 'Correct sentence: "हमें दिव्यांग और निर्धन व्यक्तियों के प्रति करुणा का व्यवहार करना चाहिए".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "दिव्यांग-संवेदनशीलता का सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence expressing empathy for differently-abled people",
  "grammar_formula": "कर्ता (हमें) + संबंध पदबंध + कर्म (करुणा का व्यवहार) + क्रिया (करना चाहिए)",
  "tokens": [
    "हमें",
    "दिव्यांग",
    "और",
    "निर्धन",
    "व्यक्तियों",
    "के",
    "प्रति",
    "करुणा",
    "का",
    "व्यवहार",
    "करना",
    "चाहिए"
  ],
  "distractors": [
    "उपहास",
    "घृणा"
  ],
  "correct_sentence": "हमें दिव्यांग और निर्धन व्यक्तियों के प्रति करुणा का व्यवहार करना चाहिए",
  "pronunciation_hi": "ह-में दिव्-यांग और निर्-धन व्‍यक्-ति-यों के प्र-ति क-रु-णा का व्‍य-व-हार कर-ना चा-हि-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "दादा साहब फाल्के को भारतीय सिनेमा का जनक क्यों कहा जाता है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "Why is Dadasaheb Phalke called the Father of Indian Cinema?"',
    NULL, NULL,
    '1913 में राजा हरिश्चन्द्र के स्वदेशी निर्माण और भारतीय फिल्म उद्योग की नींव दोनों का उल्लेख देखें।', 'Look for the response citing Raja Harishchandra (1913) and founding indigenous filmmaking.',
    'दादा साहब फाल्के ने सीमित साधनों में 1913 में पहली पूर्ण भारतीय मूक फीचर फिल्म "राजा हरिश्चन्द्र" बनाकर स्वदेशी फिल्म उद्योग की नींव रखी।', 'Phalke created India’s first indigenous silent feature "Raja Harishchandra" (1913) and laid the foundation of Indian cinema.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: दादा साहब फाल्के का योगदान (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Dadasaheb Phalke’s Legacy (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि उन्होंने 1931 में भारत की पहली बोलती हुई फिल्म आलमआरा का निर्देशन किया था।",
      "label_en": "Because he directed India’s first talkie Alam Ara in 1931."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि वे फ्रांस से आए थे और बंबई के वाटसन होटल में पहली बार प्रोजेक्टर लाए थे।",
      "label_en": "Because he came from France and brought the first projector to Watson’s Hotel."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "उन्होंने कठिन आर्थिक संघर्ष के बीच 1913 में भारत की पहली पूर्ण मूक फीचर फिल्म \"राजा हरिश्चन्द्र\" का निर्माण कर स्वदेशी फिल्म उद्योग की नींव रखी।",
      "label_en": "Overcoming great hardship, he produced India’s first full-length silent feature \"Raja Harishchandra\" in 1913 and founded the indigenous Indian film industry."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि वे केवल विदेशी अंग्रेजी फिल्मों का भारत में आयात करते थे।",
      "label_en": "Because he only imported foreign films into India."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'भारतीय चित्रपट — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"भारतीय चित्रपट : मूक फिल्मों से सवाक् फिल्मों तक" पाठ के लेखक कौन हैं?',
    'Who wrote the chapter "Bharatiya Chitrapat: Mook Filmon se Savak Filmon tak"?',
    $json$[{"key":"A","text_hi":"अमृतलाल नागर","text_en":"Amritlal Nagar"},{"key":"B","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"C","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"D","text_hi":"रामकुमार","text_en":"Ramkumar"}]$json$::jsonb, 'A',
    'वे "अमृत और विष" तथा "मानस का हंस" के प्रसिद्ध रचनाकार हैं।', 'He also authored "Amrit aur Vish" and "Manas ka Hans."',
    'अमृतलाल नागर इस ऐतिहासिक लेख के रचनाकार हैं।', 'Amritlal Nagar authored this essay on Indian cinema.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'प्रथम मूक फिल्म', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'दादा साहब फाल्के द्वारा 1913 ई. में निर्मित भारत की पहली पूर्ण मूक फीचर फिल्म कौन-सी थी?',
    'Which was India’s first full-length silent feature film made by Dadasaheb Phalke in 1913?',
    $json$[{"key":"A","text_hi":"आलमआरा","text_en":"Alam Ara"},{"key":"B","text_hi":"राजा हरिश्चन्द्र","text_en":"Raja Harishchandra"},{"key":"C","text_hi":"देवदास","text_en":"Devdas"},{"key":"D","text_hi":"अछूत कन्या","text_en":"Achhut Kanya"}]$json$::jsonb, 'B',
    'यह सत्यवादी पौराणिक सम्राट के जीवन पर आधारित थी।', 'It was based on the legendary truthful king of Indian mythology.',
    '3 मई 1913 को प्रदर्शित "राजा हरिश्चन्द्र" भारत की पहली पूर्ण मूक फीचर फिल्म थी।', 'Released on 3 May 1913, "Raja Harishchandra" was India’s first silent feature film.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'प्रथम सवाक् फिल्म', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत की पहली सवाक् (बोलती हुई) फिल्म "आलमआरा" किस वर्ष प्रदर्शित हुई थी?',
    'In which year was India’s first talkie film "Alam Ara" released?',
    $json$[{"key":"A","text_hi":"1913 ई.","text_en":"1913"},{"key":"B","text_hi":"1921 ई.","text_en":"1921"},{"key":"C","text_hi":"1931 ई.","text_en":"1931"},{"key":"D","text_hi":"1947 ई.","text_en":"1947"}]$json$::jsonb, 'C',
    'यह 14 मार्च के दिन बंबई के मैजेस्टिक सिनेमा में प्रदर्शित हुई थी।', 'It premiered on 14 March at Majestic Cinema, Bombay.',
    '14 मार्च 1931 को अर्देशिर ईरानी की "आलमआरा" भारत की पहली सवाक् फिल्म बनी।', 'Ardeshir Irani’s "Alam Ara" premiered on 14 March 1931.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'अष्टावक्र — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"अष्टावक्र" शीर्षक मार्मिक रेखाचित्र के रचनाकार कौन हैं?',
    'Who wrote the poignant character sketch "Ashtavakra"?',
    $json$[{"key":"A","text_hi":"शिवपूजन सहाय","text_en":"Shivpujan Sahay"},{"key":"B","text_hi":"अनुपम मिश्र","text_en":"Anupam Mishra"},{"key":"C","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"D","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"}]$json$::jsonb, 'D',
    'वे "आवारा मसीहा" और "अर्धनारीश्वर" के प्रसिद्ध लेखक हैं।', 'He is also the famed author of "Awara Masiha."',
    'विष्णु प्रभाकर "अष्टावक्र" रेखाचित्र के लेखक हैं।', 'Vishnu Prabhakar authored the sketch "Ashtavakra."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'अष्टावक्र की अंकित संख्या', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'अष्टावक्र के कोमल मन पर हिसाब के नाम पर कौन-सी एक संख्या पत्थर की लकीर की तरह अंकित थी?',
    'Which single number stayed permanently etched in Ashtavakra’s simple mind?',
    $json$[{"key":"A","text_hi":"चार","text_en":"Four"},{"key":"B","text_hi":"आठ","text_en":"Eight"},{"key":"C","text_hi":"दस","text_en":"Ten"},{"key":"D","text_hi":"दो","text_en":"Two"}]$json$::jsonb, 'A',
    'वह हर चीज़ (बतासे, पकौड़ियाँ) इसी संख्या में गिनता था।', 'He counted batasas and pakodis in this exact number.',
    'हिसाब न जानने के कारण अष्टावक्र के मन पर केवल "चार" की संख्या अंकित थी।', 'Unable to calculate, Ashtavakra remembered only the number "four."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'वाटसन होटल प्रदर्शन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '7 जुलाई 1896 को बंबई के वाटसन होटल में भारत का पहला चलचित्र प्रदर्शन किसने किया था?',
    'Who held India’s first film screening at Watson’s Hotel in Bombay on 7 July 1896?',
    $json$[{"key":"A","text_hi":"थॉमस एडिसन","text_en":"Thomas Edison"},{"key":"B","text_hi":"ल्यूमियर ब्रदर्स","text_en":"Lumiere Brothers"},{"key":"C","text_hi":"चार्ली चैप्लिन","text_en":"Charlie Chaplin"},{"key":"D","text_hi":"हिमांशु राय","text_en":"Himanshu Rai"}]$json$::jsonb, 'B',
    'वे फ्रांस के दो आविष्कारक भाई थे।', 'They were two pioneering French inventor brothers.',
    'फ्रांस के ल्यूमियर ब्रदर्स के प्रतिनिधि ने 7 जुलाई 1896 को बंबई के वाटसन होटल में पहला चलचित्र दिखाया।', 'Representatives of France’s Lumiere Brothers screened the first films at Watson’s Hotel in 1896.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'अष्टावक्र की विधा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'विष्णु प्रभाकर द्वारा रचित "अष्टावक्र" किस साहित्यिक विधा की रचना है?',
    'To which literary genre does Vishnu Prabhakar’s "Ashtavakra" belong?',
    $json$[{"key":"A","text_hi":"यात्रा-वृत्तांत","text_en":"Travelogue"},{"key":"B","text_hi":"व्यंग्य निबंध","text_en":"Satirical Essay"},{"key":"C","text_hi":"रेखाचित्र","text_en":"Character Sketch (Rekhachitra)"},{"key":"D","text_hi":"एकांकी नाटक","text_en":"One-Act Play"}]$json$::jsonb, 'C',
    'इसमें शब्दों की सजीव रेखाओं से एक पात्र का मर्मस्पर्शी चित्र खींचा गया है।', 'It draws a vivid word-portrait of a real-life character.',
    '"अष्टावक्र" हिंदी का अत्यंत संवेदनशील रेखाचित्र है।', '"Ashtavakra" is classified as a poignant literary character sketch (Rekhachitra).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'आलमआरा निर्देशक', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'इंपीरियल फिल्म कंपनी के बैनर तले पहली सवाक् फिल्म "आलमआरा" के निर्देशक कौन थे?',
    'Who directed India’s first talkie "Alam Ara" under the Imperial Film Company banner?',
    $json$[{"key":"A","text_hi":"दादा साहब फाल्के","text_en":"Dadasaheb Phalke"},{"key":"B","text_hi":"वी. शांताराम","text_en":"V. Shantaram"},{"key":"C","text_hi":"देवकी बोस","text_en":"Debaki Bose"},{"key":"D","text_hi":"अर्देशिर ईरानी","text_en":"Ardeshir Irani"}]$json$::jsonb, 'D',
    'इन्होंने 1931 में भारतीय परदे को पहली बार वाणी दी।', 'He gave Indian cinema its first spoken voice in 1931.',
    'अर्देशिर ईरानी ने 1931 में भारत की पहली सवाक् फिल्म "आलमआरा" का निर्माण-निर्देशन किया।', 'Ardeshir Irani produced and directed "Alam Ara" in 1931.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'Exam Pool: फाल्के को प्रेरणा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'किस विदेशी मूक फिल्म को देखकर दादा साहब फाल्के के मन में भारतीय फिल्म बनाने की प्रेरणा जगी?',
    'Watching which foreign silent film inspired Dadasaheb Phalke to make an Indian film?',
    $json$[{"key":"A","text_hi":"लाइफ ऑफ क्राइस्ट","text_en":"The Life of Christ"},{"key":"B","text_hi":"मॉडर्न टाइम्स","text_en":"Modern Times"},{"key":"C","text_hi":"द ग्रेट ट्रेन रॉबरी","text_en":"The Great Train Robbery"},{"key":"D","text_hi":"सिटी लाइट्स","text_en":"City Lights"}]$json$::jsonb, 'A',
    'यह ईसा मसीह के जीवन पर आधारित एक धार्मिक मूक फिल्म थी।', 'It was a silent biographical film on the life of Christ.',
    '"लाइफ ऑफ क्राइस्ट" देखते हुए फाल्के को राम और कृष्ण की कथाएँ परदे पर लाने का विचार आया।', 'Watching "The Life of Christ" inspired Phalke to bring Indian epics to the silver screen.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'Exam Pool: अष्टावक्र की चाल की उपमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'विष्णु प्रभाकर ने अष्टावक्र के झूलते हुए शरीर की उपमा किससे दी है?',
    'To what does Vishnu Prabhakar compare Ashtavakra’s swaying body as he walks?',
    $json$[{"key":"A","text_hi":"नाव की पतवार से","text_en":"An oar of a boat"},{"key":"B","text_hi":"हिंडोले (झूले) से","text_en":"A swing / cradle (Hindola)"},{"key":"C","text_hi":"नदी की धार से","text_en":"A river current"},{"key":"D","text_hi":"पेड़ की टहनी से","text_en":"A tree branch"}]$json$::jsonb, 'B',
    'सावन में जिस पर झूला जाता है।', 'Something people swing on during the monsoon.',
    'लेखक लिखते हैं कि चलते समय अष्टावक्र का शरीर हिंडोले की तरह झूलता था।', 'The narrator describes Ashtavakra’s body swaying like a swing (hindola) when he walked.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'Exam Pool: आलमआरा का प्रथम गीत', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'भारतीय सिनेमा का पहला फिल्मी गीत "दे दे खुदा के नाम पे प्यारे" किस फिल्म में था?',
    'In which film did Indian cinema’s first song "De de khuda ke naam pe pyare" appear?',
    $json$[{"key":"A","text_hi":"राजा हरिश्चन्द्र","text_en":"Raja Harishchandra"},{"key":"B","text_hi":"पुंडलिक","text_en":"Pundalik"},{"key":"C","text_hi":"आलमआरा","text_en":"Alam Ara"},{"key":"D","text_hi":"किस्मत","text_en":"Kismet"}]$json$::jsonb, 'C',
    'यह 1931 की पहली बोलती हुई फिल्म थी।', 'It was India’s 1931 landmark first talkie.',
    '"आलमआरा" में डब्ल्यू.एम. खान द्वारा गाया गया यह गीत भारतीय सिनेमा का पहला गीत था।', 'Sung by W.M. Khan in "Alam Ara," it became Indian cinema’s first recorded song.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'Exam Pool: आवारा मसीहा जीवनी', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'विष्णु प्रभाकर की विश्वप्रसिद्ध कृति "आवारा मसीहा" किस महान साहित्यकार की जीवनी है?',
    'Vishnu Prabhakar’s celebrated biography "Awara Masiha" depicts the life of which great writer?',
    $json$[{"key":"A","text_hi":"मुंशी प्रेमचंद","text_en":"Munshi Premchand"},{"key":"B","text_hi":"रवीन्द्रनाथ टैगोर","text_en":"Rabindranath Tagore"},{"key":"C","text_hi":"सूर्यकांत त्रिपाठी निराला","text_en":"Suryakant Tripathi Nirala"},{"key":"D","text_hi":"शरतचंद्र चट्टोपाध्याय","text_en":"Sarat Chandra Chattopadhyay"}]$json$::jsonb, 'D',
    'वे "देवदास" और "श्रीकांत" के अमर बांग्ला कथाकार हैं।', 'He was the immortal Bengali author of "Devdas."',
    'विष्णु प्रभाकर ने 14 वर्षों के शोध से बांग्ला कथाकार शरतचंद्र चट्टोपाध्याय की कालजयी जीवनी "आवारा मसीहा" लिखी।', 'Vishnu Prabhakar spent 14 years researching Sarat Chandra Chattopadhyay’s life for "Awara Masiha."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'अष्टावक्र के निवास-स्थान और उसकी शारीरिक बनावट का संक्षिप्त परिचय दें।',
    'Briefly describe Ashtavakra’s living conditions and physical appearance.',
    NULL, NULL,
    'अट्टालिकाओं के पीछे की अंधेरी कोठरी और टेढ़े-मेढ़े झूलते शरीर का उल्लेख करें।', 'Mention the dark room behind rich mansions and his curved, swaying posture.',
    NULL, NULL,
    'विष्णु प्रभाकर के रेखाचित्र *अष्टावक्र* में बालक का जीवन अभाव और करुणा से भरा है:
1. **निवास-स्थान:** अष्टावक्र अपनी बूढ़ी माँ के साथ धनी खजांचियों की विशाल अट्टालिकाओं के पीछे बनी एक छोटी, अंधेरी और बदबूदार कोठरी में रहता था।
2. **शारीरिक बनावट:** उसका शरीर जन्म से ही आठ जगह से टेढ़ा-मेढ़ा था, चलते समय वह हिंडोले की तरह झूलता था और स्पष्ट बोल भी नहीं पाता था — इसी कारण लेखक ने उसे "अष्टावक्र" नाम दिया।', 'In Vishnu Prabhakar’s sketch *Ashtavakra*, the boy lives amid stark poverty and hardship:
1. **Living Space:** He lived with his aged mother in a small, dark, damp tenement behind the grand mansions of wealthy treasurers.
2. **Physical Appearance:** Curved in his limbs from birth, his body swayed like a swing as he walked and his speech was unclear — earning him the name "Ashtavakra."',
    $json$[{"cue_hi":"खजांचियों की अट्टालिकाओं के पीछे अंधेरी कोठरी","cue_en":"Dark tenement behind wealthy mansions"},{"cue_hi":"आठ जगह टेढ़ा शरीर, हिंडोले जैसी झूलती चाल","cue_en":"Curved limbs and swaying gait"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अंधेरी-छोटी कोठरी व बूढ़ी माँ के साथ निवास का उल्लेख","criterion_en":"Describing the dark room with his aged mother"},{"step_no":2,"marks":1,"criterion_hi":"टेढ़ी शारीरिक बनावट व अष्टावक्र नामकरण का कारण","criterion_en":"Explaining his curved body and why he was called Ashtavakra"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0003-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch3', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'अमृतलाल नागर के लेख के आधार पर भारत में मूक फिल्मों से सवाक् फिल्मों तक के विकास-क्रम का वर्णन करें।',
    'Based on Amritlal Nagar’s essay, trace the evolution of Indian cinema from silent films to talkies.',
    NULL, NULL,
    'चार चरणों में लिखें: 1896 का प्रथम प्रदर्शन, 1913 की राजा हरिश्चन्द्र, 1931 की आलमआरा क्रांति और सामाजिक स्टूडियो युग।', 'Cover four stages: 1896 screening, 1913 Raja Harishchandra, 1931 Alam Ara talkie revolution, and the social studio era.',
    NULL, NULL,
    'प्रख्यात साहित्यकार **अमृतलाल नागर** ने *भारतीय चित्रपट : मूक फिल्मों से सवाक् फिल्मों तक* में भारतीय सिनेमा की गौरवशाली यात्रा को चार प्रमुख चरणों में स्पष्ट किया है:
1. **भारत में चलचित्र का आगमन (1896):** 7 जुलाई 1896 को फ्रांस के **ल्यूमियर ब्रदर्स** ने बंबई के वाटसन होटल में पहली बार लघु मूक फिल्में दिखाईं, जिनसे भारतीय दर्शकों में अभूतपूर्व कौतूहल जगा।
2. **मूक फिल्मों का स्वदेशी आरंभ (1913):** *लाइफ ऑफ क्राइस्ट* देखकर प्रेरित हुए **दादा साहब फाल्के** ने कठिन संघर्ष के बाद 3 मई 1913 को भारत की पहली पूर्ण मूक फीचर फिल्म **राजा हरिश्चन्द्र** बनाई। मूक युग में हॉल में परदे के नीचे लाइव वाद्ययंत्र बजाकर दृश्य को प्रभावशाली बनाया जाता था।
3. **सवाक् फिल्मों की क्रांति (1931):** **14 मार्च 1931** को **अर्देशिर ईरानी** द्वारा निर्देशित पहली बोलती फिल्म **आलमआरा** के प्रदर्शन ने सिनेमा को संवाद, भाषा और मधुर संगीत (*दे दे खुदा के नाम पे प्यारे*) की नई शक्ति दी।
4. **स्टूडियो युग और सामाजिक चेतना:** इसके बाद कलकत्ता के **न्यू थिएटर्स**, पूना के **प्रभात** और बंबई के **बॉम्बे टॉकीज** जैसे स्टूडियो ने *अछूत कन्या*, *देवदास* और *पड़ोसी* जैसी फिल्मों द्वारा भारतीय सिनेमा को राष्ट्रीय एकता और सामाजिक सुधार का सशक्त माध्यम बना दिया।', 'In *Bharatiya Chitrapat*, **Amritlal Nagar** traces the evolution of Indian cinema across four defining stages:
1. **Arrival of Cinema (1896):** On 7 July 1896, France’s **Lumiere Brothers** staged India’s first film show at Watson’s Hotel, Bombay, sparking immense public wonder.
2. **Birth of Indigenous Silent Cinema (1913):** Inspired by *The Life of Christ*, **Dadasaheb Phalke** overcame severe financial hurdles to release India’s first full silent feature, **Raja Harishchandra** (3 May 1913), accompanied in theatres by live musicians.
3. **The Talkie Revolution (1931):** On **14 March 1931**, **Ardeshir Irani’s** **Alam Ara** gave Indian cinema speech and song (*"De de khuda ke naam pe pyare"*), captivating audiences nationwide.
4. **Studio Era & Social Vision:** Premier studios — **New Theatres**, **Prabhat**, and **Bombay Talkies** — produced socially conscious classics like *Achhut Kanya*, *Devdas*, and *Padosi*, turning cinema into an instrument of reform and national unity.',
    $json$[{"cue_hi":"1896: वाटसन होटल, ल्यूमियर ब्रदर्स का प्रदर्शन","cue_en":"1896: Lumiere Brothers at Watson’s Hotel"},{"cue_hi":"1913: दादा साहब फाल्के की मूक फिल्म राजा हरिश्चन्द्र","cue_en":"1913: Phalke’s silent Raja Harishchandra"},{"cue_hi":"14 मार्च 1931: अर्देशिर ईरानी की सवाक् आलमआरा","cue_en":"14 Mar 1931: Ardeshir Irani’s talkie Alam Ara"},{"cue_hi":"प्रभात, न्यू थिएटर्स, बॉम्बे टॉकीज का सामाजिक योगदान","cue_en":"Social reform classics by major studios"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"1896 में ल्यूमियर ब्रदर्स के प्रथम प्रदर्शन का उल्लेख","criterion_en":"Stating the 1896 Lumiere Brothers screening"},{"step_no":2,"marks":1.5,"criterion_hi":"1913 में दादा साहब फाल्के व राजा हरिश्चन्द्र (मूक युग) की व्याख्या","criterion_en":"Explaining Phalke’s 1913 silent milestone"},{"step_no":3,"marks":1.5,"criterion_hi":"1931 में अर्देशिर ईरानी व आलमआरा (सवाक् क्रांति) का विवरण","criterion_en":"Detailing Ardeshir Irani’s 1931 talkie revolution"},{"step_no":4,"marks":1,"criterion_hi":"प्रमुख स्टूडियो व सामाजिक-राष्ट्रीय चेतना का निष्कर्ष","criterion_en":"Concluding with classic studios and social awareness"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-9-MIL-HI-CH4 — Gadya 4: Tolstoy ke Ghar Mein (Ramkumar) & Padharo Mhare Desh (Anupam Mishra)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: टॉलस्टाय के घर में एवं पधारो म्हारे देश",
  "title_en": "30-Second Mindmap: Tolstoy’s Home & Padharo Mhare Desh",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-4-root",
    "label_hi": "टॉलस्टाय का घर + पधारो म्हारे देश",
    "label_en": "Tolstoy’s Home + Padharo Mhare Desh",
    "subtitle_hi": "गोधूलि-1, पाठ 7–8 · रामकुमार एवं अनुपम मिश्र",
    "subtitle_en": "Godhuli-1, Ch 7–8 · Ramkumar & Anupam Mishra"
  },
  "branches": [
    {
      "id": "hin9-4-b1",
      "label_hi": "1. यास्नाया पोल्याना यात्रा (रामकुमार)",
      "label_en": "1. Yasnaya Polyana Visit (Ramkumar)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-4-b1a",
          "label_hi": "लेखक: रामकुमार (1924, शिमला) · संग्रह: यूरोप के स्केच · विधा: रिपोर्ताज/यात्रा-संस्मरण",
          "label_en": "Author: Ramkumar (1924, Shimla) · From Europe ke Sketch · Memoir"
        },
        {
          "id": "hin9-4-b1b",
          "label_hi": "मॉस्को से ~200 किमी दूर लियो टॉलस्टाय की जन्म-कर्मभूमि यास्नाया पोल्याना",
          "label_en": "Leo Tolstoy’s estate Yasnaya Polyana, ~200 km from Moscow"
        }
      ]
    },
    {
      "id": "hin9-4-b2",
      "label_hi": "2. टॉलस्टाय की सादगी व आदर्श",
      "label_en": "2. Tolstoy’s Simplicity & Ideals",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-4-b2a",
          "label_hi": "अमर उपन्यास: युद्ध और शांति, अन्ना करेनिना · 23,000 पुस्तकों का पुस्तकालय",
          "label_en": "Classics: War and Peace, Anna Karenina · 23,000-book library"
        },
        {
          "id": "hin9-4-b2b",
          "label_hi": "स्वयं जूते सिलना, किसानों के बच्चों को पढ़ाना, बिना पत्थर की साधारण कब्र",
          "label_en": "Stitched own boots, taught peasant kids, simple unmarked grass grave"
        }
      ]
    },
    {
      "id": "hin9-4-b3",
      "label_hi": "3. पधारो म्हारे देश (अनुपम मिश्र)",
      "label_en": "3. Padharo Mhare Desh (Anupam Mishra)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-4-b3a",
          "label_hi": "लेखक: अनुपम मिश्र (1948, वर्धा) · गांधी शांति प्रतिष्ठान · विधा: फीचर",
          "label_en": "Author: Anupam Mishra (1948, Wardha) · Gandhi Peace Foundation · Feature"
        },
        {
          "id": "hin9-4-b3b",
          "label_hi": "प्रसिद्ध पुस्तकें: आज भी खरे हैं तालाब, राजस्थान की रजत बूँदें",
          "label_en": "Famous books: Aaj Bhi Khare Hain Talab, Rajasthan ki Rajat Boondein"
        }
      ]
    },
    {
      "id": "hin9-4-b4",
      "label_hi": "4. मरुभूमि का जल-लोकज्ञान",
      "label_en": "4. Desert Water Wisdom",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-4-b4a",
          "label_hi": "जल के तीन रूप: पार्लर पानी (वर्षा), पाताल पानी (भूजल), रेजाणी पानी (खड़िया पट्टी)",
          "label_en": "Three waters: Palar (rain), Patal (groundwater), Rejani (gypsum-belt moisture)"
        },
        {
          "id": "hin9-4-b4b",
          "label_hi": "संकरी कुँई, तालाब, बावड़ी और \"अतिथि देवो भव\" की जीवंत संस्कृति",
          "label_en": "Narrow Kuin wells, ponds, stepwells & living desert hospitality"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-4-sec1",
    "order": 1,
    "heading_hi": "1. टॉलस्टाय के घर में — रामकुमार एवं यास्नाया पोल्याना की सादगी",
    "heading_en": "1. Tolstoy ke Ghar Mein — Ramkumar & the Simplicity of Yasnaya Polyana",
    "analogy_hi": "बिहार में हम महात्मा गांधी के चंपारण और साबरमती आश्रम की सादगी पर गर्व करते हैं। क्या आप जानते हैं कि स्वयं गांधी जी जिस महान रूसी लेखक की सादगी, अहिंसा और श्रम-निष्ठा से बेहद प्रभावित थे, वे **लियो टॉलस्टाय** थे? रामकुमार हमें उन्हीं टॉलस्टाय के घर की सैर कराते हैं।",
    "analogy_en": "In Bihar we deeply admire Mahatma Gandhi’s simplicity in Champaran. Did you know Gandhi himself drew immense inspiration from the simplicity and moral courage of Russian writer **Leo Tolstoy**? Ramkumar takes us right inside Tolstoy’s home.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "लेखक रामकुमार की यास्नाया पोल्याना यात्रा के चार दर्शनीय पड़ाव",
      "title_en": "Four Memorable Stops of Ramkumar’s Visit to Yasnaya Polyana",
      "direction": "LR",
      "steps": [
        {
          "id": "tl1",
          "label_hi": "1. मॉस्को से यास्नाया पोल्याना",
          "label_en": "1. Moscow to Yasnaya Polyana",
          "detail_hi": "मॉस्को से 200 किमी दूर हरे-भरे वृक्षों के बीच टॉलस्टाय का शांत गाँव",
          "detail_en": "Quiet tree-lined estate 200 km south of Moscow",
          "accent": "indigo"
        },
        {
          "id": "tl2",
          "label_hi": "2. सादा अध्ययन कक्ष व पुस्तकालय",
          "label_en": "2. Humble Study & Library",
          "detail_hi": "सफेद कमरे, सादी लकड़ी की मेज़, 23,000 पुस्तकें व 39 भाषाओं का संग्रह",
          "detail_en": "White-walled study, plain wooden desk, 23,000 books in 39 languages",
          "accent": "emerald"
        },
        {
          "id": "tl3",
          "label_hi": "3. श्रम-निष्ठा के सजीव चिह्न",
          "label_en": "3. Symbols of Manual Labour",
          "detail_hi": "टॉलस्टाय द्वारा स्वयं सिले चमड़े के जूते, साइकिल व किसानों की पाठशाला",
          "detail_en": "Hand-stitched boots, bicycle, and free school for peasant children",
          "accent": "amber"
        },
        {
          "id": "tl4",
          "label_hi": "4. जंगल में साधारण कब्र",
          "label_en": "4. Unmarked Forest Grave",
          "detail_hi": "बिना किसी संगमरमर या नामपट्ट की हरी घास से ढकी शांत समाधि",
          "detail_en": "Humble grass-covered mound with no marble monument or epitaph",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "tl1",
          "to": "tl2",
          "label_hi": "घर प्रवेश",
          "label_en": "Inside house"
        },
        {
          "from": "tl2",
          "to": "tl3",
          "label_hi": "जीवन दर्शन",
          "label_en": "Life ethic"
        },
        {
          "from": "tl3",
          "to": "tl4",
          "label_hi": "अंतिम संदेश",
          "label_en": "Final tribute"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: रामकुमार\n- **जन्म:** 1924 ई., **शिमला (हिमाचल प्रदेश)**। **निधन:** 2018 ई.।\n- **व्यक्तित्व:** विश्वप्रसिद्ध आधुनिक भारतीय चित्रकार और संवेदनशील हिंदी कथाकार। *पद्मश्री* व *पद्मभूषण* से सम्मानित। *टॉलस्टाय के घर में* उनकी प्रसिद्ध पुस्तक **यूरोप के स्केच** से संकलित है।\n\n### यास्नाया पोल्याना और लियो टॉलस्टाय का आदर्श जीवन\n- **संपन्नता त्यागकर सादगी:** काउंट लियो टॉलस्टाय रूस के अत्यंत धनी जमींदार परिवार में जन्मे थे, किंतु उन्होंने विलासिता त्यागकर साधारण किसान जैसा जीवन अपनाया। उन्होंने अपने हाथों से चमड़े के जूते सिले, खेत जोते और गाँव के गरीब बच्चों के लिए स्कूल खोला।\n- **अमर कृतियाँ और पुस्तकालय:** टॉलस्टाय ने इसी घर में विश्वप्रसिद्ध उपन्यास **युद्ध और शांति (War and Peace)** और **अन्ना करेनिना** लिखे। उनके निजी पुस्तकालय में लगभग **23,000 पुस्तकें** थीं।\n- **अंतिम इच्छा और साधारण समाधि:** उनकी अंतिम इच्छा के अनुसार उनकी कब्र पर कोई भव्य स्मारक, मूर्ति या नामपट्ट नहीं बनाया गया — केवल घने पेड़ों के बीच हरी घास का एक छोटा-सा टीला है। लेखक को यह दृश्य सच्ची महानता का चरम रूप प्रतीत होता है।",
    "concept_md_en": "### Author Profile: Ramkumar\n- **Birth & Death:** Born 1924 in Shimla; died 2018. Celebrated Indian modernist painter and Hindi fiction writer, honoured with Padma Shri and Padma Bhushan. *Tolstoy ke Ghar Mein* comes from his book **Europe ke Sketch**.\n\n### Leo Tolstoy’s Ideal of Simplicity\n- **Renouncing Luxury:** Born an aristocrat, Count Leo Tolstoy chose a peasant’s simplicity — stitching his own boots, ploughing fields, and teaching village children.\n- **Literary Masterpieces:** Here he penned *War and Peace* and *Anna Karenina* amid a personal library of **23,000 books**.\n- **Humble Resting Place:** Per his wish, Tolstoy lies beneath a plain green grass mound in the forest without marble, statue, or plaque — embodying true greatness without vanity.",
    "exam_tip_hi": "OMR के लिए चार अचूक तथ्य: लेखक **रामकुमार**, संग्रह **यूरोप के स्केच**, गाँव **यास्नाया पोल्याना** और पुस्तकालय में **23,000 पुस्तकें**।",
    "exam_tip_en": "Four golden OMR facts: Author **Ramkumar**, book **Europe ke Sketch**, estate **Yasnaya Polyana**, library **23,000 books**.",
    "glossary_terms": [
      {
        "term_hi": "रिपोर्ताज",
        "term_en": "Literary Reportage",
        "pronunciation_hi": "रि-पोर्-ताज",
        "definition_hi": "आँखों-देखी घटना या स्थान का कलात्मक, सजीव और प्रामाणिक साहित्यिक विवरण।",
        "definition_en": "Artistic, vivid, eyewitness literary report of a place or event."
      },
      {
        "term_hi": "समाधि",
        "term_en": "Grave / Memorial Site",
        "pronunciation_hi": "स-मा-धि",
        "definition_hi": "किसी महापुरुष का अंतिम विश्राम-स्थल (टॉलस्टाय की घास से ढकी सादी कब्र)।",
        "definition_en": "Final resting place of a great soul."
      }
    ],
    "quick_check": {
      "q_hi": "महान रूसी साहित्यकार लियो टॉलस्टाय का गाँव और निवास-स्थान किस नाम से प्रसिद्ध है?",
      "q_en": "By what name is Leo Tolstoy’s village and estate famous?",
      "answer_hi": "**यास्नाया पोल्याना** (मॉस्को से लगभग 200 किमी दूर)।",
      "answer_en": "**Yasnaya Polyana** (about 200 km from Moscow)."
    }
  },
  {
    "id": "hin9-4-sec2",
    "order": 2,
    "heading_hi": "2. पधारो म्हारे देश — अनुपम मिश्र एवं राजस्थान का जल-संरक्षण लोकज्ञान",
    "heading_en": "2. Padharo Mhare Desh — Anupam Mishra & Rajasthan’s Traditional Water Wisdom",
    "analogy_hi": "बिहार में एक ओर बाढ़ आती है और दूसरी ओर गर्मियों में चापाकल सूख जाते हैं। ऐसे में सोचिए — राजस्थान के थार रेगिस्तान में जहाँ साल में मुश्किल से 10–15 सेंटीमीटर वर्षा होती है, वहाँ के लोगों ने सदियों से बिना आधुनिक पाइपलाइन के हर बूँद सहेजकर जीवन को उत्सव कैसे बनाया? अनुपम मिश्र यही चमत्कार समझाते हैं!",
    "analogy_en": "In Bihar we face floods in monsoon and dry handpumps in summer. Imagine how people in Rajasthan’s Thar desert — receiving barely 10–15 cm of annual rain — harvested every drop for centuries without pipelines! Anupam Mishra reveals this indigenous genius.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "राजस्थान के जल-विज्ञान में पानी के तीन अद्भुत रूप (अनुपम मिश्र)",
      "title_en": "Three Forms of Water in Rajasthan’s Traditional Hydrology (Anupam Mishra)",
      "caption_hi": "खड़िया पत्थर की पट्टी वर्षा की नमी को खारे भूजल में मिलने से रोकती है — यही कुँई का विज्ञान है",
      "caption_en": "A subterranean gypsum layer traps sweet rainwater above saline groundwater — the science of Kuin",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 24,
          "y": 18,
          "width": 592,
          "height": 56,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 42,
          "text_hi": "1. पार्लर पानी (सीधी वर्षा का जल — तालाब, नदी व नाड़ी में संचित)",
          "text_en": "1. Palar Water (Direct rainwater collected in ponds & nadis)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 62,
          "text_hi": "थार की रेत में गिरने वाली पहली मीठी बूँदें",
          "text_en": "Sweet rain falling directly on desert soil",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 90,
          "width": 592,
          "height": 64,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 114,
          "text_hi": "2. रेजाणी पानी (रेत के नीचे खड़िया पट्टी के ऊपर सुरक्षित मीठी नमी)",
          "text_en": "2. Rejani Water (Sweet moisture trapped above the gypsum belt)",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 138,
          "text_hi": "संकरी कुँई (कुईं) खोदकर बूँद-बूँद निकाला जाने वाला अमृत जल",
          "text_en": "Harvested drop by drop via narrow hand-dug Kuin wells",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 170,
          "width": 592,
          "height": 56,
          "rx": 8,
          "fill": "#F1F5F9",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 194,
          "text_hi": "3. पाताल पानी (गहराई का भूजल — मरुभूमि में प्रायः खारा)",
          "text_en": "3. Patal Water (Deep groundwater — often saline in the desert)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 214,
          "text_hi": "खड़िया पट्टी इसे ऊपर के मीठे रेजाणी पानी से अलग रखती है",
          "text_en": "Gypsum belt keeps it separate from sweet Rejani water above",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 248,
          "text_hi": "तालाब, बावड़ी और कुँई = भारतीय समाज की स्वावलंबी पर्यावरण-रक्षा",
          "text_en": "Talabs, stepwells & Kuins = self-reliant community water conservation",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: अनुपम मिश्र\n- **जन्म:** सन् 1948 ई., **वर्धा (महाराष्ट्र)**; प्रख्यात कवि भवानी प्रसाद मिश्र के सुपुत्र। **निधन:** 19 दिसंबर 2016 ई.।\n- **कर्मक्षेत्र:** **गांधी शांति प्रतिष्ठान (नई दिल्ली)** से जुड़कर पर्यावरण और पारंपरिक जल-संरक्षण पर ऐतिहासिक कार्य किया। उन्हें **इंदिरा गांधी पर्यावरण पुरस्कार** व **जमनालाल बजाज पुरस्कार** मिला।\n- **अमर कृतियाँ:** *आज भी खरे हैं तालाब*, *राजस्थान की रजत बूँदें*, *हमारा पर्यावरण*।\n\n### \"पधारो म्हारे देश\" फीचर के मुख्य बिंदु\n- **अतिथि-सत्कार की भावना:** \"पधारो म्हारे देश\" राजस्थानी संस्कृति का मधुर आमंत्रण गीत है, जिसका अर्थ है — **\"हमारे देश में आइए, आपका हार्दिक स्वागत है।\"**\n- **अभाव को सौंदर्य में बदलना:** राजस्थान के लोगों ने रेगिस्तान को कोसा नहीं, बल्कि कम वर्षा को ही जीवन-कला बना लिया। घरों की छतों, आँगनों, तालाबों, झालरों और **कुँइयों** के माध्यम से वे वर्षा की हर बूँद को चाँदी की बूँद (*रजत बूँद*) मानकर सहेजते हैं।\n- **समाज का स्वावलंबन:** वहाँ पानी की व्यवस्था किसी एक सरकारी विभाग पर नहीं, बल्कि पूरे **समाज के सामूहिक सहयोग, अनुशासन और जल-सम्मान** पर टिकी रही है। कुँई बनाने वाले कुशल कारीगरों को आदर से **चेजारो (चेलवांजी)** कहा जाता है।",
    "concept_md_en": "### Author Profile: Anupam Mishra\n- **Birth & Death:** Born 1948 in Wardha (son of famed poet Bhawani Prasad Mishra); died 19 December 2016.\n- **Work:** Environmentalist at the **Gandhi Peace Foundation**; authored classics *Aaj Bhi Khare Hain Talab* and *Rajasthan ki Rajat Boondein*.\n\n### Core Message of \"Padharo Mhare Desh\"\n- **Spirit of Hospitality:** The Rajasthani welcome song *\"Padharo Mhare Desh\"* (\"Welcome to our land\") reflects warmth even amid desert scarcity.\n- **Turning Scarcity into Art:** Instead of cursing the desert, Rajasthani communities treated every raindrop as a silver drop (*Rajat Boond*), harvesting water through ponds, stepwells, and narrow **Kuins** built by respected artisans (**Chejaro / Chelwanji**).\n- **Community Self-Reliance:** Sustainable water management thrived on collective social discipline and reverence for nature.",
    "exam_tip_hi": "अनुपम मिश्र की दो विश्वप्रसिद्ध पुस्तकों के नाम याद रखें: **आज भी खरे हैं तालाब** और **राजस्थान की रजत बूँदें**। पाठ की विधा **फीचर** है।",
    "exam_tip_en": "Remember Anupam Mishra’s two iconic books (*Aaj Bhi Khare Hain Talab*, *Rajasthan ki Rajat Boondein*) and the chapter’s genre (**Feature**).",
    "glossary_terms": [
      {
        "term_hi": "पधारो म्हारे देश",
        "term_en": "Welcome to Our Land",
        "pronunciation_hi": "प-धा-रो म्-हा-रे देश",
        "definition_hi": "राजस्थान का पारंपरिक अतिथि-स्वागत लोकगीत और सांस्कृतिक उद्घोष।",
        "definition_en": "Traditional Rajasthani song and phrase welcoming guests."
      },
      {
        "term_hi": "फीचर",
        "term_en": "Feature Article",
        "pronunciation_hi": "फ़ी-चर",
        "definition_hi": "किसी सांस्कृतिक, सामाजिक या पर्यावरणीय विषय पर रोचक, संवेदनशील व चित्रात्मक पत्रकारिता लेख।",
        "definition_en": "Engaging, descriptive journalistic essay on culture, society, or ecology."
      },
      {
        "term_hi": "चेजारो (चेलवांजी)",
        "term_en": "Master Kuin Artisan",
        "pronunciation_hi": "चे-जा-रो",
        "definition_hi": "राजस्थान में संकरी कुँई की खुदाई व चिनाई करने वाले कुशल पारंपरिक कारीगर।",
        "definition_en": "Skilled traditional Rajasthani artisans who build narrow Kuin wells."
      }
    ],
    "quick_check": {
      "q_hi": "अनुपम मिश्र के अनुसार राजस्थान में वर्षा की मीठी नमी को जो खड़िया पट्टी के ऊपर सुरक्षित रहती है, क्या कहते हैं?",
      "q_en": "What is the sweet rainwater trapped above the subterranean gypsum layer in Rajasthan called?",
      "answer_hi": "**रेजाणी पानी**।",
      "answer_en": "**Rejani water** (रेजाणी पानी)."
    }
  },
  {
    "id": "hin9-4-sec3",
    "order": 3,
    "heading_hi": "3. सादगी और पर्यावरण-चेतना — गांधीवादी जीवन-मूल्यों का साझा सेतु",
    "heading_en": "3. Simplicity & Ecological Wisdom — Shared Bridge of Gandhian Values",
    "analogy_hi": "एक ओर रूस में लियो टॉलस्टाय अपने हाथ से जूते सिलकर सादा जीवन जीते हैं, और दूसरी ओर राजस्थान के ग्रामीण अपने हाथों से तालाब-कुँई बनाकर प्रकृति के साथ तालमेल बिठाते हैं। दोनों पाठों का मूल सूत्र एक ही है — **\"सादगी, स्वावलंबन और प्रकृति का सम्मान।\"**",
    "analogy_en": "In Russia Leo Tolstoy stitches his own shoes in humble simplicity; in Rajasthan villagers hand-craft ponds and Kuins in harmony with nature. Both chapters share one golden thread: **simplicity, self-reliance, and respect for nature**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "टॉलस्टाय के घर में (पाठ 7) बनाम पधारो म्हारे देश (पाठ 8) — तुलनात्मक सारणी",
      "title_en": "Tolstoy’s Home (Ch 7) vs. Padharo Mhare Desh (Ch 8) — Comparison Table",
      "headers_hi": [
        "बिंदु",
        "टॉलस्टाय के घर में (रामकुमार)",
        "पधारो म्हारे देश (अनुपम मिश्र)"
      ],
      "headers_en": [
        "Dimension",
        "Tolstoy’s Home (Ramkumar)",
        "Padharo Mhare Desh (Anupam Mishra)"
      ],
      "rows": [
        {
          "cells_hi": [
            "साहित्यिक विधा",
            "यात्रा-संस्मरण / रिपोर्ताज",
            "सांस्कृतिक-पर्यावरणीय फीचर"
          ],
          "cells_en": [
            "Genre",
            "Travelogue / Reportage",
            "Cultural-ecological feature"
          ]
        },
        {
          "cells_hi": [
            "भौगोलिक परिवेश",
            "यास्नाया पोल्याना (रूस, मॉस्को के पास)",
            "राजस्थान का थार मरुस्थल (भारत)"
          ],
          "cells_en": [
            "Setting",
            "Yasnaya Polyana (Russia, near Moscow)",
            "Thar Desert, Rajasthan (India)"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय आदर्श",
            "अहंकार-रहित सादगी, श्रम-निष्ठा और विश्व-साहित्य",
            "जल-संरक्षण, लोकज्ञान, स्वावलंबन और अतिथि-सत्कार"
          ],
          "cells_en": [
            "Core Ideal",
            "Egoless simplicity, manual labour, world literature",
            "Water conservation, folk wisdom, hospitality"
          ]
        },
        {
          "cells_hi": [
            "अविस्मरणीय प्रतीक",
            "23,000 पुस्तकें, स्वयं सिले जूते, हरी घास की सादी कब्र",
            "कुँई, तालाब, पार्लर-रेजाणी-पाताल जल व चेजारो"
          ],
          "cells_en": [
            "Memorable Symbols",
            "23,000 books, hand-sewn boots, plain grass grave",
            "Kuin, Talab, three water types & Chejaro artisans"
          ]
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से आज के विद्यार्थियों के लिए व्यावहारिक सीख\n1. **दिखावे से दूर वास्तविक महानता:** टॉलस्टाय के घर में कोई राजसी विलासिता नहीं थी; उनका बड़प्पन उनके विचारों, पुस्तकों और मानवीय करुणा में था।\n2. **जल ही जीवन है (बिहार के लिए संदेश):** बिहार के छात्रों को भी अपने गाँव के **आहर, पईन और पोखर** को बचाने की प्रेरणा अनुपम मिश्र के पाठ से मिलती है। पारंपरिक जल-स्रोतों का संरक्षण ही सूखे और बाढ़ दोनों का स्थायी समाधान है।",
    "concept_md_en": "### Practical Lessons for Bihar’s Students\n1. **True Greatness Without Show:** Tolstoy’s legacy rests on books, honesty, and compassion — not marble monuments.\n2. **Saving Local Water Bodies:** Just as Rajasthan conserved every drop in *Kuins*, Bihar’s students can draw inspiration to protect traditional **Ahar, Pyne, and village ponds**.",
    "exam_tip_hi": "परीक्षा में यदि **जल-संरक्षण** पर निबंध या 5-अंकीय प्रश्न आए, तो अनुपम मिश्र के *पधारो म्हारे देश* और *आज भी खरे हैं तालाब* का संदर्भ देने पर अतिरिक्त प्रभाव पड़ता है।",
    "exam_tip_en": "Citing Anupam Mishra’s water-conservation wisdom in essays on water/environment impresses BSEB examiners immediately.",
    "glossary_terms": [
      {
        "term_hi": "स्वावलंबन",
        "term_en": "Self-Reliance",
        "pronunciation_hi": "स्वा-व-लं-बन",
        "definition_hi": "दूसरों पर निर्भर हुए बिना अपने परिश्रम व विवेक से कार्य पूर्ण करना।",
        "definition_en": "Accomplishing tasks through one’s own skill and effort without dependency."
      },
      {
        "term_hi": "आहर-पईन",
        "term_en": "Traditional Bihar Water Channels",
        "pronunciation_hi": "आ-हर प-ईन",
        "definition_hi": "दक्षिण बिहार की प्राचीन पारंपरिक सिंचाई व वर्षा-जल संचयन प्रणाली।",
        "definition_en": "Ancient traditional rainwater harvesting and irrigation system of South Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "रामकुमार साहित्यकार होने के साथ-साथ किस अन्य ललित कला के विश्वप्रसिद्ध कलाकार थे?",
      "q_en": "Besides literature, in which fine art was Ramkumar internationally renowned?",
      "answer_hi": "वे आधुनिक भारतीय **चित्रकला (Painting)** के महान कलाकार थे।",
      "answer_en": "He was a renowned modernist **painter**."
    }
  },
  {
    "id": "hin9-4-sec4",
    "order": 4,
    "heading_hi": "4. दोनों लेखकों की ऐतिहासिक समयरेखा एवं भाषा-शिल्प",
    "heading_en": "4. Biographical Timeline & Literary Craft of Both Authors",
    "analogy_hi": "रामकुमार की भाषा में एक **चित्रकार की आँख** दिखती है जो कमरों की रोशनी और हरे पेड़ों को शब्दों में पेंट करती है, जबकि अनुपम मिश्र की भाषा में **गहरी सरलता और काव्यमय मिठास** झलकती है।",
    "analogy_en": "Ramkumar writes with a **painter’s eye**, sketching rooms and forests in words, whereas Anupam Mishra writes with **lucid, poetic grace**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "टॉलस्टाय, रामकुमार और अनुपम मिश्र — प्रमुख ऐतिहासिक वर्ष",
      "title_en": "Key Historical Milestones: Tolstoy, Ramkumar & Anupam Mishra",
      "events": [
        {
          "year": "1828–1910 ई.",
          "title_hi": "महात्मा लियो टॉलस्टाय का जीवनकाल",
          "title_en": "Life of Leo Tolstoy",
          "detail_hi": "यास्नाया पोल्याना (रूस) में जन्म; युद्ध और शांति व अन्ना करेनिना की रचना; गांधी जी के वैचारिक प्रेरणास्रोत।",
          "detail_en": "Born at Yasnaya Polyana; wrote War and Peace & Anna Karenina; deeply inspired Mahatma Gandhi.",
          "highlight": true
        },
        {
          "year": "1924 ई.",
          "title_hi": "रामकुमार का जन्म (शिमला)",
          "title_en": "Birth of Ramkumar (Shimla)",
          "detail_hi": "आधुनिक भारतीय चित्रकला व हिंदी कहानी-यात्रावृत्तांत में विशिष्ट योगदान।",
          "detail_en": "Renowned modern painter and author of Europe ke Sketch."
        },
        {
          "year": "1948 ई.",
          "title_hi": "अनुपम मिश्र का जन्म (वर्धा)",
          "title_en": "Birth of Anupam Mishra (Wardha)",
          "detail_hi": "पारंपरिक भारतीय जल-संरक्षण के अमर शोधकर्ता व गांधीवादी लेखक।",
          "detail_en": "Champion of traditional Indian water wisdom and Gandhian writer.",
          "highlight": true
        },
        {
          "year": "1993–1995 ई.",
          "title_hi": "आज भी खरे हैं तालाब व रजत बूँदें",
          "title_en": "Landmark Water-Conservation Books",
          "detail_hi": "अनुपम मिश्र की पुस्तकों ने देश-विदेश में जल-संरक्षण आंदोलन को नई दिशा दी।",
          "detail_en": "Anupam Mishra’s books sparked nationwide revival of traditional water harvesting."
        }
      ]
    },
    "concept_md_hi": "### भाषा-शैली की विशेषताएँ\n- **रामकुमार (*टॉलस्टाय के घर में*):** चित्रात्मक, शांत और आत्मीय वर्णन। वे टॉलस्टाय के कमरे के भीतर बिखरे एक-एक सामान (कलम, मेज़, जूते, पुस्तकें) को इस तरह जीवंत करते हैं मानो टॉलस्टाय अभी-अभी बाहर टहलने गए हों।\n- **अनुपम मिश्र (*पधारो म्हारे देश*):** बिना किसी भारी तकनीकी शब्दावली के गहरे जल-विज्ञान को लोककथा की मिठास के साथ समझाना अनुपम मिश्र की अद्वितीय विशेषता है।",
    "concept_md_en": "### Stylistic Highlights\n- **Ramkumar:** Pictorial, meditative prose describing Tolstoy’s desk, books, and boots so vividly it feels as if the writer just stepped out for a walk.\n- **Anupam Mishra:** Explains sophisticated desert hydrology without dry jargon, using the warm cadence of folk storytelling.",
    "exam_tip_hi": "परीक्षा में टॉलस्टाय के दो अमर उपन्यास याद रखें: **युद्ध और शांति (War and Peace)** तथा **अन्ना करेनिना (Anna Karenina)**।",
    "exam_tip_en": "Remember Tolstoy’s two world classics: **War and Peace** and **Anna Karenina**.",
    "glossary_terms": [
      {
        "term_hi": "खड़िया पट्टी",
        "term_en": "Subterranean Gypsum Belt",
        "pronunciation_hi": "ख-ड़ि-या पट्-टी",
        "definition_hi": "राजस्थान की रेत के नीचे फैली प्राकृतिक चूना/जिप्सम की परत जो मीठे वर्षा-जल को नीचे खारे पानी में जाने से रोकती है।",
        "definition_en": "Underground mineral belt in Thar that prevents sweet rainwater from mixing with saline water."
      },
      {
        "term_hi": "लोकज्ञान",
        "term_en": "Indigenous Folk Wisdom",
        "pronunciation_hi": "लोक-ज्‍ञान",
        "definition_hi": "पीढ़ियों के अनुभव से अर्जित व्यावहारिक और पर्यावरण-अनुकूल सामाजिक ज्ञान।",
        "definition_en": "Practical ecological wisdom accumulated across generations."
      }
    ],
    "quick_check": {
      "q_hi": "रामकुमार का पाठ \"टॉलस्टाय के घर में\" उनकी किस पुस्तक से संकलित है?",
      "q_en": "From which book by Ramkumar is \"Tolstoy ke Ghar Mein\" taken?",
      "answer_hi": "**यूरोप के स्केच** से।",
      "answer_en": "From **Europe ke Sketch**."
    }
  },
  {
    "id": "hin9-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 7 व 8 के सभी महत्वपूर्ण पाठ्यपुस्तक प्रश्नों के संक्षिप्त, सटीक और परीक्षा-उपयोगी उत्तर यहाँ दिए गए हैं।",
    "analogy_en": "Focused textbook exercise solutions and contextual explanations for Chapters 7 and 8.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 7 व 8 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 7 & 8 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 7 · प्र.1: टॉलस्टाय के घर में लेखक को सबसे अधिक किस बात ने प्रभावित किया?",
            "इतने महान विश्व-साहित्यकार के घर की अद्भुत सादगी, 23,000 पुस्तकों का संग्रह, स्वयं सिले जूते और बिना स्मारक की साधारण कब्र ने लेखक को भावविभोर कर दिया।",
            "The humble simplicity of a world literary giant, his 23,000 books, hand-stitched boots, and unmarked grave moved the author deeply."
          ],
          "cells_en": [
            "Ch 7 · Q1: What moved the author most at Tolstoy’s house?",
            "महान लेखक की सादगी, 23,000 पुस्तकें, स्वयं सिले जूते व साधारण कब्र।",
            "His simplicity, 23,000 books, hand-sewn boots, and plain grass grave."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र.2: टॉलस्टाय की कब्र कैसी है?",
            "यास्नाया पोल्याना के शांत जंगल में हरी घास से ढका एक साधारण मिट्टी का टीला है; उस पर कोई पत्थर, मूर्ति या नामपट्ट नहीं है।",
            "A simple grass-covered mound in the quiet woods with no stone, statue, or name plaque."
          ],
          "cells_en": [
            "Ch 7 · Q2: Describe Tolstoy’s grave.",
            "जंगल में हरी घास से ढका सादा टीला — बिना किसी स्मारक या नामपट्ट के।",
            "A plain grass mound in the forest without any monument or epitaph."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 · प्र.3: टॉलस्टाय किसानों के बच्चों के लिए क्या करते थे?",
            "उन्होंने अपने गाँव में गरीब किसानों के बच्चों के लिए निःशुल्क पाठशाला खोली थी और स्वयं उन्हें प्रेमपूर्वक पढ़ाते थे।",
            "He opened a free school for peasant children on his estate and taught them himself."
          ],
          "cells_en": [
            "Ch 7 · Q3: What did Tolstoy do for peasant children?",
            "उनके लिए गाँव में निःशुल्क पाठशाला खोली और स्वयं पढ़ाया।",
            "He founded a free school for peasant children and personally taught them."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.1: \"पधारो म्हारे देश\" का क्या आशय है?",
            "इसका अर्थ है \"हमारे देश में पधारिए\" — यह राजस्थान के आतिथ्य, उदारता और सांस्कृतिक गौरव का मधुर स्वर है।",
            "It means \"Welcome to our land,\" reflecting Rajasthan’s warm hospitality and pride."
          ],
          "cells_en": [
            "Ch 8 · Q1: What does \"Padharo Mhare Desh\" signify?",
            "राजस्थान के हार्दिक अतिथि-सत्कार और समृद्ध सांस्कृतिक गौरव का प्रतीक।",
            "Warm Rajasthani hospitality and dignified cultural pride."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.2: राजस्थान में जल-संरक्षण की पारंपरिक व्यवस्था कैसे चलती थी?",
            "वहाँ समाज सामूहिक सहयोग से तालाब, बावड़ी और संकरी कुँई बनाकर वर्षा की हर बूँद (पार्लर व रेजाणी जल) सहेजता था।",
            "Communities collectively built ponds, stepwells, and narrow Kuins to save every drop of Palar and Rejani water."
          ],
          "cells_en": [
            "Ch 8 · Q2: How did traditional water conservation work in Rajasthan?",
            "तालाब, बावड़ी और कुँई द्वारा समाज के सामूहिक सहयोग से जल-संचयन।",
            "Community-built ponds, stepwells, and Kuins conserving rainwater drop by drop."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 · प्र.3: पार्लर, पाताल और रेजाणी पानी में क्या अंतर है?",
            "पार्लर = सीधा वर्षा जल; पाताल = गहरा भूजल; रेजाणी = रेत के नीचे खड़िया पट्टी पर सुरक्षित मीठा जल।",
            "Palar = direct rain; Patal = deep groundwater; Rejani = sweet moisture trapped over gypsum."
          ],
          "cells_en": [
            "Ch 8 · Q3: Distinguish Palar, Patal, and Rejani water.",
            "पार्लर (वर्षा), पाताल (गहरा भूजल) और रेजाणी (खड़िया पट्टी पर मीठा जल)।",
            "Palar (rain), Patal (deep groundwater), Rejani (gypsum-trapped sweet moisture)."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या\n1. **\"जिस महापुरुष की कीर्ति सारे संसार में फैली है, उसकी कब्र पर एक पत्थर तक नहीं।\"** (*टॉलस्टाय के घर में*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 7 (रामकुमार)।\n   - **व्याख्या:** लेखक कहना चाहते हैं कि सच्चे महापुरुषों को जीवित रहने के लिए संगमरमर के भव्य मकबरों की ज़रूरत नहीं होती; उनके विचार और मानवीय आदर्श ही उनका अमर स्मारक होते हैं।\n2. **\"राजस्थान ने पानी के अभाव को ही अपनी कला, अनुशासन और संस्कृति में बदल दिया।\"** (*पधारो म्हारे देश*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 8 (अनुपम मिश्र)।\n   - **व्याख्या:** जहाँ आधुनिक शहर भरपूर वर्षा के बावजूद जल-संकट झेलते हैं, वहीं राजस्थान के मरुस्थल ने कम वर्षा को सामूहिक विवेक और परंपरागत जल-संरचनाओं से समृद्धि व आतिथ्य में बदल दिया।",
    "concept_md_en": "### Key Contextual Explanations\n1. **\"Not even a single stone marks the grave of a man known across the world\"** (*Tolstoy’s Home*): Truly great souls need no marble mausoleums; their writings and ideals are their eternal monument.\n2. **\"Rajasthan transformed scarcity into art and discipline\"** (*Padharo Mhare Desh*): Through community ingenuity and reverence for water, the desert achieved water resilience that many rain-rich modern cities struggle to match.",
    "exam_tip_hi": "यदि प्रश्न आए कि *टॉलस्टाय का गांधी जी से क्या संबंध था?*, तो लिखें कि दोनों के बीच गहरा पत्र-व्यवहार था और गांधी जी ने दक्षिण अफ्रीका में **टॉलस्टाय फार्म** स्थापित किया था।",
    "exam_tip_en": "Mention that Gandhi corresponded with Tolstoy and even named his South African community **Tolstoy Farm**.",
    "glossary_terms": [
      {
        "term_hi": "अतिथि-सत्कार",
        "term_en": "Hospitality",
        "pronunciation_hi": "अ-ति-थि सत्-कार",
        "definition_hi": "घर आए मेहमान का हृदय से प्रेम व सम्मानपूर्वक स्वागत करना।",
        "definition_en": "Warmly welcoming and honouring guests."
      },
      {
        "term_hi": "विलासिता",
        "term_en": "Extravagance / Luxury",
        "pronunciation_hi": "वि-ला-सि-ता",
        "definition_hi": "अनावश्यक भोग-विलास और दिखावे का जीवन।",
        "definition_en": "Excessive material luxury and ostentation."
      }
    ],
    "quick_check": {
      "q_hi": "राजस्थान की प्रसिद्ध जल-संरक्षण पुस्तक \"आज भी खरे हैं तालाब\" के लेखक कौन हैं?",
      "q_en": "Who wrote the classic water-conservation book \"Aaj Bhi Khare Hain Talab\"?",
      "answer_hi": "**अनुपम मिश्र**।",
      "answer_en": "**Anupam Mishra**."
    }
  },
  {
    "id": "hin9-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "वार्षिक परीक्षा में यास्नाया पोल्याना, 23,000 पुस्तकों, अनुपम मिश्र के फीचर और जल के तीनों रूपों से बार-बार प्रश्न आते हैं। नीचे संकलित प्रश्न बैंक को अच्छी तरह दोहराएँ।",
    "analogy_en": "Annual exams frequently ask about Yasnaya Polyana, Tolstoy’s 23,000 books, Anupam Mishra’s feature, and the three water forms.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 7–8)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 7–8)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"टॉलस्टाय के घर में\" पाठ के लेखक कौन हैं?",
            "रामकुमार।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Tolstoy ke Ghar Mein\"?",
            "Ramkumar."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "लियो टॉलस्टाय किस देश के महान लेखक थे?",
            "रूस के (निवास: यास्नाया पोल्याना)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which country did Leo Tolstoy belong to?",
            "Russia (Estate: Yasnaya Polyana)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"पधारो म्हारे देश\" के रचनाकार व विधा क्या हैं?",
            "अनुपम मिश्र · विधा: फीचर।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Author and genre of \"Padharo Mhare Desh\"?",
            "Anupam Mishra · Genre: Feature."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "टॉलस्टाय के पुस्तकालय में लगभग कितनी पुस्तकें थीं?",
            "लगभग 23,000 पुस्तकें।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Roughly how many books were in Tolstoy’s library?",
            "About 23,000 books."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "टॉलस्टाय ने अपनी कब्र के विषय में क्या इच्छा रखी थी?",
            "बिना किसी पत्थर, मूर्ति या भव्य स्मारक के जंगल में हरी घास की साधारण कब्र।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "What was Tolstoy’s wish regarding his grave?",
            "A simple grass-covered grave in the forest without monument or plaque."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "टॉलस्टाय के व्यक्तित्व की विशेषताएँ या राजस्थान की जल-संरक्षण परंपरा लिखें।",
            "सादगी, श्रम-निष्ठा, साहित्य-साधना / कुँई, तालाब, तीन जल-रूप व सामुदायिक स्वावलंबन।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Tolstoy’s ideals OR Rajasthan’s water conservation.",
            "Simplicity, labour, literature / Kuin, ponds, 3 water types & self-reliance."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *टॉलस्टाय स्वयं जूते क्यों सिलते थे?*\n   - **मॉडल उत्तर:** लियो टॉलस्टाय शारीरिक श्रम के महत्व में गहरा विश्वास रखते थे। धनी परिवार में जन्म लेने के बावजूद वे किसी का शोषण नहीं करना चाहते थे और स्वयं जूते सिलकर व खेत जोतकर श्रम की गरिमा का आदर्श प्रस्तुत करते थे।\n2. **प्रश्न:** *\"पधारो म्हारे देश\" पाठ से हमें जल के प्रति क्या दृष्टिकोण मिलता है?*\n   - **मॉडल उत्तर:** यह पाठ सिखाता है कि जल केवल उपभोग की वस्तु नहीं बल्कि जीवन का पवित्र आधार है। राजस्थान की तरह हमें भी वर्षा की हर बूँद को सामुदायिक जिम्मेदारी से सहेजना चाहिए।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Why did Tolstoy stitch his own boots?* **Ans:** He deeply valued the dignity of manual labour; refusing to live off others’ toil, he stitched boots and worked the land to practice true simplicity.\n2. **Q:** *What attitude toward water does \"Padharo Mhare Desh\" teach?* **Ans:** Water is a sacred foundation of life, not a disposable commodity — every drop of rain deserves community stewardship.",
    "exam_tip_hi": "**यास्नाया पोल्याना** और **अनुपम मिश्र** (गांधी शांति प्रतिष्ठान) की वर्तनी दो बार लिखकर अभ्यास कर लें।",
    "exam_tip_en": "Practice spelling **यास्नाया पोल्याना** and **अनुपम मिश्र** cleanly before exams.",
    "glossary_terms": [
      {
        "term_hi": "श्रम की गरिमा",
        "term_en": "Dignity of Labour",
        "pronunciation_hi": "श्रम की ग-रि-मा",
        "definition_hi": "अपने हाथों से परिश्रम करने को छोटा नहीं बल्कि सम्मानजनक मानने का जीवन-मूल्य।",
        "definition_en": "The ethic of honouring physical work as noble and dignified."
      },
      {
        "term_hi": "जल-संकट",
        "term_en": "Water Scarcity Crisis",
        "pronunciation_hi": "जल सं-कट",
        "definition_hi": "पीने व सिंचाई के स्वच्छ जल की गंभीर कमी।",
        "definition_en": "Acute shortage of clean drinking and irrigation water."
      }
    ],
    "quick_check": {
      "q_hi": "अनुपम मिश्र किस प्रतिष्ठित गांधीवादी संस्था से लंबे समय तक जुड़े रहे?",
      "q_en": "With which renowned Gandhian institution was Anupam Mishra long associated?",
      "answer_hi": "**गांधी शांति प्रतिष्ठान (नई दिल्ली)**।",
      "answer_en": "**Gandhi Peace Foundation (New Delhi)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "टॉलस्टाय के घर में",
      "fact_hi": "लेखक: रामकुमार (1924, शिमला) · संग्रह: यूरोप के स्केच · स्थान: यास्नाया पोल्याना (रूस)।",
      "fact_en": "Author: Ramkumar (1924, Shimla) · From: Europe ke Sketch · Place: Yasnaya Polyana (Russia)."
    },
    {
      "tag": "टॉलस्टाय तथ्य",
      "fact_hi": "उपन्यास: युद्ध और शांति, अन्ना करेनिना · पुस्तकालय: 23,000 पुस्तकें · सादी घास की कब्र।",
      "fact_en": "Novels: War and Peace, Anna Karenina · Library: 23,000 books · Plain grass grave."
    },
    {
      "tag": "पधारो म्हारे देश",
      "fact_hi": "लेखक: अनुपम मिश्र (1948, वर्धा) · विधा: फीचर · कृतियाँ: आज भी खरे हैं तालाब, राजस्थान की रजत बूँदें।",
      "fact_en": "Author: Anupam Mishra (1948, Wardha) · Genre: Feature · Books: Aaj Bhi Khare Hain Talab, Rajat Boondein."
    },
    {
      "tag": "जल के तीन रूप",
      "fact_hi": "पार्लर पानी (वर्षा जल), पाताल पानी (भूजल), रेजाणी पानी (खड़िया पट्टी पर सुरक्षित मीठा जल)।",
      "fact_en": "Palar (direct rain), Patal (deep groundwater), Rejani (gypsum-trapped sweet moisture)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"टॉलस्टाय के घर में\" के लेखक के रूप में स्वयं टॉलस्टाय का नाम लिख देते हैं।",
      "mistake_en": "Writing Tolstoy instead of Ramkumar as the chapter’s author.",
      "fix_hi": "पाठ के लेखक भारतीय चित्रकार-कथाकार **रामकुमार** हैं; टॉलस्टाय पाठ के मुख्य विषय हैं।",
      "fix_en": "The author is Indian painter-writer **Ramkumar**; Tolstoy is the subject."
    },
    {
      "mistake_hi": "\"पधारो म्हारे देश\" को कविता या कहानी समझ लेना।",
      "mistake_en": "Mistaking Padharo Mhare Desh for a poem or story.",
      "fix_hi": "यह अनुपम मिश्र द्वारा लिखित सांस्कृतिक-पर्यावरणीय **फीचर** है।",
      "fix_en": "It is a cultural-ecological **Feature** written by Anupam Mishra."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "टॉलस्टाय की सादगी, पुस्तकालय और साधारण कब्र का संदेश",
      "topic_en": "Tolstoy’s simplicity, library, and unmarked grave",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "राजस्थान की पारंपरिक जल-संरक्षण प्रणाली (कुँई, तालाब, तीन जल-रूप)",
      "topic_en": "Rajasthan’s traditional water harvesting (Kuin, Talab, 3 waters)",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch4',
  2,
  'छात्र लियो टॉलस्टाय के सादगीपूर्ण जीवन व साहित्यिक महानता को समझ सकेंगे तथा अनुपम मिश्र के फीचर से राजस्थान की पारंपरिक जल-संरक्षण प्रणाली को बिहार के आहर-पईन से जोड़ सकेंगे।',
  'Students will appreciate Leo Tolstoy’s simplicity and connect Anupam Mishra’s account of Rajasthani water harvesting to Bihar’s own traditional water systems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "टॉलस्टाय के घर में — यास्नाया पोल्याना का मानस-भ्रमण",
    "phase_en": "Tolstoy’s Home — Guided Reading Tour of Yasnaya Polyana",
    "teacher_action_hi": "पाठ के प्रमुख अंशों का आदर्श वाचन करें। ब्लैकबोर्ड पर टॉलस्टाय की चार विशेषताएँ (सादगी, 23,000 पुस्तकें, श्रम-निष्ठा, बिना पत्थर की कब्र) लिखें और गांधी जी से संबंध बताएँ।",
    "teacher_action_en": "Read key excerpts aloud. Map Tolstoy’s four hallmarks on the board and connect them to Mahatma Gandhi.",
    "student_check_hi": "तीन छात्रों से पूछें: \"टॉलस्टाय की कब्र अन्य महापुरुषों की समाधियों से अलग क्यों है?\"",
    "student_check_en": "Ask three students why Tolstoy’s grave differs from grand marble monuments."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पधारो म्हारे देश — जल के तीन रूप व बिहार के जल-स्रोतों से जुड़ाव",
    "phase_en": "Padharo Mhare Desh — Three Water Layers & Bihar Connection",
    "teacher_action_hi": "ब्लैकबोर्ड पर रेत, खड़िया पट्टी और कुँई का सरल चित्र बनाकर पार्लर, रेजाणी व पाताल पानी समझाएँ। छात्रों को बिहार के पोखर व आहर-पईन बचाने पर प्रेरित करें।",
    "teacher_action_en": "Sketch sand, gypsum belt, and Kuin on the board to explain Palar, Rejani, and Patal water; relate to Bihar’s ponds.",
    "student_check_hi": "सभी छात्रों से कॉपी में जल के तीनों रूपों के एक-एक वाक्य के अर्थ लिखवाकर जाँचें।",
    "student_check_en": "Check every student’s notebook for one-line definitions of the three water types."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 4 (पाठ 7 व 8)",
    "heading_en": "Blackboard Master Box — Prose Unit 4 (Ch 7 & 8)",
    "points_hi": [
      "टॉलस्टाय के घर में: रामकुमार (यूरोप के स्केच) · स्थान: यास्नाया पोल्याना (रूस)",
      "टॉलस्टाय: युद्ध और शांति, अन्ना करेनिना, 23,000 पुस्तकें, स्वयं सिले जूते, सादी घास की कब्र",
      "पधारो म्हारे देश: अनुपम मिश्र (फीचर) · आज भी खरे हैं तालाब, राजस्थान की रजत बूँदें",
      "जल के 3 रूप: पार्लर (वर्षा) · रेजाणी (खड़िया पट्टी पर मीठा जल) · पाताल (गहरा भूजल)"
    ],
    "points_en": [
      "Tolstoy ke Ghar Mein: Ramkumar (Europe ke Sketch) · Yasnaya Polyana (Russia)",
      "Tolstoy: War and Peace, Anna Karenina, 23,000 books, hand-sewn boots, plain grass grave",
      "Padharo Mhare Desh: Anupam Mishra (Feature) · Aaj Bhi Khare Hain Talab",
      "3 Water Forms: Palar (rain) · Rejani (gypsum-trapped sweet water) · Patal (groundwater)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेरा गाँव, मेरा जल-स्रोत — 5-मिनट पर्यावरण संवाद",
    "title_en": "My Village, My Water Source — 5-Min Eco Dialogue",
    "materials_hi": "चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "छात्र अपने गाँव के पुराने तालाब, कुएँ या आहर की स्थिति बताएँ और जल बचाने के 3 व्यावहारिक उपाय (जैसे वर्षा-जल संचयन, नल बंद रखना) ब्लैकबोर्ड पर सूचीबद्ध करें।",
    "steps_en": "Students share the status of local ponds/wells and list 3 practical water-saving steps on the board."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "पार्लर, रेजाणी और पाताल पानी का सरल चित्र अपनी कॉपी में बनाकर उनके नाम लिखें।",
    "task_en": "Draw and label a neat diagram of Palar, Rejani, and Patal water in your notebook."
  },
  {
    "level": "BOARD",
    "task_hi": "टॉलस्टाय की कब्र की विशेषता और चेजारो कारीगरों के योगदान पर 2-अंकीय उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Tolstoy’s grave and the role of Chejaro artisans."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"राजस्थान के पारंपरिक जल-संरक्षण से बिहार क्या सीख सकता है?\" — 150 शब्दों में 5-अंकीय मॉडल उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark response on what Bihar can learn from Rajasthan’s traditional water wisdom."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि कुँई और बड़ा कुआँ एक ही चीज़ हैं।",
    "misconception_en": "Students think a Kuin is identical to a regular wide well.",
    "correction_hi": "स्पष्ट करें: कुआँ गहरा पाताल पानी निकालता है, जबकि कुँई अत्यंत संकरी होती है और खड़िया पट्टी के ऊपर जमी मीठी रेजाणी नमी को बूँद-बूँद एकत्र करती है।",
    "correction_en": "Clarify: A regular well taps deep groundwater, whereas a narrow Kuin collects sweet Rejani moisture above the gypsum belt."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि टॉलस्टाय गरीबी में पैदा हुए थे।",
    "misconception_en": "Students assume Tolstoy was born poor.",
    "correction_hi": "बताएँ कि वे रूस के संपन्न काउंट (जमींदार) परिवार में जन्मे थे, पर उन्होंने स्वेच्छा से सादगी और श्रम का मार्ग चुना।",
    "correction_en": "Clarify that he was born a wealthy Count who voluntarily chose simplicity and manual labour."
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
    '10000025-0004-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'टॉलस्टाय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'टॉलस्टाय के घर में पाठ के लेखक, पुस्तक, गाँव और पुस्तकालय के आँकड़े याद करें।',
    'Recall the author, source book, village, and library stats of Tolstoy ke Ghar Mein.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "टॉलस्टाय के घर में — लेखक, स्रोत-पुस्तक, टॉलस्टाय का गाँव और पुस्तकालय की पुस्तक-संख्या बताएँ।",
  "front_en": "Tolstoy ke Ghar Mein — Author, source book, village name, and library size.",
  "back_hi": "लेखक: रामकुमार (चित्रकार-कथाकार) · पुस्तक: यूरोप के स्केच · गाँव: यास्नाया पोल्याना (रूस) · पुस्तकालय: लगभग 23,000 पुस्तकें।",
  "back_en": "Author: Ramkumar · Book: Europe ke Sketch · Village: Yasnaya Polyana (Russia) · Library: ~23,000 books.",
  "pronunciation_hi": "यास्-ना-या पोल्-या-ना · लि-यो टॉल-स्-टाय",
  "mnemonic_hi": "ट्रिक: रामकुमार गए यास्नाया पोल्याना, देखीं 23 हजार किताबें और सादी कब्र!",
  "mnemonic_en": "Tip: Ramkumar visited Yasnaya Polyana — 23,000 books & plain grass grave!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'जल-विज्ञान फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'अनुपम मिश्र के फीचर में वर्णित जल के तीन रूपों को दोहराएँ।',
    'Recall the three forms of water described in Anupam Mishra’s feature.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "पधारो म्हारे देश — लेखक, विधा और राजस्थान के जल के तीनों रूप बताएँ।",
  "front_en": "Padharo Mhare Desh — Author, genre, and the three Rajasthani forms of water.",
  "back_hi": "लेखक: अनुपम मिश्र · विधा: फीचर · तीन रूप: (1) पार्लर पानी (वर्षा जल), (2) पाताल पानी (भूजल), (3) रेजाणी पानी (खड़िया पट्टी के ऊपर सुरक्षित मीठी नमी)।",
  "back_en": "Author: Anupam Mishra · Genre: Feature · 3 Forms: Palar (direct rain), Patal (groundwater), Rejani (gypsum-trapped sweet moisture).",
  "pronunciation_hi": "पार्-लर · पा-ताल · रे-जा-णी पा-नी",
  "mnemonic_hi": "ट्रिक: पार्लर (ऊपर वर्षा) → रेजाणी (बीच में मीठा) → पाताल (नीचे गहरा)!",
  "mnemonic_en": "Tip: Palar (top rain) -> Rejani (middle sweet) -> Patal (deep below)!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'पाठ 7–8 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के पदों को स्तंभ B के सटीक अर्थ से मिलाएँ:',
    'Match each term in Column A with its exact description in Column B:',
    NULL, NULL,
    'टॉलस्टाय और राजस्थान जल-संरक्षण के प्रमुख शब्दों को सही जोड़ें।', 'Pair Tolstoy facts and Rajasthan water terms accurately.',
    'यास्नाया पोल्याना = टॉलस्टाय का गाँव, युद्ध और शांति = टॉलस्टाय का उपन्यास, चेजारो = कुँई बनाने वाले कारीगर, आज भी खरे हैं तालाब = अनुपम मिश्र की कृति।', 'Each pair matches Chapters 7 and 8 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 7 व 8 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 7 and 8",
  "pairs": [
    {
      "id": "h9c4-m1",
      "left_hi": "यास्नाया पोल्याना",
      "left_en": "Yasnaya Polyana",
      "right_hi": "लियो टॉलस्टाय की जन्म-कर्मभूमि (रूस)",
      "right_en": "Leo Tolstoy’s estate in Russia"
    },
    {
      "id": "h9c4-m2",
      "left_hi": "युद्ध और शांति",
      "left_en": "War and Peace",
      "right_hi": "लियो टॉलस्टाय का विश्वप्रसिद्ध उपन्यास",
      "right_en": "Leo Tolstoy’s world-famous novel"
    },
    {
      "id": "h9c4-m3",
      "left_hi": "चेजारो (चेलवांजी)",
      "left_en": "Chejaro",
      "right_hi": "राजस्थान में संकरी कुँई बनाने वाले कारीगर",
      "right_en": "Traditional Rajasthan Kuin artisans"
    },
    {
      "id": "h9c4-m4",
      "left_hi": "आज भी खरे हैं तालाब",
      "left_en": "Aaj Bhi Khare Hain Talab",
      "right_hi": "अनुपम मिश्र की प्रसिद्ध जल-संरक्षण कृति",
      "right_en": "Anupam Mishra’s classic water-conservation book"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'टॉलस्टाय की कब्र से संबंधित सटीक वाक्य क्रम में सजाएँ:',
    'Arrange the sentence describing Tolstoy’s grave in order:',
    NULL, NULL,
    '"टॉलस्टाय की" से शुरू कर "नहीं है" पर समाप्त करें।', 'Start with "टॉलस्टाय की" and end with "नहीं है".',
    'सही वाक्य: "टॉलस्टाय की सादी कब्र पर कोई भव्य स्मारक या पत्थर नहीं है"।', 'Correct sentence: "टॉलस्टाय की सादी कब्र पर कोई भव्य स्मारक या पत्थर नहीं है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "टॉलस्टाय की सादी समाधि का वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Tolstoy’s humble grave",
  "grammar_formula": "अधिकरण पदबंध (टॉलस्टाय की सादी कब्र पर) + निषेधात्मक विधेय",
  "tokens": [
    "टॉलस्टाय",
    "की",
    "सादी",
    "कब्र",
    "पर",
    "कोई",
    "भव्य",
    "स्मारक",
    "या",
    "पत्थर",
    "नहीं",
    "है"
  ],
  "distractors": [
    "सोना",
    "महल"
  ],
  "correct_sentence": "टॉलस्टाय की सादी कब्र पर कोई भव्य स्मारक या पत्थर नहीं है",
  "pronunciation_hi": "टॉल-स्-टाय की सा-दी कब-र पर को-ई भव्-य स्-मा-रक या पत्-थर न-हीं है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'राजस्थान के जल-संरक्षण पर आधारित वाक्य सही क्रम में बनाएँ:',
    'Build the sentence on Rajasthan’s water conservation in order:',
    NULL, NULL,
    '"राजस्थान के" से आरंभ कर "सहेजते हैं" पर समाप्त करें।', 'Start with "राजस्थान के" and conclude with "सहेजते हैं".',
    'सही वाक्य: "राजस्थान के लोग कुँई और तालाब से वर्षा की हर बूँद सहेजते हैं"।', 'Correct sentence: "राजस्थान के लोग कुँई और तालाब से वर्षा की हर बूँद सहेजते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "जल-संरक्षण का संदेश देने वाला वाक्य बनाएँ",
  "prompt_en": "Build the water-conservation message sentence",
  "grammar_formula": "कर्ता (राजस्थान के लोग) + करण (कुँई और तालाब से) + कर्म + क्रिया",
  "tokens": [
    "राजस्थान",
    "के",
    "लोग",
    "कुँई",
    "और",
    "तालाब",
    "से",
    "वर्षा",
    "की",
    "हर",
    "बूँद",
    "सहेजते",
    "हैं"
  ],
  "distractors": [
    "बर्बाद",
    "सुखाते"
  ],
  "correct_sentence": "राजस्थान के लोग कुँई और तालाब से वर्षा की हर बूँद सहेजते हैं",
  "pronunciation_hi": "रा-जस्-थान के लोग कुँ-ई और ता-लाब से वर-षा की हर बूँद स-हेज-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "रेजाणी पानी क्या है और कुँई इसे कैसे सहेजती है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "What is Rejani water and how does a Kuin harvest it?"',
    NULL, NULL,
    'खड़िया पत्थर की पट्टी और संकरी कुँई द्वारा मीठी नमी के संचयन वाला उत्तर देखें।', 'Select the answer explaining the gypsum layer and how a narrow Kuin traps sweet moisture.',
    'रेत के नीचे खड़िया पट्टी के ऊपर सुरक्षित मीठे वर्षा-जल को रेजाणी पानी कहते हैं, जिसे संकरी कुँई खोदकर बूँद-बूँद एकत्र किया जाता है।', 'Rejani water is sweet rainwater trapped above the underground gypsum belt, harvested drop by drop via narrow Kuins.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: रेजाणी पानी और कुँई (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Rejani Water & Kuin (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "रेजाणी पानी समुद्र से पाइपलाइन द्वारा राजस्थान के रेगिस्तान में लाया जाता है।",
      "label_en": "Rejani water is pumped through pipelines from the ocean into Rajasthan."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "रेजाणी पानी बहुत खारा होता है और इसे केवल खेतों में छिड़कने के काम में लाया जाता है।",
      "label_en": "Rejani water is highly saline and used only for spraying fields."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "कुँई एक विशाल बाँध होता है जो पहाड़ों की नदियों को रोककर बनाया जाता है।",
      "label_en": "A Kuin is a giant dam built across mountain rivers."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "मरुस्थल की रेत के नीचे फैली खड़िया पत्थर की पट्टी वर्षा की मीठी नमी को खारे भूजल में मिलने से रोकती है — यही रेजाणी पानी है, जिसे संकरी कुँई खोदकर बूँद-बूँद सहेजा जाता है।",
      "label_en": "A subterranean gypsum belt traps sweet rainwater above saline groundwater — this Rejani water is carefully harvested drop by drop through narrow hand-dug Kuins."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'टॉलस्टाय के घर में — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"टॉलस्टाय के घर में" शीर्षक यात्रा-संस्मरण के लेखक कौन हैं?',
    'Who authored the travelogue-memoir "Tolstoy ke Ghar Mein"?',
    $json$[{"key":"A","text_hi":"रामकुमार","text_en":"Ramkumar"},{"key":"B","text_hi":"अनुपम मिश्र","text_en":"Anupam Mishra"},{"key":"C","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"D","text_hi":"अमृतलाल नागर","text_en":"Amritlal Nagar"}]$json$::jsonb, 'A',
    'वे प्रसिद्ध चित्रकार और "यूरोप के स्केच" के लेखक हैं।', 'He was a celebrated Indian painter and author of "Europe ke Sketch."',
    'प्रसिद्ध चित्रकार-कथाकार रामकुमार ने "टॉलस्टाय के घर में" लिखा है।', 'Renowned painter-writer Ramkumar authored "Tolstoy ke Ghar Mein."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'यास्नाया पोल्याना', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'लियो टॉलस्टाय का घर और गाँव किस नाम से विश्वप्रसिद्ध है?',
    'What is the name of Leo Tolstoy’s world-famous village and estate?',
    $json$[{"key":"A","text_hi":"सेंट पीटर्सबर्ग","text_en":"Saint Petersburg"},{"key":"B","text_hi":"यास्नाया पोल्याना","text_en":"Yasnaya Polyana"},{"key":"C","text_hi":"साइबेरिया","text_en":"Siberia"},{"key":"D","text_hi":"लेनिनग्राद","text_en":"Leningrad"}]$json$::jsonb, 'B',
    'यह स्थान मॉस्को से लगभग 200 किलोमीटर दूर स्थित है।', 'It lies about 200 km south of Moscow.',
    'लियो टॉलस्टाय का निवास-स्थान और समाधि "यास्नाया पोल्याना" में है।', 'Leo Tolstoy’s estate and final resting place is Yasnaya Polyana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'पधारो म्हारे देश — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"पधारो म्हारे देश" शीर्षक फीचर के रचनाकार कौन हैं?',
    'Who is the author of the feature "Padharo Mhare Desh"?',
    $json$[{"key":"A","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"B","text_hi":"जगदीश नारायण चौबे","text_en":"Jagdish Narayan Chaubey"},{"key":"C","text_hi":"अनुपम मिश्र","text_en":"Anupam Mishra"},{"key":"D","text_hi":"रामधारी सिंह दिवाकर","text_en":"Ramdhari Singh Diwakar"}]$json$::jsonb, 'C',
    'वे "आज भी खरे हैं तालाब" के विख्यात पर्यावरणविद् लेखक हैं।', 'He is the famed environmentalist author of "Aaj Bhi Khare Hain Talab."',
    'गांधीवादी पर्यावरणविद् अनुपम मिश्र ने "पधारो म्हारे देश" फीचर लिखा है।', 'Gandhian environmentalist Anupam Mishra wrote "Padharo Mhare Desh."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'पधारो म्हारे देश राज्य', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"पधारो म्हारे देश" भारत के किस राज्य की अतिथि-संस्कृति और जल-परंपरा से जुड़ा है?',
    '"Padharo Mhare Desh" celebrates the hospitality and water heritage of which Indian state?',
    $json$[{"key":"A","text_hi":"केरल","text_en":"Kerala"},{"key":"B","text_hi":"असम","text_en":"Assam"},{"key":"C","text_hi":"पंजाब","text_en":"Punjab"},{"key":"D","text_hi":"राजस्थान","text_en":"Rajasthan"}]$json$::jsonb, 'D',
    'यहाँ थार मरुस्थल में कुँई और तालाबों की अद्भुत परंपरा है।', 'Home to the Thar Desert’s remarkable Kuin and pond traditions.',
    '"पधारो म्हारे देश" राजस्थान का प्रसिद्ध स्वागत-गीत और सांस्कृतिक परिचय है।', '"Padharo Mhare Desh" is Rajasthan’s iconic cultural welcome.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'टॉलस्टाय पुस्तकालय', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'यास्नाया पोल्याना स्थित लियो टॉलस्टाय के पुस्तकालय में लगभग कितनी पुस्तकें संकलित हैं?',
    'Approximately how many books are preserved in Leo Tolstoy’s library at Yasnaya Polyana?',
    $json$[{"key":"A","text_hi":"लगभग 23,000 पुस्तकें","text_en":"About 23,000 books"},{"key":"B","text_hi":"लगभग 500 पुस्तकें","text_en":"About 500 books"},{"key":"C","text_hi":"लगभग 2,000 पुस्तकें","text_en":"About 2,000 books"},{"key":"D","text_hi":"लगभग 1,00,000 पुस्तकें","text_en":"About 100,000 books"}]$json$::jsonb, 'A',
    'इनमें 39 भाषाओं की पुस्तकें शामिल हैं और संख्या तेईस सहस्र के करीब है।', 'The collection spans 39 languages and totals around twenty-three thousand.',
    'टॉलस्टाय के निजी पुस्तकालय में लगभग 23,000 पुस्तकें थीं।', 'Tolstoy’s personal library contained around 23,000 volumes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'चेजारो कारीगर', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'राजस्थान में संकरी कुँई की खुदाई और चिनाई करने वाले कुशल कारीगरों को आदरपूर्वक क्या कहा जाता है?',
    'What are the skilled artisans who dig and build narrow Kuins in Rajasthan respectfully called?',
    $json$[{"key":"A","text_hi":"कुम्हार","text_en":"Kumhar"},{"key":"B","text_hi":"चेजारो (चेलवांजी)","text_en":"Chejaro (Chelwanji)"},{"key":"C","text_hi":"बुनकर","text_en":"Bunkar"},{"key":"D","text_hi":"शिल्पी","text_en":"Shilpi"}]$json$::jsonb, 'B',
    'चिनाई (चेजा) की अद्भुत कला से यह शब्द बना है।', 'The name comes from their mastery of delicate well-masonry (cheja).',
    'कुँई निर्माण करने वाले पारंपरिक विशेषज्ञों को चेजारो या चेलवांजी कहा जाता है।', 'Traditional Kuin builders are honoured as Chejaro or Chelwanji.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'यूरोप के स्केच', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'रामकुमार का पाठ "टॉलस्टाय के घर में" उनकी किस प्रसिद्ध यात्रा-कृति से संकलित है?',
    'From which noted travel book by Ramkumar is "Tolstoy ke Ghar Mein" excerpted?',
    $json$[{"key":"A","text_hi":"मेरी तिब्बत यात्रा","text_en":"Meri Tibet Yatra"},{"key":"B","text_hi":"अरे यायावर रहेगा याद","text_en":"Are Yayavar Rahega Yaad"},{"key":"C","text_hi":"यूरोप के स्केच","text_en":"Europe ke Sketch"},{"key":"D","text_hi":"पैरों में पंख बाँधकर","text_en":"Pairon mein Pankh Bandhkar"}]$json$::jsonb, 'C',
    'चित्रकार रामकुमार की पुस्तक के नाम में "स्केच" शब्द जुड़ा है।', 'The book title includes the painter’s word "Sketch."',
    '"टॉलस्टाय के घर में" रामकुमार की पुस्तक "यूरोप के स्केच" से लिया गया है।', 'The memoir is taken from Ramkumar’s book "Europe ke Sketch."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'पार्लर पानी अर्थ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'राजस्थान की पारंपरिक जल-शब्दावली में सीधे बरसात से मिलने वाले पानी को क्या कहा जाता है?',
    'In Rajasthan’s traditional water vocabulary, what is direct rainwater called?',
    $json$[{"key":"A","text_hi":"पाताल पानी","text_en":"Patal water"},{"key":"B","text_hi":"रेजाणी पानी","text_en":"Rejani water"},{"key":"C","text_hi":"सागर पानी","text_en":"Sagar water"},{"key":"D","text_hi":"पार्लर पानी","text_en":"Palar water"}]$json$::jsonb, 'D',
    'यह शब्द सीधे आकाश से बरसने वाले प्राकृत जल के लिए प्रयुक्त होता है।', 'This term denotes pure natural rainwater falling from the sky.',
    'सीधे बरसात से मिलने वाले जल को राजस्थान में "पार्लर पानी" कहा जाता है।', 'Direct rainwater collected on the surface is called "Palar water."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'Exam Pool: टॉलस्टाय के प्रसिद्ध उपन्यास', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'विश्वप्रसिद्ध उपन्यास "युद्ध और शांति" (War and Peace) के रचनाकार कौन हैं?',
    'Who authored the world-famous novel "War and Peace"?',
    $json$[{"key":"A","text_hi":"लियो टॉलस्टाय","text_en":"Leo Tolstoy"},{"key":"B","text_hi":"मैक्सिम गोर्की","text_en":"Maxim Gorky"},{"key":"C","text_hi":"अंतोन चेखव","text_en":"Anton Chekhov"},{"key":"D","text_hi":"विक्टर ह्यूगो","text_en":"Victor Hugo"}]$json$::jsonb, 'A',
    'रामकुमार उन्हीं के घर यास्नाया पोल्याना गए थे।', 'Ramkumar visited his estate at Yasnaya Polyana.',
    'महान रूसी उपन्यासकार लियो टॉलस्टाय ने "युद्ध और शांति" और "अन्ना करेनिना" लिखे।', 'Leo Tolstoy authored "War and Peace" and "Anna Karenina."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'Exam Pool: अनुपम मिश्र के पिता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पर्यावरणविद् अनुपम मिश्र हिंदी के किस प्रसिद्ध कवि के सुपुत्र थे?',
    'Environmentalist Anupam Mishra was the son of which renowned Hindi poet?',
    $json$[{"key":"A","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"},{"key":"B","text_hi":"भवानी प्रसाद मिश्र","text_en":"Bhawani Prasad Mishra"},{"key":"C","text_hi":"मैथिलीशरण गुप्त","text_en":"Maithilisharan Gupt"},{"key":"D","text_hi":"सुमित्रानंदन पंत","text_en":"Sumitranandan Pant"}]$json$::jsonb, 'B',
    'वे प्रसिद्ध गांधीवादी कवि थे जिन्होंने "गीतफरोश" लिखा।', 'He was the celebrated Gandhian poet of "Geetfarosh."',
    'अनुपम मिश्र प्रसिद्ध गांधीवादी कवि भवानी प्रसाद मिश्र के पुत्र थे।', 'Anupam Mishra was the son of acclaimed poet Bhawani Prasad Mishra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'Exam Pool: खड़िया पट्टी की भूमिका', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'राजस्थान के मरुस्थल में रेत के नीचे पाई जाने वाली "खड़िया पट्टी" का क्या महत्वपूर्ण कार्य है?',
    'What vital role does the subterranean "gypsum belt" (Khadiya Patti) play in the Thar Desert?',
    $json$[{"key":"A","text_hi":"रेत के टीले बनाना","text_en":"Forming sand dunes"},{"key":"B","text_hi":"वर्षा के बादल खींचना","text_en":"Attracting rain clouds"},{"key":"C","text_hi":"मीठे वर्षा-जल को नीचे के खारे भूजल में मिलने से रोकना","text_en":"Preventing sweet rainwater from mixing with saline groundwater below"},{"key":"D","text_hi":"गर्म हवाएँ रोकना","text_en":"Blocking desert winds"}]$json$::jsonb, 'C',
    'इसी प्राकृतिक परत के कारण संकरी कुँई में मीठा रेजाणी जल मिल पाता है।', 'This natural barrier makes sweet Rejani water possible in Kuins.',
    'खड़िया पत्थर की पट्टी रेत में रिसे वर्षा के मीठे जल को नीचे के खारे पाताल पानी से अलग सुरक्षित रखती है।', 'The gypsum layer separates percolated sweet rainwater from deep saline groundwater.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'Exam Pool: टॉलस्टाय का श्रम-आदर्श', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यास्नाया पोल्याना के घर में रखी किस वस्तु को देखकर लेखक टॉलस्टाय की श्रम-निष्ठा से अभिभूत हो गए?',
    'Seeing which object in Yasnaya Polyana moved Ramkumar with Tolstoy’s devotion to manual labour?',
    $json$[{"key":"A","text_hi":"सोने का राजमुकुट","text_en":"A golden crown"},{"key":"B","text_hi":"चाँदी की पालकी","text_en":"A silver palanquin"},{"key":"C","text_hi":"विदेशी कार","text_en":"An imported motorcar"},{"key":"D","text_hi":"टॉलस्टाय द्वारा अपने हाथों से सिले गए चमड़े के जूते","text_en":"Leather boots stitched by Tolstoy with his own hands"}]$json$::jsonb, 'D',
    'महान लेखक ने यह वस्तु स्वयं अपने पैरों के लिए बनाई थी।', 'The aristocratic author crafted this everyday footwear himself.',
    'टॉलस्टाय द्वारा अपने हाथों से सिले गए चमड़े के जूते उनकी सादगी और श्रम के प्रति आदर के अमर प्रतीक हैं।', 'Tolstoy’s hand-stitched boots stand as an enduring emblem of his simplicity and respect for labour.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'लियो टॉलस्टाय के घर यास्नाया पोल्याना की दो प्रमुख विशेषताएँ लिखें जिन्होंने लेखक रामकुमार को सबसे अधिक प्रभावित किया।',
    'State two remarkable features of Leo Tolstoy’s Yasnaya Polyana home that deeply impressed Ramkumar.',
    NULL, NULL,
    'अत्यंत सादा अध्ययन कक्ष/पुस्तकालय और बिना किसी स्मारक की हरी घास वाली कब्र का उल्लेख करें।', 'Mention his humble study/library with hand-stitched boots and his plain unmarked grave.',
    NULL, NULL,
    'रामकुमार के यात्रा-संस्मरण *टॉलस्टाय के घर में* यास्नाया पोल्याना की दो विशेषताएँ अत्यंत प्रेरक हैं:
1. **सादगी और श्रम-निष्ठा:** इतने महान लेखक के कमरे में कोई आडंबर नहीं था; सादी लकड़ी की मेज़, 23,000 पुस्तकों का पुस्तकालय और उनके स्वयं सिले चमड़े के जूते उनकी सादगी दर्शाते हैं।
2. **बिना स्मारक की साधारण कब्र:** उनकी इच्छा के अनुसार जंगल में हरी घास से ढका एक सादा टीला ही उनकी समाधि है, जिस पर न कोई पत्थर है और न नामपट्ट।', 'Two features of Yasnaya Polyana left a lasting impression on Ramkumar:
1. **Simplicity & Dignity of Labour:** His plain white room held a simple wooden desk, 23,000 books, and leather boots he stitched himself — completely devoid of luxury.
2. **Unmarked Forest Grave:** Per his final wish, a plain grass mound in the quiet woods serves as his resting place without any marble monument or inscription.',
    $json$[{"cue_hi":"सादा कमरा, 23,000 पुस्तकें, स्वयं सिले जूते","cue_en":"Plain room, 23,000 books, hand-stitched boots"},{"cue_hi":"बिना पत्थर-स्मारक की हरी घास से ढकी कब्र","cue_en":"Plain grass grave without stone or monument"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"घर की सादगी, पुस्तकालय व श्रम-निष्ठा का सटीक वर्णन","criterion_en":"Describing simplicity, library, and manual labour"},{"step_no":2,"marks":1,"criterion_hi":"बिना किसी स्मारक की साधारण कब्र का उल्लेख","criterion_en":"Mentioning his humble unmarked grass grave"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0004-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch4', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    '"पधारो म्हारे देश" फीचर के आधार पर राजस्थान के पारंपरिक जल-संरक्षण ज्ञान और अतिथि-सत्कार की संस्कृति का विस्तार से वर्णन करें।',
    'Based on "Padharo Mhare Desh," describe Rajasthan’s traditional water-conservation wisdom and culture of hospitality in detail.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: अतिथि-संस्कृति, जल के तीन रूप, कुँई व चेजारो कला, तथा वर्तमान भारत के लिए सीख।', 'Structure in four points: Hospitality culture, Three water forms, Kuin & Chejaro skill, and Lessons for today.',
    NULL, NULL,
    'पर्यावरणविद् **अनुपम मिश्र** का फीचर *पधारो म्हारे देश* सिद्ध करता है कि राजस्थान ने मरुभूमि के अभाव को अद्भुत लोकज्ञान और उदार संस्कृति में बदल दिया:
1. **अतिथि-सत्कार की परंपरा:** "पधारो म्हारे देश" राजस्थान की आत्मीय संस्कृति का प्रतीक है। पानी के अभाव के बावजूद वहाँ के लोग अतिथि को भगवान मानकर प्रेम व सम्मान से स्वागत करते हैं।
2. **जल के तीन सूक्ष्म रूप:** राजस्थान के समाज ने पानी को तीन रूपों में पहचाना — सीधे बरसने वाला **पार्लर पानी**, गहराई में स्थित (प्रायः खारा) **पाताल पानी**, तथा रेत के नीचे खड़िया पत्थर की पट्टी पर सुरक्षित मीठा **रेजाणी पानी**।
3. **कुँई, तालाब और चेजारो की कला:** संकरी **कुँइयों** को खोदने वाले कुशल कारीगरों (**चेजारो / चेलवांजी**) का समाज अत्यंत सम्मान करता था। तालाबों, बावड़ियों और कुँइयों के माध्यम से वर्षा की हर बूँद को "रजत बूँद" मानकर बचाया गया।
4. **आज के समाज के लिए संदेश:** जब आधुनिक महानगर जल-संकट से जूझ रहे हैं, तब अनुपम मिश्र का यह पाठ बिहार सहित पूरे भारत को अपने पारंपरिक **तालाब, कुएँ और आहर-पईन** सहेजने की प्रेरणा देता है।', 'Environmentalist **Anupam Mishra’s** feature *Padharo Mhare Desh* reveals how Rajasthan transformed desert scarcity into wisdom and warmth:
1. **Culture of Hospitality:** *"Padharo Mhare Desh"* embodies generous welcome — even with scarce water, Rajasthani households greet guests with heartfelt warmth.
2. **Three Distinct Forms of Water:** Folk hydrology identified **Palar water** (direct rainfall), **Patal water** (deep, often saline groundwater), and **Rejani water** (sweet moisture trapped above an underground gypsum layer).
3. **Kuins, Ponds & Chejaro Artisans:** Honoured master craftsmen (**Chejaro / Chelwanji**) constructed narrow **Kuins** alongside community ponds and stepwells to treasure every raindrop as a silver drop (*Rajat Boond*).
4. **Timeless Message:** Amid today’s water crisis, the chapter inspires Bihar and all of India to revive community ponds, wells, and traditional **Ahar-Pyne** systems.',
    $json$[{"cue_hi":"पधारो म्हारे देश = अतिथि देवो भव की संस्कृति","cue_en":"Warm hospitality despite desert scarcity"},{"cue_hi":"पार्लर (वर्षा), पाताल (भूजल), रेजाणी (खड़िया पट्टी)","cue_en":"Palar, Patal, and Rejani water forms"},{"cue_hi":"संकरी कुँई, तालाब व चेजारो कारीगरों का सम्मान","cue_en":"Narrow Kuins, ponds & respected Chejaro artisans"},{"cue_hi":"आधुनिक भारत व बिहार के लिए सामुदायिक जल-संरक्षण की सीख","cue_en":"Modern lesson of community water stewardship"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"\"पधारो म्हारे देश\" के अर्थ व अतिथि-संस्कृति का परिचय","criterion_en":"Explaining the title and hospitality tradition"},{"step_no":2,"marks":1.5,"criterion_hi":"पार्लर, पाताल व रेजाणी पानी की सटीक व्याख्या","criterion_en":"Accurate explanation of Palar, Patal, and Rejani water"},{"step_no":3,"marks":1.5,"criterion_hi":"कुँई, तालाब व चेजारो कारीगरों की भूमिका का वर्णन","criterion_en":"Detailing Kuins, ponds, and Chejaro artisans"},{"step_no":4,"marks":1,"criterion_hi":"समकालीन जल-संरक्षण हेतु व्यावहारिक निष्कर्ष","criterion_en":"Concluding with relevance for modern water conservation"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-9-MIL-HI-CH5 — Gadya 5: Rail-Yatra (Sharad Joshi) & Nibandh (Jagdish Narayan Chaubey)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: रेल-यात्रा एवं निबंध-कला",
  "title_en": "30-Second Mindmap: Rail-Yatra & Essay Writing Craft",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-5-root",
    "label_hi": "रेल-यात्रा + निबंध",
    "label_en": "Rail-Yatra + Essay Craft",
    "subtitle_hi": "गोधूलि-1, पाठ 9–10 · शरद जोशी व जगदीश नारायण चौबे",
    "subtitle_en": "Godhuli-1, Ch 9–10 · Sharad Joshi & J.N. Chaubey"
  },
  "branches": [
    {
      "id": "hin9-5-b1",
      "label_hi": "1. रेल-यात्रा व्यंग्य (शरद जोशी)",
      "label_en": "1. Rail-Yatra Satire (Sharad Joshi)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-5-b1a",
          "label_hi": "जन्म: 21 मई 1931, उज्जैन (म.प्र.) · विधा: व्यंग्य · पद्मश्री सम्मानित",
          "label_en": "Born: 21 May 1931, Ujjain (MP) · Genre: Satire · Padma Shri"
        },
        {
          "id": "hin9-5-b1b",
          "label_hi": "प्रमुख कृतियाँ: जीप पर सवार इल्लियाँ, परिक्रमा, रहा किनारे बैठ",
          "label_en": "Famous works: Jeep par Sawar Illiyan, Parikrama, Raha Kinare Baith"
        }
      ]
    },
    {
      "id": "hin9-5-b2",
      "label_hi": "2. व्यंग्य के मुख्य निशाना बिंदु",
      "label_en": "2. Core Targets of Satire",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-5-b2a",
          "label_hi": "ट्रेन की अनिश्चित लेटलतीफी, खचाखच भीड़, पंखे-बत्ती की बदहाली",
          "label_en": "Chronic train delays, overcrowding, broken fans and lights"
        },
        {
          "id": "hin9-5-b2b",
          "label_hi": "भारतीय यात्री का अनोखा धैर्य व \"अगले जन्म में रेल यात्री\" का व्यंग्य",
          "label_en": "Passengers’ ironic patience and prayer to be reborn as train travellers"
        }
      ]
    },
    {
      "id": "hin9-5-b3",
      "label_hi": "3. निबंध का स्वरूप (जगदीश नारायण चौबे)",
      "label_en": "3. Nature of an Essay (J.N. Chaubey)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-5-b3a",
          "label_hi": "जन्म: 1939, भोजपुर/आरा (बिहार) · नि + बंध = भलीभाँति बँधा हुआ",
          "label_en": "Born: 1939, Bhojpur/Arrah (Bihar) · Ni + Bandh = Well-knitted prose"
        },
        {
          "id": "hin9-5-b3b",
          "label_hi": "तीन अनिवार्य अंग: (1) प्रस्तावना/भूमिका (2) मध्यभाग (3) उपसंहार",
          "label_en": "Three essential parts: Introduction, Body, Conclusion"
        }
      ]
    },
    {
      "id": "hin9-5-b4",
      "label_hi": "4. निबंध के भेद व उत्तम गुण",
      "label_en": "4. Essay Types & Qualities",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-5-b4a",
          "label_hi": "चार भेद: वर्णनात्मक, विवरणात्मक, विचारात्मक और भावात्मक निबंध",
          "label_en": "Four types: Descriptive, Narrative, Reflective, Emotional"
        },
        {
          "id": "hin9-5-b4b",
          "label_hi": "उत्तम निबंध के गुण: क्रमबद्धता, स्पष्ट भाषा, मौलिकता और संतुलित विस्तार",
          "label_en": "Qualities: Coherence, clarity, originality, and balanced length"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-5-sec1",
    "order": 1,
    "heading_hi": "1. रेल-यात्रा — शरद जोशी का धारदार सामाजिक व्यंग्य",
    "heading_en": "1. Rail-Yatra — Sharad Joshi’s Sharp Social Satire",
    "analogy_hi": "बिहार में पटना, मुजफ्फरपुर या गया जंक्शन पर जब ट्रेन तीन घंटे लेट हो और जनरल डिब्बे में पैर रखने की जगह न हो, फिर भी यात्री हँसकर कहें \"चलिए, समय पर पहुँचकर भी क्या कर लेंगे!\" — तो वही मीठी चुटकी **शरद जोशी** के व्यंग्य **रेल-यात्रा** की जान है!",
    "analogy_en": "Waiting on a crowded Bihar railway platform while a train runs three hours late, when a passenger jokes \"What’s the hurry anyway?\" — that exact mix of humour and frustration powers **Sharad Joshi’s** classic satire **\"Rail-Yatra\"**!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "शरद जोशी के \"रेल-यात्रा\" व्यंग्य की चार हास्य-विद्रूप स्थितियाँ",
      "title_en": "Four Satirical Stages of Sharad Joshi’s \"Rail-Yatra\"",
      "direction": "TB",
      "steps": [
        {
          "id": "ry1",
          "label_hi": "1. लेटलतीफी का दर्शन",
          "label_en": "1. Philosophy of Delays",
          "detail_hi": "गाड़ी समय पर चल दे तो आश्चर्य; देरी को नियति मान लेना भारतीय रेल का नियम",
          "detail_en": "Punctuality feels shocking; endless waiting becomes everyday destiny",
          "accent": "indigo"
        },
        {
          "id": "ry2",
          "label_hi": "2. डिब्बे में प्रवेश का महासंग्राम",
          "label_en": "2. Battle to Board the Coach",
          "detail_hi": "भीड़ में खिड़की से सामान फेंकना, धक्का-मुक्की और बैठने की जद्दोजहद",
          "detail_en": "Pushing luggage through windows and struggling for an inch of seat",
          "accent": "amber"
        },
        {
          "id": "ry3",
          "label_hi": "3. टूटी सुविधाएँ व उदासीन तंत्र",
          "label_en": "3. Broken Amenities & Apathy",
          "detail_hi": "न चलने वाले पंखे, गुल बत्ती, जंजीर-खिंचाई और प्रशासनिक लापरवाही",
          "detail_en": "Non-working fans, dead bulbs, chain-pulling, and bureaucratic neglect",
          "accent": "slate"
        },
        {
          "id": "ry4",
          "label_hi": "4. व्यंग्यात्मक प्रार्थना का शिखर",
          "label_en": "4. Satirical Climax",
          "detail_hi": "लेखक व्यंग्य करते हैं कि रेल-यात्रा मनुष्य को कष्ट सहने वाला \"संत\" बना देती है",
          "detail_en": "Satirist quips that Indian train travel trains passengers in saintly endurance",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "ry1",
          "to": "ry2",
          "label_hi": "प्लेटफॉर्म से डिब्बे तक",
          "label_en": "Platform to coach"
        },
        {
          "from": "ry2",
          "to": "ry3",
          "label_hi": "यात्रा के कष्ट",
          "label_en": "Onboard chaos"
        },
        {
          "from": "ry3",
          "to": "ry4",
          "label_hi": "तीखा व्यंग्य",
          "label_en": "Ironic insight"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: शरद जोशी\n- **जन्म:** 21 मई 1931 ई., **उज्जैन (मध्य प्रदेश)**। **निधन:** 5 सितंबर 1991 ई., मुंबई।\n- **साहित्यिक स्थान:** हरिशंकर परसाई के साथ हिंदी व्यंग्य को स्वतंत्र साहित्यिक प्रतिष्ठा दिलाने वाले शीर्ष रचनाकार। उन्हें **पद्मश्री (1990)** से सम्मानित किया गया। उन्होंने प्रसिद्ध टीवी धारावाहिक *ये जो है ज़िंदगी* और *लापतागंज* के संवाद/कथाएँ भी लिखीं।\n- **प्रमुख व्यंग्य संग्रह:** *परिक्रमा*, *किसी बहाने*, *जीप पर सवार इल्लियाँ*, *तिलस्म*, *रहा किनारे बैठ*, *हम भ्रष्टन के भ्रष्ट हमारे*।\n\n### व्यंग्य का मूल उद्देश्य (हँसी के पीछे सुधार की पीड़ा)\n- **रेल-यात्रा केवल मजाक नहीं:** शरद जोशी पाठक को हँसाते-हँसाते सरकारी तंत्र की **अकर्मण्यता**, **समय के प्रति उपेक्षा** और **नागरिक सुविधाओं की बदहाली** पर करारा प्रहार करते हैं।\n- **यात्रियों की सहनशीलता पर कटाक्ष:** लेखक व्यंग्य करते हैं कि भारतीय रेल में यात्रा करने से मनुष्य के भीतर धैर्य, त्याग और दार्शनिक सहनशीलता आ जाती है — मानो रेल विभाग यात्रियों को अध्यात्म की शिक्षा दे रहा हो!\n- **सुधार की अपेक्षा:** सच्चा व्यंग्य किसी से घृणा नहीं करता, बल्कि व्यवस्था में **जिम्मेदारी, स्वच्छता और समयबद्धता** लाने की माँग करता है।",
    "concept_md_en": "### Author Profile: Sharad Joshi\n- **Birth & Death:** Born 21 May 1931 in Ujjain (MP); died 5 September 1991 in Mumbai.\n- **Legacy:** Pioneer of modern Hindi satire, awarded **Padma Shri (1990)**. Works include *Jeep par Sawar Illiyan*, *Parikrama*, *Raha Kinare Baith*.\n\n### Purpose Behind the Laughter\n- **Reform Through Wit:** Behind every hilarious image of late trains and jammed coaches lies sharp criticism of **administrative apathy**, disrespect for citizens’ time, and poor public upkeep.\n- **Ironic Sainthood:** Joshi jokes that enduring overcrowded coaches without lights or fans turns ordinary travellers into detached philosophers.\n- **Constructive Aim:** True satire seeks **punctuality, cleanliness, and civic accountability**.",
    "exam_tip_hi": "BSEB OMR में याद रखें: *रेल-यात्रा* की विधा **व्यंग्य** है, लेखक **शरद जोशी** (उज्जैन, 1931) हैं और उनकी सर्वाधिक पूछी जाने वाली कृति **जीप पर सवार इल्लियाँ** है।",
    "exam_tip_en": "Key OMR trio: Genre = **Satire (व्यंग्य)**, Author = **Sharad Joshi (1931, Ujjain)**, Classic work = **Jeep par Sawar Illiyan**.",
    "glossary_terms": [
      {
        "term_hi": "व्यंग्य",
        "term_en": "Satire",
        "pronunciation_hi": "व्यं-ग्य",
        "definition_hi": "हँसी और कटाक्ष के माध्यम से सामाजिक या प्रशासनिक बुराइयों पर सुधारवादी प्रहार।",
        "definition_en": "Using wit and irony to expose social or administrative flaws for reform."
      },
      {
        "term_hi": "अकर्मण्यता",
        "term_en": "Inertia / Neglect of Duty",
        "pronunciation_hi": "अ-कर-मण्-य-ता",
        "definition_hi": "अपना कर्तव्य न निभाकर लापरवाही बरतने की प्रवृत्ति।",
        "definition_en": "Habitual inaction or negligence toward one’s responsibility."
      }
    ],
    "quick_check": {
      "q_hi": "\"रेल-यात्रा\" पाठ के माध्यम से शरद जोशी किस व्यवस्था पर व्यंग्य करते हैं?",
      "q_en": "Which system does Sharad Joshi satirize in \"Rail-Yatra\"?",
      "answer_hi": "**भारतीय रेल की अव्यवस्था, लेटलतीफी, भीड़ और प्रशासनिक लापरवाही** पर।",
      "answer_en": "The **delays, overcrowding, poor amenities, and bureaucratic apathy** of railway travel."
    }
  },
  {
    "id": "hin9-5-sec2",
    "order": 2,
    "heading_hi": "2. निबंध — जगदीश नारायण चौबे एवं उत्कृष्ट निबंध-लेखन का विज्ञान",
    "heading_en": "2. Nibandh — Jagdish Narayan Chaubey & the Art of Essay Writing",
    "analogy_hi": "जब कोई राजमिस्त्री घर बनाता है तो पहले मजबूत नींव रखता है, फिर ईंट-गारे से कमरे सजाता है और अंत में छत डालकर घर पूरा करता है। ठीक वैसे ही एक अच्छा **निबंध** तीन मजबूत भागों — **प्रस्तावना, मध्यभाग और उपसंहार** — से मिलकर बनता है!",
    "analogy_en": "A skilled mason first lays the foundation, builds rooms brick by brick, and finally seals the roof. Likewise, an ideal **essay** unites three structured parts: **Introduction, Body, and Conclusion**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "उत्तम निबंध की त्रि-स्तरीय संरचना (जगदीश नारायण चौबे के अनुसार)",
      "title_en": "Three-Tier Architecture of an Ideal Essay (Jagdish Narayan Chaubey)",
      "caption_hi": "नि + बंध = विचारों का सुव्यवस्थित व कसा हुआ बंधन (कक्षा 9 व 10 बोर्ड परीक्षा के 10 अंकों की कुंजी)",
      "caption_en": "Ni + Bandh = Well-knitted thoughts — key to scoring full 10 marks in board essays",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 18,
          "width": 580,
          "height": 58,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 42,
          "text_hi": "1. प्रस्तावना / भूमिका (15–20%) — आकर्षक विषय-प्रवेश व परिभाषा",
          "text_en": "1. Introduction (15–20%) — Engaging hook & definition",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 63,
          "text_hi": "सूक्ति, लोककहावत या सटीक परिचय से पाठक की जिज्ञासा जगाएँ",
          "text_en": "Capture interest with a crisp opening or proverb",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 76,
          "x2": 320,
          "y2": 92,
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 94,
          "width": 580,
          "height": 68,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 118,
          "text_hi": "2. मध्यभाग / विषय-विस्तार (65–70%) — 3–4 क्रमबद्ध अनुच्छेद",
          "text_en": "2. Body / Development (65–70%) — 3–4 coherent paragraphs",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 144,
          "text_hi": "कारण · प्रभाव · लाभ-हानि · उदाहरण · समस्या व समाधान (एक अनुच्छेद = एक मुख्य विचार)",
          "text_en": "Causes, impact, examples, pros/cons & solutions (one idea per paragraph)",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 320,
          "y1": 162,
          "x2": 320,
          "y2": 178,
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 30,
          "y": 180,
          "width": 580,
          "height": 58,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 204,
          "text_hi": "3. उपसंहार / निष्कर्ष (15%) — सारगर्भित, सकारात्मक व प्रेरक समापन",
          "text_en": "3. Conclusion (15%) — Crisp, positive, forward-looking closure",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 225,
          "text_hi": "संपूर्ण विचारों का निचोड़ व सामाजिक संकल्प",
          "text_en": "Synthesis of ideas and constructive takeaway",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: जगदीश नारायण चौबे\n- **जन्म:** सन् 1939 ई., **भोजपुर (आरा क्षेत्र, बिहार)**। हिंदी के सुयोग्य प्राध्यापक, निबंधकार और शिक्षाविद्।\n- **पाठ का उद्देश्य:** कक्षा 9 के विद्यार्थियों को निबंध की प्रकृति, भेद और श्रेष्ठ निबंध लिखने की व्यावहारिक विधि से परिचित कराना।\n\n### निबंध की परिभाषा और चार प्रमुख भेद\n- **शाब्दिक अर्थ:** **नि + बंध = अच्छी तरह बँधा हुआ**। अर्थात् किसी एक विषय पर अपने विचारों और भावों को क्रमबद्ध, संक्षिप्त तथा प्रभावशाली गद्य में बाँधकर प्रस्तुत करना निबंध कहलाता है। आचार्य रामचंद्र शुक्ल ने कहा है — **\"यदि गद्य कवियों या लेखकों की कसौटी है, तो निबंध गद्य की कसौटी है।\"**\n- **निबंध के चार प्रमुख भेद:**\n  1. **वर्णनात्मक निबंध:** किसी स्थान, दृश्य, ऋतु या पर्व का सजीव चित्रण (जैसे: *वसंत ऋतु*, *मेरा गाँव*, *छठ पर्व*)।\n  2. **विवरणात्मक निबंध:** किसी ऐतिहासिक घटना, यात्रा या महापुरुष की जीवनी का क्रमबद्ध विवरण (जैसे: *नालंदा की यात्रा*, *डॉ. राजेन्द्र प्रसाद*)।\n  3. **विचारात्मक निबंध:** किसी सामाजिक, वैज्ञानिक या राष्ट्रीय समस्या पर तर्कपूर्ण चिंतन (जैसे: *विज्ञान: वरदान या अभिशाप*, *पर्यावरण संरक्षण*, *बेरोजगारी*)।\n  4. **भावात्मक निबंध:** हृदय के कोमल भावों व कल्पना की प्रधानता (जैसे: *मित्रता*, *परोपकार*, *मातृभूमि प्रेम*)।",
    "concept_md_en": "### Author Profile: Jagdish Narayan Chaubey\n- **Born:** 1939 in Bhojpur/Arrah, Bihar; educator and prose writer.\n- **Objective:** To equip Class 9 learners with practical mastery over essay definition, types, and structured composition.\n\n### Definition & Four Types of Essays\n- **Etymology:** **Ni + Bandh** = \"tightly knitted together\" — presenting ideas coherently, concisely, and effectively in prose. As Acharya Ramchandra Shukla noted, *\"If prose is the touchstone of writers, the essay is the touchstone of prose.\"*\n- **Four Main Categories:**\n  1. **Descriptive (वर्णनात्मक):** Seasons, places, festivals (e.g., *Spring*, *Chhath Festival*).\n  2. **Narrative (विवरणात्मक):** Historical events, journeys, biographies (e.g., *Visit to Nalanda*).\n  3. **Reflective / Analytical (विचारात्मक):** Logical analysis of social or scientific topics (e.g., *Environmental Protection*).\n  4. **Emotional / Lyrical (भावात्मक):** Heartfelt ideals (e.g., *Friendship*, *Patriotism*).",
    "exam_tip_hi": "आचार्य रामचंद्र शुक्ल का अमर कथन याद रखें — **\"निबंध गद्य की कसौटी है\"** — तथा निबंध के **चार भेद** और **तीन अंग** (प्रस्तावना, मध्यभाग, उपसंहार) पक्के कर लें।",
    "exam_tip_en": "Remember Shukla’s quote (*\"The essay is the touchstone of prose\"*), the **four essay types**, and the **three structural parts**.",
    "glossary_terms": [
      {
        "term_hi": "प्रस्तावना (भूमिका)",
        "term_en": "Introduction",
        "pronunciation_hi": "प्रस्-ता-व-ना",
        "definition_hi": "निबंध का आरंभिक अनुच्छेद जिसमें विषय का आकर्षक परिचय दिया जाता है।",
        "definition_en": "Opening paragraph introducing the topic engagingly."
      },
      {
        "term_hi": "उपसंहार",
        "term_en": "Conclusion",
        "pronunciation_hi": "उ-प-सं-हार",
        "definition_hi": "निबंध का अंतिम सारगर्भित व निष्कर्षात्मक अनुच्छेद।",
        "definition_en": "Closing paragraph summarizing the essay’s key takeaway."
      },
      {
        "term_hi": "कसौटी",
        "term_en": "Touchstone / Ultimate Test",
        "pronunciation_hi": "क-सौ-टी",
        "definition_hi": "सोने या गुण की शुद्धता परखने का प्रमाणिक मानदंड।",
        "definition_en": "Standard used to test true quality or excellence."
      }
    ],
    "quick_check": {
      "q_hi": "शाब्दिक दृष्टि से \"निबंध\" शब्द किन दो अंशों से बना है और इसका क्या अर्थ है?",
      "q_en": "From which two parts is the word \"Nibandh\" formed, and what does it mean?",
      "answer_hi": "**नि + बंध** — जिसका अर्थ है **भलीभाँति या अच्छी तरह बँधा हुआ**।",
      "answer_en": "**Ni + Bandh** — meaning **well-knitted or tightly bound together**."
    }
  },
  {
    "id": "hin9-5-sec3",
    "order": 3,
    "heading_hi": "3. उत्तम निबंध के पाँच अनिवार्य गुण एवं परीक्षा में पूरे अंक पाने की विधि",
    "heading_en": "3. Five Essential Qualities of a Top-Scoring Essay",
    "analogy_hi": "जिस प्रकार माला के मोती बिना धागे के बिखर जाते हैं, उसी प्रकार अच्छे विचार भी यदि क्रमबद्ध न हों तो निबंध प्रभाव खो देता है। जगदीश नारायण चौबे हमें वही \"धागा\" सिखाते हैं।",
    "analogy_en": "Just as pearls scatter without a thread, good ideas lose impact without logical order. Jagdish Narayan Chaubey hands students that exact thread.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उत्तम निबंध के पाँच अनिवार्य गुण बनाम सामान्य छात्र-त्रुटियाँ",
      "title_en": "Five Essential Essay Qualities vs. Common Student Pitfalls",
      "headers_hi": [
        "गुण",
        "आदर्श अभ्यास (10/10 अंक)",
        "बचने योग्य त्रुटि"
      ],
      "headers_en": [
        "Quality",
        "Topper Practice (10/10)",
        "Pitfall to Avoid"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. विषय-केंद्रितता",
            "प्रत्येक अनुच्छेद मुख्य विषय से सीधे जुड़ा हो",
            "अप्रासंगिक कहानियों से पन्ने भरना"
          ],
          "cells_en": [
            "1. Focus",
            "Every paragraph stays tightly on topic",
            "Padding pages with unrelated stories"
          ]
        },
        {
          "cells_hi": [
            "2. क्रमबद्धता",
            "प्रस्तावना -> मुख्य बिंदु -> उपसंहार का स्पष्ट क्रम",
            "निष्कर्ष की बात शुरू में और परिचय अंत में लिखना"
          ],
          "cells_en": [
            "2. Coherence",
            "Clear flow: Intro -> Body -> Conclusion",
            "Scrambling points out of logical order"
          ]
        },
        {
          "cells_hi": [
            "3. भाषा-शुद्धता",
            "सरल, स्पष्ट, मुहावरेदार व वर्तनी-शुद्ध हिंदी",
            "अशुद्ध वर्तनी व एक ही वाक्य बार-बार दोहराना"
          ],
          "cells_en": [
            "3. Clarity",
            "Crisp, idiomatic, error-free Hindi",
            "Spelling errors and repetitive sentences"
          ]
        },
        {
          "cells_hi": [
            "4. मौलिकता",
            "अपने विचार, बिहार के स्थानीय उदाहरण व सूक्तियाँ",
            "रटी-रटाई नीरस पंक्तियाँ ज्यों-की-त्यों उतारना"
          ],
          "cells_en": [
            "4. Originality",
            "Fresh thoughts, Bihar examples & quotes",
            "Copying dry rote lines blindly"
          ]
        },
        {
          "cells_hi": [
            "5. संतुलित शब्द-सीमा",
            "दिए गए शब्द-सीमा (250–300 शब्द) का पालन",
            "बहुत छोटा (50 शब्द) या अनावश्यक लंबा लिखना"
          ],
          "cells_en": [
            "5. Balanced Length",
            "Respecting the 250–300 word target",
            "Writing too little or rambling endlessly"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ 9 व पाठ 10 का व्यावहारिक संबंध\n- **शरद जोशी का *रेल-यात्रा* स्वयं एक श्रेष्ठ व्यंग्यात्मक निबंध है!** इसमें आकर्षक भूमिका है, मध्यभाग में सजीव उदाहरण हैं, मुहावरेदार भाषा है और अंत में गहरा विचार है।\n- यदि आप *निबंध* पाठ के सिद्धांतों को *रेल-यात्रा* पर लागू करके देखें, तो आप स्वयं बेहतरीन निबंध लिखना सीख जाएँगे।",
    "concept_md_en": "### Practical Link Between Chapters 9 & 10\n- **Sharad Joshi’s *Rail-Yatra* is itself a masterclass in satirical essay writing!** It combines a lively hook, vivid concrete examples, crisp phrasing, and a memorable conclusion.\n- Applying Chaubey’s essay blueprint to Joshi’s prose trains you to write high-scoring board essays.",
    "exam_tip_hi": "परीक्षा में निबंध लिखने से पहले 2 मिनट में रफ पर **रूपरेखा (4–5 उपशीर्षक)** बना लें — इससे विचार कभी नहीं भटकते।",
    "exam_tip_en": "Spend 2 minutes jotting down a 4–5 heading outline before writing any exam essay — your flow stays razor-sharp.",
    "glossary_terms": [
      {
        "term_hi": "क्रमबद्धता",
        "term_en": "Logical Sequence / Coherence",
        "pronunciation_hi": "क्रम-बद्-ध-ता",
        "definition_hi": "विचारों को एक के बाद एक सुव्यवस्थित और तार्किक क्रम में जोड़ना।",
        "definition_en": "Arranging ideas in smooth, logical progression."
      },
      {
        "term_hi": "मौलिकता",
        "term_en": "Originality",
        "pronunciation_hi": "मौ-लि-क-ता",
        "definition_hi": "नकल के बजाय अपने स्वयं के चिंतन व अनुभव से लिखने का गुण।",
        "definition_en": "Authenticity of one’s own thoughts rather than rote imitation."
      }
    ],
    "quick_check": {
      "q_hi": "निबंध के तीन अनिवार्य संरचनात्मक अंग कौन-कौन से हैं?",
      "q_en": "Name the three essential structural parts of an essay.",
      "answer_hi": "**(1) प्रस्तावना (भूमिका)**, **(2) मध्यभाग (विषय-विस्तार)** और **(3) उपसंहार (निष्कर्ष)**।",
      "answer_en": "**(1) Introduction**, **(2) Body**, and **(3) Conclusion**."
    }
  },
  {
    "id": "hin9-5-sec4",
    "order": 4,
    "heading_hi": "4. पाठ 9 व 10 का तुलनात्मक रिवीजन चार्ट",
    "heading_en": "4. Comparative Revision Matrix for Chapters 9 & 10",
    "analogy_hi": "दोनों पाठ गद्य की शक्ति दिखाते हैं — एक पाठ **व्यंग्य** की धार से समाज सुधारता है, तो दूसरा **निबंध-शिल्प** से छात्र की लेखनी सँवारता है।",
    "analogy_en": "Both chapters showcase the power of prose — one reforms society through **satire**, the other sharpens student writing through **essay craft**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रेल-यात्रा (पाठ 9) बनाम निबंध (पाठ 10) — परीक्षा सार",
      "title_en": "Rail-Yatra (Ch 9) vs. Nibandh (Ch 10) — Exam Summary",
      "headers_hi": [
        "बिंदु",
        "रेल-यात्रा (शरद जोशी)",
        "निबंध (जगदीश नारायण चौबे)"
      ],
      "headers_en": [
        "Parameter",
        "Rail-Yatra (Sharad Joshi)",
        "Nibandh (Jagdish Narayan Chaubey)"
      ],
      "rows": [
        {
          "cells_hi": [
            "लेखक व जन्म",
            "शरद जोशी (21 मई 1931, उज्जैन)",
            "जगदीश नारायण चौबे (1939, भोजपुर, बिहार)"
          ],
          "cells_en": [
            "Author & Birth",
            "Sharad Joshi (1931, Ujjain)",
            "Jagdish Narayan Chaubey (1939, Bhojpur, Bihar)"
          ]
        },
        {
          "cells_hi": [
            "साहित्यिक विधा",
            "हास्य-व्यंग्य निबंध",
            "विचारात्मक / शिक्षामूलक निबंध"
          ],
          "cells_en": [
            "Genre",
            "Humorous-satirical essay",
            "Reflective / instructional essay"
          ]
        },
        {
          "cells_hi": [
            "मुख्य विषय",
            "भारतीय रेल की अव्यवस्था, देरी व यात्री का व्यंग्यात्मक धैर्य",
            "निबंध की परिभाषा, अंग, भेद और लेखन-कला"
          ],
          "cells_en": [
            "Core Theme",
            "Train delays, overcrowding & passengers’ ironic patience",
            "Essay definition, structure, types & writing craft"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख गुण/संदेश",
            "व्यवस्था-सुधार व नागरिक संवेदनशीलता",
            "सुगठित, मौलिक व प्रभावशाली गद्य-लेखन"
          ],
          "cells_en": [
            "Key Message",
            "Civic accountability and systemic reform",
            "Structured, original, and persuasive writing"
          ]
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों के प्रमुख परीक्षोपयोगी सूत्र\n- **शरद जोशी:** हँसी के पीछे सामाजिक यथार्थ (रेल-यात्रा की कठिनाइयों को दार्शनिक उपमा देकर व्यवस्था पर कटाक्ष)।\n- **जगदीश नारायण चौबे:** निबंध = विचारों का सुगठित प्रवाह (न कम, न अनावश्यक अधिक — सीधे मुद्दे की बात)।",
    "concept_md_en": "### High-Yield Exam Takeaways\n- **Sharad Joshi:** Uses philosophical irony about train hardships to expose administrative negligence.\n- **Jagdish Narayan Chaubey:** Equips learners to master essay structure for both Class 9 and Class 10 Board papers.",
    "exam_tip_hi": "याद रखें: **जगदीश नारायण चौबे** बिहार के भोजपुर जिले के विद्वान हैं, और **शरद जोशी** मध्य प्रदेश के उज्जैन के विश्वप्रसिद्ध व्यंग्यकार।",
    "exam_tip_en": "Remember: **Jagdish Narayan Chaubey** hails from Bhojpur (Bihar), while **Sharad Joshi** was born in Ujjain (MP).",
    "glossary_terms": [
      {
        "term_hi": "विचारात्मक निबंध",
        "term_en": "Reflective / Analytical Essay",
        "pronunciation_hi": "वि-चा-रात्-मक नि-बंध",
        "definition_hi": "तर्क, चिंतन और बुद्धि-प्रधान विश्लेषण वाला निबंध।",
        "definition_en": "Essay driven by logical reasoning and critical analysis."
      },
      {
        "term_hi": "कटाक्ष",
        "term_en": "Ironic Remark / Jibe",
        "pronunciation_hi": "क-टाक्-ष",
        "definition_hi": "परोक्ष व पैने शब्दों में किसी दोष की ओर संकेत करना।",
        "definition_en": "Sharp indirect remark pointing out a flaw."
      }
    ],
    "quick_check": {
      "q_hi": "\"विज्ञान: वरदान या अभिशाप\" किस प्रकार के निबंध का उदाहरण है?",
      "q_en": "Which type of essay is \"Science: Boon or Bane\"?",
      "answer_hi": "**विचारात्मक निबंध** (क्योंकि इसमें तर्क और चिंतन की प्रधानता होती है)।",
      "answer_en": "**Reflective / Analytical essay** (विचारात्मक निबंध)."
    }
  },
  {
    "id": "hin9-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 9 व 10 के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक उत्तर नीचे दिए जा रहे हैं।",
    "analogy_en": "Complete textbook exercise answers and explanations for Chapters 9 and 10.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 9 व 10 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 9 & 10 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 9 · प्र.1: लेखक ने भारतीय रेल की तुलना अध्यात्म से क्यों की है?",
            "क्योंकि देरी, भीड़ और असुविधाएँ झेलते-झेलते भारतीय यात्री में संत जैसा अद्भुत धैर्य व वैराग्य पैदा हो जाता है — यह व्यवस्था पर तीखा व्यंग्य है।",
            "Satirically, enduring chronic delays and crowds breeds saint-like patience and detachment in passengers."
          ],
          "cells_en": [
            "Ch 9 · Q1: Why does Joshi compare train travel to spirituality?",
            "देरी व कष्ट सहते-सहते यात्री में संत जैसा धैर्य आ जाता है — यह तीखा व्यंग्य है।",
            "Because enduring delays and discomfort ironically fosters saintly patience."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र.2: रेल-यात्रा में यात्रियों को किन समस्याओं का सामना करना पड़ता है?",
            "गाड़ियों की अनिश्चित देरी, खचाखच भीड़, सीट के लिए संघर्ष, टूटे पंखे-बत्ती और गंदगी।",
            "Unpredictable delays, severe overcrowding, fight for seats, broken fans/lights, and poor hygiene."
          ],
          "cells_en": [
            "Ch 9 · Q2: What hardships do train passengers face?",
            "लेटलतीफी, अत्यधिक भीड़, असुविधाजनक डिब्बे व प्रशासनिक लापरवाही।",
            "Chronic delays, overcrowding, broken fixtures, and apathy."
          ]
        },
        {
          "cells_hi": [
            "पाठ 9 · प्र.3: व्यंग्यकार का मूल उद्देश्य क्या है?",
            "केवल हँसाना नहीं, बल्कि रेल प्रशासन व समाज को जगाकर यात्रा-सुविधाओं में सुधार लाना।",
            "Not mere laughs, but awakening authorities and citizens to improve public transport."
          ],
          "cells_en": [
            "Ch 9 · Q3: What is the satirist’s real aim?",
            "रेल व्यवस्था की कमियाँ उजागर कर सुधार की चेतना जगाना।",
            "Exposing systemic flaws to inspire real public-service improvement."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.1: निबंध किसे कहते हैं?",
            "किसी एक विषय पर अपने विचारों और भावों को क्रमबद्ध, संक्षिप्त तथा सुगठित गद्य में प्रस्तुत करना निबंध कहलाता है।",
            "A well-knitted, coherent, and concise prose composition on a single theme."
          ],
          "cells_en": [
            "Ch 10 · Q1: How is an essay defined?",
            "विचारों व भावों का क्रमबद्ध, संक्षिप्त व सुगठित गद्य-बंधन।",
            "Coherent, concise, and well-structured prose on a unified topic."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.2: निबंध के प्रमुख भेद कौन-कौन से हैं?",
            "चार मुख्य भेद: वर्णनात्मक, विवरणात्मक, विचारात्मक और भावात्मक।",
            "Four types: Descriptive, Narrative, Reflective, and Emotional."
          ],
          "cells_en": [
            "Ch 10 · Q2: Name the main types of essays.",
            "वर्णनात्मक, विवरणात्मक, विचारात्मक और भावात्मक।",
            "Descriptive, Narrative, Reflective, and Emotional."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 · प्र.3: अच्छे निबंध की तैयारी कैसे करनी चाहिए?",
            "पहले विषय पर चिंतन कर रूपरेखा बनाएँ, फिर प्रस्तावना, मध्यभाग और उपसंहार में शुद्ध व मौलिक भाषा से लिखें।",
            "Brainstorm an outline first, then write cleanly across Intro, Body, and Conclusion with originality."
          ],
          "cells_en": [
            "Ch 10 · Q3: How should one prepare a good essay?",
            "रूपरेखा बनाकर प्रस्तावना, मध्यभाग व उपसंहार में शुद्ध भाषा से लिखें।",
            "Draft an outline first, then write clearly across Intro, Body, and Conclusion."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या\n1. **\"यदि आपमें धैर्य नहीं है, तो एक बार भारतीय रेल में सफर कर लीजिए।\"** (*रेल-यात्रा*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 9 (शरद जोशी)।\n   - **व्याख्या:** लेखक हास्य-व्यंग्य के द्वारा बताते हैं कि रेलगाड़ियों की अनिश्चित देरी और भीड़ इतनी कठिन परीक्षा लेती है कि अधैर्य व्यक्ति भी विवश होकर शांत व सहनशील बन जाता है।\n2. **\"निबंध गद्य की कसौटी है।\"** (*निबंध*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 10 (जगदीश नारायण चौबे द्वारा उद्धृत आचार्य शुक्ल का विचार)।\n   - **व्याख्या:** लेखक के भाषा-अधिकार, विचार-गहराई और अभिव्यक्ति-कौशल की सच्ची परीक्षा निबंध-लेखन में ही होती है।",
    "concept_md_en": "### Key Contextual Explanations\n1. **\"If you lack patience, just take one Indian train journey\"** (*Rail-Yatra*): Joshi’s sharp irony highlights how chronic delays test human endurance to the limit.\n2. **\"The essay is the touchstone of prose\"** (*Nibandh*): Mastery over language, clarity of thought, and persuasive flow are truly tested in essay writing.",
    "exam_tip_hi": "दोनों पाठों से एक-एक सप्रसंग व्याख्या या 2-अंकीय प्रश्न लगभग तय रहता है — ऊपर के दोनों उदाहरण भलीभाँति याद रखें।",
    "exam_tip_en": "Keep both explanations ready — they frequently appear as 2-mark or 5-mark prompts.",
    "glossary_terms": [
      {
        "term_hi": "वैराग्य",
        "term_en": "Detachment",
        "pronunciation_hi": "वै-राग्-य",
        "definition_hi": "सुख-दुख की अपेक्षा छोड़कर मन की उदासीन शांति (रेल-यात्रा में व्यंग्य-प्रयोग)।",
        "definition_en": "Detachment from worldly comfort — used satirically in Rail-Yatra."
      },
      {
        "term_hi": "रूपरेखा",
        "term_en": "Outline / Blueprint",
        "pronunciation_hi": "रू-प-रे-खा",
        "definition_hi": "निबंध लिखने से पूर्व तैयार किए गए मुख्य उपशीर्षकों का क्रम।",
        "definition_en": "Pre-writing sequence of main headings for an essay."
      }
    ],
    "quick_check": {
      "q_hi": "किस प्रसिद्ध आलोचक ने कहा था कि \"निबंध गद्य की कसौटी है\"?",
      "q_en": "Which famous critic stated that \"the essay is the touchstone of prose\"?",
      "answer_hi": "**आचार्य रामचंद्र शुक्ल** ने।",
      "answer_en": "**Acharya Ramchandra Shukla**."
    }
  },
  {
    "id": "hin9-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "इस इकाई से सीधे OMR व लघु-दीर्घ प्रश्न बनते हैं। नीचे उच्च-आवृत्ति प्रश्न बैंक दिया गया है।",
    "analogy_en": "High-yield annual exam question bank covering Chapters 9 and 10.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 9–10)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 9–10)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"रेल-यात्रा\" पाठ के लेखक व विधा क्या हैं?",
            "शरद जोशी · विधा: व्यंग्य।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Author and genre of \"Rail-Yatra\"?",
            "Sharad Joshi · Genre: Satire."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"जीप पर सवार इल्लियाँ\" किनका प्रसिद्ध व्यंग्य संग्रह है?",
            "शरद जोशी का।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Jeep par Sawar Illiyan\"?",
            "Sharad Joshi."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "गोधूलि भाग-1 के \"निबंध\" पाठ के लेखक कौन हैं?",
            "जगदीश नारायण चौबे।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote the chapter \"Nibandh\" in Godhuli-1?",
            "Jagdish Narayan Chaubey."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "निबंध के मुख्यतः कितने अंग होते हैं?",
            "तीन (प्रस्तावना, मध्यभाग, उपसंहार)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "How many main structural parts does an essay have?",
            "Three (Introduction, Body, Conclusion)."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "वर्णनात्मक और विचारात्मक निबंध में क्या अंतर है?",
            "वर्णनात्मक में स्थान/ऋतु का दृश्य-चित्रण होता है; विचारात्मक में किसी समस्या पर तर्कपूर्ण चिंतन होता है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Distinguish descriptive and reflective essays.",
            "Descriptive portrays scenes/festivals; reflective analyzes issues logically."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "\"रेल-यात्रा\" के व्यंग्य को स्पष्ट करें या उत्तम निबंध के गुण लिखें।",
            "रेल अव्यवस्था पर हास्य-कटाक्ष व सुधार-संदेश / 3 अंग, 4 भेद व 5 गुण।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Explain Rail-Yatra’s satire OR Qualities of a good essay.",
            "Humorous critique of railway chaos / 3 parts, 4 types & 5 qualities."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *शरद जोशी ने रेल-यात्रा में किन दो मानवीय प्रवृत्तियों पर कटाक्ष किया है?*\n   - **मॉडल उत्तर:** एक ओर उन्होंने रेल प्रशासन की **लापरवाही और समय के प्रति उदासीनता** पर कटाक्ष किया है, तो दूसरी ओर यात्रियों की **बिना विरोध सब कुछ सह लेने की आदत और अव्यवस्थित व्यवहार** पर व्यंग्य किया है।\n2. **प्रश्न:** *अच्छे निबंध में उपसंहार का क्या महत्व है?*\n   - **मॉडल उत्तर:** उपसंहार निबंध का अंतिम निष्कर्ष होता है जो पूरे लेख के विचारों को एक सूत्र में बाँधकर पाठक के मन पर स्थायी और सकारात्मक प्रभाव छोड़ता है।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Which two human tendencies does Sharad Joshi satirize?* **Ans:** Administrative negligence toward time/facilities on one hand, and passengers’ passive acceptance and chaotic boarding habits on the other.\n2. **Q:** *Why is the conclusion vital in an essay?* **Ans:** It synthesizes the essay’s arguments into a memorable, positive closing impression.",
    "exam_tip_hi": "वार्षिक परीक्षा के रचना खण्ड में 10 अंकों का निबंध आता है — पाठ 10 के नियम सीधे वहीं लागू करके 9–10/10 अंक लाए जा सकते हैं!",
    "exam_tip_en": "Apply Chapter 10’s exact rules directly to the 10-mark annual exam essay to score 9–10/10!",
    "glossary_terms": [
      {
        "term_hi": "सुगठित",
        "term_en": "Well-Structured",
        "pronunciation_hi": "सु-ग-ठित",
        "definition_hi": "सुंदर व मजबूत ढंग से व्यवस्थित और क्रमबद्ध।",
        "definition_en": "Neatly organized and tightly structured."
      },
      {
        "term_hi": "समयबद्धता",
        "term_en": "Punctuality",
        "pronunciation_hi": "स-मय-बद्-ध-ता",
        "definition_hi": "निर्धारित समय के अनुसार कार्य पूरा करने का अनुशासन।",
        "definition_en": "Discipline of completing tasks strictly on schedule."
      }
    ],
    "quick_check": {
      "q_hi": "शरद जोशी को भारत सरकार द्वारा किस नागरिक सम्मान से अलंकृत किया गया था?",
      "q_en": "Which civilian honour was conferred upon Sharad Joshi by the Government of India?",
      "answer_hi": "**पद्मश्री (1990)**।",
      "answer_en": "**Padma Shri (1990)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "रेल-यात्रा",
      "fact_hi": "लेखक: शरद जोशी (जन्म: 21 मई 1931, उज्जैन) · विधा: व्यंग्य · सम्मान: पद्मश्री (1990)।",
      "fact_en": "Author: Sharad Joshi (b. 21 May 1931, Ujjain) · Genre: Satire · Award: Padma Shri (1990)."
    },
    {
      "tag": "शरद जोशी कृतियाँ",
      "fact_hi": "जीप पर सवार इल्लियाँ, परिक्रमा, रहा किनारे बैठ, किसी बहाने, हम भ्रष्टन के भ्रष्ट हमारे।",
      "fact_en": "Jeep par Sawar Illiyan, Parikrama, Raha Kinare Baith, Kisi Bahane."
    },
    {
      "tag": "निबंध पाठ",
      "fact_hi": "लेखक: जगदीश नारायण चौबे (1939, भोजपुर, बिहार) · नि + बंध = भलीभाँति बँधा हुआ।",
      "fact_en": "Author: Jagdish Narayan Chaubey (1939, Bhojpur, Bihar) · Ni + Bandh = Well-knitted."
    },
    {
      "tag": "निबंध सूत्र",
      "fact_hi": "3 अंग: प्रस्तावना, मध्यभाग, उपसंहार · 4 भेद: वर्णनात्मक, विवरणात्मक, विचारात्मक, भावात्मक।",
      "fact_en": "3 Parts: Intro, Body, Conclusion · 4 Types: Descriptive, Narrative, Reflective, Emotional."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र \"रेल-यात्रा\" को यात्रा-वृत्तांत लिख देते हैं।",
      "mistake_en": "Classifying Rail-Yatra as a travelogue.",
      "fix_hi": "गोधूलि भाग-1 में *रेल-यात्रा* की विधा **व्यंग्य** है।",
      "fix_en": "In Godhuli-1, *Rail-Yatra* belongs to the **Satire (व्यंग्य)** genre."
    },
    {
      "mistake_hi": "निबंध के \"अंग\" (3) और \"भेद\" (4) को आपस में उलझा देना।",
      "mistake_en": "Confusing the 3 parts of an essay with its 4 types.",
      "fix_hi": "अंग = 3 (प्रस्तावना, मध्यभाग, उपसंहार); भेद = 4 (वर्णनात्मक, विवरणात्मक, विचारात्मक, भावात्मक)।",
      "fix_en": "Parts = 3 (Intro, Body, Conclusion); Types = 4 (Descriptive, Narrative, Reflective, Emotional)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रेल-यात्रा में निहित प्रशासनिक व सामाजिक व्यंग्य",
      "topic_en": "Administrative and social satire in Rail-Yatra",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "निबंध की परिभाषा, तीन अंग और चार भेद",
      "topic_en": "Definition, three parts, and four types of essay",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch5',
  2,
  'छात्र व्यंग्य विधा के माध्यम से सामाजिक-प्रशासनिक सुधार के महत्व को समझेंगे तथा उत्तम निबंध के 3 अंग, 4 भेद और 5 गुणों को व्यावहारिक लेखन में लागू कर सकेंगे।',
  'Students will appreciate satire as a tool for civic reform and apply the 3 parts, 4 types, and 5 qualities of effective essay writing.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "रेल-यात्रा — हास्य-व्यंग्य का सस्वर पठन व नागरिक दायित्व संवाद",
    "phase_en": "Rail-Yatra — Expressive Satirical Reading & Civic Dialogue",
    "teacher_action_hi": "पाठ के व्यंग्यात्मक संवादों को उचित उतार-चढ़ाव के साथ पढ़ें। ब्लैकबोर्ड पर हँसी बनाम सुधार-संदेश के दो कॉलम बनाकर शरद जोशी की भाषा-शक्ति समझाएँ।",
    "teacher_action_en": "Read satirical passages with lively vocal modulation. Compare humour vs. reform message on the board.",
    "student_check_hi": "तीन छात्रों से पूछें: \"व्यंग्य और साधारण मज़ाक में क्या अंतर है?\"",
    "student_check_en": "Ask three students to distinguish meaningful satire from mere joking."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "निबंध-कला — लाइव रूपरेखा निर्माण अभ्यास",
    "phase_en": "Essay Craft — Live Outline Building Practice",
    "teacher_action_hi": "ब्लैकबोर्ड पर 3 अंग और 4 भेद समझाकर \"मेरा विद्यालय\" या \"पर्यावरण संरक्षण\" पर कक्षा के साथ मिलकर 4 उपशीर्षकों की रूपरेखा तैयार करें।",
    "teacher_action_en": "Teach the 3 parts and 4 types on the board, then co-create a 4-heading essay outline with the class.",
    "student_check_hi": "प्रत्येक छात्र से किसी एक विषय के 3 अंग (प्रस्तावना, मध्यभाग, उपसंहार) के बिंदु कॉपी में लिखवाकर जाँचें।",
    "student_check_en": "Verify every student’s notebook outline covering Intro, Body, and Conclusion."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 5 (पाठ 9 व 10)",
    "heading_en": "Blackboard Master Box — Prose Unit 5 (Ch 9 & 10)",
    "points_hi": [
      "रेल-यात्रा: शरद जोशी (उज्जैन, 1931) · विधा: व्यंग्य · जीप पर सवार इल्लियाँ",
      "व्यंग्य का लक्ष्य: रेल की लेटलतीफी, भीड़, बदहाली व व्यवस्था-सुधार की चेतना",
      "निबंध: जगदीश नारायण चौबे (भोजपुर, 1939) · नि + बंध = भलीभाँति बँधा हुआ",
      "3 अंग = प्रस्तावना, मध्यभाग, उपसंहार · 4 भेद = वर्णनात्मक, विवरणात्मक, विचारात्मक, भावात्मक"
    ],
    "points_en": [
      "Rail-Yatra: Sharad Joshi (Ujjain, 1931) · Satire · Jeep par Sawar Illiyan",
      "Satire target: Delays, overcrowding, broken amenities & civic reform",
      "Nibandh: Jagdish Narayan Chaubey (Bhojpur, 1939) · Ni + Bandh = Well-knitted",
      "3 Parts: Intro, Body, Conclusion · 4 Types: Descriptive, Narrative, Reflective, Emotional"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "निबंध का प्रकार पहचानो — 5-मिनट रैपिड खेल",
    "title_en": "Identify the Essay Type — 5-Min Rapid Game",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "शिक्षक 8 निबंध शीर्षक बोलें (जैसे छठ पर्व, विज्ञान के चमत्कार, मेरी राजगीर यात्रा, मित्रता) और छात्र हाथ उठाकर उसका सही भेद (वर्णनात्मक/विवरणात्मक/विचारात्मक/भावात्मक) बताएँ।",
    "steps_en": "Teacher announces 8 essay titles; students quickly classify each into Descriptive, Narrative, Reflective, or Emotional."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "निबंध के 3 अंग और 4 भेदों के 2-2 उदाहरण कॉपी में लिखें।",
    "task_en": "Write 2 examples each for the 4 essay types and list the 3 essay parts."
  },
  {
    "level": "BOARD",
    "task_hi": "\"रेल-यात्रा में शरद जोशी ने किन समस्याओं पर व्यंग्य किया है?\" — 2-अंकीय उत्तर लिखें।",
    "task_en": "Write a 2-mark answer listing the railway issues satirized by Sharad Joshi."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पाठ 10 के नियमों का पालन करते हुए \"मेरा बिहार, मेरा गौरव\" विषय पर 200 शब्दों का सुगठित निबंध लिखें।",
    "task_en": "Applying Chapter 10’s rules, write a well-structured 200-word essay on \"Mera Bihar, Mera Gaurav.\""
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि निबंध केवल लंबा लिखने से पूरे अंक मिलते हैं।",
    "misconception_en": "Students believe sheer page length earns top essay marks.",
    "correction_hi": "बताएँ कि शब्द-सीमा के भीतर सटीक रूपरेखा, शुद्ध वर्तनी, मौलिक उदाहरण और स्पष्ट उपसंहार ही पूरे अंक दिलाते हैं।",
    "correction_en": "Clarify that clear structure, clean spelling, relevant examples, and a crisp conclusion earn top marks."
  },
  {
    "misconception_hi": "छात्र व्यंग्य को केवल चुटकुला मान लेते हैं।",
    "misconception_en": "Students equate satire with casual jokes.",
    "correction_hi": "स्पष्ट करें कि व्यंग्य के पीछे गहरी सामाजिक पीड़ा और व्यवस्था को बेहतर बनाने की सकारात्मक इच्छा छिपी होती है।",
    "correction_en": "Explain that genuine satire hides serious social concern and an urge to improve society."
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
    '10000025-0005-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'शरद जोशी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'रेल-यात्रा के लेखक, विधा, जन्म-स्थान और प्रमुख व्यंग्य संग्रह दोहराएँ।',
    'Recall the author, genre, birthplace, and key books of Rail-Yatra.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "रेल-यात्रा — लेखक, जन्म, विधा, सम्मान और 3 प्रसिद्ध व्यंग्य संग्रह बताएँ।",
  "front_en": "Rail-Yatra — Author, birth, genre, award, and 3 famous satire books.",
  "back_hi": "लेखक: शरद जोशी (21 मई 1931, उज्जैन) · विधा: व्यंग्य · सम्मान: पद्मश्री (1990) · संग्रह: जीप पर सवार इल्लियाँ, परिक्रमा, रहा किनारे बैठ।",
  "back_en": "Author: Sharad Joshi (1931, Ujjain) · Genre: Satire · Award: Padma Shri (1990) · Books: Jeep par Sawar Illiyan, Parikrama, Raha Kinare Baith.",
  "pronunciation_hi": "श-रद जो-शी · व्यं-ग्य · उज्-जैन",
  "mnemonic_hi": "ट्रिक: उज्जैन के शरद जोशी = जीप पर इल्लियाँ और रेल-यात्रा का व्यंग्य!",
  "mnemonic_en": "Tip: Sharad Joshi of Ujjain = Satire on jeeps and trains!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध संरचना फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'निबंध के लेखक, अर्थ, तीन अंग और चार भेद याद करें।',
    'Recall the author, meaning, three parts, and four types of Nibandh.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "निबंध पाठ — लेखक, शाब्दिक अर्थ, 3 संरचनात्मक अंग और 4 मुख्य भेद बताएँ।",
  "front_en": "Nibandh chapter — Author, etymology, 3 parts, and 4 main types.",
  "back_hi": "लेखक: जगदीश नारायण चौबे (भोजपुर) · अर्थ: नि + बंध (अच्छी तरह बँधा हुआ) · 3 अंग: प्रस्तावना, मध्यभाग, उपसंहार · 4 भेद: वर्णनात्मक, विवरणात्मक, विचारात्मक, भावात्मक।",
  "back_en": "Author: J.N. Chaubey (Bhojpur) · Meaning: Well-knitted · 3 Parts: Intro, Body, Conclusion · 4 Types: Descriptive, Narrative, Reflective, Emotional.",
  "pronunciation_hi": "प्रस्-ता-व-ना · म-ध्य-भाग · उ-प-सं-हार",
  "mnemonic_hi": "ट्रिक: 3 अंग (प्र-म-उ) और 4 भेद (वर्णन-विवरण-विचार-भाव)!",
  "mnemonic_en": "Tip: 3 Parts (Intro-Body-End) & 4 Types (Describe-Narrate-Reflect-Feel)!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'पाठ 9–10 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A को स्तंभ B के सही उत्तर से मिलाएँ:',
    'Match Column A with its correct counterpart in Column B:',
    NULL, NULL,
    'लेखकों और निबंध के भेदों को सटीक उदाहरणों से जोड़ें।', 'Pair authors and essay categories with their exact matches.',
    'शरद जोशी = रेल-यात्रा (व्यंग्य), जगदीश नारायण चौबे = निबंध, प्रस्तावना = निबंध का आरंभिक अंग, विचारात्मक = तर्क-चिंतन प्रधान निबंध।', 'All four pairs match Chapters 9 and 10 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 9 व 10 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 9 and 10",
  "pairs": [
    {
      "id": "h9c5-m1",
      "left_hi": "शरद जोशी",
      "left_en": "Sharad Joshi",
      "right_hi": "रेल-यात्रा व्यंग्य के रचनाकार",
      "right_en": "Author of the satire Rail-Yatra"
    },
    {
      "id": "h9c5-m2",
      "left_hi": "जगदीश नारायण चौबे",
      "left_en": "Jagdish Narayan Chaubey",
      "right_hi": "गोधूलि-1 के \"निबंध\" पाठ के लेखक",
      "right_en": "Author of the \"Nibandh\" chapter"
    },
    {
      "id": "h9c5-m3",
      "left_hi": "प्रस्तावना (भूमिका)",
      "left_en": "Introduction",
      "right_hi": "निबंध का आकर्षक आरंभिक अंग",
      "right_en": "Opening part of an essay"
    },
    {
      "id": "h9c5-m4",
      "left_hi": "विचारात्मक निबंध",
      "left_en": "Reflective Essay",
      "right_hi": "तर्क व समस्या-विश्लेषण प्रधान निबंध",
      "right_en": "Essay centered on logic and critical analysis"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'निबंध के महत्व का प्रसिद्ध कथन सही क्रम में सजाएँ:',
    'Arrange the famous statement on the importance of essays in order:',
    NULL, NULL,
    '"यदि गद्य" से प्रारंभ कर "कसौटी है" पर समाप्त करें।', 'Begin with "यदि गद्य" and finish with "कसौटी है".',
    'सही वाक्य: "यदि गद्य लेखकों की कसौटी है तो निबंध गद्य की कसौटी है"।', 'Correct sentence: "यदि गद्य लेखकों की कसौटी है तो निबंध गद्य की कसौटी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आचार्य शुक्ल का प्रसिद्ध निबंध-सूत्र बनाएँ",
  "prompt_en": "Assemble Shukla’s famous definition of the essay",
  "grammar_formula": "मिश्र वाक्य: यदि (शर्त उपवाक्य) + तो (प्रधान उपवाक्य)",
  "tokens": [
    "यदि",
    "गद्य",
    "लेखकों",
    "की",
    "कसौटी",
    "है",
    "तो",
    "निबंध",
    "गद्य",
    "की",
    "कसौटी",
    "है"
  ],
  "distractors": [
    "कविता",
    "कमज़ोरी"
  ],
  "correct_sentence": "यदि गद्य लेखकों की कसौटी है तो निबंध गद्य की कसौटी है",
  "pronunciation_hi": "य-दि गद्-य ले-ख-कों की क-सौ-टी है तो नि-बंध गद्-य की क-सौ-टी है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'रेल-यात्रा व्यंग्य के उद्देश्य वाला वाक्य सही क्रम में जोड़ें:',
    'Build the sentence stating the purpose of Rail-Yatra in order:',
    NULL, NULL,
    '"शरद जोशी" से शुरू करें और "करते हैं" पर समाप्त करें।', 'Start with "शरद जोशी" and conclude with "करते हैं".',
    'सही वाक्य: "शरद जोशी व्यंग्य के माध्यम से रेल व्यवस्था पर प्रहार करते हैं"।', 'Correct sentence: "शरद जोशी व्यंग्य के माध्यम से रेल व्यवस्था पर प्रहार करते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "शरद जोशी के व्यंग्य का उद्देश्य स्पष्ट करें",
  "prompt_en": "Build the sentence on Sharad Joshi’s satirical aim",
  "grammar_formula": "कर्ता (शरद जोशी) + करण (व्यंग्य के माध्यम से) + अधिकरण + क्रिया",
  "tokens": [
    "शरद",
    "जोशी",
    "व्यंग्य",
    "के",
    "माध्यम",
    "से",
    "रेल",
    "व्यवस्था",
    "पर",
    "प्रहार",
    "करते",
    "हैं"
  ],
  "distractors": [
    "प्रशंसा",
    "चुप"
  ],
  "correct_sentence": "शरद जोशी व्यंग्य के माध्यम से रेल व्यवस्था पर प्रहार करते हैं",
  "pronunciation_hi": "श-रद जो-शी व्यं-ग्य के माध्-यम से रेल व्य-वस्-था पर प्र-हार कर-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "उत्तम निबंध के तीन संरचनात्मक अंग और दो प्रमुख गुण लिखें" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "List the three structural parts and two key qualities of a good essay."',
    NULL, NULL,
    'प्रस्तावना-मध्यभाग-उपसंहार और क्रमबद्धता-भाषाशुद्धता दोनों को स्पष्ट करने वाला उत्तर चुनें।', 'Select the answer stating Intro-Body-Conclusion along with coherence and clarity.',
    'उत्तम निबंध के तीन अंग प्रस्तावना, मध्यभाग और उपसंहार हैं; इसके प्रमुख गुण क्रमबद्धता, शुद्ध भाषा और मौलिकता हैं।', 'An ideal essay has three parts (Intro, Body, Conclusion) and excels in coherence, clarity, and originality.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: उत्तम निबंध की संरचना (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Structure of an Ideal Essay (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "उत्तम निबंध के तीन अंग हैं — प्रस्तावना (भूमिका), मध्यभाग (विषय-विस्तार) और उपसंहार (निष्कर्ष); इसके प्रमुख गुण क्रमबद्धता, स्पष्ट शुद्ध भाषा और मौलिकता हैं।",
      "label_en": "A good essay has three parts — Introduction, Body, and Conclusion — and its key qualities are logical coherence, clear correct language, and originality."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "निबंध में कोई अंग नहीं होते; बस बिना अनुच्छेद बदले चार पन्ने भर देने चाहिए।",
      "label_en": "Essays have no parts; just fill four pages without paragraph breaks."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "निबंध केवल कविता की पंक्तियों में लिखा जाता है और इसमें निष्कर्ष नहीं होता।",
      "label_en": "An essay is written only in rhyming verse without a conclusion."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "प्रस्तावना सबसे अंत में और उपसंहार सबसे ऊपर लिखना उत्तम निबंध का गुण है।",
      "label_en": "Placing the conclusion at the top and introduction at the end is best."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'रेल-यात्रा लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"रेल-यात्रा" शीर्षक प्रसिद्ध व्यंग्य रचना के लेखक कौन हैं?',
    'Who is the author of the famous satirical essay "Rail-Yatra"?',
    $json$[{"key":"A","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"B","text_hi":"रामकुमार","text_en":"Ramkumar"},{"key":"C","text_hi":"विष्णु प्रभाकर","text_en":"Vishnu Prabhakar"},{"key":"D","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"}]$json$::jsonb, 'A',
    'इनका जन्म उज्जैन (म.प्र.) में 1931 में हुआ था।', 'He was born in Ujjain in 1931.',
    'सुप्रसिद्ध व्यंग्यकार शरद जोशी ने "रेल-यात्रा" लिखा है।', 'Renowned satirist Sharad Joshi authored "Rail-Yatra."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'रेल-यात्रा विधा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'गोधूलि भाग-1 में संकलित "रेल-यात्रा" किस साहित्यिक विधा की रचना है?',
    'To which literary genre does "Rail-Yatra" belong in Godhuli Part-1?',
    $json$[{"key":"A","text_hi":"जीवनी","text_en":"Biography"},{"key":"B","text_hi":"व्यंग्य","text_en":"Satire"},{"key":"C","text_hi":"एकांकी","text_en":"One-Act Play"},{"key":"D","text_hi":"रेखाचित्र","text_en":"Character Sketch"}]$json$::jsonb, 'B',
    'इसमें हास्य और पैने कटाक्ष से रेल की अव्यवस्था पर प्रहार किया गया है।', 'It uses sharp humour and irony to critique railway chaos.',
    '"रेल-यात्रा" शरद जोशी की प्रख्यात व्यंग्य रचना है।', '"Rail-Yatra" is a celebrated satire by Sharad Joshi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध पाठ लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'गोधूलि भाग-1 के अध्याय 10 "निबंध" के रचनाकार कौन हैं?',
    'Who authored Chapter 10 "Nibandh" in Godhuli Part-1?',
    $json$[{"key":"A","text_hi":"अनुपम मिश्र","text_en":"Anupam Mishra"},{"key":"B","text_hi":"अमृतलाल नागर","text_en":"Amritlal Nagar"},{"key":"C","text_hi":"जगदीश नारायण चौबे","text_en":"Jagdish Narayan Chaubey"},{"key":"D","text_hi":"लक्ष्मीनारायण सुधांशु","text_en":"Lakshminarayan Sudhanshu"}]$json$::jsonb, 'C',
    'वे बिहार के भोजपुर क्षेत्र के विद्वान लेखक हैं।', 'He is an educator and writer from Bhojpur, Bihar.',
    'जगदीश नारायण चौबे "निबंध" पाठ के लेखक हैं।', 'Jagdish Narayan Chaubey authored the chapter "Nibandh."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध के अंग', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'एक व्यवस्थित निबंध की संरचना में मुख्यतः कितने अंग होते हैं?',
    'How many main structural parts make up a well-organized essay?',
    $json$[{"key":"A","text_hi":"एक","text_en":"One"},{"key":"B","text_hi":"दो","text_en":"Two"},{"key":"C","text_hi":"पाँच","text_en":"Five"},{"key":"D","text_hi":"तीन (प्रस्तावना, मध्यभाग, उपसंहार)","text_en":"Three (Introduction, Body, Conclusion)"}]$json$::jsonb, 'D',
    'आरंभ, मध्य और अंत — तीनों को गिनें।', 'Count beginning, middle, and ending.',
    'निबंध के तीन अनिवार्य अंग होते हैं — प्रस्तावना, मध्यभाग और उपसंहार।', 'Every structured essay has three parts: Introduction, Body, and Conclusion.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध शाब्दिक अर्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"नि + बंध" से बने "निबंध" शब्द का शाब्दिक अर्थ क्या होता है?',
    'What is the literal meaning of the word "Nibandh" (Ni + Bandh)?',
    $json$[{"key":"A","text_hi":"अच्छी तरह या भलीभाँति बँधा हुआ","text_en":"Well-knitted / tightly bound together"},{"key":"B","text_hi":"पूरी तरह स्वतंत्र और बिखरा हुआ","text_en":"Completely loose and scattered"},{"key":"C","text_hi":"केवल मौखिक बातचीत","text_en":"Casual spoken chat"},{"key":"D","text_hi":"अधूरा पत्र","text_en":"An incomplete letter"}]$json$::jsonb, 'A',
    'इसमें विचारों को क्रमबद्ध सूत्र में बाँधा जाता है।', 'Ideas are bound tightly in coherent order.',
    'निबंध (नि + बंध) का अर्थ है भलीभाँति बँधी हुई सुगठित गद्य रचना।', 'Nibandh literally means well-knitted, tightly bound prose.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध के चार भेद', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'इनमें से कौन-सा निबंध का एक प्रमुख प्रकार है जिसमें तर्क और चिंतन की प्रधानता होती है?',
    'Which major type of essay gives primacy to logical reasoning and critical thought?',
    $json$[{"key":"A","text_hi":"वर्णनात्मक निबंध","text_en":"Descriptive essay"},{"key":"B","text_hi":"विचारात्मक निबंध","text_en":"Reflective / Analytical essay"},{"key":"C","text_hi":"विवरणात्मक निबंध","text_en":"Narrative essay"},{"key":"D","text_hi":"भावात्मक निबंध","text_en":"Emotional essay"}]$json$::jsonb, 'B',
    'इसके नाम में ही "विचार" शब्द छिपा है।', 'Its Hindi name literally contains the word for "thought" (विचार).',
    'विचारात्मक निबंध में किसी सामाजिक, वैज्ञानिक या दार्शनिक विषय का तर्कपूर्ण विश्लेषण किया जाता है।', 'A reflective essay (विचारात्मक निबंध) focuses on logical analysis and thought.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'शरद जोशी की कृति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"जीप पर सवार इल्लियाँ" और "रहा किनारे बैठ" किनकी चर्चित व्यंग्य कृतियाँ हैं?',
    'Who wrote the famous satirical collections "Jeep par Sawar Illiyan" and "Raha Kinare Baith"?',
    $json$[{"key":"A","text_hi":"हरिशंकर परसाई","text_en":"Harishankar Parsai"},{"key":"B","text_hi":"रवीन्द्रनाथ त्यागी","text_en":"Ravindranath Tyagi"},{"key":"C","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"D","text_hi":"श्रीलाल शुक्ल","text_en":"Shrilal Shukla"}]$json$::jsonb, 'C',
    'वे गोधूलि भाग-1 के "रेल-यात्रा" पाठ के लेखक हैं।', 'He is the author of "Rail-Yatra" in Godhuli Part-1.',
    'ये दोनों कालजयी व्यंग्य कृतियाँ शरद जोशी द्वारा रचित हैं।', 'Both acclaimed satire collections were written by Sharad Joshi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'निबंध का अंतिम अंग', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'निबंध के उस अंतिम अनुच्छेद को क्या कहते हैं जिसमें संपूर्ण विषय का सार व निष्कर्ष प्रस्तुत होता है?',
    'What is the closing paragraph of an essay that sums up its key conclusion called?',
    $json$[{"key":"A","text_hi":"प्रस्तावना","text_en":"Introduction"},{"key":"B","text_hi":"विषय-प्रवेश","text_en":"Opening"},{"key":"C","text_hi":"शीर्षक","text_en":"Title"},{"key":"D","text_hi":"उपसंहार","text_en":"Conclusion (Upsanhar)"}]$json$::jsonb, 'D',
    'यह निबंध का तीसरा और समापन अंग होता है।', 'It is the third and final concluding part of an essay.',
    'उपसंहार निबंध का अंतिम निष्कर्षात्मक अंग है।', 'Upsanhar (Conclusion) forms the closing synthesis of an essay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'Exam Pool: गद्य की कसौटी', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"यदि गद्य कवियों या लेखकों की कसौटी है, तो निबंध गद्य की कसौटी है" — यह प्रसिद्ध कथन किसका है?',
    'Who made the famous remark "If prose is the touchstone of writers, the essay is the touchstone of prose"?',
    $json$[{"key":"A","text_hi":"आचार्य रामचंद्र शुक्ल","text_en":"Acharya Ramchandra Shukla"},{"key":"B","text_hi":"मुंशी प्रेमचंद","text_en":"Munshi Premchand"},{"key":"C","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"D","text_hi":"शिवपूजन सहाय","text_en":"Shivpujan Sahay"}]$json$::jsonb, 'A',
    'वे हिंदी साहित्य के इतिहास और "चिंतामणि" के महान निबंधकार हैं।', 'He was the legendary Hindi critic and author of "Chintamani."',
    'आचार्य रामचंद्र शुक्ल ने निबंध को गद्य की कसौटी कहा है।', 'Acharya Ramchandra Shukla coined this celebrated definition of the essay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'Exam Pool: वर्णनात्मक निबंध उदाहरण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"वसंत ऋतु" अथवा "बिहार का महापर्व छठ" किस प्रकार के निबंध का सटीक उदाहरण है?',
    '"Spring Season" or "Bihar’s Great Festival Chhath" is a classic example of which essay type?',
    $json$[{"key":"A","text_hi":"विचारात्मक निबंध","text_en":"Reflective essay"},{"key":"B","text_hi":"वर्णनात्मक निबंध","text_en":"Descriptive essay"},{"key":"C","text_hi":"व्यंग्यात्मक एकांकी","text_en":"Satirical play"},{"key":"D","text_hi":"वैज्ञानिक शोधपत्र","text_en":"Scientific thesis"}]$json$::jsonb, 'B',
    'इसमें किसी ऋतु, स्थान या उत्सव का सजीव दृश्य-वर्णन किया जाता है।', 'It vividly describes a season, place, or cultural celebration.',
    'ऋतु, स्थान और पर्व-त्योहार के सजीव चित्रण वाले निबंध वर्णनात्मक निबंध कहलाते हैं।', 'Essays vividly depicting seasons, places, or festivals are descriptive essays.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'Exam Pool: शरद जोशी का जन्म-नगर', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'प्रख्यात व्यंग्यकार शरद जोशी का जन्म मध्य प्रदेश के किस ऐतिहासिक नगर में हुआ था?',
    'In which historic city of Madhya Pradesh was satirist Sharad Joshi born?',
    $json$[{"key":"A","text_hi":"ग्वालियर","text_en":"Gwalior"},{"key":"B","text_hi":"जबलपुर","text_en":"Jabalpur"},{"key":"C","text_hi":"उज्जैन","text_en":"Ujjain"},{"key":"D","text_hi":"रीवा","text_en":"Rewa"}]$json$::jsonb, 'C',
    'यह नगर महाकाल और क्षिप्रा नदी के लिए प्रसिद्ध है।', 'The ancient city on the Shipra River famous for Mahakal.',
    'शरद जोशी का जन्म 21 मई 1931 को उज्जैन (मध्य प्रदेश) में हुआ था।', 'Sharad Joshi was born on 21 May 1931 in Ujjain, Madhya Pradesh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'Exam Pool: रेल-यात्रा में संत-भाव का व्यंग्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'शरद जोशी के अनुसार भारतीय रेल में सफर करने से यात्री के भीतर कौन-सा व्यंग्यात्मक गुण विकसित हो जाता है?',
    'According to Sharad Joshi’s satire, what ironic virtue does Indian train travel cultivate in passengers?',
    $json$[{"key":"A","text_hi":"वैज्ञानिक आविष्कार की क्षमता","text_en":"Scientific invention skill"},{"key":"B","text_hi":"अत्यधिक धनी बनने की कला","text_en":"Art of becoming rich"},{"key":"C","text_hi":"कविता गाने का अभ्यास","text_en":"Singing practice"},{"key":"D","text_hi":"असीम कष्ट सहने वाला संत जैसा धैर्य और वैराग्य","text_en":"Saint-like patience and detachment amid endless hardship"}]$json$::jsonb, 'D',
    'देरी और भीड़ को बिना शिकायत झेलना उन्हें दार्शनिक बना देता है।', 'Enduring endless delays and crowds turns travellers into stoic sages.',
    'शरद जोशी व्यंग्य करते हैं कि रेल की असुविधाएँ मनुष्य को हर कष्ट सहने वाला संत बना देती हैं।', 'Joshi satirically remarks that train hardships cultivate saintly endurance.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'व्यंग्य विधा की क्या विशेषता है? "रेल-यात्रा" पाठ के आधार पर दो बिंदुओं में लिखें।',
    'What characterizes the genre of satire? Explain in two points based on "Rail-Yatra."',
    NULL, NULL,
    'हास्य-कटाक्ष की शैली और व्यवस्था-सुधार के सकारात्मक उद्देश्य का उल्लेख करें।', 'Mention humorous irony and the constructive goal of systemic reform.',
    NULL, NULL,
    'शरद जोशी के पाठ *रेल-यात्रा* के आधार पर **व्यंग्य विधा** की दो प्रमुख विशेषताएँ हैं:
1. **हँसी के साथ तीखा कटाक्ष:** व्यंग्य में सीधी आलोचना के बजाय हास्य और विडंबना के माध्यम से समाज या प्रशासन की कमियों (जैसे रेल की लेटलतीफी और भीड़) को उजागर किया जाता है।
2. **सुधार की सकारात्मक भावना:** व्यंग्य का उद्देश्य केवल मनोरंजन नहीं, बल्कि पाठक व शासन-तंत्र को जागरूक कर व्यवस्था में स्वच्छता, समयबद्धता और सुधार लाना होता है।', 'Based on Sharad Joshi’s *Rail-Yatra*, **satire** has two core hallmarks:
1. **Sharp Irony Through Humour:** Rather than dry scolding, satire uses wit and exaggeration to spotlight administrative flaws like train delays and overcrowding.
2. **Constructive Reform:** Its true goal is not mere amusement, but awakening civic consciousness to improve punctuality and public facilities.',
    $json$[{"cue_hi":"हास्य-कटाक्ष से प्रशासनिक कमियों का पर्दाफाश","cue_en":"Exposing systemic flaws through wit"},{"cue_hi":"मनोरंजन नहीं, सुधार व जागरूकता मुख्य उद्देश्य","cue_en":"Reform and awareness, not mere laughs"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"हास्य व कटाक्ष द्वारा रेल की कमियों को उजागर करने का उल्लेख","criterion_en":"Explaining witty exposure of railway flaws"},{"step_no":2,"marks":1,"criterion_hi":"सुधारवादी सामाजिक उद्देश्य की स्पष्ट व्याख्या","criterion_en":"Stating the constructive reform aim of satire"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0005-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch5', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'जगदीश नारायण चौबे के पाठ "निबंध" के आधार पर निबंध की परिभाषा, उसके तीन अंग, चार भेद और उत्तम निबंध के गुणों का विस्तार से वर्णन करें।',
    'Based on Jagdish Narayan Chaubey’s chapter "Nibandh," describe the definition, three parts, four types, and essential qualities of an ideal essay.',
    NULL, NULL,
    'चार शीर्षकों में व्यवस्थित लिखें: परिभाषा, तीन अंग, चार भेद और उत्तम निबंध के गुण।', 'Organize neatly under four headings: Definition, Three Parts, Four Types, and Essential Qualities.',
    NULL, NULL,
    'बिहार के विद्वान लेखक **जगदीश नारायण चौबे** ने *निबंध* पाठ में उत्कृष्ट गद्य-लेखन के संपूर्ण सिद्धांत स्पष्ट किए हैं:
1. **परिभाषा एवं अर्थ:** **नि + बंध** का अर्थ है "अच्छी तरह बँधा हुआ"। किसी एक विषय पर अपने विचारों और भावों को क्रमबद्ध, संक्षिप्त व प्रभावशाली गद्य में प्रस्तुत करना निबंध है। आचार्य शुक्ल के अनुसार *"निबंध गद्य की कसौटी है।"*
2. **निबंध के तीन अनिवार्य अंग:** (क) **प्रस्तावना (भूमिका)** — विषय का आकर्षक परिचय; (ख) **मध्यभाग (विषय-विस्तार)** — 3–4 क्रमबद्ध अनुच्छेदों में कारण, प्रभाव, उदाहरण व समाधान; (ग) **उपसंहार (निष्कर्ष)** — संपूर्ण विचारों का सारगर्भित समापन।
3. **निबंध के चार प्रमुख भेद:** (1) **वर्णनात्मक** (ऋतु, पर्व, स्थान), (2) **विवरणात्मक** (यात्रा, ऐतिहासिक घटना, जीवनी), (3) **विचारात्मक** (विज्ञान, पर्यावरण, समाज-चिंतन), और (4) **भावात्मक** (मित्रता, देशप्रेम, परोपकार)।
4. **उत्तम निबंध के गुण:** विषय-केंद्रितता, तार्किक क्रमबद्धता, सरल-शुद्ध वर्तनीयुक्त भाषा, विचारों की मौलिकता और शब्द-सीमा का संतुलन — ये पाँच गुण किसी भी निबंध को परीक्षा में सर्वश्रेष्ठ अंक दिलाते हैं।', 'In *Nibandh*, **Jagdish Narayan Chaubey** outlines the complete craft of essay writing:
1. **Definition:** Derived from **Ni + Bandh** ("well-knitted"), an essay presents unified thoughts coherently and concisely in prose. As Acharya Shukla stated, *"The essay is the touchstone of prose."*
2. **Three Structural Parts:** (a) **Introduction** — engaging opening; (b) **Body** — 3–4 logical paragraphs covering causes, examples, and solutions; (c) **Conclusion** — crisp, memorable synthesis.
3. **Four Main Types:** (1) **Descriptive** (festivals, seasons), (2) **Narrative** (journeys, biographies), (3) **Reflective** (social/scientific issues), and (4) **Emotional** (friendship, patriotism).
4. **Qualities of Excellence:** Staying strictly on topic, logical sequence, clean error-free language, original insights, and disciplined adherence to word limits ensure top board marks.',
    $json$[{"cue_hi":"नि + बंध = भलीभाँति बँधा हुआ · गद्य की कसौटी","cue_en":"Well-knitted prose · Touchstone of prose"},{"cue_hi":"3 अंग: प्रस्तावना, मध्यभाग, उपसंहार","cue_en":"3 Parts: Intro, Body, Conclusion"},{"cue_hi":"4 भेद: वर्णनात्मक, विवरणात्मक, विचारात्मक, भावात्मक","cue_en":"4 Types: Descriptive, Narrative, Reflective, Emotional"},{"cue_hi":"5 गुण: एकाग्रता, क्रमबद्धता, शुद्ध भाषा, मौलिकता, संतुलन","cue_en":"5 Qualities: Focus, coherence, clarity, originality, balance"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"निबंध का शाब्दिक अर्थ व सटीक परिभाषा","criterion_en":"Etymology and accurate definition of an essay"},{"step_no":2,"marks":1.5,"criterion_hi":"तीनों संरचनात्मक अंगों की स्पष्ट व्याख्या","criterion_en":"Clear explanation of the three structural parts"},{"step_no":3,"marks":1.5,"criterion_hi":"चारों भेदों का उदाहरण सहित विवरण","criterion_en":"Naming and illustrating all four essay types"},{"step_no":4,"marks":1,"criterion_hi":"उत्तम निबंध के प्रमुख गुणों का सारगर्भित निष्कर्ष","criterion_en":"Concluding with core qualities of a top-scoring essay"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-9-MIL-HI-CH6 — Gadya 6: Sookhi Nadi ka Pul (Ramdhari Singh Diwakar) & Shiksha mein Herpher (Rabindranath Tagore)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: सूखी नदी का पुल एवं शिक्षा में हेरफेर",
  "title_en": "30-Second Mindmap: Sookhi Nadi ka Pul & Shiksha mein Herpher",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-6-root",
    "label_hi": "सूखी नदी का पुल + शिक्षा में हेरफेर",
    "label_en": "Dry River Bridge + Reform in Education",
    "subtitle_hi": "गोधूलि-1, पाठ 11–12 · दिवाकर एवं रवीन्द्रनाथ टैगोर",
    "subtitle_en": "Godhuli-1, Ch 11–12 · Diwakar & Rabindranath Tagore"
  },
  "branches": [
    {
      "id": "hin9-6-b1",
      "label_hi": "1. सूखी नदी का पुल (दिवाकर)",
      "label_en": "1. Sookhi Nadi ka Pul (Diwakar)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-6-b1a",
          "label_hi": "जन्म: 1 जनवरी 1945, नरपतगंज (अररिया, बिहार) · विधा: कहानी",
          "label_en": "Born: 1 Jan 1945, Narpatganj (Araria, Bihar) · Genre: Story"
        },
        {
          "id": "hin9-6-b1b",
          "label_hi": "प्रमुख पात्र: लीलावती, भैया, सुरेश-नरेश · विषय: गाँव-शहर अंतर्विरोध",
          "label_en": "Characters: Lilavati, Bhaiya, Suresh-Naresh · Rural-urban rift"
        }
      ]
    },
    {
      "id": "hin9-6-b2",
      "label_hi": "2. \"सूखी नदी\" व \"पुल\" के प्रतीक",
      "label_en": "2. Symbolism of Dry River & Bridge",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-6-b2a",
          "label_hi": "सूखी नदी = पारंपरिक ग्रामीण आत्मीयता व स्नेह का धीरे-धीरे सूखना",
          "label_en": "Dry river = gradual drying up of rural warmth and kinship"
        },
        {
          "id": "hin9-6-b2b",
          "label_hi": "पुल = भौतिक विकास के बावजूद रिश्तों की मानसिक दूरी पाटने की आवश्यकता",
          "label_en": "Bridge = need to bridge emotional distance despite physical roads"
        }
      ]
    },
    {
      "id": "hin9-6-b3",
      "label_hi": "3. शिक्षा में हेरफेर (टैगोर)",
      "label_en": "3. Shiksha mein Herpher (Tagore)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-6-b3a",
          "label_hi": "जन्म: 7 मई 1861, कलकत्ता · 1913: गीतांजलि पर एशिया का पहला नोबेल",
          "label_en": "Born: 7 May 1861, Calcutta · 1913: Asia’s first Nobel (Gitanjali)"
        },
        {
          "id": "hin9-6-b3b",
          "label_hi": "शांतिनिकेतन व विश्वभारती के संस्थापक · राष्ट्रगान जन-गण-मन के रचयिता",
          "label_en": "Founder of Shantiniketan & Visva-Bharati · Author of Jana Gana Mana"
        }
      ]
    },
    {
      "id": "hin9-6-b4",
      "label_hi": "4. मातृभाषा बनाम रटंत शिक्षा",
      "label_en": "4. Mother Tongue vs. Rote Learning",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-6-b4a",
          "label_hi": "अंग्रेजी की रटंत प्रणाली से बालक की कल्पनाशक्ति व आनंद नष्ट होता है",
          "label_en": "Rote learning in an alien tongue stifles imagination and joy"
        },
        {
          "id": "hin9-6-b4b",
          "label_hi": "मातृभाषा में शिक्षा = सहज चिंतन, आत्मविश्वास और मौलिक सृजन",
          "label_en": "Mother-tongue education = natural thinking, confidence & creativity"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-6-sec1",
    "order": 1,
    "heading_hi": "1. सूखी नदी का पुल — रामधारी सिंह दिवाकर एवं बदलते ग्रामीण समाज का यथार्थ",
    "heading_en": "1. Sookhi Nadi ka Pul — Ramdhari Singh Diwakar & Changing Rural Bihar",
    "analogy_hi": "बिहार के गाँवों में जब कोई सदस्य शहर में बड़ी नौकरी कर वर्षों बाद गाँव लौटता है, तो सड़क और पुल तो पक्के दिखते हैं, पर कई बार रिश्तों में वही पुराना अपनापन ढूँढ़ना मुश्किल हो जाता है। **रामधारी सिंह दिवाकर** ने *सूखी नदी का पुल* में इसी संवेदनशील ग्रामीण बदलाव को उकेरा है।",
    "analogy_en": "When someone returns to a Bihar village after years in the city, concrete roads and bridges may gleam, yet old warmth among relatives often feels harder to find. **Ramdhari Singh Diwakar** explores this quiet emotional shift in \"Sookhi Nadi ka Pul.\"",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "सूखी नदी का पुल — ग्रामीण समाज के सामाजिक रूपांतरण का चित्र",
      "title_en": "Sookhi Nadi ka Pul — Social Transformation of the Rural Landscape",
      "direction": "TB",
      "steps": [
        {
          "id": "sn1",
          "label_hi": "1. लीलावती व परिवार का ग्रामीण परिवेश",
          "label_en": "1. Lilavati’s Village Roots",
          "detail_hi": "गौना/ससुराल व मायके के बीच परंपरागत ग्रामीण रिश्ते और आत्मीय अपेक्षाएँ",
          "detail_en": "Traditional rural kinship bonds between maternal and in-law homes",
          "accent": "indigo"
        },
        {
          "id": "sn2",
          "label_hi": "2. शहरीकरण व वर्ग-परिवर्तन का प्रभाव",
          "label_en": "2. Urbanization & Status Shift",
          "detail_hi": "शहरी जीवनशैली, आधुनिकता और आर्थिक स्तर में बदलाव से उपजा संकोच",
          "detail_en": "City lifestyles and rising class consciousness create subtle hesitation",
          "accent": "amber"
        },
        {
          "id": "sn3",
          "label_hi": "3. सूखी नदी और नए पुल का प्रतीक",
          "label_en": "3. Symbol of Dry River & Bridge",
          "detail_hi": "भौतिक पुल तो बन गया, पर मानवीय संवेदना की नदी धीरे-धीरे सूख रही है",
          "detail_en": "Concrete bridges link banks while emotional streams slowly dry up",
          "accent": "slate"
        },
        {
          "id": "sn4",
          "label_hi": "4. आत्मीयता बचाने की मार्मिक पुकार",
          "label_en": "4. Call to Preserve Warmth",
          "detail_hi": "विकास तभी सार्थक है जब गाँव के रिश्तों की गरिमा और संवेदना जीवित रहे",
          "detail_en": "True progress succeeds only when human empathy and dignity stay alive",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "sn1",
          "to": "sn2",
          "label_hi": "समय का बदलाव",
          "label_en": "Changing times"
        },
        {
          "from": "sn2",
          "to": "sn3",
          "label_hi": "प्रतीकात्मक द्वंद्व",
          "label_en": "Symbolic tension"
        },
        {
          "from": "sn3",
          "to": "sn4",
          "label_hi": "मानवीय संदेश",
          "label_en": "Humane message"
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: रामधारी सिंह दिवाकर\n- **जन्म:** 1 जनवरी 1945 ई., ग्राम **नरपतगंज**, जिला **अररिया (बिहार)**। हिंदी के प्रतिष्ठित समकालीन कथाकार और बिहार राष्ट्रभाषा परिषद् के पूर्व निदेशक।\n- **प्रमुख रचनाएँ:** कहानी-संग्रह — *नया गाँवनामा*, *अलग-अलग अपरिचय*, *बीच से टूटा हुआ*, *मखान पोखर*; उपन्यास — *क्या घर क्या परदेस*, *काली सुबह का सूरज*, *टूटते दायरे*।\n- **ध्यान दें:** छात्र अक्सर **रामधारी सिंह दिवाकर** (कथाकार, अररिया) और राष्ट्रकवि **रामधारी सिंह दिनकर** (कवि, सिमरिया, बेगूसराय) में भ्रमित हो जाते हैं! *सूखी नदी का पुल* के लेखक **रामधारी सिंह दिवाकर** हैं।\n\n### कहानी का सार एवं प्रतीकात्मक सौंदर्य\n- **कथानक:** कहानी में **लीलावती**, उसके **भैया**, **सुरेश**, **नरेश** तथा ग्रामीण परिवेश के माध्यम से पुराने और नए गाँव के बीच का सूक्ष्म द्वंद्व दिखाया गया है। पुराने समय की सामंती जकड़न और नए समय की शहरी दूरी — दोनों के बीच आम ग्रामीण मनुष्य की संवेदना और आत्मसम्मान की खोज इस कहानी का प्राण है।\n- **शीर्षक का प्रतीकार्थ:** *सूखी नदी का पुल* केवल ईंट-सीमेंट का पुल नहीं है; यह अतीत और वर्तमान, गाँव और शहर तथा परंपरा और आधुनिकता के बीच बना संवेदनशील सेतु है।",
    "concept_md_en": "### Author Profile: Ramdhari Singh Diwakar\n- **Born:** 1 January 1945 in **Narpatganj, Araria (Bihar)**; acclaimed contemporary Hindi fiction writer and former Director of Bihar Rashtrabhasha Parishad.\n- **Works:** *Naya Gaonnama*, *Makhan Pokhar*, *Kya Ghar Kya Pardes*, *Tootate Dayre*.\n- **Crucial Distinction:** Do not confuse **Ramdhari Singh Diwakar** (Araria fiction writer, author of *Sookhi Nadi ka Pul*) with poet **Ramdhari Singh Dinkar** (Simaria, Begusarai)!\n\n### Essence & Symbolism\n- Through **Lilavati**, her brother, **Suresh**, and **Naresh**, Diwakar delicately portrays shifting rural-urban equations, fading feudal dominance, and the fragile emotional bridge between village roots and modern life.",
    "exam_tip_hi": "BSEB OMR का सबसे बड़ा जाल: *सूखी नदी का पुल* के लेखक **रामधारी सिंह दिवाकर** हैं — कभी भी \"रामधारी सिंह दिनकर\" पर गोला न भरें!",
    "exam_tip_en": "Biggest OMR trap: Author of *Sookhi Nadi ka Pul* is **Ramdhari Singh Diwakar** — never mark \"Dinkar\"!",
    "glossary_terms": [
      {
        "term_hi": "प्रतीकात्मकता",
        "term_en": "Symbolism",
        "pronunciation_hi": "प्र-ती-कात्-म-क-ता",
        "definition_hi": "साधारण वस्तु (जैसे सूखी नदी या पुल) के माध्यम से गहरे सामाजिक या मानसिक अर्थ की व्यंजना।",
        "definition_en": "Using everyday objects like a dry river or bridge to convey deep social meaning."
      },
      {
        "term_hi": "अंतर्विरोध",
        "term_en": "Inner Contradiction / Tension",
        "pronunciation_hi": "अं-तर-वि-रोध",
        "definition_hi": "दो विपरीत मूल्यों (जैसे पुरानी ग्रामीण आत्मीयता बनाम आधुनिक शहरी दूरी) के बीच का तनाव।",
        "definition_en": "Tension between opposing values such as rural warmth vs. urban distance."
      }
    ],
    "quick_check": {
      "q_hi": "\"सूखी नदी का पुल\" कहानी के लेखक कौन हैं और उनका जन्म बिहार के किस जिले में हुआ?",
      "q_en": "Who wrote \"Sookhi Nadi ka Pul\" and in which Bihar district was he born?",
      "answer_hi": "**रामधारी सिंह दिवाकर** — जन्म: नरपतगंज, **अररिया (बिहार)**।",
      "answer_en": "**Ramdhari Singh Diwakar** — born in Narpatganj, **Araria (Bihar)**."
    }
  },
  {
    "id": "hin9-6-sec2",
    "order": 2,
    "heading_hi": "2. शिक्षा में हेरफेर — गुरुदेव रवीन्द्रनाथ टैगोर का कालजयी शिक्षा-दर्शन",
    "heading_en": "2. Shiksha mein Herpher — Rabindranath Tagore’s Timeless Educational Philosophy",
    "analogy_hi": "कल्पना कीजिए कि किसी बच्चे को तैरना सिखाने के बजाय उसे एक विदेशी भाषा की मोटी किताब रटा दी जाए और पानी के पास जाने ही न दिया जाए! क्या वह कभी तैर पाएगा? गुरुदेव रवीन्द्रनाथ टैगोर ठीक यही कहते हैं कि **मातृभाषा को छोड़कर केवल विदेशी अंग्रेजी रटवाने से बच्चे की असली बुद्धि और आनंद मर जाते हैं।**",
    "analogy_en": "Imagine teaching a child to swim by making them memorize a thick foreign manual without ever touching water! Gurudev Rabindranath Tagore argues the same: **forcing rote study in an alien tongue kills a child’s natural curiosity and joy.**",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "औपनिवेशिक रटंत शिक्षा बनाम टैगोर की आदर्श मातृभाषा-केंद्रित शिक्षा",
      "title_en": "Colonial Rote Education vs. Tagore’s Ideal Mother-Tongue Education",
      "headers_hi": [
        "आधार",
        "विदेशी भाषा व रटंत शिक्षा (दोष)",
        "मातृभाषा व आनंदपूर्ण शिक्षा (टैगोर का आदर्श)"
      ],
      "headers_en": [
        "Dimension",
        "Alien-Tongue Rote System (Flaws)",
        "Mother-Tongue Joyful Learning (Tagore)"
      ],
      "rows": [
        {
          "cells_hi": [
            "शिक्षा का माध्यम",
            "बचपन से ही कठिन विदेशी अंग्रेजी का बोझ",
            "अपनी स्वाभाविक मातृभाषा (हिंदी/बांग्ला आदि)"
          ],
          "cells_en": [
            "Medium",
            "Heavy alien English imposed from childhood",
            "Natural mother tongue (Hindi, Bangla, etc.)"
          ]
        },
        {
          "cells_hi": [
            "अधिगम प्रक्रिया",
            "बिना अर्थ समझे तोते की तरह रटना",
            "समझकर, सोचकर, खेल व प्रकृति के संग सीखना"
          ],
          "cells_en": [
            "Learning Mode",
            "Parrot-like rote memorization without comprehension",
            "Understanding, reasoning, play & nature"
          ]
        },
        {
          "cells_hi": [
            "मानसिक प्रभाव",
            "बालक की कल्पनाशक्ति व आत्मविश्वास का ह्रास",
            "मौलिक चिंतन, जिज्ञासा और सृजनशीलता का विकास"
          ],
          "cells_en": [
            "Mental Impact",
            "Stifles imagination and breeds inferiority",
            "Blossoms original thought and confidence"
          ]
        },
        {
          "cells_hi": [
            "शिक्षा का लक्ष्य",
            "केवल क्लर्क (बाबू) तैयार करना व परीक्षा पास करना",
            "संपूर्ण मानव, स्वतंत्र विचारक व संवेदनशील नागरिक बनना"
          ],
          "cells_en": [
            "Ultimate Goal",
            "Producing mechanical clerks to pass exams",
            "Nurturing complete, free, creative human beings"
          ]
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: गुरुदेव रवीन्द्रनाथ टैगोर (ठाकुर)\n- **जन्म:** 7 मई 1861 ई., जोड़ासाँको (कलकत्ता)। **निधन:** 7 अगस्त 1941 ई.।\n- **विश्वगौरव:** सन् **1913** में काव्य-संग्रह **गीतांजलि** के लिए **साहित्य का नोबेल पुरस्कार** पाने वाले **प्रथम एशियाई**। उन्होंने भारत का राष्ट्रगान **जन-गण-मन** और बांग्लादेश का राष्ट्रगान **आमार सोनार बांग्ला** रचा। प्रकृति के सान्निध्य में शिक्षा हेतु **शांतिनिकेतन (विश्वभारती)** की स्थापना की।\n\n### \"शिक्षा में हेरफेर\" निबंध के केंद्रीय तर्क\n- **मातृभाषा माँ के दूध के समान:** टैगोर लिखते हैं कि जिस प्रकार शिशु के शारीरिक पोषण के लिए माँ का दूध सर्वाधिक स्वाभाविक है, उसी प्रकार मानसिक विकास के लिए **मातृभाषा** सर्वोत्तम माध्यम है।\n- **भाषा और विचार का विच्छेद:** जब भारतीय बालक प्रारंभ से ही अंग्रेजी व्याकरण और अपरिचित शब्दों से जूझता रह जाता है, तब वह विषय के **भाव और आनंद** तक पहुँच ही नहीं पाता। केवल रटकर परीक्षा पास करना शिक्षा नहीं, बल्कि **\"तोता-शिक्षा\"** है।\n- **अंग्रेजी का विरोध नहीं, संतुलन:** टैगोर विश्व-ज्ञान के लिए अंग्रेजी सीखने के विरोधी नहीं हैं; वे केवल यह कहते हैं कि प्रारंभिक व मुख्य शिक्षा का माध्यम मातृभाषा हो, और अंग्रेजी को एक उपयोगी अतिरिक्त भाषा की तरह पढ़ाया जाए।",
    "concept_md_en": "### Author Profile: Gurudev Rabindranath Tagore\n- **Birth & Death:** Born 7 May 1861 in Calcutta; died 7 August 1941.\n- **Global Honours:** **First Asian Nobel Laureate in Literature (1913)** for *Gitanjali*; composer of India’s national anthem *Jana Gana Mana*; founder of **Shantiniketan / Visva-Bharati**.\n\n### Core Arguments of \"Shiksha mein Herpher\"\n- **Mother Tongue as Mother’s Milk:** Just as mother’s milk naturally nourishes an infant, the **mother tongue** naturally nourishes a child’s intellect and imagination.\n- **Tragedy of Rote Learning:** Spending childhood wrestling with foreign syntax cuts children off from joy and creative thought.\n- **Balanced Vision:** Tagore does not oppose learning English as a global tool; he insists that core foundational education must flow through the child’s mother tongue.",
    "exam_tip_hi": "टैगोर के तीन अचूक OMR तथ्य: **नोबेल पुरस्कार = 1913 (गीतांजलि)**, **शिक्षा संस्था = शांतिनिकेतन**, और **शिक्षा का सर्वोत्तम माध्यम = मातृभाषा**।",
    "exam_tip_en": "Three rock-solid OMR facts: **Nobel Prize 1913 (Gitanjali)**, **Shantiniketan**, and **Mother tongue as best medium**.",
    "glossary_terms": [
      {
        "term_hi": "हेरफेर",
        "term_en": "Disorder / Distortion",
        "pronunciation_hi": "हे-र-फेर",
        "definition_hi": "उचित व्यवस्था का उलट-पलट या असंतुलित बदलाव (शिक्षा में माध्यम का असंतुलन)।",
        "definition_en": "Imbalance or distortion of a natural order (as in colonial schooling)."
      },
      {
        "term_hi": "मातृभाषा",
        "term_en": "Mother Tongue",
        "pronunciation_hi": "मा-तृ-भा-षा",
        "definition_hi": "वह भाषा जिसे बालक जन्म के बाद अपनी माँ व परिवार से स्वाभाविक रूप से सीखता है।",
        "definition_en": "The language a child naturally acquires at home from birth."
      }
    ],
    "quick_check": {
      "q_hi": "गुरुदेव रवीन्द्रनाथ टैगोर को किस कृति के लिए और किस वर्ष साहित्य का नोबेल पुरस्कार मिला था?",
      "q_en": "For which work and in which year did Rabindranath Tagore win the Nobel Prize in Literature?",
      "answer_hi": "**गीतांजलि** के लिए सन् **1913 ई.** में।",
      "answer_en": "For **Gitanjali** in **1913**."
    }
  },
  {
    "id": "hin9-6-sec3",
    "order": 3,
    "heading_hi": "3. शांतिनिकेतन मॉडल और आज की राष्ट्रीय शिक्षा नीति (मातृभाषा व आनंदपूर्ण शिक्षा)",
    "heading_en": "3. Tagore’s Shantiniketan Vision & Modern Relevance",
    "analogy_hi": "आज आप खुद देखिए — जब आप विज्ञान या साहित्य को अपनी **मातृभाषा हिंदी** में बिहार के उदाहरणों से पढ़ते हैं और साथ में अंग्रेज़ी के पारिभाषिक शब्द भी सीखते हैं, तो विषय कितनी तेज़ी से समझ में आ जाता है! टैगोर ने ठीक सौ साल पहले यही द्विभाषी-मातृभाषा सूत्र दिया था।",
    "analogy_en": "Notice how fast concepts click when learned first in your **mother tongue Hindi** with clear bilingual bridges! Tagore championed this exact learner-friendly vision over a century ago.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "रवीन्द्रनाथ टैगोर के आनंदपूर्ण शिक्षा-दर्शन के चार स्तंभ",
      "title_en": "Four Pillars of Rabindranath Tagore’s Joyful Education Model",
      "caption_hi": "रटंत नहीं — मातृभाषा, प्रकृति, कला और स्वतंत्र चिंतन ही सच्ची शिक्षा है",
      "caption_en": "Not rote learning — Mother tongue, Nature, Arts, and Free Inquiry form true education",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 24,
          "y": 20,
          "width": 280,
          "height": 84,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 48,
          "text_hi": "1. मातृभाषा का आधार",
          "text_en": "1. Mother-Tongue Foundation",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 74,
          "text_hi": "सहज समझ, भाव-बोध व आत्मविश्वास",
          "text_en": "Effortless comprehension & confidence",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 336,
          "y": 20,
          "width": 280,
          "height": 84,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 48,
          "text_hi": "2. प्रकृति का सान्निध्य",
          "text_en": "2. Harmony with Nature",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 74,
          "text_hi": "खुले आकाश व वृक्षों के नीचे शांतिनिकेतन",
          "text_en": "Open-air classrooms at Shantiniketan",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 24,
          "y": 128,
          "width": 280,
          "height": 84,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 164,
          "y": 156,
          "text_hi": "3. कला, संगीत व आनंद",
          "text_en": "3. Arts, Music & Joy",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 164,
          "y": 182,
          "text_hi": "भय-मुक्त कक्षा व सृजनात्मक अभिव्यक्ति",
          "text_en": "Fear-free creative expression",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 336,
          "y": 128,
          "width": 280,
          "height": 84,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#6D28D9",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 476,
          "y": 156,
          "text_hi": "4. विश्व-दृष्टि व स्वतंत्र चिंतन",
          "text_en": "4. Global Vision & Free Thought",
          "fill": "#5B21B6",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 476,
          "y": 182,
          "text_hi": "अपनी जड़ों से जुड़कर विश्व-ज्ञान का स्वागत",
          "text_en": "Rooted locally while welcoming world knowledge",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों का समग्र संदेश\n- *सूखी नदी का पुल* हमें अपनी **ग्रामीण जड़ों और मानवीय रिश्तों** की संवेदनशीलता से जोड़े रखता है।\n- *शिक्षा में हेरफेर* हमें अपनी **मातृभाषा और स्वतंत्र चिंतन** की शक्ति पहचानने की प्रेरणा देता है। इस प्रकार गोधूलि भाग-1 का गद्य खण्ड छात्र को जड़ों से जुड़ा, संवेदनशील और विवेकशील नागरिक बनने की पूर्ण शिक्षा देकर संपन्न होता है।",
    "concept_md_en": "### Concluding Synthesis of Godhuli-1 Prose\n- *Sookhi Nadi ka Pul* keeps us sensitive to **rural roots and human bonds**, while *Shiksha mein Herpher* empowers us through **mother-tongue clarity and free inquiry**.",
    "exam_tip_hi": "दीर्घ प्रश्न में टैगोर के **शांतिनिकेतन** और **\"मातृभाषा = माँ का दूध\"** उपमा का प्रयोग करने से उत्तर अत्यंत प्रभावशाली बनता है।",
    "exam_tip_en": "Using Tagore’s **Shantiniketan** model and the **\"mother tongue = mother’s milk\"** analogy elevates any 5-mark answer.",
    "glossary_terms": [
      {
        "term_hi": "सृजनशीलता",
        "term_en": "Creativity",
        "pronunciation_hi": "सृ-जन-शील-ता",
        "definition_hi": "नए विचार, कला या समाधान रचने की मौलिक क्षमता।",
        "definition_en": "Original capacity to create new ideas, art, or solutions."
      },
      {
        "term_hi": "शांतिनिकेतन",
        "term_en": "Shantiniketan",
        "pronunciation_hi": "शां-ति-नि-के-तन",
        "definition_hi": "पश्चिम बंगाल में रवीन्द्रनाथ टैगोर द्वारा स्थापित प्रकृति-केंद्रित आदर्श शिक्षा-केंद्र।",
        "definition_en": "Nature-centered model university founded by Tagore in West Bengal."
      }
    ],
    "quick_check": {
      "q_hi": "रवीन्द्रनाथ टैगोर ने प्रकृति के सान्निध्य में आदर्श शिक्षा देने हेतु किस प्रसिद्ध संस्थान की स्थापना की?",
      "q_en": "Which celebrated nature-centered educational institution did Tagore establish?",
      "answer_hi": "**शांतिनिकेतन (विश्वभारती विश्वविद्यालय)**।",
      "answer_en": "**Shantiniketan (Visva-Bharati University)**."
    }
  },
  {
    "id": "hin9-6-sec4",
    "order": 4,
    "heading_hi": "4. संपूर्ण गद्य खण्ड (अध्याय 1 से 12) का महा-रिवीजन चार्ट",
    "heading_en": "4. Master Revision Table of All 12 Godhuli Part-1 Prose Chapters",
    "analogy_hi": "यहाँ गोधूलि भाग-1 के सभी 12 गद्य पाठ, उनके लेखक और विधा एक ही जगह समेट दिए गए हैं — परीक्षा से एक रात पहले केवल यह तालिका देख लेने से 10–12 OMR अंक पक्के हो जाते हैं!",
    "analogy_en": "All 12 Godhuli Part-1 prose chapters, authors, and genres in one master sheet — revising this single table the night before secures 10–12 OMR marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 गद्य खण्ड (सभी 12 पाठ) — अचूक लेखक-विधा मास्टर सूची",
      "title_en": "Godhuli Part-1 Prose (All 12 Chapters) — Master Author & Genre Matrix",
      "headers_hi": [
        "पाठ",
        "शीर्षक",
        "लेखक",
        "विधा"
      ],
      "headers_en": [
        "Ch",
        "Title",
        "Author",
        "Genre"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "कहानी का प्लॉट",
            "शिवपूजन सहाय",
            "कहानी"
          ],
          "cells_en": [
            "1",
            "Kahani ka Plot",
            "Shivpujan Sahay",
            "Story"
          ]
        },
        {
          "cells_hi": [
            "2",
            "भारत का पुरातन विद्यापीठ : नालंदा",
            "डॉ. राजेन्द्र प्रसाद",
            "निबंध"
          ],
          "cells_en": [
            "2",
            "Nalanda Vidyapeeth",
            "Dr. Rajendra Prasad",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "3",
            "ग्रामगीत का मर्म",
            "लक्ष्मीनारायण सुधांशु",
            "निबंध"
          ],
          "cells_en": [
            "3",
            "Gramgeet ka Marm",
            "Lakshminarayan Sudhanshu",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "4",
            "लाल पान की बेगम",
            "फणीश्वरनाथ रेणु",
            "आंचलिक कहानी"
          ],
          "cells_en": [
            "4",
            "Lal Paan ki Begum",
            "Phanishwar Nath Renu",
            "Regional Story"
          ]
        },
        {
          "cells_hi": [
            "5",
            "भारतीय चित्रपट : मूक से सवाक् तक",
            "अमृतलाल नागर",
            "ऐतिहासिक लेख"
          ],
          "cells_en": [
            "5",
            "Bharatiya Chitrapat",
            "Amritlal Nagar",
            "Historical Essay"
          ]
        },
        {
          "cells_hi": [
            "6",
            "अष्टावक्र",
            "विष्णु प्रभाकर",
            "रेखाचित्र"
          ],
          "cells_en": [
            "6",
            "Ashtavakra",
            "Vishnu Prabhakar",
            "Character Sketch"
          ]
        },
        {
          "cells_hi": [
            "7",
            "टॉलस्टाय के घर में",
            "रामकुमार",
            "यात्रा-संस्मरण"
          ],
          "cells_en": [
            "7",
            "Tolstoy ke Ghar Mein",
            "Ramkumar",
            "Travel Memoir"
          ]
        },
        {
          "cells_hi": [
            "8",
            "पधारो म्हारे देश",
            "अनुपम मिश्र",
            "फीचर"
          ],
          "cells_en": [
            "8",
            "Padharo Mhare Desh",
            "Anupam Mishra",
            "Feature"
          ]
        },
        {
          "cells_hi": [
            "9",
            "रेल-यात्रा",
            "शरद जोशी",
            "व्यंग्य"
          ],
          "cells_en": [
            "9",
            "Rail-Yatra",
            "Sharad Joshi",
            "Satire"
          ]
        },
        {
          "cells_hi": [
            "10",
            "निबंध",
            "जगदीश नारायण चौबे",
            "निबंध"
          ],
          "cells_en": [
            "10",
            "Nibandh",
            "Jagdish Narayan Chaubey",
            "Essay"
          ]
        },
        {
          "cells_hi": [
            "11",
            "सूखी नदी का पुल",
            "रामधारी सिंह दिवाकर",
            "कहानी"
          ],
          "cells_en": [
            "11",
            "Sookhi Nadi ka Pul",
            "Ramdhari Singh Diwakar",
            "Story"
          ]
        },
        {
          "cells_hi": [
            "12",
            "शिक्षा में हेरफेर",
            "रवीन्द्रनाथ टैगोर",
            "शिक्षाशास्त्र निबंध"
          ],
          "cells_en": [
            "12",
            "Shiksha mein Herpher",
            "Rabindranath Tagore",
            "Educational Essay"
          ]
        }
      ]
    },
    "concept_md_hi": "### गद्य खण्ड के बिहार-केंद्रित 5 गौरवशाली लेखक\nगोधूलि भाग-1 के 12 गद्यकारों में से **पाँच महान लेखक सीधे बिहार की धरती के सपूत हैं**:\n1. **आचार्य शिवपूजन सहाय** (उनवाँस, भोजपुर/बक्सर)\n2. **डॉ. राजेन्द्र प्रसाद** (जीरादेई, सिवान)\n3. **लक्ष्मीनारायण सुधांशु** (रूपसपुर, पूर्णिया)\n4. **फणीश्वरनाथ रेणु** (औराही हिंगना, अररिया)\n5. **जगदीश नारायण चौबे** (भोजपुर) एवं **रामधारी सिंह दिवाकर** (नरपतगंज, अररिया) — कुल **छह** बिहारी साहित्यकार!",
    "concept_md_en": "### Six Proud Authors from Bihar in Godhuli-1 Prose\nHalf of all 12 prose chapters are authored by Bihar’s own literary icons: **Shivpujan Sahay** (Buxar/Bhojpur), **Dr. Rajendra Prasad** (Siwan), **Lakshminarayan Sudhanshu** (Purnia), **Phanishwar Nath Renu** (Araria), **Jagdish Narayan Chaubey** (Bhojpur), and **Ramdhari Singh Diwakar** (Araria)!",
    "exam_tip_hi": "यह 12-पंक्तियों वाली तालिका अपने अध्ययन-कक्ष में चिपका लें — कम-से-कम 10 OMR प्रश्न सीधे लेखक व विधा मिलान से आते हैं।",
    "exam_tip_en": "Pin this 12-row master table near your desk — author-genre matching yields at least 10 guaranteed OMR marks.",
    "glossary_terms": [
      {
        "term_hi": "शिक्षाशास्त्र",
        "term_en": "Pedagogy / Philosophy of Education",
        "pronunciation_hi": "शिक-षा-शास्-त्र",
        "definition_hi": "शिक्षण के उद्देश्य, माध्यम और वैज्ञानिक सिद्धांतों का अध्ययन।",
        "definition_en": "Study of principles, methods, and goals of education."
      },
      {
        "term_hi": "द्विभाषी कौशल",
        "term_en": "Bilingual Competence",
        "pronunciation_hi": "द्वि-भा-षी कौ-शल",
        "definition_hi": "मातृभाषा में गहरी समझ रखते हुए अन्य उपयोगी भाषाओं का व्यावहारिक ज्ञान।",
        "definition_en": "Deep conceptual clarity in mother tongue paired with fluency in other languages."
      }
    ],
    "quick_check": {
      "q_hi": "गोधूलि भाग-1 गद्य खण्ड का अंतिम (12वाँ) पाठ कौन-सा है और उसके लेखक कौन हैं?",
      "q_en": "Which is the 12th and final prose chapter of Godhuli Part-1, and who wrote it?",
      "answer_hi": "**शिक्षा में हेरफेर** — लेखक: **रवीन्द्रनाथ टैगोर (ठाकुर)**।",
      "answer_en": "**Shiksha mein Herpher** — author: **Rabindranath Tagore**."
    }
  },
  {
    "id": "hin9-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Explanations",
    "analogy_hi": "पाठ 11 व 12 के सभी प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Complete textbook back-exercise solutions for Chapters 11 and 12.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 पाठ 11 व 12 — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Ch 11 & 12 — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "पाठ व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 11 · प्र.1: \"सूखी नदी का पुल\" शीर्षक का क्या प्रतीकार्थ है?",
            "यह बदलते ग्रामीण समाज में पुराने सामंती संबंधों के अंत, सूखती आत्मीयता और गाँव-शहर के बीच संवेदनशील सेतु की आवश्यकता का प्रतीक है।",
            "It symbolizes fading old rural warmth, changing class equations, and the need to bridge village-city distance."
          ],
          "cells_en": [
            "Ch 11 · Q1: What does \"Sookhi Nadi ka Pul\" symbolize?",
            "बदलते गाँव में सूखती आत्मीयता और नए-पुराने समाज के बीच सेतु का प्रतीक।",
            "Fading rural warmth and the fragile bridge between village roots and modern shifts."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 · प्र.2: कहानी में लीलावती की संवेदना क्या दर्शाती है?",
            "लीलावती ग्रामीण परिवार की गरिमा, बदलती आर्थिक स्थिति और रिश्तों में सम्मान की स्वाभाविक आकांक्षा को दर्शाती है।",
            "Lilavati embodies rural family dignity and the yearning for mutual respect amid changing times."
          ],
          "cells_en": [
            "Ch 11 · Q2: What does Lilavati represent in the story?",
            "ग्रामीण पारिवारिक गरिमा और रिश्तों में सम्मान की संवेदनशील आकांक्षा।",
            "Rural family dignity and quiet yearning for respect in changing times."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.1: टैगोर ने विदेशी भाषा में प्रारंभिक शिक्षा का विरोध क्यों किया?",
            "क्योंकि अपरिचित भाषा के व्याकरण में उलझकर बालक विषय का आनंद नहीं ले पाता और उसकी स्वतंत्र कल्पनाशक्ति कुंठित हो जाती है।",
            "Wrestling with alien grammar robs children of comprehension, joy, and independent imagination."
          ],
          "cells_en": [
            "Ch 12 · Q1: Why did Tagore oppose foreign-medium early education?",
            "अपिरिचित भाषा के बोझ से बालक का आनंद और स्वतंत्र चिंतन नष्ट हो जाता है।",
            "Foreign-medium rote study suppresses joy and independent thinking."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.2: टैगोर के अनुसार शिक्षा का सर्वोत्तम माध्यम क्या है और क्यों?",
            "मातृभाषा — क्योंकि वह माँ के दूध के समान स्वाभाविक है और बालक के हृदय व मस्तिष्क को सहज पोषण देती है।",
            "Mother tongue — because like mother’s milk, it nourishes intellect and emotion effortlessly."
          ],
          "cells_en": [
            "Ch 12 · Q2: What is the best medium of education per Tagore?",
            "मातृभाषा, जो माँ के दूध की तरह सहज मानसिक पोषण देती है।",
            "Mother tongue, nourishing the mind as naturally as mother’s milk."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 · प्र.3: क्या टैगोर अंग्रेजी सीखने के पूरी तरह विरुद्ध थे?",
            "नहीं; वे अंग्रेजी को उपयोगी विश्व-भाषा के रूप में सीखने के समर्थक थे, किंतु मुख्य व प्रारंभिक शिक्षा का माध्यम मातृभाषा चाहते थे।",
            "No; he welcomed English as a supplementary global language while insisting on mother-tongue foundational learning."
          ],
          "cells_en": [
            "Ch 12 · Q3: Did Tagore reject learning English altogether?",
            "नहीं; वे प्रारंभिक शिक्षा मातृभाषा में और अंग्रेजी अतिरिक्त भाषा के रूप में चाहते थे।",
            "No; he wanted mother-tongue foundations with English learned as a useful additional language."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग व्याख्या\n1. **\"मातृभाषा बालक के मानसिक विकास के लिए माँ के दूध के समान है।\"** (*शिक्षा में हेरफेर*)\n   - **संदर्भ:** गोधूलि भाग-1, पाठ 12 *शिक्षा में हेरफेर* (रवीन्द्रनाथ टैगोर)।\n   - **व्याख्या:** जिस प्रकार कृत्रिम आहार माँ के दूध का स्थान नहीं ले सकता, उसी प्रकार प्रारंभिक शिक्षा में विदेशी भाषा कभी मातृभाषा की स्वाभाविक समझ, संवेदना और आनंद की पूर्ति नहीं कर सकती।",
    "concept_md_en": "### Key Contextual Explanation\n- **\"Mother tongue is like mother’s milk for a child’s mental growth\"** (*Shiksha mein Herpher*): No artificial substitute equals mother’s milk; likewise, no alien tongue can match the mother tongue’s natural clarity and emotional resonance during formative years.",
    "exam_tip_hi": "*शिक्षा में हेरफेर* का मूल बांग्ला नाम **शिक्षार हेरफेर** था — यह उच्च-स्तरीय OMR प्रश्न में पूछा जा सकता है।",
    "exam_tip_en": "Note that Tagore’s original Bengali essay was titled **Shikshar Herpher** — a great topper OMR detail.",
    "glossary_terms": [
      {
        "term_hi": "कुंठित होना",
        "term_en": "To Be Stifled / Stunted",
        "pronunciation_hi": "कुं-ठित हो-ना",
        "definition_hi": "स्वाभाविक विकास या प्रतिभा का अवरुद्ध हो जाना।",
        "definition_en": "To have natural growth or talent blocked."
      },
      {
        "term_hi": "औपनिवेशिक",
        "term_en": "Colonial",
        "pronunciation_hi": "औ-प-नि-वे-शिक",
        "definition_hi": "अंग्रेजी शासनकाल की गुलाम मानसिकता से जुड़ी व्यवस्था।",
        "definition_en": "Associated with British colonial rule and mindset."
      }
    ],
    "quick_check": {
      "q_hi": "टैगोर के अनुसार बचपन में विदेशी भाषा में रटंत पढ़ाई से बालक की किस शक्ति को सबसे अधिक हानि होती है?",
      "q_en": "According to Tagore, what suffers most when children are forced into rote study in a foreign language?",
      "answer_hi": "बालक की **स्वतंत्र चिंतनशक्ति, कल्पनाशीलता और सीखने के आनंद** को।",
      "answer_en": "The child’s **independent thinking, imagination, and joy of learning**."
    }
  },
  {
    "id": "hin9-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "गद्य खण्ड के अंतिम दो पाठों से सर्वाधिक पूछे जाने वाले OMR व वर्णनात्मक प्रश्न यहाँ संकलित हैं।",
    "analogy_en": "High-frequency annual exam questions from the final two prose chapters.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (पाठ 11–12)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Ch 11–12)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"सूखी नदी का पुल\" कहानी के लेखक कौन हैं?",
            "रामधारी सिंह दिवाकर (अररिया, बिहार)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Sookhi Nadi ka Pul\"?",
            "Ramdhari Singh Diwakar (Araria, Bihar)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"शिक्षा में हेरफेर\" के रचनाकार कौन हैं?",
            "गुरुदेव रवीन्द्रनाथ टैगोर (ठाकुर)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Shiksha mein Herpher\"?",
            "Rabindranath Tagore."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "रवीन्द्रनाथ टैगोर को नोबेल पुरस्कार कब और किस पुस्तक पर मिला?",
            "1913 ई., गीतांजलि के लिए।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "When and for which book did Tagore win the Nobel Prize?",
            "1913, for Gitanjali."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "टैगोर के अनुसार प्रारंभिक शिक्षा का सर्वोत्तम माध्यम क्या है?",
            "मातृभाषा।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Best medium for early education per Tagore?",
            "Mother tongue (मातृभाषा)."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "शिक्षा में \"आनंद\" का क्या महत्व है?",
            "भय और रटंत से मुक्त आनंदपूर्ण शिक्षा ही बालक की जिज्ञासा व मौलिक प्रतिभा जगाती है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Why is joy essential in education?",
            "Fear-free joyful learning awakens curiosity and genuine creativity."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "टैगोर के शिक्षा-दर्शन (शिक्षा में हेरफेर) का विस्तार से वर्णन करें।",
            "मातृभाषा का महत्व, रटंत का विरोध, प्रकृति-कला से जुड़ाव व स्वतंत्र चिंतन।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Discuss Tagore’s educational philosophy in detail.",
            "Mother tongue, anti-rote learning, nature-arts & free inquiry."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *रामधारी सिंह दिवाकर ने अपनी कहानी का नाम \"सूखी नदी का पुल\" क्यों रखा?*\n   - **मॉडल उत्तर:** यह शीर्षक प्रतीकात्मक है — गाँव में विकास के नाम पर भौतिक पुल तो बन रहे हैं, किंतु आधुनिक व्यस्तता और वर्ग-भेद के कारण पारंपरिक ग्रामीण आत्मीयता की नदी सूखती जा रही है।\n2. **प्रश्न:** *टैगोर की दृष्टि में अंग्रेजी माध्यम की रटंत प्रणाली का क्या दुष्परिणाम हुआ?*\n   - **मॉडल उत्तर:** छात्रों का अधिकांश समय और ऊर्जा विदेशी भाषा के शब्दों को रटने में नष्ट हो जाती है, जिससे उनमें मौलिक विचार, रचनात्मकता और अपनी संस्कृति के प्रति आत्मविश्वास कम हो जाता है।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Why did Diwakar name his story \"Sookhi Nadi ka Pul\"?* **Ans:** Symbolically, while physical bridges rise across rural Bihar, the river of old kinship and warmth is gradually drying up under urban-class divides.\n2. **Q:** *What harm does rote English-medium schooling cause per Tagore?* **Ans:** Consuming a child’s energy in memorizing alien words drains originality, creative thought, and cultural self-confidence.",
    "exam_tip_hi": "एक बार फिर सावधानी: **रामधारी सिंह दिवाकर** = *सूखी नदी का पुल* (कक्षा 9); **रवीन्द्रनाथ टैगोर** = *शिक्षा में हेरफेर* (कक्षा 9)।",
    "exam_tip_en": "Final check: **Ramdhari Singh Diwakar** = *Sookhi Nadi ka Pul*; **Rabindranath Tagore** = *Shiksha mein Herpher*.",
    "glossary_terms": [
      {
        "term_hi": "आत्मविश्वास",
        "term_en": "Self-Confidence",
        "pronunciation_hi": "आत्-म-विश्-वास",
        "definition_hi": "अपनी भाषा, संस्कृति और योग्यता पर स्वाभाविक भरोसा।",
        "definition_en": "Natural trust in one’s language, heritage, and abilities."
      },
      {
        "term_hi": "आमार सोनार बांग्ला",
        "term_en": "Amar Sonar Bangla",
        "pronunciation_hi": "आ-मार सो-नार बां-ग्ला",
        "definition_hi": "रवीन्द्रनाथ टैगोर द्वारा रचित बांग्लादेश का राष्ट्रगान।",
        "definition_en": "National anthem of Bangladesh composed by Tagore."
      }
    ],
    "quick_check": {
      "q_hi": "विश्व के ऐसे एकमात्र महाकवि कौन हैं जिनकी रचनाएँ दो देशों (भारत व बांग्लादेश) का राष्ट्रगान हैं?",
      "q_en": "Who is the unique poet whose songs serve as the national anthems of two nations (India & Bangladesh)?",
      "answer_hi": "गुरुदेव **रवीन्द्रनाथ टैगोर** (*जन-गण-मन* व *आमार सोनार बांग्ला*)।",
      "answer_en": "Gurudev **Rabindranath Tagore** (*Jana Gana Mana* & *Amar Sonar Bangla*)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "सूखी नदी का पुल",
      "fact_hi": "लेखक: रामधारी सिंह दिवाकर (1 जनवरी 1945, नरपतगंज, अररिया, बिहार) · विधा: कहानी · पात्र: लीलावती, भैया, सुरेश-नरेश।",
      "fact_en": "Author: Ramdhari Singh Diwakar (1945, Narpatganj, Araria) · Genre: Story · Lilavati, Bhaiya, Suresh-Naresh."
    },
    {
      "tag": "शिक्षा में हेरफेर",
      "fact_hi": "लेखक: रवीन्द्रनाथ टैगोर (7 मई 1861, कलकत्ता) · विधा: शिक्षाशास्त्र निबंध · मूल बांग्ला: शिक्षार हेरफेर।",
      "fact_en": "Author: Rabindranath Tagore (1861, Calcutta) · Genre: Educational essay · Original: Shikshar Herpher."
    },
    {
      "tag": "टैगोर गौरव",
      "fact_hi": "1913: गीतांजलि पर एशिया का प्रथम साहित्य नोबेल · शांतिनिकेतन स्थापना · भारत व बांग्लादेश के राष्ट्रगान रचयिता।",
      "fact_en": "1913: Asia’s first Nobel (Gitanjali) · Founded Shantiniketan · Composed anthems of India & Bangladesh."
    },
    {
      "tag": "शिक्षा का मूल मंत्र",
      "fact_hi": "मातृभाषा = माँ का दूध · रटंत का त्याग · प्रकृति, कला व स्वतंत्र चिंतन के संग आनंदपूर्ण अधिगम।",
      "fact_en": "Mother tongue = mother’s milk · Anti-rote learning · Joyful learning with nature & free thought."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "रामधारी सिंह \"दिवाकर\" के स्थान पर रामधारी सिंह \"दिनकर\" लिख देना।",
      "mistake_en": "Writing \"Dinkar\" instead of \"Diwakar.\"",
      "fix_hi": "*सूखी नदी का पुल* के लेखक अररिया के कथाकार **रामधारी सिंह दिवाकर** हैं।",
      "fix_en": "The authentic author of *Sookhi Nadi ka Pul* is **Ramdhari Singh Diwakar**."
    },
    {
      "mistake_hi": "यह समझ लेना कि टैगोर अंग्रेजी भाषा सीखने के विरुद्ध थे।",
      "mistake_en": "Assuming Tagore opposed learning English completely.",
      "fix_hi": "टैगोर केवल प्रारंभिक शिक्षा में विदेशी भाषा थोपने के विरोधी थे; वे मातृभाषा के साथ उपयोगी भाषा के रूप में अंग्रेजी के समर्थक थे।",
      "fix_en": "Tagore opposed imposing a foreign medium on young children, not learning English as an additional skill."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "टैगोर के अनुसार मातृभाषा में शिक्षा का महत्व",
      "topic_en": "Importance of mother-tongue education per Tagore",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "सूखी नदी का पुल — शीर्षक का प्रतीकार्थ व ग्रामीण बदलाव",
      "topic_en": "Symbolism and rural change in Sookhi Nadi ka Pul",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch6',
  2,
  'छात्र बदलते ग्रामीण-शहरी समाज के संवेदनशील पहलुओं को समझ सकेंगे तथा रवीन्द्रनाथ टैगोर के मातृभाषा-केंद्रित व आनंदपूर्ण शिक्षा-दर्शन का विश्लेषण कर सकेंगे।',
  'Students will examine rural-urban emotional transitions in Diwakar’s story and analyze Tagore’s joyful, mother-tongue educational philosophy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "सूखी नदी का पुल — प्रतीकार्थ व गाँव-शहर संवाद",
    "phase_en": "Sookhi Nadi ka Pul — Symbolism & Rural-Urban Dialogue",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"दिवाकर (अररिया) बनाम दिनकर (बेगूसराय)\" का अंतर स्पष्ट करें। लीलावती व भैया के प्रसंगों से सूखी नदी व पुल के प्रतीकार्थ की चर्चा करें।",
    "teacher_action_en": "Clarify Diwakar vs. Dinkar on the board. Discuss the symbolic meaning of the dry river and bridge through Lilavati’s story.",
    "student_check_hi": "तीन छात्रों से पूछें: \"भौतिक पुल बनने के बाद भी रिश्तों में दूरी क्यों आ जाती है?\"",
    "student_check_en": "Ask three students why emotional distance can persist even after physical roads and bridges are built."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "शिक्षा में हेरफेर — मातृभाषा का महत्व व संपूर्ण गद्य रिवीजन",
    "phase_en": "Shiksha mein Herpher — Mother Tongue & Full Prose Recap",
    "teacher_action_hi": "रवीन्द्रनाथ टैगोर के चार शिक्षा-स्तंभ ब्लैकबोर्ड पर लिखें। रटंत बनाम समझकर पढ़ने पर 5-मिनट कक्षा चर्चा कर 12 गद्य पाठों की लेखक-सूची दोहराएँ।",
    "teacher_action_en": "Present Tagore’s four educational pillars on the board, discuss rote vs. joyful learning, and recap all 12 prose authors.",
    "student_check_hi": "कक्षा से 6 बिहारी गद्य लेखकों के नाम मौखिक रूप से दोहराएँ।",
    "student_check_en": "Have the class orally recite the six Bihar-born prose authors from Godhuli-1."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — गद्य खण्ड 6 (पाठ 11 व 12)",
    "heading_en": "Blackboard Master Box — Prose Unit 6 (Ch 11 & 12)",
    "points_hi": [
      "सूखी नदी का पुल: रामधारी सिंह दिवाकर (नरपतगंज, अररिया, 1945) · विधा: कहानी",
      "सावधानी: दिवाकर (कथाकार, अररिया) ≠ दिनकर (राष्ट्रकवि, बेगूसराय)",
      "शिक्षा में हेरफेर: रवीन्द्रनाथ टैगोर (1861, कलकत्ता) · 1913 नोबेल (गीतांजलि) · शांतिनिकेतन",
      "टैगोर सूत्र: मातृभाषा = माँ का दूध · रटंत का त्याग · प्रकृति व आनंद के संग स्वतंत्र चिंतन"
    ],
    "points_en": [
      "Sookhi Nadi ka Pul: Ramdhari Singh Diwakar (Araria, 1945) · Story",
      "Note: Diwakar (fiction writer) ≠ Dinkar (national poet)",
      "Shiksha mein Herpher: Rabindranath Tagore (1861) · 1913 Nobel (Gitanjali) · Shantiniketan",
      "Tagore formula: Mother tongue = mother’s milk · Anti-rote · Joyful learning with nature"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रटना बनाम समझना — 5-मिनट कक्षा बहस",
    "title_en": "Rote Memorization vs. True Understanding — 5-Min Debate",
    "materials_hi": "चॉक व ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "छात्र दो-दो उदाहरण दें कि जब उन्होंने कोई विषय मातृभाषा में समझकर पढ़ा तो कितनी जल्दी याद हुआ और बिना समझे रटने पर परीक्षा में कैसे भूल गए।",
    "steps_en": "Students share real examples of how understanding concepts in Hindi lasted far longer than blind rote memorization."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "गोधूलि भाग-1 के सभी 12 गद्य पाठों, लेखकों और विधाओं की संपूर्ण सारणी कॉपी में तैयार करें।",
    "task_en": "Prepare the complete 12-chapter Godhuli-1 prose author and genre table."
  },
  {
    "level": "BOARD",
    "task_hi": "टैगोर ने मातृभाषा को माँ के दूध के समान क्यों कहा है? 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write a 2-mark answer explaining Tagore’s \"mother tongue = mother’s milk\" analogy."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"गुरुदेव रवीन्द्रनाथ टैगोर का शिक्षा-दर्शन आज के विद्यालयों के लिए कितना प्रासंगिक है?\" — 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark answer on the relevance of Tagore’s educational philosophy today."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र दिवाकर और दिनकर को एक ही व्यक्ति मान लेते हैं।",
    "misconception_en": "Students treat Diwakar and Dinkar as the same person.",
    "correction_hi": "स्पष्ट करें कि दोनों अलग महान साहित्यकार हैं — *सूखी नदी का पुल* के लेखक अररिया के रामधारी सिंह **दिवाकर** हैं।",
    "correction_en": "Clarify they are two distinct Bihar writers — *Sookhi Nadi ka Pul* is by **Ramdhari Singh Diwakar**."
  },
  {
    "misconception_hi": "छात्र मानते हैं कि अंग्रेजी जाने बिना कोई विद्वान नहीं बन सकता।",
    "misconception_en": "Students assume true intelligence requires abandoning Hindi.",
    "correction_hi": "टैगोर के निबंध से स्पष्ट करें कि संसार के सभी उन्नत देश (जापान, जर्मनी, फ्रांस) अपनी मातृभाषा में विज्ञान व साहित्य पढ़कर महान बने हैं।",
    "correction_en": "Show via Tagore that leading nations innovate in their own mother tongue while learning global languages as tools."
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
    '10000025-0006-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'दिवाकर परिचय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सूखी नदी का पुल के लेखक, जन्म-स्थान और मुख्य प्रतीकार्थ को दोहराएँ।',
    'Recall the author, birthplace, and symbolism of Sookhi Nadi ka Pul.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सूखी नदी का पुल — लेखक, जन्म-स्थान, विधा, प्रमुख पात्र और प्रतीकार्थ बताएँ।",
  "front_en": "Sookhi Nadi ka Pul — Author, birthplace, genre, characters, and symbolism.",
  "back_hi": "लेखक: रामधारी सिंह दिवाकर (1945, नरपतगंज, अररिया, बिहार) · विधा: कहानी · पात्र: लीलावती, भैया, सुरेश-नरेश · प्रतीक: भौतिक विकास के बीच सूखती ग्रामीण आत्मीयता।",
  "back_en": "Author: Ramdhari Singh Diwakar (1945, Araria, Bihar) · Genre: Story · Characters: Lilavati, Bhaiya, Suresh-Naresh · Symbol: Fading rural warmth amid change.",
  "pronunciation_hi": "राम-धा-री सिंह दि-वा-कर · नर-पत-गंज",
  "mnemonic_hi": "ट्रिक: नदी का पुल = \"दिवाकर\" (सूर्य), कभी \"दिनकर\" से न उलझें!",
  "mnemonic_en": "Tip: Bridge over dry river = Diwakar (Araria), never Dinkar!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'टैगोर शिक्षा-दर्शन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'शिक्षा में हेरफेर के लेखक, नोबेल पुरस्कार और मुख्य संदेश को याद करें।',
    'Recall the author, Nobel details, and central message of Shiksha mein Herpher.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "शिक्षा में हेरफेर — लेखक, नोबेल पुरस्कार वर्ष/पुस्तक, संस्था और शिक्षा-माध्यम संदेश बताएँ।",
  "front_en": "Shiksha mein Herpher — Author, Nobel year/book, institution, and core message.",
  "back_hi": "लेखक: रवीन्द्रनाथ टैगोर (1861, कलकत्ता) · 1913 नोबेल: गीतांजलि · संस्था: शांतिनिकेतन · संदेश: मातृभाषा माँ के दूध के समान है; रटंत नहीं आनंदपूर्ण शिक्षा चाहिए।",
  "back_en": "Author: Rabindranath Tagore (1861) · 1913 Nobel: Gitanjali · Institution: Shantiniketan · Message: Mother tongue = mother’s milk; joyful learning over rote.",
  "pronunciation_hi": "र-वीन्-द्र-नाथ टै-गोर · गी-तां-ज-लि",
  "mnemonic_hi": "ट्रिक: 1913 गीतांजलि + शांतिनिकेतन + मातृभाषा = गुरुदेव टैगोर!",
  "mnemonic_en": "Tip: 1913 Gitanjali + Shantiniketan + Mother tongue = Gurudev Tagore!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'पाठ 11–12 तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A को स्तंभ B के सटीक उत्तर से मिलाएँ:',
    'Match Column A with its accurate match in Column B:',
    NULL, NULL,
    'लेखकों, पुस्तकों और शिक्षा-संस्था को सही जोड़ें।', 'Pair authors, classics, and institutions accurately.',
    'रामधारी सिंह दिवाकर = सूखी नदी का पुल, रवीन्द्रनाथ टैगोर = शिक्षा में हेरफेर, गीतांजलि = 1913 नोबेल पुरस्कार, शांतिनिकेतन = टैगोर का आदर्श शिक्षा-केंद्र।', 'Each pair accurately matches Chapters 11 and 12.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 11 व 12 के सही जोड़े मिलाएँ",
  "instruction_en": "Match pairs from Chapters 11 and 12",
  "pairs": [
    {
      "id": "h9c6-m1",
      "left_hi": "रामधारी सिंह दिवाकर",
      "left_en": "Ramdhari Singh Diwakar",
      "right_hi": "सूखी नदी का पुल के कथाकार (अररिया)",
      "right_en": "Author of Sookhi Nadi ka Pul (Araria)"
    },
    {
      "id": "h9c6-m2",
      "left_hi": "रवीन्द्रनाथ टैगोर",
      "left_en": "Rabindranath Tagore",
      "right_hi": "शिक्षा में हेरफेर के निबंधकार",
      "right_en": "Essayist of Shiksha mein Herpher"
    },
    {
      "id": "h9c6-m3",
      "left_hi": "गीतांजलि",
      "left_en": "Gitanjali",
      "right_hi": "1913 ई. में साहित्य नोबेल पुरस्कार प्राप्त कृति",
      "right_en": "1913 Nobel Prize winning poetry collection"
    },
    {
      "id": "h9c6-m4",
      "left_hi": "शांतिनिकेतन",
      "left_en": "Shantiniketan",
      "right_hi": "टैगोर द्वारा स्थापित प्रकृति-केंद्रित विश्वविद्यालय",
      "right_en": "Nature-centered learning seat founded by Tagore"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'मातृभाषा के महत्व का सटीक वाक्य क्रम में सजाएँ:',
    'Assemble the sentence on mother-tongue education in exact order:',
    NULL, NULL,
    '"मातृभाषा में" से शुरू कर "होता है" पर समाप्त करें।', 'Begin with "मातृभाषा में" and finish with "होता है".',
    'सही वाक्य: "मातृभाषा में शिक्षा पाने से बालक का स्वाभाविक विकास होता है"।', 'Correct sentence: "मातृभाषा में शिक्षा पाने से बालक का स्वाभाविक विकास होता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "टैगोर का मातृभाषा-शिक्षा सूत्र जोड़ें",
  "prompt_en": "Assemble Tagore’s principle of mother-tongue learning",
  "grammar_formula": "करण पदबंध (मातृभाषा में शिक्षा पाने से) + संबंध + संज्ञा + क्रिया",
  "tokens": [
    "मातृभाषा",
    "में",
    "शिक्षा",
    "पाने",
    "से",
    "बालक",
    "का",
    "स्वाभाविक",
    "विकास",
    "होता",
    "है"
  ],
  "distractors": [
    "अवरोध",
    "भय"
  ],
  "correct_sentence": "मातृभाषा में शिक्षा पाने से बालक का स्वाभाविक विकास होता है",
  "pronunciation_hi": "मा-तृ-भा-षा में शिक-षा पा-ने से बा-लक का स्वा-भा-विक वि-कास हो-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'सूखी नदी का पुल कहानी का केंद्रीय भाव सही क्रम में जोड़ें:',
    'Build the sentence stating the core theme of Sookhi Nadi ka Pul:',
    NULL, NULL,
    '"सूखी नदी" से आरंभ कर "दिखाती है" पर समाप्त करें।', 'Start with "सूखी नदी" and end with "दिखाती है".',
    'सही वाक्य: "सूखी नदी का पुल बदलते ग्रामीण समाज की संवेदना दिखाती है"।', 'Correct sentence: "सूखी नदी का पुल बदलते ग्रामीण समाज की संवेदना दिखाती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सूखी नदी का पुल का केंद्रीय भाव वाक्य बनाएँ",
  "prompt_en": "Build the thematic sentence of Sookhi Nadi ka Pul",
  "grammar_formula": "कर्ता (सूखी नदी का पुल) + संबंध पदबंध + कर्म (संवेदना) + क्रिया",
  "tokens": [
    "सूखी",
    "नदी",
    "का",
    "पुल",
    "बदलते",
    "ग्रामीण",
    "समाज",
    "की",
    "संवेदना",
    "दिखाती",
    "है"
  ],
  "distractors": [
    "राजा",
    "युद्ध"
  ],
  "correct_sentence": "सूखी नदी का पुल बदलते ग्रामीण समाज की संवेदना दिखाती है",
  "pronunciation_hi": "सू-खी न-दी का पुल ब-दल-ते ग्रा-मीण स-माज की सं-वे-द-ना दि-खा-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "रवीन्द्रनाथ टैगोर के अनुसार विदेशी भाषा में प्रारंभिक शिक्षा का क्या दोष है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "According to Tagore, what is the flaw of foreign-medium early education?"',
    NULL, NULL,
    'अपरिचित भाषा के बोझ, रटंत प्रवृत्ति और कल्पनाशक्ति के ह्रास को स्पष्ट करने वाला उत्तर चुनें।', 'Pick the answer noting the burden of alien syntax, rote study, and stifled imagination.',
    'बचपन में विदेशी भाषा थोपने से बालक शब्द व व्याकरण रटने में उलझ जाता है, जिससे विषय का आनंद और उसकी स्वतंत्र कल्पनाशक्ति नष्ट हो जाती है।', 'Imposing a foreign tongue early traps children in rote grammar, killing both joy and creative thinking.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: शिक्षा में हेरफेर (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Shiksha mein Herpher (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "टैगोर कहते थे कि छात्रों को कभी कोई दूसरी भाषा नहीं सीखनी चाहिए और केवल खेलना चाहिए।",
      "label_en": "Tagore said students should never learn any other language and only play."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "प्रारंभिक स्तर पर विदेशी भाषा थोपने से बालक की ऊर्जा शब्द व व्याकरण रटने में नष्ट हो जाती है, जिससे विषय का स्वाभाविक आनंद और स्वतंत्र कल्पनाशक्ति कुंठित हो जाती है।",
      "label_en": "Imposing a foreign medium early exhausts children on rote vocabulary and grammar, stifling natural joy, comprehension, and independent imagination."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "विदेशी भाषा केवल गणित में उपयोगी होती है, विज्ञान और साहित्य में इसका प्रयोग नहीं होता।",
      "label_en": "Foreign languages work only for math and never for science or literature."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "अंग्रेजी सीखना आसान है, केवल हिंदी का व्याकरण बहुत कठिन होता है।",
      "label_en": "English is effortless whereas Hindi grammar is impossible."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'सूखी नदी का पुल — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"सूखी नदी का पुल" शीर्षक कहानी के रचनाकार कौन हैं?',
    'Who authored the short story "Sookhi Nadi ka Pul"?',
    $json$[{"key":"A","text_hi":"रामधारी सिंह दिवाकर","text_en":"Ramdhari Singh Diwakar"},{"key":"B","text_hi":"रामधारी सिंह दिनकर","text_en":"Ramdhari Singh Dinkar"},{"key":"C","text_hi":"फणीश्वरनाथ रेणु","text_en":"Phanishwar Nath Renu"},{"key":"D","text_hi":"जगदीश नारायण चौबे","text_en":"Jagdish Narayan Chaubey"}]$json$::jsonb, 'A',
    'इनका जन्म अररिया के नरपतगंज में हुआ था और उपनाम "सूर्य" का पर्यायवाची है।', 'Born in Narpatganj (Araria); his pen-name means "Sun" (Diwakar).',
    '"सूखी नदी का पुल" बिहार के प्रसिद्ध कथाकार रामधारी सिंह दिवाकर की कहानी है।', '"Sookhi Nadi ka Pul" was written by Ramdhari Singh Diwakar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'शिक्षा में हेरफेर — लेखक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"शिक्षा में हेरफेर" शीर्षक निबंध के महान रचनाकार कौन हैं?',
    'Who wrote the renowned educational essay "Shiksha mein Herpher"?',
    $json$[{"key":"A","text_hi":"महात्मा गांधी","text_en":"Mahatma Gandhi"},{"key":"B","text_hi":"रवीन्द्रनाथ टैगोर","text_en":"Rabindranath Tagore"},{"key":"C","text_hi":"स्वामी विवेकानंद","text_en":"Swami Vivekananda"},{"key":"D","text_hi":"डॉ. राजेन्द्र प्रसाद","text_en":"Dr. Rajendra Prasad"}]$json$::jsonb, 'B',
    'वे शांतिनिकेतन के संस्थापक और 1913 के नोबेल विजेता हैं।', 'He founded Shantiniketan and won the 1913 Nobel Prize.',
    'गुरुदेव रवीन्द्रनाथ टैगोर ने "शिक्षा में हेरफेर" निबंध लिखा है।', 'Gurudev Rabindranath Tagore authored "Shiksha mein Herpher."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'टैगोर नोबेल वर्ष', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'रवीन्द्रनाथ टैगोर को "गीतांजलि" के लिए साहित्य का नोबेल पुरस्कार किस वर्ष मिला था?',
    'In which year did Rabindranath Tagore receive the Nobel Prize in Literature for "Gitanjali"?',
    $json$[{"key":"A","text_hi":"1901 ई.","text_en":"1901"},{"key":"B","text_hi":"1921 ई.","text_en":"1921"},{"key":"C","text_hi":"1913 ई.","text_en":"1913"},{"key":"D","text_hi":"1930 ई.","text_en":"1930"}]$json$::jsonb, 'C',
    'इसी वर्ष भारत की पहली मूक फिल्म "राजा हरिश्चन्द्र" भी प्रदर्शित हुई थी!', 'The very same year India’s first silent feature "Raja Harishchandra" premiered!',
    '1913 ई. में गीतांजलि पर रवीन्द्रनाथ टैगोर एशिया के प्रथम नोबेल पुरस्कार विजेता बने।', 'In 1913, Tagore became Asia’s first Nobel laureate for "Gitanjali."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'शिक्षा का सर्वोत्तम माध्यम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'रवीन्द्रनाथ टैगोर के अनुसार बालक की प्रारंभिक शिक्षा का सर्वोत्तम माध्यम क्या होना चाहिए?',
    'According to Rabindranath Tagore, what should be the best medium for a child’s early education?',
    $json$[{"key":"A","text_hi":"केवल विदेशी भाषा","text_en":"Foreign language only"},{"key":"B","text_hi":"केवल लैटिन भाषा","text_en":"Latin only"},{"key":"C","text_hi":"केवल सांकेतिक भाषा","text_en":"Sign language only"},{"key":"D","text_hi":"बालक की मातृभाषा","text_en":"The child’s mother tongue"}]$json$::jsonb, 'D',
    'टैगोर ने इसकी तुलना "माँ के दूध" से की है।', 'Tagore compared this medium to "mother’s milk."',
    'टैगोर के अनुसार मातृभाषा में शिक्षा बालक के सहज मानसिक व कल्पनात्मक विकास के लिए अनिवार्य है।', 'Tagore held that mother-tongue instruction is essential for natural intellectual growth.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'लीलावती पात्र पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'लीलावती, सुरेश और नरेश किस प्रसिद्ध कहानी के प्रमुख पात्र हैं?',
    'Lilavati, Suresh, and Naresh are key characters from which story?',
    $json$[{"key":"A","text_hi":"सूखी नदी का पुल","text_en":"Sookhi Nadi ka Pul"},{"key":"B","text_hi":"कहानी का प्लॉट","text_en":"Kahani ka Plot"},{"key":"C","text_hi":"लाल पान की बेगम","text_en":"Lal Paan ki Begum"},{"key":"D","text_hi":"अष्टावक्र","text_en":"Ashtavakra"}]$json$::jsonb, 'A',
    'यह कहानी गोधूलि भाग-1 के गद्य खण्ड का 11वाँ अध्याय है।', 'This story is Chapter 11 of Godhuli Part-1 Prose.',
    'लीलावती, सुरेश और नरेश रामधारी सिंह दिवाकर की कहानी "सूखी नदी का पुल" के पात्र हैं।', 'They appear in Ramdhari Singh Diwakar’s "Sookhi Nadi ka Pul."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'शांतिनिकेतन संस्थापक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'प्रकृति की गोद में भय-मुक्त और सृजनात्मक शिक्षा देने हेतु "शांतिनिकेतन" की स्थापना किसने की?',
    'Who founded "Shantiniketan" for fear-free, creative learning in harmony with nature?',
    $json$[{"key":"A","text_hi":"ईश्वरचंद्र विद्यासागर","text_en":"Ishwar Chandra Vidyasagar"},{"key":"B","text_hi":"रवीन्द्रनाथ टैगोर","text_en":"Rabindranath Tagore"},{"key":"C","text_hi":"बंकिमचंद्र चट्टोपाध्याय","text_en":"Bankim Chandra Chattopadhyay"},{"key":"D","text_hi":"राजा राममोहन राय","text_en":"Raja Ram Mohan Roy"}]$json$::jsonb, 'B',
    'बाद में यही संस्थान विश्वभारती विश्वविद्यालय बना।', 'This institution later became Visva-Bharati University.',
    'गुरुदेव रवीन्द्रनाथ टैगोर ने बंगाल के बोलपुर में शांतिनिकेतन की स्थापना की।', 'Gurudev Rabindranath Tagore established Shantiniketan in Bolpur, Bengal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'दिवाकर का जन्म-जिला', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'प्रसिद्ध कथाकार रामधारी सिंह दिवाकर का जन्म बिहार के किस जिले में हुआ था?',
    'In which Bihar district was acclaimed fiction writer Ramdhari Singh Diwakar born?',
    $json$[{"key":"A","text_hi":"बेगूसराय","text_en":"Begusarai"},{"key":"B","text_hi":"पटना","text_en":"Patna"},{"key":"C","text_hi":"अररिया (नरपतगंज)","text_en":"Araria (Narpatganj)"},{"key":"D","text_hi":"गया","text_en":"Gaya"}]$json$::jsonb, 'C',
    'यह वही जिला है जहाँ फणीश्वरनाथ रेणु का भी जन्म हुआ था!', 'The very same Bihar district where Phanishwar Nath Renu was born!',
    'रामधारी सिंह दिवाकर का जन्म 1 जनवरी 1945 को बिहार के अररिया जिले के नरपतगंज में हुआ।', 'Ramdhari Singh Diwakar was born in Narpatganj, Araria district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'शिक्षा में हेरफेर मूल भाषा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'रवीन्द्रनाथ टैगोर का निबंध "शिक्षा में हेरफेर" मूलतः किस भारतीय भाषा में "शिक्षार हेरफेर" नाम से लिखा गया था?',
    'In which Indian language did Tagore originally compose "Shikshar Herpher" (Shiksha mein Herpher)?',
    $json$[{"key":"A","text_hi":"मराठी","text_en":"Marathi"},{"key":"B","text_hi":"गुजराती","text_en":"Gujarati"},{"key":"C","text_hi":"तमिल","text_en":"Tamil"},{"key":"D","text_hi":"बांग्ला","text_en":"Bangla (Bengali)"}]$json$::jsonb, 'D',
    'यह गुरुदेव टैगोर की अपनी मातृभाषा थी।', 'It was Gurudev Tagore’s own mother tongue.',
    '"शिक्षार हेरफेर" मूलतः बांग्ला भाषा में लिखा गया था और हिंदी में अनूदित होकर गोधूलि-1 में संकलित है।', 'Originally written in Bangla as "Shikshar Herpher," it is translated into Hindi for Godhuli-1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'Exam Pool: टैगोर राष्ट्रगान', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'रवीन्द्रनाथ टैगोर द्वारा रचित रचनाएँ किन दो देशों का राष्ट्रगान हैं?',
    'Songs composed by Rabindranath Tagore serve as the national anthems of which two countries?',
    $json$[{"key":"A","text_hi":"भारत और बांग्लादेश","text_en":"India and Bangladesh"},{"key":"B","text_hi":"भारत और नेपाल","text_en":"India and Nepal"},{"key":"C","text_hi":"भारत और भूटान","text_en":"India and Bhutan"},{"key":"D","text_hi":"भारत और म्यांमार","text_en":"India and Myanmar"}]$json$::jsonb, 'A',
    '"जन-गण-मन" और "आमार सोनार बांग्ला" याद करें।', 'Recall "Jana Gana Mana" and "Amar Sonar Bangla."',
    'टैगोर रचित "जन-गण-मन" भारत का और "आमार सोनार बांग्ला" बांग्लादेश का राष्ट्रगान है।', 'Tagore composed both India’s and Bangladesh’s national anthems.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'Exam Pool: दिवाकर की प्रमुख कृति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"नया गाँवनामा" और "मखान पोखर" किस समकालीन बिहारी कथाकार के कहानी-संग्रह हैं?',
    'Which contemporary Bihar writer authored the story collections "Naya Gaonnama" and "Makhan Pokhar"?',
    $json$[{"key":"A","text_hi":"शिवपूजन सहाय","text_en":"Shivpujan Sahay"},{"key":"B","text_hi":"रामधारी सिंह दिवाकर","text_en":"Ramdhari Singh Diwakar"},{"key":"C","text_hi":"शरद जोशी","text_en":"Sharad Joshi"},{"key":"D","text_hi":"अमृतलाल नागर","text_en":"Amritlal Nagar"}]$json$::jsonb, 'B',
    'वे गोधूलि भाग-1 में "सूखी नदी का पुल" के रचनाकार हैं।', 'He wrote "Sookhi Nadi ka Pul" in Godhuli Part-1.',
    '"नया गाँवनामा" और "मखान पोखर" रामधारी सिंह दिवाकर की चर्चित कृतियाँ हैं।', 'Both collections are celebrated works by Ramdhari Singh Diwakar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'Exam Pool: मातृभाषा उपमा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"शिक्षा में हेरफेर" में टैगोर ने बालक के मानसिक पोषण के लिए मातृभाषा की तुलना किससे की है?',
    'In "Shiksha mein Herpher," to what does Tagore compare the mother tongue for a child’s mental nourishment?',
    $json$[{"key":"A","text_hi":"सोने की खान से","text_en":"A gold mine"},{"key":"B","text_hi":"अग्नि की लपट से","text_en":"A flame of fire"},{"key":"C","text_hi":"माँ के दूध से","text_en":"Mother’s milk"},{"key":"D","text_hi":"समुद्र की लहर से","text_en":"An ocean wave"}]$json$::jsonb, 'C',
    'यह शिशु का सबसे स्वाभाविक और प्रारंभिक जीवन-आहार है।', 'It is an infant’s most natural first nourishment.',
    'टैगोर के अनुसार मातृभाषा बालक के मानसिक विकास के लिए माँ के दूध के समान स्वाभाविक है।', 'Tagore famously compares mother tongue to mother’s milk for natural mental growth.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'Exam Pool: सूखी नदी का पुल प्रतीकार्थ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'कहानी "सूखी नदी का पुल" में "सूखी नदी" मुख्यतः किस सामाजिक परिवर्तन का प्रतीक है?',
    'In "Sookhi Nadi ka Pul," what social transformation does the "dry river" primarily symbolize?',
    $json$[{"key":"A","text_hi":"केवल मौसम के बदलाव का","text_en":"Only seasonal rainfall drop"},{"key":"B","text_hi":"प्राचीन व्यापार मार्ग का","text_en":"An ancient trade route"},{"key":"C","text_hi":"नदी में मछलियों की कमी का","text_en":"Decline in river fish"},{"key":"D","text_hi":"बदलते ग्रामीण समाज में पारंपरिक आत्मीयता व रिश्तों की सूखती संवेदना का","text_en":"Drying up of traditional warmth and emotional closeness in changing villages"}]$json$::jsonb, 'D',
    'भौतिक विकास के बीच मानवीय संबंधों की नमी कम होने का भाव देखें।', 'Look for the emotional metaphor of fading rural warmth despite physical change.',
    '"सूखी नदी" बदलते ग्रामीण-शहरी परिवेश में सूखती मानवीय आत्मीयता और पुराने रिश्तों की दूरी का प्रतीक है।', 'The dry river symbolizes the gradual drying up of traditional rural kinship and warmth.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'गुरुदेव रवीन्द्रनाथ टैगोर ने केवल विदेशी भाषा में रटंत शिक्षा को हानिकारक क्यों माना है?',
    'Why did Gurudev Rabindranath Tagore consider rote schooling in a foreign language harmful?',
    NULL, NULL,
    'भाषा के बोझ से समझ-आनंद की कमी और मौलिक कल्पनाशक्ति के कुंठित होने का उल्लेख करें।', 'Mention loss of comprehension/joy and stifling of original imagination.',
    NULL, NULL,
    'रवीन्द्रनाथ टैगोर के निबंध *शिक्षा में हेरफेर* के अनुसार बचपन में विदेशी भाषा में रटंत शिक्षा दो कारणों से हानिकारक है:
1. **भाव और आनंद का लोप:** अपरिचित विदेशी भाषा के व्याकरण व कठिन शब्दों से जूझते हुए बालक विषय के वास्तविक अर्थ और आनंद से वंचित रह जाता है।
2. **मौलिक चिंतन का ह्रास:** केवल तोते की तरह रटकर परीक्षा पास करने से बालक की स्वतंत्र कल्पनाशक्ति, जिज्ञासा और आत्मविश्वास कुंठित हो जाता है।', 'In *Shiksha mein Herpher*, Rabindranath Tagore highlights two harms of rote schooling in an alien language:
1. **Loss of Joy & Meaning:** Struggling with unfamiliar syntax cuts the child off from deep comprehension and the joy of discovery.
2. **Stifled Creativity:** Parrot-like memorization to pass exams stunts independent reasoning, imagination, and self-confidence.',
    $json$[{"cue_hi":"अपरिचित भाषा का बोझ -> भाव व आनंद की हानि","cue_en":"Alien language burden -> loss of joy & comprehension"},{"cue_hi":"तोता-रटंत -> मौलिक चिंतन व कल्पनाशक्ति कुंठित","cue_en":"Rote learning -> stunts creativity & confidence"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"विदेशी भाषा के बोझ से विषय के आनंद व समझ में बाधा का उल्लेख","criterion_en":"Stating how foreign syntax blocks comprehension and joy"},{"step_no":2,"marks":1,"criterion_hi":"रटंत प्रणाली से मौलिक कल्पनाशक्ति के कुंठित होने की व्याख्या","criterion_en":"Explaining how rote study suppresses original imagination"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0006-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch6', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'रवीन्द्रनाथ टैगोर के निबंध "शिक्षा में हेरफेर" के आधार पर आदर्श शिक्षा-प्रणाली और मातृभाषा के महत्व पर विस्तार से प्रकाश डालें।',
    'Based on Rabindranath Tagore’s "Shiksha mein Herpher," discuss in detail his vision of an ideal education system and the vital role of the mother tongue.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: मातृभाषा = माँ का दूध, रटंत का विरोध, प्रकृति-आनंद व शांतिनिकेतन आदर्श, तथा संतुलित विश्व-दृष्टि।', 'Structure in four points: Mother tongue as mother’s milk, Critique of rote learning, Nature & Shantiniketan ideal, Balanced global outlook.',
    NULL, NULL,
    'नोबेल पुरस्कार विजेता गुरुदेव **रवीन्द्रनाथ टैगोर** का निबंध *शिक्षा में हेरफेर* भारतीय शिक्षाशास्त्र का अमर दस्तावेज़ है:
1. **मातृभाषा — माँ के दूध के समान:** टैगोर स्पष्ट करते हैं कि बालक जिस भाषा में सोचता, स्वप्न देखता और महसूस करता है, वही **मातृभाषा** उसके मानसिक पोषण का सर्वोत्तम माध्यम है। मातृभाषा में कठिन विचार भी सहज और स्पष्ट हो जाते हैं।
2. **औपनिवेशिक रटंत प्रणाली की आलोचना:** विदेशी भाषा (अंग्रेजी) के माध्यम से प्रारंभिक शिक्षा देने से छात्र बिना समझे रटने को विवश होते हैं, जिससे उनकी सृजनशीलता और आत्मविश्वास नष्ट हो जाता है।
3. **आनंद, कला और प्रकृति का संगम:** टैगोर के अनुसार शिक्षा चारदीवारी की कैद नहीं, बल्कि उत्सव है। इसी आदर्श को उन्होंने **शांतिनिकेतन** में खुले आकाश, वृक्षों, संगीत, कला और भय-मुक्त संवाद के रूप में साकार किया।
4. **संतुलित विश्व-दृष्टि:** टैगोर अंग्रेजी या विश्व-ज्ञान के विरोधी नहीं हैं; वे चाहते हैं कि पहले मातृभाषा की मजबूत जड़ बने और फिर छात्र आत्मविश्वास के साथ विश्व की अन्य भाषाएँ व विज्ञान सीखें।', 'Nobel laureate **Rabindranath Tagore’s** *Shiksha mein Herpher* offers a timeless blueprint for meaningful education:
1. **Mother Tongue as Mother’s Milk:** The language in which a child dreams and feels is the most natural nourishment for intellect, making even complex concepts clear and vivid.
2. **Critique of Colonial Rote Schooling:** Imposing an alien tongue in early years traps learners in mechanical memorization, draining originality and self-confidence.
3. **Joy, Arts & Nature (Shantiniketan):** Education must never feel like a prison; Tagore embodied joyful open-air learning through music, art, and nature at **Shantiniketan**.
4. **Rooted Global Vision:** Tagore does not oppose learning English as a global skill — he insists on strong mother-tongue roots first so students engage the wider world with confidence.',
    $json$[{"cue_hi":"मातृभाषा = माँ का दूध (सहज समझ व संवेदना)","cue_en":"Mother tongue = mother’s milk"},{"cue_hi":"विदेशी माध्यम की तोता-रटंत प्रणाली का विरोध","cue_en":"Critique of alien-tongue rote study"},{"cue_hi":"शांतिनिकेतन: प्रकृति, कला, संगीत व भय-मुक्त आनंद","cue_en":"Shantiniketan: nature, arts & joyful learning"},{"cue_hi":"मातृभाषा की जड़ + विश्व-ज्ञान का संतुलित स्वागत","cue_en":"Local roots paired with open global outlook"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"मातृभाषा के महत्व व माँ के दूध की उपमा का सटीक विवरण","criterion_en":"Explaining mother tongue importance and analogy"},{"step_no":2,"marks":1.5,"criterion_hi":"रटंत शिक्षा के दुष्परिणामों का तर्कसंगत विश्लेषण","criterion_en":"Analyzing the harms of rote foreign-medium study"},{"step_no":3,"marks":1,"criterion_hi":"प्रकृति, कला व शांतिनिकेतन के आदर्श का उल्लेख","criterion_en":"Referencing nature, arts, and Shantiniketan"},{"step_no":4,"marks":1,"criterion_hi":"संतुलित विश्व-दृष्टि व समकालीन प्रासंगिकता का निष्कर्ष","criterion_en":"Concluding with balanced global relevance"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-9-MIL-HI-CH7 — Kavya 1: Raidas, Manjhan (Kadbak), Guru Gobind Singh & Palak Panwade (Hariaudh)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड 1 (रैदास, मँझन, गुरु गोविन्द सिंह, हरिऔध)",
  "title_en": "30-Second Mindmap: Poetry Unit 1 (Raidas, Manjhan, Guru Gobind Singh, Hariaudh)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-7-root",
    "label_hi": "काव्य खण्ड 1 (कविता 1–4)",
    "label_en": "Poetry Unit 1 (Poems 1–4)",
    "subtitle_hi": "भक्ति, सूफी प्रेम, समता एवं प्रातःकालीन सौंदर्य",
    "subtitle_en": "Devotion, Sufi Love, Equality & Dawn Beauty"
  },
  "branches": [
    {
      "id": "hin9-7-b1",
      "label_hi": "1. संत रैदास (रैदास के पद)",
      "label_en": "1. Sant Raidas (Devotional Hymns)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-7-b1a",
          "label_hi": "निर्गुण संत काव्य · \"प्रभु जी तुम चंदन हम पानी\" · दास्य भक्ति",
          "label_en": "Nirgun saint poetry · \"You are sandalwood, I am water\""
        },
        {
          "id": "hin9-7-b1b",
          "label_hi": "दूसरा पद: \"गरीब निवाजु\" — नामदेव, कबीर, तिलोचन, सधना, सैनु का उद्धार",
          "label_en": "Second hymn: God uplifts humble devotees like Namdev & Kabir"
        }
      ]
    },
    {
      "id": "hin9-7-b2",
      "label_hi": "2. मँझन (कड़बक — मधुमालती)",
      "label_en": "2. Manjhan (Kadbak — Madhumalati)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-7-b2a",
          "label_hi": "16वीं सदी के सूफी प्रेमाख्यानक कवि · ग्रंथ: मधुमालती (1545 ई.) · अवधी",
          "label_en": "16th-c. Sufi poet · Epic: Madhumalati (1545) · Awadhi"
        },
        {
          "id": "hin9-7-b2b",
          "label_hi": "कड़बक (दोहा-चौपाई) · \"प्रेम अमोलिक नग संसारा\" — प्रेम ही ईश्वर-मार्ग",
          "label_en": "Kadbak (couplet-quatrain) · Love is the priceless gem of creation"
        }
      ]
    },
    {
      "id": "hin9-7-b3",
      "label_hi": "3. गुरु गोविन्द सिंह जी के पद",
      "label_en": "3. Hymns of Guru Gobind Singh",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-7-b3a",
          "label_hi": "जन्म: 22 दिसंबर 1666, पटना साहिब (बिहार) · सिखों के 10वें गुरु · खालसा पंथ (1699)",
          "label_en": "Born: 22 Dec 1666, Patna Sahib (Bihar) · 10th Sikh Guru · Khalsa (1699)"
        },
        {
          "id": "hin9-7-b3b",
          "label_hi": "संदेश: मानव-समता, त्याग, साहस और निर्गुण ईश्वर के प्रति अटूट समर्पण",
          "label_en": "Message: Human unity, sacrifice, courage & steadfast devotion"
        }
      ]
    },
    {
      "id": "hin9-7-b4",
      "label_hi": "4. हरिऔध (पलक पाँवड़े)",
      "label_en": "4. Hariaudh (Palak Panwade)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-7-b4a",
          "label_hi": "अयोध्यासिंह उपाध्याय हरिऔध (1865–1947) · खड़ी बोली का प्रथम महाकाव्य: प्रियप्रवास",
          "label_en": "Ayodhyasingh Upadhyay Hariaudh · First Khari Boli epic: Priyapravas"
        },
        {
          "id": "hin9-7-b4b",
          "label_hi": "प्रातःकाल सूर्य के स्वागत में प्रकृति द्वारा बिछाए सुनहरे पलक-पाँवड़े",
          "label_en": "Nature laying golden carpets of welcome for the rising morning sun"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-7-sec1",
    "order": 1,
    "heading_hi": "1. रैदास के पद — अनन्य दास्य भक्ति और समता का अमर स्वर",
    "heading_en": "1. Raidas ke Pad — Unwavering Devotion & Spirit of Equality",
    "analogy_hi": "जब चंदन की लकड़ी को पानी के साथ घिसा जाता है, तो साधारण पानी भी सुगंध से भर उठता है! संत रैदास ठीक यही सरल उदाहरण देकर बताते हैं कि ईश्वर (चंदन) के सान्निध्य से साधारण भक्त (पानी) का संपूर्ण जीवन पावन हो जाता है।",
    "analogy_en": "When sandalwood is ground with plain water, every drop fills with fragrance! Sant Raidas uses this vivid everyday image to show how nearness to the Divine transforms a humble devotee.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "संत रैदास के प्रथम पद की सात अद्भुत उपमाएँ (ईश्वर बनाम भक्त)",
      "title_en": "Seven Famous Devotional Metaphors in Raidas’s First Hymn",
      "headers_hi": [
        "ईश्वर (प्रभु जी)",
        "भक्त (हम)",
        "गूढ़ आध्यात्मिक भावार्थ"
      ],
      "headers_en": [
        "The Divine (Prabhu)",
        "The Devotee (Hum)",
        "Spiritual Meaning"
      ],
      "rows": [
        {
          "cells_hi": [
            "चंदन",
            "पानी",
            "ईश्वर की संगति से भक्त के अंग-अंग में सुगंध (सद्गुण) समा जाती है।"
          ],
          "cells_en": [
            "Sandalwood",
            "Water",
            "Divine grace infuses fragrance and virtue into the devotee."
          ]
        },
        {
          "cells_hi": [
            "घन-बन (बादल)",
            "मोरा (मोर)",
            "जैसे मोर बादल देख नाच उठता है, वैसे भक्त प्रभु-स्मरण से आनंदित होता है।"
          ],
          "cells_en": [
            "Rain Cloud",
            "Peacock",
            "The devotee dances with joy at the sight of Divine grace."
          ]
        },
        {
          "cells_hi": [
            "चंदा",
            "चकोरा",
            "भक्त एकटक बिना पलक झपकाए ईश्वर की ओर निहारता रहता है।"
          ],
          "cells_en": [
            "Moon",
            "Chakor Bird",
            "Steadfast, single-minded gaze fixed upon the Divine."
          ]
        },
        {
          "cells_hi": [
            "दीपक",
            "बाती",
            "ईश्वर की ज्योति में भक्त का जीवन दिन-रात भक्ति-प्रकाश से जलता है।"
          ],
          "cells_en": [
            "Lamp",
            "Wick",
            "The devotee’s life burns steadily day and night with devotion."
          ]
        },
        {
          "cells_hi": [
            "मोती",
            "धागा",
            "दोनों का मेल उतना ही स्वाभाविक व अभिन्न है जैसे सोने में सुहागा।"
          ],
          "cells_en": [
            "Pearl",
            "Thread",
            "Seamless union, pure as gold refined with borax (Suhaga)."
          ]
        },
        {
          "cells_hi": [
            "स्वामी",
            "दासा (दास)",
            "अहंकार त्यागकर रैदास स्वयं को प्रभु का विनम्र सेवक मानते हैं।"
          ],
          "cells_en": [
            "Master",
            "Servant",
            "Raidas surrenders ego in pure, humble devotion (Dasya Bhakti)."
          ]
        }
      ]
    },
    "concept_md_hi": "### कवि-परिचय: संत रैदास (रविदास)\n- **काल:** 1388–1518 ई. (काशी, उत्तर प्रदेश); भक्तिकाल की **निर्गुण संत काव्यधारा** के शिरोमणि। मीराबाई इन्हें अपना गुरु मानती थीं। इनके 40 पद सिखों के पवित्र ग्रंथ **गुरु ग्रंथ साहिब** में संकलित हैं।\n\n### मूल पद एवं सरल भावार्थ\n- **प्रथम पद:** *\"अब कैसे छूटै राम नाम रट लागी / प्रभु जी तुम चंदन हम पानी, जाकी अंग-अंग बास समानी...\"*\n  - **भावार्थ:** रैदास कहते हैं कि मुझे राम-नाम की ऐसी अटल लगन लग गई है जो अब छूट नहीं सकती। प्रभु चंदन हैं तो मैं पानी; प्रभु बादल हैं तो मैं मोर; प्रभु दीपक हैं तो मैं बाती; प्रभु स्वामी हैं तो मैं उनका विनम्र दास हूँ।\n- **द्वितीय पद:** *\"ऐसी लाल तुझ बिनु कउनु करै / गरीब निवाजु गुसईआ मेरा माथै छत्रु धरै...\"*\n  - **भावार्थ:** हे प्रभु! आपके अतिरिक्त दीन-दुखियों पर इतनी कृपा कौन कर सकता है? आप **गरीब निवाजु** हैं — जिन्होंने नीच कहे जाने वाले भक्तों (नामदेव, कबीर, तिलोचन, सधना, सैनु) को भी ऊँचा सम्मान दिया और अपने भक्तों के सिर पर छत्र रखा।",
    "concept_md_en": "### Poet Profile: Sant Raidas\n- **Era:** 1388–1518 CE (Kashi); pioneer of Nirgun Bhakti whose 40 hymns appear in the **Guru Granth Sahib**.\n\n### Essence of Both Hymns\n- **Hymn 1:** Celebrates inseparable devotion through sandalwood-water, cloud-peacock, moon-chakor, lamp-wick, pearl-thread, and master-servant metaphors.\n- **Hymn 2:** Praises God as **Garib-Niwaz** (Protector of the Poor) who destroys caste pride and uplifts humble saints like Namdev, Kabir, Trilochan, Sadhna, and Sain.",
    "exam_tip_hi": "BSEB OMR में बार-बार आता है: **रैदास ने प्रभु को \"गरीब निवाजु\" (दीन-दुखियों पर दया करने वाला) कहा है** और **सोने में सुहागा** मिलन की उपमा दी है।",
    "exam_tip_en": "Key OMR cues: Raidas calls God **Garib-Niwaz** and uses the **chandan-pani** and **sone mein suhaga** similes.",
    "glossary_terms": [
      {
        "term_hi": "गरीब निवाजु",
        "term_en": "Protector of the Humble",
        "pronunciation_hi": "ग-रीब नि-वा-जु",
        "definition_hi": "दीन-दुखियों व उपेक्षित जनों पर कृपा करने वाला ईश्वर।",
        "definition_en": "The Merciful Lord who uplifts the poor and marginalized."
      },
      {
        "term_hi": "बास समानी",
        "term_en": "Filled with Fragrance",
        "pronunciation_hi": "बास स-मा-नी",
        "definition_hi": "रोम-रोम में चंदन की सुगंध बस जाना।",
        "definition_en": "Permeated thoroughly with sandalwood fragrance."
      }
    ],
    "quick_check": {
      "q_hi": "संत रैदास के दूसरे पद में ईश्वर को किस विशेष नाम से पुकारा गया है?",
      "q_en": "By which special title is God addressed in Sant Raidas’s second hymn?",
      "answer_hi": "**गरीब निवाजु** (दीन-दुखियों पर दया करने वाला) और **गुसईआ** (स्वामी)।",
      "answer_en": "**Garib-Niwaz** (Protector of the Poor)."
    }
  },
  {
    "id": "hin9-7-sec2",
    "order": 2,
    "heading_hi": "2. मँझन के कड़बक (मधुमालती) एवं गुरु गोविन्द सिंह जी के पद",
    "heading_en": "2. Manjhan’s Kadbak (Madhumalati) & Guru Gobind Singh’s Hymns",
    "analogy_hi": "बिहार की राजधानी **पटना साहिब (तख्त श्री हरिमंदिर जी)** में आज भी हर दिन लाखों श्रद्धालु मत्था टेकते हैं — यहीं 22 दिसंबर 1666 को महान संत-सिपाही व कवि **गुरु गोविन्द सिंह जी** का जन्म हुआ था! उनके पद और सूफी कवि **मँझन** के प्रेम-कड़बक भारतीय संस्कृति की गंगा-जमुनी आत्मा हैं।",
    "analogy_en": "At **Patna Sahib** in Bihar, millions pay homage at the birthplace of saint-warrior poet **Guru Gobind Singh** (born 22 Dec 1666)! Together with Sufi poet **Manjhan’s** Kadbak on love, they embody India’s spiritual harmony.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "मँझन (सूफी प्रेम) एवं गुरु गोविन्द सिंह (मानव-समता) का आध्यात्मिक संदेश",
      "title_en": "Spiritual Vision of Manjhan (Sufi Love) & Guru Gobind Singh (Equality)",
      "direction": "LR",
      "steps": [
        {
          "id": "mg1",
          "label_hi": "1. मँझन — मधुमालती (1545)",
          "label_en": "1. Manjhan — Madhumalati",
          "detail_hi": "अवधी भाषा में दोहा-चौपाई छंद (कड़बक); प्रेम को सृष्टि का अमूल्य रत्न बताया",
          "detail_en": "Awadhi Kadbak verse celebrating love as creation’s priceless jewel",
          "accent": "indigo"
        },
        {
          "id": "mg2",
          "label_hi": "2. प्रेम का अमर स्वरूप",
          "label_en": "2. Immortal Power of Love",
          "detail_hi": "धन-वैभव नश्वर है; केवल निःस्वार्थ प्रेम ही मनुष्य को ईश्वर से जोड़ता है",
          "detail_en": "Wealth perishes; selfless love unites humanity with the Divine",
          "accent": "amber"
        },
        {
          "id": "mg3",
          "label_hi": "3. गुरु गोविन्द सिंह (पटना साहिब)",
          "label_en": "3. Guru Gobind Singh (Patna)",
          "detail_hi": "सिखों के 10वें गुरु; 1699 में खालसा पंथ स्थापना; ब्रज-पंजाबी-हिंदी कवि",
          "detail_en": "10th Sikh Guru; founded Khalsa (1699); poet of courage & devotion",
          "accent": "emerald"
        },
        {
          "id": "mg4",
          "label_hi": "4. मानव-समता व त्याग",
          "label_en": "4. Universal Brotherhood",
          "detail_hi": "जात-पात से ऊपर उठकर निर्गुण ईश्वर की भक्ति और सत्य हेतु निर्भीक त्याग",
          "detail_en": "Rising above caste into fearless devotion, truth & equality",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "mg1",
          "to": "mg2",
          "label_hi": "प्रेम-दर्शन",
          "label_en": "Sufi ethos"
        },
        {
          "from": "mg2",
          "to": "mg3",
          "label_hi": "भक्ति-परंपरा",
          "label_en": "Bhakti bridge"
        },
        {
          "from": "mg3",
          "to": "mg4",
          "label_hi": "विश्व-समता",
          "label_en": "Human unity"
        }
      ]
    },
    "concept_md_hi": "### कवि-परिचय: मँझन (कड़बक)\n- **परिचय:** 16वीं सदी के प्रसिद्ध **सूफी प्रेमाख्यानक (प्रेममार्गी)** कवि। उनकी एकमात्र अमर कृति **मधुमालती (1545 ई.)** है, जिसकी भाषा **अवधी** और छंद-शैली **कड़बक** (कुछ चौपाइयों के बाद एक दोहा) है।\n- **कड़बक का भावार्थ:** मँझन कहते हैं कि **प्रेम संसार का सबसे अमूल्य रत्न** है। जिस हृदय में सच्चा प्रेम जागृत हो जाता है, वह मृत्यु के भय से मुक्त होकर अमर हो जाता है। सृष्टि की रचना ही प्रेम-ज्योति से हुई है।\n\n### कवि-परिचय: गुरु गोविन्द सिंह जी\n- **जन्म:** **22 दिसंबर 1666 ई., पटना साहिब (बिहार)**। पिता: गुरु तेग बहादुर; माता: गुजरी देवी। सन् **1699 ई.** में आनंदपुर साहिब में **खालसा पंथ** की स्थापना की।\n- **पदों का भावार्थ:** गुरु गोविन्द सिंह जी के पद **त्याग, भक्ति, साहस और मानव-एकता** के अमर गीत हैं। वे कहते हैं कि ईश्वर किसी बाहरी आडंबर, पत्थर या मठ में नहीं, बल्कि सच्चे प्रेम और निर्मल हृदय में बसता है। समस्त मानव-जाति एक ही ईश्वर की संतान है (*मानस की जात सबै एकै पहचानबो*)।",
    "concept_md_en": "### Poet 2: Manjhan (*Kadbak* from *Madhumalati*, 1545)\n- Leading 16th-century Sufi poet writing in **Awadhi** using the **Kadbak** pattern (quatrains followed by a couplet). His verses proclaim **selfless love** as the priceless jewel sustaining the cosmos and leading the soul to God.\n\n### Poet 3: Guru Gobind Singh Ji (Patna Sahib, 1666)\n- Born in **Patna Sahib, Bihar** on 22 December 1666; 10th Sikh Guru and founder of the **Khalsa Panth (1699)**. His hymns reject empty ritualism, celebrate **courageous sacrifice**, and proclaim the **oneness of all humanity**.",
    "exam_tip_hi": "याद रखें: **कड़बक** = चौपाइयों के बाद दोहा (मँझन की *मधुमालती*, भाषा: **अवधी**), और **गुरु गोविन्द सिंह का जन्म = पटना साहिब, बिहार (1666)**।",
    "exam_tip_en": "Lock in: **Kadbak** = Awadhi verse from Manjhan’s **Madhumalati**; **Guru Gobind Singh** = born in **Patna Sahib, Bihar (1666)**.",
    "glossary_terms": [
      {
        "term_hi": "कड़बक",
        "term_en": "Kadbak Verse Form",
        "pronunciation_hi": "क-ड़-बक",
        "definition_hi": "अवधी प्रेमाख्यानक काव्यों में प्रयुक्त शैली जिसमें पाँच या सात चौपाइयों के बाद एक दोहा आता है।",
        "definition_en": "Traditional Awadhi poetic stanza combining quatrains (Chaupai) with a closing couplet (Doha)."
      },
      {
        "term_hi": "खालसा पंथ",
        "term_en": "Khalsa Order",
        "pronunciation_hi": "खाल-सा पंथ",
        "definition_hi": "गुरु गोविन्द सिंह द्वारा 1699 ई. में सत्य, समता और धर्म-रक्षा हेतु स्थापित शुद्ध संत-सिपाही समुदाय।",
        "definition_en": "Spiritual order founded by Guru Gobind Singh in 1699 dedicated to truth, justice, and equality."
      }
    ],
    "quick_check": {
      "q_hi": "सूफी कवि मँझन के प्रसिद्ध अवधी महाकाव्य का क्या नाम है?",
      "q_en": "What is the name of Sufi poet Manjhan’s famous Awadhi epic?",
      "answer_hi": "**मधुमालती** (1545 ई.)।",
      "answer_en": "**Madhumalati** (1545 CE)."
    }
  },
  {
    "id": "hin9-7-sec3",
    "order": 3,
    "heading_hi": "3. पलक पाँवड़े — अयोध्यासिंह उपाध्याय हरिऔध का उषाकालीन प्रकृति-चित्रण",
    "heading_en": "3. Palak Panwade — Hariaudh’s Radiant Portrait of Dawn",
    "analogy_hi": "गाँव में जब भोर के समय पूरब का आकाश सिंदूरी-सुनहरा हो उठता है, ओस की बूँदें मोती की तरह चमकती हैं और चिड़ियाँ चहचहाने लगती हैं — तो लगता है मानो पूरी धरती सूर्य देवता के स्वागत में अपनी आँखें बिछाकर (**पलक पाँवड़े**) बैठी है! हरिऔध जी की कविता यही स्वर्णिम दृश्य सजाती है।",
    "analogy_en": "At dawn in a Bihar village, when the eastern sky glows crimson-gold, dew sparkles like pearls, and birds chirp in chorus, nature seems to roll out a royal carpet of welcome (**Palak Panwade**) for the rising sun!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "\"पलक पाँवड़े\" कविता का प्रातःकालीन प्राकृतिक सौंदर्य-चित्र",
      "title_en": "Visual Imagery of Dawn in Hariaudh’s \"Palak Panwade\"",
      "caption_hi": "अंधकार का अंत, सुनहरी किरणें, ओस के मोती और पक्षियों का स्वागत-गान = नवजागरण का संदेश",
      "caption_en": "End of darkness, golden rays, dewdrop pearls, and birdsong — message of renewal",
      "viewBox": "0 0 640 240",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 16,
          "width": 600,
          "height": 145,
          "rx": 12,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 132,
          "r": 44,
          "fill": "#F59E0B",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 320,
          "y1": 68,
          "x2": 320,
          "y2": 36,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 268,
          "y1": 96,
          "x2": 238,
          "y2": 72,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 372,
          "y1": 96,
          "x2": 402,
          "y2": 72,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 256,
          "y1": 132,
          "x2": 220,
          "y2": 132,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "line",
          "x1": 384,
          "y1": 132,
          "x2": 420,
          "y2": 132,
          "stroke": "#D97706",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 138,
          "text_hi": "उदित सूर्य",
          "text_en": "Rising Sun",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 118,
          "y": 56,
          "text_hi": "सिंदूरी-स्वर्णिम आकाश",
          "text_en": "Crimson-Gold Sky",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 522,
          "y": 56,
          "text_hi": "पक्षियों का मधुर कलरव",
          "text_en": "Chorus of Birds",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 20,
          "y": 165,
          "width": 600,
          "height": 55,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 190,
          "text_hi": "हरी दूब पर चमकती ओस-बूँदें और खिलते फूल = प्रकृति ने बिछाए \"पलक पाँवड़े\"",
          "text_en": "Dew-kissed grass & blooming flowers = Nature spreading \"Palak Panwade\"",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 210,
          "text_hi": "प्रतीक: आलस्य व अंधकार त्यागकर कर्म, आशा और नवजागरण का स्वागत",
          "text_en": "Symbol: Casting off inertia to welcome hope, action & renewal",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### कवि-परिचय: अयोध्यासिंह उपाध्याय हरिऔध\n- **जन्म:** 15 अप्रैल 1865 ई., निजामाबाद (आजमगढ़, उ.प्र.)। **निधन:** 1947 ई.।\n- **साहित्यिक गौरव:** द्विवेदी युग के प्रमुख कवि। उनका महाकाव्य **प्रियप्रवास (1914)** **खड़ी बोली हिंदी का प्रथम महाकाव्य** माना जाता है। अन्य कृतियाँ: *वैदेही वनवास*, *चोखे चौपदे*, *चुभते चौपदे*, *रसकलस*।\n\n### \"पलक पाँवड़े\" कविता का भावार्थ व संदेश\n- **मुहावरे का अर्थ:** \"पलक पाँवड़े बिछाना\" का अर्थ है — **अत्यंत श्रद्धा, प्रेम और उत्साह से स्वागत करना**।\n- **प्रकृति का भव्य स्वागत:** प्रातःकाल सूर्य के आगमन पर रात्रि का अंधकार विदा हो जाता है। पूर्व दिशा में लालिमा व सुनहरी आभा फैल जाती है, कलियाँ मुस्कुरा उठती हैं, पेड़ों पर पक्षी मंगलगान करने लगते हैं और धरती पर बिछी ओस की बूँदें सूर्य के स्वागत में रत्नजटित पाँवड़े जैसी लगती हैं।\n- **नवजागरण का आह्वान:** कवि प्रकृति के माध्यम से मनुष्य को संदेश देते हैं कि आलस्य की रात छोड़कर नई आशा, प्रकाश और कर्मशीलता का स्वागत करो।",
    "concept_md_en": "### Poet Profile: Ayodhyasingh Upadhyay \"Hariaudh\"\n- **Era:** 1865–1947 (Azamgarh, UP); towering Dwivedi-era poet who authored **Priyapravas**, the **first epic in Khari Boli Hindi**.\n\n### Essence of \"Palak Panwade\"\n- **Idiom Meaning:** Spreading *Palak Panwade* means offering the **warmest, most reverent welcome**.\n- **Dawn Imagery & Call to Action:** As dawn dispels night, crimson skies, glistening dewdrops, blooming buds, and birdsong roll out a golden welcome mat for the sun — inspiring humanity to shed sloth and embrace fresh hope and action.",
    "exam_tip_hi": "हरिऔध जी का सबसे अधिक पूछा जाने वाला OMR तथ्य: **खड़ी बोली हिंदी का प्रथम महाकाव्य = प्रियप्रवास** (अयोध्यासिंह उपाध्याय हरिऔध)।",
    "exam_tip_en": "Top OMR fact: **Priyapravas** by Hariaudh is the **first epic in Khari Boli Hindi**.",
    "glossary_terms": [
      {
        "term_hi": "पलक पाँवड़े बिछाना",
        "term_en": "To Roll Out the Red Carpet / Welcome Warmly",
        "pronunciation_hi": "प-लक पाँ-व-ड़े बि-छा-ना",
        "definition_hi": "अत्यंत आदर, प्रेम और प्रतीक्षा के साथ किसी का स्वागत करना।",
        "definition_en": "To welcome someone with deep love, honour, and eagerness."
      },
      {
        "term_hi": "खड़ी बोली",
        "term_en": "Standard Modern Hindi (Khari Boli)",
        "pronunciation_hi": "ख-ड़ी बो-ली",
        "definition_hi": "आधुनिक मानक हिंदी का काव्य व गद्य रूप जिसमें हरिऔध ने प्रियप्रवास लिखा।",
        "definition_en": "Standard modern Hindi poetic idiom pioneered in Priyapravas."
      }
    ],
    "quick_check": {
      "q_hi": "खड़ी बोली हिंदी का प्रथम महाकाव्य कौन-सा है और उसके रचयिता कौन हैं?",
      "q_en": "Which is the first epic in Khari Boli Hindi and who wrote it?",
      "answer_hi": "**प्रियप्रवास** — रचयिता: **अयोध्यासिंह उपाध्याय हरिऔध**।",
      "answer_en": "**Priyapravas** — authored by **Ayodhyasingh Upadhyay Hariaudh**."
    }
  },
  {
    "id": "hin9-7-sec4",
    "order": 4,
    "heading_hi": "4. काव्य खण्ड 1 (कविता 1–4) का तुलनात्मक काल-परिचय एवं भाषा-शैली",
    "heading_en": "4. Comparative Literary Map of Poems 1–4",
    "analogy_hi": "ये चारों कविताएँ आपको हिंदी कविता के **पाँच सौ वर्षों की यात्रा** कराती हैं — 15वीं सदी के संत रैदास से लेकर 16वीं सदी के सूफी मँझन, 17वीं सदी के गुरु गोविन्द सिंह और 20वीं सदी के आधुनिक कवि हरिऔध तक!",
    "analogy_en": "These four poems take you across **500 years of Hindi poetry** — from 15th-century Sant Raidas and 16th-century Sufi Manjhan to 17th-century Guru Gobind Singh and 20th-century modern poet Hariaudh!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 काव्य खण्ड (कविता 1–4) — कवि, धारा, भाषा व केंद्रीय भाव",
      "title_en": "Godhuli Part-1 Poetry (Poems 1–4) — Poet, Stream, Language & Core Theme",
      "headers_hi": [
        "पाठ व शीर्षक",
        "कवि",
        "काव्यधारा व भाषा",
        "केंद्रीय भाव"
      ],
      "headers_en": [
        "Poem",
        "Poet",
        "Tradition & Language",
        "Core Theme"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. रैदास के पद",
            "संत रैदास",
            "निर्गुण संत काव्य · ब्रज/सधुक्कड़ी",
            "चंदन-पानी जैसी अनन्य भक्ति व गरीब-निवाजु प्रभु की कृपा"
          ],
          "cells_en": [
            "1. Raidas ke Pad",
            "Sant Raidas",
            "Nirgun Bhakti · Braj/Sadhukkadi",
            "Humble devotion & Divine upliftment of the poor"
          ]
        },
        {
          "cells_hi": [
            "2. कड़बक",
            "मँझन",
            "सूफी प्रेमाख्यानक · अवधी",
            "मधुमालती से संकलित अमूल्य प्रेम-तत्त्व की महिमा"
          ],
          "cells_en": [
            "2. Kadbak",
            "Manjhan",
            "Sufi Premakhyan · Awadhi",
            "Immortal power of selfless love from Madhumalati"
          ]
        },
        {
          "cells_hi": [
            "3. गुरु गोविन्द सिंह के पद",
            "गुरु गोविन्द सिंह",
            "भक्ति-वीर काव्य · ब्रज/पंजाबी-हिंदी",
            "त्याग, साहस, निर्गुण भक्ति व मानव-समता"
          ],
          "cells_en": [
            "3. Guru Gobind Singh",
            "Guru Gobind Singh",
            "Bhakti-Heroic · Braj/Hindi",
            "Courage, sacrifice, devotion & human unity"
          ]
        },
        {
          "cells_hi": [
            "4. पलक पाँवड़े",
            "अयोध्यासिंह उपाध्याय हरिऔध",
            "द्विवेदी युग · खड़ी बोली हिंदी",
            "उषाकालीन सौंदर्य, सूर्य का स्वागत व नवजागरण"
          ],
          "cells_en": [
            "4. Palak Panwade",
            "Hariaudh",
            "Dwivedi Era · Khari Boli",
            "Dawn beauty, nature’s welcome & awakening"
          ]
        }
      ]
    },
    "concept_md_hi": "### काव्य-सौंदर्य के मुख्य तत्व (परीक्षा के लिए विशेष)\n- **रैदास:** उपमा व रूपक अलंकार की सहज बहार (चंदन-पानी, दीपक-बाती, मोती-धागा); गेयता और विनम्रता।\n- **मँझन:** अवधी का माधुर्य, दोहा-चौपाई (कड़बक) छंद और प्रेम की दार्शनिक गहराई।\n- **गुरु गोविन्द सिंह:** ओज और करुणा का अद्भुत संतुलन; पाखंड का खंडन और मानव-एकता का उद्घोष।\n- **हरिऔध:** खड़ी बोली में चित्रमय प्रकृति-वर्णन और मुहावरेदार कोमल पदावली।",
    "concept_md_en": "### Poetic Craft Highlights\n- **Raidas:** Simple, musical metaphors (sandalwood-water, lamp-wick) full of humility.\n- **Manjhan:** Melodious Awadhi Kadbak celebrating spiritual love.\n- **Guru Gobind Singh:** Fearless clarity rejecting ritualism and uniting humanity.\n- **Hariaudh:** Vivid Khari Boli dawn imagery steeped in fresh energy.",
    "exam_tip_hi": "चारों कवियों की भाषाओं का अंतर याद रखें: रैदास = ब्रज/सधुक्कड़ी, मँझन = **अवधी**, गुरु गोविन्द सिंह = ब्रज/पंजाबी-हिंदी, हरिऔध = **खड़ी बोली**।",
    "exam_tip_en": "Keep poetic languages clear: Raidas = Braj/Sadhukkadi, Manjhan = **Awadhi**, Guru Gobind Singh = Braj/Hindi, Hariaudh = **Khari Boli**.",
    "glossary_terms": [
      {
        "term_hi": "निर्गुण भक्ति",
        "term_en": "Formless Devotion",
        "pronunciation_hi": "निर्-गुण भक्-ति",
        "definition_hi": "आकार व भेदभाव से परे निराकार, सर्वव्यापी ईश्वर की आराधना।",
        "definition_en": "Worship of the formless, all-pervading Divine beyond caste or idols."
      },
      {
        "term_hi": "दास्य भक्ति",
        "term_en": "Devotion of Humble Service",
        "pronunciation_hi": "दास्-य भक्-ति",
        "definition_hi": "ईश्वर को स्वामी और स्वयं को विनम्र सेवक मानकर की जाने वाली भक्ति (रैदास, तुलसी)।",
        "definition_en": "Devotion in the spirit of a humble servant to the Divine Master."
      }
    ],
    "quick_check": {
      "q_hi": "सिखों के दसवें गुरु गोविन्द सिंह जी का जन्म बिहार के किस नगर में हुआ था?",
      "q_en": "In which city of Bihar was the tenth Sikh Guru, Guru Gobind Singh Ji, born?",
      "answer_hi": "**पटना साहिब (बिहार)** में 22 दिसंबर 1666 ई. को।",
      "answer_en": "**Patna Sahib (Bihar)** on 22 December 1666."
    }
  },
  {
    "id": "hin9-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Paraphrases",
    "analogy_hi": "इन चारों कविताओं के सभी पाठ्यपुस्तक अभ्यास प्रश्नों और सप्रसंग भावार्थ के सटीक उत्तर नीचे दिए जा रहे हैं।",
    "analogy_en": "Complete textbook exercise answers and poetic paraphrases for Poems 1 to 4.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 काव्य खण्ड (पाठ 1–4) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Poetry (Ch 1–4) — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "कविता व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Poem & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 1 (रैदास) · प्र.1: \"प्रभु जी तुम चंदन हम पानी\" से कवि का क्या आशय है?",
            "जिस प्रकार चंदन के स्पर्श से साधारण जल सुगंधित हो जाता है, उसी प्रकार ईश्वर की भक्ति से भक्त का जीवन पावन व सद्गुणों से भर जाता है।",
            "Just as sandalwood perfumes plain water, Divine grace transforms and purifies the devotee’s whole being."
          ],
          "cells_en": [
            "Poem 1 · Q1: Explain \"Prabhu ji tum chandan hum pani.\"",
            "ईश्वर (चंदन) के सान्निध्य से भक्त (पानी) का जीवन सुगंधित व पावन बन जाता है।",
            "Divine grace (sandalwood) infuses virtue and fragrance into the humble devotee (water)."
          ]
        },
        {
          "cells_hi": [
            "पाठ 1 (रैदास) · प्र.2: रैदास ने प्रभु को \"गरीब निवाजु\" क्यों कहा है?",
            "क्योंकि ईश्वर जाति-कुल का भेद किए बिना दीन-दुखियों और उपेक्षित भक्तों (नामदेव, कबीर, सधना आदि) पर समान कृपा कर उन्हें सम्मान देते हैं।",
            "Because God ignores caste hierarchy and mercifully uplifts poor, humble devotees like Namdev and Kabir."
          ],
          "cells_en": [
            "Poem 1 · Q2: Why does Raidas call God \"Garib-Niwaz\"?",
            "क्योंकि ईश्वर बिना भेदभाव दीन-दुखियों व उपेक्षित भक्तों का उद्धार करते हैं।",
            "Because God mercifully uplifts the poor and humble without caste discrimination."
          ]
        },
        {
          "cells_hi": [
            "पाठ 2 (मँझन) · प्र.1: मँझन ने प्रेम को अमूल्य क्यों कहा है?",
            "संसार के सारे भोग-वैभव नश्वर हैं, किंतु सच्चा निःस्वार्थ प्रेम ही आत्मा को अमरत्व और ईश्वर से मिलन दिलाता है।",
            "Worldly wealth fades, whereas selfless love grants spiritual immortality and union with the Divine."
          ],
          "cells_en": [
            "Poem 2 · Q1: Why does Manjhan call love priceless?",
            "संसार का धन नश्वर है; केवल सच्चा प्रेम ही अमरत्व और ईश्वर-प्राप्ति देता है।",
            "Material wealth perishes; pure love alone grants immortality and union with God."
          ]
        },
        {
          "cells_hi": [
            "पाठ 3 (गुरु गोविन्द सिंह) · प्र.1: गुरु गोविन्द सिंह के पदों का मूल संदेश क्या है?",
            "बाहरी आडंबर त्यागकर सच्चे हृदय से ईश्वर की भक्ति करना, सत्य के लिए निर्भीक रहना तथा समस्त मानव-जाति को एक मानना।",
            "Reject empty rituals, worship with a pure heart, stand fearlessly for truth, and see all humans as one."
          ],
          "cells_en": [
            "Poem 3 · Q1: Core message of Guru Gobind Singh’s hymns?",
            "आडंबर त्यागकर सच्ची भक्ति, निर्भीक त्याग और मानव-समता।",
            "Pure-hearted devotion, fearless sacrifice, and universal human equality."
          ]
        },
        {
          "cells_hi": [
            "पाठ 4 (हरिऔध) · प्र.1: प्रातःकाल प्रकृति सूर्य का स्वागत कैसे करती है?",
            "पूरब में लालिमा फैलती है, कलियाँ खिल उठती हैं, पक्षी मंगलगान करते हैं और ओस-बूँदें मानो सुनहरे पलक-पाँवड़े बिछा देती हैं।",
            "Crimson skies glow, buds bloom, birds sing welcome hymns, and dewdrops shimmer like a golden carpet."
          ],
          "cells_en": [
            "Poem 4 · Q1: How does nature welcome the morning sun?",
            "लालिमा, खिलती कलियाँ, पक्षियों का कलरव और ओस-कणों के सुनहरे पलक-पाँवड़े।",
            "Glowing crimson skies, blooming buds, birdsong, and sparkling dewdrops."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग भावार्थ\n1. **\"प्रभु जी तुम दीपक हम बाती, जाकी जोति बरै दिन राती। प्रभु जी तुम मोती हम धागा, जैसे सोनहिं मिलत सुहागा।\"** (*रैदास के पद*)\n   - **संदर्भ:** गोधूलि भाग-1, काव्य खण्ड पाठ 1 (संत रैदास)।\n   - **भावार्थ:** हे प्रभु! आप दीपक हैं और मैं उसकी बाती हूँ, जिसकी भक्ति-ज्योति दिन-रात जलती रहती है। आप अमूल्य मोती हैं और मैं वह धागा हूँ जिसमें आप पिरोए गए हैं — हमारा मिलन वैसा ही शुद्ध व सुंदर है जैसे सोने में सुहागा मिलने से उसकी चमक और निखर जाती है।\n2. **\"पलक पाँवड़े बिछ रहे, उदित दिवाकर देख।\"** (*पलक पाँवड़े — हरिऔध*)\n   - **भावार्थ:** पूर्व दिशा में सूर्य के उदय होते ही संपूर्ण प्रकृति आलस्य छोड़कर नवजीवन, प्रकाश और आनंद के स्वागत में अपने पलक-पाँवड़े बिछा देती है।",
    "concept_md_en": "### Key Poetic Paraphrases\n1. **Raidas:** *\"You are the lamp and I the wick burning day and night; You are the pearl and I the thread — united like gold refined with borax.\"* Expresses complete egoless union between devotee and God.\n2. **Hariaudh (*Palak Panwade*):** Nature spreads a radiant welcome mat of golden rays, dew, and birdsong as the rising sun awakens the world.",
    "exam_tip_hi": "काव्य भावार्थ लिखते समय कवि का नाम, भाषा (जैसे अवधी/ब्रज/खड़ी बोली) और अलंकार (उपमा/रूपक) का एक वाक्य में उल्लेख करने से 5/5 अंक मिलते हैं।",
    "exam_tip_en": "Mentioning the poet, poetic language, and metaphor/simile in one closing line elevates any 5-mark poetry explanation.",
    "glossary_terms": [
      {
        "term_hi": "सोनहिं मिलत सुहागा",
        "term_en": "Gold Refined with Borax",
        "pronunciation_hi": "सो-न-हिं मि-लत सु-हा-गा",
        "definition_hi": "सुहागा मिलने से सोने की शुद्धता और चमक का और निखर जाना (उत्तम मेल)।",
        "definition_en": "Borax purifying and brightening gold — metaphor for a perfect union."
      },
      {
        "term_hi": "दिवाकर",
        "term_en": "The Sun",
        "pronunciation_hi": "दि-वा-कर",
        "definition_hi": "दिन करने वाला अर्थात् सूर्य।",
        "definition_en": "Maker of day — poetic name for the sun."
      }
    ],
    "quick_check": {
      "q_hi": "रैदास के अनुसार यदि प्रभु मोती हैं, तो भक्त स्वयं को क्या मानता है?",
      "q_en": "According to Raidas, if God is the pearl, what does the devotee call himself?",
      "answer_hi": "**धागा** (जिसमें मोती पिरोया जाता है)।",
      "answer_en": "The **thread** (that strings the pearl)."
    }
  },
  {
    "id": "hin9-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "काव्य खण्ड 1 से प्रतिवर्ष OMR और 2M/5M खंड में सीधे प्रश्न आते हैं। नीचे सर्वाधिक महत्वपूर्ण प्रश्नों का सटीक बैंक दिया गया है।",
    "analogy_en": "High-frequency annual exam question bank covering Poems 1–4.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (काव्य 1–4)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Poems 1–4)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"प्रभु जी तुम चंदन हम पानी\" किनकी अमर पंक्ति है?",
            "संत रैदास की।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who composed \"Prabhu ji tum chandan hum pani\"?",
            "Sant Raidas."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "मँझन की प्रसिद्ध सूफी कृति का नाम क्या है?",
            "मधुमालती (1545 ई., अवधी भाषा)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Name Manjhan’s famous Sufi epic.",
            "Madhumalati (1545, Awadhi)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "गुरु गोविन्द सिंह जी का जन्म कब और कहाँ हुआ?",
            "22 दिसंबर 1666 ई., पटना साहिब (बिहार)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "When and where was Guru Gobind Singh born?",
            "22 December 1666, Patna Sahib (Bihar)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"पलक पाँवड़े\" कविता के कवि कौन हैं?",
            "अयोध्यासिंह उपाध्याय हरिऔध।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who authored the poem \"Palak Panwade\"?",
            "Ayodhyasingh Upadhyay Hariaudh."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "कड़बक शैली क्या होती है?",
            "अवधी प्रेमाख्यानों में पाँच-सात चौपाइयों के बाद एक दोहा रखने की छंद-शैली कड़बक कहलाती है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "What is the Kadbak verse style?",
            "Awadhi poetic form pairing five to seven quatrains with a closing couplet."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "रैदास के पदों की भक्ति-भावना या \"पलक पाँवड़े\" का भावार्थ लिखें।",
            "चंदन-पानी, गरीब-निवाजु व समता / उषाकालीन प्रकृति-सौंदर्य व नवजागरण।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Raidas’s devotion OR Essence of \"Palak Panwade.\"",
            "Chandan-pani & Garib-Niwaz / Dawn beauty & awakening."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *रैदास के पद में \"जाकी अंग-अंग बास समानी\" का क्या तात्पर्य है?*\n   - **मॉडल उत्तर:** जैसे चंदन के साथ घिसने से पानी के प्रत्येक कण में सुगंध समा जाती है, वैसे ही प्रभु के स्मरण व कृपा से भक्त के संपूर्ण व्यक्तित्व में सद्गुण, शांति और भक्ति की सुगंध व्याप्त हो जाती है।\n2. **प्रश्न:** *गुरु गोविन्द सिंह जी का बिहार से क्या ऐतिहासिक संबंध है?*\n   - **मॉडल उत्तर:** सिखों के दसवें गुरु गोविन्द सिंह जी का जन्म 22 दिसंबर 1666 ई. को बिहार की राजधानी **पटना साहिब** में हुआ था, जहाँ आज विश्वप्रसिद्ध तख्त श्री हरिमंदिर जी पटना साहिब स्थित है।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Explain \"Jaki ang-ang baas samani.\"* **Ans:** Just as sandalwood infuses every drop of water with scent, Divine remembrance fills every facet of a devotee’s life with purity and virtue.\n2. **Q:** *What is Guru Gobind Singh Ji’s historic bond with Bihar?* **Ans:** Born on 22 December 1666 in **Patna Sahib, Bihar**, his birthplace stands today as the revered Takht Sri Harmandir Ji Patna Sahib.",
    "exam_tip_hi": "पटना साहिब में जन्मे गुरु गोविन्द सिंह जी (1666) व 1699 (खालसा पंथ) — दोनों वर्ष बिहार बोर्ड के अत्यंत प्रिय प्रश्न हैं।",
    "exam_tip_en": "Remember both landmark years for Guru Gobind Singh Ji: **1666 (Patna Sahib birth)** and **1699 (Khalsa Panth)**.",
    "glossary_terms": [
      {
        "term_hi": "गेयता",
        "term_en": "Musicality / Singability",
        "pronunciation_hi": "गे-य-ता",
        "definition_hi": "काव्य का वह गुण जिसके कारण पद लय व संगीत के साथ गाए जा सकते हैं।",
        "definition_en": "Lyrical quality allowing hymns to be sung melodiously."
      },
      {
        "term_hi": "नवजागरण",
        "term_en": "New Awakening",
        "pronunciation_hi": "न-व-जा-ग-रण",
        "definition_hi": "आलस्य व अज्ञान से निकलकर नई चेतना और प्रकाश की ओर बढ़ना।",
        "definition_en": "Rising from lethargy into fresh awareness and action."
      }
    ],
    "quick_check": {
      "q_hi": "गुरु गोविन्द सिंह जी ने किस वर्ष खालसा पंथ की स्थापना की थी?",
      "q_en": "In which year did Guru Gobind Singh Ji establish the Khalsa Panth?",
      "answer_hi": "**1699 ई.** में (बैसाखी के दिन, आनंदपुर साहिब)।",
      "answer_en": "In **1699 CE** (on Baisakhi, at Anandpur Sahib)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "संत रैदास",
      "fact_hi": "निर्गुण संत कवि · \"प्रभु जी तुम चंदन हम पानी\" · \"गरीब निवाजु\" · 40 पद गुरु ग्रंथ साहिब में संकलित।",
      "fact_en": "Nirgun saint · \"Chandan-Pani\" · \"Garib-Niwaz\" · 40 hymns in Guru Granth Sahib."
    },
    {
      "tag": "मँझन (कड़बक)",
      "fact_hi": "सूफी प्रेमाख्यानक कवि · ग्रंथ: मधुमालती (1545 ई.) · भाषा: अवधी · छंद: कड़बक (चौपाई + दोहा)।",
      "fact_en": "Sufi poet · Epic: Madhumalati (1545) · Language: Awadhi · Form: Kadbak."
    },
    {
      "tag": "गुरु गोविन्द सिंह",
      "fact_hi": "जन्म: 22 दिसंबर 1666, पटना साहिब (बिहार) · सिखों के 10वें गुरु · खालसा पंथ स्थापना: 1699 ई.।",
      "fact_en": "Born: 22 Dec 1666, Patna Sahib (Bihar) · 10th Sikh Guru · Khalsa founded 1699."
    },
    {
      "tag": "हरिऔध",
      "fact_hi": "अयोध्यासिंह उपाध्याय हरिऔध (1865–1947) · कविता: पलक पाँवड़े · खड़ी बोली का प्रथम महाकाव्य: प्रियप्रवास।",
      "fact_en": "Hariaudh (1865–1947) · Poem: Palak Panwade · First Khari Boli epic: Priyapravas."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र मँझन की \"मधुमालती\" को जायसी की \"पद्मावत\" से उलझा देते हैं।",
      "mistake_en": "Confusing Manjhan’s Madhumalati with Jayasi’s Padmavat.",
      "fix_hi": "पद्मावत = मलिक मुहम्मद जायसी; **मधुमालती = मँझन** (कक्षा 9 गोधूलि-1)।",
      "fix_en": "Padmavat = Jayasi; **Madhumalati = Manjhan** (Class 9 Godhuli-1)."
    },
    {
      "mistake_hi": "हरिऔध का पूरा नाम व उपनाम अलग-अलग समझ लेना।",
      "mistake_en": "Treating Ayodhyasingh Upadhyay and Hariaudh as two poets.",
      "fix_hi": "पूरा नाम है: **अयोध्यासिंह उपाध्याय \"हरिऔध\"**।",
      "fix_en": "His complete name is **Ayodhyasingh Upadhyay \"Hariaudh.\"**"
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "रैदास की चंदन-पानी भक्ति व गरीब-निवाजु पद का भावार्थ",
      "topic_en": "Devotional metaphors & Garib-Niwaz hymn of Raidas",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मँझन का प्रेम-दर्शन, गुरु गोविन्द सिंह व पलक पाँवड़े का सौंदर्य",
      "topic_en": "Manjhan’s love ethic, Guru Gobind Singh & Palak Panwade",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch7',
  3,
  'छात्र चारों कविताओं का लयबद्ध सस्वर पाठ कर सकेंगे, रैदास की उपमाओं, मँझन की अवधी कड़बक शैली, गुरु गोविन्द सिंह के समता-संदेश और हरिऔध के उषाकालीन चित्रण का सटीक भावार्थ लिख सकेंगे।',
  'Students will recite all four poems rhythmically and write accurate explanations covering Raidas’s metaphors, Manjhan’s Kadbak, Guru Gobind Singh’s equality message, and Hariaudh’s dawn imagery.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "रैदास के पद — सस्वर गायन एवं सात उपमाओं का ब्लैकबोर्ड चार्ट",
    "phase_en": "Raidas ke Pad — Chorus Recitation & Seven Metaphors Chart",
    "teacher_action_hi": "\"प्रभु जी तुम चंदन हम पानी\" का लयबद्ध सस्वर पाठ कराएँ। ब्लैकबोर्ड पर ईश्वर बनाम भक्त के 7 जोड़े लिखें और दूसरे पद में \"गरीब निवाजु\" का अर्थ समझाएँ।",
    "teacher_action_en": "Lead rhythmic chorus recitation of Raidas’s hymn, tabulate the 7 metaphors on the board, and explain \"Garib-Niwaz.\"",
    "student_check_hi": "छात्रों से रैदास के पद की कोई चार उपमाएँ मौखिक रूप से सुनें।",
    "student_check_en": "Ask students to recall any four metaphors from Raidas’s hymn orally."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मँझन के कड़बक एवं पटना साहिब के गौरव गुरु गोविन्द सिंह जी",
    "phase_en": "Manjhan’s Kadbak & Patna Sahib’s Pride Guru Gobind Singh",
    "teacher_action_hi": "अवधी कड़बक (चौपाई + दोहा) का छंद-परिचय दें और मँझन का प्रेम-तत्त्व समझाएँ। तत्पश्चात पटना साहिब में जन्मे गुरु गोविन्द सिंह जी के मानव-समता पदों की व्याख्या करें।",
    "teacher_action_en": "Explain the Awadhi Kadbak structure and Manjhan’s theme of love, followed by Guru Gobind Singh’s Patna Sahib heritage and hymns.",
    "student_check_hi": "तीन छात्रों से मँझन की कृति (मधुमालती) और गुरु गोविन्द सिंह का जन्म-वर्ष/स्थान पूछें।",
    "student_check_en": "Ask three students for Manjhan’s epic and Guru Gobind Singh’s birth year/place."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "पलक पाँवड़े (हरिऔध) — उषाकालीन सौंदर्य व परीक्षा-लेखन अभ्यास",
    "phase_en": "Palak Panwade (Hariaudh) — Dawn Imagery & Exam Writing Drill",
    "teacher_action_hi": "\"पलक पाँवड़े\" का भावपूर्ण पठन कराकर प्रातःकालीन प्रकृति-चित्रण स्पष्ट करें। चारों कविताओं से 2M व 5M उत्तर-लेखन का अभ्यास कराएँ।",
    "teacher_action_en": "Read \"Palak Panwade\" expressively to unpack dawn imagery, then guide 2M and 5M written exam answers.",
    "student_check_hi": "सभी छात्रों की कॉपी में चारों कवियों की भाषा व मुख्य कृति की सारणी जाँचें।",
    "student_check_en": "Check every student’s notebook table of all four poets, languages, and works."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — काव्य खण्ड 1 (कविता 1–4)",
    "heading_en": "Blackboard Master Box — Poetry Unit 1 (Poems 1–4)",
    "points_hi": [
      "1. संत रैदास: चंदन-पानी, घन-मोर, चंदा-चकोर, दीपक-बाती, मोती-धागा · गरीब निवाजु",
      "2. मँझन: सूफी कवि · ग्रंथ: मधुमालती (1545) · भाषा: अवधी · शैली: कड़बक (चौपाई + दोहा)",
      "3. गुरु गोविन्द सिंह: जन्म 22 दिसंबर 1666 (पटना साहिब, बिहार) · 10वें गुरु · खालसा (1699)",
      "4. अयोध्यासिंह उपाध्याय हरिऔध: पलक पाँवड़े · खड़ी बोली का प्रथम महाकाव्य: प्रियप्रवास"
    ],
    "points_en": [
      "1. Sant Raidas: Chandan-Pani, Lamp-Wick, Pearl-Thread · Garib-Niwaz",
      "2. Manjhan: Sufi poet · Madhumalati (1545) · Awadhi · Kadbak (Chaupai + Doha)",
      "3. Guru Gobind Singh: Born 1666 (Patna Sahib, Bihar) · 10th Guru · Khalsa (1699)",
      "4. Hariaudh: Palak Panwade · First Khari Boli epic: Priyapravas"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "उपमा जोड़ी खेल — 5-मिनट सस्वर गतिविधि",
    "title_en": "Metaphor Pair Game — 5-Min Oral Activity",
    "materials_hi": "केवल चॉक व ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "शिक्षक \"प्रभु जी तुम चंदन...\" बोलें और पूरी कक्षा समवेत स्वर में \"हम पानी!\" बोले — इसी तरह सभी 7 उपमाओं और चारों कवियों की कृतियों का त्वरित लयबद्ध अभ्यास कराएँ।",
    "steps_en": "Teacher calls out the first half of each Raidas metaphor and the class chants the second half in unison."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "संत रैदास के प्रथम पद की सभी 7 उपमाओं की सुंदर तालिका अपनी कॉपी में बनाएँ।",
    "task_en": "Make a neat table of all 7 metaphors from Raidas’s first hymn."
  },
  {
    "level": "BOARD",
    "task_hi": "\"गरीब निवाजु\" का अर्थ और \"कड़बक शैली\" की परिभाषा पर 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers explaining \"Garib-Niwaz\" and the \"Kadbak\" poetic form."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"भक्तिकाल की समता-भावना (रैदास, मँझन व गुरु गोविन्द सिंह)\" विषय पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark answer on the egalitarian spirit of Raidas, Manjhan, and Guru Gobind Singh."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि \"पलक पाँवड़े\" किसी व्यक्ति का नाम है।",
    "misconception_en": "Students think \"Palak Panwade\" is a person’s name.",
    "correction_hi": "स्पष्ट करें कि \"पलक पाँवड़े बिछाना\" एक सुंदर हिंदी मुहावरा है जिसका अर्थ है अत्यंत श्रद्धा और प्रेम से स्वागत करना।",
    "correction_en": "Clarify that \"Palak Panwade bichhana\" is an idiom meaning offering a most loving, grand welcome."
  },
  {
    "misconception_hi": "छात्र गुरु गोविन्द सिंह जी का जन्म-स्थान पंजाब (अमृतसर) लिख देते हैं।",
    "misconception_en": "Students mistakenly write Punjab as Guru Gobind Singh’s birthplace.",
    "correction_hi": "बिहार के छात्रों को गर्व से याद रखना चाहिए कि गुरु गोविन्द सिंह जी का जन्म **पटना साहिब (बिहार)** में हुआ था।",
    "correction_en": "Emphasize proudly that Guru Gobind Singh Ji was born in **Patna Sahib, Bihar**."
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
    '10000025-0007-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'रैदास उपमा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'संत रैदास के पदों की प्रमुख उपमाएँ और "गरीब निवाजु" का अर्थ याद करें।',
    'Recall Sant Raidas’s key devotional metaphors and the meaning of "Garib-Niwaz."',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "संत रैदास के प्रथम पद की 6 उपमाएँ और द्वितीय पद का विशेषण \"गरीब निवाजु\" बताएँ।",
  "front_en": "Name 6 metaphors from Raidas’s first hymn and the meaning of \"Garib-Niwaz.\"",
  "back_hi": "उपमाएँ: चंदन-पानी, घन-मोर, चंदा-चकोर, दीपक-बाती, मोती-धागा, स्वामी-दास · गरीब निवाजु = दीन-दुखियों पर दया कर सम्मान देने वाले ईश्वर।",
  "back_en": "Metaphors: Sandalwood-water, cloud-peacock, moon-chakor, lamp-wick, pearl-thread, master-servant · Garib-Niwaz = Merciful Lord who uplifts the poor.",
  "pronunciation_hi": "ग-रीब नि-वा-जु · चं-दन पा-नी",
  "mnemonic_hi": "ट्रिक: चंदन-घन-चंदा-दीपक-मोती-स्वामी = प्रभु; पानी-मोर-चकोर-बाती-धागा-दास = रैदास!",
  "mnemonic_en": "Tip: Sandalwood, Cloud, Moon, Lamp, Pearl, Master = God!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'मँझन-गुरु-हरिऔध फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'मँझन, गुरु गोविन्द सिंह और हरिऔध की प्रमुख पहचान दोहराएँ।',
    'Recall the signature facts of Manjhan, Guru Gobind Singh, and Hariaudh.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मँझन, गुरु गोविन्द सिंह जी और हरिऔध — प्रत्येक की सबसे महत्वपूर्ण परीक्षा-पहचान बताएँ।",
  "front_en": "Give the top exam-identity fact for Manjhan, Guru Gobind Singh, and Hariaudh.",
  "back_hi": "मँझन: सूफी कवि, ग्रंथ मधुमालती (1545, अवधी कड़बक) · गुरु गोविन्द सिंह: जन्म 1666 पटना साहिब (बिहार), 10वें गुरु, खालसा (1699) · हरिऔध: पलक पाँवड़े व प्रथम खड़ी बोली महाकाव्य प्रियप्रवास।",
  "back_en": "Manjhan: Sufi epic Madhumalati (1545, Awadhi) · Guru Gobind Singh: Born 1666 Patna Sahib, 10th Guru · Hariaudh: Palak Panwade & first Khari Boli epic Priyapravas.",
  "pronunciation_hi": "म-धु-मा-ल-ती · प्रि-य-प्र-वास",
  "mnemonic_hi": "ट्रिक: मँझन-मधुमालती · पटना-गोविन्द सिंह · हरिऔध-प्रियप्रवास!",
  "mnemonic_en": "Tip: Manjhan-Madhumalati · Patna-Gobind Singh · Hariaudh-Priyapravas!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'काव्य 1–4 मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के कवियों को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match each poet in Column A with their exact identity in Column B:',
    NULL, NULL,
    'कविता, ग्रंथ और जन्म-स्थान के सही जोड़े बनाएँ।', 'Pair each poet with their exact poem, classic work, or birthplace.',
    'संत रैदास = चंदन-पानी भक्ति, मँझन = मधुमालती (अवधी), गुरु गोविन्द सिंह = पटना साहिब (1666), हरिऔध = पलक पाँवड़े व प्रियप्रवास।', 'All four pairs accurately match Poetry Unit 1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "कवियों को उनकी सही पहचान से मिलाएँ",
  "instruction_en": "Match poets with their accurate descriptions",
  "pairs": [
    {
      "id": "h9c7-m1",
      "left_hi": "संत रैदास",
      "left_en": "Sant Raidas",
      "right_hi": "प्रभु जी तुम चंदन हम पानी (निर्गुण भक्ति)",
      "right_en": "Prabhu ji tum chandan hum pani (Nirgun Bhakti)"
    },
    {
      "id": "h9c7-m2",
      "left_hi": "मँझन",
      "left_en": "Manjhan",
      "right_hi": "मधुमालती महाकाव्य (अवधी कड़बक)",
      "right_en": "Madhumalati epic (Awadhi Kadbak)"
    },
    {
      "id": "h9c7-m3",
      "left_hi": "गुरु गोविन्द सिंह",
      "left_en": "Guru Gobind Singh",
      "right_hi": "पटना साहिब जन्म (1666) व खालसा पंथ",
      "right_en": "Born at Patna Sahib (1666) & Khalsa Panth"
    },
    {
      "id": "h9c7-m4",
      "left_hi": "हरिऔध",
      "left_en": "Hariaudh",
      "right_hi": "पलक पाँवड़े व खड़ी बोली महाकाव्य प्रियप्रवास",
      "right_en": "Palak Panwade & Khari Boli epic Priyapravas"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'संत रैदास के अमर पद की पंक्ति सही क्रम में सजाएँ:',
    'Arrange the immortal line of Sant Raidas in exact order:',
    NULL, NULL,
    '"प्रभु जी" से आरंभ कर "समानी" पर समाप्त करें।', 'Begin with "प्रभु जी" and finish with "समानी".',
    'सही पंक्ति: "प्रभु जी तुम चंदन हम पानी जाकी अंग अंग बास समानी"।', 'Correct line: "प्रभु जी तुम चंदन हम पानी जाकी अंग अंग बास समानी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "रैदास की प्रसिद्ध भक्ति-पंक्ति क्रमबद्ध बनाएँ",
  "prompt_en": "Assemble Raidas’s famous devotional verse line",
  "grammar_formula": "संबोधन (प्रभु जी) + उपमा युग्म (तुम चंदन हम पानी) + विशेषण उपवाक्य",
  "tokens": [
    "प्रभु",
    "जी",
    "तुम",
    "चंदन",
    "हम",
    "पानी",
    "जाकी",
    "अंग",
    "अंग",
    "बास",
    "समानी"
  ],
  "distractors": [
    "पत्थर",
    "आग"
  ],
  "correct_sentence": "प्रभु जी तुम चंदन हम पानी जाकी अंग अंग बास समानी",
  "pronunciation_hi": "प्र-भु जी तुम चं-दन हम पा-नी जा-की अंग अंग बास स-मा-नी"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'गुरु गोविन्द सिंह जी के जन्म व गौरव का वाक्य सही क्रम में जोड़ें:',
    'Build the factual sentence on Guru Gobind Singh Ji’s Bihar heritage:',
    NULL, NULL,
    '"गुरु गोविन्द" से शुरू कर "हुआ था" पर समाप्त करें।', 'Start with "गुरु गोविन्द" and end with "हुआ था".',
    'सही वाक्य: "गुरु गोविन्द सिंह का जन्म बिहार के पटना साहिब में हुआ था"।', 'Correct sentence: "गुरु गोविन्द सिंह का जन्म बिहार के पटना साहिब में हुआ था".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "गुरु गोविन्द सिंह के जन्म-स्थान का सटीक वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Guru Gobind Singh’s birthplace",
  "grammar_formula": "संबंध पदबंध (गुरु गोविन्द सिंह का जन्म) + अधिकरण (पटना साहिब में) + क्रिया",
  "tokens": [
    "गुरु",
    "गोविन्द",
    "सिंह",
    "का",
    "जन्म",
    "बिहार",
    "के",
    "पटना",
    "साहिब",
    "में",
    "हुआ",
    "था"
  ],
  "distractors": [
    "लाहौर",
    "काशी"
  ],
  "correct_sentence": "गुरु गोविन्द सिंह का जन्म बिहार के पटना साहिब में हुआ था",
  "pronunciation_hi": "गु-रु गो-विन्-द सिंह का जन्म बि-हार के पट-ना सा-हिब में हु-आ था"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "रैदास ने अपने पद में ईश्वर को गरीब निवाजु क्यों कहा है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "Why does Raidas call God Garib-Niwaz in his hymn?"',
    NULL, NULL,
    'जाति-भेद से ऊपर उठकर दीन-दुखियों व उपेक्षित भक्तों का उद्धार करने वाला उत्तर चुनें।', 'Pick the response explaining God’s equal mercy toward poor and marginalized devotees.',
    'ईश्वर ऊँच-नीच या जाति का भेद किए बिना दीन-दुखियों तथा उपेक्षित भक्तों (नामदेव, कबीर, तिलोचन आदि) का उद्धार कर उन्हें सम्मान देते हैं — यही "गरीब निवाजु" का मर्म है।', 'God ignores social hierarchy and mercifully elevates humble devotees like Namdev and Kabir — the core meaning of Garib-Niwaz.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: रैदास के पद में \"गरीब निवाजु\" (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: \"Garib-Niwaz\" in Raidas’s Hymn (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि ईश्वर केवल धनी राजाओं और बड़े महलों में रहने वालों की ही प्रार्थना सुनते हैं।",
      "label_en": "Because God listens only to wealthy kings living in grand palaces."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि \"गरीब निवाजु\" एक शहर का नाम था जहाँ संत रैदास रहते थे।",
      "label_en": "Because Garib-Niwaz was the name of the town where Raidas lived."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "क्योंकि ईश्वर जाति-कुल का भेद किए बिना दीन-दुखियों और उपेक्षित भक्तों (जैसे नामदेव, कबीर, तिलोचन, सधना व सैनु) पर असीम कृपा कर उन्हें सर्वोच्च सम्मान प्रदान करते हैं।",
      "label_en": "Because God ignores caste and status, showering boundless grace upon poor and marginalized devotees like Namdev, Kabir, Trilochan, Sadhna, and Sain."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि रैदास चाहते थे कि कोई भी व्यक्ति परिश्रम न करे।",
      "label_en": "Because Raidas wanted people to stop working altogether."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'रैदास की उपमा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'संत रैदास के पद "प्रभु जी तुम चंदन..." में कवि ने स्वयं को क्या बताया है?',
    'In "Prabhu ji tum chandan...", what does Sant Raidas compare himself to?',
    $json$[{"key":"A","text_hi":"पानी","text_en":"Water"},{"key":"B","text_hi":"आकाश","text_en":"Sky"},{"key":"C","text_hi":"पर्वत","text_en":"Mountain"},{"key":"D","text_hi":"सूर्य","text_en":"Sun"}]$json$::jsonb, 'A',
    'चंदन को इसी के साथ घिसने से सुगंध फैलती है।', 'Sandalwood is rubbed with this to release its fragrance.',
    'रैदास कहते हैं — "प्रभु जी तुम चंदन हम पानी, जाकी अंग-अंग बास समानी"।', 'Raidas sings: "Lord, You are sandalwood and I am water."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'मँझन की कृति', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'गोधूलि भाग-1 में संकलित सूफी कवि मँझन के "कड़बक" उनकी किस प्रसिद्ध रचना से लिए गए हैं?',
    'From which renowned Sufi epic by Manjhan are the Kadbak verses in Godhuli-1 excerpted?',
    $json$[{"key":"A","text_hi":"पद्मावत","text_en":"Padmavat"},{"key":"B","text_hi":"मधुमालती","text_en":"Madhumalati"},{"key":"C","text_hi":"मृगावती","text_en":"Mrigavati"},{"key":"D","text_hi":"चंदायन","text_en":"Chandayan"}]$json$::jsonb, 'B',
    'इसकी रचना 1545 ई. में अवधी भाषा में हुई थी।', 'Composed in Awadhi in 1545 CE.',
    'मँझन के प्रसिद्ध कड़बक उनके अमर सूफी महाकाव्य "मधुमालती" से संकलित हैं।', 'Manjhan’s Kadbak stanzas come from his classic Sufi epic "Madhumalati."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'गुरु गोविन्द सिंह जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'सिखों के दसवें गुरु गोविन्द सिंह जी का जन्म 22 दिसंबर 1666 को बिहार के किस नगर में हुआ था?',
    'In which city of Bihar was Guru Gobind Singh Ji born on 22 December 1666?',
    $json$[{"key":"A","text_hi":"गया","text_en":"Gaya"},{"key":"B","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"C","text_hi":"पटना (पटना साहिब)","text_en":"Patna (Patna Sahib)"},{"key":"D","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"}]$json$::jsonb, 'C',
    'यहाँ प्रसिद्ध तख्त श्री हरिमंदिर जी स्थित है।', 'Site of the revered Takht Sri Harmandir Ji.',
    'गुरु गोविन्द सिंह जी का जन्म बिहार की राजधानी पटना (पटना साहिब) में हुआ था।', 'Guru Gobind Singh Ji was born in Patna Sahib, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'पलक पाँवड़े — कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'उषाकालीन सौंदर्य से परिपूर्ण कविता "पलक पाँवड़े" के रचयिता कौन हैं?',
    'Who composed the dawn-beauty poem "Palak Panwade"?',
    $json$[{"key":"A","text_hi":"मैथिलीशरण गुप्त","text_en":"Maithilisharan Gupt"},{"key":"B","text_hi":"जयशंकर प्रसाद","text_en":"Jaishankar Prasad"},{"key":"C","text_hi":"सुमित्रानंदन पंत","text_en":"Sumitranandan Pant"},{"key":"D","text_hi":"अयोध्यासिंह उपाध्याय हरिऔध","text_en":"Ayodhyasingh Upadhyay Hariaudh"}]$json$::jsonb, 'D',
    'वे खड़ी बोली के प्रथम महाकाव्य "प्रियप्रवास" के रचयिता हैं।', 'He authored the first Khari Boli epic "Priyapravas."',
    '"पलक पाँवड़े" द्विवेदी युगीन महाकवि अयोध्यासिंह उपाध्याय हरिऔध की कविता है।', '"Palak Panwade" was written by Ayodhyasingh Upadhyay Hariaudh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'प्रियप्रवास महाकाव्य', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'खड़ी बोली हिंदी का प्रथम महाकाव्य किसे माना जाता है?',
    'Which work is regarded as the very first epic in Khari Boli Hindi?',
    $json$[{"key":"A","text_hi":"प्रियप्रवास","text_en":"Priyapravas"},{"key":"B","text_hi":"कामायनी","text_en":"Kamayani"},{"key":"C","text_hi":"साकेत","text_en":"Saket"},{"key":"D","text_hi":"उर्वशी","text_en":"Urvashi"}]$json$::jsonb, 'A',
    'यह अयोध्यासिंह उपाध्याय हरिऔध की कालजयी रचना है।', 'Authored by Ayodhyasingh Upadhyay Hariaudh in 1914.',
    '1914 में रचित हरिऔध जी का "प्रियप्रवास" खड़ी बोली हिंदी का प्रथम महाकाव्य है।', 'Hariaudh’s "Priyapravas" (1914) is the first Khari Boli Hindi epic.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'मँझन की भाषा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'सूफी कवि मँझन ने अपने महाकाव्य "मधुमालती" के कड़बक किस भाषा में रचे हैं?',
    'In which language did Sufi poet Manjhan compose the Kadbak verses of "Madhumalati"?',
    $json$[{"key":"A","text_hi":"खड़ी बोली","text_en":"Khari Boli"},{"key":"B","text_hi":"अवधी","text_en":"Awadhi"},{"key":"C","text_hi":"मैथिली","text_en":"Maithili"},{"key":"D","text_hi":"राजस्थानी","text_en":"Rajasthani"}]$json$::jsonb, 'B',
    'यह वही मधुर भाषा है जिसमें जायसी ने पद्मावत और तुलसी ने रामचरितमानस लिखा।', 'The same sweet medieval tongue used by Jayasi and Tulsidas.',
    'मँझन ने "मधुमालती" की रचना मधुर अवधी भाषा की कड़बक शैली में की है।', 'Manjhan composed "Madhumalati" in melodious Awadhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'गुरु ग्रंथ साहिब में रैदास', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'संत रैदास के लगभग कितने भक्ति पद सिखों के पवित्र धर्मग्रंथ "गुरु ग्रंथ साहिब" में संकलित हैं?',
    'How many devotional hymns of Sant Raidas are preserved in the sacred "Guru Granth Sahib"?',
    $json$[{"key":"A","text_hi":"10 पद","text_en":"10 hymns"},{"key":"B","text_hi":"20 पद","text_en":"20 hymns"},{"key":"C","text_hi":"40 पद","text_en":"40 hymns"},{"key":"D","text_hi":"100 पद","text_en":"100 hymns"}]$json$::jsonb, 'C',
    'यह संख्या चालीस के बराबर है।', 'The number equals forty.',
    'संत रैदास के 40 पावन पद श्री गुरु ग्रंथ साहिब में आदरपूर्वक संकलित हैं।', 'Forty hymns by Sant Raidas are enshrined in the Guru Granth Sahib.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'पलक पाँवड़े मुहावरा अर्थ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'हरिऔध की कविता के शीर्षक "पलक पाँवड़े" (पलक पाँवड़े बिछाना) का सटीक अर्थ क्या है?',
    'What is the exact idiomatic meaning of "Palak Panwade" in Hariaudh’s poem?',
    $json$[{"key":"A","text_hi":"नींद में सो जाना","text_en":"Falling fast asleep"},{"key":"B","text_hi":"यात्रा रद्द कर देना","text_en":"Cancelling a journey"},{"key":"C","text_hi":"किसी से नाराज होना","text_en":"Growing angry at someone"},{"key":"D","text_hi":"अत्यंत श्रद्धा, प्रेम और उत्साह से स्वागत करना","text_en":"Welcoming with utmost love, reverence, and joy"}]$json$::jsonb, 'D',
    'प्रातःकाल प्रकृति इसी भाव से उगते सूर्य का अभिनंदन करती है।', 'Nature greets the rising sun with this exact emotion at dawn.',
    '"पलक पाँवड़े बिछाना" का अर्थ अत्यंत प्रेम व आदरपूर्वक स्वागत करना है।', 'The idiom means offering the warmest, most reverent welcome.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'Exam Pool: सोने में सुहागा उपमा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'रैदास ने ईश्वर और भक्त के अटूट मेल ("मोती और धागा") की तुलना किससे की है?',
    'To what does Raidas compare the seamless union of God and devotee ("pearl and thread")?',
    $json$[{"key":"A","text_hi":"सोने में सुहागा मिलने से","text_en":"Gold refined with borax (Sone mein Suhaga)"},{"key":"B","text_hi":"आग और बर्फ के मेल से","text_en":"Fire meeting ice"},{"key":"C","text_hi":"पत्थर और रेत के मेल से","text_en":"Stone and sand"},{"key":"D","text_hi":"दिन और रात के अंतर से","text_en":"Difference between day and night"}]$json$::jsonb, 'A',
    '"प्रभु जी तुम मोती हम धागा, जैसे सोनहिं मिलत..." पंक्ति पूरी करें।', 'Complete the verse: "Prabhu ji tum moti hum dhaga, jaise sonahin milat..."',
    'रैदास कहते हैं — "प्रभु जी तुम मोती हम धागा, जैसे सोनहिं मिलत सुहागा"।', 'Raidas completes the simile with "sone mein suhaga" (borax purifying gold).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'Exam Pool: खालसा पंथ स्थापना', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'गुरु गोविन्द सिंह जी ने सन् 1699 ई. में किस ऐतिहासिक पंथ की स्थापना की थी?',
    'Which historic spiritual order did Guru Gobind Singh Ji establish in 1699 CE?',
    $json$[{"key":"A","text_hi":"ब्रह्म समाज","text_en":"Brahmo Samaj"},{"key":"B","text_hi":"खालसा पंथ","text_en":"Khalsa Panth"},{"key":"C","text_hi":"आर्य समाज","text_en":"Arya Samaj"},{"key":"D","text_hi":"रामकृष्ण मिशन","text_en":"Ramakrishna Mission"}]$json$::jsonb, 'B',
    'बैसाखी के दिन आनंदपुर साहिब में इसकी स्थापना हुई थी।', 'Founded on Baisakhi day at Anandpur Sahib.',
    'गुरु गोविन्द सिंह जी ने 1699 ई. में सत्य और न्याय की रक्षा हेतु खालसा पंथ की स्थापना की।', 'Guru Gobind Singh founded the Khalsa Panth in 1699 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'Exam Pool: मँझन का केंद्रीय तत्त्व', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'सूफी कवि मँझन के कड़बकों में संसार का सबसे अमूल्य रत्न किसे माना गया है?',
    'What is declared the most priceless jewel in the world in Manjhan’s Kadbak?',
    $json$[{"key":"A","text_hi":"राजसिंहासन को","text_en":"A royal throne"},{"key":"B","text_hi":"सोने-चाँदी को","text_en":"Gold and silver"},{"key":"C","text_hi":"सच्चे निःस्वार्थ प्रेम को","text_en":"True selfless love"},{"key":"D","text_hi":"सैन्य शक्ति को","text_en":"Military power"}]$json$::jsonb, 'C',
    'सूफी प्रेमाख्यानक धारा का मूल आधार यही भावना है।', 'The very foundation of the Sufi Premakhyan poetic tradition.',
    'मँझन के अनुसार सच्चा प्रेम संसार का सबसे अमूल्य नग (रत्न) है जो ईश्वर तक पहुँचाता है।', 'Manjhan hails selfless love as creation’s priceless gem leading to God.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'Exam Pool: रैदास के गुरु-शिष्य परंपरा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'भक्तिकाल की किस महान कृष्ण-भक्त कवयित्री ने संत रैदास को अपना आध्यात्मिक गुरु माना था?',
    'Which great Bhakti woman poet revered Sant Raidas as her spiritual guru?',
    $json$[{"key":"A","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"B","text_hi":"सुभद्रा कुमारी चौहान","text_en":"Subhadra Kumari Chauhan"},{"key":"C","text_hi":"अनामिका","text_en":"Anamika"},{"key":"D","text_hi":"मीराबाई","text_en":"Mirabai"}]$json$::jsonb, 'D',
    '"गुरु मिलिया रैदास जी दीन्ही ज्ञान की गुटकी" उन्हीं का प्रसिद्ध पद है।', 'She sang of receiving spiritual wisdom from Guru Raidas.',
    'भक्त कवयित्री मीराबाई संत रैदास को अपना गुरु मानती थीं।', 'Saint-poetess Mirabai revered Sant Raidas as her spiritual preceptor.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    '"पलक पाँवड़े" कविता में प्रातःकाल के समय प्रकृति किस प्रकार सूर्य का स्वागत करती है?',
    'How does nature welcome the rising sun at dawn in Hariaudh’s poem "Palak Panwade"?',
    NULL, NULL,
    'पूरब की लालिमा, ओस के मोती, खिलती कलियों और पक्षियों के कलरव का उल्लेख करें।', 'Describe crimson skies, sparkling dewdrops, blooming buds, and birdsong.',
    NULL, NULL,
    'अयोध्यासिंह उपाध्याय हरिऔध की कविता *पलक पाँवड़े* में उषाकाल का दृश्य अत्यंत मनोहारी है:
1. **स्वर्णिम आकाश व ओस-कण:** सूर्य के उदय होते ही रात्रि का अंधकार मिट जाता है, पूर्व दिशा में लालिमा व सुनहरी किरणें फैल जाती हैं और हरी घास पर ओस की बूँदें रत्नों की तरह चमकती हैं।
2. **कलियाँ व पक्षियों का मंगलगान:** उपवन की कलियाँ मुस्कुराकर खिल उठती हैं और पक्षी मधुर कलरव करते हुए मानो सूर्य के स्वागत में **पलक पाँवड़े** बिछा देते हैं।', 'In Hariaudh’s *Palak Panwade*, nature greets dawn with joyful radiance:
1. **Golden Sky & Dewdrops:** As the sun rises, darkness retreats, crimson-gold rays light the eastern sky, and dewdrops shimmer like jewels on green grass.
2. **Blooming Buds & Birdsong:** Flower buds smile open and birds sing sweet welcome melodies as if spreading golden carpets (*Palak Panwade*) for the sun.',
    $json$[{"cue_hi":"अंधकार का अंत + सुनहरी लालिमा + ओस के मोती","cue_en":"Darkness ends + golden sky + jewel-like dew"},{"cue_hi":"खिलती कलियाँ + पक्षियों का मंगलगान = पलक पाँवड़े","cue_en":"Blooming buds + birdsong = warm welcome"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"सूर्योदय की लालिमा, किरणों व ओस-कणों का सौंदर्य-चित्रण","criterion_en":"Describing crimson rays and shimmering dewdrops"},{"step_no":2,"marks":1,"criterion_hi":"खिलती कलियों, पक्षियों के कलरव व पलक पाँवड़े के भाव की व्याख्या","criterion_en":"Explaining blooming buds, birdsong, and the welcome idiom"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0007-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch7', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'संत रैदास के दोनों पदों का केंद्रीय भाव स्पष्ट करते हुए बताइए कि उनकी भक्ति में आत्मसमर्पण और सामाजिक समता किस प्रकार एक साथ प्रकट हुई है।',
    'Explain the central message of Sant Raidas’s two hymns, showing how devotional surrender and social equality shine together in his poetry.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: चंदन-पानी आदि उपमाएँ, दास्य भक्ति व अहंकार-त्याग, गरीब-निवाजु प्रभु की समता और आधुनिक प्रासंगिकता।', 'Structure in four points: Core metaphors, Humble Dasya devotion, God as Garib-Niwaz, and Modern social relevance.',
    NULL, NULL,
    'भक्तिकाल की निर्गुण संत धारा के शिरोमणि **संत रैदास** के दोनों पद अनन्य भक्ति और सामाजिक समता के अमर प्रमाण हैं:
1. **अटूट भक्ति की जीवंत उपमाएँ:** प्रथम पद में रैदास ईश्वर और भक्त के अभिन्न संबंध को **चंदन-पानी**, **घन-मोर**, **चंदा-चकोर**, **दीपक-बाती** और **मोती-धागा (सोने में सुहागा)** जैसी लोक-सुलभ उपमाओं से व्यक्त करते हैं।
2. **अहंकार-रहित दास्य भाव:** *"प्रभु जी तुम स्वामी हम दासा"* कहकर कवि पूर्ण विनम्रता और आत्मसमर्पण दर्शाते हैं। वे राम-नाम की लगन को जीवन का सबसे बड़ा धन मानते हैं।
3. **गरीब निवाजु एवं जाति-पाँति का खंडन:** द्वितीय पद में रैदास प्रभु को **गरीब निवाजु** कहते हैं, जो बिना ऊँच-नीच देखे **नामदेव, कबीर, तिलोचन, सधना और सैनु** जैसे साधारण श्रमजीवी भक्तों को भी सर्वोच्च गौरव प्रदान करते हैं।
4. **समकालीन सामाजिक संदेश:** रैदास की भक्ति केवल पूजा तक सीमित नहीं, बल्कि जातिगत भेदभाव मिटाकर **समता, करुणा और मानवीय गरिमा** स्थापित करने का महान संदेश देती है।', 'Sant **Raidas’s** two hymns unite deep personal devotion with fearless social egalitarianism:
1. **Vivid Everyday Metaphors:** In the first hymn, he portrays inseparable union with the Divine through **sandalwood-water**, **cloud-peacock**, **moon-chakor**, **lamp-wick**, and **pearl-thread (gold with borax)**.
2. **Egoless Surrender (Dasya Bhakti):** Calling God *Master* and himself *humble servant*, Raidas lets go of pride and treasures steadfast devotion above all else.
3. **Garib-Niwaz & Social Equality:** In the second hymn, he celebrates God as **Protector of the Poor** who ignores caste barriers and honours working-class saints like **Namdev, Kabir, Trilochan, Sadhna, and Sain**.
4. **Timeless Relevance:** Raidas’s verses inspire modern society to abolish discrimination and uphold **dignity, compassion, and human equality**.',
    $json$[{"cue_hi":"चंदन-पानी, घन-मोर, दीपक-बाती, मोती-धागा (सोने में सुहागा)","cue_en":"Chandan-pani, lamp-wick, pearl-thread metaphors"},{"cue_hi":"स्वामी-दास भाव = विनम्र आत्मसमर्पण","cue_en":"Master-servant humility (Dasya Bhakti)"},{"cue_hi":"गरीब निवाजु: नामदेव, कबीर, तिलोचन, सधना, सैनु का उद्धार","cue_en":"Garib-Niwaz uplifting humble saints"},{"cue_hi":"जाति-भेद का खंडन व सामाजिक समता का संदेश","cue_en":"Rejection of casteism & message of equality"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"प्रथम पद की प्रमुख उपमाओं का सटीक व भावपूर्ण विवरण","criterion_en":"Accurate explanation of metaphors in Hymn 1"},{"step_no":2,"marks":1,"criterion_hi":"दास्य भक्ति व अहंकार-त्याग की व्याख्या","criterion_en":"Explaining humble Dasya devotion"},{"step_no":3,"marks":1.5,"criterion_hi":"द्वितीय पद में \"गरीब निवाजु\" व उपेक्षित भक्तों के उद्धार का उल्लेख","criterion_en":"Explaining Garib-Niwaz and marginalized saints in Hymn 2"},{"step_no":4,"marks":1,"criterion_hi":"सामाजिक समता व आधुनिक प्रासंगिकता का निष्कर्ष","criterion_en":"Concluding with social equality and timeless relevance"}]$json$::jsonb,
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
-- CHAPTER 8: BSEB-9-MIL-HI-CH8 — Kavya 2: Mahadevi Verma, Harivansh Rai Bachchan, Kedarnath Agarwal & Leeladhar Jagoori
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch8',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड 2 (महादेवी, बच्चन, केदारनाथ अग्रवाल, जगूड़ी)",
  "title_en": "30-Second Mindmap: Poetry Unit 2 (Mahadevi, Bachchan, Kedarnath, Jagoori)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-8-root",
    "label_hi": "काव्य खण्ड 2 (कविता 5–8)",
    "label_en": "Poetry Unit 2 (Poems 5–8)",
    "subtitle_hi": "छायावाद, हालावाद, प्रगतिवाद एवं समकालीन चेतना",
    "subtitle_en": "Chhayavad, Halavad, Progressivism & Contemporary Voice"
  },
  "branches": [
    {
      "id": "hin9-8-b1",
      "label_hi": "1. महादेवी वर्मा (दुख की बदली)",
      "label_en": "1. Mahadevi Verma (Raincloud of Sorrow)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-8-b1a",
          "label_hi": "जन्म: 1907 (फर्रुखाबाद) · आधुनिक मीरा · 1982 ज्ञानपीठ (यामा)",
          "label_en": "Born: 1907 · Modern Mira · 1982 Jnanpith (Yama)"
        },
        {
          "id": "hin9-8-b1b",
          "label_hi": "स्वयं घुलकर विश्व को शीतल करने वाली करुणामय बदली = नारी-जीवन",
          "label_en": "Selfless cloud melting in rain to cool the earth = woman’s empathy"
        }
      ]
    },
    {
      "id": "hin9-8-b2",
      "label_hi": "2. हरिवंशराय बच्चन (रवि की सवारी)",
      "label_en": "2. Bachchan (Chariot of the Sun)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-8-b2a",
          "label_hi": "जन्म: 1907 (प्रयागराज) · हालावाद · मधुशाला, निशा निमंत्रण",
          "label_en": "Born: 1907 (Prayagraj) · Madhushala, Nisha Nimantran"
        },
        {
          "id": "hin9-8-b2b",
          "label_hi": "नव किरण का रथ, स्वर्ण पोशाक धारी बादल व \"रात का राजा\" चाँद भिखारी",
          "label_en": "Chariot of rays, golden clouds & moon standing like a beggar"
        }
      ]
    },
    {
      "id": "hin9-8-b3",
      "label_hi": "3. केदारनाथ अग्रवाल (पूरा हिन्दुस्तान)",
      "label_en": "3. Kedarnath Agarwal (Whole Hindustan)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-8-b3a",
          "label_hi": "जन्म: 1911 (कमासिन, बाँदा) · प्रगतिवाद · युग की गंगा, अपूर्वा",
          "label_en": "Born: 1911 (Banda) · Progressivism · Yug ki Ganga, Apoorva"
        },
        {
          "id": "hin9-8-b3b",
          "label_hi": "गीत, फूल, विद्या और आज़ादी से युक्त नया समतामूलक हिन्दुस्तान",
          "label_en": "Vision of a free, joyful, egalitarian India for working people"
        }
      ]
    },
    {
      "id": "hin9-8-b4",
      "label_hi": "4. लीलाधर जगूड़ी (मेरा ईश्वर)",
      "label_en": "4. Leeladhar Jagoori (My God)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-8-b4a",
          "label_hi": "जन्म: 1940 (टिहरी गढ़वाल) · साहित्य अकादमी (अनुभव के आकाश में चाँद)",
          "label_en": "Born: 1940 (Uttarakhand) · Sahitya Akademi Awardee"
        },
        {
          "id": "hin9-8-b4b",
          "label_hi": "अन्याय सहने वाला नहीं, बल्कि मानवीय स्वाभिमान व कर्म का पक्षधर ईश्वर",
          "label_en": "Rejects passive acceptance of injustice; celebrates human dignity"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-8-sec1",
    "order": 1,
    "heading_hi": "1. मैं नीर भरी दुख की बदली (महादेवी वर्मा) एवं आ रही रवि की सवारी (बच्चन)",
    "heading_en": "1. Mahadevi Verma’s \"Dukh ki Badali\" & Bachchan’s \"Aa Rahi Ravi ki Sawari\"",
    "analogy_hi": "आषाढ़ के आकाश में एक घना बादल स्वयं बिजली की तड़प सहकर भी धरती के सूखे खेतों को ठंडा कर देता है — **महादेवी वर्मा** ने इसी परोपकारी बदली में अपने और संपूर्ण नारी-जीवन का रूप देखा है। वहीं अगले ही पाठ में **हरिवंशराय बच्चन** सूर्योदय को एक विजेता राजा की भव्य शाही सवारी के रूप में सजाते हैं!",
    "analogy_en": "A monsoon cloud endures lightning inside itself only to cool parched fields below — **Mahadevi Verma** sees selfless empathy in that raincloud. Right next, **Harivansh Rai Bachchan** stages sunrise as a triumphant royal procession!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "महादेवी वर्मा (छायावाद) बनाम हरिवंशराय बच्चन (तेजस्वी रूपक) — काव्य-तुलना",
      "title_en": "Mahadevi Verma (Chhayavad) vs. Bachchan (Regal Allegory) — Poetic Comparison",
      "headers_hi": [
        "तुलना बिंदु",
        "मैं नीर भरी दुख की बदली (महादेवी वर्मा)",
        "आ रही रवि की सवारी (हरिवंशराय बच्चन)"
      ],
      "headers_en": [
        "Aspect",
        "Main Neer Bhari Dukh ki Badali",
        "Aa Rahi Ravi ki Sawari"
      ],
      "rows": [
        {
          "cells_hi": [
            "कवि एवं जन्म",
            "महादेवी वर्मा (1907, फर्रुखाबाद) · आधुनिक मीरा",
            "हरिवंशराय बच्चन (1907, प्रयागराज) · हालावाद प्रवर्तक"
          ],
          "cells_en": [
            "Poet & Birth",
            "Mahadevi Verma (1907) · Modern Mira",
            "Harivansh Rai Bachchan (1907) · Halavad pioneer"
          ]
        },
        {
          "cells_hi": [
            "मुख्य प्रतीक / रूपक",
            "नीर (आँसू/करुणा) से भरी बदली = आत्मोत्सर्गपूर्ण जीवन",
            "उगता सूर्य = विजयी राजा; बादल = अनुचर; चाँद = पराजित भिखारी"
          ],
          "cells_en": [
            "Central Metaphor",
            "Tear/water-filled cloud = compassionate self-sacrifice",
            "Rising sun = victorious king; clouds = attendants; moon = beggar"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख अलंकार",
            "रूपक, विरोधाभास (\"स्पंदन में चिर निस्पंद बसा\")",
            "सांग रूपक (संपूर्ण कविता में राजसी सवारी का भव्य रूपक)"
          ],
          "cells_en": [
            "Key Devices",
            "Metaphor & Paradox (\"stillness inside vibration\")",
            "Extended allegory (Sang Rupak) of a royal procession"
          ]
        },
        {
          "cells_hi": [
            "अंतिम भाव / संदेश",
            "\"विस्तृत नभ का कोई कोना, मेरा न कभी अपना होना\" — अनासक्त परोपकार",
            "सूर्य की विजय के बीच पराजित चाँद को देख करुणा व क्षणभंगुरता का बोध"
          ],
          "cells_en": [
            "Core Insight",
            "Detached compassion — blessing the world while claiming nothing",
            "Awe at sunrise tempered by awareness that power is fleeting"
          ]
        }
      ]
    },
    "concept_md_hi": "### कविता 5: मैं नीर भरी दुख की बदली (महादेवी वर्मा)\n- **परिचय:** छायावाद के चार स्तंभों (प्रसाद, पंत, निराला, महादेवी) में प्रमुख; **आधुनिक मीरा**। सन् **1982** में **यामा** पर **ज्ञानपीठ पुरस्कार** मिला। यह गीत *सांध्यगीत* और *यामा* में संकलित है।\n- **प्रमुख पंक्तियाँ व भावार्थ:** *\"मैं नीर भरी दुख की बदली / स्पंदन में चिर निस्पंद बसा, क्रंदन में आहत विश्व हँसा...\"* — कवयित्री अपने जीवन की तुलना जल से भरी बदली से करती हैं। जैसे बादल की गर्जना व वर्षा से प्यासी धरती में नए अंकुर फूटते हैं, वैसे ही उनके दुख व करुणा से संसार को शीतलता मिलती है। *\"उमड़ी कल थी मिट आज चली\"* कहकर वे जीवन की नश्वरता और निस्स्वार्थ त्याग का अमर संदेश देती हैं।\n\n### कविता 6: आ रही रवि की सवारी (हरिवंशराय बच्चन)\n- **परिचय:** जन्म 27 नवंबर 1907, प्रयागराज। प्रसिद्ध कृतियाँ: *मधुशाला*, *निशा निमंत्रण*, आत्मकथा *क्या भूलूँ क्या याद करूँ*।\n- **प्रमुख पंक्तियाँ व भावार्थ:** *\"नव किरण का रथ सजा है, कलि-कुसुम से पथ सजा है / बादलों से अनुचरों ने स्वर्ण की पोशाक धारी...\"* — कवि ने सूर्योदय को एक सम्राट की विजयी सवारी के रूप में चित्रित किया है। पक्षी (विहग) व बंदीजन कीर्तिगान कर रहे हैं, तारों की सेना भाग खड़ी हुई है। अंत में कवि अचानक ठिठक जाते हैं क्योंकि कल रात का राजा **चंद्रमा** आज राह में **भिखारी** बनकर खड़ा है — यह सत्ता और समय की परिवर्तनशीलता का गहन सत्य है।",
    "concept_md_en": "### Poem 5: *Main Neer Bhari Dukh ki Badali* (Mahadevi Verma)\n- Pillar of **Chhayavad**, celebrated as **Modern Mira**, winner of the **1982 Jnanpith Award (*Yama*)**. Comparing life to a rain-laden cloud that melts to nourish parched soil while owning no corner of the sky, she portrays selfless compassion and detachment.\n\n### Poem 6: *Aa Rahi Ravi ki Sawari* (Harivansh Rai Bachchan)\n- Pioneer of **Halavad** (*Madhushala*, *Nisha Nimantran*). Uses a vivid **extended royal metaphor**: the sun rides a chariot of fresh rays, blossoms line the road, clouds wear golden robes, and birds sing victory hymns — yet the poet pauses in awe seeing last night’s king, the **moon**, standing like a humble beggar at dawn.",
    "exam_tip_hi": "दोनों कवियों का जन्म-वर्ष एक ही है — **1907 ई.** (महादेवी वर्मा व हरिवंशराय बच्चन)! *आ रही रवि की सवारी* में **\"रात का राजा\"** = **चंद्रमा** (भिखारी के रूप में) — यह OMR में बहुत पूछा जाता है।",
    "exam_tip_en": "Easy memory link: Both Mahadevi Verma and Bachchan were born in **1907**! In Bachchan’s poem, \"king of the night standing as a beggar\" = **the Moon**.",
    "glossary_terms": [
      {
        "term_hi": "नीर",
        "term_en": "Water / Tears of Compassion",
        "pronunciation_hi": "नीर",
        "definition_hi": "जल या करुणा से भरे आँसू (बदली का जल और कवयित्री की संवेदना)।",
        "definition_en": "Water or compassionate tears (double meaning in Mahadevi’s verse)."
      },
      {
        "term_hi": "अनुचर",
        "term_en": "Attendants / Courtiers",
        "pronunciation_hi": "अ-नु-चर",
        "definition_hi": "राजा के साथ चलने वाले सेवक (सूर्य रूपी राजा के स्वर्ण-वस्त्रधारी बादल)।",
        "definition_en": "Royal attendants (golden clouds escorting the rising sun)."
      },
      {
        "term_hi": "विहग",
        "term_en": "Birds",
        "pronunciation_hi": "वि-हग",
        "definition_hi": "आकाश में विचरण करने वाले पक्षी जो सूर्योदय का कीर्तिगान करते हैं।",
        "definition_en": "Birds singing songs of praise at sunrise."
      }
    ],
    "quick_check": {
      "q_hi": "\"आ रही रवि की सवारी\" कविता के अंत में कवि का मन विजय का गीत गाते-गाते क्यों ठिठक जाता है?",
      "q_en": "Why does the poet pause at the end of \"Aa Rahi Ravi ki Sawari\"?",
      "answer_hi": "क्योंकि कल **रात का राजा (चंद्रमा)** आज राह में **भिखारी** की तरह फीका व दीन खड़ा दिखाई देता है।",
      "answer_en": "Seeing last night’s king (**the Moon**) standing pale like a **beggar** by the roadside."
    }
  },
  {
    "id": "hin9-8-sec2",
    "order": 2,
    "heading_hi": "2. पूरा हिन्दुस्तान मिलेगा (केदारनाथ अग्रवाल) एवं मेरा ईश्वर (लीलाधर जगूड़ी)",
    "heading_en": "2. Kedarnath Agarwal’s \"Poora Hindustan Milega\" & Leeladhar Jagoori’s \"Mera Ishwar\"",
    "analogy_hi": "सच्चा भारत केवल बड़े महलों या विज्ञापन के पोस्टरों में नहीं, बल्कि गाँव की धूल, खेत के पसीने और आज़ाद गीत गाते आम बच्चों के चेहरों में बसता है — **केदारनाथ अग्रवाल** यही स्वप्न बुनते हैं! वहीं **लीलाधर जगूड़ी** सिखाते हैं कि सच्चा ईश्वर अन्याय के आगे झुकना नहीं, बल्कि स्वाभिमान से जीना सिखाता है।",
    "analogy_en": "The real India lives not in glossy posters, but in sunlit fields, honest toil, and free joyful children — **Kedarnath Agarwal’s** dream! **Leeladhar Jagoori** complements this by affirming a God who stands for human dignity, never passive surrender to injustice.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "केदारनाथ अग्रवाल व लीलाधर जगूड़ी — आधुनिक जनवादी व मानवीय चेतना",
      "title_en": "Modern Democratic & Humanist Vision in Poems 7 & 8",
      "direction": "TB",
      "steps": [
        {
          "id": "kl1",
          "label_hi": "1. केदारनाथ अग्रवाल (प्रगतिवादी कवि)",
          "label_en": "1. Kedarnath Agarwal (Progressive)",
          "detail_hi": "जन्म 1911 (बाँदा, उ.प्र.) · \"युग की गंगा\", \"फूल नहीं रंग बोलते हैं\", \"अपूर्वा\" (साहित्य अकादमी)",
          "detail_en": "Born 1911 (Banda) · Works: Yug ki Ganga, Apoorva (Sahitya Akademi)",
          "accent": "emerald"
        },
        {
          "id": "kl2",
          "label_hi": "2. पूरा हिन्दुस्तान मिलेगा (समता का स्वप्न)",
          "label_en": "2. Poora Hindustan Milega",
          "detail_hi": "जहाँ हर बच्चे को शिक्षा, गीत, फूल, अन्न और सच्ची आज़ादी मिले — वही पूरा हिन्दुस्तान है",
          "detail_en": "True India means education, song, blossoms, dignity & freedom for all",
          "accent": "indigo"
        },
        {
          "id": "kl3",
          "label_hi": "3. लीलाधर जगूड़ी (समकालीन कवि)",
          "label_en": "3. Leeladhar Jagoori (Contemporary)",
          "detail_hi": "जन्म 1940 (टिहरी गढ़वाल) · \"अनुभव के आकाश में चाँद\" (साहित्य अकादमी), पद्मश्री",
          "detail_en": "Born 1940 (Uttarakhand) · Sahitya Akademi & Padma Shri laureate",
          "accent": "amber"
        },
        {
          "id": "kl4",
          "label_hi": "4. मेरा ईश्वर (मनुष्यता का स्वाभिमान)",
          "label_en": "4. Mera Ishwar (Human Dignity)",
          "detail_hi": "अन्याय के सामने चुप रहने वाले आडंबरी ईश्वर से असहमति; कर्म, सत्य व न्याय की प्रतिष्ठा",
          "detail_en": "Rejecting meek submission to injustice; honouring human conscience & truth",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "kl1",
          "to": "kl2",
          "label_hi": "जन-स्वप्न",
          "label_en": "People’s dream"
        },
        {
          "from": "kl2",
          "to": "kl3",
          "label_hi": "आधुनिक चेतना",
          "label_en": "Modern conscience"
        },
        {
          "from": "kl3",
          "to": "kl4",
          "label_hi": "मानवीय गरिमा",
          "label_en": "Human dignity"
        }
      ]
    },
    "concept_md_hi": "### कविता 7: पूरा हिन्दुस्तान मिलेगा (केदारनाथ अग्रवाल)\n- **परिचय:** जन्म 1 अप्रैल 1911, कमासिन (बाँदा, उ.प्र.)। प्रगतिवादी काव्यधारा के सशक्त हस्ताक्षर। *अपूर्वा* पर **साहित्य अकादमी पुरस्कार (1986)**।\n- **कविता का भावार्थ:** कवि एक ऐसे स्वतंत्र, समृद्ध और समतामूलक भारत का स्वप्न देखते हैं जहाँ किसी बच्चे की आँखों में भूख या निराशा न हो। कवि विश्वास दिलाते हैं कि जब आज़ादी आम जनता तक पहुँचेगी, तब हर घर में **गीत खिलेंगे, फूल महकेंगे, विद्या का उजाला फैलेगा** और हमें टुकड़ों में बँटा नहीं बल्कि **पूरा हिन्दुस्तान** मिलेगा।\n\n### कविता 8: मेरा ईश्वर (लीलाधर जगूड़ी)\n- **परिचय:** जन्म 1 जुलाई 1940, धंगण (टिहरी गढ़वाल, उत्तराखंड)। समकालीन हिंदी कविता के प्रमुख स्वर; *अनुभव के आकाश में चाँद* पर **साहित्य अकादमी पुरस्कार (1997)** एवं पद्मश्री।\n- **कविता का भावार्थ:** कवि बड़े ही साहसी व व्यंग्यात्मक लहजे में कहते हैं कि *\"मेरा ईश्वर मुझसे नाराज है\"* क्योंकि वह चाहता है कि मैं भी मूर्ति की तरह चुपचाप अन्याय सह लूँ! किंतु कवि स्पष्ट कहते हैं — **\"वह भूल जाता है कि वह ईश्वर है और मैं मनुष्य!\"** अर्थात् मनुष्य का धर्म अन्याय के विरुद्ध बोलना, श्रम करना और आत्मसम्मान के साथ जीना है। यदि ईश्वर इतना रूठा रहे तो कवि उस आडंबरी ईश्वर को छोड़कर जीवंत मानवता को चुनते हैं।",
    "concept_md_en": "### Poem 7: *Poora Hindustan Milega* (Kedarnath Agarwal)\n- Leading progressive poet (1911–2000; Sahitya Akademi 1986 for *Apoorva*). Envisions a truly whole, egalitarian India where education, joy, flowers, songs, and freedom reach every humble home rather than a privileged few.\n\n### Poem 8: *Mera Ishwar* (Leeladhar Jagoori)\n- Celebrated contemporary poet (b. 1940; Sahitya Akademi 1997, Padma Shri). Uses bold irony to critique passive fatalism: his \"God\" is angry because the poet refuses to tolerate injustice silently like a stone idol — asserting that **a human being’s duty is conscience, courage, and active resistance to wrong**.",
    "exam_tip_hi": "ध्यान रखें: *पूरा हिन्दुस्तान मिलेगा* के कवि **केदारनाथ अग्रवाल** हैं (केदारनाथ सिंह नहीं!), और *मेरा ईश्वर* के कवि **लीलाधर जगूड़ी** हैं।",
    "exam_tip_en": "Watch closely: *Poora Hindustan Milega* is by **Kedarnath Agarwal** (not Kedarnath Singh), and *Mera Ishwar* is by **Leeladhar Jagoori**.",
    "glossary_terms": [
      {
        "term_hi": "प्रगतिवाद",
        "term_en": "Progressive Literary Movement",
        "pronunciation_hi": "प्र-ग-ति-वाद",
        "definition_hi": "शोषित, किसान, मजदूर और आम जनता की मुक्ति व समता का पक्षधर आधुनिक हिंदी काव्य आंदोलन।",
        "definition_en": "Modern Hindi literary movement advocating justice and dignity for working people."
      },
      {
        "term_hi": "स्वाभिमान",
        "term_en": "Self-Respect / Dignity",
        "pronunciation_hi": "स्वा-भि-मान",
        "definition_hi": "अन्याय के सामने न झुकने और अपनी मानवीय गरिमा बनाए रखने का भाव।",
        "definition_en": "Refusing to bow to injustice while upholding human dignity."
      }
    ],
    "quick_check": {
      "q_hi": "\"मेरा ईश्वर\" कविता में कवि का ईश्वर उससे नाराज़ क्यों है?",
      "q_en": "In \"Mera Ishwar,\" why is the poet’s God displeased with him?",
      "answer_hi": "क्योंकि कवि अन्याय और शोषण को चुपचाप सहने के बजाय एक सचेत मनुष्य की तरह उसका विरोध करता है।",
      "answer_en": "Because instead of silently enduring injustice, the poet speaks up as a conscientious human being."
    }
  },
  {
    "id": "hin9-8-sec3",
    "order": 3,
    "heading_hi": "3. काव्य खण्ड 2 की काव्य-धाराएँ — छायावाद से समकालीन कविता तक का विकास",
    "heading_en": "3. Literary Evolution Across Poetry Unit 2 — From Chhayavad to Contemporary Verse",
    "analogy_hi": "इन चारों कविताओं को क्रम से पढ़ने पर आप साफ़ देख सकते हैं कि कैसे 1930 की कोमल **व्यक्तिगत करुणा** (महादेवी) और **सौंदर्य-रूपक** (बच्चन) धीरे-धीरे 1950 की **जन-आज़ादी** (केदारनाथ अग्रवाल) और 1980 के **तीखे मानवीय प्रश्न** (लीलाधर जगूड़ी) में बदल गई!",
    "analogy_en": "Reading Poems 5–8 in order traces modern Hindi poetry’s evolution live — from 1930s **tender lyricism** (Mahadevi, Bachchan) to **people’s freedom** (Kedarnath Agarwal) and **sharp humanist questioning** (Leeladhar Jagoori)!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "आधुनिक हिंदी काव्य की चार प्रमुख धाराएँ (काव्य खण्ड 2)",
      "title_en": "Four Modern Hindi Poetic Streams in Poetry Unit 2",
      "events": [
        {
          "year": "1918–1936 (छायावाद)",
          "title_hi": "महादेवी वर्मा — मैं नीर भरी दुख की बदली",
          "title_en": "Mahadevi Verma — Chhayavad",
          "detail_hi": "सूक्ष्म वेदना, प्रकृति के मानवीकरण और करुणापूर्ण आत्मसमर्पण का स्वर्णयुग।",
          "detail_en": "Golden era of subtle emotion, nature personification, and tender compassion.",
          "highlight": true
        },
        {
          "year": "1935–1945 (हालावाद/उत्तर-छायावाद)",
          "title_hi": "हरिवंशराय बच्चन — आ रही रवि की सवारी",
          "title_en": "Harivansh Rai Bachchan — Post-Chhayavad",
          "detail_hi": "सरल, गेय भाषा में व्यक्तिगत संवेदना व तेजस्वी प्रकृति-रूपक।",
          "detail_en": "Melodious accessible Hindi blending vivid nature allegories with reflection."
        },
        {
          "year": "1936–1955 (प्रगतिवाद)",
          "title_hi": "केदारनाथ अग्रवाल — पूरा हिन्दुस्तान मिलेगा",
          "title_en": "Kedarnath Agarwal — Progressivism",
          "detail_hi": "किसान-मजदूर, शिक्षा, आज़ादी और समतामूलक भारत का जनवादी स्वर।",
          "detail_en": "Democratic vision of freedom, education, and dignity for working citizens.",
          "highlight": true
        },
        {
          "year": "1970–वर्तमान (समकालीन कविता)",
          "title_hi": "लीलाधर जगूड़ी — मेरा ईश्वर",
          "title_en": "Leeladhar Jagoori — Contemporary Verse",
          "detail_hi": "छंदमुक्त, सीधी व्यंग्यात्मक भाषा में अन्याय के विरुद्ध मानवीय विवेक की आवाज़।",
          "detail_en": "Free-verse irony challenging passive fatalism and defending human dignity."
        }
      ]
    },
    "concept_md_hi": "### अलंकार व शिल्प का संक्षिप्त परिचय\n- **सांग रूपक (*आ रही रवि की सवारी*):** जहाँ एक बड़े रूपक (सूर्य = विजयी राजा) के सभी अंग (किरण = रथ, फूल = सजा मार्ग, बादल = अनुचर, पक्षी = चारण, चाँद = भिखारी) एक साथ चित्रित हों।\n- **विरोधाभास (*मैं नीर भरी दुख की बदली*):** *\"स्पंदन में चिर निस्पंद बसा, क्रंदन में आहत विश्व हँसा\"* — बाहर से विरोध दिखते हुए भी गहरा सत्य प्रकट होना।\n- **मुक्त छंद (*मेरा ईश्वर*):** बिना तुक-बंदी के भी धारदार विचारों की लय से पाठक को झकझोर देना।",
    "concept_md_en": "### Poetic Devices to Highlight in Exams\n- **Extended Metaphor (*Sang Rupak*):** Bachchan maps every dawn element to a royal procession.\n- **Paradox (*Virodhabhas*):** Mahadevi pairs trembling with eternal stillness and weeping with the world’s smile.\n- **Free Verse (*Mukt Chhand*):** Jagoori uses crisp conversational irony without rhyme.",
    "exam_tip_hi": "यदि परीक्षा में *\"आ रही रवि की सवारी\" में कौन-सा अलंकार प्रमुख है?* पूछा जाए, तो **रूपक (सांग रूपक)** तथा **मानवीकरण** अवश्य लिखें।",
    "exam_tip_en": "Key poetic devices in *Aa Rahi Ravi ki Sawari*: **Extended Metaphor (रूपक)** and **Personification (मानवीकरण)**.",
    "glossary_terms": [
      {
        "term_hi": "सांग रूपक",
        "term_en": "Extended Allegorical Metaphor",
        "pronunciation_hi": "सांग रू-पक",
        "definition_hi": "जब उपमेय पर उपमान के सभी अंगों सहित पूर्ण आरोप किया जाए (रवि की राजसी सवारी)।",
        "definition_en": "Full metaphor mapping every part of an object to another (sunrise as royal parade)."
      },
      {
        "term_hi": "विरोधाभास",
        "term_en": "Paradox",
        "pronunciation_hi": "वि-रो-धा-भास",
        "definition_hi": "जहाँ दो शब्दों में ऊपर से विरोध प्रतीत हो पर गहरा अर्थ संगत हो (क्रंदन में विश्व हँसा)।",
        "definition_en": "Apparent contradiction revealing a deeper poetic truth."
      }
    ],
    "quick_check": {
      "q_hi": "हिंदी साहित्य में \"आधुनिक मीरा\" के नाम से किस कवयित्री को जाना जाता है?",
      "q_en": "Which poetess is celebrated as the \"Modern Mira\" of Hindi literature?",
      "answer_hi": "**महादेवी वर्मा** को।",
      "answer_en": "**Mahadevi Verma**."
    }
  },
  {
    "id": "hin9-8-sec4",
    "order": 4,
    "heading_hi": "4. काव्य खण्ड 2 (कविता 5–8) का संपूर्ण तुलनात्मक चार्ट",
    "heading_en": "4. Complete Revision Matrix for Poems 5–8",
    "analogy_hi": "चारों कविताओं के कवि, जन्म-वर्ष, पुरस्कार और प्रमुख पंक्तियाँ एक साथ याद करने के लिए यह चार्ट अत्यंत उपयोगी है।",
    "analogy_en": "One crisp table uniting all four poets, birth years, major awards, and signature lines.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "काव्य खण्ड 2 (कविता 5–8) — अचूक रिवीजन तालिका",
      "title_en": "Poetry Unit 2 (Poems 5–8) — Quick Revision Table",
      "headers_hi": [
        "कविता",
        "कवि व जन्म",
        "प्रमुख सम्मान / कृति",
        "केंद्रीय भाव"
      ],
      "headers_en": [
        "Poem",
        "Poet & Birth",
        "Award / Famous Work",
        "Core Theme"
      ],
      "rows": [
        {
          "cells_hi": [
            "5. मैं नीर भरी दुख की बदली",
            "महादेवी वर्मा (1907)",
            "1982 ज्ञानपीठ (यामा) · आधुनिक मीरा",
            "करुणा, परोपकार व अनासक्त त्याग"
          ],
          "cells_en": [
            "5. Dukh ki Badali",
            "Mahadevi Verma (1907)",
            "1982 Jnanpith (Yama)",
            "Compassion, empathy & detachment"
          ]
        },
        {
          "cells_hi": [
            "6. आ रही रवि की सवारी",
            "हरिवंशराय बच्चन (1907)",
            "मधुशाला, निशा निमंत्रण, पद्मभूषण",
            "सूर्योदय का राजसी रूपक व समय का चक्र"
          ],
          "cells_en": [
            "6. Ravi ki Sawari",
            "H.R. Bachchan (1907)",
            "Madhushala, Nisha Nimantran",
            "Regal dawn allegory & transient power"
          ]
        },
        {
          "cells_hi": [
            "7. पूरा हिन्दुस्तान मिलेगा",
            "केदारनाथ अग्रवाल (1911)",
            "1986 साहित्य अकादमी (अपूर्वा)",
            "शिक्षा, गीत व समता से परिपूर्ण नया भारत"
          ],
          "cells_en": [
            "7. Poora Hindustan",
            "Kedarnath Agarwal (1911)",
            "1986 Sahitya Akademi (Apoorva)",
            "Free, joyful, egalitarian India"
          ]
        },
        {
          "cells_hi": [
            "8. मेरा ईश्वर",
            "लीलाधर जगूड़ी (1940)",
            "1997 साहित्य अकादमी, पद्मश्री",
            "अन्याय का विरोध व मनुष्य का स्वाभिमान"
          ],
          "cells_en": [
            "8. Mera Ishwar",
            "Leeladhar Jagoori (1940)",
            "1997 Sahitya Akademi, Padma Shri",
            "Resisting injustice & human dignity"
          ]
        }
      ]
    },
    "concept_md_hi": "### अंतिम-मिनट OMR स्मरण सूत्र\n- **1907 की जोड़ी:** महादेवी वर्मा (फर्रुखाबाद) + हरिवंशराय बच्चन (प्रयागराज)।\n- **तीन साहित्य अकादमी/ज्ञानपीठ पुरस्कार:** महादेवी वर्मा (*यामा* — ज्ञानपीठ 1982), केदारनाथ अग्रवाल (*अपूर्वा* — साहित्य अकादमी 1986), लीलाधर जगूड़ी (*अनुभव के आकाश में चाँद* — साहित्य अकादमी 1997)।",
    "concept_md_en": "### Last-Minute OMR Memory Keys\n- **1907 Pair:** Mahadevi Verma + Harivansh Rai Bachchan.\n- **Major National Awards:** Mahadevi (Jnanpith 1982, *Yama*), Kedarnath Agarwal (Sahitya Akademi 1986, *Apoorva*), Leeladhar Jagoori (Sahitya Akademi 1997).",
    "exam_tip_hi": "चारों कविताओं में से कम-से-कम एक सप्रसंग भावार्थ (5 अंक) वार्षिक परीक्षा में अवश्य आता है — महादेवी और बच्चन की पंक्तियाँ सबसे अधिक पूछी जाती हैं।",
    "exam_tip_en": "Mahadevi Verma and Bachchan verses are top favourites for 5-mark poetic explanation questions.",
    "glossary_terms": [
      {
        "term_hi": "यामा",
        "term_en": "Yama (Poetry Anthology)",
        "pronunciation_hi": "या-मा",
        "definition_hi": "महादेवी वर्मा के चार काव्य-संग्रहों का संकलन जिस पर 1982 में ज्ञानपीठ पुरस्कार मिला।",
        "definition_en": "Mahadevi Verma’s acclaimed anthology that won the 1982 Jnanpith Award."
      },
      {
        "term_hi": "हालावाद",
        "term_en": "Halavad Poetic Stream",
        "pronunciation_hi": "हा-ला-वाद",
        "definition_hi": "हरिवंशराय बच्चन द्वारा प्रवर्तित मस्ती, प्रेम और जीवन-उल्लास की काव्यधारा।",
        "definition_en": "Lyrical poetic movement pioneered by Harivansh Rai Bachchan."
      }
    ],
    "quick_check": {
      "q_hi": "हरिवंशराय बच्चन की किस कृति ने उन्हें हिंदी साहित्य में सर्वाधिक लोकप्रिय बनाया?",
      "q_en": "Which landmark poetic work made Harivansh Rai Bachchan a household name across India?",
      "answer_hi": "**मधुशाला (1935)**।",
      "answer_en": "**Madhushala (1935)**."
    }
  },
  {
    "id": "hin9-8-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Paraphrases",
    "analogy_hi": "कविता 5 से 8 तक के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक, अंकदायी उत्तर नीचे दिए जा रहे हैं।",
    "analogy_en": "Complete textbook back-exercise answers and paraphrases for Poems 5 to 8.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 काव्य खण्ड (पाठ 5–8) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Poetry (Ch 5–8) — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "कविता व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Poem & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 5 (महादेवी) · प्र.1: कवयित्री ने स्वयं को \"नीर भरी दुख की बदली\" क्यों कहा है?",
            "क्योंकि जैसे बादल अपने भीतर जल व तड़प रखकर भी संसार को शीतलता और नवजीवन देता है, वैसे ही कवयित्री का जीवन करुणा और परोपकार को समर्पित है।",
            "Like a raincloud carrying water and lightning inside to refresh the earth, her life is dedicated to selfless compassion."
          ],
          "cells_en": [
            "Poem 5 · Q1: Why does Mahadevi call herself a raincloud of sorrow?",
            "स्वयं की पीड़ा सहकर भी संसार को शीतलता व नवजीवन देने के परोपकारी भाव के कारण।",
            "Because she melts in compassion to soothe the world, like a cloud nourishing dry soil."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 (बच्चन) · प्र.1: रवि (सूर्य) की सवारी का स्वागत प्रकृति कैसे करती है?",
            "नव किरणों का रथ सजता है, कलियों-फूलों से मार्ग सजता है, बादल सुनहरी पोशाक पहनते हैं और पक्षी विजय-गीत गाते हैं।",
            "Fresh rays form the chariot, blossoms carpet the path, clouds don golden robes, and birds sing victory hymns."
          ],
          "cells_en": [
            "Poem 6 · Q1: How does nature welcome the sun’s chariot?",
            "किरणों का रथ, फूलों का पथ, स्वर्ण पोशाक धारी बादल व पक्षियों के कीर्तिगान से।",
            "Chariot of rays, flower-strewn path, golden clouds, and birdsong."
          ]
        },
        {
          "cells_hi": [
            "पाठ 6 (बच्चन) · प्र.2: \"रात का राजा खड़ा है राह में बनकर भिखारी\" का भावार्थ क्या है?",
            "कल रात का सम्राट चंद्रमा सूर्योदय होते ही कांतिहीन हो गया — यह सिखाता है कि संसार में कोई भी सत्ता या वैभव स्थायी नहीं रहता।",
            "Last night’s sovereign moon fades at sunrise — teaching that no worldly power or glory is permanent."
          ],
          "cells_en": [
            "Poem 6 · Q2: Explain the moon standing like a beggar.",
            "सूर्योदय पर चंद्रमा का फीका पड़ना सत्ता व समय की क्षणभंगुरता का प्रतीक है।",
            "The fading moon symbolizes the impermanence of power and time."
          ]
        },
        {
          "cells_hi": [
            "पाठ 7 (केदारनाथ) · प्र.1: कवि को कैसा \"पूरा हिन्दुस्तान\" चाहिए?",
            "ऐसा भारत जहाँ गरीबी व भेदभाव न हो, हर घर में शिक्षा, गीत, फूल, अन्न और सच्ची लोकतांत्रिक आज़ादी का उजाला हो।",
            "An India free of poverty and inequality, where learning, songs, food, and true freedom reach every home."
          ],
          "cells_en": [
            "Poem 7 · Q1: What kind of \"Whole India\" does the poet dream of?",
            "भेदभाव-मुक्त भारत जहाँ हर नागरिक को शिक्षा, गीत, अन्न और सच्ची आज़ादी मिले।",
            "An egalitarian India where education, joy, sustenance, and freedom reach all."
          ]
        },
        {
          "cells_hi": [
            "पाठ 8 (जगूड़ी) · प्र.1: कवि ने अपने ईश्वर के साथ क्या संवाद किया है?",
            "कवि कहते हैं कि यदि ईश्वर चाहता है कि मैं चुपचाप अन्याय सह लूँ, तो मैं ऐसा नहीं कर सकता क्योंकि मैं संवेदनशील मनुष्य हूँ, जड़ मूर्ति नहीं।",
            "The poet refuses to tolerate injustice silently like a statue, affirming human conscience and dignity."
          ],
          "cells_en": [
            "Poem 8 · Q1: What dialogue does the poet have with his God?",
            "अन्याय चुपचाप सहने से इनकार कर मनुष्य के विवेक व स्वाभिमान की घोषणा।",
            "Refusing meek silence before injustice and asserting human dignity."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग भावार्थ\n1. **\"विस्तृत नभ का कोई कोना, मेरा न कभी अपना होना / परिचय इतना इतिहास यही, उमड़ी कल थी मिट आज चली।\"** (*मैं नीर भरी दुख की बदली*)\n   - **संदर्भ:** गोधूलि भाग-1, काव्य खण्ड पाठ 5 (महादेवी वर्मा)।\n   - **भावार्थ:** इतने विशाल आकाश में बादल का कोई कोना निजी नहीं होता — वह कल उमड़ता है और आज धरती पर बरसकर मिट जाता है। कवयित्री इसी प्रकार बिना किसी स्वार्थ या अधिकार-भाव के संसार की सेवा कर शांत विदा लेना चाहती हैं।\n2. **\"छोड़कर मैदान भागी तारकों की फौज सारी।\"** (*आ रही रवि की सवारी*)\n   - **भावार्थ:** सूर्य रूपी विजयी सम्राट के आगमन की आहट पाकर ही अंधकार के सैनिक अर्थात् आकाश के सारे तारे मैदान छोड़कर ओझल हो जाते हैं।",
    "concept_md_en": "### Key Poetic Paraphrases\n1. **Mahadevi Verma:** Claiming no corner of the vast sky, the cloud rises yesterday and dissolves in rain today — embodying selfless, egoless service.\n2. **Bachchan:** At the mere approach of the victorious sun, the entire army of night stars flees the battlefield of the sky.",
    "exam_tip_hi": "महादेवी वर्मा की अंतिम दो पंक्तियाँ (*\"परिचय इतना इतिहास यही, उमड़ी कल थी मिट आज चली\"*) अत्यंत महत्वपूर्ण हैं — इन्हें 5-अंकीय उत्तर में उद्धृत करने से अद्भुत प्रभाव पड़ता है।",
    "exam_tip_en": "Quoting Mahadevi’s closing couplet in a 5-mark answer immediately earns examiner appreciation.",
    "glossary_terms": [
      {
        "term_hi": "तारकों की फौज",
        "term_en": "Army of Stars",
        "pronunciation_hi": "ता-र-कों की फ़ौज",
        "definition_hi": "रात्रि के आकाश में फैले तारे जिन्हें कवि ने पराजित सेना के रूप में चित्रित किया है।",
        "definition_en": "Night stars metaphorically portrayed as a retreating army at dawn."
      },
      {
        "term_hi": "अनासक्ति",
        "term_en": "Selfless Detachment",
        "pronunciation_hi": "अ-ना-सक्-ति",
        "definition_hi": "किसी निजी स्वार्थ या अधिकार की कामना किए बिना सेवा-भाव रखना।",
        "definition_en": "Serving selflessly without clinging to possession or ego."
      }
    ],
    "quick_check": {
      "q_hi": "महादेवी वर्मा के अनुसार \"विस्तृत नभ का कोई कोना\" किसका अपना नहीं होता?",
      "q_en": "According to Mahadevi Verma, who owns no corner of the vast sky?",
      "answer_hi": "**बदली (कवयित्री के करुणामय, अनासक्त जीवन)** का।",
      "answer_en": "The **raincloud** (symbolizing the poetess’s detached, selfless life)."
    }
  },
  {
    "id": "hin9-8-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "काव्य खण्ड 2 के सर्वाधिक संभावित OMR और वर्णनात्मक प्रश्न नीचे दिए जा रहे हैं।",
    "analogy_en": "High-yield annual exam question bank for Poems 5–8.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (काव्य 5–8)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Poems 5–8)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"मैं नीर भरी दुख की बदली\" की कवयित्री कौन हैं?",
            "महादेवी वर्मा (आधुनिक मीरा)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who composed \"Main Neer Bhari Dukh ki Badali\"?",
            "Mahadevi Verma (Modern Mira)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"आ रही रवि की सवारी\" कविता के रचनाकार कौन हैं?",
            "हरिवंशराय बच्चन।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Aa Rahi Ravi ki Sawari\"?",
            "Harivansh Rai Bachchan."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"पूरा हिन्दुस्तान मिलेगा\" के कवि कौन हैं?",
            "केदारनाथ अग्रवाल (प्रगतिवादी कवि)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Poora Hindustan Milega\"?",
            "Kedarnath Agarwal."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"मेरा ईश्वर\" कविता के रचयिता कौन हैं?",
            "लीलाधर जगूड़ी।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who authored the poem \"Mera Ishwar\"?",
            "Leeladhar Jagoori."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "रवि की सवारी में बादलों ने कैसी पोशाक पहनी है?",
            "बादलों रूपी अनुचरों ने उगते सूर्य की सुनहरी किरणों की स्वर्ण पोशाक धारण की है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "What attire do the clouds wear in Ravi ki Sawari?",
            "Clouds act as royal attendants dressed in golden robes of sunrise rays."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "\"मैं नीर भरी दुख की बदली\" या \"आ रही रवि की सवारी\" का भावार्थ लिखें।",
            "करुणा-परोपकार व नश्वरता / सूर्योदय का सांग रूपक व चंद्रमा-भिखारी का सत्य।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Write full essence of Mahadevi’s or Bachchan’s poem.",
            "Selfless compassion / Regal sunrise allegory & fleeting power."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *महादेवी वर्मा ने \"क्रंदन में आहत विश्व हँसा\" क्यों कहा है?*\n   - **मॉडल उत्तर:** जैसे बादल के गरजने और बरसने (क्रंदन) से तप्त व प्यासी धरती खिल उठती है, उसी प्रकार कवयित्री की करुणा और वेदना से पीड़ित संसार को सांत्वना व नवजीवन मिलता है।\n2. **प्रश्न:** *लीलाधर जगूड़ी की कविता \"मेरा ईश्वर\" का मुख्य संदेश क्या है?*\n   - **मॉडल उत्तर:** यह कविता पाखंड और भाग्यवादी निष्क्रियता का विरोध करती है और संदेश देती है कि सच्चा मनुष्य अन्याय के विरुद्ध आवाज उठाता है और अपने श्रम व स्वाभिमान से जीवन रचता है।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *Explain \"Krandan mein aahat vishwa hansa.\"* **Ans:** Just as a cloud’s thunderous rain revives parched earth, the poetess’s compassionate sorrow brings solace and joy to a wounded world.\n2. **Q:** *State the core message of \"Mera Ishwar.\"* **Ans:** It rejects fatalistic passivity and affirms that true humanity stands against injustice with courage and self-respect.",
    "exam_tip_hi": "चारों कवियों की धाराएँ याद रखें: महादेवी = **छायावाद**, बच्चन = **हालावाद**, केदारनाथ अग्रवाल = **प्रगतिवाद**, लीलाधर जगूड़ी = **समकालीन कविता**।",
    "exam_tip_en": "Four streams to lock in: Mahadevi = **Chhayavad**, Bachchan = **Halavad**, Kedarnath Agarwal = **Progressivism**, Jagoori = **Contemporary**.",
    "glossary_terms": [
      {
        "term_hi": "बंदीजन / चारण",
        "term_en": "Royal Bards",
        "pronunciation_hi": "बं-दी-जन",
        "definition_hi": "राजा की विजय का यशोगान गाने वाले दरबारी गायक (कविता में पक्षी)।",
        "definition_en": "Court bards singing royal praise (birds in Bachchan’s poem)."
      },
      {
        "term_hi": "भाग्यवादिता",
        "term_en": "Passive Fatalism",
        "pronunciation_hi": "भाग्-य-वा-दि-ता",
        "definition_hi": "अन्याय या कष्ट को भाग्य मानकर चुपचाप सह लेने की निष्क्रिय प्रवृत्ति।",
        "definition_en": "Passively accepting injustice as fate instead of acting."
      }
    ],
    "quick_check": {
      "q_hi": "महादेवी वर्मा को सन् 1982 में किस काव्य-संकलन पर ज्ञानपीठ पुरस्कार मिला था?",
      "q_en": "For which poetry anthology did Mahadevi Verma receive the 1982 Jnanpith Award?",
      "answer_hi": "**यामा** पर।",
      "answer_en": "For **Yama**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "महादेवी वर्मा",
      "fact_hi": "जन्म: 1907 (फर्रुखाबाद) · आधुनिक मीरा · 1982 ज्ञानपीठ (यामा) · कविता: मैं नीर भरी दुख की बदली।",
      "fact_en": "Born 1907 · Modern Mira · 1982 Jnanpith (Yama) · Poem: Main Neer Bhari Dukh ki Badali."
    },
    {
      "tag": "हरिवंशराय बच्चन",
      "fact_hi": "जन्म: 1907 (प्रयागराज) · हालावाद · मधुशाला, निशा निमंत्रण · कविता: आ रही रवि की सवारी (चाँद = रात का राजा/भिखारी)।",
      "fact_en": "Born 1907 · Halavad · Madhushala · Poem: Aa Rahi Ravi ki Sawari (Moon as beggar)."
    },
    {
      "tag": "केदारनाथ अग्रवाल",
      "fact_hi": "जन्म: 1911 (बाँदा, उ.प्र.) · प्रगतिवाद · 1986 साहित्य अकादमी (अपूर्वा) · कविता: पूरा हिन्दुस्तान मिलेगा।",
      "fact_en": "Born 1911 · Progressivism · 1986 Sahitya Akademi (Apoorva) · Poora Hindustan Milega."
    },
    {
      "tag": "लीलाधर जगूड़ी",
      "fact_hi": "जन्म: 1940 (टिहरी गढ़वाल) · समकालीन कविता · 1997 साहित्य अकादमी · कविता: मेरा ईश्वर।",
      "fact_en": "Born 1940 · Contemporary verse · 1997 Sahitya Akademi · Poem: Mera Ishwar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "\"पूरा हिन्दुस्तान मिलेगा\" के कवि को केदारनाथ सिंह लिख देना।",
      "mistake_en": "Writing Kedarnath Singh instead of Kedarnath Agarwal.",
      "fix_hi": "गोधूलि भाग-1 में *पूरा हिन्दुस्तान मिलेगा* के कवि **केदारनाथ अग्रवाल** हैं।",
      "fix_en": "The authentic poet of *Poora Hindustan Milega* is **Kedarnath Agarwal**."
    },
    {
      "mistake_hi": "\"आ रही रवि की सवारी\" में \"रात का राजा\" सूर्य को समझ लेना।",
      "mistake_en": "Mistaking the sun for \"king of the night.\"",
      "fix_hi": "रवि (सूर्य) = दिन का विजयी राजा; **चंद्रमा** = कल रात का राजा जो सुबह भिखारी जैसा फीका खड़ा है।",
      "fix_en": "Sun = victorious king of day; **Moon** = last night’s king standing pale like a beggar."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मैं नीर भरी दुख की बदली — करुणा, परोपकार व भावार्थ",
      "topic_en": "Compassion and full meaning of Mahadevi’s poem",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "आ रही रवि की सवारी — सूर्योदय का सांग रूपक व चंद्रमा-प्रतीक",
      "topic_en": "Extended sunrise metaphor & moon symbolism in Bachchan’s poem",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch8',
  3,
  'छात्र चारों आधुनिक कविताओं की काव्य-धाराओं (छायावाद, हालावाद, प्रगतिवाद, समकालीन) में अंतर कर सकेंगे तथा सांग रूपक, विरोधाभास और जनवादी चेतना के साथ सटीक भावार्थ लिख सकेंगे।',
  'Students will distinguish all four modern poetic streams and write accurate explanations highlighting extended metaphor, paradox, and humanist themes.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "महादेवी वर्मा — \"मैं नीर भरी दुख की बदली\" का सस्वर गायन व करुणा-विश्लेषण",
    "phase_en": "Mahadevi Verma — Expressive Recitation & Compassion Analysis",
    "teacher_action_hi": "गीत का लयबद्ध सस्वर वाचन करें। ब्लैकबोर्ड पर बदली के गुण (जल, गर्जन, वर्षा, नवअंकुर, मिट जाना) को नारी-करुणा से जोड़कर समझाएँ।",
    "teacher_action_en": "Recite the lyric melodiously; map the cloud’s attributes to selfless human compassion on the board.",
    "student_check_hi": "छात्रों से पूछें: \"उमड़ी कल थी मिट आज चली\" का क्या भाव है?",
    "student_check_en": "Ask students to explain the closing line on impermanence and detachment."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "हरिवंशराय बच्चन — \"आ रही रवि की सवारी\" का सांग रूपक चार्ट",
    "phase_en": "Harivansh Rai Bachchan — Extended Sunrise Allegory Chart",
    "teacher_action_hi": "ब्लैकबोर्ड पर सूर्योदय के पाँच रूपक-जोड़े (किरण-रथ, फूल-पथ, बादल-अनुचर, पक्षी-चारण, चाँद-भिखारी) बनाकर कविता का तेजस्वी पाठ कराएँ।",
    "teacher_action_en": "Draw the five royal-procession pairs on the board and lead an energetic recitation.",
    "student_check_hi": "तीन छात्रों से पूछें कि कविता के अंत में कवि का मन क्यों ठिठक जाता है?",
    "student_check_en": "Ask three students why the poet pauses at the poem’s close."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "केदारनाथ अग्रवाल व लीलाधर जगूड़ी — जन-चेतना व मानवीय स्वाभिमान",
    "phase_en": "Kedarnath Agarwal & Leeladhar Jagoori — People’s India & Human Dignity",
    "teacher_action_hi": "दोनों कविताओं का पाठ कर समतामूलक भारत और अन्याय-विरोधी मानवीय विवेक पर संवाद कराएँ। 2M/5M अभ्यास कराएँ।",
    "teacher_action_en": "Read both poems to discuss egalitarian India and active human dignity; guide 2M/5M practice.",
    "student_check_hi": "कक्षा से चारों कवियों की काव्य-धाराएँ और पुरस्कार दोहराएँ।",
    "student_check_en": "Orally review all four poets, their poetic streams, and national awards."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — काव्य खण्ड 2 (कविता 5–8)",
    "heading_en": "Blackboard Master Box — Poetry Unit 2 (Poems 5–8)",
    "points_hi": [
      "5. महादेवी वर्मा (1907) · छायावाद · आधुनिक मीरा · 1982 ज्ञानपीठ (यामा) · मैं नीर भरी दुख की बदली",
      "6. हरिवंशराय बच्चन (1907) · हालावाद · मधुशाला · आ रही रवि की सवारी (सांग रूपक; चाँद = भिखारी)",
      "7. केदारनाथ अग्रवाल (1911) · प्रगतिवाद · अपूर्वा (1986) · पूरा हिन्दुस्तान मिलेगा",
      "8. लीलाधर जगूड़ी (1940) · समकालीन · साहित्य अकादमी (1997) · मेरा ईश्वर (स्वाभिमान)"
    ],
    "points_en": [
      "5. Mahadevi Verma (1907) · Chhayavad · 1982 Jnanpith (Yama) · Dukh ki Badali",
      "6. Harivansh Rai Bachchan (1907) · Halavad · Aa Rahi Ravi ki Sawari (Moon as beggar)",
      "7. Kedarnath Agarwal (1911) · Progressivism · Poora Hindustan Milega",
      "8. Leeladhar Jagoori (1940) · Contemporary · Mera Ishwar (human dignity)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रवि की सवारी रूपक पहचान — 5-मिनट समूह गतिविधि",
    "title_en": "Decode the Sunrise Allegory — 5-Min Group Activity",
    "materials_hi": "चॉक व ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "शिक्षक प्रकृति के तत्व बोलें (सूर्य, किरण, बादल, पक्षी, तारे, चाँद) और छात्र तुरंत बताएँ कि बच्चन की कविता में वे राजसी सवारी के किस पात्र बने हैं।",
    "steps_en": "Teacher names each nature element (sun, rays, clouds, birds, stars, moon) and students call out its royal-procession role."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "चारों कवियों के नाम, जन्म-वर्ष, काव्यधारा और एक-एक प्रमुख कृति की तालिका कॉपी में लिखें।",
    "task_en": "Prepare a table of the four poets, birth years, poetic streams, and major works."
  },
  {
    "level": "BOARD",
    "task_hi": "महादेवी वर्मा के गीत और \"रवि की सवारी\" के अंत पर 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Mahadevi’s raincloud metaphor and the ending of Bachchan’s poem."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"आ रही रवि की सवारी\" कविता के सांग रूपक और दार्शनिक संदेश पर 150 शब्दों का 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark analysis of the extended metaphor and philosophy in \"Aa Rahi Ravi ki Sawari.\""
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि महादेवी की \"दुख की बदली\" निराशावादी कविता है।",
    "misconception_en": "Students view Mahadevi’s poem as pessimistic.",
    "correction_hi": "स्पष्ट करें कि बादल की पीड़ा व वर्षा से धरती में हरियाली और नए अंकुर फूटते हैं — यह निराशा नहीं, बल्कि **करुणा और परोपकार** का उज्ज्वल गीत है।",
    "correction_en": "Clarify that the cloud’s rain brings green life to parched soil — it celebrates selfless compassion, not despair."
  },
  {
    "misconception_hi": "छात्र सोचते हैं कि लीलाधर जगूड़ी नास्तिकता फैला रहे हैं।",
    "misconception_en": "Students misread Jagoori’s poem as mere irreligion.",
    "correction_hi": "बताएँ कि कवि सच्चे मूल्यों के विरोधी नहीं, बल्कि उस भाग्यवादी पाखंड पर व्यंग्य करते हैं जो अन्याय के विरुद्ध बोलने से रोकता है।",
    "correction_en": "Explain that Jagoori critiques fatalistic hypocrisy that silences resistance against injustice."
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
    '10000025-0008-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'महादेवी व बच्चन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'महादेवी वर्मा और हरिवंशराय बच्चन के जन्म-वर्ष, उपनाम व प्रमुख कृतियाँ दोहराएँ।',
    'Recall the birth year, epithets, and key works of Mahadevi Verma and Bachchan.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "महादेवी वर्मा और हरिवंशराय बच्चन — जन्म-वर्ष, काव्यधारा, कविता और प्रमुख कृति बताएँ।",
  "front_en": "Mahadevi Verma & Bachchan — Birth year, poetic stream, poem, and signature work.",
  "back_hi": "महादेवी वर्मा (1907): छायावाद, आधुनिक मीरा, 1982 ज्ञानपीठ (यामा), \"मैं नीर भरी दुख की बदली\" · हरिवंशराय बच्चन (1907): हालावाद, मधुशाला/निशा निमंत्रण, \"आ रही रवि की सवारी\"।",
  "back_en": "Mahadevi (1907): Chhayavad, Modern Mira, 1982 Jnanpith (Yama) · Bachchan (1907): Halavad, Madhushala, Aa Rahi Ravi ki Sawari.",
  "pronunciation_hi": "म-हा-दे-वी वर-मा · ह-रि-वं-श-राय बच्-चन",
  "mnemonic_hi": "ट्रिक: 1907 के दो सितारे — महादेवी की बदली और बच्चन की रवि सवारी!",
  "mnemonic_en": "Tip: Twin stars of 1907 — Mahadevi’s Cloud & Bachchan’s Sun Chariot!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'केदारनाथ व जगूड़ी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'केदारनाथ अग्रवाल और लीलाधर जगूड़ी की कविताओं व संदेश को याद करें।',
    'Recall the poems and core messages of Kedarnath Agarwal and Leeladhar Jagoori.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "केदारनाथ अग्रवाल और लीलाधर जगूड़ी — कविता, काव्यधारा, पुरस्कार व केंद्रीय भाव बताएँ।",
  "front_en": "Kedarnath Agarwal & Leeladhar Jagoori — Poem, stream, award, and central theme.",
  "back_hi": "केदारनाथ अग्रवाल (1911): प्रगतिवाद, \"पूरा हिन्दुस्तान मिलेगा\", साहित्य अकादमी 1986 (अपूर्वा) · लीलाधर जगूड़ी (1940): समकालीन कविता, \"मेरा ईश्वर\", साहित्य अकादमी 1997।",
  "back_en": "Kedarnath Agarwal (1911): Progressivism, Poora Hindustan Milega, Sahitya Akademi 1986 · Leeladhar Jagoori (1940): Contemporary, Mera Ishwar, Sahitya Akademi 1997.",
  "pronunciation_hi": "के-दार-नाथ अ-ग्र-वाल · ली-ला-धर ज-गू-ड़ी",
  "mnemonic_hi": "ट्रिक: अग्रवाल का पूरा हिन्दुस्तान (प्रगतिवाद) · जगूड़ी का मेरा ईश्वर (स्वाभिमान)!",
  "mnemonic_en": "Tip: Agarwal’s Whole India (Progressive) · Jagoori’s My God (Dignity)!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'काव्य 5–8 मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के कवियों को स्तंभ B की सही कविता से मिलाएँ:',
    'Match each poet in Column A with their poem in Column B:',
    NULL, NULL,
    'गोधूलि भाग-1 काव्य खण्ड के पाठ 5 से 8 तक की सही जोड़ियाँ बनाएँ।', 'Pair each poet accurately with Poems 5–8 of Godhuli Part-1.',
    'महादेवी वर्मा = मैं नीर भरी दुख की बदली, हरिवंशराय बच्चन = आ रही रवि की सवारी, केदारनाथ अग्रवाल = पूरा हिन्दुस्तान मिलेगा, लीलाधर जगूड़ी = मेरा ईश्वर।', 'Each pair matches Poetry Unit 2 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "कवियों को उनकी कविताओं से मिलाएँ",
  "instruction_en": "Match poets with their poems",
  "pairs": [
    {
      "id": "h9c8-m1",
      "left_hi": "महादेवी वर्मा",
      "left_en": "Mahadevi Verma",
      "right_hi": "मैं नीर भरी दुख की बदली",
      "right_en": "Main Neer Bhari Dukh ki Badali"
    },
    {
      "id": "h9c8-m2",
      "left_hi": "हरिवंशराय बच्चन",
      "left_en": "Harivansh Rai Bachchan",
      "right_hi": "आ रही रवि की सवारी",
      "right_en": "Aa Rahi Ravi ki Sawari"
    },
    {
      "id": "h9c8-m3",
      "left_hi": "केदारनाथ अग्रवाल",
      "left_en": "Kedarnath Agarwal",
      "right_hi": "पूरा हिन्दुस्तान मिलेगा",
      "right_en": "Poora Hindustan Milega"
    },
    {
      "id": "h9c8-m4",
      "left_hi": "लीलाधर जगूड़ी",
      "left_en": "Leeladhar Jagoori",
      "right_hi": "मेरा ईश्वर",
      "right_en": "Mera Ishwar"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'बच्चन की प्रसिद्ध सूर्योदय-पंक्ति सही क्रम में सजाएँ:',
    'Arrange Bachchan’s famous sunrise verse in exact order:',
    NULL, NULL,
    '"नव किरण" से शुरू कर "सजा है" पर समाप्त करें।', 'Begin with "नव किरण" and finish with "सजा है".',
    'सही पंक्ति: "नव किरण का रथ सजा है कलि कुसुम से पथ सजा है"।', 'Correct line: "नव किरण का रथ सजा है कलि कुसुम से पथ सजा है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "\"आ रही रवि की सवारी\" की आरंभिक पंक्तियाँ सजाएँ",
  "prompt_en": "Assemble the opening lines of \"Aa Rahi Ravi ki Sawari\"",
  "grammar_formula": "दो समानांतर रूपक उपवाक्य (नव किरण का रथ + कलि कुसुम से पथ)",
  "tokens": [
    "नव",
    "किरण",
    "का",
    "रथ",
    "सजा",
    "है",
    "कलि",
    "कुसुम",
    "से",
    "पथ",
    "सजा",
    "है"
  ],
  "distractors": [
    "अँधेरा",
    "टूटा"
  ],
  "correct_sentence": "नव किरण का रथ सजा है कलि कुसुम से पथ सजा है",
  "pronunciation_hi": "नव कि-रण का रथ स-जा है क-लि कु-सुम से पथ स-जा है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'महादेवी वर्मा के गीत का केंद्रीय संदेश सही क्रम में बनाएँ:',
    'Build the sentence capturing Mahadevi Verma’s central poetic message:',
    NULL, NULL,
    '"महादेवी वर्मा" से आरंभ कर "बदली हैं" पर समाप्त करें।', 'Start with "महादेवी वर्मा" and end with "बदली हैं".',
    'सही वाक्य: "महादेवी वर्मा करुणा और परोपकार से भरी दुख की बदली हैं"।', 'Correct sentence: "महादेवी वर्मा करुणा और परोपकार से भरी दुख की बदली हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "महादेवी के गीत के केंद्रीय भाव का वाक्य बनाएँ",
  "prompt_en": "Build the thematic sentence of Mahadevi’s lyric",
  "grammar_formula": "कर्ता (महादेवी वर्मा) + विशेषण पदबंध (करुणा और परोपकार से भरी) + रूपक पूरक",
  "tokens": [
    "महादेवी",
    "वर्मा",
    "करुणा",
    "और",
    "परोपकार",
    "से",
    "भरी",
    "दुख",
    "की",
    "बदली",
    "हैं"
  ],
  "distractors": [
    "स्वार्थ",
    "पत्थर"
  ],
  "correct_sentence": "महादेवी वर्मा करुणा और परोपकार से भरी दुख की बदली हैं",
  "pronunciation_hi": "म-हा-दे-वी वर-मा क-रु-णा और प-रो-प-कार से भ-री दुख की ब-द-ली हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "आ रही रवि की सवारी के अंत में कवि का मन क्यों ठिठक जाता है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "Why does the poet pause at the end of Aa Rahi Ravi ki Sawari?"',
    NULL, NULL,
    'रात के राजा चंद्रमा के भिखारी समान फीके रूप और सत्ता की क्षणभंगुरता का उल्लेख देखें।', 'Select the answer highlighting the fading moon as a beggar and the transience of power.',
    'सूर्योदय के विजय-उत्सव के बीच कल रात का राजा चंद्रमा आज राह में भिखारी की तरह कांतिहीन खड़ा है — यह देखकर कवि को समय व सत्ता की क्षणभंगुरता का बोध होता है।', 'Seeing last night’s sovereign moon reduced to a pale beggar at sunrise reminds the poet that power and time are transient.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: रवि की सवारी का समापन (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Ending of Ravi ki Sawari (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "क्योंकि सुबह अचानक तेज आँधी और बारिश आ जाने से सूर्य छिप गया था।",
      "label_en": "Because a sudden morning storm hid the sun."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि कवि को सूर्योदय का दृश्य बिल्कुल अच्छा नहीं लगा था।",
      "label_en": "Because the poet disliked the sunrise scene."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "क्योंकि तारों की सेना ने सूर्य को युद्ध में पराजित कर दिया था।",
      "label_en": "Because the army of stars defeated the sun in battle."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "कवि सूर्य की विजय पर गीत गाना चाहते हैं, पर कल रात के राजा चंद्रमा को सुबह राह में भिखारी की तरह फीका खड़ा देखकर वे सत्ता और समय की क्षणभंगुरता से ठिठक जाते हैं।",
      "label_en": "Ready to sing of the sun’s triumph, the poet pauses upon seeing last night’s king, the moon, standing faded like a beggar — reflecting on the impermanence of power."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'आधुनिक मीरा पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"मैं नीर भरी दुख की बदली" की कवयित्री महादेवी वर्मा को किस प्रसिद्ध उपनाम से जाना जाता है?',
    'By what famous epithet is Mahadevi Verma known in Hindi literature?',
    $json$[{"key":"A","text_hi":"आधुनिक मीरा","text_en":"Modern Mira"},{"key":"B","text_hi":"भारत कोकिला","text_en":"Nightingale of India"},{"key":"C","text_hi":"राष्ट्रकवयित्री","text_en":"National Poetess"},{"key":"D","text_hi":"छायावादी तुलसी","text_en":"Chhayavadi Tulsi"}]$json$::jsonb, 'A',
    'इनके काव्य में भक्त कवयित्री मीरा जैसी वेदना व करुणा मिलती है।', 'Her lyrical longing echoes the devotion of medieval poetess Mirabai.',
    'महादेवी वर्मा को हिंदी साहित्य में "आधुनिक मीरा" कहा जाता है।', 'Mahadevi Verma is renowned as the "Modern Mira."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'रात का राजा प्रतीक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"आ रही रवि की सवारी" कविता में "रात का राजा" किसे कहा गया है जो सुबह भिखारी बनकर खड़ा है?',
    'In "Aa Rahi Ravi ki Sawari," who is called the "king of the night" standing like a beggar at dawn?',
    $json$[{"key":"A","text_hi":"सूर्य को","text_en":"The Sun"},{"key":"B","text_hi":"चंद्रमा को","text_en":"The Moon"},{"key":"C","text_hi":"बादल को","text_en":"The Cloud"},{"key":"D","text_hi":"पवन को","text_en":"The Wind"}]$json$::jsonb, 'B',
    'सूर्योदय होते ही आकाश में इसकी चाँदनी फीकी पड़ जाती है।', 'Its nocturnal radiance fades pale the moment the sun rises.',
    'हरिवंशराय बच्चन ने सूर्योदय पर कांतिहीन हुए चंद्रमा को "रात का राजा... बनकर भिखारी" कहा है।', 'Bachchan calls the fading moon "king of the night standing like a beggar."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'पूरा हिन्दुस्तान मिलेगा — कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'गोधूलि भाग-1 में संकलित कविता "पूरा हिन्दुस्तान मिलेगा" के रचनाकार कौन हैं?',
    'Who composed the poem "Poora Hindustan Milega" in Godhuli Part-1?',
    $json$[{"key":"A","text_hi":"नागार्जुन","text_en":"Nagarjuna"},{"key":"B","text_hi":"त्रिलोचन","text_en":"Trilochan"},{"key":"C","text_hi":"केदारनाथ अग्रवाल","text_en":"Kedarnath Agarwal"},{"key":"D","text_hi":"राजेश जोशी","text_en":"Rajesh Joshi"}]$json$::jsonb, 'C',
    'वे बाँदा (उ.प्र.) के प्रसिद्ध प्रगतिवादी कवि हैं।', 'He was a celebrated progressive poet from Banda (UP).',
    '"पूरा हिन्दुस्तान मिलेगा" प्रगतिवादी कवि केदारनाथ अग्रवाल की कविता है।', '"Poora Hindustan Milega" was written by Kedarnath Agarwal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'मेरा ईश्वर — कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"मेरा ईश्वर" शीर्षक समकालीन कविता के कवि कौन हैं?',
    'Who is the poet of the contemporary poem "Mera Ishwar"?',
    $json$[{"key":"A","text_hi":"हरिवंशराय बच्चन","text_en":"Harivansh Rai Bachchan"},{"key":"B","text_hi":"विजय कुमार","text_en":"Vijay Kumar"},{"key":"C","text_hi":"सीताकांत महापात्र","text_en":"Sitakant Mahapatra"},{"key":"D","text_hi":"लीलाधर जगूड़ी","text_en":"Leeladhar Jagoori"}]$json$::jsonb, 'D',
    'इन्हें "अनुभव के आकाश में चाँद" के लिए साहित्य अकादमी पुरस्कार मिला।', 'He won the Sahitya Akademi Award for "Anubhav ke Akash mein Chand."',
    'लीलाधर जगूड़ी "मेरा ईश्वर" कविता के रचयिता हैं।', 'Leeladhar Jagoori authored the poem "Mera Ishwar."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'ज्ञानपीठ पुरस्कार यामा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'महादेवी वर्मा को सन् 1982 में उनकी किस प्रसिद्ध कृति के लिए भारतीय ज्ञानपीठ पुरस्कार मिला?',
    'For which renowned anthology did Mahadevi Verma win the 1982 Jnanpith Award?',
    $json$[{"key":"A","text_hi":"यामा","text_en":"Yama"},{"key":"B","text_hi":"नीहार","text_en":"Nihar"},{"key":"C","text_hi":"रश्मि","text_en":"Rashmi"},{"key":"D","text_hi":"दीपशिखा","text_en":"Deepshikha"}]$json$::jsonb, 'A',
    'इसमें उनके चार प्रमुख काव्य-संग्रहों के श्रेष्ठ गीत एक साथ संकलित हैं।', 'This anthology gathers her finest lyrics from four earlier collections.',
    '1982 ई. में महादेवी वर्मा को "यामा" पर ज्ञानपीठ पुरस्कार प्रदान किया गया।', 'Mahadevi Verma received the Jnanpith Award for "Yama" in 1982.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'रवि की सवारी में अनुचर', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"आ रही रवि की सवारी" कविता में स्वर्ण की पोशाक धारण करने वाले "अनुचर" कौन हैं?',
    'In "Aa Rahi Ravi ki Sawari," who are the royal attendants wearing golden robes?',
    $json$[{"key":"A","text_hi":"तारे","text_en":"Stars"},{"key":"B","text_hi":"बादल","text_en":"Clouds"},{"key":"C","text_hi":"पर्वत","text_en":"Mountains"},{"key":"D","text_hi":"नदियाँ","text_en":"Rivers"}]$json$::jsonb, 'B',
    '"बादलों से अनुचरों ने स्वर्ण की पोशाक धारी" पंक्ति स्मरण करें।', 'Recall the line: "Badalon se anucharon ne swarna ki poshak dhari."',
    'उगते सूर्य की सुनहरी किरणों से रंगे बादलों को कवि ने स्वर्ण-पोशाकधारी अनुचर कहा है।', 'Sunlight-tinted clouds are depicted as golden-robed royal attendants.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'केदारनाथ अग्रवाल साहित्य अकादमी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'केदारनाथ अग्रवाल को सन् 1986 ई. में किस काव्य-संग्रह के लिए साहित्य अकादमी पुरस्कार मिला था?',
    'For which poetry collection did Kedarnath Agarwal win the 1986 Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"युग की गंगा","text_en":"Yug ki Ganga"},{"key":"B","text_hi":"नींद के बादल","text_en":"Neend ke Badal"},{"key":"C","text_hi":"अपूर्वा","text_en":"Apoorva"},{"key":"D","text_hi":"लोक और आलोक","text_en":"Lok aur Alok"}]$json$::jsonb, 'C',
    'इसका अर्थ है — "जो पहले कभी न हुआ हो"।', 'The title literally means "unprecedented."',
    'केदारनाथ अग्रवाल को उनके काव्य-संग्रह "अपूर्वा" पर 1986 में साहित्य अकादमी पुरस्कार मिला।', 'Kedarnath Agarwal won the 1986 Sahitya Akademi Award for "Apoorva."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'रवि की सवारी प्रमुख अलंकार', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"आ रही रवि की सवारी" कविता में सूर्योदय के संपूर्ण राजसी वर्णन में कौन-सा अलंकार सर्वाधिक प्रमुख है?',
    'Which figure of speech dominates the complete royal sunrise portrayal in "Aa Rahi Ravi ki Sawari"?',
    $json$[{"key":"A","text_hi":"श्लेष अलंकार","text_en":"Pun (Shlesh)"},{"key":"B","text_hi":"यमक अलंकार","text_en":"Homonym (Yamak)"},{"key":"C","text_hi":"अतिशयोक्ति अलंकार","text_en":"Hyperbole"},{"key":"D","text_hi":"सांग रूपक एवं मानवीकरण","text_en":"Extended Metaphor (Sang Rupak) & Personification"}]$json$::jsonb, 'D',
    'यहाँ सूर्य के साथ-साथ किरण, फूल, बादल, पक्षी व चाँद — सभी पर राजसी सवारी का पूर्ण आरोप है।', 'Every element of dawn is mapped onto a living royal procession.',
    'संपूर्ण कविता सांग रूपक और मानवीकरण अलंकार का श्रेष्ठ उदाहरण है।', 'The poem is a classic example of Extended Metaphor (Sang Rupak) and Personification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'Exam Pool: निशा निमंत्रण संग्रह', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'हरिवंशराय बच्चन की कविता "आ रही रवि की सवारी" उनके किस प्रसिद्ध काव्य-संग्रह से संकलित है?',
    'From which celebrated collection by Harivansh Rai Bachchan is "Aa Rahi Ravi ki Sawari" taken?',
    $json$[{"key":"A","text_hi":"निशा निमंत्रण","text_en":"Nisha Nimantran"},{"key":"B","text_hi":"मधुबाला","text_en":"Madhubala"},{"key":"C","text_hi":"मधुकलश","text_en":"Madhukalash"},{"key":"D","text_hi":"एकांत संगीत","text_en":"Ekant Sangeet"}]$json$::jsonb, 'A',
    'इसके शीर्षक का अर्थ है "रात्रि का बुलावा"।', 'Its title means "Invitation of the Night."',
    '"आ रही रवि की सवारी" हरिवंशराय बच्चन के संग्रह "निशा निमंत्रण" से ली गई है।', 'The poem is included in Bachchan’s classic anthology "Nisha Nimantran."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'Exam Pool: विरोधाभास पंक्ति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"स्पंदन में चिर निस्पंद बसा, क्रंदन में आहत विश्व हँसा" — यह प्रसिद्ध पंक्ति किस कविता की है?',
    '"Spandan mein chir nispand basa, krandan mein aahat vishwa hansa" belongs to which poem?',
    $json$[{"key":"A","text_hi":"पलक पाँवड़े","text_en":"Palak Panwade"},{"key":"B","text_hi":"मैं नीर भरी दुख की बदली","text_en":"Main Neer Bhari Dukh ki Badali"},{"key":"C","text_hi":"मेरा ईश्वर","text_en":"Mera Ishwar"},{"key":"D","text_hi":"समुद्र","text_en":"Samudra"}]$json$::jsonb, 'B',
    'यह छायावादी कवयित्री महादेवी वर्मा का अमर गीत है।', 'Composed by Chhayavadi poetess Mahadevi Verma.',
    'यह पंक्ति महादेवी वर्मा की कविता "मैं नीर भरी दुख की बदली" की है।', 'This famous paradoxical line comes from Mahadevi Verma’s "Main Neer Bhari Dukh ki Badali."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'Exam Pool: मेरा ईश्वर का विरोध', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"मेरा ईश्वर" कविता में लीलाधर जगूड़ी ने किस प्रवृत्ति का व्यंग्यात्मक विरोध किया है?',
    'Which attitude does Leeladhar Jagoori satirically reject in "Mera Ishwar"?',
    $json$[{"key":"A","text_hi":"विज्ञान के अध्ययन का","text_en":"Studying science"},{"key":"B","text_hi":"प्रकृति की रक्षा का","text_en":"Protecting nature"},{"key":"C","text_hi":"अन्याय को चुपचाप सहने वाली निष्क्रिय भाग्यवादिता का","text_en":"Passive fatalism that silently tolerates injustice"},{"key":"D","text_hi":"कविता लिखने का","text_en":"Writing poetry"}]$json$::jsonb, 'C',
    'कवि मनुष्य के विवेक और अन्याय के विरुद्ध बोलने के अधिकार का समर्थन करते हैं।', 'The poet upholds active human conscience against silent submission.',
    'जगूड़ी ने अन्याय के सामने मूक बने रहने वाली निष्क्रियता व आडंबर का विरोध किया है।', 'Jagoori critiques passive submission to injustice and affirms human dignity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'Exam Pool: बच्चन की आत्मकथा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"क्या भूलूँ क्या याद करूँ" किस कवि की चार खण्डों वाली विश्वप्रसिद्ध आत्मकथा का प्रथम भाग है?',
    '"Kya Bhooloon Kya Yaad Karoon" is the opening volume of which poet’s acclaimed four-part autobiography?',
    $json$[{"key":"A","text_hi":"महादेवी वर्मा","text_en":"Mahadevi Verma"},{"key":"B","text_hi":"केदारनाथ अग्रवाल","text_en":"Kedarnath Agarwal"},{"key":"C","text_hi":"अयोध्यासिंह उपाध्याय हरिऔध","text_en":"Hariaudh"},{"key":"D","text_hi":"हरिवंशराय बच्चन","text_en":"Harivansh Rai Bachchan"}]$json$::jsonb, 'D',
    'वे "मधुशाला" और "आ रही रवि की सवारी" के रचनाकार हैं।', 'He also wrote "Madhushala" and "Aa Rahi Ravi ki Sawari."',
    'हरिवंशराय बच्चन की आत्मकथा चार खण्डों में है, जिसका प्रथम खण्ड "क्या भूलूँ क्या याद करूँ" है।', 'Harivansh Rai Bachchan authored the four-volume autobiography opening with "Kya Bhooloon Kya Yaad Karoon."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'कवि केदारनाथ अग्रवाल की कविता "पूरा हिन्दुस्तान मिलेगा" में किस प्रकार के भारत की कल्पना की गई है?',
    'What vision of India is imagined in Kedarnath Agarwal’s poem "Poora Hindustan Milega"?',
    NULL, NULL,
    'आम जनता की खुशहाली, शिक्षा, गीत-आनंद और समतामूलक आज़ादी के दो बिंदु लिखें।', 'Highlight ordinary people’s prosperity, education, joy, and egalitarian freedom.',
    NULL, NULL,
    'प्रगतिवादी कवि **केदारनाथ अग्रवाल** की कविता *पूरा हिन्दुस्तान मिलेगा* एक समतामूलक और खुशहाल भारत का स्वप्न रचती है:
1. **आम जनता का उत्थान:** कवि ऐसा भारत चाहते हैं जहाँ गरीबी, भूख और विषमता समाप्त हो तथा हर मेहनत करने वाले किसान-मजदूर के घर तक समृद्धि पहुँचे।
2. **विद्या, गीत और सच्ची आज़ादी:** जहाँ हर बालक को शिक्षा, फूलों जैसी मुस्कान, लोकगीतों का उल्लास और स्वाभिमानपूर्ण आज़ादी मिले — वही कवि का "पूरा हिन्दुस्तान" है।', 'Progressive poet **Kedarnath Agarwal’s** *Poora Hindustan Milega* envisions an inclusive, joyful India:
1. **Upliftment of Working People:** An India free from hunger and inequality where prosperity reaches every farmer and worker’s home.
2. **Education, Song & True Freedom:** Where every child receives learning, dignity, joy, and genuine democratic freedom — that is the poet’s "whole Hindustan."',
    $json$[{"cue_hi":"गरीबी-भेदभाव का अंत, किसान-मजदूर की समृद्धि","cue_en":"End of poverty; prosperity for working people"},{"cue_hi":"हर घर में शिक्षा, गीत, फूल व सच्ची आज़ादी","cue_en":"Education, song, blossoms & true freedom for all"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समतामूलक समाज व आम जनता के उत्थान का उल्लेख","criterion_en":"Stating egalitarian upliftment of common citizens"},{"step_no":2,"marks":1,"criterion_hi":"विद्या, गीत, उल्लास व सच्ची आज़ादी की कल्पना की व्याख्या","criterion_en":"Explaining the dream of learning, joy, and true freedom"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0008-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch8', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'महादेवी वर्मा की कविता "मैं नीर भरी दुख की बदली" का मूल भावार्थ स्पष्ट करते हुए उसकी काव्यगत विशेषताओं का वर्णन करें।',
    'Explain the central meaning of Mahadevi Verma’s "Main Neer Bhari Dukh ki Badali" and discuss its major poetic features.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: बदली से जीवन की उपमा, करुणा व परोपकार, अनासक्ति व नश्वरता, तथा छायावादी काव्य-शिल्प।', 'Organize in four points: Raincloud metaphor, Selfless compassion, Detachment & impermanence, and Chhayavadi poetic craft.',
    NULL, NULL,
    'छायावाद की प्रमुख स्तंभ एवं "आधुनिक मीरा" **महादेवी वर्मा** का गीत *मैं नीर भरी दुख की बदली* करुणा, त्याग और अनासक्ति का कालजयी काव्य है:
1. **बदली से जीवन का तादात्म्य:** कवयित्री अपने जीवन को जल (करुणा के आँसू) से भरी बदली बताती हैं। जैसे बादल की सार्थकता स्वयं घुलकर प्यासी धरती को तृप्त करने में है, वैसे ही कवयित्री का जीवन संसार के दुख बाँटने में सार्थक होता है।
2. **करुणा और नवसृजन:** *"क्रंदन में आहत विश्व हँसा"* द्वारा वे स्पष्ट करती हैं कि जब बादल बरसता है तो मुरझाए अंकुर फिर हरे हो उठते हैं; इसी प्रकार नारी की संवेदनशीलता व त्याग से समाज को शीतलता और नवजीवन मिलता है।
3. **अनासक्ति और नश्वरता का दर्शन:** *"विस्तृत नभ का कोई कोना, मेरा न कभी अपना होना / उमड़ी कल थी मिट आज चली"* में कवयित्री बिना किसी स्वार्थ या अधिकार-लिप्सा के संसार से शांत विदा लेने का उदात्त भाव व्यक्त करती हैं।
4. **काव्यगत सौंदर्य:** तत्सम-प्रधान कोमल शब्दावली, सांगीतिक गेयता, **रूपक**, **मानवीकरण** और **विरोधाभास** अलंकारों का अद्भुत संयोजन इस गीत को हिंदी छायावाद का शिखर बना देता है।', 'Chhayavad pillar **Mahadevi Verma’s** lyric *Main Neer Bhari Dukh ki Badali* is a timeless anthem of compassion and detachment:
1. **Life as a Raincloud:** Comparing herself to a water-laden cloud, she finds life’s meaning in dissolving selflessly to soothe a thirsty world.
2. **Compassion & Renewal:** Through *"the wounded world smiled amid my weeping,"* she shows how maternal/human empathy revives parched hearts just as rain sprouts fresh seedlings.
3. **Egoless Detachment:** Claiming *"no corner of the vast sky as my own,"* rising yesterday and dissolving today, she embodies pure, non-possessive service.
4. **Poetic Craft:** Melodious Sanskritized diction, lyrical rhythm, **metaphor**, **personification**, and **paradox** elevate the lyric to the summit of Chhayavad poetry.',
    $json$[{"cue_hi":"नीर भरी बदली = करुणा व परोपकार का जीवन","cue_en":"Raincloud = life of compassion & service"},{"cue_hi":"क्रंदन में आहत विश्व हँसा = वर्षा से नवजीवन","cue_en":"Weeping brings renewal like monsoon rain"},{"cue_hi":"विस्तृत नभ का कोई कोना अपना नहीं = अनासक्ति","cue_en":"Owning no corner of the sky = detachment"},{"cue_hi":"शिल्प: छायावाद, गेयता, रूपक व विरोधाभास अलंकार","cue_en":"Craft: Chhayavad lyricism, metaphor & paradox"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"बदली और कवयित्री के जीवन की उपमा का सटीक परिचय","criterion_en":"Accurate exposition of the raincloud metaphor"},{"step_no":2,"marks":1.5,"criterion_hi":"करुणा, परोपकार व \"क्रंदन में विश्व हँसा\" का भावार्थ","criterion_en":"Explaining compassion and renewal imagery"},{"step_no":3,"marks":1,"criterion_hi":"अनासक्ति व जीवन की नश्वरता (\"उमड़ी कल थी मिट आज चली\")","criterion_en":"Highlighting detachment and impermanence"},{"step_no":4,"marks":1,"criterion_hi":"भाषा, गेयता व अलंकार (रूपक/विरोधाभास) का काव्य-सौंदर्य","criterion_en":"Summarizing language, musicality, and poetic devices"}]$json$::jsonb,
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
-- CHAPTER 9: BSEB-9-MIL-HI-CH9 — Kavya 3: Ruko Bachcho (Rajesh Joshi), Nimmo ki Maut par (Vijay Kumar), Samudra (Sitakant Mahapatra) & Kuchh Sawal (Pablo Neruda)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch9',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: काव्य खण्ड 3 (राजेश जोशी, विजय कुमार, महापात्र, नेरुदा)",
  "title_en": "30-Second Mindmap: Poetry Unit 3 (Rajesh Joshi, Vijay Kumar, Mahapatra, Neruda)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-9-root",
    "label_hi": "काव्य खण्ड 3 (कविता 9–12)",
    "label_en": "Poetry Unit 3 (Poems 9–12)",
    "subtitle_hi": "समकालीन भारतीय एवं विश्व कविता की संवेदना",
    "subtitle_en": "Contemporary Indian & World Poetic Conscience"
  },
  "branches": [
    {
      "id": "hin9-9-b1",
      "label_hi": "1. राजेश जोशी (रुको बच्चों)",
      "label_en": "1. Rajesh Joshi (Stop, Children)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-9-b1a",
          "label_hi": "जन्म: 1946 (नरसिंहगढ़, म.प्र.) · 2002 साहित्य अकादमी (दो पंक्तियों के बीच)",
          "label_en": "Born: 1946 (MP) · 2002 Sahitya Akademi Awardee"
        },
        {
          "id": "hin9-9-b1b",
          "label_hi": "सत्ता, पुलिस-न्याय व तेज भागती अमानवीय व्यवस्था पर तीखा व्यंग्य",
          "label_en": "Sharp satire on a speeding, indifferent power structure"
        }
      ]
    },
    {
      "id": "hin9-9-b2",
      "label_hi": "2. विजय कुमार (निम्मो की मौत पर)",
      "label_en": "2. Vijay Kumar (On Nimmo’s Death)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-9-b2a",
          "label_hi": "जन्म: 1948 (मुंबई) · संवेदनशील समकालीन हिंदी कवि",
          "label_en": "Born: 1948 (Mumbai) · Sensitive contemporary Hindi poet"
        },
        {
          "id": "hin9-9-b2b",
          "label_hi": "घरेलू नौकरानी निम्मो की गुमनाम मृत्यु व शहरी मध्यवर्ग की संवेदनहीनता",
          "label_en": "Unmourned death of domestic helper Nimmo & urban apathy"
        }
      ]
    },
    {
      "id": "hin9-9-b3",
      "label_hi": "3. सीताकांत महापात्र (समुद्र)",
      "label_en": "3. Sitakant Mahapatra (The Sea)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-9-b3a",
          "label_hi": "जन्म: 1937 (कटक, ओडिशा) · उड़िया कवि · 1993 ज्ञानपीठ पुरस्कार",
          "label_en": "Born: 1937 (Odisha) · Odia poet · 1993 Jnanpith Awardee"
        },
        {
          "id": "hin9-9-b3b",
          "label_hi": "समुद्र की असीम उदारता व विशालता बनाम मनुष्य का संकीर्ण उपभोक्तावाद",
          "label_en": "Ocean’s boundless generosity vs. narrow human consumerism"
        }
      ]
    },
    {
      "id": "hin9-9-b4",
      "label_hi": "4. पाब्लो नेरुदा (कुछ सवाल)",
      "label_en": "4. Pablo Neruda (Some Questions)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-9-b4a",
          "label_hi": "जन्म: 12 जुलाई 1904 (पराल, चिली) · 1971 साहित्य नोबेल पुरस्कार",
          "label_en": "Born: 12 July 1904 (Chile) · 1971 Nobel Laureate in Literature"
        },
        {
          "id": "hin9-9-b4b",
          "label_hi": "नदियों की मिठास बनाम समुद्र का नमक — विध्वंस, निर्माण व अदम्य जिजीविषा",
          "label_en": "Sweet rivers vs. salty sea — destruction, creation & will to live"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-9-sec1",
    "order": 1,
    "heading_hi": "1. रुको बच्चों (राजेश जोशी) एवं निम्मो की मौत पर (विजय कुमार)",
    "heading_en": "1. Rajesh Joshi’s \"Ruko Bachcho\" & Vijay Kumar’s \"Nimmo ki Maut par\"",
    "analogy_hi": "जब व्यस्त शहर की सड़क पर वीआईपी गाड़ियों का काफिला गुजरता है, तो आम लोगों और बच्चों को रोक दिया जाता है — **राजेश जोशी** इसी दृश्य को *रुको बच्चों* में व्यवस्था के व्यंग्य में बदल देते हैं। वहीं **विजय कुमार** हमें उस गरीब घरेलू कामगार महिला **निम्मो** की याद दिलाते हैं जिसके न होने पर भी किसी फ्लैट की घंटी नहीं रुकती!",
    "analogy_en": "When speeding VIP motorcades halt ordinary schoolkids on city roads, **Rajesh Joshi** turns that sight into biting civic satire in *Ruko Bachcho*. Right beside it, **Vijay Kumar** spotlights **Nimmo**, a poor urban domestic worker whose passing barely interrupts middle-class routines.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "समकालीन सामाजिक यथार्थ — \"रुको बच्चों\" व \"निम्मो की मौत पर\" की संवेदना",
      "title_en": "Contemporary Social Critique in Poems 9 & 10",
      "direction": "LR",
      "steps": [
        {
          "id": "rv1",
          "label_hi": "1. रुको बच्चों (राजेश जोशी)",
          "label_en": "1. Ruko Bachcho (Rajesh Joshi)",
          "detail_hi": "सड़क पार करते बच्चों को रोककर सत्ता, शासन व न्यायालय की रफ्तार पर तीखा व्यंग्य",
          "detail_en": "Satire on an insensitive power machinery rushing past ordinary children",
          "accent": "indigo"
        },
        {
          "id": "rv2",
          "label_hi": "2. बचपन व संवेदना की रक्षा",
          "label_en": "2. Defending Childhood",
          "detail_hi": "यदि समाज बच्चों की सुरक्षा व मासूमियत न बचा सके तो प्रगति खोखली है",
          "detail_en": "Progress is hollow if society fails to protect children’s innocence",
          "accent": "amber"
        },
        {
          "id": "rv3",
          "label_hi": "3. निम्मो की मौत पर (विजय कुमार)",
          "label_en": "3. Nimmo ki Maut par (Vijay Kumar)",
          "detail_hi": "महानगर में चौका-बर्तन करने वाली गरीब निम्मो की गुमनाम बीमारी व मृत्यु",
          "detail_en": "Silent illness and lonely death of urban domestic helper Nimmo",
          "accent": "slate"
        },
        {
          "id": "rv4",
          "label_hi": "4. शहरी संवेदनहीनता का आईना",
          "label_en": "4. Mirror to Urban Apathy",
          "detail_hi": "फ्लैटों के मालिक केवल नए कामगार की चिंता करते हैं, निम्मो के दुख की नहीं",
          "detail_en": "Flat owners worry about replacing chores, not mourning Nimmo’s life",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "rv1",
          "to": "rv2",
          "label_hi": "व्यवस्था-व्यंग्य",
          "label_en": "Civic satire"
        },
        {
          "from": "rv2",
          "to": "rv3",
          "label_hi": "महानगरीय यथार्थ",
          "label_en": "Urban reality"
        },
        {
          "from": "rv3",
          "to": "rv4",
          "label_hi": "करुणा का आह्वान",
          "label_en": "Call for empathy"
        }
      ]
    },
    "concept_md_hi": "### कविता 9: रुको बच्चों (राजेश जोशी)\n- **कवि-परिचय:** जन्म 1946 ई., नरसिंहगढ़ (मध्य प्रदेश)। प्रसिद्ध संग्रह: *एक दिन बोलेंगे पेड़*, *मिट्टी का चेहरा*, *दो पंक्तियों के बीच* (**साहित्य अकादमी पुरस्कार 2002**)।\n- **कविता का मर्म:** कवि सड़क पार करने को उत्सुक बच्चों को सावधान करते हुए कहते हैं — **\"रुको बच्चों!\"** यहाँ सड़क केवल ट्रैफिक नहीं, बल्कि उस तेज व अमानवीय शासन-व्यवस्था का प्रतीक है जहाँ पुलिस, न्यायालय और ताकतवर वर्ग के काफिले आम आदमी व बच्चों की परवाह किए बिना दौड़ते हैं। कविता बचपन की रक्षा और लोकतांत्रिक संवेदनशीलता की वकालत करती है।\n\n### कविता 10: निम्मो की मौत पर (विजय कुमार)\n- **कवि-परिचय:** जन्म 1948 ई., मुंबई। प्रमुख संग्रह: *अदृश्य हो जाएँगी सूखी पत्तियाँ*, *चाहे जिस शक्ल में*।\n- **कविता का मर्म:** **निम्मो** महानगर के अनेक मध्यवर्गीय घरों में चौका-बर्तन करने वाली एक निर्धन, श्रमजीवी स्त्री है। उसकी मृत्यु पर कहीं कोई शोक-सभा नहीं होती, कोई अखबार खबर नहीं छापता; यहाँ तक कि जिन घरों में वह वर्षों काम करती रही, वहाँ भी लोग बस इतना सोचते हैं कि अब बर्तन कौन माँजेगा! यह कविता शहरी मध्यवर्ग की **संवेदनहीनता** पर गहरी चोट करती है और श्रमजीवी वर्ग के प्रति मानवीय सम्मान जगाती है।",
    "concept_md_en": "### Poem 9: *Ruko Bachcho* (Rajesh Joshi)\n- Born 1946 (MP); 2002 Sahitya Akademi winner (*Do Panktiyon ke Beech*). Warns children to pause before a rushing, callous system of power, urging society to safeguard childhood and democratic empathy.\n\n### Poem 10: *Nimmo ki Maut par* (Vijay Kumar)\n- Born 1948 (Mumbai). A devastating portrait of **Nimmo**, a poor domestic helper whose quiet death leaves urban apartment owners inconvenienced rather than grieving — exposing modern urban apathy toward working-class dignity.",
    "exam_tip_hi": "परीक्षा में *निम्मो कौन थी?* (घरेलू नौकरानी/श्रमजीवी स्त्री) और *राजेश जोशी का साहित्य अकादमी संग्रह (दो पंक्तियों के बीच)* — दोनों अत्यंत महत्वपूर्ण OMR प्रश्न हैं।",
    "exam_tip_en": "Key OMR facts: **Nimmo** = urban domestic worker; Rajesh Joshi’s Sahitya Akademi book = **Do Panktiyon ke Beech**.",
    "glossary_terms": [
      {
        "term_hi": "शहरी संवेदनहीनता",
        "term_en": "Urban Emotional Apathy",
        "pronunciation_hi": "शह-री सं-वे-दन-हीन-ता",
        "definition_hi": "महानगरीय भागदौड़ में पड़ोसी या कामगार के दुख-मृत्यु के प्रति उदासीन हो जाना।",
        "definition_en": "Indifference of hurried urban life toward a worker’s pain or passing."
      },
      {
        "term_hi": "प्रतीक-व्यंग्य",
        "term_en": "Symbolic Satire",
        "pronunciation_hi": "प्र-तीक व्यं-ग्य",
        "definition_hi": "सड़क व यातायात जैसे साधारण प्रतीकों से पूरी शासन-व्यवस्था पर कटाक्ष।",
        "definition_en": "Using everyday symbols like traffic to satirize power structures."
      }
    ],
    "quick_check": {
      "q_hi": "कविता \"निम्मो की मौत पर\" में निम्मो किस वर्ग का प्रतिनिधित्व करती है?",
      "q_en": "Which social class does Nimmo represent in \"Nimmo ki Maut par\"?",
      "answer_hi": "महानगरों में कठिन परिश्रम करने वाली **निर्धन घरेलू सहायिका (श्रमजीवी वर्ग)** का।",
      "answer_en": "The **underprivileged urban domestic working class**."
    }
  },
  {
    "id": "hin9-9-sec2",
    "order": 2,
    "heading_hi": "2. समुद्र (सीताकांत महापात्र) एवं कुछ सवाल (पाब्लो नेरुदा)",
    "heading_en": "2. Sitakant Mahapatra’s \"Samudra\" & Pablo Neruda’s \"Kuchh Sawal\"",
    "analogy_hi": "क्या आपने कभी सोचा है कि जब गंगा, कोसी और गंडक जैसी सारी नदियाँ **मीठा पानी** लेकर जाती हैं, तो फिर **समुद्र का पानी खारा** कैसे हो जाता है? चिली के नोबेल विजेता कवि **पाब्लो नेरुदा** *कुछ सवाल* में ऐसे ही बाल-सुलभ पर गहरे दार्शनिक प्रश्न उठाते हैं, और उड़िया कवि **सीताकांत महापात्र** *समुद्र* में प्रकृति की अनंत विशालता दिखाते हैं!",
    "analogy_en": "Have you ever wondered — if rivers like the Ganga and Koshi carry **sweet freshwater**, where does the **ocean get its salt**? Chilean Nobel laureate **Pablo Neruda** raises such deceptively simple, profound questions in *Kuchh Sawal*, paired with **Sitakant Mahapatra’s** awe-inspiring *Samudra*!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "सीताकांत महापात्र (समुद्र) बनाम पाब्लो नेरुदा (कुछ सवाल) — प्रकृति व दर्शन",
      "title_en": "Sitakant Mahapatra (Samudra) vs. Pablo Neruda (Kuchh Sawal) — Nature & Philosophy",
      "headers_hi": [
        "बिंदु",
        "समुद्र (सीताकांत महापात्र)",
        "कुछ सवाल (पाब्लो नेरुदा)"
      ],
      "headers_en": [
        "Aspect",
        "Samudra (Sitakant Mahapatra)",
        "Kuchh Sawal (Pablo Neruda)"
      ],
      "rows": [
        {
          "cells_hi": [
            "कवि व मूल भाषा",
            "सीताकांत महापात्र (1937, कटक) · उड़िया भाषा",
            "पाब्लो नेरुदा (1904, पराल, चिली) · स्पेनिश भाषा"
          ],
          "cells_en": [
            "Poet & Language",
            "Sitakant Mahapatra (1937, Odisha) · Odia",
            "Pablo Neruda (1904, Chile) · Spanish"
          ]
        },
        {
          "cells_hi": [
            "सर्वोच्च सम्मान",
            "1993 ई. — भारतीय ज्ञानपीठ पुरस्कार",
            "1971 ई. — साहित्य का नोबेल पुरस्कार"
          ],
          "cells_en": [
            "Top Honour",
            "1993 Jnanpith Award",
            "1971 Nobel Prize in Literature"
          ]
        },
        {
          "cells_hi": [
            "केंद्रीय प्रतीक",
            "असीम, उदार व शांत-गंभीर समुद्र बनाम स्वार्थी उपभोक्ता मानव",
            "मीठी नदियाँ, खारा समुद्र, बदलती ऋतुएँ व उजाले की ओर बढ़ती जड़ें"
          ],
          "cells_en": [
            "Core Imagery",
            "Vast generous ocean vs. narrow consumerist humanity",
            "Sweet rivers, salty sea, shifting seasons & roots seeking light"
          ]
        },
        {
          "cells_hi": [
            "दार्शनिक संदेश",
            "प्रकृति सबको देती है; मनुष्य को संकीर्ण लोभ त्यागकर उदार बनना चाहिए",
            "विध्वंस और निर्माण साथ-साथ चलते हैं; मनुष्य की जिजीविषा अजेय है"
          ],
          "cells_en": [
            "Core Philosophy",
            "Nature gives endlessly; humans must outgrow narrow greed",
            "Destruction and creation coexist; the human will to live endures"
          ]
        }
      ]
    },
    "concept_md_hi": "### कविता 11: समुद्र (सीताकांत महापात्र)\n- **कवि-परिचय:** जन्म 17 सितंबर 1937, कटक (ओडिशा)। प्रख्यात उड़िया कवि व चिंतक; सन् **1993** में **ज्ञानपीठ पुरस्कार** तथा **पद्मभूषण / पद्मविभूषण** से सम्मानित।\n- **कविता का मर्म:** *समुद्र* में कवि प्रकृति की असीम विशालता, धैर्य और दानशीलता के समक्ष आधुनिक मनुष्य की स्वार्थी व उपभोक्तावादी प्रवृत्ति की तुलना करते हैं। समुद्र सदियों से सब कुछ स्वीकार करता है और सबको जीवन देता है — वह हमें अहंकार त्यागकर विराट हृदय बनने की प्रेरणा देता है।\n\n### कविता 12: कुछ सवाल (पाब्लो नेरुदा)\n- **कवि-परिचय:** जन्म **12 जुलाई 1904**, पराल (**चिली**, दक्षिण अमेरिका)। मूल नाम: **नेफताली रिकार्डो रेयेस बसोआल्टो**। चेकोस्लोवाकिया के कवि यान नेरुदा के सम्मान में उपनाम \"पाब्लो नेरुदा\" रखा। सन् **1971** में **साहित्य का नोबेल पुरस्कार** प्राप्त। प्रसिद्ध कृतियाँ: *कैंटो जनरल*, *रेजिडेंस ऑन अर्थ*, *द बुक ऑफ क्वेश्चंस*।\n- **प्रमुख प्रश्न व भावार्थ:**\n  - *\"यदि सारी नदियाँ मीठी हैं, तो समुद्र अपना नमक कहाँ से पाता है?\"* — यहाँ मीठी नदियाँ जीवन के सृजन व कोमलता की प्रतीक हैं, जबकि समुद्र का खारापन संघर्ष व विध्वंस का; प्रकृति में **ध्वंस और निर्माण** साथ-साथ चलते हैं।\n  - *\"ऋतुओं को कैसे मालूम पड़ता है कि अब चोले बदलने का वक्त आ गया है?\"* — प्रकृति की स्वचालित लय और निरंतर परिवर्तनशीलता का अद्भुत विस्मय। अंततः तमाम बाधाओं के बावजूद **बीजों की जड़ें उजाले की ओर बढ़ती हैं** — यही मनुष्य की अदम्य **जिजीविषा** है।",
    "concept_md_en": "### Poem 11: *Samudra* (Sitakant Mahapatra)\n- Renowned Odia poet (b. 1937, Cuttack; **1993 Jnanpith Award**). Contrasts the sea’s timeless generosity and vastness with humanity’s narrow consumerism, inviting us toward humility and breadth of spirit.\n\n### Poem 12: *Kuchh Sawal* (Pablo Neruda)\n- Chilean Nobel laureate (**1971**; born 12 July 1904 as **Neftali Ricardo Reyes Basoalto**). Framed entirely as wonder-filled questions (*\"If all rivers are sweet, where does the sea get its salt?\"*, *\"How do the seasons know it is time to change their shirts?\"*), the poem reveals the twin natural laws of **destruction and creation** and celebrates humanity’s unbreakable **will to live (Jijivisha)**.",
    "exam_tip_hi": "पाब्लो नेरुदा के तीन सुपर-हिट OMR तथ्य: **देश = चिली**, **नोबेल पुरस्कार = 1971**, **मूल नाम = नेफताली रिकार्डो रेयेस बसोआल्टो**। और सीताकांत महापात्र = **उड़िया कवि, ज्ञानपीठ 1993**।",
    "exam_tip_en": "High-yield OMR facts: Neruda = **Chile, 1971 Nobel, Neftali Ricardo Reyes Basoalto**; Mahapatra = **Odia, 1993 Jnanpith**.",
    "glossary_terms": [
      {
        "term_hi": "जिजीविषा",
        "term_en": "Indomitable Will to Live",
        "pronunciation_hi": "जि-जी-वि-षा",
        "definition_hi": "कठिन परिस्थितियों और विनाश के बीच भी जीवित रहने व नवनिर्माण करने की अदम्य इच्छाशक्ति।",
        "definition_en": "Unbreakable will to survive, hope, and rebuild amid adversity."
      },
      {
        "term_hi": "उपभोक्तावाद",
        "term_en": "Consumerism",
        "pronunciation_hi": "उ-प-भोक्-ता-वाद",
        "definition_hi": "प्रकृति व संसाधनों का केवल स्वार्थपूर्ण उपभोग करने की आधुनिक प्रवृत्ति।",
        "definition_en": "Modern habit of selfishly consuming nature and resources."
      }
    ],
    "quick_check": {
      "q_hi": "\"कुछ सवाल\" कविता के रचयिता पाब्लो नेरुदा किस देश के कवि थे और उन्हें नोबेल पुरस्कार कब मिला?",
      "q_en": "Which country did Pablo Neruda belong to, and when did he win the Nobel Prize?",
      "answer_hi": "वे **चिली** (दक्षिण अमेरिका) के कवि थे; उन्हें सन् **1971** में साहित्य का नोबेल पुरस्कार मिला।",
      "answer_en": "He belonged to **Chile** (South America) and won the Nobel Prize in Literature in **1971**."
    }
  },
  {
    "id": "hin9-9-sec3",
    "order": 3,
    "heading_hi": "3. विश्व-कविता से जुड़ाव और प्रश्न-शैली का सौंदर्य",
    "heading_en": "3. World Poetry Connection & the Art of Questioning",
    "analogy_hi": "बच्चा जब दुनिया को देखता है तो सौ सवाल पूछता है — \"तारे क्यों चमकते हैं? समुद्र खारा क्यों है?\" पाब्लो नेरुदा हमें सिखाते हैं कि **सवाल पूछना बंद मत करो**, क्योंकि सच्ची जिज्ञासा ही विज्ञान और कविता दोनों की जननी है!",
    "analogy_en": "Children instinctively ask a hundred questions — \"Why do stars shine? Why is the sea salty?\" Pablo Neruda teaches us **never to stop questioning**, because curiosity is the mother of both science and poetry!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "पाब्लो नेरुदा की \"कुछ सवाल\" कविता का दार्शनिक द्वंद्व चक्र",
      "title_en": "Philosophical Balance in Pablo Neruda’s \"Kuchh Sawal\"",
      "caption_hi": "प्रकृति में ध्वंस और निर्माण साथ-साथ चलते हैं, पर अंततः जीवन व प्रकाश विजयी होता है",
      "caption_en": "Destruction and creation walk side by side in nature, yet life and light ultimately triumph",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 25,
          "y": 24,
          "width": 175,
          "height": 118,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1D4ED8",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 54,
          "text_hi": "मीठी नदियाँ",
          "text_en": "Sweet Rivers",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 84,
          "text_hi": "जीवन, कोमलता",
          "text_en": "Life & Sweetness",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 110,
          "text_hi": "व सृजन का प्रतीक",
          "text_en": "Symbol of Creation",
          "fill": "#1D4ED8",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 204,
          "y1": 83,
          "x2": 230,
          "y2": 83,
          "stroke": "#0F172A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 234,
          "y": 24,
          "width": 172,
          "height": 118,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 54,
          "text_hi": "प्रकृति के सवाल",
          "text_en": "Questions of Nature",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 84,
          "text_hi": "ऋतुओं का बदलना",
          "text_en": "Changing Seasons",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 110,
          "text_hi": "अदम्य जिजीविषा",
          "text_en": "Unbreakable Hope",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 83,
          "x2": 436,
          "y2": 83,
          "stroke": "#0F172A",
          "strokeWidth": 2.5
        },
        {
          "kind": "rect",
          "x": 440,
          "y": 24,
          "width": 175,
          "height": 118,
          "rx": 10,
          "fill": "#F1F5F9",
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 527,
          "y": 54,
          "text_hi": "खारा समुद्र",
          "text_en": "Salty Sea",
          "fill": "#0F172A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 527,
          "y": 84,
          "text_hi": "कठिन संघर्ष",
          "text_en": "Trials & Hardship",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 527,
          "y": 110,
          "text_hi": "व विध्वंस का बोध",
          "text_en": "Sense of Destruction",
          "fill": "#475569",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 60,
          "y": 164,
          "width": 520,
          "height": 46,
          "rx": 8,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 192,
          "text_hi": "अंतिम सत्य: तमाम बाधाओं के बावजूद बीजों की जड़ें उजाले की ओर बढ़ती हैं!",
          "text_en": "Final Truth: Despite every obstacle, roots of seeds always grow toward the light!",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### चार कविताओं से उभरती वैश्विक मानवीय दृष्टि\n- **राजेश जोशी** (हिंदी), **विजय कुमार** (मुंबई), **सीताकांत महापात्र** (उड़िया) और **पाब्लो नेरुदा** (चिली/स्पेनिश) — इन चार कवियों को साथ रखकर गोधूलि भाग-1 बिहार के विद्यार्थियों को स्थानीय समाज से लेकर **अखिल भारतीय और विश्व साहित्य** की विराट संवेदना से जोड़ता है।",
    "concept_md_en": "### From Local Streets to Global Literature\nUniting Hindi, Odia, and Chilean Spanish poets, Godhuli Part-1 connects Bihar’s students from local civic empathy to pan-Indian and world literary consciousness.",
    "exam_tip_hi": "याद रखें: गोधूलि भाग-1 काव्य खण्ड में **दो अनूदित कविताएँ** हैं — पाठ 11 *समुद्र* (मूल भाषा: **उड़िया**, सीताकांत महापात्र) और पाठ 12 *कुछ सवाल* (मूल भाषा: **स्पेनिश**, पाब्लो नेरुदा)।",
    "exam_tip_en": "Note the two translated poems in Godhuli-1: Poem 11 *Samudra* (from **Odia**) and Poem 12 *Kuchh Sawal* (from **Spanish**).",
    "glossary_terms": [
      {
        "term_hi": "चोले बदलना",
        "term_en": "Changing Garments / Seasons Shifting",
        "pronunciation_hi": "चो-ले ब-दल-ना",
        "definition_hi": "ऋतुओं द्वारा नया रूप व रंग धारण करना (पाब्लो नेरुदा का काव्य-प्रयोग)।",
        "definition_en": "Seasons shifting their robes and colours in Neruda’s poem."
      },
      {
        "term_hi": "अनूदित कविता",
        "term_en": "Translated Poem",
        "pronunciation_hi": "अ-नू-दित क-वि-ता",
        "definition_hi": "किसी अन्य भाषा (जैसे उड़िया या स्पेनिश) से हिंदी में भावानुवादित कविता।",
        "definition_en": "Poem translated into Hindi from another Indian or world language."
      }
    ],
    "quick_check": {
      "q_hi": "गोधूलि भाग-1 काव्य खण्ड की कौन-सी दो कविताएँ अन्य भाषाओं (उड़िया व स्पेनिश) से हिंदी में अनूदित हैं?",
      "q_en": "Which two poems in Godhuli Part-1 are translated into Hindi from Odia and Spanish?",
      "answer_hi": "**समुद्र** (उड़िया — सीताकांत महापात्र) और **कुछ सवाल** (स्पेनिश — पाब्लो नेरुदा)।",
      "answer_en": "**Samudra** (Odia — Sitakant Mahapatra) and **Kuchh Sawal** (Spanish — Pablo Neruda)."
    }
  },
  {
    "id": "hin9-9-sec4",
    "order": 4,
    "heading_hi": "4. संपूर्ण काव्य खण्ड (कविता 1 से 12) का महा-रिवीजन चार्ट",
    "heading_en": "4. Master Revision Table of All 12 Godhuli Part-1 Poems",
    "analogy_hi": "यहाँ गोधूलि भाग-1 काव्य खण्ड की सभी 12 प्रामाणिक कविताएँ और उनके कवि एक ही तालिका में संकलित हैं — परीक्षा के दिन एक नज़र में पूरा काव्य खण्ड दोहराएँ!",
    "analogy_en": "All 12 authentic Godhuli Part-1 poems and poets in one master sheet for effortless exam-morning recall!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 काव्य खण्ड (सभी 12 कविताएँ) — अचूक कवि-काव्यधारा मास्टर सूची",
      "title_en": "Godhuli Part-1 Poetry (All 12 Poems) — Master Poet & Stream Matrix",
      "headers_hi": [
        "पाठ",
        "कविता का शीर्षक",
        "कवि / कवयित्री",
        "धारा / मूल भाषा"
      ],
      "headers_en": [
        "No.",
        "Poem Title",
        "Poet",
        "Stream / Language"
      ],
      "rows": [
        {
          "cells_hi": [
            "1",
            "रैदास के पद",
            "संत रैदास",
            "निर्गुण संत काव्य (ब्रज)"
          ],
          "cells_en": [
            "1",
            "Raidas ke Pad",
            "Sant Raidas",
            "Nirgun Bhakti"
          ]
        },
        {
          "cells_hi": [
            "2",
            "कड़बक (मँझन के पद)",
            "मँझन",
            "सूफी प्रेमाख्यानक (अवधी)"
          ],
          "cells_en": [
            "2",
            "Kadbak",
            "Manjhan",
            "Sufi Awadhi"
          ]
        },
        {
          "cells_hi": [
            "3",
            "गुरु गोविन्द सिंह के पद",
            "गुरु गोविन्द सिंह जी",
            "भक्ति-समता (पटना साहिब)"
          ],
          "cells_en": [
            "3",
            "Guru Gobind Singh ke Pad",
            "Guru Gobind Singh",
            "Bhakti-Equality (Patna)"
          ]
        },
        {
          "cells_hi": [
            "4",
            "पलक पाँवड़े",
            "अयोध्यासिंह उपाध्याय हरिऔध",
            "द्विवेदी युग (खड़ी बोली)"
          ],
          "cells_en": [
            "4",
            "Palak Panwade",
            "Hariaudh",
            "Dwivedi Era (Khari Boli)"
          ]
        },
        {
          "cells_hi": [
            "5",
            "मैं नीर भरी दुख की बदली",
            "महादेवी वर्मा",
            "छायावाद (आधुनिक मीरा)"
          ],
          "cells_en": [
            "5",
            "Main Neer Bhari Dukh ki Badali",
            "Mahadevi Verma",
            "Chhayavad"
          ]
        },
        {
          "cells_hi": [
            "6",
            "आ रही रवि की सवारी",
            "हरिवंशराय बच्चन",
            "हालावाद / उत्तर-छायावाद"
          ],
          "cells_en": [
            "6",
            "Aa Rahi Ravi ki Sawari",
            "Harivansh Rai Bachchan",
            "Halavad"
          ]
        },
        {
          "cells_hi": [
            "7",
            "पूरा हिन्दुस्तान मिलेगा",
            "केदारनाथ अग्रवाल",
            "प्रगतिवाद"
          ],
          "cells_en": [
            "7",
            "Poora Hindustan Milega",
            "Kedarnath Agarwal",
            "Progressivism"
          ]
        },
        {
          "cells_hi": [
            "8",
            "मेरा ईश्वर",
            "लीलाधर जगूड़ी",
            "समकालीन कविता"
          ],
          "cells_en": [
            "8",
            "Mera Ishwar",
            "Leeladhar Jagoori",
            "Contemporary Hindi"
          ]
        },
        {
          "cells_hi": [
            "9",
            "रुको बच्चों",
            "राजेश जोशी",
            "समकालीन व्यंग्य कविता"
          ],
          "cells_en": [
            "9",
            "Ruko Bachcho",
            "Rajesh Joshi",
            "Contemporary Satire"
          ]
        },
        {
          "cells_hi": [
            "10",
            "निम्मो की मौत पर",
            "विजय कुमार",
            "समकालीन सामाजिक कविता"
          ],
          "cells_en": [
            "10",
            "Nimmo ki Maut par",
            "Vijay Kumar",
            "Contemporary Social"
          ]
        },
        {
          "cells_hi": [
            "11",
            "समुद्र",
            "सीताकांत महापात्र",
            "उड़िया (ज्ञानपीठ 1993)"
          ],
          "cells_en": [
            "11",
            "Samudra",
            "Sitakant Mahapatra",
            "Odia (Jnanpith 1993)"
          ]
        },
        {
          "cells_hi": [
            "12",
            "कुछ सवाल",
            "पाब्लो नेरुदा",
            "चिली/स्पेनिश (नोबेल 1971)"
          ],
          "cells_en": [
            "12",
            "Kuchh Sawal",
            "Pablo Neruda",
            "Chile/Spanish (Nobel 1971)"
          ]
        }
      ]
    },
    "concept_md_hi": "### काव्य खण्ड के चार सर्वोच्च राष्ट्रीय व अंतर्राष्ट्रीय पुरस्कार विजेता\n1. **महादेवी वर्मा** — ज्ञानपीठ पुरस्कार (1982, *यामा*)\n2. **सीताकांत महापात्र** — ज्ञानपीठ पुरस्कार (1993)\n3. **पाब्लो नेरुदा** — साहित्य का नोबेल पुरस्कार (1971, चिली)\n4. **केदारनाथ अग्रवाल (1986), लीलाधर जगूड़ी (1997) व राजेश जोशी (2002)** — साहित्य अकादमी पुरस्कार!",
    "concept_md_en": "### Laureates Featured in Godhuli-1 Poetry\n- **Nobel Laureate:** Pablo Neruda (1971).\n- **Jnanpith Laureates:** Mahadevi Verma (1982), Sitakant Mahapatra (1993).\n- **Sahitya Akademi Laureates:** Kedarnath Agarwal (1986), Leeladhar Jagoori (1997), Rajesh Joshi (2002).",
    "exam_tip_hi": "इस 12-कविताओं की मास्टर तालिका को अध्याय 6 की 12-गद्य तालिका के साथ मिलाकर याद कर लें — पूरे गोधूलि भाग-1 के सभी 24 लेखक/कवि मुट्ठी में हो जाएँगे!",
    "exam_tip_en": "Pair this 12-poem sheet with Chapter 6’s 12-prose sheet to master all 24 Godhuli Part-1 authors and poets at once!",
    "glossary_terms": [
      {
        "term_hi": "ज्ञानपीठ पुरस्कार",
        "term_en": "Jnanpith Award",
        "pronunciation_hi": "ज्‍ञान-पीठ पु-रस्-कार",
        "definition_hi": "भारतीय भाषाओं के सर्वश्रेष्ठ साहित्यकारों को दिया जाने वाला सर्वोच्च भारतीय साहित्य सम्मान।",
        "definition_en": "India’s highest literary honour conferred for outstanding writing in Indian languages."
      },
      {
        "term_hi": "प्रश्नात्मक शैली",
        "term_en": "Interrogative Poetic Style",
        "pronunciation_hi": "प्रश्-नात्-मक शै-ली",
        "definition_hi": "सीधे उत्तर थोपने के बजाय गहरे प्रश्न पूछकर पाठक को चिंतनशील बनाने की काव्य-शैली (पाब्लो नेरुदा)।",
        "definition_en": "Poetic technique of posing deep questions to awaken reflection (Pablo Neruda)."
      }
    ],
    "quick_check": {
      "q_hi": "गोधूलि भाग-1 काव्य खण्ड का 12वाँ (अंतिम) पाठ कौन-सा है और उसके कवि कौन हैं?",
      "q_en": "Which is the 12th and final poem of Godhuli Part-1, and who composed it?",
      "answer_hi": "**कुछ सवाल** — कवि: **पाब्लो नेरुदा** (चिली)।",
      "answer_en": "**Kuchh Sawal** — poet: **Pablo Neruda** (Chile)."
    }
  },
  {
    "id": "hin9-9-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-1) के संपूर्ण अभ्यास प्रश्नोत्तर एवं भावार्थ",
    "heading_en": "5. Complete Textbook (Godhuli Part-1) Back-Exercise Solutions & Paraphrases",
    "analogy_hi": "कविता 9 से 12 तक के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक, अंकदायी उत्तर नीचे प्रस्तुत हैं।",
    "analogy_en": "Complete textbook exercise answers and explanations for Poems 9 to 12.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "गोधूलि भाग-1 काव्य खण्ड (पाठ 9–12) — पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Godhuli Part-1 Poetry (Ch 9–12) — Textbook Exercise Solution Matrix",
      "headers_hi": [
        "कविता व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Poem & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "पाठ 9 (राजेश जोशी) · प्र.1: कवि बच्चों को बार-बार \"रुको\" क्यों कहते हैं?",
            "तेज भागती अमानवीय व्यवस्था, सत्ता के काफिलों और संवेदनहीन समाज के खतरों से बच्चों के कोमल बचपन को सचेत व सुरक्षित रखने के लिए।",
            "To alert and protect innocent children from the hazards of a rushing, callous power structure."
          ],
          "cells_en": [
            "Poem 9 · Q1: Why does Rajesh Joshi warn children to stop?",
            "तेज अमानवीय व्यवस्था के खतरों से बचपन को सचेत व सुरक्षित रखने के लिए।",
            "To shield childhood from the dangers of an insensitive, speeding system."
          ]
        },
        {
          "cells_hi": [
            "पाठ 10 (विजय कुमार) · प्र.1: निम्मो की मौत पर फ्लैट वालों की क्या प्रतिक्रिया होती है?",
            "वे निम्मो के दुखद जीवन या मृत्यु पर संवेदना नहीं जताते, बल्कि केवल अपने घर के बर्तन व काम रुक जाने की चिंता करते हैं।",
            "Rather than grieving her hard life or passing, they worry merely about who will do their chores now."
          ],
          "cells_en": [
            "Poem 10 · Q1: How do urban flat owners react to Nimmo’s death?",
            "सहानुभूति के बजाय केवल अपने घरेलू काम रुक जाने की स्वार्थी चिंता।",
            "With cold indifference, worrying only about finding another helper for chores."
          ]
        },
        {
          "cells_hi": [
            "पाठ 11 (महापात्र) · प्र.1: \"समुद्र\" कविता मनुष्य को क्या सीख देती है?",
            "समुद्र की असीम उदारता, विशालता और सहनशीलता से सीखकर मनुष्य को संकीर्ण स्वार्थ व उपभोक्तावाद त्यागना चाहिए।",
            "Learning from the sea’s vastness and generosity, humanity should shed narrow greed and consumerism."
          ],
          "cells_en": [
            "Poem 11 · Q1: What lesson does \"Samudra\" teach humanity?",
            "समुद्र की उदारता से सीखकर संकीर्ण लोभ व उपभोक्तावाद त्यागने की सीख।",
            "To outgrow selfish consumerism by embracing the sea’s generosity."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 (नेरुदा) · प्र.1: नदियों के मीठेपन व समुद्र के खारेपन से कवि क्या संकेत देते हैं?",
            "मीठी नदियाँ सृजन व जीवन की और खारा समुद्र संघर्ष व विध्वंस का प्रतीक है — प्रकृति में दोनों शाश्वत नियम साथ-साथ चलते हैं।",
            "Sweet rivers symbolize creation while the salty sea reflects trials — showing creation and destruction coexist."
          ],
          "cells_en": [
            "Poem 12 · Q1: Explain sweet rivers vs. salty sea in Neruda’s poem.",
            "प्रकृति में सृजन (मीठी नदियाँ) और संघर्ष/ध्वंस (खारा समुद्र) साथ-साथ चलते हैं।",
            "Creation (sweet rivers) and destruction/trials (salty sea) coexist naturally."
          ]
        },
        {
          "cells_hi": [
            "पाठ 12 (नेरुदा) · प्र.2: \"कुछ सवाल\" शीर्षक की सार्थकता स्पष्ट करें।",
            "पूरी कविता प्रश्नात्मक शैली में प्रकृति के रहस्य, परिवर्तन और मानवीय जिजीविषा को गहराई से उजागर करती है, अतः शीर्षक सर्वथा सटीक है।",
            "Structured wholly as wonder-filled questions revealing nature’s laws and resilience, the title is completely apt."
          ],
          "cells_en": [
            "Poem 12 · Q2: Justify the title \"Kuchh Sawal.\"",
            "पूरी कविता प्रश्नात्मक शैली में प्रकृति के रहस्य व जिजीविषा को जगाती है।",
            "Its interrogative form awakens wonder about nature and human resilience."
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रमुख सप्रसंग भावार्थ\n1. **\"यदि सारी नदियाँ मीठी हैं, तो समुद्र अपना नमक कहाँ से पाता है?\"** (*कुछ सवाल — पाब्लो नेरुदा*)\n   - **संदर्भ:** गोधूलि भाग-1, काव्य खण्ड पाठ 12 (चिली कवि पाब्लो नेरुदा)।\n   - **भावार्थ:** ऊपर से बाल-सुलभ दिखने वाला यह प्रश्न जीवन का गहरा सत्य समेटे है — जीवन में केवल मिठास (सृजन) ही नहीं, बल्कि खारापन (कठिनाई, संघर्ष व विध्वंस) भी अनिवार्यतः जुड़ा है। दोनों के संतुलन से ही सृष्टि गतिशील रहती है।\n2. **\"ऋतुओं को कैसे मालूम पड़ता है कि अब चोले बदलने का वक्त आ गया है?\"** (*कुछ सवाल*)\n   - **भावार्थ:** बिना किसी सूचना या घड़ी के प्रकृति का हर मौसम समय पर अपना रूप बदल लेता है — यह प्रकृति की स्वचालित व्यवस्था और निरंतर परिवर्तन के शाश्वत नियम का प्रतीक है।",
    "concept_md_en": "### Key Poetic Explanations\n1. **\"If all rivers are sweet, where does the sea get its salt?\"** (*Kuchh Sawal*): Reveals the eternal balance of sweetness (creation) and saltiness (struggle/destruction) in nature and life.\n2. **\"How do the seasons know when to change their robes?\"** Celebrates nature’s self-regulating rhythm of continual renewal.",
    "exam_tip_hi": "पाब्लो नेरुदा की *कुछ सवाल* के दोनों उद्धरण लगभग हर वर्ष लघु उत्तरीय (2 अंक) या सप्रसंग व्याख्या (5 अंक) में पूछे जाते हैं — इन्हें पक्का याद कर लें।",
    "exam_tip_en": "Both quoted questions from Neruda’s *Kuchh Sawal* are prime annual exam 2M/5M prompts — memorize their symbolism cleanly.",
    "glossary_terms": [
      {
        "term_hi": "विध्वंस व निर्माण",
        "term_en": "Destruction and Creation",
        "pronunciation_hi": "विध्-वंस व निर्-माण",
        "definition_hi": "प्रकृति की दो सह-अस्तित्व वाली प्रक्रियाएँ — पुराना टूटना और नया सृजन होना।",
        "definition_en": "Nature’s twin coexisting forces of decay and renewal."
      },
      {
        "term_hi": "उपेक्षित मृत्यु",
        "term_en": "Unmourned / Neglected Passing",
        "pronunciation_hi": "उ-पेक-षित मृत्-यु",
        "definition_hi": "बिना किसी सहानुभूति या चर्चा के किसी निर्धन श्रमजीवी का संसार से विदा हो जाना (निम्मो)।",
        "definition_en": "Passing of a poor worker unnoticed by an indifferent society (Nimmo)."
      }
    ],
    "quick_check": {
      "q_hi": "पाब्लो नेरुदा का मूल (जन्म का) नाम क्या था?",
      "q_en": "What was Pablo Neruda’s original birth name?",
      "answer_hi": "**नेफताली रिकार्डो रेयेस बसोआल्टो**।",
      "answer_en": "**Neftali Ricardo Reyes Basoalto**."
    }
  },
  {
    "id": "hin9-9-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "काव्य खण्ड 3 के उच्च-आवृत्ति OMR और 2M/5M प्रश्न नीचे संकलित हैं।",
    "analogy_en": "High-yield annual exam question bank for Poems 9–12.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (काव्य 9–12)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Poems 9–12)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"रुको बच्चों\" कविता के कवि कौन हैं?",
            "राजेश जोशी।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Ruko Bachcho\"?",
            "Rajesh Joshi."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"निम्मो की मौत पर\" के रचनाकार कौन हैं?",
            "विजय कुमार।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who wrote \"Nimmo ki Maut par\"?",
            "Vijay Kumar."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "\"समुद्र\" कविता के कवि सीताकांत महापात्र किस भाषा के कवि हैं?",
            "उड़िया भाषा के (1993 ज्ञानपीठ पुरस्कार)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which language does Sitakant Mahapatra write in?",
            "Odia (1993 Jnanpith laureate)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "पाब्लो नेरुदा किस देश के कवि थे और उन्हें नोबेल कब मिला?",
            "चिली (दक्षिण अमेरिका) · नोबेल पुरस्कार: 1971।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Pablo Neruda’s country and Nobel Prize year?",
            "Chile (South America) · Nobel Prize: 1971."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "निम्मो कौन थी और उसकी मृत्यु हमें क्या सोचने पर विवश करती है?",
            "महानगर में घरेलू काम करने वाली गरीब स्त्री; उसकी उपेक्षित मृत्यु शहरी संवेदनहीनता पर प्रहार करती है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Who was Nimmo and what does her death highlight?",
            "A poor urban domestic worker whose unmourned passing exposes middle-class apathy."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "\"कुछ सवाल\" कविता का केंद्रीय भाव या \"निम्मो की मौत पर\" का सामाजिक संदेश लिखें।",
            "मीठी नदियाँ-खारा समुद्र, ध्वंस-निर्माण व जिजीविषा / श्रमजीवी वर्ग के प्रति करुणा व सम्मान।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Core theme of \"Kuchh Sawal\" OR Social message of \"Nimmo.\"",
            "Creation-destruction & resilience / Empathy for urban workers."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *पाब्लो नेरुदा को किस प्रसिद्ध कवि के नाम से अपना उपनाम \"नेरुदा\" चुनने की प्रेरणा मिली?*\n   - **मॉडल उत्तर:** चिली के कवि नेफताली रिकार्डो रेयेस बसोआल्टो ने चेकोस्लोवाकिया के प्रसिद्ध जन-कवि **यान नेरुदा (Jan Neruda)** के सम्मान में अपना साहित्यिक उपनाम \"पाब्लो नेरुदा\" रखा।\n2. **प्रश्न:** *सीताकांत महापात्र ने \"समुद्र\" के माध्यम से आधुनिक मानव को क्या चेतावनी दी है?*\n   - **मॉडल उत्तर:** कवि चेताते हैं कि यदि मनुष्य केवल स्वार्थी उपभोग के लिए प्रकृति का दोहन करता रहा, तो वह प्रकृति की उदारता और अपने मानवीय सौंदर्य दोनों को खो बैठेगा।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *How did Pablo Neruda choose his pen name?* **Ans:** Born Neftali Ricardo Reyes Basoalto, he adopted \"Pablo Neruda\" in homage to Czech poet **Jan Neruda**.\n2. **Q:** *What warning does Sitakant Mahapatra convey through \"Samudra\"?* **Ans:** Selfish over-exploitation of nature erodes both ecological harmony and humanity’s own spiritual grace.",
    "exam_tip_hi": "अंतिम चार कवियों की जन्मभूमि याद रखें: राजेश जोशी = **म.प्र.**, विजय कुमार = **मुंबई**, सीताकांत महापात्र = **ओडिशा**, पाब्लो नेरुदा = **चिली**।",
    "exam_tip_en": "Lock in origins of Poems 9–12: Rajesh Joshi = **MP**, Vijay Kumar = **Mumbai**, Mahapatra = **Odisha**, Neruda = **Chile**.",
    "glossary_terms": [
      {
        "term_hi": "चेकोस्लोवाकिया",
        "term_en": "Czechoslovakia (Historic European Nation)",
        "pronunciation_hi": "चे-कोस्-लो-वा-कि-या",
        "definition_hi": "मध्य यूरोप का ऐतिहासिक देश जहाँ के कवि यान नेरुदा से पाब्लो नेरुदा ने उपनाम अपनाया।",
        "definition_en": "Central European homeland of poet Jan Neruda, namesake of Pablo Neruda."
      },
      {
        "term_hi": "मानवीय गरिमा",
        "term_en": "Human Dignity",
        "pronunciation_hi": "मा-न-वीय ग-रि-मा",
        "definition_hi": "हर व्यक्ति — चाहे गरीब हो या श्रमजीवी — के समान आदर व संवेदना का अधिकार।",
        "definition_en": "Inherent right of every person, rich or poor, to empathy and respect."
      }
    ],
    "quick_check": {
      "q_hi": "सीताकांत महापात्र को सन् 1993 में किस सर्वोच्च भारतीय साहित्य सम्मान से नवाज़ा गया?",
      "q_en": "Which highest Indian literary honour did Sitakant Mahapatra receive in 1993?",
      "answer_hi": "**भारतीय ज्ञानपीठ पुरस्कार (1993)**।",
      "answer_en": "The **Jnanpith Award (1993)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "राजेश जोशी",
      "fact_hi": "जन्म: 1946 (नरसिंहगढ़, म.प्र.) · कविता: रुको बच्चों · 2002 साहित्य अकादमी (दो पंक्तियों के बीच)।",
      "fact_en": "Born 1946 (MP) · Poem: Ruko Bachcho · 2002 Sahitya Akademi."
    },
    {
      "tag": "विजय कुमार",
      "fact_hi": "जन्म: 1948 (मुंबई) · कविता: निम्मो की मौत पर · विषय: घरेलू सहायिका की उपेक्षित मृत्यु व शहरी संवेदनहीनता।",
      "fact_en": "Born 1948 (Mumbai) · Poem: Nimmo ki Maut par · Urban apathy toward domestic workers."
    },
    {
      "tag": "सीताकांत महापात्र",
      "fact_hi": "जन्म: 1937 (कटक, ओडिशा) · मूल भाषा: उड़िया · 1993 ज्ञानपीठ पुरस्कार · कविता: समुद्र।",
      "fact_en": "Born 1937 (Odisha) · Odia poet · 1993 Jnanpith · Poem: Samudra."
    },
    {
      "tag": "पाब्लो नेरुदा",
      "fact_hi": "जन्म: 12 जुलाई 1904 (पराल, चिली) · मूल नाम: नेफताली रिकार्डो रेयेस बसोआल्टो · 1971 साहित्य नोबेल · कविता: कुछ सवाल।",
      "fact_en": "Born 1904 (Chile) · Original name: Neftali Ricardo Reyes Basoalto · 1971 Nobel · Kuchh Sawal."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र सीताकांत महापात्र की मूल भाषा बंगाली या हिंदी लिख देते हैं।",
      "mistake_en": "Misidentifying Sitakant Mahapatra’s original language.",
      "fix_hi": "सीताकांत महापात्र प्रख्यात **उड़िया (ओड़िया)** कवि हैं।",
      "fix_en": "Sitakant Mahapatra is an acclaimed **Odia** poet."
    },
    {
      "mistake_hi": "पाब्लो नेरुदा का देश स्पेन या रूस लिख देना।",
      "mistake_en": "Writing Spain or Russia as Pablo Neruda’s country.",
      "fix_hi": "पाब्लो नेरुदा दक्षिण अमेरिकी देश **चिली (Chile)** के महान कवि थे (भाषा: स्पेनिश)।",
      "fix_en": "Pablo Neruda belonged to **Chile** in South America (writing in Spanish)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "पाब्लो नेरुदा की \"कुछ सवाल\" — मीठी नदियाँ बनाम खारा समुद्र व जिजीविषा",
      "topic_en": "Neruda’s \"Kuchh Sawal\" — rivers vs. sea & human resilience",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "\"निम्मो की मौत पर\" में शहरी मध्यवर्गीय संवेदनहीनता",
      "topic_en": "Urban middle-class apathy in \"Nimmo ki Maut par\"",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch9',
  3,
  'छात्र समकालीन भारतीय व विश्व कविता की सामाजिक-दार्शनिक संवेदना को समझ सकेंगे तथा संपूर्ण गोधूलि भाग-1 काव्य खण्ड (12 कविताएँ) का समग्र रिवीजन कर सकेंगे।',
  'Students will appreciate contemporary Indian and global poetic voices and consolidate complete mastery over all 12 Godhuli Part-1 poems.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "रुको बच्चों एवं निम्मो की मौत पर — संवेदनशील सामाजिक पाठ",
    "phase_en": "Ruko Bachcho & Nimmo ki Maut par — Empathetic Social Reading",
    "teacher_action_hi": "दोनों कविताओं का संवेदनशील पठन करें। ब्लैकबोर्ड पर राजेश जोशी के व्यवस्था-व्यंग्य और विजय कुमार की निम्मो के माध्यम से श्रमजीवी वर्ग के सम्मान पर चर्चा कराएँ।",
    "teacher_action_en": "Read both poems expressively; discuss civic responsibility and dignity of domestic workers.",
    "student_check_hi": "छात्रों से पूछें: \"हमारे घर या आस-पास काम करने वाले श्रमजीवियों के प्रति हमारा व्यवहार कैसा होना चाहिए?\"",
    "student_check_en": "Ask students how we should treat domestic and community workers with everyday dignity."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "समुद्र (महापात्र) एवं कुछ सवाल (पाब्लो नेरुदा) — प्रकृति व विश्व-चिंतन",
    "phase_en": "Samudra & Kuchh Sawal — Nature & World Literature",
    "teacher_action_hi": "विश्व मानचित्र पर चिली (दक्षिण अमेरिका) व भारत में ओडिशा दिखाकर दोनों कवियों का परिचय दें। नेरुदा के \"मीठी नदियाँ बनाम खारा समुद्र\" प्रश्न पर कक्षा संवाद कराएँ।",
    "teacher_action_en": "Locate Odisha and Chile for context; lead an inquiry discussion on Neruda’s sweet rivers vs. salty sea question.",
    "student_check_hi": "तीन छात्रों से नेरुदा का देश, नोबेल वर्ष (1971) और महापात्र की भाषा (उड़िया) पूछें।",
    "student_check_en": "Cold-call three students for Neruda’s country, Nobel year (1971), and Mahapatra’s language (Odia)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "संपूर्ण काव्य खण्ड (12 कविताएँ) महा-क्विज़ एवं 5M उत्तर-अभ्यास",
    "phase_en": "All 12 Poems Master Quiz & 5-Mark Writing Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर 12 कवियों की त्वरित मिलान तालिका कराकर \"कुछ सवाल\" पर 5-अंकीय मॉडल उत्तर लिखवाएँ।",
    "teacher_action_en": "Conduct a rapid 12-poet matching drill on the board and guide a 5-mark answer on \"Kuchh Sawal.\"",
    "student_check_hi": "प्रत्येक छात्र की कॉपी में 12 कविताओं व कवियों की शुद्ध सूची जाँचें।",
    "student_check_en": "Inspect every student’s notebook for the accurate 12-poem master list."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — काव्य खण्ड 3 (कविता 9–12)",
    "heading_en": "Blackboard Master Box — Poetry Unit 3 (Poems 9–12)",
    "points_hi": [
      "9. राजेश जोशी (1946, म.प्र.) · रुको बच्चों · 2002 साहित्य अकादमी (दो पंक्तियों के बीच)",
      "10. विजय कुमार (1948, मुंबई) · निम्मो की मौत पर · घरेलू सहायिका व शहरी संवेदनहीनता",
      "11. सीताकांत महापात्र (1937, ओडिशा) · समुद्र · उड़िया कवि · 1993 ज्ञानपीठ पुरस्कार",
      "12. पाब्लो नेरुदा (1904, चिली) · कुछ सवाल · 1971 नोबेल · ध्वंस-निर्माण व अदम्य जिजीविषा"
    ],
    "points_en": [
      "9. Rajesh Joshi (1946, MP) · Ruko Bachcho · 2002 Sahitya Akademi",
      "10. Vijay Kumar (1948, Mumbai) · Nimmo ki Maut par · Urban apathy",
      "11. Sitakant Mahapatra (1937, Odisha) · Samudra · Odia · 1993 Jnanpith",
      "12. Pablo Neruda (1904, Chile) · Kuchh Sawal · 1971 Nobel · Will to live"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "नेरुदा की तरह मेरा एक सवाल — 5-मिनट सृजनात्मक गतिविधि",
    "title_en": "Ask a Wonder Question Like Neruda — 5-Min Creative Activity",
    "materials_hi": "केवल नोटबुक और चॉक",
    "materials_en": "Notebooks and chalk",
    "steps_hi": "प्रत्येक छात्र प्रकृति से जुड़ा एक सुंदर काव्यात्मक सवाल (जैसे \"बादल अपना रंग सूर्यास्त से कैसे उधार लेते हैं?\") लिखकर कक्षा में सुनाए — इससे प्रश्नात्मक शैली तुरंत आत्मसात हो जाती है।",
    "steps_en": "Each student composes and shares one poetic nature question in Neruda’s style to internalize the interrogative craft."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "गोधूलि भाग-1 काव्य खण्ड की सभी 12 कविताओं और कवियों की संपूर्ण सूची कॉपी में लिखकर याद करें।",
    "task_en": "Write and memorize the full 12-poem and poet list of Godhuli Part-1."
  },
  {
    "level": "BOARD",
    "task_hi": "\"निम्मो की मौत पर\" और \"मीठी नदियाँ बनाम खारा समुद्र\" पर 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers on \"Nimmo ki Maut par\" and Neruda’s rivers-vs-sea metaphor."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"पाब्लो नेरुदा की कविता कुछ सवाल में प्रकृति के विध्वंस-निर्माण और मानवीय जिजीविषा का चित्रण\" पर 150 शब्दों में 5-अंकीय उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark analysis of destruction, creation, and human resilience in Neruda’s \"Kuchh Sawal.\""
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"कुछ सवाल\" को विज्ञान की भूगोल-प्रश्नोत्तरी समझ लेते हैं।",
    "misconception_en": "Students read \"Kuchh Sawal\" literally as a geography quiz.",
    "correction_hi": "स्पष्ट करें कि नेरुदा के सवाल वैज्ञानिक तथ्य पूछने के लिए नहीं, बल्कि जीवन के संघर्ष (खारापन), सृजन (मिठास), परिवर्तन और जिजीविषा के काव्यात्मक प्रतीक हैं।",
    "correction_en": "Clarify that Neruda’s questions are poetic symbols of struggle, creation, change, and resilience — not literal textbook queries."
  },
  {
    "misconception_hi": "छात्र पाब्लो नेरुदा को भारतीय कवि समझ लेते हैं।",
    "misconception_en": "Students assume Pablo Neruda is an Indian poet.",
    "correction_hi": "बताएँ कि वे दक्षिण अमेरिकी देश **चिली** के विश्वप्रसिद्ध स्पेनिश कवि थे जिन्हें 1971 में साहित्य का नोबेल पुरस्कार मिला।",
    "correction_en": "Clarify he was a world-renowned Chilean Spanish poet who won the 1971 Nobel Prize."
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
    '10000025-0009-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'राजेश जोशी व विजय कुमार फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    '"रुको बच्चों" और "निम्मो की मौत पर" के कवियों और केंद्रीय विषयों को दोहराएँ।',
    'Recall the poets and central themes of "Ruko Bachcho" and "Nimmo ki Maut par."',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "रुको बच्चों व निम्मो की मौत पर — दोनों कविताओं के कवि, जन्म-स्थान और मूल सामाजिक विषय बताएँ।",
  "front_en": "Ruko Bachcho & Nimmo ki Maut par — Poets, origins, and core social themes.",
  "back_hi": "रुको बच्चों: राजेश जोशी (1946, म.प्र.; साहित्य अकादमी 2002) — अमानवीय व्यवस्था पर व्यंग्य व बचपन की सुरक्षा · निम्मो की मौत पर: विजय कुमार (1948, मुंबई) — घरेलू सहायिका की उपेक्षित मृत्यु व शहरी संवेदनहीनता।",
  "back_en": "Ruko Bachcho: Rajesh Joshi (1946, MP) — satire on callous system · Nimmo ki Maut par: Vijay Kumar (1948, Mumbai) — unmourned domestic worker & urban apathy.",
  "pronunciation_hi": "रा-जेश जो-शी · वि-जय कु-मार · निम्-मो",
  "mnemonic_hi": "ट्रिक: जोशी ने बच्चों को रोका · विजय कुमार ने निम्मो की करुणा लिखी!",
  "mnemonic_en": "Tip: Joshi warned children · Vijay Kumar mourned Nimmo!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'महापात्र व नेरुदा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सीताकांत महापात्र और पाब्लो नेरुदा की भाषा, देश व सर्वोच्च पुरस्कार याद करें।',
    'Recall the languages, origins, and top awards of Sitakant Mahapatra and Pablo Neruda.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "समुद्र (सीताकांत महापात्र) व कुछ सवाल (पाब्लो नेरुदा) — मूल भाषा, देश/राज्य और सर्वोच्च सम्मान बताएँ।",
  "front_en": "Samudra & Kuchh Sawal — Original language, origin, and highest honour.",
  "back_hi": "सीताकांत महापात्र: कटक (ओडिशा), उड़िया भाषा, 1993 ज्ञानपीठ पुरस्कार · पाब्लो नेरुदा: पराल (चिली), स्पेनिश भाषा, मूल नाम नेफताली रिकार्डो रेयेस बसोआल्टो, 1971 नोबेल पुरस्कार।",
  "back_en": "Sitakant Mahapatra: Odisha, Odia, 1993 Jnanpith · Pablo Neruda: Chile, Spanish, born Neftali Ricardo Reyes Basoalto, 1971 Nobel Prize.",
  "pronunciation_hi": "सी-ता-कांत म-हा-पा-त्र · पाब्-लो ने-रु-दा",
  "mnemonic_hi": "ट्रिक: महापात्र (उड़िया, 1993 ज्ञानपीठ) · नेरुदा (चिली, 1971 नोबेल)!",
  "mnemonic_en": "Tip: Mahapatra (Odia, 1993 Jnanpith) · Neruda (Chile, 1971 Nobel)!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'काव्य 9–12 मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के कवियों को स्तंभ B की सही कविता से मिलाएँ:',
    'Match each poet in Column A with their poem in Column B:',
    NULL, NULL,
    'काव्य खण्ड के अंतिम चार पाठ (9–12) की सटीक जोड़ियाँ मिलाएँ।', 'Pair the final four poems (9–12) of Godhuli Part-1 accurately.',
    'राजेश जोशी = रुको बच्चों, विजय कुमार = निम्मो की मौत पर, सीताकांत महापात्र = समुद्र, पाब्लो नेरुदा = कुछ सवाल।', 'All four pairs match Poetry Unit 3 accurately.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "कविता 9 से 12 के कवि और शीर्षक मिलाएँ",
  "instruction_en": "Match Poets and Titles for Poems 9–12",
  "pairs": [
    {
      "id": "h9c9-m1",
      "left_hi": "राजेश जोशी",
      "left_en": "Rajesh Joshi",
      "right_hi": "रुको बच्चों",
      "right_en": "Ruko Bachcho"
    },
    {
      "id": "h9c9-m2",
      "left_hi": "विजय कुमार",
      "left_en": "Vijay Kumar",
      "right_hi": "निम्मो की मौत पर",
      "right_en": "Nimmo ki Maut par"
    },
    {
      "id": "h9c9-m3",
      "left_hi": "सीताकांत महापात्र",
      "left_en": "Sitakant Mahapatra",
      "right_hi": "समुद्र (उड़िया से अनूदित)",
      "right_en": "Samudra (translated from Odia)"
    },
    {
      "id": "h9c9-m4",
      "left_hi": "पाब्लो नेरुदा",
      "left_en": "Pablo Neruda",
      "right_hi": "कुछ सवाल (चिली, नोबेल 1971)",
      "right_en": "Kuchh Sawal (Chile, Nobel 1971)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'पाब्लो नेरुदा की कविता "कुछ सवाल" का प्रसिद्ध प्रश्न सही क्रम में सजाएँ:',
    'Arrange Pablo Neruda’s iconic question from "Kuchh Sawal" in order:',
    NULL, NULL,
    '"यदि सारी" से आरंभ कर "पाता है" पर समाप्त करें।', 'Begin with "यदि सारी" and conclude with "पाता है".',
    'सही वाक्य: "यदि सारी नदियाँ मीठी हैं तो समुद्र अपना नमक कहाँ से पाता है"।', 'Correct sentence: "यदि सारी नदियाँ मीठी हैं तो समुद्र अपना नमक कहाँ से पाता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "नेरुदा की प्रसिद्ध काव्य-पंक्ति क्रमबद्ध बनाएँ",
  "prompt_en": "Assemble Neruda’s famous poetic question",
  "grammar_formula": "मिश्र प्रश्नवाचक वाक्य: यदि (शर्त) + तो (मुख्य प्रश्नवाचक उपवाक्य)",
  "tokens": [
    "यदि",
    "सारी",
    "नदियाँ",
    "मीठी",
    "हैं",
    "तो",
    "समुद्र",
    "अपना",
    "नमक",
    "कहाँ",
    "से",
    "पाता",
    "है"
  ],
  "distractors": [
    "शक्कर",
    "पर्वत"
  ],
  "correct_sentence": "यदि सारी नदियाँ मीठी हैं तो समुद्र अपना नमक कहाँ से पाता है",
  "pronunciation_hi": "य-दि सा-री न-दि-याँ मी-ठी हैं तो स-मु-द्र अप-ना न-मक क-हाँ से पा-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'विजय कुमार की कविता का सामाजिक संदेश सही क्रम में बनाएँ:',
    'Assemble the social message sentence of Vijay Kumar’s poem:',
    NULL, NULL,
    '"निम्मो की" से शुरू कर "दिखाती है" पर समाप्त करें।', 'Start with "निम्मो की" and finish with "दिखाती है".',
    'सही वाक्य: "निम्मो की मौत पर कविता शहरी मध्यवर्ग की संवेदनहीनता दिखाती है"।', 'Correct sentence: "निम्मो की मौत पर कविता शहरी मध्यवर्ग की संवेदनहीनता दिखाती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "निम्मो की मौत पर कविता का मूल भाव बनाएँ",
  "prompt_en": "Build the central theme of Nimmo ki Maut par",
  "grammar_formula": "कर्ता (निम्मो की मौत पर कविता) + संबंध पदबंध + कर्म (संवेदनहीनता) + क्रिया",
  "tokens": [
    "निम्मो",
    "की",
    "मौत",
    "पर",
    "कविता",
    "शहरी",
    "मध्यवर्ग",
    "की",
    "संवेदनहीनता",
    "दिखाती",
    "है"
  ],
  "distractors": [
    "उदारता",
    "त्योहार"
  ],
  "correct_sentence": "निम्मो की मौत पर कविता शहरी मध्यवर्ग की संवेदनहीनता दिखाती है",
  "pronunciation_hi": "निम्-मो की मौत पर क-वि-ता शह-री म-ध्य-वर्ग की सं-वे-दन-हीन-ता दि-खा-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "मीठी नदियाँ और खारे समुद्र के प्रश्न द्वारा पाब्लो नेरुदा प्रकृति के किस सत्य की ओर संकेत करते हैं?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "What truth of nature does Neruda highlight through sweet rivers and the salty sea?"',
    NULL, NULL,
    'सृजन (मीठी नदियाँ) और विध्वंस/संघर्ष (खारा समुद्र) के सह-अस्तित्व वाला उत्तर चुनें।', 'Pick the answer highlighting the coexistence of creation (sweet rivers) and trials/destruction (salty sea).',
    'मीठी नदियाँ जीवन व सृजन की तथा खारा समुद्र संघर्ष व विध्वंस का प्रतीक है — कवि बताते हैं कि प्रकृति में ध्वंस और निर्माण दोनों शाश्वत नियम साथ-साथ चलते हैं।', 'Sweet rivers symbolize creation while the salty sea reflects trials/destruction — showing both forces coexist eternally in nature.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: पाब्लो नेरुदा के \"कुछ सवाल\" (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Pablo Neruda’s \"Kuchh Sawal\" (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "मीठी नदियाँ जीवन और सृजन (निर्माण) की प्रतीक हैं, जबकि समुद्र का खारापन संघर्ष व विध्वंस का बोध कराता है — कवि स्पष्ट करते हैं कि प्रकृति में ध्वंस और निर्माण साथ-साथ चलते हैं।",
      "label_en": "Sweet rivers symbolize life and creation, while the salty sea reflects struggle and destruction — revealing that creation and destruction coexist eternally in nature."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "कवि केवल यह कहना चाहते हैं कि समुद्र का पानी पीने योग्य नहीं होता और नदियों का पानी पीना चाहिए।",
      "label_en": "The poet only wants to say seawater is undrinkable."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "कवि को भूगोल का ज्ञान नहीं था इसलिए उन्होंने यह साधारण प्रश्न पूछ लिया।",
      "label_en": "The poet lacked geography knowledge and asked a random question."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "समुद्र में नमक के कारखाने लगे हुए हैं इसलिए वह खारा रहता है।",
      "label_en": "The sea is salty because salt factories operate inside it."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'रुको बच्चों — कवि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"रुको बच्चों" शीर्षक समकालीन कविता के रचनाकार कौन हैं?',
    'Who is the poet of the contemporary poem "Ruko Bachcho"?',
    $json$[{"key":"A","text_hi":"राजेश जोशी","text_en":"Rajesh Joshi"},{"key":"B","text_hi":"विजय कुमार","text_en":"Vijay Kumar"},{"key":"C","text_hi":"लीलाधर जगूड़ी","text_en":"Leeladhar Jagoori"},{"key":"D","text_hi":"केदारनाथ अग्रवाल","text_en":"Kedarnath Agarwal"}]$json$::jsonb, 'A',
    'इन्हें "दो पंक्तियों के बीच" पर 2002 का साहित्य अकादमी पुरस्कार मिला।', 'He won the 2002 Sahitya Akademi Award for "Do Panktiyon ke Beech."',
    'राजेश जोशी "रुको बच्चों" कविता के कवि हैं।', 'Rajesh Joshi authored "Ruko Bachcho."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'निम्मो परिचय', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'विजय कुमार की कविता "निम्मो की मौत पर" में निम्मो कौन थी?',
    'In Vijay Kumar’s "Nimmo ki Maut par," who was Nimmo?',
    $json$[{"key":"A","text_hi":"एक प्रसिद्ध अभिनेत्री","text_en":"A famous actress"},{"key":"B","text_hi":"महानगर के घरों में काम करने वाली गरीब घरेलू सहायिका","text_en":"A poor urban domestic worker"},{"key":"C","text_hi":"विद्यालय की प्रधानाध्यापिका","text_en":"A school principal"},{"key":"D","text_hi":"एक राजकुमारी","text_en":"A princess"}]$json$::jsonb, 'B',
    'वह फ्लैटों में चौका-बर्तन कर अपनी जीविका चलाती थी।', 'She earned her living doing household chores in city apartments.',
    'निम्मो महानगर में घरेलू काम करने वाली निर्धन श्रमजीवी महिला थी जिसकी मृत्यु पर समाज उदासीन रहा।', 'Nimmo was a poor domestic helper whose death met urban indifference.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'सीताकांत महापात्र मूल भाषा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"समुद्र" कविता के ज्ञानपीठ पुरस्कार विजेता कवि सीताकांत महापात्र मूलतः किस भाषा के कवि हैं?',
    'In which Indian language does Jnanpith laureate Sitakant Mahapatra originally write?',
    $json$[{"key":"A","text_hi":"मराठी","text_en":"Marathi"},{"key":"B","text_hi":"तमिल","text_en":"Tamil"},{"key":"C","text_hi":"उड़िया (ओड़िया)","text_en":"Odia"},{"key":"D","text_hi":"पंजाबी","text_en":"Punjabi"}]$json$::jsonb, 'C',
    'उनका जन्म ओडिशा के कटक क्षेत्र में हुआ था।', 'He was born in Cuttack, Odisha.',
    'सीताकांत महापात्र प्रख्यात उड़िया कवि हैं जिन्हें 1993 में ज्ञानपीठ पुरस्कार मिला।', 'Sitakant Mahapatra is a celebrated Odia poet and 1993 Jnanpith laureate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'पाब्लो नेरुदा देश', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"कुछ सवाल" कविता के विश्वप्रसिद्ध कवि पाब्लो नेरुदा किस देश के निवासी थे?',
    'To which country did world-renowned poet Pablo Neruda ("Kuchh Sawal") belong?',
    $json$[{"key":"A","text_hi":"फ्रांस","text_en":"France"},{"key":"B","text_hi":"रूस","text_en":"Russia"},{"key":"C","text_hi":"जर्मनी","text_en":"Germany"},{"key":"D","text_hi":"चिली (दक्षिण अमेरिका)","text_en":"Chile (South America)"}]$json$::jsonb, 'D',
    'उनका जन्म 12 जुलाई 1904 को दक्षिण अमेरिका के पराल शहर में हुआ था।', 'He was born in Parral, South America, on 12 July 1904.',
    'पाब्लो नेरुदा दक्षिण अमेरिकी देश चिली के महान स्पेनिश कवि थे।', 'Pablo Neruda was the legendary Chilean poet of South America.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'पाब्लो नेरुदा नोबेल वर्ष', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पाब्लो नेरुदा को साहित्य का नोबेल पुरस्कार किस वर्ष प्रदान किया गया था?',
    'In which year was Pablo Neruda awarded the Nobel Prize in Literature?',
    $json$[{"key":"A","text_hi":"1971 ई.","text_en":"1971"},{"key":"B","text_hi":"1913 ई.","text_en":"1913"},{"key":"C","text_hi":"1950 ई.","text_en":"1950"},{"key":"D","text_hi":"1993 ई.","text_en":"1993"}]$json$::jsonb, 'A',
    'यह भारत-पाक 1971 युद्ध वाला ही वर्ष था।', 'He won the Nobel in the early 1970s — specifically 1971.',
    'पाब्लो नेरुदा को सन् 1971 में साहित्य के नोबेल पुरस्कार से सम्मानित किया गया।', 'Pablo Neruda received the Nobel Prize in Literature in 1971.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'सीताकांत महापात्र सम्मान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"समुद्र" के कवि सीताकांत महापात्र को सन् 1993 में भारत का कौन-सा सर्वोच्च साहित्य सम्मान मिला?',
    'Which highest Indian literary honour did Sitakant Mahapatra win in 1993?',
    $json$[{"key":"A","text_hi":"दादा साहब फाल्के पुरस्कार","text_en":"Dadasaheb Phalke Award"},{"key":"B","text_hi":"भारतीय ज्ञानपीठ पुरस्कार","text_en":"Jnanpith Award"},{"key":"C","text_hi":"अर्जुन पुरस्कार","text_en":"Arjuna Award"},{"key":"D","text_hi":"शांति स्वरूप भटनागर पुरस्कार","text_en":"Shanti Swarup Bhatnagar Prize"}]$json$::jsonb, 'B',
    'यही सर्वोच्च साहित्य पुरस्कार 1982 में महादेवी वर्मा को भी मिला था।', 'The same highest Indian literary award won by Mahadevi Verma in 1982.',
    'सीताकांत महापात्र को 1993 में भारतीय ज्ञानपीठ पुरस्कार से सम्मानित किया गया।', 'Sitakant Mahapatra received India’s highest literary honour, the Jnanpith Award, in 1993.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'राजेश जोशी साहित्य अकादमी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"रुको बच्चों" के कवि राजेश जोशी को किस काव्य-संग्रह के लिए साहित्य अकादमी पुरस्कार मिला था?',
    'For which poetry collection did Rajesh Joshi win the Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"कैंटो जनरल","text_en":"Canto General"},{"key":"B","text_hi":"यामा","text_en":"Yama"},{"key":"C","text_hi":"दो पंक्तियों के बीच","text_en":"Do Panktiyon ke Beech"},{"key":"D","text_hi":"मधुशाला","text_en":"Madhushala"}]$json$::jsonb, 'C',
    'इसके शीर्षक में "दो पंक्तियों" का उल्लेख है।', 'Its title means "Between Two Lines."',
    'राजेश जोशी को 2002 में "दो पंक्तियों के बीच" के लिए साहित्य अकादमी पुरस्कार मिला।', 'Rajesh Joshi won the 2002 Sahitya Akademi Award for "Do Panktiyon ke Beech."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'नेरुदा मूल नाम', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'चिली के महान कवि पाब्लो नेरुदा का वास्तविक (मूल) जन्म नाम क्या था?',
    'What was Chilean poet Pablo Neruda’s original birth name?',
    $json$[{"key":"A","text_hi":"लियो निकोलायेविच","text_en":"Leo Nikolayevich"},{"key":"B","text_hi":"पाब्लो पिकासो","text_en":"Pablo Picasso"},{"key":"C","text_hi":"यान नेरुदा","text_en":"Jan Neruda"},{"key":"D","text_hi":"नेफताली रिकार्डो रेयेस बसोआल्टो","text_en":"Neftali Ricardo Reyes Basoalto"}]$json$::jsonb, 'D',
    'उन्होंने चेक कवि यान नेरुदा के नाम पर अपना उपनाम "पाब्लो नेरुदा" चुना था।', 'He later adopted "Neruda" in honour of Czech poet Jan Neruda.',
    'पाब्लो नेरुदा का मूल नाम नेफताली रिकार्डो रेयेस बसोआल्टो था।', 'Pablo Neruda was born Neftali Ricardo Reyes Basoalto.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'Exam Pool: कुछ सवाल की शैली', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पाब्लो नेरुदा की कविता "कुछ सवाल" मुख्यतः किस काव्य-शैली में रची गई है?',
    'In which distinct poetic style is Pablo Neruda’s "Kuchh Sawal" composed?',
    $json$[{"key":"A","text_hi":"प्रश्नात्मक शैली (लगातार दार्शनिक प्रश्न)","text_en":"Interrogative style (series of wonder-filled questions)"},{"key":"B","text_hi":"दोहा-चौपाई (कड़बक) शैली","text_en":"Awadhi Kadbak style"},{"key":"C","text_hi":"दरबारी वीरगाथा शैली","text_en":"Courtly heroic ballad style"},{"key":"D","text_hi":"पत्र-संवाद शैली","text_en":"Epistolary letter style"}]$json$::jsonb, 'A',
    'कविता का शीर्षक ही इसकी शैली का सीधा संकेत देता है।', 'The poem’s very title points directly to its style.',
    'पूरी कविता प्रश्नात्मक शैली में प्रकृति के गूढ़ नियमों और जीवन की जिजीविषा को उजागर करती है।', 'The poem unfolds entirely through evocative questions.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'Exam Pool: समुद्र कविता का विरोध', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"समुद्र" कविता में सीताकांत महापात्र ने प्रकृति की विशालता की तुलना मनुष्य की किस प्रवृत्ति से की है?',
    'In "Samudra," against what human tendency does Sitakant Mahapatra contrast the ocean’s generosity?',
    $json$[{"key":"A","text_hi":"संगीत-प्रेम से","text_en":"Love for music"},{"key":"B","text_hi":"संकीर्ण स्वार्थ और उपभोक्तावादी प्रवृत्ति से","text_en":"Narrow selfishness and consumerism"},{"key":"C","text_hi":"खेल-कूद की रुचि से","text_en":"Interest in sports"},{"key":"D","text_hi":"चित्रकला के शौक से","text_en":"Passion for painting"}]$json$::jsonb, 'B',
    'आधुनिक मनुष्य प्रकृति से केवल लेना चाहता है, देना नहीं।', 'Modern humans seek endless consumption without gratitude.',
    'कवि समुद्र की असीम उदारता के सामने मनुष्य की स्वार्थी उपभोक्तावादी प्रवृत्ति को उजागर करते हैं।', 'Mahapatra contrasts the sea’s vastness with narrow human consumerism.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'Exam Pool: नेरुदा का अंतर्राष्ट्रीय सम्मान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'पाब्लो नेरुदा को पाब्लो पिकासो और पॉल रॉब्सन के साथ किस प्रसिद्ध अंतर्राष्ट्रीय सम्मान से नवाज़ा गया था?',
    'Alongside Pablo Picasso and Paul Robeson, which international prize did Pablo Neruda receive?',
    $json$[{"key":"A","text_hi":"बुकर्स पुरस्कार","text_en":"Booker Prize"},{"key":"B","text_hi":"पुलित्ज़र पुरस्कार","text_en":"Pulitzer Prize"},{"key":"C","text_hi":"अंतर्राष्ट्रीय शांति पुरस्कार","text_en":"International Peace Prize"},{"key":"D","text_hi":"रेमन मैग्सेसे पुरस्कार","text_en":"Ramon Magsaysay Award"}]$json$::jsonb, 'C',
    'यह विश्व शांति और मानवता के समर्थन में दिया गया सम्मान था।', 'An award honouring global peace and human solidarity.',
    'पाब्लो नेरुदा को पिकासो और पॉल रॉब्सन के साथ अंतर्राष्ट्रीय शांति पुरस्कार (1950) प्रदान किया गया था।', 'Neruda shared the 1950 International Peace Prize with Picasso and Paul Robeson.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'Exam Pool: रुको बच्चों का केंद्रीय लक्ष्य', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"रुको बच्चों" कविता में राजेश जोशी ने किस प्रकार की व्यवस्था पर व्यंग्य किया है?',
    'What kind of system does Rajesh Joshi satirize in "Ruko Bachcho"?',
    $json$[{"key":"A","text_hi":"गाँव की पंचायत खेल प्रतियोगिता पर","text_en":"Village sports tournaments"},{"key":"B","text_hi":"प्राचीन नालंदा विश्वविद्यालय पर","text_en":"Ancient Nalanda University"},{"key":"C","text_hi":"वसंत ऋतु के फूलों पर","text_en":"Spring blossoms"},{"key":"D","text_hi":"तेज रफ्तार, संवेदनहीन सत्ता-शासन और अमानवीय व्यवस्था पर","text_en":"A speeding, insensitive power structure and dehumanized system"}]$json$::jsonb, 'D',
    'ऐसा तंत्र जो आम नागरिकों व बच्चों की सुरक्षा के प्रति बेपरवाह है।', 'A system indifferent to ordinary citizens and children’s safety.',
    'राजेश जोशी ने तेज भागती अमानवीय शासन-व्यवस्था और सत्ता-काफिलों पर करारा व्यंग्य किया है।', 'Rajesh Joshi satirizes an insensitive, rushing power machinery.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'विजय कुमार की कविता "निम्मो की मौत पर" महानगरों की किस कड़वी सच्चाई को उजागर करती है?',
    'What bitter truth of metropolitan life does Vijay Kumar expose in "Nimmo ki Maut par"?',
    NULL, NULL,
    'घरेलू श्रमजीवी की उपेक्षित मृत्यु और शहरी मध्यवर्ग की स्वार्थी उदासीनता का उल्लेख करें।', 'Mention the unmourned death of a domestic worker and urban middle-class indifference.',
    NULL, NULL,
    'विजय कुमार की कविता *निम्मो की मौत पर* महानगरीय जीवन की अत्यंत कड़वी सच्चाई उजागर करती है:
1. **श्रमजीवी वर्ग की उपेक्षा:** निम्मो अनेक घरों में चौका-बर्तन कर लोगों का जीवन सुगम बनाती रही, किंतु उसकी बीमारी और मृत्यु पर कहीं कोई सच्चा शोक या चर्चा नहीं होती।
2. **शहरी मध्यवर्गीय संवेदनहीनता:** फ्लैटों के निवासी उसकी मृत्यु पर दुख मनाने के बजाय केवल यह सोचकर परेशान होते हैं कि अब उनके घर का काम कौन करेगा — यह मानवीय संवेदना के क्षरण का तीखा यथार्थ है।', 'Vijay Kumar’s *Nimmo ki Maut par* lays bare a harsh reality of city life:
1. **Neglect of Domestic Workers:** Though Nimmo spent her life serving numerous households, her illness and passing evoke no genuine mourning.
2. **Urban Middle-Class Apathy:** Apartment owners worry only about who will wash dishes next rather than feeling sorrow for a fellow human being.',
    $json$[{"cue_hi":"निम्मो = घरेलू सहायिका की गुमनाम मृत्यु","cue_en":"Nimmo = unmourned domestic helper"},{"cue_hi":"फ्लैट वालों को दुख नहीं, केवल काम रुकने की चिंता","cue_en":"Urban apathy: concern over chores, not human loss"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"निम्मो की श्रमजीवी स्थिति व उपेक्षित मृत्यु का उल्लेख","criterion_en":"Identifying Nimmo’s working-class role and neglected death"},{"step_no":2,"marks":1,"criterion_hi":"शहरी मध्यवर्ग की संवेदनहीनता व स्वार्थ का स्पष्ट विश्लेषण","criterion_en":"Analyzing urban middle-class indifference"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0009-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch9', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'पाब्लो नेरुदा की कविता "कुछ सवाल" का केंद्रीय भाव स्पष्ट करते हुए बताइए कि कवि ने प्रकृति के प्रश्नों के माध्यम से जीवन के किन गहरे सत्यों को उजागर किया है।',
    'Explain the central theme of Pablo Neruda’s "Kuchh Sawal," detailing the deeper truths of nature and life revealed through his questions.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: प्रश्नात्मक शैली का महत्व, मीठी नदियाँ बनाम खारा समुद्र, ऋतुओं का चक्र, और अदम्य मानवीय जिजीविषा।', 'Structure in four points: Interrogative style, Sweet rivers vs. salty sea, Rhythm of seasons, and Indomitable human will to live.',
    NULL, NULL,
    'चिली के नोबेल पुरस्कार विजेता कवि **पाब्लो नेरुदा** की कविता *कुछ सवाल* सरल प्रतीत होने वाले प्रश्नों के माध्यम से प्रकृति और मानव-जीवन के गूढ़ सत्य उद्घाटित करती है:
1. **प्रश्नात्मक शैली और जिज्ञासा:** पूरी कविता सवालों के रूप में आगे बढ़ती है। कवि दिखाते हैं कि सच्ची संवेदनशीलता और वैज्ञानिक-काव्यात्मक दृष्टि निरंतर जिज्ञासा से ही जीवित रहती है।
2. **ध्वंस और निर्माण का सह-अस्तित्व:** *"यदि सारी नदियाँ मीठी हैं, तो समुद्र अपना नमक कहाँ से पाता है?"* — यहाँ मीठी नदियाँ जीवन व सृजन की तथा खारा समुद्र संघर्ष व विध्वंस का प्रतीक है। प्रकृति में निर्माण और विनाश साथ-साथ चलते हैं।
3. **परिवर्तन का स्वचालित नियम:** *"ऋतुओं को कैसे मालूम पड़ता है कि अब चोले बदलने का वक्त आ गया है?"* — बिना किसी बाहरी आदेश के ऋतुएँ समय पर रूप बदल लेती हैं, जो सृष्टि की अद्भुत लय और निरंतर परिवर्तनशीलता का प्रमाण है।
4. **अदम्य मानवीय जिजीविषा:** तमाम पतझड़, सर्दी और बाधाओं के बावजूद **बीजों की जड़ें अंततः उजाले की ओर बढ़ती हैं** — यही मनुष्य की अजेय आशा, संघर्षशीलता और जीने की इच्छाशक्ति (**जिजीविषा**) का अमर संदेश है।', 'Nobel laureate **Pablo Neruda’s** *Kuchh Sawal* uncovers profound truths of nature and humanity through wonder-filled questions:
1. **Power of Questioning:** Structured wholly as questions, the poem celebrates childlike curiosity as the living pulse of poetry and wisdom.
2. **Coexistence of Creation & Destruction:** *"If all rivers are sweet, where does the sea get its salt?"* contrasts life-giving sweetness (creation) with oceanic saltiness (hardship/destruction), showing both forces operate side by side.
3. **Self-Regulating Rhythm of Change:** Asking how seasons know when to change their robes highlights nature’s effortless, eternal cycle of transformation.
4. **Indomitable Will to Live (Jijivisha):** Despite winter and obstacles, roots of seeds push upward toward the light — an immortal tribute to human hope, resilience, and renewal.',
    $json$[{"cue_hi":"प्रश्नात्मक शैली = जिज्ञासा व विस्मय का सौंदर्य","cue_en":"Interrogative style = beauty of curiosity"},{"cue_hi":"मीठी नदियाँ (सृजन) बनाम खारा समुद्र (विध्वंस/संघर्ष)","cue_en":"Sweet rivers (creation) vs. salty sea (struggle)"},{"cue_hi":"ऋतुओं का चोला बदलना = प्रकृति का शाश्वत परिवर्तन","cue_en":"Shifting seasons = eternal natural cycle"},{"cue_hi":"बीजों की जड़ें उजाले की ओर = अदम्य जिजीविषा","cue_en":"Roots seeking light = unbreakable will to live"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कविता की प्रश्नात्मक शैली व शीर्षक की सार्थकता का परिचय","criterion_en":"Introducing interrogative craft and title relevance"},{"step_no":2,"marks":1.5,"criterion_hi":"मीठी नदियों व खारे समुद्र द्वारा ध्वंस-निर्माण की व्याख्या","criterion_en":"Explaining creation and destruction via rivers vs. sea"},{"step_no":3,"marks":1.5,"criterion_hi":"ऋतु-परिवर्तन व प्रकृति की स्वचालित लय का विवरण","criterion_en":"Describing seasonal cycles and natural order"},{"step_no":4,"marks":1,"criterion_hi":"अदम्य मानवीय जिजीविषा व आशावादी निष्कर्ष","criterion_en":"Concluding with human resilience and hope"}]$json$::jsonb,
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
-- CHAPTER 10: BSEB-9-MIL-HI-CH10 — Varnika Part-1 (Complete Supplementary Textbook — All 7 Chapters of Bihar’s Folk Culture & Arts)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch10',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वर्णिका भाग-1 (बिहार की लोक-संस्कृति व कला के 7 अध्याय)",
  "title_en": "30-Second Mindmap: Varnika Part-1 (7 Chapters of Bihar’s Arts & Culture)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-10-root",
    "label_hi": "वर्णिका भाग-1 (7 अध्याय)",
    "label_en": "Varnika Part-1 (7 Chapters)",
    "subtitle_hi": "बिहार का लोकगायन, संगीत, नृत्य, चित्रकला, नाट्य व सिनेमा",
    "subtitle_en": "Bihar Folk Song, Music, Dance, Painting, Theatre & Cinema"
  },
  "branches": [
    {
      "id": "hin9-10-b1",
      "label_hi": "1. लोकगायन व संगीत साधना (अध्याय 1–2)",
      "label_en": "1. Folk Song & Classical Music (Ch 1–2)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-10-b1a",
          "label_hi": "लोकगीत: संस्कार (सोहर), पर्व (छठ), श्रम (जँतसार-रोपनी), ऋतु (कजरी-चैता)",
          "label_en": "Folk genres: Ritual (Sohar), Festival (Chhath), Work (Jantsar), Season (Kajri)"
        },
        {
          "id": "hin9-10-b1b",
          "label_hi": "घराने: दरभंगा (ध्रुपद — रामचतुर मल्लिक), डुमराँव (शहनाई — बिस्मिल्ला खाँ), बेतिया, गया",
          "label_en": "Gharanas: Darbhanga (Dhrupad), Dumraon (Bismillah Khan), Bettiah, Gaya"
        }
      ]
    },
    {
      "id": "hin9-10-b2",
      "label_hi": "2. नृत्यकला व नाट्यकला (अध्याय 3 व 6)",
      "label_en": "2. Folk Dance & Theatre (Ch 3 & 6)",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-10-b2a",
          "label_hi": "नृत्य: जट-जटिन, झिझिया, विदेशिया, कठघोड़वा, धोबिया, झूमर, समा-चकेवा",
          "label_en": "Dances: Jat-Jatin, Jhijhiya, Bidesia, Kathghodwa, Dhobia, Jhumar"
        },
        {
          "id": "hin9-10-b2b",
          "label_hi": "लोकनाट्य: भोजपुरी के शेक्सपियर भिखारी ठाकुर (विदेशिया), कीर्तनिया व डोमकच",
          "label_en": "Theatre: Bhikhari Thakur (\"Shakespeare of Bhojpuri\"), Kirtaniya, Domkach"
        }
      ]
    },
    {
      "id": "hin9-10-b3",
      "label_hi": "3. चित्रकला व मधुबनी पेंटिंग (अध्याय 4–5)",
      "label_en": "3. Bihar & Madhubani Painting (Ch 4–5)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-10-b3a",
          "label_hi": "पटना कलम (सेवकराम, हुलास लाल) व अंग प्रदेश की मंजूषा कला (बिहुला-विषहरी)",
          "label_en": "Patna Kalam (Sevak Ram) & Bhagalpur’s Manjusha art (Bihula-Bishahari)"
        },
        {
          "id": "hin9-10-b3b",
          "label_hi": "मधुबनी: भित्तिचित्र (कोहबर), अरिपन व पटचित्र · सीता देवी, गंगा देवी, महासुंदरी देवी",
          "label_en": "Madhubani: Kohbar murals, Aripan & cloth/paper · Sita Devi, Ganga Devi"
        }
      ]
    },
    {
      "id": "hin9-10-b4",
      "label_hi": "4. बिहार का सिनेमा संसार (अध्याय 7)",
      "label_en": "4. Bihar’s Cinema World (Ch 7)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-10-b4a",
          "label_hi": "प्रथम भोजपुरी फिल्म: गंगा मैया तोहे पियरी चढ़इबो (1963, विश्वनाथ शाहाबादी)",
          "label_en": "First Bhojpuri film: Ganga Maiya Tohe Piyari Chadhaibo (1963)"
        },
        {
          "id": "hin9-10-b4b",
          "label_hi": "प्रथम मैथिली: कन्यादान (1965) · प्रथम मगही: भैया (1961) · नज़ीर हुसैन, अशोक कुमार",
          "label_en": "First Maithili: Kanyadan (1965) · First Magahi: Bhaiya (1961)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-10-sec1",
    "order": 1,
    "heading_hi": "1. बिहार का लोकगायन एवं बिहार की संगीत साधना (वर्णिका अध्याय 1 व 2)",
    "heading_en": "1. Bihar’s Folk Singing & Classical Music Heritage (Varnika Ch 1 & 2)",
    "analogy_hi": "बिहार में जन्म से लेकर विवाह तक, धान की रोपनी से लेकर छठ के घाट तक — हर अवसर का अपना अलग गीत है! और यही नहीं, भारत रत्न **उस्ताद बिस्मिल्ला खाँ** (डुमराँव) से लेकर **दरभंगा ध्रुपद घराने** तक बिहार की शास्त्रीय संगीत साधना ने पूरी दुनिया में भारत का मान बढ़ाया है।",
    "analogy_en": "In Bihar, every life milestone from childbirth to Chhath Puja and paddy planting has its own melody! And from Bharat Ratna **Ustad Bismillah Khan** (Dumraon) to the **Darbhanga Dhrupad Gharana**, Bihar’s classical music shines globally.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णिका अध्याय 1 व 2 — बिहार के लोकगीत भेद एवं प्रमुख संगीत घराने",
      "title_en": "Varnika Ch 1 & 2 — Bihar Folk Song Categories & Classical Music Gharanas",
      "headers_hi": [
        "श्रेणी / घराना",
        "प्रमुख रूप / कलाकार",
        "सांस्कृतिक विशेषता"
      ],
      "headers_en": [
        "Category / Gharana",
        "Key Forms / Maestros",
        "Cultural Significance"
      ],
      "rows": [
        {
          "cells_hi": [
            "संस्कार गीत",
            "सोहर (जन्म), मुंडन, जनेऊ, विवाह, समदाउन (विदाई)",
            "भोजपुरी, मैथिली, मगही, अंगिका व वज्जिका के पारिवारिक गीत"
          ],
          "cells_en": [
            "Ritual Songs",
            "Sohar (birth), Janeu, Wedding, Samdaun",
            "Family ritual songs across all five Bihar dialects"
          ]
        },
        {
          "cells_hi": [
            "पर्व व ऋतु गीत",
            "छठ गीत, तीज, कजरी (सावन), चैता, फगुआ/होली, बारहमासा",
            "प्रकृति-पूजा, लोक-आस्था व बारह महीनों की लय"
          ],
          "cells_en": [
            "Festival & Season",
            "Chhath, Teej, Kajri, Chaita, Fagua, Barahmasa",
            "Nature worship, folk faith, and seasonal rhythms"
          ]
        },
        {
          "cells_hi": [
            "श्रम व गाथा गीत",
            "जँतसार (चक्की), रोपनी, बिरहा, लोरिकायन, आल्हा, भरथरी",
            "परिश्रम की थकान मिटाने व लोकनायकों की वीरगाथा"
          ],
          "cells_en": [
            "Work & Ballads",
            "Jantsar, Ropani, Biraha, Lorikayan, Alha",
            "Work songs easing toil and heroic oral epics"
          ]
        },
        {
          "cells_hi": [
            "दरभंगा व बेतिया घराना",
            "पं. रामचतुर मल्लिक, पं. सियाराम तिवारी, विदुर मल्लिक",
            "भारत की प्राचीनतम \"ध्रुपद-धमार\" शास्त्रीय गायन परंपरा"
          ],
          "cells_en": [
            "Darbhanga & Bettiah",
            "Pt. Ramchatur Mallik, Pt. Siyaram Tiwari",
            "India’s ancient Dhrupad-Dhamar classical vocal tradition"
          ]
        },
        {
          "cells_hi": [
            "डुमराँव व गया घराना",
            "भारत रत्न उस्ताद बिस्मिल्ला खाँ (शहनाई), गया की ठुमरी",
            "मंगलवाद्य शहनाई व भावपूर्ण ठुमरी-दादरा साधना"
          ],
          "cells_en": [
            "Dumraon & Gaya",
            "Bharat Ratna Ustad Bismillah Khan (Shehnai), Gaya Thumri",
            "Auspicious Shehnai mastery and soulful Thumri"
          ]
        }
      ]
    },
    "concept_md_hi": "### अध्याय 1: बिहार का लोकगायन\n- **पाँच प्रमुख भाषा-अंचल:** बिहार के लोकगायन की समृद्धि **भोजपुरी, मैथिली, मगही, अंगिका और वज्जिका** में गुँथी है।\n- **प्रमुख श्रेणियाँ:** (1) **संस्कार गीत** (सोहर, समदाउन), (2) **पर्वगीत** (छठ के पावन गीत), (3) **श्रमगीत** (जँतसार, रोपनी), (4) **ऋतुगीत** (चैता, होली/फगुआ, कजरी, बारहमासा), (5) **गाथागीत** (लोरिकायन, भरथरी, बिहुला-विषहरी)।\n- **विख्यात लोकगायिकाएँ:** **विंध्यवासिनी देवी** (बिहार कोकिला, पद्मश्री) और **पद्मभूषण शारदा सिन्हा** (बिहार की स्वर कोकिला — छठ व विवाह गीतों को विश्व-पहचान दिलाई)।\n\n### अध्याय 2: बिहार की संगीत साधना\n- **महाकवि विद्यापति (मिथिला):** उनके शिव-भक्ति गीत (**नचारी** व **महेशवाणी**) बिहार के संगीत का प्राण हैं।\n- **शास्त्रीय घराने:** **दरभंगा घराना** (ध्रुपद — पं. रामचतुर मल्लिक, सियाराम तिवारी), **बेतिया घराना** (ध्रुपद), **डुमराँव घराना** (उस्ताद बिस्मिल्ला खाँ — शहनाई), और **गया घराना** (ठुमरी-दादरा)।",
    "concept_md_en": "### Ch 1: Bihar’s Folk Singing\n- Flourishes across **Bhojpuri, Maithili, Magahi, Angika, and Bajjika** in five main streams: Ritual (*Sohar*), Festival (*Chhath*), Work (*Jantsar*, *Ropani*), Seasonal (*Kajri*, *Chaita*, *Fagua*), and Oral Epics (*Lorikayan*).\n- Legendary voices include **Vindhyavasini Devi** and Padma Bhushan **Sharda Sinha**.\n\n### Ch 2: Classical Music Tradition\n- Anchored by Mahakavi **Vidyapati’s** *Nachari* & *Maheshvani*, plus iconic classical schools: **Darbhanga & Bettiah Gharanas** (Dhrupad), **Dumraon** (Ustad Bismillah Khan’s Shehnai), and **Gaya** (Thumri).",
    "exam_tip_hi": "OMR के लिए पक्के तथ्य: **दरभंगा घराना = ध्रुपद गायन**, **डुमराँव = उस्ताद बिस्मिल्ला खाँ (शहनाई)**, **विद्यापति = नचारी व महेशवाणी**, और **जँतसार = चक्की पीसने का श्रमगीत**।",
    "exam_tip_en": "Rock-solid OMR facts: **Darbhanga = Dhrupad**, **Dumraon = Bismillah Khan (Shehnai)**, **Vidyapati = Nachari/Maheshvani**, **Jantsar = stone-mill song**.",
    "glossary_terms": [
      {
        "term_hi": "नचारी व महेशवाणी",
        "term_en": "Nachari & Maheshvani",
        "pronunciation_hi": "न-चा-री व म-हेश-वा-णी",
        "definition_hi": "महाकवि विद्यापति द्वारा रचित भगवान शिव की स्तुति के पारंपरिक मैथिली लोक-भक्ति गीत।",
        "definition_en": "Traditional Maithili devotional songs to Lord Shiva composed by Mahakavi Vidyapati."
      },
      {
        "term_hi": "ध्रुपद",
        "term_en": "Dhrupad Classical Genre",
        "pronunciation_hi": "ध्रु-पद",
        "definition_hi": "भारतीय शास्त्रीय संगीत की प्राचीनतम, गंभीर व साधनापूर्ण गायन शैली जिसका प्रमुख केंद्र दरभंगा व बेतिया रहा।",
        "definition_en": "Oldest solemn style of Indian classical vocal music championed by Darbhanga and Bettiah Gharanas."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार का प्रसिद्ध \"दरभंगा घराना\" भारतीय शास्त्रीय संगीत की किस गायन शैली के लिए विश्वप्रसिद्ध है?",
      "q_en": "For which classical vocal style is Bihar’s Darbhanga Gharana world-famous?",
      "answer_hi": "**ध्रुपद (एवं धमार)** गायन शैली के लिए।",
      "answer_en": "The **Dhrupad (and Dhamar)** classical vocal style."
    }
  },
  {
    "id": "hin9-10-sec2",
    "order": 2,
    "heading_hi": "2. बिहार में नृत्यकला एवं बिहार में नाट्यकला (वर्णिका अध्याय 3 व 6)",
    "heading_en": "2. Folk Dance & Folk Theatre of Bihar (Varnika Ch 3 & 6)",
    "analogy_hi": "दुर्गा पूजा की चाँदनी रात में जब मिथिला की लड़कियाँ सिर पर छेद वाला जलता घड़ा रखकर गोल घूमते हुए **झिझिया** नाचती हैं, या छपरा-भोजपुर में **भिखारी ठाकुर** का **विदेशिया** नाटक प्रवासी मजदूर की पीड़ा सुनाता है — तब बिहार का हर गाँव एक जीवंत रंगमंच बन जाता है!",
    "analogy_en": "On moonlit Navratri nights in Mithila, girls balance perforated clay lamps on their heads dancing **Jhijhiya**, while in Bhojpur **Bhikhari Thakur’s** **Bidesia** theatre voices the pain of migrant workers — turning every Bihar village into a living stage!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "बिहार की प्रमुख लोक-नृत्य एवं लोक-नाट्य परंपराएँ (अध्याय 3 व 6)",
      "title_en": "Major Folk Dance & Theatre Traditions of Bihar (Ch 3 & 6)",
      "direction": "LR",
      "steps": [
        {
          "id": "dn1",
          "label_hi": "1. झिझिया व जट-जटिन",
          "label_en": "1. Jhijhiya & Jat-Jatin",
          "detail_hi": "मिथिला के प्रमुख लोकनृत्य-नाट्य; झिझिया (दुर्गा पूजा, सिर पर दीप-घड़ा), जट-जटिन (दाम्पत्य नोकझोंक)",
          "detail_en": "Mithila classics: Jhijhiya (lamp-pot dance) & Jat-Jatin (marital banter)",
          "accent": "indigo"
        },
        {
          "id": "dn2",
          "label_hi": "2. विदेशिया (भिखारी ठाकुर)",
          "label_en": "2. Bidesia (Bhikhari Thakur)",
          "detail_hi": "भोजपुरी के शेक्सपियर (कुतुबपुर, छपरा); पलायन, बेमेल विवाह व नारी-पीड़ा का अमर लोकनाट्य",
          "detail_en": "\"Shakespeare of Bhojpuri\" (Chhapra); depicts migration & social reform",
          "accent": "amber"
        },
        {
          "id": "dn3",
          "label_hi": "3. समा-चकेवा, डोमकच व कीर्तनिया",
          "label_en": "3. Sama-Chakeva, Domkach & Kirtaniya",
          "detail_hi": "समा-चकेवा (भाई-बहन का पर्व), डोमकच (विवाह रात्रि का महिला लोकनाट्य), कीर्तनिया (कृष्णलीला)",
          "detail_en": "Sibling bond festival, wedding-night women’s folk play, devotional theatre",
          "accent": "emerald"
        },
        {
          "id": "dn4",
          "label_hi": "4. कठघोड़वा, धोबिया व आधुनिक मंच",
          "label_en": "4. Kathghodwa, Dhobia & Modern Stage",
          "detail_hi": "बाँस के घोड़े पर नृत्य, झूमर, पावड़िया तथा पटना का कालिदास रंगालय",
          "detail_en": "Bamboo-horse dance, Jhumar, and modern theatre at Kalidas Rangalaya, Patna",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "dn1",
          "to": "dn2",
          "label_hi": "मिथिला से भोजपुर",
          "label_en": "Mithila to Bhojpur"
        },
        {
          "from": "dn2",
          "to": "dn3",
          "label_hi": "लोकनाट्य विविधता",
          "label_en": "Folk theatre diversity"
        },
        {
          "from": "dn3",
          "to": "dn4",
          "label_hi": "आधुनिक रंगमंच",
          "label_en": "Modern stage"
        }
      ]
    },
    "concept_md_hi": "### अध्याय 3: बिहार में नृत्यकला\n- **झिझिया:** मिथिला व तिरहुत अंचल का प्रसिद्ध लोकनृत्य, जिसमें महिलाएँ अनेक छिद्रों वाले मिट्टी के घड़े में जलता दीपक रखकर सिर पर संतुलन बनाती हुई दुर्गा माता की आराधना करती हैं।\n- **जट-जटिन:** सावन-भादों की चाँदनी रात में मिथिला की स्त्रियों द्वारा किया जाने वाला नृत्य-नाट्य, जिसमें किसान दंपती के प्रेम, नोकझोंक और बाढ़-सूखे के संघर्ष का जीवंत अभिनय होता है।\n- **अन्य प्रमुख नृत्य:** **कठघोड़वा** (बाँस-कपड़े के कृत्रिम घोड़े के साथ), **धोबिया नृत्य** (भोजपुर), **झूमर**, **कजरी**, **पावड़िया** (पुत्र-जन्म पर), और **विदेशिया नृत्य**।\n\n### अध्याय 6: बिहार में नाट्यकला\n- **भिखारी ठाकुर (1887–1971):** जन्म — **कुतुबपुर गाँव (सारण/छपरा, बिहार)**। उन्हें **भोजपुरी का शेक्सपियर** और **लोकनाट्य का सम्राट** कहा जाता है। उनके प्रसिद्ध नाटक: **विदेशिया**, **बेटी बेचवा**, **गबरघिचोर**, **भाई विरोध** और **विधवा विलाप** — सभी ने बिहार में सामाजिक सुधार की अलख जगाई।\n- **अन्य लोकनाट्य:** **कीर्तनिया** (मैथिली भक्ति नाट्य), **डोमकच** (विवाह में वर-पक्ष के घर महिलाओं का हास्य-नाट्य), **समा-चकेवा** (कार्तिक माह में भाई-बहन के प्रेम का लोकनाट्य), और आधुनिक रंगमंच में पटना का **कालिदास रंगालय**।",
    "concept_md_en": "### Ch 3: Folk Dances of Bihar\n- **Jhijhiya:** Mithila Navratri dance balancing a perforated clay pot lit with a lamp on the head.\n- **Jat-Jatin:** Moonlit Mithila dance-drama portraying marital banter and monsoon resilience.\n- **Others:** **Kathghodwa**, **Dhobia**, **Jhumar**, **Pawariya**, and **Bidesia**.\n\n### Ch 6: Folk Theatre of Bihar\n- **Bhikhari Thakur (1887–1971, Kutubpur, Saran/Chhapra):** Revered as the **\"Shakespeare of Bhojpuri.\"** His plays — *Bidesia*, *Beti Bechwa*, *Gabarghichor* — blended folk song with bold social reform.\n- **Other Forms:** **Domkach** (wedding-night women’s play), **Kirtaniya**, **Sama-Chakeva**, and modern theatre led by Patna’s **Kalidas Rangalaya**.",
    "exam_tip_hi": "वार्षिक परीक्षा के दो गोल्डन प्रश्न: **\"भोजपुरी का शेक्सपियर\"** = **भिखारी ठाकुर** (कुतुबपुर, छपरा), और **सिर पर छिद्रित दीप-घड़ा रखकर किया जाने वाला नृत्य** = **झिझिया**।",
    "exam_tip_en": "Two golden OMR questions: **\"Shakespeare of Bhojpuri\"** = **Bhikhari Thakur**; **perforated lamp-pot dance** = **Jhijhiya**.",
    "glossary_terms": [
      {
        "term_hi": "विदेशिया",
        "term_en": "Bidesia Folk Theatre",
        "pronunciation_hi": "वि-दे-सि-या",
        "definition_hi": "भिखारी ठाकुर द्वारा रचित बिहार का अमर भोजपुरी लोकनाट्य जो रोज़गार हेतु परदेश गए पति और विरहिणी पत्नी की पीड़ा दर्शाता है।",
        "definition_en": "Bhikhari Thakur’s iconic Bhojpuri folk drama depicting migrant labour and separation."
      },
      {
        "term_hi": "डोमकच",
        "term_en": "Domkach Folk Play",
        "pronunciation_hi": "डो-म-कच",
        "definition_hi": "विवाह में बारात जाने के बाद वर के घर रात्रि में महिलाओं द्वारा अभिनीत पारंपरिक हास्य लोकनाट्य।",
        "definition_en": "Traditional humorous women’s folk play performed on wedding nights in Bihar."
      }
    ],
    "quick_check": {
      "q_hi": "\"भोजपुरी का शेक्सपियर\" किसे कहा जाता है और उनका सर्वाधिक प्रसिद्ध लोकनाट्य कौन-सा है?",
      "q_en": "Who is known as the \"Shakespeare of Bhojpuri,\" and which is his most famous folk play?",
      "answer_hi": "**भिखारी ठाकुर** — उनका सर्वाधिक प्रसिद्ध लोकनाट्य **विदेशिया** है।",
      "answer_en": "**Bhikhari Thakur** — his most famous folk play is **Bidesia**."
    }
  },
  {
    "id": "hin9-10-sec3",
    "order": 3,
    "heading_hi": "3. बिहार की चित्रकला एवं विश्वप्रसिद्ध मधुबनी चित्रकला (वर्णिका अध्याय 4 व 5)",
    "heading_en": "3. Bihar Painting Traditions & World-Famous Madhubani Art (Varnika Ch 4 & 5)",
    "analogy_hi": "जब आप बिहार के मधुबनी या दरभंगा रेलवे स्टेशन पर उतरते हैं, तो दीवारों पर चमकीले प्राकृतिक रंगों में बने कमल, मछली, मोर और राधा-कृष्ण के चित्र आपका स्वागत करते हैं! यही **मधुबनी (मिथिला) चित्रकला** आज बिहार के गाँवों से निकलकर जापान, पेरिस और संयुक्त राष्ट्र तक सम्मान पा चुकी है।",
    "analogy_en": "Step onto Madhubani or Darbhanga railway station and vibrant murals of lotuses, fish, and peacocks greet you! This **Madhubani (Mithila) painting** has journeyed from rural Bihar mud walls to galleries in Tokyo, Paris, and the UN.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "बिहार की तीन विश्वप्रसिद्ध चित्रकला शैलियाँ (वर्णिका अध्याय 4 व 5)",
      "title_en": "Three Iconic Painting Traditions of Bihar (Varnika Ch 4 & 5)",
      "caption_hi": "मधुबनी (मिथिला), पटना कलम (पटना) और मंजूषा (भागलपुर/अंग) — बिहार की अमूल्य कला-त्रिवेणी",
      "caption_en": "Madhubani (Mithila), Patna Kalam (Patna), and Manjusha (Bhagalpur) — Bihar’s artistic triad",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 188,
          "height": 180,
          "rx": 12,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 114,
          "y": 50,
          "text_hi": "1. मधुबनी चित्रकला",
          "text_en": "1. Madhubani Art",
          "fill": "#92400E",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 114,
          "y": 78,
          "text_hi": "मिथिला (मधुबनी-दरभंगा)",
          "text_en": "Mithila Region",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 106,
          "text_hi": "भित्तिचित्र (कोहबर),",
          "text_en": "Kohbar murals,",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 126,
          "text_hi": "अरिपन व पटचित्र",
          "text_en": "Aripan & cloth/paper",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 158,
          "text_hi": "सीता देवी, गंगा देवी,",
          "text_en": "Sita Devi, Ganga Devi,",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 114,
          "y": 178,
          "text_hi": "महासुंदरी व दुलारी देवी",
          "text_en": "Mahasundari & Dulari Devi",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 226,
          "y": 20,
          "width": 188,
          "height": 180,
          "rx": 12,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 50,
          "text_hi": "2. पटना कलम शैली",
          "text_en": "2. Patna Kalam Style",
          "fill": "#1E3A8A",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 78,
          "text_hi": "पटना (18वीं–19वीं सदी)",
          "text_en": "Patna (18th–19th c.)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 106,
          "text_hi": "विश्व की पहली शैली जो",
          "text_en": "Focused on everyday",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 126,
          "text_hi": "आम श्रमजीवियों को चित्रित करे",
          "text_en": "common working people",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 158,
          "text_hi": "सेवकराम, हुलास लाल,",
          "text_en": "Sevak Ram, Hulas Lal,",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 178,
          "text_hi": "ईश्वरी प्रसाद वर्मा",
          "text_en": "Ishwari Prasad Verma",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 432,
          "y": 20,
          "width": 188,
          "height": 180,
          "rx": 12,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 50,
          "text_hi": "3. मंजूषा चित्रकला",
          "text_en": "3. Manjusha Art",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 78,
          "text_hi": "अंग प्रदेश (भागलपुर)",
          "text_en": "Anga (Bhagalpur)",
          "fill": "#334155",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 106,
          "text_hi": "बिहुला-विषहरी लोकगाथा",
          "text_en": "Bihula-Bishahari saga",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 126,
          "text_hi": "तीन मूल रंग: गुलाबी, हरा, पीला",
          "text_en": "Three colours: pink, green, yellow",
          "fill": "#475569",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 158,
          "text_hi": "चक्रवर्ती देवी व",
          "text_en": "Chakravarti Devi &",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 178,
          "text_hi": "मनोज पंडित का योगदान",
          "text_en": "Manoj Pandit",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 230,
          "text_hi": "प्राकृतिक रंग (हल्दी, नील, काजल, कुसुम) व लोक-संस्कृति की अमर विरासत",
          "text_en": "Natural pigments (turmeric, indigo, lampblack) preserving Bihar’s living heritage",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### अध्याय 4: बिहार की चित्रकला\n- **प्राचीन परंपरा:** मौर्यकालीन कला से लेकर **पाल शैली** (नालंदा-विक्रमशिला के ताड़पत्र पांडुलिपि चित्र) तक बिहार चित्रकला का प्रमुख केंद्र रहा।\n- **पटना कलम (कंपनी शैली):** 18वीं–19वीं सदी में मुगल दरबार से पटना आए चित्रकारों (**सेवकराम**, **हुलास लाल**, **जयराम दास**, **शिवलाल**, अंतिम प्रमुख कलाकार **ईश्वरी प्रसाद वर्मा**) ने राजाओं के बजाय **मछली बेचने वाली, लोहार, बढ़ई, धोबी और पालकी कहार** जैसे आम जनजीवन का सूक्ष्म यथार्थ चित्रण किया।\n- **मंजूषा कला (भागलपुर / अंग प्रदेश):** सर्पपूजा व **बिहुला-विषहरी** लोकगाथा पर आधारित तीन रंगों (गुलाबी, हरा, पीला) की अद्वितीय रेखांकन कला।\n\n### अध्याय 5: मधुबनी (मिथिला) चित्रकला\n- **तीन प्रमुख रूप:** (1) **भित्तिचित्र** (दीवारों पर — **कोहबर घर** व **गोसाँई घर**), (2) **अरिपन / भूमिचित्र** (आँगन में चावल के घोल से), (3) **पटचित्र** (कागज़ व कपड़े पर — जिसे 1966 के सूखे के बाद **भास्कर कुलकर्णी** व **उपेंद्र महारथी** के प्रयास से विश्वव्यापी पहचान मिली)।\n- **शैलियाँ व रंग:** **कचनी** (बारीक रेखाएँ), **भरनी** (चटख रंग भरना) और **गोदना** शैली। प्राकृतिक रंग: हल्दी से पीला, नील से नीला, काजल से काला, सेम की पत्तियों से हरा, कुसुम/पलाश से लाल।\n- **महान कलाकार:** **जगदंबा देवी** (प्रथम पद्मश्री 1975), **सीता देवी**, **गंगा देवी**, **महासुंदरी देवी**, **बउआ देवी** और **दुलारी देवी**।",
    "concept_md_en": "### Ch 4: Bihar’s Painting Traditions\n- Ranges from **Pala palm-leaf manuscripts** to **Patna Kalam** (world-unique for painting ordinary artisans, fish-sellers, and palanquin bearers; masters: **Sevak Ram**, **Hulas Lal**, **Ishwari Prasad Verma**) and Bhagalpur’s **Manjusha Art** (pink, green, yellow; Bihula-Bishahari saga).\n\n### Ch 5: Madhubani (Mithila) Painting\n- **Three Forms:** Wall murals (**Kohbar** & **Gosai Ghar**), floor **Aripan** (rice paste), and paper/cloth **Patachitra**.\n- **Styles & Natural Colours:** *Kachni* (fine lines), *Bharni* (bold fills), and *Godna* using turmeric, indigo, lampblack, and flower extracts.\n- **Padma Shri Masters:** **Jagdamba Devi**, **Sita Devi**, **Ganga Devi**, **Mahasundari Devi**, **Baua Devi**, and **Dulari Devi**.",
    "exam_tip_hi": "चार अचूक OMR तथ्य: **पटना कलम** = आम श्रमजीवियों का चित्रण, **मंजूषा** = भागलपुर (बिहुला-विषहरी), **अरिपन** = चावल के घोल से आँगन-चित्र, **कोहबर** = मधुबनी भित्तिचित्र।",
    "exam_tip_en": "Four exact OMR keys: **Patna Kalam** = common workers, **Manjusha** = Bhagalpur, **Aripan** = rice-paste floor art, **Kohbar** = Madhubani mural.",
    "glossary_terms": [
      {
        "term_hi": "अरिपन (अल्पना)",
        "term_en": "Aripan Floor Art",
        "pronunciation_hi": "अ-रि-पन",
        "definition_hi": "मिथिला में मांगलिक अवसरों पर आँगन में पिसे चावल के घोल (पिठार) से बनाई जाने वाली पारंपरिक आकृति।",
        "definition_en": "Traditional Mithila auspicious floor designs drawn with rice paste (pithar)."
      },
      {
        "term_hi": "कोहबर",
        "term_en": "Kohbar Nuptial Mural",
        "pronunciation_hi": "को-ह-बर",
        "definition_hi": "विवाह के अवसर पर नवदंपती के कक्ष में कमल, बाँस, मछली व तोते के प्रतीकों से सजाया गया मंगल भित्तिचित्र।",
        "definition_en": "Auspicious Mithila bridal wall mural featuring lotus, bamboo, fish, and parrots."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार के किस अंचल की \"मंजूषा चित्रकला\" बिहुला-विषहरी लोकगाथा से जुड़ी हुई है?",
      "q_en": "Which region of Bihar is famous for Manjusha painting linked to the Bihula-Bishahari saga?",
      "answer_hi": "**भागलपुर (अंग प्रदेश)**।",
      "answer_en": "**Bhagalpur (Anga region)**."
    }
  },
  {
    "id": "hin9-10-sec4",
    "order": 4,
    "heading_hi": "4. बिहार का सिनेमा संसार (वर्णिका अध्याय 7) — भोजपुरी, मैथिली, मगही एवं हिंदी योगदान",
    "heading_en": "4. Bihar’s Cinema World (Varnika Ch 7) — Bhojpuri, Maithili, Magahi & National Legacy",
    "analogy_hi": "क्या आप जानते हैं कि भारत की पहली भोजपुरी फिल्म **\"गंगा मैया तोहे पियरी चढ़इबो\" (1963)** बनाने की प्रेरणा स्वयं भारत के प्रथम राष्ट्रपति **डॉ. राजेन्द्र प्रसाद** ने दी थी? बिहार ने भारतीय सिनेमा को न केवल क्षेत्रीय फिल्में बल्कि अनेक महान कलाकार भी दिए हैं!",
    "analogy_en": "Did you know India’s very first Bhojpuri film **\"Ganga Maiya Tohe Piyari Chadhaibo\" (1963)** was inspired by India’s First President **Dr. Rajendra Prasad** himself? Bihar has enriched both regional and national cinema.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "बिहार के सिनेमा संसार के गौरवशाली ऐतिहासिक पड़ाव (वर्णिका अध्याय 7)",
      "title_en": "Historic Milestones of Bihar’s Cinema World (Varnika Ch 7)",
      "events": [
        {
          "year": "1931–1940 ई.",
          "title_hi": "बिहार में शुरुआती सिनेमा हॉल व फिल्म प्रयास",
          "title_en": "Early Cinema Halls & Pioneers in Bihar",
          "detail_hi": "पटना में एल्फिंस्टन सिनेमा; भागलपुर के अशोक कुमार (दादामुनि) भारतीय सिनेमा के प्रथम सुपरस्टार बने।",
          "detail_en": "Early theatres in Patna; Bhagalpur-born Ashok Kumar rose as an Indian screen legend."
        },
        {
          "year": "1961 ई.",
          "title_hi": "पहली मगही फिल्म — \"भैया\"",
          "title_en": "First Magahi Film — \"Bhaiya\"",
          "detail_hi": "फणी मजूमदार निर्देशित पहली मगही फिल्म जिसने बिहार की क्षेत्रीय भाषाओं को परदे पर उतारा।",
          "detail_en": "Directed by Phani Majumdar, bringing Magahi language to the silver screen."
        },
        {
          "year": "22 फरवरी 1963",
          "title_hi": "पहली भोजपुरी फिल्म — \"गंगा मैया तोहे पियरी चढ़इबो\"",
          "title_en": "First Bhojpuri Film — \"Ganga Maiya Tohe Piyari Chadhaibo\"",
          "detail_hi": "निर्माता विश्वनाथ शाहाबादी, निर्देशक कुंदन कुमार, मुख्य कलाकार नज़ीर हुसैन व कुमकुम; गीतकार शैलेंद्र।",
          "detail_en": "Produced by Vishwanath Shahabadi, directed by Kundan Kumar, starring Nazir Hussain & Kumkum.",
          "highlight": true
        },
        {
          "year": "1965 ई.",
          "title_hi": "पहली मैथिली फिल्म — \"कन्यादान\"",
          "title_en": "First Maithili Film — \"Kanyadan\"",
          "detail_hi": "हरिमोहन झा के प्रसिद्ध उपन्यास पर आधारित व फणी मजूमदार द्वारा निर्देशित कालजयी मैथिली फिल्म।",
          "detail_en": "Based on Harimohan Jha’s classic novel and directed by Phani Majumdar.",
          "highlight": true
        },
        {
          "year": "आधुनिक युग",
          "title_hi": "राष्ट्रीय सिनेमा में बिहार के सितारे",
          "title_en": "Bihar’s Stars in National Cinema",
          "detail_hi": "शत्रुघ्न सिन्हा, मनोज वाजपेयी, पंकज त्रिपाठी, प्रकाश झा, इम्तियाज अली व राष्ट्रीय पुरस्कार प्राप्त मैथिली फिल्म \"मिथिला मखान\"।",
          "detail_en": "Shatrughan Sinha, Manoj Bajpayee, Pankaj Tripathi, Prakash Jha & National Award film Mithila Makhaan."
        }
      ]
    },
    "concept_md_hi": "### अध्याय 7: बिहार का सिनेमा संसार — प्रमुख परीक्षा बिंदु\n- **प्रथम भोजपुरी फिल्म:** **गंगा मैया तोहे पियरी चढ़इबो (1963)** — डॉ. राजेन्द्र प्रसाद की प्रेरणा से अभिनेता **नज़ीर हुसैन** ने इसकी पटकथा लिखी और **विश्वनाथ शाहाबादी** ने इसका निर्माण किया। इसका पहला प्रदर्शन पटना के **वीणा सिनेमा** में हुआ था। संगीत **चित्रगुप्त** और गीत **शैलेंद्र** के थे। इसके बाद *लागी नाहीं छूटे रामा*, *विदेशिया* और *बलम परदेसिया* जैसी सार्थक फिल्में बनीं।\n- **मैथिली व मगही सिनेमा:** पहली मगही फिल्म **भैया (1961)** और पहली मैथिली फिल्म **कन्यादान (1965)** (उपन्यासकार: प्रो. हरिमोहन झा; निर्देशक: फणी मजूमदार) थी।\n- **बिहार के गौरवशाली फिल्म-व्यक्तित्व:** **दादामुनि अशोक कुमार** (भागलपुर), **नज़ीर हुसैन**, **शत्रुघ्न सिन्हा** (पटना), **प्रकाश झा** (बेतिया), **मनोज वाजपेयी** (पश्चिम चंपारण) और **पंकज त्रिपाठी** (गोपालगंज)।",
    "concept_md_en": "### Ch 7: Bihar’s Cinema World — High-Yield Facts\n- **First Bhojpuri Film:** *Ganga Maiya Tohe Piyari Chadhaibo* (1963), inspired by Dr. Rajendra Prasad, scripted by **Nazir Hussain**, produced by **Vishwanath Shahabadi**, music by **Chitragupta**, lyrics by **Shailendra**, premiered at **Veena Cinema, Patna**.\n- **First Magahi & Maithili Films:** *Bhaiya* (1961, Magahi) and *Kanyadan* (1965, Maithili, adapted from Harimohan Jha’s classic novel).\n- **National Icons from Bihar:** Ashok Kumar, Nazir Hussain, Shatrughan Sinha, Prakash Jha, Manoj Bajpayee, and Pankaj Tripathi.",
    "exam_tip_hi": "तीनों क्षेत्रीय प्रथम फिल्में एक साथ याद करें: **भोजपुरी = गंगा मैया तोहे पियरी चढ़इबो (1963)**, **मैथिली = कन्यादान (1965)**, **मगही = भैया (1961)**।",
    "exam_tip_en": "Memorize all three historic firsts: **Bhojpuri = Ganga Maiya... (1963)**, **Maithili = Kanyadan (1965)**, **Magahi = Bhaiya (1961)**.",
    "glossary_terms": [
      {
        "term_hi": "पटकथा",
        "term_en": "Screenplay / Film Script",
        "pronunciation_hi": "प-ट-क-था",
        "definition_hi": "फिल्म निर्माण हेतु दृश्यों और संवादों की क्रमबद्ध लिखित रूपरेखा।",
        "definition_en": "Structured scene-by-scene written script for a motion picture."
      },
      {
        "term_hi": "क्षेत्रीय सिनेमा",
        "term_en": "Regional Cinema",
        "pronunciation_hi": "क्-षे-त्रीय सि-ने-मा",
        "definition_hi": "भोजपुरी, मैथिली, मगही जैसी स्थानीय भाषाओं व लोक-संस्कृति पर आधारित फिल्म परंपरा।",
        "definition_en": "Cinema rooted in regional languages and folk culture like Bhojpuri, Maithili, and Magahi."
      }
    ],
    "quick_check": {
      "q_hi": "प्रथम मैथिली फिल्म \"कन्यादान (1965)\" किस प्रसिद्ध मैथिली साहित्यकार के उपन्यास पर आधारित थी?",
      "q_en": "The first Maithili film \"Kanyadan (1965)\" was adapted from a classic novel by which Maithili author?",
      "answer_hi": "प्रो. **हरिमोहन झा** के उपन्यास *कन्यादान* पर।",
      "answer_en": "Prof. **Harimohan Jha’s** novel *Kanyadan*."
    }
  },
  {
    "id": "hin9-10-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (वर्णिका भाग-1) के सभी 7 अध्यायों के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete Textbook (Varnika Part-1) Exercise Solutions for All 7 Chapters",
    "analogy_hi": "वर्णिका भाग-1 के सभी 7 अध्यायों से परीक्षा में आने वाले प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक उत्तर एक ही तालिका में नीचे तैयार हैं।",
    "analogy_en": "Verified textbook back-exercise solutions spanning all 7 chapters of Varnika Part-1.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णिका भाग-1 (अध्याय 1–7) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Varnika Part-1 (Ch 1–7) — Complete Exercise Solution Matrix",
      "headers_hi": [
        "अध्याय व प्रश्न",
        "सटीक परीक्षा-योग्य उत्तर (हिंदी)",
        "Key Exam Answer (English)"
      ],
      "headers_en": [
        "Chapter & Question",
        "Model Answer (Hindi)",
        "Key Exam Answer (English)"
      ],
      "rows": [
        {
          "cells_hi": [
            "अ.1 (लोकगायन): बिहार के लोकगीतों के प्रमुख भेद कौन-से हैं?",
            "संस्कार गीत (सोहर, विवाह), पर्वगीत (छठ), श्रमगीत (जँतसार, रोपनी), ऋतुगीत (कजरी, चैता, होली) और गाथागीत (लोरिकायन)।",
            "Ritual (Sohar), Festival (Chhath), Work (Jantsar), Seasonal (Kajri, Chaita), and Ballad songs."
          ],
          "cells_en": [
            "Ch 1: Main types of Bihar folk songs?",
            "संस्कार, पर्व, श्रम, ऋतु और गाथा गीत।",
            "Ritual, Festival, Work, Seasonal, and Ballad songs."
          ]
        },
        {
          "cells_hi": [
            "अ.2 (संगीत साधना): बिहार के प्रमुख शास्त्रीय संगीत घराने कौन-से हैं?",
            "दरभंगा घराना (ध्रुपद), बेतिया घराना (ध्रुपद), डुमराँव (शहनाई — उस्ताद बिस्मिल्ला खाँ) और गया घराना (ठुमरी)।",
            "Darbhanga (Dhrupad), Bettiah (Dhrupad), Dumraon (Shehnai), and Gaya (Thumri)."
          ],
          "cells_en": [
            "Ch 2: Name Bihar’s classical music gharanas.",
            "दरभंगा, बेतिया, डुमराँव और गया घराना।",
            "Darbhanga, Bettiah, Dumraon, and Gaya Gharanas."
          ]
        },
        {
          "cells_hi": [
            "अ.3 (नृत्यकला): झिझिया व जट-जटिन नृत्य की क्या विशेषता है?",
            "झिझिया में महिलाएँ सिर पर छेद वाला जलता दीप-घड़ा रखकर दुर्गा स्तुति करती हैं; जट-जटिन में ग्रामीण दंपती के प्रेम व संघर्ष का अभिनय होता है।",
            "Jhijhiya balances a perforated lit lamp-pot during Navratri; Jat-Jatin enacts rural marital life."
          ],
          "cells_en": [
            "Ch 3: Highlight Jhijhiya and Jat-Jatin.",
            "झिझिया (सिर पर दीप-घड़ा) व जट-जटिन (मिथिला का दाम्पत्य नृत्य-नाट्य)।",
            "Jhijhiya (lit clay pot dance) and Jat-Jatin (Mithila folk dance-drama)."
          ]
        },
        {
          "cells_hi": [
            "अ.4 (चित्रकला): पटना कलम की सबसे अनूठी विशेषता क्या है?",
            "यह विश्व की पहली चित्रकला शैली थी जिसने राजाओं के बजाय आम श्रमजीवियों (लोहार, कहार, मछली बेचने वाली) का यथार्थ चित्रण किया।",
            "It uniquely painted ordinary working people (artisans, vendors, bearers) instead of royalty."
          ],
          "cells_en": [
            "Ch 4: Unique hallmark of Patna Kalam?",
            "राजाओं के बजाय आम श्रमजीवियों व दैनिक जनजीवन का सूक्ष्म यथार्थ चित्रण।",
            "Realistic portrayal of everyday common workers rather than royal courts."
          ]
        },
        {
          "cells_hi": [
            "अ.5 (मधुबनी): मधुबनी चित्रकला के तीन रूप व प्रमुख कलाकार बताएँ।",
            "तीन रूप: भित्तिचित्र (कोहबर), अरिपन (आँगन) व पटचित्र; प्रमुख कलाकार: जगदंबा देवी, सीता देवी, गंगा देवी, महासुंदरी देवी।",
            "Three forms: Kohbar wall art, Aripan floor art, Patachitra; Masters: Jagdamba, Sita, Ganga & Mahasundari Devi."
          ],
          "cells_en": [
            "Ch 5: Forms and masters of Madhubani art?",
            "भित्तिचित्र, अरिपन व पटचित्र · सीता देवी, गंगा देवी, महासुंदरी देवी।",
            "Wall murals, Aripan, Patachitra · Sita Devi, Ganga Devi, Mahasundari Devi."
          ]
        },
        {
          "cells_hi": [
            "अ.6 (नाट्यकला): भिखारी ठाकुर का बिहार के रंगमंच में क्या योगदान है?",
            "भोजपुरी के शेक्सपियर भिखारी ठाकुर ने विदेशिया, बेटी बेचवा व गबरघिचोर द्वारा मनोरंजन को सामाजिक सुधार से जोड़ा।",
            "Known as Shakespeare of Bhojpuri, Bhikhari Thakur united folk drama with social reform via Bidesia and Beti Bechwa."
          ],
          "cells_en": [
            "Ch 6: Bhikhari Thakur’s theatre legacy?",
            "विदेशिया व बेटी बेचवा जैसे भोजपुरी लोकनाट्यों से समाज-सुधार व जनजागरण।",
            "Blended Bhojpuri folk theatre with social reform through Bidesia and Beti Bechwa."
          ]
        },
        {
          "cells_hi": [
            "अ.7 (सिनेमा): भारत की पहली भोजपुरी फिल्म कब और किसकी प्रेरणा से बनी?",
            "डॉ. राजेन्द्र प्रसाद की प्रेरणा से 1963 में \"गंगा मैया तोहे पियरी चढ़इबो\" (निर्माता विश्वनाथ शाहाबादी, पटकथा नज़ीर हुसैन) बनी।",
            "Inspired by Dr. Rajendra Prasad, \"Ganga Maiya Tohe Piyari Chadhaibo\" released in 1963."
          ],
          "cells_en": [
            "Ch 7: When and how was the first Bhojpuri film made?",
            "1963 में डॉ. राजेन्द्र प्रसाद की प्रेरणा से \"गंगा मैया तोहे पियरी चढ़इबो\"।",
            "In 1963, inspired by Dr. Rajendra Prasad (\"Ganga Maiya Tohe Piyari Chadhaibo\")."
          ]
        }
      ]
    },
    "concept_md_hi": "### सांस्कृतिक एकता का सार (वर्णिका भाग-1)\nवर्णिका भाग-1 के सातों अध्याय मिलकर यह सिद्ध करते हैं कि बिहार केवल एक भूभाग नहीं, बल्कि **मिथिला, भोजपुर, मगध, अंग और वज्जिका** की समृद्ध कला-धाराओं का जीवंत महासंगम है। लोकगायन से लेकर मधुबनी पेंटिंग और विदेशिया रंगमंच तक बिहार की कलाएँ सदैव आम मनुष्य के सुख-दुख और प्रकृति के सम्मान से जुड़ी रही हैं।",
    "concept_md_en": "### Cultural Unity of Varnika Part-1\nAll seven chapters affirm that Bihar is a living confluence of Mithila, Bhojpur, Magadh, Anga, and Bajjika arts — rooted in everyday dignity, community joy, and reverence for nature.",
    "exam_tip_hi": "वार्षिक परीक्षा में वर्णिका भाग-1 से **8 से 10 अंक** के वस्तुनिष्ठ व लघु-दीर्घ प्रश्न आते हैं — विशेषकर **मधुबनी चित्रकला**, **भिखारी ठाकुर (विदेशिया)** और **पटना कलम** से।",
    "exam_tip_en": "Varnika Part-1 contributes 8–10 marks annually — especially **Madhubani art**, **Bhikhari Thakur**, and **Patna Kalam**.",
    "glossary_terms": [
      {
        "term_hi": "मंजूषा कला",
        "term_en": "Manjusha Folk Painting",
        "pronunciation_hi": "मं-जू-षा क-ला",
        "definition_hi": "अंग प्रदेश (भागलपुर) की पारंपरिक लोक चित्रकला जो गुलाबी, हरे और पीले रंगों में बिहुला-विषहरी कथा दर्शाती है।",
        "definition_en": "Traditional Bhagalpur folk art in pink, green, and yellow illustrating the Bihula-Bishahari legend."
      },
      {
        "term_hi": "बिहार कोकिला",
        "term_en": "Nightingale of Bihar",
        "pronunciation_hi": "बि-हार को-कि-ला",
        "definition_hi": "बिहार की महान लोकगायिकाओं (विंध्यवासिनी देवी एवं शारदा सिन्हा) को प्रदत्त आदरणीय उपाधि।",
        "definition_en": "Revered honour bestowed on Bihar’s iconic folk singers Vindhyavasini Devi and Sharda Sinha."
      }
    ],
    "quick_check": {
      "q_hi": "मधुबनी चित्रकला के लिए सबसे पहले पद्मश्री सम्मान (1975) किस लोक-कलाकार को प्राप्त हुआ था?",
      "q_en": "Which Madhubani folk artist was the first to receive the Padma Shri award (1975)?",
      "answer_hi": "**जगदंबा देवी** को (तत्पश्चात सीता देवी, गंगा देवी, महासुंदरी देवी, बउआ देवी व दुलारी देवी को)।",
      "answer_en": "**Jagdamba Devi** (followed by Sita Devi, Ganga Devi, Mahasundari Devi, Baua Devi, and Dulari Devi)."
    }
  },
  {
    "id": "hin9-10-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर (वर्णिका)",
    "heading_en": "6. BSEB Class 9 Annual Exam Question Bank & Model Answers (Varnika)",
    "analogy_hi": "वर्णिका भाग-1 से पूछे जाने वाले सर्वाधिक संभावित OMR और 2M/5M प्रश्नों का सटीक संकलन नीचे है।",
    "analogy_en": "High-frequency annual exam question bank for Varnika Part-1.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति प्रश्न बैंक (वर्णिका भाग-1)",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Question Bank (Varnika Part-1)",
      "headers_hi": [
        "परीक्षा प्रारूप",
        "महत्वपूर्ण प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exam Format",
        "High-Yield Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "भोजपुरी का शेक्सपियर किसे कहा जाता है?",
            "भिखारी ठाकुर (विदेशिया लोकनाट्य के जनक)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who is called the Shakespeare of Bhojpuri?",
            "Bhikhari Thakur (creator of Bidesia)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "भारत की पहली भोजपुरी फिल्म कौन-सी थी?",
            "गंगा मैया तोहे पियरी चढ़इबो (1963)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Which was India’s first Bhojpuri film?",
            "Ganga Maiya Tohe Piyari Chadhaibo (1963)."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "पटना कलम शैली के अंतिम प्रमुख चित्रकार कौन थे?",
            "ईश्वरी प्रसाद वर्मा।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Who was the last major master of Patna Kalam?",
            "Ishwari Prasad Verma."
          ]
        },
        {
          "cells_hi": [
            "वार्षिक OMR (1M)",
            "मंजूषा चित्रकला बिहार के किस क्षेत्र से संबंधित है?",
            "भागलपुर (अंग प्रदेश)।"
          ],
          "cells_en": [
            "Annual OMR (1M)",
            "Manjusha painting belongs to which Bihar region?",
            "Bhagalpur (Anga region)."
          ]
        },
        {
          "cells_hi": [
            "लघु उत्तरीय (2M)",
            "अरिपन और कोहबर में क्या अंतर है?",
            "अरिपन आँगन में चावल के घोल से बना भूमिचित्र है; कोहबर नवदंपती के कमरे की दीवार पर बना मंगल भित्तिचित्र है।"
          ],
          "cells_en": [
            "Short Answer (2M)",
            "Distinguish Aripan and Kohbar.",
            "Aripan is rice-paste floor art; Kohbar is a bridal room wall mural."
          ]
        },
        {
          "cells_hi": [
            "दीर्घ उत्तरीय (5M)",
            "मधुबनी चित्रकला की विशेषताओं व वैश्विक प्रसिद्धि का वर्णन करें।",
            "भित्तिचित्र-अरिपन-पटचित्र, प्राकृतिक रंग, कचनी-भरनी शैली व पद्मश्री महिला कलाकार।"
          ],
          "cells_en": [
            "Long Answer (5M)",
            "Describe Madhubani painting’s features and global fame.",
            "Three forms, natural dyes, Kachni-Bharni styles & Padma Shri artists."
          ]
        }
      ]
    },
    "concept_md_hi": "### परीक्षक के विशेष मॉडल उत्तर (2 अंक)\n1. **प्रश्न:** *भारत रत्न उस्ताद बिस्मिल्ला खाँ का बिहार की संगीत साधना से क्या संबंध है?*\n   - **मॉडल उत्तर:** उस्ताद बिस्मिल्ला खाँ का जन्म बिहार के **डुमराँव (बक्सर)** में हुआ था। उन्होंने सोन नदी के किनारे उगने वाली नरकट से बजने वाली **शहनाई** को विश्व-मंच पर प्रतिष्ठा दिलाई और 15 अगस्त 1947 को लाल किले पर मंगलध्वनि बजाई।\n2. **प्रश्न:** *प्रथम भोजपुरी फिल्म के निर्माण में डॉ. राजेन्द्र प्रसाद की क्या भूमिका थी?*\n   - **मॉडल उत्तर:** देश के प्रथम राष्ट्रपति डॉ. राजेन्द्र प्रसाद ने पटना में अभिनेता नज़ीर हुसैन को अपनी मातृभाषा भोजपुरी में एक स्वच्छ, पारिवारिक फिल्म बनाने के लिए प्रेरित किया, जिसके फलस्वरूप 1963 में **गंगा मैया तोहे पियरी चढ़इबो** बनी।",
    "concept_md_en": "### Examiner Model Answers (2 Marks)\n1. **Q:** *How is Ustad Bismillah Khan linked to Bihar’s musical heritage?* **Ans:** Born in **Dumraon (Buxar), Bihar**, he elevated the Shehnai to classical world acclaim and played at Red Fort on 15 August 1947.\n2. **Q:** *How did Dr. Rajendra Prasad inspire the first Bhojpuri film?* **Ans:** He encouraged actor Nazir Hussain in Patna to craft a clean Bhojpuri family film, culminating in *Ganga Maiya Tohe Piyari Chadhaibo* (1963).",
    "exam_tip_hi": "यदि वार्षिक परीक्षा में **\"बिहार की सांस्कृतिक विरासत\"** पर निबंध आए, तो वर्णिका भाग-1 के सभी 7 अध्यायों (मधुबनी, पटना कलम, छठ गीत, भिखारी ठाकुर, दरभंगा घराना, बिस्मिल्ला खाँ) का उल्लेख करने से 10/10 अंक मिल सकते हैं!",
    "exam_tip_en": "Reuse Varnika Part-1 facts (Madhubani, Patna Kalam, Bhikhari Thakur, Bismillah Khan) in any essay on Bihar’s cultural heritage to score full 10/10!",
    "glossary_terms": [
      {
        "term_hi": "कचनी व भरनी",
        "term_en": "Kachni & Bharni Styles",
        "pronunciation_hi": "क-च-नी व भर-नी",
        "definition_hi": "मधुबनी चित्रकला की दो प्रमुख तकनीकी शैलियाँ — कचनी में सूक्ष्म रेखाएँ और भरनी में चटख प्राकृतिक रंग भरे जाते हैं।",
        "definition_en": "Two hallmark Madhubani techniques: fine line-work (Kachni) and vibrant colour-fill (Bharni)."
      },
      {
        "term_hi": "कन्यादान (1965)",
        "term_en": "Kanyadan (First Maithili Film)",
        "pronunciation_hi": "कन्-या-दान",
        "definition_hi": "हरिमोहन झा के उपन्यास पर आधारित बिहार की प्रथम मैथिली चलचित्र फिल्म।",
        "definition_en": "Bihar’s landmark first Maithili feature film (1965), based on Harimohan Jha’s novel."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार की प्रथम भोजपुरी फिल्म \"गंगा मैया तोहे पियरी चढ़इबो (1963)\" का प्रथम प्रदर्शन पटना के किस सिनेमा हॉल में हुआ था?",
      "q_en": "In which Patna theatre did India’s first Bhojpuri film premiere in 1963?",
      "answer_hi": "पटना के **वीणा सिनेमा** हॉल में।",
      "answer_en": "At **Veena Cinema**, Patna."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "लोकगायन व संगीत",
      "fact_hi": "5 लोकगीत वर्ग (संस्कार, पर्व, श्रम, ऋतु, गाथा) · घराने: दरभंगा (ध्रुपद), बेतिया, डुमराँव (शहनाई — बिस्मिल्ला खाँ), गया (ठुमरी)।",
      "fact_en": "5 folk-song genres · Gharanas: Darbhanga & Bettiah (Dhrupad), Dumraon (Shehnai), Gaya (Thumri)."
    },
    {
      "tag": "नृत्य व नाट्यकला",
      "fact_hi": "झिझिया, जट-जटिन, कठघोड़वा, धोबिया, डोमकच · भोजपुरी के शेक्सपियर: भिखारी ठाकुर (कुतुबपुर, छपरा — विदेशिया)।",
      "fact_en": "Jhijhiya, Jat-Jatin, Domkach · Shakespeare of Bhojpuri: Bhikhari Thakur (Bidesia)."
    },
    {
      "tag": "चित्रकला व मधुबनी",
      "fact_hi": "पटना कलम (सेवकराम, हुलास लाल, ईश्वरी प्रसाद वर्मा) · मंजूषा (भागलपुर) · मधुबनी (कोहबर, अरिपन · जगदंबा देवी, सीता देवी, गंगा देवी)।",
      "fact_en": "Patna Kalam (Sevak Ram, Ishwari Prasad) · Manjusha (Bhagalpur) · Madhubani (Kohbar, Aripan, Sita/Ganga Devi)."
    },
    {
      "tag": "बिहार सिनेमा",
      "fact_hi": "प्रथम भोजपुरी: गंगा मैया तोहे पियरी चढ़इबो (1963) · प्रथम मैथिली: कन्यादान (1965) · प्रथम मगही: भैया (1961)।",
      "fact_en": "First Bhojpuri: Ganga Maiya... (1963) · First Maithili: Kanyadan (1965) · First Magahi: Bhaiya (1961)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मंजूषा कला को मधुबनी से और पटना कलम को मुगल दरबारी चित्रकला से मिला देना।",
      "mistake_en": "Confusing Manjusha with Madhubani or Patna Kalam with royal Mughal art.",
      "fix_hi": "मंजूषा = भागलपुर (अंग प्रदेश, 3 रंग); मधुबनी = मिथिला; पटना कलम = आम श्रमजीवियों का यथार्थ चित्रण।",
      "fix_en": "Manjusha = Bhagalpur; Madhubani = Mithila; Patna Kalam = everyday working people."
    },
    {
      "mistake_hi": "पहली भोजपुरी फिल्म और पहली मैथिली फिल्म के वर्ष बदल देना।",
      "mistake_en": "Mixing up the years of the first Bhojpuri and Maithili films.",
      "fix_hi": "मगही \"भैया\" = 1961; भोजपुरी \"गंगा मैया...\" = **1963**; मैथिली \"कन्यादान\" = **1965**।",
      "fix_en": "Magahi Bhaiya = 1961; Bhojpuri Ganga Maiya = **1963**; Maithili Kanyadan = **1965**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "मधुबनी चित्रकला के रूप, प्राकृतिक रंग व प्रसिद्ध कलाकार",
      "topic_en": "Forms, natural pigments & artists of Madhubani painting",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भिखारी ठाकुर (विदेशिया) और पटना कलम का सांस्कृतिक महत्व",
      "topic_en": "Bhikhari Thakur’s Bidesia & Patna Kalam significance",
      "years": [
        "2020",
        "2022",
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
  'bseb-9-mil-hi-ch10',
  3,
  'छात्र वर्णिका भाग-1 के सभी 7 अध्यायों के माध्यम से बिहार के लोकगायन, संगीत घरानों, लोकनृत्य, पटना कलम, मधुबनी, भिखारी ठाकुर के रंगमंच व बिहार के सिनेमा इतिहास का गौरवपूर्ण ज्ञान अर्जित करेंगे।',
  'Students will master all 7 chapters of Varnika Part-1 covering Bihar’s folk songs, music gharanas, dances, Patna Kalam, Madhubani, Bhikhari Thakur’s theatre, and regional cinema.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "बिहार का लोकगायन, संगीत घराने और नृत्यकला (अध्याय 1–3)",
    "phase_en": "Folk Singing, Classical Gharanas & Folk Dances (Ch 1–3)",
    "teacher_action_hi": "बिहार का सरल मानचित्र बनाकर मिथिला (दरभंगा ध्रुपद, झिझिया, जट-जटिन), भोजपुर (बिस्मिल्ला खाँ, धोबिया) और गया (ठुमरी) को अंकित करें।",
    "teacher_action_en": "Sketch a simple Bihar map marking Mithila, Bhojpur, Dumraon, and Gaya musical and dance traditions.",
    "student_check_hi": "छात्रों से बिहार के 4 संगीत घरानों और 4 लोकगीत प्रकारों के नाम सुनें।",
    "student_check_en": "Cold-call students for Bihar’s 4 music gharanas and 4 folk-song genres."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "पटना कलम, मंजूषा और मधुबनी चित्रकला (अध्याय 4–5)",
    "phase_en": "Patna Kalam, Manjusha & Madhubani Art (Ch 4–5)",
    "teacher_action_hi": "ब्लैकबोर्ड पर मधुबनी के तीन रूप (भित्तिचित्र, अरिपन, पटचित्र), प्राकृतिक रंग और पटना कलम बनाम मंजूषा का अंतर स्पष्ट करें।",
    "teacher_action_en": "Map Madhubani’s three forms, natural dyes, and compare Patna Kalam vs. Manjusha art on the board.",
    "student_check_hi": "तीन छात्रों से मधुबनी की पद्मश्री महिला कलाकारों व पटना कलम के चित्रकारों के नाम पूछें।",
    "student_check_en": "Ask three students to name Padma Shri Madhubani masters and Patna Kalam painters."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "भिखारी ठाकुर की नाट्यकला एवं बिहार का सिनेमा संसार (अध्याय 6–7)",
    "phase_en": "Bhikhari Thakur’s Theatre & Bihar’s Cinema World (Ch 6–7)",
    "teacher_action_hi": "भिखारी ठाकुर के \"विदेशिया\" और 1961–1963–1965 की प्रथम क्षेत्रीय फिल्मों (भैया, गंगा मैया तोहे पियरी चढ़इबो, कन्यादान) की समयरेखा समझाएँ।",
    "teacher_action_en": "Present Bhikhari Thakur’s legacy and the 1961–1963–1965 regional cinema milestones.",
    "student_check_hi": "सभी छात्रों से वर्णिका के सभी 7 अध्यायों की एक-पंक्ति सारांश तालिका कॉपी में जाँचें।",
    "student_check_en": "Verify every student’s 7-chapter summary matrix in their notebook."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — वर्णिका भाग-1 (सभी 7 अध्याय)",
    "heading_en": "Blackboard Master Box — Varnika Part-1 (All 7 Chapters)",
    "points_hi": [
      "1–2. लोकगायन व संगीत: सोहर-छठ-जँतसार-कजरी · घराने: दरभंगा (ध्रुपद), डुमराँव (शहनाई), गया (ठुमरी)",
      "3 & 6. नृत्य व नाट्य: झिझिया, जट-जटिन, डोमकच · भिखारी ठाकुर (भोजपुरी के शेक्सपियर — विदेशिया)",
      "4–5. चित्रकला: पटना कलम (आम जनजीवन), मंजूषा (भागलपुर), मधुबनी (कोहबर, अरिपन · सीता देवी, गंगा देवी)",
      "7. सिनेमा: भैया (1961, मगही) · गंगा मैया तोहे पियरी चढ़इबो (1963, भोजपुरी) · कन्यादान (1965, मैथिली)"
    ],
    "points_en": [
      "1–2. Folk & Music: Sohar-Chhath-Jantsar · Darbhanga (Dhrupad), Dumraon (Shehnai), Gaya (Thumri)",
      "3 & 6. Dance & Theatre: Jhijhiya, Jat-Jatin, Domkach · Bhikhari Thakur (Bidesia)",
      "4–5. Painting: Patna Kalam, Manjusha (Bhagalpur), Madhubani (Kohbar, Aripan, Sita/Ganga Devi)",
      "7. Cinema: Bhaiya (1961 Magahi) · Ganga Maiya... (1963 Bhojpuri) · Kanyadan (1965 Maithili)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "बिहार सांस्कृतिक मानचित्र मिलान — 5-मिनट टीम खेल",
    "title_en": "Bihar Cultural Map Match — 5-Min Team Game",
    "materials_hi": "केवल चॉक व ब्लैकबोर्ड (बिहार के 5 अंचल)",
    "materials_en": "Chalkboard showing 5 regions of Bihar",
    "steps_hi": "शिक्षक कला-रूप बोलें (मंजूषा, विदेशिया, झिझिया, शहनाई, पटना कलम, ध्रुपद, अरिपन) और छात्र तुरंत उसका जिला/अंचल (भागलपुर, छपरा, मिथिला, डुमराँव, पटना, दरभंगा) बताएँ।",
    "steps_en": "Teacher names an art form and students rapidly call out its home district/region in Bihar."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "वर्णिका भाग-1 के सभी 7 अध्यायों के नाम और प्रत्येक अध्याय के 3 प्रमुख तथ्य लिखें।",
    "task_en": "List all 7 Varnika Part-1 chapter titles with 3 key facts each."
  },
  {
    "level": "BOARD",
    "task_hi": "\"पटना कलम की विशेषता\" और \"झिझिया लोकनृत्य\" पर 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers on Patna Kalam and Jhijhiya folk dance."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"मधुबनी चित्रकला: बिहार से विश्व-मंच तक की गौरवशाली यात्रा\" विषय पर 150 शब्दों का 5-अंकीय मॉडल उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark answer on Madhubani painting’s journey from rural Bihar to world acclaim."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि मधुबनी पेंटिंग केवल कागज़ पर बाजारू रंगों से बनती है।",
    "misconception_en": "Students think Madhubani art began on paper using synthetic dyes.",
    "correction_hi": "स्पष्ट करें कि मूलतः यह मिथिला की महिलाओं द्वारा मिट्टी की दीवारों (**कोहबर/गोसाँई घर**) व आँगन (**अरिपन**) पर प्राकृतिक रंगों से बनाई जाने वाली मांगलिक लोककला थी।",
    "correction_en": "Clarify that it originated as ceremonial wall murals and rice-paste floor art using natural pigments by Mithila women."
  },
  {
    "misconception_hi": "छात्र \"गंगा मैया तोहे पियरी चढ़इबो\" को 1980 के दशक की आधुनिक फिल्म समझ लेते हैं।",
    "misconception_en": "Students assume the first Bhojpuri film was made in the 1980s.",
    "correction_hi": "याद रखें: यह कालजयी फिल्म **1963 ई.** में डॉ. राजेन्द्र प्रसाद की प्रेरणा से बनी थी।",
    "correction_en": "Emphasize it premiered in **1963**, inspired by Dr. Rajendra Prasad."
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
    '10000025-0010-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'लोकगायन व घराने फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'बिहार के प्रमुख संगीत घरानों और लोकगीत श्रेणियों को दोहराएँ।',
    'Recall Bihar’s classical music gharanas and folk song genres.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "दरभंगा, डुमराँव, गया घराने और बिहार के 5 लोकगीत वर्ग बताएँ।",
  "front_en": "Name the Darbhanga, Dumraon, and Gaya Gharanas plus Bihar’s 5 folk-song categories.",
  "back_hi": "दरभंगा व बेतिया = ध्रुपद गायन (रामचतुर मल्लिक) · डुमराँव = शहनाई (उस्ताद बिस्मिल्ला खाँ) · गया = ठुमरी · 5 लोकगीत वर्ग: संस्कार, पर्व, श्रम, ऋतु, गाथा।",
  "back_en": "Darbhanga/Bettiah = Dhrupad · Dumraon = Shehnai (Bismillah Khan) · Gaya = Thumri · 5 Folk types: Ritual, Festival, Work, Season, Ballad.",
  "pronunciation_hi": "ध्रु-पद · बिस्-मिल्-ला खाँ · जँ-त-सार",
  "mnemonic_hi": "ट्रिक: दरभंगा-ध्रुपद · डुमराँव-शहनाई · गया-ठुमरी!",
  "mnemonic_en": "Tip: Darbhanga-Dhrupad · Dumraon-Shehnai · Gaya-Thumri!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'मधुबनी-पटना-सिनेमा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'मधुबनी चित्रकला, भिखारी ठाकुर और बिहार की तीन प्रथम क्षेत्रीय फिल्मों को याद करें।',
    'Recall Madhubani art, Bhikhari Thakur, and Bihar’s three landmark first films.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मधुबनी के 3 रूप, भोजपुरी के शेक्सपियर और 1961–1963–1965 की प्रथम फिल्में बताएँ।",
  "front_en": "Name Madhubani’s 3 forms, Shakespeare of Bhojpuri, and the 1961–1963–1965 first films.",
  "back_hi": "मधुबनी: भित्तिचित्र (कोहबर), अरिपन, पटचित्र · भोजपुरी के शेक्सपियर: भिखारी ठाकुर (विदेशिया) · फिल्में: भैया (1961, मगही), गंगा मैया तोहे पियरी चढ़इबो (1963, भोजपुरी), कन्यादान (1965, मैथिली)।",
  "back_en": "Madhubani: Wall murals, Aripan, Patachitra · Bhikhari Thakur (Bidesia) · Films: Bhaiya (1961 Magahi), Ganga Maiya... (1963 Bhojpuri), Kanyadan (1965 Maithili).",
  "pronunciation_hi": "अ-रि-पन · को-ह-बर · वि-दे-सि-या",
  "mnemonic_hi": "ट्रिक: 61 मगही भैया · 63 भोजपुरी गंगा मैया · 65 मैथिली कन्यादान!",
  "mnemonic_en": "Tip: 61 Magahi Bhaiya · 63 Bhojpuri Ganga Maiya · 65 Maithili Kanyadan!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'बिहार कला-अंचल मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A की बिहार कला को स्तंभ B के सही केंद्र/प्रवर्तक से मिलाएँ:',
    'Match each Bihar art form in Column A with its correct home/pioneer in Column B:',
    NULL, NULL,
    'मिथिला, अंग, भोजपुर और पटना की पहचान सही जोड़ें।', 'Pair Mithila, Anga, Bhojpur, and Patna traditions accurately.',
    'मंजूषा कला = भागलपुर (अंग), विदेशिया = भिखारी ठाकुर (छपरा), मधुबनी चित्रकला = सीता देवी व गंगा देवी, पटना कलम = आम श्रमजीवियों का चित्रण।', 'All four pairs accurately reflect Varnika Part-1.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "बिहार की कलाओं को उनके सही केंद्र से मिलाएँ",
  "instruction_en": "Match Bihar art forms with their exact centers",
  "pairs": [
    {
      "id": "h9c10-m1",
      "left_hi": "मंजूषा चित्रकला",
      "left_en": "Manjusha Painting",
      "right_hi": "भागलपुर (अंग प्रदेश — बिहुला-विषहरी)",
      "right_en": "Bhagalpur (Anga — Bihula-Bishahari)"
    },
    {
      "id": "h9c10-m2",
      "left_hi": "विदेशिया लोकनाट्य",
      "left_en": "Bidesia Folk Theatre",
      "right_hi": "भिखारी ठाकुर (कुतुबपुर, छपरा)",
      "right_en": "Bhikhari Thakur (Kutubpur, Chhapra)"
    },
    {
      "id": "h9c10-m3",
      "left_hi": "मधुबनी चित्रकला",
      "left_en": "Madhubani Painting",
      "right_hi": "सीता देवी, गंगा देवी व महासुंदरी देवी",
      "right_en": "Sita Devi, Ganga Devi & Mahasundari Devi"
    },
    {
      "id": "h9c10-m4",
      "left_hi": "पटना कलम शैली",
      "left_en": "Patna Kalam Style",
      "right_hi": "सेवकराम व ईश्वरी प्रसाद वर्मा (आम जनजीवन)",
      "right_en": "Sevak Ram & Ishwari Prasad (common workers)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'भिखारी ठाकुर से जुड़ा प्रसिद्ध वाक्य सही क्रम में सजाएँ:',
    'Arrange the factual sentence on Bhikhari Thakur in order:',
    NULL, NULL,
    '"भिखारी ठाकुर" से शुरू कर "जाता है" पर समाप्त करें।', 'Start with "भिखारी ठाकुर" and conclude with "जाता है".',
    'सही वाक्य: "भिखारी ठाकुर को भोजपुरी का शेक्सपियर और लोकनाट्य सम्राट कहा जाता है"।', 'Correct sentence: "भिखारी ठाकुर को भोजपुरी का शेक्सपियर और लोकनाट्य सम्राट कहा जाता है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भिखारी ठाकुर के सम्मान का सटीक वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on Bhikhari Thakur’s honour",
  "grammar_formula": "कर्मवाच्य संरचना: कर्म (भिखारी ठाकुर को) + उपाधि + संयुक्त क्रिया (कहा जाता है)",
  "tokens": [
    "भिखारी",
    "ठाकुर",
    "को",
    "भोजपुरी",
    "का",
    "शेक्सपियर",
    "और",
    "लोकनाट्य",
    "सम्राट",
    "कहा",
    "जाता",
    "है"
  ],
  "distractors": [
    "चित्रकार",
    "वैज्ञानिक"
  ],
  "correct_sentence": "भिखारी ठाकुर को भोजपुरी का शेक्सपियर और लोकनाट्य सम्राट कहा जाता है",
  "pronunciation_hi": "भि-खा-री ठा-कुर को भोज-पु-री का शेक्-स-पि-यर और लोक-नाट्-य सम-राट क-हा जा-ता है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'प्रथम भोजपुरी फिल्म का ऐतिहासिक वाक्य क्रम में बनाएँ:',
    'Build the historical sentence about India’s first Bhojpuri film:',
    NULL, NULL,
    '"गंगा मैया" से आरंभ कर "फिल्म थी" पर समाप्त करें।', 'Begin with "गंगा मैया" and end with "फिल्म थी".',
    'सही वाक्य: "गंगा मैया तोहे पियरी चढ़इबो भारत की पहली भोजपुरी फिल्म थी"।', 'Correct sentence: "गंगा मैया तोहे पियरी चढ़इबो भारत की पहली भोजपुरी फिल्म थी".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "प्रथम भोजपुरी फिल्म का तथ्यात्मक वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on the first Bhojpuri film",
  "grammar_formula": "कर्ता (गंगा मैया तोहे पियरी चढ़इबो) + संबंध पदबंध + पूरक + क्रिया",
  "tokens": [
    "गंगा",
    "मैया",
    "तोहे",
    "पियरी",
    "चढ़इबो",
    "भारत",
    "की",
    "पहली",
    "भोजपुरी",
    "फिल्म",
    "थी"
  ],
  "distractors": [
    "अंतिम",
    "मूक"
  ],
  "correct_sentence": "गंगा मैया तोहे पियरी चढ़इबो भारत की पहली भोजपुरी फिल्म थी",
  "pronunciation_hi": "गं-गा मै-या तो-हे पि-य-री च-ढ़-इ-बो भा-रत की पह-ली भोज-पु-री फ़िल्म थी"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB 2-अंकीय प्रश्न "पटना कलम चित्रकला शैली की सबसे अनूठी विशेषता क्या है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer for "What is the most unique feature of Patna Kalam painting?"',
    NULL, NULL,
    'राजाओं के बजाय आम श्रमजीवियों के यथार्थ जीवन व प्रमुख चित्रकारों का उल्लेख चुनें।', 'Pick the response emphasizing common working people and key masters like Sevak Ram.',
    'पटना कलम विश्व की पहली चित्रकला शैली थी जिसने राजदरबार के बजाय लोहार, कहार, धोबी और मछली बेचने वाली जैसे आम श्रमजीवियों का सूक्ष्म यथार्थ चित्रण किया।', 'Patna Kalam uniquely depicted everyday artisans, vendors, and bearers with fine realism rather than royal courts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: पटना कलम चित्रकला शैली (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Patna Kalam Painting Style (2 Marks)",
  "prompt_hi": "परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "पटना कलम में केवल बड़े सम्राटों और उनके युद्धों के विशाल भित्तिचित्र बनाए जाते थे।",
      "label_en": "Patna Kalam painted only gigantic battle murals of kings."
    },
    {
      "id": "c2",
      "icon": "FileText",
      "label_hi": "पटना कलम विश्व की पहली ऐसी अनूठी शैली थी जिसने राजदरबार के बजाय लोहार, बढ़ई, कहार व मछली बेचने वाली जैसे आम श्रमजीवियों के दैनिक जीवन का सूक्ष्म यथार्थ चित्रण किया (प्रमुख कलाकार: सेवकराम, हुलास लाल, ईश्वरी प्रसाद वर्मा)।",
      "label_en": "Patna Kalam uniquely focused on realistic everyday portraits of common working people — blacksmiths, palanquin bearers, and fish-sellers — led by masters Sevak Ram, Hulas Lal, and Ishwari Prasad Verma."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "पटना कलम में केवल चावल के घोल से आँगन में अरिपन बनाया जाता है।",
      "label_en": "Patna Kalam consists solely of rice-paste floor Aripan."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "यह भागलपुर के बिहुला-विषहरी लोकनाट्य की एक नृत्य शैली है।",
      "label_en": "It is a folk dance from Bhagalpur’s Bihula festival."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'झिझिया लोकनृत्य', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिहार के किस प्रसिद्ध लोकनृत्य में महिलाएँ सिर पर अनेक छिद्रों वाले मिट्टी के घड़े में जलता दीपक रखकर नृत्य करती हैं?',
    'In which famous folk dance of Bihar do women balance a perforated clay pot holding a lit lamp on their heads?',
    $json$[{"key":"A","text_hi":"झिझिया","text_en":"Jhijhiya"},{"key":"B","text_hi":"कठघोड़वा","text_en":"Kathghodwa"},{"key":"C","text_hi":"धोबिया","text_en":"Dhobia"},{"key":"D","text_hi":"छऊ","text_en":"Chhau"}]$json$::jsonb, 'A',
    'यह मिथिला-तिरहुत में दुर्गा पूजा (नवरात्रि) की रात्रि में किया जाता है।', 'Performed in Mithila-Tirhut during Navratri nights.',
    'झिझिया मिथिला व तिरहुत का विश्वप्रसिद्ध लोकनृत्य है जिसमें छिद्रित घड़े में दीपक रखकर माँ दुर्गा की स्तुति की जाती है।', 'Jhijhiya is Mithila’s iconic lamp-pot dance offered during Navratri.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'भोजपुरी के शेक्सपियर', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"विदेशिया" लोकनाट्य के अमर रचयिता किसे "भोजपुरी का शेक्सपियर" कहा जाता है?',
    'Who created the folk drama "Bidesia" and is honoured as the "Shakespeare of Bhojpuri"?',
    $json$[{"key":"A","text_hi":"विद्यापति","text_en":"Vidyapati"},{"key":"B","text_hi":"भिखारी ठाकुर","text_en":"Bhikhari Thakur"},{"key":"C","text_hi":"महेंदर मिसिर","text_en":"Mahendar Misir"},{"key":"D","text_hi":"हरिमोहन झा","text_en":"Harimohan Jha"}]$json$::jsonb, 'B',
    'उनका जन्म सारण (छपरा) के कुतुबपुर गाँव में हुआ था।', 'He was born in Kutubpur village, Saran (Chhapra).',
    'भिखारी ठाकुर को भोजपुरी का शेक्सपियर और लोकनाट्य का सम्राट कहा जाता है।', 'Bhikhari Thakur is revered as the Shakespeare of Bhojpuri.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'प्रथम भोजपुरी फिल्म', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'भारत की पहली भोजपुरी फिल्म "गंगा मैया तोहे पियरी चढ़इबो" किस वर्ष प्रदर्शित हुई थी?',
    'In which year was India’s first Bhojpuri film "Ganga Maiya Tohe Piyari Chadhaibo" released?',
    $json$[{"key":"A","text_hi":"1947 ई.","text_en":"1947"},{"key":"B","text_hi":"1955 ई.","text_en":"1955"},{"key":"C","text_hi":"1963 ई.","text_en":"1963"},{"key":"D","text_hi":"1975 ई.","text_en":"1975"}]$json$::jsonb, 'C',
    'इसका पहला प्रदर्शन 22 फरवरी को पटना के वीणा सिनेमा में हुआ था।', 'It premiered on 22 February at Veena Cinema, Patna.',
    '22 फरवरी 1963 को भारत की पहली भोजपुरी फिल्म "गंगा मैया तोहे पियरी चढ़इबो" प्रदर्शित हुई।', '"Ganga Maiya Tohe Piyari Chadhaibo" premiered in 1963.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'मंजूषा कला अंचल', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिहुला-विषहरी लोकगाथा से जुड़ी "मंजूषा चित्रकला" बिहार के किस जिले/अंचल की पहचान है?',
    'Manjusha painting linked to the Bihula-Bishahari legend belongs to which region of Bihar?',
    $json$[{"key":"A","text_hi":"मधुबनी","text_en":"Madhubani"},{"key":"B","text_hi":"गया","text_en":"Gaya"},{"key":"C","text_hi":"बक्सर","text_en":"Buxar"},{"key":"D","text_hi":"भागलपुर (अंग प्रदेश)","text_en":"Bhagalpur (Anga region)"}]$json$::jsonb, 'D',
    'यह सिल्क सिटी और प्राचीन चंपानगरी के रूप में प्रसिद्ध है।', 'Famous as Silk City and ancient Champanagari.',
    'मंजूषा कला बिहार के भागलपुर (अंग प्रदेश) की अद्वितीय लोक चित्रकला है।', 'Manjusha art is the signature folk painting of Bhagalpur (Anga region).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'दरभंगा घराना गायन', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिहार का विश्वप्रसिद्ध "दरभंगा घराना" किस शास्त्रीय संगीत शैली का प्रमुख केंद्र रहा है?',
    'Bihar’s renowned "Darbhanga Gharana" is a leading center of which classical music style?',
    $json$[{"key":"A","text_hi":"ध्रुपद गायन","text_en":"Dhrupad vocal music"},{"key":"B","text_hi":"कव्वाली","text_en":"Qawwali"},{"key":"C","text_hi":"ग़ज़ल","text_en":"Ghazal"},{"key":"D","text_hi":"पाश्चात्य जैज़","text_en":"Western Jazz"}]$json$::jsonb, 'A',
    'पं. रामचतुर मल्लिक और पं. सियाराम तिवारी इसी शैली के महानायक थे।', 'Maestros Pt. Ramchatur Mallik and Pt. Siyaram Tiwari belonged to this tradition.',
    'दरभंगा व बेतिया घराने भारत में प्राचीन ध्रुपद-धमार गायन के सर्वश्रेष्ठ केंद्र हैं।', 'Darbhanga and Bettiah Gharanas are premier centers of classical Dhrupad.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'जँतसार श्रमगीत', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'बिहार के लोकगायन में "जँतसार" किस अवसर पर गाया जाने वाला पारंपरिक गीत है?',
    'In Bihar’s folk singing tradition, on what occasion is "Jantsar" traditionally sung?',
    $json$[{"key":"A","text_hi":"होली खेलते समय","text_en":"During Holi"},{"key":"B","text_hi":"भोर में जाता (चक्की) पीसते समय","text_en":"While grinding grain on a stone mill at dawn"},{"key":"C","text_hi":"जनेऊ संस्कार पर","text_en":"During sacred-thread ceremony"},{"key":"D","text_hi":"विदाई के समय","text_en":"During bridal farewell"}]$json$::jsonb, 'B',
    'इसके नाम में ही "जाता" (हाथ की पत्थर की चक्की) छिपा है।', 'Its name literally comes from "Jata" (hand stone mill).',
    'जँतसार एक प्रमुख श्रमगीत है जिसे महिलाएँ जाता (चक्की) पीसते समय थकान दूर करने के लिए गाती हैं।', 'Jantsar is a classic Bihar work song sung while grinding grain on a stone mill.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'प्रथम मैथिली फिल्म', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'हरिमोहन झा के प्रसिद्ध उपन्यास पर आधारित बिहार की प्रथम मैथिली फिल्म (1965) कौन-सी थी?',
    'Which was Bihar’s first Maithili film (1965), adapted from Harimohan Jha’s famous novel?',
    $json$[{"key":"A","text_hi":"भैया","text_en":"Bhaiya"},{"key":"B","text_hi":"विदेशिया","text_en":"Bidesia"},{"key":"C","text_hi":"कन्यादान","text_en":"Kanyadan"},{"key":"D","text_hi":"नदिया के पार","text_en":"Nadiya ke Paar"}]$json$::jsonb, 'C',
    'इसके निर्देशक फणी मजूमदार थे और नाम विवाह की एक प्रमुख रस्म से जुड़ा है।', 'Directed by Phani Majumdar; titled after a sacred wedding ritual.',
    '1965 ई. में बनी "कन्यादान" प्रथम मैथिली फिल्म थी।', '"Kanyadan" (1965) was the first Maithili feature film.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'मधुबनी अरिपन', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'मधुबनी चित्रकला की परंपरा में आँगन में पिसे हुए चावल के घोल (पिठार) से बनाई जाने वाली मांगलिक आकृति क्या कहलाती है?',
    'In Madhubani tradition, what is the auspicious floor design drawn with rice paste (pithar) called?',
    $json$[{"key":"A","text_hi":"कचनी","text_en":"Kachni"},{"key":"B","text_hi":"कोहबर","text_en":"Kohbar"},{"key":"C","text_hi":"पटना कलम","text_en":"Patna Kalam"},{"key":"D","text_hi":"अरिपन","text_en":"Aripan"}]$json$::jsonb, 'D',
    'इसे बंगाल में अल्पना और राजस्थान में मांडना कहा जाता है।', 'Equivalent to Bengal’s Alpana and Rajasthan’s Mandana.',
    'मिथिला में आँगन में चावल के घोल से बनाई जाने वाली लोक-आकृति "अरिपन" कहलाती है।', 'Auspicious Mithila rice-paste floor art is known as "Aripan."',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'Exam Pool: पटना कलम के अंतिम चित्रकार', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पटना कलम चित्रकला शैली के अंतिम प्रमुख प्रतिनिधि चित्रकार कौन माने जाते हैं?',
    'Who is regarded as the last major representative painter of the Patna Kalam style?',
    $json$[{"key":"A","text_hi":"ईश्वरी प्रसाद वर्मा","text_en":"Ishwari Prasad Verma"},{"key":"B","text_hi":"अमृता शेरगिल","text_en":"Amrita Sher-Gil"},{"key":"C","text_hi":"राजा रवि वर्मा","text_en":"Raja Ravi Varma"},{"key":"D","text_hi":"नंदलाल बसु","text_en":"Nandalal Bose"}]$json$::jsonb, 'A',
    'सेवकराम और हुलास लाल के बाद इन्होंने इस परंपरा को 20वीं सदी तक जीवित रखा।', 'Following Sevak Ram and Hulas Lal, he carried the style into the 20th century.',
    'ईश्वरी प्रसाद वर्मा पटना कलम के अंतिम प्रमुख महान चित्रकार थे।', 'Ishwari Prasad Verma was the last great master of Patna Kalam.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'Exam Pool: विद्यापति के शिवगीत', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'महाकवि विद्यापति द्वारा रचित भगवान शिव के भक्ति लोकगीत बिहार में किस नाम से प्रसिद्ध हैं?',
    'By what name are Mahakavi Vidyapati’s devotional Shiva folk songs famous in Bihar?',
    $json$[{"key":"A","text_hi":"कव्वाली और तराना","text_en":"Qawwali & Tarana"},{"key":"B","text_hi":"नचारी और महेशवाणी","text_en":"Nachari & Maheshvani"},{"key":"C","text_hi":"बिरहा और आल्हा","text_en":"Biraha & Alha"},{"key":"D","text_hi":"टप्पा और ख्याल","text_en":"Tappa & Khayal"}]$json$::jsonb, 'B',
    'महेश (शिव) की वाणी से एक नाम सीधे जुड़ा है।', 'One name literally means "words for Mahesh (Shiva)."',
    'महाकवि विद्यापति के शिव-भक्ति गीत "नचारी" और "महेशवाणी" बिहार की संगीत साधना के अमूल्य रत्न हैं।', 'Vidyapati’s Shiva hymns are celebrated as Nachari and Maheshvani.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'Exam Pool: मधुबनी प्रथम पद्मश्री', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'मधुबनी चित्रकला को अंतर्राष्ट्रीय गौरव दिलाने के लिए सन् 1975 में सर्वप्रथम किस महिला कलाकार को पद्मश्री मिला?',
    'Which woman artist became the very first Madhubani painter to receive the Padma Shri in 1975?',
    $json$[{"key":"A","text_hi":"विंध्यवासिनी देवी","text_en":"Vindhyavasini Devi"},{"key":"B","text_hi":"शारदा सिन्हा","text_en":"Sharda Sinha"},{"key":"C","text_hi":"जगदंबा देवी","text_en":"Jagdamba Devi"},{"key":"D","text_hi":"चक्रवर्ती देवी","text_en":"Chakravarti Devi"}]$json$::jsonb, 'C',
    'उनके बाद सीता देवी, गंगा देवी, महासुंदरी देवी और दुलारी देवी को भी पद्मश्री मिला।', 'She paved the way for Sita Devi, Ganga Devi, Mahasundari Devi, and Dulari Devi.',
    'जगदंबा देवी 1975 में पद्मश्री पाने वाली प्रथम मधुबनी लोक-कलाकार थीं।', 'Jagdamba Devi was the first Madhubani artist honoured with the Padma Shri in 1975.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'Exam Pool: प्रथम मगही फिल्म', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'बिहार की प्रथम मगही भाषा की फिल्म (1961) कौन-सी थी?',
    'Which was Bihar’s first feature film in the Magahi language (1961)?',
    $json$[{"key":"A","text_hi":"गंगा मैया तोहे पियरी चढ़इबो","text_en":"Ganga Maiya Tohe Piyari Chadhaibo"},{"key":"B","text_hi":"कन्यादान","text_en":"Kanyadan"},{"key":"C","text_hi":"बलम परदेसिया","text_en":"Balam Pardesia"},{"key":"D","text_hi":"भैया","text_en":"Bhaiya"}]$json$::jsonb, 'D',
    'इसका नाम बड़े भाई के स्नेहपूर्ण संबोधन पर आधारित है।', 'Titled after the affectionate word for elder brother.',
    '1961 में फणी मजूमदार निर्देशित "भैया" बिहार की प्रथम मगही फिल्म थी।', '"Bhaiya" (1961) was Bihar’s first Magahi feature film.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'बिहार के लोकनाट्य में भिखारी ठाकुर का योगदान संक्षेप में स्पष्ट करें।',
    'Briefly explain Bhikhari Thakur’s contribution to Bihar’s folk theatre.',
    NULL, NULL,
    '"भोजपुरी के शेक्सपियर" उपाधि और विदेशिया/बेटी बेचवा जैसे समाज-सुधार नाटकों का उल्लेख करें।', 'Mention his title "Shakespeare of Bhojpuri" and reformist plays like Bidesia and Beti Bechwa.',
    NULL, NULL,
    'सारण (छपरा) के कुतुबपुर गाँव में जन्मे **भिखारी ठाकुर** बिहार के लोकनाट्य के अमर स्तंभ हैं:
1. **विदेशिया शैली के जनक:** उन्हें **भोजपुरी का शेक्सपियर** कहा जाता है; उन्होंने गीत, नृत्य और संवाद को मिलाकर *विदेशिया* जैसी लोकनाट्य शैली रची।
2. **सामाजिक सुधार की चेतना:** *विदेशिया* (पलायन की पीड़ा), *बेटी बेचवा* (अनमेल विवाह व दहेज) और *विधवा विलाप* जैसे नाटकों द्वारा उन्होंने मनोरंजन को जन-जागरण और समाज-सुधार का सशक्त माध्यम बनाया।', 'Born in Kutubpur (Chhapra), **Bhikhari Thakur** is an immortal pillar of Bihar’s folk stage:
1. **Creator of Bidesia:** Acclaimed as the **Shakespeare of Bhojpuri**, he fused folk song, dance, and drama into the iconic *Bidesia* theatre tradition.
2. **Social Reform Through Stage:** Through *Bidesia*, *Beti Bechwa*, and *Vidhwa Vilap*, he challenged migration hardship, dowry, and social injustice across rural Bihar.',
    $json$[{"cue_hi":"भोजपुरी के शेक्सपियर (कुतुबपुर, छपरा) · विदेशिया के जनक","cue_en":"Shakespeare of Bhojpuri · Creator of Bidesia"},{"cue_hi":"विदेशिया, बेटी बेचवा, गबरघिचोर द्वारा समाज-सुधार","cue_en":"Social reform via Bidesia, Beti Bechwa, Gabarghichor"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भिखारी ठाकुर का परिचय व विदेशिया शैली का उल्लेख","criterion_en":"Introducing Bhikhari Thakur and his Bidesia style"},{"step_no":2,"marks":1,"criterion_hi":"नाटक के नामों सहित सामाजिक सुधार के योगदान की व्याख्या","criterion_en":"Explaining social reform themes with play names"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0010-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch10', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'वर्णिका भाग-1 के आधार पर "मधुबनी चित्रकला" के प्रमुख रूप, शैलियों, प्राकृतिक रंगों और विश्व-प्रसिद्धि का विस्तार से वर्णन करें।',
    'Based on Varnika Part-1, describe in detail the forms, styles, natural pigments, and global acclaim of Madhubani painting.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: तीन रूप (भित्तिचित्र, अरिपन, पटचित्र), कचनी-भरनी शैलियाँ, प्राकृतिक रंग, और पद्मश्री महिला कलाकार।', 'Structure in four points: Three forms, Kachni-Bharni styles, Natural pigments, and Padma Shri women artists.',
    NULL, NULL,
    'बिहार की मिथिला भूमि की विश्वप्रसिद्ध **मधुबनी चित्रकला** लोक-संस्कृति और नारी-सृजनशीलता का अनुपम गौरव है:
1. **तीन प्रमुख रूप:** (क) **भित्तिचित्र** — विवाह के अवसर पर **कोहबर घर** व पूजा कक्ष (**गोसाँई घर**) की मिट्टी की दीवारों पर बने मंगल चित्र; (ख) **अरिपन** — आँगन में पिसे चावल के घोल (*पिठार*) से बनी भूमि-आकृतियाँ; (ग) **पटचित्र** — कागज़ और कपड़े पर आधुनिक कलाकृतियाँ।
2. **प्रमुख शैलियाँ व प्रतीक:** इसमें **कचनी** (सूक्ष्म रेखाएँ), **भरनी** (चटख रंग) और **गोदना** शैलियाँ प्रसिद्ध हैं। कमल, बाँस, मछली, मोर, सूर्य-चंद्रमा और राधा-कृष्ण समृद्धि व मंगल के प्रतीक हैं।
3. **प्राकृतिक रंगों का विज्ञान:** पारंपरिक रूप से हल्दी से पीला, नील से नीला, काजल से काला, सेम की पत्तियों से हरा तथा कुसुम-पलाश के फूलों से लाल रंग तैयार कर बाँस की तूलिका से चित्र बनाए जाते हैं।
4. **अंतर्राष्ट्रीय गौरव व कलाकार:** **जगदंबा देवी (1975)**, **सीता देवी**, **गंगा देवी**, **महासुंदरी देवी**, **बउआ देवी** और **दुलारी देवी** जैसी पद्मश्री सम्मानित कलाकारों ने मधुबनी पेंटिंग को जापान, यूरोप और विश्व-मंच तक अमर पहचान दिलाई है।', 'Mithila’s world-renowned **Madhubani painting** celebrates Bihar’s folk genius and women’s artistry:
1. **Three Forms:** (a) **Wall Murals** in *Kohbar* (bridal room) and *Gosai Ghar* (prayer room); (b) **Aripan** floor designs drawn with rice paste (*pithar*); (c) **Patachitra** on handmade paper and cloth.
2. **Styles & Motifs:** Famous for **Kachni** (fine line-hatching), **Bharni** (vibrant colour fills), and **Godna**, featuring auspicious motifs like lotus, fish, bamboo, peacock, sun, moon, and mythological tales.
3. **Natural Pigments:** Traditionally painted with bamboo twigs using eco-friendly dyes from turmeric, indigo, lampblack, bean leaves, and palash/kusum flowers.
4. **Global Recognition:** Padma Shri masters **Jagdamba Devi (1975)**, **Sita Devi**, **Ganga Devi**, **Mahasundari Devi**, **Baua Devi**, and **Dulari Devi** carried Madhubani art from rural Bihar courtyards to museums worldwide.',
    $json$[{"cue_hi":"3 रूप: भित्तिचित्र (कोहबर), अरिपन (चावल घोल), पटचित्र","cue_en":"3 Forms: Kohbar murals, Aripan floor art, Patachitra"},{"cue_hi":"शैलियाँ: कचनी, भरनी, गोदना · प्रतीक: कमल, मछली, मोर","cue_en":"Styles: Kachni, Bharni, Godna · Auspicious motifs"},{"cue_hi":"प्राकृतिक रंग: हल्दी, नील, काजल, कुसुम-पलाश","cue_en":"Natural pigments: turmeric, indigo, lampblack, flowers"},{"cue_hi":"पद्मश्री कलाकार: जगदंबा, सीता, गंगा, महासुंदरी, दुलारी देवी","cue_en":"Padma Shri artists: Jagdamba, Sita, Ganga, Mahasundari, Dulari Devi"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"तीनों प्रमुख रूपों (भित्तिचित्र/कोहबर, अरिपन, पटचित्र) का विवरण","criterion_en":"Detailing all three forms: murals, Aripan, Patachitra"},{"step_no":2,"marks":1,"criterion_hi":"कचनी-भरनी शैलियों व मंगल प्रतीकों का उल्लेख","criterion_en":"Explaining Kachni-Bharni styles and auspicious symbols"},{"step_no":3,"marks":1.5,"criterion_hi":"प्राकृतिक रंग निर्माण विधि की व्याख्या","criterion_en":"Explaining eco-friendly natural pigment preparation"},{"step_no":4,"marks":1,"criterion_hi":"प्रमुख पद्मश्री कलाकारों व वैश्विक प्रसिद्धि का निष्कर्ष","criterion_en":"Concluding with Padma Shri masters and global acclaim"}]$json$::jsonb,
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
-- CHAPTER 11: BSEB-9-MIL-HI-CH11 — Class 9 Hindi Grammar Mastery (Varna, Shabd, Pad, Sandhi, Samas, Upsarg-Pratyay, Karak, Kaal & Muhavare)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch11',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कक्षा 9 संपूर्ण हिन्दी व्याकरण मास्टरी",
  "title_en": "30-Second Mindmap: Complete Class 9 Hindi Grammar",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-11-root",
    "label_hi": "हिन्दी व्याकरण मास्टरी",
    "label_en": "Hindi Grammar Mastery",
    "subtitle_hi": "BSEB कक्षा 9 OMR का 55% उच्च-स्कोरिंग खण्ड",
    "subtitle_en": "High-Scoring 55% Pillar of BSEB Class 9 OMR"
  },
  "branches": [
    {
      "id": "hin9-11-b1",
      "label_hi": "1. वर्ण-विचार व शब्द-भेद",
      "label_en": "1. Phonetics & Word Classes",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-11-b1a",
          "label_hi": "स्वर (11) · व्यंजन (33) · उच्चारण स्थान: कंठ्य (क), तालव्य (च), मूर्धन्य (ट), दन्त्य (त), ओष्ठ्य (प)",
          "label_en": "11 Vowels · 33 Consonants · 5 articulation points (K-Ch-T-T-P)"
        },
        {
          "id": "hin9-11-b1b",
          "label_hi": "उत्पत्ति: तत्सम, तद्भव, देशज, विदेशज · बनावट: रूढ़, यौगिक, योगरूढ़",
          "label_en": "Origin: Tatsam, Tadbhav, Deshaj, Videshaj · Form: Rudh, Yaugik, Yogarudh"
        }
      ]
    },
    {
      "id": "hin9-11-b2",
      "label_hi": "2. संज्ञा, सर्वनाम, विशेषण, क्रिया",
      "label_en": "2. Parts of Speech (Vikari Pad)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-11-b2a",
          "label_hi": "संज्ञा (5 भेद) · सर्वनाम (6 भेद) · विशेषण (4 भेद: गुण, संख्या, परिमाण, सार्वनामिक)",
          "label_en": "Noun (5) · Pronoun (6) · Adjective (4 types)"
        },
        {
          "id": "hin9-11-b2b",
          "label_hi": "क्रिया: सकर्मक (कर्म सहित) व अकर्मक (कर्म रहित) · काल: भूत, वर्तमान, भविष्यत्",
          "label_en": "Verb: Transitive vs. Intransitive · 3 Tenses"
        }
      ]
    },
    {
      "id": "hin9-11-b3",
      "label_hi": "3. संधि, समास, उपसर्ग-प्रत्यय",
      "label_en": "3. Sandhi, Samas, Prefix & Suffix",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-11-b3a",
          "label_hi": "संधि (3 मुख्य: स्वर, व्यंजन, विसर्ग) · स्वर के 5 भेद: दीर्घ, गुण, वृद्धि, यण, अयादि",
          "label_en": "Sandhi (3 main) · 5 Vowel Sandhi types"
        },
        {
          "id": "hin9-11-b3b",
          "label_hi": "समास (6 भेद): अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि · उपसर्ग (आगे), प्रत्यय (पीछे)",
          "label_en": "6 Samas types · Upsarg (prefix), Pratyay (suffix)"
        }
      ]
    },
    {
      "id": "hin9-11-b4",
      "label_hi": "4. कारक, मुहावरे, विलोम-पर्याय",
      "label_en": "4. Cases, Idioms & Vocabulary",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-11-b4a",
          "label_hi": "8 कारक: कर्ता (ने), कर्म (को), करण (से), संप्रदान (के लिए), अपादान (से-अलग), संबंध (का-के-की), अधिकरण (में-पर), संबोधन (हे!)",
          "label_en": "8 Cases (Karak) with exact Vibhakti markers"
        },
        {
          "id": "hin9-11-b4b",
          "label_hi": "उच्च-आवृत्ति मुहावरे, शुद्ध वर्तनी, विलोम व पर्यायवाची शब्द",
          "label_en": "High-frequency idioms, spelling, antonyms & synonyms"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-11-sec1",
    "order": 1,
    "heading_hi": "1. वर्ण-विचार (उच्चारण-स्थान ट्रिक) एवं शब्द-भेद (तत्सम-तद्भव-देशज-विदेशज)",
    "heading_en": "1. Phonetics (Articulation Trick) & Word Classification",
    "analogy_hi": "जब आप **क, च, ट, त, प** बोलते हैं, तो हवा गले से शुरू होकर होंठों तक सीधी बाहर आती है! यही **क-च-ट-त-प = कं-ता-मू-दं-ओ** सूत्र याद कर लें, तो उच्चारण-स्थान का एक भी OMR प्रश्न जीवन भर गलत नहीं होगा!",
    "analogy_en": "Speak **Ka, Cha, Ta, Ta, Pa** aloud and feel the sound move smoothly from throat to lips! Master this **K-Ch-T-T-P = Throat-Palate-Roof-Teeth-Lips** map and never miss a phonetics MCQ again!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "वर्णों के 5 उच्चारण-स्थान (क-च-ट-त-प मास्टर सूत्र) एवं शब्द-भेद",
      "title_en": "5 Articulation Places (K-Ch-T-T-P Formula) & Word Origins",
      "headers_hi": [
        "वर्ग / श्रेणी",
        "उच्चारण-स्थान / परिभाषा",
        "वर्ण / परीक्षा उदाहरण"
      ],
      "headers_en": [
        "Group / Type",
        "Place / Definition",
        "Letters / Exam Examples"
      ],
      "rows": [
        {
          "cells_hi": [
            "क-वर्ग (क, ख, ग, घ, ङ)",
            "कंठ्य (गला)",
            "अ, आ, क-वर्ग, ह, विसर्ग (ः)"
          ],
          "cells_en": [
            "Ka-varga",
            "Velar / Throat (Kanthya)",
            "अ, आ, क, ख, ग, घ, ङ, ह"
          ]
        },
        {
          "cells_hi": [
            "च-वर्ग (च, छ, ज, झ, ञ)",
            "तालव्य (तालु)",
            "इ, ई, च-वर्ग, य, श"
          ],
          "cells_en": [
            "Cha-varga",
            "Palatal (Talavya)",
            "इ, ई, च, छ, ज, झ, ञ, य, श"
          ]
        },
        {
          "cells_hi": [
            "ट-वर्ग (ट, ठ, ड, ढ, ण)",
            "मूर्धन्य (मूर्धा)",
            "ऋ, ट-वर्ग, र, ष"
          ],
          "cells_en": [
            "Ta-varga (retroflex)",
            "Retroflex (Murdhanya)",
            "ऋ, ट, ठ, ड, ढ, ण, र, ष"
          ]
        },
        {
          "cells_hi": [
            "त-वर्ग (त, थ, द, ध, न)",
            "दन्त्य (दाँत)",
            "त-वर्ग, ल, स"
          ],
          "cells_en": [
            "Ta-varga (dental)",
            "Dental (Dantya)",
            "त, थ, द, ध, न, ल, स"
          ]
        },
        {
          "cells_hi": [
            "प-वर्ग (प, फ, ब, भ, म)",
            "ओष्ठ्य (होंठ)",
            "उ, ऊ, प-वर्ग"
          ],
          "cells_en": [
            "Pa-varga",
            "Labial / Lips (Oshthya)",
            "उ, ऊ, प, फ, ब, भ, म"
          ]
        },
        {
          "cells_hi": [
            "शब्द उत्पत्ति (4 भेद)",
            "तत्सम (संस्कृत), तद्भव (बदला रूप), देशज (स्थानीय), विदेशज (विदेशी)",
            "अग्नि (तत्सम), आग (तद्भव), लोटा/पगड़ी (देशज), स्कूल/किताब (विदेशज)"
          ],
          "cells_en": [
            "4 Word Origins",
            "Tatsam, Tadbhav, Deshaj, Videshaj",
            "Agni (Tatsam), Aag (Tadbhav), Lota (Deshaj), School (Videshaj)"
          ]
        }
      ]
    },
    "concept_md_hi": "### वर्ण-विचार के अनिवार्य OMR नियम\n- **स्वर (11):** अ, आ, इ, ई, उ, ऊ, ऋ, ए, ऐ, ओ, औ। (ह्रस्व स्वर = 4: अ, इ, उ, ऋ; दीर्घ स्वर = 7)।\n- **स्पर्श व्यंजन (25):** क से म तक; **अंतःस्थ (4):** य, र, ल, व; **ऊष्म (4):** श, ष, स, ह; **संयुक्त व्यंजन (4):** क्ष (क्+ष), त्र (त्+र), ज्ञ (ज्+ञ), श्र (श्+र)।\n- **अल्पप्राण व महाप्राण:** प्रत्येक वर्ग का **1, 3, 5** (जैसे क, ग, ङ) = **अल्पप्राण**; **2, 4** (जैसे ख, घ) = **महाप्राण**। **अघोष** = 1, 2 (क, ख); **सघोष** = 3, 4, 5 (ग, घ, ङ)।\n- **रचना के आधार पर शब्द (3 भेद):** (1) **रूढ़** — टुकड़े का अर्थ न हो (घर, जल); (2) **यौगिक** — दो सार्थक शब्दों का मेल (विद्यालय, हिमालय); (3) **योगरूढ़** — विशेष तीसरा अर्थ दे (पंकज = कमल, दशानन = रावण)।",
    "concept_md_en": "### Essential Phonetics & Word Rules\n- **Vowels (11):** 4 short (*Hrasva*) + 7 long (*Dirgha*). **Consonants (33):** 25 stops + 4 semi-vowels (*y, r, l, v*) + 4 sibilants (*sh, sh, s, h*).\n- **Alpaprana vs. Mahaprana:** Columns 1, 3, 5 = unaspirated; columns 2, 4 = aspirated. Columns 1, 2 = voiceless (*Aghosh*); columns 3, 4, 5 = voiced (*Saghosh*).\n- **Structural Word Types (3):** *Rudh* (indivisible: घर), *Yaugik* (compound: विद्यालय), *Yogarudh* (special figurative sense: पंकज = lotus).",
    "exam_tip_hi": "ट्रिक याद रखें: **अग्नि (तत्सम) → आग (तद्भव)**, **कर्पूर → कपूर**, **दधि → दही**। और **लोटा, थैला, पगड़ी, खिचड़ी** = **देशज** शब्द हैं!",
    "exam_tip_en": "Quick cues: **Agni->Aag**, **Dadhi->Dahi** (Tatsam->Tadbhav); **Lota, Pagdi, Khichdi** = **Deshaj** (native folk words).",
    "glossary_terms": [
      {
        "term_hi": "तत्सम व तद्भव",
        "term_en": "Tatsam & Tadbhav Words",
        "pronunciation_hi": "तत्-सम व तद्-भव",
        "definition_hi": "संस्कृत के ज्यों-के-त्यों शब्द तत्सम (दुग्ध, अक्षि) और हिंदी में परिवर्तित रूप तद्भव (दूध, आँख) कहलाते हैं।",
        "definition_en": "Unchanged Sanskrit loanwords (Tatsam) vs. evolved Hindi equivalents (Tadbhav)."
      },
      {
        "term_hi": "योगरूढ़ शब्द",
        "term_en": "Yogarudh Compound Word",
        "pronunciation_hi": "योग-रूढ़ शब्-द",
        "definition_hi": "यौगिक होते हुए भी किसी विशेष परंपरागत अर्थ में रूढ़ शब्द (जैसे पंकज = कीचड़ में जन्मा अर्थात् कमल)।",
        "definition_en": "Compound word fixed to a single special meaning (e.g., Pankaj = lotus)."
      }
    ],
    "quick_check": {
      "q_hi": "\"च\" और \"श\" वर्णों का उच्चारण-स्थान क्या है?",
      "q_en": "What is the place of articulation of \"च\" and \"श\"?",
      "answer_hi": "**तालु (तालव्य)** — क्योंकि इ, ई, च-वर्ग, य और श तालव्य वर्ण हैं।",
      "answer_en": "**Palate (तालव्य / Talavya)**."
    }
  },
  {
    "id": "hin9-11-sec2",
    "order": 2,
    "heading_hi": "2. संज्ञा, सर्वनाम, विशेषण, क्रिया एवं आठ कारक (विभक्ति मास्टर चार्ट)",
    "heading_en": "2. Noun, Pronoun, Adjective, Verb & the Eight Cases (Karak)",
    "analogy_hi": "जैसे ट्रेन के अलग-अलग डिब्बों को जोड़ने के लिए मजबूत हुक (कप्लिंग) लगते हैं, वैसे ही हिंदी वाक्य में संज्ञा-सर्वनाम को क्रिया से जोड़ने वाले हुक **कारक चिह्न (ने, को, से, के लिए, में, पर)** कहलाते हैं!",
    "analogy_en": "Just as steel couplings link railway coaches into one train, **Karak case markers (ने, को, से, के लिए, में, पर)** link nouns and pronouns smoothly to the verb in Hindi sentences!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिंदी के आठ कारक (विभक्ति चिह्न) — करण बनाम अपादान विशेष अंतर सहित",
      "title_en": "Eight Hindi Cases (Karak) — Including Karan vs. Apadan Distinction",
      "headers_hi": [
        "कारक",
        "विभक्ति चिह्न",
        "उदाहरण व परीक्षा पहचान"
      ],
      "headers_en": [
        "Case (Karak)",
        "Marker (Vibhakti)",
        "Example & Exam Cue"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. कर्ता कारक",
            "ने (या शून्य)",
            "राम ने पुस्तक पढ़ी। (क्रिया करने वाला)"
          ],
          "cells_en": [
            "1. Karta (Nominative)",
            "ने",
            "राम ने पुस्तक पढ़ी। (Doer)"
          ]
        },
        {
          "cells_hi": [
            "2. कर्म कारक",
            "को",
            "शिक्षक ने छात्र को पढ़ाया। (क्रिया का फल)"
          ],
          "cells_en": [
            "2. Karma (Accusative)",
            "को",
            "शिक्षक ने छात्र को पढ़ाया। (Object)"
          ]
        },
        {
          "cells_hi": [
            "3. करण कारक",
            "से, के द्वारा (साधन)",
            "वह कलम से लिखता है। (काम का साधन/औजार)"
          ],
          "cells_en": [
            "3. Karan (Instrumental)",
            "से / के द्वारा (tool)",
            "वह कलम से लिखता है। (Instrument)"
          ]
        },
        {
          "cells_hi": [
            "4. संप्रदान कारक",
            "को, के लिए (दान/देना)",
            "माँ ने भिखारी को भोजन दिया। / देश के लिए जियो।"
          ],
          "cells_en": [
            "4. Sampradan (Dative)",
            "को / के लिए (giving)",
            "भिखारी को भोजन दिया। (Recipient)"
          ]
        },
        {
          "cells_hi": [
            "5. अपादान कारक",
            "से (अलगाव / तुलना / भय)",
            "पेड़ से पत्ता गिरा। / गंगा हिमालय से निकलती है।"
          ],
          "cells_en": [
            "5. Apadan (Ablative)",
            "से (separation)",
            "पेड़ से पत्ता गिरा। (Separation!)"
          ]
        },
        {
          "cells_hi": [
            "6. संबंध कारक",
            "का, के, की, रा, रे, री",
            "यह बिरजू की माँ है। (रिश्ता/अधिकार)"
          ],
          "cells_en": [
            "6. Sambandh (Genitive)",
            "का, के, की",
            "यह बिरजू की माँ है। (Possession)"
          ]
        },
        {
          "cells_hi": [
            "7. अधिकरण कारक",
            "में, पर (स्थान/आधार)",
            "मेज़ पर पुस्तक रखी है। / छत पर मोर है।"
          ],
          "cells_en": [
            "7. Adhikaran (Locative)",
            "में, पर",
            "मेज़ पर पुस्तक रखी है। (Location)"
          ]
        },
        {
          "cells_hi": [
            "8. संबोधन कारक",
            "हे!, अरे!, ओ!",
            "हे ईश्वर! हमारी रक्षा करो। (पुकारना)"
          ],
          "cells_en": [
            "8. Sambodhan (Vocative)",
            "हे!, अरे!",
            "हे ईश्वर! रक्षा करो। (Address)"
          ]
        }
      ]
    },
    "concept_md_hi": "### विकारी पदों के सटीक भेद (OMR गारंटी)\n- **संज्ञा (5 भेद):** व्यक्तिवाचक (*पटना, गंगा*), जातिवाचक (*नदी, लड़का*), भाववाचक (*मिठास, बुढ़ापा, बचपन*), समूहवाचक (*सेना, मेला, गुच्छा*), द्रव्यवाचक (*सोना, दूध, पानी*)।\n- **सर्वनाम (6 भेद):** पुरुषवाचक (*मैं, तुम, वह*), निश्चयवाचक (*यह, वह*), अनिश्चयवाचक (*कोई, कुछ*), संबंधवाचक (*जो-सो*), प्रश्नवाचक (*कौन, क्या*), निजवाचक (*आप, स्वयं — \"मैं आप ही चला जाऊँगा\"*)।\n- **विशेषण (4 भेद):** गुणवाचक (*अच्छा, लाल*), संख्यावाचक (*चार छात्र*), परिमाणवाचक (*दो लीटर दूध*), सार्वनामिक (*यह घर सुंदर है*)।\n- **क्रिया (कर्म के आधार पर 2 भेद):** **सकर्मक** (क्रिया से पहले \"क्या\" पूछने पर उत्तर मिले — *राम आम खाता है*) और **अकर्मक** (उत्तर न मिले — *पक्षी उड़ते हैं, बच्चा सोता है*)।\n- **काल (3 भेद):** वर्तमान काल (*पढ़ता है*), भूतकाल (*पढ़ा था*), भविष्यत् काल (*पढ़ेगा*)।",
    "concept_md_en": "### Exact Counts for Parts of Speech\n- **Nouns (5):** Proper, Common, Abstract (*मिठास, बुढ़ापा*), Collective (*सेना, मेला*), Material (*सोना, दूध*).\n- **Pronouns (6):** Personal, Demonstrative, Indefinite (*कोई, कुछ*), Relative (*जो-सो*), Interrogative (*कौन, क्या*), Reflexive (*स्वयं, आप*).\n- **Adjectives (4):** Quality, Number, Quantity, Pronominal. **Verbs:** Transitive (*सकर्मक*) vs. Intransitive (*अकर्मक*). **Tenses (3):** Present, Past, Future.",
    "exam_tip_hi": "BSEB का सबसे प्रसिद्ध कारक प्रश्न: **\"पेड़ से पत्ता गिरा\"** = **अपादान कारक** (अलगाव), जबकि **\"वह चाकू से फल काटता है\"** = **करण कारक** (साधन)!",
    "exam_tip_en": "BSEB’s #1 case trap: **\"Leaf fell from tree\" (पेड़ से पत्ता गिरा)** = **Apadan** (separation), whereas **\"cuts with knife\" (चाकू से)** = **Karan** (tool)!",
    "glossary_terms": [
      {
        "term_hi": "अपादान कारक",
        "term_en": "Ablative Case (Separation)",
        "pronunciation_hi": "अ-पा-दान का-रक",
        "definition_hi": "जहाँ एक वस्तु का दूसरी से अलग होना, निकलना, डरना या तुलना प्रकट हो (चिह्न: से)।",
        "definition_en": "Case expressing separation, origin, fear, or comparison using \"से.\""
      },
      {
        "term_hi": "निजवाचक सर्वनाम",
        "term_en": "Reflexive Pronoun",
        "pronunciation_hi": "निज-वा-चक सर-व-नाम",
        "definition_hi": "जब \"आप\", \"स्वयं\" या \"खुद\" का प्रयोग कर्ता अपने लिए करे (जैसे: \"मैं अपने आप पढ़ लूँगा\")।",
        "definition_en": "Pronoun (\"स्वयं / आप\") referring back to the subject itself."
      }
    ],
    "quick_check": {
      "q_hi": "\"हिमालय से गंगा निकलती है\" — इस वाक्य में \"हिमालय से\" में कौन-सा कारक है?",
      "q_en": "Identify the case (Karak) in \"हिमालय से\" in the sentence \"हिमालय से गंगा निकलती है.\"",
      "answer_hi": "**अपादान कारक** (क्योंकि गंगा हिमालय से अलग होकर निकलती है)।",
      "answer_en": "**Apadan Karak (अपादान कारक)** — expressing separation/origin."
    }
  },
  {
    "id": "hin9-11-sec3",
    "order": 3,
    "heading_hi": "3. संधि और समास — अचूक पहचान के सरल सूत्र",
    "heading_en": "3. Sandhi & Samas — Foolproof Identification Rules",
    "analogy_hi": "**संधि** दो निकटवर्ती **वर्णों (ध्वनियों)** का मेल है (जैसे विद्या + आलय = विद्यालय), जबकि **समास** दो या अधिक **शब्दों (पदों)** को संक्षिप्त करके एक नया शब्द बनाना है (जैसे राजा का पुत्र = राजपुत्र)! इस मूल अंतर को समझते ही आधा व्याकरण सरल हो जाता है।",
    "analogy_en": "**Sandhi** merges two adjacent **sounds/letters** (विद्या + आलय = विद्यालय), while **Samas** compresses two or more **words** into one compact compound (राजा का पुत्र = राजपुत्र)!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "हिंदी समास के 6 भेद — 10-सेकंड पहचान सूत्र",
      "title_en": "Six Types of Hindi Samas — 10-Second Identification Formula",
      "caption_hi": "संधि = वर्णों का मेल · समास = शब्दों का संक्षिप्तीकरण (BSEB OMR में 6–8 अंक निश्चित)",
      "caption_en": "Sandhi = letter fusion · Samas = word compounding (6–8 guaranteed OMR marks)",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 18,
          "y": 18,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 114,
          "y": 44,
          "text_hi": "1. अव्ययीभाव समास",
          "text_en": "1. Avyayibhav",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 114,
          "y": 68,
          "text_hi": "पहला पद उपसर्ग/अव्यय",
          "text_en": "Starts with prefix/indeclinable",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 92,
          "text_hi": "यथाशक्ति, प्रतिदिन, आजन्म",
          "text_en": "Yathashakti, Pratidin",
          "fill": "#1D4ED8",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 224,
          "y": 18,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 44,
          "text_hi": "2. तत्पुरुष समास",
          "text_en": "2. Tatpurush",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 68,
          "text_hi": "विग्रह में कारक चिह्न लोप",
          "text_en": "Case marker hidden inside",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 92,
          "text_hi": "राजपुत्र, देशभक्ति, गंगाजल",
          "text_en": "Rajputra, Deshbhakti",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 430,
          "y": 18,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 44,
          "text_hi": "3. कर्मधारय समास",
          "text_en": "3. Karmadharaya",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 68,
          "text_hi": "विशेषण-विशेष्य / उपमान",
          "text_en": "Adjective-noun / simile",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 92,
          "text_hi": "नीलकमल, महात्मा, चंद्रमुख",
          "text_en": "Neelkamal, Mahatma",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 132,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#F5F3FF",
          "stroke": "#6D28D9",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 114,
          "y": 158,
          "text_hi": "4. द्विगु समास",
          "text_en": "4. Dwigu (Number)",
          "fill": "#5B21B6",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 114,
          "y": 182,
          "text_hi": "पहला पद संख्या (गिनती)",
          "text_en": "First word is a number",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 114,
          "y": 206,
          "text_hi": "त्रिभुज, चौराहा, पंचवटी, नवग्रह",
          "text_en": "Tribhuj, Chauraha, Navgrah",
          "fill": "#6D28D9",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 224,
          "y": 132,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 158,
          "text_hi": "5. द्वंद्व समास",
          "text_en": "5. Dwandwa (Pair)",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 182,
          "text_hi": "दोनों पद प्रधान (\"और\" / \"-\")",
          "text_en": "Both words equal (\"and\")",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 206,
          "text_hi": "माता-पिता, भाई-बहन, दिन-रात",
          "text_en": "Mata-Pita, Din-Raat",
          "fill": "#B91C1C",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 430,
          "y": 132,
          "width": 192,
          "height": 96,
          "rx": 10,
          "fill": "#F1F5F9",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 158,
          "text_hi": "6. बहुव्रीहि समास",
          "text_en": "6. Bahuvrihi (3rd Meaning)",
          "fill": "#0F172A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 526,
          "y": 182,
          "text_hi": "तीसरा विशेष अर्थ प्रधान",
          "text_en": "Points to a special 3rd entity",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 526,
          "y": 206,
          "text_hi": "दशानन (रावण), लंबोदर (गणेश)",
          "text_en": "Dashanan, Lambodar, Chakrapani",
          "fill": "#0F172A",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### संधि के तीनों मुख्य भेद व उदाहरण (बिना उलझन)\n1. **स्वर संधि (5 भेद):**\n   - **दीर्घ संधि:** आ, ई, ऊ (विद्या + आलय = *विद्यालय*; रवि + इन्द्र = *रवीन्द्र*; भानु + उदय = *भानूदय*)।\n   - **गुण संधि:** ए, ओ, अर् (नर + इन्द्र = *नरेन्द्र*; महा + उत्सव = *महोत्सव*; देव + ऋषि = *देवर्षि*)।\n   - **वृद्धि संधि:** ऐ, औ (सदा + एव = *सदैव*; एक + एक = *एकैक*; महा + औषध = *महौषध*)।\n   - **यण संधि:** य्, व्, र् (यदि + अपि = *यद्यपि*; अति + अधिक = *अत्यधिक*; सु + आगत = *स्वागत*)।\n   - **अयादि संधि:** अय्, आय्, अव्, आव् (ने + अन = *नयन*; पो + अन = *पवन*; पौ + अक = *पावक*)।\n2. **व्यंजन संधि:** दिक् + गज = *दिग्गज*; सत् + जन = *सज्जन*; जगत् + नाथ = *जगन्नाथ*; उत् + लास = *उल्लास*।\n3. **विसर्ग संधि:** मनः + रथ = *मनोरथ*; निः + छल = *निश्छल*; नमः + ते = *नमस्ते*; निः + रोग = *नीरोग*।",
    "concept_md_en": "### Three Main Sandhi Types with Exam Staples\n1. **Vowel Sandhi (5):** Dirgha (*विद्यालय*), Guna (*नरेन्द्र, महोत्सव*), Vriddhi (*सदैव*), Yan (*स्वागत, यद्यपि*), Ayadi (*नयन, पवन, पावक*).\n2. **Consonant Sandhi:** *दिग्गज* (दिक्+गज), *सज्जन* (सत्+जन), *जगन्नाथ* (जगत्+नाथ), *उल्लास* (उत्+लास).\n3. **Visarga Sandhi:** *मनोरथ* (मनः+रथ), *नमस्ते* (नमः+ते), *निश्छल* (निः+छल).",
    "exam_tip_hi": "तीन सुपर-हिट संधि-विच्छेद रट लें: **स्वागत = सु + आगत** (यण), **पवन = पो + अन** (अयादि), **नमस्ते = नमः + ते** (विसर्ग), **सदैव = सदा + एव** (वृद्धि)!",
    "exam_tip_en": "Four classic BSEB OMR splits: **Swagat = सु + आगत**, **Pawan = पो + अन**, **Namaste = नमः + ते**, **Sadaiv = सदा + एव**!",
    "glossary_terms": [
      {
        "term_hi": "संधि-विच्छेद",
        "term_en": "Phonetic Splitting",
        "pronunciation_hi": "सं-धि विच्-छेद",
        "definition_hi": "संधि से बने शब्द को पुनः उसके दो मूल सार्थक अंशों में अलग करना।",
        "definition_en": "Splitting a fused compound back into its original phonetic components."
      },
      {
        "term_hi": "समास-विग्रह",
        "term_en": "Compound Expansion",
        "pronunciation_hi": "स-मास वि-ग्रह",
        "definition_hi": "समस्तपद के सभी पदों और छिपे कारक-संबंधों को खोलकर लिखना (जैसे राजपुत्र = राजा का पुत्र)।",
        "definition_en": "Expanding a compound word to reveal its hidden grammatical relation."
      }
    ],
    "quick_check": {
      "q_hi": "\"स्वागत\" शब्द का शुद्ध संधि-विच्छेद और संधि-भेद क्या है?",
      "q_en": "Give the exact Sandhi split and type of \"स्वागत.\"",
      "answer_hi": "**सु + आगत** — **यण स्वर संधि**।",
      "answer_en": "**सु + आगत** — **Yan Vowel Sandhi (यण स्वर संधि)**."
    }
  },
  {
    "id": "hin9-11-sec4",
    "order": 4,
    "heading_hi": "4. उपसर्ग-प्रत्यय, मुहावरे, विलोम व पर्यायवाची मास्टर कैप्सूल",
    "heading_en": "4. Prefixes, Suffixes, Idioms, Antonyms & Synonyms Master Capsule",
    "analogy_hi": "**उपसर्ग** हमेशा शब्द के **आगे** (उ = ऊपर/आगे) जुड़कर अर्थ बदलता है (जैसे **प्र** + हार = प्रहार), और **प्रत्यय** हमेशा शब्द के **पीछे** (प = पीछे) जुड़ता है (जैसे लिख + **आवट** = लिखावट)!",
    "analogy_en": "Easy rule: **Upsarg (prefix)** attaches in **front** (**प्र** + हार = प्रहार), while **Pratyay (suffix)** attaches at the **back** (लिख + **आवट** = लिखावट)!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "उच्च-आवृत्ति उपसर्ग, प्रत्यय, मुहावरे, विलोम और पर्यायवाची तालिका",
      "title_en": "High-Frequency Prefixes, Suffixes, Idioms, Antonyms & Synonyms",
      "headers_hi": [
        "व्याकरण अंग",
        "प्रमुख उदाहरण (BSEB कक्षा 9 OMR)",
        "अर्थ / मूल शब्द पहचान"
      ],
      "headers_en": [
        "Grammar Area",
        "High-Yield Exam Examples",
        "Meaning / Root Cue"
      ],
      "rows": [
        {
          "cells_hi": [
            "उपसर्ग (आगे जुड़े)",
            "अधि-कार, अनु-शासन, अप-मान, अभि-मान, प्रति-दिन, नि-डर, सु-पुत्र",
            "मूल शब्द हटाकर आगे बचा सार्थक शब्दांश पहचानें"
          ],
          "cells_en": [
            "Upsarg (Prefix)",
            "अधिकार (अधि), प्रतिदिन (प्रति), सुपुत्र (सु)",
            "Remove root word to spot prefix cleanly"
          ]
        },
        {
          "cells_hi": [
            "प्रत्यय (पीछे जुड़े)",
            "लिख+आवट (लिखावट), समाज+इक (सामाजिक), मीठा+आस (मिठास), पढ़+आकू (पढ़ाकू)",
            "कृत प्रत्यय (क्रिया में) व तद्धित प्रत्यय (संज्ञा/विशेषण में)"
          ],
          "cells_en": [
            "Pratyay (Suffix)",
            "लिखावट (आवट), सामाजिक (इक), मिठास (आस)",
            "Krit (on verbs) vs. Taddhit (on nouns/adjectives)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख मुहावरे",
            "नौ दो ग्यारह होना (भाग जाना), आँखों का तारा (अत्यंत प्यारा), ईद का चाँद होना (बहुत दिनों बाद दिखना)",
            "लोहा लेना (मुकाबला करना), कान भरना (चुगली करना), नाकों चने चबाना (बहुत परेशान करना)"
          ],
          "cells_en": [
            "Key Idioms",
            "नौ दो ग्यारह (flee), आँखों का तारा (very dear), ईद का चाँद (rarely seen)",
            "लोहा लेना (fight bravely), कान भरना (poison ears)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख विलोम शब्द",
            "उत्कर्ष-अपकर्ष, अनुराग-विराग, स्थावर-जंगम, आलोक-अंधकार, कृतज्ञ-कृतघ्न, अनुकूल-प्रतिकूल",
            "तत्सम शब्द का विलोम सदैव तत्सम में चुनें"
          ],
          "cells_en": [
            "Key Antonyms",
            "उत्कर्ष-अपकर्ष, स्थावर-जंगम, कृतज्ञ-कृतघ्न",
            "Match Sanskritized words with Sanskritized antonyms"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख पर्यायवाची",
            "कमल: पंकज, जलज, सरोज · सूर्य: दिनकर, भास्कर, रवि · जल: नीर, वारि, अंबु · हवा: पवन, समीर, अनिल",
            "अग्नि: अनल, पावक, दहन · आँख: नेत्र, नयन, लोचन"
          ],
          "cells_en": [
            "Key Synonyms",
            "Lotus: पंकज, जलज · Sun: रवि, भास्कर · Fire: अनल, पावक",
            "Note: अनल = Fire, अनिल = Wind!"
          ]
        }
      ]
    },
    "concept_md_hi": "### वर्तनी-शुद्धि व शब्द-युग्म जाल (Topper Alert)\n- **अनल** = आग (Fire), जबकि **अनिल** = हवा (Wind) — यह युग्म बिहार बोर्ड में बार-बार आता है!\n- **जलज** (जल में जन्मा) = **कमल**; **जलद** (जल देने वाला) = **बादल**; **जलधि** (जल का भंडार) = **समुद्र**!\n- **शुद्ध वर्तनी के 6 स्टार शब्द:** **कवयित्री** (कवियत्री गलत), **उज्ज्वल** (दो आधे ज्), **आशीर्वाद** (वा पर रेफ), **श्रृंगार/शृंगार**, **अतिथि**, **प्रामाणिक**।",
    "concept_md_en": "### Topper Traps in Vocabulary & Spelling\n- **अनल = Fire** vs. **अनिल = Wind**!\n- **जलज = Lotus**, **जलद = Cloud**, **जलधि = Ocean** (ज=born, द=giver, धि=storehouse)!\n- **Must-know pure spellings:** **कवयित्री**, **उज्ज्वल**, **आशीर्वाद**, **अतिथि**, **प्रामाणिक**.",
    "exam_tip_hi": "पर्यायवाची की जादुई ट्रिक: पानी के पर्यायवाची (*जल, वारि, अंबु, नीर*) के अंत में **ज** जोड़ो = **कमल**, **द** जोड़ो = **बादल**, और **धि** जोड़ो = **समुद्र**!",
    "exam_tip_en": "Magic synonym trick: Add **ज** to water = **Lotus**, **द** = **Cloud**, **धि** = **Ocean**!",
    "glossary_terms": [
      {
        "term_hi": "कृत व तद्धित प्रत्यय",
        "term_en": "Verbal & Nominal Suffixes",
        "pronunciation_hi": "कृत व तद्-धित प्रत्-यय",
        "definition_hi": "क्रिया (धातु) के अंत में लगने वाले प्रत्यय कृत (लिख+आवट) और संज्ञा-विशेषण के अंत में लगने वाले तद्धित (मीठा+आस) कहलाते हैं।",
        "definition_en": "Suffixes attached to verb roots (Krit) vs. nouns/adjectives (Taddhit)."
      },
      {
        "term_hi": "कृतज्ञ व कृतघ्न",
        "term_en": "Grateful vs. Ungrateful",
        "pronunciation_hi": "कृ-त-ज्ञ व कृ-तघ्-न",
        "definition_hi": "किए गए उपकार को मानने वाला कृतज्ञ और न मानने वाला कृतघ्न कहलाता है।",
        "definition_en": "One who remembers kindness (Kritagya) vs. ungrateful (Kritaghna)."
      }
    ],
    "quick_check": {
      "q_hi": "\"अनल\" और \"अनिल\" शब्द-युग्म के क्रमशः सही अर्थ क्या हैं?",
      "q_en": "State the exact meanings of the pair \"अनल\" and \"अनिल\" in order.",
      "answer_hi": "**अनल = आग (अग्नि)** और **अनिल = हवा (वायु)**।",
      "answer_en": "**Anal = Fire** and **Anil = Wind**."
    }
  },
  {
    "id": "hin9-11-sec5-exercises",
    "order": 5,
    "heading_hi": "5. व्याकरण अभ्यास कार्यशाला — संपूर्ण हल किए गए बोर्ड-स्तरीय प्रश्नोत्तर",
    "heading_en": "5. Grammar Practice Workshop — Fully Solved Board-Level Exercises",
    "analogy_hi": "व्याकरण रटने से नहीं, बल्कि उदाहरणों को हल करके देखने से पक्का होता है। नीचे 6 प्रमुख खंडों के चुनिंदा अभ्यास प्रश्नों के सटीक हल दिए गए हैं।",
    "analogy_en": "Grammar is mastered through solved application, not rote theory. Practice every row below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "कक्षा 9 हिन्दी व्याकरण — संपूर्ण अभ्यास हल सारणी",
      "title_en": "Class 9 Hindi Grammar — Solved Practice Matrix",
      "headers_hi": [
        "व्याकरण विषय",
        "अभ्यास प्रश्न",
        "सटीक हल एवं नियम"
      ],
      "headers_en": [
        "Grammar Topic",
        "Practice Item",
        "Verified Solution & Rule"
      ],
      "rows": [
        {
          "cells_hi": [
            "संधि-विच्छेद",
            "विद्यालय, महोत्सव, सदैव, पवन, नमस्ते",
            "विद्या+आलय (दीर्घ), महा+उत्सव (गुण), सदा+एव (वृद्धि), पो+अन (अयादि), नमः+ते (विसर्ग)"
          ],
          "cells_en": [
            "Sandhi Split",
            "विद्यालय, महोत्सव, सदैव, पवन, नमस्ते",
            "Dirgha, Guna, Vriddhi, Ayadi, Visarga splits"
          ]
        },
        {
          "cells_hi": [
            "समास पहचान",
            "प्रतिदिन, राजपुत्र, नीलकमल, चौराहा, भाई-बहन, लंबोदर",
            "अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि (क्रमशः सभी 6 भेद)"
          ],
          "cells_en": [
            "Samas ID",
            "प्रतिदिन, राजपुत्र, नीलकमल, चौराहा, भाई-बहन, लंबोदर",
            "All 6 Samas types in exact sequence"
          ]
        },
        {
          "cells_hi": [
            "उपसर्ग व प्रत्यय",
            "प्रख्यात, अधिकार, लिखावट, सामाजिक",
            "उपसर्ग: प्र, अधि · प्रत्यय: आवट (लिख+आवट), इक (समाज+इक)"
          ],
          "cells_en": [
            "Prefix/Suffix",
            "प्रख्यात, अधिकार, लिखावट, सामाजिक",
            "Prefixes: प्र, अधि · Suffixes: आवट, इक"
          ]
        },
        {
          "cells_hi": [
            "कारक पहचान",
            "(क) पेड़ से फल गिरा (ख) वह बस से गया (ग) छत पर कबूतर है",
            "(क) अपादान (अलगाव), (ख) करण (साधन), (ग) अधिकरण (स्थान)"
          ],
          "cells_en": [
            "Karak ID",
            "(a) Fell from tree (b) Went by bus (c) On roof",
            "(a) Apadan, (b) Karan, (c) Adhikaran"
          ]
        },
        {
          "cells_hi": [
            "वाक्य-शुद्धि",
            "मेरे को घर जाना है / वह अनेकों बार आया",
            "शुद्ध: मुझे घर जाना है / वह अनेक बार आया (\"अनेक\" स्वयं बहुवचन है)"
          ],
          "cells_en": [
            "Error Fix",
            "मेरे को घर जाना है / अनेकों बार",
            "Correct: मुझे घर जाना है / अनेक बार"
          ]
        },
        {
          "cells_hi": [
            "मुहावरा प्रयोग",
            "आँखें बिछाना, गले का हार होना, घी के दीये जलाना",
            "प्रेम से स्वागत करना, बहुत प्यारा होना, अत्यधिक खुशियाँ मनाना"
          ],
          "cells_en": [
            "Idioms",
            "आँखें बिछाना, गले का हार, घी के दीये जलाना",
            "Warm welcome, dearest person, celebrate joyfully"
          ]
        }
      ]
    },
    "concept_md_hi": "### लिंग व वचन निर्णय के त्वरित बिहार-बोर्ड नियम\n- **प्रमुख स्त्रीलिंग (जो अक्सर पुल्लिंग लगते हैं):** *आत्मा, आयु, भाषा, सभा, कक्षा, सेना, भीड़, मिठास, पुस्तक, सड़क, नदी, संतान*।\n- **प्रमुख पुल्लिंग (जो अक्सर स्त्रीलिंग लगते हैं):** *दही, घी, पानी, मोती, हाथी, पर्वत, देश, दिन, महीना, सोना*।\n- **प्रयोग ट्रिक:** शब्द के साथ \"मेरा/मेरी\" या \"अच्छा/अच्छी\" लगाकर वाक्य बनाइए — *\"दही खट्टा है\"* (पुल्लिंग!), *\"पुस्तक अच्छी है\"* (स्त्रीलिंग!)।",
    "concept_md_en": "### Quick Gender Identification Trick for Bihar Board\n- Common tricky masculine nouns: **दही, घी, पानी, मोती, हाथी** (*दही खट्टा है*, not खट्टी!).\n- Common tricky feminine nouns: **आत्मा, आयु, सभा, कक्षा, पुस्तक, मिठास** (*पुस्तक अच्छी है*).",
    "exam_tip_hi": "बिहार बोर्ड का सबसे प्रसिद्ध लिंग प्रश्न: **\"दही\" और \"मोती\"** = **पुल्लिंग**; **\"सभा\" और \"आत्मा\"** = **स्त्रीलिंग**!",
    "exam_tip_en": "Most repeated gender OMR items: **दही & मोती** = Masculine; **सभा & आत्मा** = Feminine!",
    "glossary_terms": [
      {
        "term_hi": "वाक्य-शुद्धि",
        "term_en": "Sentence Correction",
        "pronunciation_hi": "वाक्-य शुद्-धि",
        "definition_hi": "लिंग, वचन, कारक, काल और वर्तनी की अशुद्धियाँ दूर कर शुद्ध मानक वाक्य लिखना।",
        "definition_en": "Eliminating gender, number, case, tense, and spelling errors from sentences."
      },
      {
        "term_hi": "अनेक (बहुवचन)",
        "term_en": "Anek (Already Plural)",
        "pronunciation_hi": "अ-नेक",
        "definition_hi": "\"अनेक\" शब्द स्वयं बहुवचन है, इसलिए \"अनेकों\" लिखना व्याकरणिक अशुद्धि है।",
        "definition_en": "\"Anek\" is already plural, so writing \"अनेकों\" is grammatically incorrect."
      }
    ],
    "quick_check": {
      "q_hi": "हिंदी व्याकरण के अनुसार \"दही\" और \"पानी\" किस लिंग के शब्द हैं?",
      "q_en": "What is the grammatical gender of \"दही\" and \"पानी\" in standard Hindi?",
      "answer_hi": "दोनों **पुल्लिंग** शब्द हैं (जैसे: *दही ताज़ा है*, *पानी ठंडा है*)।",
      "answer_en": "Both are **Masculine (पुल्लिंग)** nouns."
    }
  },
  {
    "id": "hin9-11-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा व्याकरण प्रश्न बैंक एवं मॉडल उत्तर",
    "heading_en": "6. BSEB Class 9 Annual Exam Grammar Question Bank & Model Answers",
    "analogy_hi": "वार्षिक परीक्षा के 100 OMR प्रश्नों में से 50–55 प्रश्न सीधे व्याकरण के इन्हीं खंडों से आते हैं! नीचे सर्वाधिक दोहराए जाने वाले प्रश्नों का अचूक बैंक है।",
    "analogy_en": "Half of all 100 OMR prompts come directly from these exact grammar patterns — master every single row!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — उच्च-आवृत्ति व्याकरण प्रश्न बैंक",
      "title_en": "BSEB Class 9 Annual Exam — High-Frequency Grammar Question Bank",
      "headers_hi": [
        "व्याकरण खण्ड",
        "सर्वाधिक पूछा जाने वाला प्रश्न",
        "अचूक उत्तर"
      ],
      "headers_en": [
        "Grammar Section",
        "Most Frequent Exam Question",
        "Verified Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "उच्चारण स्थान",
            "\"प, फ, ब, भ, म\" का उच्चारण स्थान क्या है?",
            "ओष्ठ (होंठ / ओष्ठ्य)।"
          ],
          "cells_en": [
            "Phonetics",
            "Place of articulation of प-वर्ग?",
            "Lips (ओष्ठ्य)."
          ]
        },
        {
          "cells_hi": [
            "संधि",
            "\"जगन्नाथ\" और \"मनोरथ\" का संधि-विच्छेद करें।",
            "जगत् + नाथ (व्यंजन) · मनः + रथ (विसर्ग)।"
          ],
          "cells_en": [
            "Sandhi",
            "Split जगन्नाथ and मनोरथ.",
            "जगत्+नाथ (Consonant) · मनः+रथ (Visarga)."
          ]
        },
        {
          "cells_hi": [
            "समास",
            "\"दशानन\", \"चौराहा\" और \"माता-पिता\" में कौन-से समास हैं?",
            "क्रमशः बहुव्रीहि, द्विगु और द्वंद्व समास।"
          ],
          "cells_en": [
            "Samas",
            "Identify समास in दशानन, चौराहा, माता-पिता.",
            "Bahuvrihi, Dwigu, and Dwandwa respectively."
          ]
        },
        {
          "cells_hi": [
            "कारक",
            "\"भिखारी को वस्त्र दो\" में कौन-सा कारक है?",
            "संप्रदान कारक (जहाँ सदा के लिए दान दिया जाए)।"
          ],
          "cells_en": [
            "Karak",
            "Which case in \"भिखारी को वस्त्र दो\"?",
            "Sampradan Karak (act of permanent giving)."
          ]
        },
        {
          "cells_hi": [
            "प्रत्यय",
            "\"पढ़ाई\" और \"बुढ़ापा\" में कौन-से प्रत्यय हैं?",
            "पढ़ाई में \"आई\" · बुढ़ापा में \"आपा\" प्रत्यय।"
          ],
          "cells_en": [
            "Suffix",
            "Suffixes in पढ़ाई and बुढ़ापा?",
            "आई (पढ़+आई) and आपा (बूढ़ा+आपा)."
          ]
        },
        {
          "cells_hi": [
            "विलोम / पर्याय",
            "\"स्थावर\" का विलोम व \"जलद\" का अर्थ क्या है?",
            "स्थावर का विलोम = जंगम · जलद = बादल।"
          ],
          "cells_en": [
            "Vocab",
            "Antonym of स्थावर & meaning of जलद?",
            "Antonym: जंगम · Meaning of जलद: Cloud."
          ]
        }
      ]
    },
    "concept_md_hi": "### संप्रदान बनाम कर्म कारक (एक और टॉपर्स ट्रिक!)\n- दोनों का चिह्न **\"को\"** हो सकता है, पर अंतर स्पष्ट है:\n  - जब किसी को कोई वस्तु **दान या सदा के लिए** दी जाए = **संप्रदान कारक** (*राजा ने निर्धन को कंबल दिया*)।\n  - जब किसी को काम करने या लौटाने के लिए दिया जाए = **कर्म कारक** (*मैंने धोबी को कपड़े दिए*)।",
    "concept_md_en": "### Topper Trap: Sampradan vs. Karma (\"को\")\n- Permanent giving/charity -> **Sampradan Karak** (*gave a blanket to the poor*).\n- Temporary handover -> **Karma Karak** (*gave clothes to the washerman*).",
    "exam_tip_hi": "OMR शीट में व्याकरण के प्रश्नों को पहले चुनें — यदि आपके नियम पक्के हैं, तो मात्र 20 मिनट में 30/30 पक्के अंक प्राप्त हो जाते हैं!",
    "exam_tip_en": "Attempt grammar OMR items first — solid rules lock in 30/30 marks in just 20 minutes!",
    "glossary_terms": [
      {
        "term_hi": "स्थावर व जंगम",
        "term_en": "Immovable vs. Movable",
        "pronunciation_hi": "स्था-वर व जं-गम",
        "definition_hi": "जो एक स्थान पर स्थिर रहे (स्थावर) और जो चल-फिर सके (जंगम) — अत्यंत प्रसिद्ध विलोम युग्म।",
        "definition_en": "Fixed/stationary (Sthavar) vs. moving/dynamic (Jangam)."
      },
      {
        "term_hi": "बहुव्रीहि समास",
        "term_en": "Bahuvrihi Compound",
        "pronunciation_hi": "ब-हु-व्री-हि स-मास",
        "definition_hi": "जिस समास में दोनों पद गौण होकर किसी तीसरे विशेष अर्थ (जैसे दशानन = रावण) की प्रधानता हो।",
        "definition_en": "Compound whose meaning points to a distinct third referent (e.g., Dashanan = Ravana)."
      }
    ],
    "quick_check": {
      "q_hi": "\"दशानन\" (दस हैं आनन जिसके अर्थात् रावण) में मुख्यतः कौन-सा समास माना जाता है?",
      "q_en": "Which Samas is primarily recognized in \"दशानन\" (Ten-headed one = Ravana)?",
      "answer_hi": "**बहुव्रीहि समास** (क्योंकि यहाँ तीसरा विशेष अर्थ \"रावण\" प्रधान है)।",
      "answer_en": "**Bahuvrihi Samas (बहुव्रीहि समास)**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "वर्ण व उच्चारण",
      "fact_hi": "स्वर = 11, व्यंजन = 33 · क-कंठ्य, च-तालव्य, ट-मूर्धन्य, त-दन्त्य, प-ओष्ठ्य · 1,3,5 = अल्पप्राण; 2,4 = महाप्राण।",
      "fact_en": "11 Vowels, 33 Consonants · K-Ch-T-T-P articulation · 1,3,5 Alpaprana; 2,4 Mahaprana."
    },
    {
      "tag": "विकारी पद संख्या",
      "fact_hi": "संज्ञा = 5 भेद · सर्वनाम = 6 भेद · विशेषण = 4 भेद · कारक = 8 भेद · समास = 6 भेद · काल = 3 भेद।",
      "fact_en": "Noun=5, Pronoun=6, Adjective=4, Karak=8, Samas=6, Tense=3."
    },
    {
      "tag": "संधि सूत्र",
      "fact_hi": "स्वर (दीर्घ, गुण, वृद्धि, यण, अयादि), व्यंजन (सत्+जन=सज्जन), विसर्ग (नमः+ते=नमस्ते)।",
      "fact_en": "Vowel (5 types), Consonant (सज्जन), Visarga (नमस्ते)."
    },
    {
      "tag": "पर्याय व वर्तनी",
      "fact_hi": "अनल = आग, अनिल = हवा · जलज = कमल, जलद = बादल, जलधि = समुद्र · शुद्ध: कवयित्री, उज्ज्वल, आशीर्वाद।",
      "fact_en": "Anal=Fire, Anil=Wind · Jalaj=Lotus, Jalad=Cloud, Jaladhi=Sea · Correct: कवयित्री, उज्ज्वल."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "करण कारक (\"से\" साधन) और अपादान कारक (\"से\" अलगाव) को आपस में मिला देना।",
      "mistake_en": "Confusing Karan (\"with\") and Apadan (\"from\").",
      "fix_hi": "कलम से लिखना = करण (जुड़ाव/साधन); पेड़ से पत्ता गिरना = अपादान (अलगाव)।",
      "fix_en": "Tool/means = Karan; separation/origin = Apadan."
    },
    {
      "mistake_hi": "दशानन या नीलकंठ को केवल द्विगु या कर्मधारय लिख देना जब विकल्प में बहुव्रीहि हो।",
      "mistake_en": "Missing Bahuvrihi on iconic third-referent compounds.",
      "fix_hi": "तीसरा विशेष व्यक्ति/देवता अर्थ निकले (रावण, शिव, गणेश) तो **बहुव्रीहि समास** प्राथमिकता पाता है।",
      "fix_en": "When pointing to a specific third entity (Ravana, Shiva, Ganesha), **Bahuvrihi** takes precedence."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संधि-विच्छेद, समास पहचान और कारक विभक्ति",
      "topic_en": "Sandhi splitting, Samas identification & Karak cases",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "उच्चारण-स्थान, उपसर्ग-प्रत्यय, मुहावरे व शुद्ध वर्तनी",
      "topic_en": "Phonetics, affixes, idioms & orthography",
      "years": [
        "2020",
        "2022",
        "2024"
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
  'bseb-9-mil-hi-ch11',
  3,
  'छात्र वर्णों के उच्चारण-स्थान, शब्द-भेद, संज्ञा-सर्वनाम-विशेषण-क्रिया, संधि, समास, कारक, उपसर्ग-प्रत्यय और शुद्ध वर्तनी के नियमों का सटीक प्रयोग कर OMR में 100% दक्षता प्राप्त करेंगे।',
  'Students will apply rules of phonetics, word classes, parts of speech, Sandhi, Samas, Karak, affixes, and orthography with 100% OMR accuracy.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "वर्ण-विचार (क-च-ट-त-प प्रयोग), शब्द-भेद एवं विकारी पद",
    "phase_en": "Phonetics Lab, Word Origins & Parts of Speech",
    "teacher_action_hi": "छात्रों से स्वयं क, च, ट, त, प बुलवाकर उच्चारण-स्थान अनुभव कराएँ। ब्लैकबोर्ड पर संज्ञा (5), सर्वनाम (6), विशेषण (4) और क्रिया (2) का संक्षिप्त वृक्ष बनाएँ।",
    "teacher_action_en": "Have students pronounce Ka-Cha-Ta-Ta-Pa aloud to feel articulation points, then map the 5-6-4-2 parts-of-speech tree.",
    "student_check_hi": "5 शब्द बोलकर (लोटा, अग्नि, बुढ़ापा, सेना, दूध) उनके भेद मौखिक पूछें।",
    "student_check_en": "Orally test 5 mixed words for origin and noun category."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "संधि, समास (6 भेद) और 8 कारक — तुलनात्मक अभ्यास",
    "phase_en": "Sandhi, 6 Samas Types & 8 Karak Cases",
    "teacher_action_hi": "ब्लैकबोर्ड पर संधि बनाम समास का अंतर स्पष्ट कर 6 समास के 6 उदाहरण (प्रतिदिन, राजपुत्र, नीलकमल, चौराहा, माता-पिता, लंबोदर) तथा करण बनाम अपादान समझाएँ।",
    "teacher_action_en": "Contrast Sandhi vs. Samas, present all 6 Samas with anchor examples, and clarify Karan vs. Apadan.",
    "student_check_hi": "सभी छात्रों से 4 संधि-विच्छेद (स्वागत, पवन, सदैव, नमस्ते) कॉपी में हल कराएँ।",
    "student_check_en": "Have every student solve four Sandhi splits in their notebooks."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "उपसर्ग-प्रत्यय, मुहावरे, पर्यायवाची ट्रिक व शुद्ध वर्तनी ड्रिल",
    "phase_en": "Affixes, Idioms, Synonym Trick & Spelling Drill",
    "teacher_action_hi": "\"जलज-जलद-जलधि\" और \"अनल-अनिल\" ट्रिक समझाकर 15 मिनट का कक्षा OMR व्याकरण टेस्ट कराएँ और तुरंत समाधान बताएँ।",
    "teacher_action_en": "Teach the Jalaj-Jalad-Jaladhi and Anal-Anil memory hacks, then run a 15-minute live grammar OMR drill.",
    "student_check_hi": "ब्लैकबोर्ड पर \"कवयित्री, उज्ज्वल, आशीर्वाद\" की शुद्ध वर्तनी सभी छात्रों से जाँचें।",
    "student_check_en": "Check every student’s spelling of कवयित्री, उज्ज्वल, and आशीर्वाद."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — कक्षा 9 व्याकरण महासूत्र",
    "heading_en": "Blackboard Master Box — Class 9 Grammar Master Formulas",
    "points_hi": [
      "उच्चारण स्थान: क=कंठ्य, च=तालव्य, ट=मूर्धन्य, त=दन्त्य, प=ओष्ठ्य · स्वर 11, व्यंजन 33",
      "संख्या सूत्र: संज्ञा 5 · सर्वनाम 6 · विशेषण 4 · समास 6 · कारक 8 · काल 3",
      "संधि स्टार: सु+आगत=स्वागत (यण), पो+अन=पवन (अयादि), सदा+एव=सदैव (वृद्धि), नमः+ते=नमस्ते (विसर्ग)",
      "शब्द-जादू: जलज=कमल, जलद=बादल, जलधि=समुद्र · अनल=आग, अनिल=हवा · पेड़ से पत्ता गिरा=अपादान"
    ],
    "points_en": [
      "Articulation: K-Velar, Ch-Palatal, T-Retroflex, T-Dental, P-Labial",
      "Counts: Noun 5, Pronoun 6, Adjective 4, Samas 6, Karak 8, Tense 3",
      "Star Sandhis: Swagat (Yan), Pawan (Ayadi), Sadaiv (Vriddhi), Namaste (Visarga)",
      "Word Hacks: Jalaj=Lotus, Jalad=Cloud, Jaladhi=Ocean · Anal=Fire, Anil=Wind"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कारक-समास रैपिड-फायर (5 मिनट)",
    "title_en": "Karak-Samas Rapid Fire (5 Min)",
    "materials_hi": "केवल चॉक व ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "कक्षा को दो टीमों (टीम संधि व टीम समास) में बाँटकर 12 त्वरित व्याकरण प्रश्न पूछें — सही उत्तर पर +2 अंक।",
    "steps_en": "Divide class into Team Sandhi and Team Samas for a 12-question rapid buzzer round."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "आठों कारकों के नाम, विभक्ति चिह्न और एक-एक उदाहरण की स्वच्छ तालिका कॉपी में बनाएँ।",
    "task_en": "Make a neat table of all 8 Karak names, markers, and one example each."
  },
  {
    "level": "BOARD",
    "task_hi": "समास के सभी 6 भेदों के 2-2 उदाहरण तथा 10 प्रमुख संधि-विच्छेद हल करें।",
    "task_en": "Write 2 examples each for all 6 Samas types and solve 10 Sandhi splits."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "10 अशुद्ध वाक्यों को शुद्ध करें और 8 मुहावरों का सार्थक वाक्य-प्रयोग लिखें।",
    "task_en": "Correct 10 faulty Hindi sentences and use 8 idioms in meaningful sentences."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"सामाजिक\" में \"एक\" या \"क\" प्रत्यय लिख देते हैं।",
    "misconception_en": "Students misidentify the suffix in सामाजिक.",
    "correction_hi": "स्पष्ट करें: समाज + **इक** = सामाजिक (\"इक\" प्रत्यय जुड़ने से प्रारंभिक अ का आ हो जाता है, जैसे धर्म+इक = धार्मिक)।",
    "correction_en": "Clarify: समाज + **इक** = सामाजिक (the suffix इक lengthens the opening vowel)."
  },
  {
    "misconception_hi": "छात्र \"दही\" को स्त्रीलिंग और \"अनेकों\" को शुद्ध मान लेते हैं।",
    "misconception_en": "Students treat दही as feminine and अनेकों as correct.",
    "correction_hi": "मानक हिंदी में \"दही\" सदैव **पुल्लिंग** है और \"अनेक\" स्वयं बहुवचन है (अनेकों गलत)।",
    "correction_en": "In standard Hindi, दही is masculine and अनेक is already plural."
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
    '10000025-0011-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'उच्चारण-स्थान व संख्या फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'क-च-ट-त-प उच्चारण स्थान और व्याकरण के सभी मुख्य भेद-संख्याएँ याद करें।',
    'Recall the K-Ch-T-T-P articulation map and all key grammar classification counts.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "क-च-ट-त-प के उच्चारण स्थान तथा संज्ञा, सर्वनाम, विशेषण, समास व कारक के कुल भेद बताएँ।",
  "front_en": "State articulation places of K-Ch-T-T-P and total counts for Noun, Pronoun, Adjective, Samas, and Karak.",
  "back_hi": "क=कंठ्य, च=तालव्य, ट=मूर्धन्य, त=दन्त्य, प=ओष्ठ्य · संज्ञा=5, सर्वनाम=6, विशेषण=4, समास=6, कारक=8, काल=3।",
  "back_en": "K=Velar, Ch=Palatal, T=Retroflex, T=Dental, P=Labial · Noun=5, Pronoun=6, Adj=4, Samas=6, Karak=8, Tense=3.",
  "pronunciation_hi": "कं-ठ्य · ता-लव्-य · मूर-धन्-य · दन्-त्य · ओष्-ठ्य",
  "mnemonic_hi": "ट्रिक: कं-ता-मू-दं-ओ = गले से होंठ तक सीधी यात्रा!",
  "mnemonic_en": "Tip: Throat -> Palate -> Roof -> Teeth -> Lips!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'संधि व शब्द-जादू फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'सर्वाधिक पूछी जाने वाली संधियाँ और जलज-जलद-जलधि व अनल-अनिल ट्रिक दोहराएँ।',
    'Recall top exam Sandhi splits plus the Jalaj-Jalad-Jaladhi and Anal-Anil hacks.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "स्वागत, पवन, नमस्ते का संधि-विच्छेद और जलज-जलद-जलधि व अनल-अनिल का अर्थ बताएँ।",
  "front_en": "Split Swagat, Pawan, Namaste and explain Jalaj-Jalad-Jaladhi & Anal-Anil.",
  "back_hi": "सु+आगत=स्वागत (यण), पो+अन=पवन (अयादि), नमः+ते=नमस्ते (विसर्ग) · जलज=कमल, जलद=बादल, जलधि=समुद्र · अनल=आग, अनिल=हवा।",
  "back_en": "Swagat (सु+आगत), Pawan (पो+अन), Namaste (नमः+ते) · Jalaj=Lotus, Jalad=Cloud, Jaladhi=Sea · Anal=Fire, Anil=Wind.",
  "pronunciation_hi": "अ-नल (आग) · अ-निल (हवा)",
  "mnemonic_hi": "ट्रिक: निल (नीला आकाश) = हवा (अनिल); नल से आग बुझाओ = आग (अनल)!",
  "mnemonic_en": "Tip: ज=Born(Lotus), द=Giver(Cloud), धि=Store(Ocean)!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'समास-भेद मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के समस्तपदों को स्तंभ B के सही समास-भेद से मिलाएँ:',
    'Match each compound word in Column A with its exact Samas type in Column B:',
    NULL, NULL,
    'उपसर्ग, संख्या, योजक-जोड़ी और तीसरे विशेष अर्थ के आधार पर मिलान करें।', 'Match using prefix, number, paired words, and special third meaning cues.',
    'प्रतिदिन = अव्ययीभाव, चौराहा = द्विगु, माता-पिता = द्वंद्व, दशानन = बहुव्रीहि।', 'Each compound matches its exact Samas classification.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "समस्तपदों को उनके सटीक समास से मिलाएँ",
  "instruction_en": "Match compounds to their exact Samas types",
  "pairs": [
    {
      "id": "h9c11-m1",
      "left_hi": "प्रतिदिन / यथाशक्ति",
      "left_en": "Pratidin / Yathashakti",
      "right_hi": "अव्ययीभाव समास",
      "right_en": "Avyayibhav Samas"
    },
    {
      "id": "h9c11-m2",
      "left_hi": "चौराहा / त्रिभुज",
      "left_en": "Chauraha / Tribhuj",
      "right_hi": "द्विगु समास",
      "right_en": "Dwigu Samas"
    },
    {
      "id": "h9c11-m3",
      "left_hi": "माता-पिता / दिन-रात",
      "left_en": "Mata-Pita / Din-Raat",
      "right_hi": "द्वंद्व समास",
      "right_en": "Dwandwa Samas"
    },
    {
      "id": "h9c11-m4",
      "left_hi": "दशानन / लंबोदर",
      "left_en": "Dashanan / Lambodar",
      "right_hi": "बहुव्रीहि समास",
      "right_en": "Bahuvrihi Samas"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'संधि और समास के मूल अंतर वाला शुद्ध वाक्य क्रम में सजाएँ:',
    'Arrange the sentence distinguishing Sandhi and Samas in order:',
    NULL, NULL,
    '"संधि दो" से आरंभ कर "मेल है" पर समाप्त करें।', 'Begin with "संधि दो" and finish with "मेल है".',
    'सही वाक्य: "संधि दो वर्णों का और समास दो शब्दों का मेल है"।', 'Correct sentence: "संधि दो वर्णों का और समास दो शब्दों का मेल है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संधि बनाम समास का मूल सूत्र वाक्य बनाएँ",
  "prompt_en": "Build the core rule distinguishing Sandhi from Samas",
  "grammar_formula": "संयुक्त वाक्य: संधि (वर्णों का) + और + समास (शब्दों का) + मेल है",
  "tokens": [
    "संधि",
    "दो",
    "वर्णों",
    "का",
    "और",
    "समास",
    "दो",
    "शब्दों",
    "का",
    "मेल",
    "है"
  ],
  "distractors": [
    "वाक्यों",
    "विरोध"
  ],
  "correct_sentence": "संधि दो वर्णों का और समास दो शब्दों का मेल है",
  "pronunciation_hi": "सं-धि दो वर-णों का और स-मास दो शब्-दों का मेल है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'अपादान कारक का मानक उदाहरण वाक्य सही क्रम में जोड़ें:',
    'Assemble the classic Apadan Karak example sentence in order:',
    NULL, NULL,
    '"हिमालय से" से शुरू कर "मिलती है" पर समाप्त करें।', 'Start with "हिमालय से" and conclude with "मिलती है".',
    'सही वाक्य: "हिमालय से निकलकर पवित्र गंगा नदी समुद्र में मिलती है"।', 'Correct sentence: "हिमालय से निकलकर पवित्र गंगा नदी समुद्र में मिलती है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अपादान व अधिकरण कारक वाला शुद्ध वाक्य बनाएँ",
  "prompt_en": "Build the clean sentence with Apadan and Adhikaran cases",
  "grammar_formula": "अपादान (हिमालय से) + पूर्वकालिक क्रिया + कर्ता + अधिकरण (समुद्र में) + क्रिया",
  "tokens": [
    "हिमालय",
    "से",
    "निकलकर",
    "पवित्र",
    "गंगा",
    "नदी",
    "समुद्र",
    "में",
    "मिलती",
    "है"
  ],
  "distractors": [
    "सूखती",
    "आकाश"
  ],
  "correct_sentence": "हिमालय से निकलकर पवित्र गंगा नदी समुद्र में मिलती है",
  "pronunciation_hi": "हि-मा-लय से नि-कल-कर प-वि-त्र गं-गा न-दी स-मु-द्र में मिल-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'व्याकरण त्रुटि-सुधार लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'BSEB व्याकरण प्रश्न "करण कारक और अपादान कारक में क्या अंतर है? उदाहरण सहित स्पष्ट करें" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best 2-mark answer distinguishing Karan Karak from Apadan Karak with examples:',
    NULL, NULL,
    'साधन ("कलम से लिखना") बनाम अलगाव ("पेड़ से पत्ता गिरना") वाला उत्तर चुनें।', 'Select the response contrasting tool/instrument (Karan) with separation (Apadan).',
    'दोनों का चिह्न "से" होता है, किंतु करण कारक में "से" साधन/माध्यम बताता है (कलम से लिखना) जबकि अपादान में "से" अलगाव या उद्गम दर्शाता है (पेड़ से पत्ता गिरना)।', 'Both use "से," yet Karan denotes instrument/means while Apadan expresses separation or origin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB व्याकरण जाँच: करण बनाम अपादान कारक (2 अंक)",
  "scene_title_en": "BSEB Grammar Check: Karan vs. Apadan Case (2 Marks)",
  "prompt_hi": "किस उत्तर को परीक्षक पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which answer receives full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "करण कारक का चिह्न \"ने\" होता है और अपादान का चिह्न \"में, पर\" होता है।",
      "label_en": "Karan uses \"ने\" and Apadan uses \"में, पर.\""
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "करण और अपादान दोनों एक ही कारक हैं, उनमें कोई अर्थ-भेद नहीं होता।",
      "label_en": "Karan and Apadan are identical with no difference."
    },
    {
      "id": "c3",
      "icon": "FileText",
      "label_hi": "दोनों का विभक्ति चिह्न \"से\" है, परंतु करण कारक में \"से\" क्रिया का साधन बताता है (जैसे: वह कलम से लिखता है), जबकि अपादान में \"से\" अलगाव या उद्गम प्रकट करता है (जैसे: पेड़ से पत्ता गिरा)।",
      "label_en": "Both use the marker \"से,\" but Karan indicates the instrument/tool of action (writes with a pen), whereas Apadan expresses separation or origin (leaf fell from the tree)."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "अपादान कारक में जुड़ाव होता है और करण कारक में वस्तु अलग होकर गिर जाती है।",
      "label_en": "Apadan shows attachment while Karan shows separation."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'उच्चारण स्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"ट, ठ, ड, ढ, ण" वर्णों का उच्चारण स्थान क्या है?',
    'What is the place of articulation of "ट, ठ, ड, ढ, ण"?',
    $json$[{"key":"A","text_hi":"मूर्धा (मूर्धन्य)","text_en":"Roof of mouth (Murdhanya)"},{"key":"B","text_hi":"कंठ (कंठ्य)","text_en":"Throat (Kanthya)"},{"key":"C","text_hi":"दन्त (दन्त्य)","text_en":"Teeth (Dantya)"},{"key":"D","text_hi":"ओष्ठ (ओष्ठ्य)","text_en":"Lips (Oshthya)"}]$json$::jsonb, 'A',
    'क-च-ट-त-प = कं-ता-मू-दं-ओ सूत्र में तीसरे स्थान को देखें।', 'Check the third position in K-Ch-T-T-P = Throat-Palate-Roof-Teeth-Lips.',
    'ट-वर्ग, ऋ, र और ष का उच्चारण स्थान मूर्धा (मूर्धन्य) है।', 'The Ta-varga (retroflex) series is articulated at the Murdha (roof of mouth).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'अपादान कारक पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"पेड़ से पत्ता गिरा" — इस वाक्य में "पेड़ से" में कौन-सा कारक है?',
    'Identify the case (Karak) in "पेड़ से" in "पेड़ से पत्ता गिरा."',
    $json$[{"key":"A","text_hi":"करण कारक","text_en":"Karan Karak"},{"key":"B","text_hi":"अपादान कारक","text_en":"Apadan Karak"},{"key":"C","text_hi":"संबंध कारक","text_en":"Sambandh Karak"},{"key":"D","text_hi":"अधिकरण कारक","text_en":"Adhikaran Karak"}]$json$::jsonb, 'B',
    'पत्ता पेड़ से अलग हो रहा है (अलगाव का भाव)।', 'The leaf is separating from the tree.',
    'जहाँ अलगाव प्रकट हो वहाँ "से" चिह्न अपादान कारक का होता है।', 'Separation expressed by "से" always marks Apadan Karak.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'यण स्वर संधि', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"स्वागत" शब्द का शुद्ध संधि-विच्छेद क्या होगा?',
    'What is the correct Sandhi split of "स्वागत"?',
    $json$[{"key":"A","text_hi":"स्व + आगत","text_en":"स्व + आगत"},{"key":"B","text_hi":"स्वा + गत","text_en":"स्वा + गत"},{"key":"C","text_hi":"सु + आगत","text_en":"सु + आगत"},{"key":"D","text_hi":"स + आगत","text_en":"स + आगत"}]$json$::jsonb, 'C',
    'उ + आ = वा (यण स्वर संधि का नियम लगाएँ)।', 'Apply Yan Sandhi rule: उ + आ = वा.',
    'सु + आगत = स्वागत (यण स्वर संधि: अच्छा आगमन)।', 'सु + आगत = स्वागत follows the Yan Vowel Sandhi rule.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'द्विगु समास पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    '"चौराहा" और "त्रिभुज" शब्द किस समास के सटीक उदाहरण हैं?',
    '"चौराहा" and "त्रिभुज" are classic examples of which Samas?',
    $json$[{"key":"A","text_hi":"द्वंद्व समास","text_en":"Dwandwa Samas"},{"key":"B","text_hi":"अव्ययीभाव समास","text_en":"Avyayibhav Samas"},{"key":"C","text_hi":"तत्पुरुष समास","text_en":"Tatpurush Samas"},{"key":"D","text_hi":"द्विगु समास","text_en":"Dwigu Samas"}]$json$::jsonb, 'D',
    'इन दोनों शब्दों का पहला पद संख्यावाचक (चार, तीन) है।', 'Both begin with a numeral (four, three).',
    'जिस समास का पूर्वपद संख्यावाचक हो और समूह का बोध कराए, वह द्विगु समास कहलाता है।', 'A compound beginning with a number denoting a group is Dwigu Samas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'प्रत्यय पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"लिखावट" शब्द में कौन-सा प्रत्यय जुड़ा हुआ है?',
    'Which suffix (Pratyay) is attached in the word "लिखावट"?',
    $json$[{"key":"A","text_hi":"आवट","text_en":"आवट"},{"key":"B","text_hi":"वट","text_en":"वट"},{"key":"C","text_hi":"ट","text_en":"ट"},{"key":"D","text_hi":"लिख","text_en":"लिख"}]$json$::jsonb, 'A',
    'मूल धातु "लिख" को अलग करने पर बचा अंश देखें।', 'Separate the verb root "लिख" to see the suffix.',
    'लिख + आवट = लिखावट (कृत प्रत्यय)।', 'लिख + आवट = लिखावट.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'शुद्ध वर्तनी पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'निम्नलिखित में से वर्तनी की दृष्टि से शुद्ध शब्द कौन-सा है?',
    'Which of the following Hindi spellings is completely accurate?',
    $json$[{"key":"A","text_hi":"कवियत्री","text_en":"कवियत्री"},{"key":"B","text_hi":"कवयित्री","text_en":"कवयित्री"},{"key":"C","text_hi":"कविइत्री","text_en":"कविइत्री"},{"key":"D","text_hi":"कवयत्री","text_en":"कवयत्री"}]$json$::jsonb, 'B',
    'इसमें "य" पर ह्रस्व इ की मात्रा और "त्र" पर दीर्घ ई की मात्रा लगती है।', 'Short "i" sits on "य" and long "ee" on "त्र."',
    '"कवि" का शुद्ध स्त्रीलिंग रूप "कवयित्री" होता है।', 'The standard feminine spelling of कवि is कवयित्री.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'विसर्ग संधि', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"मनोरथ" शब्द का शुद्ध संधि-विच्छेद और संधि-प्रकार क्या है?',
    'Identify the exact Sandhi split and type of "मनोरथ":',
    $json$[{"key":"A","text_hi":"मनो + रथ (गुण संधि)","text_en":"मनो + रथ (Guna)"},{"key":"B","text_hi":"मन + रथ (व्यंजन संधि)","text_en":"मन + रथ (Consonant)"},{"key":"C","text_hi":"मनः + रथ (विसर्ग संधि)","text_en":"मनः + रथ (Visarga)"},{"key":"D","text_hi":"मनौ + रथ (वृद्धि संधि)","text_en":"मनौ + रथ (Vriddhi)"}]$json$::jsonb, 'C',
    'विसर्ग (ः) का सघोष व्यंजन के मेल से "ओ" बन जाता है।', 'Visarga (ः) transforms into "ओ" before voiced consonants.',
    'मनः + रथ = मनोरथ (विसर्ग संधि का प्रमुख नियम)।', 'मनः + रथ = मनोरथ is a classic Visarga Sandhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'शब्द-युग्म अनल-अनिल', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"अनल" और "अनिल" शब्द-युग्म का क्रमशः सही अर्थ-युग्म कौन-सा है?',
    'What are the respective exact meanings of "अनल" and "अनिल"?',
    $json$[{"key":"A","text_hi":"हवा और आग","text_en":"Wind and Fire"},{"key":"B","text_hi":"पानी और आकाश","text_en":"Water and Sky"},{"key":"C","text_hi":"सूर्य और चंद्रमा","text_en":"Sun and Moon"},{"key":"D","text_hi":"आग और हवा","text_en":"Fire and Wind"}]$json$::jsonb, 'D',
    'अनल = पावक/अग्नि; अनिल = पवन/समीर।', 'Anal = fire; Anil = breeze/wind.',
    'अनल का अर्थ आग (अग्नि) और अनिल का अर्थ हवा (वायु) होता है।', 'Anal means Fire and Anil means Wind.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'Exam Pool: अयादि संधि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"पवन" शब्द का शुद्ध संधि-विच्छेद क्या है?',
    'What is the exact Sandhi split of "पवन"?',
    $json$[{"key":"A","text_hi":"पो + अन (अयादि संधि)","text_en":"पो + अन (Ayadi Sandhi)"},{"key":"B","text_hi":"पौ + अन (अयादि संधि)","text_en":"पौ + अन"},{"key":"C","text_hi":"प + वन (दीर्घ संधि)","text_en":"प + वन"},{"key":"D","text_hi":"पव + न (व्यंजन संधि)","text_en":"पव + न"}]$json$::jsonb, 'A',
    'ओ + अ = अव् (पवन), जबकि औ + अ = आव् (पावन) होता है।', 'ओ + अ -> अव् (पवन), whereas औ + अ -> आव् (पावन).',
    'पो + अन = पवन (अयादि स्वर संधि)।', 'पो + अन = पवन follows the Ayadi Vowel Sandhi rule.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'Exam Pool: संज्ञा भेद', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '"मिठास" और "बुढ़ापा" किस प्रकार की संज्ञा के उदाहरण हैं?',
    '"मिठास" (sweetness) and "बुढ़ापा" (old age) belong to which noun category?',
    $json$[{"key":"A","text_hi":"व्यक्तिवाचक संज्ञा","text_en":"Proper noun"},{"key":"B","text_hi":"भाववाचक संज्ञा","text_en":"Abstract noun"},{"key":"C","text_hi":"समूहवाचक संज्ञा","text_en":"Collective noun"},{"key":"D","text_hi":"द्रव्यवाचक संज्ञा","text_en":"Material noun"}]$json$::jsonb, 'B',
    'इन्हें केवल अनुभव किया जा सकता है, छूकर देखा नहीं जा सकता।', 'They denote qualities or states felt rather than touched.',
    'गुण, दशा या भाव का बोध कराने वाले शब्द (मिठास, बुढ़ापा, बचपन) भाववाचक संज्ञा कहलाते हैं।', 'Nouns naming qualities or states are Abstract Nouns (भाववाचक संज्ञा).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'Exam Pool: जलद पर्यायवाची', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"जलद" शब्द निम्नलिखित में से किसका पर्यायवाची है?',
    'Of which word is "जलद" a synonym?',
    $json$[{"key":"A","text_hi":"कमल","text_en":"Lotus"},{"key":"B","text_hi":"समुद्र","text_en":"Ocean"},{"key":"C","text_hi":"बादल","text_en":"Cloud"},{"key":"D","text_hi":"मछली","text_en":"Fish"}]$json$::jsonb, 'C',
    'अंत में "द" का अर्थ है "देने वाला" (जल देने वाला)।', 'The ending "द" means "giver" (giver of water).',
    'जल देने वाला = जलद (बादल); जलज = कमल; जलधि = समुद्र।', 'Jalad ("giver of water") is a synonym for Cloud (बादल).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'Exam Pool: स्थावर विलोम', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '"स्थावर" शब्द का सटीक विलोम शब्द क्या है?',
    'What is the exact antonym of "स्थावर"?',
    $json$[{"key":"A","text_hi":"सचल","text_en":"Sachal"},{"key":"B","text_hi":"अचल","text_en":"Achal"},{"key":"C","text_hi":"स्थिर","text_en":"Sthir"},{"key":"D","text_hi":"जंगम","text_en":"Jangam"}]$json$::jsonb, 'D',
    'तत्सम शब्द स्थावर (स्थिर) का तत्सम विलोम चुनें जिसका अर्थ "चलने-फिरने योग्य" है।', 'Choose the exact Sanskritized antonym meaning "movable."',
    'स्थावर का मानक विलोम "जंगम" होता है।', 'The standard antonym of स्थावर is जंगम.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'उपसर्ग और प्रत्यय में क्या अंतर है? प्रत्येक के दो-दो उदाहरण लिखें।',
    'Distinguish between Upsarg (prefix) and Pratyay (suffix) with two examples each.',
    NULL, NULL,
    'शब्द के आगे जुड़ना (उपसर्ग) बनाम पीछे जुड़ना (प्रत्यय) स्पष्ट कर उदाहरण दें।', 'Contrast front attachment (Upsarg) with end attachment (Pratyay) using clean examples.',
    NULL, NULL,
    'हिंदी शब्द-निर्माण में **उपसर्ग** और **प्रत्यय** दोनों महत्वपूर्ण शब्दांश हैं, किंतु उनके स्थान में स्पष्ट अंतर है:
1. **उपसर्ग:** वे शब्दांश जो किसी मूल शब्द के **आरंभ (आगे)** में जुड़कर उसके अर्थ में विशेषता या परिवर्तन लाते हैं। उदाहरण: **प्र** + हार = *प्रहार*, **अनु** + शासन = *अनुशासन*।
2. **प्रत्यय:** वे शब्दांश जो किसी मूल शब्द के **अंत (पीछे)** में जुड़कर नया शब्द बनाते हैं। उदाहरण: लिख + **आवट** = *लिखावट*, समाज + **इक** = *सामाजिक*।', '**Upsarg** and **Pratyay** both form new words in Hindi, differing by placement:
1. **Upsarg (Prefix):** Attached to the **beginning** of a root word to modify its meaning. Examples: **प्र** + हार = *प्रहार*, **अनु** + शासन = *अनुशासन*.
2. **Pratyay (Suffix):** Attached to the **end** of a root word to create a derived word. Examples: लिख + **आवट** = *लिखावट*, समाज + **इक** = *सामाजिक*.',
    $json$[{"cue_hi":"उपसर्ग = आगे जुड़े (प्र+हार, अनु+शासन)","cue_en":"Upsarg = prefix attached in front"},{"cue_hi":"प्रत्यय = पीछे जुड़े (लिख+आवट, समाज+इक)","cue_en":"Pratyay = suffix attached at end"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"उपसर्ग की परिभाषा एवं दो शुद्ध उदाहरण","criterion_en":"Definition of Upsarg with two accurate examples"},{"step_no":2,"marks":1,"criterion_hi":"प्रत्यय की परिभाषा एवं दो शुद्ध उदाहरण","criterion_en":"Definition of Pratyay with two accurate examples"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0011-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch11', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'समास की परिभाषा लिखिए तथा इसके सभी छह भेदों का उदाहरण एवं समास-विग्रह सहित स्पष्ट परिचय दीजिए।',
    'Define Samas and clearly explain all six of its types with examples and compound expansions (Vigrah).',
    NULL, NULL,
    'परिभाषा के बाद सभी 6 भेद (अव्ययीभाव, तत्पुरुष, कर्मधारय, द्विगु, द्वंद्व, बहुव्रीहि) विग्रह सहित लिखें।', 'Give the definition followed by all 6 Samas types with examples and expansions.',
    NULL, NULL,
    '**परिभाषा:** दो या दो से अधिक शब्दों के परस्पर मेल से एक नया, संक्षिप्त और सार्थक शब्द बनाने की प्रक्रिया को **समास** कहते हैं।

**समास के छह प्रमुख भेद:**
1. **अव्ययीभाव समास:** जिसका पूर्वपद अव्यय/उपसर्ग हो और प्रधान हो। उदाहरण: *प्रतिदिन* (प्रत्येक दिन), *यथाशक्ति* (शक्ति के अनुसार)।
2. **तत्पुरुष समास:** जिसका उत्तरपद प्रधान हो और बीच के कारक चिह्न का लोप हो। उदाहरण: *राजपुत्र* (राजा का पुत्र), *देशभक्ति* (देश के लिए भक्ति)।
3. **कर्मधारय समास:** जिसमें विशेषण-विशेष्य या उपमान-उपमेय संबंध हो। उदाहरण: *नीलकमल* (नीला है जो कमल), *महात्मा* (महान है जो आत्मा)।
4. **द्विगु समास:** जिसका पूर्वपद संख्यावाचक हो और समूह का बोध कराए। उदाहरण: *चौराहा* (चार राहों का समूह), *त्रिभुज* (तीन भुजाओं का समाहार)।
5. **द्वंद्व समास:** जिसमें दोनों पद समान रूप से प्रधान हों और विग्रह में "और/या" आए। उदाहरण: *माता-पिता* (माता और पिता), *दिन-रात* (दिन और रात)।
6. **बहुव्रीहि समास:** जिसमें दोनों पद गौण होकर किसी तीसरे विशेष अर्थ की प्रधानता हो। उदाहरण: *दशानन* (दस हैं आनन जिसके अर्थात् रावण), *लंबोदर* (लंबा है उदर जिसका अर्थात् गणेश)।', '**Definition:** **Samas** is the process of combining two or more words into one compact, meaningful compound word.

**Six Main Types of Samas:**
1. **Avyayibhav:** First word is an indeclinable/prefix (e.g., *प्रतिदिन* = every day, *यथाशक्ति* = according to strength).
2. **Tatpurush:** Second word dominates with hidden case markers (e.g., *राजपुत्र* = king’s son, *देशभक्ति* = devotion to country).
3. **Karmadharaya:** Adjective-noun or simile pair (e.g., *नीलकमल* = blue lotus, *महात्मा* = great soul).
4. **Dwigu:** Starts with a numeral denoting a group (e.g., *चौराहा* = four roads, *त्रिभुज* = triangle).
5. **Dwandwa:** Both words carry equal weight joined by "and" (e.g., *माता-पिता* = mother and father).
6. **Bahuvrihi:** Points to a distinct third entity (e.g., *दशानन* = Ravana, *लंबोदर* = Lord Ganesha).',
    $json$[{"cue_hi":"अव्ययीभाव (प्रतिदिन) · तत्पुरुष (राजपुत्र)","cue_en":"Avyayibhav (Pratidin) · Tatpurush (Rajputra)"},{"cue_hi":"कर्मधारय (नीलकमल) · द्विगु (चौराहा — संख्या)","cue_en":"Karmadharaya (Neelkamal) · Dwigu (Chauraha)"},{"cue_hi":"द्वंद्व (माता-पिता — और) · बहुव्रीहि (दशानन — रावण)","cue_en":"Dwandwa (Mata-Pita) · Bahuvrihi (Dashanan)"},{"cue_hi":"परिभाषा + प्रत्येक भेद का विग्रह सहित शुद्ध उदाहरण","cue_en":"Definition + expansion (Vigrah) for every type"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"समास की सटीक परिभाषा","criterion_en":"Accurate definition of Samas"},{"step_no":2,"marks":1.5,"criterion_hi":"अव्ययीभाव, तत्पुरुष व कर्मधारय का उदाहरण-विग्रह सहित विवरण","criterion_en":"Explaining Avyayibhav, Tatpurush, and Karmadharaya with examples"},{"step_no":3,"marks":1.5,"criterion_hi":"द्विगु, द्वंद्व व बहुव्रीहि का उदाहरण-विग्रह सहित विवरण","criterion_en":"Explaining Dwigu, Dwandwa, and Bahuvrihi with examples"},{"step_no":4,"marks":1,"criterion_hi":"स्वच्छ प्रस्तुति व शुद्ध विग्रह-वर्तनी","criterion_en":"Clean presentation and accurate Vigrah spelling"}]$json$::jsonb,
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
-- CHAPTER 12: BSEB-9-MIL-HI-CH12 — Class 9 Composition, Unseen Passage, Letter-Essay Writing & Annual Exam Model Blueprint
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-mil-hi-ch12',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: कक्षा 9 रचना एवं 100-अंकीय वार्षिक परीक्षा ब्लूप्रिंट",
  "title_en": "30-Second Mindmap: Composition & 100-Mark Annual Exam Blueprint",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin9-12-root",
    "label_hi": "रचना + वार्षिक ब्लूप्रिंट",
    "label_en": "Writing + 100M Blueprint",
    "subtitle_hi": "BSEB कक्षा 9 हिन्दी (101) · 95+ अंक रणनीति",
    "subtitle_en": "BSEB Class 9 Hindi (101) · 95+ Score Strategy"
  },
  "branches": [
    {
      "id": "hin9-12-b1",
      "label_hi": "1. 100-अंकीय प्रश्नपत्र ढाँचा",
      "label_en": "1. 100-Mark Paper Blueprint",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin9-12-b1a",
          "label_hi": "खण्ड अ (OMR): 100 में से कोई 50 प्रश्न × 1 = 50 अंक",
          "label_en": "Section A (OMR): Any 50 of 100 MCQs × 1 = 50 Marks"
        },
        {
          "id": "hin9-12-b1b",
          "label_hi": "खण्ड ब (विषयनिष्ठ): गद्यांश 20 + निबंध 10 + पत्र/संवाद 5 + लघु 10 + दीर्घ 5 = 50 अंक",
          "label_en": "Section B: Passages 20 + Essay 10 + Letter 5 + Short 10 + Long 5 = 50M"
        }
      ]
    },
    {
      "id": "hin9-12-b2",
      "label_hi": "2. अपठित गद्यांश (20/20 अंक)",
      "label_en": "2. Unseen Passage (20/20 Marks)",
      "color": "#047857",
      "children": [
        {
          "id": "hin9-12-b2a",
          "label_hi": "2 गद्यांश × 5 प्रश्न × 2 अंक = 20 निःशुल्क अंक (प्रत्येक में 2 विकल्प)",
          "label_en": "2 Passages × 5 Qs × 2M = 20 high-scoring marks"
        },
        {
          "id": "hin9-12-b2b",
          "label_hi": "4-चरण ट्रिक: पहले प्रश्न पढ़ें -> मूल वाक्य रेखांकित करें -> अपनी शुद्ध भाषा में लिखें -> 2-4 शब्द का शीर्षक",
          "label_en": "4-step trick: Read Qs first -> Underline -> Write cleanly -> Crisp title"
        }
      ]
    },
    {
      "id": "hin9-12-b3",
      "label_hi": "3. पत्र एवं संवाद लेखन (5 अंक)",
      "label_en": "3. Letter & Dialogue (5 Marks)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin9-12-b3a",
          "label_hi": "औपचारिक पत्र: सेवा में -> प्रधानाध्यापक -> विषय -> महाशय -> मुख्य भाग -> आपका आज्ञाकारी शिष्य",
          "label_en": "Formal Application: To Principal -> Subject -> Salutation -> Body -> Sign-off"
        },
        {
          "id": "hin9-12-b3b",
          "label_hi": "अनौपचारिक पत्र (पिताजी/मित्र) अथवा 8–10 पंक्तियों का सजीव संवाद-लेखन",
          "label_en": "Personal letter to parent/friend OR lively 8–10 line dialogue"
        }
      ]
    },
    {
      "id": "hin9-12-b4",
      "label_hi": "4. निबंध (10 अंक) व समय-प्रबंधन",
      "label_en": "4. Essay (10M) & Time Plan",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin9-12-b4a",
          "label_hi": "250–300 शब्द · 5 संकेत-बिंदु (प्रस्तावना -> 3 मुख्य बिंदु -> उपसंहार)",
          "label_en": "250–300 words across 5 clear headings"
        },
        {
          "id": "hin9-12-b4b",
          "label_hi": "3 घंटे (180 मि.): OMR 50 मि. + विषयनिष्ठ 115 मि. + अंतिम पुनरीक्षण 15 मि.",
          "label_en": "3 Hours: 50m OMR + 115m Subjective + 15m final review"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin9-12-sec1",
    "order": 1,
    "heading_hi": "1. बिहार बोर्ड कक्षा 9 हिन्दी (कोड 101) — 100-अंकीय वार्षिक परीक्षा मॉडल ब्लूप्रिंट",
    "heading_en": "1. BSEB Class 9 Hindi (Code 101) — Complete 100-Mark Annual Paper Blueprint",
    "analogy_hi": "जैसे किसी मैच में उतरने से पहले कप्तान पूरे मैदान और ओवरों की योजना बना लेता है, वैसे ही हिंदी की 100-अंकीय परीक्षा में उतरने से पहले हर खण्ड के अंक और समय की सटीक रणनीति आपको सीधे टॉपर बनाती है!",
    "analogy_en": "Just as a cricket captain maps out overs and field placements before walking onto the pitch, knowing the exact marks and timing of every section turns you into a Class 9 topper!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 हिन्दी (MIL 101) — 100-अंकीय प्रश्नपत्र ब्लूप्रिंट एवं समय-योजना",
      "title_en": "BSEB Class 9 Hindi (MIL 101) — 100-Mark Paper Blueprint & Time Plan",
      "headers_hi": [
        "खण्ड व प्रश्न प्रकार",
        "पूछे / हल करने योग्य",
        "कुल अंक",
        "आदर्श समय"
      ],
      "headers_en": [
        "Section & Question Type",
        "Asked / To Attempt",
        "Total Marks",
        "Target Time"
      ],
      "rows": [
        {
          "cells_hi": [
            "खण्ड अ: वस्तुनिष्ठ OMR (गोधूलि + वर्णिका + व्याकरण)",
            "100 में से कोई 50 प्रश्न × 1 अंक",
            "50 अंक",
            "50 मिनट"
          ],
          "cells_en": [
            "Section A: Objective OMR",
            "Any 50 of 100 × 1 mark",
            "50 Marks",
            "50 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड ब · प्र.1 व प्र.2: दो अपठित गद्यांश",
            "4 में से 2 गद्यांश (प्रत्येक 5 प्रश्न × 2 अंक)",
            "20 अंक",
            "30 मिनट"
          ],
          "cells_en": [
            "Section B · Q1 & Q2: Two Unseen Passages",
            "2 of 4 passages (5 Qs × 2M each)",
            "20 Marks",
            "30 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड ब · प्र.3: संकेत-बिंदु आधारित निबंध (250–300 शब्द)",
            "5 विषयों में से 1 निबंध",
            "10 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B · Q3: Guided Essay (250–300 words)",
            "1 of 5 topics",
            "10 Marks",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड ब · प्र.4: आवेदन पत्र / निजी पत्र अथवा संवाद-लेखन",
            "2 विकल्पों में से कोई 1",
            "5 अंक",
            "15 मिनट"
          ],
          "cells_en": [
            "Section B · Q4: Letter / Application OR Dialogue",
            "1 of 2 choices",
            "5 Marks",
            "15 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड ब · प्र.5: लघु उत्तरीय प्रश्न (गोधूलि व वर्णिका)",
            "10 में से कोई 5 प्रश्न × 2 अंक (20–30 शब्द)",
            "10 अंक",
            "25 मिनट"
          ],
          "cells_en": [
            "Section B · Q5: Short Textbook Answers",
            "Any 5 of 10 × 2 marks",
            "10 Marks",
            "25 mins"
          ]
        },
        {
          "cells_hi": [
            "खण्ड ब · प्र.6: दीर्घ उत्तरीय / सप्रसंग व्याख्या (100 शब्द)",
            "2 में से कोई 1 प्रश्न × 5 अंक",
            "5 अंक",
            "20 मिनट"
          ],
          "cells_en": [
            "Section B · Q6: Long Answer / Explanation",
            "1 of 2 × 5 marks",
            "5 Marks",
            "20 mins"
          ]
        },
        {
          "cells_hi": [
            "अंतिम पुनरीक्षण (वर्तनी, रोल नंबर, प्रश्न संख्या व गोले जाँच)",
            "संपूर्ण उत्तर-पुस्तिका जाँच",
            "बोनस सुरक्षा",
            "15 मिनट"
          ],
          "cells_en": [
            "Final Review (Roll No, Q-Nos, Spelling)",
            "Full script check",
            "Zero-error buffer",
            "15 mins"
          ]
        }
      ]
    },
    "concept_md_hi": "### OMR शीट के 3 स्वर्णिम नियम (50/50 अंक के लिए)\n1. **केवल प्रथम 50 उत्तर ही जाँचे जाते हैं:** यदि आपने 100 में से 60 गोले भर दिए, तो मशीन केवल शुरू के 50 जाँचेगी! अतः पहले प्रश्नपत्र पर ठीक 50 सबसे पक्के प्रश्नों पर हल्का टिक लगाएँ, गिनें, फिर सावधानी से गोले भरें।\n2. **व्यास-पूर्ण काला/नीला बॉल पेन:** गोले को पूरा भरें, बाहर न निकालें और कभी व्हाइटनर या ब्लेड का प्रयोग न करें।\n3. **15 मिनट का पढ़ने का समय (Cool-off Time):** इस समय में दोनों अपठित गद्यांश और 5 निबंध विषयों में से अपना सर्वश्रेष्ठ विषय चुन लें।",
    "concept_md_en": "### Three Golden OMR Rules (50/50 Marks)\n1. **Strictly First 50 Evaluated:** Mark your 50 most confident answers first, count exactly 50, then darken bubbles cleanly.\n2. **Clean Darkening:** Use black/blue ballpoint pen; never use whitener or scratch the sheet.\n3. **Smart 15-Minute Reading Time:** Pre-select your 2 unseen passages and 1 essay topic right away.",
    "exam_tip_hi": "याद रखें: **अपठित गद्यांश (20 अंक) + निबंध (10 अंक) + पत्र (5 अंक) = 35 अंक** सीधे रचना-कौशल से आते हैं — इन 35 में से 33+ अंक पाना अत्यंत आसान है!",
    "exam_tip_en": "**Unseen Passages (20M) + Essay (10M) + Letter (5M) = 35 out of 50 Subjective marks** — mastering formats locks in 33+ effortlessly!",
    "glossary_terms": [
      {
        "term_hi": "अपठित गद्यांश",
        "term_en": "Unseen Comprehension Passage",
        "pronunciation_hi": "अ-प-ठित गद्-यांश",
        "definition_hi": "ऐसा गद्य अनुच्छेद जो पाठ्यपुस्तक से बाहर का हो और जिससे छात्र की पठन-समझ परखी जाती है।",
        "definition_en": "Unseen prose passage testing reading comprehension and concise answering."
      },
      {
        "term_hi": "संकेत-बिंदु",
        "term_en": "Guided Essay Hints / Headings",
        "pronunciation_hi": "सं-केत बिं-दु",
        "definition_hi": "निबंध प्रश्न के साथ दिए गए उपशीर्षक (जैसे भूमिका, महत्व, उपाय, उपसंहार) जिनका पालन अनिवार्य है।",
        "definition_en": "Subheadings provided with the essay prompt that must be covered sequentially."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड कक्षा 9 हिन्दी परीक्षा में दो अपठित गद्यांश मिलकर कुल कितने अंकों के होते हैं?",
      "q_en": "How many total marks do the two unseen passages carry in the BSEB Class 9 Hindi exam?",
      "answer_hi": "**20 अंक** (प्रत्येक गद्यांश में 5 प्रश्न × 2 अंक = 10 अंक; 10 + 10 = 20 अंक)।",
      "answer_en": "**20 Marks** (two passages × 10 marks each)."
    }
  },
  {
    "id": "hin9-12-sec2",
    "order": 2,
    "heading_hi": "2. अपठित गद्यांश (20 अंक) — 4-चरणीय टॉपर विधि एवं संपूर्ण हल उदाहरण",
    "heading_en": "2. Unseen Passage (20 Marks) — 4-Step Topper Method & Worked Example",
    "analogy_hi": "अपठित गद्यांश खजाने की उस पेटी जैसा है जिसकी चाबी प्रश्नपत्र के भीतर ही छिपी है! बस अंधाधुंध पूरी लाइन उतारने के बजाय **सटीक उत्तर और छोटा शीर्षक** लिखने की कला सीख लीजिए, पूरे 20/20 अंक आपकी झोली में होंगे।",
    "analogy_en": "An unseen passage is a treasure chest with its key right on the page! Avoid blindly copying long chunks — extract precise answers and a crisp title to score 20/20.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "अपठित गद्यांश में 20/20 अंक पाने की 4-चरणीय अचूक विधि",
      "title_en": "4-Step Foolproof Method to Score 20/20 in Unseen Passages",
      "direction": "LR",
      "steps": [
        {
          "id": "up1",
          "label_hi": "1. पहले 5 प्रश्न पढ़ें",
          "label_en": "1. Read 5 Questions First",
          "detail_hi": "इससे गद्यांश पढ़ते समय उत्तर वाले वाक्य तुरंत आँखों में चमक उठते हैं",
          "detail_en": "Helps your eyes lock onto answer lines during the first read",
          "accent": "indigo"
        },
        {
          "id": "up2",
          "label_hi": "2. गद्यांश का शांत पाठ",
          "label_en": "2. Focused Reading",
          "detail_hi": "पेंसिल से हर प्रश्न से जुड़े मुख्य शब्दों को हल्का चिह्नित करें",
          "detail_en": "Lightly locate keywords matching each question",
          "accent": "emerald"
        },
        {
          "id": "up3",
          "label_hi": "3. पूर्ण वाक्य में सटीक उत्तर",
          "label_en": "3. Complete Concise Sentences",
          "detail_hi": "प्रश्न के शब्दों से उत्तर जोड़ें; 1–2 पंक्ति में सीधी व शुद्ध बात लिखें",
          "detail_en": "Write 1–2 crisp, grammatically complete sentences per answer",
          "accent": "amber"
        },
        {
          "id": "up4",
          "label_hi": "4. सटीक छोटा शीर्षक",
          "label_en": "4. Crisp 2–4 Word Title",
          "detail_hi": "गद्यांश की प्रथम व अंतिम पंक्ति से 2–4 शब्दों का संक्षिप्त शीर्षक चुनें",
          "detail_en": "Choose a sharp 2–4 word title from the opening/closing theme",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "up1",
          "to": "up2",
          "label_hi": "त्वरित खोज",
          "label_en": "Fast scan"
        },
        {
          "from": "up2",
          "to": "up3",
          "label_hi": "शुद्ध लेखन",
          "label_en": "Clean answer"
        },
        {
          "from": "up3",
          "to": "up4",
          "label_hi": "पूरे 20/20",
          "label_en": "Full 20/20"
        }
      ]
    },
    "concept_md_hi": "### हल किया गया मॉडल अपठित गद्यांश (10 अंक)\n> **गद्यांश:** *पुस्तकालय ज्ञान का सबसे पावन मंदिर है। प्राचीन काल में बिहार के नालंदा और विक्रमशिला के विशाल पुस्तकालयों ने संपूर्ण विश्व को ज्ञान का प्रकाश दिया। आज भी जो विद्यार्थी प्रतिदिन नियमित रूप से अच्छी पुस्तकें पढ़ता है, उसकी भाषा शुद्ध होती है, विचार व्यापक बनते हैं और आत्मविश्वास बढ़ता है। सच्ची पुस्तकें मनुष्य की सबसे विश्वसनीय मित्र होती हैं जो बिना किसी स्वार्थ के सही मार्ग दिखाती हैं।*\n\n**प्रश्न एवं मॉडल उत्तर (प्रत्येक 2 अंक):**\n1. **पुस्तकालय को क्या कहा गया है?** — उत्तर: पुस्तकालय को ज्ञान का सबसे पावन मंदिर कहा गया है।\n2. **प्राचीन बिहार के किन दो पुस्तकालयों ने विश्व को प्रकाश दिया?** — उत्तर: प्राचीन बिहार के नालंदा और विक्रमशिला के विशाल पुस्तकालयों ने संपूर्ण विश्व को ज्ञान का प्रकाश दिया।\n3. **नियमित स्वाध्याय से विद्यार्थी को क्या लाभ होता है?** — उत्तर: नियमित स्वाध्याय से विद्यार्थी की भाषा शुद्ध होती है, विचार व्यापक बनते हैं और आत्मविश्वास बढ़ता है।\n4. **मनुष्य की सबसे विश्वसनीय मित्र कौन होती हैं?** — उत्तर: सच्ची पुस्तकें मनुष्य की सबसे विश्वसनीय मित्र होती हैं।\n5. **इस गद्यांश का उपयुक्त शीर्षक लिखें।** — उत्तर: उपयुक्त शीर्षक — **\"पुस्तकालय एवं स्वाध्याय का महत्व\"**।",
    "concept_md_en": "### Worked Model Unseen Passage (10 Marks)\nRead the Bihar-rooted passage on libraries (Nalanda & Vikramshila) above and note how each of the 5 answers is written in one crisp, complete sentence — ending with a sharp 4-word title (*\"पुस्तकालय एवं स्वाध्याय का महत्व\"*).",
    "exam_tip_hi": "शीर्षक कभी पूरा वाक्य (जैसे \"पुस्तकालय बहुत अच्छा होता है\") न लिखें! शीर्षक हमेशा **2 से 4 शब्दों का संक्षिप्त नाम** (जैसे: *पुस्तकालय का महत्व*) होना चाहिए।",
    "exam_tip_en": "Never write a full sentence as a title! Keep titles compact (**2–4 words**).",
    "glossary_terms": [
      {
        "term_hi": "स्वाध्याय",
        "term_en": "Self-Study / Reading Habit",
        "pronunciation_hi": "स्वा-ध्-याय",
        "definition_hi": "स्वयं प्रेरणा से नियमित रूप से श्रेष्ठ पुस्तकों का अध्ययन करना।",
        "definition_en": "Self-motivated regular study of good books."
      },
      {
        "term_hi": "शीर्षक",
        "term_en": "Suitable Title",
        "pronunciation_hi": "शीर-षक",
        "definition_hi": "किसी गद्यांश के केंद्रीय विषय को प्रकट करने वाला संक्षिप्त नाम।",
        "definition_en": "Concise heading capturing the central theme of a passage."
      }
    ],
    "quick_check": {
      "q_hi": "अपठित गद्यांश का आदर्श शीर्षक कितने शब्दों का होना चाहिए?",
      "q_en": "How long should an ideal title for an unseen passage be?",
      "answer_hi": "लगभग **2 से 4 शब्दों** का संक्षिप्त, सार्थक और विषय-केंद्रित शीर्षक।",
      "answer_en": "Concise and focused — ideally **2 to 4 words**."
    }
  },
  {
    "id": "hin9-12-sec3",
    "order": 3,
    "heading_hi": "3. पत्र-लेखन (औपचारिक आवेदन पत्र + अनौपचारिक पत्र) एवं संवाद-लेखन (5 अंक)",
    "heading_en": "3. Letter Writing (Formal Application + Personal Letter) & Dialogue Writing (5 Marks)",
    "analogy_hi": "पत्र-लेखन में परीक्षक सबसे पहले **सही ढाँचा (Format)** देखते हैं — बाईं ओर *सेवा में*, बीच में स्पष्ट *विषय*, विनम्र *महोदय* और नीचे *आपका आज्ञाकारी शिष्य*। केवल शुद्ध ढाँचा बना देने से ही 2 अंक तुरंत पक्के हो जाते हैं!",
    "analogy_en": "Examiners scan the **exact layout** first — left-aligned addressee, crisp Subject line, polite salutation, neat body, and proper sign-off. A spotless format secures marks on sight!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "BSEB औपचारिक आवेदन पत्र का 5/5 अंक दिलाने वाला मानक प्रारूप",
      "title_en": "5/5 Standard BSEB Formal Application Format",
      "caption_hi": "प्रत्येक भाग बाईं मार्जिन से स्वच्छ और स्पष्ट लिखें (प्रधानाध्यापक को आवेदन पत्र)",
      "caption_en": "Align each structural component cleanly along the left margin",
      "viewBox": "0 0 640 260",
      "elements": [
        {
          "kind": "rect",
          "x": 30,
          "y": 14,
          "width": 580,
          "height": 232,
          "rx": 10,
          "fill": "#FFFFFF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 46,
          "y": 26,
          "width": 320,
          "height": 42,
          "rx": 6,
          "fill": "#EFF6FF",
          "stroke": "#1D4ED8",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 56,
          "y": 44,
          "text_hi": "1. प्रेषिती: सेवा में, श्रीमान् प्रधानाध्यापक महोदय,",
          "text_en": "1. Addressee: To, The Headmaster,",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 56,
          "y": 61,
          "text_hi": "   उच्च माध्यमिक विद्यालय, (विद्यालय का नाम व जिला)",
          "text_en": "   High School Name & District",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "rect",
          "x": 46,
          "y": 76,
          "width": 548,
          "height": 28,
          "rx": 6,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 56,
          "y": 95,
          "text_hi": "2. विषय: (एक पंक्ति में स्पष्ट उद्देश्य — जैसे: विद्यालय शुल्क माफी / तीन दिन के अवकाश हेतु)",
          "text_en": "2. Subject: Crisp one-line purpose (e.g., Fee concession / 3-day leave)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 46,
          "y": 112,
          "width": 548,
          "height": 74,
          "rx": 6,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 56,
          "y": 132,
          "text_hi": "3. संबोधन व मुख्य भाग: महाशय, सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 9 का छात्र हूँ...",
          "text_en": "3. Salutation & Body: Respected Sir, I humbly submit that I am a Class 9 student...",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 56,
          "y": 154,
          "text_hi": "   (स्पष्ट कारण, तिथि व विनम्र अनुरोध — \"अतः श्रीमान् से प्रार्थना है कि...\")",
          "text_en": "   (Clear reason, exact dates & polite closing request)",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "start"
        },
        {
          "kind": "label",
          "x": 56,
          "y": 174,
          "text_hi": "   सधन्यवाद!",
          "text_en": "   Thanking you!",
          "fill": "#047857",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 46,
          "y": 194,
          "width": 220,
          "height": 40,
          "rx": 6,
          "fill": "#F1F5F9",
          "stroke": "#475569",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 56,
          "y": 218,
          "text_hi": "4. दिनांक: __/__/2026",
          "text_en": "4. Date: DD/MM/2026",
          "fill": "#0F172A",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 344,
          "y": 194,
          "width": 250,
          "height": 40,
          "rx": 6,
          "fill": "#F5F3FF",
          "stroke": "#6D28D9",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 356,
          "y": 212,
          "text_hi": "5. आपका आज्ञाकारी शिष्य/शिष्या",
          "text_en": "5. Yours obediently,",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "label",
          "x": 356,
          "y": 228,
          "text_hi": "   नाम (क ख ग), कक्षा-9, क्रमांक",
          "text_en": "   Name (A B C), Class 9, Roll No.",
          "fill": "#334155",
          "fontSize": 11,
          "anchor": "start"
        }
      ]
    },
    "concept_md_hi": "### मॉडल 1: अनौपचारिक पत्र (पिताजी को वार्षिक परीक्षा की तैयारी बताते हुए)\n- **दाईं ओर ऊपर:** परीक्षा भवन (या छात्रावास, पटना) व **दिनांक**।\n- **संबोधन व अभिवादन:** पूज्य पिताजी, सादर चरण-स्पर्श!\n- **मुख्य भाग:** मैं यहाँ सकुशल हूँ और आशा करता हूँ कि घर पर सभी स्वस्थ होंगे। मेरी कक्षा 9 की वार्षिक परीक्षा अगले माह से प्रारंभ होने वाली है। मैंने गोधूलि भाग-1, वर्णिका भाग-1 और व्याकरण का संपूर्ण अभ्यास पूरा कर लिया है और प्रतिदिन समय-सारिणी बनाकर लिखने का अभ्यास कर रहा हूँ। माताजी को प्रणाम और छोटे भाई को स्नेह!\n- **समापन:** आपका आज्ञाकारी पुत्र, (क ख ग)।\n\n### मॉडल 2: संवाद-लेखन (5 अंक का वैकल्पिक प्रश्न)\n- **नियम:** (1) दो पात्रों के बीच **8 से 10 छोटे, स्वाभाविक संवाद** लिखें; (2) विराम-चिह्नों (`?`, `!`, `।`) का सही प्रयोग करें; (3) संवाद का अंत सकारात्मक संदेश के साथ करें (जैसे: *परीक्षा की तैयारी पर दो मित्रों का संवाद* या *वृक्षारोपण पर शिक्षक-छात्र संवाद*)।",
    "concept_md_en": "### Informal Letter & Dialogue Writing Rules (5 Marks)\n- **Personal Letter:** Place (*परीक्षा भवन*) & date at top right -> warm greeting (*पूज्य पिताजी, सादर चरण-स्पर्श*) -> 2 crisp paragraphs -> warm closing (*आपका आज्ञाकारी पुत्र*).\n- **Dialogue Writing:** Write 8–10 natural, concise turns between two speakers with accurate punctuation and a constructive closing message.",
    "exam_tip_hi": "परीक्षा में पत्र लिखते समय अपना वास्तविक नाम या मोबाइल नंबर कभी न लिखें — हमेशा नाम के स्थान पर **\"क ख ग\"** और पता के स्थान पर **\"परीक्षा भवन\"** लिखें!",
    "exam_tip_en": "Never write your real name or phone number in board letters — use **\"क ख ग\"** and **\"परीक्षा भवन.\"**",
    "glossary_terms": [
      {
        "term_hi": "औपचारिक पत्र",
        "term_en": "Formal Letter / Application",
        "pronunciation_hi": "औ-प-चा-रिक प-त्र",
        "definition_hi": "प्रधानाध्यापक, संपादक या अधिकारी को लिखा जाने वाला नियमबद्ध पत्र जिसमें \"विषय\" अनिवार्य होता है।",
        "definition_en": "Official letter to a principal or authority requiring a clear Subject line."
      },
      {
        "term_hi": "संवाद-लेखन",
        "term_en": "Dialogue Writing",
        "pronunciation_hi": "सं-वाद ले-खन",
        "definition_hi": "दो या अधिक पात्रों के बीच किसी विषय पर स्वाभाविक, सजीव और संक्षिप्त बातचीत का लेखन।",
        "definition_en": "Crafting natural, concise conversation between two or more speakers on a given topic."
      }
    ],
    "quick_check": {
      "q_hi": "औपचारिक आवेदन पत्र और अनौपचारिक निजी पत्र में सबसे बड़ा संरचनात्मक अंतर क्या है?",
      "q_en": "What is the biggest structural difference between a formal application and an informal personal letter?",
      "answer_hi": "औपचारिक आवेदन पत्र में **\"विषय\" (Subject)** लिखना अनिवार्य होता है, जबकि अनौपचारिक निजी पत्र में \"विषय\" नहीं लिखा जाता।",
      "answer_en": "A **Subject line (विषय)** is mandatory in a formal application, whereas informal letters omit it."
    }
  },
  {
    "id": "hin9-12-sec4",
    "order": 4,
    "heading_hi": "4. 10-अंकीय निबंध-लेखन मास्टर ब्लूप्रिंट (बिहार बोर्ड के 5 सर्वाधिक संभावित विषय)",
    "heading_en": "4. 10-Mark Essay Blueprints (Top 5 High-Probability BSEB Topics)",
    "analogy_hi": "10 अंकों का निबंध प्रश्नपत्र का सबसे बड़ा अकेला प्रश्न होता है! यदि आप हर निबंध में दिए गए **5 संकेत-बिंदुओं** को साफ उपशीर्षक बनाकर और एक सुंदर सूक्ति जोड़कर 250–300 शब्दों में लिखें, तो परीक्षक खुशी से 9–10 अंक देते हैं।",
    "analogy_en": "The 10-mark essay is the single biggest question on the paper! Turning all 5 guided hints into neat subheadings plus one crisp proverb across 250–300 words routinely earns 9–10/10.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 के 5 सर्वाधिक संभावित 10-अंकीय निबंध — रेडीमेड रूपरेखा",
      "title_en": "Top 5 High-Probability 10-Mark Essays — Ready-to-Use Outlines",
      "headers_hi": [
        "निबंध विषय",
        "5 अनिवार्य उपशीर्षक (संकेत-बिंदु)",
        "आकर्षक आरंभिक सूक्ति"
      ],
      "headers_en": [
        "Essay Topic",
        "5 Mandatory Subheadings",
        "Opening Quote"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. पर्यावरण संरक्षण / वृक्षारोपण",
            "भूमिका · प्रदूषण के कारण · वृक्षों का महत्व · संरक्षण के उपाय · उपसंहार",
            "\"वृक्ष लगाएँ, जीवन बचाएँ — प्रकृति सुरक्षित तो भविष्य सुरक्षित।\""
          ],
          "cells_en": [
            "1. Environment / Tree Plantation",
            "Intro · Pollution · Value of trees · Solutions · Conclusion",
            "\"Plant trees, protect life — safe nature means safe future.\""
          ]
        },
        {
          "cells_hi": [
            "2. विद्यार्थी जीवन और अनुशासन",
            "भूमिका · अनुशासन का अर्थ · विद्यार्थी जीवन में महत्व · अनुशासनहीनता की हानि · उपसंहार",
            "\"अनुशासन ही सफलता की पहली और सबसे मजबूत सीढ़ी है।\""
          ],
          "cells_en": [
            "2. Student Life & Discipline",
            "Intro · Meaning · Role in student life · Cost of indiscipline · End",
            "\"Discipline is the first and strongest ladder to success.\""
          ]
        },
        {
          "cells_hi": [
            "3. बिहार का महापर्व छठ",
            "भूमिका · लोक-आस्था व सूर्य-उपासना · चार दिवसीय अनुष्ठान · स्वच्छता-समता संदेश · उपसंहार",
            "\"छठ केवल पर्व नहीं, प्रकृति, स्वच्छता और लोक-एकता का महाउत्सव है।\""
          ],
          "cells_en": [
            "3. Chhath Mahaparva of Bihar",
            "Intro · Sun worship · Four-day rituals · Cleanliness & equality · End",
            "\"Chhath is a grand celebration of nature, purity, and unity.\""
          ]
        },
        {
          "cells_hi": [
            "4. विज्ञान : वरदान या अभिशाप",
            "भूमिका · दैनिक जीवन में वरदान · शिक्षा-चिकित्सा क्रांति · दुरुपयोग के खतरे · उपसंहार",
            "\"विज्ञान अच्छा सेवक है, किंतु विवेकहीन प्रयोग इसे बुरा स्वामी बना देता है।\""
          ],
          "cells_en": [
            "4. Science: Boon or Bane",
            "Intro · Daily blessings · Health/Edu leap · Risks of misuse · End",
            "\"Science is a great servant, but a dangerous master without wisdom.\""
          ]
        },
        {
          "cells_hi": [
            "5. दहेज प्रथा : एक सामाजिक अभिशाप",
            "भूमिका · दहेज का स्वरूप · समाज व नारी पर दुष्प्रभाव · उन्मूलन के उपाय · उपसंहार",
            "\"कहानी का प्लॉट की भगजोगनी आज भी हमें दहेज-मुक्त समाज बनाने की पुकार लगाती है।\""
          ],
          "cells_en": [
            "5. Dowry: A Social Curse",
            "Intro · Nature · Harm to women/society · Remedies · End",
            "\"Bhagjogani’s tragedy still calls us to build a dowry-free Bihar.\""
          ]
        }
      ]
    },
    "concept_md_hi": "### निबंध में 10/10 अंक लाने के 4 परीक्षक-रहस्य\n1. **हर संकेत-बिंदु को रेखांकित (Underline) करें:** इससे परीक्षक को तुरंत दिखता है कि आपने सभी आवश्यक पहलुओं को क्रमबद्ध लिखा है।\n2. **पाठ्यपुस्तक से स्मार्ट जुड़ाव:** दहेज पर निबंध में *कहानी का प्लॉट* (भगजोगनी), पर्यावरण पर *पधारो म्हारे देश* (अनुपम मिश्र), और बिहार की संस्कृति पर *नालंदा* व *मधुबनी चित्रकला* का एक वाक्य में उल्लेख करें — आपकी कॉपी हजारों छात्रों से अलग चमकेगी!\n3. **शब्द-सीमा:** 250–300 शब्द (लगभग 2 से 2.5 पृष्ठ साफ लिखावट में)।\n4. **शुद्ध वर्तनी व विराम-चिह्न:** छोटे, स्पष्ट वाक्य लिखें ताकि मात्रा की गलतियाँ न हों।",
    "concept_md_en": "### Four Examiner Secrets for 10/10 Essays\n1. **Underline Every Heading:** Makes structured coverage instantly scannable.\n2. **Smart Textbook Cross-Links:** Cite *Nalanda*, *Anupam Mishra*, *Madhubani*, or *Bhagjogani* where relevant — it sets your script apart!\n3. **Word Target:** 250–300 words (~2 to 2.5 clean pages).\n4. **Crisp Short Sentences:** Prevent spelling and agreement mistakes.",
    "exam_tip_hi": "निबंध में कभी भी संकेत-बिंदु को छोड़े नहीं — बिहार बोर्ड में प्रत्येक संकेत-बिंदु पर लगभग **2 अंक** निर्धारित होते हैं (5 बिंदु × 2 = 10 अंक)!",
    "exam_tip_en": "Never skip any guided subheading — each of the 5 hints carries roughly **2 marks** (5 × 2 = 10)!",
    "glossary_terms": [
      {
        "term_hi": "सूक्ति",
        "term_en": "Aphorism / Crisp Quotation",
        "pronunciation_hi": "सूक्-ति",
        "definition_hi": "सुंदर, सारगर्भित और प्रेरक कथन जो निबंध की प्रस्तावना या उपसंहार को प्रभावशाली बनाता है।",
        "definition_en": "Memorable, concise maxim that elevates an essay’s opening or closing."
      },
      {
        "term_hi": "पुनरीक्षण",
        "term_en": "Final Proofreading / Revision",
        "pronunciation_hi": "पु-न-रीक-षण",
        "definition_hi": "परीक्षा समाप्त होने से 15 मिनट पहले उत्तर-पुस्तिका की वर्तनी, प्रश्न-संख्या व छूटे उत्तरों की जाँच।",
        "definition_en": "Final 15-minute check of spelling, question numbers, and completeness before submission."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार बोर्ड कक्षा 9 हिन्दी वार्षिक परीक्षा में निबंध की मानक शब्द-सीमा कितनी होती है?",
      "q_en": "What is the standard target word limit for the 10-mark essay in BSEB Class 9 Hindi?",
      "answer_hi": "लगभग **250 से 300 शब्द** (दिए गए 5 संकेत-बिंदुओं के अंतर्गत)।",
      "answer_en": "Approximately **250 to 300 words** across the 5 guided headings."
    }
  },
  {
    "id": "hin9-12-sec5-exercises",
    "order": 5,
    "heading_hi": "5. संपूर्ण रचना अभ्यास कार्यशाला — मॉडल आवेदन पत्र, संवाद व निबंध समाधान",
    "heading_en": "5. Complete Composition Workshop — Worked Formal Letter, Dialogue & Essay Models",
    "analogy_hi": "नीचे दिए गए तीनों संपूर्ण मॉडल (आवेदन पत्र, संवाद और निबंध-संरचना) को एक बार कॉपी में लिखकर अभ्यास कर लें — आपकी पूरी रचना-तैयारी 100% पक्की हो जाएगी!",
    "analogy_en": "Practice copying these three model templates (Formal Application, Dialogue, Essay blueprint) once in your notebook to lock in full marks!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "रचना खण्ड (प्र.1 से प्र.6) — उत्तर-पुस्तिका प्रस्तुति चेकलिस्ट",
      "title_en": "Subjective Section (Q1 to Q6) — Answer-Script Presentation Checklist",
      "headers_hi": [
        "प्रश्न संख्या व विषय",
        "अंक",
        "टॉपर प्रस्तुति मानदंड"
      ],
      "headers_en": [
        "Question & Section",
        "Marks",
        "Topper Presentation Standard"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्र.1 व 2: दो अपठित गद्यांश",
            "20",
            "प्रत्येक उत्तर 1–2 पूर्ण वाक्य में; अंतिम प्रश्न में 2–4 शब्द का सटीक शीर्षक।"
          ],
          "cells_en": [
            "Q1 & Q2: Two Unseen Passages",
            "20",
            "1–2 complete sentences per answer; crisp 2–4 word title."
          ]
        },
        {
          "cells_hi": [
            "प्र.3: निबंध (250–300 शब्द)",
            "10",
            "आरंभिक सूक्ति + 5 रेखांकित उपशीर्षक + स्वच्छ अनुच्छेद + सकारात्मक उपसंहार।"
          ],
          "cells_en": [
            "Q3: Essay (250–300 words)",
            "10",
            "Opening quote + 5 underlined headings + positive conclusion."
          ]
        },
        {
          "cells_hi": [
            "प्र.4: पत्र अथवा संवाद",
            "5",
            "पत्र में एक पृष्ठ पर पूर्ण प्रारूप (सेवा में, विषय, महाशय, दिनांक, क ख ग) या 8–10 सजीव संवाद।"
          ],
          "cells_en": [
            "Q4: Letter OR Dialogue",
            "5",
            "Single-page clean letter layout OR 8–10 lively dialogue turns."
          ]
        },
        {
          "cells_hi": [
            "प्र.5: 5 लघु उत्तरीय प्रश्न",
            "10",
            "प्रत्येक उत्तर 25–35 शब्दों में 2 स्पष्ट बिंदुओं व लेखक/पाठ के नाम सहित।"
          ],
          "cells_en": [
            "Q5: 5 Short Textbook Qs",
            "10",
            "25–35 words each with 2 crisp points plus chapter/author name."
          ]
        },
        {
          "cells_hi": [
            "प्र.6: 1 दीर्घ / सप्रसंग व्याख्या",
            "5",
            "100–130 शब्दों में संदर्भ-प्रसंग-व्याख्या या 4 उपशीर्षकों में व्यवस्थित उत्तर।"
          ],
          "cells_en": [
            "Q6: 1 Long / Explanation",
            "5",
            "100–130 words structured across Reference-Context-Explanation or 4 headings."
          ]
        }
      ]
    },
    "concept_md_hi": "### पूर्ण हल मॉडल आवेदन पत्र (5/5 अंक)\n**प्रश्न:** *अपने विद्यालय के प्रधानाध्यापक को शुल्क-माफी (छात्रवृत्ति/निर्धन छात्र कोष सहायता) हेतु एक आवेदन पत्र लिखें।*\n\n**मॉडल उत्तर:**\nसेवा में,\nश्रीमान् प्रधानाध्यापक महोदय,\nराजकीय उच्च माध्यमिक विद्यालय, (जिला का नाम)।\n\n**विषय:** विद्यालय शुल्क माफी हेतु आवेदन पत्र।\n\nमहाशय,\nसविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 9 का एक नियमित एवं अनुशासित छात्र हूँ। मेरे पिताजी एक साधारण किसान हैं तथा परिवार की आर्थिक स्थिति अत्यंत कमजोर होने के कारण वे मेरा विद्यालय शुल्क जमा करने में असमर्थ हैं। मैंने पिछली कक्षा में प्रथम श्रेणी से उच्च अंक प्राप्त किए हैं और मन लगाकर अध्ययन करना चाहता हूँ।\n\nअतः श्रीमान् से नम्र प्रार्थना है कि मेरी पारिवारिक स्थिति पर सहानुभूतिपूर्वक विचार करते हुए मेरा मासिक विद्यालय शुल्क माफ करने की कृपा करें। इसके लिए मैं सदैव आपका आभारी रहूँगा।\n\nसधन्यवाद!\nदिनांक: 15 फरवरी 2026\nआपका आज्ञाकारी शिष्य,\nक ख ग (कक्षा-9, क्रमांक-12)",
    "concept_md_en": "### Full Model Formal Application (5/5 Marks)\nStudy the complete fee-concession application above: notice the clean left-aligned addressee, one-line bold Subject, respectful salutation, concise 2-paragraph justification, date, and anonymous sign-off (*क ख ग*).",
    "exam_tip_hi": "आवेदन पत्र हमेशा **नए पृष्ठ से शुरू कर एक ही पृष्ठ में समाप्त** करें — दो पन्नों पर बिखरा पत्र परीक्षक पर कम प्रभाव डालता है।",
    "exam_tip_en": "Always start a formal letter on a **fresh page and finish it cleanly on that same page**.",
    "glossary_terms": [
      {
        "term_hi": "आवेदन पत्र",
        "term_en": "Formal Application",
        "pronunciation_hi": "आ-वे-दन प-त्र",
        "definition_hi": "अवकाश, शुल्क-माफी, स्थानांतरण प्रमाणपत्र आदि हेतु प्रधानाध्यापक या अधिकारी को लिखा अनुरोध पत्र।",
        "definition_en": "Formal request letter for leave, fee waiver, or certificate."
      },
      {
        "term_hi": "प्रस्तुतीकरण",
        "term_en": "Answer-Script Presentation",
        "pronunciation_hi": "प्रस्-तु-ती-क-रण",
        "definition_hi": "स्वच्छ हस्तलेख, सही हाशिया, स्पष्ट उपशीर्षक और सटीक प्रश्न-संख्या द्वारा उत्तर सजाने की कला।",
        "definition_en": "Art of neat handwriting, clean margins, clear headings, and exact numbering."
      }
    ],
    "quick_check": {
      "q_hi": "आवेदन पत्र में प्रधानाध्यापक के लिए उपयुक्त संबोधन और समापन शब्द क्या होते हैं?",
      "q_en": "What are the appropriate salutation and sign-off in a formal application to a Principal?",
      "answer_hi": "संबोधन: **महाशय / महोदय** · समापन: **आपका आज्ञाकारी शिष्य / आपकी आज्ञाकारी शिष्या**।",
      "answer_en": "Salutation: **महाशय / महोदय** · Sign-off: **आपका आज्ञाकारी शिष्य / शिष्या**."
    }
  },
  {
    "id": "hin9-12-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा अंतिम मॉक प्रश्न बैंक एवं 95+ चेकलिस्ट",
    "heading_en": "6. BSEB Class 9 Final Mock Question Bank & 95+ Topper Checklist",
    "analogy_hi": "अंतिम परीक्षा से पहले यह प्रश्न बैंक और 95+ चेकलिस्ट आपकी पूरी तैयारी (गोधूलि + वर्णिका + व्याकरण + रचना) पर अंतिम मुहर लगा देगी!",
    "analogy_en": "This final mock bank and 95+ checklist puts the finishing seal on your complete Class 9 Hindi mastery!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB कक्षा 9 हिन्दी वार्षिक परीक्षा — अंतिम मॉडल प्रश्न बैंक (रचना व रणनीति)",
      "title_en": "BSEB Class 9 Hindi Annual Exam — Final Mock Question Bank",
      "headers_hi": [
        "खण्ड",
        "संभावित वार्षिक परीक्षा प्रश्न",
        "सटीक टॉपर रणनीति"
      ],
      "headers_en": [
        "Section",
        "Likely Annual Exam Prompt",
        "Topper Execution Strategy"
      ],
      "rows": [
        {
          "cells_hi": [
            "OMR (50M)",
            "गोधूलि (24 पाठ) + वर्णिका (7 पाठ) + व्याकरण से 100 MCQ",
            "पहले व्याकरण व लेखक-विधा के 50 सबसे पक्के प्रश्न चुनकर साफ गोले भरें।"
          ],
          "cells_en": [
            "OMR (50M)",
            "100 MCQs across Godhuli, Varnika & Grammar",
            "Select your 50 surest grammar + author/genre items first."
          ]
        },
        {
          "cells_hi": [
            "गद्यांश (20M)",
            "पुस्तकालय / जल-संरक्षण / बिहार गौरव / समय का महत्व",
            "पहले प्रश्न पढ़ें -> 1–2 पूर्ण वाक्य में उत्तर -> 2–4 शब्द का शीर्षक।"
          ],
          "cells_en": [
            "Passages (20M)",
            "Library / Water conservation / Time value",
            "Read Qs first -> crisp complete sentences -> 2–4 word title."
          ]
        },
        {
          "cells_hi": [
            "निबंध (10M)",
            "पर्यावरण संरक्षण / छठ पर्व / अनुशासन / दहेज प्रथा / विज्ञान",
            "सूक्ति + 5 रेखांकित उपशीर्षक + गोधूलि/वर्णिका का 1 संदर्भ + 250–300 शब्द।"
          ],
          "cells_en": [
            "Essay (10M)",
            "Environment / Chhath / Discipline / Dowry / Science",
            "Quote + 5 underlined headings + 1 textbook cross-link + 250–300 words."
          ]
        },
        {
          "cells_hi": [
            "पत्र/संवाद (5M)",
            "शुल्क-माफी या अवकाश आवेदन पत्र / परीक्षा तैयारी पर संवाद",
            "एक पृष्ठ पर पूर्ण औपचारिक प्रारूप या 8–10 स्वाभाविक संवाद।"
          ],
          "cells_en": [
            "Letter/Dialogue (5M)",
            "Fee waiver or leave app / Exam prep dialogue",
            "Clean single-page layout or 8–10 natural turns."
          ]
        },
        {
          "cells_hi": [
            "लघु व दीर्घ (15M)",
            "5 लघु (10M) + 1 दीर्घ या सप्रसंग व्याख्या (5M)",
            "लेखक का नाम, पाठ का शीर्षक और बिंदुवार उत्तर (2M=2 बिंदु, 5M=4 बिंदु)।"
          ],
          "cells_en": [
            "Short & Long (15M)",
            "5 Short (10M) + 1 Long/Explanation (5M)",
            "Cite author & title; write bullet points (2M=2 pts, 5M=4 pts)."
          ]
        }
      ]
    },
    "concept_md_hi": "### वार्षिक परीक्षा में 95+ अंक लाने की 5-सूत्रीय अंतिम चेकलिस्ट\n1. **सभी 24 गोधूलि पाठों (12 गद्य + 12 काव्य) और 7 वर्णिका अध्यायों** के लेखक, विधा और मुख्य पात्र पक्के याद रखें।\n2. **OMR में ठीक 50 गोले** भरें — न 49, न 51!\n3. **दोनों अपठित गद्यांशों** में एक भी प्रश्न न छोड़ें — यह सबसे आसान 20/20 अंक हैं।\n4. **निबंध व पत्र** में साफ हाशिया, रेखांकित उपशीर्षक और शुद्ध वर्तनी (*कवयित्री, उज्ज्वल, आशीर्वाद, प्रधानाध्यापक*) रखें।\n5. **अंतिम 15 मिनट** केवल पुनरीक्षण के लिए बचाकर रखें — यही आपको कक्षा 9 के साथ-साथ आने वाली कक्षा 10 मैट्रिक बोर्ड परीक्षा का भी विजेता बनाएगा!",
    "concept_md_en": "### Five-Point Final Checklist for 95+ Marks\n1. Master all 24 Godhuli authors/poets + all 7 Varnika chapters.\n2. Fill **exact 50 OMR bubbles** cleanly.\n3. Score full 20/20 on both unseen passages.\n4. Maintain spotless single-page letter layout and 5-heading essay structure.\n5. Reserve the final **15 minutes** for proofreading — building winning habits for Class 10 Matric Boards too!",
    "exam_tip_hi": "कक्षा 9 का यह संपूर्ण रचना व व्याकरण पैटर्न **कक्षा 10 मैट्रिक बोर्ड परीक्षा** में भी ठीक इसी रूप में 100 अंकों का आता है — आज की यह मेहनत दो वर्षों का भविष्य संवारेगी!",
    "exam_tip_en": "This exact Class 9 composition & grammar blueprint carries directly into the **Class 10 Matric Board Exam** — mastering it today pays double!",
    "glossary_terms": [
      {
        "term_hi": "समय-प्रबंधन",
        "term_en": "Exam Time Management",
        "pronunciation_hi": "स-मय प्र-बं-धन",
        "definition_hi": "3 घंटे (180 मिनट) को हर खण्ड के अंकों के अनुपात में बाँटकर पूरा प्रश्नपत्र हल करने की कला।",
        "definition_en": "Allocating 180 exam minutes proportionally across sections to complete every answer cleanly."
      },
      {
        "term_hi": "हाशिया (मार्जिन)",
        "term_en": "Page Margin",
        "pronunciation_hi": "हा-शि-या",
        "definition_hi": "उत्तर-पुस्तिका के बाईं ओर छोड़ा गया स्वच्छ स्थान जहाँ केवल प्रश्न-संख्या लिखी जाती है।",
        "definition_en": "Clean left-hand margin reserved strictly for question numbers."
      }
    ],
    "quick_check": {
      "q_hi": "यदि कोई छात्र OMR शीट में 100 में से 60 प्रश्नों के गोले भर दे, तो परीक्षक मशीन कितने प्रश्नों का मूल्यांकन करेगी?",
      "q_en": "If a student darkens 60 bubbles out of 100 on the BSEB OMR sheet, how many will be evaluated?",
      "answer_hi": "केवल **प्रारंभ से प्रथम 50 उत्तरों** का ही मूल्यांकन होगा (शेष 10 नहीं जाँचे जाएँगे)।",
      "answer_en": "Only the **first 50 darkened responses** from the start are evaluated."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "100-अंकीय ढाँचा",
      "fact_hi": "खण्ड अ (OMR) = 50 अंक (100 में 50) + खण्ड ब (विषयनिष्ठ) = 50 अंक (गद्यांश 20 + निबंध 10 + पत्र/संवाद 5 + लघु 10 + दीर्घ 5)।",
      "fact_en": "Section A (OMR) = 50M + Section B = 50M (Passages 20 + Essay 10 + Letter 5 + Short 10 + Long 5)."
    },
    {
      "tag": "अपठित गद्यांश",
      "fact_hi": "2 गद्यांश × 10 अंक = 20 अंक · पहले प्रश्न पढ़ें -> पूर्ण वाक्य में उत्तर -> 2–4 शब्द का सटीक शीर्षक।",
      "fact_en": "2 Passages × 10M = 20M · Read questions first -> concise full sentences -> 2–4 word title."
    },
    {
      "tag": "पत्र व संवाद",
      "fact_hi": "औपचारिक पत्र में \"विषय\" अनिवार्य · एक पृष्ठ पर पूर्ण प्रारूप · नाम = \"क ख ग\" व पता = \"परीक्षा भवन\"।",
      "fact_en": "Formal letter requires Subject line · Single-page layout · Use \"क ख ग\" and \"परीक्षा भवन.\""
    },
    {
      "tag": "निबंध व समय",
      "fact_hi": "निबंध: 250–300 शब्द (5 रेखांकित संकेत-बिंदु) · 3 घंटे: OMR 50 मि. + विषयनिष्ठ 115 मि. + पुनरीक्षण 15 मि.।",
      "fact_en": "Essay: 250–300 words (5 underlined headings) · 180 mins: 50m OMR + 115m Subjective + 15m review."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "पत्र या निबंध में अपना वास्तविक नाम, विद्यालय का पता या फोन नंबर लिख देना।",
      "mistake_en": "Writing personal name or phone number in board letters.",
      "fix_hi": "परीक्षा की गोपनीयता हेतु सदैव **\"क ख ग\"** और **\"परीक्षा भवन\"** का प्रयोग करें।",
      "fix_en": "Always write **\"क ख ग\"** and **\"परीक्षा भवन\"** to respect exam anonymity."
    },
    {
      "mistake_hi": "अपठित गद्यांश के शीर्षक के रूप में तीन पंक्तियों का लंबा वाक्य लिख देना।",
      "mistake_en": "Writing a long multi-line sentence as a passage title.",
      "fix_hi": "शीर्षक सदैव **2 से 4 शब्दों** का संक्षिप्त, सार्थक और विषय-केंद्रित होना चाहिए।",
      "fix_en": "Keep passage titles short and sharp (**2 to 4 words**)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "संकेत-बिंदु आधारित निबंध (पर्यावरण, छठ, अनुशासन, दहेज, विज्ञान)",
      "topic_en": "Guided 10-mark essay on high-yield social/cultural topics",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 10
    },
    {
      "topic_hi": "प्रधानाध्यापक को शुल्क-माफी / अवकाश आवेदन पत्र एवं अपठित गद्यांश",
      "topic_en": "Principal application letter & unseen passage comprehension",
      "years": [
        "2020",
        "2022",
        "2024"
      ],
      "expected_marks": 25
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
  'bseb-9-mil-hi-ch12',
  3,
  'छात्र 100-अंकीय BSEB कक्षा 9 वार्षिक प्रश्नपत्र के प्रत्येक खण्ड के अंक-विभाजन को समझेंगे तथा अपठित गद्यांश, औपचारिक/अनौपचारिक पत्र, संवाद और 10-अंकीय निबंध में 95+ स्तर का लेखन कर सकेंगे।',
  'Students will master the 100-mark BSEB Class 9 blueprint and produce 95+ quality unseen-passage answers, formal/informal letters, dialogues, and 10-mark essays.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "100-अंकीय वार्षिक ब्लूप्रिंट व अपठित गद्यांश (20 अंक) अभ्यास",
    "phase_en": "100-Mark Blueprint & Unseen Passage Live Drill (20M)",
    "teacher_action_hi": "ब्लैकबोर्ड पर 50 OMR + 50 विषयनिष्ठ (20+10+5+10+5) का अंक-चार्ट बनाएँ। पुस्तकालय वाला मॉडल गद्यांश पढ़कर 4-चरणीय विधि से 5 उत्तर और 3-शब्द का शीर्षक हल कराएँ।",
    "teacher_action_en": "Draw the 100-mark breakdown on the board and solve a full unseen passage using the 4-step method.",
    "student_check_hi": "छात्रों से गद्यांश का शीर्षक लिखवाकर जाँचें कि वह 2–4 शब्दों में है या नहीं।",
    "student_check_en": "Check student-proposed titles to verify they stay concise (2–4 words)."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "औपचारिक आवेदन पत्र, अनौपचारिक पत्र व संवाद-लेखन कार्यशाला (5 अंक)",
    "phase_en": "Formal/Informal Letter & Dialogue Workshop (5M)",
    "teacher_action_hi": "ब्लैकबोर्ड पर एक पूरे बॉक्स में प्रधानाध्यापक को शुल्क-माफी आवेदन पत्र का मानक प्रारूप लिखें। विषय, दिनांक और \"क ख ग\" का स्थान रेखांकित करें।",
    "teacher_action_en": "Model a complete single-page formal application inside a bordered box on the board, highlighting Subject, Date, and anonymous sign-off.",
    "student_check_hi": "सभी छात्रों से तीन दिन के अवकाश हेतु आवेदन पत्र कॉपी के एक पृष्ठ पर लिखवाकर जाँचें।",
    "student_check_en": "Verify every student’s single-page leave application in their notebook."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "10-अंकीय निबंध लेखन एवं 3-घंटे समय-प्रबंधन रणनीति",
    "phase_en": "10-Mark Essay Blueprint & 3-Hour Exam Time Strategy",
    "teacher_action_hi": "5 प्रमुख निबंध विषयों की संकेत-बिंदु रूपरेखा और 180 मिनट का समय-वितरण (50+115+15) समझाकर अंतिम मॉक अभ्यास कराएँ।",
    "teacher_action_en": "Walk through the 5 high-probability essay outlines and the 180-minute exam pacing strategy.",
    "student_check_hi": "तीन छात्रों से 180 मिनट की समय-योजना और OMR के 50-प्रश्न नियम पूछें।",
    "student_check_en": "Cold-call three students to recite the 180-minute pacing plan and exact-50 OMR rule."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — 100-अंकीय वार्षिक परीक्षा ब्लूप्रिंट",
    "heading_en": "Blackboard Master Box — 100-Mark Annual Exam Blueprint",
    "points_hi": [
      "कुल 100 अंक = 50 OMR (100 में ठीक 50) + 50 विषयनिष्ठ (गद्यांश 20 + निबंध 10 + पत्र 5 + लघु 10 + दीर्घ 5)",
      "गद्यांश ट्रिक: पहले प्रश्न -> पूर्ण वाक्य उत्तर -> 2–4 शब्द शीर्षक (20/20 अंक)",
      "आवेदन पत्र (एक पृष्ठ): सेवा में -> प्रधानाध्यापक -> विषय -> महाशय -> अनुरोध -> दिनांक -> क ख ग",
      "निबंध (10 अंक): 250–300 शब्द · सूक्ति + 5 रेखांकित संकेत-बिंदु · समय: 50m OMR + 115m लेखन + 15m जाँच"
    ],
    "points_en": [
      "100 Marks = 50 OMR (exact 50 of 100) + 50 Subjective (20+10+5+10+5)",
      "Passage trick: Read Qs first -> crisp complete sentences -> 2–4 word title",
      "Formal Letter (1 page): Addressee -> Subject -> Salutation -> Body -> Date -> A B C",
      "Essay (10M): 250–300 words, quote + 5 underlined headings · Time: 50m + 115m + 15m"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "2-मिनट शीर्षक व सूक्ति निर्माण चुनौती",
    "title_en": "2-Minute Title & Opening Quote Challenge",
    "materials_hi": "केवल चॉक व नोटबुक",
    "materials_en": "Chalk and notebooks",
    "steps_hi": "शिक्षक एक छोटा अनुच्छेद पढ़ें; छात्र 2 मिनट में 3 शब्दों का श्रेष्ठ शीर्षक और 1 प्रेरक सूक्ति लिखें। तीन सर्वश्रेष्ठ उत्तर ब्लैकबोर्ड पर लिखकर सराहे जाएँ।",
    "steps_en": "Teacher reads a short unseen paragraph; students craft a 3-word title and an opening quote in 2 minutes."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "100-अंकीय प्रश्नपत्र ब्लूप्रिंट और प्रधानाध्यापक को शुल्क-माफी आवेदन पत्र स्वच्छ रूप से कॉपी में लिखें।",
    "task_en": "Copy the 100-mark blueprint and the clean single-page fee-concession application."
  },
  {
    "level": "BOARD",
    "task_hi": "पिताजी को वार्षिक परीक्षा की तैयारी बताते हुए एक अनौपचारिक पत्र तथा परीक्षा तैयारी पर दो मित्रों का संवाद लिखें।",
    "task_en": "Write an informal letter to your father on annual exam prep plus a 10-line dialogue between two friends."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "25 मिनट का समय लगाकर \"पर्यावरण संरक्षण\" अथवा \"बिहार का महापर्व छठ\" पर 5 संकेत-बिंदुओं में 250–300 शब्दों का निबंध लिखें।",
    "task_en": "In a timed 25-minute drill, write a 250–300 word 5-heading essay on Environmental Protection or Chhath Mahaparva."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र OMR में 100 में से 65–70 गोले भर देते हैं कि \"जो सही होगा गिन लिया जाएगा।\"",
    "misconception_en": "Students fill 65–70 bubbles thinking the best 50 will be picked.",
    "correction_hi": "साफ बताएँ कि OMR मशीन केवल क्रम से **प्रथम 50 उत्तर** ही जाँचती है; इसलिए चुनकर ठीक 50 सबसे पक्के गोले ही भरें।",
    "correction_en": "Warn clearly that OMR evaluates only the **first 50 darkened items** in sequence — always choose and mark exactly 50."
  },
  {
    "misconception_hi": "छात्र अनौपचारिक पत्र (पिताजी/मित्र) में भी \"विषय\" लिख देते हैं।",
    "misconception_en": "Students add a Subject line inside informal personal letters.",
    "correction_hi": "\"विषय\" केवल **औपचारिक आवेदन/आधिकारिक पत्र** में लिखा जाता है, पारिवारिक या मित्र-पत्र में नहीं।",
    "correction_en": "Subject lines belong strictly in **formal letters**, never in personal letters to family or friends."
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
    '10000025-0012-4000-8000-000000000001', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', '100-अंकीय ब्लूप्रिंट फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'BSEB कक्षा 9 हिन्दी के 100-अंकीय प्रश्नपत्र का पूरा अंक-विभाजन दोहराएँ।',
    'Recall the exact 100-mark section breakdown of the BSEB Class 9 Hindi paper.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "BSEB कक्षा 9 हिन्दी (101) — खण्ड अ और खण्ड ब के सभी 6 प्रश्नों का सटीक अंक-विभाजन बताएँ।",
  "front_en": "State the exact mark breakdown of Section A and all 6 questions of Section B.",
  "back_hi": "खण्ड अ (OMR): 50 अंक (100 में से ठीक 50) · खण्ड ब (50 अंक): दो अपठित गद्यांश (20) + निबंध (10) + पत्र/संवाद (5) + 5 लघु उत्तरीय (10) + 1 दीर्घ/व्याख्या (5) = 100 अंक।",
  "back_en": "Section A (OMR): 50M (50 of 100) · Section B (50M): 2 Unseen Passages (20) + Essay (10) + Letter/Dialogue (5) + 5 Short Qs (10) + 1 Long/Explanation (5) = 100M.",
  "pronunciation_hi": "प-चास + बीस + दस + पाँच + दस + पाँच = सौ अंक",
  "mnemonic_hi": "ट्रिक: 50 OMR + (20-10-5-10-5) विषयनिष्ठ = 100/100!",
  "mnemonic_en": "Tip: 50 OMR + (20-10-5-10-5) Subjective = 100/100!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000002', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'पत्र व समय-प्रबंधन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9',
    'आवेदन पत्र के 5 अनिवार्य अंग और 3-घंटे (180 मिनट) का समय-विभाजन याद करें।',
    'Recall the 5 essential parts of a formal application and the 180-minute exam time plan.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "औपचारिक आवेदन पत्र के 5 अंग और 180 मिनट की आदर्श समय-योजना बताएँ।",
  "front_en": "List the 5 parts of a formal application and the ideal 180-minute pacing plan.",
  "back_hi": "पत्र के 5 अंग: (1) सेवा में / प्रेषिती, (2) विषय, (3) महाशय व मुख्य भाग, (4) दिनांक, (5) आपका आज्ञाकारी शिष्य (क ख ग) · समय: OMR 50 मि. + विषयनिष्ठ 115 मि. + पुनरीक्षण 15 मि.।",
  "back_en": "5 Parts: Addressee, Subject, Salutation & Body, Date, Sign-off (A B C) · Time: 50m OMR + 115m Subjective + 15m Revision.",
  "pronunciation_hi": "प-चास मि-नट + एक सौ पं-द्रह मि-नट + पं-द्रह मि-नट",
  "mnemonic_hi": "ट्रिक: अंतिम 15 मिनट हमेशा पुनरीक्षण के लिए सुरक्षित रखें!",
  "mnemonic_en": "Tip: Always protect the final 15 minutes for proofreading!"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000003', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'प्रश्नपत्र अंक-विभाजन मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9',
    'स्तंभ A के प्रश्न-प्रकार को स्तंभ B के सटीक अंकों से मिलाएँ:',
    'Match each exam component in Column A with its exact mark allocation in Column B:',
    NULL, NULL,
    'खण्ड ब (50 अंक) के सभी चार प्रमुख अंगों के सही अंक मिलाएँ।', 'Pair each major component of Section B (50 marks) with its exact weightage.',
    'दो अपठित गद्यांश = 20 अंक, संकेत-बिंदु निबंध = 10 अंक, पत्र/संवाद = 5 अंक, 5 लघु उत्तरीय प्रश्न = 10 अंक।', 'All four matches accurately reflect the BSEB Class 9 Hindi blueprint.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "परीक्षा प्रश्न-प्रकार को उनके सही अंकों से मिलाएँ",
  "instruction_en": "Match exam components with their exact marks",
  "pairs": [
    {
      "id": "h9c12-m1",
      "left_hi": "दो अपठित गद्यांश (10 + 10)",
      "left_en": "Two Unseen Passages",
      "right_hi": "20 अंक",
      "right_en": "20 Marks"
    },
    {
      "id": "h9c12-m2",
      "left_hi": "संकेत-बिंदु आधारित निबंध (250–300 शब्द)",
      "left_en": "Guided Essay (250–300 words)",
      "right_hi": "10 अंक",
      "right_en": "10 Marks"
    },
    {
      "id": "h9c12-m3",
      "left_hi": "आवेदन पत्र / निजी पत्र अथवा संवाद",
      "left_en": "Letter OR Dialogue",
      "right_hi": "5 अंक",
      "right_en": "5 Marks"
    },
    {
      "id": "h9c12-m4",
      "left_hi": "खण्ड अ — वस्तुनिष्ठ OMR (50 प्रश्न)",
      "left_en": "Section A — Objective OMR",
      "right_hi": "50 अंक",
      "right_en": "50 Marks"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000004', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9',
    'आवेदन पत्र के औपचारिक आरंभ का मानक वाक्य क्रम में सजाएँ:',
    'Arrange the standard opening sentence of a formal school application in order:',
    NULL, NULL,
    '"सविनय निवेदन" से आरंभ कर "छात्र हूँ" पर समाप्त करें।', 'Begin with "सविनय निवेदन" and finish with "छात्र हूँ".',
    'सही वाक्य: "सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा नौ का छात्र हूँ"।', 'Correct sentence: "सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा नौ का छात्र हूँ".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आवेदन पत्र का विनम्र औपचारिक वाक्य बनाएँ",
  "prompt_en": "Assemble the polite formal opening sentence of an application",
  "grammar_formula": "मिश्र वाक्य: प्रधान उपवाक्य (सविनय निवेदन है) + कि + संज्ञा आश्रित उपवाक्य",
  "tokens": [
    "सविनय",
    "निवेदन",
    "है",
    "कि",
    "मैं",
    "आपके",
    "विद्यालय",
    "की",
    "कक्षा",
    "नौ",
    "का",
    "छात्र",
    "हूँ"
  ],
  "distractors": [
    "आदेश",
    "व्यापारी"
  ],
  "correct_sentence": "सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा नौ का छात्र हूँ",
  "pronunciation_hi": "स-वि-नय नि-वे-दन है कि मैं आप-के विद्-या-लय की कक-षा नौ का छा-त्र हूँ"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000005', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9',
    'पर्यावरण संरक्षण निबंध की आकर्षक सूक्ति सही क्रम में जोड़ें:',
    'Assemble the inspiring essay slogan on environmental protection in order:',
    NULL, NULL,
    '"प्रकृति की" से शुरू कर "सुरक्षित है" पर समाप्त करें।', 'Start with "प्रकृति की" and conclude with "सुरक्षित है".',
    'सही वाक्य: "प्रकृति की रक्षा करने से ही मानव जीवन का भविष्य सुरक्षित है"।', 'Correct sentence: "प्रकृति की रक्षा करने से ही मानव जीवन का भविष्य सुरक्षित है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पर्यावरण निबंध हेतु प्रेरक सूक्ति बनाएँ",
  "prompt_en": "Build the essay maxim for environmental conservation",
  "grammar_formula": "कारणवाचक पदबंध (प्रकृति की रक्षा करने से ही) + संबंध + संज्ञा + विशेषण + क्रिया",
  "tokens": [
    "प्रकृति",
    "की",
    "रक्षा",
    "करने",
    "से",
    "ही",
    "मानव",
    "जीवन",
    "का",
    "भविष्य",
    "सुरक्षित",
    "है"
  ],
  "distractors": [
    "विनाश",
    "खतरे"
  ],
  "correct_sentence": "प्रकृति की रक्षा करने से ही मानव जीवन का भविष्य सुरक्षित है",
  "pronunciation_hi": "प्र-कृ-ति की रक-षा कर-ने से ही मा-नव जी-वन का भ-विष्-य सु-रक-षित है"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000006', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'वार्षिक परीक्षा रणनीति लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9',
    'एक छात्र BSEB कक्षा 9 हिन्दी की 100-अंकीय परीक्षा में 95+ अंक लाना चाहता है। नीचे दिए गए चार तरीकों में से सबसे सही और सुरक्षित परीक्षा-रणनीति चुनें:',
    'A student aims to score 95+ in the 100-mark BSEB Class 9 Hindi annual exam. Choose the smartest, safest exam strategy:',
    NULL, NULL,
    'ठीक 50 OMR गोले, 5 रेखांकित संकेत-बिंदु निबंध, एक-पृष्ठ पत्र और अंतिम 15 मिनट पुनरीक्षण वाला विकल्प चुनें।', 'Select the option combining exact 50 OMR answers, 5-heading essay, clean letter, and 15-minute review.',
    'ठीक 50 सबसे पक्के OMR गोले भरना, गद्यांश के पूर्ण वाक्य व छोटा शीर्षक लिखना, 5 रेखांकित संकेत-बिंदुओं में निबंध लिखना और अंतिम 15 मिनट पुनरीक्षण करना 95+ की अचूक रणनीति है।', 'Exact 50 OMR responses, crisp passage answers, 5-heading essays, clean single-page letter, and 15-minute final check guarantee top scores.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB कक्षा 9 वार्षिक परीक्षा — 95+ टॉपर रणनीति चुनाव",
  "scene_title_en": "BSEB Class 9 Annual Exam — 95+ Topper Strategy Selection",
  "prompt_hi": "इनमें से कौन-सी परीक्षा-रणनीति छात्र को अधिकतम अंक और शून्य त्रुटि दिलाएगी?",
  "prompt_en": "Which exam strategy guarantees maximum marks with zero technical errors?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "PenTool",
      "label_hi": "OMR में 100 में से 80 गोले भर देना ताकि जो 50 सही हों वे गिन लिए जाएँ, और निबंध बिना उपशीर्षक के लिखना।",
      "label_en": "Darken 80 OMR bubbles hoping the best 50 count, and write the essay without headings."
    },
    {
      "id": "c2",
      "icon": "MessageSquare",
      "label_hi": "आवेदन पत्र में अपना असली नाम व फोन नंबर लिखना और गद्यांश का शीर्षक तीन पंक्तियों में लिखना।",
      "label_en": "Write your real name and phone in the letter and a three-line sentence as the passage title."
    },
    {
      "id": "c3",
      "icon": "List",
      "label_hi": "OMR में 2 घंटे लगा देना और निबंध व अपठित गद्यांश के लिए केवल 30 मिनट छोड़ना।",
      "label_en": "Spend 2 hours on OMR and leave only 30 minutes for essays and passages."
    },
    {
      "id": "c4",
      "icon": "FileText",
      "label_hi": "50 मिनट में ठीक 50 पक्के OMR गोले भरना, दोनों गद्यांशों में सटीक उत्तर व 2–4 शब्द का शीर्षक देना, 5 रेखांकित संकेत-बिंदुओं में निबंध और एक पृष्ठ पर शुद्ध पत्र लिखकर अंतिम 15 मिनट पुनरीक्षण करना।",
      "label_en": "Complete exact 50 confident OMR bubbles in 50 mins, write crisp passage answers with 2–4 word titles, draft a 5-heading essay & single-page letter, and save 15 mins for final review."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000007', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'OMR नियम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'BSEB कक्षा 9 हिन्दी की वार्षिक परीक्षा के खण्ड अ (OMR) में पूछे गए 100 प्रश्नों में से कितने प्रश्नों का उत्तर देना होता है?',
    'In Section A (OMR) of the BSEB Class 9 Hindi exam, how many of the 100 objective questions must be answered?',
    $json$[{"key":"A","text_hi":"ठीक 50 प्रश्न (50 अंक)","text_en":"Exactly 50 questions (50 marks)"},{"key":"B","text_hi":"सभी 100 प्रश्न","text_en":"All 100 questions"},{"key":"C","text_hi":"केवल 25 प्रश्न","text_en":"Only 25 questions"},{"key":"D","text_hi":"75 प्रश्न","text_en":"75 questions"}]$json$::jsonb, 'A',
    'खण्ड अ कुल 50 अंकों का होता है और प्रत्येक प्रश्न 1 अंक का होता है।', 'Section A totals 50 marks at 1 mark per question.',
    '100 वस्तुनिष्ठ प्रश्नों में से छात्र को अपनी पसंद के ठीक 50 प्रश्नों का उत्तर देना होता है।', 'Students choose and answer any 50 out of 100 MCQs for 50 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000008', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'अपठित गद्यांश अंक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'वार्षिक परीक्षा के खण्ड ब में दोनों अपठित गद्यांश मिलाकर कुल कितने अंकों के होते हैं?',
    'What is the combined mark value of the two unseen passages in Section B?',
    $json$[{"key":"A","text_hi":"10 अंक","text_en":"10 marks"},{"key":"B","text_hi":"20 अंक (10 + 10)","text_en":"20 marks (10 + 10)"},{"key":"C","text_hi":"5 अंक","text_en":"5 marks"},{"key":"D","text_hi":"30 अंक","text_en":"30 marks"}]$json$::jsonb, 'B',
    'प्रत्येक गद्यांश में 2-2 अंकों के 5 प्रश्न होते हैं।', 'Each passage carries 5 questions worth 2 marks each.',
    'दो अपठित गद्यांश 10 + 10 = कुल 20 अंकों के होते हैं।', 'Two unseen passages contribute 10 + 10 = 20 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000009', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'औपचारिक पत्र अनिवार्य अंग', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'प्रधानाध्यापक को लिखे जाने वाले औपचारिक आवेदन पत्र में निम्नलिखित में से कौन-सा अंग अनिवार्य होता है?',
    'Which component is mandatory in a formal application addressed to a school Principal?',
    $json$[{"key":"A","text_hi":"केवल कविता की दो पंक्तियाँ","text_en":"Two lines of poetry"},{"key":"B","text_hi":"अपना मोबाइल नंबर","text_en":"Personal phone number"},{"key":"C","text_hi":"स्पष्ट एक-पंक्ति \"विषय\" (Subject)","text_en":"A clear one-line Subject (विषय)"},{"key":"D","text_hi":"\"प्रिय मित्र\" संबोधन","text_en":"\"Dear Friend\" greeting"}]$json$::jsonb, 'C',
    'यह प्रेषिती के ठीक नीचे एक पंक्ति में पत्र का उद्देश्य बताता है।', 'Placed right below the addressee to state the exact purpose in one line.',
    'औपचारिक आवेदन पत्र में "विषय" लिखना अनिवार्य होता है।', 'A crisp Subject line (विषय) is mandatory in every formal application.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000010', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'निबंध शब्द-सीमा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9',
    'बिहार बोर्ड कक्षा 9 हिन्दी के 10-अंकीय संकेत-बिंदु आधारित निबंध की मानक शब्द-सीमा कितनी होती है?',
    'What is the standard word target for the 10-mark guided essay in BSEB Class 9 Hindi?',
    $json$[{"key":"A","text_hi":"30–40 शब्द","text_en":"30–40 words"},{"key":"B","text_hi":"70–80 शब्द","text_en":"70–80 words"},{"key":"C","text_hi":"800–1000 शब्द","text_en":"800–1000 words"},{"key":"D","text_hi":"250–300 शब्द","text_en":"250–300 words"}]$json$::jsonb, 'D',
    'यह लगभग 2 से 2.5 साफ पन्नों के बराबर होता है।', 'Roughly equals 2 to 2.5 neatly handwritten pages.',
    '10-अंकीय निबंध के लिए 250–300 शब्दों की संतुलित सीमा निर्धारित होती है।', 'The standard BSEB target for the 10-mark essay is 250–300 words.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000011', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'गद्यांश शीर्षक मानदंड', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'अपठित गद्यांश का आदर्श शीर्षक कैसा होना चाहिए?',
    'How should an ideal title for an unseen comprehension passage be written?',
    $json$[{"key":"A","text_hi":"संक्षिप्त (2–4 शब्द), सार्थक और मूल विषय को प्रकट करने वाला","text_en":"Concise (2–4 words), meaningful, and capturing the central theme"},{"key":"B","text_hi":"तीन वाक्यों का लंबा अनुच्छेद","text_en":"A three-sentence paragraph"},{"key":"C","text_hi":"गद्यांश से असंबद्ध कोई रोचक नाम","text_en":"An unrelated catchy phrase"},{"key":"D","text_hi":"केवल एक विराम-चिह्न","text_en":"Just a punctuation mark"}]$json$::jsonb, 'A',
    'शीर्षक सदैव छोटा और केंद्रीय भाव का दर्पण होता है।', 'A good title is compact and mirrors the passage’s core idea.',
    '2–4 शब्दों का संक्षिप्त और विषय-केंद्रित शीर्षक पूरे 2/2 अंक दिलाता है।', 'A sharp 2–4 word thematic title earns full marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000012', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'अनौपचारिक पत्र नियम', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9',
    'पिताजी को लिखे जाने वाले अनौपचारिक पत्र में निम्नलिखित में से कौन-सा संबोधन एवं अभिवादन सर्वाधिक उपयुक्त है?',
    'Which salutation and greeting are most appropriate in a personal letter to one’s father?',
    $json$[{"key":"A","text_hi":"सेवा में, महोदय","text_en":"To, Sir"},{"key":"B","text_hi":"पूज्य पिताजी, सादर चरण-स्पर्श","text_en":"Respected Father, humble regards"},{"key":"C","text_hi":"प्रिय महोदय, विषय","text_en":"Dear Sir, Subject"},{"key":"D","text_hi":"भवदीय संपादक","text_en":"Yours sincerely, Editor"}]$json$::jsonb, 'B',
    'बड़ों के प्रति आदर और पारिवारिक स्नेह दर्शाने वाला शुद्ध अभिवादन चुनें।', 'Choose the warm, respectful family greeting for elders.',
    'पिताजी या माताजी के लिए "पूज्य पिताजी, सादर चरण-स्पर्श" मानक व आदरपूर्ण संबोधन है।', '"पूज्य पिताजी, सादर चरण-स्पर्श" is the ideal respectful Hindi greeting for parents.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000013', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'परीक्षा गोपनीयता नियम', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'वार्षिक परीक्षा में पत्र-लेखन करते समय छात्र को अपने वास्तविक नाम और घर के पते के स्थान पर क्या लिखना चाहिए?',
    'What should a student write instead of their real name and home address in an exam letter?',
    $json$[{"key":"A","text_hi":"अपना पूरा नाम और आधार नंबर","text_en":"Full name and Aadhaar number"},{"key":"B","text_hi":"अपने गाँव का पिनकोड व फोन नंबर","text_en":"Village pincode and phone number"},{"key":"C","text_hi":"पता: \"परीक्षा भवन\" तथा नाम: \"क ख ग\"","text_en":"Place: \"परीक्षा भवन\" and Name: \"क ख ग\""},{"key":"D","text_hi":"कुछ भी नहीं छोड़ देना चाहिए","text_en":"Leave the space completely blank"}]$json$::jsonb, 'C',
    'परीक्षा उत्तर-पुस्तिका में व्यक्तिगत पहचान गुप्त रखना अनिवार्य नियम है।', 'Exam scripts must keep personal identity anonymous.',
    'बोर्ड व वार्षिक परीक्षा में पत्र के लिए "परीक्षा भवन" और "क ख ग" लिखना मानक नियम है।', 'Using "परीक्षा भवन" and "क ख ग" is the standard board convention.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000014', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'लघु उत्तरीय प्रश्न संख्या', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'खण्ड ब के प्रश्न 5 (लघु उत्तरीय) में पाठ्यपुस्तक से पूछे गए 10 प्रश्नों में से कितने प्रश्न हल करने होते हैं?',
    'In Section B Q5 (Short Answers), how many of the 10 textbook questions must be answered?',
    $json$[{"key":"A","text_hi":"2 प्रश्न × 5 अंक = 10 अंक","text_en":"2 questions × 5 marks"},{"key":"B","text_hi":"10 प्रश्न × 1 अंक = 10 अंक","text_en":"10 questions × 1 mark"},{"key":"C","text_hi":"4 प्रश्न × 2.5 अंक = 10 अंक","text_en":"4 questions × 2.5 marks"},{"key":"D","text_hi":"5 प्रश्न × 2 अंक = 10 अंक","text_en":"5 questions × 2 marks = 10 marks"}]$json$::jsonb, 'D',
    'प्रत्येक लघु उत्तरीय प्रश्न 2 अंक का होता है और कुल 10 अंक निर्धारित हैं।', 'Each short answer is 2 marks for a section total of 10 marks.',
    '10 में से कोई 5 लघु उत्तरीय प्रश्न हल करने होते हैं (5 × 2 = 10 अंक)।', 'Students answer any 5 of 10 short textbook questions at 2 marks each.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000015', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'Exam Pool: संवाद-लेखन गुण', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    '5-अंकीय "संवाद-लेखन" में पूरे अंक प्राप्त करने के लिए संवादों की भाषा कैसी होनी चाहिए?',
    'What style of language earns full marks in the 5-mark Dialogue Writing question?',
    $json$[{"key":"A","text_hi":"संक्षिप्त, स्वाभाविक, पात्रानुकूल एवं शुद्ध विराम-चिह्न युक्त","text_en":"Concise, natural, character-appropriate, with accurate punctuation"},{"key":"B","text_hi":"एक ही पात्र का दो पन्नों का लंबा भाषण","text_en":"A two-page monologue by one speaker"},{"key":"C","text_hi":"बिना प्रश्नवाचक या विराम चिह्न के कठिन शब्द","text_en":"Dense jargon with zero punctuation"},{"key":"D","text_hi":"केवल अंग्रेजी वाक्यों का प्रयोग","text_en":"Using only English sentences"}]$json$::jsonb, 'A',
    'संवाद का अर्थ दो व्यक्तियों की सजीव, संतुलित बातचीत है।', 'Dialogue means lively, balanced two-way exchange.',
    '8–10 छोटे, स्वाभाविक और विराम-चिह्न युक्त संवाद 5/5 अंक दिलाते हैं।', '8–10 natural, well-punctuated exchanges earn full 5/5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000016', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'Exam Pool: दीर्घ उत्तरीय अंक', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9',
    'खण्ड ब के प्रश्न 6 (दीर्घ उत्तरीय अथवा सप्रसंग व्याख्या) में 2 विकल्पों में से 1 उत्तर लिखने पर कितने अंक निर्धारित हैं?',
    'How many marks are allotted to Section B Q6 (attempting 1 of 2 long answers / explanations)?',
    $json$[{"key":"A","text_hi":"2 अंक","text_en":"2 marks"},{"key":"B","text_hi":"5 अंक","text_en":"5 marks"},{"key":"C","text_hi":"15 अंक","text_en":"15 marks"},{"key":"D","text_hi":"20 अंक","text_en":"20 marks"}]$json$::jsonb, 'B',
    '20 (गद्यांश) + 10 (निबंध) + 5 (पत्र) + 10 (लघु) + ? = 50 अंक।', '20 + 10 + 5 + 10 + ? = 50 marks.',
    'प्रश्न 6 (दीर्घ उत्तरीय / सप्रसंग व्याख्या) 5 अंकों का होता है।', 'Section B Question 6 carries 5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000017', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'Exam Pool: OMR अतिरिक्त गोले नियम', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    'यदि कोई परीक्षार्थी खण्ड अ की OMR शीट में भूलवश 100 में से 58 प्रश्नों के गोले भर दे, तो क्या होगा?',
    'What happens if a candidate accidentally darkens 58 OMR bubbles out of 100 in Section A?',
    $json$[{"key":"A","text_hi":"उसके सबसे अच्छे 50 सही उत्तर चुन लिए जाएँगे","text_en":"The best 50 correct answers are selected"},{"key":"B","text_hi":"उसे 58 में से अतिरिक्त बोनस अंक मिलेंगे","text_en":"Extra bonus marks are awarded"},{"key":"C","text_hi":"केवल आरंभ से प्रथम 50 भरे गए उत्तरों का ही मूल्यांकन होगा","text_en":"Only the first 50 darkened responses in sequence are evaluated"},{"key":"D","text_hi":"अंतिम 50 उत्तर जाँचे जाएँगे","text_en":"Only the last 50 responses are graded"}]$json$::jsonb, 'C',
    'बिहार बोर्ड के निर्देशपत्र में प्रथम 50 उत्तरों के मूल्यांकन का स्पष्ट नियम लिखा होता है।', 'BSEB exam rules strictly specify evaluating the first 50 marked responses.',
    'बिहार बोर्ड OMR नियम के अनुसार केवल आरंभ से प्रथम 50 उत्तर ही जाँचे जाते हैं।', 'Under BSEB rules, only the first 50 darkened answers are graded.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000018', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'Exam Pool: सप्रसंग व्याख्या के तीन अंग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9',
    '5-अंकीय सप्रसंग व्याख्या को पूरे अंक पाने के लिए किन तीन क्रमबद्ध उपशीर्षकों में लिखना सर्वोत्तम है?',
    'Which three ordered subheadings best structure a 5-mark contextual explanation (Saprasang Vyakhya)?',
    $json$[{"key":"A","text_hi":"केवल नाम, पता, दिनांक","text_en":"Name, address, date"},{"key":"B","text_hi":"विषय, महाशय, सधन्यवाद","text_en":"Subject, Sir, Thanking you"},{"key":"C","text_hi":"उपसंहार, भूमिका, शीर्षक","text_en":"Conclusion, Intro, Title"},{"key":"D","text_hi":"संदर्भ (पाठ व लेखक/कवि), प्रसंग और व्याख्या (विशेष सहित)","text_en":"Reference (Chapter & Author), Context, and Detailed Explanation"}]$json$::jsonb, 'D',
    'पहले पाठ-लेखक का परिचय, फिर घटना की पृष्ठभूमि, और अंत में गहरा भावार्थ।', 'First cite text & author, then background context, then deep meaning.',
    'संदर्भ, प्रसंग और व्याख्या (विशेष सहित) — ये तीनों चरण सप्रसंग व्याख्या में 5/5 अंक दिलाते हैं।', 'Reference, Context, and Detailed Explanation form the gold standard for 5/5 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000019', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9',
    'अपठित गद्यांश हल करते समय किन दो मुख्य सावधानियों को ध्यान में रखने से पूरे 20/20 अंक प्राप्त किए जा सकते हैं?',
    'Which two key precautions ensure a full 20/20 score while solving unseen comprehension passages?',
    NULL, NULL,
    'प्रश्न पहले पढ़कर पूर्ण वाक्य में सटीक उत्तर लिखना और 2–4 शब्द का संक्षिप्त शीर्षक चुनना।', 'Mention reading questions first for concise full-sentence answers and keeping titles to 2–4 words.',
    NULL, NULL,
    'अपठित गद्यांश (20 अंक) में पूरे अंक पाने के लिए दो प्रमुख सावधानियाँ अनिवार्य हैं:
1. **पहले प्रश्न पढ़ें और पूर्ण वाक्य में सटीक उत्तर लिखें:** गद्यांश की लंबी पंक्तियाँ ज्यों-की-त्यों उतारने के बजाय प्रश्न के अनुसार 1–2 शुद्ध, पूर्ण वाक्यों में सीधा उत्तर लिखें।
2. **संक्षिप्त और सार्थक शीर्षक (2–4 शब्द):** शीर्षक कभी पूरा वाक्य न बनाएँ, बल्कि गद्यांश के केंद्रीय भाव को प्रकट करने वाला 2 से 4 शब्दों का संक्षिप्त नाम लिखें।', 'Two vital habits guarantee 20/20 in unseen passages:
1. **Read Questions First & Answer Concisely:** Instead of copying long chunks verbatim, answer each question directly in 1–2 grammatically complete sentences.
2. **Keep the Title Compact (2–4 Words):** Never write a full sentence as a title; craft a sharp 2–4 word heading reflecting the passage’s central theme.',
    $json$[{"cue_hi":"पहले प्रश्न पढ़ें -> 1–2 पूर्ण वाक्यों में सटीक उत्तर","cue_en":"Read Qs first -> crisp complete sentences"},{"cue_hi":"शीर्षक सदैव 2–4 शब्दों का संक्षिप्त व विषय-केंद्रित","cue_en":"Title strictly 2–4 words reflecting core theme"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"प्रश्न पहले पढ़ने व पूर्ण वाक्य में सटीक उत्तर लिखने की विधि","criterion_en":"Explaining question-first reading and concise full-sentence answers"},{"step_no":2,"marks":1,"criterion_hi":"2–4 शब्दों के संक्षिप्त व सार्थक शीर्षक चयन का नियम","criterion_en":"Stating the 2–4 word concise title rule"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000025-0012-4000-8000-000000000020', 'bseb-9-mil-hi', 'bseb-9-mil-hi-ch12', 'दीर्घ उत्तरीय (5 अंक — मॉडल आवेदन पत्र)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9',
    'अपने विद्यालय के प्रधानाध्यापक को पुस्तकालय में कक्षा 9 के लिए हिन्दी की संदर्भ पुस्तकें और समाचार-पत्र मँगवाने हेतु एक औपचारिक आवेदन पत्र लिखें।',
    'Write a formal application to your school Principal requesting Hindi reference books and newspapers for the Class 9 school library.',
    NULL, NULL,
    'मानक 5-अंकीय प्रारूप का पालन करें: सेवा में, स्पष्ट विषय, विनम्र महाशय व कारण, दिनांक और आपका आज्ञाकारी शिष्य (क ख ग)।', 'Follow the standard 5-mark layout: Addressee, Subject, Polite Body, Date, and Anonymous Sign-off (क ख ग).',
    NULL, NULL,
    'सेवा में,
श्रीमान् प्रधानाध्यापक महोदय,
राजकीय उच्च माध्यमिक विद्यालय, (परीक्षा भवन)।

**विषय:** विद्यालय पुस्तकालय में हिन्दी की संदर्भ पुस्तकें एवं समाचार-पत्र मँगवाने के संबंध में।

महाशय,
सविनय निवेदन है कि मैं आपके विद्यालय की कक्षा 9 का एक नियमित छात्र हूँ। हम सभी विद्यार्थी आगामी वार्षिक परीक्षा और रचनात्मक लेखन की श्रेष्ठ तैयारी करना चाहते हैं, किंतु विद्यालय पुस्तकालय में हिन्दी व्याकरण, शब्दकोश, निबंध-संग्रह तथा दैनिक हिंदी समाचार-पत्रों की पर्याप्त उपलब्धता नहीं है।

अतः श्रीमान् से विनम्र प्रार्थना है कि विद्यार्थियों के शैक्षणिक हित को ध्यान में रखते हुए पुस्तकालय में कक्षा 9 हेतु मानक हिन्दी संदर्भ पुस्तकें एवं एक दैनिक हिंदी समाचार-पत्र मँगवाने की कृपा करें। इसके लिए कक्षा 9 के सभी छात्र सदा आपके आभारी रहेंगे।

सधन्यवाद!
दिनांक: 18 फरवरी 2026
आपका आज्ञाकारी शिष्य,
क ख ग (कक्षा-9, क्रमांक-05)', 'To,
The Respected Headmaster,
Government High School (Pariksha Bhavan).

**Subject:** Request for Hindi reference books and a daily newspaper for the school library.

Respected Sir,
I humbly submit that I am a regular student of Class 9 in your school. All students wish to prepare thoroughly for our upcoming annual exams and composition writing, but our library currently lacks adequate Hindi grammar references, dictionaries, essay collections, and a daily Hindi newspaper.

Therefore, I kindly request you to arrange standard Class 9 Hindi reference books and a daily Hindi newspaper for our library. All students of Class 9 shall remain deeply grateful for your kind support.

Thanking you!
Date: 18 February 2026
Yours obediently,
A B C (Class 9, Roll No. 05)',
    $json$[{"cue_hi":"सेवा में -> प्रधानाध्यापक महोदय -> विद्यालय (परीक्षा भवन)","cue_en":"Addressee block cleanly left-aligned"},{"cue_hi":"स्पष्ट एक-पंक्ति विषय (पुस्तकालय में पुस्तकें व समाचार-पत्र हेतु)","cue_en":"Crisp one-line Subject statement"},{"cue_hi":"महाशय -> दो अनुच्छेदों में समस्या व विनम्र अनुरोध","cue_en":"Two-paragraph polite request body"},{"cue_hi":"सधन्यवाद + दिनांक + आपका आज्ञाकारी शिष्य (क ख ग)","cue_en":"Thanking you + Date + Anonymous sign-off"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"शुद्ध प्रेषिती (सेवा में) एवं स्पष्ट एक-पंक्ति विषय","criterion_en":"Accurate addressee block and clear Subject line"},{"step_no":2,"marks":1.5,"criterion_hi":"विनम्र संबोधन व पुस्तकालय की आवश्यकता का सटीक विवरण","criterion_en":"Polite salutation and clear statement of library need"},{"step_no":3,"marks":1.5,"criterion_hi":"शिष्ट अनुरोध, शुद्ध वर्तनी एवं प्रभावशाली औपचारिक भाषा","criterion_en":"Courteous request, clean spelling, and formal tone"},{"step_no":4,"marks":1,"criterion_hi":"दिनांक तथा \"आपका आज्ञाकारी शिष्य (क ख ग)\" का मानक समापन","criterion_en":"Date and anonymous standard sign-off"}]$json$::jsonb,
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

