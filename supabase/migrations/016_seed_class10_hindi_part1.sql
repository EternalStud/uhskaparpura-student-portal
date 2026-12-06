-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 10 Hindi (MIL 101) — गोधूलि भाग-2 (गद्य खण्ड) — Part 1 (Ch 1–7)
-- Subject ID: bseb-10-mil-hi (BSEB Code 101)
-- Covers: श्रम विभाजन और जाति प्रथा, विष के दाँत, भारत से हम क्या सीखें + नाखून क्यों बढ़ते हैं,
--         नागरी लिपि + बहादुर, परंपरा का मूल्यांकन + जित-जित मैं निरखत हूँ, आविन्यों + मछली,
--         नौबतखाने में इबादत + शिक्षा और संस्कृति (7 Chapters, 7 Lesson Plans, 140 Questions)
-- Deterministic UUID Namespace: 10000016-0001..0007-4000-8000-0000000000XX
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-10-mil-hi-ch1', 'bseb-10-mil-hi', 1, 'Shram Vibhajan aur Jati Pratha (Dr. Bhimrao Ambedkar)', 'श्रम विभाजन और जाति प्रथा (निबंध — डॉ. भीमराव आंबेडकर)', 'Dr. B.R. Ambedkar’s landmark sociological essay adapted from Annihilation of Caste (1936, translated by Lalai Singh Yadav), exposing why caste-based division of labourers cripples efficiency and dignity, and envisioning an ideal democracy rooted in Liberty, Equality, and Fraternity.', 'भारतीय संविधान के निर्माता बाबा साहेब डॉ. भीमराव आंबेडकर के विख्यात भाषण "एनीहिलेशन ऑफ कास्ट" (1936, हिंदी रूपांतरण: ललई सिंह यादव) से संकलित क्रांतिकारी निबंध, जो जाति प्रथा को अस्वाभाविक श्रम-विभाजन व बेरोजगारी का कारण सिद्ध करते हुए स्वतंत्रता, समता और भ्रातृत्व पर आधारित आदर्श लोकतांत्रिक समाज का संदेश देता है।', 8, 24, true),
  ('bseb-10-mil-hi-ch2', 'bseb-10-mil-hi', 2, 'Vish ke Daant (Short Story — Nalin Vilochan Sharma)', 'विष के दाँत (कहानी — नलिन विलोचन शर्मा)', 'Patna-born pioneer of Nakenwad Nalin Vilochan Sharma’s sharp psychological story exposing middle-class hypocrisy, gender discrimination against Sen Sahab’s five daughters, pampering of spoilt son Khokha (Kasu), and the defiant dignity of clerk Girdharlal’s son Madan.', 'पटना (बदरघाट) में जन्मे और नकेनवाद (प्रपद्यवाद) के प्रवर्तक नलिन विलोचन शर्मा की मर्मस्पर्शी मनोवैज्ञानिक कहानी, जो सेन साहब के मध्यवर्गीय पाखंड, पाँच बेटियों व लाड़ले बेटे खोखा (कासू) के प्रति दोहरे व्यवहार तथा किरानी गिरधरलाल के स्वाभिमानी पुत्र मदन द्वारा खोखा के "विष के दाँत" तोड़ने की घटना के माध्यम से वर्ग-चेतना उजागर करती है।', 8, 24, true),
  ('bseb-10-mil-hi-ch3', 'bseb-10-mil-hi', 3, 'Bharat Se Hum Kya Seekhen (Max Muller) & Nakhoon Kyon Badhte Hain (Hazari Prasad Dwivedi)', 'भारत से हम क्या सीखें (मैक्स मूलर) एवं नाखून क्यों बढ़ते हैं (हजारी प्रसाद द्विवेदी)', 'A high-scoring paired module combining German Indologist Friedrich Max Muller’s celebrated speech praising rural India, Sanskrit, and ancient wisdom (translated by Dr. Bhawani Shankar Trivedi) with Acharya Hazari Prasad Dwivedi’s philosophical essay contrasting animal instinct (growing nails) with human self-restraint.', 'गोधूलि भाग-2 के दो अत्यंत महत्वपूर्ण वैचारिक पाठों का संयुक्त अध्ययन — जर्मन भारतविद् मैक्स मूलर का भाषण "भारत से हम क्या सीखें" (अनुवादक: डॉ. भवानी शंकर त्रिवेदी) जो ग्रामीण भारत, संस्कृत व दारिस सिक्कों की महिमा बताता है, तथा आचार्य हजारी प्रसाद द्विवेदी का ललित निबंध "नाखून क्यों बढ़ते हैं" जो पशुता (बढ़ते नाखून) बनाम मनुष्यता (आत्मसंयम व अहिंसा) का गहन दर्शन प्रस्तुत करता है।', 9, 28, true),
  ('bseb-10-mil-hi-ch4', 'bseb-10-mil-hi', 4, 'Nagari Lipi (Gunakar Muley) & Bahadur (Amarkant)', 'नागरी लिपि (गुणाकर मुले) एवं बहादुर (अमरकांत)', 'A powerhouse paired module uniting science-historian Gunakar Muley’s authoritative history of the Devanagari script (from 8th–9th century inscriptions, Nandinagari, Betma copperplate, and coins of Mahmud to Akbar) with Amarkant’s deeply moving story "Bahadur" exposing middle-class hypocrisy toward a dignified Nepali domestic boy.', 'गोधूलि भाग-2 के दो अत्यंत लोकप्रिय पाठों का संयुक्त अध्ययन — गुणाकर मुले का ऐतिहासिक निबंध "नागरी लिपि" (8वीं-9वीं सदी से देवनागरी का विस्तार, नंदिनागरी, बेतमा दानपत्र 1020 ई., ग्वालियर प्रशस्ति व सिक्के) तथा अमरकांत की मर्मस्पर्शी कहानी "बहादुर" (नेपाल-बिहार सीमा का 12-13 वर्षीय स्वाभिमानी बालक दिल बहादुर, निर्मला-किशोर का शोषण, 11 रुपये की झूठी चोरी और पश्चाताप)।', 9, 28, true),
  ('bseb-10-mil-hi-ch5', 'bseb-10-mil-hi', 5, 'Parampara ka Mulyankan (Ramvilas Sharma) & Jit-Jit Main Nirkhat Hoon (Pt. Birju Maharaj)', 'परंपरा का मूल्यांकन (रामविलास शर्मा) एवं जित-जित मैं निरखत हूँ (पं. बिरजू महाराज)', 'A rich cultural paired module bringing together Marxist critic Dr. Ramvilas Sharma’s foundational essay on literary tradition, relative autonomy of art, and India’s multi-ethnic cultural unity alongside Rashmi Vajpeyi’s celebrated interview with Kathak maestro Pandit Birju Maharaj of the Lucknow Gharana.', 'गोधूलि भाग-2 के दो कलात्मक एवं वैचारिक पाठों का संयुक्त अध्ययन — डॉ. रामविलास शर्मा का आलोचनात्मक निबंध "परंपरा का मूल्यांकन" (साहित्य की परंपरा, सापेक्ष स्वाधीनता, शेक्सपियर-एथेंस-व्यास-वाल्मीकि व बहुजातीय राष्ट्रीयता) तथा रश्मि वाजपेयी द्वारा लिया गया कथक सम्राट पं. बिरजू महाराज का आत्मीय साक्षात्कार "जित-जित मैं निरखत हूँ" (लखनऊ घराने की 7वीं पीढ़ी, अच्छन महाराज, 500 रुपये गंडा नज़राना, अम्मा और संगीत नाटक अकादमी पुरस्कार)।', 8, 26, true),
  ('bseb-10-mil-hi-ch6', 'bseb-10-mil-hi', 6, 'Avignon (Ashok Vajpeyi) & Machhli (Vinod Kumar Shukla)', 'आविन्यों (अशोक वाजपेयी) एवं मछली (विनोद कुमार शुक्ल)', 'An evocative paired module uniting Ashok Vajpeyi’s lyrical travelogue "Avignon" (his 19-day creative residency at La Chartreuse on the Rhone River in southern France yielding 35 poems and 27 prose pieces) with Vinod Kumar Shukla’s sensitive story "Machhli" (from Mahavidyalaya) exploring childhood innocence, Santu’s compassion, and subtle parallels between trapped fish and women’s silence.', 'गोधूलि भाग-2 के दो संवेदनशील एवं कलात्मक पाठों का संयुक्त अध्ययन — अशोक वाजपेयी की ललित रचना "आविन्यों" (दक्षिण फ्रांस की रोन नदी, पोप की पुरानी राजधानी, ला शत्रूज मठ में 19 दिनों का प्रवास, 35 कविताएँ व 27 गद्य, पिकासो व पीटर ब्रुक) तथा विनोद कुमार शुक्ल की मर्मस्पर्शी कहानी "मछली" (कथावाचक, संतू, दीदी, माँ, पिताजी, भग्गू, 3 मछलियाँ, नहानघर की बाल्टी और कुएँ में मछली डालने का सपना)।', 8, 26, true),
  ('bseb-10-mil-hi-ch7', 'bseb-10-mil-hi', 7, 'Naubatkhane Mein Ibadat (Yatindra Mishra) & Shiksha aur Sanskriti (Mahatma Gandhi)', 'नौबतखाने में इबादत (यतीन्द्र मिश्र) एवं शिक्षा और संस्कृति (महात्मा गांधी)', 'A crowning finale to Godhuli Part-2 Prose pairing Yatindra Mishra’s soulful portrait of Bihar-born Bharat Ratna Ustad Bismillah Khan (Dumraon, Shehnai, Kashi’s Balaji Temple, Ganga-Jamuni harmony, and prayer for a true musical note) with Mahatma Gandhi’s educational treatise on non-violent resistance, character building, handicrafts, and rooted global culture.', 'गोधूलि भाग-2 गद्य खण्ड का गौरवशाली समापन — यतीन्द्र मिश्र का व्यक्तिचित्र "नौबतखाने में इबादत" (बिहार के डुमराँव में जन्मे भारत रत्न उस्ताद बिस्मिल्ला खाँ / अमीरुद्दीन, सोन नदी की नरकट, शहनाई-शाहनय, काशी का बालाजी मंदिर व सच्चे सुर की इबादत) तथा महात्मा गांधी का शिक्षाशास्त्र निबंध "शिक्षा और संस्कृति" (अहिंसक प्रतिरोध, चरित्र-निर्माण, दस्तकारी तालीम, हृदय की शिक्षा और स्वदेशी जड़ों के साथ विश्व-संस्कृति का स्वागत)।', 8, 26, true)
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
-- CHAPTER 1: BSEB-10-MIL-HI-CH1 — Shram Vibhajan aur Jati Pratha (Dr. Bhimrao Ambedkar)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: श्रम विभाजन और जाति प्रथा (डॉ. आंबेडकर)",
  "title_en": "30-Second Mindmap: Shram Vibhajan aur Jati Pratha (Dr. Ambedkar)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin1-root",
    "label_hi": "श्रम विभाजन और जाति प्रथा",
    "label_en": "Division of Labour & Caste System",
    "subtitle_hi": "गोधूलि-2, पाठ 1 · निबंधकार: डॉ. भीमराव आंबेडकर",
    "subtitle_en": "Godhuli-2, Ch 1 · Essayist: Dr. Bhimrao Ambedkar"
  },
  "branches": [
    {
      "id": "hin1-b1",
      "label_hi": "1. लेखक व स्रोत परिचय",
      "label_en": "1. Author & Source Context",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin1-b1a",
          "label_hi": "जन्म: 14 अप्रैल 1891 (महू, म.प्र.) | निधन: दिसंबर 1956 (दिल्ली)",
          "label_en": "Born: 14 April 1891 (Mhow, MP) | Died: Dec 1956 (Delhi)"
        },
        {
          "id": "hin1-b1b",
          "label_hi": "स्रोत: \"एनीहिलेशन ऑफ कास्ट\" (1936, लाहौर) | हिंदी रूपांतरण: ललई सिंह यादव",
          "label_en": "Source: Annihilation of Caste (1936, Lahore) | Hindi: Lalai Singh Yadav"
        }
      ]
    },
    {
      "id": "hin1-b2",
      "label_hi": "2. जाति प्रथा के मुख्य दोष",
      "label_en": "2. Core Flaws of Caste System",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin1-b2a",
          "label_hi": "श्रम का नहीं बल्कि \"श्रमिकों का अस्वाभाविक ऊँच-नीच विभाजन\"",
          "label_en": "Not division of labour, but unnatural hierarchy of labourers"
        },
        {
          "id": "hin1-b2b",
          "label_hi": "गर्भधारण के समय ही पेशा तय — रुचि, क्षमता व पेशा-परिवर्तन की आज़ादी नहीं",
          "label_en": "Occupation fixed before birth — denies choice, aptitude, and mobility"
        }
      ]
    },
    {
      "id": "hin1-b3",
      "label_hi": "3. आर्थिक व मानवीय हानि",
      "label_en": "3. Economic & Human Harm",
      "color": "#B45309",
      "children": [
        {
          "id": "hin1-b3a",
          "label_hi": "भारत में बेरोजगारी और भुखमरी का प्रत्यक्ष व प्रमुख कारण",
          "label_en": "Direct and primary cause of unemployment in India"
        },
        {
          "id": "hin1-b3b",
          "label_hi": "विवशता में काम करने से टालू प्रवृत्ति और कार्य-अकुशलता बढ़ती है",
          "label_en": "Forced labour breeds apathy, evasion, and low productivity"
        }
      ]
    },
    {
      "id": "hin1-b4",
      "label_hi": "4. आदर्श समाज व लोकतंत्र",
      "label_en": "4. Ideal Society & Democracy",
      "color": "#047857",
      "children": [
        {
          "id": "hin1-b4a",
          "label_hi": "तीन स्तंभ: स्वतंत्रता (Liberty), समता (Equality), भ्रातृत्व (Fraternity)",
          "label_en": "Three pillars: Liberty, Equality, and Fraternity"
        },
        {
          "id": "hin1-b4b",
          "label_hi": "भाईचारा \"दूध और पानी के मिश्रण\" जैसा हो — यही सच्चा लोकतंत्र है",
          "label_en": "Fraternity like milk and water mixed — the true spirit of democracy"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin1-sec1",
    "order": 1,
    "heading_hi": "1. बाबा साहेब डॉ. भीमराव आंबेडकर का जीवन-परिचय एवं पाठ की ऐतिहासिक पृष्ठभूमि",
    "heading_en": "1. Biography of Dr. Bhimrao Ambedkar & Historical Background of the Essay",
    "analogy_hi": "कल्पना कीजिए बिहार के किसी गाँव में एक अत्यंत मेधावी छात्र को केवल उसके परिवार के पुराने पेशे के कारण डॉक्टर या इंजीनियर बनने से रोक दिया जाए। क्या वह गाँव कभी प्रगति कर सकेगा? यही मूल प्रश्न भारतीय संविधान के शिल्पकार **डॉ. भीमराव आंबेडकर** ने 1936 में लाहौर के **जात-पात तोड़क मंडल** के लिए लिखे अपने ऐतिहासिक भाषण में उठाया था।",
    "analogy_en": "Imagine stopping a brilliant student in a Bihar village from becoming a doctor or engineer solely because of ancestral occupation. Dr. B.R. Ambedkar raised this exact question in his 1936 address prepared for the Jat-Pat Todak Mandal of Lahore.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "डॉ. भीमराव आंबेडकर — प्रमुख जीवन-घटनाएँ एवं साहित्यिक योगदान",
      "title_en": "Dr. Bhimrao Ambedkar — Key Biographical & Literary Milestones",
      "caption_hi": "BSEB मैट्रिक OMR में बार-बार पूछे जाने वाले प्रामाणिक वर्ष एवं तथ्य",
      "caption_en": "High-frequency dates and facts tested in BSEB Matric OMR",
      "events": [
        {
          "year": "14 अप्रैल 1891",
          "title_hi": "महू (मध्य प्रदेश) में जन्म",
          "title_en": "Birth in Mhow, Madhya Pradesh",
          "detail_hi": "एक दलित परिवार में जन्म; प्राथमिक शिक्षा के बाद बड़ौदा नरेश के प्रोत्साहन से उच्चतर शिक्षा।",
          "detail_en": "Born into a Dalit family; supported by the Maharaja of Baroda for higher studies.",
          "highlight": true
        },
        {
          "year": "1913–1923",
          "title_hi": "न्यूयॉर्क (अमेरिका) एवं लंदन में उच्च शिक्षा",
          "title_en": "Higher Education in New York & London",
          "detail_hi": "कोलंबिया विश्वविद्यालय व लंदन से अर्थशास्त्र, समाजशास्त्र एवं विधि की सर्वोच्च उपाधियाँ।",
          "detail_en": "Earned doctorates and law degrees in economics, sociology, and jurisprudence."
        },
        {
          "year": "1936",
          "title_hi": "एनीहिलेशन ऑफ कास्ट (Annihilation of Caste)",
          "title_en": "Annihilation of Caste (Lahore Address)",
          "detail_hi": "जात-पात तोड़क मंडल (लाहौर) के अध्यक्षीय भाषण के रूप में तैयार; हिंदी अनुवादक ललई सिंह यादव।",
          "detail_en": "Prepared as presidential speech for Jat-Pat Todak Mandal; translated to Hindi by Lalai Singh Yadav.",
          "highlight": true
        },
        {
          "year": "1947–1950",
          "title_hi": "भारतीय संविधान के निर्माता (प्रारूप समिति अध्यक्ष)",
          "title_en": "Chief Architect of the Indian Constitution",
          "detail_hi": "स्वतंत्रता, समता और बंधुत्व को संवैधानिक मूल्यों के रूप में प्रतिष्ठित किया।",
          "detail_en": "Enshrined Liberty, Equality, and Fraternity as foundational constitutional ideals."
        },
        {
          "year": "दिसंबर 1956",
          "title_hi": "दिल्ली में महापरिनिर्वाण",
          "title_en": "Passing in Delhi",
          "detail_hi": "संपूर्ण वाङ्मय भारत सरकार के कल्याण मंत्रालय द्वारा 21 खण्डों में प्रकाशित।",
          "detail_en": "Complete works published by the Government of India in 21 volumes."
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: परीक्षा के लिए अचूक तथ्य\n- **पूरा नाम:** बाबा साहेब डॉ. भीमराव आंबेडकर (भारतीय संविधान के निर्माता)\n- **जन्म:** 14 अप्रैल 1891 ई., **महू (मध्य प्रदेश)** में एक दलित परिवार में।\n- **निधन:** दिसंबर 1956 ई., दिल्ली।\n- **तीन प्रमुख प्रेरक व्यक्ति:** **बुद्ध**, **कबीर** और **ज्योतिबा फुले**।\n- **उच्च शिक्षा के सहायक:** **बड़ौदा नरेश** (सयाजीराव गायकवाड़) के प्रोत्साहन पर वे उच्चतर शिक्षा के लिए **न्यूयॉर्क (अमेरिका)** और फिर **लंदन (इंग्लैंड)** गए।\n- **प्रमुख रचनाएँ:** *द कास्ट्स इन इंडिया: देयर मैकेनिज्म*, *जेनेसिस एंड डेवलपमेंट*, *द अनटचेबल्स*, *हू आर दे*, *हू आर शूद्राज*, *बुद्धिज्म एंड कम्युनिज्म*, *बुद्धा एंड हिज धम्मा*, *थॉट्स ऑन लिंग्विस्टिक स्टेट्स*, *द राइज एंड फॉल ऑफ द हिंदू विमेन*, और *एनीहिलेशन ऑफ कास्ट*।\n- **प्रस्तुत पाठ का उद्गम:** यह निबंध आंबेडकर के प्रसिद्ध अंग्रेजी भाषण **एनीहिलेशन ऑफ कास्ट (1936)** के हिंदी रूपांतरण **जातिभेद का उच्छेद** (अनुवादक: **ललई सिंह यादव**) से किंचित् संपादन के साथ लिया गया है। क्रांतिकारी विचारों पर आयोजकों की असहमति के कारण लाहौर का वह सम्मेलन स्थगित हो गया और यह भाषण पढ़ा नहीं जा सका।",
    "concept_md_en": "### Author Biography: Guaranteed Board Facts\n- **Name:** Baba Saheb Dr. Bhimrao Ambedkar (Architect of the Indian Constitution).\n- **Birth & Death:** 14 April 1891, **Mhow (Madhya Pradesh)**; died December 1956, Delhi.\n- **Three Great Inspirations:** **Buddha**, **Kabir**, and **Jyotiba Phule**.\n- **Patron of Higher Studies:** Encouraged by the **Maharaja of Baroda**, he studied in **New York (USA)** and **London (England)**.\n- **Major Works:** *The Castes in India*, *The Untouchables*, *Who Were the Shudras*, *Buddha and His Dhamma*, *The Rise and Fall of the Hindu Women*, and *Annihilation of Caste*.\n- **Origin of This Essay:** Adapted from **Lalai Singh Yadav’s** Hindi translation of *Annihilation of Caste* (1936), originally written for the annual conference of the **Jat-Pat Todak Mandal** in Lahore, which was postponed due to disagreement over his radical critique of caste.",
    "exam_tip_hi": "BSEB में दो प्रश्न लगभग हर साल दोहराए जाते हैं: (1) आंबेडकर के **तीन प्रेरक व्यक्ति** — बुद्ध, कबीर, ज्योतिबा फुले; (2) *एनीहिलेशन ऑफ कास्ट* का हिंदी रूपांतरण किसने किया — **ललई सिंह यादव**।",
    "exam_tip_en": "Two staple BSEB OMR questions: Ambedkar’s three mentors (**Buddha, Kabir, Jyotiba Phule**) and the Hindi translator of *Annihilation of Caste* (**Lalai Singh Yadav**).",
    "glossary_terms": [
      {
        "term_hi": "विडंबना",
        "term_en": "Irony / Paradox",
        "pronunciation_hi": "वि-डं-ब-ना",
        "definition_hi": "उपहास या दुखद विरोधाभास की स्थिति (आधुनिक युग में भी जातिवाद के समर्थकों का होना)।",
        "definition_en": "A tragic irony or mockery — such as educated defenders of caste in the modern age."
      },
      {
        "term_hi": "उच्छेद",
        "term_en": "Annihilation / Eradication",
        "pronunciation_hi": "उच्-छेद",
        "definition_hi": "जड़ से समाप्त कर देना (जातिभेद का उच्छेद)।",
        "definition_en": "Complete uprooting or eradication."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. भीमराव आंबेडकर के तीन प्रमुख प्रेरक व्यक्ति कौन-कौन थे?",
      "q_en": "Who were the three major inspirational figures for Dr. B.R. Ambedkar?",
      "answer_hi": "**बुद्ध, कबीर और ज्योतिबा फुले**।",
      "answer_en": "**Buddha, Kabir, and Jyotiba Phule**."
    }
  },
  {
    "id": "hin1-sec2",
    "order": 2,
    "heading_hi": "2. विडंबना का स्वरूप और जाति प्रथा के आर्थिक-सामाजिक दुष्परिणाम",
    "heading_en": "2. The Nature of Irony & Socio-Economic Evils of the Caste System",
    "analogy_hi": "सोचिए किसी स्कूल की क्रिकेट टीम में बैटिंग, बॉलिंग और कीपिंग खिलाड़ी की प्रतिभा देखकर नहीं बल्कि उसके दादाजी के पेशे के आधार पर बाँटी जाए! न तो अच्छा बल्लेबाज़ खुलकर खेल पाएगा और न ही टीम मैच जीत सकेगी। आंबेडकर ठीक इसी तर्क से दिखाते हैं कि जाति प्रथा **कार्य-कुशलता** बढ़ाती नहीं, बल्कि उसे नष्ट करती है।",
    "analogy_en": "Imagine assigning cricket roles by grandfather’s trade instead of each player’s skill — the team would fail miserably. Ambedkar uses this exact logic to show that caste destroys rather than enhances economic efficiency.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "जाति प्रथा से बेरोजगारी और अकुशलता तक की श्रृंखला",
      "title_en": "Causal Chain: From Caste System to Unemployment & Inefficiency",
      "direction": "TB",
      "steps": [
        {
          "id": "c1",
          "label_hi": "1. जन्म-आधारित पेशा निर्धारण",
          "label_en": "1. Birth-Fixed Occupation",
          "detail_hi": "गर्भधारण के समय ही मनुष्य का पेशा तय कर दिया जाता है",
          "detail_en": "Profession fixed in the womb by parental social status",
          "accent": "indigo"
        },
        {
          "id": "c2",
          "label_hi": "2. पेशा-परिवर्तन पर कठोर रोक",
          "label_en": "2. Ban on Occupational Mobility",
          "detail_hi": "उद्योग-धंधों की तकनीक बदलने पर भी नया पेशा चुनने की अनुमति नहीं",
          "detail_en": "No freedom to switch jobs even when industries change",
          "accent": "amber"
        },
        {
          "id": "c3",
          "label_hi": "3. बेरोजगारी एवं भुखमरी",
          "label_en": "3. Unemployment & Starvation",
          "detail_hi": "हिंदू धर्म की जाति प्रथा पैतृक पेशे से चिपके रहने को बाध्य करती है",
          "detail_en": "Direct and principal cause of unemployment in India",
          "accent": "slate"
        },
        {
          "id": "c4",
          "label_hi": "4. अरुचि, दुर्भावना व टालू काम",
          "label_en": "4. Apathy & Low Efficiency",
          "detail_hi": "दिमाग व दिल का काम से न जुड़ना — आर्थिक विकास में गंभीर बाधा",
          "detail_en": "Heart and mind alienated from forced work, hurting productivity",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "c1",
          "to": "c2",
          "label_hi": "अस्वाभाविक बंधन",
          "label_en": "Rigid restriction"
        },
        {
          "from": "c2",
          "to": "c3",
          "label_hi": "आर्थिक संकट",
          "label_en": "Economic crisis"
        },
        {
          "from": "c3",
          "to": "c4",
          "label_hi": "कार्य-अकुशलता",
          "label_en": "Inefficiency"
        }
      ]
    },
    "concept_md_hi": "### लेखक के प्रमुख तर्क (पाठ के सटीक बिंदुओं के अनुसार)\n1. **आधुनिक युग की विडंबना:** लेखक के लिए सबसे बड़ी विडंबना यह है कि आज के वैज्ञानिक युग में भी **जातिवाद के पोषकों की कमी नहीं है**। इसके समर्थक यह कुतर्क देते हैं कि आधुनिक सभ्य समाज कार्य-कुशलता के लिए श्रम विभाजन को आवश्यक मानता है और जाति प्रथा भी श्रम विभाजन का ही दूसरा रूप है।\n2. **श्रमिकों का अस्वाभाविक विभाजन:** आंबेडकर इस तर्क का खंडन करते हैं। जाति प्रथा केवल **श्रम विभाजन** नहीं, बल्कि **श्रमिकों का अस्वाभाविक विभाजन** भी करती है — वह विभिन्न वर्गों को एक-दूसरे की अपेक्षा **ऊँच-नीच** करार देती है, जो विश्व के किसी अन्य समाज में नहीं पाया जाता।\n3. **रुचि और क्षमता की हत्या:** सच्चा श्रम विभाजन मनुष्य की व्यक्तिगत रुचि (Aptitude) और प्रशिक्षण पर आधारित होना चाहिए। किंतु जाति प्रथा **गर्भधारण के समय ही** माता-पिता के सामाजिक स्तर के अनुसार पेशा निर्धारित कर देती है।\n4. **बेरोजगारी का प्रत्यक्ष कारण:** आधुनिक उद्योगों में प्रक्रियाएँ व तकनीक निरंतर बदलती रहती हैं। यदि व्यक्ति को समय के अनुसार पेशा बदलने की स्वतंत्रता न मिले, तो वह भूखों मरने को विवश हो जाता है। अतः जाति प्रथा भारत में बेरोजगारी का **प्रत्यक्ष एवं प्रमुख कारण** बनी हुई है।\n5. **आर्थिक पहलू से भी हानिकारक:** जब व्यक्ति को अरुचि के साथ केवल विवशता में काम करना पड़े, तो न उसका हृदय उसमें लगता है और न मस्तिष्क — इससे **कम काम करने और टालू प्रवृत्ति** पैदा होती है।",
    "concept_md_en": "### Core Arguments of Dr. Ambedkar\n1. **The Modern Irony (Vidambana):** Even in the modern age, educated defenders justify caste as a benign form of division of labour for efficiency.\n2. **Division of Labourers, Not Just Labour:** Caste does not merely divide tasks; it divides human beings into rigid, graded hierarchies of high and low.\n3. **Pre-Birth Determination:** Instead of cultivating innate talent and interest, caste fixes a person’s livelihood in the womb based on parental status.\n4. **Direct Cause of Unemployment:** Rapid industrial shifts require occupational mobility. By barring people from choosing new professions, caste directly fuels unemployment and starvation.\n5. **Harmful Even Economically:** Forced, unchosen labour produces resentment, evasion (*taalu pravritti*), and chronic inefficiency.",
    "exam_tip_hi": "2-अंकीय प्रश्न *\"जाति प्रथा भारत में बेरोजगारी का एक प्रमुख और प्रत्यक्ष कारण कैसे बनी हुई है?\"* के उत्तर में **\"पेशा बदलने की स्वतंत्रता का अभाव\"** और **\"बदलती औद्योगिक तकनीक\"** — ये दो कीवर्ड अवश्य लिखें।",
    "exam_tip_en": "For the classic 2-mark question on unemployment, always mention **lack of freedom to change occupation** and **changing modern industrial processes**.",
    "glossary_terms": [
      {
        "term_hi": "पोषक",
        "term_en": "Supporter / Patron",
        "pronunciation_hi": "पो-षक",
        "definition_hi": "समर्थन या पालन-पोषण करने वाला (जातिवाद के पोषक)।",
        "definition_en": "One who nurtures, defends, or supports a practice."
      },
      {
        "term_hi": "दुर्भावना",
        "term_en": "Ill-will / Resentment",
        "pronunciation_hi": "दुर्-भाव-ना",
        "definition_hi": "मन में उत्पन्न हीनता, कटुता या बुरे भाव की स्थिति।",
        "definition_en": "Bitterness or hostility caused by forced, demeaning work."
      }
    ],
    "quick_check": {
      "q_hi": "जाति प्रथा मनुष्य का पेशा किस समय ही निर्धारित कर देती है?",
      "q_en": "At what stage does the caste system determine a person’s occupation?",
      "answer_hi": "मनुष्य के **गर्भधारण के समय ही** (जन्म से पूर्व ही) पेशा तय कर दिया जाता है।",
      "answer_en": "At the time of **conception in the womb** (even before birth)."
    }
  },
  {
    "id": "hin1-sec3",
    "order": 3,
    "heading_hi": "3. आंबेडकर का आदर्श समाज: स्वतंत्रता, समता और भ्रातृत्व (सच्चा लोकतंत्र)",
    "heading_en": "3. Ambedkar’s Ideal Society: Liberty, Equality & Fraternity (True Democracy)",
    "analogy_hi": "जैसे एक लोटे में **दूध और पानी** मिल जाने पर उन्हें अलग-अलग नहीं किया जा सकता और वे मिलकर एक स्वादिष्ट एकरूपता बना लेते हैं, वैसे ही बाबा साहेब कहते हैं कि आदर्श समाज का **भाईचारा (भ्रातृत्व)** होना चाहिए — जहाँ एक छोर पर होने वाला परिवर्तन समाज के दूसरे छोर तक बिना रुकावट पहुँचे।",
    "analogy_en": "Just as **milk and water** blend inseparably into a harmonious whole, Ambedkar envisions **fraternity** in an ideal society — an unbroken flow of sympathy and shared progress across all citizens.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "डॉ. आंबेडकर के आदर्श लोकतांत्रिक समाज के तीन स्तंभ",
      "title_en": "Three Pillars of Dr. Ambedkar’s Ideal Democratic Society",
      "caption_hi": "स्वतंत्रता, समता और भ्रातृत्व (दूध-पानी का मिश्रण) = सच्चा लोकतंत्र",
      "caption_en": "Liberty, Equality, and Fraternity (Milk-and-Water Unity) = True Democracy",
      "viewBox": "0 0 640 300",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 268,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "polygon",
          "points": "320,46 120,235 520,235",
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 168,
          "r": 46,
          "fill": "#1E3A8A",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 164,
          "text_hi": "सच्चा लोकतंत्र",
          "text_en": "True Democracy",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 182,
          "text_hi": "(आदर्श समाज)",
          "text_en": "(Ideal Society)",
          "fill": "#DBEAFE",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 225,
          "y": 24,
          "width": 190,
          "height": 34,
          "rx": 8,
          "fill": "#059669",
          "stroke": "#065F46",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 320,
          "y": 46,
          "text_hi": "भ्रातृत्व (दूध-पानी का मेल)",
          "text_en": "Fraternity (Milk & Water)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 42,
          "y": 236,
          "width": 186,
          "height": 36,
          "rx": 8,
          "fill": "#D97706",
          "stroke": "#92400E",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 135,
          "y": 259,
          "text_hi": "स्वतंत्रता (पेशा व गतिशीलता)",
          "text_en": "Liberty (Choice & Mobility)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 412,
          "y": 236,
          "width": 186,
          "height": 36,
          "rx": 8,
          "fill": "#7C3AED",
          "stroke": "#5B21B6",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 505,
          "y": 259,
          "text_hi": "समता (समान अवसर व व्यवहार)",
          "text_en": "Equality (Equal Opportunity)",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### सच्चे लोकतंत्र और आदर्श समाज की परिकल्पना\n- **आदर्श समाज के तीन आधार:** डॉ. आंबेडकर के अनुसार आदर्श समाज **स्वतंत्रता, समता और भ्रातृत्व** पर आधारित होगा।\n- **गतिशीलता (Social Mobility):** आदर्श समाज में इतनी गतिशीलता होनी चाहिए जिससे कोई भी वांछित परिवर्तन समाज के एक छोर से दूसरे छोर तक संचारित हो सके।\n- **भाईचारे का वास्तविक रूप:** भाईचारे का वास्तविक रूप **दूध और पानी के मिश्रण** जैसा होना चाहिए — यही **लोकतंत्र का दूसरा नाम** है।\n- **लोकतंत्र केवल शासन-पद्धति नहीं:** आंबेडकर का प्रसिद्ध वाक्य — *\"लोकतंत्र केवल शासन की एक पद्धति ही नहीं है, लोकतंत्र मूलतः सामूहिक जीवनचर्या की एक रीति तथा समाज के सम्मिलित अनुभवों के आदान-प्रदान का नाम है।\"* इसमें अपने साथियों के प्रति **श्रद्धा एवं सम्मान** का भाव होना आवश्यक है।\n- **समता पर व्यावहारिक दृष्टि:** यद्यपि जन्म, वंश-परंपरा और व्यक्तिगत प्रयास की दृष्टि से सभी मनुष्य पूर्णतः बराबर नहीं होते, फिर भी एक राजनीतिज्ञ के लिए सबके साथ **समान व्यवहार** करना ही व्यावहारिक सिद्धांत है ताकि हर व्यक्ति की उत्तम क्षमता का पूरा उपयोग समाज को मिल सके।",
    "concept_md_en": "### Vision of an Ideal Society & True Democracy\n- **Three Foundations:** Liberty, Equality, and Fraternity.\n- **Dynamic Mobility:** Society must remain fluid so progressive changes flow freely across every stratum.\n- **Milk-and-Water Fraternity:** Brotherhood must be seamless like milk blended with water; this fraternity is another name for democracy.\n- **Democracy as a Way of Life:** Democracy is not merely a form of government — it is primarily a mode of associated living and conjoint communicated experience grounded in mutual respect.\n- **Pragmatic Equality:** Even though individuals differ in heredity and effort, treating everyone equally in opportunity is the only just and practical standard for governance.",
    "exam_tip_hi": "यदि दीर्घ उत्तरीय (5M) प्रश्न आए — *\"डॉ. आंबेडकर की दृष्टि में आदर्श समाज कैसा होगा?\"* — तो चार शीर्षक बनाकर लिखें: (1) तीन स्तंभ, (2) गतिशीलता, (3) दूध-पानी जैसा भ्रातृत्व, (4) लोकतंत्र की परिभाषा। पूरे 5/5 अंक सुनिश्चित हैं!",
    "exam_tip_en": "Structure the 5-mark Ideal Society essay in 4 clear headings: Three Pillars, Mobility, Milk-and-Water Fraternity, and Democracy as Associated Living.",
    "glossary_terms": [
      {
        "term_hi": "भ्रातृत्व",
        "term_en": "Fraternity / Brotherhood",
        "pronunciation_hi": "भ्रा-तृ-त्व",
        "definition_hi": "भाईचारा; समाज के सभी सदस्यों के बीच दूध-पानी जैसा आत्मीय और समान भाव।",
        "definition_en": "Social brotherhood and mutual solidarity across all citizens."
      },
      {
        "term_hi": "गतिशीलता",
        "term_en": "Social Mobility",
        "pronunciation_hi": "ग-ति-शील-ता",
        "definition_hi": "विचारों, अवसरों और परिवर्तनों का समाज के हर वर्ग तक स्वतंत्र रूप से प्रवाहित होना।",
        "definition_en": "Free circulation of ideas, opportunities, and progress across all social strata."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. आंबेडकर के अनुसार सच्चे भाईचारे का वास्तविक रूप कैसा होना चाहिए?",
      "q_en": "According to Dr. Ambedkar, what should true brotherhood resemble?",
      "answer_hi": "**दूध और पानी के मिश्रण** की तरह (और इसी का दूसरा नाम **लोकतंत्र** है)।",
      "answer_en": "Like a **mixture of milk and water** (which is another name for **democracy**)."
    }
  },
  {
    "id": "hin1-sec4",
    "order": 4,
    "heading_hi": "4. सभ्य श्रम विभाजन बनाम जाति प्रथा — तुलनात्मक विश्लेषण एवं भाषा-कौशल",
    "heading_en": "4. Healthy Division of Labour vs. Caste System — Comparative Matrix & Grammar",
    "analogy_hi": "जैसे एक अस्पताल में डॉक्टर, नर्स और फार्मासिस्ट अलग-अलग काम करते हैं पर कोई भी अपनी योग्यता से पढ़ाई करके इनमें से कोई भी पद चुन सकता है — यह **स्वस्थ श्रम विभाजन** है। इसके उलट यदि जन्म से ही किसी को एक ही काम में बाँध दिया जाए, तो वह **जाति प्रथा** है।",
    "analogy_en": "In a hospital, doctors, nurses, and pharmacists specialize by training and choice — that is healthy division of labour. Locking someone into a role at birth is the caste system.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "आधुनिक श्रम विभाजन बनाम जाति प्रथा (बोर्ड तुलनात्मक तालिका)",
      "title_en": "Modern Division of Labour vs. Caste System (Board Comparison Table)",
      "caption_hi": "लघु व दीर्घ उत्तरीय उत्तरों में सीधा प्रयोग करने योग्य अंतर",
      "caption_en": "Key contrasts directly usable in 2M and 5M board answers",
      "headers_hi": [
        "आधार",
        "स्वस्थ श्रम विभाजन",
        "जाति प्रथा (अस्वाभाविक विभाजन)"
      ],
      "headers_en": [
        "Criterion",
        "Healthy Division of Labour",
        "Caste System (Unnatural Division)"
      ],
      "rows": [
        {
          "cells_hi": [
            "निर्धारण का आधार",
            "व्यक्ति की रुचि, योग्यता और प्रशिक्षण",
            "माता-पिता का सामाजिक स्तर व गर्भधारण (जन्म)"
          ],
          "cells_en": [
            "Basis of Assignment",
            "Individual aptitude, interest, and training",
            "Parental status fixed even before birth"
          ]
        },
        {
          "cells_hi": [
            "सामाजिक भाव",
            "समानता और परस्पर सम्मान",
            "श्रमिकों का ऊँच-नीच (स्तरीकृत) विभाजन"
          ],
          "cells_en": [
            "Social Attitude",
            "Equality and mutual dignity of work",
            "Graded hierarchy of high and low labourers"
          ]
        },
        {
          "cells_hi": [
            "पेशा बदलने की छूट",
            "आवश्यकता व रुचि के अनुसार पूर्ण स्वतंत्रता",
            "पैतृक पेशा न बदलने की कठोर सामाजिक बाध्यता"
          ],
          "cells_en": [
            "Occupational Mobility",
            "Full freedom to change trade as needed",
            "Strict prohibition against changing ancestral work"
          ]
        },
        {
          "cells_hi": [
            "आर्थिक प्रभाव",
            "कार्य-कुशलता, नवाचार और उत्पादन में वृद्धि",
            "अरुचि, टालू प्रवृत्ति, बेरोजगारी और गरीबी"
          ],
          "cells_en": [
            "Economic Impact",
            "Boosts efficiency, innovation, and prosperity",
            "Creates apathy, evasion, unemployment, and poverty"
          ]
        }
      ]
    },
    "concept_md_hi": "### पाठ से प्रमुख व्याकरण (भाषा की बात — बोर्ड संभावित)\n- **विलोम शब्द:** सभ्य × असभ्य, स्वाभाविक × अस्वाभाविक, स्वतंत्रता × परतंत्रता, समता × विषमता, निष्क्रिय × सक्रिय, प्रत्यक्ष × अप्रत्यक्ष (परोक्ष), सद्भावना × दुर्भावना।\n- **पर्यायवाची शब्द:** विडंबना = उपहास / व्यंग्य; श्रमिक = मजदूर / कामगार; भ्रातृत्व = भाईचारा / बंधुत्व; निर्धारण = निश्चय / तय करना; दूषित = खराब / मलिन।\n- **समास पहचान (अति महत्वपूर्ण):**\n  - **श्रम-विभाजन** = श्रम का विभाजन (तत्पुरुष समास)\n  - **जाति-प्रथा** = जाति की प्रथा (तत्पुरुष समास)\n  - **ऊँच-नीच** = ऊँच और नीच (द्वंद्व समास)\n  - **दूध-पानी** = दूध और पानी (द्वंद्व समास)\n  - **अस्वाभाविक** = न स्वाभाविक (नञ् तत्पुरुष समास)",
    "concept_md_en": "### Key Chapter Grammar (Bhasha Ki Baat)\n- **Antonyms (Vilom):** Sabhya × Asabhya, Swabhavik × Aswabhavik, Swatantrata × Paratantrata, Samata × Vishamata, Pratyaksha × Apratyaksha.\n- **Synonyms (Paryayvachi):** Vidambana = Mockery/Irony; Shramik = Worker; Bhratritva = Brotherhood.\n- **Samas (Compounds):** Shram-Vibhajan (Tatpurush), Jati-Pratha (Tatpurush), Oonch-Neech (Dvandva), Doodh-Paani (Dvandva), Aswabhavik (Nanj Tatpurush).",
    "exam_tip_hi": "गोधूलि के पीछे दिए \"भाषा की बात\" के **तत्पुरुष और द्वंद्व समास** तथा **उपसर्ग-प्रत्यय** (जैसे *अ+स्वाभाविक*, *विभाज+अन*) सीधे BSEB व्याकरण OMR में पूछे जाते हैं।",
    "exam_tip_en": "Textbook *Bhasha Ki Baat* grammar items (Tatpurush/Dvandva Samas, prefixes, suffixes) appear directly in the BSEB Grammar OMR section.",
    "glossary_terms": [
      {
        "term_hi": "अस्वाभाविक",
        "term_en": "Unnatural",
        "pronunciation_hi": "अ-स्वा-भा-विक",
        "definition_hi": "जो प्रकृति या मनुष्य की सहज रुचि के विरुद्ध हो (अ उपसर्ग + स्वाभाविक)।",
        "definition_en": "Contrary to human nature and natural aptitude."
      },
      {
        "term_hi": "स्तरीकरण",
        "term_en": "Stratification",
        "pronunciation_hi": "स्त-री-क-रण",
        "definition_hi": "समाज को ऊँच-नीच की स्थायी श्रेणियों में बाँटने की व्यवस्था।",
        "definition_en": "Dividing society into permanent graded layers of status."
      }
    ],
    "quick_check": {
      "q_hi": "\"ऊँच-नीच\" और \"श्रम-विभाजन\" में क्रमशः कौन-से समास हैं?",
      "q_en": "Identify the Samas in \"Oonch-Neech\" and \"Shram-Vibhajan\".",
      "answer_hi": "ऊँच-नीच = **द्वंद्व समास** | श्रम-विभाजन = **तत्पुरुष समास**।",
      "answer_en": "Oonch-Neech = **Dvandva Samas** | Shram-Vibhajan = **Tatpurush Samas**."
    }
  },
  {
    "id": "hin1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions & Contextual Explanations",
    "analogy_hi": "बिहार बोर्ड में गद्य खण्ड के लगभग 90% लघु व दीर्घ उत्तरीय प्रश्न सीधे **गोधूलि भाग-2** के पाठ के अंत में दिए **पाठ के साथ** और **पाठ के आस-पास** से पूछे जाते हैं। नीचे हर एक पाठ्यपुस्तक प्रश्न का परीक्षक-स्तरीय सटीक उत्तर दिया गया है।",
    "analogy_en": "Nearly 90% of BSEB prose subjective questions come directly from the end-of-chapter *Paath Ke Saath* exercises in Godhuli Part-2. Master every single textbook solution below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 1 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Chapter 1 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "पाठ्यपुस्तक के सभी 8 मुख्य अभ्यास प्रश्नों के सटीक बोर्ड उत्तर",
      "caption_en": "Concise board-ready solutions to all 8 textbook questions",
      "headers_hi": [
        "क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्र. 1",
            "लेखक किस विडंबना की बात करते हैं? विडंबना का स्वरूप क्या है?",
            "आज के आधुनिक युग में भी जातिवाद के पोषकों की कमी नहीं है। वे इसे कार्य-कुशलता के लिए आवश्यक श्रम विभाजन का रूप बताकर उचित ठहराते हैं।"
          ],
          "cells_en": [
            "Q1",
            "What irony does the author point out?",
            "Even in the modern era, defenders of caste remain abundant and falsely justify caste as a necessary division of labour for efficiency."
          ]
        },
        {
          "cells_hi": [
            "प्र. 2",
            "जातिवाद के पोषक उसके पक्ष में क्या तर्क देते हैं?",
            "वे तर्क देते हैं कि आधुनिक सभ्य समाज कार्य-कुशलता के लिए श्रम विभाजन को आवश्यक मानता है और चूँकि जाति प्रथा श्रम विभाजन का ही रूप है, अतः इसमें कोई बुराई नहीं।"
          ],
          "cells_en": [
            "Q2",
            "What argument do caste supporters give?",
            "They argue that modern civilized society needs division of labour for efficiency, and since caste is a form of division of labour, it is harmless."
          ]
        },
        {
          "cells_hi": [
            "प्र. 3",
            "जातिवाद के पक्ष में दिए गए तर्कों पर लेखक की प्रमुख आपत्तियाँ क्या हैं?",
            "पहली आपत्ति: जाति प्रथा श्रम के साथ श्रमिकों का भी अस्वाभाविक ऊँच-नीच विभाजन करती है। दूसरी: यह रुचि पर नहीं बल्कि जन्म/गर्भधारण पर आधारित है।"
          ],
          "cells_en": [
            "Q3",
            "What are the author’s main objections?",
            "First, caste unnaturally grades labourers as high and low. Second, it fixes work by birth rather than personal aptitude or choice."
          ]
        },
        {
          "cells_hi": [
            "प्र. 4",
            "जाति भारतीय समाज में श्रम विभाजन का स्वाभाविक रूप क्यों नहीं कही जा सकती?",
            "क्योंकि यह मनुष्य की स्वाभाविक रुचि, क्षमता या स्वैच्छिक चयन पर आधारित नहीं है, बल्कि माता-पिता के सामाजिक स्तर से गर्भ में ही पेशा थोप देती है।"
          ],
          "cells_en": [
            "Q4",
            "Why is caste not a natural division of labour?",
            "Because it ignores human aptitude and free choice, forcibly assigning ancestral trades before birth."
          ]
        },
        {
          "cells_hi": [
            "प्र. 5",
            "जाति प्रथा भारत में बेरोजगारी का एक प्रमुख और प्रत्यक्ष कारण कैसे बनी हुई है?",
            "आधुनिक उद्योगों में तकनीक बदलने पर व्यक्ति को पेशा बदलने की आवश्यकता होती है, पर जाति प्रथा इसकी अनुमति न देकर भुखमरी व बेरोजगारी पैदा करती है।"
          ],
          "cells_en": [
            "Q5",
            "How does caste directly cause unemployment?",
            "By forbidding occupational change even when industrial methods evolve, caste forces workers into joblessness and starvation."
          ]
        },
        {
          "cells_hi": [
            "प्र. 6",
            "लेखक आज के उद्योगों में गरीबी और उत्पीड़न से भी बड़ी समस्या किसे मानते हैं और क्यों?",
            "निर्धारित कार्य को अरुचि और विवशता से करने को। इससे मनुष्य का दिल-दिमाग काम में नहीं लगता और टालू प्रवृत्ति व अकुशलता बढ़ती है।"
          ],
          "cells_en": [
            "Q6",
            "What problem is worse than poverty in industries?",
            "Forced, unchosen labour done with apathy and resentment — since neither heart nor mind engages, efficiency collapses."
          ]
        },
        {
          "cells_hi": [
            "प्र. 7",
            "लेखक ने पाठ में किन प्रमुख पहलुओं से जाति प्रथा को एक हानिकारक प्रथा के रूप में दिखाया है?",
            "सामाजिक असमानता (ऊँच-नीच), व्यक्तिगत स्वतंत्रता का हनन, बेरोजगारी, आर्थिक अकुशलता और लोकतांत्रिक बंधुत्व के विनाश के रूप में।"
          ],
          "cells_en": [
            "Q7",
            "Through which dimensions is caste shown harmful?",
            "Social inequality, denial of personal freedom, unemployment, economic inefficiency, and destruction of democratic fraternity."
          ]
        },
        {
          "cells_hi": [
            "प्र. 8",
            "सच्चे लोकतंत्र की स्थापना के लिए लेखक ने किन विशेषताओं को आवश्यक माना है?",
            "स्वतंत्रता, समता और दूध-पानी जैसा भ्रातृत्व, सामाजिक गतिशीलता तथा साथियों के प्रति श्रद्धा व सम्मान का भाव।"
          ],
          "cells_en": [
            "Q8",
            "What traits are vital for true democracy?",
            "Liberty, equality, milk-and-water fraternity, social mobility, and mutual respect among all citizens."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"आर्थिक पहलू से भी जाति प्रथा हानिकारक प्रथा है, क्योंकि यह मनुष्य की स्वाभाविक प्रेरणा, रुचि व आत्मशक्ति को दबाकर उन्हें अस्वाभाविक नियमों में जकड़कर निष्क्रिय बना देती है।\"*\n- **संदर्भ:** प्रस्तुत गद्यांश हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के गद्य खण्ड के पाठ **श्रम विभाजन और जाति प्रथा** से उद्धृत है। इसके लेखक भारतीय संविधान के निर्माता **डॉ. भीमराव आंबेडकर** हैं।\n- **प्रसंग:** इसमें लेखक यह सिद्ध करते हैं कि जाति प्रथा केवल सामाजिक कुरीति ही नहीं, बल्कि देश की आर्थिक प्रगति के लिए भी घातक है।\n- **व्याख्या:** आंबेडकर स्पष्ट करते हैं कि जब कोई व्यक्ति अपनी इच्छा के विरुद्ध केवल जाति के बंधन में बँधकर काम करता है, तो उसकी स्वाभाविक प्रेरणा, रचनात्मक रुचि और आत्मविश्वास कुचल जाते हैं। वह केवल टालू ढंग से काम करता है जिससे उत्पादन घटता है और समाज आर्थिक रूप से पिछड़ जाता है।\n- **विशेष:** तर्कपूर्ण, ओजस्वी एवं विचारप्रधान खड़ी बोली हिंदी का सटीक प्रयोग।",
    "concept_md_en": "### Contextual Explanation (Saprasang Vyakhya — 5-Mark Model)\n**Excerpt:** *\"Even from an economic standpoint, the caste system is harmful because it crushes natural motivation, aptitude, and self-energy, trapping people in unnatural rules.\"*\n- **Reference:** From *Shram Vibhajan aur Jati Pratha* (Godhuli Part-2) by Dr. Bhimrao Ambedkar.\n- **Explanation:** Ambedkar demonstrates that caste is not merely a social wrong but an economic disaster. Forced labour alienates mind and heart from work, breeding apathy and depressing national productivity.",
    "exam_tip_hi": "सप्रसंग व्याख्या में हमेशा 4 स्पष्ट अनुच्छेद लिखें: **संदर्भ** (पुस्तक + पाठ + लेखक), **प्रसंग**, **व्याख्या** और **विशेष** — बिहार बोर्ड में इससे 5 में से 5 अंक पक्के होते हैं।",
    "exam_tip_en": "Always divide *Saprasang Vyakhya* into 4 labelled parts: Reference (*Sandarbha*), Context (*Prasang*), Explanation (*Vyakhya*), and Literary Note (*Vishesh*).",
    "glossary_terms": [
      {
        "term_hi": "सप्रसंग व्याख्या",
        "term_en": "Contextual Explanation",
        "pronunciation_hi": "स-प्र-संग व्या-ख्या",
        "definition_hi": "पाठ व लेखक के संदर्भ सहित किसी अवतरण का गहन भावार्थ और साहित्यिक सौंदर्य स्पष्ट करना।",
        "definition_en": "Structured literary explanation citing book, chapter, author, context, and meaning."
      },
      {
        "term_hi": "आत्मशक्ति",
        "term_en": "Inner Potential / Self-Strength",
        "pronunciation_hi": "आत्-म-शक्-ति",
        "definition_hi": "व्यक्ति की आंतरिक रचनात्मक क्षमता और कार्य-उत्साह।",
        "definition_en": "An individual’s inner creative drive and capability."
      }
    ],
    "quick_check": {
      "q_hi": "सप्रसंग व्याख्या के \"संदर्भ\" भाग में किन तीन बातों का उल्लेख अनिवार्य है?",
      "q_en": "Which three details are mandatory in the Reference (*Sandarbha*) of an explanation?",
      "answer_hi": "(1) **पाठ्यपुस्तक का नाम (गोधूलि भाग-2)**, (2) **पाठ का नाम**, और (3) **लेखक का नाम**।",
      "answer_en": "(1) **Textbook name (Godhuli Part-2)**, (2) **Chapter title**, and (3) **Author name**."
    }
  },
  {
    "id": "hin1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "जैसे किसी मैच से पहले पुराने मैचों के वीडियो देखने से विपक्षी टीम की हर चाल समझ आ जाती है, ठीक वैसे ही **BSEB 2018–2025** के वास्तविक प्रश्नों का यह मास्टर बैंक आपको बताता है कि बोर्ड परीक्षक पाठ 1 से किन सवालों को बार-बार पूछते हैं।",
    "analogy_en": "Just as studying past match footage reveals every opposing tactic, this **BSEB 2018–2025 PYQ Master Bank** highlights the exact questions examiners repeat from Chapter 1.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 1: श्रम विभाजन और जाति प्रथा",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Chapter 1",
      "caption_hi": "OMR वस्तुनिष्ठ एवं विषयनिष्ठ (2M / 5M) सर्वाधिक पुनरावृत्त प्रश्न",
      "caption_en": "Most frequently repeated OMR MCQs and 2M/5M subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2020, 2024 (OMR)",
            "श्रम विभाजन और जाति प्रथा के लेखक कौन हैं और इसकी विधा क्या है?",
            "लेखक: डॉ. भीमराव आंबेडकर | विधा: निबंध (भाषण का संपादित अंश)।"
          ],
          "cells_en": [
            "2018, 2020, 2024 (OMR)",
            "Who wrote Shram Vibhajan aur Jati Pratha and what is its genre?",
            "Author: Dr. Bhimrao Ambedkar | Genre: Essay (adapted speech)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "डॉ. भीमराव आंबेडकर का जन्म कब और कहाँ हुआ था?",
            "14 अप्रैल 1891 ई., महू (मध्य प्रदेश) में।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "When and where was Dr. B.R. Ambedkar born?",
            "14 April 1891 in Mhow, Madhya Pradesh."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023 (OMR)",
            "एनीहिलेशन ऑफ कास्ट का हिंदी रूपांतरण किसने किया?",
            "ललई सिंह यादव ने।"
          ],
          "cells_en": [
            "2021, 2023 (OMR)",
            "Who translated Annihilation of Caste into Hindi?",
            "Lalai Singh Yadav."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (OMR)",
            "मुख नायक क्या है और द कास्ट्स इन इंडिया किसकी रचना है?",
            "मुख नायक: पत्रिका | द कास्ट्स इन इंडिया: डॉ. भीमराव आंबेडकर की रचना।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (OMR)",
            "What is Mooknayak and who wrote The Castes in India?",
            "Mooknayak: Journal/Periodical | The Castes in India: Dr. B.R. Ambedkar."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2024 (OMR)",
            "आंबेडकर के अनुसार आदर्श समाज किस पर आधारित होगा और भाईचारा कैसा हो?",
            "स्वतंत्रता, समता और भ्रातृत्व पर; भाईचारा दूध और पानी के मिश्रण जैसा।"
          ],
          "cells_en": [
            "2019, 2022, 2024 (OMR)",
            "What is the basis of an ideal society and true brotherhood?",
            "Liberty, Equality, and Fraternity; brotherhood like milk and water mixed."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024 (2M)",
            "जाति प्रथा भारत में बेरोजगारी का प्रत्यक्ष व प्रमुख कारण कैसे बनी है?",
            "तकनीक बदलने पर भी पेशा बदलने की छूट न मिलने से लोग भूखों मरने व बेरोजगार होने को बाध्य होते हैं।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (2M)",
            "How does caste directly cause unemployment in India?",
            "By prohibiting occupational switches during industrial shifts, it creates chronic unemployment."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "डॉ. आंबेडकर के आदर्श समाज की परिकल्पना का वर्णन करें।",
            "स्वतंत्रता, समता, भ्रातृत्व (दूध-पानी मेल), गतिशीलता और लोकतांत्रिक सम्मान का विस्तृत चित्रण।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Describe Dr. Ambedkar’s vision of an ideal society.",
            "Detailed exposition of Liberty, Equality, Milk-and-Water Fraternity, mobility, and democratic respect."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB परीक्षक द्वारा प्रयुक्त उच्च-आवृत्ति 2-अंकीय व 5-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2022, 2024 (2 अंक):** *लेखक किस विडंबना की बात करते हैं?*\n   - **मॉडल उत्तर:** लेखक डॉ. भीमराव आंबेडकर के अनुसार इस आधुनिक युग में भी जातिवाद के पोषकों की कमी नहीं है — यही सबसे बड़ी विडंबना है। वे कार्य-कुशलता के नाम पर जाति प्रथा को श्रम विभाजन का रूप बताकर उचित ठहराते हैं, जबकि यह श्रमिकों का अस्वाभाविक विभाजन है।\n2. **BSEB 2021, 2025 (2 अंक):** *आंबेडकर के अनुसार लोकतंत्र क्या है?*\n   - **मॉडल उत्तर:** आंबेडकर के अनुसार लोकतंत्र केवल शासन की एक पद्धति नहीं है, बल्कि यह मूलतः सामूहिक जीवनचर्या की एक रीति तथा समाज के सम्मिलित अनुभवों के आदान-प्रदान का नाम है। इसमें सभी नागरिकों के प्रति श्रद्धा और सम्मान का भाव अनिवार्य है।",
    "concept_md_en": "### High-Frequency Examiner Model Answers (2M PYQs)\n1. **BSEB 2022, 2024 (2M):** *What irony does the author highlight?*\n   - **Model Answer:** Dr. Ambedkar observes that even in the modern era, defenders of caste abound who disguise graded caste inequality as an efficient division of labour.\n2. **BSEB 2021, 2025 (2M):** *What is democracy according to Ambedkar?*\n   - **Model Answer:** Democracy is not merely a form of government, but a mode of associated living and shared experience rooted in mutual respect.",
    "exam_tip_hi": "परीक्षा में **बड़ौदा नरेश** (उच्च शिक्षा हेतु प्रोत्साहन), **लाहौर 1936** (जात-पात तोड़क मंडल), और **21 खण्ड** (बाबा साहेब संपूर्ण वाङ्मय) — इन तीनों तथ्यों को अंतिम रिवीजन में ज़रूर दोहराएँ।",
    "exam_tip_en": "Revise these three topper OMR facts before the exam: **Maharaja of Baroda**, **Lahore 1936**, and **21 volumes** of Ambedkar’s complete works.",
    "glossary_terms": [
      {
        "term_hi": "वाङ्मय",
        "term_en": "Complete Literary Works",
        "pronunciation_hi": "वाङ्-मय",
        "definition_hi": "किसी महान विचारक या लेखक के संपूर्ण लिखित व संकलित ग्रंथ (आंबेडकर के 21 खण्ड)।",
        "definition_en": "Collected works of a scholar or author (Ambedkar’s 21 volumes)."
      },
      {
        "term_hi": "जीवनचर्या",
        "term_en": "Way of Living",
        "pronunciation_hi": "जी-वन-चर्-या",
        "definition_hi": "समाज में साथ मिलकर जीने की सामूहिक रीति और व्यवहार।",
        "definition_en": "Collective mode of daily social living."
      }
    ],
    "quick_check": {
      "q_hi": "भारत सरकार के कल्याण मंत्रालय ने बाबा साहेब आंबेडकर का संपूर्ण वाङ्मय कितने खण्डों में प्रकाशित किया है?",
      "q_en": "In how many volumes has the Government of India published Dr. Ambedkar’s complete works?",
      "answer_hi": "**21 खण्डों** में।",
      "answer_en": "In **21 volumes**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "जन्म व निधन",
      "fact_hi": "जन्म: 14 अप्रैल 1891 (महू, म.प्र.) | निधन: दिसंबर 1956 (दिल्ली)।",
      "fact_en": "Born 14 April 1891 (Mhow, MP) | Died Dec 1956 (Delhi)."
    },
    {
      "tag": "मूल स्रोत व अनुवादक",
      "fact_hi": "एनीहिलेशन ऑफ कास्ट (1936, लाहौर) | हिंदी रूपांतरण: ललई सिंह यादव।",
      "fact_en": "Annihilation of Caste (1936, Lahore) | Hindi translation: Lalai Singh Yadav."
    },
    {
      "tag": "तीन प्रेरक व्यक्ति",
      "fact_hi": "बुद्ध, कबीर और ज्योतिबा फुले।",
      "fact_en": "Buddha, Kabir, and Jyotiba Phule."
    },
    {
      "tag": "आदर्श समाज सूत्र",
      "fact_hi": "स्वतंत्रता + समता + भ्रातृत्व (दूध और पानी का मिश्रण) = सच्चा लोकतंत्र।",
      "fact_en": "Liberty + Equality + Fraternity (milk & water) = True Democracy."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "छात्र इस पाठ की विधा को \"कहानी\" लिख देते हैं।",
      "mistake_en": "Students mistakenly label this chapter as a story.",
      "fix_hi": "स्पष्ट याद रखें: **श्रम विभाजन और जाति प्रथा** की विधा **निबंध** (भाषण का अंश) है।",
      "fix_en": "Remember: *Shram Vibhajan aur Jati Pratha* is an **Essay** (adapted speech)."
    },
    {
      "mistake_hi": "आंबेडकर का जन्म-स्थान महू (म.प्र.) के बजाय महाराष्ट्र लिख देना।",
      "mistake_en": "Confusing Mhow (Madhya Pradesh) with Maharashtra.",
      "fix_hi": "सही जन्म-स्थान: **महू (मध्य प्रदेश)** — 14 अप्रैल 1891।",
      "fix_en": "Exact birthplace: **Mhow, Madhya Pradesh** (14 April 1891)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "जाति प्रथा और बेरोजगारी का प्रत्यक्ष संबंध",
      "topic_en": "Caste System as Direct Cause of Unemployment",
      "years": [
        "2018",
        "2021",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "आंबेडकर के आदर्श समाज व लोकतंत्र की परिकल्पना",
      "topic_en": "Ambedkar’s Ideal Democratic Society",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch1',
  2,
  'छात्र डॉ. आंबेडकर के निबंध का शुद्ध वाचन कर सकेंगे, स्वस्थ श्रम विभाजन और जाति प्रथा में अंतर स्पष्ट करेंगे, बेरोजगारी के कारण समझाएँगे और 2M/5M बोर्ड उत्तर लिखेंगे।',
  'Students will read the essay accurately, distinguish healthy division of labour from caste, explain its link to unemployment, and write structured 2M/5M board answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "आदर्श वाचन, लेखक परिचय एवं जाति प्रथा के दोष",
    "phase_en": "Model Reading, Author Intro & Critique of Caste",
    "teacher_action_hi": "शिक्षक पाठ के प्रथम भाग का स्पष्ट उच्चारण के साथ सस्वर वाचन करें। ब्लैकबोर्ड पर 14 अप्रैल 1891 (महू), 1936 (एनीहिलेशन ऑफ कास्ट), ललई सिंह यादव और तीन प्रेरक व्यक्तियों का चार्ट बनाएँ।",
    "teacher_action_en": "Conduct model reading of Part 1. Write the biographical box (1891 Mhow, 1936 Lahore, Lalai Singh Yadav, 3 mentors) on the blackboard.",
    "student_check_hi": "तीन छात्रों से पूछें: \"जाति प्रथा को श्रम विभाजन क्यों नहीं कहा जा सकता?\" और \"इसके तीन प्रेरक व्यक्ति कौन थे?\"",
    "student_check_en": "Cold-call 3 students: Why is caste not true division of labour? Name Ambedkar’s 3 inspirations."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "आदर्श समाज, सप्रसंग व्याख्या व पाठ्यपुस्तक प्रश्नोत्तर अभ्यास",
    "phase_en": "Ideal Society, Contextual Explanation & Exercise Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर स्वतंत्रता-समता-भ्रातृत्व का त्रिकोण बनाकर दूध-पानी का उदाहरण समझाएँ। इसके बाद \"जाति प्रथा व बेरोजगारी\" (2M) तथा सप्रसंग व्याख्या (5M) का उत्तर-लेखन अभ्यास कराएँ।",
    "teacher_action_en": "Draw the Liberty-Equality-Fraternity triangle with the milk-and-water analogy. Guide written practice on the 2M unemployment question and 5M explanation.",
    "student_check_hi": "प्रत्येक छात्र से आदर्श समाज के तीन स्तंभ और लोकतंत्र की एक-वाक्य परिभाषा कॉपी में लिखवाकर जाँचें।",
    "student_check_en": "Verify every student’s notebook entry on the three pillars and Ambedkar’s definition of democracy."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — श्रम विभाजन और जाति प्रथा",
    "heading_en": "Blackboard Master Box — Chapter 1",
    "points_hi": [
      "लेखक: डॉ. भीमराव आंबेडकर | विधा: निबंध | जन्म: 14 अप्रैल 1891 (महू, म.प्र.)",
      "मूल भाषण: एनीहिलेशन ऑफ कास्ट (1936, लाहौर) | अनुवादक: ललई सिंह यादव",
      "तीन प्रेरक व्यक्ति: बुद्ध, कबीर, ज्योतिबा फुले | संपूर्ण वाङ्मय: 21 खण्ड",
      "आदर्श समाज = स्वतंत्रता + समता + भ्रातृत्व (दूध-पानी का मिश्रण) = सच्चा लोकतंत्र"
    ],
    "points_en": [
      "Author: Dr. B.R. Ambedkar | Genre: Essay | Born: 14 April 1891 (Mhow, MP)",
      "Source: Annihilation of Caste (1936, Lahore) | Translator: Lalai Singh Yadav",
      "3 Inspirations: Buddha, Kabir, Jyotiba Phule | Complete Works: 21 Volumes",
      "Ideal Society = Liberty + Equality + Fraternity (Milk & Water) = True Democracy"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "रुचि बनाम जन्म — 5-मिनट संवाद गतिविधि",
    "title_en": "Aptitude vs. Birth — 5-Min Classroom Dialogue",
    "materials_hi": "केवल चॉक और ब्लैकबोर्ड (दो कॉलम: \"मेरी रुचि का पेशा\" और \"समाज को लाभ\")",
    "materials_en": "Chalkboard with two columns: Chosen Career & Social Benefit",
    "steps_hi": "कक्षा के 6 छात्रों से पूछें कि वे बड़े होकर क्या बनना चाहते हैं (शिक्षक, डॉक्टर, कृषि वैज्ञानिक, कलाकार आदि)। दिखाएँ कि रुचि के अनुसार पेशा चुनने से उत्साह और कार्य-कुशलता कैसे बढ़ती है।",
    "steps_en": "Ask 6 students their dream profession and discuss how freedom of choice boosts motivation and social efficiency."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "डॉ. भीमराव आंबेडकर के जीवन के 6 मुख्य तथ्य और पाठ के 6 कठिन शब्दों के अर्थ कॉपी में लिखें।",
    "task_en": "Write 6 biographical facts on Dr. Ambedkar and 6 glossary definitions."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के प्रश्न 1, 3 और 5 के 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers for textbook questions 1, 3, and 5."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"डॉ. आंबेडकर के आदर्श समाज की परिकल्पना\" विषय पर 150 शब्दों में 5-अंकीय मॉडल उत्तर तैयार करें।",
    "task_en": "Draft a 150-word 5-mark essay on Dr. Ambedkar’s ideal society."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि आंबेडकर हर प्रकार के श्रम विभाजन के विरोधी हैं।",
    "misconception_en": "Students think Ambedkar opposes all division of labour.",
    "correction_hi": "स्पष्ट करें कि आंबेडकर रुचि और योग्यता पर आधारित आधुनिक श्रम विभाजन के समर्थक हैं; वे केवल जन्म-आधारित ऊँच-नीच जाति प्रथा के विरोधी हैं।",
    "correction_en": "Clarify that Ambedkar supports skill-based modern division of labour, opposing only birth-based graded caste."
  },
  {
    "misconception_hi": "छात्र लाहौर सम्मेलन के बारे में सोचते हैं कि आंबेडकर ने वहाँ यह भाषण पढ़ा था।",
    "misconception_en": "Students assume the speech was actually delivered in Lahore.",
    "correction_hi": "बताएँ कि क्रांतिकारी विचारों पर आयोजकों की असहमति से सम्मेलन स्थगित हो गया और यह भाषण पढ़ा न जा सका, बाद में पुस्तिका रूप में छपा।",
    "correction_en": "Clarify that organizers postponed the 1936 conference, so the undelivered address was published as a booklet."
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
    '10000016-0001-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'लेखक व स्रोत फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'डॉ. भीमराव आंबेडकर के जन्म, मूल भाषण और हिंदी अनुवादक को याद करें।',
    'Recall Dr. Ambedkar’s birth details, source speech, and Hindi translator.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "श्रम विभाजन और जाति प्रथा — लेखक, जन्म-तिथि/स्थान, मूल अंग्रेजी भाषण और हिंदी अनुवादक बताएँ।",
  "front_en": "Shram Vibhajan aur Jati Pratha — Author, birth, original English speech, and Hindi translator.",
  "back_hi": "लेखक: डॉ. भीमराव आंबेडकर · जन्म: 14 अप्रैल 1891, महू (म.प्र.) · मूल भाषण: एनीहिलेशन ऑफ कास्ट (1936, लाहौर) · हिंदी अनुवादक: ललई सिंह यादव।",
  "back_en": "Author: Dr. B.R. Ambedkar · Born: 14 April 1891, Mhow (MP) · Source: Annihilation of Caste (1936, Lahore) · Hindi translator: Lalai Singh Yadav.",
  "pronunciation_hi": "ए-नी-हि-ले-शन ऑ-फ़ कास्ट · ल-लई सिंह या-दव",
  "mnemonic_hi": "ट्रिक: 1891 महू → 1936 लाहौर → ललई सिंह यादव (अनुवादक)!",
  "mnemonic_en": "Tip: 1891 Mhow -> 1936 Lahore -> Lalai Singh Yadav!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'आदर्श समाज फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'डॉ. आंबेडकर के तीन प्रेरक व्यक्ति और आदर्श समाज के तीन स्तंभ क्या हैं?',
    'Recall Ambedkar’s three mentors and the three pillars of his ideal society.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आंबेडकर के 3 प्रेरक व्यक्ति + आदर्श समाज के 3 स्तंभ + भाईचारे की उपमा बताएँ।",
  "front_en": "Ambedkar’s 3 mentors + 3 pillars of an ideal society + metaphor for brotherhood.",
  "back_hi": "तीन प्रेरक: बुद्ध, कबीर, ज्योतिबा फुले · तीन स्तंभ: स्वतंत्रता, समता, भ्रातृत्व · भाईचारे की उपमा: दूध और पानी का मिश्रण (सच्चा लोकतंत्र)।",
  "back_en": "3 Mentors: Buddha, Kabir, Jyotiba Phule · 3 Pillars: Liberty, Equality, Fraternity · Metaphor: Milk and water mixed.",
  "pronunciation_hi": "स्व-तं-त्र-ता · स-म-ता · भ्रा-तृ-त्व",
  "mnemonic_hi": "याद रखें: \"बु-क-ज्यो\" (बुद्ध-कबीर-ज्योतिबा) और \"स्व-स-भ्रा\" (स्वतंत्रता-समता-भ्रातृत्व)!",
  "mnemonic_en": "Remember: Buddha-Kabir-Jyotiba & Liberty-Equality-Fraternity!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'तथ्य मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के तथ्यों को स्तंभ B के सही उत्तर से मिलाएँ:',
    'Match each item in Column A with its correct counterpart in Column B:',
    NULL, NULL,
    'आंबेडकर की जीवनी और पाठ के मुख्य प्रतीकों का मिलान करें।', 'Pair biographical details and core concepts from Chapter 1.',
    'महू = जन्मस्थान, ललई सिंह यादव = हिंदी रूपांतरण, दूध-पानी = भाईचारा, 21 खण्ड = संपूर्ण वाङ्मय।', 'Each factual pair accurately reflects Chapter 1 of Godhuli Part-2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पाठ 1 के सही जोड़े मिलाएँ",
  "instruction_en": "Match the Chapter 1 facts accurately",
  "pairs": [
    {
      "id": "h1-m1",
      "left_hi": "महू (मध्य प्रदेश)",
      "left_en": "Mhow (Madhya Pradesh)",
      "right_hi": "डॉ. आंबेडकर का जन्मस्थान (1891)",
      "right_en": "Birthplace of Dr. Ambedkar (1891)"
    },
    {
      "id": "h1-m2",
      "left_hi": "ललई सिंह यादव",
      "left_en": "Lalai Singh Yadav",
      "right_hi": "एनीहिलेशन ऑफ कास्ट के हिंदी अनुवादक",
      "right_en": "Hindi translator of Annihilation of Caste"
    },
    {
      "id": "h1-m3",
      "left_hi": "दूध और पानी का मिश्रण",
      "left_en": "Mixture of milk and water",
      "right_hi": "भाईचारे का वास्तविक रूप (लोकतंत्र)",
      "right_en": "True form of fraternity (democracy)"
    },
    {
      "id": "h1-m4",
      "left_hi": "बाबा साहेब संपूर्ण वाङ्मय",
      "left_en": "Collected Works of Ambedkar",
      "right_hi": "21 खण्डों में प्रकाशित",
      "right_en": "Published in 21 volumes"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'आदर्श समाज की सटीक पंक्ति को सही क्रम में सजाएँ:',
    'Arrange the statement on Ambedkar’s ideal society in exact order:',
    NULL, NULL,
    '"आदर्श समाज" से प्रारंभ करें और "आधारित होगा" पर समाप्त करें।', 'Start with "आदर्श समाज" and finish with "आधारित होगा".',
    'सही वाक्य: "आदर्श समाज स्वतंत्रता समता और भ्रातृत्व पर आधारित होगा"।', 'Correct sentence: "आदर्श समाज स्वतंत्रता समता और भ्रातृत्व पर आधारित होगा".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आंबेडकर के आदर्श समाज के तीन स्तंभ वाला वाक्य बनाएँ",
  "prompt_en": "Assemble the sentence on the three pillars of an ideal society",
  "grammar_formula": "कर्ता (आदर्श समाज) + आधार-शब्द (स्वतंत्रता समता और भ्रातृत्व पर) + क्रिया (आधारित होगा)",
  "tokens": [
    "आदर्श",
    "समाज",
    "स्वतंत्रता",
    "समता",
    "और",
    "भ्रातृत्व",
    "पर",
    "आधारित",
    "होगा"
  ],
  "distractors": [
    "जातिवाद",
    "असमानता"
  ],
  "correct_sentence": "आदर्श समाज स्वतंत्रता समता और भ्रातृत्व पर आधारित होगा",
  "pronunciation_hi": "आ-दर्श स-माज स्व-तं-त्र-ता स-म-ता औ-र भ्रा-तृ-त्व पर आ-धा-रित हो-गा"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'भाईचारे की उपमा वाला प्रमुख वाक्य सही क्रम में जोड़ें:',
    'Assemble the key textbook sentence describing true brotherhood:',
    NULL, NULL,
    '"भाईचारे का" से प्रारंभ कर "होना चाहिए" पर समाप्त करें।', 'Begin with "भाईचारे का" and end with "होना चाहिए".',
    'सही क्रम: "भाईचारे का वास्तविक रूप दूध और पानी के मिश्रण जैसा होना चाहिए"।', 'Exact sentence: "भाईचारे का वास्तविक रूप दूध और पानी के मिश्रण जैसा होना चाहिए".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "भाईचारे के वास्तविक रूप का सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence on true fraternity",
  "grammar_formula": "संज्ञा-पदबंध (भाईचारे का वास्तविक रूप) + उपमा (दूध और पानी के मिश्रण जैसा) + क्रिया",
  "tokens": [
    "भाईचारे",
    "का",
    "वास्तविक",
    "रूप",
    "दूध",
    "और",
    "पानी",
    "के",
    "मिश्रण",
    "जैसा",
    "होना",
    "चाहिए"
  ],
  "distractors": [
    "तेल",
    "अलग"
  ],
  "correct_sentence": "भाईचारे का वास्तविक रूप दूध और पानी के मिश्रण जैसा होना चाहिए",
  "pronunciation_hi": "भा-ई-चा-रे का वा-स्त-विक रूप दूध औ-र पा-नी के मि-श्रण जै-सा हो-ना चा-हि-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2024',
    'BSEB 2-अंकीय प्रश्न "जाति प्रथा श्रम विभाजन का स्वाभाविक रूप क्यों नहीं है?" के लिए 2/2 अंक दिलाने वाला सर्वोत्तम उत्तर चुनें:',
    'Choose the best BSEB 2-mark answer for "Why is caste not a natural division of labour?"',
    NULL, NULL,
    'वह उत्तर चुनें जिसमें रुचि/क्षमता की उपेक्षा और जन्म-आधारित बाध्यता दोनों बिंदु स्पष्ट हों।', 'Select the answer combining both denial of aptitude and birth-based coercion.',
    'जाति प्रथा व्यक्ति की रुचि पर आधारित न होकर गर्भधारण के समय ही पेशा थोप देती है और श्रमिकों का ऊँच-नीच विभाजन करती है — यही पूर्ण 2-अंकीय उत्तर है।', 'Explaining birth-based assignment, denial of aptitude, and graded hierarchy earns full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर-पुस्तिका जाँच: श्रम विभाजन बनाम जाति प्रथा (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Division of Labour vs. Caste (2 Marks)",
  "prompt_hi": "बिहार बोर्ड के परीक्षक किस उत्तर को पूरे 2/2 अंक देंगे?",
  "prompt_en": "Which student response earns full 2/2 marks from a BSEB examiner?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "जाति प्रथा मनुष्य की रुचि व क्षमता पर आधारित न होकर गर्भधारण के समय ही पैतृक पेशा तय कर देती है और श्रमिकों का ऊँच-नीच विभाजन करती है।",
      "label_en": "Caste ignores personal aptitude and fixes ancestral occupations before birth while grading labourers into high and low hierarchies."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "जाति प्रथा केवल गाँवों में होती है, शहरों के आधुनिक कारखानों में इसका कोई प्रभाव नहीं पड़ता।",
      "label_en": "Caste exists only in villages and has no effect on modern factories."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि डॉ. आंबेडकर हर प्रकार के श्रम विभाजन और विशेषज्ञता के पूरी तरह विरुद्ध थे।",
      "label_en": "Because Dr. Ambedkar completely opposed every form of modern specialization."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "जाति प्रथा से कार्य-कुशलता बहुत बढ़ती है, बस उसमें वेतन थोड़ा कम मिलता है।",
      "label_en": "Caste greatly increases efficiency and only slightly reduces wages."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'लेखक व जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'डॉ. भीमराव आंबेडकर का जन्म किस राज्य में हुआ था?',
    'In which state was Dr. Bhimrao Ambedkar born?',
    $json$[{"key":"A","text_hi":"महाराष्ट्र","text_en":"Maharashtra"},{"key":"B","text_hi":"मध्य प्रदेश","text_en":"Madhya Pradesh"},{"key":"C","text_hi":"बिहार","text_en":"Bihar"},{"key":"D","text_hi":"उत्तर प्रदेश","text_en":"Uttar Pradesh"}]$json$::jsonb, 'B',
    'उनका जन्म 14 अप्रैल 1891 को महू नामक स्थान पर हुआ था।', 'He was born on 14 April 1891 in Mhow.',
    'डॉ. भीमराव आंबेडकर का जन्म 14 अप्रैल 1891 को महू (मध्य प्रदेश) में हुआ था।', 'Dr. Bhimrao Ambedkar was born in Mhow, Madhya Pradesh, on 14 April 1891.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'हिंदी रूपांतरणकर्ता', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'आंबेडकर के भाषण "एनीहिलेशन ऑफ कास्ट" का हिंदी रूपांतरण किसने किया?',
    'Who translated Ambedkar’s speech "Annihilation of Caste" into Hindi?',
    $json$[{"key":"A","text_hi":"ललई सिंह यादव","text_en":"Lalai Singh Yadav"},{"key":"B","text_hi":"किशोरीलाल","text_en":"Kishorilal"},{"key":"C","text_hi":"मोहन वाजपेयी","text_en":"Mohan Vajpeyi"},{"key":"D","text_hi":"भवानी शंकर त्रिवेदी","text_en":"Bhawani Shankar Trivedi"}]$json$::jsonb, 'A',
    'गोधूलि पाठ 1 के परिचय में "जातिभेद का उच्छेद" अनुवादक का नाम देखें।', 'Recall the translator of "Jatibhed Ka Uchchhed" in Chapter 1.',
    'ललई सिंह यादव ने "एनीहिलेशन ऑफ कास्ट" का हिंदी रूपांतरण "जातिभेद का उच्छेद" नाम से किया।', 'Lalai Singh Yadav translated Annihilation of Caste into Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'पाठ की विधा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"श्रम विभाजन और जाति प्रथा" पाठ की साहित्यिक विधा क्या है?',
    'What is the literary genre of "Shram Vibhajan aur Jati Pratha"?',
    $json$[{"key":"A","text_hi":"कहानी","text_en":"Short Story"},{"key":"B","text_hi":"साक्षात्कार","text_en":"Interview"},{"key":"C","text_hi":"निबंध","text_en":"Essay"},{"key":"D","text_hi":"व्यक्तिचित्र","text_en":"Biographical Sketch"}]$json$::jsonb, 'C',
    'यह विचारप्रधान गद्य रचना है जो एक भाषण से संपादित की गई है।', 'It is a reflective prose composition adapted from an address.',
    'गोधूलि भाग-2 में "श्रम विभाजन और जाति प्रथा" को निबंध विधा के अंतर्गत रखा गया है।', 'Godhuli Part-2 classifies this chapter as an essay.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'आंबेडकर के प्रेरक व्यक्ति', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'डॉ. भीमराव आंबेडकर के चिंतन और रचनात्मकता के मुख्यतः कितने प्रेरक व्यक्ति रहे?',
    'How many principal inspirational figures shaped Dr. Ambedkar’s thought?',
    $json$[{"key":"A","text_hi":"पाँच","text_en":"Five"},{"key":"B","text_hi":"आठ","text_en":"Eight"},{"key":"C","text_hi":"दस","text_en":"Ten"},{"key":"D","text_hi":"तीन (बुद्ध, कबीर, ज्योतिबा फुले)","text_en":"Three (Buddha, Kabir, Jyotiba Phule)"}]$json$::jsonb, 'D',
    'बुद्ध, कबीर और ज्योतिबा फुले की संख्या गिनें।', 'Count Buddha, Kabir, and Jyotiba Phule.',
    'डॉ. आंबेडकर के चिंतन के तीन प्रमुख प्रेरक व्यक्ति थे — बुद्ध, कबीर और ज्योतिबा फुले।', 'Three figures inspired him deeply: Buddha, Kabir, and Jyotiba Phule.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'आर्थिक कारण और बेरोजगारी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'भारत में बेरोजगारी का एक प्रमुख एवं प्रत्यक्ष कारण क्या बना हुआ है?',
    'What remains a principal and direct cause of unemployment in India according to the essay?',
    $json$[{"key":"A","text_hi":"जाति प्रथा","text_en":"The caste system"},{"key":"B","text_hi":"सती प्रथा","text_en":"Sati system"},{"key":"C","text_hi":"दहेज प्रथा","text_en":"Dowry system"},{"key":"D","text_hi":"बाल विवाह प्रथा","text_en":"Child marriage"}]$json$::jsonb, 'A',
    'वह प्रथा जो उद्योगों की बदलती तकनीक के अनुसार पेशा बदलने की अनुमति नहीं देती।', 'The system that prohibits changing ancestral trades despite industrial change.',
    'जाति प्रथा पैतृक पेशा बदलने की छूट न देकर भारत में बेरोजगारी का प्रमुख व प्रत्यक्ष कारण बनी हुई है।', 'By restricting occupational mobility, caste directly fuels unemployment in India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'भाईचारे की उपमा', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2021',
    'डॉ. आंबेडकर के अनुसार सच्चे भाईचारे का वास्तविक रूप कैसा होता है?',
    'According to Dr. Ambedkar, what is the true form of brotherhood like?',
    $json$[{"key":"A","text_hi":"दूध और शक्कर के मिश्रण की तरह","text_en":"Like milk and sugar mixed"},{"key":"B","text_hi":"दूध और पानी के मिश्रण की तरह","text_en":"Like milk and water mixed"},{"key":"C","text_hi":"तिल और तंडुल के मिश्रण की तरह","text_en":"Like sesame and rice mixed"},{"key":"D","text_hi":"पानी और नमक के मिश्रण की तरह","text_en":"Like water and salt mixed"}]$json$::jsonb, 'B',
    'अविभाज्य एकरूपता दर्शाने वाली प्रसिद्ध पारंपरिक उपमा।', 'Recall the traditional simile for seamless unity.',
    'आंबेडकर लिखते हैं कि भाईचारे का वास्तविक रूप दूध और पानी के मिश्रण की तरह होना चाहिए, और इसी का दूसरा नाम लोकतंत्र है।', 'Ambedkar compares true fraternity to a blend of milk and water.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'रचना और पत्रिका पहचान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'डॉ. भीमराव आंबेडकर द्वारा संपादित "मूकनायक" क्या है?',
    'What was "Mooknayak" associated with Dr. Bhimrao Ambedkar?',
    $json$[{"key":"A","text_hi":"अखबार का संपादकीय संग्रह","text_en":"Editorial anthology"},{"key":"B","text_hi":"उपन्यास","text_en":"Novel"},{"key":"C","text_hi":"कहानी-संग्रह","text_en":"Short-story collection"},{"key":"D","text_hi":"पत्रिका","text_en":"Periodical / Journal"}]$json$::jsonb, 'D',
    '1920 में वंचित समाज की आवाज़ उठाने हेतु प्रारंभ किया गया पाक्षिक प्रकाशन।', 'A fortnightly publication launched in 1920 to voice marginalized perspectives.',
    '"मूकनायक" डॉ. भीमराव आंबेडकर द्वारा प्रारंभ की गई एक प्रसिद्ध पत्रिका है।', 'Mooknayak was a famous periodical started by Dr. B.R. Ambedkar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'उच्च शिक्षा के प्रोत्साहक', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2022',
    'डॉ. भीमराव आंबेडकर किसके प्रोत्साहन पर उच्चतर शिक्षा के लिए न्यूयॉर्क और लंदन गए?',
    'With whose encouragement did Dr. Ambedkar go to New York and London for higher studies?',
    $json$[{"key":"A","text_hi":"मैसूर नरेश","text_en":"Maharaja of Mysore"},{"key":"B","text_hi":"काशी नरेश","text_en":"Maharaja of Kashi"},{"key":"C","text_hi":"बड़ौदा नरेश","text_en":"Maharaja of Baroda"},{"key":"D","text_hi":"दरभंगा नरेश","text_en":"Maharaja of Darbhanga"}]$json$::jsonb, 'C',
    'गुजरात की एक प्रसिद्ध रियासत के प्रगतिशील शासक।', 'A progressive princely ruler from Gujarat.',
    'बड़ौदा नरेश के प्रोत्साहन एवं छात्रवृत्ति पर डॉ. आंबेडकर उच्चतर शिक्षा के लिए न्यूयॉर्क (अमेरिका) और लंदन गए।', 'Supported by the Maharaja of Baroda, Dr. Ambedkar pursued higher education in New York and London.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'Exam Pool: लाहौर सम्मेलन वर्ष', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'लाहौर के "जात-पात तोड़क मंडल" का वार्षिक सम्मेलन किस वर्ष होना तय था जिसके लिए यह भाषण लिखा गया?',
    'In which year was the Lahore conference of Jat-Pat Todak Mandal scheduled for which this speech was written?',
    $json$[{"key":"A","text_hi":"1936 ई.","text_en":"1936"},{"key":"B","text_hi":"1926 ई.","text_en":"1926"},{"key":"C","text_hi":"1942 ई.","text_en":"1942"},{"key":"D","text_hi":"1950 ई.","text_en":"1950"}]$json$::jsonb, 'A',
    'आंबेडकर की जन्म-तिथि से ठीक 45 वर्ष बाद।', 'Exactly 45 years after Ambedkar’s birth year 1891.',
    '1936 ई. में लाहौर के जात-पात तोड़क मंडल के वार्षिक सम्मेलन के लिए "एनीहिलेशन ऑफ कास्ट" तैयार किया गया था।', 'Annihilation of Caste was drafted for the 1936 Lahore conference.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'Exam Pool: संपूर्ण वाङ्मय खण्ड', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    'भारत सरकार के कल्याण मंत्रालय ने "बाबा साहेब आंबेडकर संपूर्ण वाङ्मय" कितने खण्डों में प्रकाशित किया है?',
    'In how many volumes has the Welfare Ministry published Baba Saheb Ambedkar’s complete works?',
    $json$[{"key":"A","text_hi":"15 खण्डों में","text_en":"15 volumes"},{"key":"B","text_hi":"21 खण्डों में","text_en":"21 volumes"},{"key":"C","text_hi":"18 खण्डों में","text_en":"18 volumes"},{"key":"D","text_hi":"25 खण्डों में","text_en":"25 volumes"}]$json$::jsonb, 'B',
    'गोधूलि पाठ 1 के लेखक-परिचय का अंतिम वाक्य याद करें।', 'Recall the closing biographical note in Godhuli Chapter 1.',
    'भारत सरकार के कल्याण मंत्रालय ने बाबा साहेब आंबेडकर का संपूर्ण वाङ्मय 21 खण्डों में प्रकाशित किया है।', 'His collected Hindi works are published in 21 volumes.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'Exam Pool: आर्थिक पहलू और टालू प्रवृत्ति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    'आंबेडकर के अनुसार आधुनिक उद्योगों में गरीबी और उत्पीड़न से भी बड़ी समस्या क्या है?',
    'According to Ambedkar, what is a bigger problem in modern industries than poverty and oppression?',
    $json$[{"key":"A","text_hi":"मशीनों की कमी","text_en":"Shortage of machines"},{"key":"B","text_hi":"कच्चे माल का महंगा होना","text_en":"High cost of raw materials"},{"key":"C","text_hi":"निर्धारित कार्य को अरुचि व विवशता से करना","text_en":"Performing fixed work out of compulsion and apathy"},{"key":"D","text_hi":"विदेशी बाजार की प्रतिस्पर्धा","text_en":"Foreign market competition"}]$json$::jsonb, 'C',
    'यह समस्या मनुष्य के दिल और दिमाग के काम में न लगने से जुड़ी है।', 'It stems from workers having neither heart nor mind in forced work.',
    'आंबेडकर के अनुसार निर्धारित कार्य को अरुचि के साथ केवल विवशता में करना गरीबी व उत्पीड़न से भी बड़ी समस्या है, क्योंकि इससे टालू प्रवृत्ति व अकुशलता बढ़ती है।', 'Forced labour done without interest or dignity kills efficiency and is worse than material poverty.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'Exam Pool: प्रमुख पुस्तक पहचान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"द कास्ट्स इन इंडिया: देयर मैकेनिज्म" तथा "बुद्धा एंड हिज धम्मा" किनकी प्रमुख रचनाएँ हैं?',
    'Who authored "The Castes in India: Their Mechanism" and "Buddha and His Dhamma"?',
    $json$[{"key":"A","text_hi":"महात्मा गांधी","text_en":"Mahatma Gandhi"},{"key":"B","text_hi":"आचार्य हजारी प्रसाद द्विवेदी","text_en":"Acharya Hazari Prasad Dwivedi"},{"key":"C","text_hi":"डॉ. रामविलास शर्मा","text_en":"Dr. Ramvilas Sharma"},{"key":"D","text_hi":"डॉ. भीमराव आंबेडकर","text_en":"Dr. Bhimrao Ambedkar"}]$json$::jsonb, 'D',
    'इन रचनाओं के लेखक भारतीय संविधान के निर्माता हैं।', 'The author of both books is the chief architect of India’s Constitution.',
    'ये दोनों प्रसिद्ध ग्रंथ डॉ. भीमराव आंबेडकर द्वारा रचित हैं।', 'Both landmark works were written by Dr. Bhimrao Ambedkar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'जाति प्रथा भारत में बेरोजगारी का एक प्रमुख और प्रत्यक्ष कारण कैसे बनी हुई है? स्पष्ट कीजिए।',
    'Explain how the caste system has become a major and direct cause of unemployment in India.',
    NULL, NULL,
    'पेशा बदलने की रोक और बदलती औद्योगिक तकनीक — दोनों बिंदुओं को स्पष्ट करें।', 'Connect the ban on changing ancestral trades with rapidly evolving industrial methods.',
    NULL, NULL,
    'डॉ. भीमराव आंबेडकर के अनुसार भारतीय समाज में **जाति प्रथा** बेरोजगारी का प्रत्यक्ष व प्रमुख कारण इसलिए बनी हुई है क्योंकि:
1. यह मनुष्य को जन्म (गर्भधारण) के आधार पर जीवन भर के लिए एक ही पैतृक पेशे में बाँध देती है और **पेशा बदलने की स्वतंत्रता** नहीं देती।
2. आधुनिक उद्योगों की प्रक्रिया व तकनीक में निरंतर परिवर्तन होने के कारण जब पुराना पेशा अपर्याप्त हो जाता है, तब भी जातिगत बंधन व्यक्ति को नया पेशा अपनाने से रोकते हैं, जिससे बेरोजगारी और भुखमरी की स्थिति उत्पन्न होती है।', 'According to Dr. B.R. Ambedkar, caste directly causes unemployment in India because:
1. It binds a person for life to an ancestral profession fixed before birth, denying **freedom to change occupations**.
2. When industrial technologies evolve and traditional trades decline, rigid caste rules prevent workers from taking up new professions, resulting in joblessness and starvation.',
    $json$[{"cue_hi":"गर्भधारण से ही पैतृक पेशा तय — परिवर्तन पर रोक","cue_en":"Ancestral trade fixed before birth — mobility barred"},{"cue_hi":"बदलती औद्योगिक तकनीक में नए पेशे की छूट न मिलने से बेरोजगारी","cue_en":"Industrial shifts + no job switch = unemployment"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जन्म-आधारित पेशा निर्धारण व पेशा बदलने की रोक का उल्लेख","criterion_en":"Stating birth-fixed trades and ban on occupational mobility"},{"step_no":2,"marks":1,"criterion_hi":"बदलती औद्योगिक तकनीक से उत्पन्न बेरोजगारी व भुखमरी की व्याख्या","criterion_en":"Explaining unemployment caused during industrial shifts"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0001-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch1', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'डॉ. भीमराव आंबेडकर की दृष्टि में आदर्श समाज कैसा होगा? निबंध के आधार पर विस्तार से लिखिए।',
    'What is Dr. Bhimrao Ambedkar’s vision of an ideal society? Discuss in detail based on the essay.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: तीन आधार-स्तंभ, सामाजिक गतिशीलता, दूध-पानी जैसा भ्रातृत्व और लोकतंत्र की व्यापक परिभाषा।', 'Structure under four points: Three Pillars, Social Mobility, Milk-and-Water Fraternity, and Democracy as Associated Living.',
    NULL, NULL,
    '**डॉ. भीमराव आंबेडकर** ने अपने निबंध *श्रम विभाजन और जाति प्रथा* के अंत में जाति-विहीन, समतामूलक **आदर्श समाज** की स्पष्ट रूपरेखा प्रस्तुत की है:
1. **तीन मूल आधार स्तंभ:** आंबेडकर के अनुसार आदर्श समाज **स्वतंत्रता, समता और भ्रातृत्व** पर आधारित होगा, जहाँ किसी व्यक्ति के साथ जन्म के आधार पर ऊँच-नीच का भेदभाव नहीं होगा।
2. **सामाजिक गतिशीलता:** आदर्श समाज में इतनी गतिशीलता होनी चाहिए जिससे कोई भी वांछित परिवर्तन समाज के एक छोर से दूसरे छोर तक निर्बाध रूप से संचारित हो सके तथा सभी को अपनी रुचि के अनुसार पेशा चुनने की स्वतंत्रता मिले।
3. **दूध और पानी जैसा भ्रातृत्व:** समाज के सदस्यों में भाईचारा **दूध और पानी के मिश्रण** जैसा अविभाज्य होना चाहिए। सभी के लिए संपर्क के समान अवसर और सामूहिक हितों में सबकी भागीदारी आवश्यक है।
4. **सच्चा लोकतंत्र:** आंबेडकर के अनुसार लोकतंत्र केवल शासन की एक पद्धति नहीं, बल्कि **सामूहिक जीवनचर्या की एक रीति** और सम्मिलित अनुभवों के आदान-प्रदान का नाम है, जिसका प्राण अपने साथियों के प्रति **श्रद्धा एवं सम्मान** का भाव है।', 'In *Shram Vibhajan aur Jati Pratha*, **Dr. B.R. Ambedkar** outlines a casteless, egalitarian **ideal society**:
1. **Three Core Pillars:** It rests firmly on **Liberty, Equality, and Fraternity**, eliminating birth-based hierarchy.
2. **Social Mobility:** Society must remain dynamic so progressive reforms flow freely from one end to the other, granting everyone freedom to choose work by aptitude.
3. **Milk-and-Water Fraternity:** Brotherhood must blend citizens inseparably like **milk and water**, ensuring equal access to opportunities and shared social interests.
4. **True Democracy:** Democracy is not merely a political mechanism, but a **mode of associated living** and shared experience rooted in mutual **respect and dignity** for every fellow citizen.',
    $json$[{"cue_hi":"तीन स्तंभ: स्वतंत्रता, समता, भ्रातृत्व","cue_en":"Three pillars: Liberty, Equality, Fraternity"},{"cue_hi":"गतिशीलता: परिवर्तन एक छोर से दूसरे छोर तक पहुँचे","cue_en":"Mobility: smooth circulation of progress"},{"cue_hi":"भ्रातृत्व = दूध और पानी का मिश्रण","cue_en":"Fraternity = blend of milk and water"},{"cue_hi":"लोकतंत्र = सामूहिक जीवनचर्या + साथियों के प्रति सम्मान","cue_en":"Democracy = associated living + mutual respect"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"स्वतंत्रता, समता और भ्रातृत्व के तीन स्तंभों का सटीक परिचय","criterion_en":"Accurate presentation of Liberty, Equality, and Fraternity"},{"step_no":2,"marks":1,"criterion_hi":"सामाजिक गतिशीलता व पेशा-चयन की स्वतंत्रता का उल्लेख","criterion_en":"Explaining social mobility and freedom of profession"},{"step_no":3,"marks":1.5,"criterion_hi":"दूध-पानी के मिश्रण जैसे भाईचारे व सामूहिक भागीदारी की व्याख्या","criterion_en":"Explaining milk-and-water fraternity and shared social life"},{"step_no":4,"marks":1,"criterion_hi":"लोकतंत्र की व्यापक परिभाषा व सम्मान-भाव का निष्कर्ष","criterion_en":"Concluding with democracy as associated living and mutual respect"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-10-MIL-HI-CH2 — Vish ke Daant (Short Story — Nalin Vilochan Sharma)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: विष के दाँत (नलिन विलोचन शर्मा)",
  "title_en": "30-Second Mindmap: Vish ke Daant (Nalin Vilochan Sharma)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin2-root",
    "label_hi": "विष के दाँत (कहानी)",
    "label_en": "Vish ke Daant (Venomous Fangs)",
    "subtitle_hi": "गोधूलि-2, पाठ 2 · कहानीकार: नलिन विलोचन शर्मा (पटना)",
    "subtitle_en": "Godhuli-2, Ch 2 · Author: Nalin Vilochan Sharma (Patna)"
  },
  "branches": [
    {
      "id": "hin2-b1",
      "label_hi": "1. लेखक परिचय (बिहार गौरव)",
      "label_en": "1. Author Biography (Bihar Pride)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin2-b1a",
          "label_hi": "जन्म: 18 फरवरी 1916, बदरघाट (पटना) | निधन: 12 सितंबर 1961",
          "label_en": "Born: 18 Feb 1916, Badarghat, Patna | Died: 12 Sept 1961"
        },
        {
          "id": "hin2-b1b",
          "label_hi": "पिता: पं. रामावतार शर्मा | माता: रत्नावती शर्मा | नकेनवाद के प्रवर्तक",
          "label_en": "Parents: Pt. Ramavatar & Ratnavati Sharma | Pioneer of Nakenwad"
        }
      ]
    },
    {
      "id": "hin2-b2",
      "label_hi": "2. सेन साहब का परिवार (महल)",
      "label_en": "2. Sen Sahab’s Mansion",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin2-b2a",
          "label_hi": "काली स्ट्रीमल इंड कार (कीमत: 7,500 रुपये) | बेटा: कासू (खोखा — अपवाद)",
          "label_en": "Black Streamlined car (Rs. 7,500) | Spoilt son: Kasu / Khokha"
        },
        {
          "id": "hin2-b2b",
          "label_hi": "पाँच बेटियाँ (कठपुतलियाँ): सीमा, रजनी, आलो, शेफाली, आरती",
          "label_en": "Five daughters (\"puppets\"): Seema, Rajni, Alo, Shefali, Aarti"
        }
      ]
    },
    {
      "id": "hin2-b3",
      "label_hi": "3. गिरधरलाल व मदन (झोपड़ी)",
      "label_en": "3. Girdharlal & Madan (Cottage)",
      "color": "#047857",
      "children": [
        {
          "id": "hin2-b3a",
          "label_hi": "गिरधरलाल: सेन साहब की फैक्ट्री का किरानी | बेटा: मदन (5–6 वर्ष)",
          "label_en": "Girdharlal: Clerk at Sen Sahab’s factory | Son: Madan (age 5–6)"
        },
        {
          "id": "hin2-b3b",
          "label_hi": "गली में लट्टू के खेल में मदन ने खोखा के दो दाँत तोड़ दिए",
          "label_en": "In a spinning-top street scuffle, Madan knocked out two of Khokha’s teeth"
        }
      ]
    },
    {
      "id": "hin2-b4",
      "label_hi": "4. शीर्षक की सार्थकता व संदेश",
      "label_en": "4. Title Meaning & Message",
      "color": "#B45309",
      "children": [
        {
          "id": "hin2-b4a",
          "label_hi": "खोखा के टूटे दो दाँत = अमीर वर्ग के अहंकार व विषैले दंभ की हार",
          "label_en": "Khokha’s broken teeth symbolize shattering of rich-class arrogance"
        },
        {
          "id": "hin2-b4b",
          "label_hi": "अंत में गिरधरलाल ने मदन को पीटने के बजाय गर्व से गोद में उठा लिया",
          "label_en": "At the end, Girdharlal proudly lifted Madan instead of beating him"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin2-sec1",
    "order": 1,
    "heading_hi": "1. पटना के गौरव नलिन विलोचन शर्मा का जीवन-परिचय एवं साहित्यिक योगदान",
    "heading_en": "1. Biography & Literary Legacy of Patna’s Nalin Vilochan Sharma",
    "analogy_hi": "गंगा किनारे बसे पटना के **बदरघाट** में जन्मे **नलिन विलोचन शर्मा** हिंदी के ऐसे विरले विद्वान थे जिनकी मातृभाषा **भोजपुरी** थी और जिन्होंने पटना विश्वविद्यालय के हिंदी विभाग को राष्ट्रीय पहचान दिलाई। वे समाज की ऊपरी चमक-दमक के भीतर छिपे **मनोवैज्ञानिक सच** को एक्स-रे की तरह देख लेते थे।",
    "analogy_en": "Born at **Badarghat, Patna** on the banks of the Ganga, Bhojpuri-speaking scholar **Nalin Vilochan Sharma** had an X-ray eye for the psychological hypocrisy hidden beneath polished middle-class manners.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "नलिन विलोचन शर्मा — जीवन एवं साहित्यिक यात्रा (1916–1961)",
      "title_en": "Nalin Vilochan Sharma — Biographical & Literary Timeline",
      "caption_hi": "BSEB मैट्रिक के लिए आवश्यक लेखक-परिचय तथ्य",
      "caption_en": "Essential author facts tested in BSEB Matric exams",
      "events": [
        {
          "year": "18 फरवरी 1916",
          "title_hi": "पटना के बदरघाट में जन्म",
          "title_en": "Birth at Badarghat, Patna",
          "detail_hi": "पिता महामहोपाध्याय पं. रामावतार शर्मा व माता रत्नावती शर्मा; जन्मना भोजपुरी भाषी।",
          "detail_en": "Born to eminent Sanskrit scholar Pt. Ramavatar Sharma and Ratnavati Sharma.",
          "highlight": true
        },
        {
          "year": "1930s–1950s",
          "title_hi": "पटना विश्वविद्यालय से संस्कृत व हिंदी में एम.ए.",
          "title_en": "M.A. in Sanskrit & Hindi from Patna University",
          "detail_hi": "हरप्रसाद दास जैन कॉलेज (आरा), राँची विश्वविद्यालय और पटना विश्वविद्यालय में प्राध्यापक।",
          "detail_en": "Taught at Jain College (Arrah), Ranchi University, and Patna University."
        },
        {
          "year": "1956",
          "title_hi": "नकेनवाद (प्रपद्यवाद) का प्रवर्तन",
          "title_en": "Co-Founder of Nakenwad (Prapadyavad)",
          "detail_hi": "नलिन विलोचन शर्मा, केसरी कुमार और नरेश — तीन बिहार कवियों के प्रथम अक्षरों से \"नकेन\"।",
          "detail_en": "Named after three Bihar poets: Nalin, Kesari Kumar, and Naresh.",
          "highlight": true
        },
        {
          "year": "1959",
          "title_hi": "पटना विश्वविद्यालय हिंदी विभाग के अध्यक्ष",
          "title_en": "Head of Hindi Department, Patna University",
          "detail_hi": "मृत्यु-पर्यंत इस पद पर रहे; \"दृष्टिकोण\", \"साहित्य का इतिहास दर्शन\", \"विष के दाँत\" प्रसिद्ध कृतियाँ।",
          "detail_en": "Served as HOD until his passing; authored landmark critical and fictional works."
        },
        {
          "year": "12 सितंबर 1961",
          "title_hi": "असामयिक निधन",
          "title_en": "Untimely Passing",
          "detail_hi": "मात्र 45 वर्ष की आयु में निधन, पर हिंदी आलोचना व कहानी में अमिट स्थान।",
          "detail_en": "Passed away at 45, leaving a permanent imprint on Hindi criticism and fiction."
        }
      ]
    },
    "concept_md_hi": "### लेखक-परिचय: BSEB परीक्षा हेतु अनिवार्य बिंदु\n- **नाम:** नलिन विलोचन शर्मा (जन्मना **भोजपुरी भाषी**)\n- **जन्म:** **18 फरवरी 1916**, **बदरघाट, पटना (बिहार)** | **निधन:** **12 सितंबर 1961**।\n- **माता-पिता:** पिता **पं. रामावतार शर्मा** (प्रख्यात संस्कृत विद्वान) और माता **रत्नावती शर्मा**।\n- **प्रमुख रचनाएँ:** *दृष्टिकोण*, *साहित्य का इतिहास दर्शन*, *मानदंड*, *हिंदी उपन्यास: विशेषतः प्रेमचंद*, *साहित्य तत्त्व और आलोचना*, *विष के दाँत तथा अन्य कहानियाँ*, *सत्रह असंग्रहीत पूर्व छोटी कहानियाँ*।\n- **संपादित ग्रंथ:** *अयोध्या प्रसाद खत्री स्मारक ग्रंथ*, *संत परंपरा और साहित्य*।\n- **प्रस्तुत पाठ का स्रोत:** यह कहानी **\"विष के दाँत तथा अन्य कहानियाँ\"** नामक कहानी-संग्रह से ली गई है। इसमें मध्यवर्ग के अनेक अंतर्विरोधों और लैंगिक-वर्गीय असमानता को अत्यंत व्यंग्यात्मक व मनोवैज्ञानिक ढंग से उभारा गया है।",
    "concept_md_en": "### Author Biography: Mandatory Board Facts\n- **Name:** Nalin Vilochan Sharma (native **Bhojpuri** speaker).\n- **Birth & Death:** **18 February 1916**, **Badarghat, Patna (Bihar)**; died **12 September 1961**.\n- **Parents:** Father **Pt. Ramavatar Sharma** and mother **Ratnavati Sharma**.\n- **Major Works:** *Drishtikon*, *Sahitya Ka Itihas Darshan*, *Mandand*, *Hindi Upanyas: Visheshatah Premchand*, *Vish ke Daant tatha Anya Kahaniyan*.\n- **Literary Movement:** Pioneer of **Nakenwad** (with Kesari Kumar and Naresh).\n- **Source:** Taken from his collection *Vish ke Daant tatha Anya Kahaniyan*, dissecting middle-class contradictions with psychological precision.",
    "exam_tip_hi": "BSEB OMR में **\"नलिन विलोचन शर्मा की माता का नाम (रत्नावती शर्मा)\"**, **\"पिता का नाम (पं. रामावतार शर्मा)\"** और **\"जन्म-स्थान (बदरघाट, पटना)\"** अत्यंत लोकप्रिय प्रश्न हैं।",
    "exam_tip_en": "Memorize his parents (**Pt. Ramavatar Sharma & Ratnavati Sharma**) and birthplace (**Badarghat, Patna**) — perennial BSEB OMR questions.",
    "glossary_terms": [
      {
        "term_hi": "नकेनवाद (प्रपद्यवाद)",
        "term_en": "Nakenwad",
        "pronunciation_hi": "न-केन-वाद",
        "definition_hi": "बिहार के तीन प्रयोगवादी कवियों — नलिन विलोचन शर्मा (न), केसरी कुमार (के) और नरेश (न) द्वारा प्रवर्तित काव्य-आंदोलन।",
        "definition_en": "Avant-garde Hindi poetic movement led by Bihar poets Nalin, Kesari Kumar, and Naresh."
      },
      {
        "term_hi": "अंतर्विरोध",
        "term_en": "Inner Contradiction / Hypocrisy",
        "pronunciation_hi": "अं-तर्-वि-रोध",
        "definition_hi": "कथनी और करनी का विरोधाभास (जैसे सेन साहब का लड़कियों व बेटे के लिए अलग नियम बनाना)।",
        "definition_en": "Hypocritical clash between professed ideals and real behavior."
      }
    ],
    "quick_check": {
      "q_hi": "नलिन विलोचन शर्मा का जन्म कब और पटना के किस मोहल्ले में हुआ था?",
      "q_en": "When and in which locality of Patna was Nalin Vilochan Sharma born?",
      "answer_hi": "**18 फरवरी 1916** को पटना के **बदरघाट** में।",
      "answer_en": "On **18 February 1916** at **Badarghat, Patna**."
    }
  },
  {
    "id": "hin2-sec2",
    "order": 2,
    "heading_hi": "2. कहानी के सभी प्रमुख पात्रों का चरित्र-चित्रण एवं सामाजिक वर्ग-भेद",
    "heading_en": "2. Complete Character Profiles & Class Hierarchy in Vish ke Daant",
    "analogy_hi": "इस कहानी में दो दुनियाँ आमने-सामने खड़ी हैं — एक ओर **महल** (सेन साहब की चमचमाती काली कार, अनुशासित बेटियाँ और बिगड़ैल खोखा) और दूसरी ओर **झोपड़ी** (गरीब किरानी गिरधरलाल और उनका निडर, स्वाभिमानी बेटा मदन)। हर पात्र समाज के एक वर्ग का जीता-जागता प्रतीक है।",
    "analogy_en": "The story places two worlds face-to-face: the **Mansion** (Sen Sahab’s gleaming black car, regimented daughters, spoilt Khokha) and the **Cottage** (clerk Girdharlal and his fearless son Madan).",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "विष के दाँत — संपूर्ण पात्र-परिचय एवं बोर्ड चरित्र-चित्रण तालिका",
      "title_en": "Vish ke Daant — Complete Character Matrix for Board Exams",
      "caption_hi": "प्रत्येक पात्र के नाम, भूमिका और परीक्षा-उपयोगी विशेषताएँ",
      "caption_en": "Names, roles, and exam-relevant character traits",
      "headers_hi": [
        "पात्र का नाम",
        "परिचय व संबंध",
        "प्रमुख चारित्रिक विशेषताएँ"
      ],
      "headers_en": [
        "Character",
        "Role & Relationship",
        "Key Traits for Board Answers"
      ],
      "rows": [
        {
          "cells_hi": [
            "सेन साहब",
            "धनी मध्यमवर्गीय व्यवसायी, काली कार (7,500 रुपये) के मालिक",
            "दंभी, दिखावाप्रिय, बेटा-बेटी में भेदभाव करने वाले; खोखा को इंजीनियर या बिजनेसमैन बनाने का सपना।"
          ],
          "cells_en": [
            "Sen Sahab",
            "Wealthy middle-class businessman; owns black car (Rs. 7,500)",
            "Arrogant, status-obsessed, gender-biased; dreams of making Khokha an engineer or businessman."
          ]
        },
        {
          "cells_hi": [
            "कासू (खोखा)",
            "सेन साहब का एकमात्र लाड़ला बेटा (बुढ़ापे की आँखों का तारा)",
            "घर के सभी नियमों का अपवाद, जिद्दी, उद्दंड; कार की हेडलाइट व हवा तोड़ने पर भी पिता से प्रशंसा पाता है।"
          ],
          "cells_en": [
            "Kasu (Khokha)",
            "Sen Sahab’s only son (\"apple of his old age\")",
            "Exception to every house rule; breaks car headlight and deflates tyres yet gets praised as a future engineer."
          ]
        },
        {
          "cells_hi": [
            "पाँच बेटियाँ",
            "सीमा, रजनी, आलो, शेफाली और आरती",
            "अत्यंत सुशील, आज्ञाकारी और \"कठपुतलियाँ\" — मानो उन्हें केवल \"क्या नहीं करना है\" यही सिखाया गया हो।"
          ],
          "cells_en": [
            "Five Daughters",
            "Seema, Rajni, Alo, Shefali, and Aarti",
            "Obedient, silenced \"puppets\" conditioned exclusively in what they must not do."
          ]
        },
        {
          "cells_hi": [
            "मदन",
            "किरानी गिरधरलाल का 5–6 वर्षीय पुत्र (कहानी का वास्तविक नायक)",
            "निर्भीक, स्वाभिमानी, अन्याय का प्रतिकार करने वाला; गली में लट्टू के खेल में खोखा के दो दाँत तोड़ देता है।"
          ],
          "cells_en": [
            "Madan",
            "5–6 year old son of clerk Girdharlal (true protagonist)",
            "Fearless, self-respecting rebel against injustice; knocks out two of Khokha’s teeth in the top-spinning scuffle."
          ]
        },
        {
          "cells_hi": [
            "गिरधरलाल",
            "सेन साहब की फैक्ट्री का किरानी (क्लर्क) व मदन के पिता",
            "गरीब व दबा हुआ कर्मचारी जो पहले मदन को पीटता था, पर नौकरी छिनने के बाद मदन के साहस पर गर्व करता है।"
          ],
          "cells_en": [
            "Girdharlal",
            "Clerk at Sen Sahab’s factory; Madan’s father",
            "Initially cowed by his boss; after dismissal, awakens to dignity and proudly embraces Madan."
          ]
        },
        {
          "cells_hi": [
            "पत्रकार महोदय",
            "सेन साहब के दूर के रिश्तेदार व मेहमान",
            "समझदार व समतावादी दृष्टिकोण वाले; अपने बेटे को \"जेंटलमैन\" बनाने की इच्छा व्यक्त करते हैं।"
          ],
          "cells_en": [
            "Journalist Guest",
            "Sen Sahab’s distant relative and visitor",
            "Balanced, egalitarian thinker who simply wants his son to grow up a good gentleman."
          ]
        }
      ]
    },
    "concept_md_hi": "### कहानी के दो केंद्रीय चरित्र: कासू (खोखा) बनाम मदन\n- **बंगला शब्द \"खोखा\" और \"खोखी\":** बांग्ला भाषा में छोटे लड़के को **खोखा** और लड़की को **खोखी** कहते हैं। सेन साहब का बेटा **कासू** उम्मीद के विपरीत बुढ़ापे में जन्मा था, इसलिए वह जीवन के और घर के सभी नियमों का **अपवाद** था।\n- **पाँच बेटियों के नाम (अचूक OMR तथ्य):** **सीमा, रजनी, आलो, शेफाली और आरती**। लेखक उन पर तीखा व्यंग्य करते हैं कि वे माता-पिता के लिए **कठपुतलियाँ** थीं, जिन्हें हँसने पर भी केवल होंठ फैलाकर मुस्कुराने की इजाज़त थी।\n- **मदन कहानी का असली नायक क्यों?** यद्यपि कहानी सेन साहब के बंगले से शुरू होती है, किंतु उसका निर्णायक मोड़ और नैतिक विजय **मदन** के स्वाभिमान से आती है। मदन गरीब होकर भी अमीरी की धौंस नहीं सहता — वही खोखा के अहंकार रूपी **\"विष के दाँत\"** तोड़ता है।",
    "concept_md_en": "### The Central Contrast: Kasu (Khokha) vs. Madan\n- **Meaning of Khokha:** In Bengali, *Khokha* means baby boy (*Khokhi* = baby girl). Born late in Sen Sahab’s life, Kasu was treated as an exception to every household discipline.\n- **Names of the Five Daughters:** **Seema, Rajni, Alo, Shefali, and Aarti** — treated as decorative \"puppets\" allowed only restrained smiles.\n- **Why Madan is the True Hero:** Though rich Sen Sahab dominates the opening, working-class boy **Madan** drives the climax and moral triumph by shattering Khokha’s arrogance.",
    "exam_tip_hi": "याद रखने की ट्रिक — सेन साहब की पाँचों बेटियों के नाम: **\"सी-र-आ-शे-आ\"** (सीमा, रजनी, आलो, शेफाली, आरती) और काली कार की कीमत: **साढ़े सात हजार रुपये (7,500 रुपये)**।",
    "exam_tip_en": "Shortcut for the 5 daughters: **Seema, Rajni, Alo, Shefali, Aarti**; black car price: **Rs. 7,500**.",
    "glossary_terms": [
      {
        "term_hi": "सोफ़र",
        "term_en": "Chauffeur / Driver",
        "pronunciation_hi": "सो-फ़र",
        "definition_hi": "मोटरकार चलाने वाला ड्राइवर (सेन साहब के सोफ़र ने मदन को धक्का दिया था)।",
        "definition_en": "Personal car driver (who shoved Madan away from Sen Sahab’s car)."
      },
      {
        "term_hi": "किरानी",
        "term_en": "Clerk",
        "pronunciation_hi": "कि-रा-नी",
        "definition_hi": "दफ़्तर या फैक्ट्री में लेखा-जोखा रखने वाला निम्न-मध्यमवर्गीय कर्मचारी (गिरधरलाल)।",
        "definition_en": "Clerical office worker (Girdharlal’s job in Sen Sahab’s factory)."
      }
    ],
    "quick_check": {
      "q_hi": "सेन साहब की नई मोटरकार किस रंग की थी और उसकी कीमत कितनी थी?",
      "q_en": "What was the colour and price of Sen Sahab’s new motorcar?",
      "answer_hi": "रंग: **काला** (स्ट्रीमल इंड मॉडल) | कीमत: **साढ़े सात हजार रुपये (7,500 रुपये)**।",
      "answer_en": "Colour: **Black** (Streamlined model) | Price: **Rs. 7,500**."
    }
  },
  {
    "id": "hin2-sec3",
    "order": 3,
    "heading_hi": "3. कथानक का प्रवाह: कार-प्रसंग से लट्टू के खेल और \"विष के दाँत\" टूटने तक",
    "heading_en": "3. Plot Progression: From the Car Incident to the Spinning-Top Climax",
    "analogy_hi": "जैसे गुब्बारे में ज़रूरत से ज़्यादा हवा भरते जाने पर एक छोटी-सी सुई भी उसे फोड़ देती है, वैसे ही सेन साहब के अंधे लाड़-प्यार ने खोखा के अहंकार को इतना फुला दिया था कि गली में लट्टू नचाने के मामूली विवाद में नन्हे **मदन** ने उसके दंभ के दोनों दाँत तोड़ डाले।",
    "analogy_en": "Like an over-inflated balloon burst by a tiny pin, Khokha’s pampered arrogance swelled until little **Madan** punctured it in a simple street spinning-top dispute.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "विष के दाँत — प्रमुख घटनाओं का क्रमबद्ध प्रवाह",
      "title_en": "Vish ke Daant — Sequential Flow of Key Plot Events",
      "direction": "TB",
      "steps": [
        {
          "id": "v1",
          "label_hi": "1. बंगले में दोहरा अनुशासन व कार का घमंड",
          "label_en": "1. Double Standards & Car Pride",
          "detail_hi": "बेटियाँ कठपुतली; खोखा को इंजीनियर बनाने का सपना — कार की हेडलाइट तोड़ने पर भी तारीफ़",
          "detail_en": "Daughters policed; Khokha praised even for breaking the car headlight",
          "accent": "indigo"
        },
        {
          "id": "v2",
          "label_hi": "2. मदन और सोफ़र का टकराव",
          "label_en": "2. Madan vs. Chauffeur Clash",
          "detail_hi": "कार छूने पर सोफ़र ने मदन को धक्का दिया; घुटने से खून बहा; सेन साहब ने गिरधरलाल को फटकारा",
          "detail_en": "Chauffeur pushes Madan for touching the car; Sen Sahab scolds Girdharlal",
          "accent": "amber"
        },
        {
          "id": "v3",
          "label_hi": "3. गली में लट्टू का खेल और संघर्ष",
          "label_en": "3. Street Spinning-Top Fight",
          "detail_hi": "खोखा ने ज़बरदस्ती लट्टू माँगा; मदन ने मना किया (\"हंस और कौआ\"); मदन ने खोखा के दो दाँत तोड़े",
          "detail_en": "Khokha demands Madan’s top; in the scuffle Madan knocks out two of Khokha’s teeth",
          "accent": "slate"
        },
        {
          "id": "v4",
          "label_hi": "4. नौकरी से निष्कासन व गिरधरलाल का गर्व",
          "label_en": "4. Dismissal & Father’s Awakening",
          "detail_hi": "सेन साहब ने गिरधरलाल को नौकरी व क्वार्टर से निकाला; रात को गिरधरलाल ने मदन को गर्व से गोद में उठा लिया",
          "detail_en": "Fired from job and quarters, Girdharlal embraces Madan with tears of pride",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "v1",
          "to": "v2",
          "label_hi": "वर्ग-अपमान",
          "label_en": "Class humiliation"
        },
        {
          "from": "v2",
          "to": "v3",
          "label_hi": "स्वाभिमान का विस्फोट",
          "label_en": "Dignity erupts"
        },
        {
          "from": "v3",
          "to": "v4",
          "label_hi": "नैतिक विजय",
          "label_en": "Moral triumph"
        }
      ]
    },
    "concept_md_hi": "### कहानी के तीन अमर प्रसंग (सीधे बोर्ड परीक्षा में पूछे जाते हैं)\n1. **ड्राइंग रूम का व्यंग्य-प्रसंग:** मिस्टर सिंह, मुखर्जी साहब और पत्रकार महोदय सेन साहब के यहाँ बैठे हैं। खोखा पहले अपनी ही कार की **पिछली बत्ती का लाल शीशा** तोड़ चुका है और फिर मेहमान (मिस्टर सिंह) की कार के पहिए की हवा निकाल देता है। सेन साहब इसे भी *\"इसमें अभी से इंजीनियर बनने के लक्षण हैं\"* कहकर गौरवान्वित होते हैं, और पत्रकार महोदय के बेटे को लेकर बहस करते हैं।\n2. **कौए की जमात में हंस (गली का प्रसंग):** अगले दिन मदन गली के आवारा छोकरों के साथ **लट्टू** नचा रहा था। खोखा बंगले से निकलकर वहाँ आ पहुँचा — लेखक व्यंग्य करते हैं कि **\"हंस कौओं की जमात में शामिल होने के लिए ललक गया\"**। खोखा ने रौब से लट्टू माँगा, मदन ने इनकार कर दिया (\"जा-जा, भाग! अपने बाबा की मोटर पर बैठ!\")। खोखा ने मदन को घूँसा रसीद किया, और मदन भी उस पर टूट पड़ा — परिणामस्वरूप खोखा के **दो दाँत टूट गए**।\n3. **गिरधरलाल का हृदयांतरण (कहानी का मर्मस्पर्शी अंत):** सेन साहब ने गिरधरलाल को नौकरी से निकाल दिया। डरा हुआ मदन रात को छिपते-छिपाते घर लौटा और रसोई में लोटा लुढ़कने से पकड़ा गया। मदन को लगा कि आज बाबूजी उसे खूब पीटेंगे, पर इसके विपरीत गिरधरलाल ने उसे लपककर **गोद में उठा लिया** और कहा — *\"शाबाश बेटा, एक तेरा बाप है और एक तू है जिसने खोखा के दो-दो दाँत तोड़ डाले!\"*",
    "concept_md_en": "### Three Unforgettable Episodes (Direct BSEB Favorites)\n1. **The Drawing-Room Irony:** Sen Sahab boasts to guests (Mr. Singh, Mukherjee Sahab, and the Journalist) that Khokha smashing a car tail-light and deflating a guest’s tyre proves his future as an engineer.\n2. **The Swan Among Crows (Spinning-Top Climax):** Madan is spinning tops with street boys when Khokha wanders in (*\"the swan longed to join the flock of crows\"*). Refusing Khokha’s bossy demand, Madan responds to Khokha’s punch and knocks out two of his teeth.\n3. **Girdharlal’s Awakening (Ending):** Fired by Sen Sahab, Girdharlal surprises a terrified Madan by lifting him in a proud embrace — celebrating his son’s courage to break the oppressor’s venomous fangs.",
    "exam_tip_hi": "प्रसिद्ध पंक्ति **\"महल और झोपड़ी की लड़ाई में अक्सर महल वाले ही जीतते हैं, पर उसी हालत में जब दूसरे झोपड़ी वाले उनकी मदद अपने ही खिलाफ करते हैं\"** — यह पंक्ति सप्रसंग व्याख्या व OMR दोनों के लिए अत्यंत महत्वपूर्ण है!",
    "exam_tip_en": "Memorize the famous line: *\"In the battle between mansions and huts, mansions usually win — only when other hut-dwellers help them against their own kind.\"*",
    "glossary_terms": [
      {
        "term_hi": "जमात",
        "term_en": "Flock / Group",
        "pronunciation_hi": "ज-मात",
        "definition_hi": "समूह या मंडली (कौओं की जमात = गली के गरीब बच्चों की टोली)।",
        "definition_en": "Group or gathering (used metaphorically for the street boys)."
      },
      {
        "term_hi": "प्रतीकात्मकता",
        "term_en": "Symbolism",
        "pronunciation_hi": "प्र-ती-का-त्म-क-ता",
        "definition_hi": "प्रतीकों के माध्यम से गहरा सामाजिक अर्थ व्यक्त करना (दाँत टूटना = दंभ टूटना)।",
        "definition_en": "Conveying deeper social meaning through symbols (broken teeth = shattered pride)."
      }
    ],
    "quick_check": {
      "q_hi": "लट्टू नचाने के विवाद में मदन ने खोखा के कितने दाँत तोड़ डाले थे?",
      "q_en": "How many of Khokha’s teeth did Madan knock out during the spinning-top fight?",
      "answer_hi": "**दो दाँत**।",
      "answer_en": "**Two teeth**."
    }
  },
  {
    "id": "hin2-sec4",
    "order": 4,
    "heading_hi": "4. \"विष के दाँत\" शीर्षक की सार्थकता, वर्ग-संघर्ष एवं भाषा की बात",
    "heading_en": "4. Significance of the Title \"Vish ke Daant\", Class Struggle & Grammar",
    "analogy_hi": "जैसे ज़हरीले साँप के **विष-दंत** तोड़ देने पर वह दूसरों को डसने की ताकत खो देता है, वैसे ही मदन द्वारा खोखा के दो दाँत तोड़ना केवल बच्चों की लड़ाई नहीं, बल्कि अमीरों के **दंभ और शोषण-शक्ति** के टूटने का प्रतीक है।",
    "analogy_en": "Just as pulling a viper’s venomous fangs ends its power to strike, Madan breaking Khokha’s two teeth symbolizes disarming elite arrogance and class oppression.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "विष के दाँत — दोहरे मापदंड बनाम स्वाभिमान का प्रतीकात्मक चित्र",
      "title_en": "Vish ke Daant — Symbolic Clash of Double Standards vs. Self-Respect",
      "caption_hi": "महल का अहंकार (खोखा के विष-दंत) बनाम झोपड़ी का स्वाभिमान (मदन)",
      "caption_en": "Mansion Arrogance (Venomous Fangs) vs. Cottage Dignity (Madan)",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 248,
          "rx": 14,
          "fill": "#FFFBEB",
          "stroke": "#F59E0B",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 42,
          "width": 230,
          "height": 196,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#B91C1C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 151,
          "y": 72,
          "text_hi": "महल वर्ग (सेन साहब)",
          "text_en": "Mansion Class (Sen Sahab)",
          "fill": "#991B1B",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 151,
          "y": 104,
          "text_hi": "1. बेटियों पर कठोर अंकुश",
          "text_en": "1. Strict control over 5 daughters",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 151,
          "y": 132,
          "text_hi": "2. खोखा को हर छूट (अपवाद)",
          "text_en": "2. Spoilt impunity for Khokha",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 151,
          "y": 160,
          "text_hi": "3. गरीबों के प्रति तिरस्कार",
          "text_en": "3. Contempt for workers",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 151,
          "y": 204,
          "text_hi": "प्रतीक: विष के दाँत (अहंकार)",
          "text_en": "Symbol: Venomous Fangs",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 278,
          "y1": 140,
          "x2": 362,
          "y2": 140,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 126,
          "text_hi": "लट्टू संघर्ष",
          "text_en": "Climax",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 374,
          "y": 42,
          "width": 230,
          "height": 196,
          "rx": 10,
          "fill": "#DCFCE7",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 489,
          "y": 72,
          "text_hi": "झोपड़ी वर्ग (गिरधर व मदन)",
          "text_en": "Cottage Class (Girdhar & Madan)",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 489,
          "y": 104,
          "text_hi": "1. श्रमशील व स्वाभिमानी",
          "text_en": "1. Hardworking & dignified",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 489,
          "y": 132,
          "text_hi": "2. मदन का निर्भीक प्रतिकार",
          "text_en": "2. Madan’s fearless resistance",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 489,
          "y": 160,
          "text_hi": "3. गिरधरलाल का आत्मजागरण",
          "text_en": "3. Girdharlal’s proud awakening",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 489,
          "y": 204,
          "text_hi": "परिणाम: विष-दंत का टूटना",
          "text_en": "Outcome: Arrogance shattered",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### शीर्षक की सार्थकता एवं पाठ का व्याकरण (भाषा की बात)\n- **\"विष के दाँत\" शीर्षक क्यों सार्थक है?** यह शीर्षक अत्यंत प्रतीकात्मक और सटीक है। यहाँ \"विष के दाँत\" केवल खोखा के भौतिक दो दाँत नहीं हैं, बल्कि वे **अमीर मध्यवर्ग के अहंकार, वर्ग-शोषण और लैंगिक विषमता** के प्रतीक हैं। मदन द्वारा खोखा के दाँत तोड़ने की घटना उस विषैले दंभ के पराजय का संदेश देती है।\n- **पाठ में प्रयुक्त प्रमुख मुहावरे (BSEB व्याकरण संभावित):**\n  - **आँखों का तारा होना** = अत्यंत प्यारा होना (खोखा सेन साहब के बुढ़ापे की आँखों का तारा था)।\n  - **कठपुतली होना** = दूसरे के इशारे पर नाचना (सेन साहब की पाँचों बेटियाँ कठपुतलियाँ थीं)।\n  - **विष के दाँत तोड़ना** = किसी का घमंड या दंभ चूर-चूर कर देना।\n  - **हक्का-बक्का रह जाना** = चकित या स्तब्ध रह जाना।\n- **समास व संधि:**\n  - **कठपुतली** = काठ की पुतली (तत्पुरुष समास)\n  - **उलट-पुलट** = द्वंद्व समास\n  - **दुर्ललित** = दुः + ललित (विसर्ग संधि — लाड़-प्यार से बिगड़ा हुआ)",
    "concept_md_en": "### Title Justification & Chapter Grammar\n- **Why \"Vish ke Daant\" is Apt:** The broken teeth symbolize the dismantling of upper-middle-class arrogance, class bullying, and gender bias.\n- **Key Idioms (Muhavare):** *Aankhon ka tara* (apple of one’s eye), *Kathputli hona* (to be a puppet), *Vish ke daant todna* (to shatter someone’s arrogant power).\n- **Grammar:** *Kathputli* (Tatpurush Samas), *Durlalit* = *Duh + Lalit* (Visarga Sandhi — spoilt by excessive pampering).",
    "exam_tip_hi": "शब्द **\"दुर्ललित\"** (अर्थ: लाड़-प्यार से बिगड़ा हुआ — खोखा के लिए प्रयुक्त) और उसका संधि-विच्छेद (**दुः + ललित**) BSEB के टॉपर्स-स्तरीय प्रश्नों में पूछा जाता है।",
    "exam_tip_en": "Remember the word **Durlalit** (spoilt by pampering, used for Khokha) and its Visarga Sandhi **Duh + Lalit**.",
    "glossary_terms": [
      {
        "term_hi": "दुर्ललित",
        "term_en": "Spoilt by excessive pampering",
        "pronunciation_hi": "दुर्-ल-लित",
        "definition_hi": "अत्यधिक लाड़-प्यार के कारण बिगड़ा हुआ और उद्दंड (खोखा के लिए प्रयुक्त विशेषण)।",
        "definition_en": "Spoilt and unruly due to blind parental indulgence."
      },
      {
        "term_hi": "अपवाद",
        "term_en": "Exception",
        "pronunciation_hi": "अ-प-वाद",
        "definition_hi": "सामान्य नियम से बाहर की वस्तु या व्यक्ति (खोखा घर के सभी नियमों का अपवाद था)।",
        "definition_en": "Someone exempted from standard rules (Khokha in Sen Sahab’s house)."
      }
    ],
    "quick_check": {
      "q_hi": "कहानी में \"खोखा\" किसका अपवाद था और उसे किस विशेषण से पुकारा गया है?",
      "q_en": "To what was Khokha an exception, and what special adjective describes him?",
      "answer_hi": "खोखा घर के **सभी नियमों (व जीवन के नियमों) का अपवाद** था; वह **दुर्ललित** (लाड़-प्यार से बिगड़ा) था।",
      "answer_en": "He was an **exception to all household rules** and is described as **Durlalit** (spoilt)."
    }
  },
  {
    "id": "hin2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions & Contextual Explanations",
    "analogy_hi": "पाठ 2 (*विष के दाँत*) से बोर्ड परीक्षा में हर वर्ष **खोखा के अपवाद**, **बेटियों के नियम**, **कासू-मदन का झगड़ा** और **गिरधरलाल का परिवर्तन** — इनमें से कम से कम एक 2-अंकीय या 5-अंकीय प्रश्न अवश्य आता है। सभी पाठ्यपुस्तक प्रश्नों के उत्तर नीचे संकलित हैं।",
    "analogy_en": "Every BSEB paper features questions on Khokha as an exception, the five daughters, the Khokha-Madan fight, or Girdharlal’s pride. Master every textbook solution below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 2 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Chapter 2 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "गोधूलि भाग-2 \"पाठ के साथ\" के सभी प्रमुख प्रश्नों के सटीक उत्तर",
      "caption_en": "Board-exact solutions to all *Paath Ke Saath* questions",
      "headers_hi": [
        "क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "प्र. 1",
            "कहानी के शीर्षक की सार्थकता स्पष्ट कीजिए।",
            "खोखा के टूटे दो दाँत अमीर वर्ग के अहंकार और शोषण-शक्ति के टूटने के प्रतीक हैं; अतः \"विष के दाँत\" शीर्षक पूर्णतः सार्थक है।"
          ],
          "cells_en": [
            "Q1",
            "Justify the title \"Vish ke Daant\".",
            "Khokha’s two broken teeth symbolize the defeat of elite arrogance and class bullying, making the title deeply apt."
          ]
        },
        {
          "cells_hi": [
            "प्र. 2",
            "सेन साहब के परिवार में बच्चों के पालन-पोषण में किए जा रहे लिंग आधारित भेदभाव का वर्णन कीजिए।",
            "पाँचों बेटियाँ कठोर अनुशासन में \"कठपुतली\" की तरह पलती हैं, जबकि बेटा खोखा हर नियम का अपवाद है और तोड़-फोड़ करने पर भी सराहा जाता है।"
          ],
          "cells_en": [
            "Q2",
            "Describe gender discrimination in Sen Sahab’s household.",
            "The five daughters live under strict rules as \"puppets,\" while son Khokha breaks rules and property yet wins praise."
          ]
        },
        {
          "cells_hi": [
            "प्र. 3",
            "खोखा किन मामलों में अपवाद था?",
            "वह सेन दंपती के बुढ़ापे में जन्मा था, अतः जीवन के नियमों के साथ-साथ घर के सभी अनुशासन और शिक्षा के नियमों का भी अपवाद था।"
          ],
          "cells_en": [
            "Q3",
            "In what respects was Khokha an exception?",
            "Born late in his parents’ life, he was treated as an exception to both laws of nature and all household discipline."
          ]
        },
        {
          "cells_hi": [
            "प्र. 4",
            "सेन दंपती खोखा में कैसी संभावनाएँ देखते थे और उन्होंने कैसी शिक्षा तय की थी?",
            "वे उसे बिजनेसमैन या इंजीनियर बनाना चाहते थे; इसके लिए बढ़ई मिस्त्री को बुलाकर रोज़ 1–2 घंटे ठोक-पीट का प्रशिक्षण दिलाते थे।"
          ],
          "cells_en": [
            "Q4",
            "What future and training did Sen Sahab plan for Khokha?",
            "They wanted him to be an engineer or businessman, hiring a carpenter to let him hammer and tinker for 1–2 hours daily."
          ]
        },
        {
          "cells_hi": [
            "प्र. 5",
            "कासू और मदन के बीच झगड़े का कारण क्या था? इस प्रसंग द्वारा लेखक क्या दिखाना चाहता है?",
            "कारण: गली में लट्टू नचाने के खेल में खोखा द्वारा ज़बरदस्ती लट्टू माँगना। लेखक महल-झोपड़ी के वर्ग-संघर्ष में स्वाभिमान की जीत दिखाना चाहते हैं।"
          ],
          "cells_en": [
            "Q5",
            "What sparked the Kasu-Madan fight and what does it show?",
            "Khokha’s bossy demand for Madan’s spinning top. It reveals class conflict and the victory of working-class self-respect."
          ]
        },
        {
          "cells_hi": [
            "प्र. 6",
            "मदन और ड्राइवर (सोफ़र) के बीच के विवाद के द्वारा कहानीकार क्या बताना चाहता है?",
            "लेखक दिखाते हैं कि गरीब बच्चों का तनिक-सा कौतूहल भी अमीरों की नज़र में अपराध बन जाता है और अमीर अपने नौकरों से गरीबों को अपमानित करवाते हैं।"
          ],
          "cells_en": [
            "Q6",
            "What does the Madan-chauffeur dispute reveal?",
            "It shows how even innocent curiosity by a poor child is treated as a crime by the wealthy elite."
          ]
        },
        {
          "cells_hi": [
            "प्र. 7",
            "आपकी दृष्टि में कहानी का नायक कौन है? तर्कपूर्ण उत्तर दें।",
            "मदन कहानी का वास्तविक नायक है, क्योंकि वही पूरे कथानक को निर्णायक मोड़ देता है और खोखा के विष-दंत तोड़कर स्वाभिमान की रक्षा करता है।"
          ],
          "cells_en": [
            "Q7",
            "Who is the true hero of the story? Give reasons.",
            "Madan is the true protagonist — his fearless defiance drives the climax and upholds dignity against arrogance."
          ]
        },
        {
          "cells_hi": [
            "प्र. 8",
            "आराम-कुर्सी पर बैठे गिरधरलाल ने मदन को पीटने के बजाय गोद में क्यों उठा लिया?",
            "नौकरी छिनने के बाद गिरधरलाल का भय समाप्त हो गया; उन्हें गर्व हुआ कि जिस अन्याय को वे सहते रहे, उनके बेटे मदन ने उसका मुँहतोड़ जवाब दिया।"
          ],
          "cells_en": [
            "Q8",
            "Why did Girdharlal embrace Madan instead of beating him?",
            "Dismissal freed Girdharlal from fear; he felt deep pride that his son stood up against the arrogance he himself had tolerated."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"महल और झोपड़ी वालों की लड़ाई में अक्सर महल वाले ही जीतते हैं, पर उसी हालत में जब दूसरे झोपड़ी वाले उनकी मदद अपने ही खिलाफ करते हैं।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के पाठ **विष के दाँत** से उद्धृत हैं। इसके लेखक **नलिन विलोचन शर्मा** हैं।\n- **प्रसंग:** सेन साहब के सोफ़र द्वारा मदन को धक्का दिए जाने और उल्टे मदन की माँ को फटकारे जाने के प्रसंग पर लेखक यह मार्मिक सामाजिक सत्य उद्घाटित करते हैं।\n- **व्याख्या:** लेखक बताते हैं कि समाज में धनी वर्ग (महल) और गरीब वर्ग (झोपड़ी) के बीच जब भी संघर्ष होता है, जीत प्रायः धनवानों की होती है। इसका बड़ा कारण यह है कि स्वयं गरीब वर्ग के कुछ लोग (जैसे सेन साहब का सोफ़र या डरा हुआ गिरधरलाल) अपनी ही श्रेणी के भाइयों के विरुद्ध अमीर मालिक का पक्ष लेते हैं। यदि शोषित वर्ग एकजुट हो जाए, तो महल वालों का अन्याय नहीं टिक सकता।\n- **विशेष:** वर्ग-चेतना से ओतप्रोत व्यंग्यात्मक एवं प्रतीकात्मक गद्य-शैली।",
    "concept_md_en": "### Contextual Explanation (Saprasang Vyakhya — 5-Mark Model)\n**Excerpt:** *\"In the battle between mansions and huts, the mansions usually win — but only when other hut-dwellers aid them against their own kind.\"*\n- **Reference:** From *Vish ke Daant* (Godhuli Part-2) by Nalin Vilochan Sharma.\n- **Explanation:** The author exposes how class dominance survives because fearful dependents like the chauffeur or intimidated workers side with wealthy masters against fellow poor people. Solidarity among the oppressed would overturn this injustice.",
    "exam_tip_hi": "यदि **सप्रसंग व्याख्या** में *\"हंस कौओं की जमात में शामिल होने के लिए ललक गया\"* आए, तो स्पष्ट लिखें: **हंस = अमीर खोखा**, **कौओं की जमात = गली के गरीब बच्चे (मदन व उसके साथी)**।",
    "exam_tip_en": "In the \"swan among crows\" explanation, explicitly decode: **Swan = wealthy Khokha**, **Flock of crows = street children (Madan and friends)**.",
    "glossary_terms": [
      {
        "term_hi": "हृदयांतरण",
        "term_en": "Change of Heart / Awakening",
        "pronunciation_hi": "हृ-द-यां-त-रण",
        "definition_hi": "मनोभाव में गहरा सकारात्मक परिवर्तन (गिरधरलाल का भय से गर्व की ओर मुड़ना)।",
        "definition_en": "Profound inner transformation (Girdharlal moving from fear to pride)."
      },
      {
        "term_hi": "लैंगिक भेदभाव",
        "term_en": "Gender Discrimination",
        "pronunciation_hi": "लैं-गिक भे-द-भाव",
        "definition_hi": "बेटा और बेटी के पालन-पोषण व अधिकारों में असमान व्यवहार।",
        "definition_en": "Unequal treatment between sons and daughters in upbringing and rights."
      }
    ],
    "quick_check": {
      "q_hi": "सेन साहब ने खोखा को भविष्य में इंजीनियर बनाने के लिए घर पर किस मिस्त्री को बुलाया था?",
      "q_en": "Which craftsman did Sen Sahab hire at home to train Khokha as a future engineer?",
      "answer_hi": "कारखाने के **बढ़ई मिस्त्री** को (रोज़ एक-दो घंटे ठोक-पीट सिखाने के लिए)।",
      "answer_en": "A **carpenter** from his factory (for 1–2 hours daily)."
    }
  },
  {
    "id": "hin2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "पटना के लेखक की यह कहानी बिहार बोर्ड के परीक्षकों की सबसे प्रिय कहानियों में से एक है। 2018 से 2025 के बीच **कासू, मदन, गिरधरलाल, पाँच बेटियों और काली कार** से जुड़े प्रश्न हर वर्ष पूछे गए हैं।",
    "analogy_en": "Being by a celebrated Patna author, *Vish ke Daant* is a perennial BSEB favorite — questions on Kasu, Madan, Girdharlal, the five daughters, and the black car appear every year.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 2: विष के दाँत",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Chapter 2",
      "caption_hi": "मैट्रिक बोर्ड परीक्षा के सर्वाधिक पुनरावृत्त OMR व विषयनिष्ठ प्रश्न",
      "caption_en": "Most repeated OMR MCQs and subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "विष के दाँत कहानी के रचयिता कौन हैं और उनका जन्म कहाँ हुआ?",
            "नलिन विलोचन शर्मा | जन्म: 18 फरवरी 1916, बदरघाट (पटना)।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Who wrote Vish ke Daant and where was he born?",
            "Nalin Vilochan Sharma | Born 18 Feb 1916, Badarghat (Patna)."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "सेन साहब की कितनी लड़कियाँ थीं और खोखा का दूसरा नाम क्या था?",
            "पाँच लड़कियाँ (सीमा, रजनी, आलो, शेफाली, आरती) | खोखा का नाम: कासू।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "How many daughters did Sen Sahab have and what was Khokha’s real name?",
            "Five daughters (Seema, Rajni, Alo, Shefali, Aarti) | Khokha’s name: Kasu."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2024 (OMR)",
            "मदन किसका बेटा था और उसने कासू के कितने दाँत तोड़ डाले?",
            "किरानी गिरधरलाल का बेटा | मदन ने कासू के दो दाँत तोड़ डाले।"
          ],
          "cells_en": [
            "2020, 2023, 2024 (OMR)",
            "Whose son was Madan and how many teeth of Kasu did he break?",
            "Son of clerk Girdharlal | He knocked out two of Kasu’s teeth."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2023 (OMR)",
            "सेन साहब की नई मोटरकार की कीमत कितनी थी और वह किस रंग की थी?",
            "साढ़े सात हजार रुपये (7,500 रुपये), काले रंग की।"
          ],
          "cells_en": [
            "2019, 2021, 2023 (OMR)",
            "What was the price and colour of Sen Sahab’s new car?",
            "Rs. 7,500, black colour."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (OMR)",
            "सेन साहब अपने बेटे को क्या बनाना चाहते थे?",
            "बिजनेसमैन या इंजीनियर।"
          ],
          "cells_en": [
            "2020, 2022, 2025 (OMR)",
            "What did Sen Sahab want his son to become?",
            "A businessman or an engineer."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "खोखा किन मामलों में अपवाद था?",
            "बुढ़ापे की संतान होने से वह जीवन के नियमों के साथ-साथ घर के सभी अनुशासन व शिक्षा के नियमों का अपवाद था।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "In what matters was Khokha an exception?",
            "Born in his parents’ old age, he was exempt from every house rule and discipline imposed on his sisters."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (5M)",
            "मदन का चरित्र-चित्रण करें अथवा \"विष के दाँत\" कहानी का सारांश लिखें।",
            "मदन का स्वाभिमान, निर्भीकता, वर्ग-प्रतिरोध और गिरधरलाल के गर्व का बिंदुवार 5-अंकीय विश्लेषण।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (5M)",
            "Sketch Madan’s character or summarize Vish ke Daant.",
            "Point-wise 5-mark analysis of Madan’s courage, self-respect, class resistance, and Girdharlal’s pride."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB 2-अंकीय उच्च-आवृत्ति PYQ मॉडल उत्तर\n1. **BSEB 2023, 2025 (2 अंक):** *सेन साहब की पाँचों लड़कियाँ कैसी थीं और उन्हें क्या सिखाया गया था?*\n   - **मॉडल उत्तर:** सेन साहब की पाँचों लड़कियाँ (सीमा, रजनी, आलो, शेफाली, आरती) अत्यंत सुशील, विनम्र और आज्ञाकारी थीं। उन्हें कठोर अनुशासन में \"कठपुतली\" की तरह पाला गया था और केवल यह सिखाया गया था कि **उन्हें क्या नहीं करना है** — यहाँ तक कि उन्हें खिलखिलाकर हँसने की भी मनाही थी।\n2. **BSEB 2020, 2024 (2 अंक):** *गिरधरलाल कौन था और सेन साहब ने उसे नौकरी से क्यों निकाल दिया?*\n   - **मॉडल उत्तर:** गिरधरलाल सेन साहब की फैक्ट्री में एक गरीब किरानी (क्लर्क) और मदन के पिता थे। जब मदन ने गली में लट्टू के झगड़े में सेन साहब के लाड़ले बेटे खोखा के दो दाँत तोड़ दिए, तब क्रोधित होकर सेन साहब ने गिरधरलाल को नौकरी और अहाते के क्वार्टर से निकाल दिया।",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2023, 2025 (2M):** *How were Sen Sahab’s five daughters raised?*\n   - **Model Answer:** Seema, Rajni, Alo, Shefali, and Aarti were docile, obedient \"puppets\" strictly instructed only in what they must not do, barred even from laughing freely.\n2. **BSEB 2020, 2024 (2M):** *Who was Girdharlal and why was he fired?*\n   - **Model Answer:** Girdharlal was a clerk in Sen Sahab’s factory and Madan’s father. Sen Sahab fired him and evicted his family in fury after Madan broke two of Khokha’s teeth.",
    "exam_tip_hi": "OMR में कभी-कभी पूछा जाता है: *\"नलिन विलोचन शर्मा जन्मना किस भाषा के भाषी थे?\"* — सही उत्तर है **भोजपुरी**। तथा *\"मदन अक्सर किसके हाथों से पिटता था?\"* — सही उत्तर है **पिता (गिरधरलाल)** के हाथों से!",
    "exam_tip_en": "Watch two sneaky OMR gems: Nalin Vilochan Sharma’s native tongue (**Bhojpuri**) and who used to beat Madan earlier (**his father Girdharlal**).",
    "glossary_terms": [
      {
        "term_hi": "जेंटलमैन",
        "term_en": "Gentleman",
        "pronunciation_hi": "जें-टल-मैन",
        "definition_hi": "सभ्य, शालीन और संस्कारवान व्यक्ति (पत्रकार महोदय अपने बेटे को यही बनाना चाहते थे)।",
        "definition_en": "A courteous, well-mannered person (what the journalist guest wanted his son to be)."
      },
      {
        "term_hi": "व्यंग्य",
        "term_en": "Satire / Irony",
        "pronunciation_hi": "व्यं-ग्य",
        "definition_hi": "सामाजिक कुरीतियों और पाखंड पर तीखा किंतु कलात्मक कटाक्ष।",
        "definition_en": "Sharp artistic critique exposing social hypocrisy."
      }
    ],
    "quick_check": {
      "q_hi": "पत्रकार महोदय अपने बेटे को क्या बनाना चाहते थे?",
      "q_en": "What did the journalist guest want his son to become?",
      "answer_hi": "एक **जेंटलमैन** (सभ्य व्यक्ति), और आगे जो वह स्वयं अपनी रुचि से बनना चाहे।",
      "answer_en": "A **gentleman**, and thereafter whatever the boy chooses himself."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "लेखक व जन्म",
      "fact_hi": "नलिन विलोचन शर्मा — जन्म: 18 फरवरी 1916 (बदरघाट, पटना), निधन: 12 सितंबर 1961।",
      "fact_en": "Nalin Vilochan Sharma — Born 18 Feb 1916 (Badarghat, Patna), Died 12 Sept 1961."
    },
    {
      "tag": "पाँच बेटियाँ",
      "fact_hi": "सीमा, रजनी, आलो, शेफाली और आरती (\"कठपुतलियाँ\")।",
      "fact_en": "Seema, Rajni, Alo, Shefali, and Aarti (\"puppets\")."
    },
    {
      "tag": "काली कार व खोखा",
      "fact_hi": "स्ट्रीमल इंड काली कार (7,500 रुपये); खोखा (कासू) को इंजीनियर या बिजनेसमैन बनाने की इच्छा।",
      "fact_en": "Black car (Rs. 7,500); ambition to make Khokha (Kasu) an engineer or businessman."
    },
    {
      "tag": "चरम घटना",
      "fact_hi": "लट्टू के खेल में किरानी गिरधरलाल के बेटे मदन ने खोखा के दो दाँत तोड़े।",
      "fact_en": "In a spinning-top fight, clerk Girdharlal’s son Madan knocked out two of Khokha’s teeth."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मदन को सेन साहब के सोफ़र (ड्राइवर) का बेटा लिख देना।",
      "mistake_en": "Mistaking Madan for the chauffeur’s son.",
      "fix_hi": "सही तथ्य: मदन सेन साहब की फैक्ट्री के **किरानी गिरधरलाल** का बेटा था।",
      "fix_en": "Correct fact: Madan was the son of **clerk Girdharlal**."
    },
    {
      "mistake_hi": "खोखा का असली नाम भूलकर मदन से उलझा देना।",
      "mistake_en": "Confusing Kasu and Madan.",
      "fix_hi": "**कासू (खोखा)** = सेन साहब का अमीर बिगड़ैल बेटा; **मदन** = गिरधरलाल का गरीब स्वाभिमानी बेटा।",
      "fix_en": "**Kasu (Khokha)** = Sen Sahab’s spoilt son; **Madan** = Girdharlal’s dignified son."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "खोखा के अपवाद व बेटियों से भेदभाव",
      "topic_en": "Khokha as Exception & Gender Bias",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "मदन का चरित्र-चित्रण व शीर्षक की सार्थकता",
      "topic_en": "Character Sketch of Madan & Title Significance",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch2',
  2,
  'छात्र नलिन विलोचन शर्मा की कहानी का भावानुकूल वाचन करेंगे, मध्यवर्गीय दोहरे मापदंड व वर्ग-संघर्ष को पहचानेंगे तथा पात्रों के चरित्र-चित्रण व सप्रसंग व्याख्या लिखेंगे।',
  'Students will read the story expressively, identify middle-class hypocrisy and class conflict, and compose accurate character sketches and contextual explanations.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "पटना विरासत से जुड़ाव, लेखक परिचय व कथावाचन (भाग 1)",
    "phase_en": "Patna Heritage Hook, Author Bio & Story Reading (Part 1)",
    "teacher_action_hi": "बदरघाट (पटना) के नलिन विलोचन शर्मा और नकेनवाद का परिचय दें। सेन साहब की काली कार, पाँच बेटियों और खोखा के दोहरे नियमों को नाटकीय संवाद शैली में पढ़ाएँ।",
    "teacher_action_en": "Introduce Patna’s Nalin Vilochan Sharma and Nakenwad. Read the opening scenes with expressive dialogue contrasting the five daughters and Khokha.",
    "student_check_hi": "छात्रों से पाँचों बेटियों के नाम और काली कार की कीमत मौखिक पूछें।",
    "student_check_en": "Cold-call students to name all five daughters and the price of the black car."
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "लट्टू संघर्ष, गिरधरलाल का गर्व, शीर्षक-विमर्श व उत्तर-लेखन",
    "phase_en": "Spinning-Top Climax, Girdharlal’s Awakening & Writing Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"महल बनाम झोपड़ी\" की तुलना तालिका बनाएँ। \"महल और झोपड़ी वालों की लड़ाई...\" पंक्ति की 4-कदम सप्रसंग व्याख्या लिखवाएँ और मदन के नायकत्व पर चर्चा कराएँ।",
    "teacher_action_en": "Draw a Mansion vs. Cottage board table, guide 4-step explanation of the famous class-struggle quote, and debate why Madan is the true hero.",
    "student_check_hi": "छात्रों से 2 वाक्यों में लिखवाएँ: \"गिरधरलाल ने अंत में मदन को पीटने के बजाय गोद में क्यों उठा लिया?\"",
    "student_check_en": "Check every student’s 2-sentence answer on why Girdharlal proudly lifted Madan."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — विष के दाँत (कहानी)",
    "heading_en": "Blackboard Master Box — Vish ke Daant",
    "points_hi": [
      "लेखक: नलिन विलोचन शर्मा (जन्म: 18 फरवरी 1916, बदरघाट, पटना | माता: रत्नावती, पिता: पं. रामावतार शर्मा)",
      "सेन साहब: काली कार (7,500 रुपये) | 5 बेटियाँ: सीमा, रजनी, आलो, शेफाली, आरती",
      "खोखा (कासू): घर के नियमों का अपवाद, दुर्ललित | लक्ष्य: इंजीनियर या बिजनेसमैन",
      "गिरधरलाल (किरानी) का बेटा मदन: लट्टू झगड़े में खोखा के 2 दाँत तोड़े (विष के दाँत = अमीरी का दंभ)"
    ],
    "points_en": [
      "Author: Nalin Vilochan Sharma (18 Feb 1916, Badarghat, Patna | Nakenwad pioneer)",
      "Sen Sahab: Black car (Rs. 7,500) | 5 Daughters: Seema, Rajni, Alo, Shefali, Aarti",
      "Khokha (Kasu): Exception to rules, Durlalit | Goal: Engineer/Businessman",
      "Madan (Girdharlal’s son): Breaks 2 of Khokha’s teeth in top fight -> symbolizes defeat of arrogance"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "चरित्र अदालत — \"कहानी का असली नायक कौन?\" (5-मिनट वाद-विवाद)",
    "title_en": "Character Court — \"Who is the True Hero?\" (5-Min Debate)",
    "materials_hi": "चॉक और ब्लैकबोर्ड पर दो नाम: सेन साहब / खोखा बनाम मदन",
    "materials_en": "Chalkboard listing Sen Sahab/Khokha vs. Madan",
    "steps_hi": "कक्षा को दो समूहों में बाँटें — एक समूह बताए कि कहानी का आरंभ सेन साहब से होता है, दूसरा समूह मदन के स्वाभिमान और कथानक के चरम उत्कर्ष के तर्क देकर सिद्ध करे कि मदन ही वास्तविक नायक है।",
    "steps_en": "Split the class into two teams debating structural presence vs. moral climax to prove why Madan is the true protagonist."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "कहानी के सभी प्रमुख पात्रों (सेन साहब, खोखा, पाँच बेटियाँ, मदन, गिरधरलाल) का 2-2 वाक्य में परिचय लिखें।",
    "task_en": "Write 2-sentence profiles for Sen Sahab, Khokha, the 5 daughters, Madan, and Girdharlal."
  },
  {
    "level": "BOARD",
    "task_hi": "पाठ्यपुस्तक के प्रश्न 2, 3 और 5 के 2-अंकीय सटीक उत्तर लिखें।",
    "task_en": "Write 2-mark answers for textbook questions 2, 3, and 5."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"महल और झोपड़ी वालों की लड़ाई...\" पंक्ति की 4-कदम सप्रसंग व्याख्या तैयार करें।",
    "task_en": "Write a 4-step contextual explanation of the mansion-vs-hut quote."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"विष के दाँत\" का अर्थ केवल खोखा के मुँह के दो दाँत तक सीमित समझ लेते हैं।",
    "misconception_en": "Students interpret the title literally as just two milk teeth.",
    "correction_hi": "समझाएँ कि यह प्रतीकात्मक शीर्षक है — \"विष के दाँत\" अमीर वर्ग के घमंड, शोषण और दोहरे मापदंड का प्रतीक हैं।",
    "correction_en": "Emphasize symbolism: the venomous fangs represent elite arrogance and class bullying."
  },
  {
    "misconception_hi": "छात्र नलिन विलोचन शर्मा की जन्म-भाषा हिंदी या मैथिली लिख देते हैं।",
    "misconception_en": "Students write Maithili instead of Bhojpuri as the author’s birth language.",
    "correction_hi": "गोधूलि पाठ्यपुस्तक के अनुसार नलिन विलोचन शर्मा जन्मना **भोजपुरी भाषी** थे।",
    "correction_en": "Per Godhuli Part-2, Nalin Vilochan Sharma was a native **Bhojpuri** speaker."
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
    '10000016-0002-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'लेखक परिचय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'नलिन विलोचन शर्मा का जन्म, माता-पिता, भाषा और वाद याद करें।',
    'Recall Nalin Vilochan Sharma’s birth, parents, mother tongue, and literary school.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "नलिन विलोचन शर्मा — जन्म-तिथि/स्थान, माता-पिता, जन्मना भाषा और प्रमुख काव्य-आंदोलन बताएँ।",
  "front_en": "Nalin Vilochan Sharma — Birth, parents, native tongue, and poetic movement.",
  "back_hi": "जन्म: 18 फरवरी 1916, बदरघाट (पटना) · पिता: पं. रामावतार शर्मा, माता: रत्नावती शर्मा · भाषा: भोजपुरी · आंदोलन: नकेनवाद (प्रपद्यवाद)।",
  "back_en": "Born: 18 Feb 1916, Badarghat (Patna) · Parents: Pt. Ramavatar & Ratnavati Sharma · Tongue: Bhojpuri · Movement: Nakenwad.",
  "pronunciation_hi": "न-लिन वि-लो-चन शर्-मा · न-केन-वाद",
  "mnemonic_hi": "ट्रिक: पटना बदरघाट + भोजपुरी + नकेनवाद (नलिन-केसरी-नरेश)!",
  "mnemonic_en": "Tip: Badarghat Patna + Bhojpuri + Nakenwad (Nalin-Kesari-Naresh)!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'पात्र परिचय फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2023',
    'सेन साहब की पाँच बेटियों के नाम, काली कार की कीमत और खोखा-मदन प्रसंग याद करें।',
    'Recall Sen Sahab’s five daughters, the black car’s price, and the Khokha-Madan climax.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सेन साहब की 5 बेटियाँ + कार की कीमत + खोखा का असली नाम + मदन ने कितने दाँत तोड़े?",
  "front_en": "5 daughters + car price + Khokha’s real name + teeth broken by Madan.",
  "back_hi": "5 बेटियाँ: सीमा, रजनी, आलो, शेफाली, आरती · कार: काली (7,500 रुपये) · खोखा का नाम: कासू · मदन ने लट्टू के झगड़े में 2 दाँत तोड़े।",
  "back_en": "5 daughters: Seema, Rajni, Alo, Shefali, Aarti · Black car: Rs. 7,500 · Khokha = Kasu · Madan broke 2 teeth in top fight.",
  "pronunciation_hi": "सी-मा · र-ज-नी · आ-लो · शे-फा-ली · आर-ती",
  "mnemonic_hi": "ट्रिक: \"सी-र-आ-शे-आ\" = 5 बेटियाँ; 7,500 रुपये की काली कार; 2 टूटे दाँत!",
  "mnemonic_en": "Tip: Seema-Rajni-Alo-Shefali-Aarti; Rs. 7,500 black car; 2 broken teeth!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'पात्र-संबंध मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के पात्रों को स्तंभ B की सही पहचान से मिलाएँ:',
    'Match each character in Column A with their exact identity in Column B:',
    NULL, NULL,
    'विष के दाँत के सभी मुख्य पात्रों की भूमिका याद करें।', 'Recall the role of every key character in Vish ke Daant.',
    'कासू = सेन साहब का लाड़ला बेटा, गिरधरलाल = फैक्ट्री का किरानी, मदन = स्वाभिमानी नायक, रत्नावती शर्मा = लेखक की माता।', 'Each character pairs accurately with their identity from Chapter 2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पात्रों का सही मिलान करें",
  "instruction_en": "Pair each character with their role",
  "pairs": [
    {
      "id": "h2-m1",
      "left_hi": "कासू (खोखा)",
      "left_en": "Kasu (Khokha)",
      "right_hi": "सेन साहब का दुर्ललित बेटा",
      "right_en": "Sen Sahab’s spoilt son"
    },
    {
      "id": "h2-m2",
      "left_hi": "गिरधरलाल",
      "left_en": "Girdharlal",
      "right_hi": "सेन साहब की फैक्ट्री का किरानी",
      "right_en": "Clerk at Sen Sahab’s factory"
    },
    {
      "id": "h2-m3",
      "left_hi": "मदन",
      "left_en": "Madan",
      "right_hi": "खोखा के दो दाँत तोड़ने वाला बालक",
      "right_en": "Boy who broke two of Khokha’s teeth"
    },
    {
      "id": "h2-m4",
      "left_hi": "रत्नावती शर्मा",
      "left_en": "Ratnavati Sharma",
      "right_hi": "नलिन विलोचन शर्मा की माताजी",
      "right_en": "Mother of Nalin Vilochan Sharma"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'खोखा के भविष्य को लेकर सेन साहब की इच्छा वाला वाक्य सही क्रम में सजाएँ:',
    'Arrange the sentence stating Sen Sahab’s ambition for Khokha:',
    NULL, NULL,
    '"सेन साहब" से प्रारंभ करें और "चाहते थे" पर समाप्त करें।', 'Start with "सेन साहब" and end with "चाहते थे".',
    'सही वाक्य: "सेन साहब खोखा को बिजनेसमैन या इंजीनियर बनाना चाहते थे"।', 'Correct sentence: "सेन साहब खोखा को बिजनेसमैन या इंजीनियर बनाना चाहते थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सेन साहब के सपने वाला सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Sen Sahab’s dream for Khokha",
  "grammar_formula": "कर्ता (सेन साहब) + कर्म (खोखा को) + पूरक (बिजनेसमैन या इंजीनियर) + क्रिया",
  "tokens": [
    "सेन",
    "साहब",
    "खोखा",
    "को",
    "बिजनेसमैन",
    "या",
    "इंजीनियर",
    "बनाना",
    "चाहते",
    "थे"
  ],
  "distractors": [
    "किरानी",
    "सोफ़र"
  ],
  "correct_sentence": "सेन साहब खोखा को बिजनेसमैन या इंजीनियर बनाना चाहते थे",
  "pronunciation_hi": "सेन सा-हब खो-खा को बि-ज-नेस-मैन या इं-जी-नि-यर ब-ना-ना चा-ह-ते थे"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'कहानी की चरम घटना वाला वाक्य सही क्रम में जोड़ें:',
    'Assemble the climactic event sentence of Vish ke Daant:',
    NULL, NULL,
    '"लट्टू के खेल में" से प्रारंभ कर "तोड़ डाले" पर समाप्त करें।', 'Start with "लट्टू के खेल में" and finish with "तोड़ डाले".',
    'सही क्रम: "लट्टू के खेल में मदन ने खोखा के दो दाँत तोड़ डाले"।', 'Exact sentence: "लट्टू के खेल में मदन ने खोखा के दो दाँत तोड़ डाले".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मदन और खोखा के संघर्ष का सटीक वाक्य बनाएँ",
  "prompt_en": "Build the climax sentence of the Madan-Khokha clash",
  "grammar_formula": "अधिकरण (लट्टू के खेल में) + कर्ता (मदन ने) + कर्म (खोखा के दो दाँत) + क्रिया",
  "tokens": [
    "लट्टू",
    "के",
    "खेल",
    "में",
    "मदन",
    "ने",
    "खोखा",
    "के",
    "दो",
    "दाँत",
    "तोड़",
    "डाले"
  ],
  "distractors": [
    "चार",
    "गिरधरलाल"
  ],
  "correct_sentence": "लट्टू के खेल में मदन ने खोखा के दो दाँत तोड़ डाले",
  "pronunciation_hi": "ल-ट्टू के खे-ल में म-दन ने खो-खा के दो दाँ-त तो-ड़ डा-ले"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'प्रश्न "कहानी के अंत में गिरधरलाल ने मदन को पीटने के बजाय गोद में क्यों उठा लिया?" के लिए 2/2 अंक वाला सर्वोत्तम उत्तर चुनें:',
    'Select the full-marks BSEB answer for why Girdharlal lifted Madan instead of beating him:',
    NULL, NULL,
    'नौकरी छिनने से भय की समाप्ति और बेटे के स्वाभिमान पर गर्व — दोनों भाव खोजें।', 'Look for freedom from fear after dismissal plus pride in Madan’s courage.',
    'नौकरी छिन जाने के बाद गिरधरलाल का सेन साहब के प्रति भय समाप्त हो गया और वे अपने बेटे मदन के साहस व स्वाभिमान पर गर्व महसूस करने लगे।', 'Once fired, Girdharlal shed his fear and celebrated Madan’s fearless dignity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: गिरधरलाल का हृदयांतरण (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Girdharlal’s Awakening (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर कहानी के मूल मर्म के अनुसार पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Which answer captures the story’s true message for full 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि सेन साहब ने गिरधरलाल को वेतन बढ़ाकर इनाम दिया था और मदन से खुश हो गए थे।",
      "label_en": "Because Sen Sahab rewarded Girdharlal with a raise and forgave Madan."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "नौकरी छिनने से गिरधरलाल का भय समाप्त हो गया था; उन्हें गर्व हुआ कि उनके बेटे मदन ने अमीर के अहंकार रूपी विष के दाँत तोड़ डाले।",
      "label_en": "Losing his job ended Girdharlal’s fear; he felt proud that his son broke the rich boy’s arrogant fangs."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि गिरधरलाल को मदन और खोखा के झगड़े की कोई खबर ही नहीं थी।",
      "label_en": "Because Girdharlal had no idea about the fight between Madan and Khokha."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि मदन ने डरकर खोखा से माफी माँग ली थी और लट्टू वापस दे दिया था।",
      "label_en": "Because Madan apologized out of fear and handed over his spinning top."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'लेखक का जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'नलिन विलोचन शर्मा का जन्म बिहार के किस नगर में हुआ था?',
    'In which city of Bihar was Nalin Vilochan Sharma born?',
    $json$[{"key":"A","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"B","text_hi":"मुजफ्फरपुर","text_en":"Muzaffarpur"},{"key":"C","text_hi":"पटना (बदरघाट)","text_en":"Patna (Badarghat)"},{"key":"D","text_hi":"गया","text_en":"Gaya"}]$json$::jsonb, 'C',
    'वे बाद में इसी नगर के विश्वविद्यालय में हिंदी विभागाध्यक्ष बने।', 'He later chaired the Hindi Department at this city’s university.',
    'नलिन विलोचन शर्मा का जन्म 18 फरवरी 1916 को पटना के बदरघाट में हुआ था।', 'Nalin Vilochan Sharma was born at Badarghat in Patna.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'खोखा का वास्तविक नाम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"विष के दाँत" कहानी में सेन साहब के बेटे "खोखा" का वास्तविक नाम क्या था?',
    'What was the real name of Sen Sahab’s son "Khokha" in Vish ke Daant?',
    $json$[{"key":"A","text_hi":"कासू","text_en":"Kasu"},{"key":"B","text_hi":"मदन","text_en":"Madan"},{"key":"C","text_hi":"गिरधर","text_en":"Girdhar"},{"key":"D","text_hi":"रजनीश","text_en":"Rajnish"}]$json$::jsonb, 'A',
    'यह दो अक्षरों का नाम है जिसका उल्लेख लट्टू-संघर्ष में बार-बार होता है।', 'A two-syllable name repeatedly used in the spinning-top scene.',
    'खोखा का वास्तविक नाम कासू था। बांग्ला में लड़के को लाड़ से खोखा कहते हैं।', 'Khokha’s real name was Kasu.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'पाँच बेटियों की पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'निम्नलिखित में से कौन सेन साहब की पाँच बेटियों में शामिल नहीं थी?',
    'Which of the following names was NOT among Sen Sahab’s five daughters?',
    $json$[{"key":"A","text_hi":"सीमा","text_en":"Seema"},{"key":"B","text_hi":"आलो","text_en":"Alo"},{"key":"C","text_hi":"शेफाली","text_en":"Shefali"},{"key":"D","text_hi":"निर्मला","text_en":"Nirmala"}]$json$::jsonb, 'D',
    'पाँच बेटियाँ थीं: सीमा, रजनी, आलो, शेफाली और आरती।', 'The five daughters were Seema, Rajni, Alo, Shefali, and Aarti.',
    'सीमा, रजनी, आलो, शेफाली और आरती सेन साहब की बेटियाँ थीं; निर्मला "बहादुर" कहानी की पात्र हैं।', 'Nirmala is a character from the story Bahadur, not one of Sen Sahab’s daughters.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'मोटरकार की कीमत', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'सेन साहब की नई काली मोटरकार की कीमत कितनी थी?',
    'How much did Sen Sahab’s new black motorcar cost?',
    $json$[{"key":"A","text_hi":"साढ़े आठ हजार रुपये","text_en":"Rs. 8,500"},{"key":"B","text_hi":"साढ़े सात हजार रुपये","text_en":"Rs. 7,500"},{"key":"C","text_hi":"साढ़े छह हजार रुपये","text_en":"Rs. 6,500"},{"key":"D","text_hi":"नौ हजार रुपये","text_en":"Rs. 9,000"}]$json$::jsonb, 'B',
    'कहानी के प्रथम अनुच्छेद में दर्ज सटीक राशि।', 'Recall the exact price stated in the opening paragraph.',
    'सेन साहब की काले रंग की नई स्ट्रीमल इंड कार की कीमत साढ़े सात हजार (7,500) रुपये थी।', 'Sen Sahab’s black car cost seven and a half thousand rupees.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'गिरधरलाल की नौकरी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'गिरधरलाल सेन साहब की फैक्ट्री में किस पद पर कार्यरत थे?',
    'What position did Girdharlal hold in Sen Sahab’s factory?',
    $json$[{"key":"A","text_hi":"किरानी (क्लर्क)","text_en":"Clerk (Kirani)"},{"key":"B","text_hi":"ड्राइवर (सोफ़र)","text_en":"Chauffeur"},{"key":"C","text_hi":"मैनेजर","text_en":"Manager"},{"key":"D","text_hi":"चौकीदार","text_en":"Watchman"}]$json$::jsonb, 'A',
    'वे दफ़्तर में लिखा-पढ़ी का काम करते थे और अहाते के क्वार्टर में रहते थे।', 'He did clerical office work and lived in the compound quarters.',
    'गिरधरलाल सेन साहब की फैक्ट्री में एक किरानी (क्लर्क) थे।', 'Girdharlal worked as a clerk in Sen Sahab’s factory.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'मदन का स्वाभिमान और संघर्ष', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'मदन और कासू के बीच झगड़ा किस खेल के दौरान हुआ था?',
    'During which game did the scuffle between Madan and Kasu take place?',
    $json$[{"key":"A","text_hi":"कंचा खेलने के दौरान","text_en":"Playing marbles"},{"key":"B","text_hi":"गिल्ली-डंडा खेलने के दौरान","text_en":"Playing gilli-danda"},{"key":"C","text_hi":"पतंग उड़ाने के दौरान","text_en":"Flying kites"},{"key":"D","text_hi":"लट्टू नचाने के दौरान","text_en":"Spinning tops (Lattu)"}]$json$::jsonb, 'D',
    'गली के छोकरों के साथ डोरी लपेटकर जमीन पर घुमाया जाने वाला खेल।', 'The street game involving a string-wound wooden top.',
    'मदन गली के लड़कों के साथ लट्टू नचा रहा था, तभी कासू ने ज़बरदस्ती लट्टू माँगा और झगड़ा हो गया।', 'The clash occurred when Kasu demanded Madan’s spinning top in the street.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'प्रतीकात्मक व्यंग्य', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"हंस कौओं की जमात में शामिल होने के लिए ललक गया" — यहाँ "हंस" और "कौओं की जमात" क्रमशः किसके प्रतीक हैं?',
    'In "the swan longed to join the flock of crows," whom do the swan and crows symbolize?',
    $json$[{"key":"A","text_hi":"सेन साहब और उनके मेहमान","text_en":"Sen Sahab and his guests"},{"key":"B","text_hi":"कासू (खोखा) और गली के गरीब बच्चे (मदन की टोली)","text_en":"Kasu (Khokha) and the poor street boys (Madan’s group)"},{"key":"C","text_hi":"पाँच बेटियाँ और सोफ़र","text_en":"The five daughters and the chauffeur"},{"key":"D","text_hi":"गिरधरलाल और पत्रकार महोदय","text_en":"Girdharlal and the journalist"}]$json$::jsonb, 'B',
    'अमीर बंगले का गोरा-चिट्टा लाड़ला बच्चा जब गली के बच्चों के पास पहुँचा।', 'The wealthy mansion boy stepping into the street boys’ circle.',
    'लेखक ने व्यंग्यात्मक रूप से अमीर खोखा को "हंस" और गली के गरीब बच्चों की टोली को "कौओं की जमात" कहा है।', 'The author satirically contrasts wealthy Khokha (swan) with the street boys (crows).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'लेखक की जन्मना भाषा', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2022',
    'नलिन विलोचन शर्मा जन्मना किस भाषा के भाषी थे?',
    'What was Nalin Vilochan Sharma’s native spoken language by birth?',
    $json$[{"key":"A","text_hi":"मैथिली","text_en":"Maithili"},{"key":"B","text_hi":"अवधी","text_en":"Awadhi"},{"key":"C","text_hi":"भोजपुरी","text_en":"Bhojpuri"},{"key":"D","text_hi":"बंगला","text_en":"Bengali"}]$json$::jsonb, 'C',
    'गोधूलि पाठ 2 के लेखक-परिचय में बिहार की एक प्रमुख लोकभाषा का उल्लेख है।', 'Recall the major Bihar regional language mentioned in Chapter 2’s author bio.',
    'गोधूलि पाठ्यपुस्तक के अनुसार नलिन विलोचन शर्मा जन्मना भोजपुरी भाषी थे।', 'Per Godhuli Part-2, Nalin Vilochan Sharma was a native Bhojpuri speaker.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'Exam Pool: लेखक के माता-पिता', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'नलिन विलोचन शर्मा की माताजी का नाम क्या था?',
    'What was the name of Nalin Vilochan Sharma’s mother?',
    $json$[{"key":"A","text_hi":"पद्मावती शर्मा","text_en":"Padmavati Sharma"},{"key":"B","text_hi":"कलावती शर्मा","text_en":"Kalavati Sharma"},{"key":"C","text_hi":"इंद्रावती शर्मा","text_en":"Indravati Sharma"},{"key":"D","text_hi":"रत्नावती शर्मा","text_en":"Ratnavati Sharma"}]$json$::jsonb, 'D',
    'पिता पं. रामावतार शर्मा और माता का नाम "रत्न" शब्द से शुरू होता है।', 'Her name begins with "Ratna".',
    'नलिन विलोचन शर्मा की माता का नाम रत्नावती शर्मा और पिता का नाम पं. रामावतार शर्मा था।', 'His mother was Ratnavati Sharma and his father was Pt. Ramavatar Sharma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'Exam Pool: कार-प्रसंग मेहमान', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'खोखा ने सेन साहब के किस मेहमान की गाड़ी के पहिए की हवा निकाल दी थी?',
    'Which guest’s car tyre did Khokha deflate at Sen Sahab’s bungalow?',
    $json$[{"key":"A","text_hi":"मिस्टर सिंह","text_en":"Mr. Singh"},{"key":"B","text_hi":"पत्रकार महोदय","text_en":"The Journalist"},{"key":"C","text_hi":"गिरधरलाल","text_en":"Girdharlal"},{"key":"D","text_hi":"सोफ़र","text_en":"The Chauffeur"}]$json$::jsonb, 'A',
    'ड्राइंग रूम में बैठे मेहमान जिनकी गाड़ी बाहर खड़ी थी।', 'Recall the visitor whose car was parked outside the drawing room.',
    'शरारती खोखा ने मेहमान मिस्टर सिंह की कार के पिछले पहिए की हवा निकाल दी थी।', 'Mischievous Khokha deflated the tyre of guest Mr. Singh’s car.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'Exam Pool: नकेनवाद प्रवर्तक', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"दृष्टिकोण" और "साहित्य का इतिहास दर्शन" किनकी प्रसिद्ध आलोचनात्मक रचनाएँ हैं?',
    'Who wrote the famous critical works "Drishtikon" and "Sahitya Ka Itihas Darshan"?',
    $json$[{"key":"A","text_hi":"आचार्य हजारी प्रसाद द्विवेदी","text_en":"Acharya Hazari Prasad Dwivedi"},{"key":"B","text_hi":"डॉ. रामविलास शर्मा","text_en":"Dr. Ramvilas Sharma"},{"key":"C","text_hi":"नलिन विलोचन शर्मा","text_en":"Nalin Vilochan Sharma"},{"key":"D","text_hi":"अशोक वाजपेयी","text_en":"Ashok Vajpeyi"}]$json$::jsonb, 'C',
    'ये कृतियाँ "विष के दाँत" के कहानीकार और पटना विश्वविद्यालय के विभागाध्यक्ष की हैं।', 'Authored by the writer of Vish ke Daant and HOD at Patna University.',
    '"दृष्टिकोण" और "साहित्य का इतिहास दर्शन" नलिन विलोचन शर्मा की प्रसिद्ध आलोचनात्मक कृतियाँ हैं।', 'Both landmark works of Hindi criticism were written by Nalin Vilochan Sharma.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'Exam Pool: पत्रकार महोदय का आदर्श', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2021',
    'सेन साहब के मित्र पत्रकार महोदय अपने बेटे को क्या बनाना चाहते थे?',
    'What did Sen Sahab’s journalist friend wish his own son to become?',
    $json$[{"key":"A","text_hi":"बड़ा उद्योगपति","text_en":"A big industrialist"},{"key":"B","text_hi":"जेंटलमैन (सभ्य इंसान)","text_en":"A gentleman"},{"key":"C","text_hi":"कारखाने का इंजीनियर","text_en":"A factory engineer"},{"key":"D","text_hi":"प्रसिद्ध वकील","text_en":"A famous lawyer"}]$json$::jsonb, 'B',
    'उन्होंने सेन साहब के अहंकारी सपने के विपरीत एक विनम्र और सभ्य शब्द कहा था।', 'He chose a modest, humane ideal contrasting Sen Sahab’s boastfulness.',
    'पत्रकार महोदय ने कहा कि वे पहले अपने बेटे को एक "जेंटलमैन" बनाना चाहते हैं और उसके बाद वह अपनी रुचि से जो चाहे बने।', 'The journalist simply wanted his son to be a gentleman first and choose his own career.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'सेन साहब के परिवार में बच्चों के पालन-पोषण में किए जा रहे लिंग-आधारित भेदभाव को स्पष्ट कीजिए।',
    'Explain the gender-based discrimination practiced in raising children in Sen Sahab’s family.',
    NULL, NULL,
    'पाँचों बेटियों के कठोर नियम और बेटे खोखा को मिली पूरी छूट — दोनों की तुलना करें।', 'Contrast the rigid restrictions on the five daughters with Khokha’s unchecked freedom.',
    NULL, NULL,
    'नलिन विलोचन शर्मा की कहानी *विष के दाँत* में सेन साहब के घर में गहरा **लैंगिक भेदभाव** दिखाई देता है:
1. **पाँचों बेटियों (सीमा, रजनी, आलो, शेफाली, आरती) पर कठोर अंकुश:** उन्हें "कठपुतली" की तरह पाला गया था; उन्हें केवल यह सिखाया गया था कि क्या नहीं करना है, यहाँ तक कि खिलखिलाकर हँसना भी मना था।
2. **बेटे खोखा (कासू) को हर छूट:** इसके विपरीत खोखा घर के हर नियम का **अपवाद** था। कार की हेडलाइट या मेहमान की कार की हवा तोड़ने जैसी उद्दंडता पर भी सेन साहब उसे भविष्य का इंजीनियर मानकर गर्व करते थे।', 'In *Vish ke Daant*, Sen Sahab’s household exhibits glaring **gender bias**:
1. **Strict policing of the five daughters:** Seema, Rajni, Alo, Shefali, and Aarti are raised as obedient "puppets," taught only restrictions and forbidden even spontaneous laughter.
2. **Unchecked indulgence for son Khokha:** Treated as an exception to every rule, Khokha is praised as a budding engineer even when he damages cars and bullies others.',
    $json$[{"cue_hi":"5 बेटियाँ = कठपुतलियाँ (केवल \"क्या नहीं करना है\" की शिक्षा)","cue_en":"5 daughters = puppets restricted by rules"},{"cue_hi":"खोखा (कासू) = हर नियम का अपवाद, तोड़-फोड़ पर भी प्रशंसा","cue_en":"Khokha = exempt from rules, praised for mischief"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"पाँचों बेटियों पर कठोर अनुशासन व \"कठपुतली\" व्यवहार का वर्णन","criterion_en":"Describing strict rules and \"puppet\" treatment of the 5 daughters"},{"step_no":2,"marks":1,"criterion_hi":"बेटे खोखा की अपवाद-स्थिति व लाड़-प्यार से तुलना","criterion_en":"Contrasting with Khokha’s pampered exemption from rules"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0002-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch2', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"विष के दाँत" कहानी का वास्तविक नायक कौन है? मदन का चरित्र-चित्रण करते हुए तर्कपूर्ण उत्तर लिखिए।',
    'Who is the true hero of "Vish ke Daant"? Justify your answer with a character sketch of Madan.',
    NULL, NULL,
    'परिचय, स्वाभिमान व निर्भीकता, वर्ग-प्रतिरोध (लट्टू प्रसंग), और निष्कर्ष (नायकत्व की पुष्टि) — चार बिंदुओं में लिखें।', 'Write in 4 points: Introduction, Self-Respect & Courage, Class Resistance (Spinning-Top Climax), and Conclusion.',
    NULL, NULL,
    'नलिन विलोचन शर्मा की कहानी *विष के दाँत* का वास्तविक नायक **मदन** (सेन साहब की फैक्ट्री के किरानी गिरधरलाल का 5–6 वर्षीय पुत्र) है। उसके चरित्र की प्रमुख विशेषताएँ निम्नलिखित हैं:
1. **स्वाभिमानी एवं संवेदनशील बालक:** मदन गरीब परिवार का होकर भी अत्यंत स्वाभिमानी है। जब सेन साहब का सोफ़र उसे कार छूने पर धक्का देता है, तो वह अपमान को भीतर ही भीतर महसूस करता है और अमीरी की धौंस स्वीकार नहीं करता।
2. **निर्भीक एवं साहसी:** वह गली के बच्चों के बीच निडर होकर खेलता है। जब खोखा बंगले से निकलकर रौब से उसका लट्टू छीनना चाहता है, तो मदन बिना डरे स्पष्ट इनकार कर देता है।
3. **अन्याय का मुँहतोड़ प्रतिकार:** खोखा द्वारा घूँसा मारने पर मदन भी डटकर मुकाबला करता है और उसके **दो दाँत तोड़ डालता है**। यही घटना अमीर वर्ग के अहंकार रूपी **"विष के दाँत"** टूटने का प्रतीक बनती है।
4. **नायकत्व एवं नैतिक विजय:** मदन के इसी साहस से उसके डरे हुए पिता गिरधरलाल का भी आत्मजागरण होता है और वे उसे पीटने के बजाय गर्व से गोद में उठा लेते हैं। कथानक के केंद्रीय संघर्ष और संदेश का वाहक होने के कारण **मदन ही कहानी का सच्चा नायक** है।', 'The true protagonist of Nalin Vilochan Sharma’s *Vish ke Daant* is **Madan**, the 5–6 year old son of clerk Girdharlal. His defining traits prove his heroic stature:
1. **Dignified and Sensitive:** Despite poverty, Madan possesses fierce self-respect and refuses to submit to elite humiliation after being pushed by Sen Sahab’s chauffeur.
2. **Fearless and Independent:** When spoilt Khokha tries to bully him during a street spinning-top game, Madan stands his ground without intimidation.
3. **Resister of Injustice:** Returning Khokha’s punch, Madan knocks out **two of Khokha’s teeth** — symbolically shattering the "venomous fangs" of class arrogance.
4. **Catalyst of Moral Victory:** Madan’s defiance awakens courage in his once-cowed father Girdharlal, who embraces him in pride. Driving both climax and message, **Madan is unmistakably the story’s true hero**.',
    $json$[{"cue_hi":"मदन = किरानी गिरधरलाल का 5–6 वर्षीय स्वाभिमानी पुत्र","cue_en":"Madan = clerk Girdharlal’s 5–6 yr old dignified son"},{"cue_hi":"सोफ़र से अपमान के बाद भी अमीरी की धौंस का विरोध","cue_en":"Resists elite arrogance after chauffeur’s shove"},{"cue_hi":"लट्टू के खेल में खोखा के दो दाँत तोड़े (विष-दंत का प्रतीक)","cue_en":"Breaks 2 of Khokha’s teeth in top fight"},{"cue_hi":"पिता गिरधरलाल का भय खत्म व गर्व से गोद में उठाना","cue_en":"Awakens pride and courage in Girdharlal"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मदन को नायक घोषित करते हुए संक्षिप्त परिचय","criterion_en":"Identifying Madan as protagonist with brief introduction"},{"step_no":2,"marks":1.5,"criterion_hi":"स्वाभिमान, निर्भीकता व सोफ़र-प्रसंग का उल्लेख","criterion_en":"Highlighting self-respect, courage, and the chauffeur clash"},{"step_no":3,"marks":1.5,"criterion_hi":"लट्टू संघर्ष में खोखा के दो दाँत तोड़ने का प्रतीकात्मक महत्व","criterion_en":"Explaining the spinning-top climax and symbolic broken fangs"},{"step_no":4,"marks":1,"criterion_hi":"गिरधरलाल के हृदयांतरण व निष्कर्ष द्वारा नायकत्व की पुष्टि","criterion_en":"Concluding with Girdharlal’s awakening confirming Madan’s heroism"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-10-MIL-HI-CH3 — Bharat Se Hum Kya Seekhen (Max Muller) & Nakhoon Kyon Badhte Hain (Hazari Prasad Dwivedi)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारत से हम क्या सीखें + नाखून क्यों बढ़ते हैं",
  "title_en": "30-Second Mindmap: Max Muller & Hazari Prasad Dwivedi",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin3-root",
    "label_hi": "भारत-महिमा एवं मनुष्यता-दर्शन",
    "label_en": "India’s Wisdom & Human Self-Restraint",
    "subtitle_hi": "गोधूलि-2, गद्य 3–4 · मैक्स मूलर एवं हजारी प्रसाद द्विवेदी",
    "subtitle_en": "Godhuli-2, Prose 3–4 · Max Muller & H.P. Dwivedi"
  },
  "branches": [
    {
      "id": "hin3-b1",
      "label_hi": "1. मैक्स मूलर व भारत-दर्शन",
      "label_en": "1. Max Muller & Real India",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin3-b1a",
          "label_hi": "जन्म: 6 दिसंबर 1823 (डेसाऊ, जर्मनी) | विवेकानंद ने कहा: \"वेदांतियों का वेदांती\"",
          "label_en": "Born: 6 Dec 1823 (Dessau, Germany) | Vivekananda: \"Vedantist of Vedantists\""
        },
        {
          "id": "hin3-b1b",
          "label_hi": "सच्चे भारत के दर्शन ग्रामीण भारत में; अनुवादक: डॉ. भवानी शंकर त्रिवेदी",
          "label_en": "True India dwells in villages; Hindi translator: Dr. Bhawani Shankar Trivedi"
        }
      ]
    },
    {
      "id": "hin3-b2",
      "label_hi": "2. दारिस, संस्कृत व विलियम जोन्स",
      "label_en": "2. Daris, Sanskrit & William Jones",
      "color": "#B45309",
      "children": [
        {
          "id": "hin3-b2a",
          "label_hi": "वारेन हेस्टिंग्स को वाराणसी के पास 172 दारिस (सोने के सिक्के) मिले",
          "label_en": "Warren Hastings found 172 Daris (gold coins) near Varanasi"
        },
        {
          "id": "hin3-b2b",
          "label_hi": "सर विलियम जोन्स (1783) | संस्कृत, ग्रीक व लैटिन की प्राचीन भाषा-एकता",
          "label_en": "Sir William Jones (1783) | Linguistic kinship of Sanskrit, Greek & Latin"
        }
      ]
    },
    {
      "id": "hin3-b3",
      "label_hi": "3. हजारी प्रसाद द्विवेदी व प्रश्न",
      "label_en": "3. H.P. Dwivedi & The Question",
      "color": "#047857",
      "children": [
        {
          "id": "hin3-b3a",
          "label_hi": "जन्म: 1907 (बलिया, उ.प्र.) | निधन: 1979 | विधा: ललित निबंध",
          "label_en": "Born: 1907 (Ballia, UP) | Died: 1979 | Genre: Reflective Essay (Lalit Nibandh)"
        },
        {
          "id": "hin3-b3b",
          "label_hi": "छोटी लड़की का प्रश्न: \"नाखून क्यों बढ़ते हैं?\" — नाखून पशुता की निशानी",
          "label_en": "Young daughter’s question: Nails symbolize ancient animal instinct"
        }
      ]
    },
    {
      "id": "hin3-b4",
      "label_hi": "4. मनुष्यता, स्वाधीनता व कालिदास",
      "label_en": "4. Humanity, Swadhinata & Kalidasa",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin3-b4a",
          "label_hi": "नाखून बढ़ना = अंध-सहजात वृत्ति (पशुता) | काटना = स्व-निर्धारित आत्मबंधन (मनुष्यता)",
          "label_en": "Growing nails = blind instinct | Cutting them = self-chosen restraint"
        },
        {
          "id": "hin3-b4b",
          "label_hi": "स्वाधीनता = स्व के अधीन | कालिदास: \"सब पुराने अच्छे नहीं, सब नए खराब नहीं\"",
          "label_en": "Swadhinata = self-mastery | Kalidasa: Neither all old is good nor all new bad"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin3-sec1",
    "order": 1,
    "heading_hi": "1. दोनों महान लेखकों का जीवन-परिचय एवं ऐतिहासिक-साहित्यिक पृष्ठभूमि",
    "heading_en": "1. Biographical Profiles of Friedrich Max Muller & Acharya Hazari Prasad Dwivedi",
    "analogy_hi": "एक ओर जर्मनी के महान विद्वान **मैक्स मूलर** हैं जिन्होंने यूरोप के नए आई.सी.एस. अधिकारियों को बताया कि भारत कोई पिछड़ा देश नहीं बल्कि ज्ञान, भाषा और सभ्यता का विश्व-संग्रहालय है; दूसरी ओर बलिया (बिहार-सीमा के पास) में जन्मे **आचार्य हजारी प्रसाद द्विवेदी** हैं जो एक छोटी बच्ची के भोले सवाल से संपूर्ण मानव-सभ्यता का इतिहास खोल देते हैं।",
    "analogy_en": "On one side stands German Indologist **Max Muller**, proving to British ICS trainees that India is humanity’s richest cultural treasury; on the other stands **Acharya Hazari Prasad Dwivedi**, unlocking the moral history of civilization from his little daughter’s innocent question.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "मैक्स मूलर (1823–1900) एवं आचार्य हजारी प्रसाद द्विवेदी (1907–1979) — प्रमुख कालक्रम",
      "title_en": "Max Muller & Acharya Hazari Prasad Dwivedi — Key Biographical Timeline",
      "caption_hi": "दोनों पाठों से बोर्ड OMR में पूछे जाने वाले सर्वाधिक महत्वपूर्ण वर्ष",
      "caption_en": "High-yield dates tested in BSEB OMR from both lessons",
      "events": [
        {
          "year": "6 दिसंबर 1823",
          "title_hi": "मैक्स मूलर का जन्म (डेसाऊ, जर्मनी)",
          "title_en": "Birth of Friedrich Max Muller (Dessau, Germany)",
          "detail_hi": "पिता विल्हेल्म मूलर; 18 वर्ष की आयु में लिपजिंग विश्वविद्यालय में संस्कृत का अध्ययन प्रारंभ।",
          "detail_en": "Son of poet Wilhelm Muller; began studying Sanskrit at Leipzig University at age 18.",
          "highlight": true
        },
        {
          "year": "1868–1882",
          "title_hi": "रानी विक्टोरिया का आमंत्रण व कैंब्रिज भाषण",
          "title_en": "Queen Victoria’s Invitation & Cambridge Lectures",
          "detail_hi": "विक्टोरिया ने \"नाइट\" उपाधि दी जिसे मैक्स मूलर ने तुच्छ मानकर अस्वीकार किया; \"भारत से हम क्या सीखें\" भाषण दिया।",
          "detail_en": "Declined knighthood; delivered the celebrated \"India: What Can It Teach Us?\" lectures."
        },
        {
          "year": "28 अक्टूबर 1900",
          "title_hi": "मैक्स मूलर का निधन",
          "title_en": "Passing of Max Muller",
          "detail_hi": "हितोपदेश, मेघदूत, कठ व केन उपनिषद् का जर्मन अनुवाद; विवेकानंद ने कहा \"वेदांतियों का वेदांती\"।",
          "detail_en": "Translated Hitopadesha, Meghaduta, Katha & Kena Upanishads into German."
        },
        {
          "year": "1907 ई.",
          "title_hi": "हजारी प्रसाद द्विवेदी का जन्म (आरत दुबे का छपरा, बलिया)",
          "title_en": "Birth of Hazari Prasad Dwivedi (Ballia, UP)",
          "detail_hi": "शांतिनिकेतन, काशी हिंदू विश्वविद्यालय व चंडीगढ़ में प्राध्यापक; पद्म भूषण व साहित्य अकादमी (आलोक पर्व) से सम्मानित।",
          "detail_en": "Taught at Shantiniketan, BHU, and Panjab University; won Sahitya Akademi Award for Alok Parva.",
          "highlight": true
        },
        {
          "year": "1979 ई.",
          "title_hi": "आचार्य हजारी प्रसाद द्विवेदी का निधन (दिल्ली)",
          "title_en": "Passing of Acharya Dwivedi (Delhi)",
          "detail_hi": "प्रमुख कृतियाँ: अशोक के फूल, कुटज, कल्पलता, बाणभट्ट की आत्मकथा, कबीर, हिंदी साहित्य का आदिकाल।",
          "detail_en": "Immortal works: Ashok ke Phool, Kutaj, Banabhatta ki Atmakatha, Kabir."
        }
      ]
    },
    "concept_md_hi": "### भाग क — मैक्स मूलर (भारत से हम क्या सीखें — भाषण)\n- **पूरा नाम:** फ्रेडरिक मैक्स मूलर (जन्म: **6 दिसंबर 1823**, डेसाऊ, जर्मनी | निधन: **28 अक्टूबर 1900**)।\n- **विशेष उपाधि:** स्वामी विवेकानंद ने इन्हें **\"वेदांतियों का वेदांती\"** कहा था।\n- **प्रमुख अनुवाद:** *हितोपदेश*, *मेघदूत* (पद्यानुवाद), तथा *कठ* व *केन* उपनिषद् का जर्मन भाषा में अनुवाद।\n- **हिंदी रूपांतरण:** मूल अंग्रेजी पुस्तक *India: What Can It Teach Us?* के प्रथम भाषण का हिंदी अनुवाद **डॉ. भवानी शंकर त्रिवेदी** ने किया।\n\n### भाग ख — आचार्य हजारी प्रसाद द्विवेदी (नाखून क्यों बढ़ते हैं — ललित निबंध)\n- **जन्म:** **1907 ई.**, आरत दुबे का छपरा, बलिया (उ.प्र.) | **निधन:** **1979 ई.**, दिल्ली।\n- **प्रमुख रचनाएँ:** *अशोक के फूल*, *कल्पलता*, *विचार और वितर्क*, *कुटज*, *आलोक पर्व* (**साहित्य अकादमी पुरस्कार**), *बाणभट्ट की आत्मकथा*, *चारु चंद्रलेख*, *पुनर्नवा*, *अनामदास का पोथा*, *कबीर*।\n- **सम्मान:** भारत सरकार से **पद्म भूषण** तथा लखनऊ विश्वविद्यालय से **डी.लिट.** की मानद उपाधि।",
    "concept_md_en": "### Part A — Max Muller (Bharat Se Hum Kya Seekhen — Speech)\n- **Birth & Death:** 6 December 1823 (Dessau, Germany) — 28 October 1900.\n- **Title:** Swami Vivekananda called him the **\"Vedantist of Vedantists\"**.\n- **Hindi Translator:** **Dr. Bhawani Shankar Trivedi**.\n\n### Part B — Acharya Hazari Prasad Dwivedi (Nakhoon Kyon Badhte Hain — Lalit Nibandh)\n- **Birth & Death:** 1907 (Ballia, UP) — 1979 (Delhi).\n- **Awards & Works:** Padma Bhushan, Sahitya Akademi Award (*Alok Parva*), *Ashok ke Phool*, *Kutaj*, *Banabhatta ki Atmakatha*, *Anamdas ka Potha*.",
    "exam_tip_hi": "दोनों पाठों की विधा कभी न भूलें: **भारत से हम क्या सीखें = भाषण** (अनुवादक: डॉ. भवानी शंकर त्रिवेदी) और **नाखून क्यों बढ़ते हैं = ललित निबंध**।",
    "exam_tip_en": "Lock the genres cleanly: *Bharat Se Hum Kya Seekhen* = **Speech**; *Nakhoon Kyon Badhte Hain* = **Lalit Nibandh (Reflective Essay)**.",
    "glossary_terms": [
      {
        "term_hi": "वेदांतियों का वेदांती",
        "term_en": "Vedantist of Vedantists",
        "pronunciation_hi": "वे-दां-ति-यों का वे-दां-ती",
        "definition_hi": "स्वामी विवेकानंद द्वारा मैक्स मूलर को दी गई सर्वोच्च प्रशंसात्मक उपाधि।",
        "definition_en": "Highest tribute paid by Swami Vivekananda to Max Muller."
      },
      {
        "term_hi": "ललित निबंध",
        "term_en": "Reflective / Personal Essay",
        "pronunciation_hi": "ल-लित नि-बंध",
        "definition_hi": "संस्कृति, इतिहास, व्यक्तिगत अनुभूति और सरस शैली का सुंदर संगम (\"नाखून क्यों बढ़ते हैं\")।",
        "definition_en": "Graceful Hindi literary essay blending personal musing, history, and philosophy."
      }
    ],
    "quick_check": {
      "q_hi": "आचार्य हजारी प्रसाद द्विवेदी को किस रचना पर साहित्य अकादमी पुरस्कार मिला था?",
      "q_en": "For which book did Acharya Hazari Prasad Dwivedi win the Sahitya Akademi Award?",
      "answer_hi": "**आलोक पर्व** पर।",
      "answer_en": "For **Alok Parva**."
    }
  },
  {
    "id": "hin3-sec2",
    "order": 2,
    "heading_hi": "2. भारत से हम क्या सीखें: सच्चा ग्रामीण भारत, 172 दारिस सिक्के और संस्कृत की महिमा",
    "heading_en": "2. What India Teaches Us: Rural India, 172 Daris Gold Coins & Sanskrit’s Glory",
    "analogy_hi": "यदि कोई विदेशी पर्यटक केवल पटना एयरपोर्ट या बड़े मॉल देखकर लौट जाए, तो क्या वह असली बिहार को समझ पाएगा? नहीं! ठीक वैसे ही **मैक्स मूलर** कहते हैं कि **सच्चे भारत के दर्शन** कलकत्ता-बंबई के शहरी दफ्तरों में नहीं, बल्कि **प्राकृतिक सुषमा से परिपूर्ण भारतीय गाँवों** में होते हैं।",
    "analogy_en": "Just as seeing only city malls cannot reveal the soul of Bihar, **Max Muller** tells young officers that **true India** lives in its villages — not in colonial offices of Calcutta or Bombay.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मैक्स मूलर के भाषण के 6 सर्वाधिक पूछे जाने वाले बोर्ड तथ्य",
      "title_en": "Six Most Tested Board Facts from Max Muller’s Speech",
      "caption_hi": "प्रत्येक पंक्ति से BSEB OMR एवं 2-अंकीय प्रश्न सीधे बनते हैं",
      "caption_en": "Every row maps directly to BSEB OMR and 2-mark questions",
      "headers_hi": [
        "विषय-बिंदु",
        "पाठ में वर्णित सटीक तथ्य",
        "बोर्ड परीक्षा में महत्व"
      ],
      "headers_en": [
        "Topic",
        "Exact Fact from the Speech",
        "Board Exam Relevance"
      ],
      "rows": [
        {
          "cells_hi": [
            "सच्चा भारत कहाँ बसता है?",
            "मुंबई, कलकत्ता या मद्रास जैसे शहरों में नहीं, बल्कि ग्रामीण भारत में।",
            "सब्जेक्टिव 2M व OMR में सर्वाधिक पुनरावृत्त।"
          ],
          "cells_en": [
            "Where does real India live?",
            "Not in Mumbai, Calcutta, or Madras, but in rural India.",
            "Top recurring 2M and OMR question."
          ]
        },
        {
          "cells_hi": [
            "172 दारिस नामक सोने के सिक्के",
            "वारेन हेस्टिंग्स को वाराणसी के पास मिले; ईस्ट इंडिया कंपनी ने उन्हें दुर्भाग्यवश गला दिया।",
            "OMR में संख्या (172) व सिक्के का प्रकार (सोना) पूछा जाता है।"
          ],
          "cells_en": [
            "172 Daris Gold Coins",
            "Found by Warren Hastings near Varanasi; tragically melted by East India Company.",
            "Tested on exact number (172) and metal (gold)."
          ]
        },
        {
          "cells_hi": [
            "सर विलियम जोन्स (1783)",
            "1783 ई. में भारत आए; संस्कृत, ग्रीक व लैटिन भाषाओं की पारिवारिक एकता सिद्ध की।",
            "OMR में आगमन वर्ष (1783) व संस्कृत की प्राचीनता।"
          ],
          "cells_en": [
            "Sir William Jones (1783)",
            "Arrived in India in 1783; proved linguistic kinship of Sanskrit, Greek, and Latin.",
            "Tested on arrival year (1783) and Indo-European link."
          ]
        },
        {
          "cells_hi": [
            "संस्कृत की अग्नि शब्द-यात्रा",
            "संस्कृत का \"अग्नि\" शब्द लैटिन में \"इग्निस\" (Ignis) रूप में जीवित है।",
            "भाषा-विज्ञान से जुड़ा टॉपर्स-स्तरीय OMR तथ्य।"
          ],
          "cells_en": [
            "Sanskrit Agni -> Latin Ignis",
            "Shows how Sanskrit preserves root meanings lost in European tongues.",
            "Topper-tier linguistic OMR question."
          ]
        },
        {
          "cells_hi": [
            "प्रत्नमानव व निर्वंशविद्या",
            "प्रत्नमानव = प्राचीन मानव; निर्वंशविद्या (Ethnology) = मानव-विज्ञान; हर्कस = वनस्पति वैज्ञानिक।",
            "सीधे शब्दार्थ OMR प्रश्न (हर्कस, हैकर्स, प्रत्नमानव)।"
          ],
          "cells_en": [
            "Pratnamanav & Nirvanshvidya",
            "Pratnamanav = ancient human; Nirvanshvidya = ethnology; Hooker = botanist.",
            "Direct vocabulary OMR questions."
          ]
        },
        {
          "cells_hi": [
            "सर्वविध संपदा से परिपूर्ण देश",
            "यदि विश्व में कोई देश प्राकृतिक सौंदर्य, दर्शन, नीति-कथा व ज्ञान में अग्रणी है तो वह भारत है।",
            "दीर्घ उत्तरीय (5M) सारांश का केंद्रीय आधार।"
          ],
          "cells_en": [
            "Land of All-Round Wealth",
            "Unmatched in nature, philosophy, fables, law, and linguistics.",
            "Core thesis for 5-mark summary essays."
          ]
        }
      ]
    },
    "concept_md_hi": "### भाषण का केंद्रीय मर्म (5 मुख्य बिंदु)\n1. **विश्व-दर्शन की प्रयोगशाला भारत:** मैक्स मूलर कहते हैं कि यदि कोई पूछे कि आकाश के नीचे वह कौन-सा देश है जो सर्वविध संपदा और प्राकृतिक सौंदर्य से परिपूर्ण है, जहाँ मानव-मस्तिष्क ने जीवन की सबसे गंभीर समस्याओं पर विचार किया है, तो वे निस्संकोच **भारत** की ओर संकेत करेंगे।\n2. **वारेन हेस्टिंग्स और 172 दारिस का दुखद प्रसंग:** गवर्नर-जनरल **वारेन हेस्टिंग्स** को वाराणसी के पास **172 दारिस (प्राचीन सोने के सिक्के)** से भरा घड़ा मिला। उन्होंने ऐतिहासिक महत्व समझकर इसे ईस्ट इंडिया कंपनी के निदेशकों को इंग्लैंड भेजा, किंतु कंपनी के निदेशकों ने उसका महत्व न समझते हुए उन दुर्लभ सिक्कों को **गला डाला**!\n3. **संस्कृत भाषा का विश्व-महत्व:** संस्कृत की सबसे बड़ी विशेषता इसकी **अत्यंत प्राचीनता** और वैज्ञानिक संरचना है। संस्कृत के बिना ग्रीक, लैटिन और यूरोपीय भाषाओं के इतिहास को नहीं समझा जा सकता (जैसे संस्कृत का **अग्नि** लैटिन में **इग्निस** और **मूषक** लैटिन में **मूस** बना)।\n4. **भारत की नीति-कथाएँ और धर्म-दर्शन:** पंचतंत्र की कहानियाँ, बौद्ध धर्म, वेदांत और ग्रामीण पंचायत-व्यवस्था — इन सबका अध्ययन कर यूरोप के युवा अधिकारी अपने जीवन को समृद्ध बना सकते हैं।",
    "concept_md_en": "### Core Essence of Max Muller’s Speech\n1. **India as Humanity’s Living Museum:** Rich in nature, philosophy, ethics, botany, and jurisprudence.\n2. **The Tragedy of 172 Daris Coins:** Governor-General **Warren Hastings** sent 172 ancient gold coins (*Daris*) found near Varanasi to London, where ignorant East India Company directors melted them down.\n3. **Primacy of Sanskrit:** Its unmatched antiquity unlocks Indo-European linguistics (e.g., Sanskrit *Agni* -> Latin *Ignis*).\n4. **Rural India:** Authentic Indian character lives in its villages, not colonial ports.",
    "exam_tip_hi": "BSEB में दो शब्दार्थ हर दूसरे साल आते हैं: **\"दारिस\"** = सोने का प्राचीन सिक्का; **\"हर्कस\"** = वनस्पति वैज्ञानिक; **\"प्रत्नमानव\"** = प्राचीन मानव!",
    "exam_tip_en": "Memorize these three high-frequency OMR terms: **Daris** = ancient gold coin; **Hooker (Harkas)** = botanist; **Pratnamanav** = ancient human.",
    "glossary_terms": [
      {
        "term_hi": "दारिस",
        "term_en": "Daris (Ancient Gold Coin)",
        "pronunciation_hi": "दा-रिस",
        "definition_hi": "सोने का प्राचीन सिक्का (वारेन हेस्टिंग्स को वाराणसी के पास 172 दारिस मिले थे)।",
        "definition_en": "Ancient gold coin; Warren Hastings discovered a pot of 172 near Varanasi."
      },
      {
        "term_hi": "निर्वंशविद्या",
        "term_en": "Ethnology / Human Science",
        "pronunciation_hi": "निर्-वंश-वि-द्या",
        "definition_hi": "मानव-जातियों, उनकी उत्पत्ति और संस्कृतियों का वैज्ञानिक अध्ययन (मानव-विज्ञान)।",
        "definition_en": "Scientific study of human races, origins, and cultures."
      }
    ],
    "quick_check": {
      "q_hi": "वारेन हेस्टिंग्स को वाराणसी के पास सोने के कितने दारिस सिक्के मिले थे और उनका क्या हुआ?",
      "q_en": "How many Daris gold coins did Warren Hastings find near Varanasi, and what happened to them?",
      "answer_hi": "**172 दारिस** मिले थे, जिन्हें ईस्ट इंडिया कंपनी के निदेशकों ने ऐतिहासिक महत्व न समझकर **गला दिया**।",
      "answer_en": "**172 Daris coins**, which East India Company directors ignorantly **melted down**."
    }
  },
  {
    "id": "hin3-sec3",
    "order": 3,
    "heading_hi": "3. नाखून क्यों बढ़ते हैं: पशुता से मनुष्यता की ऐतिहासिक यात्रा",
    "heading_en": "3. Why Nails Grow: Humanity’s Historical Journey from Brutality to Compassion",
    "analogy_hi": "सोचिए जब हम हर सप्ताह नेल-कटर से अपने नाखून काटते हैं, तो क्या हम केवल सफ़ाई कर रहे होते हैं? आचार्य हजारी प्रसाद द्विवेदी मुस्कुराते हुए कहते हैं — नहीं! नाखून काटना दरअसल हमारे भीतर बचे **जंगली पशु** को हर सप्ताह याद दिलाना है कि अब हम **अस्त्र-शस्त्र के नहीं, प्रेम और अहिंसा के युग के मनुष्य** हैं।",
    "analogy_en": "Trimming our nails every week is more than hygiene — Acharya Dwivedi reveals it as our recurring moral vow to leave behind ancient animal brutality and choose human compassion.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "नाखून क्यों बढ़ते हैं — मानव सभ्यता के विकास का वैचारिक प्रवाह",
      "title_en": "Why Nails Grow — Conceptual Flow of Human Moral Evolution",
      "direction": "TB",
      "steps": [
        {
          "id": "n1",
          "label_hi": "1. छोटी लड़की का अबोध प्रश्न",
          "label_en": "1. Little Daughter’s Innocent Question",
          "detail_hi": "\"आदमी के नाखून क्यों बढ़ते हैं?\" — लेखक सोचने को विवश (अल्पज्ञ पिता बड़ा दयनीय जीव होता है)",
          "detail_en": "\"Why do human nails keep growing?\" — sparks deep philosophical reflection",
          "accent": "indigo"
        },
        {
          "id": "n2",
          "label_hi": "2. प्रागैतिहासिक युग (पशुता का अस्त्र)",
          "label_en": "2. Prehistoric Era (Animal Weapon)",
          "detail_hi": "लाखों वर्ष पहले जब मनुष्य वनमानुष था, तब नाखून और दाँत ही जीवन-रक्षा के प्रमुख अस्त्र थे",
          "detail_en": "Millions of years ago, nails and teeth were primitive survival weapons",
          "accent": "amber"
        },
        {
          "id": "n3",
          "label_hi": "3. अस्त्रों का विकास (हड्डी -> धातु -> एटम बम)",
          "label_en": "3. Escalation of External Weapons",
          "detail_hi": "दधीचि की हड्डी का वज्र, पत्थर, लोहा, बंदूक और आज का एटम बम — बाहर अस्त्र बढ़े, भीतर पशुता बची",
          "detail_en": "From bone and stone to iron, guns, and nuclear bombs — external violence grew",
          "accent": "slate"
        },
        {
          "id": "n4",
          "label_hi": "4. सच्ची मनुष्यता (संयम, प्रेम और अहिंसा)",
          "label_en": "4. True Humanity (Self-Restraint & Ahimsa)",
          "detail_hi": "नाखून काटना = पशुता का त्याग | गांधीजी व भारतीय संस्कृति का संदेश: बाहर नहीं, भीतर की ओर देखो",
          "detail_en": "Cutting nails rejects brutality; true victory lies in restraint, empathy, and non-violence",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "n1",
          "to": "n2",
          "label_hi": "इतिहास की खोज",
          "label_en": "Historical inquiry"
        },
        {
          "from": "n2",
          "to": "n3",
          "label_hi": "भौतिक अस्त्र-दौड़",
          "label_en": "Arms escalation"
        },
        {
          "from": "n3",
          "to": "n4",
          "label_hi": "नैतिक बोध",
          "label_en": "Moral awakening"
        }
      ]
    },
    "concept_md_hi": "### ललित निबंध के प्रमुख सांस्कृतिक एवं दार्शनिक बिंदु\n1. **नाखून पशुता की निशानी क्यों हैं?** लाखों वर्ष पहले जब मनुष्य जंगली और वनमानुष जैसा था, तब उसे अपनी रक्षा के लिए नाखूनों की आवश्यकता थी। बाद में उसने हड्डी (जैसे **दधीचि की हड्डी से इंद्र का वज्र**), पत्थर, लोहा, बंदूक और **एटम बम** बना लिए। फिर भी निर्लज्ज नाखून आज भी बढ़ते हैं — वे याद दिलाते हैं कि मनुष्य भीतर से अब भी पशु-वृत्ति से पूरी तरह मुक्त नहीं हुआ है।\n2. **नाखूनों का प्राचीन सौंदर्य-बोध:** लगभग दो हजार वर्ष पहले **वात्स्यायन के कामसूत्र** में उल्लेख है कि भारतीय नागरिक नाखूनों को **सिक्थक (मोम)** और **अलक्तक (आलता)** से रगड़कर चिकना व लाल बनाते थे। **गौड़ देश** (बंगाल) के लोग **बड़े-बड़े नाखून** पसंद करते थे, जबकि **दाक्षिणात्य** (दक्षिण भारत के लोग) **छोटे नाखून** पसंद करते थे।\n3. **सच्ची मनुष्यता की परिभाषा:** आचार्य द्विवेदी के अनुसार मनुष्य की **चरितार्थता (सार्थकता)** अस्त्र-शस्त्र बढ़ाने में नहीं, बल्कि **प्रेम, मैत्री, त्याग, तपस्या और सबके मंगल के लिए स्वयं को निःशेष भाव से दे देने** में है।\n4. **कालिदास की अमर उक्ति:** *\"सब पुराने अच्छे नहीं होते और सब नए खराब नहीं होते। भला मानुस दोनों की जाँच करके हितकर को ग्रहण करता है और मूढ़ लोग दूसरों के इशारे पर भटकते रहते हैं।\"*",
    "concept_md_en": "### Cultural & Philosophical Pillars of Dwivedi’s Essay\n1. **Nails as Vestiges of Animality:** Primitive survival weapons now replaced by external arms up to the atom bomb; their relentless growth reminds us of our latent brutal instinct.\n2. **Historical Cosmetics (Kamasutra):** 2,000 years ago people polished nails with wax (*Sikthak*) and red dye (*Alaktak*); Gauda people favoured long nails while Southerners (*Dakshinatya*) preferred short ones.\n3. **True Fulfilment of Humanity:** Not in stockpiling weapons, but in love, friendship, sacrifice, and self-restraint.\n4. **Kalidasa’s Maxim:** *\"Not everything old is good, nor is everything new bad — the wise test both and choose what benefits humanity.\"*",
    "exam_tip_hi": "BSEB में दो तथ्य बहुत पूछे जाते हैं: (1) **गौड़ देश** के लोग कैसे नाखून पसंद करते थे — **बड़े-बड़े**; (2) **सिक्थक** का अर्थ क्या है — **मोम**, और **अलक्तक** = **आलता**।",
    "exam_tip_en": "High-yield OMR facts: **Gauda** people liked **long nails**; **Sikthak** = wax; **Alaktak** = red lac dye.",
    "glossary_terms": [
      {
        "term_hi": "सिक्थक एवं अलक्तक",
        "term_en": "Wax & Red Lac Dye",
        "pronunciation_hi": "सिक्-थक · अ-लक्-तक",
        "definition_hi": "सिक्थक = मोम; अलक्तक = आलता — जिनका उपयोग प्राचीन भारत में नाखून चमकाने में होता था।",
        "definition_en": "Wax (Sikthak) and red dye (Alaktak) used historically to polish nails."
      },
      {
        "term_hi": "सहजात वृत्ति",
        "term_en": "Innate Instinct",
        "pronunciation_hi": "स-ह-जात वृत्-ति",
        "definition_hi": "अनजान स्मृति या जन्मजात स्वाभाविक प्रवृत्ति (जैसे नाखून और बाल का अपने-आप बढ़ना)।",
        "definition_en": "Unconscious inherited biological instincts like nail and hair growth."
      }
    ],
    "quick_check": {
      "q_hi": "किस प्रसिद्ध संस्कृत कवि ने कहा था — \"सब पुराने अच्छे नहीं होते और सब नए खराब नहीं होते\"?",
      "q_en": "Which great Sanskrit poet said, \"All that is old is not good, nor is all that is new bad\"?",
      "answer_hi": "महाकवि **कालिदास** ने (*मालविकाग्निमित्रम्* में)।",
      "answer_en": "Great poet **Kalidasa** (in *Malavikagnimitram*)."
    }
  },
  {
    "id": "hin3-sec4",
    "order": 4,
    "heading_hi": "4. स्वाधीनता बनाम इंडिपेंडेंस (आत्मबंधन का दर्शन) एवं दोनों पाठों का व्याकरण",
    "heading_en": "4. Swadhinata vs. Independence (Self-Mastery) & Combined Chapter Grammar",
    "analogy_hi": "अंग्रेजी शब्द **Independence** का अर्थ है \"किसी के अधीन न होना\" (अनधीनता), जैसे बिना लगाम का घोड़ा। किंतु हमारी भारतीय संस्कृति ने **स्वाधीनता** और **स्वराज** शब्द चुना — जिसका अर्थ है **अपने ही नैतिक नियंत्रण (आत्मसंयम) के अधीन रहना**। यही अंतर पशु और मनुष्य का अंतर है।",
    "analogy_en": "While English **Independence** simply means unrestrained absence of control, Indian tradition chose **Swadhinata** and **Swaraj** — mastery over one’s own lower impulses.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "नाखून का बढ़ना (पशुता) बनाम नाखून का काटना (मनुष्यता व स्वाधीनता)",
      "title_en": "Growing Nails (Animality) vs. Cutting Nails (Humanity & Swadhinata)",
      "caption_hi": "आचार्य हजारी प्रसाद द्विवेदी का केंद्रीय नैतिक समीकरण",
      "caption_en": "Acharya Hazari Prasad Dwivedi’s core ethical equation",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 238,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 40,
          "width": 240,
          "height": 190,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 156,
          "y": 70,
          "text_hi": "नाखूनों का बढ़ना (पशुता)",
          "text_en": "Growing Nails (Animality)",
          "fill": "#991B1B",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 156,
          "y": 104,
          "text_hi": "अंध-सहजात वृत्ति",
          "text_en": "Blind biological instinct",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 132,
          "text_hi": "क्रोध, लोभ, मोह, हिंसा",
          "text_en": "Anger, greed, violence",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 160,
          "text_hi": "अस्त्र-शस्त्र व एटम बम की दौड़",
          "text_en": "Weapons & atom bomb race",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 198,
          "text_hi": "अनधीनता (नियंत्रण-रहित)",
          "text_en": "Unrestrained impulse",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 288,
          "y1": 135,
          "x2": 352,
          "y2": 135,
          "stroke": "#047857",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "आत्मसंयम",
          "text_en": "Restraint",
          "fill": "#047857",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 364,
          "y": 40,
          "width": 240,
          "height": 190,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 484,
          "y": 70,
          "text_hi": "नाखूनों को काटना (मनुष्यता)",
          "text_en": "Cutting Nails (Humanity)",
          "fill": "#065F46",
          "fontSize": 14,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 484,
          "y": 104,
          "text_hi": "स्व-निर्धारित आत्मबंधन",
          "text_en": "Self-imposed moral discipline",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 132,
          "text_hi": "सत्य, अहिंसा, प्रेम व मैत्री",
          "text_en": "Truth, Ahimsa, love, empathy",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 160,
          "text_hi": "दूसरों के सुख-दुख में संवेदना",
          "text_en": "Shared empathy for all beings",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 198,
          "text_hi": "स्वाधीनता / स्वराज (स्व के अधीन)",
          "text_en": "Swadhinata / Swaraj",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से भाषा की बात (व्याकरण मास्टर बिंदु)\n- **महत्वपूर्ण संधि-विच्छेद:**\n  - **स्वाधीनता** = स्व + अधीनता (दीर्घ स्वर संधि)\n  - **वेदांती** = वेद + अंती (दीर्घ स्वर संधि)\n  - **निर्लज्ज** = निः + लज्ज (विसर्ग संधि)\n  - **अल्पज्ञ** = अल्प + ज्ञ (कम जानने वाला)\n- **समास पहचान:**\n  - **नखधर** = नख (नाखून) को धारण करने वाला (तत्पुरुष / बहुव्रीहि)\n  - **अस्त्र-शस्त्र** = अस्त्र और शस्त्र (द्वंद्व समास)\n  - **वनमानुष** = वन में रहने वाला मानुष (तत्पुरुष समास)\n- **अर्थ-भेद (बोर्ड उपयोगी):** **अस्त्र** = फेंककर चलाया जाने वाला हथियार (बाण, भाला); **शस्त्र** = हाथ में पकड़कर चलाया जाने वाला हथियार (तलवार, कटार)।",
    "concept_md_en": "### Combined Grammar Highlights (Bhasha Ki Baat)\n- **Sandhi:** *Swadhinata* = *Swa + Adhinata* (Dirgha); *Nirlajja* = *Nih + Lajja* (Visarga).\n- **Samas:** *Astra-Shastra* (Dvandva), *Vanmanush* (Tatpurush).\n- **Distinction:** *Astra* = missile weapon thrown from a distance; *Shastra* = hand-held weapon.",
    "exam_tip_hi": "शब्द **\"स्वाधीनता\"** का शाब्दिक अर्थ (**स्व के अधीन रहना**) और गांधीजी की मृत्यु के संदर्भ में **\"उस बूढ़े ने कहा था — बाहर नहीं, भीतर की ओर देखो\"** — यह 2M प्रश्न के लिए बहुत महत्वपूर्ण है।",
    "exam_tip_en": "Remember **Swadhinata = self-governance** and Dwivedi’s moving reference to **Mahatma Gandhi (\"Look inward, not outward\")**.",
    "glossary_terms": [
      {
        "term_hi": "स्वाधीनता",
        "term_en": "Self-Rule / Moral Freedom",
        "pronunciation_hi": "स्वा-धी-न-ता",
        "definition_hi": "स्व + अधीनता अर्थात् अपने ही नैतिक अनुशासन और संयम के अधीन रहना।",
        "definition_en": "Governance over oneself through moral self-restraint rather than mere absence of rules."
      },
      {
        "term_hi": "चरितार्थता",
        "term_en": "Fulfilment / True Purpose",
        "pronunciation_hi": "च-रि-तार्-थ-ता",
        "definition_hi": "जीवन की सार्थकता (मनुष्य की चरितार्थता प्रेम, मैत्री और त्याग में है)।",
        "definition_en": "True meaning and fulfilment of human life."
      }
    ],
    "quick_check": {
      "q_hi": "\"इंडिपेंडेंस\" के लिए भारतवासियों ने \"अनधीनता\" न चुनकर कौन-सा सार्थक शब्द चुना?",
      "q_en": "Which meaningful word did Indians choose instead of mere \"Anadhinata\" for Independence?",
      "answer_hi": "**स्वाधीनता** (और **स्वराज**), जिसका अर्थ है स्व के अधीन रहना।",
      "answer_en": "**Swadhinata** (and **Swaraj**), meaning governance of the self."
    }
  },
  {
    "id": "hin3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions (Both Chapters)",
    "analogy_hi": "गोधूलि भाग-2 के पाठ 3 (*भारत से हम क्या सीखें*) और पाठ 4 (*नाखून क्यों बढ़ते हैं*) दोनों के सभी प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नोत्तर और सप्रसंग व्याख्या एक ही सुव्यवस्थित तालिका में प्रस्तुत हैं।",
    "analogy_en": "Complete textbook Q&As and contextual explanations for both prose lessons (*Bharat Se Hum Kya Seekhen* and *Nakhoon Kyon Badhte Hain*) consolidated below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 3 व 4 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Prose 3 & 4 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "मैक्स मूलर एवं आचार्य हजारी प्रसाद द्विवेदी के पाठों के सभी मुख्य प्रश्नोत्तर",
      "caption_en": "Board-ready answers to all textbook exercises from both lessons",
      "headers_hi": [
        "पाठ व क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "Lesson & No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "भारत-प्र. 1",
            "समस्त भूमंडल में सर्वविध संपदा और प्राकृतिक सौंदर्य से परिपूर्ण देश कौन है?",
            "मैक्स मूलर के अनुसार वह देश भारत है, जहाँ प्रकृति, दर्शन, साहित्य और जीवन-मूल्यों की अनंत निधि है।"
          ],
          "cells_en": [
            "India-Q1",
            "Which nation is richest in all-round wealth and beauty?",
            "According to Max Muller, India — unmatched in nature, philosophy, literature, and life wisdom."
          ]
        },
        {
          "cells_hi": [
            "भारत-प्र. 2",
            "लेखक की दृष्टि में सच्चे भारत के दर्शन कहाँ हो सकते हैं और क्यों?",
            "ग्रामीण भारत में, क्योंकि भारत की प्राचीन संस्कृति, सरलता, आतिथ्य और प्राकृतिक जीवन गाँवों में ही सुरक्षित है।"
          ],
          "cells_en": [
            "India-Q2",
            "Where can true India be seen and why?",
            "In rural India, where authentic traditions, simplicity, hospitality, and nature remain alive."
          ]
        },
        {
          "cells_hi": [
            "भारत-प्र. 3",
            "धर्मों की दृष्टि से भारत का क्या महत्व है?",
            "भारत वैदिक धर्म की भूमि, बौद्ध धर्म की जन्मस्थली, पारसियों की शरणस्थली तथा सभी धर्मों के सह-अस्तित्व की प्रयोगशाला है।"
          ],
          "cells_en": [
            "India-Q3",
            "What is India’s significance in religious history?",
            "Cradle of Vedic and Buddhist traditions, refuge for Parsis, and living center of religious harmony."
          ]
        },
        {
          "cells_hi": [
            "भारत-प्र. 4",
            "भारत किस तरह अतीत और सुदूर भविष्य को जोड़ता है?",
            "भारत का प्राचीन ज्ञान, संस्कृत व नीति-कथाएँ आज भी मानव-समस्याओं के समाधान देकर अतीत को भविष्य से जोड़ती हैं।"
          ],
          "cells_en": [
            "India-Q4",
            "How does India link the past with the distant future?",
            "Its timeless wisdom, Sanskrit heritage, and ethics continue solving modern and future human dilemmas."
          ]
        },
        {
          "cells_hi": [
            "नाखून-प्र. 1",
            "नाखून क्यों बढ़ते हैं — यह प्रश्न लेखक के आगे कैसे उपस्थित हुआ?",
            "लेखक की छोटी लड़की ने एक दिन अचानक पूछ लिया — \"आदमी के नाखून क्यों बढ़ते हैं?\" जिससे लेखक गहरे चिंतन में डूब गए।"
          ],
          "cells_en": [
            "Nails-Q1",
            "How did the question arise before the author?",
            "His little daughter suddenly asked why human nails grow, prompting deep philosophical reflection."
          ]
        },
        {
          "cells_hi": [
            "नाखून-प्र. 2",
            "मनुष्य बार-बार नाखून क्यों काटता है?",
            "क्योंकि नाखून उसकी प्राचीन पशुता के प्रतीक हैं; मनुष्य पशुता को त्यागकर अपनी मनुष्यता व आत्मसंयम को बनाए रखना चाहता है।"
          ],
          "cells_en": [
            "Nails-Q2",
            "Why do humans repeatedly cut their nails?",
            "Because nails symbolize ancient animality; trimming them affirms moral restraint and humanity."
          ]
        },
        {
          "cells_hi": [
            "नाखून-प्र. 3",
            "लेखक क्यों पूछता है कि मनुष्य किस ओर बढ़ रहा है — पशुता की ओर या मनुष्यता की ओर?",
            "क्योंकि एक ओर मनुष्य नाखून काटकर अहिंसा का संकेत देता है, तो दूसरी ओर एटम बम जैसे विनाशक अस्त्र बढ़ाकर पशुता की ओर जा रहा है।"
          ],
          "cells_en": [
            "Nails-Q3",
            "Why does the author ask if humanity moves toward animality or humanity?",
            "Because humans trim nails symbolically yet manufacture devastating weapons like atom bombs."
          ]
        },
        {
          "cells_hi": [
            "नाखून-प्र. 4",
            "मनुष्य की चरितार्थता किसमें है और सहजात वृत्ति किसे कहते हैं?",
            "चरितार्थता प्रेम, मैत्री, त्याग और लोकमंगल में है। अनजान स्मृतियों से उत्पन्न जन्मजात प्रवृत्ति (जैसे नाखून बढ़ना) सहजात वृत्ति कहलाती है।"
          ],
          "cells_en": [
            "Nails-Q4",
            "Where lies human fulfilment and what is Sahajat Vritti?",
            "Fulfilment lies in love, friendship, and sacrifice. Sahajat Vritti means unconscious inherited instincts."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"मनुष्य की चरितार्थता प्रेम में है, मैत्री में है, त्याग में है, अपने को सबके मंगल के लिए निःशेष भाव से दे देने में है।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के ललित निबंध **नाखून क्यों बढ़ते हैं** से ली गई हैं। इसके लेखक **आचार्य हजारी प्रसाद द्विवेदी** हैं।\n- **प्रसंग:** अस्त्र-शस्त्र की बढ़ती होड़ और मानव-हिंसा पर चिंता व्यक्त करते हुए लेखक सच्ची मनुष्यता का मार्ग बताते हैं।\n- **व्याख्या:** आचार्य द्विवेदी स्पष्ट करते हैं कि क्रोध, घृणा और अस्त्रों (जैसे एटम बम) के निर्माण से मनुष्य की सार्थकता सिद्ध नहीं होती — ये तो पशुता के अवशेष हैं। मनुष्य जीवन की वास्तविक सफलता और गौरव आपसी प्रेम, मैत्री, त्याग और संपूर्ण मानवता के कल्याण के लिए निःस्वार्थ समर्पण में निहित है।\n- **विशेष:** मानवतावादी चिंतन से परिपूर्ण तत्समप्रधान एवं प्रेरणादायी ललित गद्य-शैली।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Excerpt:** *\"Humanity’s true fulfilment lies in love, friendship, sacrifice, and selfless dedication to the welfare of all.\"*\n- **Reference:** From *Nakhoon Kyon Badhte Hain* (Godhuli Part-2) by Acharya Hazari Prasad Dwivedi.\n- **Explanation:** Rejecting the arms race and anger as relics of animality, Dwivedi affirms that human greatness resides solely in compassion, non-violence, and service to universal welfare.",
    "exam_tip_hi": "यदि **भारत से हम क्या सीखें** से 2M प्रश्न आए — *\"मैक्स मूलर ने किन विशेष क्षेत्रों में अभिरुचि रखने वालों के लिए भारत का प्रत्यक्ष ज्ञान आवश्यक बताया है?\"* — तो लिखें: **भूविज्ञान, वनस्पति-विज्ञान, जीव-जंतु, निर्वंशविद्या, पुरातत्व, भाषा-विज्ञान, नीति-कथाएँ और धर्म-दर्शन**।",
    "exam_tip_en": "List at least 5 fields Max Muller recommends studying in India: geology, botany, ethnology, archaeology, linguistics, fables, and philosophy.",
    "glossary_terms": [
      {
        "term_hi": "निःशेष भाव",
        "term_en": "Complete Selflessness",
        "pronunciation_hi": "निः-शेष भाव",
        "definition_hi": "बिना कुछ शेष रखे पूर्ण समर्पण और त्याग का भाव।",
        "definition_en": "Total, unreserved self-dedication for the common good."
      },
      {
        "term_hi": "अल्पज्ञ",
        "term_en": "Having Limited Knowledge",
        "pronunciation_hi": "अल्-प-ज्ञ",
        "definition_hi": "कम जानने वाला (\"अल्पज्ञ पिता बड़ा दयनीय जीव होता है\")।",
        "definition_en": "One with little knowledge (Dwivedi’s self-deprecating humor as a father)."
      }
    ],
    "quick_check": {
      "q_hi": "द्विवेदी जी ने किसे \"बड़ा दयनीय जीव\" कहकर विनोद किया है?",
      "q_en": "Whom does Dwivedi humorously call a \"pitiable creature\"?",
      "answer_hi": "**अल्पज्ञ पिता** को (जब बेटी के सवाल का उत्तर तुरंत न सूझा)।",
      "answer_en": "An **ignorant/little-knowing father** (*Alpagya Pita*)."
    }
  },
  {
    "id": "hin3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "इन दोनों पाठों से मिलाकर बिहार बोर्ड की वार्षिक परीक्षा में प्रतिवर्ष **8 से 10 अंक** के प्रश्न (OMR + 2M + 5M) आते हैं। 2018–2025 के सर्वाधिक दोहराए गए प्रश्न नीचे संकलित हैं।",
    "analogy_en": "Together these two chapters contribute **8 to 10 marks** every year in BSEB Matric Hindi. Review the exact 2018–2025 PYQs below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 3 व 4",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Prose 3 & 4",
      "caption_hi": "मैक्स मूलर एवं आचार्य हजारी प्रसाद द्विवेदी के पाठों के प्रामाणिक PYQs",
      "caption_en": "Authentic repeated BSEB OMR & Subjective PYQs",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "मैक्स मूलर को \"वेदांतियों का वेदांती\" किसने कहा?",
            "स्वामी विवेकानंद ने।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Who called Max Muller \"Vedantist of Vedantists\"?",
            "Swami Vivekananda."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "दारिस नामक सोने के सिक्कों से भरा घड़ा किसे और कितने सिक्के मिले थे?",
            "वारेन हेस्टिंग्स को वाराणसी के पास 172 दारिस सिक्के मिले थे।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Who found the pot of Daris gold coins and how many?",
            "Warren Hastings found 172 Daris gold coins near Varanasi."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (OMR)",
            "मेघदूत और हितोपदेश का जर्मन में अनुवाद किसने किया?",
            "मैक्स मूलर ने।"
          ],
          "cells_en": [
            "2020, 2023 (OMR)",
            "Who translated Meghaduta and Hitopadesha into German?",
            "Friedrich Max Muller."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (OMR)",
            "नाखून किसके प्रतीक हैं और \"नाखून क्यों बढ़ते हैं\" किस विधा की रचना है?",
            "पशुता के प्रतीक हैं | विधा: ललित निबंध (लेखक: आचार्य हजारी प्रसाद द्विवेदी)।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (OMR)",
            "What do nails symbolize and what is the genre of the chapter?",
            "Symbol of animality | Genre: Lalit Nibandh (Hazari Prasad Dwivedi)."
          ]
        },
        {
          "cells_hi": [
            "2020, 2022, 2025 (OMR)",
            "दधीचि की हड्डी से क्या बना था और सिक्थक का अर्थ क्या होता है?",
            "इंद्र का वज्र बना था | सिक्थक का अर्थ: मोम।"
          ],
          "cells_en": [
            "2020, 2022, 2025 (OMR)",
            "What was made from Sage Dadhichi’s bones and what is Sikthak?",
            "Indra’s Vajra (thunderbolt) | Sikthak means wax."
          ]
        },
        {
          "cells_hi": [
            "2018, 2022, 2024 (2M)",
            "लेखक की दृष्टि में सच्चे भारत के दर्शन कहाँ हो सकते हैं और क्यों?",
            "ग्रामीण भारत में, क्योंकि भारत का प्राचीन गौरव, सरलता और जीवंत संस्कृति गाँवों में ही बसी है।"
          ],
          "cells_en": [
            "2018, 2022, 2024 (2M)",
            "Where can true India be seen according to Max Muller?",
            "In rural India, where authentic culture, simplicity, and natural beauty thrive."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (5M)",
            "बढ़ते नाखूनों द्वारा प्रकृति मनुष्य को क्या याद दिलाती है? निबंध का संदेश लिखें।",
            "नाखून पशुता की स्मृति हैं; उन्हें काटकर संयम, अहिंसा व प्रेम अपनाना ही सच्ची मनुष्यता है।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (5M)",
            "What does nature remind humans through growing nails? Write the essay’s message.",
            "Nails recall brutal past; cutting them affirms self-restraint, Ahimsa, and compassion."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB उच्च-आवृत्ति 2-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2021, 2024 (2 अंक):** *बढ़ते नाखूनों द्वारा प्रकृति मनुष्य को क्या याद दिलाती है?*\n   - **मॉडल उत्तर:** आचार्य हजारी प्रसाद द्विवेदी के अनुसार बढ़ते हुए नाखून प्रकृति की ओर से मनुष्य को यह याद दिलाते हैं कि तुम भीतर से आज भी उसी प्राचीन **नखधर पशु** के वंशज हो जो लाखों वर्ष पहले नाखूनों को अस्त्र के रूप में इस्तेमाल करता था। उन्हें बार-बार काटकर मनुष्य अपनी **पशुता पर विजय** और **मनुष्यता के आदर्श** को सिद्ध करता है।\n2. **BSEB 2020, 2023 (2 अंक):** *मैक्स मूलर के अनुसार भारत में संस्कृत का क्या महत्व है?*\n   - **मॉडल उत्तर:** मैक्स मूलर के अनुसार संस्कृत भाषा की सबसे बड़ी विशेषता इसकी **अत्यंत प्राचीनता** है। इसके अध्ययन से ही ग्रीक, लैटिन और अन्य यूरोपीय भाषाओं की मूल एकता और मानव-सभ्यता के आरंभिक इतिहास को प्रामाणिक रूप से समझा जा सकता है।",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2021, 2024 (2M):** *What does nature remind humans through growing nails?*\n   - **Model Answer:** Growing nails remind humanity of its prehistoric animal past when nails served as weapons; trimming them affirms human victory over brute instinct.\n2. **BSEB 2020, 2023 (2M):** *Why is Sanskrit vital according to Max Muller?*\n   - **Model Answer:** Sanskrit’s antiquity reveals the common roots of Indo-European languages and early human civilization.",
    "exam_tip_hi": "OMR में ध्यान दें: **आलोक पर्व** (हजारी प्रसाद द्विवेदी — साहित्य अकादमी), **कठ और केन उपनिषद्** (मैक्स मूलर का जर्मन अनुवाद), और **सर विलियम जोन्स का भारत आगमन = 1783 ई.**।",
    "exam_tip_en": "Quick OMR locks: *Alok Parva* (Sahitya Akademi), *Katha & Kena Upanishads* (Max Muller’s German translation), **Sir William Jones arrived in 1783**.",
    "glossary_terms": [
      {
        "term_hi": "नखधर",
        "term_en": "Claw-bearing creature",
        "pronunciation_hi": "न-ख-धर",
        "definition_hi": "नाखून को हथियार के रूप में धारण करने वाला आदिम मनुष्य।",
        "definition_en": "Prehistoric claw-armed human."
      },
      {
        "term_hi": "प्रत्नमानव",
        "term_en": "Ancient Human",
        "pronunciation_hi": "प्रत्-न-मा-नव",
        "definition_hi": "प्राचीन काल का मानव (मैक्स मूलर के भाषण में प्रयुक्त पारिभाषिक शब्द)।",
        "definition_en": "Prehistoric or ancient human (term used in Max Muller’s speech)."
      }
    ],
    "quick_check": {
      "q_hi": "सर विलियम जोन्स ने किस वर्ष भारत की समुद्री यात्रा की थी?",
      "q_en": "In which year did Sir William Jones sail to India?",
      "answer_hi": "**1783 ई.** में।",
      "answer_en": "In **1783**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "मैक्स मूलर तथ्य",
      "fact_hi": "जन्म: 6 दिसंबर 1823 (डेसाऊ, जर्मनी); विवेकानंद ने कहा \"वेदांतियों का वेदांती\"; अनुवादक: डॉ. भवानी शंकर त्रिवेदी।",
      "fact_en": "Max Muller (b. 6 Dec 1823, Germany); \"Vedantist of Vedantists\"; Hindi: Dr. Bhawani Shankar Trivedi."
    },
    {
      "tag": "दारिस व विलियम जोन्स",
      "fact_hi": "वारेन हेस्टिंग्स को वाराणसी के पास 172 दारिस (सोने के सिक्के) मिले; विलियम जोन्स 1783 में भारत आए।",
      "fact_en": "Warren Hastings found 172 Daris gold coins near Varanasi; William Jones arrived in 1783."
    },
    {
      "tag": "हजारी प्रसाद द्विवेदी",
      "fact_hi": "जन्म: 1907 (बलिया), निधन: 1979; आलोक पर्व पर साहित्य अकादमी; विधा: ललित निबंध।",
      "fact_en": "H.P. Dwivedi (1907–1979, Ballia); Sahitya Akademi for Alok Parva; Lalit Nibandh."
    },
    {
      "tag": "नाखून-दर्शन सूत्र",
      "fact_hi": "नाखून बढ़ना = पशुता (सहजात वृत्ति); काटना = मनुष्यता (आत्मसंयम); सिक्थक = मोम; दधीचि की हड्डी = वज्र।",
      "fact_en": "Growing nails = animality; Cutting = humanity; Sikthak = wax; Dadhichi’s bones = Vajra."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "वारेन हेस्टिंग्स को मिले दारिस सिक्कों को चाँदी का या संख्या 170/182 लिख देना।",
      "mistake_en": "Writing silver instead of gold or misstating the count of Daris coins.",
      "fix_hi": "सटीक याद रखें: **172 दारिस**, और वे **सोने के प्राचीन सिक्के** थे।",
      "fix_en": "Exact fact: **172 Daris**, ancient **gold coins**."
    },
    {
      "mistake_hi": "गौड़ देश और दाक्षिणात्य लोगों की नाखून-पसंद को उल्टा लिख देना।",
      "mistake_en": "Swapping Gauda and Dakshinatya nail preferences.",
      "fix_hi": "**गौड़ देश** के लोग **बड़े-बड़े नाखून** और **दाक्षिणात्य** लोग **छोटे नाखून** पसंद करते थे।",
      "fix_en": "**Gauda** preferred **long nails**; **Dakshinatya** preferred **short nails**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ग्रामीण भारत में सच्चे भारत के दर्शन व 172 दारिस",
      "topic_en": "Real India in Villages & 172 Daris Coins",
      "years": [
        "2018",
        "2021",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "नाखून पशुता की निशानी, मनुष्यता की चरितार्थता व स्वाधीनता",
      "topic_en": "Nails as Animality, True Humanity & Swadhinata",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch3',
  3,
  'छात्र मैक्स मूलर की दृष्टि में भारतीय संस्कृति व संस्कृत के वैश्विक महत्व को समझेंगे तथा हजारी प्रसाद द्विवेदी के ललित निबंध द्वारा पशुता से मनुष्यता की यात्रा व स्वाधीनता का अर्थ स्पष्ट करेंगे।',
  'Students will appreciate India’s cultural and linguistic wealth through Max Muller and analyze human self-restraint versus animality through Acharya Dwivedi’s essay.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "मैक्स मूलर परिचय, ग्रामीण भारत, 172 दारिस व संस्कृत-महत्व",
    "phase_en": "Max Muller Intro, Rural India, 172 Daris & Sanskrit Glory",
    "teacher_action_hi": "ब्लैकबोर्ड पर जर्मनी से भारत तक मैक्स मूलर के भारत-प्रेम का मानचित्र बनाएँ। वारेन हेस्टिंग्स के 172 दारिस सिक्कों और संस्कृत \"अग्नि -> इग्निस\" के उदाहरण को रोचक कथा शैली में समझाएँ।",
    "teacher_action_en": "Map Max Muller’s Indological journey, narrate the 172 Daris coin tragedy, and illustrate Sanskrit-Latin kinship (Agni -> Ignis).",
    "student_check_hi": "पूछें: \"विवेकानंद ने मैक्स मूलर को क्या कहा?\" और \"सच्चे भारत के दर्शन कहाँ होते हैं?\"",
    "student_check_en": "Ask: What title did Vivekananda give Max Muller? Where does real India dwell?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "नाखून क्यों बढ़ते हैं — ललित निबंध वाचन व सांस्कृतिक संदर्भ",
    "phase_en": "Why Nails Grow — Expressive Reading & Cultural Context",
    "teacher_action_hi": "छोटी लड़की के प्रश्न से पाठ प्रारंभ करें। ब्लैकबोर्ड पर \"नाखून बढ़ना = पशुता\" और \"नाखून काटना = मनुष्यता\" का चार्ट बनाकर कामसूत्र (सिक्थक/अलक्तक), गौड़-दाक्षिणात्य और दधीचि के वज्र के प्रसंग समझाएँ।",
    "teacher_action_en": "Open with the daughter’s question; contrast growing vs. cutting nails on the board alongside Kamasutra, Gauda-Dakshinatya, and Sage Dadhichi.",
    "student_check_hi": "छात्रों से पूछें: \"सिक्थक का अर्थ क्या है?\" और \"गौड़ देश के लोग कैसे नाखून पसंद करते थे?\"",
    "student_check_en": "Check students on Sikthak (wax) and Gauda preference (long nails)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "स्वाधीनता बनाम इंडिपेंडेंस, कालिदास उक्ति व 2M/5M लेखन अभ्यास",
    "phase_en": "Swadhinata vs. Independence, Kalidasa & Board Writing Drill",
    "teacher_action_hi": "\"मनुष्य की चरितार्थता प्रेम में है...\" अवतरण की 4-कदम सप्रसंग व्याख्या लिखवाएँ और दोनों पाठों के 10 संभावित OMR प्रश्नों की त्वरित मौखिक प्रश्नोत्तरी कराएँ।",
    "teacher_action_en": "Guide 4-step explanation of Dwivedi’s fulfilment quote and run a 10-question rapid oral OMR quiz across both lessons.",
    "student_check_hi": "हर छात्र से \"स्वाधीनता\" शब्द का अर्थ और सहजात वृत्ति की परिभाषा कॉपी में लिखवाकर जाँचें।",
    "student_check_en": "Inspect every student’s written definition of Swadhinata and Sahajat Vritti."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 3 व 4 (मैक्स मूलर एवं द्विवेदी)",
    "heading_en": "Blackboard Master Box — Prose 3 & 4",
    "points_hi": [
      "भारत से हम क्या सीखें (भाषण): मैक्स मूलर (1823, जर्मनी) | अनुवादक: डॉ. भवानी शंकर त्रिवेदी | विवेकानंद: वेदांतियों का वेदांती",
      "प्रमुख तथ्य: सच्चा भारत = गाँव | वारेन हेस्टिंग्स = 172 दारिस (सोने के सिक्के) | सर विलियम जोन्स = 1783 | हर्कस = वनस्पति वैज्ञानिक",
      "नाखून क्यों बढ़ते हैं (ललित निबंध): हजारी प्रसाद द्विवेदी (1907, बलिया – 1979) | साहित्य अकादमी: आलोक पर्व",
      "मुख्य प्रतीक: नाखून बढ़ना = पशुता (सहजात वृत्ति) | काटना = मनुष्यता | सिक्थक = मोम | दधीचि की हड्डी = वज्र | स्वाधीनता = स्व के अधीन"
    ],
    "points_en": [
      "Bharat Se Hum Kya Seekhen (Speech): Max Muller (1823, Germany) | Hindi: Dr. Bhawani Shankar Trivedi",
      "Key Facts: True India = Villages | 172 Daris gold coins (Warren Hastings) | Sir William Jones (1783)",
      "Nakhoon Kyon Badhte Hain (Lalit Nibandh): H.P. Dwivedi (1907–1979, Ballia) | Alok Parva (Sahitya Akademi)",
      "Symbols: Growing = animality | Cutting = humanity | Sikthak = wax | Swadhinata = self-restraint"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "सच्ची मनुष्यता की पहचान — 5-मिनट समूह चिंतन",
    "title_en": "Marks of True Humanity — 5-Min Group Reflection",
    "materials_hi": "ब्लैकबोर्ड पर दो कॉलम: \"पशुता के लक्षण\" और \"मनुष्यता के लक्षण\"",
    "materials_en": "Chalkboard two-column chart: Animality vs. Humanity",
    "steps_hi": "छात्र बारी-बारी से दैनिक जीवन के उदाहरण (जैसे झगड़ा बनाम संवाद, ईर्ष्या बनाम सहयोग) सही कॉलम में रखवाएँ और उन्हें द्विवेदी जी के \"प्रेम, मैत्री और त्याग\" के सिद्धांत से जोड़ें।",
    "steps_en": "Students classify everyday habits under Animality vs. Humanity and link them to Dwivedi’s ideal of love, friendship, and self-restraint."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "मैक्स मूलर और हजारी प्रसाद द्विवेदी के 5-5 प्रमुख तथ्य तथा 6 शब्दार्थ (दारिस, हर्कस, प्रत्नमानव, सिक्थक, अलक्तक, सहजात वृत्ति) लिखें।",
    "task_en": "Write 5 facts each on both authors plus 6 key vocabulary meanings."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों से 2-2 लघु उत्तरीय प्रश्न (सच्चा भारत, 172 दारिस, नाखून क्यों काटते हैं, स्वाधीनता) हल करें।",
    "task_en": "Solve 4 short-answer board questions across both chapters."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"मनुष्य की चरितार्थता प्रेम में है...\" पंक्ति की 4-कदम सप्रसंग व्याख्या लिखें।",
    "task_en": "Write a complete 4-step contextual explanation of Dwivedi’s fulfilment quote."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि मैक्स मूलर स्वयं हिंदी में यह पाठ लिखकर भारत आए थे।",
    "misconception_en": "Students assume Max Muller wrote the essay directly in Hindi.",
    "correction_hi": "स्पष्ट करें कि मैक्स मूलर ने यह भाषण अंग्रेजी में दिया था और इसका हिंदी रूपांतरण **डॉ. भवानी शंकर त्रिवेदी** ने किया।",
    "correction_en": "Clarify that Max Muller delivered it in English and **Dr. Bhawani Shankar Trivedi** translated it into Hindi."
  },
  {
    "misconception_hi": "छात्र \"सहजात वृत्ति\" का अर्थ \"अच्छी आदत\" लिख देते हैं।",
    "misconception_en": "Students loosely define Sahajat Vritti as \"good habit\".",
    "correction_hi": "सटीक पाठ-आधारित अर्थ बताएँ: **अनजान स्मृतियों** से उत्पन्न स्वाभाविक जन्मजात प्रवृत्ति (जैसे नाखून, बाल या पलकों की क्रिया)।",
    "correction_en": "Give the exact textbook definition: unconscious inherited instincts (*Anjaan Smritiyan*)."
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
    '10000016-0003-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'मैक्स मूलर मास्टर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'मैक्स मूलर के जीवन, अनुवादक, 172 दारिस और विवेकानंद की उपाधि याद करें।',
    'Recall Max Muller’s bio, Hindi translator, 172 Daris coins, and Vivekananda’s tribute.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भारत से हम क्या सीखें — लेखक, जन्म, हिंदी अनुवादक, 172 दारिस और विवेकानंद की उपाधि बताएँ।",
  "front_en": "Bharat Se Hum Kya Seekhen — Author, birth, Hindi translator, 172 Daris, and Vivekananda’s title.",
  "back_hi": "लेखक: मैक्स मूलर (6 दिसंबर 1823, डेसाऊ, जर्मनी) · हिंदी अनुवादक: डॉ. भवानी शंकर त्रिवेदी · वारेन हेस्टिंग्स: 172 दारिस (सोने के सिक्के) · विवेकानंद: \"वेदांतियों का वेदांती\"।",
  "back_en": "Max Muller (6 Dec 1823, Germany) · Translator: Dr. Bhawani Shankar Trivedi · 172 Daris gold coins (Warren Hastings) · \"Vedantist of Vedantists\".",
  "pronunciation_hi": "मैक्स मू-लर · भ-वा-नी शं-कर त्रि-वे-दी · दा-रिस",
  "mnemonic_hi": "ट्रिक: 1823 जर्मनी → 172 दारिस (सोना) → 1783 विलियम जोन्स → वेदांतियों का वेदांती!",
  "mnemonic_en": "Tip: 1823 Germany -> 172 gold Daris -> 1783 William Jones -> Vedantist of Vedantists!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'नाखून क्यों बढ़ते हैं फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'आचार्य हजारी प्रसाद द्विवेदी के प्रमुख प्रतीक, रचनाएँ और शब्दार्थ याद करें।',
    'Recall Acharya Dwivedi’s biography, key symbols, and vocabulary.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "नाखून क्यों बढ़ते हैं — लेखक, विधा, साहित्य अकादमी कृति, सिक्थक का अर्थ और दधीचि की हड्डी से क्या बना?",
  "front_en": "Author, genre, Sahitya Akademi book, meaning of Sikthak, and weapon from Dadhichi’s bones.",
  "back_hi": "लेखक: हजारी प्रसाद द्विवेदी (1907 बलिया – 1979) · विधा: ललित निबंध · साहित्य अकादमी: आलोक पर्व · सिक्थक = मोम · दधीचि की हड्डी = इंद्र का वज्र।",
  "back_en": "Hazari Prasad Dwivedi (1907–1979) · Lalit Nibandh · Alok Parva · Sikthak = wax · Dadhichi’s bones = Indra’s Vajra.",
  "pronunciation_hi": "ह-जा-री प्र-साद द्वि-वे-दी · सिक्-थक · द-धी-चि",
  "mnemonic_hi": "ट्रिक: बढ़ना = पशुता, काटना = मनुष्यता, सिक्थक = मोम, आलोक पर्व = साहित्य अकादमी!",
  "mnemonic_en": "Tip: Growing = animality, Cutting = humanity, Sikthak = wax, Alok Parva = Award!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'पारिभाषिक शब्द मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A के महत्वपूर्ण शब्दों को स्तंभ B के सही अर्थ से मिलाएँ:',
    'Match each key term in Column A with its exact meaning in Column B:',
    NULL, NULL,
    'मैक्स मूलर और हजारी प्रसाद द्विवेदी दोनों पाठों की शब्दावली पहचानें।', 'Match terms from both Max Muller’s speech and Dwivedi’s essay.',
    'दारिस = सोने का प्राचीन सिक्का, हर्कस = वनस्पति वैज्ञानिक, सिक्थक = मोम, सहजात वृत्ति = अनजान स्मृतियाँ।', 'Every vocabulary pair matches the official Godhuli Part-2 glossary.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही शब्दार्थ जोड़े मिलाएँ",
  "instruction_en": "Match each textbook term to its meaning",
  "pairs": [
    {
      "id": "h3-m1",
      "left_hi": "दारिस",
      "left_en": "Daris",
      "right_hi": "सोने का प्राचीन सिक्का",
      "right_en": "Ancient gold coin"
    },
    {
      "id": "h3-m2",
      "left_hi": "हर्कस",
      "left_en": "Hooker (Harkas)",
      "right_hi": "वनस्पति वैज्ञानिक",
      "right_en": "Botanist"
    },
    {
      "id": "h3-m3",
      "left_hi": "सिक्थक",
      "left_en": "Sikthak",
      "right_hi": "मोम (नाखून चमकाने हेतु)",
      "right_en": "Wax (for polishing nails)"
    },
    {
      "id": "h3-m4",
      "left_hi": "सहजात वृत्ति",
      "left_en": "Sahajat Vritti",
      "right_hi": "अनजान स्मृतियाँ / जन्मजात प्रवृत्ति",
      "right_en": "Unconscious inherited instincts"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'मैक्स मूलर का ग्रामीण भारत संबंधी मुख्य वाक्य सही क्रम में सजाएँ:',
    'Arrange Max Muller’s core statement about rural India:',
    NULL, NULL,
    '"सच्चे भारत के" से प्रारंभ कर "हो सकते हैं" पर समाप्त करें।', 'Begin with "सच्चे भारत के" and finish with "हो सकते हैं".',
    'सही वाक्य: "सच्चे भारत के दर्शन ग्रामीण भारत में ही हो सकते हैं"।', 'Correct sentence: "सच्चे भारत के दर्शन ग्रामीण भारत में ही हो सकते हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मैक्स मूलर के ग्रामीण भारत का सिद्धांत वाक्य बनाएँ",
  "prompt_en": "Build Max Muller’s statement on real India",
  "grammar_formula": "संज्ञा-पदबंध (सच्चे भारत के दर्शन) + अधिकरण (ग्रामीण भारत में ही) + क्रिया",
  "tokens": [
    "सच्चे",
    "भारत",
    "के",
    "दर्शन",
    "ग्रामीण",
    "भारत",
    "में",
    "ही",
    "हो",
    "सकते",
    "हैं"
  ],
  "distractors": [
    "कलकत्ता",
    "लंदन"
  ],
  "correct_sentence": "सच्चे भारत के दर्शन ग्रामीण भारत में ही हो सकते हैं",
  "pronunciation_hi": "सच्-चे भा-रत के दर्-शन ग्रा-मीण भा-रत में ही हो सक-ते हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'आचार्य हजारी प्रसाद द्विवेदी के निबंध का केंद्रीय सूत्र-वाक्य सही क्रम में जोड़ें:',
    'Assemble Acharya Dwivedi’s core thesis sentence on nails and humanity:',
    NULL, NULL,
    '"नाखूनों का बढ़ना" से आरंभ कर "मनुष्यता की निशानी है" पर समाप्त करें।', 'Start with "नाखूनों का बढ़ना" and finish with "मनुष्यता की निशानी है".',
    'सही क्रम: "नाखूनों का बढ़ना पशुता की और उन्हें काटना मनुष्यता की निशानी है"।', 'Exact sentence: "नाखूनों का बढ़ना पशुता की और उन्हें काटना मनुष्यता की निशानी है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पशुता और मनुष्यता का अंतर बताने वाला सूत्र-वाक्य बनाएँ",
  "prompt_en": "Build the thesis contrasting animality and humanity",
  "grammar_formula": "उपवाक्य 1 (नाखूनों का बढ़ना पशुता की) + समुच्चयबोधक (और) + उपवाक्य 2 (उन्हें काटना मनुष्यता की निशानी है)",
  "tokens": [
    "नाखूनों",
    "का",
    "बढ़ना",
    "पशुता",
    "की",
    "और",
    "उन्हें",
    "काटना",
    "मनुष्यता",
    "की",
    "निशानी",
    "है"
  ],
  "distractors": [
    "अस्त्रों",
    "हिंसा"
  ],
  "correct_sentence": "नाखूनों का बढ़ना पशुता की और उन्हें काटना मनुष्यता की निशानी है",
  "pronunciation_hi": "ना-खू-नों का बढ़-ना प-शु-ता की औ-र उ-न्हें काट-ना म-नु-ष्य-ता की नि-शा-नी है"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'BSEB 2-अंकीय प्रश्न "स्वाधीनता शब्द की सार्थकता लेखक क्या बताता है?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the 2/2 marks BSEB answer for "How does Dwivedi explain the significance of the word Swadhinata?"',
    NULL, NULL,
    '"स्व के अधीन रहना" (आत्मसंयम) और "इंडिपेंडेंस (अनधीनता)" से अंतर खोजें।', 'Look for self-restraint ("governed by the self") contrasted with unrestrained Independence.',
    'भारतवासियों ने अंग्रेजी "इंडिपेंडेंस" के लिए "अनधीनता" के बजाय "स्वाधीनता" (स्व के अधीन रहना — आत्मसंयम) शब्द चुना, जो भारतीय संस्कृति के नैतिक बंधन का प्रमाण है।', 'Choosing Swadhinata (self-governance/restraint) over mere unrestrained absence of control reflects Indian moral ethos.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: स्वाधीनता शब्द की सार्थकता (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Meaning of Swadhinata (2 Marks)",
  "prompt_hi": "आचार्य हजारी प्रसाद द्विवेदी के निबंध के अनुसार सर्वोत्तम 2-अंकीय उत्तर कौन-सा है?",
  "prompt_en": "Which response earns full 2/2 marks per Dwivedi’s essay?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "स्वाधीनता का अर्थ है बिना किसी नियम या नैतिक बंधन के अपनी मनमर्जी से कार्य करना।",
      "label_en": "Swadhinata means acting wilfully without any rules or moral restraint."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "स्वाधीनता केवल एक विदेशी अंग्रेजी शब्द है जिसे मैक्स मूलर ने जर्मनी से भारत भेजा था।",
      "label_en": "Swadhinata is a foreign word sent from Germany by Max Muller."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "स्वाधीनता का अर्थ है \"स्व के अधीन रहना\" अर्थात् आत्मसंयम। भारत ने अनधीनता के बजाय स्वाधीनता चुनकर नैतिक आत्मबंधन को महत्व दिया।",
      "label_en": "Swadhinata means mastery over oneself (self-restraint). By choosing it over mere Anadhinata, India honoured moral discipline."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "स्वाधीनता का संबंध केवल बड़े-बड़े नाखून रखने की प्राचीन प्रथा से है।",
      "label_en": "Swadhinata relates solely to the ancient fashion of growing long nails."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'वेदांतियों का वेदांती', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'स्वामी विवेकानंद ने मैक्स मूलर को क्या कहा था?',
    'What title did Swami Vivekananda bestow upon Max Muller?',
    $json$[{"key":"A","text_hi":"वेदांतियों का वेदांती","text_en":"Vedantist of Vedantists"},{"key":"B","text_hi":"भारत का प्रथम दार्शनिक","text_en":"First Philosopher of India"},{"key":"C","text_hi":"जर्मनी का महाकवि","text_en":"Great Poet of Germany"},{"key":"D","text_hi":"आधुनिक मनु","text_en":"Modern Manu"}]$json$::jsonb, 'A',
    'वेदांत दर्शन के प्रति मैक्स मूलर के गहन प्रेम से जुड़ी उपाधि।', 'A tribute honoring Max Muller’s deep mastery of Vedanta.',
    'स्वामी विवेकानंद ने मैक्स मूलर को "वेदांतियों का वेदांती" कहा था।', 'Swami Vivekananda hailed Max Muller as the "Vedantist of Vedantists".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', '172 दारिस सिक्के', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'वारेन हेस्टिंग्स को वाराणसी के पास किस धातु के 172 दारिस सिक्कों से भरा घड़ा मिला था?',
    'Of which metal were the 172 Daris coins found by Warren Hastings near Varanasi?',
    $json$[{"key":"A","text_hi":"चाँदी","text_en":"Silver"},{"key":"B","text_hi":"ताँबा","text_en":"Copper"},{"key":"C","text_hi":"काँसा","text_en":"Bronze"},{"key":"D","text_hi":"सोना","text_en":"Gold"}]$json$::jsonb, 'D',
    'ये कीमती पीली धातु के प्राचीन सिक्के थे जिन्हें ईस्ट इंडिया कंपनी ने गला दिया।', 'Precious yellow metal coins tragically melted down in London.',
    'वारेन हेस्टिंग्स को वाराणसी के पास सोने के 172 दारिस सिक्कों से भरा घड़ा मिला था।', 'Daris were ancient gold coins; 172 were discovered near Varanasi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'हिंदी अनुवादक', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"भारत से हम क्या सीखें" भाषण का अंग्रेजी से हिंदी रूपांतरण किसने किया?',
    'Who translated "Bharat Se Hum Kya Seekhen" from English into Hindi?',
    $json$[{"key":"A","text_hi":"ललई सिंह यादव","text_en":"Lalai Singh Yadav"},{"key":"B","text_hi":"डॉ. भवानी शंकर त्रिवेदी","text_en":"Dr. Bhawani Shankar Trivedi"},{"key":"C","text_hi":"रामविलास शर्मा","text_en":"Ramvilas Sharma"},{"key":"D","text_hi":"गुणाकर मुले","text_en":"Gunakar Muley"}]$json$::jsonb, 'B',
    'पाठ 3 के परिचय में दर्ज अनुवादक का नाम याद करें।', 'Recall the translator credited in Chapter 3 of Godhuli Part-2.',
    'मैक्स मूलर के मूल अंग्रेजी भाषण का हिंदी रूपांतरण डॉ. भवानी शंकर त्रिवेदी ने किया है।', 'Dr. Bhawani Shankar Trivedi translated Max Muller’s speech into Hindi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'नाखून का प्रतीक', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'आचार्य हजारी प्रसाद द्विवेदी के अनुसार मनुष्य के बढ़ते हुए नाखून किसके प्रतीक हैं?',
    'According to Acharya Hazari Prasad Dwivedi, what do growing human nails symbolize?',
    $json$[{"key":"A","text_hi":"वैज्ञानिक उन्नति के","text_en":"Scientific progress"},{"key":"B","text_hi":"सौंदर्य-बोध के","text_en":"Aesthetic beauty"},{"key":"C","text_hi":"प्राचीन पशुता के","text_en":"Ancient animality / brutality"},{"key":"D","text_hi":"आर्थिक समृद्धि के","text_en":"Economic prosperity"}]$json$::jsonb, 'C',
    'लाखों वर्ष पहले वनमानुष अवस्था में ये अस्त्र का काम करते थे।', 'Millions of years ago they served as primitive survival weapons.',
    'बढ़ते हुए नाखून मनुष्य की प्राचीन पशुता (हिंसक वृत्ति) के प्रतीक हैं और उन्हें काटना मनुष्यता की निशानी है।', 'Growing nails symbolize ancient animality; cutting them signifies human restraint.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'दधीचि की हड्डी', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    '"नाखून क्यों बढ़ते हैं" पाठ के अनुसार महर्षि दधीचि की हड्डी से क्या बना था?',
    'According to the essay, what weapon was forged from Sage Dadhichi’s bones?',
    $json$[{"key":"A","text_hi":"तलवार","text_en":"Sword"},{"key":"B","text_hi":"त्रिशूल","text_en":"Trident"},{"key":"C","text_hi":"धनुष-बाण","text_en":"Bow and arrow"},{"key":"D","text_hi":"इंद्र का वज्र","text_en":"Indra’s Vajra (thunderbolt)"}]$json$::jsonb, 'D',
    'देवराज इंद्र का सबसे शक्तिशाली अस्त्र जो हड्डियों से निर्मित माना गया है।', 'The thunderbolt weapon of Lord Indra.',
    'निबंध में हड्डियों के हथियार के संदर्भ में उल्लेख है कि महर्षि दधीचि की हड्डी से इंद्र का वज्र बना था।', 'Indra’s Vajra was forged from Sage Dadhichi’s bones.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'सिक्थक शब्दार्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2021',
    'कामसूत्र के प्रसंग में प्रयुक्त शब्द "सिक्थक" का सही अर्थ क्या है?',
    'What is the exact meaning of the word "Sikthak" mentioned in the Kamasutra context?',
    $json$[{"key":"A","text_hi":"मोम","text_en":"Wax"},{"key":"B","text_hi":"साबुन","text_en":"Soap"},{"key":"C","text_hi":"चंदन","text_en":"Sandalwood"},{"key":"D","text_hi":"दर्पण","text_en":"Mirror"}]$json$::jsonb, 'A',
    'प्राचीन नागरिक नाखूनों को चिकना बनाने के लिए इसका और आलता (अलक्तक) का उपयोग करते थे।', 'Used alongside Alaktak (red dye) to polish nails smoothly.',
    '"सिक्थक" का अर्थ मोम और "अलक्तक" का अर्थ आलता (महावर) होता है।', 'Sikthak means wax and Alaktak means red lac dye.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'हर्कस व वनस्पति विज्ञान', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'मैक्स मूलर के भाषण में उल्लिखित "हर्कस" क्या थे?',
    'Who was "Hooker (Harkas)" mentioned in Max Muller’s speech?',
    $json$[{"key":"A","text_hi":"भूगर्भशास्त्री","text_en":"Geologist"},{"key":"B","text_hi":"ज्योतिषाचार्य","text_en":"Astrologer"},{"key":"C","text_hi":"वनस्पति वैज्ञानिक","text_en":"Botanist"},{"key":"D","text_hi":"इतिहासकार","text_en":"Historian"}]$json$::jsonb, 'C',
    'वे पेड़-पौधों और भारत की वनस्पति संपदा के महान वैज्ञानिक थे।', 'A renowned scientist of plants and flora.',
    'मैक्स मूलर के पाठ में "हर्कस" (सर जोसेफ हुकर) का उल्लेख महान वनस्पति वैज्ञानिक के रूप में हुआ है।', 'Harkas (Hooker) is cited as a celebrated botanist.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'कालिदास की उक्ति', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"सब पुराने अच्छे नहीं होते और सब नए खराब नहीं होते" — यह प्रसिद्ध कथन किसका है?',
    '"Not all that is old is good, nor is all that is new bad" — whose famous saying is this?',
    $json$[{"key":"A","text_hi":"वात्स्यायन का","text_en":"Vatsyayana’s"},{"key":"B","text_hi":"महाकवि कालिदास का","text_en":"Great poet Kalidasa’s"},{"key":"C","text_hi":"तुलसीदास का","text_en":"Tulsidas’s"},{"key":"D","text_hi":"कबीरदास का","text_en":"Kabirdas’s"}]$json$::jsonb, 'B',
    'संस्कृत के महान नाटककार जिन्होंने "मालविकाग्निमित्रम्" और "अभिज्ञानशाकुंतलम्" लिखा।', 'The supreme Sanskrit dramatist who wrote Malavikagnimitram.',
    'आचार्य द्विवेदी ने महाकवि कालिदास की प्रसिद्ध उक्ति "पुराणमित्येव न साधु सर्वम्..." उद्धृत की है।', 'Dwivedi quotes Kalidasa’s timeless maxim from Malavikagnimitram.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'Exam Pool: विलियम जोन्स आगमन', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'सर विलियम जोन्स ने किस वर्ष भारत की यात्रा की थी?',
    'In which year did Sir William Jones travel to India?',
    $json$[{"key":"A","text_hi":"1757 ई.","text_en":"1757"},{"key":"B","text_hi":"1783 ई.","text_en":"1783"},{"key":"C","text_hi":"1823 ई.","text_en":"1823"},{"key":"D","text_hi":"1857 ई.","text_en":"1857"}]$json$::jsonb, 'B',
    'अठारहवीं सदी के उत्तरार्ध में जब उन्होंने बंगाल की खाड़ी से भारत को निहारा।', 'Late 18th century when he sailed into Calcutta and studied Sanskrit.',
    'सर विलियम जोन्स 1783 ई. में समुद्री यात्रा कर भारत आए थे।', 'Sir William Jones sailed to India in 1783.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'Exam Pool: आलोक पर्व पुरस्कार', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'आचार्य हजारी प्रसाद द्विवेदी को उनकी किस कृति पर साहित्य अकादमी पुरस्कार प्राप्त हुआ था?',
    'For which literary work did Acharya Hazari Prasad Dwivedi win the Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"अशोक के फूल","text_en":"Ashok ke Phool"},{"key":"B","text_hi":"कुटज","text_en":"Kutaj"},{"key":"C","text_hi":"आलोक पर्व","text_en":"Alok Parva"},{"key":"D","text_hi":"कल्पलता","text_en":"Kalpalata"}]$json$::jsonb, 'C',
    'प्रकाश और उत्सव के अर्थ वाला निबंध-संग्रह।', 'An essay collection whose title means "Festival of Light".',
    'आचार्य हजारी प्रसाद द्विवेदी को "आलोक पर्व" पर साहित्य अकादमी पुरस्कार मिला था।', 'Dwivedi won the Sahitya Akademi Award for Alok Parva.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'Exam Pool: गौड़ देश की परंपरा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'दो हजार वर्ष पहले "गौड़ देश" के लोग कैसे नाखून रखना पसंद करते थे?',
    'What style of nails did the people of Gauda Desh prefer two thousand years ago?',
    $json$[{"key":"A","text_hi":"बड़े-बड़े नाखून","text_en":"Long nails"},{"key":"B","text_hi":"छोटे-छोटे नाखून","text_en":"Short nails"},{"key":"C","text_hi":"त्रिकोणीय कटे नाखून","text_en":"Triangular trimmed nails"},{"key":"D","text_hi":"बिल्कुल नख-विहीन","text_en":"No nails at all"}]$json$::jsonb, 'A',
    'दाक्षिणात्य लोग छोटे नाखून पसंद करते थे, जबकि गौड़ देश के लोग इसके विपरीत।', 'Opposite of the Southern (Dakshinatya) preference for short nails.',
    'पाठ के अनुसार गौड़ देश के लोग बड़े-बड़े नाखून और दाक्षिणात्य लोग छोटे नाखून पसंद करते थे।', 'Gauda Desh favoured long nails, whereas Dakshinatya people favoured short ones.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'Exam Pool: जर्मन अनुवाद कृतियाँ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'मैक्स मूलर ने किन दो प्रमुख उपनिषदों का जर्मन भाषा में अनुवाद किया था?',
    'Which two principal Upanishads did Max Muller translate into German?',
    $json$[{"key":"A","text_hi":"ईश और मुण्डक","text_en":"Isha and Mundaka"},{"key":"B","text_hi":"प्रश्न और माण्डूक्य","text_en":"Prashna and Mandukya"},{"key":"C","text_hi":"तैत्तिरीय और ऐतरेय","text_en":"Taittiriya and Aitareya"},{"key":"D","text_hi":"कठ और केन","text_en":"Katha and Kena"}]$json$::jsonb, 'D',
    'दोनों उपनिषदों के नाम "क" अक्षर से प्रारंभ होते हैं।', 'Both Upanishad names start with the letter "K".',
    'मैक्स मूलर ने हितोपदेश व मेघदूत के साथ-साथ "कठ" और "केन" उपनिषदों का जर्मन अनुवाद किया।', 'Max Muller translated the Katha and Kena Upanishads into German.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'मनुष्य बार-बार नाखून क्यों काटता है? आचार्य हजारी प्रसाद द्विवेदी के निबंध के आधार पर स्पष्ट कीजिए।',
    'Why do humans repeatedly cut their nails? Explain based on Acharya Dwivedi’s essay.',
    NULL, NULL,
    'नाखूनों को पशुता का प्रतीक और उन्हें काटने को मनुष्यता व आत्मसंयम का प्रतीक बताएँ।', 'Contrast growing nails (animality) with trimming them (moral restraint and humanity).',
    NULL, NULL,
    'आचार्य हजारी प्रसाद द्विवेदी के अनुसार:
1. **नाखून पशुता की निशानी हैं:** लाखों वर्ष पहले जब मनुष्य वनमानुष था, तब नाखून उसके जीवन-रक्षा के हिंसक अस्त्र थे। वे आज भी अनजान सहजात वृत्ति से बढ़कर हमें आदिम पशुता की याद दिलाते हैं।
2. **काटना मनुष्यता का प्रतीक है:** आज मनुष्य सभ्य, संयमी और अहिंसक बनना चाहता है। वह बार-बार नाखून काटकर यह सिद्ध करता है कि वह पशुता के अतीत को छोड़कर **प्रेम, त्याग और आत्मबंधन (मनुष्यता)** के पथ पर बढ़ना चाहता है।', 'According to Acharya Hazari Prasad Dwivedi:
1. **Nails symbolize ancient animality:** Millions of years ago they served as primitive weapons; their automatic growth reminds humans of their brutal past.
2. **Cutting affirms humanity:** By repeatedly trimming nails, civilized humans reject brute instinct and embrace **self-restraint, compassion, and non-violence**.',
    $json$[{"cue_hi":"बढ़ना = आदिम पशुता व अस्त्र-वृत्ति की स्मृति","cue_en":"Growth = reminder of prehistoric animal instinct"},{"cue_hi":"काटना = पशुता का त्याग व मनुष्यता/आत्मसंयम की घोषणा","cue_en":"Cutting = rejecting brutality for moral restraint"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"नाखूनों को आदिम पशुता व पुराने अस्त्र के रूप में स्पष्ट करना","criterion_en":"Identifying nails as symbols of ancient animality and weapons"},{"step_no":2,"marks":1,"criterion_hi":"नाखून काटने को मनुष्यता, संयम और अहिंसा के प्रतीक रूप में बताना","criterion_en":"Explaining nail-cutting as affirmation of humanity and restraint"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0003-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch3', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'मैक्स मूलर ने "भारत से हम क्या सीखें" भाषण में भारत की किन-किन विशेषताओं और योगदानों का गौरवगान किया है? विस्तार से लिखिए।',
    'What distinctive strengths and global contributions of India does Max Muller celebrate in "Bharat Se Hum Kya Seekhen"? Elaborate.',
    NULL, NULL,
    'प्राकृतिक व ग्रामीण भारत, ऐतिहासिक व पुरातात्विक निधि (172 दारिस), संस्कृत व भाषा-विज्ञान, तथा धर्म-दर्शन व नीति-कथाएँ — चार बिंदुओं में लिखें।', 'Organize under 4 headings: Natural & Rural India, Historical Heritage (172 Daris), Sanskrit & Linguistics, and Philosophy/Fables.',
    NULL, NULL,
    'विख्यात जर्मन भारतविद् **मैक्स मूलर** ने नए आई.सी.एस. अधिकारियों को संबोधित अपने भाषण *भारत से हम क्या सीखें* में भारत को विश्व-सभ्यता का अनमोल भंडार बताया है:
1. **सर्वविध संपदा और सच्चा ग्रामीण भारत:** मैक्स मूलर कहते हैं कि प्राकृतिक सौंदर्य, वनस्पति, खनिज और मानवीय सरलता से परिपूर्ण सच्चे भारत के दर्शन बंबई-कलकत्ता के शहरों में नहीं, बल्कि **ग्रामीण भारत** में होते हैं।
2. **ऐतिहासिक एवं पुरातात्विक समृद्धि:** भारत प्राचीन सिक्कों, शिलालेखों और इतिहास का महासागर है। वाराणसी के पास वारेन हेस्टिंग्स को मिले **172 दारिस (सोने के सिक्के)** भारत के समृद्ध अतीत के साक्षी थे जिन्हें अज्ञानता में गला दिया गया।
3. **संस्कृत भाषा का विश्व-योगदान:** संस्कृत की प्राचीनता और वैज्ञानिक व्याकरण ने **सर विलियम जोन्स (1783)** और यूरोप को भाषा-विज्ञान की नई दृष्टि दी। संस्कृत के *अग्नि* जैसे मूल शब्द ग्रीक व लैटिन (*इग्निस*) से भारत की प्राचीन एकता सिद्ध करते हैं।
4. **धर्म, दर्शन और नीति-कथाएँ:** भारत वैदिक और बौद्ध धर्म की जन्मभूमि, पारसियों की शरणस्थली तथा वेदांत व पंचतंत्र की नीति-कथाओं का उद्गम है। इस प्रकार भारत अतीत के ज्ञान से संपूर्ण विश्व के सुदूर भविष्य को आलोकित करता है।', 'In his landmark speech *Bharat Se Hum Kya Seekhen*, German Indologist **Max Muller** extols India as humanity’s richest civilizational heritage:
1. **Natural Wealth & Rural India:** Unmatched in landscapes, flora, and living culture, authentic India shines brightest in its **villages**, not colonial ports.
2. **Archaeological & Historical Treasury:** India abounds in ancient records and numismatics — illustrated by the **172 Daris gold coins** discovered near Varanasi by Warren Hastings.
3. **Primacy of Sanskrit:** Sanskrit’s antiquity illuminated Indo-European linguistics (championed by **Sir William Jones in 1783**), linking Sanskrit *Agni* with Latin *Ignis*.
4. **Religion, Philosophy & Fables:** As birthplace of Vedic and Buddhist thought, refuge for Parsis, and source of Vedanta and global fables, India bridges ancient wisdom with humanity’s future.',
    $json$[{"cue_hi":"सच्चा भारत = प्राकृतिक सौंदर्य व ग्रामीण भारत","cue_en":"True India = natural wealth & villages"},{"cue_hi":"पुरातत्व उदाहरण = वारेन हेस्टिंग्स के 172 दारिस सोने के सिक्के","cue_en":"Archaeology = 172 Daris gold coins"},{"cue_hi":"संस्कृत = प्राचीनतम कड़ी (विलियम जोन्स 1783, अग्नि -> इग्निस)","cue_en":"Sanskrit = Indo-European key (William Jones 1783)"},{"cue_hi":"धर्म-दर्शन = वैदिक, बौद्ध, वेदांत व नीति-कथाएँ (अतीत से भविष्य का सेतु)","cue_en":"Philosophy & fables bridging past and future"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"सर्वविध संपदा व सच्चे ग्रामीण भारत का सटीक वर्णन","criterion_en":"Highlighting India’s all-round wealth and rural essence"},{"step_no":2,"marks":1,"criterion_hi":"पुरातत्व व 172 दारिस सिक्कों के ऐतिहासिक प्रसंग का उल्लेख","criterion_en":"Citing archaeological wealth and the 172 Daris gold coins"},{"step_no":3,"marks":1.5,"criterion_hi":"संस्कृत भाषा की प्राचीनता व विश्व भाषा-विज्ञान में योगदान","criterion_en":"Explaining Sanskrit’s antiquity and linguistic importance"},{"step_no":4,"marks":1,"criterion_hi":"धर्म-दर्शन, नीति-कथाओं व निष्कर्ष का समावेश","criterion_en":"Concluding with religion, philosophy, and bridging past to future"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-10-MIL-HI-CH4 — Nagari Lipi (Gunakar Muley) & Bahadur (Amarkant)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: नागरी लिपि (गुणाकर मुले) + बहादुर (अमरकांत)",
  "title_en": "30-Second Mindmap: Nagari Lipi & Bahadur",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin4-root",
    "label_hi": "नागरी लिपि एवं बहादुर",
    "label_en": "Devanagari Heritage & Bahadur’s Dignity",
    "subtitle_hi": "गोधूलि-2, गद्य 5–6 · गुणाकर मुले एवं अमरकांत",
    "subtitle_en": "Godhuli-2, Prose 5–6 · Gunakar Muley & Amarkant"
  },
  "branches": [
    {
      "id": "hin4-b1",
      "label_hi": "1. गुणाकर मुले व नागरी विस्तार",
      "label_en": "1. Gunakar Muley & Nagari Spread",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin4-b1a",
          "label_hi": "जन्म: 1935 (अमरावती, महाराष्ट्र) | पुस्तक: \"भारतीय लिपियों की कहानी\"",
          "label_en": "Born: 1935 (Amravati, MH) | Source: Bharatiya Lipiyon Ki Kahani"
        },
        {
          "id": "hin4-b1b",
          "label_hi": "8वीं-9वीं सदी से संपूर्ण देश में; दक्षिण भारत में नाम \"नंदिनागरी\"",
          "label_en": "Pan-Indian from 8th–9th c. CE; called \"Nandinagari\" in South India"
        }
      ]
    },
    {
      "id": "hin4-b2",
      "label_hi": "2. अभिलेख, सिक्के व नामकरण",
      "label_en": "2. Inscriptions, Coins & Naming",
      "color": "#B45309",
      "children": [
        {
          "id": "hin4-b2a",
          "label_hi": "बेतमा दानपत्र (1020 ई., इंदौर) | मिहिरभोज की ग्वालियर प्रशस्ति | सरहपाद (दोहाकोश)",
          "label_en": "Betma plate (1020 CE) | Mihirbhoja Gwalior Prasasti | Sarahapada"
        },
        {
          "id": "hin4-b2b",
          "label_hi": "अकबर का राम-सीया सिक्का | चंद्रगुप्त द्वितीय (पटना = देवनगर) व काशी मत",
          "label_en": "Akbar’s Ram-Siya coin | Devnagar links to Patna (Vikramaditya) & Kashi"
        }
      ]
    },
    {
      "id": "hin4-b3",
      "label_hi": "3. अमरकांत व बहादुर का आगमन",
      "label_en": "3. Amarkant & Bahadur’s Arrival",
      "color": "#047857",
      "children": [
        {
          "id": "hin4-b3a",
          "label_hi": "अमरकांत (1925, बलिया – 2014) | \"इन हथियारों से\" पर साहित्य अकादमी",
          "label_en": "Amarkant (1925, Ballia – 2014) | Sahitya Akademi Awardee"
        },
        {
          "id": "hin4-b3b",
          "label_hi": "दिल बहादुर (12–13 वर्ष, नेपाल-बिहार सीमा): माँ की मार खाकर 2 रुपये लेकर भागा",
          "label_en": "Dil Bahadur (12–13 yrs, Nepal-Bihar border): fled with Rs. 2 after mother’s beating"
        }
      ]
    },
    {
      "id": "hin4-b4",
      "label_hi": "4. शोषण, 11 रुपये व स्वाभिमानी पलायन",
      "label_en": "4. Abuse, Rs. 11 Blame & Dignified Exit",
      "color": "#B91C1C",
      "children": [
        {
          "id": "hin4-b4a",
          "label_hi": "निर्मला ने \"दिल\" शब्द उड़ाया; किशोर की मारपीट; रिश्तेदार द्वारा 11 रुपये की झूठी चोरी",
          "label_en": "Nirmala dropped \"Dil\"; Kishore abused him; relative framed him for Rs. 11"
        },
        {
          "id": "hin4-b4b",
          "label_hi": "सिलबट्टा टूटने के बाद बिना सामान लिए चुपचाप घर छोड़ा — परिवार को गहरा पश्चाताप",
          "label_en": "Left silently leaving all belongings behind — plunging the family into guilt"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin4-sec1",
    "order": 1,
    "heading_hi": "1. गुणाकर मुले एवं अमरकांत का जीवन-परिचय तथा नागरी लिपि का कालक्रम",
    "heading_en": "1. Biographies of Gunakar Muley & Amarkant + Historical Timeline of Nagari Script",
    "analogy_hi": "आज आप जिस हिंदी अक्षर **क, ख, ग** को अपनी कॉपी में लिख रहे हैं, क्या आप जानते हैं कि उसकी जड़ें **ब्राह्मी लिपि** से निकलकर 8वीं–9वीं सदी के शिलालेखों, **पटना (देवनगर)** और **अकबर के सिक्कों** तक फैली हैं? गुणाकर मुले इसी गौरवशाली लिपि-यात्रा को सरल ढंग से दिखाते हैं, जबकि अमरकांत नेपाली बालक **बहादुर** के माध्यम से मध्यवर्गीय संवेदनहीनता का आईना दिखाते हैं।",
    "analogy_en": "The very Devanagari letters you write today descend from **Brahmi** through 8th-century inscriptions, **Patna (Devnagar)**, and Mughal coins! Gunakar Muley traces this script history while Amarkant holds up a mirror to middle-class cruelty through young **Bahadur**.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "नागरी लिपि की ऐतिहासिक यात्रा एवं दोनों लेखकों के प्रमुख वर्ष",
      "title_en": "Historical Journey of Nagari Script & Key Author Milestones",
      "caption_hi": "BSEB मैट्रिक के लिए अनिवार्य तिथियाँ और ऐतिहासिक प्रमाण",
      "caption_en": "Essential dates and epigraphic milestones for BSEB Matric",
      "events": [
        {
          "year": "4थी–5वीं सदी ई.",
          "title_hi": "गुप्तकाल (चंद्रगुप्त द्वितीय \"विक्रमादित्य\") व पटना = देवनगर",
          "title_en": "Gupta Age (Chandragupta II) & Patna as Devnagar",
          "detail_hi": "गुप्त शासक चंद्रगुप्त द्वितीय का व्यक्तिगत नाम \"देव\" था और उनकी राजधानी पटना \"देवनगर\" कहलाती थी।",
          "detail_en": "Chandragupta II’s personal name was \"Deva\" and Patna was revered as \"Devnagar\".",
          "highlight": true
        },
        {
          "year": "8वीं–9वीं सदी ई.",
          "title_hi": "नागरी लिपि का अखिल भारतीय प्रसार एवं सरहपाद",
          "title_en": "Pan-Indian Spread of Nagari & Sarahapada",
          "detail_hi": "आरंभिक हिंदी कवि सरहपाद (दोहाकोश), राष्ट्रकूट शासक अमोघवर्ष व मिहिरभोज की ग्वालियर प्रशस्ति।",
          "detail_en": "Early Hindi poet Sarahapada (Dohakosh), Amoghavarsha, and Mihirbhoja’s Gwalior Prasasti.",
          "highlight": true
        },
        {
          "year": "1020 ई.",
          "title_hi": "बेतमा दानपत्र (इंदौर के पास)",
          "title_en": "Betma Copperplate Grant (near Indore)",
          "detail_hi": "नागरी लिपि का अत्यंत प्रसिद्ध और प्रामाणिक ताम्रपत्र लेख।",
          "detail_en": "Landmark dated Nagari copperplate inscription."
        },
        {
          "year": "जुलाई 1925 – 2014",
          "title_hi": "अमरकांत (नगरा, बलिया, उ.प्र.) — \"बहादुर\" के कहानीकार",
          "title_en": "Amarkant (Ballia, UP) — Author of Bahadur",
          "detail_hi": "मूल नाम: श्रीराम वर्मा; \"जिंदगी और जोंक\", \"देश के लोग\", \"इन हथियारों से\" (साहित्य अकादमी)।",
          "detail_en": "Real name Shriram Verma; won Sahitya Akademi Award for In Hathiyaron Se."
        },
        {
          "year": "1935 – 2009",
          "title_hi": "गुणाकर मुले (अमरावती, महाराष्ट्र) — \"नागरी लिपि\" के लेखक",
          "title_en": "Gunakar Muley (Amravati, MH) — Author of Nagari Lipi",
          "detail_hi": "मराठी भाषी होते हुए भी हिंदी में 2500+ विज्ञान-इतिहास लेख; \"भारतीय लिपियों की कहानी\" से पाठ संकलित।",
          "detail_en": "Wrote 2,500+ Hindi science-history essays; chapter drawn from Bharatiya Lipiyon Ki Kahani."
        }
      ]
    },
    "concept_md_hi": "### भाग क — गुणाकर मुले (नागरी लिपि — ऐतिहासिक निबंध)\n- **जन्म:** **1935 ई.**, अमरावती (महाराष्ट्र) | **निधन:** **16 अक्टूबर 2009**।\n- **विशेष पहचान:** प्रारंभिक शिक्षा मराठी में होने पर भी हिंदी में विज्ञान व इतिहास के 2,500 से अधिक लेख और 30 पुस्तकें लिखीं।\n- **प्रमुख रचनाएँ:** *अक्षरों की कहानी*, *भारतीय लिपियों की कहानी* (**इसी पुस्तक से \"नागरी लिपि\" पाठ लिया गया है**), *भारत: इतिहास और संस्कृति*, *सूर्य*, *नक्षत्र लोक*, *प्राचीन भारत के महान वैज्ञानिक*।\n\n### भाग ख — अमरकांत (बहादुर — कहानी)\n- **जन्म:** **जुलाई 1925**, नगरा, बलिया (उ.प्र.) | **निधन:** **17 फरवरी 2014**।\n- **प्रमुख रचनाएँ:** *जिंदगी और जोंक*, *देश के लोग*, *मौत का नगर*, *मित्र मिलन*, *कुहासा* (कहानी संग्रह); *सूखा पत्ता*, *आकाश पक्षी*, *काले-उजले दिन*, *इन हथियारों से* (**साहित्य अकादमी पुरस्कार**); *वानर सेना* (बाल उपन्यास)।",
    "concept_md_en": "### Part A — Gunakar Muley (Nagari Lipi — Historical Essay)\n- **Life:** 1935 (Amravati, Maharashtra) — 16 October 2009.\n- **Source Book:** *Bharatiya Lipiyon Ki Kahani*.\n\n### Part B — Amarkant (Bahadur — Short Story)\n- **Life:** July 1925 (Nagra, Ballia, UP) — 17 February 2014.\n- **Major Works:** *Zindagi aur Jonk*, *Desh ke Log*, *Maut ka Nagar*, *In Hathiyaron Se* (Sahitya Akademi Award), *Vanar Sena*.",
    "exam_tip_hi": "OMR में बार-बार आता है: **\"नागरी लिपि\" गुणाकर मुले की किस पुस्तक से लिया गया है?** — सही उत्तर: **भारतीय लिपियों की कहानी**। और **\"जिंदगी और जोंक\" / \"वानर सेना\" किसकी रचना है?** — **अमरकांत**।",
    "exam_tip_en": "Key OMR pairings: *Nagari Lipi* <- *Bharatiya Lipiyon Ki Kahani* (Gunakar Muley); *Zindagi aur Jonk* & *Vanar Sena* <- Amarkant.",
    "glossary_terms": [
      {
        "term_hi": "अक्षरात्मक लिपि",
        "term_en": "Syllabic Script (Abugida)",
        "pronunciation_hi": "अ-क्ष-रा-त्मक लि-पि",
        "definition_hi": "ऐसी लिपि जिसमें प्रत्येक चिह्न एक संपूर्ण अक्षर (व्यंजन + स्वर) का प्रतिनिधित्व करता है — जैसे देवनागरी।",
        "definition_en": "A script where each unit encodes a consonant-vowel syllable, like Devanagari."
      },
      {
        "term_hi": "नंदिनागरी",
        "term_en": "Nandinagari",
        "pronunciation_hi": "नं-दि-ना-ग-री",
        "definition_hi": "दक्षिण भारत (विशेषकर विजयनगर साम्राज्य) में प्रयुक्त प्राचीन नागरी लिपि का नाम।",
        "definition_en": "Historical South Indian variant of the Nagari script (Vijayanagara inscriptions)."
      }
    ],
    "quick_check": {
      "q_hi": "दक्षिण भारत में नागरी लिपि को किस नाम से जाना जाता है और बेतमा दानपत्र किस वर्ष का है?",
      "q_en": "What is Nagari script called in South India, and what is the date of the Betma grant?",
      "answer_hi": "दक्षिण भारत में नाम: **नंदिनागरी** | बेतमा दानपत्र: **1020 ई.**।",
      "answer_en": "South India name: **Nandinagari** | Betma copperplate: **1020 CE**."
    }
  },
  {
    "id": "hin4-sec2",
    "order": 2,
    "heading_hi": "2. नागरी लिपि: भाषाएँ, ऐतिहासिक शिलालेख, सिक्के और \"देवनागरी\" नामकरण के सिद्धांत",
    "heading_en": "2. Nagari Script: Languages, Inscriptions, Coins & Theories of Naming",
    "analogy_hi": "जैसे भारत का राष्ट्रीय राजमार्ग उत्तर से दक्षिण और पूरब से पश्चिम को जोड़ता है, वैसे ही **देवनागरी लिपि** संस्कृत, हिंदी, नेपाली, मराठी, मैथिली और भोजपुरी को एक ही सूत्र में पिरोती है — और इसके अक्षर प्राचीन भारत के राजाओं से लेकर महमूद गजनवी व अकबर तक के सिक्कों पर अंकित मिले हैं।",
    "analogy_en": "Like a great national highway uniting regions, **Devanagari** connects Sanskrit, Hindi, Nepali, Marathi, Maithili, and Bhojpuri — and appears on coins from ancient kings to Mahmud of Ghazni and Emperor Akbar.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नागरी लिपि — बोर्ड परीक्षा के लिए संपूर्ण ऐतिहासिक प्रमाण सारणी",
      "title_en": "Nagari Lipi — Master Epigraphic & Historical Evidence Table",
      "caption_hi": "100% BSEB OMR और 2M उत्तरों में सीधे काम आने वाले तथ्य",
      "caption_en": "Exact board facts covering inscriptions, coins, and naming theories",
      "headers_hi": [
        "प्रमाण वर्ग",
        "पाठ में वर्णित ऐतिहासिक तथ्य",
        "प्रमुख परीक्षा प्रश्न"
      ],
      "headers_en": [
        "Evidence Type",
        "Historical Fact in Chapter",
        "Key Exam Focus"
      ],
      "rows": [
        {
          "cells_hi": [
            "देवनागरी की भाषाएँ",
            "संस्कृत, प्राकृत, हिंदी (मैथिली, भोजपुरी, अवधी), नेपाली (खसकुरा), नेवारी और मराठी।",
            "नेपाली, नेवारी व मराठी भाषाओं की लिपि कौन-सी है? -> देवनागरी।"
          ],
          "cells_en": [
            "Languages Using Devanagari",
            "Sanskrit, Prakrit, Hindi, Nepali (Khaskura), Newari, and Marathi.",
            "Script of Nepali, Newari & Marathi -> Devanagari."
          ]
        },
        {
          "cells_hi": [
            "सिद्धम् लिपि व आरंभिक काल",
            "सिद्धम् लिपि के अक्षरों के सिरों पर छोटी आड़ी लकीरें या ठोस त्रिकोण होते थे; 8वीं-9वीं सदी से नागरी का व्यापक विस्तार।",
            "नागरी लिपि के आरंभिक लेख कहाँ से मिले? -> दक्षिण भारत (विंध्य के नीचे)।"
          ],
          "cells_en": [
            "Siddham Script & Early Spread",
            "Siddham letters had horizontal strokes/solid triangles at top; Nagari spread nationwide in 8th–9th c.",
            "Earliest Nagari inscriptions found in South India."
          ]
        },
        {
          "cells_hi": [
            "प्रमुख प्राचीन अभिलेख",
            "मिहिरभोज की ग्वालियर प्रशस्ति (संस्कृत), बेतमा दानपत्र (1020 ई.), राष्ट्रकूट अमोघवर्ष व विजयनगर (नंदिनागरी) के लेख।",
            "ग्वालियर प्रशस्ति किस भाषा में है? -> संस्कृत; विजयनगर की लिपि -> नंदिनागरी।"
          ],
          "cells_en": [
            "Landmark Inscriptions",
            "Mihirbhoja’s Gwalior Prasasti (Sanskrit), Betma plate (1020 CE), Rashtrakuta Amoghavarsha, Vijayanagara.",
            "Language of Gwalior Prasasti -> Sanskrit."
          ]
        },
        {
          "cells_hi": [
            "मुस्लिम शासकों के सिक्के",
            "महमूद गजनवी (लाहौर टकसाल), मोहम्मद गोरी, अलाउद्दीन खिलजी, शेरशाह और अकबर (राम-सीया सिक्का) के सिक्कों पर नागरी लेख।",
            "राम-सीया अंकित सिक्का किसने चलाया? -> बादशाह अकबर ने।"
          ],
          "cells_en": [
            "Medieval Coins with Nagari",
            "Coins of Mahmud Ghazni, Ghori, Alauddin Khilji, Sher Shah, and Akbar (Ram-Siya coin).",
            "Ruler who issued Ram-Siya coin -> Akbar."
          ]
        },
        {
          "cells_hi": [
            "\"देवनागरी\" नामकरण के मत",
            "(1) गुजरात के नागर ब्राह्मण; (2) काशी = देवनगर; (3) चंद्रगुप्त द्वितीय (\"देव\") की राजधानी पटना = देवनगर; (4) स्थापत्य की नागर शैली।",
            "गुप्तकाल के किस शासक का व्यक्तिगत नाम \"देव\" था? -> चंद्रगुप्त द्वितीय (विक्रमादित्य)।"
          ],
          "cells_en": [
            "Origin of Name \"Devanagari\"",
            "(1) Nagar Brahmins of Gujarat; (2) Kashi as Devnagar; (3) Patna as Devnagar under Chandragupta II; (4) Nagara architecture.",
            "Gupta king nicknamed \"Deva\" -> Chandragupta II."
          ]
        },
        {
          "cells_hi": [
            "प्रथम हिंदी कवि व मुद्रण",
            "हिंदी के आदि कवि सरहपाद (8वीं सदी, \"दोहाकोश\"); लगभग 200 वर्ष पहले नागरी के टाइप (छपाई) बने।",
            "दोहाकोश किसकी रचना है? -> सरहपाद की।"
          ],
          "cells_en": [
            "First Hindi Poet & Printing",
            "Earliest Hindi poet Sarahapada (8th c., Dohakosh); Devanagari metal types cast ~200 years ago.",
            "Author of Dohakosh -> Sarahapada."
          ]
        }
      ]
    },
    "concept_md_hi": "### नागरी लिपि की मुख्य विशेषताएँ (2M व 5M बोर्ड सार)\n- **ब्राह्मी से जन्म:** आज की सभी प्रमुख भारतीय लिपियों (देवनागरी, बांग्ला, गुजराती, तमिल, तेलुगु) की जननी **ब्राह्मी लिपि** है।\n- **अकबर का राम-सीया सिक्का:** मुगल बादशाह अकबर ने ऐसा सिक्का चलवाया जिस पर राम-सीता की आकृति और नागरी में **\"रामसीया\"** अंकित था — यह भारतीय सांस्कृतिक समन्वय का अनूठा उदाहरण है।\n- **पटना और बिहार का गौरवशाली संबंध:** गुणाकर मुले लिखते हैं कि गुप्त सम्राट **चंद्रगुप्त द्वितीय (विक्रमादित्य)** का व्यक्तिगत नाम **\"देव\"** था और उनकी राजधानी **पाटलिपुत्र (पटना)** को **देवनगर** कहा जाता था — संभवतः इसी देवनगर की लिपि **देवनागरी** कहलाई।\n- **प्रमुख वैज्ञानिक गुण:** देवनागरी में जैसा बोला जाता है, ठीक वैसा ही लिखा जाता है; यह बाएँ से दाएँ लिखी जाने वाली पूर्णतः ध्वन्यात्मक एवं अक्षरात्मक लिपि है।",
    "concept_md_en": "### Core Highlights of Nagari Lipi\n- **Mother Script:** Almost all Indian scripts descend from **Brahmi**.\n- **Cultural Syncretism on Coins:** From Mahmud of Ghazni and Sher Shah to Akbar’s famous **\"Ram-Siya\"** coin, Nagari bridged rulers and citizens.\n- **Bihar Pride:** Patna (*Pataliputra*), capital of Gupta emperor **Chandragupta II** (personal name *Deva*), was called **Devnagar**, offering a compelling link to the name **Devanagari**.",
    "exam_tip_hi": "OMR में इन 4 सुपरहिट प्रश्नों को पक्का याद रखें: (1) **दोहाकोश = सरहपाद**, (2) **मिहिरभोज की ग्वालियर प्रशस्ति = संस्कृत भाषा**, (3) **राम-सीया सिक्का = अकबर**, (4) **विजयनगर शासकों के लेख = नंदिनागरी**।",
    "exam_tip_en": "Four guaranteed OMR locks: *Dohakosh* = **Sarahapada**, Gwalior Prasasti = **Sanskrit**, Ram-Siya coin = **Akbar**, Vijayanagara = **Nandinagari**.",
    "glossary_terms": [
      {
        "term_hi": "ताम्रपत्र (दानपत्र)",
        "term_en": "Copperplate Grant",
        "pronunciation_hi": "ता-म्र-प-त्र",
        "definition_hi": "ताँबे की पट्टिका पर खुदवाया गया प्राचीन राजकीय भूमि-दान आदेश (जैसे 1020 ई. का बेतमा दानपत्र)।",
        "definition_en": "Ancient royal land grant inscribed on copper plates (e.g., Betma grant, 1020 CE)."
      },
      {
        "term_hi": "प्रशस्ति",
        "term_en": "Royal Eulogy Inscription",
        "pronunciation_hi": "प्र-शस्-ति",
        "definition_hi": "किसी शासक की कीर्ति और विजयों का शिला पर उत्कीर्ण काव्यमय वर्णन (ग्वालियर प्रशस्ति)।",
        "definition_en": "Stone-carved eulogy praising a ruler’s achievements."
      }
    ],
    "quick_check": {
      "q_hi": "गुप्तकाल के किस सम्राट का व्यक्तिगत नाम \"देव\" था और उनकी किस राजधानी को \"देवनगर\" कहा जाता था?",
      "q_en": "Which Gupta emperor had the personal name \"Deva\", and which capital was called \"Devnagar\"?",
      "answer_hi": "**चंद्रगुप्त द्वितीय (विक्रमादित्य)** | राजधानी: **पटना (पाटलिपुत्र)**।",
      "answer_en": "**Chandragupta II (Vikramaditya)** | Capital: **Patna (Pataliputra)**."
    }
  },
  {
    "id": "hin4-sec3",
    "order": 3,
    "heading_hi": "3. \"बहादुर\" कहानी का संपूर्ण कथानक: नेपाल से आगमन, शोषण और स्वाभिमानी पलायन",
    "heading_en": "3. Complete Plot of \"Bahadur\": Arrival from Nepal, Exploitation & Dignified Departure",
    "analogy_hi": "बिहार और नेपाल की सीमा से रोज़ी-रोटी की तलाश में शहरों में आने वाले नन्हे कामगार बच्चों को कई घरों में पहले मीठी बातों से रखा जाता है और फिर ज़रा-सी गलती पर अपमानित किया जाता है। अमरकांत की कहानी **बहादुर** इसी मध्यवर्गीय पाखंड के विरुद्ध एक 12–13 वर्षीय पहाड़ी लड़के के **आत्मसम्मान** की गाथा है।",
    "analogy_en": "Mirroring the plight of young migrant helpers from the Bihar-Nepal border, Amarkant’s **Bahadur** exposes middle-class hypocrisy through the quiet self-respect of a 12–13 year old Nepali boy.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कहानी \"बहादुर\" — कथानक के चार निर्णायक पड़ाव",
      "title_en": "Story \"Bahadur\" — Four Turning Points in the Narrative",
      "direction": "TB",
      "steps": [
        {
          "id": "b1",
          "label_hi": "1. घर से पलायन व लेखक के घर आगमन",
          "label_en": "1. Flight from Home & Arrival",
          "detail_hi": "नेपाल-बिहार सीमा का दिल बहादुर; पिता युद्ध में शहीद; भैंस पीटने पर माँ की मार खाकर 2 रुपये लेकर भागा",
          "detail_en": "Father died in war; after mother’s beating over a buffalo, fled with Rs. 2 from ghee pot",
          "accent": "indigo"
        },
        {
          "id": "b2",
          "label_hi": "2. निष्कपट सेवा व धीरे-धीरे शोषण",
          "label_en": "2. Devoted Labour & Growing Abuse",
          "detail_hi": "निर्मला ने नाम से \"दिल\" उड़ाया; हँसमुख पहाड़ी लड़का सारा काम करता, पर किशोर व निर्मला मारपीट करने लगे",
          "detail_en": "Nirmala dropped \"Dil\"; Kishore forced shoe-polishing and beat him despite his cheerful service",
          "accent": "amber"
        },
        {
          "id": "b3",
          "label_hi": "3. 11 रुपये की झूठी चोरी का इल्ज़ाम",
          "label_en": "3. False Accusation of Stealing Rs. 11",
          "detail_hi": "निर्मला के रिश्तेदार ने 11 रुपये चोरी का झूठा प्रपंच रचा; पुलिस की धमकी और लेखक का थप्पड़",
          "detail_en": "Relative fabricated theft of Rs. 11; threatened police; even the narrator slapped Bahadur",
          "accent": "slate"
        },
        {
          "id": "b4",
          "label_hi": "4. स्वाभिमानी पलायन व परिवार का पश्चाताप",
          "label_en": "4. Silent Exit & Family’s Remorse",
          "detail_hi": "सिलबट्टा टूटने पर बहादुर अपना जूता, बिस्तर और पैसे छोड़कर चुपचाप चला गया — लेखक व निर्मला रो पड़े",
          "detail_en": "After breaking a grinding stone, he left without his belongings — leaving the family guilt-stricken",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "b1",
          "to": "b2",
          "label_hi": "परिवार में प्रवेश",
          "label_en": "Enters household"
        },
        {
          "from": "b2",
          "to": "b3",
          "label_hi": "अपमान का चरम",
          "label_en": "Peak humiliation"
        },
        {
          "from": "b3",
          "to": "b4",
          "label_hi": "आत्मसम्मान की रक्षा",
          "label_en": "Dignity preserved"
        }
      ]
    },
    "concept_md_hi": "### बहादुर कहानी के मार्मिक एवं परीक्षा-अनिवार्य प्रसंग\n- **बहादुर का हुलिया (2M व OMR):** उम्र **12–13 वर्ष**, ठिगना चकइठ शरीर, गोरा रंग, चपटा मुँह, सफेद नेकर व आधी बाँह की सफेद कमीज, गले में स्काउटों की तरह रूमाल और पैरों में **भूरे रंग का पुराना जूता**। पूरा नाम: **दिल बहादुर** (निर्मला ने \"दिल\" उड़ाकर केवल **बहादुर** कर दिया)।\n- **नेपाल से भागने का कारण:** पिता युद्ध में मारे गए थे; घर की जिम्मेदारी माँ पर थी। एक दिन बहादुर ने माँ की प्यारी **भैंस** को बहुत पीटा। गुस्से में माँ ने बहादुर को भैंस की मार से दोगुनी पिटाई की। आहत होकर बहादुर जंगल में बैठा रहा और रात को लौटकर **माँ के घी की हँडिया से दो रुपये निकालकर** गोरखपुर होते हुए लेखक के साले साहब के साथ यहाँ आ पहुँचा।\n- **झूठी चोरी का प्रपंच:** रविवार को पत्नी के एक दूर के रिश्तेदार आए और अपनी पत्नी के साथ मिलकर **11 रुपये** खो जाने का नाटक रचा। बहादुर पर चोरी का झूठा आरोप मढ़कर उसे पुलिस के हवाले करने की धमकी दी गई और पहली बार स्वयं **लेखक ने भी उसे तमाचा मार दिया**। इसी चोट ने बहादुर का कोमल हृदय तोड़ दिया।\n- **बिना सामान लिए जाने का महत्व:** बहादुर ने न अपना जूता लिया, न बिस्तर, न कपड़े और न ही महीने की पगार! यह सिद्ध करता है कि वह **चोर नहीं बल्कि अत्यंत ईमानदार और स्वाभिमानी** बालक था।",
    "concept_md_en": "### Pivotal Details of the Story \"Bahadur\"\n- **Appearance:** 12–13 year old Nepali border boy; fair, flat-faced, white shorts and half-shirt, scout-style scarf, old brown shoes. Full name **Dil Bahadur** (shortened by Nirmala to *Bahadur*).\n- **Why He Fled Nepal:** Father died in war; after beating his mother’s beloved buffalo, his mother whipped him twice as hard. Hurt, he took **Rs. 2** from her ghee pot and ran away.\n- **The Rs. 11 False Charge:** Nirmala’s relative fabricated a theft of **Rs. 11**, threatened police action, and even the narrator slapped Bahadur — shattering the boy’s trust.\n- **Leaving Everything Behind:** Leaving without his shoes, bedding, or wages proves beyond doubt his honesty and wounded self-respect.",
    "exam_tip_hi": "दो राशियाँ कभी आपस में न उलझाएँ: बहादुर ने माँ के घी की हँडिया से **2 रुपये** निकाले थे, जबकि रिश्तेदार ने उस पर **11 रुपये** चोरी का झूठा आरोप लगाया था!",
    "exam_tip_en": "Never mix up the two rupee figures: **Rs. 2** taken from his mother’s ghee pot vs. **Rs. 11** falsely blamed by the relative!",
    "glossary_terms": [
      {
        "term_hi": "प्रपंच",
        "term_en": "Fabricated Plot / Deception",
        "pronunciation_hi": "प्र-पं-च",
        "definition_hi": "झूठा षड्यंत्र या छल (रिश्तेदार द्वारा 11 रुपये चोरी का झूठा प्रपंच)।",
        "definition_en": "Deceitful fabrication (the relative’s false Rs. 11 theft drama)."
      },
      {
        "term_hi": "पश्चाताप",
        "term_en": "Remorse / Deep Regret",
        "pronunciation_hi": "पश्-चा-ताप",
        "definition_hi": "अपनी भूल पर होने वाला गहरा मानसिक दुख (बहादुर के जाने के बाद लेखक व निर्मला का पछतावा)।",
        "definition_en": "Profound guilt felt by the narrator and Nirmala after Bahadur’s exit."
      }
    ],
    "quick_check": {
      "q_hi": "बहादुर के नाम से \"दिल\" शब्द किसने उड़ा दिया था और उस पर कितने रुपये की चोरी का झूठा इल्ज़ाम लगा?",
      "q_en": "Who dropped the word \"Dil\" from Bahadur’s name, and for how many rupees was he falsely blamed?",
      "answer_hi": "लेखक की पत्नी **निर्मला** ने \"दिल\" शब्द उड़ाया; रिश्तेदार ने **11 रुपये** की झूठी चोरी का इल्ज़ाम लगाया।",
      "answer_en": "The narrator’s wife **Nirmala** dropped \"Dil\"; he was falsely blamed for **Rs. 11**."
    }
  },
  {
    "id": "hin4-sec4",
    "order": 4,
    "heading_hi": "4. बहादुर बनाम मध्यवर्गीय पाखंड (प्रतीकात्मक विश्लेषण) एवं व्याकरण",
    "heading_en": "4. Bahadur vs. Middle-Class Hypocrisy (Symbolic Diagram) & Grammar",
    "analogy_hi": "लेखक का परिवार नौकर केवल ज़रूरत के लिए नहीं, बल्कि **पड़ोसियों और रिश्तेदारों को दिखाने की झूठी शान (स्टेटस)** के लिए रखता है। बहादुर जब तक हँसते-हँसते सब सहता है तब तक वह काम का है, पर जैसे ही उसका आत्मसम्मान आहत होता है, वह चुपचाप लौटकर पूरे परिवार के सामने उसकी संवेदनहीनता उजागर कर देता है।",
    "analogy_en": "The middle-class family keeps a domestic boy mostly for social prestige among neighbours. Bahadur’s silent departure strips away their false respectability.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कहानी \"बहादुर\" — श्रम और स्वाभिमान बनाम मध्यवर्गीय शोषण",
      "title_en": "Story \"Bahadur\" — Honest Labour & Dignity vs. Middle-Class Exploitation",
      "caption_hi": "अमरकांत की कहानी का सामाजिक-मनोवैज्ञानिक समीकरण",
      "caption_en": "Socio-psychological balance sheet of Amarkant’s story",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 238,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 36,
          "y": 40,
          "width": 240,
          "height": 190,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 156,
          "y": 70,
          "text_hi": "दिल बहादुर (श्रम व स्वाभिमान)",
          "text_en": "Dil Bahadur (Dignity & Labour)",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 156,
          "y": 104,
          "text_hi": "हँसमुख, ईमानदार व परिश्रमी",
          "text_en": "Cheerful, honest, hardworking",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 132,
          "text_hi": "पहाड़ी गीत व निश्छल प्रेम की चाह",
          "text_en": "Longs only for simple affection",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 160,
          "text_hi": "बिना सामान व वेतन लिए पलायन",
          "text_en": "Leaves without belongings/wages",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 156,
          "y": 198,
          "text_hi": "ईमानदारी की मौन विजय",
          "text_en": "Silent victory of integrity",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 288,
          "y1": 135,
          "x2": 352,
          "y2": 135,
          "stroke": "#B91C1C",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "पश्चाताप",
          "text_en": "Remorse",
          "fill": "#B91C1C",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 364,
          "y": 40,
          "width": 240,
          "height": 190,
          "rx": 10,
          "fill": "#FEF2F2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 484,
          "y": 70,
          "text_hi": "मध्यवर्गीय परिवार (पाखंड)",
          "text_en": "Middle-Class Family (Hypocrisy)",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 484,
          "y": 104,
          "text_hi": "निर्मला: झूठी शान व रोटी न देना",
          "text_en": "Nirmala: prestige & neglect",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 132,
          "text_hi": "किशोर: गाली, जूते व मारपीट",
          "text_en": "Kishore: verbal & physical abuse",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 160,
          "text_hi": "रिश्तेदार: 11 रुपये का झूठा आरोप",
          "text_en": "Relative: fake Rs. 11 blame",
          "fill": "#7F1D1D",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 484,
          "y": 198,
          "text_hi": "अंत: गहरा ग्लानि-बोध व रुदन",
          "text_en": "End: deep guilt and tears",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से भाषा की बात (व्याकरण बिंदु)\n- **महत्वपूर्ण मुहावरे (कहानी बहादुर से):**\n  - **नौ दो ग्यारह होना** = भाग जाना (बहादुर घर से नौ दो ग्यारह हो गया)।\n  - **सिर चढ़ाना** = अत्यधिक लाड़-प्यार कर बिगाड़ना।\n  - **आँखों में आँसू भर आना** = अत्यंत भावुक या दुखी हो जाना (निर्मला की आँखों में पश्चाताप के आँसू)।\n- **संधि एवं समास:**\n  - **देवनागरी** = देवों की नगरी की लिपि (तत्पुरुष समास)\n  - **सिलबट्टा** = सिल और बट्टा (द्वंद्व समास)\n  - **माता-पिता** = माता और पिता (द्वंद्व समास)\n  - **हँसमुख** = हँसता हुआ मुख (कर्मधारय समास)",
    "concept_md_en": "### Grammar Highlights (Both Lessons)\n- **Idioms:** *Nau do gyarah hona* (to flee), *Sir chadhana* (to pamper excessively).\n- **Samas:** *Silbatta* (Dvandva), *Hansmukh* (Karmadharaya), *Devanagari* (Tatpurush).",
    "exam_tip_hi": "कहानी के अंत में लेखक का मार्मिक वाक्य — *\"अगर वह कुछ ले गया होता तो शायद मुझे इतना दुख न होता\"* — इसे याद रखें; यही बहादुर के स्वाभिमान का सबसे बड़ा प्रमाण है!",
    "exam_tip_en": "Quote the narrator’s poignant realization: had Bahadur taken even one item, the family’s guilt would not have stung so deeply.",
    "glossary_terms": [
      {
        "term_hi": "सिलबट्टा",
        "term_en": "Grinding Stone & Pestle",
        "pronunciation_hi": "सिल-ब-ट्टा",
        "definition_hi": "मसाला पीसने का पत्थर (सिल) और लोढ़ा (बट्टा), जिसके टूटने पर बहादुर डरकर घर छोड़ गया।",
        "definition_en": "Traditional stone spice-grinder whose accidental breakage triggered Bahadur’s departure."
      },
      {
        "term_hi": "चकइठ",
        "term_en": "Sturdy / Compact-built",
        "pronunciation_hi": "च-क-इठ",
        "definition_hi": "ठिगना किंतु सुगठित व मज़बूत शरीर वाला (बहादुर का शारीरिक वर्णन)।",
        "definition_en": "Short yet sturdy and agile physique (used to describe Bahadur)."
      }
    ],
    "quick_check": {
      "q_hi": "बहादुर के हाथों से कौन-सी घरेलू वस्तु गिरकर टूट गई थी जिसके बाद वह घर छोड़कर चला गया?",
      "q_en": "Which household object slipped from Bahadur’s hands and broke shortly before he left?",
      "answer_hi": "मसाला पीसने का **सिलबट्टा**।",
      "answer_en": "The stone spice-grinder (**Silbatta**)."
    }
  },
  {
    "id": "hin4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions (Nagari Lipi & Bahadur)",
    "analogy_hi": "गोधूलि भाग-2 के पाठ 5 (*नागरी लिपि*) और पाठ 6 (*बहादुर*) के सभी प्रमुख पाठ्यपुस्तक अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या नीचे एक ही स्थान पर तैयार किए गए हैं।",
    "analogy_en": "All major end-of-chapter textbook questions and contextual explanations for both *Nagari Lipi* and *Bahadur* are systematically solved below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 5 व 6 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Prose 5 & 6 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "नागरी लिपि एवं बहादुर के सभी प्रमुख पाठ्यपुस्तक प्रश्नों के सटीक उत्तर",
      "caption_en": "Board-exact answers to every major exercise in both chapters",
      "headers_hi": [
        "पाठ व क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "Lesson & No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "नागरी-प्र. 1",
            "देवनागरी लिपि में कौन-कौन सी भाषाएँ लिखी जाती हैं?",
            "संस्कृत, प्राकृत, हिंदी (तथा उसकी बोलियाँ मैथिली, भोजपुरी, अवधी आदि), नेपाली (खसकुरा), नेवारी और मराठी।"
          ],
          "cells_en": [
            "Nagari-Q1",
            "Which languages are written in Devanagari script?",
            "Sanskrit, Prakrit, Hindi (and its dialects), Nepali (Khaskura), Newari, and Marathi."
          ]
        },
        {
          "cells_hi": [
            "नागरी-प्र. 2",
            "लेखक ने किन भारतीय लिपियों से देवनागरी का संबंध बताया है?",
            "प्राचीन ब्राह्मी लिपि इसकी जननी है; सिद्धम्, गुप्त लिपि, गुजराती, बांग्ला और दक्षिण की नंदिनागरी से इसका गहरा संबंध है।"
          ],
          "cells_en": [
            "Nagari-Q2",
            "Which scripts are linked with Devanagari?",
            "Born from Brahmi, closely related to Siddham, Gupta, Gujarati, Bengali, and South India’s Nandinagari."
          ]
        },
        {
          "cells_hi": [
            "नागरी-प्र. 3",
            "नागरी लिपि कब एक सार्वदेशिक लिपि थी?",
            "ईसा की 8वीं से 11वीं सदी के बीच नागरी लिपि उत्तर से दक्षिण तक संपूर्ण भारत में एक सार्वदेशिक लिपि थी।"
          ],
          "cells_en": [
            "Nagari-Q3",
            "When was Nagari a pan-Indian script?",
            "Between the 8th and 11th centuries CE, Nagari was used nationwide across India."
          ]
        },
        {
          "cells_hi": [
            "नागरी-प्र. 4",
            "नागरी को \"देवनागरी\" क्यों कहते हैं? मुख्य मत बताएँ।",
            "गुजरात के नागर ब्राह्मण, काशी (देवनगर), चंद्रगुप्त द्वितीय (\"देव\") की राजधानी पटना (देवनगर) तथा स्थापत्य की नागर शैली।"
          ],
          "cells_en": [
            "Nagari-Q4",
            "Why is Nagari called Devanagari?",
            "Linked to Gujarat’s Nagar Brahmins, Kashi (Devnagar), Chandragupta II’s capital Patna (Devnagar), and Nagara style."
          ]
        },
        {
          "cells_hi": [
            "बहादुर-प्र. 1",
            "अपने शब्दों में पहली बार देखे बहादुर का वर्णन कीजिए।",
            "12–13 वर्ष का ठिगना, चकइठ, गोरा व चपटे मुँह वाला पहाड़ी लड़का; सफेद नेकर-कमीज, गले में रूमाल व भूरे पुराने जूते पहने।"
          ],
          "cells_en": [
            "Bahadur-Q1",
            "Describe Bahadur as first seen by the narrator.",
            "12–13 yr old sturdy, fair, flat-faced hill boy wearing white shorts, half-shirt, neck scarf, and old brown shoes."
          ]
        },
        {
          "cells_hi": [
            "बहादुर-प्र. 2",
            "बहादुर अपने घर से क्यों भाग गया था?",
            "पिता की मृत्यु के बाद एक दिन भैंस पीटने पर माँ ने उसे दोगुना पीटा; आहत होकर वह माँ की हँडिया से 2 रुपये लेकर भाग गया।"
          ],
          "cells_en": [
            "Bahadur-Q2",
            "Why did Bahadur run away from home?",
            "After his mother beat him harshly for hitting her beloved buffalo, he took Rs. 2 from her ghee pot and fled."
          ]
        },
        {
          "cells_hi": [
            "बहादुर-प्र. 3",
            "किन कारणों से बहादुर ने एक दिन लेखक का घर छोड़ दिया?",
            "किशोर व निर्मला की लगातार मारपीट, रिश्तेदार का 11 रुपये की झूठी चोरी का इल्ज़ाम, लेखक का थप्पड़ और सिलबट्टा टूटने का भय।"
          ],
          "cells_en": [
            "Bahadur-Q3",
            "Why did Bahadur finally leave the narrator’s house?",
            "Continuous beatings by Kishore and Nirmala, false Rs. 11 theft charge, narrator’s slap, and fear after breaking the grinding stone."
          ]
        },
        {
          "cells_hi": [
            "बहादुर-प्र. 4",
            "बहादुर के चले जाने पर सबको पश्चाताप क्यों होता है?",
            "क्योंकि वह बिना सामान या वेतन लिए चला गया था; सबको उसकी ईमानदारी, निष्कपट सेवा और अपने अन्याय का गहरा बोध हुआ।"
          ],
          "cells_en": [
            "Bahadur-Q4",
            "Why does everyone feel remorse after Bahadur leaves?",
            "Leaving without wages or belongings proved his innocence and exposed the family’s cruelty toward a loyal child."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"अगर वह कुछ ले गया होता तो शायद मुझे इतना दुख न होता। परंतु वह अपना सब कुछ छोड़ गया था — जूता, बिस्तर, कपड़े और रुपये भी!\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** की कहानी **बहादुर** से उद्धृत हैं। इसके कहानीकार **अमरकांत** हैं।\n- **प्रसंग:** 11 रुपये की झूठी चोरी का आरोप और निरंतर अपमान सहने के बाद बहादुर चुपचाप घर छोड़कर चला जाता है। जब परिवार देखता है कि उसने अपना सामान तक नहीं लिया, तब लेखक का हृदय ग्लानि से भर उठता है।\n- **व्याख्या:** लेखक अनुभव करते हैं कि यदि बहादुर सचमुच चोर होता तो कुछ लेकर भागता, परंतु उसने तो अपनी मेहनत के पैसे और निजी कपड़े तक छोड़ दिए। यह त्याग सिद्ध करता है कि बहादुर अत्यंत स्वाभिमानी व निर्दोष था और मध्यवर्गीय परिवार ने झूठी शान व क्रूरता में एक निश्छल बालक पर घोर अन्याय किया।\n- **विशेष:** मनोवैज्ञानिक संवेदनशीलता और मध्यवर्गीय अपराध-बोध का सजीव चित्रण।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Excerpt:** *\"Had he taken something, perhaps I would not have grieved so deeply — yet he left everything behind: shoes, bedding, clothes, and wages!\"*\n- **Reference:** From *Bahadur* (Godhuli Part-2) by Amarkant.\n- **Explanation:** Bahadur’s refusal to take even his own possessions shatters the false theft accusation and plunges the middle-class narrator into bitter remorse.",
    "exam_tip_hi": "यदि 2M प्रश्न आए — *\"गुर्जर-प्रतिहार कौन थे?\"* — तो लिखें: **वे ईसा की 8वीं सदी में भारत आए और उन्होंने अवन्ति प्रदेश व कन्नौज पर शासन किया; मिहिरभोज व महेंद्रपाल उनके प्रख्यात शासक थे जिन्होंने नागरी लिपि का प्रयोग किया।**",
    "exam_tip_en": "For the 2M question on Gurjara-Pratiharas: 8th-century rulers of Avanti and Kannauj (Mihirbhoja, Mahendrapala) whose inscriptions used Nagari script.",
    "glossary_terms": [
      {
        "term_hi": "सार्वदेशिक",
        "term_en": "Nationwide / Pan-Indian",
        "pronunciation_hi": "सार्व-दे-शिक",
        "definition_hi": "संपूर्ण देश में सर्वत्र प्रचलित (8वीं–11वीं सदी में नागरी लिपि सार्वदेशिक थी)।",
        "definition_en": "Prevalent across the entire nation (Nagari in 8th–11th c. CE)."
      },
      {
        "term_hi": "ग्लानि",
        "term_en": "Guilt / Self-Reproach",
        "pronunciation_hi": "ग्ला-नि",
        "definition_hi": "अपने अनुचित आचरण पर मन में उत्पन्न गहरी पीड़ा व लज्जा।",
        "definition_en": "Deep inner shame and regret for committing injustice."
      }
    ],
    "quick_check": {
      "q_hi": "नागरी लिपि किन सदियों के बीच पूरे भारत की एक सार्वदेशिक लिपि थी?",
      "q_en": "Between which centuries was Nagari a pan-Indian script?",
      "answer_hi": "ईसा की **8वीं से 11वीं सदी** के बीच।",
      "answer_en": "Between the **8th and 11th centuries CE**."
    }
  },
  {
    "id": "hin4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "**नागरी लिपि** (OMR तथ्यों की खान) और **बहादुर** (2M/5M की सबसे पसंदीदा कहानी) — इन दोनों पाठों के 2018–2025 के वास्तविक बोर्ड प्रश्नों का संग्रह नीचे दिया गया है।",
    "analogy_en": "*Nagari Lipi* is an OMR goldmine while *Bahadur* dominates subjective questions. Master every 2018–2025 PYQ below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 5 व 6",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Prose 5 & 6",
      "caption_hi": "नागरी लिपि एवं बहादुर से सर्वाधिक पूछे जाने वाले बोर्ड प्रश्न",
      "caption_en": "Highest-frequency OMR and subjective PYQs from both chapters",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "गुणाकर मुले की \"नागरी लिपि\" किस पुस्तक से ली गई है और इसकी विधा क्या है?",
            "पुस्तक: भारतीय लिपियों की कहानी | विधा: निबंध।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "From which book is Nagari Lipi taken and what is its genre?",
            "Book: Bharatiya Lipiyon Ki Kahani | Genre: Essay."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "बेतमा दानपत्र किस समय का है और दोहाकोश किसकी रचना है?",
            "बेतमा दानपत्र: 1020 ई. | दोहाकोश: सरहपाद की रचना।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Date of Betma copperplate and author of Dohakosh?",
            "Betma grant: 1020 CE | Dohakosh: Sarahapada."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (OMR)",
            "मिहिरभोज की ग्वालियर प्रशस्ति किस भाषा में है और विजयनगर के लेख किस लिपि में?",
            "ग्वालियर प्रशस्ति: संस्कृत भाषा में | विजयनगर: नंदिनागरी लिपि में।"
          ],
          "cells_en": [
            "2020, 2023 (OMR)",
            "Language of Gwalior Prasasti and script of Vijayanagara?",
            "Gwalior Prasasti: Sanskrit | Vijayanagara: Nandinagari."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2024 (OMR)",
            "बहादुर कहाँ का रहने वाला था और उसका पूरा नाम क्या था?",
            "नेपाल (नेपाल-बिहार सीमा) का | पूरा नाम: दिल बहादुर।"
          ],
          "cells_en": [
            "2018, 2020, 2024 (OMR)",
            "Where was Bahadur from and what was his full name?",
            "Nepal (Nepal-Bihar border) | Full name: Dil Bahadur."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "रिश्तेदार की पत्नी के कितने रुपये खो गए थे और निर्मला कौन थी?",
            "11 रुपये खो जाने का झूठा प्रपंच | निर्मला: कहानीकार (लेखक) की पत्नी।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "How much money was claimed lost and who was Nirmala?",
            "Rs. 11 falsely claimed lost | Nirmala: the narrator’s wife."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (2M)",
            "बहादुर अपने घर से क्यों भाग गया था?",
            "माँ की प्यारी भैंस पीटने पर माँ ने उसे दोगुना पीटा; आहत होकर वह घी की हँडिया से 2 रुपये लेकर भाग आया।"
          ],
          "cells_en": [
            "2019, 2021, 2024 (2M)",
            "Why did Bahadur run away from his home?",
            "Beaten harshly by his mother for hitting her buffalo, he took Rs. 2 from the ghee pot and fled."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "बहादुर का चरित्र-चित्रण करें अथवा नागरी लिपि को देवनागरी क्यों कहते हैं?",
            "बहादुर की ईमानदारी, परिश्रम, स्वाभिमान व निश्छलता अथवा देवनागरी नामकरण के चारों ऐतिहासिक मत।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Sketch Bahadur’s character or explain the origin of Devanagari.",
            "Bahadur’s honesty, diligence, dignity, and innocence or the four theories of Devanagari’s name."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB उच्च-आवृत्ति 2-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2022, 2025 (2 अंक):** *बहादुर के नाम से \"दिल\" शब्द किसने उड़ा दिया और क्यों?*\n   - **मॉडल उत्तर:** बहादुर का पूरा नाम **दिल बहादुर** था। लेखक की पत्नी **निर्मला** ने उसके नाम से **\"दिल\"** शब्द उड़ा दिया क्योंकि वे उसे परिवार के सदस्य जैसा स्नेह देने के बजाय केवल एक साधारण नौकर के रूप में पुकारना चाहती थीं — यह मध्यवर्गीय संवेदनहीनता का सूचक है।\n2. **BSEB 2021, 2024 (2 अंक):** *सिद्धम् लिपि क्या है?*\n   - **मॉडल उत्तर:** गुणाकर मुले के अनुसार **सिद्धम्** एक प्राचीन भारतीय लिपि है जो छठी-सातवीं सदी के आसपास प्रचलित थी। इसकी मुख्य पहचान यह थी कि इसके अक्षरों के सिरों पर **छोटी आड़ी लकीरें या छोटे ठोस त्रिकोण** बने होते थे।",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2022, 2025 (2M):** *Who dropped \"Dil\" from Bahadur’s name and why?*\n   - **Model Answer:** Nirmala dropped \"Dil\" from Dil Bahadur, reflecting middle-class coldness that reduced the affectionate boy to a mere servant.\n2. **BSEB 2021, 2024 (2M):** *What is Siddham script?*\n   - **Model Answer:** An ancient Indian script characterized by short horizontal strokes or solid triangular wedges at the top of its letters.",
    "exam_tip_hi": "OMR में ध्यान दें: **\"मौत का नगर\"** और **\"मित्र मिलन\"** — दोनों **अमरकांत** के कहानी-संग्रह हैं, तथा **\"अक्षरों की कहानी\"** और **\"सूर्य\"** **गुणाकर मुले** की पुस्तकें हैं।",
    "exam_tip_en": "Book locks: *Maut ka Nagar* & *Mitra Milan* -> **Amarkant**; *Aksharon Ki Kahani* & *Surya* -> **Gunakar Muley**.",
    "glossary_terms": [
      {
        "term_hi": "टकसाल",
        "term_en": "Royal Mint",
        "pronunciation_hi": "ट-क-साल",
        "definition_hi": "वह स्थान जहाँ शासकीय सिक्के ढाले जाते हैं (महमूद गजनवी की लाहौर टकसाल)।",
        "definition_en": "Mint where official coins are struck (e.g., Lahore mint)."
      },
      {
        "term_hi": "नागर शैली",
        "term_en": "Nagara Architectural Style",
        "pronunciation_hi": "ना-गर शै-ली",
        "definition_hi": "उत्तर भारत की प्रसिद्ध प्राचीन मंदिर स्थापत्य शैली।",
        "definition_en": "Classical North Indian temple architectural style."
      }
    ],
    "quick_check": {
      "q_hi": "बहादुर के पिता की मृत्यु कैसे हुई थी?",
      "q_en": "How did Bahadur’s father die?",
      "answer_hi": "वे **युद्ध में** मारे गए थे।",
      "answer_en": "He was killed **in war**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "नागरी लिपि मुख्य वर्ष",
      "fact_hi": "8वीं–9वीं सदी: व्यापक विस्तार; 1020 ई.: बेतमा दानपत्र; 8वीं सदी: सरहपाद (दोहाकोश)।",
      "fact_en": "8th–9th c.: Pan-Indian spread; 1020 CE: Betma grant; 8th c.: Sarahapada (Dohakosh)."
    },
    {
      "tag": "देवनागरी प्रमाण",
      "fact_hi": "दक्षिण में नाम: नंदिनागरी; ग्वालियर प्रशस्ति: संस्कृत; राम-सीया सिक्का: अकबर; पटना = देवनगर।",
      "fact_en": "South: Nandinagari; Gwalior Prasasti: Sanskrit; Ram-Siya coin: Akbar; Patna = Devnagar."
    },
    {
      "tag": "बहादुर मुख्य तथ्य",
      "fact_hi": "अमरकांत (1925, बलिया); दिल बहादुर (12–13 वर्ष, नेपाल); 2 रुपये लेकर भागा; 11 रुपये की झूठी चोरी।",
      "fact_en": "Amarkant (1925, Ballia); Dil Bahadur (12–13, Nepal); fled with Rs. 2; blamed for Rs. 11."
    },
    {
      "tag": "पात्र परिचय",
      "fact_hi": "निर्मला (लेखक की पत्नी, \"दिल\" उड़ाया), किशोर (लेखक का बिगड़ा बेटा), रिश्तेदार (झूठा प्रपंच)।",
      "fact_en": "Nirmala (wife), Kishore (spoilt son), relative (fabricated theft)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बहादुर पर लगी झूठी चोरी की राशि 2 रुपये और घर से लाए रुपये 11 लिख देना।",
      "mistake_en": "Swapping Rs. 2 and Rs. 11 in Bahadur.",
      "fix_hi": "सही क्रम: माँ की घी की हँडिया से **2 रुपये** लेकर भागा; रिश्तेदार ने **11 रुपये** की झूठी चोरी मढ़ी।",
      "fix_en": "Exact facts: fled home with **Rs. 2**; falsely accused of stealing **Rs. 11**."
    },
    {
      "mistake_hi": "मिहिरभोज की ग्वालियर प्रशस्ति की भाषा हिंदी या प्राकृत लिख देना।",
      "mistake_en": "Writing Hindi instead of Sanskrit for Mihirbhoja’s Gwalior Prasasti.",
      "fix_hi": "सही उत्तर: ग्वालियर प्रशस्ति **संस्कृत भाषा** में है (लिपि: नागरी)।",
      "fix_en": "Gwalior Prasasti is in **Sanskrit language** (Nagari script)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "देवनागरी नामकरण के मत व ऐतिहासिक प्रमाण",
      "topic_en": "Devanagari Naming Theories & Epigraphic Proofs",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "बहादुर के घर छोड़ने के कारण व चरित्र-चित्रण",
      "topic_en": "Reasons for Bahadur’s Exit & Character Sketch",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch4',
  3,
  'छात्र देवनागरी लिपि के ऐतिहासिक विकास व अभिलेखीय प्रमाणों को जानेंगे तथा कहानी "बहादुर" के माध्यम से बाल-श्रम, मध्यवर्गीय पाखंड और आत्मसम्मान की संवेदना समझेंगे।',
  'Students will trace Devanagari’s epigraphic history and analyze child labour, middle-class hypocrisy, and human dignity in Amarkant’s "Bahadur".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "नागरी लिपि — ऐतिहासिक समयरेखा, अभिलेख व देवनागरी नामकरण",
    "phase_en": "Nagari Script — Timeline, Inscriptions & Naming Theories",
    "teacher_action_hi": "ब्लैकबोर्ड पर ब्राह्मी -> सिद्धम् -> नागरी/नंदिनागरी का वृक्ष बनाएँ। बेतमा दानपत्र (1020 ई.), ग्वालियर प्रशस्ति, अकबर का राम-सीया सिक्का और पटना (देवनगर) का गौरवशाली प्रसंग समझाएँ।",
    "teacher_action_en": "Draw the Brahmi -> Siddham -> Nagari tree; teach Betma plate (1020 CE), Gwalior Prasasti, Akbar’s Ram-Siya coin, and Patna as Devnagar.",
    "student_check_hi": "पूछें: \"दक्षिण में नागरी को क्या कहते हैं?\" और \"दोहाकोश के रचयिता कौन हैं?\"",
    "student_check_en": "Cold-call: What is Nagari called in South India? Who wrote Dohakosh?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "कहानी \"बहादुर\" का भावात्मक वाचन व पात्र-विश्लेषण",
    "phase_en": "Expressive Reading of \"Bahadur\" & Character Study",
    "teacher_action_hi": "अमरकांत का परिचय दें। बहादुर के हुलिये, भैंस-पिटाई प्रसंग (2 रुपये) और निर्मला-किशोर के बदलते व्यवहार को सस्वर संवाद सहित पढ़ाएँ।",
    "teacher_action_en": "Introduce Amarkant; read Bahadur’s arrival, the buffalo incident (Rs. 2), and Nirmala-Kishore’s escalating cruelty.",
    "student_check_hi": "छात्रों से बहादुर के 3 शारीरिक व 3 चारित्रिक गुण मौखिक पूछें।",
    "student_check_en": "Ask students for 3 physical and 3 moral traits of Bahadur."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "11 रुपये का प्रपंच, पलायन, सप्रसंग व्याख्या व बोर्ड प्रश्नोत्तरी",
    "phase_en": "Rs. 11 False Blame, Departure, Explanation & Board Quiz",
    "teacher_action_hi": "रिश्तेदार के 11 रुपये के झूठे आरोप, सिलबट्टा टूटने और बिना सामान लिए पलायन पर चर्चा करें। 5-अंकीय चरित्र-चित्रण व 2M अभ्यास प्रश्न लिखवाएँ।",
    "teacher_action_en": "Discuss the Rs. 11 frame-up and Bahadur’s dignified exit; guide 5M character sketch and 2M practice answers.",
    "student_check_hi": "जाँचें कि हर छात्र ने 2 रुपये बनाम 11 रुपये का अंतर और बहादुर के पलायन के 3 कारण सही लिखे हैं।",
    "student_check_en": "Verify every student’s notebook correctly distinguishes Rs. 2 vs. Rs. 11 and lists 3 reasons for his exit."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 5 व 6 (नागरी लिपि + बहादुर)",
    "heading_en": "Blackboard Master Box — Prose 5 & 6",
    "points_hi": [
      "नागरी लिपि (निबंध): गुणाकर मुले (1935, अमरावती) | स्रोत: भारतीय लिपियों की कहानी",
      "प्रमुख तथ्य: 8वीं–11वीं सदी सार्वदेशिक | दक्षिण: नंदिनागरी | बेतमा: 1020 ई. | दोहाकोश: सरहपाद | राम-सीया सिक्का: अकबर | पटना: देवनगर",
      "बहादुर (कहानी): अमरकांत (1925, बलिया) | पूरा नाम: दिल बहादुर (12–13 वर्ष, नेपाल)",
      "प्रमुख घटनाएँ: माँ की हँडिया से 2 रुपये लेकर भागा | निर्मला ने \"दिल\" उड़ाया | रिश्तेदार: 11 रुपये की झूठी चोरी | बिना सामान लिए स्वाभिमानी पलायन"
    ],
    "points_en": [
      "Nagari Lipi (Essay): Gunakar Muley (1935) | Source: Bharatiya Lipiyon Ki Kahani",
      "Facts: 8th–11th c. pan-Indian | South: Nandinagari | Betma: 1020 CE | Dohakosh: Sarahapada | Ram-Siya coin: Akbar",
      "Bahadur (Story): Amarkant (1925, Ballia) | Full name: Dil Bahadur (12–13 yrs, Nepal)",
      "Plot: Fled with Rs. 2 | Nirmala dropped \"Dil\" | Relative blamed Rs. 11 | Left all belongings behind"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "नागरी अभिलेख जासूस एवं संवेदना पत्र (5-मिनट गतिविधि)",
    "title_en": "Nagari Epigraphy & Empathy Note (5-Min Activity)",
    "materials_hi": "केवल चॉक और छात्र की कॉपी",
    "materials_en": "Chalk and student notebooks",
    "steps_hi": "आधी कक्षा देवनागरी में लिखी जाने वाली 5 भाषाओं की सूची बनाए और आधी कक्षा लेखक की ओर से बहादुर से क्षमा माँगते हुए 3 संवेदनशील वाक्य लिखे; दोनों के श्रेष्ठ उत्तर कक्षा में पढ़े जाएँ।",
    "steps_en": "Half the class lists 5 Devanagari languages; the other half writes a 3-sentence apology note from the narrator to Bahadur."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "नागरी लिपि के 6 ऐतिहासिक प्रमाण (तिथि व नाम सहित) और बहादुर के सभी पात्रों का संक्षिप्त परिचय लिखें।",
    "task_en": "Write 6 historical facts on Nagari script and brief profiles of all characters in Bahadur."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों से 4 लघु उत्तरीय प्रश्न (देवनागरी भाषाएँ, बेतमा-ग्वालियर, बहादुर घर से क्यों भागा, लेखक का घर क्यों छोड़ा) हल करें।",
    "task_en": "Solve 4 short-answer board questions covering both chapters."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बहादुर का 5-अंकीय चरित्र-चित्रण चार स्पष्ट शीर्षकों में लिखें।",
    "task_en": "Write a 5-mark character sketch of Bahadur under four clear headings."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि देवनागरी केवल हिंदी भाषा की ही लिपि है।",
    "misconception_en": "Students think Devanagari is used only for Hindi.",
    "correction_hi": "स्पष्ट करें कि संस्कृत, नेपाली (खसकुरा), नेवारी, मराठी, मैथिली व भोजपुरी भी देवनागरी में लिखी जाती हैं।",
    "correction_en": "Clarify that Sanskrit, Nepali, Newari, Marathi, Maithili, and Bhojpuri also use Devanagari."
  },
  {
    "misconception_hi": "छात्र बहादुर द्वारा सामान न ले जाने को उसकी घबराहट मात्र समझ लेते हैं।",
    "misconception_en": "Students view Bahadur leaving his belongings merely as panic.",
    "correction_hi": "बताएँ कि यह उसके गहरे **स्वाभिमान और ईमानदारी** का मौन प्रमाण है जिसने झूठी चोरी के आरोप को ध्वस्त कर दिया।",
    "correction_en": "Highlight that it is the supreme silent proof of his integrity and wounded self-respect."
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
    '10000016-0004-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'नागरी लिपि फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'नागरी लिपि के लेखक, पुस्तक, नंदिनागरी, बेतमा दानपत्र और सरहपाद याद करें।',
    'Recall Nagari Lipi’s author, source book, Nandinagari, Betma plate, and Sarahapada.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "नागरी लिपि — लेखक, मूल पुस्तक, दक्षिण भारत में नाम, बेतमा दानपत्र वर्ष और दोहाकोश के रचयिता बताएँ।",
  "front_en": "Author, source book, South Indian name, Betma plate date, and author of Dohakosh.",
  "back_hi": "लेखक: गुणाकर मुले · पुस्तक: भारतीय लिपियों की कहानी · दक्षिण में नाम: नंदिनागरी · बेतमा दानपत्र: 1020 ई. · दोहाकोश: सरहपाद।",
  "back_en": "Gunakar Muley · Bharatiya Lipiyon Ki Kahani · South: Nandinagari · Betma: 1020 CE · Dohakosh: Sarahapada.",
  "pronunciation_hi": "गु-णा-कर मु-ले · नं-दि-ना-ग-री · स-र-ह-पाद",
  "mnemonic_hi": "ट्रिक: 1020 बेतमा + नंदिनागरी (दक्षिण) + सरहपाद (दोहाकोश) + अकबर (राम-सीया)!",
  "mnemonic_en": "Tip: 1020 Betma + Nandinagari + Sarahapada + Akbar Ram-Siya coin!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'बहादुर कहानी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'अमरकांत की कहानी "बहादुर" के सभी प्रमुख संख्यात्मक व पात्र तथ्य याद करें।',
    'Recall all key character and numerical facts from Amarkant’s "Bahadur".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बहादुर — लेखक, पूरा नाम, उम्र, घर से कितने रुपये लेकर भागा और कितने रुपये की झूठी चोरी लगी?",
  "front_en": "Author, full name, age, money taken from home, and falsely accused sum.",
  "back_hi": "लेखक: अमरकांत (1925, बलिया) · पूरा नाम: दिल बहादुर (नेपाल, उम्र 12–13 वर्ष) · माँ की हँडिया से: 2 रुपये · रिश्तेदार का झूठा आरोप: 11 रुपये।",
  "back_en": "Amarkant (1925, Ballia) · Dil Bahadur (Nepal, 12–13 yrs) · Took Rs. 2 from mother · Blamed for Rs. 11 by relative.",
  "pronunciation_hi": "अ-मर-कांत · दिल ब-हा-दुर · निर्-म-ला",
  "mnemonic_hi": "ट्रिक: माँ से 2 रुपये लेकर भागा, रिश्तेदार ने 11 रुपये का झूठा आरोप मढ़ा, निर्मला ने \"दिल\" उड़ाया!",
  "mnemonic_en": "Tip: Rs. 2 from mother, Rs. 11 false blame, Nirmala dropped \"Dil\"!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'तथ्य व रचना मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सटीक ऐतिहासिक/साहित्यिक तथ्य से मिलाएँ:',
    'Match Column A with the exact historical or literary fact in Column B:',
    NULL, NULL,
    'नागरी लिपि और बहादुर — दोनों पाठों के महत्वपूर्ण नामों का मिलान करें।', 'Pair key names from both Nagari Lipi and Bahadur.',
    'सरहपाद = दोहाकोश, अकबर = राम-सीया सिक्का, निर्मला = दिल शब्द उड़ाया, बेतमा दानपत्र = 1020 ई.।', 'Every pair accurately reflects Godhuli Part-2 Prose 5 and 6.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही ऐतिहासिक व कथा जोड़े मिलाएँ",
  "instruction_en": "Match each name with its exact fact",
  "pairs": [
    {
      "id": "h4-m1",
      "left_hi": "सरहपाद",
      "left_en": "Sarahapada",
      "right_hi": "दोहाकोश के रचयिता (आदि कवि)",
      "right_en": "Author of Dohakosh (early Hindi poet)"
    },
    {
      "id": "h4-m2",
      "left_hi": "बादशाह अकबर",
      "left_en": "Emperor Akbar",
      "right_hi": "राम-सीया अंकित नागरी सिक्का",
      "right_en": "Issued Ram-Siya inscribed Nagari coin"
    },
    {
      "id": "h4-m3",
      "left_hi": "बेतमा दानपत्र",
      "left_en": "Betma Copperplate",
      "right_hi": "1020 ई. का प्रसिद्ध ताम्रपत्र",
      "right_en": "Famous 1020 CE copperplate grant"
    },
    {
      "id": "h4-m4",
      "left_hi": "निर्मला",
      "left_en": "Nirmala",
      "right_hi": "लेखक की पत्नी जिसने \"दिल\" शब्द उड़ाया",
      "right_en": "Narrator’s wife who dropped \"Dil\""
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'देवनागरी लिपि की भाषाओं से जुड़ा सटीक वाक्य क्रम में सजाएँ:',
    'Arrange the accurate sentence listing languages written in Devanagari:',
    NULL, NULL,
    '"हिंदी संस्कृत नेपाली" से प्रारंभ कर "लिखी जाती हैं" पर समाप्त करें।', 'Start with "हिंदी संस्कृत नेपाली" and finish with "लिखी जाती हैं".',
    'सही वाक्य: "हिंदी संस्कृत नेपाली और मराठी देवनागरी लिपि में लिखी जाती हैं"।', 'Correct sentence: "हिंदी संस्कृत नेपाली और मराठी देवनागरी लिपि में लिखी जाती हैं".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "देवनागरी लिपि की प्रमुख भाषाओं वाला वाक्य बनाएँ",
  "prompt_en": "Build the sentence on languages using Devanagari",
  "grammar_formula": "भाषा-सूची (हिंदी संस्कृत नेपाली और मराठी) + अधिकरण (देवनागरी लिपि में) + क्रिया",
  "tokens": [
    "हिंदी",
    "संस्कृत",
    "नेपाली",
    "और",
    "मराठी",
    "देवनागरी",
    "लिपि",
    "में",
    "लिखी",
    "जाती",
    "हैं"
  ],
  "distractors": [
    "रोमन",
    "तमिल"
  ],
  "correct_sentence": "हिंदी संस्कृत नेपाली और मराठी देवनागरी लिपि में लिखी जाती हैं",
  "pronunciation_hi": "हिं-दी सं-स्कृ-त ने-पा-ली औ-र म-रा-ठी दे-व-ना-ग-री लि-पि में लि-खी जा-ती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'कहानी "बहादुर" के झूठे आरोप वाला मुख्य वाक्य सही क्रम में जोड़ें:',
    'Assemble the key sentence about the false accusation against Bahadur:',
    NULL, NULL,
    '"रिश्तेदार ने" से आरंभ कर "आरोप लगाया" पर समाप्त करें।', 'Start with "रिश्तेदार ने" and end with "आरोप लगाया".',
    'सही क्रम: "रिश्तेदार ने बहादुर पर ग्यारह रुपये चोरी का झूठा आरोप लगाया"।', 'Exact sentence: "रिश्तेदार ने बहादुर पर ग्यारह रुपये चोरी का झूठा आरोप लगाया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बहादुर पर लगे झूठे इल्ज़ाम का वाक्य बनाएँ",
  "prompt_en": "Build the sentence on the false accusation",
  "grammar_formula": "कर्ता (रिश्तेदार ने) + अधिकरण (बहादुर पर) + कर्म (ग्यारह रुपये चोरी का झूठा आरोप) + क्रिया",
  "tokens": [
    "रिश्तेदार",
    "ने",
    "बहादुर",
    "पर",
    "ग्यारह",
    "रुपये",
    "चोरी",
    "का",
    "झूठा",
    "आरोप",
    "लगाया"
  ],
  "distractors": [
    "दो",
    "सच्चा"
  ],
  "correct_sentence": "रिश्तेदार ने बहादुर पर ग्यारह रुपये चोरी का झूठा आरोप लगाया",
  "pronunciation_hi": "रिश्-ते-दार ने ब-हा-दुर पर ग्या-रह रु-प-ये चो-री का झू-ठा आ-रोप ल-गा-या"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'प्रश्न "बहादुर बिना अपना सामान लिए चुपचाप घर छोड़कर क्यों चला गया?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2 marks BSEB answer for "Why did Bahadur silently leave without taking his belongings?"',
    NULL, NULL,
    'निरंतर मारपीट, 11 रुपये का झूठा चोरी-आरोप, लेखक का थप्पड़ और अपने स्वाभिमान व निर्दोषता का प्रमाण खोजें।', 'Look for repeated abuse, the false Rs. 11 theft charge, and leaving belongings to prove his innocence.',
    'लगातार मारपीट, 11 रुपये की झूठी चोरी के आरोप और लेखक के थप्पड़ से बहादुर का स्वाभिमान टूट गया; अपना सामान व वेतन छोड़कर उसने अपनी निर्दोषता और आत्मसम्मान सिद्ध कर दिया।', 'Abuse and the false Rs. 11 blame crushed his trust; leaving everything behind silently proved his honesty and dignity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: बहादुर का स्वाभिमानी पलायन (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Bahadur’s Dignified Departure (2 Marks)",
  "prompt_hi": "कौन-सा उत्तर अमरकांत की कहानी के मर्म के अनुसार पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Which answer captures the core of Amarkant’s story for 2/2 marks?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि उसने सचमुच 11 रुपये चुरा लिए थे और पुलिस से बचने के लिए जल्दबाजी में सामान भूल गया।",
      "label_en": "Because he had really stolen Rs. 11 and forgot his items while fleeing the police."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि उसे दूसरे शहर में अधिक वेतन वाली बड़ी नौकरी मिल गई थी।",
      "label_en": "Because he had received a higher-paying job offer in another city."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि उसकी माँ स्वयं आकर उसे वापस नेपाल ले गई थीं।",
      "label_en": "Because his mother personally came to take him back to Nepal."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "किशोर-निर्मला की मारपीट, 11 रुपये की झूठी चोरी के इल्ज़ाम और लेखक के थप्पड़ से उसका स्वाभिमान आहत हुआ; सामान छोड़कर उसने अपनी ईमानदारी सिद्ध की।",
      "label_en": "Humiliated by abuse, the false Rs. 11 blame, and the narrator’s slap, he left all belongings behind to prove his honesty and self-respect."
    }
  ],
  "correct_choice_id": "c4"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'दक्षिण में नागरी का नाम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'दक्षिण भारत (विशेषतः विजयनगर) में नागरी लिपि को किस नाम से जाना जाता था?',
    'By what name was Nagari script known in South India (especially Vijayanagara)?',
    $json$[{"key":"A","text_hi":"शारदा लिपि","text_en":"Sharada script"},{"key":"B","text_hi":"खरोष्ठी लिपि","text_en":"Kharosthi script"},{"key":"C","text_hi":"कुटिल लिपि","text_en":"Kutila script"},{"key":"D","text_hi":"नंदिनागरी लिपि","text_en":"Nandinagari script"}]$json$::jsonb, 'D',
    'नागरी शब्द के आगे "नंदि" जुड़कर बना ऐतिहासिक नाम।', 'Historical name combining "Nandi" with "Nagari".',
    'दक्षिण भारत में विजयनगर के शासकों के लेखों में नागरी लिपि को "नंदिनागरी" कहा गया है।', 'In South India, Nagari was known as Nandinagari.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'बेतमा दानपत्र वर्ष', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'इंदौर के पास मिला प्रसिद्ध "बेतमा दानपत्र" किस वर्ष का है?',
    'To which year does the famous Betma copperplate grant near Indore belong?',
    $json$[{"key":"A","text_hi":"1010 ई.","text_en":"1010 CE"},{"key":"B","text_hi":"1020 ई.","text_en":"1020 CE"},{"key":"C","text_hi":"1030 ई.","text_en":"1030 CE"},{"key":"D","text_hi":"1040 ई.","text_en":"1040 CE"}]$json$::jsonb, 'B',
    'ग्यारहवीं सदी के बीसवें वर्ष का ताम्रपत्र।', 'Twentieth year of the 11th century CE.',
    'बेतमा दानपत्र 1020 ई. का प्रामाणिक नागरी ताम्रपत्र है।', 'The Betma copperplate grant dates to 1020 CE.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'दोहाकोश के रचयिता', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"नागरी लिपि" पाठ में उल्लिखित हिंदी के आदि कवि "सरहपाद" की प्रसिद्ध रचना कौन-सी है?',
    'Which famous work of early Hindi poet Sarahapada is cited in "Nagari Lipi"?',
    $json$[{"key":"A","text_hi":"दोहाकोश","text_en":"Dohakosh"},{"key":"B","text_hi":"पृथ्वीराज रासो","text_en":"Prithviraj Raso"},{"key":"C","text_hi":"बीजक","text_en":"Bijak"},{"key":"D","text_hi":"पद्मावत","text_en":"Padmavat"}]$json$::jsonb, 'A',
    'दोहों के संग्रह के अर्थ वाला 8वीं सदी का ग्रंथ।', 'An 8th-century treasury of couplets (Dohas).',
    'आठवीं सदी के आदि कवि सरहपाद की प्रसिद्ध रचना "दोहाकोश" है।', 'Sarahapada authored the celebrated Dohakosh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'अकबर का सिक्का', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    'किस मुगल शासक ने अपने सिक्के पर राम-सीता की आकृति और नागरी में "रामसीया" अंकित करवाया था?',
    'Which Mughal ruler issued a coin bearing Ram-Sita and "Ram-Siya" in Nagari script?',
    $json$[{"key":"A","text_hi":"बाबर","text_en":"Babur"},{"key":"B","text_hi":"जहाँगीर","text_en":"Jahangir"},{"key":"C","text_hi":"अकबर","text_en":"Akbar"},{"key":"D","text_hi":"शाहजहाँ","text_en":"Shah Jahan"}]$json$::jsonb, 'C',
    'सुलह-ए-कुल और सांस्कृतिक समन्वय के लिए प्रसिद्ध मुगल सम्राट।', 'The Mughal emperor famed for cultural syncretism.',
    'बादशाह अकबर ने राम-सीता की आकृति और नागरी लिपि में "रामसीया" अंकित सिक्का चलवाया था।', 'Emperor Akbar issued the celebrated Ram-Siya Nagari coin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'बहादुर का मूल स्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'अमरकांत की कहानी का पात्र "बहादुर" कहाँ से भागकर आया था?',
    'From where had "Bahadur" run away in Amarkant’s story?',
    $json$[{"key":"A","text_hi":"भूटान से","text_en":"From Bhutan"},{"key":"B","text_hi":"नेपाल से","text_en":"From Nepal"},{"key":"C","text_hi":"असम से","text_en":"From Assam"},{"key":"D","text_hi":"उत्तराखंड से","text_en":"From Uttarakhand"}]$json$::jsonb, 'B',
    'बिहार की उत्तरी सीमा से सटा पहाड़ी पड़ोसी देश।', 'The mountainous neighbouring country bordering northern Bihar.',
    'दिल बहादुर नेपाल (नेपाल-बिहार सीमा) से भागकर गोरखपुर होते हुए लेखक के घर आया था।', 'Dil Bahadur fled from Nepal near the Bihar border.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'बहादुर पर झूठा आरोप', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'लेखक के रिश्तेदार ने बहादुर पर कितने रुपये की चोरी का झूठा इल्ज़ाम लगाया था?',
    'For how many rupees did the narrator’s relative falsely accuse Bahadur of theft?',
    $json$[{"key":"A","text_hi":"2 रुपये","text_en":"Rs. 2"},{"key":"B","text_hi":"21 रुपये","text_en":"Rs. 21"},{"key":"C","text_hi":"11 रुपये","text_en":"Rs. 11"},{"key":"D","text_hi":"50 रुपये","text_en":"Rs. 50"}]$json$::jsonb, 'C',
    'दस से एक अधिक राशि जिसे खोने का प्रपंच रिश्तेदार की पत्नी ने रचा।', 'One more than ten rupees claimed missing by the relative’s wife.',
    'रिश्तेदार ने बहादुर पर ग्यारह (11) रुपये की चोरी का झूठा इल्ज़ाम लगाया था।', 'Bahadur was falsely accused of stealing eleven rupees.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'माँ के घर से ली गई राशि', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2023',
    'घर से भागते समय बहादुर ने अपनी माँ के घी की हँडिया से कितने रुपये निकाले थे?',
    'How much money did Bahadur take from his mother’s ghee pot while running away from home?',
    $json$[{"key":"A","text_hi":"2 रुपये","text_en":"Rs. 2"},{"key":"B","text_hi":"5 रुपये","text_en":"Rs. 5"},{"key":"C","text_hi":"11 रुपये","text_en":"Rs. 11"},{"key":"D","text_hi":"10 रुपये","text_en":"Rs. 10"}]$json$::jsonb, 'A',
    'बहुत छोटी-सी राशि जिसे लेकर वह बस-अड्डे पहुँचा था।', 'A tiny two-rupee sum taken before heading to the bus stand.',
    'माँ की पिटाई से आहत होकर बहादुर ने घी की हँडिया से केवल दो (2) रुपये निकाले थे।', 'Bahadur took only Rs. 2 from his mother’s ghee pot.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'अमरकांत की रचनाएँ', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2022',
    'निम्नलिखित में से किस उपन्यास पर अमरकांत को साहित्य अकादमी पुरस्कार मिला था?',
    'For which novel did Amarkant receive the Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"सूखा पत्ता","text_en":"Sukha Patta"},{"key":"B","text_hi":"आकाश पक्षी","text_en":"Aakash Pakshi"},{"key":"C","text_hi":"वानर सेना","text_en":"Vanar Sena"},{"key":"D","text_hi":"इन हथियारों से","text_en":"In Hathiyaron Se"}]$json$::jsonb, 'D',
    '1942 के स्वतंत्रता संग्राम की पृष्ठभूमि पर रचित प्रसिद्ध उपन्यास।', 'His acclaimed novel set against the 1942 freedom movement.',
    'अमरकांत को उनके प्रसिद्ध उपन्यास "इन हथियारों से" पर साहित्य अकादमी पुरस्कार प्राप्त हुआ था।', 'Amarkant won the Sahitya Akademi Award for In Hathiyaron Se.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'Exam Pool: ग्वालियर प्रशस्ति भाषा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'गुर्जर-प्रतिहार शासक मिहिरभोज की "ग्वालियर प्रशस्ति" किस भाषा में लिखी गई है?',
    'In which language is Gurjara-Pratihara king Mihirbhoja’s Gwalior Prasasti written?',
    $json$[{"key":"A","text_hi":"प्राकृत","text_en":"Prakrit"},{"key":"B","text_hi":"अपभ्रंश","text_en":"Apabhramsha"},{"key":"C","text_hi":"संस्कृत","text_en":"Sanskrit"},{"key":"D","text_hi":"हिंदी","text_en":"Hindi"}]$json$::jsonb, 'C',
    'शास्त्रीय प्राचीन भारतीय भाषा जिसमें नागरी लिपि का प्रयोग हुआ।', 'The classical Indian language inscribed in early Nagari.',
    'मिहिरभोज की ग्वालियर प्रशस्ति संस्कृत भाषा (नागरी लिपि) में लिखी गई है।', 'Mihirbhoja’s Gwalior Prasasti is written in Sanskrit.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'Exam Pool: गुप्त शासक "देव"', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'गुणाकर मुले के अनुसार किस गुप्त शासक का व्यक्तिगत नाम "देव" था और पटना को "देवनगर" कहा जाता था?',
    'According to Gunakar Muley, which Gupta ruler’s personal name was "Deva" with Patna as "Devnagar"?',
    $json$[{"key":"A","text_hi":"समुद्रगुप्त","text_en":"Samudragupta"},{"key":"B","text_hi":"कुमारगुप्त","text_en":"Kumaragupta"},{"key":"C","text_hi":"स्कंदगुप्त","text_en":"Skandagupta"},{"key":"D","text_hi":"चंद्रगुप्त द्वितीय (विक्रमादित्य)","text_en":"Chandragupta II (Vikramaditya)"}]$json$::jsonb, 'D',
    'विक्रमादित्य उपाधि धारण करने वाले महान गुप्त सम्राट।', 'The celebrated Gupta emperor bearing the title Vikramaditya.',
    'चंद्रगुप्त द्वितीय (विक्रमादित्य) का व्यक्तिगत नाम "देव" था और उनकी राजधानी पटना "देवनगर" कहलाती थी।', 'Chandragupta II (Vikramaditya) was personally named "Deva".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'Exam Pool: किशोर की भूमिका', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"बहादुर" कहानी में लेखक के बिगड़े हुए बेटे का नाम क्या था जो बहादुर से जूते पॉलिश करवाता और मारपीट करता था?',
    'What was the name of the narrator’s spoilt son who forced Bahadur to polish his shoes and beat him?',
    $json$[{"key":"A","text_hi":"मदन","text_en":"Madan"},{"key":"B","text_hi":"किशोर","text_en":"Kishore"},{"key":"C","text_hi":"कासू","text_en":"Kasu"},{"key":"D","text_hi":"संतू","text_en":"Santu"}]$json$::jsonb, 'B',
    'वह अपनी साइकिल साफ न होने पर "सूँअर का बच्चा" कहकर गाली देता था।', 'He abused Bahadur over polishing shoes and cleaning his bicycle.',
    'कहानी में लेखक के बेटे का नाम किशोर था, जिसके अत्याचार से बहादुर बेहद दुखी रहता था।', 'Kishore was the narrator’s spoilt, abusive son.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'Exam Pool: मूल पुस्तक स्रोत', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2021',
    'गुणाकर मुले का निबंध "नागरी लिपि" उनकी किस प्रसिद्ध पुस्तक से संकलित है?',
    'From which famous book by Gunakar Muley is the essay "Nagari Lipi" excerpted?',
    $json$[{"key":"A","text_hi":"भारतीय लिपियों की कहानी","text_en":"Bharatiya Lipiyon Ki Kahani"},{"key":"B","text_hi":"अक्षरों की कहानी","text_en":"Aksharon Ki Kahani"},{"key":"C","text_hi":"नक्षत्र लोक","text_en":"Nakshatra Lok"},{"key":"D","text_hi":"भारत: इतिहास और संस्कृति","text_en":"Bharat: Itihas aur Sanskriti"}]$json$::jsonb, 'A',
    'इस पुस्तक के शीर्षक में ही "लिपियों" शब्द निहित है।', 'The book’s title explicitly mentions Indian scripts (*Lipiyan*).',
    '"नागरी लिपि" निबंध गुणाकर मुले की प्रसिद्ध पुस्तक "भारतीय लिपियों की कहानी" से लिया गया है।', 'Nagari Lipi is drawn from Bharatiya Lipiyon Ki Kahani.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'नागरी को "देवनागरी" क्यों कहते हैं? पाठ के आधार पर दो प्रमुख मत स्पष्ट कीजिए।',
    'Why is Nagari called "Devanagari"? Explain any two major theories from the essay.',
    NULL, NULL,
    'काशी/पटना (देवनगर) और गुजरात के नागर ब्राह्मण — किन्हीं दो मतों को स्पष्ट लिखें।', 'Clearly explain two theories such as Devnagar (Patna/Kashi) and Nagar Brahmins of Gujarat.',
    NULL, NULL,
    'गुणाकर मुले के निबंध *नागरी लिपि* के अनुसार नागरी को **देवनागरी** कहे जाने के पीछे प्रमुख मत निम्नलिखित हैं:
1. **देवनगर (पटना / काशी) से संबंध:** गुप्त सम्राट **चंद्रगुप्त द्वितीय (विक्रमादित्य)** का व्यक्तिगत नाम **"देव"** था और उनकी राजधानी **पाटलिपुत्र (पटना)** को **देवनगर** कहा जाता था (एक अन्य मत के अनुसार **काशी** को भी देवनगर कहा जाता था)। इसी देवनगर में प्रयुक्त लिपि "देवनागरी" कहलाई।
2. **नागर ब्राह्मण एवं नागर शैली:** एक मत के अनुसार गुजरात के **नागर ब्राह्मणों** द्वारा प्रयोग किए जाने तथा उत्तर भारत के बड़े नगरों (स्थापत्य की नागर शैली) से जुड़े होने के कारण इसे नागरी/देवनागरी नाम मिला।', 'Per Gunakar Muley’s *Nagari Lipi*, two key theories explain the name **Devanagari**:
1. **Link with Devnagar (Patna/Kashi):** Gupta emperor **Chandragupta II** was personally called **"Deva"**, and his capital **Patna** (and alternatively sacred **Kashi**) was revered as **Devnagar** — hence its script became Devanagari.
2. **Nagar Brahmins & Urban Nagara Tradition:** Another view connects it to **Nagar Brahmins** of Gujarat and North India’s classical **Nagara** urban cultural style.',
    $json$[{"cue_hi":"चंद्रगुप्त द्वितीय (\"देव\") -> पटना (देवनगर) या काशी (देवनगर)","cue_en":"Chandragupta II (\"Deva\") -> Patna/Kashi as Devnagar"},{"cue_hi":"गुजरात के नागर ब्राह्मण व उत्तर भारत की नागर शैली","cue_en":"Nagar Brahmins of Gujarat & Nagara style"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"देवनगर (पटना/चंद्रगुप्त द्वितीय या काशी) के मत की सटीक व्याख्या","criterion_en":"Explaining the Devnagar (Patna/Kashi) theory accurately"},{"step_no":2,"marks":1,"criterion_hi":"नागर ब्राह्मण या नागर शैली के दूसरे मत का स्पष्ट उल्लेख","criterion_en":"Presenting the Nagar Brahmin / Nagara style theory clearly"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0004-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch4', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'अमरकांत की कहानी के आधार पर "बहादुर" का चरित्र-चित्रण कीजिए और बताइए कि उसके पलायन से परिवार को पश्चाताप क्यों हुआ?',
    'Write a character sketch of "Bahadur" based on Amarkant’s story and explain why his departure filled the family with remorse.',
    NULL, NULL,
    'चार बिंदुओं में उत्तर लिखें: परिचय व हुलिया, परिश्रमी व हँसमुख स्वभाव, ईमानदारी व स्वाभिमान, तथा पलायन व परिवार का पश्चाताप।', 'Structure in 4 points: Introduction, Hardworking & Cheerful Nature, Integrity & Self-Respect, and Departure/Family Remorse.',
    NULL, NULL,
    '**दिल बहादुर** (बहादुर) अमरकांत की प्रसिद्ध कहानी *बहादुर* का केंद्रीय पात्र है, जो नेपाल-बिहार सीमा से आया 12–13 वर्षीय संवेदनशील पहाड़ी बालक है। उसके चरित्र की प्रमुख विशेषताएँ इस प्रकार हैं:
1. **निश्छल एवं हँसमुख स्वभाव:** गोरे रंग, चपटे मुँह और ठिगने-चकइठ शरीर वाला बहादुर अत्यंत सरल और हँसमुख है। वह काम करते हुए मधुर पहाड़ी गीत गुनगुनाता है और केवल थोड़े-से आत्मीय स्नेह का भूखा है।
2. **अथक परिश्रमी एवं कर्मठ:** वह सवेरे से रात तक पूरे घर की सफ़ाई, बाज़ार, बर्तन और किशोर के जूते-साइकिल तक का काम बिना शिकायत किए निपटाता है। निर्मला द्वारा उसके नाम से "दिल" उड़ा देने पर भी वह सेवा में कोई कमी नहीं छोड़ता।
3. **अत्यंत ईमानदार एवं स्वाभिमानी:** जब रिश्तेदार उस पर **11 रुपये** की झूठी चोरी का इल्ज़ाम मढ़ते हैं और लेखक भी उसे थप्पड़ मारते हैं, तो उसका कोमल स्वाभिमान चूर-चूर हो जाता है। सिलबट्टा टूटने के बाद वह बिना अपना जूता, बिस्तर, कपड़े और वेतन लिए चुपचाप घर छोड़कर चला जाता है।
4. **परिवार के पश्चाताप का कारण:** बहादुर द्वारा एक भी चीज़ न ले जाना उसकी सच्ची ईमानदारी का जीवंत प्रमाण था। उसके जाते ही लेखक, निर्मला और किशोर को अपने क्रूर व्यवहार पर गहरा **पश्चाताप** हुआ — उन्हें लगा कि झूठी शान के अहंकार में उन्होंने एक निश्छल व वफ़ादार बालक के साथ घोर अन्याय किया।', '**Dil Bahadur** is the central figure of Amarkant’s story *Bahadur* — a 12–13 year old Nepali hill boy whose quiet nobility exposes middle-class callousness:
1. **Innocent and Cheerful:** Sturdy and fair, Bahadur hums mountain songs while working and craves nothing more than simple human warmth.
2. **Tireless Worker:** From dawn to night he cheerfully manages every household chore despite Nirmala dropping "Dil" from his name and Kishore mistreating him.
3. **Honest and Self-Respecting:** Framed for stealing **Rs. 11** by a relative and slapped by the narrator, his spirit breaks; after accidentally breaking the grinding stone, he leaves silently without his shoes, bedding, clothes, or wages.
4. **Why the Family Repents:** Leaving everything behind proves his absolute honesty and strips away the family’s false respectability, plunging the narrator and Nirmala into bitter **remorse**.',
    $json$[{"cue_hi":"12–13 वर्ष का हँसमुख पहाड़ी लड़का (नेपाल-बिहार सीमा)","cue_en":"12–13 yr old cheerful Nepali border boy"},{"cue_hi":"अथक परिश्रमी — सुबह से रात तक घर का सारा काम","cue_en":"Tireless worker handling every chore"},{"cue_hi":"11 रुपये की झूठी चोरी व थप्पड़ से आहत स्वाभिमान","cue_en":"Wounded dignity from Rs. 11 fake charge & slap"},{"cue_hi":"बिना सामान व वेतन लिए पलायन -> परिवार को गहरा पश्चाताप","cue_en":"Leaves belongings behind -> family’s deep remorse"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"बहादुर का संक्षिप्त परिचय, हुलिया व हँसमुख स्वभाव","criterion_en":"Introduction, appearance, and cheerful disposition"},{"step_no":2,"marks":1.5,"criterion_hi":"अथक परिश्रम व निर्मला-किशोर के व्यवहार का उल्लेख","criterion_en":"Highlighting diligence amid Nirmala and Kishore’s mistreatment"},{"step_no":3,"marks":1.5,"criterion_hi":"11 रुपये के झूठे आरोप, स्वाभिमान व बिना सामान लिए पलायन का विश्लेषण","criterion_en":"Analyzing Rs. 11 frame-up, dignity, and empty-handed exit"},{"step_no":4,"marks":1,"criterion_hi":"परिवार के पश्चाताप व कहानी के नैतिक संदेश का निष्कर्ष","criterion_en":"Explaining the family’s remorse and concluding moral"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-10-MIL-HI-CH5 — Parampara ka Mulyankan (Ramvilas Sharma) & Jit-Jit Main Nirkhat Hoon (Pt. Birju Maharaj)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: परंपरा का मूल्यांकन + जित-जित मैं निरखत हूँ",
  "title_en": "30-Second Mindmap: Ramvilas Sharma & Pt. Birju Maharaj",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin5-root",
    "label_hi": "साहित्य-परंपरा एवं कथक-साधना",
    "label_en": "Literary Tradition & Kathak Mastery",
    "subtitle_hi": "गोधूलि-2, गद्य 7–8 · रामविलास शर्मा एवं पं. बिरजू महाराज",
    "subtitle_en": "Godhuli-2, Prose 7–8 · Ramvilas Sharma & Birju Maharaj"
  },
  "branches": [
    {
      "id": "hin5-b1",
      "label_hi": "1. रामविलास शर्मा व परंपरा",
      "label_en": "1. Ramvilas Sharma & Tradition",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin5-b1a",
          "label_hi": "जन्म: 10 अक्टूबर 1912 (उन्नाव, उ.प्र.) | \"निराला की साहित्य साधना\" (साहित्य अकादमी)",
          "label_en": "Born: 10 Oct 1912 (Unnao, UP) | Sahitya Akademi for Nirala biog."
        },
        {
          "id": "hin5-b1b",
          "label_hi": "युग-परिवर्तनकारी क्रांतिकारी साहित्यकारों के लिए परंपरा का ज्ञान अनिवार्य",
          "label_en": "Revolutionary writers who transform eras need deep knowledge of tradition"
        }
      ]
    },
    {
      "id": "hin5-b2",
      "label_hi": "2. सापेक्ष स्वाधीनता व विश्व-साहित्य",
      "label_en": "2. Relative Autonomy & World Classics",
      "color": "#047857",
      "children": [
        {
          "id": "hin5-b2a",
          "label_hi": "साहित्य की सापेक्ष स्वाधीनता: शेक्सपियर, एथेंस, होमर, व्यास-वाल्मीकि आज भी जीवंत",
          "label_en": "Art transcends its era: Shakespeare, Athens, Homer, Vyasa & Valmiki endure"
        },
        {
          "id": "hin5-b2b",
          "label_hi": "समाजवादी व्यवस्था में परंपरा का पूर्ण ज्ञान व भारत की बहुजातीय सांस्कृतिक एकता",
          "label_en": "Socialist order & India’s multi-ethnic cultural unity via literature"
        }
      ]
    },
    {
      "id": "hin5-b3",
      "label_hi": "3. पं. बिरजू महाराज (लखनऊ घराना)",
      "label_en": "3. Pt. Birju Maharaj (Lucknow Gharana)",
      "color": "#B45309",
      "children": [
        {
          "id": "hin5-b3a",
          "label_hi": "जन्म: 4 फरवरी 1938 (लखनऊ) | 7वीं पीढ़ी के कथक नर्तक | साक्षात्कारकर्ता: रश्मि वाजपेयी",
          "label_en": "Born: 4 Feb 1938 (Lucknow) | 7th generation Kathak | Interviewer: Rashmi Vajpeyi"
        },
        {
          "id": "hin5-b3b",
          "label_hi": "पिता व गुरु: अच्छन महाराज (निधन जब बिरजू साढ़े नौ साल के थे) | चाचा: शंभू व लच्छू महाराज",
          "label_en": "Father/Guru: Achchan Maharaj (died when Birju was 9.5) | Uncles: Shambhu & Lachhu"
        }
      ]
    },
    {
      "id": "hin5-b4",
      "label_hi": "4. गंडा, अम्मा व अकादमी पुरस्कार",
      "label_en": "4. Ganda, Amma & Awards",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin5-b4a",
          "label_hi": "गंडा बाँधने पर दो प्रोग्राम से कमाए 500 रुपये पिता को नज़राना दिया",
          "label_en": "Paid Rs. 500 earned from two shows as Guru-dakshina for his Ganda ceremony"
        },
        {
          "id": "hin5-b4b",
          "label_hi": "अम्मा सबसे बड़ी जज (गुरुआइन) | 27 वर्ष में संगीत नाटक अकादमी अवार्ड",
          "label_en": "Amma was his supreme judge | Sangeet Natak Akademi Award at age 27"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin5-sec1",
    "order": 1,
    "heading_hi": "1. डॉ. रामविलास शर्मा एवं पं. बिरजू महाराज का जीवन-परिचय व कालक्रम",
    "heading_en": "1. Biographies & Chronology of Dr. Ramvilas Sharma & Pt. Birju Maharaj",
    "analogy_hi": "एक महान वृक्ष की नई टहनियाँ तभी आकाश छू सकती हैं जब उसकी जड़ें धरती की पुरानी मिट्टी में मज़बूती से जमी हों। **डॉ. रामविलास शर्मा** साहित्य में यही बात परंपरा के लिए सिद्ध करते हैं, और **पं. बिरजू महाराज** लखनऊ घराने की सात पीढ़ियों की कथक परंपरा को अपने नृत्य में जीवित कर उसका साक्षात् प्रमाण देते हैं!",
    "analogy_en": "New branches touch the sky only when roots hold deep soil. **Dr. Ramvilas Sharma** proves this principle for literary tradition, while **Pt. Birju Maharaj** embodies seven generations of Lucknow Gharana Kathak mastery.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "डॉ. रामविलास शर्मा (1912–2000) एवं पं. बिरजू महाराज (1938–2022) — प्रमुख कालक्रम",
      "title_en": "Dr. Ramvilas Sharma & Pt. Birju Maharaj — Key Life Milestones",
      "caption_hi": "BSEB मैट्रिक परीक्षा में सर्वाधिक पूछे जाने वाले वर्ष एवं पुरस्कार",
      "caption_en": "High-yield dates and awards tested in BSEB Matric OMR",
      "events": [
        {
          "year": "10 अक्टूबर 1912",
          "title_hi": "डॉ. रामविलास शर्मा का जन्म (ऊँचगाँव सानी, उन्नाव, उ.प्र.)",
          "title_en": "Birth of Dr. Ramvilas Sharma (Unnao, UP)",
          "detail_hi": "लखनऊ वि.वि. से अंग्रेज़ी में एम.ए. व पीएच.डी.; बलवंत राजपूत कॉलेज (आगरा) में अध्यापन।",
          "detail_en": "M.A. & Ph.D. in English from Lucknow University; premier Marxist Hindi critic.",
          "highlight": true
        },
        {
          "year": "4 फरवरी 1938",
          "title_hi": "पं. बिरजू महाराज का जन्म (लखनऊ, जफरीन अस्पताल)",
          "title_en": "Birth of Pt. Birju Maharaj (Lucknow)",
          "detail_hi": "बसंत पंचमी के एक दिन पहले, शुक्रवार सुबह 8 बजे; मूल नाम बृजमोहन मिश्र; लखनऊ घराने की 7वीं पीढ़ी।",
          "detail_en": "Born a day before Basant Panchami; 7th generation of Lucknow Kathak Gharana.",
          "highlight": true
        },
        {
          "year": "1947 (आयु 9.5 वर्ष)",
          "title_hi": "पिता अच्छन महाराज का निधन (54 वर्ष की आयु में)",
          "title_en": "Passing of Father & Guru Achchan Maharaj",
          "detail_hi": "मृत्यु से पूर्व बिरजू को गंडा बाँधा; बिरजू ने दो प्रोग्राम से 500 रुपये कमाकर नज़राना दिया।",
          "detail_en": "Before passing, tied Birju’s sacred Ganda; Birju offered Rs. 500 earned from two performances."
        },
        {
          "year": "1965 (आयु 27 वर्ष)",
          "title_hi": "पं. बिरजू महाराज को संगीत नाटक अकादमी अवार्ड",
          "title_en": "Sangeet Natak Akademi Award at Age 27",
          "detail_hi": "कम उम्र में राष्ट्रीय सम्मान; बाद में पद्म विभूषण, कालिदास सम्मान व सोवियत लैंड नेहरू पुरस्कार।",
          "detail_en": "Young recipient of national honour; later Padma Vibhushan and Kalidas Samman.",
          "highlight": true
        },
        {
          "year": "1970 / 2000",
          "title_hi": "रामविलास शर्मा को साहित्य अकादमी (निराला की साहित्य साधना) व निधन (30 मई 2000)",
          "title_en": "Sahitya Akademi Award for Ramvilas Sharma & Passing (2000)",
          "detail_hi": "प्रमुख कृतियाँ: परंपरा का मूल्यांकन, प्रेमचंद और उनका युग, भारतेंदु हरिश्चंद्र, भाषा और समाज।",
          "detail_en": "Masterworks: Nirala ki Sahitya Sadhana, Parampara ka Mulyankan, Bhasha aur Samaj."
        }
      ]
    },
    "concept_md_hi": "### भाग क — डॉ. रामविलास शर्मा (परंपरा का मूल्यांकन — निबंध)\n- **जन्म:** **10 अक्टूबर 1912**, ऊँचगाँव सानी, जिला उन्नाव (उ.प्र.) | **निधन:** **30 मई 2000**, दिल्ली।\n- **साहित्य अकादमी पुरस्कार:** ***निराला की साहित्य साधना*** (तीन खण्डों में जीवनी-आलोचना) पर प्राप्त।\n- **प्रमुख रचनाएँ:** *परंपरा का मूल्यांकन* (इसी पुस्तक से पाठ संकलित), *प्रेमचंद और उनका युग*, *भारतेंदु हरिश्चंद्र*, *प्रगतिशील साहित्य की समस्याएँ*, *आस्था और सौंदर्य*, *भाषा और समाज*, *भारत की भाषा समस्या*।\n\n### भाग ख — पं. बिरजू महाराज (जित-जित मैं निरखत हूँ — साक्षात्कार)\n- **विधा व साक्षात्कारकर्ता:** **साक्षात्कार**; इसे बिरजू महाराज की शिष्या एवं *नटरंग* की संपादक **रश्मि वाजपेयी** ने लिया था।\n- **जन्म:** **4 फरवरी 1938**, **लखनऊ** (जफरीन अस्पताल), बसंत पंचमी के एक दिन पूर्व शुक्रवार को।\n- **घराना एवं वंश:** **लखनऊ घराना** (सातवीं पीढ़ी के कथक नर्तक); पिता **अच्छन महाराज** (जगन्नाथ महाराज), चाचा **शंभू महाराज** व **लच्छू महाराज**।\n- **प्रमुख सम्मान:** **27 वर्ष** की उम्र में **संगीत नाटक अकादमी अवार्ड**, पद्म विभूषण, सोवियत लैंड नेहरू पुरस्कार।",
    "concept_md_en": "### Part A — Dr. Ramvilas Sharma (Parampara ka Mulyankan — Essay)\n- **Life:** 10 Oct 1912 (Unnao, UP) — 30 May 2000 (Delhi).\n- **Award:** Sahitya Akademi Award for *Nirala ki Sahitya Sadhana*.\n\n### Part B — Pt. Birju Maharaj (Jit-Jit Main Nirkhat Hoon — Interview)\n- **Genre & Interviewer:** Interview conducted by his disciple **Rashmi Vajpeyi** (editor of *Natrang*).\n- **Life:** Born 4 Feb 1938 in Lucknow; 7th generation of Lucknow Kathak Gharana; Sangeet Natak Akademi Award at age 27.",
    "exam_tip_hi": "BSEB OMR के दो अचूक तथ्य: **\"जित-जित मैं निरखत हूँ\"** पाठ की विधा **साक्षात्कार** है (साक्षात्कारकर्ता: **रश्मि वाजपेयी**), और बिरजू महाराज को संगीत नाटक अकादमी अवार्ड **27 साल** की उम्र में मिला था!",
    "exam_tip_en": "Two staple OMR facts: *Jit-Jit Main Nirkhat Hoon* is an **Interview** by **Rashmi Vajpeyi**, and Birju Maharaj won the Sangeet Natak Akademi Award at age **27**.",
    "glossary_terms": [
      {
        "term_hi": "साक्षात्कार",
        "term_en": "Interview (Literary Genre)",
        "pronunciation_hi": "सा-क्षात्-कार",
        "definition_hi": "प्रश्नोत्तर शैली में किसी महान व्यक्तित्व के जीवन, कला और विचारों का प्रामाणिक संकलन।",
        "definition_en": "Question-and-answer literary portrait capturing an eminent artist’s life and thoughts."
      },
      {
        "term_hi": "सापेक्ष स्वाधीनता",
        "term_en": "Relative Autonomy",
        "pronunciation_hi": "सा-पे-क्ष स्वा-धी-न-ता",
        "definition_hi": "साहित्य का केवल आर्थिक ढाँचे का यांत्रिक प्रतिबिंब न होकर अपनी स्वतंत्र कलात्मक जीवंतता रखना।",
        "definition_en": "Literature’s enduring aesthetic vitality independent of passing economic systems."
      }
    ],
    "quick_check": {
      "q_hi": "पं. बिरजू महाराज का साक्षात्कार किसने लिया था और वे लखनऊ घराने की किस पीढ़ी के कलाकार थे?",
      "q_en": "Who interviewed Pt. Birju Maharaj, and which generation of the Lucknow Gharana did he represent?",
      "answer_hi": "साक्षात्कारकर्ता: **रश्मि वाजपेयी** | पीढ़ी: लखनऊ घराने की **सातवीं पीढ़ी**।",
      "answer_en": "Interviewer: **Rashmi Vajpeyi** | Generation: **7th generation** of Lucknow Gharana."
    }
  },
  {
    "id": "hin5-sec2",
    "order": 2,
    "heading_hi": "2. परंपरा का मूल्यांकन: साहित्य की सापेक्ष स्वाधीनता, विश्व-संदर्भ व सांस्कृतिक एकता",
    "heading_en": "2. Evaluating Tradition: Relative Autonomy of Literature, World Classics & Cultural Unity",
    "analogy_hi": "मोबाइल का पुराना मॉडल 2 साल में बेकार हो जाता है, पर **वाल्मीकि की रामायण, व्यास का महाभारत और शेक्सपियर के नाटक** सदियाँ बीतने पर भी पुराने नहीं पड़ते! डॉ. रामविलास शर्मा इसी सत्य को **\"साहित्य की सापेक्ष स्वाधीनता\"** कहते हैं — साहित्य युग बदल जाने पर भी मानव-हृदय को छूता रहता है।",
    "analogy_en": "Old phone models become obsolete in two years, yet **Valmiki, Vyasa, Homer, and Shakespeare** stay timeless across centuries — this is what Dr. Ramvilas Sharma calls the **relative autonomy of literature**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "परंपरा का मूल्यांकन — प्रमुख सिद्धांत एवं विश्व-साहित्यिक उदाहरण",
      "title_en": "Parampara ka Mulyankan — Core Principles & World Literary Examples",
      "caption_hi": "बोर्ड परीक्षा के 2M, 5M और OMR प्रश्नों की संपूर्ण कुंजी",
      "caption_en": "Master key for 2M, 5M, and OMR questions from Prose 7",
      "headers_hi": [
        "सिद्धांत / बिंदु",
        "निबंध का तर्क व उदाहरण",
        "बोर्ड प्रश्न संभावित रूप"
      ],
      "headers_en": [
        "Principle",
        "Argument & Examples in Essay",
        "Likely Board Question"
      ],
      "rows": [
        {
          "cells_hi": [
            "परंपरा का ज्ञान किसे आवश्यक?",
            "जो लोग साहित्य में युग-परिवर्तन करना चाहते हैं, लकीर के फकीर नहीं हैं और क्रांतिकारी साहित्य की रचना करना चाहते हैं।",
            "परंपरा का ज्ञान किनके लिए सबसे ज्यादा आवश्यक है और क्यों? (2M)"
          ],
          "cells_en": [
            "Who needs tradition most?",
            "Writers who refuse blind imitation and seek revolutionary, era-changing literature.",
            "Who needs knowledge of tradition most and why? (2M)"
          ]
        },
        {
          "cells_hi": [
            "साहित्य की सापेक्ष स्वाधीनता",
            "साहित्य मनुष्य के संपूर्ण जीवन से संबद्ध है; वह केवल आर्थिक परिस्थितियों का यांत्रिक प्रतिबिंब नहीं है।",
            "उदाहरण: गुलाम-प्रथा वाले अमेरिका व प्राचीन एथेंस का साहित्य आज भी सजीव है।"
          ],
          "cells_en": [
            "Relative Autonomy of Art",
            "Literature engages total human life rather than mechanically mirroring economics.",
            "Examples: Ancient Athens, Homer, and Shakespeare remain timeless."
          ]
        },
        {
          "cells_hi": [
            "विश्व-साहित्य के प्रमाण",
            "एथेंस (यूरोप) की प्राचीन कला, शेक्सपियर के नाटक, जारशाही रूस के टॉलस्टॉय-पुश्किन (सोवियत संघ में और अधिक सम्मानित)।",
            "एथेंस किस महादेश में है? -> यूरोप; जारशाही कहाँ थी? -> रूस में।"
          ],
          "cells_en": [
            "World Literature Proofs",
            "Ancient Athens (Europe), Shakespeare, and Tsarist Russia’s Tolstoy/Pushkin honoured even more in USSR.",
            "Continent of Athens -> Europe; Tsardom -> Russia."
          ]
        },
        {
          "cells_hi": [
            "समाजवादी व्यवस्था व परंपरा",
            "साहित्य की परंपरा का पूर्ण ज्ञान केवल समाजवादी व्यवस्था में ही संभव है, क्योंकि वहाँ संस्कृति जनसाधारण तक पहुँचती है।",
            "साहित्य की परंपरा का पूर्ण ज्ञान किस व्यवस्था में संभव है? -> समाजवादी व्यवस्था।"
          ],
          "cells_en": [
            "Socialist Order & Culture",
            "Complete awareness of literary tradition thrives in a socialist order where literacy and culture reach all.",
            "OMR: Which system enables full knowledge of tradition?"
          ]
        },
        {
          "cells_hi": [
            "भारत की बहुजातीय राष्ट्रीयता",
            "व्यास व वाल्मीकि के महाकाव्य तथा भारतीय साहित्य विभिन्न भाषाओं व प्रदेशों को एकता के सूत्र में बाँधते हैं।",
            "भारत की बहुजातीयता में साहित्य की भूमिका (5M प्रश्न)।"
          ],
          "cells_en": [
            "India’s Multi-Ethnic Unity",
            "Vyasa, Valmiki, and regional literatures unite India’s diverse communities into one cultural nation.",
            "Role of literature in Indian national unity (5M)."
          ]
        }
      ]
    },
    "concept_md_hi": "### निबंध के चार सर्वाधिक महत्वपूर्ण वैचारिक बिंदु\n1. **क्रांतिकारी परिवर्तन और परंपरा:** लेखक स्पष्ट करते हैं कि परंपरा की समझ केवल रूढ़िवादियों के लिए नहीं, बल्कि उन **प्रगतिशील व युग-परिवर्तनकारी साहित्यकारों** के लिए सबसे अधिक आवश्यक है जो लकीर के फकीर न बनकर नया रचते हैं। परंपरा के मूल्यांकन से ही हम उपयोगी और अनुपयोगी का विवेक कर पाते हैं।\n2. **मनुष्य के संपूर्ण जीवन से संबंध:** साहित्य केवल राजनीति या अर्थव्यवस्था की छाया नहीं है — वह मनुष्य की संपूर्ण संवेदना, श्रम, संघर्ष और सौंदर्य-बोध की अभिव्यक्ति है। इसीलिए साहित्य के निर्माण में **प्रतिभाशाली मनुष्यों की निर्णायक भूमिका** होती है, यद्यपि उनकी कला का पूर्ण निर्धारण केवल परिस्थितियों से नहीं होता।\n3. **विश्व-संदर्भ:** **एथेंस** की कला पर संपूर्ण यूरोप गर्व करता है; **जारशाही रूस** समाप्त होने के बाद सोवियत समाज में **टॉलस्टॉय और पुश्किन** का सम्मान और बढ़ा; अंग्रेज़ी कवि **लॉर्ड बायरन** और **शेक्सपियर** आज भी प्रासंगिक हैं।\n4. **भारत की अखंड सांस्कृतिक एकता:** भारत की बहुजातीय राष्ट्रीयता की रक्षा में इतिहास और साहित्य (रामायण, महाभारत, भक्तिकाल आदि) की सबसे बड़ी भूमिका है — जब देश में निरक्षरता मिटेगी और समाजवादी संस्कृति फैलेगी, तब साहित्य का नया स्वर्णयुग आएगा।",
    "concept_md_en": "### Four Key Ideas in Ramvilas Sharma’s Essay\n1. **Revolution Requires Tradition:** Innovators who want to change an era need deep critical evaluation of literary heritage to discard the dead and build on the living.\n2. **Relative Autonomy & Talent:** Literature reflects whole human experience; gifted individuals play a decisive role without being mere mechanical outputs of economics.\n3. **Global Evidence:** Ancient Athens, Shakespeare, and Russian classics (Tolstoy, Pushkin) outlive the political systems of their birth.\n4. **Indian Cultural Unity:** Shared literary heritage (Valmiki, Vyasa, Bhakti poets) binds India’s multi-ethnic society together.",
    "exam_tip_hi": "OMR में बार-बार आने वाले 4 तथ्य: **एथेंस = यूरोप महादेश**, **जारशाही = रूस**, **वायरन = अंग्रेज़ी कवि**, और **समाजवादी व्यवस्था** में परंपरा का पूर्ण ज्ञान संभव है।",
    "exam_tip_en": "Four recurring OMR locks: **Athens = Europe**, **Tsardom = Russia**, **Byron = English poet**, **Socialist system**.",
    "glossary_terms": [
      {
        "term_hi": "लकीर का फकीर",
        "term_en": "Blind Imitator of Convention",
        "pronunciation_hi": "ल-कीर का फ़-कीर",
        "definition_hi": "बिना सोचे-समझे पुरानी प्रथाओं या परंपरा का अंधानुकरण करने वाला व्यक्ति।",
        "definition_en": "One who blindly follows outdated customs without critical thought."
      },
      {
        "term_hi": "बहुजातीय राष्ट्रीयता",
        "term_en": "Multi-Ethnic Nationality",
        "pronunciation_hi": "ब-हु-जा-तीय राष्-ट्री-य-ता",
        "definition_hi": "विभिन्न भाषाओं, प्रदेशों और संस्कृतियों से मिलकर बनी अखंड भारतीय राष्ट्रीय एकता।",
        "definition_en": "Composite Indian nationhood uniting diverse linguistic and regional communities."
      }
    ],
    "quick_check": {
      "q_hi": "डॉ. रामविलास शर्मा के अनुसार साहित्य की परंपरा का पूर्ण ज्ञान किस व्यवस्था में संभव है?",
      "q_en": "According to Dr. Ramvilas Sharma, in which system is complete knowledge of literary tradition possible?",
      "answer_hi": "**समाजवादी व्यवस्था** में।",
      "answer_en": "In a **socialist system**."
    }
  },
  {
    "id": "hin5-sec3",
    "order": 3,
    "heading_hi": "3. जित-जित मैं निरखत हूँ: पं. बिरजू महाराज का संघर्ष, गंडा-प्रसंग और कथक साधना",
    "heading_en": "3. Jit-Jit Main Nirkhat Hoon: Pt. Birju Maharaj’s Struggle, Ganda Ritual & Kathak Devotion",
    "analogy_hi": "कल्पना कीजिए मात्र साढ़े नौ साल का एक बालक जिसके सिर से पिता का साया उठ गया हो, घर में कफ़न तक के पैसे न हों — और वही बालक दिन-रात घुँघरू बाँधकर रियाज़ करते हुए 27 साल की उम्र में भारत का सर्वोच्च **संगीत नाटक अकादमी अवार्ड** जीत ले! यही सच्ची संघर्ष-गाथा **पं. बिरजू महाराज** अपने साक्षात्कार में सुनाते हैं।",
    "analogy_en": "Imagine a 9.5-year-old boy who loses his father with barely enough money for his last rites — yet through relentless Kathak practice wins the Sangeet Natak Akademi Award at 27. That inspiring journey shines in **Pt. Birju Maharaj’s** interview.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "पं. बिरजू महाराज की जीवन एवं कथक साधना के चार पड़ाव",
      "title_en": "Four Stages in Pt. Birju Maharaj’s Life & Kathak Journey",
      "direction": "TB",
      "steps": [
        {
          "id": "k1",
          "label_hi": "1. लखनऊ में जन्म व रामपुर में बचपन",
          "label_en": "1. Birth in Lucknow & Rampur Childhood",
          "detail_hi": "4 फरवरी 1938; पिता अच्छन महाराज रामपुर नवाब के यहाँ 22 साल रहे; 6 वर्ष की आयु में पहला प्रोग्राम",
          "detail_en": "Born 4 Feb 1938; father served Rampur Nawab 22 years; Birju danced on stage at age 6",
          "accent": "indigo"
        },
        {
          "id": "k2",
          "label_hi": "2. गंडा-बंधन व पिता का निधन (आयु 9.5 वर्ष)",
          "label_en": "2. Sacred Ganda & Father’s Passing (Age 9.5)",
          "detail_hi": "दो प्रोग्राम से कमाए 500 रुपये पिता को नज़राना देकर गंडा बँधवाया; पिता की 54 वर्ष में लू से मृत्यु",
          "detail_en": "Offered Rs. 500 from 2 shows for Ganda initiation; father died at 54 from heatstroke",
          "accent": "amber"
        },
        {
          "id": "k3",
          "label_hi": "3. आर्थिक संघर्ष, सीताराम बागला व दिल्ली",
          "label_en": "3. Financial Hardship, Tutoring & Delhi",
          "detail_hi": "कलकत्ता में सीताराम बागला को ट्यूशन पढ़ाते हुए रियाज़; 18 वर्ष में विवाह; दिल्ली में हिंदुस्तानी डांस म्यूजिक",
          "detail_en": "Tutored Sitaram Bagla while practicing; married at 18; joined Hindustani Dance Music in Delhi",
          "accent": "slate"
        },
        {
          "id": "k4",
          "label_hi": "4. विश्व-ख्याति, अम्मा का सम्मान व शिष्य परंपरा",
          "label_en": "4. Global Acclaim, Amma’s Guidance & Disciples",
          "detail_hi": "27 वर्ष में संगीत नाटक अकादमी अवार्ड; अम्मा को सबसे बड़ा जज माना; रश्मि, शाश्वती, वेरोनिक प्रमुख शिष्य",
          "detail_en": "Sangeet Natak Akademi Award at 27; revered Amma as his supreme judge; trained gifted disciples",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "k1",
          "to": "k2",
          "label_hi": "गुरु-दीक्षा",
          "label_en": "Initiation"
        },
        {
          "from": "k2",
          "to": "k3",
          "label_hi": "कठिन तपस्या",
          "label_en": "Perseverance"
        },
        {
          "from": "k3",
          "to": "k4",
          "label_hi": "विश्व-सम्मान",
          "label_en": "National honour"
        }
      ]
    },
    "concept_md_hi": "### साक्षात्कार के प्रमुख व मार्मिक प्रसंग (सीधे BSEB परीक्षा में पूछे जाते हैं)\n1. **गंडा बाँधने का प्रसंग और 500 रुपये का नज़राना:** बिरजू महाराज के पिता **अच्छन महाराज** ही उनके प्रथम गुरु थे। गुरु-शिष्य परंपरा में शिष्य बनाने हेतु **गंडा बाँधा** जाता है। बिरजू महाराज ने दो प्रोग्राम कर **500 रुपये** कमाए और पिताजी को नज़राना (गुरुदक्षिणा) भेंट कर उनसे गंडा बँधवाया।\n2. **पिता की मृत्यु और 10वें-13वें के प्रोग्राम:** जब बिरजू महाराज मात्र **साढ़े नौ साल** के थे, तब **54 वर्ष** की आयु में लू लगने से बाबूजी (अच्छन महाराज) का निधन हो गया। घर में अंतिम संस्कार व दसवें-तेरहवीं तक के पैसे न थे — तब नन्हे बिरजू ने दो प्रोग्राम कर 500 रुपये जुटाए और पिता का श्राद्धकर्म पूरा किया।\n3. **अम्मा (माताजी) — सबसे बड़ी जज (गुरुआइन):** बिरजू महाराज कहते हैं कि वे अपनी **अम्मा** को अपना सबसे बड़ा **जज** मानते हैं। जब भी वे नृत्य करते और अम्मा देखतीं, तो पूछते कि कहीं कोई कमी तो नहीं रह गई? अम्मा ही बताती थीं कि उनमें बाबूजी की झलक (कथक की सही तालीम) आ रही है या नहीं।\n4. **सीताराम बागला और शागिर्द:** संघर्ष के दिनों में उन्होंने अमीर लड़के **सीताराम बागला** को डांस की ट्यूशन पढ़ाकर अपना रियाज़ जारी रखा। **कपिला जी** के माध्यम से वे दिल्ली के **हिंदुस्तानी डांस म्यूजिक** स्कूल से जुड़े। उनके प्रिय शागिर्दों में **रश्मि वाजपेयी, शाश्वती, वेरोनिक, दुर्गा, प्रताप, प्रदीप, कृष्णमोहन व राममोहन** शामिल हैं। वे केवल कथक ही नहीं, बल्कि तबला, सितार, गिटार, हारमोनियम व बांसुरी भी बजाते थे।",
    "concept_md_en": "### Unforgettable Episodes from Pt. Birju Maharaj’s Interview\n1. **The Ganda Ceremony (Rs. 500 Nazrana):** Birju earned Rs. 500 from two performances to present as traditional *Guru-dakshina* to his father Achchan Maharaj when taking the sacred *Ganda*.\n2. **Orphaned at 9.5:** When Achchan Maharaj died of heatstroke at age 54, young Birju had to perform two shows to raise Rs. 500 for his father’s 10th- and 13th-day rites.\n3. **Amma as Supreme Judge:** Birju revered his mother as his truest critic (*guruain*), checking whether his dance carried his father’s authentic grace.\n4. **Disciples & Instruments:** Trained **Rashmi Vajpeyi, Shashwati, Veronique**, and others; skilled on tabla, sitar, guitar, harmonium, and flute.",
    "exam_tip_hi": "संख्या वाले 4 सुपरहिट OMR तथ्य रट लें: (1) जन्म: **4 फरवरी 1938 (लखनऊ)**, (2) पिता के निधन पर बिरजू की उम्र: **साढ़े नौ साल**, (3) गंडा नज़राना: **500 रुपये**, (4) संगीत नाटक अकादमी अवार्ड की उम्र: **27 साल** (और विवाह की उम्र: **18 साल**)।",
    "exam_tip_en": "Four vital numbers for OMR: Born **4 Feb 1938**, father died at Birju’s age **9.5**, Ganda offering **Rs. 500**, Akademi Award at age **27**, married at **18**.",
    "glossary_terms": [
      {
        "term_hi": "गंडा बाँधना",
        "term_en": "Tying the Sacred Disciple Thread",
        "pronunciation_hi": "गं-डा बाँ-ध-ना",
        "definition_hi": "भारतीय शास्त्रीय संगीत व नृत्य की गुरु-शिष्य परंपरा में विधिवत शिष्य स्वीकार करने का संस्कार।",
        "definition_en": "Traditional Guru-Shishya initiation ceremony in Indian classical music and dance."
      },
      {
        "term_hi": "शागिर्द",
        "term_en": "Disciple / Student",
        "pronunciation_hi": "शा-गिर्द",
        "definition_hi": "कला या संगीत सीखने वाला शिष्य (रश्मि वाजपेयी, शाश्वती आदि बिरजू महाराज के शागिर्द थे)।",
        "definition_en": "Devoted apprentice or disciple in classical arts."
      }
    ],
    "quick_check": {
      "q_hi": "बिरजू महाराज ने अपने पिता को गंडा बाँधने के समय कितने रुपये नज़राना दिया था और वे किसे अपना सबसे बड़ा जज मानते थे?",
      "q_en": "How much Nazrana did Birju Maharaj give his father for his Ganda, and whom did he consider his greatest judge?",
      "answer_hi": "नज़राना: **500 रुपये** | सबसे बड़ा जज: अपनी **अम्मा (माताजी)** को।",
      "answer_en": "Nazrana: **Rs. 500** | Greatest judge: His **mother (Amma)**."
    }
  },
  {
    "id": "hin5-sec4",
    "order": 4,
    "heading_hi": "4. साहित्य की परंपरा और गुरु-शिष्य साधना का संगम (चित्र-विश्लेषण) एवं व्याकरण",
    "heading_en": "4. Confluence of Literary Tradition & Classical Sadhana (Diagram) & Grammar",
    "analogy_hi": "दोनों पाठ एक ही सत्य को दो अलग कलाओं में दिखाते हैं: चाहे **साहित्य** हो या **कथक नृत्य**, महान कलाकार परंपरा को अंधे होकर नहीं दोहराता — वह गुरु से प्राप्त विरासत में अपनी **निरंतर साधना और नवीनता** जोड़कर उसे अमर बना देता है।",
    "analogy_en": "Both lessons reveal one shared truth across literature and Kathak: great artists never blindly copy tradition — they master their heritage through discipline and renew it creatively.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "परंपरा और साधना का सेतु — साहित्य (रामविलास) एवं कथक (बिरजू महाराज)",
      "title_en": "Bridge of Tradition & Devotion — Literature & Kathak",
      "caption_hi": "जीवंत परंपरा = विरासत की समझ + निरंतर साधना + नवीन सृजन",
      "caption_en": "Living Tradition = Heritage + Discipline + Creative Renewal",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 238,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 42,
          "width": 224,
          "height": 186,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 146,
          "y": 72,
          "text_hi": "परंपरा का मूल्यांकन",
          "text_en": "Literary Tradition",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 146,
          "y": 104,
          "text_hi": "युग-परिवर्तनकारी चेतना",
          "text_en": "Era-transforming vision",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 132,
          "text_hi": "साहित्य की सापेक्ष स्वाधीनता",
          "text_en": "Relative autonomy of art",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 160,
          "text_hi": "एथेंस, शेक्सपियर, व्यास-वाल्मीकि",
          "text_en": "Athens, Shakespeare, Vyasa",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 196,
          "text_hi": "बहुजातीय राष्ट्रीय एकता",
          "text_en": "Multi-ethnic cultural unity",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 135,
          "r": 44,
          "fill": "#D97706",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 131,
          "text_hi": "जीवंत परंपरा",
          "text_en": "Living",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 149,
          "text_hi": "व सृजन",
          "text_en": "Heritage",
          "fill": "#FEF3C7",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 382,
          "y": 42,
          "width": 224,
          "height": 186,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 494,
          "y": 72,
          "text_hi": "जित-जित मैं निरखत हूँ",
          "text_en": "Kathak Sadhana",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 494,
          "y": 104,
          "text_hi": "लखनऊ घराने की 7वीं पीढ़ी",
          "text_en": "7th gen Lucknow Gharana",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 132,
          "text_hi": "पिता अच्छन महाराज व गंडा",
          "text_en": "Guru Achchan Maharaj",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 160,
          "text_hi": "अम्मा (सबसे बड़ी जज)",
          "text_en": "Amma as supreme judge",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 196,
          "text_hi": "27 वर्ष में अकादमी अवार्ड",
          "text_en": "Akademi Award at age 27",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से प्रमुख व्याकरण (भाषा की बात)\n- **संधि-विच्छेद:**\n  - **मूल्यांकन** = मूल्य + अंकन (दीर्घ स्वर संधि)\n  - **साक्षात्कार** = साक्षात् + कार\n  - **स्वाधीनता** = स्व + अधीनता (दीर्घ स्वर संधि)\n- **समास पहचान:**\n  - **युग-परिवर्तन** = युग का परिवर्तन (तत्पुरुष समास)\n  - **नृत्य-शैली** = नृत्य की शैली (तत्पुरुष समास)\n  - **गुरु-शिष्य** = गुरु और शिष्य (द्वंद्व समास)\n- **शीर्षक का अर्थ:** **\"जित-जित मैं निरखत हूँ\"** का अर्थ है — *मैं जिधर-जिधर देखता हूँ, उधर-उधर मुझे अपनी कला, गुरु की स्मृति और नृत्य-सौंदर्य के ही दर्शन होते हैं।*",
    "concept_md_en": "### Combined Grammar Highlights\n- **Sandhi:** *Mulyankan* = *Mulya + Ankan* (Dirgha).\n- **Samas:** *Yug-Parivartan* (Tatpurush), *Guru-Shishya* (Dvandva).\n- **Title Meaning:** *Jit-Jit Main Nirkhat Hoon* means \"Wherever I look, I behold the radiance of art and rhythm.\"",
    "exam_tip_hi": "OMR में ध्यान दें: बिरजू महाराज किस नृत्य-शैली के पर्यायवाची माने जाते हैं? — **कथक**! और उनकी **पंडिताइन / गुरुआइन** कौन थीं? — उनकी **अम्मा (माताजी)**।",
    "exam_tip_en": "Quick OMR locks: Birju Maharaj = **Kathak** dance; his *Guruain* / supreme judge = his **mother (Amma)**.",
    "glossary_terms": [
      {
        "term_hi": "रियाज़",
        "term_en": "Daily Artistic Practice",
        "pronunciation_hi": "रि-याज़",
        "definition_hi": "संगीत या नृत्य की सिद्धि हेतु किया जाने वाला निरंतर और अनुशासित अभ्यास।",
        "definition_en": "Dedicated daily practice in Indian classical music and dance."
      },
      {
        "term_hi": "नज़राना",
        "term_en": "Respectful Offering / Guru-Dakshina",
        "pronunciation_hi": "न-ज़-रा-ना",
        "definition_hi": "गुरु या आदरणीय के प्रति श्रद्धापूर्वक भेंट की गई दक्षिणा (बिरजू महाराज के 500 रुपये)।",
        "definition_en": "Reverent gift or fee offered to one’s Guru (Birju’s Rs. 500)."
      }
    ],
    "quick_check": {
      "q_hi": "पं. बिरजू महाराज के दो चाचाओं के नाम क्या थे जो प्रसिद्ध कथक नर्तक थे?",
      "q_en": "What were the names of Pt. Birju Maharaj’s two famous Kathak-dancer uncles?",
      "answer_hi": "**शंभू महाराज** और **लच्छू महाराज**।",
      "answer_en": "**Shambhu Maharaj** and **Lachhu Maharaj**."
    }
  },
  {
    "id": "hin5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions (Prose 7 & 8)",
    "analogy_hi": "पाठ 7 (*परंपरा का मूल्यांकन*) और पाठ 8 (*जित-जित मैं निरखत हूँ*) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के परीक्षक-स्तरीय उत्तर तथा सप्रसंग व्याख्या नीचे तैयार किए गए हैं।",
    "analogy_en": "All major textbook exercise solutions and a 5-mark contextual explanation for *Parampara ka Mulyankan* and *Jit-Jit Main Nirkhat Hoon* follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 7 व 8 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Prose 7 & 8 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "रामविलास शर्मा एवं पं. बिरजू महाराज के पाठों के सभी प्रमुख प्रश्नोत्तर",
      "caption_en": "Exact board solutions covering both chapters",
      "headers_hi": [
        "पाठ व क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "Lesson & No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "परंपरा-प्र. 1",
            "परंपरा का ज्ञान किनके लिए सबसे ज्यादा आवश्यक है और क्यों?",
            "उन लोगों के लिए जो साहित्य में युग-परिवर्तन व क्रांतिकारी रचना करना चाहते हैं, ताकि वे पुराने का मूल्यांकन कर नया रच सकें।"
          ],
          "cells_en": [
            "Trad-Q1",
            "Who needs knowledge of tradition most and why?",
            "Revolutionary writers aiming to transform their era, so they can evaluate heritage and create anew."
          ]
        },
        {
          "cells_hi": [
            "परंपरा-प्र. 2",
            "साहित्य के निर्माण में प्रतिभा की भूमिका स्वीकार करते हुए लेखक किन खतरों से आगाह करते हैं?",
            "प्रतिभा निर्णायक है, पर दोषरहित न होने के कारण प्रतिभाशाली लेखक को अहंकार और परंपरा की उपेक्षा के खतरे से बचना चाहिए।"
          ],
          "cells_en": [
            "Trad-Q2",
            "What dangers does the author warn talented writers against?",
            "Talent is vital yet fallible; gifted writers must avoid arrogance and ignoring critical tradition."
          ]
        },
        {
          "cells_hi": [
            "परंपरा-प्र. 3",
            "किस तरह समाजवाद हमारी राष्ट्रीय आवश्यकता है?",
            "समाजवाद से साक्षरता, समान अवसर और साहित्यिक परंपरा का व्यापक प्रसार होगा जिससे भारत की बहुजातीय राष्ट्रीय एकता सुदृढ़ होगी।"
          ],
          "cells_en": [
            "Trad-Q3",
            "How is socialism a national necessity according to the essay?",
            "It spreads literacy, equal opportunity, and shared literary culture, strengthening India’s multi-ethnic unity."
          ]
        },
        {
          "cells_hi": [
            "परंपरा-प्र. 4",
            "भारत की बहुजातीयता मुख्यतः संस्कृति और इतिहास की देन है — कैसे?",
            "व्यास, वाल्मीकि और विभिन्न प्रदेशों के साहित्य ने अनेक भाषाओं व समुदायों को एक साझा सांस्कृतिक सूत्र में बाँधा है।"
          ],
          "cells_en": [
            "Trad-Q4",
            "How is India’s multi-ethnic unity a gift of culture and history?",
            "Shared epics (Ramayana, Mahabharata) and regional literatures weave diverse communities into one cultural fabric."
          ]
        },
        {
          "cells_hi": [
            "निरखत-प्र. 1",
            "लखनऊ और रामपुर से बिरजू महाराज का क्या संबंध है?",
            "लखनऊ उनकी जन्मभूमि व घराना है, जबकि रामपुर के नवाब के यहाँ पिता 22 साल रहे और वहीं बिरजू का बचपन व आरंभिक तालीम बीती।"
          ],
          "cells_en": [
            "Kathak-Q1",
            "How are Lucknow and Rampur linked to Birju Maharaj?",
            "Lucknow is his birthplace and Gharana; Rampur is where his father served 22 years and Birju spent his childhood."
          ]
        },
        {
          "cells_hi": [
            "निरखत-प्र. 2",
            "बिरजू महाराज अपने पिता (बाबूजी) के साथ आखिरी प्रोग्राम में कैसे नृत्य करते थे?",
            "मैनपुरी में आखिरी प्रोग्राम में पिताजी की तबीयत खराब थी फिर भी बिरजू ने पूरी तन्मयता से नृत्य किया; कुछ समय बाद पिताजी का निधन हो गया।"
          ],
          "cells_en": [
            "Kathak-Q2",
            "Describe Birju’s final show with his father.",
            "In Mainpuri, despite his father’s failing health, young Birju danced wholeheartedly shortly before Achchan Maharaj passed away."
          ]
        },
        {
          "cells_hi": [
            "निरखत-प्र. 3",
            "बिरजू महाराज के गुरु कौन थे और गंडा बाँधने का प्रसंग क्या था?",
            "पिता अच्छन महाराज उनके गुरु थे। गंडा बाँधने से पहले बिरजू ने दो प्रोग्राम कर 500 रुपये कमाए और पिताजी को नज़राना दिया।"
          ],
          "cells_en": [
            "Kathak-Q3",
            "Who was his Guru and what happened at the Ganda ceremony?",
            "Father Achchan Maharaj was his Guru; Birju earned Rs. 500 from two performances as Guru-dakshina for his Ganda."
          ]
        },
        {
          "cells_hi": [
            "निरखत-प्र. 4",
            "बिरजू महाराज अपनी अम्मा को सबसे बड़ा जज क्यों मानते थे?",
            "क्योंकि अम्मा को बाबूजी के कथक की बारीकियों की गहरी समझ थी; वे निस्संकोच बताती थीं कि बिरजू के नृत्य में कोई कमी तो नहीं।"
          ],
          "cells_en": [
            "Kathak-Q4",
            "Why did Birju call his mother his greatest judge?",
            "Because Amma deeply understood his father’s classical style and honestly judged every nuance of Birju’s dance."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"मनुष्य अपने समाज के इतिहास से ही साहित्य की परंपरा का ज्ञान प्राप्त करता है, जो लोग साहित्य में युग-परिवर्तन करना चाहते हैं, उनके लिए साहित्य की परंपरा का ज्ञान सबसे अधिक आवश्यक है।\"*\n- **संदर्भ:** प्रस्तुत अवतरण हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के आलोचनात्मक निबंध **परंपरा का मूल्यांकन** से उद्धृत है। इसके लेखक प्रख्यात आलोचक **डॉ. रामविलास शर्मा** हैं।\n- **प्रसंग:** इसमें लेखक स्पष्ट करते हैं कि साहित्य की परंपरा को जानना किस वर्ग के रचनाकारों के लिए सर्वाधिक उपयोगी है।\n- **व्याख्या:** डॉ. रामविलास शर्मा बताते हैं कि जो साहित्यकार लकीर के फकीर नहीं हैं और समाज में नया क्रांतिकारी बदलाव लाना चाहते हैं, उन्हें अपनी साहित्यिक परंपरा का गहरा व विवेकपूर्ण मूल्यांकन करना ही पड़ता है। परंपरा से ही उन्हें यह दृष्टि मिलती है कि क्या त्याज्य है और क्या भविष्य के निर्माण के लिए उपयोगी।\n- **विशेष:** तर्कसंगत, प्रगतिशील और स्पष्ट वैचारिक गद्य-शैली।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Excerpt:** *\"Those who wish to usher in an era of transformation in literature need knowledge of literary tradition most of all.\"*\n- **Reference:** From *Parampara ka Mulyankan* (Godhuli Part-2) by Dr. Ramvilas Sharma.\n- **Explanation:** True literary innovation is impossible without critically understanding heritage; evaluating tradition enables progressive writers to discard inertia and build new artistic horizons.",
    "exam_tip_hi": "याद रखें: बिरजू महाराज की पत्नी का विवाह के समय और स्वयं बिरजू महाराज की उम्र **18 वर्ष** थी — इस पर वे साक्षात्कार में कहते हैं कि *\"शादी होने के बाद जिम्मेदारी बढ़ी और मैं अपनी कला के प्रति अधिक गंभीर हो गया\"*।",
    "exam_tip_en": "Remember Birju Maharaj married at **age 18**, which he notes made him more responsible and focused in his art.",
    "glossary_terms": [
      {
        "term_hi": "तालीम",
        "term_en": "Classical Training",
        "pronunciation_hi": "ता-लीम",
        "definition_hi": "गुरु के सान्निध्य में प्राप्त अनुशासित नृत्य या संगीत शिक्षा।",
        "definition_en": "Rigorous artistic training under a classical master."
      },
      {
        "term_hi": "कफ़न",
        "term_en": "Shroud",
        "pronunciation_hi": "क-फ़न",
        "definition_hi": "मृत शरीर को ढकने का कपड़ा (पिता की मृत्यु पर बिरजू के घर में इतनी गरीबी थी कि दसवें-तेरहवीं के लिए प्रोग्राम करने पड़े)।",
        "definition_en": "Funeral cloth — highlighting the severe poverty Birju faced at age 9.5."
      }
    ],
    "quick_check": {
      "q_hi": "बिरजू महाराज के पिता अच्छन महाराज रामपुर के नवाब के यहाँ कितने वर्षों तक रहे थे?",
      "q_en": "For how many years did Birju Maharaj’s father Achchan Maharaj serve the Nawab of Rampur?",
      "answer_hi": "**22 वर्षों** तक।",
      "answer_en": "For **22 years**."
    }
  },
  {
    "id": "hin5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "2018 से 2025 के बीच **रामविलास शर्मा** (एथेंस, जारशाही, निराला की साहित्य साधना) और **पं. बिरजू महाराज** (लखनऊ घराना, 500 रुपये गंडा, 27 वर्ष अकादमी अवार्ड, रश्मि वाजपेयी) से अनगिनत OMR और 2M/5M प्रश्न पूछे गए हैं।",
    "analogy_en": "From 2018 to 2025, both *Parampara ka Mulyankan* and *Jit-Jit Main Nirkhat Hoon* have produced high-frequency OMR and subjective board questions.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 7 व 8",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Prose 7 & 8",
      "caption_hi": "दोनों पाठों से विगत वर्षों के सर्वाधिक दोहराए गए बोर्ड प्रश्न",
      "caption_en": "Most repeated OMR & Subjective PYQs across both chapters",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "रामविलास शर्मा का जन्म कब हुआ और उन्हें किस कृति पर साहित्य अकादमी मिला?",
            "जन्म: 10 अक्टूबर 1912 | कृति: निराला की साहित्य साधना।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "When was Ramvilas Sharma born and for which book did he win Sahitya Akademi?",
            "Born: 10 Oct 1912 | Book: Nirala ki Sahitya Sadhana."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "एथेंस किस महादेश में है और जारशाही किस देश में थी?",
            "एथेंस: यूरोप महादेश में | जारशाही: रूस में।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Which continent is Athens in, and where was Tsardom?",
            "Athens: Europe | Tsardom: Russia."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (OMR)",
            "पं. बिरजू महाराज का जन्म कब-कहाँ हुआ और वे किस कला से संबंधित थे?",
            "4 फरवरी 1938 (लखनऊ) | कथक नृत्य (लखनऊ घराने की 7वीं पीढ़ी)।"
          ],
          "cells_en": [
            "2020, 2023 (OMR)",
            "When/where was Pt. Birju Maharaj born and what was his art?",
            "4 Feb 1938 (Lucknow) | Kathak dance (7th gen Lucknow Gharana)."
          ]
        },
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "\"जित-जित मैं निरखत हूँ\" पाठ की विधा क्या है और साक्षात्कारकर्ता कौन हैं?",
            "विधा: साक्षात्कार | साक्षात्कारकर्ता: रश्मि वाजपेयी।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "What is the genre of Jit-Jit Main Nirkhat Hoon and who interviewed him?",
            "Genre: Interview | Interviewer: Rashmi Vajpeyi."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "बिरजू महाराज को संगीत नाटक अकादमी अवार्ड किस उम्र में मिला और गंडा नज़राना कितना था?",
            "उम्र: 27 वर्ष | गंडा नज़राना: 500 रुपये।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "At what age did Birju win Sangeet Natak Akademi Award and what was his Ganda fee?",
            "Age: 27 years | Ganda Nazrana: Rs. 500."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (2M)",
            "बिरजू महाराज के गुरु कौन थे और उनके पिता की मृत्यु कब हुई?",
            "पिता अच्छन महाराज उनके गुरु थे; जब बिरजू साढ़े नौ साल के थे तब 54 वर्ष की उम्र में पिता का निधन हुआ।"
          ],
          "cells_en": [
            "2020, 2023 (2M)",
            "Who was Birju’s Guru and when did his father pass away?",
            "Father Achchan Maharaj; passed away at 54 when Birju was 9.5 years old."
          ]
        },
        {
          "cells_hi": [
            "2021, 2024, 2025 (5M)",
            "पं. बिरजू महाराज का जीवन-परिचय एवं कथक-साधना अथवा परंपरा के मूल्यांकन का सार लिखें।",
            "संघर्ष, गंडा, अम्मा, अकादमी अवार्ड व कला-समर्पण अथवा साहित्य की सापेक्ष स्वाधीनता व राष्ट्रीय एकता।"
          ],
          "cells_en": [
            "2021, 2024, 2025 (5M)",
            "Write Birju Maharaj’s artistic journey or summarize Parampara ka Mulyankan.",
            "Struggle, Ganda, Amma, Akademi Award OR relative autonomy and cultural unity."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB उच्च-आवृत्ति 2-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2022, 2024 (2 अंक):** *बिरजू महाराज ने अपने पिता से गंडा कैसे बँधवाया?*\n   - **मॉडल उत्तर:** बिरजू महाराज के पिता अच्छन महाराज ही उनके गुरु थे। गंडा बाँधने की गुरु-शिष्य परंपरा के अंतर्गत बिरजू ने दो प्रोग्राम करके **500 रुपये** कमाए और उन्हें गुरुदक्षिणा (नज़राना) के रूप में पिताजी को अर्पित कर उनसे विधिवत गंडा बँधवाया।\n2. **BSEB 2021, 2025 (2 अंक):** *परंपरा का ज्ञान किनके लिए सबसे अधिक आवश्यक है?*\n   - **मॉडल उत्तर:** डॉ. रामविलास शर्मा के अनुसार परंपरा का ज्ञान उन लोगों के लिए सबसे अधिक आवश्यक है जो लकीर के फकीर न बनकर साहित्य में **युग-परिवर्तन** और **क्रांतिकारी रचना** करना चाहते हैं।",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2022, 2024 (2M):** *How did Birju Maharaj get his Ganda tied by his father?*\n   - **Model Answer:** Birju performed two shows, earned Rs. 500, and presented it as traditional Nazrana to his father-guru Achchan Maharaj to receive the sacred Ganda.\n2. **BSEB 2021, 2025 (2M):** *Who needs knowledge of literary tradition most?*\n   - **Model Answer:** Progressive, era-transforming writers who refuse blind imitation and seek revolutionary creativity.",
    "exam_tip_hi": "OMR में कभी-कभी आता है: **बिरजू महाराज का संबंध किस संस्था से रहा?** — दिल्ली का **हिंदुस्तानी डांस म्यूजिक** (कपिला जी द्वारा स्थापित), तथा **बिरजू महाराज ने कितने साल की उम्र में पहला प्रोग्राम किया?** — **6 साल** की उम्र में!",
    "exam_tip_en": "Extra OMR edge: Institution = **Hindustani Dance Music, Delhi** (with Kapila ji); first stage performance = **age 6**.",
    "glossary_terms": [
      {
        "term_hi": "जज (गुरुआइन)",
        "term_en": "Supreme Critic / Mother-Mentor",
        "pronunciation_hi": "जज · गु-रु-आ-इन",
        "definition_hi": "बिरजू महाराज द्वारा अपनी अम्मा (माताजी) के लिए प्रयुक्त सम्मानसूचक उपाधि।",
        "definition_en": "Affectionate title used by Birju Maharaj for his mother as his truest artistic critic."
      },
      {
        "term_hi": "नटरंग",
        "term_en": "Natrang (Theatre Journal)",
        "pronunciation_hi": "न-ट-रंग",
        "definition_hi": "प्रसिद्ध रंगमंच पत्रिका जिसकी संपादक रश्मि वाजपेयी ने बिरजू महाराज का साक्षात्कार लिया।",
        "definition_en": "Acclaimed Indian theatre journal edited by interviewer Rashmi Vajpeyi."
      }
    ],
    "quick_check": {
      "q_hi": "लॉर्ड बायरन किस भाषा के कवि थे जिनका उल्लेख \"परंपरा का मूल्यांकन\" निबंध में हुआ है?",
      "q_en": "Of which language was Lord Byron a poet, as cited in Parampara ka Mulyankan?",
      "answer_hi": "**अंग्रेज़ी** भाषा के कवि।",
      "answer_en": "An **English** poet."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "रामविलास शर्मा",
      "fact_hi": "जन्म: 10 अक्टूबर 1912 (उन्नाव); निधन: 30 मई 2000; साहित्य अकादमी: निराला की साहित्य साधना।",
      "fact_en": "Ramvilas Sharma (1912–2000); Sahitya Akademi: Nirala ki Sahitya Sadhana."
    },
    {
      "tag": "परंपरा तथ्य",
      "fact_hi": "एथेंस = यूरोप; जारशाही = रूस; परंपरा का पूर्ण ज्ञान = समाजवादी व्यवस्था; सापेक्ष स्वाधीनता।",
      "fact_en": "Athens = Europe; Tsardom = Russia; Socialist order; Relative autonomy."
    },
    {
      "tag": "बिरजू महाराज",
      "fact_hi": "जन्म: 4 फरवरी 1938 (लखनऊ); 7वीं पीढ़ी कथक; पिता: अच्छन महाराज; साक्षात्कारकर्ता: रश्मि वाजपेयी।",
      "fact_en": "Birju Maharaj (b. 4 Feb 1938, Lucknow); 7th gen Kathak; Interviewer: Rashmi Vajpeyi."
    },
    {
      "tag": "प्रमुख संख्याएँ",
      "fact_hi": "पिता का निधन (बिरजू 9.5 वर्ष), गंडा नज़राना (500 रुपये), विवाह (18 वर्ष), अकादमी अवार्ड (27 वर्ष)।",
      "fact_en": "Father died (age 9.5), Ganda (Rs. 500), marriage (18), Akademi Award (27)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिरजू महाराज को बनारस घराने का कलाकार लिख देना।",
      "mistake_en": "Confusing Lucknow Gharana with Banaras Gharana.",
      "fix_hi": "पक्का याद रखें: पं. बिरजू महाराज **लखनऊ घराने** की **सातवीं पीढ़ी** के कथक नर्तक हैं।",
      "fix_en": "Exact fact: **Lucknow Gharana**, **7th generation**."
    },
    {
      "mistake_hi": "\"जित-जित मैं निरखत हूँ\" की विधा को कहानी या निबंध लिख देना।",
      "mistake_en": "Mislabeling Jit-Jit Main Nirkhat Hoon as a story or essay.",
      "fix_hi": "सही विधा: **साक्षात्कार** (साक्षात्कारकर्ता: **रश्मि वाजपेयी**)।",
      "fix_en": "Exact genre: **Interview** (by **Rashmi Vajpeyi**)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "परंपरा का ज्ञान व साहित्य की सापेक्ष स्वाधीनता",
      "topic_en": "Need for Tradition & Relative Autonomy of Art",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "बिरजू महाराज का संघर्ष, गंडा-प्रसंग व अम्मा की भूमिका",
      "topic_en": "Birju Maharaj’s Struggle, Ganda & Amma",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch5',
  3,
  'छात्र साहित्य की परंपरा के वैज्ञानिक मूल्यांकन और भारत की सांस्कृतिक एकता को समझेंगे तथा पं. बिरजू महाराज के साक्षात्कार से शास्त्रीय कला-साधना, गुरु-भक्ति और संघर्ष की प्रेरणा प्राप्त करेंगे।',
  'Students will understand critical evaluation of literary tradition and draw inspiration from Pt. Birju Maharaj’s Kathak devotion, struggle, and Guru-Shishya ethos.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "परंपरा का मूल्यांकन — रामविलास शर्मा, सापेक्ष स्वाधीनता व विश्व-संदर्भ",
    "phase_en": "Parampara ka Mulyankan — Relative Autonomy & Global Classics",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"लकीर का फकीर बनाम युग-परिवर्तनकारी लेखक\" का अंतर समझाएँ। शेक्सपियर, एथेंस, जारशाही रूस और व्यास-वाल्मीकि के उदाहरणों से साहित्य की सापेक्ष स्वाधीनता स्पष्ट करें।",
    "teacher_action_en": "Contrast blind imitation vs. era-transforming creativity; use Shakespeare, Athens, Russia, and Vyasa-Valmiki to explain relative autonomy.",
    "student_check_hi": "पूछें: \"एथेंस किस महादेश में है?\" और \"रामविलास शर्मा को किस रचना पर साहित्य अकादमी मिला?\"",
    "student_check_en": "Ask: Which continent is Athens in? Which work won Ramvilas Sharma the Sahitya Akademi Award?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "जित-जित मैं निरखत हूँ — संवाद शैली वाचन व बिरजू महाराज का संघर्ष",
    "phase_en": "Jit-Jit Main Nirkhat Hoon — Dialogue Reading & Life Journey",
    "teacher_action_hi": "दो छात्रों को रश्मि वाजपेयी और बिरजू महाराज की भूमिका देकर साक्षात्कार का भावात्मक वाचन कराएँ। लखनऊ घराना, 500 रुपये गंडा और साढ़े नौ साल में पिता के निधन का मार्मिक प्रसंग समझाएँ।",
    "teacher_action_en": "Stage a paired reading with two students playing Rashmi Vajpeyi and Birju Maharaj; highlight Lucknow Gharana, Rs. 500 Ganda, and his father’s passing.",
    "student_check_hi": "छात्रों से 4 प्रमुख संख्याएँ पूछें: 1938, 9.5 वर्ष, 500 रुपये और 27 वर्ष।",
    "student_check_en": "Quiz students on the 4 key numbers: 1938, 9.5 years, Rs. 500, and age 27."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "सप्रसंग व्याख्या, अम्मा की भूमिका व 2M/5M बोर्ड उत्तर-लेखन",
    "phase_en": "Contextual Explanation, Amma’s Role & Board Writing Drill",
    "teacher_action_hi": "अम्मा को सबसे बड़ा जज मानने का कारण, सीताराम बागला प्रसंग और दोनों पाठों से 2M/5M मॉडल उत्तर कॉपी में लिखवाकर जाँचें।",
    "teacher_action_en": "Discuss Amma’s role and Sitaram Bagla; supervise written practice of 2M and 5M board answers.",
    "student_check_hi": "सुनिश्चित करें कि प्रत्येक छात्र लखनऊ घराना, रश्मि वाजपेयी व समाजवादी व्यवस्था के बिंदु सही लिख सके।",
    "student_check_en": "Verify every student accurately records Lucknow Gharana, Rashmi Vajpeyi, and socialist tradition."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 7 व 8 (रामविलास शर्मा + बिरजू महाराज)",
    "heading_en": "Blackboard Master Box — Prose 7 & 8",
    "points_hi": [
      "परंपरा का मूल्यांकन (निबंध): डॉ. रामविलास शर्मा (10 अक्टूबर 1912, उन्नाव – 30 मई 2000) | साहित्य अकादमी: निराला की साहित्य साधना",
      "प्रमुख तथ्य: एथेंस (यूरोप), जारशाही (रूस), बायरन (अंग्रेज़ी कवि), समाजवादी व्यवस्था में परंपरा का पूर्ण ज्ञान",
      "जित-जित मैं निरखत हूँ (साक्षात्कार): पं. बिरजू महाराज (4 फरवरी 1938, लखनऊ) | साक्षात्कारकर्ता: रश्मि वाजपेयी",
      "लखनऊ घराना (7वीं पीढ़ी) | पिता/गुरु: अच्छन महाराज (निधन जब बिरजू 9.5 वर्ष के) | गंडा: 500 रुपये | अकादमी अवार्ड: 27 वर्ष | जज: अम्मा"
    ],
    "points_en": [
      "Parampara ka Mulyankan (Essay): Dr. Ramvilas Sharma (1912–2000) | Nirala ki Sahitya Sadhana",
      "Facts: Athens (Europe), Tsardom (Russia), Byron (English poet), Socialist system",
      "Jit-Jit Main Nirkhat Hoon (Interview): Pt. Birju Maharaj (4 Feb 1938, Lucknow) | Rashmi Vajpeyi",
      "Lucknow Gharana (7th gen) | Achchan Maharaj | Ganda: Rs. 500 | Akademi Award: 27 yrs | Judge: Amma"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "साक्षात्कार मंच — 5-मिनट प्रश्नोत्तर अभिनय",
    "title_en": "Interview Stage — 5-Min Q&A Roleplay",
    "materials_hi": "ब्लैकबोर्ड पर लिखे 4 प्रश्न (जन्म, गंडा, अम्मा, पुरस्कार)",
    "materials_en": "Four interview prompts written on the chalkboard",
    "steps_hi": "एक छात्र \"रश्मि वाजपेयी\" बनकर प्रश्न पूछे और दूसरा \"पं. बिरजू महाराज\" बनकर सटीक पाठ-आधारित उत्तर दे; पूरी कक्षा तथ्यों की सत्यता जाँचे।",
    "steps_en": "Student pairs roleplay Rashmi Vajpeyi and Birju Maharaj while the class verifies factual accuracy."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "डॉ. रामविलास शर्मा और पं. बिरजू महाराज के जीवन के 5-5 मुख्य तथ्य व प्रमुख संख्याएँ कॉपी में लिखें।",
    "task_en": "Write 5 core facts each on Dr. Ramvilas Sharma and Pt. Birju Maharaj."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों से 4 लघु उत्तरीय प्रश्न (परंपरा का ज्ञान, सापेक्ष स्वाधीनता, गंडा-प्रसंग, अम्मा की भूमिका) हल करें।",
    "task_en": "Solve 4 short-answer board questions across both chapters."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "पं. बिरजू महाराज के जीवन-संघर्ष और कला-साधना पर 150 शब्दों का 5-अंकीय मॉडल उत्तर लिखें।",
    "task_en": "Write a 150-word 5-mark essay on Pt. Birju Maharaj’s struggle and devotion to Kathak."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र रश्मि वाजपेयी को बिरजू महाराज की बहन या पत्नी समझ लेते हैं।",
    "misconception_en": "Students confuse Rashmi Vajpeyi as Birju Maharaj’s relative.",
    "correction_hi": "स्पष्ट करें कि **रश्मि वाजपेयी** उनकी **शिष्या** तथा प्रसिद्ध रंगमंच पत्रिका *नटरंग* की संपादक थीं।",
    "correction_en": "Clarify that **Rashmi Vajpeyi** was his **disciple** and editor of *Natrang*."
  },
  {
    "misconception_hi": "छात्र परंपरा के ज्ञान को केवल रूढ़िवाद मान बैठते हैं।",
    "misconception_en": "Students equate literary tradition with rigid conservatism.",
    "correction_hi": "समझाएँ कि रामविलास शर्मा की दृष्टि में परंपरा का वैज्ञानिक मूल्यांकन ही प्रगतिशील व क्रांतिकारी साहित्य की नींव है।",
    "correction_en": "Clarify that critical evaluation of tradition fuels progressive, era-changing literature."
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
    '10000016-0005-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'रामविलास शर्मा फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'डॉ. रामविलास शर्मा का जन्म, साहित्य अकादमी कृति और परंपरा के प्रमुख तथ्य याद करें।',
    'Recall Dr. Ramvilas Sharma’s bio, Sahitya Akademi book, and core essay facts.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "परंपरा का मूल्यांकन — लेखक, जन्म, साहित्य अकादमी कृति, एथेंस का महादेश और जारशाही का देश बताएँ।",
  "front_en": "Author, birth, Sahitya Akademi book, continent of Athens, and country of Tsardom.",
  "back_hi": "लेखक: डॉ. रामविलास शर्मा (10 अक्टूबर 1912, उन्नाव) · साहित्य अकादमी: निराला की साहित्य साधना · एथेंस: यूरोप · जारशाही: रूस।",
  "back_en": "Dr. Ramvilas Sharma (10 Oct 1912, Unnao) · Nirala ki Sahitya Sadhana · Athens: Europe · Tsardom: Russia.",
  "pronunciation_hi": "राम-वि-लास शर्-मा · नि-रा-ला की सा-हि-त्य सा-ध-ना",
  "mnemonic_hi": "ट्रिक: 1912 उन्नाव + निराला साधना + एथेंस (यूरोप) + जारशाही (रूस)!",
  "mnemonic_en": "Tip: 1912 Unnao + Nirala Sadhana + Athens (Europe) + Tsardom (Russia)!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'पं. बिरजू महाराज फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'पं. बिरजू महाराज का जन्म, घराना, गुरु, गंडा नज़राना और अकादमी अवार्ड याद करें।',
    'Recall Pt. Birju Maharaj’s birth, Gharana, Guru, Ganda fee, and Akademi Award age.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "जित-जित मैं निरखत हूँ — विधा, साक्षात्कारकर्ता, घराना/पीढ़ी, गंडा नज़राना और अकादमी अवार्ड की उम्र बताएँ।",
  "front_en": "Genre, interviewer, Gharana/generation, Ganda Nazrana, and Akademi Award age.",
  "back_hi": "विधा: साक्षात्कार · साक्षात्कारकर्ता: रश्मि वाजपेयी · लखनऊ घराना (7वीं पीढ़ी) · गंडा नज़राना: 500 रुपये (पिता अच्छन महाराज को) · संगीत नाटक अकादमी अवार्ड: 27 वर्ष।",
  "back_en": "Interview by Rashmi Vajpeyi · Lucknow Gharana (7th gen) · Ganda Nazrana: Rs. 500 (to father Achchan Maharaj) · Akademi Award: age 27.",
  "pronunciation_hi": "बिर-जू म-हा-राज · रश्-मि वा-ज-पे-यी · अच्-छन म-हा-राज",
  "mnemonic_hi": "ट्रिक: लखनऊ 7वीं पीढ़ी → 9.5 वर्ष (पिता निधन) → 500 रुपये गंडा → 27 वर्ष अकादमी अवार्ड!",
  "mnemonic_en": "Tip: Lucknow 7th gen -> 9.5 yrs -> Rs. 500 Ganda -> 27 yrs Akademi Award!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'तथ्य व व्यक्तित्व मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही साहित्यिक/कलात्मक तथ्य से मिलाएँ:',
    'Match Column A with its exact literary or artistic fact in Column B:',
    NULL, NULL,
    'रामविलास शर्मा और बिरजू महाराज — दोनों पाठों के महत्वपूर्ण नाम जोड़ें।', 'Pair names from both Parampara ka Mulyankan and Jit-Jit Main Nirkhat Hoon.',
    'निराला की साहित्य साधना = रामविलास शर्मा, रश्मि वाजपेयी = साक्षात्कारकर्ता, अच्छन महाराज = बिरजू के पिता व गुरु, एथेंस = यूरोप महादेश।', 'Each pair accurately matches Prose 7 and 8 of Godhuli Part-2.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each name to its exact association",
  "pairs": [
    {
      "id": "h5-m1",
      "left_hi": "निराला की साहित्य साधना",
      "left_en": "Nirala ki Sahitya Sadhana",
      "right_hi": "रामविलास शर्मा (साहित्य अकादमी)",
      "right_en": "Ramvilas Sharma (Sahitya Akademi)"
    },
    {
      "id": "h5-m2",
      "left_hi": "रश्मि वाजपेयी",
      "left_en": "Rashmi Vajpeyi",
      "right_hi": "बिरजू महाराज की शिष्या व साक्षात्कारकर्ता",
      "right_en": "Birju Maharaj’s disciple & interviewer"
    },
    {
      "id": "h5-m3",
      "left_hi": "अच्छन महाराज",
      "left_en": "Achchan Maharaj",
      "right_hi": "बिरजू महाराज के पिता एवं प्रथम गुरु",
      "right_en": "Birju Maharaj’s father and first Guru"
    },
    {
      "id": "h5-m4",
      "left_hi": "एथेंस",
      "left_en": "Athens",
      "right_hi": "यूरोप महादेश का प्राचीन कला-केंद्र",
      "right_en": "Ancient European center of classical art"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'साहित्य की परंपरा से जुड़ा मुख्य वाक्य सही क्रम में सजाएँ:',
    'Arrange the key sentence from Parampara ka Mulyankan in exact order:',
    NULL, NULL,
    '"साहित्य की परंपरा" से प्रारंभ कर "संभव है" पर समाप्त करें।', 'Begin with "साहित्य की परंपरा" and end with "संभव है".',
    'सही वाक्य: "साहित्य की परंपरा का पूर्ण ज्ञान समाजवादी व्यवस्था में ही संभव है"।', 'Correct sentence: "साहित्य की परंपरा का पूर्ण ज्ञान समाजवादी व्यवस्था में ही संभव है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "रामविलास शर्मा का प्रमुख कथन सजाएँ",
  "prompt_en": "Assemble Dr. Ramvilas Sharma’s key statement",
  "grammar_formula": "संज्ञा-पदबंध (साहित्य की परंपरा का पूर्ण ज्ञान) + अधिकरण (समाजवादी व्यवस्था में ही) + क्रिया",
  "tokens": [
    "साहित्य",
    "की",
    "परंपरा",
    "का",
    "पूर्ण",
    "ज्ञान",
    "समाजवादी",
    "व्यवस्था",
    "में",
    "ही",
    "संभव",
    "है"
  ],
  "distractors": [
    "सामंतवादी",
    "असंभव"
  ],
  "correct_sentence": "साहित्य की परंपरा का पूर्ण ज्ञान समाजवादी व्यवस्था में ही संभव है",
  "pronunciation_hi": "सा-हि-त्य की प-रं-प-रा का पूर्ण ज्ञान स-माज-वा-दी व्य-व-स्था में ही सं-भव है"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'पं. बिरजू महाराज के घराने और कला से जुड़ा वाक्य सही क्रम में जोड़ें:',
    'Assemble the biographical sentence on Pt. Birju Maharaj:',
    NULL, NULL,
    '"पंडित बिरजू महाराज" से आरंभ कर "नर्तक थे" पर समाप्त करें।', 'Start with "पंडित बिरजू महाराज" and finish with "नर्तक थे".',
    'सही क्रम: "पंडित बिरजू महाराज लखनऊ घराने की सातवीं पीढ़ी के कथक नर्तक थे"।', 'Exact sentence: "पंडित बिरजू महाराज लखनऊ घराने की सातवीं पीढ़ी के कथक नर्तक थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "पं. बिरजू महाराज का सटीक परिचय-वाक्य बनाएँ",
  "prompt_en": "Build the factual profile sentence for Pt. Birju Maharaj",
  "grammar_formula": "कर्ता (पंडित बिरजू महाराज) + संबंध (लखनऊ घराने की सातवीं पीढ़ी के) + पूरक (कथक नर्तक) + क्रिया",
  "tokens": [
    "पंडित",
    "बिरजू",
    "महाराज",
    "लखनऊ",
    "घराने",
    "की",
    "सातवीं",
    "पीढ़ी",
    "के",
    "कथक",
    "नर्तक",
    "थे"
  ],
  "distractors": [
    "बनारस",
    "भरतनाट्यम"
  ],
  "correct_sentence": "पंडित बिरजू महाराज लखनऊ घराने की सातवीं पीढ़ी के कथक नर्तक थे",
  "pronunciation_hi": "पं-डित बिर-जू म-हा-राज ल-ख-न-ऊ घ-रा-ने की सा-त-वीं पी-ढ़ी के क-थक नर्-तक थे"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'BSEB 2-अंकीय प्रश्न "बिरजू महाराज अपनी अम्मा को सबसे बड़ा जज क्यों मानते थे?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Choose the 2/2 marks BSEB answer for "Why did Birju Maharaj regard his mother as his supreme judge?"',
    NULL, NULL,
    'बाबूजी (अच्छन महाराज) की नृत्य-शैली की पारख और निस्संकोच सुधार-निर्देश — ये दोनों बिंदु खोजें।', 'Look for Amma’s deep grasp of Achchan Maharaj’s style and honest artistic critique.',
    'अम्मा को पिता अच्छन महाराज के कथक की बारीकियों की अचूक परख थी और वे स्पष्ट बताती थीं कि बिरजू के नृत्य में कहीं कोई कमी तो नहीं रह गई — यही सटीक उत्तर पूरे 2 अंक दिलाता है।', 'Amma’s authentic knowledge of Achchan Maharaj’s grace and honest evaluation made her Birju’s supreme judge.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: बिरजू महाराज की अम्मा (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Birju Maharaj’s Mother as Judge (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर बिहार बोर्ड की मार्किंग स्कीम के अनुसार पूरे 2/2 अंक पाएगा?",
  "prompt_en": "Which student response meets the BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "अम्मा को बाबूजी (अच्छन महाराज) के कथक की बारीकियों की गहरी समझ थी; वे नृत्य देखकर स्पष्ट बताती थीं कि कहीं कोई कमी तो नहीं रह गई।",
      "label_en": "Amma deeply understood father Achchan Maharaj’s Kathak nuances and honestly judged whether Birju’s dance lacked any grace."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि अम्मा संगीत नाटक अकादमी अवार्ड समिति की सरकारी अध्यक्ष थीं।",
      "label_en": "Because Amma chaired the government Sangeet Natak Akademi award committee."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "क्योंकि अम्मा बिरजू महाराज के नृत्य का विरोध करती थीं और उन्हें नृत्य छोड़ने को कहती थीं।",
      "label_en": "Because Amma opposed dance and wanted Birju to quit Kathak."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "क्योंकि अम्मा ने ही लखनऊ में हिंदुस्तानी डांस म्यूजिक संस्थान की स्थापना की थी।",
      "label_en": "Because Amma founded the Hindustani Dance Music institute in Lucknow."
    }
  ],
  "correct_choice_id": "c1"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'रामविलास शर्मा जन्म-तिथि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'डॉ. रामविलास शर्मा का जन्म कब हुआ था?',
    'When was Dr. Ramvilas Sharma born?',
    $json$[{"key":"A","text_hi":"14 अप्रैल 1891 ई.","text_en":"14 April 1891"},{"key":"B","text_hi":"18 फरवरी 1916 ई.","text_en":"18 February 1916"},{"key":"C","text_hi":"10 अक्टूबर 1912 ई.","text_en":"10 October 1912"},{"key":"D","text_hi":"4 फरवरी 1938 ई.","text_en":"4 February 1938"}]$json$::jsonb, 'C',
    'उनका जन्म उत्तर प्रदेश के उन्नाव जिले के ऊँचगाँव सानी में अक्टूबर मास में हुआ।', 'Born in October in Unnao district, Uttar Pradesh.',
    'डॉ. रामविलास शर्मा का जन्म 10 अक्टूबर 1912 ई. को ऊँचगाँव सानी (उन्नाव, उ.प्र.) में हुआ था।', 'Dr. Ramvilas Sharma was born on 10 October 1912.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'जारशाही का देश', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    '"परंपरा का मूल्यांकन" पाठ के अनुसार "जारशाही" किस देश में थी?',
    'According to "Parampara ka Mulyankan", in which country did Tsardom exist?',
    $json$[{"key":"A","text_hi":"रूस (सोवियत रूस) में","text_en":"In Russia"},{"key":"B","text_hi":"फ्रांस में","text_en":"In France"},{"key":"C","text_hi":"नेपाल में","text_en":"In Nepal"},{"key":"D","text_hi":"चीन में","text_en":"In China"}]$json$::jsonb, 'A',
    'टॉलस्टॉय और पुश्किन जिस देश के महान साहित्यकार थे।', 'The homeland of Tolstoy and Pushkin.',
    'जारशाही रूस में थी; 1917 की क्रांति के बाद सोवियत समाज में भी पुराने रूसी साहित्य का सम्मान और बढ़ा।', 'Tsardom existed in Russia.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'एथेंस का महादेश', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'प्राचीन कला और संस्कृति का केंद्र "एथेंस" किस महादेश में स्थित है?',
    'In which continent is the ancient cultural center Athens located?',
    $json$[{"key":"A","text_hi":"एशिया","text_en":"Asia"},{"key":"B","text_hi":"यूरोप","text_en":"Europe"},{"key":"C","text_hi":"अफ्रीका","text_en":"Africa"},{"key":"D","text_hi":"ऑस्ट्रेलिया","text_en":"Australia"}]$json$::jsonb, 'B',
    'यूनान (ग्रीस) की राजधानी जिसकी प्राचीन कला पर यह पूरा महादेश गर्व करता है।', 'Capital of Greece, pride of classical Western art.',
    'एथेंस यूरोप महादेश (यूनान) में स्थित है।', 'Athens is located in Europe.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'बिरजू महाराज की नृत्य शैली', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'पंडित बिरजू महाराज का संबंध किस शास्त्रीय नृत्य-शैली से था?',
    'With which Indian classical dance form was Pandit Birju Maharaj associated?',
    $json$[{"key":"A","text_hi":"भरतनाट्यम","text_en":"Bharatanatyam"},{"key":"B","text_hi":"कथकली","text_en":"Kathakali"},{"key":"C","text_hi":"मणिपुरी","text_en":"Manipuri"},{"key":"D","text_hi":"कथक","text_en":"Kathak"}]$json$::jsonb, 'D',
    'उत्तर भारत और लखनऊ घराने का विश्वप्रसिद्ध शास्त्रीय नृत्य।', 'The celebrated North Indian classical dance of the Lucknow Gharana.',
    'पं. बिरजू महाराज लखनऊ घराने के विश्वविख्यात कथक नर्तक थे।', 'Pt. Birju Maharaj was the legendary maestro of Kathak.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'गंडा नज़राना राशि', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    'बिरजू महाराज ने अपने पिता (बाबूजी) को गंडा बाँधने के समय कितने रुपये नज़राना दिया था?',
    'How much Nazrana did Birju Maharaj give his father at his Ganda initiation?',
    $json$[{"key":"A","text_hi":"500 रुपये","text_en":"Rs. 500"},{"key":"B","text_hi":"200 रुपये","text_en":"Rs. 200"},{"key":"C","text_hi":"100 रुपये","text_en":"Rs. 100"},{"key":"D","text_hi":"1000 रुपये","text_en":"Rs. 1,000"}]$json$::jsonb, 'A',
    'उन्होंने दो प्रोग्राम करके यह राशि एकत्रित की थी।', 'He earned this exact sum from two performances.',
    'बिरजू महाराज ने दो प्रोग्राम कर 500 रुपये कमाए और पिताजी को नज़राना देकर गंडा बँधवाया।', 'Birju Maharaj offered Rs. 500 as Nazrana to his father.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'संगीत नाटक अकादमी अवार्ड', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'पं. बिरजू महाराज को किस उम्र में "संगीत नाटक अकादमी अवार्ड" प्राप्त हुआ था?',
    'At what age did Pt. Birju Maharaj receive the Sangeet Natak Akademi Award?',
    $json$[{"key":"A","text_hi":"18 वर्ष की उम्र में","text_en":"At age 18"},{"key":"B","text_hi":"21 वर्ष की उम्र में","text_en":"At age 21"},{"key":"C","text_hi":"35 वर्ष की उम्र में","text_en":"At age 35"},{"key":"D","text_hi":"27 वर्ष की उम्र में","text_en":"At age 27"}]$json$::jsonb, 'D',
    'तीस वर्ष से तीन साल पहले उन्हें यह राष्ट्रीय सम्मान मिला था।', 'Three years before turning thirty.',
    'पं. बिरजू महाराज को मात्र 27 वर्ष की उम्र में संगीत नाटक अकादमी अवार्ड मिला था।', 'He received the Sangeet Natak Akademi Award at age 27.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'साक्षात्कारकर्ता पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"जित-जित मैं निरखत हूँ" पाठ में पं. बिरजू महाराज का साक्षात्कार किसने लिया है?',
    'Who conducted the interview with Pt. Birju Maharaj in "Jit-Jit Main Nirkhat Hoon"?',
    $json$[{"key":"A","text_hi":"शाश्वती","text_en":"Shashwati"},{"key":"B","text_hi":"कपिला जी","text_en":"Kapila ji"},{"key":"C","text_hi":"रश्मि वाजपेयी","text_en":"Rashmi Vajpeyi"},{"key":"D","text_hi":"वेरोनिक","text_en":"Veronique"}]$json$::jsonb, 'C',
    'वे बिरजू महाराज की शिष्या और "नटरंग" पत्रिका की संपादक हैं।', 'His disciple and the editor of Natrang journal.',
    'बिरजू महाराज की शिष्या रश्मि वाजपेयी ने यह प्रसिद्ध साक्षात्कार लिया था।', 'Rashmi Vajpeyi interviewed Pt. Birju Maharaj.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'पिता के निधन के समय आयु', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2024',
    'जब बिरजू महाराज के पिता अच्छन महाराज का निधन हुआ, तब बिरजू महाराज की उम्र कितनी थी?',
    'How old was Birju Maharaj when his father Achchan Maharaj passed away?',
    $json$[{"key":"A","text_hi":"6 वर्ष","text_en":"6 years"},{"key":"B","text_hi":"साढ़े नौ वर्ष","text_en":"9.5 years"},{"key":"C","text_hi":"14 वर्ष","text_en":"14 years"},{"key":"D","text_hi":"18 वर्ष","text_en":"18 years"}]$json$::jsonb, 'B',
    'दस साल पूरे होने से ठीक छह महीने पहले।', 'Six months shy of his tenth birthday.',
    'जब पिता अच्छन महाराज (54 वर्ष की उम्र में) का निधन हुआ, तब बिरजू महाराज मात्र साढ़े नौ वर्ष के थे।', 'Birju Maharaj was only nine and a half years old when his father died.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'Exam Pool: साहित्य अकादमी कृति', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'डॉ. रामविलास शर्मा को उनकी किस रचना पर साहित्य अकादमी पुरस्कार प्राप्त हुआ?',
    'For which book did Dr. Ramvilas Sharma win the Sahitya Akademi Award?',
    $json$[{"key":"A","text_hi":"निराला की साहित्य साधना","text_en":"Nirala ki Sahitya Sadhana"},{"key":"B","text_hi":"परंपरा का मूल्यांकन","text_en":"Parampara ka Mulyankan"},{"key":"C","text_hi":"भारतेंदु हरिश्चंद्र","text_en":"Bharatendu Harishchandra"},{"key":"D","text_hi":"भाषा और समाज","text_en":"Bhasha aur Samaj"}]$json$::jsonb, 'A',
    'महाकवि सूर्यकांत त्रिपाठी "निराला" पर केंद्रित उनकी महान आलोचनात्मक कृति।', 'His monumental study of poet Suryakant Tripathi Nirala.',
    'डॉ. रामविलास शर्मा को "निराला की साहित्य साधना" पर साहित्य अकादमी पुरस्कार मिला था।', 'He won the Sahitya Akademi Award for Nirala ki Sahitya Sadhana.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'Exam Pool: सीताराम बागला प्रसंग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    'बिरजू महाराज ने संघर्ष के दिनों में किस अमीर लड़के को नृत्य की ट्यूशन पढ़ाते हुए अपना रियाज़ जारी रखा?',
    'Which wealthy boy did Birju Maharaj tutor in dance while continuing his own practice?',
    $json$[{"key":"A","text_hi":"राममोहन","text_en":"Rammohan"},{"key":"B","text_hi":"कृष्णमोहन","text_en":"Krishnamohan"},{"key":"C","text_hi":"सीताराम बागला","text_en":"Sitaram Bagla"},{"key":"D","text_hi":"प्रदीप","text_en":"Pradeep"}]$json$::jsonb, 'C',
    'कलकत्ता के अमीर परिवार का लड़का जो खुद डांस सीखता था और बिरजू को भी रियाज़ का अवसर मिलता था।', 'A wealthy boy from Calcutta who paid for dance tuition.',
    'साक्षात्कार में बिरजू महाराज बताते हैं कि सीताराम बागला को ट्यूशन पढ़ाते समय उन्हें भी अभ्यास का पूरा समय मिलता था।', 'Birju Maharaj tutored Sitaram Bagla during his early struggling years.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'Exam Pool: लॉर्ड बायरन भाषा', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2023',
    '"परंपरा का मूल्यांकन" पाठ में उल्लिखित कवि "बायरन" किस भाषा के कवि थे?',
    'In "Parampara ka Mulyankan", poet Byron belonged to which language?',
    $json$[{"key":"A","text_hi":"संस्कृत","text_en":"Sanskrit"},{"key":"B","text_hi":"रूसी","text_en":"Russian"},{"key":"C","text_hi":"फ्रेंच","text_en":"French"},{"key":"D","text_hi":"अंग्रेज़ी","text_en":"English"}]$json$::jsonb, 'D',
    'शेक्सपियर के देश (इंग्लैंड) के प्रसिद्ध स्वच्छंदतावादी कवि।', 'A celebrated Romantic poet from Shakespeare’s homeland.',
    'लॉर्ड बायरन अंग्रेज़ी भाषा के प्रसिद्ध कवि थे।', 'Lord Byron was an eminent English poet.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'Exam Pool: बिरजू महाराज के चाचा', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2022',
    'पं. बिरजू महाराज के प्रसिद्ध कथक-नर्तक चाचा का नाम क्या था?',
    'Who was a famous Kathak-dancer uncle of Pt. Birju Maharaj?',
    $json$[{"key":"A","text_hi":"उस्ताद बिस्मिल्ला खाँ","text_en":"Ustad Bismillah Khan"},{"key":"B","text_hi":"शंभू महाराज (एवं लच्छू महाराज)","text_en":"Shambhu Maharaj (and Lachhu Maharaj)"},{"key":"C","text_hi":"अच्छन महाराज","text_en":"Achchan Maharaj"},{"key":"D","text_hi":"कुमार गंधर्व","text_en":"Kumar Gandharva"}]$json$::jsonb, 'B',
    'अच्छन महाराज उनके पिता थे; उनके दोनों भाई भी महान कथक गुरु थे।', 'Achchan Maharaj was his father; recall his father’s famous brothers.',
    'शंभू महाराज और लच्छू महाराज पं. बिरजू महाराज के चाचा थे, जबकि अच्छन महाराज उनके पिता थे।', 'Shambhu Maharaj and Lachhu Maharaj were Pt. Birju Maharaj’s uncles.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'परंपरा का ज्ञान किनके लिए सबसे अधिक आवश्यक है और क्यों? डॉ. रामविलास शर्मा के निबंध के आधार पर लिखिए।',
    'For whom is knowledge of literary tradition most essential and why? Answer per Dr. Ramvilas Sharma.',
    NULL, NULL,
    'लकीर के फकीर न होने वाले युग-परिवर्तनकारी साहित्यकारों और पुराने के विवेकपूर्ण मूल्यांकन — दोनों बिंदुओं को लिखें।', 'Highlight era-transforming progressive writers and critical evaluation of heritage.',
    NULL, NULL,
    'डॉ. रामविलास शर्मा के निबंध *परंपरा का मूल्यांकन* के अनुसार:
1. **युग-परिवर्तनकारी साहित्यकारों के लिए आवश्यक:** परंपरा का ज्ञान उनके लिए सबसे अधिक आवश्यक है जो लकीर के फकीर नहीं हैं, बल्कि साहित्य में **युग-परिवर्तन** और **क्रांतिकारी साहित्य** की रचना करना चाहते हैं।
2. **क्यों आवश्यक है:** परंपरा का वैज्ञानिक मूल्यांकन करने से ही लेखक यह समझ पाता है कि अतीत का कौन-सा अंश प्रगतिशील व जीवंत है और किसे त्यागकर नए समाज के अनुकूल सृजन करना है।', 'According to Dr. Ramvilas Sharma’s *Parampara ka Mulyankan*:
1. **Needed most by era-transforming writers:** Knowledge of tradition is indispensable for progressive writers who reject blind imitation and seek to create revolutionary literature.
2. **Why it matters:** Critically evaluating literary heritage empowers writers to distinguish living, humane values from dead conventions while forging new art.',
    $json$[{"cue_hi":"युग-परिवर्तन व क्रांतिकारी साहित्य रचने वालों के लिए आवश्यक","cue_en":"Essential for progressive, era-transforming writers"},{"cue_hi":"विवेकपूर्ण मूल्यांकन से उपयोगी और त्याज्य का निर्णय","cue_en":"Critical evaluation separates living heritage from dead custom"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"लकीर के फकीर न बनकर युग-परिवर्तनकारी साहित्यकारों का उल्लेख","criterion_en":"Identifying progressive, era-transforming writers"},{"step_no":2,"marks":1,"criterion_hi":"परंपरा के मूल्यांकन द्वारा नवीन क्रांतिकारी सृजन का कारण स्पष्ट करना","criterion_en":"Explaining how critical evaluation guides new creative work"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0005-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch5', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    '"जित-जित मैं निरखत हूँ" साक्षात्कार के आधार पर पं. बिरजू महाराज के जीवन-संघर्ष, गुरु-भक्ति और कथक-साधना पर प्रकाश डालिए।',
    'Based on the interview "Jit-Jit Main Nirkhat Hoon", illuminate Pt. Birju Maharaj’s struggle, devotion to his Guru, and mastery of Kathak.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में लिखें: जन्म व लखनऊ घराना, गंडा-बंधन व पिता का निधन, आर्थिक संघर्ष व अम्मा का योगदान, तथा राष्ट्रीय सम्मान व कला-प्रेम।', 'Write in 4 headings: Birth & Lucknow Gharana, Ganda & Father’s Passing, Hardship & Amma’s Guidance, and National Acclaim.',
    NULL, NULL,
    'रश्मि वाजपेयी द्वारा लिए गए साक्षात्कार *जित-जित मैं निरखत हूँ* में कथक सम्राट **पं. बिरजू महाराज** का संघर्षमय और प्रेरणादायी जीवन साकार हो उठता है:
1. **लखनऊ घराने की सातवीं पीढ़ी:** 4 फरवरी 1938 को लखनऊ में जन्मे बिरजू महाराज अपने घराने की सातवीं पीढ़ी के महान कथक नर्तक थे। उनके पिता **अच्छन महाराज** तथा चाचा **शंभू व लच्छू महाराज** प्रसिद्ध कलाकार थे। मात्र 6 वर्ष की उम्र में उन्होंने पहला मंचीय प्रदर्शन किया।
2. **गंडा-बंधन एवं पिता का असामयिक निधन:** पिता को गुरु मानकर बिरजू ने दो प्रोग्राम से कमाए **500 रुपये** नज़राना देकर गंडा बँधवाया। जब वे मात्र **साढ़े नौ साल** के थे, तब 54 वर्ष की आयु में पिताजी का निधन हो गया। घर में अंतिम संस्कार व दसवें-तेरहवीं तक के पैसे न थे — तब नन्हे बिरजू ने प्रोग्राम कर पैसे जुटाए।
3. **अथक साधना और अम्मा की भूमिका:** संघर्ष के दिनों में उन्होंने **सीताराम बागला** को ट्यूशन पढ़ाते हुए रियाज़ जारी रखा और दिल्ली के **हिंदुस्तानी डांस म्यूजिक** से जुड़े। वे अपनी **अम्मा (माताजी)** को अपना सबसे बड़ा **जज (गुरुआइन)** मानते थे जो उनकी हर बारीकी परखती थीं।
4. **सम्मान एवं सर्वतोमुखी कला-प्रेम:** निरंतर तपस्या के बल पर मात्र **27 वर्ष** की आयु में उन्हें **संगीत नाटक अकादमी अवार्ड** मिला। कथक के साथ-साथ तबला, सितार, गिटार, हारमोनियम व बांसुरी पर अधिकार तथा रश्मि, शाश्वती आदि शागिर्दों को तैयार करना उनकी सच्ची कला-साधना का प्रमाण है।', 'Rashmi Vajpeyi’s interview *Jit-Jit Main Nirkhat Hoon* vividly portrays Kathak legend **Pt. Birju Maharaj’s** inspiring life of discipline and devotion:
1. **Lucknow Gharana Legacy:** Born 4 February 1938 in Lucknow, he represented the 7th generation of the Lucknow Gharana under father **Achchan Maharaj** and uncles **Shambhu and Lachhu Maharaj**, performing on stage by age 6.
2. **Sacred Ganda & Early Bereavement:** He earned **Rs. 500** from two shows as *Nazrana* to receive the *Ganda* from his father. Orphaned at **9.5 years**, he bravely danced in two programs to fund his father’s last rites.
3. **Perseverance & Amma’s Guidance:** Tutoring **Sitaram Bagla** to sustain practice and joining **Hindustani Dance Music** in Delhi, he revered his **mother (Amma)** as his truest critic and *guruain*.
4. **National Recognition:** Relentless *riyaz* won him the **Sangeet Natak Akademi Award at age 27**, alongside mastery of multiple instruments and a rich lineage of disciples.',
    $json$[{"cue_hi":"4 फरवरी 1938 लखनऊ — 7वीं पीढ़ी (अच्छन, शंभू, लच्छू महाराज)","cue_en":"4 Feb 1938 Lucknow — 7th gen Kathak"},{"cue_hi":"500 रुपये गंडा नज़राना व 9.5 वर्ष की आयु में पिता का निधन","cue_en":"Rs. 500 Ganda & orphaned at 9.5"},{"cue_hi":"सीताराम बागला ट्यूशन, दिल्ली संस्थान व अम्मा सबसे बड़ी जज","cue_en":"Sitaram Bagla, Delhi school & Amma as judge"},{"cue_hi":"27 वर्ष में संगीत नाटक अकादमी अवार्ड व वाद्य-यंत्रों पर अधिकार","cue_en":"Akademi Award at 27 & multi-instrument mastery"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"जन्म, लखनऊ घराने की 7वीं पीढ़ी व आरंभिक नृत्य-परिचय","criterion_en":"Birth, 7th generation Lucknow Gharana, and early start"},{"step_no":2,"marks":1.5,"criterion_hi":"500 रुपये गंडा-बंधन व 9.5 वर्ष में पिता के निधन का संघर्ष","criterion_en":"Rs. 500 Ganda ritual and father’s passing at age 9.5"},{"step_no":3,"marks":1.5,"criterion_hi":"रियाज़, सीताराम बागला प्रसंग और अम्मा की जज-भूमिका","criterion_en":"Perseverance, tutoring, and Amma’s role as judge"},{"step_no":4,"marks":1,"criterion_hi":"27 वर्ष में संगीत नाटक अकादमी अवार्ड व कला-साधना का निष्कर्ष","criterion_en":"Akademi Award at 27 and concluding artistic tribute"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-10-MIL-HI-CH6 — Avignon (Ashok Vajpeyi) & Machhli (Vinod Kumar Shukla)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: आविन्यों (अशोक वाजपेयी) + मछली (विनोद कुमार शुक्ल)",
  "title_en": "30-Second Mindmap: Avignon & Machhli",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin6-root",
    "label_hi": "आविन्यों एवं मछली",
    "label_en": "Creative Solitude & Childhood Empathy",
    "subtitle_hi": "गोधूलि-2, गद्य 9–10 · अशोक वाजपेयी एवं विनोद कुमार शुक्ल",
    "subtitle_en": "Godhuli-2, Prose 9–10 · Ashok Vajpeyi & V.K. Shukla"
  },
  "branches": [
    {
      "id": "hin6-b1",
      "label_hi": "1. अशोक वाजपेयी व आविन्यों",
      "label_en": "1. Ashok Vajpeyi & Avignon",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin6-b1a",
          "label_hi": "जन्म: 16 जनवरी 1941 (दुर्ग, छत्तीसगढ़) | \"कहीं नहीं वहीं\" (साहित्य अकादमी)",
          "label_en": "Born: 16 Jan 1941 (Durg, CG) | Sahitya Akademi: Kahin Nahin Wahin"
        },
        {
          "id": "hin6-b1b",
          "label_hi": "आविन्यों: दक्षिण फ्रांस में रोन नदी किनारे (पोप की पुरानी राजधानी) | दूसरी ओर विलनव",
          "label_en": "Avignon: Southern France on River Rhone (old Papal city) | Villeneuve across"
        }
      ]
    },
    {
      "id": "hin6-b2",
      "label_hi": "2. ला शत्रूज में 19 दिन व कला",
      "label_en": "2. 19 Days at La Chartreuse",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin6-b2a",
          "label_hi": "ला शत्रूज (कार्थूसियन ईसाई मठ) में 19 दिन: 35 कविताएँ व 27 गद्य रचनाएँ लिखीं",
          "label_en": "19 days at La Chartreuse monastery: wrote 35 poems & 27 prose pieces"
        },
        {
          "id": "hin6-b2b",
          "label_hi": "पीटर ब्रुक का \"महाभारत\" | पिकासो की कृति \"ला मादामोजेल द आविन्यों\"",
          "label_en": "Peter Brook’s Mahabharata | Picasso’s Les Demoiselles d’Avignon"
        }
      ]
    },
    {
      "id": "hin6-b3",
      "label_hi": "3. विनोद कुमार शुक्ल व मछली",
      "label_en": "3. Vinod Kumar Shukla & Machhli",
      "color": "#047857",
      "children": [
        {
          "id": "hin6-b3a",
          "label_hi": "जन्म: 1 जनवरी 1937 (राजनांदगाँव, छत्तीसगढ़) | कहानी संग्रह: \"महाविद्यालय\"",
          "label_en": "Born: 1 Jan 1937 (Rajnandgaon, CG) | Story from Mahavidyalaya"
        },
        {
          "id": "hin6-b3b",
          "label_hi": "पिताजी ने 3 मछलियाँ खरीदीं (1 मरी, 2 जिंदा) | संतू मछली को कुएँ में डालना चाहता था",
          "label_en": "Father bought 3 fish (1 dead, 2 alive) | Santu wanted to keep one in the well"
        }
      ]
    },
    {
      "id": "hin6-b4",
      "label_hi": "4. पात्र व प्रतीकात्मक संवेदना",
      "label_en": "4. Characters & Symbolic Depth",
      "color": "#B45309",
      "children": [
        {
          "id": "hin6-b4a",
          "label_hi": "संतू (भीगता हुआ), भग्गू (नौकर), दीदी (सिसकती हुई), नरेन (दीदी का प्रेमी), माँ",
          "label_en": "Santu, Bhaggu (servant), Didi (sobbing), Naren, and Mother"
        },
        {
          "id": "hin6-b4b",
          "label_hi": "मरी मछली की आँखों में परछाईं नहीं दिखती | मछली व दीदी की छटपटाहट का समानांतरण",
          "label_en": "No reflection in dead fish’s eyes | Parallel between trapped fish and Didi’s grief"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin6-sec1",
    "order": 1,
    "heading_hi": "1. अशोक वाजपेयी एवं विनोद कुमार शुक्ल का जीवन-परिचय व रचना-संसार",
    "heading_en": "1. Biographies & Literary Worlds of Ashok Vajpeyi & Vinod Kumar Shukla",
    "analogy_hi": "दोनों ही लेखक छत्तीसगढ़ की सांस्कृतिक धरती से जुड़े समकालीन हिंदी के शिखर हस्ताक्षर हैं। **अशोक वाजपेयी** दक्षिण फ्रांस के शांत ईसाई मठ में बैठकर कला, पत्थर और नदी का संगीत सुनते हैं, जबकि **विनोद कुमार शुक्ल** एक साधारण भारतीय घर के नहानघर और रसोई में नन्हे **संतू** की आँखों से करुणा और स्त्री-पीड़ा का गहरा संसार खोल देते हैं।",
    "analogy_en": "Both masters hail from Chhattisgarh. **Ashok Vajpeyi** listens to art, stone, and the Rhone River in a quiet French monastery, while **Vinod Kumar Shukla** reveals tenderness and silent domestic pain through young **Santu’s** eyes.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "अशोक वाजपेयी (1941–) एवं विनोद कुमार शुक्ल (1937–) — प्रमुख साहित्यिक कालक्रम",
      "title_en": "Ashok Vajpeyi & Vinod Kumar Shukla — Key Literary Timeline",
      "caption_hi": "BSEB OMR में पूछे जाने वाले जन्म-वर्ष, पुस्तकें एवं सम्मान",
      "caption_en": "Key birth years, collections, and awards tested in BSEB OMR",
      "events": [
        {
          "year": "1 जनवरी 1937",
          "title_hi": "विनोद कुमार शुक्ल का जन्म (राजनांदगाँव, छत्तीसगढ़)",
          "title_en": "Birth of Vinod Kumar Shukla (Rajnandgaon, CG)",
          "detail_hi": "इंदिरा गांधी कृषि विश्वविद्यालय में प्राध्यापक; \"नौकर की कमीज\", \"दीवार में एक खिड़की रहती थी\", \"महाविद्यालय\"।",
          "detail_en": "Acclaimed novelist and poet; authored Naukar Ki Kameez and Mahavidyalaya.",
          "highlight": true
        },
        {
          "year": "16 जनवरी 1941",
          "title_hi": "अशोक वाजपेयी का जन्म (दुर्ग, छत्तीसगढ़)",
          "title_en": "Birth of Ashok Vajpeyi (Durg, CG)",
          "detail_hi": "पिता परमानंद वाजपेयी, माता निर्मला देवी; मूल निवास सागर (म.प्र.); पत्रिकाएँ: पूर्वग्रह, पहचान, समवेत, बहुवचन।",
          "detail_en": "Poet, critic, and editor of Purvagraha, Pahchan, and Bahuvachan.",
          "highlight": true
        },
        {
          "year": "24 अक्टू. – 10 नव. 1994",
          "title_hi": "अशोक वाजपेयी का ला शत्रूज (आविन्यों) में 19 दिनों का प्रवास",
          "title_en": "Ashok Vajpeyi’s 19-Day Residency at La Chartreuse",
          "detail_hi": "हिंदी टाइपराइटर, पुस्तकें व संगीत-टेप लेकर गए; 19 दिन में 35 कविताएँ और 27 गद्य रचनाएँ लिखीं।",
          "detail_en": "Brought Hindi typewriter, books, and music tapes; composed 35 poems and 27 prose pieces.",
          "highlight": true
        },
        {
          "year": "1994 / 1999",
          "title_hi": "दोनों साहित्यकारों को साहित्य अकादमी पुरस्कार",
          "title_en": "Sahitya Akademi Awards to Both Authors",
          "detail_hi": "अशोक वाजपेयी को \"कहीं नहीं वहीं\" (1994) तथा विनोद कुमार शुक्ल को \"दीवार में एक खिड़की रहती थी\" (1999) पर।",
          "detail_en": "Ashok Vajpeyi (Kahin Nahin Wahin) & Vinod Kumar Shukla (Deewar Mein Ek Khidki Rahti Thi)."
        },
        {
          "year": "2004",
          "title_hi": "अशोक वाजपेयी को फ्रेंच सरकार का सम्मान",
          "title_en": "French Government Honour to Ashok Vajpeyi",
          "detail_hi": "फ्रेंच सरकार ने \"ऑफिसर ऑफ द ऑर्डर ऑफ क्रॉस (2004)\" सम्मान से अलंकृत किया।",
          "detail_en": "Awarded Officer of the Order of Arts & Letters by the French government."
        }
      ]
    },
    "concept_md_hi": "### भाग क — अशोक वाजपेयी (आविन्यों — ललित रचना / यात्रा-वृत्तांत)\n- **जन्म:** **16 जनवरी 1941**, दुर्ग (छत्तीसगढ़) | माता: **निर्मला देवी**, पिता: **परमानंद वाजपेयी**।\n- **प्रमुख रचनाएँ:** *शहर अब भी संभावना है*, *एक पतंग अनंत में*, *अगर इतने से*, *तत्पुरुष*, *कहीं नहीं वहीं* (**साहित्य अकादमी**), *बहुरि अकेला*, *थोड़ी-सी जगह*, *आविन्यों*, *फिलहाल*।\n- **संपादित पत्रिकाएँ:** *समवेत*, *पहचान*, *पूर्वग्रह*, *बहुवचन*, *कविता एशिया*।\n\n### भाग ख — विनोद कुमार शुक्ल (मछली — कहानी)\n- **जन्म:** **1 जनवरी 1937**, राजनांदगाँव (छत्तीसगढ़)।\n- **प्रमुख रचनाएँ:** *लगभग जयहिंद*, *वह आदमी नया गरम कोट पहनकर चला गया विचार की तरह* (कविता); *नौकर की कमीज*, *खिलेगा तो देखेंगे*, *दीवार में एक खिड़की रहती थी* (उपन्यास); *पेड़ पर कमरा* और ***महाविद्यालय*** (कहानी संग्रह — **\"मछली\" कहानी \"महाविद्यालय\" संग्रह से ली गई है**)।",
    "concept_md_en": "### Part A — Ashok Vajpeyi (Avignon — Literary Travelogue)\n- **Born:** 16 Jan 1941, Durg (Chhattisgarh) | Parents: Parmanand Vajpeyi & Nirmala Devi.\n- **Key Works:** *Shahar Ab Bhi Sambhavna Hai*, *Kahin Nahin Wahin* (Sahitya Akademi), *Avignon*.\n\n### Part B — Vinod Kumar Shukla (Machhli — Short Story)\n- **Born:** 1 Jan 1937, Rajnandgaon (Chhattisgarh).\n- **Source Collection:** *Machhli* is taken from his story collection ***Mahavidyalaya***; famous novels include *Naukar Ki Kameez* and *Deewar Mein Ek Khidki Rahti Thi*.",
    "exam_tip_hi": "OMR में दो स्रोत-प्रश्न बेहद आम हैं: **\"मछली\" कहानी किस कहानी-संग्रह से ली गई है?** — **महाविद्यालय**; और **\"आविन्यों\" पाठ की विधा क्या है?** — **ललित रचना (यात्रा-वृत्तांत)**।",
    "exam_tip_en": "Must-know OMR pairings: *Machhli* <- ***Mahavidyalaya*** collection; *Avignon* genre = **Lalit Rachna (Travelogue)**.",
    "glossary_terms": [
      {
        "term_hi": "ला शत्रूज",
        "term_en": "La Chartreuse (Carthusian Monastery)",
        "pronunciation_hi": "ला श-त्रूज",
        "definition_hi": "विलनव-ल-आविन्यों में स्थित 14वीं सदी का कार्थूसियन संप्रदाय का ईसाई मठ, जो आज प्रसिद्ध कला-केंद्र है।",
        "definition_en": "14th-century Carthusian monastery in Villeneuve-les-Avignon, now a renowned arts residency."
      },
      {
        "term_hi": "विलनव",
        "term_en": "Villeneuve-les-Avignon",
        "pronunciation_hi": "वि-ल-नव",
        "definition_hi": "रोन नदी के दूसरी ओर बसा छोटा-सा गाँव/नई बस्ती, जिसका शाब्दिक अर्थ है \"नया गाँव\"।",
        "definition_en": "Town across the Rhone from Avignon, literally meaning \"New Village\"."
      }
    ],
    "quick_check": {
      "q_hi": "विनोद कुमार शुक्ल की कहानी \"मछली\" उनके किस कहानी-संग्रह से संकलित है?",
      "q_en": "From which story collection by Vinod Kumar Shukla is \"Machhli\" taken?",
      "answer_hi": "**महाविद्यालय** कहानी-संग्रह से।",
      "answer_en": "From the collection **Mahavidyalaya**."
    }
  },
  {
    "id": "hin6-sec2",
    "order": 2,
    "heading_hi": "2. आविन्यों: रोन नदी, ला शत्रूज में 19 दिनों का सृजन, पिकासो और कला-दर्शन",
    "heading_en": "2. Avignon: The Rhone River, 19 Days of Creation at La Chartreuse & Picasso",
    "analogy_hi": "जैसे राजगीर या बोधगया की शांत वादियाँ ध्यान और साधना को जगाती हैं, वैसे ही दक्षिण फ्रांस की **रोन नदी** के किनारे बसे **ला शत्रूज** मठ के एकांत ने अशोक वाजपेयी के भीतर सृजन की ऐसी धारा बहाई कि मात्र **19 दिनों** में उन्होंने **35 कविताएँ और 27 गद्य रचनाएँ** रच डालीं!",
    "analogy_en": "Just as the tranquil valleys of Bodh Gaya inspire contemplation, the monastic solitude of **La Chartreuse** on France’s **Rhone River** inspired Ashok Vajpeyi to write **35 poems and 27 prose pieces** in just **19 days**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ \"आविन्यों\" — सभी महत्वपूर्ण स्थान, संख्याएँ एवं कला-संदर्भ (OMR मास्टर तालिका)",
      "title_en": "Chapter \"Avignon\" — Master Table of Places, Numbers & Art References",
      "caption_hi": "BSEB मैट्रिक के हर OMR व 2M प्रश्न की 100% कवरेज",
      "caption_en": "100% coverage of every OMR and 2M detail in Avignon",
      "headers_hi": [
        "तथ्य / नाम",
        "पाठ में सटीक विवरण",
        "बोर्ड प्रश्न संकेत"
      ],
      "headers_en": [
        "Entity / Term",
        "Exact Textbook Detail",
        "Exam Tip"
      ],
      "rows": [
        {
          "cells_hi": [
            "आविन्यों कहाँ है?",
            "दक्षिण फ्रांस में रोन नदी के किनारे बसा एक प्राचीन मध्ययुगीन शहर, जो कभी पोप की राजधानी थी।",
            "रोन नदी के किनारे बसा शहर -> आविन्यों (दक्षिण फ्रांस)।"
          ],
          "cells_en": [
            "Location of Avignon",
            "Medieval town on the Rhone River in southern France; former capital of the Popes.",
            "City on the Rhone in southern France -> Avignon."
          ]
        },
        {
          "cells_hi": [
            "ला शत्रूज क्या है?",
            "विलनव-ल-आविन्यों में 14वीं सदी का कार्थूसियन संप्रदाय का ईसाई मठ, जहाँ अब कला-केंद्र है।",
            "ला शत्रूज क्या है? -> ईसाई मठ (कार्थूसियन संप्रदाय)।"
          ],
          "cells_en": [
            "What is La Chartreuse?",
            "14th-century Carthusian Christian monastery in Villeneuve, now a cultural center.",
            "La Chartreuse -> Christian monastery."
          ]
        },
        {
          "cells_hi": [
            "19 दिन का प्रवास (1994)",
            "24 अक्टूबर से 10 नवंबर 1994 तक कुल 19 दिन ठहरे; 35 कविताएँ और 27 गद्य रचनाएँ लिखीं।",
            "दिन: 19 | कविताएँ: 35 | गद्य: 27।"
          ],
          "cells_en": [
            "19-Day Stay (1994)",
            "Stayed 24 Oct – 10 Nov 1994 (19 days); wrote 35 poems and 27 prose pieces.",
            "Numbers: 19 days, 35 poems, 27 prose pieces."
          ]
        },
        {
          "cells_hi": [
            "साथ ले गया सामान",
            "हिंदी का टाइपराइटर, तीन-चार पुस्तकें और कुछ संगीत के टेप (केवल सृजन-सामग्री)।",
            "लेखक आविन्यों क्या साथ ले गए थे? (2M PYQ)।"
          ],
          "cells_en": [
            "Items Carried Along",
            "Hindi typewriter, 3–4 books, and a few music tapes.",
            "Direct 2-mark BSEB PYQ."
          ]
        },
        {
          "cells_hi": [
            "पीटर ब्रुक व पिकासो",
            "10 वर्ष पहले पीटर ब्रुक का विवादास्पद \"महाभारत\" देखने गए; पिकासो की कृति \"ला मादामोजेल द आविन्यों\"।",
            "पिकासो क्या थे? -> महान चित्रकार; पीटर ब्रुक -> महाभारत।"
          ],
          "cells_en": [
            "Peter Brook & Picasso",
            "First visited 10 years earlier for Peter Brook’s Mahabharata; Picasso painted Les Demoiselles d’Avignon.",
            "Picasso -> painter; Peter Brook -> Mahabharata."
          ]
        },
        {
          "cells_hi": [
            "संयुक्त कविताएँ व नदी-प्रतीक",
            "आंद्रे ब्रेताँ, रेने शा व पाल एलुआर ने 30 संयुक्त कविताएँ लिखीं; लेखक की कविता \"नदी के किनारे भी नदी है\" व \"प्रतीक्षा करते हैं पत्थर\"।",
            "प्रतीक्षा करते हैं पत्थर किसकी रचना है? -> अशोक वाजपेयी।"
          ],
          "cells_en": [
            "Joint Poems & River Motif",
            "Andre Breton, Rene Char & Paul Eluard wrote ~30 joint poems; Vajpeyi wrote \"Nadi ke Kinare bhi Nadi Hai\".",
            "Author of \"Pratiksha Karte Hain Patthar\" -> Ashok Vajpeyi."
          ]
        }
      ]
    },
    "concept_md_hi": "### आविन्यों का साहित्यिक सौंदर्य (कविता व नदी-दर्शन)\n- **आविन्यों और विलनव का संबंध:** रोन नदी के एक तट पर प्राचीन आविन्यों बसा है और दूसरी ओर **विलनव-ल-आविन्यों** (अर्थात् आविन्यों का नया गाँव)। फ्रेंच शासकों ने पोप की गतिविधियों पर नज़र रखने के लिए विलनव में किला और मठ (**ला शत्रूज**) बनवाया था।\n- **हर वर्ष का रंग-समारोह:** गर्मियों में फ्रांस और यूरोप का एक अत्यंत प्रसिद्ध व लोकप्रिय **रंग-समारोह (थिएटर फेस्टिवल)** प्रतिवर्ष आविन्यों में होता है — हर जगह नाटक, संगीत व कला के रंगमंच सजते हैं।\n- **नदी और कविता में समानता (अति महत्वपूर्ण 2M प्रश्न):** लेखक बताते हैं कि **नदी और कविता** दोनों में निरंतर प्रवाह है, दोनों अपने तटों व समाज से बहुत कुछ ग्रहण करती हुई आगे बढ़ती हैं और दोनों कभी रिक्त नहीं होतीं। वे **विनोद कुमार शुक्ल** की कविता *\"नदी चेहरा लोगों से मिलने जाने की...\"* का भी आत्मीय उल्लेख करते हैं।\n- **कुमार गंधर्व का स्मरण:** ला शत्रूज के शांत पत्थर-आँगन में बैठकर लेखक को भारत के महान शास्त्रीय गायक **कुमार गंधर्व** के स्वर याद आते हैं।",
    "concept_md_en": "### Poetic Depth of \"Avignon\"\n- **Avignon & Villeneuve:** Across the Rhone River from medieval Papal Avignon stands *Villeneuve* (\"New Village\"), home to the 14th-century Carthusian monastery **La Chartreuse**.\n- **Annual Arts Festival:** Every summer Avignon hosts one of Europe’s premier theatre and arts festivals.\n- **River & Poetry Parallel (Classic 2M PYQ):** Both a river and a poem flow continuously, absorbing life’s diversity without ever running dry.",
    "exam_tip_hi": "इन तीन संख्याओं को सूत्र बनाकर याद रखें: **\"19 दिन = 35 कविता + 27 गद्य\"**! साथ ही पिकासो की पेंटिंग **\"ला मादामोजेल द आविन्यों\"** और **कार्थूसियन संप्रदाय** कभी न भूलें।",
    "exam_tip_en": "Formula lock: **19 days = 35 poems + 27 prose**; Picasso’s painting = *Les Demoiselles d’Avignon*; Carthusian order.",
    "glossary_terms": [
      {
        "term_hi": "रंग-समारोह",
        "term_en": "Theatre & Performing Arts Festival",
        "pronunciation_hi": "रंग-स-मा-रोह",
        "definition_hi": "नाटक, संगीत और नृत्य का भव्य वार्षिक उत्सव (आविन्यों में गर्मियों में आयोजित)।",
        "definition_en": "Grand annual festival of drama, music, and theatre held each summer in Avignon."
      },
      {
        "term_hi": "कार्थूसियन संप्रदाय",
        "term_en": "Carthusian Monastic Order",
        "pronunciation_hi": "कार्-थू-सि-यन सं-प्र-दाय",
        "definition_hi": "मौन साधना में विश्वास रखने वाला ईसाई संप्रदाय जिसका मठ \"ला शत्रूज\" था।",
        "definition_en": "Contemplative Christian order devoted to silence that built La Chartreuse."
      }
    ],
    "quick_check": {
      "q_hi": "अशोक वाजपेयी ला शत्रूज में कुल कितने दिन रहे और उन्होंने कितनी कविताएँ व गद्य रचनाएँ लिखीं?",
      "q_en": "How many days did Ashok Vajpeyi stay at La Chartreuse, and how many poems and prose pieces did he write?",
      "answer_hi": "कुल **19 दिन** रहे; **35 कविताएँ** और **27 गद्य रचनाएँ** लिखीं।",
      "answer_en": "Stayed **19 days**; wrote **35 poems** and **27 prose pieces**."
    }
  },
  {
    "id": "hin6-sec3",
    "order": 3,
    "heading_hi": "3. कहानी \"मछली\": वर्षा में घर की दौड़, 3 मछलियाँ, संतू की करुणा और भग्गू प्रसंग",
    "heading_en": "3. Story \"Machhli\": Running Through Rain, Three Fish, Santu’s Innocence & Bhaggu",
    "analogy_hi": "बचपन में जब कोई बच्चा पानी में तैरती छोटी मछली को देखता है, तो वह उसे पकाने के लिए नहीं बल्कि **अपना दोस्त बनाकर कुएँ में पालने** के लिए सोचता है। विनोद कुमार शुक्ल की कहानी **मछली** में नन्हे **संतू** की यही मासूम करुणा बड़े-बुज़ुर्गों की कठोर दुनिया से टकराती है।",
    "analogy_en": "Through a child’s eyes, a gleaming fish is a friend to keep alive in the well — not food for the kitchen. Vinod Kumar Shukla contrasts young **Santu’s** tender innocence with adult harshness.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "कहानी \"मछली\" — प्रमुख घटनाओं का संवेदनशील प्रवाह",
      "title_en": "Story \"Machhli\" — Emotional Progression of Events",
      "direction": "TB",
      "steps": [
        {
          "id": "m1",
          "label_hi": "1. बाजार से 3 मछलियाँ और बारिश में दौड़",
          "label_en": "1. Three Fish Bought & Dash in Rain",
          "detail_hi": "पिताजी ने 3 मछलियाँ खरीदीं (1 मर चुकी थी, 2 जिंदा); कथावाचक व संतू झोला लेकर बारिश में दौड़े",
          "detail_en": "Father buys 3 fish (1 dead, 2 alive); narrator and Santu run home in pouring rain",
          "accent": "indigo"
        },
        {
          "id": "m2",
          "label_hi": "2. नहानघर की बाल्टी और बच्चों की मान्यता",
          "label_en": "2. Bathroom Bucket & Childhood Belief",
          "detail_hi": "मछलियों को नहानघर की आधी भरी बाल्टी में डाला; मान्यता: मरी मछली की आँखों में परछाईं नहीं दिखती",
          "detail_en": "Put fish in bathroom bucket; children check eyes believing dead fish show no reflection",
          "accent": "amber"
        },
        {
          "id": "m3",
          "label_hi": "3. दीदी की सिसकी व पिताजी का क्रोध (नरेन प्रसंग)",
          "label_en": "3. Didi’s Sobbing & Father’s Anger over Naren",
          "detail_hi": "कमरे में दीदी करवट लिए सिसक रही थीं (मछली जैसी छटपटाहट); पिताजी नरेन पर क्रोधित थे",
          "detail_en": "Didi sobs silently in her room like a trapped fish; father threatens Naren",
          "accent": "slate"
        },
        {
          "id": "m4",
          "label_hi": "4. भग्गू द्वारा मछली काटना व संतू का कुएँ की ओर भागना",
          "label_en": "4. Bhaggu’s Knife & Santu’s Dash to the Well",
          "detail_hi": "नौकर भग्गू पाटा-चाकू लेकर मछली काटने लगा; संतू एक मछली लेकर कुएँ में डालने भागा पर भग्गू ने छीन ली",
          "detail_en": "Servant Bhaggu prepares to cut the fish; Santu flees with one to save it in the well, but Bhaggu snatches it",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "m1",
          "to": "m2",
          "label_hi": "बचपन का कौतूहल",
          "label_en": "Childhood wonder"
        },
        {
          "from": "m2",
          "to": "m3",
          "label_hi": "घर का तनाव",
          "label_en": "Domestic tension"
        },
        {
          "from": "m3",
          "to": "m4",
          "label_hi": "करुणा का विस्फोट",
          "label_en": "Outburst of empathy"
        }
      ]
    },
    "concept_md_hi": "### कहानी \"मछली\" के सभी प्रमुख बिंदु एवं पात्र-परिचय\n- **तीन मछलियाँ:** पिताजी बाजार से कुल **3 मछलियाँ** खरीदकर लाए थे — उनमें से **1 मर चुकी थी** और **2 जीवित** थीं। घर में केवल **पिताजी** ही मछली खाते थे; **माँ** और बच्चे नहीं खाते थे (माँ रसोई के बाहर मसाला पीसती हैं)।\n- **संतू क्यों भीगकर काँप रहा था और क्यों उदास हो गया?** बारिश में भीग जाने से संतू ठंड से काँप रहा था। उसे यह जानकर गहरा दुख हुआ कि अभी सभी मछलियाँ काट दी जाएँगी। वह एक मछली पिताजी से माँगकर घर के **कुएँ में डालना** चाहता था ताकि वह बड़ी हो जाए और जब मन करे बाल्टी से निकालकर खेलें और फिर कुएँ में छोड़ दें।\n- **संतू मछली लेकर क्यों भागा?** जब घर के नौकर **भग्गू** ने पाटे पर राख मलकर पहली मछली काटी, तो संतू सहमकर एक जीवित मछली उठाकर **कुएँ की ओर भागा**। भग्गू *\"अरे-अरे!\"* चिल्लाता पीछे दौड़ा और कुएँ के पास संतू के हाथों से मछली छीन ली।\n- **दीदी और नरेन का प्रसंग:** घर के भीतर **दीदी** पीली साड़ी पहने करवट लेकर सिसक रही थीं — उनकी हिचकियाँ ठीक वैसी थीं जैसे पानी के बिना तड़पती मछली। पिताजी बाहर क्रोध से भग्गू से कह रहे थे — *\"अगर नरेन घर में घुसे तो साले के हाथ-पैर तोड़कर बाहर फेंक देना।\"*",
    "concept_md_en": "### Essential Plot Points & Characters of \"Machhli\"\n- **Three Fish:** Father bought **3 fish** (1 already dead, 2 alive). Only Father ate fish in the household; Mother did not.\n- **Why Santu Ran Away with a Fish:** Shivering from the rain, tender-hearted **Santu** wanted to release a live fish into the courtyard **well** so it could grow and be their pet. Watching servant **Bhaggu** slice fish on a wooden board terrified him into grabbing one and sprinting toward the well, where Bhaggu caught him.\n- **Didi & Naren:** Inside the house, elder sister **Didi** lay sobbing quietly, echoing the silent helplessness of the dying fish, while Father angrily warned Bhaggu to throw **Naren** out if he visited.",
    "exam_tip_hi": "बोर्ड में बार-बार आने वाले 4 सटीक तथ्य: कुल मछलियाँ = **3** (मरी = **1**), मछली काटने वाला नौकर = **भग्गू**, मछली लेकर कुएँ की ओर भागने वाला = **संतू**, और घर में मछली कौन खाता था = **पिताजी**।",
    "exam_tip_en": "Four exact OMR locks: Total fish = **3** (dead = **1**); servant = **Bhaggu**; boy running to well = **Santu**; only fish-eater = **Father**.",
    "glossary_terms": [
      {
        "term_hi": "पाटा",
        "term_en": "Wooden Chopping Slab",
        "pronunciation_hi": "पा-टा",
        "definition_hi": "लकड़ी की मोटी पटरी जिस पर राख मलकर भग्गू मछली काटता है।",
        "definition_en": "Thick wooden plank used by Bhaggu with ash to hold and slice fish."
      },
      {
        "term_hi": "नहानघर",
        "term_en": "Bathroom / Washroom",
        "pronunciation_hi": "न-हान-घर",
        "definition_hi": "घर का स्नानघर जहाँ की बाल्टी में बच्चों ने मछलियों को रखा था।",
        "definition_en": "Courtyard bathroom where the boys kept the fish in a half-filled bucket."
      }
    ],
    "quick_check": {
      "q_hi": "पिताजी ने बाजार से कितनी मछलियाँ खरीदी थीं और उनमें से कितनी मर चुकी थीं?",
      "q_en": "How many fish did Father buy from the market, and how many were already dead?",
      "answer_hi": "कुल **3 मछलियाँ** खरीदी थीं, जिनमें से **1 मर चुकी थी** (2 जीवित थीं)।",
      "answer_en": "He bought **3 fish** in total, of which **1 was already dead** (2 alive)."
    }
  },
  {
    "id": "hin6-sec4",
    "order": 4,
    "heading_hi": "4. कहानी \"मछली\" का प्रतीकात्मक संसार (मछली बनाम दीदी/माँ) एवं भाषा की बात",
    "heading_en": "4. Symbolic Depth of \"Machhli\" (Trapped Fish vs. Women’s Silence) & Grammar",
    "analogy_hi": "ऊपर से देखने पर \"मछली\" दो बच्चों और तीन मछलियों की सरल कहानी लगती है, पर गहराई से देखने पर नहानघर में तड़पती **मछली** और कमरे में सिसकती **दीदी** — दोनों पितृसत्तात्मक घर के भीतर **कैद और विवश जीवन** के एक ही दर्द के दो रूप हैं।",
    "analogy_en": "On the surface *Machhli* seems a simple childhood tale, yet beneath lies a poignant parallel: the fish gasping in a bucket and **Didi** sobbing in a closed room both embody silent vulnerability inside a patriarchal home.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "कहानी \"मछली\" — बाल-करुणा और स्त्री-संवेदना का प्रतीकात्मक समानांतरण",
      "title_en": "Story \"Machhli\" — Symbolic Parallel Between Trapped Fish & Didi’s Grief",
      "caption_hi": "विनोद कुमार शुक्ल की सूक्ष्म यथार्थवादी कला का मर्म",
      "caption_en": "The subtle symbolic heart of Vinod Kumar Shukla’s storytelling",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 238,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 42,
          "width": 236,
          "height": 186,
          "rx": 10,
          "fill": "#EFF6FF",
          "stroke": "#2563EB",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 152,
          "y": 72,
          "text_hi": "नहानघर में मछलियाँ",
          "text_en": "Fish in the Bucket",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 152,
          "y": 104,
          "text_hi": "नदी से दूर बाल्टी में कैद",
          "text_en": "Trapped far from open water",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 152,
          "y": 132,
          "text_hi": "छटपटाहट व बेबसी",
          "text_en": "Silent gasping & helplessness",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 152,
          "y": 160,
          "text_hi": "संतू का कुएँ में बचाने का सपना",
          "text_en": "Santu’s hope to save one",
          "fill": "#1E40AF",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 152,
          "y": 196,
          "text_hi": "भग्गू द्वारा काटे जाने का डर",
          "text_en": "Inevitability of Bhaggu’s knife",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 282,
          "y1": 135,
          "x2": 358,
          "y2": 135,
          "stroke": "#D97706",
          "strokeWidth": 3,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 120,
          "text_hi": "प्रतीक-साम्य",
          "text_en": "Parallel",
          "fill": "#B45309",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 370,
          "y": 42,
          "width": 236,
          "height": 186,
          "rx": 10,
          "fill": "#FFF7ED",
          "stroke": "#EA580C",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 488,
          "y": 72,
          "text_hi": "कमरे में दीदी एवं माँ",
          "text_en": "Didi & Mother at Home",
          "fill": "#9A3412",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 488,
          "y": 104,
          "text_hi": "बंद कमरे में मौन सिसकियाँ",
          "text_en": "Silent sobbing behind closed doors",
          "fill": "#7C2D12",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 488,
          "y": 132,
          "text_hi": "पिताजी के क्रोध व अनुशासन का भय",
          "text_en": "Shadow of paternal anger",
          "fill": "#7C2D12",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 488,
          "y": 160,
          "text_hi": "मछली न खाकर भी मसाला पीसना",
          "text_en": "Grinding spices without eating",
          "fill": "#7C2D12",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 488,
          "y": 196,
          "text_hi": "पितृसत्ता में स्त्री की विवशता",
          "text_en": "Quiet domestic vulnerability",
          "fill": "#9A3412",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से भाषा की बात (व्याकरण बिंदु)\n- **समास पहचान:**\n  - **महाविद्यालय** = महान् है जो विद्यालय (कर्मधारय समास)\n  - **नहानघर** = नहाने के लिए घर (तत्पुरुष समास)\n  - **हाथ-पैर** = हाथ और पैर (द्वंद्व समास)\n  - **रंग-समारोह** = रंग (नाटक) का समारोह (तत्पुरुष समास)\n- **संधि-विच्छेद:** **महाविद्यालय** = महा + विद्यालय (दीर्घ स्वर संधि); **प्रतीक्षा** = प्रति + ईक्षा (दीर्घ स्वर संधि)।\n- **कहानी की लोक-मान्यता:** दीदी ने ही बच्चों को बताया था कि **\"मरी हुई मछली की आँखों में झाँकने से अपनी परछाईं नहीं दिखती\"** — इसी बात की जाँच करने के लिए कथावाचक और संतू मछलियों की आँखों में झाँकते हैं।",
    "concept_md_en": "### Grammar & Key Belief Highlights\n- **Samas:** *Mahavidyalaya* (Karmadharaya), *Nahanghar* (Tatpurush), *Haath-Pair* (Dvandva).\n- **Sandhi:** *Pratiksha* = *Prati + Iksha* (Dirgha).\n- **Childhood Belief:** Didi told the boys that looking into a dead fish’s eyes reveals no reflection.",
    "exam_tip_hi": "बोर्ड में पूछा जाता है: **\"मछली और दीदी में क्या समानता दिखाई गई है?\"** — स्पष्ट लिखें कि दोनों अपने-अपने दायरे (बाल्टी और बंद कमरे) में विवश होकर छटपटाती हैं और अपनी पीड़ा खुलकर नहीं कह पातीं।",
    "exam_tip_en": "For the topper 2M question linking the fish and Didi: both endure silent helplessness inside confined spaces.",
    "glossary_terms": [
      {
        "term_hi": "पितृसत्ता",
        "term_en": "Patriarchy",
        "pronunciation_hi": "पि-तृ-सत्-ता",
        "definition_hi": "परिवार और समाज की वह व्यवस्था जिसमें पुरुष (पिता) का कठोर नियंत्रण प्रमुख होता है।",
        "definition_en": "Family structure dominated by strict paternal authority."
      },
      {
        "term_hi": "करुणा",
        "term_en": "Compassion / Tender Empathy",
        "pronunciation_hi": "क-रु-णा",
        "definition_hi": "जीवों के दुख को देखकर मन में उत्पन्न होने वाली कोमल दया (संतू का मछली को बचाने का प्रयास)।",
        "definition_en": "Gentle empathy toward suffering creatures, embodied by young Santu."
      }
    ],
    "quick_check": {
      "q_hi": "मछली की आँखों में झाँककर परछाईं न दिखने की बात बच्चों को किसने बताई थी?",
      "q_en": "Who had told the boys that no reflection appears in a dead fish’s eyes?",
      "answer_hi": "उनकी **दीदी** ने।",
      "answer_en": "Their elder sister **Didi**."
    }
  },
  {
    "id": "hin6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions (Avignon & Machhli)",
    "analogy_hi": "पाठ 9 (*आविन्यों*) और पाठ 10 (*मछली*) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के सटीक बोर्ड उत्तर एवं 5-अंकीय सप्रसंग व्याख्या नीचे प्रस्तुत हैं।",
    "analogy_en": "Complete textbook exercise answers and a 5-mark contextual explanation for both *Avignon* and *Machhli* are organized below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 9 व 10 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर बैंक",
      "title_en": "Prose 9 & 10 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "अशोक वाजपेयी एवं विनोद कुमार शुक्ल के पाठों के सभी प्रमुख प्रश्नोत्तर",
      "caption_en": "Board-ready answers covering every textbook question",
      "headers_hi": [
        "पाठ व क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "Lesson & No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "आविन्यों-प्र. 1",
            "आविन्यों क्या है और वह कहाँ अवस्थित है?",
            "आविन्यों दक्षिण फ्रांस में रोन नदी के किनारे बसा एक प्राचीन मध्ययुगीन शहर है, जो कभी पोप की राजधानी थी।"
          ],
          "cells_en": [
            "Avig-Q1",
            "What is Avignon and where is it located?",
            "A historic medieval town on the Rhone River in southern France, once the Papal capital."
          ]
        },
        {
          "cells_hi": [
            "आविन्यों-प्र. 2",
            "हर वर्ष आविन्यों में कब और कैसा समारोह हुआ करता है?",
            "हर वर्ष गर्मियों में फ्रांस और यूरोप का अत्यंत प्रसिद्ध व लोकप्रिय रंग-समारोह (नाटक व कला उत्सव) आयोजित होता है।"
          ],
          "cells_en": [
            "Avig-Q2",
            "When and what festival takes place annually in Avignon?",
            "Every summer Avignon hosts one of Europe’s most renowned theatre and performing arts festivals."
          ]
        },
        {
          "cells_hi": [
            "आविन्यों-प्र. 3",
            "लेखक आविन्यों किस सिलसिले में गए थे और अपने साथ क्या-क्या ले गए थे?",
            "पहले पीटर ब्रुक का महाभारत देखने; बाद में फ्रेंच सरकार के निमंत्रण पर ला शत्रूज में लेखन हेतु हिंदी टाइपराइटर, पुस्तकें व संगीत-टेप ले गए।"
          ],
          "cells_en": [
            "Avig-Q3",
            "Why did the author visit Avignon and what did he take?",
            "Invited for creative residency at La Chartreuse; carried a Hindi typewriter, 3–4 books, and music tapes."
          ]
        },
        {
          "cells_hi": [
            "आविन्यों-प्र. 4",
            "नदी के तट पर बैठे हुए लेखक को क्या अनुभव होता है और नदी-कविता में क्या समानता है?",
            "लगता है मानो वे स्वयं नदी हो गए हों। नदी और कविता दोनों निरंतर प्रवाहित होती हैं, अनेक धाराओं को समेटती हैं और कभी खाली नहीं होतीं।"
          ],
          "cells_en": [
            "Avig-Q4",
            "What does the author feel by the river and how do river & poem resemble?",
            "He feels merged with the flow; both river and poem continuously gather life’s currents without ever drying up."
          ]
        },
        {
          "cells_hi": [
            "मछली-प्र. 1",
            "झोले में मछलियाँ लेकर बच्चे दौड़ते हुए पतली गली में क्यों घुस गए?",
            "तेज़ बारिश हो रही थी और उन्हें डर था कि देर होने पर झोले की जीवित मछलियाँ मर न जाएँ; इसलिए वे जल्दी घर पहुँचना चाहते थे।"
          ],
          "cells_en": [
            "Fish-Q1",
            "Why did the boys dash down the narrow lane with the fish bag?",
            "Rain was pouring and they feared the live fish inside the bag might die before reaching home."
          ]
        },
        {
          "cells_hi": [
            "मछली-प्र. 2",
            "मछलियों को लेकर बच्चों की अभिलाषा क्या थी?",
            "वे पिताजी से एक जीवित मछली माँगकर घर के कुएँ में डालना चाहते थे ताकि वह बड़ी हो और वे जब चाहें उससे खेल सकें।"
          ],
          "cells_en": [
            "Fish-Q2",
            "What did the children hope to do with a fish?",
            "They hoped to ask Father for one live fish, keep it in their courtyard well, and play with it whenever they wished."
          ]
        },
        {
          "cells_hi": [
            "मछली-प्र. 3",
            "संतू मछली लेकर क्यों भागा?",
            "भग्गू को मछली काटते देख संतू का कोमल मन सहम गया; वह एक मछली की जान बचाकर उसे कुएँ में डालने के लिए भाग निकला।"
          ],
          "cells_en": [
            "Fish-Q3",
            "Why did Santu run off carrying a fish?",
            "Distressed seeing Bhaggu chop fish, Santu fled with one live fish to save its life in the courtyard well."
          ]
        },
        {
          "cells_hi": [
            "मछली-प्र. 4",
            "घर में मछली कौन खाता था और मछली व दीदी में क्या समानता दिखाई गई है?",
            "केवल पिताजी मछली खाते थे। मछली की बाल्टी में छटपटाहट और कमरे में दीदी की सिसकियाँ — दोनों की असहाय विवशता को दर्शाती हैं।"
          ],
          "cells_en": [
            "Fish-Q4",
            "Who ate fish at home and what links the fish with Didi?",
            "Only Father ate fish. Both the trapped fish and sobbing Didi symbolize silent helplessness inside the house."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"नदी के तट पर बैठना भी नदी के साथ बहना है। कभी-कभी तो लगता है कि नदी स्थिर है और हम ही तट के साथ बह रहे हैं।\"*\n- **संदर्भ:** प्रस्तुत पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** की ललित रचना **आविन्यों** से उद्धृत हैं। इसके लेखक प्रख्यात कवि व कला-चिंतक **अशोक वाजपेयी** हैं।\n- **प्रसंग:** दक्षिण फ्रांस की रोन नदी के किनारे बैठकर लेखक नदी, समय और कविता के तादात्म्य का काव्यात्मक अनुभव साझा करते हैं।\n- **व्याख्या:** लेखक बताते हैं कि जब मनुष्य पूर्ण एकाग्रता से बहती हुई नदी को निहारता है, तो वह स्वयं उस अखंड प्रवाह का हिस्सा बन जाता है। उसे आभास होता है कि समय और नदी की धारा शाश्वत व स्थिर है, जबकि हमारा जीवन ही तट की तरह निरंतर आगे बहता जा रहा है। यही काव्यात्मक एकाग्रता सच्चे सृजन को जन्म देती है।\n- **विशेष:** बिंबात्मक, काव्यात्मक एवं दार्शनिक ललित गद्य-शैली।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Excerpt:** *\"Sitting on a riverbank is also flowing with the river; at times the river feels still while we and the bank drift past.\"*\n- **Reference:** From *Avignon* (Godhuli Part-2) by Ashok Vajpeyi.\n- **Explanation:** Deep contemplation by the Rhone merges observer and stream, revealing how art and time endure while human moments continually flow onward.",
    "exam_tip_hi": "यदि 2M प्रश्न आए — *\"मछली छूते हुए संतू क्यों हिचक रहा था?\"* — तो लिखें: **संतू को डर था कि जीवित मछली कहीं उसकी उँगली काट न ले या हाथ से फिसलकर गिर न जाए।**",
    "exam_tip_en": "For the 2M question on Santu’s hesitation: he feared the live fish might bite his finger or slip from his hand.",
    "glossary_terms": [
      {
        "term_hi": "तादात्म्य",
        "term_en": "Deep Identification / Oneness",
        "pronunciation_hi": "ता-दात्-म्य",
        "definition_hi": "प्रकृति या कला के साथ पूर्ण एकाकार हो जाने की अनुभूति।",
        "definition_en": "Feeling of complete unity with nature or art."
      },
      {
        "term_hi": "बिंबात्मक शैली",
        "term_en": "Imagery-rich Prose Style",
        "pronunciation_hi": "बिं-बा-त्मक शै-ली",
        "definition_hi": "शब्दों के माध्यम से आँखों के सामने जीवंत चित्र उकेर देने वाली लेखन शैली।",
        "definition_en": "Writing style that paints vivid mental images through words."
      }
    ],
    "quick_check": {
      "q_hi": "पिकासो की विश्वप्रसिद्ध चित्रकृति का नाम क्या था जिसका उल्लेख \"आविन्यों\" पाठ में हुआ है?",
      "q_en": "Name Picasso’s world-famous painting cited in \"Avignon\".",
      "answer_hi": "**ला मादामोजेल द आविन्यों** (Les Demoiselles d’Avignon)।",
      "answer_en": "**Les Demoiselles d’Avignon** (*La Madamozel da Avignon*)."
    }
  },
  {
    "id": "hin6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "**आविन्यों** (रोन नदी, ला शत्रूज, 19 दिन, 35 कविता, 27 गद्य, पिकासो) और **मछली** (संतू, भग्गू, 3 मछलियाँ, महाविद्यालय, नरेन) — ये दोनों पाठ OMR में सीधे 6 से 8 अंक दिलाते हैं। 2018–2025 के प्रामाणिक PYQs नीचे देखें।",
    "analogy_en": "*Avignon* and *Machhli* together deliver 6–8 reliable marks in BSEB exams. Master every 2018–2025 PYQ below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 9 व 10",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Prose 9 & 10",
      "caption_hi": "आविन्यों एवं मछली के सर्वाधिक पुनरावृत्त बोर्ड प्रश्न",
      "caption_en": "Most repeated OMR and subjective PYQs from Prose 9 & 10",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "आविन्यों किस नदी के किनारे बसा है और ला शत्रूज क्या है?",
            "दक्षिण फ्रांस में रोन नदी के किनारे | ला शत्रूज: ईसाई मठ।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Which river borders Avignon and what is La Chartreuse?",
            "River Rhone (southern France) | La Chartreuse: Christian monastery."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "अशोक वाजपेयी ला शत्रूज में कितने दिन रहे और कितनी कविताएँ-गद्य लिखे?",
            "19 दिन रहे; 35 कविताएँ और 27 गद्य रचनाएँ लिखीं।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "How long did Ashok Vajpeyi stay and how much did he write?",
            "19 days; wrote 35 poems and 27 prose pieces."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (OMR)",
            "पिकासो क्या थे और विलनव क्या है?",
            "पिकासो: महान चित्रकार (ला मादामोजेल द आविन्यों) | विलनव: एक छोटा-सा गाँव।"
          ],
          "cells_en": [
            "2020, 2023 (OMR)",
            "Who was Picasso and what is Villeneuve?",
            "Picasso: painter | Villeneuve: a small town/village across the Rhone."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2024 (OMR)",
            "\"मछली\" किस प्रकार की रचना है और किस संग्रह से ली गई है?",
            "कहानी (लेखक: विनोद कुमार शुक्ल) | कहानी-संग्रह: महाविद्यालय।"
          ],
          "cells_en": [
            "2018, 2020, 2024 (OMR)",
            "What genre is Machhli and from which collection is it taken?",
            "Short story (Vinod Kumar Shukla) | Collection: Mahavidyalaya."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "पिताजी ने कितनी मछलियाँ खरीदीं और संतू ठंड से क्यों काँप रहा था?",
            "3 मछलियाँ (1 मरी, 2 जिंदा) | संतू बारिश में भीग जाने के कारण काँप रहा था।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "How many fish were bought and why was Santu shivering?",
            "3 fish (1 dead, 2 alive) | Santu shivered from getting drenched in rain."
          ]
        },
        {
          "cells_hi": [
            "2020, 2024 (2M)",
            "संतू मछली लेकर क्यों भागा और भग्गू कौन था?",
            "संतू एक मछली को काटने से बचाकर कुएँ में डालना चाहता था; भग्गू घर का नौकर था जिसने मछली छीन ली।"
          ],
          "cells_en": [
            "2020, 2024 (2M)",
            "Why did Santu flee with a fish and who was Bhaggu?",
            "Santu wanted to save a fish in the well; Bhaggu was the household servant who took it back."
          ]
        },
        {
          "cells_hi": [
            "2021, 2023, 2025 (5M)",
            "\"मछली\" कहानी का सारांश लिखें अथवा आविन्यों में लेखक के अनुभव का वर्णन करें।",
            "बाल-करुणा, संतू-भग्गू प्रसंग व दीदी-मछली प्रतीकात्मकता अथवा ला शत्रूज प्रवास व नदी-कविता दर्शन।"
          ],
          "cells_en": [
            "2021, 2023, 2025 (5M)",
            "Summarize Machhli or describe the author’s stay in Avignon.",
            "Childhood empathy & Didi-fish symbolism OR La Chartreuse residency & river-poetry reflections."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB उच्च-आवृत्ति 2-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2022, 2025 (2 अंक):** *संतू क्यों उदास हो गया?*\n   - **मॉडल उत्तर:** संतू को यह जानकर गहरा दुख हुआ कि पिताजी द्वारा लाई गई मछलियाँ अभी भग्गू द्वारा काटकर पकाई जाएँगी। वह एक मछली को अपने पास रखकर कुएँ में पालना चाहता था, इसलिए उसके काटे जाने की आशंका से वह उदास हो गया।\n2. **BSEB 2021, 2024 (2 अंक):** *आविन्यों के लेखक अपने साथ क्या-क्या ले गए थे और कितने दिन रहे?*\n   - **मॉडल उत्तर:** लेखक अशोक वाजपेयी ला शत्रूज (आविन्यों) जाते समय अपने साथ केवल **हिंदी का टाइपराइटर, तीन-चार पुस्तकें और कुछ संगीत के टेप** ले गए थे। वे वहाँ **19 दिन** (24 अक्टूबर से 10 नवंबर 1994) ठहरे।",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2022, 2025 (2M):** *Why did Santu become sad?*\n   - **Model Answer:** Santu grew deeply sad realizing the fish would soon be chopped and cooked, shattering his innocent dream of keeping a live fish in the well.\n2. **BSEB 2021, 2024 (2M):** *What did Ashok Vajpeyi carry to Avignon and how long did he stay?*\n   - **Model Answer:** He took only a Hindi typewriter, 3–4 books, and music tapes, staying for 19 days.",
    "exam_tip_hi": "OMR में ध्यान दें: **\"नौकर की कमीज\"** और **\"पेड़ पर कमरा\"** — विनोद कुमार शुक्ल की प्रसिद्ध रचनाएँ हैं, तथा **\"शहर अब भी संभावना है\"** और **\"एक पतंग अनंत में\"** अशोक वाजपेयी की कृतियाँ हैं।",
    "exam_tip_en": "Book locks: *Naukar Ki Kameez* & *Ped Par Kamra* -> **Vinod Kumar Shukla**; *Shahar Ab Bhi Sambhavna Hai* -> **Ashok Vajpeyi**.",
    "glossary_terms": [
      {
        "term_hi": "झोला",
        "term_en": "Cloth Shopping Bag",
        "pronunciation_hi": "झो-ला",
        "definition_hi": "कपड़े का थैला जिसमें दोनों भाई बाजार से मछलियाँ लेकर बारिश में दौड़े थे।",
        "definition_en": "Cloth bag in which the brothers carried the three fish home in the rain."
      },
      {
        "term_hi": "अभिलाषा",
        "term_en": "Heartfelt Wish / Longing",
        "pronunciation_hi": "अ-भि-ला-षा",
        "definition_hi": "मन की कोमल कामना (बच्चों की कुएँ में मछली पालने की अभिलाषा)।",
        "definition_en": "Tender desire (the boys’ wish to nurture a fish in the courtyard well)."
      }
    ],
    "quick_check": {
      "q_hi": "\"आविन्यों\" में आंद्रे ब्रेताँ, रेने शा और पाल एलुआर ने मिलकर लगभग कितनी संयुक्त कविताएँ लिखी थीं?",
      "q_en": "Approximately how many collaborative poems did Andre Breton, Rene Char, and Paul Eluard write in Avignon?",
      "answer_hi": "लगभग **तीस (30) संयुक्त कविताएँ**।",
      "answer_en": "Approximately **thirty (30) collaborative poems**."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "आविन्यों मुख्य तथ्य",
      "fact_hi": "अशोक वाजपेयी (16 जनवरी 1941, दुर्ग); दक्षिण फ्रांस में रोन नदी किनारे; ला शत्रूज = ईसाई मठ।",
      "fact_en": "Ashok Vajpeyi (1941, Durg); Avignon on Rhone River, southern France; La Chartreuse = monastery."
    },
    {
      "tag": "प्रवास व सृजन",
      "fact_hi": "19 दिन (24 अक्टू.–10 नव. 1994) = 35 कविताएँ + 27 गद्य; पिकासो की कृति \"ला मादामोजेल द आविन्यों\"।",
      "fact_en": "19 days = 35 poems + 27 prose; Picasso’s Les Demoiselles d’Avignon."
    },
    {
      "tag": "मछली मुख्य तथ्य",
      "fact_hi": "विनोद कुमार शुक्ल (1 जनवरी 1937); कहानी-संग्रह: महाविद्यालय; कुल 3 मछलियाँ (1 मरी, 2 जिंदा)।",
      "fact_en": "Vinod Kumar Shukla (1937); collection: Mahavidyalaya; 3 fish (1 dead, 2 alive)."
    },
    {
      "tag": "मछली पात्र",
      "fact_hi": "संतू (कुएँ में मछली डालने भागा), भग्गू (नौकर), दीदी (सिसकती हुई), पिताजी (मछली खाने वाले), नरेन।",
      "fact_en": "Santu, Bhaggu (servant), Didi, Father (sole fish eater), Naren."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "आविन्यों को इंग्लैंड या इटली में तथा रोन नदी को सीन नदी लिख देना।",
      "mistake_en": "Placing Avignon in Italy/England or naming the Seine instead of Rhone.",
      "fix_hi": "सटीक तथ्य: आविन्यों **दक्षिण फ्रांस** में **रोन नदी** के किनारे बसा है।",
      "fix_en": "Exact fact: Avignon lies on the **Rhone River** in **southern France**."
    },
    {
      "mistake_hi": "मछलियों की कुल संख्या 2 या मरी मछलियों की संख्या 2 लिख देना।",
      "mistake_en": "Misstating the count of total or dead fish.",
      "fix_hi": "सटीक याद रखें: कुल **3 मछलियाँ** खरीदी गई थीं, जिनमें **1 मर चुकी थी** और **2 जीवित** थीं।",
      "fix_en": "Exact count: **3 fish bought** — **1 dead**, **2 alive**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "ला शत्रूज में 19 दिन, नदी-कविता समानता व पिकासो",
      "topic_en": "19 Days at La Chartreuse, River-Poem Parallel & Picasso",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "संतू का कुएँ की ओर भागना, भग्गू व दीदी-मछली प्रतीकात्मकता",
      "topic_en": "Santu’s Dash to the Well, Bhaggu & Didi-Fish Symbolism",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch6',
  3,
  'छात्र अशोक वाजपेयी के यात्रा-वृत्तांत "आविन्यों" से कला-सृजन व प्रकृति-चिंतन समझेंगे तथा विनोद कुमार शुक्ल की कहानी "मछली" की बाल-संवेदना और प्रतीकात्मक गहराई का विश्लेषण करेंगे।',
  'Students will appreciate artistic solitude in "Avignon" and analyze childhood compassion and subtle social symbolism in "Machhli".',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "आविन्यों — भौगोलिक मानचित्र, ला शत्रूज, 19 दिन का सृजन व पिकासो",
    "phase_en": "Avignon — Geography, La Chartreuse, 19-Day Creation & Picasso",
    "teacher_action_hi": "ब्लैकबोर्ड पर रोन नदी के दो तट (आविन्यों व विलनव/ला शत्रूज) का सरल चित्र बनाएँ। 19 दिन = 35 कविता + 27 गद्य, पीटर ब्रुक का महाभारत और नदी-कविता की समानता समझाएँ।",
    "teacher_action_en": "Sketch the Rhone River separating Avignon and Villeneuve (La Chartreuse); teach the 19/35/27 stats, Peter Brook, Picasso, and the river-poem parallel.",
    "student_check_hi": "पूछें: \"ला शत्रूज क्या है?\" और \"लेखक आविन्यों अपने साथ क्या-क्या ले गए थे?\"",
    "student_check_en": "Cold-call: What is La Chartreuse? What three things did the author carry?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "कहानी \"मछली\" का भावात्मक वाचन व पात्र-प्रसंग विश्लेषण",
    "phase_en": "Expressive Reading of \"Machhli\" & Plot Analysis",
    "teacher_action_hi": "विनोद कुमार शुक्ल और \"महाविद्यालय\" संग्रह का परिचय दें। बारिश में दौड़, 3 मछलियों, नहानघर की बाल्टी और संतू के कुएँ की ओर भागने के सजीव दृश्य पढ़ाएँ।",
    "teacher_action_en": "Introduce Vinod Kumar Shukla (*Mahavidyalaya*); read the rain dash, 3 fish, bathroom bucket, and Santu’s flight to the well.",
    "student_check_hi": "पूछें: \"कुल कितनी मछलियाँ थीं?\", \"कौन-सी मान्यता दीदी ने बताई थी?\" और \"भग्गू कौन था?\"",
    "student_check_en": "Ask: How many fish were bought? What belief did Didi tell? Who was Bhaggu?"
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "दीदी व मछली की प्रतीकात्मकता, सप्रसंग व्याख्या व बोर्ड लेखन",
    "phase_en": "Didi-Fish Symbolism, Explanation & Board Writing Drill",
    "teacher_action_hi": "ब्लैकबोर्ड पर \"मछली की छटपटाहट बनाम दीदी की सिसकियाँ\" तुलना समझाएँ तथा दोनों पाठों से 2M/5M मॉडल उत्तर कॉपी में लिखवाएँ।",
    "teacher_action_en": "Draw the Fish vs. Didi symbolic parallel on the board and guide written 2M/5M board responses.",
    "student_check_hi": "जाँचें कि हर छात्र 19/35/27 और 3 मछलियाँ (1 मरी, 2 जिंदा) तथ्यों को त्रुटिरहित लिखे।",
    "student_check_en": "Check every student’s notebook for exact accuracy on 19/35/27 and the 3 fish details."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 9 व 10 (आविन्यों + मछली)",
    "heading_en": "Blackboard Master Box — Prose 9 & 10",
    "points_hi": [
      "आविन्यों (ललित रचना): अशोक वाजपेयी (16 जनवरी 1941, दुर्ग) | दक्षिण फ्रांस में रोन नदी किनारे (पोप की पुरानी राजधानी)",
      "ला शत्रूज (विलनव में ईसाई मठ): 19 दिन प्रवास -> 35 कविताएँ + 27 गद्य | पिकासो (चित्रकार) | पीटर ब्रुक (महाभारत)",
      "मछली (कहानी): विनोद कुमार शुक्ल (1 जनवरी 1937, राजनांदगाँव) | संग्रह: महाविद्यालय | कुल 3 मछलियाँ (1 मरी, 2 जिंदा)",
      "पात्र: संतू (कुएँ में मछली डालने भागा), भग्गू (नौकर), दीदी (सिसकती हुई), पिताजी (मछली खाते थे), नरेन"
    ],
    "points_en": [
      "Avignon (Lalit Rachna): Ashok Vajpeyi (1941) | On Rhone River, southern France",
      "La Chartreuse (monastery): 19 days -> 35 poems + 27 prose | Picasso | Peter Brook",
      "Machhli (Story): Vinod Kumar Shukla (1937) | Mahavidyalaya | 3 fish (1 dead, 2 alive)",
      "Characters: Santu, Bhaggu (servant), Didi, Father, Naren"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "संख्या व पात्र त्वरित रिले (5-मिनट मौखिक अभ्यास)",
    "title_en": "Numbers & Characters Rapid Relay (5-Min Drill)",
    "materials_hi": "ब्लैकबोर्ड पर लिखे संकेत: 19, 35, 27, 30, 3, 1",
    "materials_en": "Chalkboard number cues: 19, 35, 27, 30, 3, 1",
    "steps_hi": "शिक्षक प्रत्येक संख्या की ओर संकेत करें और छात्र तुरंत बताएँ कि वह संख्या आविन्यों या मछली पाठ में किस तथ्य से जुड़ी है (जैसे 19 = दिन, 35 = कविताएँ, 27 = गद्य, 30 = संयुक्त कविताएँ, 3 = मछलियाँ, 1 = मरी मछली)।",
    "steps_en": "Teacher points to each number; students instantaneously link it to the exact fact in Avignon or Machhli."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "आविन्यों और मछली पाठ की सभी प्रमुख संख्याओं व पात्रों की एक संक्षिप्त तालिका कॉपी में बनाएँ।",
    "task_en": "Create a quick reference table of all key numbers and characters from both chapters."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों से 4 लघु उत्तरीय प्रश्न (ला शत्रूज, नदी-कविता समानता, संतू क्यों भागा, मछली-दीदी समानता) लिखें।",
    "task_en": "Write 4 short-answer board responses across both chapters."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"मछली\" कहानी का 150 शब्दों में 5-अंकीय सारांश व मूल संवेदना लिखें।",
    "task_en": "Write a 150-word 5-mark summary and thematic analysis of Machhli."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि \"आविन्यों\" स्वयं ईसाई मठ का नाम है।",
    "misconception_en": "Students confuse Avignon with the monastery’s name.",
    "correction_hi": "स्पष्ट करें: **आविन्यों** रोन नदी किनारे बसा शहर है, जबकि ईसाई मठ का नाम **ला शत्रूज** है (जो नदी पार **विलनव** में स्थित है)।",
    "correction_en": "Clarify: **Avignon** is the city, **Villeneuve** is the town across the Rhone, and **La Chartreuse** is the monastery."
  },
  {
    "misconception_hi": "छात्र समझते हैं कि मछली की कहानी में माँ भी मछली खाती थीं।",
    "misconception_en": "Students assume the whole family ate fish.",
    "correction_hi": "पाठ के अनुसार घर में केवल **पिताजी** मछली खाते थे; माँ और बच्चे नहीं खाते थे।",
    "correction_en": "Per the text, only **Father** ate fish in the household."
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
    '10000016-0006-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'आविन्यों मास्टर फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'आविन्यों शहर, रोन नदी, ला शत्रूज और 19/35/27 सूत्र याद करें।',
    'Recall Avignon’s geography, La Chartreuse, and the 19/35/27 creation numbers.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "आविन्यों — लेखक, नदी, देश, ला शत्रूज क्या है, और 19 दिन में कितनी कविताएँ व गद्य लिखे गए?",
  "front_en": "Author, river, country, what La Chartreuse is, and output in 19 days.",
  "back_hi": "लेखक: अशोक वाजपेयी · नदी: रोन (दक्षिण फ्रांस) · ला शत्रूज: 14वीं सदी का कार्थूसियन ईसाई मठ (विलनव में) · 19 दिन = 35 कविताएँ + 27 गद्य रचनाएँ।",
  "back_en": "Ashok Vajpeyi · River Rhone (Southern France) · La Chartreuse: Carthusian monastery · 19 days = 35 poems + 27 prose.",
  "pronunciation_hi": "आ-वि-न्यों · रोन न-दी · ला श-त्रूज · वि-ल-नव",
  "mnemonic_hi": "ट्रिक: रोन नदी (फ्रांस) → ला शत्रूज मठ → 19 दिन = 35 कविता + 27 गद्य!",
  "mnemonic_en": "Tip: Rhone (France) -> La Chartreuse -> 19 days = 35 poems + 27 prose!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'मछली कहानी फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'कहानी "मछली" के लेखक, संग्रह, मछलियों की संख्या और प्रमुख पात्र याद करें।',
    'Recall the author, source collection, fish counts, and characters of "Machhli".',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "मछली — लेखक, कहानी-संग्रह, कुल/मरी मछलियाँ, नौकर का नाम और मछली लेकर कौन भागा?",
  "front_en": "Author, collection, total/dead fish, servant’s name, and who fled with a fish.",
  "back_hi": "लेखक: विनोद कुमार शुक्ल · संग्रह: महाविद्यालय · कुल 3 मछलियाँ (1 मरी, 2 जिंदा) · नौकर: भग्गू · संतू एक मछली कुएँ में डालने के लिए भागा।",
  "back_en": "Vinod Kumar Shukla · Mahavidyalaya · 3 fish (1 dead, 2 alive) · Servant: Bhaggu · Santu fled to put one in the well.",
  "pronunciation_hi": "वि-नोद कु-मार शुक्-ल · सं-तू · भग्-गू",
  "mnemonic_hi": "ट्रिक: महाविद्यालय (संग्रह) + 3 मछली (1 मरी) + संतू (कुआँ) + भग्गू (नौकर)!",
  "mnemonic_en": "Tip: Mahavidyalaya + 3 fish (1 dead) + Santu (well) + Bhaggu (servant)!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'कला व पात्र मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सही विवरण से मिलाएँ:',
    'Match Column A with its exact description in Column B:',
    NULL, NULL,
    'आविन्यों और मछली — दोनों पाठों के महत्वपूर्ण नामों को सही पहचान से जोड़ें।', 'Match names from both Avignon and Machhli.',
    'ला शत्रूज = ईसाई मठ, पिकासो = महान चित्रकार, महाविद्यालय = मछली का कहानी-संग्रह, भग्गू = घर का नौकर।', 'All four pairs match Godhuli Part-2 Prose 9 and 10.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each name with its exact detail",
  "pairs": [
    {
      "id": "h6-m1",
      "left_hi": "ला शत्रूज",
      "left_en": "La Chartreuse",
      "right_hi": "विलनव में स्थित ईसाई मठ",
      "right_en": "Christian monastery in Villeneuve"
    },
    {
      "id": "h6-m2",
      "left_hi": "पिकासो",
      "left_en": "Picasso",
      "right_hi": "ला मादामोजेल द आविन्यों के चित्रकार",
      "right_en": "Painter of Les Demoiselles d’Avignon"
    },
    {
      "id": "h6-m3",
      "left_hi": "महाविद्यालय",
      "left_en": "Mahavidyalaya",
      "right_hi": "विनोद कुमार शुक्ल का कहानी-संग्रह",
      "right_en": "Story collection containing Machhli"
    },
    {
      "id": "h6-m4",
      "left_hi": "भग्गू",
      "left_en": "Bhaggu",
      "right_hi": "मछली काटने वाला घर का नौकर",
      "right_en": "Household servant who sliced the fish"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'आविन्यों की भौगोलिक स्थिति का सटीक वाक्य क्रम में सजाएँ:',
    'Arrange the factual sentence describing Avignon’s location:',
    NULL, NULL,
    '"आविन्यों दक्षिण फ्रांस" से शुरू कर "शहर है" पर समाप्त करें।', 'Start with "आविन्यों दक्षिण फ्रांस" and end with "शहर है".',
    'सही वाक्य: "आविन्यों दक्षिण फ्रांस में रोन नदी के किनारे बसा शहर है"।', 'Correct sentence: "आविन्यों दक्षिण फ्रांस में रोन नदी के किनारे बसा शहर है".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "आविन्यों की स्थिति वाला सटीक वाक्य बनाएँ",
  "prompt_en": "Build the geographical sentence on Avignon",
  "grammar_formula": "कर्ता (आविन्यों) + स्थान (दक्षिण फ्रांस में रोन नदी के किनारे बसा) + पूरक (शहर) + क्रिया",
  "tokens": [
    "आविन्यों",
    "दक्षिण",
    "फ्रांस",
    "में",
    "रोन",
    "नदी",
    "के",
    "किनारे",
    "बसा",
    "शहर",
    "है"
  ],
  "distractors": [
    "इटली",
    "टेम्स"
  ],
  "correct_sentence": "आविन्यों दक्षिण फ्रांस में रोन नदी के किनारे बसा शहर है",
  "pronunciation_hi": "आ-वि-न्यों द-क्षिण फ्रां-स में रोन न-दी के कि-ना-रे ब-सा श-हर है"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'कहानी "मछली" में संतू की इच्छा से जुड़ा मुख्य वाक्य सही क्रम में जोड़ें:',
    'Assemble the sentence explaining why Santu ran off with a fish:',
    NULL, NULL,
    '"संतू एक मछली" से प्रारंभ कर "भाग गया" पर समाप्त करें।', 'Start with "संतू एक मछली" and end with "भाग गया".',
    'सही क्रम: "संतू एक मछली लेकर कुएँ में डालने के लिए भाग गया"।', 'Exact sentence: "संतू एक मछली लेकर कुएँ में डालने के लिए भाग गया".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संतू के मछली बचाने का वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Santu saving a fish",
  "grammar_formula": "कर्ता (संतू) + पूर्वकालिक (एक मछली लेकर) + उद्देश्य (कुएँ में डालने के लिए) + क्रिया",
  "tokens": [
    "संतू",
    "एक",
    "मछली",
    "लेकर",
    "कुएँ",
    "में",
    "डालने",
    "के",
    "लिए",
    "भाग",
    "गया"
  ],
  "distractors": [
    "बाजार",
    "भग्गू"
  ],
  "correct_sentence": "संतू एक मछली लेकर कुएँ में डालने के लिए भाग गया",
  "pronunciation_hi": "सं-तू एक म-छ-ली ले-कर कु-एँ में डाल-ने के लि-ए भाग ग-या"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'BSEB 2-अंकीय प्रश्न "नदी और कविता में लेखक अशोक वाजपेयी ने क्या समानता देखी है?" के लिए 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Pick the 2/2 marks BSEB answer for "What similarity does Ashok Vajpeyi find between a river and a poem?"',
    NULL, NULL,
    'निरंतर प्रवाह, अनेक धाराओं का समाहार और कभी रिक्त न होना — इन बिंदुओं को चुनें।', 'Look for continuous flow, gathering diverse currents, and never running empty.',
    'लेखक के अनुसार नदी और कविता दोनों निरंतर प्रवाहित रहती हैं, अनेक अनुभवों-धाराओं को अपने में समेटती हैं और कभी खाली नहीं होतीं — यही उत्तर पूरे 2/2 अंक दिलाता है।', 'Both river and poem flow continuously, absorb diverse streams of life, and never run dry.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: नदी और कविता में समानता (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: River & Poem Parallel (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर बिहार बोर्ड की मार्किंग स्कीम के अनुसार पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Which answer strictly earns 2/2 marks under BSEB rubrics?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "नदी और कविता दोनों गर्मियों में सूख जाती हैं और फिर समाप्त हो जाती हैं।",
      "label_en": "Both river and poem dry up in summer and vanish completely."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "नदी और कविता दोनों में निरंतर प्रवाह होता है; दोनों अनेक धाराओं व अनुभवों को अपने भीतर समेटकर चलती हैं और कभी रिक्त नहीं होतीं।",
      "label_en": "Both river and poem possess continuous flow, gathering countless streams and experiences while never running empty."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "नदी केवल फ्रांस में बहती है और कविता केवल हिंदी टाइपराइटर से ही लिखी जा सकती है।",
      "label_en": "Rivers flow only in France and poems exist only on Hindi typewriters."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "दोनों का एकमात्र उद्देश्य पोप की राजधानी की सुरक्षा करना होता है।",
      "label_en": "Both exist solely to guard the former Papal capital."
    }
  ],
  "correct_choice_id": "c2"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'आविन्यों की नदी', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'दक्षिण फ्रांस का प्राचीन शहर "आविन्यों" किस नदी के किनारे बसा है?',
    'On the banks of which river is the southern French city Avignon situated?',
    $json$[{"key":"A","text_hi":"सीन नदी","text_en":"Seine River"},{"key":"B","text_hi":"रोन नदी","text_en":"Rhone River"},{"key":"C","text_hi":"टेम्स नदी","text_en":"Thames River"},{"key":"D","text_hi":"राइन नदी","text_en":"Rhine River"}]$json$::jsonb, 'B',
    'नदी के एक ओर आविन्यों और दूसरी ओर विलनव-ल-आविन्यों बसा है।', 'Flows between Avignon and Villeneuve-les-Avignon.',
    'आविन्यों दक्षिण फ्रांस में रोन नदी के किनारे बसा एक प्राचीन शहर है।', 'Avignon stands on the banks of the Rhone River.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'ला शत्रूज परिचय', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'अशोक वाजपेयी के पाठ में वर्णित "ला शत्रूज" क्या है?',
    'What is "La Chartreuse" described in Ashok Vajpeyi’s chapter?',
    $json$[{"key":"A","text_hi":"एक प्राचीन विश्वविद्यालय","text_en":"An ancient university"},{"key":"B","text_hi":"एक विशाल बांध","text_en":"A huge dam"},{"key":"C","text_hi":"एक प्रसिद्ध नाटक","text_en":"A famous drama"},{"key":"D","text_hi":"एक ईसाई मठ (कार्थूसियन संप्रदाय का)","text_en":"A Carthusian Christian monastery"}]$json$::jsonb, 'D',
    'चौदहवीं सदी में बना धार्मिक केंद्र जो आज कला-सृजन का केंद्र है।', 'A 14th-century religious residence now serving as an arts center.',
    'ला शत्रूज विलनव में स्थित चौदहवीं सदी का कार्थूसियन संप्रदाय का ईसाई मठ है।', 'La Chartreuse is a 14th-century Carthusian Christian monastery.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', '19 दिनों की रचनाएँ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'अशोक वाजपेयी ने ला शत्रूज में 19 दिनों के प्रवास के दौरान कितनी कविताएँ और कितनी गद्य रचनाएँ लिखीं?',
    'How many poems and prose pieces did Ashok Vajpeyi write during his 19-day stay at La Chartreuse?',
    $json$[{"key":"A","text_hi":"35 कविताएँ और 27 गद्य रचनाएँ","text_en":"35 poems and 27 prose pieces"},{"key":"B","text_hi":"27 कविताएँ और 35 गद्य रचनाएँ","text_en":"27 poems and 35 prose pieces"},{"key":"C","text_hi":"19 कविताएँ और 30 गद्य रचनाएँ","text_en":"19 poems and 30 prose pieces"},{"key":"D","text_hi":"40 कविताएँ और 20 गद्य रचनाएँ","text_en":"40 poems and 20 prose pieces"}]$json$::jsonb, 'A',
    'कविताओं की संख्या गद्य रचनाओं से आठ अधिक थी।', 'Poems outnumbered prose pieces by eight (35 vs. 27).',
    'अशोक वाजपेयी ने 19 दिनों में 35 कविताएँ और 27 गद्य रचनाएँ लिखीं।', 'He composed 35 poems and 27 prose pieces in 19 days.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'पिकासो की पहचान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2022',
    '"ला मादामोजेल द आविन्यों" किसकी विश्वविख्यात कलाकृति है?',
    'Whose world-famous artwork is "Les Demoiselles d’Avignon"?',
    $json$[{"key":"A","text_hi":"पीटर ब्रुक","text_en":"Peter Brook"},{"key":"B","text_hi":"कुमार गंधर्व","text_en":"Kumar Gandharva"},{"key":"C","text_hi":"पिकासो","text_en":"Picasso"},{"key":"D","text_hi":"पाल एलुआर","text_en":"Paul Eluard"}]$json$::jsonb, 'C',
    'बीसवीं सदी के विश्वप्रसिद्ध स्पेनिश चित्रकार।', 'The iconic 20th-century painter.',
    '"ला मादामोजेल द आविन्यों" विश्वप्रसिद्ध चित्रकार पाब्लो पिकासो की अमर चित्रकृति है।', 'Pablo Picasso painted Les Demoiselles d’Avignon.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'मछली का कहानी संग्रह', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2024',
    'विनोद कुमार शुक्ल की कहानी "मछली" उनके किस कहानी-संग्रह से संकलित है?',
    'From which story collection by Vinod Kumar Shukla is "Machhli" taken?',
    $json$[{"key":"A","text_hi":"पेड़ पर कमरा","text_en":"Ped Par Kamra"},{"key":"B","text_hi":"नौकर की कमीज","text_en":"Naukar Ki Kameez"},{"key":"C","text_hi":"खिलेगा तो देखेंगे","text_en":"Khilega To Dekhenge"},{"key":"D","text_hi":"महाविद्यालय","text_en":"Mahavidyalaya"}]$json$::jsonb, 'D',
    'उच्च शिक्षण संस्थान के अर्थ वाला शीर्षक।', 'A title meaning "College".',
    '"मछली" कहानी विनोद कुमार शुक्ल के कहानी-संग्रह "महाविद्यालय" से संकलित है।', 'Machhli is drawn from the collection Mahavidyalaya.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'मछलियों की संख्या', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'पिताजी बाजार से कितनी मछलियाँ खरीदकर लाए थे और उनमें से कितनी मर चुकी थीं?',
    'How many fish did Father buy from the market, and how many had already died?',
    $json$[{"key":"A","text_hi":"3 मछलियाँ (1 मर चुकी थी)","text_en":"3 fish (1 dead)"},{"key":"B","text_hi":"4 मछलियाँ (2 मर चुकी थीं)","text_en":"4 fish (2 dead)"},{"key":"C","text_hi":"2 मछलियाँ (1 मर चुकी थी)","text_en":"2 fish (1 dead)"},{"key":"D","text_hi":"5 मछलियाँ (1 मर चुकी थी)","text_en":"5 fish (1 dead)"}]$json$::jsonb, 'A',
    'झोले में तीन मछलियाँ थीं जिनमें दो तड़प रही थीं।', 'Three fish in total, with two still alive.',
    'पिताजी ने कुल 3 मछलियाँ खरीदी थीं, जिनमें से 1 मर चुकी थी और 2 जीवित थीं।', 'Father bought 3 fish; 1 was dead and 2 were alive.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'संतू का मछली बचाना', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    'संतू एक मछली लेकर कहाँ डालने के लिए भागा था?',
    'Where did Santu run off intending to put a live fish?',
    $json$[{"key":"A","text_hi":"तालाब में","text_en":"Into a pond"},{"key":"B","text_hi":"कुएँ में","text_en":"Into the well"},{"key":"C","text_hi":"नदी में","text_en":"Into a river"},{"key":"D","text_hi":"नाली में","text_en":"Into a drain"}]$json$::jsonb, 'B',
    'घर के भीतर का जल-स्रोत जिससे बाल्टी से पानी खींचा जाता है।', 'The courtyard water source from which buckets draw water.',
    'संतू मछली को काटने से बचाकर घर के कुएँ में डालने के लिए भागा था ताकि वह बड़ी हो जाए।', 'Santu ran to drop the fish into the courtyard well.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'नौकर भग्गू की भूमिका', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    '"मछली" कहानी में संतू के पीछे दौड़कर उसके हाथ से मछली किसने छीन ली?',
    'Who chased after Santu and snatched the fish from his hands in "Machhli"?',
    $json$[{"key":"A","text_hi":"नरेन ने","text_en":"Naren"},{"key":"B","text_hi":"पिताजी ने","text_en":"Father"},{"key":"C","text_hi":"भग्गू ने","text_en":"Bhaggu"},{"key":"D","text_hi":"बड़े भाई ने","text_en":"Elder brother"}]$json$::jsonb, 'C',
    'घर का नौकर जो पाटे पर मछली काट रहा था।', 'The household servant who was slicing the fish.',
    'घर के नौकर भग्गू ने संतू के पीछे दौड़कर कुएँ के पास उसके हाथ से मछली छीन ली।', 'Servant Bhaggu chased Santu and took the fish back.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'Exam Pool: पीटर ब्रुक प्रसंग', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2024',
    'अशोक वाजपेयी पहली बार लगभग दस वर्ष पहले आविन्यों किसका विवादास्पद "महाभारत" देखने गए थे?',
    'Whose controversial staging of "Mahabharata" had Ashok Vajpeyi visited Avignon to watch ten years earlier?',
    $json$[{"key":"A","text_hi":"पाब्लो पिकासो का","text_en":"Pablo Picasso’s"},{"key":"B","text_hi":"आंद्रे ब्रेताँ का","text_en":"Andre Breton’s"},{"key":"C","text_hi":"रेने शा का","text_en":"Rene Char’s"},{"key":"D","text_hi":"पीटर ब्रुक का","text_en":"Peter Brook’s"}]$json$::jsonb, 'D',
    'प्रसिद्ध रंगमंच निर्देशक जिन्होंने आविन्यों की पत्थर खदान में महाभारत मंचित किया था।', 'Celebrated stage director who mounted Mahabharata at Avignon.',
    'अशोक वाजपेयी पहली बार पीटर ब्रुक का विवादास्पद "महाभारत" देखने आविन्यों गए थे।', 'He first visited Avignon to see Peter Brook’s Mahabharata.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'Exam Pool: घर में मछली खाने वाला', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2025',
    '"मछली" कहानी में पूरे परिवार में केवल कौन मछली खाता था?',
    'Who was the only person in the household who ate fish in "Machhli"?',
    $json$[{"key":"A","text_hi":"माँ","text_en":"Mother"},{"key":"B","text_hi":"पिताजी","text_en":"Father"},{"key":"C","text_hi":"दीदी","text_en":"Didi"},{"key":"D","text_hi":"संतू","text_en":"Santu"}]$json$::jsonb, 'B',
    'जिन्होंने बाजार से तीन मछलियाँ खरीदकर भेजी थीं।', 'The one who bought the three fish from the market.',
    'कहानी के अनुसार घर में केवल पिताजी ही मछली खाते थे; माँ, दीदी व बच्चे नहीं खाते थे।', 'Only Father ate fish in the house.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'Exam Pool: विलनव का अर्थ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    '"आविन्यों" पाठ में उल्लिखित "विलनव (Villeneuve)" क्या है?',
    'What is "Villeneuve" mentioned in the chapter "Avignon"?',
    $json$[{"key":"A","text_hi":"रोन नदी के दूसरी ओर बसा एक छोटा-सा गाँव / नई बस्ती","text_en":"A small town/new village across the Rhone River"},{"key":"B","text_hi":"एक प्राचीन चर्च की घंटी","text_en":"An ancient church bell"},{"key":"C","text_hi":"फ्रांस की राजधानी","text_en":"Capital of France"},{"key":"D","text_hi":"पिकासो का संग्रहालय","text_en":"Picasso’s museum"}]$json$::jsonb, 'A',
    'इसका शाब्दिक अर्थ ही "नया गाँव" (आविन्यों का नया गाँव) है।', 'Its literal meaning is "New Village" across the river from Avignon.',
    'विलनव (विलनव-ल-आविन्यों) रोन नदी के दूसरी ओर बसा छोटा-सा गाँव है जहाँ ला शत्रूज मठ स्थित है।', 'Villeneuve is the small town across the Rhone River housing La Chartreuse.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'Exam Pool: नरेन का परिचय', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    '"मछली" कहानी में पिताजी ने नौकर भग्गू को किसके घर में घुसने पर हाथ-पैर तोड़कर बाहर फेंकने का आदेश दिया था?',
    'Whom did Father order Bhaggu to beat and throw out if he entered the house in "Machhli"?',
    $json$[{"key":"A","text_hi":"मछली बेचने वाले के","text_en":"The fish seller"},{"key":"B","text_hi":"पड़ोसी के","text_en":"The neighbour"},{"key":"C","text_hi":"नरेन के (दीदी के प्रेमी)","text_en":"Naren (Didi’s love interest)"},{"key":"D","text_hi":"संतू के दोस्त के","text_en":"Santu’s friend"}]$json$::jsonb, 'C',
    'उसी के कारण दीदी कमरे में चुपचाप सिसक रही थीं।', 'The reason behind Father’s fury and Didi’s silent weeping.',
    'पिताजी दीदी के प्रेमी नरेन से क्रोधित थे और उन्होंने भग्गू को नरेन के घर में आने पर बाहर फेंकने की धमकी दी थी।', 'Father angrily warned Bhaggu to throw Naren out if he ever came home.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'मछलियों को लेकर बच्चों की क्या अभिलाषा थी और संतू मछली लेकर क्यों भागा?',
    'What did the children wish to do with the fish, and why did Santu run away with one?',
    NULL, NULL,
    'कुएँ में मछली पालने की इच्छा और भग्गू द्वारा काटे जाने के डर से बचाने का प्रयास — दोनों लिखें।', 'Cover both their wish to raise a fish in the well and Santu’s attempt to rescue one from Bhaggu.',
    NULL, NULL,
    'विनोद कुमार शुक्ल की कहानी *मछली* के अनुसार:
1. **बच्चों की अभिलाषा:** दोनों भाई (कथावाचक और संतू) चाहते थे कि पिताजी से एक जीवित मछली माँगकर उसे घर के **कुएँ में डाल दें** ताकि वह बड़ी हो जाए और वे जब चाहें बाल्टी से निकालकर खेलें और फिर कुएँ में छोड़ दें।
2. **संतू के भागने का कारण:** जब नौकर **भग्गू** पाटे पर मछली काटने लगा, तो संतू का कोमल मन करुणा से भर गया और वह एक जीवित मछली को कटने से बचाकर **कुएँ में डालने** के लिए भाग निकला।', 'In Vinod Kumar Shukla’s story *Machhli*:
1. **The Boys’ Wish:** The brothers hoped to ask Father for one live fish to put into their courtyard **well** so it could grow and be their playful companion.
2. **Why Santu Fled:** Watching servant **Bhaggu** slice the fish distressed tender-hearted Santu, who grabbed a live fish and sprinted toward the well to save its life.',
    $json$[{"cue_hi":"अभिलाषा = एक मछली कुएँ में पालकर उससे खेलना","cue_en":"Wish = keep a live fish in the well as a pet"},{"cue_hi":"भागने का कारण = भग्गू के चाकू से मछली की जान बचाना","cue_en":"Reason = save the fish from Bhaggu’s knife"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"कुएँ में मछली पालने की बच्चों की अभिलाषा का स्पष्ट उल्लेख","criterion_en":"Stating the boys’ wish to keep a fish in the well"},{"step_no":2,"marks":1,"criterion_hi":"भग्गू द्वारा काटने के भय व संतू की करुणा का कारण स्पष्ट करना","criterion_en":"Explaining Santu’s compassion and flight from Bhaggu’s chopping"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0006-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch6', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'अशोक वाजपेयी की ललित रचना "आविन्यों" का सारांश लिखते हुए वहाँ के 19 दिनों के रचनात्मक अनुभव और नदी-कविता दर्शन को स्पष्ट कीजिए।',
    'Summarize Ashok Vajpeyi’s "Avignon", highlighting his 19-day creative residency and his philosophy of the river and poetry.',
    NULL, NULL,
    'चार बिंदुओं में लिखें: आविन्यों व ला शत्रूज परिचय, 19 दिनों का सृजन (35 कविता/27 गद्य), कला-सांस्कृतिक संदर्भ (पीटर ब्रुक/पिकासो), तथा नदी और कविता का दर्शन।', 'Organize in 4 sections: Avignon & La Chartreuse, 19-Day Creative Output, Art/Theatre Context, and River-Poetry Philosophy.',
    NULL, NULL,
    'प्रख्यात कवि **अशोक वाजपेयी** की ललित रचना *आविन्यों* दक्षिण फ्रांस के ऐतिहासिक कला-नगर के उनके अद्वितीय रचनात्मक प्रवास का जीवंत चित्रण है:
1. **आविन्यों और ला शत्रूज का परिचय:** आविन्यों दक्षिण फ्रांस में **रोन नदी** के किनारे बसा एक प्राचीन मध्ययुगीन शहर है, जो कभी पोप की राजधानी थी। नदी के दूसरी ओर **विलनव** बस्ती में चौदहवीं सदी का कार्थूसियन ईसाई मठ **ला शत्रूज** स्थित है, जिसे अब प्रसिद्ध कला-केंद्र बना दिया गया है।
2. **19 दिनों की रचनात्मक साधना:** फ्रेंच सरकार के निमंत्रण पर लेखक **24 अक्टूबर से 10 नवंबर 1994** तक कुल **19 दिन** ला शत्रूज में ठहरे। वे केवल **हिंदी टाइपराइटर, 3–4 पुस्तकें व संगीत के टेप** लेकर गए थे और उस एकांत में उन्होंने **35 कविताएँ तथा 27 गद्य रचनाएँ** लिखीं।
3. **समृद्ध कला एवं रंगमंच विरासत:** हर वर्ष गर्मियों में यहाँ यूरोप का प्रसिद्ध **रंग-समारोह** होता है। लेखक 10 वर्ष पहले **पीटर ब्रुक** का *महाभारत* देखने भी यहाँ आए थे। **पिकासो** की विश्वप्रसिद्ध पेंटिंग *ला मादामोजेल द आविन्यों* तथा आंद्रे ब्रेताँ, रेने शा व पाल एलुआर की 30 संयुक्त कविताएँ इसी नगर की कलात्मक ऊर्जा के प्रमाण हैं।
4. **नदी और कविता का दर्शन:** रोन नदी के तट पर बैठकर लेखक अनुभव करते हैं कि **नदी और कविता** दोनों निरंतर प्रवाहित रहती हैं, अनेक अनुभवों को समेटती हैं और कभी रिक्त नहीं होतीं। उनकी कविता *नदी के किनारे भी नदी है* इसी सृजनशील शांत एकांत की देन है।', 'Poet **Ashok Vajpeyi’s** lyrical travelogue *Avignon* captures a deeply creative residency in southern France:
1. **Avignon & La Chartreuse:** Situated along the **Rhone River**, medieval Avignon was once the Papal capital. Across the river in **Villeneuve** stands **La Chartreuse**, a 14th-century Carthusian monastery transformed into a celebrated arts center.
2. **19 Days of Focused Creation:** Invited by the French government from **24 October to 10 November 1994**, Vajpeyi carried only a **Hindi typewriter, 3–4 books, and music tapes** — producing **35 poems and 27 prose pieces** in 19 tranquil days.
3. **Rich Cultural Legacy:** Avignon hosts a premier summer **theatre festival** (where Vajpeyi earlier saw **Peter Brook’s** *Mahabharata*) and inspired **Picasso’s** *Les Demoiselles d’Avignon* as well as 30 collaborative poems by Breton, Char, and Eluard.
4. **Philosophy of River and Poem:** Contemplating the Rhone, Vajpeyi sees that both a **river and a poem** flow ceaselessly, gathering diverse currents of life without ever running dry.',
    $json$[{"cue_hi":"दक्षिण फ्रांस, रोन नदी, विलनव व ला शत्रूज (ईसाई मठ)","cue_en":"Southern France, Rhone, Villeneuve & La Chartreuse"},{"cue_hi":"19 दिन (1994) + टाइपराइटर/पुस्तकें/टेप -> 35 कविता + 27 गद्य","cue_en":"19 days + typewriter/books/tapes -> 35 poems + 27 prose"},{"cue_hi":"रंग-समारोह, पीटर ब्रुक (महाभारत), पिकासो (ला मादामोजेल द आविन्यों)","cue_en":"Theatre festival, Peter Brook, Picasso"},{"cue_hi":"नदी और कविता = निरंतर प्रवाह व कभी रिक्त न होना","cue_en":"River & poem = ceaseless flow, never empty"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"आविन्यों (रोन नदी, दक्षिण फ्रांस) व ला शत्रूज मठ का सटीक परिचय","criterion_en":"Accurate intro of Avignon (Rhone) and La Chartreuse"},{"step_no":2,"marks":1.5,"criterion_hi":"19 दिनों के प्रवास, सामान व 35 कविता/27 गद्य सृजन का विवरण","criterion_en":"Detailing 19-day stay, items carried, and 35 poems/27 prose"},{"step_no":3,"marks":1,"criterion_hi":"रंग-समारोह, पीटर ब्रुक व पिकासो के कला-संदर्भों का उल्लेख","criterion_en":"Citing summer festival, Peter Brook, and Picasso"},{"step_no":4,"marks":1,"criterion_hi":"नदी और कविता की समानता व काव्यात्मक निष्कर्ष","criterion_en":"Explaining river-poem parallel and concluding insight"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-10-MIL-HI-CH7 — Naubatkhane Mein Ibadat (Yatindra Mishra) & Shiksha aur Sanskriti (Mahatma Gandhi)
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-10-mil-hi-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: नौबतखाने में इबादत + शिक्षा और संस्कृति",
  "title_en": "30-Second Mindmap: Ustad Bismillah Khan & Mahatma Gandhi",
  "read_time_seconds": 30,
  "central_node": {
    "id": "hin7-root",
    "label_hi": "सुर की इबादत एवं गांधी-शिक्षा",
    "label_en": "Sacred Music & Gandhian Education",
    "subtitle_hi": "गोधूलि-2, गद्य 11–12 · यतीन्द्र मिश्र एवं महात्मा गांधी",
    "subtitle_en": "Godhuli-2, Prose 11–12 · Yatindra Mishra & Mahatma Gandhi"
  },
  "branches": [
    {
      "id": "hin7-b1",
      "label_hi": "1. बिस्मिल्ला खाँ (बिहार गौरव)",
      "label_en": "1. Bismillah Khan (Bihar Pride)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "hin7-b1a",
          "label_hi": "बचपन का नाम: अमीरुद्दीन | जन्म: 21 मार्च 1916, डुमराँव (बक्सर, बिहार) | भारत रत्न (2001)",
          "label_en": "Childhood name: Amiruddin | Born 1916, Dumraon (Bihar) | Bharat Ratna"
        },
        {
          "id": "hin7-b1b",
          "label_hi": "लेखक: यतीन्द्र मिश्र (1977, अयोध्या) | विधा: व्यक्तिचित्र | बड़े भाई: शम्सुद्दीन",
          "label_en": "Author: Yatindra Mishra (1977, Ayodhya) | Genre: Biographical Sketch"
        }
      ]
    },
    {
      "id": "hin7-b2",
      "label_hi": "2. शहनाई, काशी व सच्चे सुर की दुआ",
      "label_en": "2. Shehnai, Kashi & True Sur",
      "color": "#B45309",
      "children": [
        {
          "id": "hin7-b2a",
          "label_hi": "डुमराँव में सोन किनारे की नरकट से रीड | शहनाई = \"शाहनय\" (सुषिर वाद्यों में शाह)",
          "label_en": "Reeds from Dumraon’s Sone banks | Shehnai = \"Shahnai\" (king of wind instruments)"
        },
        {
          "id": "hin7-b2b",
          "label_hi": "काशी = संस्कृति की पाठशाला | नमाज़ में दुआ: \"सच्चा सुर बख्श दे\" | बालाजी व मुहर्रम",
          "label_en": "Kashi = school of culture | Prayer for a true note | Balaji Temple & Muharram"
        }
      ]
    },
    {
      "id": "hin7-b3",
      "label_hi": "3. महात्मा गांधी व शिक्षा का लक्ष्य",
      "label_en": "3. Mahatma Gandhi & True Education",
      "color": "#047857",
      "children": [
        {
          "id": "hin7-b3a",
          "label_hi": "जन्म: 2 अक्टूबर 1869 (पोरबंदर) = अहिंसा दिवस | रचना: हिंद स्वराज, यंग इंडिया, हरिजन",
          "label_en": "Born: 2 Oct 1869 (Porbandar) = Non-Violence Day | Works: Hind Swaraj, Young India"
        },
        {
          "id": "hin7-b3b",
          "label_hi": "बढ़िया शिक्षा = अहिंसक प्रतिरोध व चरित्र-निर्माण | आध्यात्मिक शिक्षा = हृदय की शिक्षा",
          "label_en": "Best education = non-violent resistance & character | Spiritual = education of heart"
        }
      ]
    },
    {
      "id": "hin7-b4",
      "label_hi": "4. दस्तकारी व विश्व-संस्कृति",
      "label_en": "4. Handicrafts & Cultural Openness",
      "color": "#7C3AED",
      "children": [
        {
          "id": "hin7-b4a",
          "label_hi": "साक्षरता शिक्षा का न अंत है न आरंभ; दस्तकारी (तालीम) से हाथ-बुद्धि-हृदय का विकास",
          "label_en": "Literacy is only a tool; crafts develop hand, intellect, and heart together"
        },
        {
          "id": "hin7-b4b",
          "label_hi": "सभी संस्कृतियों की हवा घर में आए, पर अपने पाँव न उखड़ने दूँ (स्वदेशी जड़ें + उदारता)",
          "label_en": "Welcome winds of all cultures without being swept off our own cultural feet"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "hin7-sec1",
    "order": 1,
    "heading_hi": "1. यतीन्द्र मिश्र, भारत रत्न बिस्मिल्ला खाँ (डुमराँव, बिहार) एवं महात्मा गांधी का कालक्रम",
    "heading_en": "1. Biographical Timeline: Yatindra Mishra, Bharat Ratna Bismillah Khan & Mahatma Gandhi",
    "analogy_hi": "बिहार के हर छात्र के लिए यह परम गौरव की बात है कि विश्व के महानतम शहनाई वादक **भारत रत्न उस्ताद बिस्मिल्ला खाँ** का जन्म **बिहार के डुमराँव (बक्सर)** में हुआ था! इस अंतिम अध्याय में हम डुमराँव-काशी की गंगा-जमुनी संस्कृति और राष्ट्रपिता **महात्मा गांधी** के शिक्षा-दर्शन — दोनों को एक साथ आत्मसात करेंगे।",
    "analogy_en": "Every student of Bihar takes pride that Bharat Ratna **Ustad Bismillah Khan** was born in **Dumraon, Buxar (Bihar)**! This closing module unites the Ganga-Jamuni harmony of Dumraon-Kashi with **Mahatma Gandhi’s** timeless vision of education.",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "महात्मा गांधी (1869–1948), उस्ताद बिस्मिल्ला खाँ (1916–2006) एवं यतीन्द्र मिश्र (1977–)",
      "title_en": "Mahatma Gandhi, Ustad Bismillah Khan & Yatindra Mishra — Key Milestones",
      "caption_hi": "BSEB मैट्रिक के सर्वाधिक महत्वपूर्ण जन्म, सम्मान एवं साहित्यिक वर्ष",
      "caption_en": "High-frequency biographical dates and honours for BSEB Matric",
      "events": [
        {
          "year": "2 अक्टूबर 1869",
          "title_hi": "महात्मा गांधी का जन्म (पोरबंदर, गुजरात) — विश्व अहिंसा दिवस",
          "title_en": "Birth of Mahatma Gandhi (Porbandar, Gujarat)",
          "detail_hi": "पिता करमचंद गांधी, माता पुतलीबाई, पत्नी कस्तूरबा; 1893–1914 दक्षिण अफ्रीका सत्याग्रह; 1909 \"हिंद स्वराज\"।",
          "detail_en": "Satyagraha in South Africa (1893–1914); authored Hind Swaraj (1909) and My Experiments with Truth.",
          "highlight": true
        },
        {
          "year": "21 मार्च 1916",
          "title_hi": "उस्ताद बिस्मिल्ला खाँ (अमीरुद्दीन) का जन्म — डुमराँव (बक्सर, बिहार)",
          "title_en": "Birth of Ustad Bismillah Khan (Amiruddin) — Dumraon, Bihar",
          "detail_hi": "पिता पैगंबर बख्श खाँ, माता मिट्ठन, बड़े भाई शम्सुद्दीन; 6 वर्ष की आयु में ननिहाल काशी आ गए।",
          "detail_en": "Moved at age 6 to maternal home in Kashi to train under uncles Sadiq Hussain and Ali Baksh.",
          "highlight": true
        },
        {
          "year": "30 जनवरी 1948",
          "title_hi": "महात्मा गांधी की शहादत (दिल्ली)",
          "title_en": "Martyrdom of Mahatma Gandhi",
          "detail_hi": "रवींद्रनाथ ठाकुर ने उन्हें \"महात्मा\" कहा; पत्रिकाएँ: हरिजन, यंग इंडिया, नवजीवन।",
          "detail_en": "Called \"Mahatma\" by Rabindranath Tagore; edited Harijan, Young India, and Navjivan."
        },
        {
          "year": "1977 ई.",
          "title_hi": "यतीन्द्र मिश्र का जन्म (अयोध्या, उत्तर प्रदेश)",
          "title_en": "Birth of Yatindra Mishra (Ayodhya, UP)",
          "detail_hi": "कवि, संपादक व संगीत-मर्मज्ञ; कृतियाँ: यदा-कदा, अयोध्या तथा अन्य कविताएँ, ड्योढ़ी पर आलाप, गिरिजा, यार जुलाहे।",
          "detail_en": "Poet and music connoisseur; authored Yada-Kada, Dyodhi Par Alaap, Girija, and Yaar Julahe."
        },
        {
          "year": "2001 / 2006",
          "title_hi": "बिस्मिल्ला खाँ को \"भारत रत्न\" (2001) एवं निधन (21 अगस्त 2006)",
          "title_en": "Bharat Ratna to Bismillah Khan (2001) & Passing (2006)",
          "detail_hi": "80 बरस तक सुर की इबादत; काशी को संस्कृति की पाठशाला और जन्नत माना।",
          "detail_en": "80 years of devotion to pure musical tone; revered Kashi as the school of culture.",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### भाग क — यतीन्द्र मिश्र (नौबतखाने में इबादत — व्यक्तिचित्र)\n- **लेखक:** यतीन्द्र मिश्र (जन्म: **1977 ई.**, अयोध्या, उ.प्र.)। *विमला देवी फाउंडेशन* का संचालन।\n- **प्रमुख कृतियाँ:** *यदा-कदा*, *अयोध्या तथा अन्य कविताएँ*, *ड्योढ़ी पर आलाप* (काव्य); *गिरिजा* (गिरिजा देवी पर), *यार जुलाहे* (गुलज़ार पर), *थाती*।\n- **नायक:** **भारत रत्न उस्ताद बिस्मिल्ला खाँ** (बचपन का नाम: **अमीरुद्दीन**; जन्म: **डुमराँव, बक्सर, बिहार**, 1916; निधन: 21 अगस्त 2006)।\n\n### भाग ख — महात्मा गांधी (शिक्षा और संस्कृति — शिक्षाशास्त्र निबंध)\n- **पूरा नाम:** मोहनदास करमचंद गांधी (जन्म: **2 अक्टूबर 1869**, पोरबंदर, गुजरात; शहादत: **30 जनवरी 1948**)। **2 अक्टूबर** को अंतर्राष्ट्रीय **अहिंसा दिवस** मनाया जाता है।\n- **प्रमुख रचनाएँ एवं पत्रिकाएँ:** *हिंद स्वराज* (1909), *सत्य के साथ मेरे प्रयोग* (आत्मकथा), *हरिजन*, *यंग इंडिया*, *नवजीवन*।\n- **विशेष उपाधि:** **रवींद्रनाथ ठाकुर** ने इन्हें सबसे पहले **\"महात्मा\"** कहा और राष्ट्र ने इन्हें **\"राष्ट्रपिता / बापू\"** का सम्मान दिया।",
    "concept_md_en": "### Part A — Yatindra Mishra (Naubatkhane Mein Ibadat — Biographical Sketch)\n- **Author:** Yatindra Mishra (b. 1977, Ayodhya); acclaimed poet and music scholar.\n- **Subject:** **Bharat Ratna Ustad Bismillah Khan** (childhood name **Amiruddin**, born 1916 in **Dumraon, Bihar**).\n\n### Part B — Mahatma Gandhi (Shiksha aur Sanskriti — Educational Essay)\n- **Life:** 2 October 1869 (International Day of Non-Violence) — 30 January 1948.\n- **Works:** *Hind Swaraj*, *My Experiments with Truth*, *Harijan*, *Young India*, *Navjivan*.",
    "exam_tip_hi": "दोनों पाठों की विधा याद रखें: **\"नौबतखाने में इबादत\" = व्यक्तिचित्र**, और **\"शिक्षा और संस्कृति\" = शिक्षाशास्त्र (निबंध)**। साथ ही **अमीरुद्दीन** = बिस्मिल्ला खाँ के बचपन का नाम!",
    "exam_tip_en": "Genre locks: *Naubatkhane Mein Ibadat* = **Biographical Sketch (Vyaktichitra)**; *Shiksha aur Sanskriti* = **Educational Essay**.",
    "glossary_terms": [
      {
        "term_hi": "नौबतखाना",
        "term_en": "Drum-House / Music Gallery over Entrance",
        "pronunciation_hi": "नौ-ब-त-खा-ना",
        "definition_hi": "मंदिर या महल के मुख्य द्वार के ऊपर बना वह कक्ष जहाँ मंगल-वाद्य (शहनाई-नगाड़ा) बजाए जाते हैं।",
        "definition_en": "Elevated gallery above a temple or palace gateway where auspicious music is played."
      },
      {
        "term_hi": "इबादत",
        "term_en": "Worship / Prayerful Devotion",
        "pronunciation_hi": "इ-बा-दत",
        "definition_hi": "उपासना या आराधना (बिस्मिल्ला खाँ के लिए सच्चे सुर की साधना ही खुदा की इबादत थी)।",
        "definition_en": "Reverent worship (for Bismillah Khan, pure music itself was prayer)."
      }
    ],
    "quick_check": {
      "q_hi": "उस्ताद बिस्मिल्ला खाँ के बचपन का नाम क्या था और उनका जन्म बिहार के किस स्थान पर हुआ था?",
      "q_en": "What was Ustad Bismillah Khan’s childhood name and birthplace in Bihar?",
      "answer_hi": "बचपन का नाम: **अमीरुद्दीन** | जन्म-स्थान: **डुमराँव (बक्सर, बिहार)**।",
      "answer_en": "Childhood name: **Amiruddin** | Birthplace: **Dumraon (Buxar, Bihar)**."
    }
  },
  {
    "id": "hin7-sec2",
    "order": 2,
    "heading_hi": "2. नौबतखाने में इबादत: डुमराँव की नरकट, शहनाई-शाहनय, काशी और सच्चे सुर की दुआ",
    "heading_en": "2. Devotion in the Naubatkhana: Dumraon’s Reed, Shehnai, Kashi & Prayer for Pure Tone",
    "analogy_hi": "जब भारत में किसी के घर शहनाई बजती है तो पूरा आँगन मंगलमय हो जाता है — और उस शहनाई की जान **डुमराँव (बिहार)** में सोन नदी किनारे उगने वाली **नरकट घास** है! बिस्मिल्ला खाँ बालाजी मंदिर की ड्योढ़ी पर शहनाई बजाकर और पाँच वक्त नमाज़ में **\"सच्चा सुर\"** माँगकर भारत की गंगा-जमुनी संस्कृति के सबसे उज्ज्वल प्रतीक बने।",
    "analogy_en": "The soulful voice of India’s auspicious Shehnai comes from the **Narkat reed** growing along the Sone River in **Dumraon, Bihar** — uniting temple courtyards and five daily prayers in Bismillah Khan’s sacred art.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "नौबतखाने में इबादत — 6 अचूक बोर्ड तथ्य (OMR एवं 2M/5M सारणी)",
      "title_en": "Naubatkhane Mein Ibadat — Six High-Yield Board Facts",
      "caption_hi": "डुमराँव, शहनाई, काशी, मुहर्रम और फटी तहमत के सभी प्रमुख प्रसंग",
      "caption_en": "Complete coverage of Dumraon, Shehnai, Kashi, Muharram, and humility",
      "headers_hi": [
        "प्रसंग / विषय",
        "पाठ का सटीक विवरण",
        "संभावित बोर्ड प्रश्न"
      ],
      "headers_en": [
        "Episode / Topic",
        "Exact Textbook Detail",
        "Likely Exam Question"
      ],
      "rows": [
        {
          "cells_hi": [
            "डुमराँव की महत्ता (बिहार)",
            "बिस्मिल्ला खाँ की जन्मभूमि तथा सोन नदी के किनारे पाई जाने वाली \"नरकट\" घास का स्थान, जिससे शहनाई की रीड बनती है।",
            "डुमराँव की महत्ता किस कारण से है? (2M PYQ)।"
          ],
          "cells_en": [
            "Significance of Dumraon",
            "Birthplace of Bismillah Khan & home to Narkat reed along Sone River used for Shehnai reeds.",
            "Why is Dumraon famous? (Classic 2M PYQ)."
          ]
        },
        {
          "cells_hi": [
            "सुषिर वाद्य व \"शाहनय\"",
            "फूँककर बजाए जाने वाले वाद्यों को सुषिर वाद्य (अरब में \"नय\") कहते हैं; शहनाई को \"शाहनय\" (सुषिर वाद्यों में शाह) कहा जाता है।",
            "सुषिर वाद्यों में \"शाह\" की उपाधि किसे मिली है? -> शहनाई।"
          ],
          "cells_en": [
            "Sushir Vadya & Shahnai",
            "Wind instruments are called Sushir (Nai in Arabia); Shehnai is \"Shahnai\" (king among wind instruments).",
            "King among wind instruments -> Shehnai."
          ]
        },
        {
          "cells_hi": [
            "काशी, बालाजी व रसूलनबाई",
            "काशी के बालाजी मंदिर की ड्योढ़ी पर मामा सादिक हुसैन व अली बख्श के साथ रियाज़; रास्ते में रसूलनबाई व बतूलनबाई की ठुमरी-टप्पे सुनकर संगीत-रुचि जगी।",
            "बिस्मिल्ला खाँ के मामा व संगीत की प्रारंभिक प्रेरणा (रसूलनबाई-बतूलनबाई)।"
          ],
          "cells_en": [
            "Kashi, Balaji & Rasulanbai",
            "Practised at Balaji Temple with uncles Sadiq Hussain & Ali Baksh; inspired by Rasulanbai & Batulanbai’s songs.",
            "Early musical inspiration -> Rasulanbai & Batulanbai."
          ]
        },
        {
          "cells_hi": [
            "कुलसुम कचौड़ी व सुलोचना सिनेमा",
            "पक्का महाल में रहते थे; कुलसुम हलवाईन की \"संगीतमयी कचौड़ी\" (छन्न की आवाज़ में आरोह-अवरोह) और अभिनेत्री सुलोचना की फिल्मों (6 पैसे टिकट) के शौकीन।",
            "संगीतमयी कचौड़ी -> कुलसुम; पसंदीदा अभिनेत्री -> सुलोचना।"
          ],
          "cells_en": [
            "Kulsum’s Kachori & Sulochana",
            "Loved Kulsum’s \"musical kachori\" sizzle and actress Sulochana’s films (6-paisa ticket).",
            "Favourite actress -> Sulochana; Kachori -> Kulsum."
          ]
        },
        {
          "cells_hi": [
            "मुहर्रम और गंगा-जमुनी संस्कृति",
            "मुहर्रम में 10 दिन शोक मनाते; 8वीं तारीख को दालमंडी से फातमान तक 8 किमी पैदल चलते हुए भीगी आँखों से \"नोहा\" बजाते।",
            "मुहर्रम पर्व से बिस्मिल्ला खाँ का जुड़ाव (2M PYQ)।"
          ],
          "cells_en": [
            "Muharram & Secular Harmony",
            "Observed 10 days of Muharram grief; walked 8 km on the 8th day playing tearful Noha.",
            "Connection with Muharram (2M PYQ)."
          ]
        },
        {
          "cells_hi": [
            "फटी तहमत व सच्चे सुर की दुआ",
            "भारत रत्न मिलने पर भी फटी तहमत (लुंगी) पहनते — बोले: \"भारत रत्न शहनाई पर मिला है, लुंगिया पर नहीं; खुदा फटा सुर न बख्शें, लुंगी तो कल सी जाएगी।\"",
            "फटी तहमत पर शिष्या को दिया उत्तर व खुदा से क्या माँगते थे?"
          ],
          "cells_en": [
            "Torn Lungi & True Sur",
            "Even after Bharat Ratna, wore simple torn lungi — prayed to God for pure Sur rather than fine clothes.",
            "What did Bismillah Khan pray for in Namaz? -> True Sur."
          ]
        }
      ]
    },
    "concept_md_hi": "### काशी — संस्कृति की पाठशाला और अखंड भारतीयता\n- **काशी का गौरव:** यतीन्द्र मिश्र लिखते हैं कि **काशी संस्कृति की पाठशाला** है — यहाँ शास्त्रों में आनंदकानन, कलाधर हनुमान व नृत्य-विश्वनाथ हैं, तो बिस्मिल्ला खाँ जैसे साधक भी। यहाँ मरण भी मंगल माना गया है।\n- **पाकिस्तान/अमेरिका के प्रस्ताव को अस्वीकार:** जब एक शिष्या ने अमेरिका में बसकर वहीं शहनाई संस्थान खोलने का प्रस्ताव दिया, तो बिस्मिल्ला खाँ बोले — *\"क्या वहाँ मेरी गंगा मैया और बालाजी का मंदिर ले जा सकोगी? जन्नत क्या है, यही काशी है!\"*\n- **परिवार एवं संगीत-वंश:** पिता **पैगंबर बख्श खाँ**, माता **मिट्ठन**, बड़े भाई **शम्सुद्दीन**, नाना **उस्ताद रसूल बख्श खाँ**, मामा **सादिक हुसैन** और **अली बख्श \"विलायती\"** (काशी विश्वनाथ के पास बालाजी मंदिर में शहनाई वादक)।",
    "concept_md_en": "### Kashi — The Living School of Culture\n- **School of Culture:** Kashi unites classical tradition, Ganga, Balaji Temple, and Bismillah Khan’s Shehnai into indivisible cultural harmony.\n- **Love for Homeland:** Refusing an offer to settle in America, he asked whether his Ganga and Balaji Temple could ever be moved abroad — calling Kashi his paradise.",
    "exam_tip_hi": "बोर्ड में सबसे अधिक पूछा जाने वाला वाक्य: **\"बिस्मिल्ला खाँ पाँचों वक्त की नमाज़ के बाद खुदा से क्या माँगते थे?\"** — सटीक उत्तर: **सच्चा सुर** (फटा सुर न बख्शें)!",
    "exam_tip_en": "Golden OMR & 2M answer: After every prayer, Bismillah Khan asked God for one gift — **a true, flawless musical note (*Sacha Sur*)**.",
    "glossary_terms": [
      {
        "term_hi": "सुषिर वाद्य (शाहनय)",
        "term_en": "Wind Instrument (King of Wind Instruments)",
        "pronunciation_hi": "सु-षिर वा-द्य · शाह-नय",
        "definition_hi": "फूँककर बजाए जाने वाले छेदयुक्त वाद्य (बाँसुरी, शहनाई); इनमें सर्वश्रेष्ठ होने से शहनाई \"शाहनय\" कहलाती है।",
        "definition_en": "Perforated wind instruments played by blowing; Shehnai is honoured as \"Shahnai\" (king among them)."
      },
      {
        "term_hi": "नरकट",
        "term_en": "Narkat Reed Grass",
        "pronunciation_hi": "न-र-कट",
        "definition_hi": "डुमराँव में सोन नदी के किनारे उगने वाली विशेष घास जिससे शहनाई की रीड बनाई जाती है।",
        "definition_en": "Special river-bank reed from Dumraon used to craft the Shehnai’s vibrating reed."
      }
    ],
    "quick_check": {
      "q_hi": "बिस्मिल्ला खाँ को किस अभिनेत्री की फिल्में बेहद पसंद थीं और वे कितने पैसे का टिकट खरीदते थे?",
      "q_en": "Which actress’s films did young Bismillah Khan love, and how much did the ticket cost?",
      "answer_hi": "अभिनेत्री **सुलोचना** की फिल्में | टिकट: **छह पैसे** (मामा, मौसी और नाना से दो-दो पैसे लेकर)।",
      "answer_en": "Actress **Sulochana** | Ticket: **6 paise** (collecting 2 paise each from uncle, aunt, and grandfather)."
    }
  },
  {
    "id": "hin7-sec3",
    "order": 3,
    "heading_hi": "3. शिक्षा और संस्कृति: महात्मा गांधी की अहिंसक शिक्षा, दस्तकारी और हृदय की शिक्षा",
    "heading_en": "3. Education & Culture: Mahatma Gandhi’s Non-Violent Pedagogy, Crafts & Education of the Heart",
    "analogy_hi": "यदि कोई छात्र परीक्षा में केवल किताबी अक्षर रट ले पर उसमें न ईमानदारी हो, न हाथ का हुनर हो और न ही अपने समाज के प्रति प्रेम — तो क्या वह सच्चा शिक्षित है? **महात्मा गांधी** स्पष्ट कहते हैं: **साक्षरता केवल एक साधन है**, जबकि सच्ची शिक्षा **चरित्र-निर्माण, दस्तकारी (हुनर) और हृदय की अहिंसक शक्ति** को जगाती है।",
    "analogy_en": "Merely memorizing letters without character, practical skill, or empathy is not true education. **Mahatma Gandhi** insists **literacy is only a means**, whereas real education awakens **character, craft skills, and the heart**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "महात्मा गांधी का संपूर्ण शिक्षा-दर्शन (शिक्षा और संस्कृति)",
      "title_en": "Mahatma Gandhi’s Holistic Educational Philosophy",
      "direction": "TB",
      "steps": [
        {
          "id": "g1",
          "label_hi": "1. बढ़िया शिक्षा = अहिंसक प्रतिरोध व चरित्र",
          "label_en": "1. Best Education = Non-Violent Resistance",
          "detail_hi": "गांधीजी के अनुसार सच्ची शिक्षा का मूल ध्येय चरित्र-निर्माण (साहस, बल, सदाचार, अहिंसा) है",
          "detail_en": "True aim of education is building courage, integrity, and non-violent moral strength",
          "accent": "indigo"
        },
        {
          "id": "g2",
          "label_hi": "2. साक्षरता केवल साधन है, अंत या आरंभ नहीं",
          "label_en": "2. Literacy Is a Means, Not the Goal",
          "detail_hi": "अक्षर-ज्ञान से पहले व साथ-साथ उपयोगी दस्तकारी (बुनना, कातना, बढ़ईगीरी) की व्यावहारिक तालीम आवश्यक",
          "detail_en": "Productive handicrafts (spinning, weaving, carpentry) must accompany learning from day one",
          "accent": "amber"
        },
        {
          "id": "g3",
          "label_hi": "3. आध्यात्मिक शिक्षा = हृदय की शिक्षा",
          "label_en": "3. Spiritual Education = Education of Heart",
          "detail_hi": "मस्तिष्क (बुद्धि), हाथ (श्रम) और हृदय (आत्मा) — तीनों का संतुलित विकास ही पूर्ण शिक्षा है",
          "detail_en": "Balanced growth of Head (intellect), Hand (craft), and Heart (spirit/empathy)",
          "accent": "slate"
        },
        {
          "id": "g4",
          "label_hi": "4. मातृभाषा की जड़ें व विश्व-संस्कृति का स्वागत",
          "label_en": "4. Rooted in Mother Tongue, Open to World",
          "detail_hi": "अपनी संस्कृति व मातृभाषा को मजबूत रखकर ही हम विश्व की श्रेष्ठ भाषाओं व संस्कृतियों से सीख सकते हैं",
          "detail_en": "Firmly rooted in Indian culture and mother tongue, welcome the best winds of all cultures",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "g1",
          "to": "g2",
          "label_hi": "व्यावहारिक आधार",
          "label_en": "Practical base"
        },
        {
          "from": "g2",
          "to": "g3",
          "label_hi": "सर्वांगीण विकास",
          "label_en": "Holistic growth"
        },
        {
          "from": "g3",
          "to": "g4",
          "label_hi": "सांस्कृतिक उदारता",
          "label_en": "Cultural harmony"
        }
      ]
    },
    "concept_md_hi": "### महात्मा गांधी के शिक्षा-संस्कृति निबंध के 5 अमर सिद्धांत\n1. **गांधीजी के अनुसार बढ़िया शिक्षा क्या है?** गांधीजी **अहिंसक प्रतिरोध** (सत्याग्रह और नैतिक साहस) को सबसे उदात्त और बढ़िया शिक्षा मानते हैं। शिक्षा का वास्तविक ध्येय **चरित्र-निर्माण** है।\n2. **साक्षरता बनाम शिक्षा:** *\"साक्षरता शिक्षा का अंत नहीं है और न ही वह उसका प्रारंभ है; वह केवल एक साधन है जिससे पुरुष और स्त्री को शिक्षित किया जा सकता है।\"* बच्चे की शिक्षा किसी उपयोगी **दस्तकारी (हस्तशिल्प — जैसे कातना, बुनना, खेती, बढ़ईगीरी)** से शुरू होनी चाहिए ताकि वह स्वावलंबी बने और बुद्धि का वैज्ञानिक विकास हो।\n3. **आध्यात्मिक शिक्षा का आशय:** गांधीजी स्पष्ट कहते हैं कि **आध्यात्मिक शिक्षा से मेरा मतलब हृदय की शिक्षा है** — यह केवल पुस्तकों से नहीं बल्कि शिक्षक के स्वयं के पवित्र चरित्र से मिलती है।\n4. **अंग्रेज़ी व अन्य भाषाओं पर संतुलित दृष्टि:** गांधीजी किसी विदेशी भाषा या संस्कृति से घृणा नहीं करते, पर अपनी **मातृभाषा** की उपेक्षा कर अंग्रेज़ी की गुलामी को आत्मघाती मानते हैं। वे चाहते हैं कि भारत की भाषाओं में विश्व के श्रेष्ठ ग्रंथों (जैसे **टॉलस्टॉय** आदि) का सुंदर अनुवाद हो।\n5. **अमर सांस्कृतिक कथन (हर साल बोर्ड में संभावित):** *\"मैं चाहता हूँ कि सब देशों की संस्कृतियों की हवा मेरे घर के चारों ओर अधिक से अधिक स्वतंत्रता के साथ बहती रहे, मगर मैं किसी के झोंके में अपने पाँव नहीं उखाड़ने दूँगा।\"*",
    "concept_md_en": "### Five Timeless Principles of Gandhi’s \"Shiksha aur Sanskriti\"\n1. **Highest Education:** Non-violent resistance and **character building**.\n2. **Literacy vs. Education:** Literacy is neither the end nor the beginning — only a tool; education should begin with productive **handicrafts (*Dastkari*)**.\n3. **Spiritual Education:** Means **education of the heart**, imparted through a teacher’s living example.\n4. **Mother Tongue First:** Respect world languages and authors (such as **Tolstoy**), yet never abandon one’s own mother tongue.\n5. **Cultural Openness with Roots:** Welcome the winds of all cultures freely around our house, while refusing to be blown off our own cultural feet.",
    "exam_tip_hi": "BSEB OMR के 3 पक्के सवाल: (1) गांधीजी के अनुसार **शिक्षा का वास्तविक ध्येय** = **चरित्र-निर्माण**; (2) **आध्यात्मिक शिक्षा** से आशय = **हृदय की शिक्षा**; (3) गांधीजी **बढ़िया शिक्षा** किसे कहते हैं = **अहिंसक प्रतिरोध**!",
    "exam_tip_en": "Three guaranteed OMR answers: True goal = **Character building**; Spiritual education = **Education of the heart**; Best education = **Non-violent resistance**.",
    "glossary_terms": [
      {
        "term_hi": "दस्तकारी (तालीम)",
        "term_en": "Handicraft / Vocational Skill",
        "pronunciation_hi": "दस्-त-का-री",
        "definition_hi": "हाथ से किया जाने वाला उपयोगी कला-कौशल (कातना, बुनना, बढ़ईगीरी आदि) जो विद्यार्थी को स्वावलंबी बनाता है।",
        "definition_en": "Productive manual craft (spinning, weaving, carpentry) building self-reliance and intellect."
      },
      {
        "term_hi": "अहिंसक प्रतिरोध",
        "term_en": "Non-Violent Resistance",
        "pronunciation_hi": "अ-हिं-सक प्र-ति-रोध",
        "definition_hi": "बिना हिंसा व द्वेष के सत्य और नैतिक साहस के बल पर अन्याय का दृढ़तापूर्वक विरोध करना।",
        "definition_en": "Firm moral resistance to injustice through truth and courage without violence."
      }
    ],
    "quick_check": {
      "q_hi": "महात्मा गांधी के अनुसार \"आध्यात्मिक शिक्षा\" का क्या अर्थ है और शिक्षा का मूल ध्येय क्या होना चाहिए?",
      "q_en": "What does \"spiritual education\" mean to Mahatma Gandhi, and what should be education’s core aim?",
      "answer_hi": "आध्यात्मिक शिक्षा = **हृदय की शिक्षा** | शिक्षा का मूल ध्येय = **चरित्र-निर्माण**।",
      "answer_en": "Spiritual education = **Education of the heart** | Core aim = **Character building**."
    }
  },
  {
    "id": "hin7-sec4",
    "order": 4,
    "heading_hi": "4. भारतीय संस्कृति का समरस स्वरूप: काशी की गंगा-जमुनी परंपरा एवं गांधी का खुला झरोखा",
    "heading_en": "4. Harmonious Indian Culture: Kashi’s Ganga-Jamuni Ethos & Gandhi’s Open Windows",
    "analogy_hi": "एक ओर बिहार के **बिस्मिल्ला खाँ** हैं जो मस्जिद की नमाज़ और बालाजी मंदिर की शहनाई में एक ही ईश्वर का सुर सुनते हैं; दूसरी ओर **महात्मा गांधी** हैं जो घर के सभी झरोखे विश्व-संस्कृति के लिए खुले रखते हुए भी अपनी भारतीय जड़ों को अटूट रखते हैं। दोनों मिलकर सच्चे भारत की तस्वीर पूरी करते हैं।",
    "analogy_en": "Bihar’s **Bismillah Khan** hears one divine harmony across mosque prayers and Balaji’s temple threshold, while **Mahatma Gandhi** keeps all cultural windows open without uprooting Indian values.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारतीय संस्कृति के दो पावन स्तंभ — काशी की समरसता एवं गांधी का शिक्षा-दर्शन",
      "title_en": "Two Pillars of Indian Culture — Kashi’s Harmony & Gandhi’s Vision",
      "caption_hi": "नौबतखाने में इबादत (सुर की एकता) + शिक्षा और संस्कृति (जड़ें व उदारता)",
      "caption_en": "Unity in Music (Bismillah Khan) + Rooted Openness (Mahatma Gandhi)",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 16,
          "y": 16,
          "width": 608,
          "height": 238,
          "rx": 14,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 34,
          "y": 42,
          "width": 224,
          "height": 186,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#D97706",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 146,
          "y": 72,
          "text_hi": "नौबतखाने में इबादत",
          "text_en": "Naubatkhane Mein Ibadat",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 146,
          "y": 104,
          "text_hi": "डुमराँव की नरकट व शहनाई",
          "text_en": "Dumraon reed & Shehnai",
          "fill": "#78350F",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 132,
          "text_hi": "बालाजी मंदिर + पाँच वक्त नमाज़",
          "text_en": "Balaji Temple + daily prayer",
          "fill": "#78350F",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 160,
          "text_hi": "काशी = संस्कृति की पाठशाला",
          "text_en": "Kashi = School of Culture",
          "fill": "#78350F",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 146,
          "y": 196,
          "text_hi": "दुआ: सच्चा सुर बख्श दे",
          "text_en": "Prayer: Grant pure Sur",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 320,
          "cy": 135,
          "r": 44,
          "fill": "#1E3A8A",
          "stroke": "#0F172A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 131,
          "text_hi": "भारतीय",
          "text_en": "Indian",
          "fill": "#FFFFFF",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 149,
          "text_hi": "संस्कृति",
          "text_en": "Culture",
          "fill": "#DBEAFE",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 382,
          "y": 42,
          "width": 224,
          "height": 186,
          "rx": 10,
          "fill": "#ECFDF5",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 494,
          "y": 72,
          "text_hi": "शिक्षा और संस्कृति",
          "text_en": "Shiksha aur Sanskriti",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 494,
          "y": 104,
          "text_hi": "अहिंसक प्रतिरोध व चरित्र",
          "text_en": "Ahimsa & character building",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 132,
          "text_hi": "दस्तकारी + मस्तिष्क + हृदय",
          "text_en": "Craft + Intellect + Heart",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 160,
          "text_hi": "मातृभाषा में शिक्षा की जड़ें",
          "text_en": "Rooted in mother tongue",
          "fill": "#064E3B",
          "fontSize": 12,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 494,
          "y": 196,
          "text_hi": "विश्व-संस्कृति की खुली हवा",
          "text_en": "Open to all world cultures",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### दोनों पाठों से भाषा की बात (व्याकरण बिंदु)\n- **संधि-विच्छेद:**\n  - **आध्यात्मिक** = अधि + आत्मिक (यण स्वर संधि)\n  - **सत्याग्रह** = सत्य + आग्रह (दीर्घ स्वर संधि)\n  - **स्वावलंबी** = स्व + अवलंबी (दीर्घ स्वर संधि)\n  - **संस्कृति** = सम् + कृति (व्यंजन संधि)\n- **समास पहचान:**\n  - **नौबतखाना** = नौबत (वाद्य) के लिए खाना/घर (तत्पुरुष समास)\n  - **राष्ट्रपिता** = राष्ट्र के पिता (तत्पुरुष समास)\n  - **चरित्र-निर्माण** = चरित्र का निर्माण (तत्पुरुष समास)\n  - **गंगा-जमुनी** = गंगा और यमुना का संगम (सामासिक संस्कृति प्रतीक)",
    "concept_md_en": "### Combined Grammar Highlights\n- **Sandhi:** *Adhyatmik* = *Adhi + Atmik* (Yan); *Satyagraha* = *Satya + Agraha* (Dirgha); *Sanskriti* = *Sam + Kriti* (Vyanjan).\n- **Samas:** *Rashtrapita* (Tatpurush), *Charitra-Nirman* (Tatpurush).",
    "exam_tip_hi": "ध्यान दें: **2 अक्टूबर** को किस दिवस के रूप में मनाया जाता है? — **अहिंसा दिवस**; और **टॉलस्टॉय** किस देश के महान साहित्यकार थे? — **रूस**!",
    "exam_tip_en": "Quick OMR locks: **2 October = International Day of Non-Violence**; **Tolstoy = Russian author** admired by Gandhi.",
    "glossary_terms": [
      {
        "term_hi": "संस्कृति की पाठशाला",
        "term_en": "School of Culture",
        "pronunciation_hi": "सं-स्कृ-ति की पा-ठ-शा-ला",
        "definition_hi": "काशी (बनारस) के लिए यतीन्द्र मिश्र द्वारा प्रयुक्त गौरवपूर्ण विशेषण।",
        "definition_en": "Reverent epithet used by Yatindra Mishra to describe Kashi (Varanasi)."
      },
      {
        "term_hi": "तहमत",
        "term_en": "Lungi / Traditional Wrap",
        "pronunciation_hi": "त-ह-मत",
        "definition_hi": "सादगीपूर्ण पारंपरिक लुंगी (बिस्मिल्ला खाँ भारत रत्न मिलने पर भी सादगी से फटी तहमत पहनते थे)।",
        "definition_en": "Simple traditional wrap reflecting Bismillah Khan’s lifelong humility."
      }
    ],
    "quick_check": {
      "q_hi": "महात्मा गांधी को सर्वप्रथम \"महात्मा\" की उपाधि किसने दी थी?",
      "q_en": "Who first honoured Gandhi with the title \"Mahatma\"?",
      "answer_hi": "कविगुरु **रवींद्रनाथ ठाकुर** ने।",
      "answer_en": "Poet Laureate **Rabindranath Tagore**."
    }
  },
  {
    "id": "hin7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (गोधूलि भाग-2) के संपूर्ण अभ्यास प्रश्नोत्तर एवं सप्रसंग व्याख्या",
    "heading_en": "5. Complete Godhuli Part-2 Textbook Exercise Solutions (Prose 11 & 12)",
    "analogy_hi": "पाठ 11 (*नौबतखाने में इबादत*) और पाठ 12 (*शिक्षा और संस्कृति*) के सभी पाठ्यपुस्तक अभ्यास प्रश्नों के परीक्षक-स्तरीय उत्तर तथा 5-अंकीय सप्रसंग व्याख्या नीचे प्रस्तुत हैं।",
    "analogy_en": "Complete textbook exercise answers and a 5-mark contextual explanation for both *Naubatkhane Mein Ibadat* and *Shiksha aur Sanskriti* follow below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पाठ 11 व 12 (गोधूलि-2) — संपूर्ण पाठ्यपुस्तक अभ्यास प्रश्नोत्तर सारणी",
      "title_en": "Prose 11 & 12 (Godhuli-2) — Complete Textbook Exercise Answer Bank",
      "caption_hi": "यतीन्द्र मिश्र एवं महात्मा गांधी के पाठों के सभी मुख्य प्रश्नोत्तर",
      "caption_en": "Exact board solutions covering every textbook exercise",
      "headers_hi": [
        "पाठ व क्र.",
        "पाठ्यपुस्तक प्रश्न (पाठ के साथ)",
        "सटीक मुख्य उत्तर-बिंदु"
      ],
      "headers_en": [
        "Lesson & No.",
        "Textbook Question",
        "Core Board Solution"
      ],
      "rows": [
        {
          "cells_hi": [
            "इबादत-प्र. 1",
            "डुमराँव की महत्ता किस कारण से है?",
            "पहला: यह भारत रत्न उस्ताद बिस्मिल्ला खाँ की जन्मभूमि है। दूसरा: यहाँ सोन नदी किनारे उगने वाली नरकट घास से शहनाई की रीड बनती है।"
          ],
          "cells_en": [
            "Ibadat-Q1",
            "Why is Dumraon historically significant?",
            "First, birthplace of Bharat Ratna Bismillah Khan; second, home to Narkat reeds along the Sone River used in Shehnai."
          ]
        },
        {
          "cells_hi": [
            "इबादत-प्र. 2",
            "सुषिर वाद्य किन्हें कहते हैं? शहनाई को \"शाहनय\" क्यों कहा जाता है?",
            "फूँककर बजाए जाने वाले छेदयुक्त वाद्य सुषिर वाद्य कहलाते हैं। अपनी मांगलिक मधुर ध्वनि के कारण शहनाई इनमें सर्वश्रेष्ठ (\"शाह\") मानी जाती है।"
          ],
          "cells_en": [
            "Ibadat-Q2",
            "What are Sushir Vadyas and why is Shehnai called Shahnai?",
            "Wind instruments played by blowing; Shehnai is honoured as king (\"Shah\") among them for its auspicious melody."
          ]
        },
        {
          "cells_hi": [
            "इबादत-प्र. 3",
            "मुहर्रम पर्व से बिस्मिल्ला खाँ के जुड़ाव का परिचय दें।",
            "मुहर्रम के दस दिनों में वे शहनाई नहीं बजाते थे; आठवीं तारीख को दालमंडी से फातमान तक 8 किमी पैदल चलते हुए भीगी आँखों से नोहा बजाते थे।"
          ],
          "cells_en": [
            "Ibadat-Q3",
            "Describe Bismillah Khan’s bond with Muharram.",
            "Observed 10 days of mourning; on the 8th day walked 8 km from Dalmandi to Fatman playing tearful Noha."
          ]
        },
        {
          "cells_hi": [
            "इबादत-प्र. 4",
            "बिस्मिल्ला खाँ जब काशी से बाहर प्रदर्शन करते थे तब क्या करते थे और काशी को जन्नत क्यों कहते थे?",
            "बाहर होने पर वे थोड़ी देर विश्वनाथ व बालाजी मंदिर की दिशा में मुँह कर शहनाई बजाते; काशी में गंगा, बालाजी व संस्कृति की समरसता थी।"
          ],
          "cells_en": [
            "Ibadat-Q4",
            "What did he do when performing outside Kashi?",
            "He briefly faced the direction of Kashi Vishwanath and Balaji Temple while playing; Kashi was paradise to him."
          ]
        },
        {
          "cells_hi": [
            "शिक्षा-प्र. 1",
            "गांधीजी बढ़िया शिक्षा किसे कहते हैं?",
            "गांधीजी अहिंसक प्रतिरोध और चरित्र-निर्माण (साहस, बल, सदाचार) सिखाने वाली व्यावहारिक शिक्षा को सबसे बढ़िया शिक्षा कहते हैं।"
          ],
          "cells_en": [
            "Edu-Q1",
            "What does Gandhi consider the finest education?",
            "Education that cultivates non-violent resistance, moral courage, and strong character."
          ]
        },
        {
          "cells_hi": [
            "शिक्षा-प्र. 2",
            "गांधीजी के अनुसार शिक्षा का ज़रूरी अंग क्या होना चाहिए?",
            "उपयोगी दस्तकारी (हस्तशिल्प) का ज्ञान, अहिंसक प्रतिरोध तथा मस्तिष्क, हाथ और हृदय का संतुलित विकास।"
          ],
          "cells_en": [
            "Edu-Q2",
            "What must be an essential component of education?",
            "Productive handicraft training alongside balanced growth of mind, hand, and heart."
          ]
        },
        {
          "cells_hi": [
            "शिक्षा-प्र. 3",
            "मस्तिष्क और आत्मा का उच्चतम विकास कैसे संभव है?",
            "जब बच्चा शिक्षा के प्रारंभ से ही किसी उपयोगी दस्तकारी को वैज्ञानिक कारण (\"क्यों और कैसे\") समझते हुए सीखता है।"
          ],
          "cells_en": [
            "Edu-Q3",
            "How are the highest powers of mind and soul developed?",
            "By learning productive crafts scientifically from the beginning, understanding the \"why and how\" of every process."
          ]
        },
        {
          "cells_hi": [
            "शिक्षा-प्र. 4",
            "गांधीजी की दृष्टि में दूसरी संस्कृति से पहले अपनी संस्कृति की गहरी समझ क्यों ज़रूरी है?",
            "ताकि हम विदेशी संस्कृति के झोंके में अपने पाँव न उखड़ने दें और अपनी जड़ों पर टिके रहकर ही विश्व की श्रेष्ठ बातों को अपना सकें।"
          ],
          "cells_en": [
            "Edu-Q4",
            "Why must one master one’s own culture before others?",
            "So foreign influences enrich rather than uproot our cultural identity and values."
          ]
        }
      ]
    },
    "concept_md_hi": "### सप्रसंग व्याख्या (5-अंकीय बोर्ड मॉडल)\n**अवतरण:** *\"मैं चाहता हूँ कि सब देशों की संस्कृतियों की हवा मेरे घर के चारों ओर अधिक से अधिक स्वतंत्रता के साथ बहती रहे, मगर मैं किसी के झोंके में अपने पाँव नहीं उखाड़ने दूँगा।\"*\n- **संदर्भ:** प्रस्तुत अमर पंक्तियाँ हमारी पाठ्यपुस्तक **गोधूलि भाग-2** के पाठ **शिक्षा और संस्कृति** से उद्धृत हैं। इसके लेखक राष्ट्रपिता **महात्मा गांधी** हैं।\n- **प्रसंग:** भारतीय संस्कृति और विदेशी संस्कृतियों के परस्पर संबंध पर विचार करते हुए गांधीजी सांस्कृतिक उदारता और आत्मगौरव का संतुलन स्पष्ट करते हैं।\n- **व्याख्या:** गांधीजी कहते हैं कि भारत को संकीर्ण या कूपमंडूक नहीं बनना चाहिए — हमें दुनिया के सभी देशों के श्रेष्ठ विचारों, विज्ञान और कलाओं का खुले मन से स्वागत करना चाहिए। किंतु इसका अर्थ यह कदापि नहीं कि हम अंधानुकरण कर अपनी मातृभाषा, भारतीय परंपरा और नैतिक जड़ों को खो बैठें। सच्ची संस्कृति वही है जो बाहर से उत्तम ग्रहण करे पर भीतर से अडिग रहे।\n- **विशेष:** सहज, प्रभावशाली और सार्वभौमिक मानवतावादी गद्य-शैली।",
    "concept_md_en": "### Contextual Explanation (5-Mark Model)\n**Excerpt:** *\"I want the cultures of all lands to blow about my house as freely as possible, but I refuse to be blown off my feet by any.\"*\n- **Reference:** From *Shiksha aur Sanskriti* (Godhuli Part-2) by Mahatma Gandhi.\n- **Explanation:** Gandhi champions cultural openness without blind imitation — welcoming universal knowledge while standing firm in Indian heritage and mother tongue.",
    "exam_tip_hi": "गांधीजी की यह पंक्ति बिहार बोर्ड की सबसे लोकप्रिय सप्रसंग व्याख्या है — इसे 4 चरणों (**संदर्भ, प्रसंग, व्याख्या, विशेष**) में लिखकर पूरे 5/5 अंक प्राप्त करें!",
    "exam_tip_en": "Gandhi’s \"open house / winds of all cultures\" quote is one of BSEB’s most frequent 5-mark explanations — always format in 4 clear steps.",
    "glossary_terms": [
      {
        "term_hi": "नोहा",
        "term_en": "Elegiac Mourning Melody",
        "pronunciation_hi": "नो-हा",
        "definition_hi": "मुहर्रम के अवसर पर इमाम हुसैन की शहादत की स्मृति में बजाया जाने वाला करुण शोक-गीत।",
        "definition_en": "Soulful lament played by Bismillah Khan during Muharram."
      },
      {
        "term_hi": "स्वावलंबन",
        "term_en": "Self-Reliance",
        "pronunciation_hi": "स्वा-व-लं-बन",
        "definition_hi": "अपने श्रम और कौशल के बल पर आत्मनिर्भर बनना (गांधीजी की बुनियादी शिक्षा का आधार)।",
        "definition_en": "Economic and moral self-sufficiency cultivated through Gandhian basic education."
      }
    ],
    "quick_check": {
      "q_hi": "बिस्मिल्ला खाँ काशी से बाहर प्रदर्शन करते समय किस दिशा की ओर मुँह करके थोड़ी देर शहनाई बजाते थे?",
      "q_en": "Toward which direction did Bismillah Khan briefly face while playing Shehnai outside Kashi?",
      "answer_hi": "**काशी विश्वनाथ और बालाजी मंदिर** की दिशा की ओर।",
      "answer_en": "Toward **Kashi Vishwanath and Balaji Temple**."
    }
  },
  {
    "id": "hin7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड विगत वर्षों के प्रश्न (BSEB PYQ 2018–2025 मास्टर बैंक)",
    "heading_en": "6. Bihar Board Past-Year Questions (BSEB PYQ 2018–2025 Master Bank)",
    "analogy_hi": "बिहार के गौरव **उस्ताद बिस्मिल्ला खाँ** और राष्ट्रपिता **महात्मा गांधी** से जुड़े ये दोनों पाठ हर वर्ष मैट्रिक हिंदी प्रश्नपत्र में सबसे अधिक अंक दिलाते हैं। 2018–2025 के सभी प्रमुख PYQs नीचे संकलित हैं।",
    "analogy_en": "Featuring Bihar legend **Ustad Bismillah Khan** and **Mahatma Gandhi**, these two chapters consistently yield top scores in BSEB exams. Master every 2018–2025 PYQ below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "BSEB विगत वर्ष प्रश्न बैंक (2018–2025) — पाठ 11 व 12",
      "title_en": "BSEB Past-Year Question Bank (2018–2025) — Prose 11 & 12",
      "caption_hi": "नौबतखाने में इबादत एवं शिक्षा और संस्कृति के सर्वाधिक पुनरावृत्त PYQs",
      "caption_en": "Most frequently repeated OMR & subjective PYQs from Prose 11 & 12",
      "headers_hi": [
        "वर्ष व प्रकार",
        "विगत बोर्ड प्रश्न (BSEB PYQ)",
        "सटीक बोर्ड उत्तर"
      ],
      "headers_en": [
        "Year & Type",
        "BSEB Past-Year Question",
        "Exact Board Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "2018, 2021, 2024 (OMR)",
            "बिस्मिल्ला खाँ का जन्म कहाँ हुआ था और उनके बचपन का नाम क्या था?",
            "डुमराँव (बक्सर, बिहार) में | बचपन का नाम: अमीरुद्दीन।"
          ],
          "cells_en": [
            "2018, 2021, 2024 (OMR)",
            "Where was Bismillah Khan born and what was his childhood name?",
            "Dumraon (Buxar, Bihar) | Childhood name: Amiruddin."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "सुषिर वाद्यों में \"शाह\" की उपाधि किसे मिली है और बिस्मिल्ला खाँ के बड़े भाई कौन थे?",
            "शहनाई (\"शाहनय\") को | बड़े भाई: शम्सुद्दीन।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "Which instrument is called king of wind instruments, and who was his elder brother?",
            "Shehnai (\"Shahnai\") | Elder brother: Shamsuddin."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023 (OMR)",
            "काशी किसकी पाठशाला है और रसूलनबाई कौन थीं?",
            "काशी: संस्कृति की पाठशाला | रसूलनबाई: प्रसिद्ध गायिका (ठुमरी-टप्पे)।"
          ],
          "cells_en": [
            "2020, 2023 (OMR)",
            "Kashi is the school of what, and who was Rasulanbai?",
            "School of Culture | Rasulanbai: renowned classical singer."
          ]
        },
        {
          "cells_hi": [
            "2018, 2020, 2024 (OMR)",
            "गांधीजी को \"महात्मा\" किसने कहा और 2 अक्टूबर को किस दिवस के रूप में मनाते हैं?",
            "रवींद्रनाथ ठाकुर ने | 2 अक्टूबर: अहिंसा दिवस।"
          ],
          "cells_en": [
            "2018, 2020, 2024 (OMR)",
            "Who called Gandhi \"Mahatma\" and what is 2 October celebrated as?",
            "Rabindranath Tagore | 2 October: Non-Violence Day."
          ]
        },
        {
          "cells_hi": [
            "2019, 2022, 2025 (OMR)",
            "गांधीजी के अनुसार \"आध्यात्मिक शिक्षा\" का अर्थ क्या है और \"हिंद स्वराज\" किनकी रचना है?",
            "आध्यात्मिक शिक्षा = हृदय की शिक्षा | हिंद स्वराज: महात्मा गांधी की।"
          ],
          "cells_en": [
            "2019, 2022, 2025 (OMR)",
            "What is spiritual education per Gandhi and who wrote Hind Swaraj?",
            "Education of the heart | Hind Swaraj: Mahatma Gandhi."
          ]
        },
        {
          "cells_hi": [
            "2019, 2021, 2024 (2M)",
            "डुमराँव की महत्ता किस कारण से है अथवा फटी तहमत पर बिस्मिल्ला खाँ ने क्या कहा?",
            "डुमराँव: जन्मभूमि + सोन की नरकट रीड | उत्तर: \"भारत रत्न शहनाई पर मिला है, लुंगिया पर नहीं; सच्चा सुर चाहिए।\""
          ],
          "cells_en": [
            "2019, 2021, 2024 (2M)",
            "Why is Dumraon important or what did he reply about his torn lungi?",
            "Dumraon: birthplace + Narkat reed | Reply: Bharat Ratna was for Shehnai, not clothes; prayed for pure Sur."
          ]
        },
        {
          "cells_hi": [
            "2020, 2023, 2025 (5M)",
            "गांधीजी के शिक्षा-दर्शन (शिक्षा और संस्कृति) का सार अथवा बिस्मिल्ला खाँ का चरित्र-चित्रण लिखें।",
            "अहिंसक प्रतिरोध, दस्तकारी, हृदय की शिक्षा व सांस्कृतिक जड़ें अथवा बिस्मिल्ला खाँ की सादगी, सुर-साधना व काशी-प्रेम।"
          ],
          "cells_en": [
            "2020, 2023, 2025 (5M)",
            "Summarize Gandhi’s educational philosophy or sketch Bismillah Khan’s character.",
            "Ahimsa, craft, heart education, rooted openness OR Bismillah Khan’s humility, Sur devotion, and love for Kashi."
          ]
        }
      ]
    },
    "concept_md_hi": "### BSEB उच्च-आवृत्ति 2-अंकीय PYQ मॉडल उत्तर\n1. **BSEB 2022, 2025 (2 अंक):** *गांधीजी के अनुसार साक्षरता और सच्ची शिक्षा में क्या अंतर है?*\n   - **मॉडल उत्तर:** महात्मा गांधी के अनुसार **साक्षरता** (अक्षर-ज्ञान) शिक्षा का न तो अंत है और न ही प्रारंभ — वह केवल एक साधन है। इसके विपरीत सच्ची शिक्षा वह है जो उपयोगी **दस्तकारी**, **चरित्र-निर्माण** तथा मस्तिष्क, हाथ और हृदय के सर्वांगीण विकास द्वारा मनुष्य को स्वावलंबी व अहिंसक बनाए।\n2. **BSEB 2021, 2024 (2 अंक):** *बिस्मिल्ला खाँ की शिष्या ने जब फटी तहमत पर टोका तो उन्होंने क्या उत्तर दिया?*\n   - **मॉडल उत्तर:** जब शिष्या ने कहा कि अब तो आपको भारत रत्न मिल चुका है, फटी तहमत न पहना करें — तो बिस्मिल्ला खाँ मुस्कुराकर बोले: *\"धत् पगली! ई भारत रत्न हमको शहनाई पे मिला है, लुंगिया पे नाहीं। मालिक से यही दुआ है कि फटा सुर न बख्शें, लुंगिया का क्या है, आज फटी है तो कल सी जाएगी।\"*",
    "concept_md_en": "### High-Frequency 2M PYQ Model Answers\n1. **BSEB 2022, 2025 (2M):** *How does Gandhi distinguish literacy from true education?*\n   - **Model Answer:** Literacy is merely a tool, neither the beginning nor end; true education integrates productive craft, character building, and balanced growth of head, hand, and heart.\n2. **BSEB 2021, 2024 (2M):** *How did Bismillah Khan respond when teased about his torn lungi?*\n   - **Model Answer:** He replied with humility that the Bharat Ratna honoured his Shehnai, not his attire — praying to God never to give him a torn note (*phata sur*), for torn clothes can always be stitched.",
    "exam_tip_hi": "अंतिम OMR चेक: **यतीन्द्र मिश्र का जन्म = 1977 (अयोध्या)**, **बिस्मिल्ला खाँ के पिता = पैगंबर बख्श खाँ**, **गांधीजी अफ्रीका से भारत लौटे = 1915 ई.** (1893 से 1914 तक दक्षिण अफ्रीका में रहे)!",
    "exam_tip_en": "Final OMR check: Yatindra Mishra (1977, Ayodhya), father Paigambar Baksh Khan, Gandhi in South Africa (1893–1914, returned 1915).",
    "glossary_terms": [
      {
        "term_hi": "पक्का महाल",
        "term_en": "Pakka Mahal (Historic Old Kashi)",
        "pronunciation_hi": "पक्-का म-हाल",
        "definition_hi": "काशी (बनारस) का प्राचीन पारंपरिक इलाका जहाँ बिस्मिल्ला खाँ का जीवन व संगीत रचा-बसा था।",
        "definition_en": "Historic old quarter of Varanasi intimately linked to Bismillah Khan’s life and music."
      },
      {
        "term_hi": "कूपमंडूकता",
        "term_en": "Narrow-Mindedness",
        "pronunciation_hi": "कू-प-मं-डू-क-ता",
        "definition_hi": "कुएँ के मेंढक जैसी संकीर्ण मानसिकता — गांधीजी संस्कृति में कूपमंडूकता के विरुद्ध थे।",
        "definition_en": "Insular narrow-mindedness that Gandhi opposed in cultural exchange."
      }
    ],
    "quick_check": {
      "q_hi": "महात्मा गांधी दक्षिण अफ्रीका में किस वर्ष से किस वर्ष तक रहे थे?",
      "q_en": "During which years did Mahatma Gandhi stay in South Africa?",
      "answer_hi": "**1893 ई. से 1914 ई.** तक (जनवरी 1915 में भारत लौटे)।",
      "answer_en": "From **1893 to 1914** (returning to India in January 1915)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "बिस्मिल्ला खाँ (बिहार)",
      "fact_hi": "बचपन का नाम: अमीरुद्दीन; जन्म: 21 मार्च 1916 (डुमराँव, बक्सर, बिहार); बड़े भाई: शम्सुद्दीन; भारत रत्न: 2001।",
      "fact_en": "Amiruddin (b. 21 Mar 1916, Dumraon, Bihar); elder brother Shamsuddin; Bharat Ratna 2001."
    },
    {
      "tag": "शहनाई व काशी",
      "fact_hi": "डुमराँव की सोन किनारे की नरकट से रीड; शहनाई = शाहनय; काशी = संस्कृति की पाठशाला; दुआ = सच्चा सुर।",
      "fact_en": "Dumraon Narkat reed; Shehnai = Shahnai; Kashi = School of Culture; Prayer = Pure Sur."
    },
    {
      "tag": "महात्मा गांधी तथ्य",
      "fact_hi": "जन्म: 2 अक्टूबर 1869 (अहिंसा दिवस); दक्षिण अफ्रीका: 1893–1914; \"महात्मा\" उपाधि: रवींद्रनाथ ठाकुर।",
      "fact_en": "Born 2 Oct 1869 (Non-Violence Day); South Africa 1893–1914; \"Mahatma\" by Tagore."
    },
    {
      "tag": "गांधी शिक्षा सूत्र",
      "fact_hi": "बढ़िया शिक्षा = अहिंसक प्रतिरोध; ध्येय = चरित्र-निर्माण; आध्यात्मिक शिक्षा = हृदय की शिक्षा; दस्तकारी तालीम।",
      "fact_en": "Best education = Ahimsa; Aim = Character; Spiritual = Education of heart; Crafts."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिस्मिल्ला खाँ का जन्म-स्थान काशी (वाराणसी) लिख देना।",
      "mistake_en": "Mistaking Kashi as Bismillah Khan’s birthplace.",
      "fix_hi": "याद रखें: कर्मभूमि **काशी** थी, पर जन्म-स्थान **डुमराँव (बक्सर, बिहार)** था!",
      "fix_en": "Kashi was his musical home, while his birthplace was **Dumraon (Buxar, Bihar)**!"
    },
    {
      "mistake_hi": "\"आध्यात्मिक शिक्षा\" का अर्थ केवल धार्मिक मंत्र-पाठ लिख देना।",
      "mistake_en": "Defining spiritual education narrowly as ritual chanting.",
      "fix_hi": "गांधीजी के सटीक शब्दों में: आध्यात्मिक शिक्षा से आशय **हृदय की शिक्षा** है।",
      "fix_en": "In Gandhi’s exact words: spiritual education means **education of the heart**."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "डुमराँव की महत्ता, शहनाई-शाहनय, मुहर्रम व सच्चे सुर की दुआ",
      "topic_en": "Dumraon’s Glory, Shahnai, Muharram & Prayer for Pure Sur",
      "years": [
        "2019",
        "2022",
        "2024"
      ],
      "expected_marks": 4
    },
    {
      "topic_hi": "गांधीजी का शिक्षा-दर्शन, दस्तकारी व विश्व-संस्कृति कथन",
      "topic_en": "Gandhian Education, Handicrafts & Cultural Openness",
      "years": [
        "2020",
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
  'bseb-10-mil-hi-ch7',
  3,
  'छात्र बिहार के डुमराँव में जन्मे भारत रत्न उस्ताद बिस्मिल्ला खाँ की सुर-साधना व गंगा-जमुनी संस्कृति को जानेंगे तथा महात्मा गांधी के शिक्षा-दर्शन (अहिंसक प्रतिरोध, दस्तकारी व हृदय की शिक्षा) को जीवन व बोर्ड परीक्षा में उतारेंगे।',
  'Students will honour Bihar-born Bharat Ratna Bismillah Khan’s musical devotion and master Mahatma Gandhi’s holistic philosophy of education and culture.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "नौबतखाने में इबादत — बिहार गौरव डुमराँव, शहनाई व काशी प्रसंग",
    "phase_en": "Naubatkhane Mein Ibadat — Dumraon Pride, Shehnai & Kashi",
    "teacher_action_hi": "डुमराँव (बक्सर) और सोन नदी की नरकट घास से पाठ जोड़ें। अमीरुद्दीन का बचपन, बालाजी मंदिर की ड्योढ़ी, रसूलनबाई, कुलसुम की कचौड़ी और सुलोचना सिनेमा के रोचक प्रसंग सुनाएँ।",
    "teacher_action_en": "Connect with Bihar’s Dumraon and Sone River Narkat reeds; narrate Amiruddin’s youth, Balaji Temple, Rasulanbai, Kulsum’s kachori, and Sulochana.",
    "student_check_hi": "पूछें: \"बिस्मिल्ला खाँ के बचपन का नाम क्या था?\" और \"शहनाई को शाहनय क्यों कहते हैं?\"",
    "student_check_en": "Ask: What was Bismillah Khan’s childhood name? Why is Shehnai called Shahnai?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "फटी तहमत प्रसंग + शिक्षा और संस्कृति (महात्मा गांधी) का गहन अध्ययन",
    "phase_en": "Torn Lungi Episode + Mahatma Gandhi’s Educational Essay",
    "teacher_action_hi": "फटी तहमत पर बिस्मिल्ला खाँ की विनम्रता और सच्चे सुर की दुआ समझाएँ। इसके बाद गांधीजी का शिक्षा-त्रिकोण (हाथ = दस्तकारी, मस्तिष्क = विज्ञान/बुद्धि, हृदय = आध्यात्मिक शिक्षा) ब्लैकबोर्ड पर बनाएँ।",
    "teacher_action_en": "Discuss Bismillah Khan’s prayer for pure Sur, then draw Gandhi’s Hand-Head-Heart educational triangle on the board.",
    "student_check_hi": "पूछें: \"गांधीजी के अनुसार आध्यात्मिक शिक्षा क्या है?\" और \"बढ़िया शिक्षा किसे कहते हैं?\"",
    "student_check_en": "Check students on spiritual education (heart) and finest education (non-violent resistance)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "गांधीजी के विश्व-संस्कृति कथन की 5M सप्रसंग व्याख्या व गद्य-खण्ड पुनरावृत्ति",
    "phase_en": "5M Explanation of Gandhi’s Quote & Prose Unit Mastery Check",
    "teacher_action_hi": "\"मैं चाहता हूँ कि सब देशों की संस्कृतियों की हवा...\" की 4-कदम सप्रसंग व्याख्या लिखवाएँ और दोनों पाठों के 10 संभावित OMR प्रश्नों की त्वरित जाँच कराएँ।",
    "teacher_action_en": "Guide 4-step explanation of Gandhi’s open-house quote and run a 10-question OMR drill.",
    "student_check_hi": "जाँचें कि हर छात्र डुमराँव की दो महत्ताएँ और गांधीजी के तीन शिक्षा-स्तंभ स्पष्ट लिख सके।",
    "student_check_en": "Verify every student’s notebook covers Dumraon’s twin significance and Gandhi’s 3 educational pillars."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मास्टर बॉक्स — पाठ 11 व 12 (बिस्मिल्ला खाँ + महात्मा गांधी)",
    "heading_en": "Blackboard Master Box — Prose 11 & 12",
    "points_hi": [
      "नौबतखाने में इबादत (व्यक्तिचित्र): यतीन्द्र मिश्र (1977, अयोध्या) | नायक: उस्ताद बिस्मिल्ला खाँ (अमीरुद्दीन, जन्म 1916, डुमराँव, बिहार)",
      "प्रमुख तथ्य: सोन नदी नरकट रीड | शहनाई = शाहनय | काशी = संस्कृति की पाठशाला | दुआ = सच्चा सुर | भारत रत्न (2001) | कुलसुम कचौड़ी, सुलोचना",
      "शिक्षा और संस्कृति (शिक्षाशास्त्र): महात्मा गांधी (2 अक्टूबर 1869 = अहिंसा दिवस) | रचनाएँ: हिंद स्वराज, यंग इंडिया, हरिजन",
      "गांधी सूत्र: बढ़िया शिक्षा = अहिंसक प्रतिरोध | ध्येय = चरित्र-निर्माण | आध्यात्मिक शिक्षा = हृदय की शिक्षा | दस्तकारी + स्वदेशी जड़ें"
    ],
    "points_en": [
      "Naubatkhane Mein Ibadat (Sketch): Yatindra Mishra (1977) | Ustad Bismillah Khan (Amiruddin, Dumraon, Bihar)",
      "Facts: Narkat reed | Shahnai | Kashi = School of Culture | Pure Sur | Bharat Ratna (2001)",
      "Shiksha aur Sanskriti (Essay): Mahatma Gandhi (2 Oct 1869 = Non-Violence Day) | Hind Swaraj, Young India",
      "Formula: Ahimsa + Character + Education of Heart + Productive Craft + Rooted Openness"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "हस्तशिल्प व संस्कृति संगम — 5-मिनट कक्षा संवाद",
    "title_en": "Craft & Culture Harmony — 5-Min Classroom Circle",
    "materials_hi": "चॉक और ब्लैकबोर्ड",
    "materials_en": "Chalk and blackboard",
    "steps_hi": "छात्र बिहार के स्थानीय शिल्पों (जैसे मधुबनी पेंटिंग, सिक्की कला, मिट्टी के बर्तन, कताई-बुनाई) और संगीत परंपराओं के नाम बताएँ और चर्चा करें कि वे गांधीजी की \"दस्तकारी शिक्षा\" व बिस्मिल्ला खाँ की विरासत से कैसे जुड़ते हैं।",
    "steps_en": "Students name Bihar crafts (Madhubani, Sikki, pottery) and folk music traditions, linking them to Gandhian craft education and Bismillah Khan’s legacy."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "उस्ताद बिस्मिल्ला खाँ (डुमराँव से भारत रत्न तक) और महात्मा गांधी के 6-6 मुख्य तथ्य कॉपी में लिखें।",
    "task_en": "Write 6 key facts each on Ustad Bismillah Khan and Mahatma Gandhi."
  },
  {
    "level": "BOARD",
    "task_hi": "दोनों पाठों से 4 लघु उत्तरीय प्रश्न (डुमराँव की महत्ता, सुषिर वाद्य, बढ़िया शिक्षा, आध्यात्मिक शिक्षा) हल करें।",
    "task_en": "Solve 4 short-answer board questions covering both chapters."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "गांधीजी के \"सब देशों की संस्कृतियों की हवा...\" कथन की 4-कदम सप्रसंग व्याख्या लिखें।",
    "task_en": "Write a 4-step contextual explanation of Gandhi’s cultural openness quote."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि गांधीजी अंग्रेज़ी या विदेशी संस्कृति के पूरी तरह विरोधी थे।",
    "misconception_en": "Students think Gandhi hated foreign languages and cultures.",
    "correction_hi": "स्पष्ट करें कि गांधीजी विश्व की हर श्रेष्ठ संस्कृति का स्वागत करते थे; वे केवल अपनी मातृभाषा व भारतीय जड़ों को भूलकर अंधानुकरण करने के विरुद्ध थे।",
    "correction_en": "Clarify that Gandhi welcomed global wisdom while opposing blind imitation that uproots Indian languages and values."
  },
  {
    "misconception_hi": "छात्र बिस्मिल्ला खाँ के बड़े भाई शम्सुद्दीन और उनके मामा सादिक हुसैन/अली बख्श को आपस में मिला देते हैं।",
    "misconception_en": "Students mix up brother Shamsuddin with maternal uncles Sadiq Hussain and Ali Baksh.",
    "correction_hi": "स्पष्ट क्रम याद कराएँ: **बड़े भाई = शम्सुद्दीन**; **मामा (शहनाई गुरु) = सादिक हुसैन व अली बख्श \"विलायती\"**।",
    "correction_en": "Clarify: **Shamsuddin = elder brother**; **Sadiq Hussain & Ali Baksh = maternal uncles and mentors**."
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
    '10000016-0007-4000-8000-000000000001', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'बिस्मिल्ला खाँ फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2024',
    'उस्ताद बिस्मिल्ला खाँ के बचपन का नाम, जन्म-स्थान, नरकट, शहनाई और सच्चे सुर की दुआ याद करें।',
    'Recall Bismillah Khan’s childhood name, birthplace, reed, Shahnai, and prayer.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "नौबतखाने में इबादत — लेखक, बिस्मिल्ला खाँ का बचपन का नाम, जन्मस्थान, नरकट नदी और नमाज़ में क्या माँगते थे?",
  "front_en": "Author, childhood name, birthplace, river of Narkat reed, and what he prayed for.",
  "back_hi": "लेखक: यतीन्द्र मिश्र (व्यक्तिचित्र) · बचपन का नाम: अमीरुद्दीन · जन्म: डुमराँव (बक्सर, बिहार) · नरकट: सोन नदी किनारे · दुआ: \"सच्चा सुर बख्श दे\"।",
  "back_en": "Yatindra Mishra (Biographical Sketch) · Amiruddin · Dumraon (Buxar, Bihar) · Sone River Narkat · Prayer: Pure Sur.",
  "pronunciation_hi": "य-तीं-द्र मि-श्र · अ-मी-रु-द्दीन · डु-म-राँव · शाह-नय",
  "mnemonic_hi": "ट्रिक: डुमराँव (बिहार) + सोन नरकट + अमीरुद्दीन + काशी संस्कृति की पाठशाला + सच्चा सुर!",
  "mnemonic_en": "Tip: Dumraon (Bihar) + Sone reed + Amiruddin + Kashi + Pure Sur!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000002', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'गांधी शिक्षा-दर्शन फ़्लैशकार्ड', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB 2025',
    'महात्मा गांधी के शिक्षा-दर्शन के चारों प्रमुख सूत्र व रचनाएँ याद करें।',
    'Recall Mahatma Gandhi’s four core educational principles and publications.',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "शिक्षा और संस्कृति — बढ़िया शिक्षा, शिक्षा का ध्येय, आध्यात्मिक शिक्षा का अर्थ, अहिंसा दिवस व 2 पत्रिकाएँ बताएँ।",
  "front_en": "Best education, true aim, spiritual education meaning, Non-Violence Day, and 2 journals.",
  "back_hi": "बढ़िया शिक्षा: अहिंसक प्रतिरोध · ध्येय: चरित्र-निर्माण · आध्यात्मिक शिक्षा: हृदय की शिक्षा · 2 अक्टूबर: अहिंसा दिवस · पत्रिकाएँ: यंग इंडिया, हरिजन (पुस्तक: हिंद स्वराज)।",
  "back_en": "Best: Non-violent resistance · Aim: Character · Spiritual: Heart education · 2 Oct: Non-Violence Day · Young India, Harijan.",
  "pronunciation_hi": "अ-हिं-सक प्र-ति-रोध · च-रि-त्र नि-र्माण · दस्-त-का-री",
  "mnemonic_hi": "ट्रिक: अहिंसक प्रतिरोध + चरित्र + हृदय की शिक्षा + दस्तकारी + 2 अक्टूबर अहिंसा दिवस!",
  "mnemonic_en": "Tip: Ahimsa + Character + Heart + Crafts + 2 Oct Non-Violence Day!"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000003', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'संस्कृति व शिक्षा मिलान', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB 2024',
    'स्तंभ A को स्तंभ B के सटीक तथ्य से मिलाएँ:',
    'Match Column A with its exact counterpart in Column B:',
    NULL, NULL,
    'नौबतखाने में इबादत और शिक्षा और संस्कृति — दोनों पाठों के महत्वपूर्ण जोड़े पहचानें।', 'Pair exact facts from both Prose 11 and 12.',
    'डुमराँव = बिस्मिल्ला खाँ की जन्मभूमि व नरकट, शहनाई = शाहनय, आध्यात्मिक शिक्षा = हृदय की शिक्षा, रवींद्रनाथ ठाकुर = महात्मा उपाधि।', 'Each pair accurately reflects Godhuli Part-2 Prose 11 and 12.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "सही जोड़े मिलाएँ",
  "instruction_en": "Match each entry accurately",
  "pairs": [
    {
      "id": "h7-m1",
      "left_hi": "डुमराँव (बक्सर, बिहार)",
      "left_en": "Dumraon (Buxar, Bihar)",
      "right_hi": "बिस्मिल्ला खाँ की जन्मभूमि व नरकट घास",
      "right_en": "Bismillah Khan’s birthplace & Narkat reed"
    },
    {
      "id": "h7-m2",
      "left_hi": "शहनाई (शाहनय)",
      "left_en": "Shehnai (Shahnai)",
      "right_hi": "सुषिर वाद्यों में \"शाह\" की उपाधि",
      "right_en": "Honoured as king among wind instruments"
    },
    {
      "id": "h7-m3",
      "left_hi": "आध्यात्मिक शिक्षा",
      "left_en": "Spiritual Education",
      "right_hi": "गांधीजी के अनुसार हृदय की शिक्षा",
      "right_en": "Education of the heart per Gandhi"
    },
    {
      "id": "h7-m4",
      "left_hi": "रवींद्रनाथ ठाकुर",
      "left_en": "Rabindranath Tagore",
      "right_hi": "गांधीजी को \"महात्मा\" की उपाधि दी",
      "right_en": "Conferred the title \"Mahatma\" on Gandhi"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000004', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'वाक्य संरचना 1', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB 2023',
    'काशी और बिस्मिल्ला खाँ से जुड़ा प्रमुख वाक्य सही क्रम में सजाएँ:',
    'Arrange the statement about Kashi and Bismillah Khan’s prayer:',
    NULL, NULL,
    '"बिस्मिल्ला खाँ" से प्रारंभ कर "माँगते थे" पर समाप्त करें।', 'Start with "बिस्मिल्ला खाँ" and end with "माँगते थे".',
    'सही वाक्य: "बिस्मिल्ला खाँ नमाज़ में खुदा से सच्चा सुर माँगते थे"।', 'Correct sentence: "बिस्मिल्ला खाँ नमाज़ में खुदा से सच्चा सुर माँगते थे".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "बिस्मिल्ला खाँ की प्रार्थना वाला सटीक वाक्य बनाएँ",
  "prompt_en": "Build the sentence on Bismillah Khan’s prayer",
  "grammar_formula": "कर्ता (बिस्मिल्ला खाँ) + अधिकरण (नमाज़ में) + स्रोत (खुदा से) + कर्म (सच्चा सुर) + क्रिया",
  "tokens": [
    "बिस्मिल्ला",
    "खाँ",
    "नमाज़",
    "में",
    "खुदा",
    "से",
    "सच्चा",
    "सुर",
    "माँगते",
    "थे"
  ],
  "distractors": [
    "दौलत",
    "कपड़े"
  ],
  "correct_sentence": "बिस्मिल्ला खाँ नमाज़ में खुदा से सच्चा सुर माँगते थे",
  "pronunciation_hi": "बिस-मिल्-ला खाँ न-माज़ में खु-दा से सच्-चा सु-र माँ-ग-ते थे"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000005', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'वाक्य संरचना 2', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB 2024',
    'महात्मा गांधी के शिक्षा-दर्शन का केंद्रीय वाक्य सही क्रम में जोड़ें:',
    'Assemble Mahatma Gandhi’s core educational principle sentence:',
    NULL, NULL,
    '"महात्मा गांधी के अनुसार" से आरंभ कर "होना चाहिए" पर समाप्त करें।', 'Start with "महात्मा गांधी के अनुसार" and end with "होना चाहिए".',
    'सही क्रम: "महात्मा गांधी के अनुसार शिक्षा का मूल ध्येय चरित्र निर्माण होना चाहिए"।', 'Exact sentence: "महात्मा गांधी के अनुसार शिक्षा का मूल ध्येय चरित्र निर्माण होना चाहिए".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "गांधीजी के शिक्षा के ध्येय का सटीक वाक्य बनाएँ",
  "prompt_en": "Build Gandhi’s sentence on the true goal of education",
  "grammar_formula": "संदर्भ (महात्मा गांधी के अनुसार) + कर्ता (शिक्षा का मूल ध्येय) + पूरक (चरित्र निर्माण) + क्रिया",
  "tokens": [
    "महात्मा",
    "गांधी",
    "के",
    "अनुसार",
    "शिक्षा",
    "का",
    "मूल",
    "ध्येय",
    "चरित्र",
    "निर्माण",
    "होना",
    "चाहिए"
  ],
  "distractors": [
    "केवल",
    "धन"
  ],
  "correct_sentence": "महात्मा गांधी के अनुसार शिक्षा का मूल ध्येय चरित्र निर्माण होना चाहिए",
  "pronunciation_hi": "म-हात्-मा गाँ-धी के अ-नु-सार शि-क्षा का मूल ध्ये-य च-रि-त्र नि-र्माण हो-ना चा-हि-ए"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000006', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'बोर्ड उत्तर मूल्यांकन लैब', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB 2025',
    'BSEB 2-अंकीय प्रश्न "डुमराँव की महत्ता किस कारण से है?" के लिए पूरे 2/2 अंक दिलाने वाला उत्तर चुनें:',
    'Select the 2/2 marks BSEB answer for "Why is Dumraon significant?"',
    NULL, NULL,
    'बिस्मिल्ला खाँ की जन्मभूमि और सोन नदी किनारे की नरकट घास (शहनाई की रीड) — दोनों बिंदु खोजें।', 'Look for both Bismillah Khan’s birthplace and the Sone River Narkat reed used for Shehnai.',
    'डुमराँव दो कारणों से प्रसिद्ध है — पहला, यह भारत रत्न उस्ताद बिस्मिल्ला खाँ की जन्मभूमि है; दूसरा, यहाँ सोन नदी के किनारे उगने वाली नरकट घास से शहनाई की रीड बनती है।', 'Combining Dumraon’s twin claims — Bismillah Khan’s birthplace and the Narkat reed — secures full 2/2 marks.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "BSEB उत्तर जाँच: डुमराँव की महत्ता (2 अंक)",
  "scene_title_en": "BSEB Rubric Check: Significance of Dumraon (2 Marks)",
  "prompt_hi": "इनमें से कौन-सा उत्तर बिहार बोर्ड की मार्किंग स्कीम के अनुसार पूरे 2/2 अंक दिलाएगा?",
  "prompt_en": "Which answer meets the exact BSEB 2-mark rubric?",
  "scene_diagram": null,
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "डुमराँव केवल इसलिए प्रसिद्ध है क्योंकि वहाँ महात्मा गांधी ने \"हिंद स्वराज\" पुस्तक लिखी थी।",
      "label_en": "Dumraon is famous solely because Mahatma Gandhi wrote Hind Swaraj there."
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "डुमराँव दक्षिण फ्रांस में रोन नदी के किनारे बसा एक प्राचीन ईसाई मठ है।",
      "label_en": "Dumraon is an ancient Christian monastery on the Rhone River in France."
    },
    {
      "id": "c3",
      "icon": "MessageSquare",
      "label_hi": "डुमराँव (बिहार) प्रसिद्ध शहनाई वादक बिस्मिल्ला खाँ की जन्मभूमि है तथा यहाँ सोन नदी किनारे उगने वाली नरकट घास से शहनाई की रीड बनती है।",
      "label_en": "Dumraon (Bihar) is the birthplace of Ustad Bismillah Khan and grows the Narkat reed along the Sone River used for Shehnai reeds."
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "डुमराँव में काशी विश्वनाथ का मुख्य बालाजी मंदिर और पक्का महाल स्थित है।",
      "label_en": "Dumraon houses the Kashi Vishwanath Balaji Temple and Pakka Mahal."
    }
  ],
  "correct_choice_id": "c3"
}$json$::jsonb,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000007', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'बिस्मिल्ला खाँ जन्मस्थान', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'भारत रत्न उस्ताद बिस्मिल्ला खाँ का जन्म बिहार के किस स्थान पर हुआ था?',
    'At which place in Bihar was Bharat Ratna Ustad Bismillah Khan born?',
    $json$[{"key":"A","text_hi":"डुमराँव (बक्सर)","text_en":"Dumraon (Buxar)"},{"key":"B","text_hi":"पटना (बदरघाट)","text_en":"Patna (Badarghat)"},{"key":"C","text_hi":"सीतामढ़ी","text_en":"Sitamarhi"},{"key":"D","text_hi":"दरभंगा","text_en":"Darbhanga"}]$json$::jsonb, 'A',
    'यहाँ सोन नदी के किनारे शहनाई की रीड वाली नरकट घास उगती है।', 'Also renowned for Narkat reeds growing along the Sone River.',
    'उस्ताद बिस्मिल्ला खाँ का जन्म 21 मार्च 1916 को बिहार के डुमराँव (बक्सर) में हुआ था।', 'Ustad Bismillah Khan was born in Dumraon, Buxar, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000008', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'बिस्मिल्ला खाँ बचपन का नाम', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2025',
    'उस्ताद बिस्मिल्ला खाँ के बचपन का नाम क्या था?',
    'What was Ustad Bismillah Khan’s childhood name?',
    $json$[{"key":"A","text_hi":"शम्सुद्दीन","text_en":"Shamsuddin"},{"key":"B","text_hi":"सादिक हुसैन","text_en":"Sadiq Hussain"},{"key":"C","text_hi":"अमीरुद्दीन","text_en":"Amiruddin"},{"key":"D","text_hi":"अली बख्श","text_en":"Ali Baksh"}]$json$::jsonb, 'C',
    'शम्सुद्दीन उनके बड़े भाई थे; उनका अपना बचपन का नाम "अ" से शुरू होता है।', 'Shamsuddin was his elder brother; his own childhood name starts with "A".',
    'बिस्मिल्ला खाँ के बचपन का नाम अमीरुद्दीन था और उनके बड़े भाई का नाम शम्सुद्दीन था।', 'Bismillah Khan’s childhood name was Amiruddin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000009', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'सुषिर वाद्यों में शाह', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2023',
    'सुषिर वाद्यों (फूँककर बजाए जाने वाले वाद्यों) में "शाह" की उपाधि किसे प्राप्त है?',
    'Which wind instrument holds the title of "Shah" (king) among Sushir Vadyas?',
    $json$[{"key":"A","text_hi":"बाँसुरी को","text_en":"Flute"},{"key":"B","text_hi":"तबला को","text_en":"Tabla"},{"key":"C","text_hi":"सितार को","text_en":"Sitar"},{"key":"D","text_hi":"शहनाई को (शाहनय)","text_en":"Shehnai (Shahnai)"}]$json$::jsonb, 'D',
    'मांगलिक अवसरों पर बजने वाला वाद्य जिसके नाम में ही "शाह + नय" छिपा है।', 'Auspicious wind instrument whose very name combines "Shah" and "Nai".',
    'सुषिर वाद्यों में शहनाई को "शाहनय" (अर्थात् सुषिर वाद्यों में शाह) की उपाधि प्राप्त है।', 'Shehnai is hailed as "Shahnai", king of all wind instruments.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000010', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'काशी की पहचान', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2022',
    '"नौबतखाने में इबादत" पाठ के अनुसार "काशी" किसकी पाठशाला है?',
    'According to "Naubatkhane Mein Ibadat", Kashi is the school of what?',
    $json$[{"key":"A","text_hi":"व्यापार की","text_en":"Trade"},{"key":"B","text_hi":"संस्कृति की","text_en":"Culture"},{"key":"C","text_hi":"राजनीति की","text_en":"Politics"},{"key":"D","text_hi":"नृत्य की","text_en":"Dance"}]$json$::jsonb, 'B',
    'जहाँ बालाजी मंदिर, गंगा, विश्वनाथ और बिस्मिल्ला खाँ की शहनाई एक साथ बसते हैं।', 'Where temples, Ganga, and Shehnai coexist in living heritage.',
    'लेखक यतीन्द्र मिश्र ने काशी को "संस्कृति की पाठशाला" कहा है।', 'Yatindra Mishra celebrates Kashi as the "School of Culture".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000011', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'अहिंसा दिवस तिथि', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB 2024',
    'महात्मा गांधी की जयंती (2 अक्टूबर) को विश्व भर में किस दिवस के रूप में मनाया जाता है?',
    'Mahatma Gandhi’s birth anniversary (2 October) is celebrated worldwide as which day?',
    $json$[{"key":"A","text_hi":"शिक्षक दिवस","text_en":"Teachers’ Day"},{"key":"B","text_hi":"बाल दिवस","text_en":"Children’s Day"},{"key":"C","text_hi":"अहिंसा दिवस","text_en":"International Day of Non-Violence"},{"key":"D","text_hi":"मजदूर दिवस","text_en":"Labour Day"}]$json$::jsonb, 'C',
    'गांधीजी के सत्य और अहिंसा के सर्वोच्च सिद्धांत से जुड़ा दिवस।', 'Named after Gandhi’s supreme principle of Ahimsa.',
    '2 अक्टूबर को महात्मा गांधी के सम्मान में विश्व "अहिंसा दिवस" के रूप में मनाया जाता है।', '2 October is observed globally as International Day of Non-Violence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000012', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'आध्यात्मिक शिक्षा का अर्थ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2025',
    'महात्मा गांधी के अनुसार "आध्यात्मिक शिक्षा" से क्या आशय है?',
    'What does Mahatma Gandhi mean by "spiritual education" (Adhyatmik Shiksha)?',
    $json$[{"key":"A","text_hi":"हृदय की शिक्षा","text_en":"Education of the heart"},{"key":"B","text_hi":"केवल तकनीकी शिक्षा","text_en":"Only technical training"},{"key":"C","text_hi":"केवल व्यापारिक शिक्षा","text_en":"Only commercial training"},{"key":"D","text_hi":"केवल विदेशी भाषा सीखना","text_en":"Learning foreign languages only"}]$json$::jsonb, 'A',
    'बुद्धि और हाथ के अलावा मनुष्य के भावनात्मक व नैतिक केंद्र की शिक्षा।', 'Training the moral and compassionate center beyond intellect and hands.',
    'गांधीजी स्पष्ट लिखते हैं कि आध्यात्मिक शिक्षा से उनका मतलब "हृदय की शिक्षा" है।', 'Gandhi explicitly defines spiritual education as "education of the heart".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000013', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'गांधीजी की बढ़िया शिक्षा', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB 2023',
    '"शिक्षा और संस्कृति" पाठ के अनुसार महात्मा गांधी सबसे उदात्त और बढ़िया शिक्षा किसे कहते हैं?',
    'According to "Shiksha aur Sanskriti", what does Mahatma Gandhi call the noblest and finest education?',
    $json$[{"key":"A","text_hi":"हिंसक संघर्ष","text_en":"Violent struggle"},{"key":"B","text_hi":"अहिंसक प्रतिरोध","text_en":"Non-violent resistance"},{"key":"C","text_hi":"अंग्रेज़ी का रटंत ज्ञान","text_en":"Rote English memorization"},{"key":"D","text_hi":"केवल उपाधि संग्रह","text_en":"Collecting degrees alone"}]$json$::jsonb, 'B',
    'बिना क्रोध व हिंसा के अन्याय का दृढ़ नैतिक सामना करने की शक्ति।', 'Moral courage to resist injustice firmly without violence.',
    'महात्मा गांधी "अहिंसक प्रतिरोध" को सबसे उदात्त और बढ़िया शिक्षा कहते हैं।', 'Gandhi hails non-violent resistance as the noblest education.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000014', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'पसंदीदा अभिनेत्री व कचौड़ी', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB 2021',
    'युवा अमीरुद्दीन (बिस्मिल्ला खाँ) को किस फिल्म अभिनेत्री की फिल्में बेहद पसंद थीं जिनके लिए वे छह पैसे जुटाते थे?',
    'Which film actress’s movies did young Amiruddin eagerly collect six paise to watch?',
    $json$[{"key":"A","text_hi":"नरगिस","text_en":"Nargis"},{"key":"B","text_hi":"मधुबाला","text_en":"Madhubala"},{"key":"C","text_hi":"देविका रानी","text_en":"Devika Rani"},{"key":"D","text_hi":"सुलोचना","text_en":"Sulochana"}]$json$::jsonb, 'D',
    '1930 के दशक की सुप्रसिद्ध मूक व सवाक् फिल्मों की तारिका।', 'A beloved star of 1930s Indian cinema cited in the sketch.',
    'बिस्मिल्ला खाँ को अभिनेत्री सुलोचना की फिल्में बेहद पसंद थीं और कुलसुम हलवाईन की कचौड़ी प्रिय थी।', 'Young Bismillah Khan adored actress Sulochana’s films.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000015', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'Exam Pool: नमाज़ में दुआ', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2024',
    'उस्ताद बिस्मिल्ला खाँ पाँचों वक्त की नमाज़ के बाद सज़दे में झुककर खुदा से क्या माँगते थे?',
    'What did Ustad Bismillah Khan pray for after his five daily prayers?',
    $json$[{"key":"A","text_hi":"विदेश यात्रा का अवसर","text_en":"Foreign concert tours"},{"key":"B","text_hi":"सच्चा सुर (फटा सुर न बख्शें)","text_en":"A true, pure musical note (Sacha Sur)"},{"key":"C","text_hi":"बड़ा राजमहल","text_en":"A grand palace"},{"key":"D","text_hi":"सरकारी पद","text_en":"A government office"}]$json$::jsonb, 'B',
    'अस्सी बरस की साधना में भी उन्हें संगीत की शुद्धता ही सर्वोपरि थी।', 'Even after 80 years of mastery, purity of musical tone mattered above all.',
    'बिस्मिल्ला खाँ हर नमाज़ में खुदा से केवल "सच्चा सुर" बख्शने की दुआ माँगते थे।', 'He humbly asked God only for a true, flawless musical note.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000016', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'Exam Pool: यतीन्द्र मिश्र कृतियाँ', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2025',
    '"यदा-कदा", "ड्योढ़ी पर आलाप" और "यार जुलाहे" किनकी प्रमुख रचनाएँ हैं?',
    'Who authored "Yada-Kada", "Dyodhi Par Alaap", and "Yaar Julahe"?',
    $json$[{"key":"A","text_hi":"अशोक वाजपेयी","text_en":"Ashok Vajpeyi"},{"key":"B","text_hi":"विनोद कुमार शुक्ल","text_en":"Vinod Kumar Shukla"},{"key":"C","text_hi":"अमरकांत","text_en":"Amarkant"},{"key":"D","text_hi":"यतीन्द्र मिश्र","text_en":"Yatindra Mishra"}]$json$::jsonb, 'D',
    'अयोध्या में जन्मे कवि व संगीत-मर्मज्ञ जिन्होंने "नौबतखाने में इबादत" लिखा।', 'The Ayodhya-born author of Naubatkhane Mein Ibadat.',
    'ये सभी प्रसिद्ध कृतियाँ यतीन्द्र मिश्र द्वारा रचित व संपादित हैं।', 'Yada-Kada, Dyodhi Par Alaap, and Yaar Julahe are works of Yatindra Mishra.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000017', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'Exam Pool: महात्मा की उपाधि', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB 2023',
    'मोहनदास करमचंद गांधी को सर्वप्रथम "महात्मा" किसने कहा था?',
    'Who first addressed Mohandas Karamchand Gandhi as "Mahatma"?',
    $json$[{"key":"A","text_hi":"रवींद्रनाथ ठाकुर ने","text_en":"Rabindranath Tagore"},{"key":"B","text_hi":"गोपाल कृष्ण गोखले ने","text_en":"Gopal Krishna Gokhale"},{"key":"C","text_hi":"डॉ. राजेंद्र प्रसाद ने","text_en":"Dr. Rajendra Prasad"},{"key":"D","text_hi":"लियो टॉलस्टॉय ने","text_en":"Leo Tolstoy"}]$json$::jsonb, 'A',
    'गीतांजलि के रचयिता जिन्हें गांधीजी ने "गुरुदेव" कहकर सम्मानित किया।', 'Author of Gitanjali whom Gandhi revered as "Gurudev".',
    'कविगुरु रवींद्रनाथ ठाकुर ने गांधीजी को सर्वप्रथम "महात्मा" कहा था।', 'Rabindranath Tagore first honoured Gandhi with the title "Mahatma".',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000018', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'Exam Pool: दक्षिण अफ्रीका प्रवास', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB 2022',
    'महात्मा गांधी दक्षिण अफ्रीका में किस अवधि तक रहे जहाँ उन्होंने सत्याग्रह का पहला प्रयोग किया?',
    'During which period did Mahatma Gandhi stay in South Africa where he pioneered Satyagraha?',
    $json$[{"key":"A","text_hi":"1885 से 1905 ई.","text_en":"1885 to 1905"},{"key":"B","text_hi":"1900 से 1920 ई.","text_en":"1900 to 1920"},{"key":"C","text_hi":"1893 से 1914 ई.","text_en":"1893 to 1914"},{"key":"D","text_hi":"1915 से 1930 ई.","text_en":"1915 to 1930"}]$json$::jsonb, 'C',
    'जनवरी 1915 में वे स्वदेश (भारत) वापस लौटे थे।', 'He returned permanently to India in January 1915.',
    'महात्मा गांधी 1893 ई. से 1914 ई. तक दक्षिण अफ्रीका में रहे और 1915 में भारत लौटे।', 'Gandhi stayed in South Africa from 1893 to 1914.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000019', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'लघु उत्तरीय (2 अंक)', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB 2024',
    'बिस्मिल्ला खाँ का संगीत के प्रति सच्चा समर्पण और उनकी विनम्रता "फटी तहमत" प्रसंग से कैसे प्रकट होती है?',
    'How does the "torn lungi" episode reveal Bismillah Khan’s true devotion to music and humility?',
    NULL, NULL,
    'शिष्या की टिप्पणी और बिस्मिल्ला खाँ का उत्तर ("शहनाई पर भारत रत्न, सच्चे सुर की दुआ") स्पष्ट लिखें।', 'Cite the disciple’s remark and Bismillah Khan’s humble reply prioritizing pure Sur over fine clothes.',
    NULL, NULL,
    'यतीन्द्र मिश्र के व्यक्तिचित्र *नौबतखाने में इबादत* में **फटी तहमत** प्रसंग बिस्मिल्ला खाँ की महान विनम्रता का जीवंत उदाहरण है:
1. **शिष्या की टोका-टोकी:** भारत रत्न मिलने के बाद भी बिस्मिल्ला खाँ को फटी तहमत (लुंगी) पहने देख एक शिष्या ने कहा कि अब तो आप भारत रत्न हैं, अच्छे कपड़े पहना करें।
2. **खाँ साहब का विनम्र उत्तर:** उन्होंने मुस्कुराकर कहा कि भारत रत्न उन्हें **शहनाई (सुर)** पर मिला है, लुंगी पर नहीं। वे खुदा से यही दुआ करते हैं कि उन्हें कभी **फटा सुर** न मिले — लुंगी तो आज फटी है, कल सी जाएगी। यह उनके अद्भुत संगीत-समर्पण और सादगी का प्रमाण है।', 'In Yatindra Mishra’s *Naubatkhane Mein Ibadat*, the **torn lungi** episode shines with Ustad Bismillah Khan’s humility:
1. **The Disciple’s Remark:** Even after winning the Bharat Ratna, a disciple noticed him wearing a worn lungi and urged him to dress finely.
2. **His Soulful Reply:** He smiled and said the Bharat Ratna honoured his **Shehnai**, not his clothing — adding that he only prayed God never grant him a **torn musical note (*phata sur*)**, since torn fabric can always be stitched.',
    $json$[{"cue_hi":"भारत रत्न मिलने पर भी फटी तहमत — सादगी का प्रतीक","cue_en":"Wore simple torn lungi even after Bharat Ratna"},{"cue_hi":"उत्तर: सम्मान शहनाई पर मिला है; दुआ केवल \"सच्चा सुर\" के लिए","cue_en":"Honour was for Shehnai; prayed solely for pure Sur"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भारत रत्न व शिष्या द्वारा फटी तहमत पर टोकने के प्रसंग का उल्लेख","criterion_en":"Citing the Bharat Ratna context and disciple’s remark"},{"step_no":2,"marks":1,"criterion_hi":"शहनाई व सच्चे सुर को वस्त्रों से ऊपर रखने की विनम्रता का विश्लेषण","criterion_en":"Highlighting his devotion to pure Sur over outward attire"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000016-0007-4000-8000-000000000020', 'bseb-10-mil-hi', 'bseb-10-mil-hi-ch7', 'दीर्घ उत्तरीय (5 अंक)', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB 2025',
    'महात्मा गांधी के निबंध "शिक्षा और संस्कृति" के आधार पर उनके शिक्षा-दर्शन एवं सांस्कृतिक दृष्टिकोण का विस्तृत वर्णन कीजिए।',
    'Based on Mahatma Gandhi’s essay "Shiksha aur Sanskriti", elaborate on his educational philosophy and cultural outlook.',
    NULL, NULL,
    'चार स्पष्ट बिंदुओं में लिखें: अहिंसक प्रतिरोध व चरित्र-निर्माण, साक्षरता बनाम दस्तकारी शिक्षा, आध्यात्मिक (हृदय की) शिक्षा, तथा स्वदेशी जड़ों के साथ विश्व-संस्कृति का स्वागत।', 'Structure in 4 headings: Non-Violent Character, Literacy vs. Crafts, Education of the Heart, and Rooted Cultural Openness.',
    NULL, NULL,
    'राष्ट्रपिता **महात्मा गांधी** का निबंध *शिक्षा और संस्कृति* भारतीय समाज के लिए सर्वांगीण, स्वावलंबी और नैतिक शिक्षा की शाश्वत रूपरेखा प्रस्तुत करता है:
1. **अहिंसक प्रतिरोध एवं चरित्र-निर्माण:** गांधीजी के अनुसार सबसे उदात्त और बढ़िया शिक्षा **अहिंसक प्रतिरोध** है। शिक्षा का वास्तविक ध्येय केवल नौकरी पाना नहीं, बल्कि विद्यार्थी में साहस, सदाचार और **चरित्र-निर्माण** करना है।
2. **साक्षरता बनाम दस्तकारी (तालीम):** गांधीजी स्पष्ट कहते हैं कि **साक्षरता** शिक्षा का न तो अंत है और न ही प्रारंभ — वह केवल एक साधन है। बच्चे की शिक्षा किसी उपयोगी **दस्तकारी (कातना, बुनना, बढ़ईगीरी आदि)** से प्रारंभ होनी चाहिए ताकि वह स्वावलंबी बने और वैज्ञानिक तर्कशक्ति विकसित करे।
3. **आध्यात्मिक (हृदय की) शिक्षा:** गांधीजी के अनुसार **आध्यात्मिक शिक्षा का अर्थ हृदय की शिक्षा** है। जब विद्यार्थी के मस्तिष्क (बुद्धि), हाथ (श्रम) और हृदय (करुणा व नैतिकता) का संतुलित विकास होता है, तभी पूर्ण शिक्षा सार्थक होती है।
4. **स्वदेशी जड़ें और विश्व-संस्कृति का स्वागत:** गांधीजी अपनी **मातृभाषा** और भारतीय संस्कृति में दृढ़ रहकर विश्व की श्रेष्ठ भाषाओं व विचारों (जैसे टॉलस्टॉय आदि) से सीखने के पक्षधर हैं। उनका अमर संदेश है — *"सब देशों की संस्कृतियों की हवा मेरे घर के चारों ओर स्वतंत्रता से बहे, मगर मैं किसी के झोंके में अपने पाँव नहीं उखाड़ने दूँगा।"*', '**Mahatma Gandhi’s** essay *Shiksha aur Sanskriti* offers a holistic, self-reliant, and humane blueprint for education and culture:
1. **Non-Violent Resistance & Character:** Gandhi calls **non-violent resistance** the noblest education, placing moral courage and **character building** as its true goal.
2. **Literacy vs. Productive Crafts:** **Literacy** is neither the start nor end — merely a tool. Education must begin with useful **handicrafts (*Dastkari*)** taught scientifically so children grow self-reliant and intellectually agile.
3. **Education of the Heart:** **Spiritual education** means **education of the heart**, harmonizing Head (intellect), Hand (productive labour), and Heart (empathy and ethics).
4. **Rooted Cultural Openness:** Grounded firmly in **mother tongue** and Indian heritage, Gandhi welcomes the best insights of world literature and cultures — refusing narrow insularity while equally refusing to be blown off our own cultural feet.',
    $json$[{"cue_hi":"बढ़िया शिक्षा = अहिंसक प्रतिरोध | मूल ध्येय = चरित्र-निर्माण","cue_en":"Best education = Ahimsa | Goal = Character"},{"cue_hi":"साक्षरता केवल साधन — दस्तकारी (हस्तशिल्प) से स्वावलंबन","cue_en":"Literacy is a tool — handicrafts build self-reliance"},{"cue_hi":"आध्यात्मिक शिक्षा = हृदय की शिक्षा (हाथ + मस्तिष्क + हृदय)","cue_en":"Spiritual education = Heart + Head + Hand"},{"cue_hi":"खुले झरोखे: सभी संस्कृतियों की हवा आए पर पाँव न उखड़ें","cue_en":"Open windows to world cultures while staying rooted"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"अहिंसक प्रतिरोध एवं चरित्र-निर्माण के लक्ष्य की सटीक व्याख्या","criterion_en":"Explaining non-violent resistance and character building"},{"step_no":2,"marks":1,"criterion_hi":"साक्षरता को साधन मानकर दस्तकारी (हस्तशिल्प) शिक्षा का महत्व","criterion_en":"Contrasting literacy with productive handicraft education"},{"step_no":3,"marks":1,"criterion_hi":"आध्यात्मिक शिक्षा (हृदय की शिक्षा) व सर्वांगीण विकास का उल्लेख","criterion_en":"Explaining spiritual education as education of the heart"},{"step_no":4,"marks":1.5,"criterion_hi":"मातृभाषा की जड़ों व विश्व-संस्कृति संबंधी गांधीजी के कथन का निष्कर्ष","criterion_en":"Concluding with mother tongue and Gandhi’s cultural openness quote"}]$json$::jsonb,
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
