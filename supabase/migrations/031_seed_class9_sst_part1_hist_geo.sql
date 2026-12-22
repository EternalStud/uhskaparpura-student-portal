-- =============================================================================
-- Students of Bihar (9-12) — BSEB Class 9 Social Science (Part 1: History & Geography)
-- Subject ID: bseb-9-sst (BSEB Code 111)
-- Covers 7 Chapters: Ch 1–7 — 7 Notes (6 sections each), 7 Lesson Plans, 140 Questions (112 PRACTICE + 28 EXAM_ONLY)
-- Dedicated UUID namespace: 10000031-0001..0007-4000-8000-000000000001..0020
-- 100% Idempotent (ON CONFLICT DO UPDATE) · Verified against QUALITY_CHECKLIST.md
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. CHAPTERS CATALOG UPSERT (BSEB Class 9 Social Science — History & Geography)
-- -----------------------------------------------------------------------------

INSERT INTO public.chapters (
  id, subject_id, chapter_no, title_en, title_hi, summary_en, summary_hi, bseb_weightage_marks, estimated_mins, is_published
) VALUES
  ('bseb-9-sst-ch1', 'bseb-9-sst', 1, 'French Revolution & American War of Independence', 'फ्रांसीसी क्रांति एवं अमेरिकी स्वतंत्रता संग्राम', 'Complete BSEB Class 9 History mastery of the American War of Independence (1776 — Boston Tea Party, Thomas Jefferson, George Washington, 1787 Constitution) and the French Revolution (1789 — Three Estates, Bastille 14 July 1789, Montesquieu/Voltaire/Rousseau, Rights of Man, Reign of Terror, Napoleon Bonaparte).', 'SCERT बिहार कक्षा 9 इतिहास का संपूर्ण अध्ययन — अमेरिकी स्वतंत्रता संग्राम (1776 — बोस्टन टी पार्टी, थॉमस जेफरसन, जॉर्ज वाशिंगटन, 1787 संविधान) तथा फ्रांसीसी क्रांति (1789 — तीन एस्टेट, बास्तील पतन 14 जुलाई 1789, मोंटेस्क्यू-वॉल्टेयर-रूसो, मानवाधिकार घोषणा, आतंक का राज्य और नेपोलियन बोनापार्ट)।', 10, 25, true),
  ('bseb-9-sst-ch2', 'bseb-9-sst', 2, 'Nazism, Rise of Hitler & Both World Wars', 'नात्सीवाद, हिटलर का उदय एवं दोनों विश्व युद्ध', 'Complete BSEB Class 9 History mastery of World War I (1914–1918, Sarajevo Spark, Treaty of Versailles 1919), League of Nations (1920), Weimar Republic & Great Depression (1929), Rise of Adolf Hitler & Nazism (Mein Kampf, Enabling Act 1933, Holocaust), World War II (1939–1945, Poland, Pearl Harbor, Hiroshima-Nagasaki), and United Nations (24 Oct 1945).', 'SCERT बिहार कक्षा 9 इतिहास का संपूर्ण अध्ययन — प्रथम विश्व युद्ध (1914–1918, सेराजेवो कांड, वर्साय की संधि 1919), राष्ट्र संघ (1920), वाइमर गणराज्य व 1929 महामंदी, नात्सीवाद व एडोल्फ हिटलर का उदय (मीन कैम्फ, विशेषाधिकार अधिनियम 1933, महाध्वंस/होलोकॉस्ट), द्वितीय विश्व युद्ध (1939–1945, पोलैंड आक्रमण, हिरोशिमा-नागासाकी) तथा संयुक्त राष्ट्र संघ (24 अक्टूबर 1945)।', 10, 25, true),
  ('bseb-9-sst-ch3', 'bseb-9-sst', 3, 'Forest Society, Colonialism & Tribal Revolts of India', 'वन्य समाज, उपनिवेशवाद एवं भारत के आदिवासी विद्रोह', 'Complete BSEB Class 9 History mastery of Colonial Forestry (Railways, Shipbuilding, Dietrich Brandis, Forest Acts 1865/1878/1927, Scientific Forestry, Ban on Shifting Cultivation), Bihar-Jharkhand’s legendary Tribal Revolts (Tilka Manjhi 1784, Kol 1831–32, Santhal Hul 1855 — Sidhu-Kanhu, Birsa Munda Ulgulan 1899–1900, Chotanagpur Tenancy Act 1908, Tana Bhagat 1914), Bastar (1910), Java, and Peasant Society.', 'SCERT बिहार कक्षा 9 इतिहास का संपूर्ण अध्ययन — औपनिवेशिक वन कानून (रेलवे स्लीपर, जहाज निर्माण, डायट्रिच ब्रैंडिस, 1865/1878/1927 वन अधिनियम, वैज्ञानिक वानिकी व झूम खेती पर रोक), बिहार-झारखंड के वीर आदिवासी विद्रोह (तिलका माँझी 1784, कोल 1831–32, संथाल हूल 1855 — सिद्धो-कान्हू, बिरसा मुंडा उलगुलान 1899–1900, छोटानागपुर काश्तकारी अधिनियम 1908, टाना भगत 1914), बस्तर (1910) व कृषक समाज।', 10, 25, true),
  ('bseb-9-sst-ch4', 'bseb-9-sst', 4, 'India: Size, Location & Physical Features', 'भारत: स्थिति एवं विस्तार तथा भौतिक स्वरूप', 'Complete BSEB Class 9 Geography mastery of India’s Size & Location ($8^\circ 4''\text{N}$ to $37^\circ 6''\text{N}$, $68^\circ 7''\text{E}$ to $97^\circ 25''\text{E}$, 32.8 lakh sq km, Tropic of Cancer $23^\circ 30''\text{N}$, IST $82^\circ 30''\text{E}$ via Mirzapur, 2-hour lag, Suez Canal 1869) and all 6 Physical Divisions (Himalayas, Northern Plains & Bihar’s fertile Ganga plain, Peninsular Plateau, Thar Desert, Coastal Plains & Islands).', 'SCERT बिहार कक्षा 9 भूगोल का संपूर्ण अध्ययन — भारत की स्थिति व विस्तार ($8^\circ 4''\text{N}$ से $37^\circ 6''\text{N}$, $68^\circ 7''\text{E}$ से $97^\circ 25''\text{E}$, क्षेत्रफल 32.8 लाख वर्ग किमी, कर्क रेखा $23^\circ 30''\text{N}$, मानक याम्योत्तर $82^\circ 30''\text{E}$ मिर्ज़ापुर, स्वेज़ नहर 1869) तथा 6 भौतिक प्रदेश (हिमालय, उत्तर का विशाल मैदान व बिहार, प्रायद्वीपीय पठार, थार मरुस्थल, तटीय मैदान व द्वीप समूह)।', 10, 25, true),
  ('bseb-9-sst-ch5', 'bseb-9-sst', 5, 'Drainage System (Rivers & Lakes) & Climate of India', 'अपवाह तंत्र (नदियाँ व झीलें) एवं भारत की जलवायु', 'Complete BSEB Class 9 Geography mastery of Indian Drainage Systems (Himalayan vs Peninsular Rivers, Indus Treaty 1960, Ganga-Kosi-Gandak-Son in Bihar, Brahmaputra, Narmada-Tapi, Godavari Dakshin Ganga, Wular/Chilika/Kawar Lakes) and Indian Climate (Weather vs Climate, 6 Controls, Coriolis Force, Jet Streams, ITCZ, Western Disturbances, El Nino, 4 Seasons — Loo, Kaal Baisakhi, Monsoon & Mawsynram).', 'SCERT बिहार कक्षा 9 भूगोल का संपूर्ण अध्ययन — अपवाह तंत्र (हिमालयी बनाम प्रायद्वीपीय नदियाँ, सिंधु जल समझौता 1960, बिहार की गंगा-कोसी-गंडक-सोन, ब्रह्मपुत्र, नर्मदा-तापी, गोदावरी दक्षिण गंगा, वूलर/चिल्का/काँवर झीलें) तथा भारत की जलवायु (मौसम व जलवायु, 6 नियंत्रक कारक, कोरिओलिस बल, जेट धारा, एल-नीनो, 4 ऋतुएँ — लू, काल बैसाखी, मानसून व मासिनराम)।', 10, 25, true),
  ('bseb-9-sst-ch6', 'bseb-9-sst', 6, 'Natural Vegetation, Wildlife & Population', 'प्राकृतिक वनस्पति, वन्य प्राणी एवं जनसंख्या', 'Complete BSEB Class 9 Geography mastery of Natural Vegetation (5 Forest Types — Tropical Evergreen, Deciduous, Thorn, Montane & Mangrove), Wildlife Conservation (Wildlife Act 1972, Project Tiger 1973, 18 Biosphere Reserves, Bihar’s Valmiki Tiger Reserve & Vikramshila Gangetic Dolphin Sanctuary), and Population (2011 Census, India 121.08 cr, Density 382 vs Bihar highest 1,106/sq km, Literacy, Sex Ratio, Migration & NPP 2000).', 'SCERT बिहार कक्षा 9 भूगोल का संपूर्ण अध्ययन — प्राकृतिक वनस्पति के 5 प्रकार (सदाबहार, पर्णपाती, कँटीले, पर्वतीय व मैंग्रोव वन), वन्य प्राणी संरक्षण (1972 अधिनियम, प्रोजेक्ट टाइगर 1973, 18 जैवमंडल निचय, बिहार का वाल्मीकि टाइगर रिज़र्व व विक्रमशिला गंगा डॉल्फिन अभयारण्य) तथा जनसंख्या (2011 जनगणना, भारत 121.08 करोड़, घनत्व 382 व बिहार सर्वाधिक 1,106/वर्ग किमी, साक्षरता, लिंगानुपात व राष्ट्रीय जनसंख्या नीति 2000)।', 10, 25, true),
  ('bseb-9-sst-ch7', 'bseb-9-sst', 7, 'India’s Neighbouring Countries & Map Studies', 'भारत के पड़ोसी देश एवं मानचित्र अध्ययन', 'Complete BSEB Class 9 Geography mastery of India’s Neighbouring Countries (Nepal — Bihar’s 7-district open border, Bhutan, Bangladesh’s longest 4,096 km border, Sri Lanka across Palk Strait, Pakistan, China, Myanmar, Afghanistan, Maldives & SAARC 1985) and Map Studies (Types of Maps, Scale — Statement/RF $1:50{,}000$/Graphical, Directions, Conventional Symbols/Colours & Contour Lines).', 'SCERT बिहार कक्षा 9 भूगोल का संपूर्ण अध्ययन — भारत के पड़ोसी देश (नेपाल व बिहार की 7-जिला खुली सीमा, भूटान, बांग्लादेश की सर्वाधिक 4,096 किमी सीमा, श्रीलंका व पाक जलसंधि, पाकिस्तान, चीन, म्यांमार, अफ़गानिस्तान, मालदीव व सार्क 1985) तथा मानचित्र अध्ययन (मानचित्र के प्रकार, मापनी — कथन/प्रदर्शक भिन्न $1:50{,}000$/रैखिक, दिशा, रूढ़ चिह्न-रंग व समोच्च रेखाएँ)।', 10, 24, true)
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
-- CHAPTER 1: BSEB-9-SST-CH1 — French Revolution & American War of Independence
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch1',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: अमेरिकी स्वतंत्रता संग्राम एवं फ्रांसीसी क्रांति (1789)",
  "title_en": "30-Second Mindmap: American Revolution & French Revolution (1789)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-1-root",
    "label_hi": "आधुनिक विश्व की दो महाक्रांतियाँ",
    "label_en": "Two Great Revolutions",
    "subtitle_hi": "अमेरिकी संग्राम (1776) व फ्रांसीसी क्रांति (1789)",
    "subtitle_en": "American (1776) & French (1789)"
  },
  "branches": [
    {
      "id": "sst9-1-b1",
      "label_hi": "1. अमेरिकी स्वतंत्रता संग्राम (1775–1783)",
      "label_en": "1. American Independence (1775–1783)",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-1-b1a",
          "label_hi": "13 ब्रिटिश उपनिवेश; नारा: \"प्रतिनिधित्व नहीं तो कर नहीं\" (सप्तवर्षीय युद्ध 1756–63)",
          "label_en": "13 British colonies; slogan: \"No Taxation Without Representation\""
        },
        {
          "id": "sst9-1-b1b",
          "label_hi": "बोस्टन टी पार्टी (16 दिसंबर 1773, सैमुअल एडम्स) व 4 जुलाई 1776 स्वतंत्रता घोषणा",
          "label_en": "Boston Tea Party (16 Dec 1773) & Declaration of Independence (4 July 1776)"
        },
        {
          "id": "sst9-1-b1c",
          "label_hi": "पेरिस की संधि (1783), 1787 का प्रथम लिखित संविधान व प्रथम राष्ट्रपति जॉर्ज वाशिंगटन",
          "label_en": "Treaty of Paris (1783), 1787 written Constitution & President George Washington"
        }
      ]
    },
    {
      "id": "sst9-1-b2",
      "label_hi": "2. फ्रांस के तीन एस्टेट व कारण (1789)",
      "label_en": "2. Three Estates & Causes (1789)",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-1-b2a",
          "label_hi": "प्रथम (पादरी) व द्वितीय (कुलीन) एस्टेट कर-मुक्त; तृतीय एस्टेट (98%) पर टाइद व टाइल कर",
          "label_en": "1st (Clergy) & 2nd (Nobility) Estates tax-free; 3rd Estate paid Tithe & Taille"
        },
        {
          "id": "sst9-1-b2b",
          "label_hi": "लुई सोलहवाँ (बूर्बों वंश) का खाली खज़ाना, वर्साय की फिजूलखर्ची व जीविका संकट",
          "label_en": "Louis XVI’s empty treasury, Versailles luxury & subsistence crisis"
        },
        {
          "id": "sst9-1-b2c",
          "label_hi": "दार्शनिक: मोंटेस्क्यू (शक्ति पृथक्करण), रूसो (सामाजिक संविदा), वॉल्टेयर (अभिव्यक्ति)",
          "label_en": "Philosophers: Montesquieu (Separation of Powers), Rousseau (Social Contract), Voltaire"
        }
      ]
    },
    {
      "id": "sst9-1-b3",
      "label_hi": "3. क्रांति के मुख्य चरण (1789–1794)",
      "label_en": "3. Key Phases of Revolution (1789–1794)",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-1-b3a",
          "label_hi": "टेनिस कोर्ट की शपथ (20 जून 1789) व बास्तील दुर्ग का पतन (14 जुलाई 1789)",
          "label_en": "Tennis Court Oath (20 June 1789) & Storming of Bastille (14 July 1789)"
        },
        {
          "id": "sst9-1-b3b",
          "label_hi": "मानव एवं नागरिक अधिकार घोषणा (26 अगस्त 1789) — स्वतंत्रता, समानता, बंधुत्व",
          "label_en": "Declaration of Rights of Man (26 Aug 1789) — Liberty, Equality, Fraternity"
        },
        {
          "id": "sst9-1-b3c",
          "label_hi": "जैकोबिन क्लब व रोबेस्पेयर का \"आतंक का राज्य\" (1793–94, गिलोटिन)",
          "label_en": "Jacobin Club & Robespierre’s Reign of Terror (1793–94, Guillotine)"
        }
      ]
    },
    {
      "id": "sst9-1-b4",
      "label_hi": "4. नेपोलियन बोनापार्ट व वैश्विक विरासत",
      "label_en": "4. Napoleon Bonaparte & Global Legacy",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-1-b4a",
          "label_hi": "डायरेक्टरी शासन के बाद 1804 में नेपोलियन सम्राट बना; नेपोलियन संहिता (1804)",
          "label_en": "After Directory, Napoleon crowned Emperor (1804); Napoleonic Civil Code"
        },
        {
          "id": "sst9-1-b4b",
          "label_hi": "वाटरलू के युद्ध (1815) में नेपोलियन की अंतिम पराजय",
          "label_en": "Final defeat of Napoleon at the Battle of Waterloo (1815)"
        },
        {
          "id": "sst9-1-b4c",
          "label_hi": "भारत में टीपू सुल्तान व राजा राममोहन राय ने फ्रांसीसी विचारों से प्रेरणा ली",
          "label_en": "Tipu Sultan & Raja Ram Mohan Roy in India inspired by French ideals"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-1-sec1-america",
    "order": 1,
    "heading_hi": "1. अमेरिकी स्वतंत्रता संग्राम (1775–1783): विश्व का पहला लिखित संविधान",
    "heading_en": "1. American War of Independence (1775–1783): First Written Constitution",
    "analogy_hi": "मान लीजिए बिहार के किसी गाँव के स्कूल में सारा चंदा और सफ़ाई का खर्च सिर्फ़ कक्षा 9 के छात्र दें, पर स्कूल कमिटी की बैठक में उन्हें बोलने या वोट देने का अधिकार न हो! ठीक यही अन्याय ब्रिटेन ने उत्तरी अमेरिका के **13 उपनिवेशों** के साथ किया। ब्रिटिश संसद ने स्टाम्प एक्ट और चाय कर थोप दिया, पर अमेरिकी उपनिवेशों का वहाँ कोई प्रतिनिधि नहीं था — इसलिए नारा गूँजा: **\"प्रतिनिधित्व नहीं तो कर नहीं\"**!",
    "analogy_en": "Imagine a village school where only Class 9 students pay every rupee of fees, yet they have zero voice or vote in the school committee! Britain treated its **13 North American colonies** the exact same way — imposing the Stamp Act and Tea Tax without letting colonists sit in the British Parliament. That sparked the iconic cry: **\"No Taxation Without Representation\"**!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "अमेरिकी स्वतंत्रता संग्राम की मुख्य समय-रेखा (1756–1789)",
      "title_en": "Key Timeline of the American War of Independence (1756–1789)",
      "events": [
        {
          "year": "1756–63",
          "title_hi": "सप्तवर्षीय युद्ध (ब्रिटेन बनाम फ्रांस)",
          "title_en": "Seven Years’ War (Britain vs France)",
          "detail_hi": "कनाडा से फ्रांसीसी खतरा टलते ही अमेरिकी उपनिवेशों की ब्रिटेन पर निर्भरता खत्म हुई।",
          "detail_en": "France’s exit from Canada ended colonial dependence on British protection."
        },
        {
          "year": "1765",
          "title_hi": "स्टाम्प एक्ट एवं कर-विरोध",
          "title_en": "Stamp Act & Tax Resistance",
          "detail_hi": "अखबारों और कानूनी दस्तावेजों पर स्टाम्प कर; \"प्रतिनिधित्व नहीं तो कर नहीं\" का नारा।",
          "detail_en": "Tax on papers & legal deeds sparked \"No Taxation Without Representation\"."
        },
        {
          "year": "16 Dec 1773",
          "title_hi": "बोस्टन टी पार्टी (तात्कालिक कारण)",
          "title_en": "Boston Tea Party (Immediate Spark)",
          "detail_hi": "सैमुअल एडम्स के नेतृत्व में \"सन्स ऑफ लिबर्टी\" ने 340 चाय की पेटियाँ समुद्र में फेंकीं।",
          "detail_en": "Led by Samuel Adams, colonists dumped 340 chests of British tea into Boston Harbor.",
          "highlight": true
        },
        {
          "year": "4 July 1776",
          "title_hi": "स्वतंत्रता की घोषणा (फिलाडेल्फिया)",
          "title_en": "Declaration of Independence",
          "detail_hi": "थॉमस जेफरसन द्वारा लिखित ऐतिहासिक घोषणा पत्र; जॉर्ज वाशिंगटन सेनापति बने।",
          "detail_en": "Drafted by Thomas Jefferson; George Washington led the Continental Army.",
          "highlight": true
        },
        {
          "year": "1783 & 1787",
          "title_hi": "पेरिस की संधि व विश्व का प्रथम लिखित संविधान",
          "title_en": "Treaty of Paris & First Written Constitution",
          "detail_hi": "1783 में ब्रिटेन ने आज़ादी मानी; 1787 में संविधान बना और 1789 में जॉर्ज वाशिंगटन प्रथम राष्ट्रपति बने।",
          "detail_en": "Britain recognised independence in 1783; Constitution drafted in 1787; Washington became President in 1789."
        }
      ]
    },
    "concept_md_hi": "### अमेरिकी क्रांति के प्रमुख कारण (SCERT बिहार पाठ 2)\n1. **दोषपूर्ण औपनिवेशिक शासन:** अटलांटिक तट पर बसे 13 ब्रिटिश उपनिवेशों में गवर्नर ब्रिटिश सम्राट द्वारा नियुक्त होते थे, जिनका स्थानीय जनता के प्रति कोई उत्तरदायित्व नहीं था।\n2. **आर्थिक शोषण व नौवहन कानून:** ब्रिटेन ने उपनिवेशों के उद्योग-व्यापार पर कठोर नियंत्रण (नेविगेशन एक्ट, शुगर एक्ट 1764, स्टाम्प एक्ट 1765) लगा दिए।\n3. **बौद्धिक जागरण:** **थॉमस पेन** की प्रसिद्ध पुस्तिका **\"कॉमन सेंस\" (1776)** ने स्वतंत्र गणराज्य की भावना जगाई।\n4. **तात्कालिक कारण — बोस्टन टी पार्टी (16 दिसंबर 1773):** ईस्ट इंडिया कंपनी को चाय बेचने का एकाधिकार मिलने के विरोध में सैमुअल एडम्स के नेतृत्व में रेड इंडियनों का वेश धारण कर जहाजों से चाय की पेटियाँ बोस्टन बंदरगाह में फेंक दी गईं।\n\n### परिणाम एवं वैश्विक महत्व\n- **यॉर्कटाउन का युद्ध (1781):** ब्रिटिश सेनापति **लॉर्ड कॉर्नवालिस** ने जॉर्ज वाशिंगटन और फ्रांसीसी सहयोगी **लाफायेत** के सामने आत्मसमर्पण किया।\n- **पेरिस की संधि (1783):** संयुक्त राज्य अमेरिका (USA) एक स्वतंत्र राष्ट्र बना।\n- **1787 का संविधान (1789 में लागू):** विश्व का **प्रथम लिखित संविधान**, जिसमें संघीय प्रणाली, मौलिक अधिकार व शक्ति पृथक्करण लागू हुआ। फ्रांस ने इस युद्ध में अमेरिका की मदद कर अपना खज़ाना खाली कर लिया, जिससे 1789 में फ्रांसीसी क्रांति भड़की।",
    "concept_md_en": "### Major Causes of the American Revolution (SCERT Bihar Ch 2)\n1. **Unfair Colonial Governance:** Governors of the 13 Atlantic colonies were appointed by the British Crown with zero accountability to local assemblies.\n2. **Economic Exploitation:** Britain imposed Navigation Acts, Sugar Act (1764), and Stamp Act (1765), restricting colonial trade.\n3. **Intellectual Awakening:** **Thomas Paine’s** pamphlet **Common Sense (1776)** argued boldly for complete independence.\n4. **Immediate Cause — Boston Tea Party (16 Dec 1773):** Protesting the East India Company’s tea monopoly, colonists led by Samuel Adams threw 340 tea chests into Boston Harbor.\n\n### Outcomes & Global Significance\n- **Battle of Yorktown (1781):** British General **Lord Cornwallis** surrendered to **George Washington** (aided by French General Lafayette).\n- **Treaty of Paris (1783):** Officially recognised the independent United States of America.\n- **Constitution of 1787 (enforced 1789):** World’s **first written constitution** establishing federalism and separation of powers. Heavy French spending on this war bankrupted France, directly triggering the 1789 French Revolution.",
    "exam_tip_hi": "BSEB कक्षा 9 में बार-बार पूछे जाने वाले 4 सुपर-हिट तथ्य: **बोस्टन टी पार्टी = 1773**, **अमेरिकी स्वतंत्रता घोषणा = 4 जुलाई 1776 (थॉमस जेफरसन)**, **कॉमन सेंस = थॉमस पेन**, **प्रथम राष्ट्रपति = जॉर्ज वाशिंगटन**।",
    "exam_tip_en": "Four most repeated BSEB Class 9 facts: **Boston Tea Party = 1773**, **Declaration of Independence = 4 July 1776 (Thomas Jefferson)**, **Common Sense = Thomas Paine**, **First President = George Washington**.",
    "glossary_terms": [
      {
        "term_hi": "बोस्टन टी पार्टी",
        "term_en": "Boston Tea Party",
        "pronunciation_hi": "बॉस-टन टी पार-टी",
        "definition_hi": "16 दिसंबर 1773 को सैमुअल एडम्स के नेतृत्व में ब्रिटिश चाय की पेटियाँ समुद्र में फेंकने की घटना, जो अमेरिकी क्रांति का तात्कालिक कारण बनी।",
        "definition_en": "Protest on 16 December 1773 led by Samuel Adams throwing British tea chests into Boston Harbor, sparking the American Revolution."
      },
      {
        "term_hi": "सप्तवर्षीय युद्ध",
        "term_en": "Seven Years’ War",
        "pronunciation_hi": "सप्त-वर-षी-य युद्ध",
        "definition_hi": "1756 से 1763 के बीच ब्रिटेन और फ्रांस के मध्य लड़ा गया युद्ध, जिसमें फ्रांस की हार से उत्तरी अमेरिका में ब्रिटिश प्रभुत्व बढ़ा।",
        "definition_en": "Global war (1756–1763) between Britain and France whose end removed French threats to the 13 colonies."
      }
    ],
    "quick_check": {
      "q_hi": "अमेरिकी स्वतंत्रता का घोषणा पत्र (4 जुलाई 1776) किसने तैयार किया था?",
      "q_en": "Who drafted the American Declaration of Independence (4 July 1776)?",
      "answer_hi": "थॉमस जेफरसन ने (फिलाडेल्फिया के द्वितीय महाद्वीपीय सम्मेलन में)।",
      "answer_en": "Thomas Jefferson (at the Second Continental Congress in Philadelphia)."
    }
  },
  {
    "id": "sst9-1-sec2-estates",
    "order": 2,
    "heading_hi": "2. 1789 से पहले का फ्रांसीसी समाज: तीन एस्टेट और दार्शनिकों की भूमिका",
    "heading_en": "2. French Society Before 1789: Three Estates & Role of Philosophers",
    "analogy_hi": "कल्पना कीजिए एक तीन-मंज़िला मकान की — सबसे ऊपर के दो कमरों में केवल 2% अमीर लोग (पादरी और कुलीन) आराम से रहते हैं और बिजली-पानी का एक रुपया भी नहीं देते, जबकि नीचे के कमरे में ठूँसे गए **98% किसान, मज़दूर और कारीगर** पूरे मकान का बिल, किराया और चढ़ावा सब चुकाते हैं! यही अन्यायपूर्ण व्यवस्था 18वीं सदी के फ्रांस के **तीन एस्टेट (Three Estates)** की थी।",
    "analogy_en": "Picture a three-storey house where just 2% wealthy residents on the top two floors pay zero bills, while **98% farmers, artisans, and workers** crowded on the ground floor pay every tax, rent, and tithe! That exact unfair structure defined 18th-century France’s **Three Estates**.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "1789 के फ्रांसीसी समाज का तीन-एस्टेट पिरामिड",
      "title_en": "Pyramid of the Three Estates in Pre-1789 France",
      "caption_hi": "केवल तृतीय एस्टेट (98% जनता) को ही टाइद (धार्मिक कर) और टाइल (प्रत्यक्ष भूमि कर) देना पड़ता था।",
      "caption_en": "Only the Third Estate (98% population) paid Tithe (church tax) and Taille (direct state tax).",
      "viewBox": "0 0 640 280",
      "elements": [
        {
          "kind": "polygon",
          "points": "320,20 220,95 420,95",
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 58,
          "text_hi": "प्रथम एस्टेट: पादरी (1%)",
          "text_en": "1st Estate: Clergy (1%)",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 78,
          "text_hi": "कर-मुक्त · टाइद वसूलते थे",
          "text_en": "Tax-free · Collected Tithe",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "polygon",
          "points": "220,95 420,95 500,175 140,175",
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 132,
          "text_hi": "द्वितीय एस्टेट: कुलीन वर्ग (1–2%)",
          "text_en": "2nd Estate: Nobility (1–2%)",
          "fill": "#1E3A8A",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 152,
          "text_hi": "जन्मजात विशेषाधिकार · कर-मुक्त · सामंती कर",
          "text_en": "Birth privileges · Tax-free · Feudal dues",
          "fill": "#1E40AF",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "polygon",
          "points": "140,175 500,175 585,260 55,260",
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 210,
          "text_hi": "तृतीय एस्टेट: किसान, मज़दूर, व्यापारी, वकील (98%)",
          "text_en": "3rd Estate: Peasants, Workers, Merchants, Lawyers (98%)",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 235,
          "text_hi": "सारे करों का बोझ: टाइद (1/10 उपज) + टाइल (प्रत्यक्ष कर) + नमक/तंबाकू कर",
          "text_en": "Paid ALL taxes: Tithe (1/10 produce) + Taille (direct tax) + indirect taxes",
          "fill": "#7F1D1D",
          "fontSize": 11,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### 1789 की फ्रांसीसी क्रांति के राजनीतिक व आर्थिक कारण\n- **निरंकुश राजतंत्र:** बूर्बों राजवंश का शासक **लुई सोलहवाँ (Louis XVI)** 1774 में 20 वर्ष की आयु में गद्दी पर बैठा। उसकी ऑस्ट्रियाई रानी **मेरी एंतोआनेत** और वर्साय के राजमहल की फिजूलखर्ची ने राजकोष खाली कर दिया।\n- **कर्ज़ का पहाड़:** अमेरिकी स्वतंत्रता संग्राम में मदद करने से फ्रांस पर 10 अरब लिब्रे (तत्कालीन मुद्रा) से अधिक का कर्ज़ चढ़ गया।\n- **जीविका संकट (Subsistence Crisis):** 1788–89 में कड़ाके की ठंड व ओलावृष्टि से फसल नष्ट हो गई और पाव-रोटी (Bread) की कीमतें आसमान छूने लगीं।\n- **करों के प्रकार:** **टाइद (Tithe)** — चर्च द्वारा वसूला जाने वाला उपज का 1/10वाँ धार्मिक कर; **टाइल (Taille)** — राज्य को दिया जाने वाला सीधा भूमि/प्रत्यक्ष कर।\n\n### प्रबोधन काल के तीन महान फ्रांसीसी दार्शनिक\n1. **मोंटेस्क्यू (Montesquieu):** पुस्तक **\"द स्पिरिट ऑफ द लॉज़\" (विधि की आत्मा)** — सरकार की शक्तियों को **विधायिका, कार्यपालिका और न्यायपालिका** में बाँटने (शक्ति पृथक्करण) का सिद्धांत दिया।\n2. **ज्यां-जैक रूसो (Jean-Jacques Rousseau):** पुस्तक **\"सोशल कॉन्ट्रैक्ट\" (सामाजिक संविदा)** — प्रसिद्ध कथन: *\"मनुष्य स्वतंत्र जन्मा है, किंतु सर्वत्र जंजीरों में जकड़ा है\"* और \"प्रत्येक व्यक्ति एक वोट\" का लोकतांत्रिक विचार दिया।\n3. **वॉल्टेयर (Voltaire):** चर्च के पाखंड, अंधविश्वास और राजतंत्र की निरंकुशता पर तीखा व्यंग्य किया। नेपोलियन ने कहा था: *\"यदि रूसो न होता तो फ्रांस में क्रांति न होती।\"*",
    "concept_md_en": "### Political & Economic Causes of the French Revolution (1789)\n- **Despotic Monarchy:** **Louis XVI** of the Bourbon dynasty ascended the throne in 1774 to an empty treasury drained by wars and the extravagant Court of Versailles under Queen **Marie Antoinette**.\n- **Debt Crisis:** Helping the 13 American colonies pushed French debt past 2 billion livres (with lenders charging 10% interest).\n- **Subsistence Crisis:** Severe hailstorms ruined the 1788 harvest, causing bread prices to skyrocket while wages stagnated.\n- **Unfair Taxes:** **Tithe** (1/10th of farm produce collected by the Church) and **Taille** (direct tax paid exclusively to the State by the Third Estate).\n\n### Three Great Enlightenment Philosophers\n1. **Montesquieu:** Book **The Spirit of the Laws** — proposed **Separation of Powers** among Legislature, Executive, and Judiciary.\n2. **Jean-Jacques Rousseau:** Book **The Social Contract** — championed popular sovereignty and \"one person, one vote\".\n3. **Voltaire:** Criticised religious intolerance, Church corruption, and censorship, championing freedom of expression.",
    "exam_tip_hi": "तीन पुस्तकों के लेखक रट लें (100% OMR प्रश्न): **विधि की आत्मा = मोंटेस्क्यू**, **सामाजिक संविदा = रूसो**, **टाइद = धार्मिक कर**, **टाइल = प्रत्यक्ष भूमि कर**।",
    "exam_tip_en": "Memorise these guaranteed OMR pairs: **Spirit of the Laws = Montesquieu**, **Social Contract = Rousseau**, **Tithe = Church tax**, **Taille = Direct state tax**.",
    "glossary_terms": [
      {
        "term_hi": "टाइद एवं टाइल",
        "term_en": "Tithe and Taille",
        "pronunciation_hi": "ता-इद ए-वं ता-इल",
        "definition_hi": "फ्रांस में टाइद चर्च द्वारा वसूला जाने वाला धार्मिक कर (उपज का 1/10) था, जबकि टाइल राज्य को दिया जाने वाला प्रत्यक्ष भूमि कर था।",
        "definition_en": "In pre-1789 France, Tithe was a religious tax (1/10th of produce) paid to the Church, while Taille was a direct tax paid to the State."
      },
      {
        "term_hi": "लिब्रे",
        "term_en": "Livre",
        "pronunciation_hi": "लिब-रे",
        "definition_hi": "फ्रांस की प्राचीन मुद्रा इकाई, जिसे 1794 में समाप्त कर दिया गया।",
        "definition_en": "Unit of currency in France discontinued in 1794."
      }
    ],
    "quick_check": {
      "q_hi": "मोंटेस्क्यू ने अपनी किस पुस्तक में \"शक्ति पृथक्करण\" का सिद्धांत प्रतिपादित किया?",
      "q_en": "In which famous book did Montesquieu propose the Separation of Powers?",
      "answer_hi": "\"द स्पिरिट ऑफ द लॉज़\" (विधि की आत्मा) में।",
      "answer_en": "In \"The Spirit of the Laws\"."
    }
  },
  {
    "id": "sst9-1-sec3-bastille",
    "order": 3,
    "heading_hi": "3. क्रांति का विस्फोट: बास्तील पतन (14 जुलाई 1789), मानवाधिकार एवं आतंक का राज्य",
    "heading_en": "3. Outbreak of Revolution: Bastille (14 July 1789), Rights of Man & Reign of Terror",
    "analogy_hi": "जब ग्राम सभा में 2 मुखिया मिलकर 1-1 वोट से 2 वोट कर लें और 500 ग्रामीणों को सिर्फ़ 1 ही वोट मिले, तो ग्रामीण विरोध करेंगे ही! यही 5 मई 1789 को फ्रांस के **एस्टेट्स जनरल** में हुआ — तृतीय एस्टेट ने \"प्रति व्यक्ति एक वोट\" माँगा, बाहर निकलकर **टेनिस कोर्ट में शपथ** ली और 14 जुलाई 1789 को पेरिस की जनता ने राजा की निरंकुश जेल **बास्तील** को ढहा दिया!",
    "analogy_en": "If two wealthy people get two votes while 500 villagers share just one vote, fairness collapses! That exact voting clash at the **Estates General (5 May 1789)** pushed Third Estate delegates to swear the **Tennis Court Oath** and sparked Parisian crowds to storm the hated **Bastille** prison on 14 July 1789!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "1789 से 1794 तक फ्रांसीसी क्रांति का घटनाक्रम",
      "title_en": "Sequence of the French Revolution (1789–1794)",
      "direction": "LR",
      "steps": [
        {
          "id": "f1",
          "label_hi": "एस्टेट्स जनरल (5 मई 1789)",
          "label_en": "Estates General (5 May 1789)",
          "detail_hi": "नए कर लगाने हेतु बैठक; तृतीय एस्टेट ने प्रति व्यक्ति 1 वोट माँगा",
          "detail_en": "Called for new taxes; 3rd Estate demanded 1 vote per head",
          "accent": "slate"
        },
        {
          "id": "f2",
          "label_hi": "टेनिस कोर्ट शपथ (20 जून)",
          "label_en": "Tennis Court Oath (20 June)",
          "detail_hi": "मिराब्यो व आबे सिये के नेतृत्व में नेशनल असेंबली की घोषणा",
          "detail_en": "National Assembly formed under Mirabeau & Abbe Sieyes",
          "accent": "amber"
        },
        {
          "id": "f3",
          "label_hi": "बास्तील पतन (14 जुलाई 1789)",
          "label_en": "Fall of Bastille (14 July 1789)",
          "detail_hi": "राजतंत्र की निरंकुशता के प्रतीक किले का ध्वंस; फ्रांस का राष्ट्रीय दिवस",
          "detail_en": "Symbol of royal despotism demolished; France’s National Day",
          "accent": "indigo"
        },
        {
          "id": "f4",
          "label_hi": "मानवाधिकार घोषणा व गणतंत्र",
          "label_en": "Rights of Man & Republic",
          "detail_hi": "26 अगस्त 1789 मानवाधिकार घोषणा; 21 सितंबर 1792 गणतंत्र घोषित",
          "detail_en": "26 Aug 1789 Rights of Man; 21 Sept 1792 France becomes a Republic",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "f1",
          "to": "f2"
        },
        {
          "from": "f2",
          "to": "f3"
        },
        {
          "from": "f3",
          "to": "f4"
        }
      ]
    },
    "concept_md_hi": "### 1789 की क्रांतिकारी उपलब्धियाँ\n- **बास्तील का पतन (14 जुलाई 1789):** पेरिस में गोला-बारूद की खोज में उतरी 7,000 लोगों की भीड़ ने राजकीय कारागार **बास्तील** को तोड़ डाला। आज भी फ्रांस 14 जुलाई को अपना **राष्ट्रीय दिवस** मनाता है।\n- **4 अगस्त 1789:** नेशनल असेंबली ने सामंती व्यवस्था, विशेषाधिकार और धार्मिक कर (टाइद) समाप्त करने का आदेश पारित किया।\n- **मानव एवं नागरिक अधिकार घोषणा पत्र (26 अगस्त 1789):** जीवन, स्वतंत्रता, समानता, संपत्ति की सुरक्षा और अभिव्यक्ति की स्वतंत्रता को नैसर्गिक अधिकार घोषित किया गया। फ्रांसीसी क्रांति का अमर नारा बना: **स्वतंत्रता, समानता और बंधुत्व (Liberty, Equality, Fraternity)**।\n- **1791 का संविधान:** फ्रांस को **संवैधानिक राजतंत्र** बनाया गया; नागरिकों को \"सक्रिय नागरिक\" (मतदाता पुरुष) और \"निष्क्रिय नागरिक\" (महिलाएँ व गरीब) में बाँटा गया। महिला क्रांतिकारी **ओलंप दे गूज़** ने 1791 में महिला अधिकार घोषणा पत्र लिखा।\n\n### जैकोबिन क्लब और \"आतंक का राज्य\" (1793–1794)\n- **मैक्सिमिलियन रोबेस्पेयर** के नेतृत्व में **जैकोबिन क्लब** (सौं-कुलॉत — बिना घुटन्ने वाले गरीब कारीगर) सत्ता में आया।\n- **21 सितंबर 1792** को राजतंत्र समाप्त कर फ्रांस को **गणतंत्र** घोषित किया गया और 21 जनवरी 1793 को लुई सोलहवें को **गिलोटिन** पर चढ़ा दिया गया।\n- **1793–1794 (आतंक का राज्य):** रोबेस्पेयर ने नियंत्रण एवं दंड की कठोर नीति अपनाई। राजद्रोह के शक में हज़ारों लोगों को गिलोटिन (दो खंभों के बीच लटकती आरी वाली मशीन, आविष्कारक डॉ. गिलोटिन) से मृत्युदंड मिला। अंततः जुलाई 1794 में स्वयं रोबेस्पेयर को गिलोटिन पर चढ़ाया गया। फ्रांस का राष्ट्रगान **\"मार्सिले (Marseillaise)\"** कवि **रोजे द लाइल** ने लिखा।",
    "concept_md_en": "### Breakthrough Milestones of 1789\n- **Storming of the Bastille (14 July 1789):** Seeking gunpowder against royal troops, 7,000 Parisians demolished the fortress-prison of Bastille — celebrated today as France’s **National Day**.\n- **4 August 1789:** The National Assembly abolished feudal obligations, clerical privileges, and Tithes.\n- **Declaration of the Rights of Man and Citizen (26 August 1789):** Declared liberty, equality, property, and free speech as natural rights, giving the world the motto **Liberty, Equality, Fraternity**.\n- **Constitution of 1791:** Made France a constitutional monarchy, though voting rights were restricted to tax-paying \"Active Citizens\". **Olympe de Gouges** championed women’s equal political rights.\n\n### Jacobin Club & the Reign of Terror (1793–1794)\n- Led by **Maximilien Robespierre**, the radical **Jacobin Club** (supported by *Sans-Culottes* artisans and workers) abolished monarchy on **21 September 1792**, making France a **Republic**, and executed Louis XVI on 21 January 1793.\n- During the **Reign of Terror (1793–1794)**, suspected enemies of the Republic faced rapid trial and execution by **Guillotine** (invented by Dr. Guillotin). Robespierre’s extremism ended when he himself was guillotined in July 1794. France’s national anthem **Marseillaise** was composed by **Roget de L’Isle**.",
    "exam_tip_hi": "BSEB में कई बार पूछा गया है: **बास्तील का पतन कब हुआ? (14 जुलाई 1789)**, **आतंक का राज्य किसने चलाया? (रोबेस्पेयर, 1793–94)**, और **गिलोटिन क्या था? (सिर कलम करने की मशीन)**।",
    "exam_tip_en": "High-frequency BSEB questions: **Bastille fell = 14 July 1789**, **Reign of Terror = Robespierre (1793–94)**, **Guillotine = execution device**.",
    "glossary_terms": [
      {
        "term_hi": "गिलोटिन",
        "term_en": "Guillotine",
        "pronunciation_hi": "गि-लो-टिन",
        "definition_hi": "दो खंभों के बीच लटकती धारदार आरी वाली मशीन, जिसका उपयोग फ्रांस में आतंक के राज्य (1793–94) में मृत्युदंड के लिए किया गया।",
        "definition_en": "Device consisting of two poles and a heavy blade used to behead convicts during France’s Reign of Terror."
      },
      {
        "term_hi": "सौं-कुलॉत",
        "term_en": "Sans-Culottes",
        "pronunciation_hi": "सौं-कु-लॉत",
        "definition_hi": "जैकोबिन समर्थक कामगार वर्ग जो कुलीनों की घुटन्ने वाली पोशाक की जगह लंबी धारीदार पतलून और लाल टोपी पहनते थे।",
        "definition_en": "Literally \"those without knee-breeches\" — radical Jacobin working-class revolutionaries wearing long striped trousers and red caps."
      }
    ],
    "quick_check": {
      "q_hi": "फ्रांस के किस क्रांतिकारी काल (1793–1794) को \"आतंक का राज्य\" कहा जाता है और इसका प्रमुख नेता कौन था?",
      "q_en": "Which period (1793–1794) is called the Reign of Terror and who led it?",
      "answer_hi": "1793 से 1794 तक का जैकोबिन शासनकाल, जिसका नेतृत्व मैक्सिमिलियन रोबेस्पेयर ने किया था।",
      "answer_en": "The 1793–1794 Jacobin period led by Maximilien Robespierre."
    }
  },
  {
    "id": "sst9-1-sec4-napoleon",
    "order": 4,
    "heading_hi": "4. डायरेक्टरी, नेपोलियन बोनापार्ट का उदय (1804) एवं क्रांति की वैश्विक विरासत",
    "heading_en": "4. The Directory, Rise of Napoleon Bonaparte (1804) & Global Legacy",
    "analogy_hi": "जब किसी पंचायत या संस्था में 5 सदस्य आपस में रोज़ झगड़ने लगें और कोई फैसला न हो पाए, तो लोग एक मज़बूत नेता की तलाश करने लगते हैं। रोबेस्पेयर के बाद बनी **5-सदस्यीय डायरेक्टरी** के झगड़ों का फायदा उठाकर एक प्रतिभाशाली सेनापति **नेपोलियन बोनापार्ट** ने सत्ता संभाली और 1804 में फ्रांस का सम्राट बन गया!",
    "analogy_en": "When a five-member committee argues endlessly and cannot govern, citizens start looking for a decisive leader. Exploiting the political instability of France’s 5-member **Directory**, brilliant army general **Napoleon Bonaparte** seized power and crowned himself Emperor in 1804!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "अमेरिकी क्रांति (1776) बनाम फ्रांसीसी क्रांति (1789) — तुलनात्मक सारणी",
      "title_en": "American Revolution (1776) vs French Revolution (1789) — Comparison",
      "headers_hi": [
        "आधार",
        "अमेरिकी स्वतंत्रता संग्राम (1776)",
        "फ्रांसीसी क्रांति (1789)"
      ],
      "headers_en": [
        "Basis",
        "American Revolution (1776)",
        "French Revolution (1789)"
      ],
      "rows": [
        {
          "cells_hi": [
            "मुख्य संघर्ष",
            "13 उपनिवेशों की विदेशी ब्रिटिश शासन से आज़ादी",
            "स्वदेशी निरंकुश राजतंत्र व सामंतवाद के विरुद्ध"
          ],
          "cells_en": [
            "Core Struggle",
            "13 colonies seeking freedom from British rule",
            "Citizens overthrowing domestic monarchy & feudalism"
          ]
        },
        {
          "cells_hi": [
            "तात्कालिक चिंगारी",
            "बोस्टन टी पार्टी (16 दिसंबर 1773)",
            "एस्टेट्स जनरल विवाद व बास्तील पतन (14 जुलाई 1789)"
          ],
          "cells_en": [
            "Immediate Spark",
            "Boston Tea Party (16 Dec 1773)",
            "Estates General clash & Bastille fall (14 July 1789)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख नारा / विचार",
            "प्रतिनिधित्व नहीं तो कर नहीं",
            "स्वतंत्रता, समानता और बंधुत्व"
          ],
          "cells_en": [
            "Famous Motto",
            "No Taxation Without Representation",
            "Liberty, Equality, Fraternity"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख दस्तावेज",
            "स्वतंत्रता घोषणा (1776) व लिखित संविधान (1787)",
            "मानव एवं नागरिक अधिकार घोषणा (26 अगस्त 1789)"
          ],
          "cells_en": [
            "Key Document",
            "Declaration (1776) & Written Constitution (1787)",
            "Declaration of Rights of Man (26 Aug 1789)"
          ]
        },
        {
          "cells_hi": [
            "ऐतिहासिक नायक",
            "जॉर्ज वाशिंगटन, थॉमस जेफरसन, थॉमस पेन",
            "रूसो, मोंटेस्क्यू, रोबेस्पेयर, नेपोलियन बोनापार्ट"
          ],
          "cells_en": [
            "Key Figures",
            "George Washington, Thomas Jefferson, Thomas Paine",
            "Rousseau, Montesquieu, Robespierre, Napoleon"
          ]
        }
      ]
    },
    "concept_md_hi": "### डायरेक्टरी शासन और नेपोलियन बोनापार्ट (1804–1815)\n- **डायरेक्टरी (1795–1799):** रोबेस्पेयर के पतन के बाद संपन्न मध्यम वर्ग ने पाँच सदस्यों वाली कार्यपालिका (डायरेक्टरी) बनाई, परंतु इसके और विधान परिषद के झगड़ों से देश में अस्थिरता फैल गई।\n- **नेपोलियन का उदय:** 1799 में नेपोलियन प्रथम कांसल बना और **1804 में फ्रांस का सम्राट** घोषित हुआ।\n- **नेपोलियन के सुधार (नेपोलियन संहिता 1804):** जन्मजात विशेषाधिकार समाप्त किए, कानून के समक्ष समानता लागू की, निजी संपत्ति की रक्षा की, और पूरे यूरोप में एकसमान **दशमलव माप-तौल प्रणाली** चलाई।\n- **अंतिम पराजय:** 1815 में **वाटरलू के युद्ध** में ब्रिटेन, प्रशा, ऑस्ट्रिया और रूस की संयुक्त सेनाओं ने नेपोलियन को हराया और उसे सेंट हेलेना द्वीप भेजा गया।\n\n### दास प्रथा का उन्मूलन और भारत पर प्रभाव\n- फ्रांसीसी उपनिवेशों (कैरेबियन द्वीपों) में **1794** में जैकोबिन कन्वेंशन ने दास प्रथा समाप्त की; नेपोलियन ने इसे पुनः शुरू किया और अंततः **1848** में फ्रांस ने दास प्रथा को सदा के लिए खत्म कर दिया।\n- **भारत पर प्रभाव:** मैसूर के शासक **टीपू सुल्तान** ने श्रीरंगपट्टनम में \"स्वतंत्रता का वृक्ष\" लगाया और जैकोबिन क्लब के सदस्य बने; **राजा राममोहन राय** ने फ्रांसीसी क्रांति के लोकतांत्रिक विचारों का स्वागत किया। भारतीय संविधान की प्रस्तावना में शामिल **स्वतंत्रता, समानता और बंधुत्व** के आदर्श फ्रांसीसी क्रांति की ही देन हैं।",
    "concept_md_en": "### The Directory & Napoleon Bonaparte (1804–1815)\n- **Directory (1795–1799):** After Robespierre, a 5-member Directory ruled France, but constant clashes with legislative councils paved the way for military dictatorship.\n- **Rise of Napoleon:** Seized power in 1799 and crowned himself **Emperor of France in 1804**.\n- **Napoleonic Code (1804):** Abolished birth privileges, established equality before law, secured property rights, and introduced uniform **decimal weights and measures**.\n- **Final Defeat:** Defeated at the **Battle of Waterloo (1815)** and exiled to St. Helena.\n\n### Abolition of Slavery & Legacy in India\n- Slavery in French colonies was first abolished in **1794**, briefly restored by Napoleon, and permanently abolished in **1848**.\n- **Impact on India:** **Tipu Sultan** planted the \"Tree of Liberty\" at Srirangapatna and joined the Jacobin Club, while **Raja Ram Mohan Roy** enthusiastically studied French revolutionary ideals. The Indian Constitution’s Preamble directly borrows **Liberty, Equality, and Fraternity** from 1789 France.",
    "exam_tip_hi": "याद रखें: **नेपोलियन सम्राट बना = 1804**, **वाटरलू का युद्ध = 1815**, **फ्रांसीसी उपनिवेशों में दास प्रथा अंतिम रूप से समाप्त = 1848**, और **भारतीय संविधान की प्रस्तावना के आदर्श = स्वतंत्रता, समानता, बंधुत्व**।",
    "exam_tip_en": "Key dates: **Napoleon Emperor = 1804**, **Waterloo = 1815**, **Final abolition of French slavery = 1848**, **Preamble ideals = Liberty, Equality, Fraternity**.",
    "glossary_terms": [
      {
        "term_hi": "नेपोलियन संहिता (1804)",
        "term_en": "Napoleonic Code (1804)",
        "pronunciation_hi": "ने-पो-लि-यन सं-हि-ता",
        "definition_hi": "नेपोलियन द्वारा लागू आधुनिक नागरिक कानून जिसने जन्म आधारित विशेषाधिकार समाप्त कर कानून के समक्ष समानता और एकसमान माप-तौल स्थापित किया।",
        "definition_en": "Civil code enacted by Napoleon in 1804 abolishing birth privileges and establishing legal equality and uniform weights."
      }
    ],
    "quick_check": {
      "q_hi": "नेपोलियन बोनापार्ट को 1815 में किस निर्णायक युद्ध में पराजित किया गया था?",
      "q_en": "In which decisive battle of 1815 was Napoleon Bonaparte finally defeated?",
      "answer_hi": "वाटरलू के युद्ध (Battle of Waterloo, 1815) में।",
      "answer_en": "At the Battle of Waterloo (1815)."
    }
  },
  {
    "id": "sst9-1-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार की कक्षा 9 पुस्तक **इतिहास की दुनिया भाग-1** के पाठ 2 (अमेरिकी स्वतंत्रता संग्राम) और पाठ 3 (फ्रांस की क्रांति) के सभी वस्तुनिष्ठ, रिक्तस्थान और लघु-दीर्घ अभ्यास प्रश्नों का सटीक समाधान यहाँ संकलित है!",
    "analogy_en": "Every objective, fill-in-the-blank, short, and long textbook exercise from SCERT Bihar Class 9 **Itihas Ki Duniya Part-1** Chapters 2 & 3 is solved cleanly here.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — वस्तुनिष्ठ एवं रिक्तस्थान मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — Objective & Fill-in-the-Blanks Master Key",
      "headers_hi": [
        "अभ्यास क्रमांक",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise No.",
        "Textbook Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "अमेरिका की राजधानी कहाँ है?",
            "वाशिंगटन डी.सी."
          ],
          "cells_en": [
            "Objective 1",
            "Where is the capital of the USA?",
            "Washington, D.C."
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "कॉमन सेंस की रचना किसने की थी?",
            "थॉमस पेन (1776)"
          ],
          "cells_en": [
            "Objective 2",
            "Who wrote Common Sense?",
            "Thomas Paine (1776)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "स्टाम्प एक्ट किस वर्ष पारित हुआ था?",
            "1765 ई. में (ग्रेनविले सरकार द्वारा)"
          ],
          "cells_en": [
            "Objective 3",
            "In which year was the Stamp Act passed?",
            "1765 (under PM Grenville)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "फ्रांस की राज्यक्रांति किस ईस्वी में हुई?",
            "1789 ई. में (शासक: लुई सोलहवाँ)"
          ],
          "cells_en": [
            "Objective 4",
            "In which year did the French Revolution occur?",
            "1789 (Ruler: Louis XVI)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "बास्तील का पतन कब हुआ?",
            "14 जुलाई 1789 को"
          ],
          "cells_en": [
            "Objective 5",
            "When did the Fall of Bastille happen?",
            "14 July 1789"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "प्रथम एस्टेट में कौन आते थे?",
            "पादरी वर्ग (चर्च के अधिकारी)"
          ],
          "cells_en": [
            "Objective 6",
            "Who belonged to the First Estate?",
            "The Clergy (Church officials)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 1",
            "विश्व का प्रथम लिखित संविधान ______ में लागू हुआ।",
            "संयुक्त राज्य अमेरिका (1789 ई.)"
          ],
          "cells_en": [
            "Fill Blank 1",
            "World’s first written constitution took effect in ______.",
            "United States of America (1789)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 2",
            "सामाजिक संविदा (Social Contract) के लेखक ______ थे।",
            "ज्यां-जैक रूसो"
          ],
          "cells_en": [
            "Fill Blank 2",
            "The author of Social Contract was ______.",
            "Jean-Jacques Rousseau"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु एवं दीर्घ उत्तरीय प्रश्नोत्तर\n1. **बोस्टन टी पार्टी क्या थी?**\n   ब्रिटिश सरकार द्वारा ईस्ट इंडिया कंपनी को अमेरिका में चाय बेचने का एकाधिकार देने के विरोध में **16 दिसंबर 1773** को **सैमुअल एडम्स** के नेतृत्व में क्रांतिकारियों ने बोस्टन बंदरगाह पर खड़े जहाजों से चाय की 340 पेटियाँ समुद्र में फेंक दीं। यही घटना अमेरिकी स्वतंत्रता संग्राम का तात्कालिक कारण बनी।\n2. **फ्रांस की क्रांति में दार्शनिकों की क्या भूमिका थी?**\n   मोंटेस्क्यू ने *विधि की आत्मा* में शक्ति पृथक्करण बताया, रूसो ने *सामाजिक संविदा* में जन-प्रभुसत्ता का विचार दिया और वॉल्टेयर ने चर्च व राजतंत्र के अत्याचारों पर प्रहार किया। इन विचारों ने मध्यम वर्ग को अपने अधिकारों के प्रति जागृत किया।\n3. **टेनिस कोर्ट की शपथ क्या थी?**\n   एस्टेट्स जनरल में मतदान प्रणाली के विवाद के बाद 20 जून 1789 को तृतीय एस्टेट के प्रतिनिधियों ने वर्साय के इंडोर टेनिस कोर्ट में एकत्र होकर स्वयं को **नेशनल असेंबली** घोषित किया और शपथ ली कि जब तक सम्राट की शक्तियाँ सीमित करने वाला संविधान न बन जाए, वे भंग नहीं होंगे।\n4. **फ्रांसीसी क्रांति के विश्व पर क्या प्रभाव पड़े? (दीर्घ उत्तर बिंदु)**\n   - यूरोप में निरंकुश राजतंत्र और सामंतवाद की जड़ें हिल गईं।\n   - विश्व को **स्वतंत्रता, समानता और बंधुत्व** तथा मानवाधिकार का आधुनिक सिद्धांत मिला।\n   - इटली, जर्मनी और भारत सहित उपनिवेशों में राष्ट्रवाद व लोकतंत्र की भावना प्रबल हुई।",
    "concept_md_en": "### SCERT Bihar Exercises — Short & Long Solutions\n1. **What was the Boston Tea Party?**\n   Protesting Britain’s Tea Act monopoly, colonists led by **Samuel Adams** boarded British ships on **16 December 1773** and dumped 340 tea chests into Boston Harbor — becoming the immediate spark of the American Revolution.\n2. **What role did philosophers play in the French Revolution?**\n   Montesquieu proposed separation of powers, Rousseau championed popular sovereignty in *Social Contract*, and Voltaire exposed Church hypocrisy, awakening the Third Estate to demand constitutional rights.\n3. **What was the Tennis Court Oath?**\n   On 20 June 1789, Third Estate representatives gathered in an indoor tennis court at Versailles, declared themselves the **National Assembly**, and swore not to disperse until France had a written constitution limiting royal powers.\n4. **Global Impact of the French Revolution (Long Answer Points):**\n   - Weakened feudalism and absolute monarchy across Europe.\n   - Spread universal ideals of **Liberty, Equality, Fraternity** and human rights.\n   - Inspired nationalist and democratic movements in Europe and India.",
    "exam_tip_hi": "SCERT अभ्यास से **सप्तवर्षीय युद्ध (1756–63)** और **एस्टेट्स जनरल की अंतिम बैठक (1614 के बाद 1789 में)** जैसे तथ्य सीधे 1-अंकीय OMR में आते हैं।",
    "exam_tip_en": "Facts like **Seven Years’ War (1756–63)** and **Estates General meeting after 175 years (1614 to 1789)** appear frequently in OMR quizzes.",
    "glossary_terms": [
      {
        "term_hi": "टेनिस कोर्ट की शपथ",
        "term_en": "Tennis Court Oath",
        "pronunciation_hi": "टे-निस कोर्ट की श-पथ",
        "definition_hi": "20 जून 1789 को तृतीय एस्टेट के प्रतिनिधियों द्वारा फ्रांस का नया संविधान बनाने तक एकजुट रहने की ऐतिहासिक प्रतिज्ञा।",
        "definition_en": "Historic pledge taken on 20 June 1789 by Third Estate deputies to draft a constitution limiting the French king’s power."
      }
    ],
    "quick_check": {
      "q_hi": "1789 से पहले फ्रांस में एस्टेट्स जनरल की बैठक अंतिम बार कब बुलाई गई थी?",
      "q_en": "Before 1789, when was the Estates General last summoned in France?",
      "answer_hi": "1614 ईस्वी में (अर्थात् 175 वर्षों के लंबे अंतराल के बाद लुई सोलहवें ने 5 मई 1789 को बैठक बुलाई)।",
      "answer_en": "In 1614 (summoned again by Louis XVI after 175 years on 5 May 1789)."
    }
  },
  {
    "id": "sst9-1-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "वार्षिक परीक्षा के पेपर में इतिहास के प्रश्न हमेशा निश्चित पैटर्न पर पूछे जाते हैं — नीचे दिए **मॉडल प्रश्न बैंक** को तैयार कर लेने से इस पाठ के हर वस्तुनिष्ठ और विषयनिष्ठ प्रश्न पर पूरा भरोसा आ जाता है!",
    "analogy_en": "Class 9 annual exam questions follow a clear recurring pattern — mastering this **model question bank** guarantees top marks in both OMR and written sections.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 1",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 1",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th Model",
            "1M OMR",
            "अमेरिकी स्वतंत्रता की घोषणा कब हुई थी?",
            "4 जुलाई 1776 ई. (थॉमस जेफरसन)"
          ],
          "cells_en": [
            "BSEB 9th Model",
            "1M OMR",
            "When was American independence declared?",
            "4 July 1776 (Thomas Jefferson)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "फ्रांस की क्रांति के समय वहाँ का राजा कौन था?",
            "लुई सोलहवाँ (बूर्बों राजवंश)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Who was King of France during the 1789 Revolution?",
            "Louis XVI (Bourbon dynasty)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "फ्रांस में किस कर को धार्मिक कर कहा जाता था?",
            "टाइद (Tithe — उपज का 1/10 भाग)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which French tax was a religious tax?",
            "Tithe (1/10th of agricultural produce)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "फ्रांसीसी क्रांति में \"जीविका संकट\" से आप क्या समझते हैं?",
            "ऐसी चरम स्थिति जब जीवित रहने के न्यूनतम साधन (पाव-रोटी/अनाज) भी खतरे में पड़ जाएँ।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "What is meant by Subsistence Crisis in France?",
            "Extreme situation where basic means of livelihood (bread/grain) are endangered."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "1789 की फ्रांसीसी क्रांति के राजनीतिक, सामाजिक व आर्थिक कारणों का वर्णन करें।",
            "4 शीर्षक: (1) निरंकुश लुई XVI, (2) तीन एस्टेट असमानता, (3) खाली खज़ाना/टाइद-टाइल, (4) दार्शनिक व 14 जुलाई बास्तील।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Describe political, social & economic causes of French Revolution.",
            "4 headings: Despotic Louis XVI, Three Estates, Empty treasury/taxes, Philosophers & Bastille."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 वार्षिक परीक्षा में पूरे अंक पाने की लेखन तकनीक\n1. **2-अंकीय उत्तर (40–50 शब्द):** सटीक तिथि और मुख्य नाम ज़रूर लिखें। जैसे **आतंक के राज्य** पर प्रश्न आए तो **1793–1794**, **मैक्सिमिलियन रोबेस्पेयर**, **जैकोबिन क्लब** और **गिलोटिन** अवश्य रेखांकित करें।\n2. **5-अंकीय दीर्घ उत्तर (120–150 शब्द):** हमेशा 4 स्पष्ट शीर्षकों में लिखें — (1) राजनीतिक कारण, (2) सामाजिक कारण (तीन एस्टेट), (3) आर्थिक कारण (टाइद-टाइल व कर्ज़), (4) बौद्धिक व तात्कालिक कारण (रूसो-मोंटेस्क्यू व बास्तील)।\n3. **अतिरिक्त मॉडल प्रश्न:** *अमेरिकी क्रांति ने फ्रांस को कैसे प्रभावित किया?* — फ्रांसीसी सैनिक **लाफायेत** के नेतृत्व में अमेरिका से स्वतंत्रता के विचार लेकर लौटे और युद्ध-खर्च ने फ्रांस का खज़ाना खाली कर दिया।",
    "concept_md_en": "### Scoring Strategy for Class 9 Annual Exams\n1. **2-Mark Answers (40–50 words):** Always anchor with exact year and key name — for *Reign of Terror*, underline **1793–1794**, **Robespierre**, **Jacobin Club**, and **Guillotine**.\n2. **5-Mark Long Answers (120–150 words):** Structure into 4 crisp headings: Political, Social (Three Estates), Economic (debt/Tithe-Taille), and Intellectual/Immediate causes.\n3. **Extra Model Q:** *How did the American Revolution influence France?* — French troops under **Lafayette** carried liberty ideals home while war expenses bankrupted the French treasury.",
    "exam_tip_hi": "उत्तर में **14 जुलाई 1789**, **4 जुलाई 1776**, **टाइद/टाइल** और **रूसो/मोंटेस्क्यू** जैसे प्रमुख शब्दों को रेखांकित करने से परीक्षक तुरंत पूरे अंक देते हैं।",
    "exam_tip_en": "Underlining anchor terms like **14 July 1789**, **4 July 1776**, **Tithe/Taille**, and **Rousseau/Montesquieu** earns full examiner credit.",
    "glossary_terms": [
      {
        "term_hi": "जीविका संकट",
        "term_en": "Subsistence Crisis",
        "pronunciation_hi": "जी-वि-का सं-कट",
        "definition_hi": "ऐसी विकट आर्थिक स्थिति जब अकाल या महँगाई के कारण आम लोगों के जीवित रहने के न्यूनतम साधन भी खतरे में पड़ जाते हैं।",
        "definition_en": "An extreme economic situation where the basic means of livelihood (food and bread) are endangered."
      }
    ],
    "quick_check": {
      "q_hi": "फ्रांसीसी राष्ट्रगान \"मार्सिले (Marseillaise)\" के रचनाकार कौन थे?",
      "q_en": "Who composed the French national anthem \"Marseillaise\"?",
      "answer_hi": "कवि रोजे द लाइल (Roget de L’Isle) ने।",
      "answer_en": "Poet Roget de L’Isle."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "16 Dec 1773",
      "fact_hi": "बोस्टन टी पार्टी — सैमुअल एडम्स के नेतृत्व में अमेरिकी क्रांति की तात्कालिक चिंगारी।",
      "fact_en": "Boston Tea Party led by Samuel Adams — immediate spark of American Revolution."
    },
    {
      "tag": "4 July 1776",
      "fact_hi": "थॉमस जेफरसन द्वारा लिखित अमेरिकी स्वतंत्रता का घोषणा पत्र।",
      "fact_en": "American Declaration of Independence drafted by Thomas Jefferson."
    },
    {
      "tag": "1783 / 1787",
      "fact_hi": "पेरिस की संधि (1783) से अमेरिका स्वतंत्र; 1787 में विश्व का प्रथम लिखित संविधान।",
      "fact_en": "Treaty of Paris (1783); world’s first written Constitution framed in 1787."
    },
    {
      "tag": "14 July 1789",
      "fact_hi": "पेरिस में बास्तील के किले का पतन — फ्रांसीसी क्रांति का विस्फोट व राष्ट्रीय दिवस।",
      "fact_en": "Storming of the Bastille in Paris — outbreak of French Revolution & National Day."
    },
    {
      "tag": "26 Aug 1789",
      "fact_hi": "मानव एवं नागरिक अधिकार घोषणा पत्र — स्वतंत्रता, समानता और बंधुत्व।",
      "fact_en": "Declaration of the Rights of Man and Citizen — Liberty, Equality, Fraternity."
    },
    {
      "tag": "1793–1794",
      "fact_hi": "जैकोबिन नेता मैक्सिमिलियन रोबेस्पेयर का \"आतंक का राज्य\" (गिलोटिन)।",
      "fact_en": "Reign of Terror under Jacobin leader Maximilien Robespierre (Guillotine)."
    },
    {
      "tag": "1804 / 1815",
      "fact_hi": "नेपोलियन फ्रांस का सम्राट बना (1804) तथा वाटरलू के युद्ध (1815) में पराजित हुआ।",
      "fact_en": "Napoleon crowned Emperor (1804) and defeated at Waterloo (1815)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "टाइद (Tithe) और टाइल (Taille) कर को आपस में उलट देना।",
      "mistake_en": "Swapping Tithe and Taille taxes in pre-1789 France.",
      "fix_hi": "याद रखें: टाइद = धार्मिक (द से धर्म/चर्च, उपज का 1/10); टाइल = प्रत्यक्ष भूमि/राज्य कर (ल से लैंड/भूमि)।",
      "fix_en": "Mnemonic: Tithe = Tenth to Church (religious); Taille = Direct State tax."
    },
    {
      "mistake_hi": "मोंटेस्क्यू और रूसो की पुस्तकों के नाम बदल देना।",
      "mistake_en": "Mixing up the books of Montesquieu and Rousseau.",
      "fix_hi": "मोंटेस्क्यू = द स्पिरिट ऑफ द लॉज़ (विधि की आत्मा); रूसो = सोशल कॉन्ट्रैक्ट (सामाजिक संविदा)।",
      "fix_en": "Montesquieu = Spirit of the Laws; Rousseau = Social Contract."
    },
    {
      "mistake_hi": "अमेरिकी स्वतंत्रता घोषणा (1776) और पेरिस की संधि (1783) के वर्ष मिला देना।",
      "mistake_en": "Confusing Declaration of Independence (1776) with Treaty of Paris (1783).",
      "fix_hi": "1776 में घोषणा हुई, 1783 में ब्रिटेन ने पेरिस संधि से मान्यता दी और 1789 में जॉर्ज वाशिंगटन राष्ट्रपति बने।",
      "fix_en": "Declared in 1776, Britain recognised it in 1783 (Treaty of Paris), Washington sworn in 1789."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "फ्रांस के तीन एस्टेट, टाइद-टाइल व दार्शनिक",
      "topic_en": "Three Estates, Tithe-Taille & Philosophers",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बास्तील पतन (14 जुलाई 1789) एवं मानवाधिकार घोषणा",
      "topic_en": "Fall of Bastille & Rights of Man",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बोस्टन टी पार्टी (1773) एवं अमेरिकी स्वतंत्रता संग्राम",
      "topic_en": "Boston Tea Party & American Independence",
      "years": [
        "2022",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "रोबेस्पेयर का आतंक का राज्य एवं नेपोलियन बोनापार्ट",
      "topic_en": "Reign of Terror & Napoleon Bonaparte",
      "years": [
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
  'bseb-9-sst-ch1',
  3,
  'विद्यार्थी अमेरिकी स्वतंत्रता संग्राम के कारण व संविधान समझेंगे, फ्रांस के तीन एस्टेट की असमानता का विश्लेषण करेंगे, 1789 की क्रांति के चरण व दार्शनिकों के विचार याद करेंगे तथा 2-अंक व 5-अंक उत्तर स्पष्ट शीर्षकों में लिख सकेंगे।',
  'Students will explain the causes of the American Revolution, analyse France’s Three Estates inequality, trace 1789 revolution milestones and Enlightenment philosophers, and write structured 2M/5M BSEB answers.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "अमेरिकी स्वतंत्रता संग्राम (1773–1789)",
    "phase_en": "American War of Independence (1773–1789)",
    "teacher_action_hi": "स्कूल चंदा-कमिटी के उदाहरण से \"प्रतिनिधित्व नहीं तो कर नहीं\" समझाएँ; बोस्टन टी पार्टी (1773), 4 जुलाई 1776 और 1787 संविधान की समय-रेखा बोर्ड पर लिखें।",
    "teacher_action_en": "Use the school-fee analogy to teach \"No Taxation Without Representation\"; chart 1773, 1776, 1783, and 1787 on the board.",
    "student_check_hi": "पूछें: बोस्टन टी पार्टी किस वर्ष हुई और स्वतंत्रता घोषणा पत्र किसने लिखा?",
    "student_check_en": "Cold-call: In which year did the Boston Tea Party happen and who drafted the Declaration?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "फ्रांस के तीन एस्टेट, कर प्रणाली व दार्शनिक",
    "phase_en": "Three Estates, Taxes & Philosophers",
    "teacher_action_hi": "ब्लैकबोर्ड पर तीन-एस्टेट पिरामिड बनाएँ; टाइद व टाइल में अंतर बताएँ और मोंटेस्क्यू, रूसो व वॉल्टेयर की पुस्तकों का सस्वर अभ्यास कराएँ।",
    "teacher_action_en": "Draw the Three Estates pyramid on the blackboard; contrast Tithe vs Taille and drill Montesquieu, Rousseau, and Voltaire aloud.",
    "student_check_hi": "दो विद्यार्थियों से टाइद व टाइल और \"सामाजिक संविदा\" के लेखक का नाम पूछें।",
    "student_check_en": "Ask two students to differentiate Tithe vs Taille and name the author of Social Contract."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "बास्तील पतन, आतंक का राज्य, नेपोलियन व उत्तर लेखन",
    "phase_en": "Bastille, Reign of Terror, Napoleon & Answer Writing",
    "teacher_action_hi": "14 जुलाई 1789 से 1815 वाटरलू तक का प्रवाह-चित्र समझाएँ और भारतीय संविधान की प्रस्तावना (स्वतंत्रता, समानता, बंधुत्व) से जोड़कर 5-अंक उत्तर का ढाँचा लिखवाएँ।",
    "teacher_action_en": "Trace 14 July 1789 to 1815 Waterloo, connect French ideals to India’s Preamble, and model a 4-heading 5M answer.",
    "student_check_hi": "पूरी कक्षा से 1773 → 1776 → 1789 → 1793 → 1804 → 1815 क्रम में बुलवाएँ।",
    "student_check_en": "Have the class chant 1773 → 1776 → 1789 → 1793 → 1804 → 1815 with events."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "ब्लैकबोर्ड मुख्य तिथियाँ (1773–1815)",
    "heading_en": "Blackboard Master Dates (1773–1815)",
    "points_hi": [
      "16 दिसंबर 1773 — बोस्टन टी पार्टी | 4 जुलाई 1776 — अमेरिकी स्वतंत्रता घोषणा",
      "14 जुलाई 1789 — बास्तील दुर्ग का पतन | 26 अगस्त 1789 — मानवाधिकार घोषणा",
      "1793–1794 — रोबेस्पेयर का आतंक का राज्य (गिलोटिन)",
      "1804 — नेपोलियन सम्राट व नेपोलियन संहिता | 1815 — वाटरलू का युद्ध"
    ],
    "points_en": [
      "16 Dec 1773 — Boston Tea Party | 4 July 1776 — American Declaration",
      "14 July 1789 — Fall of Bastille | 26 Aug 1789 — Rights of Man",
      "1793–1794 — Robespierre’s Reign of Terror (Guillotine)",
      "1804 — Napoleon Emperor & Civil Code | 1815 — Battle of Waterloo"
    ]
  },
  {
    "heading_hi": "दार्शनिक व पुस्तकें + कर कुंजी",
    "heading_en": "Philosophers, Books & Taxes Key",
    "points_hi": [
      "मोंटेस्क्यू — द स्पिरिट ऑफ द लॉज़ (शक्ति पृथक्करण)",
      "रूसो — सोशल कॉन्ट्रैक्ट (सामाजिक संविदा) | थॉमस पेन — कॉमन सेंस",
      "टाइद (Tithe) = चर्च का धार्मिक कर (1/10) | टाइल (Taille) = राज्य का प्रत्यक्ष कर"
    ],
    "points_en": [
      "Montesquieu — Spirit of the Laws (Separation of Powers)",
      "Rousseau — Social Contract | Thomas Paine — Common Sense",
      "Tithe = Church religious tax (1/10) | Taille = Direct State tax"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "एस्टेट्स जनरल मतदान नाट्य (Role Play)",
    "title_en": "Estates General Voting Role Play",
    "materials_hi": "केवल कक्षा के छात्र व 3 कागज़ के कार्ड (प्रथम, द्वितीय, तृतीय एस्टेट)",
    "materials_en": "Classroom students and 3 paper cards (1st, 2nd, 3rd Estate)",
    "steps_hi": "2 छात्रों को प्रथम-द्वितीय एस्टेट बनाएँ और 20 छात्रों को तृतीय एस्टेट। जब 20 छात्रों के समूह को मात्र 1 वोट मिले, तो कक्षा तुरंत समझ जाएगी कि 1789 में विद्रोह क्यों हुआ!",
    "steps_en": "Assign 2 students as 1st/2nd Estates and 20 as 3rd Estate; giving 20 students just 1 group vote lets the whole class feel why 1789 erupted!"
  },
  {
    "title_hi": "जोड़ी मिलान: लेखक और क्रांतिकारी ग्रंथ",
    "title_en": "Pair Match: Authors & Books",
    "materials_hi": "चॉक और ब्लैकबोर्ड की 2 सूचियाँ",
    "materials_en": "Chalk and two blackboard columns",
    "steps_hi": "संकोची छात्रों को जोड़ी में बुलाकर रूसो, मोंटेस्क्यू, थॉमस पेन और थॉमस जेफरसन को उनकी रचनाओं से मिलवाएँ।",
    "steps_en": "Invite shy students in pairs to match Rousseau, Montesquieu, Thomas Paine, and Thomas Jefferson to their works."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "टाइद, टाइल, गिलोटिन और बोस्टन टी पार्टी की 2-2 पंक्तियों में परिभाषा लिखकर याद करें।",
    "task_en": "Write and learn 2-line definitions of Tithe, Taille, Guillotine, and Boston Tea Party."
  },
  {
    "level": "BOARD",
    "task_hi": "फ्रांस के तीन एस्टेट का पिरामिड बनाकर तीनों वर्गों की विशेषताएँ लिखें।",
    "task_en": "Draw the Three Estates pyramid and list the features of each Estate."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "भारतीय संविधान में फ्रांसीसी क्रांति के \"स्वतंत्रता, समानता और बंधुत्व\" के महत्व पर 120 शब्दों का अनुच्छेद लिखें।",
    "task_en": "Write a 120-word paragraph connecting France’s \"Liberty, Equality, Fraternity\" to India’s Constitution."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र समझते हैं कि फ्रांसीसी क्रांति केवल गरीब किसानों ने की थी और अमीर मध्यम वर्ग शामिल नहीं था।",
    "misconception_en": "Students think only poor peasants led the French Revolution without the educated middle class.",
    "correction_hi": "स्पष्ट करें कि तृतीय एस्टेट में वकील, शिक्षक और व्यापारी भी थे, जिन्होंने दार्शनिक विचारों से क्रांति को नेतृत्व दिया।",
    "correction_en": "Clarify that the Third Estate included lawyers, teachers, and merchants who provided ideological leadership."
  },
  {
    "misconception_hi": "छात्र 4 जुलाई 1776 (अमेरिका) और 14 जुलाई 1789 (फ्रांस) की तिथियाँ मिला देते हैं।",
    "misconception_en": "Students mix up 4 July 1776 (USA) and 14 July 1789 (France).",
    "correction_hi": "सीधा सूत्र दें: 4 जुलाई पहले (1776, अमेरिका) और 10 दिन व 13 साल बाद 14 जुलाई (1789, फ्रांस)।",
    "correction_en": "Anchor trick: 4 July came first (1776, USA), followed by 14 July (1789, France)."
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
    '10000031-0001-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Tithe vs Taille', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    '1789 से पहले फ्रांस में "टाइद (Tithe)" और "टाइल (Taille)" कर में क्या अंतर था?',
    'What was the difference between "Tithe" and "Taille" in pre-1789 France?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "फ्रांस के तृतीय एस्टेट द्वारा दिए जाने वाले \"टाइद\" और \"टाइल\" कर क्या थे?",
  "front_en": "What were the \"Tithe\" and \"Taille\" taxes paid by France’s Third Estate?",
  "back_hi": "टाइद (Tithe) चर्च द्वारा वसूला जाने वाला धार्मिक कर था जो कृषि उपज का 1/10वाँ हिस्सा होता था। टाइल (Taille) सीधे राज्य (सरकार) को दिया जाने वाला प्रत्यक्ष भूमि कर था।",
  "back_en": "Tithe was a religious tax collected by the Church equal to 1/10th of agricultural produce. Taille was a direct tax paid directly to the French State.",
  "pronunciation_hi": "ता-इद और ता-इल",
  "mnemonic_hi": "टाइद = धर्म/चर्च का 1/10वाँ; टाइल = राज्य का प्रत्यक्ष भूमि कर!",
  "mnemonic_en": "Tithe = Tenth to Church; Taille = Direct tax to State!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Boston Tea Party', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    'बोस्टन टी पार्टी (1773) क्या थी और इसका अमेरिकी क्रांति से क्या संबंध है?',
    'What was the Boston Tea Party (1773) and how did it spark the American Revolution?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "बोस्टन टी पार्टी कब, किसके नेतृत्व में हुई और इसका महत्व क्या था?",
  "front_en": "When and under whose leadership did the Boston Tea Party occur, and why was it decisive?",
  "back_hi": "16 दिसंबर 1773 को सैमुअल एडम्स के नेतृत्व में अमेरिकी उपनिवेशवादियों ने ब्रिटिश चाय एकाधिकार के विरोध में बोस्टन बंदरगाह पर 340 चाय की पेटियाँ समुद्र में फेंक दीं। यही अमेरिकी स्वतंत्रता संग्राम का तात्कालिक कारण बना।",
  "back_en": "On 16 December 1773, colonists led by Samuel Adams threw 340 chests of British tea into Boston Harbor to protest unfair taxation, becoming the immediate spark of the American War of Independence.",
  "pronunciation_hi": "बॉस-टन टी पार-टी",
  "mnemonic_hi": "16 दिसंबर 1773 + सैमुअल एडम्स = अमेरिकी क्रांति की चिंगारी!",
  "mnemonic_en": "16 Dec 1773 + Samuel Adams = Spark of American Revolution!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Authors & Milestones', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A के ऐतिहासिक व्यक्तित्व/घटना को स्तंभ B के सही तथ्य से मिलाएँ:',
    'Match the historical figures/events in Column A with their exact facts in Column B:',
    NULL, NULL,
    'रूसो ने सामाजिक संविदा लिखी, मोंटेस्क्यू ने विधि की आत्मा, थॉमस पेन ने कॉमन सेंस और जेफरसन ने 1776 घोषणा पत्र।', 'Rousseau wrote Social Contract, Montesquieu Spirit of Laws, Thomas Paine Common Sense, and Jefferson the 1776 Declaration.',
    'रूसो — सोशल कॉन्ट्रैक्ट; मोंटेस्क्यू — द स्पिरिट ऑफ द लॉज़; थॉमस पेन — कॉमन सेंस; थॉमस जेफरसन — अमेरिकी स्वतंत्रता घोषणा पत्र (1776)।', 'Rousseau — Social Contract; Montesquieu — Spirit of the Laws; Thomas Paine — Common Sense; Thomas Jefferson — Declaration of Independence (1776).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक विचारक को उसकी प्रसिद्ध रचना से मिलाएँ",
  "instruction_en": "Match each thinker with their landmark work",
  "pairs": [
    {
      "id": "m1",
      "left_hi": "ज्यां-जैक रूसो",
      "left_en": "Jean-Jacques Rousseau",
      "right_hi": "सोशल कॉन्ट्रैक्ट (सामाजिक संविदा)",
      "right_en": "The Social Contract"
    },
    {
      "id": "m2",
      "left_hi": "मोंटेस्क्यू",
      "left_en": "Montesquieu",
      "right_hi": "द स्पिरिट ऑफ द लॉज़ (विधि की आत्मा)",
      "right_en": "The Spirit of the Laws"
    },
    {
      "id": "m3",
      "left_hi": "थॉमस पेन",
      "left_en": "Thomas Paine",
      "right_hi": "कॉमन सेंस (1776)",
      "right_en": "Common Sense (1776)"
    },
    {
      "id": "m4",
      "left_hi": "थॉमस जेफरसन",
      "left_en": "Thomas Jefferson",
      "right_hi": "अमेरिकी स्वतंत्रता घोषणा पत्र (4 जुलाई 1776)",
      "right_en": "American Declaration of Independence (1776)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Bastille Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'बास्तील के पतन से जुड़ा सही ऐतिहासिक वाक्य क्रम में बनाएँ:',
    'Arrange the tokens in order to form the accurate historical statement on the Bastille:',
    NULL, NULL,
    'तिथि (14 जुलाई 1789), स्थान (पेरिस) और घटना (बास्तील किला) को क्रम में रखें।', 'Order the date (14 July 1789), city (Paris), and event (Bastille demolition).',
    '14 जुलाई 1789 को पेरिस की जनता ने बास्तील का किला ढहा दिया।', 'On 14 July 1789, the citizens of Paris stormed and demolished the Bastille fortress.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर 1789 की क्रांति की शुरुआत का वाक्य बनाएँ",
  "prompt_en": "Order the tokens to state the outbreak of the 1789 French Revolution",
  "grammar_formula": "तिथि + कर्ता + कर्म + क्रिया",
  "tokens": [
    "14 जुलाई 1789 को",
    "पेरिस की जनता ने",
    "बास्तील का किला",
    "ढहा दिया"
  ],
  "distractors": [
    "4 जुलाई 1776 को",
    "बोस्टन में",
    "लंदन का"
  ],
  "correct_sentence": "14 जुलाई 1789 को पेरिस की जनता ने बास्तील का किला ढहा दिया",
  "pronunciation_hi": "चौ-दह जु-लाई स-त्रह सौ न-वा-सी को पे-रिस की जन-ता ने बास-तील का कि-ला ढ-हा दि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch1', 'American Slogan', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'अमेरिकी स्वतंत्रता संग्राम के ऐतिहासिक सिद्धांत वाला शुद्ध वाक्य क्रम में जोड़ें:',
    'Assemble the exact historical statement on the American Revolution principle:',
    NULL, NULL,
    '1776 में थॉमस जेफरसन और 13 उपनिवेशों की घोषणा को याद करें।', 'Recall Thomas Jefferson’s historic announcement on 4 July 1776.',
    '4 जुलाई 1776 को थॉमस जेफरसन ने अमेरिकी स्वतंत्रता की घोषणा लिखी।', 'On 4 July 1776, Thomas Jefferson authored the Declaration of American Independence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "अमेरिकी स्वतंत्रता घोषणा का सटीक ऐतिहासिक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to complete the American Independence declaration fact",
  "grammar_formula": "तिथि + लेखक + दस्तावेज + क्रिया",
  "tokens": [
    "4 जुलाई 1776 को",
    "थॉमस जेफरसन ने",
    "अमेरिकी स्वतंत्रता की",
    "घोषणा लिखी"
  ],
  "distractors": [
    "नेपोलियन ने",
    "1789 को",
    "गिलोटिन की"
  ],
  "correct_sentence": "4 जुलाई 1776 को थॉमस जेफरसन ने अमेरिकी स्वतंत्रता की घोषणा लिखी",
  "pronunciation_hi": "चार जु-लाई स-त्रह सौ छि-ह-त्तर को थॉ-मस जे-फर-सन ने अ-मे-रि-की स्व-तं-त्र-ता की घो-ष-णा लि-खी"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Estates General Voting', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'मई 1789 में एस्टेट्स जनरल की बैठक में तृतीय एस्टेट के प्रतिनिधि के रूप में आप कौन-सी लोकतांत्रिक माँग रखेंगे?',
    'As a Third Estate deputy at the May 1789 Estates General, which democratic demand will you raise?',
    NULL, NULL,
    'रूसो के "सामाजिक संविदा" सिद्धांत को याद करें जिसमें हर सदस्य को समान मताधिकार देने की बात कही गई है।', 'Recall Rousseau’s Social Contract principle granting equal voting weight to every member.',
    'तृतीय एस्टेट के 600 प्रतिनिधियों ने पुरानी "प्रति वर्ग एक वोट" प्रथा का विरोध किया और पूरी सभा में "प्रति व्यक्ति एक वोट" की माँग रखी, ताकि 98% जनता की आवाज़ न दबे।', 'The 600 Third Estate deputies rejected the unfair "one vote per Estate" rule and demanded "one vote per member" across the whole assembly.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "वर्साय महल: एस्टेट्स जनरल बैठक (5 मई 1789)",
  "scene_title_en": "Palace of Versailles: Estates General Meeting (5 May 1789)",
  "prompt_hi": "राजा लुई सोलहवाँ नए कर लगाना चाहता है। प्रथम (300) और द्वितीय (300) एस्टेट मिलकर 2 वोट से तृतीय एस्टेट (600 प्रतिनिधि) को हरा सकते हैं। आपका सही लोकतांत्रिक प्रस्ताव क्या होगा?",
  "prompt_en": "King Louis XVI wants new taxes. Under old rules, 1st (300) + 2nd (300) Estates get 2 group votes and outvote the 3rd Estate (600 deputies). What is your democratic proposal?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "एस्टेट्स जनरल (5 मई 1789) — प्रतिनिधि बनाम पुराने वोट",
    "title_en": "Estates General (5 May 1789) — Deputies vs Old Votes",
    "headers_hi": [
      "वर्ग (Estate)",
      "प्रतिनिधियों की संख्या",
      "पुरानी प्रथा में वोट"
    ],
    "headers_en": [
      "Estate",
      "Number of Deputies",
      "Votes Under Old Rule"
    ],
    "rows": [
      {
        "cells_hi": [
          "प्रथम एस्टेट (पादरी)",
          "300 प्रतिनिधि",
          "1 वोट"
        ],
        "cells_en": [
          "1st Estate (Clergy)",
          "300 deputies",
          "1 vote"
        ]
      },
      {
        "cells_hi": [
          "द्वितीय एस्टेट (कुलीन)",
          "300 प्रतिनिधि",
          "1 वोट"
        ],
        "cells_en": [
          "2nd Estate (Nobility)",
          "300 deputies",
          "1 vote"
        ]
      },
      {
        "cells_hi": [
          "तृतीय एस्टेट (आम जनता)",
          "600 प्रतिनिधि",
          "केवल 1 वोट"
        ],
        "cells_en": [
          "3rd Estate (Commoners)",
          "600 deputies",
          "Only 1 vote"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "संपूर्ण सभा में \"प्रति व्यक्ति एक वोट\" के आधार पर मतदान की माँग करना",
      "label_en": "Demand voting by the entire assembly on a \"one member, one vote\" basis"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "पुरानी वर्ग-वार मतदान प्रणाली स्वीकार कर नए कर मान लेना",
      "label_en": "Accept the old estate-wise vote and agree to extra taxes"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "केवल पादरी वर्ग को अतिरिक्त दो वोट देने का प्रस्ताव रखना",
      "label_en": "Propose giving two extra votes to the Clergy"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "सारे कर केवल किसानों पर ही थोपने का समर्थन करना",
      "label_en": "Support imposing all new taxes solely on peasants"
    }
  ],
  "correct_choice_id": "c1",
  "feedback_correct_hi": "बिलकुल सटीक! रूसो के लोकतांत्रिक सिद्धांत पर आधारित \"प्रति व्यक्ति एक वोट\" की इसी माँग के ठुकराए जाने के बाद 20 जून 1789 को नेशनल असेंबली बनी।",
  "feedback_correct_en": "Spot on! When Louis XVI rejected this Rousseau-inspired \"one member, one vote\" demand, deputies walked out and formed the National Assembly on 20 June 1789.",
  "feedback_wrong_hi": "फिर सोचें: 600 प्रतिनिधियों को मात्र 1 वोट देना अन्याय था — तृतीय एस्टेट ने हर सदस्य के लिए एक समान वोट माँगा था।",
  "feedback_wrong_en": "Think again: Giving 600 deputies only 1 group vote was unfair — the Third Estate demanded one equal vote per individual member."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch1', 'French Revolution Year', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'फ्रांस की राज्यक्रांति किस वर्ष हुई थी?',
    'In which year did the French Revolution break out?',
    $json$[{"key":"A","text_hi":"1789 ई.","text_en":"1789"},{"key":"B","text_hi":"1776 ई.","text_en":"1776"},{"key":"C","text_hi":"1804 ई.","text_en":"1804"},{"key":"D","text_hi":"1815 ई.","text_en":"1815"}]$json$::jsonb, 'A',
    'बास्तील का पतन 14 जुलाई को इसी वर्ष हुआ था।', 'The Storming of the Bastille occurred on 14 July of this year.',
    'फ्रांस की राज्यक्रांति 1789 ई. में लुई सोलहवें के शासनकाल में हुई, जिसकी शुरुआत 14 जुलाई 1789 को बास्तील के पतन से मानी जाती है।', 'The French Revolution broke out in 1789 during Louis XVI’s reign, marked by the Storming of the Bastille on 14 July 1789.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch1', 'American Independence', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    'अमेरिकी स्वतंत्रता संग्राम का तात्कालिक कारण कौन-सी घटना थी?',
    'Which event served as the immediate cause of the American War of Independence?',
    $json$[{"key":"A","text_hi":"बास्तील का पतन","text_en":"Fall of the Bastille"},{"key":"B","text_hi":"बोस्टन टी पार्टी (1773)","text_en":"Boston Tea Party (1773)"},{"key":"C","text_hi":"वाटरलू का युद्ध","text_en":"Battle of Waterloo"},{"key":"D","text_hi":"टेनिस कोर्ट की शपथ","text_en":"Tennis Court Oath"}]$json$::jsonb, 'B',
    '16 दिसंबर 1773 को सैमुअल एडम्स के नेतृत्व में चाय की पेटियाँ समुद्र में फेंकी गईं।', 'On 16 December 1773, Samuel Adams led colonists to dump tea chests into the harbor.',
    '16 दिसंबर 1773 की बोस्टन टी पार्टी के बाद ब्रिटेन ने कठोर दमनकारी कानून बनाए, जिससे अमेरिकी स्वतंत्रता संग्राम भड़क उठा।', 'Following the Boston Tea Party (16 Dec 1773), harsh British punitive laws ignited open war with the 13 colonies.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Three Estates', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    '1789 से पहले फ्रांस में सभी प्रकार के कर (टाइद और टाइल) किस वर्ग को देने पड़ते थे?',
    'Before 1789, which Estate in France had to pay all taxes including Tithe and Taille?',
    $json$[{"key":"A","text_hi":"प्रथम एस्टेट (पादरी)","text_en":"First Estate (Clergy)"},{"key":"B","text_hi":"द्वितीय एस्टेट (कुलीन)","text_en":"Second Estate (Nobility)"},{"key":"C","text_hi":"तृतीय एस्टेट (किसान, मज़दूर व मध्यम वर्ग)","text_en":"Third Estate (Peasants, workers & middle class)"},{"key":"D","text_hi":"केवल राजपरिवार को","text_en":"Only the Royal family"}]$json$::jsonb, 'C',
    'फ्रांस की लगभग 98% आम आबादी इसी वर्ग में थी।', 'Roughly 98% of France’s common population belonged to this Estate.',
    'प्रथम और द्वितीय एस्टेट जन्म से कर-मुक्त थे; सारा कर बोझ केवल तृतीय एस्टेट के कंधों पर था।', 'The Clergy and Nobility enjoyed tax exemptions by birth, placing the entire tax burden solely on the Third Estate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Montesquieu Book', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    '"द स्पिरिट ऑफ द लॉज़" (विधि की आत्मा) नामक पुस्तक की रचना किसने की थी?',
    'Who wrote the famous political treatise "The Spirit of the Laws"?',
    $json$[{"key":"A","text_hi":"ज्यां-जैक रूसो","text_en":"Jean-Jacques Rousseau"},{"key":"B","text_hi":"वॉल्टेयर","text_en":"Voltaire"},{"key":"C","text_hi":"थॉमस पेन","text_en":"Thomas Paine"},{"key":"D","text_hi":"मोंटेस्क्यू","text_en":"Montesquieu"}]$json$::jsonb, 'D',
    'इसी दार्शनिक ने विधायिका, कार्यपालिका और न्यायपालिका के बीच शक्ति पृथक्करण का सिद्धांत दिया।', 'This philosopher proposed separating Legislature, Executive, and Judiciary.',
    'मोंटेस्क्यू ने "द स्पिरिट ऑफ द लॉज़" (1748) में सरकार के तीनों अंगों के बीच शक्ति विभाजन की वकालत की।', 'Montesquieu proposed the Separation of Powers among the three organs of government in "The Spirit of the Laws" (1748).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Reign of Terror', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'फ्रांस में 1793 से 1794 के बीच "आतंक का राज्य" (Reign of Terror) किसके नेतृत्व में चला?',
    'Under whose leadership did the "Reign of Terror" (1793–1794) operate in France?',
    $json$[{"key":"A","text_hi":"मैक्सिमिलियन रोबेस्पेयर","text_en":"Maximilien Robespierre"},{"key":"B","text_hi":"लुई सोलहवाँ","text_en":"Louis XVI"},{"key":"C","text_hi":"जॉर्ज वाशिंगटन","text_en":"George Washington"},{"key":"D","text_hi":"लाफायेत","text_en":"Lafayette"}]$json$::jsonb, 'A',
    'वे जैकोबिन क्लब के प्रमुख नेता थे जिन्होंने गिलोटिन द्वारा कठोर दंड की नीति अपनाई।', 'He led the radical Jacobin Club and used the Guillotine extensively.',
    'जैकोबिन नेता मैक्सिमिलियन रोबेस्पेयर ने 1793–94 में सख्त नियंत्रण और दंड की नीति अपनाई जिसे आतंक का राज्य कहा गया।', 'Jacobin leader Maximilien Robespierre enforced strict control and rapid Guillotine trials during 1793–94.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch1', 'First US President', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2022',
    'संयुक्त राज्य अमेरिका (USA) के प्रथम राष्ट्रपति कौन बने थे?',
    'Who became the first President of the United States of America?',
    $json$[{"key":"A","text_hi":"अब्राहम लिंकन","text_en":"Abraham Lincoln"},{"key":"B","text_hi":"जॉर्ज वाशिंगटन","text_en":"George Washington"},{"key":"C","text_hi":"सैमुअल एडम्स","text_en":"Samuel Adams"},{"key":"D","text_hi":"थॉमस पेन","text_en":"Thomas Paine"}]$json$::jsonb, 'B',
    'उन्होंने अमेरिकी उपनिवेशों की सेना का नेतृत्व किया था और अमेरिका की राजधानी उन्हीं के नाम पर है।', 'He commanded the Continental Army and the US capital is named after him.',
    'अमेरिकी स्वतंत्रता संग्राम के सेनापति जॉर्ज वाशिंगटन 1789 में संयुक्त राज्य अमेरिका के प्रथम राष्ट्रपति बने।', 'Continental Army commander George Washington took office as the first US President in 1789.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Napoleon Waterloo', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'नेपोलियन बोनापार्ट 1804 में फ्रांस का सम्राट बना; उसकी अंतिम पराजय 1815 में किस युद्ध में हुई?',
    'Napoleon became Emperor in 1804; in which 1815 battle did he suffer his final defeat?',
    $json$[{"key":"A","text_hi":"यॉर्कटाउन का युद्ध","text_en":"Battle of Yorktown"},{"key":"B","text_hi":"सेडॉन का युद्ध","text_en":"Battle of Sedan"},{"key":"C","text_hi":"वाटरलू का युद्ध","text_en":"Battle of Waterloo"},{"key":"D","text_hi":"प्लासी का युद्ध","text_en":"Battle of Plassey"}]$json$::jsonb, 'C',
    'बेल्जियम स्थित इस युद्ध के बाद नेपोलियन को सेंट हेलेना द्वीप निर्वासित किया गया।', 'After this battle in Belgium, Napoleon was exiled to St. Helena.',
    '18 जून 1815 को वाटरलू के युद्ध में मित्र राष्ट्रों ने नेपोलियन बोनापार्ट को निर्णायक रूप से पराजित किया।', 'Coalition armies decisively defeated Napoleon Bonaparte at the Battle of Waterloo in June 1815.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Indian Impact', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'फ्रांसीसी क्रांति के विचारों से प्रेरित होकर भारत के किस शासक ने श्रीरंगपट्टनम में "स्वतंत्रता का वृक्ष" लगाया था?',
    'Inspired by the French Revolution, which Indian ruler planted the "Tree of Liberty" at Srirangapatna?',
    $json$[{"key":"A","text_hi":"सिराजुद्दौला","text_en":"Siraj-ud-Daulah"},{"key":"B","text_hi":"मीर कासिम","text_en":"Mir Qasim"},{"key":"C","text_hi":"रंजीत सिंह","text_en":"Ranjit Singh"},{"key":"D","text_hi":"टीपू सुल्तान","text_en":"Tipu Sultan"}]$json$::jsonb, 'D',
    'वे मैसूर के शासक थे और जैकोबिन क्लब के सदस्य भी बने थे।', 'He was the ruler of Mysore who also joined the Jacobin Club.',
    'मैसूर के शासक टीपू सुल्तान ने फ्रांसीसी क्रांति के समर्थन में श्रीरंगपट्टनम में स्वतंत्रता का वृक्ष लगाया और जैकोबिन क्लब की सदस्यता ली।', 'Tipu Sultan of Mysore planted the Tree of Liberty at Srirangapatna and became a member of the Jacobin Club.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Treaty of Paris 1783', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'ब्रिटेन ने किस संधि के द्वारा संयुक्त राज्य अमेरिका की स्वतंत्रता को औपचारिक मान्यता प्रदान की?',
    'Through which treaty did Britain formally recognise the independence of the United States?',
    $json$[{"key":"A","text_hi":"पेरिस की संधि (1783)","text_en":"Treaty of Paris (1783)"},{"key":"B","text_hi":"वर्साय की संधि (1919)","text_en":"Treaty of Versailles (1919)"},{"key":"C","text_hi":"वियना संधि (1815)","text_en":"Congress of Vienna (1815)"},{"key":"D","text_hi":"फ्रैंकफर्ट की संधि (1871)","text_en":"Treaty of Frankfurt (1871)"}]$json$::jsonb, 'A',
    'यह संधि 1781 के यॉर्कटाउन युद्ध के दो वर्ष बाद फ्रांस की राजधानी में हुई थी।', 'Signed in France’s capital two years after the 1781 Battle of Yorktown.',
    '3 सितंबर 1783 की पेरिस संधि द्वारा ब्रिटेन ने 13 अमेरिकी उपनिवेशों की पूर्ण स्वतंत्रता स्वीकार कर ली।', 'By the Treaty of Paris (3 September 1783), Britain formally acknowledged the independence of the 13 American colonies.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch1', 'French Slavery Abolition', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'फ्रांसीसी उपनिवेशों से दास प्रथा का अंतिम रूप से उन्मूलन किस वर्ष किया गया?',
    'In which year was slavery finally and permanently abolished in French colonies?',
    $json$[{"key":"A","text_hi":"1789 ई.","text_en":"1789"},{"key":"B","text_hi":"1848 ई.","text_en":"1848"},{"key":"C","text_hi":"1804 ई.","text_en":"1804"},{"key":"D","text_hi":"1791 ई.","text_en":"1791"}]$json$::jsonb, 'B',
    '1794 में समाप्त होने के बाद नेपोलियन ने इसे फिर शुरू किया था; अंतिम समाप्ति 19वीं सदी के मध्य में हुई।', 'First abolished in 1794 and restored by Napoleon, it ended forever in the mid-19th century.',
    'फ्रांसीसी उपनिवेशों में दास प्रथा को अंतिम रूप से 1848 ई. में समाप्त कर दिया गया।', 'Slavery was permanently abolished across all French colonies in 1848.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Women Rights 1791', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'फ्रांसीसी क्रांति के दौरान 1791 में "महिला एवं नागरिक अधिकार घोषणा पत्र" किस क्रांतिकारी महिला ने तैयार किया था?',
    'Which French revolutionary woman wrote the "Declaration of the Rights of Woman and Citizen" in 1791?',
    $json$[{"key":"A","text_hi":"मेरी एंतोआनेत","text_en":"Marie Antoinette"},{"key":"B","text_hi":"फ्लोरेंस नाइटिंगेल","text_en":"Florence Nightingale"},{"key":"C","text_hi":"ओलंप दे गूज़","text_en":"Olympe de Gouges"},{"key":"D","text_hi":"मैडम क्यूरी","text_en":"Marie Curie"}]$json$::jsonb, 'C',
    'उन्होंने 1791 के संविधान द्वारा महिलाओं को "निष्क्रिय नागरिक" कहे जाने का कड़ा विरोध किया था।', 'She protested the 1791 Constitution’s exclusion of women from active citizenship.',
    'ओलंप दे गूज़ ने 1791 में महिला अधिकार घोषणा पत्र लिखकर महिलाओं के लिए समान राजनीतिक अधिकारों की माँग उठाई।', 'Olympe de Gouges authored the 1791 Declaration of the Rights of Woman demanding equal citizenship for women.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Marseillaise', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'फ्रांस के राष्ट्रगान "मार्सिले (Marseillaise)" के रचनाकार कौन थे?',
    'Who composed "Marseillaise", the national anthem of France?',
    $json$[{"key":"A","text_hi":"ज्यां-जैक रूसो","text_en":"Jean-Jacques Rousseau"},{"key":"B","text_hi":"वॉल्टेयर","text_en":"Voltaire"},{"key":"C","text_hi":"आबे सिये","text_en":"Abbe Sieyes"},{"key":"D","text_hi":"रोजे द लाइल","text_en":"Roget de L’Isle"}]$json$::jsonb, 'D',
    'मार्सिले के स्वयंसेवकों ने 1792 में पेरिस कूच करते समय पहली बार यह देशभक्ति गीत गाया था।', 'Volunteers from Marseilles sang his patriotic song while marching to Paris in 1792.',
    'कवि रोजे द लाइल द्वारा रचित गीत "मार्सिले" आज भी फ्रांस का राष्ट्रगान है।', 'Composed by poet Roget de L’Isle in 1792, "Marseillaise" remains France’s national anthem.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch1', 'Three Estates 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    '1789 की क्रांति से पूर्व फ्रांसीसी समाज के "तीन एस्टेट" कौन-से थे? उनमें क्या असमानता थी?',
    'What were the "Three Estates" of French society before 1789? What inequality existed among them?',
    NULL, NULL,
    'पादरी, कुलीन और तृतीय एस्टेट के नाम तथा कर-व्यवस्था लिखें।', 'Name Clergy, Nobility, and Third Estate along with their tax status.',
    NULL, NULL,
    '1789 से पूर्व फ्रांसीसी समाज तीन वर्गों (एस्टेट) में बँटा था — **प्रथम एस्टेट** (पादरी वर्ग), **द्वितीय एस्टेट** (कुलीन वर्ग) और **तृतीय एस्टेट** (किसान, मज़दूर, कारीगर, वकील व व्यापारी, लगभग 98% जनसंख्या)। प्रथम और द्वितीय एस्टेट जन्म से कर-मुक्त थे, जबकि राज्य का प्रत्यक्ष कर (**टाइल**) और चर्च का धार्मिक कर (**टाइद**) केवल तृतीय एस्टेट को ही चुकाना पड़ता था।', 'Pre-1789 French society was divided into **Three Estates**: the **First Estate** (Clergy), **Second Estate** (Nobility), and **Third Estate** (peasants, workers, merchants, and lawyers — 98% of the population). The First and Second Estates were exempted from taxes by birth, while the Third Estate alone bore all direct (**Taille**) and religious (**Tithe**) taxes.',
    $json$[{"cue_hi":"प्रथम = पादरी, द्वितीय = कुलीन (दोनों कर-मुक्त)","cue_en":"1st = Clergy, 2nd = Nobility (both tax-free)"},{"cue_hi":"तृतीय = 98% जनता (टाइद व टाइल का पूरा बोझ)","cue_en":"3rd = 98% commoners (paid all Tithe & Taille)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"तीनों एस्टेट (पादरी, कुलीन, तृतीय एस्टेट) की सही पहचान","criterion_en":"Correctly names all three Estates"},{"step_no":2,"marks":1,"criterion_hi":"कर-मुक्ति व टाइद-टाइल असमानता का स्पष्ट उल्लेख","criterion_en":"Explains tax exemption vs Tithe/Taille burden"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0001-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch1', 'French Revolution Causes 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    '1789 की फ्रांसीसी क्रांति के प्रमुख कारणों एवं विश्व इतिहास में इसके महत्व का वर्णन करें।',
    'Describe the major causes of the French Revolution of 1789 and its significance in world history.',
    NULL, NULL,
    '4 शीर्षकों में लिखें: (1) राजनीतिक व आर्थिक कारण, (2) सामाजिक असमानता, (3) दार्शनिकों की भूमिका व तात्कालिक घटना, (4) वैश्विक महत्व।', 'Structure under 4 headings: Political/Economic, Social inequality, Philosophers & Bastille, and Global legacy.',
    NULL, NULL,
    '**1. राजनीतिक व आर्थिक कारण:** बूर्बों सम्राट **लुई सोलहवें** का निरंकुश शासन, वर्साय महल की फिजूलखर्ची और अमेरिकी युद्ध में हुए खर्च से फ्रांस का राजकोष खाली हो गया था। 1788–89 की फसल बर्बादी से **जीविका संकट** उत्पन्न हो गया।

**2. सामाजिक असमानता (तीन एस्टेट):** प्रथम (पादरी) और द्वितीय (कुलीन) एस्टेट कर-मुक्त थे, जबकि 98% आबादी वाले तृतीय एस्टेट पर **टाइद** (धार्मिक कर) और **टाइल** (प्रत्यक्ष कर) का असहनीय बोझ था।

**3. बौद्धिक जागरण व तात्कालिक कारण:** **मोंटेस्क्यू** (*विधि की आत्मा*), **रूसो** (*सामाजिक संविदा*) और **वॉल्टेयर** के विचारों ने जनता को जगाया। 5 मई 1789 के एस्टेट्स जनरल में मतदान विवाद के बाद **टेनिस कोर्ट शपथ (20 जून)** और **14 जुलाई 1789 को बास्तील के पतन** से क्रांति फूट पड़ी।

**4. विश्व इतिहास में महत्व:** 26 अगस्त 1789 के मानवाधिकार घोषणा पत्र ने विश्व को **स्वतंत्रता, समानता और बंधुत्व** का मंत्र दिया, यूरोप से सामंतवाद मिटाया और भारत सहित विश्व के लोकतांत्रिक संविधानों को प्रेरित किया।', '**1. Political & Economic Causes:** Autocratic rule of Bourbon King **Louis XVI**, royal extravagance at Versailles, and debt from aiding the American Revolution emptied the French treasury, worsened by the 1788–89 **Subsistence Crisis**.

**2. Social Inequality (Three Estates):** The privileged First (Clergy) and Second (Nobility) Estates paid no taxes, while the Third Estate (98%) shouldered **Tithe** and **Taille** alone.

**3. Philosophers & Immediate Outbreak:** Enlightenment thinkers **Montesquieu** (*Spirit of the Laws*), **Rousseau** (*Social Contract*), and **Voltaire** awakened citizens. The voting deadlock at the Estates General (5 May 1789) led to the **Tennis Court Oath (20 June)** and the **Storming of the Bastille (14 July 1789)**.

**4. Global Significance:** The 26 August 1789 Declaration gifted the world **Liberty, Equality, and Fraternity**, dismantled feudalism across Europe, and inspired democratic constitutions worldwide including India’s Preamble.',
    $json$[{"cue_hi":"लुई XVI का खाली खज़ाना + 1788 जीविका संकट","cue_en":"Louis XVI’s debt + 1788 subsistence crisis"},{"cue_hi":"तीन एस्टेट + टाइद/टाइल असमानता","cue_en":"Three Estates + Tithe/Taille injustice"},{"cue_hi":"मोंटेस्क्यू-रूसो-वॉल्टेयर + 14 जुलाई 1789 बास्तील","cue_en":"Philosophers + 14 July 1789 Bastille"},{"cue_hi":"स्वतंत्रता, समानता और बंधुत्व की विरासत","cue_en":"Legacy of Liberty, Equality, Fraternity"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"राजनीतिक व आर्थिक कारण (लुई XVI, कर्ज़ व जीविका संकट)","criterion_en":"Covers political & economic crisis accurately"},{"step_no":2,"marks":1.25,"criterion_hi":"तीन एस्टेट की सामाजिक व कर असमानता (टाइद-टाइल)","criterion_en":"Explains Three Estates & Tithe/Taille"},{"step_no":3,"marks":1.25,"criterion_hi":"दार्शनिकों की भूमिका, टेनिस कोर्ट व 14 जुलाई बास्तील पतन","criterion_en":"Covers philosophers, Tennis Court & Bastille"},{"step_no":4,"marks":1,"criterion_hi":"मानवाधिकार घोषणा व वैश्विक लोकतांत्रिक महत्व","criterion_en":"Highlights Rights of Man & global legacy"}]$json$::jsonb,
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
-- CHAPTER 2: BSEB-9-SST-CH2 — Nazism, Rise of Hitler & Both World Wars
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch2',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: दोनों विश्व युद्ध, नात्सीवाद एवं संयुक्त राष्ट्र",
  "title_en": "30-Second Mindmap: Both World Wars, Nazism & United Nations",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-2-root",
    "label_hi": "दोनों विश्व युद्ध व नात्सीवाद",
    "label_en": "World Wars & Nazism",
    "subtitle_hi": "1914 से 1945 (संयुक्त राष्ट्र स्थापना तक)",
    "subtitle_en": "1914 to 1945 (Founding of UN)"
  },
  "branches": [
    {
      "id": "sst9-2-b1",
      "label_hi": "1. प्रथम विश्व युद्ध (1914–1918) व वर्साय",
      "label_en": "1. World War I (1914–1918) & Versailles",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-2-b1a",
          "label_hi": "गुप्त संधियाँ: त्रिगुट (जर्मनी-ऑस्ट्रिया-इटली) बनाम त्रिदेशीय (ब्रिटेन-फ्रांस-रूस)",
          "label_en": "Alliances: Triple Alliance vs Triple Entente"
        },
        {
          "id": "sst9-2-b1b",
          "label_hi": "तात्कालिक कारण: 28 जून 1914 सेराजेवो में आर्कड्यूक फ्रांज़ फर्डिनेंड की हत्या",
          "label_en": "Spark: 28 June 1914 assassination of Archduke Franz Ferdinand at Sarajevo"
        },
        {
          "id": "sst9-2-b1c",
          "label_hi": "वर्साय की संधि (28 जून 1919): जर्मनी पर 6 अरब पाउंड हर्जाना; राष्ट्र संघ (1920)",
          "label_en": "Treaty of Versailles (28 June 1919): Harsh war guilt & League of Nations (1920)"
        }
      ]
    },
    {
      "id": "sst9-2-b2",
      "label_hi": "2. वाइमर गणराज्य व हिटलर का उदय (1933)",
      "label_en": "2. Weimar Republic & Rise of Hitler",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-2-b2a",
          "label_hi": "1923 अतिमुद्रास्फीति व 1929 वॉल स्ट्रीट आर्थिक महामंदी से जर्मनी में 60 लाख बेरोज़गार",
          "label_en": "1923 hyperinflation & 1929 Great Depression left 6 million unemployed"
        },
        {
          "id": "sst9-2-b2b",
          "label_hi": "एडोल्फ हिटलर: नात्सी पार्टी (स्वास्तिक), पुस्तक \"मीन कैम्फ\" (मेरा संघर्ष)",
          "label_en": "Adolf Hitler: Nazi Party (Swastika), book \"Mein Kampf\" (My Struggle)"
        },
        {
          "id": "sst9-2-b2c",
          "label_hi": "30 जनवरी 1933 चांसलर; 3 मार्च 1933 विशेषाधिकार अधिनियम से तानाशाही",
          "label_en": "30 Jan 1933 Chancellor; 3 March 1933 Enabling Act established dictatorship"
        }
      ]
    },
    {
      "id": "sst9-2-b3",
      "label_hi": "3. नात्सी विचारधारा व होलोकॉस्ट (महाध्वंस)",
      "label_en": "3. Nazi Ideology & The Holocaust",
      "color": "#7C3AED",
      "children": [
        {
          "id": "sst9-2-b3a",
          "label_hi": "नस्लीय श्रेष्ठता (नॉर्डिक आर्य) व \"लेबेन्सरॉम\" (जीवन-परिधि विस्तार)",
          "label_en": "Racial supremacy (Nordic Aryans) & \"Lebensraum\" (Living space)"
        },
        {
          "id": "sst9-2-b3b",
          "label_hi": "गेस्टापो (गुप्तचर पुलिस), यातना शिविर (ऑशविट्ज़) व 60 लाख यहूदियों का नरसंहार",
          "label_en": "Gestapo secret police, Auschwitz death camps & murder of 6 million Jews"
        },
        {
          "id": "sst9-2-b3c",
          "label_hi": "हिटलर यूथ व युद्ध-प्रचार (गोएबल्स); स्कूलों में नस्लीय शिक्षा",
          "label_en": "Hitler Youth, Goebbels propaganda & racial indoctrination in schools"
        }
      ]
    },
    {
      "id": "sst9-2-b4",
      "label_hi": "4. द्वितीय विश्व युद्ध (1939–45) व संयुक्त राष्ट्र",
      "label_en": "4. World War II (1939–45) & United Nations",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-2-b4a",
          "label_hi": "1 सितंबर 1939 पोलैंड पर जर्मन आक्रमण; धुरी (जर्मनी-इटली-जापान) बनाम मित्र राष्ट्र",
          "label_en": "1 Sept 1939 Poland invasion; Axis (Germany-Italy-Japan) vs Allies"
        },
        {
          "id": "sst9-2-b4b",
          "label_hi": "पर्ल हार्बर (1941), स्टालिनग्राद; हिरोशिमा (6 अगस्त) व नागासाकी (9 अगस्त 1945) परमाणु बम",
          "label_en": "Pearl Harbor (1941), Stalingrad; Hiroshima (6 Aug) & Nagasaki (9 Aug 1945)"
        },
        {
          "id": "sst9-2-b4c",
          "label_hi": "संयुक्त राष्ट्र संघ (UNO) की स्थापना: 24 अक्टूबर 1945 (मुख्यालय: न्यूयॉर्क)",
          "label_en": "United Nations founded: 24 October 1945 (Headquarters: New York)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-2-sec1-ww1",
    "order": 1,
    "heading_hi": "1. प्रथम विश्व युद्ध (1914–1918), वर्साय की संधि एवं राष्ट्र संघ",
    "heading_en": "1. First World War (1914–1918), Treaty of Versailles & League of Nations",
    "analogy_hi": "सोचिए यदि किसी गाँव में दो प्रतिद्वंद्वी गुट पहले से लाठी-डंडे जमा कर गुप्त समझौता कर लें कि \"हमारे एक साथी को छुआ तो पूरा गुट टूट पड़ेगा\", तो एक छोटी-सी चिंगारी पूरे गाँव को आग में झोंक देती है! 1914 के यूरोप में **गुप्त संधियों** का बारूद भरा था और **28 जून 1914 को सेराजेवो** की एक गोली ने पूरा विश्व युद्ध भड़का दिया!",
    "analogy_en": "Imagine two rival groups stockpiling weapons and signing secret pacts promising that an attack on one triggers an all-out fight — a single spark will ignite the entire neighbourhood! Pre-1914 Europe sat on a powder keg of **secret alliances**, and one gunshot at **Sarajevo on 28 June 1914** detonated World War I!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "प्रथम विश्व युद्ध से संयुक्त राष्ट्र तक की महा-समयरेखा (1914–1945)",
      "title_en": "Master Timeline from World War I to the United Nations (1914–1945)",
      "events": [
        {
          "year": "28 June 1914",
          "title_hi": "सेराजेवो हत्याकांड (तात्कालिक कारण)",
          "title_en": "Sarajevo Assassination (Immediate Spark)",
          "detail_hi": "बोस्निया में ऑस्ट्रिया के युवराज फ्रांज़ फर्डिनेंड की हत्या; 28 जुलाई 1914 को प्रथम विश्व युद्ध शुरू।",
          "detail_en": "Archduke Franz Ferdinand of Austria assassinated in Bosnia; WWI began 28 July 1914.",
          "highlight": true
        },
        {
          "year": "11 Nov 1918",
          "title_hi": "प्रथम विश्व युद्ध समाप्त",
          "title_en": "End of First World War",
          "detail_hi": "अमेरिका के प्रवेश (1917) के बाद मित्र राष्ट्रों की विजय; जर्मनी ने आत्मसमर्पण किया।",
          "detail_en": "Allied victory after US entry (1917); Germany signed the Armistice."
        },
        {
          "year": "28 June 1919",
          "title_hi": "वर्साय की कठोर संधि",
          "title_en": "Harsh Treaty of Versailles",
          "detail_hi": "जर्मनी पर युद्ध का पूरा दोष, 6 अरब पाउंड हर्जाना, कोयला-लौह क्षेत्र छिने व सेना 1 लाख सीमित।",
          "detail_en": "War Guilt Clause imposed on Germany: 6 billion pounds reparations, territories lost.",
          "highlight": true
        },
        {
          "year": "10 Jan 1920",
          "title_hi": "राष्ट्र संघ (League of Nations) की स्थापना",
          "title_en": "Founding of League of Nations",
          "detail_hi": "अमेरिकी राष्ट्रपति वुडरो विल्सन के 14 सूत्री प्रस्ताव पर जिनेवा में शांति संस्था बनी।",
          "detail_en": "Peace body set up in Geneva based on US President Woodrow Wilson’s 14 Points."
        },
        {
          "year": "1 Sept 1939",
          "title_hi": "द्वितीय विश्व युद्ध की शुरुआत",
          "title_en": "Outbreak of Second World War",
          "detail_hi": "हिटलर की जर्मन सेना का पोलैंड पर आक्रमण; ब्रिटेन-फ्रांस ने युद्ध घोषित किया।",
          "detail_en": "Hitler’s Germany invaded Poland; Britain and France declared war.",
          "highlight": true
        },
        {
          "year": "24 Oct 1945",
          "title_hi": "संयुक्त राष्ट्र संघ (UNO) की स्थापना",
          "title_en": "Founding of United Nations (UN)",
          "detail_hi": "हिरोशिमा-नागासाकी (अगस्त 1945) के बाद विश्व शांति हेतु न्यूयॉर्क मुख्यालय वाली संस्था बनी।",
          "detail_en": "Founded after Hiroshima-Nagasaki (Aug 1945) to preserve global peace (HQ: New York).",
          "highlight": true
        }
      ]
    },
    "concept_md_hi": "### प्रथम विश्व युद्ध (1914–1918) के मुख्य कारण\n1. **गुप्त संधियाँ (दो खेमे):**\n   - **त्रिगुट / धुरी गुट (Triple Alliance / Central Powers):** जर्मनी, ऑस्ट्रिया-हंगरी और इटली (बाद में तुर्की जुड़ा, इटली मित्र राष्ट्रों में गया)।\n   - **त्रिदेशीय समझौता / मित्र राष्ट्र (Triple Entente / Allies):** ब्रिटेन, फ्रांस और रूस (बाद में 1917 में अमेरिका जुड़ा)।\n2. **साम्राज्यवाद व उग्र राष्ट्रवाद:** एशिया-अफ्रीका के उपनिवेशों पर कब्ज़े की होड़ और शस्त्रीकरण की दौड़।\n3. **तात्कालिक कारण — सेराजेवो कांड (28 जून 1914):** ऑस्ट्रिया के राजकुमार **आर्कड्यूक फ्रांज़ फर्डिनेंड** की बोस्निया की राजधानी सेराजेवो में सर्बियाई उग्रवादी द्वारा हत्या।\n\n### वर्साय की संधि (28 जून 1919) — द्वितीय विश्व युद्ध का बीज\n- इसे **आरोपित शांति (Diktat)** कहा गया क्योंकि जर्मनी को मेज़ पर बोलने का अधिकार नहीं दिया गया।\n- जर्मनी को अपने सारे उपनिवेश, **अल्सास-लॉरेन** (फ्रांस को), 75% लौह भंडार, 26% कोयला भंडार और **राइनलैंड** का सैन्य नियंत्रण खोना पड़ा।\n- जर्मनी पर युद्ध का पूरा अपराध (War Guilt) मढ़कर **6 अरब पाउंड** का हर्जाना थोपा गया।\n- **राष्ट्र संघ (League of Nations, 1920):** अमेरिकी राष्ट्रपति **वुडरो विल्सन** के विचार से **जिनेवा** में स्थापित हुआ, किंतु स्वयं अमेरिका इसका सदस्य नहीं बना और इसके पास अपनी सेना नहीं थी — इसलिए यह द्वितीय विश्व युद्ध न रोक सका।",
    "concept_md_en": "### Causes of the First World War (1914–1918)\n1. **Secret Alliances (Two Rival Blocs):**\n   - **Central Powers (Triple Alliance):** Germany, Austria-Hungary, and Ottoman Empire.\n   - **Allied Powers (Triple Entente):** Britain, France, Russia (joined by the USA in 1917).\n2. **Imperialism, Militarism & Aggressive Nationalism:** Fierce rivalry over colonies in Asia and Africa plus an arms race.\n3. **Immediate Spark — Sarajevo (28 June 1914):** Assassination of Austrian heir **Archduke Franz Ferdinand** in Sarajevo, Bosnia.\n\n### Treaty of Versailles (28 June 1919) — Seeds of WWII\n- Forced on Germany without negotiation: lost overseas colonies, **Alsace-Lorraine** to France, 75% of iron and 26% of coal reserves, and demilitarised the **Rhineland**.\n- Under the **War Guilt Clause**, Germany was forced to pay **6 billion pounds** in reparations.\n- **League of Nations (1920):** Inspired by US President **Woodrow Wilson** and headquartered in **Geneva**, it failed to stop future aggression because the USA never joined and it lacked enforcement power.",
    "exam_tip_hi": "BSEB के 4 सबसे बड़े OMR प्रश्न: **प्रथम विश्व युद्ध कब शुरू हुआ = 1914**, **तात्कालिक कारण = सेराजेवो हत्याकांड**, **वर्साय की संधि = 1919**, **राष्ट्र संघ का मुख्यालय = जिनेवा (1920)**।",
    "exam_tip_en": "Four key BSEB OMR facts: **WWI started = 1914**, **Spark = Sarajevo assassination**, **Treaty of Versailles = 1919**, **League HQ = Geneva (1920)**.",
    "glossary_terms": [
      {
        "term_hi": "वर्साय की संधि (1919)",
        "term_en": "Treaty of Versailles (1919)",
        "pronunciation_hi": "वर-साय की सं-धि",
        "definition_hi": "प्रथम विश्व युद्ध के बाद 28 जून 1919 को मित्र राष्ट्रों द्वारा जर्मनी पर थोपी गई अत्यंत कठोर एवं अपमानजनक शांति संधि।",
        "definition_en": "Harsh peace treaty signed on 28 June 1919 imposing heavy war guilt, territorial losses, and reparations on Germany."
      },
      {
        "term_hi": "राष्ट्र संघ",
        "term_en": "League of Nations",
        "pronunciation_hi": "राष्ट्र सं-घ",
        "definition_hi": "1920 में विश्व शांति बनाए रखने हेतु जिनेवा में स्थापित अंतर्राष्ट्रीय संगठन, जिसकी स्थापना वुडरो विल्सन के प्रयास से हुई।",
        "definition_en": "International peace organisation founded in 1920 at Geneva following Woodrow Wilson’s proposals."
      }
    ],
    "quick_check": {
      "q_hi": "प्रथम विश्व युद्ध का तात्कालिक कारण कौन-सी घटना थी?",
      "q_en": "Which incident was the immediate spark of the First World War?",
      "answer_hi": "28 जून 1914 को सेराजेवो में ऑस्ट्रिया के राजकुमार आर्कड्यूक फ्रांज़ फर्डिनेंड की हत्या।",
      "answer_en": "The assassination of Austrian Archduke Franz Ferdinand at Sarajevo on 28 June 1914."
    }
  },
  {
    "id": "sst9-2-sec2-hitler",
    "order": 2,
    "heading_hi": "2. वाइमर गणराज्य का संकट, 1929 महामंदी एवं एडोल्फ हिटलर का उदय",
    "heading_en": "2. Crisis of Weimar Republic, 1929 Great Depression & Rise of Adolf Hitler",
    "analogy_hi": "सोचिए यदि एक कप चाय या एक पाव-रोटी खरीदने के लिए आपको बोरा भरकर नोट ले जाने पड़ें और शहर के हर तीसरे नौजवान की नौकरी चली जाए! 1923 की **अतिमुद्रास्फीति** और 1929 की **महामंदी** में जर्मनी की ठीक यही हालत थी। निराश जनता के सामने **एडोल्फ हिटलर** ने ज़ोरदार भाषण देकर रोज़गार और गौरव लौटाने का वादा किया और लोकतंत्र का गला घोंटकर तानाशाह बन गया!",
    "analogy_en": "Imagine carrying a cartload of currency notes just to buy a single loaf of bread while millions stand jobless in the streets! That was Germany during the **1923 hyperinflation** and **1929 Great Depression**. Exploiting public despair, **Adolf Hitler** promised jobs and national pride — then dismantled democracy from within!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "जर्मनी में लोकतंत्र से हिटलर की तानाशाही तक का मार्ग (1919–1933)",
      "title_en": "Path from Democracy to Hitler’s Dictatorship in Germany (1919–1933)",
      "direction": "LR",
      "steps": [
        {
          "id": "h1",
          "label_hi": "वाइमर गणराज्य (1919)",
          "label_en": "Weimar Republic (1919)",
          "detail_hi": "वर्साय की संधि पर हस्ताक्षर से जनता में अलोकप्रिय (\"नवंबर के अपराधी\")",
          "detail_en": "Blamed as \"November Criminals\" for signing Versailles",
          "accent": "slate"
        },
        {
          "id": "h2",
          "label_hi": "1929 की आर्थिक महामंदी",
          "label_en": "1929 Great Depression",
          "detail_hi": "वॉल स्ट्रीट क्रैश से अमेरिकी ऋण बंद; 60 लाख जर्मन बेरोज़गार",
          "detail_en": "Wall Street crash cut US loans; 6 million unemployed",
          "accent": "amber"
        },
        {
          "id": "h3",
          "label_hi": "चांसलर नियुक्ति (30 जन 1933)",
          "label_en": "Chancellor (30 Jan 1933)",
          "detail_hi": "राष्ट्रपति हिंडनबर्ग ने सबसे बड़े दल (37%) के नेता हिटलर को चांसलर बनाया",
          "detail_en": "President Hindenburg appointed Nazi leader Hitler Chancellor",
          "accent": "indigo"
        },
        {
          "id": "h4",
          "label_hi": "विशेषाधिकार कानून (3 मार्च 1933)",
          "label_en": "Enabling Act (3 March 1933)",
          "detail_hi": "संसद (राइकस्टैग) निष्क्रिय; सभी अन्य दल प्रतिबंधित — पूर्ण तानाशाही",
          "detail_en": "Sidelined Reichstag & banned rival parties — full dictatorship",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "h1",
          "to": "h2"
        },
        {
          "from": "h2",
          "to": "h3"
        },
        {
          "from": "h3",
          "to": "h4"
        }
      ]
    },
    "concept_md_hi": "### वाइमर गणराज्य की कमजोरियाँ\n- प्रथम विश्व युद्ध के बाद जर्मनी में **वाइमर गणराज्य** (संसद का नाम **राइकस्टैग**) बना। इसके संविधान में दो बड़े दोष थे: (1) **आनुपातिक प्रतिनिधित्व** (जिससे किसी एक दल को बहुमत न मिलता और सरकारें बार-बार गिरतीं) तथा (2) **अनुच्छेद 48** (जो राष्ट्रपति को आपातकाल लगाकर नागरिक अधिकार निलंबित करने की शक्ति देता था)।\n- **1923 का आर्थिक संकट:** हर्जाना न चुकाने पर फ्रांस ने जर्मनी के औद्योगिक **रूर (Ruhr)** क्षेत्र पर कब्ज़ा कर लिया। जर्मनी ने अंधाधुंध नोट छापे जिससे **अतिमुद्रास्फीति** आ गई। बाद में अमेरिका की **डॉवेस योजना** से कुछ राहत मिली, परंतु **अक्टूबर 1929 के वॉल स्ट्रीट एक्सचेंज क्रैश** ने फिर तबाही ला दी।\n\n### एडोल्फ हिटलर और नात्सी पार्टी का उदय\n- जन्म: **20 अप्रैल 1889**, ऑस्ट्रिया। 1919 में **जर्मन वर्कर्स पार्टी** से जुड़ा जिसे बाद में **नेशनल सोशलिस्ट जर्मन वर्कर्स पार्टी (नात्सी पार्टी)** कहा गया। प्रतीक चिह्न: **लाल झंडे पर स्वास्तिक**।\n- जेल में लिखी आत्मकथा: **\"मीन कैम्फ\" (Mein Kampf — मेरा संघर्ष)**, जिसमें उसकी नस्लवादी और विस्तारवादी नीतियाँ दर्ज थीं।\n- **लोकतंत्र का अंत:** **30 जनवरी 1933** को राष्ट्रपति **हिंडनबर्ग** ने हिटलर को **चांसलर** बनाया। फरवरी 1933 में **राइकस्टैग अग्निकांड** के बहाने अग्नि अध्यादेश से नागरिक अधिकार छिने गए और **3 मार्च 1933 के विशेषाधिकार अधिनियम (Enabling Act)** से हिटलर जर्मनी का निर्विरोध तानाशाह (\"फ्यूहरर\") बन गया। अर्थशास्त्री **याल्मार शाख्त** ने राजमार्ग (ऑटोबान) व फोक्सवैगन परियोजनाओं से अर्थव्यवस्था को पुनर्जीवित किया।",
    "concept_md_en": "### Defects of the Weimar Republic\n- Formed after WWI with a parliament called the **Reichstag**, the Weimar Constitution suffered two fatal flaws: **Proportional Representation** (unstable coalitions) and **Article 48** (allowing the President to impose emergency rule by decree).\n- **1923 Hyperinflation & 1929 Depression:** When Germany defaulted on reparations, France occupied the industrial **Ruhr** region. Reckless money printing destroyed the German Mark. US loans under the **Dawes Plan** briefly helped, until the **October 1929 Wall Street Crash** plunged 6 million Germans into unemployment.\n\n### Rise of Adolf Hitler & the Nazi Party\n- Born **20 April 1889** in Austria, Hitler joined the German Workers’ Party in 1919 and renamed it the **National Socialist German Workers’ Party (Nazi Party)** with the **Swastika** emblem.\n- Wrote his manifesto **Mein Kampf (My Struggle)** outlining extreme nationalism and racial hatred.\n- **Destruction of Democracy:** Appointed **Chancellor on 30 January 1933** by President **Hindenburg**. Using the **Reichstag Fire** (Feb 1933) to suspend civil rights, Hitler passed the **Enabling Act (3 March 1933)**, banning all other parties and establishing total dictatorship (*Fuhrer*). Economist **Hjalmar Schacht** led state-funded employment projects like the Autobahn and Volkswagen.",
    "exam_tip_hi": "सुपर-हिट OMR प्रश्न: **जर्मनी की संसद = राइकस्टैग**, **हिटलर की पुस्तक = मीन कैम्फ (मेरा संघर्ष)**, **विशेषाधिकार अधिनियम = 3 मार्च 1933**, **नात्सी पार्टी का चिह्न = स्वास्तिक**।",
    "exam_tip_en": "Guaranteed OMR facts: **German Parliament = Reichstag**, **Hitler’s book = Mein Kampf**, **Enabling Act = 3 March 1933**, **Nazi symbol = Swastika**.",
    "glossary_terms": [
      {
        "term_hi": "वाइमर गणराज्य",
        "term_en": "Weimar Republic",
        "pronunciation_hi": "वा-इ-मर ग-ण-राज्-य",
        "definition_hi": "प्रथम विश्व युद्ध के बाद 1919 में जर्मनी में स्थापित लोकतांत्रिक गणराज्य, जिसका अंत 1933 में हिटलर की तानाशाही से हुआ।",
        "definition_en": "Democratic republic established in Germany in 1919 after WWI, ended by Hitler’s dictatorship in 1933."
      },
      {
        "term_hi": "विशेषाधिकार अधिनियम (1933)",
        "term_en": "Enabling Act (1933)",
        "pronunciation_hi": "वि-शे-षा-धि-कार अ-धि-नि-यम",
        "definition_hi": "3 मार्च 1933 को पारित कानून जिसने हिटलर को संसद को दरकिनार कर अध्यादेशों से शासन करने की असीमित तानाशाही शक्ति दी।",
        "definition_en": "Law passed on 3 March 1933 giving Hitler dictatorial power to rule by decree without Parliament."
      }
    ],
    "quick_check": {
      "q_hi": "एडोल्फ हिटलर द्वारा लिखित प्रसिद्ध पुस्तक का नाम क्या था?",
      "q_en": "What was the title of the famous book written by Adolf Hitler?",
      "answer_hi": "\"मीन कैम्फ\" (Mein Kampf — अर्थ: मेरा संघर्ष)।",
      "answer_en": "\"Mein Kampf\" (meaning \"My Struggle\")."
    }
  },
  {
    "id": "sst9-2-sec3-ideology",
    "order": 3,
    "heading_hi": "3. नात्सी नस्लीय विचारधारा, युवा संगठन एवं महाध्वंस (Holocaust)",
    "heading_en": "3. Nazi Racial Ideology, Youth Organisations & The Holocaust",
    "analogy_hi": "भारतीय संविधान हमें सिखाता है कि हर धर्म, जाति और भाषा के नागरिक बराबर हैं — पर हिटलर का **नात्सीवाद** इसके ठीक उलट एक ज़हरीली सोच थी जिसमें बिना किसी वैज्ञानिक आधार के एक समूह को \"श्रेष्ठ\" और करोड़ों निर्दोष यहूदियों, जिप्सियों व दिव्यांगों को \"अवांछित\" बताकर यातना शिविरों में मार डाला गया। इतिहास हमें यह पाठ इसलिए पढ़ाता है ताकि मानवता फिर कभी ऐसी नफरत न दोहराए!",
    "analogy_en": "Our Indian Constitution teaches that every citizen is equal — **Nazism** was its poisonous opposite: a pseudoscientific hatred that falsely ranked one race supreme and murdered millions of innocent Jews, Gypsies, and disabled citizens in death camps. History preserves this memory so humanity never repeats such cruelty!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "नात्सी शासन के चार स्तंभ (प्रचार, पुलिस, युवा व नस्लवाद)",
      "title_en": "Four Pillars of the Nazi Totalitarian State",
      "caption_hi": "नात्सी राज्य ने शिक्षा, मीडिया, गुप्त पुलिस और यातना शिविरों के ज़रिए पूरे समाज पर शिकंजा कसा।",
      "caption_en": "The Nazi regime controlled society through propaganda, secret police, youth indoctrination, and death camps.",
      "viewBox": "0 0 640 250",
      "elements": [
        {
          "kind": "rect",
          "x": 210,
          "y": 15,
          "width": 220,
          "height": 48,
          "rx": 10,
          "fill": "#991B1B",
          "stroke": "#7F1D1D",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 38,
          "text_hi": "नात्सी तानाशाही (फ्यूहरर)",
          "text_en": "Nazi Dictatorship (Fuhrer)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 54,
          "text_hi": "एक दल · एक नेता · एक साम्राज्य",
          "text_en": "One Party · One Leader · One Reich",
          "fill": "#FECACA",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 240,
          "y1": 63,
          "x2": 88,
          "y2": 112,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 290,
          "y1": 63,
          "x2": 242,
          "y2": 112,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 63,
          "x2": 398,
          "y2": 112,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 400,
          "y1": 63,
          "x2": 552,
          "y2": 112,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 115,
          "width": 140,
          "height": 115,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 88,
          "y": 140,
          "text_hi": "नस्लीय नफरत",
          "text_en": "Racial Hatred",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 88,
          "y": 168,
          "text_hi": "नॉर्डिक आर्य श्रेष्ठता",
          "text_en": "Nordic Aryan myth",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 88,
          "y": 192,
          "text_hi": "लेबेन्सरॉम विस्तार",
          "text_en": "Lebensraum",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 88,
          "y": 214,
          "text_hi": "60 लाख यहूदी हत्या",
          "text_en": "6M Jews murdered",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 172,
          "y": 115,
          "width": 140,
          "height": 115,
          "rx": 8,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 242,
          "y": 140,
          "text_hi": "गुप्त पुलिस दमन",
          "text_en": "Police Terror",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 242,
          "y": 168,
          "text_hi": "गेस्टापो व SS दस्ता",
          "text_en": "Gestapo & SS",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 192,
          "text_hi": "ऑशविट्ज़ गैस चेंबर",
          "text_en": "Auschwitz camps",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 214,
          "text_hi": "बिना मुकदमे बंदी",
          "text_en": "Detention w/o trial",
          "fill": "#DC2626",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 328,
          "y": 115,
          "width": 140,
          "height": 115,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 140,
          "text_hi": "युवा व स्कूल नियंत्रण",
          "text_en": "Youth & Schools",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 168,
          "text_hi": "युंगफोक (10–14 वर्ष)",
          "text_en": "Jungvolk (10–14)",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 192,
          "text_hi": "हिटलर यूथ (14+ वर्ष)",
          "text_en": "Hitler Youth (14+)",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 214,
          "text_hi": "युद्ध व घृणा शिक्षा",
          "text_en": "War indoctrination",
          "fill": "#1E3A8A",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "rect",
          "x": 482,
          "y": 115,
          "width": 140,
          "height": 115,
          "rx": 8,
          "fill": "#EDE9FE",
          "stroke": "#7C3AED",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 552,
          "y": 140,
          "text_hi": "प्रचार की कला",
          "text_en": "Propaganda Art",
          "fill": "#5B21B6",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 168,
          "text_hi": "प्रचार मंत्री गोएबल्स",
          "text_en": "Minister Goebbels",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 552,
          "y": 192,
          "text_hi": "पोस्टर, रेडियो व फिल्म",
          "text_en": "Posters, radio, film",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 552,
          "y": 214,
          "text_hi": "झूठ को सच बनाना",
          "text_en": "Mass manipulation",
          "fill": "#7C3AED",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### नात्सी विश्वदृष्टिकोण के मुख्य सिद्धांत\n1. **नस्लीय पदानुक्रम:** हिटलर ने चार्ल्स डार्विन व हर्बर्ट स्पेंसर के विचारों का दुरुपयोग कर **नॉर्डिक जर्मन आर्यों** को शीर्ष पर और **यहूदियों** को सबसे निचले पायदान पर रखा।\n2. **लेबेन्सरॉम (Lebensraum — जीवन परिधि):** जर्मन लोगों के बसने और संसाधन बढ़ाने के लिए पूर्वी यूरोप (पोलैंड व रूस) के नए भूभाग जीतना।\n3. **सुरक्षा एवं दमन तंत्र:** **गेस्टापो (गुप्तचर राज्य पुलिस)**, **SS (प्रोटेक्शन स्क्वॉड)** और यातना शिविर (Concentration Camps) बनाए गए जहाँ बिना किसी कानूनी प्रक्रिया के विरोधियों को कैद किया जाता था।\n\n### युवा वर्ग, मातृत्व और महाध्वंस (Holocaust)\n- **युवा संगठन:** 10 वर्ष के बच्चों को **युंगफोक (Jungvolk)** और 14 वर्ष की आयु में **हिटलर यूथ (Hitler Youth)** में शामिल होना अनिवार्य था, जहाँ उन्हें युद्ध-पूजा, आक्रामकता और यहूदी-घृणा सिखाई जाती थी।\n- **मातृत्व नीति:** नात्सी राज्य में महिलाओं से केवल शुद्ध आर्य बच्चों को जन्म देने की अपेक्षा थी; 4 बच्चों पर कांस्य, 6 पर रजत और 8 या अधिक बच्चों पर स्वर्ण **मातृत्व सम्मान क्रॉस** दिया जाता था।\n- **होलोकॉस्ट (महाध्वंस):** 1933–1945 के बीच नात्सियों ने बहिष्कार (1933–39), दड़बेबंदी/घेटो (1940–44) और सर्वनाश (1941–45 — ऑशविट्ज़ जैसे गैस चेंबरों) के ज़रिए **60 लाख यहूदियों**, 2 लाख जिप्सियों और लाखों निर्दोष लोगों का क्रूर नरसंहार किया।",
    "concept_md_en": "### Core Pillars of Nazi Worldview\n1. **Racial Hierarchy:** Misusing Charles Darwin and Herbert Spencer, Hitler falsely placed **Nordic German Aryans** at the top and **Jews** as an \"anti-race\".\n2. **Lebensraum (Living Space):** Geopolitical doctrine of conquering Eastern Europe (Poland and USSR) for German settlement and resources.\n3. **Police State:** **Gestapo** (secret state police), **SS** (Protection Squads), and **Concentration Camps** operated completely outside the law.\n\n### Youth, Motherhood & The Holocaust\n- **Youth Indoctrination:** Boys entered **Jungvolk** at age 10 and **Hitler Youth** at age 14 to glorify war, aggression, and hatred of Jews.\n- **Cult of Motherhood:** Women were told their primary role was bearing \"pure Aryan\" children; **Honour Crosses** (Bronze for 4, Silver for 6, Gold for 8+ children) rewarded mothers.\n- **The Holocaust:** Between 1933 and 1945, through exclusion, ghettoisation, and gas chambers such as **Auschwitz**, the Nazi regime systematically murdered **6 million Jews** along with Gypsies, Poles, and disabled citizens.",
    "exam_tip_hi": "दो प्रमुख जर्मन शब्दावली ज़रूर याद रखें: **गेस्टापो = नात्सी गुप्तचर पुलिस**, **लेबेन्सरॉम = जीवन-परिधि (भूभाग विस्तार)**, **होलोकॉस्ट = 60 लाख यहूदियों का नात्सी नरसंहार**।",
    "exam_tip_en": "Memorise these key terms: **Gestapo = Nazi secret police**, **Lebensraum = Living space**, **Holocaust = Mass murder of 6 million Jews**.",
    "glossary_terms": [
      {
        "term_hi": "गेस्टापो",
        "term_en": "Gestapo",
        "pronunciation_hi": "गेस-टा-पो",
        "definition_hi": "नात्सी जर्मनी की कुख्यात गुप्तचर राज्य पुलिस, जिसे बिना अदालत की अनुमति के किसी को भी गिरफ्तार करने और यातना शिविर भेजने का अधिकार था।",
        "definition_en": "Notorious secret state police of Nazi Germany empowered to arrest and send anyone to concentration camps without trial."
      },
      {
        "term_hi": "होलोकॉस्ट (महाध्वंस)",
        "term_en": "The Holocaust",
        "pronunciation_hi": "हो-लो-कॉस्ट",
        "definition_hi": "द्वितीय विश्व युद्ध के दौरान नात्सी शासन द्वारा लगभग 60 लाख यहूदियों और अन्य अवांछित समूहों का सुनियोजित सामूहिक नरसंहार।",
        "definition_en": "Systematic mass killing of 6 million Jews and other targeted communities by Nazi Germany during World War II."
      }
    ],
    "quick_check": {
      "q_hi": "नात्सी जर्मनी में 14 वर्ष की आयु के लड़कों को किस अनिवार्य युवा संगठन में शामिल किया जाता था?",
      "q_en": "Which compulsory youth organisation did 14-year-old boys join in Nazi Germany?",
      "answer_hi": "हिटलर यूथ (Hitler Youth) में (10 वर्ष के बच्चों के लिए युंगफोक था)।",
      "answer_en": "Hitler Youth (while 10-year-olds joined Jungvolk)."
    }
  },
  {
    "id": "sst9-2-sec4-ww2",
    "order": 4,
    "heading_hi": "4. द्वितीय विश्व युद्ध (1939–1945), हिरोशिमा-नागासाकी एवं संयुक्त राष्ट्र संघ (UNO)",
    "heading_en": "4. Second World War (1939–1945), Hiroshima-Nagasaki & United Nations (UN)",
    "analogy_hi": "जब कोई पड़ोसी धीरे-धीरे एक-एक कर दूसरों के खेत की मेड़ तोड़ता रहे और पंचायत शांत बैठी रहे (तुष्टीकरण की नीति), तो उसका हौसला बढ़ता जाता है! ब्रिटेन-फ्रांस के चुप रहने से हिटलर ने ऑस्ट्रिया और चेकोस्लोवाकिया हड़प लिया, और जैसे ही **1 सितंबर 1939 को पोलैंड** पर हमला किया — इतिहास का सबसे विनाशकारी **द्वितीय विश्व युद्ध** छिड़ गया।",
    "analogy_en": "If a neighbour keeps encroaching on fields while the council stays silent (Policy of Appeasement), aggression only grows bolder! After taking Austria and Czechoslovakia unchecked, Hitler’s invasion of **Poland on 1 September 1939** plunged humanity into its deadliest conflict — **World War II**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "प्रथम विश्व युद्ध (1914–18) बनाम द्वितीय विश्व युद्ध (1939–45)",
      "title_en": "First World War (1914–18) vs Second World War (1939–45)",
      "headers_hi": [
        "तुलना का आधार",
        "प्रथम विश्व युद्ध (1914–1918)",
        "द्वितीय विश्व युद्ध (1939–1945)"
      ],
      "headers_en": [
        "Basis of Comparison",
        "World War I (1914–1918)",
        "World War II (1939–1945)"
      ],
      "rows": [
        {
          "cells_hi": [
            "अवधि",
            "28 जुलाई 1914 – 11 नवंबर 1918 (4 वर्ष)",
            "1 सितंबर 1939 – 2 सितंबर 1945 (6 वर्ष)"
          ],
          "cells_en": [
            "Duration",
            "28 July 1914 – 11 Nov 1918 (4 years)",
            "1 Sept 1939 – 2 Sept 1945 (6 years)"
          ]
        },
        {
          "cells_hi": [
            "तात्कालिक कारण",
            "सेराजेवो में आर्कड्यूक फ्रांज़ फर्डिनेंड की हत्या",
            "जर्मनी (हिटलर) द्वारा पोलैंड पर आक्रमण"
          ],
          "cells_en": [
            "Immediate Spark",
            "Assassination of Archduke Franz Ferdinand",
            "German invasion of Poland by Hitler"
          ]
        },
        {
          "cells_hi": [
            "दो प्रमुख गुट",
            "धुरी (जर्मनी-ऑस्ट्रिया-तुर्की) बनाम मित्र (ब्रिटेन-फ्रांस-रूस-USA)",
            "धुरी (जर्मनी-इटली-जापान) बनाम मित्र (ब्रिटेन-फ्रांस-USSR-USA)"
          ],
          "cells_en": [
            "Rival Blocs",
            "Central Powers vs Allied Powers",
            "Axis (Germany-Italy-Japan) vs Allies (UK-France-USSR-USA)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख मोड़ / अंत",
            "1917 में अमेरिका का प्रवेश व वर्साय संधि (1919)",
            "स्टालिनग्राद, हिटलर आत्महत्या (1945), हिरोशिमा-नागासाकी परमाणु बम"
          ],
          "cells_en": [
            "Turning Point / End",
            "US entry (1917) & Treaty of Versailles (1919)",
            "Stalingrad, Hitler’s suicide, Hiroshima-Nagasaki atomic bombs"
          ]
        },
        {
          "cells_hi": [
            "स्थापित शांति संस्था",
            "राष्ट्र संघ (League of Nations — 1920, जिनेवा)",
            "संयुक्त राष्ट्र संघ (UNO — 24 अक्टूबर 1945, न्यूयॉर्क)"
          ],
          "cells_en": [
            "Peace Organisation",
            "League of Nations (1920, Geneva)",
            "United Nations (24 Oct 1945, New York)"
          ]
        }
      ]
    },
    "concept_md_hi": "### द्वितीय विश्व युद्ध (1939–1945) की मुख्य घटनाएँ\n- **प्रमुख गुट:** **धुरी राष्ट्र (Axis Powers)** — जर्मनी (हिटलर), इटली (मुसोलिनी) और जापान (हिरोहितो/तोजो); **मित्र राष्ट्र (Allied Powers)** — ब्रिटेन, फ्रांस, सोवियत संघ (USSR) और अमेरिका (USA)।\n- **हिटलर की ऐतिहासिक भूल (जून 1941):** सोवियत संघ पर आक्रमण। **स्टालिनग्राद के युद्ध** में सोवियत लाल सेना ने जर्मनी को करारी शिकस्त दी।\n- **पर्ल हार्बर (7 दिसंबर 1941):** जापान द्वारा अमेरिकी नौसैनिक अड्डे पर्ल हार्बर पर बमबारी के बाद अमेरिका सीधे युद्ध में कूद पड़ा।\n- **युद्ध का अंत:** 30 अप्रैल 1945 को बर्लिन के बंकर में हिटलर ने आत्महत्या की और मई 1945 में जर्मनी ने आत्मसमर्पण किया। जापान को झुकाने के लिए अमेरिका ने **6 अगस्त 1945 को हिरोशिमा (\"लिटिल बॉय\")** और **9 अगस्त 1945 को नागासाकी (\"फैट मैन\")** पर परमाणु बम गिराए। 2 सितंबर 1945 को जापान के आत्मसमर्पण से युद्ध समाप्त हुआ।\n\n### परिणाम एवं संयुक्त राष्ट्र संघ (UNO)\n- **न्यूरेम्बर्ग ट्रिब्यूनल (1945–46):** मानवता के विरुद्ध अपराधों के लिए नात्सी युद्ध अपराधियों पर मुकदमा चलाया गया।\n- **संयुक्त राष्ट्र संघ (24 अक्टूबर 1945):** विश्व को तीसरे विश्व युद्ध से बचाने हेतु स्थापित (मुख्यालय: **न्यूयॉर्क**, सुरक्षा परिषद के 5 स्थायी सदस्य — USA, रूस, ब्रिटेन, फ्रांस, चीन)।\n- **उपनिवेशवाद का अंत:** युद्ध के बाद ब्रिटेन व फ्रांस कमजोर पड़ गए और भारत (1947) सहित एशिया-अफ्रीका के अनेक देश स्वतंत्र हुए।",
    "concept_md_en": "### Key Milestones of the Second World War (1939–1945)\n- **Rival Alliances:** **Axis Powers** — Germany (Hitler), Italy (Mussolini), Japan; **Allied Powers** — Britain, France, USSR, and USA.\n- **Hitler’s Historic Blunder (June 1941):** Invading the Soviet Union; the Soviet Red Army crushed German forces at the **Battle of Stalingrad**.\n- **Pearl Harbor (7 Dec 1941):** Japan’s surprise attack on the US Pacific naval base brought the United States directly into the war.\n- **End of War:** Hitler committed suicide in Berlin on 30 April 1945 and Germany surrendered in May 1945. The USA dropped atomic bombs on **Hiroshima (6 August 1945)** and **Nagasaki (9 August 1945)**, forcing Japan’s surrender.\n\n### Outcomes & the United Nations (UN)\n- **Nuremberg Tribunal:** Prosecuted top Nazi leaders for crimes against humanity.\n- **United Nations (24 October 1945):** Established with headquarters in **New York** to prevent future world wars.\n- **Decolonisation:** Weakened European empires paved the way for freedom across Asia and Africa, including India in 1947.",
    "exam_tip_hi": "BSEB की 4 पक्की तिथियाँ: **द्वितीय विश्व युद्ध शुरू = 1 सितंबर 1939 (पोलैंड)**, **हिरोशिमा = 6 अगस्त 1945**, **नागासाकी = 9 अगस्त 1945**, **संयुक्त राष्ट्र दिवस = 24 अक्टूबर 1945**।",
    "exam_tip_en": "Four guaranteed BSEB dates: **WWII start = 1 Sept 1939 (Poland)**, **Hiroshima = 6 Aug 1945**, **Nagasaki = 9 Aug 1945**, **UN Day = 24 Oct 1945**.",
    "glossary_terms": [
      {
        "term_hi": "तुष्टीकरण की नीति",
        "term_en": "Policy of Appeasement",
        "pronunciation_hi": "तुष-टी-क-रण की नी-ति",
        "definition_hi": "द्वितीय विश्व युद्ध से पूर्व ब्रिटेन और फ्रांस द्वारा युद्ध टालने के नाम पर हिटलर की अनुचित माँगों को मान लेने की कमजोर नीति।",
        "definition_en": "Pre-WWII policy of Britain and France yielding to Hitler’s aggressive demands in a failed effort to avoid war."
      },
      {
        "term_hi": "न्यूरेम्बर्ग ट्रिब्यूनल",
        "term_en": "Nuremberg Tribunal",
        "pronunciation_hi": "न्यू-रेम-बर्ग ट्रि-ब्यू-नल",
        "definition_hi": "द्वितीय विश्व युद्ध के बाद नात्सी युद्ध अपराधियों पर मानवता के विरुद्ध अपराधों का मुकदमा चलाने हेतु गठित अंतर्राष्ट्रीय सैन्य न्यायालय।",
        "definition_en": "International Military Tribunal set up after WWII to prosecute Nazi leaders for crimes against peace and humanity."
      }
    ],
    "quick_check": {
      "q_hi": "संयुक्त राष्ट्र संघ (UNO) की स्थापना किस तिथि को हुई और इसका मुख्यालय कहाँ है?",
      "q_en": "On which date was the United Nations founded and where is its headquarters?",
      "answer_hi": "24 अक्टूबर 1945 को स्थापना हुई; इसका मुख्यालय न्यूयॉर्क (अमेरिका) में है।",
      "answer_en": "Founded on 24 October 1945; headquartered in New York, USA."
    }
  },
  {
    "id": "sst9-2-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 पुस्तक **इतिहास की दुनिया भाग-1** के पाठ 4 (विश्व युद्धों का इतिहास) और पाठ 5 (नात्सीवाद) के सभी वस्तुनिष्ठ, रिक्तस्थान और प्रश्नोत्तर यहाँ एक साथ तैयार हैं!",
    "analogy_en": "Every objective, fill-in-the-blank, and subjective exercise from SCERT Bihar Class 9 **Itihas Ki Duniya Part-1** Chapters 4 & 5 is compiled cleanly here.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — विश्व युद्ध एवं नात्सीवाद मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — World Wars & Nazism Master Key",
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
            "प्रथम विश्व युद्ध कब आरंभ हुआ?",
            "1914 ई. (28 जुलाई 1914)"
          ],
          "cells_en": [
            "Objective 1",
            "When did the First World War begin?",
            "1914 (28 July 1914)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "प्रथम विश्व युद्ध में किसकी हार हुई?",
            "जर्मनी एवं धुरी (केंद्रीय) राष्ट्रों की"
          ],
          "cells_en": [
            "Objective 2",
            "Who was defeated in World War I?",
            "Germany & Central Powers"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "हिटलर का जन्म कहाँ हुआ था?",
            "ऑस्ट्रिया में (20 अप्रैल 1889)"
          ],
          "cells_en": [
            "Objective 3",
            "Where was Adolf Hitler born?",
            "Austria (20 April 1889)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "नात्सी पार्टी का प्रतीक चिह्न क्या था?",
            "स्वास्तिक"
          ],
          "cells_en": [
            "Objective 4",
            "What was the emblem of the Nazi Party?",
            "Swastika"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "द्वितीय विश्व युद्ध में पहला परमाणु बम कहाँ गिराया गया?",
            "हिरोशिमा पर (6 अगस्त 1945, जापान)"
          ],
          "cells_en": [
            "Objective 5",
            "Where was the first atomic bomb dropped?",
            "Hiroshima (6 August 1945, Japan)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "जर्मनी का प्रमुख औद्योगिक क्षेत्र जिसे फ्रांस ने 1923 में कब्ज़ा किया?",
            "रूर (Ruhr) क्षेत्र"
          ],
          "cells_en": [
            "Objective 6",
            "German industrial region occupied by France in 1923?",
            "Ruhr region"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 1",
            "गुप्त संधियों की प्रणाली की शुरुआत जर्मन चांसलर ______ ने की थी।",
            "बिस्मार्क"
          ],
          "cells_en": [
            "Fill Blank 1",
            "Secret alliance diplomacy was pioneered by German Chancellor ______.",
            "Bismarck"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 2",
            "जर्मनी ने ______ पर आक्रमण कर द्वितीय विश्व युद्ध की शुरुआत की।",
            "पोलैंड (1 सितंबर 1939)"
          ],
          "cells_en": [
            "Fill Blank 2",
            "Germany triggered WWII by invading ______.",
            "Poland (1 September 1939)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु एवं दीर्घ प्रश्नोत्तर\n1. **वर्साय की संधि में ही द्वितीय विश्व युद्ध के बीज छिपे थे — कैसे?**\n   28 जून 1919 की वर्साय संधि में जर्मनी को अकेले युद्ध का दोषी मानकर उसके खनिज प्रदेश छीन लिए गए, सेना 1 लाख तक सीमित कर दी गई और 6 अरब पाउंड का हर्जाना थोपा गया। इस अपमान ने जर्मन जनता में प्रतिशोध की आग भड़काई जिसका लाभ उठाकर हिटलर ने 1939 में द्वितीय विश्व युद्ध छेड़ दिया।\n2. **राष्ट्र संघ (League of Nations) क्यों असफल रहा?**\n   अमेरिका इसका सदस्य नहीं बना, इसके पास आक्रामक देशों को रोकने के लिए अपनी सेना नहीं थी, और ब्रिटेन-फ्रांस ने जापान (मंचूरिया), इटली (इथियोपिया) व हिटलर की आक्रामकता पर तुष्टीकरण की नीति अपनाई।\n3. **वाइमर गणराज्य के सामने क्या समस्याएँ थीं?**\n   वर्साय की संधि का अपमान, 1923 की अतिमुद्रास्फीति, 1929 की आर्थिक महामंदी (60 लाख बेरोज़गार) और संविधान के अनुच्छेद 48 व आनुपातिक प्रतिनिधित्व से उत्पन्न राजनीतिक अस्थिरता।\n4. **नात्सीवाद के प्रमुख सिद्धांत लिखें:** उग्र राष्ट्रवाद, एक नेता (फ्यूहरर) की तानाशाही, वर्साय की संधि का विरोध, नॉर्डिक आर्य नस्ल की श्रेष्ठता, यहूदी-विरोध और लेबेन्सरॉम (भूभाग विस्तार)।",
    "concept_md_en": "### SCERT Bihar Exercises — Short & Long Solutions\n1. **How did the Treaty of Versailles sow the seeds of World War II?**\n   The 28 June 1919 Treaty pinned sole war guilt on Germany, stripped mineral-rich territories, capped its army at 100,000, and demanded 6 billion pounds. Deep German humiliation enabled Hitler to promise revenge and launch WWII in 1939.\n2. **Why did the League of Nations fail?**\n   The USA never joined, the League lacked an independent peacekeeping force, and Britain-France appeased aggression by Japan, Italy, and Nazi Germany.\n3. **Problems faced by the Weimar Republic:**\n   Public anger over Versailles, 1923 hyperinflation, 1929 Great Depression (6 million unemployed), and constitutional instability from Proportional Representation and Article 48.\n4. **Core tenets of Nazism:** Aggressive nationalism, one-leader dictatorship (*Fuhrer*), rejection of Versailles, Aryan racial supremacy, anti-Semitism, and *Lebensraum*.",
    "exam_tip_hi": "याद रखें: **इटली में फासीवाद = मुसोलिनी**, **जर्मनी में नात्सीवाद = हिटलर** — परीक्षा में दोनों के बीच अंतर व समानता अक्सर पूछी जाती है।",
    "exam_tip_en": "Keep clear: **Fascism in Italy = Mussolini**, **Nazism in Germany = Hitler** — both were interwar totalitarian dictatorships.",
    "glossary_terms": [
      {
        "term_hi": "अतिमुद्रास्फीति",
        "term_en": "Hyperinflation",
        "pronunciation_hi": "अ-ति-मु-द्रा-स्फी-ति",
        "definition_hi": "ऐसी स्थिति जब कागज़ी मुद्रा की कीमत लगभग शून्य हो जाए और आवश्यक वस्तुओं के दाम बेहिसाब बढ़ जाएँ (जैसे 1923 के जर्मनी में)।",
        "definition_en": "Situation when prices rise phenomenally high and currency loses virtually all purchasing value (as in 1923 Germany)."
      }
    ],
    "quick_check": {
      "q_hi": "1923 में जर्मनी के किस प्रमुख कोयला-औद्योगिक क्षेत्र पर फ्रांस ने कब्ज़ा कर लिया था?",
      "q_en": "Which major German industrial region did France occupy in 1923?",
      "answer_hi": "रूर (Ruhr) औद्योगिक क्षेत्र पर।",
      "answer_en": "The Ruhr industrial region."
    }
  },
  {
    "id": "sst9-2-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "विश्व युद्धों और नात्सीवाद से कक्षा 9 वार्षिक परीक्षा में हर साल 6 से 10 अंकों के प्रश्न आते हैं — नीचे दिया गया प्रश्न बैंक आपकी 100% तैयारी सुनिश्चित करेगा।",
    "analogy_en": "World Wars and Nazism carry 6 to 10 marks every year in Class 9 annual exams — revising this bank ensures complete mastery.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 2",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 2",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "प्रथम विश्व युद्ध के बाद किस संधि द्वारा जर्मनी को दंडित किया गया?",
            "वर्साय की संधि (28 जून 1919)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which post-WWI treaty harshly punished Germany?",
            "Treaty of Versailles (28 June 1919)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "\"मीन कैम्फ\" (मेरा संघर्ष) किसकी रचना है?",
            "एडोल्फ हिटलर"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Who authored \"Mein Kampf\"?",
            "Adolf Hitler"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "द्वितीय विश्व युद्ध में अमेरिका किस घटना के बाद शामिल हुआ?",
            "पर्ल हार्बर पर जापानी हमला (7 दिसंबर 1941)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which event brought the USA into WWII?",
            "Japanese attack on Pearl Harbor (7 Dec 1941)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "जर्मनी में \"गेस्टापो\" और \"विशेषाधिकार अधिनियम\" क्या थे?",
            "गेस्टापो नात्सी गुप्तचर पुलिस थी; 3 मार्च 1933 के विशेषाधिकार अधिनियम ने हिटलर को पूर्ण तानाशाह बनाया।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "What were Gestapo and the Enabling Act in Germany?",
            "Gestapo was Nazi secret police; Enabling Act (3 Mar 1933) gave Hitler full dictatorship."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "जर्मनी में नात्सीवाद एवं हिटलर के उदय के प्रमुख कारणों की विवेचना करें।",
            "4 शीर्षक: (1) वर्साय का अपमान, (2) 1929 महामंदी व बेरोज़गारी, (3) वाइमर की अस्थिरता, (4) हिटलर का प्रचार व 1933 अधिनियम।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Examine the main causes behind the rise of Nazism & Hitler.",
            "4 headings: Versailles humiliation, 1929 Depression, Weimar flaws, Hitler’s propaganda & 1933 Act."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 परीक्षक टिप्स (विश्व युद्ध एवं नात्सीवाद)\n1. **दोनों विश्व युद्धों में अंतर लिखते समय:** हमेशा **वर्ष (1914–18 बनाम 1939–45)**, **तात्कालिक कारण (सेराजेवो बनाम पोलैंड)**, **गुटों के नाम** और **शांति संस्था (राष्ट्र संघ बनाम संयुक्त राष्ट्र)** की तुलना तालिका बनाएँ।\n2. **नात्सीवाद पर 5-अंक उत्तर:** कभी भी केवल हिटलर की जीवनी न लिखें — स्पष्ट रूप से **वर्साय संधि**, **1929 आर्थिक महामंदी**, **वाइमर गणराज्य की कमजोरी (अनुच्छेद 48)** और **नस्लीय नीति/प्रचार** को चार बिंदुओं में लिखें।",
    "concept_md_en": "### Examiner Scoring Tips (World Wars & Nazism)\n1. **When comparing WWI & WWII:** Always tabulate **years (1914–18 vs 1939–45)**, **immediate sparks (Sarajevo vs Poland)**, **alliances**, and **peace bodies (League vs UN)**.\n2. **For 5-mark Nazism answers:** Go beyond Hitler’s biography — organise under **Treaty of Versailles**, **1929 Great Depression**, **Weimar flaws (Article 48)**, and **propaganda/Enabling Act**.",
    "exam_tip_hi": "हिरोशिमा (**6 अगस्त 1945**) और नागासाकी (**9 अगस्त 1945**) के बीच मात्र 3 दिन का अंतर है — पहले **H** (Hiroshima — 6), फिर **N** (Nagasaki — 9) वर्णमाला क्रम से याद रखें!",
    "exam_tip_en": "Alphabetical trick: **H** (Hiroshima — 6 Aug 1945) comes before **N** (Nagasaki — 9 Aug 1945)!",
    "glossary_terms": [
      {
        "term_hi": "धुरी राष्ट्र",
        "term_en": "Axis Powers",
        "pronunciation_hi": "धु-री राष्ट्र",
        "definition_hi": "द्वितीय विश्व युद्ध में जर्मनी, इटली और जापान का सैन्य गठबंधन, जिसने मित्र राष्ट्रों के विरुद्ध युद्ध लड़ा।",
        "definition_en": "Military alliance of Germany, Italy, and Japan that fought against the Allied Powers in WWII."
      }
    ],
    "quick_check": {
      "q_hi": "द्वितीय विश्व युद्ध में धुरी राष्ट्र (Axis Powers) के तीन प्रमुख देश कौन-से थे?",
      "q_en": "Which three major powers formed the Axis Powers in World War II?",
      "answer_hi": "जर्मनी, इटली और जापान।",
      "answer_en": "Germany, Italy, and Japan."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "28 June 1914",
      "fact_hi": "सेराजेवो में ऑस्ट्रिया के युवराज फ्रांज़ फर्डिनेंड की हत्या — प्रथम विश्व युद्ध का तात्कालिक कारण।",
      "fact_en": "Sarajevo assassination of Archduke Franz Ferdinand — spark of WWI."
    },
    {
      "tag": "28 June 1919",
      "fact_hi": "वर्साय की संधि — जर्मनी पर 6 अरब पाउंड हर्जाना व युद्ध अपराध थोपा गया।",
      "fact_en": "Treaty of Versailles — imposed 6 billion pounds reparations & war guilt on Germany."
    },
    {
      "tag": "1920",
      "fact_hi": "जिनेवा में राष्ट्र संघ (League of Nations) की स्थापना (वुडरो विल्सन)।",
      "fact_en": "League of Nations founded in Geneva (Woodrow Wilson)."
    },
    {
      "tag": "1929",
      "fact_hi": "अमेरिकी वॉल स्ट्रीट क्रैश से विश्वव्यापी आर्थिक महामंदी; जर्मनी में 60 लाख बेरोज़गार।",
      "fact_en": "Wall Street Crash sparked Great Depression; 6 million unemployed in Germany."
    },
    {
      "tag": "30 Jan / 3 Mar 1933",
      "fact_hi": "हिटलर जर्मनी का चांसलर बना तथा विशेषाधिकार अधिनियम (Enabling Act) से तानाशाह बना।",
      "fact_en": "Hitler became Chancellor & seized dictatorial power via Enabling Act."
    },
    {
      "tag": "1 Sept 1939",
      "fact_hi": "जर्मनी का पोलैंड पर आक्रमण — द्वितीय विश्व युद्ध का प्रारंभ।",
      "fact_en": "Germany invaded Poland — outbreak of World War II."
    },
    {
      "tag": "6 & 9 Aug 1945",
      "fact_hi": "अमेरिका द्वारा जापान के हिरोशिमा व नागासाकी पर परमाणु बम गिराए गए।",
      "fact_en": "USA dropped atomic bombs on Hiroshima (6 Aug) and Nagasaki (9 Aug 1945)."
    },
    {
      "tag": "24 Oct 1945",
      "fact_hi": "संयुक्त राष्ट्र संघ (UNO) की स्थापना (मुख्यालय: न्यूयॉर्क)।",
      "fact_en": "United Nations (UN) founded (Headquarters: New York)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "राष्ट्र संघ (1920, जिनेवा) और संयुक्त राष्ट्र संघ (1945, न्यूयॉर्क) को एक ही समझ लेना।",
      "mistake_en": "Confusing the League of Nations (1920, Geneva) with the United Nations (1945, New York).",
      "fix_hi": "प्रथम विश्व युद्ध के बाद = राष्ट्र संघ (1920, जिनेवा); द्वितीय विश्व युद्ध के बाद = संयुक्त राष्ट्र संघ (24 अक्टूबर 1945, न्यूयॉर्क)।",
      "fix_en": "Post-WWI = League of Nations (1920, Geneva); Post-WWII = United Nations (24 Oct 1945, New York)."
    },
    {
      "mistake_hi": "हिटलर का जन्म स्थान जर्मनी लिख देना।",
      "mistake_en": "Writing Germany as Hitler’s birthplace.",
      "fix_hi": "हिटलर का जन्म 20 अप्रैल 1889 को ऑस्ट्रिया में हुआ था; बाद में वह जर्मनी का तानाशाह बना।",
      "fix_en": "Hitler was born in Austria (20 April 1889), though he became Chancellor of Germany."
    },
    {
      "mistake_hi": "प्रथम और द्वितीय विश्व युद्ध के तात्कालिक कारण आपस में बदल देना।",
      "mistake_en": "Swapping immediate causes of WWI and WWII.",
      "fix_hi": "प्रथम विश्व युद्ध (1914) = सेराजेवो हत्याकांड; द्वितीय विश्व युद्ध (1939) = जर्मनी द्वारा पोलैंड पर आक्रमण।",
      "fix_en": "WWI (1914) = Sarajevo assassination; WWII (1939) = German invasion of Poland."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "प्रथम विश्व युद्ध के कारण एवं वर्साय की संधि (1919)",
      "topic_en": "Causes of WWI & Treaty of Versailles",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "जर्मनी में नात्सीवाद एवं हिटलर का उदय (1933)",
      "topic_en": "Rise of Nazism & Hitler (1933)",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "द्वितीय विश्व युद्ध, हिरोशिमा-नागासाकी एवं संयुक्त राष्ट्र (1945)",
      "topic_en": "WWII, Atomic Bombs & UN (1945)",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "नात्सी युवा संगठन, गेस्टापो व होलोकॉस्ट",
      "topic_en": "Hitler Youth, Gestapo & Holocaust",
      "years": [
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
  'bseb-9-sst-ch2',
  3,
  'विद्यार्थी दोनों विश्व युद्धों के कारण-परिणाम की तुलना करेंगे, वर्साय की संधि से हिटलर के उदय की कड़ी समझेंगे, नात्सी नस्लवाद व होलोकॉस्ट के खतरों का विश्लेषण करेंगे तथा संयुक्त राष्ट्र के शांति उद्देश्य को जानेंगे।',
  'Students will compare WWI and WWII, trace how Versailles and the 1929 Depression enabled Hitler’s rise, critique Nazi racial ideology and the Holocaust, and explain the UN’s peace mandate.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्रथम विश्व युद्ध (1914–18), वर्साय व राष्ट्र संघ",
    "phase_en": "World War I, Versailles & League of Nations",
    "teacher_action_hi": "बोर्ड पर त्रिगुट बनाम त्रिदेशीय गुट का चार्ट बनाएँ; सेराजेवो कांड (28 जून 1914) और वर्साय की 4 कठोर शर्तें समझाएँ।",
    "teacher_action_en": "Chart Triple Alliance vs Triple Entente; explain Sarajevo (28 June 1914) and four harsh terms of Versailles.",
    "student_check_hi": "पूछें: वर्साय की संधि कब हुई और राष्ट्र संघ का मुख्यालय कहाँ था?",
    "student_check_en": "Ask: When was Versailles signed and where was the League headquartered?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "वाइमर गणराज्य, महामंदी (1929) व हिटलर का उदय",
    "phase_en": "Weimar Republic, 1929 Depression & Hitler",
    "teacher_action_hi": "1923 अतिमुद्रास्फीति व 1929 महामंदी की कहानी से बताएँ कि कैसे विशेषाधिकार अधिनियम (3 मार्च 1933) ने लोकतंत्र समाप्त किया।",
    "teacher_action_en": "Use 1923 hyperinflation and 1929 unemployment to show how the 3 March 1933 Enabling Act destroyed Weimar democracy.",
    "student_check_hi": "दो छात्रों से हिटलर की पुस्तक, जर्मन संसद का नाम और गेस्टापो का अर्थ पूछें।",
    "student_check_en": "Cold-call two students for Hitler’s book, German parliament’s name, and meaning of Gestapo."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "द्वितीय विश्व युद्ध (1939–45), परमाणु बम व संयुक्त राष्ट्र",
    "phase_en": "World War II, Atomic Bombs & United Nations",
    "teacher_action_hi": "1 सितंबर 1939 (पोलैंड) से 6/9 अगस्त 1945 (हिरोशिमा-नागासाकी) व 24 अक्टूबर 1945 (UNO) तक की तुलनात्मक तालिका लिखवाएँ।",
    "teacher_action_en": "Build the comparison table from 1 Sept 1939 (Poland) to 6/9 Aug 1945 and 24 Oct 1945 (UN).",
    "student_check_hi": "पूरी कक्षा से राष्ट्र संघ (1920) व संयुक्त राष्ट्र (1945) के दो अंतर बुलवाएँ।",
    "student_check_en": "Have the class state two key differences between the League (1920) and UN (1945)."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "दोनों विश्व युद्ध — त्वरित बोर्ड तालिका",
    "heading_en": "Both World Wars — Quick Board Table",
    "points_hi": [
      "WWI (1914–18): सेराजेवो कांड → वर्साय संधि (1919) → राष्ट्र संघ (1920, जिनेवा)",
      "WWII (1939–45): पोलैंड हमला (1 सितं 1939) → हिरोशिमा (6 अग) व नागासाकी (9 अग 1945)",
      "संयुक्त राष्ट्र संघ (UNO): 24 अक्टूबर 1945 (मुख्यालय: न्यूयॉर्क)"
    ],
    "points_en": [
      "WWI (1914–18): Sarajevo → Versailles (1919) → League of Nations (1920, Geneva)",
      "WWII (1939–45): Poland (1 Sept 1939) → Hiroshima (6 Aug) & Nagasaki (9 Aug 1945)",
      "United Nations (UN): 24 October 1945 (Headquarters: New York)"
    ]
  },
  {
    "heading_hi": "नात्सी जर्मनी — परीक्षा की कुंजी",
    "heading_en": "Nazi Germany — Exam Key",
    "points_hi": [
      "जर्मन संसद = राइकस्टैग | हिटलर की पुस्तक = मीन कैम्फ | चिह्न = स्वास्तिक",
      "30 जन 1933 = चांसलर | 3 मार्च 1933 = विशेषाधिकार अधिनियम",
      "गेस्टापो = गुप्तचर पुलिस | लेबेन्सरॉम = जीवन परिधि | होलोकॉस्ट = 60 लाख यहूदी नरसंहार"
    ],
    "points_en": [
      "Parliament = Reichstag | Hitler’s book = Mein Kampf | Symbol = Swastika",
      "30 Jan 1933 = Chancellor | 3 Mar 1933 = Enabling Act",
      "Gestapo = Secret police | Lebensraum = Living space | Holocaust = 6M Jews killed"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "शांति संवाद: \"वर्साय बनाम संयुक्त राष्ट्र\"",
    "title_en": "Peace Debate: \"Versailles vs UN\"",
    "materials_hi": "केवल ब्लैकबोर्ड और छात्र समूह",
    "materials_en": "Blackboard and two student groups",
    "steps_hi": "कक्षा को 2 दलों में बाँटें — पहला दल बताए कि अपमानजनक संधि युद्ध क्यों बढ़ाती है, दूसरा दल बताए कि संयुक्त राष्ट्र जैसे मंच से शांति कैसे बचती है।",
    "steps_en": "Split class into two groups: Group 1 explains why punitive treaties breed revenge, Group 2 explains how the UN preserves peace."
  },
  {
    "title_hi": "तिथि-बज़ खेल (1914–1945)",
    "title_en": "Date-Buzz Game (1914–1945)",
    "materials_hi": "8 तिथि कार्ड: 1914, 1919, 1920, 1929, 1933, 1939, 1941, 1945",
    "materials_en": "8 date cards: 1914, 1919, 1920, 1929, 1933, 1939, 1941, 1945",
    "steps_hi": "शिक्षक एक कार्ड उठाएँ और जोड़ी में छात्र उस वर्ष की सही घटना 5 सेकंड में बोलें।",
    "steps_en": "Teacher flashes one year card; student pairs call out the matching event within 5 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "वर्साय की संधि, गेस्टापो, मीन कैम्फ और संयुक्त राष्ट्र संघ पर 2-2 पंक्तियाँ लिखें।",
    "task_en": "Write 2 lines each on Treaty of Versailles, Gestapo, Mein Kampf, and the United Nations."
  },
  {
    "level": "BOARD",
    "task_hi": "प्रथम विश्व युद्ध और द्वितीय विश्व युद्ध में 4 अंतर तालिका बनाकर लिखें।",
    "task_en": "Write 4 tabular differences between the First and Second World Wars."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"संविधान में समानता और लोकतंत्र की रक्षा क्यों आवश्यक है?\" — नात्सी जर्मनी के सबक से 120 शब्द लिखें।",
    "task_en": "Write 120 words on why constitutional equality and democracy matter, drawing lessons from Nazi Germany."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि हिटलर ने चुनाव में जबरन सेना से कब्ज़ा कर सीधे 1933 में सत्ता हड़पी।",
    "misconception_en": "Students think Hitler seized power via an armed coup in 1933.",
    "correction_hi": "स्पष्ट करें कि 1932 में नात्सी पार्टी चुनाव में सबसे बड़ा दल (37%) बनी, फिर संवैधानिक चांसलर बनकर विशेषाधिकार कानून से लोकतंत्र खत्म किया।",
    "correction_en": "Explain that the Nazis first became the largest elected party (37% in 1932), gained the Chancellorship legally, and then dismantled democracy via the Enabling Act."
  },
  {
    "misconception_hi": "छात्र अमेरिका को प्रथम और द्वितीय दोनों विश्व युद्धों के शुरू से ही शामिल मानते हैं।",
    "misconception_en": "Students assume the USA fought from day one of both World Wars.",
    "correction_hi": "याद कराएँ: अमेरिका WWI में 1917 में और WWII में 7 दिसंबर 1941 (पर्ल हार्बर) के बाद शामिल हुआ।",
    "correction_en": "Remind them: USA joined WWI in 1917 and WWII after Pearl Harbor on 7 December 1941."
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
    '10000031-0002-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Versailles 1919', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'वर्साय की संधि (28 जून 1919) की मुख्य शर्तें क्या थीं?',
    'What were the main terms of the Treaty of Versailles (28 June 1919)?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "वर्साय की संधि कब हुई और इसमें जर्मनी पर कौन-सी कठोर शर्तें थोपी गईं?",
  "front_en": "When was the Treaty of Versailles signed and what harsh terms did it impose on Germany?",
  "back_hi": "28 जून 1919 को मित्र राष्ट्रों ने जर्मनी पर युद्ध का पूरा दोष मढ़ा, 6 अरब पाउंड हर्जाना लगाया, उसके सारे उपनिवेश व 75% लौह-26% कोयला भंडार छीन लिए और सेना 1 लाख तक सीमित कर दी।",
  "back_en": "Signed on 28 June 1919, it forced Germany to accept War Guilt, pay 6 billion pounds reparations, lose all colonies plus 75% iron and 26% coal reserves, and demilitarise the Rhineland.",
  "pronunciation_hi": "वर-साय की सं-धि",
  "mnemonic_hi": "28 जून 1919 = 6 अरब पाउंड हर्जाना + खनिज छिने → WWII का बीज!",
  "mnemonic_en": "28 June 1919 = 6B pounds reparations + lost mines → Seeds of WWII!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Enabling Act 1933', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    '3 मार्च 1933 का विशेषाधिकार अधिनियम (Enabling Act) क्या था?',
    'What was the Enabling Act of 3 March 1933 in Germany?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "3 मार्च 1933 के विशेषाधिकार अधिनियम (Enabling Act) ने जर्मनी में क्या बदला?",
  "front_en": "How did the Enabling Act (3 March 1933) transform Germany?",
  "back_hi": "इस कानून ने संसद (राइकस्टैग) को निष्क्रिय कर हिटलर को अध्यादेशों द्वारा शासन करने की असीमित शक्ति दी, नात्सी पार्टी को छोड़ सभी राजनीतिक दलों व ट्रेड यूनियनों पर प्रतिबंध लगा दिया और तानाशाही स्थापित कर दी।",
  "back_en": "It sidelined Parliament (Reichstag), empowered Hitler to rule by decree, banned all rival political parties and trade unions, and established full Nazi dictatorship.",
  "pronunciation_hi": "वि-शे-षा-धि-कार अ-धि-नि-यम",
  "mnemonic_hi": "30 जनवरी चांसलर → 3 मार्च 1933 विशेषाधिकार कानून = पूर्ण तानाशाही!",
  "mnemonic_en": "30 Jan Chancellor → 3 March 1933 Enabling Act = Full Dictatorship!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch2', 'WW1 WW2 Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A की ऐतिहासिक संस्था/घटना को स्तंभ B के सही वर्ष से मिलाएँ:',
    'Match each historic event or institution in Column A with its exact year in Column B:',
    NULL, NULL,
    'वर्साय 1919, राष्ट्र संघ 1920, विशेषाधिकार कानून 1933 और संयुक्त राष्ट्र संघ 1945 में बना।', 'Versailles 1919, League of Nations 1920, Enabling Act 1933, and United Nations 1945.',
    'वर्साय की संधि — 1919; राष्ट्र संघ — 1920; हिटलर का विशेषाधिकार अधिनियम — 1933; संयुक्त राष्ट्र संघ — 24 अक्टूबर 1945।', 'Treaty of Versailles — 1919; League of Nations — 1920; Enabling Act — 1933; United Nations — 24 October 1945.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक ऐतिहासिक घटना को उसके सही वर्ष से मिलाएँ",
  "instruction_en": "Match each milestone with its exact year",
  "pairs": [
    {
      "id": "w1",
      "left_hi": "वर्साय की संधि",
      "left_en": "Treaty of Versailles",
      "right_hi": "28 जून 1919",
      "right_en": "28 June 1919"
    },
    {
      "id": "w2",
      "left_hi": "राष्ट्र संघ (जिनेवा)",
      "left_en": "League of Nations (Geneva)",
      "right_hi": "1920 ई.",
      "right_en": "1920"
    },
    {
      "id": "w3",
      "left_hi": "विशेषाधिकार अधिनियम (हिटलर)",
      "left_en": "Enabling Act (Hitler)",
      "right_hi": "3 मार्च 1933",
      "right_en": "3 March 1933"
    },
    {
      "id": "w4",
      "left_hi": "संयुक्त राष्ट्र संघ (UNO)",
      "left_en": "United Nations (UN)",
      "right_hi": "24 अक्टूबर 1945",
      "right_en": "24 October 1945"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch2', 'WW2 Outbreak', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'द्वितीय विश्व युद्ध की शुरुआत बताने वाला सटीक वाक्य क्रम में बनाएँ:',
    'Arrange the tokens to form the accurate statement on the outbreak of World War II:',
    NULL, NULL,
    '1 सितंबर 1939 को जर्मनी के किस देश पर आक्रमण से युद्ध शुरू हुआ?', 'Which country did Germany invade on 1 September 1939 to trigger WWII?',
    '1 सितंबर 1939 को जर्मनी ने पोलैंड पर आक्रमण कर द्वितीय विश्व युद्ध शुरू किया।', 'On 1 September 1939, Germany invaded Poland, launching the Second World War.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर द्वितीय विश्व युद्ध के आरंभ का वाक्य बनाएँ",
  "prompt_en": "Order the tokens to state how World War II began",
  "grammar_formula": "तिथि + देश + आक्रमण + परिणाम",
  "tokens": [
    "1 सितंबर 1939 को",
    "जर्मनी ने",
    "पोलैंड पर आक्रमण कर",
    "द्वितीय विश्व युद्ध",
    "शुरू किया"
  ],
  "distractors": [
    "1914 को",
    "सेराजेवो पर",
    "समाप्त किया"
  ],
  "correct_sentence": "1 सितंबर 1939 को जर्मनी ने पोलैंड पर आक्रमण कर द्वितीय विश्व युद्ध शुरू किया",
  "pronunciation_hi": "एक सि-तं-बर उन-नीस सौ उन-ता-लीस को जर-म-नी ने पो-लैंड पर आ-क्र-मण कर द्वि-ती-य विश-व युद्ध शु-रू कि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch2', 'UN Founding', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'संयुक्त राष्ट्र संघ की स्थापना से जुड़ा शुद्ध वाक्य क्रम में जोड़ें:',
    'Assemble the accurate statement on the founding of the United Nations:',
    NULL, NULL,
    '24 अक्टूबर 1945 और विश्व शांति को क्रम में जोड़ें।', 'Connect 24 October 1945 with global peace and the United Nations.',
    'विश्व शांति हेतु 24 अक्टूबर 1945 को संयुक्त राष्ट्र संघ की स्थापना हुई।', 'The United Nations was founded on 24 October 1945 to maintain world peace.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "संयुक्त राष्ट्र संघ की स्थापना का सही ऐतिहासिक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to state the founding of the United Nations",
  "grammar_formula": "उद्देश्य + तिथि + संस्था + क्रिया",
  "tokens": [
    "विश्व शांति हेतु",
    "24 अक्टूबर 1945 को",
    "संयुक्त राष्ट्र संघ की",
    "स्थापना हुई"
  ],
  "distractors": [
    "1920 को",
    "वर्साय संधि की",
    "नात्सी दल की"
  ],
  "correct_sentence": "विश्व शांति हेतु 24 अक्टूबर 1945 को संयुक्त राष्ट्र संघ की स्थापना हुई",
  "pronunciation_hi": "विश-व शां-ति हे-तु चौ-बीस अक-टू-बर उन-नीस सौ पैं-ता-लीस को सं-युक्त राष्ट्र सं-घ की स्था-प-ना हुई"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Peace Diplomacy 1919', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    '1919 के पेरिस शांति सम्मेलन में एक दूरदर्शी शांतिदूत के रूप में आप द्वितीय विश्व युद्ध रोकने हेतु कौन-सा सही सुझाव देंगे?',
    'As a visionary diplomat at the 1919 Paris Peace Conference, which step would best prevent another World War?',
    NULL, NULL,
    'सोचें कि वर्साय की किन गलतियों (अत्यधिक अपमान, हर्जाना व कमजोर राष्ट्र संघ) ने हिटलर को उभारा।', 'Consider which Versailles mistakes (humiliation, crushing reparations, weak League) fueled Hitler’s rise.',
    'यदि 1919 में अपमानजनक दंड के बजाय न्यायपूर्ण शांति समझौता किया जाता और सभी महाशक्तियों (अमेरिका सहित) को सशक्त शांति संगठन में जोड़ा जाता, तो प्रतिशोध की आग न भड़कती।', 'A fair peace settlement without humiliating revenge — backed by an inclusive international peace body with all major powers — would have prevented extremist resentment.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "पेरिस शांति सम्मेलन परिदृश्य (जून 1919)",
  "scene_title_en": "Paris Peace Conference Scenario (June 1919)",
  "prompt_hi": "प्रथम विश्व युद्ध समाप्त हो चुका है। कुछ नेता जर्मनी को पूरी तरह कुचलना चाहते हैं। स्थायी विश्व शांति के लिए सबसे समझदार ऐतिहासिक निर्णय क्या होगा?",
  "prompt_en": "World War I has ended. Some leaders want to crush Germany completely. What is the wisest decision for lasting global peace?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "1919 शांति नीति के संभावित परिणाम",
    "title_en": "Likely Outcomes of 1919 Peace Choices",
    "headers_hi": [
      "नीति का विकल्प",
      "अल्पकालिक प्रभाव",
      "दीर्घकालिक परिणाम"
    ],
    "headers_en": [
      "Policy Option",
      "Short-Term Effect",
      "Long-Term Consequence"
    ],
    "rows": [
      {
        "cells_hi": [
          "कठोर प्रतिशोध (वर्साय)",
          "जर्मनी का अपमान व आर्थिक पतन",
          "उग्र राष्ट्रवाद व द्वितीय विश्व युद्ध"
        ],
        "cells_en": [
          "Harsh revenge (Versailles)",
          "German humiliation & poverty",
          "Extremist rise & World War II"
        ]
      },
      {
        "cells_hi": [
          "न्यायपूर्ण शांति व सशक्त संस्था",
          "लोकतांत्रिक पुनर्निर्माण",
          "स्थायी सहयोग व युद्ध की रोकथाम"
        ],
        "cells_en": [
          "Fair peace & strong League",
          "Democratic recovery",
          "Lasting cooperation & peace"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "जर्मनी पर और अधिक भारी हर्जाना व अपमानजनक शर्तें थोपना",
      "label_en": "Impose even heavier reparations and harsher humiliation on Germany"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "न्यायपूर्ण शांति समझौता करना और अमेरिका सहित सभी देशों को सशक्त शांति संस्था से जोड़ना",
      "label_en": "Sign a fair peace treaty and unite all major powers including the USA in a strong peace body"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "नए गुप्त सैन्य गठबंधन बनाकर हथियारों की दौड़ तेज़ करना",
      "label_en": "Form new secret military alliances and accelerate an arms race"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "बिना किसी अंतर्राष्ट्रीय शांति संस्था के यूरोप को छोड़ देना",
      "label_en": "Leave Europe without any international peace organisation"
    }
  ],
  "correct_choice_id": "c2",
  "feedback_correct_hi": "उत्कृष्ट ऐतिहासिक समझ! इतिहासकार मानते हैं कि न्यायपूर्ण संधि और अमेरिका की भागीदारी वाली सशक्त शांति संस्था 1939 की त्रासदी रोक सकती थी — यही सबक 1945 में संयुक्त राष्ट्र ने अपनाया।",
  "feedback_correct_en": "Excellent historical insight! A fair settlement backed by a strong, inclusive peace organisation could have prevented 1939 — the exact lesson applied when founding the UN in 1945.",
  "feedback_wrong_hi": "फिर सोचें: कठोर अपमान और गुप्त संधियों ने ही 20 साल बाद द्वितीय विश्व युद्ध को जन्म दिया। स्थायी शांति का विकल्प चुनें।",
  "feedback_wrong_en": "Think again: Harsh humiliation and secret alliances directly caused World War II twenty years later. Choose the path of fair, collective peace."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch2', 'WWI Spark', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'प्रथम विश्व युद्ध (1914) का तात्कालिक कारण क्या था?',
    'What was the immediate cause of the First World War (1914)?',
    $json$[{"key":"A","text_hi":"सेराजेवो में ऑस्ट्रिया के राजकुमार फ्रांज़ फर्डिनेंड की हत्या","text_en":"Assassination of Austrian Archduke Franz Ferdinand at Sarajevo"},{"key":"B","text_hi":"जर्मनी का पोलैंड पर आक्रमण","text_en":"German invasion of Poland"},{"key":"C","text_hi":"पर्ल हार्बर पर जापानी बमबारी","text_en":"Japanese bombing of Pearl Harbor"},{"key":"D","text_hi":"बोस्टन टी पार्टी","text_en":"Boston Tea Party"}]$json$::jsonb, 'A',
    'यह घटना 28 जून 1914 को बोस्निया की राजधानी में हुई थी।', 'This incident took place on 28 June 1914 in the capital of Bosnia.',
    '28 जून 1914 को सेराजेवो में आर्कड्यूक फ्रांज़ फर्डिनेंड की हत्या के एक माह बाद ऑस्ट्रिया ने सर्बिया पर हमला कर प्रथम विश्व युद्ध शुरू कर दिया।', 'One month after Archduke Franz Ferdinand’s assassination at Sarajevo on 28 June 1914, Austria attacked Serbia, triggering WWI.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Hitler Birthplace', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    'एडोल्फ हिटलर का जन्म किस देश में हुआ था?',
    'In which country was Adolf Hitler born?',
    $json$[{"key":"A","text_hi":"इटली","text_en":"Italy"},{"key":"B","text_hi":"ऑस्ट्रिया","text_en":"Austria"},{"key":"C","text_hi":"फ्रांस","text_en":"France"},{"key":"D","text_hi":"रूस","text_en":"Russia"}]$json$::jsonb, 'B',
    'जर्मनी का पड़ोसी जर्मन-भाषी देश जहाँ 20 अप्रैल 1889 को उसका जन्म हुआ।', 'Germany’s German-speaking neighbour where he was born on 20 April 1889.',
    'एडोल्फ हिटलर का जन्म 20 अप्रैल 1889 को ऑस्ट्रिया के ब्रौनाउ नगर में हुआ था।', 'Adolf Hitler was born in Braunau, Austria on 20 April 1889.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Mein Kampf', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    '"मीन कैम्फ" (मेरा संघर्ष) किस तानाशाह की आत्मकथा है?',
    '"Mein Kampf" (My Struggle) is the autobiography of which dictator?',
    $json$[{"key":"A","text_hi":"बेनिटो मुसोलिनी","text_en":"Benito Mussolini"},{"key":"B","text_hi":"जोसेफ स्टालिन","text_en":"Joseph Stalin"},{"key":"C","text_hi":"एडोल्फ हिटलर","text_en":"Adolf Hitler"},{"key":"D","text_hi":"नेपोलियन बोनापार्ट","text_en":"Napoleon Bonaparte"}]$json$::jsonb, 'C',
    'नात्सी पार्टी के प्रमुख नेता ने जेल में यह पुस्तक लिखी थी।', 'The leader of Germany’s Nazi Party wrote it while imprisoned.',
    'एडोल्फ हिटलर ने 1924 में जेल में रहते हुए "मीन कैम्फ" लिखी जो नात्सी विचारधारा का आधार बनी।', 'Adolf Hitler wrote "Mein Kampf" in prison in 1924, laying out Nazi racial and expansionist goals.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Atomic Bomb', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    'अमेरिका ने 6 अगस्त 1945 को जापान के किस शहर पर विश्व का पहला परमाणु बम गिराया था?',
    'On which Japanese city did the USA drop the world’s first atomic bomb on 6 August 1945?',
    $json$[{"key":"A","text_hi":"टोक्यो","text_en":"Tokyo"},{"key":"B","text_hi":"नागासाकी","text_en":"Nagasaki"},{"key":"C","text_hi":"ओसाका","text_en":"Osaka"},{"key":"D","text_hi":"हिरोशिमा","text_en":"Hiroshima"}]$json$::jsonb, 'D',
    'पहले 6 अगस्त को यह शहर और फिर 3 दिन बाद 9 अगस्त को नागासाकी निशाना बना।', 'Hit on 6 August, followed three days later by Nagasaki on 9 August.',
    '6 अगस्त 1945 को जापान के हिरोशिमा पर पहला और 9 अगस्त 1945 को नागासाकी पर दूसरा परमाणु बम गिराया गया।', 'The USA dropped the first atomic bomb on Hiroshima (6 August 1945) and the second on Nagasaki (9 August 1945).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch2', 'German Parliament', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'जर्मनी की लोकतांत्रिक संसद को क्या कहा जाता था?',
    'What was the German Parliament called during the Weimar Republic?',
    $json$[{"key":"A","text_hi":"राइकस्टैग (Reichstag)","text_en":"Reichstag"},{"key":"B","text_hi":"ड्यूमा (Duma)","text_en":"Duma"},{"key":"C","text_hi":"डाइट (Diet)","text_en":"Diet"},{"key":"D","text_hi":"कांग्रेस (Congress)","text_en":"Congress"}]$json$::jsonb, 'A',
    'फरवरी 1933 में इसी संसद भवन में रहस्यमयी आग लगी थी।', 'A mysterious fire broke out in this parliament building in February 1933.',
    'जर्मन संसद को राइकस्टैग (Reichstag) कहा जाता था, जबकि ड्यूमा रूस की और डाइट जापान की संसद है।', 'Germany’s parliament was the Reichstag (Duma is Russia’s and Diet is Japan’s).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch2', 'League HQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2022',
    'प्रथम विश्व युद्ध के बाद 1920 में स्थापित "राष्ट्र संघ" (League of Nations) का मुख्यालय कहाँ था?',
    'Where was the headquarters of the League of Nations (1920) located?',
    $json$[{"key":"A","text_hi":"न्यूयॉर्क","text_en":"New York"},{"key":"B","text_hi":"जिनेवा (स्विट्ज़रलैंड)","text_en":"Geneva (Switzerland)"},{"key":"C","text_hi":"पेरिस","text_en":"Paris"},{"key":"D","text_hi":"लंदन","text_en":"London"}]$json$::jsonb, 'B',
    'न्यूयॉर्क में संयुक्त राष्ट्र (1945) का मुख्यालय है, जबकि राष्ट्र संघ (1920) स्विट्ज़रलैंड में था।', 'While the UN (1945) is in New York, the League of Nations (1920) was in Switzerland.',
    'राष्ट्र संघ की स्थापना 10 जनवरी 1920 को हुई थी और इसका मुख्यालय स्विट्ज़रलैंड के जिनेवा शहर में था।', 'The League of Nations was established on 10 January 1920 with headquarters in Geneva, Switzerland.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Gestapo', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'नात्सी जर्मनी में "गेस्टापो (Gestapo)" क्या था?',
    'What was the "Gestapo" in Nazi Germany?',
    $json$[{"key":"A","text_hi":"जर्मनी का उच्चतम न्यायालय","text_en":"Germany’s Supreme Court"},{"key":"B","text_hi":"नात्सी युवा विद्यालय","text_en":"Nazi youth school"},{"key":"C","text_hi":"गुप्तचर राज्य पुलिस","text_en":"Secret state police"},{"key":"D","text_hi":"जर्मन मुद्रा का नाम","text_en":"Name of German currency"}]$json$::jsonb, 'C',
    'हिटलर ने राजनीतिक विरोधियों को बिना मुकदमे पकड़ने हेतु यह विशेष सुरक्षा दस्ता बनाया था।', 'Hitler created this dreaded force to arrest opponents without trial.',
    'गेस्टापो नात्सी शासन की गुप्तचर राज्य पुलिस थी जिसे यातना शिविरों में भेजने की असीमित शक्ति प्राप्त थी।', 'The Gestapo was Nazi Germany’s secret state police exercising extra-constitutional arrest and detention powers.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Great Depression 1929', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    '1929 की विश्वव्यापी आर्थिक महामंदी की शुरुआत किस देश के शेयर बाज़ार (वॉल स्ट्रीट एक्सचेंज) के धराशायी होने से हुई?',
    'The 1929 Great Depression began with the crash of the Wall Street Exchange in which country?',
    $json$[{"key":"A","text_hi":"जर्मनी","text_en":"Germany"},{"key":"B","text_hi":"ब्रिटेन","text_en":"Britain"},{"key":"C","text_hi":"फ्रांस","text_en":"France"},{"key":"D","text_hi":"संयुक्त राज्य अमेरिका (USA)","text_en":"United States of America (USA)"}]$json$::jsonb, 'D',
    'जर्मनी को डॉवेस योजना के तहत कर्ज देने वाला यही देश था; इसके शेयर बाज़ार गिरते ही जर्मनी संकट में डूब गया।', 'This country funded Germany’s recovery via the Dawes Plan before its stock market crashed.',
    'अक्टूबर 1929 में संयुक्त राज्य अमेरिका के वॉल स्ट्रीट शेयर बाज़ार के गिरने से विश्व महामंदी शुरू हुई जिसने जर्मनी की अर्थव्यवस्था को तबाह कर दिया।', 'The crash of the US Wall Street Exchange in October 1929 triggered the Great Depression, devastating Germany’s economy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Axis Powers', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'द्वितीय विश्व युद्ध में "धुरी राष्ट्र" (Axis Powers) में निम्नलिखित में से कौन-से तीन देश शामिल थे?',
    'Which three nations formed the "Axis Powers" during World War II?',
    $json$[{"key":"A","text_hi":"जर्मनी, इटली और जापान","text_en":"Germany, Italy, and Japan"},{"key":"B","text_hi":"ब्रिटेन, फ्रांस और अमेरिका","text_en":"Britain, France, and USA"},{"key":"C","text_hi":"रूस, चीन और भारत","text_en":"Russia, China, and India"},{"key":"D","text_hi":"पोलैंड, बेल्जियम और स्पेन","text_en":"Poland, Belgium, and Spain"}]$json$::jsonb, 'A',
    'हिटलर, मुसोलिनी और सम्राट हिरोहितो के देश एक ही गठबंधन में थे।', 'The nations led by Hitler, Mussolini, and Imperial Japan stood together.',
    'द्वितीय विश्व युद्ध में जर्मनी, इटली और जापान धुरी राष्ट्र थे जबकि ब्रिटेन, फ्रांस, सोवियत संघ और अमेरिका मित्र राष्ट्र थे।', 'Germany, Italy, and Japan formed the Axis Powers against the Allied Powers (UK, France, USSR, USA).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch2', 'UN Day', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'संयुक्त राष्ट्र संघ (UNO) की स्थापना किस तिथि को हुई थी?',
    'On which date was the United Nations Organisation (UN) founded?',
    $json$[{"key":"A","text_hi":"10 जनवरी 1920","text_en":"10 January 1920"},{"key":"B","text_hi":"24 अक्टूबर 1945","text_en":"24 October 1945"},{"key":"C","text_hi":"15 अगस्त 1947","text_en":"15 August 1947"},{"key":"D","text_hi":"28 जून 1919","text_en":"28 June 1919"}]$json$::jsonb, 'B',
    'द्वितीय विश्व युद्ध समाप्त होने के ठीक बाद अक्टूबर 1945 में इसकी स्थापना हुई।', 'Founded right after WWII ended in October 1945.',
    '24 अक्टूबर 1945 को संयुक्त राष्ट्र संघ की स्थापना हुई; इसी कारण प्रतिवर्ष 24 अक्टूबर को संयुक्त राष्ट्र दिवस मनाया जाता है।', 'The United Nations came into existence on 24 October 1945, observed globally as United Nations Day.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Weimar Article 48', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'वाइमर संविधान के किस अनुच्छेद ने राष्ट्रपति को आपातकाल लगाकर नागरिक अधिकार निलंबित करने की शक्ति दी थी?',
    'Which article of the Weimar Constitution gave the President power to impose emergency and suspend civil rights?',
    $json$[{"key":"A","text_hi":"अनुच्छेद 14","text_en":"Article 14"},{"key":"B","text_hi":"अनुच्छेद 32","text_en":"Article 32"},{"key":"C","text_hi":"अनुच्छेद 48","text_en":"Article 48"},{"key":"D","text_hi":"अनुच्छेद 370","text_en":"Article 370"}]$json$::jsonb, 'C',
    'इस संवैधानिक कमजोरी का दुरुपयोग कर जर्मनी में लोकतंत्र को कुचला गया।', 'This constitutional flaw enabled rule by decree without parliamentary consent.',
    'वाइमर संविधान के अनुच्छेद 48 के अंतर्गत राष्ट्रपति को आपातकाल लागू करने, नागरिक अधिकार निलंबित करने और अध्यादेश से शासन करने का अधिकार था।', 'Article 48 of the Weimar Constitution allowed the President to declare emergencies, suspend civil rights, and rule by decree.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Lebensraum', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'हिटलर की भू-राजनीतिक अवधारणा "लेबेन्सरॉम (Lebensraum)" का क्या अर्थ था?',
    'What did Hitler’s geopolitical concept of "Lebensraum" mean?',
    $json$[{"key":"A","text_hi":"अंतर्राष्ट्रीय शांति समझौता","text_en":"International peace treaty"},{"key":"B","text_hi":"संसदीय लोकतंत्र की रक्षा","text_en":"Protection of parliamentary democracy"},{"key":"C","text_hi":"धार्मिक सहिष्णुता नीति","text_en":"Policy of religious tolerance"},{"key":"D","text_hi":"जर्मन निवास हेतु नए भूभागों (जीवन-परिधि) का विस्तार","text_en":"Living space — acquiring new territories for German settlement"}]$json$::jsonb, 'D',
    'इसी विचार के नाम पर हिटलर ने पूर्व की ओर पोलैंड व रूस पर आक्रमण किया।', 'Hitler used this concept to justify conquering Poland and Eastern Europe.',
    'लेबेन्सरॉम (जीवन-परिधि) से तात्पर्य था कि जर्मनी के निवासियों और संसाधनों के लिए पूर्वी यूरोप के नए क्षेत्रों पर कब्ज़ा किया जाए।', 'Lebensraum ("living space") meant expanding German territory eastward into Poland and Russia for German settlement and resources.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Versailles 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    '"वर्साय की संधि (1919) में ही द्वितीय विश्व युद्ध के बीज छिपे थे।" दो मुख्य कारण लिखकर स्पष्ट करें।',
    '"The Treaty of Versailles (1919) sowed the seeds of World War II." Explain with two clear reasons.',
    NULL, NULL,
    'जर्मनी पर युद्ध दोष, 6 अरब पाउंड हर्जाना और खनिज प्रदेश छीने जाने से उपजे प्रतिशोध का उल्लेख करें।', 'Mention War Guilt, 6 billion pounds reparations, loss of territory, and resulting desire for revenge.',
    NULL, NULL,
    '28 जून 1919 की वर्साय संधि अत्यंत कठोर और एकतरफा थी: (1) इसमें युद्ध का पूरा दोष अकेले जर्मनी पर मढ़कर **6 अरब पाउंड** का भारी हर्जाना थोपा गया और उसके 75% लौह व 26% कोयला भंडार छीन लिए गए। (2) जर्मनी की सेना 1 लाख तक सीमित कर उसे अपमानित किया गया। इसी राष्ट्रीय अपमान और आर्थिक बदहाली का लाभ उठाकर **एडोल्फ हिटलर** ने प्रतिशोध का नारा दिया और 1939 में द्वितीय विश्व युद्ध छेड़ दिया।', 'The Treaty of Versailles (28 June 1919) was excessively punitive: (1) Under the War Guilt Clause, Germany was forced to pay **6 billion pounds** in reparations and stripped of 75% of its iron and 26% of its coal reserves. (2) Capping its army humiliated German citizens, creating deep resentment that **Adolf Hitler** exploited to ignite World War II in 1939.',
    $json$[{"cue_hi":"युद्ध अपराध (War Guilt) + 6 अरब पाउंड हर्जाना + खनिज प्रदेश छिने","cue_en":"War Guilt + 6B pounds reparations + mineral loss"},{"cue_hi":"अपमान व प्रतिशोध की भावना → हिटलर का उदय व 1939 युद्ध","cue_en":"National humiliation → Hitler’s rise & 1939 war"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वर्साय की दो कठोर शर्तें (हर्जाना, प्रदेश व सेना कटौती)","criterion_en":"States two harsh Versailles terms accurately"},{"step_no":2,"marks":1,"criterion_hi":"अपमान से हिटलर के उदय व द्वितीय विश्व युद्ध का संबंध","criterion_en":"Links German humiliation to Hitler and WWII"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0002-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch2', 'Rise of Nazism 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'जर्मनी में नात्सीवाद एवं एडोल्फ हिटलर के उदय के प्रमुख कारणों तथा इसके दुष्परिणामों का वर्णन करें।',
    'Describe the main causes behind the rise of Nazism and Adolf Hitler in Germany and its devastating consequences.',
    NULL, NULL,
    '4 शीर्षकों में लिखें: (1) वर्साय की संधि का अपमान, (2) 1929 आर्थिक महामंदी, (3) वाइमर गणराज्य की कमजोरियाँ, (4) हिटलर का प्रचार, तानाशाही व होलोकॉस्ट/WWII।', 'Organise into 4 headings: Versailles humiliation, 1929 Depression, Weimar flaws, and Hitler’s dictatorship/Holocaust/WWII.',
    NULL, NULL,
    '**1. वर्साय की अपमानजनक संधि (1919):** मित्र राष्ट्रों द्वारा जर्मनी पर थोपी गई कठोर शर्तों (6 अरब पाउंड हर्जाना, अल्सास-लॉरेन व उपनिवेशों की हानि) से जनता में भारी आक्रोश था।

**2. आर्थिक संकट व 1929 की महामंदी:** 1923 की अतिमुद्रास्फीति और 1929 के अमेरिकी वॉल स्ट्रीट क्रैश से जर्मनी में 60 लाख लोग बेरोज़गार हो गए, कारखाने बंद पड़ गए और मध्यम वर्ग बर्बाद हो गया।

**3. वाइमर गणराज्य की राजनीतिक अस्थिरता:** आनुपातिक प्रतिनिधित्व के कारण बार-बार सरकारें गिरती रहीं और **अनुच्छेद 48** के दुरुपयोग से जनता का लोकतंत्र से विश्वास उठ गया।

**4. हिटलर का प्रचार व विनाशकारी परिणाम:** ओजस्वी भाषणों से रोज़गार व गौरव का वादा कर हिटलर **30 जनवरी 1933** को चांसलर बना और **3 मार्च 1933 के विशेषाधिकार अधिनियम** से तानाशाह बन गया। इसके दुष्परिणामस्वरूप **गेस्टापो** का आतंक फैला, **होलोकॉस्ट** में 60 लाख यहूदियों का नरसंहार हुआ और 1 सितंबर 1939 को **द्वितीय विश्व युद्ध** भड़क उठा।', '**1. Humiliation of Versailles (1919):** Stripping Germany of territories, colonies, military strength, and imposing 6 billion pounds reparations stirred intense national bitterness.

**2. Economic Collapse & 1929 Great Depression:** After the 1923 hyperinflation, the 1929 Wall Street Crash cut US loans, throwing 6 million Germans out of work and ruining small businesses.

**3. Defects of the Weimar Republic:** Proportional representation bred unstable coalitions while **Article 48** normalised rule by decree, eroding faith in democracy.

**4. Hitler’s Propaganda & Tragic Consequences:** Promising jobs and national revival, Hitler became Chancellor (**30 Jan 1933**) and dictator via the **Enabling Act (3 March 1933)**. His regime unleashed **Gestapo** terror, murdered 6 million Jews in the **Holocaust**, and dragged humanity into **World War II (1939–1945)**.',
    $json$[{"cue_hi":"वर्साय संधि (1919) का राष्ट्रीय अपमान","cue_en":"National humiliation of Versailles (1919)"},{"cue_hi":"1923 अतिमुद्रास्फीति + 1929 महामंदी (60 लाख बेरोज़गार)","cue_en":"1923 hyperinflation + 1929 Depression (6M jobless)"},{"cue_hi":"वाइमर अस्थिरता व अनुच्छेद 48","cue_en":"Weimar instability & Article 48"},{"cue_hi":"1933 विशेषाधिकार कानून → होलोकॉस्ट व WWII","cue_en":"1933 Enabling Act → Holocaust & WWII"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"वर्साय की संधि का अपमान व प्रतिशोध की पृष्ठभूमि","criterion_en":"Explains Treaty of Versailles resentment"},{"step_no":2,"marks":1.25,"criterion_hi":"1923 अतिमुद्रास्फीति व 1929 महामंदी का आर्थिक प्रभाव","criterion_en":"Covers 1923 & 1929 economic crises"},{"step_no":3,"marks":1.25,"criterion_hi":"वाइमर गणराज्य की कमजोरियाँ व 1933 विशेषाधिकार कानून","criterion_en":"Explains Weimar flaws & 1933 Enabling Act"},{"step_no":4,"marks":1.25,"criterion_hi":"नात्सी तानाशाही, होलोकॉस्ट व द्वितीय विश्व युद्ध के दुष्परिणाम","criterion_en":"Summarises Holocaust & WWII consequences"}]$json$::jsonb,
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
-- CHAPTER 3: BSEB-9-SST-CH3 — Forest Society, Colonialism & Tribal Revolts of India
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch3',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: वन्य समाज, उपनिवेशवाद व बिहार-झारखंड के आदिवासी विद्रोह",
  "title_en": "30-Second Mindmap: Forest Society, Colonialism & Tribal Revolts",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-3-root",
    "label_hi": "वन्य समाज व आदिवासी विद्रोह",
    "label_en": "Forest Society & Tribal Revolts",
    "subtitle_hi": "औपनिवेशिक वन कानून बनाम जल-जंगल-ज़मीन संघर्ष",
    "subtitle_en": "Colonial Forest Laws vs Jal-Jangal-Zameen"
  },
  "branches": [
    {
      "id": "sst9-3-b1",
      "label_hi": "1. औपनिवेशिक वन विनाश के कारण",
      "label_en": "1. Causes of Colonial Deforestation",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-3-b1a",
          "label_hi": "रेलवे स्लीपर (प्रति मील 1,760–2,000 साल/सागौन स्लीपर) व ब्रिटिश रॉयल नेवी के जहाज",
          "label_en": "Railway sleepers (1,760–2,000 per mile) & British Royal Navy ships"
        },
        {
          "id": "sst9-3-b1b",
          "label_hi": "व्यावसायिक खेती (चाय, कॉफी, रबर बागान) व लगान हेतु कृषि विस्तार",
          "label_en": "Commercial plantations (tea, coffee, rubber) & revenue farming"
        },
        {
          "id": "sst9-3-b1c",
          "label_hi": "प्रथम वन महानिरीक्षक डायट्रिच ब्रैंडिस; देहरादून वन अनुसंधान संस्थान (1906)",
          "label_en": "First Inspector General Dietrich Brandis; Dehradun Forest Institute (1906)"
        }
      ]
    },
    {
      "id": "sst9-3-b2",
      "label_hi": "2. भारतीय वन अधिनियम व वैज्ञानिक वानिकी",
      "label_en": "2. Indian Forest Acts & Scientific Forestry",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-3-b2a",
          "label_hi": "1865 प्रथम वन कानून; 1878 अधिनियम: आरक्षित, सुरक्षित एवं ग्रामीण वन (3 श्रेणियाँ)",
          "label_en": "1865 Act; 1878 Act divided forests into Reserved, Protected & Village"
        },
        {
          "id": "sst9-3-b2b",
          "label_hi": "वैज्ञानिक वानिकी: विविध पेड़ काटकर सीधी कतार में एक ही प्रजाति (सागौन/साल) लगाना",
          "label_en": "Scientific Forestry: Cutting mixed forests for single-species straight rows"
        },
        {
          "id": "sst9-3-b2c",
          "label_hi": "झूम / घुमंतू खेती (पोडू, बेवर), शिकार व वनोपज संग्रहण पर कठोर पाबंदी",
          "label_en": "Strict ban on shifting cultivation (Jhum/Podu), hunting & foraging"
        }
      ]
    },
    {
      "id": "sst9-3-b3",
      "label_hi": "3. बिहार-झारखंड के महान आदिवासी विद्रोह",
      "label_en": "3. Great Tribal Revolts of Bihar-Jharkhand",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-3-b3a",
          "label_hi": "तिलका माँझी (1784, भागलपुर) व कोल विद्रोह (1831–32, बुधु भगत)",
          "label_en": "Tilka Manjhi (1784, Bhagalpur) & Kol Revolt (1831–32, Budhu Bhagat)"
        },
        {
          "id": "sst9-3-b3b",
          "label_hi": "संथाल हूल (30 जून 1855, भागनाडीह): सिद्धो-कान्हू, चाँद-भैरव; दामिन-ए-कोह",
          "label_en": "Santhal Hul (30 June 1855): Sidhu-Kanhu, Chand-Bhairav; Damin-i-Koh"
        },
        {
          "id": "sst9-3-b3c",
          "label_hi": "बिरसा मुंडा उलगुलान (1899–1900, खूँट-कट्टी रक्षा) → छोटानागपुर काश्तकारी कानून (1908)",
          "label_en": "Birsa Munda Ulgulan (1899–1900) → Chotanagpur Tenancy Act (1908)"
        }
      ]
    },
    {
      "id": "sst9-3-b4",
      "label_hi": "4. बस्तर (1910), जावा व बिहार कृषक समाज",
      "label_en": "4. Bastar (1910), Java & Bihar Peasant Society",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-3-b4a",
          "label_hi": "बस्तर विद्रोह (1910, गुंडा धूर): आम की टहनी, मिट्टी व मिर्च से गाँव-गाँव संदेश",
          "label_en": "Bastar Revolt (1910, Gunda Dhur): Mango boughs, earth & chillies signal"
        },
        {
          "id": "sst9-3-b4b",
          "label_hi": "जावा (इंडोनेशिया): डच वन कानून व कलंग समुदाय; सुरोंतिको सामिन का अहिंसक विरोध",
          "label_en": "Java (Indonesia): Dutch forest laws, Kalangs & Surontiko Samin protest"
        },
        {
          "id": "sst9-3-b4c",
          "label_hi": "टाना भगत (1914, जतरा उराँव) व बिहार में स्थायी बंदोबस्त (1793) का किसानों पर असर",
          "label_en": "Tana Bhagat (1914, Jatra Oraon) & Permanent Settlement (1793) on Bihar peasants"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-3-sec1-deforestation",
    "order": 1,
    "heading_hi": "1. उपनिवेशवाद में वन विनाश: रेलवे स्लीपर, जहाज निर्माण एवं वन कानून",
    "heading_en": "1. Colonial Deforestation: Railway Sleepers, Shipbuilding & Forest Laws",
    "analogy_hi": "सोचिए यदि बिहार के किसी गाँव के साझा आम-महुआ के बगीचे पर बाहर का कोई अफ़सर ताला जड़ दे और कहे — \"इस जंगल के सारे पेड़ मेरी रेल की पटरी के लिए हैं, गाँव वाले यहाँ से एक सूखी लकड़ी, पत्तल या महुआ भी नहीं उठा सकते!\" अंग्रेज़ों ने यही **भारतीय वन अधिनियम (1865 व 1878)** के ज़रिए करोड़ों वनवासियों के साथ किया।",
    "analogy_en": "Imagine an outside officer locking up a village’s shared mango and mahua grove and declaring, \"Every tree belongs to my railway lines — villagers cannot pick even dry twigs or forest fruit!\" That is exactly what British rulers did through the **Indian Forest Acts of 1865 and 1878**.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "औपनिवेशिक वन कानून से वनवासियों के अधिकार छीने जाने की प्रक्रिया",
      "title_en": "How Colonial Forest Laws Stripped Forest Communities of Their Rights",
      "direction": "LR",
      "steps": [
        {
          "id": "fo1",
          "label_hi": "ब्रिटिश औद्योगिक माँग",
          "label_en": "British Industrial Need",
          "detail_hi": "रॉयल नेवी के जहाज, 1853 के बाद रेलवे स्लीपर व चाय-कॉफी बागान",
          "detail_en": "Royal Navy ships, post-1853 railway sleepers & plantations",
          "accent": "slate"
        },
        {
          "id": "fo2",
          "label_hi": "डायट्रिच ब्रैंडिस (1864)",
          "label_en": "Dietrich Brandis (1864)",
          "detail_hi": "भारतीय वन सेवा की स्थापना; देहरादून वन संस्थान (1906)",
          "detail_en": "Indian Forest Service; Imperial Forest Institute Dehradun (1906)",
          "accent": "amber"
        },
        {
          "id": "fo3",
          "label_hi": "1878 वन अधिनियम (3 श्रेणियाँ)",
          "label_en": "1878 Forest Act (3 Tiers)",
          "detail_hi": "आरक्षित (पूर्ण रोक), सुरक्षित व ग्रामीण वन; झूम खेती पर पाबंदी",
          "detail_en": "Reserved (strict ban), Protected & Village forests; Jhum banned",
          "accent": "indigo"
        },
        {
          "id": "fo4",
          "label_hi": "वनवासियों का संकट व विद्रोह",
          "label_en": "Tribal Distress & Revolt",
          "detail_hi": "जंगल में प्रवेश \"अपराध\" बना; जल-जंगल-ज़मीन हेतु जनविद्रोह फूटा",
          "detail_en": "Foraging criminalised; sparked Jal-Jangal-Zameen uprisings",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "fo1",
          "to": "fo2"
        },
        {
          "from": "fo2",
          "to": "fo3"
        },
        {
          "from": "fo3",
          "to": "fo4"
        }
      ]
    },
    "concept_md_hi": "### अंग्रेज़ी शासन में वनों की अंधाधुंध कटाई के 4 प्रमुख कारण\n1. **भूमि व राजस्व विस्तार:** अंग्रेज़ों ने जंगलों को \"अनुत्पादक\" मानकर कृषि भूमि बढ़ाई ताकि कपास, जूट, नील व गेहूँ से अधिक लगान मिले।\n2. **ब्रिटिश शाही नौसेना (जहाज निर्माण):** इंग्लैंड के ओक वन खत्म होने पर भारत के **सागौन (Teak)** व **साल (Sal)** के मजबूत वृक्ष काटकर इंग्लैंड भेजे गए।\n3. **रेलवे का प्रसार (1853 के बाद):** एक मील रेल की पटरी बिछाने के लिए लगभग **1,760 से 2,000 लकड़ी के स्लीपरों** की जरूरत पड़ती थी। 1850 के दशक में अकेले मद्रास प्रेसीडेंसी में प्रतिवर्ष 35,000 पेड़ स्लीपरों के लिए काटे गए।\n4. **व्यावसायिक बागान:** असम, बंगाल व दक्षिण भारत में प्राकृतिक जंगल साफ कर **चाय, कॉफी और रबर** के यूरोपीय बागान लगाए गए।\n\n### डायट्रिच ब्रैंडिस, वैज्ञानिक वानिकी और 1878 का वन अधिनियम\n- जर्मन विशेषज्ञ **डायट्रिच ब्रैंडिस (Dietrich Brandis)** को भारत का प्रथम वन महानिरीक्षक बनाया गया। उन्होंने **1864 में भारतीय वन सेवा (IFS)** और **1865 में प्रथम भारतीय वन अधिनियम** तैयार किया। **1906 में देहरादून** में **इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट** खुला।\n- **वैज्ञानिक वानिकी (Scientific Forestry):** प्राकृतिक विविधता वाले जंगलों को काटकर एक ही प्रजाति (सागौन या साल) के पेड़ सीधी कतारों में लगाना। इससे अंग्रेज़ों को इमारती लकड़ी तो मिली, पर ग्रामीणों की दवाइयों, चारे, फल-फूल और ईंधन की जरूरतें खत्म हो गईं।\n- **1878 का वन अधिनियम (3 श्रेणियाँ):** (1) **आरक्षित वन (Reserved)** — सर्वोत्तम जंगल, ग्रामीणों का प्रवेश पूर्णतः वर्जित; (2) **सुरक्षित वन (Protected)**; (3) **ग्रामीण वन (Village)**। घुमंतू/झूम खेती (जिसे भारत में **धया, पेंदा, बेवर, पोडू, कुमरी** भी कहते हैं) पर भी रोक लगा दी गई।",
    "concept_md_en": "### Four Drivers of Colonial Deforestation in India\n1. **Agricultural & Revenue Expansion:** British officials treated forests as \"unproductive wilderness\" and cleared them for cash crops like jute, cotton, wheat, and indigo.\n2. **Royal Navy Shipbuilding:** As English oak vanished, massive quantities of Indian **teak** and **sal** timber were exported for British warships.\n3. **Railway Expansion (Post-1853):** Each mile of railway track required **1,760 to 2,000 wooden sleepers** plus wood fuel for locomotives.\n4. **Commercial Plantations:** Vast natural forests were cleared for European-owned **tea, coffee, and rubber** estates.\n\n### Dietrich Brandis, Scientific Forestry & the 1878 Forest Act\n- German expert **Dietrich Brandis** became India’s first Inspector General of Forests, setting up the **Indian Forest Service (1864)** and the **1865 Forest Act**. In **1906**, the **Imperial Forest Research Institute** opened at **Dehradun**.\n- **Scientific Forestry:** Clearing biodiverse natural forests to plant straight rows of a single timber species (teak/sal), destroying rural access to fodder, herbs, fruit, and fuelwood.\n- **1878 Forest Act (3 Categories):** Divided forests into **Reserved** (strictly closed to villagers), **Protected**, and **Village** forests, and banned **shifting cultivation (Jhum/Podu/Bewar)**.",
    "exam_tip_hi": "पक्के OMR प्रश्न: **भारत के प्रथम वन महानिरीक्षक = डायट्रिच ब्रैंडिस**, **वन अनुसंधान संस्थान = देहरादून (1906)**, **1878 के कानून में वन की श्रेणियाँ = 3 (आरक्षित, सुरक्षित, ग्रामीण)**।",
    "exam_tip_en": "Top OMR facts: **First Inspector General of Forests = Dietrich Brandis**, **Forest Research Institute = Dehradun (1906)**, **1878 Act forest categories = 3 (Reserved, Protected, Village)**.",
    "glossary_terms": [
      {
        "term_hi": "वैज्ञानिक वानिकी",
        "term_en": "Scientific Forestry",
        "pronunciation_hi": "वै-ज्ञा-निक वा-नि-की",
        "definition_hi": "औपनिवेशिक वन विभाग की पद्धति जिसमें प्राकृतिक विविध वृक्षों को काटकर एक ही इमारती प्रजाति (जैसे साल/सागौन) के पेड़ सीधी कतारों में लगाए जाते थे।",
        "definition_en": "Colonial forestry system cutting down diverse natural forests to plant one commercial timber species in straight rows."
      },
      {
        "term_hi": "स्लीपर (रेलवे)",
        "term_en": "Railway Sleepers",
        "pronunciation_hi": "स्ली-पर",
        "definition_hi": "रेल की पटरियों के आर-पार बिछाए जाने वाले लकड़ी के मजबूत तख्ते जो पटरियों को अपनी जगह थामे रखते थे।",
        "definition_en": "Wooden planks laid across railway tracks to hold iron rails firmly in position."
      }
    ],
    "quick_check": {
      "q_hi": "इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट की स्थापना 1906 में किस शहर में हुई थी?",
      "q_en": "In which city was the Imperial Forest Research Institute founded in 1906?",
      "answer_hi": "देहरादून (उत्तराखंड) में।",
      "answer_en": "In Dehradun (Uttarakhand)."
    }
  },
  {
    "id": "sst9-3-sec2-bihar-tribal",
    "order": 2,
    "heading_hi": "2. बिहार-झारखंड के अमर आदिवासी विद्रोह: तिलका माँझी, संथाल हूल (1855) एवं बिरसा मुंडा उलगुलान",
    "heading_en": "2. Immortal Tribal Revolts of Bihar-Jharkhand: Tilka Manjhi, Santhal Hul (1855) & Birsa Munda Ulgulan",
    "analogy_hi": "आज का झारखंड वर्ष 2000 तक बिहार का ही अभिन्न हिस्सा था — इसलिए **तिलका माँझी (भागलपुर)**, **सिद्धो-कान्हू (संथाल परगना)** और **भगवान बिरसा मुंडा (छोटानागपुर)** बिहार के गौरवशाली स्वतंत्रता इतिहास के प्रथम महानायक हैं! जब बाहरी साहूकारों (**दिक्कू**), ज़मींदारों और अंग्रेज़ों ने उनकी **खूँट-कट्टी** ज़मीन व जंगल छीने, तो उन्होंने तीर-धनुष के दम पर ब्रिटिश साम्राज्य की नींव हिला दी!",
    "analogy_en": "Until 2000, Jharkhand was an integral part of Bihar — making **Tilka Manjhi (Bhagalpur)**, **Sidhu-Kanhu (Santhal Pargana)**, and **Birsa Munda (Chotanagpur)** the foremost freedom heroes of our region! When British officials and outside moneylenders (**Dikus**) seized their ancestral forests and **Khuntkatti** land, they shook the British Empire with bows and arrows!",
    "visual_diagram": {
      "type": "TIMELINE",
      "title_hi": "बिहार-झारखंड के प्रमुख आदिवासी विद्रोहों की समय-रेखा (1784–1914)",
      "title_en": "Timeline of Major Tribal Revolts of Bihar-Jharkhand (1784–1914)",
      "events": [
        {
          "year": "1784–1785",
          "title_hi": "तिलका माँझी विद्रोह (भागलपुर, बिहार)",
          "title_en": "Tilka Manjhi Revolt (Bhagalpur, Bihar)",
          "detail_hi": "भारत के प्रथम आदिवासी शहीद; सखुआ (साल) के पत्तों से संदेश भेजकर अंग्रेज़ कलेक्टर क्लीवलैंड को मार गिराया।",
          "detail_en": "First tribal martyr; sent Sal leaf signals and killed British collector Augustus Cleveland in Bhagalpur.",
          "highlight": true
        },
        {
          "year": "1831–1832",
          "title_hi": "कोल विद्रोह (छोटानागपुर)",
          "title_en": "Kol Rebellion (Chotanagpur)",
          "detail_hi": "बुधु भगत, सिंगराय व बिंदराय मानकी के नेतृत्व में मुंडा-उराँव-हो आदिवासियों का पहला संगठित विद्रोह।",
          "detail_en": "First organised uprising of Munda, Oraon, and Ho tribes led by Budhu Bhagat."
        },
        {
          "year": "30 June 1855",
          "title_hi": "संथाल हूल / विद्रोह (भागनाडीह)",
          "title_en": "Santhal Hul / Rebellion (Bhagnadih)",
          "detail_hi": "सिद्धो, कान्हू, चाँद व भैरव ने \"करो या मरो, अंग्रेज़ों हमारी माटी छोड़ो\" का नारा दिया; दामिन-ए-कोह।",
          "detail_en": "Sidhu, Kanhu, Chand & Bhairav led 60,000 Santhals against British & Dikus in Damin-i-Koh.",
          "highlight": true
        },
        {
          "year": "1899–1900",
          "title_hi": "बिरसा मुंडा का उलगुलान (महान हलचल)",
          "title_en": "Birsa Munda’s Ulgulan (Great Tumult)",
          "detail_hi": "उलिहातू में जन्मे बिरसा मुंडा (\"धरती आबा\") ने खूँट-कट्टी भूमि रक्षा हेतु संघर्ष किया; 1908 CNT कानून बना।",
          "detail_en": "Birsa Munda (\"Dharti Aba\") defended Khuntkatti rights, forcing the 1908 Chotanagpur Tenancy Act.",
          "highlight": true
        },
        {
          "year": "1914",
          "title_hi": "टाना भगत आंदोलन",
          "title_en": "Tana Bhagat Movement",
          "detail_hi": "जतरा उराँव के नेतृत्व में अहिंसक, गांधीवादी विचारधारा से जुड़ा सुधारवादी जनजातीय आंदोलन।",
          "detail_en": "Peaceful reformist tribal movement led by Jatra Oraon, later linked to Gandhi’s Satyagraha."
        }
      ]
    },
    "concept_md_hi": "### आदिवासी विद्रोहों के साझा कारण: \"दिक्कू\" शोषण और वन-भूमि हनन\nआदिवासी समाज बाहरी शोषकों — अंग्रेज़ अफ़सरों, ज़मींदारों, सूदखोर महाजनों और ठेकेदारों — को **\"दिक्कू\" (Diku — तंग करने वाला बाहरी व्यक्ति)** कहते थे। स्थायी बंदोबस्त (1793), भारी लगान, बेगारी और वन कानूनों ने उनके पारंपरिक जीवन पर सीधा हमला किया।\n\n### बिहार-झारखंड के चार अमर जनजातीय संग्राम\n1. **तिलका माँझी (1784, भागलपुर — बिहार):** पहाड़िया/संथाल वीर तिलका माँझी ने **साल (सखुआ) के पत्तों** से गाँव-गाँव क्रांति का संदेश भेजा और भागलपुर के अंग्रेज़ मजिस्ट्रेट **ऑगस्टस क्लीवलैंड** को तीर से मार गिराया। 1785 में उन्हें भागलपुर में बरगद के पेड़ पर फाँसी दी गई (आज भागलपुर का प्रसिद्ध चौक और विश्वविद्यालय उन्हीं के नाम पर है)।\n2. **संथाल हूल (1855–1856):** भागलपुर से राजमहल पहाड़ी के बीच बसाए गए **दामिन-ए-कोह** क्षेत्र में महाजनों व पुलिस के अत्याचार के विरुद्ध **30 जून 1855** को भागनाडीह में चार भाइयों — **सिद्धो, कान्हू, चाँद और भैरव** (तथा बहनों **फूलो-झानो**) के नेतृत्व में 10,000 से अधिक संथाल एकत्र हुए। इस विद्रोह के बाद अंग्रेज़ों को अलग **संथाल परगना जिला** और संथाल काश्तकारी कानून बनाना पड़ा।\n3. **बिरसा मुंडा का उलगुलान (1899–1900):** **15 नवंबर 1875** को उलिहातू में जन्मे बिरसा मुंडा को लोग **\"धरती आबा\"** कहते थे। उन्होंने पारंपरिक सामूहिक भूमि प्रणाली **खूँट-कट्टी (Khuntkatti)** को खत्म करने, बेगारी व दिक्कू शोषण के विरुद्ध **\"उलगुलान\" (महान हलचल)** छेड़ा। 9 जून 1900 को राँची जेल में उनका निधन हुआ, पर उनके बलिदान से अंग्रेज़ों को **छोटानागपुर काश्तकारी अधिनियम (CNT Act, 1908)** पारित करना पड़ा जिसने आदिवासी ज़मीन गैर-आदिवासियों को बेचने पर रोक लगा दी।\n4. **टाना भगत आंदोलन (1914):** **जतरा उराँव** के नेतृत्व में चला अहिंसक, मद्य-निषेध व स्वदेशी आंदोलन जो आगे महात्मा गांधी के असहयोग आंदोलन से जुड़ा।",
    "concept_md_en": "### Root Causes: \"Diku\" Exploitation & Loss of Jal-Jangal-Zameen\nTribal communities called exploitative outsiders — British officials, zamindars, moneylenders, and contractors — **\"Dikus\"**. The Permanent Settlement (1793), forced labour (*begar*), debt traps, and Forest Acts shattered tribal autonomy.\n\n### Four Legendary Tribal Uprisings of Bihar-Jharkhand\n1. **Tilka Manjhi (1784, Bhagalpur — Bihar):** Sent secret revolt messages via **Sal leaves** and shot British collector **Augustus Cleveland** with an arrow. Hanged in Bhagalpur in 1785 (honoured today by Tilka Manjhi Bhagalpur University).\n2. **Santhal Hul (30 June 1855):** In **Damin-i-Koh** (between Bhagalpur and Rajmahal hills), brothers **Sidhu, Kanhu, Chand, and Bhairav** (with sisters **Phulo and Jhano**) led a massive uprising against British and Diku tyranny, forcing the creation of Santhal Pargana district.\n3. **Birsa Munda’s Ulgulan (1899–1900):** Born **15 November 1875** at Ulihatu and revered as **\"Dharti Aba\"**, Birsa led the **Ulgulan (Great Tumult)** to protect communal **Khuntkatti** land ownership. His martyrdom (June 1900, Ranchi Jail) forced the **Chotanagpur Tenancy (CNT) Act of 1908**, barring transfer of tribal land to non-tribals.\n4. **Tana Bhagat Movement (1914):** Non-violent reform movement led by **Jatra Oraon** that later joined Mahatma Gandhi’s freedom struggle.",
    "exam_tip_hi": "बिहार बोर्ड कक्षा 9 के 5 सबसे महत्वपूर्ण तथ्य: **दिक्कू = बाहरी शोषक**, **संथाल विद्रोह = 1855 (सिद्धो-कान्हू)**, **बिरसा मुंडा = उलगुलान (1899–1900)**, **CNT अधिनियम = 1908**, **तिलका माँझी = भागलपुर (1784)**।",
    "exam_tip_en": "Top 5 BSEB facts: **Diku = Outsider exploiter**, **Santhal Hul = 1855 (Sidhu-Kanhu)**, **Birsa Munda = Ulgulan (1899–1900)**, **CNT Act = 1908**, **Tilka Manjhi = Bhagalpur (1784)**.",
    "glossary_terms": [
      {
        "term_hi": "दिक्कू (Diku)",
        "term_en": "Diku",
        "pronunciation_hi": "दिक-कू",
        "definition_hi": "आदिवासी समाज द्वारा बाहरी शोषकों — अंग्रेज़ अफ़सरों, ज़मींदारों, सूदखोर साहूकारों और ठेकेदारों — के लिए प्रयुक्त शब्द।",
        "definition_en": "Term used by tribal communities for exploitative outsiders — moneylenders, landlords, traders, and British officials."
      },
      {
        "term_hi": "खूँट-कट्टी प्रणाली",
        "term_en": "Khuntkatti System",
        "pronunciation_hi": "खूँट-कट-टी प्र-णा-ली",
        "definition_hi": "मुंडा आदिवासियों की पारंपरिक सामूहिक भूमि स्वामित्व व्यवस्था, जिसके तहत जंगल साफ कर खेती योग्य बनाने वाले वंश का ज़मीन पर साझा हक होता था।",
        "definition_en": "Traditional communal land-holding system of Munda tribes where original forest-clearing lineages owned land collectively."
      }
    ],
    "quick_check": {
      "q_hi": "बिरसा मुंडा के उलगुलान (1899–1900) के परिणामस्वरूप 1908 में कौन-सा ऐतिहासिक भूमि रक्षा कानून पारित हुआ?",
      "q_en": "Which landmark land-protection law was passed in 1908 after Birsa Munda’s Ulgulan?",
      "answer_hi": "छोटानागपुर काश्तकारी अधिनियम, 1908 (Chotanagpur Tenancy Act, 1908)।",
      "answer_en": "The Chotanagpur Tenancy (CNT) Act, 1908."
    }
  },
  {
    "id": "sst9-3-sec3-bastar-java",
    "order": 3,
    "heading_hi": "3. बस्तर विद्रोह (1910), जावा (इंडोनेशिया) में वन परिवर्तन एवं बिहार का कृषक समाज",
    "heading_en": "3. Bastar Rebellion (1910), Forest Changes in Java & Bihar Peasant Society",
    "analogy_hi": "जिस तरह बिहार-झारखंड के आदिवासियों ने अंग्रेज़ों के वन कानून का विरोध किया, ठीक उसी तरह छत्तीसगढ़ के **बस्तर (1910)** में **गुंडा धूर** ने और दूर इंडोनेशिया के **जावा** द्वीप में **कलंग** व **सुरोंतिको सामिन** ने डच औपनिवेशिक वन कानूनों को चुनौती दी — क्योंकि दुनिया भर में जंगल से जुड़े समुदायों का दर्द एक ही था!",
    "analogy_en": "Just as Bihar-Jharkhand’s tribes resisted British forest control, **Gunda Dhur** in **Bastar (1910)** and the **Kalangs** and **Surontiko Samin** in **Java (Indonesia)** resisted Dutch forestry — proving that colonial forest exploitation triggered parallel resistance across Asia!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत (बस्तर व बिहार-झारखंड) बनाम जावा (इंडोनेशिया) — औपनिवेशिक वन नीति की तुलना",
      "title_en": "India (Bastar & Bihar-Jharkhand) vs Java (Indonesia) — Colonial Forestry Comparison",
      "headers_hi": [
        "तुलना का बिंदु",
        "भारत (बिहार-झारखंड व बस्तर)",
        "जावा (इंडोनेशिया)"
      ],
      "headers_en": [
        "Comparison Point",
        "India (Bihar-Jharkhand & Bastar)",
        "Java (Indonesia)"
      ],
      "rows": [
        {
          "cells_hi": [
            "औपनिवेशिक शासक",
            "ब्रिटिश (अंग्रेज़) शासन",
            "डच (नीदरलैंड) शासन"
          ],
          "cells_en": [
            "Colonial Ruler",
            "British colonial rule",
            "Dutch colonial rule"
          ]
        },
        {
          "cells_hi": [
            "लक्ष्य व मुख्य वृक्ष",
            "रेलवे स्लीपर व जहाजों हेतु साल/सागौन",
            "जहाज निर्माण व रेलवे हेतु सागौन (Teak)"
          ],
          "cells_en": [
            "Target Timber",
            "Sal & Teak for railways and ships",
            "Teak for shipbuilding and railways"
          ]
        },
        {
          "cells_hi": [
            "कठोर प्रणाली",
            "1878 वन अधिनियम (आरक्षित वन) व झूम रोक",
            "ब्लैंडोंगडिएन्स्टेन (लगान माफ़ी के बदले बेगार कटाई)"
          ],
          "cells_en": [
            "Harsh Policy",
            "1878 Forest Act (Reserved forests) & Jhum ban",
            "Blandongdiensten (free forest labour for rent exemption)"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख नायक व विद्रोह",
            "तिलका माँझी (1784), सिद्धो-कान्हू (1855), बिरसा मुंडा (1899), गुंडा धूर (बस्तर 1910)",
            "कलंग समुदाय का विद्रोह (1770) व सुरोंतिको सामिन का अहिंसक आंदोलन (1890)"
          ],
          "cells_en": [
            "Heroes & Revolts",
            "Tilka Manjhi, Sidhu-Kanhu, Birsa Munda, Gunda Dhur (Bastar 1910)",
            "Kalang revolt (1770) & Surontiko Samin movement (1890)"
          ]
        }
      ]
    },
    "concept_md_hi": "### बस्तर विद्रोह (1910 — छत्तीसगढ़)\n- बस्तर में **मारिया, मुरिया, धुरवा, भतरा और हलबा** आदिवासी रहते थे जो मानते थे कि धरती ने उन्हें जंगल दिया है और वे \"देवसारी\" (रक्षक शुल्क) देकर वनों की रक्षा करते हैं।\n- **1905 में ब्रिटिश प्रस्ताव:** दो-तिहाई वनों को आरक्षित करने और झूम खेती रोकने के विरुद्ध **नेथानार गाँव के गुंडा धूर** के नेतृत्व में **1910** में विद्रोह भड़का।\n- **अनोखा संदेश:** हर गाँव में **आम की टहनी, मिट्टी का ढेला, मिर्च और तीर** घुमाए गए। विद्रोह के बाद अंग्रेज़ों को आरक्षण का कार्य अस्थायी रूप से रोकना पड़ा और आरक्षित क्षेत्र घटाकर आधा करना पड़ा।\n\n### जावा (इंडोनेशिया) के वन और बिहार का औपनिवेशिक कृषक समाज\n- **जावा में डच शासन:** **कलंग (Kalangs)** समुदाय कुशल लकड़हारे व झूम किसान थे। डचों ने **ब्लैंडोंगडिएन्स्टेन प्रणाली** के तहत ग्रामीणों से मुफ्त जंगल कटाई और ढुलाई (बेगार) करवाई। **1890 के आसपास सुरोंतिको सामिन** ने सवाल उठाया कि *\"हवा, पानी, धरती और लकड़ी पर राज्य का अधिकार कैसे हो सकता है?\"*\n- **बिहार में कृषक समाज व भूमि व्यवस्था:** लॉर्ड कॉर्नवालिस के **स्थायी बंदोबस्त (1793 — बिहार, बंगाल, उड़ीसा)** ने ज़मींदारों को भूमि का मालिक बना दिया और किसानों से भारी लगान वसूला गया। अफीम और **नील की जबरन खेती** (चम्पारण की तिनकठिया प्रथा) ने बिहार के किसानों को कर्ज़ में डुबो दिया, जिससे आगे चलकर किसान सभा व सत्याग्रह का जन्म हुआ।",
    "concept_md_en": "### The Bastar Rebellion (1910 — Chhattisgarh)\n- Communities such as **Maria, Muria Gonds, Dhurwas, Bhatras, and Halbas** revered the forest as Earth’s gift and protected it cooperatively.\n- When the British proposed reserving two-thirds of Bastar’s forests in **1905** and banning shifting cultivation, **Gunda Dhur** of Nethanar village led the **1910 rebellion**, passing **mango boughs, a lump of earth, chillies, and arrows** between villages as secret mobilisation signals. The British had to suspend reservation and halve the planned reserved area.\n\n### Java’s Forests & Bihar’s Colonial Peasant Society\n- **Dutch Java:** Skilled woodcutters called **Kalangs** resisted Dutch takeovers. Under **Blandongdiensten**, Dutch rulers demanded free village labour for timber felling. Around **1890**, **Surontiko Samin** led peaceful resistance arguing the state had not created wind, water, earth, or wood.\n- **Bihar Peasant Society:** Lord Cornwallis’s **Permanent Settlement (1793)** across Bihar, Bengal, and Odisha empowered zamindars to rack-rent peasants, while forced **opium and indigo** cultivation impoverished rural Bihar.",
    "exam_tip_hi": "बस्तर विद्रोह (**1910, गुंडा धूर**), जावा के कुशल लकड़हारे (**कलंग**) और बिहार-बंगाल का **स्थायी बंदोबस्त (1793, लॉर्ड कॉर्नवालिस)** — तीनों OMR के पसंदीदा प्रश्न हैं।",
    "exam_tip_en": "High-yield OMR trio: **Bastar Revolt = 1910 (Gunda Dhur)**, **Java skilled woodcutters = Kalangs**, **Permanent Settlement = 1793 (Lord Cornwallis)**.",
    "glossary_terms": [
      {
        "term_hi": "ब्लैंडोंगडिएन्स्टेन प्रणाली",
        "term_en": "Blandongdiensten System",
        "pronunciation_hi": "ब्लैन-डोंग-डिएन्स-टेन प्र-णा-ली",
        "definition_hi": "जावा (इंडोनेशिया) में डच सरकार की व्यवस्था जिसमें गाँवों को लगान माफ़ करने के बदले जंगल से पेड़ काटने और लकड़ी ढोने के लिए मुफ्त श्रम (बेगार) देना पड़ता था।",
        "definition_en": "Dutch system in Java exempting villages from rent if they collectively provided free labour and buffaloes to cut and transport timber."
      },
      {
        "term_hi": "स्थायी बंदोबस्त (1793)",
        "term_en": "Permanent Settlement (1793)",
        "pronunciation_hi": "स्था-यी बन-दो-बस्त",
        "definition_hi": "लॉर्ड कॉर्नवालिस द्वारा बिहार, बंगाल और उड़ीसा में लागू भू-राजस्व व्यवस्था जिसने ज़मींदारों को स्थायी भू-स्वामी बनाया और किसानों का शोषण बढ़ाया।",
        "definition_en": "Land revenue system introduced by Lord Cornwallis in 1793 in Bihar, Bengal, and Odisha making zamindars permanent landowners."
      }
    ],
    "quick_check": {
      "q_hi": "1910 के बस्तर आदिवासी विद्रोह के प्रमुख नायक कौन थे और विद्रोह का संदेश किन वस्तुओं से भेजा गया?",
      "q_en": "Who led the 1910 Bastar rebellion and what objects served as village mobilisation signals?",
      "answer_hi": "नेथानार गाँव के गुंडा धूर; संदेश हेतु आम की टहनी, मिट्टी का ढेला, मिर्च और तीर घुमाए गए।",
      "answer_en": "Gunda Dhur of Nethanar village; mango boughs, a lump of earth, chillies, and arrows."
    }
  },
  {
    "id": "sst9-3-sec4-modern-conservation",
    "order": 4,
    "heading_hi": "4. युद्धों का वनों पर प्रभाव एवं सामुदायिक वन संरक्षण की आधुनिक सीख",
    "heading_en": "4. Impact of World Wars on Forests & Modern Community Forest Conservation",
    "analogy_hi": "आज बिहार और पूरे भारत में **संयुक्त वन प्रबंधन (Joint Forest Management)** सिखाता है कि जंगल को पुलिस के डंडे से नहीं, बल्कि गाँव और आदिवासी समाज के सहयोग से ही बचाया जा सकता है — जैसे मिज़ोरम से लेकर केरल और बिहार के कैमूर-वाल्मीकि तक स्थानीय समुदाय देवराई (पवित्र उपवन) की रक्षा करते हैं।",
    "analogy_en": "Modern **Joint Forest Management (JFM)** proves what tribal elders knew all along — forests survive best when protected together with local villages, not against them, just like sacred groves (*sarna/devrai*) across Bihar, Jharkhand, and India.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "1878 का औपनिवेशिक वन वर्गीकरण बनाम आदिवासी जीवन",
      "title_en": "1878 Colonial Forest Classification vs Tribal Livelihood",
      "caption_hi": "अंग्रेज़ों ने सबसे घने वनों को \"आरक्षित\" घोषित कर स्थानीय समाज को पूरी तरह बाहर कर दिया।",
      "caption_en": "British law sealed the richest forests as \"Reserved\", cutting off local access.",
      "viewBox": "0 0 640 230",
      "elements": [
        {
          "kind": "rect",
          "x": 20,
          "y": 20,
          "width": 185,
          "height": 185,
          "rx": 10,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 112,
          "y": 50,
          "text_hi": "1. आरक्षित वन",
          "text_en": "1. Reserved Forests",
          "fill": "#991B1B",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 80,
          "text_hi": "सर्वोत्तम इमारती वन",
          "text_en": "Best timber forests",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 110,
          "text_hi": "ग्रामीण प्रवेश पर पूर्ण रोक",
          "text_en": "Zero villager entry",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 112,
          "y": 145,
          "text_hi": "केवल रेलवे व जहाज",
          "text_en": "Only railways & ships",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 112,
          "y": 175,
          "text_hi": "मुख्य विद्रोह कारण",
          "text_en": "Main revolt trigger",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 228,
          "y": 20,
          "width": 185,
          "height": 185,
          "rx": 10,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 50,
          "text_hi": "2. सुरक्षित वन",
          "text_en": "2. Protected Forests",
          "fill": "#92400E",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 80,
          "text_hi": "सीमित व सशर्त प्रवेश",
          "text_en": "Restricted access",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 110,
          "text_hi": "पशु चराई पर कर/परमिट",
          "text_en": "Grazing permits/fees",
          "fill": "#B45309",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 145,
          "text_hi": "वन रक्षक का नियंत्रण",
          "text_en": "Forest guard control",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 175,
          "text_hi": "लकड़ी कटाई वर्जित",
          "text_en": "No timber felling",
          "fill": "#92400E",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 436,
          "y": 20,
          "width": 185,
          "height": 185,
          "rx": 10,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 528,
          "y": 50,
          "text_hi": "3. ग्रामीण वन",
          "text_en": "3. Village Forests",
          "fill": "#065F46",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 528,
          "y": 80,
          "text_hi": "कम घने स्थानीय जंगल",
          "text_en": "Sparse local groves",
          "fill": "#1F2937",
          "fontSize": 11,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 528,
          "y": 110,
          "text_hi": "ईंधन व घरेलू उपयोग",
          "text_en": "Fuel & domestic use",
          "fill": "#059669",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 528,
          "y": 145,
          "text_hi": "अपर्याप्त संसाधन",
          "text_en": "Too small for needs",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 528,
          "y": 175,
          "text_hi": "आजीविका पर भारी संकट",
          "text_en": "Severe livelihood stress",
          "fill": "#065F46",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### दोनों विश्व युद्धों का वनों पर विनाशकारी प्रभाव\n- प्रथम और द्वितीय विश्व युद्ध के दौरान भारत में कार्य-योजनाएँ ताक पर रखकर अंग्रेज़ी युद्ध ज़रूरतों के लिए लाखों पेड़ अंधाधुंध काटे गए।\n- जावा में जापानी कब्ज़े से ठीक पहले डचों ने **\"भस्म कर भागो नीति\" (Scorched Earth Policy)** अपनाई — आरा मशीनें और सागौन के विशाल लट्ठे जला दिए ताकि वे जापान के हाथ न लगें।\n\n### 1980 के बाद की नई समझ: सामुदायिक वन संरक्षण\n- 1980 के दशक से एशिया व अफ्रीका की सरकारों ने माना कि वैज्ञानिक वानिकी और स्थानीय लोगों को जंगल से बाहर रखना गलत था।\n- भारत में स्थानीय समुदायों की भागीदारी से **पवित्र उपवन (सरना / देवराई / कण / राई)** और **संयुक्त वन प्रबंधन (JFM)** ने वनों को फिर से हरा-भरा बनाया। **अनुसूचित जनजाति और अन्य परंपरागत वन निवासी (वन अधिकारों की मान्यता) अधिनियम, 2006** ने वनवासियों के ऐतिहासिक अधिकारों को कानूनी सम्मान दिया।",
    "concept_md_en": "### Impact of World Wars on Forests\n- During WWI and WWII, British forest departments abandoned working plans and felled Indian trees recklessly for military supplies.\n- In Java, before Japan invaded, the Dutch followed a **Scorched Earth Policy**, burning sawmills and giant stacks of teak logs so Japanese forces could not capture them.\n\n### New Conservation Wisdom Since the 1980s\n- Since the 1980s, governments realised that excluding local people creates conflict and forest degradation.\n- Traditional **sacred groves (Sarna, Devrai, Kan)** and **Joint Forest Management (JFM)** proved that villagers are the best guardians of forests. India’s **Forest Rights Act (2006)** legally recognised forest-dwellers’ traditional rights.",
    "exam_tip_hi": "याद रखें: **\"भस्म कर भागो नीति\" (Scorched Earth Policy)** द्वितीय विश्व युद्ध के समय **जावा में डचों** ने जापानियों को सागौन लकड़ी मिलने से रोकने हेतु अपनाई थी।",
    "exam_tip_en": "Remember: **Scorched Earth Policy** was used by the **Dutch in Java** during WWII to prevent Japanese troops from seizing teak timber.",
    "glossary_terms": [
      {
        "term_hi": "भस्म कर भागो नीति",
        "term_en": "Scorched Earth Policy",
        "pronunciation_hi": "भस्म कर भा-गो नी-ति",
        "definition_hi": "युद्ध में पीछे हटते समय शत्रु के काम आने वाले संसाधनों (जैसे जावा में डचों द्वारा आरा मशीनें व सागौन लट्ठे) को नष्ट या जला देने की रणनीति।",
        "definition_en": "Wartime strategy of destroying resources (like Dutch burning teak and sawmills in Java) so advancing enemies cannot use them."
      }
    ],
    "quick_check": {
      "q_hi": "द्वितीय विश्व युद्ध में जावा में डचों ने जापानियों से सागौन बचाने के लिए कौन-सी नीति अपनाई थी?",
      "q_en": "Which policy did the Dutch follow in Java during WWII to deny teak to Japan?",
      "answer_hi": "भस्म कर भागो नीति (Scorched Earth Policy)।",
      "answer_en": "The Scorched Earth Policy."
    }
  },
  {
    "id": "sst9-3-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 **इतिहास की दुनिया भाग-1** के पाठ 6 (वन्य समाज एवं उपनिवेशवाद) तथा आदिवासी विद्रोहों के सभी अभ्यास प्रश्नोत्तर यहाँ एक साथ दिए गए हैं।",
    "analogy_en": "All textbook exercises from SCERT Bihar Class 9 **Itihas Ki Duniya Part-1** on Forest Society, Colonialism & Tribal Revolts are solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — वन्य समाज एवं आदिवासी विद्रोह मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — Forest Society & Tribal Revolts Master Key",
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
            "भारतीय वन अधिनियम सर्वप्रथम कब पारित हुआ?",
            "1865 ई. (1878 व 1927 में संशोधन)"
          ],
          "cells_en": [
            "Objective 1",
            "When was the first Indian Forest Act passed?",
            "1865 (amended in 1878 and 1927)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "तिलका माँझी का जन्म एवं विद्रोह क्षेत्र कौन-सा था?",
            "भागलपुर (सुल्तानगंज / तिलकपुर, बिहार — 1784)"
          ],
          "cells_en": [
            "Objective 2",
            "Which region was Tilka Manjhi’s revolt centred in?",
            "Bhagalpur, Bihar (1784)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "संथाल विद्रोह (हूल) कब और किसके नेतृत्व में हुआ?",
            "1855 ई. में सिद्धो एवं कान्हू के नेतृत्व में"
          ],
          "cells_en": [
            "Objective 3",
            "When and under whom did the Santhal Hul occur?",
            "1855 under Sidhu and Kanhu"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "बिरसा मुंडा को आदिवासी किस सम्मानजनक नाम से पुकारते थे?",
            "धरती आबा (तथा उनके विद्रोह को उलगुलान)"
          ],
          "cells_en": [
            "Objective 4",
            "By what revered title was Birsa Munda known?",
            "Dharti Aba (and his revolt as Ulgulan)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "छोटानागपुर काश्तकारी अधिनियम (CNT Act) कब पारित हुआ?",
            "1908 ई. में"
          ],
          "cells_en": [
            "Objective 5",
            "When was the Chotanagpur Tenancy Act passed?",
            "1908"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "चुआर / तमाड़ / कोल / टाना भगत विद्रोह के प्रमुख नायक?",
            "कोल: बुधु भगत (1831–32); टाना भगत: जतरा उराँव (1914)"
          ],
          "cells_en": [
            "Objective 6",
            "Leaders of Kol and Tana Bhagat movements?",
            "Kol: Budhu Bhagat (1831–32); Tana Bhagat: Jatra Oraon (1914)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 1",
            "इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट की स्थापना 1906 में ______ में हुई।",
            "देहरादून"
          ],
          "cells_en": [
            "Fill Blank 1",
            "Imperial Forest Research Institute was founded in 1906 at ______.",
            "Dehradun"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 2",
            "आदिवासी बाहरी शोषकों व महाजनों को ______ कहते थे।",
            "दिक्कू (Diku)"
          ],
          "cells_en": [
            "Fill Blank 2",
            "Tribals called exploitative outsiders ______.",
            "Diku"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु एवं दीर्घ प्रश्नोत्तर\n1. **झूम (घुमंतू) खेती पर अंग्रेज़ों ने रोक क्यों लगाई?**\n   अंग्रेज़ी वन अधिकारियों का मानना था कि हर कुछ वर्षों में जंगल जलाकर खेती करने से रेलवे के लिए कीमती इमारती पेड़ (साल-सागौन) नष्ट हो जाते हैं, जंगल में आग फैलने का खतरा रहता है और घुमंतू किसानों से नियमित भूमि लगान वसूलना कठिन होता है।\n2. **संथाल विद्रोह (1855) के क्या कारण व परिणाम थे?**\n   दामिन-ए-कोह में महाजनों के भारी ब्याज, ज़मींदारों की बेदखली और अंग्रेज़ पुलिस के दमन से तंग आकर 30 जून 1855 को सिद्धो-कान्हू के नेतृत्व में संथाल हूल फूटा। परिणामस्वरूप अंग्रेज़ों को अलग **संथाल परगना** बनाना पड़ा और काश्तकारी नियम लागू हुए।\n3. **बिरसा मुंडा के उलगुलान का महत्व स्पष्ट करें:**\n   बिरसा मुंडा ने मुंडाओं की पारंपरिक सामूहिक भूमि व्यवस्था (**खूँट-कट्टी**) की रक्षा, बेगारी समाप्ति और सामाजिक सुधार (नशामुक्ति) के लिए संघर्ष किया। इसके फलस्वरूप **1908 का छोटानागपुर काश्तकारी अधिनियम (CNT Act)** बना।",
    "concept_md_en": "### SCERT Bihar Exercises — Short & Long Solutions\n1. **Why did the British ban shifting cultivation (Jhum)?**\n   Colonial foresters argued burning forest patches destroyed valuable railway timber, risked wildfires, and made calculating fixed annual land taxes difficult.\n2. **Causes & Results of the Santhal Hul (1855):**\n   Exploitation by moneylenders, land alienation in Damin-i-Koh, and police brutality sparked the 30 June 1855 revolt under Sidhu and Kanhu. It forced the British to create a separate **Santhal Pargana** district with protective tenancy rules.\n3. **Significance of Birsa Munda’s Ulgulan:**\n   Defended **Khuntkatti** communal land tenure, opposed forced labour (*begar*), promoted social reform, and secured the **1908 Chotanagpur Tenancy Act**.",
    "exam_tip_hi": "बिहार के छात्र के रूप में **तिलका माँझी (भागलपुर 1784)**, **संथाल हूल (1855)** और **बिरसा मुंडा (1899–1900)** के वर्ष व नेता हर हाल में कंठस्थ रखें।",
    "exam_tip_en": "Memorise the Bihar-Jharkhand hero trio cold: **Tilka Manjhi (1784)**, **Santhal Hul (1855)**, and **Birsa Munda (1899–1900)**.",
    "glossary_terms": [
      {
        "term_hi": "उलगुलान (Ulgulan)",
        "term_en": "Ulgulan",
        "pronunciation_hi": "उल-गु-लान",
        "definition_hi": "मुंडारी शब्द जिसका अर्थ \"महान हलचल\" या \"महाविद्रोह\" होता है; 1899–1900 के बिरसा मुंडा आंदोलन को उलगुलान कहा जाता है।",
        "definition_en": "Mundari word meaning \"Great Tumult\" — the historic name of Birsa Munda’s 1899–1900 uprising."
      }
    ],
    "quick_check": {
      "q_hi": "संथाल विद्रोह (1855) के दौरान अंग्रेज़ों द्वारा संथालों को बसाए गए क्षेत्र का क्या नाम था?",
      "q_en": "What was the name of the area demarcated for Santhals between Bhagalpur and Rajmahal?",
      "answer_hi": "दामिन-ए-कोह (Damin-i-Koh)।",
      "answer_en": "Damin-i-Koh."
    }
  },
  {
    "id": "sst9-3-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "वन्य समाज और बिहार-झारखंड के आदिवासी विद्रोहों से वार्षिक परीक्षा में निश्चित रूप से वस्तुनिष्ठ व 5-अंकीय दीर्घ प्रश्न पूछे जाते हैं — नीचे दिया मॉडल बैंक आपकी पक्की तैयारी कराएगा।",
    "analogy_en": "Forest Society and Bihar-Jharkhand Tribal Revolts regularly carry OMR and 5-mark long questions in BSEB Class 9 exams — master this model bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 3",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 3",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "भारत में प्रथम वन महानिरीक्षक कौन नियुक्त हुए थे?",
            "डायट्रिच ब्रैंडिस (जर्मन विशेषज्ञ, 1864)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Who was appointed first Inspector General of Forests?",
            "Dietrich Brandis (German expert, 1864)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "संथाल विद्रोह (1855) के प्रमुख नेता कौन थे?",
            "सिद्धो एवं कान्हू (साथ में चाँद व भैरव)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Who led the Santhal Revolt of 1855?",
            "Sidhu and Kanhu (with Chand & Bhairav)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "1878 के वन अधिनियम में सबसे अच्छे वनों को क्या कहा गया?",
            "आरक्षित वन (Reserved Forests)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "What were the best forests called under 1878 Act?",
            "Reserved Forests"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "\"वैज्ञानिक वानिकी\" से आप क्या समझते हैं?",
            "प्राकृतिक विविध पेड़ काटकर सीधी कतारों में एक ही व्यावसायिक प्रजाति (साल/सागौन) लगाना।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "What do you understand by Scientific Forestry?",
            "Felling diverse natural forests to plant straight rows of one commercial timber tree."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "बिरसा मुंडा के उलगुलान (1899–1900) अथवा औपनिवेशिक वन विनाश के कारणों का वर्णन करें।",
            "4 शीर्षक: (1) रेलवे/जहाज/बागान कारण, (2) 1878 कानून व झूम रोक, (3) बिरसा/सिद्धो-कान्हू प्रतिरोध, (4) 1908 CNT कानून।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Describe Birsa Munda’s Ulgulan or causes of colonial deforestation.",
            "4 headings: Railways/ships, 1878 Act, Tribal resistance, 1908 CNT Act."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 वार्षिक परीक्षा लेखन रणनीति\n- जब **औपनिवेशिक काल में वन विनाश के कारण** पूछा जाए, तो 4 बिंदु ज़रूर लिखें: (1) कृषि विस्तार, (2) रेलवे स्लीपर (1,760–2,000 प्रति मील), (3) रॉयल नेवी के जहाज, (4) चाय-कॉफी-रबर बागान।\n- जब **आदिवासी विद्रोह** पर प्रश्न आए, तो **दिक्कू**, **खूँट-कट्टी**, **दामिन-ए-कोह**, **सिद्धो-कान्हू (1855)**, **बिरसा मुंडा (1899–1900)** और **CNT एक्ट (1908)** अवश्य रेखांकित करें।",
    "concept_md_en": "### Annual Exam Writing Strategy\n- For **causes of colonial deforestation**, always cover 4 points: agricultural expansion, railway sleepers (1,760–2,000/mile), Royal Navy ships, and commercial plantations.\n- For **tribal revolts**, underline **Diku**, **Khuntkatti**, **Damin-i-Koh**, **Sidhu-Kanhu (1855)**, **Birsa Munda (1899–1900)**, and **CNT Act (1908)**.",
    "exam_tip_hi": "अंक बढ़ाने का सरल मंत्र: रेलवे के लिए **1,760 से 2,000 स्लीपर प्रति मील** का आंकड़ा लिखने से उत्तर तुरंत टॉपर्स स्तर का बन जाता है!",
    "exam_tip_en": "Score booster: citing **1,760–2,000 wooden sleepers per mile of track** immediately elevates your answer to topper level!",
    "glossary_terms": [
      {
        "term_hi": "दामिन-ए-कोह",
        "term_en": "Damin-i-Koh",
        "pronunciation_hi": "दा-मिन-ए-कोह",
        "definition_hi": "भागलपुर से राजमहल पहाड़ियों तक का क्षेत्र जिसे 1832 में अंग्रेज़ों ने संथालों के बसने हेतु चिह्नित किया था और जो 1855 के संथाल हूल का केंद्र बना।",
        "definition_en": "Land between Bhagalpur and Rajmahal Hills demarcated for Santhals in 1832 that became the epicentre of the 1855 Santhal Hul."
      }
    ],
    "quick_check": {
      "q_hi": "एक मील लंबी रेल की पटरी बिछाने के लिए लगभग कितने लकड़ी के स्लीपरों की आवश्यकता होती थी?",
      "q_en": "Roughly how many wooden sleepers were required per mile of railway track?",
      "answer_hi": "लगभग 1,760 से 2,000 लकड़ी के स्लीपर।",
      "answer_en": "Approximately 1,760 to 2,000 wooden sleepers."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1784–1785",
      "fact_hi": "तिलका माँझी विद्रोह (भागलपुर, बिहार) — भारत के प्रथम आदिवासी क्रांतिकारी शहीद।",
      "fact_en": "Tilka Manjhi Revolt (Bhagalpur, Bihar) — India’s first tribal revolutionary martyr."
    },
    {
      "tag": "1793",
      "fact_hi": "लॉर्ड कॉर्नवालिस का स्थायी बंदोबस्त (बिहार, बंगाल, उड़ीसा) — ज़मींदारी शोषण की शुरुआत।",
      "fact_en": "Lord Cornwallis’s Permanent Settlement (Bihar, Bengal, Odisha)."
    },
    {
      "tag": "1831–1832",
      "fact_hi": "कोल विद्रोह (छोटानागपुर) — बुधु भगत के नेतृत्व में संगठित जनजातीय प्रतिरोध।",
      "fact_en": "Kol Rebellion (Chotanagpur) led by Budhu Bhagat."
    },
    {
      "tag": "30 June 1855",
      "fact_hi": "संथाल हूल (भागनाडीह / दामिन-ए-कोह) — सिद्धो, कान्हू, चाँद व भैरव।",
      "fact_en": "Santhal Hul (Damin-i-Koh) led by Sidhu, Kanhu, Chand & Bhairav."
    },
    {
      "tag": "1865 / 1878",
      "fact_hi": "भारतीय वन अधिनियम — वनों को आरक्षित, सुरक्षित व ग्रामीण (3 श्रेणियों) में बाँटा गया।",
      "fact_en": "Indian Forest Acts — classified forests into Reserved, Protected & Village."
    },
    {
      "tag": "1899–1900",
      "fact_hi": "बिरसा मुंडा का उलगुलान (\"धरती आबा\") — खूँट-कट्टी भूमि की रक्षा हेतु महाविद्रोह।",
      "fact_en": "Birsa Munda’s Ulgulan (\"Dharti Aba\") to protect Khuntkatti land rights."
    },
    {
      "tag": "1906 / 1908",
      "fact_hi": "देहरादून वन अनुसंधान संस्थान (1906) एवं छोटानागपुर काश्तकारी अधिनियम — CNT Act (1908)।",
      "fact_en": "Dehradun Forest Research Institute (1906) & Chotanagpur Tenancy Act (1908)."
    },
    {
      "tag": "1910 / 1914",
      "fact_hi": "बस्तर विद्रोह (1910, गुंडा धूर) तथा टाना भगत आंदोलन (1914, जतरा उराँव)।",
      "fact_en": "Bastar Rebellion (1910, Gunda Dhur) & Tana Bhagat Movement (1914, Jatra Oraon)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "संथाल विद्रोह (1855) और बिरसा मुंडा उलगुलान (1899–1900) के नेता आपस में बदल देना।",
      "mistake_en": "Swapping the leaders of the Santhal Hul (1855) and Birsa Munda Ulgulan (1899–1900).",
      "fix_hi": "स से संथाल = स से सिद्धो-कान्हू (1855); म से मुंडा उलगुलान = बिरसा मुंडा (1899–1900)।",
      "fix_en": "S for Santhal = S for Sidhu-Kanhu (1855); M for Munda Ulgulan = Birsa Munda (1899–1900)."
    },
    {
      "mistake_hi": "प्रथम वन कानून (1865) और 3-श्रेणी वन कानून (1878) के वर्ष मिला देना।",
      "mistake_en": "Confusing the first Forest Act (1865) with the 3-tier classification Act (1878).",
      "fix_hi": "1865 में पहला भारतीय वन कानून बना; 1878 में वनों को 3 श्रेणियों (आरक्षित, सुरक्षित, ग्रामीण) में बाँटा गया।",
      "fix_en": "1865 = First Indian Forest Act; 1878 = Classified forests into Reserved, Protected & Village."
    },
    {
      "mistake_hi": "बस्तर विद्रोह (1910) को बिहार-झारखंड में और जावा को भारत में लिख देना।",
      "mistake_en": "Misplacing Bastar (Chhattisgarh) or Java (Indonesia).",
      "fix_hi": "बस्तर = छत्तीसगढ़ (गुंडा धूर, 1910); जावा = इंडोनेशिया (डच शासन, कलंग व सामिन)।",
      "fix_en": "Bastar = Chhattisgarh (Gunda Dhur, 1910); Java = Indonesia (Dutch rule, Kalangs & Samin)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "औपनिवेशिक वन विनाश के कारण व 1878 वन अधिनियम",
      "topic_en": "Colonial Deforestation & 1878 Forest Act",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "संथाल हूल (1855) व तिलका माँझी (1784)",
      "topic_en": "Santhal Hul (1855) & Tilka Manjhi (1784)",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "बिरसा मुंडा उलगुलान (1899–1900) व CNT कानून (1908)",
      "topic_en": "Birsa Munda Ulgulan & 1908 CNT Act",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "बस्तर विद्रोह (1910) व जावा के डच वन कानून",
      "topic_en": "Bastar Revolt (1910) & Dutch Java",
      "years": [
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
  'bseb-9-sst-ch3',
  3,
  'विद्यार्थी औपनिवेशिक वन विनाश व 1878 वन अधिनियम को समझेंगे, बिहार-झारखंड के आदिवासी नायकों (तिलका माँझी, सिद्धो-कान्हू, बिरसा मुंडा) के योगदान का सम्मान करेंगे तथा बस्तर-जावा की तुलना कर सकेंगे।',
  'Students will explain colonial deforestation and the 1878 Forest Act, appreciate Bihar-Jharkhand’s tribal heroes (Tilka Manjhi, Sidhu-Kanhu, Birsa Munda), and compare Bastar with Java.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "औपनिवेशिक वन विनाश, ब्रैंडिस व 1878 वन अधिनियम",
    "phase_en": "Colonial Deforestation, Brandis & 1878 Forest Act",
    "teacher_action_hi": "रेलवे स्लीपर (1,760–2,000 प्रति मील) का हिसाब ब्लैकबोर्ड पर दिखाएँ और आरक्षित, सुरक्षित व ग्रामीण वन का 3-बॉक्स चार्ट बनवाएँ।",
    "teacher_action_en": "Calculate railway sleeper wood demand (1,760–2,000/mile) on the board and diagram Reserved, Protected, and Village forests.",
    "student_check_hi": "पूछें: वैज्ञानिक वानिकी क्या है और देहरादून वन संस्थान कब बना?",
    "student_check_en": "Ask: What is Scientific Forestry and when was Dehradun Forest Institute founded?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "बिहार-झारखंड के वीर आदिवासी विद्रोह (1784–1914)",
    "phase_en": "Tribal Revolts of Bihar-Jharkhand (1784–1914)",
    "teacher_action_hi": "तिलका माँझी (भागलपुर 1784), संथाल हूल (1855) और बिरसा मुंडा उलगुलान (1899–1900) की जीवंत कहानी सस्वर सुनाएँ और दिक्कत-दिक्कू व खूँट-कट्टी समझाएँ।",
    "teacher_action_en": "Narrate Tilka Manjhi (1784), Santhal Hul (1855), and Birsa Munda (1899–1900) vividly, explaining Diku and Khuntkatti.",
    "student_check_hi": "दो छात्रों से सिद्धो-कान्हू के विद्रोह का वर्ष और 1908 के CNT कानून का उद्देश्य पूछें।",
    "student_check_en": "Cold-call two students for the year of Santhal Hul and purpose of the 1908 CNT Act."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "बस्तर (1910), जावा, बिहार कृषक समाज व मॉडल उत्तर",
    "phase_en": "Bastar (1910), Java, Bihar Peasants & Model Answers",
    "teacher_action_hi": "बस्तर (गुंडा धूर) बनाम जावा (कलंग/सामिन) की तालिका बोर्ड पर लिखवाएँ और स्थायी बंदोबस्त (1793) का किसानों पर असर जोड़ें।",
    "teacher_action_en": "Tabulate Bastar vs Java on the board and connect the 1793 Permanent Settlement to Bihar peasants.",
    "student_check_hi": "पूरी कक्षा से 1784 → 1831 → 1855 → 1878 → 1899 → 1908 → 1910 क्रम बुलवाएँ।",
    "student_check_en": "Have the class recite the chronological chain 1784 → 1831 → 1855 → 1878 → 1899 → 1908 → 1910."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "औपनिवेशिक वन कानून कुंजी",
    "heading_en": "Colonial Forestry Key",
    "points_hi": [
      "1 मील रेलवे पटरी = 1,760–2,000 लकड़ी के स्लीपर",
      "डायट्रिच ब्रैंडिस = प्रथम वन महानिरीक्षक (1864) | देहरादून संस्थान = 1906",
      "1878 अधिनियम = (1) आरक्षित (प्रवेश वर्जित), (2) सुरक्षित, (3) ग्रामीण वन"
    ],
    "points_en": [
      "1 mile railway track = 1,760–2,000 wooden sleepers",
      "Dietrich Brandis = 1st Inspector General (1864) | Dehradun Institute = 1906",
      "1878 Act = (1) Reserved (no entry), (2) Protected, (3) Village forests"
    ]
  },
  {
    "heading_hi": "बिहार-झारखंड के जनजातीय महानायक",
    "heading_en": "Tribal Heroes of Bihar-Jharkhand",
    "points_hi": [
      "तिलका माँझी (1784, भागलपुर) | कोल विद्रोह (1831–32, बुधु भगत)",
      "संथाल हूल (30 जून 1855): सिद्धो-कान्हू, चाँद-भैरव (दामिन-ए-कोह)",
      "बिरसा मुंडा उलगुलान (1899–1900, धरती आबा) → CNT एक्ट (1908)",
      "बस्तर विद्रोह (1910, गुंडा धूर) | टाना भगत (1914, जतरा उराँव)"
    ],
    "points_en": [
      "Tilka Manjhi (1784, Bhagalpur) | Kol Revolt (1831–32, Budhu Bhagat)",
      "Santhal Hul (30 June 1855): Sidhu-Kanhu, Chand-Bhairav (Damin-i-Koh)",
      "Birsa Munda Ulgulan (1899–1900, Dharti Aba) → CNT Act (1908)",
      "Bastar Revolt (1910, Gunda Dhur) | Tana Bhagat (1914, Jatra Oraon)"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "वन-उत्पाद और ग्रामीण जीवन मानचित्र",
    "title_en": "Forest Products & Village Life Map",
    "materials_hi": "ब्लैकबोर्ड और विद्यार्थियों के स्थानीय अनुभव",
    "materials_en": "Blackboard and students’ local knowledge",
    "steps_hi": "छात्रों से पूछें कि गाँव में जंगल/पेड़ों से क्या-क्या मिलता है (महुआ, तेंदूपत्ता, दातुन, जड़ी-बूटी, ईंधन, बांस) और चर्चा करें कि 1878 के कानून ने इन पर रोक लगाकर जीवन कैसे बदला।",
    "steps_en": "Ask students to list village forest resources (mahua, tendu leaf, herbs, bamboo, fuelwood) and discuss how the 1878 ban disrupted livelihoods."
  },
  {
    "title_hi": "नायक पहचानो (Bihar-Jharkhand Quiz)",
    "title_en": "Identify the Hero Quiz",
    "materials_hi": "चॉक व 5 नायक पर्चियाँ",
    "materials_en": "Chalk and 5 hero slips",
    "steps_hi": "शिक्षक संकेत दें (\"धरती आबा\", \"भागलपुर साल पत्ता\", \"दामिन-ए-कोह\", \"नेथानार आम की टहनी\") और विद्यार्थी तुरंत नायक का नाम व वर्ष बताएँ।",
    "steps_en": "Teacher gives clues (\"Dharti Aba\", \"Bhagalpur Sal leaf\", \"Damin-i-Koh\", \"Nethanar mango bough\") and students name the hero and year."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "दिक्कू, उलगुलान, खूँट-कट्टी और वैज्ञानिक वानिकी की 2-2 पंक्तियों में परिभाषा लिखें।",
    "task_en": "Write 2-line definitions of Diku, Ulgulan, Khuntkatti, and Scientific Forestry."
  },
  {
    "level": "BOARD",
    "task_hi": "अंग्रेज़ी शासन में भारत में वन विनाश के 4 प्रमुख कारण स्पष्ट बिंदुओं में लिखें।",
    "task_en": "Write 4 clear causes of deforestation in colonial India."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "तिलका माँझी, सिद्धो-कान्हू और बिरसा मुंडा के संघर्ष की तुलना करते हुए 130 शब्दों का लेख लिखें।",
    "task_en": "Write a 130-word comparative note on Tilka Manjhi, Sidhu-Kanhu, and Birsa Munda."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र \"वैज्ञानिक वानिकी\" शब्द सुनकर इसे पर्यावरण के लिए बहुत अच्छा और जैव-विविधता बढ़ाने वाला समझ लेते हैं।",
    "misconception_en": "Students assume \"Scientific Forestry\" was eco-friendly because of the word \"scientific\".",
    "correction_hi": "समझाएँ कि इसमें प्राकृतिक विविध जंगल काटकर केवल एक ही व्यापारिक प्रजाति (सागौन/साल) लगाई गई जिससे जैव-विविधता व ग्रामीण जीवन को नुकसान हुआ।",
    "correction_en": "Clarify that it replaced rich biodiverse natural forests with monoculture timber rows, hurting both ecology and villagers."
  },
  {
    "misconception_hi": "छात्र संथाल विद्रोह (1855) को 1857 के विद्रोह के बाद का समझते हैं।",
    "misconception_en": "Students think the Santhal Revolt happened after 1857.",
    "correction_hi": "स्पष्ट करें कि संथाल हूल 30 जून 1855 को 1857 के संग्राम से दो साल पहले ही भड़क उठा था।",
    "correction_en": "Emphasise that Santhal Hul erupted on 30 June 1855 — two full years before 1857."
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
    '10000031-0003-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Birsa Munda Ulgulan', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'बिरसा मुंडा का "उलगुलान" (1899–1900) क्या था और इसका प्रमुख परिणाम क्या हुआ?',
    'What was Birsa Munda’s "Ulgulan" (1899–1900) and what landmark law followed it?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"धरती आबा\" बिरसा मुंडा ने उलगुलान (1899–1900) क्यों चलाया और इसके बाद 1908 में कौन-सा कानून बना?",
  "front_en": "Why did \"Dharti Aba\" Birsa Munda launch Ulgulan (1899–1900) and what law passed in 1908?",
  "back_hi": "मुंडा आदिवासियों की सामूहिक भूमि व्यवस्था (खूँट-कट्टी) की रक्षा, बेगारी व दिक्कू शोषण के विरोध में बिरसा मुंडा ने उलगुलान (महान हलचल) चलाया। इसके परिणामस्वरूप 1908 का छोटानागपुर काश्तकारी अधिनियम (CNT Act) पारित हुआ।",
  "back_en": "Birsa Munda led the Ulgulan (Great Tumult) to defend communal Khuntkatti land rights and end Diku and British exploitation, forcing the 1908 Chotanagpur Tenancy (CNT) Act.",
  "pronunciation_hi": "बिर-सा मुं-डा उ-ल-गु-लान",
  "mnemonic_hi": "धरती आबा + खूँट-कट्टी रक्षा = 1899–1900 उलगुलान → 1908 CNT कानून!",
  "mnemonic_en": "Dharti Aba + Khuntkatti rights = 1899–1900 Ulgulan → 1908 CNT Act!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch3', '1878 Forest Act', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    '1878 के भारतीय वन अधिनियम में वनों को किन तीन श्रेणियों में बाँटा गया था?',
    'Into which three categories did the 1878 Indian Forest Act divide India’s forests?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "1878 के वन अधिनियम की तीन श्रेणियाँ कौन-सी थीं और ग्रामीणों को किसमें जाने की मनाही थी?",
  "front_en": "What were the three forest categories under the 1878 Forest Act, and which barred villagers?",
  "back_hi": "तीन श्रेणियाँ: (1) आरक्षित वन (Reserved), (2) सुरक्षित वन (Protected), (3) ग्रामीण वन (Village)। सबसे अच्छे \"आरक्षित वनों\" में ग्रामीणों के प्रवेश व लकड़ी-फल संग्रहण पर पूर्ण रोक थी।",
  "back_en": "Three categories: (1) Reserved Forests, (2) Protected Forests, and (3) Village Forests. Villagers were strictly barred from entering the finest Reserved Forests.",
  "pronunciation_hi": "आ-र-क्षित, सु-र-क्षित, ग्रा-मीण वन",
  "mnemonic_hi": "1878 = 3 वन: आरक्षित (बंद), सुरक्षित (सीमित), ग्रामीण (घरेलू)!",
  "mnemonic_en": "1878 = 3 tiers: Reserved (closed), Protected (limited), Village (local)!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Tribal Heroes Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A के महान आदिवासी विद्रोह को स्तंभ B के सही नायक व वर्ष से मिलाएँ:',
    'Match each tribal uprising in Column A with its exact leader and year in Column B:',
    NULL, NULL,
    'तिलका माँझी (1784), सिद्धो-कान्हू (1855), बिरसा मुंडा (1899–1900) और गुंडा धूर (1910)।', 'Tilka Manjhi (1784), Sidhu-Kanhu (1855), Birsa Munda (1899–1900), and Gunda Dhur (1910).',
    'भागलपुर विद्रोह — तिलका माँझी (1784); संथाल हूल — सिद्धो-कान्हू (1855); उलगुलान — बिरसा मुंडा (1899–1900); बस्तर विद्रोह — गुंडा धूर (1910)।', 'Bhagalpur revolt — Tilka Manjhi (1784); Santhal Hul — Sidhu-Kanhu (1855); Ulgulan — Birsa Munda (1899–1900); Bastar — Gunda Dhur (1910).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "आदिवासी विद्रोहों को उनके सही महानायक से मिलाएँ",
  "instruction_en": "Match each tribal revolt with its leader",
  "pairs": [
    {
      "id": "t1",
      "left_hi": "भागलपुर विद्रोह (1784)",
      "left_en": "Bhagalpur Revolt (1784)",
      "right_hi": "तिलका माँझी",
      "right_en": "Tilka Manjhi"
    },
    {
      "id": "t2",
      "left_hi": "संथाल हूल (1855)",
      "left_en": "Santhal Hul (1855)",
      "right_hi": "सिद्धो एवं कान्हू",
      "right_en": "Sidhu and Kanhu"
    },
    {
      "id": "t3",
      "left_hi": "मुंडा उलगुलान (1899–1900)",
      "left_en": "Munda Ulgulan (1899–1900)",
      "right_hi": "बिरसा मुंडा (धरती आबा)",
      "right_en": "Birsa Munda (Dharti Aba)"
    },
    {
      "id": "t4",
      "left_hi": "बस्तर विद्रोह (1910)",
      "left_en": "Bastar Rebellion (1910)",
      "right_hi": "गुंडा धूर",
      "right_en": "Gunda Dhur"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Santhal Hul Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'संथाल विद्रोह (हूल) के बारे में शुद्ध ऐतिहासिक वाक्य क्रम में जोड़ें:',
    'Arrange the tokens in order to form the accurate statement on the Santhal Hul:',
    NULL, NULL,
    '30 जून 1855, सिद्धो-कान्हू और संथाल हूल को क्रम में रखें।', 'Order 30 June 1855, Sidhu-Kanhu, and Santhal Hul.',
    '30 जून 1855 को सिद्धो और कान्हू ने संथाल हूल का नेतृत्व किया।', 'On 30 June 1855, Sidhu and Kanhu led the historic Santhal Hul uprising.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर संथाल हूल का वाक्य पूरा करें",
  "prompt_en": "Order the tokens to complete the Santhal Hul historical statement",
  "grammar_formula": "तिथि + नायक + आंदोलन + क्रिया",
  "tokens": [
    "30 जून 1855 को",
    "सिद्धो और कान्हू ने",
    "संथाल हूल का",
    "नेतृत्व किया"
  ],
  "distractors": [
    "1910 को",
    "गुंडा धूर ने",
    "बहिष्कार किया"
  ],
  "correct_sentence": "30 जून 1855 को सिद्धो और कान्हू ने संथाल हूल का नेतृत्व किया",
  "pronunciation_hi": "तीस जून अ-ट्ठा-रह सौ पच-पन को सिद्धो और कान्हू ने सं-थाल हूल का ने-तृ-त्व कि-या"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Dehradun Institute', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'देहरादून वन अनुसंधान संस्थान की स्थापना वाला सही वाक्य क्रम में बनाएँ:',
    'Assemble the exact historical sentence about the Dehradun Forest Research Institute:',
    NULL, NULL,
    '1906, देहरादून और इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट को क्रम में रखें।', 'Connect 1906, Dehradun, and Imperial Forest Research Institute.',
    '1906 में देहरादून में इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट की स्थापना हुई।', 'In 1906, the Imperial Forest Research Institute was established in Dehradun.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वन अनुसंधान संस्थान से जुड़ा सटीक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to state when and where the Forest Institute was founded",
  "grammar_formula": "वर्ष + स्थान + संस्थान + क्रिया",
  "tokens": [
    "1906 में",
    "देहरादून में",
    "इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट की",
    "स्थापना हुई"
  ],
  "distractors": [
    "1855 में",
    "पटना में",
    "समाप्ति हुई"
  ],
  "correct_sentence": "1906 में देहरादून में इंपीरियल फॉरेस्ट रिसर्च इंस्टीट्यूट की स्थापना हुई",
  "pronunciation_hi": "उन-नीस सौ छ-ह में देह-रा-दून में इम-पी-रि-यल फॉ-रेस्ट रि-सर्च इन्स-टी-ट्यूट की स्था-प-ना हुई"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Community Forestry', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'बिहार के कैमूर या वाल्मीकि वन क्षेत्र के एक वन अधिकारी के रूप में जंगल बचाने के लिए आप कौन-सी आधुनिक नीति चुनेंगे?',
    'As a modern forest officer in Bihar’s Kaimur or Valmiki region, which policy best conserves forests?',
    NULL, NULL,
    '1980 के बाद की संयुक्त वन प्रबंधन (JFM) और आदिवासी वन अधिकारों की सीख याद करें।', 'Recall post-1980 lessons of Joint Forest Management and local community participation.',
    'औपनिवेशिक काल का सबक यही है कि ग्रामीणों को जंगल से बाहर रखने से टकराव बढ़ता है; स्थानीय समुदाय को साझेदार बनाकर संयुक्त वन प्रबंधन (JFM) से जंगल सबसे बेहतर बचते हैं।', 'Colonial history proves excluding villagers fuels conflict; partnering with local communities via Joint Forest Management (JFM) ensures lasting conservation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "वन संरक्षण कार्यशाला (कैमूर-वाल्मीकि क्षेत्र, बिहार)",
  "scene_title_en": "Forest Conservation Workshop (Kaimur-Valmiki Region, Bihar)",
  "prompt_hi": "वन विभाग को जंगल की जैव-विविधता भी बचानी है और पास के वनवासी गाँवों की आजीविका भी सुरक्षित रखनी है। सबसे टिकाऊ कदम कौन-सा होगा?",
  "prompt_en": "The forest department must protect biodiversity while safeguarding nearby forest-dwellers’ livelihoods. What is the most sustainable choice?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "वन प्रबंधन के दो मॉडल — औपनिवेशिक बनाम आधुनिक सामुदायिक",
    "title_en": "Two Forest Management Models — Colonial vs Modern Community",
    "headers_hi": [
      "मॉडल",
      "स्थानीय समाज की भूमिका",
      "दीर्घकालिक परिणाम"
    ],
    "headers_en": [
      "Model",
      "Role of Local Community",
      "Long-Term Result"
    ],
    "rows": [
      {
        "cells_hi": [
          "औपनिवेशिक वैज्ञानिक वानिकी",
          "प्रवेश वर्जित व केवल एकल प्रजाति कतारें",
          "जैव-विविधता हानि व जनविद्रोह"
        ],
        "cells_en": [
          "Colonial Scientific Forestry",
          "Villagers barred; single-species rows",
          "Biodiversity loss & conflict"
        ]
      },
      {
        "cells_hi": [
          "संयुक्त वन प्रबंधन (JFM)",
          "गाँव की समिति के साथ साझा संरक्षण व वनोपज अधिकार",
          "घने प्राकृतिक वन व खुशहाल समाज"
        ],
        "cells_en": [
          "Joint Forest Management",
          "Shared protection & sustainable produce rights",
          "Thriving natural forests & harmony"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "विविध प्राकृतिक पेड़ों को काटकर केवल एक ही व्यापारिक पेड़ कतार में लगाना",
      "label_en": "Cut diverse natural trees to plant rows of one commercial timber tree"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "1878 के कानून की तरह ग्रामीणों का जंगल में प्रवेश पूरी तरह बंद करना",
      "label_en": "Ban all local villagers from entering forests like the 1878 Act"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "स्थानीय वनवासियों के साथ संयुक्त वन प्रबंधन (JFM) कर प्राकृतिक वन व वनोपज अधिकार बचाना",
      "label_en": "Partner with local communities via Joint Forest Management (JFM) protecting natural diversity & rights"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "पूरा जंगल निजी लकड़ी ठेकेदारों को पट्टे पर सौंप देना",
      "label_en": "Lease the entire forest to private commercial logging contractors"
    }
  ],
  "correct_choice_id": "c3",
  "feedback_correct_hi": "शाबाश! 1980 के दशक के बाद भारत ने यही सीखा है कि संयुक्त वन प्रबंधन (JFM) और स्थानीय समुदायों का सम्मान ही वनों को बचाने का सबसे सफल रास्ता है।",
  "feedback_correct_en": "Well done! Since the 1980s, India has proven that Joint Forest Management and respecting community rights are the strongest pillars of forest conservation.",
  "feedback_wrong_hi": "फिर सोचें: एकल-प्रजाति रोपण या ग्रामीणों को बाहर रखना औपनिवेशिक गलतियाँ थीं। सामुदायिक साझेदारी वाला उपाय चुनें।",
  "feedback_wrong_en": "Reconsider: monoculture felling and excluding villagers were colonial mistakes. Choose community partnership."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Dietrich Brandis', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'ब्रिटिश सरकार ने भारत का प्रथम वन महानिरीक्षक (Inspector General of Forests) किसे नियुक्त किया था?',
    'Who was appointed by the British as the first Inspector General of Forests in India?',
    $json$[{"key":"A","text_hi":"डायट्रिच ब्रैंडिस","text_en":"Dietrich Brandis"},{"key":"B","text_hi":"लॉर्ड कॉर्नवालिस","text_en":"Lord Cornwallis"},{"key":"C","text_hi":"ऑगस्टस क्लीवलैंड","text_en":"Augustus Cleveland"},{"key":"D","text_hi":"वुडरो विल्सन","text_en":"Woodrow Wilson"}]$json$::jsonb, 'A',
    'वे जर्मन वन विशेषज्ञ थे जिन्होंने 1864 में भारतीय वन सेवा की स्थापना की।', 'He was a German forestry expert who founded the Indian Forest Service in 1864.',
    'जर्मन विशेषज्ञ डायट्रिच ब्रैंडिस 1864 में भारत के पहले वन महानिरीक्षक बने और 1865 का भारतीय वन अधिनियम तैयार किया।', 'German expert Dietrich Brandis became India’s first Inspector General of Forests in 1864 and helped frame the 1865 Forest Act.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Santhal Hul', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    '30 जून 1855 को प्रारंभ हुए प्रसिद्ध "संथाल विद्रोह (हूल)" के मुख्य नेता कौन थे?',
    'Who were the chief leaders of the famous "Santhal Revolt (Hul)" begun on 30 June 1855?',
    $json$[{"key":"A","text_hi":"बिरसा मुंडा एवं गया मुंडा","text_en":"Birsa Munda and Gaya Munda"},{"key":"B","text_hi":"सिद्धो एवं कान्हू","text_en":"Sidhu and Kanhu"},{"key":"C","text_hi":"गुंडा धूर एवं जतरा उराँव","text_en":"Gunda Dhur and Jatra Oraon"},{"key":"D","text_hi":"बुधु भगत एवं तिलका माँझी","text_en":"Budhu Bhagat and Tilka Manjhi"}]$json$::jsonb, 'B',
    'भागनाडीह (दामिन-ए-कोह) में चार भाइयों ने संथाल हूल का बिगुल फूँका था।', 'Four brothers at Bhagnadih in Damin-i-Koh led the massive Santhal uprising.',
    'संथाल हूल (1855–56) का नेतृत्व सिद्धो और कान्हू (साथ में चाँद व भैरव तथा फूलो-झानो) ने किया था।', 'The 1855–56 Santhal Hul was led by Sidhu and Kanhu alongside Chand, Bhairav, and Phulo-Jhano.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Birsa Munda', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    '1899–1900 के "उलगुलान" (महान हलचल) के नायक कौन थे जिन्हें "धरती आबा" भी कहा जाता है?',
    'Who led the 1899–1900 "Ulgulan" (Great Tumult) and is revered as "Dharti Aba"?',
    $json$[{"key":"A","text_hi":"तिलका माँझी","text_en":"Tilka Manjhi"},{"key":"B","text_hi":"जतरा उराँव","text_en":"Jatra Oraon"},{"key":"C","text_hi":"बिरसा मुंडा","text_en":"Birsa Munda"},{"key":"D","text_hi":"गुंडा धूर","text_en":"Gunda Dhur"}]$json$::jsonb, 'C',
    'उनका जन्म 15 नवंबर 1875 को उलिहातू में हुआ था और उनके संघर्ष से 1908 का CNT कानून बना।', 'Born on 15 November 1875 at Ulihatu, his revolt led to the 1908 CNT Act.',
    'बिरसा मुंडा ("धरती आबा") ने 1899–1900 में मुंडाओं की खूँट-कट्टी भूमि की रक्षा हेतु उलगुलान आंदोलन चलाया।', 'Birsa Munda ("Dharti Aba") led the 1899–1900 Ulgulan to defend Khuntkatti tribal land rights.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Tilka Manjhi', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    '1784 में बिहार के भागलपुर क्षेत्र में अंग्रेज़ कलेक्टर ऑगस्टस क्लीवलैंड को तीर से मार गिराने वाले प्रथम आदिवासी क्रांतिकारी कौन थे?',
    'Which first tribal revolutionary shot British collector Augustus Cleveland in Bhagalpur, Bihar in 1784?',
    $json$[{"key":"A","text_hi":"सिद्धो मुर्मू","text_en":"Sidhu Murmu"},{"key":"B","text_hi":"बुधु भगत","text_en":"Budhu Bhagat"},{"key":"C","text_hi":"जतरा उराँव","text_en":"Jatra Oraon"},{"key":"D","text_hi":"तिलका माँझी","text_en":"Tilka Manjhi"}]$json$::jsonb, 'D',
    'भागलपुर का प्रसिद्ध विश्वविद्यालय उन्हीं अमर शहीद के नाम पर स्थापित है।', 'Bhagalpur’s famous university is named in honour of this martyr.',
    'वीर तिलका माँझी ने 1784 में साल के पत्तों से संदेश भेजकर भागलपुर में ब्रिटिश शासन के विरुद्ध पहला सशस्त्र आदिवासी विद्रोह किया।', 'Tilka Manjhi mobilised tribals with Sal leaves in 1784 and killed British collector Cleveland in Bhagalpur.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Forest Act 1878', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    '1878 के भारतीय वन अधिनियम के अनुसार किन वनों में ग्रामीणों का प्रवेश और लकड़ी-फल संग्रहण पूरी तरह वर्जित था?',
    'Under the 1878 Indian Forest Act, which category of forests strictly banned all entry and collection by villagers?',
    $json$[{"key":"A","text_hi":"आरक्षित वन (Reserved Forests)","text_en":"Reserved Forests"},{"key":"B","text_hi":"ग्रामीण वन (Village Forests)","text_en":"Village Forests"},{"key":"C","text_hi":"पवित्र उपवन (Sacred Groves)","text_en":"Sacred Groves"},{"key":"D","text_hi":"कृषि वन (Farm Forests)","text_en":"Farm Forests"}]$json$::jsonb, 'A',
    'अंग्रेज़ों ने सबसे घने और कीमती इमारती वनों को इसी पहली श्रेणी में रखा था।', 'The British placed the finest timber forests in this top restricted category.',
    '1878 के अधिनियम में वनों की 3 श्रेणियाँ (आरक्षित, सुरक्षित, ग्रामीण) बनीं; सर्वोत्तम "आरक्षित वनों" में ग्रामीणों को कुछ भी लेने की मनाही थी।', 'The 1878 Act classified forests into Reserved, Protected, and Village; villagers were completely barred from Reserved Forests.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Bastar 1910', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2022',
    '1910 में छत्तीसगढ़ के बस्तर क्षेत्र में हुए प्रसिद्ध आदिवासी विद्रोह के प्रमुख नायक कौन थे?',
    'Who was the prominent leader of the 1910 tribal rebellion in Bastar (Chhattisgarh)?',
    $json$[{"key":"A","text_hi":"सुरोंतिको सामिन","text_en":"Surontiko Samin"},{"key":"B","text_hi":"गुंडा धूर","text_en":"Gunda Dhur"},{"key":"C","text_hi":"बिरसा मुंडा","text_en":"Birsa Munda"},{"key":"D","text_hi":"बुधु भगत","text_en":"Budhu Bhagat"}]$json$::jsonb, 'B',
    'वे नेथानार गाँव के निवासी थे और आम की टहनी, मिट्टी व मिर्च से विद्रोह का संदेश भेजा गया।', 'He hailed from Nethanar village where mango boughs, earth, and chillies signalled revolt.',
    'नेथानार गाँव के गुंडा धूर ने 1910 के बस्तर विद्रोह का नेतृत्व कर ब्रिटिश वन आरक्षण योजना को पीछे हटने पर मजबूर किया।', 'Gunda Dhur of Nethanar led the 1910 Bastar uprising, forcing the British to halve their planned forest reservation.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch3', 'CNT Act 1908', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'आदिवासियों की ज़मीन गैर-आदिवासियों को हस्तांतरित होने से रोकने वाला "छोटानागपुर काश्तकारी अधिनियम (CNT Act)" किस वर्ष पारित हुआ?',
    'In which year was the Chotanagpur Tenancy (CNT) Act passed to prevent transfer of tribal land to non-tribals?',
    $json$[{"key":"A","text_hi":"1855 ई.","text_en":"1855"},{"key":"B","text_hi":"1878 ई.","text_en":"1878"},{"key":"C","text_hi":"1908 ई.","text_en":"1908"},{"key":"D","text_hi":"1927 ई.","text_en":"1927"}]$json$::jsonb, 'C',
    'यह कानून बिरसा मुंडा के उलगुलान (1899–1900) के आठ वर्ष बाद पारित हुआ था।', 'Enacted eight years after Birsa Munda’s 1899–1900 Ulgulan.',
    'बिरसा मुंडा के बलिदान के बाद ब्रिटिश सरकार ने 1908 में छोटानागपुर काश्तकारी अधिनियम पारित कर खूँट-कट्टी अधिकारों को कानूनी सुरक्षा दी।', 'Following Birsa Munda’s Ulgulan, the British passed the 1908 Chotanagpur Tenancy Act recognising Khuntkatti land rights.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Java Kalangs', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'इंडोनेशिया के जावा द्वीप का कौन-सा समुदाय कुशल लकड़हारों और घुमंतू किसानों के रूप में प्रसिद्ध था?',
    'Which community of Java (Indonesia) was renowned as skilled forest cutters and shifting cultivators?',
    $json$[{"key":"A","text_hi":"संथाल","text_en":"Santhals"},{"key":"B","text_hi":"धुरवा","text_en":"Dhurwas"},{"key":"C","text_hi":"उराँव","text_en":"Oraons"},{"key":"D","text_hi":"कलंग (Kalangs)","text_en":"Kalangs"}]$json$::jsonb, 'D',
    '1755 में माताराम राज्य के बँटवारे के समय इनके 6,000 परिवारों को दोनों राज्यों में बराबर बाँटा गया था।', 'When Mataram split in 1755, 6,000 of their families were divided equally between the two kingdoms.',
    'जावा के कलंग समुदाय के बिना सागौन की कटाई संभव न थी; 1770 में उन्होंने डच किले पर हमला कर विरोध जताया था।', 'Java’s Kalangs were indispensable teak cutters who resisted Dutch subjugation in 1770.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Tana Bhagat 1914', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    '1914 में प्रारंभ हुए अहिंसक "टाना भगत आंदोलन" के प्रणेता कौन थे?',
    'Who initiated the non-violent "Tana Bhagat Movement" in 1914?',
    $json$[{"key":"A","text_hi":"जतरा उराँव","text_en":"Jatra Oraon"},{"key":"B","text_hi":"सिद्धो मुर्मू","text_en":"Sidhu Murmu"},{"key":"C","text_hi":"गुंडा धूर","text_en":"Gunda Dhur"},{"key":"D","text_hi":"तिलका माँझी","text_en":"Tilka Manjhi"}]$json$::jsonb, 'A',
    'छोटानागपुर के इस अहिंसक जनजातीय आंदोलन ने बाद में गांधीजी के असहयोग आंदोलन में भाग लिया।', 'This peaceful Chotanagpur tribal movement later joined Gandhi’s Non-Cooperation Movement.',
    'अप्रैल 1914 में जतरा उराँव ने टाना भगत आंदोलन शुरू किया जो मद्य-निषेध, लगान बहिष्कार और अहिंसा पर आधारित था।', 'Jatra Oraon launched the Tana Bhagat Movement in April 1914 promoting temperance, tax refusal, and non-violence.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Permanent Settlement', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'बिहार, बंगाल और उड़ीसा में 1793 ई. में "स्थायी बंदोबस्त" (Permanent Settlement) किसने लागू किया था?',
    'Who introduced the "Permanent Settlement" in Bihar, Bengal, and Odisha in 1793?',
    $json$[{"key":"A","text_hi":"लॉर्ड डलहौज़ी","text_en":"Lord Dalhousie"},{"key":"B","text_hi":"लॉर्ड कॉर्नवालिस","text_en":"Lord Cornwallis"},{"key":"C","text_hi":"डायट्रिच ब्रैंडिस","text_en":"Dietrich Brandis"},{"key":"D","text_hi":"लॉर्ड इरविन","text_en":"Lord Irwin"}]$json$::jsonb, 'B',
    'इसी गवर्नर-जनरल ने ज़मींदारों को स्थायी भू-स्वामी बनाया था।', 'This Governor-General made zamindars hereditary revenue collectors.',
    'लॉर्ड कॉर्नवालिस ने 1793 में बिहार, बंगाल और उड़ीसा में स्थायी बंदोबस्त लागू किया जिससे किसानों पर लगान का बोझ बढ़ गया।', 'Lord Cornwallis enacted the Permanent Settlement in 1793 across Bihar, Bengal, and Odisha.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Kol Revolt', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    '1831–1832 के छोटानागपुर के प्रसिद्ध "कोल विद्रोह" के प्रमुख नायक कौन थे?',
    'Who was a key hero of the 1831–1832 "Kol Rebellion" in Chotanagpur?',
    $json$[{"key":"A","text_hi":"सुरोंतिको सामिन","text_en":"Surontiko Samin"},{"key":"B","text_hi":"गुंडा धूर","text_en":"Gunda Dhur"},{"key":"C","text_hi":"बुधु भगत","text_en":"Budhu Bhagat"},{"key":"D","text_hi":"अल्लूरी सीताराम राजू","text_en":"Alluri Sitarama Raju"}]$json$::jsonb, 'C',
    'उनके साथ सिंगराय और बिंदराय मानकी ने भी इस संगठित जनजातीय विद्रोह का नेतृत्व किया था।', 'He led the uprising alongside Singrai and Bindrai Manki.',
    'बुधु भगत 1831–32 के कोल विद्रोह के प्रमुख नायक थे जो बाहरी ज़मींदारों व ब्रिटिश अदालतों के शोषण के विरुद्ध लड़ा गया था।', 'Budhu Bhagat was the iconic hero of the 1831–32 Kol Rebellion against outsiders and colonial courts.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Scorched Earth Java', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'द्वितीय विश्व युद्ध के समय जापान के कब्ज़े से पहले जावा में डचों द्वारा आरा मशीनें व सागौन लट्ठे जला देने की रणनीति क्या कहलाई?',
    'What was the Dutch wartime strategy of burning sawmills and teak logs in Java before Japanese occupation called?',
    $json$[{"key":"A","text_hi":"वैज्ञानिक वानिकी","text_en":"Scientific Forestry"},{"key":"B","text_hi":"स्थायी बंदोबस्त","text_en":"Permanent Settlement"},{"key":"C","text_hi":"ब्लैंडोंगडिएन्स्टेन","text_en":"Blandongdiensten"},{"key":"D","text_hi":"भस्म कर भागो नीति (Scorched Earth Policy)","text_en":"Scorched Earth Policy"}]$json$::jsonb, 'D',
    'ताकि आगे बढ़ती दुश्मन सेना को बहुमूल्य लकड़ी का लाभ न मिल सके।', 'Designed so advancing enemy troops could not capture valuable timber.',
    'द्वितीय विश्व युद्ध में जावा पर जापानी कब्ज़े से ठीक पहले डचों ने भस्म कर भागो नीति (Scorched Earth Policy) अपनाकर सागौन के विशाल ढेर जला दिए।', 'Before Japan occupied Java in WWII, the Dutch burned sawmills and giant teak stacks under their Scorched Earth Policy.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Scientific Forestry 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    '"वैज्ञानिक वानिकी" क्या थी? इसने भारत के पारंपरिक वनवासी समाज को कैसे प्रभावित किया?',
    'What was "Scientific Forestry"? How did it affect India’s traditional forest-dwelling communities?',
    NULL, NULL,
    'एकल प्रजाति की सीधी कतारें व ग्रामीणों के ईंधन/चारा/दवा अधिकार छीने जाने का उल्लेख करें।', 'Mention single-species straight rows and loss of village access to fuel, fodder, and herbs.',
    NULL, NULL,
    '**वैज्ञानिक वानिकी** औपनिवेशिक वन विभाग की वह प्रणाली थी जिसमें प्राकृतिक विविधता वाले वनों को काटकर एक ही इमारती प्रजाति (जैसे साल या सागौन) के पेड़ सीधी कतारों में लगाए जाते थे। **प्रभाव:** ग्रामीणों को अपनी रोज़मर्रा की ज़रूरतों — ईंधन, चारा, औषधि, फल-फूल और घर की लकड़ी — के लिए मिश्रित वन चाहिए थे; 1878 के वन कानून व आरक्षित वनों से उनके पारंपरिक अधिकार छीनकर उन्हें अपराधी बना दिया गया।', '**Scientific Forestry** was the colonial practice of clearing biodiverse natural forests to plant straight rows of a single commercial timber species (teak or sal). **Impact:** Villagers needed mixed forests for fuelwood, fodder, herbs, and fruit; classifying forests as Reserved under the 1878 Act stripped their ancestral rights and criminalised everyday foraging.',
    $json$[{"cue_hi":"विविध वन काटकर एक ही प्रजाति (साल/सागौन) की सीधी कतार","cue_en":"Cutting mixed forests for single-species straight rows"},{"cue_hi":"ग्रामीणों का ईंधन, चारा व वनोपज अधिकार समाप्त","cue_en":"Stripped villagers’ fuel, fodder & foraging rights"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वैज्ञानिक वानिकी की सटीक परिभाषा (एकल-प्रजाति कतार रोपण)","criterion_en":"Accurate definition of Scientific Forestry"},{"step_no":2,"marks":1,"criterion_hi":"वनवासी समाज की आजीविका व अधिकारों पर नकारात्मक प्रभाव","criterion_en":"Clear impact on forest-dwellers’ livelihoods"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0003-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch3', 'Tribal Revolts & Forestry 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'औपनिवेशिक काल में भारत में वन विनाश के कारणों तथा बिहार-झारखंड के प्रमुख आदिवासी विद्रोहों (संथाल हूल व बिरसा मुंडा उलगुलान) का वर्णन करें।',
    'Describe the causes of deforestation in colonial India and the major tribal revolts of Bihar-Jharkhand (Santhal Hul and Birsa Munda Ulgulan).',
    NULL, NULL,
    '4 शीर्षकों में लिखें: (1) वन विनाश के 4 कारण, (2) 1878 वन अधिनियम व दिक्कू शोषण, (3) संथाल हूल (1855), (4) बिरसा मुंडा उलगुलान (1899–1900) व 1908 CNT कानून।', 'Structure in 4 headings: Deforestation causes, 1878 Forest Act & Dikus, Santhal Hul (1855), and Birsa Munda Ulgulan & 1908 CNT Act.',
    NULL, NULL,
    '**1. औपनिवेशिक वन विनाश के मुख्य कारण:** अंग्रेज़ों ने (क) अधिक लगान हेतु कृषि विस्तार, (ख) **रेलवे स्लीपर** (प्रति मील 1,760–2,000 स्लीपर), (ग) ब्रिटिश रॉयल नेवी के जहाज निर्माण तथा (घ) चाय-कॉफी-रबर बागानों के लिए भारत के विशाल जंगल कटवाए।

**2. वन अधिनियम व दिक्कू शोषण:** डायट्रिच ब्रैंडिस के मार्गदर्शन में **1865 व 1878 के वन अधिनियम** बने जिन्होंने सर्वोत्तम वनों को **आरक्षित वन** घोषित कर ग्रामीणों का प्रवेश व झूम खेती बंद कर दी। साथ ही बाहरी शोषकों (**दिक्कू** — महाजन व ज़मींदार) ने आदिवासियों की ज़मीन हड़पनी शुरू की।

**3. संथाल हूल (30 जून 1855):** भागलपुर से राजमहल पहाड़ियों (**दामिन-ए-कोह**) में **सिद्धो, कान्हू, चाँद व भैरव** ने महाजनों व ब्रिटिश शासन के विरुद्ध ऐतिहासिक विद्रोह किया। इससे पहले **तिलका माँझी (1784, भागलपुर)** व **कोल विद्रोह (1831–32)** ने भी संघर्ष का मार्ग दिखाया था।

**4. बिरसा मुंडा उलगुलान (1899–1900) व परिणाम:** **"धरती आबा" बिरसा मुंडा** ने पारंपरिक **खूँट-कट्टी** भूमि की रक्षा व बेगारी के अंत हेतु महान उलगुलान छेड़ा। उनके बलिदान के बाद ब्रिटिश सरकार को **छोटानागपुर काश्तकारी अधिनियम (CNT Act, 1908)** पारित कर आदिवासी भूमि की सुरक्षा करनी पड़ी।', '**1. Causes of Colonial Deforestation:** British rule cleared vast Indian forests for (a) revenue farming, (b) **railway sleepers** (1,760–2,000 per mile), (c) Royal Navy shipbuilding, and (d) tea, coffee, and rubber plantations.

**2. Forest Laws & Diku Exploitation:** Guided by Dietrich Brandis, the **1865 and 1878 Forest Acts** sealed prime **Reserved Forests** and banned shifting cultivation, while exploitative outsiders (**Dikus**) seized tribal land through debt.

**3. Santhal Hul (30 June 1855):** Following early resistance by **Tilka Manjhi (1784, Bhagalpur)** and the **Kol Revolt (1831–32)**, brothers **Sidhu, Kanhu, Chand, and Bhairav** led a massive Santhal uprising in **Damin-i-Koh**, forcing the creation of Santhal Pargana.

**4. Birsa Munda’s Ulgulan (1899–1900) & Legacy:** Revered as **Dharti Aba**, **Birsa Munda** led the Ulgulan to safeguard communal **Khuntkatti** tenure and end forced labour. His sacrifice led to the landmark **Chotanagpur Tenancy (CNT) Act of 1908** protecting tribal land rights.',
    $json$[{"cue_hi":"रेलवे स्लीपर (1760–2000/मील) + जहाज + बागान","cue_en":"Railway sleepers + Royal Navy + plantations"},{"cue_hi":"1878 आरक्षित वन + दिक्कू शोषण","cue_en":"1878 Reserved Forests + Diku oppression"},{"cue_hi":"तिलका माँझी (1784) + संथाल हूल (1855 सिद्धो-कान्हू)","cue_en":"Tilka Manjhi (1784) + Santhal Hul (1855)"},{"cue_hi":"बिरसा मुंडा उलगुलान (1899–1900) → CNT एक्ट 1908","cue_en":"Birsa Munda Ulgulan → 1908 CNT Act"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"औपनिवेशिक वन विनाश के 4 प्रमुख कारणों का उल्लेख","criterion_en":"Lists 4 causes of colonial deforestation"},{"step_no":2,"marks":1.25,"criterion_hi":"1878 वन अधिनियम, आरक्षित वन व दिक्कू शोषण","criterion_en":"Explains 1878 Forest Act & Diku exploitation"},{"step_no":3,"marks":1.25,"criterion_hi":"तिलका माँझी व संथाल हूल (1855, सिद्धो-कान्हू) का विवरण","criterion_en":"Covers Tilka Manjhi & Santhal Hul (1855)"},{"step_no":4,"marks":1.25,"criterion_hi":"बिरसा मुंडा उलगुलान, खूँट-कट्टी व 1908 CNT कानून","criterion_en":"Covers Birsa Munda Ulgulan & 1908 CNT Act"}]$json$::jsonb,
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
-- CHAPTER 4: BSEB-9-SST-CH4 — India: Size, Location & Physical Features
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch4',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारत की स्थिति-विस्तार एवं 6 भौतिक स्वरूप",
  "title_en": "30-Second Mindmap: India’s Size, Location & 6 Physical Features",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-4-root",
    "label_hi": "भारत: स्थिति एवं भौतिक स्वरूप",
    "label_en": "India: Location & Relief",
    "subtitle_hi": "अक्षांश-देशांतर, मानक समय व 6 भू-आकृतिक प्रदेश",
    "subtitle_en": "Coordinates, IST & 6 Physiographic Units"
  },
  "branches": [
    {
      "id": "sst9-4-b1",
      "label_hi": "1. अक्षांश, देशांतर व मानक समय (IST)",
      "label_en": "1. Latitude, Longitude & IST",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-4-b1a",
          "label_hi": "उत्तरी-पूर्वी गोलार्द्ध: $8^\\circ 4'\\text{N}$–$37^\\circ 6'\\text{N}$ व $68^\\circ 7'\\text{E}$–$97^\\circ 25'\\text{E}$",
          "label_en": "NE Hemisphere: $8^\\circ 4'\\text{N}$–$37^\\circ 6'\\text{N}$ & $68^\\circ 7'\\text{E}$–$97^\\circ 25'\\text{E}$"
        },
        {
          "id": "sst9-4-b1b",
          "label_hi": "कर्क रेखा ($23^\\circ 30'\\text{N}$) भारत के 8 राज्यों से गुजरती है",
          "label_en": "Tropic of Cancer ($23^\\circ 30'\\text{N}$) passes through 8 Indian states"
        },
        {
          "id": "sst9-4-b1c",
          "label_hi": "मानक याम्योत्तर $82^\\circ 30'\\text{E}$ (मिर्ज़ापुर, उ.प्र.) = GMT से +5 घंटे 30 मिनट आगे",
          "label_en": "IST Meridian $82^\\circ 30'\\text{E}$ (Mirzapur, UP) = GMT +5 hours 30 minutes"
        }
      ]
    },
    {
      "id": "sst9-4-b2",
      "label_hi": "2. आकार, सीमाएँ एवं स्वेज़ नहर (1869)",
      "label_en": "2. Size, Frontiers & Suez Canal (1869)",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-4-b2a",
          "label_hi": "क्षेत्रफल: 32.8 लाख वर्ग किमी (विश्व का 2.4%, 7वाँ सबसे बड़ा देश)",
          "label_en": "Area: 32.8 lakh sq km (2.4% of world land, 7th largest nation)"
        },
        {
          "id": "sst9-4-b2b",
          "label_hi": "स्थलीय सीमा 15,200 किमी; द्वीपों सहित तटीय रेखा 7,516.6 किमी",
          "label_en": "Land frontier 15,200 km; total coastline with islands 7,516.6 km"
        },
        {
          "id": "sst9-4-b2c",
          "label_hi": "1869 में स्वेज़ नहर खुलने से भारत-यूरोप की दूरी 7,000 किमी घटी",
          "label_en": "Suez Canal (1869) cut India-Europe sea distance by 7,000 km"
        }
      ]
    },
    {
      "id": "sst9-4-b3",
      "label_hi": "3. हिमालय पर्वत व उत्तर का विशाल मैदान",
      "label_en": "3. Himalayas & Northern Plains (Bihar)",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-4-b3a",
          "label_hi": "नवीन वलित पर्वत (टेथिस सागर से): हिमाद्रि, हिमाचल, शिवालिक (2,400 किमी लंबा)",
          "label_en": "Young fold mountains: Himadri, Himachal & Shiwalik (2,400 km arc)"
        },
        {
          "id": "sst9-4-b3b",
          "label_hi": "उत्तरी मैदान (सिंधु-गंगा-ब्रह्मपुत्र): भाबर, तराई, भांगर (पुरानी) व खादर (नई जलोढ़)",
          "label_en": "Northern Plains: Bhabar, Terai, Bhangar (old) & Khadar (new alluvium)"
        },
        {
          "id": "sst9-4-b3c",
          "label_hi": "बिहार का मैदान मध्य गंगा का अत्यंत उपजाऊ जलोढ़ (खादर-भांगर) अन्न-भंडार है",
          "label_en": "Bihar sits in the fertile Middle Ganga alluvial plain (Khadar-Bhangar)"
        }
      ]
    },
    {
      "id": "sst9-4-b4",
      "label_hi": "4. प्रायद्वीपीय पठार, मरुस्थल, तट व द्वीप",
      "label_en": "4. Plateau, Desert, Coasts & Islands",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-4-b4a",
          "label_hi": "प्राचीनतम गोंडवाना भूमि: मध्य उच्चभूमि + दक्कन पठार; पश्चिमी व पूर्वी घाट (अनाईमुडी/महेंद्रगिरि)",
          "label_en": "Oldest Gondwanaland: Central Highlands & Deccan Plateau; Western/Eastern Ghats"
        },
        {
          "id": "sst9-4-b4b",
          "label_hi": "थार मरुस्थल (अरावली के पश्चिम, लूनी नदी, बरकान) तथा कोंकण-मालाबार-कोरोमंडल तट",
          "label_en": "Thar Desert (Luni river, Barchans) & Konkan-Malabar-Coromandel coasts"
        },
        {
          "id": "sst9-4-b4c",
          "label_hi": "लक्षद्वीप (अरब सागर — प्रवाल द्वीप) व अंडमान-निकोबार (बंगाल की खाड़ी — बैरन ज्वालामुखी)",
          "label_en": "Lakshadweep (Arabian Sea — coral) & Andaman-Nicobar (Bay of Bengal — Barren Island)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-4-sec1-location",
    "order": 1,
    "heading_hi": "1. भारत की ग्लोब पर स्थिति, आकार एवं भारतीय मानक समय (IST)",
    "heading_en": "1. India’s Global Location, Size & Indian Standard Time (IST)",
    "analogy_hi": "सोचिए जब अरुणाचल प्रदेश के डोंग गाँव में सुबह 5 बजे सूरज निकल आता है, तब गुजरात के कच्छ में अभी भी रात का अंधेरा होता है और वहाँ सूरज 2 घंटे बाद (7 बजे) उगता है! यदि दोनों राज्यों की घड़ियाँ अलग-अलग समय दिखाएँ, तो पटना से दिल्ली और गुवाहाटी जाने वाली ट्रेनों का टाइम-टेबल गड़बड़ा जाएगा — इसलिए पूरे देश के लिए बीचों-बीच **$82^\\circ 30'\\text{E}$ (मिर्ज़ापुर)** से एक ही **भारतीय मानक समय (IST)** तय किया गया!",
    "analogy_en": "When sunrise lights up Arunachal Pradesh at 5:00 AM, Gujarat is still dark and waits nearly two full hours for dawn! If every state kept its own local sun time, railway timetables from Patna to Delhi or Guwahati would turn chaotic — so India chose its central meridian **$82^\\circ 30'\\text{E}$ (Mirzapur)** as one unified **Indian Standard Time (IST)**!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारत का अक्षांशीय-देशांतरीय विस्तार, कर्क रेखा व मानक याम्योत्तर",
      "title_en": "India’s Latitudinal-Longitudinal Extent, Tropic of Cancer & IST Meridian",
      "caption_hi": "उत्तर-दक्षिण लंबाई 3,214 किमी · पूर्व-पश्चिम चौड़ाई 2,933 किमी · लगभग 30 डिग्री विस्तार = 2 घंटे का समय अंतर।",
      "caption_en": "North-South 3,214 km · East-West 2,933 km · ~30 degree span = 2-hour time lag.",
      "viewBox": "0 0 640 310",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 15,
          "width": 610,
          "height": 280,
          "rx": 10,
          "fill": "#F8FAFC",
          "stroke": "#CBD5E1",
          "strokeWidth": 1.5
        },
        {
          "kind": "polygon",
          "points": "305,40 360,85 450,115 495,120 460,155 395,155 335,245 305,270 275,235 235,175 170,155 215,115 260,85",
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 95,
          "y1": 158,
          "x2": 545,
          "y2": 158,
          "stroke": "#DC2626",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 548,
          "y": 154,
          "text_hi": "कर्क रेखा (23°30'N)",
          "text_en": "Tropic of Cancer (23°30'N)",
          "fill": "#DC2626",
          "fontSize": 11,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 350,
          "y1": 28,
          "x2": 350,
          "y2": 285,
          "stroke": "#1E3A8A",
          "strokeWidth": 2,
          "dashed": true
        },
        {
          "kind": "label",
          "x": 356,
          "y": 278,
          "text_hi": "मानक याम्योत्तर 82°30'E (मिर्ज़ापुर)",
          "text_en": "IST Meridian 82°30'E (Mirzapur)",
          "fill": "#1E3A8A",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 305,
          "cy": 40,
          "r": 4,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 305,
          "y": 31,
          "text_hi": "उत्तर: 37°6'N (इंदिरा कॉल)",
          "text_en": "North: 37°6'N (Indira Col)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 305,
          "cy": 270,
          "r": 4,
          "fill": "#059669"
        },
        {
          "kind": "label",
          "x": 295,
          "y": 286,
          "text_hi": "दक्षिण मुख्यभूमि: 8°4'N (कन्याकुमारी)",
          "text_en": "South Mainland: 8°4'N (Kanyakumari)",
          "fill": "#065F46",
          "fontSize": 11,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 170,
          "cy": 155,
          "r": 4,
          "fill": "#B45309"
        },
        {
          "kind": "label",
          "x": 162,
          "y": 145,
          "text_hi": "पश्चिम: 68°7'E (गुजरात)",
          "text_en": "West: 68°7'E (Gujarat)",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "end",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 495,
          "cy": 120,
          "r": 4,
          "fill": "#B45309"
        },
        {
          "kind": "label",
          "x": 500,
          "y": 112,
          "text_hi": "पूर्व: 97°25'E (अरुणाचल)",
          "text_en": "East: 97°25'E (Arunachal)",
          "fill": "#92400E",
          "fontSize": 11,
          "anchor": "start",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 382,
          "cy": 132,
          "r": 4.5,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 390,
          "y": 135,
          "text_hi": "बिहार (मध्य गंगा)",
          "text_en": "Bihar (Mid Ganga)",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "start",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### भारत की स्थिति एवं आकार (प्रमुख तथ्य)\n- **गोलार्द्ध:** भारत पूर्णतः **उत्तरी एवं पूर्वी गोलार्द्ध** में स्थित है।\n- **अक्षांशीय विस्तार:** मुख्य भूमि $8^\\circ 4'\\text{N}$ से $37^\\circ 6'\\text{N}$ उत्तरी अक्षांश तक (लगभग $30^\\circ$, उत्तर-दक्षिण लंबाई **3,214 किमी**)। सबसे दक्षिणी बिंदु **इंदिरा पॉइंट** ($6^\\circ 45'\\text{N}$, ग्रेट निकोबार) 2004 की सुनामी में जलमग्न हो गया।\n- **देशांतरीय विस्तार:** $68^\\circ 7'\\text{E}$ (गुजरात) से $97^\\circ 25'\\text{E}$ (अरुणाचल प्रदेश) तक (लगभग $30^\\circ$, पूर्व-पश्चिम चौड़ाई **2,933 किमी**)। चूँकि पृथ्वी $1^\\circ$ देशांतर घूमने में 4 मिनट लेती है, इसलिए $30^\\circ \\times 4 = 120$ मिनट (**2 घंटे**) का सूर्योदय अंतर होता है।\n- **कर्क रेखा ($23^\\circ 30'\\text{N}$):** भारत को लगभग दो बराबर भागों में बाँटते हुए **8 राज्यों** से गुजरती है — **गुजरात, राजस्थान, मध्य प्रदेश, छत्तीसगढ़, झारखंड, पश्चिम बंगाल, त्रिपुरा और मिज़ोरम** (नोट: यह बिहार के ठीक दक्षिण झारखंड से गुजरती है, बिहार से नहीं!)।\n- **क्षेत्रफल व क्रम:** **32.8 लाख वर्ग किमी** (विश्व के कुल भौगोलिक क्षेत्रफल का **2.4%**)। भारत क्षेत्रफल में विश्व का **7वाँ** सबसे बड़ा देश है (पहले छह: रूस, कनाडा, USA, चीन, ब्राज़ील, ऑस्ट्रेलिया)।\n- **सीमाएँ व स्वेज़ नहर:** स्थलीय सीमा **15,200 किमी**; मुख्य भूमि की तटरेखा 6,100 किमी और द्वीपों सहित कुल तटरेखा **7,516.6 किमी**। **1869 में स्वेज़ नहर** खुलने से भारत और यूरोप के बीच समुद्री दूरी **7,000 किमी** कम हो गई। भारत में **28 राज्य व 8 केंद्रशासित प्रदेश** हैं।",
    "concept_md_en": "### India’s Location & Size (Key Facts)\n- **Hemisphere:** Lies entirely in the **Northern and Eastern Hemispheres**.\n- **Latitudinal Extent:** Mainland spans $8^\\circ 4'\\text{N}$ to $37^\\circ 6'\\text{N}$ (~$30^\\circ$, North–South length **3,214 km**). Southernmost tip of the Indian Union, **Indira Point** ($6^\\circ 45'\\text{N}$, Nicobar), submerged in the 2004 tsunami.\n- **Longitudinal Extent:** $68^\\circ 7'\\text{E}$ (Gujarat) to $97^\\circ 25'\\text{E}$ (Arunachal Pradesh) (~$30^\\circ$, East–West width **2,933 km**). At 4 minutes per degree, $30^\\circ \\times 4 = 120$ minutes (**2 hours**) time lag from east to west.\n- **Tropic of Cancer ($23^\\circ 30'\\text{N}$):** Passes through **8 states** — **Gujarat, Rajasthan, Madhya Pradesh, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram** (passes just south of Bihar through Jharkhand!).\n- **Area & Rank:** **3.28 million sq km** (**2.4%** of world land area), making India the **7th largest** country (after Russia, Canada, USA, China, Brazil, Australia).\n- **Frontiers & Suez Canal:** Land frontier **15,200 km**; coastline including islands **7,516.6 km**. Opening of the **Suez Canal in 1869** reduced India–Europe sea distance by **7,000 km**.",
    "exam_tip_hi": "ट्रैप अलर्ट: अक्सर पूछा जाता है — \"क्या कर्क रेखा बिहार से गुजरती है?\" उत्तर — **नहीं!** कर्क रेखा बिहार के पड़ोसी राज्य **झारखंड (राँची)** से होकर गुजरती है।",
    "exam_tip_en": "Exam trap alert: Does the Tropic of Cancer pass through Bihar? **No!** It passes just south of Bihar through **Jharkhand**.",
    "glossary_terms": [
      {
        "term_hi": "भारतीय मानक याम्योत्तर (IST)",
        "term_en": "Indian Standard Meridian (IST)",
        "pronunciation_hi": "भा-र-ती-य मा-नक याम-योत-तर",
        "definition_hi": "उत्तर प्रदेश के मिर्ज़ापुर से गुजरने वाली 82°30' पूर्वी देशांतर रेखा, जिसके स्थानीय समय को पूरे भारत का मानक समय (GMT से +5:30 घंटे आगे) माना गया है।",
        "definition_en": "The 82°30'E longitude passing through Mirzapur (UP) adopted as the standard time reference (GMT +5:30) for all of India."
      },
      {
        "term_hi": "इंदिरा पॉइंट",
        "term_en": "Indira Point",
        "pronunciation_hi": "इन-दि-रा पॉ-इंट",
        "definition_hi": "ग्रेट निकोबार द्वीप पर स्थित भारतीय संघ का सबसे दक्षिणी बिंदु (6°45' उत्तरी अक्षांश), जो 2004 की सुनामी में जलमग्न हो गया।",
        "definition_en": "Southernmost point of the Indian Union on Great Nicobar Island (6°45'N), submerged during the 2004 tsunami."
      }
    ],
    "quick_check": {
      "q_hi": "भारत का मानक समय (IST) ग्रीनविच माध्य समय (GMT) से कितने घंटे आगे है और यह किस देशांतर पर आधारित है?",
      "q_en": "By how much is IST ahead of GMT and on which longitude is it based?",
      "answer_hi": "5 घंटे 30 मिनट आगे; यह 82°30' पूर्वी देशांतर (मिर्ज़ापुर, उत्तर प्रदेश) पर आधारित है।",
      "answer_en": "5 hours 30 minutes ahead; based on 82°30'E longitude passing through Mirzapur (UP)."
    }
  },
  {
    "id": "sst9-4-sec2-himalayas",
    "order": 2,
    "heading_hi": "2. प्लेट विवर्तनिकी एवं हिमालय पर्वत श्रृंखला (नवीन वलित पर्वत)",
    "heading_en": "2. Plate Tectonics & The Himalayan Mountains (Young Fold Mountains)",
    "analogy_hi": "यदि आप मेज़ पर रखे एक गीले कपड़े (या रूमाल) को दोनों तरफ़ से हाथों से धकेलें, तो बीच का कपड़ा ऊपर उठकर लहरदार तहें (Folds) बना लेता है! करोड़ों वर्ष पहले जब भारत की **इंडो-ऑस्ट्रेलियाई प्लेट** उत्तर खिसककर **यूरेशियाई प्लेट** से टकराई, तो बीच के **टेथिस सागर** की तलछट ऊपर उठकर विश्व के सबसे ऊँचे पर्वत **हिमालय** में बदल गई!",
    "analogy_en": "Push a flat tablecloth together from both ends on a desk and watch tall wavy folds rise in the middle! Millions of years ago, when the northward-drifting **Indo-Australian Plate** collided with the **Eurasian Plate**, sediments of the **Tethys Sea** folded upward to build the majestic **Himalayas**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिमालय की तीन समानांतर श्रेणियाँ (उत्तर से दक्षिण) — मास्टर सारणी",
      "title_en": "Three Parallel Ranges of the Himalayas (North to South) — Master Table",
      "headers_hi": [
        "पर्वत श्रेणी",
        "औसत ऊँचाई",
        "प्रमुख शिखर / घाटियाँ",
        "विशेष पहचान"
      ],
      "headers_en": [
        "Range",
        "Avg. Height",
        "Key Peaks / Valleys",
        "Distinctive Feature"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. हिमाद्रि (महान / आंतरिक हिमालय)",
            "6,000 मीटर",
            "माउंट एवरेस्ट (8,848 मी), कंचनजंघा (8,598 मी), नंदा देवी",
            "सदैव बर्फ से ढकी; ग्रेनाइट क्रोड; गंगोत्री-यमुनोत्री हिमनद"
          ],
          "cells_en": [
            "1. Himadri (Great / Inner Himalayas)",
            "6,000 m",
            "Mt. Everest (8,848 m), Kanchenjunga (8,598 m), Nanda Devi",
            "Perennially snow-bound; granite core; major glaciers"
          ]
        },
        {
          "cells_hi": [
            "2. हिमाचल (मध्य / निम्न हिमालय)",
            "3,700–4,500 मी",
            "पीर पंजाल, धौलाधार, महाभारत; कश्मीर, कुल्लू, कांगड़ा घाटी",
            "प्रसिद्ध पहाड़ी पर्यटन नगर (शिमला, मसूरी, नैनीताल, दार्जिलिंग)"
          ],
          "cells_en": [
            "2. Himachal (Lesser Himalayas)",
            "3,700–4,500 m",
            "Pir Panjal, Dhauladhar; Kashmir, Kullu, Kangra valleys",
            "Famous hill stations (Shimla, Mussoorie, Nainital, Darjeeling)"
          ]
        },
        {
          "cells_hi": [
            "3. शिवालिक (बाह्य हिमालय)",
            "900–1,100 मी",
            "देहरादून, कोटलीदून, पाटलीदून (दून घाटियाँ)",
            "असंगठित अवसादों से निर्मित; सबसे दक्षिण में बिहार की सोमेश्वर पहाड़ी इसी का भाग"
          ],
          "cells_en": [
            "3. Shiwalik (Outer Himalayas)",
            "900–1,100 m",
            "Dehra Dun, Kotli Dun, Patli Dun (Duns)",
            "Unconsolidated sediments; Bihar’s Someshwar Hills belong here"
          ]
        }
      ]
    },
    "concept_md_hi": "### भारत के 6 प्रमुख भौतिक (भू-आकृतिक) प्रदेश\n(1) हिमालय पर्वत श्रृंखला, (2) उत्तरी मैदान, (3) प्रायद्वीपीय पठार, (4) भारतीय मरुस्थल (थार), (5) तटीय मैदान, (6) द्वीप समूह।\n\n### हिमालय पर्वत: अनुदैर्ध्य व प्रादेशिक विभाजन\n- **विस्तार:** पश्चिम में सिंधु नदी से पूर्व में ब्रह्मपुत्र तक **2,400 किमी** लंबा चाप; कश्मीर में 400 किमी और अरुणाचल में 150 किमी चौड़ा।\n- **बिहार से जुड़ाव:** बिहार के पश्चिम चम्पारण की **सोमेश्वर श्रेणी** (सर्वोच्च शिखर 874 मी) वास्तव में **शिवालिक हिमालय** का ही दक्षिणी विस्तार है!\n- **नदी घाटियों के आधार पर प्रादेशिक विभाजन (पश्चिम से पूर्व):**\n  1. **पंजाब हिमालय:** सिंधु और सतलुज के बीच।\n  2. **कुमाऊँ हिमालय:** सतलुज और काली नदी के बीच।\n  3. **नेपाल हिमालय:** काली और तीस्ता नदी के बीच (बिहार के ठीक उत्तर में; एवरेस्ट यहीं है)।\n  4. **असम हिमालय:** तीस्ता और दिहांग (ब्रह्मपुत्र) के बीच। पूर्व में मुड़ने पर इसे **पूर्वांचल** (पटकाई, नागा, मणिपुर व मिज़ो पहाड़ियाँ) कहते हैं।\n- **दून (Duns):** हिमाचल (मध्य हिमालय) और शिवालिक के बीच स्थित लंबवत घाटियाँ — जैसे **देहरादून**, कोटलीदून, पाटलीदून।",
    "concept_md_en": "### Six Physiographic Divisions of India\n(1) The Himalayan Mountains, (2) The Northern Plains, (3) The Peninsular Plateau, (4) The Indian Desert, (5) The Coastal Plains, (6) The Islands.\n\n### Regional Divisions of the Himalayas (West to East)\n- **Arc Length:** **2,400 km** from Indus to Brahmaputra; 400 km wide in Kashmir narrowing to 150 km in Arunachal Pradesh.\n- **Bihar Link:** West Champaran’s **Someshwar Hills** (874 m) are an extension of the **Shiwalik** range right inside Bihar!\n- **River-Based Divisions:**\n  1. **Punjab Himalaya:** Between Indus and Satluj.\n  2. **Kumaon Himalaya:** Between Satluj and Kali.\n  3. **Nepal Himalaya:** Between Kali and Teesta (directly north of Bihar; home to Mt. Everest).\n  4. **Assam Himalaya:** Between Teesta and Dihang; bends south into **Purvachal** (Patkai, Naga, Manipur, Mizo hills).\n- **Duns:** Longitudinal valleys between Lesser Himalaya and Shiwaliks — e.g., **Dehra Dun**, Kotli Dun, Patli Dun.",
    "exam_tip_hi": "ध्यान दें: विश्व का सर्वोच्च शिखर **माउंट एवरेस्ट (8,848 मी, नेपाल)** है, जबकि **भारत में स्थित हिमालय का सर्वोच्च शिखर कंचनजंघा (8,598 मी, सिक्किम)** है (K2/गॉडविन ऑस्टिन 8,611 मी कराकोरम में)।",
    "exam_tip_en": "Be precise: World’s highest peak = **Mt. Everest (8,848 m, Nepal)**; highest Himalayan peak inside India = **Kanchenjunga (8,598 m, Sikkim)**.",
    "glossary_terms": [
      {
        "term_hi": "दून (Duns)",
        "term_en": "Duns",
        "pronunciation_hi": "दून",
        "definition_hi": "निम्न हिमालय (हिमाचल) और शिवालिक श्रेणियों के बीच स्थित समतल लंबवत घाटियाँ, जैसे देहरादून, कोटलीदून और पाटलीदून।",
        "definition_en": "Longitudinal valleys lying between the Lesser Himalaya and Shiwaliks, such as Dehra Dun, Kotli Dun, and Patli Dun."
      },
      {
        "term_hi": "टेथिस सागर",
        "term_en": "Tethys Sea",
        "pronunciation_hi": "टे-थिस सा-गर",
        "definition_hi": "गोंडवाना भूमि और अंगारा भूमि (यूरेशिया) के बीच स्थित प्राचीन उथला समुद्र जिसके अवसादों के वलन से हिमालय पर्वत का निर्माण हुआ।",
        "definition_en": "Ancient geosyncline sea between Gondwanaland and Eurasia whose folded sediments formed the Himalayas."
      }
    ],
    "quick_check": {
      "q_hi": "काली और तीस्ता नदियों के बीच स्थित हिमालय के भाग को क्या कहा जाता है?",
      "q_en": "What is the section of the Himalayas lying between the Kali and Teesta rivers called?",
      "answer_hi": "नेपाल हिमालय (जो बिहार राज्य के ठीक उत्तर में स्थित है)।",
      "answer_en": "The Nepal Himalayas (located directly north of Bihar)."
    }
  },
  {
    "id": "sst9-4-sec3-plains-bihar",
    "order": 3,
    "heading_hi": "3. उत्तर का विशाल मैदान (भाबर, तराई, भांगर, खादर) एवं बिहार का उपजाऊ मैदान",
    "heading_en": "3. The Northern Plains (Bhabar, Terai, Bhangar, Khadar) & Bihar’s Fertile Plain",
    "analogy_hi": "जब बारिश में बिहार की गंगा, गंडक या कोसी नदी का पानी खेतों पर फैलकर लौटता है, तो वह अपने साथ नई चिकनी उपजाऊ मिट्टी की परत छोड़ जाता है — जिसे हमारे किसान **\"खादर\" (नई जलोढ़)** कहते हैं! वहीं ऊँचे टीलों की पुरानी मिट्टी जहाँ बाढ़ का पानी हर साल नहीं पहुँचता, उसे **\"भांगर\" (पुरानी जलोढ़)** कहते हैं। इसी मिट्टी ने बिहार को सदियों से भारत का अन्न-भंडार बनाया है!",
    "analogy_en": "Every monsoon when Bihar’s Ganga, Gandak, or Kosi recedes from flooded fields, it leaves a fresh blanket of ultra-fertile silt — farmers call this **Khadar (new alluvium)**! Higher terraces above annual floods form **Bhangar (old alluvium)**. This rich alluvial gift has made Bihar an agricultural heartland for millennia!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "हिमालय की तलहटी से गंगा तट तक — उत्तरी मैदान की 4 प्राकृतिक पट्टियाँ",
      "title_en": "From Himalayan Foothills to Ganga Banks — 4 Relief Belts of Northern Plains",
      "direction": "LR",
      "steps": [
        {
          "id": "pl1",
          "label_hi": "1. भाबर (Bhabar)",
          "label_en": "1. Bhabar",
          "detail_hi": "शिवालिक के नीचे 8–16 किमी कंकड़-पत्थर पट्टी; छोटी सरिताएँ यहाँ लुप्त हो जाती हैं",
          "detail_en": "8–16 km pebble belt below Shiwaliks; streams disappear underground",
          "accent": "slate"
        },
        {
          "id": "pl2",
          "label_hi": "2. तराई (Terai)",
          "label_en": "2. Terai",
          "detail_hi": "भाबर के दक्षिण नम-दलदली व घना वन क्षेत्र; नदियाँ पुनः प्रकट (चम्पारण-किशनगंज)",
          "detail_en": "Wet marshy forested belt where streams re-emerge (Champaran-Kishanganj)",
          "accent": "emerald"
        },
        {
          "id": "pl3",
          "label_hi": "3. भांगर (Bhangar)",
          "label_en": "3. Bhangar",
          "detail_hi": "बाढ़ के स्तर से ऊँची पुरानी जलोढ़ मिट्टी; इसमें चूनेदार \"कंकड़\" पाए जाते हैं",
          "detail_en": "Older alluvium above flood level containing calcareous \"Kankar\" nodules",
          "accent": "amber"
        },
        {
          "id": "pl4",
          "label_hi": "4. खादर (Khadar)",
          "label_en": "4. Khadar",
          "detail_hi": "प्रतिवर्ष बाढ़ से जमा नई, महीन व सर्वाधिक उपजाऊ जलोढ़ मिट्टी (दियारा क्षेत्र)",
          "detail_en": "Annually renewed, finest and most fertile new alluvium (Diara floodplains)",
          "accent": "indigo"
        }
      ],
      "edges": [
        {
          "from": "pl1",
          "to": "pl2"
        },
        {
          "from": "pl2",
          "to": "pl3"
        },
        {
          "from": "pl3",
          "to": "pl4"
        }
      ]
    },
    "concept_md_hi": "### उत्तर के विशाल मैदान की विशेषताएँ\n- **निर्माण:** तीन प्रमुख नदी प्रणालियों — **सिंधु, गंगा और ब्रह्मपुत्र** — द्वारा हिमालय से लाई गई जलोढ़ मिट्टी से बना (क्षेत्रफल: **7 लाख वर्ग किमी**, लंबाई 2,400 किमी, चौड़ाई 240–320 किमी)।\n- **दोआब (Doab):** दो नदियों के बीच का उपजाऊ भाग (\"दो\" = दो, \"आब\" = पानी); इसी से **पंजाब** (पाँच नदियों का क्षेत्र) नाम बना।\n- **माजुली (Majuli):** असम में ब्रह्मपुत्र नदी में स्थित विश्व का सबसे बड़ा **नदी द्वीप** जहाँ लोग निवास करते हैं।\n- **बिहार का मैदान:** उत्तर बिहार (गंडक, बूढ़ी गंडक, बागमती, कोसी, महानंदा) में **तराई व नवीन खादर** तथा दक्षिण बिहार (सोन, पुनपुन, फल्गु) में **भांगर व टाल क्षेत्र** पाया जाता है, जो धान, गेहूँ, मक्का, गन्ना और मखाना की खेती के लिए सर्वोत्तम है।",
    "concept_md_en": "### Key Features of the Northern Plains\n- **Formation:** Built by alluvial deposits of the **Indus, Ganga, and Brahmaputra** river systems covering **7 lakh sq km** (2,400 km long, 240–320 km wide).\n- **Doab:** Fertile land between two rivers (*do* = two, *ab* = water); likewise **Punjab** means land of five rivers.\n- **Majuli:** World’s largest inhabited **riverine island**, located in the Brahmaputra River in Assam.\n- **Bihar’s Plain:** North Bihar (Gandak, Kosi, Bagmati, Mahananda) features **Terai and renewed Khadar**, while South Bihar (Son, Punpun) features **Bhangar and Tal wetlands**, making Bihar ideal for paddy, wheat, maize, sugarcane, and makhana.",
    "exam_tip_hi": "हर वर्ष पूछा जाने वाला 2-अंक प्रश्न: **\"भांगर और खादर में अंतर लिखें\"** — भांगर = पुरानी जलोढ़ (कंकड़युक्त, कम उपजाऊ, ऊँची); खादर = नई जलोढ़ (बाढ़ से नवीनीकृत, अत्यंत उपजाऊ)।",
    "exam_tip_en": "Perennial 2-mark question: **Bhangar vs Khadar** — Bhangar = older alluvium (kankar nodules, higher terrace); Khadar = newer alluvium (renewed every flood, ultra-fertile).",
    "glossary_terms": [
      {
        "term_hi": "भांगर एवं खादर",
        "term_en": "Bhangar and Khadar",
        "pronunciation_hi": "भां-गर ए-वं खा-दर",
        "definition_hi": "भांगर पुरानी जलोढ़ मिट्टी है जिसमें कंकड़ होते हैं, जबकि खादर बाढ़ के मैदानों में प्रतिवर्ष जमा होने वाली नई एवं सर्वाधिक उपजाऊ जलोढ़ मिट्टी है।",
        "definition_en": "Bhangar is older alluvium with calcareous kankar nodules; Khadar is younger, annually renewed, highly fertile floodplain alluvium."
      },
      {
        "term_hi": "दोआब (Doab)",
        "term_en": "Doab",
        "pronunciation_hi": "दो-आब",
        "definition_hi": "दो नदियों के बीच स्थित अत्यंत उपजाऊ जलोढ़ भूभाग (\"दो\" = दो, \"आब\" = जल)।",
        "definition_en": "Fertile alluvial land lying between two converging rivers (do = two, ab = water)."
      }
    ],
    "quick_check": {
      "q_hi": "असम की ब्रह्मपुत्र नदी में स्थित विश्व के सबसे बड़े आबाद नदी द्वीप का क्या नाम है?",
      "q_en": "What is the name of the world’s largest inhabited riverine island in the Brahmaputra?",
      "answer_hi": "माजुली द्वीप (Majuli Island, असम)।",
      "answer_en": "Majuli Island (Assam)."
    }
  },
  {
    "id": "sst9-4-sec4-plateau-islands",
    "order": 4,
    "heading_hi": "4. प्रायद्वीपीय पठार, थार मरुस्थल, तटीय मैदान एवं भारत के द्वीप समूह",
    "heading_en": "4. Peninsular Plateau, Thar Desert, Coastal Plains & Island Groups",
    "analogy_hi": "भारत किसी एक रंग का नहीं, बल्कि संपूर्ण भूगोल का संग्रहालय है — उत्तर में बर्फीला हिमालय, बीच में बिहार-यूपी का हरा-भरा मैदान, पश्चिम में सुनहरी रेत का **थार मरुस्थल**, दक्षिण में खनिजों से भरा **दक्कन पठार**, और दोनों समुद्रों में मोतियों जैसे **लक्षद्वीप** और **अंडमान-निकोबार**!",
    "analogy_en": "India is a living museum of every landform on Earth — snow-clad Himalayas in the north, lush alluvial plains of Bihar-UP in the middle, golden sands of the **Thar Desert** in the west, mineral-rich **Deccan Plateau** in the south, and twin island jewels — **Lakshadweep** and **Andaman-Nicobar**!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "पश्चिमी घाट बनाम पूर्वी घाट एवं लक्षद्वीप बनाम अंडमान-निकोबार",
      "title_en": "Western Ghats vs Eastern Ghats & Lakshadweep vs Andaman-Nicobar",
      "headers_hi": [
        "भौतिक इकाई",
        "स्थिति व निर्माण",
        "सर्वोच्च शिखर / विशेषता"
      ],
      "headers_en": [
        "Physical Unit",
        "Location & Origin",
        "Highest Peak / Key Feature"
      ],
      "rows": [
        {
          "cells_hi": [
            "पश्चिमी घाट (सह्याद्रि)",
            "दक्कन पठार का पश्चिमी किनारा; सतत (केवल थाल, भोर, पाल घाट दर्रे)",
            "अनाईमुडी (2,695 मी — दक्षिण भारत का सर्वोच्च), दोदाबेट्टा (2,637 मी)"
          ],
          "cells_en": [
            "Western Ghats (Sahyadri)",
            "Western edge of Deccan; continuous (Thal, Bhor, Pal Ghat passes)",
            "Anai Mudi (2,695 m — highest in South India), Doda Betta (2,637 m)"
          ]
        },
        {
          "cells_hi": [
            "पूर्वी घाट",
            "दक्कन पठार का पूर्वी किनारा; महानदी-गोदावरी-कृष्णा द्वारा कटा-छँटा",
            "महेंद्रगिरि (1,501 मी); औसत ऊँचाई 600 मी (पश्चिमी घाट 900–1,600 मी)"
          ],
          "cells_en": [
            "Eastern Ghats",
            "Eastern edge of Deccan; discontinuous & dissected by rivers",
            "Mahendragiri (1,501 m); avg. height 600 m (vs 900–1,600 m West)"
          ]
        },
        {
          "cells_hi": [
            "लक्षद्वीप समूह",
            "अरब सागर में केरल के मालाबार तट के पास; प्रवाल (Coral) से निर्मित",
            "क्षेत्रफल मात्र 32 वर्ग किमी; राजधानी कावारत्ती; पिटली पक्षी अभयारण्य"
          ],
          "cells_en": [
            "Lakshadweep Islands",
            "Arabian Sea off Malabar coast; formed by Coral Polyps",
            "Tiny area 32 sq km; capital Kavaratti; Pitti bird sanctuary"
          ]
        },
        {
          "cells_hi": [
            "अंडमान एवं निकोबार",
            "बंगाल की खाड़ी में; जलमग्न पर्वत श्रेणियों के शिखर",
            "राजधानी पोर्ट ब्लेयर; भारत का एकमात्र सक्रिय ज्वालामुखी बैरन द्वीप"
          ],
          "cells_en": [
            "Andaman & Nicobar",
            "Bay of Bengal; elevated submarine mountain chains",
            "Capital Port Blair; India’s only active volcano on Barren Island"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रायद्वीपीय पठार (भारत का प्राचीनतम भूभाग)\n- **गोंडवाना भूमि** के टूटने से बना प्राचीन क्रिस्टलीय, आग्नेय व रूपांतरित शैलों का मेज़ जैसा पठार (खनिजों का भंडार — बिहार का कैमूर-रोहतास व झारखंड का छोटानागपुर पठार इसी का हिस्सा हैं)।\n- **दो मुख्य भाग:** (1) **मध्य उच्चभूमि** (नर्मदा के उत्तर: मालवा, बुंदेलखंड, बघेलखंड व छोटानागपुर पठार); (2) **दक्कन का पठार** (नर्मदा के दक्षिण त्रिभुजाकार भूभाग)। यहाँ ज्वालामुखी लावा से बनी **काली मिट्टी (दक्कन ट्रैप)** कपास की खेती के लिए प्रसिद्ध है।\n\n### भारतीय मरुस्थल (थार) और तटीय मैदान\n- **थार मरुस्थल (राजस्थान):** अरावली पहाड़ी के पश्चिम में स्थित; वार्षिक वर्षा 150 मिमी से कम। एकमात्र बड़ी नदी **लूनी** है। अर्धचंद्राकार बालू के टीलों को **बरकान (Barchans)** कहते हैं।\n- **पश्चिमी तटीय मैदान (3 भाग):** उत्तरी भाग **कोंकण** (मुंबई–गोवा), मध्य भाग **कन्नड़**, दक्षिणी भाग **मालाबार** (केरल)।\n- **पूर्वी तटीय मैदान (2 भाग):** उत्तरी भाग **उत्तरी सरकार**, दक्षिणी भाग **कोरोमंडल तट** (तमिलनाडु)। भारत की सबसे बड़ी खारे पानी की झील **चिल्का झील (ओडिशा)** महानदी डेल्टा के दक्षिण में है।",
    "concept_md_en": "### The Peninsular Plateau (India’s Oldest Landmass)\n- Formed from the breakup of **Gondwanaland** with ancient crystalline, igneous, and metamorphic rocks — India’s mineral storehouse (extending into Kaimur-Rohtas of Bihar and Chotanagpur).\n- **Two Divisions:** (1) **Central Highlands** north of the Narmada (Malwa, Bundelkhand, Chotanagpur); (2) triangular **Deccan Plateau** south of the Narmada, famous for volcanic black-soil **Deccan Trap**.\n\n### Indian Desert (Thar) & Coastal Plains\n- **Thar Desert (Rajasthan):** West of Aravali hills; rainfall below 150 mm/year; **Luni** is the only large river; crescent-shaped dunes are called **Barchans**.\n- **Western Coastal Plain:** **Konkan** (Mumbai–Goa), **Kannad** (central), and **Malabar** (Kerala).\n- **Eastern Coastal Plain:** **Northern Circar** (north) and **Coromandel Coast** (south). **Chilika Lake** (Odisha) is India’s largest saltwater lagoon.",
    "exam_tip_hi": "5 सुपर-हिट OMR तथ्य: **प्रवाल द्वीप = लक्षद्वीप**, **एकमात्र सक्रिय ज्वालामुखी = बैरन द्वीप (अंडमान)**, **थार की प्रमुख नदी = लूनी**, **दक्षिण भारत की सर्वोच्च चोटी = अनाईमुडी (2,695 मी)**, **पूर्वी घाट की सर्वोच्च चोटी = महेंद्रगिरि (1,501 मी)**।",
    "exam_tip_en": "5 guaranteed OMR facts: **Coral islands = Lakshadweep**, **Only active volcano = Barren Island**, **Thar river = Luni**, **Highest peak in South India = Anai Mudi**, **Eastern Ghats peak = Mahendragiri**.",
    "glossary_terms": [
      {
        "term_hi": "बरकान (Barchans)",
        "term_en": "Barchans",
        "pronunciation_hi": "बर-कान",
        "definition_hi": "थार मरुस्थल में पवन द्वारा निर्मित अर्धचंद्राकार (आधे चाँद जैसे) बालू के टीले।",
        "definition_en": "Crescent-shaped wind-blown sand dunes commonly found across the Thar Desert."
      },
      {
        "term_hi": "प्रवाल (Coral Polyps)",
        "term_en": "Coral Polyps",
        "pronunciation_hi": "प्र-वाल",
        "definition_hi": "कम गहरे, गर्म व स्वच्छ समुद्री जल में रहने वाले सूक्ष्म जीव जिनके कैल्शियम कार्बोनेट स्राव से लक्षद्वीप जैसे प्रवाल द्वीप बनते हैं।",
        "definition_en": "Short-lived microscopic marine organisms in warm shallow seas whose calcium carbonate skeletons build coral islands like Lakshadweep."
      }
    ],
    "quick_check": {
      "q_hi": "भारत का एकमात्र सक्रिय ज्वालामुखी किस द्वीप पर स्थित है?",
      "q_en": "On which island is India’s only active volcano located?",
      "answer_hi": "अंडमान एवं निकोबार द्वीप समूह के बैरन द्वीप (Barren Island) पर।",
      "answer_en": "On Barren Island in the Andaman and Nicobar Islands."
    }
  },
  {
    "id": "sst9-4-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 पुस्तक **भारत: भूमि एवं लोग** के पाठ 1 (स्थिति एवं विस्तार) और पाठ 2 (भौतिक स्वरूप) के सभी अभ्यास प्रश्नों के सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "Every back-exercise from SCERT Bihar Class 9 Geography **Bharat: Bhumi Evam Log** Chapters 1 & 2 is solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — भारत की स्थिति व भौतिक स्वरूप मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — India Size, Location & Physical Features Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "कर्क रेखा किस राज्य से नहीं गुजरती है? (राजस्थान/ओडिशा/छत्तीसगढ़/त्रिपुरा)",
            "ओडिशा (तथा बिहार से भी नहीं गुजरती)"
          ],
          "cells_en": [
            "Objective 1",
            "Through which state does the Tropic of Cancer NOT pass?",
            "Odisha (and not Bihar either)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "भारत का सबसे पूर्वी देशांतर कौन-सा है?",
            "97°25' पूर्व (अरुणाचल प्रदेश)"
          ],
          "cells_en": [
            "Objective 2",
            "Which is the easternmost longitude of India?",
            "97°25'E (Arunachal Pradesh)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "क्षेत्रफल की दृष्टि से भारत का विश्व में कौन-सा स्थान है?",
            "7वाँ स्थान (32.8 लाख वर्ग किमी, विश्व का 2.4%)"
          ],
          "cells_en": [
            "Objective 3",
            "What is India’s global rank by land area?",
            "7th largest (32.8 lakh sq km, 2.4% of world)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "एक स्थलीय भाग जो तीन ओर से समुद्र से घिरा हो, क्या कहलाता है?",
            "प्रायद्वीप (Peninsula)"
          ],
          "cells_en": [
            "Objective 4",
            "A landmass bounded by sea on three sides is called?",
            "Peninsula"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "गोवा के दक्षिण में स्थित पश्चिमी तटीय पट्टी क्या कहलाती है?",
            "कन्नड़ तथा उसके दक्षिण मालाबार तट (उत्तर में कोंकण)"
          ],
          "cells_en": [
            "Objective 5",
            "Western coastal strip south of Goa is called?",
            "Kannad & Malabar coast (Konkan is Mumbai–Goa)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "पूर्वी घाट का सर्वोच्च शिखर कौन-सा है?",
            "महेंद्रगिरि (1,501 मीटर, ओडिशा)"
          ],
          "cells_en": [
            "Objective 6",
            "Highest peak of the Eastern Ghats?",
            "Mahendragiri (1,501 m, Odisha)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 1",
            "भारत की मानक याम्योत्तर रेखा ______ के मिर्ज़ापुर से गुजरती है।",
            "उत्तर प्रदेश (82°30' पूर्वी देशांतर)"
          ],
          "cells_en": [
            "Fill Blank 1",
            "India’s Standard Meridian passes through Mirzapur in ______.",
            "Uttar Pradesh (82°30'E)"
          ]
        },
        {
          "cells_hi": [
            "रिक्तस्थान 2",
            "भारत का सबसे प्राचीन भूभाग ______ है।",
            "प्रायद्वीपीय पठार (गोंडवाना भूमि)"
          ],
          "cells_en": [
            "Fill Blank 2",
            "India’s oldest geological landmass is ______.",
            "Peninsular Plateau (Gondwanaland)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु एवं दीर्घ प्रश्नोत्तर\n1. **अरुणाचल प्रदेश और गुजरात के स्थानीय समय में 2 घंटे का अंतर क्यों है, फिर भी घड़ियाँ एक ही समय क्यों दिखाती हैं?**\n   गुजरात ($68^\\circ 7'\\text{E}$) और अरुणाचल प्रदेश ($97^\\circ 25'\\text{E}$) के बीच लगभग $30^\\circ$ देशांतर का अंतर है। प्रति $1^\\circ$ पर 4 मिनट के हिसाब से $30 \\times 4 = 120$ मिनट (2 घंटे) का अंतर होता है। पूरे देश में एकरूपता हेतु **$82^\\circ 30'\\text{E}$** को भारतीय मानक याम्योत्तर माना गया है, इसलिए घड़ियाँ एक ही समय दिखाती हैं।\n2. **कन्याकुमारी और कश्मीर में दिन-रात की अवधि में अंतर क्यों है?**\n   कन्याकुमारी ($8^\\circ 4'\\text{N}$) विषुवत वृत्त के बहुत पास है, इसलिए वहाँ दिन-रात लगभग बराबर रहते हैं। कश्मीर ($37^\\circ 6'\\text{N}$) विषुवत वृत्त से दूर होने के कारण वहाँ गर्मियों और सर्दियों में दिन-रात की अवधि में बड़ा अंतर दिखता है।\n3. **हिंद महासागर में भारत की केंद्रीय स्थिति से क्या लाभ हैं?**\n   भारत की लंबी तटरेखा (7,516.6 किमी) और दक्कन प्रायद्वीप के कारण भारत पश्चिमी एशिया, अफ्रीका, यूरोप (स्वेज़ नहर से) तथा पूर्वी एशिया से समुद्री व्यापार के केंद्र में स्थित है। इसी कारण इस महासागर का नाम **हिंद महासागर** पड़ा।",
    "concept_md_en": "### SCERT Bihar Exercises — Short & Long Solutions\n1. **Why is there a 2-hour time lag between Arunachal Pradesh and Gujarat, yet watches show the same time?**\n   There is nearly $30^\\circ$ longitude difference between Gujarat ($68^\\circ 7'\\text{E}$) and Arunachal ($97^\\circ 25'\\text{E}$), giving $30 \\times 4 = 120$ minutes (2 hours). To avoid confusion nationwide, the central meridian $82^\\circ 30'\\text{E}$ sets one standard IST for all watches.\n2. **Why is day–night duration difference small at Kanyakumari but large in Kashmir?**\n   Kanyakumari ($8^\\circ 4'\\text{N}$) lies close to the Equator where sun rays stay nearly vertical year-round, whereas Kashmir ($37^\\circ 6'\\text{N}$) lies far north with wide seasonal day-length shifts.\n3. **Significance of India’s central location at the head of the Indian Ocean:**\n   The protruding Deccan Peninsula connects India easily to West Asia, Africa, Europe (via Suez Canal), and Southeast Asia — explaining why the ocean is named after India.",
    "exam_tip_hi": "भूगोल में **30 डिग्री × 4 मिनट = 120 मिनट (2 घंटे)** वाला गणना चरण लिख देने से 2/2 अंक पक्के मिलते हैं!",
    "exam_tip_en": "Showing the exact step **30 degrees × 4 minutes = 120 minutes (2 hours)** secures instant full marks in Geography!",
    "glossary_terms": [
      {
        "term_hi": "प्रायद्वीप (Peninsula)",
        "term_en": "Peninsula",
        "pronunciation_hi": "प्रा-य-द्वीप",
        "definition_hi": "स्थल का वह विशाल भाग जो तीन ओर से जल/समुद्र से घिरा हो (जैसे भारत का दक्षिणी दक्कन प्रायद्वीप)।",
        "definition_en": "A large landmass surrounded by water on three sides (such as India’s Deccan Peninsula)."
      }
    ],
    "quick_check": {
      "q_hi": "1869 में स्वेज़ नहर खुलने से भारत और यूरोप के बीच की दूरी कितनी कम हो गई?",
      "q_en": "By how much did the 1869 opening of the Suez Canal shorten India–Europe distance?",
      "answer_hi": "लगभग 7,000 किलोमीटर।",
      "answer_en": "By approximately 7,000 kilometres."
    }
  },
  {
    "id": "sst9-4-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "भारत की स्थिति-विस्तार और भौतिक स्वरूप से हर साल कक्षा 9 में मानचित्र, आंकड़े और अंतर वाले प्रश्न पूछे जाते हैं — नीचे दिया गया मॉडल बैंक आपकी 100% तैयारी कराएगा!",
    "analogy_en": "India’s coordinates and physical divisions carry guaranteed data, comparison, and map questions every year — revise this model bank thoroughly!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 4",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 4",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "भारत की स्थलीय सीमा की कुल लंबाई कितनी है?",
            "15,200 किमी (तटीय सीमा द्वीपों सहित 7,516.6 किमी)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Total length of India’s land frontier?",
            "15,200 km (coastline with islands 7,516.6 km)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "भारत के किस द्वीप समूह का निर्माण प्रवाल (Coral) से हुआ है?",
            "लक्षद्वीप समूह (अरब सागर)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Which Indian island group is of coral origin?",
            "Lakshadweep Islands (Arabian Sea)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "थार मरुस्थल की एकमात्र बड़ी नदी कौन-सी है?",
            "लूनी नदी"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which is the only large river in the Thar Desert?",
            "Luni River"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "भांगर और खादर में दो प्रमुख अंतर लिखें।",
            "भांगर: पुरानी जलोढ़, कंकड़युक्त, बाढ़ से ऊपर; खादर: नई जलोढ़, प्रतिवर्ष नवीनीकृत, सर्वाधिक उपजाऊ।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "Write two differences between Bhangar and Khadar.",
            "Bhangar: old alluvium with kankar, higher; Khadar: annually renewed, finest & most fertile."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "भारत के प्रमुख भौतिक प्रदेशों का नाम लिखकर हिमालय और उत्तरी मैदान का वर्णन करें।",
            "सभी 6 प्रदेशों के नाम + हिमाद्रि/हिमाचल/शिवालिक + भाबर/तराई/भांगर/खादर व बिहार का मैदान।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Name India’s physical divisions and describe Himalayas & Northern Plains.",
            "List all 6 units + Himadri/Himachal/Shiwalik + Bhabar/Terai/Bhangar/Khadar & Bihar."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 भूगोल परीक्षक टिप्स (पूरे अंक की कुंजी)\n1. **अंतर वाले प्रश्न (भांगर-खादर, पश्चिमी-पूर्वी घाट):** हमेशा 2-कॉलम तालिका बनाकर कम-से-कम 3 स्पष्ट बिंदु लिखें।\n2. **संख्यात्मक तथ्य रेखांकित करें:** **32.8 लाख वर्ग किमी**, **2.4%**, **7वाँ स्थान**, **15,200 किमी**, **7,516.6 किमी**, **$82^\\circ 30'\\text{E}$**, **$23^\\circ 30'\\text{N}$** — ये 7 आंकड़े याद हों तो इस पाठ का कोई भी OMR नहीं छूट सकता!",
    "concept_md_en": "### Geography Examiner Scoring Key\n1. **Difference questions (Bhangar–Khadar, Western–Eastern Ghats):** Always use a neat 2-column table with at least 3 sharp points.\n2. **Anchor numbers to underline:** **32.8 lakh sq km**, **2.4%**, **7th rank**, **15,200 km**, **7,516.6 km**, **$82^\\circ 30'\\text{E}$**, **$23^\\circ 30'\\text{N}$**.",
    "exam_tip_hi": "कर्क रेखा के 8 राज्यों का आसान बिहार-अनुकूल सूत्र: **\"गुजरात-राजस्थान-एमपी-छत्तीसगढ़-झारखंड-बंगाल-त्रिपुरा-मिज़ोरम\"** (पश्चिम से पूर्व क्रम में याद करें)!",
    "exam_tip_en": "West-to-East order of the 8 Tropic of Cancer states: **Gujarat → Rajasthan → MP → Chhattisgarh → Jharkhand → West Bengal → Tripura → Mizoram**!",
    "glossary_terms": [
      {
        "term_hi": "दक्कन ट्रैप",
        "term_en": "Deccan Trap",
        "pronunciation_hi": "दक-कन ट्रैप",
        "definition_hi": "प्रायद्वीपीय पठार का ज्वालामुखी लावा से निर्मित काली मिट्टी वाला क्षेत्र, जो कपास की खेती के लिए अत्यंत उपयुक्त है।",
        "definition_en": "Volcanic black-soil region of the Peninsular Plateau highly suited for cotton cultivation."
      }
    ],
    "quick_check": {
      "q_hi": "भारत के पश्चिमी तटीय मैदान के मुंबई से गोवा तक के उत्तरी भाग को क्या कहा जाता है?",
      "q_en": "What is the northern stretch of the Western Coastal Plain from Mumbai to Goa called?",
      "answer_hi": "कोंकण तट (Konkan Coast)।",
      "answer_en": "The Konkan Coast."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "8°4'N–37°6'N",
      "fact_hi": "भारत की मुख्य भूमि का अक्षांशीय विस्तार (उत्तर-दक्षिण लंबाई: 3,214 किमी)।",
      "fact_en": "Latitudinal extent of Indian mainland (North–South length: 3,214 km)."
    },
    {
      "tag": "68°7'E–97°25'E",
      "fact_hi": "देशांतरीय विस्तार (पूर्व-पश्चिम चौड़ाई: 2,933 किमी; समय अंतर 2 घंटे)।",
      "fact_en": "Longitudinal extent (East–West width: 2,933 km; 2-hour time lag)."
    },
    {
      "tag": "82°30'E (IST)",
      "fact_hi": "भारतीय मानक याम्योत्तर (मिर्ज़ापुर, उ.प्र.) — GMT से +5 घंटे 30 मिनट आगे।",
      "fact_en": "Indian Standard Meridian (Mirzapur, UP) — GMT +5 hours 30 minutes."
    },
    {
      "tag": "23°30'N",
      "fact_hi": "कर्क रेखा — भारत के 8 राज्यों से गुजरती है (बिहार से नहीं, झारखंड से)।",
      "fact_en": "Tropic of Cancer — crosses 8 Indian states (through Jharkhand, not Bihar)."
    },
    {
      "tag": "32.8 Lakh sq km",
      "fact_hi": "विश्व के कुल क्षेत्रफल का 2.4%; भारत 7वाँ सबसे बड़ा देश (स्थलीय सीमा 15,200 किमी)।",
      "fact_en": "2.4% of world land area; 7th largest country (land border 15,200 km)."
    },
    {
      "tag": "1869",
      "fact_hi": "स्वेज़ नहर खुलने से भारत-यूरोप की समुद्री दूरी 7,000 किमी घटी।",
      "fact_en": "Suez Canal opened, cutting India–Europe sea route by 7,000 km."
    },
    {
      "tag": "Himalayas",
      "fact_hi": "3 श्रेणियाँ: हिमाद्रि (एवरेस्ट/कंचनजंघा), हिमाचल (पर्यटन स्थल), शिवालिक (दून व बिहार की सोमेश्वर पहाड़ी)।",
      "fact_en": "3 parallel ranges: Himadri, Himachal, and Shiwalik (Duns & Bihar’s Someshwar Hills)."
    },
    {
      "tag": "Islands",
      "fact_hi": "लक्षद्वीप = प्रवाल द्वीप (अरब सागर); अंडमान-निकोबार = बैरन द्वीप सक्रिय ज्वालामुखी (बंगाल की खाड़ी)।",
      "fact_en": "Lakshadweep = coral islands (Arabian Sea); Barren Island = active volcano (Andaman)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "कर्क रेखा ($23^\\circ 30'\\text{N}$) और भारतीय मानक याम्योत्तर ($82^\\circ 30'\\text{E}$) के मान आपस में बदल देना।",
      "mistake_en": "Confusing Tropic of Cancer ($23^\\circ 30'\\text{N}$) with IST Meridian ($82^\\circ 30'\\text{E}$).",
      "fix_hi": "कर्क रेखा = $23^\\circ 30'\\text{N}$ (अक्षांश, क्षैतिज); मानक समय = $82^\\circ 30'\\text{E}$ (देशांतर, लंबवत)।",
      "fix_en": "Tropic of Cancer = $23^\\circ 30'\\text{N}$ (latitude); IST = $82^\\circ 30'\\text{E}$ (longitude)."
    },
    {
      "mistake_hi": "भांगर को नई जलोढ़ और खादर को पुरानी जलोढ़ लिख देना।",
      "mistake_en": "Swapping Bhangar (old) and Khadar (new) alluvium.",
      "fix_hi": "याद रखें: \"ख\" से खाद (उपजाऊ) = खादर (नई, सबसे उपजाऊ जलोढ़); भांगर = पुरानी, कंकड़युक्त।",
      "fix_en": "Mnemonic: Khadar = Khad (fertile new soil); Bhangar = older soil with kankar."
    },
    {
      "mistake_hi": "पूर्वी घाट को पश्चिमी घाट से अधिक ऊँचा और सतत मान लेना।",
      "mistake_en": "Thinking Eastern Ghats are higher and more continuous than Western Ghats.",
      "fix_hi": "पश्चिमी घाट अधिक ऊँचे (900–1,600 मी) व सतत हैं; पूर्वी घाट कम ऊँचे (600 मी) व नदियों से कटे-छँटे हैं।",
      "fix_en": "Western Ghats are higher (900–1,600 m) and continuous; Eastern Ghats are lower (600 m) and dissected."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भारत का अक्षांशीय-देशांतरीय विस्तार, कर्क रेखा व IST",
      "topic_en": "India’s Coordinates, Tropic of Cancer & IST",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "हिमालय की 3 श्रेणियाँ (हिमाद्रि, हिमाचल, शिवालिक)",
      "topic_en": "Three Parallel Ranges of Himalayas",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भाबर, तराई, भांगर एवं खादर (बिहार का मैदान)",
      "topic_en": "Bhabar, Terai, Bhangar & Khadar (Bihar)",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "पश्चिमी बनाम पूर्वी घाट व लक्षद्वीप बनाम अंडमान-निकोबार",
      "topic_en": "Western vs Eastern Ghats & Island Groups",
      "years": [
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
  'bseb-9-sst-ch4',
  3,
  'विद्यार्थी भारत के अक्षांशीय-देशांतरीय विस्तार व 2-घंटे समय अंतर की गणना करेंगे, कर्क रेखा के 8 राज्य पहचानेंगे, हिमालय की 3 श्रेणियों व बिहार के खादर-भांगर मैदान को समझेंगे तथा सभी 6 भौतिक प्रदेशों की तुलना कर सकेंगे।',
  'Students will compute India’s 2-hour East-West time lag, identify the 8 Tropic of Cancer states, map the 3 Himalayan ranges and Bihar’s Khadar-Bhangar plain, and compare all 6 physiographic units.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "स्थिति, आकार, कर्क रेखा व IST गणना",
    "phase_en": "Location, Size, Tropic of Cancer & IST Calculation",
    "teacher_action_hi": "ब्लैकबोर्ड पर भारत का सरल रेखाचित्र बनाकर $8^\\circ 4'\\text{N}$–$37^\\circ 6'\\text{N}$, $68^\\circ 7'\\text{E}$–$97^\\circ 25'\\text{E}$, कर्क रेखा व $82^\\circ 30'\\text{E}$ अंकित करें और $30 \\times 4 = 120$ मिनट सिद्ध करें।",
    "teacher_action_en": "Sketch India’s outline on the board marking coordinates, Tropic of Cancer, and $82^\\circ 30'\\text{E}$, proving $30 \\times 4 = 120$ minutes.",
    "student_check_hi": "पूछें: क्या कर्क रेखा बिहार से गुजरती है? भारत का क्षेत्रफल कितना है?",
    "student_check_en": "Ask: Does the Tropic of Cancer cross Bihar? What is India’s total land area?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "हिमालय पर्वत व उत्तर का विशाल मैदान (बिहार विशेष)",
    "phase_en": "Himalayas & Northern Plains (Bihar Focus)",
    "teacher_action_hi": "मेज़ पर कपड़े की तहें बनाकर वलित पर्वत (टेथिस सागर) दिखाएँ; हिमाद्रि-हिमाचल-शिवालिक और भाबर-तराई-भांगर-खादर की तुलना करें।",
    "teacher_action_en": "Demonstrate fold mountains with a cloth fold; compare Himadri-Himachal-Shiwalik and Bhabar-Terai-Bhangar-Khadar.",
    "student_check_hi": "दो छात्रों से बिहार के दियारा की खादर मिट्टी और सोमेश्वर पहाड़ी के बारे में पूछें।",
    "student_check_en": "Cold-call two students on Bihar’s Diara Khadar soil and Someshwar Hills."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "प्रायद्वीपीय पठार, थार, तटीय मैदान व द्वीप समूह",
    "phase_en": "Peninsular Plateau, Thar, Coasts & Islands",
    "teacher_action_hi": "पश्चिमी बनाम पूर्वी घाट व लक्षद्वीप बनाम अंडमान-निकोबार की तालिका बोर्ड पर लिखवाकर 5-अंक मानचित्र-आधारित उत्तर का अभ्यास कराएँ।",
    "teacher_action_en": "Tabulate Western vs Eastern Ghats and Lakshadweep vs Andaman-Nicobar and model a 5-mark answer.",
    "student_check_hi": "पूरी कक्षा से सभी 6 भौतिक प्रदेशों के नाम क्रम में बुलवाएँ।",
    "student_check_en": "Have the class recite all 6 physiographic divisions in order."
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "भारत के 7 महा-आंकड़े (OMR कुंजी)",
    "heading_en": "India’s 7 Must-Know Figures",
    "points_hi": [
      "अक्षांश: 8°4'N – 37°6'N | देशांतर: 68°7'E – 97°25'E",
      "कर्क रेखा: 23°30'N (8 राज्य) | मानक समय (IST): 82°30'E मिर्ज़ापुर (+5:30 GMT)",
      "क्षेत्रफल: 32.8 लाख वर्ग किमी (2.4%, 7वाँ स्थान) | स्वेज़ नहर: 1869 (7,000 किमी कमी)",
      "स्थलीय सीमा: 15,200 किमी | कुल तटरेखा (द्वीपों सहित): 7,516.6 किमी"
    ],
    "points_en": [
      "Latitude: 8°4'N – 37°6'N | Longitude: 68°7'E – 97°25'E",
      "Tropic of Cancer: 23°30'N (8 states) | IST: 82°30'E Mirzapur (+5:30 GMT)",
      "Area: 32.8 lakh sq km (2.4%, 7th largest) | Suez Canal: 1869 (-7,000 km)",
      "Land border: 15,200 km | Total coastline (with islands): 7,516.6 km"
    ]
  },
  {
    "heading_hi": "6 भौतिक प्रदेश — त्वरित सार",
    "heading_en": "6 Physical Divisions — Quick Summary",
    "points_hi": [
      "1. हिमालय: हिमाद्रि → हिमाचल → शिवालिक (बिहार की सोमेश्वर श्रेणी)",
      "2. उत्तरी मैदान: भाबर → तराई → भांगर (पुरानी) → खादर (नई जलोढ़, बिहार)",
      "3. प्रायद्वीपीय पठार (प्राचीनतम) | 4. थार मरुस्थल (लूनी, बरकान)",
      "5. तटीय मैदान (कोंकण-मालाबार / कोरोमंडल) | 6. लक्षद्वीप (प्रवाल) व अंडमान (बैरन ज्वालामुखी)"
    ],
    "points_en": [
      "1. Himalayas: Himadri → Himachal → Shiwalik (Bihar’s Someshwar)",
      "2. Northern Plains: Bhabar → Terai → Bhangar (old) → Khadar (new, Bihar)",
      "3. Peninsular Plateau (oldest) | 4. Thar Desert (Luni, Barchans)",
      "5. Coastal Plains (Konkan-Malabar / Coromandel) | 6. Lakshadweep & Andaman-Nicobar"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "मेज़-रूमाल से हिमालय निर्माण प्रदर्शन",
    "title_en": "Tablecloth Fold Mountain Demo",
    "materials_hi": "कक्षा का एक साधारण रूमाल या कागज़ की शीट",
    "materials_en": "A simple handkerchief or sheet of paper",
    "steps_hi": "दो छात्र दोनों सिरों से कागज़/रूमाल को धीरे-धीरे बीच की ओर धकेलें — उठती हुई लहरें दिखाकर समझाएँ कि टेथिस सागर से हिमालय (नवीन वलित पर्वत) कैसे बना।",
    "steps_en": "Have two students push opposite edges of a cloth inward so rising folds demonstrate how the Himalayas formed from the Tethys Sea."
  },
  {
    "title_hi": "कर्क रेखा रेलगाड़ी (8 राज्य क्रम खेल)",
    "title_en": "Tropic of Cancer Train (8 States Game)",
    "materials_hi": "8 छात्रों के हाथ में राज्य-नाम की पर्चियाँ",
    "materials_en": "8 state-name paper slips",
    "steps_hi": "8 छात्रों को पश्चिम से पूर्व (गुजरात से मिज़ोरम) क्रम में खड़ा करें और बीच में \"बिहार\" की पर्ची वाले छात्र को ठीक झारखंड के उत्तर में खड़ा कर अंतर स्पष्ट करें।",
    "steps_en": "Line up 8 students West-to-East (Gujarat to Mizoram) and place a \"Bihar\" student just north of Jharkhand to cement the geography."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारत के 6 भौतिक प्रदेशों के नाम तथा कर्क रेखा से गुजरने वाले 8 राज्यों के नाम लिखकर याद करें।",
    "task_en": "Write and memorise India’s 6 physical divisions and 8 Tropic of Cancer states."
  },
  {
    "level": "BOARD",
    "task_hi": "भांगर बनाम खादर तथा पश्चिमी घाट बनाम पूर्वी घाट में 3-3 अंतर तालिका बनाकर लिखें।",
    "task_en": "Write 3 tabular differences each for Bhangar vs Khadar and Western vs Eastern Ghats."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "भारत का स्वच्छ मानचित्र बनाकर कर्क रेखा, मानक याम्योत्तर (82°30'E), हिमालय, थार, दक्कन पठार और बिहार को दर्शाइए।",
    "task_en": "Sketch India’s map marking Tropic of Cancer, IST (82°30'E), Himalayas, Thar, Deccan Plateau, and Bihar."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि हिमालय भारत का सबसे पुराना भूभाग है क्योंकि यह सबसे ऊँचा है।",
    "misconception_en": "Students think the Himalayas are India’s oldest landmass because they are the tallest.",
    "correction_hi": "स्पष्ट करें: हिमालय \"नवीन वलित पर्वत\" है, जबकि दक्षिणी \"प्रायद्वीपीय पठार\" (गोंडवाना भूमि) भारत का प्राचीनतम व स्थिर भूभाग है।",
    "correction_en": "Clarify: Himalayas are young fold mountains, while the Peninsular Plateau (Gondwanaland) is India’s oldest landmass."
  },
  {
    "misconception_hi": "छात्र माउंट एवरेस्ट को भारत में स्थित मानते हैं।",
    "misconception_en": "Students assume Mt. Everest lies inside India.",
    "correction_hi": "स्पष्ट करें कि माउंट एवरेस्ट (8,848 मी) नेपाल में है; भारत में स्थित हिमालय की सबसे ऊँची चोटी कंचनजंघा (8,598 मी, सिक्किम) है।",
    "correction_en": "Clarify that Mt. Everest (8,848 m) is in Nepal; Kanchenjunga (8,598 m, Sikkim) is the highest Himalayan peak in India."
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
    '10000031-0004-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch4', 'IST Meridian', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'भारतीय मानक याम्योत्तर (IST) किस देशांतर को माना गया है और यह कहाँ से गुजरती है?',
    'Which longitude is adopted as the Indian Standard Meridian (IST) and where does it pass?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "भारत की मानक याम्योत्तर रेखा का मान क्या है, यह कहाँ से गुजरती है और GMT से कितना आगे है?",
  "front_en": "What is India’s Standard Meridian value, where does it pass, and how far ahead of GMT is it?",
  "back_hi": "82°30' पूर्वी देशांतर को भारत की मानक याम्योत्तर रेखा माना गया है, जो उत्तर प्रदेश के मिर्ज़ापुर से गुजरती है। भारतीय मानक समय (IST) ग्रीनविच माध्य समय (GMT) से 5 घंटे 30 मिनट आगे है।",
  "back_en": "82°30'E longitude passing through Mirzapur (Uttar Pradesh) is India’s Standard Meridian. Indian Standard Time (IST) is 5 hours 30 minutes ahead of GMT.",
  "pronunciation_hi": "ब-या-सी डि-ग्री तीस मि-नट पूर-वी दे-शां-तर",
  "mnemonic_hi": "82°30'E (मिर्ज़ापुर) = पूरे भारत की एक घड़ी (+5:30 GMT)!",
  "mnemonic_en": "82°30'E (Mirzapur) = One clock for all India (+5:30 GMT)!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Bhangar vs Khadar', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    'उत्तर के विशाल मैदान (बिहार सहित) में "भांगर" और "खादर" मिट्टी में क्या अंतर है?',
    'What is the difference between "Bhangar" and "Khadar" soils in the Northern Plains?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "गंगा के मैदान में \"भांगर\" और \"खादर\" जलोढ़ मिट्टी में मुख्य अंतर क्या है?",
  "front_en": "What is the main difference between Bhangar and Khadar alluvial soils?",
  "back_hi": "भांगर पुरानी जलोढ़ मिट्टी है जो बाढ़ के मैदान से ऊँची होती है और इसमें चूनेदार \"कंकड़\" पाए जाते हैं। खादर प्रतिवर्ष बाढ़ के पानी से जमा होने वाली नई, महीन और सर्वाधिक उपजाऊ जलोढ़ मिट्टी है।",
  "back_en": "Bhangar is older alluvium forming higher terraces with calcareous \"kankar\" nodules. Khadar is newer, annually renewed floodplain alluvium that is finer and far more fertile.",
  "pronunciation_hi": "भां-गर और खा-दर",
  "mnemonic_hi": "खादर = खाद जैसी नई उपजाऊ मिट्टी; भांगर = पुरानी कंकड़युक्त मिट्टी!",
  "mnemonic_en": "Khadar = fresh fertile new silt; Bhangar = older soil with kankar!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Physiographic Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A की भू-आकृतिक विशेषता को स्तंभ B के सही भारतीय क्षेत्र से मिलाएँ:',
    'Match each physiographic feature in Column A with its exact Indian region in Column B:',
    NULL, NULL,
    'अनाईमुडी पश्चिमी घाट में, महेंद्रगिरि पूर्वी घाट में, बैरन द्वीप अंडमान में और बरकान थार मरुस्थल में।', 'Anai Mudi is in Western Ghats, Mahendragiri in Eastern Ghats, Barren Island in Andaman, and Barchans in Thar.',
    'अनाईमुडी — पश्चिमी घाट; महेंद्रगिरि — पूर्वी घाट; बैरन द्वीप — अंडमान-निकोबार; बरकान बालू टीले — थार मरुस्थल।', 'Anai Mudi — Western Ghats; Mahendragiri — Eastern Ghats; Barren Island — Andaman-Nicobar; Barchans — Thar Desert.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक भौगोलिक पहचान को उसके सही प्रदेश से मिलाएँ",
  "instruction_en": "Match each geographic feature with its region",
  "pairs": [
    {
      "id": "g1",
      "left_hi": "अनाईमुडी (2,695 मी)",
      "left_en": "Anai Mudi (2,695 m)",
      "right_hi": "पश्चिमी घाट (दक्षिण भारत का सर्वोच्च शिखर)",
      "right_en": "Western Ghats (Highest in South India)"
    },
    {
      "id": "g2",
      "left_hi": "महेंद्रगिरि (1,501 मी)",
      "left_en": "Mahendragiri (1,501 m)",
      "right_hi": "पूर्वी घाट का सर्वोच्च शिखर",
      "right_en": "Highest peak of Eastern Ghats"
    },
    {
      "id": "g3",
      "left_hi": "बैरन द्वीप सक्रिय ज्वालामुखी",
      "left_en": "Barren Island Active Volcano",
      "right_hi": "अंडमान एवं निकोबार द्वीप समूह",
      "right_en": "Andaman and Nicobar Islands"
    },
    {
      "id": "g4",
      "left_hi": "बरकान व लूनी नदी",
      "left_en": "Barchans & Luni River",
      "right_hi": "भारतीय मरुस्थल (थार, राजस्थान)",
      "right_en": "The Indian Desert (Thar, Rajasthan)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch4', 'IST Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'भारतीय मानक याम्योत्तर के बारे में सटीक भौगोलिक वाक्य क्रम में बनाएँ:',
    'Arrange the tokens in order to form the accurate geographical statement on IST:',
    NULL, NULL,
    'मानक याम्योत्तर, मिर्ज़ापुर और उत्तर प्रदेश को क्रम में जोड़ें।', 'Order Indian Standard Meridian, Uttar Pradesh, and Mirzapur.',
    'भारत की मानक याम्योत्तर रेखा उत्तर प्रदेश के मिर्ज़ापुर से गुजरती है।', 'India’s Standard Meridian passes through Mirzapur in Uttar Pradesh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर भारतीय मानक याम्योत्तर का वाक्य पूरा करें",
  "prompt_en": "Order the tokens to complete the Indian Standard Meridian fact",
  "grammar_formula": "रेखा + राज्य + नगर + क्रिया",
  "tokens": [
    "भारत की मानक याम्योत्तर रेखा",
    "उत्तर प्रदेश के",
    "मिर्ज़ापुर से",
    "गुजरती है"
  ],
  "distractors": [
    "बिहार के",
    "कन्याकुमारी से",
    "रुकती है"
  ],
  "correct_sentence": "भारत की मानक याम्योत्तर रेखा उत्तर प्रदेश के मिर्ज़ापुर से गुजरती है",
  "pronunciation_hi": "भा-रत की मा-नक याम-योत-तर रे-खा उत-तर प्र-देश के मिर-ज़ा-पुर से गु-जर-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Coral Islands Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'लक्षद्वीप समूह के निर्माण और स्थिति से जुड़ा शुद्ध वाक्य क्रम में जोड़ें:',
    'Assemble the accurate statement on the location and origin of Lakshadweep Islands:',
    NULL, NULL,
    'अरब सागर, लक्षद्वीप और प्रवाल द्वीप को क्रम में रखें।', 'Connect Arabian Sea, Lakshadweep, and coral origin.',
    'अरब सागर में स्थित लक्षद्वीप समूह छोटे प्रवाल द्वीपों से बना है।', 'Located in the Arabian Sea, the Lakshadweep group is composed of small coral islands.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "लक्षद्वीप समूह के बारे में सटीक भौगोलिक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to state the location and origin of Lakshadweep",
  "grammar_formula": "सागर + द्वीप समूह + निर्माण + क्रिया",
  "tokens": [
    "अरब सागर में स्थित",
    "लक्षद्वीप समूह",
    "छोटे प्रवाल द्वीपों से",
    "बना है"
  ],
  "distractors": [
    "बंगाल की खाड़ी में",
    "ज्वालामुखी से",
    "हिमनद से"
  ],
  "correct_sentence": "अरब सागर में स्थित लक्षद्वीप समूह छोटे प्रवाल द्वीपों से बना है",
  "pronunciation_hi": "अ-रब सा-गर में स्थि-त लक्ष-द्वीप स-मू-ह छो-टे प्र-वाल द्वी-पों से ब-ना है"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Time Lag & IST Logic', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'एक भूगोल यात्री सुबह 5:30 बजे अरुणाचल प्रदेश से गुजरात के अपने मित्र को फोन करता है — वहाँ अभी भी अंधेरा क्यों है और दोनों की घड़ियाँ एक ही समय क्यों दिखा रही हैं?',
    'A traveller calls from Arunachal Pradesh at 5:30 AM and finds it is still dark in Gujarat — why, yet both clocks show 5:30 AM?',
    NULL, NULL,
    'लगभग 30 डिग्री देशांतर का 2-घंटे अंतर और 82°30''E मानक याम्योत्तर का नियम याद करें।', 'Recall the 2-hour lag across ~30 degrees longitude and India’s unified 82°30''E IST meridian.',
    'पूर्व से पश्चिम लगभग 30° देशांतर विस्तार के कारण अरुणाचल में गुजरात से 2 घंटे पहले सूर्योदय होता है, किंतु पूरे भारत में 82°30''E (मिर्ज़ापुर) का एक ही मानक समय (IST) लागू होने से दोनों घड़ियाँ 5:30 दिखाती हैं।', 'Across ~30° of longitude, sunrise reaches Arunachal 2 hours before Gujarat, yet both clocks display 5:30 AM because all of India follows one Standard Meridian (82°30''E, Mirzapur).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "भारतीय मानक समय प्रयोगशाला (अरुणाचल बनाम गुजरात)",
  "scene_title_en": "Indian Standard Time Lab (Arunachal vs Gujarat)",
  "prompt_hi": "अरुणाचल (97°25'E) में धूप खिली है जबकि गुजरात (68°7'E) में अंधेरा है, पर दोनों जगह घड़ी 5:30 AM बजा रही है। सही वैज्ञानिक व्याख्या चुनें:",
  "prompt_en": "It is sunny in Arunachal (97°25'E) while still dark in Gujarat (68°7'E), yet both watches read 5:30 AM. Choose the exact geographic explanation:",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "भारत के पूर्वी व पश्चिमी छोर की तुलना",
    "title_en": "Comparison of India’s Eastern & Western Extremes",
    "headers_hi": [
      "स्थान",
      "देशांतर",
      "घड़ी का समय (IST)",
      "सूर्योदय स्थिति"
    ],
    "headers_en": [
      "Location",
      "Longitude",
      "Clock Time (IST)",
      "Sunrise Status"
    ],
    "rows": [
      {
        "cells_hi": [
          "अरुणाचल प्रदेश (पूर्व)",
          "97°25'E",
          "5:30 AM",
          "सूर्योदय हो चुका है"
        ],
        "cells_en": [
          "Arunachal Pradesh (East)",
          "97°25'E",
          "5:30 AM",
          "Sun has already risen"
        ]
      },
      {
        "cells_hi": [
          "गुजरात (पश्चिम)",
          "68°7'E",
          "5:30 AM",
          "लगभग 2 घंटे बाद सूर्योदय"
        ],
        "cells_en": [
          "Gujarat (West)",
          "68°7'E",
          "5:30 AM",
          "Sunrise ~2 hours later"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "क्योंकि गुजरात दक्षिणी गोलार्द्ध में और अरुणाचल उत्तरी गोलार्द्ध में स्थित है",
      "label_en": "Because Gujarat lies in the Southern Hemisphere and Arunachal in the Northern"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "क्योंकि गुजरात की घड़ियाँ खराब चलती हैं और कर्क रेखा समय रोक देती है",
      "label_en": "Because clocks run slower in Gujarat due to the Tropic of Cancer"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "क्योंकि भारत में पूर्व से पश्चिम केवल 5 डिग्री देशांतर का अंतर है",
      "label_en": "Because India spans only 5 degrees of longitude from east to west"
    },
    {
      "id": "c4",
      "icon": "Sparkles",
      "label_hi": "क्योंकि ~30° देशांतर से 2 घंटे का सूर्योदय अंतर है, पर पूरा देश 82°30'E का एक ही IST मानता है",
      "label_en": "Because ~30° longitude creates a 2-hour sunrise lag, while all of India follows 82°30'E IST"
    }
  ],
  "correct_choice_id": "c4",
  "feedback_correct_hi": "सटीक भौगोलिक विश्लेषण! पृथ्वी पश्चिम से पूर्व घूमती है (1° = 4 मिनट), अतः 30° देशांतर में 2 घंटे का अंतर होता है, पर 82°30'E के कारण पूरे भारत में एक ही मानक समय चलता है।",
  "feedback_correct_en": "Exact geographic reasoning! Earth rotates west-to-east at 4 min/degree (30° = 2 hours), yet 82°30'E keeps one uniform IST nationwide.",
  "feedback_wrong_hi": "फिर जाँचें: भारत पूरी तरह उत्तरी-पूर्वी गोलार्द्ध में है और ~30° देशांतर विस्तार के कारण 2 घंटे का सूर्योदय अंतर होता है।",
  "feedback_wrong_en": "Re-check: India lies wholly in the NE Hemisphere and spans ~30° of longitude, giving a 2-hour sunrise lag unified by 82°30'E IST."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch4', 'India Area Rank', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'क्षेत्रफल की दृष्टि से भारत का विश्व में कौन-सा स्थान है?',
    'What is India’s rank in the world in terms of total land area?',
    $json$[{"key":"A","text_hi":"सातवाँ (7वाँ)","text_en":"Seventh (7th)"},{"key":"B","text_hi":"दूसरा (2रा)","text_en":"Second (2nd)"},{"key":"C","text_hi":"पाँचवाँ (5वाँ)","text_en":"Fifth (5th)"},{"key":"D","text_hi":"नौवाँ (9वाँ)","text_en":"Ninth (9th)"}]$json$::jsonb, 'A',
    'रूस, कनाडा, USA, चीन, ब्राज़ील और ऑस्ट्रेलिया के ठीक बाद भारत का स्थान आता है।', 'India comes right after Russia, Canada, USA, China, Brazil, and Australia.',
    '32.8 लाख वर्ग किमी क्षेत्रफल (विश्व के भूभाग का 2.4%) के साथ भारत क्षेत्रफल में विश्व का 7वाँ सबसे बड़ा देश है।', 'With 3.28 million sq km (2.4% of global land area), India is the 7th largest country in the world.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Tropic of Cancer', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'कर्क रेखा ($23^\circ 30''\text{N}$) निम्नलिखित में से किस राज्य से होकर नहीं गुजरती है?',
    'Through which of the following states does the Tropic of Cancer ($23^\circ 30''\text{N}$) NOT pass?',
    $json$[{"key":"A","text_hi":"झारखंड","text_en":"Jharkhand"},{"key":"B","text_hi":"बिहार","text_en":"Bihar"},{"key":"C","text_hi":"गुजरात","text_en":"Gujarat"},{"key":"D","text_hi":"त्रिपुरा","text_en":"Tripura"}]$json$::jsonb, 'B',
    'कर्क रेखा 8 राज्यों से गुजरती है; यह झारखंड से गुजरती है, उसके ठीक उत्तर वाले राज्य से नहीं।', 'It passes through 8 states including Jharkhand, but lies just south of this neighbouring state.',
    'कर्क रेखा गुजरात, राजस्थान, मध्य प्रदेश, छत्तीसगढ़, झारखंड, पश्चिम बंगाल, त्रिपुरा और मिज़ोरम से गुजरती है — बिहार से नहीं।', 'The Tropic of Cancer crosses Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram — not Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Suez Canal', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    '1869 में किस नहर के खुलने से भारत और यूरोप के बीच की समुद्री दूरी 7,000 किमी कम हो गई?',
    'The opening of which canal in 1869 reduced the sea distance between India and Europe by 7,000 km?',
    $json$[{"key":"A","text_hi":"पनामा नहर","text_en":"Panama Canal"},{"key":"B","text_hi":"इंदिरा गांधी नहर","text_en":"Indira Gandhi Canal"},{"key":"C","text_hi":"स्वेज़ नहर","text_en":"Suez Canal"},{"key":"D","text_hi":"कील नहर","text_en":"Kiel Canal"}]$json$::jsonb, 'C',
    'यह मिस्र में भूमध्य सागर और लाल सागर को जोड़ती है।', 'Located in Egypt, it connects the Mediterranean Sea with the Red Sea.',
    '1869 में स्वेज़ नहर खुलने से यूरोप से भारत आने के लिए अफ्रीका का चक्कर नहीं लगाना पड़ा और दूरी 7,000 किमी घट गई।', 'Opening the Suez Canal in 1869 eliminated sailing around Africa, shortening the India–Europe route by 7,000 km.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Oldest Landmass', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    'भूगर्भीय दृष्टि से भारत का सबसे प्राचीन और स्थिर भूभाग कौन-सा है?',
    'Geologically, which is the oldest and most stable landmass of India?',
    $json$[{"key":"A","text_hi":"हिमालय पर्वत श्रृंखला","text_en":"The Himalayan Mountains"},{"key":"B","text_hi":"उत्तर का विशाल मैदान","text_en":"The Northern Plains"},{"key":"C","text_hi":"लक्षद्वीप समूह","text_en":"Lakshadweep Islands"},{"key":"D","text_hi":"प्रायद्वीपीय पठार (गोंडवाना भूमि)","text_en":"The Peninsular Plateau (Gondwanaland)"}]$json$::jsonb, 'D',
    'यह प्राचीन गोंडवाना भूमि का हिस्सा है और आग्नेय-रूपांतरित चट्टानों से बना है।', 'Part of ancient Gondwanaland composed of igneous and metamorphic rocks.',
    'प्रायद्वीपीय पठार भारत का प्राचीनतम भूभाग है, जबकि हिमालय और उत्तरी मैदान भूगर्भीय रूप से नवीन हैं।', 'The Peninsular Plateau is India’s oldest geological block, while the Himalayas and Northern Plains are geologically young.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Kanchenjunga', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'भारत में स्थित हिमालय का सर्वोच्च पर्वत शिखर कौन-सा है?',
    'Which is the highest Himalayan peak located inside India?',
    $json$[{"key":"A","text_hi":"कंचनजंघा (8,598 मी, सिक्किम)","text_en":"Kanchenjunga (8,598 m, Sikkim)"},{"key":"B","text_hi":"माउंट एवरेस्ट (8,848 मी)","text_en":"Mt. Everest (8,848 m)"},{"key":"C","text_hi":"अनाईमुडी (2,695 मी)","text_en":"Anai Mudi (2,695 m)"},{"key":"D","text_hi":"महेंद्रगिरि (1,501 मी)","text_en":"Mahendragiri (1,501 m)"}]$json$::jsonb, 'A',
    'माउंट एवरेस्ट नेपाल में है; यह शिखर भारत के सिक्किम राज्य की सीमा पर है।', 'Mt. Everest lies in Nepal; this giant rises in Sikkim.',
    'सिक्किम में स्थित कंचनजंघा (8,598 मीटर) भारत में स्थित हिमालय की सबसे ऊँची चोटी है।', 'Kanchenjunga (8,598 m) in Sikkim is the highest Himalayan peak located in India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Khadar Soil', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'बाढ़ के मैदानों में प्रतिवर्ष जमा होने वाली नई एवं सर्वाधिक उपजाऊ जलोढ़ मिट्टी को क्या कहा जाता है?',
    'What is the younger, annually renewed, highly fertile alluvial soil of floodplains called?',
    $json$[{"key":"A","text_hi":"भाबर","text_en":"Bhabar"},{"key":"B","text_hi":"खादर","text_en":"Khadar"},{"key":"C","text_hi":"भांगर","text_en":"Bhangar"},{"key":"D","text_hi":"बरकान","text_en":"Barchan"}]$json$::jsonb, 'B',
    'बिहार के गंगा व कोसी के दियारा क्षेत्रों में यही अत्यंत उपजाऊ नई मिट्टी मिलती है।', 'Found across Bihar’s fertile Ganga and Kosi floodplains.',
    'प्रतिवर्ष बाढ़ से नवीनीकृत होने वाली नई जलोढ़ मिट्टी को खादर कहते हैं; यह गहन खेती के लिए आदर्श है।', 'Khadar is annually renewed floodplain alluvium ideal for intensive agriculture.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Majuli Island', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'विश्व का सबसे बड़ा आबाद नदी द्वीप "माजुली" किस भारतीय नदी में स्थित है?',
    'In which Indian river is "Majuli", the world’s largest inhabited riverine island, located?',
    $json$[{"key":"A","text_hi":"गंगा नदी","text_en":"Ganga River"},{"key":"B","text_hi":"सिंधु नदी","text_en":"Indus River"},{"key":"C","text_hi":"ब्रह्मपुत्र नदी (असम)","text_en":"Brahmaputra River (Assam)"},{"key":"D","text_hi":"गोदावरी नदी","text_en":"Godavari River"}]$json$::jsonb, 'C',
    'यह असम राज्य की विशाल पूर्वी हिमालयी नदी में बना है।', 'Located in Assam’s mighty eastern Himalayan river.',
    'असम की ब्रह्मपुत्र नदी में स्थित माजुली विश्व का सबसे बड़ा आबाद नदी द्वीप है।', 'Majuli in Assam’s Brahmaputra River is the largest inhabited riverine island in the world.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Someshwar Hills Bihar', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'बिहार के पश्चिम चम्पारण जिले की "सोमेश्वर पहाड़ी" हिमालय की किस समानांतर श्रेणी का दक्षिणी विस्तार है?',
    'The "Someshwar Hills" of West Champaran (Bihar) are a southern extension of which Himalayan range?',
    $json$[{"key":"A","text_hi":"हिमाद्रि (महान हिमालय)","text_en":"Himadri (Great Himalayas)"},{"key":"B","text_hi":"अरावली श्रेणी","text_en":"Aravali Range"},{"key":"C","text_hi":"पश्चिमी घाट","text_en":"Western Ghats"},{"key":"D","text_hi":"शिवालिक (बाह्य हिमालय)","text_en":"Shiwalik (Outer Himalayas)"}]$json$::jsonb, 'D',
    'यह हिमालय की सबसे बाहरी और सबसे दक्षिणी श्रेणी है जिसकी औसत ऊँचाई 900–1,100 मीटर है।', 'This is the outermost, southernmost Himalayan range (900–1,100 m average height).',
    'पश्चिम चम्पारण की सोमेश्वर पहाड़ियाँ (बिहार का सर्वोच्च स्थान, 874 मी) शिवालिक (बाह्य हिमालय) का ही भाग हैं।', 'West Champaran’s Someshwar Hills (Bihar’s highest point, 874 m) form part of the Shiwalik foothills.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Total Coastline', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'अंडमान-निकोबार एवं लक्षद्वीप सहित भारत की कुल समुद्र तट रेखा की लंबाई कितनी है?',
    'What is the total length of India’s coastline including Andaman-Nicobar and Lakshadweep?',
    $json$[{"key":"A","text_hi":"7,516.6 किमी","text_en":"7,516.6 km"},{"key":"B","text_hi":"15,200 किमी","text_en":"15,200 km"},{"key":"C","text_hi":"3,214 किमी","text_en":"3,214 km"},{"key":"D","text_hi":"2,933 किमी","text_en":"2,933 km"}]$json$::jsonb, 'A',
    '15,200 किमी स्थलीय सीमा है; मुख्य भूमि की तटरेखा 6,100 किमी और द्वीप जोड़ने पर यह आंकड़ा मिलता है।', '15,200 km is the land border; mainland coast is 6,100 km plus island coastlines.',
    'द्वीप समूहों सहित भारत की कुल समुद्री तटरेखा 7,516.6 किलोमीटर लंबी है।', 'India’s total coastline including Andaman-Nicobar and Lakshadweep measures 7,516.6 km.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Bhabar Belt', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'शिवालिक की ढाल पर 8 से 16 किमी चौड़ी कंकड़-पत्थरों की वह पट्टी जहाँ छोटी नदियाँ लुप्त हो जाती हैं, क्या कहलाती है?',
    'What is the 8–16 km pebble belt along the Shiwalik foothills where streams disappear underground called?',
    $json$[{"key":"A","text_hi":"तराई","text_en":"Terai"},{"key":"B","text_hi":"भाबर","text_en":"Bhabar"},{"key":"C","text_hi":"खादर","text_en":"Khadar"},{"key":"D","text_hi":"दोआब","text_en":"Doab"}]$json$::jsonb, 'B',
    'इसके ठीक दक्षिण में तराई क्षेत्र है जहाँ ये नदियाँ पुनः सतह पर निकल आती हैं।', 'Just south of it lies the wet Terai belt where streams re-emerge.',
    'शिवालिक के नीचे कंकड़-पत्थरों की संकरी पट्टी "भाबर" कहलाती है, जहाँ सरिताएँ कंकड़ों के नीचे बहती हुई लुप्त हो जाती हैं।', 'The pebble-strewn foothill belt is Bhabar, where streams sink below porous stones before re-emerging in the Terai.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Duns Definition', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'देहरादून, कोटलीदून और पाटलीदून जैसी लंबवत घाटियाँ हिमालय की किन दो श्रेणियों के बीच स्थित हैं?',
    'Longitudinal valleys like Dehra Dun, Kotli Dun, and Patli Dun lie between which two Himalayan ranges?',
    $json$[{"key":"A","text_hi":"हिमाद्रि और कराकोरम","text_en":"Himadri and Karakoram"},{"key":"B","text_hi":"पश्चिमी घाट और पूर्वी घाट","text_en":"Western Ghats and Eastern Ghats"},{"key":"C","text_hi":"निम्न हिमालय (हिमाचल) और शिवालिक","text_en":"Lesser Himalaya (Himachal) and Shiwalik"},{"key":"D","text_hi":"अरावली और विंध्याचल","text_en":"Aravali and Vindhya"}]$json$::jsonb, 'C',
    'ये मध्य और सबसे बाहरी हिमालय श्रेणी के बीच बसी समतल घाटियाँ हैं।', 'These flat valleys lie between the middle and outermost Himalayan ranges.',
    'निम्न हिमालय (हिमाचल) और शिवालिक के बीच की लंबवत घाटियों को "दून" कहा जाता है (जैसे देहरादून)।', 'Longitudinal valleys lying between the Lesser Himalaya (Himachal) and Shiwaliks are known as Duns.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Coromandel Coast', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'बंगाल की खाड़ी से सटे भारत के पूर्वी तटीय मैदान के दक्षिणी भाग को किस नाम से जाना जाता है?',
    'What is the southern section of India’s Eastern Coastal Plain along the Bay of Bengal called?',
    $json$[{"key":"A","text_hi":"कोंकण तट","text_en":"Konkan Coast"},{"key":"B","text_hi":"मालाबार तट","text_en":"Malabar Coast"},{"key":"C","text_hi":"कन्नड़ तट","text_en":"Kannad Coast"},{"key":"D","text_hi":"कोरोमंडल तट","text_en":"Coromandel Coast"}]$json$::jsonb, 'D',
    'कोंकण, कन्नड़ और मालाबार पश्चिमी तट के भाग हैं; यह तट तमिलनाडु के किनारे स्थित है।', 'Konkan, Kannad, and Malabar are on the west coast; this coast lines Tamil Nadu.',
    'पूर्वी तटीय मैदान के उत्तरी भाग को उत्तरी सरकार और दक्षिणी भाग (तमिलनाडु) को कोरोमंडल तट कहा जाता है।', 'The Eastern Coastal Plain is called Northern Circar in the north and Coromandel Coast in the south.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch4', 'Western vs Eastern Ghats 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    'पश्चिमी घाट और पूर्वी घाट में दो प्रमुख अंतर लिखें।',
    'State two major differences between the Western Ghats and the Eastern Ghats.',
    NULL, NULL,
    'ऊँचाई/निरंतरता और सर्वोच्च शिखर (अनाईमुडी बनाम महेंद्रगिरि) की तुलना करें।', 'Compare elevation/continuity and highest peaks (Anai Mudi vs Mahendragiri).',
    NULL, NULL,
    '1. **ऊँचाई एवं निरंतरता:** पश्चिमी घाट अधिक ऊँचे (औसत 900–1,600 मीटर) और सतत (लगातार) हैं जिन्हें केवल दर्रों से पार किया जा सकता है; जबकि पूर्वी घाट कम ऊँचे (औसत 600 मीटर) और नदियों द्वारा कटे-छँटे (असतत) हैं।
2. **सर्वोच्च शिखर:** पश्चिमी घाट का सर्वोच्च शिखर **अनाईमुडी (2,695 मी)** है, जबकि पूर्वी घाट का सर्वोच्च शिखर **महेंद्रगिरि (1,501 मी)** है।', '1. **Elevation & Continuity:** Western Ghats are higher (900–1,600 m) and continuous, crossed only via passes; Eastern Ghats are lower (600 m) and discontinuous, dissected by east-flowing rivers.
2. **Highest Peak:** **Anai Mudi (2,695 m)** is the highest peak of the Western Ghats, whereas **Mahendragiri (1,501 m)** is the highest peak of the Eastern Ghats.',
    $json$[{"cue_hi":"पश्चिमी घाट: 900–1,600 मी, सतत, अनाईमुडी (2,695 मी)","cue_en":"Western Ghats: 900–1,600 m, continuous, Anai Mudi"},{"cue_hi":"पूर्वी घाट: 600 मी, कटा-छँटा, महेंद्रगिरि (1,501 मी)","cue_en":"Eastern Ghats: 600 m, dissected, Mahendragiri"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"ऊँचाई व सतत/असतत संरचना का सटीक अंतर","criterion_en":"Contrasts height and continuity accurately"},{"step_no":2,"marks":1,"criterion_hi":"सर्वोच्च शिखर (अनाईमुडी बनाम महेंद्रगिरि) का सही उल्लेख","criterion_en":"Names Anai Mudi vs Mahendragiri accurately"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0004-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch4', 'India Physiography 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'भारत के प्रमुख भौतिक प्रदेशों के नाम लिखें तथा हिमालय पर्वत श्रृंखला और उत्तर के विशाल मैदान (बिहार सहित) की विशेषताओं का वर्णन करें।',
    'Name the major physiographic divisions of India and describe the key features of the Himalayas and the Northern Plains (including Bihar).',
    NULL, NULL,
    'सभी 6 भौतिक प्रदेशों के नाम, हिमालय की 3 श्रेणियाँ, उत्तरी मैदान की 4 पट्टियाँ और भारत की अर्थव्यवस्था में इनका महत्व लिखें।', 'List all 6 divisions, explain the 3 Himalayan ranges, 4 Northern Plain belts, and their economic complementarity.',
    NULL, NULL,
    '**1. भारत के 6 प्रमुख भौतिक प्रदेश:** (क) हिमालय पर्वत श्रृंखला, (ख) उत्तर का विशाल मैदान, (ग) प्रायद्वीपीय पठार, (घ) भारतीय मरुस्थल (थार), (ङ) तटीय मैदान, (च) द्वीप समूह (लक्षद्वीप व अंडमान-निकोबार)।

**2. हिमालय पर्वत श्रृंखला (नवीन वलित पर्वत):** सिंधु से ब्रह्मपुत्र तक **2,400 किमी** लंबा चाप तीन समानांतर श्रेणियों में बँटा है — **हिमाद्रि** (औसत 6,000 मी, एवरेस्ट व कंचनजंघा), **हिमाचल** (3,700–4,500 मी, कश्मीर व कुल्लू घाटी) और **शिवालिक** (900–1,100 मी, दून घाटियाँ व बिहार की सोमेश्वर पहाड़ी)।

**3. उत्तर का विशाल मैदान एवं बिहार:** सिंधु, गंगा व ब्रह्मपुत्र की जलोढ़ मिट्टी से बना **7 लाख वर्ग किमी** का समतल मैदान चार पट्टियों में बँटा है — **भाबर** (कंकड़ पट्टी), **तराई** (नम वन क्षेत्र), **भांगर** (पुरानी जलोढ़) और **खादर** (बाढ़ से नवीनीकृत सर्वाधिक उपजाऊ मिट्टी)। बिहार का मध्य गंगा मैदान इसी खादर-भांगर से समृद्ध है।

**4. पूरक आर्थिक महत्व:** हिमालय जल व वनों का स्रोत है, उत्तरी मैदान देश का अन्न-भंडार है, प्रायद्वीपीय पठार खनिजों का भंडार है और तटीय प्रदेश व्यापार व मत्स्यन के केंद्र हैं।', '**1. Six Physiographic Divisions of India:** (a) The Himalayan Mountains, (b) The Northern Plains, (c) The Peninsular Plateau, (d) The Indian Desert, (e) The Coastal Plains, and (f) The Islands.

**2. The Himalayan Mountains:** A **2,400 km** young fold arc divided north-to-south into **Himadri** (6,000 m avg., Everest & Kanchenjunga), **Himachal** (3,700–4,500 m, Kashmir & Kullu valleys), and **Shiwalik** (900–1,100 m, Duns and Bihar’s Someshwar Hills).

**3. The Northern Plains & Bihar:** Spanning **7 lakh sq km** of Indus–Ganga–Brahmaputra alluvium, it comprises four belts — **Bhabar** (pebbles), **Terai** (marshy forest), **Bhangar** (older alluvium), and **Khadar** (annually renewed ultra-fertile silt). Bihar’s Middle Ganga plain forms a prime granary.

**4. Economic Complementarity:** Himalayas supply water and forests, Northern Plains produce foodgrains, the Peninsular Plateau provides minerals, and coasts/islands support maritime trade.',
    $json$[{"cue_hi":"6 भौतिक प्रदेशों के पूर्ण नाम","cue_en":"All 6 physiographic division names"},{"cue_hi":"हिमालय: हिमाद्रि + हिमाचल + शिवालिक (2,400 किमी)","cue_en":"Himalayas: Himadri + Himachal + Shiwalik (2,400 km)"},{"cue_hi":"उत्तरी मैदान: भाबर → तराई → भांगर → खादर (बिहार)","cue_en":"Plains: Bhabar → Terai → Bhangar → Khadar (Bihar)"},{"cue_hi":"जल + अन्न + खनिज + समुद्री व्यापार की पूरकता","cue_en":"Water + food + minerals + trade complementarity"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"भारत के सभी 6 भौतिक प्रदेशों के सही नाम","criterion_en":"Lists all 6 physiographic divisions"},{"step_no":2,"marks":1.5,"criterion_hi":"हिमालय की तीनों समानांतर श्रेणियों का सटीक वर्णन","criterion_en":"Describes Himadri, Himachal & Shiwalik accurately"},{"step_no":3,"marks":1.5,"criterion_hi":"उत्तरी मैदान की 4 पट्टियों (भाबर-तराई-भांगर-खादर) व बिहार का उल्लेख","criterion_en":"Explains Bhabar, Terai, Bhangar, Khadar & Bihar"},{"step_no":4,"marks":1,"criterion_hi":"भौतिक प्रदेशों का पारस्परिक आर्थिक महत्व","criterion_en":"Summarises complementary economic value"}]$json$::jsonb,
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
-- CHAPTER 5: BSEB-9-SST-CH5 — Drainage System (Rivers & Lakes) & Climate of India
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch5',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारत का अपवाह तंत्र एवं मानसूनी जलवायु",
  "title_en": "30-Second Mindmap: Drainage System & Monsoon Climate of India",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-5-root",
    "label_hi": "अपवाह तंत्र एवं भारत की जलवायु",
    "label_en": "Drainage & Climate of India",
    "subtitle_hi": "हिमालयी-प्रायद्वीपीय नदियाँ, झीलें व मानसून",
    "subtitle_en": "Rivers, Lakes & Indian Monsoon"
  },
  "branches": [
    {
      "id": "sst9-5-b1",
      "label_hi": "1. हिमालयी नदियाँ (सदावाहिनी) व बिहार",
      "label_en": "1. Himalayan Rivers (Perennial) & Bihar",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-5-b1a",
          "label_hi": "सिंधु तंत्र (मानसरोवर, 1960 समझौता: भारत 20% जल) व ब्रह्मपुत्र (तिब्बत में सांगपो)",
          "label_en": "Indus (1960 Treaty: India 20% water) & Brahmaputra (Tsangpo in Tibet)"
        },
        {
          "id": "sst9-5-b1b",
          "label_hi": "गंगा (2,500+ किमी): गंगोत्री भागीरथी + अलकनंदा (देवप्रयाग); सुंदरवन डेल्टा",
          "label_en": "Ganga (2,500+ km): Bhagirathi + Alaknanda at Devprayag; Sundarbans Delta"
        },
        {
          "id": "sst9-5-b1c",
          "label_hi": "बिहार की जीवनरेखा गंगा; कोसी (\"बिहार का शोक\"), गंडक, घाघरा, बागमती व सोन",
          "label_en": "Bihar lifeline Ganga; Kosi (\"Sorrow of Bihar\"), Gandak, Ghaghara, Son"
        }
      ]
    },
    {
      "id": "sst9-5-b2",
      "label_hi": "2. प्रायद्वीपीय नदियाँ (मौसमी) व प्रमुख झीलें",
      "label_en": "2. Peninsular Rivers & Major Lakes",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-5-b2a",
          "label_hi": "पश्चिम वाहिनी (भ्रंश घाटी व ज्वारनदमुख): नर्मदा (अमरकंटक) एवं तापी",
          "label_en": "West-flowing rift rivers (estuaries): Narmada (Amarkantak) & Tapi"
        },
        {
          "id": "sst9-5-b2b",
          "label_hi": "पूर्व वाहिनी (डेल्टा): गोदावरी (\"दक्षिण गंगा\", 1,500 किमी), महानदी, कृष्णा, कावेरी",
          "label_en": "East-flowing deltas: Godavari (\"Dakshin Ganga\", 1,500 km), Mahanadi, Krishna, Kaveri"
        },
        {
          "id": "sst9-5-b2c",
          "label_hi": "झीलें: वूलर (मीठा जल, J&K), चिल्का (लैगून, ओडिशा), सांभर (खारी), काँवर (बेगूसराय, बिहार)",
          "label_en": "Lakes: Wular (freshwater), Chilika (lagoon), Sambhar (salt), Kawar (Bihar)"
        }
      ]
    },
    {
      "id": "sst9-5-b3",
      "label_hi": "3. भारतीय मानसून की कार्यविधि",
      "label_en": "3. Mechanism of the Indian Monsoon",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-5-b3a",
          "label_hi": "जलवायु के 6 नियंत्रक: अक्षांश, ऊँचाई, वायुदाब-पवन, समुद्र दूरी, धाराएँ, उच्चावच",
          "label_en": "6 Climatic controls: Latitude, Altitude, Pressure/Winds, Distance from sea, Currents, Relief"
        },
        {
          "id": "sst9-5-b3b",
          "label_hi": "कोरिओलिस बल (फेरल नियम), जेट धाराएँ, ITCZ खिसकना व पश्चिमी विक्षोभ",
          "label_en": "Coriolis Force (Ferrel’s Law), Jet Streams, ITCZ shift & Western Disturbances"
        },
        {
          "id": "sst9-5-b3c",
          "label_hi": "एल-नीनो (पेरू तट की गर्म धारा — मानसून कमजोर करती है) व दक्षिणी दोलन (ENSO)",
          "label_en": "El Nino (warm Peru current weakening monsoon) & Southern Oscillation (ENSO)"
        }
      ]
    },
    {
      "id": "sst9-5-b4",
      "label_hi": "4. भारत की 4 ऋतुएँ एवं बिहार की वर्षा",
      "label_en": "4. Four Seasons of India & Bihar Rainfall",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-5-b4a",
          "label_hi": "शीत (नवं–फर: पश्चिमी विक्षोभ/महावट) व ग्रीष्म (मार्च–मई: लू, काल बैसाखी, आम्र वर्षा)",
          "label_en": "Winter (Mahawat rain) & Summer (Loo, Kaal Baisakhi, Mango Showers)"
        },
        {
          "id": "sst9-5-b4b",
          "label_hi": "वर्षा ऋतु (जून–सितं): अरब सागर व बंगाल की खाड़ी शाखा; मासिनराम विश्व में सर्वाधिक वर्षा",
          "label_en": "Advancing Monsoon (Jun–Sep): Arabian Sea & Bay of Bengal branches; Mawsynram"
        },
        {
          "id": "sst9-5-b4c",
          "label_hi": "लौटता मानसून (अक्टू–नवं: क्वार की उमस, तमिलनाडु वर्षा); बिहार में किशनगंज सर्वाधिक वर्षा",
          "label_en": "Retreating Monsoon (October Heat, Tamil Nadu rain); Kishanganj wettest in Bihar"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-5-sec1-himalayan-rivers",
    "order": 1,
    "heading_hi": "1. हिमालयी अपवाह तंत्र (सिंधु, गंगा, ब्रह्मपुत्र) एवं बिहार की नदियाँ",
    "heading_en": "1. Himalayan Drainage Systems (Indus, Ganga, Brahmaputra) & Bihar’s Rivers",
    "analogy_hi": "पटना के गांधी घाट पर जब आप जून की तपती गर्मी में भी **गंगा** को लबालब बहते देखते हैं, तो सोचिए पानी कहाँ से आ रहा है? हिमालय के ग्लेशियरों की पिघलती बर्फ से! यही कारण है कि गंगा, गंडक और कोसी **सदावाहिनी (बारहमासी)** नदियाँ हैं — जबकि पठार की मौसमी नदियाँ गर्मी में सूख जाती हैं।",
    "analogy_en": "Standing at Patna’s Gandhi Ghat in blazing June heat, why does the **Ganga** still flow wide and full? Because melting Himalayan glaciers feed it all year! That makes Ganga, Gandak, and Kosi **perennial rivers**, unlike seasonal peninsular rivers that shrink in summer.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "गंगा नदी तंत्र का प्रवाह: गंगोत्री से बिहार होते हुए सुंदरवन डेल्टा तक",
      "title_en": "Journey of the Ganga System: From Gangotri through Bihar to Sundarbans",
      "direction": "LR",
      "steps": [
        {
          "id": "r1",
          "label_hi": "गंगोत्री व देवप्रयाग",
          "label_en": "Gangotri & Devprayag",
          "detail_hi": "भागीरथी + अलकनंदा का देवप्रयाग में संगम → हरिद्वार में मैदान प्रवेश",
          "detail_en": "Bhagirathi + Alaknanda meet at Devprayag → enters plains at Haridwar",
          "accent": "indigo"
        },
        {
          "id": "r2",
          "label_hi": "प्रयागराज व उत्तर प्रदेश",
          "label_en": "Prayagraj & UP",
          "detail_hi": "दाएँ किनारे पर यमुना (यमुनोत्री से) का महासंगम",
          "detail_en": "Major right-bank tributary Yamuna joins at Prayagraj",
          "accent": "slate"
        },
        {
          "id": "r3",
          "label_hi": "बिहार (बक्सर से कटिहार)",
          "label_en": "Bihar (Buxar to Katihar)",
          "detail_hi": "बाएँ: घाघरा, गंडक, कोसी (बिहार का शोक); दाएँ: सोन, पुनपुन",
          "detail_en": "Left: Ghaghara, Gandak, Kosi; Right: Son, Punpun",
          "accent": "amber"
        },
        {
          "id": "r4",
          "label_hi": "फरक्का से सुंदरवन डेल्टा",
          "label_en": "Farakka to Sundarbans",
          "detail_hi": "पद्मा (बांग्लादेश) + जमुना (ब्रह्मपुत्र) = मेघना → विश्व का सबसे बड़ा डेल्टा",
          "detail_en": "Padma + Jamuna = Meghna → World’s largest Sundarbans Delta",
          "accent": "emerald"
        }
      ],
      "edges": [
        {
          "from": "r1",
          "to": "r2"
        },
        {
          "from": "r2",
          "to": "r3"
        },
        {
          "from": "r3",
          "to": "r4"
        }
      ]
    },
    "concept_md_hi": "### अपवाह तंत्र की मूल शब्दावली\n- **अपवाह द्रोणी (Drainage Basin):** एक मुख्य नदी और उसकी सहायक नदियों द्वारा सिंचित क्षेत्र।\n- **जल विभाजक (Water Divide):** कोई ऊँचा पर्वत या उच्चभूमि जो दो पड़ोसी अपवाह द्रोणियों को अलग करती है (जैसे **अंबाला नगर** सिंधु और गंगा के बीच जल विभाजक है)।\n\n### तीन विशाल हिमालयी नदी प्रणालियाँ\n1. **सिंधु नदी तंत्र (लंबाई ~2,900 किमी):** तिब्बत में **मानसरोवर झील** के पास से निकलकर लद्दाख से प्रवेश करती है। 5 प्रमुख सहायक नदियाँ — **सतलुज, ब्यास, रावी, चिनाब और झेलम** (पाकिस्तान के मिठानकोट में मिलती हैं)। **सिंधु जल समझौता (1960)** के अनुसार भारत कुल जल का **20%** उपयोग कर सकता है।\n2. **गंगा नदी तंत्र (लंबाई 2,500 किमी से अधिक):** गंगोत्री हिमनद से निकली **भागीरथी** और **अलकनंदा** उत्तराखंड के **देवप्रयाग** में मिलकर गंगा बनती हैं। बिहार में बक्सर (चौसा) से प्रवेश कर राज्य को उत्तर व दक्षिण बिहार में बाँटती है। **सप्तकोसी (कोसी)** नेपाल से आकर भारी गाद व मार्ग बदलने के कारण **\"बिहार का शोक\"** कहलाती है। पश्चिम बंगाल के फरक्का में हुगली शाखा अलग होती है और मुख्य धारा बांग्लादेश में **पद्मा** कहलाकर **ब्रह्मपुत्र (जमुना)** के साथ विश्व का सबसे बड़ा **सुंदरवन डेल्टा** बनाती है।\n3. **ब्रह्मपुत्र नदी तंत्र:** तिब्बत (मानसरोवर के पूर्व) से निकलकर वहाँ **सांगपो (Tsangpo)**, अरुणाचल में **दिहांग (Dihang)** (नामचा बरवा पर यू-टर्न मोड़), असम में **ब्रह्मपुत्र** (माजुली द्वीप) और बांग्लादेश में **जमुना** कहलाती है।",
    "concept_md_en": "### Core Drainage Concepts\n- **Drainage Basin:** Area drained by a single river system.\n- **Water Divide:** Elevated ridge separating two drainage basins (e.g., **Ambala** lies on the water divide between the Indus and Ganga).\n\n### Three Great Himalayan River Systems\n1. **Indus System (~2,900 km):** Rises near **Lake Mansarovar** (Tibet), enters Ladakh, joined by **Satluj, Beas, Ravi, Chenab, and Jhelum** near Mithankot. Under the **Indus Water Treaty (1960)**, India can use **20%** of its total water.\n2. **Ganga System (over 2,500 km):** **Bhagirathi** (Gangotri glacier) joins **Alaknanda** at **Devprayag** to form the Ganga. Entering Bihar at Buxar, it receives **Ghaghara, Gandak, and Kosi** (\"Sorrow of Bihar\" due to frequent course shifts) from the north and **Son** from the south. Bifurcating at Farakka into Hugli and **Padma** (Bangladesh), it merges with the Brahmaputra to build the world’s largest **Sundarbans Delta**.\n3. **Brahmaputra System:** Known as **Tsangpo** in Tibet, takes a U-turn at **Namcha Barwa**, enters Arunachal as **Dihang**, flows through Assam (forming **Majuli**), and enters Bangladesh as **Jamuna**.",
    "exam_tip_hi": "पक्के OMR प्रश्न: **भागीरथी + अलकनंदा संगम = देवप्रयाग**, **सिंधु जल समझौता = 1960 (भारत 20%)**, **तिब्बत में ब्रह्मपुत्र = सांगपो**, **बिहार का शोक = कोसी नदी**।",
    "exam_tip_en": "Guaranteed OMR keys: **Bhagirathi + Alaknanda = Devprayag**, **Indus Treaty = 1960 (20% India)**, **Brahmaputra in Tibet = Tsangpo**, **Sorrow of Bihar = Kosi**.",
    "glossary_terms": [
      {
        "term_hi": "जल विभाजक",
        "term_en": "Water Divide",
        "pronunciation_hi": "जल वि-भा-जक",
        "definition_hi": "कोई ऊँचा भूभाग या पर्वत श्रेणी जो दो पड़ोसी नदी द्रोणियों के जल को अलग-अलग दिशाओं में बाँटती है (जैसे अंबाला)।",
        "definition_en": "Any elevated area such as a mountain or upland that separates two adjacent drainage basins (e.g., Ambala)."
      },
      {
        "term_hi": "गोखुर झील (Ox-bow Lake)",
        "term_en": "Ox-bow Lake",
        "pronunciation_hi": "गो-खुर झील",
        "definition_hi": "मैदान में नदी के विसर्प (मोड़) के मुख्य धारा से कट जाने पर बनी गाय के खुर जैसी झील — बिहार के बेगूसराय की काँवर झील एशिया की प्रमुख गोखुर झील है।",
        "definition_en": "Crescent lake formed when a meandering river cuts off a loop — Bihar’s Kawar Lake (Begusarai) is Asia’s largest freshwater ox-bow lake."
      }
    ],
    "quick_check": {
      "q_hi": "भागीरथी और अलकनंदा नदियाँ उत्तराखंड के किस स्थान पर मिलकर \"गंगा\" कहलाती हैं?",
      "q_en": "At which place in Uttarakhand do the Bhagirathi and Alaknanda meet to form the Ganga?",
      "answer_hi": "देवप्रयाग (उत्तराखंड) में।",
      "answer_en": "At Devprayag (Uttarakhand)."
    }
  },
  {
    "id": "sst9-5-sec2-peninsular-lakes",
    "order": 2,
    "heading_hi": "2. प्रायद्वीपीय नदियाँ (नर्मदा, तापी, गोदावरी) एवं भारत व बिहार की प्रमुख झीलें",
    "heading_en": "2. Peninsular Rivers (Narmada, Tapi, Godavari) & Major Lakes of India & Bihar",
    "analogy_hi": "प्रायद्वीपीय भारत का ढाल पश्चिम से पूर्व (बंगाल की खाड़ी की ओर) झुका है — इसलिए गोदावरी, कृष्णा, महानदी व कावेरी सब पूर्व की ओर बहती हैं। केवल **नर्मदा और तापी** दो विद्रोही नदियाँ हैं जो चट्टानी **भ्रंश घाटी (Rift Valley)** में बहते हुए उल्टी दिशा (पश्चिम की ओर, अरब सागर) में गिरती हैं!",
    "analogy_en": "The Deccan Plateau tilts gently eastward toward the Bay of Bengal — so Godavari, Krishna, Mahanadi, and Kaveri all flow east. Only two rebel rivers — **Narmada and Tapi** — race westward through deep **rift valleys** into the Arabian Sea!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "हिमालयी नदियाँ बनाम प्रायद्वीपीय नदियाँ — BSEB सुपर-हिट तुलना",
      "title_en": "Himalayan Rivers vs Peninsular Rivers — Top BSEB Comparison",
      "headers_hi": [
        "तुलना का आधार",
        "हिमालयी नदियाँ",
        "प्रायद्वीपीय नदियाँ"
      ],
      "headers_en": [
        "Basis",
        "Himalayan Rivers",
        "Peninsular Rivers"
      ],
      "rows": [
        {
          "cells_hi": [
            "जल स्रोत व प्रकृति",
            "सदावाहिनी (बर्फ पिघलने व वर्षा दोनों से जल)",
            "मौसमी (मुख्यतः मानसूनी वर्षा पर निर्भर)"
          ],
          "cells_en": [
            "Water Source",
            "Perennial (fed by snowmelt and rain)",
            "Seasonal (dependent mainly on monsoon rain)"
          ]
        },
        {
          "cells_hi": [
            "लंबाई व मार्ग",
            "अत्यंत लंबी, गहरे गॉर्ज, विसर्प व गोखुर झीलें बनाती हैं",
            "अपेक्षाकृत छोटी, उथली व सीधी घाटियाँ"
          ],
          "cells_en": [
            "Course & Length",
            "Very long; deep gorges, meanders & ox-bow lakes",
            "Shorter, shallower, fixed rocky courses"
          ]
        },
        {
          "cells_hi": [
            "मुहाना व डेल्टा",
            "विशाल डेल्टा (सुंदरवन — गंगा-ब्रह्मपुत्र)",
            "पूर्व वाहिनी डेल्टा, पर नर्मदा-तापी ज्वारनदमुख (Estuary) बनाती हैं"
          ],
          "cells_en": [
            "Mouth / Delta",
            "Massive deltas (Sundarbans)",
            "East-flowing form deltas; Narmada-Tapi form estuaries"
          ]
        },
        {
          "cells_hi": [
            "प्रमुख उदाहरण",
            "सिंधु, गंगा, ब्रह्मपुत्र, यमुना, गंडक, कोसी",
            "गोदावरी, नर्मदा, तापी, महानदी, कृष्णा, कावेरी"
          ],
          "cells_en": [
            "Examples",
            "Indus, Ganga, Brahmaputra, Yamuna, Gandak, Kosi",
            "Godavari, Narmada, Tapi, Mahanadi, Krishna, Kaveri"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्रायद्वीपीय भारत की प्रमुख नदियाँ\n1. **नर्मदा द्रोणी:** मध्य प्रदेश के **अमरकंटक** पहाड़ी से निकलकर भ्रंश घाटी में पश्चिम की ओर बहती है (जबलपुर में संगमरमर की चट्टानों पर **धुआँधार जलप्रपात** बनाती है) और अरब सागर में **ज्वारनदमुख (Estuary)** बनाती है।\n2. **तापी द्रोणी:** मध्य प्रदेश के सतपुड़ा (बैतूल) से निकलकर नर्मदा के समानांतर पश्चिम की ओर अरब सागर में गिरती है।\n3. **गोदावरी द्रोणी (\"दक्षिण गंगा\"):** प्रायद्वीपीय भारत की **सबसे लंबी नदी (~1,500 किमी)**, महाराष्ट्र के नासिक (पश्चिमी घाट) से निकलकर बंगाल की खाड़ी में गिरती है।\n4. **महानदी (छत्तीसगढ़–ओडिशा, 860 किमी), कृष्णा (महाबलेश्वर, 1,400 किमी) एवं कावेरी (ब्रह्मगिरि, 760 किमी — शिवसमुद्रम जलप्रपात):** पूर्व की ओर बहकर बंगाल की खाड़ी में उपजाऊ डेल्टा बनाती हैं।\n\n### भारत एवं बिहार की प्रमुख झीलें\n- **वूलर झील (जम्मू-कश्मीर):** भूगर्भीय क्रिया से बनी भारत की **सबसे बड़ी मीठे पानी की प्राकृतिक झील** (अन्य मीठे जल झीलें: डल, भीमताल, नैनीताल, लोकटक)।\n- **चिल्का (ओडिशा), पुलिकट (आंध्र-तमिलनाडु) व कोलेरू:** तटीय **लैगून झीलें** (चिल्का भारत की सबसे बड़ी खारे पानी की लैगून झील)।\n- **सांभर झील (राजस्थान):** अंतःस्थलीय खारे पानी की झील जिससे **नमक** बनाया जाता है।\n- **बिहार का गौरव — काँवर झील (बेगूसराय):** बूढ़ी गंडक नदी के विसर्प से बनी एशिया की प्रमुख मीठे पानी की **गोखुर झील** व रामसर आर्द्रभूमि (प्रवासी पक्षियों का स्वर्ग)। **गोविंद सागर (भाखड़ा-नांगल)** एक प्रमुख मानव-निर्मित झील है।",
    "concept_md_en": "### Major Peninsular Rivers\n1. **Narmada Basin:** Rises in **Amarkantak Hills** (MP), flows west through a rift valley (forming **Dhuadhar Falls** near Jabalpur), and forms an **estuary** in the Arabian Sea.\n2. **Tapi Basin:** Rises in Satpura ranges (Betul, MP) and flows west parallel to the Narmada.\n3. **Godavari Basin (\"Dakshin Ganga\"):** **Longest Peninsular river (~1,500 km)**, rises in Nasik (Maharashtra) and drains into the Bay of Bengal.\n4. **Mahanadi (860 km), Krishna (1,400 km, Mahabaleshwar), & Kaveri (760 km, Brahmagiri — Shivasamudram Falls):** East-flowing rivers forming rich deltas along the Bay of Bengal.\n\n### Major Lakes of India & Bihar\n- **Wular Lake (J&K):** India’s **largest natural freshwater lake** (tectonic origin), alongside Dal, Nainital, and Loktak.\n- **Chilika (Odisha) & Pulicat:** Coastal saltwater **lagoons** (Chilika is India’s largest lagoon).\n- **Sambhar Lake (Rajasthan):** Inland saltwater lake used for **salt production**.\n- **Bihar’s Pride — Kawar Lake (Begusarai):** Asia’s renowned freshwater **ox-bow lake** and Ramsar wetland attracting migratory birds.",
    "exam_tip_hi": "याद रखें: **दक्षिण गंगा = गोदावरी (1,500 किमी)**, **ज्वारनदमुख (Estuary) बनाने वाली नदियाँ = नर्मदा व तापी**, **सबसे बड़ी मीठे पानी की झील = वूलर (J&K)**, **बिहार की प्रसिद्ध गोखुर झील = काँवर झील (बेगूसराय)**।",
    "exam_tip_en": "Top OMR anchors: **Dakshin Ganga = Godavari**, **West-flowing estuaries = Narmada & Tapi**, **Largest freshwater lake = Wular**, **Bihar’s ox-bow lake = Kawar Lake (Begusarai)**.",
    "glossary_terms": [
      {
        "term_hi": "ज्वारनदमुख (Estuary)",
        "term_en": "Estuary",
        "pronunciation_hi": "ज्वा-र-नद-मुख",
        "definition_hi": "नदी का वह गहरा व संकरा मुहाना जहाँ नदी बिना डेल्टा बनाए सीधे समुद्र के खारे ज्वारीय जल में मिलती है (जैसे नर्मदा और तापी)।",
        "definition_en": "Funnel-shaped tidal river mouth where fresh river water meets seawater directly without forming a delta (e.g., Narmada & Tapi)."
      }
    ],
    "quick_check": {
      "q_hi": "किस प्रायद्वीपीय नदी को उसके विशाल आकार और विस्तार के कारण \"दक्षिण गंगा\" कहा जाता है?",
      "q_en": "Which Peninsular river is called \"Dakshin Ganga\" due to its length and vast basin?",
      "answer_hi": "गोदावरी नदी को (लंबाई लगभग 1,500 किमी)।",
      "answer_en": "The Godavari River (~1,500 km long)."
    }
  },
  {
    "id": "sst9-5-sec3-climate-mechanism",
    "order": 3,
    "heading_hi": "3. भारत की जलवायु: मौसम बनाम जलवायु, 6 नियंत्रक कारक एवं मानसून की कार्यविधि",
    "heading_en": "3. Climate of India: Weather vs Climate, 6 Controls & Monsoon Mechanism",
    "analogy_hi": "**मौसम** हमारे रोज़ के मूड जैसा है जो सुबह धूप और शाम को बारिश में बदल सकता है, जबकि **जलवायु** 30 वर्षों के औसत स्वभाव जैसी है — जैसे हम जानते हैं कि बिहार में मई में गर्म **लू** चलेगी, जुलाई में **मानसून** बरसेगा और जनवरी में कड़ाके की ठंड पड़ेगी!",
    "analogy_en": "**Weather** is like a daily mood that can shift from sunny morning to rainy evening, while **Climate** is the 30-year personality — we always know Bihar will face scorching **Loo** in May, **Monsoon** downpours in July, and crisp winter cold in January!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "दक्षिण-पश्चिम मानसून की दो शाखाएँ एवं बिहार तक वर्षा का मार्ग",
      "title_en": "Two Branches of Southwest Monsoon & Rainfall Path to Bihar",
      "caption_hi": "कोरिओलिस बल से दाईं ओर मुड़कर मानसून 1 जून को केरल और मध्य जून में बंगाल की खाड़ी से बिहार पहुँचता है।",
      "caption_en": "Deflected right by Coriolis force, monsoon hits Kerala around 1 June and Bihar via Bay of Bengal by mid-June.",
      "viewBox": "0 0 640 270",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 15,
          "width": 610,
          "height": 240,
          "rx": 10,
          "fill": "#F0F9FF",
          "stroke": "#0284C7",
          "strokeWidth": 1.5
        },
        {
          "kind": "polygon",
          "points": "310,35 450,80 415,125 320,225 230,125 210,80",
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 92,
          "text_hi": "निम्न वायुदाब केंद्र (उत्तर भारत)",
          "text_en": "Low Pressure Zone (North India)",
          "fill": "#991B1B",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 382,
          "cy": 105,
          "r": 4,
          "fill": "#DC2626"
        },
        {
          "kind": "label",
          "x": 382,
          "y": 120,
          "text_hi": "बिहार (10–15 जून)",
          "text_en": "Bihar (10–15 June)",
          "fill": "#991B1B",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "arrow",
          "x1": 110,
          "y1": 220,
          "x2": 240,
          "y2": 155,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 140,
          "y1": 235,
          "x2": 280,
          "y2": 195,
          "stroke": "#1E3A8A",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 125,
          "y": 175,
          "text_hi": "अरब सागर शाखा",
          "text_en": "Arabian Sea Branch",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 125,
          "y": 192,
          "text_hi": "1 जून: केरल तट",
          "text_en": "1 June: Kerala Coast",
          "fill": "#1E40AF",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 500,
          "y1": 225,
          "x2": 455,
          "y2": 120,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "arrow",
          "x1": 455,
          "y1": 120,
          "x2": 392,
          "y2": 106,
          "stroke": "#059669",
          "strokeWidth": 3
        },
        {
          "kind": "label",
          "x": 525,
          "y": 175,
          "text_hi": "बंगाल की खाड़ी शाखा",
          "text_en": "Bay of Bengal Branch",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 525,
          "y": 192,
          "text_hi": "मासिनराम → बिहार → उ.प्र.",
          "text_en": "Mawsynram → Bihar → UP",
          "fill": "#047857",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 320,
          "y": 245,
          "text_hi": "हिंद महासागर (उच्च वायुदाब — दक्षिण-पश्चिम मानसून पवनें)",
          "text_en": "Indian Ocean (High Pressure — SW Monsoon Winds)",
          "fill": "#0369A1",
          "fontSize": 11,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### भारत की जलवायु (उष्णकटिबंधीय मानसूनी) को नियंत्रित करने वाले 6 कारक\n1. **अक्षांश:** कर्क रेखा भारत को उष्णकटिबंधीय (दक्षिण) व उपोष्णकटिबंधीय (उत्तर) भागों में बाँटती है।\n2. **ऊँचाई (Altitude):** ऊँचाई बढ़ने पर तापमान घटता है (हिमालय मध्य एशिया की बर्फीली हवाओं को रोकता है)।\n3. **वायुदाब एवं पवन तंत्र:** **कोरिओलिस बल (फेरल का नियम)** — पृथ्वी के घूर्णन से उत्तरी गोलार्द्ध में पवनें दाहिनी ओर मुड़कर दक्षिण-पश्चिम मानसून बनती हैं।\n4. **समुद्र से दूरी (महाद्वीपीयता):** मुंबई में सम जलवायु, जबकि पटना व दिल्ली में भीषण गर्मी और कड़ाके की ठंड।\n5. **महासागरीय धाराएँ** एवं **6. उच्चावच लक्षण** (पहाड़ों के पवनमुखी ढाल पर भारी वर्षा, विमुख ढाल पर वृष्टिछाया क्षेत्र)।\n\n### मानसून को प्रभावित करने वाले 4 आधुनिक कारक\n- **जेट धाराएँ (Jet Streams):** क्षोभमंडल में 12,000 मी से ऊपर तेज बहने वाली पश्चिमी/पूर्वी पवनें।\n- **अंतः उष्णकटिबंधीय अभिसरण क्षेत्र (ITCZ):** गर्मियों में गंगा के मैदान पर खिसकने वाली निम्न वायुदाब गर्त (मानसून गर्त)।\n- **पश्चिमी चक्रवाती विक्षोभ:** भूमध्य सागर से शीत ऋतु में आकर उत्तर भारत में हल्की वर्षा (**महावट**) करते हैं, जो **रबी (गेहूँ) फसल** के लिए अमृत है।\n- **एल-नीनो (El Nino):** पेरू तट पर हर 2–5 वर्ष में आने वाली अस्थायी **गर्म समुद्री धारा**, जो भारतीय मानसून को कमजोर कर सूखे का खतरा बढ़ाती है।",
    "concept_md_en": "### Six Controls Shaping India’s Monsoon Climate\n1. **Latitude:** Tropic of Cancer divides India into tropical south and sub-tropical north.\n2. **Altitude:** Temperature falls with height; the Himalayas block freezing Central Asian winds.\n3. **Pressure & Winds:** Due to the **Coriolis Force (Ferrel’s Law)**, winds deflect right in the Northern Hemisphere, forming moisture-laden SW Monsoon winds.\n4. **Distance from the Sea (Continentality):** Mumbai enjoys mild weather while inland Patna and Delhi experience extreme summers and winters.\n5. **Ocean Currents** & **6. Relief Features** (windward slopes get heavy rain; leeward sides stay rain-shadow).\n\n### Four Modern Drivers of the Indian Monsoon\n- **Jet Streams:** Narrow high-altitude (>12,000 m) fast-flowing air belts in the troposphere.\n- **ITCZ (Monsoon Trough):** Broad low-pressure trough shifting over the Ganga plain in summer.\n- **Western Cyclonic Disturbances:** Winter depressions from the Mediterranean bringing **Mahawat** rainfall vital for **Rabi (wheat)** crops.\n- **El Nino:** Periodic warm ocean current off Peru that weakens the Indian monsoon.",
    "exam_tip_hi": "शब्दोत्पत्ति OMR: **\"मानसून\" अरबी भाषा के \"मौसिम (Mausim)\"** शब्द से बना है, जिसका अर्थ \"मौसम\" या पवन की दिशा में मौसमी उलटफेर है।",
    "exam_tip_en": "Key OMR word origin: **Monsoon** comes from the Arabic word **Mausim**, meaning seasonal reversal of wind direction.",
    "glossary_terms": [
      {
        "term_hi": "कोरिओलिस बल (फेरल नियम)",
        "term_en": "Coriolis Force (Ferrel’s Law)",
        "pronunciation_hi": "को-रि-ओ-लिस बल",
        "definition_hi": "पृथ्वी के घूर्णन से उत्पन्न आभासी बल जिसके कारण पवनें उत्तरी गोलार्द्ध में दाहिनी ओर तथा दक्षिणी गोलार्द्ध में बाईं ओर विक्षेपित हो जाती हैं।",
        "definition_en": "Apparent force caused by Earth’s rotation that deflects winds to the right in the Northern Hemisphere and to the left in the Southern Hemisphere."
      },
      {
        "term_hi": "एल-नीनो (El Nino)",
        "term_en": "El Nino",
        "pronunciation_hi": "एल-नी-नो",
        "definition_hi": "पेरू के तट पर क्रिसमस के आसपास बहने वाली अस्थायी गर्म महासागरीय धारा जो भारतीय मानसून की वर्षा को कमजोर करती है।",
        "definition_en": "Periodic warm ocean current off the coast of Peru that weakens the Indian Southwest Monsoon."
      }
    ],
    "quick_check": {
      "q_hi": "शीत ऋतु में भूमध्य सागर से आने वाले \"पश्चिमी चक्रवाती विक्षोभ\" से होने वाली वर्षा किस फसल के लिए अत्यंत लाभदायक है?",
      "q_en": "Winter rainfall from Western Cyclonic Disturbances (Mahawat) is highly beneficial for which crop season?",
      "answer_hi": "रबी फसलों (विशेषकर गेहूँ, चना और सरसों) के लिए।",
      "answer_en": "For Rabi crops (especially wheat, gram, and mustard)."
    }
  },
  {
    "id": "sst9-5-sec4-seasons-bihar",
    "order": 4,
    "heading_hi": "4. भारत की चार ऋतुएँ, वर्षा का वितरण एवं बिहार की जलवायु विशेषताएँ",
    "heading_en": "4. The Four Seasons of India, Rainfall Distribution & Bihar’s Climate",
    "analogy_hi": "भारत की चार ऋतुएँ बिहार के ग्रामीण कैलेंडर से हूबहू मिलती हैं — माघ-पूस की ठंड (शीत ऋतु), जेठ-बैसाख की **लू** (ग्रीष्म), सावन-भादों की झमाझम **मानसूनी बारिश** (वर्षा ऋतु) और **क्वार की उमस** (लौटता मानसून)! ध्यान दें कि बिहार में सबसे अधिक बारिश पूर्व में **किशनगंज** में और सबसे कम दक्षिण-पश्चिम में **औरंगाबाद-गया** में होती है।",
    "analogy_en": "India’s four climatic seasons mirror Bihar’s rural calendar — crisp winter chill, fiery May **Loo** winds, joyful July–August **Monsoon** downpours, and sticky **October Heat** (retreating monsoon)! Within Bihar, **Kishanganj** in the northeast receives the heaviest rainfall while **Aurangabad–Gaya** in the southwest gets the least.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत की चार प्रमुख ऋतुएँ — अवधि, पवन व विशिष्ट स्थानीय घटनाएँ",
      "title_en": "Four Main Seasons of India — Months, Winds & Local Weather Phenomena",
      "headers_hi": [
        "ऋतु",
        "अवधि",
        "मुख्य विशेषता एवं स्थानीय पवनें"
      ],
      "headers_en": [
        "Season",
        "Months",
        "Key Features & Local Phenomena"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. शीत ऋतु",
            "मध्य नवंबर – फरवरी",
            "उत्तर-पूर्वी व्यापारिक पवनें; पश्चिमी विक्षोभ से \"महावट\" वर्षा (रबी गेहूँ हेतु वरदान)"
          ],
          "cells_en": [
            "1. Cold Weather (Winter)",
            "Mid-Nov – Feb",
            "NE Trade Winds; Western Disturbances bring \"Mahawat\" rain for Rabi wheat"
          ]
        },
        {
          "cells_hi": [
            "2. ग्रीष्म ऋतु",
            "मार्च – मई",
            "उत्तर भारत/बिहार में गर्म शुष्क \"लू\", बंगाल-बिहार में \"काल बैसाखी\", केरल-कर्नाटक में \"आम्र वर्षा\""
          ],
          "cells_en": [
            "2. Hot Weather (Summer)",
            "March – May",
            "Hot dry \"Loo\" in North India/Bihar, \"Kaal Baisakhi\" in Bengal, \"Mango Showers\" in Kerala"
          ]
        },
        {
          "cells_hi": [
            "3. वर्षा ऋतु (आगमन)",
            "जून – सितंबर",
            "दक्षिण-पश्चिम मानसून (अरब सागर + बंगाल की खाड़ी); मेघालय के मासिनराम में विश्व की सर्वाधिक वर्षा"
          ],
          "cells_en": [
            "3. Advancing Monsoon",
            "June – Sept",
            "SW Monsoon (Arabian Sea & Bay of Bengal); Mawsynram (Meghalaya) wettest place on Earth"
          ]
        },
        {
          "cells_hi": [
            "4. लौटता मानसून",
            "अक्टूबर – नवंबर",
            "उच्च ताप व आर्द्रता से \"क्वार की उमस\" (October Heat); तमिलनाडु के कोरोमंडल तट पर शीतकालीन वर्षा"
          ],
          "cells_en": [
            "4. Retreating Monsoon",
            "Oct – Nov",
            "\"October Heat\" from warmth + humidity; heavy winter rains on Tamil Nadu’s Coromandel coast"
          ]
        }
      ]
    },
    "concept_md_hi": "### वर्षा का असमान वितरण एवं मानसून: एकता का सूत्र\n- **सर्वाधिक वर्षा (>400 सेमी):** पश्चिमी घाट का पवनमुखी भाग और पूर्वोत्तर भारत — मेघालय की खासी पहाड़ियों में स्थित **मासिनराम (Mawsynram)** विश्व का सर्वाधिक वर्षा वाला स्थान है (स्टैलेक्टाइट व स्टैलेग्माइट गुफाओं के लिए भी प्रसिद्ध)।\n- **न्यूनतम वर्षा (<60 सेमी):** पश्चिमी राजस्थान (जैसलमेर/थार), लेह (लद्दाख — शीत मरुस्थल) और सह्याद्रि के पूर्व का वृष्टिछाया क्षेत्र।\n- **बिहार में वर्षा की प्रवृत्ति:** बंगाल की खाड़ी की मानसून शाखा पूर्व से पश्चिम की ओर घटती जाती है — इसलिए **किशनगंज** में बिहार की सर्वाधिक वर्षा (~200 सेमी) होती है, पटना में मध्यम (~110 सेमी) और दक्षिण-पश्चिमी जिलों (**औरंगाबाद, गया, अरवल**) में अपेक्षाकृत कम वर्षा होती है।\n- **मानसून एकता का परिचायक:** संपूर्ण भारतीय कृषि चक्र, त्योहार (छठ, ओणम, पोंगल, बिहू), नदियाँ और ग्रामीण अर्थव्यवस्था मानसून के एक ही लय से जुड़े हैं।",
    "concept_md_en": "### Uneven Rainfall Distribution & Monsoon as a Unifying Bond\n- **Heaviest Rainfall (>400 cm):** Western slopes of Western Ghats and Northeast India — **Mawsynram** (Khasi Hills, Meghalaya) records the highest average rainfall in the world.\n- **Scanty Rainfall (<60 cm):** Western Rajasthan (Thar), Leh in Ladakh (cold desert), and the Deccan rain-shadow interior.\n- **Bihar’s Rainfall Gradient:** Since the Bay of Bengal monsoon branch weakens moving westward, **Kishanganj** gets Bihar’s heaviest rainfall (~200 cm), Patna moderate (~110 cm), and southwestern districts (**Aurangabad, Gaya**) much less.\n- **Monsoon as a Unifying Bond:** Agriculture, river flow, animal life, and festivals across India beat to the shared rhythm of the monsoon.",
    "exam_tip_hi": "4 सबसे लोकप्रिय OMR शब्द: **लू = ग्रीष्म की गर्म शुष्क हवा**, **काल बैसाखी = बंगाल-पूर्वी भारत में वैशाख की तेज आँधी-वर्षा**, **आम्र वर्षा = केरल-कर्नाटक में आम पकाने वाली पूर्व-मानसून वर्षा**, **मासिनराम = विश्व में सर्वाधिक वर्षा (मेघालय)**।",
    "exam_tip_en": "Four guaranteed OMR terms: **Loo = hot dry summer wind**, **Kaal Baisakhi = Bengal summer storm**, **Mango Showers = Kerala pre-monsoon rain**, **Mawsynram = wettest place on Earth (Meghalaya)**.",
    "glossary_terms": [
      {
        "term_hi": "काल बैसाखी एवं आम्र वर्षा",
        "term_en": "Kaal Baisakhi and Mango Showers",
        "pronunciation_hi": "काल बै-सा-खी ए-वं आम्र वर-षा",
        "definition_hi": "काल बैसाखी वैशाख माह में पश्चिम बंगाल में आने वाली विनाशकारी गरज-तूफान वाली वर्षा है, जबकि आम्र वर्षा ग्रीष्म के अंत में केरल-कर्नाटक में आमों को जल्दी पकाने वाली पूर्व-मानसून वर्षा है।",
        "definition_en": "Kaal Baisakhi refers to violent pre-monsoon thunderstorms in West Bengal; Mango Showers are pre-monsoon rains in Kerala and Karnataka that help ripen mangoes."
      },
      {
        "term_hi": "क्वार की उमस (October Heat)",
        "term_en": "October Heat",
        "pronunciation_hi": "क्वार की उ-मस",
        "definition_hi": "अक्टूबर में मानसून की वापसी के समय दिन के उच्च तापमान और गीली भूमि की आर्द्रता से बनने वाला अत्यंत कष्टकारी व उमस भरा मौसम।",
        "definition_en": "Oppressive, muggy weather during October caused by high daytime temperatures combined with moist land during monsoon retreat."
      }
    ],
    "quick_check": {
      "q_hi": "विश्व में सर्वाधिक औसत वार्षिक वर्षा किस स्थान पर होती है और वह भारत के किस राज्य में है?",
      "q_en": "Which place receives the highest average annual rainfall in the world, and in which Indian state is it located?",
      "answer_hi": "मासिनराम (Mawsynram), जो मेघालय राज्य की खासी पहाड़ियों में स्थित है।",
      "answer_en": "Mawsynram, located in the Khasi Hills of Meghalaya."
    }
  },
  {
    "id": "sst9-5-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 **भारत: भूमि एवं लोग** के पाठ 3 (अपवाह स्वरूप) और पाठ 4 (जलवायु) के सभी अभ्यास प्रश्नों के सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "All textbook exercises from SCERT Bihar Class 9 Geography **Bharat: Bhumi Evam Log** Chapters 3 & 4 are solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — अपवाह तंत्र एवं जलवायु मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — Drainage & Climate Master Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "वूलर झील निम्नलिखित में से किस राज्य/क्षेत्र में स्थित है?",
            "जम्मू एवं कश्मीर (भारत की सबसे बड़ी मीठे जल की झील)"
          ],
          "cells_en": [
            "Objective 1",
            "In which region is Wular Lake situated?",
            "Jammu & Kashmir (India’s largest freshwater lake)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "नर्मदा नदी का उद्गम स्थान कहाँ है?",
            "अमरकंटक पहाड़ी (मध्य प्रदेश)"
          ],
          "cells_en": [
            "Objective 2",
            "Where does the Narmada River originate?",
            "Amarkantak Hills (Madhya Pradesh)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "निम्नलिखित में से कौन-सी लवणीय जल (खारे पानी) वाली झील है?",
            "सांभर झील (राजस्थान; तटीय लैगून में चिल्का)"
          ],
          "cells_en": [
            "Objective 3",
            "Which is a saltwater lake?",
            "Sambhar Lake (Rajasthan; coastal lagoon: Chilika)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "प्रायद्वीपीय भारत की सबसे लंबी नदी कौन-सी है?",
            "गोदावरी नदी (लगभग 1,500 किमी — दक्षिण गंगा)"
          ],
          "cells_en": [
            "Objective 4",
            "Which is the longest Peninsular river?",
            "Godavari River (~1,500 km — Dakshin Ganga)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "इनमें से किस स्थान पर विश्व में सबसे अधिक वर्षा होती है?",
            "मासिनराम (मेघालय)"
          ],
          "cells_en": [
            "Objective 5",
            "Which place receives the world’s highest rainfall?",
            "Mawsynram (Meghalaya)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "ग्रीष्म ऋतु में उत्तरी मैदानों में बहने वाली गर्म पवन को क्या कहते हैं?",
            "लू (Loo)"
          ],
          "cells_en": [
            "Objective 6",
            "Hot dry summer wind blowing in Northern Plains?",
            "Loo"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 7",
            "भारत में मानसून का आगमन लगभग कब होता है?",
            "जून के प्रारंभ में (1 जून केरल; 10–15 जून बिहार)"
          ],
          "cells_en": [
            "Objective 7",
            "When does the monsoon arrive in India?",
            "Early June (1 June Kerala; 10–15 June Bihar)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 8",
            "तमिलनाडु के तट पर अधिकतर वर्षा किस मौसम में होती है?",
            "अक्टूबर-नवंबर (लौटते उत्तर-पूर्वी मानसून से)"
          ],
          "cells_en": [
            "Objective 8",
            "When does Tamil Nadu coast get most of its rain?",
            "October–November (retreating NE monsoon)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु प्रश्नोत्तर\n1. **गंगा के मैदान में पूर्व से पश्चिम की ओर वर्षा क्यों घटती जाती है?**\n   बंगाल की खाड़ी से उठने वाली मानसूनी पवनें जैसे-जैसे पश्चिम बंगाल और बिहार (किशनगंज-पटना) से उत्तर प्रदेश व राजस्थान की ओर बढ़ती हैं, उनकी नमी (आर्द्रता) धीरे-धीरे बरसकर कम होती जाती है — इसलिए पूर्व से पश्चिम वर्षा घटती जाती है।\n2. **तमिलनाडु तट पर शीत ऋतु (अक्टूबर-नवंबर) में वर्षा क्यों होती है?**\n   दक्षिण-पश्चिम मानसून के समय तमिलनाडु पश्चिमी घाट के वृष्टिछाया क्षेत्र में पड़ता है, परंतु अक्टूबर-नवंबर में **उत्तर-पूर्वी लौटता मानसून** बंगाल की खाड़ी से नमी ग्रहण कर सीधे कोरोमंडल तट (तमिलनाडु) पर भारी वर्षा करता है।\n3. **नदियों और झीलों का आर्थिक महत्व लिखें:** सिंचाई, जलविद्युत उत्पादन, नौपरिवहन, मत्स्य पालन, पेयजल आपूर्ति, बाढ़ नियंत्रण तथा पर्यटन विकास।",
    "concept_md_en": "### SCERT Bihar Exercises — Short Solutions\n1. **Why does rainfall decrease from east to west in the Northern Plains?**\n   As moisture-bearing winds from the Bay of Bengal travel inland across Bengal, Bihar, UP, and Rajasthan, they steadily shed moisture along the way.\n2. **Why does the Tamil Nadu coast receive winter rainfall?**\n   During summer SW Monsoon it lies in a rain shadow, whereas during October–November the retreating **Northeast Monsoon** picks up moisture over the Bay of Bengal and rains heavily on the Coromandel coast.\n3. **Economic value of rivers & lakes:** Irrigation, hydroelectricity, navigation, fisheries, drinking water, flood moderation, and tourism.",
    "exam_tip_hi": "\"तमिलनाडु में जाड़े में वर्षा क्यों होती है?\" और \"पूर्व से पश्चिम वर्षा क्यों घटती है?\" — दोनों प्रश्न हर दूसरे साल कक्षा 9 में 2-अंक में पूछे जाते हैं।",
    "exam_tip_en": "Both \"Why winter rain in Tamil Nadu?\" and \"Why rain decreases East-to-West?\" are classic repeating 2-mark Class 9 questions.",
    "glossary_terms": [
      {
        "term_hi": "वृष्टिछाया क्षेत्र",
        "term_en": "Rain-Shadow Area",
        "pronunciation_hi": "वृष-टि-छा-या क्षे-त्र",
        "definition_hi": "पर्वत का वह पवन-विमुख (दूसरा) ढाल जहाँ नमी खो चुकी हवाएँ पहुँचने के कारण बहुत कम वर्षा होती है (जैसे पश्चिमी घाट के पूर्व का दक्कन भाग)।",
        "definition_en": "Leeward side of a mountain range receiving very little rainfall because winds lose moisture on the windward slope."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में सर्वाधिक और सबसे कम वर्षा किन जिलों में दर्ज की जाती है?",
      "q_en": "Which districts record the highest and lowest rainfall in Bihar?",
      "answer_hi": "सर्वाधिक वर्षा किशनगंज (उत्तर-पूर्व) में तथा अपेक्षाकृत कम वर्षा दक्षिण-पश्चिम के औरंगाबाद-गया क्षेत्र में।",
      "answer_en": "Highest in Kishanganj (northeast) and lowest in southwestern districts like Aurangabad and Gaya."
    }
  },
  {
    "id": "sst9-5-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "नदियों, झीलों और भारतीय मानसून से कक्षा 9 वार्षिक परीक्षा में हर साल सबसे ज़्यादा 1-अंक, 2-अंक और 5-अंक प्रश्न आते हैं — नीचे दिया बैंक आपका 100% कवच है!",
    "analogy_en": "Rivers, lakes, and the Indian Monsoon make up the highest-scoring section of Class 9 Geography — master every model row below!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 5",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 5",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "किस नदी को \"बिहार का शोक\" कहा जाता है?",
            "कोसी नदी (मार्ग बदलने व भीषण बाढ़ के कारण)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which river is known as the \"Sorrow of Bihar\"?",
            "Kosi River (frequent course shifts & floods)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "सिंधु जल समझौता (1960) के तहत भारत कितना जल उपयोग कर सकता है?",
            "केवल 20 प्रतिशत जल (भारत-पाकिस्तान समझौता)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "What % of Indus water can India use under 1960 Treaty?",
            "20% of total water (India–Pakistan Treaty)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "बिहार के बेगूसराय की प्रसिद्ध गोखुर झील कौन-सी है?",
            "काँवर झील (Kawar Lake — रामसर आर्द्रभूमि)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Famous ox-bow lake of Begusarai, Bihar?",
            "Kawar Lake (Ramsar Wetland)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "जेट धाराएँ (Jet Streams) एवं कोरिओलिस बल क्या हैं?",
            "जेट धाराएँ क्षोभमंडल की तेज ऊपरी पवनें हैं; कोरिओलिस बल पृथ्वी घूर्णन से पवनों को उत्तरी गोलार्द्ध में दाएँ मोड़ता है।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "What are Jet Streams and Coriolis Force?",
            "Fast high-altitude tropospheric winds; rotational force deflecting winds right in Northern Hemisphere."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "हिमालयी व प्रायद्वीपीय नदियों में अंतर लिखें अथवा भारत की चार ऋतुओं का वर्णन करें।",
            "स्पष्ट 4-बिंदु तुलना तालिका या चारों ऋतुओं के माह, पवन व स्थानीय घटनाएँ।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Differentiate Himalayan vs Peninsular rivers OR describe 4 seasons.",
            "Crisp 4-point table or all 4 seasons with months, winds & local phenomena."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 परीक्षक टिप्स (नदियाँ व जलवायु)\n- **हिमालयी बनाम प्रायद्वीपीय नदियाँ** प्रश्न पर हमेशा 4 तुलना आधार लिखें: (1) जल प्रकृति (सदावाहिनी बनाम मौसमी), (2) मार्ग की लंबाई, (3) अपरदन व डेल्टा/ज्वारनदमुख, (4) सटीक उदाहरण।\n- **मानसून की क्रियाविधि** में **ITCZ**, **कोरिओलिस बल**, **जेट धारा**, **अरब सागर शाखा** और **बंगाल की खाड़ी शाखा** इन 5 शब्दों को अवश्य रेखांकित करें।",
    "concept_md_en": "### Examiner Scoring Tips (Rivers & Climate)\n- For **Himalayan vs Peninsular rivers**, always compare 4 criteria: perennial vs seasonal, course length, delta vs estuary, and named examples.\n- For **monsoon mechanism**, underline **ITCZ**, **Coriolis Force**, **Jet Stream**, **Arabian Sea branch**, and **Bay of Bengal branch**.",
    "exam_tip_hi": "ध्यान दें: **नर्मदा व तापी** (पश्चिम वाहिनी, ज्वारनदमुख) को **गोदावरी-कृष्णा-कावेरी** (पूर्व वाहिनी, डेल्टा) से कभी न मिलाएँ!",
    "exam_tip_en": "Never mix up west-flowing **Narmada & Tapi** (estuaries) with east-flowing **Godavari, Krishna & Kaveri** (deltas)!",
    "glossary_terms": [
      {
        "term_hi": "जेट धाराएँ (Jet Streams)",
        "term_en": "Jet Streams",
        "pronunciation_hi": "जेट धा-रा-एँ",
        "definition_hi": "क्षोभमंडल में 12,000 मीटर से अधिक ऊँचाई पर अत्यधिक गति से बहने वाली संकरी वायु धाराएँ जो भारत के मानसून व पश्चिमी विक्षोभ को प्रभावित करती हैं।",
        "definition_en": "Narrow belt of high-altitude (>12,000 m) fast-flowing tropospheric winds influencing India’s monsoon and winter weather."
      }
    ],
    "quick_check": {
      "q_hi": "जबलपुर के पास संगमरमर की चट्टानों पर प्रसिद्ध \"धुआँधार जलप्रपात\" किस नदी द्वारा बनाया जाता है?",
      "q_en": "Which river creates the famous \"Dhuadhar Falls\" over marble rocks near Jabalpur?",
      "answer_hi": "नर्मदा नदी द्वारा (मध्य प्रदेश)।",
      "answer_en": "The Narmada River (Madhya Pradesh)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "1960",
      "fact_hi": "सिंधु जल समझौता (भारत-पाकिस्तान) — भारत सिंधु तंत्र के कुल जल का 20% उपयोग कर सकता है।",
      "fact_en": "Indus Water Treaty (India–Pakistan) — India allocated 20% of total water."
    },
    {
      "tag": "Devprayag",
      "fact_hi": "भागीरथी + अलकनंदा के संगम से गंगा बनती है (कुल लंबाई 2,500 किमी से अधिक)।",
      "fact_en": "Bhagirathi + Alaknanda meet at Devprayag to form the Ganga (>2,500 km)."
    },
    {
      "tag": "Kosi & Kawar",
      "fact_hi": "बिहार: कोसी नदी (\"बिहार का शोक\") व बेगूसराय की काँवर झील (एशिया की प्रमुख गोखुर झील)।",
      "fact_en": "Bihar: Kosi River (\"Sorrow of Bihar\") & Kawar Lake, Begusarai (ox-bow lake)."
    },
    {
      "tag": "Dakshin Ganga",
      "fact_hi": "गोदावरी (~1,500 किमी) प्रायद्वीपीय भारत की सबसे लंबी नदी; नर्मदा व तापी पश्चिम वाहिनी (ज्वारनदमुख)।",
      "fact_en": "Godavari (~1,500 km) longest Peninsular river; Narmada & Tapi flow west forming estuaries."
    },
    {
      "tag": "Wular & Chilika",
      "fact_hi": "वूलर (J&K) सबसे बड़ी मीठे पानी की झील; चिल्का (ओडिशा) सबसे बड़ी लैगून; सांभर (राजस्थान) खारी झील।",
      "fact_en": "Wular (J&K) largest freshwater lake; Chilika largest lagoon; Sambhar salt lake."
    },
    {
      "tag": "Mausim",
      "fact_hi": "\"मानसून\" अरबी शब्द \"मौसिम\" से बना है; 1 जून को केरल और 10–15 जून को बिहार में प्रवेश।",
      "fact_en": "Monsoon derives from Arabic \"Mausim\"; enters Kerala ~1 June & Bihar mid-June."
    },
    {
      "tag": "Mawsynram",
      "fact_hi": "मेघालय की खासी पहाड़ियों में विश्व की सर्वाधिक औसत वार्षिक वर्षा; बिहार में सर्वाधिक वर्षा किशनगंज।",
      "fact_en": "Mawsynram (Meghalaya) is world’s wettest place; Kishanganj wettest in Bihar."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "मौसम (Weather) और जलवायु (Climate) को एक ही अर्थ में लिख देना।",
      "mistake_en": "Treating Weather and Climate as identical terms.",
      "fix_hi": "मौसम = किसी एक समय/दिन की अल्पकालिक वायुमंडलीय अवस्था; जलवायु = बड़े क्षेत्र में 30+ वर्षों की मौसम अवस्थाओं का औसत।",
      "fix_en": "Weather = day-to-day atmospheric state; Climate = sum total of weather conditions over 30+ years."
    },
    {
      "mistake_hi": "ब्रह्मपुत्र के तिब्बत व बांग्लादेश नामों (सांगपो व जमुना) को उलट देना।",
      "mistake_en": "Mixing up Brahmaputra’s names in Tibet and Bangladesh.",
      "fix_hi": "तिब्बत = सांगपो (Tsangpo), अरुणाचल = दिहांग, असम = ब्रह्मपुत्र, बांग्लादेश = जमुना।",
      "fix_en": "Tibet = Tsangpo, Arunachal = Dihang, Assam = Brahmaputra, Bangladesh = Jamuna."
    },
    {
      "mistake_hi": "वूलर झील (मीठा जल) और चिल्का/सांभर झील (खारा जल) को आपस में मिला देना।",
      "mistake_en": "Confusing freshwater Wular Lake with saltwater Chilika or Sambhar Lakes.",
      "fix_hi": "वूलर (J&K) = सबसे बड़ी मीठे पानी की झील; चिल्का (ओडिशा) = तटीय खारी लैगून; सांभर (राजस्थान) = नमक झील।",
      "fix_en": "Wular = largest freshwater; Chilika = largest coastal saltwater lagoon; Sambhar = inland salt lake."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "हिमालयी बनाम प्रायद्वीपीय नदियाँ व गंगा-कोसी (बिहार)",
      "topic_en": "Himalayan vs Peninsular Rivers & Ganga-Kosi",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भारत की प्रमुख झीलें (वूलर, चिल्का, सांभर, काँवर)",
      "topic_en": "Major Lakes (Wular, Chilika, Sambhar, Kawar)",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "भारतीय मानसून की क्रियाविधि, जेट धारा, कोरिओलिस व एल-नीनो",
      "topic_en": "Monsoon Mechanism, Jet Streams & El Nino",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "भारत की 4 ऋतुएँ (लू, काल बैसाखी, आम्र वर्षा, तमिलनाडु वर्षा)",
      "topic_en": "Four Seasons (Loo, Kaal Baisakhi, Mango Showers)",
      "years": [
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
  'bseb-9-sst-ch5',
  3,
  'विद्यार्थी हिमालयी व प्रायद्वीपीय नदियों की तुलना करेंगे, बिहार की गंगा-कोसी-गंडक व काँवर झील को मानचित्र पर पहचानेंगे, मानसून के 6 नियंत्रक कारक व कोरिओलिस बल समझेंगे तथा भारत की 4 ऋतुओं का सटीक वर्णन करेंगे।',
  'Students will contrast Himalayan and Peninsular rivers, map Bihar’s Ganga-Kosi-Gandak and Kawar Lake, explain the 6 climate controls and Coriolis force, and describe India’s 4 seasons.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "हिमालयी व प्रायद्वीपीय नदियाँ तथा बिहार की नदियाँ",
    "phase_en": "Himalayan & Peninsular Rivers + Bihar River Network",
    "teacher_action_hi": "बोर्ड पर गंगा का मार्ग (देवप्रयाग → बक्सर → पटना → सुंदरवन) और नर्मदा-तापी बनाम गोदावरी-कावेरी का चित्र बनाकर अंतर तालिका लिखें।",
    "teacher_action_en": "Diagram the Ganga route through Bihar and build the Himalayan vs Peninsular comparison table on the board.",
    "student_check_hi": "पूछें: बिहार का शोक कौन-सी नदी है और दक्षिण गंगा किसे कहते हैं?",
    "student_check_en": "Ask: Which river is the Sorrow of Bihar and which is Dakshin Ganga?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "भारत की झीलें एवं मानसून की क्रियाविधि",
    "phase_en": "India’s Lakes & Mechanism of Indian Monsoon",
    "teacher_action_hi": "वूलर, चिल्का, सांभर और बेगूसराय की काँवर झील समझाएँ; फिर मौसम बनाम जलवायु, कोरिओलिस बल, जेट धारा व एल-नीनो को सरल चित्र से स्पष्ट करें।",
    "teacher_action_en": "Cover Wular, Chilika, Sambhar, and Kawar Lake; explain Weather vs Climate, Coriolis force, Jet Streams, and El Nino.",
    "student_check_hi": "दो छात्रों से एल-नीनो का मानसून पर प्रभाव और पश्चिमी विक्षोभ से लाभान्वित फसल पूछें।",
    "student_check_en": "Cold-call two students on El Nino’s impact and the crop aided by Western Disturbances."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "भारत की 4 ऋतुएँ, बिहार की वर्षा व परीक्षा अभ्यास",
    "phase_en": "Four Seasons, Bihar Rainfall & Exam Practice",
    "teacher_action_hi": "लू, काल बैसाखी, आम्र वर्षा, मासिनराम, क्वार की उमस व तमिलनाडु की शीतकालीन वर्षा को 4-स्तंभ तालिका में सिखाएँ।",
    "teacher_action_en": "Teach Loo, Kaal Baisakhi, Mango Showers, Mawsynram, October Heat, and Tamil Nadu winter rain in a 4-row chart.",
    "student_check_hi": "पूछें: बिहार में सर्वाधिक वर्षा किस जिले में होती है और पूर्व से पश्चिम वर्षा क्यों घटती है?",
    "student_check_en": "Ask: Which Bihar district gets the highest rainfall and why does rainfall decline East to West?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "नदियाँ व झीलें — ब्लैकबोर्ड कुंजी",
    "heading_en": "Rivers & Lakes — Blackboard Key",
    "points_hi": [
      "गंगा = भागीरथी + अलकनंदा (देवप्रयाग) | सिंधु समझौता = 1960 (भारत 20%)",
      "ब्रह्मपुत्र: सांगपो (तिब्बत) → दिहांग (अरुणाचल) → जमुना (बांग्लादेश)",
      "पश्चिम वाहिनी (ज्वारनदमुख): नर्मदा व तापी | दक्षिण गंगा: गोदावरी (1,500 किमी)",
      "झीलें: वूलर (मीठा, J&K), चिल्का (लैगून, ओडिशा), सांभर (खारी), काँवर (गोखुर, बिहार)"
    ],
    "points_en": [
      "Ganga = Bhagirathi + Alaknanda (Devprayag) | Indus Treaty = 1960 (20% India)",
      "Brahmaputra: Tsangpo (Tibet) → Dihang (Arunachal) → Jamuna (Bangladesh)",
      "West-flowing (estuary): Narmada & Tapi | Dakshin Ganga: Godavari (1,500 km)",
      "Lakes: Wular (fresh), Chilika (lagoon), Sambhar (salt), Kawar (ox-bow, Bihar)"
    ]
  },
  {
    "heading_hi": "भारतीय मानसून व 4 ऋतुएँ",
    "heading_en": "Indian Monsoon & 4 Seasons",
    "points_hi": [
      "मानसून = अरबी शब्द \"मौसिम\" | कोरिओलिस बल = उत्तरी गोलार्द्ध में दाएँ विक्षेपण",
      "शीत = पश्चिमी विक्षोभ (महावट — गेहूँ) | ग्रीष्म = लू, काल बैसाखी, आम्र वर्षा",
      "वर्षा = मासिनराम (मेघालय, सर्वाधिक) | बिहार सर्वाधिक = किशनगंज",
      "लौटता मानसून = क्वार की उमस (अक्टूबर) व तमिलनाडु तट पर वर्षा"
    ],
    "points_en": [
      "Monsoon = Arabic \"Mausim\" | Coriolis Force = deflects right in North Hemisphere",
      "Winter = Mahawat rain (wheat) | Summer = Loo, Kaal Baisakhi, Mango Showers",
      "Rainy = Mawsynram (wettest on Earth) | Bihar wettest = Kishanganj",
      "Retreating = October Heat & Tamil Nadu Coromandel winter rainfall"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "नदी-यात्रा रेखाचित्र (बिहार से बंगाल की खाड़ी)",
    "title_en": "River Journey Sketch (Bihar to Bay of Bengal)",
    "materials_hi": "चॉक व ब्लैकबोर्ड पर क्षैतिज गंगा रेखा",
    "materials_en": "Chalk and a horizontal Ganga line on the blackboard",
    "steps_hi": "छात्र बारी-बारी आकर गंगा के बाएँ किनारे (घाघरा, गंडक, कोसी) और दाएँ किनारे (सोन, पुनपुन) की सहायक नदियों के तीर जोड़ें।",
    "steps_en": "Students take turns drawing left-bank (Ghaghara, Gandak, Kosi) and right-bank (Son, Punpun) tributaries onto the Ganga."
  },
  {
    "title_hi": "ऋतु और स्थानीय पवन जोड़ी खेल",
    "title_en": "Season & Local Wind Match Game",
    "materials_hi": "कागज़ की 4 पर्चियाँ: लू, काल बैसाखी, आम्र वर्षा, महावट",
    "materials_en": "4 paper slips: Loo, Kaal Baisakhi, Mango Showers, Mahawat",
    "steps_hi": "संकोची विद्यार्थियों की जोड़ी एक पर्ची उठाए और उसका मौसम, राज्य और कृषि पर प्रभाव 1 वाक्य में बताए।",
    "steps_en": "Pairs draw one weather slip and state its season, Indian region, and crop effect in one crisp sentence."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "जल विभाजक, गोखुर झील, लू और कोरिओलिस बल की 2-2 पंक्तियों में परिभाषा लिखें।",
    "task_en": "Write 2-line definitions of Water Divide, Ox-bow Lake, Loo, and Coriolis Force."
  },
  {
    "level": "BOARD",
    "task_hi": "हिमालयी नदियों और प्रायद्वीपीय नदियों में 4 अंतर तालिका रूप में लिखें।",
    "task_en": "Write 4 tabular differences between Himalayan and Peninsular rivers."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "बिहार में बाढ़ (कोसी-गंडक) और सूखे (दक्षिण बिहार) के पीछे मानसून व नदी तंत्र की भूमिका पर 120 शब्द लिखें।",
    "task_en": "Write 120 words explaining how monsoon patterns and river systems cause both floods in North Bihar and drought in South Bihar."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि नर्मदा और तापी भी गंगा-गोदावरी की तरह बंगाल की खाड़ी में गिरकर डेल्टा बनाती हैं।",
    "misconception_en": "Students assume Narmada and Tapi also flow east and form deltas.",
    "correction_hi": "दोहराएँ: नर्मदा व तापी भ्रंश घाटी से पश्चिम (अरब सागर) की ओर बहती हैं और डेल्टा नहीं, बल्कि ज्वारनदमुख (Estuary) बनाती हैं।",
    "correction_en": "Reinforce: Narmada and Tapi flow west through rift valleys into the Arabian Sea forming estuaries, not deltas."
  },
  {
    "misconception_hi": "छात्र चेरापूँजी को आज भी विश्व का सर्वाधिक वर्षा वाला स्थान लिख देते हैं।",
    "misconception_en": "Students still write Cherrapunji as the wettest place on Earth.",
    "correction_hi": "अद्यतन तथ्य सिखाएँ: मेघालय में चेरापूँजी के पास स्थित **मासिनराम (Mawsynram)** वर्तमान में विश्व का सर्वाधिक वर्षा वाला स्थान है।",
    "correction_en": "Clarify: **Mawsynram** (near Cherrapunji in Meghalaya) holds the record for highest average rainfall on Earth."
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
    '10000031-0005-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Indus Water Treaty', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'सिंधु जल समझौता (1960) क्या है और इसके तहत भारत कितने प्रतिशत जल का उपयोग कर सकता है?',
    'What is the Indus Water Treaty (1960) and what percentage of water is allocated to India?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सिंधु जल समझौता (1960) किन देशों के बीच हुआ और इसमें भारत का जल हिस्सा कितना है?",
  "front_en": "Which countries signed the Indus Water Treaty (1960) and what share goes to India?",
  "back_hi": "1960 में भारत और पाकिस्तान के बीच हुए सिंधु जल समझौते के अनुसार भारत सिंधु नदी तंत्र के कुल जल का केवल 20 प्रतिशत उपयोग (मुख्यतः पंजाब, हरियाणा व राजस्थान में सिंचाई हेतु) कर सकता है।",
  "back_en": "Signed in 1960 between India and Pakistan, the Indus Water Treaty allows India to use 20% of the total water carried by the Indus river system for irrigation in Punjab, Haryana, and Rajasthan.",
  "pronunciation_hi": "सिं-धु जल स-म-झौ-ता",
  "mnemonic_hi": "सिंधु समझौता 1960 = भारत का हिस्सा 20% जल!",
  "mnemonic_en": "Indus Treaty 1960 = India gets 20% share!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch5', 'El Nino & Coriolis', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    'भारतीय मानसून के संदर्भ में "एल-नीनो (El Nino)" और "कोरिओलिस बल" क्या हैं?',
    'What are "El Nino" and the "Coriolis Force" in the context of the Indian Monsoon?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "\"एल-नीनो\" और \"कोरिओलिस बल\" भारतीय मानसून को कैसे प्रभावित करते हैं?",
  "front_en": "How do \"El Nino\" and \"Coriolis Force\" influence the Indian Monsoon?",
  "back_hi": "कोरिओलिस बल पृथ्वी के घूर्णन से उत्पन्न बल है जो उत्तरी गोलार्द्ध में पवनों को दाएँ मोड़कर दक्षिण-पश्चिम मानसून बनाता है। एल-नीनो पेरू तट की गर्म समुद्री धारा है जो भारतीय मानसून को कमजोर कर वर्षा घटाती है।",
  "back_en": "Coriolis Force from Earth’s rotation deflects winds right in the Northern Hemisphere to drive SW Monsoon winds. El Nino is a warm current off Peru that weakens the Indian monsoon.",
  "pronunciation_hi": "एल-नी-नो और को-रि-ओ-लिस बल",
  "mnemonic_hi": "कोरिओलिस = दाएँ मोड़े (मानसून लाए); एल-नीनो = गर्म धारा (मानसून घटाए)!",
  "mnemonic_en": "Coriolis = turns right (brings monsoon); El Nino = warm Peru current (weakens monsoon)!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Lakes & Rivers Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A की भारतीय नदी/झील को स्तंभ B की सही भौगोलिक पहचान से मिलाएँ:',
    'Match each Indian river or lake in Column A with its exact identity in Column B:',
    NULL, NULL,
    'वूलर मीठे पानी की, चिल्का लैगून, काँवर बिहार की गोखुर झील और गोदावरी दक्षिण गंगा है।', 'Wular is freshwater, Chilika is a coastal lagoon, Kawar is Bihar’s ox-bow lake, and Godavari is Dakshin Ganga.',
    'वूलर झील — सबसे बड़ी मीठे जल की झील; चिल्का — सबसे बड़ी खारी लैगून; काँवर झील — बेगूसराय (बिहार) की गोखुर झील; गोदावरी — दक्षिण गंगा।', 'Wular — largest freshwater lake; Chilika — largest coastal lagoon; Kawar — Begusarai ox-bow lake; Godavari — Dakshin Ganga.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक नदी या झील को उसकी सही पहचान से मिलाएँ",
  "instruction_en": "Match each river or lake with its key identity",
  "pairs": [
    {
      "id": "d1",
      "left_hi": "वूलर झील (जम्मू-कश्मीर)",
      "left_en": "Wular Lake (J&K)",
      "right_hi": "भारत की सबसे बड़ी मीठे पानी की झील",
      "right_en": "India’s largest freshwater lake"
    },
    {
      "id": "d2",
      "left_hi": "चिल्का झील (ओडिशा)",
      "left_en": "Chilika Lake (Odisha)",
      "right_hi": "भारत की सबसे बड़ी खारे पानी की लैगून झील",
      "right_en": "India’s largest saltwater lagoon"
    },
    {
      "id": "d3",
      "left_hi": "काँवर झील (बेगूसराय)",
      "left_en": "Kawar Lake (Begusarai)",
      "right_hi": "बिहार की प्रसिद्ध मीठे पानी की गोखुर झील",
      "right_en": "Bihar’s renowned freshwater ox-bow lake"
    },
    {
      "id": "d4",
      "left_hi": "गोदावरी नदी (1,500 किमी)",
      "left_en": "Godavari River (1,500 km)",
      "right_hi": "प्रायद्वीपीय भारत की सबसे लंबी \"दक्षिण गंगा\"",
      "right_en": "Longest Peninsular river — \"Dakshin Ganga\""
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Devprayag Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'गंगा नदी के उद्गम व संगम से जुड़ा शुद्ध वाक्य क्रम में बनाएँ:',
    'Arrange the tokens to form the exact geographical sentence on the formation of the Ganga:',
    NULL, NULL,
    'भागीरथी, अलकनंदा और देवप्रयाग को सही क्रम में जोड़ें।', 'Connect Bhagirathi, Alaknanda, and Devprayag in logical order.',
    'भागीरथी और अलकनंदा देवप्रयाग में मिलकर गंगा बनती हैं।', 'The Bhagirathi and Alaknanda merge at Devprayag to form the Ganga.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर गंगा के निर्माण का वाक्य पूरा करें",
  "prompt_en": "Order the tokens to state how the Ganga is formed",
  "grammar_formula": "नदियाँ + संगम स्थान + परिणाम",
  "tokens": [
    "भागीरथी और अलकनंदा",
    "देवप्रयाग में मिलकर",
    "गंगा नदी",
    "बनाती हैं"
  ],
  "distractors": [
    "अमरकंटक में",
    "नर्मदा नदी",
    "सूख जाती हैं"
  ],
  "correct_sentence": "भागीरथी और अलकनंदा देवप्रयाग में मिलकर गंगा नदी बनाती हैं",
  "pronunciation_hi": "भा-गी-र-थी और अ-ल-क-नं-दा देव-प्र-याग में मिल-कर गं-गा न-दी ब-ना-ती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Mawsynram Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'विश्व के सर्वाधिक वर्षा वाले स्थान का सटीक वाक्य क्रम में जोड़ें:',
    'Assemble the accurate geographical sentence about the wettest place on Earth:',
    NULL, NULL,
    'मेघालय, मासिनराम और विश्व की सर्वाधिक वर्षा को क्रम में रखें।', 'Connect Meghalaya, Mawsynram, and highest rainfall in the world.',
    'मेघालय के मासिनराम में विश्व की सर्वाधिक औसत वर्षा होती है।', 'Mawsynram in Meghalaya receives the highest average rainfall in the world.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "मासिनराम के बारे में शुद्ध भौगोलिक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to complete the Mawsynram rainfall fact",
  "grammar_formula": "राज्य + स्थान + विशेषता + क्रिया",
  "tokens": [
    "मेघालय के मासिनराम में",
    "विश्व की सर्वाधिक",
    "औसत वर्षा",
    "होती है"
  ],
  "distractors": [
    "राजस्थान के",
    "सबसे कम",
    "बर्फबारी"
  ],
  "correct_sentence": "मेघालय के मासिनराम में विश्व की सर्वाधिक औसत वर्षा होती है",
  "pronunciation_hi": "मे-घा-लय के मा-सिन-राम में विश-व की सर-वा-धिक औ-सत वर-षा हो-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Bihar Monsoon & Crop Advisory', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'बिहार के मौसम केंद्र के एक युवा भूगोलवेत्ता के रूप में आप किशनगंज और औरंगाबाद के किसानों को मानसून वर्षा के अंतर का सही कारण क्या बताएँगे?',
    'As a young meteorologist in Bihar, how will you explain the rainfall gap between Kishanganj and Aurangabad to farmers?',
    NULL, NULL,
    'बंगाल की खाड़ी की मानसूनी हवाओं की पूर्व से पश्चिम दिशा और नमी घटने का नियम याद करें।', 'Recall the Bay of Bengal monsoon branch moving east-to-west and gradually losing moisture.',
    'बिहार में मानसून बंगाल की खाड़ी की शाखा से पूर्व की ओर प्रवेश करता है; इसलिए पूर्वी सीमा पर स्थित किशनगंज में सर्वाधिक वर्षा होती है और पश्चिम बढ़ते-बढ़ते औरंगाबाद-गया तक नमी कम हो जाती है।', 'Monsoon winds from the Bay of Bengal enter Bihar from the east — hitting Kishanganj with heavy moisture first and shedding rain progressively before reaching Aurangabad and Gaya in the southwest.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "पटना मौसम विज्ञान केंद्र (मानसून वर्षा विश्लेषण)",
  "scene_title_en": "Patna Meteorological Advisory (Monsoon Rainfall Analysis)",
  "prompt_hi": "एक ही राज्य बिहार में किशनगंज में ~200 सेमी और औरंगाबाद में लगभग आधी वर्षा क्यों होती है? सही भौगोलिक व्याख्या चुनें:",
  "prompt_en": "Within the same state of Bihar, why does Kishanganj get ~200 cm rain while Aurangabad gets nearly half? Select the exact geographic explanation:",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "बिहार में पूर्व से पश्चिम मानसूनी वर्षा का ढाल",
    "title_en": "East-to-West Monsoon Rainfall Gradient Across Bihar",
    "headers_hi": [
      "जिला (दिशा)",
      "औसत वार्षिक वर्षा",
      "मुख्य कृषि अनुशंसा"
    ],
    "headers_en": [
      "District (Direction)",
      "Avg. Annual Rainfall",
      "Recommended Farming"
    ],
    "rows": [
      {
        "cells_hi": [
          "किशनगंज (उत्तर-पूर्व)",
          "~200 सेमी (सर्वाधिक)",
          "जूट, धान व चाय बागान"
        ],
        "cells_en": [
          "Kishanganj (Northeast)",
          "~200 cm (Highest)",
          "Jute, paddy & tea gardens"
        ]
      },
      {
        "cells_hi": [
          "पटना (मध्य बिहार)",
          "~110 सेमी (मध्यम)",
          "धान, गेहूँ, सब्ज़ियाँ"
        ],
        "cells_en": [
          "Patna (Central Bihar)",
          "~110 cm (Moderate)",
          "Paddy, wheat, vegetables"
        ]
      },
      {
        "cells_hi": [
          "औरंगाबाद / गया (दक्षिण-पश्चिम)",
          "~80–90 सेमी (कम)",
          "सिंचाई-आधारित धान, दलहन व तिलहन"
        ],
        "cells_en": [
          "Aurangabad / Gaya (SW)",
          "~80–90 cm (Lower)",
          "Irrigated paddy, pulses & oilseeds"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "बंगाल की खाड़ी की मानसूनी हवाएँ पूर्व से पश्चिम जाते हुए लगातार नमी खोती जाती हैं",
      "label_en": "Bay of Bengal monsoon winds lose moisture progressively as they travel east to west across Bihar"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "किशनगंज अरब सागर के ठीक किनारे स्थित है जबकि औरंगाबाद हिमालय की चोटी पर है",
      "label_en": "Kishanganj sits on the Arabian Sea coast while Aurangabad sits atop the Himalayas"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "किशनगंज में केवल शीतकालीन पश्चिमी विक्षोभ से ही सारी वर्षा होती है",
      "label_en": "Kishanganj receives all its annual rain solely from winter Western Disturbances"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "कोरिओलिस बल औरंगाबाद में बादलों को बनने से पूरी तरह रोक देता है",
      "label_en": "Coriolis Force completely prevents cloud formation over Aurangabad"
    }
  ],
  "correct_choice_id": "c1",
  "feedback_correct_hi": "एकदम सही! बंगाल की खाड़ी से आने वाली आर्द्र पवनें जैसे-जैसे पूर्व (किशनगंज) से पश्चिम (पटना → औरंगाबाद → उ.प्र.) बढ़ती हैं, उनकी नमी घटती जाती है।",
  "feedback_correct_en": "Spot on! Moist Bay of Bengal winds steadily lose water vapour as they move westward from Kishanganj through Patna toward Aurangabad and UP.",
  "feedback_wrong_hi": "फिर सोचें: बिहार में मानसून बंगाल की खाड़ी की ओर (पूर्व) से आता है और पश्चिम की ओर बढ़ते हुए उसकी नमी कम होती जाती है।",
  "feedback_wrong_en": "Re-check: Bihar receives rain mainly from the Bay of Bengal branch moving east to west, losing moisture along the way."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Narmada Origin', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'पश्चिम की ओर भ्रंश घाटी में बहने वाली नर्मदा नदी का उद्गम स्थल कहाँ है?',
    'Where is the source of the west-flowing Narmada River?',
    $json$[{"key":"A","text_hi":"अमरकंटक पहाड़ी (मध्य प्रदेश)","text_en":"Amarkantak Hills (Madhya Pradesh)"},{"key":"B","text_hi":"गंगोत्री हिमनद","text_en":"Gangotri Glacier"},{"key":"C","text_hi":"मानसरोवर झील","text_en":"Lake Mansarovar"},{"key":"D","text_hi":"ब्रह्मगिरि पहाड़ी","text_en":"Brahmagiri Range"}]$json$::jsonb, 'A',
    'यह मध्य प्रदेश में स्थित एक प्रमुख पठारी पहाड़ी है जहाँ से सोन नदी भी निकलती है।', 'A famous plateau hill in Madhya Pradesh that is also the source of the Son River.',
    'नर्मदा नदी मध्य प्रदेश के अमरकंटक से निकलकर भ्रंश घाटी में पश्चिम की ओर बहती हुई अरब सागर में ज्वारनदमुख बनाती है।', 'The Narmada rises in the Amarkantak Hills (MP), flows west through a rift valley, and forms an estuary in the Arabian Sea.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Sorrow of Bihar', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'बार-बार अपना मार्ग बदलने और विनाशकारी बाढ़ लाने के कारण किस नदी को "बिहार का शोक" कहा जाता है?',
    'Which river is known as the "Sorrow of Bihar" due to frequent course shifts and severe floods?',
    $json$[{"key":"A","text_hi":"सोन नदी","text_en":"Son River"},{"key":"B","text_hi":"कोसी नदी","text_en":"Kosi River"},{"key":"C","text_hi":"फल्गु नदी","text_en":"Phalgu River"},{"key":"D","text_hi":"पुनपुन नदी","text_en":"Punpun River"}]$json$::jsonb, 'B',
    'नेपाल से सप्तकोसी के रूप में आने वाली यह नदी उत्तर बिहार में भारी गाद जमा करती है।', 'Entering North Bihar from Nepal as Saptakosi, it deposits immense silt.',
    'कोसी नदी भारी गाद के कारण अपना रास्ता बदलती रहती है और उत्तर बिहार में भीषण बाढ़ लाती है, इसलिए इसे "बिहार का शोक" कहते हैं।', 'Heavy Himalayan silt forces the Kosi to shift channels repeatedly, causing devastating floods in North Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Wular Lake', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    'भारत की सबसे बड़ी प्राकृतिक मीठे पानी की झील "वूलर झील" कहाँ स्थित है?',
    'Where is "Wular Lake", India’s largest natural freshwater lake, located?',
    $json$[{"key":"A","text_hi":"राजस्थान","text_en":"Rajasthan"},{"key":"B","text_hi":"ओडिशा","text_en":"Odisha"},{"key":"C","text_hi":"जम्मू एवं कश्मीर","text_en":"Jammu and Kashmir"},{"key":"D","text_hi":"बिहार","text_en":"Bihar"}]$json$::jsonb, 'C',
    'यह भूगर्भीय क्रिया से बनी हिमालयी क्षेत्र की प्रसिद्ध मीठे जल की झील है।', 'A tectonic freshwater lake located in the Himalayan valley.',
    'जम्मू एवं कश्मीर में स्थित वूलर झील भारत की सबसे बड़ी प्राकृतिक मीठे पानी की झील है।', 'Wular Lake in Jammu and Kashmir is India’s largest natural freshwater lake of tectonic origin.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Brahmaputra Tibet Name', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    'ब्रह्मपुत्र नदी को तिब्बत में किस नाम से जाना जाता है?',
    'By what name is the Brahmaputra River known in Tibet?',
    $json$[{"key":"A","text_hi":"जमुना","text_en":"Jamuna"},{"key":"B","text_hi":"पद्मा","text_en":"Padma"},{"key":"C","text_hi":"दिहांग","text_en":"Dihang"},{"key":"D","text_hi":"सांगपो (Tsangpo)","text_en":"Tsangpo"}]$json$::jsonb, 'D',
    'अरुणाचल में इसे दिहांग और बांग्लादेश में जमुना कहते हैं; तिब्बत में इसका नाम "स" से शुरू होता है।', 'Called Dihang in Arunachal and Jamuna in Bangladesh; its Tibetan name starts with Ts-.',
    'ब्रह्मपुत्र को तिब्बत में सांगपो, अरुणाचल में दिहांग, असम में ब्रह्मपुत्र और बांग्लादेश में जमुना कहा जाता है।', 'The Brahmaputra is called Tsangpo in Tibet, Dihang in Arunachal, Brahmaputra in Assam, and Jamuna in Bangladesh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Loo Wind', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'ग्रीष्म ऋतु (मई-जून) में उत्तर भारत व बिहार के मैदानों में दिन के समय चलने वाली धूलभरी, गर्म व शुष्क पवनों को क्या कहते हैं?',
    'What are the strong, gusty, hot, dry winds blowing during summer afternoons over North India and Bihar called?',
    $json$[{"key":"A","text_hi":"लू (Loo)","text_en":"Loo"},{"key":"B","text_hi":"महावट","text_en":"Mahawat"},{"key":"C","text_hi":"जेट धारा","text_en":"Jet Stream"},{"key":"D","text_hi":"एल-नीनो","text_en":"El Nino"}]$json$::jsonb, 'A',
    'इन गर्म हवाओं के सीधे संपर्क से बिहार-यूपी में "लू लगना" (हीटस्ट्रोक) हो सकता है।', 'Direct exposure to these hot winds can cause severe heatstroke.',
    'मई-जून में उत्तर एवं उत्तर-पश्चिम भारत में चलने वाली अत्यंत गर्म व शुष्क स्थानीय पवनों को "लू" कहते हैं।', 'Loo refers to the scorching hot, dry summer afternoon winds blowing across North and Northwest India.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Tamil Nadu Winter Rain', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'तमिलनाडु के कोरोमंडल तट पर वर्ष की अधिकांश वर्षा किन महीनों में होती है?',
    'During which months does the Coromandel Coast of Tamil Nadu receive most of its annual rainfall?',
    $json$[{"key":"A","text_hi":"मार्च एवं अप्रैल","text_en":"March and April"},{"key":"B","text_hi":"अक्टूबर एवं नवंबर (लौटते मानसून से)","text_en":"October and November (Retreating Monsoon)"},{"key":"C","text_hi":"मई एवं जून","text_en":"May and June"},{"key":"D","text_hi":"केवल फरवरी में","text_en":"Only in February"}]$json$::jsonb, 'B',
    'इस समय उत्तर-पूर्वी पवनें बंगाल की खाड़ी से नमी लेकर दक्षिण-पूर्वी तट से टकराती हैं।', 'Northeast retreating winds pick up moisture over the Bay of Bengal during this season.',
    'अक्टूबर-नवंबर में लौटते हुए उत्तर-पूर्वी मानसून व चक्रवातों से तमिलनाडु के कोरोमंडल तट पर भारी वर्षा होती है।', 'The retreating Northeast Monsoon picks up moisture from the Bay of Bengal and brings heavy rains to Tamil Nadu in October–November.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Estuary Rivers', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'निम्नलिखित में से कौन-सा नदी युग्म पश्चिम की ओर बहकर अरब सागर में "ज्वारनदमुख (Estuary)" बनाता है?',
    'Which pair of Indian rivers flows westward to form estuaries in the Arabian Sea?',
    $json$[{"key":"A","text_hi":"गंगा और ब्रह्मपुत्र","text_en":"Ganga and Brahmaputra"},{"key":"B","text_hi":"गोदावरी और कृष्णा","text_en":"Godavari and Krishna"},{"key":"C","text_hi":"नर्मदा और तापी","text_en":"Narmada and Tapi"},{"key":"D","text_hi":"महानदी और कावेरी","text_en":"Mahanadi and Kaveri"}]$json$::jsonb, 'C',
    'ये दोनों प्रायद्वीपीय नदियाँ भ्रंश घाटी (Rift Valley) से होकर पश्चिम दिशा में बहती हैं।', 'Both Peninsular rivers flow westward through narrow rift valleys.',
    'नर्मदा और तापी केवल दो प्रमुख लंबी प्रायद्वीपीय नदियाँ हैं जो पश्चिम की ओर बहती हैं और डेल्टा के बजाय ज्वारनदमुख बनाती हैं।', 'Narmada and Tapi are the only two long Peninsular rivers flowing west through rift valleys to form estuaries.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Western Disturbances', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'शीत ऋतु में उत्तर भारत में "महावट" नामक हल्की वर्षा किन पवनों/प्रणालियों के कारण होती है?',
    'Winter rainfall locally known as "Mahawat" in northern India is caused by which weather system?',
    $json$[{"key":"A","text_hi":"दक्षिण-पश्चिम मानसून","text_en":"Southwest Monsoon"},{"key":"B","text_hi":"आम्र वर्षा","text_en":"Mango Showers"},{"key":"C","text_hi":"काल बैसाखी","text_en":"Kaal Baisakhi"},{"key":"D","text_hi":"पश्चिमी चक्रवाती विक्षोभ (भूमध्य सागर से)","text_en":"Western Cyclonic Disturbances (from Mediterranean)"}]$json$::jsonb, 'D',
    'ये विक्षोभ भूमध्य सागर से पश्चिमी जेट धारा के साथ भारत आते हैं और रबी गेहूँ के लिए वरदान हैं।', 'Brought from the Mediterranean Sea by westerly jet streams, aiding Rabi wheat.',
    'भूमध्य सागर से उत्पन्न पश्चिमी चक्रवाती विक्षोभ शीत ऋतु में उत्तर भारत के मैदानों में महावट वर्षा और हिमालय में हिमपात कराते हैं।', 'Western Cyclonic Disturbances originating over the Mediterranean bring winter Mahawat rain to the plains and snow to the Himalayas.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Water Divide Ambala', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'सिंधु और गंगा नदी तंत्रों के बीच जल विभाजक (Water Divide) पर कौन-सा प्रमुख नगर स्थित है?',
    'Which city is located on the water divide between the Indus and Ganga river systems?',
    $json$[{"key":"A","text_hi":"अंबाला (हरियाणा)","text_en":"Ambala (Haryana)"},{"key":"B","text_hi":"पटना (बिहार)","text_en":"Patna (Bihar)"},{"key":"C","text_hi":"प्रयागराज (उ.प्र.)","text_en":"Prayagraj (UP)"},{"key":"D","text_hi":"कोलकाता (प. बंगाल)","text_en":"Kolkata (West Bengal)"}]$json$::jsonb, 'A',
    'अंबाला से सुंदरवन तक गंगा का मैदान लगभग 1,800 किमी फैला है।', 'The plains stretch nearly 1,800 km from this Haryana city to the Sundarbans.',
    'हरियाणा का अंबाला नगर सिंधु और गंगा अपवाह तंत्रों के बीच प्राकृतिक जल विभाजक पर स्थित है।', 'Ambala (Haryana) sits right on the water divide separating the Indus and Ganga drainage basins.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Sambhar Salt Lake', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'राजस्थान में स्थित कौन-सी अंतःस्थलीय खारे पानी की झील नमक निर्माण के लिए प्रसिद्ध है?',
    'Which inland saltwater lake in Rajasthan is famous for commercial salt production?',
    $json$[{"key":"A","text_hi":"डल झील","text_en":"Dal Lake"},{"key":"B","text_hi":"सांभर झील","text_en":"Sambhar Lake"},{"key":"C","text_hi":"लोकटक झील","text_en":"Loktak Lake"},{"key":"D","text_hi":"काँवर झील","text_en":"Kawar Lake"}]$json$::jsonb, 'B',
    'यह राजस्थान के अर्ध-शुष्क भाग में स्थित देश की प्रमुख लवणीय झील है।', 'Located in semi-arid Rajasthan, its saline water is evaporated to produce salt.',
    'राजस्थान की सांभर झील एक मौसमी अंतःस्थलीय खारे पानी की झील है जिसका जल नमक उत्पादन में प्रयुक्त होता है।', 'Sambhar Lake in Rajasthan is an inland saltwater lake widely used for salt production.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Kaal Baisakhi', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'पश्चिम बंगाल और पूर्वी भारत में वैशाख के महीने में तेज हवाओं व मूसलाधार वर्षा के साथ आने वाले स्थानीय तूफान को क्या कहा जाता है?',
    'What are the violent pre-monsoon thunderstorms with heavy downpours in West Bengal during Baisakh called?',
    $json$[{"key":"A","text_hi":"आम्र वर्षा","text_en":"Mango Showers"},{"key":"B","text_hi":"क्वार की उमस","text_en":"October Heat"},{"key":"C","text_hi":"काल बैसाखी","text_en":"Kaal Baisakhi"},{"key":"D","text_hi":"महावट","text_en":"Mahawat"}]$json$::jsonb, 'C',
    'इसका नाम वैशाख (अप्रैल-मई) महीने के विनाशकारी तूफान के कारण पड़ा।', 'Named literally as "calamity of the month of Baisakh".',
    'पश्चिम बंगाल में ग्रीष्म ऋतु में आने वाले तेज गरज-चमक और ओलावृष्टि वाले स्थानीय तूफानों को "काल बैसाखी" कहा जाता है।', 'Violent pre-monsoon thunderstorms with hail and heavy rain in West Bengal are called Kaal Baisakhi.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Monsoon Arabic Origin', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    '"मानसून (Monsoon)" शब्द की उत्पत्ति किस भाषा के "मौसिम (Mausim)" शब्द से हुई है?',
    'From which language is the word "Monsoon" (derived from "Mausim") originated?',
    $json$[{"key":"A","text_hi":"ग्रीक","text_en":"Greek"},{"key":"B","text_hi":"लैटिन","text_en":"Latin"},{"key":"C","text_hi":"फ्रेंच","text_en":"French"},{"key":"D","text_hi":"अरबी","text_en":"Arabic"}]$json$::jsonb, 'D',
    'भारत आने वाले प्राचीन नाविकों ने हवाओं की दिशा के मौसमी बदलाव को यह नाम दिया था।', 'Ancient sea traders sailing to India named the seasonal wind reversal.',
    '"मानसून" शब्द की व्युत्पत्ति अरबी शब्द "मौसिम" से हुई है जिसका शाब्दिक अर्थ मौसम या पवनों का मौसमी उलटफेर है।', 'Monsoon derives from the Arabic word "Mausim", meaning season or seasonal reversal of wind direction.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Weather vs Climate 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    'मौसम (Weather) और जलवायु (Climate) में दो मुख्य अंतर स्पष्ट करें।',
    'Distinguish between Weather and Climate with two clear points.',
    NULL, NULL,
    'समय अवधि (क्षणिक बनाम 30+ वर्ष) और क्षेत्र विस्तार के आधार पर अंतर लिखें।', 'Contrast short-term vs 30+ year timeframe and small vs broad region.',
    NULL, NULL,
    '1. **समय अवधि:** **मौसम** किसी स्थान की एक विशेष समय (दिन या घंटे) की अल्पकालिक वायुमंडलीय अवस्था है जो दिन में कई बार बदल सकती है; जबकि **जलवायु** किसी विशाल क्षेत्र में **30 वर्षों से अधिक** समय की मौसम अवस्थाओं का दीर्घकालिक औसत है।
2. **क्षेत्र एवं स्थायित्व:** मौसम छोटे क्षेत्र (एक शहर/गाँव) में शीघ्र बदलता है, जबकि जलवायु बड़े भूभाग (जैसे भारत की मानसूनी जलवायु) में लंबे समय तक स्थिर रहती है।', '1. **Timeframe:** **Weather** is the short-term state of the atmosphere at a place at any point in time and can change within hours; **Climate** is the sum total of weather variations over a large area for **more than 30 years**.
2. **Scale & Stability:** Weather varies rapidly across small locales, whereas climate represents a stable regional pattern such as India’s Monsoon climate.',
    $json$[{"cue_hi":"मौसम = अल्पकालिक, रोज़ बदलने वाली वायुमंडलीय स्थिति","cue_en":"Weather = short-term, day-to-day atmospheric state"},{"cue_hi":"जलवायु = 30+ वर्षों का दीर्घकालिक औसत व स्थिर स्वरूप","cue_en":"Climate = 30+ year long-term average"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"अल्पकालिक (मौसम) बनाम 30+ वर्ष औसत (जलवायु) का सटीक अंतर","criterion_en":"Accurate timeframe contrast (short-term vs 30+ years)"},{"step_no":2,"marks":1,"criterion_hi":"क्षेत्रीय विस्तार व परिवर्तनशीलता का स्पष्ट उल्लेख","criterion_en":"Clear contrast of spatial scale and stability"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0005-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch5', 'Indian Monsoon & Rivers 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'भारत की चार प्रमुख ऋतुओं का सविस्तार वर्णन करें तथा बताएँ कि मानसून को "एकता का परिचायक" क्यों कहा जाता है।',
    'Describe the four main seasons of India in detail and explain why the Monsoon is considered a "unifying bond".',
    NULL, NULL,
    'शीत, ग्रीष्म, वर्षा और लौटते मानसून की अवधि व विशेषताएँ (महावट, लू, काल बैसाखी, मासिनराम, क्वार की उमस) तथा अंत में एकता का सूत्र लिखें।', 'Cover Winter, Summer, Advancing Monsoon, Retreating Monsoon with local terms plus the unifying bond conclusion.',
    NULL, NULL,
    '**1. शीत ऋतु (मध्य नवंबर – फरवरी):** उत्तर-पूर्वी व्यापारिक पवनें चलती हैं, दिन सुहावने व रातें ठंडी होती हैं। भूमध्य सागर से आने वाले **पश्चिमी चक्रवाती विक्षोभ** उत्तर भारत में **महावट** वर्षा करते हैं जो रबी (गेहूँ) फसल के लिए अत्यंत लाभदायक है।

**2. ग्रीष्म ऋतु (मार्च – मई):** सूर्य के उत्तरायण से उत्तर भारत में निम्न दाब बनता है और बिहार-उ.प्र. में गर्म शुष्क **लू** चलती है। बंगाल में **काल बैसाखी** तथा केरल-कर्नाटक में **आम्र वर्षा** होती है।

**3. वर्षा ऋतु — मानसून का आगमन (जून – सितंबर):** दक्षिण-पश्चिम मानसून की **अरब सागर** व **बंगाल की खाड़ी** शाखाएँ देश के 75% से अधिक भाग में वर्षा करती हैं। मेघालय का **मासिनराम** विश्व में सर्वाधिक वर्षा पाता है, जबकि बिहार में **किशनगंज** सर्वाधिक वर्षा वाला जिला है।

**4. लौटते मानसून की ऋतु (अक्टूबर – नवंबर):** मानसून पीछे हटने पर दिन की गर्मी व नमी से **क्वार की उमस (October Heat)** होती है और बंगाल की खाड़ी के चक्रवातों से तमिलनाडु के **कोरोमंडल तट** पर वर्षा होती है।

**मानसून — एकता का परिचायक:** हिमालय की रक्षा और मानसूनी ऋतु-चक्र पूरे भारत के किसानों, फसलों, नदियों (गंगा-गोदावरी) और लोक-त्योहारों को एक ही राष्ट्रीय लय में बाँधता है।', '**1. Cold Weather Season (Mid-Nov – Feb):** Northeast trade winds prevail with cool nights; **Western Cyclonic Disturbances** from the Mediterranean bring **Mahawat** rainfall vital for Rabi wheat.

**2. Hot Weather Season (March – May):** Rising heat builds a low-pressure trough over North India, driving scorching **Loo** winds across Bihar and UP, **Kaal Baisakhi** storms in Bengal, and **Mango Showers** in Kerala.

**3. Advancing Monsoon (June – Sept):** Moisture-laden **Arabian Sea** and **Bay of Bengal** branches deliver over 75% of India’s annual rain — making **Mawsynram** (Meghalaya) the world’s wettest spot and **Kishanganj** the wettest district in Bihar.

**4. Retreating Monsoon (Oct – Nov):** Clearing skies and wet soil create **October Heat**, while Bay of Bengal cyclones bring heavy rainfall to Tamil Nadu’s **Coromandel Coast**.

**Monsoon as a Unifying Bond:** From Kashmir to Kanyakumari, India’s agriculture, river systems, wildlife, and festivals revolve around the shared arrival and rhythm of the monsoon.',
    $json$[{"cue_hi":"शीत (नवं–फर): पश्चिमी विक्षोभ व महावट","cue_en":"Winter: Western Disturbances & Mahawat"},{"cue_hi":"ग्रीष्म (मार्च–मई): लू, काल बैसाखी, आम्र वर्षा","cue_en":"Summer: Loo, Kaal Baisakhi, Mango Showers"},{"cue_hi":"वर्षा (जून–सितं): अरब सागर + बंगाल खाड़ी शाखा, मासिनराम","cue_en":"Monsoon: Two branches & Mawsynram"},{"cue_hi":"लौटता मानसून: क्वार की उमस, तमिलनाडु वर्षा + राष्ट्रीय एकता","cue_en":"Retreating: October Heat, Tamil Nadu rain + Unity"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"शीत व ग्रीष्म ऋतु (महावट, लू, काल बैसाखी, आम्र वर्षा)","criterion_en":"Covers Winter & Summer with local weather phenomena"},{"step_no":2,"marks":1.25,"criterion_hi":"वर्षा ऋतु (दोनों मानसून शाखाएँ, मासिनराम व बिहार संदर्भ)","criterion_en":"Covers Advancing Monsoon, Mawsynram & Bihar"},{"step_no":3,"marks":1.25,"criterion_hi":"लौटते मानसून की ऋतु (क्वार की उमस व तमिलनाडु वर्षा)","criterion_en":"Explains Retreating Monsoon, October Heat & Tamil Nadu"},{"step_no":4,"marks":1.25,"criterion_hi":"मानसून को \"एकता का परिचायक\" सिद्ध करने वाले तर्क","criterion_en":"Explains why Monsoon acts as a unifying bond"}]$json$::jsonb,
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
-- CHAPTER 6: BSEB-9-SST-CH6 — Natural Vegetation, Wildlife & Population
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch6',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: प्राकृतिक वनस्पति, वन्य प्राणी एवं जनसंख्या (बिहार विशेष)",
  "title_en": "30-Second Mindmap: Natural Vegetation, Wildlife & Population (Bihar Focus)",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-6-root",
    "label_hi": "वनस्पति, वन्य जीव एवं जनसंख्या",
    "label_en": "Vegetation, Wildlife & Population",
    "subtitle_hi": "5 वन प्रकार, संरक्षण व 2011 जनगणना",
    "subtitle_en": "5 Forest Types, Conservation & 2011 Census"
  },
  "branches": [
    {
      "id": "sst9-6-b1",
      "label_hi": "1. भारत के 5 प्रमुख वन प्रकार",
      "label_en": "1. Five Major Forest Types of India",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-6-b1a",
          "label_hi": "उष्णकटिबंधीय सदाबहार (>200 सेमी: आबनूस, महोगनी, रोज़वुड, रबर, सिनकोना)",
          "label_en": "Tropical Evergreen (>200 cm: Ebony, Mahogany, Rosewood, Rubber, Cinchona)"
        },
        {
          "id": "sst9-6-b1b",
          "label_hi": "उष्णकटिबंधीय पर्णपाती / मानसूनी (70–200 सेमी — भारत व बिहार में सर्वाधिक: साल, सागौन, शीशम)",
          "label_en": "Tropical Deciduous / Monsoon (70–200 cm — largest in India & Bihar: Sal, Teak)"
        },
        {
          "id": "sst9-6-b1c",
          "label_hi": "कँटीले (<70 सेमी: बबूल, नागफनी), पर्वतीय (चीड़, देवदार) व मैंग्रोव (सुंदरी वृक्ष)",
          "label_en": "Thorn (<70 cm: Acacia, Cactus), Montane (Pine, Deodar) & Mangrove (Sundari)"
        }
      ]
    },
    {
      "id": "sst9-6-b2",
      "label_hi": "2. वन्य प्राणी व बिहार का संरक्षण गौरव",
      "label_en": "2. Wildlife & Bihar’s Conservation Pride",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-6-b2a",
          "label_hi": "वन्य जीव संरक्षण अधिनियम (1972), प्रोजेक्ट टाइगर (1973) व 18 जैवमंडल निचय (प्रथम: नीलगिरि)",
          "label_en": "Wildlife Protection Act (1972), Project Tiger (1973) & 18 Biosphere Reserves"
        },
        {
          "id": "sst9-6-b2b",
          "label_hi": "गिर वन (एशियाई शेर), काजीरंगा (एक सींग वाला गैंडा), सुंदरवन (बंगाल टाइगर)",
          "label_en": "Gir Forest (Asiatic Lion), Kaziranga (One-horned Rhino), Sundarbans (Tiger)"
        },
        {
          "id": "sst9-6-b2c",
          "label_hi": "बिहार: वाल्मीकि टाइगर रिज़र्व (प. चम्पारण) व विक्रमशिला गंगा डॉल्फिन अभयारण्य (भागलपुर)",
          "label_en": "Bihar: Valmiki Tiger Reserve (W. Champaran) & Vikramshila Dolphin Sanctuary (Bhagalpur)"
        }
      ]
    },
    {
      "id": "sst9-6-b3",
      "label_hi": "3. जनगणना (2011), आकार एवं घनत्व",
      "label_en": "3. Census (2011), Size & Density",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-6-b3a",
          "label_hi": "हर 10 वर्ष पर जनगणना (प्रथम 1872, संपूर्ण 1881); 2011 में भारत 121.08 करोड़ (विश्व का 17.5%)",
          "label_en": "Decennial Census (1872 first, 1881 complete); 2011 India 121.08 cr (17.5% world)"
        },
        {
          "id": "sst9-6-b3b",
          "label_hi": "भारत का जनसंख्या घनत्व: 382 व्यक्ति/वर्ग किमी; अरुणाचल न्यूनतम (17/वर्ग किमी)",
          "label_en": "India density: 382/sq km; Arunachal Pradesh lowest (17/sq km)"
        },
        {
          "id": "sst9-6-b3c",
          "label_hi": "बिहार: भारत के राज्यों में सर्वाधिक घनत्व (1,106/वर्ग किमी) व जनसंख्या ~10.41 करोड़ (तीसरा)",
          "label_en": "Bihar: Highest density among Indian states (1,106/sq km); ~10.41 cr (3rd largest)"
        }
      ]
    },
    {
      "id": "sst9-6-b4",
      "label_hi": "4. वृद्धि, साक्षरता, लिंगानुपात व NPP 2000",
      "label_en": "4. Growth, Literacy, Sex Ratio & NPP 2000",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-6-b4a",
          "label_hi": "जनसंख्या परिवर्तन के 3 घटक: जन्म दर, मृत्यु दर व प्रवास (आंतरिक/अंतर्राष्ट्रीय)",
          "label_en": "3 Growth processes: Birth Rate, Death Rate & Migration"
        },
        {
          "id": "sst9-6-b4b",
          "label_hi": "2011 साक्षरता: भारत 74.04% (केरल सर्वोच्च), बिहार 61.8%; लिंगानुपात: भारत 943, बिहार 918",
          "label_en": "2011 Literacy: India 74.04% (Bihar 61.8%); Sex Ratio: India 943 (Bihar 918)"
        },
        {
          "id": "sst9-6-b4c",
          "label_hi": "किशोर जनसंख्या (10–19 वर्ष = 20%) व राष्ट्रीय जनसंख्या नीति (NPP 2000): 14 वर्ष तक मुफ्त शिक्षा",
          "label_en": "Adolescents (10–19 yrs = 20%) & National Population Policy (2000)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-6-sec1-forest-types",
    "order": 1,
    "heading_hi": "1. भारत की प्राकृतिक वनस्पति: 5 प्रमुख वन प्रकार एवं बिहार के वन",
    "heading_en": "1. India’s Natural Vegetation: 5 Major Forest Types & Bihar’s Forests",
    "analogy_hi": "ध्यान दीजिए — बिहार के गाँवों में आम, पीपल, महुआ, साल और शीशम के पेड़ मार्च-अप्रैल की सूखी गर्मी में अपने पत्ते गिरा देते हैं ताकि पानी बचा सकें! यही कारण है कि बिहार और भारत के सबसे बड़े हिस्से में **उष्णकटिबंधीय पर्णपाती (मानसूनी) वन** पाए जाते हैं, जबकि भारी बारिश वाले केरल-मेघालय में साल भर हरे रहने वाले **सदाबहार वन** मिलते हैं।",
    "analogy_en": "Notice how sal, mahua, shisham, and mango trees across Bihar shed their leaves in dry March–April to conserve moisture! That is why **Tropical Deciduous (Monsoon) Forests** cover the largest area of Bihar and India, while rain-drenched Kerala and Meghalaya host year-round **Tropical Evergreen Forests**.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के 5 प्रमुख प्राकृतिक वन प्रकार — वर्षा, क्षेत्र व मुख्य वृक्ष",
      "title_en": "Five Major Natural Vegetation Types of India — Rainfall, Regions & Trees",
      "headers_hi": [
        "वन प्रकार",
        "वार्षिक वर्षा / ऊँचाई",
        "प्रमुख क्षेत्र",
        "प्रमुख वृक्ष व वन्यजीव"
      ],
      "headers_en": [
        "Forest Type",
        "Rainfall / Altitude",
        "Key Regions",
        "Key Trees & Wildlife"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. उष्णकटिबंधीय सदाबहार",
            "200 सेमी से अधिक",
            "पश्चिमी घाट, लक्षद्वीप, अंडमान-निकोबार, असम-मेघालय",
            "आबनूस, महोगनी, रोज़वुड, रबर, सिनकोना; हाथी, बंदर, एक सींग वाला गैंडा"
          ],
          "cells_en": [
            "1. Tropical Evergreen",
            "Above 200 cm",
            "Western Ghats, Andaman-Nicobar, Assam, Meghalaya",
            "Ebony, Mahogany, Rosewood, Rubber, Cinchona; Elephant, Rhino"
          ]
        },
        {
          "cells_hi": [
            "2. उष्णकटिबंधीय पर्णपाती (मानसूनी)",
            "70 से 200 सेमी (भारत में सर्वाधिक विस्तृत)",
            "बिहार, झारखंड, उ.प्र., म.प्र., छत्तीसगढ़, ओडिशा",
            "आर्द्र: सागौन, साल, शीशम, बांस; शुष्क: पीपल, नीम, महुआ; बाघ, हिरण"
          ],
          "cells_en": [
            "2. Tropical Deciduous (Monsoon)",
            "70–200 cm (Most widespread in India)",
            "Bihar, Jharkhand, UP, MP, Chhattisgarh, Odisha",
            "Moist: Teak, Sal, Shisham, Bamboo; Dry: Peepal, Neem; Tiger, Deer"
          ]
        },
        {
          "cells_hi": [
            "3. कँटीले वन तथा झाड़ियाँ",
            "70 सेमी से कम",
            "राजस्थान, गुजरात, हरियाणा, म.प्र. के शुष्क भाग",
            "बबूल, खजूर, नागफनी (कैक्टस), यूफोरबिया; ऊँट, जंगली गधा"
          ],
          "cells_en": [
            "3. Tropical Thorn & Scrubs",
            "Below 70 cm",
            "Rajasthan, Gujarat, Haryana, semi-arid MP",
            "Acacia, Palms, Cactus, Euphorbias; Camel, Wild Ass"
          ]
        },
        {
          "cells_hi": [
            "4. पर्वतीय वन",
            "हिमालय 1,000–3,600+ मी ऊँचाई",
            "जम्मू-कश्मीर, हिमाचल, उत्तराखंड, सिक्किम, अरुणाचल",
            "ओक, चेस्टनट, चीड़ (पाइन), देवदार, सिल्वर फर, टुंड्रा लाइकेन; हिम तेंदुआ"
          ],
          "cells_en": [
            "4. Montane Forests",
            "Himalayas 1,000–3,600+ m",
            "J&K, Himachal, Uttarakhand, Sikkim, Arunachal",
            "Oak, Chestnut, Pine, Deodar, Silver Fir, Tundra moss; Snow Leopard"
          ]
        },
        {
          "cells_hi": [
            "5. मैंग्रोव (ज्वारीय) वन",
            "तटीय ज्वार-भाटा डेल्टा",
            "सुंदरवन (गंगा-ब्रह्मपुत्र), महानदी, गोदावरी, कृष्णा डेल्टा",
            "सुंदरी वृक्ष (कठोर लकड़ी), नारियल, ताड़, केवड़ा; रॉयल बंगाल टाइगर"
          ],
          "cells_en": [
            "5. Mangrove (Tidal) Forests",
            "Tidal coastal deltas",
            "Sundarbans (Ganga-Brahmaputra), Mahanadi, Godavari deltas",
            "Sundari trees (durable timber), Palm, Keora; Royal Bengal Tiger"
          ]
        }
      ]
    },
    "concept_md_hi": "### प्राकृतिक वनस्पति (अक्षत वनस्पति) और जैव-विविधता\n- **अक्षत वनस्पति (Virgin Vegetation):** वह वनस्पति जो मनुष्य की सहायता के बिना अपने आप उगती है। जो मूल रूप से भारतीय हैं वे **देशज (Endemic)** और जो बाहर से आईं वे **विदेशज (Exotic)** कहलाती हैं।\n- **जैव-विविधता के 12 प्रमुख देशों में भारत:** यहाँ लगभग 47,000 पादप प्रजातियाँ (विश्व में 10वाँ, एशिया में 4वाँ स्थान) और 90,000 प्राणी प्रजातियाँ पाई जाती हैं।\n- **वनस्पति को प्रभावित करने वाले कारक:** (1) भूभाग, (2) मृदा, (3) तापमान, (4) सूर्य का प्रकाश (दीप्तिकाल), (5) वर्षण।\n- **बिहार के वन:** बिहार में मुख्यतः **उष्णकटिबंधीय आर्द्र पर्णपाती** (पश्चिम चम्पारण की सोमेश्वर तराई — साल, खैर, शीशम) और **शुष्क पर्णपाती** (कैमूर, रोहतास, नवादा, जमुई, बांका — महुआ, पलाश, अमलतास) वन मिलते हैं। भारत के प्रमुख **औषधीय पादप**: **सर्पगंधा** (रक्तचाप — केवल भारत में), जामुन (मधुमेह), अर्जुन, बबूल, नीम, तुलसी और कचनार।",
    "concept_md_en": "### Natural (Virgin) Vegetation & Biodiversity\n- **Virgin Vegetation:** Plant community grown naturally without human aid. Purely Indian plants are **Endemic**, while those introduced from outside are **Exotic**.\n- **Mega-Biodiversity Nation:** India ranks among the world’s 12 mega-biodiverse countries with ~47,000 plant species (10th globally, 4th in Asia) and ~90,000 animal species.\n- **Factors Affecting Vegetation:** Relief (land and soil) and Climate (temperature, photoperiod/sunlight, precipitation).\n- **Bihar’s Forests:** Predominantly **Tropical Deciduous** — Moist Deciduous in West Champaran’s Someshwar-Valmiki foothills (Sal, Shisham) and Dry Deciduous in Kaimur, Rohtas, Jamui, and Nawada (Mahua, Palash). Famous Indian **medicinal plants**: **Sarpagandha** (blood pressure — found only in India), Jamun (diabetes), Arjun, Neem, Tulsi, and Kachnar.",
    "exam_tip_hi": "3 गारंटीड OMR प्रश्न: **भारत में सबसे बड़े क्षेत्र में फैला वन = उष्णकटिबंधीय पर्णपाती (मानसूनी) वन**, **सुंदरवन का प्रमुख वृक्ष = सुंदरी**, **रक्तचाप की भारतीय औषधि = सर्पगंधा**।",
    "exam_tip_en": "3 guaranteed OMR facts: **Largest forest type in India = Tropical Deciduous**, **Sundarbans key tree = Sundari**, **Blood-pressure plant native to India = Sarpagandha**.",
    "glossary_terms": [
      {
        "term_hi": "अक्षत वनस्पति (Virgin Vegetation)",
        "term_en": "Virgin Vegetation",
        "pronunciation_hi": "अ-क्षत व-नस-प-ति",
        "definition_hi": "वह प्राकृतिक वनस्पति जो मानवीय हस्तक्षेप के बिना अपने आप उत्पन्न होकर लंबे समय तक प्राकृतिक अवस्था में रहती है।",
        "definition_en": "Natural plant community growing without human aid and left undisturbed over a long period."
      },
      {
        "term_hi": "जीवोम (Biome)",
        "term_en": "Biome",
        "pronunciation_hi": "जी-वोम",
        "definition_hi": "समान जलवायु और पादप समुदाय वाला विशाल स्थलीय पारिस्थितिकी तंत्र (जैसे मरुस्थलीय जीवोम या वर्षावन जीवोम)।",
        "definition_en": "A very large terrestrial ecosystem sharing distinctive types of vegetation and animal life."
      }
    ],
    "quick_check": {
      "q_hi": "भारत के किस प्रकार के वनों को \"मानसूनी वन\" भी कहा जाता है और ये देश के सबसे बड़े क्षेत्र में फैले हैं?",
      "q_en": "Which forest type in India is also called \"Monsoon Forests\" and covers the largest area?",
      "answer_hi": "उष्णकटिबंधीय पर्णपाती वन (70 से 200 सेमी वर्षा वाले क्षेत्र, बिहार सहित)।",
      "answer_en": "Tropical Deciduous Forests (70–200 cm rainfall zone, including Bihar)."
    }
  },
  {
    "id": "sst9-6-sec2-wildlife-bihar",
    "order": 2,
    "heading_hi": "2. वन्य प्राणी संरक्षण, जैवमंडल निचय एवं बिहार का वाल्मीकि टाइगर रिज़र्व",
    "heading_en": "2. Wildlife Conservation, Biosphere Reserves & Bihar’s Valmiki Tiger Reserve",
    "analogy_hi": "बिहार को गर्व है कि भारत का **राष्ट्रीय जलीय जीव — गंगा डॉल्फिन (सोंस)** — हमारी गंगा नदी में तैरता है और भागलपुर में भारत का एकमात्र **विक्रमशिला गंगा डॉल्फिन अभयारण्य** है! साथ ही पश्चिम चम्पारण में स्थित **वाल्मीकि टाइगर रिज़र्व** बिहार का इकलौता राष्ट्रीय उद्यान व बाघ अभयारण्य है।",
    "analogy_en": "Bihar takes immense pride in sheltering India’s **National Aquatic Animal — the Gangetic Dolphin** — at India’s only **Vikramshila Gangetic Dolphin Sanctuary (Bhagalpur)**, alongside **Valmiki Tiger Reserve (West Champaran)**, Bihar’s premier National Park and Tiger Reserve!",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "भारत एवं बिहार के प्रमुख वन्यजीव संरक्षण केंद्र",
      "title_en": "Key Wildlife Conservation Sanctuaries of India & Bihar",
      "caption_hi": "वन्य जीव संरक्षण अधिनियम (1972) और प्रोजेक्ट टाइगर (1973) से लुप्तप्राय जीवों को नया जीवन मिला।",
      "caption_en": "Wildlife Protection Act (1972) and Project Tiger (1973) safeguarded endangered species.",
      "viewBox": "0 0 640 245",
      "elements": [
        {
          "kind": "rect",
          "x": 185,
          "y": 12,
          "width": 270,
          "height": 46,
          "rx": 10,
          "fill": "#065F46",
          "stroke": "#047857",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 320,
          "y": 33,
          "text_hi": "वन्य जीव संरक्षण अधिनियम (1972)",
          "text_en": "Wildlife Protection Act (1972)",
          "fill": "#FFFFFF",
          "fontSize": 13,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 320,
          "y": 50,
          "text_hi": "18 जैवमंडल निचय · प्रोजेक्ट टाइगर (1973)",
          "text_en": "18 Biosphere Reserves · Project Tiger (1973)",
          "fill": "#A7F3D0",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "arrow",
          "x1": 230,
          "y1": 58,
          "x2": 88,
          "y2": 105,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 290,
          "y1": 58,
          "x2": 242,
          "y2": 105,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 350,
          "y1": 58,
          "x2": 398,
          "y2": 105,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "arrow",
          "x1": 410,
          "y1": 58,
          "x2": 552,
          "y2": 105,
          "stroke": "#475569",
          "strokeWidth": 2
        },
        {
          "kind": "rect",
          "x": 18,
          "y": 108,
          "width": 140,
          "height": 120,
          "rx": 8,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 88,
          "y": 133,
          "text_hi": "वाल्मीकि रिज़र्व",
          "text_en": "Valmiki Reserve",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 88,
          "y": 158,
          "text_hi": "प. चम्पारण (बिहार)",
          "text_en": "W. Champaran (Bihar)",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 88,
          "y": 182,
          "text_hi": "बंगाल बाघ व तेंदुआ",
          "text_en": "Bengal Tiger & Leopard",
          "fill": "#B45309",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 88,
          "y": 208,
          "text_hi": "गंडक नदी किनारा",
          "text_en": "Along Gandak River",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 172,
          "y": 108,
          "width": 140,
          "height": 120,
          "rx": 8,
          "fill": "#DBEAFE",
          "stroke": "#1E3A8A",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 242,
          "y": 133,
          "text_hi": "विक्रमशिला (बिहार)",
          "text_en": "Vikramshila (Bihar)",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 242,
          "y": 158,
          "text_hi": "भागलपुर (गंगा नदी)",
          "text_en": "Bhagalpur (Ganga)",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 242,
          "y": 182,
          "text_hi": "गंगा डॉल्फिन (सोंस)",
          "text_en": "Gangetic Dolphin",
          "fill": "#1E3A8A",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 242,
          "y": 208,
          "text_hi": "राष्ट्रीय जलीय जीव",
          "text_en": "National Aquatic Animal",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 328,
          "y": 108,
          "width": 140,
          "height": 120,
          "rx": 8,
          "fill": "#FEE2E2",
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 398,
          "y": 133,
          "text_hi": "गिर राष्ट्रीय उद्यान",
          "text_en": "Gir National Park",
          "fill": "#991B1B",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 158,
          "text_hi": "गुजरात राज्य",
          "text_en": "Gujarat State",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 398,
          "y": 182,
          "text_hi": "एशियाई सिंह (शेर)",
          "text_en": "Asiatic Lion",
          "fill": "#DC2626",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 398,
          "y": 208,
          "text_hi": "विश्व का अंतिम वास",
          "text_en": "Last wild habitat",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 482,
          "y": 108,
          "width": 140,
          "height": 120,
          "rx": 8,
          "fill": "#D1FAE5",
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 552,
          "y": 133,
          "text_hi": "काजीरंगा व नीलगिरि",
          "text_en": "Kaziranga & Nilgiri",
          "fill": "#065F46",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 158,
          "text_hi": "असम / दक्षिण भारत",
          "text_en": "Assam / South India",
          "fill": "#1F2937",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 552,
          "y": 182,
          "text_hi": "एक सींग वाला गैंडा",
          "text_en": "One-horned Rhino",
          "fill": "#059669",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 552,
          "y": 208,
          "text_hi": "प्रथम निचय: नीलगिरि",
          "text_en": "1st Biosphere: Nilgiri",
          "fill": "#475569",
          "fontSize": 10,
          "anchor": "middle"
        }
      ]
    },
    "concept_md_hi": "### भारत की अनोखी वन्य प्राणी संपदा\n- भारत विश्व का **एकमात्र देश** है जहाँ **शेर (गुजरात का गिर जंगल)** और **बाघ (सुंदरवन, म.प्र., वाल्मीकि बिहार)** दोनों प्राकृतिक रूप से पाए जाते हैं।\n- **असम व प. बंगाल:** एक सींग वाला गैंडा (**काजीरंगा**); **थार व कच्छ का रण:** ऊँट व जंगली गधा; **लद्दाख:** याक, तिब्बती बारहसिंगा व हिम तेंदुआ; **गंगा-ब्रह्मपुत्र:** मीठे पानी की गंगा डॉल्फिन व घड़ियाल।\n\n### वन्य जीव संरक्षण हेतु सरकारी कदम\n1. **भारतीय वन्य जीव (संरक्षण) अधिनियम, 1972:** शिकार व अवैध व्यापार पर कठोर दंड।\n2. **प्रोजेक्ट टाइगर (1973):** बाघों के संरक्षण का देशव्यापी अभियान (बिहार का **वाल्मीकि टाइगर रिज़र्व** इसी में शामिल; इसके अलावा बिहार में **कैमूर**, **भीमबांध-मुंगेर**, **गौतम बुद्ध-गया**, **राजगीर/पंत** और **विक्रमशिला डॉल्फिन** अभयारण्य हैं)।\n3. **18 जैवमंडल निचय (Biosphere Reserves):** भारत का पहला जैवमंडल निचय **नीलगिरि (1986)** था; सुंदरवन, नंदा देवी, मन्नार की खाड़ी, सिमलीपाल, पंचमढ़ी, कंचनजंघा आदि विश्व नेटवर्क में शामिल हैं।",
    "concept_md_en": "### India’s Rich Wildlife Heritage\n- India is the **only country in the world** with wild populations of both **lions (Gir Forest, Gujarat)** and **tigers (Sundarbans, MP, Valmiki in Bihar)**.\n- **Assam & West Bengal:** One-horned rhinoceros (**Kaziranga**); **Thar & Rann of Kachchh:** camels & wild ass; **Ladakh:** yak, snow leopard; **Ganga:** Gangetic dolphin & gharial.\n\n### Major Conservation Measures\n1. **Wildlife Protection Act (1972):** Strict legal ban on poaching and wildlife trade.\n2. **Project Tiger (1973):** Nationwide tiger recovery programme — Bihar’s **Valmiki Tiger Reserve** (West Champaran) alongside **Kaimur**, **Bhimbandh (Munger)**, **Pant (Rajgir)**, and **Vikramshila Gangetic Dolphin Sanctuary (Bhagalpur)**.\n3. **18 Biosphere Reserves:** **Nilgiri (1986)** was India’s first; Sundarbans, Nanda Devi, Gulf of Mannar, Simlipal, and Pachmarhi are recognised in the world network.",
    "exam_tip_hi": "पक्के OMR प्रश्न: **वन्य जीव संरक्षण अधिनियम = 1972**, **प्रोजेक्ट टाइगर = 1973**, **भारत में कुल जैवमंडल निचय = 18**, **बिहार का एकमात्र राष्ट्रीय उद्यान = वाल्मीकि राष्ट्रीय उद्यान (पश्चिम चम्पारण)**।",
    "exam_tip_en": "Guaranteed OMR keys: **Wildlife Act = 1972**, **Project Tiger = 1973**, **Biosphere Reserves = 18**, **Bihar’s National Park = Valmiki (West Champaran)**.",
    "glossary_terms": [
      {
        "term_hi": "जैवमंडल निचय (Biosphere Reserve)",
        "term_en": "Biosphere Reserve",
        "pronunciation_hi": "जैव-मं-डल नि-चय",
        "definition_hi": "सरकार द्वारा संरक्षित विशाल पारिस्थितिकी क्षेत्र जहाँ वनस्पति, वन्यजीवों और स्थानीय जनजातीय जीवन का संतुलित संरक्षण किया जाता है (भारत में कुल 18)।",
        "definition_en": "Large protected ecological zone conserving flora, fauna, and traditional human-nature harmony (18 across India)."
      }
    ],
    "quick_check": {
      "q_hi": "बिहार में स्थित एकमात्र राष्ट्रीय उद्यान एवं टाइगर रिज़र्व कौन-सा है और यह किस जिले में है?",
      "q_en": "Which is Bihar’s only National Park and Tiger Reserve, and in which district is it located?",
      "answer_hi": "वाल्मीकि राष्ट्रीय उद्यान एवं टाइगर रिज़र्व (पश्चिम चम्पारण जिला)।",
      "answer_en": "Valmiki National Park and Tiger Reserve (West Champaran district)."
    }
  },
  {
    "id": "sst9-6-sec3-population-density",
    "order": 3,
    "heading_hi": "3. जनसंख्या का आकार, वितरण एवं बिहार का सर्वाधिक जनसंख्या घनत्व (2011 जनगणना)",
    "heading_en": "3. Population Size, Distribution & Bihar’s Highest Density (2011 Census)",
    "analogy_hi": "कल्पना कीजिए 1 वर्ग किमी के दो समान खेत — अरुणाचल प्रदेश के पहाड़ी इलाके में उतनी जगह में मात्र **17 लोग** रहते हैं, भारत के औसत में **382 लोग**, जबकि बिहार के उपजाऊ समतल मैदान में उसी 1 वर्ग किमी में **1,106 लोग** निवास करते हैं! इसीलिए 2011 की जनगणना में **बिहार सभी भारतीय राज्यों में सर्वाधिक जनसंख्या घनत्व** वाला राज्य है!",
    "analogy_en": "Picture two identical 1 sq km plots — in mountainous Arunachal Pradesh just **17 people** live there, the Indian average is **382 people**, while in Bihar’s fertile alluvial plain **1,106 people** live in that same square kilometre! That makes **Bihar the most densely populated state in India** per the 2011 Census!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत की 2011 जनगणना — राष्ट्रीय आंकड़े बनाम बिहार राज्य (सुपर-हिट परीक्षा सारणी)",
      "title_en": "Census of India 2011 — National Figures vs Bihar State (High-Yield Exam Table)",
      "headers_hi": [
        "जनसांख्यिकीय सूचक",
        "भारत (2011 जनगणना)",
        "बिहार (2011 जनगणना)"
      ],
      "headers_en": [
        "Demographic Indicator",
        "India (2011 Census)",
        "Bihar (2011 Census)"
      ],
      "rows": [
        {
          "cells_hi": [
            "कुल जनसंख्या",
            "121.08 करोड़ (विश्व का 17.5%)",
            "10.41 करोड़ (भारत में तीसरा स्थान — उ.प्र., महाराष्ट्र के बाद)"
          ],
          "cells_en": [
            "Total Population",
            "121.08 crore (17.5% of world)",
            "10.41 crore (3rd largest state after UP & Maharashtra)"
          ]
        },
        {
          "cells_hi": [
            "जनसंख्या घनत्व (प्रति वर्ग किमी)",
            "382 व्यक्ति / वर्ग किमी (अरुणाचल न्यूनतम: 17)",
            "1,106 व्यक्ति / वर्ग किमी (सभी राज्यों में प्रथम)"
          ],
          "cells_en": [
            "Population Density (per sq km)",
            "382 persons/sq km (Arunachal lowest: 17)",
            "1,106 persons/sq km (Highest among all Indian states)"
          ]
        },
        {
          "cells_hi": [
            "साक्षरता दर (7+ वर्ष)",
            "74.04% (केरल 94% सर्वोच्च)",
            "61.80% (पुरुष 71.2%, महिला 51.5%; रोहतास सर्वोच्च)"
          ],
          "cells_en": [
            "Literacy Rate (7+ yrs)",
            "74.04% (Kerala highest at 94%)",
            "61.80% (Male 71.2%, Female 51.5%; Rohtas highest)"
          ]
        },
        {
          "cells_hi": [
            "लिंगानुपात (प्रति 1,000 पुरुष महिलाएँ)",
            "943 महिलाएँ (केरल 1,084 सर्वोच्च)",
            "918 महिलाएँ (गोपालगंज 1,021 बिहार में सर्वोच्च)"
          ],
          "cells_en": [
            "Sex Ratio (females per 1,000 males)",
            "943 females (Kerala 1,084 highest)",
            "918 females (Gopalganj 1,021 highest in Bihar)"
          ]
        }
      ]
    },
    "concept_md_hi": "### जनगणना (Census) एवं असमान जनसंख्या वितरण\n- **जनगणना:** प्रत्येक **10 वर्ष** के अंतराल पर आधिकारिक गणना। भारत में पहली जनगणना **1872** में तथा पहली संपूर्ण समकालिक जनगणना **1881** में हुई। 2011 की जनगणना भारत की 15वीं (स्वतंत्रता के बाद 7वीं) जनगणना थी।\n- **आकार व स्थान:** विश्व के मात्र **2.4%** भूभाग पर भारत में विश्व की **17.5%** जनसंख्या निवास करती है। भारत के केवल 5 राज्यों — **उत्तर प्रदेश (सर्वाधिक ~19.98 करोड़), महाराष्ट्र, बिहार, पश्चिम बंगाल और आंध्र प्रदेश** — में देश की लगभग आधी आबादी रहती है, जबकि **सिक्किम** की जनसंख्या राज्यों में सबसे कम (~6.1 लाख) है।\n- **बिहार में उच्च जनसंख्या घनत्व (1,106/वर्ग किमी) के 3 कारण:** (1) अत्यंत उपजाऊ जलोढ़ (खादर-भांगर) मिट्टी, (2) समतल मैदानी धरातल व परिवहन सुविधा, (3) गंगा-गंडक-कोसी से भरपूर जल व अनुकूल मानसूनी वर्षा। वहीं पहाड़ी व दुर्गम **अरुणाचल प्रदेश** का घनत्व मात्र **17 व्यक्ति/वर्ग किमी** है।",
    "concept_md_en": "### Census & Uneven Population Distribution\n- **Census:** Official count conducted every **10 years** — first held in **1872**, first complete census in **1881**.\n- **Share & Concentration:** India holds **17.5%** of world population on just **2.4%** of global land. Five states — **Uttar Pradesh (most populous), Maharashtra, Bihar, West Bengal, and Andhra Pradesh** — hold nearly half of India’s people, while **Sikkim** is the least populous state.\n- **Why Bihar Has India’s Highest State Density (1,106/sq km):** (1) Ultra-fertile alluvial soil, (2) flat accessible plains, and (3) abundant water from Ganga-Gandak-Kosi plus monsoon rain — in sharp contrast to rugged **Arunachal Pradesh (17/sq km)**.",
    "exam_tip_hi": "सुपर-हिट 2011 जनगणना आंकड़े: **प्रथम संपूर्ण जनगणना = 1881**, **भारत घनत्व = 382**, **बिहार घनत्व = 1,106 (देश में प्रथम)**, **न्यूनतम घनत्व = अरुणाचल प्रदेश (17)**, **सर्वाधिक जनसंख्या वाला राज्य = उत्तर प्रदेश**।",
    "exam_tip_en": "Top 2011 Census anchors: **First complete census = 1881**, **India density = 382**, **Bihar density = 1,106 (1st among states)**, **Lowest density = Arunachal (17)**, **Most populous state = UP**.",
    "glossary_terms": [
      {
        "term_hi": "जनसंख्या घनत्व",
        "term_en": "Population Density",
        "pronunciation_hi": "ज-न-सं-ख्या घ-न-त्व",
        "definition_hi": "प्रति इकाई क्षेत्रफल (प्रति वर्ग किलोमीटर) में निवास करने वाले व्यक्तियों की कुल संख्या (2011 में भारत 382, बिहार 1,106)।",
        "definition_en": "Number of persons living per unit area (per square kilometre) — 382 in India and 1,106 in Bihar (2011)."
      },
      {
        "term_hi": "लिंगानुपात (Sex Ratio)",
        "term_en": "Sex Ratio",
        "pronunciation_hi": "लिं-गा-नु-पात",
        "definition_hi": "प्रति 1,000 पुरुषों पर महिलाओं की संख्या (2011 में भारत 943, बिहार 918, केरल 1,084)।",
        "definition_en": "Number of females per 1,000 males in the population (India 943, Bihar 918, Kerala 1,084 in 2011)."
      }
    ],
    "quick_check": {
      "q_hi": "2011 की जनगणना के अनुसार भारत में सर्वाधिक और न्यूनतम जनसंख्या घनत्व वाले राज्य कौन-से हैं?",
      "q_en": "According to the 2011 Census, which states have the highest and lowest population density in India?",
      "answer_hi": "सर्वाधिक घनत्व: बिहार (1,106 व्यक्ति/वर्ग किमी); न्यूनतम घनत्व: अरुणाचल प्रदेश (17 व्यक्ति/वर्ग किमी)।",
      "answer_en": "Highest: Bihar (1,106/sq km); Lowest: Arunachal Pradesh (17/sq km)."
    }
  },
  {
    "id": "sst9-6-sec4-growth-npp",
    "order": 4,
    "heading_hi": "4. जनसंख्या वृद्धि के घटक, आयु-संरचना, व्यावसायिक संरचना एवं राष्ट्रीय जनसंख्या नीति (2000)",
    "heading_en": "4. Processes of Population Change, Age/Occupational Structure & NPP 2000",
    "analogy_hi": "एक पानी की टंकी को सोचिए — ऊपर से नल (जन्म दर) पानी भर रहा है, नीचे का निकास (मृत्यु दर) पानी निकाल रहा है और बगल का पाइप (प्रवास) पानी एक जगह से दूसरी जगह ले जा रहा है! 1981 के बाद से भारत में जन्म दर घटने लगी है, इसलिए हमारी जनसंख्या वृद्धि दर धीरे-धीरे कम हो रही है।",
    "analogy_en": "Think of population like a water tank — the inlet tap (**Birth Rate**) adds people, the outlet (**Death Rate**) reduces them, and side pipes (**Migration**) move people between villages and cities! Since 1981, falling birth rates have steadily slowed India’s growth rate.",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "जनसंख्या परिवर्तन के 3 घटक एवं राष्ट्रीय जनसंख्या नीति (NPP 2000) के लक्ष्य",
      "title_en": "Three Processes of Population Change & Goals of NPP 2000",
      "direction": "LR",
      "steps": [
        {
          "id": "p1",
          "label_hi": "1. जन्म दर (Birth Rate)",
          "label_en": "1. Birth Rate",
          "detail_hi": "प्रति 1,000 व्यक्तियों पर 1 वर्ष में जीवित जन्मे शिशुओं की संख्या",
          "detail_en": "Live births per 1,000 persons in a year",
          "accent": "emerald"
        },
        {
          "id": "p2",
          "label_hi": "2. मृत्यु दर (Death Rate)",
          "label_en": "2. Death Rate",
          "detail_hi": "प्रति 1,000 व्यक्तियों पर 1 वर्ष में मृतकों की संख्या (स्वास्थ्य से घटी)",
          "detail_en": "Deaths per 1,000 persons/year (fell with healthcare)",
          "accent": "amber"
        },
        {
          "id": "p3",
          "label_hi": "3. प्रवास (Migration)",
          "label_en": "3. Migration",
          "detail_hi": "गाँव से शहर (प्रतिकर्ष व अपकर्ष कारक); आंतरिक प्रवास आकार नहीं, वितरण बदलता है",
          "detail_en": "Rural-to-urban push/pull; internal migration alters distribution, not total size",
          "accent": "indigo"
        },
        {
          "id": "p4",
          "label_hi": "जनसंख्या नीति (NPP 2000)",
          "label_en": "NPP 2000 Policy",
          "detail_hi": "14 वर्ष तक मुफ्त शिक्षा, शिशु मृत्यु दर <30, टीकाकरण व किशोर पोषण",
          "detail_en": "Free education up to 14 yrs, IMR <30, vaccination & adolescent care",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "p1",
          "to": "p2"
        },
        {
          "from": "p2",
          "to": "p3"
        },
        {
          "from": "p3",
          "to": "p4"
        }
      ]
    },
    "concept_md_hi": "### आयु संरचना, साक्षरता और व्यावसायिक संरचना\n- **तीन आयु वर्ग:** (1) **बच्चे (0–14 वर्ष)** — आश्रित वर्ग; (2) **कार्यशील वयस्क (15–59 वर्ष)** — आर्थिक रूप से उत्पादक वर्ग (भारत की सबसे बड़ी युवा शक्ति); (3) **वृद्ध (60+ वर्ष)** — आश्रित वर्ग।\n- **किशोर जनसंख्या (10–19 वर्ष):** भारत की कुल आबादी का लगभग **पाँचवाँ हिस्सा (20%)** किशोर हैं — जो देश का भविष्य हैं; इनमें विशेषकर किशोरियों में **रक्ताल्पता (एनीमिया)** रोकना व पोषण-शिक्षा सुनिश्चित करना अत्यंत आवश्यक है।\n- **साक्षरता की परिभाषा (2011 जनगणना):** **7 वर्ष और उससे अधिक आयु** का कोई भी व्यक्ति जो किसी भी भाषा को समझकर पढ़ और लिख सकता है, वह **साक्षर** कहलाता है।\n- **व्यावसायिक संरचना (3 क्षेत्र):** (1) **प्राथमिक** (कृषि, पशुपालन, मत्स्यन, खनन — भारत में सर्वाधिक ~64%), (2) **द्वितीयक** (विनिर्माण उद्योग व निर्माण), (3) **तृतीयक** (परिवहन, संचार, बैंकिंग, शिक्षा, सेवाएँ)।\n- **राष्ट्रीय जनसंख्या नीति (NPP 2000):** 14 वर्ष तक निःशुल्क व अनिवार्य स्कूली शिक्षा, शिशु मृत्यु दर को प्रति 1,000 जीवित जन्म पर **30 से कम** करना, सभी बच्चों का टीकाकरण, लड़कियों के विवाह की उम्र बढ़ाना तथा किशोरों को संतुलित पोषण व जागरूकता प्रदान करना।",
    "concept_md_en": "### Age Composition, Literacy & Occupational Structure\n- **Three Age Groups:** (1) **Children (0–14 yrs)** — dependent; (2) **Working Age (15–59 yrs)** — economically productive demographic dividend; (3) **Aged (60+ yrs)** — dependent.\n- **Adolescent Population (10–19 yrs):** Constitutes **one-fifth (20%)** of India’s total population — preventing anaemia among adolescent girls and ensuring education is vital.\n- **Definition of Literate (Census 2011):** A person aged **7 years and above** who can read and write with understanding in any language.\n- **Occupational Structure:** **Primary** (agriculture, mining, fishing), **Secondary** (manufacturing, construction), and **Tertiary** (transport, banking, IT, education).\n- **National Population Policy (NPP 2000):** Free and compulsory schooling up to age 14, lowering Infant Mortality Rate below **30 per 1,000 live births**, universal immunisation, delayed marriage for girls, and adolescent health care.",
    "exam_tip_hi": "दो प्रमुख OMR प्रश्न: **कार्यशील जनसंख्या का आयु वर्ग = 15 से 59 वर्ष**, **किशोर आयु वर्ग = 10 से 19 वर्ष**, **साक्षरता हेतु न्यूनतम आयु = 7 वर्ष**।",
    "exam_tip_en": "Key OMR numbers: **Working age = 15–59 years**, **Adolescents = 10–19 years**, **Minimum age for literacy count = 7 years**.",
    "glossary_terms": [
      {
        "term_hi": "प्रवास (Migration)",
        "term_en": "Migration",
        "pronunciation_hi": "प्र-वास",
        "definition_hi": "लोगों का एक क्षेत्र से दूसरे क्षेत्र में जाकर बसना। आंतरिक प्रवास (देश के भीतर) कुल जनसंख्या नहीं बदलता, किंतु ग्रामीण-शहरी वितरण बदलता है।",
        "definition_en": "Movement of people across regions and territories; internal migration changes population distribution without altering national total."
      }
    ],
    "quick_check": {
      "q_hi": "जनगणना 2011 के अनुसार किस न्यूनतम आयु के पढ़-लिख सकने वाले व्यक्ति को \"साक्षर\" माना जाता है?",
      "q_en": "Per the 2011 Census, what is the minimum age to be counted as \"literate\"?",
      "answer_hi": "7 वर्ष और उससे अधिक आयु का व्यक्ति जो किसी भाषा को समझकर पढ़ और लिख सके।",
      "answer_en": "7 years and above who can read and write with understanding in any language."
    }
  },
  {
    "id": "sst9-6-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 **भारत: भूमि एवं लोग** के पाठ 5 (प्राकृतिक वनस्पति एवं वन्य प्राणी) और पाठ 6 (जनसंख्या) के सभी अभ्यास प्रश्नों का सटीक समाधान यहाँ तैयार है।",
    "analogy_en": "Every exercise from SCERT Bihar Class 9 Geography **Bharat: Bhumi Evam Log** Chapters 5 & 6 is solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — वनस्पति, वन्य प्राणी एवं जनसंख्या मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — Vegetation, Wildlife & Population Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "रबर का संबंध किस प्रकार की वनस्पति से है?",
            "उष्णकटिबंधीय वर्षावन (सदाबहार वन)"
          ],
          "cells_en": [
            "Objective 1",
            "To which vegetation type does Rubber belong?",
            "Tropical Evergreen (Rainforest)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "सिनकोना के वृक्ष कितनी वर्षा वाले क्षेत्र में पाए जाते हैं?",
            "100 सेमी से अधिक (सदाबहार 200 सेमी+ वर्षा क्षेत्र)"
          ],
          "cells_en": [
            "Objective 2",
            "Cinchona trees grow in areas of rainfall?",
            "More than 100 cm (Evergreen 200+ cm belt)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "सिमलीपाल जैवमंडल निचय किस राज्य में स्थित है?",
            "ओडिशा"
          ],
          "cells_en": [
            "Objective 3",
            "In which state is Simlipal Biosphere Reserve?",
            "Odisha"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "भारत में जीव सुरक्षा अधिनियम (वन्य जीव संरक्षण कानून) कब लागू हुआ?",
            "1972 ई. में"
          ],
          "cells_en": [
            "Objective 4",
            "When was the Indian Wildlife Protection Act passed?",
            "1972"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "निम्नलिखित में से किस क्षेत्र में प्रवास, आबादी की संख्या, वितरण एवं संरचना में परिवर्तन लाता है?",
            "प्रस्थान एवं आगमन दोनों क्षेत्रों में"
          ],
          "cells_en": [
            "Objective 5",
            "Migration changes population size/composition in?",
            "Both areas of departure and arrival"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "जनसंख्या में बच्चों का एक बहुत बड़ा अनुपात किसका परिणाम है?",
            "उच्च जन्म दर का"
          ],
          "cells_en": [
            "Objective 6",
            "A large proportion of children is a result of?",
            "High birth rates"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 7",
            "2011 की जनगणना के अनुसार भारत में एक साक्षर व्यक्ति वह है जिसकी आयु है:",
            "7 वर्ष या अधिक (किसी भाषा को समझकर पढ़-लिख सके)"
          ],
          "cells_en": [
            "Objective 7",
            "According to 2011 Census, a literate person is aged:",
            "7 years and above who can read & write"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 8",
            "भारत में किस वर्ष से जनसंख्या वृद्धि दर में क्रमिक गिरावट शुरू हुई?",
            "1981 ई. के बाद से"
          ],
          "cells_en": [
            "Objective 8",
            "Since which year did India’s population growth rate decline?",
            "Since 1981"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु प्रश्नोत्तर\n1. **पारिस्थितिकी तंत्र (Ecosystem) क्या है?**\n   किसी क्षेत्र के सभी पादप और प्राणी अपने भौतिक पर्यावरण से अंतर्संबंधित और परस्पर निर्भर होते हैं — इसी संतुलित प्रणाली को पारिस्थितिकी तंत्र कहते हैं।\n2. **आंतरिक प्रवास से देश की कुल जनसंख्या क्यों नहीं बदलती, पर यह फिर भी क्यों महत्वपूर्ण है?**\n   आंतरिक प्रवास (जैसे बिहार के गाँवों से दिल्ली-मुंबई शहरों की ओर) में लोग देश की सीमा के भीतर ही रहते हैं, अतः कुल आबादी नहीं बदलती; परंतु यह ग्रामीण-शहरी वितरण, आयु-लिंग संरचना और शहरी संसाधनों पर बड़ा प्रभाव डालता है।\n3. **राष्ट्रीय जनसंख्या नीति (2000) के मुख्य उद्देश्य लिखें:** 14 वर्ष तक मुफ्त शिक्षा, शिशु मृत्यु दर 30 से कम करना, सर्वव्यापी टीकाकरण, विलंबित विवाह को प्रोत्साहन तथा किशोर पोषण व स्वास्थ्य।",
    "concept_md_en": "### SCERT Bihar Exercises — Short Solutions\n1. **What is an Ecosystem?**\n   An interdependent system formed by the interaction of all plants, animals, and microorganisms with their physical environment.\n2. **Why does internal migration not change national population size, yet matter greatly?**\n   Because migrants remain inside India, national totals stay unchanged, yet it reshapes rural-urban distribution, age-sex ratios, and urban demand.\n3. **Key goals of NPP 2000:** Free schooling up to age 14, IMR below 30 per 1,000, universal immunisation, delayed marriage for girls, and adolescent nutrition.",
    "exam_tip_hi": "ध्यान दें: **भारत में 1981 से जनसंख्या वृद्धि दर घटनी शुरू हुई**, फिर भी बड़े आधार (121 करोड़) के कारण कुल संख्या में हर दशक वृद्धि अधिक दिखती है — यह 2-अंक का पक्का बोर्ड प्रश्न है!",
    "exam_tip_en": "Note: **India’s growth rate declined since 1981**, yet absolute numbers rose due to a huge base population — a favourite 2-mark question!",
    "glossary_terms": [
      {
        "term_hi": "जनसंख्या वृद्धि दर",
        "term_en": "Population Growth Rate",
        "pronunciation_hi": "ज-न-सं-ख्या वृद-धि दर",
        "definition_hi": "किसी विशेष समयावधि (जैसे प्रति वर्ष या प्रति दशक) में जनसंख्या में होने वाली प्रतिशत वृद्धि।",
        "definition_en": "The pace or percentage increase in population per annum or per decade."
      }
    ],
    "quick_check": {
      "q_hi": "भारत में प्रथम संपूर्ण जनगणना किस वर्ष हुई थी और इसके बाद कितने वर्षों के अंतराल पर होती है?",
      "q_en": "In which year was India’s first complete census held, and at what interval is it conducted?",
      "answer_hi": "1881 ई. में (प्रथम आंशिक जनगणना 1872 में); इसके बाद प्रत्येक 10 वर्ष पर।",
      "answer_en": "In 1881 (first partial census in 1872); conducted every 10 years thereafter."
    }
  },
  {
    "id": "sst9-6-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "वनस्पति के 5 प्रकार, वाल्मीकि टाइगर रिज़र्व और 2011 जनगणना (खासकर बिहार के आंकड़े) हर साल कक्षा 9 की परीक्षा में अंकों की बरसात कराते हैं — इन्हें पक्का कर लें!",
    "analogy_en": "The 5 forest types, Valmiki Tiger Reserve, and 2011 Census (especially Bihar figures) are guaranteed scoring areas in Class 9 exams!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 6",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 6",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "2011 की जनगणना के अनुसार भारत के किस राज्य का जनसंख्या घनत्व सर्वाधिक है?",
            "बिहार (1,106 व्यक्ति प्रति वर्ग किमी)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Which Indian state had the highest population density in 2011?",
            "Bihar (1,106 persons per sq km)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "एशियाई शेर (सिंह) भारत के किस वन में पाए जाते हैं?",
            "गिर राष्ट्रीय उद्यान (गुजरात)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Where are Asiatic Lions found in India?",
            "Gir National Park (Gujarat)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "बिहार का एकमात्र टाइगर रिज़र्व किस जिले में स्थित है?",
            "पश्चिम चम्पारण (वाल्मीकि टाइगर रिज़र्व)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "In which district is Bihar’s Tiger Reserve located?",
            "West Champaran (Valmiki Tiger Reserve)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "जन्म दर, मृत्यु दर और प्रवास जनसंख्या को कैसे प्रभावित करते हैं?",
            "जन्म दर वृद्धि करती है, मृत्यु दर घटाती है; प्रवास ग्रामीण-शहरी वितरण व संरचना बदलता है।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "How do birth rate, death rate & migration affect population?",
            "Birth rate increases, death rate lowers; migration reshapes rural-urban distribution."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "भारत के प्रमुख वन प्रकारों का वर्णन करें अथवा भारत में जनसंख्या के असमान वितरण के कारण लिखें।",
            "सभी 5 वन प्रकार (वर्षा व वृक्ष सहित) या घनत्व आंकड़ों (बिहार 1,106 बनाम अरुणाचल 17) सहित 4 कारण।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Describe India’s 5 forest types OR causes of uneven population density.",
            "All 5 forest types with rainfall/trees OR 4 geographic causes citing Bihar 1,106 vs Arunachal 17."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 परीक्षक टिप्स (वनस्पति एवं जनसंख्या)\n- **5 वन प्रकार** लिखते समय हमेशा वर्षा-सीमा (`>200 सेमी`, `70–200 सेमी`, `<70 सेमी`) और 2-2 वृक्षों के नाम अवश्य लिखें।\n- **जनसंख्या प्रश्न** में 2011 के 4 प्रमुख आंकड़े ज़रूर डालें: **भारत 121.08 करोड़**, **घनत्व 382**, **बिहार 1,106 (प्रथम)**, **साक्षरता 74.04% (बिहार 61.8%)**।",
    "concept_md_en": "### Examiner Scoring Tips (Vegetation & Population)\n- For **5 forest types**, always state rainfall bands (`>200 cm`, `70–200 cm`, `<70 cm`) and 2 example trees each.\n- For **population answers**, anchor with 4 crisp 2011 stats: **India 121.08 cr**, **Density 382**, **Bihar 1,106 (1st)**, **Literacy 74.04% (Bihar 61.8%)**.",
    "exam_tip_hi": "बिहार विशेष OMR: **बिहार का सर्वाधिक साक्षर जिला = रोहतास**, **बिहार का सर्वाधिक लिंगानुपात वाला जिला = गोपालगंज (1,021)**, **सर्वाधिक घनत्व = बिहार (1,106)**।",
    "exam_tip_en": "Bihar OMR boosters: **Highest literacy district in Bihar = Rohtas**, **Highest sex ratio district = Gopalganj (1,021)**, **Highest state density = Bihar (1,106)**.",
    "glossary_terms": [
      {
        "term_hi": "कार्यशील जनसंख्या",
        "term_en": "Working Population",
        "pronunciation_hi": "कार-य-शील ज-न-सं-ख्या",
        "definition_hi": "15 से 59 वर्ष की आयु वर्ग की जनसंख्या जो आर्थिक रूप से उत्पादक होती है और देश के विकास में प्रत्यक्ष योगदान देती है।",
        "definition_en": "Population aged 15–59 years who are economically productive and drive national output."
      }
    ],
    "quick_check": {
      "q_hi": "भारत का प्रथम जैवमंडल निचय (Biosphere Reserve) 1986 में कहाँ स्थापित किया गया था?",
      "q_en": "Where was India’s first Biosphere Reserve established in 1986?",
      "answer_hi": "नीलगिरि जैवमंडल निचय (तमिलनाडु, केरल व कर्नाटक सीमा पर)।",
      "answer_en": "Nilgiri Biosphere Reserve (spanning Tamil Nadu, Kerala, and Karnataka)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "Deciduous",
      "fact_hi": "उष्णकटिबंधीय पर्णपाती (मानसूनी) वन (70–200 सेमी) भारत व बिहार के सबसे बड़े क्षेत्र में फैले हैं।",
      "fact_en": "Tropical Deciduous (Monsoon) Forests (70–200 cm) cover the largest area of India & Bihar."
    },
    {
      "tag": "1972 / 1973",
      "fact_hi": "भारतीय वन्य जीव संरक्षण अधिनियम (1972) तथा प्रोजेक्ट टाइगर (1973); कुल 18 जैवमंडल निचय।",
      "fact_en": "Wildlife Protection Act (1972) & Project Tiger (1973); 18 Biosphere Reserves."
    },
    {
      "tag": "Bihar Pride",
      "fact_hi": "वाल्मीकि टाइगर रिज़र्व (प. चम्पारण) व विक्रमशिला गंगा डॉल्फिन अभयारण्य (भागलपुर)।",
      "fact_en": "Valmiki Tiger Reserve (W. Champaran) & Vikramshila Gangetic Dolphin Sanctuary (Bhagalpur)."
    },
    {
      "tag": "1872 / 1881",
      "fact_hi": "भारत में प्रथम जनगणना (1872) तथा प्रथम संपूर्ण दशकीय जनगणना (1881)।",
      "fact_en": "First Indian census (1872) & first complete decennial census (1881)."
    },
    {
      "tag": "121.08 Cr",
      "fact_hi": "2011 जनगणना: भारत की आबादी 121.08 करोड़ (विश्व का 17.5%); बिहार ~10.41 करोड़ (तीसरा राज्य)।",
      "fact_en": "2011 Census: India 121.08 crore (17.5% world); Bihar ~10.41 crore (3rd largest)."
    },
    {
      "tag": "382 vs 1,106",
      "fact_hi": "2011 जनसंख्या घनत्व: भारत 382, बिहार सर्वाधिक 1,106/वर्ग किमी, अरुणाचल न्यूनतम 17/वर्ग किमी।",
      "fact_en": "2011 Density: India 382, Bihar highest 1,106/sq km, Arunachal lowest 17/sq km."
    },
    {
      "tag": "Literacy & Ratio",
      "fact_hi": "2011 साक्षरता (7+ वर्ष): भारत 74.04% (बिहार 61.8%); लिंगानुपात: भारत 943 (बिहार 918)।",
      "fact_en": "2011 Literacy (7+ yrs): India 74.04% (Bihar 61.8%); Sex Ratio: India 943 (Bihar 918)."
    },
    {
      "tag": "NPP 2000",
      "fact_hi": "राष्ट्रीय जनसंख्या नीति (2000): 14 वर्ष तक मुफ्त शिक्षा, IMR <30, टीकाकरण व किशोर स्वास्थ्य (10–19 वर्ष)।",
      "fact_en": "NPP 2000: Free schooling to age 14, IMR <30, immunisation & adolescent care (10–19 yrs)."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "बिहार के बजाय पश्चिम बंगाल को 2011 में सर्वाधिक जनसंख्या घनत्व वाला राज्य लिख देना।",
      "mistake_en": "Writing West Bengal instead of Bihar as India’s most densely populated state in 2011.",
      "fix_hi": "2001 में पश्चिम बंगाल प्रथम था, पर 2011 की जनगणना में **बिहार (1,106/वर्ग किमी)** भारत के सभी राज्यों में प्रथम स्थान पर है (पश्चिम बंगाल 1,028 दूसरे स्थान पर)।",
      "fix_en": "West Bengal led in 2001, but in 2011 **Bihar (1,106/sq km)** ranked 1st among all Indian states (West Bengal 1,028 was 2nd)."
    },
    {
      "mistake_hi": "सदाबहार वन और पर्णपाती वन की वर्षा-सीमा व पेड़ों को मिला देना।",
      "mistake_en": "Confusing rainfall ranges and trees of Evergreen vs Deciduous forests.",
      "fix_hi": "सदाबहार = 200 सेमी से अधिक (आबनूस, महोगनी, रबर); पर्णपाती/मानसूनी = 70–200 सेमी (साल, सागौन, शीशम — बिहार)।",
      "fix_en": "Evergreen = >200 cm (Ebony, Mahogany, Rubber); Deciduous = 70–200 cm (Sal, Teak, Shisham)."
    },
    {
      "mistake_hi": "साक्षरता गणना की न्यूनतम आयु 5 वर्ष या 18 वर्ष लिख देना।",
      "mistake_en": "Writing 5 years or 18 years as the minimum age for literacy count.",
      "fix_hi": "जनगणना नियम: **7 वर्ष और उससे अधिक** आयु का व्यक्ति जो समझकर पढ़-लिख सके, साक्षर है।",
      "fix_en": "Census rule: **7 years and above** who can read and write with understanding."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भारत के 5 प्राकृतिक वन प्रकार (सदाबहार व पर्णपाती विशेष)",
      "topic_en": "Five Forest Types of India (Evergreen & Deciduous)",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "वन्य प्राणी संरक्षण (1972 कानून, वाल्मीकि टाइगर रिज़र्व, गिर, काजीरंगा)",
      "topic_en": "Wildlife Conservation & Valmiki Tiger Reserve",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "2011 जनगणना: भारत व बिहार का घनत्व, साक्षरता व लिंगानुपात",
      "topic_en": "2011 Census: India & Bihar Density, Literacy, Sex Ratio",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "जनसंख्या वृद्धि के घटक (जन्म, मृत्यु, प्रवास) व NPP 2000",
      "topic_en": "Population Change Processes & NPP 2000",
      "years": [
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
  'bseb-9-sst-ch6',
  3,
  'विद्यार्थी भारत के 5 प्रमुख वन प्रकारों को वर्षा से जोड़ेंगे, बिहार के वाल्मीकि टाइगर रिज़र्व व विक्रमशिला डॉल्फिन अभयारण्य का महत्व जानेंगे, 2011 जनगणना में बिहार के आंकड़ों का विश्लेषण करेंगे तथा NPP 2000 के लक्ष्य समझेंगे।',
  'Students will link India’s 5 forest types to rainfall, appreciate Bihar’s Valmiki Tiger Reserve and Vikramshila Dolphin Sanctuary, analyse 2011 Census Bihar indicators, and explain NPP 2000 goals.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "प्राकृतिक वनस्पति के 5 प्रकार व औषधीय पादप",
    "phase_en": "Five Forest Types & Medicinal Plants",
    "teacher_action_hi": "वर्षा की सीढ़ी (>200, 70–200, <70 सेमी) के साथ 5 वनों की तालिका बोर्ड पर बनाएँ और बिहार के साल-महुआ-शीशम से जोड़ें।",
    "teacher_action_en": "Link rainfall bands (>200, 70–200, <70 cm) to the 5 forest types and connect to local Bihar trees (Sal, Mahua, Shisham).",
    "student_check_hi": "पूछें: भारत के सबसे बड़े क्षेत्र में कौन-सा वन मिलता है और सुंदरी वृक्ष कहाँ पाया जाता है?",
    "student_check_en": "Ask: Which forest covers the largest area in India and where does Sundari grow?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "वन्य प्राणी संरक्षण व बिहार के अभयारण्य",
    "phase_en": "Wildlife Conservation & Bihar’s Sanctuaries",
    "teacher_action_hi": "1972 वन्य जीव कानून, 1973 प्रोजेक्ट टाइगर, गिर-काजीरंगा और बिहार के वाल्मीकि व विक्रमशिला डॉल्फिन अभयारण्य की चर्चा करें।",
    "teacher_action_en": "Teach 1972 Wildlife Act, 1973 Project Tiger, Gir, Kaziranga, and Bihar’s Valmiki & Vikramshila sanctuaries.",
    "student_check_hi": "दो छात्रों से भारत के राष्ट्रीय जलीय जीव और 18 जैवमंडल निचयों में से प्रथम (नीलगिरि) का नाम पूछें।",
    "student_check_en": "Cold-call two students for India’s National Aquatic Animal and first Biosphere Reserve (Nilgiri)."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "2011 जनगणना (भारत बनाम बिहार), प्रवास व NPP 2000",
    "phase_en": "2011 Census (India vs Bihar), Migration & NPP 2000",
    "teacher_action_hi": "बोर्ड पर भारत (382) बनाम बिहार (1,106) बनाम अरुणाचल (17) का घनत्व अंतर समझाकर साक्षरता, लिंगानुपात व NPP 2000 लिखवाएँ।",
    "teacher_action_en": "Compare density of India (382), Bihar (1,106), and Arunachal (17), then cover literacy, sex ratio, and NPP 2000.",
    "student_check_hi": "पूछें: साक्षरता की न्यूनतम आयु कितनी है और कार्यशील आयु वर्ग क्या है?",
    "student_check_en": "Ask: What is the minimum age for literacy and what is the working age group?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "5 वन प्रकार एवं वन्यजीव संरक्षण",
    "heading_en": "5 Forest Types & Wildlife Protection",
    "points_hi": [
      "सदाबहार (>200 सेमी: रबर, महोगनी) | पर्णपाती/मानसूनी (70–200 सेमी: साल, सागौन — बिहार)",
      "कँटीले (<70 सेमी: बबूल, कैक्टस) | पर्वतीय (देवदार, चीड़) | मैंग्रोव (सुंदरी वृक्ष)",
      "1972 वन्य जीव कानून | 1973 प्रोजेक्ट टाइगर | 18 जैवमंडल निचय (प्रथम: नीलगिरि)",
      "बिहार: वाल्मीकि टाइगर रिज़र्व (प. चम्पारण) व विक्रमशिला डॉल्फिन (भागलपुर)"
    ],
    "points_en": [
      "Evergreen (>200 cm: Rubber, Mahogany) | Deciduous (70–200 cm: Sal, Teak — Bihar)",
      "Thorn (<70 cm: Acacia, Cactus) | Montane (Deodar, Pine) | Mangrove (Sundari)",
      "1972 Wildlife Act | 1973 Project Tiger | 18 Biosphere Reserves (1st: Nilgiri)",
      "Bihar: Valmiki Tiger Reserve (W. Champaran) & Vikramshila Dolphin (Bhagalpur)"
    ]
  },
  {
    "heading_hi": "2011 जनगणना — भारत बनाम बिहार",
    "heading_en": "2011 Census — India vs Bihar",
    "points_hi": [
      "कुल आबादी: भारत 121.08 करोड़ (17.5%) | बिहार 10.41 करोड़ (3रा स्थान)",
      "घनत्व: भारत 382 | बिहार 1,106 (प्रथम!) | अरुणाचल 17 (न्यूनतम)",
      "साक्षरता (7+ वर्ष): भारत 74.04% | बिहार 61.8% | लिंगानुपात: 943 / 918",
      "कार्यशील वर्ग: 15–59 वर्ष | किशोर: 10–19 वर्ष (20%) | NPP: 2000"
    ],
    "points_en": [
      "Population: India 121.08 cr (17.5%) | Bihar 10.41 cr (3rd)",
      "Density: India 382 | Bihar 1,106 (1st!) | Arunachal 17 (Lowest)",
      "Literacy (7+ yrs): India 74.04% | Bihar 61.8% | Sex Ratio: 943 / 918",
      "Working Age: 15–59 yrs | Adolescents: 10–19 yrs (20%) | NPP: 2000"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कक्षा में जनसंख्या घनत्व प्रदर्शन",
    "title_en": "Classroom Population Density Demo",
    "materials_hi": "चॉक से फर्श पर बने 2 बराबर वर्ग (1 मीटर × 1 मीटर)",
    "materials_en": "Two equal 1m × 1m chalk squares drawn on the classroom floor",
    "steps_hi": "एक वर्ग में 1 छात्र (अरुणाचल = 17/वर्ग किमी) और दूसरे बराबर वर्ग में 6 छात्र (बिहार = 1,106/वर्ग किमी) खड़े करें — पूरी कक्षा को घनत्व की अवधारणा हमेशा के लिए याद हो जाएगी!",
    "steps_en": "Place 1 student in Square A (Arunachal = 17/sq km) and 6 students in Square B (Bihar = 1,106/sq km) so the class visually grasps density instantly!"
  },
  {
    "title_hi": "वृक्ष और अभयारण्य रैपिड क्विज़",
    "title_en": "Trees & Sanctuaries Rapid Quiz",
    "materials_hi": "चॉक और ब्लैकबोर्ड की 2 टीमें",
    "materials_en": "Chalk and two classroom quiz teams",
    "steps_hi": "टीम A वृक्ष/जीव का नाम बोले (सुंदरी, सर्पगंधा, एशियाई शेर, गंगा डॉल्फिन) और टीम B सही वन/स्थान बताए।",
    "steps_en": "Team A names a tree or animal (Sundari, Sarpagandha, Asiatic Lion, Gangetic Dolphin); Team B names its forest or sanctuary."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारत के 5 वन प्रकारों के नाम तथा प्रत्येक के 2-2 प्रमुख वृक्ष लिखें।",
    "task_en": "List India’s 5 forest types with 2 key tree species each."
  },
  {
    "level": "BOARD",
    "task_hi": "2011 जनगणना के अनुसार भारत और बिहार के कुल जनसंख्या, घनत्व, साक्षरता व लिंगानुपात की तुलनात्मक तालिका बनाएँ।",
    "task_en": "Prepare a comparison table of India vs Bihar for 2011 population, density, literacy, and sex ratio."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "\"स्वस्थ और शिक्षित किशोर (10–19 वर्ष) ही बिहार की सबसे बड़ी पूँजी हैं\" — NPP 2000 के संदर्भ में 120 शब्द लिखें।",
    "task_en": "Write 120 words on why healthy, educated adolescents (10–19 yrs) are Bihar’s greatest asset under NPP 2000."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र मानते हैं कि वन काटना ही वन्यजीव संकट का एकमात्र कारण है।",
    "misconception_en": "Students assume logging is the only threat to wildlife.",
    "correction_hi": "समझाएँ कि अवैध शिकार, रासायनिक/औद्योगिक प्रदूषण, विदेशी प्रजातियों का प्रवेश और आवासीय विस्तार भी वन्यजीवों के लिए बड़े खतरे हैं।",
    "correction_en": "Explain that poaching, industrial pollution, invasive species, and habitat encroachment also severely threaten wildlife."
  },
  {
    "misconception_hi": "छात्र जनसंख्या वृद्धि (संख्यात्मक बढ़ोतरी) और जनसंख्या वृद्धि दर (प्रतिशत दर) को एक मान लेते हैं।",
    "misconception_en": "Students equate absolute population increase with annual percentage growth rate.",
    "correction_hi": "स्पष्ट करें कि 1981 के बाद वृद्धि दर (%) घटी है, पर आबादी का आधार बड़ा होने से हर साल जुड़ने वाले लोगों की संख्या अब भी बड़ी रहती है।",
    "correction_en": "Clarify that percentage growth rate fell after 1981, even though absolute additions stayed large due to India’s vast base."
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
    '10000031-0006-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Bihar Valmiki & Dolphin', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'बिहार के दो सबसे प्रमुख वन्यजीव संरक्षण केंद्र कौन-से हैं और वे किन जिलों में स्थित हैं?',
    'Which are Bihar’s two most iconic wildlife conservation centres and in which districts are they located?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "वाल्मीकि टाइगर रिज़र्व और विक्रमशिला गंगा डॉल्फिन अभयारण्य बिहार के किन जिलों में स्थित हैं?",
  "front_en": "In which districts of Bihar are Valmiki Tiger Reserve and Vikramshila Gangetic Dolphin Sanctuary located?",
  "back_hi": "वाल्मीकि राष्ट्रीय उद्यान एवं टाइगर रिज़र्व पश्चिम चम्पारण जिले में स्थित है (बिहार का एकमात्र राष्ट्रीय उद्यान)। विक्रमशिला गंगा डॉल्फिन अभयारण्य भागलपुर जिले में स्थित है जो भारत के राष्ट्रीय जलीय जीव की रक्षा करता है।",
  "back_en": "Valmiki National Park & Tiger Reserve lies in West Champaran (Bihar’s only National Park). Vikramshila Gangetic Dolphin Sanctuary lies in Bhagalpur, protecting India’s National Aquatic Animal.",
  "pronunciation_hi": "वाल-मी-कि एवं वि-क्र-म-शि-ला अ-भ-या-रण्य",
  "mnemonic_hi": "वाल्मीकि बाघ = पश्चिम चम्पारण; विक्रमशिला डॉल्फिन = भागलपुर!",
  "mnemonic_en": "Valmiki Tiger = West Champaran; Vikramshila Dolphin = Bhagalpur!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Census 2011 Bihar', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    '2011 की जनगणना के अनुसार भारत और बिहार का जनसंख्या घनत्व व साक्षरता दर क्या है?',
    'What are the 2011 Census population density and literacy rate figures for India and Bihar?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "2011 जनगणना में भारत व बिहार के जनसंख्या घनत्व, साक्षरता दर और लिंगानुपात के सटीक आंकड़े क्या हैं?",
  "front_en": "What are the exact 2011 Census figures for density, literacy, and sex ratio of India and Bihar?",
  "back_hi": "भारत: घनत्व 382 व्यक्ति/वर्ग किमी, साक्षरता 74.04%, लिंगानुपात 943। बिहार: घनत्व 1,106 व्यक्ति/वर्ग किमी (सभी भारतीय राज्यों में प्रथम), साक्षरता 61.8%, लिंगानुपात 918।",
  "back_en": "India: Density 382/sq km, Literacy 74.04%, Sex Ratio 943. Bihar: Density 1,106/sq km (1st among Indian states), Literacy 61.8%, Sex Ratio 918.",
  "pronunciation_hi": "ज-न-ग-ण-ना दो ह-ज़ार ग्या-रह",
  "mnemonic_hi": "घनत्व: भारत 382 vs बिहार 1,106 (प्रथम) | साक्षरता: 74.04% vs 61.8%!",
  "mnemonic_en": "Density: India 382 vs Bihar 1,106 (1st) | Literacy: 74.04% vs 61.8%!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Forest & Wildlife Match', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A के वृक्ष/वन्यजीव को स्तंभ B के सही वन प्रकार या संरक्षण केंद्र से मिलाएँ:',
    'Match each tree or wildlife species in Column A with its exact forest type or sanctuary in Column B:',
    NULL, NULL,
    'रबर सदाबहार, साल पर्णपाती, सुंदरी मैंग्रोव और एशियाई शेर गिर वन में।', 'Rubber is Evergreen, Sal is Deciduous, Sundari is Mangrove, and Asiatic Lion is in Gir Forest.',
    'रबर व महोगनी — उष्णकटिबंधीय सदाबहार; साल व सागौन — उष्णकटिबंधीय पर्णपाती; सुंदरी वृक्ष — मैंग्रोव वन; एशियाई शेर — गिर राष्ट्रीय उद्यान (गुजरात)।', 'Rubber & Mahogany — Tropical Evergreen; Sal & Teak — Tropical Deciduous; Sundari — Mangrove; Asiatic Lion — Gir National Park.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "प्रत्येक वृक्ष या वन्यजीव को उसके सही प्राकृतिक आवास से मिलाएँ",
  "instruction_en": "Match each plant or animal with its habitat",
  "pairs": [
    {
      "id": "v1",
      "left_hi": "आबनूस, महोगनी व रबर",
      "left_en": "Ebony, Mahogany & Rubber",
      "right_hi": "उष्णकटिबंधीय सदाबहार वन (>200 सेमी)",
      "right_en": "Tropical Evergreen Forest (>200 cm)"
    },
    {
      "id": "v2",
      "left_hi": "साल, सागौन व शीशम",
      "left_en": "Sal, Teak & Shisham",
      "right_hi": "उष्णकटिबंधीय पर्णपाती (मानसूनी) वन",
      "right_en": "Tropical Deciduous (Monsoon) Forest"
    },
    {
      "id": "v3",
      "left_hi": "सुंदरी वृक्ष",
      "left_en": "Sundari Tree",
      "right_hi": "मैंग्रोव (ज्वारीय डेल्टा) वन",
      "right_en": "Mangrove (Tidal) Forest"
    },
    {
      "id": "v4",
      "left_hi": "एशियाई सिंह (शेर)",
      "left_en": "Asiatic Lion",
      "right_hi": "गिर राष्ट्रीय उद्यान (गुजरात)",
      "right_en": "Gir National Park (Gujarat)"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Bihar Density Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    '2011 जनगणना में बिहार के जनसंख्या घनत्व से जुड़ा सही वाक्य क्रम में बनाएँ:',
    'Arrange the tokens in order to form the accurate 2011 Census statement on Bihar’s density:',
    NULL, NULL,
    '2011 की जनगणना, बिहार और सर्वाधिक जनसंख्या घनत्व को क्रम में रखें।', 'Order 2011 Census, Bihar, and highest population density.',
    '2011 की जनगणना में बिहार का जनसंख्या घनत्व राज्यों में सर्वाधिक है।', 'In the 2011 Census, Bihar recorded the highest population density among Indian states.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर बिहार के जनसंख्या घनत्व का वाक्य बनाएँ",
  "prompt_en": "Order the tokens to complete the 2011 Bihar density fact",
  "grammar_formula": "संदर्भ + राज्य + सूचक + विशेषता",
  "tokens": [
    "2011 की जनगणना में",
    "बिहार का जनसंख्या घनत्व",
    "सभी राज्यों में",
    "सर्वाधिक है"
  ],
  "distractors": [
    "अरुणाचल प्रदेश का",
    "सबसे कम है",
    "1881 में"
  ],
  "correct_sentence": "2011 की जनगणना में बिहार का जनसंख्या घनत्व सभी राज्यों में सर्वाधिक है",
  "pronunciation_hi": "दो ह-ज़ार ग्या-रह की ज-न-ग-ण-ना में बि-हार का ज-न-सं-ख्या घ-न-त्व स-भी राज्-यों में सर-वा-धिक है"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Wildlife Act 1972', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'भारत में वन्य जीव संरक्षण अधिनियम के बारे में शुद्ध वाक्य क्रम में जोड़ें:',
    'Assemble the accurate statement on India’s Wildlife Protection Act:',
    NULL, NULL,
    'भारत में 1972 और वन्य जीव सुरक्षा अधिनियम को क्रम में जोड़ें।', 'Connect India, 1972, and Wildlife Protection Act.',
    'भारत में 1972 में वन्य जीव सुरक्षा अधिनियम लागू किया गया।', 'The Wildlife Protection Act was implemented in India in 1972.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "वन्य जीव संरक्षण अधिनियम का सटीक वाक्य क्रम में बनाएँ",
  "prompt_en": "Order the tokens to state when the Wildlife Protection Act took effect",
  "grammar_formula": "देश + वर्ष + कानून + क्रिया",
  "tokens": [
    "भारत में",
    "1972 में",
    "वन्य जीव सुरक्षा अधिनियम",
    "लागू किया गया"
  ],
  "distractors": [
    "1865 में",
    "रद्द किया गया",
    "नेपाल में"
  ],
  "correct_sentence": "भारत में 1972 में वन्य जीव सुरक्षा अधिनियम लागू किया गया",
  "pronunciation_hi": "भा-रत में उन-नीस सौ ब-ह-त्तर में व-न्य जीव सु-र-क्षा अ-धि-नि-यम ला-गू कि-या ग-या"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch6', 'NPP 2000 & Bihar Youth', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'बिहार के एक जिला विकास अधिकारी के रूप में उच्च जनसंख्या घनत्व (1,106/वर्ग किमी) को बोझ के बजाय "मानव संसाधन शक्ति" बनाने हेतु आप राष्ट्रीय जनसंख्या नीति (2000) की कौन-सी रणनीति चुनेंगे?',
    'As a district development planner in Bihar (density 1,106/sq km), which NPP 2000 strategy best turns population into human capital?',
    NULL, NULL,
    '14 वर्ष तक मुफ्त शिक्षा, बालिका स्वास्थ्य/पोषण और टीकाकरण वाले NPP 2000 के लक्ष्यों को याद करें।', 'Recall NPP 2000 pillars: free schooling up to 14, adolescent nutrition/girls’ education, and immunisation.',
    'राष्ट्रीय जनसंख्या नीति (2000) के अनुसार 14 वर्ष तक अनिवार्य शिक्षा, किशोरियों के पोषण व एनीमिया निवारण, शिशु टीकाकरण और कौशल विकास से बड़ी युवा आबादी एक उत्पादक शक्ति बन जाती है।', 'Under NPP 2000, free schooling up to age 14, adolescent girls’ nutrition and education, universal vaccination, and skill development transform dense populations into productive human capital.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "जिला जनसंख्या एवं मानव विकास योजना बैठक (बिहार)",
  "scene_title_en": "District Population & Human Development Meeting (Bihar)",
  "prompt_hi": "आपके जिले की 20% आबादी किशोर (10–19 वर्ष) है और साक्षरता दर बढ़ानी है। राष्ट्रीय जनसंख्या नीति (2000) के अनुरूप सबसे प्रभावी कार्ययोजना कौन-सी है?",
  "prompt_en": "20% of your district’s population are adolescents (10–19 yrs) and literacy must rise. Which action plan aligns best with NPP 2000?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "राष्ट्रीय जनसंख्या नीति (NPP 2000) के प्रमुख लक्ष्य",
    "title_en": "Core Targets of National Population Policy (NPP 2000)",
    "headers_hi": [
      "लक्ष्य क्षेत्र",
      "NPP 2000 का मानक",
      "दीर्घकालिक लाभ"
    ],
    "headers_en": [
      "Focus Area",
      "NPP 2000 Target",
      "Long-Term Benefit"
    ],
    "rows": [
      {
        "cells_hi": [
          "स्कूली शिक्षा",
          "14 वर्ष तक निःशुल्क व अनिवार्य शिक्षा",
          "उच्च साक्षरता व कुशल युवा शक्ति"
        ],
        "cells_en": [
          "Schooling",
          "Free compulsory education up to age 14",
          "Higher literacy & skilled youth"
        ]
      },
      {
        "cells_hi": [
          "स्वास्थ्य व शिशु सुरक्षा",
          "शिशु मृत्यु दर <30 व सार्वभौमिक टीकाकरण",
          "स्वस्थ परिवार व स्थिर जन्म दर"
        ],
        "cells_en": [
          "Health & Infants",
          "IMR <30 & universal immunisation",
          "Healthy families & stable growth"
        ]
      },
      {
        "cells_hi": [
          "किशोर सशक्तिकरण",
          "पोषण, एनीमिया रोकथाम व विलंबित विवाह",
          "सशक्त नारी व समृद्ध समाज"
        ],
        "cells_en": [
          "Adolescents",
          "Nutrition, anaemia control & delayed marriage",
          "Empowered women & prosperity"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "किशोरियों की शिक्षा बंद कर केवल कम उम्र में विवाह को बढ़ावा देना",
      "label_en": "Stop girls’ schooling and encourage early marriage"
    },
    {
      "id": "c2",
      "icon": "Sparkles",
      "label_hi": "14 वर्ष तक अनिवार्य शिक्षा, सार्वभौमिक टीकाकरण, किशोर पोषण व बालिका शिक्षा को प्राथमिकता देना",
      "label_en": "Prioritise free schooling to age 14, universal immunisation, adolescent nutrition & girls’ education"
    },
    {
      "id": "c3",
      "icon": "Search",
      "label_hi": "सारे गाँवों से लोगों के शहरों में आने पर पूर्ण कानूनी प्रतिबंध लगा देना",
      "label_en": "Impose a complete legal ban on rural-to-urban migration"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "स्वास्थ्य व शिक्षा बजट घटाकर केवल जनगणना रोक देना",
      "label_en": "Cut health and education budgets and cancel future censuses"
    }
  ],
  "correct_choice_id": "c2",
  "feedback_correct_hi": "बिलकुल सटीक! शिक्षा, स्वास्थ्य, टीकाकरण और किशोर पोषण ही राष्ट्रीय जनसंख्या नीति (2000) की आत्मा हैं, जो जनसंख्या को विकास की सबसे बड़ी ताकत बनाते हैं।",
  "feedback_correct_en": "Spot on! Education, healthcare, vaccination, and adolescent nutrition are the core of NPP 2000, turning population into national strength.",
  "feedback_wrong_hi": "फिर सोचें: जनसंख्या नीति (2000) का जोर शिक्षा (14 वर्ष तक), स्वास्थ्य, टीकाकरण और किशोरियों के सशक्तिकरण पर है।",
  "feedback_wrong_en": "Reconsider: NPP 2000 focuses on schooling up to age 14, healthcare, immunisation, and empowering adolescents."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Most Widespread Forest', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'भारत (एवं बिहार) के सबसे बड़े भौगोलिक क्षेत्रफल में किस प्रकार के प्राकृतिक वन फैले हुए हैं?',
    'Which type of natural forest covers the largest geographical area of India (and Bihar)?',
    $json$[{"key":"A","text_hi":"उष्णकटिबंधीय पर्णपाती (मानसूनी) वन","text_en":"Tropical Deciduous (Monsoon) Forests"},{"key":"B","text_hi":"मैंग्रोव वन","text_en":"Mangrove Forests"},{"key":"C","text_hi":"कँटीले वन एवं झाड़ियाँ","text_en":"Thorn Forests and Scrubs"},{"key":"D","text_hi":"पर्वतीय टुंड्रा वन","text_en":"Alpine Tundra Forests"}]$json$::jsonb, 'A',
    'ये 70 से 200 सेमी वर्षा वाले क्षेत्रों में मिलते हैं और शुष्क ग्रीष्म में अपने पत्ते गिरा देते हैं।', 'Found in 70–200 cm rainfall regions; trees shed leaves during the dry summer.',
    'उष्णकटिबंधीय पर्णपाती (मानसूनी) वन भारत के सबसे बड़े क्षेत्र में फैले हैं जिनमें साल, सागौन, शीशम, महुआ और पीपल प्रमुख हैं।', 'Tropical Deciduous (Monsoon) Forests cover the widest stretch of India, featuring Sal, Teak, Shisham, and Peepal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Bihar Density 2011', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    '2011 की जनगणना के अनुसार भारत के राज्यों में सर्वाधिक जनसंख्या घनत्व (1,106 व्यक्ति/वर्ग किमी) किस राज्य का है?',
    'According to the 2011 Census, which Indian state has the highest population density (1,106 persons/sq km)?',
    $json$[{"key":"A","text_hi":"उत्तर प्रदेश","text_en":"Uttar Pradesh"},{"key":"B","text_hi":"बिहार","text_en":"Bihar"},{"key":"C","text_hi":"पश्चिम बंगाल","text_en":"West Bengal"},{"key":"D","text_hi":"केरल","text_en":"Kerala"}]$json$::jsonb, 'B',
    'गंगा के अत्यंत उपजाऊ मध्य मैदान में स्थित इस राज्य का घनत्व राष्ट्रीय औसत (382) के लगभग तीन गुना है।', 'Located in the fertile Middle Ganga plain, its density is nearly triple India’s average (382).',
    '2011 की जनगणना में बिहार 1,106 व्यक्ति प्रति वर्ग किमी घनत्व के साथ भारत के सभी राज्यों में प्रथम स्थान पर रहा।', 'In the 2011 Census, Bihar topped all Indian states with a population density of 1,106 persons per sq km.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Valmiki Tiger Reserve', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    'बिहार का प्रसिद्ध "वाल्मीकि राष्ट्रीय उद्यान एवं टाइगर रिज़र्व" किस जिले में स्थित है?',
    'In which district of Bihar is the famous "Valmiki National Park & Tiger Reserve" located?',
    $json$[{"key":"A","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"B","text_hi":"गया","text_en":"Gaya"},{"key":"C","text_hi":"पश्चिम चम्पारण","text_en":"West Champaran"},{"key":"D","text_hi":"बेगूसराय","text_en":"Begusarai"}]$json$::jsonb, 'C',
    'यह बिहार के उत्तर-पश्चिमी कोने में नेपाल सीमा और सोमेश्वर पहाड़ी से सटा जिला है।', 'Located in Bihar’s northwestern corner bordering Nepal and the Someshwar Hills.',
    'वाल्मीकि राष्ट्रीय उद्यान एवं टाइगर रिज़र्व बिहार के पश्चिम चम्पारण जिले में गंडक नदी के किनारे स्थित है।', 'Valmiki National Park & Tiger Reserve lies in West Champaran district of Bihar along the Gandak river.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Lowest Density State', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    '2011 की जनगणना के अनुसार भारत में सबसे कम जनसंख्या घनत्व (मात्र 17 व्यक्ति/वर्ग किमी) किस राज्य का है?',
    'According to the 2011 Census, which Indian state has the lowest population density (just 17 persons/sq km)?',
    $json$[{"key":"A","text_hi":"सिक्किम","text_en":"Sikkim"},{"key":"B","text_hi":"राजस्थान","text_en":"Rajasthan"},{"key":"C","text_hi":"गोवा","text_en":"Goa"},{"key":"D","text_hi":"अरुणाचल प्रदेश","text_en":"Arunachal Pradesh"}]$json$::jsonb, 'D',
    'यह भारत का सबसे पूर्वी पहाड़ी व घने वनों वाला राज्य है।', 'India’s easternmost mountainous, densely forested state.',
    'दुर्गम पहाड़ी भूभाग और घने वनों के कारण अरुणाचल प्रदेश का जनसंख्या घनत्व मात्र 17 व्यक्ति प्रति वर्ग किमी है।', 'Due to steep mountains and thick forests, Arunachal Pradesh has India’s lowest state density at 17/sq km.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch6', 'First Complete Census', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'भारत में पहली संपूर्ण जनगणना (First Complete Census) किस वर्ष आयोजित की गई थी?',
    'In which year was India’s first complete decennial census conducted?',
    $json$[{"key":"A","text_hi":"1881 ई.","text_en":"1881"},{"key":"B","text_hi":"1857 ई.","text_en":"1857"},{"key":"C","text_hi":"1901 ई.","text_en":"1901"},{"key":"D","text_hi":"1951 ई.","text_en":"1951"}]$json$::jsonb, 'A',
    '1872 में पहली आंशिक जनगणना के ठीक 9 वर्ष बाद यह पहली संपूर्ण जनगणना हुई।', 'Held nine years after the initial 1872 census.',
    'भारत में प्रथम आंशिक जनगणना 1872 में तथा पहली संपूर्ण जनगणना 1881 में हुई, जिसके बाद हर 10 वर्ष पर जनगणना होती है।', 'India’s first complete census was carried out in 1881, establishing the regular 10-year census cycle.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Mangrove Sundari', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'गंगा-ब्रह्मपुत्र डेल्टा के ज्वारीय (मैंग्रोव) वनों में पाया जाने वाला सर्वाधिक प्रसिद्ध वृक्ष कौन-सा है?',
    'Which famous tree dominates the tidal Mangrove forests of the Ganga–Brahmaputra Delta?',
    $json$[{"key":"A","text_hi":"देवदार","text_en":"Deodar"},{"key":"B","text_hi":"सुंदरी","text_en":"Sundari"},{"key":"C","text_hi":"बबूल","text_en":"Acacia (Babul)"},{"key":"D","text_hi":"चीड़ (पाइन)","text_en":"Pine"}]$json$::jsonb, 'B',
    'इसी वृक्ष के नाम पर विश्व के सबसे बड़े डेल्टा का नाम पड़ा है।', 'The world’s largest delta takes its very name from this durable timber tree.',
    'सुंदरी वृक्षों की अधिकता के कारण ही गंगा-ब्रह्मपुत्र डेल्टा के मैंग्रोव वनों को "सुंदरवन" कहा जाता है।', 'Abundant Sundari trees give the Ganga–Brahmaputra mangrove delta its famous name — the Sundarbans.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Working Age Group', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'जनसंख्या की आयु संरचना के अनुसार भारत में आर्थिक रूप से उत्पादक "कार्यशील वयस्क वर्ग" की आयु सीमा क्या है?',
    'In India’s age composition, what is the age bracket of the economically productive "Working Population"?',
    $json$[{"key":"A","text_hi":"0 से 14 वर्ष","text_en":"0 to 14 years"},{"key":"B","text_hi":"10 से 19 वर्ष","text_en":"10 to 19 years"},{"key":"C","text_hi":"15 से 59 वर्ष","text_en":"15 to 59 years"},{"key":"D","text_hi":"60 वर्ष और अधिक","text_en":"60 years and above"}]$json$::jsonb, 'C',
    'बच्चे (0–14) और वृद्ध (60+) आश्रित वर्ग कहलाते हैं; इन दोनों के बीच का वर्ग कार्यशील है।', 'Lies between the dependent child group (0–14) and aged group (60+).',
    '15 से 59 वर्ष के वयस्क आर्थिक रूप से उत्पादक व कार्यशील जनसंख्या कहलाते हैं।', 'Adults aged 15–59 years comprise the economically productive working population.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Sarpagandha Plant', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'रक्तचाप (Blood Pressure) के उपचार में प्रयुक्त कौन-सा औषधीय पादप मूलतः केवल भारत में पाया जाता है?',
    'Which medicinal plant used to treat blood pressure is found exclusively in India?',
    $json$[{"key":"A","text_hi":"देवदार","text_en":"Deodar"},{"key":"B","text_hi":"महोगनी","text_en":"Mahogany"},{"key":"C","text_hi":"नागफनी","text_en":"Cactus"},{"key":"D","text_hi":"सर्पगंधा","text_en":"Sarpagandha"}]$json$::jsonb, 'D',
    'SCERT/NCERT की औषधीय पादप सूची में यह सबसे पहला नाम है।', 'Listed first in the textbook’s medicinal plants box for treating blood pressure.',
    'सर्पगंधा एक दुर्लभ भारतीय औषधीय पादप है जिसका उपयोग उच्च रक्तचाप के निदान में किया जाता है।', 'Sarpagandha is an endemic Indian medicinal plant used to treat high blood pressure.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Biosphere Count', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'भारत में वर्तमान में कुल कितने "जैवमंडल निचय (Biosphere Reserves)" स्थापित हैं?',
    'How many "Biosphere Reserves" are currently established across India?',
    $json$[{"key":"A","text_hi":"18 जैवमंडल निचय","text_en":"18 Biosphere Reserves"},{"key":"B","text_hi":"8 जैवमंडल निचय","text_en":"8 Biosphere Reserves"},{"key":"C","text_hi":"36 जैवमंडल निचय","text_en":"36 Biosphere Reserves"},{"key":"D","text_hi":"5 जैवमंडल निचय","text_en":"5 Biosphere Reserves"}]$json$::jsonb, 'A',
    'इनमें से नीलगिरि (1986) भारत का प्रथम जैवमंडल निचय था।', 'Nilgiri (1986) was the very first among these reserves.',
    'भारत में वनस्पति और वन्यजीवों की सुरक्षा हेतु कुल 18 जैवमंडल निचय स्थापित किए गए हैं।', 'India has set up 18 Biosphere Reserves to protect biodiversity and ecosystems.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Vikramshila Dolphin', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'भारत का एकमात्र "विक्रमशिला गंगा डॉल्फिन अभयारण्य" बिहार के किस जिले में स्थित है?',
    'In which district of Bihar is India’s only "Vikramshila Gangetic Dolphin Sanctuary" located?',
    $json$[{"key":"A","text_hi":"पटना","text_en":"Patna"},{"key":"B","text_hi":"भागलपुर","text_en":"Bhagalpur"},{"key":"C","text_hi":"दरभंगा","text_en":"Darbhanga"},{"key":"D","text_hi":"मुज़फ़्फ़रपुर","text_en":"Muzaffarpur"}]$json$::jsonb, 'B',
    'यह पूर्वी बिहार में गंगा किनारे सुल्तानगंज से कहलगाँव तक 60 किमी क्षेत्र में फैला है।', 'Stretches 60 km along the Ganga from Sultanganj to Kahalgaon in eastern Bihar.',
    'विक्रमशिला गंगा डॉल्फिन अभयारण्य बिहार के भागलपुर जिले में स्थित है।', 'Vikramshila Gangetic Dolphin Sanctuary is located in Bhagalpur district, Bihar.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Adolescent Age Bracket', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'भारत की लगभग पाँचवाँ हिस्सा (20%) आबादी बनाने वाले "किशोर वर्ग (Adolescent Population)" की आयु सीमा क्या मानी जाती है?',
    'What age range defines India’s "Adolescent Population", which forms nearly one-fifth (20%) of the country?',
    $json$[{"key":"A","text_hi":"5 से 12 वर्ष","text_en":"5 to 12 years"},{"key":"B","text_hi":"18 से 35 वर्ष","text_en":"18 to 35 years"},{"key":"C","text_hi":"10 से 19 वर्ष","text_en":"10 to 19 years"},{"key":"D","text_hi":"20 से 29 वर्ष","text_en":"20 to 29 years"}]$json$::jsonb, 'C',
    'राष्ट्रीय जनसंख्या नीति (2000) में इसी आयु वर्ग के पोषण और शिक्षा पर विशेष ध्यान दिया गया है।', 'NPP 2000 gives special focus to the nutrition and schooling of this exact age bracket.',
    '10 से 19 वर्ष आयु वर्ग के लोग किशोर जनसंख्या कहलाते हैं जो भारत की कुल आबादी का लगभग 20% हैं।', 'Adolescents are generally grouped in the 10–19 years age bracket, representing about one-fifth of India’s population.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch6', 'India Sex Ratio 2011', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    '2011 की जनगणना के अनुसार भारत का औसत लिंगानुपात (प्रति 1,000 पुरुषों पर महिलाएँ) कितना है?',
    'According to the 2011 Census, what was India’s national average Sex Ratio (females per 1,000 males)?',
    $json$[{"key":"A","text_hi":"880","text_en":"880"},{"key":"B","text_hi":"1,084","text_en":"1,084"},{"key":"C","text_hi":"918","text_en":"918"},{"key":"D","text_hi":"943","text_en":"943"}]$json$::jsonb, 'D',
    'बिहार का लिंगानुपात 918 और केरल का 1,084 है; राष्ट्रीय औसत इन दोनों के बीच है।', 'Bihar is 918 and Kerala is 1,084; India’s national average lies between them.',
    '2011 की जनगणना के अनुसार भारत का लिंगानुपात 943 महिलाएँ प्रति 1,000 पुरुष है (बिहार का 918 और केरल का 1,084)।', 'India’s 2011 Sex Ratio stood at 943 females per 1,000 males (Bihar 918; Kerala 1,084).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Evergreen vs Deciduous 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    'उष्णकटिबंधीय सदाबहार वन और उष्णकटिबंधीय पर्णपाती वन में दो प्रमुख अंतर लिखें।',
    'State two major differences between Tropical Evergreen Forests and Tropical Deciduous Forests.',
    NULL, NULL,
    'वार्षिक वर्षा, पत्ते गिराने का समय और 2-2 मुख्य वृक्षों की तुलना करें।', 'Compare annual rainfall, leaf-shedding season, and two key trees each.',
    NULL, NULL,
    '1. **वर्षा एवं पत्ते गिराना:** **उष्णकटिबंधीय सदाबहार वन** 200 सेमी से अधिक वर्षा वाले क्षेत्रों में उगते हैं और इनके वृक्षों के पत्ते गिराने का कोई निश्चित समय नहीं होता (साल भर हरे रहते हैं); जबकि **पर्णपाती वन** 70–200 सेमी वर्षा क्षेत्रों में उगते हैं और शुष्क ग्रीष्म में 6–8 सप्ताह के लिए पत्ते गिरा देते हैं।
2. **प्रमुख वृक्ष:** सदाबहार वनों में **आबनूस, महोगनी, रोज़वुड व रबर** मिलते हैं, जबकि पर्णपाती (मानसूनी) वनों में **साल, सागौन, शीशम व पीपल** (बिहार सहित) पाए जाते हैं।', '1. **Rainfall & Leaf Shedding:** **Tropical Evergreen Forests** thrive in areas with over 200 cm rain and stay green year-round with no fixed shedding season; **Tropical Deciduous Forests** grow in 70–200 cm rainfall belts and shed leaves for 6–8 weeks in dry summer.
2. **Key Trees:** Evergreen trees include **Ebony, Mahogany, Rosewood, and Rubber**, while Deciduous trees include **Sal, Teak, Shisham, and Peepal**.',
    $json$[{"cue_hi":"सदाबहार: >200 सेमी, साल भर हरे (आबनूस, महोगनी, रबर)","cue_en":"Evergreen: >200 cm, green year-round (Ebony, Mahogany)"},{"cue_hi":"पर्णपाती: 70–200 सेमी, ग्रीष्म में पत्ते गिराते (साल, सागौन, शीशम)","cue_en":"Deciduous: 70–200 cm, shed leaves in summer (Sal, Teak)"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"वर्षा-सीमा व पर्ण-पातन (पत्ते गिराने) का सटीक अंतर","criterion_en":"Accurately contrasts rainfall and leaf-shedding"},{"step_no":2,"marks":1,"criterion_hi":"दोनों वनों के 2-2 सही उदाहरण वृक्ष","criterion_en":"Names two accurate tree examples for each"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0006-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch6', 'Population Density & Bihar 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'भारत में जनसंख्या के असमान वितरण के प्रमुख कारणों की व्याख्या करें (बिहार के 1,106 घनत्व के संदर्भ सहित) तथा राष्ट्रीय जनसंख्या नीति (2000) के मुख्य उद्देश्य लिखें।',
    'Explain the major reasons for uneven population distribution in India (citing Bihar’s 1,106/sq km density) and state the key goals of the National Population Policy (2000).',
    NULL, NULL,
    '2011 के घनत्व आंकड़े (भारत 382, बिहार 1,106, अरुणाचल 17), 3 भौगोलिक कारण (भूमि, जलवायु, मिट्टी-जल) और NPP 2000 के 4 उद्देश्य लिखें।', 'Include 2011 density stats (India 382, Bihar 1,106, Arunachal 17), 3 geographic factors, and 4 NPP 2000 objectives.',
    NULL, NULL,
    '**1. 2011 जनगणना में असमान वितरण का चित्र:** भारत का औसत जनसंख्या घनत्व **382 व्यक्ति/वर्ग किमी** है, किंतु **बिहार** में यह **1,106 व्यक्ति/वर्ग किमी** (सभी राज्यों में सर्वाधिक) और **अरुणाचल प्रदेश** में मात्र **17 व्यक्ति/वर्ग किमी** है।

**2. असमान वितरण के 3 प्रमुख भौगोलिक कारण:**
   - **समतल धरातल व उपजाऊ जलोढ़ मिट्टी:** बिहार, उ.प्र. व पश्चिम बंगाल के समतल गंगा मैदान खेती, सड़क व रेल के लिए आदर्श हैं।
   - **अनुकूल जलवायु व प्रचुर जल:** मानसूनी वर्षा और गंगा-गंडक-कोसी जैसी सदावाहिनी नदियाँ सघन बसावट को सहारा देती हैं।
   - **दुर्गम भूभाग में विरल आबादी:** ऊँचे पहाड़ों (अरुणाचल, सिक्किम) व शुष्क मरुस्थल (थार, राजस्थान) में जीवन कठिन होने से घनत्व बहुत कम है।

**3. राष्ट्रीय जनसंख्या नीति (NPP 2000) के मुख्य उद्देश्य:**
   - 14 वर्ष तक की आयु के सभी बच्चों को **निःशुल्क एवं अनिवार्य स्कूली शिक्षा**।
   - शिशु मृत्यु दर को प्रति 1,000 जीवित जन्म पर **30 से कम** लाना व सार्वभौमिक टीकाकरण।
   - लड़कियों के विवाह की उम्र बढ़ाना तथा **किशोर वर्ग (10–19 वर्ष)** को संतुलित पोषण व स्वास्थ्य जागरूकता प्रदान करना।', '**1. Picture of Uneven Distribution (Census 2011):** While India’s average density is **382 persons/sq km**, **Bihar** records India’s highest state density at **1,106/sq km** compared to just **17/sq km** in **Arunachal Pradesh**.

**2. Three Key Geographic Factors:**
   - **Flat Plains & Fertile Alluvial Soil:** Bihar, UP, and West Bengal offer level plains ideal for intensive agriculture, roads, and railways.
   - **Favourable Climate & Abundant Water:** Perennial Ganga-system rivers and monsoon rain sustain dense settlements.
   - **Harsh Relief & Aridity:** Steep Himalayan terrain (Arunachal) and arid deserts (western Rajasthan) limit settlement.

**3. Main Objectives of National Population Policy (NPP 2000):**
   - **Free and compulsory school education** up to 14 years of age.
   - Reducing Infant Mortality Rate below **30 per 1,000 live births** with universal immunisation.
   - Encouraging delayed marriage for girls and improving nutrition and health care for **adolescents (10–19 years)**.',
    $json$[{"cue_hi":"2011 घनत्व: भारत 382, बिहार 1,106 (प्रथम), अरुणाचल 17","cue_en":"2011 Density: India 382, Bihar 1,106, Arunachal 17"},{"cue_hi":"कारण: समतल मैदान, जलोढ़ मिट्टी, नदी-वर्षा बनाम पहाड़-मरुस्थल","cue_en":"Causes: Flat fertile plains & rivers vs mountains & desert"},{"cue_hi":"NPP 2000: 14 वर्ष शिक्षा, IMR <30, टीकाकरण, किशोर पोषण","cue_en":"NPP 2000: Schooling to 14, IMR <30, vaccines, adolescents"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.25,"criterion_hi":"2011 घनत्व आंकड़े (भारत 382, बिहार 1,106, अरुणाचल 17)","criterion_en":"Cites 2011 density stats accurately"},{"step_no":2,"marks":1.5,"criterion_hi":"असमान वितरण के 3 भौगोलिक कारणों की स्पष्ट व्याख्या","criterion_en":"Explains 3 geographic causes clearly"},{"step_no":3,"marks":1.25,"criterion_hi":"NPP 2000 के शिक्षा, IMR व टीकाकरण लक्ष्य","criterion_en":"States NPP 2000 schooling, IMR & vaccine goals"},{"step_no":4,"marks":1,"criterion_hi":"किशोर स्वास्थ्य (10–19 वर्ष) व बालिका सशक्तिकरण का उल्लेख","criterion_en":"Mentions adolescent care & delayed marriage"}]$json$::jsonb,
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
-- CHAPTER 7: BSEB-9-SST-CH7 — India’s Neighbouring Countries & Map Studies
-- #############################################################################

INSERT INTO public.chapter_notes (
  chapter_id, mindmap_json, sections_json, board_capsule_json, quality_checks_json, status, version
) VALUES (
  'bseb-9-sst-ch7',
  $json${
  "title_hi": "30-सेकंड माइंडमैप: भारत के पड़ोसी देश एवं मानचित्र अध्ययन",
  "title_en": "30-Second Mindmap: India’s Neighbours & Map Studies",
  "read_time_seconds": 30,
  "central_node": {
    "id": "sst9-7-root",
    "label_hi": "पड़ोसी देश एवं मानचित्र अध्ययन",
    "label_en": "Neighbours & Map Studies",
    "subtitle_hi": "7 स्थलीय + 2 समुद्री पड़ोसी व मापनी-दिशा-समोच्च रेखा",
    "subtitle_en": "7 Land + 2 Island Neighbours & Cartography"
  },
  "branches": [
    {
      "id": "sst9-7-b1",
      "label_hi": "1. हिमालयी पड़ोसी: नेपाल व भूटान (बिहार लिंक)",
      "label_en": "1. Himalayan Neighbours: Nepal & Bhutan",
      "color": "#059669",
      "children": [
        {
          "id": "sst9-7-b1a",
          "label_hi": "नेपाल (काठमांडू): बिहार के 7 जिलों से खुली सीमा; माउंट एवरेस्ट (सागरमाथा, 8,848 मी)",
          "label_en": "Nepal (Kathmandu): Open border with 7 Bihar districts; Mt. Everest (8,848 m)"
        },
        {
          "id": "sst9-7-b1b",
          "label_hi": "बिहार-नेपाल साझा नदियाँ: कोसी, गंडक, बागमती, कमला व महानंदा; रोटी-बेटी संबंध",
          "label_en": "Shared Bihar–Nepal rivers: Kosi, Gandak, Bagmati, Kamla & Mahananda"
        },
        {
          "id": "sst9-7-b1c",
          "label_hi": "भूटान (थिम्पू — \"लैंड ऑफ थंडर ड्रैगन\"): चूखा व ताला जलविद्युत परियोजनाएँ",
          "label_en": "Bhutan (Thimphu — Land of Thunder Dragon): Chhukha & Tala hydro projects"
        }
      ]
    },
    {
      "id": "sst9-7-b2",
      "label_hi": "2. बांग्लादेश, श्रीलंका, पाक, चीन व सार्क",
      "label_en": "2. Bangladesh, Sri Lanka, Pak, China & SAARC",
      "color": "#1E3A8A",
      "children": [
        {
          "id": "sst9-7-b2a",
          "label_hi": "बांग्लादेश (ढाका): भारत की सबसे लंबी सीमा (4,096 किमी); पद्मा-जमुना-मेघना व जूट",
          "label_en": "Bangladesh (Dhaka): Longest Indian border (4,096 km); Padma-Jamuna & jute"
        },
        {
          "id": "sst9-7-b2b",
          "label_hi": "श्रीलंका (पाक जलसंधि व मन्नार खाड़ी से अलग) व मालदीव (लक्षद्वीप के दक्षिण)",
          "label_en": "Sri Lanka (Palk Strait & Gulf of Mannar) & Maldives (south of Lakshadweep)"
        },
        {
          "id": "sst9-7-b2c",
          "label_hi": "पाकिस्तान (रैडक्लिफ), चीन (मैकमोहन), म्यांमार, अफ़गानिस्तान; SAARC (1985, काठमांडू)",
          "label_en": "Pakistan (Radcliffe), China (McMahon), Myanmar, Afghanistan; SAARC (1985)"
        }
      ]
    },
    {
      "id": "sst9-7-b3",
      "label_hi": "3. मानचित्र के प्रकार, मापनी व दिशा",
      "label_en": "3. Map Types, Scale & Direction",
      "color": "#B45309",
      "children": [
        {
          "id": "sst9-7-b3a",
          "label_hi": "3 प्रकार: भौतिक (पर्वत-नदी), राजनीतिक (देश-राज्य) व थिमैटिक (वर्षा-उद्योग)",
          "label_en": "3 types: Physical, Political & Thematic maps"
        },
        {
          "id": "sst9-7-b3b",
          "label_hi": "मापनी (Scale) की 3 विधियाँ: कथन विधि, प्रदर्शक भिन्न (RF जैसे 1:50,000) व रैखिक मापनी",
          "label_en": "3 Scale methods: Statement, Representative Fraction (RF 1:50,000) & Linear"
        },
        {
          "id": "sst9-7-b3c",
          "label_hi": "4 प्रधान दिशाएँ (N, S, E, W) व 4 उप-दिशाएँ; दिक्सूचक (Compass) सदैव उत्तर दिखाता है",
          "label_en": "4 Cardinal & 4 Intermediate directions; Magnetic Compass points North"
        }
      ]
    },
    {
      "id": "sst9-7-b4",
      "label_hi": "4. रूढ़ चिह्न, रंग एवं समोच्च रेखाएँ",
      "label_en": "4. Conventional Symbols, Colours & Contours",
      "color": "#DC2626",
      "children": [
        {
          "id": "sst9-7-b4a",
          "label_hi": "मानक रंग: नीला (जल), हरा (मैदान), भूरा (पर्वत), पीला (पठार), लाल (सड़क/बस्ती)",
          "label_en": "Standard colours: Blue (water), Green (plains), Brown (mountains), Yellow (plateau)"
        },
        {
          "id": "sst9-7-b4b",
          "label_hi": "समोच्च रेखा (Contour): समान ऊँचाई वाले बिंदुओं की रेखा — सटी = तीव्र ढाल, दूर = मंद ढाल",
          "label_en": "Contour lines join equal elevation — close = steep slope, wide = gentle slope"
        },
        {
          "id": "sst9-7-b4c",
          "label_hi": "रेखाचित्र (बिना मापनी) बनाम खाका (बड़े पैमाने पर छोटे क्षेत्र का सटीक नक्शा)",
          "label_en": "Sketch (no scale) vs Plan (large-scale accurate drawing of a small area)"
        }
      ]
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "id": "sst9-7-sec1-nepal-bhutan",
    "order": 1,
    "heading_hi": "1. हिमालयी पड़ोसी देश: नेपाल एवं भूटान (बिहार से गहरा भौगोलिक व सांस्कृतिक नाता)",
    "heading_en": "1. Himalayan Neighbours: Nepal & Bhutan (Deep Geographic & Cultural Ties with Bihar)",
    "analogy_hi": "बिहार के छात्र के लिए **नेपाल** कोई दूर का विदेशी देश नहीं, बल्कि हमारे उत्तर का सगा पड़ोसी है! पश्चिम चम्पारण से लेकर किशनगंज तक **बिहार के 7 जिले** सीधे नेपाल से सटे हैं — रक्सौल (वीरगंज) और जोगबनी (विराटनगर) से रोज़ हज़ारों लोग बिना वीज़ा के आना-जाना करते हैं, और जनकपुरधाम से सीतामढ़ी का रिश्ता सदियों पुराना है!",
    "analogy_en": "For a student in Bihar, **Nepal** is not a distant country — it is our immediate northern neighbour! **Seven districts of Bihar** (from West Champaran to Kishanganj) share an open, visa-free border with Nepal across Raxaul and Jogbani, united by shared rivers, trade, and ancient cultural bonds!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "भारत के 9 पड़ोसी देश (7 स्थलीय + 2 समुद्री) — राजधानी, सीमा व मुख्य पहचान",
      "title_en": "India’s 9 Neighbouring Countries (7 Land + 2 Island) — Master Reference",
      "headers_hi": [
        "पड़ोसी देश",
        "राजधानी व दिशा",
        "सीमा / जलसंधि",
        "प्रमुख भौगोलिक पहचान"
      ],
      "headers_en": [
        "Neighbour",
        "Capital & Direction",
        "Border / Strait",
        "Key Geographic Identity"
      ],
      "rows": [
        {
          "cells_hi": [
            "बांग्लादेश",
            "ढाका (पूर्व)",
            "4,096 किमी (सबसे लंबी सीमा)",
            "पद्मा-जमुना-मेघना डेल्टा, सुंदरवन, विश्व का प्रमुख जूट उत्पादक"
          ],
          "cells_en": [
            "Bangladesh",
            "Dhaka (East)",
            "4,096 km (Longest border)",
            "Padma-Jamuna-Meghna delta, Sundarbans, leading jute producer"
          ]
        },
        {
          "cells_hi": [
            "चीन",
            "बीजिंग (उत्तर-पूर्व)",
            "3,488 किमी (मैकमोहन रेखा)",
            "तिब्बत का पठार, ब्रह्मपुत्र व सिंधु का उद्गम (मानसरोवर)"
          ],
          "cells_en": [
            "China",
            "Beijing (North/NE)",
            "3,488 km (McMahon Line)",
            "Tibetan Plateau, source of Brahmaputra & Indus near Mansarovar"
          ]
        },
        {
          "cells_hi": [
            "पाकिस्तान",
            "इस्लामाबाद (उत्तर-पश्चिम)",
            "3,323 किमी (रैडक्लिफ रेखा)",
            "सिंधु नदी तंत्र, थार मरुस्थल विस्तार, कृषि प्रधान देश"
          ],
          "cells_en": [
            "Pakistan",
            "Islamabad (NW)",
            "3,323 km (Radcliffe Line)",
            "Indus river basin, Thar desert extension, canal irrigation"
          ]
        },
        {
          "cells_hi": [
            "नेपाल",
            "काठमांडू (उत्तर)",
            "1,751 किमी (बिहार के 7 जिले)",
            "माउंट एवरेस्ट (सागरमाथा, 8,848 मी), कोसी-गंडक का उद्गम, खुला बॉर्डर"
          ],
          "cells_en": [
            "Nepal",
            "Kathmandu (North)",
            "1,751 km (7 Bihar districts)",
            "Mt. Everest (Sagarmatha, 8,848 m), Kosi-Gandak origin, open border"
          ]
        },
        {
          "cells_hi": [
            "म्यांमार",
            "नेपीडॉ (पूर्व)",
            "1,643 किमी (पूर्वांचल पर्वत)",
            "इरावदी नदी, अराकान योमा पर्वत, घने सागौन वन"
          ],
          "cells_en": [
            "Myanmar",
            "Naypyidaw (East)",
            "1,643 km (Purvachal)",
            "Irrawaddy river, Arakan Yoma mountains, teak forests"
          ]
        },
        {
          "cells_hi": [
            "भूटान",
            "थिम्पू (उत्तर-पूर्व)",
            "699 किमी",
            "लैंड ऑफ थंडर ड्रैगन; चूखा-ताला जलविद्युत, सकल राष्ट्रीय खुशहाली (GNH)"
          ],
          "cells_en": [
            "Bhutan",
            "Thimphu (NE)",
            "699 km",
            "Land of Thunder Dragon; Chhukha-Tala hydro projects, GNH"
          ]
        },
        {
          "cells_hi": [
            "अफ़गानिस्तान",
            "काबुल (उत्तर-पश्चिम)",
            "106 किमी (सबसे छोटी सीमा)",
            "लद्दाख (वाखान कॉरिडोर) से स्पर्श; हिंदूकुश पर्वत"
          ],
          "cells_en": [
            "Afghanistan",
            "Kabul (NW)",
            "106 km (Shortest border)",
            "Touches Ladakh (Wakhan Corridor); Hindukush mountains"
          ]
        },
        {
          "cells_hi": [
            "श्रीलंका व मालदीव",
            "कोलंबो/जयवर्धनेपुरा व माले (दक्षिण)",
            "समुद्री पड़ोसी (पाक जलसंधि व मन्नार खाड़ी)",
            "श्रीलंका चाय-मसाले व पिदुरुतालागाला शिखर; मालदीव प्रवाल द्वीप"
          ],
          "cells_en": [
            "Sri Lanka & Maldives",
            "Colombo/Kotte & Male (South)",
            "Island neighbours (Palk Strait & Gulf of Mannar)",
            "Sri Lanka tea/spices; Maldives coral atolls south of Lakshadweep"
          ]
        }
      ]
    },
    "concept_md_hi": "### नेपाल (SCERT बिहार इकाई 7 — विस्तृत अध्ययन)\n- **स्थिति व सीमा:** भारत के उत्तर में स्थित एक **स्थलरुद्ध (Landlocked)** हिमालयी देश। **बिहार के 7 जिले** (पश्चिम चम्पारण, पूर्वी चम्पारण, सीतामढ़ी, मधुबनी, सुपौल, अररिया और किशनगंज) नेपाल से सटे हैं।\n- **भौतिक स्वरूप (3 भाग):** (1) उत्तरी हिमालय (**माउंट एवरेस्ट — नेपाल में सागरमाथा, 8,848 मी**), (2) मध्य पहाड़ी भाग (काठमांडू व पोखरा घाटी), (3) दक्षिणी **तराई (मधेश)** का उपजाऊ मैदान।\n- **नदियाँ:** कोसी, गंडक (नारायणी) और करनाली (घाघरा) नेपाल से निकलकर बिहार में बहती हैं। **पशुपतिनाथ मंदिर (काठमांडू)**, **लुम्बिनी (बुद्ध जन्मस्थल)** और **जनकपुर** प्रमुख सांस्कृतिक केंद्र हैं।\n\n### भूटान (SCERT बिहार इकाई 8)\n- **राजधानी:** थिम्पू; स्थानीय नाम **द्रुक युल (\"तड़ित झंझावात का देश / Land of Thunder Dragon\")**।\n- **भौतिक व आर्थिक विशेषता:** 70% से अधिक भाग वनों से आच्छादित; **मानस, संकोश व रायडक** प्रमुख नदियाँ हैं। भारत के सहयोग से बनी **चूखा, ताला और कुरिछू जलविद्युत परियोजनाएँ** भूटान की अर्थव्यवस्था की रीढ़ हैं। भूटान विश्व को **\"सकल राष्ट्रीय खुशहाली\" (Gross National Happiness)** का विचार देने के लिए प्रसिद्ध है।",
    "concept_md_en": "### Nepal (SCERT Bihar Unit 7 — Detailed Focus)\n- **Location:** A **landlocked** Himalayan neighbour to India’s north; **7 Bihar districts** (West Champaran, East Champaran, Sitamarhi, Madhubani, Supaul, Araria, Kishanganj) share an open border with Nepal.\n- **Three Relief Zones:** (1) High Himalayas (**Mt. Everest / Sagarmatha, 8,848 m**), (2) Middle Hills (Kathmandu & Pokhara valleys), and (3) fertile southern **Terai (Madhesh)** plain.\n- **Rivers & Culture:** Kosi, Gandak, and Ghaghara flow from Nepal into Bihar; **Lumbini** (birthplace of Buddha), **Pashupatinath**, and **Janakpur** bind our shared heritage.\n\n### Bhutan (SCERT Bihar Unit 8)\n- **Capital:** Thimphu; called **Druk Yul (\"Land of the Thunder Dragon\")**.\n- **Economy & Ecology:** Over 70% forest cover; Indian-assisted **Chhukha, Tala, and Kurichhu hydroelectric projects** power Bhutan’s economy, famed globally for **Gross National Happiness (GNH)**.",
    "exam_tip_hi": "बिहार के छात्र 3 आंकड़े ज़रूर याद रखें: **नेपाल से सटे बिहार के जिले = 7**, **नेपाल में एवरेस्ट का नाम = सागरमाथा**, **भारत की सबसे लंबी स्थलीय सीमा = बांग्लादेश (4,096 किमी)**।",
    "exam_tip_en": "Three Bihar-favourite OMR keys: **Bihar districts bordering Nepal = 7**, **Nepali name of Everest = Sagarmatha**, **India’s longest land border = Bangladesh (4,096 km)**.",
    "glossary_terms": [
      {
        "term_hi": "स्थलरुद्ध देश (Landlocked Country)",
        "term_en": "Landlocked Country",
        "pronunciation_hi": "स्थ-ल-रुद-ध देश",
        "definition_hi": "वह देश जिसकी सीमाएँ चारों ओर से स्थल (अन्य देशों) से घिरी हों और जिसका अपना कोई सीधा समुद्र तट न हो (जैसे नेपाल, भूटान, अफ़गानिस्तान)।",
        "definition_en": "A country completely surrounded by land with no direct access to the open ocean (e.g., Nepal, Bhutan, Afghanistan)."
      },
      {
        "term_hi": "पाक जलसंधि (Palk Strait)",
        "term_en": "Palk Strait",
        "pronunciation_hi": "पाक जल-सं-धि",
        "definition_hi": "तमिलनाडु (भारत) और श्रीलंका के बीच स्थित संकरा समुद्री जलमार्ग जो मन्नार की खाड़ी के साथ दोनों देशों को अलग करता है।",
        "definition_en": "Narrow sea channel between Tamil Nadu (India) and Sri Lanka that separates the two nations alongside the Gulf of Mannar."
      }
    ],
    "quick_check": {
      "q_hi": "नेपाल से सटे बिहार के कुल कितने जिले हैं और भारत की सबसे लंबी अंतर्राष्ट्रीय सीमा किस देश के साथ है?",
      "q_en": "How many Bihar districts border Nepal, and with which country does India share its longest land border?",
      "answer_hi": "बिहार के 7 जिले नेपाल से सटे हैं; भारत की सबसे लंबी स्थलीय सीमा बांग्लादेश (4,096 किमी) के साथ है।",
      "answer_en": "7 Bihar districts border Nepal; India’s longest land border is with Bangladesh (4,096 km)."
    }
  },
  {
    "id": "sst9-7-sec2-bangladesh-srilanka-saarc",
    "order": 2,
    "heading_hi": "2. बांग्लादेश, श्रीलंका, पाकिस्तान, चीन एवं दक्षेस (SAARC)",
    "heading_en": "2. Bangladesh, Sri Lanka, Pakistan, China & SAARC Regional Cooperation",
    "analogy_hi": "जिस तरह मोहल्ले के सभी पड़ोसी मिलकर सड़क, नाली और मेले का प्रबंध करते हैं, ठीक उसी तरह दक्षिण एशिया के **8 पड़ोसी देशों** ने गरीबी उन्मूलन, व्यापार और आपदा सहयोग के लिए **8 दिसंबर 1985** को **दक्षेस (SAARC)** नामक साझा मंच बनाया!",
    "analogy_en": "Just as neighbours on the same street cooperate on clean roads and shared festivals, **8 South Asian neighbours** formed **SAARC** on **8 December 1985** to boost trade, fight poverty, and cooperate on disasters!",
    "visual_diagram": {
      "type": "FLOWCHART",
      "title_hi": "दक्षिण एशिया क्षेत्रीय सहयोग संगठन (SAARC — 1985) के 8 सदस्य देश",
      "title_en": "South Asian Association for Regional Cooperation (SAARC — 1985): 8 Members",
      "direction": "LR",
      "steps": [
        {
          "id": "s1",
          "label_hi": "स्थापना: 8 दिसंबर 1985",
          "label_en": "Founded: 8 Dec 1985",
          "detail_hi": "ढाका (बांग्लादेश) में प्रथम शिखर सम्मेलन में गठन",
          "detail_en": "Formed at the first summit in Dhaka (Bangladesh)",
          "accent": "indigo"
        },
        {
          "id": "s2",
          "label_hi": "मुख्यालय: काठमांडू (नेपाल)",
          "label_en": "HQ: Kathmandu (Nepal)",
          "detail_hi": "दक्षेस सचिवालय नेपाल की राजधानी काठमांडू में स्थित",
          "detail_en": "SAARC Secretariat is located in Kathmandu, Nepal",
          "accent": "emerald"
        },
        {
          "id": "s3",
          "label_hi": "7 संस्थापक सदस्य देश",
          "label_en": "7 Founding Members",
          "detail_hi": "भारत, नेपाल, भूटान, बांग्लादेश, श्रीलंका, पाकिस्तान, मालदीव",
          "detail_en": "India, Nepal, Bhutan, Bangladesh, Sri Lanka, Pakistan, Maldives",
          "accent": "amber"
        },
        {
          "id": "s4",
          "label_hi": "8वाँ सदस्य (2007)",
          "label_en": "8th Member (2007)",
          "detail_hi": "अफ़गानिस्तान 2007 में SAARC का 8वाँ पूर्ण सदस्य बना",
          "detail_en": "Afghanistan joined as the 8th full member in 2007",
          "accent": "slate"
        }
      ],
      "edges": [
        {
          "from": "s1",
          "to": "s2"
        },
        {
          "from": "s2",
          "to": "s3"
        },
        {
          "from": "s3",
          "to": "s4"
        }
      ]
    },
    "concept_md_hi": "### बांग्लादेश (SCERT बिहार इकाई 9)\n- **गठन व राजधानी:** **1971** में स्वतंत्र (पहले पूर्वी पाकिस्तान); राजधानी **ढाका**, मुद्रा **टका**। भारत के साथ सबसे लंबी **4,096 किमी** सीमा (प. बंगाल, असम, मेघालय, त्रिपुरा, मिज़ोरम)।\n- **नदियाँ व अर्थव्यवस्था:** \"नदियों का देश\" — गंगा (**पद्मा**), ब्रह्मपुत्र (**जमुना**) व **मेघना** मिलकर उपजाऊ डेल्टा बनाती हैं। **जूट (सुनहरा रेशा)**, धान और वस्त्र उद्योग प्रमुख हैं। **चटगाँव** प्रमुख बंदरगाह है।\n\n### श्रीलंका (SCERT बिहार इकाई 10), पाकिस्तान व चीन\n- **श्रीलंका:** हिंद महासागर का मोती; भारत से **पाक जलसंधि** व **मन्नार की खाड़ी** द्वारा अलग। प्रमुख नदी **महावेली गंगा**, सर्वोच्च शिखर **पिदुरुतालागाला (2,524 मी)**; **चाय, नारियल, रबर और मसालों** का प्रमुख निर्यातक।\n- **पाकिस्तान (इस्लामाबाद):** **रैडक्लिफ रेखा** द्वारा भारत से अलग; सिंधु व इसकी सहायक नदियाँ यहाँ की नहर सिंचाई की जीवनरेखा हैं (सिंधु जल समझौता 1960)।\n- **चीन (बीजिंग):** अरुणाचल में **मैकमोहन रेखा**; तिब्बत का पठार (\"विश्व की छत\")। **दक्षेस (SAARC — 1985)** का उद्देश्य दक्षिण एशिया में शांति, व्यापार (SAFTA) और सांस्कृतिक सहयोग बढ़ाना है।",
    "concept_md_en": "### Bangladesh (SCERT Bihar Unit 9)\n- **Independence & Capital:** Born in **1971**; capital **Dhaka**, currency **Taka**; shares India’s longest border (**4,096 km**).\n- **Rivers & Economy:** Land of rivers — **Padma** (Ganga), **Jamuna** (Brahmaputra), and **Meghna**; global leader in **jute (\"Golden Fibre\")** and garments; **Chattogram** is the main seaport.\n\n### Sri Lanka (SCERT Bihar Unit 10), Pakistan & China\n- **Sri Lanka:** Separated from India by **Palk Strait** and **Gulf of Mannar**; longest river **Mahaweli Ganga**, highest peak **Pidurutalagala (2,524 m)**; famed for **tea, spices, rubber, and coconut**.\n- **Pakistan:** Separated by the **Radcliffe Line**; relies on the Indus canal network.\n- **China:** Bordered along the **McMahon Line** in the east. **SAARC (founded 8 Dec 1985, HQ Kathmandu)** unites 8 South Asian nations for economic and cultural cooperation.",
    "exam_tip_hi": "दो सीमा रेखाएँ और एक संधि पक्की याद रखें: **भारत-पाकिस्तान = रैडक्लिफ रेखा**, **भारत-चीन = मैकमोहन रेखा**, **भारत-श्रीलंका = पाक जलसंधि (Palk Strait)**, **SAARC मुख्यालय = काठमांडू (नेपाल)**।",
    "exam_tip_en": "Memorise these border keys: **India–Pakistan = Radcliffe Line**, **India–China = McMahon Line**, **India–Sri Lanka = Palk Strait**, **SAARC HQ = Kathmandu**.",
    "glossary_terms": [
      {
        "term_hi": "दक्षेस (SAARC)",
        "term_en": "SAARC",
        "pronunciation_hi": "दक-षेस (सार्क)",
        "definition_hi": "दक्षिण एशियाई क्षेत्रीय सहयोग संगठन — 8 दिसंबर 1985 को ढाका में स्थापित, मुख्यालय काठमांडू, कुल 8 सदस्य देश।",
        "definition_en": "South Asian Association for Regional Cooperation — founded 8 Dec 1985 in Dhaka, HQ Kathmandu, 8 member nations."
      }
    ],
    "quick_check": {
      "q_hi": "दक्षेस (SAARC) का मुख्यालय किस देश की राजधानी में है और इसके कुल कितने सदस्य देश हैं?",
      "q_en": "In which capital city is the SAARC Secretariat located, and how many member states does it have?",
      "answer_hi": "काठमांडू (नेपाल की राजधानी) में; इसके कुल 8 सदस्य देश हैं (2007 में अफ़गानिस्तान 8वाँ सदस्य बना)।",
      "answer_en": "In Kathmandu (capital of Nepal); it has 8 member countries (Afghanistan became the 8th in 2007)."
    }
  },
  {
    "id": "sst9-7-sec3-map-scale-direction",
    "order": 3,
    "heading_hi": "3. मानचित्र अध्ययन: मानचित्र के प्रकार, मापनी (Scale) की 3 विधियाँ एवं दिशा ज्ञान",
    "heading_en": "3. Map Studies: Types of Maps, 3 Methods of Scale & Compass Directions",
    "analogy_hi": "हम पूरे बिहार राज्य (लगभग 94,163 वर्ग किमी) को अपनी कॉपी के एक छोटे पन्ने पर कैसे दिखा देते हैं? **मापनी (Scale)** के जादू से! जैसे यदि मापनी है **\"1 सेमी = 50 किमी\"**, तो मानचित्र पर पटना और गया के बीच 2 सेमी की दूरी का अर्थ है ज़मीन पर वास्तविक दूरी $2 \\times 50 = 100$ किमी!",
    "analogy_en": "How can an entire state like Bihar (~94,163 sq km) fit cleanly onto one notebook page? Through the magic of **Map Scale**! If a map’s scale is **\"1 cm = 50 km\"**, then 2 cm between Patna and Gaya on paper equals $2 \\times 50 = 100$ km on the ground!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "मानचित्र मापनी (Scale) की 3 विधियाँ एवं मानचित्र के 3 प्रकार",
      "title_en": "Three Methods of Map Scale & Three Types of Maps",
      "headers_hi": [
        "मापनी की विधि",
        "उदाहरण",
        "प्रमुख गुण / उपयोगिता"
      ],
      "headers_en": [
        "Scale Method",
        "Example",
        "Key Advantage / Use"
      ],
      "rows": [
        {
          "cells_hi": [
            "1. कथन विधि (Statement Scale)",
            "1 सेंटीमीटर = 10 किलोमीटर",
            "पढ़ने में सरल, पर केवल उसी देश की इकाई (किमी/मील) जानने वालों के लिए उपयोगी"
          ],
          "cells_en": [
            "1. Statement of Scale",
            "1 cm = 10 km",
            "Easy to read, but limited to users familiar with that measurement unit"
          ]
        },
        {
          "cells_hi": [
            "2. प्रदर्शक भिन्न (R.F. — निरूपक भिन्न)",
            "1:50,000 या 1/50,000",
            "अंतर्राष्ट्रीय सर्वमान्य विधि (इकाई-रहित अनुपात); अंश सदैव 1 होता है"
          ],
          "cells_en": [
            "2. Representative Fraction (R.F.)",
            "1:50,000 or 1/50,000",
            "Universally understood unit-free ratio; numerator is always 1"
          ]
        },
        {
          "cells_hi": [
            "3. रैखिक / आलेखी मापनी (Linear Scale)",
            "प्राथमिक व गौण भागों में बँटी सीधी रेखा",
            "मानचित्र को छोटा-बड़ा (फोटोकॉपी) करने पर भी मापनी का अनुपात सही बना रहता है"
          ],
          "cells_en": [
            "3. Graphical / Linear Scale",
            "Graduated line with primary & secondary divisions",
            "Remains accurate even when the map is enlarged or reduced photographically"
          ]
        }
      ]
    },
    "concept_md_hi": "### मानचित्र (Map), रेखाचित्र (Sketch) और खाका (Plan)\n- **मानचित्र:** पृथ्वी की सतह या उसके किसी भाग का **मापनी (Scale)** के अनुसार समतल कागज़ पर खींचा गया आरेख। इसके **3 मुख्य प्रकार** हैं:\n  1. **भौतिक मानचित्र (Physical):** पर्वत, पठार, मैदान, नदियाँ और महासागर दर्शाते हैं।\n  2. **राजनीतिक मानचित्र (Political):** देशों, राज्यों, जिलों, शहरों व सीमाओं को दर्शाते हैं।\n  3. **थिमैटिक मानचित्र (Thematic):** किसी विशेष विषय (वर्षा, वन, खनिज, सड़क, जनसंख्या) की जानकारी देते हैं।\n- **रेखाचित्र (Sketch):** बिना मापनी के केवल स्मृति व स्थानीय प्रेक्षण से बनाया गया कच्चा आरेख।\n- **खाका (Plan):** छोटे क्षेत्र (जैसे स्कूल भवन या कमरे) का **बड़े पैमाने** पर खींचा गया अत्यंत विस्तृत आरेख।\n\n### मानचित्र के 3 अनिवार्य घटक: दूरी (मापनी), दिशा और प्रतीक\n1. **मापनी (Scale):** मानचित्र पर दो बिंदुओं की दूरी तथा धरातल पर उन्हीं बिंदुओं की वास्तविक दूरी का अनुपात। **प्रदर्शक भिन्न (R.F.)** जैसे $1:50{,}000$ का अर्थ है मानचित्र पर 1 इकाई (सेमी) = ज़मीन पर 50,000 सेमी ($500$ मीटर = $0.5$ किमी)। छोटे क्षेत्र को अधिक विस्तार से दिखाने के लिए **बड़े पैमाने (Large Scale, जैसे $1:10{,}000$)** और पूरे विश्व/महाद्वीप को दिखाने के लिए **छोटे पैमाने (Small Scale, जैसे $1:50{,}00{,}000$)** का उपयोग होता है।\n2. **दिशा (Direction):** मानचित्र के ऊपरी दाएँ कोने पर तीर के साथ **उ (N)** लिखा होता है जो **उत्तर रेखा** कहलाती है। 4 प्रधान दिग्बिंदु (उत्तर, दक्षिण, पूर्व, पश्चिम) व 4 उप-दिशाएँ (उत्तर-पूर्व, दक्षिण-पूर्व, दक्षिण-पश्चिम, उत्तर-पश्चिम) होती हैं। **दिक्सूचक (Magnetic Compass)** की चुंबकीय सुई सदैव उत्तर-दक्षिण दिशा बताती है।",
    "concept_md_en": "### Map, Sketch & Plan\n- **Map:** Representation of the Earth’s surface or part of it drawn on a flat sheet according to a **scale**. **Three main types:**\n  1. **Physical Maps:** Relief features — mountains, plateaus, plains, rivers.\n  2. **Political Maps:** Countries, states, districts, boundaries, cities.\n  3. **Thematic Maps:** Specific themes — rainfall, forests, roads, industries.\n- **Sketch:** Rough drawing made from memory without any scale.\n- **Plan:** Detailed large-scale drawing of a small area (like a school room or building).\n\n### Three Essential Components: Scale, Direction & Symbols\n1. **Scale:** Ratio between map distance and actual ground distance. In **Representative Fraction (R.F.)** such as $1:50{,}000$, 1 unit on map equals 50,000 same units on ground ($0.5$ km). **Large-scale maps** (e.g., village/town) show rich detail, whereas **small-scale maps** (e.g., world/continent) cover vast areas.\n2. **Direction:** The arrow marked **N** (North Line) orients every map. Four **Cardinal Points** (N, S, E, W) and four **Intermediate Directions** (NE, SE, SW, NW) are found using a **Magnetic Compass**.",
    "exam_tip_hi": "पक्का OMR प्रश्न: **\"किस मापनी विधि में मानचित्र को छोटा-बड़ा करने पर भी मापनी अशुद्ध नहीं होती?\"** उत्तर — **रैखिक (आलेखी) मापनी**। और **\"अंतर्राष्ट्रीय स्तर पर सर्वमान्य इकाई-रहित मापनी कौन-सी है?\"** उत्तर — **प्रदर्शक भिन्न (R.F.)**।",
    "exam_tip_en": "Guaranteed OMR keys: **Scale unaffected by map enlargement/reduction = Graphical/Linear Scale**; **Universal unit-free scale = Representative Fraction (R.F.)**.",
    "glossary_terms": [
      {
        "term_hi": "प्रदर्शक भिन्न (R.F.)",
        "term_en": "Representative Fraction (R.F.)",
        "pronunciation_hi": "प्र-दर-शक भिन-न",
        "definition_hi": "मानचित्र दूरी और धरातलीय दूरी को एक इकाई-रहित भिन्न (जैसे 1:50,000) में व्यक्त करने की सर्वमान्य अंतर्राष्ट्रीय विधि जिसका अंश सदैव 1 होता है।",
        "definition_en": "Universal unit-free ratio expressing map distance to ground distance (e.g., 1:50,000) with numerator always equal to 1."
      },
      {
        "term_hi": "दिक्सूचक (Compass)",
        "term_en": "Magnetic Compass",
        "pronunciation_hi": "दिक-सू-चक",
        "definition_hi": "दिशा ज्ञात करने वाला यंत्र जिसकी चुंबकीय सुई सदैव उत्तर-दक्षिण दिशा की ओर संकेत करती है।",
        "definition_en": "Navigational instrument whose magnetised needle always aligns along the North–South direction."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी मानचित्र का प्रदर्शक भिन्न (R.F.) $1:1{,}00{,}000$ है, तो मानचित्र पर 1 सेंटीमीटर की दूरी ज़मीन पर कितने किलोमीटर दर्शाएगी?",
      "q_en": "If a map has an R.F. of $1:1{,}00{,}000$, how many kilometres on the ground does 1 cm on the map represent?",
      "answer_hi": "1 किलोमीटर (चूँकि $1\\text{ km} = 1{,}00{,}000\\text{ cm}$)।",
      "answer_en": "1 kilometre (since $1\\text{ km} = 1{,}00{,}000\\text{ cm}$)."
    }
  },
  {
    "id": "sst9-7-sec4-symbols-contours",
    "order": 4,
    "heading_hi": "4. रूढ़ चिह्न, मानक रंग एवं समोच्च रेखाओं (Contour Lines) द्वारा उच्चावच प्रदर्शन",
    "heading_en": "4. Conventional Symbols, Standard Colours & Relief by Contour Lines",
    "analogy_hi": "किसी अनजान शहर का नक्शा देखकर भी आप तुरंत समझ जाते हैं कि नीली लकीर **नदी** है, हरा भाग **मैदान** है और भूरा भाग **पहाड़** है — क्योंकि पूरी दुनिया के मानचित्रकार एक ही **रूढ़ चिह्न और मानक रंग** प्रयोग करते हैं! इसी तरह पहाड़ की ऊँचाई व ढाल दिखाने के लिए **समोच्च रेखाएँ (Contour Lines)** खींची जाती हैं।",
    "analogy_en": "Even on a map in an unfamiliar language, you immediately recognise blue lines as **rivers**, green as **plains**, and brown as **mountains** — because cartographers worldwide follow shared **Conventional Symbols & Colours**! Likewise, **Contour Lines** reveal hills, valleys, and slopes cleanly on flat paper.",
    "visual_diagram": {
      "type": "SVG_DIAGRAM",
      "title_hi": "समोच्च रेखाओं (Contour Lines) से शंक्वाकार पहाड़ी व ढाल की पहचान",
      "title_en": "Identifying a Conical Hill & Slopes Using Contour Lines",
      "caption_hi": "समान ऊँचाई जोड़ने वाली समोच्च रेखाएँ पास-पास हों तो तीव्र ढाल, दूर-दूर हों तो मंद ढाल और संकेंद्री वृत्त हों तो शंक्वाकार पहाड़ी।",
      "caption_en": "Close contours: Steep slope · Spaced contours: Gentle slope · Concentric rings: Conical Hill.",
      "viewBox": "0 0 640 265",
      "elements": [
        {
          "kind": "rect",
          "x": 15,
          "y": 15,
          "width": 295,
          "height": 235,
          "rx": 10,
          "fill": "#FFFBEB",
          "stroke": "#B45309",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 162,
          "y": 38,
          "text_hi": "समोच्च रेखाएँ: शंक्वाकार पहाड़ी",
          "text_en": "Contours: Conical Hill",
          "fill": "#92400E",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "circle",
          "cx": 162,
          "cy": 138,
          "r": 80,
          "fill": "#FEF3C7",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 162,
          "cy": 138,
          "r": 54,
          "fill": "#FDE68A",
          "stroke": "#B45309",
          "strokeWidth": 2
        },
        {
          "kind": "circle",
          "cx": 162,
          "cy": 138,
          "r": 28,
          "fill": "#F59E0B",
          "stroke": "#92400E",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 162,
          "y": 142,
          "text_hi": "300 मी",
          "text_en": "300 m",
          "fill": "#FFFFFF",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "label",
          "x": 162,
          "y": 100,
          "text_hi": "200 मी",
          "text_en": "200 m",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 162,
          "y": 72,
          "text_hi": "100 मी",
          "text_en": "100 m",
          "fill": "#78350F",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "label",
          "x": 162,
          "y": 238,
          "text_hi": "संकेंद्री वृत्त = अंदर ऊँचाई बढ़ती है",
          "text_en": "Concentric rings = Height rises inward",
          "fill": "#92400E",
          "fontSize": 10,
          "anchor": "middle"
        },
        {
          "kind": "rect",
          "x": 330,
          "y": 15,
          "width": 295,
          "height": 235,
          "rx": 10,
          "fill": "#F0F9FF",
          "stroke": "#1E3A8A",
          "strokeWidth": 1.5
        },
        {
          "kind": "label",
          "x": 478,
          "y": 38,
          "text_hi": "तीव्र ढाल बनाम मंद ढाल",
          "text_en": "Steep Slope vs Gentle Slope",
          "fill": "#1E3A8A",
          "fontSize": 12,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 360,
          "y1": 72,
          "x2": 360,
          "y2": 200,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 374,
          "y1": 72,
          "x2": 374,
          "y2": 200,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 388,
          "y1": 72,
          "x2": 388,
          "y2": 200,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 402,
          "y1": 72,
          "x2": 402,
          "y2": 200,
          "stroke": "#DC2626",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 382,
          "y": 222,
          "text_hi": "सटी रेखाएँ = तीव्र ढाल",
          "text_en": "Close = Steep Slope",
          "fill": "#DC2626",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        },
        {
          "kind": "line",
          "x1": 458,
          "y1": 72,
          "x2": 458,
          "y2": 200,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 500,
          "y1": 72,
          "x2": 500,
          "y2": 200,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 545,
          "y1": 72,
          "x2": 545,
          "y2": 200,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "line",
          "x1": 595,
          "y1": 72,
          "x2": 595,
          "y2": 200,
          "stroke": "#059669",
          "strokeWidth": 2
        },
        {
          "kind": "label",
          "x": 526,
          "y": 222,
          "text_hi": "दूर-दूर रेखाएँ = मंद ढाल",
          "text_en": "Wide = Gentle Slope",
          "fill": "#065F46",
          "fontSize": 10,
          "anchor": "middle",
          "bold": true
        }
      ]
    },
    "concept_md_hi": "### रूढ़ चिह्न (Conventional Symbols) एवं अंतर्राष्ट्रीय मानक रंग\nमानचित्र पर सड़क, रेल, मंदिर, पुल, डाकघर (PO), थाना (PS) व वृक्ष दर्शाने के लिए सर्वमान्य **रूढ़ चिह्न** प्रयुक्त होते हैं:\n- **नीला रंग:** जलाशय, नदियाँ, झीलें, महासागर।\n- **हरा रंग:** समतल मैदान और वनस्पति।\n- **भूरा रंग:** पर्वत, पहाड़ियाँ और समोच्च रेखाएँ।\n- **पीला रंग:** पठारी भूभाग।\n- **लाल रंग:** पक्की सड़कें एवं मानव बस्तियाँ।\n\n### समोच्च रेखाएँ (Contour Lines) — उच्चावच दिखाने की सर्वश्रेष्ठ विधि\n- **परिभाषा:** समुद्र तल से **समान ऊँचाई वाले स्थानों को मिलाने वाली काल्पनिक रेखा** को समोच्च रेखा (Contour Line) कहते हैं (भूरे रंग में खींची जाती है)।\n- **ढाल व स्थलाकृति की पहचान:**\n  - **पास-पास (सटी) समोच्च रेखाएँ:** **तीव्र ढाल (Steep Slope)**।\n  - **दूर-दूर समोच्च रेखाएँ:** **मंद ढाल (Gentle Slope)**।\n  - **संकेंद्री बंद वृत्त (अंदर मान बढ़ता हुआ):** **शंक्वाकार पहाड़ी (Conical Hill)**।\n  - **V-आकार की समोच्च रेखाएँ (शीर्ष ऊँचाई की ओर):** **V-आकार की नदी घाटी**।\n- **तल चिह्न (Bench Mark — BM):** किसी भवन, पुल या पत्थर पर अंकित समुद्र तल से वास्तविक ऊँचाई; **स्थानिक ऊँचाई (Spot Height):** बिंदु के साथ लिखी ऊँचाई (जैसे `.450`)।",
    "concept_md_en": "### Conventional Symbols & International Map Colours\nUniversally agreed symbols mark roads, railways, post offices (PO), police stations (PS), rivers, and bridges:\n- **Blue:** Water bodies (rivers, lakes, oceans).\n- **Green:** Lowlands, plains, and vegetation.\n- **Brown:** Mountains, hills, and contour lines.\n- **Yellow:** Plateaus.\n- **Red:** Metalled roads and human settlements.\n\n### Contour Lines — Best Method for Showing Relief\n- **Definition:** Imaginary lines drawn in brown joining places of **equal height above mean sea level**.\n- **Reading Slopes & Landforms:**\n  - **Closely spaced contours:** **Steep slope**.\n  - **Widely spaced contours:** **Gentle slope**.\n  - **Concentric circles (values rising inward):** **Conical hill**.\n  - **V-shaped contours pointing upslope:** **V-shaped valley**.\n- **Bench Mark (BM):** Actual elevation engraved on a permanent structure/pillar; **Spot Height:** Height of a single point marked with a dot (e.g., `.450`).",
    "exam_tip_hi": "रंग-कोड व समोच्च नियम 100% OMR में आते हैं: **नीला = जल**, **हरा = मैदान**, **भूरा = पर्वत/समोच्च रेखा**, **पीला = पठार**; **सटी समोच्च रेखाएँ = तीव्र ढाल**, **दूर-दूर = मंद ढाल**।",
    "exam_tip_en": "Guaranteed OMR rules: **Blue = water**, **Green = plains**, **Brown = mountains/contours**, **Yellow = plateau**; **Close contours = steep slope**, **Wide contours = gentle slope**.",
    "glossary_terms": [
      {
        "term_hi": "समोच्च रेखा (Contour Line)",
        "term_en": "Contour Line",
        "pronunciation_hi": "स-मोच-च रे-खा",
        "definition_hi": "मानचित्र पर समुद्र तल से समान ऊँचाई वाले सभी बिंदुओं को जोड़ने वाली काल्पनिक भूरे रंग की रेखा।",
        "definition_en": "Imaginary brown line drawn on a map joining all points of equal elevation above mean sea level."
      },
      {
        "term_hi": "रूढ़ चिह्न (Conventional Symbols)",
        "term_en": "Conventional Symbols",
        "pronunciation_hi": "रूढ़ चिह्न",
        "definition_hi": "अंतर्राष्ट्रीय सहमति से मानचित्रों पर सड़क, रेल, नदी, पुल, बस्ती व सीमाएँ दिखाने हेतु प्रयुक्त मानक प्रतीक।",
        "definition_en": "Internationally agreed map symbols representing roads, railways, rivers, bridges, settlements, and borders."
      }
    ],
    "quick_check": {
      "q_hi": "मानचित्र पर यदि समोच्च रेखाएँ (Contour Lines) एक-दूसरे के बहुत पास-पास खींची गई हों, तो वे किस प्रकार के ढाल को दर्शाती हैं?",
      "q_en": "If contour lines are drawn very close to each other on a map, what type of slope do they indicate?",
      "answer_hi": "तीव्र ढाल (Steep Slope) को दर्शाती हैं।",
      "answer_en": "They indicate a Steep Slope."
    }
  },
  {
    "id": "sst9-7-sec5-exercises",
    "order": 5,
    "heading_hi": "5. पाठ्यपुस्तक (SCERT बिहार) के संपूर्ण अभ्यास प्रश्नोत्तर",
    "heading_en": "5. Complete SCERT Bihar Textbook Back-Exercise Solutions",
    "analogy_hi": "SCERT बिहार कक्षा 9 **भारत: भूमि एवं लोग** के पड़ोसी देश (नेपाल, भूटान, बांग्लादेश, श्रीलंका) तथा मानचित्र अध्ययन के सभी अभ्यास प्रश्नों के सटीक उत्तर नीचे दिए गए हैं।",
    "analogy_en": "All textbook exercises from SCERT Bihar Class 9 Geography on Neighbouring Countries & Map Studies are solved cleanly below.",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "SCERT बिहार अभ्यास — पड़ोसी देश एवं मानचित्र अध्ययन मास्टर कुंजी",
      "title_en": "SCERT Bihar Exercises — Neighbours & Map Studies Master Key",
      "headers_hi": [
        "अभ्यास प्रकार",
        "पाठ्यपुस्तक प्रश्न",
        "सटीक उत्तर"
      ],
      "headers_en": [
        "Exercise Type",
        "Textbook Question",
        "Exact Answer"
      ],
      "rows": [
        {
          "cells_hi": [
            "वस्तुनिष्ठ 1",
            "माउंट एवरेस्ट की ऊँचाई कितनी है और यह किस देश में है?",
            "8,848 मीटर, नेपाल (स्थानीय नाम: सागरमाथा)"
          ],
          "cells_en": [
            "Objective 1",
            "Height and country of Mt. Everest?",
            "8,848 m, Nepal (local name: Sagarmatha)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 2",
            "भूटान की राजधानी कहाँ है?",
            "थिम्पू"
          ],
          "cells_en": [
            "Objective 2",
            "What is the capital of Bhutan?",
            "Thimphu"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 3",
            "बांग्लादेश कब स्वतंत्र देश बना और इसकी राजधानी क्या है?",
            "1971 ई. में; राजधानी ढाका (मुद्रा: टका)"
          ],
          "cells_en": [
            "Objective 3",
            "When did Bangladesh become independent and what is its capital?",
            "1971; Capital Dhaka (Currency: Taka)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 4",
            "भारत और श्रीलंका के बीच कौन-सी जलसंधि स्थित है?",
            "पाक जलसंधि (Palk Strait) एवं मन्नार की खाड़ी"
          ],
          "cells_en": [
            "Objective 4",
            "Which strait separates India and Sri Lanka?",
            "Palk Strait & Gulf of Mannar"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 5",
            "सार्क (SAARC) का मुख्यालय कहाँ स्थित है?",
            "काठमांडू (नेपाल), स्थापना 1985 ई."
          ],
          "cells_en": [
            "Objective 5",
            "Where is the headquarters of SAARC?",
            "Kathmandu (Nepal), founded 1985"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 6",
            "मापनी में हर (Denominator) जितना बड़ा होता है, पैमाना कैसा होता है?",
            "छोटा पैमाना (Small Scale — जैसे विश्व मानचित्र)"
          ],
          "cells_en": [
            "Objective 6",
            "Larger denominator in R.F. indicates what kind of scale?",
            "Small-scale map (e.g., world or continent map)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 7",
            "मानचित्र में जलाशय और नदियाँ किस रंग से दिखाई जाती हैं?",
            "नीले रंग से (हरा = मैदान, भूरा = पर्वत, पीला = पठार)"
          ],
          "cells_en": [
            "Objective 7",
            "Which colour shows rivers and water bodies on a map?",
            "Blue (Green = plains, Brown = mountains, Yellow = plateau)"
          ]
        },
        {
          "cells_hi": [
            "वस्तुनिष्ठ 8",
            "प्रदर्शक भिन्न (R.F.) में अंश (Numerator) का मान सदैव कितना होता है?",
            "सदैव 1 (एक इकाई — जैसे 1:50,000)"
          ],
          "cells_en": [
            "Objective 8",
            "What is the numerator value in a Representative Fraction?",
            "Always 1 (e.g., 1:50,000)"
          ]
        }
      ]
    },
    "concept_md_hi": "### SCERT बिहार अभ्यास — लघु प्रश्नोत्तर\n1. **मानचित्र और रेखाचित्र (Sketch) में क्या अंतर है?**\n   **मानचित्र** एक निश्चित मापनी (Scale), सही दिशा और रूढ़ चिह्नों के आधार पर बनाया जाता है जिससे वास्तविक दूरी मापी जा सकती है; जबकि **रेखाचित्र** बिना किसी मापनी के केवल स्मृति व अनुमान से खींचा गया कच्चा चित्र होता है।\n2. **प्रदर्शक भिन्न (R.F.) को अंतर्राष्ट्रीय मापनी क्यों कहा जाता है?**\n   क्योंकि इसमें किसी देश विशेष की इकाई (किमी या मील) नहीं लिखी होती — जैसे $1:50{,}000$ को भारत में सेंटीमीटर और ब्रिटेन में इंच में समान रूप से पढ़ा जा सकता है।\n3. **भारत और नेपाल के बीच मैत्रीपूर्ण संबंधों के 3 आधार लिखें:** (1) खुली अंतर्राष्ट्रीय सीमा (बिहार के 7 जिलों सहित), (2) साझा नदियाँ (कोसी, गंडक) व जलविद्युत सहयोग, (3) प्राचीन सांस्कृतिक-ऐतिहासिक एकता (बुद्ध, सीतामढ़ी-जनकपुर व खुला व्यापार)।",
    "concept_md_en": "### SCERT Bihar Exercises — Short Solutions\n1. **Difference between a Map and a Sketch:**\n   A **Map** is drawn strictly to scale with accurate direction and conventional symbols allowing distance measurement; a **Sketch** is a rough freehand drawing made from memory without scale.\n2. **Why is Representative Fraction (R.F.) called a universal scale?**\n   Because it is unit-free — $1:50{,}000$ can be read in centimetres, inches, or millimetres anywhere in the world.\n3. **Three pillars of India–Nepal friendship:** Open visa-free border (including 7 Bihar districts), shared rivers (Kosi, Gandak) and hydropower, and deep historical-cultural ties.",
    "exam_tip_hi": "परीक्षा में **बड़े पैमाने (Large Scale, जैसे $1:10{,}000$ — गाँव/शहर)** और **छोटे पैमाने (Small Scale, जैसे $1:1{,}00{,}00{,}000$ — विश्व)** का उल्टा नियम ज़रूर ध्यान रखें: हर (Denominator) छोटा = पैमाना बड़ा!",
    "exam_tip_en": "Remember the inverse R.F. rule: smaller denominator ($1:10{,}000$) = **Large-Scale map** (more detail); larger denominator = **Small-Scale map** (vast area).",
    "glossary_terms": [
      {
        "term_hi": "खाका (Plan)",
        "term_en": "Plan",
        "pronunciation_hi": "खा-का",
        "definition_hi": "एक छोटे क्षेत्र (जैसे विद्यालय भवन या कमरे) का बड़े पैमाने पर खींचा गया सटीक व विस्तृत आरेख जिसमें लंबाई-चौड़ाई स्पष्ट दिखती है।",
        "definition_en": "A detailed drawing of a small area (such as a room or building) drawn on a large scale showing exact dimensions."
      }
    ],
    "quick_check": {
      "q_hi": "यदि किसी मानचित्र पर किसी देश की वर्षा, वन या खनिज वितरण दिखाया गया हो, तो वह किस प्रकार का मानचित्र कहलाएगा?",
      "q_en": "What type of map shows specific information like rainfall, forests, or mineral distribution?",
      "answer_hi": "थिमैटिक मानचित्र (Thematic Map)।",
      "answer_en": "A Thematic Map."
    }
  },
  {
    "id": "sst9-7-sec6-pyq",
    "order": 6,
    "heading_hi": "6. बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक एवं मॉडल प्रश्नोत्तर",
    "heading_en": "6. Bihar Board Class 9 Annual Exam Question Bank & Model Answers",
    "analogy_hi": "पड़ोसी देशों की राजधानी/सीमा और मानचित्र की मापनी-रंग-समोच्च रेखाओं से कक्षा 9 वार्षिक परीक्षा में सबसे आसान व 100% अंक दिलाने वाले प्रश्न आते हैं — नीचे दिया बैंक दोहरा लें!",
    "analogy_en": "Neighbouring capitals/borders and map scale/colour/contour rules offer the easiest guaranteed marks in Class 9 Geography — master this bank!",
    "visual_diagram": {
      "type": "COMPARISON_TABLE",
      "title_hi": "बिहार बोर्ड कक्षा 9 वार्षिक परीक्षा प्रश्न बैंक — पाठ 7",
      "title_en": "BSEB Class 9 Annual Exam Question Bank — Chapter 7",
      "headers_hi": [
        "सत्र / प्रकार",
        "अंक",
        "महत्वपूर्ण परीक्षा प्रश्न",
        "सटीक मॉडल कुंजी"
      ],
      "headers_en": [
        "Exam / Type",
        "Marks",
        "High-Yield Exam Question",
        "Exact Model Key"
      ],
      "rows": [
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "भारत की सबसे लंबी स्थलीय सीमा किस पड़ोसी देश के साथ है?",
            "बांग्लादेश (4,096 किमी); सबसे छोटी: अफ़गानिस्तान (106 किमी)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "India shares its longest land border with which country?",
            "Bangladesh (4,096 km); shortest: Afghanistan (106 km)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2023",
            "1M OMR",
            "किस देश को \"लैंड ऑफ थंडर ड्रैगन\" कहा जाता है?",
            "भूटान (राजधानी: थिम्पू)"
          ],
          "cells_en": [
            "BSEB 9th 2023",
            "1M OMR",
            "Which neighbour is called the \"Land of Thunder Dragon\"?",
            "Bhutan (Capital: Thimphu)"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "1M OMR",
            "मानचित्र पर समान ऊँचाई वाले स्थानों को मिलाने वाली रेखा क्या कहलाती है?",
            "समोच्च रेखा (Contour Line)"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "1M OMR",
            "Line joining places of equal elevation on a map?",
            "Contour Line"
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2024",
            "2M लघु",
            "मापनी (Scale) किसे कहते हैं? इसकी तीन विधियाँ लिखें।",
            "मानचित्र व धरातल की दूरी का अनुपात; 3 विधियाँ: कथन विधि, प्रदर्शक भिन्न (R.F.) व रैखिक मापनी।"
          ],
          "cells_en": [
            "BSEB 9th 2024",
            "2M Short",
            "What is Map Scale? Name its three methods.",
            "Ratio of map to ground distance; Statement, Representative Fraction (R.F.), Graphical Scale."
          ]
        },
        {
          "cells_hi": [
            "BSEB 9th 2025",
            "5M दीर्घ",
            "मानचित्र के तीन प्रमुख घटक समझाइए अथवा नेपाल व बांग्लादेश के भौतिक स्वरूप व भारत से संबंध लिखें।",
            "मापनी (3 विधियाँ), दिशा (8 बिंदु), रूढ़ चिह्न-रंग व समोच्च रेखा; या नेपाल-बांग्लादेश का सविस्तार विवरण।"
          ],
          "cells_en": [
            "BSEB 9th 2025",
            "5M Long",
            "Explain the 3 essential components of a map OR describe Nepal & Bangladesh.",
            "Scale (3 methods), Directions, Conventional Symbols/Colours & Contours; or Nepal-Bangladesh profile."
          ]
        }
      ]
    },
    "concept_md_hi": "### कक्षा 9 परीक्षक टिप्स (पड़ोसी देश व मानचित्र अध्ययन)\n- **मानचित्र अध्ययन** के दीर्घ उत्तर में छोटा-सा **दिशा तीर (N-S-E-W)** और **समोच्च रेखा का संकेंद्री वृत्त चित्र** पेंसिल से बना देने पर परीक्षक पूरे 5/5 अंक देते हैं।\n- **पड़ोसी देश** उत्तर में **सीमा लंबाई (बांग्लादेश 4,096 किमी, नेपाल 1,751 किमी)**, **सार्क (1985, काठमांडू)** और **बिहार के 7 सीमावर्ती जिले** अवश्य लिखें।",
    "concept_md_en": "### Examiner Scoring Tips (Neighbours & Map Studies)\n- Drawing a neat pencil **Compass Rose (N-S-E-W)** and **Concentric Contour sketch** inside a 5-mark Map Studies answer almost always wins 5/5.\n- In Neighbouring Countries answers, cite border lengths (**Bangladesh 4,096 km, Nepal 1,751 km**), **SAARC (1985, Kathmandu)**, and **Bihar’s 7 bordering districts**.",
    "exam_tip_hi": "एक आसान सूत्र से भारत के 7 स्थलीय पड़ोसी याद रखें (सीमा लंबाई के घटते क्रम में): **बांग्लादेश (4096) > चीन (3488) > पाकिस्तान (3323) > नेपाल (1751) > म्यांमार (1643) > भूटान (699) > अफ़गानिस्तान (106)** — पहला अक्षर: **\"बचपन में भूत आया\"**!",
    "exam_tip_en": "Decreasing order of India’s 7 land borders: **Bangladesh (4,096) > China (3,488) > Pakistan (3,323) > Nepal (1,751) > Myanmar (1,643) > Bhutan (699) > Afghanistan (106)**!",
    "glossary_terms": [
      {
        "term_hi": "तल चिह्न (Bench Mark)",
        "term_en": "Bench Mark (BM)",
        "pronunciation_hi": "तल चिह्न",
        "definition_hi": "वास्तविक सर्वेक्षण द्वारा किसी स्थायी भवन, पुल या पत्थर पर अंकित समुद्र तल से सटीक ऊँचाई (जैसे BM 150 m)।",
        "definition_en": "Surveyed exact elevation above mean sea level permanently marked on a rock, bridge, or building (e.g., BM 150 m)."
      }
    ],
    "quick_check": {
      "q_hi": "भारत की सबसे लंबी और सबसे छोटी अंतर्राष्ट्रीय स्थलीय सीमा किन दो पड़ोसी देशों के साथ लगती है?",
      "q_en": "With which two countries does India share its longest and shortest international land borders?",
      "answer_hi": "सबसे लंबी: बांग्लादेश (4,096 किमी); सबसे छोटी: अफ़गानिस्तान (106 किमी)।",
      "answer_en": "Longest: Bangladesh (4,096 km); Shortest: Afghanistan (106 km)."
    }
  }
]$json$::jsonb,
  $json${
  "important_formulas": [],
  "key_dates_or_facts": [
    {
      "tag": "7 + 2 Neighbours",
      "fact_hi": "भारत के 7 स्थलीय (बांग्लादेश, चीन, पाक, नेपाल, म्यांमार, भूटान, अफ़गानिस्तान) व 2 समुद्री (श्रीलंका, मालदीव) पड़ोसी।",
      "fact_en": "7 land neighbours (Bangladesh, China, Pakistan, Nepal, Myanmar, Bhutan, Afghanistan) & 2 island neighbours (Sri Lanka, Maldives)."
    },
    {
      "tag": "4,096 / 106 km",
      "fact_hi": "सबसे लंबी स्थलीय सीमा बांग्लादेश (4,096 किमी) और सबसे छोटी अफ़गानिस्तान (106 किमी) के साथ।",
      "fact_en": "Longest border with Bangladesh (4,096 km); shortest with Afghanistan (106 km)."
    },
    {
      "tag": "Bihar–Nepal",
      "fact_hi": "बिहार के 7 जिले (प. चम्पारण से किशनगंज) नेपाल की खुली सीमा से सटे हैं; एवरेस्ट = सागरमाथा (8,848 मी)।",
      "fact_en": "7 Bihar districts border Nepal; Mt. Everest is called Sagarmatha (8,848 m) in Nepal."
    },
    {
      "tag": "1985 SAARC",
      "fact_hi": "दक्षेस (SAARC) की स्थापना 8 दिसंबर 1985 (ढाका); मुख्यालय काठमांडू; कुल 8 सदस्य देश।",
      "fact_en": "SAARC founded 8 Dec 1985 (Dhaka); HQ Kathmandu; 8 South Asian member nations."
    },
    {
      "tag": "Palk Strait",
      "fact_hi": "पाक जलसंधि एवं मन्नार की खाड़ी भारत को श्रीलंका से अलग करते हैं; श्रीलंका की मुख्य नदी महावेली गंगा।",
      "fact_en": "Palk Strait & Gulf of Mannar separate India and Sri Lanka; main river Mahaweli Ganga."
    },
    {
      "tag": "3 Scales",
      "fact_hi": "कथन विधि, प्रदर्शक भिन्न (R.F. — इकाई-रहित, अंश सदैव 1) एवं रैखिक मापनी (फोटोकॉपी में भी शुद्ध)।",
      "fact_en": "Statement, Representative Fraction (unit-free, numerator = 1), and Graphical/Linear Scale."
    },
    {
      "tag": "Map Colours",
      "fact_hi": "नीला = जल, हरा = मैदान, भूरा = पर्वत/समोच्च रेखा, पीला = पठार, लाल = सड़क/बस्ती।",
      "fact_en": "Blue = water, Green = plains, Brown = mountains/contours, Yellow = plateau, Red = roads."
    },
    {
      "tag": "Contours",
      "fact_hi": "समोच्च रेखाएँ: पास-पास = तीव्र ढाल, दूर-दूर = मंद ढाल, संकेंद्री वृत्त = शंक्वाकार पहाड़ी।",
      "fact_en": "Contours: close = steep slope, spaced = gentle slope, concentric circles = conical hill."
    }
  ],
  "common_bseb_mistakes": [
    {
      "mistake_hi": "भारत की सबसे लंबी स्थलीय सीमा चीन या पाकिस्तान के साथ लिख देना।",
      "mistake_en": "Writing China or Pakistan as India’s longest land border.",
      "fix_hi": "सही उत्तर **बांग्लादेश (4,096 किमी)** है (चीन 3,488 किमी दूसरे और पाकिस्तान 3,323 किमी तीसरे स्थान पर है)।",
      "fix_en": "Correct answer is **Bangladesh (4,096 km)** (China 3,488 km is 2nd; Pakistan 3,323 km is 3rd)."
    },
    {
      "mistake_hi": "बड़े पैमाने (Large Scale) और छोटे पैमाने (Small Scale) के R.F. को उलट देना।",
      "mistake_en": "Reversing Large-Scale and Small-Scale Representative Fractions.",
      "fix_hi": "भिन्न मान बड़ा = बड़ा पैमाना! जैसे 1/10,000 (बड़ा पैमाना — गाँव/शहर) > 1/1,00,00,000 (छोटा पैमाना — विश्व)।",
      "fix_en": "Larger fraction value = Large Scale! 1/10,000 (Large Scale — town) > 1/10,000,000 (Small Scale — world)."
    },
    {
      "mistake_hi": "पास-पास समोच्च रेखाओं को मंद ढाल और दूर-दूर रेखाओं को तीव्र ढाल समझ लेना।",
      "mistake_en": "Confusing close contours with gentle slope.",
      "fix_hi": "सीधी सोच: थोड़ी दूरी में ऊँचाई तेजी से बदले = रेखाएँ सटी (तीव्र ढाल); धीरे बदले = रेखाएँ दूर (मंद ढाल)।",
      "fix_en": "Quick logic: rapid height rise over short distance = close lines (steep); gradual rise = spaced lines (gentle)."
    }
  ],
  "high_yield_pyq_topics": [
    {
      "topic_hi": "भारत के पड़ोसी देश (नेपाल, भूटान, बांग्लादेश, श्रीलंका) व सार्क",
      "topic_en": "India’s Neighbours & SAARC (1985)",
      "years": [
        "2022",
        "2023",
        "2024"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "मानचित्र मापनी की 3 विधियाँ (R.F. गणना सहित)",
      "topic_en": "3 Methods of Map Scale & R.F. Calculation",
      "years": [
        "2021",
        "2023",
        "2025"
      ],
      "expected_marks": 5
    },
    {
      "topic_hi": "रूढ़ चिह्न, मानक रंग एवं मानचित्र के 3 प्रकार",
      "topic_en": "Conventional Symbols, Colours & Map Types",
      "years": [
        "2022",
        "2024",
        "2025"
      ],
      "expected_marks": 2
    },
    {
      "topic_hi": "समोच्च रेखाएँ (तीव्र बनाम मंद ढाल व शंक्वाकार पहाड़ी)",
      "topic_en": "Contour Lines (Steep vs Gentle Slope & Hill)",
      "years": [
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
  'bseb-9-sst-ch7',
  3,
  'विद्यार्थी भारत के सभी 9 पड़ोसी देशों (विशेषकर नेपाल-बिहार संबंध व सार्क) की स्थिति याद करेंगे, मानचित्र के 3 घटक व मापनी रूपांतरण (R.F.) हल करेंगे तथा रूढ़ रंगों व समोच्च रेखाओं से ढाल पहचानेंगे।',
  'Students will map all 9 neighbours of India (emphasising Bihar–Nepal ties and SAARC), convert map scales (Statement to R.F.), and read standard map colours and contour slopes.',
  $json$[
  {
    "period_no": 1,
    "duration_mins": 40,
    "phase_hi": "भारत के 7 स्थलीय + 2 समुद्री पड़ोसी व SAARC (1985)",
    "phase_en": "India’s 7 Land + 2 Island Neighbours & SAARC",
    "teacher_action_hi": "\"बचपन में भूत आया\" सूत्र से 7 स्थलीय सीमाएँ घटते क्रम में सिखाएँ; बिहार के 7 नेपाल-सीमावर्ती जिले, पाक जलसंधि व सार्क (काठमांडू) समझाएँ।",
    "teacher_action_en": "Teach the 7 land borders in decreasing order, highlight Bihar’s 7 Nepal-bordering districts, Palk Strait, and SAARC (Kathmandu).",
    "student_check_hi": "पूछें: भारत की सबसे लंबी सीमा किस देश से है और थिम्पू किसकी राजधानी है?",
    "student_check_en": "Ask: Which country shares India’s longest border and whose capital is Thimphu?"
  },
  {
    "period_no": 2,
    "duration_mins": 40,
    "phase_hi": "मानचित्र के प्रकार, मापनी (3 विधियाँ) एवं दिशा ज्ञान",
    "phase_en": "Map Types, 3 Scale Methods & Compass Directions",
    "teacher_action_hi": "बोर्ड पर कथन विधि (\"1 सेमी = 1 किमी\") को प्रदर्शक भिन्न ($1:1{,}00{,}000$) में बदलकर दिखाएँ और 8-दिशा चक्र (N, NE, E...) बनवाएँ।",
    "teacher_action_en": "Convert Statement Scale (\"1 cm = 1 km\") into R.F. ($1:1{,}00{,}000$) on the board and draw the 8-point compass rose.",
    "student_check_hi": "दो छात्रों से R.F. $1:50{,}000$ का अर्थ और मानचित्र बनाम रेखाचित्र का अंतर पूछें।",
    "student_check_en": "Cold-call two students for the meaning of $1:50{,}000$ and Map vs Sketch."
  },
  {
    "period_no": 3,
    "duration_mins": 40,
    "phase_hi": "रूढ़ चिह्न, मानक रंग एवं समोच्च रेखाएँ (Contour Lines)",
    "phase_en": "Conventional Symbols, Colours & Contour Lines",
    "teacher_action_hi": "रंग-कोड (नीला-हरा-भूरा-पीला-लाल) और समोच्च रेखाओं के 3 चित्र (शंक्वाकार पहाड़ी, तीव्र ढाल, मंद ढाल) बोर्ड पर अभ्यास कराएँ।",
    "teacher_action_en": "Drill standard colours and draw conical hill, steep slope, and gentle slope contour patterns on the board.",
    "student_check_hi": "पूछें: सटी हुई समोच्च रेखाएँ किस ढाल को दर्शाती हैं और पठार किस रंग से दिखाया जाता है?",
    "student_check_en": "Ask: What slope do closely spaced contours represent, and what colour represents a plateau?"
  }
]$json$::jsonb,
  $json$[
  {
    "heading_hi": "पड़ोसी देश — घटती सीमा लंबाई कुंजी",
    "heading_en": "Neighbours — Decreasing Border Length Key",
    "points_hi": [
      "बांग्लादेश (4,096) > चीन (3,488) > पाकिस्तान (3,323) > नेपाल (1,751)",
      "म्यांमार (1,643) > भूटान (699) > अफ़गानिस्तान (106 किमी)",
      "समुद्री पड़ोसी: श्रीलंका (पाक जलसंधि) व मालदीव | बिहार-नेपाल: 7 जिले",
      "SAARC (दक्षेस): स्थापना 8 दिसंबर 1985 (ढाका), मुख्यालय काठमांडू (8 सदस्य)"
    ],
    "points_en": [
      "Bangladesh (4,096) > China (3,488) > Pakistan (3,323) > Nepal (1,751)",
      "Myanmar (1,643) > Bhutan (699) > Afghanistan (106 km)",
      "Island neighbours: Sri Lanka (Palk Strait) & Maldives | Bihar–Nepal: 7 districts",
      "SAARC: Founded 8 Dec 1985 (Dhaka), HQ Kathmandu (8 members)"
    ]
  },
  {
    "heading_hi": "मानचित्र अध्ययन — मापनी, रंग व समोच्च रेखा",
    "heading_en": "Map Studies — Scale, Colours & Contours",
    "points_hi": [
      "3 मापनी: कथन (1 सेमी = 1 किमी), प्रदर्शक भिन्न R.F. (1:1,00,000), रैखिक मापनी",
      "रंग: नीला (जल), हरा (मैदान), भूरा (पर्वत/समोच्च), पीला (पठार), लाल (सड़क)",
      "समोच्च रेखा: सटी = तीव्र ढाल | दूर-दूर = मंद ढाल | संकेंद्री वृत्त = शंक्वाकार पहाड़ी"
    ],
    "points_en": [
      "3 Scales: Statement (1 cm = 1 km), R.F. (1:100,000), Graphical/Linear Scale",
      "Colours: Blue (water), Green (plains), Brown (mountains), Yellow (plateau), Red (roads)",
      "Contours: Close = steep slope | Wide = gentle slope | Concentric = conical hill"
    ]
  }
]$json$::jsonb,
  $json$[
  {
    "title_hi": "कक्षा का खाका (Classroom Plan Drawing)",
    "title_en": "Draw Your Classroom Plan to Scale",
    "materials_hi": "फुटपट्टी (स्केल) और विद्यार्थियों की नोटबुक",
    "materials_en": "Student ruler and notebook",
    "steps_hi": "छात्र अपनी कक्षा की लंबाई-चौड़ाई कदम/मीटर में मापकर \"1 सेमी = 1 मीटर\" मापनी से दरवाज़ा, ब्लैकबोर्ड और बेंच का सही खाका (Plan) बनाएँ और उत्तर तीर (N) अंकित करें।",
    "steps_en": "Students measure the classroom in metres and draw a neat scaled Plan (1 cm = 1 m) marking door, blackboard, benches, and the North arrow."
  },
  {
    "title_hi": "पड़ोसी देश — राजधानी व सीमा रैपिड राउंड",
    "title_en": "Neighbour Capital & Border Rapid Round",
    "materials_hi": "9 देश कार्ड और ब्लैकबोर्ड स्कोर तालिका",
    "materials_en": "9 country slips and blackboard scoreboard",
    "steps_hi": "जोड़ी में छात्र एक पड़ोसी देश चुनें और 10 सेकंड में उसकी राजधानी, दिशा और एक प्रमुख भौगोलिक विशेषता बताएँ।",
    "steps_en": "Student pairs pick one neighbour card and state its capital, direction from India, and one key geographic feature in 10 seconds."
  }
]$json$::jsonb,
  $json$[
  {
    "level": "FOUNDATION",
    "task_hi": "भारत के सभी 9 पड़ोसी देशों के नाम, राजधानियाँ और दिशाएँ तालिका में लिखकर याद करें।",
    "task_en": "Tabulate and memorise all 9 neighbours of India with their capitals and directions."
  },
  {
    "level": "BOARD",
    "task_hi": "समोच्च रेखाओं की सहायता से शंक्वाकार पहाड़ी, तीव्र ढाल और मंद ढाल के स्वच्छ नामांकित चित्र बनाएँ।",
    "task_en": "Draw neat labelled contour diagrams for a conical hill, steep slope, and gentle slope."
  },
  {
    "level": "CHALLENGE",
    "task_hi": "यदि मानचित्र का प्रदर्शक भिन्न 1:2,00,000 है और पटना से मुज़फ़्फ़रपुर की दूरी मानचित्र पर 3.5 सेमी है, तो वास्तविक धरातलीय दूरी किमी में निकालें।",
    "task_en": "If R.F. is 1:200,000 and map distance from Patna to Muzaffarpur is 3.5 cm, calculate the actual ground distance in km."
  }
]$json$::jsonb,
  $json$[
  {
    "misconception_hi": "छात्र सोचते हैं कि श्रीलंका भारत से ज़मीन (स्थलीय सीमा) से जुड़ा है।",
    "misconception_en": "Students think Sri Lanka shares a land border with India.",
    "correction_hi": "स्पष्ट करें कि श्रीलंका और मालदीव हमारे दो \"समुद्री द्वीपीय पड़ोसी\" हैं; श्रीलंका पाक जलसंधि व मन्नार की खाड़ी से अलग है।",
    "correction_en": "Clarify that Sri Lanka and Maldives are maritime island neighbours separated by sea (Palk Strait & Gulf of Mannar)."
  },
  {
    "misconception_hi": "छात्र 1:10,00,000 को 1:50,000 से \"बड़ा पैमाना\" मान लेते हैं क्योंकि 10,00,000 संख्या बड़ी है।",
    "misconception_en": "Students mistake 1:1,000,000 for a larger scale than 1:50,000 because the denominator number is bigger.",
    "correction_hi": "गणित के भिन्न से सिखाएँ: $1/50{,}000 > 1/10{,}00{,}000$, इसलिए $1:50{,}000$ बड़ा पैमाना (अधिक विस्तृत) है।",
    "correction_en": "Use simple fraction math: $1/50{,}000 > 1/1{,}000{,}000$, so $1:50{,}000$ is the larger, more detailed scale."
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
    '10000031-0007-4000-8000-000000000001', 'bseb-9-sst', 'bseb-9-sst-ch7', 'SAARC 1985', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2024',
    'दक्षेस (SAARC) की स्थापना कब हुई, इसका मुख्यालय कहाँ है और इसके 8 सदस्य देश कौन-से हैं?',
    'When was SAARC founded, where is its headquarters, and who are its 8 member nations?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "सार्क (SAARC) की स्थापना, मुख्यालय और 8 सदस्य देशों के नाम क्या हैं?",
  "front_en": "State SAARC’s founding year, headquarters, and all 8 member countries.",
  "back_hi": "स्थापना: 8 दिसंबर 1985 (ढाका, बांग्लादेश)। मुख्यालय: काठमांडू (नेपाल)। 8 सदस्य देश: भारत, नेपाल, भूटान, बांग्लादेश, श्रीलंका, पाकिस्तान, मालदीव और अफ़गानिस्तान (2007 में जुड़ा)।",
  "back_en": "Founded: 8 December 1985 (Dhaka). Headquarters: Kathmandu (Nepal). 8 members: India, Nepal, Bhutan, Bangladesh, Sri Lanka, Pakistan, Maldives, and Afghanistan (joined 2007).",
  "pronunciation_hi": "दक-षेस (सार्क)",
  "mnemonic_hi": "1985 ढाका में जन्म + काठमांडू मुख्यालय + 8 दक्षिण एशियाई देश!",
  "mnemonic_en": "Born 1985 Dhaka + HQ Kathmandu + 8 South Asian nations!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000002', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Contour Lines Rules', 'PRACTICE', 'FLASHCARD', 'FOUNDATION', 'BSEB Class 9 2023',
    'समोच्च रेखा (Contour Line) क्या है और इससे तीव्र व मंद ढाल की पहचान कैसे होती है?',
    'What is a Contour Line, and how does it distinguish steep from gentle slopes?',
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "FLASHCARD",
  "front_hi": "समोच्च रेखा किसे कहते हैं? पास-पास व दूर-दूर समोच्च रेखाएँ क्या दर्शाती हैं?",
  "front_en": "Define a Contour Line. What do closely spaced vs widely spaced contours show?",
  "back_hi": "समुद्र तल से समान ऊँचाई वाले बिंदुओं को मिलाने वाली भूरे रंग की काल्पनिक रेखा समोच्च रेखा कहलाती है। पास-पास (सटी) रेखाएँ तीव्र ढाल, दूर-दूर रेखाएँ मंद ढाल और संकेंद्री वृत्त शंक्वाकार पहाड़ी दर्शाते हैं।",
  "back_en": "A Contour Line is an imaginary brown line joining points of equal elevation above sea level. Closely spaced lines show a steep slope, widely spaced lines show a gentle slope, and concentric circles show a conical hill.",
  "pronunciation_hi": "स-मोच-च रे-खा",
  "mnemonic_hi": "सटी = तीव्र ढाल; दूर = मंद ढाल; संकेंद्री गोल = शंक्वाकार पहाड़ी!",
  "mnemonic_en": "Close = steep; Wide = gentle; Concentric = conical hill!"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000003', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Neighbours & Map Colours', 'PRACTICE', 'MATCH_PAIRS', 'FOUNDATION', 'BSEB Class 9 2024',
    'स्तंभ A के पड़ोसी देश/तथ्य को स्तंभ B के सही राजधानी या भौगोलिक चिह्न से मिलाएँ:',
    'Match each neighbour or map colour in Column A with its exact match in Column B:',
    NULL, NULL,
    'भूटान की राजधानी थिम्पू, बांग्लादेश ढाका, नीला रंग जल और पीला रंग पठार दर्शाता है।', 'Bhutan capital Thimphu, Bangladesh Dhaka, blue for water, and yellow for plateau.',
    'भूटान — थिम्पू; बांग्लादेश — ढाका (4,096 किमी सीमा); नीला मानक रंग — नदियाँ व जलाशय; पीला मानक रंग — पठारी क्षेत्र।', 'Bhutan — Thimphu; Bangladesh — Dhaka (4,096 km border); Blue — rivers & water bodies; Yellow — plateaus.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "MATCH_PAIRS",
  "instruction_hi": "पड़ोसी देश व मानचित्र रंगों को उनके सही उत्तर से मिलाएँ",
  "instruction_en": "Match each country or map colour with its exact identity",
  "pairs": [
    {
      "id": "c1",
      "left_hi": "भूटान (लैंड ऑफ थंडर ड्रैगन)",
      "left_en": "Bhutan (Land of Thunder Dragon)",
      "right_hi": "राजधानी: थिम्पू",
      "right_en": "Capital: Thimphu"
    },
    {
      "id": "c2",
      "left_hi": "बांग्लादेश (सबसे लंबी सीमा)",
      "left_en": "Bangladesh (Longest border)",
      "right_hi": "राजधानी: ढाका (4,096 किमी)",
      "right_en": "Capital: Dhaka (4,096 km)"
    },
    {
      "id": "c3",
      "left_hi": "मानचित्र का नीला रंग",
      "left_en": "Blue colour on a map",
      "right_hi": "नदियाँ, झीलें एवं महासागर",
      "right_en": "Rivers, lakes & oceans"
    },
    {
      "id": "c4",
      "left_hi": "मानचित्र का पीला रंग",
      "left_en": "Yellow colour on a map",
      "right_hi": "पठारी भूभाग (Plateau)",
      "right_en": "Plateau regions"
    }
  ]
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000004', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Palk Strait Fact', 'PRACTICE', 'SENTENCE_BUILDER', 'FOUNDATION', 'BSEB Class 9 2024',
    'भारत और श्रीलंका को अलग करने वाले जलमार्ग से जुड़ा शुद्ध वाक्य क्रम में बनाएँ:',
    'Arrange the tokens to form the accurate geographical statement separating India and Sri Lanka:',
    NULL, NULL,
    'पाक जलसंधि, मन्नार की खाड़ी, भारत और श्रीलंका को क्रम में रखें।', 'Order Palk Strait, Gulf of Mannar, India, and Sri Lanka.',
    'पाक जलसंधि और मन्नार की खाड़ी भारत को श्रीलंका से अलग करती हैं।', 'The Palk Strait and Gulf of Mannar separate India from Sri Lanka.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "सही शब्दों को क्रम में रखकर भारत-श्रीलंका सीमा का वाक्य पूरा करें",
  "prompt_en": "Order the tokens to state what separates India and Sri Lanka",
  "grammar_formula": "जलमार्ग + देश 1 + देश 2 + क्रिया",
  "tokens": [
    "पाक जलसंधि और मन्नार की खाड़ी",
    "भारत को",
    "श्रीलंका से",
    "अलग करती हैं"
  ],
  "distractors": [
    "नेपाल से",
    "मैकमोहन रेखा",
    "जोड़ती हैं"
  ],
  "correct_sentence": "पाक जलसंधि और मन्नार की खाड़ी भारत को श्रीलंका से अलग करती हैं",
  "pronunciation_hi": "पाक जल-सं-धि और मन-नार की खा-ड़ी भा-रत को श्री-लं-का से अ-लग कर-ती हैं"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000005', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Contour Line Definition', 'PRACTICE', 'SENTENCE_BUILDER', 'BOARD', 'BSEB Class 9 2023',
    'समोच्च रेखा की सटीक परिभाषा वाला वाक्य क्रम में जोड़ें:',
    'Assemble the exact definition of a Contour Line in proper sequence:',
    NULL, NULL,
    'समान ऊँचाई, बिंदुओं को मिलाने वाली रेखा और समोच्च रेखा को क्रम में रखें।', 'Order equal elevation, line joining points, and Contour Line.',
    'समान ऊँचाई वाले बिंदुओं को मिलाने वाली रेखा समोच्च रेखा कहलाती है।', 'A line joining points of equal elevation is called a Contour Line.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SENTENCE_BUILDER",
  "prompt_hi": "समोच्च रेखा की शुद्ध भौगोलिक परिभाषा क्रम में बनाएँ",
  "prompt_en": "Order the tokens to define a Contour Line accurately",
  "grammar_formula": "विशेषता + बिंदु + रेखा + नाम",
  "tokens": [
    "समान ऊँचाई वाले बिंदुओं को",
    "मिलाने वाली रेखा",
    "समोच्च रेखा",
    "कहलाती है"
  ],
  "distractors": [
    "समान वर्षा वाले",
    "कर्क रेखा",
    "अक्षांश"
  ],
  "correct_sentence": "समान ऊँचाई वाले बिंदुओं को मिलाने वाली रेखा समोच्च रेखा कहलाती है",
  "pronunciation_hi": "स-मान ऊँ-चा-ई वा-ले बिन-दु-ओं को मि-ला-ने वा-ली रे-खा स-मोच-च रे-खा कह-ला-ती है"
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000006', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Map Scale & Photocopy', 'PRACTICE', 'SCENARIO_LAB', 'BOARD', 'BSEB Class 9 2024',
    'आपके विद्यालय के भूगोल कक्ष के लिए बिहार के एक मानचित्र को बड़ा कर पोस्टर (फोटोकॉपी एनलार्जमेंट) बनाना है — कौन-सी मापनी विधि बड़ा करने के बाद भी 100% सटीक बनी रहेगी?',
    'Your school is enlarging a Bihar map into a big wall poster — which scale method remains 100% accurate even after enlargement?',
    NULL, NULL,
    'सोचें कि कौन-सी मापनी मानचित्र के साथ-साथ स्वयं भी उसी अनुपात में बड़ी या छोटी हो जाती है।', 'Think which scale stretches or shrinks proportionally along with the map itself.',
    'रैखिक / आलेखी मापनी (Graphical Scale) मानचित्र पर खींची एक विभाजित रेखा होती है जो फोटोकॉपी द्वारा मानचित्र बड़ा या छोटा करने पर स्वयं भी उसी अनुपात में बदल जाती है, अतः हमेशा शुद्ध रहती है।', 'A Graphical/Linear Scale is drawn directly as a graduated bar on the map, so it enlarges or shrinks in exact proportion with the map and remains accurate.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    $json${
  "kind": "SCENARIO_LAB",
  "variant": "WRITING_TEMPLATE",
  "scene_title_hi": "विद्यालय भूगोल प्रयोगशाला (मानचित्र विस्तार परीक्षण)",
  "scene_title_en": "School Geography Lab (Map Enlargement Test)",
  "prompt_hi": "एक मानचित्र पर कथन विधि (\"1 सेमी = 10 किमी\"), R.F. (\"1:10,00,000\") और रैखिक मापनी तीनों बने हैं। मानचित्र को दोगुना बड़ा करने पर कौन-सी मापनी सही दूरी दिखाएगी?",
  "prompt_en": "A map bears a Statement Scale (\"1 cm = 10 km\"), R.F. (\"1:1,000,000\"), and a Graphical Scale. After doubling the map size on a copier, which scale remains valid?",
  "scene_diagram": {
    "type": "COMPARISON_TABLE",
    "title_hi": "मानचित्र बड़ा करने (2× Zoom) पर तीनों मापनियों का व्यवहार",
    "title_en": "Behaviour of the 3 Map Scales Under 2× Enlargement",
    "headers_hi": [
      "मापनी प्रकार",
      "2× बड़ा करने पर प्रभाव",
      "सटीकता स्थिति"
    ],
    "headers_en": [
      "Scale Type",
      "Effect Under 2× Enlargement",
      "Accuracy Status"
    ],
    "rows": [
      {
        "cells_hi": [
          "कथन विधि (1 सेमी = 10 किमी)",
          "लिखा text नहीं बदलता, पर दूरी दोगुनी हो जाती है",
          "गलत हो जाती है"
        ],
        "cells_en": [
          "Statement Scale",
          "Text stays 1 cm = 10 km while line doubles",
          "Becomes invalid"
        ]
      },
      {
        "cells_hi": [
          "प्रदर्शक भिन्न (1:10,00,000)",
          "लिखा अनुपात वही रहता है, पर आकार बदल गया",
          "गलत हो जाती है"
        ],
        "cells_en": [
          "R.F. (1:1,000,000)",
          "Printed ratio stays fixed while map grows",
          "Becomes invalid"
        ]
      },
      {
        "cells_hi": [
          "रैखिक / आलेखी मापनी",
          "मापनी की रेखा भी ठीक 2× बड़ी हो जाती है",
          "100% सटीक रहती है"
        ],
        "cells_en": [
          "Graphical / Linear Scale",
          "Scale bar stretches proportionally by 2×",
          "Remains 100% accurate"
        ]
      }
    ]
  },
  "choices": [
    {
      "id": "c1",
      "icon": "FileText",
      "label_hi": "कथन विधि (\"1 सेमी = 10 किमी\") हमेशा शुद्ध रहेगी",
      "label_en": "Statement Scale (\"1 cm = 10 km\") will stay accurate"
    },
    {
      "id": "c2",
      "icon": "PenTool",
      "label_hi": "केवल बिना मापनी का रेखाचित्र (Sketch) बनाना चाहिए",
      "label_en": "Use an unscaled rough Sketch instead"
    },
    {
      "id": "c3",
      "icon": "Sparkles",
      "label_hi": "रैखिक / आलेखी मापनी (Graphical Scale) क्योंकि यह मानचित्र के साथ समान अनुपात में बड़ी होती है",
      "label_en": "Graphical / Linear Scale because it enlarges in exact proportion with the map"
    },
    {
      "id": "c4",
      "icon": "List",
      "label_hi": "प्रदर्शक भिन्न (R.F.) बिना बदले सही दूरी बताती रहेगी",
      "label_en": "Printed R.F. will continue giving accurate distances unchanged"
    }
  ],
  "correct_choice_id": "c3",
  "feedback_correct_hi": "उत्कृष्ट मानचित्र कौशल! यही कारण है कि सर्वे ऑफ इंडिया के हर आधिकारिक मानचित्र पर रैखिक (आलेखी) मापनी अवश्य छपी होती है।",
  "feedback_correct_en": "Superb cartography skill! That is why every official Survey of India toposheet prints a Graphical/Linear Scale.",
  "feedback_wrong_hi": "फिर सोचें: लिखे हुए शब्द/अंक (कथन या R.F.) फोटोकॉपी में दोगुना करने पर गलत हो जाते हैं; केवल खींची हुई रैखिक मापनी समान अनुपात में बदलती है।",
  "feedback_wrong_en": "Re-check: printed text/numbers become wrong when enlarged; only a drawn Graphical/Linear Scale scales proportionally with the map."
}$json$::jsonb,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000007', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Longest Border', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'भारत की सबसे लंबी अंतर्राष्ट्रीय स्थलीय सीमा (4,096 किमी) किस पड़ोसी देश के साथ लगती है?',
    'With which neighbouring country does India share its longest international land border (4,096 km)?',
    $json$[{"key":"A","text_hi":"बांग्लादेश","text_en":"Bangladesh"},{"key":"B","text_hi":"चीन","text_en":"China"},{"key":"C","text_hi":"पाकिस्तान","text_en":"Pakistan"},{"key":"D","text_hi":"नेपाल","text_en":"Nepal"}]$json$::jsonb, 'A',
    'यह देश भारत के पूर्व में स्थित है और तीन ओर से भारतीय राज्यों से घिरा है।', 'Located to India’s east, surrounded on three sides by Indian states.',
    'भारत बांग्लादेश के साथ सबसे लंबी (4,096 किमी) और अफ़गानिस्तान के साथ सबसे छोटी (106 किमी) स्थलीय सीमा साझा करता है।', 'India shares its longest land border with Bangladesh (4,096 km) and shortest with Afghanistan (106 km).',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000008', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Bihar Nepal Districts', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2024',
    'बिहार राज्य के कुल कितने जिले उत्तर में नेपाल की अंतर्राष्ट्रीय सीमा से सटे हुए हैं?',
    'How many districts of Bihar share an international border with Nepal in the north?',
    $json$[{"key":"A","text_hi":"3 जिले","text_en":"3 districts"},{"key":"B","text_hi":"7 जिले","text_en":"7 districts"},{"key":"C","text_hi":"12 जिले","text_en":"12 districts"},{"key":"D","text_hi":"15 जिले","text_en":"15 districts"}]$json$::jsonb, 'B',
    'पश्चिम चम्पारण, पूर्वी चम्पारण, सीतामढ़ी, मधुबनी, सुपौल, अररिया और किशनगंज की गिनती करें।', 'Count West Champaran, East Champaran, Sitamarhi, Madhubani, Supaul, Araria, and Kishanganj.',
    'बिहार के 7 उत्तरी जिले पश्चिम चम्पारण से किशनगंज तक नेपाल की खुली सीमा से जुड़े हैं।', 'Exactly 7 northern districts of Bihar border Nepal from West Champaran to Kishanganj.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000009', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Bhutan Capital', 'PRACTICE', 'MCQ', 'FOUNDATION', 'BSEB Class 9 2023',
    '"लैंड ऑफ थंडर ड्रैगन" कहलाने वाले भारत के पड़ोसी देश भूटान की राजधानी कहाँ है?',
    'What is the capital of Bhutan, famously known as the "Land of the Thunder Dragon"?',
    $json$[{"key":"A","text_hi":"काठमांडू","text_en":"Kathmandu"},{"key":"B","text_hi":"ढाका","text_en":"Dhaka"},{"key":"C","text_hi":"थिम्पू","text_en":"Thimphu"},{"key":"D","text_hi":"कोलंबो","text_en":"Colombo"}]$json$::jsonb, 'C',
    'काठमांडू नेपाल की और ढाका बांग्लादेश की राजधानी है; भूटान की राजधानी "थ" से शुरू होती है।', 'Kathmandu is Nepal and Dhaka is Bangladesh; Bhutan’s capital starts with Th-.',
    'भूटान की राजधानी थिम्पू है, जो हिमालय की गोद में बसा एक स्वच्छ पर्यावरण-प्रिय शहर है।', 'Thimphu is the capital city of Bhutan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000010', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Map Blue Colour', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2025',
    'मानचित्रों में अंतर्राष्ट्रीय मानक रंग के अनुसार पर्वत एवं समोच्च रेखाएँ किस रंग से दर्शाई जाती हैं?',
    'According to international map colour conventions, which colour represents mountains and contour lines?',
    $json$[{"key":"A","text_hi":"नीला रंग","text_en":"Blue"},{"key":"B","text_hi":"हरा रंग","text_en":"Green"},{"key":"C","text_hi":"पीला रंग","text_en":"Yellow"},{"key":"D","text_hi":"भूरा रंग","text_en":"Brown"}]$json$::jsonb, 'D',
    'नीला जल, हरा मैदान और पीला पठार के लिए होता है; ऊँचे पहाड़ों का रंग अलग है।', 'Blue is water, green is plains, and yellow is plateau; highlands use this earthy colour.',
    'मानचित्रों में पर्वत, पहाड़ियाँ और समोच्च रेखाएँ (Contours) भूरे रंग से दर्शाई जाती हैं।', 'Brown is the standard international cartographic colour for mountains, hills, and contour lines.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000011', 'bseb-9-sst', 'bseb-9-sst-ch7', 'SAARC HQ', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'दक्षिण एशियाई क्षेत्रीय सहयोग संगठन (SAARC / दक्षेस) का मुख्यालय कहाँ स्थित है?',
    'Where is the permanent Secretariat (headquarters) of SAARC located?',
    $json$[{"key":"A","text_hi":"काठमांडू (नेपाल)","text_en":"Kathmandu (Nepal)"},{"key":"B","text_hi":"नई दिल्ली (भारत)","text_en":"New Delhi (India)"},{"key":"C","text_hi":"इस्लामाबाद (पाकिस्तान)","text_en":"Islamabad (Pakistan)"},{"key":"D","text_hi":"कोलंबो (श्रीलंका)","text_en":"Colombo (Sri Lanka)"}]$json$::jsonb, 'A',
    'इसकी स्थापना 1985 में ढाका में हुई थी, पर इसका स्थायी सचिवालय नेपाल की राजधानी में है।', 'Founded in Dhaka in 1985, its permanent Secretariat sits in Nepal’s capital.',
    'दक्षेस (SAARC) का मुख्यालय नेपाल की राजधानी काठमांडू में स्थित है और इसके 8 सदस्य देश हैं।', 'The SAARC Secretariat is headquartered in Kathmandu, Nepal.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000012', 'bseb-9-sst', 'bseb-9-sst-ch7', 'RF Calculation', 'PRACTICE', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'यदि किसी मानचित्र पर कथन मापनी "1 सेंटीमीटर = 1 किलोमीटर" लिखी है, तो उसका सही प्रदर्शक भिन्न (R.F.) क्या होगा?',
    'If a map’s Statement Scale is "1 cm = 1 km", what is its exact Representative Fraction (R.F.)?',
    $json$[{"key":"A","text_hi":"$1:1{,}000$","text_en":"$1:1{,}000$"},{"key":"B","text_hi":"$1:1{,}00{,}000$","text_en":"$1:1{,}00{,}000$"},{"key":"C","text_hi":"$1:10{,}000$","text_en":"$1:10{,}000$"},{"key":"D","text_hi":"$1:100$","text_en":"$1:100$"}]$json$::jsonb, 'B',
    '1 किलोमीटर = 1,000 मीटर और 1 मीटर = 100 सेंटीमीटर; दोनों को गुणा करें।', '1 km = 1,000 m and 1 m = 100 cm; multiply to convert 1 km into cm.',
    'चूँकि $1\text{ km} = 1{,}000 \times 100 = 1{,}00{,}000\text{ cm}$, अतः सही प्रदर्शक भिन्न $1:1{,}00{,}000$ होगा।', 'Since $1\text{ km} = 100{,}000\text{ cm}$, the exact Representative Fraction is $1:100{,}000$.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000013', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Steep Slope Contours', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'यदि किसी स्थलाकृतिक मानचित्र पर समोच्च रेखाएँ (Contour Lines) एक-दूसरे से बहुत सटी हुई (पास-पास) बनी हों, तो वहाँ भूमि का ढाल कैसा होगा?',
    'If contour lines on a topographic map are drawn very close together, what kind of slope exists there?',
    $json$[{"key":"A","text_hi":"बिल्कुल समतल मैदान","text_en":"Completely flat plain"},{"key":"B","text_hi":"अत्यंत मंद ढाल","text_en":"Very gentle slope"},{"key":"C","text_hi":"तीव्र ढाल (Steep Slope)","text_en":"Steep slope"},{"key":"D","text_hi":"नदी का डेल्टा","text_en":"River delta"}]$json$::jsonb, 'C',
    'कम क्षैतिज दूरी में ऊँचाई तेजी से बढ़ने पर समोच्च रेखाएँ पास-पास आ जाती हैं।', 'When elevation climbs rapidly over a short horizontal distance, contours crowd together.',
    'पास-पास खींची गई समोच्च रेखाएँ तीव्र ढाल को तथा दूर-दूर खींची गई समोच्च रेखाएँ मंद ढाल को दर्शाती हैं।', 'Closely spaced contour lines indicate a steep slope, whereas widely spaced contours indicate a gentle slope.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000014', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Thematic Map', 'PRACTICE', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'केवल भारत के वर्षा वितरण, वन क्षेत्र या रेलवे नेटवर्क जैसे किसी एक विशेष विषय को दर्शाने वाला मानचित्र क्या कहलाता है?',
    'A map focusing on one specific topic such as rainfall distribution, forests, or railway networks is called a:',
    $json$[{"key":"A","text_hi":"रेखाचित्र (Sketch)","text_en":"Sketch"},{"key":"B","text_hi":"राजनीतिक मानचित्र (Political Map)","text_en":"Political Map"},{"key":"C","text_hi":"खाका (Plan)","text_en":"Plan"},{"key":"D","text_hi":"थिमैटिक मानचित्र (Thematic Map)","text_en":"Thematic Map"}]$json$::jsonb, 'D',
    'अंग्रेज़ी शब्द "Theme" (विशेष विषय) से इसका नाम पड़ा है।', 'Named directly after the English word "Theme".',
    'सड़क, वर्षा, वन, उद्योग या जनसंख्या जैसे विशेष विषय पर केंद्रित मानचित्रों को थिमैटिक मानचित्र कहा जाता है।', 'Maps depicting specific subjects like rainfall, forests, roads, or industries are called Thematic Maps.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000015', 'bseb-9-sst', 'bseb-9-sst-ch7', 'McMahon Line', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2024',
    'भारत और चीन के बीच पूर्वी क्षेत्र (अरुणाचल प्रदेश) में अंतर्राष्ट्रीय सीमा रेखा को किस नाम से जाना जाता है?',
    'By what name is the eastern international boundary between India and China (Arunachal Pradesh) known?',
    $json$[{"key":"A","text_hi":"मैकमोहन रेखा (McMahon Line)","text_en":"McMahon Line"},{"key":"B","text_hi":"रैडक्लिफ रेखा (Radcliffe Line)","text_en":"Radcliffe Line"},{"key":"C","text_hi":"कर्क रेखा","text_en":"Tropic of Cancer"},{"key":"D","text_hi":"भूमध्य रेखा","text_en":"Equator"}]$json$::jsonb, 'A',
    'रैडक्लिफ रेखा भारत-पाकिस्तान के बीच है; यह रेखा 1914 के शिमला समझौते से जुड़ी है।', 'Radcliffe Line separates India and Pakistan; this line dates to the 1914 Shimla convention.',
    'मैकमोहन रेखा भारत और चीन के बीच की सीमा रेखा है जबकि रैडक्लिफ रेखा भारत और पाकिस्तान के बीच है।', 'The McMahon Line demarcates the eastern India–China boundary, while the Radcliffe Line separates India and Pakistan.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000016', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Shortest Border', 'EXAM_ONLY', 'MCQ', 'BOARD', 'BSEB Class 9 2023',
    'भारत की सबसे छोटी अंतर्राष्ट्रीय स्थलीय सीमा (मात्र 106 किमी) किस पड़ोसी देश से लगती है?',
    'With which neighbouring country does India share its shortest international land border (106 km)?',
    $json$[{"key":"A","text_hi":"भूटान","text_en":"Bhutan"},{"key":"B","text_hi":"अफ़गानिस्तान","text_en":"Afghanistan"},{"key":"C","text_hi":"नेपाल","text_en":"Nepal"},{"key":"D","text_hi":"म्यांमार","text_en":"Myanmar"}]$json$::jsonb, 'B',
    'यह सीमा लद्दाख के उत्तर-पश्चिमी छोर (वाखान कॉरिडोर) को स्पर्श करती है।', 'This short border touches the northwestern tip of Ladakh (Wakhan Corridor).',
    'भारत की सबसे छोटी स्थलीय सीमा (106 किमी) अफ़गानिस्तान के साथ और सबसे लंबी (4,096 किमी) बांग्लादेश के साथ है।', 'India’s shortest land border (106 km) is with Afghanistan and longest (4,096 km) with Bangladesh.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000017', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Large Scale Map', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2025',
    'निम्नलिखित चार प्रदर्शक भिन्नों (R.F.) में से कौन-सा सबसे "बड़े पैमाने (Large Scale)" का मानचित्र दर्शाता है?',
    'Which of the following four Representative Fractions (R.F.) represents the "Largest Scale" map?',
    $json$[{"key":"A","text_hi":"$1:50{,}00{,}000$","text_en":"$1:50{,}00{,}000$"},{"key":"B","text_hi":"$1:5{,}00{,}000$","text_en":"$1:5{,}00{,}000$"},{"key":"C","text_hi":"$1:10{,}000$","text_en":"$1:10{,}000$"},{"key":"D","text_hi":"$1:1{,}00{,}000$","text_en":"$1:1{,}00{,}000$"}]$json$::jsonb, 'C',
    'जिस भिन्न का हर (Denominator) सबसे छोटा होता है, उसका मान सबसे बड़ा होता है और वह अधिक विवरण दिखाता है।', 'The fraction with the smallest denominator has the largest mathematical value and shows the finest detail.',
    'चूँकि $1/10{,}000$ इन चारों भिन्नों में सबसे बड़ा मान है, अतः $1:10{,}000$ सबसे बड़े पैमाने का मानचित्र है।', 'Since $1/10{,}000$ is the largest numerical fraction among the four, $1:10{,}000$ represents the largest scale.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000018', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Sri Lanka River', 'EXAM_ONLY', 'MCQ', 'TOPPER', 'BSEB Class 9 2024',
    'भारत के दक्षिणी द्वीपीय पड़ोसी देश श्रीलंका की सबसे लंबी नदी कौन-सी है?',
    'Which is the longest river of India’s southern island neighbour Sri Lanka?',
    $json$[{"key":"A","text_hi":"इरावदी नदी","text_en":"Irrawaddy River"},{"key":"B","text_hi":"करनाली नदी","text_en":"Karnali River"},{"key":"C","text_hi":"मेघना नदी","text_en":"Meghna River"},{"key":"D","text_hi":"महावेली गंगा","text_en":"Mahaweli Ganga"}]$json$::jsonb, 'D',
    'SCERT बिहार की श्रीलंका इकाई में वर्णित इस नदी के नाम में "गंगा" शब्द जुड़ा है।', 'Featured in SCERT Bihar’s Sri Lanka unit, its name includes the word "Ganga".',
    'महावेली गंगा (लगभग 335 किमी) श्रीलंका की सबसे लंबी नदी है जो कृषि व जलविद्युत की जीवनरेखा है।', 'Mahaweli Ganga (~335 km) is Sri Lanka’s longest river, vital for irrigation and hydroelectricity.',
    NULL, NULL,
    $json$[]$json$::jsonb,
    $json$[]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000019', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Sketch vs Plan 2M', 'PRACTICE', 'SHORT_2M', 'BOARD', 'BSEB Class 9 2024',
    'मानचित्र अध्ययन में "रेखाचित्र (Sketch)" और "खाका (Plan)" में दो प्रमुख अंतर स्पष्ट करें।',
    'Distinguish between a "Sketch" and a "Plan" in map studies with two clear points.',
    NULL, NULL,
    'मापनी (Scale) के प्रयोग और सटीकता/विवरण के स्तर की तुलना करें।', 'Compare use of scale and level of accuracy/detail.',
    NULL, NULL,
    '1. **मापनी (Scale) का प्रयोग:** **रेखाचित्र (Sketch)** बिना किसी मापनी के केवल स्मृति और स्थानीय अनुमान से बनाया गया कच्चा आरेख है; जबकि **खाका (Plan)** सदैव एक **बड़े पैमाने (सटीक मापनी)** पर खींचा जाता है।
2. **उपयोग एवं सटीकता:** रेखाचित्र केवल रास्ता या सामान्य स्थान बताने के काम आता है, जबकि खाका किसी छोटे क्षेत्र (जैसे कमरे या विद्यालय भवन) की वास्तविक लंबाई-चौड़ाई सटीकता से दर्शाता है।', '1. **Use of Scale:** A **Sketch** is a rough drawing based mainly on memory and spot observation without any scale; a **Plan** is always drawn accurately to a **large scale**.
2. **Accuracy & Purpose:** A sketch gives a rough idea of directions or landmarks, whereas a plan displays exact dimensions (length and breadth) of a small area like a room or school building.',
    $json$[{"cue_hi":"रेखाचित्र = बिना मापनी, स्मृति-आधारित कच्चा चित्र","cue_en":"Sketch = no scale, memory-based rough drawing"},{"cue_hi":"खाका = बड़े पैमाने पर छोटे क्षेत्र का सटीक नक्शा","cue_en":"Plan = large-scale accurate drawing of a small area"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1,"criterion_hi":"मापनी (बिना मापनी बनाम बड़ा पैमाना) का सटीक अंतर","criterion_en":"Accurately contrasts scale usage (none vs large scale)"},{"step_no":2,"marks":1,"criterion_hi":"सटीकता व उपयोग का उपयुक्त उदाहरण सहित उल्लेख","criterion_en":"Explains purpose and accuracy with examples"}]$json$::jsonb,
    NULL,
    true
  ),
  (
    '10000031-0007-4000-8000-000000000020', 'bseb-9-sst', 'bseb-9-sst-ch7', 'Map Components & Contours 5M', 'PRACTICE', 'LONG_5M', 'TOPPER', 'BSEB Class 9 2025',
    'मानचित्र के तीन प्रमुख घटकों (दूरी/मापनी, दिशा एवं प्रतीक) का सविस्तार वर्णन करें तथा बताएँ कि समोच्च रेखाएँ (Contour Lines) ढाल और पहाड़ी को कैसे दर्शाती हैं।',
    'Describe the three essential components of a map (Distance/Scale, Direction, and Symbols) in detail, and explain how Contour Lines depict slopes and hills.',
    NULL, NULL,
    '4 स्पष्ट शीर्षकों में लिखें: (1) मापनी की 3 विधियाँ, (2) 8 दिशाएँ व दिक्सूचक, (3) रूढ़ चिह्न व मानक रंग, (4) समोच्च रेखाओं द्वारा तीव्र/मंद ढाल व शंक्वाकार पहाड़ी।', 'Organise under 4 headings: 3 Scale methods, Directions & Compass, Symbols & Colours, and Contour interpretation.',
    NULL, NULL,
    '**1. दूरी एवं मापनी (Scale):** मानचित्र की दूरी और धरातल की वास्तविक दूरी के अनुपात को मापनी कहते हैं। इसकी **3 विधियाँ** हैं — (क) **कथन विधि** (`1 सेमी = 10 किमी`), (ख) **प्रदर्शक भिन्न — R.F.** ($1:50{,}000$, अंतर्राष्ट्रीय व इकाई-रहित), और (ग) **रैखिक/आलेखी मापनी** (जो मानचित्र को छोटा-बड़ा करने पर भी शुद्ध रहती है)।

**2. दिशा (Direction):** प्रत्येक मानचित्र के ऊपर तीर के साथ **उ (N)** अंकित होता है जिसे उत्तर रेखा कहते हैं। इससे 4 प्रधान दिशाएँ (उत्तर, दक्षिण, पूर्व, पश्चिम) व 4 उप-दिशाएँ (उत्तर-पूर्व आदि) ज्ञात होती हैं। **दिक्सूचक (Compass)** की चुंबकीय सुई सदैव उत्तर-दक्षिण दिखाती है।

**3. रूढ़ चिह्न एवं मानक रंग:** सड़क, रेल, पुल, डाकघर (PO) आदि के सर्वमान्य प्रतीकों को **रूढ़ चिह्न** कहते हैं। मानक रंगों में **नीला** जल, **हरा** मैदान, **भूरा** पर्वत, **पीला** पठार तथा **लाल** सड़क/बस्ती को दर्शाता है।

**4. समोच्च रेखाएँ (Contour Lines):** समुद्र तल से समान ऊँचाई वाले बिंदुओं को जोड़ने वाली भूरे रंग की काल्पनिक रेखाएँ हैं। जब ये **पास-पास (सटी)** हों तो **तीव्र ढाल**, जब **दूर-दूर** हों तो **मंद ढाल**, और जब **संकेंद्री बंद वृत्त** (अंदर ऊँचाई बढ़ती हुई) बनाएँ तो **शंक्वाकार पहाड़ी** को दर्शाती हैं।', '**1. Distance & Scale:** Scale is the ratio between map distance and actual ground distance, expressed in **3 ways**: (a) **Statement Scale** (`1 cm = 10 km`), (b) **Representative Fraction — R.F.** ($1:50{,}000$, universal and unit-free), and (c) **Graphical/Linear Scale** (remains accurate even when the map is enlarged or reduced).

**2. Direction:** The North Line (**N**) at the top orients the map to four **Cardinal Directions** (N, S, E, W) and four **Intermediate Directions** (NE, SE, SW, NW), found in the field with a **Magnetic Compass**.

**3. Conventional Symbols & Colours:** Internationally agreed symbols depict roads, railways, bridges, and post offices (PO), paired with standard colours: **Blue** (water), **Green** (plains), **Brown** (mountains/contours), **Yellow** (plateaus), and **Red** (roads/settlements).

**4. Contour Lines:** Imaginary brown lines joining points of equal elevation above sea level. **Closely spaced contours** show a **steep slope**, **widely spaced contours** show a **gentle slope**, and **concentric circles** (values rising inward) represent a **conical hill**.',
    $json$[{"cue_hi":"3 मापनी: कथन + प्रदर्शक भिन्न (R.F.) + रैखिक मापनी","cue_en":"3 Scales: Statement + R.F. + Graphical/Linear"},{"cue_hi":"4 प्रधान + 4 उप-दिशाएँ + दिक्सूचक (Compass)","cue_en":"4 Cardinal + 4 Intermediate + Magnetic Compass"},{"cue_hi":"रंग: नीला (जल), हरा (मैदान), भूरा (पर्वत), पीला (पठार)","cue_en":"Colours: Blue, Green, Brown, Yellow, Red"},{"cue_hi":"समोच्च रेखा: सटी = तीव्र, दूर = मंद, संकेंद्री = पहाड़ी","cue_en":"Contours: close = steep, wide = gentle, concentric = hill"}]$json$::jsonb,
    $json$[{"step_no":1,"marks":1.5,"criterion_hi":"मापनी की परिभाषा व तीनों विधियों (कथन, R.F., रैखिक) का सटीक विवरण","criterion_en":"Defines scale & explains all 3 methods accurately"},{"step_no":2,"marks":1,"criterion_hi":"उत्तर रेखा, 8 दिशाएँ व दिक्सूचक का उल्लेख","criterion_en":"Explains North Line, directions & compass"},{"step_no":3,"marks":1.25,"criterion_hi":"रूढ़ चिह्न एवं मानक रंग-कोड का सही वर्णन","criterion_en":"Covers conventional symbols & colour codes"},{"step_no":4,"marks":1.25,"criterion_hi":"समोच्च रेखा की परिभाषा व तीव्र/मंद ढाल तथा पहाड़ी की पहचान","criterion_en":"Explains contour lines for steep/gentle slopes & hills"}]$json$::jsonb,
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
